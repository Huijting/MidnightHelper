local _, ns = ...

--[[
	InfoBar.lua — a small loose bar with your level and XP, gear, free bag slots and gold (both games).
	Rob, 23 Dec 2026, on our example pictures (via Sparring 21-12): design B, off by default. "Ik volg sowieso jouw advies,
	dus ga voorlopig maar door en toon maar initiatief."

	  - Off until the player switches it on (Settings > On-screen buttons > Info bar, /mh infobar, or the card in /mh new).
	  - Coordinates, frames per second and ping are off by default: the game can show those three itself.
	  - Drag it anywhere (it remembers its place), Shift+scroll or the setting for the size, right-click for the switch.
	  - In a fight it fades (or hides, or stays: a setting) and never catches a click.
	  - Nothing here is secure, so showing, hiding and fading in a fight is allowed.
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

--------------------------------------------------------------------------------
-- What the player chose: ns.db.infoBar = { on, size, fight, pos, show = { <part> = bool } }
--------------------------------------------------------------------------------
local DEFAULT_SHOWN = { level = true, gear = true, bags = true, gold = true, coords = false, fps = false, ping = false }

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
		return DEFAULT_SHOWN[id] == true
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

local xpPart -- 0..1 for the line under the bar; nil = no line

local function ReadLevel()
	xpPart = nil
	local level = Num(UnitLevel("player"))
	if not level or level < 1 then
		return nil, "the game gives no level yet"
	end
	local text = ns:L("INFOBAR_LEVEL_FMT"):format(level)
	if AtMaxLevel(level) or (IsXPUserDisabled and IsXPUserDisabled()) then
		return text
	end
	local cur, max = Num(UnitXP("player")), Num(UnitXPMax("player"))
	if cur and max and max > 0 then
		xpPart = math.max(0, math.min(1, cur / max))
		text = text .. ("  {soft}%d%%|r"):format(math.floor(xpPart * 100))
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

local function ReadGold()
	local money = GetMoney and Num(GetMoney())
	if not money then
		return nil, "the game gives no amount"
	end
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

-- In the order on the bar. icon = place in icons.tga. moving = no event says it changed, so it is looked at on a timer;
-- such a part keeps its widest width, or the bar would tremble with every number.
local PARTS = {
	{ id = "level", icon = 0, read = ReadLevel, name = "INFOBAR_P_LEVEL" },
	{ id = "gear", icon = 1, read = ReadGear, name = "INFOBAR_P_GEAR" },
	{ id = "bags", icon = 2, read = ReadBags, name = "INFOBAR_P_BAGS" },
	{ id = "gold", icon = 3, read = ReadGold, name = "INFOBAR_P_GOLD" },
	{ id = "coords", icon = 4, read = ReadCoords, name = "INFOBAR_P_COORDS", moving = true },
	{ id = "fps", icon = 5, read = ReadFps, name = "INFOBAR_P_FPS", moving = true },
	{ id = "ping", icon = 6, read = ReadPing, name = "INFOBAR_P_PING", moving = true },
}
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
local STATE = { good = { 0.561, 0.878, 0.541 }, warn = { 1, 0.651, 0.239 }, bad = { 1, 0.416, 0.353 } }

local function Palette()
	if ns.IS_FOREVER then
		return COLORS.forever
	elseif ns.IsClassicLookEnabled and ns:IsClassicLookEnabled() then
		return COLORS.classic
	end
	return COLORS.look
end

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
	f:SetScript("OnDragStart", function(self)
		self._dragging = true
		self:StartMoving()
	end)
	f:SetScript("OnDragStop", StopDrag)
	f:SetScript("OnMouseWheel", function(_, delta)
		if IsShiftKeyDown() then
			ns.SetInfoBarSize(ns.InfoBarSize() + (delta > 0 and 0.05 or -0.05))
			if ns.SyncNativeSetting then
				ns.SyncNativeSetting("mh_infoBarSize", ns.InfoBarSize())
			end
		end
	end)
	f:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		GameTooltip:SetText(ns:L("SETWIN_C_INFOBAR"), 1, 0.9, 0.6)
		GameTooltip:AddLine(ns:L("INFOBAR_TIP"), 0.85, 0.85, 0.85, true)
		if ns.AddSwitchOffHint then
			ns.AddSwitchOffHint(GameTooltip)
		end
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
	if ns.AttachSwitchOff then
		ns.AttachSwitchOff(f, { var = "mh_infoBar" })
	end
	f.box = ns.RoundBox and ns.RoundBox(f, HEIGHT / 2)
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
		xpPart = nil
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
				w.text:SetText((text:gsub("{soft}", c.soft)))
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
			x = x + ICON + ICON_GAP + width + GAP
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
	return n
end

--- An empty bar (only coordinates chosen, and you are in a dungeon) is invisible and catches no mouse; it comes back by
--- itself when there is something to show again.
local function Appear(n)
	bar:SetAlpha(n == 0 and 0 or bar._alpha or 1)
	bar:EnableMouse(n > 0 and not inFight)
	bar:EnableMouseWheel(n > 0 and not inFight)
end

local ticker
local function Timer(want)
	if want and not ticker and C_Timer and C_Timer.NewTicker then
		ticker = C_Timer.NewTicker(MOVING_EVERY, function()
			if bar and bar:IsShown() then
				Appear(Fill(true))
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
	local n = Fill(false)
	if inFight then
		StopDrag(f)
	end
	f._alpha = inFight and mode == "fade" and FADED or 1
	Appear(n)
	f:Show()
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
local function Report()
	Refresh()
	local s = Settings()
	print(PREFIX .. ("info bar: %s. %s."):format(ns.IsInfoBarOn() and "on" or "off", why))
	if bar then
		for _, p in ipairs(PARTS) do
			local w = bar.parts[p.id]
			local shown = w.value and w.text:GetText()
			print(("  %s: %s"):format(ns:L(p.name), ns.IsInfoBarOn() and (shown or ("nothing, " .. tostring(w.why))) or "-"))
		end
	end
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
local queued = false
ev:SetScript("OnEvent", function(_, event)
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
