local _, ns = ...

--------------------------------------------------------------------------------
-- WoW Forever: flight countdown + flight time on the flight map (6 Dec 2026).
-- Rob via Sparring 06-12, letterlijk: "1, 2 ,3 ja , 4 nee". Idea from FlightGames (no licence: only the idea, no code,
-- no text). The trip itself, the time per trip and the learning live in ForeverTravel.lua (ns.ForeverFlightSlotTime,
-- ns.ForeverFlightCurrent); this file only shows them.
--   1. During a flight a small panel: the time left and a bar that empties. Learned time, else an estimate from the
--      distance (30 yd/s GEMETEN, plus the planner's hop surcharge), marked "~"; a trip MH cannot time counts up.
--      Draggable out of combat, gone at the landing.
--   2. The flight map's tooltip of a flight point: "Flight time: 2:44" (learned) or "Flight time: about 2:40" (estimate,
--      rounded to 10 s). Which flight map Forever opens (the old TaxiFrame buttons or the newer FlightMap pins) is NOT
--      measured: both are hooked, and /mh flighttimer says which one you hovered.
-- Switch in Quiet helpers (on). /mh flighttimer [test|stop]: decision + reason; test = a 30 s pretend flight through the
-- same panel.
--------------------------------------------------------------------------------

if not ns.IS_FOREVER then
	return
end

local W, H = 190, 54
local panel
local why = "no flight this session"
local mapSeen = "not hovered yet" -- which flight map's tooltip MH added a line to
local lastLine = "none yet"

function ns.IsForeverFlightTimerOn()
	return not (type(ns.db) == "table" and ns.db.foreverFlightTimer == false)
end

