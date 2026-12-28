local _, ns = ...

--[[
	ForeverLootRoll.lua — WoW Forever: one short verdict next to a loot roll window.

	Rob, 28 Dec 2026 (via Sparring 28-12, idea 2, his "alleen 2"): "Hulp bij loot rolls. Bij het dobbelvenster staat dan
	'beter dan wat je draagt' of 'niet voor jouw class'." The verdict is the one the item tooltip already gives
	(ns.ForeverGearTipText, ForeverQuestHint.lua; "a … can never use this", ForeverItemTips.lua), so the two never disagree.
	New here is only that "not better" and "MH can't judge this" are said out loud (at a roll silence tells you nothing),
	and that the reason between the brackets is short: "as a bear tank" (ns.ForeverGearTipTextShort).

	MH never rolls and presses nothing. It does not hook or write to Blizzard's frames: while a roll is open it looks a few
	times per second which roll windows are on screen (their .rollID) and puts its own frame beside them.
	GEMETEN, Blizzard's own source (branch forever): GroupLootFrame1-4 and GamepadGroupLootRollFrame carry .rollID, their
	buttons are plain OnClick (no secure templates). GEMETEN in saved data of Rob's dungeon runs: GetLootRollItemLink gives a
	readable link there. NOT measured: a raid (the link could be secret: then MH shows nothing and /mh roll says so).

	/mh roll = the switch and the last decisions with the reason; /mh roll test = the same road with gear from your bags.
	Only the idea came from outside; no code or text of another addon.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local WIDTH = 260
local TICK = 0.25
local LOG_MAX = 20

local rolls = {} -- [rollID] = { link, expires, gone, done, lines, why, log }
local captions = {} -- [roll window] = our frame
local testFrames = {}
local ticker
local note = "no loot roll seen this session"

function ns.IsForeverLootRollOn()
	return not (ns.db and ns.db.foreverLootRoll == false)
end

local function Secret(v)
	return issecretvalue and issecretvalue(v) or false
end

local function Now()
	return GetTime and GetTime() or 0
end

--------------------------------------------------------------------------------
-- The verdict
--------------------------------------------------------------------------------

local function IsRed(c)
	return type(c) == "table" and type(c.r) == "number" and not Secret(c.r)
		and c.r > 0.95 and (c.g or 1) < 0.35 and (c.b or 1) < 0.35
end

--- The game's tooltip for this link: has it a red line, and has it an effect line (Equip: / Use: / Chance on hit:)?
--- nil = the tooltip data is not there yet.
local function ReadTooltip(link)
	if not (C_TooltipInfo and C_TooltipInfo.GetHyperlink) then
		return false, true -- cannot look: then never claim that there is no effect
	end
	local ok, data = pcall(C_TooltipInfo.GetHyperlink, link)
	if not ok or type(data) ~= "table" or type(data.lines) ~= "table" or #data.lines == 0 then
		return nil
	end
	local red, effect = false, false
	for _, line in ipairs(data.lines) do
		if IsRed(line.leftColor) or IsRed(line.rightColor) then
			red = true
		end
		local txt = line.leftText
		if type(txt) == "string" and not Secret(txt) then
			for _, g in ipairs({ "ITEM_SPELL_TRIGGER_ONEQUIP", "ITEM_SPELL_TRIGGER_ONUSE", "ITEM_SPELL_TRIGGER_ONPROC" }) do
				local w = _G[g]
				if type(w) == "string" and w ~= "" and txt:sub(1, #w) == w then
					effect = true
				end
			end
		end
	end
	return red, effect
end

--- What to say about this link: "show" + lines { text, r, g, b }, "quiet" or "wait"; always with why (for /mh roll).
local function Verdict(link)
	if Secret(link) then
		return "quiet", nil, "the game keeps this item link secret here"
	end
	if type(link) ~= "string" or link == "" then
		return "wait", nil, "no item link yet"
	end
	local info = (C_Item and C_Item.GetItemInfo) or GetItemInfo
	local ok, name, _, _, _, _, _, _, _, equipLoc = pcall(info, link)
	if not ok or not name then
		return "wait", nil, "item not loaded"
	end
	if not ns.ForeverGearTipTextShort then
		return "quiet", nil, "gear check not loaded"
	end
	local text, why, _, _, _, _, side, spellsLost, enchCost, notBetter = ns.ForeverGearTipTextShort(link)
	why = text and "better" or tostring(why)
	if why:find("^not gear") or equipLoc == "INVTYPE_BODY" then
		return "quiet", nil, "not gear MH judges (" .. tostring(equipLoc) .. ")"
	end
	local id = tonumber(link:match("item:(%d+)") or "")
	local never = id and ns.ForeverItemNeverText and ns.ForeverItemNeverText(id)
	if never then
		return "show", { { never, 1, 0.45, 0.45 } }, "your class can never use it"
	end
	local red, effect = ReadTooltip(link)
	if red == nil then
		return "wait", nil, "tooltip not loaded"
	elseif red then
		return "show", { { ns:L("FROLL_RED"), 1, 0.45, 0.45 } }, "red line in the tooltip"
	end
	-- From here the same order and colours as the tooltip line in ForeverQuestHint.lua.
	local lines = {}
	if text then
		lines[1] = { text, 0.37, 1, 0.33 }
	elseif spellsLost then
		lines[1] = { "MH: " .. spellsLost, 1, 0.6, 0.25 }
	elseif enchCost then
		lines[1] = { enchCost, 0.75, 0.75, 0.75 }
	elseif side then
		lines[1] = { side, 1, 0.82, 0.3 }
	elseif notBetter then
		lines[1] = { effect and (notBetter .. " " .. ns:L("FROLL_NO_EFFECT")) or notBetter, 0.75, 0.75, 0.75 }
	else
		lines[1] = { ns:L("FROLL_UNSURE"), 0.75, 0.75, 0.75 }
		why = "cannot judge: " .. why
	end
	if ns.ForeverDirectionFitText then
		local fit, fitWhy = ns.ForeverDirectionFitText(link)
		if fit and fitWhy == "no" then
			lines[#lines + 1] = { "MH: " .. fit, 1, 0.6, 0.25 }
		end
	end
	if not spellsLost and ns.ForeverGearOtherShape then
		local other = ns.ForeverGearOtherShape(link, text ~= nil)
		if other then
			lines[#lines + 1] = { "MH: " .. other, 0.6, 0.75, 1 }
		end
	end
	return "show", lines, why
end
ns.ForeverLootRollVerdict = Verdict -- the offline check calls it

--------------------------------------------------------------------------------
-- The decisions, kept for /mh roll (also after a /reload)
--------------------------------------------------------------------------------

local function Log(entry, id)
	if not ns.db then
		return
	end
	local log = ns.db.foreverRollLog
	if type(log) ~= "table" then
		log = {}
		ns.db.foreverRollLog = log
	end
	if not entry.log then
		entry.log = { at = time and time() or 0, seen = "no roll window found yet",
			roll = tostring(id) }
		table.insert(log, 1, entry.log)
		while #log > LOG_MAX do
			table.remove(log)
		end
	end
	local l = entry.log
	l.link = (type(entry.link) == "string" and not Secret(entry.link)) and entry.link or "(unreadable item)"
	l.why = entry.why
	l.text = entry.lines and entry.lines[1][1] or nil
end

local function Judge(entry, id)
	if entry.done then
		return
	end
	if entry.link == nil and type(id) == "number" and GetLootRollItemLink then
		local ok, link = pcall(GetLootRollItemLink, id)
		if ok then
			entry.link = link
		end
	end
	local ok, state, lines, why = pcall(Verdict, entry.link)
	if not ok then
		state, lines, why = "quiet", nil, "error: " .. tostring(state)
	end
	entry.done = state ~= "wait"
	entry.lines, entry.why = lines, why
	Log(entry, id)
end

--------------------------------------------------------------------------------
-- Our frame beside the roll window
--------------------------------------------------------------------------------

local function Caption(window)
	local f = captions[window]
	if f then
		return f
	end
	f = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
	captions[window] = f
	f:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
		edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12,
		insets = { left = 3, right = 3, top = 3, bottom = 3 } })
	f:SetBackdropColor(0, 0, 0, 0.85)
	f:SetFrameStrata("DIALOG")
	f:SetClampedToScreen(true)
	f:SetWidth(WIDTH)
	f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.text:SetPoint("TOPLEFT", 8, -7)
	f.text:SetWidth(WIDTH - 16)
	f.text:SetJustifyH("LEFT")
	if ns.AttachSwitchOff then -- right-click: switch this off
		ns.AttachSwitchOff(f, { quiet = "FROLL_SW" }, { enableMouse = true })
	end
	return f
end

local function Place(window, side, entry)
	local f = Caption(window)
	local parts = {}
	for _, l in ipairs(entry.lines) do
		parts[#parts + 1] = ("|cff%02x%02x%02x%s|r"):format(math.floor(l[2] * 255 + 0.5), math.floor(l[3] * 255 + 0.5),
			math.floor(l[4] * 255 + 0.5), l[1])
	end
	f.text:SetText(table.concat(parts, "|n"))
	f:SetHeight(f.text:GetStringHeight() + 14)
	f:ClearAllPoints()
	-- Left of the mouse window: the tooltips of its icon and buttons open to the right. No room there: right.
	local left = window.GetLeft and window:GetLeft()
	if side == "LEFT" and type(left) == "number" and not Secret(left) and left < WIDTH + 10 then
		side = "RIGHT"
	end
	if side == "LEFT" then
		f:SetPoint("RIGHT", window, "LEFT", -6, 0)
	else
		f:SetPoint("LEFT", window, "RIGHT", 6, 0)
	end
	f:Show()
end

--- Every roll window on screen now: { window, side, id }. A test window goes through here too.
local function Windows()
	local out = {}
	local function Add(w, side)
		if not (w and w.IsVisible and w:IsVisible()) then
			return
		end
		local id = w.rollID
		if id ~= nil and not Secret(id) then
			out[#out + 1] = { w, side, id }
		end
	end
	for i = 1, 4 do
		Add(_G["GroupLootFrame" .. i], "LEFT")
	end
	local box = GamepadGroupLootRollFrame and GamepadGroupLootRollFrame.ScrollBox
	if box and box.ForEachFrame and GamepadGroupLootRollFrame:IsVisible() then
		pcall(box.ForEachFrame, box, function(w)
			Add(w, "RIGHT")
		end)
	end
	for _, w in ipairs(testFrames) do
		Add(w, "LEFT")
	end
	return out
end

local function Stop()
	if ticker then
		ticker:Cancel()
		ticker = nil
	end
end

local function Look()
	local on = ns.IsForeverLootRollOn()
	local used, visible = {}, {}
	for _, w in ipairs(Windows()) do
		local window, side, id = w[1], w[2], w[3]
		visible[id] = true
		local entry = rolls[id]
		if not entry then
			entry = { expires = Now() + 300 }
			rolls[id] = entry
		end
		Judge(entry, id)
		if entry.log then
			entry.log.seen = not on and "switched off" or (entry.lines and "shown" or "nothing to show")
		end
		if on and entry.lines then
			used[window] = true
			if captions[window] == nil or not captions[window]:IsShown() or captions[window]._entry ~= entry
				or captions[window]._lines ~= entry.lines then
				Place(window, side, entry)
				captions[window]._entry, captions[window]._lines = entry, entry.lines
			end
		end
	end
	for window, f in pairs(captions) do
		if not used[window] then
			f:Hide()
		end
	end
	local now = Now()
	for id, entry in pairs(rolls) do
		if now > entry.expires and entry.window then
			entry.window:Hide() -- a test window: its time is up
			visible[id] = nil
			if captions[entry.window] then
				captions[entry.window]:Hide()
			end
		end
		if not visible[id] then
			Judge(entry, id) -- a 5th roll waits for a window: judge it already, and log it
			if entry.gone or now > entry.expires then
				rolls[id] = nil
			end
		end
	end
	if next(rolls) == nil then
		Stop()
	end
end

local lastErr
local function SafeLook()
	local ok, err = pcall(Look)
	if not ok then
		lastErr = tostring(err)
	end
end

local function Start()
	if not ticker and C_Timer and C_Timer.NewTicker then
		ticker = C_Timer.NewTicker(TICK, SafeLook)
	end
	SafeLook()
end

function ns.SetForeverLootRoll(on)
	if ns.db then
		if on then
			ns.db.foreverLootRoll = nil
		else
			ns.db.foreverLootRoll = false
		end
	end
	SafeLook()
end

local function OnRoll(id, ms)
	if id == nil or Secret(id) then
		note = "a roll started, but the game keeps its number secret here"
		return
	end
	local secs = (type(ms) == "number" and not Secret(ms) and ms > 0) and ms / 1000 or 300
	rolls[id] = { expires = Now() + secs + 5 }
	note = "last roll started: number " .. tostring(id)
	Start()
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "START_LOOT_ROLL", "CANCEL_LOOT_ROLL", "CANCEL_ALL_LOOT_ROLLS", "PLAYER_ENTERING_WORLD",
	"PLAYER_EQUIPMENT_CHANGED" }) do
	pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(_, event, a, b)
	if event == "START_LOOT_ROLL" then
		OnRoll(a, b)
	elseif event == "CANCEL_LOOT_ROLL" then
		if a ~= nil and not Secret(a) and rolls[a] then
			rolls[a].gone = true
		end
	elseif event == "CANCEL_ALL_LOOT_ROLLS" then
		for _, entry in pairs(rolls) do
			if not entry.window then
				entry.gone = true
			end
		end
	elseif event == "PLAYER_EQUIPMENT_CHANGED" then
		for _, entry in pairs(rolls) do
			entry.done = false -- you wear something else now: judge again
		end
	elseif GetActiveLootRollIDs then -- after a /reload with a roll still open
		local ok, ids = pcall(GetActiveLootRollIDs)
		for _, id in ipairs((ok and type(ids) == "table") and ids or {}) do
			OnRoll(id)
		end
	end
end)

--------------------------------------------------------------------------------
-- /mh roll
--------------------------------------------------------------------------------

--- Up to `max` pieces of gear: from your bags, else what you wear.
local function SomeGear(max)
	local out, seen = {}, {}
	local instant = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	local function Add(link)
		if #out >= max or type(link) ~= "string" or Secret(link) or seen[link] or not instant then
			return
		end
		local ok, _, _, _, loc = pcall(instant, link)
		if ok and type(loc) == "string" and loc:find("^INVTYPE_") and loc ~= "INVTYPE_BAG" and loc ~= "INVTYPE_AMMO"
			and loc ~= "INVTYPE_QUIVER" and loc ~= "INVTYPE_NON_EQUIP_IGNORE" and loc ~= "INVTYPE_BODY"
			and loc ~= "INVTYPE_TABARD" then
			seen[link] = true
			out[#out + 1] = link
		end
	end
	local C = C_Container
	if C and C.GetContainerNumSlots and C.GetContainerItemLink then
		for bag = 0, 4 do
			for slot = 1, C.GetContainerNumSlots(bag) or 0 do
				Add(C.GetContainerItemLink(bag, slot))
			end
		end
	end
	local fromBags = #out > 0
	if not fromBags and GetInventoryItemLink then
		for slot = 1, 18 do
			Add(GetInventoryItemLink("player", slot))
		end
	end
	return out, fromBags
end

local function TestWindow(i)
	local w = testFrames[i]
	if not w then
		w = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
		testFrames[i] = w
		w:SetSize(277, 67)
		w:SetFrameStrata("DIALOG")
		w:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
			edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12,
			insets = { left = 3, right = 3, top = 3, bottom = 3 } })
		w:SetBackdropColor(0.1, 0.1, 0.1, 0.9)
		w:SetPoint("CENTER", UIParent, "CENTER", 140, 250 - i * 100)
		w.text = w:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		w.text:SetPoint("CENTER")
		w.text:SetWidth(255)
		w.rollID = "test" .. i
	end
	return w
