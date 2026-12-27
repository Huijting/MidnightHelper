local _, ns = ...

--[[
	ForeverDungeonQuests.lua — WoW Forever: per dungeon "pick these quests up first": who gives them, where (Show the
	way), and what you already did or have in your log.

	Rob, 21 Nov 2026 (via sparring, verbatim): "ik blijf bij Zygor, Polestar probeer ik later. maar kunnen wij er iets van
	leren / verbeteren" → "2 en 1, doe maar, daarna 3 en 4 :)". This is point 2. Only the IDEA came from looking at other
	addons; the data is our own extraction (tools/build_dungeon_quests.py → ForeverDungeonQuestsData.lua): Zygor's local
	"Dungeon Quests" guides (quest, giver, |goto) + Spoken's `prev`. Nothing from Polestar (GPLv3) or FlowUp (ARR).

	Per quest, for this character (side and class filter first):
	  done    C_QuestLog.IsQuestFlaggedCompleted
	  log     C_QuestLog.GetLogIndexForQuestID
	  inside  picked up inside the dungeon (Zygor's "_Inside the ... Dungeon:_" step)
	  later   Spoken's `prev` is not done yet ("After: …")
	  now     everything else: go and pick it up
	27 Dec 2026: rows from ForeverDungeonQuestsOwn.lua (own rounds, not Zygor) can have `lead` = the dungeon quest this one
	leads to. You do it outside, so it is shown in the list ("Leads to: …") but is no quest of the dungeon itself: not for
	ForeverDungeonForQuest, ForeverDungeonQuestsInLog or the log count at the entrance.
	Two rows with the same English title (Zygor's "|or" variants, e.g. The Glowing Shard 3366/6981) count as one: once
	one is done or in the log, the other is not offered again.
	NOT measured: quest levels (not in the data), Zygor's coordinates in game, and whether every `prev` is the real one.
	`/mh dungeons quests check` prints, per quest of the chosen dungeon, the state and why (a quiet list needs a way to
	see why).
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local S = ns.ForeverStyle
local W, H = 560, 500

local function Data()
	return ns.FOREVER_DUNGEON_QUESTS or {}
end

local function Done(q)
	local f = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted
	if f then
		local ok, v = pcall(f, q)
		return ok and v and true or false
	end
	return false
end

local function InLog(q)
	local f = C_QuestLog and C_QuestLog.GetLogIndexForQuestID
	if f then
		local ok, v = pcall(f, q)
		return ok and v ~= nil and v ~= 0
	end
	return false
end

local requested = {}
--- The client's title (its own language), else the English one from the data.
local function Title(q, fallback)
	local f = C_QuestLog and C_QuestLog.GetTitleForQuestID
	if f then
		local ok, v = pcall(f, q)
		if ok and type(v) == "string" and v ~= "" then
			return v
		end
	end
	if not requested[q] and C_QuestLog and C_QuestLog.RequestLoadQuestByID then
		requested[q] = true
		pcall(C_QuestLog.RequestLoadQuestByID, q)
	end
	return fallback or ("#" .. tostring(q))
end

local function NpcName(e)
	local loc = GetLocale and GetLocale() or "enUS"
	if loc == "esMX" then
		loc = "esES"
	end
	-- npc = the creature id; names are Blizzard's (Wowhead Forever tooltips), English when this language has no own one.
	local all = ns.FOREVER_DUNGEON_QUEST_NPCS or {}
	local t, en = all[loc], all.enUS
	return e.npc and ((t and t[e.npc]) or (en and en[e.npc])) or nil
end

--- A place the map can hold. Zygor has one giver at y = 100.38 (Dark Iron Legacy): the game cannot put a waypoint
--- there, so that row says there is no place instead of claiming an arrow.
local function HasPlace(e)
	return e.m ~= nil and e.x > 0 and e.x < 100 and e.y > 0 and e.y < 100
end

--- MH's own place wins; else, for a giver picked up outside the dungeon, QuestieDB read live (ForeverQuestieDB.lua;
--- Rob, 23 Nov 2026 via sparring: "Ik volg jullie advies weer."). @return m, x, y, fromQuestie, questieName
local function Place(e)
	if HasPlace(e) then
		return e.m, e.x, e.y, false
	end
	if e.npc and not (e.inside or e.item or e.object) and ns.ForeverQuestieNpcPlace then
		local ok, m, x, y, nm = pcall(ns.ForeverQuestieNpcPlace, e.npc)
		if ok and m then
			return m, x, y, true, nm
		end
	end
	return nil
end

--- No place of MH's own, and QuestieDB has the giver only inside an instance (23 Nov 2026, Vorrel's Revenge in Rob's
--- screenshot): then the row belongs under "You get these inside the dungeon", not "no place".
local function QuestieInside(e)
	if HasPlace(e) or e.inside or e.item or e.object or not e.npc or not ns.ForeverQuestieNpcInside then
		return false
	end
	local ok, v = pcall(ns.ForeverQuestieNpcInside, e.npc)
	return ok and v == true
end

local function ZoneName(id)
	if C_Map and C_Map.GetMapInfo then
		local ok, info = pcall(C_Map.GetMapInfo, id)
		if ok and info and info.name then
			return info.name
		end
	end
	return "#" .. tostring(id)
end

local function ItemName(id)
	local f = (C_Item and C_Item.GetItemNameByID) or GetItemInfo
	if f then
		local ok, v = pcall(f, id)
		if ok and type(v) == "string" and v ~= "" then
			return v
		end
	end
	return "#" .. tostring(id)
end

--- The dungeon's name as the overview shows it (client name + wing), from ForeverDungeons.lua.
local function DungeonName(key)
	if ns.ForeverDungeonList then
		local ok, l = pcall(ns.ForeverDungeonList)
		for _, d in ipairs(ok and l or {}) do
			if d.key == key then
				return d.name
			end
		end
	end
	return key
end

local function ForMe(e, side, class)
	if e.side and side and e.side ~= side then
		return false
	end
	if e.classes then
		for _, c in ipairs(e.classes) do
			if c == class then
				return true
			end
		end
		return false
	end
	return true
end

--- Every quest of this dungeon for this character, with its state. Returns the list and the counts.
local function Collect(key)
	local list = Data()[key]
	local side = UnitFactionGroup and UnitFactionGroup("player")
	local class = UnitClass and select(2, UnitClass("player"))
	local out, n = {}, { now = 0, log = 0, inside = 0, later = 0, done = 0, total = 0 }
	if not list then
		return out, n, false
	end
	-- 23 Nov 2026 (Rob via sparring: "En glowing, ja,"): an "or" pair = same title, same giver, same quest before it (The
	-- Glowing Shard 3366/6981). It shows ONE row, also before you have either. A chain with one title (Hidden Enemies,
	-- The Defias Brotherhood: each step has the one before as `prev`) is not a pair and keeps every row. GEMETEN on the
	-- data that day: 2 such pairs (WC The Glowing Shard, BRD A Taste of Flame). `taken` used to key on the title alone,
	-- which hid the later steps of such a chain once its first step was done; it keys on the pair now.
	local function PairKey(e)
		return (e.en or tostring(e.q)) .. "|" .. tostring(e.npc) .. "|" .. tostring(e.prev)
	end
	local taken = {} -- pair → done or in the log (one of the "|or" variants)
	for _, e in ipairs(list) do
		if ForMe(e, side, class) and (Done(e.q) or InLog(e.q)) then
			taken[PairKey(e)] = true
		end
	end
	-- 23 Nov 2026 (Rob via sparring: "En nightmares, ja,"): the quest before it counts as done when its "or" variant is
	-- done. In Nightmares (3369) names 6981 as prev; a player who did The Glowing Shard 3366 waited for ever. Code, not
	-- data: ForeverDungeonQuestsData.lua is generated.
	local function PrevDone(pq)
		if Done(pq) then
			return true
		end
		local pe
		for _, x in ipairs(list) do
			if x.q == pq then
				pe = x
				break
			end
		end
		if not pe then
			return false
		end
		local k = PairKey(pe)
		for _, x in ipairs(list) do
			if x.q ~= pq and PairKey(x) == k and Done(x.q) then
				return true
			end
		end
		return false
	end
	local shown = {} -- pair → the quest already listed
	for _, e in ipairs(list) do
		if ForMe(e, side, class) then
			local st, why
			local pairKey = PairKey(e)
			if shown[pairKey] and not taken[pairKey] then
				st, why = nil, ("same title, giver and quest before it as %d: shown once"):format(shown[pairKey])
			elseif Done(e.q) then
				st, why = "done", "IsQuestFlaggedCompleted"
			elseif InLog(e.q) then
				st, why = "log", "in the quest log"
			elseif taken[pairKey] then
				st, why = nil, "a variant (same title, giver and quest before it) is done or in the log"
			elseif e.inside then
				st, why = "inside", "picked up inside the dungeon"
			elseif QuestieInside(e) then
				st, why = "inside", "QuestieDB: the giver stands inside an instance"
			elseif e.prev and not PrevDone(e.prev) then
				st, why = "later", ("prev %d not done"):format(e.prev)
			else
				st, why = "now", e.prev and ("prev %d done"):format(e.prev) or "no quest before it"
			end
			if st then
				n[st] = n[st] + 1
				n.total = n.total + 1
				shown[pairKey] = shown[pairKey] or e.q
			end
			out[#out + 1] = { e = e, st = st, why = why, prevOk = not e.prev or PrevDone(e.prev) }
		end
	end
	return out, n, true
end

--- 1 Dec 2026 (Polestar idea 4, Rob via Sparring 01-12, verbatim: "4 en 1+2 ja"; only the IDEA, Polestar is GPLv3 —
--- no code, text or data from it): the quests of this dungeon (instance map id; Scarlet Monastery's wings share one)
--- that are in YOUR quest log, each with its objectives as the client gives them (C_QuestLog.GetQuestObjectives: text
--- + finished). Only quests MH's own list knows (ForeverDungeonQuestsData.lua); a quest outside it is not guessed in.
--- @return { { q, title, objs = { { text, done } } } }
function ns.ForeverDungeonQuestsInLog(map)
	local out, seen = {}, {}
	if not map then
		return out
	end
	local side = UnitFactionGroup and UnitFactionGroup("player")
	local class = UnitClass and select(2, UnitClass("player"))
	for _, d in ipairs(ns.FOREVER_DUNGEONS or {}) do
		if d.map == map then
			for _, e in ipairs(Data()[d.key] or {}) do
				if not e.lead and not seen[e.q] and ForMe(e, side, class) and InLog(e.q) then
					seen[e.q] = true
					local objs = {}
					if C_QuestLog and C_QuestLog.GetQuestObjectives then
						local ok, list = pcall(C_QuestLog.GetQuestObjectives, e.q)
						for _, o in ipairs(ok and type(list) == "table" and list or {}) do
							if type(o) == "table" and type(o.text) == "string" and o.text ~= "" then
								objs[#objs + 1] = { text = o.text, done = o.finished and true or false }
							end
						end
					end
					out[#out + 1] = { q = e.q, title = Title(e.q, e.en), objs = objs }
				end
			end
		end
	end
	return out
end

--- 11 Dec 2026 (Rob via Sparring 11-12: "Slaying the Beast en de Power of Destroy. Dat zijn toevallig Dungeon Quest. ...
--- misschien dat we dat kunnen checken en dat ook erbij kunnen vermelden, in plaats van MH weet geen plek voor deze
--- quest."): is quest q one of MH's own dungeon quests? @return the dungeon's row from ns.ForeverDungeonList() (name,
--- zone, map/x/y = the entrance, go) or nil. Only MH's own list (ForeverDungeonQuestsData.lua); the first dungeon wins
--- when a quest sits in more than one list (Scarlet Monastery's wings).
local questDungeon -- q -> dungeon key, built once
function ns.ForeverDungeonForQuest(q)
	if not q then
		return nil
	end
	if not questDungeon then
		questDungeon = {}
		for _, d in ipairs(ns.FOREVER_DUNGEONS or {}) do
			for _, e in ipairs(Data()[d.key] or {}) do
				if not e.lead then
					questDungeon[e.q] = questDungeon[e.q] or d.key
				end
			end
		end
	end
	local key = questDungeon[q]
	if not (key and ns.ForeverDungeonList) then
		return nil
	end
	local ok, list = pcall(ns.ForeverDungeonList)
	for _, row in ipairs(ok and type(list) == "table" and list or {}) do
		if row.key == key then
			return row
		end
	end
	return nil
end

--- For the overview's dungeon row: how many to pick up now (nil when there is no quest list for this dungeon).
function ns.ForeverDungeonQuestCounts(key)
	local _, n, has = Collect(key)
	if not has or n.total == 0 then
		return nil
	end
	return n
end

--- 23 Dec 2026 (ForeverDungeonEntrance.lua): what is left for this dungeon that you can do now. log = in your log and not
--- finished, now = to pick up, inside = you get it inside. Left out: ready (finished, only to hand in), level (QuestieDB
--- says you are too low), later (chain). unknown = to pick up or inside, but MH cannot see its level.
function ns.ForeverDungeonQuestsLeft(key)
	local n = { log = 0, now = 0, inside = 0, ready = 0, level = 0, later = 0, unknown = 0 }
	local mine = UnitLevel and UnitLevel("player") or 1
	for _, it in ipairs((Collect(key))) do
		local st = it.st
		if st == "log" then
			local f = C_QuestLog and C_QuestLog.IsComplete
			local ok, fin = pcall(f or function() end, it.e.q)
			st = ok and fin == true and "ready" or "log"
			if it.e.lead then
				st = nil -- done outside, not in this dungeon
			end
		elseif st == "inside" and not it.prevOk then
			st = "later"
		end
		if st == "now" or st == "inside" then
			local min = ns.ForeverQuestieMinLevel and ns.ForeverQuestieMinLevel(it.e.q) or it.e.min
			if min and min > mine then
				st = "level"
			elseif not min then
				n.unknown = n.unknown + 1
			end
		end
		if n[st or ""] then
			n[st] = n[st] + 1
		end
	end
	return n
end

local function GoTo(e)
	local m, x, y, qdb, qname = Place(e)
	if not m then
		return false
	end
	if not (ns.SetBlizzardUserWaypoint and ns.SetBlizzardUserWaypoint(m, x, y)) then
		if not ns._mhWaypointYielded then -- the Forever Leveling Guide steers: Core already said why
			print(PREFIX .. ns:L("FVEND_NO_WAYPOINT"))
		end
		return false
	end
	local who = NpcName(e) or qname or ZoneName(m)
	ns.lastTarget = { mapID = m, x = x, y = y, name = who, via = "/mh dungeons quests", arriveYards = 15 }
	ns._mhRouteOwner = "waypoint"
	print(PREFIX .. ns:L("FDQ_ARROW_FMT"):format(who, ZoneName(m), Title(e.q, e.en)) .. (qdb and " (QuestieDB)" or ""))
	return true
end

-- 30 Nov 2026 (Rob via Sparring: "ja", the same as the class quests in klus 11): after "Show the way" on a quest of a
-- dungeon's list, the arrow FOLLOWS the list: once that quest is picked up (in the log or done), it points at the next
-- quest to pick up now (list order, with a place). It stops when none is left, when another route took the arrow
-- (ns.lastTarget from someone else; ns.lastTarget nil alone does NOT stop it: the arrow lets go on arrival), or the next
-- has no place. In a fight it waits. ns.db.fdqFollow = the last decision, for /mh dungeons quests check.
local follow -- { key = dungeon key, q = quest id we point at }
local function FollowWhy(t)
	if type(ns.db) == "table" then
		ns.db.fdqFollow = t
	end
end

function ns.ForeverDungeonQuestGo(e, key)
	local ok = GoTo(e)
	follow = (ok and key) and { key = key, q = e.q } or nil
	FollowWhy(follow and ("following %s from quest %d"):format(key, e.q) or "not following: no arrow set")
	return ok
end

--- After quest events: on to the next quest to pick up, when the one we point at is taken.
local function FollowNext()
	if not follow then
		return
	end
	local lt = ns.lastTarget
	if lt and lt.via ~= "/mh dungeons quests" then
		follow = nil
		FollowWhy("stopped: another route took the arrow (" .. tostring(lt.via) .. ")")
		return
	end
	local list = Collect(follow.key)
	local cur, nextE
	for _, it in ipairs(list or {}) do
		if it.e.q == follow.q then
			cur = it
		end
		if not nextE and it.st == "now" and Place(it.e) then
			nextE = it.e
		end
	end
	if cur and cur.st == "now" then
		return -- not picked up yet: keep pointing
	end
	if not nextE then
		FollowWhy(("stopped: nothing left to pick up for %s"):format(follow.key))
		follow = nil
		if lt and lt.via == "/mh dungeons quests" then
			ns.lastTarget = nil
			if ns._mhRouteOwner == "waypoint" then
				ns._mhRouteOwner = nil
			end
		end
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		FollowWhy(("waiting: in combat (next quest %d)"):format(nextE.q))
		return
	end
	if GoTo(nextE) then
		follow.q = nextE.q
		FollowWhy(("moved on to quest %d"):format(nextE.q))
	else
		follow = nil
		FollowWhy(("stopped: could not set the arrow for quest %d"):format(nextE.q))
	end
end
ns.ForeverDungeonQuestFollow = FollowNext -- for the scratch test

--- A quest's title when only its id is known: the English one of this dungeon's list is the fallback.
local function TitleOf(q, key)
	local en
	for _, x in ipairs(Data()[key] or {}) do
		if x.q == q then
			en = x.en
		end
	end
	return Title(q, en)
end

--- The second line of a row: who and where, or why there is no place.
local function WhereBase(it)
	local e = it.e
	if it.st == "later" then
		return ns:L("FDQ_AFTER_FMT"):format(TitleOf(e.prev, it.key))
	end
	local who = NpcName(e)
	if e.inside then
		return who and ns:L("FDQ_INSIDE_FMT"):format(who) or ns:L("FDQ_SEC_INSIDE")
	end
	if it.st == "inside" then -- inside according to QuestieDB (Collect)
		return (who and ns:L("FDQ_INSIDE_FMT"):format(who) or ns:L("FDQ_SEC_INSIDE")) .. " (QuestieDB)"
	end
	local first
	if e.item then
		first = ns:L("FDQ_FROM_ITEM_FMT"):format(ItemName(e.item))
	elseif e.object then
		first = ns:L("FDQ_FROM_OBJECT")
	else
		first = who
	end
	local m, _, _, qdb, qname = Place(e)
	if m then
		first = first or qname
		local zone = ZoneName(m) .. (qdb and " (QuestieDB)" or "")
		return first and ("%s · %s"):format(first, zone) or zone
	end
	return first and (first .. " · " .. ns:L("FDQ_NO_PLACE")) or ns:L("FDQ_NO_PLACE")
end

local function Where(it)
	local s = WhereBase(it)
	if it.e.lead then
		s = s .. " · " .. ns:L("FDQ_LEAD_FMT"):format(TitleOf(it.e.lead, it.key))
	end
	return s
end
ns.ForeverDungeonQuestWhere = Where -- for the scratch test

--------------------------------------------------------------------------------
-- Window (Shift+scroll and Escape via RegisterMidnightDialogPopup)
--------------------------------------------------------------------------------
local win, shownKey, Fill = nil, nil, nil
local ROW_GAP = 4
local COLORS = { now = "|cff7fff7f", log = "|cffffd100", inside = "|cff9fc5ff", later = "|cff9d9d9d" }
local SECTIONS = { { "now", "FDQ_SEC_NOW" }, { "log", "FDQ_SEC_LOG" }, { "inside", "FDQ_SEC_INSIDE" },
	{ "later", "FDQ_SEC_LATER" } }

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
	r.sub:SetPoint("TOPLEFT", r.text, "BOTTOMLEFT", 0, -2)
	r.sub:SetJustifyH("LEFT")
	r.sub:SetJustifyV("TOP")
	r.go = CreateFrame("Button", nil, r, "UIPanelButtonTemplate")
	r.go:SetSize(70, 20)
	r.go:SetPoint("TOPRIGHT", 0, 0)
	r.go:SetScript("OnClick", function(self)
		if self.e then
			ns.ForeverDungeonQuestGo(self.e, self.key)
		end
	end)
	r.go:SetScript("OnEnter", function(self)
		local e = self.e
		local m, x, y, qdb = nil, nil, nil, false
		if e then
			m, x, y, qdb = Place(e)
		end
		if not (m and GameTooltip) then
			return
		end
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetText(Title(e.q, e.en))
		GameTooltip:AddLine(("%s, %.1f, %.1f%s"):format(ZoneName(m), x, y, qdb and " (QuestieDB)" or ""), 1, 1, 1)
		if ns.ForeverTravelSentence then
			local ok, s = pcall(ns.ForeverTravelSentence, m, x, y)
			if ok and type(s) == "string" and s ~= "" then
				GameTooltip:AddLine(s, 0.8, 0.8, 0.8, true)
			end
		end
		GameTooltip:Show()
	end)
	r.go:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	f.rows[i] = r
	return r
end

--[[ 14 Dec 2026 — idea 5 of 9 (Rob via Sparring 14-12, verbatim: "Ehm, alle 9"; only the IDEA, from another Forever
	addon — no code). A button offers this dungeon's quests from YOUR log to the group. API names are candidates (seen
	in other addons, not proof): select the quest (C_QuestLog.SetSelectedQuest(questID), else the classic
	SelectQuestLogEntry(index)), then QuestLogPushQuest(). Whether a quest can be shared: C_QuestLog.IsPushableQuest(q),
	else GetQuestLogPushable() after selecting; unknown = try it, the game says no itself. One quest per SHARE_GAP
	seconds (AFGELEID: the game may refuse rapid pushes). `/mh dungeons quests check` prints the decision and reason. ]]
local SHARE_GAP = 1.5

--- What the share button would do: { list = { {q, title} }, api = bool, group = bool, why = text }.
local function ShareState(key)
	local st = { list = {} }
	st.api = type(QuestLogPushQuest) == "function"
		and ((C_QuestLog and C_QuestLog.SetSelectedQuest) or SelectQuestLogEntry) ~= nil
	st.group = (IsInGroup and IsInGroup()) or false
	local list = Collect(key)
	for _, it in ipairs(list or {}) do
		if it.st == "log" and InLog(it.e.q) then
			local q, ok, push = it.e.q, true, nil
			if C_QuestLog and C_QuestLog.IsPushableQuest then
				ok, push = pcall(C_QuestLog.IsPushableQuest, q)
			end
			if not (ok and push == false) then
				st.list[#st.list + 1] = { q = q, title = Title(q, it.e.en) }
			end
		end
	end
	st.why = (not st.api and "no share API in this client") or (not st.group and "not in a group")
		or (#st.list == 0 and "none of this dungeon's quests in your log (or none shareable)") or "ready"
	return st
end

local function PushOne(q)
	if C_QuestLog and C_QuestLog.SetSelectedQuest then
		pcall(C_QuestLog.SetSelectedQuest, q)
	elseif SelectQuestLogEntry and C_QuestLog and C_QuestLog.GetLogIndexForQuestID then
		local ok, idx = pcall(C_QuestLog.GetLogIndexForQuestID, q)
		if ok and idx then
			pcall(SelectQuestLogEntry, idx)
		end
	end
	pcall(QuestLogPushQuest)
end

local function ShareNow(key)
	local st = ShareState(key)
	if st.why ~= "ready" then
		print(PREFIX .. (st.api and ns:L("FDQ_SHARE_NOGROUP") or ns:L("FDQ_SHARE_NOAPI")))
		return
	end
	for i, e in ipairs(st.list) do
		C_Timer.After((i - 1) * SHARE_GAP, function()
			PushOne(e.q)
		end)
	end
	print(PREFIX .. ns:L("FDQ_SHARE_SENT_FMT"):format(#st.list))
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverDungeonQuests", UIParent, "BackdropTemplate")
	f:SetSize(W, H)
	f:SetPoint("CENTER", 40, 20)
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
	f.head = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.head:SetPoint("TOPLEFT", 20, -42)
	f.head:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.head:SetJustifyH("LEFT")
	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 20, -64)
	scroll:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -36, 44)
	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(W - 60, 10)
	scroll:SetScrollChild(child)
	f.scroll, f.child = scroll, child
	f.note = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.note:SetPoint("BOTTOMLEFT", 20, 12)
	f.note:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.note:SetJustifyH("LEFT")
	-- 14 Dec 2026, idea 5: share button (bottom right). Shown when this dungeon has quests in your log; greyed out with
	-- the reason in its tooltip when you are not in a group (the explanation sits on the button, not in chat).
	local share = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	share:SetSize(180, 22)
	share:SetPoint("BOTTOMRIGHT", -24, 8)
	share:SetMotionScriptsWhileDisabled(true)
	share:SetScript("OnClick", function()
		if shownKey then
			ShareNow(shownKey)
		end
	end)
	share:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		local st = self.st
		if st and not st.api then
			GameTooltip:SetText(ns:L("FDQ_SHARE_NOAPI"), 1, 1, 1, 1, true)
		elseif st and not st.group then
			GameTooltip:SetText(ns:L("FDQ_SHARE_NOGROUP"), 1, 1, 1, 1, true)
		else
			GameTooltip:SetText(ns:L("FDQ_SHARE_TIP"), 1, 1, 1, 1, true)
			for _, e in ipairs(st and st.list or {}) do
				GameTooltip:AddLine("- " .. e.title, 0.9, 0.9, 0.9)
			end
		end
		GameTooltip:Show()
	end)
	share:SetScript("OnLeave", GameTooltip_Hide)
	share:Hide()
	f.share = share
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

Fill = function()
	local f = win
	if not (f and f:IsShown() and shownKey) then
		return
	end
	local key = shownKey
	f.title:SetText(ns:L("FDQ_TITLE_FMT"):format(DungeonName(key)))
	local list, n, has = Collect(key)
	f.note:SetText(ns:L("FDQ_NOTE"))
	local sst = ShareState(key)
	f.share.st = sst
	if #sst.list > 0 then
		f.share:SetText(ns:L("FDQ_SHARE_FMT"):format(#sst.list))
		f.share:SetEnabled(sst.why == "ready")
		f.share:Show()
		f.note:SetPoint("RIGHT", f, "RIGHT", -212, 0)
	else
		f.share:Hide()
		f.note:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	end
	local width = W - 60
	local textW = width - 80
	local y, i = 0, 0
	f.secs = f.secs or {}
	local nsec = 0
	if not has or n.total == 0 then
		f.head:SetText(ns:L("FDQ_NONE"))
	else
		f.head:SetText(ns:L("FDQ_DONE_FMT"):format(n.done, n.total))
		for _, sec in ipairs(SECTIONS) do
			local st = sec[1]
			if n[st] > 0 then
				nsec = nsec + 1
				local h = f.secs[nsec]
				if not h then
					h = f.child:CreateFontString(nil, "OVERLAY", "GameFontNormal")
					h:SetJustifyH("LEFT")
					f.secs[nsec] = h
					f._mhNewFs = true
				end
				h:ClearAllPoints()
				h:SetPoint("TOPLEFT", f.child, "TOPLEFT", 0, -y)
				h:SetWidth(width)
				h:SetText(("%s (%d)"):format(ns:L(sec[2]), n[st]))
				h:Show()
				y = y + math.max(14, h:GetStringHeight() or 14) + 6
				for _, it in ipairs(list) do
					if it.st == st then
						it.key = key
						i = i + 1
						local r = Row(f, i)
						local e = it.e
						r.text:SetWidth(textW)
						r.sub:SetWidth(textW)
						local tag = e.classes and (" |cff9d9d9d(" .. ns:L("FDQ_CLASS") .. ")|r") or ""
						r.text:SetText((COLORS[st] or "") .. Title(e.q, e.en) .. "|r" .. tag)
						r.sub:SetText(Where(it))
						if st == "now" and Place(e) then
							r.go.e, r.go.key = e, key
							r.go:SetText(ns:L("FOV_GO_SHORT"))
							r.go:Show()
						else
							r.go.e = nil
							r.go:Hide()
						end
						local rh = (r.text:GetStringHeight() or 14) + 2 + (r.sub:GetStringHeight() or 12)
						rh = math.max(rh, r.go:IsShown() and 22 or 0)
						r:ClearAllPoints()
						r:SetPoint("TOPLEFT", f.child, "TOPLEFT", 8, -y)
						r:SetSize(width - 8, rh)
						r:Show()
						y = y + rh + ROW_GAP
					end
				end
				y = y + 6
			end
		end
	end
	for k = nsec + 1, #f.secs do
		f.secs[k]:Hide()
	end
	for k = i + 1, #(f.rows or {}) do
		f.rows[k]:Hide()
	end
	f.child:SetHeight(math.max(10, y))
	-- New strings this fill: give them the Forever skin font now and lay out once more (same as the boss guide).
	if f._mhNewFs and not f._mhRefill and S and S.SkinWindow then
		f._mhNewFs = nil
		f._mhRefill = true
		S.SkinWindow(f, f.title)
		Fill()
		f._mhRefill = nil
		return
	end
	f._mhNewFs = nil
end

--- Open the quest list of one dungeon (key from ForeverDungeons.lua).
function ns.ShowForeverDungeonQuests(key)
	local f = Build()
	if f:IsShown() and shownKey == key then
		f:Hide()
		return
	end
	if shownKey ~= key then
		f.scroll:SetVerticalScroll(0)
	end
	shownKey = key
	f:Show()
	Fill()
	if C_Timer and C_Timer.After then
		-- The skin's late pass (ForeverStyle.lua SkinOnShow: 0.1 s) sets fonts again; measure once more after it.
		C_Timer.After(0.25, function()
			if win and win:IsShown() then
				Fill()
			end
		end)
	end
end

-- Quest titles arrive late, the log changes, a quest is handed in: refill an open window (at most every 0.5 s).
local ev = CreateFrame("Frame")
local pending = false
local function Later()
	-- 30 Nov 2026: also when the window is closed, while the arrow follows a list (FollowNext)
	if pending or not ((win and win:IsShown()) or follow) then
		return
	end
	pending = true
	C_Timer.After(0.5, function()
		pending = false
		if win and win:IsShown() then
			Fill()
		end
		pcall(FollowNext)
	end)
end
for _, e in ipairs({ "QUEST_DATA_LOAD_RESULT", "QUEST_LOG_UPDATE", "QUEST_TURNED_IN", "QUEST_ACCEPTED",
	"PLAYER_REGEN_ENABLED" }) do
	pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", Later)

--- /mh dungeons quests [key|check [key]]: open, or print what MH decides per quest and why.
function ns.ForeverDungeonQuestsSlash(arg)
	arg = (arg or ""):lower()
	local check = arg:match("^check") ~= nil
	local key = (arg:gsub("^check%s*", "")):upper()
	if key == "" then
		-- The dungeon you stand in, else the first that fits your level and has quests.
		local here = ns.ForeverCurrentDungeonMap and ns.ForeverCurrentDungeonMap()
		local ok, l = false, nil
		if ns.ForeverDungeonList then
			ok, l = pcall(ns.ForeverDungeonList)
		end
		for _, d in ipairs(ok and l or {}) do
			if Data()[d.key] and ((here and d.instance == here) or (not here and (d.state == "fit" or d.state == "near"))) then
				key = d.key
				break
			end
		end
	end
	if key == "" or not Data()[key] then
		local keys = {}
		for k in pairs(Data()) do
			keys[#keys + 1] = k
		end
		table.sort(keys)
		print(PREFIX .. ("dungeon quests: no dungeon chosen or no list for %q. Keys: %s"):format(key, table.concat(keys, " ")))
		return
	end
	if not check then
		ns.ShowForeverDungeonQuests(key)
		return
	end
	local list, n = Collect(key)
	local side = UnitFactionGroup and UnitFactionGroup("player")
	local class = UnitClass and select(2, UnitClass("player"))
	print(PREFIX .. ("dungeon quests %s (%s): %d in the data, %d for you (%s, %s): now %d, log %d, inside %d, later %d, done %d")
		:format(key, DungeonName(key), #Data()[key], n.total, tostring(side), tostring(class), n.now, n.log, n.inside, n.later,
			n.done))
	for _, it in ipairs(list) do
		local e = it.e
		print(("  %s %d %s: %s%s%s"):format(it.st or "skip", e.q, Title(e.q, e.en), it.why,
			e.lead and (" · outside, leads to %d"):format(e.lead) or "",
			e.m and (" · map %d %.1f,%.1f"):format(e.m, e.x, e.y) or ""))
	end
	-- 14 Dec 2026, idea 5: the share button's decision and reason
	local sst = ShareState(key)
	print(("  share: %s (%d quest(s); push API %s, IsPushableQuest %s, in group %s)"):format(sst.why, #sst.list,
		tostring(sst.api), tostring(C_QuestLog and C_QuestLog.IsPushableQuest ~= nil), tostring(sst.group)))
	-- 30 Nov 2026: does the arrow follow the list, and why not
	print("  follow: " .. tostring(type(ns.db) == "table" and ns.db.fdqFollow or "never started (press Show the way)"))
end