function ns.SetForeverFlightTimer(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverFlightTimer = nil
	else
		ns.db.foreverFlightTimer = false
	end
	if ns.ForeverFlightTimerUpdate then
		ns.ForeverFlightTimerUpdate()
	end
end

-- 6 Dec 2026, Rob via Sparring 06-12, letterlijk: "ik kies voor a maar ik wil wel een optie voor mezelf om hem te
-- testen". A = MH's countdown and tooltip line stay quiet while FlightGames runs (it has both itself), as the zone tip
-- does for Polestar. /mh flighttimer force on|off (ns.db.foreverFlightTimerForce, off by default) shows MH's anyway; it
-- only changes this one check, so the panel and the line go through the same door as always.
local function Loaded(name)
	local fn = (C_AddOns and C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded
	if not fn then
		return false
	end
	local ok, v = pcall(fn, name)
	return ok and v and true or false
end

local function Forced()
	return type(ns.db) == "table" and ns.db.foreverFlightTimerForce == true
end

--- The other addon MH steps aside for, or nil.
local function QuietFor()
	if Loaded("FlightGames") and not Forced() then
		return "FlightGames"
	end
	return nil
end

local function Mss(sec)
	sec = math.max(0, math.floor(sec + 0.5))
	return ("%d:%02d"):format(math.floor(sec / 60), sec % 60)
end

--- The tooltip line for a time: learned to the second, an estimate rounded to 10 s.
local function TimeLine(secs, learned)
	if learned then
		return ns:L("FFLY_TIME_FMT"):format(Mss(secs))
	end
	return ns:L("FFLY_TIME_ABOUT_FMT"):format(Mss(math.max(10, math.floor(secs / 10 + 0.5) * 10)))
end

--------------------------------------------------------------------------------
-- 2. The flight map's tooltip
--------------------------------------------------------------------------------
local tipDone -- the owner our line went to; cleared with the tooltip

local function AddTime(owner, slot, kind)
	if not (ns.IsForeverFlightTimerOn() and owner and slot and GameTooltip and GameTooltip:IsOwned(owner)) then
		return
	end
	mapSeen = kind
	if tipDone == owner then
		return
	end
	local other = QuietFor()
	if other then
		lastLine = ("none: quiet, %s runs and shows its own flight time (/mh flighttimer force on shows MH's too)"):format(other)
		return
	end
	local ok, secs, learned = pcall(ns.ForeverFlightSlotTime or function() end, slot)
	if not (ok and secs) then
		lastLine = "slot " .. tostring(slot) .. ": no time (your own point, or a point MH does not know)"
		return
	end
	tipDone = owner
	local line = TimeLine(secs, learned)
	lastLine = ("slot %s: %s (%s)"):format(tostring(slot), line, learned and "learned" or "estimate")
	GameTooltip:AddLine(line, 1, 1, 1)
	GameTooltip:Show()
end

local hookedTaxiGlobal, hookedPinMixin
local function HookMaps()
	-- The old flight map: TaxiButton<slot>. The global enter function exists on older UI code; newer code has a mixin.
	if not hookedTaxiGlobal and type(TaxiNodeOnButtonEnter) == "function" then
		hookedTaxiGlobal = true
		hooksecurefunc("TaxiNodeOnButtonEnter", function(btn)
			if btn and btn.GetID then
				AddTime(btn, btn:GetID(), "TaxiFrame (buttons)")
			end
		end)
	end
	-- The newer flight map (Blizzard_FlightMap, load on demand): pins made after this hook carry it.
	local mixin = _G.FlightMap_FlightPointPinMixin
	if not hookedPinMixin and type(mixin) == "table" and type(mixin.OnMouseEnter) == "function" then
		hookedPinMixin = true
		hooksecurefunc(mixin, "OnMouseEnter", function(pin)
			local d = pin and pin.taxiNodeData
			if d then
				AddTime(pin, d.slotIndex, "FlightMap (pins)")
			end
		end)
	end
end

--- At an open flight map: hook every button and pin itself too (made before our hook, or a mixin we could not reach).
local function HookOpenMap()
	HookMaps()
	local num = 0
	if NumTaxiNodes then
		local ok, n = pcall(NumTaxiNodes)
		num = (ok and type(n) == "number") and n or 0
	end
	for i = 1, num do
		local btn = _G["TaxiButton" .. i]
		if btn and btn.HookScript and not btn._mhFlyHooked then
			btn._mhFlyHooked = true
			btn:HookScript("OnEnter", function(self)
				AddTime(self, self.GetID and self:GetID() or nil, "TaxiFrame (buttons)")
			end)
		end
	end
	local fm = _G.FlightMapFrame
	if fm and type(fm.dataProviders) == "table" then
		for provider in pairs(fm.dataProviders) do
			if type(provider) == "table" and type(provider.slotIndexToPin) == "table" then
				for _, pin in pairs(provider.slotIndexToPin) do
					if type(pin) == "table" and pin.HookScript and not pin._mhFlyHooked then
						pin._mhFlyHooked = true
						pin:HookScript("OnEnter", function(self)
							local d = self.taxiNodeData
							if d then
								AddTime(self, d.slotIndex, "FlightMap (pins)")
							end
						end)
					end
				end
			end
		end
	end
end

--------------------------------------------------------------------------------
-- 1. The countdown panel
--------------------------------------------------------------------------------
local function Icon()
	local _, race = UnitRace and UnitRace("player")
	if race == "Scourge" then
		return "Interface\\Icons\\Ability_Hunter_Pet_Bat"
	end
	if UnitFactionGroup and UnitFactionGroup("player") == "Horde" then
		return "Interface\\Icons\\Ability_Mount_Wyvern_01"
	end
	return "Interface\\Icons\\Ability_Mount_Gryphon_01"
end

local function Build()
	if panel then
		return panel
	end
	local Style = ns.ForeverStyle
	local f = CreateFrame("Frame", "MidnightHelperForeverFlightTimer", UIParent, "BackdropTemplate")
	f:SetSize(W, H)
	f:SetFrameStrata("MEDIUM")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
	f:SetBackdropColor(0.03, 0.03, 0.03, 0.85)
	f:SetBackdropBorderColor(0.3, 0.3, 0.3, 1)
	local pos = type(ns.db) == "table" and ns.db.foreverFlightTimerPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("TOP", UIParent, "TOP", 0, -140)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function(self)
		if not (InCombatLockdown and InCombatLockdown()) then
			self:StartMoving()
		end
	end)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		if type(ns.db) == "table" then
			local p, _, rpp, x, y = self:GetPoint(1)
			ns.db.foreverFlightTimerPos = { p, rpp, x, y }
		end
	end)
	f.icon = f:CreateTexture(nil, "ARTWORK")
	f.icon:SetSize(24, 24)
	f.icon:SetPoint("TOPLEFT", 8, -8)
	f.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	f.time = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	f.time:SetPoint("TOPLEFT", f.icon, "TOPRIGHT", 8, 1)
	f.time:SetJustifyH("LEFT")
	f.sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.sub:SetPoint("TOPLEFT", f.time, "BOTTOMLEFT", 0, -1)
	f.sub:SetWidth(W - 48)
	f.sub:SetJustifyH("LEFT")
	f.sub:SetWordWrap(false)
	f.sub:SetTextColor(0.75, 0.75, 0.75)
	local bar = CreateFrame("StatusBar", nil, f)
	bar:SetPoint("BOTTOMLEFT", 8, 7)
	bar:SetPoint("BOTTOMRIGHT", -8, 7)
	bar:SetHeight(4)
	bar:SetStatusBarTexture("Interface\\Buttons\\WHITE8X8")
	bar:SetStatusBarColor(1, 0.82, 0)
	bar:SetMinMaxValues(0, 1)
	local back = bar:CreateTexture(nil, "BACKGROUND")
	back:SetAllPoints()
	back:SetColorTexture(1, 1, 1, 0.12)
	f.bar = bar
	if Style and Style.SkinOnShow then
		Style.SkinOnShow(f)
	end
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f) -- Shift+scroll = size, Escape closes (as the route panel)
	end
	local acc = 0
	f:SetScript("OnUpdate", function(_, dt)
		acc = acc + dt
		if acc >= 0.25 then
			acc = 0
			ns.ForeverFlightTimerUpdate()
		end
	end)
	f:Hide()
	panel = f
	return f
