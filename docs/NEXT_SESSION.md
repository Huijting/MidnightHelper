# Midnight Helper — waar we staan

✅ **Rob: CF-description plakken — GEDAAN 30 nov (via Sparring)** — `CURSEFORGE_DESCRIPTION.md` is bijgewerkt voor
5.14.0 (30 nov, op Robs vraag "is er een nieuwe description ??" via Sparring): What to press per klasse (Keep on, rij voor
meer vijanden, When needed, class-quest-regel), pijl volgt de keten, trainer-melding (Cat Form → Shred), Train all tweede
klik, beroepen-tools één keer. CurseForge → project → Description → Markdown → alles vervangen → opslaan.

## ▶▶▶ 1 dec middag (Bouwchat 01-12): WACHTRIJ beginnersvragen Forever — Robs go (via Sparring), geen tag

Rob (voor de lunch, via Sparring): *"Zoek eens even goed rond ... dat als ik volgende keer weer een andere ga proberen te
levelen, dat ik niet weer tegen diezelfde vragen aanloop"* en *"Tot die tijd heb je de go. Eventueel ook voor het maken
van dingen die eigenlijk best wel heel erg logisch zijn."* Bron per punt: `C:\Users\RobHu\Tools\verhuizing\
beginnersvragen-forever-2026-12-01.md` (secties per class) + Sparrings berichten 1 dec (lijst 1-6). Elk punt zelf
nameten vóór bouwen; gidsen oneens = opties; clientnamen per taal meten; per brok testpunt; class-controleronde per
class NA zijn aanvulling (releasepoort). Volgorde (Sparring): F1-F4 eerst, dan Hunter, Algemeen (rijden op 40 bovenaan),
dan Warlock/Paladin/Mage/Priest-gaten, Warrior/Rogue, Shaman/Druid. Find-categorieën (Pet trainer, Stable master,
Riding trainer) na de tekstrondes. Growl-waarschuwing naar Forever = keuze voor Rob (PetTauntProbe.lua staat NIET in
de Forever-toc, GEMETEN).
Stand (bijwerken bij elke commit):
- ✅ (Bouwchat 01-12 (4), Sparrings volgorde na Robs go "tot je echt helemaal niet meer verder kan"):
  - Shaman Water Breathing 131 → Shiny Fish Scales 17057 en Water Walking 546 → Fish Oil 17058 in MADE_SUPPLIES
    (ForeverClassVendors.lua): reagent-regel zonder verkoper-klik. forever_classvendors.py leest nu BaseLevel of
    SpellLevel (was alleen BaseLevel = 0 voor die twee).
  - frFR ForeverHowToPlay: "Premiers soins" → "Secourisme" (SkillLine 129/2942 frFR, GEMETEN; de andere frFR-bestanden
    hadden het al goed). Itemnaam "Trousse de premiers soins" ongemoeid. Sweep van alle beroepsnamen (mh-sweep, 14 beroepen × 6
    talen, SkillLine 71139): deDE/esMX/ptBR/ruRU 0 verschillen; frFR Ingénierie al goed. OPEN, niet aangepast: esES
    heeft per beroep TWEE SkillLines: 182 "Botánica" + 2944 "Herboristería", 197 "Costura" + 2948 "Sastrería"
    (GEMETEN); het pack gebruikt meest de tweede. Welke het esES-beroepenvenster toont = niet gemeten (in-game:
    GetProfessionInfo-naam op een esES-client). frFR 129 én 2942 = "Secourisme", dus daar was het zeker.
  - Earth Shock rank 1 als goedkope interrupt: alleen testpunt (TESTLIJST 1 dec), nog niets gebouwd.
- ✅ GEBOUWD (Bouwchat 01-12 (5), Robs go via Sparring "tot je echt helemaal niet meer verder kan"), NIET in het spel
  gezien: testpunten TESTLIJST "1 dec (avond)".
  1. Lijst 7 punt 1 + Hunter 10: Find kreeg 4 categorieën, elk alleen voor de class die ze nodig heeft
     (ForeverVendors.lua CATS `classes`): Pet Trainer + Stable Master (Hunter), Demon Trainer (Warlock), Portal Trainer
     (Mage). Ook in "Which city?" (ForeverCityServiceRows). Aliassen `/mh vendor pet|stablemaster|demon|portal`. Data:
     ForeverCitySpots.lua kinds pettrainer (17), demontrainer (12), portaltrainer (6), stable (46), GEMETEN mh-research
     1 dec (Wowhead Forever-tooltip, spawn-midden, Zygor NPCData-controle; HandyNotes_ClassTrainers alleen vergeleken).
     Categorienamen = NPC-ondertitel per taal (Wowhead per locale GEMETEN, niet in de client). De class-trainer-pijl
     (ForeverTrainer.lua `not node.kind`) blijft ze bewust overslaan: de pijl zit nu op de Find-rij.
     Open: geen stable master gevonden in Stonetalon Peak, Light's Hope, Valanaar/Shen'dar, Riverglades, Hyjal,
     Azshara-dorpen; Banteazo 228176 (Moonglade) weggelaten (geen ondertitel op Wowhead); welke stad elke portal trainer
     leert = AFGELEID (eigen stad); Penny 9982 (Redridge) 21.53 gekozen boven Zygor 26.80 (AFGELEID Forever-kaartmaat);
     Killium 10061 side A = AFGELEID. Venster `/mh vendor` (660x480) had al meer knoppen dan hoogte (oud, niet vandaag).
  2. Lijst 7 punt 2: Troll-warlock krijgt de Orgrimmar-ketens op 20/30/40 terug (ForeverClassQuests.lua WL_ORC =
     ORCTROLL). Wowhead Forever zegt nu "Orc, Undead, Troll" op 1507-1513/1515, 6560x, 2996/3001/180x, 3631 (GEMETEN).
     Bijvangst, niet aangepast: imp 1485 / voidwalker 1501+1504 race-masks verschillen per bron (SP/QDB/WH).
  3. Lijst 7 punt 3: Skyborne-druid keten "moonglade" (spell 18960): H 94911 Muln Earthfury → Turak → 94913 → Dendrite;
     A 94912 Alfina Nightgaze → Sheldras → 94914 → Dendrite. 94912 → 94914 en "leert Teleport: Moonglade" = AFGELEID.
     NPC_NAMES voor 259118/270459/5504 in 6 talen GEMETEN (Turak als controle).
  Controlerondes per class: later (Sparring), niet vandaag. ⚠️ Releasepoort: de nieuwe Find-teksten (SUB_*) en de
  ketens zijn class-teksten → class_check + controleronde vóór een release.
- ✅ STAP 4 GEBOUWD (Bouwchat 01-12 (4)): Warrior/Rogue/Shaman/Druid-gaten + COMMON "healing potions via First Aid" in
  ForeverHowToPlay.lua (korte blokken), uit `C:\Users\RobHu\Tools\verhuizing\GATEN_WAR_ROGUE_2026-12-01.md` en
  `...\GATEN_SHAM_DRUID_2026-12-01.md`. Fout gerepareerd: Rogue "You move at half speed" gold alleen rank 1 (DB2
  1784-1787: -50/-40/-35/-30%). Bewust niet: Redirect (niet bewezen leerbaar), tankwapen-snelheid, "vecht tegen
  geel/groen", Earth Shock rank 1 als interrupt (Robs macrotest nodig), Flametongue/Windfury Totem (alleen gidsen),
  Int/Natural Shapeshifter (gidsen oneens), Polymorph bij "een vorm bevrijdt je". Vertaald door 2× mh-writer (namen
  uit de gamedata-cache). Open uit het Shaman-rapport: reagent-regel Water Breathing 131 → Shiny Fish Scales 17057 en
  Water Walking 546 → Fish Oil 17058 (geen verkoper; generator forever_classvendors.py r.137 leest alleen BaseLevel = 0
  voor die twee). Releasepoort: controleronde per class nog te doen.
  Open uit de vertaalronde: frFR schrijft overal "Premiers soins" (spell 3273), maar het BEROEP heet in SkillLine
  129/2942 frFR "Secourisme" (GEMETEN cache 71139) — pack-breed nakijken, ouder dan vandaag. deDE: Pick Lock-knop
  "Schloss knacken" vs skill 1809 "Schlossknacken" (spell van Pick Lock zelf niet gemeten).
- ✅ GEBOUWD (vaste ja; Rob via Sparring: "ja goed zo"): 3 fouten in "Wat druk je in". (1) ShortSitu toonde alleen de
  vraag → "Nog geen Rage?" las als "druk 1". Nu: de hele zin als er na de vraag meer dan 4 woorden staan (zonder
  spellnamen en haakjes). (2) HS_RAGE en BEAR_RAGE staan op het paneel onder "Volgorde nu" (data.orderNotes), niet in
  "Als het nodig is"; class_check_dump geeft ze als U/FU-regels door (C1 blijft werken). Tekst ongewijzigd. (3) Kop
  FORDER_H_KEEP_RENEW ("opnieuw zetten als hij weg is") zodra er een buff met duur bij staat; stances/auras/forms/
  aspects/tracking houden "Laat aan staan" (KeepIsToggle, op Engelse naam). Battle Shout 3 min GEMETEN (SpellMisc 6673
  DurationIndex 25 = 180000 ms). 7 talen zelf vertaald. NIET in het spel gezien: testpunt TESTLIJST 1 dec.
- ✅ GEBOUWD (Bouwchat 01-12 (4), Robs vraag via Sparring, letterlijk: "dat ik kan doen alsof ik me ga looten ... maar dat
  hij dan toch de database vult", daarna ":)"): ForeverGatherSpots.lua bewaart een plek ook bij een rechtsklik ZONDER
  beroep. UI_ERROR_MESSAGE-tekst vergeleken met client-strings (UNIT_SKINNABLE_HERB/_ROCK, ERR_USE_LOCKED_WITH_SPELL_S
  en _KNOWN_SI + spellnaam 2366/2575; GEMETEN GlobalStrings 71139; alleen enUS in het spel gezien, andere talen
  AFGELEID). Node = laatste GameObject uit de tooltip-data (Object) of PLAYER_SOFT_INTERACT_CHANGED, binnen 3 s.
  `/mh gather` toont de beslissing + laatste node. forever_nodes.py scant nu ook 656100-656300: GEMETEN (Wowhead Forever-tooltips)
  656160 Wilted Peacebloom en 656161 Stunted Silverleaf, herb skill 1; ForeverNodeSkillData.lua nu 76 nodes. NIET in het spel getest: testpunt TESTLIJST 1 dec.
- ✅ STAP 3 GEBOUWD (Bouwchat 01-12 (4), 1 dec, Robs go via Sparring): gaten Warlock/Paladin/Mage/Priest + COMMON
  mana-regel (5 seconden) in ForeverHowToPlay.lua (korte class-blokken, niet de ROLES), uit de twee GATEN-rapporten.
  Warlock: soul bags ("de gidsen zeggen"), healthstone weggeven, Soulstone 30 min, Subjugate Demon 30, Felsteed 40 +
  Apprentice Riding (Blizzard 9 nov), Dreadsteed 60 + Journeyman (25 nov), Fear-fout. Paladin: Crusader-Judgement,
  Judgement/HoJ 10 yd, HoJ 1 min, BoP vervangt je blessing, Redemption veel mana, Plate Mail bij de trainer + paard op
  40, Charger 60. Mage: Polymorph-types, Nova breekt door Blizzard (13 nov), Conjure 2/cast +2/level, Well Fed, Blink,
  Evocation 8 min, armor-keuze, Arcane Brilliance-boek 56, Immune. Priest: race-spells uitgelegd, PW:S pushback +
  rage (Blizzard 30 sep), Inner Fire 20, Psychic Scream-risico, Fear Ward, Mind Control, Codex-naam. Bewust NIET:
  Warhorse-riding (bronnen oneens), drop-plekken boeken, Dalaran-trainer, BoP-niet-op-tank, frost-immune mobs.
  Vertaald door 2× mh-writer (7 packs). ⚠️ Releasepoort: class_check + controleronde per class nog te doen.
- ✅ DEMON-KNOP (Bouwchat 01-12 (3), vaste ja, Robs test 1 dec: icoon zei "Summon Imp" terwijl hij alleen was):
  ForeverBuffs.lua PickDemon/DemonAdvice: eigen keuze eerst; anders alleen + Voidwalker bekend + Soul Shard (item
  6265, GEMETEN in CLIENT_NAMES_FOREVER) = Voidwalker, groep of geen shard = Imp; reden in de zin onder het icoon
  (MBUFF_PET_WHY_SOLO/GROUP/NOSHARD, 7 talen + nl, zelf vertaald). Keuze onder nieuwe sleutel warlockDemon2: de oude
  bewaarde ook de Imp van level 1-9. Een summon telt alleen als keuze als hij afwijkt van het advies; het advies volgen
  wist de keuze. `/mh buffs` toont de beslissing. NIET in het spel gezien: testpunt TESTLIJST 1 dec.
  ✅ Rob testte solo: goed (2 screenshots, via Sparring). Groep en geen-shard nog niet getest.
- ✅ GEBOUWD, Robs ja via Sparring (letterlijk: "Ja, de welkomkaart is een absolute topper. En de goal [Growl] staat
  aan de groep is ook absoluut een topper. Dus zeker doen."):
  - Welkomstkaart "5 things to know" (NewChoices.lua id fivethings, per character, vanzelf t/m level 15, `/mh new`
    altijd): ranks/trainer, elite, rested XP, doodgaan, sparen voor rijden; knoppen naar What is what-onderwerpen en
    Find riding. Bewust NIET Sparrings "één vijand tegelijk / eten" (geen gemeten onderwerp) en niets uit Algemeen 3-9.
    Vertaald door mh-writer (namen uit FWIW_* per pack); itIT-blok met Engelse namen (Forever-itIT-client is Engels).
  - Growl-waarschuwing op Forever: PetTauntProbe.lua nu ook in MidnightHelper_Camelot.toc (⚠️ HERSTART). Taunts =
    Growl 2649, Torment 3716, Suffering 17735 (Wowhead Forever-tooltips "Taunt…", GEMETEN 1 dec), op Forever ook op
    NAAM (veel rank-id's). Geen rolcheck voor jezelf op Forever (hunter/warlock tanken niet: AFGELEID); rol "NONE"
    van anderen = onbekend = toch melden. NIET GEMETEN: of GetPetActionInfo op Forever de autocast-vlag geeft (1/nil
    of true/false; beide geaccepteerd) → testpunt `/mh pet`.
- In-game testlijst ververst (1 dec 15:38, was 21 nov); Robs 4 vinkjes uit het spel eerst in TESTLIJST gezet.
- ✅ GEBOUWD, Robs ja via Sparring ("En ja op je vraag over die region-regel onderin de do-this naam"): een eigen regel
  boven het geld in Do this now (ForeverDoNow.lua SupText, data ns.ForeverClassSupplies in ForeverClassVendors.lua):
  icoon + aantal van wat je class NU gebruikt (reagents van bekende spells uit FOREVER_CLASS_REAGENTS, ammo bij een
  boog/geweer, Soul Shards vanaf 10). Rood = 0 (ammo < 200), oranje < 5 (eigen keuze). Tooltip + klik naar Find.
  Zelfde schakelaar als de reagent-regels. Eigen regel omdat de geld-rij al vol is (W 300). Sparrings Blinding Powder
  (34) zit niet in de DB2-data van FOREVER_CLASS_REAGENTS, dus niet getoond. Vertalingen zelf gemaakt.
- STAP 3 deels: rapport Warlock/Paladin binnen (`C:\Users\RobHu\AppData\Local\Temp\claude\GATEN_WL_PAL_2026-12-01.md`).
  ✅ Fout gerepareerd (vaste ja): Retribution-60 "the Charger quest (Alliance)" → "(Human, Dwarf and Forsaken; it also
  teaches Journeyman Riding)" in 8 talen; Journeyman Riding per taal GEMETEN (SpellName 33391 wowf 71139: de Geübtes
  Reiten, fr Compagnon cavalier, es/esMX Oficial jinete, pt Profissional de Montaria, ru Верховая езда (подмастерье)).
  Rasnamen = zoals die packs ze al schreven. Drain Soul-claim van ronde 1 verworpen (DB2: kans per tik).
  Rest van de gaten (soul bags, Healthstone, Soulstone, Subjugate Demon, Felsteed/Dreadsteed-riding, Seal of the
  Crusader, BoP, Redemption, Plate Mail bij trainer): ✅ gebouwd 1 dec (zie STAP 3 bovenaan) — releasepoort blijft.
- Reagent-regel: Blinding Powder erbij voor Rogues (Blind 2094 → item 5530, SpellReagents 71139 GEMETEN), zonder
  verkoper-klik (zelf maken). Priest zat er al in (Prayer of Fortitude → Holy/Sacred Candle, vanaf 48).
