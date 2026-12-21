local _, ns = ...

--[[
	ForeverLayer.lua — WoW Forever: MEASURE what the game says about layers, before MH tells players anything.
	Rob, 23 Nov 2026 via Sparring 23-11, verbatim: "Ja, 1, 2 en 3, maar juist ook 3. Wat me nu vaak overkomt, dat ik veel
	te druk gebied zit met veel spelers. En die layer swap moet daar de oplossing voor komen." Then, on options A-D of
	docs/forever/LAYER_SWAP_ONDERZOEK_2026-11-23.md: "Ik ga uiteraard weer voor jullie advies." = A + D.

	The layer NUMBER cannot be read in Forever any more (Blizzard scrambles the GUID fields; GEMETEN in Rob's own RFC run
	of 23 Nov 2026). What the game still says, and what this file records without showing anything (step 1 of A):
	  SHARD_TRANSFER / _IMMINENT / _CANCELLED   "you are being moved" — when exactly they fire is the open question
	  PARTY_INVITE_REQUEST, 6th value           true = the invite comes from someone on another layer (isCrossShard)
	  UnitPhaseReason("partyN")                 1 (Sharding) = that group member is on another layer
	  ZONE_CHANGED_NEW_AREA, PLAYER_ENTERING_WORLD   for comparison: does SHARD_TRANSFER also fire on a plain zone change?
	Kept in ns.db.layerProbe.log (last 40, time + zone + values). NEVER another player's name.
	/mh layer = how busy it is around you now (player nameplates, enemies already tagged by someone else), what was
	logged, and which events this client accepted. Notices for players ("you were moved") come only after the
	measurement shows when SHARD_TRANSFER really fires: a notice on every zone change would be noise.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local KEEP = 40
local registered = {}

local function DB()
	ns.db = ns.db or {}
	if type(ns.db.layerProbe) ~= "table" then
		ns.db.layerProbe = { log = {} }
	end
	ns.db.layerProbe.log = ns.db.layerProbe.log or {}
	return ns.db.layerProbe
end

local function Readable(v)
	return v ~= nil and not (issecretvalue and issecretvalue(v))
end

local function Zone()
	local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	return Readable(map) and map or nil
end

local function Note(event, extra)
	local d = DB()
	local row = { t = time and time() or 0, ev = event, map = Zone(), combat = InCombatLockdown and InCombatLockdown() or nil }
	for k, v in pairs(extra or {}) do
		row[k] = v
	end
	table.insert(d.log, row)
	while #d.log > KEEP do
		table.remove(d.log, 1)
	end
end

--- Group members on another layer, by the game's own phase reason (1 = Sharding). Counts only, no names.
local function PartyPhases()
	local out = {}
	if not UnitPhaseReason then
		return nil
	end
	for i = 1, 4 do
		local u = "party" .. i
		if UnitExists and UnitExists(u) then
			local ok, r = pcall(UnitPhaseReason, u)
			if not ok then
				out[#out + 1] = "error"
			elseif r == nil then
				out[#out + 1] = "same" -- nil = no phase difference
			elseif Readable(r) then
				out[#out + 1] = tostring(r)
			else
				out[#out + 1] = "unreadable"
			end
		end
	end
	return out
end

--[[
	21 Dec 2026 — escort quest + layer move (IDEEEN "escort-quest loopt"; Rob via Sparring 21-12, letterlijk: "we doen ze
	allemaal voor deze release"). MEASURED first in Rob's own SavedVariables (layerProbe.log, 40 rows, about 30 hours of
	play, 19-20 Dec): SHARD_TRANSFER fires often, about 2 s before ZONE_CHANGED_NEW_AREA (a plain zone change too);
	SHARD_TRANSFER_IMMINENT and _CANCELLED: 0 times. So a warning BEFORE the move cannot be built on what we saw. Step 1
	is measuring (no player text):
	  - counts per event that never roll off (d.counts, d.countsSince): does IMMINENT ever come?
	  - on every move: how many timed quests run (GetQuestTimers) -> row field "timers";
	  - a quest that turns failed (C_QuestLog.IsFailed) -> d.fails (last 20): quest id + title + seconds since the last
	    SHARD_TRANSFER. A failure a few seconds after a move is the forum's story; one with no move before it is not.
]]
local FAIL_KEEP = 20

local function Count(event)
	local d = DB()
	if type(d.counts) ~= "table" then
		d.counts = {}
		d.countsSince = time and time() or 0
	end
	d.counts[event] = (d.counts[event] or 0) + 1
end

--- Number of quest timers running now (GetQuestTimers returns one value per timer); nil = no API.
local function Timers()
	if not GetQuestTimers then
		return nil
	end
	local ok, n = pcall(function() return select("#", GetQuestTimers()) end)
	return ok and n or nil
end

local failedNow -- [questID] = true, the quests that were failed at the last look; nil = not looked yet
local lastShardT

local function ScanFails()
	local isFailed = C_QuestLog and C_QuestLog.IsFailed
	if not (isFailed and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo) then
		return
	end
	local now = {}
	local okN, n = pcall(C_QuestLog.GetNumQuestLogEntries)
	for i = 1, (okN and tonumber(n)) or 0 do
		local okI, info = pcall(C_QuestLog.GetInfo, i)
		local q = okI and type(info) == "table" and not info.isHeader and info.questID
		if q and Readable(q) and q > 0 then
			local okF, f = pcall(isFailed, q)
			if okF and f == true then
				now[q] = true
				if failedNow and not failedNow[q] then
					local d = DB()
					d.fails = d.fails or {}
					local t = time and time() or 0
					table.insert(d.fails, { t = t, q = q, title = Readable(info.title) and info.title or nil, map = Zone(),
						sinceShard = lastShardT and (t - lastShardT) or nil, timers = Timers() })
					while #d.fails > FAIL_KEEP do
						table.remove(d.fails, 1)
					end
				end
			end
		end
	end
	failedNow = now
end

local scanQueued = false
local function QueueScan()
	if scanQueued then
		return
	end
	scanQueued = true
	local run = function()
		scanQueued = false
		pcall(ScanFails)
	end
	if C_Timer and C_Timer.After then
		C_Timer.After(1, run)
	else
		run()
	end
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "SHARD_TRANSFER", "SHARD_TRANSFER_IMMINENT", "SHARD_TRANSFER_CANCELLED", "PARTY_INVITE_REQUEST",
	"ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD", "GROUP_ROSTER_UPDATE", "QUEST_LOG_UPDATE" }) do
	registered[e] = pcall(ev.RegisterEvent, ev, e) and true or false
end
local lastPhases
ev:SetScript("OnEvent", function(_, event, ...)
	local ok, err = pcall(function(...)
		if event == "QUEST_LOG_UPDATE" then
			QueueScan()
			return
		end
		Count(event)
		if event == "SHARD_TRANSFER" or event == "SHARD_TRANSFER_IMMINENT" or event == "SHARD_TRANSFER_CANCELLED" then
			if event == "SHARD_TRANSFER" then
				lastShardT = time and time() or 0
			end
			Note(event, { args = select("#", ...), timers = Timers() })
		elseif event == "PARTY_INVITE_REQUEST" then
			local cross = select(6, ...)
			Note(event, { crossShard = Readable(cross) and tostring(cross) or "unreadable", args = select("#", ...) })
		elseif event == "GROUP_ROSTER_UPDATE" then
			-- Only when the picture changes, so a busy group does not fill the log.
			local p = PartyPhases()
			local key = p and table.concat(p, ",") or "no api"
			if key ~= lastPhases then
				lastPhases = key
				Note(event, { phases = key })
			end
		elseif event == "PLAYER_ENTERING_WORLD" then
			local login, reload = ...
			Note(event, { login = login and true or nil, reload = reload and true or nil })
		else
			Note(event, { args = select("#", ...) })
		end
	end, ...)
	if not ok then
		DB().lastError = tostring(err)
	end
end)

--- How busy it is around you: player nameplates, enemy NPCs, and how many of those someone else already tagged.
local function Busy()
	local out = { players = 0, npcs = 0, tapped = 0, unreadable = 0 }
	local get = C_NamePlate and C_NamePlate.GetNamePlates
	if not get then
		out.why = "no C_NamePlate.GetNamePlates"
		return out
	end
	local ok, plates = pcall(get)
	if not ok or type(plates) ~= "table" then
		out.why = "nameplates unreadable"
		return out
	end
	for _, pl in ipairs(plates) do
		local u = pl and (pl.namePlateUnitToken or (pl.UnitFrame and pl.UnitFrame.unit))
		if u then
			local okP, isP = pcall(UnitIsPlayer, u)
			if okP and Readable(isP) then
				if isP then
					out.players = out.players + 1
				else
					out.npcs = out.npcs + 1
					local okT, t = pcall(UnitIsTapDenied, u)
					if okT and Readable(t) then
						if t then
							out.tapped = out.tapped + 1
						end
					else
						out.unreadable = out.unreadable + 1
					end
				end
			else
				out.unreadable = out.unreadable + 1
			end
		end
	end
	local cv = (C_CVar and C_CVar.GetCVar) or GetCVar
	if cv then
		local okC, v = pcall(cv, "nameplateShowFriends")
		out.friendPlates = okC and v or nil
	end
	return out
end

--- /mh layer [clear]
function ns.ForeverLayerSlash(arg)
	arg = (arg or ""):lower()
	local d = DB()
	if arg == "clear" then
		d.log = {}
		d.fails = {}
		d.counts = nil
		d.countsSince = nil
		print(PREFIX .. "layer log cleared.")
		return
	end
	local b = Busy()
	d.lastBusy = { t = time and time() or 0, map = Zone(), players = b.players, npcs = b.npcs, tapped = b.tapped,
		unreadable = b.unreadable, friendPlates = b.friendPlates, why = b.why }
	print(PREFIX .. ("around you: %d players, %d NPCs of which %d already tagged by someone else%s."):format(b.players,
		b.npcs, b.tapped, b.unreadable > 0 and (", " .. b.unreadable .. " unreadable") or ""))
	if b.why then
		print("  " .. b.why)
	end
	if b.friendPlates == "0" then
		print("  Friendly player nameplates are OFF (game option), so only enemy-faction players are counted.")
	end
	local regs = {}
	for e, okR in pairs(registered) do
		regs[#regs + 1] = e .. (okR and "" or " (NOT accepted)")
	end
	table.sort(regs)
	print("  events: " .. table.concat(regs, ", "))
	print(("  logged: %d (last %d kept). Newest:"):format(#d.log, KEEP))
	for i = #d.log, math.max(1, #d.log - 7), -1 do
		local r = d.log[i]
		local extra = {}
		for _, k in ipairs({ "crossShard", "phases", "login", "reload", "args", "timers", "combat" }) do
			if r[k] ~= nil then
				extra[#extra + 1] = k .. "=" .. tostring(r[k])
			end
		end
		print(("  %s %s map %s %s"):format(date and date("%H:%M:%S", r.t) or r.t, r.ev, tostring(r.map),
			table.concat(extra, " ")))
	end
	-- 21 Dec 2026: the escort measurement (see the block above the event frame).
	local c = d.counts or {}
	print(("  counted since %s: SHARD_TRANSFER %d, IMMINENT %d, CANCELLED %d, zone changes %d."):format(
		d.countsSince and date and date("%d %b %H:%M", d.countsSince) or "now", c.SHARD_TRANSFER or 0,
		c.SHARD_TRANSFER_IMMINENT or 0, c.SHARD_TRANSFER_CANCELLED or 0, c.ZONE_CHANGED_NEW_AREA or 0))
	print(("  quest timers running now: %s. Failed quests seen: %d%s"):format(tostring(Timers() or "no API"),
		d.fails and #d.fails or 0, (d.fails and #d.fails > 0) and ", newest:" or "."))
	for i = #(d.fails or {}), math.max(1, #(d.fails or {}) - 4), -1 do
		local f = d.fails[i]
		print(("  %s quest %d %s: %s"):format(date and date("%d %b %H:%M:%S", f.t) or f.t, f.q, f.title or "",
			f.sinceShard and (f.sinceShard .. " s after a layer move") or "no layer move seen before it"))
	end
	print("  The layer number itself cannot be read in Forever. Switching layer needs another player's invite (layer addons: LayerSwap, Bulo Layer Forever, LayerETA).")
	print("  /reload writes it to MidnightHelperDB.layerProbe.")
end
