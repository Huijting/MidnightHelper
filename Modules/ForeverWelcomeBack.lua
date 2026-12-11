local _, ns = ...

--[[
	ForeverWelcomeBack.lua — WoW Forever: after a break of 2+ hours on this character, a short look back. No window.

	Day plan of Sparring 11-12 (11 Dec 2026), job 2; Rob, verbatim: "ik ga nu werken en ben vanavond pas weer terug, dus
	we kunnen voorlopig alleen maar dingen bouwen :)" — Sparring filled in the jobs (Rob gave a free hand). A Discord
	player (Samtat, 6 Dec) asked for no pop-ups ("i hope, that midnight helper do not make any pop up on screen"), so:
	  - ONE chat line, and the same text as a tip in "Do this now" for TIP_SECONDS (a tip never opens that window);
	  - never in a fight or an instance: it waits (ns.WhenCalm, Calm.lua) and comes once you are out of both;
	  - a switch in Quiet helpers (on by default; ns.db.foreverWelcomeBack == false = off).
	What it says, all read from the client now: how long you were away, where you are (GetSubZoneText / GetZoneText),
	quests in your log that are half done (an objective started, the quest not complete) and ready to turn in
	(C_QuestLog.IsComplete), your rested XP as a share of this level, and the first "Do this now" line.
	"Away" = now minus the last time ForeverChars.lua saved this character (rec.seen: every snapshot and at logout),
	read at PLAYER_LOGIN, BEFORE ForeverChars takes its new snapshot (2 s after PLAYER_ENTERING_WORLD).
	/mh welcome = the decision and why · /mh welcome show = say it now (the same Say) · /mh welcome on|off.
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local AWAY = 2 * 3600 -- seconds away before MH says welcome back
local TIP_SECONDS = 15 * 60 -- how long the tip stays in "Do this now"
local MAX_TITLES = 3

local prevSeen -- rec.seen as it was at login (nil = no record yet)
local gap -- seconds away, or nil
local why = "not decided yet (waits for login)"
local tipText, tipUntil = nil, 0

local function On()
	return not (type(ns.db) == "table" and ns.db.foreverWelcomeBack == false)
end

function ns.IsForeverWelcomeBackOn()
	return On()
end

function ns.SetForeverWelcomeBack(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverWelcomeBack = nil
	else
		ns.db.foreverWelcomeBack = false
		tipText, tipUntil = nil, 0
	end
end

local function Readable(v)
	return v ~= nil and not (issecretvalue and issecretvalue(v))
end

local function Away(sec)
	local h = math.floor(sec / 3600)
	if h < 48 then
		return ns:L("FWB_HOURS_FMT"):format(h)
	end
	return ns:L("FWB_DAYS_FMT"):format(math.floor(h / 24))
end

--- Half-done and ready quests from the log: titles (half done), count ready.
local function Quests()
	local half, ready = {}, 0
	if not (C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo) then
		return half, ready
	end
	local okN, n = pcall(C_QuestLog.GetNumQuestLogEntries)
	for i = 1, (okN and tonumber(n)) or 0 do
		local okI, q = pcall(C_QuestLog.GetInfo, i)
		if okI and type(q) == "table" and not q.isHeader and q.questID then
			local okC, done = pcall(C_QuestLog.IsComplete or function() return false end, q.questID)
			if okC and done == true then
				ready = ready + 1
			elseif C_QuestLog.GetQuestObjectives then
				local okO, objs = pcall(C_QuestLog.GetQuestObjectives, q.questID)
				for _, o in ipairs(okO and type(objs) == "table" and objs or {}) do
					if o.finished or (tonumber(o.numFulfilled) or 0) > 0 then
						half[#half + 1] = q.title or ("#" .. q.questID)
						break
					end
				end
			end
		end
	end
	return half, ready
end

--- The look back as one line (also used by /mh welcome show).
local function Build(sec)
	local parts = { ns:L("FWB_HEAD_FMT"):format(Away(sec or 0)) }
	local zone = GetZoneText and GetZoneText() or ""
	local sub = GetSubZoneText and GetSubZoneText() or ""
	if Readable(zone) and zone ~= "" then
		local where = (Readable(sub) and sub ~= "" and sub ~= zone) and (sub .. ", " .. zone) or zone
		parts[#parts + 1] = ns:L("FWB_WHERE_FMT"):format(where)
	end
	local half, ready = Quests()
	if #half > 0 then
		local shown = {}
		for i = 1, math.min(MAX_TITLES, #half) do
			shown[i] = half[i]
		end
		local s = table.concat(shown, ", ")
		if #half > MAX_TITLES then
			s = s .. " " .. ns:L("FWB_MORE_FMT"):format(#half - MAX_TITLES)
		end
		parts[#parts + 1] = ns:L("FWB_HALF_FMT"):format(s)
	end
	if ready > 0 then
		parts[#parts + 1] = ns:L("FWB_READY_FMT"):format(ready)
	end
	local xp = GetXPExhaustion and GetXPExhaustion()
	local max = UnitXPMax and UnitXPMax("player")
	if Readable(xp) and Readable(max) and type(xp) == "number" and type(max) == "number" and xp > 0 and max > 0 then
		parts[#parts + 1] = ns:L("FWB_REST_FMT"):format(math.floor(xp / max * 100 + 0.5))
	end
	if ns.ForeverDoNowCollect then
		local okD, info = pcall(ns.ForeverDoNowCollect)
		local first = okD and type(info) == "table" and type(info.now) == "table" and info.now[1]
		if type(first) == "string" and first ~= "" then
			parts[#parts + 1] = ns:L("FWB_NEXT_FMT"):format(first)
		end
	end
	return table.concat(parts, " ")
end

local function Say(sec)
	local line = Build(sec)
	print(P .. line)
	tipText = line
	tipUntil = (GetTime and GetTime() or 0) + TIP_SECONDS
	-- Redraw "Do this now" when it is up (a tip never opens it by itself).
	if ns.ForeverDoNowUpdate then
		pcall(ns.ForeverDoNowUpdate)
	end
end

--- The tip for "Do this now" while it is fresh, or nil.
function ns.ForeverWelcomeBackTip()
	if tipText and On() and (GetTime and GetTime() or 0) < tipUntil then
		return tipText
	end
	return nil
end

local function Decide()
	if not On() then
		why = "switch off (Quiet helpers)"
		return
	end
	if not prevSeen then
		why = "no saved visit for this character yet (first login with MH here)"
		return
	end
	if not gap or gap < AWAY then
		why = ("away %s s, says something from %d s"):format(tostring(gap), AWAY)
		return
	end
	why = ("away %d s: waits until out of a fight and an instance, then one line"):format(gap)
	local sec = gap
	if ns.WhenCalm then
		ns.WhenCalm("forever-welcome-back", function()
			why = ("away %d s: said at %s"):format(sec, date and date("%H:%M") or "?")
			Say(sec)
		end, "welcome back")
	else
		Say(sec)
	end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function()
	local store = type(ns.db) == "table" and ns.db.foreverChars
	local guid = UnitGUID and UnitGUID("player")
	local rec = Readable(guid) and type(store) == "table" and store[guid]
	prevSeen = type(rec) == "table" and tonumber(rec.seen) or nil
	gap = prevSeen and time and (time() - prevSeen) or nil
	-- A moment after the loading screen, so the zone, the quest log and the "Do this now" lists are readable.
	if C_Timer and C_Timer.After then
		C_Timer.After(8, Decide)
	else
		Decide()
	end
end)

--- /mh welcome [show | on | off]
function ns.ForeverWelcomeBackSlash(arg)
	arg = (arg or ""):lower()
	if arg == "on" or arg == "off" then
		ns.SetForeverWelcomeBack(arg == "on")
		print(P .. ns:L(arg == "on" and "FWB_ON" or "FWB_OFF"))
		return
	end
	if arg == "show" then
		Say(gap or AWAY)
		return
	end
	print(P .. ("welcome back: %s"):format(why))
	print(("  switch %s; last visit saved: %s; away: %s s (says something from %d s); tip in Do this now: %s"):format(
		On() and "on" or "off", prevSeen and date and date("%Y-%m-%d %H:%M", prevSeen) or "none", tostring(gap), AWAY,
		ns.ForeverWelcomeBackTip() and "showing" or "no"))
	print("  /mh welcome show = say it now · /mh welcome on|off")
end