end

--- Shows, hides and paints the panel. Called by ForeverTravel.lua when a trip starts or ends, and 4x a second while shown.
function ns.ForeverFlightTimerUpdate()
	local cur = ns.ForeverFlightCurrent
	local t, elapsed
	if cur then
		t, elapsed = cur()
	end
	if not t then
		why = (why:find("^showing") and "landed: panel hidden") or why
		if panel then
			panel:Hide()
		end
		return
	end
	if not ns.IsForeverFlightTimerOn() then
		why = "switched off (Quiet helpers)"
		if panel then
			panel:Hide()
		end
		return
	end
	local other = QuietFor()
	if other then
		why = ("quiet: %s runs and has its own flight timer (/mh flighttimer force on shows MH's too)"):format(other)
		if panel then
			panel:Hide()
		end
		if t.test and t.est and elapsed > t.est + 3 and ns.ForeverFlightTestTrip then
			ns.ForeverFlightTestTrip(nil)
		end
		return
	end
	if not t.test and elapsed > 8 and not (UnitOnTaxi and UnitOnTaxi("player")) then
		why = "not on a flight any more: panel hidden"
		if panel then
			panel:Hide()
		end
		return
	end
	if t.test and t.est and elapsed > t.est + 3 then
		if ns.ForeverFlightTestTrip then
			ns.ForeverFlightTestTrip(nil)
		end
		why = "test flight ended"
		return
	end
	local f = Build()
	f.icon:SetTexture(Icon())
	local dest = t.to and ns.ForeverFlightNodeName and ns.ForeverFlightNodeName(t.to) or "?"
	if t.est then
		local left = t.est - elapsed
		if left < 0.5 then
			f.time:SetText(ns:L("FFLY_LANDING"))
			f.bar:SetValue(0)
		else
			f.time:SetText((t.learned and "" or "~") .. Mss(left))
			f.bar:SetValue(math.max(0, math.min(1, left / t.est)))
		end
		f.sub:SetText(ns:L(t.learned and "FFLY_TO_FMT" or "FFLY_TO_EST_FMT"):format(dest))
	else
		f.time:SetText(Mss(elapsed))
		f.bar:SetValue(0)
		f.sub:SetText(ns:L("FFLY_TO_FIRST_FMT"):format(dest))
	end
	if t.test then
		f.sub:SetText(ns:L("FFLY_TEST"))
	end
	why = ("showing: %s, %s"):format(t.test and "test flight" or ("to node " .. tostring(t.to)),
		t.est and (("%s %d s, %d s gone"):format(t.learned and "learned" or "estimate", math.floor(t.est + 0.5),
			math.floor(elapsed))) or ("no time known, counting up (%d s)"):format(math.floor(elapsed)))
	f:Show()
