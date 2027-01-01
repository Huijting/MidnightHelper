local _, ns = ...

--------------------------------------------------------------------------------
-- The flight in the air and the learning of flight times, for BOTH games (6 Dec 2026, punt V).
-- Rob, letterlijk: "Kunnen we dit ook in de Midnight Helper zelf voor Midnight bouwen, of zit dat er nu al in?" en "Ja."
-- Moved here unchanged from ForeverTravel.lua (built the same day, Rob via Sparring 06-12: "1, 2 ,3 ja , 4 nee"), so
-- the countdown (ForeverFlightTimer.lua) works in Midnight too without a copy. Each game gives its own door with
-- ns.FlightTripSetup(cfg):
--   Forever:  ForeverTravel.lua  (its own node table; estimates from the distance; landing checked at the master)
--   Midnight: FlightTripsMidnight.lua (node ids from the flight map itself; NO estimate, Midnight's speed is not
--             measured, so a first flight counts up)
-- cfg = {
--   keys      = { times =, counts =, now = }  -- ns.db keys
--   slotTime  = function(slot) -> secs|nil, learned, from, to   (the trip to flight map slot `slot` from here)
--   nodeName  = function(id) -> name
--   whereNow  = function() -> node id you stand at, or nil       (when slotTime failed)
--   landedAt  = function() -> node id you landed at, or nil      (only with checkLanding)
--   checkLanding = true: count a landing only at the point you chose (Forever). false: MH cannot tell where you
--             landed (Midnight); an early landing you asked for and the "< 70%" rule keep wrong times out.
--   onLanded  = function(id)            -- after every landing (Forever: learn the flight point)
--   onTimed   = function(key, secs)     -- after a counted flight (Forever: its /mh travel line)
--   testDest  = function() -> node id   -- the destination of the /mh flighttimer test
-- }
-- Rules (unchanged): a loading screen during the flight does not count, nor a landing far under the known time
-- (< 70%); a weighted average over up to 5 flights; a /reload in the air keeps the clock (start stored per character
-- in server time). MH never calls TakeTaxiNode: it only listens (hooksecurefunc).
--------------------------------------------------------------------------------

local cfg
local trip -- { from, to, t0 (GetTime), start (GetServerTime), est, learned, loading, early, test }
local flying = false
local learnWhy = "no landing yet this session"
local FLIGHT_AVG_MAX = 5 -- the average weighs at most the last 5 flights, so a changed route still shows through

local function DB()
	return type(ns.db) == "table" and ns.db or nil
end

local function CharKey()
	return tostring(UnitName and UnitName("player")) .. "-" .. tostring(GetRealmName and GetRealmName())
end

--- Your own learned flight time from node `from` to node `to` (seconds), or nil.
function ns.FlightTripSeconds(from, to)
	local db = DB()
	local t = cfg and from and to and db and db[cfg.keys.times]
	return t and t[from .. ">" .. to] or nil
end

--- How many trips have a learned time (for /mh flighttimer).
function ns.FlightTripTimesCount()
	local db, n = DB(), 0
	for _ in pairs(cfg and db and db[cfg.keys.times] or {}) do
		n = n + 1
	end
	return n
end

local function SaveTrip()
	local db = DB()
	if not (db and cfg) then
		return
	end
	local key = cfg.keys.now
	if not trip or trip.test then
		if db[key] then
			db[key][CharKey()] = nil
			if not next(db[key]) then
				db[key] = nil
			end
		end
		return
	end
	db[key] = db[key] or {}
	db[key][CharKey()] = { from = trip.from, to = trip.to, start = trip.start, est = trip.est, learned = trip.learned,
		loading = trip.loading, early = trip.early }
end

local function TimerChanged()
	if ns.ForeverFlightTimerUpdate then
		ns.ForeverFlightTimerUpdate()
	end
end

--- The trip in the air for the countdown, or nil. elapsed = seconds since the click on the flight map.
function ns.FlightTripCurrent()
	if not trip then
		return nil
	end
	return trip, (GetTime and GetTime() or 0) - trip.t0
end