- ✅ ALGEMEEN 3-9 + RIDING: tweede ronde klaar en vergeleken → `C:\Users\RobHu\Tools\verhuizing\algemeen3-9-beide-eens-01-12.md`.
  Gebouwd: 7 What is what-onderwerpen (GROUPFIND, COLORS, BAGS, ARMOR40, SLEEPBAG, FIRSTAID, RIDING; enUS +
  WIW_TOPICS in ForeverOverview.lua), vertaling door mh-writer. Niet gebouwd (nog open uit de lijst): Do this now-tips
  op 14 (sleeping bag) / 40 (mail/plate) en de schedel. Rapporten gekopieerd naar `C:\Users\RobHu\Tools\verhuizing\`.
- ALLE DRIE RAPPORTEN BINNEN (scratchpad `C:\Users\RobHu\AppData\Local\Temp\claude\`): ALGEMEEN3-9_RONDE2_2026-12-01.md,
  GATEN_WL_PAL_2026-12-01.md, GATEN_MAGE_PRIEST_2026-12-01.md. Mage/Priest: geen foute zin, wel gaten (5-secondenregel,
  Conjure 2/cast +2/level, Polymorph-types, Inner Fire 20, PW:S geen pushback + geen rage-verlies, Fear Ward-uitleg …).
- LOOPT: tweede ronde Algemeen 3-9 + Riding (mh-research, zonder ronde 1), en gaten-check Warlock/Paladin en
  Mage/Priest (rapporten komen in de scratchpad, worden naar `C:\Users\RobHu\Tools\verhuizing\` gekopieerd).
- ✅ GEDAAN + gepusht (commit "Hunter beginner questions …"): F1 (Priest: Fear Ward-zin weg), F2 (Warlock: Ritual of
  Summoning herschreven), F3 (Portal Trainer), Hunter 1-9/11-15 in How to play (nieuwe sectie "Your pet", Cheetah,
  Tracking, Feign Death, Hunter's Mark-opties, 2 beginnersfouten, Improved Tracking), FWADV_HUN_4 (ammo slepen),
  FWIW_PETTRICKS_B (Beast Training-tab + Alliance-trainers). 7 talen (mh-writer), namen GEMETEN; niet gemeten en door
  de vertaler gekozen: "meeting stones", "dazed", Xao'tsu per taal, de/fr-NPC-namen (Wowhead gaf Engels). Hunter-punt
  10 (Find-categorieën) en de Growl-waarschuwing op Forever: open (zie boven).
- F4 ONDERZOCHT (mh-research, rapport `C:\Users\RobHu\Tools\verhuizing\F4_undead_charger_2026-12-01.md`): de Forsaken
  Charger-keten is compleet in Forever (12 quests 97174-97186, QuestV2 71139 GEMETEN; spelers + Blizzard-hotfix 25 nov
  "Justice and Retribution"). Beloning mount 3001 / spell 1296534 (teach 1296537 geeft ook Journeyman Riding 33391).
  Nieuwe NPC's: Zayus 5994, Nathanos 11878, evt. Alodan 246344. AFGELEID: inlevering 97182/97185 en gever 97183
  (in dungeons). ✅ F4 GEBOUWD (Bouwchat 01-12 (2), 1 dec): keten "charger" Horde/UD, strict, spell 1296534, 11
  stappen (97186 binnen 97182) in ForeverClassQuests.lua; nieuwe plekken Zayus 5994 (Wowhead, 35.5,87.4) en Nathanos
  11878 (Zygor 1423 22.23,63.52) + hun namen in 6 talen (Wowhead Forever, GEMETEN). Teksten = de bestaande Alliance-
  FCQ_OBJ_PA_*-sleutels; ptBR SATCHEL noemde "Lorde Grayson" → algemeen gemaakt. Oude header-opmerking bijgewerkt.
  fcq_check: 0 fouten, 348 sleutels compleet (GEMETEN). Testpunt in TESTLIJST (4 AFGELEIDE punten). Niet gedaan:
  Alodan 246344 als extra gever (zelfde quest-id, niet nodig). Releasepoort Paladin (controleronde) blijft gelden.
- RIJDEN OP 40 ONDERZOCHT (rapport `C:\Users\RobHu\Tools\verhuizing\RIDING40_2026-12-01.md`): Apprentice Riding 33388
  (teach 33389), Journeyman 33391; "Learning to Ride" = 9 quests, één per ras (97170, 97018, 97188, 97074, 97194, 97200,
  97203, 97204, 97205 Skyborne), trainer/verkoper per ras met NPC-id + Zygor-coördinaten in het rapport; eerste mount
  gratis, training ~100 g (90 bij Honored; serverfeit = "about"). ⚠️ CORRECTIE op Sparrings lijst: Blizzard 9 nov =
  alleen de Warlock-quest op 40 (Felsteed) geeft riding; 25 nov = level 60 voor beide classes. Voor de Paladin op 40
  GEEN Blizzard-regel, en spelers melden dat Alliance-paladins 33388 dan NIET kennen. Dus niet "nooit betalen" voor
  paladins; niet alleen op 33388 vertrouwen. ERR_NO_RIDING_SKILL zegt in Forever nog "level 10": niet hergebruiken.
- ✅ ALGEMEEN 1+2 GEBOUWD (Bouwchat 01-12 (2), 1 dec): rijden op 40. ForeverCitySpots.lua: 9 rij-trainers (kind
  "riding", Zygor-coördinaten, race-token) + ns.ForeverRidingTrainerOf. ForeverVendors.lua: Find-categorie "Riding
  Trainers" (svc riding, jouw ras gemarkeerd FCITY_RIDING_YOURS, alias /mh vendor ride). ForeverDoNow.lua: 30-39 tip
  "sparen", 40+ to-do met de zone van je eigen trainer (geen NPC-naam: data = Engels), Warlock-zin (Felsteed-quest,
  Blizzard 9 nov), Felsteed bekend maar geen riding = "summon hem één keer" (Blizzard-ontwikkelaarsnoot), Paladin =
  eerlijke "niet zeker"-zin. ACTS.riding = Find + pijl. Riding bekend = 33388 of 33391 (Knows). 9 sleutels in 7 talen
  (zelf vertaald, niet door een moedertaalspreker nagekeken); questnaam per taal en "Honored" GEMETEN (Wowhead /
  GlobalStrings 71139), esMX-overlay apart. Prijzen = "about" (niet door Blizzard gepost). Offline: syntax 12
  bestanden OK, 9 trainers per ras gevonden, %s-tellingen kloppen. NIET offline getest: de Do-this-now-regel zelf.
  ⚠️ Releasepoort: de Warlock/Paladin-zin is class-tekst.
- ALGEMEEN 3-9 ONDERZOCHT (1 ronde mh-research, rapport `C:\Users\RobHu\Tools\verhuizing\ALGEMEEN3-9_2026-12-01.md`),
  NOG NIET GEBOUWD. What is what-regel = twee onafhankelijke rondes eens → eerst een tweede ronde (andere helper, zonder
  het eerste rapport), dan bouwen. Kern: geen Dungeon Finder, listing-tool (toets I volgens beta-bron, naam oneens:
  Looking For Group / Group Finder); kleuren kloppen maar grijs-grens oneens (vast 5 of formule); rugzak 16 + 4 met
  Authenticator+SMS (Wowhead zegt 20 voor iedereen: conflict), Reagent Bag-vak bestaat; Mail/Plate MinLevel 40
  GEMETEN (prijs oneens); Cozy Sleeping Bag = GEEN tas maar XP-item 211527 (+1%/stack, max 3), de 12-vaks tas = Old
  Toolbox 221498, keten start bij objecten (79007/79008…); First Aid/Cooking NIET gratis (1 zilver), Minor Healing
  Potion zit in Forever onder First Aid (DB2). 4 dingen alleen in het spel te meten (staan in het rapport).
- Ook open: What is what "Riding" (feiten uit 1 ronde; tweede ronde nodig).
- VOLGENDE: rest van lijst 2-7 (Hunter-woorden meten, Warlock/Paladin/Mage/Priest-gaten …). Oud: Algemeen 1 (Do this now-regel op 40 + Find-categorie "Riding trainer"). Onderzoek loopt
  (mh-research, 1 dec middag): rapporten komen in `C:\Users\RobHu\Tools\verhuizing\F4_undead_charger_2026-12-01.md`
  en `...\RIDING40_2026-12-01.md` — eerst daar kijken, niet opnieuw laten zoeken.
- ✅ GEMETEN (Bouwchat 01-12 (2), 1 dec) de 4 woorden: "Dazed" = SpellName 15571 per taal (de Benommen, fr Hébétement,
  es/esMX Atontado: klopten; ptBR "tonto" → "Estonteado", ruRU "головокружение" → «Замедление»). "Meeting stone" =
  GlobalStrings ERR_MEETING_STONE_* (de/fr/pt/ru klopten; esES+esMX "piedras" → "rocas de encuentro"). Pet-trainers
  + Präriewolfalpha per taal (Wowhead Forever) en 9 plaatsnamen (AreaTable 71139): alles klopte behalve ruRU
  Xao'tsu → "Ксао'цу". Klaar voor de controleronde Hunter (releasepoort).
- F3 gedaan (Engels + vertaling in deze ronde): teleports/portals van de Portal Trainer van die stad (Wowhead Forever
  3567→Thuul 5958, 3561→Larimaine Purdue 2485, GEMETEN; class trainer niet = AFGELEID, testpunt). Code: LearnNow
  plakt FHOWTO_EARLY_PORTAL_FMT met de stadsnaam uit C_Map.GetAreaInfo (PORTAL_AREA). F4 (Undead Charger) nog open.
- Hunter-feiten GEMETEN (mh-research): Track Beasts lvl 1, één tracking tegelijk; Improved Tracking 24293 = +5%
  schade tegen het gevolgde type; Feign Death 6 min; Tame Beast 20 s/armor -100%/60% basismana/"lose the beast's
  attention"; Revive Pet 10 s/100%/15%; Dismiss −50 geluk. Pet trainers A: 2879 SW, 10090 IF, 10089 Darn, 258930
  Goldshire, 2878 Kharanos; H: 3688, 10086, 10088 Org. Portal trainers: 2485, 5958, 2489, 4165, 5957 (staat in TB),
  2492.
- Open meting: verbruikt Forever ammo? (testpunt).
- Lijst 7 (lokale addons, achteraan): (1) pijl naar pet-/demon-/portal-trainers: ForeverTrainer.lua r.1150
  `not node.kind` en ForeverTrainerSpots.lua r.8 slaan die soorten uit HandyNotes over; zonder HandyNotes een eigen
  lijst met npc-id's uit Zygor (portal: 2485, 2489, 4165, 5958, 2492, 5957; demon o.a. 6376, 12776, 5749; pet: zie
  rapport) — lost ook de Find-categorieën op. (2) Troll-warlock keten 20/30/40 (MHQ r.325-328 sluit uit; Spoken
  SP:1326 quest 1507 hele Horde, SP:4805 quest 98575): opnieuw meten, bij zekerheid uitsluiting weg. (3) Skyborne-druid
  Child of Nature (H 94911, A 94912) + Moonglade 94913/94914: bouwen in MHQ. (4) Rogue Lockpicking-oefenplekken + Thieves'
  Tools (Gerald Crawley 3090). (5) Alleen idee: voer-check pet, Claw/Dash-rangen door temmen, Warrior-pantserketen 20,
  Tiara of the Deep, Cloak of the Divine Storm, Polestar-ideeën (Restock-knop, kaart per keten).

## ▶▶▶ 1 dec (Bouwchat 01-12): Warlock-demonen uitgelegd (`/reload`; geen tag) — ⚠️ CLASS-TEKST: releasepoort

- Rob (via Sparring): *"moet ik die nu standaard gebruiken ? … moet ik ook meer leren nu voor de pets van een warlock ?"*
  Feiten: twee mh-research-rondes van Sparring (eens) + twee eigen meet-rondes (mh-research) voor de namen.
- How to play WARLOCK "Your demon": 3 nieuwe regels (welke demon; demon-spells = boeken/Grimoire bij de Demon Trainer,
  8 trainers met plaats; Voidwalker-boeken 16/18/20/24, Torment rank 2 meteen op 20). Drain Soul: shard-kans tijdens de
  schade, shards stapelen niet. Demonology "- 10:"/"- 20:": "book". "Wat druk je in": FHOWTO_EARLY_VWSOLO_FMT (Summon
  Voidwalker met de echte toets via LiveD, Summon Imp in een groep; client-namen 697/688).
- 7 vertalingen door mh-writer, namen GEMETEN: spells/items/plaatsen DB2 Forever 1.60.1.71139 (ook AreaTable.esMX
  bestaat, eerdere aanname "geen esMX" klopte niet voor deze build), NPC-namen + ondertitels Wowhead Forever. Let op:
  Forever deDE houdt "Undercity"/"Ironforge" Engels; frFR Firebolt = "Eclair de feu" zonder accent; ptBR ondertitel
  "Treinamento de Demônios" (Wowhead-patroon, de client zegt elders "Instrutor": NIET in een ptBR-client gezien).
  Dorpen Goldshire/Kharanos/Razor Hill/Brill: AFGELEID uit coördinaten naast de herbergier.
- 🔴 Releasepoort (Rob 30 nov): vóór de volgende release class_check schoon + een controleronde Warlock (1-60).
  Sparring 1 dec: die ronde NIET nu, maar één keer per class zodra de beginnersvragen-aanvullingen (8 helpers, lijst
  per class volgt van Sparring) erin zitten.
- ✅ esMX-plaatsnamen nagelopen (Sparring, vaste ja): AreaTable esES vs esMX 71139 = 122 verschillen (GEMETEN, cache
  gamedata). Gezocht in ForeverClassQuests_esES/esMX, ForeverHowToPlay_esES/esMX en esMX.lua: 4 namen komen voor.
  Gerepareerd in de esMX-overlay: "La Muralla de Cringris" (was Cringrís) en FCQ_CHAIN_PA_KEEP "Fuerte de Bandarion"
  (nieuwe esMX-regel). Al goed: Isla Zephras (3 regels in de overlay), "La Marra" voor The Maul; Dire Maul = "La Masacre"
  in esES én esMX (2557/2577), dus de dungeonregels kloppen. Niet doorzocht: Forever-esES-teksten buiten die 5 bestanden.

## ▶▶▶ 1 dec (Bouwchat 01-12): /mh macros zonder "Ctrl = maken" bij Healthstone/Soulstone (`/reload`; geen tag)

- Rob testte A+C: *"ja werkt :)"* (afgevinkt). B-testpunt (drankje bijvullen) nog open.
- Sparring (vaste ja): de Handy-macros-rij Healthstone zonder Ctrl-regel, en Soulstone/Mana Gem nalopen.
  GEMETEN: ItemSparse wowf 1.60.1.71139 MaxCount = 1 voor 5512/5509/9421 (Healthstone), 5232/16896 (Soulstone),
  5514/8008 (Mana Gem). Dus "Ctrl = nog een steen maken" kon nooit iets doen → weg bij Healthstone en Soulstone
  (ForeverMacros.lua + FMAC_C_WARLOCK_* in 7 talen). Mana Gem NIET veranderd: daar is Ctrl = Evocation, een andere
  spell; dezelfde Ctrl-valkuil als alle "Ctrl throughout"-rijen (r.482, /mh macros keys waarschuwt).

## ▶▶▶ 1 dec (Bouwchat 01-12): healthstone A+B+C (`/reload`; geen tag)

- Meting eerst (GEMETEN in Robs SV en macros-cache): Ima Warlocky heeft MH's 12x4-blok (account-stijl 12x4, export
  layout=12x4). Healthstone = Ctrl-C (vast item-vak), Shift-T hoort bij het oude blok. Er was geen "MH+ Healthstone":
  die maakt alleen de Make-knop in /mh macros. 15 macro's, 3 vrij.
- Rob (via Sparring): *"A, B, and C."*
  - A: `ForeverBlock_Warlock.lua` STONE_CMD op keys["SHIFT-T"] en keys12["CTRL-C"] (cmd.textFn: steen in tas =
    `/use item:<id>` uit FOREVER_CONSUMABLES.hs, anders `/cast <Create Healthstone>`). BEWUST zonder `[mod:ctrl]`: op
    Ctrl-C is Ctrl altijd ingedrukt. `ForeverBlock.lua`: BodyRaw kent cmd.textFn; ForeverKeyBlockBuild slaat een
    `fallbackFixed`-key over als alle macroplekken vol zijn (dan het item; trace in /mh block why);
    `ns.ForeverRefreshDynamicMacros`.
  - B: `KeyBlock.lua` watcher ook op BAG_UPDATE_DELAYED (pcall), zelfde 2 s-wachten, CheckNew wacht op einde gevecht,
    herschrijft eerst de tas-macro's. MissingRows: een item op een vast vak telt als vrij als daar nu een macro hoort
    (anders kwam de macro op een andere toets). Geldt ook in Midnight voor vaste vakken.
  - C: `ForeverHowToPlay.lua` StoneLines (+ `ns.LiveKeyForAction` in LiveKeys.lua): healthstone- en drankregel met de
    echte toets; namen = client-namen op runtime (GetItemNameByID / GetSpellName). 4 sleutels FHOWTO_EARLY_ITEM*/HSMAKE*
    in 7 talen (de/fr/es/pt/ru zelf vertaald).
- ⚠️ Gevonden, NIET gerepareerd: de Handy-macros-rij "Healthstone" (ForeverMacros.lua WarlockHealthstoneTpl) heeft
  `[mod:ctrl] = maken`; sleept iemand die naar een Ctrl-toets, dan maakt hij altijd en gebruikt nooit. Gemeld aan Sparring.
- Offline: stone_test 15/15 (A-tekst, C-regels). B en het plaatsen zelf NIET offline getest.

## ▶▶▶ 1 dec (Bouwchat 01-12): Robs uitslag na de herstart

- Rob (via Sparring): *"de eerste 3 zijn goed , de 4e geeft netjes aan dat ik hier te weinig heb gevonden (ik ben in
  orgrimmar op dit moment) en test dat zo in durator weer"*. Afgevinkt in TESTLIJST: keuzekaartje, ronde stipjes,
  skill-balk (Herbalism). Rondje: alleen de "te weinig"-melding gezien; het echte rondje in Durotar is OPEN.

## ▶▶▶ 1 dec (Bouwchat 01-12): eenmalige vraag verzamelplekken aan/uit (`/reload` genoeg ná de herstart hieronder; geen tag)

- Rob (via Sparring, letterlijk in IDEEEN.md): bij het aannemen van het beroep één keer de keuze aan/uit, met uitleg.
- Kaartje `gatherspots` in `NewChoices.lua` (kop = FGATHER_SW, tekst NEWC_GATHER_BODY met %s = FOV_SUB_QUIET),
  per ACCOUNT (de schakelaar `ns.db.foreverGatherOn` is per account). avail = `ns.ForeverGatherHasProfession()`.
  Bestaande spelers met het beroep: bij de volgende login (gewone login-ronde). Leren tijdens het spelen:
  `ForeverGatherSpots.lua` kijkt bij SKILL_LINES_CHANGED of je van geen naar wel een verzamelberoep gaat en roept dan
  `ns.NewChoicesCheckNow` (nieuw; zelfde wachtregels als bij login). GEMETEN in de code: met de schakelaar uit wordt er
  niets onthouden (LOOT_OPENED-pad), dus de uitleg zegt dat.
- AFGELEID: de venstertitel kan dan "New in this version" zijn (OpenMode: account-kaartje + eerder venster gezien).
  Sparring: "prima".
- Beroepsnamen in de uitleg GEMETEN (SkillLine 182/186, DB2 wowf 1.60.1.71139): de Kräuterkunde/Bergbau, fr
  Herboristerie/Minage, esES Botánica/Minería, esMX Herboristería/Minería (eigen regel in ForeverClassQuests_esMX),
  ptBR Herborismo/Mineração, ru Травничество/Горное дело.
- Offline: 27/27 (nieuw: geen beroep → geen vraag; Mining geleerd → 1×; skillpunt erna → niet opnieuw). Het venster
  zelf is NIET offline getest.

## ▶▶▶ 1 dec (Bouwchat 01-12): verzamelrondje + meegestuurde plekken (HERSTART: nieuw bestand; geen tag)

- Rob via Sparring (letterlijk in IDEEEN.md): routeplanner voor Mining/Herbalism met een knop, en zijn plekken bij een
  update meesturen, "niet in plaats van".
- Rondje: `ForeverGatherSpots.lua` (Candidates/Pick/Advance/RouteTick), pijl-owner `gather` (groen, NativeArrow
  OWNER_STYLE; NIET in de loslaat-bij-aankomst-lijst: het rondje gaat zelf door). Dichtstbijzijnde niet-bezochte plek
  op de huidige kaart; skillfilter via `FOREVER_NODE_SKILL` (onbekende node = mag); 15 yd = door, pluk binnen 40 yd =
  door; bezocht telt 600 s; alles bezocht → langst geleden. Neemt een andere route de pijl, dan stopt het rondje stil
  en laat die pijl met rust. Knop `f.loop` in `/mh skillup` (plek van de route-knop). `/mh gather route herb|ore`, `stop`.
- Meesturen: `Modules/ForeverGatherSeed.lua` (beide toc's, vóór GatherSpots; nu LEEG), `tools/build_gather_seed.py`
  (proefrun GEMETEN: Robs SV 3 spots op 1411). `SpotsOn(map)` telt seed op bij eigen plekken (dubbel binnen 1,2% = één
  plek), schrijft nooit in `ns.db`. `clear` wist alleen eigen plekken. Stap in RELEASE_CHECKLIST §1.
- Teksten: 8 sleutels FGATHER_ROUTE_* in enUS, nlNL, de/fr/es/pt/ru (ForeverClassQuests_*); de/fr/es/pt/ru zijn door
  ons vertaald, niet nagekeken door een moedertaalspreker. itIT valt terug op Engels (zoals FGATHER_SW).
- Offline: gather_test 9/9, gather_map_test 24/24 GEMETEN. De knop en de pijl in het spel: NIET getest.

## ▶▶▶ 1 dec (Bouwchat 01-12): ronde stipjes + skill-balk bij de verzamelberoepen (`/reload`; geen tag)

- Rob: a7280c8 werkt met én zonder OpenMap (screenshots via Sparring). De laag-reparatie was dus de oplossing
  (AFGELEID welke van de twee; beide staan erin).
- Rond (Rob: *"kunnen we van die vierkantjes rondjes maken?"*): elk stipje = klein frame met een donkere rand + gekleurde
  vulling, beide met het ronde masker `TempPortraitAlphaMask` (al in gebruik in ForeverStyle.lua op Forever); geen eigen
  plaatje. Kaart: maat max(8, canvasbreedte/110); minimap: 8.
- Balk (Rob: *"En ja, wat betreft de balken voor herbalism, mining, skinning en fishing."*): `GatherText` geeft nu ook
  de "nu"-regel en de skill; `Fill` toont dezelfde balk (50/125/200) en gebruikt de bestaande route-sleutels
  (FSROUTE_NOW_RANK/BOOK, FSROUTE_NEXT_RANK(_NOW)/BOOK, FSROUTE_RANK_WHAT). Rangen per 75 (cap + 75), Fishing
  Expert/Artisan = boek/quest-regel. Geen nieuwe tekstsleutels.
- Offline: 9/9 + 11/11 (nieuw: rond stipje = 2 texturen + 2 maskers). De balk is NIET offline getest.

## ▶▶▶ 1 dec (Bouwchat 01-12): FOUT geen stipje op Blizzards wereldkaart — reparatie + diagnose (`/reload`; geen tag)

Rob: minimap-stipjes ✅; op de grote kaart geen stipje, ook met OpenMap uit. Oorzaak NIET gemeten; twee kandidaten in
de code: (1) onze laag op canvas-level +20 onder Blizzards eigen kaartlagen (AFGELEID), (2) `shownMap` werd gezet
vóór de maatcontrole, dus een canvas zonder maat werd nooit opnieuw getekend. Beide gerepareerd: laag = hoogste frame
op het canvas +10 (gemeten bij elk tekenen, max 9000); zonder maat → `shownMap = nil` → OnUpdate probeert opnieuw.
`/mh gather` toont nu canvasmaat, canvas-level, hoogste frame, onze laag, en de positie van het eerste stipje.
Offline 9/9 + 10/10. Rob: stappen in TESTLIJST ("Wereldkaart, ronde 3").

## ▶▶▶ 1 dec (Bouwchat 01-12): verzamelplekken ook op OpenMap en de minimap (`/reload`; geen tag)

Rob: onthouden werkt (screenshot: node 1619 op 1411). Stipje niet gezien: *"Ik gebruik OpenMap … ook op de minimap
zetten. Allebei"*. `ForeverGatherSpots.lua`:
- OpenMap: alleen hun publieke `OpenMapAPI` aanroepen (MIT, niets gekopieerd). Gestitcht → elke opgeslagen plek via
  `WorldFromMap(kaart,x,y)` → `MapFromWorld(WorldMapFrame:GetMapID(),u,v)` op het canvas; laag boven `ArtTopLevel()`;
  hertekenen op `OpenMap_ViewChanged`/`StitchedChanged`. AFGELEID: de "host"-kaart = WorldMapFrame:GetMapID() (API.lua
  zegt dat de kaart eronder het beeld volgt). `CanvasFromWorldPos` bewust niet: yards in een volgorde waar OpenMap zelf
  beide probeert (Dungeons.lua r.2300).
- Minimap: plekken van je huidige kaart binnen de cirkel; yards uit `GetWorldPosFromMapPos` (afstand, dus volgorde maakt
  niet uit); minimapdiameter per zoom = klassieke waarden (AFGELEID, niet in Forever gemeten); rotateMinimap +
  GetPlayerFacing; 5× per seconde, alleen als de schakelaar aan staat.
- `/mh gather` zegt op welke kaart MH tekent (Blizzard/OpenMap) en waarom, en de minimap-stand.
- Offline: gather_test 9/9 + gather_map_test 10/10 (kaart, OpenMap, OpenMap geladen maar uit → Blizzard, minimap
  noord-boven en draaiend, buiten bereik, uit).
- Rob: *"Niet iedereen heeft open map natuurlijk, dus het moet ook op de andere manier wel kunnen blijven werken."* →
  OpenMap is een extra, nooit een vereiste: zonder OpenMap of met `IsStitched() = false` tekent MH op Blizzards kaart.

## ▶▶▶ 1 dec (Bouwchat 01-12): verzamelplekken op de kaart GEBOUWD (HERSTART; geen tag)

Rob via Sparring: *"ja bouwen maar"*. `Modules/ForeverGatherSpots.lua` (Camelot-toc na ForeverNodeSkillData):
UNIT_SPELLCAST_SUCCEEDED (Herbalism 2366/2368/3570/11993, Mining 2575/2576/3564/10248; DB2 wowf GEMETEN) + binnen 5 s
LOOT_OPENED → GetLootSourceInfo(1) GameObject-GUID veld 6 = node-id + spelerpositie → `ns.db.foreverGather.maps[map]`
= "kind:node:x:y:n" (x/y in 1/1000). Samenvoegen binnen 1,2%, max 400 per kaart. Stipjes = eigen textures op
`WorldMapFrame:GetCanvas()` (geen Blizzard-pinpools), alleen eigen beroepen, niet als GatherMate2 geladen is.
Schakelaar `FGATHER_SW` in Quiet helpers (standaard uit), `/mh gather [on|off|clear]`. Offline 9/9 (scratch
`gather_test.lua`). NIET getest: het tekenen op de kaart, en een ader (AFGELEID dezelfde weg). TESTLIJST 1 dec.
🔴 Rob, 1 dec (via Sparring): *"We gaan alleen zelf verzamelen :)"* — geen externe node-data in MH, nu en later
(IDEEEN.md "Forever beroepen (3)": waarom geen bron schoon is).

## ▶▶▶ 1 dec (Bouwchat 01-12): node-meting kruid gedaan (idee beroepen (3)); niets gebouwd

- Rob (via Sparring): `CAST 2366 Herbalism`, `LOOT true false GameObject-…-1617-… 1`, `[Silverleaf]`. GetLootSourceInfo
  werkt in Forever; node-id 1617 = Silverleaf (`ForeverNodeSkillData.lua`). Ader en vissen nog niet. In IDEEEN.md bij
  "Forever beroepen (3)" en in de TESTLIJST (met de twee /run-regels uit het archief, r.196-197). Keuze bij Rob.

## ▶▶▶ 1 dec (Bouwchat 01-12): Forever-uitslag Rob + skill per plant/erts (`/reload`; geen tag)

- Rob in Forever (via Sparring): Demon Skin a-1 *"1 staat goed"*; changelog alleen 5.14.0 + "Oudere versies" (screenshot);
  Skill up Herbalism zichtbaar en *"en hij update dynamisch :)"*. "Your quests here" nog niet te testen (geen quest).
- FOUT (Sparring zag het op de screenshot; GEMETEN in `ForeverNodeSkillData.lua`): "Met je skill 34: pluk … Mageroyal"
  terwijl Mageroyal 50 vraagt (Bruiseweed 100, Silver 75, Gold 155, Truesilver 230). Reparatie: `ITEM_NEED` in
  `ForeverSkillup.lua`; een item boven je skill krijgt "(from N)" (`FSKILL_GATHER_FROM_FMT`, 7 talen). Skinning en
  Fishing hadden dit niet (skinregel per skill; elke visband begint boven de minimumskill van de zone).

## ▶▶▶ 1 dec (Bouwchat 01-12): PTR-uitslag + Polestar-idee 4 stap 1 "Your quests here" (`/reload`; geen tag)

- PTR (Rob via Sparring: punten 2, 3, 4, 6a gezien). Punt 5 en 6b GEMETEN in de code, niet kapot: het campagneblok staat
  onderaan "This Week" in "Also handy" (standaard dicht, Robs keuze 21 okt); Vyranoth staat onder "Collected" als ✓
  zonder uitleg als je hem al hebt (AFGELEID dat Rob hem heeft). Mijn PTR-testlijst wees de verkeerde plek aan.
- Polestar-idee 4 (Rob: *"4 en 1+2 ja"*; alleen het idee, Polestar = GPLv3): `ns.ForeverDungeonQuestsInLog(map)` in
  `ForeverDungeonQuests.lua` + blok "Your quests here" bovenaan de bazengids (`ForeverDungeonGuide.lua`), met de
  doelregels van `C_QuestLog.GetQuestObjectives`; ververst op QUEST_LOG_UPDATE (0,5 s). Niet in het spel getest.
  Stap 2 (baas → quest-item) wacht op data (mh-research loopt) en op Robs `/run` ENCOUNTER_START/END-meting (TESTLIJST).
- Idee 1+2 GEBOUWD (later dezelfde dag): `ForeverSkillup.lua` `GATHER` + `GatherText`: per verzamelberoep een regel
  voor je skill-band (wat, welke zone, vanaf welk level) + de volgende band + knop "The way to <zone>". Bronnen en
  licenties: scratchpad `polestar_research.md` (mh-research 1 dec). Forever Nodes/GatherLite NIET gebruikt (GatherLite:
  GPL-3.0-melding sinds 8.2.0). "from level" = Zygor-levelgids-bracket (AFGELEID). Open: Forever-nieuwe nodes (Heavy
  Thorium, Marefoil, Demonsage, Death Lotus) zonder id; welk leer per band niet gemeten.
- ✅ Polestar `recorded.json` in `ForeverReagentSourceData.lua` r.14-20: GEMETEN bij de bron (GitHub fitzforge/polestar
  op commit 7ea56b6, THIRD_PARTY.md: "our own recordings", CC BY 4.0; LICENSE r.13: "Third-party components and data
  keep their own licences") en in Robs geïnstalleerde Polestar_Codex/LICENSE-DATA.txt ("Polestar's own recordings: CC
  BY 4.0"). MH's vermelding heeft titel, makers, bron-URL, licentie + link, wat veranderd is en "do not endorse". Mag
  blijven; niets aangepast (Sparring 01-12).
- Quest 3527 (Mosh'aru) alleen nog onder ZF: `QUEST_ONLY_IN` in `tools/build_dungeon_quests.py`, data opnieuw
  gegenereerd (precies 2 regels weg, GEMETEN met git diff --stat).
- TESTLIJST: PTR-punten Folio-intro, runen, Codex, campagne en Vyranoth afgevinkt; nulmeting 99509/99647 = false.
  Daarna ook PTR 1 (geen fout), 7 (Talebound bij Venomstones) en 8 (Aqir weg) afgevinkt (Rob: "geen fout meldingen",
  "7 en 8 ja"). Meetpunten A, B (na stap 6) en C: morgen 2 dec na het EU-onderhoud op de echte server.
- Stap 2 dungeons: inventaris klaar (56 quests met een baas-item, scratchpad `polestar_research.md` taak 3), nog niet
  gebouwd: wacht op Robs ENCOUNTER-meting. Data-noot: quest 3527 staat onder LBRS, ST én ZF (tabletten 1-2 = ZF).
- IDEEEN.md: beide ideeën met Robs woorden.

## ▶▶▶ 1 dec (Bouwchat 01-12): Demon Skin "D" (FOUT, Rob) + changelog alleen nieuw (`/reload`; geen tag)

- **Demon Skin "D"** (Rob, Warlock 9: *"de knop D is een movement key dus kan nooit demon skin zijn, hij staat op alt 1
  !!"*). Oorzaak GEMETEN in de code: `code = "D"` is in `ForeverHowToPlay.lua` het teken voor "blok D, geen vaste
  toets"; het paneel drukte dat af als toets (`ShortKey(k.code)`). Elke "D"-entry (blok-D-spells, KEEP_ALWAYS: armors /
  aspects / auras, Righteous Fury, Aspect of the Monkey) gaat nu door `LiveD`: de echte toets van de speler via
  `ns.LiveKeyForSpell` (label "Alt-1", icoon "a-1"), anders geen letter. Cache ververst op ACTIONBAR_SLOT_CHANGED /
  UPDATE_BINDINGS. Niet in het spel getest. Waarom Demon Skin niet uit het blok (Shift-Z) kwam: AFGELEID, Rob gebruikt
  (nog) zijn eigen indeling; niet gemeten.
- **Changelog** (Rob: *"Changelog, jouw advies"* → B): `Changelog.lua` toont alleen versies nieuwer dan
  `db.changelog.lastShownVersion` (anders `lastSeenVersion`; onbekend = alleen de nieuwste), knop "Older versions" /
  "Only what is new". Offline test 8/8 (scratch `cl_test.lua`). Midnight én Forever (zelfde bestand in beide TOC's).
- Frans: 3 runenamen met `’` zoals de client.
- Ochtendronde-regel (gids-addons: "wat kunnen wij leren?" + elke versie melden): NIET in `OCHTENDRONDE.md` gezet;
  CLAUDE.md zegt recepten alleen op Robs eigen woorden in deze chat. Gevraagd aan Sparring.

## ▶▶▶ 1 dec (Bouwchat 01-12): PTR-kopie, testlijst afgevinkt, Venomstones-regel, Folio-runenamen per taal (`/reload`; geen tag)

Na Sparring 01-12 (push = ja; Rob "1 ja" voor de Venomstones-regel; runenamen = vaste ja, bevestigde fout tegen 20 okt).
- e18955d gepusht en `copy_to_ptr.bat` gedraaid (GEMETEN: nieuwe code staat in `_ptr_`). PTR-testlijst naar Sparring.
- TESTLIJST: Venomstones-lijstje (28 nov), één venster/Back-Home (27 nov) en "Move MH elements" (26 nov) afgevinkt met
  Robs woorden; het kaart-deelpunt van 27 nov vervallen (Rob: "4 afgehandeld").
- `CODEX_VENOMSTONE_BODY` (9 talen): de crest-cap-regel is geen bolletje in "Where they drop" meer maar een eigen regel
  eronder (scratch `venom_move.py`, proefrun eerst).
- Oude Folio-runenamen: mijn restpunt was FOUT. De 13 namen stonden al goed in it/de/fr/es/pt via `fill()` in
  `Translations2026.lua` (GEMETEN: gelijk aan DB2 SpellName 12.1.7.71138; lint [3] vond het toen ik ze dubbel zette, dus
  teruggedraaid). Echt gerepareerd: de rij-titel `OMNIUM_ROW_LING` (stond "Rune of Lingering (…)" in 5 talen) en
  esMX-overrides voor alle 15 runenamen (esMX-client spelt anders dan esES). ru had alles al; nl/en blijven Engels.
  Open (klein): fr-fill gebruikt `'` waar de client `’` toont; beschrijvingen noemen soms "Lingering"/"Core Rune".
