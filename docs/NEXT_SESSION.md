# Midnight Helper — waar we staan

## ▶▶▶ 29 dec (Bouwchat 28-12) — Resurrection Sickness: de tijd wacht; stand van Smart Buff (Forever, NA 6.2.0, alleen op main)
- `FWIW_SICK_B` (What is what) heeft een zin erbij: de tijd loopt alleen als je met deze character speelt. Bron: Rob in het spel, 29 dec, één waarneming; de lezing "de tijd staat stil" is van Sparring 28-12. Vertaald door ons in nl/de/fr/es/pt/ru;
  itIT had deze tekst al niet en toont Engels. `NEWC_FIVE_4` en `FDEATH_COST_FMT` bewust niet veranderd. `/reload` is genoeg.
- 🔴 **112cd31 (Smart Buff terug in de vorm) is nog NIET getest.** Rob zei *"de smart buff werkt goed"*, maar volgens Sparring 28-12 is het spel tussen 23:04 en 00:38 niet herladen, en toont het logboek na 23:13 bij herkende knoppen alleen MH SHIFT-X voor Mark of the Wild.
- Wel GEMETEN door Sparring: Smart Buff gaf om 23:08 rank 3 aan een level 11, "worked". Dat past bij `LEVEL_GAP` = 10; level 10 en 20 zelf zijn nog niet gemeten.

## ▶▶▶ 28 dec (Bouwchat 28-12) — Ravage op 3 in Prowl; de buff-macro's met een eigen plaatje; het Smart Buff-logboek hersteld (Forever, NA 6.2.0, alleen op main)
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
- **MH Smart Buff zet een Druid terug in zijn vorm GEBOUWD, wacht op Robs test** (via Sparring 28-12). Rob: *"mijn buff die ik gebruikte met mijn druid brengt me niet meer terug in de vorm die il was ?!? ik doe dat met een macro op mijn muisknop"*.
  GEMETEN door Sparring: bijna al zijn buffs van die avond kwamen van MH Smart Buff; die had wel `/cancelform`, maar geen weg terug. AFGELEID: eerst zat Shift-X op zijn muisknop.
  Nu begint de macro met `/click MHBuff MiddleButton`: dezelfde knop en hetzelfde geheugen (20 s) als Shift-X en Shift-Z, met een eigen regel. Volgorde: vriend onder de muis = buff, ook in een gevecht; anders een vorm onthouden = terug (buiten combat); anders vriend als doelwit = buff; anders niets, alleen de hint.
  Teruggaan wint dus van een vriend als doelwit (advies van Sparring 28-12, niet Robs woorden). Deze knop cast nooit een eigen buff. De hint komt bij de Druid uit de knop, niet meer uit een `/run`-regel in de macro.
  AFGELEID, niet gezien: ga je terug met een vriend nog als doelwit, dan vraagt dezelfde druk ook om de buff. Het spel hoort die te weigeren door de global cooldown; misschien zie je een rode melding.
  Offline: 2056 controles goed (7 talen, 3 vormlijsten, mouseover aan en uit; langste macro 238 tekens). Mage, Priest en een Druid zonder diervorm houden de oude macro. Zien: `/mh smartbuff`, regel "back into the form".
- Offline voor de rank op de toetsen: 59866 controles (blok, 6 talen, 3 classes, level 1-60) en 5122 (Smart Buff) goed. In het spel nog niet gezien; `/reload` is genoeg, geen Undo + Place.
- Offline: 456 controles (Ravage, 8 talen, 2 indelingen) en 4262 (Smart Buff) goed; class_check 0 fout, 0 nakijken. Smart Bless' plaatje is niet los getest. In het spel alleen Ravage op toets 3 gezien (zie boven). `/reload` is genoeg, geen Undo + Place.
- Voor de volgende release: de class-teksten van de Druid zijn veranderd, dus eerst een controleronde.

## ▶▶▶ 28 dec (Bouwchat 28-12) — trainerpagina: korte woorden; macrovenster op het goede tabblad (Forever, NA 6.2.0, alleen op main)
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

## ▶▶▶ 28 dec (Bouwchat 28-12) — MH Smart Buff kiest zelf de rank (Forever, NA 6.2.0, alleen op main)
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

## ▶▶▶ 28 dec (Bouwchat 28-12) — oordeel naast het dobbelvenster (Forever, NA 6.2.0, alleen op main)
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
  SuperTrack), voor als 1.60.2 live gaat, en de twee van 19 dec (Camping-tekst, gratis Apprentice Riding).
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

## ▶▶▶ 21 dec (Bouwchat 21-12) — de stand
- ✅ 6.0-klus 3 Barrow Deeps: BARROW-rij in `ForeverRaidGuideData.lua` kreeg `entrances` (Winterspring 1452,
  49.8,47.2, warden = true); `ForeverTravel.lua` EntranceFor leest die (dichtstbijzijnde wint), en bij de
  Winterspring-ingang zegt het venster FDEATH_BARROW_WARDEN (7 talen). Gids toont de raid niet dubbel. Bronnen +
  wat AFGELEID is: IDEEEN "dood in Barrow Deeps". Test: `/mh ghost test barrow` in Winterspring.
- ✅ 6.0-klus 2 Winter Veil: `ForeverWinterVeil.lua` pins operatorDur (Durotar 1411, 50.0,13.5; warcrafttavern +
  guide.wow4ever.se 2 spelers + Wowhead "Durotar (2)") en operatorRG (Riverglades 2548, 77.8,56.2; alleen
  warcrafttavern met coördinaat, cand). Stap 1 Horde had geen pin, nu wel; RG voor beide. FWV_PRESENTS_H nieuw
  (enUS, nlNL, de/fr/es/pt in Translations2026, esMX, ruRU). Object 180796 Winter Wondervolt; Wowhead-tooltip 404.
  Tirisfal 61.1,59.3 (1 bron) niet ingebouwd. NIET gemeten: geeft de Operator in Forever de quest.
- ⏳ 6.0-klus 4 (escort + laagwissel), STAP 1 METING gebouwd in `ForeverLayer.lua`: tellers per event (d.counts),
  quest-timers bij elke wissel, mislukte quests met "x s na een laagwissel" (d.fails), `/mh layer`. GEMETEN vooraf in
  Robs Forever-SV: 40 logregels, SHARD_TRANSFER ±2 s vóór ZONE_CHANGED_NEW_AREA, IMMINENT/CANCELLED 0×. Dus nu geen
  waarschuwing vóóraf te bouwen. Offline test: scratchpad `layer_test.lua`.
- ⏳ 6.0-klus 5 (balken na spec-wissel), STAP 1 METING: nieuw `Modules/ForeverBarsProbe.lua` (alleen Camelot-toc,
  herstart nodig), `/mh barspec` (Core.lua route, CommandList unlisted). Telt knoppen per talentset bij elk laden
  (0/+3/+15 s), bewaart dalingen; probeert 3 talentset-API's (geen gemeten). Verandert niets.
- ✅ Schadecijfers (Robs screenshot via Sparring 21-12: "off", CombatDamage/Healing=0, Periodic/PetMelee/PetSpell=1).
  Geen fout in de schakelaar: een klik zet alle vijf (`ApplyFct`, GEMETEN in code). De gemengde stand komt van Robs twee
  `/console`-commando's van 20 dec. Wel: `/mh camera` zei gewoon "off" en verborg dat. Nu staat er "(MIXED: …)" als de
  vijf verschillen (`CameraZoom.lua` PrintFctStatus). NIET gemeten: of Periodic/Pet nog cijfers tonen als CombatDamage=0.
- 📌 Rob via Sparring 21-12, letterlijk: *"we doen ze allemaal voor deze release"* = ja op de 6.0-lijst (geen tag-go):
  1 elixirs ✅, 2 Winter Veil Powderfuse Port, 3 Barrow Deeps geest Fallen Warden, 4 escort + layer-wissel, 5 actiebalken
  na spec-wissel. Slaapzak-regel zweeg terecht (`/mh camp`: Well-Rested 3 stacks); echte melding nog niet gezien.
- ✅ Elixir-duur (6.0-klus 1, Sparring 21-12, op de vaste ja voor bevestigde fouten): `ForeverReadyBoardData.lua`,
  38 van de 67 elixir-`dur`-regels gerepareerd. GEMETEN in DB2 wowf 1.60.1.71542 (SpellMisc.DurationIndex →
  SpellDuration): index 42 = 3600 s voor alle elixirs, behalve Firewater 17038 en SoD Lesser Arcane Elixir 439959:
  index 30 = 1800 s. Flask 17626 = 367 = 7200 s (controle). Klopt met hotfix 11 dec. GEMETEN: geen code leest
  `dur` (grep `\.dur\b`, controle ForeverShield raakt), dus speler ziet niets; geen diagnose nodig.
  World buffs (hotfix 9 dec): MH noemt ze nergens in code of tekst (grep, controle "Rallying Cry" raakt); alleen het
  niet-gebouwde idee in IDEEEN ("world buff komt eraan") kreeg een ⚠️-regel. REGIE "elixir-duur (75 dur-regels)" is
  hiermee af (75 = 8 flasks + 67 elixirs; flasks niet aangeraakt).
- ✅ GETEST 21 dec (Rob via Sparring 21-12): rolknoppen in de gids, rol-tips (porties 1–11), zoeken = klein kaartje,
  rol-regel + rolknoppen op het kaartje (*"helemaal goed gekeurd :)"*). TESTLIJST 18 regels afgevinkt, IDEEEN op Af,
  Notion-kaartjes 43d3… en 43c3… op Af. Nog open: rol-tip in een echte raid, baas zonder rol-tips (geen knoppen),
  slaapzak-regel, schadecijfers-schakelaar, naam-guard.
- 📌 Robs besluiten (via Sparring 21-12): (1) volgende grote versie = **6.0 "Role Call"** zodra de rol-tips voor álle
  dungeons + raids klaar zijn (letterlijk *"2 jouw advies"*); versienummer + tag pas na zijn letterlijke go.
  (2) elke [MOET GEFIKST] van een wachter wordt dezelfde ochtend een Notion-kaartje "Bouwchat / Wacht op jou"
  (letterlijk *"1 ja"*; Sparring maakt de kaartjes). Beide in IDEEEN.md.
