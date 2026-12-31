--[[
	Midnight Helper — NativeArrow (standalone route guidance).

	Draws our own on-screen direction arrow AND drives Blizzard's native user
	waypoint + SuperTrack toward the active route lead, so routing works WITHOUT
	TomTom and keeps flowing to the next stop on arrival. Retail has no built-in
	rotating arrow of its own, so we ship one.

	Runs in two situations only:
	  1. No TomTom installed  -> we are the only guidance, so we drive it.
	  2. TomTom present but its crazy arrow is DOWN (hidden) -> safety net.
	While TomTom's crazy arrow is actually showing, this module stands down.

	IMPORTANT — zone robustness (the bug that kept coming back):
	The shared lead `ns.lastTarget` is poked/cleared by several modules' zone
	handlers (e.g. Delves nils it when it thinks travel is complete). If the arrow
	depended on `ns.lastTarget` staying alive, it would vanish the moment you fly
	out of a city/zone. So this module leans on the STABLE signal `ns._mhRouteOwner`
	(only cleared when a route genuinely ends) and keeps its OWN cached copy of the
	lead. A transient `ns.lastTarget = nil` can no longer kill the arrow — only the
	owner clearing (route done) does.
]]

local _, ns = ...

local C_Map, C_SuperTrack, C_Timer = C_Map, C_SuperTrack, C_Timer
local atan2 = math.atan2 or function(y, x) return math.atan(y / x) end

-- If the arrow ever points the exact opposite way on your client, set this to
-- math.pi (the world-coordinate axis sign is the only thing that could differ).
local ROTATION_OFFSET = 0

local DEFAULT_SIZE, MIN_SIZE, MAX_SIZE = 64, 28, 160

-- The rare "arrived" radius (40 yd) and the lost-detour-rare timer (10 s) moved to Rares.lua in Travel phase 4: the
-- route runner asks the rare route on arrival, with TomTom or without.

-- Per-content styling for the arrow: which type of route currently owns the shared
-- arrow (ns._mhRouteOwner) decides the accent colour and the little badge icon that
-- sits next to the target name. Icon paths are plain Interface\Icons textures (always
-- present on every client) so there's no atlas-version risk. r/g/b tints the arrow +
-- label. Any owner not listed falls back to DEFAULT_STYLE (gold, no icon).
local OWNER_STYLE = {
	rare        = { icon = "Interface\\Icons\\Ability_Hunter_MarkedForDeath", r = 1.00, g = 0.32, b = 0.32 }, -- rood: rare
	-- WoW Forever (18 Nov 2026, ForeverRares.lua): one rare's spot. Looks like `rare`, but it is a single destination,
	-- so it is released on arrival like `waypoint` (Midnight's `rare` route manages its own lifecycle).
	rarespot    = { icon = "Interface\\Icons\\Ability_Hunter_MarkedForDeath", r = 1.00, g = 0.32, b = 0.32 },
	-- WoW Forever (1 Dec 2026, ForeverGatherSpots.lua): the gathering loop. Green like the herb dots; it moves on by
	-- itself, so it is NOT in the release-on-arrival list below.
	gather      = { icon = "Interface\\Icons\\INV_Misc_Herb_01",            r = 0.35, g = 0.95, b = 0.35 },
	treasure    = { icon = "Interface\\Icons\\INV_Misc_Coin_01",             r = 1.00, g = 0.82, b = 0.20 }, -- goud: treasure/chest
	achievement = { icon = "Interface\\Icons\\Achievement_Quests_Completed_08", r = 1.00, g = 0.90, b = 0.42 }, -- geel: achievement
	reset       = { icon = "Interface\\Icons\\INV_Misc_Map_01",              r = 0.42, g = 0.78, b = 1.00 }, -- blauw: reset-route
	-- Voorbereid voor toekomstige claimers (schaadt niet als ze nooit gezet worden):
	delve       = { icon = "Interface\\Icons\\INV_Misc_Cave_01",             r = 0.35, g = 0.95, b = 1.00 }, -- fel cyaan: delve (contrast op felle lucht)
	ritual      = { icon = "Interface\\Icons\\Spell_Shadow_DemonicCircleTeleport", r = 0.72, g = 0.45, b = 1.00 }, -- paars: ritual
}
local DEFAULT_STYLE = { icon = nil, r = 1.00, g = 0.82, b = 0.00 }

local function OwnerStyle()
	return OWNER_STYLE[ns._mhRouteOwner] or DEFAULT_STYLE
end

-- Map (0..1) coords -> world (yard) coords. pcall-safe; nil when unavailable.
-- World coords are isotropic and comparable across maps on the same continent.
local function MapToWorld(mapID, x01, y01)
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D and mapID) then
		return nil
	end
	local ok, _, world = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(x01, y01))
	if ok and type(world) == "table" then
		if world.GetXY then
			return world:GetXY()
		end
		return world.x, world.y
	end
	return nil
end

-- Continent/instance id for a map (first return of GetWorldPosFromMapPos). World
-- coords are only comparable within one continent, so a target on another continent
-- (e.g. you portaled to Orgrimmar while routing a Midnight rare) must NOT draw a
-- direction/distance — the numbers would be meaningless.
-- Continent id is stable per mapID, so cache it: the arrow's ~30 Hz loop asked for
-- it twice per tick (player + target), each allocating a Vector2D (review F3.3).
local continentCache = {}
local function MapContinent(mapID)
	if not mapID then
		return nil
	end
	local cached = continentCache[mapID]
	if cached ~= nil then
		return cached
	end
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then
		return nil
	end
	local ok, cont = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(0.5, 0.5))
	if ok and cont ~= nil then
		continentCache[mapID] = cont
		return cont
	end
	return nil -- transient failure: don't cache, retry next tick
end

--- 🔴 IS ONE OF THESE MAPS SIMPLY INSIDE THE OTHER? Ask the client, do not model it.
---
--- Measured 24 aug 2026 from Rob's `/mh arrow`: standing in Silvermoon City (2393) with a
--- delve target in Eversong Woods (2395), the arrow announced "other continent — travel
--- back" and pointed him at the Portal to Harandar. Nothing was wrong with the route — the
--- target was right both before and after — but Silvermoon City carries its own coordinate
--- space, so GetWorldPosFromMapPos hands back a different continent for a zone you reach by
--- walking out of the gate.
---
--- The comment on the continent test already predicted this shape for the Vaults: "true
--- sentence and useless advice". Same fault, one zone over, and it has been shipping.
---
--- ⚠️ NOT a hardcoded pair, and not an extension of TravelPlan's INSIDE table. The client
--- publishes the real hierarchy through GetMapInfo().parentMapID, so containment is read
--- rather than declared -- which also covers every city, every Vault and everything a
--- future patch adds without anyone remembering to update a list.
local parentCache = {}
local function ParentMap(mapID)
	if not mapID then
		return nil
	end
	local cached = parentCache[mapID]
	if cached ~= nil then
		return cached or nil
	end
	if not (C_Map and C_Map.GetMapInfo) then
		return nil
	end
	local ok, info = pcall(C_Map.GetMapInfo, mapID)
	local p = (ok and type(info) == "table") and tonumber(info.parentMapID) or nil
	-- `false` marks "asked and there is none", so a top-level map is not re-queried
	-- every tick by a cache that cannot tell nil from unknown.
	parentCache[mapID] = p or false
	return p
end

--- True when either map contains the other, however deeply.
local function OneContainsTheOther(a, b)
	if not (a and b) then
		return false
	end
	if a == b then
		return true
	end
	for _, pair in ipairs({ { a, b }, { b, a } }) do
		local m, target, hops = pair[1], pair[2], 0
		while m and hops < 12 do -- hop cap: a malformed chain must not hang the arrow
			m = ParentMap(m)
			hops = hops + 1
			if m == target then
				return true
			end
		end
	end
	return false
end

--- The sentence when you stand ON a travel step. 20 Nov 2026, Rob (via sparring), after Carola's zeppelin on a class
--- training route: "Dat is natuurlijk technisch niet correct, want je loopt niet door de Zeppelin heen. Je neemt de
--- Zeppelin." So a ride (boat, zeppelin, tram, skycutter) says wait and get on; a portal or door keeps "go through".
--- Forever steps carry linkKind (ForeverTravel.lua LINKS); Midnight route-search steps come from MOUNTRUN_HUBS and
--- their label is already a whole sentence ("Take the zeppelin to Grom'gol.").
local RIDE_KINDS = { boat = true, zeppelin = true, tram = true, sky = true, loop = true }
function ns.ArrowAtStepText(step, name)
	local kind = step and step.linkKind
	-- 7 Dec 2026 (Rob at a Forever flight master: "Begrijp ik dat ik dan door hele bedden door moet lopen?"): a flight is
	-- taken, not walked through. Its own sentence, with where to fly (client name of the flight point).
	if kind == "flight" and step.flyTo then
		return ns:L("ARROW_AT_FLIGHT_FMT"):format(step.flyTo)
	end
	local sentence = false
	local hubKey = step and type(step.source) == "string" and step.source:match("^MOUNTRUN_HUBS%.(.+)$")
	if hubKey then
		local hub = ns.MOUNTRUN_HUBS and ns.MOUNTRUN_HUBS[hubKey]
		kind = hub and hub.kind
		sentence = true
	end
	-- Midnight's boats are captains you talk to (MOUNTRUN_STEP_BOAT says so); only zeppelin and tram are a wait there.
	local ride = kind and RIDE_KINDS[kind] and not (sentence and kind == "boat")
	if sentence then
		return (ns:L(ride and "ARROW_AT_RIDE_SENTENCE" or "ARROW_AT_SENTENCE")):format(name)
	end
	return (ns:L(ride and "ARROW_AT_RIDE" or "ARROW_AT_STEP")):format(name)
end

local function PlayerWorld()
	if not (C_Map and C_Map.GetBestMapForUnit) then
		return nil
	end
	local pmap = C_Map.GetBestMapForUnit("player")
	if not pmap then
		return nil
	end
	local pos = C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(pmap, "player")
	if not pos then
		return nil
	end
	local px, py = pos:GetXY()
	if not (px and py) then
		return nil
	end
	return MapToWorld(pmap, px, py)
end

local function TargetKey(t)
	if not (t and t.mapID) then
		return nil
	end
	return tostring(t.mapID) .. ":" .. tostring(t.x) .. ":" .. tostring(t.y)
end

local function HasNativeWaypoint()
	return (C_Map and C_Map.HasUserWaypoint and C_Map.HasUserWaypoint()) and true or false