end

local function Test()
	local links, fromBags = SomeGear(4)
	if #links == 0 then
		print(PREFIX .. "roll test: no gear in your bags and nothing worn.")
		return
	end
	print(PREFIX .. ("roll test, 20 seconds, with %s (these are not real rolls):"):format(
		fromBags and "gear from your bags" or "what you wear"))
	for i, link in ipairs(links) do
		local w = TestWindow(i)
		w.text:SetText(link)
		w:Show()
		rolls[w.rollID] = { link = link, expires = Now() + 20, window = w }
	end
	for i = #links + 1, #testFrames do
		testFrames[i]:Hide()
		rolls[testFrames[i].rollID] = nil
	end
	Start()
	for i, link in ipairs(links) do
		local entry = rolls["test" .. i]
		print(("  %s: %s"):format(link, tostring(entry and entry.why)))
	end
	if not ns.IsForeverLootRollOn() then
		print(PREFIX .. "the switch is off, so no verdict stands beside them. /mh roll on")
	end
end

--- /mh roll [on | off | test]
function ns.ForeverLootRollSlash(arg)
	arg = (arg or ""):lower()
	if arg == "on" or arg == "off" then
		ns.SetForeverLootRoll(arg == "on")
		print(PREFIX .. "verdict next to a loot roll: " .. arg .. ".")
		return
	elseif arg == "test" then
		Test()
		return
	end
	print(PREFIX .. ("verdict next to a loot roll: %s; %s%s"):format(ns.IsForeverLootRollOn() and "on" or "off", note,
		lastErr and ("; ERROR: " .. lastErr) or ""))
	local log = ns.db and ns.db.foreverRollLog
	if type(log) ~= "table" or #log == 0 then
		print("  no decisions yet. /mh roll test shows it with gear from your bags.")
		return
	end
	for _, l in ipairs(log) do
		print(("  %s, roll %s, %s: %s [%s]"):format(date and date("%d %b %H:%M", l.at) or "", tostring(l.roll),
			tostring(l.link), tostring(l.why), tostring(l.seen)))
	end
end
