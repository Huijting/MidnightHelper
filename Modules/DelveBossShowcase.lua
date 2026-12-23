--[[
	Midnight Helper — Delve Coach boss 3D previews (PlayerModel + creature IDs).
	IDs from Wowhead nether tooltip API / Icy Veins–linked NPC pages.
]]

local _, ns = ...

---@class MHDelveBossFrame
---@field cam number|nil
---@field x number|nil
---@field y number|nil
---@field z number|nil
---@field facing number|nil
---@field portraitZoom number|nil

---@class MHDelveBossVisual
---@field creatureId number
---@field label string
---@field displayId number|nil -- CreatureDisplayInfo id when SetCreature is unreliable
---@field storyKeys string[]|nil
---@field storyHints string[]|nil
---@field storySpellIds number[]|nil
---@field storyQuestIds number[]|nil
---@field storyCriteriaIds number[]|nil
---@field tipLineMatch string[]|nil
---@field cam number|nil
---@field x number|nil
---@field y number|nil
---@field z number|nil
---@field facing number|nil
---@field portraitZoom number|nil

-- SetCamDistanceScale: higher = camera further = smaller on screen (more body visible).
-- Tuned from in-game Delve Coach screenshots (May 2026).
local DEFAULT_BOSS_FRAME = {
	cam = 1.0,
	x = 0,
	y = 0,
	z = 0,
	facing = 0.32,
	portraitZoom = 0,
}

local BOSS_CAM_MIN = 0.45
local BOSS_CAM_MAX = 2.0
local BOSS_CAM_WHEEL_STEP = 0.07
local MODEL_RETRY_DELAYS = { 0, 0.12, 0.3, 0.6, 1.0, 1.8, 3.0 }

local function GetDelveCoachSettings()
	local s = ns.db and ns.db.ui and ns.db.ui.delveCoach
	return type(s) == "table" and s or nil
end

function ns:GetDelveBossCamOverride(creatureId)
	local s = GetDelveCoachSettings()
	if not s or type(s.bossCam) ~= "table" then
		return nil
	end
	creatureId = tonumber(creatureId)
	if not creatureId then
		return nil
	end
	local cam = tonumber(s.bossCam[creatureId]) or tonumber(s.bossCam[tostring(creatureId)])
	if not cam then
		return nil
	end
	return math.max(BOSS_CAM_MIN, math.min(BOSS_CAM_MAX, cam))
end

function ns:SetDelveBossCamOverride(creatureId, cam)
	local s = GetDelveCoachSettings()
	if not s then
		return
	end
	creatureId = tonumber(creatureId)
	cam = tonumber(cam)
	if not creatureId or not cam then
		return
	end
	if type(s.bossCam) ~= "table" then
		s.bossCam = {}
	end
	s.bossCam[creatureId] = math.max(BOSS_CAM_MIN, math.min(BOSS_CAM_MAX, cam))
end

--- Scroll up = zoom in (model larger); scroll down = zoom out.
function ns:AdjustDelveBossCam(model, creatureId, bossEntry, wheelDelta)
	if not model or not creatureId or not wheelDelta or wheelDelta == 0 then
		return
	end
	creatureId = tonumber(creatureId)
	if not creatureId then
		return
	end
	local frame = self:GetDelveBossFrame(creatureId, bossEntry)
	local cam = tonumber(frame.cam) or DEFAULT_BOSS_FRAME.cam
	if wheelDelta > 0 then
		cam = cam - BOSS_CAM_WHEEL_STEP
	else
		cam = cam + BOSS_CAM_WHEEL_STEP
	end
	self:SetDelveBossCamOverride(creatureId, cam)
	frame.cam = self:GetDelveBossCamOverride(creatureId) or cam
	self:ApplyDelveBossFrameSettings(model, frame)
	return frame.cam
end

--- Per-creature camera tweaks.
local CREATURE_FRAMES = {
	[246621] = { cam = 1.05 },
	[246680] = { cam = 0.86 }, -- Lumenia: too small
	[247114] = { cam = 1.38, z = -0.04 }, -- Jin'Ma: torso close-up
	[247910] = { cam = 1.22, z = -0.10, y = -0.03 }, -- Gyrospore: dark, cap clipped
	[247397] = { cam = 1.28, z = -0.10 }, -- Brightthorn
	[247526] = { cam = 1.18, z = -0.08 }, -- Mycomight
	[248257] = { cam = 1.18, z = -0.08 }, -- legacy placeholder
	[248320] = { cam = 1.28, z = -0.10 }, -- Unstoppable Thornmaw (event mob)
	[250939] = { cam = 1.42, z = -0.08 }, -- Mul'tha'ul: shoulders only
	[251032] = { cam = 0.86, z = -0.02 }, -- Darza: too small / dark
	[252352] = { cam = 1.05 },
	[254772] = { cam = 1.15, z = -0.06, y = -0.02 }, -- Hydrangea
	[254769] = { cam = 1.32 }, -- Garand: torso close-up
	[254773] = { cam = 1.08 }, -- Voidscorned Vagrant
	[255108] = { cam = 0.98 },
	[256683] = { cam = 0.96 },
	[251600] = { cam = 1.35 }, -- Infiltrator Gulkat: torso close-up
	[256817] = { cam = 1.35 }, -- legacy wrong id; keep cam override if saved
	[248676] = { cam = 0.88 }, -- Patram: too small
}

