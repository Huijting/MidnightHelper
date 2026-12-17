# Dungeon-controleronde 16 dec 2026 — wat er gebouwd is (Bouwchat 16-12 (4))

Opdracht: Sparring 16-12 (vaste ja controleronde; Rob: "dat geldt voor elke dungeon en raid"). Alleen de 9 nieuwe
Forever-dungeons; de 26 klassieke NIET (Sparring legt dat Rob apart voor).
Verslagen: `DGCHECK_R{1,2,3}_{A,B}_2026-12-16.md` (A = mh-research-a Sonnet, B = mh-research Opus; B wint).

## Brief-sjablonen voor de volgende rondes (zo gebruikt in R1-R4)
- **A (mh-research-a)**: "Controleronde ronde A (feiten) voor de bazengids van <3 dungeons> in WoW Forever (klassieke
  dungeons met Forever-aanpassingen). Per dungeon: naam (map), regels in Modules/ForeverDungeonGuideData.lua, sleutels
  FDG_<PREFIX>_*. Engelse tekst in Locales/enUS.lua. Classic-kennis is niet genoeg: zoek wat in Forever anders is. Per
  sleutel KLOPT/FOUT/ONZEKER + bron + datum; FOUT/nieuw → kort Engels voorstel. Bronnen: eerst `run gamedata …
  --game forever` via probe_job.txt + kaal _probe.py (DungeonEncounter werkt, JournalEncounter HTTP 400, `gamedata
  item` laat Equip-regels weg), dan gidsen/logs/hotfixes. Controleer de "job:"-regel (gedeelde probe_job). GEMETEN/
  AFGELEID. Compact, beperkt aantal beurten. Verslag docs/forever/DGCHECK_R<n>_A_2026-12-16.md, samenvatting bovenaan.
  Geen andere repo-bestanden."
- **B (mh-research)**: zelfde dungeons, "ronde B (onafhankelijk, B wint)": 1) eerst eigen controle zonder A te lezen,
  2) daarna DGCHECK_R<n>_A lezen en elk FOUT/ONZEKER/NIEUW-punt beslissen (noem ze in de brief), 3) eindlijst per
  sleutel niets/correctie/nieuw/schrappen + Engels voorstel, en zeg of iets een NIEUWE spelerstekst is. "Houd de lijst
  klein." Verslag DGCHECK_R<n>_B_2026-12-16.md.
- Daarna: correcties zelf in enUS (+ data), dan 2 mh-writers (nlNL/deDE/ruRU en frFR/esES/esMX/ptBR) met gemeten
  spellnamen (scratch raidnames.py-aanpak: DB2 SpellName per locale). check_drift, lint, TESTLIJST, commit, push.

## Clientnamen (stap 1)
GEMETEN (scratch dgnames.py: elke hoofdletter-frase in de enUS FDG_-dungeonregels die exact een SpellName- of
ItemSparse-naam is, Forever build 71427, positieve controle 18435 Flammenatem): alleen "Rend" (BRS_15) en "Smokey"
(STRAT_2_D3) bleven Engels, en dat zijn npc-namen (Rend Blackhand, Smokey LaRue), geen spells. Niets te repareren.
Blinde vlek: namen die geen spell/item zijn (npc, quest, plaats) controleert dit script niet.

