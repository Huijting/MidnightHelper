local _, ns = ...

--[[
	ForeverBarsProbe.lua — WoW Forever: MEASURE whether your action bars go empty after a loading screen on your second
	talent set, before MH offers to put them back.
	Rob via Sparring 21-12, letterlijk: "we doen ze allemaal voor deze release" (IDEEEN "balken leeg na laden op je
	tweede talentenset"). Source of the bug: players on the Blizzard forum (12 Dec 2026), not measured by us.

	Nothing here is shown to players and nothing is changed: it only counts. Open, to be measured in Rob's game:
	  - which talent-group API Forever has (GetActiveTalentGroup / C_SpecializationInfo.GetActiveSpecGroup /
	    GetActiveSpecGroup): the first that answers is used, `/mh barspec` says which;
	  - whether the bars are empty right after PLAYER_ENTERING_WORLD and come back later on their own: so every load is
	    counted three times (at once, +3 s, +15 s) and compared with the last steady count for that talent set.
	A drop (at least 4 fewer buttons, or half or less) goes to ns.db.barsProbe[character].drops (last 20).
	`/mh barspec` prints the decision and the reason, so a quiet probe can be told from a broken one.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local SLOTS = 120
local KEEP = 20

local function Group()
	local tries = {
		{ "GetActiveTalentGroup", GetActiveTalentGroup },
		{ "C_SpecializationInfo.GetActiveSpecGroup", C_SpecializationInfo and C_SpecializationInfo.GetActiveSpecGroup },
		{ "GetActiveSpecGroup", GetActiveSpecGroup },
	}
	for _, t in ipairs(tries) do
		if type(t[2]) == "function" then
			local ok, g = pcall(t[2])
			if ok and type(g) == "number" and not (issecretvalue and issecretvalue(g)) then
				return g, t[1]
			end
		end
	end
	return nil, "no talent-group API answered"
end

local function CountButtons()
	if not HasAction then
		return nil
	end
	local n = 0
	for s = 1, SLOTS do
		local ok, has = pcall(HasAction, s)
		if ok and has then
			n = n + 1
		end
	end
	return n
end

local function Me()
	ns.db = ns.db or {}
	ns.db.barsProbe = ns.db.barsProbe or {}
	local key = (UnitGUID and UnitGUID("player")) or "?"
	if issecretvalue and issecretvalue(key) then
		key = "?"
	end
	local d = ns.db.barsProbe[key]
	if type(d) ~= "table" then
		d = { groups = {}, drops = {} }
		ns.db.barsProbe[key] = d
	end
	d.groups = d.groups or {}
	d.drops = d.drops or {}
	return d
end

local function IsDrop(before, now)
	return before and now and before >= 4 and (now <= before - 4 or now * 2 <= before)
end

local busy = false -- a load check is running; slot changes in that window do not move the steady count

local function SetSteady(g, n)
	if g and n then
		Me().groups[g] = { n = n, t = time and time() or 0 }
	end
end

local function LoadCheck(event)
	local g, api = Group()
	local d = Me()
	d.api = api
	local before = g and d.groups[g] and d.groups[g].n
	local n0 = CountButtons()
	busy = true
	local function later(sec, fn)
		if C_Timer and C_Timer.After then
			C_Timer.After(sec, fn)
		else
			fn()
		end
	end
	later(3, function()
		local n3 = CountButtons()
		later(12, function()
			local n15 = CountButtons()
			busy = false
			local g2 = Group()
			d.last = { t = time and time() or 0, ev = event, g = g, g15 = g2, before = before, n0 = n0, n3 = n3, n15 = n15 }
			if g and g2 == g and (IsDrop(before, n0) or IsDrop(before, n3) or IsDrop(before, n15)) then
				table.insert(d.drops, d.last)
				while #d.drops > KEEP do
					table.remove(d.drops, 1)
				end
			end
			if g2 == g then
				SetSteady(g, n15)
			end
		end)
	end)
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "ACTIVE_TALENT_GROUP_CHANGED", "ACTIONBAR_SLOT_CHANGED" }) do
	pcall(ev.RegisterEvent, ev, e)
end
local slotQueued = false
ev:SetScript("OnEvent", function(_, event)
	local ok, err = pcall(function()
		if event == "ACTIONBAR_SLOT_CHANGED" then
			-- You moved a button yourself: the new count is the steady one (not while a load check runs).
			if busy or slotQueued or not (C_Timer and C_Timer.After) then
				return
			end
			slotQueued = true
			C_Timer.After(3, function()
				slotQueued = false
				if not busy then
					SetSteady(Group(), CountButtons())
				end
			end)
			return
		end
		LoadCheck(event)
	end)
	if not ok then
		Me().lastError = tostring(err)
	end
end)

--- /mh barspec — what the probe saw.
function ns.ForeverBarsProbeSlash()
	local d = Me()
	local g, api = Group()
	print(PREFIX .. ("bar probe: talent set now %s (%s), buttons now %s."):format(tostring(g), api,
		tostring(CountButtons())))
	for gi = 1, 2 do
		local s = d.groups[gi]
		print(("  set %d: last steady count %s%s"):format(gi, s and s.n or "not seen yet",
			s and date and (" (" .. date("%d %b %H:%M", s.t) .. ")") or ""))
	end
	local l = d.last
	if l then
		print(("  last load (%s): set %s, before %s, at once %s, +3 s %s, +15 s %s."):format(l.ev, tostring(l.g),
			tostring(l.before), tostring(l.n0), tostring(l.n3), tostring(l.n15)))
	end
	print(("  drops seen: %d%s"):format(#d.drops, #d.drops > 0 and ", newest:" or " (a drop = 4 or more fewer, or half)."))
	for i = #d.drops, math.max(1, #d.drops - 4), -1 do
		local r = d.drops[i]
		print(("  %s %s set %s: %s -> %s / %s / %s"):format(date and date("%d %b %H:%M", r.t) or r.t, r.ev, tostring(r.g),
			tostring(r.before), tostring(r.n0), tostring(r.n3), tostring(r.n15)))
	end
	if d.lastError then
		print("  last error: " .. d.lastError)
	end
	print("  Nothing is changed; this only counts. /reload writes it to MidnightHelperDB.barsProbe.")
end
