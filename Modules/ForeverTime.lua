local _, ns = ...

--[[
	ForeverTime.lua — WoW Forever: "I have 30 minutes". MH picks from your quest log what fits in that time, in a sensible
	order, and ends at the nearest inn (rested XP). A window on request: overview -> Tools, or /mh time [20|30|45|60].
	Rob via Sparring 11-12 (11 Dec 2026), letterlijk: "1, 2 en 7." (job 2 of Sparring's idea list). No pop-up, nothing
	opens by itself; the arrow only when you press Way.

	How (all rough, the window says "about"):
	  - Places: QuestieDB read live (ns.ForeverQuestieQuestSpot(q, "target"|"turnin"), ForeverQuestieDB.lua), else the
	    game's own quest marker on the map you stand on (only for where to go, not for handing in).
	  - Travel: from where you stand the travel planner (ns.ForeverTravelMinutes: walking, boats, flights); between two
	    later stops walking only (ns.ForeverWalkMinutes; not on the same land = that step is not possible).
	  - Work at a quest's place: per unfinished goal 1 min + 0.5 min per thing still to do, at most 8 min; a goal without
	    numbers 3 min; no goals readable 5 min. Handing in: 1 min. Our own guesses (AFGELEID), not game data.
	  - Order: each step the quickest next stop that still leaves time to hand in what you started and reach the inn
	    (the rest of the way is estimated nearest-first). A quest's place comes before its hand-in.
	  - Inn: the nearest inn MH knows from the last stop (ns.ForeverVendorFindRows("inn") + places where you rested before,
	    ns.db.foreverRestSpots). Rested XP: only what the client gives now (GetXPExhaustion); tomorrow's is not given by
	    the client, so it is not shown.
	/mh time check = every quest, its places and minutes, and why it is in or out.
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local S = ns.ForeverStyle
local W, H = 560, 500
local CHOICES = { 20, 30, 45, 60 }
local TURNIN_MIN = 1
local GOAL_BASE, GOAL_PER, GOAL_MAX, GOAL_PLAIN, NO_GOALS = 1, 0.5, 8, 3, 5

local minutesWanted = 30
local lastPlan
local lastWhy = "not planned yet"

local function Readable(v)
	return v ~= nil and not (issecretvalue and issecretvalue(v))
end

local function ZoneName(id)
	local ok, info = pcall(C_Map and C_Map.GetMapInfo or function() return nil end, id)
	return ok and info and info.name or ("#" .. tostring(id))
end

local function PlayerPos()
	if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then
		return nil
	end
	local okM, map = pcall(C_Map.GetBestMapForUnit, "player")
	if not (okM and map) then
		return nil
	end
	local ok, pos = pcall(C_Map.GetPlayerMapPosition, map, "player")
	if not (ok and pos) then
		return nil
	end
	local okXY, x, y = pcall(pos.GetXY, pos)
	if not okXY or not Readable(x) or not Readable(y) or not x then
		return nil
	end
	return map, x * 100, y * 100
end

--- The game's own marker for quest q on the map you are on: m, x, y (0-100) or nil.
local function GameMarker(q)
	if not (C_QuestLog and C_QuestLog.GetQuestsOnMap and C_Map and C_Map.GetBestMapForUnit) then
		return nil
	end
	local okM, map = pcall(C_Map.GetBestMapForUnit, "player")
	if not (okM and map) then
		return nil
	end
	local ok, list = pcall(C_QuestLog.GetQuestsOnMap, map)
	for _, e in ipairs(ok and type(list) == "table" and list or {}) do
		if e.questID == q and type(e.x) == "number" and type(e.y) == "number" and e.x > 0 and e.y > 0 then
			return map, e.x * 100, e.y * 100
		end
	end
	return nil
end

local function Spot(q, want)
	if ns.ForeverQuestieQuestSpot then
		local ok, s = pcall(ns.ForeverQuestieQuestSpot, q, want)
		if ok and type(s) == "table" then
			return { m = s.m, x = s.x, y = s.y, src = "QuestieDB" }
		end
	end
	if want == "target" then
		local m, x, y = GameMarker(q)
		if m then
			return { m = m, x = x, y = y, src = "game" }
		end
	end
	return nil
end

--- Minutes of work at a quest's place, from the client's own goals. @return minutes, goalsLeft
local function WorkMinutes(q)
	if not (C_QuestLog and C_QuestLog.GetQuestObjectives) then
		return NO_GOALS, nil
	end
	local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
	if not ok or type(objs) ~= "table" or #objs == 0 then
		return NO_GOALS, nil
	end
	local min, left = 0, 0
	for _, o in ipairs(objs) do
		if not o.finished then
			left = left + 1
			local need, have = tonumber(o.numRequired), tonumber(o.numFulfilled)
			if need and have and need > have then
				min = min + math.min(GOAL_MAX, GOAL_BASE + GOAL_PER * (need - have))
			else
				min = min + GOAL_PLAIN
			end
		end
	end
	return min, left
end

--- Every quest in your log as a task: { q, title, done, A = place to work (not done), T = hand-in place, work }.
local function Tasks()
	local out, skipped = {}, {}
	if not (C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo) then
		return out, skipped
	end
	local okN, n = pcall(C_QuestLog.GetNumQuestLogEntries)
	for i = 1, (okN and tonumber(n)) or 0 do
		local okI, info = pcall(C_QuestLog.GetInfo, i)
		if okI and type(info) == "table" and not info.isHeader and info.questID and info.questID > 0 then
			local q = info.questID
			local title = Readable(info.title) and info.title or ("#" .. q)
			local okC, done = pcall(C_QuestLog.IsComplete or function() return false end, q)
			done = okC and done == true
			local t = { q = q, title = title, done = done, T = Spot(q, "turnin") }
			if not done then
				t.A = Spot(q, "target")
				t.work = WorkMinutes(q)
			end
			if (done and t.T) or (not done and t.A) then
				out[#out + 1] = t
			else
				skipped[#skipped + 1] = { q = q, title = title, why = done and "no hand-in place known" or "no place known" }
			end
		end
	end
	return out, skipped
end

--- The inns MH knows: { name, m, x, y }.
local function Inns()
	local out = {}
	if ns.ForeverVendorFindRows then
		local ok, rows = pcall(ns.ForeverVendorFindRows, "inn")
		for _, r in ipairs(ok and type(rows) == "table" and rows or {}) do
			if r.map and r.x and r.y then
				out[#out + 1] = { name = r.name, m = r.map, x = r.x, y = r.y }
			end
		end
	end
	local f = UnitFactionGroup and UnitFactionGroup("player")
	local side = (f == "Alliance" and "A") or (f == "Horde" and "H") or nil
	for _, s in pairs((type(ns.db) == "table" and ns.db.foreverRestSpots) or {}) do
		if type(s) == "table" and s.map and s.x and s.y and (not s.side or s.side == side) then
			out[#out + 1] = { name = s.name, m = s.map, x = s.x, y = s.y }
		end
	end
	return out
end

--------------------------------------------------------------------------------
-- The plan
--------------------------------------------------------------------------------
--- Minutes from a to b. a.here = where you stand: the full planner; otherwise walking on the same land only.
--- Remembered per plan (memo, reset by MakePlan): the greedy search asks the same pairs again and again, and MH knows
--- ~100 inns.
local memo = {}
local NONE = {}
local RawTravel
local function Travel(a, b)
	local k = (a.here and "here" or ("%d:%.2f:%.2f"):format(a.m, a.x, a.y)) .. ">" .. ("%d:%.2f:%.2f"):format(b.m, b.x, b.y)
	local v = memo[k]
	if v == nil then
		v = RawTravel(a, b)
		memo[k] = v == nil and NONE or v
		return v
	end
	if v == NONE then
		return nil
	end
	return v
end
RawTravel = function(a, b)
	if a.here then
		if ns.ForeverTravelMinutes then
			local ok, m = pcall(ns.ForeverTravelMinutes, b.m, b.x, b.y)
			if ok and type(m) == "number" then
				return m
			end
		end
		return nil
	end
	if ns.ForeverWalkMinutes then
		local ok, m = pcall(ns.ForeverWalkMinutes, a.m, a.x, a.y, b.m, b.x, b.y)
		if ok and type(m) == "number" then
			return m
		end
	end
	return nil
end

--- Nearest inn from point p: inn, minutes (or nil).
local function NearestInn(p, inns)
	local best, bestMin
	for _, inn in ipairs(inns) do
		local m = Travel(p, inn)
		if m and (not bestMin or m < bestMin) then
			best, bestMin = inn, m
		end
	end
	return best, bestMin
end

--- The rest of the way from p: every pending hand-in nearest-first, then the nearest inn. Minutes, or nil (impossible).
--- No inn known = the rest ends at the last hand-in.
local function RestOfWay(p, pending, inns)
	local cur, total = p, 0
	local left = {}
	for _, s in ipairs(pending) do
		left[#left + 1] = s
	end
	while #left > 0 do
		local bi, bm
		for i, s in ipairs(left) do
			local m = Travel(cur, s)
			if m and (not bm or m < bm) then
				bi, bm = i, m
			end
		end
		if not bi then
			return nil
		end
		total = total + bm + TURNIN_MIN
		cur = table.remove(left, bi)
	end
	if #inns > 0 then
		local _, m = NearestInn(cur, inns)
		if not m then
			return total -- no inn on this land: the plan ends at the last stop
		end
		total = total + m
	end
	return total
end

--- Plan for `budget` minutes. @return plan { steps = { {kind, task, m, x, y, travel, work} }, used, inn, innMin,
--- skipped, why } or nil, why
local function MakePlan(budget)
	local pm, px, py = PlayerPos()
	if not pm then
		return nil, "your position cannot be read here"
	end
	memo = {}
	local tasks, skipped = Tasks()
	local inns = Inns()
	local here = { here = true, m = pm, x = px, y = py }
	local cur, used = here, 0
	local steps, pending = {}, {} -- pending = hand-in stops of quests whose place we already visited
	local started = {} -- task -> true when its A (or the hand-in of a finished quest) is planned
	local guard = 0
	while guard < 60 do
		guard = guard + 1
		local best, bestCost, bestPending
		local function Try(kind, task, stop, work)
			local tr = Travel(cur, stop)
			if not tr then
				return
			end
			local cost = tr + work
			local np = {}
			for _, s in ipairs(pending) do
				if s ~= stop then
					np[#np + 1] = s
				end
			end
			if kind == "target" and task.T then
				np[#np + 1] = task.T
			end
			local rest = RestOfWay(stop, np, inns)
			if rest and used + cost + rest <= budget then
				-- quickest first; on a tie a hand-in first (it finishes a quest)
				if not bestCost or cost < bestCost - 0.01 or (math.abs(cost - bestCost) <= 0.01 and kind == "turnin") then
					best = { kind = kind, task = task, stop = stop, travel = tr, work = work }
					bestCost, bestPending = cost, np
				end
			end
		end
		for _, t in ipairs(tasks) do
			if not started[t] then
				if t.done then
					Try("turnin", t, t.T, TURNIN_MIN)
				else
					Try("target", t, t.A, t.work)
				end
			end
		end
		for _, s in ipairs(pending) do
			Try("turnin", s.task, s, TURNIN_MIN)
		end
		if not best then
			break
		end
		started[best.task] = true
		if best.kind == "target" and best.task.T then
			best.task.T.task = best.task
		end
		steps[#steps + 1] = { kind = best.kind, task = best.task, m = best.stop.m, x = best.stop.x, y = best.stop.y,
			travel = best.travel, work = best.work, src = best.stop.src }
		used = used + bestCost
		pending = bestPending
		cur = best.stop
	end
	-- Hand in what was started (nearest first); by the check above it always fits.
	while #pending > 0 do
		local bi, bm
		for i, s in ipairs(pending) do
			local m = Travel(cur, s)
			if m and (not bm or m < bm) then
				bi, bm = i, m
			end
		end
		if not bi then
			break
		end
		local s = table.remove(pending, bi)
		steps[#steps + 1] = { kind = "turnin", task = s.task, m = s.m, x = s.x, y = s.y, travel = bm, work = TURNIN_MIN,
			src = s.src }
		used = used + bm + TURNIN_MIN
		cur = s
	end
	-- The inn only ends a plan that does something: with no step it would only be "walk to an inn" (and may not fit).
	local inn, innMin
	if #steps > 0 then
		inn, innMin = NearestInn(cur, inns)
	end
	if inn then
		used = used + innMin
	end
	local why
	if #tasks == 0 then
		why = "no quest in your log with a known place"
	elseif #steps == 0 then
		why = "nothing fits in this time (with the way to an inn)"
	else
		why = ("%d step(s), about %d of %d min"):format(#steps, math.floor(used + 0.5), budget)
	end
	return { steps = steps, used = used, inn = inn, innMin = innMin, skipped = skipped, tasks = #tasks, inns = #inns,
		budget = budget, why = why }
end

--------------------------------------------------------------------------------
-- Ticking off while the window is open (12 Dec 2026). Rob 11 Dec, letterlijk: "wanneer ik dingen inlever of doe
-- onderweg terwijl ik hem open heb staan, dan wordt hij niet afgevinkt." The plan itself stays as it was (no reshuffle);
-- each step asks the client live whether it is done. Reopening the window (after 2 s) makes a new plan.
--------------------------------------------------------------------------------
local function FlaggedDone(q)
	local f = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted
	if not f then
		return nil
	end
	local ok, v = pcall(f, q)
	return ok and v == true
end

local function InLog(q)
	local f = C_QuestLog and C_QuestLog.GetLogIndexForQuestID
	if not f then
		return nil
	end
	local ok, v = pcall(f, q)
	return ok and v ~= nil and v ~= 0
end

local function GoalsDone(q)
	local okC, c = pcall(C_QuestLog and C_QuestLog.IsComplete or function() return false end, q)
	return okC and c == true
end

--- State of one step: "done", "gone" (left your log without being handed in) or nil (still to do), plus the reason.
local function StepState(s, plan)
	if s.kind == "inn" then
		for _, o in ipairs(plan.steps) do
			if not o.state then
				return nil, "other steps open"
			end
		end
		local ok, r = pcall(IsResting or function() return false end)
		if ok and r == true then
			return "done", "IsResting"
		end
		return nil, "not resting"
	end
	local q = s.task.q
	if FlaggedDone(q) then
		return "done", "handed in"
	end
	local inLog = InLog(q)
	if s.kind == "target" then
		if inLog ~= false and GoalsDone(q) then
			return "done", "goals done"
		end
	end
	if inLog == false then
		return "gone", "not in your log"
	end
	return nil, (s.kind == "target") and "goals open" or "not handed in"
end

--- Ask every step of the plan again. Steps are checked in order, so the inn waits for the rest.
local function RefreshStates(plan)
	if not plan then
		return 0
	end
	local n = 0
	for _, s in ipairs(plan.steps) do
		s.state, s.stateWhy = StepState(s, plan)
		if s.state then
			n = n + 1
		end
	end
	if plan.inn then
		plan.innStep = plan.innStep or { kind = "inn" }
		plan.innStep.state, plan.innStep.stateWhy = StepState(plan.innStep, plan)
	end
	return n
end

--------------------------------------------------------------------------------
-- The arrow
--------------------------------------------------------------------------------
local function GoTo(name, m, x, y)
	if not (ns.SetBlizzardUserWaypoint and ns.SetBlizzardUserWaypoint(m, x, y)) then
		if not ns._mhWaypointYielded then -- the Forever Leveling Guide steers: Core already said why
			print(P .. ns:L("FVEND_NO_WAYPOINT"))
		end
		return false
	end
	ns.lastTarget = { mapID = m, x = x, y = y, name = name, via = "/mh time", arriveYards = 30 }
	ns._mhRouteOwner = "waypoint"
	print(P .. ns:L("FTIME_ARROW_FMT"):format(name, ZoneName(m)))
	return true
end

--------------------------------------------------------------------------------
-- Window (Shift+scroll and Escape via RegisterMidnightDialogPopup)
--------------------------------------------------------------------------------
local win, Fill
local ROW_GAP = 6

local function Mins(v)
	return math.max(1, math.floor((v or 0) + 0.5))
end

local function Row(f, i)
	f.rows = f.rows or {}
	local r = f.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, f.child)
	f._mhNewFs = true
	r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	r.text:SetPoint("TOPLEFT", 0, 0)
	r.text:SetJustifyH("LEFT")
	r.text:SetJustifyV("TOP")
	r.sub = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	r.sub:SetPoint("TOPLEFT", r.text, "BOTTOMLEFT", 14, -2)
	r.sub:SetJustifyH("LEFT")
	r.sub:SetJustifyV("TOP")
	r.go = CreateFrame("Button", nil, r, "UIPanelButtonTemplate")
	r.go:SetSize(80, 20)
	r.go:SetPoint("TOPRIGHT", 0, 0)
	r.go:SetScript("OnClick", function(self)
		if self.target then
			GoTo(self.target.name, self.target.m, self.target.x, self.target.y)
		end
	end)
	f.rows[i] = r
	return r
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverTime", UIParent, "BackdropTemplate")
	f:SetSize(W, H)
	f:SetPoint("CENTER", -20, 30)
	f:SetFrameStrata("DIALOG")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", 20, -16)
	f.title:SetPoint("RIGHT", f, "RIGHT", -36, 0)
	f.title:SetJustifyH("LEFT")
	f.title:SetWordWrap(false)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	f.pick = {}
	for i, m in ipairs(CHOICES) do
		local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		b:SetSize(70, 22)
		b:SetPoint("TOPLEFT", 20 + (i - 1) * 76, -44)
		b:SetText(ns:L("FTIME_MIN_FMT"):format(m))
		b:SetScript("OnClick", function()
			minutesWanted = m
			Fill()
		end)
		b.minutes = m
		f.pick[i] = b
	end
	f.head = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.head:SetPoint("TOPLEFT", 20, -74)
	f.head:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.head:SetJustifyH("LEFT")
	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 20, -100)
	scroll:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -36, 58)
	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(W - 60, 10)
	scroll:SetScrollChild(child)
	f.scroll, f.child = scroll, child
	f.note = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.note:SetPoint("BOTTOMLEFT", 20, 12)
	f.note:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.note:SetJustifyH("LEFT")
	f.note:SetJustifyV("BOTTOM")
	f:SetScript("OnShow", function()
		Fill()
	end)
	if S and S.SkinOnShow then
		S.SkinOnShow(f)
	end
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	else
		tinsert(UISpecialFrames, f:GetName())
	end
	f:Hide()
	win = f
	return f
end

--- The rows to show: { text, sub, target = {name, m, x, y} }.
local function Lines(plan)
	local out = {}
	for i, s in ipairs(plan.steps) do
		local t = s.task
		local key = (s.kind == "turnin") and "FTIME_STEP_TURNIN_FMT" or "FTIME_STEP_DO_FMT"
		local text = ("%d. "):format(i) .. ns:L(key):format(t.title)
		local sub = ns:L("FTIME_SUB_FMT"):format(ZoneName(s.m), Mins(s.travel), Mins(s.work))
			.. (s.src == "QuestieDB" and " (QuestieDB)" or "")
		out[#out + 1] = { text = text, sub = sub, target = { name = t.title, m = s.m, x = s.x, y = s.y }, state = s.state }
	end
	if plan.inn then
		out[#out + 1] = { text = ("%d. "):format(#plan.steps + 1) .. ns:L("FTIME_STEP_INN_FMT"):format(plan.inn.name or "?"),
			sub = ns:L("FTIME_INN_SUB_FMT"):format(ZoneName(plan.inn.m), Mins(plan.innMin)),
			target = { name = plan.inn.name or "?", m = plan.inn.m, x = plan.inn.x, y = plan.inn.y },
			state = plan.innStep and plan.innStep.state }
	end
	return out
end

--- The line about rested XP: only what the client gives now.
local function RestedLine()
	local xp = GetXPExhaustion and select(2, pcall(GetXPExhaustion)) or nil
	local max = UnitXPMax and select(2, pcall(UnitXPMax, "player")) or nil
	if Readable(xp) and type(xp) == "number" and xp > 0 and Readable(max) and type(max) == "number" and max > 0 then
		return ns:L("FTIME_RESTED_FMT"):format(math.floor(xp / max * 100 + 0.5))
	end
	return ns:L("FTIME_RESTED_NONE")
end

--- keep = true: an event while the window is open (tick off, do not plan again).
Fill = function(keep)
	local f = win
	if not (f and f:IsShown()) then
		return
	end
	f.title:SetText(ns:L("FTIME_TITLE_FMT"):format(minutesWanted))
	for _, b in ipairs(f.pick) do
		if b.LockHighlight then
			if b.minutes == minutesWanted then
				b:LockHighlight()
			else
				b:UnlockHighlight()
			end
		end
	end
	-- The window fills 2-3 times on opening (skin passes): plan once per choice per 2 seconds.
	local now = GetTime and GetTime() or 0
	local plan, why
	if lastPlan and lastPlan.budget == minutesWanted and (keep or now - (lastPlan.at or -99) < 2) then
		plan = lastPlan
	else
		plan, why = MakePlan(minutesWanted)
		if plan then
			plan.at = now
		end
	end
	lastPlan, lastWhy = plan, plan and plan.why or why
	RefreshStates(plan)
	local lines = plan and Lines(plan) or {}
	if not plan then
		f.head:SetText(ns:L("FTIME_NOPOS"))
	elseif #plan.steps == 0 then
		f.head:SetText(plan.tasks == 0 and ns:L("FTIME_NOQUESTS") or ns:L("FTIME_NOFIT"))
	else
		f.head:SetText(ns:L("FTIME_HEAD_FMT"):format(Mins(plan.used), minutesWanted))
	end
	local note = ns:L("FTIME_NOTE")
	if plan and plan.inns == 0 then
		note = ns:L("FTIME_NOINN") .. "\n" .. note
	end
	f.note:SetText(RestedLine() .. "\n" .. note)
	local width = W - 60
	local textW = width - 90
	local y = 0
	local firstOpen
	for i, l in ipairs(lines) do
		if not l.state then
			firstOpen = i
			break
		end
	end
	for i, l in ipairs(lines) do
		local r = Row(f, i)
		r.text:SetWidth(textW)
		r.sub:SetWidth(textW - 14)
		local color = (l.state and "|cff808080") or (i == firstOpen and "|cffffd100") or "|cffffffff"
		local tick = (l.state == "done") and "|TInterface\\RaidFrame\\ReadyCheck-Ready:14:14|t " or ""
		r.text:SetText(tick .. color .. l.text .. "|r")
		r.sub:SetText(l.sub)
		r.go.target = l.target
		r.go:SetText(ns:L("FOV_GO_SHORT"))
		r.go:SetShown(not l.state)
		local rh = math.max(22, (r.text:GetStringHeight() or 14) + 2 + (r.sub:GetStringHeight() or 12))
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", f.child, "TOPLEFT", 0, -y)
		r:SetSize(width, rh)
		r:Show()
		y = y + rh + ROW_GAP
	end
	for k = #lines + 1, #(f.rows or {}) do
		f.rows[k]:Hide()
	end
	f.child:SetHeight(math.max(10, y))
	if f._mhNewFs and not f._mhRefill and S and S.SkinWindow then
		f._mhNewFs = nil
		f._mhRefill = true
		S.SkinWindow(f, f.title)
		Fill(keep)
		f._mhRefill = nil
		return
	end
	f._mhNewFs = nil
end

--- Open (or close) the window. minutes optional; any number goes to the nearest of 20/30/45/60 (Sparring 11-12: the
--- titles are only right for those four, e.g. the Russian plural of "minutes" differs for 21 or 22).
function ns.ShowForeverTime(minutes)
	local f = Build()
	minutes = tonumber(minutes)
	if f:IsShown() and not minutes then
		f:Hide()
		return
	end
	if minutes then
		local best = CHOICES[1]
		for _, c in ipairs(CHOICES) do
			if math.abs(c - minutes) < math.abs(best - minutes) then
				best = c
			end
		end
		minutesWanted = best
	end
	f.scroll:SetVerticalScroll(0)
	f:Show()
	Fill()
	if C_Timer and C_Timer.After then
		C_Timer.After(0.25, function() -- the skin's late pass sets fonts again; measure once more after it
			if win and win:IsShown() then
				Fill()
			end
		end)
	end
end

-- While the window is open: quest log changes, hand-ins and resting tick steps off (Fill(true) keeps the plan).
-- Events GEMETEN in Forever use elsewhere: QUEST_LOG_UPDATE/QUEST_TURNED_IN (ForeverStuck.lua), PLAYER_UPDATE_RESTING
-- (ForeverRestXP.lua). QUEST_REMOVED is registered in a pcall (an abandoned quest).
local ev = CreateFrame("Frame")
for _, e in ipairs({ "QUEST_LOG_UPDATE", "QUEST_TURNED_IN", "QUEST_REMOVED", "PLAYER_UPDATE_RESTING" }) do
	pcall(ev.RegisterEvent, ev, e)
end
local tickPending = false
ev:SetScript("OnEvent", function()
	if tickPending or not (win and win:IsShown()) then
		return
	end
	tickPending = true
	C_Timer.After(0.3, function() -- QUEST_LOG_UPDATE comes in bursts; a hand-in updates the log a moment later
		tickPending = false
		if win and win:IsShown() then
			Fill(true)
		end
	end)
end)

ns._ForeverTimePlan = MakePlan -- the offline test drives it
ns._ForeverTimeStates = RefreshStates

--- /mh time [20|30|45|60 | check [N]]
function ns.ForeverTimeSlash(arg)
	arg = (arg or ""):lower()
	local checkN = arg:match("^check%s*(%d*)$")
	if checkN then
		local budget = tonumber(checkN) or minutesWanted
		local plan, why = MakePlan(budget)
		print(P .. ("time plan for %d min: %s"):format(budget, plan and plan.why or why))
		if plan then
			print(("  quests with a place: %d; inns known: %d; QuestieDB use: %s"):format(plan.tasks, plan.inns,
				ns.IsForeverQuestieDBOn and (ns.IsForeverQuestieDBOn() and "on" or "off") or "?"))
			for i, s in ipairs(plan.steps) do
				print(("  %d. %s %s (%d): map %d %.1f, %.1f, travel %.1f + %.1f min (%s)"):format(i, s.kind, s.task.title,
					s.task.q, s.m, s.x, s.y, s.travel or 0, s.work or 0, tostring(s.src)))
			end
			if plan.inn then
				print(("  inn: %s, map %d, %.1f min"):format(tostring(plan.inn.name), plan.inn.m, plan.innMin or 0))
			end
			for _, k in ipairs(plan.skipped) do
				print(("  left out: %s (%d): %s"):format(k.title, k.q, k.why))
			end
		end
		-- The open window's own plan: which steps are ticked off and why (12 Dec 2026).
		if lastPlan and win and win:IsShown() then
			local n = RefreshStates(lastPlan)
			print(("  open window (%d min): %d of %d steps ticked off"):format(lastPlan.budget, n, #lastPlan.steps))
			for i, s in ipairs(lastPlan.steps) do
				print(("    %d. %s %s: %s (%s)"):format(i, s.kind, s.task.title, s.state or "open", tostring(s.stateWhy)))
			end
			if lastPlan.innStep then
				print(("    inn: %s (%s)"):format(lastPlan.innStep.state or "open", tostring(lastPlan.innStep.stateWhy)))
			end
		end
		print("  /mh time [20|30|45|60] = the window")
		return
	end
	ns.ShowForeverTime(tonumber(arg))
end
