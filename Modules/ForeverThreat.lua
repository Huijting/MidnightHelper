local _, ns = ...

--[[
	ForeverThreat.lua — WoW Forever: a small threat meter. Who in your group has how much threat on your target.
	Rob via Sparring 11-12 (11 Dec 2026), letterlijk: "nee maak hem maar" — about a threat meter like Scoutkin's (his
	screenshot: window "Threat", the target's name, per group member a bar in class colour with %, » at the one the monster
	attacks). Only the IDEA comes from Scoutkin_Kampf (GPL-3): no code.

	How (the game's own numbers): UnitDetailedThreatSituation(unit, "target") for player, pet, party1-4 (+ their pets) or
	raid1-40 -> isTanking, status, scaledPercentage, rawPercentage, threatValue. Sorted high to low; » = isTanking.
	Your own bar turns red at 90% or more while you are not the one it attacks (you are about to pull it).
	Secret values (12.x; Scoutkin's note of 21 Nov: in instances GUID and threat values can be secret): never compared;
	the window then says so in one line (FTHREAT_SECRET) instead of showing wrong numbers.

	When it shows (decision + reason: /mh threat):
	  - switch on (Quiet helpers, ns.db.foreverThreat ~= false; on by default),
	  - no other threat meter loaded (ThreatClassic2, Omen, Details_TinyThreat): then MH stays quiet,
	  - you are in a group, and your target is something you can attack.
	/mh threat show = show it now for 20 s on your real target, also alone or next to another meter (the same Update as
	in play; nothing is made up). /mh threat on|off = the switch.
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local W, ROW_H, MAX_ROWS = 220, 16, 10
-- 11 Dec 2026 (day plan job 4, "netjes opzij gaan"): + Scoutkin_Kampf. GEMETEN in its toc (Rob's Forever AddOns folder):
-- "## Notes: Threat display, damage meter, nameplates and boss warnings". Only its name is checked; nothing of Scoutkin
-- (GPL) is used. Whether its threat display is on cannot be read: /mh threat names it, /mh threat show still shows ours.
local OTHER_METERS = { "ThreatClassic2", "Omen", "Details_TinyThreat", "Scoutkin_Kampf" }

local win
local why = "not checked yet"
local forceUntil = 0
local ticker

function ns.IsForeverThreatOn()
	return not (type(ns.db) == "table" and ns.db.foreverThreat == false)
end

local function Secret(v)
	return issecretvalue and issecretvalue(v)
end

local function OtherMeter()
	local fn = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
	if not fn then
		return nil
	end
	for _, name in ipairs(OTHER_METERS) do
		local ok, loaded = pcall(fn, name)
		if ok and loaded then
			return name
		end
	end
	return nil
end

local function Units()
	local out = { "player" }
	if UnitExists("pet") then
		out[#out + 1] = "pet"
	end
	if IsInRaid and IsInRaid() then
		out = {}
		for i = 1, 40 do
			local u = "raid" .. i
			if UnitExists(u) then
				out[#out + 1] = u
				if UnitExists(u .. "pet") then
					out[#out + 1] = u .. "pet"
				end
			end
		end
	elseif IsInGroup and IsInGroup() then
		for i = 1, 4 do
			local u = "party" .. i
			if UnitExists(u) then
				out[#out + 1] = u
				if UnitExists("partypet" .. i) then
					out[#out + 1] = "partypet" .. i
				end
			end
		end
	end
	return out
end

local function ClassColor(unit)
	local ok, _, token = pcall(UnitClass, unit)
	local c = ok and token and not Secret(token) and RAID_CLASS_COLORS and RAID_CLASS_COLORS[token]
	if c then
		return c.r, c.g, c.b
	end
	return 0.6, 0.6, 0.6 -- pets and unknown
end

--- The list for the current target. @return rows {name, pct, tanking, me, r,g,b}, secret(bool), targetName
local function Read()
	local rows, secret = {}, false
	if not UnitExists("target") then
		return rows, false, nil
	end
	local tname = UnitName("target")
	if Secret(tname) then
		tname = nil
	end
	for _, u in ipairs(Units()) do
		local ok, isTanking, _, scaled, _, value = pcall(UnitDetailedThreatSituation, u, "target")
		if ok and (Secret(isTanking) or Secret(scaled) or Secret(value)) then
			secret = true
		elseif ok and scaled ~= nil then
			local name = UnitName(u)
			if Secret(name) or not name then
				name = "?"
			end
			local r, g, b = ClassColor(u)
			rows[#rows + 1] = { name = name, pct = scaled, value = value or 0, tanking = isTanking and true or false,
				me = UnitIsUnit(u, "player"), r = r, g = g, b = b }
		end
	end
	table.sort(rows, function(a, b)
		if a.pct ~= b.pct then
			return a.pct > b.pct
		end
		return a.value > b.value
	end)
	return rows, secret, tname
end

--- Should the meter show now, and why (for /mh threat). The forced test skips only the group and other-meter gates.
local function Decide()
	local forced = GetTime() < forceUntil
	if not ns.IsForeverThreatOn() and not forced then
		return false, "switched off (Quiet helpers or /mh threat off)"
	end
	local other = OtherMeter()
	if other and not forced then
		return false, other .. " is loaded: that meter does the job, MH stays quiet"
	end
	if not (IsInGroup and IsInGroup()) and not forced then
		return false, "not in a group"
	end
	if not UnitExists("target") then
		return forced, "no target"
	end
	if not (UnitCanAttack and UnitCanAttack("player", "target")) then
		return forced, "your target is not something you can attack"
	end
	return true, forced and "test (/mh threat show)" or "in a group with an attackable target"
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverThreat", UIParent, "BackdropTemplate")
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FTHREAT_SW" }) end -- right-click: switch this off
	f:SetSize(W, 40)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
	f:SetBackdropColor(0.04, 0.04, 0.06, 0.85)
	f:SetBackdropBorderColor(0.6, 0.5, 0.2, 0.9)
	local pos = type(ns.db) == "table" and ns.db.foreverThreatPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("RIGHT", UIParent, "RIGHT", -280, -60)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		if type(ns.db) == "table" then
			local p, _, rp, x, y = self:GetPoint(1)
			ns.db.foreverThreatPos = { p, rp, x, y }
		end
	end)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.title:SetPoint("TOPLEFT", 8, -6)
	f.title:SetPoint("RIGHT", f, "RIGHT", -8, 0)
	f.title:SetJustifyH("LEFT")
	f.title:SetWordWrap(false)
	f.note = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.note:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -4)
	f.note:SetWidth(W - 16)
	f.note:SetJustifyH("LEFT")
	f.rows = {}
	for i = 1, MAX_ROWS do
		local bar = CreateFrame("StatusBar", nil, f)
		bar:SetSize(W - 16, ROW_H - 2)
		bar:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -4 - (i - 1) * ROW_H)
		bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
		bar:SetMinMaxValues(0, 100)
		bar.bg = bar:CreateTexture(nil, "BACKGROUND")
		bar.bg:SetAllPoints()
		bar.bg:SetColorTexture(0, 0, 0, 0.4)
		bar.name = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		bar.name:SetPoint("LEFT", 3, 0)
		bar.name:SetPoint("RIGHT", bar, "RIGHT", -40, 0)
		bar.name:SetJustifyH("LEFT")
		bar.name:SetWordWrap(false)
		bar.pct = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		bar.pct:SetPoint("RIGHT", -3, 0)
		bar:Hide()
		f.rows[i] = bar
	end
	-- Shift+scroll = size, as every MH window; NOT RegisterMidnightDialogPopup: a meter beside the game must not join
	-- the one-window-at-a-time stack or close on Escape.
	if ns.MakeMidnightWindowScalable then
		ns.MakeMidnightWindowScalable(f, "MidnightHelperForeverThreat")
	end
	f:Hide()
	win = f
	return f
end

local function Update()
	local show, reason = Decide()
	why = reason
	if not show then
		if win then
			win:Hide()
		end
		return
	end
	local f = Build()
	local rows, secret, tname = Read()
	f.title:SetText(ns:L("FTHREAT_TITLE") .. (tname and (": " .. tname) or ""))
	local note
	if not UnitExists("target") then
		note = ns:L("FTHREAT_NOTARGET")
	elseif secret and #rows == 0 then
		note = ns:L("FTHREAT_SECRET")
	elseif #rows == 0 then
		note = ns:L("FTHREAT_EMPTY")
	end
	f.note:SetText(note or "")
	f.note:SetShown(note ~= nil)
	local n = 0
	for i = 1, MAX_ROWS do
		local bar, r = f.rows[i], rows[i]
		if r and not note then
			n = i
			bar:SetValue(math.max(0, math.min(100, r.pct)))
			if r.me and not r.tanking and r.pct >= 90 then
				bar:SetStatusBarColor(0.9, 0.15, 0.1) -- you are about to pull it
			else
				bar:SetStatusBarColor(r.r, r.g, r.b)
			end
			bar.name:SetText((r.tanking and "» " or "") .. r.name)
			bar.pct:SetText(("%d%%"):format(math.floor(r.pct + 0.5)))
			bar:Show()
		else
			bar:Hide()
		end
	end
	local h = 6 + (f.title:GetStringHeight() or 12) + 4
	if note then
		h = h + (f.note:GetStringHeight() or 12) + 6
	else
		h = h + n * ROW_H + 4
	end
	f:SetHeight(math.max(30, h))
	f:Show()
end

local function StartTicker()
	if ticker or not (C_Timer and C_Timer.NewTicker) then
		return
	end
	ticker = C_Timer.NewTicker(0.5, function()
		Update()
		local inFight = UnitAffectingCombat and UnitAffectingCombat("player")
		if not (win and win:IsShown()) and not inFight and GetTime() >= forceUntil then
			ticker:Cancel()
			ticker = nil
		end
	end)
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_TARGET_CHANGED", "UNIT_THREAT_LIST_UPDATE", "UNIT_THREAT_SITUATION_UPDATE",
	"GROUP_ROSTER_UPDATE", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD" }) do
	pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(_, event)
	Update()
	if event == "PLAYER_REGEN_DISABLED" or (win and win:IsShown()) then
		StartTicker()
	end
end)

function ns.SetForeverThreat(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverThreat = nil
	else
		ns.db.foreverThreat = false
	end
	Update()
end

--- /mh threat [show | on | off]
function ns.ForeverThreatSlash(arg)
	arg = (arg or ""):lower()
	if arg == "on" or arg == "off" then
		ns.SetForeverThreat(arg == "on")
		print(P .. (arg == "on" and ns:L("FTHREAT_ON") or ns:L("FTHREAT_OFF")))
		return
	end
	if arg == "show" then
		forceUntil = GetTime() + 20
		Update()
		StartTicker()
		print(P .. ns:L("FTHREAT_SHOWN"))
		return
	end
	Update()
	local rows, secret = Read()
	print(P .. ("threat meter: %s — %s"):format(win and win:IsShown() and "showing" or "hidden", why))
	print(("  switch %s; other meter loaded: %s; in group: %s; target: %s"):format(
		ns.IsForeverThreatOn() and "on" or "off", tostring(OtherMeter() or "none"),
		tostring(IsInGroup and IsInGroup() or false), tostring(UnitExists("target") and UnitName("target") or "none")))
	print(("  %d unit(s) with threat on your target; secret values seen: %s"):format(#rows, secret and "yes" or "no"))
	print("  /mh threat show = show it now for 20 s · /mh threat on|off")
end