- Polestar (Forever) 0.4.3.1 → 0.4.4.1: `addon_updates` zag hem vanochtend WEL (+21 modules, plus nieuw
  Polestar_FreeMode); ik liet hem weg uit mijn samenvatting aan Sparring. Fout van mij, niet van het script.

## ▶▶▶ 1 dec (Bouwchat 01-12): patchdag 12.1.7 (VS) — Folio, Codex, campagne (`/reload`; geen tag; zichtbaar pas op 12.1.7)

Opdracht: Sparring 01-12 (vaste ja van Rob 30 nov voor bevestigde fouten; geen tag). Alles GEMETEN in live build
12.1.7.71138 (wago DB2) en Wowhead-tooltips van 1 dec.
- **Folio:** `OMNIUM_INTRO` zei op 12.1.7 nog "Five rows … All five". Nu `OMNIUM_INTRO_1217` (8 talen). Twee nieuwe rijen
  (`rows1217` in `OmniumFolioData.lua`): Rune of Empowerment 1324888 (TraitNode 113632, naast de stat-rij) en Rune of
  Critical Mass 1324904 (node 113576, nieuwe rij onder de capstone, die schoof naar y 3900). Beide zonder keuze. Welke van
  stap 6/7 welke rune opent is NIET gemeten → label "Step 6 or 7", en na stap 6 "one of these two is open now".
- **Codex** `CODEX_FOLIO_BODY_1217` (9 talen): stap 6 heet live "Archival Logic" (was "Core Logic"); stap 7 heeft 2 routes
  (Traveling Raven óf 40 Imprinted Tales, item 288441); bijhalen alleen voor stap 1-5 beweerd.
- **Campagne:** QuestLine 6210 = "The Coreway Advance", 14 quests (95287 … 95307). "Return to Dornogal" = Blizzards
  verhaalnaam in de notes, dezelfde campagne (AFGELEID: geen aparte questline met die naam, positieve controle "Coreway"
  wel raak). Nieuw blok `COREWAY` in `CampaignLeadIn.lua` met `needs1217` (EU = morgen). Geen startcoördinaten, gate of
  beloning: niet gemeten.
- Namen per taal GEMETEN (QuestLine/SpellName/AreaTable). Questtitels niet te meten (Wowhead heeft nog geen vertaling) →
  Engels. Vertalingen door mh-writer, niet door een moedertaalspreker nagekeken.
- Ook: `event_snapshot --write` (ptr 71087 → 71138); handoff gesplitst bij "28 nov ochtend" (1965 → 1210 regels).
- **Open:** TESTLIJST "1 dec" (welke rune na stap 6, 99509 of 99647 voor de Mote, startplek campagne). Oude Folio-packs
  houden Engelse rune-namen (oude regel); de nieuwe twee volgen de 20-okt-regel. Gelijktrekken = apart klusje.

## ▶▶▶ 30 nov (Bouwchat 30-11): RELEASE 5.14.0 (Rob via Sparring 30-11: *"Go"*)

Beide .toc 5.14.0, Changelog.lua + CHANGELOG_5140_1.._6 (enUS), `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.14.0.md`
(byte-gelijk, uit het concept in `C:\Users\RobHu\Tools\verhuizing\release-concept-30-11.md` zonder HTML-kop), CHANGELOG.md,
SITE_SEIN. Geen nieuwe bestanden → `/reload`. ✅ Getagd bfc36c0, run 46519829073 groen; ✅ STAAT OP CURSEFORGE (GEMETEN
CF-API 30 nov): 9938917 (12.x) en 9938943 (-forever, 1.60.1), Release; ook Wago + GitHub ("Success!" in de log).
SITE_SEIN op "staat op CurseForge". CF-description: Rob heeft hem geplakt (via Sparring 30-11).
**Volgende sessie, open (na de release):** N6 (12x4 + Frenzied Regeneration + mouseover), T3 (Paladin Voice of Truth
13/12), lint-check per taal op macrolengte, Engelse twijfels (Ice Lance-rang in Frost "50", Frost-richting-zin zonder
Swap keys, Improved Channeling 5 punten), pt "jardas", Rob: Oath of Light 1 uur/5 min, wand Ctrl-3 vanaf 40 (keuze),
Demo-40 IsPlayerSpell (LATER), en de TESTLIJST-punten van 30 nov.

## ▶▶▶ 30 nov (Bouwchat 30-11): Moonglade-fout (Rob) — geen teleport naar de kaart waar je al staat (`/reload`; geen tag)

Rob (via Sparring): *"Wanneer ik in Moonglade sta en ik wil naar mijn trainer toe gaan, dan zegt hij cast teleport naar
Moonglade, terwijl ik er al ben."* Oorzaak GEMETEN in de code: `ForeverTravel.lua` Plan voegde elke teleport als start
toe; Teleport: Moonglade (geen cooldown, ~0,5 min) won van lopen binnen Moonglade (~2 min). Loganaar staat wél in
`ForeverTrainerSpots.lua` en wás het doel. Fix: een teleport die landt op de kaart waar je staat wordt overgeslagen
(algemeen: Moonglade, Mage-steden, Hearthstone), reden in `tpWhy` ("you are already on its landing map", `/mh travel`).
Ook de class-quest-tip "FCQ_MOONGLADE_TIP" niet meer als je in Moonglade staat. Offline test (`moonglade_test.lua`,
scratchpad): fix = lopen, vanuit Thunder Bluff nog wel de teleport; tegenproef op HEAD gaf precies Robs fout. Zat al in
5.13.0 (GEMETEN: `pcall(Teleports)` in aa08df3) → release-tekst onder Fixed.

## ▶▶▶ 30 nov (Bouwchat 30-11): Mage-controleronde gebouwd + releasecheck (code + teksten, Fable) verwerkt + Cat → Shred (`/reload`; geen tag)

**Mage** (Sparring: vaste ja, B's set D): `ORDER_EXTRA.MAGE` Counterspell, Evocation, PoM+AP (`pair`, STRONG2), Combustion,
Ice Block+Blink alleen Frost (`pair`, TROUBLE2), `wandKey`, Ice Lance vervangt Fire Blast (tooltip `ICELANCE_TIP`), Cone of
Cold-tooltip; KEEP_ALWAYS armor / Arcane Intellect / Ice Barrier; DEFAULT_BAND Frost; Arcane AoE vanaf 4 zonder
Flamestrike, Fire Blast Wave `drop1`; Shift-X `[group]`-paar Arcane Brilliance (N1); Fire `dirKeys[2]` (T7); `low` uit
Next (F9); HasWand-terugval (N2); teleports/portals met rune en niet in het geld (N7); teksten F10, N3-N6, N8, N9, T3.
T13/T14 (wand op Ctrl-3 vanaf 40) ZO GELATEN: keuze voor Rob, door Sparring genoteerd. Dump (B's eigen, 1885 schermen):
0 fouten, max 5 regels, 0 dubbele labels.
**Releasecheck code** (`C:\Users\RobHu\Tools\verhuizing\releasecheck-code-30-11.md`): A1 Druid C gaf na één keer Cat/Bear
nooit meer Healing Touch in een gevecht voor Resto/Balance → `ForeverHealBackForm` alleen bij een rol met vorm; A2
class-quest-pijl/chat sprong bij gebied-stappen → `StepId` met `p.static`; A3 C-macro te lang met mouseover → heal-vormen
in één `[bonusbar:1/2/3]`; A4 Paladin Resistance Auras naar `listed` (Greater Blessings passen weer op D, AFGELEID 12/12);
B1 paneel noemt de vorm waar C heen gaat; B2 "Show the way" op paneel/overzicht volgt de keten; B4 Survival-tekst "met
Swap keys aan"; C1 elke macro ≤ 255 BYTES: eerst zonder mouseover, dan zonder castsequence, met één chatregel
(`FBLOCK_MACRO_SHORT_*`). Open: B3 (paneel volgt vorm niet in gevecht), B5 "Ctrl 1"/"Ctrl-1", B6, B7 (spellbook-opname
altijd aan), een lint/class_check-controle per taal op macrolengte (Sparring vroeg erom; nog niet gebouwd).
**Releasecheck teksten** (`...\releasecheck-teksten-30-11.md`): bewezen fouten (esMX Shaman-macro's, RAGEHEALTH de/nl,
Prowl fr/es/pt/ru, ECLIPSE-lidwoord, ru AUTO, nl yards, Judgement-zin in 6 talen) door mh-writer verwerkt. Open: Oath
of Light 1 uur (Wowhead) of 5 min (DB2) → TESTLIJST.
**Cat → Shred** (IDEEEN): `CheckReqLearned` meldt één keer in chat welke trainer-spells een nieuw geleerde spell opent.
**Releasecheck ronde 2** (`...\releasecheck2-code-30-11.md`, `...\releasecheck2-teksten-30-11.md`, Fable): geen Lua-fout.
Gerepareerd: N1 Cat→Shred-regel ook bij level-up (nu alleen bij een req-spell die je NET leerde: `AllReq`), N2 "Show the
way" volgt ook een andere keten (`follow.chain`), N3 heal-regel: rij-vorm voor "leaves", terug-vorm voor "back", N4/N5
macro-te-lang-regel per soort en alleen bij echt schrijven (`SayShortened` in ForeverEnsureMacro); tekst: ru Ignite
(Воспламенение, GEMETEN), esMX Poder de fuego, fr Morsure du froid (elle), es "salgan", de "Das Makro", fr mouseover,
Hunter regel 831 "Swap keys on" (8 talen). Open: N6 (12x4 + Frenzied Regeneration + mouseover: mouseover valt weg, keuze),
T3 Paladin met Voice of Truth 13 voor 12 plekken, Engelse twijfels (Ice Lance in de Frost "50"-regel, Frost-richting-zin
zonder "Swap keys", Improved Channeling pas met 5 punten), pt "jardas". De lint gaf één keer 2 FOUT met Warrior-macro's in
een Druid-scherm terwijl de stop-hook van de sparring-chat tegelijk lintte; los en opnieuw: 0 FOUT (AFGELEID: gelijktijdig).

## ▶▶▶ 30 nov (Bouwchat 30-11): Warlock-controleronde gebouwd (A 12 FOUT/12 TWIJFEL, B 24 bevestigd + N1-N7) + Rogue-toetsvolgorde (`/reload`; geen tag)

Vaste ja (Sparring, K1-K14 "prima"). B's geteste variant B letterlijk toegepast (`warlockBuild_apply.py`, 14 ankers
elk precies goed). `ForeverHowToPlay.lua`: ORDER_EXTRA.WARLOCK situ Fear (Aff), Shadowburn (Destro), Demonic Sacrifice
(Demo, needs 425464), Soul Fire (Demo, needs 440870), Drain Soul (`SHARD_FMT`, C6-veilig), Shadow Bolt → "Shadow Trance
lit up?" vanaf Nightfall (`skipNeeds`), Health Funnel alleen met demon (`needs` als lijst), `blockD` (Conflagrate met
tooltip in client-namen `CONFLAG_TIP_FMT`/`tipNames`, Incinerate vervangt Shadow Bolt, Wrack, Searing Pain met Demonic
Brand) als "(block D)"; Soul Link in KEEP_ON; KEEP_ALWAYS Demon Armor/Skin; "Demon in first"-regel; QUEST_WANT Imp/
Voidwalker + poort onder 10; Hellfire uit de AoE-rijen; DEFAULT_BAND Affliction. Life Tap-label aangepast (bestaande
sleutel). Tekst: from-N (F12), Affliction-zin Demonic Sacrifice (K14). 8 talen (mh-writer). Open: T12 (12x4 "takes over
this key" bij blok D, algemene tekstomzetting) niet gedaan. Passieve talenten via IsPlayerSpell NIET gemeten (Robs
Warlocks zijn 8 en 1) → LATER in TESTLIJST; zonder true zwijgen die regels.
Dump (B's eigen dump op de gebouwde code, 1920 schermen): 0 fouten, cijfers = B's variant, 0 C6; andere klassen 0 verschil.
**Rogue "Swap keys" (B N7):** `ForeverBlock.lua` KeyNames liep met `pairs` over de velden (stealth/base) → "**1** becomes
Garrote" las soms "**3**". Velden nu gesorteerd; KeyMap houdt een toets op zijn plek als een van zijn spells daar nog
staat, en loopt `keys12` gesorteerd af. Alle 8 klassen-dumps 0 verschil, 4 Rogue- en 4 Druid-runs gelijk (GEMETEN).
📣 Release-tekst: *Warlock: the panel no longer lists Fear, Hellfire and other situation spells as steps.*

## ▶▶▶ 30 nov (Bouwchat 30-11): Shaman-controleronde gebouwd (A 8 FOUT/12 TWIJFEL, B 19 bevestigd + N1-N9) + wand-regel (`/reload`; geen tag)

Vaste ja (Sparring) op B's adviezen. `ForeverHowToPlay.lua`: `TOTEM_ITEM` + `HasTotemItem` (5175-5178; K geeft geen
toets voor een totem zonder item, F2), `TotemNeeds` in Learn now/Next (N6), `QUEST_WANT.SHAMAN` (Stoneskin/Searing/
Healing Stream, poort ook onder 10, F1) + `want["chain:air"]` zolang 5178 ontbreekt (N8; `ForeverClassQuestList` geeft
nu `key` en `startAt`). AoE: Ele `drop1` Fire Nova/Chain Lightning (F3); Enh Lightning Bolt alleen met Maelstrom
Weapon 408498 (`ifKnown`, N2; id uit ForeverTalentNext, niet apart in DB2 gemeten). ORDER_EXTRA: `step` (Earth Shock blijft
Enh-stap, F5), `pair` (één regel twee iconen: Earthbind/Frost Shock band 1, Cure Poison/Cure Disease healer; F4/N3/N4),
Flame Shock = Enh-groepsregel (N1), LM/RotF "A strong enemy?" (T1), NS "Emergency?" (T2), LHW in heal (F6), Resto
solo-regel `soloKey` (T3). `ORDER_ALIAS` Lightning↔Water Shield (F8). `KEEP_ALWAYS` wapenbuff met `word`/`notBand`
(Windfury vanaf 30, anders Rockbiter; niet voor Ele/Resto, ook onder 10 via `band`; F7/N9), Rockbiter-noot "in a
group: Flametongue" (`KEEP_NOTE` met client-naam). Tooltips: Enh Lightning Bolt (T6), shock-cooldown op Flame Shock
(T8), Magma op Searing in de AoE-rij (T12). `DEFAULT_BAND.SHAMAN = 2` (T5). Resto-tekst alleen Call of the Elements (T4),
Ghost Wolf "casts faster" (T11), 6 macro's "(from level N)" (T10/N5). `ForeverTrainer.lua` TotemNote: starter + level uit
de class-quest-data, alle rassen/talen (N7). T7/T9: zo gelaten. 8 talen (mh-writer, eigen vertalingen).
Dump (B's eigen dump op de nieuwe code, 2040 schermen): 0 fouten, 0 dubbele labels, nooit twee shocks na elkaar.
**Wand-regel (Mage F4 via Sparring):** alleen met een wand in slot 18 (zelfde check als ForeverMacros AttackKind);
raakte ook de Priest. Niet in het spel gezien. 📣 Release-tekst: *Shaman: the panel now sends you to your totem quests.*

**Warlock:** ronde B klaar (`C:\Users\RobHu\Tools\verhuizing\controleronde-warlock-30-11-B.md`, 24 bevestigd, N1-N7).
Gebouwd, zie de sectie hierboven (ook de Rogue "Swap keys"-wisseling).

## ▶▶▶ 30 nov (Bouwchat 30-11): Train all weg van de Train-knop + tweede klik (`/reload`; geen tag)

Bron: Forever-vragenlijst 30 nov (Druid 20-39): "The location makes it easy to accidentally press it." Rob via
Sparring: *"kan je die nakijken en evt behandelen"* + vaste ja op het advies. `ForeverTrainAll.lua`: knop
`TOPLEFT` van het venster `BOTTOMLEFT` (+8, -4) i.p.v. 6 px onder ClassTrainerTrainButton; eerste klik zet `btn.armed`
(tekst `FTRAIN_ALL_CONFIRM_FMT`, 3 s), tweede klik leert. `ForeverRanks.lua`: onder onze knop nu links uitgelijnd.
8 talen (de/fr/es/pt in Translations2026, ru in ruRU.lua). Uitzetknop blijft. Niet in het spel gezien.
📣 Voor de release-tekst: *Train all is no longer right under the Train button and asks for a second click.*

## ▶▶▶ 30 nov (Bouwchat 30-11): Priest-controleronde gebouwd (A 14 FOUT/12 TWIJFEL, B 26 bevestigd + N1-N7) + Lacerate/Mana Tide (`/reload`; geen tag)

Vaste ja + Robs keuzes 1-7 "jouw advies" (Sparring; bij 1: "meet of vijf iconen passen, anders max 3"). GEMETEN in
de paneelcode: 280 px breed, icoon 28 + 4 → met 5 iconen ~118 px voor het label (te smal in de/fr, AFGELEID uit
tekenbreedte) → max 3 iconen (de eerste drie bekende uit `solo`). `ForeverHowToPlay.lua`: `ORDER_ALIAS.PRIEST` "big
heal" → C ("Heal$"), `KEEP_ALWAYS` (Fortitude, Inner Fire; anders blok D), Shadowform in `KEEP_ON`, heal-regel met
Greater Heal/Heal + Shadowform-variant (`HEAL_SFB_FMT`), `wandKey`, `solo`-regel voor healers (`SOLOB_FMT`), situ Fade
(`AGGRO_PRI_FMT`), Silence, Inner Focus, Power Infusion, Shadow Word: Death (band 3), Weakened Soul-tooltip,
`DEFAULT_BAND.PRIEST = 3`, `QUEST_WANT.PRIEST` (12 ras-spells). Disc "Alone:" naar de intro. `ForeverBlock_Priest.lua`
Shift-X pair (Prayer in een groep). Tekst: VE 10/20%, 12x4-toetsen, from N, Prayer of Fortitude uit een boek.
Twee zinnen van ronde B herschreven zodat C6 ze niet als spellnaam leest. Vampiric Embrace-/Psychic Scream-regels:
NIET (keuze 6). Checker IGNORE: Lacerate (talent 25) en Mana Tide (GEMETEN TraitCond 42810 = 15 punten = 25).

## ▶▶▶ 30 nov (Bouwchat 30-11): Rogue-controleronde gebouwd (A 9 FOUT/9 TWIJFEL, B 18 bevestigd + N1-N5) (`/reload`; geen tag)

Vaste ja + Robs keuzes 1-13 "jouw advies" in B's vorm (Sparring). `ForeverHowToPlay.lua` `ORDER_EXTRA.ROGUE`:
opener-regels Garrote (Assa/Combat "from behind"; Sub `GARROTE_SUB_FMT` met Dirty Deeds via `after = { 14082 }`, esMX
heeft een eigen naam), Ambush (Assa), Cheap Shot ("from Stealth"; buiten Stealth is V Kidney Shot), Sap; Kick
(interrupt); Vanish (trouble), Adrenaline Rush (strong, uit de AoE-rij), Preparation (`PREP_FMT`, names Vanish/Evasion),
Cold Blood (`COLDBLOOD_FMT`, after Eviscerate); nieuw veld `replaces` (Mutilate/Hemorrhage → weg met Backstab en
Sinister Strike, code van ronde B); `FINISHER`-tooltip "build combo points first" (`FINISHER_TIP`, alleen data.tips);
AoE Combat `drop1` Blade Flurry; `DEFAULT_BAND.ROGUE = 2`; `QUEST_WANT.ROGUE = Poisons`. `ForeverTrainerData.lua`:
Mutilate rang 2 `req = { 399956 }` (was 1310706, geen SpellName). Tekst: Swap keys, klasse-volgorde Backstab vóór
Eviscerate, Garrote van achteren, from N, Sub Garrote-opener (Icy Veins), Ghostly Strike → Garrote, Death Mark
hoofd-finisher, Sprint uit Sub stap 8. GEMETEN: `rogueB_counts.txt` (2400 schermen, 0 fouten): openers 0x in een rij,
Kick 1568 schermen, Mutilate/Hemorrhage + Backstab 0 rijen, Blade Flurry 1 vijand 0, max 7 regels onder "When needed";
class_check Rogue 0 FOUT. Clientnamen Dirty Deeds/Garrote/Ambush GEMETEN per taal.

## ▶▶▶ 30 nov (Bouwchat 30-11): Hunter-controleronde gebouwd (A 5 FOUT/12 TWIJFEL, B 17 bevestigd + N1-N4) (`/reload`; geen tag)

Vaste ja + Robs keuzes 1-12 "jouw advies" (Sparring). `ForeverHowToPlay.lua`: situ-regels Feign Death/Deterrence
(trouble), Disengage/Scatter Shot/Intimidation (aggro), Bestial Wrath/Rapid Fire (strong), Wing Clip (SV, `RUNAWAY_FMT`);
pet-regel `PETFIRST_FMT` (Call Pet 883 bekend; geen /petattack in toets 1, keuze 3); `closeBand = 3`: SV houdt Raptor
Strike als stap (+ next-swing-uitleg); AoE BM/MM `min = 2` + `drop1` Multi-Shot, SV `drop1` Explosive Trap;
`KEEP_ONE.HUNTER` Beast boven Hawk (`HAWK_FMT`); Aspect of the Monkey (blok D) in Keep on tot de Hawk; pet-quest
`QUEST_WANT` (Tame Beast) vanaf 10; `DEFAULT_BAND.HUNTER = 1`. `ForeverBlock_Hunter.lua` `dirKeys[3]`: SV oud F1 =
Strider Kick, Shift-4 = Aspect of the Beast; 12x4 Shift-4 = Strider Kick, Ctrl-Q = Aspect of the Beast (plekken van
andere-boom-talenten). `ForeverBlock.lua`: een spell op een dirKeys-toets gaat niet ook naar blok D. Tekst: Swap
keys-zinnen, pet-advies zonder zone, Deadly Aspects, from-levels, MM Serpent Sting eerst + Rapid Killing, Summon Hawk na
15 BM, SV "From level 10", Deterrence eerst. Checker: IGNORE Counterattack (25 of 30, bewust).
📣 **Voor de release-tekst** (Sparring 30 nov: "noteer het … als iets voor spelers"): *Survival Hunters: Aspect of the
Beast and Strider Kick now have their own key (with Swap keys on).* (Volley NIET: die blijft op blok D; mijn bericht aan Sparring noemde
Volley per abuis.)
Vertaling (mh-writer, 7 + 5 packs). Nagemeten (DB2 SpellName per locale): pet-Swipe (skill lines 210/261) heet in ptBR
"Patada" (writer had "Revés", de Druid-naam van de hogere rangen) → gerepareerd; de/fr/es/ru één naam voor alle Swipes.
ptBR Druid Swipe rang 1 (779, level 16) heet "Patada", rang 2+ "Revés" (GEMETEN): de Bear-tekst zegt nu "Patada (… do grau 2
em diante o jogo a chama de Revés)" (Sparring: "meteen gelijktrekken").
GEMETEN na de bouw: `hunterB_out.txt` 0 fouten (SV 30: Keep on Aspect of the Beast, rij met Raptor Strike/Strider
Kick; BM/MM 20: Multi-Shot alleen in de 2+-rij); class_check Hunter 0 FOUT na IGNORE.

## ▶▶▶ 30 nov (Bouwchat 30-11): Paladin-controleronde gebouwd (A 9 FOUT/12 TWIJFEL, B 21 bevestigd + N1-N10) (`/reload`; geen tag)

Vaste ja (Rob 30 nov, via Sparring) + Robs keuzes 1-7 "jouw advies": (1) Retribution Aura voor alle drie, Devotion als
regel; (2a) Ret Consecration alleen in de 3+-rij (`drop1`); (3) Prot Consecration ook op één vijand met mana (tekst);
(4) Greater Blessings naar blok D, gewone blessing op de toets (`ForeverBlock_Paladin.lua`); (5) Seal of Righteousness
naar blok D zodra Seal of Command bekend is (nieuw: toBlockD-item `{ naam, ifKnown = … }`, `ForeverBlock.lua` +
`ForeverTrainer.lua`); (6) Paladin zonder richting = Ret (`DEFAULT_BAND`); (7) Seal of the Crusader niet in de volgorde.
`ForeverHowToPlay.lua`: `KEEP_ONE` (één aura, één blessing in Keep on; verliezer met regel `DEVOTION_FMT`/`CONC_FMT`),
Kings/Oath of Light/Concentration in `KEEP_ON`, Righteous Fury in Keep on voor Prot (blok D, nep-k met code "D");
situ-regels Hammer of Wrath, Lay on Hands, Templar's Bulwark, Swift Judgement, Purify/Cleanse, Divine Favor, Light's
Vigil, Repentance (nieuw situ-veld `after` = clientnamen ná spell+toets); AoE `formOk` gebruikt nu `roleBand`.
Tekst: één aura/blessing, Lay on Hands, class-volgorde met aura+blessing, Divine Intervention, Greater Blessing, F3 vet
(12x4), Holy "guides disagree", Seal met hoofdletter, levels. Checker: T10 "at 20%" geen level; Holy Light 635 in de
bron (spellbook GEMETEN). Clientnamen Humanoid/Symbol of Kings/Symbol of Divinity GEMETEN per taal (DB2).
GEMETEN na de bouw: Paladin 0 FOUT (was 1), totaal 2 FOUT (Lacerate, Mana Tide: bekend); `paladinB_out.txt` 0 fouten.
Open: N7 rest (controleur simuleert geen talenten); blok D kan op 60 te vol zijn (Greater + SoR staan achteraan).
Vertaling (mh-writer): 7 packs + 5 ClassQuests-packs. Nagemeten: RAID = Schlachtzug/Raid/Banda/Raide/Рейд (ok);
ruRU "Улучшенное провосудие" is Blizzards eigen spelling (SpellName, laten staan). esMX-pack: "Sello de rectitud" →
"Sello de Rectitud" (esMX-client, GEMETEN SpellName 20154; Sparring: "gewoon meenemen"). "Greater Blessings" meervoud
AFGELEID.
🔴 OPEN GAT controleur (Sparring 30 nov: "noteer het als open gat"): `class_check_dump.lua` simuleert GEEN talenten.
Gevolg: een schone class_check bewijst niets over talent-knoppen (Paladin Holy Shock/Light's Vigil/Templar's Bulwark,
Warrior Mortal Strike enz.). De controlerondes per class gebruiken daarom een eigen dump mét talenten (`*B_dump.lua`).
Spellbook-vergelijking (18 chars): alleen Holy Light echt gemist; Shaman Dual Wield/Parry "quest op 1" = AFGELEID fout,
raakt geen volgorde.