- ⏳ Rol-tips alle dungeons + raids: 12 porties (plan: P1 RFC/Thanes/Lordaeron/WC, P2 DM/SFK/Stocks, P3 BFD/Excavation/
  Dalaran/Gnomer, P4 RFK/Drowned/RFD, P5 Krol/Ulda/ZF, P6 Mara/Alcaz/ST, P7 BRD, P8 DM(Dire Maul), P9 BRS+Blackmaw,
  P10 Shaper+Scholo, P11 Strat, P12 raids Ony/Barrow/Hyjal). 291 bazen, 11 (SM) al klaar. Bestanden per portie:
  docs/forever/ROLTIPS_P<n>_A/B_2026-12-21.md. P1 + P2 ronde A gestart 21 dec.
  Gereedschap (scratchpad Bouwchat 21-12, herbruikbaar; kopieer naar je eigen scratchpad): `roles_insert.py <map.txt>
  [--write]` (regel per baas `<KEY>_<n> | tank = {...}, ...`, zet `roles =` na de tip-regel, weigert dubbelen) en
  `roles_check.lua/.py` (elke roles-sleutel: bestaat in enUS, %s-aantal = args in alle 7 talen, {npc=} = baas op
  dezelfde pagina). ⚠️ `{npc=}` geeft ALLEEN de naam van een BAAS van die pagina (RoleText); bijdieren dus als gewoon
  woord ("the bats"), spellnamen via spell-id.
  ⚠️ Twee ronde-B-agenten tegelijk = botsing op probe_job.txt (gamedata). B's dus na elkaar; ronde A mag parallel.
- ✅ GEBOUWD portie 2 (DM, SFK, Stockade): B = docs/forever/ROLTIPS_P2_B_2026-12-21.md (36 CONFIRMED, 14 WEAKEN met
  nieuwe tekst, 0 WRONG, 5 UNSURE eruit; 47/47 spell-ids in Forever DB2 71542, controle 8690). 50 rol-tips op 21 bazen
  (Razorclaw, Bruegal: geen). enUS + nlNL door mij, de/fr/es/pt/ru door mh-writer. Bijdieren als gewoon woord (Watchmen,
  Blackguards, papegaai, vleermuizen, voidwalkers); Hamhock "lightning spell" (id 421 niet zeker: 2,5 s in DB2, bron
  zegt 2 s). FOUT IN ONZE TEKST hersteld (B): FDG_SFK_8_D3 "often the tank" weg, in 7 talen (bronnen: willekeurige
  speler). OPEN (B, onzeker, niet aangeraakt): FDG_SFK_9_D2/_T (Deathsworn Captain "two helpers"; 1 bron),
  FDG_SFK_1_D1 (✅ 23 dec: tekst zegt nu "a player"), FDG_SFK_5_D1 (aantal vleermuizen), FDG_DM_6_T (✅ 23 dec: blijft, `_RD` volgt hem nu).
- ✅ GEBOUWD portie 1 (RFC, Thanes, Lordaeron, WC): B = docs/forever/ROLTIPS_P1_B_2026-12-21.md (29 CONFIRMED, 17
  WEAKEN, 0 WRONG, 13 UNSURE eruit; 22/22 ids in Forever DB2 + 25 extra, controle 8690). 46 rol-tips op 22 bazen.
  Twee kandidaat-ids (Sleep 700/8040, Cleave, Sinister Strike, Healing Touch) = geen %s maar een gewoon woord
  ("sleep spell"). Bijdieren als gewoon woord (summoner, golems, spinnen, slangen, "the friendly druid you escorted").
  Geen fouten in onze tekst bewezen. OPEN (B, betwist): FDG_LORD_2_D2 ("almost half his health … loses threat": geen
  bron zegt het, DB2 17307 heeft geen threat-effect — sterkste kandidaat voor een fout), FDG_RFC_4_T (doodvolgorde
  betwist), FDG_THANES_3_D2 (charge betwist), FDG_THANES_1_D3 (interruptbaar onbewezen), FDG_WC_2_D2 ("when low").
- ✅ GEBOUWD portie 3 (BFD, Excavation, Dalaran, Gnomeregan): B = docs/forever/ROLTIPS_P3_B_2026-12-21.md (23
  CONFIRMED, 15 WEAKEN, 1 WRONG gecorrigeerd, 5 UNSURE eruit; 35/35 ids in Forever DB2, controle 8690). 39 rol-tips op
  23 bazen (vertalingen mh-writer, 0 esMX; nieuw in de packs: "offensive dispel", "health potion", adds — even
  nalezen in een controleronde). Twee kandidaat-ids (Knock Away 10101/11130, Fire Shield 184/3053) en niet-gecheckte namen (Wild
  Regeneration, Mana Burn) = geen spellnaam. FOUT/BETWIST in onze tekst: FDG_BFD_6_D1 "No special moves" weggehaald in
  7 talen (bronnen 2 tegen 2: Leech Pulse volgens conquestcapped + WT; geen id gecheckt, dus niets toegevoegd).
- ✅ GEBOUWD portie 4 (RFK, Drowned, RFD): B = docs/forever/ROLTIPS_P4_B_2026-12-21.md (27 CONFIRMED, 14 WEAKEN, 2
  WRONG gecorrigeerd, 16 UNSURE eruit; ids 8286, 8285, 8361, 8270, 1282511, 12255, 12946 in DB2). 41 rol-tips op 21
  bazen. Spells zonder één gecheckt id als gewoon woord; getallen (seconden, yards, %) weggelaten. Blind Hunter: geen
  rol-tips (herhaalden de Tip). FOUT in onze tekst hersteld: FDG_RFK_8_D2 zei dat alleen de vleermuizen silencen; nu
  "he and the bats" (4 bronnen: Sonic Burst van de baas zelf), in 7 talen. "Belnistrasz" (geen baas) = "the friendly NPC".
  Vertalingen mh-writer (41 per taal, 0 esMX). NALEZEN in een controleronde (nieuwe woorden, niet gemeten tegen de
  client): NPC = PNJ (fr/es/pt) / НИП (ru) / NPC (de); burst = Burst/burst/ráfaga de daño/бурст; gewone woorden die
  toevallig op een spellnaam lijken (de Schattenblitz/Frostblitz/Feuernova, fr trait de l'ombre/éclair de givre/nova de
  feu, es descarga de sombras/escarcha, nova de fuego).
- ✅ Rob testte de rol-tips (via Sparring 21-12): *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ...
  damage als we knopjes drukken"*.
- ✅ GEBOUWD: rolknoppen op het kleine kaartje (Rob via Sparring 21-12: *"krijg inderdaad het kleine kaartje, maar ik kan
  daar geen rol in kiezen"*). ForeverDungeonGuide.lua: nieuwe local FillCard(f) (titel, regels, rolknoppen; ook na een
  klik) + ns.ForeverBossCardRefresh (aangeroepen vanuit ns.ForeverDungeonGuideRefresh, dus een keuze in gids/What to
  press volgt ook op het kaartje). Knoppen: S.Button 46x18 linksonder op de rij van "Boss guide" (kaartje groeit niet),
  zelfde regels als de gids (rol-tips + 2+ rollen + knoppen aan), zelfde gedeelde keuze (ns.ForeverGuideRoleClick).
  Geldt bij target én zoektreffer; de klik laat strata en knop-doel van het kaartje staan. Offline (card_test.lua) 26/26.
- ✅ GEBOUWD: zoektreffer op een BAAS opent het kleine kaartje (Rob via Sparring 21-12, zoekend op Taragaman:
  *"eigenlijk verwachte ik een los venster met alleen Taragaman"*). Nieuw ns.ShowForeverBossCard(map, boss) in
  ForeverDungeonGuide.lua: ShowCard + knop opent de grote gids OP die baas (card.open.boss) + strata DIALOG en Raise
  (het Forever-venster met de zoekbalk is DIALOG, het kaartje MEDIUM: zou erachter vallen, AFGELEID); cardWhy "search
  hit: …". ForeverOverview.lua zoekrij "boss": eerst het kaartje, valt terug op de grote gids. Plaatsen (dungeon/raid)
  en items openen nog de grote gids. Target-regel (CardDecision) ongewijzigd; een target-kaartje zet de strata terug op
  MEDIUM. Bewust: bij een zoektreffer verschijnt het kaartje ook als het in Quiet helpers uit staat (je vroeg erom).
  Offline test (card_test.lua) 18/18.
- ✅ GEBOUWD: rol-tip op het kleine baaskaartje (Robs vraag of je bij een baas een losse pop-up krijgt; Sparrings
  advies). ForeverDungeonGuide.lua BossLines(b, g): na de Tip één regel voor MyRole() (zelfde tekst als de grote gids,
  RoleText + RoleWord), geen "other roles". Geen rol-tip = kaartje ongewijzigd. Diagnose: `/mh bosses check` regel
  "small boss card role line: <rol> — <reden>". GEMETEN in de code: het kaartje zoekt bazen in ns.FOREVER_DGUIDE, waar
  ook de raids in staan, en toont alleen als IsInInstance() true is; dat dat in een raid true is, is AFGELEID (API),
  niet in Forever gemeten. Offline test (scratch card_test.lua: dungeonbaas, rolkeuze, baas zonder tips, raidbaas) 9/9.