## Gebouwde correcties (enUS; daarna nlNL/de/fr/es/esMX/pt/ru via mh-writer)
| Sleutel | Bron (B) |
|---|---|
| FDG_THANES_4_T | Tremor Totem stopt zijn fear: WT, wowforeverguides, Dlonem |
| FDG_LORD_2_D2 | Knockout 17307 = knockback + stun (DB2); bijna halve health: Method, Hearthproof |
| FDG_LORD_2_T | rug tegen de muur: WT, Undying, onlyfarms; stuns: Wowhead/Method (zelfde schrijver) |
| FDG_LORD_3_D2 | Leech Poison: Method, Overgear, Undying |
| FDG_LORD_7_D1 | niet elke run: WT, Undying; "na alle bazen" niet hard |
| FDG_EXCAV_2_T | baai links, reset bij eerste baas: Wowhead 1 dec + Outputlag + captain-carry + Mobalytics |
| FDG_EXCAV_4_D2 | War Stomp 1300625 "nearby enemies … stuns" (DB2) + Method, Outputlag |
| FDG_DAL_3_T | meelopen met de straal, nooit oversteken: wowfdb, wowhandbook, forg.gg |
| FDG_ALCAZ_4_D1 | zwarte draak (niet rood): Wowhead-nieuws, wiki, gamingcy, Destructoid |
| FDG_ALCAZ_4_D2 | fear op iedereen behalve tank, 4 s: Method, MMN, WH-gids, gamingcy (A en B eens) |
| FDG_BMAW_2_D2 | 3 imps, bijna geen schade zolang ze leven: Method (B) + A |
| FDG_BMAW_4_T | alleen het totem waar de elder op kanaliseert is te raken: Method (B) + A |
| FDG_BMAW_6_D1 | furbolg: lightning bolts, kan de Behemoth vol healen (B, zacht) |
| FDG_BMAW_7_T | weggetrokken speler loopt weg; interrupt volley + fear (B) |
| FDG_BMAW_8_T / 9_T / 10_T | "nothing special is known" was verouderd (B, lage prio, 1 bron) |
| FDG_SHAPER_1_D2 | geen staart; Mighty Blow slaat de tank weg (A en B eens) |
| FDG_SHAPER_2_D1 | "not elite" weg: Tor'Rel/Izha'Rel Beast (Elite), GEMETEN gamedata 16 dec |
| FDG_SHAPER_6_D2 | tank 4 s in brand, panic (B) |
| FDG_SHAPER_8_D2 / 8_T | Howling Blast rondom doel, 8 yd (A en B); geen kristallen-tip |
| FDG_SHAPER_10_T | "use stuns" in geen gids; afstand 10 yd van de tank (A en B) |
| FDG_SHAPER_11_T | wegdraaien, uit blizzard/gifwolk, spreiden (B; "resistance gear" geen bron) |

Niet gebouwd: FDG_LORD_6_D2 (B-voorstel zegt hetzelfde als de huidige tekst). B wees af: THANES_3_D2 schrappen
(5 bronnen noemen de charge), BMAW_1_D3 (blijft), KROL_4_D3 (20 s en 50% allebei waar: Convert 1280259 Duration 20 s,
DB2). LORD_5_D1 knockback blijft ONZEKER (Rob kan het zien).

## Vertalingen (door ons: mh-writer)
nlNL/deDE/ruRU (1 writer) en frFR/esES/esMX/ptBR (1 writer), 30 sleutels. Spellnamen GEMETEN (DB2 SpellName, build
71427): Tremor Totem, Fear Ward, Leech Poison, Moonfire, Mighty Blow (de "Mächtiger Schlag" = 2 van 3 id's, AFGELEID),
Polymorph. esMX: 4 eigen regels (BMAW_8_T Fuego lunar, EXCAV_2_T Resguardo de miedo, LORD_3_D2 Marchitacolmillos,
SHAPER_1_D2 "va tras"). Witherfang per taal uit de `names` in ForeverDungeonGuideData (niet opnieuw gemeten).
Open twijfels: "crocolisk cove" vertaald als gewoon woord (geen gemeten plaatsnaam); ru ONY_1_D4 schrijft Tremor
Totem/Fear Ward zonder «», de nieuwe regels met.

## Gebouwd na Robs ja (Sparring 16-12: "Voor de eerste 4 jaar je advies")
DAL_8_T + muur tegen polymorph; KROL_2_T + "Near the end of the fight he gets stronger …" (eigen woorden); Blackmaw
rares Mopes 247412 + Sabella No-Eyes 269151 (FDG_BMAW_11_*/12_*, namen per taal GEMETEN Wowhead Forever 16 dec);
Impaan vóór Withermaw.

## Bouwchat 16-12 (5)
- Robs ja (Sparring 16-12: "Ja, zet die 2 tips maar bij."): THANES_3_D2 "… and stuns them."; EXCAV_4_T + "The tank
  turns it away from the group: its Arcing Smash hits everyone in front of it." (cone GEMETEN DB2 Spell 8374; caster
  één bron). Namen: de Bogenzerkracher, fr Frappe en arc de cercle, es/esMX Machaque arqueado, pt Esmagamento em Arco,
  ru Удар по дуге.
