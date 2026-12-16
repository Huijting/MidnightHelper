# RAIDCHECK Onyxia's Lair (map 249) - ronde B - 16 dec 2026

Ronde B, onafhankelijk (geen RAIDCHECK_*_A gelezen). Gecontroleerd: `ForeverRaidGuideData.lua` (r. 25-28, 46-101),
`enUS.lua` (FDG_ONY_*), achtergrond `C:\Users\RobHu\Tools\verhuizing\raids\onyxia_B.md` (10 dec).
Gamedata: Forever-DB2 build **1.60.1.71427** (GEMETEN 16 dec; de oude ronde B gebruikte 1.60.1.71346).
Wowhead-tooltips via `tools/gamedata.py`: zonder "cache" = vers opgehaald op 16 dec.

Labels: **GEMETEN** = zelf gezien in de genoemde bron, met datum. **AFGELEID** = beredeneerd.
Twee onafhankelijke bronnen = bevestigd.

## Oordeel per sleutel

| Sleutel | Oordeel | Bronnen / reden |
|---|---|---|
| FDG_ONY_INFO_AMULET | KLOPT | GEMETEN: Blizzard "Raids Now Live", https://news.blizzard.com/en-us/article/24320506 (9 dec): "Make sure the Drakefire Amulet is in your inventory. It does not need to be equipped". Geen blue post of hotfix over de amulet gezien (9-16 dec). Spelersthread https://us.forums.blizzard.com/en/wow/t/2451171 (15 dec) vraagt de attunement te schrappen; geen blauw antwoord gezien. |
| FDG_ONY_INFO_ALLY | KLOPT | GEMETEN: zelfde Blizzard-artikel (9 dec): Dragonkin Menace, Helendis Riverhorn, Burning Steppes. Het aantal (16) is NIET opnieuw geteld (AFGELEID: ongewijzigd sinds de oude ronde). |
| FDG_ONY_INFO_HORDE | KLOPT | GEMETEN: zelfde artikel: Blood and Thunder, Warlord Goretooth, Kargath, Badlands. Aantal (17) niet opnieuw geteld. |
| FDG_ONY_INFO_FIRE | KLOPT | GEMETEN: zelfde artikel: "build their fire resistance before entering". |
| FDG_ONY_1_D1 | KLOPT | GEMETEN: Campfire https://wowcampfire.com/guides/raid-onyxias-lair (15 dec); Icy Veins https://www.icy-veins.com/wow-forever/onyxia-boss-guide (9 dec); ForeverMeta https://forevermeta.me/en/guides/wow-forever-onyxia-lair-guide (11 dec): Flame Breath voor, Tail Sweep achter. Cleave is ook frontaal (Icy Veins, ForeverMeta) - past bij "never in front" in T. |
| FDG_ONY_1_D2 | KLOPT | GEMETEN: 65%: NAG-logs https://nextaction.guide/guides/raids/onyxias-lair (logs 9-11 dec, 91 pulls): opstijgen tussen 62-67%. Deep Breath heeft nu een zichtbare cast en gaat altijd door het midden: Campfire (15 dec) + Xaryu-video https://www.youtube.com/watch?v=HyT8YOIcq_s (10 dec, raid van 9 dec). Brandend pad met Engulfing Flames-daze 6 s: conquestcapped https://conquestcapped.com/guides/wow-forever/wow-forever-onyxias-lair-guide/ (16 dec). |
| FDG_ONY_1_D3 | KLOPT | GEMETEN: NAG (landing 37-45%), Xaryu-video (landing rond 40%). Roar-fear ca. 4 s, ca. 40% van de raid geraakt (NAG). Scheuren in de vloer: Campfire, Icy Veins. |
| FDG_ONY_1_D4 | KLOPT | GEMETEN: Fear Ward en Tremor Totem worden gebruikt in de Xaryu-video (10 dec); ook in Campfire (15 dec). |
| FDG_ONY_1_D5 | **NU BEVESTIGD (guess eraf)** | GEMETEN, veel onafhankelijke bronnen: NAG-logs 9-11 dec ("Onyxian Warders and Lair Guards ... on about 70% of the pulls that reach phase 2 they come 33-57 s after she lifts off"); Campfire 15 dec ("raids have faced two at once"); ExpCarry https://expcarry.com/wow-forever-onyxia-raid (14 dec: "two elite Onyxian Lair Guards from the entrance"); Elyxir https://www.elyxir.gg/guide/world-of-warcraft-forever/wow-forever-onyxia-guide-all-three-phases-add-control-and-rewards (14 dec); ForeverMeta 11 dec ("two Onyxian Lair Guards, which are new"); wowhandbook https://wowhandbook.com/raids/onyxias-lair/ (15 dec); forumthread https://us.forums.blizzard.com/en/wow/t/40m-oxynia-pug-pov/2446443 (11 dec, "the 2 elite adds during p2"). Let op: conquestcapped (16 dec) zegt "do not show up on every kill" - klopt met NAG's ca. 70%. DB2 1.60.1.71427 (16 dec): Blast Nova 1298428 (5 s cast, 3124 Fire binnen 12 yd) en Ignite Weapon 1298437/1298438 bestaan; dat dit de spells van de wacht zijn is AFGELEID (past bij Elyxir). Geen npc-id voor de wacht gemeten (36561 = 404 in Forever). |
| FDG_ONY_1_D6 | **NOG ONZEKER** (guess laten staan) | GEMETEN: alleen gidsen noemen het: method.gg https://www.method.gg/wow-forever/raids/onyxias-lair/onyxia (10 dec, "reducing target Threat by 25%"), Icy Veins (9 dec, vóór launch, "-25%"), gametruth https://www.gametruth.com/guides/wow-forever-onyxia-deep-breath-landing/ (14 dec), Elyxir (14 dec), ExpCarry (14 dec, "can reduce"). Geen log en geen speler uit eerste hand gezien. GEMETEN tegen: Forever-tooltips van Knock Away 19633 / 1283424 / 1334649 noemen geen threat; SpellEffect heeft alleen effect 58 / 98 / 77, geen 125 (Modify Threat Percent). AFGELEID: een threat-daling kan in het server-script (77) zitten, of de gidsen nemen Classic over. Optie: tekst zachter maken, zie onder. |
| FDG_ONY_1_T | **FOUT** | "She can't be taunted" klopt niet meer. GEMETEN uit eerste hand: Xaryu-video (10 dec, raid 9 dec): "Uh, taunt works. Taunt works." en "Yeah, the taunt works." Plus Campfire (15 dec): "Unlike in Classic, she can be taunted"; conquestcapped (16 dec): "Most tanks report that Taunt works on her"; mmoexp https://www.mmoexp.com/News/wow-forever-onyxia-raid-guide-mechanics-raid-comp-fire-resistance-loot.html (11 dec): "Successful boss taunts were observed during launch-night attempts"; ForeverMeta (11 dec): ZugWW laat zien dat taunt werkt. Tegen: Icy Veins (9 dec, vóór launch), Elyxir (14 dec), Bulwark (via ForeverMeta). De rest van T (zijkanten, fase 2 uit elkaar, uit de vuurlijnen) KLOPT (Campfire, Icy Veins). Threat-reset bij landing: alleen Campfire (1 bron) = AFGELEID, niet in de tekst zetten. |
| FDG_ONY_L1 (17966) | KLOPT | GEMETEN: Wowhead Forever-tooltip 16 dec: 18 slots; drop 72.82%. |
| FDG_ONY_L2 (18813) | **FOUT** | GEMETEN: Wowhead Forever-tooltip 18813, vers 16 dec: ilvl 68, "+40 Armor", "+8 to All Resistances", "Equip: Increased Defense +6.", "Reduces chance to be Dodged or Parried by 0.5%." Tweede bron: wowbuildsforever https://wowbuildsforever.com/raids/onyxias-lair (16 dec): +40 Armor, +8 All Res, +6 Defense, +5 Expertise. Oorzaak: hotfix 14 dec (zie onder). |
| FDG_ONY_L3 (18705) | KLOPT | GEMETEN: Wowhead Forever-tooltip 16 dec: Hunter only, ilvl 71, drop 23.42%. |
| FDG_ONY_L4 (279031) | KLOPT | GEMETEN: Wowhead Forever (cache, max 3 dagen oud): Hunter, Mage, Druid; drop 54.38%. Inlever-quest 98970 (Loren Ravenlock, "The Eyes of the Spire", Eye of Blackhand + Eye of Drakkisath + token) GEMETEN in gamedata, past bij ONY_HELM_TURNIN. |
| FDG_ONY_L5 (279032) | KLOPT | GEMETEN: idem: Paladin, Rogue, Priest; drop 61.29%; quest 98974. |
| FDG_ONY_L6 (279033) | KLOPT | GEMETEN: idem: Warrior, Shaman, Warlock; drop 58.06%; quest 98969. |

