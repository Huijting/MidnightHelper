local _, ns = ...

--[[
	ForeverDungeonEntrance.lua — WoW Forever: at a dungeon's entrance, one quiet toast "quests left for this dungeon".

	Rob, 28 Nov 2026 (via Sparring 28-11, verbatim): "Ja, ik begin met 1 en met 2 en 3 gaan we zeker nog doen." (this is 3);
	23 Dec 2026 (via Sparring 21-12): "Ik volg sowieso jouw advies, dus ga voorlopig maar door en toon maar initiatief."
	Only the IDEA comes from one of Gulli_by's addons (GPLv3): no code, text or data of it.

	What counts (ns.ForeverDungeonQuestsLeft, ForeverDungeonQuests.lua): quests in your log that are not finished, quests
	you can pick up now, and quests you get inside. Not: other side or class, done, ready to hand in, later in a chain, and
	quests above your level. MH's own list has no quest levels: with QuestieDB installed the level is read live from it,
	without it the toast says that MH cannot see it. A dungeon more than 2 levels above you (or for the other side), and
	one in a capital that you have outgrown (you walk past it all the time), count only what is in your log.

	When: outdoors, within 80 yards of the entrance (40 in a capital), not in a fight, not dead, not on a flight. Decided
	once per visit: a visit ends when you are 250 yards away. Never again within 30 minutes. A /reload starts over.
	Entrances at one place (Blackrock Mountain, the wings of Scarlet Monastery) share one toast, a line per dungeon.
	Click = the quest list (several dungeons: the Dungeons & group page). Nothing left = nothing shown.

	/mh dungeons entrance = on or off, the nearest entrance, the last decision and why.
	/mh dungeons entrance test [KEY] = the toast through the same function (Announce), without standing there.
	NOT measured in game: the distances, and whether the map gives a position inside the mountain or cave of an entrance.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local NEAR_YD, CITY_YD, LEAVE_YD, COOLDOWN, TICK = 80, 40, 250, 1800, 4
local CITY = { [1453] = true, [1454] = true, [1455] = true, [1456] = true, [1457] = true, [1458] = true }

local visit = {} -- dungeon key -> true while you are at its entrance (decided already)
local lastShown = {} -- dungeon key -> GetTime() of the last toast
local why = "nothing decided yet this session"
local readyAt = 0 -- quest data needs a moment after a loading screen

function ns.IsForeverEntranceOn()
	return not (type(ns.db) == "table" and ns.db.foreverDungeonEntrance == false)
end

function ns.SetForeverEntrance(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverDungeonEntrance = nil
	else
		ns.db.foreverDungeonEntrance = false
		if ns.RetractMidnightToast then
			ns.RetractMidnightToast("foreverEntrance")
		end
	end
end

local function World(map, x, y)
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then
		return nil
	end
	local ok, cont, pos = pcall(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(x, y))
	if not ok or not cont or not pos then
		return nil
	end
	local okXY, wx, wy = pcall(pos.GetXY, pos)
	if not okXY or not wx or (issecretvalue and (issecretvalue(wx) or issecretvalue(wy) or issecretvalue(cont))) then
		return nil
	end
	return cont, wx, wy
end

local function PlayerWorld()
	local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local pos = map and C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(map, "player")
	if not pos then
		return nil
	end
	local x, y = pos:GetXY()
	if not x or (issecretvalue and issecretvalue(x)) then
		return nil
	end
	return World(map, x, y)
end

local spots = {} -- dungeon key -> { cont, x, y }, once the client could tell
--- Every dungeon with its distance in yards (same continent only), or nil when your own place is unknown.
local function Distances()
	local c, px, py = PlayerWorld()
	if not c then
		return nil
	end
	local out = {}
	for _, d in ipairs(ns.FOREVER_DUNGEONS or {}) do
		local s = spots[d.key]
		if not s then
			local dc, dx, dy = World(d.zone, d.x / 100, d.y / 100)
			if dc then
				s = { dc, dx, dy }
				spots[d.key] = s
			end
		end
		if s and s[1] == c then
			out[#out + 1] = { d = d, yd = math.sqrt((s[2] - px) ^ 2 + (s[3] - py) ^ 2) }
		end
	end
	return out
end

local function ListRow(key)
	for _, r in ipairs(ns.ForeverDungeonList and ns.ForeverDungeonList() or {}) do
		if r.key == key then
			return r
		end
	end
end

--- One dungeon's line for the toast, or nil; the reason; whether a quest's level is unknown.
local function LineFor(d)
	local row = ListRow(d.key)
	if not (row and ns.ForeverDungeonQuestsLeft) then
		return nil, d.key .. ": not in the list"
	end
	local onlyLog = row.state == "high" or (row.state == "low" and CITY[d.zone] == true)
	local n = ns.ForeverDungeonQuestsLeft(d.key)
	local now, inside = onlyLog and 0 or n.now, onlyLog and 0 or n.inside
	local total = n.log + now + inside
	local note = ("%s: %d in log, %d to pick up, %d inside; left out: %d ready to hand in, %d above your level, %d later in a chain%s")
		:format(d.key, n.log, n.now, n.inside, n.ready, n.level, n.later,
			onlyLog and (" (" .. (row.state == "low" and "outgrown, in a capital" or "not for your level or side")
				.. ": only the log counts)") or "")
	if total == 0 then
		return nil, note
	end
	local parts = {}
	if n.log > 0 then
		parts[#parts + 1] = ns:L("FDENT_LOG_FMT"):format(n.log)
	end
	if now > 0 then
		parts[#parts + 1] = ns:L("FDENT_NOW_FMT"):format(now)
	end
	if inside > 0 then
		parts[#parts + 1] = ns:L("FDENT_INSIDE_FMT"):format(inside)
	end
	return ns:L("FDENT_ROW_FMT"):format(row.name, total, table.concat(parts, ", ")), note, not onlyLog and n.unknown > 0
end

--- The one door for the real entrance and for /mh dungeons entrance test: build the toast for these dungeons and show it.
local function Announce(list, from)
	local lines, notes, keys, unknown = {}, {}, {}, false
	for _, d in ipairs(list) do
		local line, note, unk = LineFor(d)
		notes[#notes + 1] = note
		if line then
			lines[#lines + 1] = line
			keys[#keys + 1] = d.key
			unknown = unknown or unk
		end
	end
	local detail = from .. " | " .. table.concat(notes, " | ")
	if #lines == 0 then
		why = "nothing shown, no quests left: " .. detail
		return false
	end
	local ui = type(ns.db) == "table" and ns.db.ui
	if not ns.QueueMidnightToast or (type(ui) == "table" and type(ui.toast) == "table" and ui.toast.enabled == false) then
		why = "nothing shown, all toasts are switched off: " .. detail
		return false
	end
	if unknown then
		lines[#lines + 1] = "|cff9d9d9d" .. ns:L("FDENT_LEVEL_NOTE") .. "|r"
	end
	why = "toast queued: " .. detail
	ns.QueueMidnightToast({
		id = "foreverEntrance",
		icon = "Interface\\Icons\\INV_Misc_Map_01",
		title = ns:L("FDENT_TITLE"),
		body = table.concat(lines, "\n"),
		displaySec = 15,
		clickHintKey = "FDENT_CLICK",
		switchQuiet = "FDENT_SW", -- right-click switches this one off
		onShow = function()
			why = "toast shown: " .. detail
			for _, k in ipairs(keys) do
				lastShown[k] = GetTime()
			end
		end,
		onClick = function()
			if ns.DismissMidnightToast then
				ns.DismissMidnightToast()
			end
			if #keys == 1 and ns.ShowForeverDungeonQuests then
				ns.ShowForeverDungeonQuests(keys[1])
			elseif ns.ShowForeverOverviewPage then
				ns.ShowForeverOverviewPage("dungeons", true)
			end
		end,
	})
	return true
end

local function Check()
	if not ns.IsForeverEntranceOn() or GetTime() < readyAt then
		return
	end
	if (IsInInstance and IsInInstance()) or (InCombatLockdown and InCombatLockdown())
		or (UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")) or (UnitOnTaxi and UnitOnTaxi("player")) then
		return
	end
	local all = Distances()
	if not all then
		return
	end
	local new = {}
	for _, e in ipairs(all) do
		local k = e.d.key
		if e.yd > LEAVE_YD then
			visit[k] = nil
		elseif e.yd <= (CITY[e.d.zone] and CITY_YD or NEAR_YD) and not visit[k] then
			visit[k] = true
			if lastShown[k] and GetTime() - lastShown[k] < COOLDOWN then
				why = ("nothing shown: %s was shown less than 30 minutes ago"):format(k)
			else
				new[#new + 1] = e.d
			end
		end
	end
	if #new > 0 then
		Announce(new, "at the entrance")
	end
end
ns.ForeverEntranceCheck = Check -- for the scratch test

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:SetScript("OnEvent", function()
	readyAt = GetTime() + 8
end)
C_Timer.NewTicker(TICK, function()
	pcall(Check)
end)

--- /mh dungeons entrance [test [KEY]]
function ns.ForeverDungeonEntranceSlash(arg)
	arg = (arg or ""):lower()
	local key = arg:match("^test%s+(%S+)")
	if arg == "test" or key then
		local pick
		for _, d in ipairs(ns.FOREVER_DUNGEONS or {}) do
			if key and d.key == key:upper() or (not key and LineFor(d)) then
				pick = d
				break
			end
		end
		if not pick then
			print(PREFIX .. (key and ("no dungeon with key " .. key:upper()) or "no dungeon has quests left for you."))
			return
		end
		Announce({ pick }, "test")
		print(PREFIX .. why)
		return
	end
	print(PREFIX .. ("quests at a dungeon entrance: %s. Last decision: %s"):format(
		ns.IsForeverEntranceOn() and "on" or "off (Quiet helpers)", why))
	local all, best = Distances(), nil
	for _, e in ipairs(all or {}) do
		if not best or e.yd < best.yd then
			best = e
		end
	end
	if best then
		local _, note = LineFor(best.d)
		print(("  nearest entrance: %s, %.0f yards (shows within %d); decided this visit: %s"):format(best.d.name, best.yd,
			CITY[best.d.zone] and CITY_YD or NEAR_YD, visit[best.d.key] and "yes" or "no"))
		print("  " .. tostring(note))
	else
		print("  nearest entrance: unknown (" .. (all and "none on this continent" or "the map gives no position here") .. ")")
	end
	print("  Try it: /mh dungeons entrance test, or with a key: test WC")
end