## ▶▶▶ 30 nov (Bouwchat 30-11): Warrior-controleronde gebouwd (F1-F6, N1-N3, tekstronde) (`/reload`; geen tag)

Rob via Sparring: *"Ik volg uiteraard weer jouw advies, dus wat dat betreft kan je ook de volgende keer gewoon doorgaan
op het moment dat je dit allemaal vraagt."* → **VASTE JA voor de rest van de controleronde** (Paladin t/m Warlock): na
ronde A + B de bevestigde vondsten met mijn advies meteen bouwen; per class een korte lijst naar Sparring; twijfel of
een echte spelerskeuze → eerst Sparring. Geen release/tag.
`ForeverHowToPlay.lua`: F1 Fury (`playAs`/`playAsUntil = "Whirlwind"`, `ROLE_FROM_OVERRIDE` Fury 10) speelt tot
Whirlwind de Arms-volgorde; F2 een stance die niet de eigen vorm is gaat uit rij én Keep on; F3 tekst "Rage over" +
regel `FHOWTO_EARLY_HS_RAGE_FMT` (lost C1 op); F4 Execute regel; F5/N4 `pullCharge`: Prot zonder Vanguard (1310317)
en Fury in Berserker krijgen een pull-regel (`PULL_STANCE_FMT`, + `PULL_RAGE_FMT` zonder Tactical Mastery 1310185);
F6/N1 situ-veld `noform` (Thunder Clap niet in Berserker), Taunt alleen Defensive; N2 Sweeping Strikes in drop1; N3
Reckless Swings + Death Wish regels; T5 Shield Bash/Pummel; T4 Spearing Strike-regel + Slam in Arms; T14 Warrior
zonder richting = Arms. Tekst: T1 Prot Rend, T3 Bloodrage, T6 Battle Shout "if you have the Rage", T7 "a fifth", T8
Demo Shout, N7 Pummel 38, Fury "from N". Checker: T13 stop-woorden (Vanguard …) in C10; T12 auto-spell zonder
SpellLevels maar op de trainerlijst = trainer (`forever_spellsource.py`, data opnieuw). Clientnamen Giant/Dragonkin
GEMETEN (DB2 CreatureType 5/2, per taal). GEMETEN na de bouw: class_check Warrior 0 FOUT (was 12), totaal 3 FOUT
(Lacerate, Paladin HoW, Shaman Mana Tide: alle drie bekend), dump `warriorB_out.txt` 0 fouten; lint 0 HARD.
Paladin ronde A: `Tools\verhuizing\controleronde-paladin-30-11.md` (9 FOUT, 12 TWIJFEL); ronde B volgt.

## ▶▶▶ 30 nov (Bouwchat 30-11): class_check N6 — trainerspells met een voorwaarde (alleen de checker)

`tools/class_check_dump.lua`: een trainerspell telt in de checker pas als "bekend" als zijn `req` (een andere spell)
ook bekend is (2 rondes). GEMETEN na de run: uitslag gelijk (15 FOUT, 117 NAKIJKEN), controles OK, lint 0 HARD.
Nog niet aangepast: de "vers"-lus en C7 gebruiken de oude trainerlogica.

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid-controleronde gebouwd (punten 1-8) + healer-rij voor álle healers (`/reload`; geen tag)