--- The trip to flight map slot `slot`: seconds, learned, from, to (the game's own door).
function ns.FlightTripSlotTime(slot)
	if not (cfg and cfg.slotTime) then
		return nil
	end
	return cfg.slotTime(slot)
end

--- The name of a node for the countdown.
function ns.FlightTripNodeName(id)
	if cfg and cfg.nodeName then
		return cfg.nodeName(id)
	end
	return "?"
end

--- /mh flighttimer test|stop: a pretend trip through the same countdown (no flight, nothing learned).
function ns.FlightTripTest(secs)
	if trip and not trip.test then
		return false
	end
	if secs then
		trip = { test = true, t0 = GetTime and GetTime() or 0, est = secs, learned = false,
			to = cfg and cfg.testDest and cfg.testDest() or nil }
	else
		trip = nil
	end
	TimerChanged()
	return true
end

--- For /mh flighttimer: what the last landing did with its time.
function ns.FlightTripLearnLine()
	return learnWhy
end

local function Landed(landedAt)
	local id = cfg.landedAt and cfg.landedAt() or nil
	if cfg.onLanded then
		cfg.onLanded(id)
	end
	-- The time of this trip, from the click on the flight map to the landing (seconds).
	local t = trip
	if t and t.test then
		return
	end
	trip = nil
	SaveTrip()
	TimerChanged()
	if not t then
		learnWhy = "landed, but MH did not see the click on the flight map"
		return
	end
	local db = DB()
	local secs = landedAt - t.t0
	local k = tostring(t.from or "?") .. ">" .. tostring(t.to or "?")
	local old = ns.FlightTripSeconds(t.from, t.to)
	if cfg.checkLanding and not (id and t.to == id and t.from) or not db then
		learnWhy = ("landed (%s), not at the point you chose or a point MH does not know: not counted"):format(k)
	elseif not (t.from and t.to) then
		learnWhy = ("landed (%s), but MH did not know where from or where to: not counted"):format(k)
	elseif t.early then
		learnWhy = ("flight %s: you asked to land early: not counted"):format(k)
	elseif t.loading then
		learnWhy = ("flight %s had a loading screen on the way: not counted"):format(k)
	elseif not (secs > 10 and secs < 3600) then
		learnWhy = ("flight %s took %d s, an odd length: not counted"):format(k, math.floor(secs + 0.5))
	elseif old and secs < old * 0.7 then
		learnWhy = ("flight %s took %d s, far under the known %d s: not counted"):format(k, math.floor(secs + 0.5), old)
	else
		local tk, ck = cfg.keys.times, cfg.keys.counts
		db[tk] = db[tk] or {}
		db[ck] = db[ck] or {}
		local n = old and math.min(db[ck][k] or 1, FLIGHT_AVG_MAX - 1) or 0
		local new = old and (old * n + secs) / (n + 1) or secs
		db[tk][k] = math.floor(new + 0.5)
		db[ck][k] = n + 1
		learnWhy = ("flight %s timed: %d s (now %d s, over %d flight(s))"):format(k, math.floor(secs + 0.5), db[tk][k], n + 1)
		if cfg.onTimed then
			cfg.onTimed(k, secs)
		end
	end
end

--- Each game calls this once, at load. A second call is ignored (one door per game).
function ns.FlightTripSetup(c)
	if cfg or type(c) ~= "table" then
		return
	end
	cfg = c
	local tf = CreateFrame("Frame")
	for _, e in ipairs({ "PLAYER_CONTROL_LOST", "PLAYER_CONTROL_GAINED", "PLAYER_ENTERING_WORLD" }) do
		pcall(tf.RegisterEvent, tf, e)
	end
	tf:SetScript("OnEvent", function(_, event, a, b)
		if event == "PLAYER_ENTERING_WORLD" then
			if b then
				-- A /reload: put the trip back when you are still in the air (the clock runs on from the stored start).
				C_Timer.After(1, function()
					local db = DB()
					local saved = db and db[cfg.keys.now] and db[cfg.keys.now][CharKey()]
					if type(saved) == "table" and saved.start and GetServerTime and UnitOnTaxi and UnitOnTaxi("player") then
						trip = { from = saved.from, to = saved.to, start = saved.start, est = saved.est, learned = saved.learned,
							loading = saved.loading, early = saved.early,
							t0 = (GetTime and GetTime() or 0) - (GetServerTime() - saved.start) }
						flying = true
						learnWhy = "trip put back after /reload"
					else
						trip = nil
					end
					SaveTrip()
					TimerChanged()
				end)
			elseif a then
				trip = nil -- a fresh login: an old trip says nothing any more
				SaveTrip()
			elseif trip and not trip.test then
				trip.loading = true -- a loading screen during the flight: this time does not count
				SaveTrip()
			end
		elseif event == "PLAYER_CONTROL_LOST" then
			C_Timer.After(1, function()
				flying = UnitOnTaxi and UnitOnTaxi("player") or false
				-- 1 Jan 2027 (Rob: the countdown came only after a /reload): the panel repaints itself only while it is shown,
				-- so if something hid it at the take-off, this brings it back. The panel decides itself whether it may show.
				if flying and trip and not trip.test then
					TimerChanged()
				end
			end)
		elseif event == "PLAYER_CONTROL_GAINED" and flying then
			flying = false
			local landedAt = GetTime and GetTime() or 0
			C_Timer.After(1, function()
				Landed(landedAt)
			end)
		end
	end)
	-- Which trip you chose on the flight map. Only listened to (hooksecurefunc); MH never calls TakeTaxiNode.
	if hooksecurefunc and TakeTaxiNode then
		pcall(hooksecurefunc, "TakeTaxiNode", function(slot)
			local okT, est, learned, from, to = pcall(cfg.slotTime, slot)
			if not okT then
				est, learned, from, to = nil, nil, cfg.whereNow and cfg.whereNow() or nil, nil
			end
			local mine = { from = from, to = to, t0 = GetTime and GetTime() or 0,
				start = GetServerTime and GetServerTime() or nil, est = est, learned = learned }
			trip = mine
			SaveTrip()
			TimerChanged()
			-- No flight after all (no money, closed): the trip goes away again.
			C_Timer.After(6, function()
				if trip == mine and not (UnitOnTaxi and UnitOnTaxi("player")) then
					trip = nil
					SaveTrip()
					TimerChanged()
				end
			end)
		end)
	end
	-- "Request early landing": that flight's time says nothing about the route. Only listened to.
	if hooksecurefunc and TaxiRequestEarlyLanding then
		pcall(hooksecurefunc, "TaxiRequestEarlyLanding", function()
			if trip and not trip.test then
				trip.early = true
				SaveTrip()
			end
		end)
	end
end
