local _, ns = ...

--[[
	CameraZoom.lua — one switch "Camera further away", retail and WoW Forever.

	Rob, 16 Nov 2026 (via sparring, letterlijk: "beide ja"): a button for `/console cameraDistanceMaxZoomFactor 4`.
	Agreed with him: ONE on/off switch. On = retail 2.6, Forever 4. Off = the value you had before (remembered when
	the switch was turned on).

	Measured by mh-research that day (not by this file):
	- Retail 12.1.5: 2.6 is the maximum that works (= 39 yd; wiki + forum March 2026). Blizzard has no slider for it in
	  retail (wow-ui-source live 70783). The old cameraDistanceFixedValue trick is gone since 12.0.5.
	- The CVar is not secure (wiki list up to 12.1.5). Scope: account (only in config-cache.wtf).
	- C_CVar.SetCVar out of combat is fine; IN combat NOT measured → this file never sets it in combat, it waits for
	  PLAYER_REGEN_ENABLED.
	- Forever: Blizzard's own slider Controls -> "Max Camera Distance" runs 1.0 to 2.0 (forever branch,
	  Camelot/ControlsOverrides.lua). That slider or "Defaults" sets the value back. Rob measured that 4 works; whether
	  the client keeps 4 or caps it: NOT measured — `/mh camera` prints what the game reads back, so that shows it.
	- Details! sets 2.6 at its first start (Details/startup.lua:486).

	While the switch is on, MH sets the value again at every login if something (Blizzard's slider, Defaults, another
	addon) changed it. The camera does NOT zoom out by itself after the change: scroll out with the mouse wheel. The
	tooltip says so.

	🔴 Silence rule (CLAUDE.md): `/mh camera` prints the switch, the value the game reads now, MH's target and the
	remembered old value. `/mh camera on|off` sets it and prints what the game reads back.

	State: ns.db.cameraFar = true/nil, ns.db.cameraFarOld = "<value before>" (string, as the client returns it).
]]

local CVAR = "cameraDistanceMaxZoomFactor"