- ✅ GEBOUWD portie 12 (raids Onyxia, Barrow Deeps, Hyjal): B = docs/forever/ROLTIPS_P12_B_2026-12-21.md (14 CONFIRMED,
  14 WEAKEN, 1 WRONG, 36 UNSURE eruit — 60 van A's 65 tips hadden één bron, Campfire). 25 rol-tips op 16 bazen; weggelaten:
  close repeats (HY_4 D/H, HY_9 D). roles_insert.py kreeg tolerantie voor commentaar achter de tip-regel (raid-data).
  FOUT hersteld (7 talen): FDG_BAR_4_T "about 4 minutes" -> "against an enrage" (Blizzard-hotfix 16 dec, Kaivax post #27:
  enrage +60 s). NIET overgenomen (B fout): ONY_1_T "Taunt works on her" BLIJFT — B las het oude onyxia_B (11 dec); de
  raidcheck van 16 dec (docs/forever/RAIDCHECK_ONY_A/B_2026-12-16.md) vond 4 Forever-bronnen dat taunt werkt (WT Forever:
  "that's not the case in Forever"). Het data-commentaar bij ONY_1_T ("no taunt") is verouderd. OPEN: ONY_1_D4 Tremor
  "near the raid" (B: alleen eigen party; 1 Forever-bron + 1 Classic-wiki = niet genoeg); HY_12_D1 mist "+15% damage
  taken" (DB2 1270810) — de nieuwe healer-tip HY_12_RH zegt het wel; HY_12 regen-bug niet beslecht.
  Venstertest nu MET raids: scratch guide_test2.lua (laadt ook ForeverRaidGuideData.lua): 31 pagina's, 0 fouten,
  24 rol-blokken op raidpagina's. (De oude guide_test.lua laadde alleen de 28 dungeons.)
  ✅ ROL-TIPS ALLE DUNGEONS + RAIDS KLAAR (21 dec): 523 rol-tips (incl. SM; geteld door roles_check) op 28 dungeons + 3 raids, in 7 talen.
  Volgende: Robs test; dan release 6.0 "Role Call" alleen op Robs letterlijke go.
- ✅ GEBOUWD portie 11 (Stratholme): B = docs/forever/ROLTIPS_P11_B_2026-12-21.md (16 CONFIRMED, 18 WEAKEN, 1 WRONG
  gecorrigeerd, 22 UNSURE eruit; ids 16798, 7713, 12734, 17293, 4962, 10887, 17307). 28 rol-tips op 14 bazen; weggelaten:
  6 die de Tip herhaalden + 9 D (herhaalde D3); bazen 1, 8, 12, 15 geen. B beslechtte: STRAT_11_D1 "40%" KLOPT
  (Blizzard Forever-hotfix 9 dec: "should now always transform when his health reaches 40%"); STRAT_14_T blijft (7
  bronnen). FOUTEN in onze tekst hersteld (7 talen): STRAT_5_D2 Malown "fears the group" -> "one player at a time" (2
  onafhankelijke bronnen); STRAT_16_D2/_T Maleki: ijs op "a player" (bronnen 4 tegen 4 tank/speler) en "cannot be
  dispelled" (DB2 16869 Ice Tomb DispelType 0, 10 s).
- ✅ GEBOUWD portie 10 (Shaper's Terrace, Scholomance): B = docs/forever/ROLTIPS_P10_B_2026-12-21.md (43 CONFIRMED
  waarvan 8 "nothing special", 10 WEAKEN, 9 WRONG gecorrigeerd, 13 UNSURE eruit; ids 1287756, 27688, 18702). 48 rol-tips
  op 23 bazen; weggelaten: 6 die de Tip (bijna) herhaalden. FOUT in onze tekst hersteld: FDG_SHAPER_10_T (Vitrix)
  "Everyone except the tank stays more than 10 yards away" -> ranged + healer weg, melee mag blijven (5 bronnen; DB2
  1312870 Poison Shock = 10-yard gebied rond het doel), in 7 talen. FDG_SHAPER_10_D2 ("very dangerous") blijft.
- ✅ GEBOUWD portie 9 (BRS, Blackmaw): B = docs/forever/ROLTIPS_P9_B_2026-12-21.md (41 CONFIRMED waarvan 12 "nothing
  special", 14 WEAKEN, 3 WRONG gecorrigeerd, 29 UNSURE eruit incl. heel Bannok; ids 16468, 16497, 1243318). 36 rol-tips
  op 19 bazen; weggelaten: tips die (bijna) de Tip herhaalden (Vosh'gajin H, Wyrmthalak T, Jed T, Beast D, Withermaw
  D/H, Impaan D, Bonesnout H, Unbound D, Varrox D). Bloodmane: alleen "spread out", GEEN doodvolgorde (die is 5 dec bewust
  weggelaten na de Purge-wijziging; B's bronnen zijn mogelijk van vóór die hotfix).
  GEMETEN (B, DB2 GroupFinderActivity 71542): UBRS = 10 spelers (837), LBRS = 5 (812); MH heeft al `ten = true`.
  FOUT in onze tekst hersteld: FDG_BMAW_7_T (Varrox) "runs out of the group at once" -> "must walk to him; once free,
  move away" (DB2 1246456 Crimson Wrest: fear- + slow-aura; 4 bronnen), in 7 talen. Bijnoot: het Varrox-commentaar in
  ForeverDungeonGuideData.lua ("alleen MOBU, weggelaten") is verouderd — 4 bronnen zeggen interrupt nu ook (✅ 23 dec bijgewerkt).
- ✅ GEBOUWD portie 8 (Dire Maul): B = docs/forever/ROLTIPS_P8_B_2026-12-21.md (39 CONFIRMED waarvan 7 "nothing
  special", 11 WEAKEN, 0 WRONG, 4 UNSURE eruit; ids 22735, 22714, 22421, 22478, 22860, 22859, 22950). 39 rol-tips op 18
  bazen; weggelaten: 4 die de Tip herhaalden (Lethtendris D, Cho'Rush D, Illyanna D, Tsu'zee D). Klasse-spells
  (Divine Shield, Ice Block, Fear Ward, Tremor Totem, Sunder/Expose Armor) als gewoon woord. Geen fouten in onze tekst
  (B). Let op: Wowhead "Spell #11599" (Alzzin) bestaat NIET in Forever DB2 — nooit gebruiken.
- ✅ GEBOUWD portie 7 (BRD): B = docs/forever/ROLTIPS_P7_B_2026-12-21.md (39 CONFIRMED waarvan 16 "nothing special", 16
  WEAKEN, 1 WRONG gecorrigeerd, 7 UNSURE eruit; ids 13899 Fire Storm, 15636 Avatar of Flame, 17492 Hand of Thaurissan).
  35 rol-tips op 19 bazen; weggelaten: 4 die de Tip herhaalden (Bael'Gar T, Angerforge D, Flamelash D, Magmus T) en Ring
  of Law (tip over één willekeurige kampioen). B beslechtte: The Seven komt op een timer (BRD_18_D2 blijft), Avatar of
  Flame = immuun voor magie (DB2 15636 school mask 126), Flamelash-adds = burning spirits, Angerforge-helpers bij lage
  health (BRD_11_D1 blijft). Onze tekst: FDG_BRD_21_D2 "a stun on the tank" -> "a stun" in 7 talen (betwist wie).
  ✅ De drie ZF-twijfels (Sparring 21-12) in P7 B via DB2: ZF_4_T Theka BEVESTIGD (11089 transform + immuun physical/
  shadow); ZF_3_T Antu'sul en ZF_9_D2 Ukorz NIET TE METEN (DB2 heeft geen NPC->spell-koppeling) -> blijven staan.
  NALEZEN (vertalingen P7, mh-writer): "voidwalkers" verschilt per blok (ptBR SFK_6 "Emissários do Caos" vs BRD_18
  "caminhantes do vazio"; esES idem) — één woord kiezen; gewone woorden die op clientnamen lijken (fr "choc de feu",
  "explosion mentale", es/pt "explosión/explosão mental", de "Schattenblitz").
- ✅ GEBOUWD portie 6 (Maraudon, Alcaz, ST): B = docs/forever/ROLTIPS_P6_B_2026-12-21.md (37 CONFIRMED, 26 WEAKEN, 0
  WRONG, 6 UNSURE eruit; ids 1275847 Reveal Form, 1271604 Searing Scales). 53 rol-tips op 23 bazen (Noxxion damage weg:
  herhaalde MARA_1_T). Vertalingen incl. nlNL: mh-writer. FDG_ALCAZ_4_D1 "black dragon" -> "dragon" in 7 talen
  (bronnen: rood FORG+FDB tegen zwart warcraft.wiki.gg). Geen fouten in onze tekst (B).
  🔴 GEMETEN (scratch order_check.lua): de tip-nummers volgen NIET altijd de lijstvolgorde. Afwijkend: Maraudon
  (Gizlock = MARA_7, Vyletongue = MARA_3, Celebras = MARA_4, Meshlok = MARA_5, Landslide = MARA_6) en Blackmaw
  (Impaan = BMAW_2, Withermaw = BMAW_1). Alle andere 284 bazen: plek = nummer, dus porties 1-5 staan goed.
  Bij Blackmaw (P9) dus op NAAM koppelen, niet op plek.
- ✅ GEBOUWD portie 5 (Krol, Uldaman, ZF): B = docs/forever/ROLTIPS_P5_B_2026-12-21.md (21 CONFIRMED, 29 WEAKEN, 5
  WRONG gecorrigeerd, 8 UNSURE eruit; ids 1282071, 1280259, 1282394, 10061, 9482, 3636, 10252, 11836 = elk de enige
  DB2-rij met die naam). 56 rol-tips op 26 bazen. Vertalingen incl. nlNL: mh-writer. Bijdieren/niet-bazen (Terrorhowl,
  Eric/Olaf/Baelog, Murta/Oro/Raven, Geologists) als gewone omschrijving. OPEN (B, niet bewezen, NIET aangeraakt):
  FDG_ZF_3_T (Antu'sul "healing totem": MaxDPS-log toont alleen Earthgrab Totem; 1 bron = niet genoeg), FDG_ZF_9_D2
  (Ukorz enrage), FDG_ZF_4_T (Theka changes form). Naamnoot B: client zegt "Handler Ashka" en "Overseer Mugg".
  ⏭️ Sparring 21-12: die drie (ZF_3_T, ZF_9_D2, ZF_4_T) mee in de eerstvolgende ronde B (P7 B): Forever DB2 kijken of
  de spells bij die NPC horen. DB2 bevestigt = blijft; DB2 spreekt tegen = verbeteren in alle talen; niet te meten =
  laten staan + één regel melden.
  ULDA_4_RT zonder spellnaam (las "piece from Summon Obsidian Shard"), in 7 talen herschreven. NALEZEN: de gewone
  woorden "Kampfrausch", "Schattenblitzsalve", "Heilwelle" (deDE) kunnen ook de clientnaam van een spell zijn.
- ✅ The Baron FDG_LORD_2_D2: P4 B vond bronnen (Wowhead Forever journal "threat drop", Icy Veins 19 okt "knockback that
  reduces tank threat", Method 17 nov "nearly half of the tank's health"); tekst blijft (Sparrings regel).
  ⏭️ (afgehandeld) Sparring 21-12: FDG_LORD_2_D2 (The Baron "almost half his health … loses threat") apart laten nakijken in de
  eerstvolgende ronde B (P4 B): Forever DB2 (spells/effects van de baas) + bronnen. Bron gevonden = tekst blijft;
  geen bron = alleen dat zinsdeel weg in alle talen (+ check_drift) en melden in de portie-regel.
  Witherfang (LORD_1) rol-tips bewust zonder hij/zij ("the boss"): geslacht niet gemeten; de oude LORD_1_T in
  de/fr/ru zegt "his", enUS is neutraal. Vertalingen portie 1: mh-writer (46 per taal, 0 esMX).
- ✅ GEBOUWD (a) rolkeuze in de Forever Boss guide (Sparring 21-12 "Start (a)", grond Robs zin van 20 dec hieronder).
  GEMETEN eerst: What to press bewaart zijn keuze in `ns.db.foreverOrderView[GUID]` = index in ROLES[token], alleen
  voor Druid/Priest/Paladin/Shaman (ROLE_BUTTONS), aan/uit via `ns.db.foreverOrderRoleBtns` (Quiet helpers).
  Nieuw in ForeverHowToPlay.lua: `ns.ForeverGuideClassRoles`, `ns.ForeverGuidePickedRole`, `ns.ForeverGuideRoleClick`
  (rol van een ROLES-index: healer = true → healer, "tank" in de titel → tank, anders dps). EÉN keuze: heeft de class
  What-to-press-knoppen en is een passende rol nu speelbaar, dan zet de gids díe (bij voorkeur de getoonde, anders je
  talentrichting); anders (Warrior, < level 10) een gids-eigen keuze `ns.db.foreverGuideRole[GUID]`. Nieuwste klik wint:
  ForeverOrderRoleClick wist de gids-eigen keuze en ververst de gids. ForeverDungeonGuide.lua: MyRole() kijkt eerst naar
  die keuze (wint ook van de groepsrol); tekstknoppen (S.Button, client-woorden TANK/HEALER/DAMAGER) rechts op de
  naamregel, alleen op een pagina met rol-tips, class met 2+ rollen, knoppen aan. Getoond = actief, door jou gekozen =
  goud vlak (S.SetMarked). GEEN iconen: per rol niet voor elke class gemeten (Warrior heeft er geen in ROLE_ICONS).
  Diagnose: `/mh bosses check` → "role tips follow: <rol> — <reden>" + "role buttons in the guide: …".
  Teksten: FDG_ROLE_BTN_PICK/_MINE/_AUTO/_SHARED nieuw; FORDER_ROLE_TIP(_DRUID) laatste zin "… this panel and the boss
  guide show" (was "this panel"). enUS/nlNL/de/fr/es/pt/ru door ons (geen esMX-regel nodig: geen spelwoord). check_drift
  0; luac 455 bestanden OK. Test offline (scratch role_test.lua, echte HowToPlay + gids geladen): 21/21 OK. Echte
  weergave NIET gezien: wacht op Robs test (TESTLIJST "21 dec (Boss guide: zelf je rol kiezen)"). `/reload` genoeg.
- Open: (b) rol-tips andere dungeons = pas na Robs ja via Sparring; (c) Robs open tests slaapzak + schadecijfers.
  ⏩ (b) HEEFT NU ROBS JA (via Sparring 21-12, letterlijk: *"Wat betreft de dungeons en de rolls dergelijke: die moeten
  natuurlijk voor allemaal komen en ook voor de raids."*) — alle dungeons + raids, in porties; "per dungeon Robs ja"
  vervalt.
- ✅ GEBOUWD: UnitFullName-guard (API_WATCH [2026-12-20] [MOET GEFIKST] #1, Forever-PTR 1.60.2: "UnitFullName … now
  return secret values under the same conditions as UnitName"). Sparring 21-12: *"Ja op #1: doe de guard tussendoor, op
  de 3 Forever-plekken én de 4 retail-plekken"* (vaste ja bevestigde fouten). Nieuw `ns.PlayerFullName()` in Core.lua
  (pcall + ns.CanAccessText: secret → nil, "" blijft ""). Gebruikt in ForeverWarnings.lua:433, ForeverVendors.lua:1058,
  ForeverRanks.lua:97 (alleen de naam, zoals de oude `UnitFullName and …` deed → sleutels ongewijzigd),
  AltOverview.lua:470, VaultReminder.lua:132, CurrencyAccount.lua:232 (alleen naam, als vroeger), ClickCast.lua:368.
  UnitName-terugval daar ook via CanAccessText. Grep na afloop: 0 kale aanroepen (positieve controle: FriendMarks.lua:206
  gevonden, die was al afgedekt via Key()). Test offline (scratch fullname_test.lua, de echte functies uit Core.lua) 8/8.
  Of je EIGEN naam ooit secret wordt: NIET gemeten (AFGELEID waarschijnlijk niet). #2 (TOC 16002) en #3 (SuperTrack in
  instances): niets gedaan, Sparring zet ze als Notion-kaartje. Live-datum 1.60.2: onbekend (websearch 21 dec).

## ✔️ (a gedaan 21 dec) MORGEN, ma 21 dec — eerst dit (slot Bouwchat 20-12)
Rob, 20 dec, via Sparring: *"het ziet er goed uit, maar ik wil het graag ook dynamisch kunnen veranderen van rol, bij
what 2 press kan ik al de rol kiezen."* + *"onthoud dit voor morgen want we gaan slapen"*.
1. **(a) Rolkeuze in de Forever Boss guide**, op dezelfde manier als in What to press: zelfde knop/stijl
   (ForeverHowToPlay.lua: ns.IsForeverOrderRoleButtonsOn / ns.ForeverOrderRoleClick). Eerst METEN of die keuze daar
   opgeslagen wordt (en waar); zo ja: de gids deelt die keuze. Nu kiest de gids de rol in ForeverDungeonGuide.lua MyRole()
   (= ns.ForeverGuideMyRole: groepsrol, anders ForeverIsTank / IsForeverHealerBand). De keuze moet daar vóór komen.
   Diagnose: zeg in een bestaande diagnose welke rol en waarom.
2. **(b) Rol-tips op de andere dungeons**, dezelfde aanpak (ronde A tips-xhigh + ronde B mh-research, alleen B's
   "safe" lijst, namen via spell-id/{npc=}), per stap na Robs ja. Proef SM: docs/forever/ROLTIPS_SM_A/B_2026-12-20.md.
3. **(c) Open tests van Rob:** de slaapzak-regel in Do this now (TESTLIJST "20 dec (slaapzak klaar …)") en de schakelaar
   "Damage numbers over enemies" (TESTLIJST "20 dec (schakelaar: schadecijfers …)"; welke CVars Forever kent: `/mh camera`).
Stand 20 dec avond: alles gepusht, laatste commit zie `git log -1`. Live: 5.21.1 (CurseForge + site). Op main sinds 5.21.1,
nog niet uit: slaapzak-regel, schadecijfers-schakelaar, Boss guide v2 (tabs, kaartjes, rol-tips SM). Geen tag zonder
Robs letterlijke go.

## ▶▶▶ 20 dec (Bouwchat 20-12) — de stand
- Robs testuitslag Midnight (via Sparring 20-12): Midnight en Forever starten zonder fouten; zoekbalk `winterveil` en
  `greench` vinden de Codex-kaart; kaart begint met "What is it.". Klacht: `/mh winterveil` opende het Codex bovenaan
  (Weekly reset/Great Vault), hij moest zelf scrollen.
- ✅ GEBOUWD (Sparring 20-12, vaste ja voor bevestigd ongemak): Core.lua `/mh winterveil` (retail-tak) roept na
  `OpenMidnightCodex("weekly")` nu `ns.MH_ScrollCodexToArticle("winter_veil_2026")` aan, dezelfde landing als een klik
  in de zoekbalk (NavSearch.lua r.397). De zoekbalk-landing zelf niet aangeraakt (code gelezen: werkt via
  pendingArticleId; Rob klaagde er niet over). GETEST: Rob via Sparring 20-12 *"midnight versie goed gekeurd :)"*.
- ✅ TESTLIJST Midnight afgevinkt (Rob 20 dec): 20 dec punt 1; 18 dec Codex-kaart punt 1 + 2; 19 dec Midnight-zoekbalk
  en "What is it.". OPEN: 18 dec punt 3 (tekst tegen het spel) en 4 (na 9 jan), 20 dec punt 2.
- ✅ TESTLIJST Forever afgevinkt (Rob 20 dec, *"forever 1 goed"* + screenshot Boss guide): 19 dec Camping punt 1;
  dungeongids Whitemane + Herod/Ravager. Rest open. Rob vindt de Boss guide-layout onoverzichtelijk: Sparring overlegt
  eerst met hem, NIETS bouwen tot er een opdracht is.
- ✅ GEBOUWD: Boss guide nieuwe opmaak (Rob via Sparring 20-12, letterlijk *"toch wil ik een betere layout in deze
  release voor de boss guide"*; Sparring gaf 6 punten). ForeverDungeonGuide.lua: `ForeverDungeonGuideText` geeft nu
  blokken met een `kind` (text/wing/boss/line/warn/tip/note/loothead/loot/section/foot); `Fill` tekent per soort
  (BLOCK_STYLE: inspringing, ruimte, lettertype, bolletje, lijn onder een wing, goud streepje bij een tip). Buit staat
  onder de baas die hem laat vallen (regel 2 = de stats tussen de haakjes van de rol-tekst, kleiner en grijs; in alle 7
  talen 109 van 113 rol-teksten met haakjes, GEMETEN). Waarschuwing = de ENGELSE tekst van de sleutel begint met
  "Do not/Don't/Never" (GEMETEN: 1 van 681 regels, FDG_SM_11_D3). Beide kolommen nu S.Card + S.Scroll (slanke balk; de
  grijze vierkantjes waren de knoppen van UIPanelScrollFrameTemplate, AFGELEID), plus een vervaging bovenaan.
  Gekozen dungeon: S.SetMarked (goud vlak) i.p.v. een uitgeschakelde knop. Geen teksten veranderd. NIET gedaan: een
  knop per wing (koppen met lijn zijn rustiger; meld het als Rob knoppen wil). Test: offline met nep-API (scratch
  guide_test.lua): 28 pagina's, venster voor alle 28 gevuld, 0 fouten; luac OK. Echte opmaak NIET gezien: wacht op
  Robs test (TESTLIJST "20 dec (Boss guide …)").
- ✅ Release 5.21.0 KLAARGEZET, NIET GETAGD (Sparring 20-12, Robs *"ben met je eens dat we klaar zijn voor de release
  maar toch wil ik een betere layout in deze release voor de boss guide"* = ja voor klaarzetten, GEEN tag-go): beide
  toc's 5.21.0, Changelog.lua + CHANGELOG_5210_1-6 (enUS), RELEASE_NOTES.md = docs/CURSEFORGE_5.21.0.md (cmp: gelijk),
  CHANGELOG.md, SITE_SEIN. NOG TE DOEN na Robs letterlijke go, vóór de tag: Rob `/reload` in Forever, dan
  `run build_gather_seed` (proefrun) + `--write`; dan `git tag -a v5.21.0 -m "…"` + push. Forever moet herstarten
  (nieuw bestand ForeverWinterVeil.lua); Midnight: /reload.
- ✅ RELEASE 5.21.0 (Rob via Sparring 20-12, letterlijk *"voor nu GO voor 5.21.0"*). Rob zag de nieuwe bazengids na een
  /reload: *"Dit ziet er veel beter uit, maar kan beter 🙂 maar dat doen we na de release"*. Gather-seed opnieuw: 157
  plekken op 9 kaarten. Tag v5.21.0 op de release-commit. SITE_SEIN = "getagd"; op "staat op CurseForge" zetten zodra
  de CF-API het bestand toont. NA de release (IDEEEN, niets gebouwd): bazengids kan beter (Rob kiest hoe); tips per rol
  tank/dps/healer (Rob: *"we kunnen natuurlijk ook de tank dps en healer tips toevoegen"*).
- ✅ 5.21.0 STAAT OP CURSEFORGE (Robs screenshot via Sparring: beide bestanden "Approved"; run 50597447666 groen;
  GitHub-release met beide zips GEMETEN). SITE_SEIN bijgewerkt; site-chat is door Sparring geseind.
- ✅ GEBOUWD voor 5.21.1: KERSTTHEMA (Rob via Sparring 20-12: *"a en b"*, *"graag ook voor de midnight versie :)"*,
  *"en de kerst sfeer is goed"*). NIEUW `Modules/WinterTheme.lua` (beide toc's, na LevelUpFireworks) + `Media/Winter/*.tga`
  (7 bestanden, gekopieerd uit de kluis E:\ComfyMCP\mh_kerst\00_KLUIS_goedgekeurd via scratch kerst_tga.py; TGA met
  oorsprong linksboven zoals Addon_Icon.tga, teruggelezen = de PNG, GEMETEN).
  A winterjasje 15 dec-2 jan (⚠️ sinds 28 dec t/m 26 dec, zie bovenaan; pc-datum, zoals de Codex-kaart): muts-logo (ns.MHLogoPath; UI.lua titel, Broker
  minimap), hulst + lint ACHTER het hoofdvenster (ns.WinterDecorate in UI.lua en ForeverOverview.lua: alleen het deel
  buiten de rand zichtbaar), sneeuw 5 px onder de knoptekst (ns.WinterSnowButton: Midnight ns.tabButtons, Forever
  S.Button). B aftellen: 31 dec vanaf 22:00 PC-klok (bewust niet de realmklok), klokje MidnightHelperNewYearClock
  (schaalbaar, sleepbaar, rechtsklik = vannacht weg); 0:00 → ns.PlayFireworksShow(3) (nieuw in LevelUpFireworks.lua,
  los van de level-up-schakelaar) via ns.WhenCalm, maar alleen tot 0:15. Schakelaars WINTER_SW / NEWYEAR_SW in
  Settings + Quiet helpers (standaard aan). `/mh xmas` (diagnose) + `/mh xmas test` (doet alsof het 23:59:50 is, zelfde
  code). 7 teksten in 7 talen + esMX (door ons; dungeon/delve/raid-woorden uit REZLUST_CLOSE_TIP). Test: scratch
  winter_test.lua met nep-klok, 16/16 OK; luac OK; lint 0 HARD. HERSTART nodig. Wacht op Robs test (TESTLIJST
  "20 dec (kerst: …)"). Niet gedaan: QuickBar-icoon blijft het gewone logo; versienummer 5.21.1 nog niet gezet.
- 🔧 Kerstthema RONDE 2 (Robs test in Forever, via Sparring: *"volgens mij mis ik dingen, zoals de kerst hulst en mutje
  op de icoon"*; sneeuw over de letters op lage knoppen; /mh xmas en de test werkten). Oorzaak hulst (AFGELEID uit de
  code): de deco hing aan het OnShow-hook van het venster, en ForeverOverview zet daarna zijn eigen OnShow (SetScript wist
  een eerder HookScript). Nu: deco = KIND van het venster (toont/verbergt vanzelf), BOVENOP (level +60, muis erdoor),
  hoeken 56 px waarvan 22 px buiten de rand (~13x6 px hulst binnen; titel x22 en X-knop vrij), lint 6 px óp de randlijn.
  Muts: het hele muts-logo had een ~11% kleiner schild en de muts in een hoek die het ronde minimapknopje wegsnijdt. Nu het
  GEWONE logo + een losse muts (Media/Winter/hat_64.tga, op kleur uitgeknipt uit kluis kerstlogo_vol_1024, scratch
  hat_cut.py) schuin over de rand: minimapknop (LibDBIcon GetMinimapButton, ook als die na de login komt), Midnight-titel,
  QuickBar-MH-knop (nieuw: ns.WinterHatOnButton). logo_hat_128/256.tga weggehaald (Rob via Sparring, letterlijk
  *"ja op jouw advies"*; ze staan nog in de git-geschiedenis en in de ComfyUI-kluis).
- 🔧 Kerstthema RONDE 3 (Rob via Sparring: *"ik vind de muts mooi maar staat net te ver af, verder hoort de hulst in de
  schermen, toch ? en de wat is nieuw heeft niets"*). (1) Muts aan LibDBIcon's button.icon (17-18 px midden in de 31 px
  knop, GEMETEN in Libs/LibDBIcon-1.0.lua r.608-614) i.p.v. de knophoek. (2) Hulst in ELK MH-venster: DialogPopup.lua
  AttachScaling (de deur van alle benoemde MH-vensters) roept ns.WinterDecorate; kleine vensters (<260x160) en het
  nieuwjaarsklokje niet. Hoeken 84 px, 30 px buiten de rand; deco op het frame-level van het venster zelf, dus knoppen
  (ook de X) en kaarten liggen erboven. (3) Lint → effen lijn 2 px (goud/koper), Sparrings advies (Rob reageerde niet
  apart: terugdraaien als hij het niet wil). ribbon_*.tga zijn nu ongebruikt (laten staan: weghalen = Robs ja).
  (4) Changelog 5.21.1 + CHANGELOG_5211_1/_2 (Engels). /mh xmas telt vensters (drawn / too small / closed / off).
  Test nep-klok 20/20 OK. `/reload` genoeg. Versie nog 5.21.0 in de toc; geen tag.
- ✅ RELEASE 5.21.1 KLAARGEZET (Rob via Sparring 20-12, letterlijk *"Nee, is goed zo. Doe maar een go."* na ronde 3 in
  Forever): toc's 5.21.1, Changelog 5.21.1 (CHANGELOG_5211_1/_2), RELEASE_NOTES = docs/CURSEFORGE_5.21.1.md (cmp gelijk),
  CHANGELOG.md, SITE_SEIN, gather-seed 158 plekken op 9 kaarten. Notes eerst naar Sparring ter nalezing; tag v5.21.1 pas
  na Sparrings seintje. Midnight-kant van ronde 3 heeft Rob NIET gezien (alleen Forever).
- ✅ TAG v5.21.1 op 4733211 (Sparring: notes nagelezen, "TAG"; grond Robs go hierboven). Release-actie run 50610508373
  groen, GitHub-release met beide zips (GEMETEN). ✅ STAAT OP CURSEFORGE (CF-API ~10:28 UTC: beide zips, GEMETEN);
  SITE_SEIN bijgewerkt, Sparring seint de site-chat.
- ✅ GEBOUWD: Boss guide v2 deel b/c) rol-tips, PROEF Scarlet Monastery. Ronde A tips-xhigh
  (docs/forever/ROLTIPS_SM_A_2026-12-20.md: 30 tips, 27 met 2+ bronnen) + controleronde B mh-research
  (ROLTIPS_SM_B_2026-12-20.md: 16 BEVESTIGD, 9 ZWAKKER, 1 FOUT Fairbanks-schild = DispelType None, 4 ONZEKER; 29/29
  spell-ids GEMETEN in Forever DB2 71542). In de data alleen B's "safe" lijst (25 regels), als roles = { tank/dps/healer
  = { key, spell-id of {npc=}, … } } in ForeverDungeonGuideData.lua; namen komen uit de client (C_Spell.GetSpellName,
  boss names), dus geen spellnaam-meting per taal nodig. Rol: groepsrol, anders ns.ForeverIsTank / IsForeverHealerBand
  (ns.ForeverGuideMyRole). Labels = client-globals TANK/HEALER/DAMAGER. Blokken rolemine (jouw rol, goud streepje),
  rolemore (klikbaar, f.rolesOpen), roleother. FDG_ROLE_OTHERS + FDG_SM_*_RT/RD/RH: enUS + nlNL door mij; de/fr/es/pt/ru
  (+esMX) door mh-writer. Weggelaten (B): Herod Enrage-%, Divine Shield-duur, Deep Sleep breekt op schade?, Doan
  Polymorph onderbreekbaar?. Test: guide_test.lua (Whitemane-kaart, klik op andere rollen) OK.
- ✅ GEBOUWD: Boss guide v2 deel a) (Rob via Sparring: *"en de boss window volg ik je advies"*). ForeverDungeonGuide.lua:
  blokken dragen nu `part` (wing) en `owner` (baas); Fill maakt een tabrij (S.Button) per wing tussen kop en kaart (kaart
  schuift 28 px omlaag), toont alleen de actieve wing (blokken zonder wing op elke tab), laat wing-koppen weg, en
  klapt kaartjes: open = target/zoekhit (boss of item), anders de eerste baas van de tab; klik op de naamrij (nu een
  Button met highlight) wisselt, die keuze wint (f.openSet, per sessie). Nieuwe target in een andere wing zet de tab één
  keer om (f.autoTabKey). Kaartachtergrond per baas (vlak + goud streepje). Portret in het kaartje NIET: Forever DB2
  Creature heeft 190 rijen zonder deze bazen (GEMETEN, geen display-id) en een PlayerModel in een ScrollFrame knipt niet
  af (AFGELEID); muis-over-3D blijft. Test (scratch guide_test.lua): 28 pagina's + vensters 0 fouten; SM tabs/kaartjes/
  klik gecontroleerd. b/c) rol-tips: tips-xhigh ronde A voor SM loopt (→ docs/forever/ROLTIPS_SM_A_2026-12-20.md),
  daarna controleronde B, dan pas tekst + rol uit talenten.
- ✅ GEBOUWD: schakelaar "Damage numbers over enemies" (Rob via Sparring: *"kunnen we dat als een knop in de settings
  zetten"*). CameraZoom.lua: ns.IsDamageNumbersOn / ns.SetDamageNumbers over 5 floatingCombatText…_v2-CVars; alleen
  namen die de client kent (C_CVar.GetCVarInfo), de stand = CombatDamage_v2 live gelezen, in gevecht wachten op
  PLAYER_REGEN_ENABLED. Settings (Midnight, Toggle zonder rec = niet in "Recommended") + Quiet helpers (Forever, +
  zoekwoorden). `/mh camera` toont nu ook elke naam met zijn waarde of "unknown". SET_DMGNUM_TITLE/_DESC in 8 talen
  (door ons). Test (scratch fct_test.lua, client die één naam niet kent) 10/10 OK. Welke namen Forever kent: NIET
  gemeten, `/mh camera` laat het zien. Daarna klus 2: Boss guide v2.
- ✅ Kerstthema GEZIEN (Rob via Sparring): Forever ronde 3 *"Nee, is goed zo."*, Midnight *"midnight had ik bekeken en
  daar stond de hulst ook goed"*. TESTLIJST "20 dec (kerst: …)": muts, hulst, effen lijn, sneeuw (Forever) afgevinkt;
  de rest open (What's new, kleine vensters, QuickBar, Midnight-tab-sneeuw, klokje, schakelaars, 31 dec, 2 jan).
- ✅ GEBOUWD (na 5.21.1, voor de volgende versie): "slaapzak klaar"-regel in Forever Do this now (Rob via Sparring:
  *"… dat onze rested XP is expired en dat we eventueel onze sleeping bag … kunnen gebruiken als opmerking?"*).
  ForeverCamp.lua BagReadyLine + ns.ForeverCampFireLine (de oude kampvuurregels, ongewijzigd). Volgorde: bij een slaapzak
  ("lie down") > bij een kampvuur > deze herinnering. GEMETEN Forever DB2 71542: 211527 is GEEN toy (Toy 22 rijen),
  Unroll Bag 429961 cooldown 1 uur (ItemEffect CategoryCoolDownMSec 3600000; controle 8690), slaapzak ligt 20 min,
  Well-Rested 429959 duurt 2 uur. De cooldown leest MH uit de client (C_Container.GetItemCooldown), niet uit een getal.
  Nieuw FCAMP_BAG_READY_FMT in enUS/nlNL/de/fr/es/pt/ru + esMX (door ons; "Erholt/Reposé/Descansado/Бодрость" zoals
  FREST_WIN_TITLE). /mh camp: regel "sleeping bag reminder: … — reden". Test (scratch bag_test.lua) 10/10 OK; check_drift 0.
- Controles site-chat (20 dec): (1) deDE Blackrock Depths = "Blackrocktiefen" GEMETEN (gamedata Map 230, Forever
  1.60.1.71542 deDE; positieve controle Map 189 = "Scharlachrotes Kloster"): onze tekst klopt, niets veranderd.
  (2) "Home page" in de 5.21.0-notes: GEMETEN (WindowStack.lua r.26/56) gaat de HOME-knop in Forever naar het
  overzicht (Now). De klikbare Winter Veil-regels staan in HomeDashboard.lua onder "This week in Forever" (venster
  "Midnight Helper Forever"); de knop FWV_OPEN_BTN staat op de "This week"-kaart van Now. In de 5.21.1-notes dus niet
  "Home page" maar die namen. De 5.21.0-tekst op CurseForge blijft staan. De
  addonlijst (## IconTexture in de toc) kan niet per datum wisselen: daar geen muts. Sneeuw: 4 px óp de bovenrand (3 px
  erboven, 1 px erin). /mh xmas meet nu wat GETEKEND wordt (IsVisible). Test nep-klok 19/19 OK. Weer HERSTART (nieuw plaatje).

## ✔️ (gedaan 20 dec) zo 20 dec — eerst dit (Sparring 19-12, slot Bouwchat 19-12)
Rob over de release, 19 dec: *"Dat wordt idd morgen."* Dat is GEEN go voor een tag: de tag komt pas na zijn testronde,
met zijn letterlijke zin.
1. **Robs korte testronde** (TESTLIJST "19 dec …"): Codex-kaart Winter Veil (Midnight), zoeken op `winterveil` (Forever +
   Midnight), `/mh play` kampbuff (Camping "Clashes") + gratis riding (paladin/warlock), één dungeontip (bv. Whitemane),
   Riptide of Power Infusion.
2. Daarna **release 5.21.0 voorbereiden**: versie in de toc, Changelog (CHANGELOG_5210_*, Engels), RELEASE_NOTES =
   alleen spelersdingen (geen /mh selftest e.d.), docs/CURSEFORGE_5.21.0.md byte-gelijk, SITE_SEIN bijwerken.
   Class-teksten (Riptide/Power Infusion/Soul Warding): class_check + controleronde zijn 19 dec gedaan (schoon).
3. **Wachten op Robs letterlijke go** via Sparring. Geen tag zonder.
Stand 19 dec avond: alles gepusht, laatste commit zie `git log -1`. addon_watch (Tools, buiten de repo) maakt morgen om
07:15 zijn eerste kopie (52 MB); diffs pas vanaf de volgende nieuwe versie van een addon.

## ▶▶▶ 19 dec (Bouwchat 19-12) — de stand
Rob reist terug uit Londen; vragen via Sparring 19-12. Ochtend: pull 6336d89 → 150413f (19 commits, cloud-chat 18 dec + wachters).
- ✅ Stap 1 (Sparring 19-12): check_drift = 0 drift in alle talen (GEMETEN), niets te repareren.
- ✅ Stap 2: de 26 FWV_-teksten (Forever Winter Veil) vertaald in deDE/frFR/esES/ptBR (`Translations2026.lua`), ruRU
  (`ruRU.lua`) en 3 esMX-regels (`esMX.lua`). Geen itIT (Forever heeft geen Italiaanse client). Alle spelnamen GEMETEN
  19 dec (wago Forever 1.60.1.71542 + Wowhead Forever-tooltips per taal): tabel in `docs/forever/WINTERVEIL_NAMEN_METEN.md`.
  locale_probe: alle 5 talen OK; check_drift 0; Lua OK. Wacht op Robs test (TESTLIJST "18 dec (Winter Veil-gids)", laatste punt).
- ✅ Metzen: twee plekken, Searing Gorge én Tanaris (mh-research-a 19 dec: Wowhead Forever npc-pagina "Searing Gorge (4)
  and Tanaris", Wowhead Forever-gids 13 dec, warcrafttavern, bytetavern + 5 databases). De tekst klopt, blijft staan.
  (Mijn eerdere "alleen SG" kwam uit de tooltip, en die toont maar één zone.) OPEN: of beide tegelijk actief zijn.
- ✅ Stap 3 uitgezocht, NIET gebouwd: de machine is de PX-238 Winter Wondervolt, "just outside Powderfuse Port",
  Riverglades 77.8,56.2 (alleen warcrafttavern + 1 spelerreactie; geen 2e bron met coördinaten). Geen object- of npc-id
  gevonden. Horde mag hem waarschijnlijk gebruiken (AFGELEID: neutrale haven). Is NIET quest 8827 (die geeft de
  Operator in de steden).
- ✅ Stap 4 GEBOUWD (Sparring 19-12: Robs vaste ja voor bevestigde fouten met advies, 30 nov). Bron: Blizzard
  Forever-hotfixes 17 + 18 dec, zelf gelezen. (1) Camping: regel "Clashes" = de kampbuff geeft 0, blijft staan en werkt
  weer; Camp Chair + Leader of the Pack (SpellName 17007/24932 per taal GEMETEN). ForeverHowToPlay.lua + 7
  `ForeverHowToPlay_*.lua`. ForeverCamp.lua zelf nagelezen: kijkt alleen óf een aura er is, geen "botst"-tekst: blijft.
  (2) Apprentice Riding gratis: FDONOW_RIDE_PALADIN_FMT / _SAVE_PALADIN_FMT / _FELSTEED_FMT in enUS, nlNL en
  `ForeverClassQuests_{de,fr,es,esMX,pt,ru}.lua`, plus de warlock-regel op 40 in ForeverHowToPlay (8 talen). NPC-namen
  per taal GEMETEN (Wowhead Forever 928/246378/5495/3326); plaatsnamen uit de bestaande Charger-regel. Niet gezegd HOE
  (gesprek of quest: niet gemeten). Pijl naar die NPC's: later. ⚠️ locale_probe ziet `ForeverClassQuests_*` niet (leest
  alleen de retail-toc; die bestanden draaien alleen in Forever): dat was al zo. TESTLIJST "19 dec (Camping en gratis
  Apprentice Riding …)".
- ✅ Wachtlijst NIEUWE SPELERTEKSTEN (Rob via Sparring 19-12: *"Ja op advies"*): 9, 12, 13, 14, 15 GEBOUWD in enUS, nlNL,
  `ForeverClassQuests_{de,fr,es,pt,ru}.lua` + esMX (2 regels) en `ForeverDungeonGuideData.lua` (does-lijsten, buit-rij
  17719). 12 zegt eerlijk dat gidsen het oneens zijn waar het boek ligt. Questnaam 96800 per taal GEMETEN. 10 + 11 NEE,
  20 + 21 LATER. IDEEEN + TESTLIJST "19 dec (dungeongids: wachtlijst 9 en 12-15)".
- ✅ Klus A (Sparring 19-12): 4 achterlopende regels rechtgezet (aeed71e) + speltips 6-12 op GEBOUWD (100b11b).
  Open met Robs ja, niet bouwbaar: aftelcijfer geel/rood wacht op Robs `/mh partytargets colorprobe`.
- ✅ Klus B, disenchant-drempel: A (Sonnet) en B (Opus) eens: Forever heeft GEEN skill-drempel (DB2 71542 0 op alle 54
  rijen, maar ook Classic Era heeft 0 mét drempel, dus het bewijs zijn de tests van Kaychak 1 nov en We Ding Again 8 nov).
  MH klopte; alleen de onderbouwing in ForeverDisenchant.lua r.11-17 verbeterd, spelertekst ongewijzigd. What to
  Disenchant toont volgens zijn CurseForge-pagina ook geen drempel. Robs test (zou het beslissen): alt met Enchanting 1,
  groen/blauw item level 50+, Disenchant.
- ✅ Grote klus "alle classes kloppend maken" (Sparring 19-12): Priest-releasepoort was al AF (ebf1c28, 13 dec). Open
  was de class-tuning van 15 dec (Kaivax forum 2447984 + hotfixpagina 15 dec). GEMETEN (wago 71427 → 71542, zelf + ronde A):
  Riptide cd 12 → 8 s en Chain Heal-bonus 25 → 50%, Soul Warding −15 → −60%, Power Infusion 2 nieuwe effecten op de caster.
  GEBOUWD in 8 talen (ForeverHowToPlay + FHOWTO_EARLY_PINF_FMT): Riptide-regel (was onwaar), Power Infusion "on a caster:
  you always get it too", Soul Warding "60% less mana". class_check 0 FOUT; controleronde (mh-research-a) alle 8 talen OK.
  Niet veranderd (MH zegt niets onwaars, alleen onvolledig): Paladin (Holy Shock, Oath of Light, Illumination, Light's
  Vigil), Warrior (Spearing Strike geeft nu Rage, Mortal Strike 150%, Enrage, Iron Will), Shaman Purification/Tidal
  Focus/Mana Tide, Penance. TESTLIJST "19 dec (class-tuning 15 dec …)".
- ✅ Gat in 4c55dca (site-chat vond het, via Sparring): FWIW_RIDING_B en NEWC_FIVE_5_PALADIN gaven nog "100 gold / niet
  zeker" voor paladins. Systematische grep (enUS, Modules/Forever*, alle Locales; positieve controle: 60 treffers op
  Grayson/Zevrost in 18 bestanden): 2 sleutels × 8 talen aangepast. Rest gelezen en goed: generieke riding-regels (andere
  classes betalen nog), warlock-regels (al gratis), Camping-teksten (al in 4c55dca). SITE_SEIN bijgewerkt.
- ✅ Rob test Winter Veil (Horde): venster + pijl werken (stap 2 → Kaymard via de flight master in The Barrens).
  FWV_METZEN in 7 talen: "He is listed in Searing Gorge and in Tanaris: go to the nearest one first." (OPEN: beide
  tegelijk actief?). NIET gedaan, gemeld aan Sparring: alle FTRAVEL_*-labels beginnen bewust met een kleine letter
  (ze staan ook midden in zinnen: FTRAVEL_CHAT_FIRST_FMT, FTRAVEL_THEN), dus "the flight master: …" bovenaan de pijl
  en "1. the flight master in …" in het routevenster. Een hoofdletter raakt alle routes en alle talen.
- ✅ Hoofdletter GEBOUWD (Rob via Sparring 19-12, letterlijk *"Allebei, ja."*): `ns.CapFirst` in Core.lua (eerste letter,
  ASCII + tabel Latin-1 à-þ/œ + Cyrillisch а-я/ё; een |c-kleurcode vooraan blijft staan; secret/niet-string = ongewijzigd).
  Gebruikt in NativeArrow.lua (t.name vooraan de pijlregel) en ForeverTravel.lua r.1917 (routevenster). Teksten zelf
  ongewijzigd: in zinnen (FTRAVEL_CHAT_FIRST_FMT, FTRAVEL_THEN, ForeverTravelSentence) blijft het klein. Test
  (scratch capfirst_test.lua, leest Core.lua zelf): 13/13 OK. Wacht op Robs test.
- ✅ Zoekbalk, hele soort (Sparring 19-12, onder Robs "we moeten het kunnen vinden …"): GEMETEN dat de Forever-zoekbalk
  NavSearch's CMD_KEYWORDS nooit zag (Forever gebruikt alleen ForeverSearchIndex). Nu een veld `words` per commando in
  CommandList.lua; ForeverOverview SearchRows en NavSearch lezen het allebei. Test (scratch search_words_test.lua, leest de
  echte CommandList.lua): 47/47 in Forever zichtbare commando's vindbaar met een spelerswoord buiten de commandonaam. De 7
  "onbekende" openers (travel, ghost, mail, wear, zonetip, questiedb, charkey) zijn GEMETEN diagnose-/schakelcommando's,
  geen eigen vensters; ghost-venster en mail-envelop gaan vanzelf open, hun schakelaar staat in Quiet helpers (zoekbaar).
  Woorden alleen Engels: het label is de vertaalde beschrijving, dus de eigen taal zoekt via het label.
- ✅ Winter Veil vindbaar (Rob via Sparring 19-12, letterlijk *"Ja, en we moeten het kunnen vinden, natuurlijk, als ik
  het in de zoekbalk zet en zoek op winter veil"*): ForeverWinterVeilRows geeft onClick (ns.ForeverWinterVeilOpen, nieuw,
  opent ook buiten het feest; het venster zegt dan "not on"). HomeDashboard tekent zo'n regel als link; ForeverOverview
  "This week"-kaarten (Now + week-pagina) krijgen een knop FWV_OPEN_BTN onder de tekst. Forever-zoekbalk: eigen rij
  (Engelse woorden + FWV_WIN_TITLE/INTRO/GREENCH = clientnamen per taal); context FWV_OPEN_BTN of FWV_SEARCH_OFF.
  Midnight Codex searchKeys + "winterveil" + Greatfather per taal. Rob: rare-knop gaf geen fout meer ("ik kreeg dit keer
  geen foutmelding"); of hij ook target, vraagt Sparring na.
- ✅ GETEST 19 dec (Rob via Sparring: geen fout + op "werd hij echt je target?" letterlijk *"ja"*) — Rare-venster Target-knop (Rob 19 dec ~19:12, BugGrabber Forever: ADDON_ACTION_FORBIDDEN TargetUnit, self =
  MidnightHelperForeverRareTarget, unit nameplate7, geen MH-regel in de stack). GEMETEN: de enige MH-secure-knop met een
  tweede template (UIPanelButtonTemplate); ForeverPartyPanel targett met een kale SecureActionButtonTemplate en werkt.
  AFGELEID: de scripts van UIPanelButtonTemplate besmetten de klik (ook waarom de macrotext van 5 dec faalde). GEBOUWD:
  kale secure knop, look met textures + fontstring, geen scripts; `/mh rares why` toont wat de knop vasthoudt.
  NIET bewezen tot Rob klikt (TESTLIJST "19 dec (rare-venster …)"). Bijvangst ForeverPartyPanel "secret boolean"
  (15 dec): al gerepareerd, r.724 `issecretvalue(s)` vóór de vergelijking (GEMETEN).
- ✅ Winter Veil-uitleg GEBOUWD (Rob *"Allebei, ja."*): ronde A (Sonnet) + B (Opus) los, alleen wat B BEVESTIGDE.
  Nieuw FWV_WIN_INTRO (periode 15 dec - 2 jan: DB2 Holidays 141 + Blizzard News 15 dec; Greatfather Winter in IF/Org;
  cadeaus 25 dec), als eerste blok in het scrollgebied (ForeverWinterVeil.lua Fill). Beloningen in de staptekst: Treats
  → Gift Pack 17727; Greench-reeks → laatste quest Special Gift 17726; Metzen → 5 Preserved Holly 21213; gifts + "A Winter
  Veil Gift" 286210 (inhoud onbekend). WEG omdat B ze niet in Forever kon bevestigen: "one of six holiday recipes"
  (FWV_GREENCH) en "Cooking 300" (FWV_HERO → "for a master cook", de questtekst). Itemnamen per taal GEMETEN (ItemSparse
  71542). 7 talen + esMX-regel. Midnight Codex: "What is it."-alinea in enUS + nlNL.
- ✅ Codex Winter Veil-kaart VERTAALD (Sparring 19-12; Robs "Ja en bouw maar vast iets" + "Allebei, ja."): mh-writer,
  de/fr/es/pt/it in Translations2026, ruRU, esMX (BODY; Founder's Point en meer woorden anders). Namen GEMETEN retail DB2
  12.1.7.71586 + Wowhead-tooltips (lijst in het commentaar boven de blokken). Engels gebleven (niet gemeten): Holly
  Twinklebright, Jolli Maxiboom, Hobbs Copperpinch, Guardian of the Tree, Tree-fense. locale_probe: alle 7 OK (zelf).
  Let op: Stolen Present/Gently Shaken Gift hebben meerdere items met dezelfde Engelse naam (gekozen 116762/286667).

## 🎄 18 dec (cloud-chat, Rob uit Londen): Winter Veil-gids GEBOUWD, wacht op Robs test
Rob rechtstreeks, 18-12: *"Begin maar met maken zover je kan"*. NIEUW: `Modules/ForeverWinterVeil.lua` (alleen Camelot-toc), `/mh winterveil` (VENSTER, Forever-stijl; `why` = diagnose, `go <n>` = pijl), rijen op de startpagina via `ForeverWeek.lua` (`ns.ForeverTodayEvents`, `ns.ForeverWinterVeilRows`), 18 FWV_-teksten in enUS + nlNL. De andere 5 talen vallen terug op Engels (clientnamen niet gemeten). GEMETEN: lint 0 HARD, Lua 5.1-syntax OK op 5 bestanden; Proefrun met nagebootste spel-API: `why`, venster, `go`, rijen draaien zonder fout (echte opmaak ongetest). NIET gedaan: `check_drift` (geen `lua`), in-game test, release/tag, namen per taal meten (wago/wowhead geblokkeerd in de cloud: zie `docs/forever/WINTERVEIL_NAMEN_METEN.md`). MIDNIGHT (retail), 18-12 *"Ja en bouw maar vast iets"*: Codex-kaart `winter_veil_2026` (categorie weekly, alleen 1 dec - 9 jan via nieuw `showWindow`-veld in `MidnightCodexData.lua`), `/mh winterveil` opent op retail het Codex; alleen tekst, GEEN pijl/coördinaten (bronnen spreken elkaar tegen; weggelaten: namen Snowflake-verkopers, level Greench, uur cadeaus). Bronnen: Wowhead-gids (17-12), MMO-Champion, wow.gg, ExpCarry; niets in de client gemeten. GameNews NIET aangepast: `ev_winterveil_26` is een Retail-regel met Retail-tijd en hoort niet in Forever. OPEN voor Rob: uur cadeaus 25-12, quest 99145, Metzen-plek, Khole-cluster, Horde-Operator, titel/eventID van Winter Veil in `/mh week`. Pins met `cand`/`approx` zijn kandidaten of midden van een stuk.

## ☁️ Voor een cloud-chat tijdens Londen (17-19 dec)
Rob, via Sparring 17-12: *"alles staat dan in de github ?? zodat ik als ik de kriebels onderweg krijg we iets kunnen
doen ??"* De pc staat uit. Een cloud-chat (claude.ai/code, env "Midnight Helper") heeft GEEN geheugen en GEEN helpers.
- Lees eerst `CLAUDE.md`, dit blok en "🛑 STAND BIJ HET AFSLUITEN, 17 dec" hieronder.
- Praat Nederlands met Rob, korte simpele zinnen. Zeg per bewering GEMETEN of AFGELEID.
- Geen release of tag zonder Robs letterlijke zin. Geen class-teksten naar spelers zonder schone class_check + controleronde.
- Clientnaam-regel: in de/fr/es/pt/it/ru de naam die DIE client toont; enUS en nlNL Engels. nl altijd "spells", nooit "spreuken".
- Nieuwe spelertekst: feiten in 2 onafhankelijke rondes (zonder helpers: zelf 2 bronnen), 7 talen, `check_drift`,
  lint (`tools/lint_addon.py`) als laatste vóór de commit, TESTLIJST + deze handoff in dezelfde commit.
- In-game testen kan niet: alles is "wacht op Robs test".
- De shell-hook (bash_guard) en de Windows-paden gelden niet in de cloud. Push met `git push -u origin <branch>`, nooit force.
- Kleine klusjes die wél kunnen: wachtlijst-punten met Robs ja (lijst "NIEUWE SPELERTEKSTEN" hieronder), de Winter
  Veil-gids bouwen als Rob dat zegt (voorstel: `docs/forever/WINTERVEIL_B_2026-12-17.md`).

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

## ▶▶▶ 17 dec (Bouwchat 17-12) — de stand

Rob is 17-19 dec in Londen; push na elke ronde. Sparring 17-12 = session_01AezjgjHxoeqjZ1fdFV8Fdg.
- Ochtendronde: werkmap schoon, pull 48d769f → 6adf859 (API-wachter 0 MOET GEFIKST; nachtcontrole: snapshot achter).
  `run event_snapshot --write` gedaan (live 71423, ptr 71238, forever 71427; GEMETEN).
- ✅ R9 (ST, BRD) A+B KLAAR + GEBOUWD: alleen FDG_BRD_16_D2 (Plugger: zakkenrollen of stelen van zijn tafel, niet "too
  many mugs"; WFDB 12 dec + Icy Veins 7 dec). B wees de 4 ONZEKER van A af (ST_1 stun GEMETEN WFDB, BRD_15 quest bestaat,
  BRD_18 timer: 4 bronnen).
- ✅ R10 (DIRE) A+B KLAAR + GEBOUWD: FDG_DIRE_12_D3 tribute-kist (elke reset kost een Rare-item, Kromcrush op zijn post
  ook; Wowhead Forever-tests 28 nov, timesaver 16 dec; NIET door Blizzard bevestigd). ⚠️ Op 29 nov koos Sparring nog
  "DIRE_12_D3 ongewijzigd, tribute zonder kistgetallen" (archief r.4543); de nieuwe tekst noemt ook geen getallen en
  die tests kwamen pas daarna. 3 nieuwe spelerteksten → wachtlijst punt 16-18.
- Beide: 7 talen zelf (Kromcrush-namen uit de `names`-tabel van de datafile), check_drift 0, lint 0 HARD, Lua OK
  (GEMETEN). TESTLIJST "17 dec (dungeongids: controleronde Blackrock Depths + Dire Maul)".
- ✅ Disenchant-klus (Sparring 17-12, Rob letterlijk: *"ja doe maar, testen hieran wordt pas later :)"*): 1) GEBOUWD,
  `ForeverDisenchant.lua` deel 1b: "Disenchant next" + Ctrl+Shift-klik slaan items in een equipment set en met een niet
  verzamelde look over; reden in de itemtooltip (client-woorden) en `/mh disenchant` (+ `keep on|off`). API's GEMETEN in
  Forevers API-documentatie (wow-ui-source forever 71427), GlobalStrings GEMETEN (DB2 71427). NIET gemeten: of Forevers
  wardrobe gear een look geeft (zie de "no look data"-teller). IDEEEN + TESTLIJST "17 dec (disenchant: set-items en
  looks bewaren)". 2) tekstvoorstel = wachtlijst punt 19. 3) geparkeerd (Sparring, Notion).
- ✅ R11 (BRS) A+B KLAAR + GEBOUWD: BRS_1_D3/3_D2/10_D3 "Can drop" (de gems zijn een kans), BRS_5_D2 Mother's Milk
  zet vast i.p.v. stun (DB2 16468). 7 talen + esMX zelf. Valthalak = wachtlijst punt 20.
- ✅ R12 (SCHOLO, STRAT) A+B KLAAR: 0 correcties (B wees A's twijfels af: "Powerful Seaforium" GEMETEN Blasting 300,
  Encasing Webs root GEMETEN, 45 min blijft). 2 nieuwe spelerteksten = wachtlijst 21-22.
- 🏁 DUNGEON-CONTROLERONDE ROND (R1-R12, alle 35 dungeons). Wacht op Rob: wachtlijst NIEUWE SPELERTEKSTEN punt 9-22
  (punt 5-8 al gebouwd) + TESTLIJST 16 en 17 dec.
- ✅ Robs antwoord op de wachtlijst (via Sparring 17-12, letterlijk *"1 en 2 ja"*): 16 + 22 GEBOUWD (Dire Maul
  FDG_DIRE_12_D4 BoP-loot alleen voor aanwezigen, "Binds when picked up" per taal = GlobalString ITEM_BIND_ON_PICKUP,
  GEMETEN DB2 71427; Stratholme STRAT_11_D1 "at 40% health"). 17 + 18 NEE. 20 + 21 LATER (na Londen). 19 pas na 3-5
  metingen van Rob. 9-15 nog NIET beantwoord.
- ✅ Winter Veil-gids ronde B KLAAR (Rob via Sparring: *"1 en 2 ja"*, alleen onderzoek, NIET gebouwd): zie hieronder.

🛑 **STAND BIJ HET AFSLUITEN, 17 dec (Bouwchat 17-12)** — Rob is tot en met 19 dec in Londen; pc uit (Rob via Sparring:
   *"waneer jullie klaar zijn mag de pc uit"*). Werkmap schoon, alles gepusht (zie `git log -1`). Geen release.
   **Gebouwd vandaag (alles wacht op Robs test, TESTLIJST "17 dec …"):** dungeon-controleronde R9-R12 (BRD Plugger, DIRE
   tribute-kist + BoP-regel, BRS gems "Can drop" + Mother's Milk, STRAT Dathrohan 40%); disenchant bewaart set-items en
   niet verzamelde looks (`/mh disenchant keep on|off`); event-snapshot bijgewerkt.
   **Wachtlijst NIEUWE SPELERTEKSTEN (hieronder, punt 9-22), Robs antwoorden 17 dec:** 16 + 22 gebouwd; 17 + 18 NEE;
   20 + 21 LATER (na Londen); 19 pas na 3-5 metingen; **9-15 nog niet beantwoord**.
   **Winter Veil-gids, ronde B** (`docs/forever/WINTERVEIL_B_2026-12-17.md`, mh-research; liep tegen de beurtengrens,
   verslag daarna afgemaakt):
   - A klopt grotendeels (Holidays 141: 15 dec 06:00 – 2 jan 06:00 realmtijd, GEMETEN DB2 71427). Fouten in A: Metzen
     staat in Searing Gorge 68.8,34.2 óf Tanaris 73.4,48.1; Horde-keten lvl 10 = Furmund → Sagorne Creststrider 13417
     (Orgrimmar 38.6,36.2, niet TB) → 7061 → Cairne; er zijn 10 Smokywood-verkopers in 5 steden (IF, SW, Org, TB, UC) +
     startquests 7023 SW, 7021 TB, 7024 UC (verkopers GEMETEN, quests AFGELEID).
   - OPEN: het uur van de cadeaus op 25 dec (niet in de client; 25 dec 2026 om 21:29 lagen ze er, verder pas in 2027); wie quest 99145 geeft en wat in item 286210 zit;
     id van Carefully Wrapped Present.
   - MH nu (GEMETEN): de GameNews-regel `ev_winterveil_26` staat alleen in de retail-toc, niet in
     `MidnightHelper_Camelot.toc` (zelf nagemeten 17 dec: ForeverWeek r.99 en ForeverVendorSpots r.105 wel, GameNews
     niet); Forever toont Winter Veil alleen via de feestdagregel in `ForeverWeek.lua`.
   - **Bouwvoorstel (middel):** nieuwe `Modules/ForeverWinterVeil.lua`, alleen in de Camelot-toc na ForeverVendorSpots;
     aan/uit via de feestdag uit C_Calendar (reserve: venster Holidays 141); pijl `ns._mhRouteOwner = "winterveil"`;
     pins zoals ForeverVendorSpots. ~10 kaarten (banner, lvl 1 Winter's Presents, lvl 10 Greatfather + Treats + Reason
     for the Season per kant, lvl 30 Greench, lvl 40 Metzen, Cooking 300 Hero of the Day, 25 dec cadeaus + 99145,
     verkoper-pins). ~16-20 enUS-teksten + 6 talen, ~30 coördinaten, spelnamen per taal nog meten. Engelse
     conceptteksten in het verslag.
   - **Rob meet in het spel:** uur van de cadeaus op 25 dec (EU, kijk rond 00:00 en 06:00); Stormwind-plek Khole/Guchie (27 dec: beantwoord uit DB2, 62.2,70.4);
     waar Metzen staat; wie 99145 geeft + inhoud 286210; level op 7043/6983; titel/eventID in de ForeverWeek-debug.
   - Bouwen pas op Robs ja (via Sparring). Krap voor 25 dec: kan in een cloud-chat (zie ☁️-blok bovenaan).
- Ideeën zonder vraag (This week-datum, slaapzak andere characters) pas na Londen met Rob.
- 📨 Sparring 17-12 alleen via de LOKALE SendMessage (to: "Sparring 17-12"); de remote send_message geeft Rob een
  "Allow once"-vraag.


## 📌 Ouder, maar nog niet af — staat in `docs/NEXT_SESSION_ARCHIVE.md`

De historie is afgesplitst (2 sep en 6 nov). Deze secties lezen daar nog als OPEN, dus ze
staan hier bij naam — een openstaand punt mag niet verdwijnen door oud te zijn.

⚠️ Bewust te ruim: de lijst kijkt alleen naar de kop. Is een punt af, zet een stukje van de
kop met de reden in `KNOWN_DONE` in `tools/split_handoff.py` en draai
`python "<repo>/tools/_probe.py" run split_handoff --reindex --write`. Niet met de hand
bewerken: dan loopt de lijst binnen een week uit de pas met het archief.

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