Rob via Sparring: *"ik volg uiteraard je advies"* op "ja op alles" (rapporten A + B in `Tools\verhuizing\`).
`ForeverHowToPlay.lua`: (1) F3 `healer = true` op Resto Druid, Holy Paladin, Disc/Holy Priest, Resto Shaman → geen
heal-filter, geen "Low on health?"-regel; Resto Druid alleen-regel (`FHOWTO_EARLY_SOLO_FMT`). (2) F4 Balance: opener
Wrath/Moonfire, Starfire uit de rij → regel met Eclipse (`FHOWTO_EARLY_ECLIPSE_FMT`, alleen band 1, pas met het
Eclipse-talent 408248 bekend). (3) F5 Hurricane/Innervate `caster = true` (niet in Bear/Cat). (4) F6 Growl alleen Bear.
(5) F7 Demoralizing Roar = trainer. (6) F8 C-zin (12x4, Bear 36+ = Frenzied Regeneration). (7) T8 Shift-X `pair [group]`:
Gift of the Wild in een groep, solo Mark of the Wild (`ForeverBlock_Druid.lua`); tekst "uit een boek, Wild Berries".
(8) T1 Mark/Thorns in elke Druid-volgorde (→ Keep on; noot "as a caster" alleen voor Bear/Cat), T2 talent-zin, T3 Furor,
T5 Primal Bite in de beer-AoE-rij, T6 Ravage 32, T7 Eclipse 3 punten/32, T9 Cure Poison quest, T10 zonder richting de
rol van je vorm, T11 Feral Charge als regel (`FHOWTO_EARLY_FAR_FMT`), T16 Regrowth 12, T17 armor, N3 zin weg.
Nieuwe situ-velden: `caster`, `band`, `healer`, `needs`, `names` (clientnamen in de zin via GetSpellName).
8 talen: keys zelf; How you play-packs mh-writer; daarna Furor/Book/Wild Berries GEMETEN per taal (SpellName 17056,
ItemSparse 17682/17021) en vervangen (es/esMX/pt heten echt "Furor"). Voor/na-dump: Druid 320, Paladin 62, Priest 124,
Shaman 62 schermen (healer-rijen houden nu Holy Light/Renew/Healing Wave); healback_test ALL OK; class_check geen nieuwe
fouten (Lacerate "25" = bekend vals alarm van C10, talent via TraitCond: nog in de checker repareren).
Warrior ronde A: `Tools\verhuizing\controleronde-warrior-30-11.md` (6 FOUT, 14 TWIJFEL); ronde B volgt.

## ▶▶▶ 30 nov (Bouwchat 30-11): FOUT spellbook-opslag per character (sleutel) GEREPAREERD (`/reload`)

GEMETEN door Sparring in Robs SavedVariables: `foreverSpellbooks` had maar 5 sleutels: Forever-namen met een spatie gaven
alleen het eerste woord en de realm was leeg, dus alle alts met hetzelfde eerste woord overschreven elkaar. Nu: sleutel
= `UnitGUID("player")`, velden `guid`, `name` (GetUnitName met realm), `realm`; oude sleutels zonder `guid` worden bij de
eerste opslag weggegooid (onbetrouwbaar). `/mh spellbook` print nu "stored characters: N: naam (class level, spells) …".
Rob moet alle alts opnieuw ~10 s inloggen. Syntax OK (luac), niet in het spel gezien.

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid-controle ronde B + reparatie N1 ("Next" vormspells achteraan)

Ronde B (`C:\Users\RobHu\Tools\verhuizing\controleronde-druid-30-11-B.md`, onafhankelijk, probeerde te weerleggen):
19 BEVESTIGD (F3-F8, T1-T3, T5-T12, T16, T17), 0 weerlegd; oneens over aanpak: F3 (healer-rij) speelt ook bij Holy
Paladin/Priest/Resto Shaman → healer-vlag per rol; F4 Balance-Starfire: rij kan Eclipse niet zien; F5 Innervate/Hurricane
kun je in vormen niet casten (DB2) → "verlaat je vorm" of weg; T8 Gift of the Wild = boek (item 17682), Shift-X cast
dan altijd GotW (reagens). Nieuw N1 (door mijn K2-fix): Balance/Resto zagen beer/kat-spells in "Next" (max 3) en verloren
Innervate → GEREPAREERD (duidelijke fout, eigen regressie): spells met een vorm-req (5487/9634/768) die niet bij je rol
horen gaan achteraan. Voor/na: alleen Druid, 68 schermen; Balance 39: "Hurricane, Innervate, Dire Bear Form".
Overige Druid-vondsten wachten op Robs ja (advies naar Sparring).

## ▶▶▶ 30 nov (Bouwchat 30-11): Cat 20-23-volgorde + 3 reparaties; class_check-variant "vers" (`/reload`; geen tag)

Rob via Sparring: *"Ja, voor die kat-volgorde met thread [= Shred], die nog open stond."* (a) `NotYetLine`/`SpellsIn`
leest spellnamen vanaf 3 letters (GEMETEN: 2 van 487 = Rip, Sap; Rip kwam nooit in de rij). (b) `NewSpell`: een `req`
die een vorige rank is = overslaan (zoals eerst); een `req` op een ANDERE spell (Shred/Rake/FB → Cat Form; Bear-spells →
Bear Form) = tonen zodra je die kent. Voor/na-dump: "Next" verandert bij alle classes (meer echte nieuwe spells, bv.
Nature's Grasp 10, Create Soulstone 18); twijfel: Mage "Conjure Mana Jade" (req Agate) telt nu als nieuw. (c) Cat-tekst:
Shred "bij je trainer" (intro, klassetekst level 20, Per 10 levels), stap 1 "of Claw van voren", Faerie Fire uit de
volgorde → situatieregel alleen voor de Cat (`FHOWTO_EARLY_FF_CAT_FMT`, 7 packs; skip nu per vorm, de Bear houdt Faerie
Fire als pull). How you play in 7 ForeverHowToPlay-packs (mh-writer, niet nagekeken; twijfel es "de tu instructor", fr
lange intro). Offline (Robs spellbook): Cat 20 = Prowl → Claw → Rip + FF-regel + "Learn now: Shred"; met Shred Prowl →
Shred → Claw → Rip; Bear houdt FF. class_check: nieuwe variant **"vers"** (net gelevelled, trainer niet bezocht; C1/C8/C9)
vond vóór de fix precies Robs Prowl → Faerie Fire (C8 Druid 20 vers); na de fix weg, Druid C9 weg. Nu 15 FOUT (Warrior C1
1-4 ook "vers", 3× C10-tekst) + 113 NAKIJKEN.
Controleronde Druid (stap 3, eerste helper): `C:\Users\RobHu\Tools\verhuizing\controleronde-druid-30-11.md`, 8 FOUT + 13
TWIJFEL (F1/F2 = deze Cat-fix; F3 Resto-rij zonder heals, F4 Balance Starfire-opener, F5 Hurricane/Innervate bij
vormen, F6 Growl bij niet-Bear (oude indeling), F7 Demo Roar "met de Bear-quest", F8 C-tekst Bear 36+). Lacerate/Insect
Swarm "25" = talent 15 punten (TraitCond): class_check-C10 vals alarm, nog repareren. Tweede, onafhankelijke helper: nog
te doen; reparaties pas na ja.

## ▶▶▶ 30 nov (Bouwchat 30-11): controleplan stap 2 — class_check C8, C9, C10 (alleen melden, niets gerepareerd)

`tools/class_check.py` + dump: **C8** afstand-cast direct na Prowl/Stealth in de rij (DB2 SpellMisc RangeIndex ≠ 2 en geen
Attributes_1 0x20; controle Faerie Fire ja / Claw nee). **C9** builders (SpellEffect 30, MiscValue 4) in de rij, geen
finisher, terwijl je er een kent (SpellPower type 4). **C10** spell in een Simple order later dan de rol begint: FOUT als de
tekst "from N" zegt met N < data (belooft te vroeg), NAKIJKEN zonder "from" of met N > data; talent-rank 1 via SpellLevels
(> 1). Uitslag (alle controles OK): **11 FOUT, 113 NAKIJKEN**. FOUT: Warrior 1-3 Heroic Strike eerst zonder Rage (C1, 6×);
Druid Cat 20-23 geen finisher terwijl Rip bekend (C9, 2× = Robs geval; oorzaak SpellsIn ≥ 4 letters); C10 Lacerate "from
25" vs data 34 (waarschijnlijk talent: te checken), Paladin Hammer of Wrath "from 20" vs 44, Shaman Mana Tide "from 25" vs
38. NAKIJKEN = vooral "geen (from N)" in de Simple orders (alle classes). C8 vond 0: de dump kent Shred op 20 (trainer),
Rob had hem nog niet → Prowl → Faerie Fire alleen zonder Shred; de dump test "alles van de trainer gekocht".

## ▶▶▶ 30 nov (Bouwchat 30-11): controleplan stap 1 — welke spells heb je echt per level (`/reload`; geen tag)

Rob via Sparring: *"We maken trouwens nu heel veel van dit soort kleine foutjes … Dit moeten we voor zijn"* → *"Doen we
1, 2 en 3 tot level 60 … Geen klasteksten meer naar spelers zonder een schone controleur die de controleronde gedaan
heeft."* De release met de Druid-fixes WACHT hierop.
- **DB2-bron** `tools/forever_spellsource.py` → `tools/forever_spellsource_data.lua` (niet in de addon): per class `auto`
  (SkillLineAbility AcquireMethod 2, met ClassMask; Heroic Strike/Battle Stance/Wrath op 1) en `quest` (leerspells:
  SpellEffect 36, class-spell, niet in de trainerlijst; bv. Cat Form-leerspell 1309050 → 768/5215/1082/1079 op 20,
  Defensive Stance-quest → 71 + Taunt + Sunder Armor op 10). Weggelaten (met telling): SoD-runes, riding, spec-switch,
  transmog, ras-rijen (464). Controles OK (Robs Druid 20 Claw/Prowl/Rip/Cat = quest 20; Shred NIET quest; HS/BS/Wrath auto 1).
  Welke quest de leerspell geeft = serverdata (niet in DB2).
- **class_check-dump** gebruikt die bron (quest per level; auto als startspells). Eerste run: 6× FOUT C1 Warrior level 1-3:
  eerste stap Heroic Strike kost Rage, geen uitleg (eerder onzichtbaar: dump kende HS op 1 niet). Gemeld, NIET gerepareerd.
- **Grondwaarheid in het spel**: `SpellbookDump.lua` bewaart nu bij elke login (Forever, 5 s na laden; ook bij
  SPELLS_CHANGED/level-up en `/mh spellbook`) per character het spellbook (alleen echt geleerde spells,
  Enum.SpellBookItemType.Spell) in `MidnightHelperDB.foreverSpellbooks["Naam-Realm"]` = { class, race, faction, level,
  spells = "id|naam|rang" }. Rob: elk alt ~10 s inloggen, daarna uitloggen (SV wordt bij uitloggen geschreven).
- Gevonden in de code (Cat 20, gemeld aan Sparring, NIET gerepareerd): `SpellsIn` leest alleen namen ≥ 4 letters (Rip
  komt nooit in een rij, ForeverHowToPlay.lua:1744); `NewSpell` laat trainer-spells met `req` weg uit Leer nu/Next (Shred,
  Rake, Ferocious Bite). Shred = trainer 20 met Cat Form (Blizzard 15 okt, was 22).

## ▶▶▶ 30 nov (Bouwchat 30-11): dungeon-quests — de pijl volgt de lijst vanzelf (`/reload`; geen tag)

Rob via Sparring: *"ja"* (dungeon-quests ook laten volgen, zoals klus 11). `ForeverDungeonQuests.lua`: "Show the way" op
een rij → `ns.ForeverDungeonQuestGo(e, key)`, `follow = { key, q }`. Bij quest-events (ook met het venster dicht, + na
een gevecht) `FollowNext`: is die quest opgepakt (log/klaar), dan vanzelf naar de volgende "now"-quest met een plek
(lijstvolgorde). Stopt bij: een andere route (via ≠ "/mh dungeons quests"), niets meer op te pakken (pijl los), geen plek.
Diagnose: `/mh dungeons quests check` → regel "follow:" (`ns.db.fdqFollow`). Offline fdq_test ALL OK (A opgepakt → B;
gevecht wacht → E; leeg → los; trainer → stop; Alliance-quest nooit). Niet in het spel gezien.
Cat 20 (Rob's screenshot, alleen GEMETEN en gemeld aan Sparring, niets gerepareerd): Shift-R in Cat = Prowl (geen Rip;
ForeverBlock_Druid.lua:108); Rip rank 1 (1079) = level 20, Ferocious Bite 24 (DB2 SpellLevels), Rip 1079 staat NIET in de
trainerlijst; Robs rij had geen finisher → wacht op Rob (Rip in spellbook?). class_check-dump kent Claw/Prowl/Rip niet
(geen trainer-spells) = blinde vlek voor Cat 20.

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 11 — de pijl volgt de class-questketen vanzelf (`/reload`; geen tag)

Rob: *"de pijl gaat automatisch verder, maar dat is niet zo. Ik moet elke keer weer opnieuw drukken op wijs de weg."*
GEMETEN in de code: "Show the way" (`ns.ForeverClassQuestGo`, ook Home-kaartje en Do this now) zette één pin; niets ging
mee met de volgende stap. Nu (`ForeverClassQuests.lua`): na "Show the way" `follow = { id = stap }`; de bestaande
event-lus (QUEST_LOG_UPDATE/ACCEPTED/TURNED_IN …, + PLAYER_REGEN_ENABLED) roept `FollowStep`: andere stap → pijl
vanzelf naar de nieuwe stap (via GoPlace, dus ook de deur-stop). Stopt als: een ANDERE route `ns.lastTarget` zette (via ≠
"/mh classquest"), de ketens klaar zijn (dan pijl losgelaten: lastTarget nil, owner nil), of de nieuwe stap geen plek
heeft. `ns.lastTarget == nil` alleen stopt NIET (de pijl laat los bij aankomst; CLAUDE.md-pijlregel). In een gevecht:
wachten tot erna. Diagnose: `/mh classquest` → regel "follow:" (`ns.db.fcqFollow`). Offline follow_test ALL OK (Tauren
Druid 20, Cat-keten: aangenomen → vanzelf naar Dendrite; gevecht wacht; trainer-route stopt het volgen; keten klaar →
pijl los). Andere routes (AFGELEID, alleen code gelezen, NIET gerepareerd): trainer/verkoper = één plek (geen keten);
writs = één klant per writ; **dungeon-quests ("quests to pick up first") = lijst, één pin per klik → waarschijnlijk
hetzelfde probleem**; voorgelegd aan Sparring.

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 10 vervolg — beeldnaam per taal, opnieuw sluipen, deur-stop Agamand-crypte (`/reload`; geen tag)

Sparring 30-11, onder Robs vaste clientnaam-regel (20 okt) en zijn *"Ja, dat is een goed idee"* / *"Misschien dat jij
andere goede ideeën hebt?"*: (a) "Great Cat Spirit Statue" = object **673394**, namen GEMETEN per taal (Wowhead Forever-
tooltip, mh-research): de Statue des großen Katzengeists, fr Statue d’esprit du Grand félin, es/esMX Estatua de gran
espíritu felino, pt Estátua do Espírito do Grande Felino, ru Статуя духа Великой Кошки; enUS/nlNL Engels. (b) Relikwie
pakken beëindigt sluipen → "walk back to the statue at the door and click it again (out of a fight)". GEMETEN: 2 spawns,
71.7,61.9 en 72.1,62.6 (bij de deur, geen bij de relikwieën); buff 1309054 = 5 min, alleen buiten gevecht. Dat opnieuw
klikken weer sluipen geeft = alleen gidsen (AFGELEID) → testpunt voor Rob. (5) Agamand Family Crypt (AreaTable 158,
GEMETEN per taal): de 4 wapenrekken (Warrior Undead, 1821) hebben nu de deur-stop, deur = Zygor 52.25, 26.86 (Rob en
HandyNotes niet gemeten). Overgeslagen: Ur'endra's grot (Skyborne Bear, `P.urendra`): geen deur-coördinaat, alleen "van
boven" (Wowhead-commentaar) — open. door_test ALL OK (ook de crypte-plekken uit de module zelf).

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 10 — Cat-quest: pijl eerst naar de deur van de Barrow Dens, label, weg-tip (`/reload`; geen tag)

Rob (Tauren Druid 20, bij de ingang): *"ons pijltje reist naar 116 meter verder. Dat zou best wel eens verwarrend kunnen
zijn"* → *"Ja, dat is een goed idee."* + zijn tip: onderin weg met de Moonglade-teleport, *"je wordt vrij snel toch al in
de gaten gehouden"*. Gebouwd (`ForeverClassQuests.lua`): een plek kan `door` hebben; `GoPlace` zet de pijl eerst op de
deur ("Stormrage Barrow Dens (way in)") en schakelt binnen 10 yd van de deur, of als je al dichter bij het doel bent dan
de deur, door naar het doel (ticker 1 s; stopt als een andere route de pijl neemt). `label` = naam op de pijl i.p.v.
alleen "Moonglade". Diagnose: `/mh classquest` → regel "door:" (`ns.db.fcqDoor`). Deur 71.40, 61.59 = GEMETEN door Rob
(was 71.2, 61.5 uit de tekst; coördinaat-regel: Rob wint), ook in de 7 FCQ_OBJ_RELIC_CLAW-teksten. Gebiedsnaam GEMETEN
AreaTable 2363 per taal (de Sturmgrimms Grabhügel, fr Refuge des saisons de Malfurion, es/esMX Túmulo de Tempestira, pt
Templos de Tempesfúria, ru Кельи Малфуриона). Weg-tip achter het laatste relikwie (FCQ_OBJ_RELIC_SHADOW): Teleport:
Moonglade of Hearthstone, namen GEMETEN SpellName 18960 / item 6948 (esES spell 8690 heet raar "Descorazonado", dus het
item genomen). Offline door_test ALL OK (buiten/halverwege/bij de deur/al binnen/andere route/zonder deur). NIET gemeten:
of GetBestMapForUnit binnen de Barrow Dens een kaart geeft (anders blijft de pijl op de deur staan tot je hem opnieuw zet).
Open voor Sparring: andere class-quests met een doel binnen (Agamand-crypte Warrior: Zygor-deur 52.25, 26.86; Ur'endra's
grot Skyborne "van boven"); "Great Cat Spirit Statue" staat in alle talen nog Engels (clientnaam niet gemeten).

## ▶▶▶ 30 nov (Bouwchat 30-11): FOUT Druid 20 zonder Cat-quest → lege Cat-volgorde, GEREPAREERD + class_check C7 (`/reload`; geen tag)

Rob via Sparring: *"ik ding net 20 en krijg gelijk dit, ik heb nog geen cat class quest gedaan"* (paneel: alleen Faerie
Fire, geen Keep on, geen hint). Oorzaak GEMETEN in de code: `RoleOrderSecs` koos de rol op level alleen (Cat vanaf 20).
Reparatie (`ForeverHowToPlay.lua`): (1) een rol telt pas als je zijn vorm kent (`RoleFormKnown`, `ROLE_FORM_SPELLS`);
zonder Cat Form blijft het de Bear (volgorde, Keep on, C-terugvorm via `ns.ForeverRoleForm`). (2) `QuestNow`: "You get
Cat Form from a class quest: do it now. Until then you play as before. Next step: <npc>, <zone>." + knop "Show the way"
op het paneel (`data.cq`/`cqGo`, de `go` van `ns.ForeverClassQuestList`), voor elke vorm van een rol van jouw richting
die je op level bereikt maar niet kent (ook Bear Form 10, Defensive Stance 10). Quest-ids: al in ForeverClassQuests.lua
(A 98393…98397, H 98340…98362, mh-research 16 nov). Nieuwe keys `FHOWTO_EARLY_CQ_FMT`/`_AT_FMT` in 7 packs (zelf vertaald).
(3) `class_check` C7: per class-quest-vorm een variant zónder die ene quest; FOUT als MH een rol kiest waarvan je de vorm
niet kent terwijl je de vorm van een andere bereikte rol wél hebt, of de quest niet noemt (alleen als de vorm op dat level
al te halen is). Dump kent nu ook de quest-spells van de andere classes en Battle Stance (startspell). BEWEZEN: met de
reparatie tijdelijk uit gaf C7 precies "Druid richting 2 level 20-60: picks the cat role while you have …"; met de
reparatie 0 FOUT. Eerste C7-versie ("lege rij") miste Robs geval (Faerie Fire bleef staan) — daarom de vorm-vraag.
Warrior: alleen één rol per richting, dus niets om op terug te vallen; Fury 20-29 zonder Berserker Stance (quest 30) is
geen fout. Offline: healback_test ALL OK (20 zonder Cat: Bear-volgorde + quest-regel + knop, C → Bear; met Cat: Cat),
voor/na-dump 0 schermen gewijzigd voor spelers mét quests.

## ▶▶▶ 30 nov (Bouwchat 30-11): heal-knop C als Bear GETEST door Rob; volgende release pas op zijn level 20

Rob via Sparring: heal-knop C in Bear Form in een gevecht werkt (*"sorry je had gelijk, we laten het zo"*). Release:
*"een release doen we weer als ik 20 ben zodat we de cat versie ook kunnen testen"*. Dus nu GEEN release-voorbereiding.
Open voor die release: C vanuit Cat Form, Cat-volgorde, en de rest van de 30-nov-punten in TESTLIJST.

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 9 — volgende-klap-uitleg in de tooltip van het icoon (`/reload`; geen tag)

Rob via Sparring: *"Uiteraard volg ik je advies weer."* (optie C). "Maul (1) not hitting at once? …" (en Heroic Strike,
Cleave) staat op het paneel niet meer bij "When needed", maar in de tooltip van dat icoon in de volgorde-rij(en)
(`data.tips`, ook rij 2: Cleave). How you play (tekst) houdt de zin. `class_check` C2 telt de tooltip als uitgelegd en
kijkt nu ook naar rij 2 (dump: regels `P` en `T`). GEMETEN offline: volgende-klap-regels in "When needed" 410 → 0,
Cleave-tooltip 126×; tekst 0 schermen gewijzigd; class_check 0 FOUT met controles OK (dus de tooltip telt echt mee).
Geen nieuwe teksten, dus geen vertaling nodig.

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 7 — tweede rij "2+/3+ vijanden" in What to press + klus 8 mana-tip Bear (`/reload`; geen tag)

Klus 7, Rob via Sparring: *"is het niet handiger om dan 2 soorten lijnen te maken met een volgorde bij 1 vijand en een
volgorde bij meerdere vijanden?"* → *"doe maar klus 7 (en hou ook rekening met de cat vorm …)"*. `AOE_ORDER` in
`ForeverHowToPlay.lua`: rij 1 heet "Order now, 1 enemy", rij 2 "N or more enemies", alleen als de AoE-spell van die rol nu
bekend is; de "Several enemies?"-regel van die spell valt dan weg; pure AoE-spells (`drop1`: Rain of Fire, Hellfire,
Blizzard, Flamestrike, Arcane Explosion, Cleave) gaan uit rij 1 (AFGELEID: op één vijand alleen een zwakkere klap).
GEMETEN (DB2 71139): Faerie Fire 1 doel (dus niet in rij 2), Swipe chain 3, Demoralizing Roar gebied; Thunder Clap mag in
Battle+Defensive, Whirlwind alleen Berserker, Revenge alleen Defensive. Drempels en volgordes: mh-research
`C:\Users\RobHu\Tools\verhuizing\aoe-per-class-30-11.md` (bron per regel in de code-comment). Drempel 2+: Bear, Warrior
(alle 3), Paladin Prot. 3+: Balance, Paladin Ret (bronnen 2+/3+, gekozen 3+), Hunter (Icy Veins 2+, twee andere 3+),
Shaman Ele/Enh, Mage, Warlock, Rogue Combat 2+ (Blade Flurry, talent: offline niet te zien). Geen rij: Cat (alle Cat-spells
1 doel), healers, Assassination, Subtlety, Shadow. Magma Totem heeft geen toets (blok D) → Shaman-rij noemt Searing Totem.
Voor/na-dump (2880 schermen, 1-40, beide indelingen): Warrior 166, Paladin 84, Hunter 138, Shaman 116, Mage 162, Warlock
126, Druid 10, Rogue 0, Priest 0 gewijzigd; 0 fouten, 0 situatieregels zonder vraag. Rob zag de twee rijen al (level 19).
Klus 8 (Rob: *"Ja, dat is een goed idee voor jou."*): Bear-beginnersfout over wisselen + "Esc > Options > Combat >
Personal Resource Display … Rage met je mana eronder; Edit Mode verplaatst hem" (Rob GEMETEN met screenshot). Menunamen
GEMETEN per taal (GlobalStrings wowf: GAMEOPTIONS_MENU, COMBAT_LABEL, DISPLAY_PERSONAL_RESOURCE, HUD_EDIT_MODE_MENU);
7 ForeverHowToPlay-packs + enUS. Vertalingen zelf gemaakt, niet nagekeken.

## ▶▶▶ 30 nov (Bouwchat 30-11): Forever "Next: at level N" noemt nu ook class-quest-spells (Cat Form) (`/reload`; geen tag)

Bijvangst bij klus 7 (Sparring 30-11). GEMETEN: "Next" kwam alleen uit de trainerlijst, dus een Druid op 19 las "at level
20 you get Omen of Clarity, Rebirth" zonder Cat Form (768, questbeloning, "Requires level 20" GEMETEN). `LiveNext` in
`ForeverHowToPlay.lua` voegt nu de spells uit `ns.ForeverClassQuestList()` toe (niet `done`, level > jouw level); het
eerstvolgende level = het laagste van trainer en quest. Offline-test (healback_test): op 19 staat Cat Form erin, met de
quest `done` niet. In het spel nog niet gezien.

## ▶▶▶ 30 nov (Bouwchat 30-11): Krol'dok Stronghold Horde-quests (Zygor) + dungeon-quests opnieuw gegenereerd

Rob via Sparring: *"Ja, jouw advies."* (punt 5). Zygor (toegestane bron, Rob 22 nov) hernoemde de Krol'dok-gids naar
"Krol'dok Stronghold Quests" en voegde een Horde-gids toe; `tools/build_dungeon_quests.py` herkende de naam niet meer
(KROLDOK zou bij een volgende run verdwenen zijn) en weigerde te schrijven door de zone "Arathi Highlands" (UiMap 1417,
GEMETEN wowf 71139). Beide gerepareerd, `--write`: KROLDOK 12 → 40 rijen (24 Horde, Alliance bijgewerkt: A Small Favor,
No Soldier Left Behind, Carving a Path, A Miner Problem; Eye of Mugg nu `inside`), plus 3 nieuwe Alliance-rijen uit eerdere
Zygor-updates (98824 Prehistoric Prism, 94789 Call of Air, 96264 Elemental Aid) en hun NPC-namen per taal. Andere dungeons:
aantallen ongewijzigd. Coördinaten = Zygor (niet in het spel gezien).

## ▶▶▶ 30 nov (Bouwchat 30-11): class-controleur A+B gerepareerd, en in de lint als [31] (`/reload`; geen tag)

Rob via Sparring: *"a en be ja"*. A: `ForeverHowToPlay.lua` NEXT_SWING (Maul, Heroic Strike, Cleave, Raptor Strike; DB2
bit 0x4) → elke next-swing-aanval in de volgorde krijgt de regel FHOWTO_EARLY_MAUL_FMT (algemeen; de Bear-tekst gelijk).
B: KEEP_NOTE Battle Shout → "(costs Rage: use it early in the fight)" achter de Keep-on-regel én in de tooltip van het
icoon (FHOWTO_EARLY_KEEP_RAGE, 7 talen, zelf vertaald). Voor/na-dump: WARRIOR 320 schermen anders (zoals bedoeld); 16
DRUID-schermen (oud, level 4-7) = test-artefact: de test kent Healing Touch rang 1 (startspell 5185) niet, dus C en F4
delen dan het Rejuvenation-plaatje en pairs-volgorde beslist (AFGELEID; in het spel is C dan Healing Touch).
`run class_check` daarna: 0 FOUT, 0 NAKIJKEN. `tools/lint_addon.py` [31]: draait class_check (SOFT) alleen als git status
een Forever-bestand (of class_check) noemt.

## ▶▶▶ 30 nov (Bouwchat 30-11): Enchanting-kampspullen op de beroepskaart + Camping-uitleg (`/reload`; geen tag)

Rob via Sparring: *"Ja, jouw advies."* (punten 4 en 6). `ForeverProfGuide.lua`: INFO.ENCHANTING.extra = twee regels
FPROFG_CAMP_ENCHANTING (Lute 20, Salvager 140, Forge 300, gedeelde cooldown 1 uur) en FPROFG_LATER_ENCHANTING (Legacy Point
150/225/300, Certification op 300, Runed Arcanite Rod 78 recepten). FWIW_CAMP_B noemt de drie Enchanting-features en
"Expert Campfire Kit (Cooking 220, 10; you learn it at 200)". GEMETEN DB2 71139: blauwdrukken 273103=140, 273116=300,
273101 Expert Campfire=200 (de KIT 279974 vraagt 220: de oude tekst klopte dus, punt 6 = geen fout), Lute 279976 skill 20,
reagents, Salvager vraagt Runed Golden Rod (375), achievements 62018-62020, Arcanite Rod 377 = 78 recepten. Clientnamen
per taal GEMETEN (ItemSparse/AreaTable/CharTitles/SpellName per locale + Wowhead-tooltip quest 97917) en ingezet (ook esMX-
overlay). NIET gemeten en dus weggelaten: Shaper's Terrace, Alynsia, Beneris. OVERGENOMEN (helper via Sparring): drops van
de blauwdrukken, Boosted Stats-effect, gedeelde cooldown, prijs Certification, titel voor het hele account. Open (oud):
esMX FWIW_CAMP_B zegt "The Great Outdoors" in het Engels; Merchant's Favor-namen niet gemeten.

## ▶▶▶ 30 nov (Bouwchat 30-11): class-controleur stap 1 gebouwd (`run class_check`; alleen melden)

Rob via Sparring: *"Ja, jouw advies."* (plan stap 1: controles 2, 4, 6 en 1). `tools/class_check_dump.lua` (offline alle
Forever-schermen: 2 indelingen × 9 classes × 3 richtingen × level 1-60 = 3240) + `tools/class_check.py` (DB2 wowf):
C1 eerste stap kost Rage/combo points zonder uitleg (SpellPower; + NAKIJKEN: Keep-on die Rage kost), C2 next-swing zonder
uitlegregel (SpellMisc Attributes_0 0x4), C4 macro leest vorm-voorwaarde na een vormwissel / castsequence naar een vorm
zonder "!", C6 "Spell (**Key**)" en die toets castt hem niet. Elke controle met tegencontrole (Maul/Wrath, Eviscerate/
Sinister Strike, Heroic Strike, synthetische macro's); IGNORE-lijst leeg. Eerste run 30 nov: alle controles OK, 0
paneelfouten, 22565 C6-paren: 12 FOUT (Warrior Heroic Strike vanaf 8, Cleave vanaf 20: geen "next swing"-regel; alle
richtingen/indelingen) en 6 NAKIJKEN (Warrior Battle Shout bij "Keep on" kost Rage). Meldingen + advies bij Sparring;
NIETS gerepareerd. Controles 3 en 5 nog niet. Niet in de lint (eerst Robs ja op het advies).

## ▶▶▶ 30 nov (Bouwchat 30-11): Forever "Rest first"-melding zegt nu "jouw" mana/leven (`/reload`; geen tag)

Rob via Sparring: *"Ja, jouw advies."* De melding komt als je een VIJAND aanklikt; "20% mana. Drink first" las (vooral
fr/es/pt/ru) als de mana van de vijand. FWARN_REST_MANA/HEALTH/BOTH_FMT, LOW_MANA/LOW_HEALTH en ON nu met "your" in enUS,
nlNL, de/fr/es/pt (Translations2026.lua) en ruRU (mh-writer, niet nagekeken). itIT heeft deze keys niet (GEMETEN: alleen
in enUS/nlNL/ruRU/Translations2026) → toont het nieuwe Engels. check_drift: alleen de 2 al bekende (GEARLADDER_FOOT,
MBUFF_EUI_OVERLAP_HINT); deze keys hebben geen vastgelegde herkomst ("ONBEKEND").
Draaiboek 12.1.7: datum GEMETEN bij Blizzard (1 dec; EU 2 dec AFGELEID), commit 8bc067c.

## ▶▶▶ 30 nov (Bouwchat 30-11): Bear-beginnersregel + "mana komt terug" (GEMETEN door Rob; `/reload`, geen tag)

Rob, in Bear Form buiten gevecht, `/run print(UnitPower("player",0))` 2× met ~10 s: *"de eerste keer 511 en bij de tweede
keer 649"* → mana komt in Bear Form terug (buiten een gevecht; in een gevecht NIET gemeten, dus de zin zegt "out of a
fight"). Bear-rol beginnersregel over wisselen + "Out of a fight your mana does come back while you stay in the form."
(ForeverHowToPlay.lua + 7 ForeverHowToPlay_*-packs, mh-writer, niet nagekeken).

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid — MH volgt je vorm (Bear/Cat) voor C en de volgorde (`/reload`; geen tag)

Rob: *"Ik wil als kat gaan levelen, maar als ik een dungeon ga, wil ik als beer gaan tanken … er moet eigenlijk niet één
vaste regel zijn."* → op "MH volgt wat de speler doet": *"Ja"*. Vervangt de keuze (a)/(b) "Feral-rol na 20".
`ForeverBlock.lua`: `lastForm` = laatste dier-vorm buiten een gevecht (GetBonusBarOffset 3 Bear, 1/2 Cat); bij
UPDATE_SHAPESHIFT_FORM / PLAYER_REGEN_ENABLED / PLAYER_ENTERING_WORLD meteen (geen timer) de formHeal-macro's herschrijven
(EnsureMacro, alleen buiten een gevecht, alleen als de macro al bestaat); `ns.ForeverHealBackForm()` = lastForm, anders de
rol per level. Diagnose: `ns.db.foreverHealBack` {back, seen, why, at, keys}. `ForeverHowToPlay.lua` RoleOrderSecs: een
richting met twee vormen kiest de rol van de vorm waarin je NU zit (als je dat level hebt); paneel ververst 0,2 s na een
vormwissel (buiten een gevecht). Tip HEAL_BACK: "(changed form during the fight, or it does not work: Ctrl-1)" (8 talen).
GEMETEN: UPDATE_SHAPESHIFT_FORM in Blizzards Forever-eventlijst; EditMacro vanuit een event buiten gevecht doet MH al
(Robs macros-cache). AFGELEID: dat het event direct vóór een pull op tijd komt. Offline healback_test 10/10 (sessie
844fe08b); voor/na-dump: alleen DRUID anders.

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid Bear — Maul-regel, Swipe vanaf 2 (`/reload`; geen tag)

Rob via Sparring: *"Ja"* (op 3 tekstregels; bron 2 mh-research-rondes, eens: DB2 71139 + Wowhead 6807/6808/779). Vervangt
Robs eerdere "swipe … alleen maar met 3 of meer" (29 nov). `ForeverHowToPlay.lua`: ORDER_EXTRA Swipe → nieuwe key
FHOWTO_EARLY_AOE2_FMT (AOE3 verwijderd; de drempel zat alleen in die tekst); Bear-blok in EarlyBlock + situatie-regel
FHOWTO_EARLY_MAUL_FMT (zolang Maul op een Bear-toets staat; NIET "nog eens drukken annuleert": ongetest); roltekst stap 6
"Swipe on two or more", "10:" + "Maul gets a stronger rank every 8 levels (18 … 58)" (GEMETEN ForeverTrainerData:
6808/6809/8972/9745/9880/9881). De pull/rage-regels van vanmiddag beginnen nu met een vraag (ShortSitu-label; vóór: 20
regels zonder "?"). Voor/na-dump (scratch dump_test, sessie 844fe08b): 2880 schermen, alleen DRUID anders (36), 0 fouten,
0 situatieregels zonder vraag. 8 talen (mh-writer, niet nagekeken).

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid heal-knop C optie B — in een gevecht weer terug in je vorm (`/reload`; geen tag)

Rob via Sparring: *"eerst B proberen"* → GEMETEN door Rob met `/castsequence reset=combat Rejuvenation, Bear Form`, 2× in
Bear Form: *"ja dit werkt :)"* (in of buiten gevecht onbekend). `ForeverBlock.lua` BodyRaw: is je rol-vorm (nieuw
`ns.ForeverRoleForm()` in ForeverHowToPlay.lua = de vorm van RoleOrderSecs: Feral Bear 10-19, Cat vanaf 20, AFGELEID zoals
voorheen) een vorm die C verlaat, dan eerst `/castsequence [combat(,no<eigen vorm>),@player] reset=combat Rejuvenation,
!<vorm>` en de /cast-regel met `nocombat`; een vorm met een eigen spell op C (Bear FR 36+ in 12×4) houdt die spell en zit
niet in de reeks. Balance/Resto ongewijzigd. "!" in een castsequence: AFGELEID, niet gemeten (TESTLIJST). How you play: nieuwe
key FHOWTO_EARLY_HEAL_BACK_FMT als de macro een /castsequence heeft (8 talen; de/es/fr/pt/ru mh-writer). Offline bear_test
(sessie 844fe08b): 3 richtingen × 6 levels × 2 indelingen, max 223 tekens. ⚠️ Keuze bij Sparring: Feral 20+ = Cat volgens MH;
tankt Rob op 20+ als beer, dan zet C hem in een gevecht in Cat Form.

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid Bear level 10-17 — eerst trekken, eerst slaan (`/reload`; geen tag)

Rob via Sparring: *"ja op je advies"*. Feiten: ronde A (29 nov, Wowhead) + ronde B (30 nov, mh-research, DB2 71139;
`C:\Users\RobHu\Tools\verhuizing\bear-opener-ronde-B-30-11.md`), eens over Enrage 12 / Roar 10 Rage / Maul 15 / Bear 55%
basismana; B: Bash 14, Swipe 16, FF in Bear 18. `ForeverHowToPlay.lua` EarlyBlock (Bear-rol): regel FHOWTO_EARLY_BEAR_PULL_FMT
zolang je geen Faerie Fire hebt, FHOWTO_EARLY_BEAR_RAGE zolang je geen Enrage hebt (regels, geen stappen: Wrath en Maul
delen toets 1); ORDER_EXTRA DRUID + Bash (INTERRUPT, alleen Bear). Bear-rol "Beginner mistakes" + regel over wisselen
("ruim de helft van je basismana", Sparring). 8 talen (mh-writer, niet nagekeken). Offline bear_test (sessie 844fe08b)
level 10/11/12/14/16/18/20, beide indelingen: zoals bedoeld; 18+ rij ongewijzigd. Robs "mana komt in beervorm terug": NIET
gemeten (ronde B: overgenomen) → weggelaten; meting voor Rob voorgesteld via Sparring.

## ▶▶▶ 30 nov (Bouwchat 30-11): Blacksmith Hammer "koop 1×" in de route + Druid heal-knop C kapot (`/reload`; geen tag)

**Hamer** (Rob via Sparring, Notion-bord: *"toevoegen dan"*). `tools/forever_skillroute.py`: een tool-categorie die je
koopt (een item dat niemand maakt; GEMETEN 162 = 5956) krijgt een stap `b<item>:<items>` vlak vóór de eerste stap die hem
vraagt (vóór diens leer-regel). GEMETEN: Blacksmithing vóór 2666 (skill 45), Engineering vóór 3922 (30); items die tellen
5956/260811/285280/285281 = precies de `have`-lijst van de Find-categorie "hammer" (`ForeverVendors.lua:34`). Nieuwe
controle in `--report` OK; andere routes ongewijzigd. `ForeverSkillup.lua`: `b` in RouteSteps/RouteText/RouteSimple;
verkoper = eerste rij van de Find-categorie met dat item (`ToolSeller`), ook voor de knop "The way to …". 4 keys
FSROUTE_BUY_FMT/_NOW_BUY_FMT/_BUY_WHY/_THEN_BUY_FMT in 7 talen (de/es/fr/pt/ru mh-writer, niet nagekeken). Offline
`toolroute_test.lua` 12/12, 9 bestanden compileren.

**Druid heal-knop C — FOUT, zit in 5.13.0** (Rob, Notion 07:31 UTC: *"Nee hij doet healing toch, wat ook op c staat
natuurlijk, maar dat duurt te lang midden in een gevecht"*). GEMETEN in Forever `WTF/…/<zijn Druid>/macros-cache.txt`:
"MH C" = `/cancelform [bonusbar:3][bonusbar:1/2]` + `/cast [bonusbar:3,@player] Rejuvenation; [bonusbar:1/2,@player]
Rejuvenation; […nobonusbar:1/2/3] Healing Touch` (zoals bedoeld). AFGELEID: na /cancelform ziet de /cast-regel in Forever
al "geen vorm" → Healing Touch (de bouw nam het omgekeerde aan, NIET gemeten, `ForeverBlock.lua:635`). Test T1/T2 voor Rob
via Sparring gevraagd (T1 = `/cancelform` + `/run print(GetBonusBarOffset(), GetShapeshiftForm())`; T2 = `/cast [@player]
Rejuvenation` in Bear Form: één druk uit de vorm + Rejuvenation?). Reparatie hangt daarvan af: T2 ja → /cancelform weg;
T2 nee → keuze Rob (advies: C in een gevecht altijd Rejuvenation).
✅ GEREPAREERD (zelfde dag): Rob op T2 (level 19, Bear Form), via Sparring: *"ja dat werkt"*. T1 GEMETEN door Rob (2e
poging, met /run): *"hij geeft trouwens dan T1 0 0"* = na /cancelform ziet dezelfde druk al geen vorm meer (de oorzaak). `ForeverBlock.lua` BodyRaw: geen /cancelform meer, C =
`/cast [bonusbar:3,@player] Rejuvenation; [bonusbar:1/2,@player] Rejuvenation; [nobonusbar:1/2/3] Healing Touch` (Forever
haalt je zelf uit de vorm). `ForeverHowToPlay.lua` LiveNow leest de vormen nu uit de `[<vorm>,@player]`-stukken. Offline
heal_test (sessie 844fe08b) 48 gevallen: 0× /cancelform, 0 ERROR, heal-tip 10× (gelijk aan 29 nov). Bestaande macro's
worden bij SPELLS_CHANGED (o.a. /reload) herschreven (AFGELEID). Open: Robs vraag "kan ik met deze ene knop weer in
beer vorm?" — opties bij Sparring, niet gebouwd.

**`/mh order hp` = VERKLAARD, niets gebouwd** (Rob via Sparring: *"doe maar"*). GEMETEN: Forever-SV `foreverHpProbe` 3×
secret=true (1× buiten gevecht). Blizzards Forever-API-docs (Gethe wow-ui-source `forever`, UnitDocumentation.lua; scratch
`hp_doc.py`, sessie 844fe08b): UnitHealth `SecretReturns = true` (altijd, ook buiten een gevecht; live gelijk),
UnitHealthMax alleen `SecretWhenUnitHealthMaxRestricted`, UnitHealthPercent ook `SecretReturns`. De probe klopt (OR van de
twee). Geen andere addon (in Forever alleen Details' `issecretvalue`, die geeft false). Gevolg (AFGELEID): een "weinig
leven"-regel kan MH niet zelf beslissen; alleen tonen (balk/kleurcurve) zou kunnen — nieuw onderzoek, alleen op Robs vraag.

## ▶▶▶ 30 nov (Bouwchat 30-11): nachtcontrole C2 "item 1" (ForeverClassVendors.lua:182) = loos alarm, GESLOTEN

Rob (Notion-bord, via Sparring 30-11): *"Kijk na en als loos alarm sluit dit topic dan"*. GEMETEN: `local tier, item = 1,
list[1] and list[1][1]` geeft in Lua de 1 aan `tier`; `item` = `list[1][1]`, een echt item-id uit FOREVER_AMMO. Het
C2-patroon `\bitem(?:ID|Id)?\s*=\s*(\d+)` (`tools/data_check.py:49`) leest de tekst "item = 1". Het stond ook als Forever-item
"1" in `Modules/SelftestData.lua` (dus ook in `/mh selftest`). Gesloten door de regel te splitsen (`local tier = 1` /
`local item = …`, gedrag gelijk) + `run data_check --emit`: item 566 → 565, `run data_check` C2: 0 nakijken. NACHTCONTROLE.md
en REGIE.md niet aangeraakt (eigen schrijvers); de nachtcontrole van 1 dec hoort 0 te zeggen.

## ▶▶▶ 30 nov (Bouwchat 30-11): Forever beroepen — een tool (rod) maar 1× maken (`/reload`; geen tag)

Opdracht van Sparring 30-11, Robs woorden op "mag ik dit naar de bouwchat sturen?": *"klinkt goed"*. Bron: mh-research-
rapport 30 nov (video Enchanting 1-300). GEMETEN vóór: `ForeverSkillRouteData.lua` had m7421>7, m7795>130, m13628>180,
m13702>220 (Runed Copper/Silver/Golden/Truesilver Rod als skill-stap; ~36 parels, rods BoP).
- `tools/forever_skillroute.py`: een recept dat een tool maakt (ItemSparse.TotemCategoryID > 0) is nooit een skill-stap.
  Twee passes: eerst zonder tools, dan de tools die de stappen vragen (SpellTotems; plus tools die nodig zijn om die te
  maken) als nieuwe stap `o<spell>:<item>/…` op het leermoment; een stap stopt waar zo'n tool leerbaar wordt. Een tool-
  categorie met een item dat niemand maakt = kopen (Blacksmith Hammer 162; Forever heeft ook een gemaakte hamer 1317963 rond
  195, die nemen we dus NIET). De items achter `:` tellen allemaal als die tool (TotemCategory type + masker: rods 1/3/7/15,
  Truesilver telt als Copper; Runed Arcanite Rod 16207 ook). Controles in `--report`: Enchanting maakt de 4 rods 1×, geen
  rod als stap, haalt 300, Truesilver telt als Copper; elke stap heeft zijn tool vóór zich. Alle OK.
- GEMETEN na (zelfde schatting als in het spel, scratch `tool_cost.py`, sessie 844fe08b): Enchanting parels 36 → 2,
  rods-materiaal 48 → 4, gewone crafts iets meer (Inferior Stamina 16 → 22, Greater Magic Wand +9, Strength 6× op 200-205).
  Engineering: Arclight Spanner 1× op 50 (stond er eerst niet in), Gyromatic Micro-Adjustor 16× → 1× (op 175); 185-195 nu
  Explosive Sheep 4×, Advanced Target Dummy 4×, Big Iron Bomb 6× (60 Steel Bar minder; nieuw 16 Heavy Leather, 18 Iron
  Bar, 4 Gyrochronatom). Tussenvraag over Engineering ligt bij Sparring (mijn advies: zo laten). Alchemy, Blacksmithing,
  Leatherworking, Tailoring, Cooking, First Aid: route byte-gelijk.
- `ForeverSkillup.lua`: RouteSteps leest `o`; HaveTool (bags + bank); RouteText "Make X once…" (weg zodra je hem hebt),
  RouteSimple "Now: make X once" / "Then make X once"; Next step (`Surest`) slaat tool-recepten over (TOOL uit de routedata).
  4 nieuwe keys FSROUTE_ONCE_FMT/_NOW_ONCE_FMT/_ONCE_WHY/_THEN_ONCE_FMT in enUS, nlNL, ForeverClassQuests de/es/fr/pt/ru
  (mh-writer; zelf vertaald, niet nagekeken; woord "tool" GEKOZEN, niet gemeten in de client).
- Offline getest (scratch `toolroute_test.lua`, sessie 844fe08b): 9/9 OK (skill 1 zonder rods, 120 met alleen Copper,
  250 met Truesilver = geen rod-regel, Next step op 150 geen rod, Engineering spanner + adjustor 1×). Lint 0 HARD.
  ⚠️ AFGELEID: dat Next step op 150 vóór de fix een rod koos (de test bewijst alleen dat hij het nu niet doet).
- NIET gedaan (Rob: later): verkoper-recepten, disenchant als eerste stap, kampspullen, Legacy-punt op 150/225/300. Ook niet:
  de route zegt niet dat je een Blacksmith Hammer moet kopen (Engineering/Blacksmithing hebben hem nodig) — kandidaat.
- Open uit de ochtendronde: Zygor Forever heeft een nieuwe Horde-gids Krol'dok Stronghold Quests; MH heeft daar alleen
  Alliance (`ForeverDungeonQuestsData.lua` KROLDOK). Kandidaat, niet begonnen. 12.1.7 1 dec (VS) / 2 dec (EU): draaiboek.

## ▶▶▶ 29 nov nacht, laat (Bouwchat 29-11 (2)): Druid heal-knop op C, Ferocious Bite naar X (`/reload`; geen tag)

Rob via Sparring: optie B *"En inderdaad, de healgroep op C, optie B."*, daarna optie A *"Ja, ik volg je advies."*
(Shift-C VERVALT). `ForeverBlock.lua` BodyRaw: nieuw veld `def.formHeal` (in SKIP_FIELD): in een vorm zonder eigen spell
op die toets `/cancelform [bonusbar:…]` + `[…,@player] Rejuvenation`; base blijft Healing Touch. `ForeverBlock_Druid.lua`:
C = formHeal Rejuvenation (12x4: bear Frenzied Regeneration blijft, dus Bear vanaf 36 = FR), X cat = Ferocious Bite (beide
indelingen; de kat verliest daar alleen Nature's Grasp). "Tweede druk terug in de vorm" kan NIET samen met "caster C =
Healing Touch" (AFGELEID: een macro ziet niet of je net uit je vorm kwam) → optie A: nog eens C = Healing Touch, terug met
Ctrl-1/Ctrl-2. `ForeverHowToPlay.lua`: LiveNow `out.formHeal` (uit de eigen /cancelform-regel), EarlyBlock regel
FHOWTO_EARLY_HEAL_FORM_FMT voor Bear/Cat + tooltip (FHOWTO_EARLY_HEAL_GROUP/_WEAK_FMT/_FR_FMT, Situ `tip`), Bear met FR =
"Low on health? FR (key)"; teksten "Ferocious Bite (**C**" → X in 8 talen. Nieuwe keys in enUS, nlNL, ForeverClassQuests
de/fr/es/pt/ru (zelf vertaald, niet door een moedertaalspreker nagekeken; Wut/Ira/Raiva/Rage zoals de packs al zeggen).
GEMETEN offline: macro's per level/rol/indeling (scratch heal_test, sessie d39f29b7: 151-162 tekens), 1440 schermpjes
vóór/na: 31 anders, alleen DRUID (21 Cat oude heal-regel → nieuwe, 10 Bear nieuw, 17 Ferocious Bite C→X). Lint 0 HARD.
⚠️ AFGELEID, niet gemeten: dat `/cancelform` + `/cast Rejuvenation` in Forever in één druk werkt → TESTLIJST.
✅ Daarna ook Enrage (Q) als stap 1 van de Bear-volgorde (Rob via Sparring, na zijn test: X kost Rage, na het wisselen heb
je niets). GEMETEN Wowhead Forever-tooltips 29 nov: Enrage 5229 level 12, 1 min cooldown, 10 Rage meteen + 20 in 10 s,
-27% basis-armor in Bear Form (de "Beginner mistakes"-regel blijft: niet als je harde klappen krijgt); Demoralizing Roar
10 Rage, Maul 15 Rage; Faerie Fire 770 kost 55 mana; Bear Form 55% basismana. Gekozen: stap in de volgorde, niet een
situatieregel, want 1 min cooldown = bijna elk gevecht klaar. Stap 1 noemt geen andere spell (de rij sorteert op de eerste
plek in de tekst). Q = Enrage in beide indelingen. 8 talen (mh-writer). Snap: Bear 12-17 "Enrage → Demoralizing Roar →
Maul", vanaf 18 met Faerie Fire na Enrage; alleen DRUID.
✅ Daarna de drink-knop (Rob: *"Ja, doe die knop ook maar voor Carola. En kunnen we die macro standaard in onze macro's
zetten"*): `ForeverMacros.lua` DEFS-rij `drinkcall` ("MH+ Drinking", auto, niet voor WARRIOR/ROGUE via `noClass`) =
`/mh macros drink` + `/use [nocombat] item:<beste water>`. De melding (FMAC_DRINKCALL_MSG, 7 packs) gaat via DrinkCall:
raid → party → say, met terugvallen, want IsInGroup/IsInRaid staan NIET in Blizzards Forever-API-docs (GEMETEN,
wow-ui-source forever 1.60.1 PartyInfoDocumentation; C_ChatInfo.SendChatMessage wel). Offline getest (scratch drink_test,
sessie d39f29b7): 4 kanaalgevallen goed, 55 tekens, Warrior zonder rij. NIET in het spel.
✅ Fable-controleronde vóór 5.13.0 (2 helpers, Fable, alleen lezen; Robs go via Sparring met deze voorwaarde). Code,
gerepareerd: (1) ShortSitu knipte 9/19 ruRU-labels af (fullwidth "？" in een byte-set) → `^(.-%?)`; (2) ForeverTrainer
KeyFor telde `formHeal` mee (Rejuvenation "op C") → overgeslagen; (3) [?] bij writ-/reagent-regels opende "Profession
tools" → `item(..., wiw)` WRITS/REAGENTS; (4) writ-venster "Show the way" zei altijd "other continent" → eerst de Find-rij
(`go()`), yield-test op de terugval. Teksten, gerepareerd (mh-writer, 7 talen): Keep on-zin ("zet het opnieuw aan als het
weg is"; Lightning Shield/Battle Shout lopen af), Resurrection Sickness "tot 10 minuten (korter op laag level)" + "geen
Sickness bij teruglopen", Druid-beginnersfout noemt C, Nature's Grasp weg uit "werkt in een vorm", knopnaam in
FWRIT_SW_DESC (nl Wijs de weg; de/fr/es/pt/ru eigen FVEND_TIP_WAY), es geen vosotros in de drinkmelding, ru "смотритель
стойл" (GEMETEN npc 10050), "The Great Outdoors" in de/fr/es/pt/ru (GEMETEN quest 95998; esMX niet gemeten, blijft
Engels), pt/es "saia/sal primero", es/pt cajón/caixote, fr "Après un ennemi tué", pt "Pouca mana". NIET gedaan (twijfel of
bewuste keuze, staat in het rapport): raidnamen en Ta'shkal in sommige packs weggelaten (niet gemeten), Fade-zin solo,
"Bane"-woord, fr Secourisme/Premiers soins, es "élite poco común", groupfinder-chat (INSTANCE_CHAT) voor de drinkmelding.
✅ RELEASE 5.13.0 voorbereid en getagd (Robs go via Sparring: *"Go voor een release."*): beide .toc 5.13.0,
Changelog.lua + CHANGELOG_5130_1..6, `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.13.0.md` (byte-gelijk GEMETEN), CHANGELOG.md,
SITE_SEIN (release-regel + 8 regels op "getagd"). Na de tag: Actions-run en CF-bestanden nameten (zie de commit hierna).
✅ 5.13.0 STAAT OP CURSEFORGE (GEMETEN CF-API 29 nov): 9887667 (12.x) en 9887706 (-forever, 1.60.1), Release; run
46258515258 groen; GitHub-release met beide zips. SITE_SEIN bijgewerkt.
OPEN hierna (Sparring 29-11): (2) Bear-opener 10-17 + kosten vormwissel (ronde B, dan tekst); (3) `/mh order hp` gaf 3× secret=true, ook
buiten gevecht: probe zelf nakijken, alleen melden.

## ▶▶▶ STAND 29 nov nacht (Bouwchat 29-11, context vol → OPVOLGER via de ingang)

Laatste commit: zie git log (alles gepusht). Op main, NIET gereleased sinds 5.12.1 (allemaal `/reload`, niets getagd):
What is what (knop op Now, Back, +15 onderwerpen, +3 pet-onderwerpen, [?] in Do this now), What to press met icoontjes +
vorm-rollen (Bear/Cat/stances) + Swipe 3+ + Cat-heal "leave Cat Form first" + tooltip op slot + knop op How you play +
chatregel bij uitgaan, Taunt-regel Prot, rare-lijst opnieuw (394), Forever-deel SURVEY_RESULTS, `/mh order hp`.
GEZIEN door Rob: What to press optie B ("stukken beter"), Druid 18 Bear-schermpje (klopt).

OPEN — voor de opvolger, in deze volgorde:
1. ✅ GEBOUWD 29 nov laat, als optie B+A op C (zie de sectie hierboven; Shift-C vervallen). Oude tekst:
   **Feral heal-knop (Rob via Sparring: "Ik volg uiteraard jouw advies weer").** Eerst voorgesteld op C, maar C is GEEN vrije
   toets (12x4 `ForeverBlock_Druid.lua:93`: Cat = Ferocious Bite, Bear 36+ = Frenzied Regeneration). Gecorrigeerd voorstel
   aan Sparring: **Shift-C** (nu alleen caster Regrowth, `:105`). WACHT op Robs woorden voor Shift-C. Ontwerp:
   in Bear/Cat (bonusbar:1/2/3) → `/cancelform` + Rejuvenation @player; tweede druk binnen 10 s terug in de vorm
   (`/castsequence [@player] reset=10 Rejuvenation, <vorm>`); kan "de vorm waar je in zat" niet met één macro, dan de
   vorm van je rol (Feral: Bear onder 20, Cat vanaf 20; Sparring keurde die terugval goed). Als caster blijft Shift-C
   Regrowth. Nodig: BodyRaw (`ForeverBlock.lua:556`) moet een "verlaat vorm"-regel vóór de /cast kunnen zetten, met
   spellnamen via FirstFor/ClientName (gelokaliseerd); LiveNow/EarlyBlock: heal-regel voor form bear/cat noemt die toets
   (Bear nu GEEN heal-regel, Cat FHOWTO_EARLY_HEAL_LEAVE_FMT); tooltip: "in a group the healer heals you; out of Bear Form
   you are weak; from 36 Frenzied Regeneration (C)". Daarna voor/na 1440 (scratch snap.py: `snap before|after|diff`),
   panel/keep/live (scratch panel_test), 8 talen, lint, TESTLIJST.
   ⚠️ `/mh order hp` gaf eerst "Unknown command": `Core.lua` (~2971) liet "order hp" niet door. GEREPAREERD 29 nov nacht
   (Sparring GEMETEN, Robs vooraf-ja); lint [16]/[10] zag het niet (stond alleen in de "bewust niet getoond"-lijst).
2. **Stap 2: "Low on health?" laten oplichten** onder een grens (35%?). Eerst Robs uitkomst van `/mh order hp` in een
   gevecht (SV `foreverHpProbe`). Leesbaar → bouwen, met schakelaar (standaard aan). Niet leesbaar/secret → melden, niets bouwen.
3. **Tooltip-op-slot**: wacht op Robs melding of `/mh order why` ("tooltips while locked: yes/no").
4. **Rob test** (TESTLIJST 29 nov): What is what-onderwerpen + Back + [?], pet-onderwerpen, Taunt Prot (Rob's Prot is lvl 2),
   Cat-Druid volgorde/heal-regel, Fury Whirlwind / Prot Revenge, knop "What to press", rares.
Hulpmiddelen (scratchpad sessie 98cb22e6, `C:\Users\RobHu\AppData\Local\Temp\claude\E--World-of-Warcraft--retail--Interface-
AddOns\98cb22e6-…\scratchpad`): snap.py/snap_test.lua (alle 1440 schermpjes dumpen + vergelijken), panel_test.py
(+keep_test.lua kopie), back_check.py (taal-probe), rares_build.py/rares_check.py, taunt_test.lua. Feiten-bestanden:
`C:\Users\RobHu\Tools\verhuizing\whatiswhat2-*`, `pets2-*`.

## ▶▶ 29 nov avond laat (Bouwchat 29-11): What to press voor vorm-rollen + Swipe 3+ + tooltip op slot + knop (`/reload`)

GEZIEN door Rob (Druid 18 Bear, nl): klopt. Daarna Rob *"keuze b"*: Cat houdt de heal-regel met
FHOWTO_EARLY_HEAL_LEAVE_FMT ("leave Cat Form first", vormnaam uit de client), 7 packs; voor/na: alleen 21 Cat-schermpjes.

Rob (Druid 18 Bear-tank, screenshot via Sparring): verwarrend (geen Bear Form, Swipe als stap, heal-regel), geen tooltip
(slotje dicht), "Hoe zet ik hem aan?". Sparring: "je mag 1 tot en met 6 doen" (Robs "ik volg jouw advies" + vooraf-ja).
`ForeverHowToPlay.lua`: ROLES[].form (bear, cat, defensive, battle, berserker); RoleOrderSecs geeft form; LiveNow
`out.state[state][en]` (wat een toets IN die vorm cast, uit cls.keys[code][state]/all); EarlyBlock K() leest eerst de vorm;
"Keep on" krijgt de vorm-spell vooraan (FORM_SPELL); heal-regel weg voor form bear (Cat houdt hem nog: niet gevraagd);
ORDER_EXTRA.DRUID situ Swipe → FHOWTO_EARLY_AOE3_FMT, alleen form bear (GEMETEN 779 "Swipe 3 nearby enemies"); Bear-tekst
stap 5 "Maul one or two, Swipe three or more" in enUS + 7 ForeverHowToPlay_*; SetIcon: muis-bewegen aan, klik uit op slot
(SetMouseClickEnabled, anders als eerst) + `/mh order why` "tooltips while locked"; chatregel FORDER_AUTO_OFF_FMT bij
automatisch uitgaan (1× per sessie); `ForeverOverview.lua` knop body.order "What to press" op How you play. Nieuwe keys
FHOWTO_EARLY_AOE3_FMT, FORDER_BTN, FORDER_TIP_BTN, FORDER_AUTO_OFF_FMT (7 packs, esMX via es). Voor/na 1440: 63 anders
(Druid Bear/Cat, Warrior Prot Revenge, Fury Whirlwind); Rogue gelijk. NIET in het spel; TESTLIJST 29 nov laat.

## ▶▶ 29 nov avond (Bouwchat 29-11): Taunt-regel Prot Warrior OPGELOST (offline; `/reload`; geen tag)

Open testpunt 28 nov. Oorzaak GEMETEN (scratch taunt_test): F = Mocking Blow/Taunt per stance; LiveNow kende per toets
alleen het "beeld" (eerste bekende state = Battle), vanaf 16 Mocking Blow → geen Taunt. Fix (Sparring: Robs vooraf-ja 28
nov) in `ForeverHowToPlay.lua`: LiveNow zet de andere spells van een toets in `out.alt` (niet in byEn: eerste poging zette
ze in byEn en dan duwden Ambush/Garrote Backstab/Sinister Strike uit de Rogue-rij, GEMETEN in de voor/na-dump);
EarlyBlock gebruikt alt alleen voor een situatieregel als de rol-tekst de spell noemt (`named`). Voor/na-dump 1440
schermpjes (scratch snap.py): 35 veranderd, alleen +TAUNT-regel (Prot 10-40, Feral Druid 10-19 Growl), 0 rijen anders.
Rare-lijst: OPNIEUW GEMAAKT 29 nov (Rob: *"Wat betreft de rijlijst bijwerken. Je weet het, ik volg jouw advies."*),
`ForeverRaresAll.lua` 399 → 394 regels via rares_build.py (scratchpad sessie 98cb22e6): 8 grote + ~30 kleine
plekverschuivingen (0,1-0,8, Wowhead), 5 weggelaten (Broken Tooth, Rekk'tilac, Giggler, Legion Hulk, Lyn the Ignored);
lijst in `docs/forever/RARES_2026-11-18.md` (29 nov). NIET in het spel.

## ▶▶ 29 nov avond (Bouwchat 29-11): 3 hunter-pet-onderwerpen in What is what (`/reload`; geen tag)

Rob via Sparring (letterlijk in IDEEEN.md). Rondes: stuk 1 A = Sparring (`pet-training-ronde-A-29-11.md`), stuk 2-3 A =
mh-research (`pets2-ronde-A-29-11.md`), B = Fable voor alle drie (`pets2-ronde-B-29-11.md`); vergeleken door een losse
helper → `C:\Users\RobHu\Tools\verhuizing\pets2-beide-eens-29-11.md`. Adviezen (Sparring: "ga door"): geen "snelle pet =
meer schade", kat + beer (Swipe), dieren rond 10 per kant + Mystmane + 3 "voor later", geen goudbedragen, GEEN
coördinaten (HandyNotes = ARR). Code: WIW_TOPICS PETTRICKS (→ cq), PETBEST (→ play), PETRARE (→ Find rare). Teksten
mh-writer, 8 talen, namen gemeten; Ta'shkal in es/esMX/pt niet gemeten → weggelaten. Probe 8 talen OK. NIET in het spel.
⚠️ Gevonden, NIET gerepareerd: `ForeverRaresAll.lua:98` Broken Tooth level 60, Wowhead Forever zegt vandaag 37 (GEMETEN)
en zijn MH-punt 52.8,28.4 staat niet meer in Wowheads spawns. Bestand = gegenereerd 18 nov (rares_build.py): advies aan
Sparring = hele lijst opnieuw naast Wowhead + HandyNotes leggen (wacht op ja). Ook: SURVEY_RESULTS F2-melding rechtgezet
(site-chat: één vinkje met komma, geen sleutel mist).

## ▶▶ 29 nov (Bouwchat 29-11): What is what +15 onderwerpen, [?] in Do this now (`/reload`; geen tag)

Rob via Sparring: *"ik wil alles :)"* (lijst van 15 woorden die MH noemt zonder uitleg) + klik/tooltip-advies (alleen Do
this now). Feiten: ronde A (mh-research) + B (Fable) → `C:\Users\RobHu\Tools\verhuizing\whatiswhat2-beide-eens-29-11.md`
(alleen "beide eens"; weggelaten-lijst onderaan). Zes keuzes, Sparring: "volg je adviezen" (Rob kan nog anders kiezen):
geen poison-BoP, wel "Honored 10%", Tribute zonder kistgetallen, FWEEK_PVP_FMT en FDG_DIRE_12_D3 ongewijzigd, geen
weapon-trainlevel, pull/trash als spelerswoord. Teksten mh-writer: FWIW_<ID>_T/_B/_K × 15 in enUS, nlNL,
ForeverClassQuests_{de,fr,es,esMX(31 overlay),pt,ru}; clientnamen gemeten (DB2 71139 + Wowhead per locale); NIET gemeten
→ weggelaten: Barrow Deeps/Hyjal Summit in de/fr/es/pt/ru, "Bane". Code `ForeverOverview.lua`: 15 WIW_TOPICS met Show me,
WiwReady (onderwerp zonder tekst = verborgen), ns.ForeverWiwLink/LinkEnter/LinkClick (|Hmhwiw:ID|h[?]|h);
`ForeverDoNow.lua`: WIW_FOR_KIND + "[?]" achter die regels. Afwijking: [?] achter de regel i.p.v. het woord kleuren
(gemeld aan Sparring). Naamfix FOV_TIP_SUB_REP (Honor Points / Darkmoon Prize Ticket, 8 talen). nlNL "poppetje" →
"figuurtje" (lint [30]). Probe 8 talen OK; NIET in het spel; TESTLIJST 29 nov. Opvallend (writer): esES Diplomat =
"Estudio dedicado" (DB2), ptBR Slip'kik = "Guarda Kishutt". Niet gedaan: regel in IDEEEN.md.

## ▶▶ 29 nov (Bouwchat 29-11): What to press als icoontjes, optie B (`/reload`; geen tag)

Rob via Sparring: *"het is te druk, eentonig"* (Hunter 10 screenshot) → plan A/B/C → *"Volg even je advies. Dus begin daar
maar mee."* (B nu, alleen de toets op het icoon, naam in de tooltip; C = oplichten als het geldt, LATER, eerst meten).
`ForeverHowToPlay.lua`: LiveNow geeft `show` (spell-id) mee; EarlyBlock vult `opt.data` (keep, seq, situ {ks,text}, auto,
learn, next) naast de ongewijzigde tekst; OrderPanelLines(token, early, data); nieuw LayoutIcons/PoolFS/PoolIcon/SetIcon
(S.SpellButton + key "s-R" in de spelfont met outline), PanelDrawn/RefontPool/PanelHeight voor de eerste-start-fontfout.
Tekst blijft de terugval als er geen toetsen leesbaar zijn. `/mh order why` zegt "icons: N keep, N order, N situations"
of "text". Op slot: icoontjes zonder muis (geen tooltip). Nieuwe keys FORDER_H_KEEP / FORDER_H_SITU in 7 packs (esMX
via es); "Order now" = FHOWTO_EARLY_ORDER; korte situatie = de zin tot en met "?". Offline panel_test 1440 OK
(scratchpad sessie 98cb22e6), keep_test + live_test ALL PASSED. NIET in het spel; TESTLIJST 29 nov.
Onderzoek 15 onderwerpen: ronde A (`…\verhuizing\whatiswhat2-ronde-A-29-11.md`) en B (`…-ronde-B-29-11.md`) klaar,
nog niet vergeleken.

## ▶▶ 29 nov (Bouwchat 29-11): knop "Back" na een sprong in het overzicht (`/reload`; geen tag)

Rob via Sparring: *"ik koos iets in what is what en mis een back knop :)"*. AFGELEID uit de code: de enige knop op What is
what die springt is "Show me" (onderwerpen zelf zijn niet klikbaar). `ForeverOverview.lua`: module-local `backTo`
({page, wiw}); gezet door Show me (WiwShow), een zoektreffer naar What is what, en de Now-knop; gewist door tab/subtab/
tandwiel-klik, sluiten en Back zelf. Knop `f.backBtn` in de linkerkolom boven het zegel; ForeverOverviewFill toont hem
als backTo naar een andere pagina wijst. Back naar een onderwerp = `ns.ForeverFocusWiwTopic` (scrolt + licht op; leegt het
zoekvak). Nieuwe keys FOV_BACK / FOV_TIP_BACK_FMT in enUS, nlNL, ForeverClassQuests_{de,fr,es,pt,ru} (esMX via es);
probe 8/8 OK. NIET in het spel; TESTLIJST 29 nov.
Rob koos daarna uit de woordenlijst *"ik wil alles :)"*: 15 nieuwe What is what-onderwerpen + hover/klik alleen in
"Do this now" (lijst staat in het bericht aan Sparring; nog niet begonnen). Volgorde: plan What to press, dan dit.

## ▶▶ 29 nov (Bouwchat 29-11): knop "What is what" op de tab Now (`/reload`; geen tag)

Rob via Sparring: *"op de hoofd pagina en niet verstopt in settings"* → *"vraag 2, optie B"* (B = knop op Now, geen 8e tab).
`ForeverOverview.lua`: `f.path.wiw` in de kop van de kaart "Your path", links van de chips; opent
`ns.ShowForeverOverviewPage("wiw")`. Bestaande teksten FOV_SUB_WIW / FOV_TIP_SUB_WIW (al in 8 talen; esMX via es), dus
geen nieuwe keys. Geen nieuw venster (lint [25] n.v.t.). Pagina blijft ook onder het tandwiel. NIET in het spel; TESTLIJST 29 nov.
Daarna (Sparring): opdracht 2 = lijst spelwoorden zonder uitleg (alleen lijst), opdracht 3 = plan How you play (alleen plan).

## ▶▶ 29 nov ochtend (Bouwchat 29-11): ochtendronde + Forever-deel in SURVEY_RESULTS (alleen docs)

Ochtendronde: niets dringends (wachters 0 MOET GEFIKST; CF/GitHub 0 open; HandyNotes Midnight/Zygor ongewijzigd; site
staat op 5.12.0 = site-chat). Rob via Sparring, letterlijk *"ja forever deel in survey_results"* → `docs/SURVEY_RESULTS.md`
heeft onderaan een eigen deel "Forever" (F1 FI Druid cijfer 3, F2 CA zonder cijfer; site-chat-test niet geteld).
Open daaruit: F1 wil zelf kiezen welke balk-spells een hogere rank krijgen (Rob kiest of het een idee wordt); F2's mail
noemt "handige macro's" maar het DATA-blok heeft geen sleutel ervoor (site-kant, niet onderzocht).

## ▶▶ 28 nov avond (Bouwchat 28-11 (2)): situatieknoppen uit de Order now-rij (`/reload`; geen tag)

Rob via Sparring, letterlijk *"ja"* op: Mend Pet (BM 12) en Concussive Shot (MM 30) als losse regel zoals "Low on health",
en de andere rol-volgordes nalopen. Alle rol-volgordes gelezen (GEMETEN). ORDER_EXTRA situ erbij: Hunter Mend Pet
(PETHEAL) + Concussive Shot (SLOW), Warrior Taunt (TAUNT) + Victory Rush (AFTERKILL), Druid Growl (TAUNT) + Innervate
(MANA) + Hurricane (AOE), Mage Ice Block (TROUBLE), Priest Fade (AGGRO), Rogue Evasion (TROUBLE), Shaman Mana Tide Totem
(MANA), Warlock Health Funnel (DEMONHEAL), Paladin Hammer of Justice (INTERRUPT) + Exorcism (UNDEAD). NIET verplaatst:
knoppen die een stap zijn als ze oplichten (Mongoose Bite, Counterattack, Riposte, Revenge, Overpower) en Cleave/Swipe/
Multi-Shot (in de tekst door een gewone stap gemengd). 9 nieuwe FHOWTO_EARLY_*_FMT in 7 packs (esMX via es).
keep_test (scratch, uitgebreid) + live_test ALL PASSED. ⚠️ Taunt (Prot) kwam in de test nergens (ook vóór deze ronde niet
in de rij): het blok koppelt die toets anders — niet uitgezocht, testpunt voor Rob. Een situatieregel staat er zodra een
bloktoets die spell nu cast, ook als de rol-tekst hem niet noemt (zelfde gedrag als Thunder Clap al had).

## ▶▶ 28 nov avond (Bouwchat 28-11 (2)): "Keep on"-regel boven Order now (`/reload`; geen tag)

Rob via Sparring (Hunter 10, screenshot), letterlijk: *"Aspect of the hawk is niet wat je elke keer moet gebruiken eerst.
Maar dat is gewoon een buff die je aan moet hebben staan. ... Kijk ook of dat bij anderen het geval is."*
- `ForeverHowToPlay.lua` KEEP_ON (Engelse namen) + EarlyBlock: zo'n spell gaat uit de Order now-rij naar één regel
  FHOWTO_EARLY_KEEP_FMT erboven ("Keep on (switch on once, not every fight): …"); geldt voor het levende blok én het
  schermpje (beide EarlyBlock). Nagelopen in alle Simple order-teksten (GEMETEN): verplaatst = Hunter Aspect of the Hawk +
  Trueshot Aura, Warrior Battle/Defensive Stance + Battle Shout, Shaman Lightning/Water Shield (+ een vangnet-lijst
  buffs die nu in geen tekst staan). BLIJFT in de rij (gevechtsstap): Paladin Seal, Stealth/Prowl, Slice and Dice,
  Searing Totem, Power Word: Shield. Geen aura-meting: de regel staat er altijd (niet gokken).
- De teksten zelf ("Before you start: Aspect of the Hawk on") onveranderd. FHOWTO_EARLY_KEEP_FMT in 7 packs (esMX via es).
- keep_test (scratch) ALL PASSED; live_test ALL PASSED. NIET in het spel.
- Gezien, niet aangeraakt: in de rol-volgorde Hunter BM 12 staat Mend Pet in de rij, MM 30 ook Concussive Shot.

## ▶▶ 28 nov avond (Bouwchat 28-11 (2)): reputatie-uitleg kratten voorzichtiger (`/reload`; geen tag)

Rob via Sparring, letterlijk *"ja"* op: "Zeg ja op 2 als de bouwchat die zin voorzichtiger mag maken. Punt 1 hoef je pas
te doen als het zo uitkomt in het spel." → FREP_HOW_MERCHANT in 8 talen: "filled crates after Friendly" vervangen door
"from Friendly an empty crate with a Forged Delivery Receipt" (beide rondes: Receipt vanaf Friendly → +reputatie).
Itemnaam 262902 GEMETEN (DB2 Forever 71139): de Gefälschter Lieferbeleg, fr Faux reçu de livraison, es Albarán
falsificado, esMX Recibo de entrega falsificado, pt Recibo de Entrega Forjado, ru Поддельная накладная на доставку.
Kampregel (`ForeverHowToPlay.lua:40`): NIET veranderd; testpunt voor Rob (kampvuur met twee spelers) in TESTLIJST.

## ▶▶ 28 nov avond (Bouwchat 28-11 (2)): Forever-pagina "What is what" GEBOUWD (`/reload`; geen tag)

Rob via Sparring, letterlijk: *"... een soort info-pagina maken voor het forever-gedeelte ..."* → *"allebei"* → *"beide
ja, en dus ook de pet advies :)"*.
- Feiten: twee onafhankelijke rondes (mh-research Opus = `C:\Users\RobHu\Tools\verhuizing\whatiswhat-ronde-A-28-11.md`,
  Fable = `…-ronde-B-28-11.md`), door mij vergeleken → `…\whatiswhat-beide-eens-28-11.md` (alleen "beide eens";
  verschil/één bron = weggelaten, lijst onderaan dat bestand). Onderwerp 16 uit `pets-forever-28-11.md` ("Beide eens").
- Code: `Modules/ForeverOverview.lua` — GROUPS.gear krijgt "wiw" (FOV_SUB_WIW); WIW_TOPICS (16, elk een "Show me": pagina,
  Find-winkel, /mh-subcommando of functie), BuildWiwPage/WiwRow/FillWiwPage (zoekvak, "Nothing found"), FocusWiwTopic
  (zoekbalk-treffer: scrollt + licht op), rijen in SearchRows. Teksten (mh-writer): FWIW_<id>_T/_B/_K + FOV_TIP_SUB_WIW in
  enUS/nlNL/ForeverClassQuests_{de,fr,es,pt,ru} (53 keys), esMX 24 overlay-keys; clientnamen GEMETEN in DB2 per locale
  (zie zijn verslag; NIET gemeten: "The Great Outdoors", "trade hub" (de/fr/es/pt/ru gewone woorden), Seikwa/Bulrug →
  weggelaten). Pet-advies: Hunter "What comes later" regel "- 10, which pet …" in ForeverHowToPlay.lua + 7 ForeverHowToPlay_*.
- Controles: luac -p OK; lint 0 HARD; wiw_probe_forever (kopie locale_probe met IS_FOREVER): alle talen vertaald (nl
  12 titels bewust Engels, fr "Camping"); live_test ALL PASSED. NIET in het spel getest.
- ⚠️ Gevonden, NIET gerepareerd (eerst meten / Robs keuze): `ForeverHowToPlay.lua:40` kampregel "elke soort feature één
  keer per kamp" vs Blizzard "elke speler één feature"; `FREP_HOW_MERCHANT` "filled crates after Friendly" (gewone kratten
  geven volgens CC géén reputatie, Method wel). esES DB2 noemt Diplomat (1225485) "Estudio dedicado" (Blizzard-fout?).
- ⚠️ Twee helpers tegelijk delen `probe_job.txt` (één sessie-id): jobs kruisten. Volgende keer helpers na elkaar, of
  laat elke helper de `job:`-regel controleren.
- Site: SITE_SEIN-regel (alleen op main, nog niet op de site).

## ▶▶▶ STAND 28 nov avond (Bouwchat 28-11, context bijna vol → OPVOLGER)

Laatste commit: zie git log (alles gepusht, geen open werk op main). Uit: 5.12.0 en hotfix 5.12.1 staan op CurseForge.
VOLGENDE OPDRACHT — voor de opvolger "Bouwchat 28-11 (2)". Rob, via Sparring, letterlijk: *"... een soort info-pagina
maken voor het forever-gedeelte ..."* → *"allebei"*, en op de opzet + opvolger + pet-advies: *"beide ja, en dus ook de pet
advies :)"*. GOEDGEKEURD, begin met het uitzoeken:
- Pagina "What is what" in het Forever-overzicht: groep tandwiel naast Tools/Commands; per onderwerp 2-3 zinnen (wat, hoe
  kom je eraan, wat levert het op) + knop "Show me" naar de plek in MH + vindbaar in de zoekbalk.
- 16 onderwerpen: Craftsman's Writs + Sealed Writs; Waylaid Crates + Shipping Label; Merchant's Favor; handelsgroepen
  (Azeroth Commerce Authority / Durotar Supply and Logistics) + handelskamp; Coin Pouch; Legacy Points; Camping + camp
  features; Dual Spec; spell ranks; class reagents + munitie; Talented + perks; Rested XP; Resurrection Sickness + Spirit
  Healer; class quests; Comprehend Scroll (mage); 16 = Hunter-pets (happiness, loyalty, voeren, stal 1 buiten + 2 in de
  stal, Seikwa/Bulrug, wisselen, Claw-families, beste levelpet = kat; The Rake / Flatland Prowler in Mulgore), "Show me"
  naar de class-quest-pagina.
- Onderwerp 16 is AL UITGEZOCHT (2 onafhankelijke mh-research-rondes, door Sparring vergeleken):
  `C:\Users\RobHu\Tools\verhuizing\pets-forever-28-11.md`. Alleen de "Beide eens"-punten opnemen; "één bron" niet of als
  onzeker. Ook (Rob: "en dus ook de pet advies"): kort pet-advies in How you play (Hunter, What comes later / lvl 10): welk
  dier (kat met Claw) en dat je je huidige pet eerst in de stal zet — alleen "Beide eens", in 8 talen.
- Werkwijze (huisregel) voor onderwerp 1-15: twee ONAFHANKELIJKE onderzoeksrondes (mh-research + Fable, de vaste afspraak
  "Fable voor feitenteksten"), vergelijken, verschil = weglaten of eerst meten; dan mh-writer (eenvoudig + 7 talen,
  spelnamen = clientnaam, gemeten in DB2). Site: SITE_SEIN-regel, de site-chat bouwt. Geen tag, geen release.
Nog open bij Rob (TESTLIJST): Craftsman's Writs (8 punten, HERSTART), schermpje warrior 2-3/schakelaar/level 10+/why/
slotje, Quiet helpers-namen, Druid 18 lvl-check, de 7 Fable-fixpunten.
Bekende niet-gebouwde punten: Fable B6 (Stormstrike 25 vs 40: uitzoeken), B7 (Enchanting-route), B8 (toets van een nog
niet gekende spell), B10 (ontwerp boven 10, Robs keuze); kratten-idee 2 en dungeon-idee 3 (IDEEEN, "ja, later").

## ▶▶ 28 nov avond (Bouwchat 28-11): Craftsman's Writs GEBOUWD (HERSTART: nieuwe bestanden; geen tag)

Rob via Sparring, letterlijk: *"Ja, op A en B."* (A = beloningregel met "(Wowhead)", B = klant + plek uit ATT, ontbrekend
= "customer not known yet"); eerder *"ik heb werkelijk geen idee wat die writs zijn"* → elke tooltip en het venster
zeggen in één zin wat een writ is. NIETS van Gulli_by (GPLv3).
- `tools/forever_writs.py` (nieuw) leest ATT `.contrib/.db/forever/expansion features/craftsman's writs.lua` @ 61f8b93
  (cache), haalt klantnamen per taal uit Wowhead Forever-tooltips ([haakjes]-namen = niet vertaald → weg; esMX valt terug
  op esES), vergelijkt elke plek met Wowhead's spawns (0 verschillen > 1,0) → `Modules/ForeverWritData.lua` (150 writs,
  89 klanten incl. de Battered Trunk-kist, 21 zonder klant; MIT-tekst en "ATT nam het van Wowhead" bovenaan).