## Voorstellen voor FOUT (Engels)

**FDG_ONY_L2** - twee opties:
- (a) met getallen: `tank (ring, +40 armor, +8 all resistances, +6 Defense)`
- (b) zonder getallen (mijn advies, want Blizzard past raid-items nog aan: 14 dec en weer 16 dec):
  `tank (ring with armor, all resistances and Defense)`

**FDG_ONY_1_T**:
`Give the tank a head start. Taunt works on her. Stand at her sides, never in front or behind. In phase 2, spread out and stay off the lines of fire.`

**FDG_ONY_1_D5** (guess eraf; tekst mag blijven). Optioneel scherper:
`In phase 2, two elite guards can come in from the entrance. Give them a tank.`

**FDG_ONY_1_D6** (blijft guess). Optioneel zachter:
`Her Knock Away can lower the tank's threat.`

## Nieuw sinds 11 dec

- **Taunt werkt** (zie T). GEMETEN, eerste hand + 3 gidsen.
- **Ring of Binding sterker** (zie L2). GEMETEN.
- **Lair Guards in fase 2 bevestigd**, niet bij elke kill (NAG ca. 70%, conquestcapped 16 dec). GEMETEN.
- **Head of Onyxia ontbreekt in onze lootlijst.** Belangrijkste gat. GEMETEN:
  - 18423 (Alliance) en 18422 (Horde), "This Item Begins a Quest"; Wowhead 16 dec: 40.66% / 41.48%.
    wowforeverraid https://wowforeverraid.com/onyxias-lair/head-of-onyxia (12 dec): in 56 kills Horde-hoofd 21x, Alliance-hoofd 20x. Eén hoofd per kill: gamingcy https://gamingcy.com/blog/wow-forever-onyxias-lair-raid-guide (10/11 dec) en foreverupgrades (10 dec).
  - Forever-quests (gamedata 16 dec): 7495 Victory for the Alliance (Bolvar) -> 7496 Celebrating Good Times (Major Mattingly); 7490 Victory for the Horde (Thrall) -> 7491 For All To See (Overlord Runthak).
  - Beloning: kies één van Onyxia Tooth Pendant, Onyxia Blood Talisman, Dragonslayer's Signet. GEMETEN: Wowhead Forever quest 7491 en 7496 (via Exa, 16 dec, pagina zonder datum) + wowforeverraid (12 dec) + games.gg https://games.gg/world-of-warcraft/guides/world-of-warcraft-forever-onyxia-raid-guide/ (11 dec). Itemlevel/stats NIET in de tekst zetten (mogelijk geraakt door de buff van 16 dec).
  - Rallying Cry of the Dragonslayer: geen effect in een raid. GEMETEN: wowforeverraid (12 dec, client-tooltip "No effect while in a raid instance") + foreverupgrades https://foreverupgrades.com/news-article.html?a=head-of-onyxia-wow-forever-rallying-cry-of-the-dragonslayer (10 dec, bijgewerkt 13 dec).
  - Voorstel (Engels, AFGELEID uit de feiten hierboven): `starts a quest in your capital (pick a neck, ring or trinket)`. Let op: twee item-id's, één per factie.
