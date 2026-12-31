local _, ns = ...

--[[
	InfoBar.lua — a small loose bar with your level and XP, gear, free bag slots and gold (both games).
	Rob, 23 Dec 2026, on our example pictures (via Sparring 21-12): design B, off by default. "Ik volg sowieso jouw advies,
	dus ga voorlopig maar door en toon maar initiatief."

	  - Off until the player switches it on (Settings > On-screen buttons > Info bar, /mh infobar, or the card in /mh new).
	  - Coordinates, frames per second and ping are off by default: the game can show those three itself.
	  - Drag it anywhere (it remembers its place), Shift+scroll or the setting for the size, right-click for the switch.
	  - In a fight it fades (or hides, or stays: a setting) and never catches a click.
	  - The bar itself is not secure, so showing, hiding and fading it in a fight is allowed.
	  - 23 Dec 2026 (Rob: "Kunnen we de dingen die erop zijn klikbaar maken"): a click on the level opens the character
	    window, a click on the bags the bags. A click on gear sets the arrow to the nearest repairer in Forever; Midnight
	    Helper knows no repairers in Midnight, so there it opens the character window too.
	    The windows open through a SECURE button that clicks the game's own button: opening them
	    from our own code taints the player's health bar (ToggleCharacter, measured 25 Nov) and the bag buttons
	    (OpenAllBags, docs/API_WATCH.md, issue #910). The secure buttons hang on UIParent, never on the bar, are placed
	    outside fights only, and a state driver hides them in a fight.
	  - 24 Dec 2026 (Rob: "misschien moeten we als we lvl 90 zijn dat stukje van de infobar afhalen"): in Midnight the level
	    leaves the bar at the highest level. Gear opens the same window there. It stays when it is the only part chosen,
	    or the bar would be empty. Forever keeps it: there it is the only click to the character window.
	  - 31 Dec 2026 (Rob: "Kunnen we hierbij in dit stukje ook vested XP en XP wat we al qua questen klaar hebben bij
	    optellen?"): behind the level also the XP of quests that are ready to hand in ("65% +18%", a lighter piece of the
	    line) and the rested XP (a blue number and a blue mark on the line). Each has its own switch. Rested is never
	    added to the quests: it only makes kills worth more. Nothing of this at the highest level.
	    The XP is what the GAME says per quest, read again every time, never a table of ours. Whether that number is
	    already lower for a quest below your level is NOT measured; so MH keeps what the game said and compares it with
	    what you really got at the hand-in (the last ten, /mh infobar why).
	A part that cannot be read right now is simply not on the bar; /mh infobar why says for every part what it shows, or
	why it shows nothing. Coordinates in Midnight: NOT measured in the live game (23 Dec 2026); a dungeon gives none.
	The pictures (Media/InfoBar/icons.tga) are our own drawings, white, coloured here.
]]

local PREFIX = "|cffffcc00Midnight Helper:|r "
local ICONS = "Interface\\AddOns\\MidnightHelper\\Media\\InfoBar\\icons.tga"
local DISC = "Interface\\AddOns\\MidnightHelper\\Media\\Settings\\disc.tga"
local SOLID = "Interface\\Buttons\\WHITE8X8"
local HEIGHT, PAD, GAP, ICON, ICON_GAP = 24, 12, 13, 13, 4
local MIN_SIZE, MAX_SIZE = 0.7, 2
local FADED = 0.35
local BAG_LOW = 5 -- orange from here down, like the bag count in "Do this now"
local MOVING_EVERY = 0.5 -- seconds between two looks at coordinates, fps and ping

ns.InfoBarSizeBounds = { min = MIN_SIZE, max = MAX_SIZE, default = 1 }

local bar
local inFight = false
local Refresh
local PlaceClicks -- the secure buttons over the parts that open a window of the game

--------------------------------------------------------------------------------
-- What the player chose: ns.db.infoBar = { on, size, fight, pos, show = { <part> = bool } }
--------------------------------------------------------------------------------
local DEFAULT_SHOWN = { level = true, gear = true, bags = true, gold = true, coords = false, fps = false, ping = false }
-- Extras behind the level, no parts of their own (they do not count for "is there any other part").
local EXTRA_SHOWN = { quests = true, rested = true }

local function Settings()
	if type(ns.db) ~= "table" then
		return { show = {} }
	end
	ns.db.infoBar = type(ns.db.infoBar) == "table" and ns.db.infoBar or {}
	local s = ns.db.infoBar
	s.show = type(s.show) == "table" and s.show or {}
	return s
end

function ns.IsInfoBarOn()
	return Settings().on == true
end

function ns.SetInfoBar(on)
	Settings().on = on and true or false
	Refresh()
end

function ns.IsInfoBarPartOn(id)
	local v = Settings().show[id]
	if v == nil then
		return DEFAULT_SHOWN[id] == true or EXTRA_SHOWN[id] == true
	end
	return v == true
end

function ns.SetInfoBarPart(id, on)
	Settings().show[id] = on and true or false
	Refresh()
end

--- "fade" | "hide" | "stay"
function ns.InfoBarFightMode()
	local m = Settings().fight
	return (m == "hide" or m == "stay") and m or "fade"
end

function ns.SetInfoBarFightMode(m)
	Settings().fight = (m == "hide" or m == "stay") and m or nil
	Refresh()
end

function ns.InfoBarSize()
	return math.max(MIN_SIZE, math.min(MAX_SIZE, tonumber(Settings().size) or 1))
end

function ns.SetInfoBarSize(v)
	Settings().size = math.max(MIN_SIZE, math.min(MAX_SIZE, tonumber(v) or 1))
	Refresh()
end

--------------------------------------------------------------------------------
-- Reading. Each part returns text, colour key; or nil and the reason (for /mh infobar why).
--------------------------------------------------------------------------------
local function Secret(v)
	return issecretvalue ~= nil and issecretvalue(v)
end

--- A plain number, or nil (nothing there, or the client keeps it secret).
local function Num(v)
	if v == nil or Secret(v) or type(v) ~= "number" then
		return nil
	end
	return v
end

local function AtMaxLevel(level)
	if IsPlayerAtEffectiveMaxLevel then
		return IsPlayerAtEffectiveMaxLevel() and true or false
	end
	local max = GetMaxPlayerLevel and Num(GetMaxPlayerLevel())
	return max ~= nil and level >= max
end

--------------------------------------------------------------------------------
-- The XP of quests (31 Dec 2026). ns.QuestRewardXP is also what "I'm stuck on a quest" uses (ForeverStuck.lua).
--------------------------------------------------------------------------------
local FOREVER_TOP = 60 -- the raids are level 60 (ForeverRaidGuideData.lua); what the client calls the top is not measured

local function NoMoreXP(level)
	return (ns.IS_FOREVER and level >= FOREVER_TOP) or AtMaxLevel(level)
end

local asked = {} -- quests whose data was asked for, once each
--- The XP this quest gives, from the client itself: xp, percent of your level. Or nil, nil and why: "top" (highest
--- level), "zero" (the game has the data and says 0), "none" (no number yet; asked for, QUEST_DATA_LOAD_RESULT follows).
--- `totalXp, baseXp = GetQuestLogRewardXP(questID)`: Blizzard's own quest log shows the FIRST return (QuestInfo.lua), in
--- both games (research 11 Dec 2026, docs/forever/QUEST_XP_2026-12-11.md).
function ns.QuestRewardXP(q)
	if type(GetQuestLogRewardXP) ~= "function" then
		return nil, nil, "none"
	end
	local level, max = Num(UnitLevel("player")), Num(UnitXPMax("player"))
	if not level or NoMoreXP(level) then
		return nil, nil, "top"
	end
	local ok, xp = pcall(GetQuestLogRewardXP, q)
	xp = ok and Num(xp) or nil
	if xp and xp > 0 then
		return xp, max and max > 0 and math.floor(xp / max * 100 + 0.5) or nil
	end
	local okH, have = pcall(HaveQuestRewardData or function() end, q)
	if xp == 0 and okH and not Secret(have) and have == true then
		return nil, nil, "zero"
	end
	if not asked[q] and C_QuestLog and C_QuestLog.RequestLoadQuestByID then
		asked[q] = true
		pcall(C_QuestLog.RequestLoadQuestByID, q)
	end
	return nil, nil, "none"
end

local function AskQuest(fn, q)
	if type(fn) ~= "function" then
		return nil
	end
	local ok, v = pcall(fn, q)
	if not ok or Secret(v) then
		return nil
	end
	return v == true
end

local said = {} -- [questID] = { xp, ql, me, title }: what the game said last, to compare at the hand-in

--- Every quest in your log that is ready to hand in: { q, title, level, xp, pct, no = why there is no XP }, the sum, how
--- many gave no number, and how many quests were looked at.
local function ReadyQuests()
	local out, sum, missing, looked = {}, 0, 0, 0
	local log = C_QuestLog
	if not (log and log.GetNumQuestLogEntries and log.GetInfo) then
		return out, 0, 0, 0
	end
	local okN, count = pcall(log.GetNumQuestLogEntries)
	for i = 1, okN and Num(count) or 0 do
		local ok, info = pcall(log.GetInfo, i)
		local q = ok and type(info) == "table" and not info.isHeader and not info.isHidden and not info.isTask
			and Num(info.questID)
		if q and q > 0 then
			looked = looked + 1
			local ready, complete = AskQuest(log.ReadyForTurnIn, q), AskQuest(log.IsComplete, q)
			if (ready or complete) and not AskQuest(log.IsFailed, q) then
				local title = not Secret(info.title) and type(info.title) == "string" and info.title or ("#" .. q)
				local e = { q = q, title = title, level = Num(info.level), ready = ready, complete = complete }
				e.xp, e.pct, e.no = ns.QuestRewardXP(q)
				if e.xp then
					sum = sum + e.xp
					said[q] = { xp = e.xp, ql = e.level, me = Num(UnitLevel("player")), title = title }
				elseif e.no ~= "zero" then
					missing = missing + 1
				end
				out[#out + 1] = e
			end
		end
	end
	table.sort(out, function(a, b)
		if (a.xp or 0) ~= (b.xp or 0) then
			return (a.xp or 0) > (b.xp or 0)
		end
		return a.q < b.q
	end)
	return out, sum, missing, looked
end

--- You handed one in: keep what the game had said next to what you got.
local KEEP_CHECKS = 10
local function HandedIn(q, got)
	q, got = Num(q), Num(got)
	local s = q and said[q]
	if not s then
		return
	end
	said[q] = nil
	if not got or type(ns.db) ~= "table" then
		return
	end
	local list = type(ns.db.questXPCheck) == "table" and ns.db.questXPCheck or {}
	ns.db.questXPCheck = list
	table.insert(list, 1, { q = q, title = s.title, ql = s.ql, me = s.me, said = s.xp, got = got })
	for i = #list, KEEP_CHECKS + 1, -1 do
		list[i] = nil
	end
end

local xpPart -- 0..1 for the line under the bar; nil = no line
local questPart, restPart -- the lighter piece behind it, and the place of the blue mark (both 0..1, or nil)
local xpNow -- everything the level's tooltip tells: see ReadLevel

local function Big(n)
	return BreakUpLargeNumbers and BreakUpLargeNumbers(n) or tostring(n)
end

local function Percent(part, whole)
	return math.floor(part / whole * 100)
end

--- Is any other part than the level switched on?
local function OtherPartOn()
	for id in pairs(DEFAULT_SHOWN) do
		if id ~= "level" and ns.IsInfoBarPartOn(id) then
			return true
		end
	end
	return false
end

local function ReadLevel()
	xpPart, questPart, restPart, xpNow = nil, nil, nil, nil
	local level = Num(UnitLevel("player"))
	if not level or level < 1 then
		return nil, "the game gives no level yet"
	end
	local atMax = NoMoreXP(level)
	if atMax and not ns.IS_FOREVER and OtherPartOn() then
		return nil, "you are at the highest level, so it leaves the bar (it stays when it is the only part you chose)"
	end
	local text = ns:L("INFOBAR_LEVEL_FMT"):format(level)
	if atMax or (IsXPUserDisabled and IsXPUserDisabled()) then
		return text
	end
	local cur, max = Num(UnitXP("player")), Num(UnitXPMax("player"))
	if cur and max and max > 0 then
		xpPart = math.max(0, math.min(1, cur / max))
		text = text .. ("  {soft}%d%%|r"):format(math.floor(xpPart * 100))
		local now = { level = level, cur = cur, max = max, sum = 0, missing = 0 }
		xpNow = now
		if ns.IsInfoBarPartOn("quests") then
			local ok, list, sum, missing = pcall(ReadyQuests)
			if ok then
				now.quests, now.sum, now.missing = list, sum, missing
			else
				now.questError = tostring(list)
			end
			if now.sum > 0 then
				questPart = math.min(1 - xpPart, now.sum / max)
				local pct = Percent(now.sum, max)
				-- Enough for the next level: say so with that level's number, so 100% needs no sum in your head.
				now.levelUp = cur + now.sum >= max
				text = text .. (" {quest}+%s%%%s|r"):format(pct > 0 and pct or "<1",
					now.levelUp and (" = " .. ns:L("INFOBAR_LEVEL_FMT"):format(level + 1)) or "")
			end
		end
		if ns.IsInfoBarPartOn("rested") then
			local rested = GetXPExhaustion and Num(GetXPExhaustion())
			if rested and rested > 0 then
				now.rested = rested
				restPart = math.min(1, (cur + rested) / max)
				local pct = Percent(rested, max)
				text = text .. "  {rested}" .. ns:L("INFOBAR_RESTED_FMT"):format(pct > 0 and pct or 1) .. "|r"
			end
		end
	end
	return text
end

--- The most worn item, the same number as the durability warning in this game.
local function ReadGear()
	local low, limit
	if ns.ForeverDurabilityParts then
		low, limit = ns.ForeverDurabilityParts()
	elseif ns.GetDurabilityState then
		low = ns.GetDurabilityState()
		limit = ns.GetDurabilityThreshold and ns.GetDurabilityThreshold()
	else
		return nil, "the durability module is not loaded"
	end
	if not low then
		return nil, "nothing you wear can wear out"
	end
	return ("%d%%"):format(math.floor(low + 0.5)), (low < (limit or 25) and "bad") or (low < 50 and "warn") or "good"
end

--- Free slots in the ordinary bags (bag family 0): a free arrow slot is no room for loot.
local function ReadBags()
	local get = C_Container and C_Container.GetContainerNumFreeSlots
	if not get then
		return nil, "the game has no bag count here"
	end
	local free, read = 0, 0
	for bag = 0, NUM_BAG_SLOTS or 4 do
		local ok, n, family = pcall(get, bag)
		n = ok and Num(n)
		if n and (family == nil or family == 0) then
			free, read = free + n, read + 1
		end
	end
	if read == 0 then
		return nil, "no bag could be read"
	end
	return ns:L("INFOBAR_BAGS_FMT"):format(free), (free == 0 and "bad") or (free <= BAG_LOW and "warn") or nil
end

local function Coin(r, g, b)
	return ("|T%s:8:8:1:0:32:32:0:32:0:32:%d:%d:%d|t"):format(DISC, r, g, b)
end
local GOLD, SILVER, COPPER = Coin(242, 196, 60), Coin(201, 206, 214), Coin(200, 116, 58)

--- An amount with small coins, also for the gold per hour window (GoldRate.lua).
local function MoneyText(money)
	local g, s, c = math.floor(money / 10000), math.floor(money / 100) % 100, money % 100
	if g >= 1000 then
		-- From a thousand gold on, silver and copper only take room.
		return (BreakUpLargeNumbers and BreakUpLargeNumbers(g) or tostring(g)) .. GOLD
	elseif g > 0 then
		return ("%d%s %d%s %d%s"):format(g, GOLD, s, SILVER, c, COPPER)
	elseif s > 0 then
		return ("%d%s %d%s"):format(s, SILVER, c, COPPER)
	end
	return ("%d%s"):format(c, COPPER)
end
ns.MHMoneyText = MoneyText

local function ReadGold()
	local money = GetMoney and Num(GetMoney())
	if not money then
		return nil, "the game gives no amount"
	end
	return MoneyText(money)
end

local function ReadCoords()
	if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then
		return nil, "the game has no map position here"
	end
	local map = Num(C_Map.GetBestMapForUnit("player"))
	if not map then
		return nil, "the game says no map for this place"
	end
	local ok, pos = pcall(C_Map.GetPlayerMapPosition, map, "player")
	if not ok or not pos then
		return nil, ("the game gives no position on map %d (normal in a dungeon or raid)"):format(map)
	end
	local x, y = pos:GetXY()
	x, y = Num(x), Num(y)
	if not x or not y then
		return nil, "the position is secret or empty"
	end
	if x == 0 and y == 0 then
		return nil, "the position is 0, 0 (not on this map)"
	end
	return ("%.1f, %.1f"):format(x * 100, y * 100)
end

local function ReadFps()
	local fps = GetFramerate and Num(GetFramerate())
	if not fps then
		return nil, "the game gives no frame rate"
	end
	return ns:L("INFOBAR_FPS_FMT"):format(math.floor(fps + 0.5))
end

--- The world server's delay; the home server's when the world one is not there yet.
local function ReadPing()
	if not GetNetStats then
		return nil, "the game gives no ping"
	end
	local _, _, home, world = GetNetStats()
	home, world = Num(home), Num(world)
	local ms = world and world > 0 and world or home
	if not ms then
		return nil, "the game gives no ping"
	end
	return ns:L("INFOBAR_PING_FMT"):format(math.floor(ms + 0.5))
end

-- What a click does. Only for /mh infobar why: is the window there after the click?
local function Shown(name)
	local f = rawget(_G, name)
	return type(f) == "table" and f.IsShown ~= nil and f:IsShown() == true
end

local function CharacterOpen()
	return Shown("CharacterFrame")
end

local function BagsOpen()
	if Shown("ContainerFrameCombinedBags") then
		return true
	end
	return IsBagOpen ~= nil and IsBagOpen(0) and true or false
end

local function GoRepair()
	return ns.ForeverRepairGoNearest and ns.ForeverRepairGoNearest()
end

-- In the order on the bar. click = the tooltip's line about a click; run = our own code does it; target = the game's own
-- button, clicked by a secure button (keys = the player's key for the same thing). icon = place in icons.tga. moving = no
-- event says it changed, so it is looked at on a timer; such a part keeps its widest width, or the bar would tremble with
-- every number.
local PARTS = {
	{ id = "level", icon = 0, read = ReadLevel, name = "INFOBAR_P_LEVEL", click = "INFOBAR_CLICK_LEVEL",
		target = "CharacterMicroButton", keys = { "TOGGLECHARACTER0" }, isOpen = CharacterOpen },
	{ id = "gear", icon = 1, read = ReadGear, name = "INFOBAR_P_GEAR" }, -- its click: just below, it differs per game
	{ id = "bags", icon = 2, read = ReadBags, name = "INFOBAR_P_BAGS", click = "INFOBAR_CLICK_BAGS",
		target = "MainMenuBarBackpackButton", keys = { "OPENALLBAGS", "TOGGLEBACKPACK" }, isOpen = BagsOpen },
	-- 31 Dec 2026 (Rob: gold per hour): the gold opens that window (GoldRate.lua).
	{ id = "gold", icon = 3, read = ReadGold, name = "INFOBAR_P_GOLD", click = "INFOBAR_CLICK_GOLD", run = function()
		if ns.ToggleGoldRate then
			ns.ToggleGoldRate()
		end
	end },
	{ id = "coords", icon = 4, read = ReadCoords, name = "INFOBAR_P_COORDS", moving = true },
	{ id = "fps", icon = 5, read = ReadFps, name = "INFOBAR_P_FPS", moving = true },
	{ id = "ping", icon = 6, read = ReadPing, name = "INFOBAR_P_PING", moving = true },
}
for _, p in ipairs(PARTS) do
	p.desc = p.name .. "_DESC"
	if p.id == "level" and not ns.IS_FOREVER then
		p.desc = "INFOBAR_P_LEVEL_DESC_MAX" -- Midnight: it leaves the bar at the highest level
	end
	if p.id == "gear" then
		if ns.IS_FOREVER then
			p.click, p.run = "INFOBAR_CLICK_GEAR", GoRepair
		else
			p.click, p.target = "INFOBAR_CLICK_LEVEL", "CharacterMicroButton"
			p.keys, p.isOpen = { "TOGGLECHARACTER0" }, CharacterOpen
		end
	end
end
local ICON_COUNT = 8

--------------------------------------------------------------------------------
-- The bar
--------------------------------------------------------------------------------
local COLORS = {
	forever = { fill = { 0.106, 0.067, 0.043, 0.92 }, line = { 0.690, 0.416, 0.204 }, icon = { 0.851, 0.561, 0.306 },
		text = { 0.953, 0.902, 0.812 }, soft = "|cffe9b98a", xp = { 0.604, 0.361, 1 } },
	look = { fill = { 0.106, 0.086, 0.200, 0.92 }, line = { 0.561, 0.471, 0.722 }, icon = { 0.788, 0.659, 1 },
		text = { 0.945, 0.933, 0.980 }, soft = "|cffc9a8ff", xp = { 0.788, 0.659, 1 } },
	classic = { fill = { 0.06, 0.06, 0.08, 0.92 }, line = { 0.55, 0.47, 0.28 }, icon = { 1, 0.82, 0.2 },
		text = { 1, 1, 1 }, soft = "|cffffd133", xp = { 0.604, 0.361, 1 } },
}
-- Rested is blue on the game's own XP bar too.
local RESTED = { 0.36, 0.70, 1 }

--- The quests' piece: the bar's own XP colour, mixed with white.
local function QuestColor(c)
	return c.xp[1] + (1 - c.xp[1]) * 0.55, c.xp[2] + (1 - c.xp[2]) * 0.55, c.xp[3] + (1 - c.xp[3]) * 0.55
end

local function Code(r, g, b)
	return ("|cff%02x%02x%02x"):format(math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5))
end

local STATE = { good = { 0.561, 0.878, 0.541 }, warn = { 1, 0.651, 0.239 }, bad = { 1, 0.416, 0.353 } }

local function Palette()
	if ns.IS_FOREVER then
		return COLORS.forever
	elseif ns.IsClassicLookEnabled and ns:IsClassicLookEnabled() then
		return COLORS.classic
	end
	return COLORS.look
end
ns.InfoBarPalette = Palette

--- The place is kept in screen units, so a change of size leaves the bar where it is.
local function Place()
	local pos = Settings().pos
	local size = ns.InfoBarSize()
	bar:SetScale(size)
	bar:ClearAllPoints()
	if type(pos) == "table" and pos.point then
		bar:SetPoint(pos.point, UIParent, pos.relPoint or pos.point, (tonumber(pos.x) or 0) / size, (tonumber(pos.y) or 0) / size)
	else
		bar:SetPoint("TOP", UIParent, "TOP", 0, -30 / size)
	end
end

local function StopDrag(self)
	if not self._dragging then
		return
	end
	self._dragging = nil
	self:StopMovingOrSizing()
	local point, _, relPoint, x, y = self:GetPoint()
	if point then
		local size = self:GetScale() or 1
		Settings().pos = { point = point, relPoint = relPoint, x = (x or 0) * size, y = (y or 0) * size }
	end
end

--------------------------------------------------------------------------------
-- Clicks
--------------------------------------------------------------------------------
--- The player's own key for what a part's click opens, as the game writes it; nil when there is none.
local function KeyText(p)
	for _, action in ipairs(p.keys or {}) do
		local k = GetBindingKey and GetBindingKey(action)
		if type(k) == "string" and k ~= "" then
			local t = GetBindingText and GetBindingText(k)
			return type(t) == "string" and t ~= "" and t or k
		end
	end
	return nil
end

local function GameButton(p)
	local b = p.target and rawget(_G, p.target)
	return type(b) == "table" and b.Click and b or nil
end

--- Which part is under the mouse (from half the gap before its picture to half the gap after its text).
local function PartUnderMouse()
	local left, scale = bar:GetLeft(), bar:GetEffectiveScale()
	if not left or not scale or scale == 0 then
		return nil
	end
	local x = GetCursorPosition() / scale - left
	for _, p in ipairs(PARTS) do
		local w = bar.parts[p.id]
		if w.value and w.x0 and x >= w.x0 and x < w.x1 then
			return p
		end
	end
	return nil
end

local function HideTip()
	bar.glow:Hide()
	bar._tipPart = nil
	if GameTooltip:IsOwned(bar) then
		GameTooltip:Hide()
	end
end

local TIP_QUESTS = 8 -- so many by name; the rest as a number

--- The level's tooltip: XP now, every quest that is ready with its XP, what is left after that, rested.
local function XPTip()
	local x = xpNow
	if not x then
		return
	end
	local qr, qg, qb = QuestColor(Palette())
	GameTooltip:AddLine(" ")
	GameTooltip:AddLine(ns:L("INFOBAR_XPTIP_NOW_FMT"):format(Big(x.cur), Big(x.max), Percent(x.cur, x.max)), 1, 1, 1, true)
	if x.quests then
		GameTooltip:AddLine(" ")
		if #x.quests == 0 then
			GameTooltip:AddLine(ns:L("INFOBAR_XPTIP_NOQUESTS"), 0.85, 0.85, 0.85, true)
		else
			GameTooltip:AddLine(ns:L("INFOBAR_XPTIP_QUESTS"), qr, qg, qb, true)
			for i, e in ipairs(x.quests) do
				if i > TIP_QUESTS then
					GameTooltip:AddLine(ns:L("INFOBAR_XPTIP_MORE_FMT"):format(#x.quests - TIP_QUESTS), 0.6, 0.6, 0.6)
					break
				end
				local right = e.xp and ("+" .. Big(e.xp)) or e.no == "zero" and "0" or ns:L("INFOBAR_XPTIP_NONUMBER")
				GameTooltip:AddDoubleLine(e.title, right, 1, 1, 1, e.xp and 1 or 0.6, e.xp and 1 or 0.6, e.xp and 1 or 0.6)
			end
			if x.sum > 0 then
				GameTooltip:AddLine(ns:L("INFOBAR_XPTIP_SUM_FMT"):format(Big(x.sum), Percent(x.sum, x.max)), qr, qg, qb, true)
			end
			if x.missing > 0 then
				GameTooltip:AddLine(ns:L("INFOBAR_XPTIP_MISSING_FMT"):format(x.missing), 1, 0.65, 0.24, true)
			end
		end
	end
	if x.levelUp then
		GameTooltip:AddLine(ns:L("INFOBAR_XPTIP_LEVELUP_FMT"):format(x.level + 1), 0.5, 1, 0.5, true)
	else
		GameTooltip:AddLine(ns:L(x.sum > 0 and "INFOBAR_XPTIP_LEFT_FMT" or "INFOBAR_XPTIP_NEED_FMT"):format(
			Big(x.max - x.cur - x.sum), x.level + 1), 1, 1, 1, true)
	end
	if x.rested then
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine(ns:L("INFOBAR_XPTIP_RESTED_FMT"):format(Big(x.rested), Percent(x.rested, x.max)),
			RESTED[1], RESTED[2], RESTED[3], true)
	end
	GameTooltip:AddLine(" ")
end

--- The tooltip of one part (p = nil: of the bar itself), and a soft light behind a part you can click.
local function ShowTip(p)
	bar._tipPart = p or false
	GameTooltip:SetOwner(bar, "ANCHOR_BOTTOM")
	GameTooltip:SetText(ns:L(p and p.name or "SETWIN_C_INFOBAR"), 1, 0.9, 0.6)
	local canClick = false
	if p then
		GameTooltip:AddLine(ns:L(p.desc), 0.85, 0.85, 0.85, true)
		if p.id == "level" then
			XPTip()
		end
		local w = bar.parts[p.id]
		local key = KeyText(p)
		key = key and ("  |cffffffff[" .. key .. "]|r") or ""
		canClick = p.run ~= nil or (w.click ~= nil and w.click:IsShown())
		if p.click and canClick then
			GameTooltip:AddLine(ns:L(p.click) .. key, 0.5, 1, 0.5, true)
		elseif p.click then
			GameTooltip:AddLine(ns:L("INFOBAR_NOCLICK") .. key, 1, 0.65, 0.24, true)
		end
		GameTooltip:AddLine(" ")
	end
	GameTooltip:AddLine(ns:L("INFOBAR_TIP"), 0.6, 0.6, 0.6, true)
	if ns.AddSwitchOffHint then
		ns.AddSwitchOffHint(GameTooltip)
	end
	GameTooltip:Show()
	bar.glow:SetShown(canClick)
	if canClick then
		local w, c = bar.parts[p.id], Palette()
		bar.glow:SetVertexColor(c.icon[1], c.icon[2], c.icon[3], 0.18)
		bar.glow:ClearAllPoints()
		bar.glow:SetPoint("LEFT", bar, "LEFT", math.max(w.x0, 4), 0)
		bar.glow:SetWidth(math.max(1, math.min(w.x1, bar:GetWidth() - 4) - math.max(w.x0, 4)))
	end
end

local function StartDrag()
	bar._dragging, bar._dragged = true, true
	HideTip()
	bar:StartMoving()
end

local function Wheel(_, delta)
	if IsShiftKeyDown() then
		ns.SetInfoBarSize(ns.InfoBarSize() + (delta > 0 and 0.05 or -0.05))
		if ns.SyncNativeSetting then
			ns.SyncNativeSetting("mh_infoBarSize", ns.InfoBarSize())
		end
	end
end

local lastClick = {} -- by part: { open = was the window there after the click } (for /mh infobar why)

--- The secure button over one part. Everything the bar does with the mouse goes on working on it: dragging, Shift+scroll,
--- right-click, the tooltip. Only the left click is the secure one.
local function MakeClick(p, w)
	local target = GameButton(p)
	if not target then
		w.clickWhy = ("the game's own button %s is not there"):format(p.target)
		return nil
	end
	if not RegisterStateDriver then
		w.clickWhy = "this client has no secure state driver"
		return nil
	end
	-- No name: an invisible click area, not a window (lint [25]).
	local b = CreateFrame("Button", nil, UIParent, "SecureActionButtonTemplate")
	b:Hide()
	b:RegisterForClicks("LeftButtonUp", "LeftButtonDown")
	b:SetAttribute("useOnKeyDown", false) -- on letting go, so a drag is not a click
	b:SetAttribute("*type1", "click")
	b:SetAttribute("clickbutton", target)
	b:RegisterForDrag("LeftButton")
	b:EnableMouseWheel(true)
	RegisterStateDriver(b, "visibility", "[combat] hide; nil")
	b:SetScript("OnDragStart", StartDrag)
	b:SetScript("OnDragStop", function()
		StopDrag(bar)
	end)
	b:SetScript("OnMouseWheel", Wheel)
	b:SetScript("OnEnter", function()
		ShowTip(p)
	end)
	b:SetScript("OnLeave", HideTip)
	b:HookScript("OnMouseUp", function(_, button)
		if button == "RightButton" and ns.OpenSwitchOffMenu then
			ns.OpenSwitchOffMenu(bar, { var = "mh_infoBar" })
		end
	end)
	b:HookScript("PostClick", function(_, _, down)
		if down then
			return
		end
		local c = {}
		lastClick[p.id] = c
		C_Timer.After(0.3, function()
			c.open = p.isOpen()
		end)
	end)
	b:SetScript("OnUpdate", function(self, passed)
		self.wait = (self.wait or 0) + passed
		if bar._dragging or self.wait >= 0.2 then
			self.wait = 0
			PlaceClicks()
		end
	end)
	w.clickWhy = nil
	return b
end

--- Put each secure button over its part, or away. Outside a fight only; in a fight the state driver has hidden them.
function PlaceClicks()
	if InCombatLockdown() then
		return
	end
	local live = bar and bar:IsShown() and bar:IsMouseEnabled() and ns.IsInfoBarOn() and not inFight
	for _, p in ipairs(PARTS) do
		local w = bar and p.target and bar.parts[p.id]
		if w then
			local want = live and w.value ~= nil and w.x0 ~= nil
			if want and not w.click then
				w.click = MakeClick(p, w)
			end
			local b = w.click
			local left, bottom = bar:GetLeft(), bar:GetBottom()
			if b and want and left and bottom then
				local s = bar:GetEffectiveScale() / UIParent:GetEffectiveScale()
				local x, y, width, height = (left + w.x0) * s, bottom * s, (w.x1 - w.x0) * s, HEIGHT * s
				local sig = ("%.1f %.1f %.1f %.1f"):format(x, y, width, height)
				if b.sig ~= sig then
					b.sig = sig
					b:ClearAllPoints()
					b:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", x, y)
					b:SetSize(width, height)
				end
				b:SetFrameStrata(bar:GetFrameStrata())
				b:SetFrameLevel(bar:GetFrameLevel() + 5)
				b:Show()
			elseif b then
				b:Hide()
			end
		end
	end
end

local function Build()
	if bar then
		return bar
	end
	local f = CreateFrame("Frame", "MidnightHelperInfoBar", UIParent)
	f:SetFrameStrata("LOW")
	f:SetSize(120, HEIGHT)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f:EnableMouseWheel(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", StartDrag)
	f:SetScript("OnDragStop", StopDrag)
	f:SetScript("OnMouseWheel", Wheel)
	f:SetScript("OnEnter", function(self)
		ShowTip(PartUnderMouse())
		self:SetScript("OnUpdate", function()
			if self._dragging then
				return
			end
			local p = PartUnderMouse()
			if (p or false) ~= self._tipPart then
				ShowTip(p)
			end
		end)
	end)
	f:SetScript("OnLeave", function(self)
		self:SetScript("OnUpdate", nil)
		HideTip()
	end)
	-- A click on a part our own code answers. Letting go after a drag is no click.
	f:SetScript("OnMouseDown", function(self)
		self._dragged = nil
	end)
	f:SetScript("OnMouseUp", function(self, button)
		if button ~= "LeftButton" or self._dragged or not self:IsMouseOver() then
			return
		end
		local p = PartUnderMouse()
		if p and p.run then
			lastClick[p.id] = { ran = true }
			p.run()
		end
	end)
	if ns.AttachSwitchOff then
		ns.AttachSwitchOff(f, { var = "mh_infoBar" })
	end
	f.box = ns.RoundBox and ns.RoundBox(f, HEIGHT / 2)
	f.glow = f:CreateTexture(nil, "BORDER")
	f.glow:SetTexture(SOLID)
	f.glow:SetHeight(HEIGHT - 6)
	f.glow:Hide()
	f.xpBack = f:CreateTexture(nil, "ARTWORK", nil, 0)
	f.xpBack:SetTexture(SOLID)
	f.xpBack:SetVertexColor(0, 0, 0, 0.8)
	f.xpBack:SetHeight(2)
	f.xpBack:SetPoint("BOTTOMLEFT", PAD, 2)
	f.xpBack:SetPoint("BOTTOMRIGHT", -PAD, 2)
	f.xp = f:CreateTexture(nil, "ARTWORK", nil, 1)
	f.xp:SetTexture(SOLID)
	f.xp:SetHeight(2)
	f.xp:SetPoint("BOTTOMLEFT", PAD, 2)
	f.quest = f:CreateTexture(nil, "ARTWORK", nil, 2)
	f.quest:SetTexture(SOLID)
	f.quest:SetHeight(2)
	f.quest:Hide()
	f.rest = f:CreateTexture(nil, "ARTWORK", nil, 3)
	f.rest:SetTexture(SOLID)
	f.rest:SetVertexColor(RESTED[1], RESTED[2], RESTED[3])
	f.rest:SetSize(2, 5)
	f.rest:Hide()
	f.parts = {}
	for _, p in ipairs(PARTS) do
		local w = {}
		w.icon = f:CreateTexture(nil, "ARTWORK")
		w.icon:SetTexture(ICONS)
		w.icon:SetTexCoord(p.icon / ICON_COUNT, (p.icon + 1) / ICON_COUNT, 0, 1)
		w.icon:SetSize(ICON, ICON)
		w.text = f:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
		w.text:SetJustifyH("LEFT")
		f.parts[p.id] = w
	end
	f:Hide()
	bar = f
	return f
end

--- Read every chosen part and lay the bar out. onlyMoving = the timer: the other parts keep what they had.
local function Fill(onlyMoving)
	local c = Palette()
	local x, n = PAD, 0
	if not onlyMoving then
		xpPart, questPart, restPart, xpNow = nil, nil, nil, nil
	end
	for _, p in ipairs(PARTS) do
		local w = bar.parts[p.id]
		local on = ns.IsInfoBarPartOn(p.id)
		if not on then
			w.value, w.why, w.widest = nil, "switched off in the settings", nil
		elseif p.moving or not onlyMoving then
			local ok, text, state = pcall(p.read)
			if ok and text then
				w.value, w.why = text, nil
				local ink = state and STATE[state] or c.text
				w.text:SetTextColor(ink[1], ink[2], ink[3])
				ink = state and state ~= "good" and STATE[state] or c.icon
				w.icon:SetVertexColor(ink[1], ink[2], ink[3])
				w.text:SetText((text:gsub("{soft}", c.soft):gsub("{quest}", Code(QuestColor(c)))
					:gsub("{rested}", Code(RESTED[1], RESTED[2], RESTED[3]))))
			else
				w.value, w.why, w.widest = nil, ok and state or ("error: " .. tostring(text)), nil
			end
		end
		w.icon:SetShown(w.value ~= nil)
		w.text:SetShown(w.value ~= nil)
		if w.value then
			local width = math.ceil(w.text:GetStringWidth() or 0)
			if p.moving then
				width = math.max(width, w.widest or 0)
				w.widest = width
			end
			w.icon:ClearAllPoints()
			w.icon:SetPoint("LEFT", bar, "LEFT", x, 1)
			w.text:ClearAllPoints()
			w.text:SetPoint("LEFT", bar, "LEFT", x + ICON + ICON_GAP, 1)
			w.x0 = x - GAP / 2
			x = x + ICON + ICON_GAP + width + GAP
			w.x1 = x - GAP / 2
			n = n + 1
		end
	end
	local total = x - GAP + PAD
	if n > 0 then
		bar:SetWidth(total)
	end
	local line = xpPart ~= nil and n > 0
	bar.xpBack:SetShown(line)
	bar.xp:SetShown(line and xpPart > 0)
	if line and xpPart > 0 then
		bar.xp:SetWidth(math.max(1, (total - 2 * PAD) * xpPart))
	end
	local long = total - 2 * PAD
	bar.quest:SetShown(line and questPart ~= nil and questPart > 0)
	if line and questPart and questPart > 0 then
		bar.quest:ClearAllPoints()
		bar.quest:SetPoint("BOTTOMLEFT", PAD + long * xpPart, 2)
		bar.quest:SetWidth(math.max(1, long * questPart))
	end
	bar.rest:SetShown(line and restPart ~= nil)
	if line and restPart then
		bar.rest:ClearAllPoints()
		bar.rest:SetPoint("BOTTOMLEFT", PAD + math.max(0, long * restPart - 2), 1)
	end
	return n
end

--- An empty bar (only coordinates chosen, and you are in a dungeon) is invisible and catches no mouse; it comes back by
--- itself when there is something to show again.
local function Appear(n)
	bar:SetAlpha(n == 0 and 0 or bar._alpha or 1)
	bar:EnableMouse(n > 0 and not inFight)
	bar:EnableMouseWheel(n > 0 and not inFight)
	if n == 0 or inFight then
		HideTip()
	end
end

local ticker
local function Timer(want)
	if want and not ticker and C_Timer and C_Timer.NewTicker then
		ticker = C_Timer.NewTicker(MOVING_EVERY, function()
			if bar and bar:IsShown() then
				Appear(Fill(true))
				PlaceClicks()
			end
		end)
	elseif not want and ticker then
		ticker:Cancel()
		ticker = nil
	end
end

local why = "not drawn yet"

function Refresh()
	if not ns.IsInfoBarOn() then
		why = "the switch is off"
		Timer(false)
		if bar then
			StopDrag(bar)
			bar:Hide()
			PlaceClicks()
		end
		return
	end
	local f = Build()
	local moving = false
	for _, p in ipairs(PARTS) do
		moving = moving or (p.moving and ns.IsInfoBarPartOn(p.id))
	end
	local mode = ns.InfoBarFightMode()
	if inFight and mode == "hide" then
		why = "you are in a fight and the setting says hide"
		Timer(false)
		StopDrag(f)
		f:Hide()
		PlaceClicks()
		return
	end
	if not f._dragging then
		Place()
	end
	local c = Palette()
	if f.box then
		f.box:Paint(c.fill, c.line)
	end
	f.xp:SetVertexColor(c.xp[1], c.xp[2], c.xp[3])
	f.quest:SetVertexColor(QuestColor(c))
	local n = Fill(false)
	if inFight then
		StopDrag(f)
	end
	f._alpha = inFight and mode == "fade" and FADED or 1
	Appear(n)
	f:Show()
	PlaceClicks()
	Timer(moving)
	if n == 0 then
		why = "there is nothing to show: no part is on, or none can be read"
	elseif inFight then
		why = mode == "fade" and "on screen, faded: you are in a fight" or "on screen (in a fight, not faded)"
	else
		why = "on screen"
	end
end
ns.RefreshInfoBar = Refresh

--------------------------------------------------------------------------------
-- /mh infobar [why]
--------------------------------------------------------------------------------
--- What a click on this part does right now, and what the last one did.
local function ClickText(p, w)
	if p.id == "gold" then
		return "opens or closes gold per hour" .. (lastClick[p.id] and "; clicked" or "; not clicked yet")
	elseif p.run then
		return "sets the arrow to the nearest repairer" .. (lastClick[p.id] and ("; clicked, " .. (ns.ForeverRepairWhy
			and ns.ForeverRepairWhy() or "no answer")) or "; not clicked yet")
	elseif not p.target then
		return "nothing"
	end
	local what = p.isOpen == CharacterOpen and "opens the character window" or "opens the bags"
	local key = "; your key: " .. (KeyText(p) or "none")
	if not w.click then
		return ("does nothing now: %s%s"):format(w.clickWhy or "the button is made when the part is on the bar, outside a fight", key)
	end
	local target = GameButton(p)
	local c = lastClick[p.id]
	return ("%s through the game's button %s (%s)%s; %s%s"):format(what, p.target,
		target and target.IsEnabled and not target:IsEnabled() and "|cffff5555switched off by the game|r" or "ready",
		w.click:IsShown() and "" or ", put away now",
		not c and "not clicked yet" or c.open == nil and "just clicked" or
			c.open and "after the last click it was open" or "after the last click it was closed", key)
end

--- Per quest that is ready: what the game says and whether it counts. Also when the switch or the bar is off.
local function ReportXP()
	local level, cur, max = Num(UnitLevel("player")), Num(UnitXP("player")), Num(UnitXPMax("player"))
	if not (level and cur and max and max > 0) then
		print("  quest XP: the game gives no XP numbers now")
		return
	elseif NoMoreXP(level) then
		print("  quest XP: you are at the highest level, so nothing is shown")
		return
	elseif IsXPUserDisabled and IsXPUserDisabled() then
		print("  quest XP: your XP is switched off in the game, so nothing is shown")
		return
	end
	local ok, list, sum, missing, looked = pcall(ReadyQuests)
	if not ok then
		print("  quest XP: error: " .. tostring(list))
		return
	end
	print(("  quest XP (%s): level %d, %d of %d; %d quest(s) looked at, %d ready, together +%d (%d%%), %d without a number"):format(
		ns.IsInfoBarPartOn("quests") and "on" or "off", level, cur, max, looked, #list, sum, Percent(sum, max), missing))
	for _, e in ipairs(list) do
		print(("     %d %s: quest level %s, %s (ready %s, complete %s)"):format(e.q, e.title, tostring(e.level or "?"),
			e.xp and ("+%d, counted"):format(e.xp) or e.no == "zero" and "the game says 0" or "NO number, not counted",
			tostring(e.ready), tostring(e.complete)))
	end
	local rested = GetXPExhaustion and Num(GetXPExhaustion())
	print(("  rested XP (%s): %s"):format(ns.IsInfoBarPartOn("rested") and "on" or "off",
		rested and ("%d (%d%%)"):format(rested, Percent(rested, max)) or "none"))
	local checks = type(ns.db) == "table" and type(ns.db.questXPCheck) == "table" and ns.db.questXPCheck or {}
	print(("  handed in, what the game said before and what you got (%d kept):"):format(#checks))
	for _, k in ipairs(checks) do
		print(("     %s: quest level %s, you %s: said %d, got %d%s"):format(tostring(k.title), tostring(k.ql or "?"),
			tostring(k.me or "?"), k.said, k.got, k.said == k.got and " (the same)" or " |cffff9933(different)|r"))
	end
end

local function Report()
	Refresh()
	local s = Settings()
	print(PREFIX .. ("info bar: %s. %s."):format(ns.IsInfoBarOn() and "on" or "off", why))
	if bar then
		for _, p in ipairs(PARTS) do
			local w = bar.parts[p.id]
			local shown = w.value and w.text:GetText()
			print(("  %s: %s"):format(ns:L(p.name), ns.IsInfoBarOn() and (shown or ("nothing, " .. tostring(w.why))) or "-"))
			if ns.IsInfoBarOn() and w.value then
				print("     click: " .. ClickText(p, w))
			end
		end
	end
	ReportXP()
	local pos = type(s.pos) == "table" and s.pos
	print(("  in a fight: %s; size %d%%; place: %s"):format(ns.InfoBarFightMode(), math.floor(ns.InfoBarSize() * 100 + 0.5),
		pos and ("%s %.0f, %.0f"):format(tostring(pos.point), pos.x or 0, pos.y or 0) or "the default, top middle"))
end

function ns.InfoBarSlash(arg)
	arg = (arg or ""):lower()
	if arg == "why" or arg == "check" then
		Report()
		return
	end
	local on = not ns.IsInfoBarOn()
	ns.SetInfoBar(on)
	if ns.SyncNativeSetting then
		ns.SyncNativeSetting("mh_infoBar", on)
	end
	if ns.RefreshAllSettingsPanel then
		ns.RefreshAllSettingsPanel()
	end
	print(PREFIX .. ns:L(on and "INFOBAR_ON" or "INFOBAR_OFF"))
end

--------------------------------------------------------------------------------
-- When something changed
--------------------------------------------------------------------------------
local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED" }) do
	ev:RegisterEvent(e)
end
for _, e in ipairs({ "PLAYER_XP_UPDATE", "PLAYER_LEVEL_UP", "PLAYER_MONEY", "BAG_UPDATE_DELAYED" }) do
	ev:RegisterEvent(e)
end
for _, e in ipairs({ "UPDATE_INVENTORY_DURABILITY", "PLAYER_EQUIPMENT_CHANGED" }) do
	ev:RegisterEvent(e)
end
-- For the quests and rested XP. In a pcall: a game that does not know one of these names gives an error on it.
local XP_EVENTS = { QUEST_LOG_UPDATE = "quests", QUEST_DATA_LOAD_RESULT = "quests", QUEST_TURNED_IN = "quests",
	UPDATE_EXHAUSTION = "rested", PLAYER_UPDATE_RESTING = "rested" }
for e in pairs(XP_EVENTS) do
	pcall(ev.RegisterEvent, ev, e)
end
local queued = false
ev:SetScript("OnEvent", function(_, event, a1, a2)
	if event == "QUEST_TURNED_IN" then
		HandedIn(a1, a2)
	end
	-- These come often; without their part on the bar there is nothing to draw.
	if XP_EVENTS[event] and not (ns.IsInfoBarPartOn("level") and ns.IsInfoBarPartOn(XP_EVENTS[event])) then
		return
	end
	if event == "PLAYER_REGEN_DISABLED" then
		inFight = true
	elseif event == "PLAYER_REGEN_ENABLED" then
		inFight = false
	elseif event == "PLAYER_LOGIN" or event == "PLAYER_ENTERING_WORLD" then
		inFight = InCombatLockdown and InCombatLockdown() and true or false
	else
		-- Looting gives a handful of these in one moment: draw once. After a level-up the new numbers are there a
		-- moment later, so waiting is also right.
		if not queued and ns.IsInfoBarOn() and C_Timer and C_Timer.After then
			queued = true
			C_Timer.After(0.2, function()
				queued = false
				Refresh()
			end)
		end
		return
	end
	Refresh()
end)

do
	local orig = ns.RefreshLocaleUI
	function ns:RefreshLocaleUI()
		if orig then
			orig(self)
		end
		Refresh()
	end
end