- `Modules/ForeverWrits.lua` (nieuw, beide toc's na ForeverCrates): tooltip op writ + Sealed Writ, venster bij een nieuwe
  writ in je tassen (Show the way), ns.ForeverWritLines voor Doe dit nu (key "writs" → /mh vendor writs), ns.ForeverWritSpots
  voor Find → In town → Writ customers (ForeverVendors.lua CATS + List), zoekwoorden, Quiet helpers FWRIT_SW, `/mh writs
  [test|on|off]` (unlisted). Beloning 75/125/200 + Coin Pouch (Wowhead), done today via IsQuestFlaggedCompleted (AFGELEID
  dat dat de daily leest), andere factie = regel, geen pijl.
- Spelnamen GEMETEN in DB2 ItemSparse 71139 per taal (Handwerksverfügung, Commission d'artisan, Libranza del artesano,
  Escritura do Artífice, Задание мастера; esMX "lacrada" + "Bolsa de monedas" in ForeverClassQuests_esMX.lua).
- THIRD_PARTY.txt A7 aangevuld. writ_test 5/5 talen. Niet in het spel getest.

## ▶▶ 28 nov avond (Bouwchat 28-11): HOTFIX 5.12.1 (Rob via Sparring, letterlijk: "En ik volg ook hier uiteraard weer je advies.")

Op het advies "5.12.1 met alleen de reparatie van het lege schermpje. Ook de kleine Spaanse fix voor Blade Flurry gaat
mee … ja, nu doen". Inhoud: alles sinds v5.12.0 (b3ae7d3 + 331fe1b leeg schermpje, e0d6396 esMX, d8769c5 CF-beschrijving,
docs), GEEN Writ-code. Beide toc's 5.12.1; CHANGELOG_5121_1/_2; RELEASE_NOTES = docs/CURSEFORGE_5.12.1.md (cmp: gelijk);
CHANGELOG.md; SITE_SEIN (getagd). Robs test van 331fe1b was een VOLLEDIGE herstart (*"Ik had wel helemaal afgesloten en
toen opnieuw opgestart."*). Tag v5.12.1 op cb2886b; run 46170108465 groen; log: beide zips "Success!" naar CurseForge,
Wago en GitHub (GEMETEN). ✅ STAAT OP CURSEFORGE (CF-API, GEMETEN): 9873560 (12.x) en 9873575 (Forever), release;
SITE_SEIN bijgewerkt.
WRITS meetronde a-e (mh-research 28 nov, alleen lezen): ATT `.contrib/.db/forever/expansion features/craftsman's writs.lua`
(commit 61f8b93), 150 = 45/60/45, 5 beroepen; DB2 ItemSparse 264011-264160; quest = item-169800 (264011→94004), elke writ
isDaily; beloning 75/125/200 rep (Azeroth Commerce Authority / Durotar Supply and Logistics) + Coin Pouch 284584 = alleen
Wowhead + guides (ATT mist het); GEEN Merchant's Favor. Klant/plek: ATT = overgenomen van Wowhead (één bron); 22 zonder
klant in ATT. Keuze A (beloningregel) en B (ATT/Wowhead als één bron) ligt bij Rob via Sparring. NOG NIET GEBOUWD.

## ▶▶ 28 nov avond (Bouwchat 28-11): BUG in 5.12.0 — leeg volgorde-schermpje na een verse login → GEREPAREERD (geen tag)

Rob via Sparring, letterlijk: *"Toen ik net inlogde op mijn karakter, kreeg ik dit scherm. Ik moet eerst reload doen voor
ik het weer zie."* Screenshot (GEMETEN door Sparring): titel + slotje + kruisje, de tekst leeg; na /reload goed.
OORZAAK (AFGELEID uit de code + de bekende eerste-start-fontfout, ForeverStyle.lua fontOf/RefreshFonts 17 nov): bij de
eerste start na een volledige herstart tekent een string in MH's eigen font soms niets tot font en tekst opnieuw gezet
worden. Vóór 974fcd3 zette de 5 s-tik de tekst steeds opnieuw (= vanzelf hersteld); 974fcd3 (Fable A2: "alleen bij
verandering") nam dat weg. FIX ForeverHowToPlay.lua OrderPanelUpdate: na Show meten (GetStringWidth van body en titel);
0 → font + tekst opnieuw, cache leeg, elke 1 s opnieuw (max 15); na 5 pogingen het spelfont (GameFontHighlightSmall/
GameFontNormal) met "->" i.p.v. "→" (dat font heeft geen pijl). `/mh order why` zegt in die toestand "the text draws
nothing yet … try N" (zei eerst ten onrechte "shown"). Test scratch login_test (nep-frames: font tekent pas na een 2e
SetFont / nooit; geen spells bij login, later SPELLS_CHANGED): 2/2; tegenproef login_old: het v5.12.0-bestand FAALT op
"the body DRAWS". live_test ALL PASSED. Niet in het spel getest (kan alleen met een volledige herstart). GEEN tag:
hotfix-release alleen op Robs go (Sparring vraagt het).
❌ TWEEDE RONDE: b3ae7d3 werkte NIET in het spel. Rob, letterlijk: *"WEER BLANCO SCHERM, NA OPNIEUW OPSTARTEN"*; `/mh order
why` (screenshot, GEMETEN door Sparring): "order panel: on (setting: always on); shown (your choice, locked)" = de
breedtemeting zag een breedte terwijl er niets tekende. GEMETEN: `_forever_/Interface/AddOns/MidnightHelper` is een symlink
naar de repo, dus Forever laadde wel b3ae7d3. Rob daarna, letterlijk: *"dat blanke schermpje werd in 1 keer wel gevuld"*
(na seconden tot minuten, zonder /reload; AFGELEID: een latere tekstwijziging zette de tekst opnieuw). FIX 2: na het
eerste tonen in een sessie BLIND font + tekst opnieuw op 0,5/1/2/4/8/15/30/60/120 s (REFONT_AT; zoals S.RefreshFonts het
overzicht herstelt; AFGELEID dat het hier ook helpt); why toont "font and text set again N of 9 times since login" en
"body N characters". login_test 3/3 (ook "lies": een breedte maar niets getekend). ✅ Rob in-game (331fe1b): *"ik ben
net weer even helemaal uitgelogd en opnieuw ingelogd ... ik kreeg nu in één keer het goede schermpje ingevuld"* (volledige
herstart of alleen uitloggen: niet precies gezegd). Hotfix 5.12.1: wacht op Robs go (Sparring vraagt het); GEEN tag.
Writs (idee 1): Rob *"Ja, ik volg je advies"* → meetronde a-e loopt (mh-research), nog niet bouwen.

