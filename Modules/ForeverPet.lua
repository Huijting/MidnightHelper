local _, ns = ...

--[[
	ForeverPet.lua — the hunter's pet in "Do this now" (WoW Forever), step 1.

	Rob, 10 Dec 2026, via Sparring 10-12 (verbatim): "Het ontwerp voor Pussy hier wil ik ook graag in 5.18.5 hebben."
	("Pussy" = Poesie, his cat; dictated with Willow.) Design by Sparring 10-12 (docs/NEXT_SESSION.md, 🐾 block).

	Step 1: a line in Do this now with the pet's name, level, XP and free training points. And /mh pet: the decision
	and its reason, plus the measurement — Rob's /mh pet (10 Dec): IsPlayerSpell answers for the teach spells the
	hunter has, IsSpellKnown only for 5149. Step 2 (below ForeverPetLine): what can be taught NOW, else the next step.

	Measured (GEMETEN):
	- Beast Training = spell 5149 (SpellName, Forever build 71346). TRAINING_POINTS_LABEL = "Training Points"
	  (GlobalStrings 71346): the client's own word, so every language shows its client's term.
	- The 155 teach spells below: SkillLineAbility SkillLine=261, Forever build 71346 (gamedata).
	- API names from the design (wow-ui-source forever 71346, read by Sparring): GetPetExperience(),
	  C_PetInfo.GetPetTrainingPoints() (total, used), UNIT_PET_EXPERIENCE, UNIT_PET_TRAINING_POINTS. Every call is
	  guarded: what the client does not answer is printed by /mh pet, never guessed.
]]

if not ns.IS_FOREVER then
	return
end

local BEAST_TRAINING = 5149

-- SkillLineAbility SkillLine=261 (Beast Training), Forever 71346: the "teach" spells, one per pet ability rank.
local TEACH = {
	5149, 1853, 14922, 14923, 14924, 14925, 14926, 14927, 4195, 4196, 4197, 4198, 4199, 4200, 4201, 4202, 5048, 1748,
	1749, 1750, 1751, 16698, 1747, 2980, 2981, 2982, 3667, 2975, 2976, 2977, 3666, 17254, 17262, 17263, 17264, 17265,
	17266, 17267, 17268, 23100, 23111, 23112, 23163, 23166, 23167, 23146, 23149, 23150, 24424, 24440, 24441, 24451,
	24454, 24455, 24475, 24477, 24476, 24478, 24463, 24464, 24495, 24508, 24509, 24510, 24494, 24511, 24512, 24513,
	24490, 24514, 24515, 24516, 24547, 24556, 24557, 24558, 24559, 24560, 24561, 24562, 24580, 24581, 24582, 24584,
	24588, 24589, 24599, 24609, 24608, 24607, 24631, 24632, 5049, 24641, 24845, 25013, 25014, 25015, 25016, 25017,
	25077, 7370, 26065, 26094, 26184, 26185, 26186, 26189, 26190, 26202, 28343, 444680, 444682, 1264456, 1264727,
	1264729, 1264730, 1264731, 1264732, 1264745, 1264749, 1264750, 1264751, 1264752, 1264937, 1264939, 1264970,
	1264971, 1264972, 1265043, 1265045, 1265046, 1265047, 1265048, 1265059, 1265060, 1265061, 1265062, 1265064,
	1265831, 1265833, 1265834, 1265835, 1265836, 1265887, 1265888, 1265890, 1265891, 1265892, 1265907, 1265908,
	1265909, 1265913, 1265911, 1310617,
}

