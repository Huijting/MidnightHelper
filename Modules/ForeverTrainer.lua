local _, ns = ...

--[[
	ForeverTrainer.lua — WoW Forever: "new at your trainer", with the key each spell lands on.

	Rob, 7 Nov 2026: "ik denk aan a en dan evt zelf de optie geven om een pijl naar de trainer maken, dan hoeven we niet
	de extra addon te installeren" → "Ja, A + pijl". This file is step A; the arrow to the trainer is step 2.
	Idea from What's Training? (docs/forever/WHATS_TRAINING_2026-11-07.md). What MH adds: the KEY. What's Training knows
	what you can learn; only MH knows where it goes on your block.

	Data: ForeverTrainerData.lua (generated from What's Training?'s MIT data, levels cross-checked with our research).
	  - At every level-up: one chat line, and the window opens by itself when there is something to learn (out of combat).
	    /mh trainer auto off stops the window opening by itself (the chat line stays) — players choose, not us.
	  - /mh trainer        opens or closes the window (with the "Take me to my trainer" button, step 2)
	  - /mh trainer go     the arrow to your nearest class trainer; /mh trainer here records one; /mh trainer forget
	  - /mh trainer mark   the cross above your trainer when you arrive (step 3): on | off | plates, bare = diagnosis
	  - /mh trainer check  prints what was decided and why (a module whose normal result is "nothing" needs a way to see
	                       that it decided nothing on purpose — CLAUDE.md).
	Window texts are FTRAIN_* locale keys since 7 Nov 2026 (enUS + nlNL; the other packs in the translation round). The
chat lines of /mh trainer check stay English (a diagnosis).
]]

if not ns.IS_FOREVER then
	return
end

local DATA = ns.FOREVER_TRAINER_SPELLS

-- First ranks you only get from a class quest, never from the trainer (Rob, 11 Nov 2026: "Als ik er geen ervaring mee
-- had, snapte ik er niks van" → "Ja, bouw dat"). When one of these is the missing "first" rank, the trainer window says
-- it comes from a class quest. Source: docs/forever/FOREVER_QUEST_LOCKED_SPELLS_2026-11-11.md (mh-research; Wowhead
-- Forever "Reward from", Icy Veins 4 Nov 2026, Forever DB2 teaching spells). Hand-kept, not generated.
ns.FOREVER_QUEST_FIRST = {
	[7328] = true, -- Paladin: Redemption (12)
	[635] = true, -- Paladin: Holy Light, Undead only (2); Human/Dwarf start with it, so it is never "missing" for them
	[71] = true, [355] = true, [7386] = true, -- Warrior: Defensive Stance, Taunt, Sunder Armor (10)
	[2458] = true, [20252] = true, -- Warrior: Berserker Stance, Intercept (30, The Affray)
	[1515] = true, [883] = true, [2641] = true, -- Hunter: Tame Beast, Call Pet, Dismiss Pet (10)
	[5149] = true, [6991] = true, [982] = true, -- Hunter: Beast Training, Feed Pet, Revive Pet (10)
	[2842] = true, -- Rogue: Poisons (20)
	[1277370] = true, [13896] = true, [13908] = true, [1277331] = true, [10797] = true, [2651] = true, -- Priest race
	[1277455] = true, [1277462] = true, [9035] = true, [18137] = true, [2652] = true, [1277324] = true, -- spells (10/20)
	[8071] = true, [3599] = true, [5394] = true, -- Shaman: Stoneskin (4), Searing (10), Healing Stream Totem (20)
	[688] = true, [697] = true, [712] = true, [713] = true, [691] = true, -- Warlock: Imp, Voidwalker, Succubus, Incubus, Felhunter
	[1122] = true, [18540] = true, -- Warlock: Inferno (7603) and Ritual of Doom (7583); Wowhead Forever, Fable check 17 Nov 2026
	[5487] = true, [6795] = true, [6807] = true, -- Druid: Bear Form, Growl, Maul (10)
	[8946] = true, -- Druid: Cure Poison (14, quest 6125/6130 "Power over Poison"; Wowhead Forever, mh-research 16 Nov 2026)
	[1066] = true, -- Druid: Aquatic Form (16)
	[768] = true, [5215] = true, [1082] = true, [1079] = true, -- Druid: Cat Form, Prowl, Claw, Rip (20)
}

local function Token()
	local _, token = UnitClass("player")
	return token
end

local function Settings()
	if not ns.db then
		return { auto = true }
	end
	ns.db.foreverTrainer = ns.db.foreverTrainer or { auto = true }
	return ns.db.foreverTrainer
end

--- Does this character have this exact spell id?
local function KnownId(id)
	for _, fn in ipairs({ IsPlayerSpell, IsSpellKnown }) do
		if fn then
			local ok, v = pcall(fn, id)
			if ok and v == true then
				return true
			end
		end
	end
	return false
end

local function SpellName(e)
	if C_Spell and C_Spell.GetSpellName then
		local ok, nm = pcall(C_Spell.GetSpellName, e.id)
		if ok and type(nm) == "string" and nm ~= "" and not (issecretvalue and issecretvalue(nm)) then
			return nm
		end
	end
	return e.n
end

local function RankText(id)
	if C_Spell and C_Spell.GetSpellSubtext then
		local ok, sub = pcall(C_Spell.GetSpellSubtext, id)
		if ok and type(sub) == "string" and sub ~= "" and not (issecretvalue and issecretvalue(sub)) then
			return sub
		end
	end
	return nil
end

local function Money(c)
	-- 18 Nov 2026 (Rob: "ja laat alle 3 zien"): gold, silver and copper with coins, also when 0 (ForeverStyle.lua).
	if ns.ForeverStyle and ns.ForeverStyle.Money then
		return ns.ForeverStyle.Money(c)
	end
	if C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString then
		local ok, s = pcall(C_CurrencyInfo.GetCoinTextureString, c)
		if ok and s then
			return s
		end
	end
	if GetCoinTextureString then
		return GetCoinTextureString(c)
	end
	return tostring(c) .. "c"
end

-- A key that holds the spell only in a form or stance says which one, in the client's own spell name (24 Nov 2026,
-- Rob's Druid: Maul is on 1 only in Bear Form; outside it 1 is Wrath). Weapon states (gun/bow) are no form: not shown.
local STATE_SPELL = { bear = "Bear Form", cat = "Cat Form", prowl = "Prowl", stealth = "Stealth", battle = "Battle Stance",
	defensive = "Defensive Stance", berserker = "Berserker Stance" }

local function StateName(state)
	local en = STATE_SPELL[state]
	local ids = en and ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[en]
	if ids and ids[1] and C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, ids[1])
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	return en
end