end

--- The game's user waypoint as map, x, y (0-1), or nil when there is none or it cannot be read (secret, old API).
local function ReadUserWaypoint()
	if not (C_Map and C_Map.GetUserWaypoint) then
		return nil
	end
	local ok, pt = pcall(C_Map.GetUserWaypoint)
	if not ok or type(pt) ~= "table" then
		return nil
	end
	local map, x, y = pt.uiMapID, nil, nil
	local pos = pt.position
	if type(pos) == "table" or type(pos) == "userdata" then
		if pos.GetXY then
			local okXY, a, b = pcall(pos.GetXY, pos)
			if okXY then
				x, y = a, b
			end
		else
			x, y = pos.x, pos.y -- some Forever APIs hand back a plain {x, y} table (OpenMap review, 7 Nov 2026)
		end
	end
	if map == nil or x == nil or y == nil then
		return nil
	end
	if issecretvalue and (issecretvalue(map) or issecretvalue(x) or issecretvalue(y)) then
		return nil
	end
	return map, x, y
end
ns.ReadUserWaypoint = ReadUserWaypoint -- Core.lua reads the pin back with it (ns.PlaceBlizzardPin)

--- 🔴 ONLY CLEAR A PIN THAT IS STILL OURS — 7 Nov 2026 (OpenMap review; Rob: "Ja, repareer").
--- A route's end used to call ClearUserWaypoint whenever we had once set a pin, without looking at what was there
--- now. A pin the player had put down meanwhile (Blizzard's map, OpenMap, any map addon) was wiped with it. We now
--- remember where the client put OUR pin (read back right after setting it) and clear only when the pin is still
--- there. Can't read it (no point stored, or the current one is unreadable): the old behaviour, clear — a stale MH pin
--- outliving its route was the 7 Sep 2026 complaint below, and that must not come back.
local mhOwnedPoint
ns._mhArrowLastClear = nil -- for /mh arrow: what the last route end did with the pin

local function RememberOurWaypoint()
	local map, x, y = ReadUserWaypoint()
	mhOwnedPoint = map and { map = map, x = x, y = y } or nil
end

local function ClearOurWaypoint()
	local mine = mhOwnedPoint
	mhOwnedPoint = nil
	if not (HasNativeWaypoint() and C_Map and C_Map.ClearUserWaypoint) then
		return
	end
	local map, x, y
	if mine then
		map, x, y = ReadUserWaypoint()
		if map and not (map == mine.map and math.abs(x - mine.x) < 0.0005 and math.abs(y - mine.y) < 0.0005) then
			ns._mhArrowLastClear = "kept a pin that is not ours"
			return
		end
	end
	pcall(C_Map.ClearUserWaypoint)
	ns._mhArrowLastClear = (mine and map) and "cleared our pin" or "cleared (could not compare)"
end

-- Track when TomTom's crazy arrow was last visible, so a brief clear (it blanks for
-- a moment on each waypoint arrival) doesn't instantly flash our arrow.
local ttArrowLastSeen = 0
local function TomTomArrowShowing()
	local f = _G.TomTomCrazyArrow
	local shown = (f and f.IsShown and f:IsShown()) and true or false
	if shown then
		ttArrowLastSeen = (GetTime and GetTime()) or 0
	end
	return shown
end

-- Stable "a route is live" signal: an owner is claimed only during a real route
-- and cleared only when it genuinely ends (never merely on a zone change).
local function RouteOwned()
	return (ns._mhRouteOwner ~= nil) and true or false
end

-- Grace before we take over from a dropped TomTom arrow: avoids flashing our arrow
-- during the brief blank on each arrival, while still stepping in for a real drop.
local TT_GRACE = 4

-- Should THIS module drive guidance right now?
--   * no TomTom             -> yes (only guidance available)
--   * TomTom arrow down >4s -> yes (safety net for a real drop)
--   * TomTom arrow shown/    -> no  (leave the working crazy arrow alone; don't flash
--     recently shown             on the momentary clear at each waypoint arrival)
local function ShouldDriveNative(lead)
	if ns.IsTomTomReady and ns.IsTomTomReady() then
		if TomTomArrowShowing() then
			return false
		end
		--- 🔴 TOMTOM WITH NO POINT, BESIDE THE LEAD = ARRIVED, NOT DROPPED. Rob, 16 Oct 2026, a route to the Labyrinth with a
		--- rare detour: "hij gebruikt onze eigen arrow na een tijdje … voor de rare". GEMETEN in travelRouteLog: the
		--- release at 16:15:46 (Tick, `atLead`) only runs after this function said yes, and the TomTom wake-up watcher
		--- (TravelRoute.lua) never fired — so TomTom had no point at all. AFGELEID: it removed the pin itself at its
		--- cleardistance (15 yd, ours), and 4 s later we drew ours on the spot. The 4 s safety net is for a TomTom that
		--- cannot point (another continent), which keeps its point; an empty TomTom near the lead is TomTom done.
		local tt = _G.TomTom
		if lead and lead.mapID and tt and tt.IsCrazyArrowEmpty then
			local okE, empty = pcall(tt.IsCrazyArrowEmpty, tt)
			if okE and empty then
				local pwx, pwy = PlayerWorld()
				local twx, twy = MapToWorld(lead.mapID, (lead.x or 0) / 100, (lead.y or 0) / 100)
				local near = (ns.Travel and ns.Travel.NEAR and ns.Travel.NEAR.tomtomArrived
					and ns.Travel.NEAR.tomtomArrived.yards) or 60
				if pwx and twx and ((pwx - twx) ^ 2 + (pwy - twy) ^ 2) <= near * near then
					return false
				end
			end
		end
		local now = (GetTime and GetTime()) or 0
		return (now - ttArrowLastSeen) >= TT_GRACE
	end
	return true
end

-- Is WaypointUI installed? It renders its own in-world pin from the Blizzard user
-- waypoint we set, which we keep setting either way so it has something to show.
-- Whether we then hide OUR arrow is a per-player choice — see YieldToWaypointUI
-- below; it used to be forced and is now off by default.
local function IsWaypointUIPresent()
	if WaypointUIAPI then
		return true
	end
	if C_AddOns and C_AddOns.IsAddOnLoaded then
		local ok, loaded = pcall(C_AddOns.IsAddOnLoaded, "WaypointUI")
		if ok and loaded then
			return true
		end
	end
	return false
end

--- Do we hide our arrow because WaypointUI is installed? DEFAULT: no.
---
--- ⚠️ The default flipped on 5 Aug, and the reason is Rob's: "dat is wel iets wat
--- wij beloven". Hiding for WaypointUI was a considered choice — one guide on
--- screen — but it quietly cancelled the route arrow for anyone who has that
--- addon, which is most of his testers. `/mh arrow` on his own machine reads
--- "wij sturen: ja / onze pijl getekend: nee", with TomTom switched off. A feature
--- that a release announced and that silently never appears is worse than two
--- indicators.
---
--- The two are not the same thing either, which is what makes the original
--- reasoning wrong rather than merely inconvenient: WaypointUI draws a PIN at a
--- place. Ours is a direction with a distance and the name of the next stop. A
--- player who wanted only the pin can still have it with one command.
---
--- TomTom is untouched. Its crazy arrow IS the same kind of thing as ours, so
--- standing down for it remains right.
local function YieldToWaypointUI()
	return (ns.db and ns.db.arrowYieldWaypointUI) and true or false
end

-- Our own cached lead. Survives transient ns.lastTarget = nil from zone handlers.
local activeLead

-- A snapshot of where the arrow points right now, for a route that wants to hand
-- control to a detour and get it back later. Reads the CACHE, not ns.lastTarget,
-- because zone handlers nil the latter mid-hunt (that is why activeLead exists).
function ns.GetActiveArrowLead()
	if activeLead and activeLead.mapID then
		return { mapID = activeLead.mapID, x = activeLead.x, y = activeLead.y, name = activeLead.name }
	end
	return nil
end

-- Per-lead caches so the ~30 Hz arrow loop doesn't recompute a stationary target
-- every tick (review F3.3). The target's world coords change only when the lead
-- changes; the label string only when the shown distance/name changes.
local leadWorldKey, leadWx, leadWy
local lastLabelName, lastLabelVal, lastLabelUnit, lastLabelHint

--- How close before the arrow adds what it knows about the destination. Deliberately
--- generous: this is "you are in the neighbourhood", not "you have arrived".
local ARRIVAL_HINT_YARDS = 80

--------------------------------------------------------------------------------
-- On-screen direction arrow (our own; retail has no built-in rotating arrow).
--------------------------------------------------------------------------------

local arrowFrame

local function ArrowSize()
	local s = MidnightHelperDB and tonumber(MidnightHelperDB.nativeArrowSize)
	if not s then
		return DEFAULT_SIZE
	end
	if s < MIN_SIZE then
		return MIN_SIZE
	elseif s > MAX_SIZE then
		return MAX_SIZE
	end
	return s
end

-- How far off a place can be because its source rounded it (31 Dec 2026, Rob at Cain Firesong: standing next to him the
-- arrow said 12 m and pointed sideways). Wowhead gives steps of 0.2 or 0.1 map-%; that is yards on a big map. Both
-- numbers on such a step = rounded: one step, plus the 5 yd you stand away from an NPC. 0 = a precise place.
-- MEASURED for one trainer (61.80, 52.40 against 61.97, 52.47); that every such number is rounded is derived.
local looseKey, looseYards
local function LooseYards(t)
	local key = TargetKey(t)
	if key == looseKey then
		return looseYards
	end
	looseKey, looseYards = key, 0
	local function On(step)
		for _, v in ipairs({ t.x or 0, t.y or 0 }) do
			local n = v / step
			if math.abs(n - math.floor(n + 0.5)) > 0.001 then
				return false
			end
		end
		return true
	end
	local step = On(0.2) and 0.2 or On(0.1) and 0.1
	if step then
		local ax, ay = MapToWorld(t.mapID, t.x / 100, t.y / 100)
		local bx, by = MapToWorld(t.mapID, (t.x - step) / 100, (t.y - step) / 100)
		if ax and bx then
			looseYards = math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2) + 5
		end
	end
	return looseYards
end

