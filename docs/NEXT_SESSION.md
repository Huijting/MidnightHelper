# Midnight Helper — waar we staan

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — vluchtklokje verdween bij het opstijgen: GEREPAREERD en in Forever door Rob getest (alleen op main, na 6.3.0)
- Rob, via Sparring 01-01, letterlijk: *"Ik heb toch nog een vraagje. Deze screenshot, die kreeg ik pas toen ik reloadde. Waarom krijg ik die niet op het moment dat ik ga vliegen? Polestar staat op dit moment niet aan, dus daar kan het niet aan liggen."*
- **Oorzaak, AFGELEID**: het paneel stond in de Escape-lijst (`UISpecialFrames`, via `RegisterMidnightDialogPopup`). Blizzards `CloseAllWindows_WithExceptions` sluit die hele lijst "when the player loses control" (gelezen in hun broncode, branch forever). Eenmaal weg kwam het paneel niet terug, want het ververst alleen zolang het te zien is. NIET gevonden: de code die die functie bij het opstijgen aanroept. NIET verklaard: waarom Rob het paneel op 6 dec wel zag.
- **Nu**: `frame._mhNoEscape = true` (nieuw in DialogPopup.lua) houdt een paneel uit de Escape-lijst; schuiven en Shift+scroll blijven. Alleen het vluchtklokje gebruikt het. Gevolg: Escape sluit het klokje niet meer; rechtsklik zet het uit.
- **Vangnet** in FlightTrips.lua: 1 seconde na `PLAYER_CONTROL_LOST`, als je echt vliegt, wordt het paneel opnieuw gevraagd. Uitgezet blijft uit.
- **`/mh flighttimer`** heeft een regel "panel:": te zien of niet, en hoe vaak iets anders het verborg en wanneer.
- **Midnight**: zelfde bestand, dus zelfde reparatie. Rechtsklik "Switch this off" had daar geen schakelaar (het menu kende alleen de naam uit Quiet helpers, en die pagina is er in Midnight niet); nu wijst het naar `mh_flightTimer`.
- **Andere panelen**: het routepaneel (ForeverTravel.lua) staat ook in de lijst, maar komt binnen 2 seconden vanzelf terug; niet veranderd. Daardoor helpt Escape daar maar even; alleen het kruisje houdt het weg. Andere MH-vensters in de lijst gaan bij het opstijgen waarschijnlijk ook dicht, net als die van Blizzard zelf; niet veranderd.
- GEMETEN offline: eigen proef met de drie echte bestanden en een nagemaakte client. Met de oude code ging het paneel weg bij het opstijgen, met de nieuwe 21 van 21 goed. `/reload` is genoeg. Geen nieuwe teksten.
- ✅ **Getest in het spel, Forever**: Rob, 1 jan, via Sparring 01-01: *"vlieg klokje werkt :)"*. NIET in het spel gezien: Midnight, en daar "Switch this off". Het routepaneel dat na Escape terugkomt: niets aan doen (Sparring 01-01).

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — class quests: questteksten deel 3 (Rogue, Paladin) GEBOUWD, de laatste (Forever, alleen op main, na 6.3.0)
- Hoort bij dezelfde wens van Rob als deel 1 en 2. Bron: `C:\Users\RobHu\Tools\verhuizing\opus-cq-rogue.md` en `opus-cq-paladin-priest.md`, alleen wat daar BEVESTIGD heet. De keuzes zijn van Sparring 01-01, geen woorden van Rob. **Priest: niets veranderd.**
- **Scholomance (7647 en 97185, zelfde tekst)**: vijf genummerde stappen, met de laatste stap die ontbrak: ziel van het paard oprapen, gebruiken, inleveren bij het spookpaard. Bewust niet beweerd: hoeveel golven, een deur op slot, een reset, en hoe een Undead een tweede Divination Scryer krijgt.
- **Horn of Xelthos (78261) en Eye of Bhossca (78676)**: genummerde stappen. Je moet ze alleen doen, dus nooit "neem hulp mee": ze staan met reden in `WHY_NOT`. De plekken bij de Eye komen uit één gids; dat staat in de tekst. Geen losse doelen op item-nummers zolang niemand die spullen in zijn tas zag.
- **Scourgestones (8414)**: dragen is nodig (GEMETEN, DB2: effect bij aandoen). Zonder Argent Dawn Commission 12846, Seal 13209 of Rune 19812 stuurt het kaartje je eerst naar Argent Officer Pureheart (43, 83.5). Nieuw in `PreStep`: `open = true`, alleen zolang het doel nog open is. De telling ziet aangedaan en tassen, niet de bank, en niet of je hem draagt.
- **Astor (1886)**: pijl van Silverpine 47.5,39.8 naar Tirisfal 60,63, een gemeten plek op zijn weg, aan de kant van Brill. Dat je daar het best begint is AFGELEID.
- **Gif (2359 en 2478)**: Stealth wordt zwakker (-50), niet geblokkeerd (GEMETEN, spell 9991). Ongeveer 80 Lockpicking: twee gidsen, niet gemeten.
- `LEVELS`: RO_TOWERKEY 23-24 met `till = 22`, te zien op 20 en 21. PA_ESCORT_LUMINA is nu bekend (gnolls van 16-17), de regel kan daar nooit verschijnen.
- Verder: Fizzule (eerst schieten, dan pas naderen), Daphne (mislukt als een van jullie doodgaat), Silver Ingot (op de tafel bij Arugal), Old Fire-Eye (zwaard aandoen; kwijt = Ott), Symbol of Life van de Undead (eigen sleutel `PA_RESURRECT_UD`, nieuw bij Danitha), Sturdy Lumber (kelder, geen crypte; één bron).
- **Niet zeker**: of Lesser Heal rank 3 telt bij de Garments-quests van de Priest (onze code zegt ja, een gids nee).
- GEMETEN offline: eigen proef met het echte kaartje en een nagemaakte client, 0 fout; de oudere proeven van 1 jan, 0 fout; `fcq_check` en check_drift 0 fout. NIETS gezien in het spel. `/reload` is genoeg. Vertalingen de/fr/es/esMX/pt/ru van ons.

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — class quests: questteksten deel 2 (Druid, Hunter, Mage, Shaman, Warlock, Warrior) GEBOUWD (Forever, alleen op main, na 6.3.0)
- Hoort bij dezelfde wens van Rob als de sectie hieronder. Bron: `C:\Users\RobHu\Tools\verhuizing\opus-cq-druid-hunter-mage.md` en `opus-cq-shaman-warlock-warrior.md`, alleen wat daar BEVESTIGD heet. Keuzes van Sparring 01-01. Deel 3 (Rogue, Paladin) staat hierboven.
- **Dreadsteed-ritueel (7631)**: vijf genummerde stappen onder elkaar, met `|n`. `StepWhat` maakt er één regel van voor Do this now en de chat; kaartje, tooltip en pagina houden de losse regels. **Een stap erbij of eraf = alle talen.**
- **Rift Spawns (1920/1960)**: de zin "Several can attack you at once" blijft nu ook vanaf level 18 staan; het levelstuk gaat dan weg (`more` in `ns.ForeverCQHeavyLine`). De brug is een tip van spelers, geen belofte. De kelder van de Blue Recluse: "usually only one", want dat is alleen uit Classic bekend.
- **Lockbox**: vier teksten, één per plek (`FCQ_OBJ_LOCKBOX_DARKSHORE`, `_WESTFALL`, `_SILVERPINE`, `_BARRENS`). De oude sleutel bestaat niet meer.
- **Gedeelde tipregel** (`ns.ForeverCQHint`, lichtblauw, op het kaartje, in de tooltip en op de pagina): bij de 18 temstappen (`FCQ_HINT_TAME`), en bij Lydros (7463) zolang je naar hem toe moet: sleutel of rogue (`FCQ_HINT_LYDROS`). Zijn pijl is niet verplaatst.
- **Atal'alarion**: de volgorde van de zes beelden staat nu bij de quest. Op beide plekken heten ze "Atal'ai Statues", zoals de client ze noemt (GEMETEN, objecten 148830-148835); de dungeongids zei "shrines".
- **Morphaz**: op alle vier de sleutels dat hij pas laat verschijnt (eerst Jammal'an, dan Dreamscythe en Weaver).
- **Dwarf-water (94502)**: eigen tekst `SH_BRACERS_A`; quest 63 van de Horde is niet veranderd.
- **Twisted Fire**: de elite-waarschuwing is weg. De pijl staat sinds deel 1 bij ogres van 35-39; de elites beginnen pas 6,6 naar het zuiden.
- **Lunaclaw**: Alliance kan het met hetzelfde poeder opnieuw doen, Horde haalt nieuw poeder bij Turak. In Forever niet geprobeerd.
- **MA_CLONES (9364)**: "not in a raid group" is weg, er was geen bron voor.
- Lydros staat in "the old library": een gebied met de naam Athenaeum bestaat niet in de speldata (GEMETEN, 0 rijen).
- `LEVELS` bijgewerkt voor de nieuwe sleutels; LUNACLAW (Alliance) is nu bekend: 12.
- **Warhorse-tip**: de knop naar de betaalde trainer is weg, net als bij de Charger.
- **Niet zeker**: of in Forever in de kelder ook maar één Rift Spawn staat; of de brug echt helpt; of de noordingang van Dire Maul op slot zit.
- GEMETEN offline: eigen proef met het echte kaartje en een nagemaakte client, 0 fout; de oudere proeven van 1 jan, 0 fout; `fcq_check` en check_drift 0 fout. NIETS gezien in het spel. `/reload` is genoeg. Vertalingen de/fr/es/esMX/pt/ru van ons.

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — class quests: levels van vijanden, drie pijlen en open novemberpunten GEBOUWD (Forever, alleen op main, na 6.3.0)
- Hoort bij Robs wens, via Sparring 01-01: *"Laten we daarna ook de rest maar uitzoeken, want dit is wel belangrijk."* De keuzes hieronder zijn van Sparring, op grond van twee onderzoeksrondes (`C:\Users\RobHu\Tools\verhuizing\opus-levels-1.md` en `-2.md`).
- **Levels**: `LEVELS` in ForeverClassQuests.lua ging van 69 naar 111 stappen. Nieuw in beeld voor een speler: DEVILSAUR (elite, level 50-57), PA_SCOURGESTONES en PR_ICHOR (50-51), WL_SCARF (20-22), WR_AFFRAY (30; eigen grens `till = 31`, Big Will is 33). De rest staat er voor `/mh classquest`.
- **Bewust niet in de tabel**, met de reden in `WHY_NOT` (`/mh classquest` zegt hem): de 18 temstappen van de Hunter (de regel kan nooit verschijnen), PA_ESCORT_LUMINA, WL_FIGURINE (geen vijand). Van SH_TEMPEST_RITUAL zijn alleen de twee elites bekend (38-40); de golven niet, dat staat in `note`.
- **Drie pijlen verplaatst** (punten GEMETEN in de volledige spawnlijsten van Wowhead Forever; de drops zijn KANDIDAAT, uit een andere addon):
  - MA_SILK 1940: Duskwood 20.0,43.1, Carrion Recluse (25-26). Binnen 4 van het oude punt stond er geen een.
  - MA_QUILL 82084: Hinterlands 50.1,57.3, Primitive Owlbeast 2928 (44-45). Dit is het eerste punt vanaf de oude plek waar 2928 in de meerderheid is (11 tegen 2). De allereerste losse 2928 (52.0,46.7) staat tussen de Savage Owlbeasts, daarom niet die.
  - SH_TWISTED_FIRE: Badlands 65.6,24.4, Dustbelcher Warrior en Mystic (35-37). De oude plek is NIET bewezen fout. Elite troggs beginnen 6,6 naar het zuiden.
  - De teksten van Silk en Quill noemen nu de naam van het dier.
- **R3**: Shadowy Potions worden in de Burning Steppes nu ook gevraagd bij 7624 en 7625. Heb je bij 7625 de Stardust al, dan niet meer.
- **R9**: 7643 (Alliance) en 97182 (Undead) vragen vooraf 20 Enriched Manna Biscuits (13724) en 50 goud (GEMETEN, quests 7645 en 97186). Stopt zodra het paardenvoer (18775) in je tas zit of die quest klaar is. Nieuw in `PreStep`: `count`, en `unlessDone` ook bij goud. Geen pijl naar de quartermaster: dat die de biscuits verkoopt is niet gemeten.
- **R12**: High Priest Rohan loopt rond (GEMETEN: 9 plekken op Wowhead Forever, 23.4-26.8 / 7-9). Beide punten liggen op zijn route; nu overal 24.72,8.14, net als de trainerlijst.
- **R8**: Bramble zegt "Stone of Outer Binding", in elke taal zoals de client het item beschrijft (GEMETEN, item 7273). nlNL: overal "bibliotheekboek", ook de kop in Extras.
- **Charger-tip** hersteld: de tip stond wel in `out.tips` maar maakte geen regel. Nu wel, met tooltip. Bewust zonder knop (`key = "free"`): de rijknop wijst naar de betaalde trainer van je ras, en de tekst zegt dat Grayson of Danitha het gratis leert.
- ✅ De tip voor een Paladin met Warhorse maar zonder rijskill (`FDONOW_RIDE_PALADIN_FMT`) had die knop ook nog; weggehaald in deel 2, zie hierboven.
- ✅ PA_SCOURGESTONES zei niet dat je de Argent Dawn Commission nodig hebt. Hersteld in deel 3, zie de bovenste sectie: je moet hem dragen.
- GEMETEN offline: eigen proef met het echte kaartje en een nagemaakte client (levels, redenen, potions, goud, biscuits), 0 fout; de rijregels in 8 talen, 1169 controles, 0 fout; de drie oudere proeven van 1 jan, 0 fout; `fcq_check` 1.120.149 gevallen, 0 fout; check_drift 0. NIETS gezien in het spel. `/reload` is genoeg. Vertalingen de/fr/es/esMX/pt/ru van ons.

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — regels over rijden in losse regels GEBOUWD (Forever, alleen op main, na 6.3.0)
- Besluit van Sparring 01-01, geen uitspraak van Rob. Alleen knippen: woorden, getallen en spelnamen zijn gelijk gebleven.
- In de teksten `FDONOW_RIDE_*` staat nu `|n` waar de tooltip een nieuwe regel begint: 11 teksten, in alle talen evenveel stukken (ook esMX). `RideText` in ForeverDoNow.lua maakt er twee dingen van: de zin op één regel (lijst, overzicht, `/mh donow`, net als eerst) en de regels voor de tooltip.
- Kleuren per tekst in de tabel `ROLES`: kop goud, wat je doet wit, prijs of voorwaarde oranje, wat gratis is groen, plaats grijs. **Een stuk erbij of eraf in een tekst = ook die tabel en alle talen.**
- Niets ingekort: er was geen zin die weg kon zonder iets te verliezen.
- Niet geknipt: `FDONOW_RIDE_WARLOCK_FMT`, die gebruikt de code niet meer.
- Gezien, niet veranderd: de tip voor een Paladin met Charger maar zonder rijskill (`FDONOW_RIDE_PALADIN_CHARGER_FMT`) ging wel in `out.tips`, maar maakte geen regel in `out.items`. HERSTELD op 1 jan, zie de sectie hierboven.
- GEMETEN offline: het oude en het nieuwe stuk code naast elkaar met een nagemaakte client, 14 gevallen in 8 talen, 1105 controles, 0 fout. De zin, de knop en de korte woorden zijn gelijk aan eerst. De echte tooltipcode (`RowEnter`) draaide mee. check_drift 0. NIETS gezien in het spel. `/reload` is genoeg.

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — class quests: tooltip, knoppen en teksten netjes GEBOUWD (Forever, alleen op main, na 6.3.0)
- Opdracht van Sparring 01-01, naar aanleiding van twee screenshots van Rob (Mage 15, quest 1960). De punten zijn van Sparring, geen uitspraak van Rob.
- **Tooltip in Do this now**: bij een class quest nu losse regels (`ns.ForeverCQTipLines`): naam in goud, wat je doet, hoever je bent in groen, de waarschuwing in oranje, de plaats in grijs. Andere regels in Do this now houden hun gewone tooltip (die over rijden niet meer, zie hierboven).
- **Aantal niet meer dubbel**: "You need 3" staat er alleen als er geen teller van het spel bij staat. Die losse zin kwam alleen bij de twee Coffer-stappen van de Mage voor (`FCQ_NEED_FMT`). Staat het aantal midden in de zin ("defeat 7 Helboars"), dan blijft het staan.
- **Hoofdletter** aan het begin van een eigen regel, ook met accent en in het Russisch (`ns.ForeverCQCap`). Na "class quest:" blijft de kleine letter.
- **Knoppen**: één blok met rechte randen. "Show the way" bovenaan, over de hele breedte, hoger en met goud. Daaronder "Not now" en "Skip all", even breed. "Get a new one" staat ertussen als hij er is.
- **Alle spells die je mist** (`ns.ForeverCQSpellList`): ook wat dezelfde quest er nog bij leert. GEMETEN in SpellEffect van Forever (build 71619), alle spell-ketens nagelopen: Defensive Stance + Sunder Armor + Taunt; Berserker Stance + Intercept; Bear Form + Growl + Maul; Cat Form + Prowl + Claw + Rip; Tame Beast + Call Pet + Dismiss Pet; Beast Training + Feed Pet + Revive Pet. De andere ketens leren één spell. Ook op het kaartje bij "teaches you".
- **Niet beweerd, want niet gemeten**: wat de Skyborne Warrior (Defensive Stance) en Skyborne Druid (Cat Form) er nog bij krijgen; Sense Undead bij Verigan's Fist (1652, alleen Wowhead). Human Hunter: dezelfde zes, AFGELEID.
- 🔴 **Open: rijden zonder class quest (Paladin, Warlock).** Waarschijnlijk kan het gewoon bij de riding trainer van je ras (AFGELEID, twee onafhankelijke rondes). GEMETEN: de skill heeft in de speldata geen class-eis. Kandidaat (Questie): "Learning to Ride" ook niet. Een Undead Paladin nam die quest aan vóór zijn class quest (forum 2410381, 2 dec), maar deed de class quest daarna toch. Niemand gevonden die hem oversloeg en betaalde. MH zegt er dus NIETS over: met alles uit blijft de regel over rijden weg. **Wat het beslist**: een Paladin of Warlock van 40+ zonder die quest opent het venster van de riding trainer; staat Apprentice Riding erin? Kopen hoeft niet.
- De regels over rijden in Do this now zijn daarna ook geknipt: zie de sectie hierboven.
- `tools/fcq_check.lua` haalt nu de echte `ns.UTF8Upper` uit Core.lua.
- GEMETEN offline: losse proef met het echte kaartje en een nagemaakte client, 0 fout; 2038 stapteksten in alle talen op de hoofdletter; knopbreedte in zeven talen met ons eigen lettertype; `fcq_check` 1.120.149 gevallen, 0 fout. Het tekenen van de tooltip in Do this now is toen alleen op syntax nagekeken; in de sectie hierboven draaide het mee in de proef. NIETS gezien in het spel. `/reload` is genoeg. Vertalingen de/fr/es/pt/ru van ons.

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — class quests helemaal overslaan, één schakelaar per character GEBOUWD (Forever, alleen op main, na 6.3.0)
- Rob, via Sparring 01-01: *"Misschien moeten we sowieso wel voor de class quests de optie geven om ze over te slaan. Misschien willen mensen dat soms helemaal niet doen."* De vorm is een voorstel van Sparring; Rob heeft op de vorm nog niet gereageerd.
- **Waar**: knop "Skip all" naast "Not now" op het kaartje, en het vinkje "Skip all class quests" boven aan de pagina Class quests. Standaard staat alles aan. Per character: `ns.db.fcqAllOffChar`. De losse "Not now"-keuzes blijven bewaard.
- **Uit betekent**: geen kaartje, geen regel in Do this now, de pijl laat los. Ook stil: de Wolfsbane-tip, de regels over het gratis paard (Paladin en Warlock, in Do this now en bij de trainer), "You get X from a class quest: do it now" en "Next: at level N" in How you play. De pagina blijft leesbaar: grijs, chip "OFF", zonder knoppen en zonder oranje regels. "Show the way" zegt dat het uit staat en waar het weer aan gaat.
- **Wat je mist**: bij het uitzetten noemt MH de spells van je class quests die je nog niet kent, met hun level. Dat komt uit de ketens (`c.spell`). Op de pagina blijft die regel staan zolang het uit staat. Sinds de sectie hierboven noemt MH ook de extra spells van dezelfde quest.
- **Blijft staan, bewust**: extra's (slaapzak enz.); uitleg waarom een spell niet werkt (trainervenster: "needs the Earth Totem, from a class quest"); een klare class quest in je log bij "quests to turn in"; je eigen questlog in "I have 30 minutes"; lijsten met dungeonquests.
- Een Paladin of Warlock die class quests overslaat, krijgt in Do this now dus GEEN regel over rijden zolang hij zijn eigen paard niet heeft. Of hij dan bij een rijtrainer terechtkan: zie de sectie hierboven (waarschijnlijk, niet gemeten).
- De oude schakelaar in Quiet helpers (`foreverCQWindow`) gaat alleen over het kaartje; dat staat er nu bij.
- Meegenomen: een quest die je met "Not now" wegzette, werd in How you play nog wel aangeraden. Dat is nu ook stil.
- `/mh classquest`: bovenaan of alles aan of uit staat, dat JIJ het uitzette, waar en wanneer. `/mh donow check` zegt het ook.
- GEMETEN offline: losse proef met het echte kaartje en een nagemaakte client, 0 fout; `fcq_check`: 1.120.149 gevallen, 0 fout. De pagina, Do this now, How you play en de trainer zijn alleen op syntax nagekeken. NIETS gezien in het spel. `/reload` is genoeg. Vertalingen de/fr/es/pt/ru van ons; class quests hebben geen Italiaans.

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — class quests: regel bij te sterke vijanden + knop "Nu niet" GEBOUWD (Forever, alleen op main, na 6.3.0)
- Aanleiding, Rob (Mage 15, quest 1960; via Sparring 01-01): *"haha, ik sla deze quest over, ik ga telkens dood, er spawnen 5 van die dingen en ik ben blijkbaar niet sterk genoeg"*. De twee verbeteringen zijn een voorstel van Sparring. Rob staat achter overslaan (zijn woorden: sectie hierboven). Over de oranje regel zei hij dat de levels "wel belangrijk" zijn; de onbekende levels zijn daarna uitgezocht (bovenste sectie).
- **Regel bij te sterke vijanden** (oranje, op het kaartje, in Do this now en in het overzicht): welk level ze zijn, welk level jij bent, en wanneer je terug kunt komen. Eén vaste regel voor alle class quests (besluit Sparring): hij komt bij vijanden 3 of meer levels boven je en gaat vanzelf weg. Elite: blijft tot 3 levels erboven. Rift Spawns: eigen grens, weg vanaf 18. Die grenzen zijn van ons (AFGELEID). Noemt de stap zelf al een level of "neem hulp mee", dan komt de regel niet.
- Levels: tabel `LEVELS` in `ForeverClassQuests.lua`, 69 stappen, GEMETEN 1 jan in de npc-tooltips van Wowhead Forever. Zonder een woord in onze tekst en 3+ levels boven het startlevel van de keten, 14 stappen: WR_CHARM_BURNING / THUNDERING / CRESTING, WR_TUSKS (30); MA_SURGES, MA_ORB, WL_INFERNAL_ORB (35); WL_ESS_JAEDENAR, WL_ESS_PORTAL, WL_KROSHIUS (elite) (50); RO_DRONES, RO_LOOKOUTS (20); RO_TAZAN, RO_ASTOR (10).
- ✅ De lijst hieronder is later op 1 jan uitgezocht, zie de bovenste sectie. Nog onbekend: de golven van SH_TEMPEST_RITUAL.
- **Level NIET bekend, stand van toen** (MH zegt daar niets; `/mh classquest` zegt "level not known"): DEVILSAUR, HU_SCALES, de temstappen van de Hunter (HU_*, ongeveer 18), HY_MAIL, LUNACLAW, LUNACLAW_H, MA_CLONES, MA_DUST, MA_MANAGEMS, MA_QUILL, MA_RESIN, MA_SILK, MA_STICKS, PA_ESCORT_LUMINA, PA_SCOURGESTONES, PR_ICHOR, RO_SOUTHSEA, SH_BRACERS, SH_CLAW, SH_EMBER, SH_KURAMAA, SH_SPIDEREYE, SH_TEMPEST_RITUAL, WL_BEASTBLOOD, WL_BIND_FEL / INC / SUCC / VOID, WL_ESS_AZSHARA, WL_FIGURINE, WL_ISAAC, WL_RODS, WL_ROTTING_WOOD, WL_SCARF, WR_AFFRAY, WR_DEADTOOTH_KEY, WR_ULAG. Ook niet gemeten, maar de tekst waarschuwt al: MA_DEMON, WL_ORB_DEMON, WR_CYCLONIAN, PA_DEFEND_DAPHNE, PA_KORGEM, PA_TERRORDALE, SH_TWISTED_AIR / EARTH / FIRE.
- **Rift Spawns** (onderzoek 1 jan): level 16-17, geen elite (GEMETEN, Forever). Ze staan er al; de scroll maakt ze zichtbaar (questtekst). Meer tegelijk op je af: gemeld door spelers in Classic, dus MH zegt "er kunnen er meer tegelijk op je afkomen". Precies 5: niet gevonden. Aantal, health en schade in Forever: niet gemeten.
- **"Nu niet"** op het kaartje: de keten gaat van het kaartje en uit Do this now, per character (`ns.db.fcqParkedChar`), ook met de quest in de log. De pijl laat los. Daarna zegt het kaartje waar je hem terugzet (MH -> Class quests -> Put back; een extra via Extras -> Help me with this), met een knop om het meteen terug te draaien. Bij een spell-keten staat erbij welke spell je dan mist. In het overzicht: "NIET NU" met de knop "Terugzetten". Ook de twee losse regels in Do this now (Wolfsbane-tip, mount-spell leren) zwijgen dan.
- `/mh classquest` zegt per keten of JIJ hem wegzette, en of de regel te zien is en waarom (niet).
- GEMETEN offline: losse proef met het echte kaartje en een nagemaakte client (Mage, Warlock, Shaman, een extra; elke class en race op dubbele sleutels), 0 fout; `fcq_check`: 1.120.149 gevallen, 0 fout. Overzicht en Do this now zijn alleen op syntax nagekeken. NIETS gezien in het spel. `/reload` is genoeg. Vertalingen de/fr/es/pt/ru van ons; class quests hebben geen Italiaans.

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — class-questkaartje toont de beloning GEBOUWD (Forever, alleen op main, na 6.3.0)
- Rob (Mage, via Sparring 01-01) dacht door het class-plaatje (een staf) dat hij een staf kreeg; het is een gewaad. Letterlijk: *"Ja, doe dat maar en geef me dan gelijk een tooltip. Dan weet ik of het de moeite waard is om te gaan halen."* Dit vervangt het class-plaatje van 22 nov. De rand in class-kleur blijft. De vorm is van de bouwchat.
- **Plaatje** = wat de quests geven die je nog moet doen. Meer dingen = kleine plaatjes naast elkaar (hoogstens 4). Een spell-keten toont de spell.
- **Tooltip**: bij één ding die van het spel zelf, met wat je draagt ernaast en MH's oordeel (ook "niet beter"). Bij meer dingen elk met zijn cijfers en het oordeel. Slepen en rechtsklikken werken door op het plaatje.
- **Zijketens** (Verigan-erts en -steen, Wolfsbane-steen, Items of Power) tonen waar ze voor zijn: 6953, 267369 en de toverstokken.
- **Zonder beloningsplaatje**: de briefjes van level 1 (geven niets), Bandarion Keep zodra wapen en schild binnen zijn. De extra "eerste mount" houdt zijn paard, zonder tooltip.
- Welke quest wat geeft: `docs/forever/CLASSQUEST_REWARDS_2027-01-01.md` (Wowhead Forever). 🔴 **NIET ZEKER: de negen Sunken Temple-quests (level 50)**: één van de drie, of alle drie? De tooltip zegt dat MH het niet weet. Weet iemand het uit het spel: `unsure` weghalen in `RW`.
- Overzicht en Do this now gebruiken geen class-plaatje (GEMETEN in de code), dus daar is niets veranderd.
- `/mh classquest` zegt per keten welk plaatje en waarom.
- GEMETEN offline: `fcq_check` 1,1 miljoen gevallen, 0 fout; en een losse proef met het echte kaartje en een nagemaakte client. NIET gezien in het spel. Niet gemeten: of het spel elk item meteen kent (de level 50-items staan niet in de lokale tabel); dan staat eerst het class-plaatje er en komt het goede zodra het spel het item stuurt. `/reload` is genoeg. Vertalingen de/fr/es/pt/ru van ons; class quests hebben geen Italiaans.

## ▶▶▶ 1 jan 2027 (Bouwchat 01-01) — lint [19] kent de nieuwe schrijfwijze van DBM (alleen gereedschap)
- DBM werd op 1 jan om 21:04 bijgewerkt en schrijft waarschuwingen nu als `mod:Warning({... spellId = N ...})` (GEMETEN in DBM-Core, `modules/objects/Warning.lua`). Onze controle kende alleen `mod:New...` en noemde 26 raidtips "nieuw en fout", terwijl er geen tip veranderd was.
- HERSTELD in `tools/tip_audit.py`: beide vormen tellen, en 1249017 is een extra proefnummer voor de nieuwe vorm. Geen tip en geen addon-code veranderd.

## ▶▶▶ 31 dec, einde van de dag (Bouwchat 31-12) — START HIER
- Rob is gestopt voor vandaag en is er morgen weer (via Sparring 31-12). Er loopt geen klus. Alles van 31 dec staat op main, na 6.3.0; geen release, geen tag en geen go daarvoor.
- **Gebouwd op 31 dec** (elk een eigen sectie hieronder): infobalk met quest-XP en rested, pijl vlak bij een trainer, goud per uur met AFK-pauze, pagina "Level 60, en nu?", nakijken of de routepijl gezet wordt.
- **Wacht op Robs test** (stappen in TESTLIJST, 31 dec; geen haast):
  1. `/mh gold`: verkopen, repareren, geld uit de post, en `/afk`.
  2. De trainerpijl: nog helemaal niet gezien in het spel.
  3. Een heel oude quest inleveren, daarna `/mh infobar why`. Staat er "different", dan is ons getal te hoog en moet het aangepast. Ook open: rested in beeld, de twee schakelaars, Midnight.
  4. De routepijl in een dungeon of delve, met `/mh arrow`.
  5. Level 60-pagina: Back bij stap 2, en de knop bij de tip.
- **Wacht op Robs mening**: bij goud per uur staan de kosten apart en verlagen ze het getal per uur niet. Is dat goed zo?
- **Niet opnieuw voorleggen**: een eigen CurseForge-pagina voor Forever (geparkeerd door Rob, 31 dec).

## ▶▶▶ 31 dec (Bouwchat 31-12) — infobalk: XP van klare quests + rested XP GEBOUWD (beide spellen, alleen op main, na 6.3.0)
- Wens van Rob (via Sparring 31-12, letterlijk): *"Kunnen we hierbij in dit stukje ook vested XP en XP wat we al qua questen klaar hebben bij optellen? Dan moet je ook rekening mee houden dat soms questen die wat ouder zijn, in waarde blijkbaar verminderen. Kan dat?"* ("vested" = rested, AFGELEID). Uitwerking: voorstel van Sparring, vorm van de bouwchat.
- **Op de balk**: "Level 14 65% +18%" met een lichter stuk op het lijntje; genoeg voor een level: "+35% = Level 15". Rested: blauw getal en blauw streepje, NIET opgeteld. Twee eigen schakelaars onder Infobalk (`mh_infoBarQuests`, `mh_infoBarRested`), standaard aan; alleen wie de infobalk aan heeft ziet het. Op het hoogste level niets.
- **Tooltip bij het level**: XP nu, elke klare quest met zijn XP (8 bij naam), samen, wat er dan nog nodig is, rested. Een quest zonder getal staat er als "nog geen getal" en telt niet mee.
- **Klaar** = `ReadyForTurnIn` of `IsComplete`, niet mislukt, niet verborgen, geen task. XP = `ns.QuestRewardXP` in InfoBar.lua (eerste return van `GetQuestLogRewardXP`); ForeverStuck gebruikt nu dezelfde.
- 🔴 **NIET GEMETEN: is dat getal al verlaagd voor een quest VER onder je level?** (3 levels lager: 875 beloofd, 875 gekregen, 31 dec.) Blizzards eigen questlog toont het zonder correctie (GEMETEN in hun bron), de documentatie zegt er niets over. MH meet het nu zelf: bij het inleveren zet hij naast elkaar wat het spel zei en wat je kreeg (`ns.db.questXPCheck`, laatste 10, onderaan `/mh infobar why`). Staat daar "different" bij een oude quest, dan is het getal te mooi en moet er iets bij: Sparring melden.
- `/mh infobar why`: per klare quest de XP, het questlevel en of hij meetelt.
- GEMETEN offline met de echte module en een nagemaakte client: 59 controles (beide spellen), 0 fout. **GEZIEN in Forever 31 dec** (Robs screenshots, nagerekend door Sparring): quest-XP, "= Level 15", tooltip en `/mh infobar why` kloppen. Nog niet gezien: rested, de twee schakelaars, Midnight. `/reload` is genoeg.
- Vertalingen de/fr/es/pt/it/ru zijn van ons; het woord voor rested is gemeten in de client (TUTORIAL_TITLE26).

## ▶▶▶ 31 dec (Bouwchat 31-12) — pijl vlak bij een trainer GEBOUWD (Forever, alleen op main, na 6.3.0)
- Aanleiding: Rob stuurde Sparring een screenshot met "fyi": hij staat naast Cain Firesong (Brill), de pijl zegt 12 m en wijst opzij. De opdracht is advies van Sparring, de vorm is van de bouwchat; geen uitspraak van Rob.
- **Route klaar bij target** (`EndIfGoalTargeted` in NativeArrow.lua): heb je de NPC van de route als target en sta je binnen `nearYards` van onze plek (20 yd, Winter Veil 25), dan stopt de pijl. Geldt voor class trainers, beroepstrainers, weapon masters, vendors, writs en Winter Veil. Het kruis boven een trainer blijft tot je praat. Een verborgen (secret) target doet niets.
- **Geen verzonnen richting** (`LooseYards`): is onze plek afgerond (x én y op stappen van 0,2 of 0,1), dan verdwijnen de pijl en de afstand zodra je dichterbij bent dan die afronding (stap in yards + 5). In Tirisfal is dat ongeveer 16 yd, in een stad minder. Er staat dan alleen de naam en "kijk om je heen". Niet plat op 20 yd, want Rob vond het op 8 nov vervelend dat de pijl op 15 m al weg was. Bij een precieze plek wijst hij door tot 5 yd.
- **Plekken**: van de 549 trainers in de twee lijsten kende MH er ongeveer 110 al op een andere plek, meestal preciezer. 117 rijen hebben nu die preciezere plek (107 class, 10 beroep); elk staat letterlijk in de geïnstalleerde Zygor Forever-gidsen (GEMETEN). De oude Wowhead-waarde staat in het commentaar van de rij. Cain is nu 61.97, 52.47.
- **NIET overgenomen**, want niet letterlijk in Zygor gevonden: 461, 3354, 3363, 4567, 5116, 5144, 5149, 5489, 5491, 5516, 244512, 246152, 251993, 252373, 252382.
- **Mogelijk later** (geen opdracht): in totaal hebben 346 trainers een Zygor-plek; de rest van die plekken is niet vergeleken of overgenomen.
- `/mh arrow` zegt nu of de plek afgerond is, of je target de goede NPC is, en welke route het laatst klaar was door je target.
- GEMETEN offline met de echte module en een nagemaakte client: 21 controles, 0 fout. NIET gezien in het spel. `/reload` is genoeg.

## ▶▶▶ 31 dec (Bouwchat 31-12) — goud per uur GEBOUWD (allebei de spellen, alleen op main, na 6.3.0)
- Rob, 31 dec via Sparring: *"en geef dat goud per uur maar door (ook voor midnight ?)"*. De vorm is van de bouwchat, niet Robs woorden. Geen go voor release of tag.
- Nieuw bestand `Modules/GoldRate.lua` in beide tocs, dus het spel **herstarten**. Open met `/mh gold`, de kaart bij Tools, of een klik op het goud in de infobalk. Uit tot Start. Per character bewaard (`ns.db.goldRateChars`); de klok telt alleen ingelogde tijd. Getal per uur vanaf 5 minuten.
- **Wat telt**: de client zegt alleen dát je geld verandert, niet waarom. MH kijkt daarom welk venster open is (of minder dan 2 seconden dicht). Post, ruil, bank, warband bank en guild bank = niet meegeteld. Veilinghuis: betalen is uitgeven, geld terug telt niet. Handelaar: verkoop telt, buyback gaat er weer af, een teruggebracht item gaat van de kosten af. Al het andere geld dat binnenkomt = verdiend.
- Kosten staan apart en verlagen het getal per uur niet. Spullen in je tas hebben geen waarde.
- `/mh gold why`: bedragen per soort, de laatste 12 wijzigingen met de reden, welke vensters MH open denkt, en welke van de vier spelfuncties hij volgt.
- GEMETEN: de namen van de gebeurtenissen in `blizzard_events_snapshot.json` (live, ptr, forever), en in Blizzards documentatie (tak live, niet Forever) het type `AccountBanker` (68) en `C_Bank.DepositMoney`/`WithdrawMoney`. Offline met de echte module en een nagemaakte client: 32 controles, 0 fout. NIET gezien in het spel. Vertalingen van ons.
- **NIET GEMETEN**: of het geld van post of ruil echt binnen 2 seconden na sluiten komt, en of `BuybackItem` en `ContainerRefundItemPurchase` in beide spellen bestaan (`why` zegt yes of no).
- **Eerste test** (31 dec, screenshot, via Sparring): 13s 47c per uur, 3s 2c verdiend in 0:13:27. Nagerekend door Sparring: klopt. Rob erbij: *"ik ben tussen door even van de pc geweest"*. De rest van de TESTLIJST is nog open.
- **AFK-pauze GEBOUWD** (31 dec; advies van Sparring, Rob vroeg er niet om). Zegt het spel dat je AFK bent, dan staat de klok stil en telt geld niet mee (het komt bij "niet meegeteld"). Terug = hij loopt vanzelf door. Zelf gestopt blijft gestopt. Bij Tijd staat dan "Pauze: je bent weg". De minuten vóór AFK tellen mee; dat staat in de tooltip. `/reload` is genoeg.
- GEMETEN in Blizzards API-documentatie (takken live, forever, forever_ptr): `UnitIsAFK` en `PLAYER_FLAGS_CHANGED` bestaan in beide spellen. `UnitIsAFK` is alleen geheim als het spel de chat afschermt (`SecretInChatMessagingLockdown`), niet in elk gevecht. Niet te lezen = de klok loopt door, en `/mh gold why` zegt dat. Offline nu 45 controles, 0 fout. De pauze is NIET gezien in het spel. Vertalingen van ons.

## ▶▶▶ 31 dec (Bouwchat 31-12) — pagina "Level 60, en nu?" GEBOUWD (Forever, alleen op main, na 6.3.0)
- Rob, 31 dec via Sparring: *"1 en 3 ja 2 en 4 moet ik nog testen 5 is gedaan 6 wacht nog even"* (3 = deze pagina). Vorm en volgorde zijn ons advies, niet Robs woorden.
- Nieuw bestand `Modules/ForeverLevel60.lua`, dus het spel **herstarten**. Vijfde pagina onder Characters (`l60`): acht stappen met waarom en een knop naar wat MH al had. Een chip alleen waar het te meten is (trainer, tas uit Hyjal, Onyxia-reeks, Reals, Journeyman Riding).
- Tip in Do this now op het hoogste level, per character, tot de pagina één keer open was (`ns.db.foreverL60Seen`). `/mh level60` zegt waarom de tip er wel of niet staat, `reset` zet hem terug, `test` toont hem ook onder 60.
- Eigen Hardcore-teksten (`_HC`, `_HCNOTE`). Niemand kan die nu zien: Hardcore opent 4 feb (VS).
- Onderzoek: `docs/forever/LEVEL60_A_2026-12-31.md` en `LEVEL60_B_2026-12-31.md`. Daarna een controleronde (Opus): 10 punten, verwerkt. De twee belangrijkste: In Demand geeft gold en geen Reals en vraagt vaste bazen, en een paar Hyjal-quests zijn elite.
- **"Guides say" in de tekst** = alleen gidsen, niet van Blizzard: Reals één keer per dag per baas, en de gratis eerste snelle mount na Journeyman Riding.
- **Teksten rechtgezet**: `FWIW_STATS_B` (Stamina 15 health per punt sinds 1 dec, de eerste 20 punten 1 per stuk), `FWIW_COINS_B` (Reals-gear meestal 50 tot 125), `FWIW_RANKS_B` (sommige hoogste rangen uit een boek), `FREP_HOW_MERCHANT` (You're Hired! 3000 en Special Deliveries 4000).
- GEMETEN offline met de echte module en een nagemaakte client: 25 controles, 0 fout. Deels gezien door Rob (31 dec, screenshots, Troll Mage level 13): de pagina, stap 1 tot 4 en de chatregel van `/mh level60 test`. Daarna ook stap 5 tot 8 en de tip in Do this now, Rob via Sparring: *"Ja, alles past er netjes op: 5 tot en met 8. De tip durusnow, die komt ook keurig erbij."* Niet apart genoemd, dus open: Back bij stap 2, en of de knop bij de tip de pagina opent en de tip dan weg is (TESTLIJST). Vertalingen van ons; Italiaans valt terug op Engels.
- **OPEN**: (1) `FWIW_RANKS_B` zegt dat een knop de oude rang houdt bij spells die mana kosten; bronnen spreken elkaar tegen, in het spel nakijken. (2) `FREP_HOW_HYJAL`: twee bronnen zeggen 250 reputatie per baas in Hyjal Summit, ook boven Friendly; niet verwerkt. (3) The Watchers (factie 2819) staat niet op de reputatiepagina. (4) Vertalingen: questnamen You're Hired! en Special Deliveries zijn overal Engels, want er is geen quest-id gevonden; pt "Em alta demanda" komt uit één van vier quests; niet nagekeken door een moedertaalspreker. `check_drift.py` leest `ForeverClassQuests_*` niet (die staan alleen in de Camelot-toc), dus na een Engelse correctie daar zelf nalopen.

## ▶▶▶ 31 dec (Bouwchat 31-12) — nakijken of het zetten van een routepijl lukt GEBOUWD (allebei de spellen, alleen op main, na 6.3.0)
- Rob, 31 dec via Master-PC MH: *"Moeten we die 7 plekken controleren die er nog niet het zetten van een routepijl lukt? Ik weet niet wat we erover afgesproken hebben, maar anders moeten we het oplossen als dat kan. En de mage aanpassing, daar ga ik voor jouw advies wat we daarmee moeten doen."*
- **GEMETEN in Blizzards API-documentatie** (Gethe/wow-ui-source, takken live, forever en forever_ptr 1.60.2.71567): `C_Map.SetUserWaypoint` geeft `wasSet` terug, op alle drie. De setters van `C_SuperTrack` geven niets terug; die lezen we terug. `HasRestrictions = true` staat op forever_ptr alleen op `SetSuperTrackedContent`, `SetSuperTrackedMapPin` en `SetSuperTrackedVignette`. MH gebruikt die drie niet. API_WATCH van 20 dec (#3) schreef dat onze setters beperkt zijn; dat staat niet in deze documentatie. Blizzards bericht zegt het algemener, dus **of het in een instance geweigerd wordt is NIET gemeten**.
- Alle 7 plekken gaan nu door `ns.PlaceBlizzardPin` en `ns.SuperTrackQuest` (Core.lua). Uitslag in `ns._mhPinState` / `ns._mhQuestTrackState`; echte weigeringen in de SavedVariables, `pinRefusals` (soort:kaart:instance, hooguit 40). Niet te lezen = onbekend, nooit "geweigerd".
- `SetBlizzardUserWaypoint` blijft `true` geven bij een geweigerde speld (tweede waarde "refused"): onze eigen pijl heeft de speld niet nodig, en de aanroepers stoppen anders de hele route.
- Erbij hersteld: bij een geweigerde speld volgt MH niet meer de oude speld die er nog ligt, en NativeArrow noemt die niet meer van ons. Anders kon het einde van een route een speld van de speler wissen (AFGELEID uit de code).
- GEMETEN offline met de echte code en een nagemaakte client: 27 controles, 0 fout. In het spel: buiten in Forever gezien door Rob (31 dec, screenshot). Midnight, dungeon en delve nog niet. `/reload` is genoeg.
- **OPEN**: Robs meting binnen (TESTLIJST 31 dec). Pas bij echte weigeringen een melding bij de knop bouwen.
- **Mage** (post 21 dec, live 22 dec, alleen meer schade): niets herschreven. GEMETEN: MH noemt geen schadegetal van deze spells. AFGELEID: "Arcane Missiles meer schade per seconde dan Frostbolt of Fireball" (level 8-13) klopt nog, want Arcane Missiles en Fireball gingen allebei 13% omhoog en Frostbolt niet. Wel opnieuw meten na de wijzigingen van januari: tot welk level dat advies geldt.
- **Eigen CurseForge-pagina voor Forever**: plan klaar in `docs/forever/CF_EIGEN_PAGINA_PLAN_2026-12-31.md`. Niets aangemaakt. **GEPARKEERD** door Rob, 31 dec via Sparring: *"Oké, we laten het idee voor een aparte Forever Download in CurseForge even op een lage pitch staan. Te veel dingen. Nee, dus dat doen we eventjes niet."* Niet opnieuw voorleggen tot Rob erover begint.

## ▶▶▶ 30 dec (Bouwchat 30-12) — enchantvenster vast aan het karakterscherm HERSTELD (Forever, alleen op main, na 6.3.0)
- Rob, 30 dec via Sparring, met foto: *"eerst nog een vraag, waarom is mijn enchant window los van mijn character scherm, zowel bij de orinele venster als de characterscale addon"* (gedicteerd; hij bedoelt CharacterScape). De vorm is advies van Sparring, niet Robs woorden.
- **Oorzaak, GEMETEN** (code, Robs SV en nagespeeld met de echte code): het venster zette zich naast CharacterFrame, en daarna zette de algemene plek-herinnering (`RestorePosition` in DialogPopup.lua, op elke OnShow) het terug op een vaste plek van het scherm. Dat gebeurt na één keer slepen.
- Nieuw: `frame._mhOwnPlace = true` vóór het registreren = geen plek bewaren of terugzetten; de grootte (Shift+scroll) wel. Robs oude plek wordt genegeerd. Slepen mag: MH bewaart de afstand tot de hoek rechtsboven van het karakterscherm (`dialogOffset`, ook per character) en rekent de schaal van beide vensters mee. `/mh windows reset` wist dat ook.
- `/mh enchant` heeft een regel "place:" die op het venster zelf leest waar het aan vastzit.
- **Hele soort nagelopen** (elke SetPoint op een ander venster in Modules/, naast de lijst van vensters met plek-herinnering). Zelfde fout mogelijk: alleen het curio-paneel naast Valeera (Midnight), en alleen als je de grootte sleept en uitlogt terwijl het open staat (AFGELEID, nooit gemeld). Het Codex-paneel kon het niet krijgen (niet te slepen). Beide hebben nu `_mhOwnPlace`. De andere (knoppen, dobbel-oordeel, tekst onder de verwijdervraag) hebben geen plek-herinnering.
- **Uit PAGES van WindowStack.lua gehaald.** GEMETEN offline: je karakterscherm openen sloot de MH-pagina die open stond, en het venster kreeg een Home-knop. In `7abe118` (27 nov) staat geen reden; de kop van het bestand zegt zelf dat kleine hulpjes er niet in horen.
- **Codex-paneel (Midnight) ook uit PAGES**, besluit van Sparring 30-12 (geen uitspraak van Rob). GEMETEN offline met de echte code: het openen van de Codex sloot een open MH-pagina en gaf het paneel een Home-knop; na de wijziging niet meer. Het opent alleen samen met Blizzards Codex-venster. Niet gezien in het spel.
- **Curio-paneel (Midnight): hulpje naast Valeera, pagina als het los opent**, besluit van Sparring 30-12 (geen uitspraak van Rob). Naast haar venster sluit het niets en heeft het geen Back of Home. Los (`/mh curios`, Tools, het zoekveld) blijft het een gewone pagina. Code: `frame._mhPageHelper` en `ns.MidnightPageRefresh` in WindowStack.lua. Sluit haar venster, dan gaat het paneel altijd mee dicht. `/mh windows` zet er "(helper now)" achter. GEMETEN offline met de echte code, ook de wissel los -> naast Valeera -> los. Niet gezien in het spel.
- GEMETEN offline: 28 controles, 0 fout, met drie schalen van het karakterscherm en de maat van CharacterScape (1040x618); de oude code faalt op dezelfde test. NIET gezien in het spel. `/reload` is genoeg.

## ▶▶▶ 30 dec (Bouwchat 30-12) — RELEASE 6.3.0 (tag v6.3.0, allebei de spellen)
- Robs go, via Sparring 30-12, letterlijk: *"go"* (vraag: "Mag de Bouwchat Midnight Helper 6.3.0 nu uitbrengen voor alle spelers, van Midnight en van Forever?"). Tag op adc6f4a, 22:25.
- **Staat op CurseForge en Wago, GEMETEN 30 dec** (CF-API 22:36; Wago-pagina `addons.wago.io/addons/midnighthelper/versions`): Midnight id 10750242 (12.0.7-12.1.7), Forever id 10750275 (1.60.1), allebei releaseType 1 en status 4. Actie-run 52843158008 groen, GitHub-release heeft beide zips. CurseForge toonde ze pas ongeveer 6 tot 8 minuten na de upload.
- Rob, 30 dec via Sparring, letterlijk: *"Maak de release sowieso maar klaar. Ik vertrouw erop dat dit allemaal goed gaat. Dat eat-knop hebben we al eerder geprobeerd, want we hebben het al eerder gehad. Dat werkt er samen ook goed met de scrolls voor de mages, dus dat gaat goed. De nieuwe mage-text moet natuurlijk nog die controle krijgen, en voor drie volg je advies. Ik neem  B."* Dat was klaarmaken.
- Klaar: versie 6.3.0 in beide tocs, `CHANGELOG_630_1` t/m `_11`, `RELEASE_NOTES.md` = `docs/CURSEFORGE_6.3.0.md`, `CHANGELOG.md`, `CURSEFORGE_DESCRIPTION.md` (Rob plakt die na de release).
- Vóór de tag gedaan: `/reload` in Forever (Rob: *"gedaan"*), gather-seed 196 plekken op 12 kaarten (21 regels erbij). `CURSEFORGE_DESCRIPTION.md` op de CurseForge-pagina plakken: gedaan (Rob, 31 dec via Sparring: *"5 is gedaan"*).
- **class_check gaf één keer 4 valse FOUT** (Warrior-scherm met Druid-toetsen). GEMETEN: `dump()` schreef altijd naar hetzelfde bestand (`class_check_dump.txt`); start een tweede controle terwijl de eerste nog schrijft, dan krijg je precies zulke gemengde schermen (nagebootst). Alleen: 12 van de 12 keer 0/0. Wie de tweede controle startte is niet gemeten. HERSTELD na de tag: elke run heeft een eigen bestand (met `--keep` nog de vaste naam). `panel_dump.py` schrijft nog wel naar een vaste naam: niet twee keer tegelijk draaien.
- Nieuwe bestanden sinds 6.2.0, dus een herstart in beide spellen. De proc-meting zit erin maar staat uit en staat niet in de notities.
- **Controleronde Mage + Rogue (Opus, 30 dec): 0 fout, 2 twijfels.** Spellnamen in alle clienttalen nagemeten in DB2 71619.
  - Twijfel 1, besluit van Sparring (geen uitspraak van Rob): zo laten. Subtlety opent bij ons met Garrote. Method (14 nov) en Icy Veins (alleen een zoekfragment) zeggen met een dagger altijd Ambush; Warcraft Tavern heeft voor allebei een build. Onze tekst past bij de Garrote-build.
  - Twijfel 2: of 1 punt in Dirty Deeds al genoeg is om Garrote van voren te doen, staat nergens. Onze tekst zegt 2 punten, dat is de veilige kant.
  - Het advies Arcane Missiles op 8-13 is AFGELEID uit gemeten cijfers (27-28 schade per seconde tegen 16,8 voor Frostbolt); geen gids noemt het, geen gids zegt dat het fout is.
- **Controleronde Hardcore (Opus, 30 dec; bron: Blizzards Hardcore-bericht, nr. 24319210): 5 fouten of gaten, allemaal hersteld in alle talen.**
  - PvP: er stond dat je alleen na /pvp vecht. Ook een NPC van de andere factie aanvallen zet PvP aan (`FWIW_PVP_B_HCNOTE`, `FWEEK_PVP_FMT_HC`).
  - Ritual of Doom (Warlock 60): nu "niet doen op Hardcore". GEMETEN: 1 van de 5 wordt geofferd. AFGELEID: dat dit daar definitief is.
  - Self-Found: "andere spelers kunnen je het boek verkopen" (Mage, Priest) en "geef healthstones aan vrienden" (Warlock) weg, want zo'n character kan niet handelen.
  - Legacy Points van andere realms werken niet op Hardcore (nieuw: `FWIW_LEGACY_B_HCNOTE`). Dungeonslot en Ankh/zaadjes duidelijker.
  - OPEN: `FDG_BAR_INFO_UMBRINOTH_HOW` zegt dat je een NPC tot leven wekt; of dat op Hardcore kan is onbekend. Hardcore gaat pas 4 feb (VS) open, dus niets hiervan is in het spel gezien.
  - Vertalingen van ons.

## ▶▶▶ 30 dec (Bouwchat 30-12) — quests om in te leveren in de korte versie van Do this now GEBOUWD (Forever, in 6.3.0)
- Aanleiding: Robs korte versie zei "All caught up", terwijl er 2 quests klaar waren om in te leveren in Orgrimmar, waar hij stond. Rob: *"Is dat slim om te wachten, of is dat misschien slim om het wel gelijk te doen?"* Besluit van Sparring: nu doen.
- "2 quests to turn in" (`FDNS_TURNIN_FMT`), alleen als de dichtstbijzijnde inleverplek op de kaart ligt waar je nu bent, en alleen op een vrije plek na de echte punten. Het getal is alle klare quests, net als in de lange zin. Het blijft een tip: het venster gaat er niet vanzelf door open. Geen dubbele telling in "+ nog N".
- Zonder QuestieDB, of als de plek van jou of de NPC onbekend is: niets, zoals eerst. `/mh donow check` zegt waarom de regel er wel of niet staat.
- GEMETEN offline met de echte code en een nagemaakte client: 106 controles in 7 talen, en de plaatskeuze apart. In het spel: Rob, 30 dec via Sparring: *"ja getest en het werkt"* (stappen: regel zien, muis erop, klik voor de pijl; hij noemde ze niet apart). Vertalingen van ons. `/reload` is genoeg.

## ▶▶▶ 30 dec (Bouwchat 30-12) — Rogue: eerste aanval na Stealth per richting GEBOUWD (Forever, in 6.3.0)
- Rob koos B (30 dec, zin hierboven). Uitwerking is het voorstel van de bouwchat.
- Assassination: vanaf 18 met een dagger Ambush, plus een regel dat Garrote beter is als de vijand lang leeft; zonder dagger, en op 14-17, Garrote. Combat: vanaf 26 Cheap Shot, plus een regel voor vijanden die niet verdoofd kunnen worden; daarvoor Garrote. Subtlety: Garrote, met vanaf 18 een regel over Ambush met een dagger.
- Code: `ORDER_OPENER.ROGUE` en `ORDER_EXTRA.ROGUE.situ` (`opener`, `notOpener`, `dagger`) in ForeverHowToPlay.lua. Er staat altijd maar één opener in de rij.
- GEMETEN offline: 360 schermen met en 360 zonder dagger, beide toetsenblokken, 0 fouten. NIET gezien in het spel. Vertalingen van ons.

## ▶▶▶ 30 dec (Bouwchat 30-12) — korte versie van Do this now GEBOUWD (Forever, zit in 6.3.0)
- Rob, 30 dec via Sparring: *"De grote was niet bedoeld over de knoppen die we hebben, want die knoppen die we hadden of hebben, zijn eigenlijk best wel goed. De grote ging om het 'Do This Now'-venstertje, want er staat best wel veel informatie op. Ja, ik hou het groot te zetten, maar dat neemt dan heel veel ruimte in beslag op mijn 'Do This Now'-window in Wow."* En op het voorstel: *"Ik volg jouw advies even op, jouw voorstel"* Opdracht: `C:/Users/RobHu/Tools/verhuizing/opdracht-donow-korte-stand-3012.md`.
- Staat standaard UIT. Aan: tandwieltje op het venster ("Korte versie"), Settings, Quiet helpers in het overzicht, of `/mh donow short on`. Alleen bestaande bestanden: `/reload` is genoeg.
- Ingeklapt: de 3 belangrijkste punten in een paar woorden met een icoon, in grotere letters. Muis erop = de hele zin. Klik = wat de knop van dat punt doet; een punt zonder knop licht niet op. "+ nog N" klapt alles open, "Minder tonen" klapt weer in. Upgrades met [Wear it] staan er altijd boven en tellen niet mee.
- Volgorde (keuze van MH, `KIND_PRIO` in ForeverDoNow.lua): talentpunt, trainer, reagents of munitie op (en een missende buff als het bufficoon uit staat), rijden, oude ranks, spell op geen balk, pet, class quest, wapenskills, buff, Legacy, kamp, scrolls, gereedschap. Tips staan altijd achter "+ nog N".
- Onderste regel: geld altijd. Vrije vakjes pas als er 5 of minder zijn (of je eigen tassen-waarschuwing, als die hoger staat), durability pas onder de waarschuwing (25%), reagents en munitie alleen als ze laag zijn, post alleen als er post is.
- `/mh donow check` zegt of de korte versie aan staat, welke punten in welke volgorde en wat er achter "+ nog N" zit.
- **Controleronde** (onafhankelijke lezer, Opus), verwerkt: (1) "Cast één keer: Summon Felsteed" stuurde je bij een klik naar de rijtrainer, die je dan juist niet nodig hebt; nu geen klik (ook de knop in het overzicht is weg); (2) "Leer: Summon Felsteed / Warhorse" kon je naar een oudere open class quest sturen; de klik gaat nu naar die quest zelf (`ForeverClassQuestGo(key)`), en dezelfde quest staat niet twee keer in de top 3; (3) een hunter zag "Pet: iets te leren" terwijl hij eerst naar de pet trainer moet; dat zegt de regel nu.
- GEMETEN offline met de echte code en een nagemaakte client: 85 controles in 7 talen, de 92 van de scrollknop opnieuw, en de quest-keuze voor Warlock en Paladin van beide facties. NIET gezien in het spel: letters, hoogte, iconen. Vertalingen van ons (Italiaans toont Engels). Geen go voor een release.
- **Scrollknop getest door Rob** (30 dec via Sparring): *"Je hebt net drie scrolls gedaan, de doemier van de knop, en dat werkte allemaal."* (gedicteerd; Sparring leest: "Ik heb net drie scrolls gedaan, door middel van de knop"). GEMETEN: de klik vertaalt, de knop is weg als de scrolls op zijn, en Comprehension 26 in `/mh scrolls` klopt met het skill-venster (26 / 60). Nog niet gemeten: of de tijdelijke +15 meetelt, en een te moeilijke scroll.

## ▶▶▶ 30 dec (Bouwchat 30-12) — scrollknop voor de Mage GEBOUWD (Forever, zit in 6.3.0)
- Rob, 30 dec via Sparring: *"Als mage zijnde heb ik Comprehended Scrolls en die kunnen we translator daarmee. Die scrolls heb ik. Kan een mage ook een knop krijgen waarmee hij ze automatisch kan aanklikken, net zoals food buffs en andere buffs die we hebben?"* Opdracht: `C:/Users/RobHu/Tools/verhuizing/opdracht-scrollknop-3012.md`.
- Op het bestaande icoon voor ontbrekende buffs, na je buffs en na het eten. Eén klik = Comprehend Scroll (1296017) op één onvertaalde scroll; daarna staat de volgende klaar. Alleen Mage, buiten gevecht, niet op een mount.
- Code: blok "The scroll button" in ForeverProfGuide.lua (kiezen, schakelaar, diagnose) en `scroll`-regels in MissingBuff.lua (`target-bag` / `target-slot`, zoals onze Disenchant-knop). Vlak voor de klik kijkt MH opnieuw in de tas (PreClick), zodat een verschoven scroll geen ander item raakt.
- Welke eerst: de scroll die het minst vaak mislukte, dan de makkelijkste, dan de volgorde in de tas. Na 3 mislukte klikken rust die soort 5 minuten.
- GEMETEN (DB2 1.60.1.71619): benodigde skill per scroll (1 / 15 / 50 / 175, alle 17), Comprehend Scroll richt op een item, de vier andere ids duren 5 seconden. AFGELEID: 1296017 start een van die vier. GEMETEN in het spel (Rob, 30 dec): `C_SkillInfo.GetSkillLineInfoByID(3012)` geeft het juiste getal. Is de skill niet te lezen, dan biedt MH alleen de scrolls aan die skill 1 vragen, en zegt `/mh scrolls` dat.
- Eigen schakelaar `FSCROLL_BTN_SW` (`ns.db.foreverScrollButton`), ook met rechtsklik. Standaard AAN is advies van Sparring, geen uitspraak van Rob.
- Do this now: de scroll-regel wijst naar het icoon als dat een scroll heeft (`FDONOW_COMP_ICON_FMT`). Zijn alle scrolls te moeilijk of staat de knop uit, dan staat de oude regel er nog; die noemt je skill niet.
- `/mh scrolls`: skill, aantallen, welke scroll, en anders waarom niet.
- Tekstgrootte Do this now: de uitleg bij het tandwieltje zegt nu dat Shift + muiswiel het venster groter of kleiner maakt (`FDONOW_GEAR_TIP`, keuze B van Sparring).
- GEMETEN offline met de echte code en een nagemaakte client: 92 controles in 7 talen, en de 43 van de eetknop opnieuw. In het spel getest door Rob, zie het blok hierboven. Vertalingen van ons. Geen go voor een release.
- **Controleronde** (onafhankelijke lezer, Opus): geen weg gevonden waarbij een klik iets anders raakt dan een onvertaalde scroll. Verwerkt: (1) de tijdelijke bonus op je skill telt mee (Scroll of Comprehension +15, spell 435563; Blizzards venster telt `rank + modifier`, GEMETEN; of de server hem voor een scroll meetelt is NIET gemeten); (2) een klik telt alleen als mislukt als er geen cast begon, dus weglopen of een schaap worden (warcraft.wiki.gg: de scroll blijft dan in je tas) laat de scroll niet rusten; (3) schuift het icoon door terwijl je de muisknop nog vasthoudt, dan doet loslaten niets (ook bij de eetknop); (4) de Do this now-regel telt alleen scrolls die je nu kunt vertalen; (5) teksten: "Shift + muiswiel" in plaats van "Shift+scroll", en een Spaanse zin.
## ▶▶▶ 30 dec (Bouwchat 30-12) — eetknop GEBOUWD, en twee punten in de Mage-tekst (Forever, zit in 6.3.0)
**Eetknop**
- Rob, 30 dec via Sparring: *"Ik zie inderdaad dat ik in de to-do list dat kan eten, die Food Buff, maar eigenlijk (en misschien komt het dat ik een heel groot scherm heb) staat dat er best wel klein op. Is het niet handiger om dan een knop te maken met de mogelijkheid om die knop ook uit te schakelen, net zoals we eigenlijk met alle andere dingen doen?"* De tip in Do this now heeft hij dus gezien.
- Geen nieuwe knop: het eten komt op het grote icoon voor ontbrekende buffs (`MissingBuff.lua`), altijd als laatste, na je eigen buffs. Klik = eten. De keuze komt uit dezelfde functie als de tip (`Decide` in ForeverFoodXP.lua).
- Eigen schakelaar "Eten voor extra XP" (`FFOOD_BTN_SW`, `ns.db.foreverFoodButton`) in Settings en met rechtsklik op het icoon. Uit = alleen het eten weg; de tip blijft. Staat standaard AAN: advies van Sparring, geen uitspraak van Rob. Staat het bufficoon zelf uit, dan is er ook geen eetknop.
- Weg zodra je eet, en ook op een mount, in een vlucht, in een gevecht en als je dood bent.
- `/mh food` zegt nu ook of de knop er staat (groot of klein) en waarom niet.
- GEMETEN offline met de echte code en een nagemaakte client: 43 controles in 7 talen (volgorde, klikgegevens, rechtsklik, schakelaar, elke reden om weg te blijven). Rob zag de knop in het spel en de klik werkte (30 dec, waarschijnlijk de versie van vóór bf50e61); slepen en de schakelaar nog niet. AFGELEID: geen flikkeren tussen eten en Well Fed; klik je tijdens het lopen, dan geeft het spel zelf een melding.
**Tekstgrootte van Do this now**
- GEMETEN in de code: Shift + muiswiel op het venster maakt het 0,6 tot 2 keer zo groot, en MH onthoudt dat. Sinds de scrollknop-commit staat dat ook in de uitleg van het tandwieltje.
**Mage-tekst** (Robs vaste ja voor bevestigde fouten; hij koos dit niet zelf)
- Level 1-3 zonder richting of met Frost: de pagina noemt nu alleen "Fireball (1)", niet meer twee spells op toets 1 (`OneSpellPerKey` in ForeverHowToPlay.lua). Daarna in dezelfde regel "than Frostbolt or Fireball" in plaats van "than those two". GEMETEN offline in 8 talen, met de echte spellnamen.
- Arcane stap 4 is nu Arcane Missiles als vaste stap, net als in de rij; licht Missile Barrage op, dan meteen.
- De rijen zelf zijn niet veranderd (3840 toestanden). class_check 0/0; de checker kent Missile Barrage nu als passief talent.
- Nog zo: in de losse uitleg per richting staan op level 1-3 bij Fire nog steeds Frostbolt en Fireball allebei op toets 1. Die uitleg geldt pas vanaf level 10.
**Controleronde** (onafhankelijke lezer, Opus): feiten in de eetteksten en de Mage-tekst kloppen (GEMETEN in DB2 1.60.1.71619), vertalingen goed. Twee randgevallen in de knop gevonden en opgelost: het icoon verslepen kon het eten opeten (nu eet je pas bij het loslaten van de muisknop, `useOnKeyDown` = false), en Shift, Ctrl of Alt + rechtsklik at ook (`*type2`). Dat slepen nu nooit meer eet, is AFGELEID uit Blizzards code; staat in de testlijst. Bij een steen of olie voor je wapen bestaat datzelfde sleep-risico al langer; niet aangeraakt.
- Vertalingen van ons. Geen go voor een release.

## ▶▶▶ 30 dec (Bouwchat 30-12) — Mage op laag level: Arcane Missiles is nu stap 2 (Forever, zit in 6.3.0)
- Opdracht van Sparring 30-12, onder Robs vaste ja voor bevestigde fouten. Rob koos deze uitwerking niet zelf. Aanleiding, Rob letterlijk (Frost-mage, rond level 10): *"Dan zegt hij Frostbolt en daarna Fireblast, maar ik merk, wanneer ik gewoon Frostbolt doe, daarna gelijk Fireball schiet en als derde Arcane Missile, dat dat veel sneller gaat."*
- De rij: level 8 en 9 (elke richting) en Frost 10 t/m 13 = Frostbolt > Arcane Missiles > Fire Blast. Fire 10 en 11 = Fireball > Arcane Missiles > Fire Blast. Zonder richting volgt de rij Frost, dus daar ook 10 t/m 13.
- Hoe: de class-tekst zegt level 8 t/m 11 (Frost: t/m 13), Fire zegt 8 t/m 11 en Frost 8 t/m 13 (8 talen, vertalingen van ons). De rij leest die teksten; `ORDER_UNTIL` in ForeverHowToPlay.lua haalt de stap boven level 13 (Frost) en 11 (Fire) weer weg.
- GEMETEN (rondes A en B, tooltips en DB2 1.60.1.71619): Arcane Missiles rank 1 = 3x27 in 3 s, 85 mana; Frostbolt rank 2 = 29 in 1,8 s, 35 mana; Fireball rank 2 = 36 + DoT in 2 s, 45 mana. AFGELEID (twee rekenmodellen): 2 tot 4 seconden sneller per vijand.
- GEMETEN offline met de echte code: 3840 toestanden (level 1-60, drie richtingen en geen richting, met en zonder talenten, wand en trainerbezoek, beide toetsenblokken). Alleen de bedoelde levels veranderden; de rij voor meer vijanden, Keep on en de losse regels zijn gelijk. class_check: 0 FOUT, 0 NAKIJKEN (twee uitzonderingen erbij, omdat de tekst "level 8 to 13" zegt en niet "from"). NIET gezien in het spel.
- Controleronde (onafhankelijke lezer, Opus): geen fouten in de feiten, vertalingen of code. Twee leespunten verwerkt: de levels in de class-tekst en de richtingteksten zijn nu gelijk aan de rij. AFGELEID: per punt schade is Arcane Missiles niet duurder in mana, per cast en per seconde wel.
- Niet gemeten en dus niet beloofd: hoeveel je van Arcane Missiles verliest als je geraakt wordt.
- Punt 1 en 3 zijn later op 30 dec GEBOUWD, zie het blok hierboven; punt 2 blijft zo. Toen nagekeken: (1) level 1-3 met richting Frost: de pagina zegt "Frostbolt (1) or Fireball (1)", twee keer dezelfde toets; de rij zelf is goed (alleen Fireball). (2) Frost vanaf 26 zonder het talent Ice Lance: Cone of Cold is stap 2 tegen één vijand; dat is op 4 dec bewust zo gelaten (`skipNeeds`). (3) De Arcane-tekst noemt Arcane Missiles alleen bij Missile Barrage, terwijl de rij hem vanaf level 10 altijd als stap toont.

## ▶▶▶ 30 dec (Bouwchat 30-12) — proc-teken: ALLEEN EEN METING gebouwd (Forever, alleen op main), wacht op Robs test en keuze
- Rob, 30 dec via Sparring: *"Ja, de twee en daarna één."* Dit is de tweede klus: eerst meten, niets voor spelers. Idee gezien in MageKit; geen code of gegevens overgenomen.
- Nieuw bestand `Modules/ForeverProcProbe.lua` (Camelot-toc, dus een herstart). `/mh proctest on|off|clear`, zonder woord = verslag. Staat bij iedereen UIT. Schrijft `ns.db.procProbe[class]`.
- **A. Laat Forever een proc zelf zien?**
  - GEMETEN in Forevers eigen schermcode: de code voor plaatjes naast je poppetje en voor een gloed om de knop is er. GEMETEN: de tabel die ze aanstuurt (`SpellActivationOverlay`) geeft bij wago een fout voor vier Forever-builds, terwijl hij voor retail en 5.5.4 wel komt. AFGELEID: waarschijnlijk zie je geen plaatje en geen gloed. De meting luistert mee.
  - GEMETEN: Blizzards **Cooldown Manager** zit in Forever en volgt bij alle 9 classes procs (`CooldownSetSpell`, 607 rijen; soort 2 = buffs, vlag 2 = standaard verborgen). Standaard zichtbaar zijn onder meer: Mage Heating Up, Missile Barrage, Clearcasting, Fingers of Frost; Druid Clearcasting, Nature's Grace, Eclipse; Warlock Nightfall; Warrior Bloodthrill, Enrage, Flurry; Priest Holy Purpose, Spirit Tap; Rogue Remorseless; Paladin Infusion of Light, Vengeance, Redoubt; Shaman Clearcasting, Maelstrom Weapon, Flurry; Hunter Quick Shots, Expose Prey, Rapid Killing. Warlock Decimation staat erin maar standaard verborgen. Boot Knife (Rogue) en Resourcefulness (Hunter) staan er niet in.
  - GEMETEN: de instelling `cooldownViewerEnabled` staat op 1 in de twee bewaarde instellingenbestanden op Robs pc. NIET GEMETEN: of hij voor iedereen standaard aan staat, en hoe het er in het spel uitziet.
- **B. Kan de AuraContainer een eigen buff tonen, met tijd, ook in een gevecht?** GEMETEN in Forevers code: filteren op spell-id mag altijd voor nuttige buffs op jezelf (`Blizzard_AuraContainerUtil.lua`, `CanApplyIdentityCandidateFilters`), en een vakje heeft `SetIcon` en `SetDurationText`. Of het in een gevecht echt blijft staan: alleen Robs ogen, MH kan het niet lezen.
- **C. Procs per class:** buff-id's in `WATCH` in ForeverProcProbe.lua (DB2 1.60.1.71619). Vroegste levels via de talentboom (AFGELEID uit de rij): 10 Spirit Tap, Remorseless, Redoubt, Quick Shots; 15 Missile Barrage, Clearcasting (Mage), Elemental Devastation; 20 Elemental Focus, Rapid Killing, Enrage; 25 Heating Up, Nightfall, Infusion of Light, Holy Purpose; 30 Fingers of Frost, Nature's Grace, Eclipse, Bloodthrill, Expose Prey; 35 Maelstrom Weapon. De Druid leert Omen of Clarity op 20 bij de trainer, zonder talent. Alleen gezocht via talenten en Blizzards lijst: procs die alleen de server kent, kunnen ontbreken.
- GEMETEN offline met een nagemaakte client: 9 classes, aan/uit, in en buiten een gevecht, geheime en lege waarden. Een echte AuraContainer kan dat niet nadoen. NIET gezien in het spel.

## ▶▶▶ 30 dec (Bouwchat 30-12) — tip "eet iets, dan geven kills meer XP" GEBOUWD (Forever, zit in 6.3.0)
- Rob, 30 dec via Sparring: *"Ja, de twee en daarna één."* Idee gezien in MageKit; geen code of gegevens overgenomen. Geen go voor een release.
- Nieuw bestand `Modules/ForeverFoodXP.lua` (Camelot-toc, dus een herstart van het spel). Een tip in Do this now, geen to-do: hij opent het venster nooit zelf, want de buff is elke 15 minuten op.
- GEMETEN (Forever DB2 1.60.1.71619): 108 van onze 126 soorten eten beloven 5% meer XP van kills, 18 niet (`xp = false` in ForeverReadyBoardData.lua). Vier gerechten met clams ontbraken in de lijst en staan er nu in (5525, 5526, 16766, 250081). Alle Well Fed-buffs van dat eten duren 15 minuten. Getoverd eten van een mage belooft niets.
- AFGELEID: de XP-buff zelf (1243969) heeft het kenmerk "verborgen", dus een addon ziet hem waarschijnlijk niet. De tip kijkt daarom naar de zichtbare etensbuffs. `/mh food` meldt de verborgen buff apart.
- Stil bij: gevecht, dungeon of raid, dood, hoogste level, XP uitgezet, al een etensbuff, bezig met eten of drinken, geen passend eten in de tassen, of één buff die de client niet laat lezen.
- Keuze van het eten: het beste van je level. Een Warrior of Rogue krijgt liever geen casterseten genoemd, een Mage, Priest of Warlock liever geen vechterseten.
- GEMETEN offline: 24 gevallen en de tekst in 9 talen (Italiaans valt terug op Engels, zoals bij de slaapzak). NIET gezien in het spel. Vertalingen van ons.

## ▶▶▶ 30 dec (Bouwchat 30-12) — oude kaart "Get ready for Season 2" kleiner GEMAAKT (Midnight, zit in 6.3.0)
- Besluit van Sparring 30-12 (keuze C), geen uitspraak van Rob. Geen go voor een release.
- Zolang Season 2 loopt heet de kaart "Season 2: still to unlock" (`ST_SEASON_HEADER`) en staan er alleen twee regels op die het spel zelf afvinkt: quest 92895 en quest 97454. "Unlock the Coiled Isle" en "Level & gear your alts" staan daar niet meer.
- Code: eigen lijst `SEASON_TRANSITION.season` (SeasonTransitionData.lua). Fase "prep" en "closing" tonen hetzelfde als eerst.
- Weg als beide af zijn, en als Season 2 voorbij is (zelfde poort als de Season 3-kaart, `season3Gate`). Weggeklikt blijft weggeklikt.
- Level: 97454 is GEMETEN level 90, dus die regel staat er pas vanaf level 90. Voor 92895 geeft geen bron een level; die regel heeft geen grens.
- GEMETEN offline met de echte Home-code en een nagemaakte client: 9 talen, alles af, level 80, weggeklikt, delve-seizoen 3, volgende patch, prep en closing. NIET gezien in het spel. Vertalingen van de kop zijn van ons.
- Diagnose: `/mh season` zegt of deze kaart er staat, en waarom niet.

## ▶▶▶ 30 dec (Bouwchat 30-12) — uitleg over raidbuit GEBOUWD (Forever, zit in 6.3.0)
- What is what, groep Dungeons: "Your first raid: how does the loot work?" (`FWIW_RAIDLOOT_*`, onderwerp `RAIDLOOT` in ForeverOverview.lua). Geen go voor een release.
- Inhoud: Group Loot, Master Loot, SR, HR, MS > OS, +1, wat je vooraf vraagt, korte tijd ruilen. Twee onafhankelijke rondes (A en B).
- GEMETEN: de namen van de verdeelmanieren en knoppen per taal (GlobalStrings 1.60.1.71619); Loot Method in het menu van je eigen portret (Blizzards UI-code, tak forever, via ronde B); de ruiltekst van de client.
- Uit bronnen, niet gemeten: SR en HR (gidsen en spelers in Forever). MS > OS is AFGELEID uit algemeen WoW-gebruik; +1 komt uit één Forever-oproep. Daarom staat er "usually" bij die twee.
- Bewust weggelaten:
  - GDKP: geen geschreven bericht van Blizzard over Forever gevonden. Wel een gesproken antwoord van een ontwikkelaar (17 sep) via andere sites. Pas noemen als Blizzard het zelf opschrijft.
  - "2 uur ruilen": alleen gidsen, een addon en spelers zeggen dat voor Forever. De tekst zegt "a short time".
  - Welke manier standaard aan staat, en wie wanneer niet op Need mag: onbekend.
  - Spelers melden (15-28 dec) dat de leider niemand als Master Looter kan aanwijzen. Niet door ons gezien.
- GEMETEN offline: de tekst komt in 7 talen en esMX uit de eigen taal, met de laadvolgorde van de Forever-toc. NIET gezien in het spel. Vertalingen van ons.

## ▶▶▶ 30 dec (Bouwchat 30-12) — kaart "Voor Season 3 begint" GEBOUWD (Midnight, zit in 6.3.0)
- Kaart op This Week, na "Your week". Laat zien wat na Season 2 weg is, met een vinkje bij wat je hebt. Inklapbaar en weg te klikken, geen pop-up. Geen go voor een release.
- Bron: Blizzard, nieuws 24315651. Er staat GEEN einddatum in, dus geen aftelklok. Niet zelf invullen.
- Code: `ns.SEASON3_CARD` (SeasonTransitionData.lua), `ns.GetSeason3Card` (SeasonTransition.lua), blok in HomeDashboard.lua. Teksten `S3CARD_*`.
- Alle achievement-nummers GEMETEN in de client (Achievement DB2, 12.1.7.71586). Naam en beloning komen in het spel uit de client zelf, dus in de taal van de speler.
- Een reeks (Mythic+ rating, raid, PvP-rang, Mist) is één regel: de volgende stap die je nog niet hebt.
- Solo-stand: geen Mythic+, raid, PvP en geen teleport-regel. Alleen op het hoogste level.
- Stopt vanzelf: client 12.2 of hoger, of delve-seizoen hoger dan 2. AFGELEID: dat het delve-nummer precies bij de seizoenswissel omgaat, heeft niemand gezien.
- Bewust weggelaten: titels voor de top-procenten, Serpent Scion (62872), "Sssensational!" (het artikel is daar niet duidelijk), 63334 en 64039 (al voorbij).
- GEMETEN offline met de echte Home-code en een nagemaakte client: verschijnt, blijft weg bij te laag level, weggeklikt, alles af, volgende patch, delve-seizoen 3; teksten in 9 talen. NIET gezien in het spel. Vertalingen van ons.
- Diagnose: `/mh season` (onderaan); terughalen: `/mh season show`.
- De oude kaart "Get ready for Season 2" kon nog verschijnen terwijl Season 2 al loopt. Opgelost op 30 dec, zie het blok hierover bovenaan.

## ▶▶▶ 30 dec (Bouwchat 30-12) — Hardcore stap 3 GEBOUWD: Self-Found (Forever, zit in 6.3.0)
- Hiermee zijn de drie stappen van Hardcore gebouwd. Geen go voor een release.
- Wat Self-Found is, GEMETEN in de teksten van de client (SELF_FOUND_TOOLTIP_INFO, 1.60.1.71619): niet ruilen met spelers, geen post van of naar spelers, geen auction house; de guild bank is ook dicht. Je kiest het bij het maken van je character en kunt het later alleen uitzetten.
- Daarom vraagt `ns.IsSelfFound()` (Core.lua) het elke keer opnieuw: een ja wordt NIET onthouden, anders dan bij `ns.IsHardcore()`.
- Anders bij Self-Found: 21 teksten per taal met `<KEY>_SF` (class quests, Now, What is what, brieven, stad) noemen geen auction house of andere spelers meer als bron; 2 stukjes class-tekst (Rogue, Druid; `ns.FOREVER_SELFFOUND_TEXTS`); geen Auctionator-prijs bij de skill-up-hulp; geen "je andere character heeft dit". `ns:L` kijkt eerst naar `_SF`, dan `_HC`. Heeft enUS zo'n sleutel, dan moeten alle talen hem hebben.
- `ForeverChars.lua` bewaart per character of het Self-Found is. Een alt met een beroep die Self-Found is, telt niet mee als iemand die je iets kan sturen (`AltProfTip.lua`). Dat geldt ook op je gewone characters, maar alleen als je zo'n alt hebt.
- Bewust gelijk gebleven: de kaart over de brievenbus (post van NPC's is onbekend), de zoeker naar het auction house (het gebouw staat er; de regel eronder zegt dat jij het niet kunt gebruiken).
- GEMETEN offline (Rogue, Druid, Paladin x 8 talen): zonder Self-Found zijn alle teksten gelijk aan zonder de Hardcore-bestanden; mét Self-Found blijven de toetsen gelijk en staat er in de nagelopen teksten geen auction house meer als bron. Syntax goed, drift 0, class_check 0/0. NIET gezien in het spel. Vertalingen van ons; de naam per taal is gemeten.
- Diagnose: `/mh hardcore`; nadoen tot `/reload`: `/mh hardcore test self`.

## ▶▶▶ 30 dec (Bouwchat 30-12) — Hardcore stap 2 GEBOUWD: terugkomen uit de dood + oude toetsen opruimen (Forever, zit in 6.3.0)
- Vier besluiten van Sparring 30-12 (geen uitspraken van Rob): geen venster na je dood; de Hearthstone-regel bij de Paladin; "Train all" meenemen; Gift of the Wild weglaten. Geen go voor een release.
- 🔴 GEVONDEN door Sparrings vraag, bevestigd in de code: na stap 1 bleef Divine Intervention staan bij een Paladin die het blok al had. `RefreshExisting` (ForeverBlock.lua) kijkt alleen naar toetsen die nog in de lijst staan. Twee vormen: de macro "MH F3" / "MH CTRL-R", en (met maar één bekende spell op die toets) de gewone spell-knop.
- OPGELOST (`Sweep`, ForeverHardcore.lua): alleen op een echte Hardcore-server, nooit in gevecht (dan erna), en alleen dingen van MH. Macro's met MH's bloknaam: bij elke login en elke macro-wijziging. De gewone knop: één keer per character, alleen op een plek van het geplaatste blok waar MH's eigen lijst die spell had, nooit op blok D (`ns.db.foreverHcButtons`). Eigen macro's van de speler blijven staan, ook met Divine Intervention erin. Haalt MH iets weg, dan zegt de chat welke spell.
- Zonder toets, leeradvies, kant-en-klare macro en klik-heal: Rebirth, Revive, Resurrection, Ancestral Spirit, Redemption, Divine Intervention, Create Soulstone; Reincarnation geen leeradvies en geen Ankh. "Train all" slaat ze over en noemt ze in de tooltip. Blizzard noemt Reincarnation en Soulstone bij naam; de rest is AFGELEID uit "no spell or ability". Revive Pet (Hunter) is niet aangeraakt: daar is niets over bekend.
- Teksten: 15 stukjes class-tekst erbij per taal (nu 20 x 8 talen). `_HC`-teksten voor doodgaan, Five things, PvP van de week en de reputatie van een battleground. NIEUW: `<KEY>_HCNOTE` in `ns:L` = een korte regel BOVEN de gewone tekst (reagentia, durability, raids, PvP). Heeft enUS zo'n sleutel, dan moeten alle talen hem hebben, anders ziet een Duitser Engels. Vertalingen van ons.
- GEMETEN offline (6 classes x 8 talen x 2 indelingen): op een gewone server is alles gelijk aan zonder de Hardcore-bestanden, en de opruimer doet daar niets. Opruimen nagespeeld met 4 classes: in gevecht niets, erna alleen MH's macro's en knop, een tweede keer verandert niets. Syntax goed, drift 0, class_check 0/0. "Train all", de klik-heals en de kant-en-klare macro's zijn NIET nagespeeld, alleen de code en de syntax. NIET gezien in het spel; kan pas echt op een Hardcore-server.
- Onbekend: of een ander met een res-spell een dode NPC mag wekken (tip Barrow Deeps, `FDG_BAR_INFO_UMBRINOTH_HOW`). Daarom staat er "brengt geen dode vriend terug", en je kunt de spells zelf nog kopen.
- Self-Found (stap 3) staat hierboven. De classquest voor Redemption is niet veranderd.

## ▶▶▶ 30 dec (Bouwchat 30-12) — Hardcore stap 1 GEBOUWD: herkenning, Paladin, doodvenster (Forever, zit in 6.3.0)
- Opdracht van Sparring 30-12; Rob: *"Ga je gaan in beide gevallen?"* (gedicteerd; Sparring leest "ga je gang in beide gevallen"). Volledige opdracht: `C:/Users/RobHu/Tools/verhuizing/opdracht-hardcore-seizoen3-raidbuit-3012.md`. Hardcore gaat live op 5 feb 2027 om 00:00. Geen go voor een release.
- 🔁 Twee NIEUWE bestanden: het spel moet opnieuw starten. Tot dan werkt alles gewoon als altijd.
- Herkennen: `ns.IsHardcore()` en `ns.IsSelfFound()` in Core.lua vragen het aan het spel (`C_GameRules.IsHardcoreActive`, `C_PlayerInfo.IsSelfFoundActive`). Een ja wordt onthouden, een nee niet: of het antwoord bij het laden al klopt, is NIET gemeten.
- Op Hardcore anders (`Modules/ForeverHardcore.lua`): Divine Intervention en Redemption hebben geen toets (F3; 12x4 Ctrl-R), geen leeradvies in "New at your trainer" en geen reagens-regel; de Paladin-uitleg zegt het in 8 talen (`ForeverHardcoreTexts.lua`, 5 stukjes per taal); het venster na je dood blijft weg. Een tekst met `<KEY>_HC` wint daar vanzelf (`ns:L`).
- GEMETEN offline, 8 talen x 2 indelingen: op een gewone server zijn alle toetsen en class-teksten gelijk aan die zonder de Hardcore-bestanden; op Hardcore verandert alleen de Paladin. Syntax goed, class_check 0 FOUT / 0 NAKIJKEN, drift 0. In het spel niet gezien.
- Het woord "Hardcore" is per taal gemeten (GlobalStrings 1.60.1.71619): frFR Extrême, esMX Extremo, ruRU героический режим, verder Hardcore. Vertalingen van ons.
- Diagnose: `/mh hardcore`; nadoen tot `/reload`: `/mh hardcore test` (raakt je eigen toetsen niet aan). Nieuwe lint-controle [38]: verandert een class-tekst, dan zegt de lint welke Hardcore-regel mee moet.
- AFGELEID, niet gezegd door Blizzard: dat Divine Intervention daar als een echte dood telt.
- Stap 2 en 3 staan hierboven.
- Meegenomen: ontbrekende spatie in de Nederlandse Paladin-tekst ("**healer**houdt").

## ▶▶▶ 30 dec (Bouwchat 30-12) — Druid en Rogue: de kleine punten uit de controleronde (Forever, zit in 6.3.0)
- Besluit van Sparring 30-12, geen uitspraak van Rob. Alleen wat beide rondes bevestigen. Geen go voor een release. `/reload` is genoeg.
- Dirty Deeds: MH zegt nu pas bij 2 van de 2 punten dat Garrote van voren werkt (`ns.ForeverTalentPoints`, ForeverTalentNext.lua; `points` in de Garrote-regel, ForeverHowToPlay.lua). Eerst was 1 punt genoeg, want beide punten hebben hetzelfde nummer. Kan MH de punten niet lezen, dan staat er "van achteren, met beide punten ook van voren". Dat 1 punt niet genoeg is, is NIET gemeten: dit is de veilige zin.
- Mana: bij "Een buff geven vanuit Bear, Cat of Travel Form" staat nu dat teruggaan opnieuw mana kost (GEMETEN: 55% van je basis-mana voor Bear en Cat, 20% voor Travel).
- MH Smart Buff: de uitleg zegt nu wat hij bij een Druid in een dierenvorm doet.
- "Icy Veins: always open with Garrote" is weg uit How you play (Subtlety): niet na te kijken (403). "Heeft geen dolk nodig" bleef staan. De opener zelf is niet veranderd.
- WEGGELATEN: Gift of the Wild "alleen je eigen groep". Dat een vriend buiten je groep niets krijgt, is alleen door ronde B afgeleid.
- Offline: syntax goed, class_check 0 FOUT en 0 NAKIJKEN, drift 0. In het spel niet gezien. Vertalingen van ons.

## ▶▶▶ 30 dec (Bouwchat 30-12) — Controleronde Druid en Rogue: twee fouten hersteld (Forever, zit in 6.3.0)
- Opdracht van Sparring 30-12, op Robs bericht: *"Ik ga nu vooral even lekker spelen [...] Dus kijk maar wat je kan doen op de achtergrond"*. Alleen wat na 6.2.0 nieuw was of nog geen ronde had. Twee blinde rondes, allebei op Opus: `docs/forever/DRUID_ROGUE_RONDE_A_2026-12-30.md` en `..._RONDE_B_2026-12-30.md`. Geen go voor een release.
- HERSTELD 1, volgorde van de kat in "Order now": Rake stond achter Claw. Beide rondes, de gidsen en MH's eigen stappen zeggen: eerst Rake. Nu: Prowl, Ravage, Rake, Shred, Claw, Rip; van 24 tot 31 Prowl, Shred, Rake, Claw, Rip (`ORDER_FIRST`, ForeverHowToPlay.lua).
- HERSTELD 2, Feral Charge: MH zei dat de vijand 4 seconden niet kan casten. GEMETEN (DB2 1.60.1.71619): hij staat 4 seconden vast en de spell waar hij mee bezig is stopt; een silence zit er niet in. Bij de beer staat er nu ook 5 Rage; bij de kat: gratis, houdt niets vast, stopt geen spell, cooldown 30 seconden.
- `/reload` is genoeg. Offline: class_check 0 FOUT, 0 NAKIJKEN over 3240 schermen; in elke kat-rij met Rake staat hij vóór Claw. In het spel nog niet gezien. Vertalingen van ons.
- KLOPT volgens beide rondes: Ravage tegen Shred, de opener, Pounce, de levels, Garrote uit Stealth van achteren, Ambush en Cheap Shot. De uitleg over buffen vanuit een diervorm klopt met de code.
- Keuzes uit deze ronde:
  - (Rob koos B op 30 dec, gebouwd, zie bovenaan) Garrote als vaste knop na Stealth (Rob zei daar 28 dec "ja" op). Assassination met dagger vanaf 18: Ambush voor gewone vijanden, Garrote als hij lang leeft. Combat vanaf 26: Cheap Shot. Subtlety: de gidsen verschillen.
  - (gebouwd als veilige zin, zie het blok hierboven) Dirty Deeds: is 1 punt genoeg voor Garrote van voren? De tooltip noemt geen aantal, rankedboost zegt 2. MH zegt het waarschijnlijk al bij 1 punt (AFGELEID). Meten: Rogue met precies 1 punt, voor de vijand staan, Garrote.
  - (gebouwd, behalve Gift of the Wild) Aanvullingen, geen fouten: teruggaan in je vorm kost mana; Gift of the Wild (vanaf 50) buft in een groep alleen je groep; bij Smart Buff ontbreekt dat de Druid uit zijn vorm gaat en met nog een druk terug.
- NIET GEVONDEN: een Forever-bron voor de levelgrens van buffs (level + 10). Icy Veins en Mobalytics gaven 403; het citaat "Icy Veins: always open with Garrote" is dus niet nagekeken.

## ▶▶▶ 30 dec (Bouwchat 30-12) — Reservekopie van toetsen en macro's: stap 2 GEBOUWD (Midnight, zit in 6.3.0)
- Rob: *"Ja doe maar"* (29 dec) en *"gemeten"* (30 dec, via Sparring 30-12). Geen go voor een release.
- GEMETEN (`backupProbe`, 3 logins + 1 reload, 3 characters, ook de koude start): toetsen staan er vanaf BINDINGS_LOADED, macro's vanaf UPDATE_MACROS, maar beide veranderden nog één keer in dezelfde seconde als PLAYER_ENTERING_WORLD. Het aantal klopte soms al eerder: een aantal is dus geen bewijs.
  Vanaf de eerste blik daarna (2-3 s in de wereld) bleef alles gelijk tot 90 s; de reload gaf precies de stand van het uitloggen ervoor. Uitgezonderd: Robs klik op "Fix it now" op 16 s. Van de 109 macro-plaatjes gaf het spel van elk het gekozen plaatje.
- GEBOUWD (`Modules/SettingsBackup.lua`, herschreven; de meetcode is eruit, `/mh cleanup` ruimt `backupProbe` op). `/reload` is genoeg. De kopie staat in `ns.db.backup`: toetsen en macro's elk per account en per character (GUID).
  Oordeel pas als: BINDINGS_LOADED en UPDATE_MACROS gezien (zonder macro-event pas na 60 s), minstens 10 s in de wereld, en twee blikken met 5 s ertussen gelijk.
- "Veel" = 10 toetsen of 3 macro's, of alle macro's weg, of elk verschil na een reset naar standaard. Dan bewaart MH niets en vraagt hij het bij het inloggen: "Put them back", "This is right" of "Later" (volgende login weer). Minder dan dat neemt MH stil over als jouw nieuwe stand.
- Eigen wijziging is geen verlies. GEMETEN in Blizzards UI-code (12.1.7.71586): gewone wijzigingen gaan via SetBinding + SaveBindings, een reset via LoadBindings. Toetsen die via SetBinding gingen (MH, jij, een ander addon) gaan de kopie in; macro's die via DeleteMacro gingen tellen als weggegooid. AFGELEID: dat onze haakjes die aanroepen in het spel ook echt zien.
- Toetsen van een addon die uit staat zijn niet weg: die blijven in de kopie. AFGELEID uit Blizzards code.
- Terugzetten alleen na een klik, buiten combat en niet met het macrovenster open; alleen wat ontbreekt. Wat niet lukt (lijst vol) staat in het venster en blijft bewaard. Het venster zegt eerlijk dat een macro niet altijd vanzelf op je balk terugkomt.
- `/mh backup` = het venster plus de laatste beslissing met reden in de chat. `/mh backup test` = hetzelfde venster en dezelfde knop met één verzonnen macro "MH test".
- Kent MH niet: toetsen die direct op een spell, macro of knop staan (CLICK/SPELL/MACRO/ITEM); die staan niet in de lijst van het spel (AFGELEID).
- Offline: 37 proeven, 0 fouten. In het spel nog niet gezien. Vertalingen van ons (7 talen).

## ▶▶▶ 30 dec (Bouwchat 30-12) — Threadnummer in WATCHER_FOREVER.md vervangen (alleen docs)
- Rob, letterlijk, 30 dec, via Sparring 30-12, op de vraag of de Bouwchat dit mag aanpassen: *"ja dat mag, , een vraag, hebben we exa exht nodig ?"* Alleen dat ene punt (regel 36) is veranderd.
- GEMETEN 30 dec (webhelper, controle: 2403040 laadt wel): de beta-notes van Kaivax zijn weg, op US (2360696) en EU (631316): 404. Een verhuisde of hernoemde draad kwam niet uit de zoekfunctie. Oudere verwijzingen in `docs/forever/` blijven staan als geschiedenis.
- Nu de goede draad: "PTR Patch 1.60.2 Development Notes", Kaivax, US 2453136 (EU 651768), 16 dec, gesloten en vastgezet. Komt er een nieuwe patch, dan komt er waarschijnlijk weer een nieuwe draad (AFGELEID).

## ▶▶▶ 30 dec (Bouwchat 30-12) — Your characters: hoeveel procent in het level (Forever, zit in 6.3.0)
- Rob, letterlijk, 29 dec, via Sparring 30-12, met een foto: *"wat voor level ze zijn, maar niet hoeveel procent ze zijn in dat level. Kunnen we dat wel weergeven? Dat is voor morgen."* Geen go voor een release.
- GEBOUWD (`Modules/ForeverChars.lua`): "level 33 (45%) Druid", dezelfde vorm als Midnight (AltBoardView.lua). Hoogste level of onbekend = geen percentage. `/reload` is genoeg. Geen nieuwe teksten: het getal gaat in de `%d` van `FCHARS_LEVEL_FMT`.
- Bewaard als `rec.xp` en `rec.xpMax`, meteen bij elke PLAYER_XP_UPDATE (zonder de 2 seconden wachten). Bij uitloggen leest MH de XP bewust NIET: GEMETEN 12 nov dat het geld en de beroepen dan al leeg zijn; dat XP dat ook is, is AFGELEID. De laatste XP staat er dan al in.
- Afronding zoals de XP-balk in hetzelfde venster (Midnight rondt naar beneden af; dat scheelt soms 1%).
- Andere characters krijgen hun percentage pas na één keer inloggen met deze versie. `/mh alts check` toont de bewaarde XP.
- Offline: 16 gevallen, 0 fouten, en alle packs. Breedte gemeten met MH's lettertypes: gewone namen passen in elke taal; bij heel lange namen valt alleen het eind van de class weg, niet het percentage.
- ✅ In het spel gezien op Robs screenshot van 30 dec (gelezen door Sparring 30-12): Druiddude level 33 (33%) = de XP-balk, Magieman level 10 (78%) bleef bewaard na uitloggen, de andere characters zonder percentage. De langste naam is niet gemeld.
- Uitgezocht, niets gebouwd: `FriendMarks.lua:206` (`UnitFullName(u)`). De regie (29 dec) en commit bee8a18 (22 dec) gaan over dezelfde plek. bee8a18 klopt: de aanroep zelf is kaal, maar de naam gaat op regel 207 door `Key()`, en die geeft op regel 34 `nil` bij een secret naam, vóór hij de realm aanraakt.
  Bij `nil` gebeurt er niets met de naam (regels 208-213). De regie-regel "onbewaakt" mag dus dicht; `REGIE.md` is van de regisseur en is hier niet aangepast.

## ▶▶▶ 29 dec (Bouwchat 29-12) — Druid: naam en plaatje van Feral Charge op E (Forever, zit in 6.3.0)
- Gezien door Sparring 29-12, niet door Rob gemeld. GEMETEN in de macros-cache.txt van zijn Druid: 01:03 "Feral Charge" bij Bear en Cat; 22:23, na een `/reload`, overal "Feral Charge (Cat)", ook bij Bear.
- ✅ **De toets werkt, ook met "(Cat)" in Bear Form.** Rob, 29 dec, via Sparring: *"ik had het na de reload geprobeerd"*, en (dictaat): *"Ik kan met E ook op de nee. Je springt dan niet op een vijand, je loopt er hard naartoe. [...] maar dan moet ik wel rage hebben."*
  Aan het casten is dus NIETS veranderd: de `/cast`-regel houdt de naam die het spel op dat moment geeft, zoals eerst.
- Waarom de naam wisselt. GEMETEN (DB2 1.60.1.71619): het spel vervangt 1238122 "Feral Charge" (Cat en Bear) in een vorm door 414924 "Feral Charge (Cat)" (alleen Cat) of 16979 "Feral Charge (Bear)" (alleen Bear). Vraag je de spell op naam op, dan krijg je de vervanger.
- GEBOUWD, alleen naam en plaatje (`KnownRaw`, `ClientName` en `use`, ForeverBlock.lua): de `#showtooltip`-regel, de MH-vensters en de export gebruiken nu altijd de gewone naam en het gewone nummer (1238122). `/mh block why` toont een regel "form" als het spel een spell nu anders noemt. `/reload` is genoeg.
- Hele soort nagelopen (GEMETEN: alle spells uit MH's lijst tegen aura 332/333): per vorm is alleen Feral Charge zo. Verder wisselen van naam: Claw, Fear, Shadow Bolt, Feint, Remove Lesser Curse en Turn Undead, door een ander effect dan een vorm.
  Of een speler die effecten nu kan krijgen, is niet nagekeken; naam en plaatje kloppen daar dan ook. De losse macro's (ForeverMacros.lua) zoeken op nummer.
- Offline: 12 gevallen (zonder vorm, Cat, Bear; Engels en Duits), 0 fouten. In het spel nog niet gezien.
- Los daarvan, vraag van Rob over C: *"Het is net of hij de laagste rang pakt."* GEMETEN door Sparring (KeyPresses-telling, 01:03 tegen 22:23): Rejuvenation rank 5 van 63 naar 73, rank 1 bleef 130, ranks 2-4 gelijk; Healing Touch rank 6 van 2 naar 3. C pakt in een gevecht dus de hoogste rank. Niets gebouwd.

## ▶▶▶ 29 dec (Bouwchat 29-12) — Reservekopie van toetsen en macro's: stap 1, alleen de METING (Midnight, zit in 6.3.0)
- Rob, letterlijk, via Sparring 29-12: *"Ja doe maar"*. Eis: eerst meten of het spel ze bij het inloggen al geladen heeft; een te vroege blik mag nooit een valse melding geven of de goede kopie overschrijven.
- GEBOUWD: `Modules/SettingsBackup.lua` (alleen in `MidnightHelper.toc`; nieuw bestand = spel HERSTARTEN). Schrijft per login een tijdlijn in `ns.db.backupProbe` (nieuwste eerst, max 12): bij ADDON_LOADED, VARIABLES_LOADED, BINDINGS_LOADED, PLAYER_LOGIN,
  PLAYER_ENTERING_WORLD, UPDATE_BINDINGS, UPDATE_MACROS, op 1 tot 90 seconden in de wereld, en bij uitloggen. Alleen aantallen en een controlegetal, nooit de tekst van een macro. `/mh backup [all]` toont de uitslag; `/mh cleanup` ruimt hem op.
- Het verandert niets in het spel en vraagt de speler niets. Teksten alleen Engels in de chat (diagnose), dus niets te vertalen.
- Al bekend: GEMETEN, één login van Rob: 8 seconden na het inloggen klopten de 48 bloktoetsen (`keyBlockKeyCheck`). Over macro's was niets gemeten. Een opmerking in Plumbers code zegt dat UPDATE_MACROS meestal twee keer vóór PLAYER_ENTERING_WORLD komt; dat is een aanwijzing, geen bewijs.
- ✅ Gemeten door Rob op 30 dec; stap 2 is gebouwd, zie het blok bovenaan.
- Uitgezocht (mh-research, 29 dec, één ronde). GEMETEN in Blizzards UI-code (12.1.7, 71586): Blizzard wacht zelf op PLAYER_ENTERING_WORLD + VARIABLES_LOADED + BINDINGS_LOADED voor toetsen; voor macro's bestaat zo'n event niet, alleen UPDATE_MACROS. Grens: 120 account + 30 character.
  Het GEKOZEN macro-plaatje leest Blizzard met `C_Macro.GetSelectedMacroIcon(index)`; `GetMacroInfo` geeft het plaatje van nu. De meting telt of dat voor elke macro antwoord geeft. Een vraagteken teruggeven als tekst `"INV_MISC_QUESTIONMARK"`, niet als 134400 (oude forumposts, niet op 12.1.7 getest).
  Een macronummer is geen vaste naam: de lijst staat op alfabet en schuift. NIET GEVONDEN: of een balkknop aan de naam of het nummer van een macro hangt; dat moet in het spel getest worden. Blizzards herstel van 9/10 dec liep volgens spelers met wisselend resultaat; geen blue post die het afsluit.
- STAP 2, plan: kopie per character (accountmacro's en accounttoetsen apart); pas oordelen als de stand een tijd gelijk blijft; bij een groot verlies niet opslaan maar vragen. Een reset geeft de standaardtoetsen terug, niet nul: tel dus bewaarde toetsen die nu iets anders doen.
  Terugzetten alleen na een klik, buiten combat, alleen wat ontbreekt. Een macro komt terug in de lijst, niet vanzelf op je balk: dat moet eerlijk in het venster staan.

## ▶▶▶ 29 dec (Bouwchat 29-12) — Wapen-tooltip: waar leer je dit wapen? (Forever, zit in 6.3.0)
- Rob, letterlijk, via Sparring 29-12 (op: eerst de wapen-tooltip, dan de reservekopie, zonder release): *"Ja doe maar"*. Voorstel van de wachter, 22 nov.
- GEBOUWD: muis op een wapen dat je class kan leren en jij nog niet kent, dan zegt MH bij welke weapon master en in welke stad (de dichtstbijzijnde van jouw kant). Polearms onder 20: "from level 20".
  `ns.ForeverWeaponLearnLine` (ForeverWeapons.lua), aangeroepen in ForeverItemTips.lua. Nooit samen met de regel "never". Zelfde schakelaar: `/mh usedfor on|off`. `/reload` is genoeg.
- Stil bij twijfel: MH praat alleen als minstens één wapenskill als bekend leest én de soort van elk gedragen wapen ook. Anders zwijgt hij. De reden staat in `/mh usedfor` (laatste item) en `/mh weapons check` (alle soorten).
- GEMETEN: welke skill bij welke wapensoort hoort (`SpellEquippedItems`, 1.60.1.71619; was op naam afgeleid), en de namen van de weapon masters per taal (Wowhead Forever). Het venster Weapon trainers toont die namen nu ook in es/pt/ru.
  AFGELEID: dat IsPlayerSpell in Forever voor elke wapenskill klopt. Wie wat leert blijft uit gidsen; Robs opgeslagen trainervensters (5 weapon masters) spreken het niet tegen.
- Offline: 15 gevallen, 378 combinaties (class, kant, soort) en 8 talen, 0 fouten. In het spel nog niet gezien. Vertalingen van ons; Forever heeft geen Italiaanse client.
- Daarna: klus 2, de reservekopie van toetsen en macro's (Midnight): zie het blok hierboven.

## ▶▶▶ 29 dec (Bouwchat 29-12) — Robs uitslagen; ochtendronde; dit bestand gesplitst (alleen docs)
- Rob via Sparring 29-12: *"Ik was alleen benieuwd naar during,  de smart buff werkt nu en de res sickness blijft stil staan als je naar een andere character gaat"*. Dus: Smart Buff ✅. Resurrection Sickness: later die dag door Rob zelf tegengesproken, zie het blok hieronder. "during" leest Sparring als Dugi (dictaat): alleen nieuwsgierig, niets bouwen.
- Smart Buff nog open (niet door Rob genoemd): de speler als doelwit (rode melding?), niemand onder de muis, en Shift-X/Shift-Z op een laag level. Zie TESTLIJST "28 dec (Smart Buff kiest zelf de rank)".
- Ochtendronde: geen nieuwe fouten, geen bouwactie. DugiGuides is nieuw geïnstalleerd in Forever en staat overal uit. GEMETEN in zijn code: zonder echte TomTom maakt hij een eigen `TomTom` (`TomTom["DugisGuide-emulation"]`), die MH als TomTom ziet. AFGELEID: dan kunnen er twee pijlen zijn.
- Gesplitst: alles vanaf "21 dec (Bouwchat 21-12) — de stand" en ouder staat nu bovenaan het archief. De vaste regels over tegoed sparen zijn hier gebleven.
  In die blokken staan ook losse OPEN-punten die de index onderaan niet noemt, zoals betwiste teksten in de dungeongids. Zoek in het archief op "OPEN (B" en "NALEZEN".
- Geen go voor een release. Vóór de volgende release: controleronde op de Druid- en Rogue-teksten.

## ▶▶▶ 29 dec (Bouwchat 28-12) — Resurrection Sickness (zin weer INGETROKKEN); stand van Smart Buff (Forever, zit in 6.3.0)
- ⛔ INGETROKKEN, zelfde dag (Bouwchat 29-12): de extra zin in `FWIW_SICK_B` (What is what), "de tijd loopt alleen als je met deze character speelt", is weer weg in alle talen. Hij klopte niet volledig. Robs twee waarnemingen:
  1) even naar een andere character: *"de res sickness blijft stil staan als je naar een andere character gaat"*; 2) een nacht uit het spel, met nog 5 minuten over: *"Ik log nu in en ik zie dat die resurrection sickness helemaal weg is. Dus ik denk dat er toch een bepaalde tijd is als je helemaal uitlogt of zo, dat die dan toch doortelt of in ieder geval op nul begint."*
  De oorzaak is NIET gemeten (offline doortellen, wissen na een tijd, of een serverherstart). Niets nieuws in de plaats tot we de regel kennen. De site heeft de zin niet via SITE_SEIN gekregen. Volledige woorden: IDEEEN.md. `NEWC_FIVE_4` en `FDEATH_COST_FMT` bewust niet veranderd. `/reload` is genoeg.
- ✅ **112cd31 (Smart Buff terug in de vorm) GETEST.** Rob, 29 dec, via Sparring 29-12: *"de smart buff werkt nu"*. GEMETEN door Sparring: de macro van zijn Druid heeft nu `/click MHBuff MiddleButton`, dus de nieuwe versie. Dat dit over de weg terug in de vorm gaat, is Sparrings lezing.
- Wel GEMETEN door Sparring: Smart Buff gaf om 23:08 rank 3 aan een level 11, "worked". Dat past bij `LEVEL_GAP` = 10; level 10 en 20 zelf zijn nog niet gemeten.

## ▶▶▶ 28 dec (Bouwchat 28-12) — Ravage op 3 in Prowl; de buff-macro's met een eigen plaatje; het Smart Buff-logboek hersteld (Forever, zit in 6.3.0)
- Rob via Sparring 28-12, met foto: *"ik kreeg een nieuw spel, onder andere Ravage of Ravage, hoe je het ook noemen wilt. Die komt niet op mijn balk voor, en die komt ook niet bij 'met wat Press voor'. Ik denk: als ik dit toch
  gekregen heb, zou je toch bijna denken: het is beter, moet zijn, dan wat ik had."* En: *"Wat er ook gebeurt, mijn MH Smart Buff blijft een vraagteken geven, ook al pas ik me aan naar het Mark of the Wild-teekentje en netjes opslaan."* Geen go voor een release.
- **1. Ravage GEBOUWD.** Toets 3 is Ravage zolang je in Prowl bent, anders Shred, in beide indelingen; zonder Ravage blijft het Shred. Conditie `[stealth,bonusbar:1/2]`, niet `[bonusbar:2]` (dat Prowl balk 2 is, is nooit gemeten).
  AFGELEID dat Forevers `[stealth]` in Prowl waar is; zo niet, dan blijft 3 gewoon Shred. MH meet het zelf: `ns.db.foreverProwlSeen` (`prowl` en `cat`: balk, stealth, wat de macro van 3 kiest), ook in `/mh blockicons`.
  Eigen regel onder "Order now" in What to press; How you play, de trainerpagina ("3 (Prowl)") en de Pounce-regel (noemt Ravage als je het kent, anders Shred) kloppen mee. Alle talen, vertalingen van ons.
- **Ravage ook als KNOP in "Order now" GEBOUWD, zelfde dag** (MH-venster en Twinmap). Rob via Sparring, met foto's: *"Ik zie dat bij TwinMap wel verteld wordt dat we Revit moeten gebruiken, maar dat je dat niet bij de knoppen daar ziet
  in Order Now. [...] Nee, ook bij Order Now bij ons zie ik het niet."* (Revit = Ravage.) Oorzaak: de rij nam één stap per toets. Nu `ORDER_OPENER` in `ForeverHowToPlay.lua`: Prowl, Ravage (3), Shred (3), Claw (1), Rake (2), Rip (4),
  alleen als je Ravage kent en de macro van 3 hem in Prowl geeft. De twee regels onder de rij bleven. Offline: 3144 controles goed (8 talen, 2 indelingen, in en uit Prowl, venster = Twinmap-lijst). Zes knoppen zijn 258 van 280 punten breed.
  Rob, 28 dec, na het bekijken van MH en Twinmap: *"de ravage staat nu overal goed"*.
- **Rogue: Garrote (1) als knop na Stealth GEBOUWD, zelfde dag.** Sparring vroeg: *"Zal ik Garrote als knop na Stealth laten zetten bij de Rogue?"* Rob: *"ja"*. Alle drie de richtingen, met en zonder dagger, alleen als hij geleerd is (14)
  en de macro van 1 hem in Stealth geeft. Zelfde tabel (`ORDER_OPENER`, `after`). De regel staat nu onder de rij, met erachter wat de toets buiten Stealth is (`FHOWTO_EARLY_OPENER_BACK_FMT`, 7 packs, vertalingen van ons).
  Ambush en Cheap Shot blijven een regel. Assassination met dagger en zonder Mutilate heeft zeven knoppen: 304 van 280 punten, dus de laatste staat op een tweede rij. Offline: 18624 controles goed; in het spel nog niet gezien.
- **Dirty Deeds (14082) en Garrote**: GEMETEN: met dat talent hoef je niet meer achter de vijand te staan. De knop blijft dus staan bij Subtlety, ook met dat talent. Dit is een besluit van
  Sparring 28-12 (die eerst het omgekeerde had gevraagd, door "until" verkeerd te lezen), NIET Robs woorden; Sparring meldt het hem. De regel is duidelijker gemaakt in alle talen en verandert als je het talent hebt
  (`FHOWTO_EARLY_GARROTE_FRONT_FMT`). AFGELEID: dat één van de twee punten in Dirty Deeds al genoeg is.
- Voor de volgende release: ook de Rogue hoort nu in de controleronde.
- **Robs test, 28 dec**: toets 3 wordt Ravage als hij sluipt. Rob, letterlijk: *"Ja, op mijn balk ging het allemaal goed."* `foreverProwlSeen` stond nog niet in zijn SavedVariables, dus wat `[stealth]` precies zegt is nog niet gelezen.
  Plaatje van MH Smart Buff, later die dag: *"Ja, het plaatje van de smart buffers weg."* Sparring leest dat als: het vraagteken is weg. De rank is nog open: Rob buft spelers van hoger en lager level en doet daarna `/reload`.
- GEMETEN: Wowhead Forever: Ravage 435% + 42, Shred 200% + 32, beide 60 Energy. Robs client zegt 435% + 183 en 50 Energy; waarom is niet gemeten.
- **2. Vraagteken GEBOUWD.** GEMETEN: MH gaf bij elke EditMacro het vraagteken (134400) mee en schreef zo over Robs keuze heen. Nu gaat het plaatje van de buff mee; Smart Bless krijgt het plaatje van de gekozen zegen, zonder keuze
  Blessing of Might. Een bestaande macro komt na `/reload` vanzelf goed (als de schakelaar aan staat). Bekend: gaat je muis van iemand af, dan blijft het zegen-plaatje staan tot de volgende speler. Een eigen plaatje kiezen wordt nog steeds overschreven.
- **3. Smart Buff-rank: eerst tegengesproken, later die avond PAST DE GRENS WEL (zie "Robs derde log" hieronder).** Robs eerste log spreekt "learn level - 10" tegen: rank 3 (level 20) was "too low" bij level 19, 17 en 15. Rob: *"level 14, 15 en 22, en ze kregen allemaal een buff."* Maar bij elke "worked" ontbraken level en
  unit, dus de log bewijst de echte grens niet. `LEVEL_GAP` is daarom NIET veranderd. Waarom ze ontbraken is niet bewezen: de naam die het spel bij de cast geeft paste bij niemand; Blizzards documentatie zegt dat die naam soms geheim is.
- **Logboek hersteld**: per druk nu altijd wie en welk level (zeker via de naam, anders wie de macro zou kiezen, en dat staat erbij als gok), welke knop op de balk het was (MH-macro bij naam, andere alleen de soort), en de rank die op dat moment
  in de macro stond. Is `macroRank` anders dan `rank`, dan kwam de druk van een andere toets. Oude regels zonder `by` zijn van vóór 28 dec en tellen niet mee.
- **Robs tweede log (19:43 tot 20:42), gemeten door Sparring 28-12**: 6 keer rank 4, allemaal "worked", "someone else", geen level. Rob: *"Ik heb er een paar gebuffed, maar ik weet alleen niet welk level ze waren."* Ook hieruit volgt geen grens.
- **Waarschijnlijke oorzaak GEVONDEN: de ACHTERNAAM, niet de realm.** GEMETEN (`foreverNameProbe`): in Forever is de tweede waarde van `UnitName` de achternaam, en de hele naam heeft een spatie ertussen; de realm is leeg. MH vergeleek met een streepje,
  dus een hele naam paste nooit, ook die van jezelf niet. AFGELEID dat het spel bij de cast de hele naam geeft; de volgende log laat het zien.
- **Logboek, derde versie GEBOUWD.** `by` = "name" (hele naam, zeker), "first name only" of "name without realm" (minder zeker), of "someone else: guess": dan staan level en unit erbij van wie de macro op dat moment zou kiezen. Nieuw veld `shape`: streepje,
  spatie, op wie het begin lijkt, was er een muis of doelwit. Nooit een naam. Oude regels zonder `shape` tellen niet mee voor de grens.
- **Leren van "too low" GEBOUWD** (voorstel van Sparring 28-12, NIET Robs woorden): tot de volgende `/reload` kiest MH voor dat level en lager een lagere rank dan de rank die te hoog was. De tweede druk werkt dan. Alleen als `by` = "name" en het level leesbaar is;
  nooit van een gok, een voornaam of twee casts door elkaar. Een zekere "worked" haalt het weer weg. In een gevecht verandert de macro niet. `/mh smartbuff` toont wat geleerd is, en waarom een "too low" niets leerde. `LEVEL_GAP` is niet veranderd.
  Klopt de achternaam-verklaring niet, dan leert MH dus niets, maar het logboek zegt dan waarom. Offline: 5073 controles goed. In het spel nog niet gezien; `/reload` is genoeg.
- **Robs derde log (21:08 tot 21:47), gemeten door Sparring 28-12**: 16 keer gebuft, alle 16 "name", met level, "worked", spatie ja, streepje nee. De achternaam-verklaring is dus GEMETEN. Rank 3 werkte op level 15, rank 4 op 23, 25, 29 en hoger.
  Dat past bij `LEVEL_GAP` = 10; de rand zelf (10 en 20) is niet gemeten. De drie oude "too low" (rank 3 op 19, 17 en 15) blijven onverklaard; het zekere succes op 15 spreekt er een tegen.
- **De "too low" van 21:05 was Thorns (Shift-Z), niet Mark of the Wild.** De toets had geen rank. MH schreef hem ten onrechte op rank 3 van Mark of the Wild. GEBOUWD: alleen een fout gehoord en een andere knop dan MH Smart Buff = "which spell is not
  known", zonder spell en rank. Thorns wordt nu ook gevolgd; elke regel heeft een veld `spell`, en leren van "too low" gaat per spell.
- **De rank ook op de buff-toetsen van het blok GEBOUWD** (advies van Sparring 28-12, NIET Robs woorden; zijn *"ja graag"* ging over Mark of the Wild). Alleen met mouseover aan: Druid Shift-X (Mark of the Wild) en Shift-Z (Thorns), beide indelingen; Priest en Mage
  Shift-X (Power Word: Fortitude, Arcane Intellect) in de oude indeling. In 12 x 4 staat die buff bij Priest en Mage niet op een toets maar los in blok D: daar kan MH geen rank kiezen, MH Smart Buff wel.
  Alleen de vriend onder de muis krijgt de lagere rank; je doelwit, jijzelf en de knop MHBuff houden de hoogste. Zelfde keuze als Smart Buff (`ns.ForeverBuffLow`), ook als Smart Buff uit staat.
- Veilig (AFGELEID uit de code, offline getest): er wordt alleen geschreven als de rank verandert, nooit in een gevecht, alleen in macro's die er al zijn, en niet zolang het macrovenster open is. Twee seconden zonder vriend onder de muis, of het begin van een
  gevecht: terug naar de hoogste rank. Past het niet in 255 tekens, dan gaat de rank weg en niet de weg terug naar de vorm. Dat is van de zes geteste talen alleen zo bij Russisch, Druid Shift-X met Gift of the Wild. How you play leest nog steeds de tekst zonder rank.
- NIET gedaan: de groepsversies (Gift of the Wild, Prayer of Fortitude, Arcane Brilliance) krijgen geen lagere rank. Zien wat er gekozen is: `/mh smartbuff`, regels "block key".
- **`ForeverShield.lua` GEREPAREERD**: herkent bij de cast nu ook je hele naam, dus Power Word: Shield op jezelf als doelwit telt als jouw schild. Alleen het namenlijstje is offline getest.
- **MH Smart Buff zet een Druid terug in zijn vorm GEBOUWD, ✅ Rob getest 29 dec** (via Sparring 28-12). Rob: *"mijn buff die ik gebruikte met mijn druid brengt me niet meer terug in de vorm die il was ?!? ik doe dat met een macro op mijn muisknop"*.
  GEMETEN door Sparring: bijna al zijn buffs van die avond kwamen van MH Smart Buff; die had wel `/cancelform`, maar geen weg terug. AFGELEID: eerst zat Shift-X op zijn muisknop.
  Nu begint de macro met `/click MHBuff MiddleButton`: dezelfde knop en hetzelfde geheugen (20 s) als Shift-X en Shift-Z, met een eigen regel. Volgorde: vriend onder de muis = buff, ook in een gevecht; anders een vorm onthouden = terug (buiten combat); anders vriend als doelwit = buff; anders niets, alleen de hint.
  Teruggaan wint dus van een vriend als doelwit (advies van Sparring 28-12, niet Robs woorden). Deze knop cast nooit een eigen buff. De hint komt bij de Druid uit de knop, niet meer uit een `/run`-regel in de macro.
  AFGELEID, niet gezien: ga je terug met een vriend nog als doelwit, dan vraagt dezelfde druk ook om de buff. Het spel hoort die te weigeren door de global cooldown; misschien zie je een rode melding.
  Offline: 2056 controles goed (7 talen, 3 vormlijsten, mouseover aan en uit; langste macro 238 tekens). Mage, Priest en een Druid zonder diervorm houden de oude macro. Zien: `/mh smartbuff`, regel "back into the form".
- Offline voor de rank op de toetsen: 59866 controles (blok, 6 talen, 3 classes, level 1-60) en 5122 (Smart Buff) goed. In het spel nog niet gezien; `/reload` is genoeg, geen Undo + Place.
- Offline: 456 controles (Ravage, 8 talen, 2 indelingen) en 4262 (Smart Buff) goed; class_check 0 fout, 0 nakijken. Smart Bless' plaatje is niet los getest. In het spel alleen Ravage op toets 3 gezien (zie boven). `/reload` is genoeg, geen Undo + Place.
- Voor de volgende release: de class-teksten van de Druid zijn veranderd, dus eerst een controleronde.

## ▶▶▶ 28 dec (Bouwchat 28-12) — trainerpagina: korte woorden; macrovenster op het goede tabblad (Forever, zit in 6.3.0)
- Rob via Sparring 28-12, gedicteerd: *"die tekst past er niet in. Eigenlijk is het enige wat in die test hoeft: passief of passive"* en, over MH Smart Buff: *"Maar welke is het? Want ik zie er niet staan."* Geen go voor een release.
- **1. Trainerpagina GEBOUWD.** In het vakje rechts staat nu één of twee woorden (`FTRAIN_PASSIVE`, `FTRAIN_NO_KEY_SHORT`, `FTRAIN_OWN_BAR_SHORT`); de uitleg staat in de tooltip (`whereTip`). De twee "niet op het blok"-teksten
  waren ook te lang. Woord voor passief GEMETEN (GlobalStrings 1.60.1.71619): passive, passiv, passif (de client gebruikt ook "Passive"), pasivo, passivo, пассивная; nl passief. Breedte GEMETEN met het lettertype zelf: hoogstens
  66 van de 88 punten. `S.Chip` heeft nu `SetFit`: een te lange tekst krimpt en wordt nooit breder dan het vakje.
- **2. Macrovenster GEBOUWD.** `ns.ForeverShowMacro(naam)` in `ForeverMacros.lua`: opent het venster, kiest het tweede tabblad en selecteert de macro. GEMETEN in Blizzards code (branch forever): het venster opent altijd op tabblad 1, en
  MH maakt macro's per character, dus op tabblad 2. Dat Rob op het eerste tabblad keek is AFGELEID. Voor Smart Buff, Smart Bless en de macrolijst van MH (die had hetzelfde). De chatregels noemen het tweede tabblad, 7 talen + it.
  Na het maken kijkt MH of de macro echt bestaat; zo niet, dan zegt het dat (`FSBUFF_NOMACRO`, `FBLESS_BTN_NOMACRO`).
- Offline: 386 controles goed. In het spel nog niet gezien. `/reload` is genoeg. Vertalingen van ons.
- NIET gedaan: `InterruptMacros.lua` (Midnight) maakt ook macro's per character en opent het venster op tabblad 1.
- **Gezien door Rob, 28 dec**: het echte talentkaartje bij een level-up (*"Automatisch kwam er in beeld dat ik een nieuw talent kon doen en ook welke"*) en de rand om dat talent (*"want de gele gloed eromheen ging"*). MH Smart Buff zelf (de rank) is nog NIET getest.

## ▶▶▶ 28 dec (Bouwchat 28-12) — MH Smart Buff kiest zelf de rank (Forever, zit in 6.3.0)
- Rob via Sparring 28-12: *"Net wil ik één andere speler Mark of the Wild geven, maar dan zegt hij op een gegeven moment: 'target is too low.' Dus ik heb rank 4 nu staan. Valt dat te automatiseren, dat hij
  automatisch de goede rank geeft, of is dat te veel en te lastig werk?"* Op het voorstel (uitzoeken en bouwen in MH Smart Buff, voor Druid, Priest en Mage): *"ja graag"*. Geen go voor een release.
- **GEBOUWD** in `ForeverSmartBuff.lua`, `/reload` is genoeg. De macro noemt de hoogste rank die werkt op de vriend onder de muis, anders op het doelwit. Hoogste rank = alleen de naam, zoals eerst; lager = `Naam(Rank N)` in de
  woorden van de client. Eén rank tegelijk is genoeg: de muis gaat voor het doelwit. Tien keer per seconde (buiten een gevecht, alleen met de schakelaar aan) kijkt MH of de muis weg is; er wordt alleen geschreven als de rank verandert.
- Begin van een gevecht: terug naar de hoogste rank. Een foutmelding is beter dan stil een zwakke buff op een hoge speler. Level onleesbaar of -1: hoogste rank. De schakelaar blijft standaard UIT; uitleg in 8 talen (vertalingen van ons).
- **Robs derde log past bij de grens (rank 3 op 15, rank 4 op 23 en hoger); de rand is niet gemeten. Zie de sectie over Ravage hierboven, "Robs derde log".**
- **De grens "learn level - 10" is AFGELEID** (oude Classic-regel; geen bron voor Forever gevonden, ook geen DB2-veld). Mark of the Wild rank 1-7 werkt dan vanaf level 1/1/10/20/30/40/50. Daarom houdt MH de laatste 40 keer bij in
  `ns.db.foreverRankLimit`: rank, level van de ander, "worked" of "too low", geen namen. Ook met de schakelaar uit, en ook bij een losse spell of een toets van het blok. Klopt de grens niet: `LEVEL_GAP` aanpassen.
- GEMETEN: de levels van alle 18 ranks (DB2 1.60.1.71619 SpellLevels = `ForeverTrainerData.lua`); de foutmelding is `SPELL_FAILED_LOWLEVEL`, "Target is too low level"; `Naam(Rank N)` zonder spatie is wat Blizzards eigen code in een macro zet
  (branch forever, `Blizzard_SpellBookItem.lua`); `UnitLevel` heeft in Blizzards documentatie geen "secret"-vlag. Op ptBR heet rank 1 van Arcane Intellect anders, daarom komt de naam van de gekozen rank zelf. Offline: 4246 controles goed
  (7 talen, 3 classes, level 1-60), langste macro 254 van 255 tekens.
- **Volgens spelers (niet gemeten)** kiest het spel zelf een lagere rank bij een LOSSE spell op de balk, en niet bij een macro (us.forums 2423628, 20 nov). Andere spelers spreken het tegen. De meting hierboven beslist het: staat er "worked (asked for ...)"
  of een lagere rank dan de hoogste, dan is het zo.
- Het toetsenblok (Shift-X, Shift-Z) doet het sinds dezelfde avond ook, zie de sectie over Ravage hierboven.

## ▶▶▶ 28 dec (Bouwchat 28-12) — oordeel naast het dobbelvenster (Forever, zit in 6.3.0)
- Robs idee 2, via Sparring 28-12: *"Hulp bij loot rolls. Bij het dobbelvenster staat dan 'beter dan wat je draagt' of 'niet voor jouw class'. MH kan spullen al vergelijken, dus dit lijkt me
  kleiner werk."* en: *"alleen 2"*. Geen go voor een release, tag of versienummer.
- **GEBOUWD**: `Modules/ForeverLootRoll.lua` (nieuw, dus Forever HERSTARTEN). Een eigen klein venster links van elk dobbelvenster (geen plek: rechts; bij het controllervenster rechts).
  Het oordeel komt uit dezelfde functies als de tooltip (`ns.ForeverGearTipText`, `ns.ForeverItemNeverText`, richting en Feral-vorm). MH dobbelt niet, drukt niets in, en hangt niets aan
  Blizzards vensters: zolang er een roll open is kijkt het vier keer per seconde welke er staan (`.rollID`).
- **Nieuw oordeel "niet beter"**: 10e returnwaarde van `ns.ForeverGearTipText`, alleen als MH het zeker weet. Niet zeker = "kan dit item niet voor je beoordelen": trinket, relic, wand voor een caster,
  stats omhoog maar DPS omlaag (of andersom), een enchant of spell-regel die MH niet kan wegen, getallen die niet te lezen zijn. Heeft het item een Equip-, Use- of Chance on hit-regel, dan
  zegt de regel erbij dat MH die effecten niet allemaal meetelt. De tooltip zelf is niet veranderd: die zwijgt nog bij "niet beter".
- Schakelaar "Oordeel naast een loot roll" in Quiet helpers (kaart Dungeons), standaard AAN, ook met rechtsklik op de regel. `/mh roll` = de laatste 20 beslissingen met reden (blijft na
  /reload, `ns.db.foreverRollLog`); `/mh roll test` = 20 seconden nepvensters met gear uit de tas, door dezelfde deur. 8 talen, vertalingen van ons; esMX zegt "tiro" (GEMETEN, GlobalStrings).
- GEMETEN: Blizzards broncode (branch forever): `GroupLootFrame1-4` en `GamepadGroupLootRollFrame` hebben `.rollID`, en de knoppen zijn gewone knoppen, geen beveiligde. In Robs opgeslagen
  data van dungeons staat een leesbare itemlink bij echte rolls. Offline test: 35 controles goed (o.a. vijf rolls tegelijk, geheime link, later geladen item, switch uit, na een reload).
- AFGELEID: dat het in een gevecht goed gaat. NIET GEMETEN: de itemlink in een raid (is die geheim, dan toont MH niets en zegt `/mh roll` dat).
- **Robs foto, 28 dec** (via Sparring, zonder tekst, dus nog geen goedkeuring): de grijze regel staat netjes naast twee nepvensters en past. Groen, rood, "kan niet beoordelen" en een echte roll zijn niet gezien.
- **Kortere regel GEBOUWD, zelfde dag.** Sparring vroeg: *"Zal ik de Bouwchat de regel laten inkorten tot 'MH: not better than what you wear (as a bear tank).'?"* Rob: *"Ik volg je advies."* Alleen de regel
  "niet beter" (`FROLL_NO_FMT`): `AsWho` in `ForeverQuestHint.lua` met `FROLL_AS_FMT`, `_TREE_FMT`, `_BEAR`, `_CAT`, 8 talen (vertalingen van ons; esMX heeft geen eigen regel nodig). Zonder richting: "as a Druid".
  Offline: 368 controles goed (elke class, elke richting, elke taal). `/reload` is genoeg.
- **Groen en geel ook kort, zelfde dag.** Sparring vroeg: *"Zal ik de Bouwchat de groene en gele regel naast het dobbelvenster ook laten inkorten?"* Rob: *"ja"*. `ns.ForeverGearTipTextShort` (alleen `ForeverLootRoll.lua`
  roept die aan) zet de korte reden aan. De tooltip, quest-beloning, Wear it en de pickup-melding houden de lange tekst (`WhoFor`): offline vergeleken met de vorige commit, alle 10 returnwaarden gelijk (5049 controles
  goed). Ook "de extra stats wegen zwaarder voor ..." wordt naast het dobbelvenster kort; "meer armor/DPS, geen verschil in stats" bleef. `/reload` is genoeg.
- **Robs tweede foto, 28 dec**: de korte grijze regel staat er en past. Groen, geel, rood, "kan niet beoordelen", de tooltip ernaast en een echte roll zijn nog niet gezien (hij had geen andere gear bij zich).
- **Robs derde foto, 28 dec** (en `foreverRollLog`, gelezen door Sparring): vier nepvensters, alles past. Ook de blauwe regel ("As a cat (damage) this would be better.") en de zin over een speciaal effect zijn gezien.
  "as a bear tank" klopt: `foreverFeralBear` staat aan; de Cat-knop in What to press is een aparte keuze. Nog niet gezien: groen, geel, rood, een echte roll.

## ▶▶▶ 28 dec (Bouwchat 28-12) — RELEASE 6.2.0 (tag v6.2.0)
- Robs go, via Sparring 28-12, letterlijk: *"ik heb het geluid al getest en gehoord, mooi, dus bij deze een GO voor een release"*. Gewone release, geen beta. Het nummer en "alle spelers" stonden in de vraag van Sparring.
- Klaargezet: versie in beide tocs, `CHANGELOG_620_1` t/m `_10`, nieuwjaarsgroet `CHANGELOG_GREET_2027` (vertalingen van ons), `RELEASE_NOTES.md` =
  `docs/CURSEFORGE_6.2.0.md`, `CHANGELOG.md`. In Forever is een herstart nodig (`ForeverDungeonQuestsOwn.lua`), in Midnight niet.
- `CURSEFORGE_DESCRIPTION.md` is veranderd (pagina Talents, bron van acht talentvolgordes). Geplakt door Rob op 28 dec (via Sparring 28-12: *"en dat is gedaan"*).
- **Staat op CurseForge, GEMETEN 28 dec** (API): `MidnightHelper-v6.2.0.zip` id 10674521 (12.0.7-12.1.7) en `-forever.zip` id 10674549 (1.60.1), allebei
  gewone release (releaseType 1, status 4). Actie-run 52278617836 groen, GitHub-release heeft beide zips. Tag op 57d970b. Wago niet nagekeken.
- Schoonheidsfout: commit c1ab51c bevat de docs van deze release, maar draagt de tekst van de commit ervoor.
- OPEN na de release: Rob zag Midnight sinds 24 dec niet meer (GEMETEN aan de SavedVariables; het geluid kan hij daar gehoord hebben, dat zei hij niet).
  Het echte talentkaartje bij een level-up en de rand bij een vrij punt zag Rob later op 28 dec: goed. Niet in het spel gezien: de npc-plekken van de nieuwe dungeonquests, en de Druid-uitleg.

## ▶▶▶ 28 dec (Bouwchat 28-12) — vuurwerkgeluid bij nieuwjaar, en de Druid-uitleg in How you play (zit in 6.2.0)
- **Vuurwerkgeluid GEBOUWD (beide spellen)**. Rob via Sparring 28-12, gedicteerd: *"Bij het vuurwerk kunnen we daar ook echt vuurwerkgeluid hebben. Op zich is dat leuk, niet noodzakelijk, maar het zou wel leuk zijn."* Eén knal per ronde, dus drie, tegelijk met de eerste sterren
  (`ns.PlayFireworksShow` in `LevelUpFireworks.lua`). Alleen bij nieuwjaar en `/mh xmas test`; een level-up en `/mh fireworks test` blijven stil (Rob, 16 nov).
  Die afbakening is de invulling van Sparring.
- Geluid: SoundKit **9983**, het spel kiest zelf uit zes `g_fireworkboomgeneral`-bestanden. GEMETEN in SoundKit en SoundKitEntry van beide spellen (12.1.7.71586 en
  1.60.1.71619): dezelfde zes bestanden, volume 0,69. Kanaal SFX: geluid uit = niets. `/mh xmas` zegt welk geluid, hoe vaak gevraagd en hoe vaak het spel het speelde.
- GEMETEN, offline: 3 knallen op 0, 2,8 en 5,6 s, level-up stil, en geluid uit of een fout wordt eerlijk gemeld (8 controles, plus de 35 van het winterdeel).
  In het spel gehoord door Rob (28 dec, via Sparring 28-12): *"ik heb het geluid al getest en gehoord, mooi, dus bij deze een GO voor een release"*. In welk spel zei Rob niet.
- **Druid-uitleg GEBOUWD (Forever)**. Rob: *"Hebben we dat eigenlijk wel aan iedereen goed verteld, dat het op die manier werkt voor een druid?"* Het stond alleen in de lange tekst van Keys & macros (`KEYGUIDE_FORMS`). Nu ook als laatste punt van "Levels 1-10:
  your buttons" in How you play: schakelaar aan, muis op een vriend, Shift-X of Shift-Z, muis eraf, twee tellen wachten (1,5 s global cooldown), binnen 20 seconden nog eens. ⚠️ Mouseover staat standaard UIT
  (`foreverMouseover == true` in `ForeverBlock.lua`), daarom noemt de regel de schakelaar. Aquatic staat er niet bij: niet getest. Alle talen, vertalingen van ons.
- **Robs reload** (via Sparring 28-12): *"Ik heb een reload gedaan, alles werkt zoals we het verwacht hebben."* GEMETEN: de SavedVariables van Forever zijn van 28 dec 11:25, na commit eafb4a6 (11:20); die van Midnight
  van 24 dec. Dus Forever is gezien, Midnight nog niet.
- **Verzamelplekken**: geschreven met `run build_gather_seed --write` na Robs go: 179 plekken op 10 kaarten, gelijk aan 6.1.0.
- Releasetekst: bij City of Dalaran alleen "On Horde, the boss guide says which key ..."; op Alliance weten we het niet zeker.
- `/reload` is genoeg.

## ▶▶▶ 28 dec (Bouwchat 28-12) — kerstversiering weg, nieuwjaar blijft (beide spellen, zit in 6.2.0)
- Rob via Sparring 28-12, gedicteerd: *"Wat ik graag wil bij deze update, is dat onze kerstversiering verdwijnt met de sneeuw en dergelijke, want kerstmis is
  voorbij. We laten alleen maar het nieuwjaar, vuurwerk en dergelijke erin staan."*
- **GEBOUWD** in `WinterTheme.lua` (`InSeason`): muts, hulst, lint en sneeuw alleen nog van 15 t/m 26 december; volgend jaar vanzelf terug. De dag 26 december
  is de invulling van Sparring, niet Robs woorden. Klokje, vuurwerk en `/mh xmas test` zijn niet aangeraakt. `WINTER_SW_DESC` aangepast in alle talen (van ons),
  ook de tekst van `/mh xmas`. De Winter Veil-gids en de Codex-kaart blijven t/m 2 januari: dat is het feest van het spel zelf.
- GEMETEN, offline met een nepklok: 14 dec uit, 15, 25 en 26 dec aan, 27, 28 en 31 dec en 1 jan uit; om 0:00 op 27 dec gaat het vanzelf uit; op 31 dec het klokje
  vanaf 22:00 en om 0:00 één keer het vuurwerk. Met de oude regel faalt dezelfde test. NIET GEMETEN: in het spel. `/reload` is genoeg.
- Wie 6.1.0 heeft, houdt de versiering tot en met 2 januari, tenzij er eerder een nieuwe versie uitkomt.
- ⚠️ `CHANGELOG_GREET_2026` ("Merry Christmas ...") hoort bij 6.1.0: geef de volgende versie in `Modules/Changelog.lua` geen `greet` met deze sleutel, en neem de
  groet ook niet over in `RELEASE_NOTES.md`.
- **Robs test van vandaag** (via Sparring 28-12: *"volgens mij is alles goed: alle punten die we hebben, alle vierde punten"*): vier punten in Forever. Op zijn
  foto's (gezien door Sparring, niet door mij): `/mh dungeons quests blackmaw`, het testkaartje op level 31, en de bronregel bij Warrior Protection en Druid beer.
  Van de gouden rand in CharacterScape is geen foto. Niet getest: de npc-plekken, het echte kaartje bij een level-up, de rand bij een echt vrij punt.

## ▶▶▶ 28 dec (Bouwchat 28-12) — acht talentvolgordes van een andere bron, Demonology weg (zit in 6.2.0)
- Rob via Sparring 28-12: *"Ik volg je advies"* (op: acht volgordes overzetten naar classicwowforever.com, en Demonology voorlopig weghalen).
- **Overgezet** in `ForeverTalentNext.lua`: Holy Paladin, Discipline, Restoration Druid, Protection Warrior, Elemental, Marksmanship, Survival, Assassination.
  Bron: Garazon, 23 dec 2026, CC BY 4.0. Naam, link, licentie en "adapted" staan in `source` (functie `CWF`), dus onderaan de pagina Talents en in `/mh talent`; ook in
  `THIRD_PARTY.txt` A12 en `CURSEFORGE_DESCRIPTION.md`. GEMETEN: ruwe pagina's gelezen; ronde A en blinde ronde B gelijk, 159 van 159 stappen; punten, rijen en
  voorwaarden kloppen in DB2 71619 (`docs/forever/TALENT_CWF_{A,B}_2026-12-28.md`). NIET GEMETEN: of ze goed spelen; de site zegt zelf "hasn't been tested in game".
- **Demonology heeft geen volgorde meer**: de pagina en Do this now zeggen dat eerlijk (Do this now alleen bij een vrij punt), het kaartje blijft weg. Dus 26 van de 27.
- timesaver.gg en wowforeverguides staan nergens meer als bron van een talentvolgorde. Ze staan nog in drie code-opmerkingen over iets anders: respec-prijs
  (`ForeverHowToPlay.lua`), stats (`ForeverMainStats.lua`), een dungeonplek (`ForeverDungeonGuideData.lua`). Bewust gelaten: daar zeggen ze waar een feit is nagekeken.
- De zin dat Marksmanship Sniper Shot overslaat is weg; hij komt nu op 40. Het veld `skips` en `FTPAGE_SKIPS_FMT` zijn ongebruikt vangnet. Ook in How you play
  (Marksmanship, 50) klopte "After 40 the guides put your points in Beast Mastery" niet meer: nu dezelfde zin als bij Survival, in alle talen die deze tekst hebben
  (onze vertalingen).
- AFGELEID: Survival neemt Counterattack op 25; de talentdata staat dat toe, SpellLevels zegt 30. Eén blik in het spel bewijst het.
- class_check 0 FOUT, 0 NAKIJKEN; check_drift 0; offline test ALL OK. Niets hiervan in het spel gezien. Geen tag, geen versienummer.

## ▶▶▶ 28 dec (Bouwchat 28-12) — ochtendronde, geen code veranderd
- **De vier wachters waren vannacht blind voor bronnen van buiten.** Volgens hun eigen verslagen: Exa geeft HTTP 402 (geen tegoed) en de cloud-omgeving laat
  o.a. news.blizzard.com, warcraft.wiki.gg, wago.tools en wowhead niet door. "Niets nieuws" betekent vandaag dus NIET GEMETEN. Kaarten en consumables van maandag:
  0 van de 40 specs nagekeken, moet over. Wel gemeten via git: builds gelijk (live 71586, 12.2.0 op ptr2 71601, forever 71619), geen nieuwe MOET GEFIKST.
  Exa bijvullen of hosts toestaan is Robs keuze; ligt bij Sparring 28-12.
- Nachtcontrole: C1 0, C2 0, geen snapshot nodig. GitHub en CurseForge: 0 wachtend. Discord: niets nieuws t/m de laatste run in het log (27 dec 23:38).
  Site-mail en BOUW_VRAAG: niets nieuws. Regie-verslag van 28 dec stond er nog niet.
- Ideeënbus: de twee voorstellen van 27 dec hebben Robs ja al en staan hieronder (A en B). Geen nieuwe.
- **Twinmap 1.15.0**: hun API heet nu versie 2, met een extra veld `pick` bij knoppen. GEMETEN in hun `Api.lua`: `v1`, `Register`, `Has` en `actions` bestaan nog en
  `pick` is niet verplicht. AFGELEID: onze knoppen in `ForeverTwinmap.lua` werken ongewijzigd. Niet in het spel getest.
- CharacterScape 0.17.1: alleen kolomafstand en versienummer, talentpagina niet geraakt. HandyNotes: niets. Zygor Midnight: niets. Zygor Forever: 14 gidsbestanden anders;
  in het zichtbare deel alleen aanhalingstekens, ongeveer 1000 regels NIET gezien (Horde levelling netto 111 regels korter).
- Release: nog geen go. De keuze over de talentvolgordes is gemaakt en gebouwd (blok hierboven). Wacht op Robs tests, versienummer, Beta of iedereen, en zijn letterlijke go.

## ▶▶▶ 27 dec (Bouwchat 27-12) — bouwwerk, zit in 6.2.0 (Rob via Sparring 27-12: volgorde B, A, daarna talenten vindbaar)
- **B, tip "geen ! bij de class-questgever" GEBOUWD** (*"Door eerst B ma en dan door naar A."*). `HiddenLine` in `ForeverClassQuests.lua`: alleen als de
  stap "haal de quest" is, `C_Minimap.IsTrackingHiddenQuests()` false zegt en `C_QuestLog.IsQuestTrivial(id)` true. Kan de client iets niet zeggen,
  dan zwijgt hij; `/mh classquest` zegt waarom. Tekst `FCQ_HIDDEN_FMT` (vertalingen van ons; de filternaam komt uit de client). GEMETEN in Blizzards
  Forever-broncode: beide functies en het event `MINIMAP_UPDATE_TRACKING` bestaan. NIET GEMETEN: klopt "grijs" voor een quest die niet in je log zit,
  en komt de "!" echt terug (bron: een GM op Blizzards forum). Offline getest: 9 gevallen goed.
- **Twee rares erbij** (*"ik volg je advies op."*): Duke Ragereaver (10820) en Dreadwhisper (1849) in `ForeverRaresAll.lua`, met de hand, plek en level
  GEMETEN op Wowhead Forever. ⚠️ Een nieuwe run van `rares_build.py` moet ze houden (staat in de kop). Niet in het spel gezien.
- **A, goudquest van de week "In Demand": alleen de METING gebouwd** in `/mh week` (`InDemandProbe`, ook in `ns.db.foreverWeekDump.inDemand`). De speler
  ziet nog niets. Vier quest-id's GEMETEN op Wowhead; of de client zegt welke actief is, weten we pas na Robs test bij Pix Xizzix in Booty Bay. Opties
  en advies liggen bij Sparring 27-12.
- **Klus C, talenten makkelijker te vinden: stap 1, 2 en de eerlijke regel GEBOUWD** (*"Ja, dat is een goed idee. Laten we het doen."*). Alles leest dezelfde
  `ORDERS` in `ForeverTalentNext.lua`. (1) Pagina Talents onder Your class (`BuildTalentsPage`/`FillTalentsPage`, `ns.ForeverTalentPage`), met een knop links op de
  startpagina, op de plek waar anders Back staat. (2) Kaartje bij een nieuw level (`CardAsk` > `CardRun`), schakelaar `FTCARD_SW`, standaard aan, via `ns.WhenCalm`;
  `/mh talent card` en `/mh talent card test`. (3) Geen volgorde = dat zeggen, in Do this now en op de pagina, alleen bij een vrij punt; het kaartje blijft dan weg.
  MH opent Blizzards talentvenster nergens. Vertalingen van ons. Offline getest (alle 27 richtingen, kaartje, pagina). De pagina is in het spel gezien
  (Robs foto's 27 dec, Warrior 3 en Druid 31), het kaartje niet. DONE klopt op de Druid (31, beer; via Sparring: foto van het talentvenster, 22 punten =
  11 stappen; talentnamen AFGELEID uit iconen en aantallen), andere characters niet nagekeken. Op level 32 hoort Leader of the Pack te komen. Dat venster lijkt van
  CharacterScape (AFGELEID). Daarna aangepast (advies van Sparring, geen woorden van Rob):
  NOW alleen met een vrij punt, anders NEXT (`FOV_CHIP_NEXT`); onder je eerste talentlevel een zin (`FTPAGE_FIRST_FMT`): level 10, min je rang van Talented (GEMETEN,
  DB2 71619 TraitCurrencySource 3820: 10, en 9/8/7/6/5 bij rang 1-5); is die rang niet leesbaar, dan staat "up to 5 levels sooner" erbij; en "to rank N"
  (`FTPAGE_TO_RANK_FMT`) bij stappen die een talent niet volmaken of die terugkomen. Deze drie zijn offline getest, nog niet in het spel gezien.
  AFGELEID: het nieuwe punt kan iets later komen dan het level, dus het kaartje kijkt vier keer (2 s, dan elke 3 s).
- **Gouden rand in het talentvenster: WERKT in testmodus, OORZAAK VAN DE OUDE NIET BEWEZEN** (Rob via Sparring 27-12: *"Nee, de glow-test werkt niet. Ik zie ervan niks glow"*,
  CharacterScape uit). GEMETEN in zijn SV: venster open, knop gevonden. GEMETEN in Blizzards broncode (Gethe `forever`, 1.60.1.71619): talentknoppen op level ~1500,
  andere delen van het venster tot 5510, de knoppen zitten in een kader dat afknipt. De oude rand (knop + 10) had volgens die code zichtbaar moeten zijn, dus de laag
  alleen verklaart het niet. Nu: strata HIGH, level 9000, 4 px goud op 8 px zwart, 8 px buiten de knop; weg als de knop buiten beeld is gescrold. Nog steeds aan
  UIParent, niets aan Blizzards venster. "shown on ..." staat er alleen als de rand echt aan is. `/mh talent glow test` duurt 60 s en bewaart in
  `ns.db.foreverTalentGlowProbe`: `outcomes` (tellingen), `first`/`last` met knop, rand, venster en kader (shown, visible, alpha, strata, level, schaal, plek) en
  `addons`. **In het spel gezien** (27 dec, via Sparring 27-12: *"die werkt"*, met foto; Druid, Leader of the Pack, CharacterScape uit). GEMETEN in zijn SV:
  59 van de 60 keer "shown", één keer venster dicht; knop zichtbaar, MEDIUM, level 1549, zelfde schaal als onze rand (0.64), binnen het kader; BlizzMove en
  Polestar aan. Dat verklaart de oude, onzichtbare rand niet; niet verder gezocht. OPEN: de rand bij een echt vrij punt (level 32 op de Druid, samen met NOW en het kaartje).
- **Dezelfde rand op de talentpagina van CharacterScape: GEBOUWD; Rob 28 dec in testmodus: "alles goed", zonder foto** (Rob via Sparring 27-12: *"Kunnen we het ook niet zo bouwen dat het
  bij CharacterScape, die AddOn, ook werkt? Want ik heb in principe het altijd aanstaan."*). Zelfde tekencode en test (`UpdateTalentGlow`). GEMETEN in hun code (map
  `CharacterForever`, 0.17.1): de pagina heeft geen globale naam, dus `ScapePage` zoekt onder `CharacterFrame` naar `.key == "talents"` met `.specTabs`; elke talentknop
  heeft `.node.ID`. Alleen lezen, niets aan hun addon, geen code overgenomen. Staat hun addon uit of verandert die, dan geen rand; `/mh talent glow` zegt waarom (regel
  "CharacterScape: ..."). In een gevecht weg, ook in hun losse gevechtsvenster. Blizzards eigen venster gaat voor. Probe: veld `scape`. Offline getest met een
  nagemaakte pagina; dat zegt niets over de echte client.
- **Ontbrekende dungeonquests GEBOUWD; het venster van Blackmaw is in het spel gezien (28 dec), de npc-plekken niet** (Rob via Sparring 27-12, gedicteerd: *"ik wil dan graag wel de ontbrekende Dunsikwest toevoegen"*).
  Nieuw bestand `Modules/ForeverDungeonQuestsOwn.lua` (met de hand; laadt na het gegenereerde Data-bestand en vult dat aan, dus een nieuwe run van
  `build_dungeon_quests` gooit niets weg). 53 rijen: Alcaz 15, Blackmaw 24, Shaper's Terrace 6, Razorfen Downs 2, Uldaman 2, Maraudon 3, Krol'dok 1 (Eye of Mugg had
  geen questgever en stond ten onrechte op "binnen"). Bronnen: Wowhead, warcraft.wiki.gg, outof.games en gidsen, niets uit Zygor; ronde A en een losse ronde B
  (`docs/forever/DGQUESTS_{A1,B1,A2,B2}_*_2026-12-27.md`). GEMETEN: alle titels en npc-namen komen uit Wowheads Forever-tooltips. Veld `lead` = aanloopquest: wel in de
  lijst ("Leads to: ...", `FDQ_LEAD_FMT`), niet als quest van de dungeon zelf. Veld `min` = level, als QuestieDB er niet is. `FDQ_NOTE` noemt nu ook Wowhead.
  Vertalingen van ons. Offline getest.
  WEGGELATEN: wat je pas na de dungeon doet; Blackmaw Pouches (herhaalbaar, 96246); In Demand (96088, klus A); 93604 Agamaggan's Blood (doel ligt buiten de dungeon);
  93341 en 93394 (niet bewezen dat ze eerst moeten); 94891, 94974, 94981, 94969 en 95056 bij Krol'dok (alleen ronde B, niet uitgezocht); **Shaman 95753**: de bronnen
  zijn het oneens over de kant (alleen Alliance, of beide) en over de quest ervoor. MET TWIJFEL ERIN: de Paladin-quests 93030/99187 (class alleen uit databases en
  zoekresultaten). NIET GETOOND: gidsen zeggen dat 92066 en 92070 Timbermaw Hold op Neutral vragen.
- **Andere bron voor de negen volgordes van timesaver.gg en wowforeverguides**: uitgezocht op 27 dec
  (`docs/forever/TALENT_BRONNEN_ANDERS_2026-12-27.md`), op 28 dec GEBOUWD: zie het bovenste blok.
- **Releasepoort nagekeken** (27 dec): class_check 0 FOUT, 0 NAKIJKEN. Sinds v6.1.0 veranderden bij de class-teksten alleen de tankregels van Warrior en Druid
  (ronde A en B, 25 dec) en de talentvolgordes (ronde A en B, 27 dec). OPEN vóór een release: Robs go, een
  versienummer, de releaseteksten, en `build_gather_seed` na zijn `/reload` in Forever.
- **"Do this now" in Quiet helpers GEBOUWD** (Rob via Sparring 27-12: *"Ja, het is handig. Die kunnen we ook in het venster zetten bij de settings"*): bovenaan
  "While levelling", keuze Auto / Always / Off, met "keep it up in a fight" eronder. Zelfde opslag als Settings en Blizzards paneel; tandwiel op het venstertje en
  `/mh donow` verversen de pagina ook. Rechtsklik en `FDONOW_OFF_HOW` noemen Quiet helpers. GEMETEN: hij stond ook al in MH's eigen All settings
  (kaart "SETWIN_C_FOREVER"), maar Rob vond hem niet. Nieuw veld `short` = de korte tekst op een smalle keuzeknop. Vertalingen van ons. Offline getest, niet in het spel.
- **Klus C stap 3: negen volgordes erbij** (`docs/forever/TALENT_ORDER_{A,B}{1,2,3}_*_2026-12-27.md`): Fury, Marksmanship, Survival, Assassination, Arcane, Fire,
  Demonology, Holy Paladin, Discipline. GEMETEN: ronde A en B hebben bij acht precies dezelfde lijst (script vergeleek ze), id's/rijen/voorwaarden kloppen in DB2 71619.
  Arcane is daarna door een blinde ronde B4 gelezen (TALENT_ORDER_B4_ARCANE): zelfde lijst, 51 van 51, wel allebei via zoektekst. ⚠️ Bijgewerkt 28 dec: acht van deze volgordes hebben nu een andere bron en Demonology is weg (bovenste blok). Holy en Discipline zijn healer-sets: onder 40 blijft de levelvolgorde
  (Retribution, Shadow), vanaf 40 of met "I heal dungeons from the start" de healervolgorde. `FTALENT_HEAL_NOORDER` komt nu nergens meer langs.
  **Subtlety en Elemental ook GEBOUWD**, dus op 27 dec hadden alle 27 richtingen een volgorde (sinds 28 dec 26). Subtlety = Wowhead (warstry, 24 dec): ronde A2 en Robs foto's van de pagina zijn op alle levels gelijk. Elemental kwam van wowforeverguides, sinds 28 dec van classicwowforever.com.
  guildorder.com verbiedt overnemen en is NIET gebruikt. OPEN 3: Blizzard kondigt class-wijzigingen in januari aan, dan opnieuw nalopen.
- **Plekken op de oude Classic-kaart HERSTELD** (a uit de Zygor-vergelijking; opdracht van Sparring op Robs vaste regel, Rob hoort het achteraf). Winter Veil in
  Stormwind (Khole, Wonderform Operator), Caretaker Alen, Jase Farlane, Miranda Breechlock en negen rares staan nu op hun Forever-punt van Wowhead. Craftsman Wilhelm blijft
  `unsure`. Mazzranache, Boulderheart, Rohh en Kazon zijn niet bewezen en dus niet verplaatst. Nieuwe controle: `run forever_frames` (internet nodig, niet in de lint);
  **draai hem na elke nieuwe Forever-plek en na `rares_build.py`**. Details: deel 3 van het verslag hieronder. In het spel gezien (Robs foto's, 27 dec): de Wonderform Operator (67.73,71.60) en Khole (62.30,70.42), die hebben geen "~" meer. De rest nog niet, en ook de gids `/mh winterveil` en de MH-pijl na de fix niet. b (dungeonquests) is daarna gebouwd, zie hieronder; Shaman 95753 niet.
- **Zygor Forever naast onze data gelegd** (opdracht van Sparring, niet van Rob): `docs/forever/ZYGOR_VERGELIJKING_2026-12-27.md`. GEMETEN op dat moment:
  (1) Alcaz Prison, Blackmaw Hold en The Shaper's Terrace hebben geen questlijst in MH (44 quests), en er missen losse quests bij Razorfen Downs, Uldaman en
  Maraudon. (2) Een aantal plekken staat nog op de oude Classic-kaart, vooral in Eastern Plaguelands: acht npc's zeker (vier rares, drie verkopers, Miranda
  Breechlock), negen rares waarschijnlijk, en twee npc's van Winter Veil in Stormwind. De omrekening komt uit DB2, tegenproef gedaan. ⚠️ `rares_build.py` zet de oude punten anders terug.
  Reparateurs, stadsplekken en trainers: geen verschil. Vullen en herstellen alleen via eigen bronnen, na een ja.
- **`tools/fcq_check` hersteld**: hij gaf 170 fouten doordat de testomgeving geen `unpack` kende (het spel wel). Nu 0 fouten op 1,1 miljoen stappen, en
  elke class draait apart naast de andere: 73 in plaats van 248 seconden.

## ▶▶▶ 27 dec (Bouwchat 27-12) — ochtendronde (26 dec niet gewerkt)
- **PTR-wachter is goed**: zijn regels van 26 en 27 dec staan op `main` (4d1949d, 03ff066; GEMETEN). De nieuwe zijtak
  `claude/festive-newton-eo3yxr` heeft niets dat niet op `main` staat. Klus 1b van 25 dec is daarmee klaar.
- Wachters en nachtcontrole: niets nieuws dat MH raakt. Builds gelijk, snapshot actueel. Open blijven de twee punten van 20 dec (TOC 16002 en
  SuperTrack; SuperTrack zie nu 31 dec bovenaan), voor als 1.60.2 live gaat, en de twee van 19 dec (Camping-tekst, gratis Apprentice Riding).
- **Nieuw antwoord in de Forever-vragenlijst (F4, cijfer 5)**: wil talentadvies bij elk level. Dat zit er al in, maar deze speler vond het niet. Zie `SURVEY_RESULTS.md`.
- **Kandidaat, niets gebouwd**: HandyNotes: WoW Forever v8 heeft twee rares die MH mist (GEMETEN: npc 10820 Duke Ragereaver, Eastern
  Plaguelands; 1849 Dreadwhisper, Western Plaguelands) en bij veel rares wat ze laten vallen. Niet naast Wowhead gelegd.
- **Zygor Forever** is weer veranderd (versie blijft 1.6): quests Strange Pylons (92914) en Fragments of the Pylons (96010) in de dungeongidsen,
  de Horde-route 50-51, en meer. Later op 27 dec naast onze data gelegd, zie het blok bovenaan. De kopie staat al op de nieuwe stand.
- **Twinmap 1.14.0** staat in de map (was 1.13.0). GEMETEN door lezen: `Register`, `Has` en "actions" bestaan nog in `Api.lua`. Niet in het spel gezien.
- `SITE_SEIN.md`: de zes dingen van 25 dec stonden er niet in, nu wel. De ideeënbus heeft twee nieuwe voorstellen (onderaan `IDEEEN.md`).

## ▶▶▶ 25 dec (Bouwchat 25-12) — vier kerstklussen (Robs ja via Sparring 25-12: *"hij mag het nu al doen … ga door tot je echt niet meer zonder me kan"*)
- **1a. Zes oude PTR-regels staan op main**, op datum. Zijtakken staan er nog. Gelezen, per regel (GEMETEN in de code, tenzij anders gezegd):
  18 nov en 30 nov: ingehaald (12.1.7 is live). 8 dec: niets (piratenraid zonder naam of datum). 13 dec: Riptide 8 s en Chain Heal 50% kloppen al in
  `ForeverHowToPlay.lua`; Iron Will, manakosten en Mortal Strike-getallen noemen we niet. 17 dec: **Forever Hardcore gaat 4 feb 2027 live en MH weet er niets
  van** (o.a. het doodscherm met corpse run, en de tip over Divine Intervention: "you die yourself"): zie `IDEEEN.md`. 20 dec: Sunder en Expose Armor worden één effect
  op de PTR 1.60.2, Bastion alleen Physical; pas nakijken als dat live gaat.
- **1b en 1c TOEGEPAST** (Rob zelf in de bouwchat: *"pas het wachter-voorstel"*). 1c: `REGIE.md` hoofdstuk 6 stap 2, de regisseur kijkt nu ook
  op de zijtakken. 1b (de opdracht van de PTR-wachter): Rob plakte hem zelf (*"geplakt"*, 25 dec), want een chat mag die routine niet
  wijzigen. GEMETEN: de nieuwe tekst is teruggelezen en staat er goed in. Ook verouderde regels eruit: het zoeken naar een PTR van 12.1.5 en BlizzCon van
  september; hij volgt nu 12.2. **Nakijken 26 dec na 05:40:** staat zijn regel op `main`? Oorzaak GEMETEN voor 25 dec: de cloud geeft elke run een eigen tak en de wachter volgde die regel in plaats van "push naar main".
- **2. Stats om te tanken (Forever)**: `docs/forever/TANK_STATS_AB_2026-12-25.md`. GEBOUWD: de regel "Stats for tanking" bij Warrior en Druid (Level and
  tank) zegt nu Stamina, armor, Agility, in alle talen die dit venster heeft (vertalingen van ons). Niet in het spel gezien. Open meting: leest MH de groene "+Armor"-regel?
- **8. Stad intikken = "Route to <stad>" bovenaan, GEBOUWD** (Forever; Robs woorden in `IDEEEN.md`). `SearchRows` in `ForeverOverview.lua` maakt per plaats
  van "Which city?" twee rijen: de route en de stad zelf. `NavSearch.lua` kreeg een extra veld `match` (zoeken op de stadsnaam in plaats van op de
  tekst van de rij); Midnight-rijen hebben dat veld niet. Rob 25 dec: het intikken werkt. Klik en knop gaan allebei door `ns.ForeverCityArrow`; lukt de pijl niet of ben je er al, dan
  staat dat 20 seconden onder de naam van de stad. Nieuwe tekst `FOV_FIND_CITY_NOWAY` (vertalingen van ons). Meteen hersteld: een andere
  zoekhit liet Find op "Which city?" staan. Offline getest, niet in het spel gezien.
- **9. Winter Veil-cadeaus kloppen nu** (Robs meting, via Sparring 25-12). `FWV_GIFTS` noemt in alle talen het cadeau per level: 1, 10, 20 en 40, met de namen
  uit de client (zinnen vertaald door ons; esMX heeft een eigen regel). Inhoud alleen bij 1, 10 en 20. Id's en bronnen: onderaan
  `docs/forever/WINTERVEIL_B_2026-12-17.md`. OPEN: het uur (2027; ze lagen er al in de ochtend), 99145, en een cadeau van "level 60" dat Rob zag: geen bron kent het, dus niet in de gids.
- **5. Alleen uitgezocht, niets gebouwd**: `docs/forever/DALARAN_SLEUTEL_EN_FEESTEN_2026-12-25.md`. Lunar Festival 2 tot 16 feb 2027, Love is in the Air 11 tot
  16 feb (GEMETEN in de Forever-client; Blizzard heeft nog niets aangekondigd). Rob zei ja op de feesten (*"b en ja"*, via Sparring): begin eind januari 2027,
  Lunar Festival zonder de Elder-route, eerst data en quests opnieuw nakijken. Zie `IDEEEN.md`.
- **6. Sleutel van City of Dalaran GEBOUWD** (besluit van Sparring 25-12 namens Rob, geen uitspraak van Rob zelf). Bovenaan de bazengids van City of
  Dalaran (`info` bij [2959]; `ForeverDungeonGuide.lua` toont die regels nu ook bij dungeons): Horde = sleutel, quest, één per groep volgens spelers;
  Alliance = eerlijk "niet zeker". Quest 96984 staat in de Horde-lijst, zonder NPC of plek (die is niet gemeten). Vertalingen van ons, namen uit de
  client. ⚠️ De rij is met de hand in `ForeverDungeonQuestsData.lua` gezet en staat ook in het script (`QUEST_EXTRA`): niet opnieuw gegenereerd,
  want dan komt ook alle nieuwe Zygor-data mee. Horde-tekst GEZIEN door Rob (25 dec, screenshot, geen oordeel); Alliance en de questlijst niet.
- **7. Protection Warrior: tanken voorop, GEBOUWD** (Rob via Sparring 25-12: *"b en ja"*). `BY_TREE.WARRIOR[3]` in `ForeverMainStats.lua`: Stamina 1, Agility
  0,5, Strength 0,5, Attack Power 0,23, Armor 0,03. Alle getallen AFGELEID. Geldt voor de tooltip, de questbeloning en Do this now; What to press leest nu
  dezelfde rij en How you play zei het al zo. Arms, Fury en zonder richting: gelijk gebleven. Geen nieuwe zinnen nodig: de regel wordt gemaakt uit
  teksten die al vertaald zijn. Niet in het spel gezien.
- **3. Healing Potion op Twinmap**: `StoneLines` in `ForeverHowToPlay.lua` gaf wel het plaatje aan ons eigen paneel, maar geen itemnummer en geen
  toets aan `ns.ForeverOrderInfo`. Nu wel, ook voor de Healthstone. GEMETEN: Twinmap neemt `item` aan (`Api.lua`). Niet in het spel gezien.

## ▶▶▶ 25 dec (Bouwchat 25-12) — ochtendronde, geen bouwwerk
- `run event_snapshot --write` gedaan (live 71586, ptr 71238, forever 71619; GEMETEN).
- **Zygor heeft veel nieuwe gidsdata** (zelfde versienummers, 9.6 en 1.6). Midnight: `ZygorLevelingCommonMID.lua` +8404/-6523. Forever: o.a. gidsen voor
  Alcaz Prison, Blackmaw Hold en Shaper's Terrace, mounts, pets, en beroepen verplaatst naar één bestand. Forever is op 27 dec naast onze data
  gelegd (`docs/forever/ZYGOR_VERGELIJKING_2026-12-27.md`), Midnight NIET. (PTR-wachter: zie het punt hieronder.) ⚠️ De kopie van `zygor_watch` staat al op de nieuwe stand: een nieuwe run toont dit verschil niet meer. Vergelijk met de gidsen zelf.
- **PTR-wachter pusht soms alleen naar een zijtak** (`claude/keen-thompson-*`), niet naar main. Zijn regel van 25 dec is overgezet (367368f). GEMETEN:
  nog zes regels stonden alleen op een zijtak: 18 nov (572923f), 30 nov (1bfe661), 8 dec (cb75789), 13 dec (82af63e), 17 dec (41535f4), 20 dec
  (64915c5). Later op 25 dec overgezet, zie hierboven. "Geen regel op main" betekent bij hem dus niet "niet gedraaid": kijk ook op de zijtakken.

## ▶▶▶ 24 dec (Bouwchat 24-12) — "elke baas heeft een tip per rol" klopte niet, tekst VERBETERD, alleen op main, na 6.1.0
Gevonden door de site-chat, doorgegeven door Sparring 24-12 (valt onder Robs vaste ja voor bevestigde fouten).
- **GEMETEN** (databestanden geladen in Lua): 291 bazen op 31 kaarten; 83 met tips voor drie rollen, 101 voor twee, 72 voor één, 35 zonder.
  Tank 157, Healer 196, Damage 170. Elke baas heeft wel een algemene tip.
- **Verbeterd**: `CURSEFORGE_DESCRIPTION.md` (Role Call), `CHANGELOG_600_1`, de tooltip `FDG_ROLE_BTN_PICK` in 7 talen (vertalingen van ons),
  `docs/SITE_SEIN.md` (6.0.0).
- **Bewust gelaten**: `docs/CURSEFORGE_6.0.0.md`, het archief van wat toen op CurseForge kwam. De fout staat dus nog in die oude release-tekst.
- ✅ **Geplakt op CurseForge**, Rob 24 dec: *"is reeds geplakt :)"* (zijn woord, niet zelf nagekeken). De tooltip is niet in het spel gezien; `/reload` is genoeg.

## ▶▶▶ 24 dec (Bouwchat 24-12) — namen uit de spelersteksten GEBOUWD, alleen op main, na 6.1.0
Rob (via Sparring 24-12), op "Zal ik de bouwchat je naam uit deze twee teksten laten halen?": *"Ja doe maar"*. Gaat mee met de volgende update.
- **Weg in alle talen**: "(Rob, …)" in `DELVE_TIP_LABYRINTH_BOSS` en `RITUAL_BOSS_GERLOK_STEPS`. Bron staat nu in een comment.
- **Ook gevonden, zelfde behandeling**: spelersnaam Carola in `DELVE_TIP_LABYRINTH_BOSS` en `CODEX_LABYRINTH_BODY` (waar de zin een naam nodig had:
  "een speler"); "the profile Rob uses" in `DETAILS_INTRO` is nu "the profile the maker of Midnight Helper uses"; 9 regels in `Modules/`
  (vooral diagnose in de chat, zoals "tell Rob") en 2 plekken in de bron ervan (`data/consumables_wowhead.json`, `tools/forever_repair.py`).
- **Bewust gebleven**: bedankjes aan spelers in What's new (`CHANGELOG_*`), "Blizzard, 18 Dec" als bron, de GitHub-link en codecomments.
- **Lint [37], HARD**: Rob, Cisca, Carola, René, Sparring, Bouwchat of Huijting in een Lua-string, `RELEASE_NOTES.md` of `CURSEFORGE_DESCRIPTION.md`.
  Een nieuwe spelersnaam kent hij niet: die moet in `PEOPLE_RX`.
- GEMETEN: 471 bestanden, 0 treffers meer; drift 0. Niet in het spel gezien. Vertalingen van ons. `/reload` is genoeg.

## ▶▶▶ 24 dec (Bouwchat 24-12) — RELEASE 6.1.0, Robs go: *"reload gedaan en wat mij betreft go !!"* (via Sparring 24-12)
✅ **Uit**: tag v6.1.0 op 690dc42, gewone release, geen beta. Beide zips staan op CurseForge (GEMETEN 24 dec 08:24 UTC, details in
`docs/SITE_SEIN.md`, bovenaan). `CURSEFORGE_DESCRIPTION.md` is door Rob op de CurseForge-pagina geplakt (24 dec).
- **Klaar**: versie 6.1.0 in beide tocs, `RELEASE_NOTES.md` = `docs/CURSEFORGE_6.1.0.md`, CHANGELOG_610_1 t/m _11, `CHANGELOG.md`,
  `CURSEFORGE_DESCRIPTION.md` (Rob plakt die zelf op CurseForge).
- **Kerstgroet**: bovenaan de release-tekst (Engels) en als eerste regel onder "Version 6.1.0" in What's new, in 8 talen
  (`CHANGELOG_GREET_2026`, veld `greet` in `Modules/Changelog.lua`). Vertalingen van ons. Wie een nieuwe keuze krijgt (de infobalk) ziet eerst
  het keuzevenster en de groet pas na "What else is new?" (AFGELEID uit `NewChoices.lua`).
- **Twinmap 1.13.0**: GEMETEN door lezen, `ForeverTwinmap.lua` past nog; `Api.lua` van Twinmap is niet veranderd.
  Robs screenshot 24 dec: het paneel What to press werkt, met rolknoppen, ✓, statsregel en de nieuwe Druid-teksten. Volgens de ingang is 1.13.0
  geïnstalleerd; de versie staat niet op de screenshot. Gezien, niet goedgekeurd.
- **Poort**: class_check 0 FOUT, 0 NAKIJKEN (24 dec). Controleronde A+B op de nieuwe class-teksten: `docs/forever/RELEASEPOORT_610_{A,B}_2026-12-24.md`.
  Allebei klaar. Goed: Ramtusk-tip en de koppeling rol -> stats. FOUT en meteen verbeterd in 7 talen: `KEYGUIDE_FORMS(_HEAD)` en
  `FBLOCK_FG_SW_DESC` zeiden dat een heal in Bear/Cat niets doet en dat de knop een ? toont. C, de dispel-toetsen en Rebirth/Revive halen je
  juist uit de vorm (GEMETEN in code). Vertalingen van ons.
- **24 dec, tooltips in de Gear check (Midnight)**: `ns.FillGearEnchantTooltip` (GearEnchantCheck.lua) vult, `SidePanel.lua` toont (`tooltip=` op een
  regel met `onClick`). Advies = de tekst van `Recommend`, geen tweede tabel. Komt itemdata te laat binnen, dan tekent hij opnieuw, hoogstens 8 keer.
- **24 dec, infobalk (Midnight)**: level weg op max level, blijft als het het enige gekozen deel is. Forever ongewijzigd.
  Allebei ✅ Rob 24 dec: *"Dus goed gekeurd"* (rode regel en level gezien). Nog niet door Rob gezien: groene en oranje regel, de klik.
  Getest buiten het spel met de echte modules in 8 talen. Vertalingen van ons. Geen nieuwe bestanden: `/reload` is genoeg.
- **Open, geen fout** (na de release): bij Warrior Protection zegt "Do this now" Strength, Agility (levelen) en What to press de tankrij. De regel bij de
  beer (armor vóór Stamina) is op 25 dec verbeterd, zie klus 2 bovenaan.
- **Verzamelplekken**: na Robs `/reload` in Forever opnieuw gemaakt, 179 plekken op 10 kaarten (was 164 op 9).

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — Forever: beste stats per rol in "What to press", ook op Twinmap GEBOUWD, wacht op Robs test
Klus 21 van Sparring 21-12. Alleen op main, alleen Forever. Geen nieuwe bestanden: `/reload` is genoeg.
- **Eén regel onder de volgorde** (`FORDER_STATS_FMT`), klein en gedimd: "Best stats as Bear: Stamina, then Armor, then Agility." Hij hoort bij
  de rol die getoond wordt, ook bij Automatic, en verandert mee met de rolknop. Op Twinmap dezelfde regel, als tekst die omloopt.
- **"Do this now", de tooltip en de quest-hint volgen nog steeds de richting.** `ns.ForeverStatDef` is niet aangeraakt.
- **Eén bron**: `ns.ForeverRoleStatDef(token, tree, form)` in `ForeverMainStats.lua` kiest een rij uit de bestaande tabellen, en
  `ns.ForeverStatOrder` in `ForeverDoNow.lua` is het stuk van `StatSentence` dat de volgorde maakt. Geen tweede tabel.
- **Welke rij**: Bear en Cat hun eigen Feral-rij; Prot Paladin zijn tank-rij; Prot Warrior de tank-rij van "When you tank"; geen eigen rij
  (Arms, Fury, Rogue, Beast Mastery, Marksmanship) = de class-rij. Fury vóór Whirlwind toont Arms, dus ook de regel zegt Arms.
- **Geen regel** als er geen rol getoond wordt: onder level 10 (het blok voor de eerste levels) en bij de kale class-volgorde (Druid zonder
  richting en zonder vorm, of Feral die nog geen vorm kent). Daar is geen zekere rij: een lage Druid cast, maar zijn class-rij zegt Strength.
- **De zin over Stamina bij gelijke stand** staat er bewust niet bij: die blijft in "Do this now". Zo blijft het één regel.
- `/mh order why`: de regel, welke rij en waarom, of waarom er geen is. Werkt ook met ons paneel uit.
- **Oude fout meegerepareerd** (`RoleLabel`): in het Russisch waren de rolnamen van de Cat en de Shadow Priest afgekapt tot een kapot teken, ook op
  de rolknoppen.
- Bijeffect op Twinmap: het paneel heeft hoogstens 30 blokken en deze regel is er één. Op volle schermen verliest daardoor soms één situatie
  meer zijn spell-plaatje (test: 3992 i.p.v. 3156 situaties, over 6600 schermen). De zin met de toets blijft altijd staan.
- GEMETEN buiten het spel, echte modules: 6600 schermen per taal, 8 talen, 0 fouten. "Do this now" is letterlijk gelijk aan ervoor.
- NIET gemeten: niets in het spel gezien; hoe de regel eruitziet in ons eigen paneel (de lange caster-zinnen lopen daar over meer regels).
- Vertalingen van ons (nl, de, fr, es, pt, ru).

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — Forever Druid: Mark of the Wild en Thorns op een voorbijganger vanuit elke diervorm, en terug GEBOUWD, ✅ Rob getest in Bear, Cat en Travel
Klus 20 van Sparring 21-12. Alleen op main, alleen Forever. Geen nieuwe bestanden: `/reload` buiten een gevecht is genoeg, de macro's
worden daarna vanzelf herschreven.
- **Shift-X en Shift-Z** (vlag `formBuff` in `ForeverBlock_Druid.lua`, beide tabellen; `FormBuffBody` in `ForeverBlock.lua`), alleen met
  mouseover aan en buiten een gevecht: vriend onder de muis = één druk haalt je uit Bear, Cat, Travel of Aquatic en geeft de buff.
- **Terug**: de volgende druk zonder iemand onder de muis zet je terug in die vorm. Mét iemand onder de muis bufft hij die ook. De vorm is
  vergeten zodra je zelf een vorm kiest, of na 20 seconden. Dan doet de toets weer zijn gewone spell. Eén geheugen voor beide toetsen.
- Niemand onder de muis in Bear/Cat, of een gevecht in Bear/Cat: niets, zoals altijd (Robs wens van 27 nov).
- **Hoe**: verborgen secure knop `MHBuff` (type="spell", net als `MHDruidHeal`) + `/cancelform [vriend onder de muis]` + `/stopmacro` voor de
  vorm-bewaking + `/cast`. De nummers van de vormen komen uit de client. Moonkin en Tree Form worden nooit verlaten: daar mag de buff.
- Mouseover uit: macro letterlijk hetzelfde als voorheen.
- **Wild Buffs** (macro-venster): gaat buiten een gevecht nu zelf eerst uit een diervorm. **MH Smart Buff**: idem, alleen voor een vriend onder de
  muis of als target. Daardoor past bij een Druid met een vorm de hint "zet je muis op iemand" niet meer (255 tekens): niemand = stil.
- Icoon: met mouseover aan blijft het plaatje van deze twee toetsen in Bear/Cat staan, want de toets kan daar nu iets doen.
- `/mh formbuff`: vormen, knop, onthouden vorm, laatste klik, de macro per toets en waarom; ook in `ns.db.foreverFormBuffProbe`.
- GEMETEN: buffs en vormen hebben elk 1,5 s global cooldown (DB2 71619), dus terug in dezelfde druk kan niet. Buiten het spel, echte modules
  met een nagebouwde macro-speler: 60.225 controles, 0 fouten; 7 talen, hoogstens 255 bytes; alle andere toetsen ongewijzigd.
- Alleen ruRU met Gift of the Wild geleerd én Moonkin: te lang, dan wel de buff maar geen weg terug.
- NIET bekend: waarom de buff in Travel Form eerst niets deed (vormgegevens zijn gelijk aan Bear). De `/cancelform` omzeilt dat.
- ✅ GETEST door Rob in het spel, 23 dec avond (via Sparring 21-12): *"buffen werkt in beer, kat en travel, en terug ook"*. Dus `/cancelform` lost Travel op en `MHBuff` werkt.
- NOG NIET gemeld: Aquatic Form, Shift-X en Shift-Z apart, Bear zonder iemand onder de muis (niets), in een gevecht (niets), Wild Buffs en
  MH Smart Buff vanuit een vorm. Een vriendelijke NPC onder de muis telt ook als vriend. Vertalingen van ons.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — Forever: rolknoppen en trainerknop in onze Twinmap-panelen, uitleg niet meer afgekapt GEBOUWD, ✅ Rob getest: rolknoppen in What to press
Klus 19 van Sparring 21-12. Alleen op main, alleen Forever. Geen nieuwe bestanden: `/reload` is genoeg.
- **What to press op Twinmap**: de rolknoppen van ons eigen paneel, via dezelfde deur (`ns.ForeverOrderRoleClick`), geen tweede opslag.
  Een ✓ staat voor de rol die nu getoond wordt. Koos je zelf, dan komt er een knop "Automatic" bij (`FTWIN_BTN_AUTO`, nieuw).
  Werkt ook als ons paneel in het spel uit staat.
- **Volgende baas op Twinmap**: Tank/Healer/Damage via `ns.ForeverGuideRoleClick`, met dezelfde regel als de kleine bazenkaart
  (baas heeft rol-tips, class heeft minstens 2 rollen).
- **Schakelaar "Role buttons"** uit = ook op Twinmap geen knoppen. Dat breekt Robs geval niet: het paneel uitzetten
  (`foreverOrderPanel`) is een andere instelling dan die schakelaar (`foreverOrderRoleBtns`). Staat hij uit, dan doet een keuze niets.
- **Trainerknop** (`HOME_FOREVER_BTN_GO`): onderaan, alleen als je nu iets kunt leren en MH een trainer weet. Roept
  `ns.ForeverTrainerGo` aan. In die keten staat niets beschermds (GEMETEN in de code).
- **Uitleg onder "When needed"**: Twinmap houdt een rij op één regel en kapt af; een los tekstblok loopt om (GEMETEN in de broncode
  van de app, `Ext.svelte`). Dus: rij met spell en toets, daaronder de hele zin. De toets staat niet dubbel in de zin.
  Bij Keep on staat de opmerking ook onder de lijst. Nooit meer een zin in `note`.
  Hoogstens 30 blokken per paneel: past het niet, dan krijgen de laatste situaties alleen de zin, met de toets erin.
- `/mh twinmap` toont de knoppen, waarom ze er niet zijn, en de laatste klik met de uitkomst.
- GEMETEN buiten het spel, echte modules: 6600 schermen per taal, 8 talen, 0 fouten; elke zin staat er heel. Kliks nagedaan via `act`.
- AFGELEID: het ✓-teken en een lijst zonder titel zien er goed uit in de app; het spel neemt de trainerpijl aan bij een klik vanuit de app.
- ✅ GETEST door Rob, 23 dec avond (via Sparring 21-12): *"rolknoppen op Twinmap werken ook, de lijst verandert mee :)"* (What to press).
- NOG NIET gemeld: de knop "Automatic", de rolknoppen in Next boss, de trainerknop, de hele zinnen onder "When needed", het ✓-teken, en of
  het werkt met ons paneel in het spel uit. Vertalingen van `FTWIN_BTN_AUTO` zijn van ons.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — Forever: Tools, Alle commando's en Wat is wat in de stijl van het instellingenvenster GEBOUWD, wacht op Robs blik
Klus 17 van Sparring 21-12. Alleen op main, alleen Forever. Geen nieuwe bestanden: `/reload` is genoeg.
- **Tools**: drie kaarten (Buttons & bars, Out in the world, General). Per tool naam, uitleg, commando en een knop Open/Close.
- **Alle commando's**: groepen links, kaarten rechts, uitlegbalk onderin. Een klik op een regel zet het commando in het chatvak.
  De eerste groep is gesplitst in vier kaarten (`CMD_CARDS`): Windows, Keys & macros, Questions, Other.
- **Wat is wat**: zeven groepen links (`WIW_GROUPS`), "Show me" per onderwerp, schuifje "Show all classes".
- **Zoeken** op Alle commando's en Wat is wat: elk getypt woord moet raken, telling per groep, "Open this group", x of Escape maakt leeg.
  De zoekbalk bovenin het venster (`SearchRows`) is niet aangeraakt.
- Bouwstenen: `Modules/SettingsWindow.lua` (MakeRow, PaintRow; een rij kan nu een tweede tekst en een wisselende knop hebben) en
  `BuildCardPage`/`FillCardPage` in `Modules/ForeverOverview.lua`. Extra's en Vragen tekenen nog met de oude lijst (`BuildListPage`).
- Nieuw onderwerp, commando of tool zonder plek in de tabellen: komt op de laatste kaart, raakt niet kwijt.
- GEMETEN buiten het spel, voor en na gelijk: 10 tools; 47 commando's (48 met MF Nameplates); Wat is wat 35 voor een Paladin, 39
  Hunter, 36 Mage, 36 Rogue, 35 Druid, 41 met alle classes. Naam, tekst en wat de klik doet zijn per regel gelijk.
- GEMETEN buiten het spel: 9 talen, beide indelingen, niets afgekapt of over elkaar. Stille hulpjes en het instellingenvenster
  opnieuw getest met de nieuwe bouwstenen: goed, op de bekende `SETWIN_OPEN_TIP` na (zie klus 14, alleen gebruikt in Forever).
- NIET gemeten: niets in het spel gezien. Drie nieuwe teksten (FOV_G_WORLD, FOV_G_FIGHT, CMDLIST_SHORT_PROBE); vertalingen van ons.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — infobalk klikbaar (✅ Forever getest, Midnight open), twee schakelaars op de goede plek, kratten in twee groepen GEBOUWD
Klus 16 van Sparring 21-12. Alleen op main. Geen nieuwe bestanden: `/reload` is genoeg.
- **Infobalk** (`InfoBar.lua`, beide spellen): level opent je karakter, tasvakjes openen je tas, gear in Forever = de pijl naar de
  dichtstbijzijnde reparateur (`ns.ForeverRepairGoNearest`). Goud, coördinaten, fps en ping doen niets.
- Level en tas gaan NIET via onze eigen code (`ToggleCharacter`/`OpenAllBags` geven taint, 25 nov). Over dat deel ligt een
  onzichtbare secure knop (naast UIParent, weg in een gevecht) die op de eigen knop van het spel klikt: `CharacterMicroButton` en
  `MainMenuBarBackpackButton`. Bestaat die knop niet, dan noemt de tooltip de toets. Plaatsen gebeurt alleen buiten een gevecht.
- Midnight: MH kent daar geen reparateurs. Sinds klus 18 (23 dec) opent een klik op gear daar het karaktervenster, langs dezelfde
  secure weg als level. Tooltip en `/mh infobar why` zeggen dat; de tekst INFOBAR_GEAR_NOREPAIR is weg in alle talen.
- Losse tassen: een klik opent alleen de rugzak, Shift+klik alles (zo doet de knop van het spel het).
- **Schakelaars**: infobalk staat nu ook op de pagina achter het tandwiel, kaart "Buttons & bars". `mh_quickBar` verhuisde in
  `/mh settings` naar On-screen buttons. De oude kaart heet nu "Minimap & auction house" (Forever: "Minimap").
- **Kratten** (`ForeverCrates.lua`): twee groepen met een eigen kop en een eigen telling: kratten die je hebt en nu kunt vullen, en
  kratten waarvoor je alleen de spullen hebt. Ook in `/mh crates`. De afgekapte zin "you do not have this crate yet" is weg.
- GEMETEN in Blizzards broncode: wat die twee knoppen doen. GEMETEN buiten het spel (nagemaakte vensters, beide spellen, 9
  talen): elk deel, slepen, Shift+scroll, rechtsklik, geen klik in een gevecht, breedte van de kratten-teksten.
- GETEST in Forever, Rob 23 dec (via Sparring 21-12), letterlijk: *"klikken werkt, geen foutmelding in gevecht (getest in forever)"*. Dat bewijst niets voor Midnight:
  daar is "geen taint" nog AFGELEID en is er niets in het spel gezien. Vertalingen zijn van ons.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — Forever: paneel "What to press" op Twinmap (✅ Rob: staat er en werkt) + drie foutjes GEBOUWD, foutjes wachten op Robs blik
Klus 15 van Sparring 21-12. Alleen Forever, alleen op main. Geen nieuwe bestanden: `/reload` is genoeg.
- **Twinmap-paneel** (`ForeverTwinmap.lua`, tweede `Panel`, sleutel `press`). De inhoud komt uit `ns.ForeverOrderInfo()` in
  `ForeverHowToPlay.lua`. Die gebruikt dezelfde `OrderData` als ons eigen paneel, dus er is geen tweede kopie van de logica.
  Het werkt ook als ons eigen paneel uit staat.
- Twinmap staat stil in een gevecht. Daarom: bij Keep on de HELE lijst (niet "wat je nu mist"), en de rol staat boven de volgorde.
- Verversen: `ns.ForeverOrderPanelRefresh` zet alleen een vlag; de tik van 1 seconde kijkt dan, en verder elke 5 seconden
  (toetsen hebben geen eigen seintje). Alleen als het paneel open staat en je niet vecht. Twinmap hoort het pas als er iets anders is.
- `/mh twinmap` toont het paneel, de rol met de reden, en waarom het leeg is. De feed "Do this now" is NIET aangeraakt (Rob wil hem groot).
- Weggelaten: de lange uitleg die bij ons alleen in een tooltip staat.
- **Trainer** (`ForeverTrainer.lua`): 34 spells waarvan rang 1 een talent is (Insect Swarm, Pyroblast, Mortal Strike…) staan in
  `TALENT_FIRST`. Hun hogere rangen krijgen bij het laden vanzelf `tal`. Heb je het talent niet, dan zie je ze nergens meer.
  Ook nieuw: wacht rang 3 op rang 2 die zelf al wacht, dan staat er één regel in plaats van twee.
- **Find-pagina** (`ForeverOverview.lua`): de twee knoppen delen de ruimte naar de lengte van hun tekst.
- **3D-plaatje** (`ns.ForeverStyle.Beside`, voor de Boss guide én de rares): zoekt een plek die "Do this now" en What to press
  niet bedekt. Is nergens plek, dan kiest hij de plek die het minst bedekt.
- GEMETEN buiten het spel, echte modules: paneel 6600 schermen per taal (9 classes, 60 levels, 2 lay-outs, alle rollen) in 8
  talen, 0 fouten tegen de grenzen van Twinmap, nooit leeg. Trainer: 0 regels "X: first X" zonder reden (eerst tientallen).
  Talenten: DB2 TraitDefinition, build 1.60.1.71619. Knop Engels: letter 10, niet meer afgekapt; andere talen 10-13.
- GEZIEN door Rob 23 dec (via Sparring 21-12): het paneel staat op Twinmap en werkt, mét spell-plaatjes. Zes van de acht
  uitlegregels waren afgekapt; opgelost in klus 19 (zie boven). De drie foutjes heeft hij nog niet gemeld.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — Forever: Stille hulpjes in de stijl van het instellingenvenster GEBOUWD, wacht op Robs blik
Klus 14 van Sparring 21-12. Alleen Forever (het venster `/mh settings` zelf hoort er in beide spellen hetzelfde uit te zien).
Alleen op main. Geen nieuwe bestanden, geen nieuwe teksten: `/reload` is genoeg.
- `SettingsWindow.lua` geeft zijn bouwstenen nu door als `ns.SettingsKit` (`NewView`, `LayoutCards`, `PaintInfo`, `ShowRow`…).
  Er is geen tweede kopie: het instellingenvenster en Stille hulpjes tekenen met dezelfde code.
- `ForeverOverview.lua`: `BuildQuietPage` heeft groepen met een plaatje, kaarten in twee kolommen, schuifjes en een uitlegbalk.
  `QUIET` blijft de bron. `QUIET_GROUPS` zegt alleen wáár een rij staat; een rij die daar niet in staat, landt vanzelf op de
  laatste kaart van de groep van zijn kop. Een nieuwe schakelaar hoef je dus alleen in `QUIET` te zetten.
- Gelijklopen: `ns.SettingChangedByName` (overzicht → instellingen) en `ns.ForeverSwitchesChanged` (andersom).
  Ook "zet dit uit" (`SwitchOffMenu.lua`) roept de eerste aan.
- Anders dan eerst: de twee keuzes (upgrade oppakken, grootte van de pijl) waren een knop die je doorklikte. Nu is het een
  menu met alle waarden. Zelfde waarden, zelfde opslag. De tekst `FOV_TIP_CYCLE` wordt niet meer gebruikt; hij staat nog in de packs.
- GEMETEN (proef buiten het spel met de echte lettertypes, 9 talen × 2 lay-outs, elk ruim 1150 controles, alles goed): 77
  schakelaars + 2 keuzes + 4 knoppen = 83; 82 op kaarten + de resetknop. Zelfde functies en waarden als de oude pagina. Zoeken
  springt, licht op en zet de rij in beeld. 24 schakelaars staan in beide vensters en volgen elkaar. Geen tekst over elkaar.
- GEMETEN: het instellingenvenster houdt 110 instellingen (Midnight) en 58 (Forever). In Midnight is `SETWIN_OPEN_TIP` in
  de/fr/es/pt/ru nog Engels; die tekst is niet aangeraakt en wordt alleen in Forever gebruikt.
- AFGELEID: dat het er in het spel net zo uitziet. NIET gemeten: niets in het spel gezien, ook niet tijdens een gevecht.
- De pagina's Tools, Alle commando's en Wat is wat volgden in klus 17: zie bovenaan.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — delves: geen verhaal van gisteren meer, Tal'aman is geen Atal'Aman HERSTELD, wacht op Robs blik
Klus 13 van Sparring 21-12. Alleen Midnight, alleen op main. Geen nieuwe bestanden: `/reload` is genoeg. **Verandert Engels.**
- `DelveBossShowcase.lua`, `GetStoryDayKey`: de dag van een verhaal is nu het uur van de volgende dagelijkse reset
  (`C_DateAndTime.GetSecondsUntilDailyReset` + `GetServerTime`), niet meer de datum van de pc. `poiStoryCache` (kende geen dag) is
  weg. Na de reset is het verhaal "nog niet bekend" tot de kaart het nieuwe geeft. Geeft de client geen bruikbare tijd: ook "niet
  bekend". Een run die over de reset heen loopt, houdt zijn eigen verhaal. Verhalen die al bewaard waren met een datum tellen
  één keer niet mee; ze worden niet gewist.
- **AFGELEID: dat het verhaal op de dagelijkse reset wisselt.** Bronnen (wiki, Blizzard, DailyDelve) zeggen alleen "elke dag";
  Robs SavedVariables hebben er geen bewijs voor (166 runs, 1 met een verhaal). De testlijst heeft een punt dat dit meet.
- `DelveTipsData.lua`, `namesMatch`: een deel van een naam telt alleen nog als het hele woorden zijn (`containsWords`).
- GEMETEN (proef buiten het spel, 12.1.7.71586, 8 talen): van alle plaatsnamen verandert alleen Tal'aman. Echte delve-plekken
  44 van 44, verhalen 630 van 630. Dag-proef: om 01:00 blijft het verhaal staan, na de reset niet meer (oud: wel).
- NIET gemeten: niets in het spel gezien.
- Gezien, niet veranderd: The Arcway (oude dungeon in Suramar) en heel Eversong Woods tellen in het Engels als The Darkway, door
  de `zoneAliases` "Arcway" en "Eversong". Dat was al zo.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — doodskaart: lava, verdrinken en vallen in de taal van de speler GEBOUWD, wacht op Robs blik
Klus 12 van Sparring 21-12, deel 2 (punt C, eigen commit). Alleen Midnight, alleen op main. `/reload` is genoeg.
- `Retrospective.lua`, `EnvironmentName`: de client geeft een vaste code (Falling, Drowning, Fatigue, Fire, Lava, Slime). Het woord
  komt nu uit `ACTION_ENVIRONMENTAL_DAMAGE_<CODE>`. Onbekende code: MH toont de code zelf. De val-regel vergelijkt nog met de code.
- GEMETEN (proef buiten het spel, GlobalStrings 12.1.7.71586): Engels oud = nieuw (23 van 23 regels). In de zeven andere talen
  staat het eigen woord er, en een val geeft overal de val-tekst.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client.
- De reeks "vaste Engelse speltekst" (klus 10 tot en met 12) is hiermee klaar.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — delves: twee verhalen, "Bountiful Delve" en dubbele plaatsnamen HERSTELD, wacht op Robs blik
Klus 12 van Sparring 21-12, deel 1 (punten A, B, D). Alleen Midnight, alleen op main. Geen nieuwe bestanden: `/reload` is genoeg.
- A, **verandert Engels** (`DelveStoryData.lua`): de kaart schrijft "Basalisk Blitz" en "Why Did it Have to Be Snakes?". Beide
  spellingen geven nu het verhaal, de baas en de tip. De speler ziet de spelling van de client.
- B, **verandert Engels** (`DelveBossShowcase.lua`): "Bountiful Delve" is de omschrijving van het kaartpunt zelf. GEMETEN in
  AreaPOI: 41 delve-punten, en die zeggen alleen "Delve", "Bountiful Delve" of niets. Er is geen vaste clienttekst (GlobalString)
  voor, dus de woorden per taal staan in `GENERIC_STORY_NAMES`. Een al bewaarde verkeerde naam wordt bij het lezen
  overgeslagen (`GetPersistedDelveStory`), niet gewist.
- D (`DelveTipsData.lua`): buiten het Engels moet de naam nu precies gelijk zijn (op een lidwoord na). Dat is niet genoeg: in het
  Spaans heten Circle of Glory (Skyhold) en The Ring of Glory letterlijk hetzelfde. Daarom tellen zes oude gebieden niet mee, op
  instance-id (`LOOKALIKE_INSTANCES`). GEMETEN in alle 8 talen: frFR The Umbral Locus, esES Circle of Glory en ruRU Raven's Glory,
  meer zijn er niet.
- GEMETEN (proef buiten het spel, 12.1.7.71586): Engels oud = nieuw, behalve A en B. Echte delve-plekken 44 van 44 in elke taal.
  Verhalen 630 van 630.
- AFGELEID: dat `GetInstanceInfo` in de open wereld het id van het continent geeft. NIET gemeten: niets in het spel gezien.
- Het verhaal van gisteren en "Tal'aman" (Zuldazar) als Atal'Aman: hersteld in klus 13, zie hierboven.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — delves in andere talen: verhaal, plek en kamers herkend GEBOUWD, wacht op Robs blik
Klus 11 van Sparring 21-12, deel 2 (eigen commit). Alleen Midnight, alleen op main. Geen nieuwe bestanden: `/reload` is genoeg.
- `DelveBossShowcase.lua`: MH leest "Story Variant: ..." op de kaart nu in elke taal (`STORY_LABELS_LOCAL`). Een losse tekst
  (een queststap als "Sprecht mit Valeera") telt buiten het Engels alleen als verhaal als we de naam kennen.
- `DelveStoryData.lua`: 17 verhalen heten op de kaart anders dan in het gesprek; die namen staan in
  `DELVE_STORY_MAP_NAMES_LOCAL`. Nieuw verhaal in het spel: ook daar kijken.
- `DelveTipsData.lua`: de delve waar je staat werd buiten het Engels bijna nooit herkend (alleen het Labyrinth), want er werd
  met de Engelse naam vergeleken. Nu ook met de naam uit ons taalpakket. De plek moet de hele delvenaam bevatten: andersom
  werd Frans Torghast ("Tourment") een delve.
- `DelveChestData.lua`: kamers van het Labyrinth via AreaTable-id (`ROOM_AREA`). De Flooded Chamber staat niet in AreaTable en
  blijft dus Engels.
- GEMETEN (proef buiten het spel, clientteksten 12.1.7.71586): Engels oud = nieuw. Andere talen: verhaalregels 0 → 630 van 630
  (45 regels bij 14 delves), delve-plekken 4 tot 8 → 44 van 44, kamers 0 → 9 van 9.
- De Franse plek "Enclave Ombreuse" (The Umbral Locus) telde nog mee: hersteld in klus 12, zie hierboven.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client. Dat `C_Map.GetAreaInfo` daar dezelfde naam geeft als de
  minimap is AFGELEID.
- De voorstellen van hier ("Basalisk Blitz", "Why Did it Have to Be Snakes?" en "Bountiful Delve" als verhaal) zijn gebouwd in
  klus 12, zie hierboven.

## ▶▶▶ 23 dec (Bouwchat 23-12 (2)) — vaste Engelse speltekst: tierset, cosmetics, Dundun, vault GEBOUWD, wacht op Robs blik
Klus 11 van Sparring 21-12, deel 1. Alleen op main; geen release. Geen nieuwe bestanden: `/reload` is genoeg.
- `TierSet.lua`: de bonusregel gaat nu ook via `ITEM_SET_BONUS` en `ITEM_SET_BONUS_GRAY` van de client. Beide zijn nodig: fr
  schrijft "Complet : %s" als je hem hebt en "(%d) Ensemble : %s" als je hem niet hebt. Engels en Duits zeggen allebei "Set:".
- `Openables.lua` (beide spellen): **dit verandert Engels, bewust.** Een cosmetic die je al hebt, wordt niet meer aangeboden. De
  oude regel zocht "have collected this appearance"; de client schrijft "You've collected this appearance".
- `Profession.lua`: alleen Russisch was fout ("Фрагмент Дандана"); de andere zeven talen zeggen "Dundun".
- `VaultAdvisor.lua`: de track "Adventurer" per taal, alleen in een regel met een rang ("3/8"). En een item dat je niet kunt
  dragen telt buiten het Engels als token via zijn slotnaam (`INVTYPE_NON_EQUIP_IGNORE`). Dat laatste is AFGELEID: dat de
  client die slotnaam bij een vault-token geeft, is niet in het spel gezien.
- Geen fout, niets veranderd: Retrospective "Falling" (GEMETEN: vaste code van de client, geen tekst), Delves 2403-2405
  (AFGELEID uit de code: het id gaat voor) en CraftShoppingList 1113 (GEMETEN: 4170 trainerteksten, 0 gemist in 8 talen).
- GEMETEN (proef buiten het spel met clientteksten, 12.1.7.71586 en 1.60.1.71619): Engels oud = nieuw, behalve de al
  verzamelde cosmetic (ook 21776 + 3116 gebruiksregels gelijk). Alle andere talen geven dezelfde uitkomst als Engels.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client.
- Het voorstel voor de doodskaart (Lava, Drowning in de taal van de speler) is gebouwd in klus 12, zie bovenaan.

## ▶▶▶ 23 dec (Bouwchat 23-12) — vaste Engelse speltekst: Openables, "Discovery" en rollen in de bank GEBOUWD, wacht op Robs blik
Klus 10 van Sparring 21-12. Alleen op main; geen release. Geen nieuwe bestanden: `/reload` is genoeg.
- `Openables.lua` (beide spellen): buiten het Engels herkende hij bijna alleen "rechtsklik om te openen". Nu ook crest-zakjes,
  leerboeken, studie-items en cosmetics. Eerst de GlobalStrings van de client (`ITEM_SPELL_TRIGGER_ONUSE`,
  `ITEM_COSMETIC_LEARN`, "al verzameld"); voor de rest woorden per taal in `USE_WORDS`, GEMETEN in Spell en ItemSparse.
- GEMETEN (proef buiten het spel, DB2 12.1.7.71586 en 1.60.1.71619): Engels oud en nieuw gelijk (56240 + 7992 teksten).
  Van wat Engels vindt (Midnight ~9877, Forever ~2300) vindt elke andere taal nu 99% of meer; dat was 0 tot 2.
- Bekende resten: artefactboeken en "Collect 100 Dragon Isles Supplies" in enkele talen; in ru worden een paar items te
  veel "openbaar" genoemd (spell 134923, 370384). In Forever fr/ru tellen meer spreukboeken als leerbaar dan in het Engels.
- `/mh open` zegt nu ook in welke taal hij de teksten leest.
- `CraftShoppingList.lua`: "Discovery" gaat via `BATTLE_PET_SOURCE_11` van de client (ru ook "Открытие"). Van 1175
  bronteksten mist hij er 0 (es/esMX/pt/it) of 10 (de/fr/ru: de treatises).
- `RaidShoppingList.lua`: rollen, kits en gems in de bank tellen mee, met "+N op de bank". Dit verandert Engels ook (bewust).
  Proef: 9 gear-regels in 8 talen goed.
- `lint_addon.py` [36], zacht: tooltiptekst vergeleken met een vast Engels woord. Bekende plekken staan in
  `_ENGLISH_TIP_KNOWN`; repareer je er een, haal hem daar weg.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client.
- Nog open: DelveHistory (reserve via de tracker), OmniumFolio (laatste reserve), ForeverWinterVeil (questtitel; datum vangt
  op). De andere voorstellen van hier zijn afgehandeld: zie de twee blokken van klus 11 hierboven.

## ▶▶▶ 23 dec (Bouwchat 23-12) — boodschappenlijst: itemnamen in de taal van de speler HERSTELD (alleen Midnight), wacht op Robs blik
Vondst van de site-chat, via Sparring 21-12 (klus 9). Alleen op main; geen release. Geen nieuwe bestanden: `/reload` is genoeg.
- Fout: enchantrollen, armor kits en gems stonden in "Klaar voor de raid?" met hun Engelse naam. MH zocht er ook mee in het
  auction house, gaf hem aan Auctionator en telde er de rollen in tas en post mee. Ook de kopieerbalk op de pagina Enchants.
  GEMETEN (proef buiten het spel, echte clientnamen): in 7 andere talen vond de oude lijst 0 van 648 gear-regels.
- Nu: item-id's. `GearEnchantCheck.lua` zoekt bij een rol de item-id's van beide kwaliteiten op in `ns.MH_ENCHANT_IDS` en
  vraagt de naam aan de client (`EntryName`). Laadt die nog, dan staat er "…"; de lijst vult zich vanzelf. Tellen gaat op id
  (`GearCounts` in `RaidShoppingList.lua`).
- Eten: "Hearty" werd alleen in het Engels weggelaten bij het zoeken. Nu zoekt MH in elke taal het gewone gerecht op id
  (`HEARTY_PLAIN`, 9 gerechten). Komt er een nieuw Hearty-gerecht bij, zet het dan ook daar.
- GEMETEN (wago DB2 12.1.7.71586): alle 42 adviesnamen horen bij onze id's, beide kwaliteiten heten in elke taal gelijk, en geen
  ander item heeft de naam van een rol. Proef: 648 van 648 gevonden in alle 8 talen; Engels oud en nieuw gelijk (2424 regels:
  tekst, zoeknaam, Auctionator, tas, post).
- Diagnose: `/mh enchants names` toont per regel de naam, de item-id's, het aantal in je tas en de Engelse naam.
- Nagelopen en in orde: ConsumablesPanel, GuideConsumables, CraftShoppingList en de Forever-modules halen itemnamen al op id op.
- NIET gemeten: niets in het spel gezien, geen niet-Engelse client, en geen echte zoekopdracht in een auction house.
- De drie open punten van hier (Openables, "Discovery", rollen in de bank) zijn gebouwd: zie het blok hierboven.

## ▶▶▶ 23 dec (Bouwchat 23-12) — Gear check: enchantnaam in de taal van de speler HERSTELD (beide spellen), wacht op Robs blik
Vondst van de site-chat, via Sparring 21-12 (klus 8). Alleen op main; geen release. Nieuw bestand `EnchantName.lua` in beide
toc's: het spel moet HERSTART worden.
- Fout 1 (Midnight, alle talen behalve Engels): `GearEnchantCheck.lua` las `ENCHANTED_TOOLTIP`. Die staat niet in de
  GlobalStrings van de client (GEMETEN, wago DB2 12.1.7.71586); alleen `ENCHANTED_TOOLTIP_LINE`. MH zocht dus overal naar het
  Engelse "Enchanted:". Gevolg (AFGELEID, nagespeeld in de proef): de Gear-check toonde de Engelse naam en de pagina
  Enchants geen naam. Een Portugese speler zag dus "Arcane Mastery", niet "Arma".
- Fout 2 (beide spellen): "houd wat na de laatste ' - ' staat" klopt alleen in en, de en it. ptBR zet het slot achteraan
  (Midnight zou na fout 1 "Arma" tonen; in Forever kon het wel echt: "Braçadeiras"). fr, es, esMX en ru gebruiken een lang streepje,
  dubbele punt of haakjes: daar bleef de hele lange naam staan. Nu één functie `ns.EnchantShortName`, per clienttaal.
- De kleur (groen/oranje/geel) had er geen last van: die vergelijkt op enchant-id, niet op de clientnaam. Forever geeft geen
  advies per enchant, dus daar is geen kleur-oordeel.
- GEMETEN (proef buiten het spel, echte clientnamen): Midnight 86 enchants in 8 talen, Forever 180 in 7: overal alleen de naam.
  De echte Gear-check met 88 enchants: in elke taal dezelfde kleuren als in het Engels. Namen die geen enchant van dit soort
  zijn (runes, armor kits) blijven heel.
- NIET gemeten: niets in het spel gezien, en geen niet-Engelse client; dat de tooltipregel daar precies
  ENCHANTED_TOOLTIP_LINE volgt is AFGELEID (in de Engelse client wel gezien, 10 okt).

## ▶▶▶ 23 dec (Bouwchat 23-12) — baastips Gnomeregan, Razorfen Kraul en Scarlet Monastery verbeterd (alleen Forever), wacht op Robs blik
18 regels herschreven, 5 nieuw (FDG_GNOMER_5_D4, RFK_3_D3, RFK_8_D3, RFK_8_D4, SM_11_D4), in alle talen. Feiten van Sparring 21-12:
twee onafhankelijke rondes (maxdps-kill-logs, DB2 1.60.1.71619, Method e.a.); de bouwchat heeft ze niet opnieuw onderzocht.
Per baas staat de reden in `ForeverDungeonGuideData.lua`. Alleen op main; `/reload` is genoeg.
- Geen kill-logs voor Blind Hunter, Fallen Champion en Ironspine. RFK_8_D3 komt alleen uit gidsen; SM_3_RT is afgeleid.
- Namen van mobs en de quest per taal GEMETEN (Wowhead Forever-tooltips); vertalingen van ons (mh-writer).
- ✅ Nagekeken door Sparring 21-12 (en + nl): goed. FDG_RFK_4_T daarna herschreven in alle talen: de spin (DB2 8259) reikt
  30 yards, dus "blijf uit melee" hielp niet. Vertalingen van de bouwchat. FDG_SM_7_RT en FDG_RFK_6_RH blijven (Sparring):
  de eerste gaat over vóór zijn schild; bij de tweede ging het verschil over interrupten van Renew, niet over Magic.
- ✂️ Dit bestand is daarna gesplitst: het blok van 15 dec staat nu bovenaan in `NEXT_SESSION_ARCHIVE.md`.

## ▶▶▶ 23 dec (Bouwchat 23-12) — kratten: Merchant's Favor per krat + "wat kun je nu vullen" GEBOUWD (alleen Forever), wacht op Robs test
Idee 2 uit Gulli_by (Robs ja van 28 nov, IDEEEN; alleen het idee, Gulli is GPLv3). Alleen op main; geen release, tag of
upload. Geen nieuwe bestanden: `/reload` is genoeg (de dungeon-ingang hieronder vraagt nog wel een herstart).
- `ForeverCrates.lua`: de tooltip van een krat en van een Sealed crate zegt hoeveel Favor hij geeft, en per bundel hoeveel er in
  de bank ligt. Het venster bij een nieuwe Sealed crate noemt de Favor ook.
- Pagina Vinden → In de stad → Kratten inleveren: onder de handelaar de kratten die je kunt vullen, voor jouw level, de meeste
  Favor eerst. Geen prijzen. `ns.ForeverCrateReadyRows()`. Sinds klus 16 in twee groepen: zie bovenaan.
- Bank: MH bewaart per character een foto zolang de bank open is (`foreverCrates.banks`), met de datum erbij in de lijst.
- Favor-waarden: 5/10/15/20 (gewone spullen) en 10/20/30/40 (gemaakte), uit AllTheThings (MIT, vaste commit 3329f27, in
  `tools/forever_crates.py` en THIRD_PARTY A7). GEMETEN op Wowheads questpagina's: dezelfde waarden. NIET in client-data:
  questbeloningen staan niet in DB2. Elite en blauwe Sealed crates: geen bron, dus "nog niet bekend".
- `/mh crates` zet per krat naast elkaar: onze waarde, wat de client zegt, en wat een inlevering je echt gaf
  (`foreverCrates.paid`, vanaf nu bijgehouden). Klopt er een niet: de client en de echte uitbetaling winnen.
- Wat is wat gecorrigeerd: Favor komt niet alleen uit kratten en het Shipping Label. You're Hired! (25) en Special Deliveries
  (30) geven het ook één keer. 25 GEMETEN op Wowhead; 30 uit AllTheThings en één gids. In de/fr/es/pt/ru staan die twee zonder
  naam: Wowhead heeft er nog geen vertaalde naam voor.
- GEMETEN (proef buiten het spel, echte data): lijst gelijk aan een tweede telling, bankfoto, ander character, sorteren,
  betaald-meting, 7 clienttalen met dezelfde %-tekens.
- NIET gemeten: niets in het spel gezien. Vooral: telt `GetItemCount(id, true)` de bank mee in Forever, en vuren
  BANKFRAME_OPENED/CLOSED daar.
- Teksten FCRATE_* en de twee Wat-is-wat-teksten: eigen vertalingen.

## ▶▶▶ 23 dec (Bouwchat 23-12) — quests over bij de dungeon-ingang + eigen dropteller per baas GEBOUWD (alleen Forever), wacht op Robs test
Idee 3 uit Gulli_by (Robs ja van 28 nov, IDEEEN; alleen het idee, Gulli is GPLv3). Alleen op main; geen release, tag of
upload. Twee nieuwe bestanden in `MidnightHelper_Camelot.toc`, dus het spel moet herstart worden.
- `ForeverDungeonEntrance.lua`: elke 4 s de afstand tot de ingangen uit `ns.FOREVER_DUNGEONS`. Binnen 80 yards (40 in een
  hoofdstad) één toast, 15 s; klik = de questlijst, bij meer dungeons op één plek de pagina Dungeons & group. Eén keer per
  bezoek (bezoek voorbij op 250 yards), en niet nog eens binnen 30 minuten. Niet in gevecht, dood of op een vlucht.
- Wat telt: `ns.ForeverDungeonQuestsLeft(key)` in `ForeverDungeonQuests.lua`: in je log en nog niet af, op te halen, of in de
  dungeon te krijgen. Niet: andere kant of class, klaar om in te leveren, later in een reeks.
- Level: onze data heeft geen questlevels. Met QuestieDB erbij leest MH `requiredLevel` live (`ns.ForeverQuestieMinLevel`)
  en telt te hoge quests niet mee; zonder QuestieDB staat er een grijze zin dat MH het niet kan zien.
- Eigen keuzes: een dungeon meer dan 2 levels te hoog, of een die je ontgroeid bent IN een hoofdstad (Ragefire, Stockade,
  Hall of Thanes: daar loop je steeds langs), telt alleen wat al in je log staat.
- `ForeverBossLoot.lua`: bij LOOT_OPENED per lijk één kill en per item één keer, in `ns.db.foreverBossLoot`. In de boss
  guide onder de baas: "Dropped in your kills (N): ...", plus één zin onderaan (telt vanaf nu, alleen je eigen lootvenster,
  geen dropkans). Een lijk met alleen geld telt ook als kill. Loot uit een kist telt niet: die hoort niet bij een baas.
- Schakelaar FDENT_SW in Stille hulpjes (Leveling), standaard aan; rechtsklik op de toast zet hem ook uit
  (`switchQuiet`, nieuw in `MidnightToast.lua`).
- Diagnose: `/mh dungeons entrance [test [KEY]]` en `/mh bosses loot` (noemt ook gewone mobs: zo zie je of het lezen werkt).
- GEMETEN (proef buiten het spel, echte data): alle regels hierboven; 64 tellingen dungeon x factie gelijk aan een tweede
  telling; teksten in 7 clienttalen aanwezig met dezelfde %-tekens.
- NIET gemeten: niets in het spel gezien. Vooral: geeft de kaart een plek binnen in een berg of grot (Blackrock, Wailing
  Caverns, Deadmines), kloppen 80/40 yards, en geeft Forever `GetLootSourceInfo`.
- Teksten FDENT_* / FBL_*: eigen vertalingen.

## ▶▶▶ 23 dec (Bouwchat 23-12) — trainer: geld voor je volgende bezoeken + sparen voor riding GEBOUWD (alleen Forever), wacht op Robs test
Robs eigen idee van 10 dec (IDEEEN); het "wanneer is nu" kwam van Sparring 21-12 op zijn *"Ik volg sowieso jouw advies, dus
ga voorlopig maar door en toon maar initiatief."* Alleen op main; geen release, tag of upload.
- `ForeverTrainer.lua`: `MoneyPlan(r)` rekent, `MoneyPlanRows(r)` maakt de regels, `ForeverTrainerPageData().plan` geeft ze door.
  `ForeverOverview.lua` `FillTrainerPage` tekent ze onder "Je kunt er nu N leren". Alleen op die pagina: het oude losse
  venster (alleen nog zonder overzicht) heeft het niet.
- De som loopt door: geld van nu, min wat je nu kunt leren, min elk bezoek tot en met die regel. Max 3 levels (`PLAN_VISITS`).
  Teleports/portals van een Mage en spells die eerst een quest nodig hebben tellen niet mee (zelfde regel als `now`).
- Vinkje "100 goud apart houden voor rijden": per character (`ns.db.foreverRideAside`), standaard UIT. Reden: bijna niemand
  heeft 100 goud vóór 40; aan zou elk bezoek "te weinig" zeggen en dan zie je niet meer of je spells te betalen zijn.
- Warlock en Paladin: geen spaarregel en geen vinkje, wel de zin dat hun eigen paard gratis is. Weg zodra je riding (33388 /
  33391) of dat paard kent.
- ⚠️ 100 goud (90 bij Honored) is niet door Blizzard bevestigd; de tekst zegt "ongeveer". Er wordt met 100 gerekend.
- `/mh trainer check` print het geld, het vinkje, waarom er wel of geen riding-regel is, en per level kosten en tekort.
- GEMETEN (proef buiten het spel, echte trainerdata): 9 classes x 60 levels zonder fout; de som klopt met een tweede telling.
- NIET gemeten: niets in het spel gezien, dus ook niet of de lange regels op de pagina passen (2 regels per rij).
- Teksten FTRAIN_PLAN_* / FTRAIN_RIDE_* in 7 talen + 1 regel esMX: eigen vertalingen; geen Italiaans (geen Forever-client).

## ▶▶▶ 23 dec (Bouwchat 23-12) — twaalf zinnen in de Forever-bazengids hersteld, in alle talen
Rob via Sparring 21-12, letterlijk: *"Ik volg sowieso jouw advies, dus ga voorlopig maar door en toon maar initiatief."* Alleen op main;
geen release of tag. `/reload` is genoeg. Niets in het spel getest. Nagekeken door Sparring in twee losse rondes
(mh-research en tips-xhigh, beide Opus; vooral maxdps Forever-logs, DB2, gidsen); de bouwchat heeft dat niet opnieuw onderzocht.
- Zinnen van dezelfde baas spraken elkaar tegen of klopten niet: `FDG_ZF_5_RD`, `FDG_KROL_7_T`, `FDG_DM_6_RD`, `FDG_DM_6_D2`,
  `FDG_DM_5_D2`, `FDG_DM_5_RT`, `FDG_MARA_1_RH`, `FDG_BRD_14_D2`, `_RD`, `_RH`, `FDG_BMAW_7_T`, `FDG_SHAPER_7_T`.
- ⚠️ Zwak bewijs: Kroog en King Op rusten alleen op gidsen die deels van elkaar overschrijven. De schok van King Op is in
  Forever niet bevestigd; de tekst zegt daarom "guides name".
- Spelnamen GEMETEN per taal (SpellName 1.60.1.71619): Thunderclap, Shadow Bolt Volley, Ward of Zum'rah. Daarom heet de ward
  nu ook in `FDG_ZF_5_D2` en `_T` "guardia" (es) en "guarda" (pt), en zijn er vijf esMX-regels bij (Guarda, Atronar).
- Commentaar in `ForeverDungeonGuideData.lua` bijgewerkt: Kroog ("geen bron gevonden"), King Op en Varrox ("alleen MOBU")
  waren verouderd (nagelezen in ROLTIPS_P5_B, P9_A, P9_B en DGCHECK_R3_A).
- Lengte GEMETEN: langste nieuwe zin 204 tekens (es); het paneel van Twinmap kan 600 per blok aan. Kaartje: groeit mee met
  de tekst, AFGELEID uit de code, niet gezien.
- Vertalingen (nl, de, fr, es, pt, ru, esMX) zijn van ons. Geen Italiaans: er is geen Italiaanse Forever-client.

## ▶▶▶ 23 dec (Bouwchat 23-12) — paneel "Volgende baas" voor Twinmap GEBOUWD (alleen Forever), wacht op Robs test
Rob via Sparring 21-12, letterlijk: *"Ik volg sowieso jouw advies, dus ga voorlopig maar door en toon maar initiatief."* (de vraag: IDEEEN,
bovenaan Open). Alleen op main; geen release, tag of upload.
- `ForeverTwinmap.lua`: `me:Panel("nextboss", …)` (sleutel nooit veranderen). Kop = dungeon, volgende baas (met vleugel),
  wat hij doet, tip, regel voor jouw rol, bazenlijst met vinkjes. Geen open run = alleen de lijst. Buiten = `empty`-tekst.
- `ForeverDungeonGuide.lua`: `BossLines` gesplitst; `BossParts` geeft de delen, alleen het kaartje schrijft `cardRole`.
  Nieuw: `ns.ForeverGuideNextInfo()` (gegevens) en `ns.ForeverGuideNextSign()` (kort teken: plek, run, doden, rol).
- `Changed()` komt uit de bestaande timer van 1 s die het teken vergelijkt. Zo telt elke kill mee die de gids ziet
  (ENCOUNTER_END én baas dood gezien), plus rolwissel en in/uit de dungeon.
- Uitleg "Edit layout > Add panel > From your addons": onderaan de bazengids, alleen met Twinmap geladen en zolang het
  paneel nooit open was (`ns.db.foreverTwinPanelSeen`). De drie Engelse knopnamen komen uit Twinmaps docs, niet gezien.
- `/mh twinmap` heeft een deel "Panel": getoond of niet, hoe vaak gevraagd, wat er nu in staat of waarom niets.
- ⚠️ Bekende grens: in een dungeon met vleugels weet MH vóór de eerste kill niet in welke vleugel je bent (dat deed de gids
  al). Daarom staat de vleugel achter de naam.
- GEMETEN (proef buiten het spel, echte gidsdata, nagemaakte Twinmap): 792 pagina's passen binnen Twinmaps grenzen, langste
  tekst 204 tekens (max 600); kill langs beide wegen, rolwissel, alles dood, buiten, onbekende dungeon, zonder paneel-functie.
- NIET gemeten: niets in het spel of in de app gezien, ook de extra regel onder in de bazengids niet.
- Teksten FTWIN_BOSS_* in 7 talen + esMX: eigen vertalingen; geen Italiaans (geen Forever-client).

## ▶▶▶ 23 dec (Bouwchat 23-12) — infobalk B GEBOUWD (beide spellen, standaard uit), wacht op Robs test
Rob via Sparring 21-12, letterlijk: *"Ik volg sowieso jouw advies, dus ga voorlopig maar door en toon maar initiatief."* (de vraag: IDEEEN,
bovenaan Open). Alleen op main; geen release, tag of upload. ⚠️ Nieuw bestand + toc + plaatje: spel HERSTARTEN.
- `Modules/InfoBar.lua`: `MidnightHelperInfoBar`. Opslag `ns.db.infoBar` = on, size, fight, pos (in schermmaat), show.
  Standaard erop: level + XP, gear, vrije tasvakjes, goud. Los aan te zetten: coördinaten, fps, ping (één timer van
  0,5 s, alleen als er zo'n deel aan staat). Op max level geen XP. Leeg = onzichtbaar en geen muis.
- Gevecht: vaag (0,35) / weg / blijft staan; in alle drie nooit een klik. Slepen, Shift+scrollen, rechtsklik = uitzetten. Klikken: klus 16, bovenaan.
- Zelfde bron als de waarschuwing: `ns.ForeverDurabilityParts` (Forever), `ns.GetDurabilityState` (Midnight;
  DurabilityWarn.lua staat NIET in de Camelot-toc). Vrije vakjes telt de balk zelf, alleen gewone tassen.
- Instellingen `mh_infoBar*`: eigen kaart in "On-screen buttons"; "alles op aanbevolen" laat ze met rust. Eén keer
  gevraagd bij Nieuwe keuzes. `/mh infobar` = aan/uit, `/mh infobar why` = per deel wat er staat of waarom niet.
- `SET_FOREVER_BARTEXT_TITLE` heet nu "Info bar of another addon: …", anders waren er twee dingen met de naam Info bar.
- Plaatje `Media/InfoBar/icons.tga`: eigen tekening. Teksten in 8 talen + esMX: eigen vertalingen.
- GEMETEN (proef buiten het spel, nagemaakte vensters, beide spellen, 9 talen): alles hierboven, ook geheime waarden, geen
  plek, slepen dat door een gevecht wordt afgebroken, en de plek die gelijk blijft bij een andere grootte.
- NIET gemeten: niets in het spel gezien. Of `C_Map.GetPlayerMapPosition` in live Midnight buiten een dungeon een plek
  geeft, is niet nagekeken; zo niet, dan blijft dat deel weg en zegt `/mh infobar why` waarom.

## ▶▶▶ 23 dec (Bouwchat 23-12) — drie Forever-baastips hersteld, in alle talen
Rob via Sparring 21-12, letterlijk: *"Ja en evt wat we meer kunnen doen met twinmap"* (op het voorstel om de twijfelachtige
baastips te laten nakijken en te herstellen wat echt fout is). Alleen op main. `/reload` is genoeg. Niets in het spel getest.
Nagekeken door Sparring in twee losse rondes (A Sonnet, B tips-xhigh); de bouwchat heeft dat niet opnieuw onderzocht.
- Onyxia `FDG_ONY_1_D4`: FOUT. Een Tremor Totem werkt alleen op de eigen party van de shaman (30 yd), niet "near the raid".
- Nythus `FDG_HY_12_D1`: onvolledig. Unstable Dream geeft ook 15% meer schade die je krijgt. Het haste-getal is weg:
  tooltip en gidsen zeggen 15%, DB2 20%.
- Rethilgore `FDG_SFK_1_D1`: A en B ONEENS (elke speler / meestal de tank). De tekst zegt nu "a player" en dat je het kunt
  onderbreken, net als `FDG_SFK_1_RD`. Wie hij kiest is in Forever NIET gemeten.
- De andere zeven bekeken zinnen zijn bewust niet gewijzigd.
- Vertalingen (nl, de, fr, es, pt, ru, esMX) zijn van ons. Geen Italiaans: er is geen Italiaanse Forever-client.

## ▶▶▶ 23 dec (Bouwchat 23-12) — infobalk: de plaatjes (✅ B gekozen en GEBOUWD, zie hierboven)
Rob via Sparring 21-12, letterlijk: *"Ja en evt wat we meer kunnen doen met twinmap"* (de vraag: IDEEEN, bovenaan Open).
- A = strook onderaan over de hele breedte; B = los balkje dat je versleept. Advies: B. Beide standaard uit.
- Te hergebruiken: `ns.GetDurabilityState` (DurabilityWarn.lua, beide spellen); alleen Forever: `ns.ForeverFreeBagSlots`,
  `ns.ForeverBagWarnAt`, `ns.ForeverXPRate`, `ns.ForeverRepairGoNearest`. Slepen en plek bewaren: zie `QuickBar.lua`.
  Voor Midnight moeten de vrije tasvakjes nog een eigen teller krijgen.
- Keuzes van de speler: een nieuwe kaart in `CARDS` (SettingsWindow.lua), groep "On-screen buttons".
- GEMETEN (broncode Forever): het spel toont zelf al coördinaten, fps, ping en vrije tasvakjes als je dat aanzet. Daarom
  staan coördinaten, fps en ping in het voorstel standaard uit.
- NIET gemeten: of de coördinaten bij de minimap in live Midnight ook werken.

## ▶▶▶ 23 dec (Bouwchat 23-12) — Forever: tekst in de infobalk + losse rang-knop GEBOUWD, wacht op Robs test
Rob via Sparring 21-12, letterlijk: *"Ik volg weer je advies"* (de vraag: IDEEEN, bovenaan Open). Alleen op main; geen
release, tag of upload. Geen nieuw bestand: `/reload` is genoeg (het instellingenvenster hieronder vraagt wél een herstart).
- `Broker.lua` `ns.RefreshBrokerText`: zet de eerste to-do (`ns.ForeverDoNowFirst`, ForeverTwinmap.lua) op ons LDB-object.
  Eerste zin, hooguit 42 tekens. Schakelaar `mh_foreverBrokerText` (`ns.db.foreverBrokerText`, nil = aan). Reden: `/mh donow check`.
- **Het type blijft "launcher"**, bewust. GEMETEN in hun broncode: ElvUI en Bazooka tonen de tekst van een launcher pas als
  de speler dat daar aanzet; Titan Panel nooit; Twinmap heeft onze eigen feed; LibDBIcon (minimap) kijkt niet naar tekst of
  type. "data source" zou de tekst daar wel meteen tonen, maar onze knop bij Titan/Bazooka laten verspringen en bij ElvUI
  een lege plek geven als er niets te doen is.
- DaylightUI staat niet op deze pc. Wat het doet (toont obj.text; hangt trainer- en verkoopvenster onder alpha 0, schaal
  0.001) komt uit Sparrings lezing van de code, niet uit een eigen meting.
- `ForeverRanks.lua` `Unseen()`: venster open maar alpha of schaal < 0.05 → rang-knop aan UIParent, versleepbaar, plek in
  `foreverRanks.loose`. `/mh ranks button` toont hem 15 seconden. `/mh ranks`, `/mh trainer check` en `/mh trainer button`
  noemen een verborgen trainer- of verkoopvenster. Sell junk en Train all blijven waar ze zijn.
- Teksten SET_FOREVER_BARTEXT_* en FRANK_BTN_TIP_DRAG in en/nl/de/fr/es/pt/ru: eigen vertalingen.
- GEMETEN (proef buiten het spel, nagemaakte vensters): tekst, inkorten (ook Russisch), aan/uit, niets te doen, Midnight
  krijgt nooit tekst; knop normaal / verborgen / terug / verslepen / dicht. Check_drift 0.
- NIET gemeten: niets in het spel gezien; niet met DaylightUI, ElvUI, Bazooka of Titan geprobeerd.

## ▶▶▶ 23 dec (Bouwchat 23-12) — nieuw instellingenvenster (B) GEBOUWD, wacht op Robs test
Rob via Sparring 21-12, letterlijk: *"B en met verbeteringen"* (de vraag en de drie verbeteringen: IDEEEN, bovenaan Open).
Alleen op main; geen release, tag of upload. ⚠️ Nieuw bestand + toc + plaatjes: spel HERSTARTEN. NIETS in het spel gezien.
- `Modules/SettingsWindow.lua` (beide toc's): eigen venster `MidnightHelperSettingsWindow`, een pagina van WindowStack
  (hoofdvenster of overzicht maakt plaats). Vervangt de pagina "All settings" uit `SettingsPage.lua`; het Settings-tabblad
  zelf blijft. In Forever ging alles tot nu toe naar Blizzards paneel; nu ook naar dit venster. Blizzards paneel blijft.
- De instellingen komen nog steeds uit `SettingsDefs.lua`; opslag is niet veranderd. Kaarten: tabel `CARDS`. **Nieuwe
  instelling = niets doen** (komt op de laatste kaart van zijn groep) of in `CARDS` zetten.
- Verbeteringen: één zoekvak (het hoofdvenster is dan dicht); "alles op aanbevolen" vraagt altijd eerst
  (`ns.AskEverythingToRecommended`, ook op het Settings-tabblad); Forever: groepen met 1-2 instellingen samen in "General".
- Plaatjes: `run make_settings_media` tekent `Media/Settings/*.tga` (eigen vormen). Van DaylightUI is niets overgenomen.
- Teksten SETWIN_* in 8 talen + esMX: eigen vertalingen. SET_LAUNCH_BODY en FOV_TIP_Q_ALLSETTINGS zijn vervangen.
- GEMETEN (proef buiten het spel, nagemaakte vensters, echte lijst en teksten, beide spellen, 9 talen): Midnight 100
  instellingen in 10 groepen, Forever 47 in 6; elke instelling staat er precies één keer; schakelaar, schuifbalk, keuze,
  pijltje, Ctrl+klik, vergrootglas, zoeken, springen en aanbevolen werken; toegankelijkheid blijft gespaard. Lint HARD 0.
- NIET gemeten: hoe het er in het spel uitziet, echte tekstbreedtes, echt slepen, en de volgorde van vensters.
- Gevonden en opgelost: wie als laatste scherm de oude pagina had, kreeg bij `/mh` het instellingenvenster (UI.lua SelectTab).

## ▶▶▶ 23 dec (Bouwchat 23-12) — MH op het tweede scherm van Twinmap (Forever)
Rob via Sparring 21-12, letterlijk: *"Doe de kleine dingen nu. Ik moet de hele dag werken"*. Het is eindejaarspauze: alleen
deze klus. ⚠️ Nieuw bestand + toc: spel HERSTARTEN. Niets in het spel gezien; test: TESTLIJST "23 dec".
- ✅ Nieuw `Modules/ForeverTwinmap.lua` (alleen Camelot-toc, `## OptionalDeps: TwinmapForever`), via de officiële deur
  `TwinmapAPI.v1` (bèta). A = feed "Do this now" (lijst komt uit `ForeverDoNow.lua` Update → `ns.ForeverTwinmapDoNow`).
  B = één teken op Twinmaps kaart: het doel van onze pijl (`ns.GetActiveArrowLead`, NativeArrow.lua niet veranderd).
- Geen knop in MH: de speler kiest beide in Twinmap zelf (feed: Feeds > Choose; teken: kaart > Filters).
- Diagnose `/mh twinmap` (Engels). Teksten FTWIN_* in 7 talen (eigen vertalingen); geen Italiaans, want geen Forever-client.
- GEMETEN: Twinmaps grenzen en "niets in gevecht" (gelezen in hun code/docs 1.11.0); offline test met een nagemaakte
  Twinmap: alles goed, ook zonder Twinmap, met een kapotte API en bij een weigering.
- AFGELEID, nog te zien: hoe het er in de app uitziet, of de tekens-laag standaard aan staat, of het icoon werkt.
- Licentie: Twinmap is GPL-3.0-only, MH is MIT. Alleen hun functies aangeroepen, geen regel code overgenomen.
- NIET gebouwd (bewust): bazenkaart, questroute, "Wat druk je in".

## 🔴 VASTE REGELS TEGOED SPAREN — sinds 3 dec 2026 (elke bouwchat leest dit)

Rob via Sparring 03-12, letterlijk: *"ja doe 1 en 2 maar"*. Aanleiding, GEMETEN met session-report 26 nov-3 dec:
helpers 40% van alle tokens, mh-research alleen al 36% (gem. 18 mln tokens per opdracht); de rest vooral bouwchats die
groeien tot ~900k context (elke stap herleest alles; één beurt Bouwchat 02-12 = 1,26 mld = 16% van de week).
1. **Wissel rond 220-250k context, vóór het automatisch samenvatten (grens 300k, globale autoCompactWindow).** Werk
   deze handoff bij en laat de ingang ("Master-PC MH") je opvolger starten; Rob klikt Allow (geheugen
   successor-chat-via-ingang). NIET leunen op automatisch samenvatten. Rob via Sparring 03-12, letterlijk: *"Laat wat
   erop houden dat ik gewoon altijd even op de knop druk. Ik denk dat dat het meest veilig is, dat ze dan ook het meest
   compleet zijn."*
2. **Helpers kleiner inzetten.** Eén afgebakende klus per helper (bv. één class, niet vier). Ronde A feiten (id's,
   levels, prijzen, plekken) via `mh-research-a` (Sonnet, high; nieuw 3 dec); ronde B en tactisch advies (Wat druk je in,
   noodknoppen) blijven `mh-research` (Opus). Geef helpers alleen de bestanden/regels die ze nodig hebben, nooit
   "lees alles".

## ▶▶▶ SLOT 21 dec (Bouwchat 21-12) — lees dit eerst
🚀 **6.0.0 "Role Call" RELEASE** (Rob via Sparring 21-12, letterlijk: *"1 en 2 oke, 3 kan ik nog niet doen … Daarna go"*):
beide toc's 6.0.0, CHANGELOG_600_1-7, `RELEASE_NOTES.md` = `docs/CURSEFORGE_6.0.0.md`, CHANGELOG.md, SITE_SEIN,
gather-seed 164 plekken / 9 kaarten. Tag v6.0.0; run en CurseForge: zie SITE_SEIN. TESTLIJST: 1 (schadecijfers Forever)
en 2 (Winter Veil Horde + Powderfuse) afgevinkt; 3 Barrow Deeps blijft open.
**Stand 6.0 "Role Call"** (wat erin zit):
- Gebouwd en gepusht (laatste code-commit bdc0880): rolkeuze + 523 rol-tips (28 dungeons + 3 raids, Rob keurde goed),
  rolknoppen op het kaartje (goedgekeurd), en de vijf 6.0-klussen van Robs *"we doen ze allemaal voor deze release"*:
  elixir-duur ✅, Winter Veil Horde/Powderfuse ✅, Barrow Deeps Fallen Warden ✅, escort/laag = METING, balken = METING.
- Klus 4 en 5 zijn nog alleen metingen: de spelerfunctie komt pas als Robs data iets laat zien.
  Klus 5 GEMETEN 21 dec 15:01 (Robs `/mh barspec`): talentset-API in Forever = `C_SpecializationInfo.GetActiveSpecGroup`;
  set 1 stabiel (25 knoppen bij 0/+3/+15 s), 0 dalingen. Set 2 nog niet gemeten (daar zit de gemelde bug).
**Open tests voor Rob** (TESTLIJST, blokken van 21 dec; ⚠️ eerst het spel HERSTARTEN, nieuw `ForeverBarsProbe.lua`):
- Barrow Deeps `/mh ghost test barrow` (Winterspring vs Hyjal); Winter Veil stap 1 Horde (Durotar) + Powderfuse;
  `/mh barspec` (talentset-API + dalingen); `/mh layer` (IMMINENT-teller, mislukte escort); `/mh camera` MIXED → één klik
  aan/uit; elixir: alleen `/reload` zonder fout.
- Ouder, nog open: rol-tip in een echte raid, baas zonder rol-tips (geen knoppen op het kaartje), naam-guard,
  schadecijfers in Midnight. ✅ Slaapzak-melding GETEST 21 dec (Rob: *"slaapzak werkt ook goed, de melding dus die is
  ook klaar"*); IDEEEN op Af (geen Notion-kaartje voor dit punt).
**🔴 Open regel-punt:** "Fallen Warden" (npc 281400) in de/fr/es/esMX/pt/ru NIET gemeten. Wowhead-tooltip per taal geeft
  overal "[Fallen Warden]" (= geen vertaling bij Wowhead); DB2 Creature heeft deze npc niet (controle 15732 ook 0 rijen,
  dus niets bewezen). Staat nu Engels in FDEATH_BARROW_WARDEN in alle packs. Meten kan alleen in een client van die taal
  (target de npc, of later Wowhead opnieuw). Tot dan: AFGELEID, niet gemeten.


## 📌 Ouder, maar nog niet af — staat in `docs/NEXT_SESSION_ARCHIVE.md`

De historie is afgesplitst (2 sep en 6 nov). Deze secties lezen daar nog als OPEN, dus ze
staan hier bij naam — een openstaand punt mag niet verdwijnen door oud te zijn.

⚠️ Bewust te ruim: de lijst kijkt alleen naar de kop. Is een punt af, zet een stukje van de
kop met de reden in `KNOWN_DONE` in `tools/split_handoff.py` en draai
`python "<repo>/tools/_probe.py" run split_handoff --reindex --write`. Niet met de hand
bewerken: dan loopt de lijst binnen een week uit de pas met het archief.

- ✔️ (a gedaan 21 dec) MORGEN, ma 21 dec — eerst dit (slot Bouwchat 20-12)
- ▶▶▶ VOOR MORGEN (4 dec) — eerst doen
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
