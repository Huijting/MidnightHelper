# Rechtsklik → "zet dit uit": lijst van alles wat MH zelf op het scherm zet (13 dec 2026)

⚠️ **RUWE EERSTE VERSIE** (mh-sweep, Haiku, alleen lezen; door Bouwchat 13-12 hier neergezet). Niet volledig:
veel "UNKNOWN", ForeverOverview FillQuietPage (~r.6011), de rest van `Modules/Travel/` en de secure-controle zijn niet
nagelopen. Elke regel opnieuw meten vóór je erop bouwt.

Opdracht (Sparring 13-12, Rob letterlijk: *"Uitzetten vanaf de melding zelf: uitzetten kan al via Settings, de
zoekbalk en de FAQ, maar niet vanaf een melding of kaart op je scherm. Het voorstel is daarom rechtsklik → "zet dit
uit". Bron: CurseForge-reactie, 11 dec. Is een goed idee om te bouwen"*). Bestaand idee: `docs/IDEEEN.md` r.~3286-3307.

| # | Wat | Bestand:regel | Midnight/Forever | Schakelaar | Secure/combat |
|---|---|---|---|---|---|
|1|Level-up sterren|LevelUpFireworks.lua:110,145,155|beide|SettingsDefs.lua:552-557; /mh fireworks on/off|?|
|2|"You are 90" popup|MaxLevelWelcome.lua:50,85-106|Midnight|?|?|
|3|New choices venster|NewChoices.lua:632,1131-1133,1155|beide|?|?|
|4|What's new / Changelog|Changelog.lua:1914,1950|beide|?|?|
|5|Upgrade in bags venster|PickupUpgrade.lua:230,475,533,540|beide|SettingsDefs.lua:192-208 pickupMode|nee|
|6|"Open this"-knop|Openables.lua:624,671|beide|SettingsDefs.lua:511-513|?|
|7|Forever class-quest-kaart|ForeverClassQuests.lua:4726,4868-4871|Forever|db.foreverCQWindow|?|
|8|Forever bazen-kaart|ForeverDungeonGuide.lua:1014,1136|Forever|db.foreverBossCard|?|
|9|Forever dreigingsmeter|ForeverThreat.lua:16|Forever|db.foreverThreat|?|
|10|Pull-lampje|ForeverPull.lua:55-56,341|Forever|db.foreverPull (standaard uit)|?|
|11|Welkom terug (2+ uur)|ForeverWelcomeBack.lua:167|Forever|Quiet helpers|?|
|12|Trainer-popup|ForeverTrainer.lua:2045,2101|Forever|?|?|
|13|Doe dit nu-kaart|ForeverDoNow.lua:1859|Forever|?|?|
|14|Grote rode alert|AccessibleAlerts.lua:60,111-123|beide|mh_accessAlert (standaard uit)|nee|
|15|Forever-waarschuwingen via alert|ForeverWarnings.lua:124,393,504; ForeverBlock.lua:1713; ForeverClassVendors.lua:453|Forever|? per waarschuwing|zoals 14|
|16|Toast|MidnightToast.lua:177,625-697|beide|mh_toasts, mh_toastBounty|?|
|17|Rare-toast|Rares.lua:3141|beide|SettingsDefs.lua:243-261|?|
|18|Shard-cap toast|ShardCapAlert.lua:91,118|beide|mh_shardCap|?|
|19|Delve-bounty toast|DelveItemsPopup.lua:478,497|beide|SettingsDefs.lua:299-306|?|
|20|Tank-pull samenvatting|TankPullSummary.lua:29,144,153|beide|db.tankPullSummary(Popup)|?|
|21|Retrospective / raid-winkel / Omnium toast|Retrospective.lua:473; RaidShoppingList.lua:1097; OmniumFolio.lua:117|beide|?|?|
|22|Hint-toast schat in de buurt|Achievements.lua:574,704-768|beide|GEEN gevonden|?|
|23|Korte notitie (BriefNotice)|BriefNotice.lua:132-150 (+ callers)|beide|RunScorecard.lua:17,87-93; LabyrinthSplits.lua:49|nee|
|24|Delve-bazenkaart|DelveBossCard.lua:210,522|beide|?|?|
|25|Delve-bazen-prompt|DelveCoach.lua:1788-1795|beide|?|?|
|26|Delve kluis-paneel/balken|Delves.lua:2694-2705|beide|?|?|
|27|Combat safety|CombatSafety.lua:114,412,422,642,742|beide|ui.combatSafety|nee|
|28|Action prompt-icoontjes|ActionPrompt.lua:123,501|beide|db.actionPrompt (standaard uit)|?|
|29|Klikkaart|ClickCard.lua:482,862,896|beide|?|nee|
|30|Terugkeer-haard venster|Travel/TravelRoute.lua:211,248,341|beide|?|**ja (SecureActionButtonTemplate)**|
|31|Forever tas-vol venster|ForeverBagFull.lua:641,674,845|Forever|/mh bagfull|?|
|32|Delve-items popup|DelveItemsPopup.lua:1039,1907|beide|?|**ja (SecureActionButtonTemplate)**|
|33|Auto-popup consumables|SettingsDefs.lua:267-271 mh_apConsumables|beide|schakelaar; module niet gevonden|?|
|34|Groei-tips|SettingsDefs.lua:277-286 (standaard uit)|beide|schakelaar; module niet gevonden|?|

**Wat er al is:** rechtsklik-menu alleen op kamerkaarten (RoomLauncher.lua:548-560, ShowCardMenu via
MenuUtil.CreateContextMenu r.408) en volgens IDEEEN de home-nudge (HomeDashboard.lua:541, niet nagekeken).
MenuUtil.CreateContextMenu ook in SettingsPage.lua:535 en DungeonBossWindow.lua:837. UIDropDownMenu (taint-risico,
docs/REVIEW_2026-07.md:73) in DelveCoach.lua:1117, DungeonBossWindow.lua:491, ProfessionGuided.lua:389, UI.lua:3649.