local function UpdateArrow()
	local f = arrowFrame
	local t = activeLead
	if not (f and t and t.mapID) then
		return
	end
	-- Different continent (e.g. you portaled to Orgrimmar mid-hunt): coords aren't
	-- comparable, so don't draw a bogus direction/distance — just name the target.
	--- ⚠️ nil IS NOT "ELSEWHERE". Rob, 18 aug: standing in the Vaults with a target on
	--- the Coiled Isle above him, the arrow read "other continent — travel back".
	---
	--- MapContinent returns nil when the lookup fails, and `nil ~= 947` is true, so an
	--- unreadable map was being reported as a different continent with full confidence.
	--- Same shape as the aura contract: unreadable ≠ absent. Both sides must resolve
	--- before this branch may claim anything.
	---
	--- ⚠️ And even when both resolve it can be misleading. The Vaults carry their own
	--- coordinate space, so 2509 and 2512 genuinely differ — while the thing the player
	--- has to do is walk out of a door, not fly across the world. "Travel back" is a
	--- true sentence and useless advice, which is the pairing this addon keeps having
	--- to fix.
	local pmap = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local pc, tc = MapContinent(pmap), MapContinent(t.mapID)
	local unreachable = pmap and pc and tc and pc ~= tc
	--- ...unless one map simply sits inside the other. Silvermoon City and Eversong Woods
	--- report different continents and are a walk apart; see OneContainsTheOther.
	if unreachable and OneContainsTheOther(pmap, t.mapID) then
		unreachable = false
	end
	--- WoW Forever (ForeverTravel.lua, 10 Nov 2026): Teldrassil is on Darkshore's continent but across the sea, and
	--- Ironforge from Stormwind is a tram ride, not a walk. Same continent, still "ask the travel plan first".
	if not unreachable and pmap and ns.ForeverTravelNeedsLink then
		local okN, need = pcall(ns.ForeverTravelNeedsLink, pmap, t.mapID, t.x, t.y)
		if okN and need then
			unreachable = true
		end
	end

	--- ⚠️ POINT AT THE FIRST STEP INSTEAD OF GIVING UP. Rob, 18 aug, standing on the
	--- isle with a target in the Underbelly: "kan hij niet zien dat ik er buiten sta
	--- en niet in de underbelly ben, dat moet anders."
	---
	--- He is right, and the previous fix only got halfway. The label had learned to
	--- name the door — but a name is not an arrow, and the door is standing on HIS
	--- OWN MAP with a real direction and a real distance. Refusing to draw was correct
	--- only about the destination; it was never correct about the next step.
	---
	--- So when the target sits in another coordinate space, ask the travel plan for
	--- the first step that IS on this map and steer to that. The arrow behaves
	--- normally — rotates, counts down the metres, advances when he arrives — and the
	--- black label is left for the case where genuinely nothing here helps.
	local standingOnStep, standingCast, standingStep
	if unreachable and ns.BuildTravelPlan then
		local okP, steps = pcall(ns.BuildTravelPlan, t.mapID, t.x, t.y, t.name)
		if okP and type(steps) == "table" then
			--- Where the player is on their own map, so a step they are already
			--- standing on can be told apart from one they still have to walk to.
			local px, py
			if C_Map and C_Map.GetPlayerMapPosition then
				local okQ, pos = pcall(C_Map.GetPlayerMapPosition, pmap, "player")
				if okQ and pos and pos.GetXY then
					local okXY, a, b = pcall(pos.GetXY, pos)
					if okXY and a then
						px, py = a * 100, b * 100
					end
				end
			end
			for _, s in ipairs(steps) do
				--- A step on a map around (or inside) the player's counts as on it: from Silvermoon City the
				--- Labyrinth's door in Eversong Woods is a walk (Rob, 17 Oct 2026). The world-position maths
				--- below already draws Silvermoon -> Eversong targets. `px/py` are on `pmap`, so the
				--- "standing on it" test only runs for a step on the player's own map.
				local onMine = s.mapID == pmap
				--- Forever: a dock in the next zone on your own continent is a walk too (world positions compare).
				local onMyLand = s.forever and pc and MapContinent(s.mapID) == pc
				if s.kind ~= "arrive" and s.x and s.y and (onMine or onMyLand or OneContainsTheOther(s.mapID, pmap)) then
					--- ⚠️ DO NOT POINT AT SOMEONE'S OWN FEET. Rob, 18 aug: walking into
					--- the gate corridor, the arrow kept pointing back at the gate. His
					--- `/mh here` explains it — inside the corridor the client still
					--- reports him on 2512 at 43.12/44.19, right on top of the door. He
					--- had not crossed onto 2509 yet, so the step was not "done", and
					--- an arrow to a place you are standing in spins uselessly.
					---
					--- There is nothing further to point at either: the next step is on
					--- a map he is not on. So say the true thing — you are at it, walk
					--- through — instead of drawing a direction to nowhere.
					--- Forever teleport (ForeverTravel.lua, 20 Nov 2026): a cast happens where you stand, so this
					--- step is always "here". Its label is a whole instruction ("cast Teleport: Stormwind").
					if s.cast then
						standingCast = s.label
						if steps.totalMin then
							standingCast = standingCast .. " " .. (ns:L("FTRAVEL_ABOUT_FMT")):format(
								math.max(1, math.floor(steps.totalMin + 0.5)))
						end
						break
					end
					-- 21 Nov 2026 (Rob at Orgrimmar's tower: two zeppelins 1.3 map-% apart): a Forever stop carries its own
					-- radius (half the way to the nearest other stop, ForeverTravel.lua ns.ForeverStopRadius); else 2.
					local rad = s.atRadius or 2
					if onMine and px and ((s.x - px) ^ 2 + (s.y - py) ^ 2) < rad * rad then
						standingOnStep = ns.TravelStepName and ns.TravelStepName(s, s.label)
							or (s.localized and ns:L(s.label) or s.label)
						standingStep = s
						break
					end
					t = {
						mapID = s.mapID,
						x = s.x,
						y = s.y,
						name = ns.TravelStepName and ns.TravelStepName(s, t.name)
							or (s.localized and ns:L(s.label) or (s.label or t.name)),
					}
					unreachable = false
					break
				end
			end
		end
	end

	if unreachable then
		--- 🔴 THREE TEXTURES MAKE THIS ARROW, AND ONLY ONE WAS BEING HIDDEN. Rob, 5 Sep 2026,
		--- standing in Dornogal: *"het is een statische pijl die altijd naar boven wijst, is
		--- dat niet fout??"* Yes, and he is pointing at the outline.
		---
		--- `f.tex` is the coloured arrow; `f.texOutline` and `f.texGlow` are two more
		--- MinimapArrow textures stacked under it (created at :622 and :629, shown together
		--- at :507 and :511). Hiding only `f.tex` leaves a dark arrow behind at whatever
		--- rotation it last held -- straight up when there never was one.
		---
		--- 📌 An arrow is a CLAIM ABOUT DIRECTION. Refusing to compute one across continents
		--- is right and deliberate (see below); leaving a shape on screen that looks like the
		--- answer anyway undoes exactly that care, and reads as "north" to the player.
		---
		--- ⚠️ Same shape as the gate this codebase already warns about in Delves.lua: a
		--- condition applied to one of several identical siblings shows the wrong answer part
		--- of the time. Any texture added to this arrow must be hidden here too.
		f.tex:Hide()
		if f.texOutline then f.texOutline:Hide() end
		if f.texGlow then f.texGlow:Hide() end
		if f.icon then f.icon:Hide() end
		local other = ns:L("ARROW_OTHER_CONTINENT")
		if not other or other == "ARROW_OTHER_CONTINENT" then
			other = "(other continent)"
		end

		--- ⚠️ FROM INSIDE AN INSTANCE, "other continent" IS A GUESS WE CANNOT MAKE.
		--- Rob, 19 aug: standing in a delve he asked for the nearest bountiful one and got
		--- "The Shadow Enclave (other continent — travel back) head for Fairbreeze Village".
		--- Fairbreeze may well be right once he is outside, but the verdict in the middle is
		--- invented: a delve's own map has no continent relationship to anything outdoors, so
		--- "unreachable" in here means "you are indoors", not "you are far away". It could
		--- have been the delve next door and the label would have read the same.
		---
		--- One thing IS true from in here and it is the thing he has to do first, so say that
		--- and leave the travel hint to speak for the part that comes after.
		if IsInInstance and select(1, IsInInstance()) then
			local inside = ns:L("ARROW_LEAVE_INSTANCE_FIRST")
			if inside and inside ~= "ARROW_LEAVE_INSTANCE_FIRST" then
				other = inside
			end
		end

		--- ⚠️ Rob, 17 aug: "waarom krijg ik dit en wat moet ik ermee?!? ik zie geen
		--- afstand of niks." Refusing to draw a direction across continents is right —
		--- it would be invented — but naming the target and stopping there tells him
		--- what he is looking for and nothing about what to do, which is the half of
		--- the job this addon exists for.
		---
		--- We already know the answer and were not saying it: the same flight point
		--- this addon prints to chat when the route is first set. Naming it turns a
		--- dead label into one instruction. Still no direction and no distance, because
		--- there honestly is none from here.
		--- Prefer the first step of the actual plan over the destination's flight point.
		--- Standing inside the Vaults, "head for Tokka's Landing" is where you end up;
		--- the door out is what you do NEXT, and that is the difference between a label
		--- and an instruction. Falls back to the flight point when no plan exists.
		local aim, hearthLine, aimIsSentence
		-- First choice across continents: Hearthstone to Silvermoon, then the city portal (7 Oct 2026, Delves.lua
		-- ns.MHHearthRouteFor). Only when the Hearthstone is ready and bound in Silvermoon. A whole sentence, so it
		-- does not go through ARROW_FLY_TO ("head for …").
		if ns.MHHearthRouteFor then
			local okH, portalName = pcall(ns.MHHearthRouteFor, t.mapID)
			if okH and portalName then
				hearthLine = (ns:L("TRAVEL_HS_THEN_PORTAL_FMT")):format(portalName)
				aim = hearthLine
			end
		end
		if not aim and ns.BuildTravelPlan then
			local okP, steps = pcall(ns.BuildTravelPlan, t.mapID, t.x, t.y, t.name)
			if okP and type(steps) == "table" then
				for _, s in ipairs(steps) do
					if s.kind ~= "arrive" and s.label then
						aim = ns.TravelStepName and ns.TravelStepName(s, s.label) or (s.localized and ns:L(s.label) or s.label)
						aimIsSentence = s.source == "Travel.WayHome" -- a whole instruction, not a place name
						break
					end
				end
			end
		end
		if not aim and ns.GetNearestFlightPoint then
			local ok, fp = pcall(ns.GetNearestFlightPoint, t.mapID, t.x, t.y)
			if ok and type(fp) == "string" and fp:find("%w") then
				aim = fp
			end
		end
		-- 19 Dec 2026: the name opens the line, so a route step ("the flight master: …") gets a capital (ns.CapFirst).
		local tname = (ns.CapFirst and ns.CapFirst(t.name or "")) or t.name or ""
		if standingCast then
			-- Forever: the first step is a teleport you cast here. One instruction, no direction.
			f.label:SetText(("%s  |cffffd100%s|r"):format(tname, standingCast))
		elseif standingOnStep then
			-- You are on it. One instruction, no direction, no distance.
			f.label:SetText(("|cffffd100%s|r"):format(ns.ArrowAtStepText(standingStep, standingOnStep)))
		elseif hearthLine then
			f.label:SetText(("%s  %s  |cff8fd3ff%s|r"):format(tname, other, hearthLine))
		elseif aim then
			f.label:SetText(("%s  %s  |cff8fd3ff%s|r"):format(
				tname, other, aimIsSentence and aim or (ns:L("ARROW_FLY_TO")):format(aim)))
		else
			f.label:SetText(tname .. "  " .. other)
		end
		lastLabelName, lastLabelVal, lastLabelUnit = nil, nil, nil -- invalidate label cache
		return
	end
	-- (the same verdict is also said in chat — see AnnounceUnreachable)
	local pwx, pwy = PlayerWorld()
	-- Target is stationary: recompute its world coords only when the lead changes.
	local tkey = TargetKey(t)
	-- (see AnnounceUnreachable below — the same verdict, said where everyone can hear it)
	if tkey ~= leadWorldKey then
		leadWorldKey = tkey
		leadWx, leadWy = MapToWorld(t.mapID, (t.x or 0) / 100, (t.y or 0) / 100)
	end
	local twx, twy = leadWx, leadWy
	local facing = GetPlayerFacing and GetPlayerFacing()
	if not (pwx and twx and facing) then
		return
	end
	local dx, dy = twx - pwx, twy - pwy
	local dist = math.sqrt(dx * dx + dy * dy)
	f.tex:Show()
	-- North-pointing texture, rotated counter-clockwise for positive radians.
	local rot = atan2(dy, dx) - facing + ROTATION_OFFSET
	f.tex:SetRotation(rot)
	if f.texOutline then
		f.texOutline:Show()
		f.texOutline:SetRotation(rot)
	end
	if f.texGlow then
		f.texGlow:Show()
		f.texGlow:SetRotation(rot)
	end
	-- Accent colour follows the content type owning the arrow; the "almost there"
	-- green still wins when you're right on top of the target.
	local style = OwnerStyle()
	if dist < 12 then
		f.tex:SetVertexColor(0.35, 1, 0.35) -- basically there
	else
		f.tex:SetVertexColor(style.r, style.g, style.b)
	end
	-- Per-type badge next to the name (chest/skull/etc.), or hidden for generic routes.
	if f.icon then
		if style.icon then
			f.icon:SetTexture(style.icon)
			f.icon:Show()
		else
			f.icon:Hide()
		end
	end
	if f.label then
		f.label:SetTextColor(style.r, style.g, style.b)
	end
	local shown, unit = dist, "yd"
	if MidnightHelperDB and MidnightHelperDB.nativeArrowMeters then
		shown, unit = dist * 0.9144, "m" -- 1 yard = 0.9144 m
	end
	-- Only rebuild the label string when something visible changed (~30 Hz loop): the
	-- floored distance rarely moves between adjacent ticks, so this skips most allocs.
	--- ⚠️ AN ARRIVAL HINT, SHOWN ONLY ON ARRIVAL. A coordinate is right for the whole
	--- journey; it is at the destination that it can mislead, because the player stands
	--- on the dot, sees nothing, and blames the data. Two measured cases on 19 aug: a
	--- rare that swims (three sources, three points, one line) and a rare that is not
	--- there until you open a chest — where every published coordinate is the chest.
	---
	--- Saying it earlier would undercut a direction that is perfectly good all the way.
	local hint = (t.hintKey and dist <= ARRIVAL_HINT_YARDS) and t.hintKey or nil
	-- An NPC route (Forever trainer/vendor) may say "you're there, look around" up close: a list place can be rounded
	-- by a few metres, and an arrow pointing through a wall at 12 m reads as broken (Rob, 11 Nov 2026, Aramis Hammerhand).
	if not hint and t.nearKey and t.nearYards and dist <= t.nearYards then
		hint = t.nearKey
	end
	-- Closer than the place itself is precise: a direction and a distance would be made up. Only "look around" is true.
	-- Further out the arrow keeps pointing, and a precise place points until you arrive (Rob, 8 Nov 2026).
	local blind = hint ~= nil and hint == t.nearKey and dist <= LooseYards(t)
	if blind then
		f.tex:Hide()
		if f.texOutline then
			f.texOutline:Hide()
		end
		if f.texGlow then
			f.texGlow:Hide()
		end
	end
	local shownInt = blind and -1 or math.floor(shown + 0.5)
	if t.name ~= lastLabelName or shownInt ~= lastLabelVal or unit ~= lastLabelUnit
		or hint ~= lastLabelHint then
		lastLabelName, lastLabelVal, lastLabelUnit = t.name, shownInt, unit
		lastLabelHint = hint
		local text = (ns.CapFirst and ns.CapFirst(t.name or "")) or t.name or ""
		if not blind then
			text = ("%s  %d %s"):format(text, shownInt, unit)
		end
		if hint then
			--- ⚠️ THIS LOOKUP IS INVISIBLE TO THE LINTER. Check [1] only resolves locale
			--- keys written as literals, and says so itself — "dynamic refs skipped,
			--- blind spot". The key here arrives in a variable from the rare's own row,
			--- so a typo in the data would put a raw key name on the arrow and nothing
			--- would fail the build. The resolver hands the key back when it cannot
			--- resolve it, so compare against it and drop the hint instead.
			local resolved = ns:L(hint)
			if resolved and resolved ~= hint then
				text = text .. "  " .. resolved
			end
		end
		f.label:SetText(text)
	end
end

local function EnsureArrowFrame()
	if arrowFrame then
		return arrowFrame
	end
	local f = CreateFrame("Frame", "MidnightHelperNativeArrow", UIParent)
	local sz = ArrowSize()
	f:SetSize(sz, sz)
	f:SetFrameStrata("HIGH")
	f:SetPoint("CENTER", UIParent, "CENTER", 0, 170)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local point, _, relPoint, x, y = self:GetPoint()
		MidnightHelperDB = MidnightHelperDB or {}
		MidnightHelperDB.nativeArrowPos = { point, relPoint, x, y }
	end)
	-- Right-click the arrow to clear the active route (most intuitive place to do it).
	f:SetScript("OnMouseUp", function(_, button)
		if button == "RightButton" and ns.ClearActiveRoute then
			ns.ClearActiveRoute()
		end
	end)
	f:SetScript("OnEnter", function(self)
		if not GameTooltip then
			return
		end
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine("Midnight Helper", 1, 0.82, 0)
		GameTooltip:AddLine("Drag to move · Right-click to clear the route", 0.9, 0.9, 0.9, true)
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)

	-- TWO halos, because one is only ever right half the time.
	--
	-- There used to be just the dark one, and its own comment named the case it
	-- solves: "bright sky, pale walls". Rob, 5 Aug: against dark ground the blue
	-- arrow on a black halo is nearly invisible — a dark outline adds nothing to a
	-- dark background. The arrow floats over the world, so both cases happen within
	-- one lap of a route.
	--
	-- Outer pale glow first (reads on dark), then the dark edge just inside it
	-- (reads on light), then the coloured arrow. Both are anchored to the frame's
	-- corners with a fixed inset, so they scale and rotate with it.
	local glow = f:CreateTexture(nil, "BACKGROUND")
	glow:SetTexture("Interface\\Minimap\\MinimapArrow")
	glow:SetPoint("TOPLEFT", f, "TOPLEFT", -7, 7)
	glow:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 7, -7)
	glow:SetVertexColor(1, 1, 1, 0.45)
	f.texGlow = glow

	local outline = f:CreateTexture(nil, "ARTWORK")
	outline:SetTexture("Interface\\Minimap\\MinimapArrow")
	outline:SetPoint("TOPLEFT", f, "TOPLEFT", -3, 3)
	outline:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 3, -3)
	outline:SetVertexColor(0, 0, 0, 0.85)
	f.texOutline = outline

	local tex = f:CreateTexture(nil, "OVERLAY")
	tex:SetTexture("Interface\\Minimap\\MinimapArrow")
	tex:SetAllPoints(f)
	tex:SetVertexColor(1, 0.82, 0)
	f.tex = tex

	local label = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	label:SetPoint("TOP", f, "BOTTOM", 0, -2)
	label:SetJustifyH("CENTER")
	f.label = label

	-- Small per-type badge, pinned just left of the name text.
	local icon = f:CreateTexture(nil, "OVERLAY")
	icon:SetSize(16, 16)
	icon:SetPoint("RIGHT", label, "LEFT", -4, 0)
	icon:SetTexCoord(0.08, 0.92, 0.08, 0.92) -- trim the built-in icon border
	icon:Hide()
	f.icon = icon

	-- Restore a saved position (SavedVars are loaded by the time we first show).
	local pos = MidnightHelperDB and MidnightHelperDB.nativeArrowPos
	if type(pos) == "table" and pos[1] then
		f:ClearAllPoints()
		f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
	end

	local acc = 0
	f:SetScript("OnUpdate", function(self, elapsed)
		acc = acc + elapsed
		if acc < 0.03 then
			return
		end
		acc = 0
		UpdateArrow()
	end)

	f:Hide()
	arrowFrame = f
	return f