- **Andere missende loot** (GEMETEN Wowhead Forever 16 dec; toevoegen optioneel):
  Regent's Veil 278550 (ilvl 68 tank-cape, +21 Sta, Defense +4, +1% hit); Black Court Bindings 279047 (ilvl 75 cloth pols, +1% hit);
  Deathbringer 17068 en Vis'kag the Bloodletter 17075 (ilvl 70, ook The Everflame https://theeverflame.com/article/raid-loot-buffs-live-onyxia-weapons-item-level-70 , 15 dec);
  Nostro's Compendium 18401 (Warrior/Paladin, start een quest); Scale of Onyxia 15410 (0.33%, zeldzaam).
- **Overige gevechtsfeiten** (GEMETEN, vooral Campfire 15 dec, conquestcapped 16 dec, NAG 9-11 dec):
  ca. 6 miljoen HP; whelps ca. 30k HP; Fireball raakt harder dan de tooltip (NAG mediaan 3.343);
  kill met 30 spelers gemeld; 4 Onyxian Warders in de tunnel (npc 12129, GEMETEN gamedata: level 60-63 elite, Fire Nova);
  ze trekt spelers van verder weg aan; niet immuun voor vuur.
  Enrage na 12 min wordt niet meer genoemd; DB2 heeft wel 1335243 "(DNT) Onyxia Enrage Timer" (GEMETEN; wat die doet = onbekend).
