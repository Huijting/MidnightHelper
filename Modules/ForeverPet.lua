local _, ns = ...

--[[
	ForeverPet.lua — the hunter's pet in "Do this now" (WoW Forever), step 1.

	Rob, 10 Dec 2026, via Sparring 10-12 (verbatim): "Het ontwerp voor Pussy hier wil ik ook graag in 5.18.5 hebben."
	("Pussy" = Poesie, his cat; dictated with Willow.) Design by Sparring 10-12 (docs/NEXT_SESSION.md, 🐾 block).

	Step 1 (this file): a line in Do this now when the pet has free training points: its name, level, XP and the free
	points, and where to spend them (the Beast Training spell). And /mh pet: the decision and its reason, plus the
	measurement the design asks for first — does IsSpellKnown / IsPlayerSpell answer for the Beast Training teach spells
	(SkillLine 261)? If yes, step 2 can say "New: <ability> rank R" for only what is really new; if not, step 2 has to
	remember it from the Beast Training window instead. Not built yet: that "New: …" part (data not generated).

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

--- The Do this now line, or nil plus the reason. A to-do only with free training points (something to do now).
function ns.ForeverPetLine()
	local s = PetState()
	if s.why then
		return nil, s.why
	end
	if not s.tpFree then
		return nil, "the client gives no training points (" .. tostring(s.tpApi) .. ")"
	end
	if s.tpFree <= 0 then
		return nil, ("no free training points (%d of %d used)"):format(s.tpUsed, s.tpTotal)
	end
	local label = (type(TRAINING_POINTS_LABEL) == "string" and TRAINING_POINTS_LABEL) or "Training Points"
	local xpWord = (type(XP) == "string" and XP) or "XP"
	local bt = SpellName(BEAST_TRAINING) or "Beast Training"
	local xpPart = (type(s.xp) == "number" and type(s.xpNext) == "number" and s.xpNext > 0)
		and (" (%d/%d %s)"):format(s.xp, s.xpNext, xpWord) or ""
	return ns:L("FDONOW_PET_FMT"):format(s.name or "?", s.level or 0, xpPart, s.tpFree, label, bt), "free points"
end

--- /mh pet: the decision with its reason, and the teach-spell measurement (also saved to ns.db.foreverPetProbe).
function ns.ForeverPetSlash()
	local p = "|cffffcc00Midnight Helper:|r "
	local s = PetState()
	print(p .. ("pet: %s, level %s, XP %s/%s, training points %s of %s used (free %s, via %s)%s"):format(
		tostring(s.name), tostring(s.level), tostring(s.xp), tostring(s.xpNext), tostring(s.tpUsed), tostring(s.tpTotal),
		tostring(s.tpFree), tostring(s.tpApi), s.why and (" — " .. s.why) or ""))
	local line, why = ns.ForeverPetLine()
	print(p .. "Do this now: " .. (line and ("shows: " .. line) or ("no line: " .. tostring(why))))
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
local ev = CreateFrame("Frame")
pcall(ev.RegisterEvent, ev, "UNIT_PET_TRAINING_POINTS")
pcall(ev.RegisterEvent, ev, "UNIT_PET_EXPERIENCE")
ev:SetScript("OnEvent", function()
	if ns.ForeverDoNowRefresh then
		pcall(ns.ForeverDoNowRefresh)
	end
end)