end

local function ShowArrow()
	local f = EnsureArrowFrame()
	if not f:IsShown() then
		f:Show()
	end
end

local function HideArrow()
	if arrowFrame and arrowFrame:IsShown() then
		arrowFrame:Hide()
	end
end

--- Say "that is not on this continent, go here first" in CHAT, once per target.
---
--- 🔴 THE ARROW'S LABEL IS NOT A CHANNEL. It only exists while we draw, and we stand down
--- for TomTom — which Rob and most of his testers run. So the one instruction this branch
--- produces has never reached them, and a fix to that branch on 24 aug looked "inert" for
--- five days because the branch was not running. Chat cannot be taken away by another addon.
--- Third instance of the rule CLAUDE.md added on 19 aug for the rare arrival hints.
---
--- ⚠️ ONCE PER TARGET, or it becomes noise. The driver runs on a timer; without the key
--- guard this would repeat every tick and teach the player to ignore our chat entirely.
---
--- ⚠️ NOT FROM INSIDE AN INSTANCE. A delve's map has no continent relationship to anything
--- outdoors, so "other continent" in there is invented rather than measured — the label
--- learned that on 19 aug and says "leave first" instead. In chat the honest move is to say
--- nothing at all: the player already knows they are indoors.
local announcedUnreachableKey
local function AnnounceUnreachable(t)
	if not (t and t.mapID) then
		announcedUnreachableKey = nil
		return
	end
	if IsInInstance and select(1, IsInInstance()) then
		return
	end
	--- A route that brings its own steps says them itself. Rob, 15 Oct 2026, Mount run → Nerub-ar Palace: chat said
	--- "Nerub-ar Palace is not on this continent. Head for Wildcamp Ul'ar first." The travel plan and the flight-point
	--- lookup below only know Midnight, so for an old-world target their "first" is invented. MountRun.lua sets this.
	if t.noTravelAdvice then
		return
	end
	--- 🔴 NEVER ANNOUNCE A TRAVEL LEG AS UNREACHABLE. Rob, 3 Sep 2026, standing in
	--- Harandar: chat said "Fly from Har'alnor to Torntusk Overlook", then one second
	--- later "Flight master: Har'alnor is not on this continent. Head for Portal to
	--- Harandar first." Two sentences about the same NPC, 1.2 km away, in his own zone.
	---
	--- 📌 The cause is that `ns.lastTarget` does two jobs. It is what the arrow POINTS at
	--- -- which must become the intermediate flight master, or the leg cannot be routed --
	--- and it is what this function treats as THE DESTINATION. When the leg overwrote it,
	--- this function started asking "how do I travel to Har'alnor" about a stop that was
	--- picked precisely because it is the nearest one to where the player already stands.
	---
	--- ⚠️ NARROWED THE SAME EVENING, because the first version of this guard was too strong
	--- and Rob's next screenshot proved it. I wrote that a leg is "unreachable-by-
	--- construction never". That holds at the MOMENT THE LEG IS MADE and not one second
	--- longer: he hearthstoned to Silvermoon, and the leg he had picked in Harandar became
	--- genuinely unreachable. There the message — "The Den is not on this continent, head
	--- for Portal to Harandar first" — was true, useful, and I had just silenced it.
	---
	--- 📌 So the test is not "is this a leg" but "is this leg still where I am". A leg on
	--- the player's own map cannot be unreachable and must stay quiet; a leg he has walked
	--- away from is an ordinary destination again and deserves the same honest answer as
	--- any other. Same lesson as the Vaults gate this morning: a fact measured once is not
	--- a fact that stays true.
	if t.leg then
		local pm = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
		if pm and tonumber(pm) == tonumber(t.mapID) then
			return
		end
	end
	local key = TargetKey(t)
	if key == announcedUnreachableKey then
		return
	end

	--- 🔴 Forever teleport first (20 Nov 2026): say it in chat, ON ANY CONTINENT. The sparring caught it the same day:
	--- "use your Hearthstone" lived on our arrow's label, and Rob runs TomTom in Forever (GEMETEN: the addon is there),
	--- so he would never have seen it — the rare-hint mistake of 19 Aug again. This function runs before we stand down
	--- for TomTom (see the call below), so the line reaches him. Once per target, like the line below.
	if ns.IS_FOREVER and ns.BuildTravelPlan then
		local okP, steps = pcall(ns.BuildTravelPlan, t.mapID, t.x, t.y, t.name)
		local first = okP and type(steps) == "table" and steps[1] or nil
		if first and first.cast and first.label then
			announcedUnreachableKey = key
			local about = steps.totalMin and (" " .. (ns:L("FTRAVEL_ABOUT_FMT")):format(
				math.max(1, math.floor(steps.totalMin + 0.5)))) or ""
			local msg = (ns:L("FTRAVEL_CHAT_FIRST_FMT")):format(t.name or "?", first.label .. about)
			if ns.PrintChat then
				ns:PrintChat(msg)
			else
				print(("|cffffcc00%s|r %s"):format((ns.L and ns:L("PRINT_PREFIX")) or "MH", msg))
			end
			return
		end
	end

	local pmap = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local pc, tc = MapContinent(pmap), MapContinent(t.mapID)
	if not (pmap and pc and tc and pc ~= tc) then
		return
	end
	-- Silvermoon City sits inside Eversong Woods and reports a different continent; that
	-- is a walk, not a flight. Same guard the label uses.
	if OneContainsTheOther(pmap, t.mapID) then
		return
	end

	-- Where to go FIRST: the travel plan's opening step, or the destination's flight point.
	local aim, aimIsSentence
	if ns.BuildTravelPlan then
		local okP, steps = pcall(ns.BuildTravelPlan, t.mapID, t.x, t.y, t.name)
		if okP and type(steps) == "table" then
			for _, s in ipairs(steps) do
				-- Forever teleport first (20 Nov 2026): say the cast once in chat, as a whole instruction.
				if s.cast and s.label then
					aim, aimIsSentence = s.label, true
					break
				end
				-- The first step is on (or around) this map: the arrow already points at it, and "not on this
				-- continent" would be false — a point inside the Labyrinth seen from Silvermoon (Rob, 17 Oct 2026).
				if s.kind ~= "arrive" and s.mapID and s.x
					and (s.mapID == pmap or OneContainsTheOther(s.mapID, pmap)) then
					announcedUnreachableKey = key -- settled for this target: do not rebuild the plan every tick
					return
				end
				if s.kind ~= "arrive" and s.label then
					aim = ns.TravelStepName and ns.TravelStepName(s, s.label) or (s.localized and ns:L(s.label) or s.label)
					aimIsSentence = s.source == "Travel.WayHome" -- travel phase 2: a whole instruction
					break
				end
			end
		end
	end
	if not aim and ns.GetNearestFlightPoint then
		local ok, fp = pcall(ns.GetNearestFlightPoint, t.mapID, t.x, t.y)
		if ok and type(fp) == "string" and fp:find("%w") then
			aim = fp
		end
	end

	announcedUnreachableKey = key
	local name = t.name or "?"
	local msg = aim
		and (ns:L(aimIsSentence and "ARROW_CHAT_TRAVEL_STEP" or "ARROW_CHAT_TRAVEL")):format(name, aim)
		or (ns:L("ARROW_CHAT_TRAVEL_NOAIM")):format(name)
	if ns.PrintChat then
		ns:PrintChat(msg)
	else
		print(("|cffffcc00%s|r %s"):format((ns.L and ns:L("PRINT_PREFIX")) or "MH", msg))
	end