- R4 (DGCHECK_R4_B): DM_3_D2, DM_4_D1, WC_3_D1 (Dazed 1604: de Benommen, fr Hébétement, es/esMX Atontado, pt
  Estonteado, ru Замедление), WC_8_D2. 7 talen zelf. Niet gebouwd: WC_4_T Pythas (nieuwe spelerstekst → handoff 6).
- R5 (DGCHECK_R5_B): SFK_3_T, SFK_6_D1, SFK_6_D2, BFD_5_D2, BFD_7_D2. 7 talen zelf, geen spellnamen in de tekst. B wees
  af (blijven): SFK_1_D1, SFK_5_D2, SFK_8_D3, BFD_5_D1. Niet gebouwd: SFK_8_D4 Arugal Thundershock, SFK_9_D3 Captain
  cleave (nieuwe spelerteksten → handoff 7, 8). Daarna GEBOUWD na Robs "ik volg je advies".
- Pythas WC_4_T gebouwd na Robs "nieuwe tip ja" (npc-namen per taal GEMETEN, esMX eigen regel).
- R6 (DGCHECK_R6_B): RFK_8_D2 + RFK_8_T. Niet gebouwd: RFK_5_D2/_T, RFD_5_T, RFK_2_T (handoff 9-11).
- R7 A klaar; B niet gestart (rondes stil tot na de release, Sparring 16-12).

## Bouwchat 17-12
- R9 (DGCHECK_R9_B_2026-12-17): BRD_16_D2 (Plugger: zakkenrollen/stelen van zijn tafel). Verder niets; B wees A's
  ONZEKER-punten af.
- R10 (DGCHECK_R10_B_2026-12-17): DIRE_12_D3 (tribute-kist: reset kost een Rare-item, Kromcrush op zijn post ook).
  Niet gebouwd: DIRE_12_D4 BoP alleen voor aanwezigen, Isalien, Hel'nurath (nieuwe spelerteksten → handoff 16-18).
- 7 talen zelf; Kromcrush per taal uit `names` in ForeverDungeonGuideData (eerder gemeten, niet opnieuw).
- R11 (DGCHECK_R11_B_2026-12-17): BRS_1_D3, BRS_3_D2, BRS_10_D3 "Can drop" (kans, Method.gg 30 nov); BRS_5_D2 Mother's
  Milk 16468 = vastzetten, geen stun (DB2 forever 71427). 7 talen + esMX-regel zelf. Niet gebouwd: Lord Valthalak
  (nieuwe baas → handoff 20); Mor Grayhoof niet toevoegen (B). B wees af: 6_T pike, 4_D1 Bannok, 17_D1 wachters.
- R12 (DGCHECK_R12_B_2026-12-17): niets gebouwd (0 correcties). Nieuw voor Rob: Jarien and Sothos, STRAT_11_D1 40%
  (handoff 21-22). B wees A af: SCHOLO_1_D1 "Large" (fout: Powerful = Blasting 300), STRAT_13_D2 snare, STRAT_19_D1 45 min.
- Controleronde rond op 17 dec (R1-R12).

## Wacht op Rob (nieuwe spelerteksten, NIET gebouwd)
DAL_8_T aanvulling (achter een muur tegen de polymorph), KROL_2_T aanvulling (enrage bij lage health), BMAW rares
Mopes (npc 247412) en Sabella No-Eyes (npc 269151) als eigen bazenkaart, Impaan vóór Withermaw in de lijst,
optioneel THANES_3_D2 "and stuns him", EXCAV_4_T "The tank turns it away from the group."
