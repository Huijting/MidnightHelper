--[[
	Midnight Helper — Midnight Codex article registry.
	Body text lives in Locales/Codex.lua (enUS + nlNL; other packs fall back via ns:L).
]]

local _, ns = ...

---@class MHCodexCategory
---@field id string
---@field labelKey string
---@field sort number

---@class MHCodexArticle
---@field id string
---@field category string
---@field titleKey string
---@field bodyKey string
---@field tabId string|nil
---@field tabLabelKey string|nil
---@field navLabelKey string|nil -- button text override (clearer than tab name alone)
---@field delvesSection string|nil -- "vault" | "midnight" when tabId is delves (accordion)
---@field referenceSubTab string|nil -- "crest" | "professions" when tabId is reference
---@field currencyId number|nil
---@field minInterface number|nil -- hidden until the client's interface number is at least this (e.g. 120105)
---@field maxInterface number|nil -- hidden once the client's interface number is above this (content that ends)
---@field searchKeys string|nil -- extra words NavSearch matches on. Without it an article
---                             -- is findable only by words already in its own title.
---@field sort number

ns.CODEX_CATEGORIES = {
	{ id = "start", labelKey = "CODEX_CAT_START", sort = 1 },
	{ id = "weekly", labelKey = "CODEX_CAT_WEEKLY", sort = 2 },
	{ id = "currencies", labelKey = "CODEX_CAT_CURRENCIES", sort = 3 },
	{ id = "delves", labelKey = "CODEX_CAT_DELVES", sort = 4 },
	{ id = "dungeons", labelKey = "CODEX_CAT_DUNGEONS", sort = 5 },
	{ id = "raid", labelKey = "CODEX_CAT_RAID", sort = 6 },
	{ id = "world", labelKey = "CODEX_CAT_WORLD", sort = 7 },
	-- ⚠️ TOEGEVOEGD 15 aug 2026, op Robs eigen klacht: "de vault staat bij ritual en
	-- void ?!?". Terecht, en het lag niet aan dat ene artikel. `world` heet "Void &
	-- Rituals" — de naam van Season 1-buitencontent — maar was de restbak geworden voor
	-- negen artikelen uit drie patches. Een categorie waarvan de naam maar een derde van
	-- de inhoud dekt, verstopt de rest.
	--
	-- De Coiled Isle is een plek, geen patchnummer. Spelers zoeken op "waar ga ik heen",
	-- niet op "wat kwam er in 12.1", dus dit is een zone-categorie en géén patch-lade.
	{ id = "coiledisle", labelKey = "CODEX_CAT_COILEDISLE", sort = 8 },
	{ id = "professions", labelKey = "CODEX_CAT_PROFESSIONS", sort = 9 },
	-- Former top-level Reference tab, embedded as a category (no articles:
	-- MidnightCodex.lua hosts the full ReferenceGuide panel for this id).
	-- betaKey: hidden when the Reference beta checkbox is off.
	{ id = "reference", labelKey = "TAB_REFERENCE", betaKey = "reference", sort = 9 },
}