end

-- Public: live resize from the Settings slider (or /mh arrowsize). Persists.
function ns.SetNativeArrowSize(px)
	px = tonumber(px)
	if not px then
		return ArrowSize()
	end
	if px < MIN_SIZE then
		px = MIN_SIZE
	elseif px > MAX_SIZE then
		px = MAX_SIZE
	end
	MidnightHelperDB = MidnightHelperDB or {}
	MidnightHelperDB.nativeArrowSize = px
	if arrowFrame then
		arrowFrame:SetSize(px, px)
	end
	return px
end

function ns.GetNativeArrowSize()
	return ArrowSize()
end

ns.NativeArrowSizeBounds = { min = MIN_SIZE, max = MAX_SIZE, default = DEFAULT_SIZE }

-- Distance unit for the arrow label: meters (true) or yards (false, default).
function ns.GetNativeArrowMeters()
	return (MidnightHelperDB and MidnightHelperDB.nativeArrowMeters) and true or false
end

function ns.SetNativeArrowMeters(on)
	MidnightHelperDB = MidnightHelperDB or {}
	MidnightHelperDB.nativeArrowMeters = on and true or false
	return MidnightHelperDB.nativeArrowMeters
end

-- Let players preview/place the arrow even when no route is active.
function ns.PreviewNativeArrow(seconds)
	local f = EnsureArrowFrame()
	f.tex:Show()
	f.tex:SetRotation(0)
	f.tex:SetVertexColor(1, 0.82, 0)
	if f.texOutline then
		f.texOutline:Show()
		f.texOutline:SetRotation(0)
	end
	if f.texGlow then
		f.texGlow:Show()
		f.texGlow:SetRotation(0)
	end
	f.label:SetText("Midnight Helper")
	f._preview = true
	f:Show()
	if C_Timer and C_Timer.After then
		C_Timer.After(tonumber(seconds) or 5, function()
			f._preview = false
			if not (RouteOwned() and ShouldDriveNative()) then
				f:Hide()
			end
		end)
	end
end

--------------------------------------------------------------------------------
-- Keepalive: drive the native user waypoint + show/hide the arrow.
--------------------------------------------------------------------------------