--- Where a spell goes on the key block: "Q", "1 (Bear Form)", "block D", or nil (not on the block).
--- 24 Nov 2026: the layout this character uses (ForeverBlockClassTable: 12 x 4 or the old block); before, always the
--- old block's keys, so with 12 x 4 the window named keys the block no longer has (F2 instead of Shift-C).
local function KeyFor(token, name)
	if ns.ForeverHardcoreOff and ns.ForeverHardcoreOff(name) then
		return false -- 30 Dec 2026: no key on a Hardcore realm, on purpose
	end
	local cls = ns.FOREVER_BLOCK_CLASSES and ns.FOREVER_BLOCK_CLASSES[token]
	if ns.ForeverBlockClassTable then
		local okV, view, vt = pcall(ns.ForeverBlockClassTable)
		if okV and view and vt == token then
			cls = view
		end
	end
	if not cls then
		return nil
	end
	local function has(v)
		if type(v) == "string" then
			return v == name
		elseif type(v) == "table" then
			for _, n in ipairs(v) do
				if (type(n) == "table" and n[1] or n) == name then -- a toBlockD entry can be { name, ifKnown = ... }
					return true
				end
			end
		end
		return false
	end
	local label = ns.KeyBlockKeyLabel or function(k) return k end
	for key, def in pairs(cls.keys or {}) do
		local forms, plain = {}, false
		for field, v in pairs(def) do
			if field == "pair" then
				if has(v.first) or has(v.second) then
					plain = true
				end
			-- formHeal (29 Nov 2026, Fable check): the Druid's C only borrows Rejuvenation in a form; its key is F4/F.
			elseif field ~= "cmd" and field ~= "open" and field ~= "bang" and field ~= "why" and field ~= "formHeal"
				and field ~= "formDispel" -- 15 Dec 2026: a flag (true), not a spell
				and field ~= "formBuff" -- 23 Dec 2026: a mouse button's name, not a spell
				and has(v) then
				if STATE_SPELL[field] then
					forms[#forms + 1] = StateName(field)
				else
					plain = true -- base, all, or a weapon state
				end
			end
		end
		if plain then
			return label(key)
		elseif #forms > 0 then
			table.sort(forms)
			-- second value: the bare key, for the overview's narrow chip (the full text goes in its tooltip)
			return ("%s (%s)"):format(label(key), table.concat(forms, ", ")), label(key)
		end
	end
	if has(cls.toBlockD) then
		return ns:L("FTRAIN_BLOCK_D") -- the pack's own word, as in KEYBLOCK_UNPLACED_FMT ("bloc D", "Block D" …)
	end
	if has(cls.listed) then
		return false -- left off the block ON PURPOSE (the class table's `listed`), not forgotten
	end
	return nil
end

-- 23 Dec 2026 (Rob's screenshot via Sparring 21-12: "Insect Swarm: first Insect Swarm"). Rank 1 of these is a TALENT; the
-- trainer only teaches the higher ranks, and the data said so for Lacerate alone. Now every row that builds on one gets
-- its `tal`, so only who took the talent sees it (also in Coming up, Do this now and the money plan).
-- GEMETEN: every `req` outside the trainer list (all nine classes) looked up in DB2 TraitDefinition, Forever 1.60.1.71619:
-- these 34 are in it; the start and class-quest spells in the same question (Wrath, Cat Form, Holy Light ...) are not.
local TALENT_FIRST = {}
for _, id in ipairs({
	5570, 407995, 408120, 1328617, -- Druid: Insect Swarm, Primal Bite, Wild Growth, Lacerate
	19306, 1293241, 1299346, 1310687, -- Hunter: Counterattack, Summon Hawk, Trueshot Aura, Sniper Shot
	11113, 11366, 11426, 400574, 1312002, 1326079, -- Mage: Blast Wave, Pyroblast, Ice Barrier, Arcane Blast, Ice Lance, Arcane Wrath
	20375, 20925, 1310911, 1311606, -- Paladin: Seal of Command, Holy Shield, Light's Vigil, Holy Shock
	15237, 15407, 401859, 402174, -- Priest: Holy Nova, Mind Flay, Prayer of Mending, Penance
	399956, 1316709, -- Rogue: Mutilate, Death Mark
	16190, 408521, -- Shaman: Mana Tide Totem, Riptide
	17877, 18265, 412758, 1293817, -- Warlock: Shadowburn, Siphon Life, Incinerate, Conflagrate
	12294, 23881, 23922, -- Warrior: Mortal Strike, Bloodthirst, Shield Slam
}) do
	TALENT_FIRST[id] = true
end
for _, list in pairs(DATA or {}) do
	local talOf = {}
	for _, e in ipairs(list) do -- in level order: a rank comes after the one it needs
		for _, q in ipairs(e.req or {}) do
			e.tal = e.tal or (TALENT_FIRST[q] and q) or talOf[q]
		end
		talOf[e.id] = e.tal
	end
end

--- Everything the window and the check need, for this character at this level.
local function Compute(level)
	local token = Token()
	local list = DATA and token and DATA[token]
	local out = { token = token, level = level, now = {}, portal = {}, needs = {}, next = {}, nextLevel = nil, known = 0, other = 0,
		total = 0, data = list and #list or 0 }
	if not list then
		return out
	end
	local faction = UnitFactionGroup and UnitFactionGroup("player")
	local _, _, raceID = UnitRace("player")
	local levelOf = {}
	for _, e in ipairs(list) do
		levelOf[e.id] = e.l
	end
	-- Highest rank this character has under each name: a lower rank counts as known once a higher one is (Forever
	-- replaces some ranks in the spellbook; What's Training keeps "overriddenGroups" for the same reason).
	local bestByName = {}
	local function Known(e)
		if KnownId(e.id) then
			return true
		end
		if bestByName[e.n] == nil then
			local id = ns.ForeverKnownSpell and ns.ForeverKnownSpell(e.n)
			bestByName[e.n] = id or false
		end
		local best = bestByName[e.n]
		return best and levelOf[best] and levelOf[best] >= e.l or false
	end
	local function Fits(e)
		if ns.ForeverHardcoreOff and ns.ForeverHardcoreOff(e.n) then
			return false -- 30 Dec 2026: useless or deadly on a Hardcore realm: no advice to buy it
		end
		if e.fac and e.fac ~= faction then
			return false
		end
		if e.race and e.race ~= raceID then
			return false
		end
		if e.races then
			local ok = false
			for _, r in ipairs(e.races) do
				if r == raceID then
					ok = true
				end
			end
			if not ok then
				return false
			end
		end
		if e.tal and not KnownId(e.tal) then
			-- 28 Nov 2026 (Lacerate): a higher rank may push the talent's rank 1 out of the spellbook, like the req check
			-- below allows for; then any known rank of that name counts as having the talent.
			local byName = false
			if C_Spell and C_Spell.GetSpellName and ns.ForeverKnownSpell then
				local okN, tn = pcall(C_Spell.GetSpellName, e.tal)
				byName = okN and type(tn) == "string" and ns.ForeverKnownSpell(tn) and true or false
			end
			if not byName then
				return false -- a talent spell: only for whoever took the talent
			end
		end
		return true
	end
	local avail = {}
	local waits = {} -- [spell id] = its name, for a row that already stands under "Needs something else first"
	for _, e in ipairs(list) do
		if not Fits(e) then
			out.other = out.other + 1
		elseif Known(e) then
			out.known = out.known + 1
		elseif e.l <= level then
			local missing
			for _, r in ipairs(e.req or {}) do
				-- The previous rank counts when any rank of that name is known: Forever swaps some out of the spellbook
				-- (Seal of Righteousness 20154 -> 21084 with Judgement; What's Training's "overriddenGroups").
				local byName = false
				if not KnownId(r) and not avail[r] and C_Spell and C_Spell.GetSpellName and ns.ForeverKnownSpell then
					local okN, rn = pcall(C_Spell.GetSpellName, r)
					byName = okN and type(rn) == "string" and ns.ForeverKnownSpell(rn) and true or false
				end
				if not KnownId(r) and not avail[r] and not byName then
					missing = r
				end
			end
			if missing and waits[missing] == e.n then
				-- 23 Dec 2026: rank 3 waits for rank 2, which waits itself: rank 2's line says what comes first
				waits[e.id] = e.n
			elseif missing then
				waits[e.id] = e.n
				local nm
				if C_Spell and C_Spell.GetSpellName then
					local ok, n = pcall(C_Spell.GetSpellName, missing)
					nm = ok and n or nil
				end
				out.needs[#out.needs + 1] = { e = e, first = nm or ("spell " .. missing),
					fromQuest = ns.FOREVER_QUEST_FIRST and ns.FOREVER_QUEST_FIRST[missing] or nil }
			elseif e.n:find("^Teleport: ") or e.n:find("^Portal: ") then
				-- 1 Dec 2026 late (controleronde Mage A T1; Rob via Sparring 01-12: "advies"): a Mage's teleports and portals
				-- come from the Portal Trainer of that city, not from the class trainer (Wowhead Forever "Teaches", GEMETEN
				-- by A). So they are not in `now`/`total` (Overview "Learn N spells at <class trainer>", Do this now, the
				-- trainer arrow), only in `portal`; How to play's "Learn now" names them with their Portal Trainer.
				avail[e.id] = true
				out.portal[#out.portal + 1] = e
			else
				avail[e.id] = true
				out.now[#out.now + 1] = e
				out.total = out.total + e.c
			end
		elseif not out.nextLevel or e.l == out.nextLevel then
			out.nextLevel = e.l
			out.next[#out.next + 1] = e
		end
	end
	return out
end
ns.ForeverTrainerCompute = Compute -- the offline check calls it

--- 23 Dec 2026 (Rob's idea of 10 Dec, seen in Polestar; Sparring 21-12: "het wanneer is nu"): is your money enough for
--- the next visits, and how far are you with riding? Only the idea is Polestar's (GPL): no text, code or data of it.
local PLAN_VISITS = 3
-- 100 gold is NOT posted by Blizzard (guides + one player's 90 g at Honored, see ForeverDoNow.lua), so the texts say "about".
local RIDE_COST = 100 * 10000
local OWN_HORSE = { WARLOCK = { 5784 }, PALADIN = { 13819, 1279399 } } -- free at 40 through the class quest

local function AsideStore()
	if type(ns.db) ~= "table" then
		return nil
	end
	ns.db.foreverRideAside = ns.db.foreverRideAside or {}
	local t = ns.db.foreverRideAside
	local key = ns.ForeverCharKey and ns.ForeverCharKey("riding savings", nil, t, { copy = false })
		or (UnitGUID and UnitGUID("player"))
	return key and t, key
end

--- "Keep money aside for riding", per character. Off until you tick it: 100 gold is more than most characters have
--- before 40, so with it on every visit would say "short" and the answer about your spells would be gone.
function ns.ForeverRideAside(set)
	local t, key = AsideStore()
	if not t then
		return false
	end
	if set ~= nil then
		t[key] = set and true or nil
	end
	return t[key] == true
end

--- @return { have, visits = { { level, n, cost, left } }, ride = "save" | "free" | nil, rideWhy, horse, aside, toGo }
--- `left` = your money of now, minus what you can learn now, minus every visit up to this one (negative = short).
local function MoneyPlan(r)
	local out = { have = GetMoney and GetMoney() or nil, visits = {}, aside = false }
	local by = {}
	for _, e in ipairs(Compute(60).now) do
		if e.l > r.level then
			local v = by[e.l]
			if not v then
				v = { level = e.l, n = 0, cost = 0 }
				by[e.l] = v
				out.visits[#out.visits + 1] = v
			end
			v.n, v.cost = v.n + 1, v.cost + e.c
		end
	end
	table.sort(out.visits, function(a, b)
		return a.level < b.level
	end)
	while #out.visits > PLAN_VISITS do
		table.remove(out.visits)
	end
	local own = OWN_HORSE[r.token or ""]
	if KnownId(33388) or KnownId(33391) then
		out.rideWhy = "you know riding"
	elseif own then
		local has = false
		for _, id in ipairs(own) do
			has = has or KnownId(id)
		end
		if has then
			out.rideWhy = "you have your class's own horse"
		elseif ns.ForeverCQAllOff and ns.ForeverCQAllOff() then
			out.rideWhy = "you switched class quests off: no line about the free horse"
		else
			out.ride, out.rideWhy = "free", "your class gets its own horse for free at 40"
			local _, race = UnitRace("player")
			local id = (r.token == "PALADIN" and race == "Scourge") and own[2] or own[1]
			out.horse = SpellName({ id = id, n = r.token == "PALADIN" and "Summon Warhorse" or "Summon Felsteed" })
		end
	else
		out.ride, out.rideWhy = "save", "riding not known yet"
		out.aside = ns.ForeverRideAside()
		out.toGo = out.have and math.max(0, RIDE_COST - out.have) or nil
	end
	if out.have then
		local left = out.have - r.total - (out.aside and RIDE_COST or 0)
		for _, v in ipairs(out.visits) do
			left = left - v.cost
			v.left = left
		end
	end
	return out
end

--- The plan as rows for the overview's trainer page: { head } / { line } / { line, check, checked }.
local function MoneyPlanRows(r)
	local p, rows = MoneyPlan(r), {}
	if not p.have or (#p.visits == 0 and not p.ride) then
		return rows
	end
	-- no later visits (level 60): the block is only about riding, so riding is its heading
	rows[1] = { head = #p.visits > 0 and ns:L("FTRAIN_PLAN_HEAD") or SpellName({ id = 33388, n = "Apprentice Riding" }) }
	for _, v in ipairs(p.visits) do
		rows[#rows + 1] = { line = ns:L("FTRAIN_PLAN_VISIT_FMT"):format(v.level, v.n, Money(v.cost)) .. "  "
			.. (v.left < 0 and "|cffff5555" .. ns:L("FTRAIN_SHORT_FMT"):format(Money(-v.left)) .. "|r"
				or "|cff55dd55" .. ns:L("FTRAIN_PLAN_LEFT_FMT"):format(Money(v.left)) .. "|r") }
	end
	if #p.visits > 0 then
		rows[#rows + 1] = { line = "|cff9d9d9d" .. ns:L("FTRAIN_PLAN_NOTE") .. "|r" }
	end
	if p.ride == "free" then
		rows[#rows + 1] = { line = ns:L("FTRAIN_RIDE_FREE_FMT"):format(p.horse) }
	elseif p.ride == "save" then
		rows[#rows + 1] = { line = ns:L("FTRAIN_RIDE_FMT"):format(SpellName({ id = 33388, n = "Apprentice Riding" })) .. " "
			.. (p.toGo > 0 and ns:L("FTRAIN_RIDE_TOGO_FMT"):format(Money(p.toGo)) or ns:L("FTRAIN_RIDE_ENOUGH")) }
		if #p.visits > 0 then
			rows[#rows + 1] = { line = ns:L("FTRAIN_RIDE_KEEP"), check = true, checked = p.aside }
		end
	end
	return rows
end

local function Line(token, e)
	local name = SpellName(e)
	local rank = RankText(e.id)
	local key = KeyFor(token, e.n)
	local passive = false
	if not key and C_Spell and C_Spell.IsSpellPassive then
		local okP, p = pcall(C_Spell.IsSpellPassive, e.id)
		passive = okP and p == true
	end
	-- Rob, 7 Nov 2026 ("Ja, pas aan"): Track Beasts said "put it on your own bar" although the Hunter table leaves all
	-- tracking off the block on purpose. `false` from KeyFor = on purpose; nil = really not in our list.
	local where = key and ("|cffffd100" .. key .. "|r")
		or passive and ("|cff9d9d9d" .. ns:L("FTRAIN_PASSIVE") .. "|r")
		or key == false and ("|cff9d9d9d" .. ns:L("FTRAIN_ON_PURPOSE") .. "|r")
		or ("|cff9d9d9d" .. ns:L("FTRAIN_OWN_BAR") .. "|r")
	return ("- %s%s  %s  ->  %s"):format(name, rank and (" |cff9d9d9d(" .. rank .. ")|r") or "", Money(e.c), where)
end

--------------------------------------------------------------------------------
-- Shaman totems need their element's Totem item in your bags. Rob, 7 Nov 2026: a Tauren learned Earthbind Totem at 6,
-- the tooltip said "Tools: Earth Totem" in red and nothing of ours had told him ("ja" to this note).
-- Items MEASURED (wago ItemSparse 1.60.1.70862, TotemCategory): 5175 Earth, 5176 Fire, 5177 Water, 5178 Air. Which spell
-- needs which is NOT a list of ours: the game's own tooltip says it ("Tools: <item>"), so we read that line.
-- Quest levels and starting NPCs: two mh-research reports of 7 Nov 2026 that agreed (Icy Veins Forever class quests,
-- Wowhead Forever, the Zygor Forever guide). Only what both had; elsewhere the line gives the level alone.
--------------------------------------------------------------------------------
local TOTEM_ITEMS = { 5175, 5176, 5177, 5178 }
local TOTEM_LEVEL = { [5175] = 4, [5176] = 10, [5177] = 20, [5178] = 30 }
-- English NPC and place names, so only shown on an English client (on others the client says other names).
local TOTEM_FROM = {
	[5175] = {
		Tauren = "Seer Ravenfeather, Camp Narache",
		Orc = "Canaga Earthcaller, Durotar",
		Troll = "Canaga Earthcaller, Durotar",
		Dwarf = "Teo Hammerstorm, Anvilmar",
	},
	[5176] = { Tauren = "Narm Skychaser, Bloodhoof Village" },
	[5177] = { Tauren = "Searn Firewarder, Orgrimmar", Orc = "Searn Firewarder, Orgrimmar", Troll = "Searn Firewarder, Orgrimmar" },
	[5178] = { Tauren = "Searn Firewarder, Orgrimmar", Orc = "Searn Firewarder, Orgrimmar", Troll = "Searn Firewarder, Orgrimmar" },
}
if C_Item and C_Item.RequestLoadItemDataByID then
	for _, it in ipairs(TOTEM_ITEMS) do
		pcall(C_Item.RequestLoadItemDataByID, it)
	end
end

local function TotemItemName(it)
	if C_Item and C_Item.GetItemNameByID then
		local ok, n = pcall(C_Item.GetItemNameByID, it)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	if GetItemInfo then
		local ok, n = pcall(GetItemInfo, it)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
end

local totemOf = {} -- [spell id] = item id, or false (needs none)
local totemScan
--- The Totem item this spell needs, from the "Tools:" line of the game's tooltip; nil when that cannot be read (yet).
local function TotemFor(id)
	if totemOf[id] ~= nil then
		return totemOf[id] or nil
	end
	local names = {}
	for _, it in ipairs(TOTEM_ITEMS) do
		names[it] = TotemItemName(it)
		if not names[it] then
			return nil -- item data not loaded yet: ask again next time, do not remember "none"
		end
	end
	totemScan = totemScan or CreateFrame("GameTooltip", "MidnightHelperTotemScan", nil, "GameTooltipTemplate")
	totemScan:SetOwner(WorldFrame, "ANCHOR_NONE")
	totemScan:ClearLines()
	if not pcall(totemScan.SetSpellByID, totemScan, id) then
		return nil
	end
	-- "Tools: %s" in the client's own words when the global exists; else a short line that ENDS with the item name
	-- (a description such as "Summons a Strength of Earth Totem." ends with a full stop and is long).
	local prefix = type(SPELL_TOTEMS) == "string" and SPELL_TOTEMS:match("^(.-)%%s") or nil
	local found = false
	for i = 2, totemScan:NumLines() do
		local fs = _G["MidnightHelperTotemScanTextLeft" .. i]
		local t = fs and fs:GetText()
		if type(t) == "string" and not (issecretvalue and issecretvalue(t)) then
			for it, n in pairs(names) do
				local hit
				if prefix and prefix ~= "" then
					hit = t:sub(1, #prefix) == prefix and t:find(n, 1, true)
				else
					hit = #t <= #n + 12 and t:sub(-#n) == n
				end
				if hit then
					found = it
				end
			end
		end
	end
	totemScan:Hide()
	totemOf[id] = found
	return found or nil
end

local function HasItem(it)
	local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
	if not fn then
		return true -- cannot tell: say nothing rather than claim it is missing
	end
	local ok, n = pcall(fn, it)
	return not ok or (tonumber(n) or 0) > 0
end

--- "needs the Earth Totem from a Shaman quest at level 4 (starts at …)", or nil when nothing is missing.
local function TotemNote(token, id)
	if token ~= "SHAMAN" then
		return nil
	end
	local it = TotemFor(id)
	if not it or HasItem(it) then
		return nil
	end
	-- 30 Nov 2026 (Shaman check N7, ronde B): the class quest data (17 Nov) knows every race's chain and its starter, in
	-- the client's own names; TOTEM_FROM (7 Nov, English only, part of the races) is the fallback.
	local CHAIN_OF = { [5175] = "earth", [5176] = "fire", [5177] = "water", [5178] = "air" }
	local ch
	if ns.ForeverClassQuestList then
		local okQ, list = pcall(ns.ForeverClassQuestList)
		for _, e in ipairs(okQ and type(list) == "table" and list or {}) do
			if e.key == CHAIN_OF[it] and not ch then
				ch = e
			end
		end
	end
	local s = ns:L("FTRAIN_TOTEM_FMT"):format(TotemItemName(it) or "?", (ch and ch.level) or TOTEM_LEVEL[it])
	local race = select(2, UnitRace("player"))
	local from = (ch and ch.startAt) or (GetLocale() == "enUS" and TOTEM_FROM[it] and TOTEM_FROM[it][race])
	if from then
		s = s .. " " .. ns:L("FTRAIN_TOTEM_FROM_FMT"):format(from)
	end
	return s, it
end

--- Totem spells you already know but cannot place, grouped by the missing item: { {it=, names={...}, note=}, ... }.
local function KnownTotemsMissing(r)
	local out, byItem = {}, {}
	if r.token ~= "SHAMAN" then
		return out
	end
	for _, e in ipairs((DATA and DATA[r.token]) or {}) do
		if e.l <= (r.level or 0) and KnownId(e.id) then
			local note, it = TotemNote(r.token, e.id)
			if note then
				local g = byItem[it]
				if not g then
					g = { it = it, names = {}, seen = {}, note = note }
					byItem[it] = g
					out[#out + 1] = g
				end
				if not g.seen[e.n] then
					g.seen[e.n] = true
					g.names[#g.names + 1] = SpellName(e)
				end
			end
		end
	end
	return out
end

--- The window's lines, plus `ids[i]` = the spell id of line i (for its tooltip) or nil.
local function Text(r)
	local p, ids = {}, {}
	local HEAD = "|cffffcc66"
	-- Rob, 7 Nov 2026: "dat we ook kunnen zien hoeveel geld we hebben … nu moet ik ook eerst op B drukken". Your money
	-- on top; red with what is missing when it is not enough for everything you can learn now.
	local have = GetMoney and GetMoney()
	if have then
		local short = #r.now > 0 and have < r.total
		p[#p + 1] = HEAD .. ns:L("FTRAIN_MONEY") .. "|r  " .. Money(have) ..
			(short and ("  |cffff5555" .. ns:L("FTRAIN_SHORT_FMT"):format(Money(r.total - have)) .. "|r") or "")
		p[#p + 1] = ""
	end
	local TOTEM = "|cffff8040"
	local stuck = KnownTotemsMissing(r)
	if #stuck > 0 then
		p[#p + 1] = HEAD .. ns:L("FTRAIN_TOTEM_HEAD") .. "|r"
		for _, g in ipairs(stuck) do
			p[#p + 1] = "- " .. table.concat(g.names, ", ") .. ": " .. TOTEM .. g.note .. "|r"
		end
		p[#p + 1] = ""
	end
	if #r.now > 0 then
		p[#p + 1] = HEAD .. ns:L("FTRAIN_NOW_FMT"):format(#r.now) .. "|r  " .. Money(r.total)
		for _, e in ipairs(r.now) do
			p[#p + 1] = Line(r.token, e)
			ids[#p] = e.id
			local note = TotemNote(r.token, e.id)
			if note then
				p[#p + 1] = "    " .. TOTEM .. note .. "|r"
			end
		end
		p[#p + 1] = "|cff9d9d9d" .. ns:L("FTRAIN_KEY_HINT") .. "|r"
	else
		p[#p + 1] = HEAD .. ns:L("FTRAIN_NOTHING") .. "|r"
	end
	if #r.needs > 0 then
		p[#p + 1] = ""
		p[#p + 1] = HEAD .. ns:L("FTRAIN_NEEDS_HEAD") .. "|r"
		for _, n in ipairs(r.needs) do
			p[#p + 1] = ns:L(n.fromQuest and "FTRAIN_NEEDS_QUEST_FMT" or "FTRAIN_NEEDS_FMT"):format(SpellName(n.e), n.first)
			ids[#p] = n.e.id
		end
	end
	if r.nextLevel then
		p[#p + 1] = ""
		p[#p + 1] = HEAD .. ns:L("FTRAIN_NEXT_FMT"):format(r.nextLevel) .. "|r"
		for _, e in ipairs(r.next) do
			p[#p + 1] = Line(r.token, e)
			ids[#p] = e.id
			local note = TotemNote(r.token, e.id)
			if note then
				p[#p + 1] = "    " .. TOTEM .. note .. "|r"
			end
		end
	end
	p[#p + 1] = ""
	p[#p + 1] = "|cff9d9d9d" .. ns:L("FTRAIN_FOOTER") .. "|r"
	return table.concat(p, "\n"), p, ids
end

ns.ForeverTrainerText = function(level) -- the offline check prints it
	return (Text(Compute(level)))
end

--- 17 Nov 2026 (the overview's trainer page, docs/forever/OVERZICHT_PRODUCT_PLAN_2026-11-17.md step 3, Rob: "ja doe
--- maar"): the same content as this window, as data. One row = { id, name, rank, cost (money text), key (gold key
--- label), where (short grey text when no key: passive / no key / own bar; it must fit the page's chip), whereTip (the
--- explanation, for the tooltip), passive, note (totem) }.
--- @return { have, total, short, now = rows, needs = { text, id }, nextLevel, next = rows, keyHint }
function ns.ForeverTrainerPageData(level)
	local r = Compute(level or (UnitLevel and UnitLevel("player")) or 1)
	local function Row(e)
		local full, bare = KeyFor(r.token, e.n)
		-- The chip shows the bare key ("1"); "1 (Bear Form)" would not fit it. The form goes in `where` (tooltip text).
		local key = bare or full
		local where = bare and full or nil
		local whereTip, passive = where, false
		if not key then
			if C_Spell and C_Spell.IsSpellPassive then
				local okP, p = pcall(C_Spell.IsSpellPassive, e.id)
				passive = okP and p == true
			end
			-- 28 Dec 2026 (Rob: "die tekst past er niet in"): the long texts ran over the price, so they moved to the tooltip.
			local short = passive and "FTRAIN_PASSIVE" or full == false and "FTRAIN_NO_KEY_SHORT" or "FTRAIN_OWN_BAR_SHORT"
			local long = passive and "FTRAIN_PASSIVE_TIP" or full == false and "FTRAIN_ON_PURPOSE" or "FTRAIN_OWN_BAR"
			where, whereTip = ns:L(short), ns:L(long)
		end
		return { id = e.id, name = SpellName(e), rank = RankText(e.id), cost = Money(e.c), key = key or nil, where = where,
			whereTip = whereTip, passive = passive, note = TotemNote(r.token, e.id), level = e.l }
	end
	local out = { have = GetMoney and GetMoney() or nil, total = r.total, now = {}, needs = {}, next = {},
		nextLevel = r.nextLevel, totalText = Money(r.total) }
	out.short = out.have and #r.now > 0 and out.have < r.total and Money(r.total - out.have) or nil
	out.haveText = out.have and Money(out.have) or nil
	for _, e in ipairs(r.now) do
		out.now[#out.now + 1] = Row(e)
	end
	for _, n in ipairs(r.needs) do
		out.needs[#out.needs + 1] = { id = n.e.id, text = ns:L(n.fromQuest and "FTRAIN_NEEDS_QUEST_FMT" or "FTRAIN_NEEDS_FMT")
			:format(SpellName(n.e), n.first) }
	end
	for _, e in ipairs(r.next) do
		out.next[#out.next + 1] = Row(e)
	end
	out.plan = MoneyPlanRows(r)
	local stuck = KnownTotemsMissing(r)
	out.totems = {}
	for _, g in ipairs(stuck) do
		out.totems[#out.totems + 1] = table.concat(g.names, ", ") .. ": " .. g.note
	end
	return out
end

local win
local MODEL_W = 170 -- the trainer model's panel; the window grows by this plus a gap when it shows
local BASE_W = 560
local PROF_SLOTS = 12 -- the profession buttons: 2 rows of 6 (ns.FOREVER_PROFS below has 12)
local PROF_BTN_W = 82

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverTrainer", UIParent, "BackdropTemplate")
	-- right-click: no longer opens by itself (the window stays reachable from the overview)
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FOV_Q_TRAINERAUTO" }) end
	f:SetSize(BASE_W, 530)
	f:SetPoint("CENTER", 0, 60)
	f:SetFrameStrata("DIALOG")
	f:SetBackdrop({
		bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
		tile = true, tileSize = 32, edgeSize = 32,
		insets = { left = 11, right = 12, top = 12, bottom = 11 },
	})
	f:SetBackdropColor(0.05, 0.05, 0.08, 0.97)
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", 22, -18)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -6, -6)
	-- The arrow button sits in the same window as the list (CLAUDE.md: the explanation in the same room as the button).
	local go = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	go:SetSize(210, 24)
	go:SetPoint("BOTTOMLEFT", 20, 16)
	go:SetText(ns:L("HOME_FOREVER_BTN_GO"))
	ns.FitButtonToText(go, 210, 300) -- 12 Nov 2026 (lint [28]); bottom-left of the trainer window, nothing beside it
	go:SetScript("OnClick", function()
		if ns.ForeverTrainerGo then
			ns.ForeverTrainerGo()
		end
	end)
	f.go = go
	f.goHint = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.goHint:SetPoint("LEFT", go, "RIGHT", 8, 0)
	f.goHint:SetPoint("RIGHT", f, "RIGHT", -20, 0)
	f.goHint:SetJustifyH("LEFT")
	-- Profession trainers (Rob, 8 Nov 2026, "Ja, zo bouwen"): two rows of buttons above the arrow button, your own
	-- professions first. A click sets the same arrow and cross as the class trainer; the tooltip says who and how far.
	f.profHead = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.profHead:SetPoint("BOTTOMLEFT", 22, 98)
	f.profBtns = {}
	for i = 1, PROF_SLOTS do
		local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		b:SetSize(PROF_BTN_W, 20)
		local row, col = math.floor((i - 1) / 6), (i - 1) % 6
		b:SetPoint("BOTTOMLEFT", 20 + col * (PROF_BTN_W + 4), 70 - row * 24)
		b:SetScript("OnClick", function(self)
			if self.prof and ns.ForeverTrainerGo then
				ns.ForeverTrainerGo(self.prof)
				if ns.ForeverTrainerWindowHint then
					ns.ForeverTrainerWindowHint(self.prof)
				end
			end
		end)
		b:SetScript("OnEnter", function(self)
			if GameTooltip and self.prof and ns.ForeverProfTooltip then
				GameTooltip:SetOwner(self, "ANCHOR_TOP")
				ns.ForeverProfTooltip(GameTooltip, self.prof)
				GameTooltip:Show()
			end
		end)
		b:SetScript("OnLeave", function()
			if GameTooltip then
				GameTooltip:Hide()
			end
		end)
		f.profBtns[i] = b
	end
	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	-- Fixed width (not anchored to the right edge): the window grows to the right when the trainer model shows.
	scroll:SetPoint("TOPLEFT", 22, -48)
	scroll:SetPoint("BOTTOMLEFT", 22, 118)
	scroll:SetWidth(BASE_W - 60)
	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(490, 10)
	scroll:SetScrollChild(child)
	-- One font string per line, so a spell line can carry its own hover area (Rob, 7 Nov 2026: "ik wil tooltips bij
	-- de spells"). Not |Hspell links in one text: links fail inside a ScrollFrame (PlayCardWindow.lua's note).
	f.rows, f.hot = {}, {}
	f.scroll, f.child = scroll, child
	-- Rob, 7 Nov 2026 ("Ja, bouw maar"): the nearest trainer as a turning 3D model on the right, like the boss and
	-- mount windows on retail. Creature id from MH's trainer list, HandyNotes or /mh trainer here. No id or no model:
	-- the panel stays away and the window keeps its old width (SetModelShown).
	local model = CreateFrame("PlayerModel", nil, f)
	model:SetPoint("TOPRIGHT", f, "TOPRIGHT", -22, -48)
	model:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -22, 70)
	model:SetWidth(MODEL_W)
	model:Hide()
	model:SetScript("OnUpdate", function(self, elapsed)
		self._facing = ((self._facing or 0.45) + elapsed * 0.6) % (2 * math.pi)
		if self.SetFacing then
			pcall(self.SetFacing, self, self._facing)
		end
	end)
	f.model = model
	f.modelName = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.modelName:SetPoint("TOP", model, "BOTTOM", 0, -4)
	f.modelName:SetWidth(MODEL_W)
	f.modelName:SetJustifyH("CENTER")
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	else
		tinsert(UISpecialFrames, f:GetName())
	end
	if ns.ForeverStyle and ns.ForeverStyle.SkinPanel then -- style A, opaque (Rob, 22 Nov 2026: "Doe maar vensters A")
		ns.ForeverStyle.SkinPanel(f)
	end
	f:Hide()
	win = f
	return f
end

local function SetModelShown(f, shown, name)
	f.model:SetShown(shown)
	f.modelName:SetText(shown and name or "")
	f.modelName:SetShown(shown)
	f:SetWidth(shown and (BASE_W + MODEL_W + 10) or BASE_W)
end

--- Put the nearest trainer in the model panel. `force` on opening the window: a model frame that was hidden can come
--- back empty, so it is set again (DungeonBossWindow.lua: "plaatje kwam pas na heen-en-weer bladeren").
local function ShowModel(f, force)
	local npc, name = nil, nil
	if ns.ForeverTrainerNearestNpc then
		npc, name = ns.ForeverTrainerNearestNpc()
	end
	if not force and npc == f.model._npc then
		return
	end
	f.model._npc = npc
	if not (npc and f.model.SetCreature) then
		SetModelShown(f, false)
		return
	end
	local function apply()
		f.model:ClearModel()
		f.model:SetCreature(npc)
		if f.model.SetPortraitZoom then
			f.model:SetPortraitZoom(0) -- the whole figure, not a face
		end
		if f.model.SetCamDistanceScale then
			f.model:SetCamDistanceScale(1.0)
		end
		if f.model.SetPosition then
			f.model:SetPosition(0, 0, 0)
		end
	end
	local ok = pcall(apply)
	SetModelShown(f, ok, name)
	if not (ok and C_Timer and C_Timer.After) then
		return
	end
	-- Models load async: set it once more, then hide the panel if still nothing loaded (no empty black box).
	C_Timer.After(0.2, function()
		if f.model._npc == npc and f:IsShown() then
			pcall(apply)
		end
	end)
	C_Timer.After(1.5, function()
		if f.model._npc ~= npc or not f.model.GetModelFileID then
			return
		end
		local okF, fid = pcall(f.model.GetModelFileID, f.model)
		if okF and (fid == nil or fid == 0) then
			SetModelShown(f, false)
		end
	end)
end

local function Fill(level, force)
	local f = Build()
	ShowModel(f, force)
	local r = Compute(level or UnitLevel("player"))
	f.title:SetText(ns:L("FTRAIN_TITLE_FMT"):format(r.level))
	f.go:SetText(ns:L("HOME_FOREVER_BTN_GO")) -- the language can change while the window exists
	local _, lines, ids = Text(r)
	local y = -4
	for i, s in ipairs(lines) do
		local fs = f.rows[i]
		if not fs then
			fs = f.child:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
			fs:SetWidth(480)
			fs:SetJustifyH("LEFT")
			if ns.ForeverStyle and ns.ForeverStyle.SkinPart then
				ns.ForeverStyle.SkinPart(fs)
			end
			f.rows[i] = fs
		end
		fs:ClearAllPoints()
		fs:SetPoint("TOPLEFT", f.child, "TOPLEFT", 4, y)
		fs:SetText(s ~= "" and s or " ")
		fs:Show()
		local h = s ~= "" and fs:GetStringHeight() or 6
		local hot = f.hot[i]
		if ids[i] then
			if not hot then
				hot = CreateFrame("Button", nil, f.child)
				hot:SetScript("OnEnter", function(self)
					if not GameTooltip then
						return
					end
					GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
					local ok = pcall(GameTooltip.SetSpellByID, GameTooltip, self.spellId)
					if ok then
						GameTooltip:Show()
					else
						GameTooltip:Hide()
					end
				end)
				hot:SetScript("OnLeave", function()
					if GameTooltip then
						GameTooltip:Hide()
					end
				end)
				f.hot[i] = hot
			end
			hot.spellId = ids[i]
			hot:ClearAllPoints()
			hot:SetPoint("TOPLEFT", fs, "TOPLEFT")
			hot:SetSize(math.min(480, math.max(20, fs:GetStringWidth())), math.max(10, h))
			hot:Show()
		elseif hot then
			hot:Hide()
		end
		y = y - h - 3
	end
	for i = #lines + 1, #f.rows do
		f.rows[i]:Hide()
		if f.hot[i] then
			f.hot[i]:Hide()
		end
	end
	f.child:SetHeight(-y + 16)
	f.scroll:SetVerticalScroll(0)
	f.goHint:SetText(ns.ForeverTrainerNearestText and ns.ForeverTrainerNearestText() or "")
	-- Profession buttons: yours first (gold), then the rest in the usual order.
	f.profHead:SetText(ns:L("FTRAIN_PROF_HEAD"))
	local mine = ns.ForeverMyProfessions and ns.ForeverMyProfessions() or {}
	local order = {}
	for _, p in ipairs(ns.FOREVER_PROFS or {}) do
		if mine[p[1]] then
			order[#order + 1] = p[1]
		end
	end
	for _, p in ipairs(ns.FOREVER_PROFS or {}) do
		if not mine[p[1]] then
			order[#order + 1] = p[1]
		end
	end
	for i, b in ipairs(f.profBtns) do
		local key = order[i]
		b.prof = key
		if key then
			local nm = ns.ForeverProfName and ns.ForeverProfName(key, mine) or key
			b:SetText(mine[key] and ("|cffffd100" .. nm .. "|r") or nm)
			local fs = b:GetFontString()
			if fs then
				fs:SetWidth(PROF_BTN_W - 8)
				fs:SetWordWrap(false)
			end
			b:Show()
		else
			b:Hide()
		end
	end
	return f, r
end

--- The tooltip of a profession button: your rank, the trainer the arrow would pick, and the distance.
function ns.ForeverProfTooltip(tt, prof)
	local mine = ns.ForeverMyProfessions and ns.ForeverMyProfessions() or {}
	tt:AddLine(ns.ForeverProfName(prof, mine))
	local m = mine[prof]
	if m and m.rank and m.maxRank then
		tt:AddLine(ns:L("FTRAIN_PROF_TIP_YOURS"):format(m.rank, m.maxRank), 1, 1, 1)
	elseif not m then
		tt:AddLine(ns:L("FTRAIN_PROF_TIP_NEW"), 1, 1, 1)
	end
	local best, dist, _, why, min = ns.ForeverProfTrainerNearest(prof)
	if best then
		tt:AddLine(ns:L("FTRAIN_PROF_TIP_NEAREST"):format(best.name or "?", ns.ForeverTrainerHowFar(dist, min)), 0.6, 1, 0.6)
		if best.max then
			tt:AddLine(ns:L("FTRAIN_PROF_TIP_MAX"):format(best.max), 0.8, 0.8, 0.8)
		end
		tt:AddLine(ns:L("FTRAIN_PROF_TIP_CLICK"), 0.6, 0.6, 0.6)
	else
		tt:AddLine(ns.ForeverTrainerWhyText and ns.ForeverTrainerWhyText(why) or why, 1, 0.5, 0.5)
	end
end

function ns.ShowForeverTrainer(level)
	-- 17 Nov 2026 (product plan step 4): the start page, rooms and tools open the overview's trainer page now. Only a
	-- call with a level (none left in MH) still draws this window.
	if level == nil and ns.ShowForeverOverviewPage then
		ns.ShowForeverOverviewPage("trainer")
		return
	end
	local f = Fill(level, true)
	f:Show()
	-- The money line follows your purse while the window is open (buy at the trainer, loot, sell).
	if not f.moneyWatch then
		f.moneyWatch = true
		f:RegisterEvent("PLAYER_MONEY")
		f:SetScript("OnEvent", function(self)
			if self:IsShown() then
				Fill(self.level)
			end
		end)
	end
	f.level = level
	-- Rank texts load on demand; fill once more when the client has them (AFGELEID: the first call can miss some).
	if C_Timer and C_Timer.After then
		C_Timer.After(0.5, function()
			if f:IsShown() then
				Fill(level)
			end
		end)
	end
end

local PREFIX = "|cffffcc00Midnight Helper:|r "

--------------------------------------------------------------------------------
-- Step 2: the arrow to your class trainer (Rob, 7 Nov 2026: "alle drie, en eigenlijk vind ik dat we gewoon die van
-- handy notes moeten kunnen gebruiken !!"). Three sources, nearest wins:
--   1. places YOU recorded with /mh trainer here (MidnightHelperDB, per class, every character of that class);
--   2. HandyNotes: Class Trainers, when it is installed: read from that addon WHILE YOU PLAY. Its data is All Rights
--      Reserved, so MH never copies it into its own files; it only asks the addon the player already has.
--   3. ns.FOREVER_TRAINER_SPOTS (ForeverTrainerSpots.lua: 218 class trainers, our own list from Wowhead's Forever NPC
--      pages, checked against Zygor; works for everyone, also without HandyNotes).
--------------------------------------------------------------------------------

local function PlayerSide()
	local f = UnitFactionGroup and UnitFactionGroup("player")
	return (f == "Alliance" and "A") or (f == "Horde" and "H") or nil
end

--- map + x/y (0-100) → continent id and world x/y, or nil.
local function World(map, x, y)
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then
		return nil
	end
	local ok, cont, pos = pcall(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(x / 100, y / 100))
	if not ok or not cont or not pos then
		return nil
	end
	local okXY, wx, wy = pcall(pos.GetXY, pos)
	if not okXY or not wx or (issecretvalue and (issecretvalue(wx) or issecretvalue(wy) or issecretvalue(cont))) then
		return nil
	end
	return cont, wx, wy
end

--- Where the player stands: map, x, y (0-100), or nil.
local function PlayerPlace()
	local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if not map or not C_Map.GetPlayerMapPosition then
		return nil
	end
	local ok, pos = pcall(C_Map.GetPlayerMapPosition, map, "player")
	if not ok or not pos then
		return nil
	end
	local okXY, x, y = pcall(pos.GetXY, pos)
	if not okXY or not x or (issecretvalue and (issecretvalue(x) or issecretvalue(y))) then
		return nil
	end
	return map, x * 100, y * 100
end

local function Spots()
	local db = ns.db
	if not db then
		return {}
	end
	db.foreverTrainerSpots = db.foreverTrainerSpots or {}
	return db.foreverTrainerSpots
end

--- The HandyNotes: Class Trainers addon object, or nil. Its points table is
--- points[uiMapID][XXXXYYYY] = { npc, class, side = "A"/"H"/"N", name, kind, title } (read from its Data.lua header).
local function HandyNotesTrainers()
	local AceAddon = LibStub and LibStub("AceAddon-3.0", true)
	local addon = AceAddon and AceAddon:GetAddon("HandyNotes_ClassTrainers", true)
	if type(addon) == "table" and type(addon.points) == "table" then
		return addon
	end
	return nil
end

--- One NPC's place in HandyNotes: Class Trainers, read now and never stored (ForeverClassQuests.lua; Rob 22 Nov 2026 via
--- sparring: "Plekken b"): x, y (0-100), or nil, nil and why.
function ns.ForeverHandyNotesPlace(npc, map)
	local hn = HandyNotesTrainers()
	if not hn then
		return nil, nil, "not installed, switched off or unreadable"
	end
	local nodes = hn.points[map]
	local x, y, n = nil, nil, 0
	for coord, node in pairs(type(nodes) == "table" and nodes or {}) do
		if type(coord) == "number" and type(node) == "table" and tonumber(node.npc) == npc then
			n = n + 1
			x, y = math.floor(coord / 10000) / 100, (coord % 10000) / 100
		end
	end
	if n ~= 1 then
		return nil, nil, n == 0 and "no place for this NPC" or "more than one place"
	end
	if x <= 0 or y <= 0 or x >= 100 or y >= 100 then
		return nil, nil, "unreadable"
	end
	return x, y
end

--------------------------------------------------------------------------------
-- Profession trainers (Rob, 8 Nov 2026: "ik heb al herbalism, ik wil alchemie leren. Dat ik daar gewoon de alchemie
-- trainer kan vinden" → "Ja, zo bouwen"). Same arrow and cross as the class trainer; the places come from
-- ForeverProfTrainerSpots.lua (our own list from Wowhead's Forever NPC pages, checked against Zygor) and from
-- /mh trainer here <profession>. HandyNotes: Class Trainers has no profession trainers (GEMETEN: 0 hits for them).
--------------------------------------------------------------------------------

-- key, skill line id, English name. The ids are the ones Zygor's Forever Profession.lua uses with GetProfessionInfo
-- (AFGELEID until /mh trainer check prints them from the client). GEMETEN 11 Nov 2026 for 129 First Aid, 185 Cooking,
-- 164 Blacksmithing and 186 Mining: Rob's /mh usedfor printed them from GetProfessionInfo. The other eight: still AFGELEID.
local PROFS = {
	{ "ALCHEMY", 171, "Alchemy" }, { "BLACKSMITHING", 164, "Blacksmithing" }, { "ENCHANTING", 333, "Enchanting" },
	{ "ENGINEERING", 202, "Engineering" }, { "HERBALISM", 182, "Herbalism" }, { "LEATHERWORKING", 165, "Leatherworking" },
	{ "MINING", 186, "Mining" }, { "SKINNING", 393, "Skinning" }, { "TAILORING", 197, "Tailoring" },
	{ "COOKING", 185, "Cooking" }, { "FIRSTAID", 129, "First Aid" }, { "FISHING", 356, "Fishing" },
}
local PROF_BY_LINE, PROF_ENGLISH = {}, {}
for _, p in ipairs(PROFS) do
	PROF_BY_LINE[p[2]] = p[1]
	PROF_ENGLISH[p[1]] = p[3]
end
ns.FOREVER_PROFS = PROFS

local function Readable(v)
	return v ~= nil and not (issecretvalue and issecretvalue(v))
end

--- This character's professions: [key] = { name, rank, maxRank }, plus a reason when the client gave nothing.
local function MyProfessions()
	local out = {}
	if not (GetProfessions and GetProfessionInfo) then
		return out, "the game has no GetProfessions here"
	end
	local ok, a, b, c, d, e, f = pcall(GetProfessions)
	if not ok then
		return out, "GetProfessions failed"
	end
	local idx = { a, b, c, d, e, f }
	for i = 1, 6 do
		if idx[i] then
			local okI, name, _, rank, maxRank, _, _, line = pcall(GetProfessionInfo, idx[i])
			local key = okI and Readable(line) and PROF_BY_LINE[line]
			if key then
				out[key] = { name = Readable(name) and name or nil, rank = Readable(rank) and rank or nil,
					maxRank = Readable(maxRank) and maxRank or nil, line = line }
			end
		end
	end
	return out
end
ns.ForeverMyProfessions = MyProfessions

--- The name THIS client shows for a profession (CLAUDE.md: client name wins), English when the client does not say.
local function ProfName(key, mine)
	mine = mine or MyProfessions()
	if mine[key] and mine[key].name then
		return mine[key].name
	end
	for _, p in ipairs(PROFS) do
		if p[1] == key and C_TradeSkillUI and C_TradeSkillUI.GetTradeSkillDisplayName then
			local ok, nm = pcall(C_TradeSkillUI.GetTradeSkillDisplayName, p[2])
			if ok and type(nm) == "string" and nm ~= "" and Readable(nm) then
				return nm
			end
		end
	end
	return PROF_ENGLISH[key] or key
end
ns.ForeverProfName = ProfName

--- Which trainer rank this character needs: nil = any trainer will do. You can train the next rank once you are
--- 25 below your cap (Classic: Journeyman at 50, Expert at 125, Artisan at 200; AFGELEID for Forever, see the research
--- doc). Below that, any trainer of that profession has your recipes. A new profession: any trainer.
local function NeedRank(key, mine)
	local m = (mine or MyProfessions())[key]
	if not (m and m.rank and m.maxRank) or m.maxRank >= 300 then
		return nil
	end
	if m.rank >= m.maxRank - 25 then
		return m.maxRank + 75
	end
	return nil
end

--- Which profession a word means: the key, the English name, or this client's name ("alchemy", "first aid", "alchimie").
local function ProfFromWord(word)
	word = (word or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
	if word == "" then
		return nil
	end
	local mine = MyProfessions()
	for _, p in ipairs(PROFS) do
		if word == p[1]:lower() or word == p[3]:lower() or word == ProfName(p[1], mine):lower() then
			return p[1]
		end
	end
	return nil
end
ns.ForeverProfFromWord = ProfFromWord

--- A place we saw the NPC from (ForeverSeenPlaces.lua) replaces the rounded list value, same map only (Rob, 11 Nov 2026:
--- the arrow to Aramis Hammerhand pointed 12 m off). Marked `seen` so /mh trainer check can show it.
local function FixPlaces(out)
	if not ns.ForeverPlaceFix then
		return out
	end
	for _, s in ipairs(out) do
		local x, y, seen = ns.ForeverPlaceFix(s.npc, s.map, s.x, s.y)
		if seen then
			s.x, s.y, s.seen = x, y, true
		end
	end
	return out
end

--- Every known trainer place for this character: { map, x, y, name, src }. `prof` = a profession key, or nil for the
--- class trainer. For a profession, trainers that cannot teach the rank you need are left out (counted in `dropped`).
local function Candidates(token, prof, all)
	local out, side = {}, PlayerSide()
	if prof then
		local need, dropped = NeedRank(prof), 0
		-- `all` (the Profession trainers window): keep the low-rank trainers too, marked `low`, so the list shows every
		-- trainer near you and says which one cannot teach your next rank.
		for _, s in ipairs(Spots()["PROF_" .. prof] or {}) do
			out[#out + 1] = { map = s.map, x = s.x, y = s.y, name = s.name, npc = s.npc, src = "yours" }
		end
		for _, s in ipairs((ns.FOREVER_PROF_TRAINER_SPOTS or {})[prof] or {}) do
			-- Only rows with a place and a readable rank: max = nil is a recipe seller or a page without a Teaches tab
			-- (research doc, open rows 5 and 6), and Annora (inside Uldaman) has no coordinates.
			if s.max and s.map and s.x and s.y and (not s.side or s.side == "both" or s.side == side) then
				local low = need and s.max and s.max < need
				if low and not all then
					dropped = dropped + 1
				else
					out[#out + 1] = { map = s.map, x = s.x, y = s.y, name = s.name, npc = s.npc, src = "MH list",
						measured = s.measured, max = s.max, low = low or nil }
				end
			end
		end
		return FixPlaces(out), dropped, need
	end
	for _, s in ipairs(Spots()[token] or {}) do
		out[#out + 1] = { map = s.map, x = s.x, y = s.y, name = s.name, npc = s.npc, src = "yours" }
	end
	local hn = HandyNotesTrainers()
	if hn then
		for map, nodes in pairs(hn.points) do
			if type(nodes) == "table" then
				for coord, node in pairs(nodes) do
					if type(node) == "table" and node.class == token and not node.kind and type(coord) == "number"
						and (node.side == "N" or node.side == side) then
						out[#out + 1] = { map = map, x = math.floor(coord / 10000) / 100, y = (coord % 10000) / 100,
							name = node.name, npc = tonumber(node.npc), src = "HandyNotes" }
					end
				end
			end
		end
	end
	for _, s in ipairs((ns.FOREVER_TRAINER_SPOTS or {})[token] or {}) do
		if not s.side or s.side == "N" or s.side == side then
			out[#out + 1] = { map = s.map, x = s.x, y = s.y, name = s.name, npc = s.npc, src = "MH list",
				measured = s.measured }
		end
	end
	return FixPlaces(out)
end
ns.ForeverTrainerCandidates = Candidates -- the offline check calls it

--- The nearest trainer on the player's continent: the candidate, its distance (yards), and how many were looked at.
--- One place per trainer (the coordinate rule: a place measured in game > HandyNotes > a guide; one value per place).
--- Rob, 8 Nov 2026: standing next to Dark Cleric Duesten, the arrow said "12 m" and pointed into the wall. Nearest-wins
--- had picked the HandyNotes point ([was in HandyNotes]) over MH's own (31.11, 66.07, measured by Rob) because it was a few
--- yards closer from where he typed /mh trainer go. Same NPC id = same trainer: keep only the best source.
--- seen (0): the place MH stored when you talked to this NPC (ForeverSeenPlaces.lua) beats everything (Rob, 11 Nov 2026).
local SRC_RANK = { seen = 0, yours = 1, measured = 2, HandyNotes = 3, ["MH list"] = 4 }
local function OnePerTrainer(all)
	local best = {}
	for _, c in ipairs(all) do
		if c.npc then
			local rank = SRC_RANK[(c.seen and "seen") or (c.measured and "measured") or c.src] or 9
			local b = best[c.npc]
			if not b or rank < b.rank then
				best[c.npc] = { rank = rank, c = c }
			end
		end
	end
	local out = {}
	for _, c in ipairs(all) do
		if not c.npc or best[c.npc].c == c then
			out[#out + 1] = c
		end
	end
	return out
end

--------------------------------------------------------------------------------
-- Trainers with a short list (Rob, 19 Nov 2026, Troll mage level 10: "Hij brengt me naar de dichtstbijzijnde trainer,
-- maar ik kan helemaal niks leren. Help"). Mai'ah in Valley of Trials showed only spells he knew, with every filter
-- on (GEMETEN, his screenshots): a starting-zone trainer teaches the low levels only. So:
--   * at every class trainer MH reads the whole list (filters on for a moment, then back) and remembers the highest
--     level it teaches: MidnightHelperDB.foreverTrainerCap[npc] = { cap = level, seen = your level then };
--   * the arrow skips a trainer whose cap is below the highest spell you can learn now;
--   * standing at such a trainer, MH says so in chat and names the nearest trainer that can teach you.
-- A cap is a fact about the NPC, so it counts for every character. Rows from FOREVER_TRAINER_SPOTS may carry a
-- measured `cap` too (so the first visit is already right).
--------------------------------------------------------------------------------
local capState = { last = "no class trainer opened yet this session" }

local function StaticCap(npc)
	for _, rows in pairs(ns.FOREVER_TRAINER_SPOTS or {}) do
		for _, s in ipairs(rows) do
			if s.npc == npc and s.cap then
				return s.cap
			end
		end
	end
	return nil
end

--- 24 Nov 2026 (Rob, Horde warlock in Durotar: "Ik sta op dit moment bij mijn warlock trainer, maar hij stuurt me een heel
--- andere kant op." — the arrow said Mirket in Orgrimmar, 1421 m). GEMETEN in his SavedVariables: Dhugru Gorelust (Razor
--- Hill) cap 6 seen 6, and the same "cap = your level" for Kardris 14/14, Narm 12/12, Sian'tsu 16/16, Nartok 4/4 — town
--- trainers that teach to 60. The trainer list showed only spells up to the player's own level, so "the highest level in
--- the list" was his level, not the trainer's. A measured cap therefore only counts when it is BELOW the level it was
--- seen at (the trainer had less than you could already learn: Mai'ah, cap 6 at level 10), and it never lowers the
--- measured static cap of the list (Lanka Farshot read 1 at level 2: hunters have no level-2 spell).
--- @return cap (or nil), source ("measured" / "list" / why it was not used)
local function TrainerCap(npc)
	if type(npc) ~= "number" then
		return nil
	end
	local static = StaticCap(npc)
	local seen = ns.db and ns.db.foreverTrainerCap and ns.db.foreverTrainerCap[npc]
	if type(seen) == "table" and type(seen.cap) == "number" then
		local at = tonumber(seen.seen)
		if at and seen.cap < at then
			if static and static > seen.cap then
				return static, "list"
			end
			return seen.cap, "measured"
		end
		-- cap >= the level it was seen at: the list may just have stopped at your level. Not proof; the list decides.
		return static, static and "list" or ("measured " .. seen.cap .. " at level " .. tostring(at) .. ": not proof")
	end
	return static, static and "list" or nil
end
ns.ForeverTrainerCap = TrainerCap -- the offline check calls it

--- The level a trainer must teach up to for you: the highest spell you can learn right now (nil = nothing to learn).
local function NeedLevel(token)
	local r = Compute(UnitLevel("player"))
	if r.token ~= token then
		return nil
	end
	local need
	for _, e in ipairs(r.now) do
		if not need or e.l > need then
			need = e.l
		end
	end
	return need
end

local lastChoice = "no trainer chosen yet this session" -- /mh trainer check: which trainer and why (26 Nov 2026)
function ns.ForeverTrainerLastChoice()
	return lastChoice
end

local function Nearest(token, prof)
	local cands, dropped = Candidates(token, prof)
	local all = OnePerTrainer(cands)
	if #all == 0 and dropped and dropped > 0 then
		-- Every trainer in the list stops below your next rank (Cooking, First Aid and Fishing past 150 on Wowhead).
		return nil, nil, 0, "no trainer teaches your next rank"
	end
	if not prof then
		local need = NeedLevel(token)
		if need then
			local keep, skipped, names = {}, 0, {}
			for _, c in ipairs(all) do
				local cap, src = TrainerCap(c.npc)
				if cap and cap < need then
					skipped = skipped + 1
					names[#names + 1] = ("%s (cap %d, %s)"):format(tostring(c.name), cap, tostring(src))
				else
					keep[#keep + 1] = c
				end
			end
			if #keep > 0 then
				all = keep
			end
			capState.skipped = skipped
			capState.need = need
			capState.skippedNames = names -- /mh trainer check (24 Nov 2026)
		end
	end
	local map, px, py = PlayerPlace()
	local cont, wx, wy
	if map then
		cont, wx, wy = World(map, px, py)
	end
	if not cont then
		return nil, nil, #all, "your position cannot be read here"
	end
	-- 26 Nov 2026 (Rob, Druid in Orgrimmar: "nu wil die me naar 4493 meter verderop sturen, dat moet beter kunnen"): pick
	-- the trainer with the shortest TRAVEL TIME from the travel planner (ForeverTravel.lua: walking, boats, zeppelins,
	-- your teleports such as Teleport: Moonglade), on every continent; the straight line below is only the fallback when
	-- the planner cannot tell. 5th/6th return: minutes (planner units, AFGELEID) and "plan"/"walk".
	if ns.ForeverTravelMinutes then
		local best, bestMin, bestHow
		for _, c in ipairs(all) do
			if c.map and c.x and c.y then
				local ok, m, how = pcall(ns.ForeverTravelMinutes, c.map, c.x, c.y)
				if ok and m and (not bestMin or m < bestMin) then
					best, bestMin, bestHow = c, m, how
				end
			end
		end
		if best then
			local d
			local cc, cx, cy = World(best.map, best.x, best.y)
			if cc == cont then
				d = math.floor(math.sqrt((cx - wx) ^ 2 + (cy - wy) ^ 2) + 0.5)
			end
			lastChoice = ("%s by travel time: about %.1f min (%s, %d places compared)"):format(tostring(best.name),
				bestMin, bestHow, #all)
			return best, d, #all, nil, bestMin, bestHow
		end
		lastChoice = "travel planner gave no time for any trainer: straight line on this continent"
	else
		lastChoice = "no travel planner: straight line on this continent"
	end
	local best, bestD
	for _, c in ipairs(all) do
		local cc, cx, cy = World(c.map, c.x, c.y)
		if cc == cont then
			local d = math.sqrt((cx - wx) ^ 2 + (cy - wy) ^ 2)
			if not bestD or d < bestD then
				best, bestD = c, d
			end
		end
	end
	if not best then
		return nil, nil, #all, (#all == 0) and "no trainer places known yet" or "none on this continent"
	end
	return best, math.floor(bestD + 0.5), #all -- whole yards: %d needs an integer
end

--- "141 yards" or "129 meters", the same unit as the route arrow (setting "Show route distance in meters";
--- Rob, 7 Nov 2026: "wil je hem op meters zetten trouwens").
local function Distance(yards)
	if ns.GetNativeArrowMeters and ns.GetNativeArrowMeters() then
		local m = math.floor(yards * 0.9144 + 0.5)
		return ns:LN("FTRAIN_METERS_FMT", m, m)
	end
	return ns:LN("FTRAIN_YARDS_FMT", yards, yards)
end

-- The source names as the player reads them ("HandyNotes" is an addon's name and stays).
local SRC_KEY = { yours = "FTRAIN_SRC_YOURS", ["MH list"] = "FTRAIN_SRC_MH" }
local WHY_KEY = {
	["your position cannot be read here"] = "FTRAIN_WHY_POS",
	["no trainer places known yet"] = "FTRAIN_WHY_NONE",
	["none on this continent"] = "FTRAIN_WHY_CONT",
	["no trainer teaches your next rank"] = "FTRAIN_WHY_RANK",
}

ns.ForeverTrainerDistance = Distance

--- 26 Nov 2026: "about 3 min" when the travel planner chose (minutes), else the straight distance.
local function HowFar(dist, min)
	if min then
		return ns:L("FTRAIN_MIN_FMT"):format(math.max(1, math.floor(min + 0.5)))
	end
	return dist and Distance(dist) or "?"
end
ns.ForeverTrainerHowFar = HowFar
function ns.ForeverTrainerWhyText(why)
	return WHY_KEY[why] and ns:L(WHY_KEY[why]) or why
end

--- After a profession button: the line under the arrow button says where it now points.
function ns.ForeverTrainerWindowHint(prof)
	if not (win and win:IsShown()) then
		return
	end
	local best, dist, _, why, min = Nearest(Token(), prof)
	if best then
		win.goHint:SetText(ns:L("FTRAIN_PROF_ARROW_FMT"):format(ProfName(prof), best.name or "?", HowFar(dist, min)))
	else
		win.goHint:SetText(ns.ForeverTrainerWhyText(why))
	end
end

--- The nearest trainer's creature id and name, for the window's 3D model; nil when unknown.
function ns.ForeverTrainerNearestNpc()
	local best = Nearest(Token())
	if best and type(best.npc) == "number" and best.npc > 0 then
		return best.npc, best.name
	end
	return nil
end

--- One line under the window's button: where it would take you, or what is missing.
function ns.ForeverTrainerNearestText()
	local best, dist, _, why, min = Nearest(Token())
	if best then
		local src = SRC_KEY[best.src] and ns:L(SRC_KEY[best.src]) or best.src
		return ns:L("FTRAIN_NEAREST_FMT"):format(best.name or ns:L("FTRAIN_YOUR_TRAINER"), HowFar(dist, min), src)
	end
	return ns:L("FTRAIN_WHY_FMT"):format(WHY_KEY[why] and ns:L(WHY_KEY[why]) or why)
end

--- The nearest trainer of a profession: the candidate, distance (yards), places looked at, why-not.
function ns.ForeverProfTrainerNearest(prof)
	return Nearest(Token(), prof)
end

--- Every trainer of a profession on your side, for the Profession trainers window (ForeverProfTrainers.lua).
--- Returns a list of { c = candidate, dist = yards or nil (other continent / unreadable), zone = map name }, nearest
--- first and the other continents after it (by zone), plus the rank you need (nil = any) and whether your own position
--- could be read. `c.low` = this trainer cannot teach your next rank.
function ns.ForeverProfTrainerList(prof)
	local all = OnePerTrainer((Candidates(Token(), prof, true)))
	local map, px, py = PlayerPlace()
	local cont, wx, wy
	if map then
		cont, wx, wy = World(map, px, py)
	end
	local out = {}
	for _, c in ipairs(all) do
		local d
		if cont and c.map and c.x and c.y then
			local cc, cx, cy = World(c.map, c.x, c.y)
			if cc == cont then
				d = math.floor(math.sqrt((cx - wx) ^ 2 + (cy - wy) ^ 2) + 0.5)
			end
		end
		local zone
		if c.map and C_Map and C_Map.GetMapInfo then
			local ok, info = pcall(C_Map.GetMapInfo, c.map)
			if ok and type(info) == "table" and Readable(info.name) then
				zone = info.name
			end
		end
		out[#out + 1] = { c = c, dist = d, zone = zone or ("map " .. tostring(c.map)) }
	end
	table.sort(out, function(a, b)
		if a.dist and b.dist then
			return a.dist < b.dist
		elseif a.dist or b.dist then
			return a.dist ~= nil
		end
		if a.zone ~= b.zone then
			return a.zone < b.zone
		end
		return (a.c.name or "") < (b.c.name or "")
	end)
	return out, NeedRank(prof), cont ~= nil
end

function ns.ForeverTrainerGo(prof)
	-- Rob, 8 Nov 2026 (BugSack): the start page's arrow button calls this as its OnClick, so `prof` was the Button.
	-- Only a profession key counts; anything else means the class trainer.
	if type(prof) ~= "string" then
		prof = nil
	end
	local token = Token()
	local best, dist, n, why, min = Nearest(token, prof)
	if not best then
		if prof then
			print(PREFIX .. ("trainer arrow (%s): %s. Stand next to the trainer and type /mh trainer here %s.")
				:format(ProfName(prof), why, PROF_ENGLISH[prof]:lower()))
		else
			print(PREFIX .. "trainer arrow: " .. why .. ". Stand next to your trainer and type /mh trainer here " ..
				"(or install HandyNotes: Class Trainers).")
		end
		return false
	end
	return ns.ForeverTrainerGoTo(best, dist, n, prof, min)
end

--- Set the arrow and the cross to one trainer place (the nearest from ForeverTrainerGo, or the one the player picked in
--- the Profession trainers window). `dist` may be nil (another continent).
function ns.ForeverTrainerGoTo(best, dist, n, prof, min)
	if not (best and best.map and best.x and best.y) then
		return false
	end
	if not (ns.SetBlizzardUserWaypoint and ns.SetBlizzardUserWaypoint(best.map, best.x, best.y)) then
		if not ns._mhWaypointYielded then -- the Forever Leveling Guide steers: Core already said why
			print(PREFIX .. "trainer arrow: the game does not allow a waypoint on that map.")
		end
		return false
	end
	local label = (best.name or (prof and ProfName(prof)) or "Class trainer") ..
		(prof and (" (" .. ProfName(prof) .. ")") or " (trainer)")
	-- arriveYards: the arrow stays until 5 yd (NativeArrow's default is 20 yd; Rob, 8 Nov 2026: at ~15 m "is mijn pijl
	-- al weg ... dan moet ik alsnog zoeken"). Talking to the trainer ends the route too (TRAINER_SHOW below).
	-- trainerNpc/trainerName: so TRAINER_SHOW only ends the route at THIS trainer (Rob, 9 Nov 2026: a fishing trainer on
	-- the way to the leatherworker took the arrow away).
	-- nearKey: within 20 yd the arrow adds "you're there, look around" (Rob, 11 Nov 2026: the arrow pointed 12 m off,
	-- through a wall, because the list place was rounded). best.x/y may already be the place we saw him from.
	ns.lastTarget = { mapID = best.map, x = best.x, y = best.y, name = label, via = "/mh trainer go", arriveYards = 5,
		trainerNpc = (type(best.npc) == "number" and best.npc > 0) and best.npc or nil, trainerName = best.name,
		nearKey = "FARROW_NEAR_NPC", nearYards = 20 }
	ns._mhRouteOwner = "waypoint"
	if dist or min then
		print(PREFIX .. ("arrow set to %s, about %s (%s, %d places known)."):format(label, HowFar(dist, min), best.src,
			n or 0))
	else
		print(PREFIX .. ("arrow set to %s (%s)."):format(label, best.src))
	end
	-- 26 Nov 2026: the way there in words, the same sentence as Find and Dungeons ("cast Teleport: Moonglade. (about
	-- 3 min)"); the arrow itself follows the same plan step by step (NativeArrow + ForeverTravel).
	if ns.ForeverTravelSentence then
		local okS, s = pcall(ns.ForeverTravelSentence, best.map, best.x, best.y)
		if okS and type(s) == "string" and s ~= "" then
			print(PREFIX .. ns:L("FWEAP_ROUTE_LABEL") .. " " .. s)
		end
	end
	if ns.ForeverTrainerMark then
		ns.ForeverTrainerMark(best)
	end
	return true
end

--- /mh trainer here: remember where this class's trainer stands (your target, or just this spot).
local function RecordHere(prof)
	local token = prof and ("PROF_" .. prof) or Token()
	local map, x, y = PlayerPlace()
	if not (map and token) then
		print(PREFIX .. "trainer here: your position cannot be read here.")
		return
	end
	local name = UnitExists and UnitExists("target") and UnitName("target") or nil
	local npc
	local guid = name and UnitGUID and UnitGUID("target")
	if type(guid) == "string" and not (issecretvalue and issecretvalue(guid)) then
		-- Fields 2-5 loose: Forever 1.60.1 (and 12.1.7 later) obfuscate the server and spawn id, form not documented.
		npc = tonumber(guid:match("^Creature%-[^%-]+%-[^%-]+%-[^%-]+%-[^%-]+%-(%d+)"))
	end
	local list = Spots()
	list[token] = list[token] or {}
	table.insert(list[token], { map = map, x = math.floor(x * 100 + 0.5) / 100, y = math.floor(y * 100 + 0.5) / 100,
		name = name, npc = npc, at = time and time() or nil })
	if prof then
		print(PREFIX .. ("trainer here: saved %s at %.2f, %.2f on map %d as a %s trainer, for all your characters. " ..
			"/mh trainer forget %s removes the last one."):format(name or "this spot", x, y, map, ProfName(prof),
			PROF_ENGLISH[prof]:lower()))
		return
	end
	print(PREFIX .. ("trainer here: saved %s at %.2f, %.2f on map %d for every %s. /mh trainer forget removes the last one.")
		:format(name or "this spot", x, y, map, token:lower()))
end

local function ForgetLast(prof)
	local token = prof and ("PROF_" .. prof) or Token()
	local list = Spots()[token]
	if list and #list > 0 then
		local s = table.remove(list)
		print(PREFIX .. ("trainer: forgot %s (%.2f, %.2f)."):format(s.name or "that spot", s.x, s.y))
	else
		print(PREFIX .. (prof and "trainer: you have not saved a place for this profession." or
			"trainer: you have not saved a trainer place for this class."))
	end
end

--------------------------------------------------------------------------------
-- Step 3: a cross above the trainer when you get there (Rob, 8 Nov 2026: "kunnen wij ook ... een kruis bovenop de
-- trainer zetten, zodat we hem sneller kunnen zien als we aankomen?" → "Ja, bouw maar").
-- The same way as the rare skull in Rares.lua (Retail only): a texture on the trainer's nameplate frame, found by NPC
-- id (or by name when the place has no id). Not a real raid mark: those are protected since 12.0 and need the trainer
-- targeted first, which is the thing we are trying to help with. Nameplate addons (MF Nameplates) hide Blizzard's
-- UnitFrame, not the nameplate frame itself, so the cross should stay visible with them (AFGELEID from MF's
-- Driver.lua, not tested). It needs the game's friendly NPC nameplates. Gone when the trainer window opens, when
-- another route takes over, or after 20 minutes. /mh trainer mark prints what it decided and why (CLAUDE.md: a
-- module whose normal result is "nothing" needs a way to see that).
--------------------------------------------------------------------------------

local CROSS_TEX = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_7" -- the game's own cross marker picture
local MARK_TTL = 20 * 60
local mark -- { npc, name, at } while a trainer is marked
local markStats = { looked = 0, found = 0, secret = 0 }

local function MarkOn()
	return Settings().mark ~= false
end

local function FriendlyPlatesCVar()
	if not (C_CVar and C_CVar.GetCVar) then
		return nil
	end
	local ok, v = pcall(C_CVar.GetCVar, "nameplateShowFriendlyNpcs")
	if not ok or (issecretvalue and issecretvalue(v)) then
		return nil
	end
	return v
end

--- Is the mark still wanted? nil lastTarget = our route arrived: keep the cross, that is the moment it is for.
local function MarkActive()
	if not mark then
		return false, "no trainer marked"
	end
	if time() - mark.at > MARK_TTL then
		return false, "older than 20 minutes"
	end
	local lt = ns.lastTarget
	if lt and lt.via ~= "/mh trainer go" then
		return false, "another route took over"
	end
	return true
end

--- The NPC id of a nameplate unit; second value true when the game hides it (secret).
local function NpcOfUnit(unit)
	local guid = UnitGUID and UnitGUID(unit)
	if issecretvalue and issecretvalue(guid) then
		return nil, true
	end
	if type(guid) ~= "string" then
		return nil, false
	end
	-- Fields 2-5 loose, as in SpotLog.lua: the obfuscated server/spawn id need not be digits.
	return tonumber(guid:match("^Creature%-[^%-]+%-[^%-]+%-[^%-]+%-[^%-]+%-(%d+)")), false
end

local function NameOfUnit(unit)
	local ok, n = pcall(UnitName, unit)
	if not ok or (issecretvalue and issecretvalue(n)) or type(n) ~= "string" then
		return nil
	end
	return n
end

local function IsMarkedTrainer(unit)
	local npc, secret = NpcOfUnit(unit)
	if secret then
		markStats.secret = markStats.secret + 1
	end
	if mark.npc and npc then
		return npc == mark.npc
	end
	return mark.name ~= nil and NameOfUnit(unit) == mark.name
end

--- Is the trainer whose window just opened ("npc" unit) the one the route points at? By npc id, else by name, else by
--- standing within 15 yd of the route's spot. Cannot tell at all → true (the old behaviour: talking ends the route).
local ROUTE_TRAINER_YARDS = 15
local function IsRouteTrainer(lt)
	local npc = NpcOfUnit("npc")
	if lt.trainerNpc and npc then
		return npc == lt.trainerNpc
	end
	local name = NameOfUnit("npc")
	if lt.trainerName and name then
		return name == lt.trainerName
	end
	local tc, tx, ty = World(lt.mapID, lt.x, lt.y)
	local pm, px, py = PlayerPlace()
	local pc, wx, wy
	if pm then
		pc, wx, wy = World(pm, px, py)
	end
	if tc and pc then
		return tc == pc and ((tx - wx) ^ 2 + (ty - wy) ^ 2) <= ROUTE_TRAINER_YARDS ^ 2
	end
	return true
end

local function ShowCross(np, show)
	local t = np._mhTrainerCross
	if show then
		if not t then
			t = np:CreateTexture(nil, "OVERLAY")
			t:SetTexture(CROSS_TEX)
			t:SetSize(32, 32)
			t:SetPoint("BOTTOM", np, "TOP", 0, 4)
			np._mhTrainerCross = t
		end
		t:Show()
	elseif t then
		t:Hide()
	end
end

local function RefreshPlate(unit)
	if not (unit and C_NamePlate and C_NamePlate.GetNamePlateForUnit) then
		return
	end
	local np = C_NamePlate.GetNamePlateForUnit(unit)
	if not np or (np.IsForbidden and np:IsForbidden()) then
		return
	end
	local show = false
	-- In instances friendly plates belong to the game (forbidden frames); trainers are never there anyway.
	if MarkOn() and MarkActive() and not (IsInInstance and IsInInstance()) then
		markStats.looked = markStats.looked + 1
		show = IsMarkedTrainer(unit)
		if show then
			markStats.found = markStats.found + 1
		end
	end
	ShowCross(np, show)
end

local function EachPlateUnit(fn)
	if not (C_NamePlate and C_NamePlate.GetNamePlates) then
		return
	end
	for _, np in ipairs(C_NamePlate.GetNamePlates() or {}) do
		local unit = np.namePlateUnitToken or (np.UnitFrame and np.UnitFrame.unit)
		if unit then
			fn(unit, np)
		end
	end
end

local function RefreshAll()
	EachPlateUnit(RefreshPlate)
end

--- Called by ForeverTrainerGo with the trainer the arrow now points at.
function ns.ForeverTrainerMark(best)
	mark = { npc = (type(best.npc) == "number" and best.npc > 0) and best.npc or nil, name = best.name, at = time() }
	markStats = { looked = 0, found = 0, secret = 0 }
	if not MarkOn() then
		return
	end
	if not (mark.npc or mark.name) then
		mark = nil -- a place without id or name (/mh trainer here without a target): nothing to recognise him by
		return
	end
	if FriendlyPlatesCVar() == "0" then
		print(PREFIX .. ns:L("FTRAIN_MARK_NEED_PLATES"))
	end
	RefreshAll()
end

local function ClearMark()
	mark = nil
	RefreshAll()
end

local function MarkSlash(arg)
	if arg == "on" or arg == "off" then
		Settings().mark = (arg == "on")
		RefreshAll()
		print(PREFIX .. ns:L(arg == "on" and "FTRAIN_MARK_ON" or "FTRAIN_MARK_OFF"))
		return
	end
	if arg == "plates" then
		if InCombatLockdown and InCombatLockdown() then
			print(PREFIX .. "trainer mark: after combat, please.")
			return
		end
		if C_CVar and C_CVar.SetCVar then
			pcall(C_CVar.SetCVar, "nameplateShowFriendlyNpcs", "1")
		end
		print(PREFIX .. ns:L(FriendlyPlatesCVar() == "1" and "FTRAIN_MARK_PLATES_DONE" or "FTRAIN_MARK_PLATES_FAIL"))
		RefreshAll()
		return
	end
	-- Diagnosis: the decision and the reason (English, like /mh trainer check).
	local active, why = MarkActive()
	print(PREFIX .. ("trainer mark: %s (/mh trainer mark on|off)"):format(MarkOn() and "on" or "off"))
	if mark then
		print(("  marked: %s, npc %s, %d s ago, %s"):format(tostring(mark.name), tostring(mark.npc), time() - mark.at,
			active and "still wanted" or ("dropped: " .. why)))
	else
		print("  no trainer marked: /mh trainer go (or the window's button) sets one")
	end
	local cv = FriendlyPlatesCVar()
	print("  game's friendly NPC nameplates: " .. tostring(cv) ..
		(cv == "0" and "  <- off: no plate, so no cross (/mh trainer mark plates)" or ""))
	print(("  in an instance: %s"):format((IsInInstance and IsInInstance()) and "yes (no cross there)" or "no"))
	print(("  since the mark: plates looked at %d, trainer found %d, NPC id hidden by the game %d")
		:format(markStats.looked, markStats.found, markStats.secret))
	local shown = 0
	EachPlateUnit(function(unit, np)
		if shown < 10 then
			shown = shown + 1
			local npc, secret = NpcOfUnit(unit)
			print(("  plate %s: %s, npc %s, cross %s"):format(unit, tostring(NameOfUnit(unit)),
				secret and "hidden" or tostring(npc), (np._mhTrainerCross and np._mhTrainerCross:IsShown()) and "yes" or "no"))
		end
	end)
	if shown == 0 then
		print("  no nameplates on screen right now")
	end
end

do
	local plates = CreateFrame("Frame")
	plates:RegisterEvent("NAME_PLATE_UNIT_ADDED")
	plates:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
	plates:RegisterEvent("TRAINER_SHOW")
	plates:SetScript("OnEvent", function(_, event, unit)
		if event == "TRAINER_SHOW" then
			-- Only the trainer the arrow points at ends the route (Rob, 9 Nov 2026: the fishing trainer on the way to the
			-- leatherworker took the arrow away). Any other trainer: arrow and cross stay.
			local lt = ns.lastTarget
			local ours = lt and lt.via == "/mh trainer go" and ns._mhRouteOwner == "waypoint"
			if ours and not IsRouteTrainer(lt) then
				return
			end
			if mark then
				ClearMark() -- you found him
			end
			-- ...and the arrow is done too: NativeArrow tears down a route whose owner is gone (and clears its pin).
			if ours then
				ns._mhRouteOwner = nil
			end
		elseif event == "NAME_PLATE_UNIT_ADDED" then
			if mark then
				RefreshPlate(unit)
			end
		else
			local np = C_NamePlate and C_NamePlate.GetNamePlateForUnit and C_NamePlate.GetNamePlateForUnit(unit)
			if np and np._mhTrainerCross then
				np._mhTrainerCross:Hide()
			end
		end
	end)
end

--- Is this NPC one of your class trainers? (by npc id, from every source the arrow uses)
local function IsMyClassTrainer(npc)
	if not npc then
		return false
	end
	for _, c in ipairs(Candidates(Token())) do
		if c.npc == npc then
			return true
		end
	end
	return false
end

--- Read the open trainer window: the highest level it teaches, or nil plus why. Every state filter is switched on for a
--- moment (the player's own filters can hide rows; Rob's window was empty until he did that by hand) and put back.
local FILTERS = { "available", "unavailable", "used" }
local STATE_OK = { available = true, unavailable = true, used = true }
local function ReadCap()
	if not (GetNumTrainerServices and GetTrainerServiceInfo and GetTrainerServiceLevelReq) then
		return nil, "this client has no GetTrainerServiceLevelReq"
	end
	if not (GetTrainerServiceTypeFilter and SetTrainerServiceTypeFilter) then
		return nil, "this client has no trainer filters to switch on"
	end
	local saved = {}
	for _, t in ipairs(FILTERS) do
		local ok, v = pcall(GetTrainerServiceTypeFilter, t)
		saved[t] = ok and v and true or false
		if not saved[t] then
			pcall(SetTrainerServiceTypeFilter, t, 1)
		end
	end
	local cap, rows, open = nil, 0, 0
	local okN, n = pcall(GetNumTrainerServices)
	for i = 1, (okN and tonumber(n) or 0) do
		local ok, name, s1, s2 = pcall(GetTrainerServiceInfo, i)
		local state = ok and ((STATE_OK[s1] and s1) or (STATE_OK[s2] and s2)) or nil
		if state and type(name) == "string" then
			rows = rows + 1
			if state ~= "used" then
				open = open + 1
			end
			local okL, l = pcall(GetTrainerServiceLevelReq, i)
			l = okL and tonumber(l) or nil
			if l and (not cap or l > cap) then
				cap = l
			end
		end
	end
	for _, t in ipairs(FILTERS) do
		if not saved[t] then
			pcall(SetTrainerServiceTypeFilter, t, 0)
		end
	end
	if rows == 0 then
		return nil, "the list was empty, even with every filter on"
	end
	return cap, rows, open
end

do
	local capFrame = CreateFrame("Frame")
	capFrame:RegisterEvent("TRAINER_SHOW")
	capFrame:SetScript("OnEvent", function()
		local npc = NpcOfUnit("npc")
		local name = NameOfUnit("npc")
		if not IsMyClassTrainer(npc) then
			capState.last = ("%s (npc %s): not one of your class trainers, not measured"):format(tostring(name), tostring(npc))
			return
		end
		-- a moment later: the window fills its own list first
		C_Timer.After(0.3, function()
			local cap, rows, open = ReadCap()
			if not cap then
				capState.last = ("%s (npc %d): %s"):format(tostring(name), npc, tostring(rows))
				return
			end
			if ns.db then
				ns.db.foreverTrainerCap = ns.db.foreverTrainerCap or {}
				ns.db.foreverTrainerCap[npc] = { cap = cap, seen = UnitLevel("player"), name = name }
			end
			local need = NeedLevel(Token())
			capState.last = ("%s (npc %d): teaches up to level %d (%d rows, %d not learned yet); you need %s"):format(
				tostring(name), npc, cap, rows, open, tostring(need))
			if need and cap < need then
				local best, dist, _, _, min = Nearest(Token())
				if best and best.npc ~= npc then
					print(PREFIX .. ns:L("FTRAIN_CAP_GO_FMT"):format(tostring(name), cap, need, best.name or "?",
						HowFar(dist, min)))
				else
					print(PREFIX .. ns:L("FTRAIN_CAP_FMT"):format(tostring(name), cap, need))
				end
			end
		end)
	end)
end

function ns.ForeverTrainerCapLine()
	local n = 0
	for _ in pairs(ns.db and ns.db.foreverTrainerCap or {}) do
		n = n + 1
	end
	local skippedTxt = (capState.skippedNames and #capState.skippedNames > 0)
		and (": " .. table.concat(capState.skippedNames, ", ")) or ""
	return ("short lists: %d trainers measured; last: %s; arrow skipped %s trainer(s) for a level-%s spell%s"):format(
		n, capState.last, tostring(capState.skipped or 0), tostring(capState.need or "-"), skippedTxt)
end

local function Check()
	local level = UnitLevel("player")
	local r = Compute(level)
	print(PREFIX .. ("trainer check: class %s, level %d, data rows %d"):format(tostring(r.token), level, r.data))
	print(("  known %d, learn now %d (%s), needs something first %d, next level %s (%d), other race/faction/talent %d")
		:format(r.known, #r.now, Money(r.total), #r.needs, tostring(r.nextLevel), #r.next, r.other))
	local p = MoneyPlan(r)
	print(("  money for the next visits: you have %s; 100 gold aside for riding: %s; riding: %s"):format(
		p.have and Money(p.have) or "not readable (block hidden)", p.aside and "yes" or "no", tostring(p.rideWhy)))
	for _, v in ipairs(p.visits) do
		print(("    level %d: %d spells, %s, %s"):format(v.level, v.n, Money(v.cost), not v.left and "?"
			or v.left < 0 and ("short " .. Money(-v.left)) or ("left " .. Money(v.left))))
	end
	if #p.visits == 0 then
		print("    no later visits: nothing left to learn at a higher level")
	end
	print(("  opens by itself at level-up: %s (/mh trainer auto on|off)"):format(Settings().auto and "yes" or "no"))
	if ns.ForeverPrintHiddenWindows then
		ns.ForeverPrintHiddenWindows()
	end
	if r.data == 0 then
		print("  no trainer data for this class: the window stays empty on purpose")
	end
	local yours, hn, list = 0, 0, 0
	for _, c in ipairs(Candidates(r.token)) do
		if c.src == "yours" then
			yours = yours + 1
		elseif c.src == "HandyNotes" then
			hn = hn + 1
		else
			list = list + 1
		end
	end
	print(("  trainer places: yours %d, HandyNotes %s, MH list %d"):format(yours,
		HandyNotesTrainers() and tostring(hn) or "not installed", list))
	local best, dist, _, why, min, how = Nearest(r.token)
	print("  nearest: " .. (best and ("%s, %s (%s)"):format(best.name or "?", HowFar(dist, min), best.src) or why))
	-- 26 Nov 2026: which trainer and why (travel time or straight line, teleport in the route).
	print("  chosen: " .. tostring(ns.ForeverTrainerLastChoice and ns.ForeverTrainerLastChoice()))
	if best and how == "plan" and ns.ForeverTravelSentence then
		local okS, s = pcall(ns.ForeverTravelSentence, best.map, best.x, best.y)
		print("  route: " .. tostring(okS and s or "?"))
	end
	print("  " .. ns.ForeverTrainerCapLine())
	print(("  cross above the trainer: %s (/mh trainer mark shows why)"):format(MarkOn() and "on" or "off"))
	-- Professions: what the client says you have, and what the arrow would pick per profession.
	local mine, whyNone = MyProfessions()
	local any = false
	for _, p in ipairs(PROFS) do
		local m = mine[p[1]]
		if m then
			any = true
			print(("  profession %s (line %s): %s / %s"):format(ProfName(p[1], mine), tostring(m.line), tostring(m.rank),
				tostring(m.maxRank)))
		end
	end
	if not any then
		print("  professions: none read" .. (whyNone and (" (" .. whyNone .. ")") or ""))
	end
	local rows = 0
	for _, list in pairs(ns.FOREVER_PROF_TRAINER_SPOTS or {}) do
		rows = rows + #list
	end
	print(("  profession trainer places in MH's list: %d"):format(rows))
	for _, p in ipairs(PROFS) do
		local cands, dropped, need = Candidates(r.token, p[1])
		local b, d, _, w = Nearest(r.token, p[1])
		print(("  %s: %d places for you%s; nearest %s"):format(p[3], #cands,
			need and (", needs rank %d (%d left out)"):format(need, dropped) or "",
			b and ("%s, %s"):format(b.name or "?", Distance(d)) or w))
	end
end

function ns.ForeverTrainerSlash(arg)
	arg = (arg or ""):lower()
	local profWord = ProfFromWord(arg)
	if profWord then
		ns.ForeverTrainerGo(profWord) -- /mh trainer alchemy
	elseif arg:match("^here ") and ProfFromWord(arg:match("^here%s+(.+)$")) then
		RecordHere(ProfFromWord(arg:match("^here%s+(.+)$")))
	elseif arg:match("^forget ") and ProfFromWord(arg:match("^forget%s+(.+)$")) then
		ForgetLast(ProfFromWord(arg:match("^forget%s+(.+)$")))
	elseif arg == "check" then
		Check()
	elseif arg == "go" then
		ns.ForeverTrainerGo()
	elseif arg == "here" then
		RecordHere()
	elseif arg == "forget" then
		ForgetLast()
	elseif arg == "mark" or arg:match("^mark ") then
		MarkSlash(arg:match("^mark%s+(%S+)"))
	elseif arg == "button" or arg:match("^button ") then
		if ns.ForeverTrainAllSlash then -- ForeverTrainAll.lua: the Train all button under the game's trainer window
			ns.ForeverTrainAllSlash(arg:match("^button%s+(%S+)"))
		end
	elseif arg == "auto off" or arg == "auto on" then
		Settings().auto = (arg == "auto on")
		print(PREFIX .. "the trainer window " .. (Settings().auto and "opens by itself at level-up again." or
			"no longer opens by itself. The chat line stays; /mh trainer opens it."))
	elseif win and win:IsShown() then
		win:Hide()
	elseif ns.ShowForeverOverviewPage then
		-- 17 Nov 2026 (product plan step 4): /mh trainer opens the overview's trainer page (spells, cost, keys, the way);
		-- the profession trainers are on its Find tab. Again = close, as with the old window.
		ns.ShowForeverOverviewPage("trainer", true)
	else
		ns.ShowForeverTrainer()
	end
end

-- Level-up: wait a moment (the new level settles), never pop up in combat.
local pendingLevel
local function OnLevel(level)
	-- 6 Dec 2026: a fight began in the 2 s after the ding, or you are in an instance: wait again (Calm.lua)
	if ns.IsCalm and ns.WhenCalm and not ns.IsCalm() then
		ns.WhenCalm("trainer", function()
			OnLevel(level)
		end, ("level %s: trainer page"):format(tostring(level)))
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		pendingLevel = level -- fought straight after the ding: PLAYER_REGEN_ENABLED tries again
		return
	end
	local r = Compute(level)
	-- Rob, 7 Nov 2026 ("Ja, alleen nieuw"): the window opens by itself only when THIS level brings
	-- something new. Spells left over from an earlier level (not trained yet) get a chat line, not the window again.
	local new = 0
	for _, e in ipairs(r.now) do
		if e.l == level then
			new = new + 1
		end
	end
	if new > 0 then
		print(PREFIX .. ("level %d: %d new at your trainer, %d to learn in all (%s). /mh trainer shows them with their keys.")
			:format(level, new, #r.now, Money(r.total)))
		if Settings().auto then
			-- 17 Nov 2026 (product plan step 3): the overview's trainer page when it is there; this window otherwise.
			-- Same switch (Settings().auto). /mh trainer keeps opening this window (profession buttons, model).
			if ns.ShowForeverOverviewPage then
				ns.ShowForeverOverviewPage("trainer")
			else
				ns.ShowForeverTrainer(level)
			end
		end
	elseif #r.now > 0 then
		print(PREFIX .. ("level %d: nothing new, still %d to learn at your trainer (%s). /mh trainer shows them.")
			:format(level, #r.now, Money(r.total)))
	elseif r.nextLevel then
		print(PREFIX .. ("level %d: nothing new at your trainer. Next: level %d (%d)."):format(level, r.nextLevel, #r.next))
	end
end

ns.ForeverTrainerOnLevel = OnLevel -- the offline check calls it

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LEVEL_UP")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function(_, event, level)
	if event == "PLAYER_LEVEL_UP" then
		pendingLevel = tonumber(level) or UnitLevel("player")
		-- 6 Dec 2026 (Samtat on Discord, Rob: "doe maar A"): in a fight or an instance the line and the trainer page wait
		-- until both are over (Calm.lua), once, for the newest level.
		if ns.WhenCalm then
			local function Go()
				local lv = pendingLevel
				pendingLevel = nil
				if lv then
					OnLevel(lv)
				end
			end
			ns.WhenCalm("trainer", function()
				if C_Timer and C_Timer.After then
					C_Timer.After(2, Go)
				else
					Go()
				end
			end, ("level %s: trainer page"):format(tostring(pendingLevel)))
			return
		end
		if InCombatLockdown and InCombatLockdown() then
			return
		end
	elseif not pendingLevel or ns.WhenCalm then
		return -- with Calm.lua the wait is there; PLAYER_REGEN_ENABLED is only the fallback without it
	end
	local lv = pendingLevel
	pendingLevel = nil
	if C_Timer and C_Timer.After then
		C_Timer.After(2, function()
			OnLevel(lv)
		end)
	else
		OnLevel(lv)
	end
end)
