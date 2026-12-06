local _, ns = ...

--------------------------------------------------------------------------------
-- Midnight's door into the shared flight core (FlightTrips.lua), 6 Dec 2026, punt V.
-- Rob, letterlijk: "Kunnen we dit ook in de Midnight Helper zelf voor Midnight bouwen, of zit dat er nu al in?" en "Ja."
-- Where you fly from and to comes from the flight map itself, not from a table:
--   * the flight map's pins (FlightMapFrame's data provider, slotIndexToPin[slot].taxiNodeData): nodeID + state.
--     GEMETEN in Rob's SavedVariables (taxiSeen, written by FlightMapHint.lua from the same pins): every entry has a
--     nodeID, and state 0 = the point you stand at (e.g. "Shadebasin Watch, Zul'Aman" = 3129, state 0).
--   * else C_TaxiMap.GetAllTaxiNodes(GetTaxiMapID()) with its slotIndex field (that field is NOT measured; a candidate).
--   * else what MH saw when the map opened.
-- NO estimate: Midnight's flight speed is not measured, so the first flight of a route counts up and the flight map
-- tooltip shows nothing until you have flown it once. MH cannot tell where you landed, so the shared core counts a
-- flight unless you asked to land early, a loading screen came, or it was far under the known time.
--------------------------------------------------------------------------------

if ns.IS_FOREVER then
	return
end

local names = {} -- nodeID -> the client's own name, as the flight map gave it
local snap = { from = nil, slots = {} } -- what the flight map showed when it opened (slot -> nodeID)
local lastDoor = "no flight map opened yet"

local function Readable(v)
	return v ~= nil and not (issecretvalue and issecretvalue(v))
end

local function Pins()
	local fm = _G.FlightMapFrame
	if not (fm and type(fm.dataProviders) == "table") then
		return nil
	end
	for provider in pairs(fm.dataProviders) do
		if type(provider) == "table" and type(provider.slotIndexToPin) == "table" then
			return provider.slotIndexToPin
		end
	end
	return nil
end

local function Remember(id, name)
	if Readable(id) and type(name) == "string" and Readable(name) and name ~= "" then
		names[id] = name
	end
end

--- from (state 0) and slot -> nodeID, from the pins or the node list. Returns from, slots, door.
local function ReadMap()
	local from, slots = nil, {}
	local pins = Pins()
	if pins then
		for slot, pin in pairs(pins) do
			local d = type(pin) == "table" and pin.taxiNodeData
			if type(d) == "table" and Readable(d.nodeID) and type(d.nodeID) == "number" then
				Remember(d.nodeID, d.name)
				slots[slot] = d.nodeID
				if Readable(d.state) and d.state == 0 then
					from = d.nodeID
				end
			end
		end
		if next(slots) then
			return from, slots, "flight map pins"
		end
	end
	if C_TaxiMap and C_TaxiMap.GetAllTaxiNodes and GetTaxiMapID then
		local okM, map = pcall(GetTaxiMapID)
		if okM and map then
			local ok, list = pcall(C_TaxiMap.GetAllTaxiNodes, map)
			if ok and type(list) == "table" then
				for _, n in ipairs(list) do
					if type(n) == "table" and Readable(n.nodeID) and type(n.nodeID) == "number" then
						Remember(n.nodeID, n.name)
						if Readable(n.slotIndex) and type(n.slotIndex) == "number" then
							slots[n.slotIndex] = n.nodeID
						end
						if Readable(n.state) and n.state == 0 then
							from = n.nodeID
						end
					end
				end
				if next(slots) then
					return from, slots, "GetAllTaxiNodes"
				end
			end
		end
	end
	return from, slots, nil
end

--- The trip to flight map slot `slot`: seconds (learned only), true, from, to.
local function SlotTime(slot)
	if not Readable(slot) then
		return nil
	end
	local from, slots, door = ReadMap()
	if not door then
		from, slots, door = snap.from, snap.slots, "what MH saw when the map opened"
	end
	from = from or snap.from
	local to = slots[slot]
	lastDoor = ("%s: from %s, slot %s -> %s"):format(door, tostring(from), tostring(slot), tostring(to))
	if not (from and to) or from == to then
		return nil, nil, from, to
	end
	local own = ns.FlightTripSeconds(from, to)
	if own then
		return own, true, from, to
	end
	return nil, nil, from, to
end

--- A node's name: the flight map's own name (before the ", zone" part), else what FlightMapHint wrote down.
local function NodeName(id)
	local n = names[id]
	if not n and type(ns.db) == "table" and type(ns.db.taxiSeen) == "table" then
		for _, zone in pairs(ns.db.taxiSeen) do
			if type(zone) == "table" then
				for name, e in pairs(zone) do
					if type(e) == "table" and e.nodeID == id then
						n = name
						break
					end
				end
			end
			if n then
				break
			end
		end
	end
	if type(n) ~= "string" then
		return "?"
	end
	return n:match("^(.-),") or n
end

--- For /mh flighttimer: which door told MH where the last trip went.
function ns.FlightTripDoorLine()
	return lastDoor
end

ns.FlightTripSetup({
	keys = { times = "flightTimes", counts = "flightCounts", now = "flightNow" },
	slotTime = SlotTime,
	nodeName = NodeName,
	whereNow = function()
		return snap.from
	end,
	checkLanding = false,
	testDest = function()
		return snap.from
	end,
})

local ev = CreateFrame("Frame")
pcall(ev.RegisterEvent, ev, "TAXIMAP_OPENED")
ev:SetScript("OnEvent", function()
	-- Pins exist once the canvas has laid itself out (as FlightMapHint.lua found).
	C_Timer.After(0.3, function()
		local from, slots, door = ReadMap()
		if door then
			snap.from, snap.slots = from, slots
			local n = 0
			for _ in pairs(slots) do
				n = n + 1
			end
			lastDoor = ("map opened (%s): %d points, you stand at %s"):format(door, n, tostring(from))
		else
			lastDoor = "map opened, but neither the pins nor GetAllTaxiNodes gave a point"
		end
	end)
end)