- **Ingang**: gametruth (14 dec) noemt 56, 71; onze 52.9, 78.2 blijft (geen nieuwe meting die dat weerspreekt).
- Hypewire https://hypewire.fyi/wow-forever/onyxia-lair-raid-guide-wow-forever/ (15 dec): "The Onyxia encounter itself still hasn't been changed." GEMETEN.

## Hotfixes 9-16 dec

Bron: Blizzard hotfix-thread https://us.forums.blizzard.com/en/wow/t/2403040 en nieuwsartikel https://news.blizzard.com/en-us/article/24315281 (GEMETEN 16 dec).

- **9 dec**: Rallying Cry of the Dragonslayer (en de andere wereld-buffs) werken nu in alle zes hoofdsteden.
- **10 dec**: Rend Blackhand, Pyroguard Emberseer en Lord Valthalak zijn nu Elite; Chromatic Elite Guards respawnen met General Drakkisath. AFGELEID: raakt de attunement-dungeons (Blackrock Spire), niet Onyxia zelf.
- **14 dec, Items**: "Most gear rewards from raid encounters in Barrow Deeps, Hyjal Summit, and Onyxia's Lair have been modestly improved" -> oorzaak L2-fout. Live bevestigd door Kaivax ("WoW Forever Raid Items Update Incoming", forum 2447823; 12 dec aangekondigd, 14 dec 21:12 UTC "now live", via https://endgametools.com/en/wow-forever/blue-tracker ).
- **14 dec, Quests**: The True Masters-npc's in Stormwind blijven langer beschikbaar tijdens "The Great Masquerade". AFGELEID: dat is een stap in de Alliance-attunement; onze INFO-teksten blijven kloppen.
- **15 dec**: niets over Onyxia.
- **16 dec**: geen hotfix-kop gezien. Kaivax "Additional Raid Adjustments - December 16" (forum 2452302, 16 dec 02:13 UTC): minder HP/schade voor "the two new raids"; Onyxia niet genoemd (wowfdb https://wowfdb.com/news/2452302/ : onduidelijk voor Onyxia). wowforever.news https://wowforever.news/changes.html (16 dec): "250 more items buffed incl. Tier Gear" - kan ook Onyxia-loot raken; NIET gemeten welke items.
- Blue post "Raid Adjustments - December 10" (forum 2446356): alleen Barrow Deeps en Hyjal.
- Geen hotfix of blue post over de Drakefire Amulet gezien (9-16 dec). Een leeg resultaat bewijst niets; de thread is wel gelezen tot 15 dec.
