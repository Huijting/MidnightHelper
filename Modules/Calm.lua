local _, ns = ...

--[[
	Calm.lua — "not now, in a moment": things MH shows on screen because of a level-up wait until you are out of a fight
	AND not in an instance (dungeon, raid, scenario/delve, battleground, arena). Midnight and WoW Forever.

	Discord #suggestions (Samtat, 6 Dec 2026): "When in combat or in dungeons get lvl, i hope, that midnight helper do not
	make any pop up on screen, it's bit annoying." Rob via Sparring 06-12, letterlijk: "doe maar A" — A = every popup,
	window or firework MH shows at (or straight because of) a level-up waits until out of combat and out of an instance,
	then comes once, with the newest state. Chat lines may stay.
	12 Dec 2026 (Discord #general, Samtat again: "when i get lvl in dungeon, addons shouldn't interrupt tanking with
	popups"; Sparring 12-12, Rob: "Ja"): not only level-up things. Also waiting now: the "Upgrade in your bags" window
	(PickupUpgrade), the New choices / What's new window at login (NewChoices, Changelog) and the Open this button
	(Openables). Checked and left alone on purpose (they belong in that moment or open only on a click): pull light,
	threat, ready-check board (opt-in, at a ready check), delve/dungeon/raid coaches, the buff reminder icon, windows
	you open yourself (How you play, macros, play card), chat-only notices (new macros).

	ns.WhenCalm(key, fn, why)  calm now: fn() at once. Otherwise fn waits under `key` (a newer call with the same key
	                           replaces it: one time, the newest state) and runs on the first PLAYER_REGEN_ENABLED,
	                           PLAYER_ENTERING_WORLD or ZONE_CHANGED_NEW_AREA where it is calm.
	ns.IsCalm()                true, or false + why ("in a fight", "in an instance (party)").
	ns.CalmWaiting(key)        true while something waits under that key.
	/mh calm                   calm now or not, and what waits since when (silence rule, CLAUDE.md).

	Instance = IsInInstance() with type party, raid, scenario (delves), pvp or arena. Other types (none, and whatever
	housing gives) count as calm: AFGELEID, not measured in a housing plot.
]]

local BUSY_TYPES = { party = true, raid = true, scenario = true, pvp = true, arena = true }

local pending = {} -- key -> { fn, why, since }
local order = {} -- keys in the order they first waited
local lastRun = "nothing waited yet this session"

function ns.IsCalm()
	if InCombatLockdown and InCombatLockdown() then
		return false, "in a fight"
	end
	if IsInInstance then
		local ok, inInst, kind = pcall(IsInInstance)
		if ok and inInst and BUSY_TYPES[kind or ""] then
			return false, ("in an instance (%s)"):format(tostring(kind))
		end
	end
	return true, "calm"
end

local ev = CreateFrame("Frame")

local function Flush()
	if not next(pending) then
		return
	end
	local calm = ns.IsCalm()
	if not calm then
		return
	end
	local keys = order
	local list = pending
	pending, order = {}, {}
	ev:UnregisterEvent("PLAYER_REGEN_ENABLED")
	local ran = {}
	for _, k in ipairs(keys) do
		local p = list[k]
		if p then
			ran[#ran + 1] = k
			local ok, err = pcall(p.fn)
			if not ok then
				ran[#ran] = k .. " (error: " .. tostring(err) .. ")"
			end
		end
	end
	lastRun = "ran after the wait: " .. table.concat(ran, ", ")
end

ev:SetScript("OnEvent", function(_, event)
	-- Entering a world: IsInInstance can still say the old place for a moment, so look again shortly after.
	if event == "PLAYER_ENTERING_WORLD" and C_Timer and C_Timer.After then
		C_Timer.After(2, Flush)
	else
		Flush()
	end
end)
pcall(ev.RegisterEvent, ev, "PLAYER_ENTERING_WORLD")
pcall(ev.RegisterEvent, ev, "ZONE_CHANGED_NEW_AREA")

function ns.WhenCalm(key, fn, why)
	if type(fn) ~= "function" then
		return
	end
	key = tostring(key or "?")
	local calm, reason = ns.IsCalm()
	if calm and not pending[key] then
		fn()
		return true
	end
	if not pending[key] then
		order[#order + 1] = key
	end
	pending[key] = { fn = fn, why = tostring(why or "") .. " — " .. tostring(reason),
		since = GetTime and GetTime() or 0 }
	pcall(ev.RegisterEvent, ev, "PLAYER_REGEN_ENABLED")
	if calm then -- calm already, but an older call of this key waited: run the newest now
		Flush()
		return true
	end
	return false
end

function ns.CalmWaiting(key)
	return pending[tostring(key)] ~= nil
end

--[[
	15 Dec 2026 — ns.AfterFight: the lighter sister of WhenCalm. Waits ONLY for the end of a fight (not for leaving an
	instance), so a toast or notice in a dungeon still comes between pulls. Discord (Samtat, again) about popups while
	tanking; Sparring 15-12, Rob, letterlijk: "B met rare toast als je die hebt aangezet". B = toasts (MidnightToast),
	the fading notice (BriefNotice) and the vault reminder window wait in a fight and come after it. The rare toast may
	show in a fight (spec.duringFight, Rares.lua): it only exists while the rare alert switch is on.
	Same key rule as WhenCalm: a newer call under the same key replaces the waiting one. /mh calm lists these too.
]]
local fightPending = {} -- key -> { fn, why, since }
local fightOrder = {}
local fightLastRun = "nothing waited for a fight yet this session"
local fightEv = CreateFrame("Frame")

local function InFight()
	return InCombatLockdown and InCombatLockdown() or false
end
ns.MHInFight = InFight

local function FlushFight()
	if InFight() or not next(fightPending) then
		return
	end
	local keys, list = fightOrder, fightPending
	fightPending, fightOrder = {}, {}
	fightEv:UnregisterEvent("PLAYER_REGEN_ENABLED")
	local ran = {}
	for _, k in ipairs(keys) do
		local p = list[k]
		if p then
			ran[#ran + 1] = k
			local ok, err = pcall(p.fn)
			if not ok then
				ran[#ran] = k .. " (error: " .. tostring(err) .. ")"
			end
		end
	end
	fightLastRun = "ran after the fight: " .. table.concat(ran, ", ")
end
fightEv:SetScript("OnEvent", FlushFight)

--- Run fn now when not in a fight; otherwise once, right after the fight. Returns true when it ran now.
function ns.AfterFight(key, fn, why)
	if type(fn) ~= "function" then
		return
	end
	key = tostring(key or "?")
	if not InFight() and not fightPending[key] then
		fn()
		return true
	end
	if not fightPending[key] then
		fightOrder[#fightOrder + 1] = key
	end
	fightPending[key] = { fn = fn, why = tostring(why or ""), since = GetTime and GetTime() or 0 }
	pcall(fightEv.RegisterEvent, fightEv, "PLAYER_REGEN_ENABLED")
	if not InFight() then
		FlushFight()
		return true
	end
	return false
end

function ns.CalmSlash(sendTestToast)
	local calm, reason = ns.IsCalm()
	local P = "|cffffcc00Midnight Helper:|r "
	-- /mh calm toast: a sample toast through the normal door (ns.QueueMidnightToast). In a fight (a training dummy) it
	-- must wait and show right after; out of a fight it shows at once. No test branch: it is an ordinary toast.
	if sendTestToast and ns.QueueMidnightToast then
		ns.QueueMidnightToast({ id = "mh_calm_test", title = "Midnight Helper",
			body = "Test toast (/mh calm toast). In a fight it waits until the fight is over." })
		print(P .. (InFight() and "test toast sent: you are in a fight, so it waits. Leave the fight and it shows."
			or "test toast sent: not in a fight, so it shows now."))
	end
	print(P .. ("popups and windows: %s. Last: %s."):format(calm and "calm, they show at once" or ("waiting: " .. reason),
		lastRun))
	local now = GetTime and GetTime() or 0
	local n = 0
	for _, k in ipairs(order) do
		local p = pending[k]
		if p then
			n = n + 1
			print(("  waits: %s (%s), for %d s"):format(k, p.why, math.floor(now - p.since)))
		end
	end
	if n == 0 then
		print("  nothing waits.")
	end
	-- 15 Dec 2026: toasts, the fading notice and the vault window wait for the end of a fight only (ns.AfterFight).
	print(P .. ("toasts and notices: %s. Last: %s."):format(InFight() and "in a fight, they wait (the rare toast may show)"
		or "not in a fight, they show at once", fightLastRun))
	local m = 0
	for _, k in ipairs(fightOrder) do
		local p = fightPending[k]
		if p then
			m = m + 1
			print(("  waits for the fight to end: %s (%s), for %d s"):format(k, p.why, math.floor(now - p.since)))
		end
	end
	if m == 0 then
		print("  nothing waits for a fight.")
	end
end
