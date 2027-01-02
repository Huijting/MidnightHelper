local _, ns = ...

--[[
	Midnight Helper — every command, in the addon itself.

	Rob, 6 Aug: "hebben wij in de addon een pagina waar al die commando's staan?"
	The Tools room had five cards. An audit that morning found 22 user-facing
	commands documented nowhere — not on the CurseForge page, not in the addon.
	`/mh delves` is your run history, `/mh crests` the crest guide, `/mh codex` the
	whole reference; people were installing this and never learning half of it
	existed.

	WHY HERE AND NOT ON THE STORE PAGE. A markdown table on CurseForge is read once
	and then goes stale, silently. This week alone three promises had to be
	corrected that lived exactly there — Alt+M, the WaypointUI stand-down, and an
	interrupt feature that cannot work. A list inside the addon sits where the
	player already is, and this one is generated from a table rather than typed
	twice, so it cannot drift from the code.

	SINGLE SOURCE. `ns.MH_COMMANDS` below is the only list. The CurseForge page now
	names a handful and points here for the rest, instead of duplicating it.

	⚠️ EVERY ENTRY IS VERIFIED. tools/lint_addon.py checks that each `cmd` here is
	routed somewhere in the addon; a command that stops existing fails the build
	rather than quietly lying to a player. Deliberately absent: developer probes
	(`/mh auradump`, `/mh eventspy`, `/mh raretest`, the `save`/`probe` variants)
	and anything not yet seen working.

	Descriptions are English and Dutch. The other five languages fall back to enUS,
	which is the documented behaviour and beats a machine-translated command list —
	same call as the Prey codex article on 27 July.
]]

local function L(key)
	return (ns.L and ns:L(key)) or key
end
local function SF(name)
	return (ns.MHScalableFont and ns.MHScalableFont(name)) or name
end