---@type table<string, MHDelveBossVisual[]>
ns.DELVE_BOSS_SHOWCASE = {
	shadow_enclave = {
		-- 15 Sep 2026 (delve Season 2 audit): the 12.1 story Infiltrate and Ameliorate ends at Abominable
		-- Blunder, not Antenorian. GEMETEN in DB2: CriteriaTree 222632 "Abominable Blunder slain" (live
		-- 12.1.0.69814). npc 260174 is Wowhead's; a wrong id only means no model loads. The encounter the
		-- client reports may be DB2 3477 "Appalling Potadpolastrophy", the delve's only other row.
		{ creatureId = 252352, label = "Lord Antenorian", storyKeys = { "Mirror Shine", "Shadowy Supplies", "Traitor's Due" },
			tipLineMatch = { "Antenorian", "Mirror Shine", "Shadowy Supplies", "Supplies", "Traitor's Due" } },
		{ creatureId = 260174, label = "Abominable Blunder", storyKeys = { "Infiltrate and Ameliorate" },
			tipLineMatch = { "Blunder", "Ameliorate", "Potadpolastrophy" },
			storyHints = { "infiltrate and ameliorate", "ula'tek summoner", "cauldron" } },
	},
	collegiate_calamity = {
		-- storyKeys: English only since 26 Oct 2026. The other languages come from Blizzard's measured names
		-- (StoryMatches → ns.DelveStoryEnglishName); the hand-made ones here were partly wrong ("Fakultät der Angst").
		{ creatureId = 254773, label = "Voidscorned Vagrant", storyKeys = {
			"Academy Under Siege",
		}, tipLineMatch = { "Voidscorned", "Vagrant", "Under Siege", "unter Belagerung", "assiégée", "asedio", "sob cerco", "Belagerung" },
			storyHints = { "arcane ward", "void portal", "devouring host", "student project" } },
		{ creatureId = 254769, label = "Infiltrator Garand", storyKeys = {
			"Faculty of Fear",
		}, tipLineMatch = { "Garand", "Faculty of Fear", "Faculty", "Fakultät", "Faculté", "Facultad", "Faculdade", "Peur", "Miedo", "Angst" },
			storyHints = { "eye of revelation", "infiltrator", "disguised", "suspicious student" } },
		{ creatureId = 254772, label = "Hydrangea", storyKeys = {
			"Invasive Glow", "Invasive Growth",
		}, storySpellIds = { 1253664 }, tipLineMatch = { "Hydrangea", "Hortensie", "Hortensia", "Hortênsia", "Invasive Glow", "Invasives Leuchten", "Lueur envahissante", "Resplandor invasivo", "Brilho Invasivo" },
			storyHints = { "deweeder", "luminbulb", "weedling", "glaring glowcap" } },
	},
	the_darkway = {
		-- 256817 = live delve showcase (CF); 251600 = Wowhead NPC fallback.
		-- tipLineMatch covers every Darkway line that was Gulkat's before Venomborne joined:
		-- with one boss nothing was filtered, with two the filter keeps only matching lines.
		-- The spell tokens match the raw {SPELL:@...} markup, so they hold on every client.
		{ creatureId = 256817, label = "Infiltrator Gulkat", creatureIdFallback = { 251600 }, storyKeys = {
			"Focusers Under Pressure", "Leyline Technician", "Ogre Powered",
		}, tipLineMatch = { "Gulkat", "Twilight Seeker", "abyssal_burst", "illusory_deceit", "Focusers", "Leyline", "Ogre Powered", "Arcway" } },
		-- ✅ NAME MEASURED: DelveHistory logged "Replicating Venomborne" from ENCOUNTER_END on
		-- four Tier 11 Darkway runs (7 and 10 Sep 2026), and Rob killed it in the Grudge Pit on
		-- 11 Sep. The variant is Eggsplosive Growth, whose DB2 text names the Children of Ula'tek.
		-- ✅ creatureId 269179 came from Wowhead and is CONFIRMED by eye, the way Azta'rec was: Rob
		-- killed the boss on 11 Sep 2026 and then saw this model in the coach — "het model staat er
		-- en klopt".
		{ creatureId = 269179, label = "Replicating Venomborne", storyKeys = { "Eggsplosive Growth" },
			tipLineMatch = { "Venomborne", "Eggsplosive" },
			storyHints = { "eggsplosive growth", "children of ula'tek" } },
	},
	parhelion_plaza = {
		{ creatureId = 246621, label = "Gladius Slaurna" },
	},
	atal_aman = {
		-- 15 Sep 2026: tipLineMatch covers every Atal'Aman line that was Jin'Ma's before the Season 2
		-- variant Venomous Vapors brought a second boss (Rob met Disciple of Vashnik there, Tier 11).
		-- With one boss nothing was filtered; with two, only matching lines stay. The spell tokens are
		-- raw markup, and "NPC" / "PNJ" catch the third trash line in every translation.
		-- ⚠️ 26 Oct 2026: the variant words were English in all seven languages until today; Rob's rule of
		-- 20 Oct (the client's own name) now applies. The story names in every language come from storyKeys
		-- (GetBossTipLineMatchers); the tribe names below are measured (round 4 report, table 2a).
		{ creatureId = 247114, label = "Spiritflayer Jin'Ma", storyKeys = {
			"Ritual Interrupted", "Toadly Unbecoming", "Totem Annihilation",
		}, tipLineMatch = { "Jin'Ma", "Ritual", "Toadly", "Totem", "Vilebranch", "Spiritpaw", "Akil'zon", "NPC", "PNJ",
			"flaying_knife", "raging_spirits", "claim_spirits",
			"Blutfratzen", "Vilebranche", "Vilrama", "vilrama", "Ramatorpe", "Ramovile", "Порочной Ветви",
			"Geisterpfoten", "pattes-spirituelles", "Pataespíritu", "zarpánima", "Espiritursos", "Espiriturso", "Zampaspirito",
			"Призрачной Лапы", "Akil’zon", "Акил'зон" } },
		-- Season 2 variant Venomous Vapors. Boss name GEMETEN on Rob's screen, 15 Sep 2026 ("0/1 Disciple
		-- of Vashnik slain", Tier 11). creatureId 267970 is Wowhead's Atal'Aman npc (a research helper,
		-- 15 Sep); the same boss is 268150 in Shadowguard Point. Not yet confirmed by eye in the coach:
		-- a wrong id only means no model loads. Every tip line for it names "Vashnik" or the variant.
		{ creatureId = 267970, label = "Disciple of Vashnik", storyKeys = { "Venomous Vapors" },
			tipLineMatch = { "Vashnik", "Venomous Vapors" },
			-- "marla" ... "springstep rune": the objective lines Rob's tracker showed (15 Sep 2026), which
			-- match DB2 CriteriaTree 229389 word for word.
			storyHints = { "venomous vapors", "toxic cloud", "venom viper", "disciple of vashnik",
				"marla spoken to", "fire gauntlet", "springstep rune" } },
	},
	twilight_crypts = {
		-- 15 Sep 2026: the 12.1 story Why'd it have to be snakes? ends at Replicating Venomborne. GEMETEN in
		-- DB2: CriteriaTree 222301 and 232506 "Replicating Venomborne defeated" (TwilightsBlade02 V04). The
		-- same boss as in The Darkway and The Grudge Pit; this delve's own npc id is not measured.
		{ creatureId = 251032, label = "Blademaster Darza", storyKeys = { "Loosed Loa", "Party Crasher", "Trapped!" },
			tipLineMatch = { "Darza", "Loosed Loa", "Party Crasher", "Trapped", "Mot'amra", "Mot’amra", "Мот'амр" } },
		{ creatureId = 269179, label = "Replicating Venomborne", storyKeys = { "Why'd it have to be snakes?" },
			tipLineMatch = { "Venomborne", "snakes?" },
			storyHints = { "why'd it have to be snakes", "harrison jones" } },
	},
	gulf_of_memory = {
		{ creatureId = 246680, label = "Lumenia", storyKeys = { "Alnmoth Munchies", "Sporasaur Special" }, tipLineMatch = { "Lumenia", "Munchies", "Sporasaur", "Sporasaurier", "Sporassauro", "Larica" } },
		{ creatureId = 250939, label = "Mul'tha'ul", storyKeys = { "Descent of the Haranir" }, tipLineMatch = { "Mul'tha'ul", "Haranir", "Descent", "Abstammung", "Descida", "Descente" } },
	},
	grudge_pit = {
		{ creatureId = 247397, label = "Brightthorn", storyKeys = {
			"Lightbloom Invasion",
		}, tipLineMatch = { "Brightthorn", "Lightbloom Invasion", "Lightbloom" },
			storyHints = { "lightbloom invasion", "lightbloom attackers", "entangled", "barricade", "thornmaw", "unstoppable thornmaw", "entangled fighter" } },
		{ creatureId = 247910, label = "Gyrospore", storyKeys = {
			"Arena Champion", "Enter the arena",
		}, tipLineMatch = { "Gyrospore", "Gyrospor", "Girospor", "Arena Champion", "Champion" },
			storyHints = { "arena champion", "enter the arena", "gyrospore", "moldrus", "bogdamp", "toxic twins", "sporbit" },
			storyCriteriaIds = { 106002 } },
		{ creatureId = 247526, label = "Mycomight", storyKeys = {
			"Dastardly Rotstalk",
		}, tipLineMatch = { "Mycomight", "Rotstalk", "Dastardly" },
			storyHints = { "dastardly rotstalk", "rotstalk", "heel", "taunt", "fan favorite", "villainous" } },
		-- 12.1 variant Fungal Pharmacon. Boss name from Rob's own kill, 11 Sep 2026 (nameplate),
		-- the same Replicating Venomborne DelveHistory logged in The Darkway; id as above (confirmed).
		{ creatureId = 269179, label = "Replicating Venomborne", storyKeys = { "Fungal Pharmacon" },
			tipLineMatch = { "Venomborne", "Pharmacon" },
			storyHints = { "fungal pharmacon", "children of ula'tek" } },
	},
	sunkiller_sanctum = {
		{ creatureId = 256683, label = "Esuritus", storyKeys = { "Core of the Problem", "Gravitational Effect" } },
	},
	shadowguard_point = {
		-- 15 Sep 2026: Patram's lines get their own match words now that the Season 2 story Basilisk
		-- Blitz ends in a second boss. Variant words stay English in every language; "ethereal" and
		-- Spanish "etéreo" catch the trash line, and the spell tokens the boss lines.
		{ creatureId = 248676, label = "Chief-Arcanist Patram", storyKeys = {
			"Results: Calamitous", "Captured Wildlife", "Stolen Mana",
		}, tipLineMatch = { "Patram", "Calamitous", "Captured Wildlife", "Wildlife", "Stolen Mana", "ethereal", "etéreo",
			"void_bolt_patram", "submit_to_the_void", "discordant_hymn" } },
		-- The same Disciple of Vashnik as in Atal'Aman (see there); npc 268150 in this delve (Wowhead,
		-- research helper 15 Sep). Not yet seen in the coach by Rob.
		{ creatureId = 268150, label = "Disciple of Vashnik", storyKeys = { "Basilisk Blitz" },
			tipLineMatch = { "Vashnik", "Basilisk Blitz" },
			storyHints = { "basilisk blitz", "disciple of vashnik" } },
	},
	torments_rise = {
		{ creatureId = 255108, label = "Nullaeus" },
	},

	-- ⚠️ 12.1-delves, 15 aug 2026 — namen MULTI-SOURCE (Method + Icy Veins), creature-
	-- ids uit Wowheads suggestions-endpoint (enkelbrons; de gewone zoekindex kent ze
	-- nog niet). Beide delves hebben per verhaalvariant een ándere eindboss. Niet op
	-- Robs client gemeten: een fout id laat gewoon geen model laden (de showcase valt
	-- stil terug), dus dit is veilig te proberen. DelveHistory logt de echte bossnaam
	-- bij de eerstvolgende run — dat is de meting die dit bevestigt of corrigeert.
	-- ✅ 15 Sep 2026 (delve Season 2 audit): both bosses are GEMETEN in DB2 (DungeonEncounter, map 3038:
	-- Gralka Snake-Eater 3512, Osseous Amalgamation 3560) and in Rob's own run log. Which story ends at
	-- which boss comes from two guides that agree (Icy Veins, Method): AFGELEID.
	gnarldor_isle = {
		{ creatureId = 260309, label = "Gralka Snake-Eater", storyKeys = { "Olds and Ends", "Speaking Their Language" },
			tipLineMatch = { "Gralka", "Olds and Ends", "Speaking Their Language" } },
		{ creatureId = 267736, label = "Osseous Amalgamation", storyKeys = { "Minchi's Osseous Adventure" },
			tipLineMatch = { "Osseous", "Minchi" } },
	},
	-- ⚠️ VENOMFALL DEEPS — hetzelfde patroon als Drakta hieronder, en het antwoord op
	-- Robs vraag van 19 aug: "we hebben voor andere delves toch ook een animatie terwijl
	-- ze niet in-game te herkennen zijn?"
	--
	-- Klopt, en dit is waarom het werkt: een model komt uit een CREATURE-ID via
	-- SetCreature, niet uit de naam en niet uit de GUID. Beide van die twee zijn hier
	-- dicht — Azta'rec's GUID is secret (gemeten, 19 aug) en `/mh npc` gaf op alle vijf
	-- de ids "name is secret" terug. Het model trekt zich daar niets van aan.
	--
	-- ✅ 265500 BEVESTIGD 19 aug. Het kwam van Wowhead, en de naam-route was dicht — maar
	-- het model rendert wél, en Rob stond ervoor. Zijn screenshot toont het venster en de
	-- echte baas naast elkaar: hetzelfde silhouet, dezelfde magenta kam, dezelfde horens.
	-- Ogen als meetinstrument, precies zoals bij Drakta hieronder.
	--
	-- ⚠️ EN LET OP WAT DIT OVER SECRET VALUES ZEGT. Zijn nameplate zei gewoon "Azta'rec"
	-- terwijl `/mh npc` op ditzelfde id "name is secret" teruggaf. Secret betekent dus
	-- niet "de client weet het niet" maar "de client vertelt het jou niet" — de speler
	-- ziet het, de addon niet. Wie ooit uit een secret naam concludeert dat iets niet
	-- bestaat, kijkt naar het verkeerde bewijs.
	venomfall_deeps = {
		{ creatureId = 265500, label = "Azta'rec" },
	},
	ring_of_glory = {
		-- ✅ Drakta als eindboss is door Rob zelf bevestigd (run van 14 aug, "het was
		-- Drakta !!"). Zijn ogen tellen als bron voor de NAAM; het creature-id blijft
		-- van Wowheads suggestions-endpoint tot een gelogde run het vastlegt.
		-- 15 Sep 2026: DB2 map 3077 = Gnok 3514, "Gnok?" 3515, Drakta, Hero of the Arena 3535 and an unseen
		-- Tarem'be 3536. Open Night and Game Day end at Drakta, Adopt-a-thon at Gnok (guides, AFGELEID).
		{ creatureId = 265691, label = "Drakta", storyKeys = { "Open Night", "Game Day" },
			tipLineMatch = { "Drakta", "Open Night", "Game Day" } },
		-- Gnok heeft twee ids (264423, en 264931 "Gnok?" — vrijwel zeker de fase-2
		-- ondode vorm; die koppeling is inferentie, geen bron).
		{ creatureId = 264423, label = "Gnok", creatureIdFallback = { 264931 }, storyKeys = { "Adopt-a-thon" },
			tipLineMatch = { "Gnok", "Adopt-a-thon" } },
	},
	--- The Labyrinth of Kindo'jan (12.1.5). Rob, 13 Oct 2026: "ik had verwacht dat we bij elke kamer met een minibaas
	--- een venster zouden krijgen" -> "bouw keuze 1": the coach's boss panel shows the room boss you are fighting.
	--- NPC ids from Zygor's new guide (ZygorDungeonCommonMID.lua, `kill <name>##<id>`, read 13 Oct). There are no
	--- daily stories here, so the panel picks the boss from your target / boss1 (TryResolveDelveBossFromUnits).
	--- tipLineMatch is the FULL name on purpose: the default adds the last word, and "Souls" (King of Souls) or
	--- "Boss" (Pit Boss) would grab half the room list. Kindo'jan's matcher also takes his intermission lines
	--- (the "  – " loa sub-bullets, Amani Aegis, his three attacks) so a room boss does not show them.
	--- `encounterId`: ENCOUNTER_START's id (DelveCoach MaybeOfferRoomBoss), so the room-boss button works on every
	--- client language — the encounter NAME is localized. 12 of 19 have one; Blizzard DungeonEncounter (MapID 3043,
	--- wago 12.1.5.70391) and DBM-Delves-Midnight r265 agree on all 12 (docs/LABYRINTH_BOSS_SPELLS_2026-10-14.md).
	--- The other 7 have no DungeonEncounter row, so they are found by unit only.
	labyrinth_kindojan = {
		{ creatureId = 264183, encounterId = 3526, label = "Jun'ala", tipLineMatch = { "Jun'ala" } },
		{ creatureId = 274331, encounterId = 3636, label = "Grukk", tipLineMatch = { "Grukk" } },
		{ creatureId = 272655, encounterId = 3632, label = "The Undead Trollbunal", tipLineMatch = { "Trollbunal" } },
		{ creatureId = 264203, encounterId = 3527, label = "Sullied Revenant", tipLineMatch = { "Sullied Revenant" } },
		-- Two ids in Zygor (262930 in Reliquary Ritual, 264495 elsewhere); the name match covers the other one.
		{ creatureId = 264495, encounterId = 3528, label = "Sha'Kuro", creatureIdFallback = { 262930 }, tipLineMatch = { "Sha'Kuro" } },
		{ creatureId = 269822, encounterId = 3648, label = "King of Souls", tipLineMatch = { "King of Souls" } },
		{ creatureId = 275274, encounterId = 3653, label = "Cynthra Buttonsmasher", tipLineMatch = { "Cynthra" } },
		-- 273713 "Drill Driver" is the orc riding it (same spawn id, melee only, dies with it; Rob's combat log 20 Oct 2026).
		{ creatureId = 273069, encounterId = 3622, label = "Drill Sergeant", creatureIdFallback = { 273713 },
			tipLineMatch = { "Drill Sergeant", "Drill Driver" } },
		{ creatureId = 263898, label = "Head Ritualist Malakk", tipLineMatch = { "Malakk" } },
		-- Wowhead has a second Death Steward, 270030, with the same ability list (14 Oct).
		{ creatureId = 271909, label = "Death Steward", creatureIdFallback = { 270030 }, tipLineMatch = { "Death Steward" } },
		{ creatureId = 272017, label = "Daakajin", tipLineMatch = { "Daakajin", "Kaz'kara" } },
		{ creatureId = 269188, label = "Nesh'ikar", tipLineMatch = { "Nesh'ikar" } },
		{ creatureId = 266370, label = "Pit Boss", tipLineMatch = { "Pit Boss" } },
		-- "Riv'iki", not "Rav'iki": Blizzard's own data (scenario "Ritual Ruination", wago 12.1.5.70448, 20 Oct 2026).
		-- The old spelling stays as a match word for pack texts that still carry it.
		{ creatureId = 270594, label = "Bone-Flayer Riv'iki", tipLineMatch = { "Riv'iki", "Rav'iki" } },
		{ creatureId = 271525, label = "The Prisoner", tipLineMatch = { "The Prisoner" } },
		{ creatureId = 266742, encounterId = 3556, label = "Den'zara", tipLineMatch = { "Den'zara" } },
		-- Not in Zygor and not seen yet: their DungeonEncounters (3646, 3642) in Blizzard data, DBM's empty stubs of
		-- 13 Oct, and NPC ids from Wowhead (npc=275050, npc=274554, read 14 Oct; Rob: "wowhead is meestal zeer goed
		-- geinformeerd"). Not yet seen in a client: the name match stays as a backstop, and learnCreatureId records the
		-- id the first one targeted really has (ns.db.delveBossLearnedIds) so a wrong Wowhead id shows up.
		{ creatureId = 275050, encounterId = 3646, label = "Shadowhunter Jo'din", learnCreatureId = true, tipLineMatch = { "Jo'din" } },
		{ creatureId = 274554, encounterId = 3642, label = "Treasure Hunter Taltrois", learnCreatureId = true, tipLineMatch = { "Taltrois" } },
		-- Wowhead also has 266600 "Kindo'Jan <The First Hash'ey>" (14 Oct).
		-- `final = true`: the end boss. DelveCoach puts the Boss section first for him and the Rooms section for the rest,
		-- and his button says "End boss" (Rob's run 19 Oct 2026: "Room boss: Kindo'jan" opened the coach on Overview).
		{ creatureId = 266500, encounterId = 3548, label = "Kindo'jan", final = true, creatureIdFallback = { 266600 }, tipLineMatch = {
			"Kindo'jan", "Amani Aegis", "Crushing Blow", "Hash'ey", "Disgraceful", "  – ",
		} },
	},
}

--- Scenario step title (lowercase) -> boss index when Blizzard hides story names (secret strings).
local DELVE_SCENARIO_STEP_BOSS = {
	grudge_pit = {
		["enter the arena"] = 2, -- Arena Champion -> Gyrospore
	},
}

function ns:GetDelveBossShowcase(entryId)
	if not entryId then
		return nil
	end
	return ns.DELVE_BOSS_SHOWCASE[entryId]
end

local function SplitTipLines(body)
	local lines = {}
	if type(body) ~= "string" or body == "" then
		return lines
	end
	local from = 1
	while from <= #body do
		local sepStart, sepEnd = body:find("|n", from, true)
		if not sepStart then
			lines[#lines + 1] = body:sub(from)
			break
		end
		lines[#lines + 1] = body:sub(from, sepStart - 1)
		from = sepEnd + 1
	end
	return lines
end

local function GetBossTipLineMatchers(boss)
	if not boss then
		return nil
	end
	if type(boss.tipLineMatch) == "table" and #boss.tipLineMatch > 0 then
		-- 26 Oct 2026: the tips now say the story names the player's client shows ("Rituel interrompu", "Прерванный
		-- ритуал"), so the needles get every client name of this boss's stories too. Built once per boss.
		if not boss._mhMatchers then
			local m = {}
			for _, needle in ipairs(boss.tipLineMatch) do
				m[#m + 1] = needle
			end
			for _, story in ipairs(boss.storyKeys or {}) do
				for _, name in ipairs(ns.DelveStoryLocalNames and ns.DelveStoryLocalNames(story) or {}) do
					m[#m + 1] = name
				end
			end
			boss._mhMatchers = m
		end
		return boss._mhMatchers
	end
	if type(boss.label) == "string" and boss.label ~= "" then
		local matchers = { boss.label }
		local short = boss.label:match("([^%s]+)$")
		if short and short ~= boss.label then
			matchers[#matchers + 1] = short
		end
		return matchers
	end
	return nil
end

local function LineMatchesAny(lower, matchers)
	for j = 1, #matchers do
		local needle = matchers[j]
		if type(needle) == "string" and needle ~= "" and lower:find(needle:lower(), 1, true) then
			return true
		end
	end
	return false
end

--- Only the lines that name THIS boss, from every section of the delve's tips (Rob, 20 Oct 2026: "maak er sowieso
--- maar een venster per baas van" — DelveBossCard.lua). The strict twin of FilterDelveTipBodyForBoss below, which
--- keeps neutral lines too; a small card per boss wants only his own.
--- @return string[] lines (may be empty), number sections searched
function ns.GetDelveBossOwnTipLines(entryId, bossIndex)
	local bosses = ns.DELVE_BOSS_SHOWCASE and ns.DELVE_BOSS_SHOWCASE[entryId]
	local boss = type(bosses) == "table" and bosses[tonumber(bossIndex) or 0]
	local matchers = GetBossTipLineMatchers(boss)
	local entry
	for _, e in ipairs(ns.DELVE_TIP_ENTRIES or {}) do
		if e.id == entryId then
			entry = e
			break
		end
	end
	local out, searched = {}, 0
	if not (matchers and entry and type(entry.sections) == "table") then
		return out, searched
	end
	for _, sec in ipairs(entry.sections) do
		local body = sec.bodyKey and ns:L(sec.bodyKey)
		if type(body) == "string" and body ~= sec.bodyKey then
			searched = searched + 1
			for _, line in ipairs(SplitTipLines(body)) do
				if LineMatchesAny(line:lower(), matchers) then
					out[#out + 1] = line
				end
			end
		end
	end
	return out, searched
end

--- Drop the route/trash/boss bullets that belong to ANOTHER boss of this delve.
---
--- ⚠️ Changed 15 Sep 2026 (delve Season 2 audit). This used to keep only the lines that matched the
--- selected boss, which also threw away every line that matched no boss at all: the Sturdy Chest
--- waypoints, the delve-wide trash. The audit gave Gnarldor Isle and The Ring of Glory story lines
--- per boss, and under the old rule their chest waypoints would have vanished the moment a boss was
--- picked. Now a line goes only when it names another boss (or that boss's story) and not this one;
--- a line that names nobody stays for everybody.
function ns.FilterDelveTipBodyForBoss(body, entryId, bossIndex)
	local bosses = ns.DELVE_BOSS_SHOWCASE and ns.DELVE_BOSS_SHOWCASE[entryId]
	if type(body) ~= "string" or type(bosses) ~= "table" or #bosses < 2 then
		return body
	end
	bossIndex = tonumber(bossIndex)
	local boss = bossIndex and bosses[bossIndex]
	if not boss then
		return body
	end
	local matchers = GetBossTipLineMatchers(boss)
	if not matchers then
		return body
	end
	local others = {}
	for i = 1, #bosses do
		if i ~= bossIndex then
			local m = GetBossTipLineMatchers(bosses[i])
			if m then
				others[#others + 1] = m
			end
		end
	end
	local lines = SplitTipLines(body)
	if #lines == 0 then
		return body
	end
	local kept = {}
	for i = 1, #lines do
		local line = lines[i]
		local lower = line:lower()
		local keep = LineMatchesAny(lower, matchers)
		if not keep then
			keep = true
			for j = 1, #others do
				if LineMatchesAny(lower, others[j]) then
					keep = false
					break
				end
			end
		end
		if keep then
			kept[#kept + 1] = line
		end
	end
	if #kept == 0 then
		return body
	end
	return table.concat(kept, "|n")
end

local function IsSecretValue(value)
	return issecretvalue ~= nil and value ~= nil and issecretvalue(value) == true
end

local function CanAccessText(value)
	if value == nil or IsSecretValue(value) then
		return false
	end
	if canaccessvalue and not canaccessvalue(value) then
		return false
	end
	return type(value) == "string"
end

--- 12.x: tooltip/aura IDs from tainted paths may be secret; never tonumber/compare them.
local function CanAccessNumber(value)
	if value == nil or IsSecretValue(value) then
		return false
	end
	if canaccessvalue and not canaccessvalue(value) then
		return false
	end
	return type(value) == "number"
end

local function SafeTonumber(value)
	if not CanAccessNumber(value) then
		return nil
	end
	return tonumber(value)
end

local knownDelvePoiToEntryId

local function GetKnownDelvePoiToEntryId()
	if knownDelvePoiToEntryId then
		return knownDelvePoiToEntryId
	end
	local map = {}
	if type(ns.DELVE_TIP_ENTRIES) == "table" then
		for _, entry in ipairs(ns.DELVE_TIP_ENTRIES) do
			if entry and entry.poiId and entry.id then
				map[entry.poiId] = entry.id
			end
		end
	end
	knownDelvePoiToEntryId = map
	return map
end

local DELVE_STORY_TOOLTIP_TYPE_NAMES = {
	"AreaPOI",
	"Map",
	"MapPin",
	"MinimapMouseover",
}

local function GetUnitCreatureId(unit)
	if not unit or not UnitGUID then
		return nil
	end
	local ok, guid = pcall(UnitGUID, unit)
	if not ok or not CanAccessText(guid) then
		return nil
	end
	local id = select(6, strsplit("-", guid))
	return tonumber(id)
end

local function NormalizeStoryText(s)
	if not CanAccessText(s) then
		return ""
	end
	local ok, out = pcall(function()
		return s:lower():gsub("^%s+", ""):gsub("%s+$", "")
	end)
	return ok and out or ""
end

local function StoryMatches(storyName, keys)
	-- 26 Oct 2026: storyKeys are English; a de/fr/es/pt/it/ru client gives the name in its own language. Blizzard's
	-- measured names (DelveStoryData.lua, DELVE_STORY_NAMES_LOCAL) turn it back into the English one first.
	local en = CanAccessText(storyName) and ns.DelveStoryEnglishName and ns.DelveStoryEnglishName(storyName)
	if en then
		storyName = en
	end
	local story = NormalizeStoryText(storyName)
	if story == "" or type(keys) ~= "table" then
		return false
	end
	local sorted = {}
	for _, key in ipairs(keys) do
		sorted[#sorted + 1] = key
	end
	table.sort(sorted, function(a, b)
		return #a > #b
	end)
	for _, key in ipairs(sorted) do
		local needle = NormalizeStoryText(key)
		if needle ~= "" then
			if story == needle then
				return true
			end
			if #needle >= 10 and (story:find(needle, 1, true) or needle:find(story, 1, true)) then
				return true
			end
		end
	end
	return false
end

local function StripColorCodes(s)
	if not CanAccessText(s) then
		return ""
	end
	local ok, out = pcall(function()
		-- 12.x ships story-variant text as |cnWHITE_FONT_COLOR:Name, not the old
		-- |cffRRGGBB form. Measured 25 aug 2026 in Rob's SavedVariables: every one
		-- of the 11 captured storyDaily rows still carried the prefix. It never
		-- broke matching because StoryMatches falls back to a substring test for
		-- keys of 10+ characters -- a trap that had not gone off yet, not a bug.
		return s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn%u[%u%d_]*:", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("^%s+", ""):gsub("%s+$", "")
	end)
	return ok and out or ""
end

--- Variants MEASURED to end without a final boss — the chest replaces the kill.
--- Keyed on the lowercased story name.
---
--- ⚠️ This is a list of two verified facts, not a catalogue of guesses, and it must
--- stay that way. "We cannot name the boss" and "there is no boss" are different
--- claims, and only the second one belongs here. Everything else gets the neutral
--- line that states the variant and stops.
---   • An Elementary Antidote — Rob ran it 25 aug 2026 and no boss appeared; DB2 has
---     no kill step for it where the other three Collegiate variants do have one.
---   • Not What I Expected — the case this whole branch was originally written for.
ns.DELVE_STORY_NO_BOSS = {
	["an elementary antidote"] = true,
	["academic antitoxin"] = true, -- the DB2 name for the same variant
	["not what i expected"] = true,
}

local GENERIC_STORY_NAMES = {
	delves = true,
	delve = true,
	scenario = true,
	challenges = true,
	campaign = true,
	quests = true,
	collections = true,
	achievements = true,
	profession = true,
	search = true,
	["all objectives"] = true,
	["bonus objectives"] = true,
	["world quests"] = true,
	["traveler's log"] = true,
	endeavors = true,
	["collect your reward!"] = true,
	-- The description of the delve's own map pin, taken for a story ("Today's story: Bountiful Delve"). MEASURED 23 Dec
	-- 2026 in wago AreaPOI 12.1.7.71586: every delve pin says "Delve" or "Bountiful Delve", in these words per client.
	-- ruRU in both capital forms because string.lower leaves Cyrillic alone.
	["bountiful delve"] = true,
	["tiefe"] = true, ["großzügige tiefe"] = true, -- deDE
	["gouffre"] = true, ["gouffre abondant"] = true, -- frFR
	["profundidad"] = true, ["profundidad pródiga"] = true, -- esES
	["abismo"] = true, ["abismo abundante"] = true, -- esMX
	["imersão"] = true, ["imersão abundante"] = true, -- ptBR
	["scorribanda"] = true, ["scorribanda fruttuosa"] = true, -- itIT
	["Вылазка"] = true, ["вылазка"] = true, ["Многообещающая вылазка"] = true, ["многообещающая вылазка"] = true, -- ruRU
}

local lastStoryDebugKey = ""
local lastStoryDebugAt = 0

local function ShouldDebugDelveStoryAny()
	return (ns.db and ns.db.ui and ns.db.ui.debug) and true or false
end

local function ShouldDebugDelveStory(entryId)
	if not ShouldDebugDelveStoryAny() then
		return false
	end
	if ns.IsDelveInstanceInProgress and not ns.IsDelveInstanceInProgress() then
		return false
	end
	return true
end

local function DebugDelveStoryOnce(entryId, message)
	if not ShouldDebugDelveStoryAny() then
		return
	end
	local key = tostring(entryId or "") .. "\31" .. message
	local now = GetTime and GetTime() or 0
	if key == lastStoryDebugKey and (now - lastStoryDebugAt) < 5 then
		return
	end
	lastStoryDebugKey = key
	lastStoryDebugAt = now
	if ns.PrintChat then
		ns:PrintChat(message)
	else
		print(("[MidnightHelper] %s"):format(message))
	end
end

-- Lower-cased, plain-text prefixes; ruRU in both capital forms because string.lower leaves Cyrillic alone.
local DELVER_CALL_LOCAL = {
	"ruf des tiefenforschers", -- deDE
	"appel du gouffre", -- frFR
	"llamada de explorador de profundidades", -- esES
	"se busca surcabismos", -- esMX
	"chamado do imersor", -- ptBR
	"chiamata alla scorribanda", -- itIT
	"Вызов в вылазку", -- ruRU
	"вызов в вылазку",
}

local function IsGenericStoryName(name)
	local n = NormalizeStoryText(StripColorCodes(name))
	if n == "" or #n < 4 then
		return true
	end
	if GENERIC_STORY_NAMES[n] then
		return true
	end
	if n:find("^tier%s*%d") or n:match("^%d+/%d+") then
		return true
	end
	if n:match("^wave:%s*") or n:match("^%d+%s*%%$") then
		return true
	end
	if n:find("^delver's call") then
		return true
	end
	-- The same quest line on other clients (QuestLine 6051 + Wowhead quest titles, measured 11 Oct 2026). Without
	-- these a German "Ruf des Tiefenforschers: ..." quest step could be shown as the delve's story name.
	for _, prefix in ipairs(DELVER_CALL_LOCAL) do
		if n:find(prefix, 1, true) == 1 then
			return true
		end
	end
	if n:find("^speak with ") or n:find(" defeated$") then
		return true
	end
	-- The step after the kill. Rob, 11 Sep 2026: the coach showed "Today's story: (Optional)
	-- Exit Delve with Leave-O-Bot after collecting rewards" once the boss was dead.
	if n:find("^%(optional%)") or n:find("leave-o-bot", 1, true) or n:find("^exit delve") then
		return true
	end
	if n == "unknown" then
		return true
	end
	if type(ns.DELVE_TIP_ENTRIES) == "table" then
		for _, entry in ipairs(ns.DELVE_TIP_ENTRIES) do
			if entry.rosterName and NormalizeStoryText(entry.rosterName) == n then
				return true
			end
			if entry.nameKey and ns.L then
				local localized = ns:L(entry.nameKey)
				if type(localized) == "string" and localized ~= entry.nameKey and NormalizeStoryText(localized) == n then
					return true
				end
			end
		end
	end
	if #n > 96 then
		return true
	end
	return false
end

--- The label in front of the story name in the map tooltip, lower-cased the way string.lower does it. MEASURED 23 Dec 2026
--- in wago UiWidgetStringSource 12.1.7.71586 (119 rows "Story Variant: ..."). nil on an English client.
local STORY_LABELS_LOCAL = ({
	deDE = { "geschichtsvariation" },
	frFR = { "variante d’histoire" },
	esES = { "variante de historia" },
	esMX = { "variante de historia", "variación de historia" },
	ptBR = { "variante da história" },
	itIT = { "variante della storia" },
	ruRU = { "Вариант сюжета", "вариант сюжета" },
})[(GetLocale and GetLocale()) or "enUS"]

--- The story name from a "Story Variant: <name>" tooltip line (colour codes already gone), or nil for any other line.
local function StoryVariantFromLine(clean)
	local key = clean:lower()
	local hit = key:find("story", 1, true) and key:find("variant", 1, true)
	if not hit and STORY_LABELS_LOCAL then
		for _, label in ipairs(STORY_LABELS_LOCAL) do
			if key:find(label, 1, true) == 1 then
				hit = true
				break
			end
		end
	end
	if not hit then
		return nil
	end
	local variant = clean:match(":%s*(.+)$")
	return variant ~= "" and variant or nil
end

--- The filters in IsGenericStoryName know English steps ("Speak with ...", "... defeated", "(Optional) ..."). On another
--- client such a step passed them and could be shown as today's story. There a loose text only counts as a story when it
--- is one of Blizzard's own story names (DelveStoryData.lua); the labelled tooltip line needs no such check.
local function IsUnprovenStory(clean)
	return STORY_LABELS_LOCAL ~= nil and not (ns.DelveStoryEnglishName and ns.DelveStoryEnglishName(clean))
end

local activeDelveStorySnapshot = {}

--- Which story day it is: the hour of the NEXT daily reset, from the client, so it changes at the reset and not at
--- midnight on the PC. DERIVED 23 Dec 2026: every source says stories change "daily", none names the moment.
--- nil = the client gives no usable time (yet): then a story counts as not known, never as yesterday's.
local function GetStoryDayKey()
	if C_DateAndTime and C_DateAndTime.GetSecondsUntilDailyReset and GetServerTime then
		local ok, left = pcall(C_DateAndTime.GetSecondsUntilDailyReset)
		if not ok or (issecretvalue and issecretvalue(left)) or type(left) ~= "number" or left < 0 or left > 90000 then
			return nil
		end
		return ("reset%d"):format(math.floor((GetServerTime() + left + 1800) / 3600))
	end
	return date and date("%Y%m%d") or "0"
end

local function StoreDelveStorySnapshot(entryId, storyName, bossEntry, bossIndex)
	if not entryId or not bossIndex then
		return
	end
	local prev = activeDelveStorySnapshot[entryId]
	local changed = not prev or prev.bossIndex ~= bossIndex
	activeDelveStorySnapshot[entryId] = {
		storyName = storyName,
		bossIndex = bossIndex,
		bossLabel = bossEntry and bossEntry.label or nil,
		day = GetStoryDayKey(),
	}
	if changed and ns.RefreshDelveCoachLiveContent then
		pcall(ns.RefreshDelveCoachLiveContent)
	end
end

local function MatchBossFromHintText(text, bosses)
	if not CanAccessText(text) or type(bosses) ~= "table" then
		return nil, nil, nil
	end
	local lower = NormalizeStoryText(StripColorCodes(text))
	if lower == "" then
		return nil, nil, nil
	end
	local bestBoss, bestIdx, bestScore = nil, nil, 0
	for i, boss in ipairs(bosses) do
		if type(boss.storyHints) == "table" then
			local score = 0
			for _, hint in ipairs(boss.storyHints) do
				local needle = NormalizeStoryText(hint)
				if needle ~= "" and #needle >= 4 and lower:find(needle, 1, true) then
					score = score + #needle
				end
			end
			if score > bestScore then
				bestScore = score
				bestBoss = boss
				bestIdx = i
			end
		end
	end
	if bestScore >= 6 then
		return text, bestBoss, bestIdx
	end
	return nil, nil, nil
end

local function MatchBossFromNumericSignals(bosses, signals)
	if type(bosses) ~= "table" or type(signals) ~= "table" then
		return nil, nil
	end
	local function hasId(list, id)
		id = tonumber(id)
		if not id then
			return false
		end
		if type(list) ~= "table" then
			return false
		end
		for _, v in ipairs(list) do
			if v == id then
				return true
			end
		end
		return false
	end
	for i, boss in ipairs(bosses) do
		if type(boss.storySpellIds) == "table" then
			for _, sid in ipairs(boss.storySpellIds) do
				if hasId(signals.spellIDs, sid) then
					return boss, i
				end
			end
		end
		if type(boss.storyQuestIds) == "table" then
			for _, qid in ipairs(boss.storyQuestIds) do
				if hasId(signals.rewardQuestIDs, qid) then
					return boss, i
				end
			end
		end
		if type(boss.storyCriteriaIds) == "table" then
			for _, cid in ipairs(boss.storyCriteriaIds) do
				if hasId(signals.criteriaIDs, cid) then
					return boss, i
				end
			end
		end
	end
	return nil, nil
end

local function GetTipEntryPoiContext(entryId)
	local entry = ns.GetDelveTipEntryById and ns.GetDelveTipEntryById(entryId)
	if not entry or not entry.poiId then
		return nil, nil
	end
	local mapIds = {}
	local seenMap = {}
	local function addMap(mapId)
		mapId = tonumber(mapId)
		if mapId and mapId > 0 and not seenMap[mapId] then
			seenMap[mapId] = true
			mapIds[#mapIds + 1] = mapId
		end
	end
	if type(ns.MIDNIGHT_DELVES) == "table" then
		for _, row in ipairs(ns.MIDNIGHT_DELVES) do
			if row[1] == entry.poiId then
				addMap(row[2])
			end
		end
	end
	if C_Map and C_Map.GetBestMapForUnit then
		local ok, playerMap = pcall(C_Map.GetBestMapForUnit, "player")
		if ok then
			local mapId = playerMap
			for _ = 1, 8 do
				if not mapId then
					break
				end
				addMap(mapId)
				if not C_Map.GetMapInfo then
					break
				end
				local info = C_Map.GetMapInfo(mapId)
				if not info or not info.parentMapID or info.parentMapID == 0 then
					break
				end
				mapId = info.parentMapID
			end
		end
	end
	return entry.poiId, mapIds
end

local STORY_ZONE_MAPS = { 2393, 2437, 2395, 2424, 2444, 2413, 2405, 2576 }

local function GetPersistedDelveStory(entryId)
	local s = GetDelveCoachSettings()
	if not s or type(s.storyDaily) ~= "table" then
		return nil
	end
	local row = s.storyDaily[entryId]
	local day = GetStoryDayKey()
	if day and type(row) == "table" and CanAccessText(row.text) and row.day == day then
		local clean = StripColorCodes(row.text)
		-- A wrong name saved before the filter knew it ("Bountiful Delve") is skipped here, not wiped.
		if not IsGenericStoryName(clean) then
			return clean
		end
	end
	return nil
end

local function SetPersistedDelveStory(entryId, text)
	if not entryId or not CanAccessText(text) then
		return
	end
	text = StripColorCodes(text)
	if text == "" or IsGenericStoryName(text) then
		return
	end
	local s = GetDelveCoachSettings()
	local day = GetStoryDayKey()
	if not s or not day then
		return
	end
	if type(s.storyDaily) ~= "table" then
		s.storyDaily = {}
	end
	s.storyDaily[entryId] = { text = text, day = day }
end

local function NormalizeDelveTitle(s)
	if not CanAccessText(s) then
		return ""
	end
	return StripColorCodes(s):lower():gsub("^%s+", ""):gsub("%s+$", "")
end

local function ResolveDelveEntryIdFromTitle(title)
	if type(ns.DELVE_TIP_ENTRIES) ~= "table" then
		return nil
	end
	local t = NormalizeDelveTitle(title)
	if t == "" then
		return nil
	end
	for _, entry in ipairs(ns.DELVE_TIP_ENTRIES) do
		if entry and entry.id then
			local roster = NormalizeDelveTitle(entry.rosterName or "")
			if roster ~= "" and roster == t then
				return entry.id
			end
			if ns.GetDelveTipDisplayName then
				local ok, disp = pcall(ns.GetDelveTipDisplayName, ns, entry)
				if ok and NormalizeDelveTitle(disp or "") == t then
					return entry.id
				end
			end
		end
	end
	return nil
end

local function ExtractStoryVariantFromTooltip(tip)
	if not tip or not tip.GetName then
		return nil, nil
	end
	local tipName = tip:GetName()
	if not tipName then
		return nil, nil
	end
	local titleObj = _G[tipName .. "TextLeft1"]
	local title = titleObj and titleObj.GetText and titleObj:GetText()
	if not CanAccessText(title) then
		return nil, nil
	end
	local entryId = ResolveDelveEntryIdFromTitle(title)
	if not entryId then
		return nil, nil
	end
	for i = 2, 12 do
		local lineObj = _G[tipName .. "TextLeft" .. i]
		local text = lineObj and lineObj.GetText and lineObj:GetText()
		if CanAccessText(text) then
			-- We look for "Story Variant: X", in the client's own language.
			local variant = StoryVariantFromLine(StripColorCodes(text))
			if variant then
				return entryId, variant
			end
		end
	end
	return nil, nil
end

local function ExtractStoryVariantFromTooltipLines(lines)
	if type(lines) ~= "table" then
		return nil
	end
	for _, line in ipairs(lines) do
		local left = line and (line.leftText or line.left or line.text)
		if CanAccessText(left) then
			local variant = StoryVariantFromLine(StripColorCodes(left))
			if variant then
				return variant
			end
		end
	end
	return nil
end

local function TryPrimeStoryFromTooltipInfo(entryId, poiId, mapIds)
	if not entryId or not (C_TooltipInfo and C_TooltipInfo.GetAreaPOIInfo) then
		return
	end
	poiId = SafeTonumber(poiId) or tonumber(poiId)
	if not poiId then
		return
	end
	local seenMap = {}
	local function scanMap(mapId)
		mapId = tonumber(mapId)
		if not mapId or seenMap[mapId] then
			return false
		end
		seenMap[mapId] = true
		local ok, data = pcall(C_TooltipInfo.GetAreaPOIInfo, mapId, poiId)
		if ok and data then
			local variant = ExtractStoryVariantFromTooltipLines(data.lines)
			if variant then
				SetPersistedDelveStory(entryId, variant)
				DebugDelveStoryOnce(entryId, ("Delve story primed (tooltip-info map %s): %q"):format(tostring(mapId), variant))
				return true
			end
		end
		return false
	end
	for _, mapId in ipairs(mapIds or {}) do
		if scanMap(mapId) then
			return
		end
	end
	for _, mapId in ipairs(STORY_ZONE_MAPS) do
		if scanMap(mapId) then
			return
		end
	end
end

function ns.HookDelveStoryTooltip()
	if ns._mhDelveStoryTooltipHooked then
		return
	end
	ns._mhDelveStoryTooltipHooked = true

	local function CacheVariant(entryId, variant, source)
		if not entryId or not variant then
			return
		end
		SetPersistedDelveStory(entryId, variant)
		DebugDelveStoryOnce(entryId, ("Delve story learned (%s): %q"):format(tostring(source or "unknown"), tostring(variant)))
		if ns.RefreshDelveStorySnapshot then
			ns.RefreshDelveStorySnapshot(entryId)
		end
		if ns.RefreshDelveCoachLiveContent then
			pcall(ns.RefreshDelveCoachLiveContent)
		end
	end

	local poiToEntryId = GetKnownDelvePoiToEntryId()

	local function CacheVariantForPoiId(poiId, variant, source)
		poiId = SafeTonumber(poiId)
		if not poiId or not variant then
			return false
		end
		local entryId = poiToEntryId[poiId]
		if entryId then
			CacheVariant(entryId, variant, source)
			return true
		end
		return false
	end

	local function IsKnownDelvePoiId(poiId)
		poiId = SafeTonumber(poiId)
		return poiId ~= nil and poiToEntryId[poiId] ~= nil
	end

	local function handler(tip)
		local entryId, variant = ExtractStoryVariantFromTooltip(tip)
		if entryId and variant then
			CacheVariant(entryId, variant, "tooltip-text")
			return
		end
		if not (tip and tip.GetName) then
			return
		end
		local tipName = tip:GetName()
		if not tipName then
			return
		end
		local titleObj = _G[tipName .. "TextLeft1"]
		local title = titleObj and titleObj.GetText and titleObj:GetText()
		local dumpEntryId = entryId or ResolveDelveEntryIdFromTitle(title)
		if dumpEntryId then
			local now = GetTime and GetTime() or 0
			if tip._mhPrimeAt == nil then
				tip._mhPrimeAt = 0
			end
			if (now - tip._mhPrimeAt) > 0.5 then
				tip._mhPrimeAt = now
				local entry = ns.GetDelveTipEntryById and ns.GetDelveTipEntryById(dumpEntryId)
				local poiId = entry and entry.poiId
				if poiId then
					local _, mapIds = GetTipEntryPoiContext(dumpEntryId)
					TryPrimeStoryFromTooltipInfo(dumpEntryId, poiId, mapIds)
					local cached = GetPersistedDelveStory(dumpEntryId)
					if cached and not variant then
						CacheVariant(dumpEntryId, cached, "tooltip-info-hover")
					end
				end
			end
		end
		-- Debug: any visible tooltip whose title matches a delve name.
		if not (ShouldDebugDelveStoryAny() and dumpEntryId) then
			return
		end
		if not dumpEntryId then
			return
		end
		if tip._mhDumpAt == nil then
			tip._mhDumpAt = 0
		end
		local now = GetTime and GetTime() or 0
		if (now - tip._mhDumpAt) > 1.5 then
			tip._mhDumpAt = now
			local lines = {}
			for i = 1, 8 do
				local obj = _G[tipName .. "TextLeft" .. i]
				local t = obj and obj.GetText and obj:GetText()
				if CanAccessText(t) then
					lines[#lines + 1] = StripColorCodes(t)
				end
			end
			if #lines > 0 then
				DebugDelveStoryOnce(dumpEntryId, ("Map tooltip (%s) lines: %s"):format(tostring(tipName), table.concat(lines, " | ")))
			end
		end
	end

	local function hookTip(tip)
		if not tip or not tip.HookScript or tip._mhDelveStoryHooked then
			return
		end
		tip._mhDelveStoryHooked = true
		-- Not all tooltip frames support OnTooltipSetText; OnShow is safe.
		pcall(function()
			tip:HookScript("OnShow", function(self)
				handler(self)
			end)
		end)
	end

	-- World map POIs often use WorldMapTooltip instead of GameTooltip.
	hookTip(GameTooltip)
	hookTip(_G.WorldMapTooltip)

	-- WorldMapTooltip sometimes updates in-place without re-showing; poll while visible.
	do
		local wmt = _G.WorldMapTooltip
		if wmt and wmt.HookScript and not wmt._mhDelveStoryUpdateHooked then
			wmt._mhDelveStoryUpdateHooked = true
			local lastAt = 0
			wmt:HookScript("OnUpdate", function(self, elapsed)
				if not self.IsShown or not self:IsShown() then
					return
				end
				local now = (GetTime and GetTime()) or 0
				if (now - lastAt) < 0.2 then
					return
				end
				lastAt = now
				handler(self)
			end)
		end
	end

	-- Preferred: modern tooltip data pipeline (works even when FontString lines are not populated).
	pcall(function()
		if not (TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType) then
			return
		end
		if ns._mhDelveStoryTooltipDataHooked then
			return
		end
		ns._mhDelveStoryTooltipDataHooked = true

		local function postCall(_, tooltipData)
			if not tooltipData or type(tooltipData) ~= "table" then
				return
			end
			-- 6 Dec 2026: tooltip-data fields can be secret (in combat); only a readable number is used.
			local poiId
			for _, k in ipairs({ "areaPoiID", "areaPOIID", "poiID", "poiId", "id" }) do
				local v = tooltipData[k]
				if type(v) == "number" and not (issecretvalue and issecretvalue(v)) then
					poiId = v
					break
				end
			end
			if not poiId or not IsKnownDelvePoiId(poiId) then
				return
			end
			local lines = tooltipData.lines
			if type(lines) ~= "table" then
				return
			end
			-- (debug) Avoid spamming on unrelated tooltips; only delve POIs reach here.
			if ShouldDebugDelveStoryAny() then
				local sample = {}
				for i = 1, math.min(4, #lines) do
					local line = lines[i]
					local left = line and (line.leftText or line.left or line.text)
					if CanAccessText(left) then
						sample[#sample + 1] = StripColorCodes(left)
					end
				end
				if #sample > 0 then
					DebugDelveStoryOnce("tooltip", ("TooltipData (delve poiId=%s): %s"):format(tostring(poiId), table.concat(sample, " | ")))
				end
			end
			for _, line in ipairs(lines) do
				local left = line and (line.leftText or line.left or line.text)
				if CanAccessText(left) then
					local variant = StoryVariantFromLine(StripColorCodes(left))
					if variant then
						CacheVariantForPoiId(poiId, variant, "tooltip-data")
						return
					end
				end
			end
		end

		-- Only map/POI tooltip types — hooking UnitAura (nameplates) caused secret-id compare errors.
		local hookedAny = false
		for _, typeName in ipairs(DELVE_STORY_TOOLTIP_TYPE_NAMES) do
			local dataType = Enum.TooltipDataType[typeName]
			if dataType ~= nil then
				local ok = pcall(TooltipDataProcessor.AddTooltipPostCall, dataType, postCall)
				hookedAny = hookedAny or ok
			end
		end
		if not hookedAny and Enum.TooltipDataType.AreaPOI ~= nil then
			pcall(TooltipDataProcessor.AddTooltipPostCall, Enum.TooltipDataType.AreaPOI, postCall)
		end
	end)

	-- Some clients create tooltips later; try again shortly.
	if C_Timer and C_Timer.After then
		C_Timer.After(1.0, function()
			hookTip(GameTooltip)
			hookTip(_G.WorldMapTooltip)
		end)
	end
end

function ns.CacheDelveStoryFromAreaPoi(poiId, pInfo)
	if not poiId or not pInfo or type(ns.DELVE_TIP_ENTRIES) ~= "table" then
		return
	end
	poiId = SafeTonumber(poiId)
	if not poiId then
		return
	end
	local entryId = GetKnownDelvePoiToEntryId()[poiId]
	if not entryId then
		return
	end
	for _, field in ipairs({ pInfo.description, pInfo.name }) do
		if CanAccessText(field) then
			local clean = StripColorCodes(field)
			if clean ~= "" and not IsGenericStoryName(clean) and not IsUnprovenStory(clean) then
				SetPersistedDelveStory(entryId, clean)
				return
			end
		end
	end
end

function ns.PrimeDelveStoryPoiCache(entryId)
	if not entryId or not C_AreaPoiInfo or not C_AreaPoiInfo.GetAreaPOIInfo then
		return
	end
	local entry = ns.GetDelveTipEntryById and ns.GetDelveTipEntryById(entryId)
	local poiId = entry and entry.poiId
	if not poiId then
		return
	end
	local _, mapIds = GetTipEntryPoiContext(entryId)
	local seenMap = {}
	local function scanMap(mapId)
		mapId = tonumber(mapId)
		if not mapId or seenMap[mapId] then
			return
		end
		seenMap[mapId] = true
		pcall(function()
			local ok, info = pcall(C_AreaPoiInfo.GetAreaPOIInfo, mapId, poiId)
			if ok and info then
				ns.CacheDelveStoryFromAreaPoi(poiId, info)
			end
		end)
	end
	for _, mapId in ipairs(mapIds or {}) do
		scanMap(mapId)
	end
	for _, mapId in ipairs(STORY_ZONE_MAPS) do
		scanMap(mapId)
	end
	TryPrimeStoryFromTooltipInfo(entryId, poiId, mapIds)
end

function ns.PrimeAllDelveStoryPoiCaches()
	if type(ns.DELVE_TIP_ENTRIES) ~= "table" then
		return
	end
	for _, entry in ipairs(ns.DELVE_TIP_ENTRIES) do
		local bosses = ns.DELVE_BOSS_SHOWCASE and ns.DELVE_BOSS_SHOWCASE[entry.id]
		if entry.id and type(bosses) == "table" and #bosses > 1 then
			ns.PrimeDelveStoryPoiCache(entry.id)
		end
	end
end

function ns.ClearDelveStoryPoiCache()
	wipe(activeDelveStorySnapshot)
end

--- World-map delve POI description shows today's story (patch 11.2+); safe outside secret strings.
local function CollectMapPoiStoryCandidates(entryId)
	local poiId, mapIds = GetTipEntryPoiContext(entryId)
	if not poiId or not C_AreaPoiInfo or not C_AreaPoiInfo.GetAreaPOIInfo then
		local persistedOnly = GetPersistedDelveStory(entryId)
		return persistedOnly and { persistedOnly } or {}
	end
	local out = {}
	local seen = {}
	local function push(text)
		if not CanAccessText(text) then
			return
		end
		local clean = StripColorCodes(text)
		if clean == "" or IsGenericStoryName(clean) then
			return
		end
		local key = NormalizeStoryText(clean)
		if seen[key] then
			return
		end
		seen[key] = true
		out[#out + 1] = clean
	end
	local function absorb(info)
		if not info then
			return
		end
		for _, field in ipairs({ info.description, info.name }) do
			push(field)
		end
	end
	local scanMaps = {}
	local scanSeen = {}
	local function addScanMap(mapId)
		mapId = tonumber(mapId)
		if mapId and not scanSeen[mapId] then
			scanSeen[mapId] = true
			scanMaps[#scanMaps + 1] = mapId
		end
	end
	for _, mapId in ipairs(mapIds or {}) do
		addScanMap(mapId)
	end
	for _, mapId in ipairs(STORY_ZONE_MAPS) do
		addScanMap(mapId)
	end
	for _, mapId in ipairs(scanMaps) do
		pcall(function()
			local ok, info = pcall(C_AreaPoiInfo.GetAreaPOIInfo, mapId, poiId)
			if ok then
				absorb(info)
			end
		end)
		if C_AreaPoiInfo.GetDelvesForMap then
			pcall(function()
				local okList, pois = pcall(C_AreaPoiInfo.GetDelvesForMap, mapId)
				if okList and type(pois) == "table" then
					for _, id in ipairs(pois) do
						if SafeTonumber(id) == poiId then
							local okInfo, info = pcall(C_AreaPoiInfo.GetAreaPOIInfo, mapId, poiId)
							if okInfo then
								absorb(info)
							end
						end
					end
				end
			end)
		end
	end
	push(GetPersistedDelveStory(entryId))
	if out[1] and not IsUnprovenStory(out[1]) then
		SetPersistedDelveStory(entryId, out[1])
	end
	return out
end

--- Story title from the delve entrance panel (e.g. "Lightbloom Invasion") while a run is active.
local function CollectActiveDelveTierStoryCandidates()
	local out = {}
	if not (ns.IsDelveInstanceInProgress and ns.IsDelveInstanceInProgress()) then
		return out
	end
	pcall(function()
		if not (C_DelvesUI and C_DelvesUI.GetActiveDelveTier) then
			return
		end
		local ok, tierInfo = pcall(C_DelvesUI.GetActiveDelveTier)
		if not ok or type(tierInfo) ~= "table" then
			return
		end
		local function push(raw)
			if not CanAccessText(raw) then
				return
			end
			local clean = StripColorCodes(raw)
			if clean ~= "" and not IsGenericStoryName(clean) then
				out[#out + 1] = clean
			end
		end
		push(tierInfo.tierDescription)
		push(tierInfo.lockedReason)
		for _, v in pairs(tierInfo) do
			if type(v) == "string" then
				push(v)
			end
		end
	end)
	return out
end

local function CollectScenarioNumericSignals()
	local signals = {
		rewardQuestIDs = {},
		criteriaIDs = {},
		spellIDs = {},
		widgetSetIDs = {},
	}
	local function addUnique(list, n)
		n = tonumber(n)
		if not n or n <= 0 or IsSecretValue(n) then
			return
		end
		for _, v in ipairs(list) do
			if v == n then
				return
			end
		end
		list[#list + 1] = n
	end
	pcall(function()
		if C_ScenarioInfo and C_ScenarioInfo.GetScenarioStepInfo then
			local step = C_ScenarioInfo.GetScenarioStepInfo()
			if step then
				addUnique(signals.rewardQuestIDs, step.rewardQuestID)
				addUnique(signals.widgetSetIDs, step.widgetSetID)
				if type(step.spells) == "table" then
					for _, sp in ipairs(step.spells) do
						addUnique(signals.spellIDs, sp and sp.spellID)
					end
				end
			end
		end
	end)
	for i = 1, 16 do
		pcall(function()
			if C_ScenarioInfo and C_ScenarioInfo.GetCriteriaInfo then
				local info = C_ScenarioInfo.GetCriteriaInfo(i)
				if info then
					addUnique(signals.criteriaIDs, info.criteriaID)
				end
			end
		end)
	end
	return signals
end

local function CollectScenarioSpellNameCandidates()
	local out = {}
	local seen = {}
	pcall(function()
		if not (C_ScenarioInfo and C_ScenarioInfo.GetScenarioStepInfo and C_Spell and C_Spell.GetSpellName) then
			return
		end
		local step = C_ScenarioInfo.GetScenarioStepInfo()
		if not step or type(step.spells) ~= "table" then
			return
		end
		for _, sp in ipairs(step.spells) do
			local spellId = sp and sp.spellID
			if spellId and not IsSecretValue(spellId) then
				local ok, spellName = pcall(C_Spell.GetSpellName, spellId)
				if ok and CanAccessText(spellName) then
					local clean = StripColorCodes(spellName)
					if clean ~= "" then
						local key = NormalizeStoryText(clean)
						if not seen[key] then
							seen[key] = true
							out[#out + 1] = clean
						end
					end
				end
			end
		end
	end)
	return out
end

local function MatchBossFromScenarioStep(entryId, bosses, lists)
	local stepMap = DELVE_SCENARIO_STEP_BOSS[entryId]
	if not stepMap or type(bosses) ~= "table" then
		return nil, nil, nil
	end
	for _, list in ipairs(lists) do
		if type(list) == "table" then
			for _, text in ipairs(list) do
				if CanAccessText(text) then
					local n = NormalizeStoryText(StripColorCodes(text))
					local idx = stepMap[n]
					if idx and bosses[idx] then
						return text, bosses[idx], idx
					end
				end
			end
		end
	end
	return nil, nil, nil
end

local function TryMatchStoryBoss(entryId, bosses, lists, signals)
	if type(bosses) ~= "table" then
		return nil, nil, nil
	end
	local sn, be, idx = MatchBossFromScenarioStep(entryId, bosses, lists)
	if idx then
		return sn, be, idx
	end
	for _, list in ipairs(lists) do
		if type(list) == "table" then
			for _, text in ipairs(list) do
				for i, boss in ipairs(bosses) do
					if StoryMatches(text, boss.storyKeys) then
						return text, boss, i
					end
				end
			end
		end
	end
	for _, list in ipairs(lists) do
		if type(list) == "table" then
			for _, text in ipairs(list) do
				local storyName, bossEntry, idx = MatchBossFromHintText(text, bosses)
				if idx then
					return storyName, bossEntry, idx
				end
			end
		end
	end
	local bossEntry, idx = MatchBossFromNumericSignals(bosses, signals)
	if idx then
		return bossEntry.storyKeys and bossEntry.storyKeys[1] or nil, bossEntry, idx
	end
	return nil, nil, nil
end

local function CollectScenarioStoryCandidates()
	local primary = {}
	local secondary = {}
	local seen = {}
	local function add(list, s)
		if not CanAccessText(s) then
			return
		end
		s = StripColorCodes(s)
		if s == "" or IsGenericStoryName(s) then
			return
		end
		local key = NormalizeStoryText(s)
		if seen[key] then
			return
		end
		seen[key] = true
		list[#list + 1] = s
	end

	pcall(function()
		if C_ScenarioInfo and C_ScenarioInfo.GetScenarioStepInfo then
			local step = C_ScenarioInfo.GetScenarioStepInfo()
			if step then
				add(primary, step.title)
				add(primary, step.description)
			end
		end
	end)

	pcall(function()
		if C_Scenario and C_Scenario.GetStepInfo then
			local title, description = C_Scenario.GetStepInfo()
			add(primary, title)
			add(primary, description)
		end
	end)

	pcall(function()
		if C_ScenarioInfo and C_ScenarioInfo.GetScenarioInfo then
			local info = C_ScenarioInfo.GetScenarioInfo()
			if info then
				add(secondary, info.area)
			end
		end
	end)

	local function WalkTrackerFrame(frame, depth)
		if depth > 12 or not frame or frame:IsForbidden() then
			return
		end
		local nRegs = frame.GetNumRegions and frame:GetNumRegions() or 0
		for i = 1, nRegs do
			local r = select(i, frame:GetRegions())
			if r and r.GetObjectType and r:GetObjectType() == "FontString" and r.IsShown and r:IsShown() then
				add(secondary, r:GetText())
			end
		end
		local nChildren = frame.GetNumChildren and frame:GetNumChildren() or 0
		for i = 1, nChildren do
			WalkTrackerFrame(select(i, frame:GetChildren()), depth + 1)
		end
	end

	if ns.IsDelveInstanceInProgress and ns.IsDelveInstanceInProgress() then
		local root = _G.ScenarioObjectiveTracker
		if root then
			pcall(WalkTrackerFrame, root, 0)
		end
	end

	for i = 1, 16 do
		pcall(function()
			if C_ScenarioInfo and C_ScenarioInfo.GetCriteriaInfo then
				local info = C_ScenarioInfo.GetCriteriaInfo(i)
				if info then
					add(primary, info.description)
					add(primary, info.quantityString)
					add(secondary, info.failedDescription)
				end
			end
		end)
	end

	return primary, secondary
end

function ns.RefreshDelveStorySnapshot(entryId)
	if not entryId then
		return
	end
	local bosses = ns.DELVE_BOSS_SHOWCASE and ns.DELVE_BOSS_SHOWCASE[entryId]
	if type(bosses) ~= "table" or #bosses < 2 then
		return
	end
	local tier = CollectActiveDelveTierStoryCandidates()
	local poi = CollectMapPoiStoryCandidates(entryId)
	local pri, sec = CollectScenarioStoryCandidates()
	local spellNames = CollectScenarioSpellNameCandidates()
	local signals = CollectScenarioNumericSignals()
	local cached = GetPersistedDelveStory(entryId)
	local cachedList = cached and { cached } or {}
	local storyName, bossEntry, idx = TryMatchStoryBoss(
		entryId,
		bosses,
		{ tier, poi, pri, sec, spellNames, cachedList },
		signals
	)
	if idx then
		StoreDelveStorySnapshot(entryId, storyName, bossEntry, idx)
	end
end

--- Active delve story title from the scenario API (daily variant name).
function ns.GetActiveDelveStoryName()
	local entry = ns.GetActiveDelveTipEntryForPlayer and ns.GetActiveDelveTipEntryForPlayer()
	local poi = entry and entry.id and CollectMapPoiStoryCandidates(entry.id) or {}
	local pri, sec = CollectScenarioStoryCandidates()
	if STORY_LABELS_LOCAL then
		for _, list in ipairs({ poi, pri, sec }) do
			for _, text in ipairs(list) do
				if not IsUnprovenStory(text) then
					return text
				end
			end
		end
		-- A story too new for our list: only the labelled tooltip line may name it.
		return entry and entry.id and GetPersistedDelveStory(entry.id) or nil
	end
	return poi[1] or pri[1] or sec[1]
end

--- Returns storyName, bossEntry, bossIndex (or nil boss when this variant has no final boss).
function ns.ResolveDelveStoryBoss(entryId)
	if not entryId then
		return nil, nil, nil
	end
	local bosses = ns.DELVE_BOSS_SHOWCASE[entryId]
	local tier = CollectActiveDelveTierStoryCandidates()
	local poi = CollectMapPoiStoryCandidates(entryId)
	local pri, sec = CollectScenarioStoryCandidates()
	local spellNames = CollectScenarioSpellNameCandidates()
	local signals = CollectScenarioNumericSignals()
	local cached = GetPersistedDelveStory(entryId)
	local cachedList = cached and { cached } or {}

	if ShouldDebugDelveStory(entryId) then
		local bits = {}
		for _, t in ipairs(tier) do
			bits[#bits + 1] = "[tier] " .. t
		end
		for _, t in ipairs(poi) do
			bits[#bits + 1] = "[poi] " .. t
		end
		for _, t in ipairs(pri) do
			bits[#bits + 1] = "[step] " .. t
		end
		for _, t in ipairs(sec) do
			bits[#bits + 1] = "[track] " .. t
		end
		if #signals.spellIDs > 0 then
			bits[#bits + 1] = "[spellIDs] " .. table.concat(signals.spellIDs, ",")
		end
		if #signals.rewardQuestIDs > 0 then
			bits[#bits + 1] = "[questIDs] " .. table.concat(signals.rewardQuestIDs, ",")
		end
		if #signals.criteriaIDs > 0 then
			bits[#bits + 1] = "[criteriaIDs] " .. table.concat(signals.criteriaIDs, ",")
		end
		if cached then
			bits[#bits + 1] = "[cached] " .. cached
		end
		if #bits > 0 then
			DebugDelveStoryOnce(entryId, ("Delve story signals (%s): %s"):format(entryId, table.concat(bits, " | ")))
		end
	end

	local storyName, bossEntry, idx = TryMatchStoryBoss(
		entryId,
		bosses,
		{ tier, poi, pri, sec, spellNames, cachedList },
		signals
	)
	if idx then
		StoreDelveStorySnapshot(entryId, storyName, bossEntry, idx)
	end
	if ShouldDebugDelveStory(entryId) then
		if idx then
			DebugDelveStoryOnce(entryId, ("Delve boss resolved: story=%q boss=%s (%d/%d)"):format(tostring(storyName), tostring(bossEntry and bossEntry.label), idx, type(bosses) == "table" and #bosses or 0))
		else
			DebugDelveStoryOnce(entryId, ("Delve boss unresolved (fallback to saved index). story=%q"):format(tostring(storyName)))
		end
	end
	if idx or bossEntry then
		return storyName, bossEntry, idx
	end

	local snap = activeDelveStorySnapshot[entryId]
	-- Yesterday's story is dropped at the reset, except during a run: that run keeps the story it started with.
	if snap and snap.day ~= GetStoryDayKey() and not (ns.IsDelveInstanceInProgress and ns.IsDelveInstanceInProgress()) then
		snap = nil
	end
	if snap and snap.bossIndex and type(bosses) == "table" and bosses[snap.bossIndex] then
		return snap.storyName, bosses[snap.bossIndex], snap.bossIndex
	end

	--- ⚠️ NAME THE VARIANT EVEN WITH NO BOSS TO PIN IT TO.
	---
	--- This used to fire only for sunkiller_sanctum and only for one hardcoded story
	--- name. Generalised 25 aug 2026, because the measurement made the old shape
	--- indefensible: Rob hovered every delve on the map in one pass, and of the 12
	--- variants the client handed us we could name a boss for 3. The other 9 rendered
	--- nothing at all -- while their names were sitting in our own SavedVariables,
	--- captured seconds earlier.
	---
	--- Our hand-written table will always trail the game; the client never does. So a
	--- known name with an unknown boss is the NORMAL case, not a special one, and
	--- "today: Bombing Run" beats silence even when we have nothing to add about it.
	--- It also covers variants that genuinely have no final boss, such as Collegiate
	--- Calamity's An Elementary Antidote, where the chest replaces the kill.
	---
	--- cachedList goes first on purpose: it is the POI tooltip, day-stamped and read
	--- straight off the map, where the scenario lists can still be mid-update.
	for _, list in ipairs({ cachedList, tier, poi, pri, sec, spellNames }) do
		for _, text in ipairs(list) do
			if CanAccessText(text) then
				local clean = StripColorCodes(text)
				if clean ~= "" and not IsGenericStoryName(clean) and (list == cachedList or not IsUnprovenStory(clean)) then
					return clean, nil, nil
				end
			end
		end
	end
	return nil, nil, nil
end

--- Boss fight fallback: match boss1/target creature ID or name to showcase entries.
function ns.TryResolveDelveBossFromUnits(entryId)
	local bosses = ns.DELVE_BOSS_SHOWCASE[entryId]
	if type(bosses) ~= "table" then
		return nil, nil, nil
	end
	local learned = ns.db and ns.db.delveBossLearnedIds
	if learned then
		for _, boss in ipairs(bosses) do
			if boss.learnCreatureId and learned[boss.label] then
				boss.creatureId = learned[boss.label]
			end
		end
	end
	local function checkUnit(unit)
		if not UnitExists or not UnitExists(unit) then
			return nil, nil
		end
		local creatureId = GetUnitCreatureId(unit)
		if creatureId then
			for i, boss in ipairs(bosses) do
				if boss.creatureId == creatureId then
					return boss, i
				end
			end
		end
		local ok, name = pcall(UnitName, unit)
		if not ok or not CanAccessText(name) then
			return nil, nil
		end
		local okMatch, boss, idx = pcall(function()
			local lower = name:lower()
			for i, entry in ipairs(bosses) do
				local label = entry.label
				if type(label) == "string" and label ~= "" then
					local ll = label:lower()
					if lower == ll or lower:find(ll, 1, true) or ll:find(lower, 1, true) then
						return entry, i
					end
				end
			end
			return nil, nil
		end)
		if okMatch then
			-- A boss whose id is unconfirmed, matched by name, keeps the id it turns out to have: for the model now
			-- and for us later (ns.db.delveBossLearnedIds, read from SavedVariables).
			if boss and boss.learnCreatureId and creatureId and boss.creatureId ~= creatureId then
				boss.creatureId = creatureId
				if ns.db then
					ns.db.delveBossLearnedIds = ns.db.delveBossLearnedIds or {}
					ns.db.delveBossLearnedIds[boss.label] = creatureId
				end
			end
			return boss, idx
		end
		return nil, nil
	end
	local boss, idx = checkUnit("boss1")
	if idx then
		return boss, idx
	end
	boss, idx = checkUnit("target")
	if idx then
		return boss, idx
	end
	return nil, nil, nil
end

function ns.ResolveDelveBossShowcaseIndex(entryId, preferAuto)
	local bosses = ns.DELVE_BOSS_SHOWCASE[entryId]
	if type(bosses) ~= "table" or #bosses == 0 then
		return nil, false
	end
	if #bosses == 1 then
		return 1, true
	end
	if preferAuto ~= false then
		local storyName, bossEntry, idx = ns.ResolveDelveStoryBoss(entryId)
		if idx then
			return idx, true
		end
		if entryId == "sunkiller_sanctum" and storyName and not bossEntry then
			return nil, true
		end
		local unitBoss, unitIdx = ns.TryResolveDelveBossFromUnits(entryId)
		if unitIdx then
			return unitIdx, true
		end
	end
	return ns.GetDelveBossShowcaseIndex(entryId), false
end

function ns:GetDelveBossShowcaseIndex(entryId)
	local s = ns.db and ns.db.ui and ns.db.ui.delveCoach
	if type(s) ~= "table" then
		return 1
	end
	if type(s.bossIndex) ~= "table" then
		s.bossIndex = {}
	end
	local idx = tonumber(s.bossIndex[entryId]) or 1
	return math.max(1, idx)
end

function ns:GetDelveBossFrame(creatureId, bossEntry)
	local frame = {}
	for k, v in pairs(DEFAULT_BOSS_FRAME) do
		frame[k] = v
	end
	local byCreature = creatureId and CREATURE_FRAMES[creatureId]
	if byCreature then
		for k, v in pairs(byCreature) do
			frame[k] = v
		end
	end
	if bossEntry then
		for k, v in pairs(bossEntry) do
			if k == "cam" or k == "x" or k == "y" or k == "z" or k == "facing" or k == "portraitZoom" then
				frame[k] = v
			end
		end
	end
	local userCam = self:GetDelveBossCamOverride(creatureId)
	if userCam then
		frame.cam = userCam
	end
	return frame
end

function ns:SetDelveBossShowcaseIndex(entryId, index)
	local bosses = self:GetDelveBossShowcase(entryId)
	if not bosses or #bosses == 0 then
		return
	end
	index = math.max(1, math.min(#bosses, tonumber(index) or 1))
	local s = ns.db and ns.db.ui and ns.db.ui.delveCoach
	if type(s) == "table" then
		if type(s.bossIndex) ~= "table" then
			s.bossIndex = {}
		end
		s.bossIndex[entryId] = index
	end
end

local function CancelBossModelRetries(model)
	if not model then
		return
	end
	model._mhRetryGeneration = (model._mhRetryGeneration or 0) + 1
end

local function ModelLooksLoaded(model)
	if not model then
		return false
	end
	if model.GetModelFileID then
		local ok, fileId = pcall(model.GetModelFileID, model)
		if ok and fileId and fileId > 0 then
			return true
		end
	end
	if model.GetCreatureID then
		local ok, id = pcall(model.GetCreatureID, model)
		if ok and id and id > 0 then
			return true
		end
	end
	return false
end

local function ModelApplyLooksValid(model)
	return ModelLooksLoaded(model) or not (model and model.GetModelFileID)
end

local function CollectCreatureIdsToTry(creatureId, bossEntry)
	local ids = {}
	local seen = {}
	local function add(id)
		id = tonumber(id)
		if id and id > 0 and not seen[id] then
			seen[id] = true
			ids[#ids + 1] = id
		end
	end
	add(creatureId)
	if bossEntry and type(bossEntry.creatureIdFallback) == "table" then
		for _, alt in ipairs(bossEntry.creatureIdFallback) do
			add(alt)
		end
	end
	return ids
end

local function TryApplyCreatureToModel(model, creatureId, displayId)
	if not model then
		return false
	end
	creatureId = tonumber(creatureId)
	displayId = tonumber(displayId)

	local function afterLoad()
		if model.Show then
			model:Show()
		end
		if model.SetCamera then
			pcall(model.SetCamera, model, 0)
		end
		if model.RefreshCamera then
			pcall(model.RefreshCamera, model)
		end
	end

	local function tryOk(fn)
		if not fn() then
			return false
		end
		return ModelApplyLooksValid(model)
	end

	-- SetCreatureData first (matches last CF release; works in live delves).
	if creatureId and model.SetCreatureData then
		if tryOk(function()
			return pcall(model.SetCreatureData, model, creatureId)
		end) then
			afterLoad()
			return true
		end
	end
	if creatureId and model.SetCreature then
		if displayId and displayId > 0 then
			if tryOk(function()
				return pcall(model.SetCreature, model, creatureId, displayId)
			end) then
				afterLoad()
				return true
			end
		end
		if tryOk(function()
			return pcall(model.SetCreature, model, creatureId, 0)
		end) then
			afterLoad()
			return true
		end
		if tryOk(function()
			return pcall(model.SetCreature, model, creatureId)
		end) then
			afterLoad()
			return true
		end
	end
	if displayId and displayId > 0 and model.SetDisplayInfo then
		if tryOk(function()
			return pcall(model.SetDisplayInfo, model, displayId)
		end) then
			afterLoad()
			return true
		end
	end
	return false
end

local function UnitMatchesBossCreature(creatureId, bossEntry)
	if not creatureId or not bossEntry then
		return false
	end
	if creatureId == bossEntry.creatureId then
		return true
	end
	if type(bossEntry.creatureIdFallback) == "table" then
		for _, alt in ipairs(bossEntry.creatureIdFallback) do
			if creatureId == alt then
				return true
			end
		end
	end
	return false
end

local function TryApplyUnitBossModel(model, bossEntry)
	if not model or not model.SetUnit or not bossEntry then
		return false
	end
	for _, unit in ipairs({ "boss1", "target", "focus" }) do
		if UnitExists and UnitExists(unit) then
			local creatureId = GetUnitCreatureId(unit)
			if UnitMatchesBossCreature(creatureId, bossEntry) then
				local ok = pcall(model.SetUnit, model, unit)
				if ok and ModelApplyLooksValid(model) then
					return true, creatureId
				end
			end
		end
	end
	return false, nil
end

local function FinishDelveBossCreatureModel(model, creatureId, frame, bossEntry)
	if not model or model._mhPendingCreatureId ~= creatureId then
		return false
	end

	local displayId = bossEntry and bossEntry.displayId
	local ok, loadedId = false, nil
	for _, tryId in ipairs(CollectCreatureIdsToTry(creatureId, bossEntry)) do
		if TryApplyCreatureToModel(model, tryId, displayId) then
			ok = true
			loadedId = tryId
			break
		end
	end
	if not ok and bossEntry then
		ok, loadedId = TryApplyUnitBossModel(model, bossEntry)
	end

	if not ok or model._mhPendingCreatureId ~= creatureId then
		if model._mhLoadingFs and model._mhLoadingFs.Show then
			model._mhLoadingFs:SetText(ns:L("DELVE_COACH_BOSS_LOADING"))
			model._mhLoadingFs:Show()
		end
		return false
	end

	local resolvedId = loadedId or creatureId
	model._mhLoadedCreatureId = resolvedId
	model:Show()
	if model._mhLoadingFs and model._mhLoadingFs.Hide then
		model._mhLoadingFs:Hide()
	end
	frame = ns:GetDelveBossFrame(resolvedId, model._mhBossEntry)
	ns:ApplyDelveBossFrameSettings(model, frame)

	local function refit()
		if not model or model._mhLoadedCreatureId ~= resolvedId then
			return
		end
		local fresh = ns:GetDelveBossFrame(resolvedId, model._mhBossEntry)
		ns:ApplyDelveBossFrameSettings(model, fresh)
	end
	if C_Timer and C_Timer.After then
		C_Timer.After(0.05, refit)
		C_Timer.After(0.12, refit)
		C_Timer.After(0.25, refit)
		C_Timer.After(0.45, refit)
	end
	return true
end

local function ScheduleBossModelRetries(model, creatureId, bossEntry)
	if not model or not creatureId or not C_Timer or not C_Timer.After then
		return
	end
	local frame = ns:GetDelveBossFrame(creatureId, bossEntry)
	CancelBossModelRetries(model)
	local generation = model._mhRetryGeneration or 0
	for _, delay in ipairs(MODEL_RETRY_DELAYS) do
		C_Timer.After(delay, function()
			if not model or model._mhRetryGeneration ~= generation then
				return
			end
			if model._mhLoadedCreatureId == creatureId then
				return
			end
			if model._mhPendingCreatureId ~= creatureId then
				model._mhPendingCreatureId = creatureId
			end
			FinishDelveBossCreatureModel(model, creatureId, frame, bossEntry)
		end)
	end
end

function ns:ClearDelveBossCreatureModel(model)
	if not model then
		return
	end
	CancelBossModelRetries(model)
	model._mhPendingCreatureId = nil
	model._mhLoadedCreatureId = nil
	if model.ClearModel then
		pcall(model.ClearModel, model)
	end
	if model.SetCamDistanceScale then
		pcall(model.SetCamDistanceScale, model, 1)
	end
	if model.SetAnimation then
		pcall(model.SetAnimation, model, 0, 0)
	end
	model:Hide()
end

function ns:ApplyDelveBossFrameSettings(model, frame)
	if not model or not frame then
		return
	end
	local x = tonumber(frame.x) or 0
	local y = tonumber(frame.y) or 0
	local z = tonumber(frame.z) or 0
	local facing = tonumber(frame.facing) or 0.32
	local cam = tonumber(frame.cam) or DEFAULT_BOSS_FRAME.cam
	local portraitZoom = tonumber(frame.portraitZoom)
	if portraitZoom == nil then
		portraitZoom = DEFAULT_BOSS_FRAME.portraitZoom or 0
	end

	if model.SetPosition then
		model:SetPosition(x, y, z)
	end
	if model.SetFacing then
		model:SetFacing(facing)
	end
	if model.SetAnimation then
		-- variation -1 loops idle on PlayerModel (static pose at 0,0 looks "frozen").
		pcall(model.SetAnimation, model, 0, -1)
	end
	if model.SetDoBlend then
		model:SetDoBlend(true)
	end
	if model.SetPaused then
		pcall(model.SetPaused, model, false)
	end
	if model.SetPortraitZoom then
		pcall(model.SetPortraitZoom, model, portraitZoom)
	end
	if model.SetCamDistanceScale then
		model:SetCamDistanceScale(cam)
	end
	if model.RefreshCamera then
		pcall(model.RefreshCamera, model)
	end
end

function ns:ApplyDelveBossCreatureModel(model, creatureId, bossEntry)
	if not model then
		return false
	end
	creatureId = tonumber(creatureId)
	if not creatureId or creatureId <= 0 then
		self:ClearDelveBossCreatureModel(model)
		return false
	end

	local frame = self:GetDelveBossFrame(creatureId, bossEntry)
	model._mhBossEntry = bossEntry

	if model._mhLoadedCreatureId and model.IsShown and model:IsShown() then
		for _, tryId in ipairs(CollectCreatureIdsToTry(creatureId, bossEntry)) do
			if model._mhLoadedCreatureId == tryId then
				self:ApplyDelveBossFrameSettings(model, self:GetDelveBossFrame(tryId, bossEntry))
				return true
			end
		end
	end

	CancelBossModelRetries(model)
	model._mhPendingCreatureId = creatureId
	self:ClearDelveBossCreatureModel(model)
	model._mhPendingCreatureId = creatureId
	if model.Show then
		model:Show()
	end

	if FinishDelveBossCreatureModel(model, creatureId, frame, bossEntry) then
		return true
	end
	ScheduleBossModelRetries(model, creatureId, bossEntry)
	return true
end

function ns.ApplyDelveBossPortraitFallback(portraitTex, bossEntry)
	if not portraitTex then
		return false
	end
	portraitTex:Hide()
	if not bossEntry then
		return false
	end
	if SetPortraitTexture then
		for _, unit in ipairs({ "boss1", "target", "focus" }) do
			if UnitExists and UnitExists(unit) then
				local cid = GetUnitCreatureId(unit)
				if UnitMatchesBossCreature(cid, bossEntry) then
					local ok = pcall(SetPortraitTexture, portraitTex, unit)
					if ok then
						portraitTex:SetAlpha(1)
						portraitTex:Show()
						return true
					end
				end
			end
		end
	end
	return false
end

ns.EnsureDelveStoryHooks = ns.HookDelveStoryTooltip

local mhDelveStoryBoot = CreateFrame("Frame")
mhDelveStoryBoot:RegisterEvent("PLAYER_LOGIN")
mhDelveStoryBoot:SetScript("OnEvent", function()
	if ns.HookDelveStoryTooltip then
		ns.HookDelveStoryTooltip()
	end
	if C_Timer and C_Timer.After and ns.PrimeAllDelveStoryPoiCaches then
		C_Timer.After(2, function()
			ns.PrimeAllDelveStoryPoiCaches()
		end)
	end
end)