-- The last lead WE pinned the native waypoint to (nil = we don't own one).
local mhOwnedKey

--- Is the NPC this route goes to your target? true / false, or nil = the game does not tell, or the route names no NPC.
local function GoalTargeted(a)
	if not (a.goalNpc or a.goalName) then
		return nil
	end
	local guid = UnitGUID and UnitGUID("target")
	if issecretvalue and issecretvalue(guid) then
		return nil
	end
	if type(guid) ~= "string" then
		return false
	end
	-- Fields 2-5 loose, as in ForeverTrainer.lua: the obfuscated server/spawn id need not be digits.
	local npc = tonumber(guid:match("^Creature%-[^%-]+%-[^%-]+%-[^%-]+%-[^%-]+%-(%d+)"))
	if a.goalNpc then
		return npc == a.goalNpc
	end
	local name = npc and UnitName and UnitName("target")
	if issecretvalue and issecretvalue(name) then
		return nil
	end
	return name ~= nil and name == a.goalName
end

--- An NPC route (class or profession trainer, weapon master, vendor, writs, Winter Veil) is done once you have that NPC
--- as your target near its place: you found them (31 Dec 2026). Ends it the way talking to them does.
local function EndIfGoalTargeted()
	local a = activeLead
	if not (a and a.mapID and a.nearKey and a.nearYards and ns._mhRouteOwner == "waypoint" and GoalTargeted(a))
		or (ns.Travel and ns.Travel.OnLeg and ns.Travel.OnLeg()) then
		return false
	end
	local pwx, pwy = PlayerWorld()
	local twx, twy = MapToWorld(a.mapID, (a.x or 0) / 100, (a.y or 0) / 100)
	if not (pwx and twx) or (pwx - twx) ^ 2 + (pwy - twy) ^ 2 > a.nearYards ^ 2 then
		return false
	end
	ns._mhArrowGoalEnd = tostring(a.name) -- for /mh arrow
	ns._mhRouteOwner = nil
	return true
end

local function Tick()
	-- Route ended (owner cleared): tear everything down. This is the ONLY thing
	-- that stops the arrow — a transient ns.lastTarget = nil does not.
	if not RouteOwned() then
		activeLead = nil
		if not (arrowFrame and arrowFrame._preview) then
			HideArrow()
		end
		if mhOwnedKey then
			ClearOurWaypoint()
			mhOwnedKey = nil
		end
		--- 🔴 PINS SET BEHIND THIS MODULE'S BACK OUTLIVED THEIR ROUTE — 7 Sep 2026. Rob on the
		--- Coiled Isle: `route owner: none`, `onze pijl getekend: nee`, and still an arrow —
		--- `TomTom … zijn pijl zichtbaar: ja` and `Blizzard-waypoint gezet: ja`. The route had
		--- ended perfectly; its two pins had not heard about it.
		---
		--- 📌 `mhOwnedKey` above only knows about pins THIS module placed. The Silvermoon route
		--- sets both itself (`SetSMCWaypoint` in UI.lua, deliberately, because the two-step
		--- hand-over drives them), so the teardown never knew they existed.
		---
		--- ⚠️ THIS IS WHY IT BELONGS HERE AND NOT AT THE ARRIVAL CHECK, where it was first
		--- put: that check clears the pins only if the owner still reads "waypoint" at that
		--- instant. Today it read "none" -- something else had already ended the route -- and
		--- the guard meant for safety turned into the leak. An owner that is gone is the one
		--- signal every ending shares, whichever code path got there.
		if ns._mhSmcPinsSet then
			ns._mhSmcPinsSet = nil
			if ns.MH_TomTomClearAll then
				pcall(ns.MH_TomTomClearAll) -- flags itself, so the player-clear hook stays quiet
			end
			if C_Map and C_Map.ClearUserWaypoint then
				pcall(C_Map.ClearUserWaypoint)
			end
		end
		return
	end

	--- 🧭 THE FOREVER LEVELING GUIDE STARTED A ROUTE WHILE OURS RAN (Rob, 17 Nov 2026: "Doe inderdaad maar C met als
	--- standaard A"; Core.lua ns.ArrowYieldsToForeverGuide). By default we step aside: our route ends, our arrow goes,
	--- and the chat says who has the arrow now and how to change it. The pin is the guide's now, so forget that we
	--- owned one BEFORE letting go — the teardown above would otherwise clear the guide's pin on the next tick.
	if ns.ArrowYieldsToForeverGuide and ns.ArrowYieldsToForeverGuide() then
		mhOwnedKey = nil
		activeLead = nil
		ns.lastTarget = nil
		ns._mhRouteOwner = nil
		ns._mhArrowLastClear = "Forever Leveling Guide took the arrow (/mh arrow guide)"
		HideArrow()
		if ns.SayForeverGuideYield then
			ns.SayForeverGuideYield("ARROW_FGUIDE_TOOK")
		end
		return
	end

	-- Travel phase 3: the route's current step is something to USE (Hearthstone, toy, mage teleport) — there is no
	-- place to point at, and the cached lead below would be the previous step's.
	if ns.Travel and ns.Travel.CurrentIsAction and ns.Travel.CurrentIsAction() then
		activeLead = nil
		HideArrow()
		return
	end

	-- Refresh our cached lead whenever a route publishes one (initial / advance /
	-- skip). If ns.lastTarget was transiently nil'd, we keep the previous lead.
	local lt = ns.lastTarget
	if lt and lt.mapID then
		-- 5 Dec 2026 (code review A6): reuse the table instead of a new one every tick. Safe: nothing compares
		-- activeLead by identity (TargetKey / leadWorldKey compare strings; GetActiveLead hands out a copy).
		local a = activeLead or {}
		a.mapID, a.x, a.y, a.name, a.noTravelAdvice = lt.mapID, lt.x, lt.y, lt.name, lt.noTravelAdvice
		a.arriveYards, a.nearKey, a.nearYards = lt.arriveYards, lt.nearKey, lt.nearYards
		a.goalNpc, a.goalName = lt.trainerNpc or lt.vendorNpc or lt.weaponNpc, lt.trainerName
		activeLead = a
	end

	-- 🚌 Travel phase 4 (16 Oct 2026): rare and treasure routes no longer nil `ns.lastTarget` — the route runner points
	-- for them (Modules/Travel/TravelRoute.lua) and moves on itself (auto-advance past an empty spawn, the next nearest
	-- treasure), with TomTom or without. Pulling their nearest lead here instead would point past the runner's step on
	-- the way (a flight master, a portal) straight at the rare.

	if not (activeLead and activeLead.mapID) then
		HideArrow()
		return
	end

	--- 🔴 SAY IT BEFORE STANDING DOWN, because the label nobody sees is not an answer.
	---
	--- "(other continent — travel back) head for X" is a real instruction, and it lived
	--- only on our arrow's label. Rob runs TomTom, so we hide the arrow four lines below
	--- and that sentence has never reached him -- nor any of his testers, who mostly run
	--- TomTom too. It is why the containment fix of 24 aug looked inert for five days: the
	--- branch it repaired was not running.
	---
	--- CLAUDE.md has said since 19 aug not to hang information on the arrow's label, after
	--- exactly this happened to the rare arrival hints. This is the third time, so the
	--- sentence moves to chat, which no other addon can take away.
	AnnounceUnreachable(activeLead)

	if EndIfGoalTargeted() then
		return Tick() -- the owner is gone: the teardown at the top
	end

	if not ShouldDriveNative(activeLead) then
		HideArrow() -- TomTom's crazy arrow is doing the job; stand down.
		return
	end

	--- 🔴 INSIDE AN INSTANCE THE ARROW HAS NOTHING TRUE TO SAY. Rob, 27 aug: standing in
	--- a ritual site with "Daggerspine Point — Eversong Woods 248 m" still on screen.
	--- "Die pijl moet natuurlijk weg zijn als ik in de ritual ben aangekomen."
	---
	--- He is right, and the label three hundred lines up already admits it: from indoors
	--- it stops giving a direction and says "leave the instance first" instead. A pointer
	--- that cannot point is decoration.
	---
	--- ⚠️ HIDDEN, NOT RELEASED. `_mhRouteOwner` stays exactly where it was. Clearing a
	--- route on a zone change is the bug this file was rewritten to stop — arrows died
	--- halfway through a run and the convention in CLAUDE.md says a route lets go only
	--- when it is truly finished. Walking back out puts it straight back.
	if IsInInstance and select(1, IsInInstance()) then
		HideArrow()
		return
	end

	-- No TomTom driving. We now draw our arrow even alongside WaypointUI, because
	-- its pin and our arrow answer different questions (where is it, versus which
	-- way and how far). Switchable with `/mh arrow yield` for anyone who wants the
	-- pin alone.
	if IsWaypointUIPresent() and YieldToWaypointUI() then
		HideArrow()
	else
		local wasShown = arrowFrame and arrowFrame:IsShown()
		ShowArrow()
		-- 🔎 Say in travelRouteLog WHEN and WHY ours took over from TomTom (Rob, 16 Oct 2026: "weet even niet wanneer
		-- precies"). Only the moment it appears, with TomTom present.
		if not wasShown and ns.IsTomTomReady and ns.IsTomTomReady() and ns.Travel and ns.Travel.Log then
			local tt = _G.TomTom
			local okE, empty = false, nil
			if tt and tt.IsCrazyArrowEmpty then
				okE, empty = pcall(tt.IsCrazyArrowEmpty, tt)
			end
			local yd
			local pwx, pwy = PlayerWorld()
			local twx, twy = MapToWorld(activeLead.mapID, (activeLead.x or 0) / 100, (activeLead.y or 0) / 100)
			if pwx and twx then
				yd = math.sqrt((pwx - twx) ^ 2 + (pwy - twy) ^ 2)
			end
			-- ...and whether TomTom could measure our pin right now (Rob, Dalaran 16 Oct 2026: point set, arrow hidden 5 s —
			-- the wake-up watcher only acts when it can, so "no" here means ours is the right fallback).
			local measures = "?"
			local uid = ns._mhCrazyArrowUid
			if tt and tt.GetDistanceToWaypoint and type(uid) == "table" then
				local okD, d = pcall(tt.GetDistanceToWaypoint, tt, uid)
				measures = (okD and type(d) == "number") and ("yes, %.0f yd"):format(d) or "no"
			end
			-- TomTom measures with HereBeDragons' PLAYER world position and gives up when its instance differs from the pin's
			-- (GEMETEN in TomTom_Waypoints.lua GetVectorToWaypoint). Rob's zone-to-zone /run in Dalaran (125 → 115, 2377 yd)
			-- does not test that, so log both instances: unequal = TomTom cannot point from here, ours is the fallback.
			local pInst, wInst = "?", "?"
			local hbd = LibStub and LibStub("HereBeDragons-2.0", true)
			if hbd then
				local okP, _, _, pi = pcall(hbd.GetPlayerWorldPosition, hbd)
				local okW, _, _, wi = pcall(hbd.GetWorldCoordinatesFromZone, hbd, (activeLead.x or 0) / 100,
					(activeLead.y or 0) / 100, activeLead.mapID)
				pInst = okP and tostring(pi) or "err"
				wInst = okW and tostring(wi) or "err"
			end
			ns.Travel.Log("our arrow takes over from TomTom: its arrow hidden %.0f s, its point %s, TomTom measures %s"
				.. " (instance player %s / pin %s); lead %s, %s yd, owner %s, map %s",
				((GetTime and GetTime()) or 0) - ttArrowLastSeen, okE and (empty and "EMPTY" or "set") or "?", measures,
				pInst, wInst, tostring(activeLead.name), yd and ("%.0f"):format(yd) or "?", tostring(ns._mhRouteOwner),
				tostring(C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")))
		end
	end

	local key = TargetKey(activeLead)

	-- Parked ON the lead (within ~20 yd — e.g. an un-spawned rare you walked up to):
	-- don't re-assert every tick, or Blizzard's arrive-clear vs our re-set would churn.
	local atLead, arrived = false, false
	local pwx, pwy = PlayerWorld()
	local twx, twy = MapToWorld(activeLead.mapID, (activeLead.x or 0) / 100, (activeLead.y or 0) / 100)
	if pwx and twx then
		local dx, dy = pwx - twx, pwy - twy
		local near = (ns.Travel and ns.Travel.NEAR and ns.Travel.NEAR.arrived.yards) or 20 -- one table (TravelGeo)
		atLead = (dx * dx + dy * dy) <= (near * near)
		-- A route may ask to be released closer than `near`: the class trainer (Rob, 8 Nov 2026: at ~15 m "is mijn pijl
		-- al weg", among other NPCs). `atLead` (20 yd) still governs the re-pin below, so Blizzard's own arrive-clear
		-- in between does not make us re-set the waypoint every tick; only the release waits for arriveYards.
		local arriveAt = activeLead.arriveYards or near
		arrived = (dx * dx + dy * dy) <= (arriveAt * arriveAt)
	end

	-- Lost detour rare (parked on an empty spot, out of combat, no vignette near → back to the interrupted route): the
	-- rare route's own question since Travel phase 4 (Rares.lua SingleNextLead), for TomTom users too.

	-- A single-destination route (delve / generic waypoint) has no auto-advance, so
	-- release the arrow once we arrive (within ~20yd). rare/treasure/reset/achievement
	-- manage their own lifecycle.
	-- ...but not at a step ON THE WAY (Travel phase 3): reaching the portal is not arriving, and letting the owner go
	-- there would end the route runner's route one step early.
	local onLeg = ns.Travel and ns.Travel.OnLeg and ns.Travel.OnLeg()
	if (ns._mhRouteOwner == "delve" or ns._mhRouteOwner == "waypoint" or ns._mhRouteOwner == "rarespot") and arrived
		and not onLeg then
		ns._mhRouteOwner = nil
		activeLead = nil
		HideArrow()
		if mhOwnedKey then
			ClearOurWaypoint()
			mhOwnedKey = nil
		end
		return
	end

	local targetChanged = (key ~= mhOwnedKey)
	local waypointGone = not HasNativeWaypoint()

	-- Re-pin when the lead advanced (new target) or when the native waypoint got
	-- cleared (on arrival, OR by a zone handler) while a stop is still ahead of us.
	if targetChanged or (waypointGone and not atLead) then
		local ok, verdict
		if ns.SetBlizzardUserWaypoint then
			ok, verdict = ns.SetBlizzardUserWaypoint(activeLead.mapID, activeLead.x, activeLead.y)
		end
		-- Refused (31 Dec 2026): the pin on the map is not this one, so do not claim it. It may be the player's own, and
		-- the end of the route would wipe it. We try again next second; our own arrow keeps pointing meanwhile.
		if ok and verdict ~= "refused" then
			mhOwnedKey = key
			RememberOurWaypoint()
		end
	end
end

if C_Timer and C_Timer.NewTicker then
	C_Timer.NewTicker(1.0, Tick)
end

do
	local targets = CreateFrame("Frame")
	targets:RegisterEvent("PLAYER_TARGET_CHANGED")
	targets:SetScript("OnEvent", function()
		if EndIfGoalTargeted() then
			Tick()
		end
	end)
end

--------------------------------------------------------------------------------
-- `/mh arrow` — why is the arrow not guiding me?
--------------------------------------------------------------------------------

--- Carola's routes show their bottom line and then nothing happens: no arrow, and
--- the stops never move on. The same route works on Rob's machine and on Cisca's.
--- (Rob, 5 Aug.)
---
--- What is already ruled out, by him rather than by me: TomTom is switched OFF on
--- her machine, so the TomTom stand-down is not it. She does get an arrow from
--- Zygor, which this module knows nothing about and never yields to.
---
--- What remains cannot be seen from here, and this module makes it invisible by
--- design — it hides itself for WaypointUI, and it draws nothing when no route
--- ever handed it a lead. From the player's side those are the same thing: broken.
---
--- The distinction to read off the report, rather than reason about:
---   • no lead at all       -> the route never published one; the fault is upstream
---   • WaypointUI present   -> our arrow hides on purpose, stops still advance
---   • TomTom arrow shown   -> we stand down fully, and advancing stops too
--- Rob reports BOTH symptoms, and TomTom is off, so the first line is the one to
--- look at first.
function ns.PrintArrowStatus()
	local p = ("|cffffcc00%s|r"):format((ns.L and ns:L("PRINT_PREFIX")) or "Midnight Helper:")
	local function yn(v)
		if v == nil then
			return "|cff9d9d9d?|r"
		end
		return v and "|cff40c040ja|r" or "|cffff8080nee|r"
	end

	print(("%s Route-pijl status:"):format(p))
	print(("  route owner: %s"):format(tostring(ns._mhRouteOwner or "none")))
	--- 📡 TomTom 4.4.0's callbacks (4 Nov 2026, Core.lua): listening, the last thing TomTom said and what MH made of it,
	--- and whether "set closest" is held back. Silence here means "no TomTom event yet", not "nothing works".
	if ns.TomTomCallbackStatus then
		local ok, st = pcall(ns.TomTomCallbackStatus)
		if ok and type(st) == "table" and st.hasTomTom then
			print(("  TomTom-meldingen: %s%s"):format(yn(st.listening),
				st.canListen and "" or " (deze TomTom heeft ze niet: oude manier, hook + pollen)"))
			if st.lastKind then
				print(("     laatste: %s, %.0f s geleden — %s"):format(tostring(st.lastKind),
					tonumber(st.lastAgo) or 0, tostring(st.lastWhy or "?")))
			else
				print("     laatste: nog geen melding van TomTom sinds de reload")
			end
			if st.canSuppress then
				print(("  TomTom 'set closest' tegengehouden: %s%s"):format(yn(st.suppressing),
					st.suppressErr and (" |cffff8080fout: " .. st.suppressErr .. "|r") or ""))
			end
		end
	end
	if activeLead and activeLead.mapID then
		print(("  doel: %s  (map %s  %.1f, %.1f)"):format(
			tostring(activeLead.name or "?"), tostring(activeLead.mapID),
			tonumber(activeLead.x) or 0, tonumber(activeLead.y) or 0))
		if activeLead.nearKey then
			local loose = LooseYards(activeLead)
			print(("  NPC-route: %s · target is deze NPC: %s"):format(
				loose > 0 and ("plek afgerond, binnen %.0f yd geen richting"):format(math.min(loose, activeLead.nearYards or 0))
					or "plek precies, pijl wijst tot je er bent", yn(GoalTargeted(activeLead))))
		end
		--- 🔎 WHO SET IT — 5 Sep 2026. An arrow appeared on the Coiled Isle aimed at a
		--- coordinate that exists only inside a Codex sentence, and Rob had not clicked the
		--- Codex. Seven places assign `ns.lastTarget` and their results look identical from
		--- here, so "where did this route come from" could not be answered by reading the
		--- source. Each of the seven now stamps a `via`; an empty one is itself a finding.
		local lt = ns.lastTarget
		local via = (lt and lt.mapID == activeLead.mapID and lt.via) or nil
		print(("  gezet door: %s"):format(
			via or "|cffff8844onbekend — geen enkele route heeft zich gemeld|r"))

		--- 🔎 WHERE THIS ROUTE COMES OUT — 7 Sep 2026. A portal route ends by walking AWAY
		--- from its own coordinate, so `arrivesOn` is the only thing that can end it. It was
		--- measured working while the target was the DOOR, and Rob then found the arrow still
		--- pointing back at Silvermoon once the hand-over made the PORTAL the target. Whether
		--- the value survives that hand-over, and whether it matches the map he lands on, are
		--- two different failures that from outside look like one.
		do
			local here = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
			local far = lt and lt.arrivesOn
			if far then
				local match = tonumber(far) == tonumber(here)
				print(("  portaal-einde (arrivesOn): %s · jij nu: %s → %s"):format(
					tostring(far), tostring(here or "?"),
					match and "|cff80ff80komt overeen, route hoort hier te stoppen|r"
						or "|cffff8080komt NIET overeen, dus hij stopt hier niet|r"))
			elseif lt then
				print("  portaal-einde (arrivesOn): |cffff8080GEEN|r — deze route kan alleen"
					.. " eindigen door naar het doel toe te lopen, niet door er doorheen te gaan")
			end
		end
	else
		print("  target: |cffff8080NONE — no route has published one|r")
	end

	--- 🔎 THE DOOR-WATCHER, 7 Sep 2026. A two-step route points at a doorway first and hands
	--- over to the thing behind it on arrival. When that hand-over does not happen the arrow
	--- keeps pointing at the door you just walked through -- which is what Rob saw, and which
	--- from outside is identical whether the ticker died, never got close enough, or could not
	--- measure the distance at all. Printing the last reading separates all three.
	if ns.SmcTwoStepStatus then
		local ok, st = pcall(ns.SmcTwoStepStatus)
		if ok and type(st) == "table" then
			print(("  twee-staps deurwachter: |cff80ff80actief|r · deur %.2f/%.2f op map %s"):format(
				tonumber(st.doorX) or 0, tonumber(st.doorY) or 0, tostring(st.mapID)))
			if st.yards then
				-- The unit comes from whichever method answered; saying "yard" on a
				-- percentage would be a number that lies about what it is.
				local unit = (st.how == "percent") and "% van de kaart" or "yard"
				print(("     afstand nu: %.1f %s (overdracht bij <= %.1f) · gemeten via: %s"):format(
					st.yards, unit, tonumber(st.limit) or 0, tostring(st.how)))
			else
				print("     afstand nu: |cffff8080ONMEETBAAR|r — een afstand die niet te lezen is"
					.. " kan nooit onder de drempel komen, dus dit IS de reden dat hij niet overdraagt")
			end
			print(("     verstreken: %d s van %d · daarna naar: %s (%.2f/%.2f)"):format(
				tonumber(st.elapsed) or 0, tonumber(st.giveUp) or 0,
				tostring(st.destLabel or "?"), tonumber(st.destX) or 0, tonumber(st.destY) or 0))
		else
			--- ⚠️ "Not running" is a real answer too, and it has two meanings: no two-step
			--- route was ever started, or it handed over / gave up already. The target line
			--- above says which -- the door means it never handed over.
			print("  twee-staps deurwachter: niet actief (nooit gestart, of al klaar/opgegeven)")
		end
	end

	--- 🔎 THE CONTINENT VERDICT AND WHY. Added 24 aug because a fix went in blind and did
	--- nothing: Rob reported "other continent" for a target one zone away, the parent-map
	--- test was meant to catch it, and after a reload the message was unchanged. Which of
	--- the three inputs is wrong -- the target's map, the continent lookup, or the client's
	--- parent chain -- cannot be told apart from outside, so print all three.
	do
		local pmap = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
		local tmap = activeLead and activeLead.mapID
		local function chain(m)
			local out, hops = { tostring(m or "?") }, 0
			while m and hops < 12 do
				m = ParentMap(m)
				hops = hops + 1
				if m then
					out[#out + 1] = tostring(m)
				end
			end
			return table.concat(out, " -> ")
		end
		print(("  jij: map %s (continent %s)   keten: %s"):format(
			tostring(pmap or "?"), tostring(MapContinent(pmap) or "?"), chain(pmap)))
		print(("  doel: map %s (continent %s)   keten: %s"):format(
			tostring(tmap or "?"), tostring(MapContinent(tmap) or "?"), chain(tmap)))
		print(("  one contains the other: %s"):format(yn(OneContainsTheOther(pmap, tmap))))

		--- 🔴 THE VALUE THAT ACTUALLY DRIVES THE TRAVEL POPUP, and it was invisible until
		--- 4 Sep. Rob stood inside the cave in Harandar and got "other continent — travel
		--- back" plus a portal offer for a zone on his own continent; flying out of the
		--- cave fixed it. The cause was `GetRegionGroupID` returning 0 for the cave's own
		--- uiMapID, and 0 is the one value the caller treats as "different region". The
		--- chain above already showed the parent, but nothing printed the verdict drawn
		--- from it, so the two could not be compared. Both are printed now — a region of
		--- 0 on a map whose chain reaches a known zone is the signature of that bug.
		--- ⚠️ PRINT THE EFFECTIVE VALUE, NOT THE BARE ONE. The first version of this block
		--- called `GetRegionGroupID` directly and printed "jij 1" for a player standing in
		--- Harandar — because map 2576 is ONE canvas carrying Silvermoon, Voidstorm and
		--- Harandar side by side, and the bare call returns the Silvermoon default. The
		--- routing code has always resolved that by x-slice; only this diagnostic did not,
		--- so it accused the routing of a fault that was its own. A diagnostic that does
		--- not ask the question the way the code asks it is worse than none.
		if ns.GetEffectiveRegionGroupID and ns.GetPlayerHubContext then
			local okH, hub, px = pcall(ns.GetPlayerHubContext, pmap)
			local okP, pg = pcall(ns.GetEffectiveRegionGroupID, pmap, okH and hub or nil)
			local tx = activeLead and activeLead.x
			local okT, tg = pcall(ns.GetTargetRegionGroupID, tmap, tx)
			print(("  regiogroep: jij %s · doel %s   (0 = onbekend, en dat TRIGGERT de reispopup)")
				:format(okP and tostring(pg) or "?", okT and tostring(tg) or "?"))
			print(("  hub-slice op canvas 2576: jij %s (x %s) · doel %s"):format(
				(okH and hub) or "n.v.t.",
				okH and px and ("%.1f"):format(px) or "?",
				(tonumber(tmap) == 2576 and tx and ns.ResolveHubOnMap2576(tx)) or "n.v.t."))
			if ns.GetBaseZoneName then
				-- The player's own x, so this line cannot contradict the hub-slice line
				-- printed directly above it. That contradiction is what Rob's Den reading
				-- caught, and a diagnostic that disagrees with itself is worse than none.
				local okB, bn = pcall(ns.GetBaseZoneName, pmap, okH and px or nil)
				print(("  basiszone volgens ons: %s"):format(
					(okB and bn ~= "" and bn) or "|cffff8844onbekend|r"))
			end
		end
	end

	local tomtom = ns.IsTomTomReady and ns.IsTomTomReady() or false
	print(("  TomTom actief: %s   zijn pijl zichtbaar: %s"):format(
		yn(tomtom), yn(tomtom and TomTomArrowShowing() or false)))
	print(("  WaypointUI aanwezig: %s"):format(yn(IsWaypointUIPresent())))

	-- Zygor is reported only because Carola sees ITS arrow and may reasonably think
	-- it is ours. We do not yield to it and never have.
	local zygor = false
	if C_AddOns and C_AddOns.IsAddOnLoaded then
		-- 21 Nov 2026: in WoW Forever the addon is "ZygorGuidesViewerForever" (GEMETEN: its .toc in the Forever AddOns
		-- folder); check both names.
		for _, name in ipairs({ "ZygorGuidesViewer", "ZygorGuidesViewerForever" }) do
			local ok, loaded = pcall(C_AddOns.IsAddOnLoaded, name)
			if ok and loaded then
				zygor = true
			end
		end
	end
	print(("  Zygor geladen: %s |cff9d9d9d(wij wijken hier NIET voor)|r"):format(yn(zygor)))

	--- 🧭 Forever Leveling Guide (Rob, 17 Nov 2026: a switch, default = we step aside). Say whether it is there, whether
	--- its travel route runs, and what we do about it — stepping aside must never look like being broken.
	local w = rawget(_G, "WowF")
	if type(w) == "table" then
		local guideRoute = ns.ForeverGuideRouteActive and ns.ForeverGuideRouteActive() or false
		local yieldOn = not (ns.db and ns.db.arrowYieldForeverGuide == false)
		local anyRoute
		if type(w.hayRutaActiva) == "function" then
			local okA, a = pcall(w.hayRutaActiva)
			anyRoute = okA and a == true
		end
		print(("  Forever Leveling Guide: reisroute actief %s (iets anders van de gids actief: %s)"):format(
			yn(guideRoute), yn(anyRoute)))
		print(("  wijken voor de Forever Leveling Guide: %s |cff9d9d9d(/mh arrow guide)|r"):format(yn(yieldOn)))
		if guideRoute and yieldOn then
			print("  |cffffcc00De gids stuurt nu: wij zetten geen speld en tekenen geen pijl. Dat is expres.|r")
		end
	else
		print("  Forever Leveling Guide: niet geladen")
	end

	local drive = ShouldDriveNative()
	print(("  wij sturen: %s   onze pijl getekend: %s"):format(
		yn(drive), yn(drive and not (IsWaypointUIPresent() and YieldToWaypointUI()))))
	print(("  wijken voor WaypointUI: %s |cff9d9d9d(/mh arrow yield)|r"):format(yn(YieldToWaypointUI())))
	print(("  Blizzard-waypoint gezet: %s"):format(yn(HasNativeWaypoint())))
	--- 📍 Did the client take our last pin, and does it follow it? (31 Dec 2026, Core.lua ns.PlaceBlizzardPin.) "?" means
	--- the client gave nothing readable, which is not a refusal.
	do
		local now = GetTime and GetTime() or 0
		local st = ns._mhPinState
		if st then
			print(("  laatste speld van MH: map %s (%.1f, %.1f), %.0f s geleden · geplaatst: %s%s · gevolgd: %s%s"):format(
				tostring(st.map), (st.x or 0) * 100, (st.y or 0) * 100, now - (st.at or now), yn(st.set),
				st.why and (" (" .. tostring(st.why) .. ")") or "", yn(st.tracked),
				st.trackRefused and " |cffff8080(geweigerd)|r" or ""))
		else
			print("  laatste speld van MH: nog geen gezet sinds de reload")
		end
		local q = ns._mhQuestTrackState
		if q then
			print(("  laatste quest die MH liet volgen: %s, %.0f s geleden · gevolgd: %s%s"):format(tostring(q.quest),
				now - (q.at or now), yn(q.tracked), q.trackRefused and " |cffff8080(geweigerd)|r" or ""))
		end
		local inInst, itype
		if IsInInstance then
			inInst, itype = IsInInstance()
		end
		print(("  in een instance: %s (%s)"):format(yn(inInst and true or false), tostring(itype or "?")))
		local rows = ns.db and ns.db.pinRefusals
		if type(rows) == "table" and next(rows) then
			for refusedKey, row in pairs(rows) do
				print(("  geweigerd door het spel: %s, %dx, laatst %s"):format(tostring(refusedKey),
					tonumber(row.n) or 0, tostring(row.last or "?")))
			end
		else
			print("  geweigerd door het spel: nog nooit gezien")
		end
	end
	print(("  einde vorige route, de speld: %s"):format(ns._mhArrowLastClear or "-"))
	print(("  laatste route die klaar was omdat je de NPC als target had: %s"):format(ns._mhArrowGoalEnd or "-"))
	print(("  arrow frame exists: %s   shown: %s"):format(
		yn(arrowFrame ~= nil), yn(arrowFrame ~= nil and arrowFrame:IsShown() or false)))

	-- Say the consequence out loud. Nobody should have to know that "wij sturen:
	-- nee" also silently switches off moving to the next stop.
	if not (activeLead and activeLead.mapID) then
		print("  |cffff8080There is no target. Start a route and run this again —|r")
		print("  |cffff8080if it still says NONE, the fault is not in the arrow.|r")
	elseif not drive then
		print("  |cffff8080We stand down for TomTom: no arrow AND no advancing.|r")
	elseif IsWaypointUIPresent() and YieldToWaypointUI() then
		print("  |cff9d9d9dYou set WaypointUI to drive, so our arrow stays away.|r")
		print("  |cff9d9d9dTerugzetten: |cffffffff/mh arrow yield|r")
	end
end

--- `/mh arrow guide` — step aside for the Forever Leveling Guide's route (default), or steer anyway.
function ns.ToggleArrowForeverGuide()
	ns.db = ns.db or {}
	if ns.db.arrowYieldForeverGuide == false then
		ns.db.arrowYieldForeverGuide = nil -- back to the default: step aside
	else
		ns.db.arrowYieldForeverGuide = false
	end
	local p = ("|cffffcc00%s|r"):format((ns.L and ns:L("PRINT_PREFIX")) or "Midnight Helper:")
	print(("%s %s"):format(p, ns:L(ns.db.arrowYieldForeverGuide == false and "ARROW_FGUIDE_OFF" or "ARROW_FGUIDE_ON")))
end

--- `/mh arrow yield` — give the arrow back to WaypointUI, or take it back.
function ns.ToggleArrowYield()
	ns.db = ns.db or {}
	ns.db.arrowYieldWaypointUI = not ns.db.arrowYieldWaypointUI
	local p = ("|cffffcc00%s|r"):format((ns.L and ns:L("PRINT_PREFIX")) or "Midnight Helper:")
	if ns.db.arrowYieldWaypointUI then
		print(("%s route-pijl: WaypointUI stuurt, onze pijl blijft weg."):format(p))
	else
		print(("%s route-pijl: wij tekenen onze eigen pijl, ook naast WaypointUI."):format(p))
	end
end