end

--------------------------------------------------------------------------------
-- Events and /mh flighttimer
--------------------------------------------------------------------------------
local ev = CreateFrame("Frame")
pcall(ev.RegisterEvent, ev, "ADDON_LOADED")
pcall(ev.RegisterEvent, ev, "TAXIMAP_OPENED")
pcall(ev.RegisterEvent, ev, "PLAYER_LOGIN")
ev:SetScript("OnEvent", function(_, event)
	if event == "TAXIMAP_OPENED" then
		C_Timer.After(0.3, HookOpenMap)
	else
		HookMaps()
		if event == "PLAYER_LOGIN" and GameTooltip and GameTooltip.HookScript then
			GameTooltip:HookScript("OnHide", function()
				tipDone = nil
			end)
			if GameTooltip:HasScript("OnTooltipCleared") then
				GameTooltip:HookScript("OnTooltipCleared", function()
					tipDone = nil
				end)
			end
		end
	end
end)

function ns.ForeverFlightTimerSlash(arg)
	arg = (arg or ""):lower()
	local P = "|cffffcc00Midnight Helper:|r "
	if arg == "force on" or arg == "force off" then
		if type(ns.db) == "table" then
			if arg == "force on" then
				ns.db.foreverFlightTimerForce = true
			else
				ns.db.foreverFlightTimerForce = nil
			end
		end
		print(P .. ("flight timer: force %s (MH's timer and tooltip line %s while FlightGames runs)"):format(
			Forced() and "ON" or "off", Forced() and "show too" or "stay quiet"))
		ns.ForeverFlightTimerUpdate()
		return
	end
	if arg == "test" then
		if ns.ForeverFlightTestTrip and ns.ForeverFlightTestTrip(30) then
			print(P .. "flight timer: 30 s test flight started (same panel as a real flight; nothing is learned)")
			if QuietFor() then
				print(("  but MH stays quiet: %s runs. /mh flighttimer force on shows it anyway"):format(QuietFor()))
			end
		else
			print(P .. "flight timer: you are on a real flight, no test now")
		end
		return
	elseif arg == "stop" then
		if ns.ForeverFlightTestTrip then
			ns.ForeverFlightTestTrip(nil)
		end
		print(P .. "flight timer: test stopped")
		return
	end
	local learned = 0
	for _ in pairs(type(ns.db) == "table" and ns.db.foreverFlightTimes or {}) do
		learned = learned + 1
	end
	print(P .. ("flight timer: %s; %s"):format(ns.IsForeverFlightTimerOn() and "on" or "OFF (Quiet helpers)", why))
	print(("  FlightGames: %s; force: %s%s"):format(Loaded("FlightGames") and "loaded" or "not loaded",
		Forced() and "ON" or "off", QuietFor() and " -> MH stays quiet" or ""))
	print(("  flight map tooltip: last hovered on %s; last line: %s"):format(mapSeen, lastLine))
	print(("  hooks: TaxiNodeOnButtonEnter %s, FlightMap pin mixin %s"):format(hookedTaxiGlobal and "yes" or "no",
		hookedPinMixin and "yes" or "no (Blizzard_FlightMap not loaded yet, or absent)"))
	print(("  learning: %s; %d trip(s) timed"):format(ns.ForeverFlightLearnLine and ns.ForeverFlightLearnLine() or "?", learned))
	print("  /mh flighttimer test = a 30 s test flight on the same panel; /mh flighttimer stop ends it;"
		.. " /mh flighttimer force on|off = show MH's too while FlightGames runs")
end