## ▶▶ 28 nov avond (Bouwchat 28-11): RELEASE 5.12.0 (Rob via Sparring, letterlijk: "Go")

Op de vraag van Sparring *"Zodra jij go zegt, maakt de bouwchat het versienummer, de release-tekst (alleen dingen voor
spelers) en de tag."* antwoordde Rob letterlijk *"Go"*. Gewone release, geen beta. 5.12.0 (minor: nieuwe functies) in
beide toc's; Changelog.lua + CHANGELOG_5120_1 t/m _7 (enUS); `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.12.0.md` (byte-gelijk,
GEMETEN, 5691 bytes, zonder beta-zin zoals 5.10/5.11); CHANGELOG.md; SITE_SEIN (getagd). Nieuwe bestanden sinds 5.11.0 →
"restart once" in de notitie. ✅ STAAT OP CURSEFORGE (GEMETEN, CF-API): 9870104 MidnightHelper-v5.12.0.zip (12.x) en
9870179 MidnightHelper-v5.12.0-forever.zip (1.60.1), release; run 46152707584 groen; log: CurseForge/Wago/GitHub "Success!"
voor beide zips. Site-chat: site live op 5.12.0 (built_from 4c7eb22).
CURSEFORGE_DESCRIPTION.md BIJGEWERKT na de release (Rob via Sparring, letterlijk: *"Ik volg je advies en [als] alles klaar
is"*): Forever "A start that grows with you" + "What to press, on your screen" (Your class), toetswissel + Druid/Rogue
in de key block-regel, *Route to 300* + "Reagents, ammo and bags" (Gear, bags and professions), "One window at a time"
(In both games). Plakken op CF = Robs werk (Edit Project → Description, Markdown).
NA de release (komt mee in de volgende): esMX.lua FMAC_S_ROGUE_BLADEFLURRY "Aluvión de acero" (GEMETEN SpellName 13877:
esES "Ráfaga con espada" = pack klopt, esMX "Aluvión de acero"; How you play esMX had het al, de Stealth-schakelaar noemt
de spell niet). fr "Mutiler" = Maul (6807), staat alleen bij de druid-beer: klopt; Mutilate = "Estropier" (399956).

## ▶▶ 28 nov avond (Bouwchat 28-11): Fable-controle 7a311de..45a5847 verwerkt (`/reload`) — handoff eerst gesplitst

Sparring 28-11 met Robs vooraf-ja, letterlijk: *"Je weet dat ik toch je advies volg, dus op het moment dat die binnenkomt,
dan krijg je vast je ja voor de bouwchat."* Handoff gesplitst bij "25 nov Warlock-stats" (513 regels, 29 secties naar het
archief). GEBOUWD (alles ForeverHowToPlay.lua, behalve B9):
- A1: ns.ForeverHowToPlayRefreshLive — na SPELLS_CHANGED/level/geld alleen de play-pagina met refresh=true (scroll blijft),
  het oude venster en het schermpje. De richting-wissel houdt de volle verversing.
- A2 (deels): het schermpje rekent het blok 1× per update (was 3×), zet tekst alleen bij verandering, en de 5 s-tik slaat
  gevechten over. ClassTable()-cache in ForeverBlock.lua NIET aangeraakt (twijfel, raakt het hele blok).
- A3: vastgezet = ook EnableMouseWheel(false).
- B1: KeyMap/LiveKeys ook voor het oude blok (doel = KeysFor(cls, false)); alleen als een toets echt verschoof.
- B2: decimale komma uitgesloten; nl tot/van, de bis/von, fr jusqu'à, ru до = LVL_AMBIG "all" (elke waarde alleen als het
  Engels hem markeert); eenheden fr Énergie, ru Энерг/м. lvl2_test: per taal NIET-lijst + positieve controle (nl "tot lvl
  40", ru "до ур. 40", en "Shift-F1, lvl 25.").
- B3: ORDER_ALIAS PALADIN Seal = "^Seal of " — de seal die het blok nu cast, op zijn plek in de zin.
- B4: Auto Shot gaat alleen uit de rij als Serpent Sting of Arcane Shot bekend is.
- B5: ", N." (10-60) aan het eind van een zin = level ("- Talents: … on Shift-F1, 25.").
- B9: ForeverClassQuests_esMX.lua FBLOCK_SWAP_SW_DESC met "Disparo automático" (GEMETEN SpellName 75, esMX vs esES 71139).
NIET GEBOUWD: B6 Stormstrike 25 vs DB2 40 (twijfel; talent-niveau ≠ spell-level, ForeverTalentNext.lua:45 noemt het open:
uitzoeken met mh-research). B7 Enchanting-route (twijfel; route-logica). B8 toets van een nog-niet-gekende spell (Next/Learn
now, trainer): vergt simulatie van het blok na het leren — gemeld. B10 ontwerp boven lvl 10: Robs keuze.
Offline: live_test ALL PASSED (+ B1/B3/B4), lvl2_test alle B2/B5-controles OK, early_test 8/8, lvl_test 16/16.

## ▶▶ 28 nov (Bouwchat 28-11): "lvl" bij élk level, het slotje, het lettertype van het schermpje (`/reload`)

(1) Rob via Sparring (Druid 18 Bear, screenshot), letterlijk: *"ik zie dat er, ook als je wat hoger komt, dat hier geen
LVL staat bij de dingen die we eerder afgesproken hebben"* → *"Yep."* ForeverHowToPlay.lua MarkLevelWords (in
LevelMarks, dus overal waar Zo speel je tekst toont): het korte woord vóór elk level dat de zin met woorden noemt,
per taal: LVL_BEFORE (en at/from/until/before/after/about/around; nl vanaf/vroegst/voor/vóór/na/tot/van/ongeveer/rond;
de mit/ab/frühestens/vor/nach/bis/von/etwa/ungefähr; fr au/dès/avant/après/du/jusqu'à/environ/vers; es el/del; pt
do/mínimo; ru с/С/до/До/примерно/около), LVL_AFTER (en "N at the earliest"), LVL_CHAIN ("at 44 and 52", "from 10 to 20",
"25 or 30"), koppen "- 10:" en ". 44:" → "- lvl 10:" (gekozen: zo leest de kop als "vanaf level 10"). Alleen 1-60, hele
getallen (niet F1, 1.5, 4-5, 2/2), geen eenheid erna (LVL_UNIT: seconden, minuten, uren, %, yards, punten, Energy …),
niet als het levelwoord er al staat. nl "op", pt "no", ru "на" zijn óók het woord voor een toets ("Overpower op 2"):
LVL_AMBIG — 10+ is altijd een level, 1-9 alleen zo vaak als het Engels van datzelfde deel die waarde markeert
(LevelEnglish: vertaalde tekst → Engelse tekst, via liveSrc in LiveKeys; RoleChunks staat daarom nu boven LevelMarks).
Test scratch lvl2_test: per deel en taal vergeleken met het Engels (en 1004 markeringen; nl 1016, de 1001, fr 1004, es
1011, pt 998, ru 1052; de rest-verschillen zijn tekstverschillen: de vertaling zegt zelf "level 2", ru "Уровень" =
rang en "14-го уровня"), 0 dubbele levelwoorden, 0 kop zonder lvl, foute "op lvl 2 (Battle Stance)" weg. ✅ Rob zag
"lvl" overal in het spel (28 nov).
(2) Rob: de "→" in het schermpje waren vierkantjes → het schermpje gebruikt nu ForeverStyle-lettertypes (AlegreyaSans:
→ · — en Cyrillisch GEMETEN in de TTF, scratch glyphs.py). ✅ Rob in-game.
(3) Rob: *"Ja, goed idee, dat slotje erbij."* Slotje naast het kruisje (eigen knop, blijft klikbaar als het paneel
vastzit), tooltip, zelfde instelling als FORDER_LOCK_SW en /mh order lock. Textures GEMETEN in Forever
ManifestInterfaceData 1.60.1.71139: LockButton-Locked-Up / -Unlocked-Up. 2 sleutels in 7 talen. Niet in het spel getest.

## ▶▶ 28 nov (Bouwchat 28-11): het volgorde-schermpje (`/reload`)

Rob via Sparring 28-11, letterlijk: *"Kan er een klein schermpje komen wat links in de hoek komt of zo, wat we zelf
kunnen slepen, wat het te adviseren volgorde is? En dan vooral voor de lagere levels natuurlijk."* → *"Ja, tegen het
schermpje en eerst het schermpje."* Eerst gecheckt: geen bestaand volgorde-venster (31 Forever-vensters, GEMETEN).
ForeverHowToPlay.lua onderaan: MidnightHelperForeverOrderPanel (tekst, geen secure knoppen; MakeMidnightWindowScalable =
Shift+scroll + plek onthouden in dialogPos), standaard LEFT 30,80. Inhoud = EarlyBlock(token, { compact }) (geen intro,
geen Now-regel); boven het blokniveau met de schakelaar aan EarlyBlock(token, { compact, secs }) met de Simple order van
de rol van je richting (RoleOrderSecs: bij twee rollen in één richting de hoogste die je al bereikt, AFGELEID Bear/Cat),
anders de class-order. db.foreverOrderPanel nil = automatisch (aan zolang het blok er is), true/false = keuze speler;
db.foreverOrderPanelLocked = niet slepen, klikken erdoorheen. Ververst mee met elk blok-verversen, 3 s na inloggen en elke
5 s zolang zichtbaar. `/mh order` (lijst), `order why/lock/unlock/auto` (unlisted). Schakelaars FORDER_SW / FORDER_LOCK_SW
op Keys & macros. 11 sleutels in 7 talen (it = Engels).
BIJVANGST (gerepareerd): Quiet helpers pakte KEY_SWITCHES[1]/[2]/[3] op nummer; door de invoegingen van 27-28 nov toonde
"bar layout" de Rogue-Stealth-schakelaar en "old-rank edge" die van de Druid-vormen. Nu KeySwitch(titel).
Offline: live_test (paneel hunter 6 / warrior 2 / hunter 12 aan, keuze wint beide kanten op, 1080 panelen), early_test 8/8.
Niet in het spel getest.

## ▶▶ 28 nov (Bouwchat 28-11): levend blok — "Learn now at your trainer" + geld (`/reload`)

Rob via Sparring 28-11 (screenshot: nieuwe Troll Warrior 1, Protection, 0 koper; Battle Shout stond nergens, GEMETEN),
letterlijk: *"Ja, dat is een goed idee. Maar dan moet je wel vertellen dat ze eerst, volgens mij is het overal 10 koper,
even 10 koper moeten verzamelen door wat te killen."* ForeverHowToPlay.lua LearnNow(): boven "Next" de NIEUWE
trainerspells (geen hogere rangen: die staan al in het trainervenster en Do this now) van jouw level of lager die je niet
kent, met de bloktoets (KeyOfMap, gedeeld met LiveNext; NewSpell = dezelfde regel als Next). Prijs = som van `c` uit
ForeverTrainerData (koper), tegen GetMoney(); te weinig → FHOWTO_EARLY_MONEY_FMT met het tekort (S.Money, geen vaste "10").
PLAYER_MONEY ververst alleen als die regel een prijs heeft en je (bijna) te kort komt. 2 sleutels in 7 talen (it = Engels).
Offline: live_test (warrior 1 met 0/4/10 koper, oude indeling Shift-X, 12x4 Ctrl-Q, geleerd = weg; rangen nooit in de
regel, met positieve controle), 720 blokken, early_test 8/8. 76dbe6a ✅ door Rob in het spel getest op zijn Troll
Warrior, alle 3 punten (via Sparring; afgevinkt).

## ▶▶ 28 nov (Bouwchat 28-11): levend blok — "Low on health?" en de wand los (`/reload`)