--- "1.9", not "1.900000" (Rob's test, 16 Nov 2026): the client returns the CVar as a padded string.
local function Num(v)
	local n = tonumber(v)
	return n and ("%g"):format(n) or tostring(v)
end

local function Target()
	return ns.IS_FOREVER and "4" or "2.6"
end

local function Read()
	if C_CVar and C_CVar.GetCVar then
		local ok, v = pcall(C_CVar.GetCVar, CVAR)
		if ok then
			return v
		end
	end
	return nil
end

local function Default()
	if C_CVar and C_CVar.GetCVarDefault then
		local ok, v = pcall(C_CVar.GetCVarDefault, CVAR)
		if ok and v ~= nil then
			return v
		end
	end
	return nil
end

local function Write(v)
	if v == nil or not (C_CVar and C_CVar.SetCVar) then
		return false
	end
	return pcall(C_CVar.SetCVar, CVAR, tostring(v))
end

local function Say(key, ...)
	local msg = select("#", ...) > 0 and ns:L(key):format(...) or ns:L(key)
	print(("|cffe8c36a%s|r %s"):format(ns:L("MAIN_TITLE"), msg))
end

-- What to apply once combat ends ("on" or "off"), or nil.
local pending

local waiter = CreateFrame("Frame")

local function Apply(want, loud)
	if InCombatLockdown and InCombatLockdown() then
		pending = want
		waiter:RegisterEvent("PLAYER_REGEN_ENABLED")
		if loud then
			Say("CAMERA_COMBAT")
		end
		return
	end
	pending = nil
	local value
	if want == "on" then
		value = Target()
	else
		value = (ns.db and ns.db.cameraFarOld) or Default()
		if ns.db then
			ns.db.cameraFarOld = nil
		end
	end
	Write(value)
	if loud then
		Say("CAMERA_SET_FMT", Num(value), Num(Read()))
	end
end

waiter:SetScript("OnEvent", function(self, event)
	if event == "PLAYER_REGEN_ENABLED" then
		self:UnregisterEvent("PLAYER_REGEN_ENABLED")
		if pending then
			Apply(pending, true)
		end
	elseif event == "PLAYER_ENTERING_WORLD" then
		self:UnregisterEvent("PLAYER_ENTERING_WORLD")
		-- On at login, but the value was changed elsewhere: set it again (quietly).
		if ns.db and ns.db.cameraFar and tonumber(Read() or "") ~= tonumber(Target()) then
			Apply("on", false)
		end
	end
end)
waiter:RegisterEvent("PLAYER_ENTERING_WORLD")

function ns.IsCameraFarOn()
	return ns.db and ns.db.cameraFar and true or false
end

function ns.SetCameraFar(on, loud)
	if type(ns.db) ~= "table" then
		return
	end
	on = on and true or false
	if on == ns.IsCameraFarOn() then
		if loud then
			ns.PrintCameraStatus()
		end
		return
	end
	if on then
		-- Remember what the player had, ALWAYS. 16 Nov 2026 (Rob's Midnight test via sparring): his account was already on
		-- 2.6 (Details sets that), and the old rule "unless that already IS our value" stored nothing, so "off" went to
		-- Blizzard's default 1.9 instead of back to his own 2.6. "Off" must mean "as before", not "as Blizzard ships it".
		local cur = Read()
		if cur ~= nil then
			ns.db.cameraFarOld = cur
		end
		ns.db.cameraFar = true
		Apply("on", loud)
	else
		ns.db.cameraFar = nil
		Apply("off", loud)
	end
end

function ns.PrintCameraStatus()
	-- While off there is nothing to go back to: "back to" shows the value it would keep, i.e. the current one.
	local on = ns.IsCameraFarOn()
	local back = (on and ns.db and ns.db.cameraFarOld) or (not on and Read()) or Default()
	Say("CAMERA_STATUS_FMT",
		ns:L(on and "CAMERA_WORD_ON" or "CAMERA_WORD_OFF"),
		Num(Read()), Target(), Num(back))
end

--[[
	20 Dec 2026 — "Damage numbers over enemies" (Rob via Sparring 20-12, letterlijk: "vliegende cijfers zijn weg met die 2
	commando's reload was niet nodig, kunnen we dat als een knop in de settings zetten zodat de user ze aan en uit kunnen
	zetten ?"). The game's own floating combat text over enemies, both games.
	- GEMETEN by Rob in Forever: `/console floatingCombatTextCombatDamage_v2 0` and `..._CombatHealing_v2 0` remove the
	  numbers at once, no /reload. His retail Config.wtf already had _v2 = 0 for CombatDamage, CombatHealing,
	  CombatLogPeriodicSpells, PetMeleeDamage, PetSpellDamage. Since 12.0 only the _v2 names work (research round A).
	- Which of these names a client KNOWS is not guessed: Known() asks the client (C_CVar.GetCVarInfo / GetCVar), and only
	  known names are read or written. `/mh camera` lists each name with "unknown" or its value.
	- The switch shows the game's REAL state (CombatDamage_v2 read live). MH never changes it by itself: only on a click.
	  In a fight it waits for the end of the fight (same rule as the camera above).
]]
local FCT = {
	"floatingCombatTextCombatDamage_v2",
	"floatingCombatTextCombatHealing_v2",
	"floatingCombatTextCombatLogPeriodicSpells_v2",
	"floatingCombatTextPetMeleeDamage_v2",
	"floatingCombatTextPetSpellDamage_v2",
}

local function ReadCVar(name)
	if C_CVar and C_CVar.GetCVar then
		local ok, v = pcall(C_CVar.GetCVar, name)
		if ok then
			return v
		end
	elseif GetCVar then
		local ok, v = pcall(GetCVar, name)
		if ok then
			return v
		end
	end
	return nil
end

--- Does this client know the CVar? (An unknown name reads as nil.)
local function Known(name)
	if C_CVar and C_CVar.GetCVarInfo then
		local ok, v = pcall(C_CVar.GetCVarInfo, name)
		if ok then
			return v ~= nil
		end
	end
	return ReadCVar(name) ~= nil
end

local fctPending -- "on" / "off" while a fight blocks the change

--- true / false from the game's own CombatDamage_v2; nil when this client does not know it.
function ns.IsDamageNumbersOn()
	local v = ReadCVar(FCT[1])
	if v == nil then
		return nil
	end
	return tostring(v) ~= "0"
end

local function ApplyFct(want)
	local n = 0
	for _, name in ipairs(FCT) do
		if Known(name) and C_CVar and C_CVar.SetCVar then
			if pcall(C_CVar.SetCVar, name, want == "on" and "1" or "0") then
				n = n + 1
			end
		end
	end
	return n
end

local fctWaiter = CreateFrame("Frame")
fctWaiter:SetScript("OnEvent", function(self)
	self:UnregisterEvent("PLAYER_REGEN_ENABLED")
	if fctPending then
		ApplyFct(fctPending)
		fctPending = nil
	end
end)

function ns.SetDamageNumbers(on)
	local want = on and "on" or "off"
	if InCombatLockdown and InCombatLockdown() then
		fctPending = want
		fctWaiter:RegisterEvent("PLAYER_REGEN_ENABLED")
		return
	end
	fctPending = nil
	ApplyFct(want)
end

--- The diagnosis line(s) for `/mh camera`: every name, known or not, and its value now.
local function PrintFctStatus()
	-- 21 Dec 2026 (Rob's screenshot via Sparring 21-12): "off" with CombatDamage=0 and CombatHealing=0 but the other three
	-- at 1, left by his two /console commands of 20 Dec. The switch reads CombatDamage only; a click sets all five. Say so
	-- when the five differ, instead of a plain "off" that hides it.
	local parts = {}
	local firstOn, mixed
	for _, name in ipairs(FCT) do
		local short = name:gsub("^floatingCombatText", ""):gsub("_v2$", "")
		local known = Known(name)
		local v = known and tostring(ReadCVar(name)) or nil
		if known then
			local isOn = v ~= "0"
			if firstOn == nil then
				firstOn = isOn
			elseif isOn ~= firstOn then
				mixed = true
			end
		end
		parts[#parts + 1] = short .. "=" .. (v or "unknown")
	end
	local on = ns.IsDamageNumbersOn()
	print(("|cffe8c36a%s|r damage numbers over enemies: %s%s%s. %s"):format(ns:L("MAIN_TITLE"),
		on == nil and "unknown in this client" or (on and "on" or "off"),
		mixed and " (MIXED: the switch reads CombatDamage only; one click on the switch sets all five the same)" or "",
		fctPending and (" (waits for the end of the fight: " .. fctPending .. ")") or "", table.concat(parts, ", ")))
end

--- `/mh camera` (Core.lua): "" = status, "on" / "off" = switch and print what the game reads back.
function ns.HandleCameraCommand(arg)
	arg = (arg or ""):lower()
	if arg == "on" then
		ns.SetCameraFar(true, true)
	elseif arg == "off" then
		ns.SetCameraFar(false, true)
	else
		ns.PrintCameraStatus()
		PrintFctStatus()
	end
end