local function SpellName(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and type(n) == "string" then
			return n
		end
	end
	if GetSpellInfo then
		local ok, n = pcall(GetSpellInfo, id)
		if ok and type(n) == "string" then
			return n
		end
	end
	return nil
end

--- What the client says about the pet. Every field nil when the client does not answer; `why` says what is missing.
local function PetState()
	local s = {}
	if select(2, UnitClass("player")) ~= "HUNTER" then
		s.why = "not a hunter"
		return s
	end
	if not (UnitExists and UnitExists("pet")) then
		s.why = "no pet out"
		return s
	end
	if UnitIsDead and UnitIsDead("pet") then
		s.why = "pet is dead"
		return s
	end
	s.name = UnitName and UnitName("pet")
	s.level = UnitLevel and UnitLevel("pet")
	if GetPetExperience then
		local ok, cur, nxt = pcall(GetPetExperience)
		if ok then
			s.xp, s.xpNext = cur, nxt
		end
	end
	local tp = (C_PetInfo and C_PetInfo.GetPetTrainingPoints) or GetPetTrainingPoints
	if tp then
		local ok, total, used = pcall(tp)
		if ok and type(total) == "number" and type(used) == "number" then
			s.tpTotal, s.tpUsed = total, used
			s.tpFree = total - used
		end
		s.tpApi = (C_PetInfo and C_PetInfo.GetPetTrainingPoints) and "C_PetInfo.GetPetTrainingPoints" or "GetPetTrainingPoints"
	else
		s.tpApi = "none"
	end
	return s
end

--[[ Step 2 (10 Dec 2026). Rob, Beast Training window empty with 52 points left: "Er staat nu bij 'Doe dit nu' dat ik
	ze moet besteden met Beast Training, terwijl er niks te trainen valt." So free points alone are no reason any more.
	Sparring 10-12: "kan nu aanleren: X rang R (N TP)" only when it is really teachable; otherwise the next step (pet
	trainer at pet level N, or taming). Data: Modules/ForeverPetData.lua (tools/forever_petdata.py, Blizzard DB2).

	"Teachable now" = the hunter has the teach spell (IsPlayerSpell — measured in Rob's /mh pet: yes for exactly the
	ranks he has), the pet's level is high enough, its family can learn it, and the pet does not have that rank yet.
	What the pet already has comes from, in this order:
	  1. the Beast Training window itself, last time it was open (how many rows were "available"), as long as nothing
	     changed since (pet level, points used, the hunter's teach spells) — the client's own answer;
	  2. IsSpellKnown(petSpell, true), but only when it says yes for at least one pet spell (a positive control: an
	     API that says no to everything proves nothing);
	  3. otherwise unknown: then MH says nothing about "teach now" and only shows what the hunter still has to get. ]]

local function FamilyId()
	if not UnitCreatureFamily then
		return nil
	end
	local ok, name, id = pcall(UnitCreatureFamily, "pet")
	if ok and type(id) == "number" and id > 0 then
		return id
	end
	if ok and type(name) == "string" and ns.FOREVER_PET_FAMILY_BY_NAME then
		return ns.FOREVER_PET_FAMILY_BY_NAME[name]
	end
	return nil
end

local function FamilyOk(row, fam)
	if not row.fam then
		return true
	end
	if not fam then
		return false -- unknown family: never offer a family-only ability
	end
	for _, f in ipairs(row.fam) do
		if f == fam then
			return true
		end
	end
	return false
end

local function HunterHas(id)
	if not IsPlayerSpell then
		return false
	end
	local ok, k = pcall(IsPlayerSpell, id)
	return ok and k and true or false
end

--- How many teach spells the hunter has (part of the "nothing changed since the window was open" check).
local function HunterTeachCount()
	local n = 0
	for _, r in ipairs(ns.FOREVER_PET_TEACH or {}) do
		if HunterHas(r.t) then
			n = n + 1
		end
	end
	return n
end

--- Does the pet know this pet spell? true / false, or nil when the client gives no usable answer (see 2. above).
-- Checked on every call (about 100 cheap calls): a pet that was just called may not have its spells yet.
local function PetApiWorks()
	if not IsSpellKnown then
		return false
	end
	for _, r in ipairs(ns.FOREVER_PET_TEACH or {}) do
		local ok, k = pcall(IsSpellKnown, r.p, true)
		if ok and k then
			return true
		end
	end
	return false
end

local function PetKnows(petSpell, works)
	if not works then
		return nil
	end
	local ok, k = pcall(IsSpellKnown, petSpell, true)
	return ok and k and true or false
end

local function RankText(row)
	local sub
	if C_Spell and C_Spell.GetSpellSubtext then
		local ok, s = pcall(C_Spell.GetSpellSubtext, row.t)
		if ok and type(s) == "string" and s ~= "" then
			sub = s
		end
	end
	if not sub and GetSpellSubtext then
		local ok, s = pcall(GetSpellSubtext, row.t)
		if ok and type(s) == "string" and s ~= "" then
			sub = s
		end
	end
	local name = SpellName(row.p) or row.name
	if sub then
		return ("%s (%s)"):format(name, sub)
	end
	return ("%s %d"):format(name, row.rank)
end

-- The Beast Training window, remembered per pet (name), with the state it was read in.
local function Remembered(s)
	local w = ns.db and ns.db.foreverPetWindow and s.name and ns.db.foreverPetWindow[s.name]
	if not w then
		return nil, "the Beast Training window was not opened for this pet yet"
	end
	if w.level ~= s.level or w.used ~= s.tpUsed or w.teach ~= HunterTeachCount() then
		return nil, ("changed since the window was open (pet level %s->%s, points used %s->%s, teach spells %s->%s)")
			:format(tostring(w.level), tostring(s.level), tostring(w.used), tostring(s.tpUsed), tostring(w.teach),
				tostring(HunterTeachCount()))
	end
	return w
end

--- Everything the line needs: what can be taught now, what the pet trainer has, what taming gives.
local function Plan(s)
	local plan = { teach = {}, trainerNow = {}, trainerNext = {}, tame = {}, nextLevel = nil }
	local fam = FamilyId()
	plan.fam = fam
	local rows = ns.FOREVER_PET_TEACH or {}
	-- Per ability (pet-spell name): the highest rank the hunter has, and the first rank above it.
	local best, nextUp = {}, {}
	for _, r in ipairs(rows) do
		if FamilyOk(r, fam) then
			if HunterHas(r.t) then
				if not best[r.name] or r.rank > best[r.name].rank then
					best[r.name] = r
				end
			end
		end
	end
	for _, r in ipairs(rows) do
		if FamilyOk(r, fam) and not HunterHas(r.t) then
			local b = best[r.name]
			if (not b or r.rank > b.rank) and (not nextUp[r.name] or r.rank < nextUp[r.name].rank) then
				nextUp[r.name] = r
			end
		end
	end
	-- 1. Teach now: the highest rank the hunter has and the pet's level allows, the pet does not know, points enough.
	-- 10 Dec 2026 (Rob's screenshot after opening Beast Training once): the window route said "Teach now: Cower (0 TP),
	-- Great Stamina (0 TP), Great Stamina (0 TP)" while Poessie knew all of it. MEASURED in his SV: the saved window had
	-- 7 rows, all read as "available" at 0 points with no rank = exactly the 7 ranks the pet knows. So: the pet's own
	-- answer (IsSpellKnown) comes first, the window only when that API says nothing; and from the window never a 0-point
	-- row and never the same text twice. ⚠️ Growl costs 0 points in the DB2 data (all ranks), so in the window route a
	-- new Growl rank stays unnamed; the IsSpellKnown route does name it. plan.log = the reason per line.
	local w, wWhy = Remembered(s)
	plan.window, plan.windowWhy = w, wWhy
	plan.log = {}
	local works = PetApiWorks()
	if w and not works then
		plan.source = "Beast Training window"
		local seen = {}
		for _, e in ipairs(w.avail or {}) do
			local text, pts = e.text or "?", e.points or 0
			local why
			if e.state and e.state ~= "available" then
				why = "skip: state " .. tostring(e.state)
			elseif pts <= 0 then
				why = "skip: 0 points in the window (the pet has it already)"
			elseif seen[text] then
				why = "skip: same row twice"
			elseif pts > (s.tpFree or 0) then
				why = ("skip: costs %d, %d free"):format(pts, s.tpFree or 0)
			else
				why = "teach now"
				plan.teach[#plan.teach + 1] = { text = text, tp = pts }
			end
			seen[text] = true
			plan.log[#plan.log + 1] = text .. " -> " .. why
		end
	else
		local anyUnknown = false
		for name in pairs(best) do
			-- The highest rank the pet's level allows (a rank above the pet's level waits).
			local top
			for _, r in ipairs(rows) do
				if r.name == name and HunterHas(r.t) and FamilyOk(r, fam) and r.lvl <= (s.level or 0)
					and (not top or r.rank > top.rank) then
					top = r
				end
			end
			local why
			if not top then
				why = "skip: no rank the hunter has fits pet level " .. tostring(s.level)
			elseif top.auto then
				why = "skip: the pet gets it by itself"
			else
				local k = PetKnows(top.p, works)
				if k == nil then
					anyUnknown = true
					why = "unknown: the client does not say whether the pet knows it"
				elseif k then
					why = "skip: the pet knows it already"
				elseif top.tp > (s.tpFree or 0) then
					why = ("skip: costs %d, %d free"):format(top.tp, s.tpFree or 0)
				else
					why = "teach now"
					plan.teach[#plan.teach + 1] = { text = RankText(top), tp = top.tp }
				end
			end
			plan.log[#plan.log + 1] = (top and RankText(top) or name) .. " -> " .. why
		end
		if w and works then
			plan.log[#plan.log + 1] = "Beast Training window ignored: IsSpellKnown(petSpell, true) answers"
		end
		plan.source = anyUnknown and "unknown (the client does not say what the pet knows; open Beast Training once)"
			or "IsSpellKnown(petSpell, true)"
		plan.unknown = anyUnknown
	end
	-- 2. What the hunter does not have yet: pet trainer (now, or at a later pet level) and taming.
	local lvl = s.level or 0
	for _, r in pairs(nextUp) do
		if r.src == "trainer" then
			if r.lvl <= lvl then
				plan.trainerNow[#plan.trainerNow + 1] = r
			elseif not plan.nextLevel or r.lvl < plan.nextLevel then
				plan.nextLevel = r.lvl
			end
		elseif r.lvl <= lvl and best[r.name] then
			-- Taming: only a higher rank of something the hunter already teaches. A brand-new ability (Claw for a cat)
			-- is often one the pet has from its own taming, which the client does not tell us.
			plan.tame[#plan.tame + 1] = r
		end
	end
	if plan.nextLevel then
		for _, r in pairs(nextUp) do
			if r.src == "trainer" and r.lvl == plan.nextLevel then
				plan.trainerNext[#plan.trainerNext + 1] = r
			end
		end
	end
	local byName = function(a, b)
		return (a.name or a.text) < (b.name or b.text)
	end
	table.sort(plan.teach, byName)
	table.sort(plan.trainerNow, byName)
	table.sort(plan.trainerNext, byName)
	table.sort(plan.tame, byName)
	return plan
end

local function Names(list, max)
	local out = {}
	for i = 1, math.min(max or 3, #list) do
		out[#out + 1] = list[i].text or RankText(list[i])
	end
	return table.concat(out, ", ")
end

--- The Do this now line, or nil plus the reason; third value true = a tip (nothing to do right now); fourth value
--- "trainer" = first to the pet trainer (nothing to teach yet).
function ns.ForeverPetLine()
	local s = PetState()
	if s.why then
		return nil, s.why
	end
	if not s.tpFree then
		return nil, "the client gives no training points (" .. tostring(s.tpApi) .. ")"
	end
	if not ns.FOREVER_PET_TEACH then
		return nil, "no pet data (ForeverPetData.lua not loaded)"
	end
	local label = (type(TRAINING_POINTS_LABEL) == "string" and TRAINING_POINTS_LABEL) or "Training Points"
	local xpWord = (type(XP) == "string" and XP) or "XP"
	local bt = SpellName(BEAST_TRAINING) or "Beast Training"
	local xpPart = (type(s.xp) == "number" and type(s.xpNext) == "number" and s.xpNext > 0)
		and (" (%d/%d %s)"):format(s.xp, s.xpNext, xpWord) or ""
	local head = ns:L("FDONOW_PET_HEAD_FMT"):format(s.name or "?", s.level or 0, xpPart, s.tpFree, label)
	local plan = Plan(s)
	if #plan.teach > 0 then
		local parts = {}
		for i = 1, math.min(3, #plan.teach) do
			local e = plan.teach[i]
			parts[#parts + 1] = ("%s (%d %s)"):format(e.text, e.tp, label)
		end
		return head .. " " .. ns:L("FDONOW_PET_TEACH_FMT"):format(bt, table.concat(parts, ", ")), "teach now ("
			.. plan.source .. ")"
	end
	if #plan.trainerNow > 0 then
		return head .. " " .. ns:L("FDONOW_PET_TRAINER_NOW_FMT"):format(Names(plan.trainerNow, 6)),
			"the pet trainer has a rank the hunter does not have yet", false, "trainer"
	end
	-- Nothing to do right now. Only worth a line while there are free points (Rob: what do I do with them?).
	if s.tpFree <= 0 then
		return nil, ("no free training points (%d of %d used), nothing to teach now"):format(s.tpUsed, s.tpTotal)
	end
	local parts = { head }
	if not plan.unknown then
		parts[#parts + 1] = ns:L("FDONOW_PET_NOTHING")
	end
	if plan.nextLevel then
		parts[#parts + 1] = ns:L("FDONOW_PET_AT_LEVEL_FMT"):format(plan.nextLevel, Names(plan.trainerNext, 6))
	end
	if #plan.tame > 0 then
		parts[#parts + 1] = ns:L("FDONOW_PET_TAME_FMT"):format(Names(plan.tame, 2))
	end
	if #parts == 1 then
		return nil, "free points, but nothing to teach now and no next step in the data"
	end
	return table.concat(parts, " "), "nothing to teach now: the next step (" .. plan.source .. ")", true
end

--- Is the trainer window open for Beast Training (the pet), not a class trainer? Also used by ForeverTrainAll.lua.
--- Rob's screenshot, 10 Dec: our "Train all" button stood under an empty Beast Training window, so the old test
--- (UnitIsUnit("npc", "pet"), or a row that costs training points) was not enough. Now also: Beast Training was cast
--- just before the window opened, or there is no npc at all.
local beastOpen, beastCastAt = false, 0
function ns.ForeverBeastTrainingOpen()
	-- The cast time itself too: another module's TRAINER_SHOW may run before ours sets beastOpen.
	if beastOpen or (GetTime and (GetTime() - beastCastAt) < 5) then
		return true, "Beast Training was cast just before the window opened"
	end
	if UnitIsUnit then
		local ok, v = pcall(UnitIsUnit, "npc", "pet")
		if ok and v then
			return true, "the window's npc is your pet"
		end
	end
	if UnitExists then
		local ok, v = pcall(UnitExists, "npc")
		if ok and not v then
			return true, "no npc behind the window"
		end
	end
	return false, "a trainer npc"
end

local function ReadWindow()
	local s = PetState()
	if s.why or not s.name or not (GetNumTrainerServices and GetTrainerServiceInfo) then
		return
	end
	local ok, n = pcall(GetNumTrainerServices)
	n = ok and tonumber(n) or 0
	local avail, rows = {}, 0
	for i = 1, n do
		local ok2, name, sub, state = pcall(GetTrainerServiceInfo, i)
		if ok2 and type(name) == "string" and name ~= "" then
			-- Older clients put the state second, newer ones third (ForeverTrainAll.lua): look at both.
			local st = (state == "available" or state == "unavailable" or state == "used") and state
				or ((sub == "available" or sub == "unavailable" or sub == "used") and sub) or nil
			if st then
				rows = rows + 1
			end
			if st == "available" then
				local points = 0
				if GetTrainerServiceCost then
					local ok3, _, p = pcall(GetTrainerServiceCost, i)
					if ok3 then
						points = tonumber(p) or 0
					end
				end
				local text = (type(sub) == "string" and sub ~= "" and sub ~= st) and ("%s (%s)"):format(name, sub) or name
				-- raw = what the client returned after the name (10 Dec: 7 rows read as "available" that the window
				-- itself hid; this shows in /mh pet what the client really said).
				avail[#avail + 1] = { text = text, points = points, state = st,
					raw = ("%s | %s"):format(tostring(sub), tostring(state)) }
			end
		end
	end
	ns.db = ns.db or {}
	ns.db.foreverPetWindow = ns.db.foreverPetWindow or {}
	ns.db.foreverPetWindow[s.name] = { level = s.level, used = s.tpUsed, teach = HunterTeachCount(), avail = avail,
		rows = rows, t = time and time() or 0 }
end

--- /mh pet: the decision with its reason, and the teach-spell measurement (also saved to ns.db.foreverPetProbe).
function ns.ForeverPetSlash()
	local p = "|cffffcc00Midnight Helper:|r "
	local s = PetState()
	print(p .. ("pet: %s, level %s, XP %s/%s, training points %s of %s used (free %s, via %s)%s"):format(
		tostring(s.name), tostring(s.level), tostring(s.xp), tostring(s.xpNext), tostring(s.tpUsed), tostring(s.tpTotal),
		tostring(s.tpFree), tostring(s.tpApi), s.why and (" — " .. s.why) or ""))
	local line, why, low = ns.ForeverPetLine()
	print(p .. "Do this now: " .. (line and (((low and "tip: ") or "to-do: ") .. line .. " — " .. tostring(why))
		or ("no line: " .. tostring(why))))
	if not s.why and ns.FOREVER_PET_TEACH then
		local plan = Plan(s)
		local okF, famName = pcall(UnitCreatureFamily or function() end, "pet")
		print(p .. ("family: %s -> id %s; what the pet knows: %s%s"):format(tostring(okF and famName), tostring(plan.fam),
			tostring(plan.source), plan.windowWhy and (" (window: " .. plan.windowWhy .. ")") or ""))
		print(p .. ("teach now: %s | pet trainer now: %s | at pet level %s: %s | taming: %s"):format(
			#plan.teach > 0 and Names(plan.teach) or "-", #plan.trainerNow > 0 and Names(plan.trainerNow) or "-",
			tostring(plan.nextLevel or "-"), #plan.trainerNext > 0 and Names(plan.trainerNext) or "-",
			#plan.tame > 0 and Names(plan.tame, 5) or "-"))
		-- The reason per line (Sparring 10-12, 10 Dec: "/mh pet print de reden per regel").
		local log = {}
		for _, l in ipairs(plan.log or {}) do
			log[#log + 1] = l
		end
		table.sort(log)
		for _, l in ipairs(log) do
			print(p .. "  " .. l)
		end
		if plan.window then
			local raw = {}
			for _, e in ipairs(plan.window.avail or {}) do
				raw[#raw + 1] = ("%s [%s, %s pts]"):format(tostring(e.text), tostring(e.raw or "?"), tostring(e.points))
			end
			print(p .. ("window as read (%s rows): %s"):format(tostring(plan.window.rows),
				#raw > 0 and table.concat(raw, "; ") or "-"))
		end
		local pk = {}
		for _, r in ipairs(ns.FOREVER_PET_TEACH) do
			if IsSpellKnown then
				local ok, k = pcall(IsSpellKnown, r.p, true)
				if ok and k then
					pk[#pk + 1] = RankText(r)
				end
			end
		end
		print(p .. "IsSpellKnown(petSpell, true) yes for: " .. (#pk > 0 and table.concat(pk, ", ") or "none"))
	end
	-- Only meaningful with a trainer window open (Rob's /mh pet 10 Dec said "true (no npc …)" with no window at all).
	local tf = _G.ClassTrainerFrame
	if tf and tf.IsShown and tf:IsShown() then
		local bo, bwhy = ns.ForeverBeastTrainingOpen()
		print(p .. ("trainer window counts as Beast Training: %s (%s)"):format(tostring(bo), bwhy))
	else
		print(p .. "trainer window: none open (open Beast Training and type /mh pet again to see how it is told apart)")
	end
	-- The measurement: which teach spells does the client call known?
	local known, player, named = {}, {}, 0
	for _, id in ipairs(TEACH) do
		local n = SpellName(id)
		if n then
			named = named + 1
		end
		if IsSpellKnown then
			local ok, k = pcall(IsSpellKnown, id)
			if ok and k then
				known[#known + 1] = id
			end
		end
		if IsPlayerSpell then
			local ok, k = pcall(IsPlayerSpell, id)
			if ok and k then
				player[#player + 1] = id
			end
		end
	end
	print(p .. ("teach spells: %d listed, %d with a name in this client, IsSpellKnown yes for %d, IsPlayerSpell yes for %d")
		:format(#TEACH, named, #known, #player))
	local names = {}
	for i = 1, math.min(12, #known) do
		names[#names + 1] = (SpellName(known[i]) or "?") .. " " .. known[i]
	end
	if #names > 0 then
		print(p .. "known: " .. table.concat(names, ", ") .. (#known > 12 and ", …" or ""))
	end
	ns.db = ns.db or {}
	ns.db.foreverPetProbe = { t = time and time() or 0, pet = s, known = known, player = player, named = named }
	print(p .. "saved in SavedVariables (foreverPetProbe); a /reload writes it to disk.")
end

-- Do this now looks again when the pet levels up or gets points (the window refreshes on its own events too).
-- The trainer events: remember the Beast Training window (what is "available" for this pet right now).
local ev = CreateFrame("Frame")
pcall(ev.RegisterEvent, ev, "UNIT_PET_TRAINING_POINTS")
pcall(ev.RegisterEvent, ev, "UNIT_PET_EXPERIENCE")
pcall(ev.RegisterEvent, ev, "TRAINER_SHOW")
pcall(ev.RegisterEvent, ev, "TRAINER_UPDATE")
pcall(ev.RegisterEvent, ev, "TRAINER_CLOSED")
pcall(ev.RegisterUnitEvent, ev, "UNIT_SPELLCAST_SUCCEEDED", "player")
pcall(ev.RegisterUnitEvent, ev, "UNIT_SPELLCAST_START", "player")
ev:SetScript("OnEvent", function(_, event, _, _, spellID)
	if event == "UNIT_SPELLCAST_SUCCEEDED" or event == "UNIT_SPELLCAST_START" then
		if spellID == BEAST_TRAINING then
			beastCastAt = GetTime and GetTime() or 0
		end
		return
	end
	if event == "TRAINER_SHOW" then
		beastOpen = (GetTime and (GetTime() - beastCastAt) < 5) and true or false
	elseif event == "TRAINER_CLOSED" then
		beastOpen = false
		return
	end
	if event == "TRAINER_SHOW" or event == "TRAINER_UPDATE" then
		if ns.ForeverBeastTrainingOpen() then
			pcall(ReadWindow)
		else
			return
		end
	end
	if ns.ForeverDoNowRefresh then
		pcall(ns.ForeverDoNowRefresh)
	end
end)