673892d ✅ door Rob in het spel getest op hunter en priest (screenshots, via Sparring; afgevinkt). Rob via Sparring,
letterlijk: *"en ja voor low on health"* en op de wand-regel *"ja"*. ORDER_EXTRA.heal (Priest Renew + Lesser Heal, Paladin
Holy Light, Druid Rejuvenation + Healing Touch, Shaman Healing Wave, Warlock Drain Life) uit de rij → FHOWTO_EARLY_HEAL_FMT
met de echte toetsen ("A or B", FHOWTO_EARLY_OR). ORDER_EXTRA.wand = Shoot (Priest, Mage, Warlock) → FHOWTO_EARLY_WAND_FMT,
alleen als een bloktoets nu Shoot cast (Warlock: Shoot staat niet op het blok → nooit, niet gegokt). Life Tap ("low on
mana") blijft in de rij (niet gevraagd). 3 sleutels in 7 talen. live_test: Robs priest exact zoals zijn screenshot +
regels; Warlock zonder wand-regel.
AANVULLING zelfde ronde: Rob (Troll Warlock 8, screenshot via Sparring), letterlijk: *"life tap staat ook in de volgorde,
en eigenlijk moet je die gebruiken als je low op mana bent toch? en niet in een standaard rotatie??"* → ORDER_EXTRA.situ:
Warlock Life Tap → FHOWTO_EARLY_LIFETAP_FMT; nagelopen in alle class-Simple orders: Warrior Thunder Clap ("Several
enemies?") → FHOWTO_EARLY_AOE_FMT, Shaman Earth Shock ("for when the enemy casts") → FHOWTO_EARLY_INTERRUPT_FMT. Niet
gedaan: Bloodrage/Evocation/Innervate staan in geen Simple order; Rogue Backstab ("with a dagger, behind") blijft (een
gewone stap onder voorwaarde, niet duidelijk genoeg). 3 sleutels in 7 talen. live_test: Robs warlock 8 = zijn
screenshot zonder Life Tap in de rij + de losse regel.

## ▶▶ 28 nov (Bouwchat 28-11): levend blok voor iedereen onder 10 + Auto Shot / Raptor Strike los (`/reload`)

Rob via Sparring 28-11 (screenshot hunter 6, het blok werkt — GEMETEN door Sparring), letterlijk *"Ja, dat mag."* (1)
Order now: ORDER_EXTRA (ForeverHowToPlay.lua) haalt een spell die geen echte stap is uit de rij: HUNTER auto = Auto Shot
(start vanzelf met Serpent Sting/Arcane Shot, Rob mat het) → regel FHOWTO_EARLY_AUTO_FMT met de echte toetsen; close =
Raptor Strike, melee → FHOWTO_EARLY_MELEE_FMT; MAGE close = Frost Nova → FHOWTO_EARLY_NEAR_FMT ("then step away"). Andere
classes: niets dat duidelijk past (de "Low on health?"-heals van Priest/Paladin/Druid/Shaman/Warlock zijn ook
voorwaardelijk, maar niet gevraagd → niet gedaan, gemeld). (2) Rob, letterlijk: *"Oh, ik dacht dat we inmiddels bij iedereen tot
en met 10 hadden, maar blijkbaar nog niet."* → *"ja"*: EarlyBlock toont nu bij ELK character onder max(10, startlevel
rol); "Your role … starts at level X" alleen als de rol nog niet speelbaar is, anders FHOWTO_EARLY_BASICS. 4 nieuwe
sleutels in 7 talen. Offline: live_test (9 gevallen + 720 blokken), early_test 8/8 (verwachtingen bijgewerkt).

## ▶▶ 28 nov (Bouwchat 28-11): Skill up Enchanting — skill 1-5 heeft een recept (`/reload`)

Rob via Sparring 28-11, letterlijk: *"Ik volg je advies. Dus enchanting ja."* (advies: DB2 hier als enige bron).
ForeverRecipeSourceData.lua: [7418] k K at 20, [7421] k K at 5, met commentaar "ONE source on Rob's ja" (GEMETEN
SkillLineAbility 4289/4291, SkillLine 333, AcquireMethod 1, zoals 2660 = 1631 Blacksmithing, die er al stond).
`run forever_skillroute --emit` (controles OK): alleen de ENCHANTING-regel veranderde, nu "m7421>7,m7418>22,l14293,…",
geen gaten tot 300 in onze route (de "HOLE"-regels in de uitvoer gaan over Zygors route, niet de onze).
FSROUTE_HOLE_FMT is een algemene gat-zin; geen route gebruikt hem nu nog, hij blijft als vangnet (niet fout, niet
aangepast).

## ▶▶ 28 nov (Bouwchat 28-11): toetsenplan laatste stap — Mage Frost (`/reload`)

Robs go voor de rest van het plan: *"Alleen de hunten eerst en daarna gaan we door voor de rest."* GEBOUWD: cls.dirKeys
(ForeverBlock.lua): per richting (ForeverDirection band) eigen toetsen, alleen met "Swap keys" aan; KeysFor/ClassTable
passen hem toe (cache per sleuteltabel + laag). Mage band 3 (Frost), beide tabellen: 1 = { Frostbolt, Fireball } +
swapNote (moved Fireball → 2), 2 = Fireball, Ctrl-2 = Arcane Blast (geen dubbele Fireball). ForeverDirection.lua
ns.ForeverDirectionChanged roept nu ns.ForeverBlockDirectionChanged (macro's herschrijven + melding, buiten gevecht).
How you play KeyMap leest een oude toets in een tekst nu uit de BASIStabel (cls.keys) en zoekt de spell in de huidige
12x4-toetsen (KeysFor) → Frost: "Frostbolt (2)" toont "(1)"; hunter met schakelaar uit: "Hunter's Mark (1)" toont
"(Shift-Z)" (dat randje van stap (a) is daarmee weg in 12x4). Uitlegzin bij "**2** = Frostbolt" + FBLOCK_SWAP_SW_DESC in 8
talen (de/fr/es/esMX/pt/ru door mh-writer; nl tabnaam "Zo speel je"). Offline: swap3_test 5/5 (Frost 3/4, Arcane, geen
richting, schakelaar uit, melding, LiveKeys), swap/swap2/live/lvl/stance/fix3/fable9 opnieuw goed. Toetsenplan = AF.

## ▶▶ 28 nov (Bouwchat 28-11): het "Until level X"-blok leeft mee (`/reload`)

Rob via Sparring 28-11, letterlijk: *"Is het misschien handiger dat we gewoon zeggen van hey, level 1, je kan dit drukken,
level 2, je kan dat drukken"*; op het advies om het blok levend te maken: *"Ja, dat is een goed idee van jou."*
ForeverHowToPlay.lua EarlyBlock: in plaats van de vaste secties nu Now (LiveNow: elke bloktoets die nu iets doet, via
ns.ForeverMacroBody → show-id → clientnaam; pet-commando's niet; in leesvolgorde), Order now (de spells van de class-Simple
order die in Now staan, in tekstvolgorde, met hun toets; SpellsIn = dezelfde naamregels als NotYetLine) en Next (LiveNext:
ns.ForeverTrainerCompute per volgend level, alleen NIEUWE spells (geen req = geen hogere rang), max 3, toets uit de
blokTabel). Niets leesbaar → terugval op de vaste Simple order. Ververst ook op SPELLS_CHANGED (1 s, één keer per burst).
5 sleutels FHOWTO_EARLY_NOW_FMT/ORDER/NEXT_HEAD/NEXT_FMT/NEXT_KEY_FMT in en/nl/de/fr/es/pt/ru (zelf vertaald). Offline:
live_test (hunter 6 → Next 8 Concussive Shot op Shift-Q; 8 → Now groeit, Next 10; 720 blokken zonder fout), early_test 8/8.

## ▶▶ 28 nov (Bouwchat 28-11): toetsenplan stap (b) — Mage Arcane, Rogue, Shaman Enhancement (`/reload`)

Stap (a) (hunter) ✅ door Rob in het spel getest (via Sparring: *"de Hunt gaf inderdaad groot in beeld … Na de reload komt
hij inderdaad niet terug … Ook in How to Play staat het goed."*); zijn go voor de rest: *"Alleen de hunten eerst en daarna
gaan we door voor de rest."* GEBOUWD, beide tabellen + noSwap: Mage 1 = { Arcane Blast, Fireball }, Ctrl-2 = Fireball;
Shaman 1 = { Stormstrike, Lightning Bolt }, 3 = Lightning Bolt; Rogue 1 = { Mutilate, Hemorrhage, Sinister Strike }
(stealth Garrote blijft), 3 = Sinister Strike (oud) / { Sinister Strike, Shank } (12x4). Motor (ForeverBlock.lua):
FirstFor slaat in een lijst een spell over die een andere toets leent en neemt de volgende; FallbackHeld markeert die
dan ook (2e ronde) — zo houdt Combat (geen talent) in 12x4 Shank op 3 en blijft Shift-3 leeg, zoals sinds 24 nov; met
talent 3 = Sinister Strike, Shift-3 = Shank. SwapNotice: melding zodra toets 1 iets anders kiest dan swapNote.moved (dus
Mutilate óf Hemorrhage), met de echte spellnaam. Teksten 8 talen: Levels 1-10 (zin bij 1), What comes later (talent op
1), rolteksten alleen de talentspell → (**1**) (script, overal 2 per rol: Arcane, Enhancement, Assassination,
Subtlety); de verschoven spell houdt zijn oude token (12x4 LiveKeys volgt de spell). FBLOCK_SWAP_SW_DESC noemt nu alle
vier. frFR "Courroux naturel" = Stormstrike GEMETEN (SpellName 17364 frFR). Offline: swap2_test 5/5, swap_test 5/5,
early_test 8/8, lvl_test 16/16, stance_test 5/5. VOLGENDE: Mage Frost (Frostbolt op 1; heeft de richting nodig).

## ▶▶ 28 nov (Bouwchat 28-11): toetsenplan stap (a) — Hunter's Mark op 1, Auto Shot op Shift-Z (`/reload`)

Rob via Sparring 28-11, letterlijk: *"Doe maar stap AI inderdaad voor het toetsenplan. Alleen de hunten eerst en daarna
gaan we door voor de rest."* (= stap (a), hunter). GEBOUWD: ForeverBlock_Hunter.lua beide tabellen: 1 = { Hunter's Mark,
Auto Shot } (bang alleen voor Auto Shot: def.bang mag nu een naamset zijn), Shift-Z = Auto Shot (bang); het bestaande
leen-mechanisme (FallbackHeld) houdt Auto Shot op 1 en Shift-Z leeg tot Mark bekend is. cls.noSwap = de oude indeling;
schakelaar ns.db.foreverKeySwap (Toetsen & macro's → Schakelaars FBLOCK_SWAP_SW, standaard aan; ns.SetForeverKeySwap
herschrijft de macro's). ForeverBlock.lua: SwapOn/KeysFor/ClassTable-laag; SwapNotice (def.swapNote): één
FireAccessibleAlert + chatregel per character per toets (ns.db.foreverSwapTold[GUID]), alleen met geplaatst blok, wacht in
gevecht, opnieuw bij weigering, "+ press Update once" als Shift-Z nog geen eigen macro had. ForeverHowToPlay KeyMap volgt
de schakelaar (ns.ForeverBlockKeysFor). Teksten 8 talen: Levels 1-10 (1 = Auto Shot + zin "From level 6 …"; Mark-regel
**1**), Simple order, 3 rolvolgordes (script: (**Shift-Z**)↔(**1**), overal 3/2), What comes later "- 6: …"; 5 sleutels
FBLOCK_SWAP_* in enUS/nlNL/de/fr/es/pt/ru (de/fr/es/esMX/pt/ru door mh-writer). Rob meet: Serpent Sting en Arcane Shot
starten Auto Shot, Hunter's Mark niet. Offline: swap_test 5/5, early_test 8/8, lvl_test 16/16, stance_test 5/5.
Bekend randje: gewone indeling + schakelaar UIT → How you play-tekst noemt nog Mark op 1 (tekst is vast; 12x4 klopt wel).
VOLGENDE (Robs "daarna gaan we door voor de rest"): stap (b) Mage Arcane, Rogue, Shaman; daarna Mage Frost (richting).

## ▶▶ 28 nov (Bouwchat 28-11): Fable-feitencheck sinds v5.11.0 — 6 van 9 gebouwd (`/reload`)

Robs vooraf-ja via Sparring 28-11 (zie de sectie hieronder, dezelfde zin). GEBOUWD:
(1) Munitie: ns.ForeverAmmoHave (ForeverClassVendors.lua) telt alle munitie van je soort in je tassen + ammo-slot (item
class 6, subclass 2 pijl / 3 kogel, GEMETEN DB2 Item 71139 op 7 items incl. Forever 274387/274388), plus de winkellijst;
in de Do this now-regel en de grote melding. (4) HowToPlay Warrior "Sunder Armor (every stance)" → zonder die toevoeging
(fout in 12x4), 8 talen. (5) Shaman totemregel: de toetsen tussen haakjes vet (Searing (**5**) was "(lvl 5)"), 8 talen.
(7) Prayer of Fortitude rang 1/2 = één "rank"-groep (tools/forever_classvendors.py + opnieuw --emit; alleen de 2
Priest-regels veranderden; GEMETEN SpellReagents 21562→17028, 21564→17029). (8) Rogue Q: guardFree = Death Mark (engine
ForeverBlock.lua BodyRaw); GEMETEN SpellMisc Attributes_1 0x20 op Death Mark 1316709 + 3 rangen, Sprint, Vanish, Cold
Blood; niet op Adrenaline Rush, Evasion, Blade Flurry (betekenis 0x20 AFGELEID). (9) "Concussion Blow on Shift-V (a stun)"
zonder de Berserker-toevoeging (fout in 12x4), 8 talen.
NIET GEBOUWD: (2) Cooking/First Aid Artisan: alleen GEMETEN dat de quests bestaan (Wowhead Forever 6610 Clamlette
Surprise, 6622/6624 Triage); skill 225 + level 35 alleen uit gidsen, SpellLevels heeft geen rij voor vakrangen. (3) Twijfel
(levels per vakrang, Expert/Artisan-trainers): niet hard te krijgen. (6) Enchanting 7421 Runed Copper Rod / 7418:
GEMETEN SkillLineAbility AcquireMethod 1 (zoals 2660, die bij het vak hoort), maar ze ontbreken in
ForeverRecipeSourceData.lua, en dat bestand vraagt twee bronnen per soort; DB2 is er één → niet zelf toegevoegd.
fable9_test geslaagd; lvl_test 16/16 (Shaman 27 → 26, overal gelijk).

## ▶▶ 28 nov (Bouwchat 28-11): drie fixes uit de Fable-meetronde (`/reload`)

Rob vooraf via Sparring 28-11, letterlijk: *"Je weet dat ik toch je advies volg, dus op het moment dat die binnenkomt, dan
krijg je vast je ja voor de bouwchat."* (1) Lacerate — open punt van 27 nov AF. GEMETEN door mh-research (DB2 wowf
1.60.1.71139 + Wowhead Forever): 1328617 = rang 1, talent (lvl 25, TraitDefinition 134410); 1328616 (34) Supercedes
1328617; 414647 = rankloze lvl-1 "Lacerate". ForeverTrainerData.lua: r109 req {1328617}, tal = 1328617 op de 4
Lacerate-rijen (met handcommentaar: bestand heet "GENERATED"). ForeverTrainer.lua Fits: tal telt ook als een rang met de
naam van het talent bekend is (ns.ForeverKnownSpell), zoals de req-regel al deed. (2) NotYetLine: FindWord (geen letter
ervoor/erna) + een kortere naam die alleen BINNEN een langere gevonden naam staat valt weg. 27 namen staan binnen een
andere (Heal in Lesser/Flash/Greater/Chain Heal, Wrath in Hammer of Wrath …; lijst in fix3_test-uitvoer). (3) Priest
Simple order "Shield (Z)" → volle naam in 7 talen (de had hem al), naam uit het eigen bestand. fix3_test geslaagd
(Druid geen "Heal"; Priest Power Word: Shield, geen losse Heal; Lacerate zonder talent weg, met talent op 34, rang 1 uit
het boek → rang 3 op 42 nog zichtbaar). lvl_test 16/16. NIET gebouwd (alleen info): Feral telt Bear 10 en Cat 20 in één
band (Cat's 20 nooit gebruikt); Fury 10-19 toont alleen "Levels 1-10".

## ▶▶ 28 nov (Bouwchat 28-11): Forever How you play — "(lvl N)" + hunter melee-wapen (`/reload`)

Rob via Sparring 28-11 na zijn test van "Until level 10" (*"Het ziet er goed uit"*), letterlijk *"ja"* op: (1) "(4)" →
"(lvl 4)"; (2) Raptor Strike vraagt een melee-wapen. (1) LevelMarks bij het tonen (ForeverHowToPlay.lua): getal 1-60 in
"(N)", "(N, ", "(N; " of "(N ; " wordt "(<kort> N)"; "(level 1" → "(lvl 1". In KeySection ("Simple order", "Beginner
mistakes") blijft een getal dat een bloktoets is (1-5) staan. Kort per taal: en/nl lvl, de Stufe, fr/es/esMX niv., pt
nív., ru ур. Twee toets-plekken buiten die secties nu **vet** in 8 bestanden: Paladin "first (**3**)", Rogue "Eviscerate
(**4**), … (**Shift-4**) … (**5**)". Bijvangst: Beginner mistakes krijgt nu LiveKeys in toets-modus → in 12x4 "Raptor
Strike (Shift-X)" i.p.v. "(5)". lvl_test 16/16: per class gelijk aantal levels in alle 8 talen (fr/pt hadden "(8 ;"/"(1;"
→ meegenomen). (2) GEMETEN door mh-research (DB2 71139 SpellEquippedItems, masker 173555 + tooltip "Requires Melee Weapon"):
Raptor Strike 2973, Wing Clip 2974, Mongoose Bite 1495, Counterattack 19306, Disengage 781 eisen een melee-wapen; Strider
Kick 1317257 en Deterrence niet (AFGELEID). Skinning Knife 7005 = subclass Miscellaneous → telt niet. Robs hunters (Syndicator-
save) begonnen met Worn Axe 37; één had de Skinning Knife in de hand (waarschijnlijke oorzaak, AFGELEID). Undead/Gnome kunnen
geen hunter. Tekst: Levels-regel + volgorde + nieuwe Beginner mistakes-regel, 8 talen (de/fr/es/esMX/pt/ru door mh-writer;
Skinning Knife per client GEMETEN). Niet gezegd: verkopersnamen/plekken (namen per client niet gemeten).

## ▶▶ 28 nov (Bouwchat 28-11): Midnight Codex — Venomstones met aantallen (`/reload`)

Rob via Sparring 28-11, letterlijk: *"Venomstones A"* en op de Codex: *"ja"*. GEMETEN (web-fetch, zelfde dag) in
Blizzards hotfix 24 nov, news 24307310, tabel "Content Type / Ascendant Venomstone Quantity": Mythic Raid Bosses 4,
Heroic Raid Bosses 2, Mythic Keystone +10/+14/+18 = 1/2/3, Delve Bountiful Coffers (Tier 11) 1, Nightmare Prey
Equipment Caches 1. De prijs (10 per upgrade) staat NIET in dat artikel; de kaart zei al "Ten", niet veranderd.
CODEX_VENOMSTONE_BODY + _BODY_1217 in 9 talen (Codex.lua en/nl, Translations2026 de/fr/es/pt/it, esMX.lua, ruRU.lua):
"Where they drop" is nu een lijstje met de getallen. Bountiful Coffer per client uit CLIENT_NAMES_CODEX (ItemSparse
254250). Positieve controle: nieuwe zin 18x (9 x 2). NIET aangepast: TRACKCEIL_ROUTE_VENOM(_1217) (gear-route-tip,
noemt dezelfde bronnen zonder getallen — niet fout).

## ▶▶ 28 nov (Bouwchat 28-11): Forever How you play — "Until level X" (`/reload`)

Rob via Sparring 28-11, letterlijk: *"bij how to play er eigenlijk vanuit gegaan word dat je al level 10 bent en er niet
verteld word wat je tot die tijd moet doen ... en kijken of dat bij andere classes dat ook zo is"*; op het voorstel: *"ja
voor untill level 10"*. ForeverHowToPlay.lua: EarlyBlock (ns.ForeverHowToEarlyBlock) bovenaan tab Start (overview,
kind "early") én in het oude venster (Body), alleen als UnitLevel < startlevel van je rol (richting; geen richting = laagste
van de class). Inhoud = de class-secties "Levels 1-10: your buttons" + "Simple order" (bestaande vertaalde teksten) met
één regel "Your role (X) starts at level N" (FHOWTO_EARLY_TITLE_FMT/_ROLE_FMT/_CLASS_FMT, 7 talen; itIT Engels).
Startlevel = "From level N" uit de Engelse roltekst (RoleFrom); MM en SV overschreven naar 10 (volgorde eist Hawk + pet).
Uitkomst: Hunter 10/10/10, Warrior Prot 10 · Fury 20, Paladin Prot 10, Druid Bear 10 · Cat 20, Mage Arcane 8 · Frost 4,
Priest Shadow 4, Warlock Affliction 4; de rest 1. PLAYER_LEVEL_UP → 1 s later verversen. Hunter class-"Simple order" in
8 talen: pet + Aspect of the Hawk naar "From level 10:" aan het eind. GEMETEN DB2 71139 SpellLevels: 13165 Aspect of
the Hawk 10, 883 Call Pet 10, 1978 Serpent Sting 4, 3044 Arcane Shot 6. Nagelopen, niet veranderd: de andere 8
class-volgordes noemen alleen spells; wat je nog niet hebt krijgt al de grijze "Not learned yet (level N)"-regel (19 nov).
Bijvangst GEREPAREERD: KeyMap liet pet-commandotoetsen (cmd.needs = Call Pet) meetellen → Call Pet soms op Ctrl-2 i.p.v.
Ctrl-4 (afhankelijk van pairs()). Offline: early_test 8/8 talen, 2160 combinaties; howtotabs 0 mismatch; stance_test 5/5.

## ▶▶ 28 nov (Bouwchat 28-11): Cenarion Circle-tip aangepast (`/reload`) + HealBot wacht

Rob via Sparring 28-11, letterlijk: *"HealBot nee , verwijder die maar, Cenarion ja"*.
(1) Cenarion: mh-research las Blizzards eigen tekst (forum t/2403040 + news 24315281, GEMETEN): dev note "The repeatable
'Encrypted Twilight Texts' for Cenarion Circle reputation is intentionally unavailable". FREP_HOW_CENARION herschreven in
enUS, nlNL, de/fr/es/esMX/pt/ru (itIT heeft de key niet → Engels). Itemnaam per client GEMETEN (ItemSparse 20404, Forever
1.60.1.71139): de "Verschlüsselter Text der Twilight", fr "Texte du crépuscule crypté", es "Texto crepuscular codificado",
esMX "Texto Crepuscular codificado", pt "Texto Codificado do Crepúsculo", ru "Зашифрованный Сумеречный текст" (oude packs
hadden zelfgemaakte meervouden). "level 55-60" weg (niet gemeten). Niet genoemd: kill-rep cultisten, Ve'han's Fall —
alleen Wowhead-waarden, en Wowhead geeft ook de uitgezette quest 8319 rep, dus geen bewijs. REGIE tabel 5-regel = af.
(2) HealBot (Forever): AF. Rob deed het zelf (via Sparring: *"hij is er al uit 🙂 zelf gedaan"*); GEMETEN: geen
HealBot*-map meer in `_forever_/Interface/AddOns`. Ik heb niets verwijderd.


## 📌 Ouder, maar nog niet af — staat in `docs/NEXT_SESSION_ARCHIVE.md`

De historie is afgesplitst (2 sep en 6 nov). Deze secties lezen daar nog als OPEN, dus ze
staan hier bij naam — een openstaand punt mag niet verdwijnen door oud te zijn.

⚠️ Bewust te ruim: de lijst kijkt alleen naar de kop. Is een punt af, zet een stukje van de
kop met de reden in `KNOWN_DONE` in `tools/split_handoff.py` en draai
`python "<repo>/tools/_probe.py" run split_handoff --reindex --write`. Niet met de hand
bewerken: dan loopt de lijst binnen een week uit de pas met het archief.

- ▶▶ VOLGENDE BOUWCHAT (21 nov, avond): nieuwe Forever-reeks "leren van Polestar/FlowUp" — punt 4 en 2 GEBOUWD, 1 = B, 3 rust
- ▶▶ VOLGENDE BOUWCHAT: Forever-overzicht "D" — stap 1 en 3 gebouwd; stap 2 wacht op Robs screenshots (20 nov, avond)
- ⏭️ VOLGENDE BOUWCHAT (Bouwchat 17-11 (3) draagt over; laatste commit 542715e, alles gepusht, geen release)
- ▶ OPEN OPDRACHT: `/mh selftest` + vensterlijst (opdracht 7, sparring-chat; Rob: "niks later", dus al op 11 nov)
- 🔜 OPEN na 28 okt (overdracht naar de bouwchat van 29 okt)
- 🔜 OPEN na 26 okt (overdracht naar de bouwchat van 27 okt)
- 🔜 OPEN na 23 okt (overdracht naar de bouwchat van 24 okt)
- 🌅 VOLGENDE CHAT EERST (stand eind 16 okt; bouwchat gearchiveerd door Rob)
- 🌅 16 okt — MORGEN EERST (Rob, 15 okt nacht: "onthoud dit dan kunnen we morgen verder")
- (verslag) 🔴 VOOR MORGEN — Venom Lancer Ori'kassi is geen rare maar een SCENARIO
- 🔴 9 sep — de weekly-vinkjes rusten op bewijs dat niets waard is (OPEN)
- 🆕 30 aug — waar komen onaangeleerde recepten vandaan? (OPEN)
- 🔵 OPEN 29 aug — de SMC-pin zet TWEE waypoints, plus één die niemand vroeg
- 💡 ROB-VERZOEK 19 AUG — "dit soort info moeten wij ook gaan bieden!!!"
- 🎯 MORGEN 19 AUG — PRIORITEIT: de EU-seizoensstart
- ⚠️ OPEN, en het raakt alle vertaalwerk
- 🌅 MORGENVROEG — twee dingen, en Rob brengt data mee
- 🔴 De grootste openstaande vraag (Rob, 11 aug)
- ⏳ Wacht op Rob

📌 Al het afgeronde werk staat in het archief; daar wordt niets meer aan
toegevoegd. Nieuwe regels horen bovenaan dit bestand.
