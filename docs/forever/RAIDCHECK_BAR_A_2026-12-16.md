# Controleronde raidgids The Barrow Deeps (map 3052) - RONDE A (Sonnet), 16 dec 2026

Lees dit eerst:
- GEMETEN = gezien in een bron met naam en datum. AFGELEID = door mij beredeneerd.
- "2 bronnen" = twee onafhankelijke bronnen. Sites die elkaar overschrijven tellen als 1.
- Bijna alles over bosses 6-8 en Umbrinoth komt uit KILL-LOGS en tweedehands sites (umbralmarket, wowcampfire, armory/progress-sites). Ik heb zelf geen log of video bekeken. Blizzard-hotfixtekst is wel primair (zie onderaan).
- Niets is in het spel gemeten. Ik heb geen spell- of npc-id verzonnen. Het enige nieuwe id is npc 259913 (Umbrinoth), via de gamedata-voordeur.
- Bronnen (datum): umbralmarket.com/forever/guides/barrow-deeps (Del'lynar, Ravus en Darlissa, Sonya, 15-16 dec); wowcampfire.com (16 dec); wowforeverprogress.com + armorywowforever.com (kill-tijden, 15-16 dec); Icy Veins (12 dec) en warcraftmaps.com (14 dec): alleen uitgelezen spelteksten; timesaver.gg (16 dec); Blizzard news "WoW: Forever Hotfixes - December 15, 2026" (worldofwarcraft.blizzard.com/en-us/news/24315281); Blizzard forumpost Kaivax "Additional Raid Adjustments" (15 dec 18:13 PT = 16 dec 02:13 UTC), gezien via classicwowforever.com blue tracker + wowcampfire + theforeverera.com; wowtbc.gg, foreverchanges.pro, foreversimulator.com (loot, 15-16 dec); Wowhead Forever npc-tooltip (gamedata, 16 dec).

## 1. Oordeel per sleutel

### INFO

| Sleutel | Oordeel | Waarom |
|---|---|---|
| FDG_BAR_INFO_WAYS | ONGEMETEN (buiten focus) | Niet opnieuw gecontroleerd. Niets in de nieuwe bronnen spreekt het tegen. |
| FDG_BAR_INFO_BLACKMAW | ONGEMETEN | Azshara 38.7, 33.4 niet opnieuw gecontroleerd. |
| FDG_BAR_INFO_DOOR | KLOPT half, MISLEIDEND | Zie 1a hieronder. |
| FDG_BAR_INFO_UMBRINOTH | KLOPT, NU BEVESTIGD | "Optionele uitdaging" en "niet aangepast": Blizzard-forumpost 15/16 dec (3 bronnen die de post citeren: classicwowforever blue tracker, wowcampfire 16 dec, theforeverera). Primaire post zelf niet op blizzard.com gelezen, wel de volledige tekst op de blue tracker. |
| FDG_BAR_INFO_UMBRINOTH_HOW | FOUT (te kaal, onvolledig) | Zie sectie "Umbrinoth". Voorstel daar. |
| FDG_BAR_INFO_BROOCH | ONGEMETEN | Vijf shards, Corrupted Gemstone, Thera Duskwhisper, quest "Secret of the Barrow Deeps": Mobalytics (9 dec), warcraftmaps (14 dec), foreversimulator (10 dec) zeggen hetzelfde. Dat is een bevestiging, maar niet opnieuw in het spel gemeten. Kan als KLOPT worden gelezen (3 bronnen). |
| FDG_BAR_INFO_UNBEATEN | VEROUDERD | Bosses 6-8 zijn gedood. Sleutel blijft verborgen. Aanbeveling: nooit meer tonen, later uit de packs halen. |

1a. INFO_DOOR. Huidig: "The last three bosses are behind a locked door. You need the Brooch of the Wardens for it, and Honored reputation with The Watchers."
- GEMETEN: Honored met The Watchers staat op het item Intricate Filigree (DB2, ons eigen commentaar in het bestand, 16 dec). Dat is nodig om de BROCHE te maken (quest). Mobalytics / frostyboost / warcraftmaps zeggen ook dat het een voorwaarde voor de broche is.
- GEMETEN (1 bron, umbralmarket, 15-16 dec, uit raid-logs): een broche opent de deur voor de hele raid. Raiders met Friendly of zonder Watchers-reputatie vochten mee tegen bosses 6-8.
- AFGELEID: "You need ... Honored" leest als eis voor elke speler. Dat is niet wat de logs laten zien.
- Voorstel (nog 1 bron voor het tweede deel):
  "The last three bosses are behind a locked door. One player needs the Brooch of the Wardens to open it for the raid. Making the brooch needs Honored reputation with The Watchers."
- Oordeel: NOG ONZEKER voor "een broche voor iedereen" (1 bron). Dit is de zwakste regel van de set.

### Boss 1 t/m 5 (niet opnieuw gemeten, buiten focus)

| Sleutel | Oordeel | Opmerking |
|---|---|---|
| FDG_BAR_1_D1..D3, 1_T | ONGEMETEN | Hotfix 10 dec (Blizzard): Chillhowl health -20%, Blizzard -10%, "Stalagmite Upheaval raakte een speler twee keer van één cast" gefixt. 15 dec: Stalagmite Upheaval -10% (single en AOE). Geen van beide raakt de zin. |
| FDG_BAR_2_D1..D3, 2_T | ONGEMETEN | 15 dec: Flame Nova -9%, reset-bug gefixt. Raakt de zin niet. |
| FDG_BAR_3_D1..D3, 3_T | ONGEMETEN | 10 dec: Khalith en Broodweaver health -10%. 15 dec: Ruinous Blight -10% begin, -15% periodiek; Coiled Gallows-bug gefixt. De zin klopt nog. |
| FDG_BAR_3_D4 (guess) | NOG ONZEKER | "Slow Khalith the whole fight." Niets nieuws gevonden. Niet gezocht met een positieve controle. Laat de "Assumption:"-tekst staan. |
| FDG_BAR_4_D1..D3 | ONGEMETEN | 10 dec: Well of Sorrow health -20%, Power Overwhelming -20% per stack, Corrupted Tears health -20%. 14 dec: spells konden niet worden gecast bij Power Overwhelming + Clearcasting (gefixt). 15 dec: Power Overwhelming periodiek -10%. De zin noemt geen getal en klopt nog. |
| FDG_BAR_4_T | NOG ONZEKER | "A damage race of about 4 minutes" is een getal van vóór de health-cuts (-20% op 10 dec, 16 dec nog meer). Aanbeveling: "about 4 minutes" weghalen of opnieuw meten. |
| FDG_BAR_5_D1..D3, 5_T | ONGEMETEN | Geen hotfix op Amethrax gevonden in de Blizzard-lijsten van 10, 14, 15 dec. (Een lege zoekactie bewijst weinig; ik heb de lijst van 15 dec zelf gelezen, niet die van 10 dec volledig.) |
| FDG_BAR_5_D4 (guess) | NOG ONZEKER | "Tank him against a wall." Niets nieuws gevonden. |

### Boss 6 Del'lynar Songwood (npc 259911) - gedood, 3:00 tot 4:06

Bronnen: umbralmarket (15-16 dec, uit kill-logs, 9 kills + EU) + wowcampfire (16 dec) = 2 bronnen. Spelteksten: Icy Veins (12 dec).

| Sleutel | Oordeel |
|---|---|
| FDG_BAR_6_D1 (Runic Tempest) | NU BEVESTIGD. Een rune op één speler, 12 s, schade aan iedereen binnen 5 yd. Past bij onze zin. "Guess" eraf. |
| FDG_BAR_6_D2 (Arcane Orb) | NU BEVESTIGD, maar onvolledig. De orb vliegt naar zijn doelwit. Wie hij raakt krijgt Arcane Vulnerability (30 s) en de orb verliest een lading. Bij aankomst ontploft hij op de hele raid, één keer per resterende lading. Niemand in zijn pad = de hele raid sterft. De zin "the blast at the end gets weaker" is vaag. De soakers ontbreken. |
| FDG_BAR_6_D3 (images, Inexorable Advance, Time Stop) | NU BEVESTIGD. Beelden kunnen niet geraakt worden (Astral Presence). Eens per minuut teleporteert hij (Inexorable Advance), 10 yd, laat Overflowing Mana achter. Time Stop 12 s op de hele raid onder 10%. "Guess" eraf. Wel: de beelden "blazen" niet zelf rond als hij beweegt, ze staan er al en doen Arcane Cascade (8 yd) bijna het hele gevecht. Onze zin laat dat weg. |
| FDG_BAR_6_T | NU BEVESTIGD, maar zwak. Pools verlaten en rune-drager apart: klopt. Het belangrijkste ontbreekt: de orb moet gesoakt worden. |

Voorstel nieuwe tekst (kort, eenvoudig):
- 6_D1: "Runic Tempest puts a rune on one player. It hurts everyone within 5 yards of that player for 12 seconds."
- 6_D2: "Arcane Orb flies to his target. Every player it touches gets Arcane Vulnerability for 30 seconds, and the orb hits the whole raid when it lands. Without soakers in its path, the raid can die."
- 6_D3: "Four Arcane Images cannot be hurt. They hit everyone within 8 yards all fight. About once a minute he teleports and leaves Overflowing Mana pools. Below 10% health Time Stop stuns everyone for 12 seconds and the fight ends."
- 6_T: "Soak every orb with 3 or 4 players, two groups that take turns. Stay 8 yards from the images. With the rune, stand alone. Leave the pools at once."
- Bron per zin: umbralmarket 15-16 dec + wowcampfire 16 dec. De losse getallen (8 yd, 10 yd, 12 s, 5 yd, 30 s) komen ook uit spelteksten (Icy Veins 12 dec).

Open punten Del'lynar (NOG ONZEKER):
- Of "the fight ends" blijft zo na het hotfix van 15 dec. umbralmarket: kills na de fix eindigden hetzelfde (Time Stop, portal, winst als de stun afloopt). 2 kills gelogd na de fix. Eigenlijk te weinig voor "altijd".
- Portal: niets gekomen (umbralmarket, in elke kill).

### Boss 7 Ravus and Darlissa (npc 259905 + 259906) - gedood, 3:38 tot 5:26

Bronnen: umbralmarket + wowcampfire (16 dec) + wowforeverprogress (doodsoorzaken, 16 dec) = 3 bronnen, spelteksten Icy Veins (12 dec), warcraftmaps (14 dec).

| Sleutel | Oordeel |
|---|---|
| FDG_BAR_7_D1 (Primal Attraction, Love Crazed) | NU BEVESTIGD, maar onvolledig. Ongeveer elke 40 s: één speler per boss loopt naar zijn "soulmate". Root, stun, slow of fear houdt hem tegen. Halve gezondheid breekt de betovering. Bij het boss aankomen = Heartbreak. |
| FDG_BAR_7_D2 (Heartbreak) | NU BEVESTIGD voor "kills a charmed player". Spelregel: binnen 15 yd. |
| FDG_BAR_7_D3 (Passion Nova) | NU BEVESTIGD. 30 yd, Shadow, ongeveer elke 20 s (wowcampfire). De "2-second cast" is niet apart bevestigd: NOG ONZEKER. |
| FDG_BAR_7_T | NU BEVESTIGD voor het raid-healen. "Ranged can stand beyond 30 yards" past bij de regel, maar in de logs staan raiders dicht bij elkaar. Ik vond geen bron die zegt dat dat de bedoeling is. |

Wat mist (GEMETEN, 3 bronnen):
- Eén gedeelde gezondheidspool (Eternal Bondage). Eén tank per boss, meer dan 30 yd uit elkaar.
- Ravish, ongeveer 9.200-10.169 Physical, ongeveer elke 13 s. Doodt een niet-tank in één klap.
- Out With a Bang, ongeveer elke 30 s: draag de bom uit de raid, 6 s, laat Wicked Discharge achter.
- Elk boss wordt sterker per bewonderaar; woede bij 7. (Niet gezien in kills.) wowcampfire (1 bron): de bosses razen als ze dicht bij elkaar komen.

Voorstel nieuwe tekst:
- 7_D1: "Primal Attraction makes a player walk to a boss, and they become Love Crazed. Root, stun or slow them before they get there."
- 7_D2: "Heartbreak kills a charmed player who reaches a boss. Bring a charmed player under half health to break the charm."
- 7_D3: "Passion Nova hits every player within 30 yards with Shadow damage. The two bosses share one health bar, so both must die together."
- 7_T: "Keep the two bosses more than 30 yards apart, one tank on each. Whoever gets Out With a Bang carries it out of the raid and leaves the pool behind."
- Het "3 healers"-advies (umbralmarket) heb ik niet overgenomen: één bron, en het is meer teamkeuze dan feit.

### Boss 8 Sonya Darkhallow (npc 259912) - gedood

Bronnen: umbralmarket (15 dec, uit logs) = 1 echte bron. Kesslive/Drohgoh (YouTube, door umbralmarket genoemd) heb ik niet bekeken. wowcampfire noemt alleen "Fan of Knives" in een changelog. Eerste kill: ice bear (US), 15 dec (armorywowforever).

| Sleutel | Oordeel |
|---|---|
| FDG_BAR_8_D1 (Shadow Strike) | NOG ONZEKER. De kill-log zegt: Shadow Strike en Forceful Kick op de tank. Het getal "25% slow, 95% armor" komt uit de speltekst, niet uit de kill. |
| FDG_BAR_8_D2 ("appears next to a player and sends a shadow wave") | FOUT / NIET GEZIEN. Shadowstep en Shadow Wave zijn in de kills niet gezien. In de kill: Blink gevolgd door Fan of Knives. |
| FDG_BAR_8_D3 (Fan of Knives, Shadow Barrage, Spirits of Vengeance) | NOG ONZEKER (1 bron). Fan of Knives en Shadow Barrage zijn gezien. Spirits of Vengeance horen bij de Avatar van ~20% en gooien Shadow Spheres naar de dichtstbijzijnde spelers, ze "vallen niet willekeurig aan". |
| FDG_BAR_8_T | NOG ONZEKER (1 bron). Pools verlaten: logisch (AFGELEID). |

Wat umbralmarket in de kills ziet (GEMETEN, 15 dec, 1 bron): Enveloping Shadows met drie Shadow Barrages en Deepening Shadows; Guardian Effigies casten Mark of the Raven vanaf 1:15; Trap of Night roots; rond 20% verschijnt de Avatar of Vengeance (Sonya krijgt 99% minder schade en is 5 s gestund; de Avatar moet in ongeveer een minuut dood; daarna Assimilate); tweede tank voor de Avatar.

Voorstel (geen 2 bronnen; houd `guess = true`):
- 8_D1: "Shadow Strike and Forceful Kick hit the tank."
- 8_D2: "She blinks, then Fan of Knives hits everyone around her. Shadow Barrage leaves shadow pools."
- 8_D3: "At about 20% health an Avatar of Vengeance appears. Sonya takes almost no damage until it dies. Spirits of Vengeance throw shadow balls at the nearest players."
- 8_T: "Leave the shadow pools. A second tank takes the Avatar."
- Of: laat de bestaande tekst staan met de guess-vlag tot een tweede bron er is, maar haal 8_D2 weg (strijdig met de kills).

### Lootregels

| Sleutel | Oordeel |
|---|---|
| FDG_BAR_L_* | ONGEMETEN, niet aangeraakt. De loot-tabel in de data heeft alleen bosses 1-5. Zie sectie "Nieuw sinds 11 dec" voor wat er nu over 6-8 en Umbrinoth bekend is. |

## 2. Sonya: Darkhallow of Darkhollow

- GEMETEN, "Darkhallow": Wowhead Forever npc-tooltip (npc 259912, gamedata 16 dec); umbralmarket (15-16 dec); armorywowforever; wowforeverprogress; foreverchanges.pro (item "Signet of Darkhallow", Wowhead-data); mobalytics; timesaver.gg (16 dec, "corrected her name spelling to match the raid logs" naar Darkhallow); hotspawn; wowforever.be.
- GEMETEN, "Darkhollow": alleen de tekst van een Wowhead-nieuwsbericht (2026-12-15).
- Oordeel: NU BEVESTIGD "Darkhallow" (npc-tooltip + raid-logs via timesaver). Eigen bestandscommentaar zegt "open, check in game". In het spel niet gemeten. Aanbeveling: "Darkhallow" houden, commentaar in het bestand bijwerken.

## 3. Umbrinoth

- npc id: 259913, "Demon (Elite)". GEMETEN (Wowhead Forever npc-tooltip via gamedata, 16 dec; umbralmarket noemt ook "creature 259913"). Daarmee kan het commentaar "npc id: NOT known" verdwijnen. Sonya = 259912 klopt met ons bestand. DungeonEncounter 3488 stond al in het bestand; niet opnieuw gemeten.
- Hoe hij verschijnt (GEMETEN, 5 bronnen die elkaar deels overschrijven: umbralmarket 15 dec, Wowhead nieuws 15 dec (Squishei, krediet R37r0), hotspawn 16 dec, wowforever.be 15 dec, wowsod.pro 16 dec; azerothguide 16 dec: "summoned after Sonya Darkhallow dies"): versla Sonya, wek haar lijk op (resurrect). Er opent een groen verlicht pad naar hem. Dat is méér dan "after the eighth boss is beaten". Ten minste 2 onafhankelijke bronnen = NU BEVESTIGD (umbralmarket uit logs + Wowhead nieuws).
- Voorstel voor FDG_BAR_INFO_UMBRINOTH_HOW (guess eraf):
  "Beat Sonya Darkhallow, then resurrect her body. A green-lit passage opens to Umbrinoth."
  Kanttekening: "wek haar op" (welke spell/item) staat in de bronnen niet duidelijk; zeg het zo kaal.
- Gedood: ja. ice bear (US) eerste, 15 dec 23:56 CET, 16e pull, ongeveer 8 minuten (Warcraft Logs-tweet 15 dec, via umbralmarket). ripbozo (US) tweede, 16 dec 07:41 CET. Geen openbaar log gezien.
- Hij heeft ongeveer 2,25 miljoen health (umbralmarket, 1 bron). Enrage bij 8:34. Blizzard veranderde het gevecht twee keer tijdens ice bears pulls (alleen YouTube-claim, geen Blizzard-notitie): NOG ONZEKER.
- Wat hij doet (spelbestanden, build 1.60.1.71346, via umbralmarket, 1 bron; ik heb de spell-ids van umbralmarket niet in onze data gezet):
  - Nether Tear: een portal die Fel Imps stuurt.
  - Marks of the Legion: Mark of Doom en Mark of Chaos.
  - Infernal Slash.
  - Rain of Chaos.
  - Hellfire door een Infernal.
  - Phase Explosion door de Fel Imps.
  - Fiery Remains bij de dood.
  - In de kill: de raid deelt Infernal Slash op één markering; Mark of Chaos-spelers nemen de Infernal mee weg; de tank houdt hem; Felhunters en een Enraged Felguard komen in het laatste deel.
  - Voorstel voor korte spelersregels: nog niet mogelijk (1 bron).
- Beloning (GEMETEN, 2 bronnen): drie epics ilvl 72: Legionmaster's Handgrips (hands, mail), Deepburn Mantle (shoulder, cloth), Umbrinoth's Heart (neck). umbralmarket 15-16 dec + wowtbc.gg (loot-tabel). Left en Right Tusk of Umbrinoth zijn nog niet gevallen (umbralmarket). wowsod: 3 epics ilvl 72.
- +770 Watchers-reputatie bij de kill (umbralmarket, 1 bron).
- Blizzard 16 dec (forumpost): "will not be adjusted. He's intended to be an optional challenge." Dat staat al juist in INFO_UMBRINOTH.

## 4. Nieuw sinds 11 dec

Alles hieronder is GEMETEN, met bron en datum.

1. Bosses 6-8 zijn gedood. armorywowforever.com: Del'lynar en Sonya eerst door ice bear (US) op 15 dec; Ravus en Darlissa eerst door Disband (US) op 15 dec 17:00 UTC. wowforeverprogress.com: Ravus en Darlissa wereldeerste Disband 15 dec 17:00 UTC (5:26), 46 guilds, EU-eerste Drive 16 dec 05:05 UTC (3:38). umbralmarket (15-16 dec): Del'lynar eerste kill 15 dec 17:51 CET, 61 guilds om 10:15 CET op 16 dec, snelste 3:00. (timesaver.gg van 16 dec had nog geen Sonya-kill: hun steekproef loopt achter.)
2. De drie bossen achter de deur kunnen in willekeurige volgorde (umbralmarket: ice bear deed Del'lynar 16 min vóór Ravus en Darlissa). Onze lijst staat al zonder vaste route.
3. Umbrinoth ontdekt, zie boven.
4. Loot van bosses 6-8: ONZEKER. wowtbc.gg (datum niet zichtbaar, na 15 dec afgaand op Umbrinoth-loot) noemt: Del'lynar Flickerstep Treads (feet, mail) en Inverted Stopwatch (trinket); Ravus en Darlissa Waistguard of Hidden Splendor (waist, plate), Darlissa's Embrace (chest, cloth), Idol of Primal Attraction (relic, idol); Sonya Nightwarden Bindings (wrist, leather). foreverchanges.pro (15-16 dec) noemt 22 drops "boss nog niet bekend", waaronder Flickerstep Treads, Inverted Stopwatch en Idol of Primal Attraction; en "no drop seen yet" voor Sonya. De twee lijsten spreken elkaar niet tegen, maar geven ook geen tweede bevestiging per boss. Item-ids heb ik niet opgezocht. Conclusie: NOG ONZEKER, niet in de data zetten.
5. Loot-wijziging 14 dec (umbralmarket, 1 bron): 38 van 51 items opnieuw gestat, wapens en enkele stukken naar ilvl 68/70. Niet door Blizzard-tekst gecontroleerd.
6. Toegangsvoorwaarde Watchers: Honored voor de BROCHE (zie 1a).
7. Wowhead Forever news toont een lijst van hotfixes en de naam "Squishei" voor het nieuwsbericht over Umbrinoth. Dat bericht noemt "Darkhollow". Alleen daar.

## 5. Hotfixes 9-16 dec

Primaire bron: Blizzard-nieuws "WoW: Forever Hotfixes - December 15, 2026" (worldofwarcraft.blizzard.com/en-us/news/24315281), met de oudere dagen 10 en 14 dec in dezelfde pagina. Gezien als zoekresultaat, niet in de browser gelezen.

- 10 dec (GEMETEN, Blizzard): Barrow Deeps: alle vijanden -25% melee-schade; Chillhowl health -20%, Blizzard -10%, Stalagmite Upheaval-dubbelraak gefixt; Khalith health -10%, Broodweaver Arrax health -10%, Ruinous Blight beginslag -10%; Well of Sorrow health -20%, Power Overwhelming -20% per stack, Corrupted Tears health -20%; diverse trash. Ontwikkelaarsnotitie: "Many of the early bosses ... do too much damage or have too much health."
- 14 dec (GEMETEN, Blizzard): Well of Sorrow: spells casten niet tijdens Power Overwhelming + Clearcasting, gefixt. Hyjal: Underdusk Frenzies minder melee.
- 15 dec (GEMETEN, Blizzard; ook Wowhead, wowcampfire, classicwowforever, theforeverera): Barrow Deeps: alle niet-encounter-vijanden -15% health; Deathvenom Crawler's Poison Charge minimum range 8 yd; Chillhowl Stalagmite Upheaval -10% (single en AOE); Khalith Ruinous Blight -10% begin en -15% periodiek, Coiled Gallows-bug gefixt; Elder Tangleclaw Flame Nova -9% en reset-bug gefixt; Well of Sorrow Power Overwhelming periodiek -10%; Del'lynar: "Fixed an issue that would prevent Del'lynar from ending his encounter as intended". Hyjal: ook trash -15% en vele encounter-nerfs. Items: Rock Sentinel Slicer, Matron's Call en Spirit of Eskhandar 4-delige bonussen werkten niet, gefixt. Quest "The Wild King Must Die" kreeg een beloning.
- 16 dec (GEMETEN, Blizzard-forumpost van Kaivax, 02:13 UTC, via classicwowforever, wowcampfire, theforeverera): "additional impactful reductions to the health and damage of almost every encounter" in Hyjal Summit en Barrow Deeps, "later today (CET)" (EU) / "tomorrow" (US-post). Geen cijfers. Umbrinoth uitgezonderd: "optional challenge". Blizzard overweegt "targeted adjustments to the availability of consumables and materials". Meer over consumables in de podcast in januari. Of de verlaging live is: wowforeverraid.com 16 dec zegt "Rollout unconfirmed"; umbralmarket zegt dat EU-kills van 07:18 CET nog op oude health liepen (Del'lynar 833.000, dat paar 974.000). Dus: aangekondigd, niet bevestigd live bij het schrijven.
- Gevolg voor onze tekst: getallen in zinnen (tijd, health) kunnen verouderen. Zinnen over mechanica blijven. Alleen FDG_BAR_4_T ("about 4 minutes") is een duidelijk getal-risico.
- Over de broche-deur / Watchers Honored: ik vond GEEN hotfix of blue post over de deur of de reputatie in de lijsten van 10, 14, 15 dec of in de post van 16 dec. Een lege zoekactie met zoekterm "brooch" op de Blizzard-pagina zelf heb ik niet gedaan, dus dit bewijst niets.

## 6. Niet gedaan / nog open

- Hyjal-ingang "about 70, 62" (exact punt): NIET onderzocht. NOG ONZEKER.
- FDG_BAR_3_D4 en 5_D4: NIET opnieuw onderzocht. Aanbeveling: guess laten staan.
- Sonya: tweede onafhankelijke bron ontbreekt. Ronde B moet er gericht naar zoeken (YouTube-kills ice bear, Kesslive, Drohgoh; wowcampfire guide).
- Loot 6-8: item-ids en "dropped by" via Wowhead Forever tooltip niet opgevraagd.
- Het 15 dec-hotfix staat bij Blizzard zelf in de bron, maar ik heb de volledige pagina niet geopend; alles hierboven komt uit zoekresultaten met uittreksels.
- Niets in het spel gemeten.