--- 🔴 EVERY ROUTED COMMAND THAT IS NOT IN THE LIST BELOW, AND WHY THAT IS FINE.
---
--- The comment inside `MH_COMMANDS` diagnosed this exactly on 18 Aug: check [10] asks
--- whether every listed command is routed, "nobody asked the mirror question". Nine
--- features were added by hand that day and the mirror check was never built — so it
--- decayed again within two weeks. 149 routed names then, 171 now, five more players
--- could not find. A manual fix to a recurring drift buys you one fortnight.
---
--- This set is what makes the mirror check possible (lint [16]): anything routed and
--- neither listed nor named here is a NEW command nobody classified. Adding a command
--- now forces the question "is a player meant to find this?", which is the forcing
--- function that was missing.
---
--- ⚠️ It holds TWO kinds of thing, and the name says so rather than pretending they are
--- one. Most are developer probes (`auradump`, `eventspy`, `tierscan`) that would only
--- clutter a player's search. The rest are ALIASES of commands already listed under
--- their primary name — `consready` is `/mh ready`, `groupbuffs` is `/mh gbuffs`.
---
--- 🔴 AND THAT SECOND KIND CAN HIDE A REAL FEATURE, MEASURED 2 SEP 2026. This sentence used
--- to end with "`poisons` is `/mh poison`" — but `poison` was in this set too, so it called a
--- command an alias of something that was itself listed nowhere. Circular, and the effect was
--- that Valeera's poison advice could not be found by anybody. Rob asked "is there any Valeera
--- advice for poisons and curios, anywhere?" — the honest answer was that it existed and was
--- invisible.
--- 📌 So when you park a name here as "just an alias", check that its primary is actually in
--- MH_COMMANDS.
---
--- ⚠️ THAT EVENING THE SAME LOOP TURNED UP A SECOND TIME, in the text rather than the list:
--- the advisor's "no ranking this season" line told the player to run `/mh curios`, and
--- `/mh curios` opened the advisor. Rob had it on screen. Both are fixed the same way — a
--- name must lead somewhere that knows something — and it is worth expecting a third.
---
--- `/mh poisons` is an alias of `/mh curios` since 2 sep (Rob's call): the poison slot is
--- simply one of the companion's choice slots, and one screen reads all of them from the tree.
ns.MH_UNLISTED_ON_PURPOSE = {
	"travel", "anchor", "api12", "atal", "auradump", "aurainst", "auras", "bars", "boardall",
	"bonusroll", "bossshare", "campaign", "capture", "chunklog", "chunks", "clearroute",
	"dundun", "sniff", "sniff dump", "sniff clear", "sniff quiet", "pet", "pet test", "pet sounds",
	"codexkeys", "colours", "companion", "consready", "coord", "crest", "crestfind", "crestscan",
	"curio", "hexmasks", "curiodebug", "curscan", "death", "debug", "delve", "durability", "durability test", "delveexit", "delvescan", "dispellog",
	"dispelprobe", "dispelsound", "dispeltest", "editmode", "ej", "enchants", "encounters", "events",
	"eventspy", "fastmark", "finditem", "flightpins", "glow", "groupbuffs", "groupmap", "guide",
	"handbook", "hazard", "here", "instance", "item", "keybinds", "kickprobe", "kp",
	"livetips", "lock", "lust", "lust test", "brez", "brez test", "macrocheck", "mapprobe", "mech", "mechanics", "model", "moxie", "mplus", "padkeys",
	"partytarget", "partytest", "howtoplay", "playcards", "playkeys", "poison", "poisons", "portal", "portals", "potionkeys", "prey",
	"profadvice", "profguide", "profids", "profweekly", "ptr", "questdiff", "questgate", "questscan", "range", "smcicons", "bossdiff",
	"zonegate", "travelwhy", "travel", "questsnap",
	"season show", -- 30 Dec 2026: test of the "Before Season 3 starts" card (SeasonTransition.lua)
	"rarecapture", "rarehint", "rarequests", "rarescan", "raretest", "readyall",
	"craft", "readyboard", "readycheck", "readytest", "readytoggle", "resetdebug", "ritualspy",
	"roleset", "route", "sba", "simc", "setline", "shards", "shardtest", "shots", "showdown",
	"socket", "souls", "spell", "stat", "stop", "surges", "survey why", "survey popup", "camera on", "camera off", "maxlevel", "maxlevel popup", "classquest", "classquest go", "camp", "legacy", "blesstip", "blesstip on", "blesstip off", "blesstip reset", "sparkle", "sparkle on", "sparkle off", "rest", "rest go", "fireworks", "fireworks test", "fireworks on", "fireworks off", "calm", "survival", "tier", "tierread", "tierscan", "tips", "uinames", "aggro", "threat", "group", "grouptab", "keyblock", "block why", "block place", "block go", "block undo", "block slots", "block restore", "block look", "block layout", "block update", "block export", "achlist why",
	"presses why", "presses on", "presses off", "presses reset",
	"proctest", -- 30 Dec 2026: measurement for a proc sign (ForeverProcProbe.lua, Forever only, off by default)
	-- 2 Jan 2027: the proc icon (ForeverProc.lua, Forever only); the switch and the place button are in Quiet helpers.
	"proc", "proc on", "proc off", "proc move", "proc reset",
	"food", -- 30 Dec 2026: diagnosis of the "eat something, more XP" tip (ForeverFoodXP.lua, Forever only)
	"scrolls", -- 30 Dec 2026: diagnosis of the mage's scroll button (ForeverProfGuide.lua, Forever only)
	"blockicons", -- 4 Dec 2026: diagnosis of the empty block squares in a form/stance (ForeverBlock.lua IconRule)
	"xmas", "xmas test", -- 20 Dec 2026: diagnosis + test of the winter coat and New Year countdown (WinterTheme.lua)
	"backup test", -- 30 Dec 2026: the "your keys or macros are gone" window with one made-up macro (SettingsBackup.lua)
		"barspec", -- 21 Dec 2026: measurement of empty bars after a load on the second talent set (ForeverBarsProbe.lua)
	"enchants names", -- 23 Dec 2026: names and item ids the shopping list searches with (RaidShoppingList.lua)
	"gold why", -- 31 Dec 2026: what counted for gold per hour, and why (GoldRate.lua)
	"infobar why", -- 23 Dec 2026: per part of the info bar what it shows, or why nothing (InfoBar.lua)
	"twinmap", -- 23 Dec 2026: diagnosis of what goes to Twinmap's second screen (ForeverTwinmap.lua)
	"howtolinks", -- 5 Dec 2026: diagnosis of the spell links on How you play (ForeverHowToPlay.lua LinkSpells)
	"switchoff", -- 13 Dec 2026: diagnosis of the right-click "Switch this off" on cards (SwitchOffMenu.lua)
	"healbtn", -- 4 Dec 2026: diagnosis of the Forever Druid's secure C-heal button (ForeverBlock.lua HealButton)
	"formbuff", -- 23 Dec 2026: diagnosis of the Druid's buff keys from an animal form (ForeverBlock.lua FormBuffBody)
	"mark friends", "mark friend", "tp why", "klikken", "klikken blizz",
	"toast", "twins", "unlearned", "vignettes", "wb", "whatis", "wiki", "worldboss",
	-- 5 Nov 2026: measuring the WoW Forever spellbook for the key block (SpellbookDump.lua).
	"spellbook",
	-- 21 Nov 2026: Waylaid Crates diagnosis (ForeverCrates.lua, Forever only).
	"crates", "crates test", "crates on", "crates off",
	-- 28 Nov 2026: Craftsman's Writs diagnosis (ForeverWrits.lua, Forever only); the switch is in Quiet helpers.
	"writs", "writs test", "writs on", "writs off",
	-- 11 Dec 2026: the threat meter (ForeverThreat.lua, Forever only); the switch is in Quiet helpers.
	"threat show", "threat on", "threat off",
	-- 11 Dec 2026: the pull light (ForeverPull.lua, Forever only); the switch is in Quiet helpers.
	"pull", "pull test", "pull on", "pull off",
	-- 16 Dec 2026: the distance band and the shield bar (ForeverRange.lua, ForeverShield.lua, Forever only).
	"distance", "distance test", "distance on", "distance off", "distance reset", "distance items", "shield", "shield test", "shield on", "shield off",
	-- 16 Dec 2026: the guided tour (Tour.lua, ForeverTour.lua); "tour" itself players start from the "? Tour" button.
	"tour check", "tour reset", -- (/mh tour itself is listed above)
	-- 11 Dec 2026: "I have 30 minutes" (ForeverTime.lua, Forever only); players open it from the overview's Tools list.
	"time check",
	-- 11 Dec 2026: welcome back after 2+ hours (ForeverWelcomeBack.lua, Forever only); the switch is in Quiet helpers.
	"welcome", "welcome show", "welcome on", "welcome off",
	-- 11 Dec 2026: stuck on a quest (ForeverStuck.lua, Forever only); players open it from the overview's Tools list.
	"stuck", "stuck check", "stuck offer on", "stuck offer off",
	-- 1 Dec 2026: your own gathering spots (ForeverGatherSpots.lua, Forever only); the switch is in Quiet helpers.
	"gather", "gather on", "gather off", "gather clear", "gather route herb", "gather route ore", "gather stop",
	-- 21 Nov 2026: per-character keys (ForeverCharKey.lua, Forever only).
	"charkey",
	-- 23 Nov 2026: QuestieDB measurement (ForeverQuestieDB.lua, Forever only; Rob: "quest a").
	"questiedb", "questiedb here", "questiedb why",
	-- 6 Dec 2026: the "next zone" tip's diagnosis (ForeverZoneTip.lua, Forever only).
	"zonetip", "zonetip test",
	-- 31 Dec 2026: the page "Level 60, now what?" (ForeverLevel60.lua, Forever only): its diagnosis.
	"level60", "level60 reset", "level60 test",
	-- 23 Nov 2026: upgrades in Do this now (ForeverWear.lua, Forever only; Rob: "Ja, doe maar OR-B.").
	"wear", "wear why", "wear reset",
	-- 27 Nov 2026: one window at a time (WindowStack.lua): the report and the switch (also in Settings).
	"windows", "windows several",
	-- 8 Dec 2026: MH's own error log (ErrorLog.lua), a diagnosis; players get the errors through /mh report.
	"errors", "errors test", "errors clear",
	-- 8 Dec 2026: do the key block's keys still press the block (KeyBlock.lua CheckKeys).
	"block check", "block check test",
	-- 10 Dec 2026: the best potion/bandage/healthstone on its fixed key-block place (KeyBlock.lua, Forever only).
	"block potion",
	-- 23 Nov 2026: layer measurement (ForeverLayer.lua, Forever only; layer option A, step 1).
	"layer", "layer clear",
	-- 21 Nov 2026: renown measurement (AltOverview.lua).
	"renown",
	-- 21 Nov 2026: next talent point diagnosis (ForeverTalentNext.lua, Forever only).
	"talent", "talent glow", "talent glow test", "talent card", "talent card test",
	-- 21 Nov 2026: Smart Buff diagnosis (ForeverSmartBuff.lua, Forever only).
	"smartbuff", "smartbuff on", "smartbuff off",
	-- 12 Nov 2026 (Rob: "Ja, haal hem weg"): our own number check, out of the player list.
	"selftest",
	-- 12 Nov 2026: Forever group panel diagnosis (ForeverPartyPanel.lua).
	"partytargets check",
	-- 18 Nov 2026: Forever currency/reputation measurement (ForeverLegacy.lua).
	"repprobe",
	-- 26 Nov 2026: the walk recorder for the Undercity paths (ForeverTravel.lua, step 4): a measurement tool, for Rob.
	"walkrec", "walkrec on", "walkrec off", "walkrec clear",
	-- 26 Nov 2026: the after-death window's diagnosis and test (ForeverTravel.lua); the switch is in Quiet helpers.
	"ghost", "ghost why", "ghost test",
	-- 30 Dec 2026: Hardcore realms, diagnosis and test (ForeverHardcore.lua).
	"hardcore", "hardcore test", "hardcore test self",
	-- 6 Dec 2026: the flight countdown's diagnosis and test (ForeverFlightTimer.lua); the switch is in Quiet helpers.
	"flighttimer", "flighttimer test", "flighttimer stop", "flighttimer force on", "flighttimer force off",
	-- 6 Dec 2026: the mail envelope's diagnosis and test (ForeverVendors.lua).
	"mail", "mail test", "mail stop",
	-- 28 Nov 2026: the order panel's diagnosis and its lock (ForeverHowToPlay.lua); /mh order itself is listed.
	"order why", "order lock", "order unlock", "order auto",
	-- 29 Nov 2026: can the client read your health in a fight (the low-health line, step 2)?
	"order hp",
	-- 28 Dec 2026: the loot roll verdict's diagnosis and test (ForeverLootRoll.lua); the switch is in Quiet helpers.
	"roll", "roll test", "roll on", "roll off",
}

--- Grouped so it can be scanned, not alphabetical so it can be searched. Someone
--- looking for "what can this thing do in a dungeon" reads a heading, not a C.
--- Is this command row meant for this player? `needsMF` rows only when MF Nameplates is loaded (NameplateColors.lua).
--- Used by the command list below and by NavSearch, so the two always agree.
function ns.CommandItemShown(item)
	-- 12 Nov 2026: a row for one game only (`foreverOnly`), e.g. /mh donow.
	if item and item.foreverOnly and not ns.IS_FOREVER then
		return false
	end
	-- 26 Nov 2026 (Rob: "3 ja"): and a Midnight-only row is not shown in Forever.
	if item and item.midnightOnly and ns.IS_FOREVER then
		return false
	end
	if item and item.needsMF then
		return ns.NameplateColorsAvailable ~= nil and ns.NameplateColorsAvailable() == true
	end
	return true
end

ns.MH_COMMANDS = {
	--- ⚠️ NINE SHIPPED FEATURES WERE MISSING FROM THIS LIST, 18 aug 2026.
	---
	--- Lint check [10] asks whether every command in this file is routed, and the
	--- answer has always been yes. Nobody asked the mirror question. `/mh setup` —
	--- the onboarding command the CurseForge page leads with — has never appeared
	--- here, and neither have `/mh bar` or `/mh fps`, which that page also lists.
	--- Five more arrived in the last two days and went straight past it.
	---
	--- The measurement: 149 routed names against 44 listed. Most of the gap is dev
	--- probes (`auradump`, `eventspy`, `rarescan`) which correctly stay out. These
	--- nine are the ones a player is meant to find, and could not.
	--- 19 Dec 2026 (Rob via Sparring 19-12: "we moeten het kunnen vinden, natuurlijk, als ik het in de zoekbalk zet"):
	--- `words` = what a player types for this window, also without spaces ("whatsnew"). Both search bars read it
	--- (NavSearch.lua for Midnight, ForeverOverview.lua SearchRows for Forever: the Forever bar never saw NavSearch's
	--- CMD_KEYWORDS). English only on purpose: the label is the translated description, so the player's own language
	--- is already searchable through it; no new translations are made up here.
	{ headKey = "CMDLIST_GRP_MAIN", items = {
		{ cmd = "/mh", descKey = "CMDLIST_MAIN", words = "main window home start menu open addon" },
		{ cmd = "/mh setup", descKey = "CMDLIST_SETUP" },
		{ cmd = "/mh codex", descKey = "CMDLIST_CODEX" },
		-- 4.1.0: the "How you play" card for every spec (also the gold button in the search bar).
		{ cmd = "/mh play", descKey = "CMDLIST_PLAY", words = "how to play howtoplay rotation class guide spec playcard" },
		-- 27 Sep 2026: the floor plan of the dungeon or raid you are in (Rob, after Cisca lost her group).
		{ cmd = "/mh map", descKey = "CMDLIST_MAP" },
		-- 10 Sep 2026 (Spec 33 §2b): the Macros tab had no command, and NavSearch indexes this
		-- table - so without this row "macros" found the tab by its name only.
		{ cmd = "/mh macros", descKey = "CMDLIST_MACROS", words = "macro macros macrolist handy macros" },
		{ cmd = "/mh settings", descKey = "CMDLIST_SETTINGS", words = "settings options config configuration preferences" },
		-- 12 Dec 2026 (checkup M4): the unknown-command line points here.
		{ cmd = "/mh help", descKey = "CMDLIST_HELP", words = "help commands command list slash commandlist" },
		{ cmd = "/mh faq", descKey = "CMDLIST_FAQ", words = "faq questions question answers problem howto" }, -- 12 Dec 2026: the Questions tab (Modules/Faq.lua)
		-- 16 Dec 2026: the guided tour of the window (Tour.lua; Forever: ForeverTour.lua, also on "? Tour").
		{ cmd = "/mh tour", descKey = "CMDLIST_TOUR", words = "tour tutorial walkthrough intro introduction explain window" },
		-- 12 Nov 2026: every MH element on screen with a "drag me" box (MoveMode.lua).
		{ cmd = "/mh move", descKey = "CMDLIST_MOVE", words = "move drag position unlock layout place frames" },
		-- 12 Nov 2026, WoW Forever: "Do this now" (ForeverDoNow.lua).
		{ cmd = "/mh donow", descKey = "CMDLIST_DONOW", foreverOnly = true, words = "do this now donow next todo what now nextstep advice" },
		-- 28 Nov 2026, WoW Forever: the small order panel (ForeverHowToPlay.lua).
		{ cmd = "/mh order", descKey = "CMDLIST_ORDER", foreverOnly = true, words = "order rotation priority what to press next spell nextspell" },
		-- 17 Nov 2026, WoW Forever: the overview (ForeverOverview.lua) — also what /mh and Alt+M open there.
		{ cmd = "/mh overview", descKey = "CMDLIST_OVERVIEW", foreverOnly = true, words = "overview main window home hub start" },
		-- 12 Nov 2026: "New in this version: your choice" (NewChoices.lua).
		{ cmd = "/mh new", descKey = "CMDLIST_NEW", words = "new whatsnew what's new choices update features" },
		-- 12 Nov 2026, WoW Forever: "Your characters" (ForeverChars.lua).
		{ cmd = "/mh alts", descKey = "CMDLIST_ALTS", foreverOnly = true, words = "alts alt characters chars twinks toons altoverview" },
		-- 26 Nov 2026, WoW Forever: heals on a click on DandersFrames (ForeverClickCast.lua).
		{ cmd = "/mh clickheal", descKey = "CMDLIST_CLICKHEAL", foreverOnly = true, words = "click heal clickcast click-cast mouseover healer dandersframes" },
		-- 26 Nov 2026, both games: which click heals what, as a big card (ClickCard.lua).
		{ cmd = "/mh clickcard", descKey = "CMDLIST_CLICKCARD", words = "click card clickcast mouse buttons heal" },
		-- 26 Nov 2026, WoW Forever: the rare-in-sight window (ForeverRares.lua).
		{ cmd = "/mh rares", descKey = "CMDLIST_RARES", foreverOnly = true, words = "rare rares elite silver dragon rarespawn named" },
		{ cmd = "/mh mouse", descKey = "CMDLIST_MOUSE", words = "mouse cursor ring circle find pointer" },
		-- 21 Oct 2026: one door to all keybind help (KeysHub.lua). NavSearch indexes this table, so "keys",
		-- "keybinds" and the window's own name find it from the search bar.
		{ cmd = "/mh mykeys", descKey = "CMDLIST_MYKEYS", words = "keys keybind keybinds keybinding hotkeys binds keyboard" },
		-- 5 Nov 2026: "I have 20 minutes: what fits?" (TimePlan.lua).
		{ cmd = "/mh time", descKey = "CMDLIST_TIME" },
		{ cmd = "/mh apply", descKey = "CMDLIST_APPLY", words = "keybinds set keys layout bind undo" },
		-- 4 Oct 2026: the fixed key block, as a picture (KeyBlock.lua).
		{ cmd = "/mh block", descKey = "CMDLIST_BLOCK", words = "keyblock key block keyboard layout actionbar action bar" },
		{ cmd = "/mh backup", descKey = "CMDLIST_BACKUP", words = "backup keys keybinds bindings macros lost gone restore" },
		-- 8 Nov 2026: what the colours on your MF Nameplates mean (NameplateColors.lua).
		-- needsMF: only listed (here and in the search bar) when MF Nameplates is loaded (Rob, 8 Nov 2026: "verberg het
		-- die optie daar ook maar voor mensen zonder die MF nameplates").
		{ cmd = "/mh colors", descKey = "CMDLIST_COLORS", needsMF = true, words = "colors colours nameplate colours legend mf nameplates" },
		-- 9 Oct 2026: which spells you press most, on which key (KeyPresses.lua).
		{ cmd = "/mh presses", descKey = "CMDLIST_PRESSES", words = "presses most used spells usage count" },
		{ cmd = "/mh changelog", descKey = "CMDLIST_CHANGELOG", words = "changelog changes patchnotes patch notes version whatsnew" },
		{ cmd = "/mh lang", descKey = "CMDLIST_LANG", words = "language lang locale translation switch" },
		-- Both carry NavSearch keyword blocks ("community help support invite chat
		-- server", "help translate localisation language") that could never match,
		-- because NavSearch indexes this table and nothing else. Typing "discord" into
		-- our own search box found nothing while the invite sat one command away.
		{ cmd = "/mh discord", descKey = "CMDLIST_DISCORD" },
		{ cmd = "/mh translate", descKey = "CMDLIST_TRANSLATE" },
		-- Sits with the other two on purpose: this is the third door out of the addon,
		-- and the only one a player uses when something is WRONG rather than missing.
		{ cmd = "/mh report", descKey = "CMDLIST_REPORT", words = "report bug bugreport error lua error problem" },
		-- /mh selftest (Selftest.lua) is NOT listed since 12 Nov 2026 (Rob: "Ja, haal hem weg"): it is our test tool,
		-- not something players use. It still works; it sits in MH_UNLISTED_ON_PURPOSE. CMDLIST_SELFTEST is kept.
		-- 11 Nov 2026 (step d): the upgrade-you-just-picked-up notice's switch (PickupUpgrade.lua).
		{ cmd = "/mh pickup", descKey = "CMDLIST_PICKUP", words = "pickup upgrade loot notice better item popup" },
		-- 1 Oct 2026: the two-minute survey on midnighthelper.com (SurveyInvite.lua).
		{ cmd = "/mh survey", descKey = "CMDLIST_SURVEY", words = "survey questionnaire feedback poll opinion" },
		-- 25 Nov 2026: which of your other characters can use a recipe or ingredient, in its tooltip (AltProfTip.lua).
		{ cmd = "/mh alttip", descKey = "CMDLIST_ALTTIP", words = "alt tooltip recipe ingredient profession alts reagent" },
		-- 16 Nov 2026: "Camera further away" (CameraZoom.lua); on/off are listed in its description.
		{ cmd = "/mh camera", descKey = "CMDLIST_CAMERA", words = "camera zoom distance further away view" },
		-- 19 Nov 2026: thank a stranger for a buff with the game's emote (ThanksBuff.lua).
		{ cmd = "/mh thanks", descKey = "CMDLIST_THANKS", words = "thanks thank buff emote stranger" },
	} },
	{ headKey = "CMDLIST_GRP_WEEK", items = {
		{ cmd = "/mh milestones", descKey = "CMDLIST_MILESTONES" },
		-- 15 Oct 2026: old raids you can solo for a mount, with this week's lockouts (MountRun.lua).
		{ cmd = "/mh mountrun", descKey = "CMDLIST_MOUNTRUN" },
		-- 5 Oct 2026 (survey #16): every Midnight achievement you still miss (MidnightAchList.lua).
		{ cmd = "/mh achlist", descKey = "CMDLIST_ACHLIST" },
		-- 🔴 `/mh season stats`, NOT `/mh season`. This row promised "Season stats for
		-- this character" and pointed at the developer diagnostic, which prints the
		-- season-transition checklist with its raw ids and ends by telling the reader to
		-- verify each resolved name. Rob searched for "stats", took what the list
		-- offered, and got that (27 aug). The bare command still works; it is simply not
		-- advertised, the same as /mh glow and /mh dispeltest.
		{ cmd = "/mh season stats", descKey = "CMDLIST_SEASON" },
		{ cmd = "/mh delves", descKey = "CMDLIST_DELVES" },
		{ cmd = "/mh scorecard", descKey = "CMDLIST_SCORECARD" },
	} },
	{ headKey = "CMDLIST_GRP_GEAR", items = {
		{ cmd = "/mh tracks", descKey = "CMDLIST_TRACKS" },
		{ cmd = "/mh loot", descKey = "CMDLIST_LOOT" },
		{ cmd = "/mh enchant", descKey = "CMDLIST_ENCHANT", words = "enchant enchants missing enchantment gear check" },
		{ cmd = "/mh stats", descKey = "CMDLIST_STATS" },
		{ cmd = "/mh pawn", descKey = "CMDLIST_PAWN" },
		-- 28 Sep 2026: gear + bags as text for the Midnight Helper Armory website (GearExport.lua).
		-- In this table so NavSearch finds it too (NavSearch.lua:609 walks MH_COMMANDS).
		{ cmd = "/mh export", descKey = "CMDLIST_EXPORT" },
		-- 30 Sep 2026: SimulationCraft input for Raidbots Top Gear (SimcExport.lua).
		{ cmd = "/mh raidbots", descKey = "CMDLIST_RAIDBOTS" },
		{ cmd = "/mh bagarrows", descKey = "CMDLIST_BAGARROWS" },
	} },
	{ headKey = "CMDLIST_GRP_GROUP", items = {
		{ cmd = "/mh partytargets", descKey = "CMDLIST_PARTYTARGETS", words = "party panel group frames partyframes dispel debuff" },
		{ cmd = "/mh mark", descKey = "CMDLIST_MARK", words = "mark markers raid target skull fastmark world marker" },
		-- 10 Oct 2026: your own marker for the friend button (FriendMarks.lua).
		{ cmd = "/mh mark me", descKey = "CMDLIST_MARK_ME", words = "own marker friend star icon symbol" },
		{ cmd = "/mh ready", descKey = "CMDLIST_READY" },
		{ cmd = "/mh gbuffs", descKey = "CMDLIST_GBUFFS" },
		{ cmd = "/mh pullsummary", descKey = "CMDLIST_PULLSUMMARY" },
		{ cmd = "/mh kicks", descKey = "CMDLIST_KICKS" },
		{ cmd = "/mh healcds", descKey = "CMDLIST_HEALCDS" },
		{ cmd = "/mh dispel", descKey = "CMDLIST_DISPEL" },
		{ cmd = "/mh prompt", descKey = "CMDLIST_PROMPT" },
		{ cmd = "/mh prompt sound", descKey = "CMDLIST_PROMPT_SOUND" },
	} },
	{ headKey = "CMDLIST_GRP_CONTENT", items = {
		{ cmd = "/mh coach", descKey = "CMDLIST_COACH" },
		{ cmd = "/mh bosswin", descKey = "CMDLIST_BOSSWIN" },
		{ cmd = "/mh ritualboss", descKey = "CMDLIST_RITUALBOSS" },
		-- 2 sep: `/mh curio` en `/mh curios` doen nu hetzelfde (de adviseur). Alleen de
		-- meervoudsvorm staat hier; `curio` is de alias en staat in de set hierboven.
		{ cmd = "/mh curios", descKey = "CMDLIST_CURIOS" },
		{ cmd = "/mh curioinfo", descKey = "CMDLIST_CURIOINFO" },
		{ cmd = "/mh gifts", descKey = "CMDLIST_GIFTS" },
		{ cmd = "/mh hexmask", descKey = "CMDLIST_HEXMASK" },
		{ cmd = "/mh labsplits", descKey = "CMDLIST_LABSPLITS" },
		{ cmd = "/mh gear", descKey = "CMDLIST_GEAR" },
		{ cmd = "/mh news", descKey = "CMDLIST_NEWS" },
		{ cmd = "/mh bosscard", descKey = "CMDLIST_BOSSCARD" },
		{ cmd = "/mh roomcard", descKey = "CMDLIST_ROOMCARD" },
		{ cmd = "/mh hazards", descKey = "CMDLIST_HAZARDS" },
		{ cmd = "/mh keys", descKey = "CMDLIST_KEYS" },
		{ cmd = "/mh board", descKey = "CMDLIST_BOARD", words = "board readyboard consumables flask food buffs" },
		{ cmd = "/mh items", descKey = "CMDLIST_ITEMS" },
		{ cmd = "/mh surge", descKey = "CMDLIST_SURGE" },
	} },
	{ headKey = "CMDLIST_GRP_ROUTE", items = {
		{ cmd = "/mh arrow", descKey = "CMDLIST_ARROW", words = "arrow route waypoint direction navigation tomtom" },
		-- 15 Oct 2026: is the game writing the combat log? (CombatLogLamp.lua)
		{ cmd = "/mh combatlog", descKey = "CMDLIST_COMBATLOG" },
		{ cmd = "/mh arrowsize", descKey = "CMDLIST_ARROWSIZE", words = "bigger smaller resize scale route" },
		{ cmd = "/mh fp", descKey = "CMDLIST_FP" },
		{ cmd = "/mh course", descKey = "CMDLIST_COURSE" },
		{ cmd = "/mh academy", descKey = "CMDLIST_ACADEMY" },
		{ cmd = "/mh craftshop", descKey = "CMDLIST_CRAFTSHOP" },
		{ cmd = "/mh keypad", descKey = "CMDLIST_KEYPAD" },
		{ cmd = "/mh valeera", descKey = "CMDLIST_VALEERA" },
		-- 2 sep: `/mh poisons` is een alias van `/mh curios` geworden en staat daarom
		-- niet meer los in de lijst. Het stond hier bij de ROUTE-groep, wat het sowieso
		-- niet was. Beide namen staan nu in MH_UNLISTED_ON_PURPOSE.
		{ cmd = "/mh goto", descKey = "CMDLIST_GOTO", words = "waypoint coordinates coords way point arrow" },
		{ cmd = "/mh clear", descKey = "CMDLIST_CLEAR", words = "stop route remove arrow waypoint cancel" },
		{ cmd = "/mh skip", descKey = "CMDLIST_SKIP", words = "next target route step jump over" },
		{ cmd = "/mh plan", descKey = "CMDLIST_PLAN" },
		{ cmd = "/mh zone", descKey = "CMDLIST_ZONE" },
	} },
	{ headKey = "CMDLIST_GRP_LOOK", items = {
		{ cmd = "/mh size", descKey = "CMDLIST_SIZE", words = "window bigger smaller scale resize" },
		{ cmd = "/mh framesize", descKey = "CMDLIST_FRAMESIZE", words = "window bigger smaller scale resize" },
		{ cmd = "/mh panelreset", descKey = "CMDLIST_PANELRESET", words = "side panel back position reset lost" },
		{ cmd = "/mh bar", descKey = "CMDLIST_BAR", words = "quickbar quick toolbar buttons" },
		-- 23 Dec 2026: the info bar (InfoBar.lua).
		{ cmd = "/mh infobar", descKey = "CMDLIST_INFOBAR", words = "info bar infobar databar level xp gold bags durability coordinates fps ping" },
		-- 31 Dec 2026: gold per hour, both games (GoldRate.lua).
		{ cmd = "/mh gold", descKey = "GOLDRATE_DESC", words = "gold per hour goldperhour gph money farm farming income earn stopwatch timer" },
		{ cmd = "/mh fps", descKey = "CMDLIST_FPS", words = "framerate frames lag performance graphics slow" },
	} },
	--- Lookup tools rather than features: they answer a question about your own
	--- character and change nothing. Grouped apart so the list above stays "what
	--- this addon does" and this stays "what you can ask it".
	{ headKey = "CMDLIST_GRP_LOOKUP", items = {
		{ cmd = "/mh binds", descKey = "CMDLIST_BINDS" },
		{ cmd = "/mh ach", descKey = "CMDLIST_ACH" },
		{ cmd = "/mh mount", descKey = "CMDLIST_MOUNTLOOKUP" },
		{ cmd = "/mh wishlist", descKey = "CMDLIST_WISHLIST" },
	} },
	--- ⚠️ MEASUREMENT, NOT FEATURES — and they were listed as features until 18 aug.
	---
	--- Proposal item 3.2 named five: `/mh mbuff` was described as "toggle the missing
	--- buff reminder" and toggles nothing; `/mh trail` as "plan a way to get somewhere"
	--- while its own code says MEASUREMENT ONLY, not wired into the travel assistant.
	--- `/mh nodes`, `/mh weeklies` and `/mh folio` the same. `/mh crests` is a sixth
	--- nobody had counted.
	---
	--- Moved rather than deleted, on Rob's call and for a reason I had not weighed:
	--- this list is also how a later session discovers what exists. Deleting them
	--- means re-inventing them in three weeks. A labelled section keeps them findable
	--- and stops the false promise, which was the actual complaint.
	---
	--- ⚠️ The features these describe are NOT gone. `/mh mbuff`'s reminder is a
	--- Settings toggle (mh_missingBuff); only its debug print lives here. And `/mh
	--- trail` no longer sits beside `/mh plan` looking like two versions of one
	--- thing — plan is what trail promised.
	{ headKey = "CMDLIST_GRP_PROBE", items = {
		{ cmd = "/mh weeklies", descKey = "CMDLIST_WEEKLIES" },
		{ cmd = "/mh crests", descKey = "CMDLIST_CRESTS" },
		{ cmd = "/mh folio", descKey = "CMDLIST_FOLIO" },
		{ cmd = "/mh nodes", descKey = "CMDLIST_NODES" },
		{ cmd = "/mh trail", descKey = "CMDLIST_TRAIL" },
		{ cmd = "/mh mbuff", descKey = "CMDLIST_MBUFF", words = "missing buff reminder check" },
		{ cmd = "/mh quest", descKey = "CMDLIST_QUEST" },
		{ cmd = "/mh npc", descKey = "CMDLIST_NPC" },
		{ cmd = "/mh cleanup", descKey = "CMDLIST_CLEANUP", words = "clean saved data old measurements space" },
	} },
}

--- 26 Nov 2026 (Rob, in Forever: "heel veel commando's die we alleen maar kunnen gebruiken in de Midnight versie" → "3 ja"):
--- the listed commands that do nothing in WoW Forever. MEASURED per command (scratch cmd_games.py, same day): every ns
--- function its Core.lua branch calls is defined only in files that MidnightHelper_Camelot.toc does not load (e.g. /mh crests
--- -> DawncrestGuide.lua, /mh folio -> OmniumFolio.lua). Commands whose branch reaches a file Forever loads stay in both
--- (/mh enchant, /mh board, /mh partytargets, /mh play, /mh survey have a Forever version). /mh items lives in
--- DelveItemsPopup.lua (not in the Forever toc). A new Midnight-only command belongs here too.
local MIDNIGHT_ONLY = {
	"setup", "codex", "map", "time", "discord", "translate",
	"milestones", "mountrun", "achlist", "season stats", "delves", "scorecard",
	"tracks", "loot", "stats", "pawn", "export", "raidbots", "bagarrows",
	"ready", "gbuffs", "pullsummary", "kicks", "healcds", "dispel", "prompt", "prompt sound",
	"coach", "bosswin", "ritualboss", "curios", "curioinfo", "gifts", "hexmask", "labsplits", "gear", "news",
	"bosscard", "roomcard", "hazards", "keys", "items", "surge",
	"combatlog", "fp", "course", "academy", "craftshop", "keypad", "valeera", "plan", "zone",
	"binds", "ach", "mount", "wishlist",
	"weeklies", "crests", "folio", "nodes", "trail", "quest", "npc", "backup",
}
local midnightOnlySet = {}
for _, w in ipairs(MIDNIGHT_ONLY) do
	midnightOnlySet[w] = true
end
for _, group in ipairs(ns.MH_COMMANDS) do
	for _, item in ipairs(group.items) do
		local w = item.cmd and item.cmd:match("^/mh%s+(.+)$")
		if w and midnightOnlySet[w] then
			item.midnightOnly = true
		end
	end
end

--- 11 Dec 2026 (Rob in Forever: /mh time said "only in Midnight"): words whose Midnight version is listed above but that
--- ALSO have a Forever version of their own. In Forever they are not blocked when that handler is loaded; the listing
--- keeps the Midnight line (its text is about Midnight). Measured with scratch midonly.py: only "time" (ForeverTime.lua).
local FOREVER_VERSION = { time = "ForeverTimeSlash" }

--- 12 Dec 2026 (checkup F3): for a blocked word, the Forever command that does the nearest thing. Each one MEASURED in
--- Core.lua + MidnightHelper_Camelot.toc: mykeys -> ns.ShowKeysHub opens the Keys & macros tab in Forever (KeysHub.lua:120);
--- stuck (ForeverStuck.lua), geartip / questhint (ForeverQuestHint.lua), zonetip (ForeverZoneTip.lua), bosses
--- (ForeverDungeonGuide.lua), flighttimer (ForeverFlightTimer.lua). "map" has no Forever counterpart: left out on purpose.
local FOREVER_ALT = {
	keys = "/mh mykeys", quest = "/mh stuck", gear = "/mh geartip", zone = "/mh zonetip",
	bosscard = "/mh bosses", fp = "/mh flighttimer",
}

--- The Forever command to try instead of the Midnight-only `msg`, or nil.
function ns.ForeverAlternativeCommand(msg)
	local first = (msg or ""):lower():match("^(%S+)")
	return first and FOREVER_ALT[first] or nil
end

--- True when `msg` (what came after /mh) is one of those commands or starts with one ("crests save", "ach 123").
function ns.IsMidnightOnlyCommand(msg)
	local m = (msg or ""):lower()
	if m == "" then
		return false
	end
	local first = m:match("^(%S+)")
	local fv = first and FOREVER_VERSION[first]
	if fv and ns[fv] then
		return false
	end
	if midnightOnlySet[m] then
		return true
	end
	return first ~= nil and midnightOnlySet[first] == true
end

--- Render the list into a scrolling area under whatever came before it.
---
--- Its own ScrollFrame because module panels do not scroll — each page that needs
--- one builds it (Achievements.lua:2050, Changelog.lua:564). Forty rows will not
--- fit otherwise, and a list that silently ends at row twenty is worse than none.
--- @param opts table|nil  { flat = true, onHeight = function(h) } — no scroll box of its own: the rows go straight
---   into `panel` (which then is a page that scrolls as a whole), and onHeight hears the list's height. Rob, 6 Oct
---   2026: with two more cards above it, the list's own scroll box was squeezed to nothing ("ik kan eronder niets
---   meer lezen of doorscrollen").
function ns.BuildCommandList(panel, anchorTo, opts)
	if not panel or panel._mhCmdListBuilt then
		return
	end
	panel._mhCmdListBuilt = true
	local flat = opts and opts.flat

	local head = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	head:SetFontObject(SF("GameFontHighlightLarge"))
	head:SetPoint("TOPLEFT", anchorTo or panel, anchorTo and "BOTTOMLEFT" or "TOPLEFT", 0, -16)
	head:SetText(L("CMDLIST_TITLE"))

	local scroll, child
	if flat then
		child = CreateFrame("Frame", nil, panel)
		child:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -8)
	else
		scroll = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
		scroll:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -8)
		scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -30, 14)
		child = CreateFrame("Frame", nil, scroll)
	end
	-- ⚠️ WIDTH FIRST, BEFORE ANY TEXT IS MEASURED.
	--
	-- Rob, 6 Aug: while scrolling, the /mh mark row printed on top of the row above
	-- it and then corrected itself further down — repeatably. The cause was here:
	-- the child was created 1px wide and only sized at the END, so every
	-- GetStringHeight() below measured a wrapped string against the wrong width.
	-- Rows that wrap to two lines were given one line of space, and the overlap
	-- only resolved when scrolling forced a real layout pass.
	--
	-- Sizing the child first means the wrap width is true at measure time, which is
	-- the only moment the height is asked for.
	local function ListWidth()
		local w = (panel:GetWidth() or 400) - (flat and 14 or 44)
		return math.max(200, w)
	end
	child:SetSize(ListWidth(), 1)
	if scroll then
		scroll:SetScrollChild(child)
	end

	local y = 0
	child._mhRows = {}
	for _, group in ipairs(ns.MH_COMMANDS) do
		local gh = child:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		gh:SetFontObject(SF("GameFontNormal"))
		gh:SetPoint("TOPLEFT", child, "TOPLEFT", 2, y)
		gh:SetText(L(group.headKey))
		local c = ns.UI_COLORS and ns.UI_COLORS.header
		if c then
			gh:SetTextColor(c[1], c[2], c[3])
		end
		child._mhRows[#child._mhRows + 1] = { head = gh }
		y = y - 20

		for index, item in ipairs(group.items) do
			if not ns.CommandItemShown or ns.CommandItemShown(item) then
			local cmd = child:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
			cmd:SetFontObject(SF("GameFontHighlightSmall"))
			cmd:SetPoint("TOPLEFT", child, "TOPLEFT", 10, y)
			cmd:SetJustifyH("LEFT")
			cmd:SetWordWrap(true)
			-- Commands are not translated: they are typed literally.
			cmd:SetText("|cffffd100" .. item.cmd .. "|r")
			-- 12 dec 2026 (checkup M9): the column grows with a long command (120..200 px); longer still wraps, and the
			-- row height below counts the command too, so nothing overlaps.
			cmd:SetWidth(math.max(120, math.min(200, math.ceil((cmd:GetStringWidth() or 0) + 4))))

			local desc = child:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
			desc:SetFontObject(SF("GameFontHighlightSmall"))
			desc:SetPoint("TOPLEFT", cmd, "TOPRIGHT", 8, 0)
			desc:SetPoint("RIGHT", child, "RIGHT", -8, 0)
			desc:SetJustifyH("LEFT")
			desc:SetWordWrap(true)
			desc:SetTextColor(0.78, 0.8, 0.85)
			desc:SetText(L(item.descKey))

			child._mhRows[#child._mhRows + 1] = {
				cmd = cmd, desc = desc, last = (index == #group.items),
			}
			y = y - math.max(16, (desc:GetStringHeight() or 14) + 4, (cmd:GetStringHeight() or 14) + 4)
			end -- CommandItemShown
		end
		y = y - 8
	end
	child:SetHeight(math.abs(y) + 10)
	local function Told(h)
		if opts and opts.onHeight then
			-- the head and its gap above the rows count too
			pcall(opts.onHeight, h + 16 + (head:GetStringHeight() or 20) + 8)
		end
	end
	Told(math.abs(y) + 10)

	-- Second pass, one frame later. The width above is the panel's width AT BUILD
	-- TIME, and the panel can still be laying itself out — so a row that wraps
	-- differently once everything has settled would overlap again. Re-measuring
	-- costs nothing here and removes the whole class of fault rather than the one
	-- row Rob happened to see.
	if C_Timer and C_Timer.After then
		C_Timer.After(0, function()
			if not (child and child.SetHeight) then
				return
			end
			child:SetWidth(ListWidth())
			local yy = 0
			for _, row in ipairs(child._mhRows or {}) do
				-- ClearAllPoints first: SetPoint ADDS an anchor, so re-anchoring
				-- without clearing leaves the old one in place and the widget ends
				-- up pinned by both.
				if row.head then
					row.head:ClearAllPoints()
					row.head:SetPoint("TOPLEFT", child, "TOPLEFT", 2, yy)
					yy = yy - 20
				else
					row.cmd:ClearAllPoints()
					row.cmd:SetPoint("TOPLEFT", child, "TOPLEFT", 10, yy)
					yy = yy - math.max(16, (row.desc:GetStringHeight() or 14) + 4, (row.cmd:GetStringHeight() or 14) + 4)
					if row.last then
						yy = yy - 8
					end
				end
			end
			child:SetHeight(math.abs(yy) + 10)
			Told(math.abs(yy) + 10)
		end)
	end
end
