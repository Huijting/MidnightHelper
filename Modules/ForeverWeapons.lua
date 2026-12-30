local _, ns = ...

--[[
	ForeverWeapons.lua — WoW Forever: "Weapon trainers". Which weapons your class may learn, which ones you know, and the
	weapon masters on your side that teach the one you pick, nearest first, with an arrow and the way there.
	Rob, 10 Nov 2026 (Night Elf Druid, level 10): "Waar leer ik mace gebruiken met mijn druid in darnasses?" → "dit is
	trouwens ook weer zoiets voor onze guide" → plan → "Ja, bouw maar".

	Data: docs/forever/FOREVER_WEAPON_MASTERS_2026-11-10.md (mh-research, 10 Nov 2026).
	  - Places: Wowhead Forever tooltip pins + Zygor Forever, agree within 0.5 (MEASURED). uiMapIds as ForeverVendorSpots.
	  - Who teaches what: Warcraft Tavern (Forever) + classic data + in-game gossip + Zygor agree (DERIVED; Wowhead Forever
	    has no "Teaches" tab). Disputed (Sayoc + Staves) is left out until measured.
	  - Which class may learn what: Forever client table SkillRaceClassInfo, build 1.60.1.70862 (MEASURED).
	  - Level: Polearms from level 20 (client MinLevel). Cost: guides say 10 silver / Polearms 1 gold, NOT measured; MH
	    names a price only once a weapon master's window gave it (MeasuredCost, 12 Dec 2026).
	MH measures the rest itself: opening one of these eight trainers saves what his window lists to
	MidnightHelperDB.foreverWeaponSeen (TRAINER_SHOW). /mh weapons check prints that and what MH thinks you know.
	"Known" = IsPlayerSpell(spell id of the weapon skill) — AFGELEID for Forever, the check shows it.
	/mh weapons [check] · tiles in the Me room and Tools → Single windows · a line on the start page.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "

-- Weapon skills in list order. classes = class bits (Warrior 1, Paladin 2, Hunter 4, Rogue 8, Priest 16, Shaman 64,
-- Mage 128, Warlock 256, Druid 1024) from the Forever SkillRaceClassInfo rows. sub = the item subclass (class 2) the
-- skill lets you wear: SpellEquippedItems of that spell, 1.60.1.71619 (GEMETEN, 29 Dec 2026).
local WEAPONS = {
	{ spell = 198, key = "mace", sub = 4, classes = 1115 }, -- One-Handed Maces
	{ spell = 199, key = "mace2", sub = 5, classes = 1091 }, -- Two-Handed Maces
	{ spell = 196, key = "axe", sub = 0, classes = 79 }, -- One-Handed Axes (Rogue: new in Forever)
	{ spell = 197, key = "axe2", sub = 1, classes = 71 }, -- Two-Handed Axes
	{ spell = 201, key = "sword", sub = 7, classes = 399 }, -- One-Handed Swords
	{ spell = 202, key = "sword2", sub = 8, classes = 7 }, -- Two-Handed Swords
	{ spell = 200, key = "polearm", sub = 6, classes = 1031, level = 20 }, -- Polearms (Druid: new in Forever)
	{ spell = 227, key = "staff", sub = 10, classes = 1493 }, -- Staves
	{ spell = 1180, key = "dagger", sub = 15, classes = 1501 }, -- Daggers
	{ spell = 15590, key = "fist", sub = 13, classes = 1101 }, -- Fist Weapons
	{ spell = 264, key = "bow", sub = 2, classes = 13 }, -- Bows
	{ spell = 5011, key = "crossbow", sub = 18, classes = 13 }, -- Crossbows
	{ spell = 266, key = "gun", sub = 3, classes = 13 }, -- Guns
	{ spell = 2567, key = "thrown", sub = 16, classes = 13 }, -- Thrown
}
-- 12 Dec 2026: no fixed price any more (10 silver / Polearms 1 gold were guides, not measured): MeasuredCost below.

-- city: route key (see Route below). x/y rounded from Zygor / Warcraft Tavern; Woo Ping on the Forever Stormwind map
-- (63.8,69.0; the 57,57 pins are the classic map).
local TRAINERS = {
	{ npc = 11867, name = "Woo Ping", side = "A", map = 1453, x = 63.8, y = 69.0, city = "SW",
		teaches = { 201, 202, 227, 1180, 5011, 200 } },
	{ npc = 11865, name = "Buliwyf Stonehand", side = "A", map = 1455, x = 61.2, y = 89.5, city = "IF",
		teaches = { 196, 197, 198, 199, 266, 15590 } },
	{ npc = 13084, name = "Bixi Wobblebonk", side = "A", map = 1455, x = 62.2, y = 89.6, city = "IF",
		teaches = { 1180, 2567, 5011 } },
	{ npc = 11866, name = "Ilyenia Moonfire", side = "A", map = 1457, x = 57.6, y = 46.7, city = "DARN",
		teaches = { 227, 264, 1180, 2567, 15590 } },
	-- Sayoc: Warcraft Tavern adds Staves (227); classic data and gossip say no → left out until measured.
	{ npc = 11868, name = "Sayoc", side = "H", map = 1454, x = 81.5, y = 19.6, city = "ORG",
		teaches = { 196, 197, 264, 1180, 2567, 15590 } },
	{ npc = 2704, name = "Hanashi", side = "H", map = 1454, x = 81.5, y = 19.6, city = "ORG",
		teaches = { 196, 197, 227, 264, 2567 } },
	{ npc = 11869, name = "Ansekhwa", side = "H", map = 1456, x = 40.9, y = 62.7, city = "TB",
		teaches = { 198, 199, 227, 266 } },
	{ npc = 11870, name = "Archibald", side = "H", map = 1458, x = 57.3, y = 32.8, city = "UC",
		teaches = { 201, 202, 1180, 5011, 200 } },
}
-- 29 Dec 2026: the name THIS client shows (Wowhead Forever tooltip per locale, GEMETEN; deDE and frFR are the same as enUS).
local CLIENT_NAMES = {
	esES = { [11865] = "Buliwyf Petramano", [13084] = "Bixi Tambaleapié", [11866] = "Ilyenia Fuegolunar" },
	ptBR = { [11865] = "Bulif Manopedra", [13084] = "Bixi Bateagita", [11866] = "Ilyenia Flameluna",
		[11870] = "Arquibaldo" },
	ruRU = { [11867] = "Ву Пинг", [11865] = "Бульвайф Крепкорук", [13084] = "Бикси Пошатушка",
		[11866] = "Илиения Лунное Пламя", [11868] = "Сайок", [2704] = "Ханаши", [11869] = "Ансеква",
		[11870] = "Арчибальд" },
}
CLIENT_NAMES.esMX = CLIENT_NAMES.esES
do
	local names = CLIENT_NAMES[GetLocale and GetLocale() or "enUS"]
	for _, t in ipairs(TRAINERS) do
		t.name = names and names[t.npc] or t.name
	end
end

local TRAINER_BY_NPC = {}
for _, t in ipairs(TRAINERS) do
	TRAINER_BY_NPC[t.npc] = t
end

-- The continent each city is on (0 = Eastern Kingdoms, 1 = Kalimdor; the world-position "continent" C_Map returns).
local CITY_CONT = { SW = 0, IF = 0, UC = 0, DARN = 1, ORG = 1, TB = 1 }

--------------------------------------------------------------------------------
-- Helpers (same shape as ForeverVendors.lua)
--------------------------------------------------------------------------------
local function SpellName(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	if GetSpellInfo then
		local ok, n = pcall(GetSpellInfo, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	return "spell " .. id
end

local function Known(id)
	for _, fn in ipairs({ _G.IsPlayerSpell, _G.IsSpellKnown }) do
		if fn then
			local ok, v = pcall(fn, id)
			if ok and v then
				return true
			end
		end
	end
	return false
end

local function Side()
	local f = UnitFactionGroup and UnitFactionGroup("player")
	return (f == "Alliance" and "A") or (f == "Horde" and "H") or nil
end

local function ClassBit()
	local _, _, id = UnitClass("player")
	return id and (2 ^ (id - 1)) or 0
end

local function HasBit(mask, bit)
	return bit > 0 and math.floor(mask / bit) % 2 == 1
end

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

local function PlayerMap()
	return C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
end

local function PlayerWorld()
	local map = PlayerMap()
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
	return World(map, x * 100, y * 100)
end

local function ZoneName(map)
	local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(map)
	return info and info.name or ("map " .. tostring(map))
end

local function Distance(yards)
	if ns.ForeverTrainerDistance then
		return ns.ForeverTrainerDistance(yards)
	end
	return ("%d yd"):format(math.floor(yards + 0.5))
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
	return GetCoinTextureString and GetCoinTextureString(c) or (tostring(c) .. "c")
end

--- 12 Dec 2026 (Sparring 12-12: "We noemen geen getal dat we niet gemeten hebben, ook niet met 'about'"): the price a
--- weapon master's own window gave (RecordTrainer saves "c<copper>" per row), the lowest one seen for this weapon name,
--- or nil. Only then does a sentence name a price; else it says only that it costs money.
--- The row name is the trainer window's service name; that it equals the weapon skill's spell name is AFGELEID.
local function MeasuredCost(name)
	local seen = ns.db and ns.db.foreverWeaponSeen
	local best
	for _, s in pairs(seen or {}) do
		for _, row in ipairs(s.rows or {}) do
			if type(row) == "string" and row:sub(1, #name + 3) == name .. " = " then
				local c = tonumber(row:match(" c(%d+) "))
				if c and (not best or c < best) then
					best = c
				end
			end
		end
	end
	return best
end

local function Teaches(t, spell)
	for _, s in ipairs(t.teaches) do
		if s == spell then
			return true
		end
	end
	return false
end

--- "Your direction X: …" when the guides name no weapon kind. 25 Nov 2026 (Fable check): Feral Druid gets its own line
--- (most damage per second, whatever the kind), the casters the "kind matters little" one.
local function DirNoneText(tree)
	local _, cls = UnitClass("player")
	local band = ns.GetForeverDirection and ns.GetForeverDirection()
	return ns:L((cls == "DRUID" and band == 2) and "FWEAP_DIR_FORM_FMT" or "FWEAP_DIR_NONE_FMT"):format(tree)
end

--- The weapons your class may learn, in list order. Each: { w = row, known = bool, name = client name }.
local function MyWeapons()
	local bit, out = ClassBit(), {}
	for _, w in ipairs(WEAPONS) do
		if HasBit(w.classes, bit) then
			out[#out + 1] = { w = w, known = Known(w.spell), name = SpellName(w.spell) }
		end
	end
	return out
end

--- The weapon keys you could learn right now (level reached, not known yet, a trainer on your side teaches it).
--- 12 Nov 2026: a list, so "Do this now" can say how many fit your direction.
function ns.ForeverWeaponsLearnable()
	local side, lvl, out = Side(), UnitLevel and UnitLevel("player") or 1, {}
	for _, e in ipairs(MyWeapons()) do
		if not e.known and lvl >= (e.w.level or 1) then
			for _, t in ipairs(TRAINERS) do
				if t.side == side and Teaches(t, e.w.spell) then
					out[#out + 1] = e.w.key
					break
				end
			end
		end
	end
	return out
end

--- How many weapons you could learn right now (the start page uses this).
function ns.ForeverWeaponsLearnableCount()
	return #ns.ForeverWeaponsLearnable()
end

--[[ 12 Dec 2026 (Rob via Sparring 12-12: "wat betreft wapenvaardigheden: zoek het inderdaad maar uit en dan laten bouwen
	voor alle classes. Het is natuurlijk onzin dat we dat op deze manier doen."). Before: "You can learn 6 new weapon skills
	now (fitting Beast Mastery, according to player guides: 1)" — a to-do for six weapons you never use. Now, all classes:
	  - a direction whose guides name weapon kinds (`fit`), and some learnable ones fit → a to-do with only those ("You can
	    learn 1 weapon skill that fits Beast Mastery"), and a small grey line "N others you can also learn, but you do not
	    need them";
	  - such a direction, but nothing learnable fits → NO to-do; the start page's trainer block says "you do not need one";
	  - a direction whose guides name no kind (casters, every Druid) → no to-do; the start page: "only for a weapon you use";
	  - no direction → a tip (it never opens the window by itself): "pick your direction to see which fit".
	No price in these lines: 10 silver / Polearms 1 gold comes from guides and one player, never read in the game
	(docs/forever/WAPENVAARDIGHEID_KOSTEN_B_2026-12-12.md). RecordTrainer below now saves the game's own price.
	Returns nil when there is nothing to learn, else { head, sub (or nil), now = true for a to-do, tip = true for a tip,
	why = one English line for /mh weapons check }. ]]
function ns.ForeverWeaponsAdvice()
	local learn = ns.ForeverWeaponsLearnable()
	local n = #learn
	if n == 0 then
		return nil
	end
	local band, tree, fit
	if ns.ForeverDirectionWeaponFit then
		band, tree, fit = ns.ForeverDirectionWeaponFit()
	end
	local count = (n == 1) and ns:L("FDONOW_WEAP_ONE") or ns:L("FDONOW_WEAP_MANY_FMT"):format(n)
	if not band then
		return { head = count .. " " .. ns:L("FDONOW_WEAP_NEED_DIR"), tip = true,
			why = ("%d learnable, no direction chosen -> a tip, not a to-do"):format(n) }
	end
	if not fit then
		return { head = count .. " " .. ns:L("FDONOW_WEAP_NEED_USE"),
			why = ("%d learnable, direction %s names no weapon kind -> start page only"):format(n, tostring(tree)) }
	end
	local nFit = 0
	for _, k in ipairs(learn) do
		if fit[k] then
			nFit = nFit + 1
		end
	end
	if nFit == 0 then
		return { head = count .. " " .. ns:L("FDONOW_WEAP_NONE_FIT_FMT"):format(tree),
			why = ("%d learnable, none fits %s -> start page only"):format(n, tostring(tree)) }
	end
	local head = (nFit == 1) and ns:L("FDONOW_WEAP_FIT_ONE_FMT"):format(tree)
		or ns:L("FDONOW_WEAP_FIT_MANY_FMT"):format(nFit, tree)
	local other = n - nFit
	local sub
	if other == 1 then
		sub = ns:L("FDONOW_WEAP_OTHER_ONE")
	elseif other > 1 then
		sub = ns:L("FDONOW_WEAP_OTHER_MANY_FMT"):format(other)
	end
	return { head = head, sub = sub, now = true, n = nFit,
		why = ("%d learnable, %d fit %s -> a to-do; %d other(s) in the small line"):format(n, nFit, tostring(tree), other) }
end

--[[ "Which weapon?" for the Druid (25 Nov 2026). Rob via Sparring: "Ik ben met Druid aan het spelen. Ik wil eigenlijk
	alles kunnen doen met hem … Maar ik ben nog steeds niet helemaal duidelijk uit wat voor wapen ik moet gebruiken. …
	begin maar met de Druid" → on the plan (second check, then a short weapon text + better stats text): "Ja".
	Facts (mh-research + an independent second check, 25 Nov; Blizzard's Forever Class Deep Dive Hunter & Druid, 30 Sep
	2026, and DB2 1.60.1.71091):
	  - in Bear/Cat/Dire Bear Form your auto attack does the damage per second of your weapon; the form sets the speed
	    (SpellShapeshiftForm: Cat 1.0 s, Bear 2.5 s). Weapon enchants and procs work in a form too. (GEMETEN)
	  - two-hand DPS is about 1.3x one-hand at the same item level and quality (ItemDamageTwoHand/OneHand, GEMETEN).
	    🔴 CORRECTED 25 Nov 2026 (Sparring's research): the DB2 caster tables (ItemDamage*Caster) are the same as the normal
	    ones, but that table is NOT what the client uses for caster items. Real items with ItemSparse Flags_4 bit 0x100
	    show ~74% of the DPS (staves) and ~66% (daggers): 120 staves + 31 daggers on Wowhead Forever, per pair per item
	    level (Ley Staff 5.34 vs 7.14 at ilvl 10, Icicle Rod 12.5 vs 16.9, Staff of the Deeproar 33.48 vs 45.0); Blizzard
	    hotfix 17 Nov (Kaivax, thread 2403040): "74 Spell Power from Weapon damage". So a caster staff hits SOFTER in a
	    form. The earlier "(GEMETEN) hits as hard" here was a wrong conclusion from the DB2 table alone.
	    13 Dec 2026 (Druid derde check deel 2): the hotfix's "74 Spell Power" is spell power, not 74% DPS; the ~74% stands
	    on the tooltip measurements alone (3 staves re-measured, same result). Texts now say "about a quarter less".
	  - Druid: 2 attack power per Strength, 0 per Agility; Agility gives attack power only in Cat Form (ChrClasses,
	    GlobalStrings DRUID_AGILITY_TOOLTIP). Bear Form +180% armor from items. (GEMETEN)
	  - Bear Form 10, Cat Form 20. Form spells 5487 / 768 / 9634 (SpellName, GEMETEN 25 Nov).
	What you can already use and where to learn a two-hander comes from the client (IsPlayerSpell on the weapon skill)
	and the trainer table above, so it follows your race by itself (Tauren start with staves and one-handed maces, Night
	Elves with daggers and staves). Game words are the client's own (spell names, item subclasses, stat globals). ]]
local BEAR, CAT = 5487, 768
local TWOHAND_KEYS = { "staff", "mace2", "polearm" }

local function G(name, fallback)
	-- 25 Nov 2026 (Fable check): ruRU's ITEM_MOD_DAMAGE_PER_SECOND_SHORT is "к урону в секунду" (GEMETEN, GlobalStrings
	-- ruRU 71091), a tooltip fragment that breaks a sentence. A pack can give its own word (FWADV_DPS_WORD, empty = use
	-- the client's).
	if name == "ITEM_MOD_DAMAGE_PER_SECOND_SHORT" then
		local own = ns:L("FWADV_DPS_WORD")
		if type(own) == "string" and own ~= "" and own ~= "FWADV_DPS_WORD" then
			return own
		end
	end
	local v = _G[name]
	return (type(v) == "string" and v ~= "") and v or fallback
end

local function SubName(sub, fallback)
	local fn = (C_Item and C_Item.GetItemSubClassInfo) or GetItemSubClassInfo
	if fn then
		local ok, n = pcall(fn, sub[1], sub[2])
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	return fallback
end

--[[ The other classes (25 Nov 2026, Rob via Sparring: "Maak ze maar een voor een compleet af daarna de controle"; one
	commit per class, Fable check when all nine are done). Each text = mh-research + an independent second check (Sparring,
	25 Nov). The lines are locale keys with tokens that the client fills in, so a game word is always what THAT client
	shows and no translator has to guess it:
	  <S:id>        spell name (C_Spell.GetSpellName; every id GEMETEN in DB2 SpellName 1.60.1.71091, 25 Nov)
	  <G:NAME|en>   a Blizzard global string (GlobalStrings, GEMETEN), English if missing
	  <I:id|en>     item name (C_Item.GetItemNameByID; may be nil until the client has the item: then English)
	Shared facts (DB2 SkillRaceClassInfo 71091, GEMETEN): any weapon skill from level 1, Polearms from 20 (the price,
	10 silver / Polearms 1 gold, is from guides and one player, NOT measured: research B 12 Dec 2026), Dual Wield Warrior/Hunter 20, Plate 40 (Warrior/Paladin), Mail 40 (Hunter/Shaman). Racial weapon bonuses are
	gone: Human 20597 = "Ruthless", Orc 20574 = "Savage" (SpellName). The DB2 Talent table is out of date, so no line names
	"from level X" for a talent. `learn` = the weapon keys the "still learn" line lists (nil = every weapon of the class). ]]
local CLASS_LINES = {
	-- Warrior. Sources: Blizzard Forever Class Deep Dive Warrior (Sep/Oct 2026: Mortal Strike/Overpower/Slam add a weapon
	-- hit, rage from swing speed), Icy Veins Arms/Fury/Protection (Nov 2026), Warcraft Tavern stats. Rage %: Blizzard
	-- said 75%, later sources 100% -> no number. Spells: Mortal Strike 12294, Overpower 7384, Slam 1464, Dual Wield 674,
	-- Defensive Stance 71, Shield Bash 72, Shield Block 2565, Shield Slam 23922, Revenge 6572, Shield (skill) 9116,
	-- Weaponmaster 1290261 (talent node 105944; the old 12281 hangs on no node, GEMETEN 12 Dec 2026), Two-Handed Weapon Specialization 12163.
	-- WAR_9 + WAR_7 tail (3 Dec 2026, Rob: BiS list gave a mace he still had to learn far away): learn before wear
	-- (Forever GlobalStrings ERR_PROFICIENCY_NEEDED, 1.60.1.71139), new type starts at skill 1, cap 5x level, low skill =
	-- more misses and glancing blows (Wowhead Forever weapon-skill guide 19 Nov, ATTACK_TOOLTIP_SUBTEXT/GLANCING_TRAILER);
	-- Weaponmaster needs 20 Arms points; Prot talents only ask for "a shield equipped" (Icy Veins Prot 16 Nov + DB2).
	-- Research rounds A (Sonnet) + B (Opus), agreed on the core.
	WARRIOR = { lines = { "FWADV_WAR_1", "FWADV_WAR_9", "FWADV_WAR_2", "FWADV_WAR_3", "FWADV_WAR_4", "FWADV_WAR_5",
		"FWADV_WAR_6", "FWADV_WAR_7", "FWADV_WAR_8" } },
	-- Paladin (races Human, Dwarf, Undead). Sources: Blizzard Forever Class Deep Dive Paladin (15 Oct 2026: Seal of Fury,
	-- Righteous Fury, Holy Strike), Icy Veins Retribution/Protection/Holy (Nov 2026), Warcraft Tavern stats. The "about 7
	-- times a minute" for Seal of Command is gone (Fable check 25 Nov: in neither Blizzard nor DB2). Tanks: Blizzard hotfix
	-- thread 2403040, post 12, 17 Nov 2026: "We are leaning more into Paladin tanks favoring Spell Power as their primary
	-- stat for dealing damage". Champion of the Light 1311084 (Retribution talent: Intellect -> spell damage). Can't use staves, daggers, fist weapons,
	-- ranged or wands, no Dual Wield: SkillRaceClassInfo 71091 (GEMETEN, class bit 2 absent). Spells: Seal of Command
	-- 20375, Holy Strike 678, Seal of Righteousness 20154, Righteous Fury 25780, Seal of Fury 20163, Holy Shield 20925,
	-- Judgement 20271, Two-Handed Weapon Specialization 20111, Libram (skill) 27762, Shield 9116. The race line of the
	-- research is the "You can already use / still learn" part (client + trainer table).
	-- 3 Dec 2026 (Rob via Sparring: the WAR_9 rule for every class, "hele soort"): FWADV_NEWTYPE / _HUN_ / _CAST_ / _DRU_
	-- NEWTYPE. Research A (Sonnet) + B (Opus) per group, agreed: same learn-first / skill-1 / 5x-level rule for Rogue,
	-- Paladin, Shaman (no talent or racial adds weapon skill there: DB2 71139 join, only Defense); Bows/Guns/Crossbows are
	-- separate skills (SkillLine 45/46/226), ranged has no glancing (client Skills tab: hit + crit only); casters start with
	-- Wands and rarely melee (wand skill rise NOT measured -> not named); Druid forms use their own skill Feral Combat
	-- (SkillLine 3014; Mobalytics 2 Dec, classicwowforever 16 Nov, wowsims/forever) - weapon only gives damage per second.
	PALADIN = { lines = { "FWADV_PAL_1", "FWADV_NEWTYPE", "FWADV_PAL_2", "FWADV_PAL_3", "FWADV_PAL_4", "FWADV_PAL_5", "FWADV_PAL_6",
		"FWADV_PAL_7", "FWADV_PAL_8" } },
	-- Shaman (races Orc, Tauren, Troll, Dwarf (Alliance), Windshaper Skyborne). Sources: Blizzard Forever Class Deep Dive
	-- Shaman (7 Oct 2026; Strength always first for Enhancement: blue post 6 Nov; Mental Dexterity), Icy Veins Enhancement/
	-- Elemental/Restoration (Nov 2026, 6 guides put Intellect above Spirit for Resto), ConquestCapped 25 Nov. No Dual Wield
	-- for a Shaman in Forever: corrected 25 Nov (Fable check) - SkillRaceClassInfo row 2455 (Dual Wield, Shaman) DOES
	-- exist; it is a leftover (Era has it too). The real proof is the talent tree and the trainer list, which have no Dual
	-- Wield for a Shaman. Where the talent 16269 "Two-Handed Axes and Maces" is given is NOT
	-- measured; Sparring: in Forever two-handed axes and maces need no talent → the line says "if one shows red, visit
	-- your class trainer and a weapon master". Weapon buff levels 1/10/20/30 from the research. Spells: Staves 227, Two-
	-- Handed Axes 197, Two-Handed Maces 199, Stormstrike 17364, Windfury Weapon 8232, Flametongue Weapon 8024, Rockbiter
	-- Weapon 8017, Frostbrand Weapon 8033, Mental Dexterity 415140, Shield 9116, Mail 8737, Totem 27763; item 263412 Totem
	-- of Charged Flames (ItemSparse 71091). Windshaper Skyborne already know Two-Handed Maces: the "already use" line.
	-- Hunter (races Human, Orc, Dwarf, Night Elf, Tauren, Troll, both Skyborne). Sources: DB2 71091 (SpellEquippedItems
	-- mask 262156 = bow/gun/crossbow for the shots; no mace row with the Hunter bit; AmmunitionType; ammo levels 10/25/40),
	-- Blizzard deep dive Hunter & Druid 30 Sep 2026, Beta Dev Notes 24 Sep ("not correctly consuming ammunition …
	-- corrected") and 16 Oct, Wowhead tooltips (quiver/pouch +10%, 8-35 yd), Icy Veins Survival 20 Nov. Spells: Auto Shot
	-- 75, Arcane Shot 3044, Aimed Shot 19434, Multi-Shot 2643, Raptor Strike 2973, Mongoose Bite 1495, Strider Kick
	-- 1317257, Careful Aim 1223984, Dual Wield 674, Bows 264, Guns 266, Crossbows 5011. Strider Kick "from level 30" is in
	-- the research text (Sparring), not measured in the (outdated) Talent table.
	HUNTER = { lines = { "FWADV_HUN_1", "FWADV_HUN_NEWTYPE", "FWADV_HUN_2", "FWADV_HUN_3", "FWADV_HUN_4", "FWADV_HUN_5", "FWADV_HUN_6",
		"FWADV_HUN_7", "FWADV_HUN_8", "FWADV_HUN_9" } },
	-- Rogue (races Human, Orc, Dwarf, Night Elf, Undead, Gnome, Troll, both Skyborne). Sources: Blizzard deep dive Rogue &
	-- Warlock 7 Oct 2026 (axes, Mutilate with two daggers, poison charges), Beta Dev Notes 3 Nov (Shank at 24, Mutilate row
	-- 7), DB2 71091 (Hack and Slash 13960, poison ProcChance, SpellLevels), Wowhead tooltips, warcraft.wiki Rogue (Forever)
	-- 5 Nov (poison quest). Dual Wield at 10 for a Rogue: SkillRaceClassInfo (GEMETEN). Spells: Dual Wield 674, Backstab
	-- 53, Ambush 8676, Shank 1329283, Stealth 1784, Mutilate 399956, Hemorrhage 16511, Ghostly Strike 14278, Hack and
	-- Slash 13960, Poisons 2842, Throw 2764. Mutilate (and the Hunter's Strider Kick) say "a talent, level 40 / 30 at the
	-- earliest": talent levels count the first point at 10 and the Legacy perk Talented makes them up to 5 levels sooner;
	-- the DB2 Talent table is outdated, so the levels are the research's, not measured there.
	-- Blizzard 7 Oct: "Combat and Subtlety have support for all weapon types" (ROG_5).
	ROGUE = { lines = { "FWADV_ROG_1", "FWADV_NEWTYPE", "FWADV_ROG_2", "FWADV_ROG_3", "FWADV_ROG_4", "FWADV_ROG_5", "FWADV_ROG_6",
		"FWADV_ROG_7", "FWADV_ROG_8" } },
	-- Casters (Mage, Priest, Warlock): shared lines FWADV_CAST_1..4 and _6, the class's own 5 and 7. Sources: Blizzard
	-- dev notes (Kaivax, thread 2360696) 24 Sep 2026 "Wands no longer gain any additional damage from the user's spell
	-- damage" and 16 Oct "stand still for 0.5 seconds"; deep dives 30 Sep / 7 Oct; DB2 71091 (SkillRaceClassInfo; SpellLevels
	-- 6366 = 28, 2362 = 36; trees 1112/1114/1116: Wand Specialization 2 ranks 13/25%, the Warlock tree has none); Wowhead
	-- tooltips. Icy Veins Frost (17 Nov) says spell damage makes the wand stronger: against Blizzard + DB2 (coefficient
	-- 0), so Blizzard is followed. Caster weapons have less weapon damage on purpose (~74% staves, ~66% daggers, see the
	-- Druid note above). No price in silver (not measured). Ids GEMETEN (DB2 SpellName/ItemSparse 71091): Shoot 5019, Wand
	-- Specialization 6057 (the Mage one; the Priest's is 14524, node 105850 — Priest check A3+B3, 13 Dec 2026), Create Firestone 6366, Create Spellstone 2362, Life Tap 1454; items Novice's Practice Wand
	-- 247789 (level 1), Lesser Magic Wand 11287 (level 5). GlobalStrings INVTYPE_HOLDABLE "Held In Off-hand",
	-- ITEM_SPELL_TRIGGER_ONEQUIP "Equip:". The race line of the research = the "already use / still learn" lines.
	-- `{ key, maxLvl = n }` = only up to that level (the "first wand" line, Fable check 25 Nov). Items requested at load.
	MAGE = { lines = { "FWADV_CAST_1", "FWADV_CAST_2", "FWADV_CAST_3", "FWADV_CAST_NEWTYPE", "FWADV_CAST_4", "FWADV_MAG_5",
		{ "FWADV_CAST_6", maxLvl = 20 }, "FWADV_MAG_7" } },
	-- Priest: no swords, axes or two-handed maces (SkillRaceClassInfo 71091). Wand Specialization in Discipline (2 points,
	-- +25%); "some levelling guides take it first". Healing line adds ~1/3 as much damage (the line shows both numbers).
	PRIEST = { lines = { "FWADV_CAST_1", "FWADV_CAST_2", "FWADV_CAST_3", "FWADV_CAST_NEWTYPE", "FWADV_CAST_4", "FWADV_PRI_5",
		{ "FWADV_CAST_6", maxLvl = 20 }, "FWADV_PRI_7" } },
	-- Warlock: no wand talent in tree 1116 (DB2). Create Firestone 6366 (level 28) and Create Spellstone 2362 (level 36)
	-- put the stone on the weapon (SpellLevels, GEMETEN); Life Tap 1454 scales with Spirit, not spell damage (research).
	WARLOCK = { lines = { "FWADV_CAST_1", "FWADV_CAST_2", "FWADV_CAST_3", "FWADV_CAST_NEWTYPE", "FWADV_CAST_4", "FWADV_WLK_5",
		{ "FWADV_CAST_6", maxLvl = 20 }, "FWADV_WLK_7" } },
	SHAMAN = { lines = { "FWADV_SHA_1", "FWADV_NEWTYPE", "FWADV_SHA_2", "FWADV_SHA_3", "FWADV_SHA_4", "FWADV_SHA_5", "FWADV_SHA_6",
		"FWADV_SHA_7", "FWADV_SHA_8" }, learn = { "staff", "mace2", "axe2" } },
}
ns.FOREVER_WEAPON_ADVICE_LINES = CLASS_LINES -- the offline check reads it

local function ItemNameOf(id)
	local fn = C_Item and C_Item.GetItemNameByID
	if fn then
		local ok, n = pcall(fn, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	return nil
end

--- Fill the <S:..>, <G:..> and <I:..> tokens of a line.
local function Tokens(s)
	s = s:gsub("<S:(%d+)>", function(id)
		return SpellName(tonumber(id))
	end)
	s = s:gsub("<G:([%w_]+)|([^>]*)>", function(name, en)
		return G(name, en)
	end)
	s = s:gsub("<I:(%d+)|([^>]*)>", function(id, en)
		return ItemNameOf(tonumber(id)) or en
	end)
	-- <T:n> = this class's talent tree n, by the client's own name (ns.ForeverSpecName, DB2 TalentTab, ForeverMacros.lua)
	s = s:gsub("<T:(%d)>", function(band)
		local _, cls = UnitClass("player")
		return (ns.ForeverSpecName and ns.ForeverSpecName(cls, tonumber(band))) or ("#" .. band)
	end)
	-- <GF:NAME|n|en> = a client format string with an example number (25 Nov 2026, Fable check: the green item line in
	-- the client's own words; TOOLTIP_ITEM_STAT_SPELL_POWER_INCREASE = "Equip: Increases damage and healing done by
	-- magical spells and effects by up to %1$d.", GEMETEN). The number goes in by gsub, so %1$d and %d both work.
	s = s:gsub("<GF:([%w_]+)|(%d+)|([^>]*)>", function(name, n, en)
		local v = _G[name]
		if type(v) ~= "string" or v == "" then
			return en
		end
		local out = v:gsub("%%%d%$d", n):gsub("%%d", n):gsub("%%%d%$s", n):gsub("%%s", n)
		return out
	end)
	-- <W:class.sub|en> = an item subclass name (Mail = 4.3, ...)
	s = s:gsub("<W:(%d+)%.(%d+)|([^>]*)>", function(c, sub, en)
		return SubName({ tonumber(c), tonumber(sub) }, en)
	end)
	return s
end
ns.ForeverWeaponAdviceTokens = Tokens

-- Items the lines name: ask the client for them at load, so their name is there (else English the first time).
-- 13462 Purification Potion: the Orc race line (ForeverHowToPlay.lua FRACE_ORC_C_CURSE, 26 Nov 2026).
for _, id in ipairs({ 247789, 11287, 263412, 274947, 20750, 5175, 5176, 5177, 5178, 13462 }) do
	if C_Item and C_Item.RequestLoadItemDataByID then
		pcall(C_Item.RequestLoadItemDataByID, id)
	end
end

-- Wands (skill 5009) are not taught by a weapon master; only the "You can already use" line names them.
local WANDS = 5009
local WAND_CLASSES = { MAGE = true, PRIEST = true, WARLOCK = true }

--- "You can already use: …" and "… you can still learn: …" (your side's trainers), as lines.
local function KnownAndLearn(keys, learnFmt, lvl)
	local wanted
	if keys then
		wanted = {}
		for _, k in ipairs(keys) do
			wanted[k] = true
		end
	end
	local known, learn, side = {}, {}, Side()
	for _, e in ipairs(MyWeapons()) do
		if e.known then
			known[#known + 1] = e.name
		elseif not wanted or wanted[e.w.key] then
			local who = {}
			for _, t in ipairs(TRAINERS) do
				if t.side == side and Teaches(t, e.w.spell) then
					who[#who + 1] = ("%s, %s"):format(t.name, ZoneName(t.map))
				end
			end
			local s = #who > 0 and ("%s (%s)"):format(e.name, table.concat(who, "; ")) or e.name
			if e.w.level and lvl < e.w.level then
				s = ns:L("FWADV_FROMLVL_FMT"):format(s, e.w.level)
			end
			learn[#learn + 1] = s
		end
	end
	local _, cls = UnitClass("player")
	if WAND_CLASSES[cls or ""] and Known(WANDS) then
		known[#known + 1] = SpellName(WANDS)
	end
	local out = {}
	if #known > 0 then
		out[#out + 1] = ns:L("FWADV_KNOWN_FMT"):format(table.concat(known, ", "))
	end
	if #learn > 0 then
		out[#out + 1] = ns:L(learnFmt):format(table.concat(learn, ", "))
	end
	return out
end

--- title, body (raw: "- " lines, **bold**) for this character, or nil when there is no text for this class.
function ns.ForeverWeaponAdvice()
	local cname, token = UnitClass("player")
	if not token then
		return nil
	end
	-- 25 Nov 2026 (Fable check): the class name UnitClass gives THIS character (a female character's name in de/fr/es/ru),
	-- not LOCALIZED_CLASS_NAMES_MALE.
	cname = (type(cname) == "string" and cname ~= "") and cname or (token:sub(1, 1) .. token:sub(2):lower())
	local title = ns:L("FWADV_TITLE_FMT"):format(cname)
	local def = CLASS_LINES[token]
	if def then
		local lvl = (UnitLevel and UnitLevel("player")) or 1
		local lines = {}
		for _, entry in ipairs(def.lines) do
			local key, maxLvl = entry, nil
			if type(entry) == "table" then
				key, maxLvl = entry[1], entry.maxLvl
			end
			if not maxLvl or lvl <= maxLvl then
				lines[#lines + 1] = "- " .. Tokens(ns:L(key))
			end
		end
		for _, s in ipairs(KnownAndLearn(def.learn, def.learn and "FWADV_LEARN_FMT" or "FWADV_LEARNANY_FMT", lvl)) do
			lines[#lines + 1] = "- " .. s
		end
		return title, table.concat(lines, "\n")
	end
	if token ~= "DRUID" then
		return nil
	end
	local lvl = (UnitLevel and UnitLevel("player")) or 1
	local dps = G("ITEM_MOD_DAMAGE_PER_SECOND_SHORT", "damage per second")
	local ap = G("STAT_ATTACK_POWER", "Attack Power")
	local str, agi = G("SPELL_STAT1_NAME", "Strength"), G("SPELL_STAT2_NAME", "Agility")
	local int, spi = G("SPELL_STAT4_NAME", "Intellect"), G("SPELL_STAT5_NAME", "Spirit")
	-- From level 40 the bear is Dire Bear Form (9634, GEMETEN; it replaces Bear Form, ForeverHowToPlay.lua).
	local bear, cat = SpellName(lvl >= 40 and 9634 or BEAR), SpellName(CAT)
	local lines = {}
	local function Add(s)
		lines[#lines + 1] = "- " .. s
	end
	if lvl < 10 then
		Add(ns:L("FWADV_PRE_FMT"):format("**" .. bear .. "**", "**" .. dps .. "**"))
	else
		local forms = lvl >= 20 and ns:L("FWADV_AND_FMT"):format(bear, cat) or bear
		Add(ns:L("FWADV_FORM_FMT"):format("**" .. forms .. "**", "**" .. dps .. "**", ap, dps))
	end
	local kinds = { SubName({ 2, 10 }, "Staves"), SubName({ 2, 5 }, "Two-Handed Maces"),
		ns:L("FWADV_FROMLVL_FMT"):format(SubName({ 2, 6 }, "Polearms"), 20) }
	Add(ns:L("FWADV_TWOHAND_FMT"):format("**" .. dps .. "**", table.concat(kinds, ", ")))
	if lvl >= 10 then -- check round 3 Dec (A+B): the line names your forms, none before 10
		Add(Tokens(ns:L("FWADV_DRU_NEWTYPE"))) -- 3 Dec 2026, see the note above PALADIN in CLASS_LINES
	end
	if lvl >= 20 then
		Add(ns:L("FWADV_STATS_FMT"):format(str, ap, agi, cat, ap, dps))
	else
		Add(ns:L("FWADV_STATS_LOW_FMT"):format(str, ap, agi, dps))
	end
	if lvl >= 10 then -- no bear yet before 10 (Fable check 25 Nov)
		Add(ns:L("FWADV_BEAR_FMT"):format("**" .. bear .. "**", SubName({ 4, 2 }, "Leather"), G("ARMOR", "Armor")))
	end
	Add(ns:L("FWADV_CAST_FMT"):format(int, spi))
	Add(ns:L("FWADV_STAFF_FMT"):format(str, agi))
	Add(ns:L("FWADV_ALL_FMT"):format(dps))
	-- what you can use now, and where to learn the two-handers you do not know yet (your side's trainers)
	for _, s in ipairs(KnownAndLearn(TWOHAND_KEYS, "FWADV_LEARN_FMT", lvl)) do
		Add(s)
	end
	return title, table.concat(lines, "\n")
end

--- The way to a trainer's city when you are not there yet, or nil. sameCont: you are on the city's continent.
local function Route(t, pcont)
	local here = PlayerMap()
	if here == t.map then
		return nil
	end
	-- 10 Nov 2026: from where YOU stand (ForeverTravel.lua). The fixed texts below assumed a start in your own capital.
	if ns.ForeverTravelSentence then
		local ok, s, walk = pcall(ns.ForeverTravelSentence, t.map, t.x, t.y)
		if ok and s then
			return s
		elseif ok and walk then
			return nil -- you can walk there: no route line
		end
	end
	local far = pcont ~= nil and CITY_CONT[t.city] ~= pcont
	if pcont == nil then
		far = true -- position unreadable: the long way is the safe one to show
	end
	local key = "FWEAP_ROUTE_" .. t.city .. (far and "_FAR" or "_NEAR")
	local s = ns:L(key)
	if s == key or s == "" then
		return nil -- a near route that needs no words (e.g. inside Undercity's own zone)
	end
	return s
end

--- The trainers on your side that teach a weapon, nearest first. Each: { t = row, dist = yards or nil }.
local function List(spell)
	local side = Side()
	local pc, px, py = PlayerWorld()
	local out = {}
	for _, t in ipairs(TRAINERS) do
		if t.side == side and Teaches(t, spell) then
			local tc, tx, ty = World(t.map, t.x, t.y)
			local dist
			if pc and tc and pc == tc then
				dist = math.sqrt((tx - px) ^ 2 + (ty - py) ^ 2)
			end
			out[#out + 1] = { t = t, dist = dist }
		end
	end
	table.sort(out, function(a, b)
		if a.dist and b.dist then
			return a.dist < b.dist
		end
		if a.dist or b.dist then
			return a.dist ~= nil
		end
		return a.t.name < b.t.name
	end)
	return out, pc
end

--[[ 29 Dec 2026 (the watcher's idea of 22 Nov, Rob via Sparring: "Ja doe maar"): the tooltip line on a weapon your class can
	learn and you do not know yet (ForeverItemTips.lua). Returns the line or nil, and always the reason (/mh usedfor).
	"Known" is IsPlayerSpell on the weapon skill. A client that cannot answer says "no" to everything, and that would be a
	false "you don't know this". So MH speaks only when the reading proves itself: at least one weapon skill reads as known
	(every class starts with one), and so does the kind of every weapon you are wearing. ]]
local WORN_SLOTS = { 16, 17, 18 } -- main hand, off hand, ranged

local function WeaponSub(id)
	local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if not (info and id) then
		return nil
	end
	local ok, _, _, _, _, _, classID, subID = pcall(info, id)
	return ok and classID == 2 and subID or nil
end

local function KnownReadingFails(mine)
	local any, bySub = false, {}
	for _, e in ipairs(mine) do
		any = any or e.known
		bySub[e.w.sub] = e
	end
	if not any then
		return "no weapon skill at all reads as known, so MH cannot tell"
	end
	for _, slot in ipairs(WORN_SLOTS) do
		local ok, id = pcall(GetInventoryItemID, "player", slot)
		if ok and type(id) == "number" and not (issecretvalue and issecretvalue(id)) then
			local e = bySub[WeaponSub(id) or -1]
			if e and not e.known then
				return ("you are wearing %s but it reads as not known, so MH cannot tell"):format(e.name)
			end
		end
	end
	return nil
end

function ns.ForeverWeaponLearnLine(sub)
	local mine, cur = MyWeapons(), nil
	for _, e in ipairs(mine) do
		if e.w.sub == sub then
			cur = e
		end
	end
	if not cur then
		return nil, "no weapon master skill of your class"
	end
	if cur.known then
		return nil, "you know " .. cur.name
	end
	local fails = KnownReadingFails(mine)
	if fails then
		return nil, fails
	end
	if not Side() then
		return nil, "cannot read your side (Alliance or Horde)"
	end
	local first = List(cur.w.spell)[1]
	if not first then
		return nil, "no weapon master on your side teaches " .. cur.name
	end
	local lvl = UnitLevel and UnitLevel("player") or 1
	local who, city = first.t.name, ZoneName(first.t.map)
	if cur.w.level and lvl < cur.w.level then
		return ns:L("FITEM_LEARN_LEVEL_FMT"):format(cur.w.level, cur.name, who, city),
			("%s not known, from level %d, shown: %s"):format(cur.name, cur.w.level, who)
	end
	return ns:L("FITEM_LEARN_FMT"):format(cur.name, who, city), ("%s not known, shown: %s"):format(cur.name, who)
end

local function GoTo(e, what)
	local t = e.t
	-- A place we saw this weapon master from beats the rounded list value (ForeverSeenPlaces.lua, Rob 11 Nov 2026).
	local tx, ty = t.x, t.y
	if ns.ForeverPlaceFix then
		tx, ty = ns.ForeverPlaceFix(t.npc, t.map, t.x, t.y)
	end
	if not (ns.SetBlizzardUserWaypoint and ns.SetBlizzardUserWaypoint(t.map, tx, ty)) then
		if not ns._mhWaypointYielded then -- the Forever Leveling Guide steers: Core already said why
			print(PREFIX .. ns:L("FVEND_NO_WAYPOINT"))
		end
		return false
	end
	ns.lastTarget = { mapID = t.map, x = tx, y = ty, name = t.name .. (what and (" (" .. what .. ")") or ""),
		via = "/mh weapons", arriveYards = 5, weaponNpc = t.npc, nearKey = "FARROW_NEAR_NPC", nearYards = 20 }
	ns._mhRouteOwner = "waypoint"
	if ns.ForeverTrainerMark then
		pcall(ns.ForeverTrainerMark, { npc = t.npc, name = t.name })
	end
	print(PREFIX .. ns:L("FVEND_ARROW_SET_FMT"):format(t.name, ZoneName(t.map),
		e.dist and Distance(e.dist) or ns:L("FVEND_OTHER_CONT")))
	return true
end

--------------------------------------------------------------------------------
-- Window (same look as "Where do I buy this?"; Shift+scroll and Escape via RegisterMidnightDialogPopup)
--------------------------------------------------------------------------------
local W, H, LEFT_W, BTN_STEP = 700, 500, 200, 27
local win, selected, Fill

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverWeapons", UIParent, "BackdropTemplate")
	f:SetSize(W, H)
	f:SetPoint("CENTER", 0, 40)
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
	f.wBtns = {}
	for i = 1, #WEAPONS do
		local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		b:SetSize(LEFT_W, 24)
		b:SetPoint("TOPLEFT", 20, -50 - (i - 1) * BTN_STEP)
		b:SetScript("OnClick", function(self)
			selected = self.spell
			Fill()
		end)
		-- 19 Nov 2026 (Rob: tooltips "overal waar een tooltip bestaat in de game"): the weapon skill's own tooltip.
		b:SetScript("OnEnter", function(self)
			if not (self.spell and GameTooltip) then
				return
			end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			local ok = pcall(GameTooltip.SetSpellByID, GameTooltip, self.spell)
			if ok and (GameTooltip:NumLines() or 0) > 0 then
				GameTooltip:Show()
			else
				GameTooltip:Hide()
			end
		end)
		b:SetScript("OnLeave", function()
			if GameTooltip then
				GameTooltip:Hide()
			end
		end)
		f.wBtns[i] = b
	end
	local rx = 20 + LEFT_W + 16
	f.head = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.head:SetPoint("TOPLEFT", rx, -52)
	f.head:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.head:SetJustifyH("LEFT")
	f.sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.sub:SetPoint("TOPLEFT", f.head, "BOTTOMLEFT", 0, -4)
	f.sub:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.sub:SetJustifyH("LEFT")
	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", rx, -104)
	scroll:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -40, 64)
	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(W - rx - 44, 10)
	scroll:SetScrollChild(child)
	f.scroll, f.child, f.rows = scroll, child, {}
	f.hint = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.hint:SetPoint("BOTTOMLEFT", 22, 18)
	f.hint:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.hint:SetJustifyH("LEFT")
	-- 12 Nov 2026: what your chosen direction pairs with (ForeverDirection.lua), above the hint.
	f.dir = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.dir:SetPoint("BOTTOMLEFT", f.hint, "TOPLEFT", 0, 6)
	f.dir:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.dir:SetJustifyH("LEFT")
	f:SetScript("OnShow", function()
		Fill()
	end)
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	else
		tinsert(UISpecialFrames, f:GetName())
	end
	if ns.ForeverStyle and ns.ForeverStyle.SkinPanel then -- style A, opaque (Rob, 22 Nov 2026: "Doe maar vensters A")
		ns.ForeverStyle.SkinPanel(f, function()
			Fill()
		end)
	end
	f:Hide()
	win = f
	return f
end

local function Row(f, i)
	local r = f.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, f.child)
	r:SetWidth(f.child:GetWidth())
	r.name = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	r.name:SetPoint("TOPLEFT", 4, -2)
	r.name:SetPoint("RIGHT", r, "RIGHT", -84, 0)
	r.name:SetJustifyH("LEFT")
	r.name:SetWordWrap(false)
	r.info = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.info:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -2)
	r.info:SetPoint("RIGHT", r, "RIGHT", -84, 0)
	r.info:SetJustifyH("LEFT")
	r.info:SetWordWrap(false)
	r.route = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	r.route:SetPoint("TOPLEFT", r.info, "BOTTOMLEFT", 0, -3)
	r.route:SetPoint("RIGHT", r, "RIGHT", -4, 0)
	r.route:SetJustifyH("LEFT")
	r.route:SetWordWrap(true)
	r.go = CreateFrame("Button", nil, r, "UIPanelButtonTemplate")
	r.go:SetSize(76, 22)
	r.go:SetPoint("TOPRIGHT", r, "TOPRIGHT", -2, -4)
	r.go:SetScript("OnClick", function(self)
		if self.entry then
			GoTo(self.entry, self.what)
		end
	end)
	if ns.ForeverStyle and ns.ForeverStyle.SkinPart then
		ns.ForeverStyle.SkinPart(r)
	end
	f.rows[i] = r
	return r
end

Fill = function()
	local f = Build()
	f.title:SetText(ns:L("FWEAP_TITLE"))
	local mine = MyWeapons()
	local lvl = UnitLevel and UnitLevel("player") or 1
	-- Default pick: the first weapon you do not know yet (else the first one).
	local found = false
	for _, e in ipairs(mine) do
		if e.w.spell == selected then
			found = true
		end
	end
	if not found then
		selected = nil
		for _, e in ipairs(mine) do
			if not e.known then
				selected = e.w.spell
				break
			end
		end
		selected = selected or (mine[1] and mine[1].w.spell)
	end
	local cur
	-- 12 Nov 2026 (Rob via sparring: "1 en 2, de wapens er meteen bij"): mark what fits your chosen direction. Only a
	-- mark: nothing is hidden, the player chooses (the fit itself comes from player guides, ForeverDirection.lua).
	local band, tree, fit, shieldName
	if ns.ForeverDirectionWeaponFit then
		band, tree, fit, shieldName = ns.ForeverDirectionWeaponFit()
	end
	for i, b in ipairs(f.wBtns) do
		local e = mine[i]
		if e then
			b.spell = e.w.spell
			local label = e.name
			if e.known then
				label = "|cff9d9d9d" .. label .. "  " .. ns:L("FWEAP_KNOWN_TAG") .. "|r"
			elseif lvl < (e.w.level or 1) then
				label = "|cff9d9d9d" .. label .. "  " .. ns:L("FWEAP_LEVEL_TAG_FMT"):format(e.w.level) .. "|r"
			end
			if fit and fit[e.w.key] then
				label = "|cff40ff40+|r " .. label
			end
			b:SetText(label)
			b:Show()
			if ns.ForeverStyle and ns.ForeverStyle.SetMarked then
				ns.ForeverStyle.SetMarked(b, e.w.spell == selected)
			end
			if e.w.spell == selected then
				b:LockHighlight()
				cur = e
			else
				b:UnlockHighlight()
			end
		else
			b:Hide()
		end
	end
	if not band then
		f.dir:SetText("")
	elseif fit then
		local names = {}
		for _, e in ipairs(mine) do
			if fit[e.w.key] then
				names[#names + 1] = e.name
			end
		end
		if shieldName then
			names[#names + 1] = shieldName
		end
		f.dir:SetText(ns:L("FWEAP_DIR_FIT_FMT"):format(tree, table.concat(names, ", ")))
	else
		f.dir:SetText(DirNoneText(tree))
	end
	if not cur then
		f.head:SetText(ns:L("FWEAP_NONE"))
		f.sub:SetText("")
		for _, r in ipairs(f.rows) do
			r:Hide()
		end
		f.hint:SetText(ns:L("FWEAP_HINT"))
		return f
	end
	local list, pcont = List(cur.w.spell)
	f.head:SetText(ns:L("FWEAP_COUNT_FMT"):format(cur.name, #list))
	local c = MeasuredCost(cur.name)
	local cost = c and Money(c)
	local sub
	if cur.known then
		sub = ns:L("FWEAP_SUB_KNOWN")
	elseif cur.w.level and lvl < cur.w.level then
		sub = cost and ns:L("FWEAP_SUB_LEVEL_FMT"):format(cur.w.level, cost)
			or ns:L("FWEAP_SUB_LEVEL_NOCOST_FMT"):format(cur.w.level)
	else
		sub = cost and ns:L("FWEAP_SUB_LEARN_FMT"):format(cost) or ns:L("FWEAP_SUB_LEARN_NOCOST")
	end
	if pcont == nil then
		sub = sub .. "  " .. ns:L("FVEND_NOPOS")
	end
	if #list == 0 then
		sub = sub .. "  " .. ns:L("FWEAP_EMPTY")
	end
	f.sub:SetText(sub)
	local y = 0
	for i, e in ipairs(list) do
		local r = Row(f, i)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", f.child, "TOPLEFT", 0, y)
		r.name:SetText(e.t.name)
		r.info:SetText(ZoneName(e.t.map) .. " · " .. (e.dist and Distance(e.dist) or ns:L("FVEND_OTHER_CONT")))
		local route = Route(e.t, pcont)
		r.route:SetText(route and (ns:L("FWEAP_ROUTE_LABEL") .. " " .. route) or "")
		local h = 38 + (route and (r.route:GetStringHeight() + 4) or 0)
		r:SetHeight(h)
		r.go:SetText(ns:L("FVEND_ARROW"))
		r.go.entry, r.go.what = e, cur.name
		r:Show()
		y = y - h - 6
	end
	for i = #list + 1, #f.rows do
		f.rows[i]:Hide()
	end
	f.child:SetHeight(math.max(10, -y))
	f.scroll:SetVerticalScroll(0)
	f.hint:SetText(ns:L("FWEAP_HINT"))
	return f
end

--- A new direction was chosen (ForeverDirection.lua): redraw when open.
function ns.ForeverWeaponsRefresh()
	if win and win:IsShown() then
		Fill()
	end
end

--- 17 Nov 2026, product plan step 4 (the overview's Find tab): your class's weapons, the same marks as this window.
--- Each: { spell, key, name, known, level, tooLow, fit }; second value = the direction line (or nil).
function ns.ForeverWeaponFindList()
	local lvl = UnitLevel and UnitLevel("player") or 1
	local band, tree, fit, shieldName
	if ns.ForeverDirectionWeaponFit then
		band, tree, fit, shieldName = ns.ForeverDirectionWeaponFit()
	end
	local out, names = {}, {}
	for _, e in ipairs(MyWeapons()) do
		local isFit = fit and fit[e.w.key] or nil
		out[#out + 1] = { spell = e.w.spell, key = e.w.key, name = e.name, known = e.known, level = e.w.level,
			tooLow = lvl < (e.w.level or 1), fit = isFit }
		if isFit then
			names[#names + 1] = e.name
		end
	end
	local dirText
	if band and fit then
		if shieldName then
			names[#names + 1] = shieldName
		end
		dirText = ns:L("FWEAP_DIR_FIT_FMT"):format(tree, table.concat(names, ", "))
	elseif band then
		dirText = DirNoneText(tree)
	end
	return out, dirText
end

--- The weapon masters on your side that teach `spell`, nearest first: rows { name, zone, dist, route, go }, whether your
--- position could be read, and one sentence about you and this weapon (known / from level N / cost).
function ns.ForeverWeaponFindRows(spell)
	local cur
	for _, e in ipairs(MyWeapons()) do
		if e.w.spell == spell then
			cur = e
		end
	end
	if not cur then
		return {}, false, ns:L("FWEAP_NONE")
	end
	local lvl = UnitLevel and UnitLevel("player") or 1
	local c = MeasuredCost(cur.name)
	local cost = c and Money(c)
	local sub
	if cur.known then
		sub = ns:L("FWEAP_SUB_KNOWN")
	elseif cur.w.level and lvl < cur.w.level then
		sub = cost and ns:L("FWEAP_SUB_LEVEL_FMT"):format(cur.w.level, cost)
			or ns:L("FWEAP_SUB_LEVEL_NOCOST_FMT"):format(cur.w.level)
	else
		sub = cost and ns:L("FOV_FIND_WEAP_LEARN_FMT"):format(cost) or ns:L("FOV_FIND_WEAP_LEARN_NOCOST")
	end
	local list, pcont = List(spell)
	local rows = {}
	for _, e in ipairs(list) do
		rows[#rows + 1] = { name = e.t.name, zone = ZoneName(e.t.map), dist = e.dist, route = Route(e.t, pcont) or false,
			go = function()
				return GoTo(e, cur.name)
			end }
	end
	return rows, pcont ~= nil, sub
end

function ns.ShowForeverWeapons()
	-- Product plan step 4: every way into this window lands on the overview's Find tab (this window is the fallback).
	if ns.ShowForeverFind then
		ns.ShowForeverFind("weapon")
		return
	end
	local f = Build()
	if f:IsShown() then
		f:Hide()
	else
		f:Show()
	end
end

--------------------------------------------------------------------------------
-- Measuring: what a weapon master's own window lists (the teach lists above are DERIVED)
--------------------------------------------------------------------------------
local lastSeen = "no weapon master opened yet this session"

local function NpcId()
	local guid = UnitGUID and UnitGUID("npc")
	if type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then
		return nil
	end
	return tonumber(guid:match("^Creature%-[^%-]+%-[^%-]+%-[^%-]+%-[^%-]+%-(%d+)"))
end

local function RecordTrainer(npc)
	local t = TRAINER_BY_NPC[npc]
	if not (t and ns.db and GetNumTrainerServices and GetTrainerServiceInfo) then
		return
	end
	local okN, n = pcall(GetNumTrainerServices)
	n = okN and tonumber(n) or 0
	local rows = {}
	for i = 1, n do
		local ok, name, s1, s2 = pcall(GetTrainerServiceInfo, i)
		if ok and type(name) == "string" and name ~= "" then
			-- 12 Dec 2026 (research B, WAPENVAARDIGHEID_KOSTEN_B): also the game's own price (copper) and level, so the
			-- "10 silver / Polearms 1 gold" from the guides can be checked. "c?" / "L?" = the client gave nothing.
			local cost, req = "?", "?"
			if GetTrainerServiceCost then
				local okC, c = pcall(GetTrainerServiceCost, i)
				if okC and type(c) == "number" and not (issecretvalue and issecretvalue(c)) then
					cost = tostring(c)
				end
			end
			if GetTrainerServiceLevelReq then
				local okL, l = pcall(GetTrainerServiceLevelReq, i)
				if okL and type(l) == "number" and not (issecretvalue and issecretvalue(l)) then
					req = tostring(l)
				end
			end
			rows[#rows + 1] = name .. " = " .. tostring(s1) .. (s2 ~= nil and ("/" .. tostring(s2)) or "")
				.. " c" .. cost .. " L" .. req
		end
	end
	-- The window's own filters can hide rows (TalentsForeverBook, 9 Nov changelog: "filters stay the way you set them").
	local filters = {}
	if GetTrainerServiceTypeFilter then
		for _, k in ipairs({ "available", "unavailable", "used" }) do
			local ok, v = pcall(GetTrainerServiceTypeFilter, k)
			filters[#filters + 1] = k .. "=" .. (ok and tostring(v) or "?")
		end
	end
	ns.db.foreverWeaponSeen = ns.db.foreverWeaponSeen or {}
	ns.db.foreverWeaponSeen[npc] = { name = t.name, at = date("%Y-%m-%d %H:%M"), rows = rows,
		filters = table.concat(filters, " "), level = UnitLevel("player"), class = select(2, UnitClass("player")) }
	lastSeen = ("%s: %d rows saved (filters %s)"):format(t.name, #rows, #filters > 0 and table.concat(filters, " ") or "?")
end

--------------------------------------------------------------------------------
-- /mh weapons
--------------------------------------------------------------------------------
function ns.ForeverWeaponsSlash(arg)
	arg = (arg or ""):lower()
	if arg == "check" then
		local _, _, classId = UnitClass("player")
		print(PREFIX .. ("weapons: class %s (bit %d), side %s, level %d, %d weapon masters in the data"):format(
			tostring(classId), ClassBit(), tostring(Side()), UnitLevel("player") or 0, #TRAINERS))
		local test = {}
		for _, name in ipairs({ "IsPlayerSpell", "IsSpellKnown" }) do
			test[#test + 1] = name .. (_G[name] and " yes" or " MISSING")
		end
		print("  known via: " .. table.concat(test, ", "))
		for _, e in ipairs(MyWeapons()) do
			local list = List(e.w.spell)
			print(("  %s (%d): %s; %d trainer(s) on your side%s"):format(e.name, e.w.spell,
				e.known and "KNOWN" or "not known", #list, list[1] and (", nearest " .. list[1].t.name) or ""))
			-- 29 Dec 2026: what the tooltip on such a weapon says, through the same function, with the reason.
			local line, why = ns.ForeverWeaponLearnLine(e.w.sub)
			print("    tooltip: " .. (line and ('"' .. line .. '"') or "silent") .. " (" .. why .. ")")
		end
		local seen = ns.db and ns.db.foreverWeaponSeen
		local n = 0
		for npc, s in pairs(seen or {}) do
			n = n + 1
			print(("  measured %s (%d) on %s: %d rows"):format(s.name or "?", npc, s.at or "?", #(s.rows or {})))
			-- 12 Dec 2026: the rows themselves (since today with the game's price "c<copper>" and level "L<n>").
			for _, row in ipairs(s.rows or {}) do
				print("    " .. row)
			end
		end
		print("  trainer windows measured: " .. n .. " · this session: " .. lastSeen)
		-- 12 Dec 2026: the weapon line on "Do this now" and the start page, with the reason (it can stay silent).
		local adv = ns.ForeverWeaponsAdvice()
		print("  do-this-now weapon line: " .. (adv and (adv.why .. ' -> "' .. adv.head .. '"'
			.. (adv.sub and (' + small line "' .. adv.sub .. '"') or "")) or "none (nothing to learn)"))
		return
	end
	ns.ShowForeverWeapons()
end

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------
local ev = CreateFrame("Frame")
ev:RegisterEvent("TRAINER_SHOW")
ev:RegisterEvent("SPELLS_CHANGED")
ev:SetScript("OnEvent", function(_, event)
	if event == "TRAINER_SHOW" then
		local npc = NpcId()
		if npc and TRAINER_BY_NPC[npc] then
			-- The list fills a moment after the window opens.
			C_Timer.After(0.5, function()
				RecordTrainer(npc)
			end)
			local lt = ns.lastTarget
			if lt and lt.via == "/mh weapons" and ns._mhRouteOwner == "waypoint" and lt.weaponNpc == npc then
				ns._mhRouteOwner = nil -- you found him: NativeArrow tears the route down
			end
		end
	elseif event == "SPELLS_CHANGED" then
		if win and win:IsShown() then
			Fill() -- a weapon just learned turns grey
		end
	end
end)