ns.CODEX_ARTICLES = {
	-- Season 2 / patch 12.1 beginner layer (Spec 09) — framing of confirmed
	-- systems, no invented IDs/numbers. Season 2 is live since 18 Aug 2026 (EU 19 Aug).
	{
		id = "s2_new_season",
		category = "start",
		titleKey = "CODEX_S2_TITLE",
		bodyKey = "CODEX_S2_BODY",
		sort = 5,
	},
	{
		id = "s2_terms",
		category = "start",
		titleKey = "CODEX_S2GLOSS_TITLE",
		bodyKey = "CODEX_S2GLOSS_BODY",
		sort = 6,
	},
	-- Deliberately season-proof: no season number, no item levels, no crest names,
	-- no dates. It describes how a season rollover WORKS, so it stays true at the
	-- Season 3 and 4 flips without anyone editing it — the same choice the crafting
	-- entry makes. Two things are left out on purpose: the claim that unclaimed
	-- track rewards are lost (they come back at a vendor, dearer — saying "lost"
	-- would be the scare one guide site prints), and any hard advice on crest
	-- conversion (sources contradict each other and the behaviour can still change,
	-- so the entry points at the currency tab instead).
	{
		id = "season_end",
		category = "start",
		titleKey = "CODEX_SEASONEND_TITLE",
		bodyKey = "CODEX_SEASONEND_BODY",
		sort = 7,
		-- English on purpose: the search box matches raw text, and these are the
		-- words someone types when they do not yet know the article exists.
		searchKeys = "season end ends ending reset rollover roll over new season "
			.. "carry over carryover currency deadline expire expires last week "
			.. "seizoen einde afloopt reset overgang",
	},
	-- 12.1.7 (9 Nov 2026, Rob: "we kunnen beter lekker op tijd zijn"): written from the PTR, hidden until the client is
	-- 12.1.7. Recheck both on launch day (docs/PATCH_12_1_7_PTR_2026-10-16.md §3 and §5).
	{
		id = "timeways6",
		category = "weekly",
		titleKey = "CODEX_TT6_TITLE",
		bodyKey = "CODEX_TT6_BODY",
		sort = 19,
		minInterface = 120107,
		searchKeys = "turbulent timeways timewalking markeet infinite mount mastery knowledge aethas badges tijdwandelen",
	},
	{
		id = "lorewalking",
		category = "world",
		titleKey = "CODEX_LOREWALK_TITLE",
		bodyKey = "CODEX_LOREWALK_BODY",
		sort = 7,
		minInterface = 120107,
		searchKeys = "lorewalking lorewalker li li stormstout story jaina thrall titans tyr decor verhaal",
	},
	--- Feast of Winter Veil 2026 (Rob, 18 Dec 2026: "Ja en bouw maar vast iets" for the Midnight version). TEXT ONLY, no
	--- arrow and no coordinates: the only coordinates found (Growless Cave 44.6/39.4, hub spots) come from one guide each
	--- and the uiMapIDs of the housing neighbourhoods are not measured. Facts here are those that Wowhead's holiday guide
	--- (retrieved 17 Dec), MMO-Champion's "Feast of Winter Veil 2026 Holiday Updates" and wow.gg (15 Dec) AGREE on. Left
	--- out on purpose, because the sources disagree or only one has it: the names of the Enchanted Snowflake vendors and
	--- of the five daily activities, the Greench's level requirement, item ids, the hour the presents appear. The start hour (10:00 realm time) is the DB2 value measured 3 Dec 2026 (GameNews.lua).
	--- Shown only 1 Dec - 9 Jan (showWindow) so it is gone by itself and does not read as stale in March.
	{
		id = "winter_veil_2026",
		category = "weekly",
		titleKey = "CODEX_WINTERVEIL_TITLE",
		bodyKey = "CODEX_WINTERVEIL_BODY",
		sort = 20,
		showWindow = { 12, 1, 1, 9 },
		-- 19 Dec 2026: + "winterveil" as one word, and Greatfather Winter's name per client (retail tooltip 13444, measured
		-- by mh-writer 19 Dec for the translation; the feast's own name per language is already in the translated title).
		searchKeys = "winterveil altvater grandpère gran padre invierno papai inverno дедушка зима winter veil feast of winter veil christmas kerst kerstmis december holiday feest greatfather winter greench mount winterrrgl throw bow present gift snowflakes decor housing wreath sweatsuit petite snow buddy tree-fense metzen smokywood",
	},
	-- Omnium Folio: live since 12.0.7, still active in 12.1 (checked 3 Oct 2026).
	{
		id = "omnium_folio",
		category = "weekly",
		titleKey = "CODEX_FOLIO_TITLE",
		bodyKey = "CODEX_FOLIO_BODY",
		sort = 20,
	},
	--- 🔴 TURBULENT TIMEWAYS IS GONE FROM THIS SHELF, both copies of it. Rob, 9 Sep 2026,
	--- looking at the Weekly loop page: *"wat me wel opvalt is dat er nog bv een oude datum in
	--- staat die allang voorbij is"*. `CODEX_127_TIMEWAYS_TITLE` read "Turbulent Timeways V
	--- (Jun 30 - Aug 11)" and the body told you, in the present tense, to run four dungeons a
	--- week for a mount. The event ended on 11 Aug -- the day 12.1 launched -- so it had been
	--- over for four weeks while the Codex still asked for your week.
	---
	--- 📌 A DEAD DATE IS WORSE THAN A MISSING ARTICLE, because the reader cannot tell. Nothing
	--- on the page said "this has ended"; it sat between Delver's Call and the Folio looking
	--- exactly as current as they are. This is the failure `docs/CONTENT_WATCH.md` exists to
	--- catch and it caught nothing, because a watcher reads the sources -- not our own shelf.
	---
	--- ⚠️ THE LOCALE KEYS ARE LEFT IN PLACE (CODEX_TT_*, CODEX_127_TIMEWAYS_*). Unused keys are
	--- a soft lint note and nothing else, while deleting them across seven packs is churn with
	--- a real chance of breaking something. If Timeways VI ships, the text is ready.

	-- Start Here
	{
		id = "start_here",
		category = "start",
		titleKey = "CODEX_START_TITLE",
		bodyKey = "CODEX_START_BODY",
		sort = 1,
	},
	{
		id = "warband_bank",
		category = "start",
		titleKey = "CODEX_WARBAND_TITLE",
		bodyKey = "CODEX_WARBAND_BODY",
		sort = 2,
	},
	--- 🔴 THE FIRST HOUR OF THE EXPANSION HAD NO ARTICLE — measured 8 Sep 2026, when Rob took
	--- a Ret Paladin to 80 and every step of it turned out to be undocumented here. `grep
	--- "Scouting Map"` over the whole addon returned nothing but the handoff notes written that
	--- morning; we knew the five zones inside out (980 mentions across 84 files) and knew
	--- nothing about the screen that asks you to pick one.
	---
	--- 📌 Every line of the body is measured in Rob's client that morning, not read anywhere:
	--- the quest arriving by itself at 80 (nothing at 78 or 79), the skip and what it costs,
	--- the five names off the map, the tooltip, and the abandon.
	---
	--- ⚠️ THE LAST LINE IS THE POINT OF THE ARTICLE. The first draft of this was going to warn
	--- people before they clicked; the measurement turned it into a way back out. Warning about
	--- a choice that costs nothing would have been scaremongering, and the thing nobody can see
	--- on that screen is the undo.
	---
	--- 10 Oct 2026 (Rob: "Codex: Midnight beginnen op een alt" -> it existed; he chose to extend this one): two
	--- lines from mh-research, NOT measured in the client: the skip needs account achievement 42045 "Midnight"
	--- (Zygor ZygorLevelingCommonMID.lua:21-24, Wowhead; wago Flags 0x20000 = account-bound), and a lost quest is
	--- offered again in Stormwind/Orgrimmar or via the Adventure Guide (warcraft.wiki.gg "Midnight (quest)").
	--- MEASURED the same day on Rob's account: GetAchievementInfo(42045) -> "Midnight", completed true - the account
	--- that saw the skip on 8 Sep has it. That the skip NEEDS it stays sourced (Zygor), not measured.
	--- Left out until measured: the level-90 campaign skip at Soridormi (Wowhead comments only).
	{
		id = "midnight_campaign_start",
		category = "start",
		titleKey = "CODEX_MIDSTART_TITLE",
		bodyKey = "CODEX_MIDSTART_BODY",
		sort = 4,
		-- English on purpose: the search box matches raw text, and these are the words
		-- somebody types at level 80 before they know what any of this is called.
		searchKeys = "midnight campaign start starting intro introduction skip liadrin lady "
			.. "image dornogal stormwind orgrimmar scouting map sanctum of light choose "
			.. "starting zone where to begin eversong harandar voidstorm zulaman zul'aman "
			.. "arator arator's journey abandon change my mind wrong choice alt alts second character "
			.. "lost quest adventure guide achievement tweede personage",
	},
	-- The general half of /mh stats. The command answers "what about MY spec"; this
	-- answers "what are these four words" for someone who is not in the game right
	-- now, and it leads with the rule that matters more than the answer — ilvl
	-- first, stats as a tie-break.
	-- Rob, 19 Oct 2026, for Carola ("ik doe delves… maar ik ga niet omhoog met mijn gear"): baby steps, "super
	-- beginners … jip en janneke". Facts from two research rounds, docs/GEARING_FACTS_2026-10-19.md. The live half is
	-- the "My gear" window (GearLadder.lua, /mh gear), which reads her own items and crests.
	{
		id = "gear_baby_steps",
		category = "start",
		titleKey = "CODEX_GEARSTEPS_TITLE",
		bodyKey = "CODEX_GEARSTEPS_BODY",
		-- 1.5: right under "Start Here" (Rob, 19 Oct: "waar dan?" — at 3 it sat below the long Warband card).
		sort = 1.5,
		searchKeys = "gear item level ilvl upgrade upgrades crest crests mistcrest track tracks adventurer veteran "
			.. "champion hero myth great vault coffer key bountiful why does my gear not go up stuck better gear "
			.. "waarom gaat mijn gear niet omhoog beginner",
	},
	{
		id = "stats_explained",
		category = "start",
		titleKey = "CODEX_STATS_TITLE",
		bodyKey = "CODEX_STATS_BODY",
		sort = 3,
		-- English on purpose: the search box matches raw text, and these are the
		-- words someone types before they know what any of them mean.
		searchKeys = "stats stat secondary secondaries primary crit critical strike haste "
			.. "mastery versatility vers strength agility intellect stat priority weights "
			.. "what do stats do which stat is best beste stat volgorde",
	},

	-- Weekly loop
	{
		id = "weekly_reset",
		category = "weekly",
		titleKey = "CODEX_WEEKLY_RESET_TITLE",
		bodyKey = "CODEX_WEEKLY_RESET_BODY",
		tabId = "home",
		tabLabelKey = "TAB_HOME",
		sort = 1,
	},
	{
		id = "great_vault",
		category = "weekly",
		titleKey = "CODEX_VAULT_TITLE",
		bodyKey = "CODEX_VAULT_BODY",
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_VAULT",
		delvesSection = "vault",
		sort = 2,
	},
	{
		id = "world_boss",
		category = "weekly",
		titleKey = "CODEX_WORLDBOSS_TITLE",
		bodyKey = "CODEX_WORLDBOSS_BODY",
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_MIDNIGHT",
		delvesSection = "midnight",
		sort = 3,
	},
	{
		id = "delvers_call",
		category = "weekly",
		titleKey = "CODEX_DELVER_CALL_TITLE",
		bodyKey = "CODEX_DELVER_CALL_BODY",
		tabId = "account",
		tabLabelKey = "TAB_ACCOUNT_SNAPSHOT",
		sort = 4,
	},
	{
		id = "account_snapshot",
		category = "weekly",
		titleKey = "CODEX_ACCOUNT_TITLE",
		bodyKey = "CODEX_ACCOUNT_BODY",
		tabId = "account",
		tabLabelKey = "TAB_ACCOUNT_SNAPSHOT",
		sort = 5,
	},

	-- Currencies (live counts when currencyId set)
	{
		id = "currency_coffer_key",
		category = "currencies",
		titleKey = "CODEX_CUR_COFFER_KEY_TITLE",
		bodyKey = "CODEX_CUR_COFFER_KEY_BODY",
		currencyId = 3028,
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_MIDNIGHT",
		delvesSection = "midnight",
		sort = 1,
	},
	{
		id = "currency_coffer_shards",
		category = "currencies",
		titleKey = "CODEX_CUR_SHARDS_TITLE",
		bodyKey = "CODEX_CUR_SHARDS_BODY",
		currencyId = 3310,
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_MIDNIGHT",
		delvesSection = "midnight",
		sort = 2,
	},
	{
		id = "currency_undercoin",
		category = "currencies",
		titleKey = "CODEX_CUR_UNDERCOIN_TITLE",
		bodyKey = "CODEX_CUR_UNDERCOIN_BODY",
		currencyId = 2803,
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_MIDNIGHT",
		delvesSection = "midnight",
		sort = 3,
	},
	{
		id = "currency_mana_crystals",
		category = "currencies",
		titleKey = "CODEX_CUR_MANA_TITLE",
		bodyKey = "CODEX_CUR_MANA_BODY",
		currencyId = 3356,
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_MIDNIGHT",
		delvesSection = "midnight",
		sort = 4,
	},
	{
		id = "currency_field_accolades",
		category = "currencies",
		titleKey = "CODEX_CUR_ACCOLADES_TITLE",
		bodyKey = "CODEX_CUR_ACCOLADES_BODY",
		currencyId = 3405,
		tabId = "world",
		tabLabelKey = "TAB_WORLD",
		sort = 5,
	},
	{
		id = "currency_crest",
		category = "currencies",
		titleKey = "CODEX_CUR_DAWN_TITLE",
		bodyKey = "CODEX_CUR_DAWN_BODY",
		tabId = "reference",
		tabLabelKey = "TAB_REFERENCE",
		navLabelKey = "CODEX_NAV_BASICS_DAWN",
		referenceSubTab = "crest",
		sort = 6,
	},
	{
		-- The Dawncrest guide explains the *currency* (sources, vendors, caps). This
		-- explains the *ladder* those crests upgrade along — the piece a beginner is
		-- missing when a tooltip says "Champion" and means nothing to them.
		id = "gear_tracks",
		category = "currencies",
		titleKey = "CODEX_TRACKS_TITLE",
		bodyKey = "CODEX_TRACKS_BODY",
		tabId = "reference",
		tabLabelKey = "TAB_REFERENCE",
		-- The article IS the gear-tracks content; there is no separate "Gear tracks"
		-- page. Its Open button leads to the Dawncrests page (live crest counts +
		-- Cuzolth/Vaskarn waypoints), so it must be labelled for THAT destination —
		-- reusing the same nav label the currency_dawncrest article uses.
		navLabelKey = "CODEX_NAV_BASICS_DAWN",
		referenceSubTab = "crest",
		sort = 7,
	},
	{
		-- 11 Oct 2026: Rob saw "Nebulous Voidcores transmuted: 1/1" and did not know what it was. Facts from the
		-- research chat (mh-research, 11 Oct; Wowhead bonus-roll guide 9 Oct, Method 6 Oct, Blizzard 12.1.5 notes):
		-- Season 2 system only; Decimus' Voidforge (Season 1) is no longer used. Currency 3418 = live count.
		-- 14 Oct 2026, MEASURED on EU after the weekly reset (Rob, /dump 3418): maxQuantity 1 -> 2, totalEarned 1,
		-- quantityEarnedThisWeek 0, maxWeeklyQuantity 0 - the cap rises by one per weekly reset.
		id = "currency_voidcore",
		category = "currencies",
		titleKey = "CODEX_VOIDCORE_TITLE",
		bodyKey = "CODEX_VOIDCORE_BODY",
		currencyId = 3418,
		tabId = "home",
		tabLabelKey = "TAB_HOME",
		sort = 8,
	},

	-- Delves
	{
		id = "delves_intro",
		category = "delves",
		titleKey = "CODEX_DELVES_INTRO_TITLE",
		bodyKey = "CODEX_DELVES_INTRO_BODY",
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_MIDNIGHT",
		delvesSection = "midnight",
		sort = 1,
	},
	{
		id = "delve_coach",
		category = "delves",
		titleKey = "CODEX_DELVE_COACH_TITLE",
		bodyKey = "CODEX_DELVE_COACH_BODY",
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_MIDNIGHT",
		delvesSection = "midnight",
		sort = 2,
	},
	{
		id = "delve_curios",
		category = "delves",
		titleKey = "CODEX_DELVE_CURIOS_TITLE",
		bodyKey = "CODEX_DELVE_CURIOS_BODY",
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_MIDNIGHT",
		delvesSection = "midnight",
		sort = 3,
	},
	{
		id = "torments_rise",
		category = "delves",
		titleKey = "CODEX_TORMENTS_TITLE",
		bodyKey = "CODEX_TORMENTS_BODY",
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_MIDNIGHT",
		delvesSection = "midnight",
		sort = 4,
	},
	{
		id = "delve_log",
		category = "delves",
		titleKey = "CODEX_DELVE_LOG_TITLE",
		bodyKey = "CODEX_DELVE_LOG_BODY",
		tabId = "delvelog",
		tabLabelKey = "TAB_DELVE_LOG",
		sort = 5,
	},
	-- 12.1.5 (live 13/14 Oct 2026). Facts: docs/PATCH_12_1_5_CONTENT_2026-10-07.md (wago DB2 build 70077 +
	-- Blizzard's content notes of 1 Oct). Entrance = AreaPOI 9035-9037 in uiMap 2395, computed; Zygor's portal
	-- sits 0.2 away. Hidden until the client is 12.1.5 (minInterface, see the filter at the bottom).
	{
		id = "labyrinth_kindojan",
		category = "delves",
		titleKey = "CODEX_LABYRINTH_TITLE",
		bodyKey = "CODEX_LABYRINTH_BODY",
		sort = 6,
		minInterface = 120105,
		searchKeys = "labyrinth kindo'jan kindojan mega delve mega-delve hash'ey first hash'ey kinduru "
			.. "amani loa zeb'tela eversong heavy trunk bountiful coffer soul fragment labyrint",
	},
	-- 14 Oct 2026, Rob: "hadden wij dit ook al?" (the Journeys window) -> no -> "doe B maar". The Labyrinth's own
	-- Journey, faction 2836 (MEASURED by Rob's /run). Facts: docs/LABYRINTH_JOURNEY_2026-10-14.md (mh-research,
	-- wago 12.1.5.70391 + Wowhead 13 Oct + Icy Veins 12 Oct). The live rank sits on the Delves page (Delves.lua).
	{
		id = "labyrinth_journey",
		category = "delves",
		titleKey = "CODEX_LABJOURNEY_TITLE",
		bodyKey = "CODEX_LABJOURNEY_BODY",
		sort = 7,
		minInterface = 120105,
		searchKeys = "labyrinth journey renown rank kindo'jan kindojan favor favour sealed seal door akil'zon jan'alai "
			.. "nalorakk halazzi conduit spirited away lock key mask hexmask curio delve-o-bot title reputation",
	},

	-- Dungeons
	-- 2 Oct 2026: Rob, an expert player, asked how you even sign up for Mythic+ and MH had
	-- no answer anywhere (nothing on the Group Finder or Premade Groups). First in the
	-- category because it is the step before everything else here. Facts researched for
	-- 12.1 / Season 2; `/mh mplus` points here when you have no runs yet.
	{
		id = "mplus_first_key",
		category = "dungeons",
		titleKey = "CODEX_MPLUS_START_TITLE",
		bodyKey = "CODEX_MPLUS_START_BODY",
		sort = 1,
		-- English on purpose: the words someone types before they know the game's terms.
		searchKeys = "mythic plus m+ mythic+ keystone key first key start begin beginner how to sign up "
			.. "group finder premade groups lfg queue font of power timer death abandon deserter "
			.. "learning playstyle lindormi rating raider.io eerste key aanmelden beginnen",
	},
	{
		id = "mplus_vault",
		category = "dungeons",
		titleKey = "CODEX_MPLUS_TITLE",
		bodyKey = "CODEX_MPLUS_BODY",
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_VAULT",
		delvesSection = "vault",
		sort = 2,
	},
	-- 3 Oct 2026, threat proposal option 1: point players at the game's own aggro warnings.
	-- `/mh aggro` prints how they are set right now.
	{
		id = "aggro_display",
		category = "dungeons",
		titleKey = "CODEX_AGGRO_TITLE",
		bodyKey = "CODEX_AGGRO_BODY",
		sort = 3,
		searchKeys = "aggro threat tank taunt nameplate flash highlight targeted say if targeted audio assist "
			.. "enemy attacking me who is the enemy hitting wie slaat de vijand",
	},
	-- 12.1.5: Keystone Myth returns. Achievement 63690 (wago 70077, text still "[PH]" there); 3600, title and
	-- saddle from Blizzard's 12.1.5 notes + Wowhead (docs/PATCH_12_1_5_CONTENT_2026-10-07.md §5).
	-- 14 Oct 2026: live build 70391 (= Rob's client, /mh ptr) has criteria 3600 and Blizzard's live article says
	-- 3600 (site chat, mh-research) -> the "[PH] in test-realm data" bullet was removed from the body.
	{
		id = "keystone_myth",
		category = "dungeons",
		titleKey = "CODEX_KEYSTONE_MYTH_TITLE",
		bodyKey = "CODEX_KEYSTONE_MYTH_BODY",
		sort = 4,
		minInterface = 120105,
		searchKeys = "keystone myth mythic plus m+ rating 3600 venomous contender timelost saddle mount title "
			.. "achievement season 2",
	},

	-- Raid
	{
		id = "raid_vault",
		category = "raid",
		titleKey = "CODEX_RAID_VAULT_TITLE",
		bodyKey = "CODEX_RAID_VAULT_BODY",
		tabId = "delves",
		tabLabelKey = "TAB_DELVES",
		navLabelKey = "CODEX_NAV_DELVES_VAULT",
		delvesSection = "vault",
		sort = 1,
	},
	{
		id = "vault_advisor",
		category = "raid",
		titleKey = "CODEX_VAULT_ADVISOR_TITLE",
		bodyKey = "CODEX_VAULT_ADVISOR_BODY",
		sort = 2,
	},
	-- 12.1.5. Kith'ix: JournalInstance 1324, JournalEncounter 2896, DungeonEncounter 3513, entrance AreaPOI 9031
	-- in uiMap 2613 (computed). Venomstones: item 280562; Orin's three quests have no id yet. Same research doc.
	-- 28 Nov 2026 (Rob via Sparring 28-11: "ja"): the drop counts per content type, from Blizzard's hotfix of 24 Nov
	-- (news.blizzard.com article 24307310, table "Content Type / Ascendant Venomstone Quantity", read that day).
	-- Coffer names per client: docs/CLIENT_NAMES_CODEX_2026-10-16.md (ItemSparse 254250).
	{
		id = "kithix",
		category = "raid",
		titleKey = "CODEX_KITHIX_TITLE",
		bodyKey = "CODEX_KITHIX_BODY",
		sort = 3,
		minInterface = 120105,
		searchKeys = "kith'ix kithix unbinding c'thraxxi liadrin raid one boss underbelly refulgent bulwark "
			.. "light's embrace suffocating darkness",
	},
	{
		id = "venomstones",
		category = "raid",
		titleKey = "CODEX_VENOMSTONE_TITLE",
		bodyKey = "CODEX_VENOMSTONE_BODY",
		sort = 4,
		minInterface = 120105,
		searchKeys = "ascendant venomstone venomstones orin straylight catalyst upgrade item level weapon "
			.. "trinket neck crest cap gifsteen",
	},

	-- World
	{
		id = "void_rituals_hub",
		category = "world",
		titleKey = "CODEX_WORLD_HUB_TITLE",
		bodyKey = "CODEX_WORLD_HUB_BODY",
		tabId = "world",
		tabLabelKey = "TAB_WORLD",
		sort = 1,
	},
	{
		id = "ritual_sites",
		category = "world",
		titleKey = "CODEX_RITUAL_TITLE",
		bodyKey = "CODEX_RITUAL_BODY",
		tabId = "world",
		tabLabelKey = "TAB_WORLD",
		sort = 2,
	},
	{
		id = "void_assaults",
		category = "world",
		titleKey = "CODEX_VOID_TITLE",
		bodyKey = "CODEX_VOID_BODY",
		tabId = "world",
		tabLabelKey = "TAB_WORLD",
		sort = 3,
	},
	{
		-- Season-proof like season_end: no counts, no item levels, no tier numbers.
		-- The three difficulty modes, the separate War Mode track and the title at
		-- the end were read from this client's achievements on 2026-07-27, not from
		-- a guide. The number of targets is deliberately absent -- /mh prey reads it
		-- from the achievement's own criteria, so it cannot rot when one is added.
		id = "prey_hunts",
		category = "world",
		titleKey = "CODEX_PREY_TITLE",
		bodyKey = "CODEX_PREY_BODY",
		sort = 4,
		searchKeys = "prey hunt hunts astalor bloodsworn murder row nightmare hard mode "
			.. "preyseeker title war mode great vault world row jacht "
			.. "servant of astalor preyhunter journey",
	},
	{
		id = "rares",
		category = "world",
		titleKey = "CODEX_RARES_TITLE",
		bodyKey = "CODEX_RARES_BODY",
		tabId = "rares",
		tabLabelKey = "TAB_RARES",
		-- Was 4, the same as prey_hunts: the comparator has no tie-break, so their order
		-- was not guaranteed (mh-research 3 Oct 2026).
		sort = 5,
	},
	-- 12.1.5. Faction 2838, scenarios under achievement 63658, announcement POIs 8813 (2395) / 8812 (2437).
	{
		id = "aqir_invasion",
		category = "world",
		titleKey = "CODEX_AQIR_TITLE",
		bodyKey = "CODEX_AQIR_BODY",
		sort = 6,
		minInterface = 120105,
		-- 15 Nov 2026: the Aqir Invasions are gone on the 12.1.7 PTR (Wowhead 3 Nov; docs/PATCH_12_1_7_PTR_2026-11-15.md),
		-- so the article leaves by itself on a 12.1.7 client. Rob via sparring: "Doe ze allemaal maar."
		maxInterface = 120105,
		searchKeys = "aqir invasion swarm eversong zul'aman hourly event research enclave webweaver voidweaver "
			.. "corrupted swarmer invasie",
	},
	-- 15 Oct 2026 (Rob: "alles", docs/NEW_1215_INVENTORY_2026-10-15.md §2): J'imothy, a discovery pet from 12.1.0
	-- that MH never had (species 5164, Stubby Whistle 282417 — wago GEMETEN). How: HandyNotes_Midnight 157
	-- eversong_woods.lua:366-368 (3 spots in Silvermoon City, respawn ~10 min); Zygor's ZygorPetsCommonMID.lua
	-- agrees within 0.2. Coordinates are HandyNotes' (Rob: "meestal de beste bron").
	{
		id = "pet_jimothy",
		category = "world",
		titleKey = "CODEX_JIMOTHY_TITLE",
		bodyKey = "CODEX_JIMOTHY_BODY",
		sort = 7,
		searchKeys = "jimothy j'imothy pet battle pet stubby whistle ensorcelled cryptid silvermoon huisdier",
	},
	-- 15 Oct 2026 (Rob: "Alles", after a full HandyNotes 158 comparison): treasures and one rare that HandyNotes has and
	-- MH tracked nowhere - none belongs to an achievement, so they had no home. Coordinates: HandyNotes 158.
	{
		id = "hidden_treasures",
		category = "world",
		titleKey = "CODEX_HIDDENTREASURE_TITLE",
		bodyKey = "CODEX_HIDDENTREASURE_BODY",
		sort = 8,
		searchKeys = "treasure treasures hidden schat schatten sonnets book bookcase decor voidhoarder corpse sleetblade hilt mandrake redcap mollusk reliquary spiked shell greatwyrm manaling skull vilefeather eagle",
	},

	-- Professions
	{
		id = "craft_gear",
		category = "professions",
		titleKey = "CODEX_CRAFTGEAR_TITLE",
		bodyKey = "CODEX_CRAFTGEAR_BODY",
		tabId = "professions",
		tabLabelKey = "TAB_PROFESSIONS",
		sort = 2,
	},
	{
		id = "professions_weekly",
		category = "professions",
		titleKey = "CODEX_PROF_TITLE",
		bodyKey = "CODEX_PROF_BODY",
		tabId = "professions",
		tabLabelKey = "TAB_PROFESSIONS",
		sort = 1,
	},
	--- Patch 12.1's one-time specialization reset.
	---
	--- ⚠️ EVERY CLAIM HERE COMES FROM THEREMIS'S OWN WINDOWS, photographed by Rob on
	--- 12 Aug 2026. The gossip list showed one line per profession, so "per profession"
	--- is observed rather than reasoned. The confirmation read, in full: "You will lose
	--- all associated recipes and be able to re-allocate your knowledge as you see fit.
	--- This can only be done ONCE." The capitals are Blizzard's.
	---
	--- ⚠️ AND ONE THING IS DELIBERATELY LEFT UNSAID. A guide told Rob the recipes come
	--- back automatically if you re-spend your points the same way. The game promises
	--- nothing of the sort, and that is exactly the reassurance that would cost somebody
	--- their recipes. The article says the game does not state it and to treat them as
	--- gone — same posture as `season_end`, which refuses to repeat the "unclaimed track
	--- rewards are lost" scare for the same reason.
	{
		id = "prof_reset",
		category = "professions",
		titleKey = "CODEX_PROFRESET_TITLE",
		bodyKey = "CODEX_PROFRESET_BODY",
		tabId = "professions",
		tabLabelKey = "TAB_PROFESSIONS",
		sort = 3,
		-- English on purpose: the search box matches raw text, and these are the words
		-- somebody types the moment they regret a choice.
		searchKeys = "reset respec specialization specialisation knowledge points kp "
			.. "unlearn relearn refund undo theremis profession trees "
			.. "resetten herverdelen kennispunten opnieuw",
	},
	{
		id = "professions_guide",
		category = "professions",
		titleKey = "CODEX_PROF_GUIDE_TITLE",
		bodyKey = "CODEX_PROF_GUIDE_BODY",
		tabId = "reference",
		tabLabelKey = "TAB_REFERENCE",
		navLabelKey = "CODEX_NAV_BASICS_PROF",
		referenceSubTab = "professions",
		sort = 2,
	},

	-- Patch 12.0.7 "Revelations" (verified via Wowhead/Blizzard, June 2026).
	-- IDs collected so far: Naigtal zone 16943, Val zone 16900, Leth'ir npc
	-- 263843, Pertinax npc 261072 (Zygor 9.6, 17 jun; killquest 96473), Rotmire npc 254176, folio week-1 quest
	-- 96410, Timeways mount item 258884. uiMapIDs/weekly quest IDs: see
	-- docs/PTR_12.0.7_DATA.md.
	{
		id = "showdowns_127",
		category = "world",
		titleKey = "CODEX_127_SHOWDOWNS_TITLE",
		bodyKey = "CODEX_127_SHOWDOWNS_BODY",
		tabId = "world",
		tabLabelKey = "TAB_WORLD",
		sort = 10,
	},
	{
		id = "sporefall_127",
		category = "raid",
		titleKey = "CODEX_127_SPOREFALL_TITLE",
		bodyKey = "CODEX_127_SPOREFALL_BODY",
		sort = 10,
	},
	--- 🔴 TWO ARTICLES ABOUT ONE SYSTEM, ON ONE PAGE. `folio_127` ("Omnium Folio & Runes") and
	--- `omnium_folio` ("Omnium Folio") were both category "weekly", so the Codex rendered the
	--- Folio twice, four lines apart, in Rob's screenshot of 9 Sep. Written at different times
	--- from the same datamine and never compared.
	---
	--- ✅ The survivor is `omnium_folio` (see the top of this file): it carries the five-week
	--- Seeking Knowledge chain, the meta achievement, and the note that missed weeks can be
	--- done back-to-back. `folio_127` said a strict subset of that in fewer words.
	---
	--- 📌 Both titles still say "(12.0.7)" while the client runs 12.1. That is not false -- the
	--- system shipped in 12.0.7 and still exists -- but it reads as stale, and it is Rob's call
	--- whether the shelf should carry patch numbers at all. Not touched here.
	---
	--- (`timeways_127` was removed with its sibling above; see the note there.)
	{
		id = "ritual_renown_127",
		category = "world",
		titleKey = "CODEX_127_RITUALRENOWN_TITLE",
		bodyKey = "CODEX_127_RITUALRENOWN_BODY",
		tabId = "world",
		tabLabelKey = "TAB_WORLD",
		sort = 11,
	},
	--- The Vaults of Atal'Utek. Written 14 Aug 2026 for Rob's own question: "I have no
	--- idea what I can all do there and above all where."
	---
	--- ⚠️ EVERY NUMBER IN THIS ARTICLE IS MEASURED. Map 2509 (child of 2512, The Coiled
	--- Isle), the Underbelly 2613, the chain 98388 -> 97640 + 98515 (A Toxic Tour, given together) -> 98428 and Corrosive Coin
	--- 3448 come from /mh atal on Rob's own client, 13 Aug. The twelve memorials, the
	--- Underbelly entrance and Szarith come from HandyNotes_Midnight 150. Nothing here
	--- is from a guide site.
	---
	--- The Honored Dead = achievement 63610. Quests 98029-98040 map to criteria
	--- 116407-116418 in that order; the article prints names and coordinates only,
	--- because a player cannot type a criteria id at anything. Kept here so the ids
	--- survive if docs/NEXT_SESSION.md is ever trimmed:
	---     98029/116407 To a daughter 49.50 56.59   98035/116413 To Failure        45.81 61.79
	---     98030/116408 To a lover    52.21 45.12   98036/116414 To a father       47.22 28.77
	---     98031/116409 To parents    55.31 48.45   98037/116415 To a sister       46.79  7.51
	---     98032/116410 To a dream    55.62 40.60   98038/116416 To Comrades       38.50 47.66
	---     98033/116411 To a captain  52.91 33.90   98039/116417 To a stranger     42.57 33.18
	---     98034/116412 To sons       42.84 39.93   98040/116418 To a shield-bearer 56.49 22.88
	--- (To sons: Rob's measurement of 15 Aug; was 42.91 41.23 here.)
--- Underbelly achievement 62601 (Szarith the Fanged, quest 96030, 39.50/27.40 since HandyNotes 159; per mh-research
--- 3 Oct 2026 it has five criteria, Szarith plus four named elites - unsure, HandyNotes comments it out);
	--- the three rare elites on 2509 are achievement 63601.
	---
	--- ⚠️ AND FOUR THINGS ARE LEFT OUT ON PURPOSE.
	--- 1. The twelve gift names in the Corrosive Codex. They come from a screenshot,
	---    not from the client. The article says the Codex exists and what it asks for.
	--- 2. What the Altar of Corrosion tree hands out. Never measured — the tooltip said
	---    "Spirit Corrosion" and the counter read 0, which is not enough to claim
	---    anything. The article sends the reader to the window's own tooltips.
	--- 3. Coordinates for Congealed Malice, Khu'tulak and Susarikk. They do not exist;
	---    HandyNotes' 10.00/10.00 is a placeholder, not a place. Saying so is the
	---    point — a reader who thinks we simply forgot will go looking for a list.
	--- 4. Any sentence in which Corrosive Coin and Corrosive Soul could blur together.
	---    Currency 3448 and item 273000 are two objects. The guides conflate them, the
	---    client never has, and that conflation is exactly why a currency sweep spent a
	---    day failing to find something that was in the bags all along.
	{
		id = "vaults_atalutek",
		category = "coiledisle",
		titleKey = "CODEX_ATALUTEK_TITLE",
		bodyKey = "CODEX_ATALUTEK_BODY",
		-- Corrosive Coin, measured 13 Aug. Shows the reader's own balance above the
		-- body, which is also the quietest possible way to keep coin and soul apart.
		currencyId = 3448,
		sort = 12,
		-- English on purpose: the search box matches raw text, and someone who has just
		-- walked in types the zone's name or "corrosive" long before they know we have
		-- a page for it.
		searchKeys = "vaults of atal'utek atalutek atal utek coiled isle underbelly "
			.. "corrosive coin corrosive soul corrosive codex altar of corrosion "
			.. "honored dead memorials amani spirits szarith congealed malice "
			.. "khu'tulak susarikk kluis kluizen gedenktekens waar",
	},

	-- ⚠️ GESPLITST 15 aug 2026, op Robs klacht van dezelfde dag ("een kluwe aan
	-- letters"). Het Vaults-artikel beantwoordde zeven vragen in één scherm; de
	-- bestaande, al vertaalde tekst is op twee bullet-grenzen in drieën geknipt —
	-- geen woord herschreven, alleen de jas. Main houdt "wat is het / hoe kom ik
	-- binnen / de twee currencies"; dit zijn de andere twee.
	{
		id = "vaults_discoveries",
		category = "coiledisle",
		titleKey = "CODEX_ATALUTEK_DISC_TITLE",
		bodyKey = "CODEX_ATALUTEK_DISC_BODY",
		-- Zelfde saldo boven het artikel: de vier sleutels en Corrode Spirit lopen
		-- allebei via Corrosive Coin.
		currencyId = 3448,
		sort = 13,
		searchKeys = "altar of corrosion discoveries corroded key excising knife "
			.. "spirit loupe dispelling charm er'inye venom-worn coffer glideways "
			.. "swift steps broodmaster spectral winds spiritual protection sleutel keys",
	},
	--- 🔴 ROBS VRAAG, 8 sep 2026: *"kunnen we ook de mensen vertellen welke ze het beste als
	--- eerste kunnen kiezen?"* Ja — maar niet als ranglijst, en het waarom staat in de tekst.
	---
	--- 📌 ZEVEN BRONNEN NOEMEN DEZELFDE EERSTE KEUZE (Icy Veins, Method, Boostmatch, Mythic
	--- Store, ConquestCapped, Phrasemaker, een Wowhead-comment) en dat is nog steeds geen
	--- meting. Wél te controleren: hun beschrijving van Ula'tek's Gift komt vrijwel woordelijk
	--- overeen met de tooltip die Rob op 15 aug uit zijn eigen client haalde
	--- (`docs/CORROSIVE_CODEX_MEASURED.md`). Over die power liegen ze dus niet.
	---
	--- 🔴 EN ÉÉN GETAL SPREKEN ZE ELKAAR TEGEN: bij hoeveel powers opent het tweede slot?
	--- Method/Wowhead/WowCarry zeggen 8, Boostmatch zegt 6, en de UI zelf noemt **geen** getal
	--- ("until your offerings are sufficient" — gemeten 15 aug). Het artikel zegt daarom dat we
	--- het niet weten, in plaats van de meerderheid te volgen. Diezelfde dag was er al een geval
	--- waarin twee gidsen het eens waren en allebei ongelijk hadden (de level-78-grens).
	---
	--- ⚠️ DAAROM IS DE KERN VAN HET ARTIKEL DE GIFKRINGLOOP EN NIET DE RANGLIJST. Die kringloop
	--- is structureel — hij verklaart álle combo's en overleeft een tuningpas. Ula'tek's Gift is
	--- al één keer generfd; een tierlijst van augustus is niet vanzelf de waarheid van vandaag.
	{
		id = "corrosive_powers",
		category = "coiledisle",
		titleKey = "CODEX_CORRPOWER_TITLE",
		bodyKey = "CODEX_CORRPOWER_BODY",
		sort = 15,
		-- English on purpose: these are the words someone types while staring at the Codex
		-- window, before they know any of the twelve names.
		searchKeys = "corrosive codex power powers gift gifts which first best unlock order "
			.. "ulatek ula'tek gift ophidian maw viperine grasp gorgoneion gaze mephitic cloud "
			.. "lithic plumage ouroboric cycle insidious venom virulent mucus accursed poison "
			.. "plague of corrosion miasma geyser poison loop corrosive souls altar of corrosion "
			.. "welke eerst kiezen",
	},
	{
		id = "vaults_honored_dead",
		category = "coiledisle",
		titleKey = "CODEX_ATALUTEK_DEAD_TITLE",
		bodyKey = "CODEX_ATALUTEK_DEAD_BODY",
		-- De twaalf coördinaten hieronder zijn ook een routed hunt in de Achievements-
		-- tab; deze knop start hem direct (Robs "route knop om ze in een keer te
		-- volgen", 15 aug).
		routeAchievementID = 63610,
		sort = 14,
		searchKeys = "honored dead memorials gedenktekens twelve route underbelly "
			.. "szarith soft underbelly oppose the foes congealed malice khu'tulak "
			.. "susarikk ancient foe temple incursion rares",
	},
}

-- Articles about a patch that is not live yet (7 Oct 2026, 12.1.5 prep): `minInterface = 120105` keeps an article out
-- until the client is that build. Removed from the list itself, so the Codex, NavSearch and the daily tip (which all
-- read ns.CODEX_ARTICLES) agree. GetBuildInfo's 4th value is the interface number.
do
	local iface = 0
	if GetBuildInfo then
		local _, _, _, n = GetBuildInfo()
		iface = tonumber(n) or 0
	end
	-- showWindow = { fromMonth, fromDay, toMonth, toDay }: a seasonal article, hidden outside its dates (may wrap the year).
	local now = date and date("*t") or nil
	local function InShowWindow(w)
		if type(w) ~= "table" or not now then
			return true -- no clock, no hiding: better a late article than a missing one
		end
		local today, from, to = now.month * 100 + now.day, w[1] * 100 + w[2], w[3] * 100 + w[4]
		if from <= to then
			return today >= from and today <= to
		end
		return today >= from or today <= to
	end
	for i = #ns.CODEX_ARTICLES, 1, -1 do
		local a = ns.CODEX_ARTICLES[i]
		if (a.minInterface and iface < a.minInterface) or (a.maxInterface and iface > a.maxInterface)
			or (a.showWindow and not InShowWindow(a.showWindow)) then
			table.remove(ns.CODEX_ARTICLES, i)
		end
	end
end

local articlesByCategory = {}
for _, article in ipairs(ns.CODEX_ARTICLES) do
	local list = articlesByCategory[article.category]
	if not list then
		list = {}
		articlesByCategory[article.category] = list
	end
	list[#list + 1] = article
end

for _, list in pairs(articlesByCategory) do
	table.sort(list, function(a, b)
		return (a.sort or 0) < (b.sort or 0)
	end)
end

function ns:GetCodexArticlesForCategory(categoryId)
	return articlesByCategory[categoryId] or {}
end

function ns:GetCodexCategoryById(categoryId)
	for _, cat in ipairs(ns.CODEX_CATEGORIES) do
		if cat.id == categoryId then
			return cat
		end
	end
	return nil
end

-- 3448 = Corrosive Coin (Vaults of Atal'Utek). Listed so the panel asks the server for
-- it like the others; without it the balance under that article is whatever the client
-- happened to cache. It has no charCurrencies snapshot fallback, so an uncached read
-- shows CODEX_BALANCE_UNKNOWN rather than a wrong number.
ns.CODEX_TRACKED_CURRENCY_IDS = { 3028, 3310, 2803, 3356, 3405, 3448 }

function ns:RequestCodexCurrencyData()
	if not C_CurrencyInfo or not C_CurrencyInfo.RequestCurrencyDataFromServer then
		return
	end
	for _, id in ipairs(ns.CODEX_TRACKED_CURRENCY_IDS) do
		pcall(C_CurrencyInfo.RequestCurrencyDataFromServer, id)
	end
end

local function CurrencyQuantityFromInfo(info)
	if not info or type(info) ~= "table" then
		return nil
	end
	local q = info.quantity
	if q == nil then
		return nil
	end
	if issecretvalue and issecretvalue(q) then
		if canaccessvalue and canaccessvalue(q) then
			return math.floor(tonumber(q) or 0)
		end
		return nil
	end
	return math.floor(tonumber(q) or 0)
end

local function CurrencyQuantityFromSnapshot(currencyId)
	local guid = UnitGUID and UnitGUID("player")
	if not guid or not ns.db or type(ns.db.charCurrencies) ~= "table" then
		return nil
	end
	local snap = ns.db.charCurrencies[guid]
	if type(snap) ~= "table" then
		return nil
	end
	if currencyId == 3028 then
		return tonumber(snap.keys)
	elseif currencyId == 3310 then
		return tonumber(snap.shards)
	elseif currencyId == 2803 then
		return tonumber(snap.undercoin)
	elseif currencyId == 3356 then
		return tonumber(snap.manaCrystals)
	end
	return nil
end

function ns:GetCodexCurrencyQuantity(currencyId)
	currencyId = tonumber(currencyId)
	if not currencyId or not C_CurrencyInfo or not C_CurrencyInfo.GetCurrencyInfo then
		return CurrencyQuantityFromSnapshot(currencyId), nil
	end
	local ok, info = pcall(C_CurrencyInfo.GetCurrencyInfo, currencyId)
	if not ok or type(info) ~= "table" then
		return CurrencyQuantityFromSnapshot(currencyId), nil
	end
	local qty = CurrencyQuantityFromInfo(info)
	if qty == nil then
		qty = CurrencyQuantityFromSnapshot(currencyId)
	end
	return qty, info
end
