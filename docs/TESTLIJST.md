# Testlijst — wat wacht er op Rob

📱 **Deze lijst staat ook als afvinkpagina op Robs telefoon:**
<https://claude.ai/artifact/2SbQS4EfWH1BCxDuHut2C4> (21 sep 2026, 20 open punten na de tweede verhuizing).
Bouwen/bijwerken: `python tools/_probe.py run testlist_page`, daarna de Artifact-tool met die URL
(`capabilities {db:{}}`). Robs vinkjes en notities staan in de db van die pagina, in `state/checks`;
deze markdown blijft de bron — de pagina wordt eruit gegenereerd, nooit andersom.
**Vinkjes terugzetten** (16 sep, Rob: *"zijn er wel heel veel"*): lees `state/checks`, zet de id's met
`"s":"ok"` in een bestand, en `python tools/_probe.py run testlist_page apply <bestand> "<wie, datum>"`.
Dat zet ze hier op `[x]` en bouwt de pagina opnieuw; een "niet goed" blijft open. De pagina opent
standaard op *Nieuwste* (de twee jongste datums in de koppen).

**Lopende lijst.** Rob, 27 aug 2026: *"we gaan later alles proberen, onthoud dit en dan maken
we straks een lijstje wat ik in een keer kan testen"*. Alles wat gebouwd maar niet in het spel
gezien is, komt hier te staan tot hij het afvinkt.

⚠️ **Bouwen is niet testen.** Een module die laadt zonder foutmelding heeft alleen bewezen dat
hij laadt. Zet niets hieronder op ✅ omdat het "zou moeten werken".

📦 **Oudere rondes staan in [`TESTLIJST_ARCHIEF.md`](TESTLIJST_ARCHIEF.md)** (afgesplitst 17 sep 2026,
op Robs verzoek; 21 sep volgden de rondes van 16 en 17 sep). Deze lijst houdt de jongste testrondes;
er is niets weggegooid.
⏹️ **20 nov 2026, derde verhuizing** (Rob via sparring: *"Beide ja"*): alle secties met een kopdatum vóór 10 nov staan
nu in het archief, hun open punten als `[vervallen, niet getest]` (1068 punten; NIET getest, NIET goedgekeurd). Hier
bleven 697 open punten. Blijven staan: "9 nov — Deze week in Forever" (noemt ook latere datums) en de kop zonder datum
"EERST, thuis … Beter dan wat je draagt" (19 nov).
⏹️ **5 dec 2026, vijfde verhuizing** (Rob via Sparring 05-12, letterlijk: *"B"*): alle secties van 1 dec en ouder (ook
de twee hierboven) staan nu in het archief, "Vijfde verhuizing": 401 secties, 1577 open punten als `[vervallen, niet
getest (Rob 5 dec: B)]` (NIET getest, NIET goedgekeurd). Hier blijven alleen 2-5 dec (de open punten van 2-3 dec staan
samengevoegd in "Oude tests 2-3 dec"). Mist Rob iets, dan zetten we die sectie terug.

✅ **Afgevinkt op 5 dec** (Rob via Sparring 05-12, letterlijk: *"1 t/m 4 is goed gekeurd"*, en op de vraag of hij alles van
punt 3 testte: *"ja maar weet alleen niet wat je met polestar bedoeld"*). Het gaat om de secties "4 dec (na 5.17.1)", "4 dec (dag)",
"4 dec (nacht)", "4 dec (laat)", "4 dec (avond)", "4 dec (later)" en "Warrior met een shield" uit "4 dec". Bewust open
gelaten: Polestar ronde 2 (Rob weet niet wat het is), het randje "level 36+ met muis-over blijft ?" (Rob is 21) en de
twee controles in "4 dec" (Rogue met een beter wapen, richting + passend wapen): die noemde Sparring niet; navraag loopt.

## 2 jan (knoppen in Do this now) — FOREVER, `/reload` is genoeg
- [ ] Typ `/mh donow short on`. Je ziet de korte stand. Bij elke regel waar MH iets voor je kan doen, staat nu een knop, zoals "Show the way". Past hij niet naast de zin, dan staat hij eronder.
- [ ] Klik op zo'n knop. De pijl of het juiste venster komt. Klik daarna op de zin zelf: dat doet hetzelfde.
- [ ] Een regel waar niets te klikken valt, zoals een talentpunt of een enchant, heeft geen knop. Dat is expres.
- [ ] Valt er tekst over een knop, of steekt iets buiten het venster? Stuur een screenshot.
- [ ] Ga terug naar het volle venster (`/mh donow short off`). Onderaan staan de knoppen zoals je ze kent. Achter sommige regels staat nu een woord tussen haken, bijvoorbeeld bij leren rijden. Klik daarop: het werkt als een knop.
- [ ] Mis je ergens een knop? Typ `/mh donow check` en stuur een screenshot. Daar staat per regel welke knop erbij hoort.

## 2 jan (Travel Form en Dire Bear Form bij de class quests) — FOREVER, `/reload` is genoeg
Deze twee vormen van de Druid leer je bij je trainer, niet met een quest. Ze staan nu wel in de lijst, zodat je niet denkt dat er iets mist.
- [ ] Neem een **Druid**. Typ `/mh` en klik op het tabblad "Class quests". Tussen Cat Form (20) en Torwa Pathfinder (50) staan nu **Travel Form (30)** en **Dire Bear Form (40)**.
- [ ] Ken je de vorm nog niet? Dan staat er "TRAINER" bij en "Not a quest: you learn it at your trainer". Onder je level staat er ook "from level 30" of "from level 40". Er is geen knop "Show the way".
- [ ] Ken je de vorm al? Dan staat er "DONE", net als bij een quest die af is.
- [ ] De teller bovenaan ("… of … done") telt alleen de echte quests, dus deze twee niet.
- [ ] Zet de schakelaar die alle class quests overslaat even aan. De quests staan op "OFF"; deze twee regels blijven zoals ze waren. Zet hem daarna weer uit.
- [ ] Open How you play (`/mh play`). In het stuk "Your class quests" staan dezelfde twee regels, ook tussen 20 en 50.

## 2 jan (proc-plaatje) — FOREVER, na een HERSTART van het spel (nieuw bestand)
Een proc is een extraatje dat vanzelf aangaat terwijl je vecht, vaak door geluk. Bij de Druid heet hij Clearcasting: je volgende spell of aanval kost dan minder. Het plaatje staat standaard uit.
- [ ] Neem de **Druid (level 34)**. Typ eerst `/mh proctest off`, anders zie je het oude testbalkje er ook bij.
- [ ] Typ `/mh`, klik op het tandwiel, dan Quiet helpers. Kijk in de groep over gevechten, op de kaart "Other", en zet **"Proc icon"** aan. Er mag nu **niets** op je scherm bij komen, ook geen leeg vakje of rand.
- [ ] Klik daar op **"Place the proc icon"**. Je ziet twee voorbeeldplaatjes (Clearcasting en Eclipse) met "12" eronder. Sleep ze waar je wilt. Met Shift en het muiswiel maak je ze groter of kleiner. Klik op "Done": het voorbeeld is weg.
- [ ] Vecht een paar keer. Krijg je Clearcasting, dan komt het plaatje groot in beeld, met aftellende seconden. Is de proc op of gebruikt, dan is het meteen weg, **ook midden in het gevecht**. Een screenshot is fijn.
- [ ] Doe `/reload` en klik weer op "Place the proc icon". Staat het voorbeeld nog op jouw plek, even groot?
- [ ] Typ `/mh proc`. In de chat staat of het aan is en waarom je nu niets ziet.
- [ ] Vind je het mooi en handig? Of te groot, te klein, of op de verkeerde plek? Zeg het; daarna kiezen we of het voor iedereen aan gaat.
- [ ] Kan later, met een andere class: alleen Clearcasting op de Druid is ooit in het spel gezien. Een Warrior vanaf level 20 die Victory Rush leerde, hoort na een kill ook een plaatje te krijgen.

## 2 jan (de naam Midnight Helper Forever) — FOREVER, begin met `/reload`
- [ ] Typ `/mh`. Boven in het grote venster staat "MIDNIGHT HELPER FOREVER". Het regeltje "for WoW Forever" eronder is weg. De zoekbalk begint netjes rechts van de naam en er valt niets over elkaar. Ziet het er niet goed uit? Stuur een screenshot.
- [ ] De minimapknop staat nog op dezelfde plek. Ga er met de muis op staan: bovenaan staat "Midnight Helper Forever".
- [ ] Druk op Escape en kies Options > AddOns. In de lijst staat "Midnight Helper Forever". Klik erop: je instellingen staan er nog zoals je ze had.
- [ ] Ga in Options naar Keybindings. Het kopje boven onze toetsen heet "Midnight Helper Forever". Staat er nog de oude naam? Start WoW dan één keer helemaal opnieuw.
- [ ] Kijk daar of je toetsen er nog zijn, zoals Alt+M. Druk op Alt+M: het grote venster gaat open.
- [ ] Kan later, in MIDNIGHT: daar heet alles nog gewoon "Midnight Helper".

## 2 jan (kant-en-klaar tabblad in Twinmap) — FOREVER, `/reload` is genoeg
Je hebt de Twinmap-app nodig, op je pc. Op een tablet of telefoon komt het tabblad niet in de lijst. Twinmap kan 6 tabbladen hebben.
✅ De eerste twee stappen zijn gelukt: het tabblad staat op Robs screenshot van 2 jan (via Sparring 02-01; Mage, level 16).
- [x] Doe `/reload`. Klik in de Twinmap-app op het icoon "Edit layout", rechts van de tabbladen (of Ctrl+E). Achter de tabbladen komt een +. Klik daarop.
- [x] Onder "From your addons" staat "Midnight Helper", met een klein schetsje en een regel uitleg. Klik erop. Er komt een tabblad bij en het gaat meteen open. Klik op "Done".
- [ ] Je ziet links een grote kaart. Rechtsboven staat "Do this now", met hele zinnen. Rechtsonder staat "What to press", met "Next boss" als tabje erachter. Staat het goed zo, of wil je iets groter of kleiner? Zeg dat nu: heeft een speler het tabblad eenmaal, dan verandert een update van MH er niets meer aan. Stuur een screenshot.
- [ ] Nieuw, na `/reload`: heb je geen taak maar nog wel tips, zoals "2 quests ready to turn in"? Dan staat erboven "Nothing urgent". Dat is zo in het venster van MH (lang en kort) en in Twinmap (paneel en feed). "All caught up" staat er alleen nog als er geen tips zijn. Alleen de regel met je beste stats telt niet mee.
- [ ] Nieuw: de regel met je beste stats staat in het tabblad alleen nog bij "What to press", niet meer in "Do this now". In het venster van MH staat hij er nog wel.
- [ ] Staat in "Do this now" verder hetzelfde als in het venster van MH? Doe één ding van de lijst. Na een paar tellen verandert het mee.
- [ ] Je oude feed "Do this now" in het paneel Feeds is nog zoals hij was.
- [ ] Kan later: klik in een dungeon op het tabje "Next boss". Je ziet de volgende baas.
- [ ] Nieuw, na `/reload`: klik weer op "Edit layout" en dan op de +. Onder "From your addons" heten we nu "Midnight Helper Forever". Het tabblad dat je al hebt, houdt waarschijnlijk zijn oude naam. Dat is niet erg: je kunt het weghalen en opnieuw toevoegen.
- [ ] Nieuw: je oude tabblad werkt na de `/reload` nog gewoon, met alle panelen erin.
- [ ] Staat Midnight Helper Forever niet in de lijst? Typ `/mh twinmap` en stuur een screenshot. De regel "Ready-made tab" zegt waarom.

## 1 jan (vluchtklokje bij het opstijgen) — FOREVER, `/reload` is genoeg
- [x] Doe eerst één keer `/reload`. Ga dan naar een flight master en vlieg ergens heen. Daarna niet meer reloaden. Het kleine donkere paneel met de tijd en "To <plek>" komt als je op het vliegpunt klikt. Blijft het staan als je opstijgt, tot je landt?
  ✅ Rob 1 jan (Forever, via Sparring 01-01), letterlijk: *"vlieg klokje werkt :)"*.
- [ ] Druk tijdens de vlucht op Escape. Het klokje blijft staan (vroeger ging het dicht). Weg ermee? Rechtsklik erop en kies "Switch this off".
- [ ] Is het klokje toch weg in de lucht: typ `/mh flighttimer` en maak een screenshot. De regel "panel:" zegt of iets anders het verborg.
- [ ] Kan later, in MIDNIGHT: vlieg ergens heen, blijft het klokje staan? En werkt rechtsklik, "Switch this off"? Dat deed het daar waarschijnlijk niet.

## 1 jan (class quests: EERST DIT) — alleen FOREVER, `/reload` is genoeg, op je Mage van level 15
Alleen deze vier. Al het andere over class quests hieronder kan later, of als je toevallig zo'n character speelt.
- [ ] Ga in Do this now met je muis op de class quest staan. Je ziet losse regels met kleuren. Kun je het makkelijk lezen?
- [ ] Klik op de regel en dan "Show the way". Het kaartje heeft één grote knop bovenaan en twee kleinere eronder. Staat alles recht en past de tekst?
- [ ] Doe de quest met de Rift Spawns zoals het kaartje zegt: sla er maar één en stap terug over de brug. Laten de andere je met rust?
- [ ] Klik op "Skip all". De class quest is weg uit Do this now. Zet hem weer aan: typ `/mh`, ga naar Class quests en haal het vinkje boven aan weg. Komt hij terug?

## 1 jan (class quests: questteksten deel 3, Rogue, Paladin en Priest) — alleen FOREVER, `/reload` is genoeg
Alleen als je een character hebt dat zo ver is. Je hoeft er niets voor te levelen.
- [ ] 🔴 Paladin 60, Scholomance (laatste stap van de Charger): op het kaartje staan vijf genummerde stappen. Kloppen ze? Waar gebruik je de ziel op: op het spookpaard?
- [ ] 🔴 Rogue rond 23, The Horn of Xelthos in Shadowfang Keep: vijf genummerde stappen. Staan Gemela (eetzaal) en Gefell (boven aan de trap rechts) daar echt, en de kist in de stallen?
- [ ] Rogue rond 30, The Eye of Bhossca in het Scarlet Monastery: kloppen de plekken en de volgorde? Maak een screenshot van je tas na elke stap: uniform, sleutel, bericht, tweede sleutel, Eye. Daarna kunnen we er losse stappen van maken.
- [ ] Rogue Undead rond 10, Astor Hadren: de pijl wijst naar de weg bij Brill (60, 63). Kom je hem tegen als je die weg naar het zuiden volgt?
- [ ] Rogue Alliance op 20 of 21, de torensleutel: oranje regel met level 23-24. Op 22 is hij weg. Hoeveel Lockpicking vraagt de kist boven?
- [ ] Rogue Horde op 20, Taskmaster Fizzule: blijft hij rustig als je eerst twee keer schiet en dan pas naar hem toe loopt?
- [ ] Paladin Alliance 50+, Scourgestones: zonder Argent Dawn Commission stuurt het kaartje je naar Argent Officer Pureheart. Met de trinket in je tas of aan staat er weer wat je moet doen.
- [ ] Paladin Undead, Sturdy Lumber: liggen de stapels in een kelder onder een huis in Shadowvale?
- [ ] Paladin Undead rond 25, Old Fire-Eye: breekt zijn bescherming als je met de Moonsilver Blade slaat?
- [ ] Priest rond 10, de quest waarbij je een gewonde geneest: heb je Lesser Heal Rank 3, telt die dan ook? MH denkt van wel, een gids zegt van niet.

## 1 jan (class quests: questteksten deel 2) — alleen FOREVER, `/reload` is genoeg
Alleen als je een character hebt dat zo ver is. De tekst staat op het kaartje, en in Do this now als je er met je muis op gaat staan.
- [ ] 🔴 Mage Horde (1960), op je eigen Mage: op het kaartje staat nu hoe je het aanpakt (sla er maar één, stap terug over de brug). Laten de andere Rift Spawns je dan echt met rust?
- [ ] Mage Horde of Alliance, level 18 of hoger bij deze quest: de oranje regel zegt alleen nog dat er meer tegelijk kunnen aanvallen, zonder level.
- [ ] Mage Alliance (1920), kelder van de Blue Recluse in Stormwind: verschijnt daar maar één Rift Spawn tegelijk?
- [ ] Warlock 60, Dreadsteed-ritueel in Dire Maul West: op het kaartje staan vijf genummerde stappen onder elkaar. Kloppen ze, in deze volgorde? Past alles in beeld?
- [ ] Hunter level 10, een dier temmen: onder de tekst staat een lichtblauwe tipregel. Klopt "stand still"?
- [ ] Druid rond 16, de twee kisten onder water: bij elke kist een eigen tekst. Bij Westfall en Silverpine: staan er bubbels naast de kist, en kun je daar ademhalen?
- [ ] Druid Horde, Lunaclaw verloren: is je poeder weg, en geeft Turak in Thunder Bluff nieuw?
- [ ] Druid Alliance, Lunaclaw verloren: heb je het poeder nog, en werkt het nog een keer?
- [ ] Sunken Temple, Atal'alarion: heten de beelden "Atal'ai Statue" als je er met je muis op gaat staan? Werkt zuid, noord, zuidwest, zuidoost, noordwest, noordoost?
- [ ] Mage 60, Lorekeeper Lydros in Dire Maul: lukt het via de noordingang (62.9, 24.9)? Is de deur daar op slot, en gaat hij open met de Crescent Key? De pijl is niet verplaatst.
- [ ] Warrior 30, The Affray: gaan de 10 minuten in zodra je de quest aanneemt, of pas op het rooster?
- [ ] Shaman Dwarf rond 20, het water: lever je in bij de Forgotten Shrine naast de vijver?
- [ ] Paladin met Warhorse maar zonder rijden: bij de tip in Do this now staat geen knop meer naar de betaalde trainer.

## 1 jan (class quests: levels, drie pijlen, wat je vooraf nodig hebt) — alleen FOREVER, `/reload` is genoeg
Alleen als je een character hebt dat zo ver is. Je hoeft er niets voor te levelen. De pijl zet je met "Show the way" op het kaartje.
- [ ] 🔴 Nog in het spel te zien, Shaman rond 30-40, de vier Twisted Totems: de pijl voor Fire wijst nu naar het kamp in het noordoosten van de Badlands (65.6, 24.4). Staan daar Dustbelcher Warriors en Mystics van 35-37? Laten ze de Twisted Fire Totem vallen? Ga niet ver naar het zuiden: daar staan elites.
- [ ] Mage Alliance rond 26, 8 Pristine Spider Silk: de pijl wijst naar Raven Hill Cemetery in Duskwood (20.0, 43.1). Staan daar Carrion Recluses, en laten ze de silk vallen?
- [ ] Mage rond 42, Pristine Owlbeast Quill: de pijl wijst naar de Hinterlands (50.1, 57.3). Staan daar vooral Primitive Owlbeasts, en valt de quill daar?
- [ ] Warrior op level 30, quest The Affray: op het kaartje staat een oranje regel (vijanden 26-33). Op 31 is hij weg. Komen de Challengers één voor één, of meer tegelijk?
- [ ] Warlock op 20-22, de sjaal bij Fallen Sky Lake: oranje regel met level 25-30.
- [ ] Level 50, Devilsaur: oranje regel met "elite".
- [ ] Shaman, het ritueel in Thousand Needles: klik een elemental uit een golf aan. Welk level, welke naam, elite of niet?
- [ ] Paladin Undead, Lumina begeleiden: welk level hebben de aanvallers?
- [ ] Paladin 60, Charger-quest met het paardenvoer: zonder 20 Enriched Manna Biscuits zegt het kaartje dat je die eerst haalt, daarna dat je 50 goud nodig hebt. Waar kocht je de biscuits?
- [ ] Warlock 60, Dreadsteed, in de Burning Steppes zonder Shadowy Potions: het kaartje stuurt je eerst naar Gorzeeki, ook bij de twee quests na de eerste in Jaedenar.
- [ ] Paladin met Charger maar zonder rijden: in Do this now staat daar nu een tip over, met uitleg als je er met je muis op gaat staan.

## 1 jan (regels over rijden in losse regels) — alleen FOREVER, `/reload` is genoeg
Ga in Do this now met je muis op de regel over rijden staan. Tips staan achter "+ nog N". Eén character is genoeg.
- [ ] Level 30 tot 39, nog geen rijden: bovenaan in goud dat je op 40 kunt leren rijden. Daaronder in oranje wat het kost. Een Paladin of Warlock ziet hier zijn class quest, geen prijs vooraan.
- [ ] Level 40 of hoger, nog geen rijden: "Leer rijden" in goud, dan waar je heen gaat, dan de prijs in oranje, dan in groen dat je eerste mount gratis is.
- [ ] Level 40 of 41, net leren rijden (geen Paladin of Warlock): "Je kunt nu rijden" in goud, daaronder in groen de gratis mount.
- [ ] Leest het makkelijker dan één lap tekst?

## 1 jan (class quests: tooltip, knoppen en teksten netjes) — alleen FOREVER, `/reload` is genoeg, op je Mage (level 15, quest 1960)
- [ ] Ga in Do this now met je muis op de class quest staan. Je ziet losse regels: de naam in goud, wat je moet doen, hoever je bent in groen, de waarschuwing in oranje, en de plaats. Leest dat beter?
- [ ] Heb je de quest in je log, dan staat er alleen "0/3", niet ook nog "You need 3".
- [ ] Open het kaartje ("Show the way"). De tekst begint met een hoofdletter.
- [ ] De knoppen: "Show the way" staat bovenaan over de hele breedte, met goud. Daaronder "Not now" en "Skip all", even breed. Staat alles recht?
- [ ] Heb je een Warrior, Druid of Hunter die zijn class quest van level 10 nog niet deed? Ga met je muis op "Skip all" staan: alle spells staan erbij, bij de Warrior ook Taunt en Sunder Armor.
- [ ] Heb je ooit een Paladin of Warlock van level 40 of hoger die de quest voor zijn eigen paard NIET deed? Open dan het venster van de riding trainer van je ras. Staat Apprentice Riding erin? Maak een screenshot, kopen hoeft niet.

## 1 jan (class quests helemaal overslaan) — alleen FOREVER, `/reload` is genoeg, op een character met een open class quest
- [ ] Open het kaartje van je class quest ("Show the way"). Naast "Not now" staat "Skip all".
- [ ] Ga met je muis op "Skip all" staan: er staat wat het doet, welke spells je dan mist, en waar je het weer aanzet.
- [ ] Klik erop. Het kaartje zegt "Off for this character". Klik OK. Er staat geen class quest meer in Do this now en de pijl is weg.
- [ ] Typ `/mh`, ga naar Class quests. Boven aan staat een vinkje bij "Skip all class quests". De quests staan er nog, grijs, met "OFF". Is de tekst goed te lezen en loopt er niets door elkaar?
- [ ] Haal het vinkje weg. Het kaartje en de regel in Do this now komen terug.
- [ ] Log in op een ander character: daar staat alles gewoon aan.
- [ ] Zie je iets geks? Typ `/mh classquest` en maak een screenshot.

## 1 jan (class quests: te sterke vijanden en "Nu niet") — alleen FOREVER, `/reload` is genoeg, op je Mage (level 15, quest 1960)
- [ ] Open het kaartje van je class quest ("Show the way"). Onder de stap staat een oranje regel: de vijanden zijn level 16-17, jij bent 15, kom terug op 18 of neem hulp mee. Klopt dat met wat je zag?
- [ ] Onder "Show the way" staat links "Not now". Ga er met je muis op staan: er staat wat hij doet en waar je de quest terugzet.
- [ ] Klik erop. Het kaartje zegt dat de quest is weggezet en waar je hem terugvindt. Klik OK. De quest staat ook niet meer in Do this now. In je questlog staat hij nog wel.
- [ ] Typ `/mh`, ga naar Class quests. Daar staat hij met "NOT NOW" en een knop "Put back". Klik die: hij staat weer op het kaartje en in Do this now.
- [ ] Zie je iets geks? Typ `/mh classquest` en maak een screenshot.
- [ ] Later, op level 18: de oranje regel is weg.

## 1 jan (class-questkaartje: plaatje van de beloning) — alleen FOREVER, `/reload` is genoeg, op je Mage
- [ ] Klik bij je class quest op "Show the way"; het kaartje komt. Links staat nu een gewaad, geen staf. De rand heeft nog je class-kleur.
- [ ] Ga met je muis op het plaatje staan. Je ziet Lesser Spellfire Robes met de cijfers, wat je nu draagt ernaast, en of MH hem beter vindt.
- [ ] Sleep het kaartje aan het plaatje: het gaat gewoon mee. Rechtsklik op het plaatje: het menu om hem uit te zetten komt.
- [ ] Heb je een character met een keuze (Mage level 10 of 26, Warrior 10 of 30)? Dan staan er kleine plaatjes naast elkaar en staan ze allemaal in de tooltip. Is dat duidelijk?
- [ ] Zie je toch je class-plaatje? Typ `/mh classquest` en maak een screenshot.

## 31 dec (infobalk: quest-XP en rested) — MIDNIGHT en FOREVER, `/reload` is genoeg, op een character onder het hoogste level
- Gezien 31 dec in Forever (Robs screenshots via Sparring): de "+34% = Level 15" en "+24%" kloppen, de lijst per quest ook, en Prove Your Worth gaf precies wat het spel beloofde (875). Nog open: een quest VER onder je level, rested in beeld, de twee schakelaars, en Midnight.
- [x] (Forever, 31 dec; Midnight nog niet) Heb je een quest die klaar is om in te leveren? Dan staat op de infobalk achter je percentage bijvoorbeeld "+18%", en het lijntje eronder heeft een lichter stuk.
- [ ] Heb je rested XP? Dan staat die er in het blauw achter, met een blauw streepje op het lijntje. Is dat goed te zien?
- [x] (Forever, 31 dec; Midnight nog niet) Wijs het level aan: je ziet je klare quests met hun XP, en hoeveel XP je daarna nog nodig hebt.
- [ ] **De belangrijkste:** lever een paar quests in, ook een oude die ver onder je level is. Typ daarna `/mh infobar why` en maak een screenshot van de onderste regels. Daar staat wat het spel beloofde en wat je echt kreeg.
- [ ] Te druk? Zet "XP van klare quests" of "Rested XP" uit bij de instellingen van de infobalk. De rest blijft staan.

## 31 dec (pijl vlak bij een trainer) — alleen FOREVER, `/reload` is genoeg, geen haast
- [ ] Typ `/mh trainer go` en loop naar de trainer. Klik hem van dichtbij één keer aan, zonder te praten: de pijl verdwijnt meteen. Het kruis boven zijn hoofd blijft (als je namen van NPC's boven hun hoofd aan hebt staan). Vroeger bleef de pijl tot je met hem praatte.
- [ ] Klik onderweg een andere NPC aan: de pijl blijft gewoon staan.
- [ ] Weten we een plek niet precies, dan verdwijnt vlakbij de pijl met de afstand. Je leest dan alleen de naam en dat je om je heen moet kijken. Loop je weg, dan komt de pijl terug.
- [ ] Wijst hij toch vreemd? Typ `/mh arrow` terwijl je naast de NPC staat en maak een screenshot.

## 31 dec (goud per uur) — MIDNIGHT en FOREVER, spel eerst HERSTARTEN (nieuw bestand), geen haast
- [ ] Typ `/mh gold`. Er opent een klein venster "Goud per uur" met Per uur, Verdiend, Uitgegeven en Tijd. Vóór dit commando zag je het nergens.
- [x] Klik op Start en dood een paar mobs. Verdiend gaat omhoog. Bij Per uur staat eerst "over 5 min"; na vijf minuten staat er een bedrag. (Gezien op Robs screenshot, 31 dec via Sparring.)
- [ ] Nieuw, eerst `/reload`: laat de meting lopen en typ `/afk`. Tijd wordt "Pauze: je bent weg" en de klok staat stil. Loop een stukje: hij loopt weer door, zonder dat je klikt. Blijft hij op pauze, typ dan nog een keer `/afk`.
- [ ] Verkoop iets bij een handelaar: dat komt bij Verdiend. Repareer: dat komt bij Uitgegeven, en Verdiend blijft gelijk.
- [ ] Haal geld uit je post (Midnight: ook uit de warband bank). Verdiend blijft gelijk. Houd de muis op het venster: onderaan staat hoeveel er niet is meegeteld.
- [ ] Doe `/reload` terwijl hij loopt. Het venster staat er weer, met dezelfde getallen, en de tijd loopt door.
- [ ] Klik op Stop. Je ziet Verder en Nieuw. Nieuw zet alles op nul.
- [ ] Infobalk aan? Klik daarop op je goud: het venster gaat open of dicht. Het staat ook bij Tools.
- [ ] Klopt een bedrag niet? Typ `/mh gold why` en maak een screenshot. Daar staat per bedrag waarom het wel of niet telt.

## 31 dec (pagina "Level 60, en nu?") — FOREVER, spel eerst HERSTARTEN (nieuw bestand), geen haast
Je hoeft geen level 60 te zijn.
- [x] Open het overzicht (`/mh overview`), tabblad Characters. Er staat een vijfde knop: "Level 60, now what?". Klik erop: stap 1 tot en met 4 passen, en bovenaan staat dat de pagina voor later is. (Gezien op Robs screenshots, 31 dec via Sparring; Troll Mage level 13.)
- [x] Stap 5 tot en met 8: alle tekst past. Rob, 31 dec via Sparring: *"Ja, alles past er netjes op: 5 tot en met 8. De tip durusnow, die komt ook keurig erbij."*
- [ ] Lees de stappen. Is het duidelijk voor iemand die net 60 is?
- [ ] Klik bij stap 2 op de knop. Je komt bij Extras. Klik op Back: je bent terug op de pagina.
- [x] Klik bij stap 5 op de knop. In de chat staat "arrow set to Pix Xizzix (Stranglethorn Vale)". (Gezien op Robs screenshot, 31 dec via Sparring.)
- [ ] Na die klik wijst de pijl de weg naar Booty Bay. Vanuit Durotar is dat eerst de zeppelin naar Stranglethorn Vale. (Op een ander screenshot wees de pijl daarheen; dat het bij deze klik hoort is afgeleid.)
- [x] De tip over level 60 staat in Do this now (Rob, 31 dec, zelfde zin).
- [ ] Typ `/mh level60 test` en klik in Do this now op de knop bij de tip. De pagina opent, en daarna is de tip weg.

## 31 dec (lukt het zetten van de routepijl?) — MIDNIGHT en FOREVER, na `/reload`, geen haast
Dit is een meting. Je ziet niets nieuws op je scherm; het gaat om wat `/mh arrow` in de chat zet. Staat TomTom aan, zet die dan voor deze test uit (daarna `/reload`), anders zet MH geen eigen speld.
- [x] Buiten: klik in MH op een knop die je de weg wijst. Onze pijl komt, zoals altijd. Typ `/mh arrow` en maak een screenshot. Bij "laatste speld van MH" hoort te staan: geplaatst ja, gevolgd ja. (Gezien in Forever op Robs screenshot, 31 dec via Sparring: map 1411, geplaatst ja, gevolgd ja, nog nooit geweigerd. Midnight niet getest.)
- [ ] In een dungeon of delve: klik binnen op een knop die je de weg wijst. Wacht twee tellen, typ `/mh arrow` en maak een screenshot. Binnen zie je geen pijl van MH, dat is expres. Het gaat om de regels "laatste speld van MH", "in een instance" en "geweigerd door het spel".
- [ ] Zet zelf een speld op je kaart en klik daarna op een MH-route. Loop naar het doel. De route stopt gewoon, zoals eerst.

## 30 dec (enchantvenster vast aan je karakterscherm) — FOREVER, na `/reload`, geen haast
- [ ] Open je karakterscherm. Het venster "Gear check: enchants" staat er direct rechts naast, niet meer los op je scherm.
- [ ] Doe hetzelfde met CharacterScape aan, en ook een keer met CharacterScape uit.
- [ ] Sleep het enchantvenster een stukje. Sluit je karakterscherm en open het weer. Het venster staat op dezelfde afstand van je karakterscherm.
- [ ] Zet eerst een MH-venster open, bijvoorbeeld Your characters. Open dan je karakterscherm. Het MH-venster blijft open, en op het enchantvenster zit geen knop "Home" meer.
- [ ] Staat er iets raar? Typ `/mh enchant` en maak een screenshot. Bij "place:" staat waar het venster aan vastzit. `/mh windows reset` zet alle MH-vensters terug op hun gewone plek en grootte.

## 30 dec (Codex-paneel sluit geen vensters meer) — MIDNIGHT, na `/reload`, geen haast
- [ ] Zet een MH-venster open en open dan de Corrosive Codex. Het adviespaneel komt ernaast, zonder knop "Home". Je MH-venster blijft open.

## 30 dec (curio-paneel naast Valeera) — MIDNIGHT, na `/reload`, geen haast
- [ ] Zet een MH-venster open en open dan het venster van Valeera waar je haar curios kiest. Het curio-paneel komt ernaast, zonder knop "Home". Je MH-venster blijft open.
- [ ] Sluit het venster van Valeera. Het curio-paneel gaat ook dicht. Typ dan `/mh curios`: het paneel opent los, met de knop "Home", en het andere MH-venster gaat dicht.

## 30 dec (6.3.0: quests inleveren en Rogue-opener) — FOREVER, na `/reload`, geen haast
✅ Rob, 30 dec via Sparring: *"ja getest en het werkt"* (hij noemde de onderdelen niet apart)
- [x] Zet de korte versie van Do this now aan en ga met een klare quest naar de stad of zone waar je hem inlevert. Staat er "2 quests to turn in" (of hoeveel het er zijn) met een vraagteken-icoon, en is "All caught up" weg? Hiervoor heb je de addon QuestieDB nodig.
- [x] Klik op die regel: de pijl wijst naar de NPC. Muis erop: de hele zin.
- [ ] Ga naar een andere zone: de regel is weg en zit weer achter "+ nog …".
- [ ] **Rogue**, What to press, rij "Order now": na Stealth staat één aanval. Assassination met een dagger vanaf 18: Ambush. Combat vanaf 26: Cheap Shot. Anders Garrote. Onder de rij staat wanneer een andere aanval beter is. Duidelijk?

## 30 dec (korte versie Do this now) — FOREVER, na `/reload`, geen haast
✅ Rob, 30 dec via Sparring, bij foto's van het venster dicht en open: *"Dit ziet er goed uit, netjes zo."* Nog niet gemeld: de lijst met gewone korte punten (de inleverregel wel, zie hierboven).
- [ ] Klik op het tandwieltje van Do this now en dan op "Korte versie". Je ziet nog hooguit 3 punten, elk met een icoon en in grotere letters. Is het venster nu lager, en lees je het makkelijker?
- [ ] Houd de muis op een punt. De hele zin verschijnt. Klopt het korte zinnetje daarmee?
- [ ] Klik op een punt dat oplicht, bijvoorbeeld de trainer. Er gebeurt hetzelfde als met de knop in het grote venster.
- [x] (Rob, 30 dec via Sparring, op foto) Klik op "+ nog …" onderaan. Alles staat er weer. Klik op "Minder tonen" en het klapt weer in.
- [ ] Onderaan staat altijd je geld. Vrije vakjes, durability en post staan er alleen als er iets mee is. Mis je iets?
- [ ] Heb je een beter item in je tas? Dan staat dat bovenaan met [Aantrekken], ook in de korte versie.
- [ ] Vind je de juiste 3 punten bovenaan staan? Zo niet: typ `/mh donow check` en maak een screenshot.
- [ ] Sleep het venster aan een punt en probeer rechtsklik. Alles werkt zoals eerst. Zet de korte versie daarna uit: het oude venster is terug.

## 30 dec (scrollknop) — FOREVER, na `/reload`, geen haast
- [x] (Rob, 30 dec via Sparring) Neem je **Mage**, met onvertaalde scrolls in je tas, buiten een gevecht. Mist er geen buff en geen eten, dan staat er een scroll als groot icoon in beeld. Eronder staat wat het doet en hoeveel scrolls je nu kunt lezen.
- [x] (Rob, 30 dec via Sparring: *"Je hebt net drie scrolls gedaan, de doemier van de knop, en dat werkte allemaal."* (gedicteerd; Sparring leest: "Ik heb net drie scrolls gedaan, door middel van de knop")) Sta stil en klik erop. Wordt de scroll vertaald? Daarna staat de volgende klaar, tot ze op zijn.
- [x] (Rob, 30 dec via Sparring: `/mh scrolls` zegt 26, het skill-venster zegt 26 / 60) Typ `/mh scrolls` en maak een screenshot. Staat er een getal bij Comprehension? En klopt dat met je eigen skill?
- [ ] Met de tijdelijke bonus op je skill (+15 van een Scroll of Comprehension): telt `/mh scrolls` die mee? En lukt een scroll die je alleen met die bonus kunt?
- [ ] Loop een keer weg tijdens het vertalen. De scroll moet in je tas blijven, en na een paar seconden kun je weer klikken.
- [ ] Sleep het icoon naar een andere plek. Er mag dan niets gecast worden.
- [ ] Klik met rechts op het icoon en zet het uit. Je buffs en je eten komen nog wel. Weer aanzetten: Settings, "Onvertaalde scrolls (Mage)".
- [ ] Do this now: de regel over scrolls wijst nu naar het icoon. En als je de muis op het tandwieltje houdt, staat er dat Shift + muiswiel het venster groter maakt. Duidelijk?

## 30 dec (eetknop) — FOREVER, na `/reload`, geen haast
- [x] (Rob, 30 dec via Sparring; waarschijnlijk op de versie van vóór bf50e61) Heb eten in je tassen dat meer XP geeft, geen Well Fed, en geen andere buff die mist. Buiten een gevecht staat het eten nu als groot icoon in beeld, op de plek waar anders je ontbrekende buff staat. Eronder staat wat het doet.
- [x] (Rob, 30 dec via Sparring; waarschijnlijk op de versie van vóór bf50e61) Ga stilstaan en klik erop. Je gaat zitten eten.
- [ ] Het icoon is weg zodra je eet. Komt het echt niet even terug voordat je Well Fed hebt?
- [ ] Mist er ook een eigen buff, zoals Arcane Intellect? Dan is die groot, en staat het eten klein ernaast.
- [ ] Klik er een keer op terwijl je loopt. Snap je wat er gebeurt?
- [ ] Sleep het eten-icoon naar een andere plek. Het eten moet in je tas blijven.
- [ ] Klik met rechts op het grote eten-icoon en zet het uit. Je buffs moeten het icoon nog wel krijgen. Weer aanzetten: Settings, "Eten voor extra XP".
- [ ] Zie je niets en snap je niet waarom: typ `/mh food`. Onderaan staat "food button" met de reden.
- [ ] Do this now te klein? Zet je muis op het venster, houd **Shift** vast en draai aan het muiswiel. Is het zo groot genoeg?

## 30 dec (Mage-tekst) — FOREVER, na `/reload`, geen haast
- [ ] Open How you play op je Mage en kijk bij **Arcane**, stap 4: Arcane Missiles is nu een gewone stap, en meteen als Missile Barrage oplicht. Is dat duidelijk?

## 30 dec (Mage op laag level) — FOREVER, na `/reload`, geen haast
- [ ] Neem de **Mage van level 10**, richting **Frost**. In What to press staat nu Frostbolt, dan **Arcane Missiles**, dan Fire Blast. (Rob, 30 dec: *"Arcane Missiles staat nu op plek 2. Dat klopt."*) Nog te zien: vanaf level 14 is Arcane Missiles weer weg uit de rij.
- [ ] Vecht een paar keer zo. Gaat het sneller dan met alleen Frostbolt en Fire Blast? En kom je niet te snel zonder mana?
- [ ] Open How you play. Bij Frost, stap 1, staat waarom: meer schade per seconde, maar het vertraagt de vijand niet en kost meer mana. Is dat duidelijk?

## 30 dec (proc-meting) — FOREVER, na een HERSTART van het spel (nieuw bestand), geen haast
Een proc is een gratis extraatje dat soms vanzelf komt na een klap of een spell. Bij de Druid heet hij Clearcasting: je volgende spell kost dan niets.
✅ Gedaan op 2 jan (Robs screenshot en SavedVariables, via Sparring 02-01). De twee open punten hieronder hoeven niet meer: kijk bij "2 jan (proc-plaatje)".
- [x] Neem de **Druid (level 34)** en typ `/mh proctest on`. Bovenin komt een balkje met zes vakjes. Je kunt het slepen.
- [ ] Heb je Mark of the Wild of Thorns op jezelf? Dan staat daar een plaatje in het vakje, met de tijd eronder. Blijft dat zo **tijdens een gevecht**, en loopt de tijd door?
- [x] Vecht een paar keer. Vult het vakje **Clearcasting** zich af en toe, met aftellende seconden (vanaf 15)?
- [x] Zie je op dat moment nog iets anders, van het spel zelf: een plaatje naast je poppetje, een gloed om een knop, of een icoontje van de Cooldown Manager? Een screenshot is genoeg.
- [x] Typ daarna `/mh proctest` en doe `/reload`. Dan kan de bouwchat het nalezen. Uitzetten: `/mh proctest off`.
- [ ] Op de **Mage van level 10** kan ook: daar zie je alleen Frost Armor en Arcane Intellect. Procs heeft hij nog niet, dus die vakjes blijven leeg. Dat is goed.

## 30 dec (tip "eet iets, meer XP") — FOREVER, na een HERSTART van het spel (nieuw bestand), geen haast
- [x] (Rob zag de tip in het spel, 30 dec, via Sparring) Heb gekookt eten in je tassen waarvan de tooltip "experience gained from kills" noemt, en heb geen Well Fed. Open Do this now, buiten een gevecht. Bij de tips staat "No Well Fed buff right now. Use … from your bags …".
- [ ] Eet het op en blijf zitten tot je Well Fed hebt. De tip is weg. Ook tijdens het eten staat hij er niet.
- [ ] Typ `/mh food` één keer met en één keer zonder Well Fed, en maak een screenshot. Daar staat ook of de verborgen XP-buff te zien is.

## 30 dec (kaart "Season 2: dit moet je nog openen") — MIDNIGHT, na `/reload`, geen haast
- [ ] Open This Week op je main. Heb je beide quests af, dan staat de kaart er niet. Dat is goed. De oude kaart "Klaarmaken voor Season 2" is ook weg.
- [ ] Open This Week op een character van level 90 dat Season 2 nog niet begonnen is. Je ziet "Season 2: dit moet je nog openen" met één of twee regels, en niet meer "Ontgrendel Coiled Isle" of "Level & gear je alts".
- [ ] Zie je niets en snap je niet waarom: typ `/mh season`. Daar staat de reden.

## 30 dec (uitleg over raidbuit) — FOREVER, na `/reload`, geen haast
- [ ] Open het Forever-venster, What is what, groep Dungeons. Onder "Raids en de raid lock" staat "Je eerste raid: hoe gaat het met de buit?". Is het duidelijk, en niet te lang?
- [ ] Zit je in een groep: klik met rechts op je eigen portret en kijk bij Loot Method. Welke manieren staan er, en welke staat aan? Een screenshot is genoeg.
- [ ] Ben jij de leider: kun je iemand als Master Looter kiezen?
- [ ] Komt er een rolvenster: maak een screenshot van de knoppen.

## 30 dec (kaart "Voor Season 3 begint") — MIDNIGHT, na `/reload`, geen haast
- [ ] Open This Week op een character van het hoogste level. Onder "Your week" staat "Before Season 3 starts (… open)". Er staat een vinkje bij wat je al hebt.
- [ ] Kloppen de vinkjes met wat jij hebt?
- [ ] Klik op een regel. Het achievement-venster van het spel gaat open bij dat achievement.
- [ ] Klik op de knop onderaan de kaart ("Got it — hide"). De kaart is weg. Typ `/mh season show`: hij is terug.
- [ ] Is de lijst te lang, of zo goed?

## 30 dec (Hardcore stap 3: Self-Found) — FOREVER, na dezelfde herstart als stap 1, geen haast
Self-Found is een keuze bij het maken van een character: niet ruilen, geen post van spelers, geen auction house.
- [ ] Typ `/mh hardcore`. Er staat een regel bij: "Self-Found: no, nothing changed for that".
- [ ] Typ `/mh hardcore test self`. Open Now, What is what en de class quests: het auction house staat er niet meer als plek om iets te kopen. Duidelijk?
- [ ] Doe `/reload`. Daarna zijn alle teksten weer zoals altijd.

## 30 dec (Hardcore stap 2) — FOREVER, na dezelfde herstart als stap 1, geen haast
- [ ] Zonder test: je toetsen, je macro's en "Train all" bij een trainer zijn hetzelfde als altijd. Er komt geen melding over Hardcore in de chat.
- [ ] Typ `/mh hardcore test`. Open Now, What is what: "Resurrection Sickness" heet nu "Doodgaan op Hardcore" en zegt dat dood definitief is. Bij de raids staat er bovenaan een regel over Hardcore bij. Duidelijk?
- [ ] Alleen met een Druid, Priest, Shaman of Warlock, met de test nog aan: How you play zegt dat Revive / Resurrection / Ancestral Spirit / Create Soulstone daar niets terugbrengt. Doe daarna `/reload`.
- [ ] (kan pas vanaf 5 februari, op een Hardcore-server) Paladin: op F3 staat geen Divine Intervention meer. `/mh hardcore` zegt wat MH heeft weggehaald.

## 30 dec (Hardcore stap 1) — FOREVER, het spel opnieuw starten (niet alleen `/reload`), geen haast
Jouw server is geen Hardcore-server. Het belangrijkste is dus dat er voor jou niets verandert.
- [ ] Start het spel opnieuw en typ `/mh hardcore`. In de chat staat "Hardcore: no" en "nothing changed". Stuur een foto van die regels: daarmee is meteen gemeten wat het spel zegt.
- [ ] Je toetsen en What to press zijn hetzelfde als altijd.
- [ ] Typ `/mh hardcore test`. MH doet nu tot `/reload` alsof het een Hardcore-server is. Er komt géén venster over doodgaan; de chat zegt waarom.
- [ ] Alleen met een Paladin, met de test nog aan: How you play zegt bij level 12 en 30 dat Redemption en Divine Intervention daar geen toets hebben. Duidelijk? Doe daarna `/reload`, dan is alles weer gewoon.

## 30 dec (Druid: Rake eerder in de rij, Feral Charge beter uitgelegd) — FOREVER, `/reload` is genoeg, geen haast
- [ ] What to press, als kat: in de rij "Order now" staat Rake (2) nu vóór Claw (1). Ken je Ravage, dan is de rij: Prowl, Ravage, Rake, Shred, Claw, Rip. In Twinmap ook.
- [ ] What to press, als beer met Feral Charge: bij "Enemy 8 to 25 yards away?" staat nu dat de vijand 4 seconden niet kan bewegen en dat de spell waar hij mee bezig is stopt.
- [ ] How you play, Druid, bij Bear en bij Cat, regel "20": Feral Charge noemt nu ook wat het kost en wat het als kat niet doet. Duidelijk?

- [ ] How you play, Druid, laatste regel van "Levels 1-10": er staat nu bij dat teruggaan in je form opnieuw mana kost.
- [ ] Alleen met een Subtlety-Rogue vanaf level 14: What to press zegt pas bij 2 punten in Dirty Deeds dat Garrote ook van voren werkt. Heb je er 1? Probeer Garrote dan eens van voren en zeg of het lukt.

## 30 dec (reservekopie van je toetsen en macro's) — MIDNIGHT, `/reload` is genoeg
Je hoeft niets kwijt te raken om dit te testen. MH maakt per character een kopie, kort nadat je inlogt.
- [ ] Doe `/reload`, wacht een halve minuut en typ `/mh backup`. Er komt een venster: "Copy from" met datum, het aantal toetsen en macro's, en "Nothing is missing".
- [ ] Typ `/mh backup test`. Hetzelfde venster zegt nu dat 1 macro weg is ("MH test", die is verzonnen). Is de uitleg duidelijk?
- [ ] Klik "Put them back" en typ `/macro`. Bij de algemene macro's staat nu "MH test", met een Hearthstone-plaatje of een vraagteken. Gooi hem daarna gewoon weg.
- [ ] Log een paar keer in en uit, ook op andere characters. Er mag nooit vanzelf een venster komen dat zegt dat er toetsen of macro's weg zijn.
- [ ] Log in op het character dat nog de oude indeling heeft en klik "Fix it now". Log daarna uit en weer in: MH mag niet zeggen dat je toetsen weg zijn.
- [ ] Komt het venster toch een keer vanzelf? Klik "Later", typ `/mh backup` en stuur een foto van het venster en van de chat.

## 30 dec (Your characters: procent in je level) — FOREVER, `/reload` is genoeg
Een ander character krijgt zijn percentage pas als je er één keer mee inlogt. Tot dan staat er alleen het level.
✅ GEZIEN 30 dec op Robs screenshot, gelezen door Sparring 30-12. Alleen of je langste naam past, is niet gemeld; dat punt blijft open.
- [x] Doe `/reload` en typ `/mh alts`. Bij het character waarop je speelt staat achter het level het percentage, bijvoorbeeld "level 33 (45%) Druid". Het is hetzelfde getal als bij de XP-balk links in dat venster.
      ✅ Druiddude: level 33 (33%), de XP-balk zegt ook 33%.
- [x] Dood een vijand of lever een quest in, onthoud het percentage en log in op een ander character. Typ weer `/mh alts`: bij het eerste character staat het percentage van toen je uitlogde.
      ✅ Magieman: level 10 (78%) bleef bewaard na uitloggen.
- [x] Een character waarmee je nog niet hebt ingelogd, heeft geen percentage (dus geen 0%).
      ✅ De andere characters tonen geen percentage.
- [ ] Past de regel, ook bij je langste naam?

## 29 dec (Druid: naam en plaatje van Feral Charge op E) — FOREVER, `/reload` is genoeg, geen haast
De toets zelf werkt (Rob, 29 dec). Alleen de naam en het plaatje zijn aangepast.
- [ ] Doe `/reload` in Cat Form en ga dan in Bear Form. Op E staat een gewoon plaatje, geen vraagteken, en E werkt nog in beide vormen.
- [ ] In How you play en What to press heet de spell "Feral Charge", zonder "(Cat)" erachter.

## 29 dec (meting: wanneer laadt het spel je toetsen en macro's?) — MIDNIGHT, spel helemaal HERSTARTEN (nieuw bestand)
- [x] De meting.
      ✅ Rob, 30 dec (via Sparring): "gemeten". Gelezen door de bouwchat: 3 logins en 1 reload, bruikbaar.

## 29 dec (wapen-tooltip: waar leer je dit?) — FOREVER, `/reload` is genoeg
📌 Nog niet getest. Rob, 30 dec (via Sparring 30-12), letterlijk: *"fyi, wanneer ik een nieuw wapen krijg zal ik die bekijken"*.
- [ ] Zet je muis op een wapen dat je class kan leren, maar dat jij nog niet kunt dragen (tas, verkoper of een link in de chat). Onderaan staat een gele regel van MH: welke wapensoort, bij welke weapon master, in welke stad. Klopt het, en is het duidelijk?
- [ ] Zet je muis op een wapen dat je al kunt dragen: MH zegt niets over leren.
- [ ] Een wapen dat je class nooit kan gebruiken: alleen de rode regel "can never use this", geen tweede regel.
- [ ] Onder level 20, op een polearm (als je class die kan leren): er staat "from level 20".
- [ ] Klopt er iets niet, of zie je niets? Typ meteen daarna `/mh usedfor`: achter "learn line" staat waarom. `/mh weapons check` laat het voor alle wapensoorten zien.

## 28 dec (Ravage, en het plaatje van de buff-macro) — FOREVER, `/reload` is genoeg
- [x] Druid met Ravage: ga in Cat Form en dan in Prowl. Toets 3 laat nu Ravage zien. Uit Prowl is het weer Shred. Je hoeft geen Undo + Place te doen.
      ✅ Rob, 28 dec (via Sparring): "Ja, op mijn balk ging het allemaal goed."
- [x] What to press, als kat: in de rij "Order now" staat Ravage (3) nu als eigen knop, na Prowl en vóór Shred (3). Zes knoppen op één rij. In Twinmap staat hij op dezelfde plek.
      ✅ Rob, 28 dec (via Sparring): "de ravage staat nu overal goed" (MH en Twinmap).
- [ ] Rogue, What to press: in de rij "Order now" staat je eerste aanval als eigen knop, meteen na Stealth. In Twinmap ook. (Sinds 30 dec per richting, zie "6.3.0: quests inleveren en Rogue-opener".) Onder de rij staat een regel erover. Duidelijk?
- [ ] Subtlety met het talent Dirty Deeds: de knop Garrote blijft staan, en de regel zegt dat hij ook van voren werkt.
- [ ] Sluip achter een vijand en druk 3: Ravage gaat af. Daarna, uit Prowl, is 3 weer Shred.
- [ ] What to press, als kat: onder "Order now" staat een regel over Ravage vanuit Prowl, met toets 3. Duidelijk?
- [ ] Trainerpagina: bij Ravage staat "3 (Prowl)".
- [ ] Laat 3 toch Shred zien in Prowl? Typ in Prowl `/mh blockicons` en doe `/reload`. MH heeft dan bewaard wat het spel zei.
- [x] MH Smart Buff: na de `/reload` heeft de knop het plaatje van je eigen buff (Druid: Mark of the Wild), ook als er niemand onder je muis is. Geen vraagteken meer.
      ✅ Rob, 28 dec (via Sparring 28-12): "Ja, het plaatje van de smart buffers weg." Sparring leest dat als: het vraagteken is weg, en heeft Rob gevraagd het te zeggen als hij iets anders bedoelt.
- [ ] Paladin, MH Smart Bless: het plaatje van de zegen die hij gaat geven; is er nog geen keuze, dan Blessing of Might.

## 28 dec (trainerpagina en macrovenster) — FOREVER, `/reload` is genoeg
- [ ] Open MH, de pagina van je class trainer (de lijst met wat je kunt leren). Bij een passieve spell staat rechts alleen "passive", en de prijs is helemaal te lezen. Bij andere spells zonder toets staat "no key" of "own bar".
- [ ] Ga met je muis over dat woord: de uitleg ("Works by itself, no key.") staat in de tooltip. Duidelijk?
- [ ] Tandwiel, Quiet helpers: zet "Smart Buff macro" uit en weer aan. Het macrovenster opent op het TWEEDE tabblad (met de naam van je character), en "MH Smart Buff" is geselecteerd. In de chat staat ook dat hij daar staat.
- [ ] Paladin: hetzelfde met de slimme zegen ("MH Smart Bless").

## 28 dec (Smart Buff kiest zelf de rank) — FOREVER, Druid, Priest of Mage, `/reload` is genoeg
      ❌ NOG NIET GOED (28 dec, gemeten in Robs log): rank 3 was "too low" bij level 19, 17 en 15. Rob: "level 14, 15 en 22, en ze kregen allemaal een buff." De log zei niet bij wie het wél lukte. Die is nu hersteld.
      👀 Tweede log, 28 dec: zes keer gelukt met rank 4, maar weer zonder level. Rob: "Ik heb er een paar gebuffed, maar ik weet alleen niet welk level ze waren." Oorzaak waarschijnlijk de achternaam; het logboek is aangepast.
      ✅ Derde log, 28 dec (gemeten door Sparring 28-12): 16 keer gelukt, met level erbij. Rank 3 werkte op level 15, rank 4 op 23 en hoger. De regel van MH past daarbij. De "too low" van 21:05 kwam van Shift-Z (Thorns), niet van MH Smart Buff.
- [ ] BUFF-TOETSEN, Druid, `/reload` is genoeg, mouseover aan: zet je muis op een speler met een laag level en druk Shift-Z (Thorns), daarna Shift-X (Mark of the Wild). Krijgt hij ze allebei, zonder "Target is too low level"?
- [ ] Zelfde toetsen vanuit Bear, Cat of Travel Form: je gaat uit de vorm en hij krijgt de buff. Haal je muis weg en druk nog eens: je gaat terug in de vorm, zoals eerst.
- [ ] Geef daarna jezelf Thorns en Mark of the Wild (muis op niemand). Jij krijgt je hoogste rank.
- [x] TERUG IN JE VORM, Druid, met je muisknop (MH Smart Buff), `/reload` is genoeg: ga in Bear, Cat of Travel Form, zet je muis op een speler en druk. Je gaat uit de vorm en hij krijgt Mark of the Wild. Haal je muis weg en druk binnen 20 seconden nog eens: je gaat terug in dezelfde vorm.
      ✅ Rob, 29 dec (via Sparring 29-12): "de smart buff werkt nu". Sparring heeft gemeten dat zijn macro de nieuwe versie is, en leest dit als: terug in de vorm werkt.
- [ ] Hetzelfde, maar klik de speler eerst aan als doelwit. Druk twee keer: eerst de buff, dan terug in je vorm, ook al is hij nog je doelwit. Zie je daarbij een rode melding midden op je scherm? Zeg dan welke.
- [ ] Niemand onder je muis, geen doelwit, en langer dan 20 seconden niet gebuft: er gebeurt niets, je ziet alleen de hint in je chat. Je krijgt zelf geen buff.
- [ ] Lukt het bij iemand niet? Typ `/mh smartbuff`: bij "block key" staat welke rank de toets nu heeft. Doe daarna `/reload`, dan lezen wij het na.
- [ ] Krijg je "Target is too low level"? Houd je muis op die speler en druk nog eens, buiten een gevecht. MH kiest dan een lagere rank. Lukt het de tweede keer (of de derde)? `/mh smartbuff` zegt bij "learned" wat MH geleerd heeft.
- [ ] EERST DE MACRO: tandwiel, Quiet helpers, "Smart Buff macro" aan. Het macrovenster gaat open op het tweede tabblad (met de naam van je character): sleep "MH Smart Buff" naar een knop op je balk. Stond hij al aan, dan hoeft dit niet: de knop werkt door.
- [ ] Zoek een speler met een laag level (voor je Druid met rank 4: iemand onder level 20). Zet je muis op die speler of klik hem aan, en druk één keer. Krijgt die Mark of the Wild, zonder "Target is too low level"?
- [ ] Laat hem aangeklikt en typ `/mh smartbuff`. Bij "gets it now" staan zijn naam, zijn level, de rank en waarom. Klopt dat met wat je zag?
- [ ] Klik daarna jezelf aan en druk weer. Jij hoort je hoogste rank te krijgen, niet de lage.
- [ ] Meting, met een LOSSE spell: sleep Mark of the Wild uit je spellbook naar een lege knop, klik een speler met een laag level aan en druk. Lukt het ook, of krijg je de foutmelding? MH onthoudt het zelf; daarna `/reload`.
- [ ] Lukt het bij iemand toch niet: typ `/mh smartbuff` en doe `/reload`. MH heeft dan de rank en het level onthouden, en wij passen de grens aan.

## 28 dec (oordeel naast het dobbelvenster) — FOREVER, eerst het spel HERSTARTEN (nieuw bestand)
- [ ] ALLEEN: stop wat gear in je tas en typ `/mh roll test`. In het midden staan 20 seconden lang tot vier nepvensters met een item. Links ernaast staat per item een kleine regel, zoals
      "MH: +4 Strength ..." (groen), "MH: niet beter dan wat je draagt ..." (grijs) of "MH: een Druid kan dit nooit gebruiken." (rood). Past de tekst, en is het duidelijk?
      👀 Robs foto, 28 dec (via Sparring 28-12; foto zonder tekst, dus nog GEEN goedkeuring): twee nepvensters (Fishing Pole, Skinning Knife), Engelse client. De grijze regel "not better than
      what you wear (main stats for a Druid, Feral Combat: bear (tank))" staat links ernaast, twee regels, past. NIET gezien: groen, rood, "kan niet beoordelen", de tooltip ernaast, een echte roll.
      Rob, 28 dec, op de vraag van Sparring of het stuk tussen haakjes korter moet: "Ik volg je advies." Gedaan, zie de volgende regel.
- [ ] ALLEEN, `/reload` is genoeg: typ nog eens `/mh roll test`. De grijze regel is korter: "MH: not better than what you wear (as a bear tank)." Andere classes: "as a Frost Mage", "as an Arms Warrior". Zo goed?
      👀 Robs tweede foto, 28 dec (via Sparring 28-12), met de zin "ik heb nu geen andere gear bij me :)": de korte grijze regel staat bij Fishing Pole en Skinning Knife en past, op twee regels. Hij schreef niet letterlijk
      dat het goed is. NIET gezien: groen, geel, rood, "kan niet beoordelen", de tooltip ernaast, een echte roll. Dat wacht tot hij andere gear heeft of een dungeon doet.
      👀 Robs derde foto, 28 dec (via Sparring 28-12), Druid level 32, met de zin "ik heb ook deze even gedaan" (nog geen goedkeuring): vier nepvensters, de teksten passen in het kader. Gezien: de grijze regel, de blauwe regel
      "As a cat (damage) this would be better." (Sanguine Cuffs) en de zin over het speciale effect (Polished Walking Staff). "as a bear tank" is geen fout: `foreverFeralBear` staat aan voor dit character (gemeten door Sparring);
      de Cat-knop in What to press is een aparte keuze. NIET gezien: groen, geel, rood, een echte roll.
- [ ] Zelfde test, ook `/reload`: de groene regel ("MH: +4 Strength over what you wear (as a bear tank).") en de gele ("about equal to what you wear: ... (as a bear tank). No need to swap. ...") zijn nu ook kort. Ga met je muis over
      hetzelfde item in je tas: de tooltip houdt de lange uitleg ("main stats for a Druid, ..."). Klopt dat? (Groen of geel zie je alleen als er zo'n item in je tas zit.)
- [ ] ALLEEN: ga met je muis over hetzelfde item in je tas. Zegt de tooltip hetzelfde? (Bij "niet beter" zegt de tooltip niets, dat klopt.)
- [ ] IN EEN GROEP, dungeon: er valt gear en het dobbelvenster komt onderin beeld. Staat links ernaast een regel van MH? Verdwijnt die als je hebt gekozen? Kun je alle knoppen nog gewoon indrukken?
- [ ] IN EEN GROEP: gebeurt het ook goed als het gevecht nog bezig is, en als er twee of meer items tegelijk komen?
- [ ] IN EEN RAID: staat de regel er ook? Zo niet, typ `/mh roll`: daar staat per item waarom.
- [ ] Rechtsklik op de regel: "uitzetten". Terug aan: Quiet helpers, kaart Dungeons, "Oordeel naast een loot roll".

## 28 dec (vuurwerkgeluid + Druid-uitleg) — `/reload` is genoeg
- [x] MIDNIGHT + FOREVER, met geluid aan: typ `/mh xmas test`. Na tien tellen komt het vuurwerk, met drie knallen, één per ronde. Is het niet te hard?
      ✅ Rob, 28 dec (via Sparring 28-12): "ik heb het geluid al getest en gehoord, mooi, dus bij deze een GO voor een release". In welk spel zei Rob niet.
- [x] (niet nodig, Rob hoorde het) Hoor je niets? Typ `/mh xmas`. De laatste regel zegt welk geluid het is, en of het spel het heeft afgespeeld.
- [ ] Typ `/mh fireworks test` (het vuurwerk van een level-up). Dat hoort stil te zijn.
- [ ] FOREVER, Druid: open How you play, stuk "Levels 1-10: your buttons". Het laatste punt gaat over een buff geven vanuit Bear, Cat of Travel Form, en terug.
      Is het duidelijk, en past de tekst?

## 28 dec (kerstversiering weg, nieuwjaar blijft) — MIDNIGHT + FOREVER, `/reload` is genoeg
- [x] FOREVER: doe `/reload`. De muts, de hulst, het lint en de sneeuw zijn weg.
      ✅ Rob, 28 dec (via Sparring 28-12): "Ik heb een reload gedaan, alles werkt zoals we het verwacht hebben." Dat het Forever was, is gemeten aan het opgeslagen bestand (11:25).
- [x] FOREVER: typ `/mh xmas test`. Het klokje telt tien tellen af, daarna komen het vuurwerk en "Happy New Year!". ✅ Rob, 28 dec, zelfde zin; hij noemt het vuurwerk.
- [ ] MIDNIGHT: hetzelfde, `/reload` en `/mh xmas test`. (Midnight is sinds 24 dec niet opgeslagen, dus nog niet gezien.)

## 27 dec (ontbrekende dungeonquests) — FOREVER, eerst het spel HERSTARTEN (nieuw bestand)
- [ ] Typ `/mh dungeons quests alcaz`. Er opent een venster met quests voor Alcaz Prison. Bij een aanloopquest staat op de tweede regel "Aanloop naar: ..."
      (Engels: "Leads to: ..."). Die doe je buiten de dungeon. Quests die nog niet kunnen, staan grijs onder "Later in een reeks".
- [x] Typ `/mh dungeons quests blackmaw`. Opent het venster met een lijst, en past de tekst?
      ✅ Rob, 28 dec (via Sparring 28-12): "volgens mij is alles goed". Op zijn foto: "Done already: 0 of 19", 2 quests binnen en 11 onder "Later in a chain". De
      bovenste rijen staan niet op de foto.
- [ ] Typ ook `/mh dungeons quests shapers`. Zijn daar, en bij Blackmaw, de namen van de quests en npc's goed?
- [ ] Alleen als je er level voor hebt (Alcaz 46+, Blackmaw 45+, Shaper's 55+): druk op "Weg" bij een quest. Staat de npc daar, en geeft die de quest?
- [ ] Alleen als je er toch bent: Demar Brant in Riverglades (66.6,81.0) geeft Eye of Mugg, buiten Krol'dok Stronghold. Klopt dat?

## 27 dec (plekken die op de oude kaart stonden) — FOREVER, `/reload` is genoeg
- [x] Alliance, tot 2 januari: typ `/mh winterveil`. Bij stap 1 wijst de pijl in Stormwind naar de Wonderform Operator op 67.7,71.6. Staat die daar?
      ✅ Robs foto, 27 dec (via Sparring 27-12): bij de NPC staat 67.73, 71.60 in beeld, met een gele "!" erboven. De zonenaam staat niet op de foto;
      dat het Stormwind is, is AFGELEID uit de coördinaten.
- [x] Alliance: staat Khole Jinglepocket in Stormwind op 62.2,70.4?
      ✅ Robs foto, 27 dec (via Sparring 27-12): bij de NPC staat 62.30, 70.42 in beeld.
- [ ] Alliance: nog niet getest zijn de gids en de pijl zelf (Rob liep erheen met een /way). Typ `/mh winterveil`: Khole staat er bij stap 2 nog maar
      één keer, bij Khole en de Wonderform Operator staat geen "~" meer, en de knop Arrow brengt je erheen.
- [ ] Alleen als je er toch bent (Eastern Plaguelands, Light's Hope): typ `/mh vendor`. Caretaker Alen (70.0,53.6) en Jase Farlane (70.8,48.2) kunnen nu ook
      gekozen worden. Klopt de pijl?
- [ ] Alleen als je er toch bent: negen rares staan op een nieuwe plek, bijvoorbeeld Enforcer Emilgund in Mulgore (41.0,26.6) en Dro'zem in Redridge
      (57.0,43.6). Een rare staat er niet altijd.

## 27 dec (talenten: pagina en kaartje) — FOREVER, `/reload` is genoeg
- [x] Open MH. Op de startpagina staat links, boven je level, een knop Talents. Klik erop. Bovenaan kies je wat je wilt spelen, daaronder staat de hele
      volgorde: DONE is wat je hebt, LATER komt later. Klopt DONE met wat je echt hebt in het talentvenster? (De pagina zelf is gezien op Robs foto's
      van 27 dec, Warrior 3 en Druid 31, en ziet er goed uit.) ✅ 27 dec: DONE klopt op de Druid (level 31, beer): Robs foto van het talentvenster
      (22 punten, 0 vrij) past precies bij de 11 gehaalde stappen. Alleen op dit ene character gecontroleerd.
- [ ] Druid (beer), zodra je level 32 wordt: het kaartje en NOW horen allebei Leader of the Pack te noemen. Open dan ook je talentvenster:
      de gouden rand hoort er vanzelf om te staan, zonder testcommando.
- [ ] De volgende stap heet NOW (goud) als je een vrij talentpunt hebt, en NEXT als je er geen hebt. Kijk een keer zonder en een keer met een vrij punt.
- [ ] Op een character onder level 10 staat boven de lijst: "Your first talent point comes at level 10." Heb je de Legacy-perk Talented, dan staat er
      een lager level (9 tot 5). Klopt dat?
- [ ] Warrior, Protection: Improved Thunder Clap staat er twee keer, met "to rank 2" en later "to rank 3" erbij. Is dat duidelijk, en past de tekst?
- [ ] Klik op die pagina een andere richting aan (en zet hem daarna terug). De lijst verandert mee. Een Druid heeft ook een knop voor de beer.
- [ ] Nieuwe volgordes: Fury, Marksmanship, Survival, Assassination, Subtlety, Elemental, Arcane, Fire, Protection Warrior, Restoration Druid. Kies er een op een character met die class. Er staat een lijst,
      met onderaan de bron. Kun je het talent bij NOW (met een vrij punt) in het spel ook echt kiezen?
- [ ] (28 dec) Hunter, richting Marksmanship, pagina Talents: Sniper Shot staat in de lijst, bij punt 31 (level 40). De zin dat hij wordt overgeslagen is weg.
      Onderaan staat de bron: Classic WoW Forever, met link en "CC BY 4.0". Past die lange regel netjes op de pagina?
- [x] (28 dec) Warrior, richting Protection, pagina Talents: de lange bronregel onderaan past. ✅ Rob, 28 dec (via Sparring 28-12): "volgens mij is alles goed".
      Op zijn foto's: twee regels bij Warrior Protection, en de bron van de Druid (beer) past ook.
- [ ] (28 dec) Warlock, richting Demonology, pagina Talents: er staat dat MH nog geen volgorde heeft, en dat Affliction en Destruction er wel een hebben. Geen lijst.
      Bij een nieuw level komt er dan ook geen kaartje.
- [ ] (28 dec) Alleen met een Hunter, richting Survival, op level 25 tot 29: kun je Counterattack dan al kiezen? De gegevens zeggen ja, het spel moet het bewijzen.
- [ ] Holy Paladin of Discipline Priest: onder level 40 zie je de levelvolgorde (Retribution of Shadow), vanaf 40 de healervolgorde.
- [x] Typ `/mh talent card test`. Links op het scherm komt een kaartje "New point: put it in ...".
      ✅ Rob, 28 dec (via Sparring 28-12): "volgens mij is alles goed". Op zijn foto: Leader of the Pack, level 31, de tekst past.
- [ ] Datzelfde testkaartje: je kunt het verslepen, en de knop opent de pagina Talents. (Niet apart genoemd op 28 dec.)
- [x] Ga een level omhoog met een vrij talentpunt. Het kaartje komt vanzelf, na het gevecht en niet in een dungeon. Geef je het punt uit, dan gaat het weg.
      Kwam het niet? Typ `/mh talent card` en stuur een screenshot: daar staat de reden.
      ✅ Rob, 28 dec (via Sparring 28-12, gedicteerd): "Ik ben net de level omhoog gegaan. Dat ging helemaal goed. Automatisch kwam er in beeld dat ik een nieuw talent kon doen en ook welke."
      Niet apart genoemd: dat het kaartje weggaat als je het punt uitgeeft.
- [x] De gouden rand in het talentvenster, tweede poging (27 dec 's avonds zag Rob niets; de rand is nu dikker en ligt boven het hele venster):
      1. Laat CharacterScape uit. Doe `/reload`. 2. Typ `/mh talent glow test`. 3. Open binnen een minuut zelf je talentvenster en kijk een paar
      tellen. Om één talent hoort een dikke gouden rand met een zwarte lijn te knipperen. 4. Doe daarna weer `/reload`, ook als je niets zag: dan
      kan de bouwchat precies lezen wat er gebeurde. Zie je hem wel: ligt hij goed om het talent, en zit hij nergens in de weg?
      ✅ 27 dec, Rob (via Sparring 27-12): "die werkt". Zijn foto toont de rand om Leader of the Pack op de Druid. Testmodus, CharacterScape uit.
- [x] De gouden rand in CharacterScape: zet CharacterScape aan en doe `/reload`. Typ `/mh talent glow test`. Open binnen een minuut de talenten in
      het venster van CharacterScape. Om één talent hoort dezelfde gouden rand te knipperen.
      ✅ Rob, 28 dec (via Sparring 28-12): "volgens mij is alles goed". Zonder foto, in testmodus.
- [ ] Klik daarna in CharacterScape een andere pagina aan (spellbook): dan is de rand weg. (Niet apart genoemd op 28 dec.)
      Zie je niets? Doe `/reload` en zeg het, dan lees ik wat er gebeurde.

## 27 dec (Do this now: schakelaar in het MH-venster) — FOREVER, `/reload` is genoeg
- [ ] Open MH, klik op het tandwiel, dan Quiet helpers. Bovenaan staat "Do this now" window, met een keuze: Auto, Always of Off. Kies Off: het
      venstertje gaat weg. Kies Always: het komt terug. Past de tekst op de knop?
- [ ] Direct eronder staat "keep it up in a fight". Zet die om en kijk bij All settings: daar staat hetzelfde.
- [ ] Typ `do this now` in de zoekbalk van MH. Je vindt de schakelaar, en een klik brengt je naar die regel.
- [ ] Klik met rechts op het venstertje en kies uitzetten. De melding noemt nu Quiet helpers als plek om het weer aan te zetten.

## 27 dec (goudquest van de week: eerst meten) — FOREVER, `/reload` is genoeg
- [ ] Ga naar Pix Xizzix in Booty Bay (de questgever van "In Demand"). Klik hem aan en laat zijn venster open. Typ `/mh week`, en daarna nog een keer.
      Stuur een screenshot van de chat, of doe `/reload` en zeg het: dan lees ik het zelf. MH laat hier nog niets van zien op de startpagina.
- [ ] Doe `/mh week` ook een keer twee maal ver weg van Booty Bay. Zo zien we of het spel op afstand zegt welke quest er deze week is.

## 27 dec (twee rares erbij) — FOREVER, `/reload` is genoeg
- [ ] Typ in de zoekbalk bovenin `ragereaver`. Je ziet Duke Ragereaver, level 60 elite, in Eastern Plaguelands. Zoek ook `dreadwhisper`: level 58, in
      Western Plaguelands. Ze staan ook op het tabblad Find, onder Rares, bij hun zone.
- [ ] Alleen als je er toch bent: klopt de plek waar de pijl je heen stuurt? Een rare staat er niet altijd.

## 27 dec (class quest: staat er geen "!"?) — FOREVER, `/reload` is genoeg
- [ ] Neem een character met een class quest die je nog niet hebt aangenomen en die ver onder je level ligt (een grijze quest). Zet in het menu van het
      vergrootglas bij je minimap "Low-Level Quests" UIT. Bij de class quest staat nu een oranje regel: het kan zijn dat je geen "!" ziet, zet dat filter aan.
      Je ziet hem op het kaartje, bij Do this now op de startpagina, en op de pagina Class quests.
- [ ] Zet "Low-Level Quests" AAN. De oranje regel gaat vanzelf weg.
- [ ] Loop naar de questgever: zie je de "!" nu wel, en zag je hem met het filter uit niet? Dat hebben we nog niet kunnen meten.
- [ ] Zie je de regel niet terwijl je hem wel verwacht? Typ `/mh classquest` en stuur een screenshot. Daar staat "no-! tip" met de reden.

## 25 dec (Winter Veil: de cadeaus) — FOREVER, `/reload` is genoeg
- [x] Zijn de cadeaus er, en kun je ze openen op 21? ✅ Rob 25 dec, via Sparring, letterlijk: *"Ik kon die van 10 en 20 openen. Ik kwam er een van 60
      tegen, die kon ik ook openen. Toen moest ik vijf Gingerbread nog iets kopen, en toen kon ik ook een inleveren, dus dat ging ook. Level 1 heb ik
      geopend. Het is nu 21:29."* De koekjes inleveren (Treats for Greatfather Winter) werkt dus ook.
- [x] `/mh winterveil`, de stap met de cadeaus: daar staan nu de namen per level (1, 10, 20 en 40), met wat erin zit. Past de tekst in het venster?
      ✅ Rob 27 dec, via Sparring 27-12, letterlijk (gedicteerd): *"Die reload en die winterfill hadden we al eerder gedaan, dus die kunnen we
      afstrepen."* Over hoe de tekst eruitzag zei Rob niets.
- [ ] Kom je dat cadeau van 60 nog eens tegen, bijvoorbeeld op een ander character: maak een screenshot van de naam. Die kennen we nog niet.
- ℹ️ Geen test: de Green Helper Box (tooltip van Rob: "From Gaily Wrapped Present") geeft "This spell is not available to you". Ook andere spelers melden
      dat op Blizzards forum (us, 25 dec, topics 2460645 en 2460649; via Sparring). Het ligt dus niet aan MH. Nog geen antwoord van Blizzard gevonden.

## 25 dec (een stad in de zoekbalk) — FOREVER, `/reload` is genoeg
- [x] Typ in de zoekbalk bovenin `orgri`. Bovenaan staat "Route to Orgrimmar", daaronder "Orgrimmar" zelf, daaronder de plekken in de stad.
  ✅ Rob 25 dec, via Sparring, letterlijk (gedicteerd; bedoeld: orgri): *"En Orkri intikken, dat werkt inderdaad goed"*. Alleen het intikken.
- [ ] Klik op "Route to Orgrimmar" (of druk op Enter). Het tabblad Find gaat open op Orgrimmar, de weg erheen staat onder de naam, en de pijl gaat aan.
- [ ] Sta je al bij de inn van Orgrimmar? Doe het dan nog eens. Onder de naam staat "You are here." en er komt geen nieuwe pijl.
- [ ] Typ een klein plaatsje, bijvoorbeeld `cross` (The Crossroads). Ook daar staat de route bovenaan.
- [ ] Typ daarna `mining` en klik erop. Find laat Mining zien en blijft niet op de stad staan.

## 25 dec (Protection Warrior: tanken voorop) — FOREVER, `/reload` is genoeg
- [ ] Op een Warrior met de richting Protection (`/mh direction`): Do this now zegt "Best stats for you now: Stamina, then Armor, then Agility". De losse
      regel "When you tank" is weg, want dat is nu dezelfde regel. What to press (Protection) en How you play zeggen hetzelfde.
- [ ] Houd je muis op een stuk gear met meer Stamina dan wat je draagt. De groene MH-regel noemt het nu beter, ook als je er een klein beetje Strength
      voor inlevert. (1 Stamina telt als 2 Strength; die getallen hebben we beredeneerd, niet gemeten.)
- [ ] Zet de richting op Arms of Fury: daar is niets veranderd, Strength staat voorop.

## 25 dec (de sleutel van City of Dalaran) — FOREVER, `/reload` is genoeg
- [ ] Typ `/mh bosses` en kies City of Dalaran. Op een Horde-character staat bovenaan: je hebt de Dalaran Sewer Key nodig, hij hoort bij de quest Heart of
      Disruption, en volgens spelers is één sleutel per groep genoeg. Op een Alliance-character staat er dat we het niet zeker weten.
      👁 GEZIEN, niet goedgekeurd: Rob, screenshot 25 dec avond (via Sparring), zonder oordeel erbij. De Horde-tekst staat er heel op. De Alliance-tekst en
      de quest in de lijst zijn nog niet gezien.
- [ ] Typ op een Horde-character `/mh dungeons quests check DALARAN`. Heart of Disruption (96984) staat in de lijst, na Blood in the Streets. In het
      questvenster van die dungeon staat hij ook, zonder plek: die kennen we nog niet.
- [ ] Doe je deze quest? Kijk dan bij wie je hem aanneemt en of je de sleutel meteen krijgt. Dat vullen we dan in.

## 25 dec (stats om te tanken, Warrior en Druid) — FOREVER, `/reload` is genoeg
- [ ] Open op een Druid of Warrior het venster How you play, bij het stuk "Level and tank as a Druid" (of Warrior). De laatste regel, "Stats for tanking", zegt
      nu: eerst Stamina, dan armor, dan Agility. Defense 440 wordt alleen nog genoemd voor raidbazen op level 60.

## 25 dec (Healing Potion op Twinmap) — FOREVER, `/reload` is genoeg
- [ ] Zorg dat er een Healing Potion in je tas zit en op een knop van je balk staat. Kijk op Twinmap naar het paneel "What to press". Bij "When needed"
      staat de potion nu met een plaatje, en rechts de toets.
- [ ] Haal de potion van je balk. Het plaatje blijft, de toets is weg, en de zin zegt dat hij nog op geen toets staat.
- [ ] Alleen met een Healthstone in je tas: die heeft ook een plaatje en een toets.

## 24 dec (tooltips in de Gear check, level van de infobalk) — MIDNIGHT, `/reload` is genoeg
✅ GOEDGEKEURD 24 dec (Rob via Sparring 24-12, letterlijk, met screenshot): *"fyi in midnight En ook het lvl in de info bar is weg :) Dus goed gekeurd"*. Op de screenshot: Holy Paladin, level 90, muis op "Shoulders: no enchant".
- [x] Ga in je characterscherm met je muis over een RODE regel in de Gear check. Je ziet welke enchant MH aanraadt.
- [ ] Muis op een GROENE regel: je ziet de tooltip van het spel zelf, met wat de enchant doet.
- [ ] Muis op een ORANJE regel: dezelfde tooltip, met daaronder wat MH aanraadt.
- [ ] Klik op zo'n regel: het tabblad Enchants gaat open, zoals eerst.
- [x] Je bent level 90: het level staat niet meer op de infobalk.
- [ ] Ga in `/mh settings` met je muis over de schakelaar van het level. De uitleg zegt dat het op het hoogste level vanzelf weggaat, behalve als het het enige deel is dat je koos.

## 23 dec (Beste stats per rol in What to press) — FOREVER, `/reload` is genoeg
👁️ GEZIEN op Robs screenshot 24 dec (via Sparring 24-12, Druid level 31, zonder woorden erbij: gezien, niet goedgekeurd). Niet gezien: de regel in het paneel in het spel zelf.
- [ ] Open What to press op je Druid. Onder de volgorde staat klein "Best stats as Cat: …" (of de rol die je ziet).
- [ ] Klik op de Bear-knop: de regel wordt "Best stats as Bear: Stamina, then Armor, then Agility."
- [ ] Klik op Restoration: de regel begint met healing, dan Intellect, dan Spirit.
- [x] Hetzelfde op Twinmap. De regel staat er helemaal en is niet afgekapt. *(gezien op Robs screenshot 24 dec, rol Restoration)*
- [x] "Do this now" verandert niet als je op een rolknop klikt. Dat hoort zo: die volgt je richting. *(gezien op Robs screenshot 24 dec: Restoration gekozen, Do this now zegt Stamina, Armor, Agility)*
- [ ] Is het paneel niet te hoog geworden, en is de regel goed te lezen?
- [ ] Klopt er iets niet? Typ `/mh order why` en stuur een screenshot.

## 23 dec (Druid: buffs op voorbijgangers vanuit een vorm) — FOREVER, `/reload` is genoeg
✅ GETEST 23 dec, avond (Rob via Sparring 21-12): *"buffen werkt in beer, kat en travel, en terug ook"*. De rest hieronder is nog open.
- [x] In Bear, Cat en Travel Form: muis op een voorbijganger, één druk: je gaat uit de vorm en hij krijgt de buff.
- [x] Muis weg, anderhalve seconde later nog een druk: je bent terug in je vorm.
- [ ] Hetzelfde in Aquatic Form (in het water).
- [ ] Shift-X geeft Mark of the Wild, Shift-Z geeft Thorns: werken ze allebei?
- [ ] Twee mensen achter elkaar: Shift-X op de een, Shift-X op de ander, dan zonder iemand onder je muis: terug in je vorm.
- [ ] In Bear, niemand onder je muis, Shift-X: er gebeurt niets.
- [ ] In een gevecht in Bear of Cat, muis op een vriend, Shift-X: er gebeurt niets.
- [ ] In je gewone vorm, niemand onder je muis (en langer dan 20 seconden na een buff), Shift-X: je bufft jezelf, zoals altijd.
- [ ] MH Smart Buff vanuit een vorm, muis op iemand: je gaat uit de vorm en hij krijgt de buff.
- [ ] Wild Buffs (macro-venster), als je die gebruikt: hetzelfde.
- [ ] Gaat er iets mis? Typ `/mh formbuff` meteen daarna en stuur een screenshot.

## 23 dec (knoppen in de Twinmap-panelen + hele uitleg) — FOREVER, `/reload` is genoeg
Je hebt de Twinmap-app op je tweede scherm nodig. Een klik in een gevecht wacht tot het gevecht voorbij is (hoogstens 60 seconden).
✅ GETEST 23 dec, avond (Rob via Sparring 21-12): *"rolknoppen op Twinmap werken ook, de lijst verandert mee :)"*. De rest hieronder is nog open.
👁️ GEZIEN op Robs screenshot 24 dec (via Sparring 24-12, Druid level 31, zonder woorden erbij: gezien, niet goedgekeurd). Niet gezien: een klik op Automatic (de knop staat er wel) en de trainerknop.
- [x] In het paneel What to press op Twinmap staan bovenaan knoppen: Bear, Cat, Balance, Restoration. Klik er een: de lijst wisselt mee.
- [x] Voor de gekozen rol staat een ✓. Zie je dat teken goed? *(gezien op Robs screenshot 24 dec)*
- [ ] Zet What to press in het spel uit en klik op Twinmap op een rol: de lijst wisselt nog steeds.
- [ ] Er staat nu ook een knop "Automatic". Klik erop: MH kiest de rol weer zelf en de knop is weg.
- [ ] Zet What to press in het spel weer aan. Daar staat dezelfde rol als op Twinmap.
- [x] *(gezien op Robs screenshot 24 dec, rol Restoration)* Kijk onder "When needed": elke uitleg staat er nu helemaal, over meer regels, onder de spell met zijn toets. Is er nog iets afgekapt? Stuur een screenshot.
- [ ] Kun je iets leren bij je trainer? Dan staat onderaan "Take me to my trainer". Klik erop: in het spel wijst de pijl naar je trainer.
- [ ] In een dungeon, paneel "Next boss": knoppen Tank, Healer en Damage. Klik er een: de tip wisselt mee.
- [ ] Doet een knop niets? Typ `/mh twinmap` en stuur een screenshot. Daar staat de laatste klik en wat ermee gebeurde.

## 23 dec (Tools, Alle commando's en Wat is wat in de nieuwe stijl) — FOREVER, `/reload` is genoeg
Typ `/mh` en klik op het tandwiel rechtsboven. Rechts onderaan staan de knoppen van deze drie pagina's.
👁️ GEZIEN op Robs screenshot 24 dec (via Sparring 24-12, Druid level 31, zonder woorden erbij: gezien, niet goedgekeurd). Alle commando's: 7 groepen links, een kaart rechts, de uitlegbalk onderin, geen tekst over elkaar (groep Measurement tools). Niet gezien: Tools, Wat is wat en de klikken.
- [ ] Klik op Tools. Je ziet drie kaarten, met per tool uitleg en een knop. Is dit de sfeer die je bedoelde? Stuur een screenshot.
- [ ] Klik bij "MH verplaatsen op je scherm" (Engels: move MH) op Open. De vakjes "sleep mij" komen in beeld en op de knop staat nu Sluiten. Klik nog eens: weg.
- [ ] Klik op Alle commando's (All commands). Links staan 7 groepen, rechts kaarten. Klik een paar groepen aan.
- [ ] Ga met je muis over een commando: de uitleg staat in de balk onderin. Klik erop: het commando staat in je chatvak. Druk op Enter: het werkt.
- [ ] Typ "arrow" in het ronde zoekvak op die pagina. Links staat een getal bij de groep met treffers. Klik op "Open deze groep". Zoek nog eens en druk op Escape: het zoekvak is leeg.
- [ ] Klik op Wat is wat (What is what). Links staan 7 groepen. Klik bij een onderwerp op "Laat zien": dat werkt zoals eerst.
- [ ] Zet "Toon alle classes" aan: er komen onderwerpen van andere classes bij. Zet hem weer uit: weg.
- [ ] Zoek in de grote zoekbalk bovenin op "durability" en klik op het onderwerp. Wat is wat gaat open op de goede plek en de regel licht even op.
- [ ] Zijn alle teksten te lezen, zonder dat er iets over elkaar valt? Mis je iets dat er eerst wel stond? Stuur een screenshot.

## 23 dec (infobalk klikbaar + schakelaars + kratten) — BEIDE SPELLEN, `/reload` is genoeg
- [ ] Staat de balk uit? Typ `/mh infobar`. Ga met je muis over elk deel: het licht zacht op en de tooltip zegt wat een klik doet.
✅ GETEST in FOREVER 23 dec (Rob via Sparring 21-12, letterlijk: *"klikken werkt, geen foutmelding in gevecht (getest in forever)"*). Voor Midnight bewijst dat niets; die punten staan hieronder open.
- [x] FOREVER: klik op je level: je karaktervenster gaat open.
- [x] FOREVER: klik op je vrije tasvakjes: je tas gaat open.
- [x] FOREVER: klik op je gear (het procent). De pijl wijst naar de dichtstbijzijnde reparateur.
- [x] FOREVER: ga daarna een gevecht in. Geen foutmelding.
📌 Rob 24 dec (via Sparring 24-12), letterlijk: *"verder geen fouten in midnight en alles werkt zoals we zouden verwachten"*. Dat was het antwoord op de vraag: klik op level, gear en tas, ga dan een gevecht in, zie je een fout? De vier Midnight-punten hieronder zijn daarmee af. Voor de andere Midnight-punten in deze lijst: Rob 24 dec, geen fouten gemeld in Midnight, niet los nagelopen.
- [x] MIDNIGHT: klik op je level: je karaktervenster gaat open. Nog een klik: dicht. (Op max level is dit deel sinds 24 dec weg.)
- [x] MIDNIGHT: klik op je gear (het procent): ook je karaktervenster gaat open. De tooltip zegt dat ook. (Nieuw, klus 18.)
- [x] MIDNIGHT: klik op je vrije tasvakjes: je tas gaat open. Gebruik je losse tassen? Dan opent een klik alleen de rugzak en Shift+klik alles.
- [x] MIDNIGHT, belangrijk: ga daarna een gevecht in. Doen je levensbalk en die van je target het gewoon, zonder foutmelding? Zie je er wel een, stuur een screenshot.
- [ ] Sleep de balk aan het level of de tas, Shift+scroll erop en rechtsklik erop. Dat werkt allemaal nog.
- [ ] In een gevecht klik je dwars door de balk heen.
- [ ] Doet een klik niets? Typ `/mh infobar why` en stuur een screenshot van de chat.
- [ ] FOREVER: klik op het tandwiel in `/mh`. Op de kaart "Buttons & bars" staat nu ook de infobalk. Zet hem uit en weer aan.
- [ ] Typ `/mh settings`, groep "On-screen buttons", kaart "Buttons & bars": de snelbalk (Engels: "Quick bar") staat nu daar.
- [ ] FOREVER: typ `/mh vendor crates`. Er staan nu twee groepen: "Your crates you can fill now" en "Goods ready, no crate yet". Kloppen de aantallen, en kun je elke regel helemaal lezen?

## 23 dec (What to press op Twinmap + drie foutjes) — FOREVER, `/reload` is genoeg
Voor de eerste vijf punten heb je de addon Twinmap én de Twinmap-app op je tweede scherm nodig.
✅ GEZIEN 23 dec (Rob via Sparring 21-12): het paneel staat op Twinmap en werkt, met spell-plaatjes. De rest blijft open.
- [x] In de Twinmap-app: Edit layout > Add panel > From your addons > "What to press" van Midnight Helper. Je ziet je rol, "Keep on", de volgorde met je toetsen en "When needed". Stuur een screenshot.
- [x] Staat er een plaatje bij de spells, of alleen de naam? Ja, er staan plaatjes.
- [ ] Vergelijk met What to press in het spel: zelfde volgorde en zelfde toetsen? Bij "Keep on" staat op Twinmap altijd de hele lijst. Dat hoort zo, want in een gevecht staat het stil.
- [ ] Kies in het spel een andere rol (bijvoorbeeld Bear in plaats van Cat). Na een paar tellen staat die rol ook op Twinmap.
- [ ] Is het paneel leeg of klopt er iets niet: typ `/mh twinmap` en stuur een screenshot van het stuk "Panel What to press".
- [ ] Typ `/mh trainer` op je Druid. "Insect Swarm: first Insect Swarm" is weg als je dat talent niet hebt.
- [ ] Open in het overzicht de pagina Find. Op de linkerknop staat nu de hele tekst "What am I looking for?". Is hij groot genoeg om te lezen?
- [ ] Open `/mh bosses` met het venster "Do this now" ernaast. Ga met je muis over een baas: het 3D-plaatje ligt niet meer over "Do this now".

## 23 dec (Stille hulpjes in de nieuwe stijl) — FOREVER, `/reload` is genoeg
✅ GEZIEN 23 dec (Rob via Sparring 21-12, letterlijk: *"Ja, ik zag de pagina achter het tandwieltje, dus die is al goedgekeurd."*). Afgevinkt wat dat dekt; de rest blijft open.
- [x] Typ `/mh` en klik op het tandwiel rechtsboven. De pagina "Stille hulpjes" (Engels: "Quiet helpers") heeft nu links 7 groepen met een plaatje en rechts kaarten met schuifjes, net als `/mh settings`. Is dit de sfeer die je bedoelde? Stuur een screenshot.
- [ ] Ga met je muis over een schakelaar. De uitleg staat in de balk onderin.
- [ ] Zet een schuifje om en doe `/reload`. Het staat nog zoals jij het zette.
- [ ] Zet `/mh settings` naast het overzicht. Zet "Route-afstand in meters" om in het ene venster: in het andere gaat hij meteen mee. Probeer het ook andersom.
- [ ] Groep "Tijdens het levelen", kaart "Routes & vliegen": klik op het getal bij "Route-pijl grootte". Er komt een menu met alle maten. Eerst moest je doorklikken.
- [ ] Zoek bovenin op een schakelaar, bijvoorbeeld "vuurwerk", en klik op de regel. De juiste groep gaat open en de schakelaar licht even op.
- [ ] Klik linksonder op "Midnight Helper resetten". Er komt eerst een vraag. Klik op nee.
- [ ] Groep "Op je scherm": zet "Nieuwe indeling: tabbladen rechts" uit en weer aan. Ziet de pagina er in beide indelingen goed uit? Valt er tekst over elkaar? Stuur een screenshot.
- Tools, Alle commando's en Wat is wat zijn nu ook in deze stijl. Die test staat bovenaan (klus 17).

## 23 dec (delve-verhaal na de dagelijkse reset) — MIDNIGHT, `/reload` is genoeg
- [ ] Dit is nieuw, ook in het Engels. Ga op de kaart met je muis over een delve en ga hem in. De delve-coach toont het verhaal van vandaag, zoals eerst.
- [ ] Alleen als je toch laat speelt: kijk na middernacht, maar vóór de dagelijkse reset (volgens de wiki 5 uur 's ochtends in de winter), op de kaart bij een delve die je die avond ook bekeek. Staat er nog hetzelfde verhaal? Zo ja, dan klopt onze aanname dat het pas bij de reset wisselt. Staat er al een ander verhaal, zeg het dan.

## 23 dec (doodskaart in andere talen) — MIDNIGHT, `/reload` is genoeg
- [ ] Ga je een keer dood door lava, een val of verdrinken? De kaart "Bijna!" (Engels: "Almost!") komt nog zoals eerst. Na een val staat er "Je viel te diep" (Engels: "You fell too far"). De fout zat alleen in andere talen; die kun jij niet zien. Je hoeft er niet expres voor dood te gaan.

## 23 dec (delve-coach: verhaal van vandaag) — MIDNIGHT, `/reload` is genoeg
- [ ] Dit is nieuw, ook in het Engels. Ga een Bountiful delve in zonder eerst op de kaart te kijken. In de delve-coach staat bij "Story vandaag" (Engels: "Today's story") nooit meer "Bountiful Delve". Weet MH het verhaal nog niet, dan vraagt hij je met je muis over de delve op de kaart te gaan.
- [ ] Dit is nieuw, ook in het Engels. Zie je op de kaart bij Shadowguard Point het verhaal "Basalisk Blitz"? Ga er met je muis overheen en ga de delve in. De coach noemt dan als baas Disciple of Vashnik.
- [ ] Dit is nieuw, ook in het Engels. Zie je op de kaart bij Twilight Crypts het verhaal "Why Did it Have to Be Snakes?"? Doe hetzelfde. De coach noemt dan als baas Replicating Venomborne.

## 23 dec (delves in andere talen) — MIDNIGHT, `/reload` is genoeg
- [ ] Ga op de kaart met je muis over een delve en ga hem daarna in. De delve-coach toont nog gewoon de juiste delve en het verhaal van vandaag, zoals eerst. De fout zat alleen in andere talen; die kun jij niet zien.
- [ ] Ben je in The Labyrinth of Kindo'jan? De pijl gaat nog steeds eerst naar de kisten in de kamer waar je staat.

## 23 dec (cosmetics die je al hebt) — BEIDE SPELLEN, `/reload` is genoeg
- [ ] Dit is nieuw, ook in het Engels. Heb je een cosmetic in je tas die je moet gebruiken om het uiterlijk te krijgen, en staat er in de tooltip "You've collected this appearance"? Dan biedt MH hem niet meer aan om te leren. Staat er "You haven't collected this appearance", dan biedt MH hem nog wel aan.

## 23 dec (tierset, Dundun en vault in andere talen) — MIDNIGHT, `/reload` is genoeg
- [ ] Draag je een stuk van je tierset? Typ `/mh tier`: de namen van de stukken en de bonussen staan er nog zoals eerst. De fout zat alleen in andere talen; die kun jij niet zien.

## 23 dec (enchants op je bank tellen mee) — MIDNIGHT, `/reload` is genoeg
- [ ] Dit is nieuw, ook in het Engels. Leg een enchantrol of gem die in de lijst van `/mh ready` staat op je bank. Typ daarna weer `/mh ready`: bij die regel staat "+1 op de bank" (Engels: "+1 in bank"), en je hoeft hem niet meer te kopen.

## 23 dec (openbare spullen in andere talen) — BEIDE SPELLEN, `/reload` is genoeg
- [ ] Heb je iets in je tas dat je kunt openen of leren (een kistje, een zakje crests, een recept)? MH biedt het nog aan zoals eerst. De fout zat alleen in andere talen; die kun jij niet zien.
- [ ] Mist er iets? Typ `/mh open` en stuur een screenshot van de chat.

## 23 dec (boodschappenlijst in andere talen) — MIDNIGHT, `/reload` is genoeg
- [ ] Typ `/mh ready`. Onder "Je gear" (het onderste deel) staan bij ontbrekende enchants en gems gewoon de namen, zoals eerst. Klik bij het auction house op zo'n regel: hij zoekt die naam en vindt hem. De fout zat alleen in andere talen; die kun jij niet zien.
- [ ] Mist er niets op je gear? Typ dan `/mh enchants names`. In de chat staat per slot de naam en het item-nummer waarmee MH zoekt.

## 23 dec (enchantnamen in andere talen) — MIDNIGHT, spel HERSTARTEN (nieuw bestand)
✅ GEZIEN 24 dec (Robs screenshot, Engelse client): de namen staan er.
- [x] Open je characterscherm op een character van het hoogste level. In het paneel Gear-check (Engels: "Gear check") staat bij elk slot nog gewoon de naam van je enchant, zoals eerst. De fout zat alleen in andere talen; die kun jij niet zien.

## 23 dec (baastips Gnomeregan, Razorfen Kraul, Scarlet Monastery) — FOREVER, `/reload`
- [ ] Typ `/mh bosses` en open deze drie dungeons. Zijn de regels bij de bazen goed leesbaar en passen ze in het venster? Meer hoef je niet te doen.

## 23 dec (kratten: Favor en wat je nu kunt vullen) — FOREVER, `/reload`
✅ GEZIEN 23 dec (Robs screenshot, via Sparring 21-12: bank gelezen, de tijd klopt, de telling staat er). De rest blijft open.
- [x] Open één keer je bank en doe hem weer dicht.
- [x] Typ `/mh vendor crates`. Onder de handelaar staat "Kratten die je nu kunt vullen: N" (sinds klus 16 in twee groepen, zie bovenaan), met de dag en tijd waarop MH je bank zag. Daaronder per krat welke bundel je compleet hebt en hoeveel Merchant's Favor hij geeft.
- [ ] Leg spullen voor een krat in je bank en doe hem dicht. In de lijst en in de tooltip van de krat staat dan "(N in de bank)".
- [ ] Ga met je muis over een krat in je tas. Onderaan staat "Vol en ingeleverd: N Merchant's Favor".
- [ ] Lever een volle krat in. Kreeg je hetzelfde aantal? Typ daarna `/mh crates` en stuur een screenshot van de chat. Bij die krat staat "paid to you" met wat je echt kreeg.

## 23 dec (quests bij de dungeon-ingang en de dropteller) — FOREVER, spel HERSTARTEN (nieuwe bestanden)
✅ GEZIEN 23 dec (Rob via Sparring 21-12: melding en klik naar de questlijst goed op zijn screenshots). Afgevinkt wat dat dekt; de rest blijft open.
- [x] Typ `/mh dungeons entrance test`. Er komt een melding bovenin beeld: "Dungeonquests over" (Engels: "Dungeon quests left") met de dungeon, het aantal, en hoeveel daarvan in je log staan of op te halen zijn.
- [x] Klik op de melding: de questlijst van die dungeon gaat open.
- [ ] Loop naar de ingang van een dungeon van jouw level. Vlak bij de ingang komt dezelfde melding, één keer. Blijf je daar, of ga je naar binnen en weer naar buiten, dan komt hij niet nog eens.
- [ ] Komt hij niet: typ daar `/mh dungeons entrance` en stuur een screenshot van de chat. Dat zegt hoe ver je bent en waarom.
- [ ] Rechtsklik op de melding: "zet dit uit". In Stille hulpjes, groep "Tijdens het levelen", kaart "Routes & vliegen", staat "Quests over bij een dungeon-ingang" dan uit.
- [ ] Loot een gewone mob en typ `/mh bosses loot`. Er staat dat dit wezen geen baas uit de gids is. Dan werkt het lezen.
- [ ] Loot een dungeonbaas en open `/mh bosses`, klik zijn naam open. Onder zijn loot staat "Gevallen bij jouw kills (1): ..." (Engels: "Dropped in your kills (1): ..."). Helemaal onderaan staat dat dit je eigen telling is.

## 23 dec (geld voor je volgende trainerbezoeken) — FOREVER, `/reload` is genoeg
✅ GEZIEN 23 dec (Rob via Sparring 21-12: de pagina met het geldplan staat er; Sparring rekende de bedragen na en ze kloppen). Afgevinkt wat dat dekt; de rest blijft open.
- [x] Typ `/mh trainer`. Onder de spells die je nu kunt leren staat een blok "Genoeg geld voor je volgende bezoeken?" (Engels: "Enough money for your next visits?") met maximaal 3 levels. Per level: hoeveel spells, de prijs, en in groen wat je overhoudt of in rood wat je tekortkomt.
- [ ] Daaronder een grijze zin (dit rekent met je geld van nu) en een regel over riding: ongeveer 100 goud, en hoeveel je nog moet sparen.
- [ ] Vallen er teksten over elkaar of worden ze afgekapt? Stuur een screenshot.
- [ ] Zet het vinkje "100 goud apart houden" aan (klikken op de woorden mag ook). De bedragen erboven veranderen meteen. Na `/reload` staat het vinkje nog aan.
- [ ] Log in op een ander character: daar staat het vinkje uit.
- [ ] Leer een spell of verkoop iets met de pagina open: binnen 2 seconden kloppen de bedragen weer.
- [ ] Op je Warlock of Paladin (onder 40): geen vinkje, wel een zin dat je eigen paard gratis is.
- [ ] Klopt er iets niet: typ `/mh trainer check` en stuur een screenshot van de chat.

## 23 dec (paneel Volgende baas in Twinmap) — FOREVER (na de herstart voor de infobalk is er niets extra nodig; anders `/reload`)
Nodig: de addon Twinmap én de Twinmap-app op je tweede scherm.
- [ ] Typ `/mh bosses`. Onder in het venster staat een extra regel: hoe je het paneel in Twinmap toevoegt. Valt er tekst over elkaar? Stuur een screenshot.
- [ ] In de Twinmap-app: Edit layout > Add panel > From your addons > "Next boss" van Midnight Helper Forever. Heten die knoppen echt zo? Zo niet: stuur een foto.
- [ ] Je staat niet in een dungeon: in het paneel staat alleen een korte zin dat je een dungeon in moet gaan.
- [ ] Open `/mh bosses` opnieuw: de extra regel onderin is weg.
- [ ] Ga een dungeon in. Boven in het paneel staat de dungeon, dan de volgende baas, wat hij doet, een tip en (als die er is) een regel voor jouw rol. Daaronder de lijst met bazen.
- [ ] Ga een gevecht in: blijft de tekst op het tweede scherm gewoon staan?
- [ ] Versla een baas. Werkt het paneel daarna bij, vóór het volgende gevecht? Er hoort een vinkje bij hem te staan en bovenaan een nieuwe baas.
- [ ] Kies in `/mh bosses` een andere rol (als je class er meer heeft): de rolregel in het paneel verandert mee.
- [ ] In een dungeon met vleugels (Scarlet Monastery) staat vóór je eerste kill de eerste baas van de Graveyard, ook als je in een andere vleugel bent. Dat weten we. Na je eerste kill hoort het te kloppen.
- [ ] Gaat er iets mis: typ `/mh twinmap` en stuur een screenshot van de chat (het stuk "Panel").

## 23 dec (infobalk van Midnight Helper) — MIDNIGHT én FOREVER (⚠️ nieuw bestand: spel HERSTARTEN)
✅ GEZIEN 23 dec (Rob via Sparring 21-12: `/mh infobar` werkt). Afgevinkt wat dat dekt; de rest blijft open.
- [ ] Na de herstart zie je géén nieuwe balk: hij staat standaard uit.
- [x] Typ `/mh infobar`. Midden boven op je scherm komt een klein balkje met vier plaatjes: level (met procent XP), gear, vrije tasvakjes en goud. Kloppen de getallen? Ziet het er goed uit? Stuur een screenshot.
- [ ] Onder in het balkje loopt een dun lijntje mee met je XP. Op max level zie je geen procent en geen lijntje.
- [ ] Sleep het balkje ergens anders heen. Doe Shift+scrollen erop: het wordt groter of kleiner. Typ `/reload`: plek en grootte zijn hetzelfde.
- [ ] Ga in gevecht: het balkje wordt vaag en je klikt er dwars doorheen. Na het gevecht is het weer gewoon.
- [ ] Typ `/mh settings`, groep "On-screen buttons", kaart "Info bar". Zet Coordinates, Frames per second en Ping aan. Ze komen erbij.
- [ ] Midnight, buiten in de wereld: staan er coördinaten? Typ `/mh infobar why` en stuur een screenshot van de chat. (Dit is nog nooit gemeten.)
- [ ] Ga een dungeon in met Coordinates aan: dat deel valt weg, de rest blijft staan.
- [ ] Zet op dezelfde kaart "Info bar in a fight" op Hide: in een gevecht is de balk weg, daarna komt hij terug.
- [ ] Typ weer `/mh infobar`: de balk is weg.

## 23 dec (tekst in de infobalk + losse rang-knop) — FOREVER (`/reload` is genoeg)
- [ ] Typ `/mh settings`, groep "On-screen buttons", kaart WoW Forever: er staat een schakelaar "Info bar of another addon: the first thing to do now". Hij staat aan.
- [ ] Typ `/mh donow check`. In de chat staat een regel "text in an info bar" met daarachter het eerste punt van "Do this now", of waarom er niets is.
- [ ] Zet de schakelaar uit en typ het nog eens: nu staat er "off". Zet hem weer aan.
- [ ] Typ `/mh ranks button`. Midden boven op je scherm staat 15 seconden een knop. Sleep hem ergens anders heen. Typ het nog eens: hij staat waar je hem neerzette.
- [ ] Ga naar een trainer (zonder extra vensteraddon): alles ziet eruit zoals altijd.
- [ ] Alleen als je DaylightUI of een infobalk hebt: zie je de tekst in de balk? En bij de trainer, na het leren van een nieuwe rang, de losse knop?

## 23 dec (nieuw instellingenvenster) — MIDNIGHT én FOREVER (⚠️ nieuw bestand: spel HERSTARTEN)
✅ GEZIEN 23 dec (Rob via Sparring 21-12: letterlijk *"supertof"*, en de schuifjes werken). Afgevinkt wat dat dekt; de rest blijft open.
- [ ] Midnight: typ `/mh settings`. Er komt een nieuw venster: links groepen met een plaatje, rechts kaarten in twee rijen met schuifjes. Er is één zoekvak. Ziet het er goed uit? Vallen er teksten over elkaar? Stuur een screenshot.
- [ ] Je oude keuzes staan er nog: kijk bij drie dingen die jij zelf hebt aangepast.
- [ ] Klik op een schuifje: het gaat om en er komt een klein pijltje naast. Klik op het pijltje: het staat weer op aanbevolen. Doe het nog eens, maar nu met Ctrl+klik op de regel.
- [ ] Wijs een instelling aan: onderin staat wat hij doet. Klik op een vergrootglas (bijvoorbeeld bij Route arrow): het voorbeeld verschijnt op je scherm.
- [ ] Sleep een schuifbalk (Window & display, tekstgrootte): het getal loopt mee en de grootte verandert als je loslaat.
- [ ] Typ "boss" in het zoekvak. Je ziet alleen wat past. Klik op "Open this group": je komt in die groep. Escape maakt eerst het zoekvak leeg.
- [ ] Klik linksonder op "Set everything to recommended": er komt eerst een vraag. Klik No: er verandert niets.
- [ ] Klik linksboven op "Back to Midnight Helper": het gewone MH-venster komt terug. Zoek daar een instelling en klik erop: het nieuwe venster springt naar die regel en de regel licht op.
- [x] Forever: typ `/mh settings`. Zelfde venster in koperkleur. De eerste groep heet "General" (taal, gear en meldingen samen).
- [ ] Forever: klik in het overzicht op de knop naar de instellingen. Het nieuwe venster gaat open, en "Back to Midnight Helper" brengt je terug naar het overzicht.

## 23 dec (Midnight Helper op het tweede scherm van Twinmap) — FOREVER (⚠️ nieuw bestand: spel HERSTARTEN)
✅ GEZIEN 23 dec (Rob via Sparring 21-12: de feed "Do this now" werkt; hij wil hem groot houden). Afgevinkt wat dat dekt; de rest blijft open.
Nodig: de addon Twinmap én de Twinmap-app op je tweede scherm. In een gevecht verandert er niets op dat scherm; dat hoort zo.
- [ ] Typ in het spel `/mh twinmap`. In de chat staat: "Twinmap: loaded yes; signed up yes". Staat er "no": stuur een screenshot.
- [x] Twinmap-scherm: open het paneel Feeds, klik Choose en kies "Do this now" van Midnight Helper. Je ziet het eerste ding dat je nu kunt doen (bijvoorbeeld een nieuwe spell bij je trainer), met "+2" als er nog twee zijn. Klik je het open, dan staat de rest eronder.
- [ ] Vergelijk met het kleine "Do this now"-venster van MH in het spel: staan dezelfde dingen erin? Staan prijzen er goed (met g, s en c)?
- [ ] Doe één ding van de lijst (leer een spell). Na een paar tellen verandert de tekst op het Twinmap-scherm mee.
- [ ] Ga buiten in een gewone zone staan en typ `/mh goto 50 50`: de MH-pijl wijst naar het midden van de zone. Op de kaart van Twinmap (dezelfde zone) staat daar een teken. Zie je niets: kijk bij de kaart onder Filters of "Route arrow target" aan staat. Stond dat uit? Zeg het.
- [ ] Zet de pijl uit (`/mh clear`): het teken verdwijnt.
- [ ] Zonder Twinmap (zet die addon even uit, `/reload`): MH geeft geen fout en `/mh twinmap` zegt "Twinmap is not loaded".

## 21 dec (Barrow Deeps: dood → ingang in Winterspring + de Fallen Warden) — FOREVER (`/reload` is genoeg)
- [ ] Sta in Winterspring en typ `/mh ghost test barrow`. Het "You died"-venster wijst naar de ingang in Winterspring (49.8,47.2) en zegt erbij: "Or talk to the ghostly Fallen Warden near this entrance: he sends your spirit to the raid's other entrance."
- [ ] Sta op Mount Hyjal en doe hetzelfde: nu de Hyjal-ingang, zonder de Fallen Warden-zin.
- [ ] Sterf je echt in The Barrow Deeps: kom je als geest in Winterspring uit? Staat de Fallen Warden bij de ingang? Werkt praten met hem?

## 21 dec (Winter Veil: Wonderform Operator voor de Horde + Powderfuse Port) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"1 en 2 oke, 3 kan ik nog niet doen"*; 2 = dit blok). Afgevinkt: Horde-Operator en Powderfuse Port; Alliance-regel niet genoemd, blijft open.
- [x] Horde: open de Winter Veil-gids (`/mh winterveil`). Stap 1 zegt nu "… Wonderform Operator in Durotar, by the zeppelin tower outside Orgrimmar …" en de knop Arrow werkt (pijl naar Durotar 50.0,13.5). Staat hij er echt? Zo niet: waar wel?
- [x] Sta je in Riverglades: de pijl van stap 1 wijst naar Powderfuse Port (77.8,56.2), bij de Winter Wondervolt-machine. Klopt de plek? Geeft de Operator daar ook de quest Winter's Presents?
- [ ] Alliance: stap 1 is onveranderd (Stormwind).

## 21 dec (meting: balken leeg na laden op je tweede talentenset) — FOREVER (⚠️ nieuw bestand: spel HERSTARTEN)
Nog geen knop voor spelers. Dit is eerst meten; MH verandert niets aan je balken.
- [x] Typ `/mh barspec`. Eerste regel: "talent set now 1 (…)" of "2 (…)". Staat er "no talent-group API answered", zeg het: dan moet ik een andere weg zoeken.
  ✅ GEZIEN 21 dec 15:01 (Robs screenshot via Sparring 21-12): "talent set now 1 (C_SpecializationInfo.GetActiveSpecGroup), buttons now 25"; set 1 stabiel (25 / 25 / 25), drops 0; set 2 "not seen yet".
- [ ] Ga op je tweede talentenset staan (vanaf level 40, Dual Spec) en speel gewoon: laadscherm, dood, relog. Gaan je balken leeg? Typ dan `/mh barspec` en stuur de regels onder "drops seen" (of een screenshot). Ook als het NIET gebeurt: na een paar keer laden `/mh barspec`, dan weten we dat ook.

## 21 dec (meting: escort-quest en laagwissel) — FOREVER (`/reload` is genoeg)
Nog geen melding voor spelers. Dit is eerst meten.
- [ ] Speel gewoon. Typ af en toe `/mh layer`: onderaan staat "counted since …: SHARD_TRANSFER …, IMMINENT …, CANCELLED …". Zie je ooit IMMINENT boven 0? Zeg het.
- [ ] Doe een escort-quest (of een quest met een timer), het liefst in een drukke zone. Mislukt hij: typ `/mh layer`. Daar staat "quest <nummer> <naam>: x s after a layer move" of "no layer move seen before it". Stuur die regel (of een screenshot).

## 21 dec (elixir-duur bijgewerkt na de Forever-hotfix van 11 dec) — FOREVER (`/reload` is genoeg)
Alleen data: geen code leest deze duur nu, dus je ziet niets veranderen.
- [ ] `/reload` in Forever: geen foutmelding, en het groepsbord (Ready board) toont de elixir-kolom zoals altijd.

## 21 dec (rolknoppen op het kleine kaartje) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"helemaal goed gekeurd :)"*). Afgevinkt wat dat dekt; de rest blijft open.
- [x] Zoek op een baas met rol-tips (bv. `Whitemane`) of target er een in een dungeon: links onderaan het kaartje, naast de knop "Boss guide", staan kleine rolknoppen (bv. Healer en Damage bij een Priest). Het kaartje wordt er niet groter van.
- [x] Klik een andere rol: de rol-regel op het kaartje wisselt meteen, de knop krijgt een goud vlak. Nog eens klikken: weer automatisch.
- [x] Het is dezelfde keuze als in de grote gids en What to press: open daarna What to press of de gids, daar staat dezelfde rol.
- [ ] Een baas zonder rol-tips (bv. Razorclaw): geen knoppen op het kaartje.

## 21 dec (zoeken op een baas = het kleine kaartje) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"krijg inderdaad het kleine kaartje"*). Afgevinkt wat dat dekt; de rest blijft open.
- [x] Zoek in de Forever-zoekbalk op een baas, bv. `Taragaman`, en klik de treffer: een klein los kaartje met alleen Taragaman (met de regel voor jouw rol), niet de grote gids. Ook buiten een dungeon, en het kaartje staat bóven het MH-venster.
- [ ] Klik op het kaartje de knop "Boss guide": de grote gids opent op Ragefire Chasm met Taragaman open; het kaartje gaat weg.
- [ ] Zoek op een dungeon of raid (bv. `Ragefire`) of op een item: dat opent nog steeds de grote gids.
- [ ] Een baas targetten buiten een dungeon geeft nog steeds GEEN kaartje (alleen een zoektreffer doet dat).
- [ ] `/mh bosses check` direct na de zoektreffer: "last decision: search hit: Taragaman the Hungerer (shown anywhere …)".

## 21 dec (rol-tip op het kleine baaskaartje) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"helemaal goed gekeurd :)"*). Afgevinkt wat dat dekt; de rest blijft open.
In een dungeon (of raid) een baas targetten: het kleine kaartje (rechtsboven) komt.
- [x] Onder de Tip staat nu ook één regel voor jouw rol, met de rolnaam ervoor (bv. "Healer: …"). Geen regels voor de andere rollen.
- [ ] Kies in de Boss guide (of What to press) een andere rol en target de baas opnieuw: de regel op het kaartje wisselt mee.
- [ ] Een baas zonder rol-tips (bv. Razorclaw in Shadowfang Keep): het kaartje is zoals vroeger.
- [ ] In een raid: ook daar komt het kaartje met je rol-regel (offline getest; in het spel nog niet).
- [ ] `/mh bosses check`: regel "small boss card role line: healer — …" zegt welke rol het kaartje toonde en waarom.

## 21 dec (rol-tips portie 12: de raids Onyxia, Barrow Deeps, Hyjal Summit) — FOREVER (`/reload` is genoeg)
Open `/mh bosses`, onder **Raids**. Zelfde werking als bij de dungeons.
- [ ] Rolknoppen staan er ook bij de raids; een open baaskaartje toont de regel voor jouw rol.
- [ ] Minder tips dan bij de dungeons: de meeste raid-tips hadden maar één bron en bleven eruit. O.a. Ancient of Decay, Anara Chillwind en Nythus hebben er wel; Kathris niet.
- [ ] Namen komen uit jouw spel, geen "?" (bv. Ancient of Decay: "Swap tanks on Rotting Breath …").
- [ ] Well of Sorrow: de Tip zegt nu "It is a damage race against an enrage." (geen "about 4 minutes" meer: Blizzard-hotfix 16 dec maakte de enrage later).

## 21 dec (rol-tips portie 11: Stratholme) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies **Stratholme** (tabs Main Gate / Service Gate). Zelfde werking als bij portie 2.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Namen komen uit jouw spel, geen "?" (bv. Hearthsinger Forresten: "Dispel his Enchanting Lullaby at once …").
- [ ] Postmaster Malown: "Fears one player at a time and curses players." (eerst: de hele groep). Maleki: "Traps a player in a block of ice that cannot be dispelled; if that is the tank, …" (eerst: altijd de tank).
- [ ] Skul, Crimson Hammersmith, Stonespine en Black Guard Swordsmith hebben geen rol-tips (geen zekere bron).

## 21 dec (rol-tips portie 10: Shaper's Terrace, Scholomance) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies **Shaper's Terrace** of **Scholomance**. Zelfde werking als bij portie 2.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Namen komen uit jouw spel, geen "?" (bv. Darkmaster Gandling: "Remove his Curse of the Darkmaster quickly."; Vectus: "If Marduk Blackpool joins, kill Vectus first …").
- [ ] Vitrix: de Tip zegt nu "Ranged players and the healer stay more than 10 yards from the tank; melee may stay in, …" (eerst moest iedereen behalve de tank weg; 5 bronnen zeggen dat melee mag blijven).

## 21 dec (rol-tips portie 9: Blackrock Spire, Blackmaw Hold) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies **Blackrock Spire** (tabs Lower / Upper) of **Blackmaw Hold**. Zelfde werking als bij portie 2.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Namen komen uit jouw spel, geen "?" (bv. Mother Smolderweb: "Cure Mother's Milk, except on a player who needs it for the quest."; Rend: "… a second tank picks up Warchief Rend Blackhand …").
- [ ] Blackmaw: de nummers lopen daar anders dan de lijst. Controle: Varrox (stuk verderop) heeft tank- en healer-tips over pools en een explosie.
- [ ] Varrox: de Tip zegt nu "The pulled player must walk to him; once free, move away from the group; …" (eerst stond er dat hij meteen wegrent; DB2 + 4 bronnen: hij wordt naar de baas getrokken).

## 21 dec (rol-tips portie 8: Dire Maul) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies **Dire Maul** (tabs East / North / West). Zelfde werking als bij portie 2.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Namen komen uit jouw spel, geen "?" (bv. Captain Kromcrush: "… Mortal Cleave lowers the healing …"; Cho'Rush: "… holds him away from King Gordok …").
- [ ] Sommige bazen missen een rol met opzet (bronnen oneens, of de tip zei hetzelfde als de Tip): o.a. Hydrospawn healer, Zevrim tank, Tendris healer, Kalendris tank.

## 21 dec (rol-tips portie 7: Blackrock Depths) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies **Blackrock Depths**. Zelfde werking als bij portie 2.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Namen komen uit jouw spel, geen "?" (bv. Emperor Dagran Thaurissan: "During Avatar of Flame he is immune to magic …"; Princess Moira: "… Keep her apart from Emperor Dagran Thaurissan …").
- [ ] De Emperor: de regel zegt nu "… fire on his blows, a stun, and now and then …" ("a stun on the tank" weg: wie de stun krijgt, is betwist).
- [ ] Met opzet geen rol-tips: Ring of Law, Ribbly Screwspigot. Een paar bazen missen een rol omdat de tip hetzelfde zei als de Tip.

## 21 dec (rol-tips portie 6: Maraudon, Alcaz Prison, Sunken Temple) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies een van deze drie. Zelfde werking als bij portie 2.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Maraudon heeft wings (tabs): kijk bij Tinkerer Gizlock (paarse kant) dat zijn tips over bommen gaan ("Hunters: keep your pet back …"), en bij Lord Vyletongue over de doodvolgorde. (De nummers in Maraudon lopen anders dan de lijst; dit is de controle dat de tips bij de goede baas staan.)
- [ ] Blazeroar (Alcaz): de regel zegt nu "… she turns into a dragon …" (zonder kleur: de bronnen zeggen rood of zwart).
- [ ] Noxxion heeft geen damage-tip (die zei hetzelfde als de Tip). Ook Katerina heeft alleen een healer-tip.

## 21 dec (rol-tips portie 5: Krol'dok Stronghold, Uldaman, Zul'Farrak) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies een van deze drie. Zelfde werking als bij portie 2.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Namen komen uit jouw spel, geen "?" (bv. Overseer Mugg: "Save your defensive cooldowns for his last weapon set, Set of Mauls."; Sergeant Bly: "… and Sergeant Bly last.").
- [ ] Helpers die geen baas zijn staan er als gewoon woord ("the shield dwarf", "the wolf"), niet met hun naam.
- [ ] Met opzet weggelaten (bronnen oneens): o.a. Kroog healer, Revelosh damage. Sandarr Dunereaver heeft geen rol-tips.

## 21 dec (rol-tips portie 4: Razorfen Kraul, The Drowned City, Razorfen Downs) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies een van deze drie. Zelfde werking als bij portie 2.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Namen komen uit jouw spel, geen "?" (bv. Zul'Alai: "Save a defensive cooldown for Undying Oath …"). Sommige tips zeggen met opzet een gewoon woord ("his lightning spell"), omdat het precieze spell-id niet zeker was.
- [ ] Blind Hunter: de regel over de vleermuizen zegt nu "… he and the bats silence casters close by." (eerst alleen de vleermuizen). Blind Hunter heeft geen rol-tips (ze zeiden hetzelfde als de Tip).
- [ ] Met opzet weggelaten (bronnen oneens): o.a. Roogug healer, Aggem healer, Umbra damage. Braxton heeft geen rol-tips.

## 21 dec (rol-tips portie 3: Blackfathom Deeps, Excavation Site, City of Dalaran, Gnomeregan) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies een van deze vier. Zelfde werking als bij portie 2.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Namen komen uit jouw spel, geen "?" (bv. Lady Sarevess: "Face her away from the group: her Forked Lightning …").
- [ ] Met opzet weggelaten (bronnen oneens): o.a. Gelihast tank, Aku'mai damage, Highland Horror healer, Arcane Anomaly damage, Mana Devourer damage. Arcane Anomaly, Grubbis en Viscous Fallout hebben geen rol-tips.
- [ ] Old Serra'kis: de regel zegt nu alleen "The whole fight is under water." ("No special moves" is weg: de bronnen zijn het 2 tegen 2 oneens).

## 21 dec (rol-tips portie 1: Ragefire Chasm, Hall of Thanes, Ruins of Lordaeron, Wailing Caverns) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies een van deze vier. Zelfde werking als bij portie 2 hieronder.
- [x] Rolknoppen staan er; een open baaskaartje toont de regel voor jouw rol, de andere rollen onder "Tips for the other roles".
- [ ] Namen komen uit jouw spel, geen "?" (bv. Jergosh: "Interrupt his Immolate …"; Viktor the Vile: "… five waves come before Viktor the Vile himself").
- [ ] Met opzet weggelaten (bronnen oneens): o.a. Plunder tank (de charge), Faldrim damage, Kresh tank, Deviate Faerie Dragon healer. Lordaeron Captain en Deviate Faerie Dragon hebben geen rol-tips.

## 21 dec (rol-tips portie 2: Deadmines, Shadowfang Keep, Stockade) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies **The Deadmines**, **Shadowfang Keep** of **The Stockade**. Nu staan de rolknoppen ook bij deze drie.
- [x] Open een baaskaartje: onder de Tip staat een regel voor jouw rol (goud streepje), en "Tips for the other roles" met de rest. Klik een andere rolknop: de bovenste regel wisselt mee.
- [ ] Spell- en baasnamen in de tips zijn die van jouw spel, geen "?" (bv. Gilnid: "While Molten Metal is on you …"; Captain Greenskin: "Cure Poisoned Harpoon on the tank …"; Arugal: "Don't attack an ally under Arugal's Curse …").
- [ ] Sommige rollen ontbreken met opzet (de bronnen waren het niet eens): o.a. VanCleef damage (de stun-truc), Miner Johnson damage, Gilnid damage, Nandos healer, Deathsworn Captain tank. Razorclaw en Bruegal hebben geen rol-tips.
- [ ] Arugal: de regel over de worgen-vloek zegt nu "Turns a player into a worgen …" (zonder "often the tank"; de bronnen zeggen een willekeurige speler).

## 21 dec (naam-veiligheid voor Forever 1.60.2) — MIDNIGHT + FOREVER (`/reload` is genoeg)
Onzichtbare reparatie: niets ziet er anders uit. Alleen nakijken dat er niets kapot ging.
- [ ] Forever: `/mh charkey` werkt zoals altijd (per module een sleutel). Geen foutmelding na een `/reload`.
- [ ] Forever: je hengel-uitrusting, "tool tip gezien" en de ranks zijn er nog (zelfde character, geen data kwijt).
- [ ] Midnight: het alts-overzicht en de valuta per character tonen je huidige character met zijn naam, zoals altijd.
- [ ] Midnight: de Great Vault-herinnering noemt je character bij naam als de vault klaar staat.

## 21 dec (Boss guide: zelf je rol kiezen) — FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"alles ziet er supergoed uit. Netjes gaat alles van tank naar ... damage als we knopjes drukken"*). Afgevinkt wat dat dekt; de rest blijft open.
Open `/mh bosses` en kies **Scarlet Monastery** (de enige dungeon met rol-tips). Neem een class met 2 of 3 rollen (bv. Priest, Paladin, Druid, Shaman, Warrior).
- [x] Rechts op de regel met de dungeonnaam staan knoppen met de rolnamen van jouw spel (bv. "Healer" en "Damage" bij een Priest; een Warrior ziet "Tank" en "Damage"). De rol die nu getoond wordt, is de lichte knop.
- [x] Klik een andere rol: bovenaan elk open baaskaartje staat nu de tip voor die rol. De knop krijgt ook een goud vlak (= door jou gekozen).
- [ ] Klik dezelfde knop nog eens: het goud verdwijnt, de gids kiest weer zelf (je groepsrol, anders je talenten).
- [ ] Eén keuze voor allebei: kies in de gids "Damage" als Priest, open **What to press**: daar staat Shadow gekozen. Klik daar een andere rol (bv. Holy): de gids toont meteen de Healer-tip.
- [ ] Muis op een rolknop: uitleg (klik = deze rol; nu getoond omdat jij hem koos / vanzelf).
- [ ] Een dungeon zonder rol-tips (bv. Shadowfang Keep): geen rolknoppen.
- [ ] Een class met één rol (Mage, Rogue, Hunter, Warlock): geen rolknoppen.
- [ ] Quiet helpers, de rolknoppen van What to press uit: ook in de gids weg.
- [ ] `/mh bosses check`: regel "role tips follow: … — <reden>" (bv. "your button in the boss guide", "your button in What to press", "group role", "healer direction") en "role buttons in the guide: …".
- [ ] Na een `/reload` is je keuze er nog (per character).

## 20 dec (Boss guide v2: tab per wing, kaartjes open/dicht) — FOREVER (`/reload` is genoeg)
Open `/mh bosses` en kies **Scarlet Monastery**.
✅ GEZIEN 20 dec (Rob via Sparring 20-12, letterlijk: *"ziet er tot nu toe goed uit"*; screenshot: Graveyard-tab, Vishas
open, rest dicht, 3D-paneel bij muis-over op Azshir). Afgevinkt: tabs, kaartjes, 3D-paneel. Open: klik-gedrag, target in een
andere wing, dungeon zonder wings, zoeken, rol-tips.
- [x] Onder de naam "Scarlet Monastery 30-46" een rij knoppen: Graveyard, Library, Armory, Cathedral. Eén is gemarkeerd. Klik een andere: alleen de bazen van die wing staan er; geen lange rol meer.
- [x] Elke baas is een kaartje (licht vlak met een goud streepje links). Een min-teken = open, een plus-teken = dicht. Open staat: de baas die je target, of (als je niemand target) de eerste baas van de wing.
- [ ] Klik op de naam van een baas: het kaartje klapt open of dicht. Een kaartje dat je zelf dichtklapte, blijft dicht.
- [ ] Target een baas in een andere wing (in de dungeon): de gids springt naar die wing en zet zijn kaartje open.
- [x] Muis op een baasnaam: het 3D-plaatje naast de gids komt nog. (Een plaatje ín het kaartje kan niet netjes: Forever heeft geen portret-gegevens van deze bazen, en een 3D-model in een schuiflijst tekent buiten de lijst.)
- [ ] Een dungeon zonder wings (bv. Shadowfang Keep): geen knoppenrij, wel kaartjes.
- [ ] Zoeken in de zoekbalk op een baas of item: de gids opent op de goede wing, met dat kaartje open.
**Rol-tips (proef: alleen Scarlet Monastery)**
✅ GEZIEN 20 dec (Rob via Sparring 20-12, letterlijk: *"het ziet er goed uit, maar ik wil het graag ook dynamisch kunnen
veranderen van rol, bij what 2 press kan ik al de rol kiezen."*). Afgevinkt: rol-regel en "andere rollen". Open: namen op
een andere client. Rolkeuze in de gids = klus voor 21 dec (IDEEEN).
- [x] Open een kaartje: onder de Tip staat een regel voor JOUW rol, met een goud streepje, bv. "Healer: …". De rol komt uit je groepsrol, anders uit je talentrichting (tank / healer / damage).
- [x] Daaronder "Tips for the other roles" met een plus-teken. Klik: de andere twee rollen verschijnen, kleiner. Nog eens klikken: weg.
- [ ] Spell- en baasnamen in de tips zijn die van jouw spel (bv. bij Whitemane: "Holy Smite hits the tank hard …"; op een Duitse client de Duitse naam).
- [ ] Bij sommige bazen ontbreekt een rol met opzet (de bronnen waren het niet eens): Vishas (tank), Ironspine (tank), Thalnos (tank, damage), Doan (damage).
- [ ] Andere dungeons hebben nog geen rol-tips (eerst jouw oordeel over deze proef).

## 20 dec (schakelaar: schadecijfers boven vijanden) — MIDNIGHT + FOREVER (`/reload` is genoeg)
✅ GEZIEN 21 dec in Forever (Rob via Sparring 21-12, letterlijk: *"1 en 2 oke, 3 kan ik nog niet doen"*; 1 = de schakelaar aan/uit, `/mh camera` alle vijf 0, geen MIXED). Midnight en de gevecht-regel niet genoemd: blijven open.
- [ ] Midnight: Settings, schakelaar **Damage numbers over enemies**. Hij staat zoals het spel nu staat (bij jou in Midnight: uit, want je Config.wtf had al 0). Zet hem aan: sla een vijand, de cijfers vliegen weer. Uit: weg. Geen `/reload` nodig.
- [x] Forever: Quiet helpers, dezelfde schakelaar (naast Camera further away). Zelfde test. Zoekbalk: `damage numbers` of `fct` vindt hem.
- [ ] In een gevecht klikken: er verandert pas iets als het gevecht voorbij is.
- [x] Typ `/mh camera`: een tweede regel "damage numbers over enemies: on/off. CombatDamage=…, CombatHealing=…, …". Staat er bij een naam "unknown", dan kent jouw spel die instelling niet (MH raakt hem dan ook niet aan).
  ✅ GEZIEN 21 dec in Forever (Robs screenshot via Sparring 21-12): "off", CombatDamage=0, CombatHealing=0, de andere drie =1.
- [x] (nieuw 21 dec) Forever: typ `/mh camera`. Bij jou staat nu achter "off": "(MIXED: … one click on the switch sets all five the same)". Klik de schakelaar één keer aan en weer uit: daarna `/mh camera` = alle vijf 0 en geen "MIXED" meer.

## 20 dec (slaapzak klaar: regel in Do this now) — FOREVER (`/reload` is genoeg)
Voor een character onder level 60 dat de Cozy Sleeping Bag in zijn tassen heeft.
✅ GEZIEN 21 dec (Rob via Sparring 21-12, letterlijk: *"slaapzak werkt ook goed, de melding dus die is ook klaar"*; eerder die dag `/mh camp` met de reden "Well-Rested 3 stacks"). Afgevinkt: de melding en `/mh camp`; de rest blijft open.
- [x] Is de slaapzak klaar (geen cooldown) en heb je geen Well-Rested op je? Dan zegt "Do this now": "Your sleeping bag's Well-Rested is gone (the bag's own XP buff, not the rested XP from an inn). Your Cozy Sleeping Bag is ready again: unroll it and lie in it for 3 minutes for +3% experience."
- [ ] Rol hem uit: de regel wordt "You are at a sleeping bag: lie down in it …". Na het slapen (Well-Rested op je) is de regel weg. Het komt pas terug als de buff weg is én het uur cooldown voorbij is.
- [ ] In een dungeon, in een gevecht of op level 60 komt de regel niet.
- [x] Typ `/mh camp`: de regel "sleeping bag reminder: … — <reden>" zegt waarom hij wel of niet komt (bv. "bag on cooldown, 42 min left" of "you still have Well-Rested (3)").
- [ ] Duitse/Franse/Spaanse/Portugese/Russische client: de buff- en itemnaam van jouw spel.

## 20 dec (kerst: winterjasje en aftellen naar oud en nieuw) — MIDNIGHT + FOREVER (HERSTART nodig: nieuw bestand)
Nieuw bestand WinterTheme.lua en nieuwe plaatjes: **het spel helemaal herstarten**, een `/reload` is niet genoeg.
⚠️ Ronde 2 (20 dec, na Robs eerste test: hulst onzichtbaar, muts niet te zien, sneeuw over de letters): weer een nieuw
plaatje (de losse muts) = **weer herstarten**.
🔁 Ronde 3 (20 dec, Rob: *"ik vind de muts mooi maar staat net te ver af, verder hoort de hulst in de schermen, toch ? en
de wat is nieuw heeft niets"*): `/reload` is genoeg (geen nieuwe bestanden).
✅ GEZIEN 20 dec (Rob via Sparring 20-12): Forever ronde 3, letterlijk *"Nee, is goed zo."* (screenshot Class quests met
hulst, effen lijn en sneeuw); Midnight, letterlijk *"midnight had ik bekeken en daar stond de hulst ook goed"*. Afgevinkt:
wat hij zag. Open: "What's new" 5.21.1, kleine vensters, QuickBar-muts, sneeuw op de Midnight-tabs, /mh xmas regel 2,
klokje, schakelaars en 31 dec. ⚠️ Sinds 28 dec is de versiering weg: de open punten over muts, hulst en sneeuw kunnen pas weer vanaf 15 december.
- [x] Minimapknop: de muts zit nu óp het logo, linksboven, niet meer los ernaast.
- [x] Hulst in ÁLLE grotere MH-vensters, ook "What's new" (de changelog), Boss guide, Winter Veil, Settings en de andere vensters. De hoeken zijn ~1,5x groter en zitten duidelijk in de hoeken. Knoppen (ook de X) en kaarten liggen erbovenop.
- [ ] Kleine vensters (meldingen, het nieuwjaarsklokje) krijgen géén hulst.
- [x] Het stippellint is weg: nu een dunne effen lijn langs de rand (Midnight goud, Forever koper).
- [ ] "What's new": bovenaan staat 5.21.1 met twee regels over het winterjasje en het aftellen.
- [x] Minimapknop van MH: het gewone logo (schild met MH) met een grote rode kerstmuts schuin over de rand linksboven.
- [ ] Midnight: het logo linksboven in het hoofdvenster heeft dezelfde muts. Ook de MH-knop op de QuickBar (als je die gebruikt).
- [x] Forever: het overzicht (`/mh`) heeft hulst in de vier hoeken, grotendeels BUITEN het venster, en een koperkleurig lint óp de rand. De titel "MIDNIGHT HELPER" en de X-knop blijven vrij.
- [x] Midnight: hetzelfde rond het hoofdvenster, met goud lint.
- [x] (Forever gezien; Midnight-tabs niet apart genoemd) Sneeuw: een dun randje bovenop de knoppen (Forever: tabs rechts, "What is what", "Camping"; Midnight: de tabs links). Het raakt de letters niet meer.
- [ ] Typ `/mh xmas`: 4 regels. Regel 2 zegt nu wat er ECHT getekend wordt: "hats: minimap button (drawn) …; holly windows: … (drawn)".
- [x] (ronde 1, Rob 20 dec via Sparring: werkt) `/mh xmas test`, "Happy New Year!" + uitleg-tooltip.
- [ ] Typ `/mh xmas test`: bovenaan in beeld een klokje "New Year in 0:10" dat aftelt. Bij 0:00: drie keer vuurwerk en "Happy New Year!" (15 seconden). Daarna weg. In een gevecht wacht het tot het gevecht voorbij is.
- [ ] Het klokje: slepen kan, Shift + scrollen maakt het groter of kleiner, rechtsklik = weg.
- [ ] Zet in Settings (Midnight) of Quiet helpers (Forever) **Winter look** uit: muts, hulst en sneeuw zijn meteen weg. Weer aan: terug. Ook **New Year countdown** staat daar.
- [ ] Op 31 december vanaf 22:00 (klok van je pc) komt het klokje vanzelf; om 0:00 vuurwerk. (Het winterjasje stopt sinds 28 dec al na 26 december.)

## 20 dec (Boss guide: nieuwe opmaak) — FOREVER (`/reload` is genoeg)
Open `/mh bosses` en kies **Scarlet Monastery** (daarna een paar andere, ook een raid).
✅ GEZIEN 20 dec (Rob via Sparring 20-12, na een /reload in Forever, letterlijk: *"Dit ziet er veel beter uit, maar kan
beter 🙂 maar dat doen we na de release"*). Afgevinkt: de opmaak (punt 1-4). Open gelaten, niet apart genoemd: tooltip en
shift-klik op een item, 3D-plaatje en zoeken, andere talen.
- [x] Links: de gekozen dungeon heeft een goud vlak. De andere knoppen zijn gewoon klikbaar. Geen grijze vierkantjes meer tussen de kolommen of rechts; wel een dun streepje als schuifbalk, alleen als er iets te schuiven valt.
- [x] Rechts staat de tekst in een kaart onder de naam "Scarlet Monastery 30-46". Scroll naar beneden: de tekst verdwijnt netjes onder de rand van de kaart (met een zachte vervaging), niet half achter de naam.
- [x] Per wing een grote kop (Graveyard, Library, Armory, Cathedral) met een lijn eronder. Tussen de bazen zit ruimte.
- [x] Per baas: de naam in goud; daaronder wat hij doet met bolletjes ervoor; de Tip met een goud streepje links. Bij Whitemane staat "Do not kill Whitemane…" in oranje met een "!" ervoor.
- [ ] De buit staat nu ONDER de baas die hem laat vallen, onder "Worth knowing": regel 1 = item + voor wie, regel 2 kleiner en grijs = de stats. Muis op een item: de tooltip van het spel. Shift-klik: link in de chat.
- [ ] Muis op een baasnaam: het 3D-plaatje verschijnt nog. Een baas of item zoeken in de zoekbalk springt nog naar die baas of dat item.
- [ ] Op een Duitse/Franse/… client: dezelfde opmaak (teksten zijn niet veranderd).

## 20 dec (`/mh winterveil` opent op de kaart) — MIDNIGHT (`/reload` is genoeg)
- [x] ✅ GETEST 20 dec (Rob via Sparring 20-12: *"midnight versie goed gekeurd :)"*). Typ `/mh winterveil`. Het Codex opent op Weekly loop en springt meteen naar de kaart "Feast of Winter Veil 2026". Je hoeft niet meer te scrollen.
- [ ] Ter vergelijking: typ `winterveil` in de zoekbalk en klik op de kaart. Ook dan staat de kaart meteen bovenaan in beeld.

## 19 dec (zoekbalk: spelerswoorden voor elk venster) — FOREVER + MIDNIGHT (`/reload` is genoeg)
Typ in de zoekbalk van het Forever-venster (en daarna in Midnight) en kijk of het juiste venster bovenaan staat; klik opent het.
- [ ] `twinks` of `characters` → Your characters (/mh alts).
- [ ] `whatsnew` → New in this version (/mh new).
- [ ] `rotation` → het order-paneel of How you play.
- [ ] `keybinds` → My keys; `framerate` → de fps-uitleg; `bugreport` → Report.
- [ ] `rarespawn` → het rare-venster; `clickcast` → Click heal.

## 19 dec (Winter Veil vindbaar: klik en zoekbalk) — FOREVER + MIDNIGHT (`/reload` is genoeg)
- [ ] Forever, startpagina (Home) onder "This week in Forever": de Winter Veil-regels staan in linkkleur. Klik erop: het Winter Veil-venster opent.
- [ ] Forever-overzicht, kaart "This week" (op Now en op de week-pagina): onder de tekst een knop **Open the Winter Veil guide**. Klik: het venster opent.
- [ ] Forever-zoekbalk: typ `winter veil`, `winterveil`, `greatfather`, `smokywood` of `greench`. Bovenaan staat "Feast of Winter Veil"; klik: het venster opent. Op een Duitse/Franse/… client werkt ook het woord uit jouw spel (bv. `altvater`, `kokelwälder`).
- [x] ✅ GETEST 20 dec (Rob via Sparring 20-12: *"ja ik vind beide"* op `winterveil`/`greench`; *"midnight versie goed gekeurd :)"*). Midnight-zoekbalk: typ `winter veil` of `winterveil`. De Codex-kaart "Feast of Winter Veil 2026" komt; klik: het Codex opent op die kaart.

## 19 dec (rare-venster: Target-knop zonder fout) — FOREVER (`/reload` is genoeg)
- [x] ✅ GETEST 19 dec (Rob via Sparring 19-12: geen foutmelding, en op "werd hij echt je target? Zag je zijn portret bovenaan je scherm?" letterlijk *"ja"*). Bij de volgende rare: klik in het rare-venster op **Target** (rode knop links onder). Je target de rare, en er komt GEEN BugSack-fout "tried to call the protected function TargetUnit()". De knop ziet er nu anders uit: rood vlak met witte rand, zonder de gewone Blizzard-knoprand.
- [x] (niet nodig: het werkte) Werkt het niet: typ `/mh rares why` en stuur de regels "Target button" en "Target button holds: type=… unit=…" mee.

## 19 dec (Winter Veil: uitleg en beloningen) — FOREVER + MIDNIGHT (`/reload` is genoeg)
- [ ] Forever, `/mh winterveil`: bovenaan in het venster (in goud) 3 zinnen wat het feest is: 15 december tot 2 januari, Greatfather Winter in Ironforge en Orgrimmar, cadeaus onder de boom op 25 december. Daaronder de stappen. Past alles, en kun je scrollen tot de laatste stap?
- [ ] Bij de stappen staat nu de beloning: Treats → Smokywood Pastures Gift Pack; Greench-reeks → de laatste quest geeft een Smokywood Pastures Special Gift; Metzen → 5 Preserved Holly. Hero of the Day zegt nu "for a master cook" (niet meer "Cooking 300"). Cadeaus: ook "A Winter Veil Gift" (nieuw in Forever, inhoud onbekend). Klopt wat je krijgt?
- [x] ✅ GETEST 20 dec (Rob via Sparring 20-12: *"midnight versie goed gekeurd :)"*). Midnight, `/mh winterveil` (opent het Codex): de Winter Veil-kaart begint nu met "What is it." Op een niet-Engelse/niet-Nederlandse client is de kaart nog Engels (zo was hij al).

## 19 dec (hoofdletter in de route) — FOREVER (`/reload` is genoeg)
- [ ] Laat de pijl een route lopen met een vlucht of boot (bv. `/mh winterveil go 2` als Horde). De pijlregel begint nu met een hoofdletter: "The flight master: fly to …" (was "the flight master"). In het routevenster: "1. The flight master in The Barrens: …".
- [ ] In een zin midden in een regel blijft het klein, bv. in het chatbericht "Way to …: first the boat to …". Klopt dat?
- [ ] Op een Franse, Duitse, Spaanse, Portugese of Russische client: ook daar een hoofdletter (ook met accent of Cyrillisch).

## 19 dec (class-tuning 15 dec: Riptide, Power Infusion, Soul Warding) — FOREVER (`/reload` is genoeg)
- [ ] Resto Shaman op 40+: `/mh play`, regel op level 40 zegt nu dat Riptide meteen heelt, Chain Heal erop 50% meer heelt en de cooldown 8 seconden is. Klopt de tooltip van Riptide in je spellbook daarmee (8 sec)?
- [ ] Priest: `/mh play`, Power Infusion "on a caster: you always get it too", en Soul Warding "costs 60% less mana". Zet je Power Infusion op een ander: krijg jij de buff ook?

## 19 dec (dungeongids: wachtlijst 9 en 12-15) — FOREVER (`/reload` is genoeg)
Bazengids (`/mh bosses`, of target een baas in de dungeon).
- [ ] **Razorfen Kraul**, Agathelos: de tweede regel zegt nu dat hij af en toe een speler neerslaat alsof die dood is, en de tip zegt "Healer and ranged stand apart from him: his rampage stuns everyone close." Klopt dat met het gevecht?
- [ ] **Scarlet Monastery Library**, Arcanist Doan: nieuwe regel over de Alliance-quest Past Due en het boek (dropt hij het, of ligt het op de tafel rechts?). Kijk waar jij het boek vindt en zeg het, dan maken we de regel precies.
- [x] ✅ GETEST 20 dec (Rob via Sparring 20-12: screenshot Boss guide, de regel staat er). **Scarlet Monastery Cathedral**, Whitemane: nieuwe regel "Do not kill Whitemane before she raises Mograine, or his loot is lost."
- [x] ✅ GETEST 20 dec (Rob via Sparring 20-12: screenshot Boss guide, "that also slows you" staat er). **Scarlet Monastery Armory**, buitlijst van Herod: de bijl (Ravager) zegt nu ook "that also slows you".
- [ ] **Maraudon**, buitlijst: nieuw bij Tinkerer Gizlock (paarse kant): een zwaard voor caster/healer (+60 spell power).
- [ ] Op een Duitse, Franse, Spaanse, Portugese of Russische client: dezelfde regels in die taal; de questnaam is die van jouw spel (Duits "Überfällig").

## 19 dec (Camping en gratis Apprentice Riding, na Blizzards hotfix van 17 en 18 dec) — FOREVER (`/reload` is genoeg)
- [x] ✅ GETEST 20 dec (Rob via Sparring 20-12: *"forever 1 goed"*). Camping: typ `/mh play`. Het venster "How you play" opent; zoek het stuk **Camping**. De regel **Clashes** zegt nu: zolang je de class-buff hebt, geeft die kampbuff niets, maar hij blijft staan en werkt weer als de class-buff weg is. Bij **Camp Chair** staat nu "Moonkin Aura and Leader of the Pack". Klopt dat met wat je ziet als een druid je buffs geeft? (De kampbuff hoort te blijven staan.)
- [ ] Paladin op 40 mét Warhorse maar zonder riding: "Do this now" noemt nu Lord Grayson Shadowbreaker in Stormwind of Danitha Morr in Bandarion Keep (gratis), niet meer "about 100 gold". Werkt het echt gratis bij die NPC?
- [ ] (later op 19 dec) "Wat is wat" → Riding: noemt nu ook dat Grayson/Danitha (paladin) en Zevrost/Ursula Deline (warlock) Apprentice Riding gratis geven. En de tip "Save gold for riding" (New choices / Five things) voor een paladin noemt geen 100 goud meer.
- [ ] Warlock op 40: "Do this now" (Felsteed-regel) en in `/mh play` de regel op level 40 noemen nu ook Zevrost in Orgrimmar of Ursula Deline in Stormwind (gratis).
- [ ] Op een Duitse, Franse, Spaanse, Portugese of Russische client: dezelfde regels in die taal, met de namen van jouw spel (bv. Duits "Rudelführer").

## 18 dec (Winter Veil-kaart in de Codex) — MIDNIGHT/RETAIL (`/reload` is genoeg)
- [x] ✅ GETEST 20 dec (Rob via Sparring 20-12: *"midnight versie goed gekeurd :)"*). `/mh winterveil` op Midnight: de Codex opent op "Weekly loop" en er staat een regel dat de kaart er is. Staat de kaart "Feast of Winter Veil 2026 (15 Dec - 2 Jan)" in de lijst?
- [x] ✅ GETEST 20 dec (Rob via Sparring 20-12 testte `winterveil` en `greench`: *"ja ik vind beide"*; "kerst" en "throw bow" niet apart getest). Zoek in NavSearch op "winter veil", "kerst", "greench" of "throw bow": vindt hij de kaart?
- [ ] Klopt de tekst met wat je ziet? Let vooral op: Greench-plek (Growless Cave, Hillsbrad Foothills), de verkopers Holly Twinklebright en Jolli Maxiboom, en of het Throw Bow-cadeau er op 25 dec is. Wijkt iets af: zeg het, dan gaat de tekst eruit of wordt hij aangepast.
- [ ] Na 9 januari is de kaart weg (controle: zet de datum van je pc op 10 jan en `/reload`).

## 18 dec (Winter Veil-gids) — FOREVER (`/reload` is genoeg)
- [ ] `/mh winterveil why`: eerste regel zegt "Winter Veil on: true" en WAAROM (calendar of window). Noteer de titel en eventID die erbij staat (nodig voor de aan/uit-regel).
- [ ] `/mh winterveil`: het VENSTER opent met de 8 stappen en per stap een knop Pijl; grijs = later; sleep, sluit met Esc, Shift+scroll maakt het groter/kleiner. Ziet het er normaal uit (Forever-stijl, tekst past, geen overlap)?
- [ ] Knop Pijl bij stap 2 (of `/mh winterveil go 2`): pijl wijst naar Wulmort (Alliance) of Kaymard (Horde); in de hoofdstad zelf kiest hij de pin op je eigen kaart. Staat de NPC er echt? Meld afwijkingen groter dan een paar stappen.
- [ ] `/mh winterveil go 5`: Strange Snowman in Alterac Mountains (35.4, 72.5).
- [ ] `/mh winterveil go 6`: Metzen. Waar staat hij echt (Searing Gorge, Tanaris of allebei)? (19 dec: stap 6 zegt nu "He is listed in Searing Gorge and in Tanaris: go to the nearest one first." Let op: de pijl kiest Searing Gorge, behalve als je al in Tanaris bent.)
- [ ] Startpagina (Home): banner "Feast of Winter Veil is on" + max. 3 stappen onder "This week".
- [ ] Meten: uur cadeaus op 25-12 (pas weer in 2027; op 25 dec 2026 lagen ze er al in de ochtend, zie het Winter Veil-rapport), wie quest 99145 geeft + inhoud item 286210, Khole-plek in Stormwind, Wonderform Operator voor Horde.
- [ ] (19 dec, nieuw) Op een Duitse, Franse, Spaanse, Portugese of Russische client: `/mh winterveil` toont de stappen in die taal, met de namen zoals jouw spel ze toont (bv. Duits "Altvater Winter", "Winterhauchfest"). Past de tekst in het venster? Een Italiaanse client ziet Engels (Forever heeft geen Italiaans).

## 17 dec (disenchant: set-items en looks bewaren) — FOREVER (`/reload` is genoeg)

Op een character met Enchanting. Rob: *"testen hieran wordt pas later :)"*.
- [ ] Zet een groen of blauw item dat gedisenchant kan worden in een **equipment set** (Character → Equipment Manager),
  doe het uit en leg het in je tas. Hover erover: onder "Disenchantable" staat nu grijs "MH keeps it: Equipment Sets:
  <naam>. The Disenchant button and Ctrl+Shift+click skip it." Ctrl+Shift+klik doet niets (geen paars vlak).
- [ ] Knop "Disenchant next" aan (`/mh disenchant next on`): hij slaat dat item over. Hover over de knop: een grijze regel
  "1 item(s) kept: …".
- [ ] Typ `/mh disenchant`. De laatste regel telt: hoeveel "yes" items in een set zitten, en hoe de looks staan. Staan
  ze allemaal bij **"no look data"**, dan geeft Forever gear geen look en slaat MH op looks niets over. Stuur die regel
  naar ons, dan weten we het.
- [ ] Heb je een item met "You haven't collected this appearance" in de tooltip: dat wordt ook bewaard.
- [ ] `/mh disenchant keep off`: alles gaat weer zoals vroeger. `/mh disenchant keep on` zet het terug.

## 17 dec (dungeongids: controleronde Blackrock Depths + Dire Maul + Blackrock Spire) — FOREVER (`/reload` is genoeg)

Rob is 17-19 dec weg; testen na terugkomst. Bazengids (`/mh bosses`, of target een baas in de dungeon).
- [ ] **Blackrock Depths**, Plugger Spazzring: "Optional: he only fights if you start it (pickpocketing him or stealing
  from his table counts), and then the whole bar fights too." (was: "taking too many mugs").
- [ ] **Dire Maul** (noord), King Gordok, de regel over de bewakers: "Talk to each guard still alive for a buff. Never let a
  guard, the captain or the king reset: each reset costs the chest a rare item, and so does leaving Captain Kromcrush at
  his post." (was: "the more guards alive, the better that chest"). Kloppen de kisten in het spel?
- [ ] Dire Maul, King Gordok: nieuwe regel "Only players who were there when the king died can get the chest's 'Binds when
  picked up' loot." (in het spel met gewone aanhalingstekens) (Rob via Sparring 17-12: "1 en 2 ja").
- [ ] **Stratholme**, Balnazzar: "Starts as Grand Crusader Dathrohan; at 40% health he turns into the demon Balnazzar."
  (was: "partway through the fight").
- [ ] **Blackrock Spire** (lower): Highlord Omokk, War Master Voone en Overlord Wyrmthalak zeggen nu "**Can drop** … gem for the Seal of Ascension" (was "Drops": het is een kans).
- [ ] Blackrock Spire, Mother Smolderweb: "Poisons players near her; until it is cured, it now and then roots them and
  anyone standing close." (was: "stun").

## 16 dec (slaapzak: pijl via de passages) — FOREVER (`/reload` is genoeg)

Slaapzak-kaartje (Extras → Cozy Sleeping Bag → Show the way). De pijl gaat nu langs tussenpunten in plaats van recht erop af.
- [ ] Stepping Stones (naar Stonetalon): de pijl wijst eerst naar **"Path into the hills"** (twee keer), daarna naar
  Pocket Litter. In de chat: "The arrow takes you to … point by point". Op het kaartje: "on a crate next to the tent; …".
  Alliance ziet er ook: kom niet via de Barrens maar uit Ashenvale.
- [ ] Scramble: de pijl wijst eerst naar **"Down the slope here"** (rand van het kamp); de chat zegt "Go down the steep
  slope carefully …". Daarna naar Mound of Dirt. Zit het punt ernaast? Sta op de goede plek en typ `/mh here`.
- [ ] Wet Job (Loch Modan): eerst **"Onto the dam"**, dan **"Step down to the ledge here"**, dan Carved Figurine. Kaartje:
  "step off backwards …". Horde ziet ook: dwergenwachters op de dam.
- [ ] Eagle's Fist: eerst **"Out of the river here"** (Wetlands, westoever vóór de waterval; chat zegt hoe), dan
  **"Fallen cart by the wall"** (Hillsbrad), dan Messenger Bag boven op de muur. Ben je er al voorbij (bijv. met je
  Hearthstone), dan slaat hij de rivier over.
- [ ] `/mh classquest` noemt bij "door" welk punt hij koos ("point 1 of 2 first" / "point 1 of 2 passed …").

## 16 dec (dungeongids: controleronde 9 nieuwe dungeons) — FOREVER (`/reload` is genoeg)

Rob is 17-19 dec weg; testen na terugkomst. Bazengids (`/mh bosses`, of target een baas in de dungeon).
- [ ] Maraudon: Tinkerer Gizlock staat nu tussen Razorlash en Lord Vyletongue, onder de paarse kant (niet meer bij
  Earth Song Falls). Staat hij in het spel echt in de paarse grot? (R8 B, 16 dec)
- [ ] **Blackmaw Hold**: Impaan staat nu bovenaan, vóór Withermaw. Onderaan twee nieuwe rares: **Mopes** ("A rare imp:
  not always there." / "It only casts shadow bolts: interrupt them.") en **Sabella No-Eyes** ("It only fights in melee.").
  Target je Mopes of Sabella in de dungeon, dan hoort het kaartje te verschijnen.
- [ ] Blackmaw, Impaan: "Calls three imps; while they live he takes almost no damage."
- [ ] **Alcaz Prison**, laatste baas: "… turns into a black dragon" (was red) en "fears everyone except the tank for 4 seconds".
- [ ] **The Shaper's Terrace**, eerste baas: "Its Mighty Blow knocks the tank back …" (was: staart).
- [ ] **City of Dalaran**, laatste baas, tip eindigt nu met "… hide behind a wall so the polymorph misses you."
- [ ] **Krol'dok Stronghold**, Zarmok, tip eindigt nu met "Near the end of the fight he gets stronger …".
- [ ] **Ruins of Lordaeron**, The Baron: "Knocks the tank back and stuns him; this takes almost half his health …".
- [ ] Twee tips erbij (Rob via Sparring 16-12, letterlijk: *"Ja, zet die 2 tips maar bij."*):
  **Hall of Thanes**, Plunder: "Charges a random player and stuns them." **Excavation Site**, Relic Guardian, tip
  begint nu met "The tank turns it away from the group: its Arcing Smash hits everyone in front of it."
- [ ] **Deadmines**: Miner Johnson "Lowers the tank's armor for a while …" (was "Just a tougher Defias Miner."); Gilnid
  "… and slows the tank's attacks and movement." **Wailing Caverns**: Kresh "… his hits can leave you Dazed."; Mutanus
  "Hits and stuns everyone around him …".
- [ ] **Wailing Caverns**, Lord Pythas, nieuwe tip (Rob via Sparring 16-12, letterlijk: *"nieuwe tip ja"*): "A Druid of
  the Fang and a Deviate Shambler stand with him: crowd-control the druid and kill the Shambler first. …"
- [ ] **Shadowfang Keep**, twee nieuwe regels (Rob via Sparring 16-12: *"ik volg je advies"*): Arugal "Stuns people
  close to him for a few seconds."; Deathsworn Captain "Cleaves hard: turn him away from the group."
- [ ] **Razorfen Kraul**, Blind Hunter: "Bats near him join the fight; they silence casters close by." + tip "Clear the
  bats first …".
- [ ] **Shadowfang Keep**: Fenrus "His spit is a poison … for 2 minutes; cure it." en "Four voidwalkers come when he
  dies …"; Silverlaine-tip "… remove the curse if you can …". **Blackfathom Deeps**: Aquanis "… freezes people near him
  in place."; Kelris "Hits one player hard with a shadow blast." (zonder "you can interrupt").

## 16 dec (raidgids: spellnamen in je eigen taal) — FOREVER (`/reload` is genoeg)

Alleen te zien met de spel-taal op Deutsch, Français, Español, Português of Русский (Rob speelt Engels: dit hoeft
alleen als je toch eens een andere taal probeert; Cisca of een speler mag het ook).
- [ ] **The Barrow Deeps**, raidgids, Chillhowl: in het Duits staat nu "Legt Bittere Kälte auf seinen Tank …" in
  plaats van "Bitter Cold". Zo ook de andere bazen 1-8 (bv. Arcane Orb → "Arkane Kugel").
- [ ] **Hyjal Summit**, Bandalar: in het Duits "Wildes Schlitzen" en "Zorn des Himmels" (was Wild Slash, Heaven's Wrath).
- [ ] Bazennamen (Khalith, Sonya, Kathris …) blijven Engels: daar heeft het spel nog geen vertaling voor.

## 16 dec (raidgids: vier nieuwe regels) — FOREVER (`/reload` is genoeg)

Rob via Sparring 16-12, op de 7 voorstellen: *"Advies"*.
- [ ] **Onyxia's Lair**, lootlijst: onderaan staat nu de Head of Onyxia, "starts a quest in your capital (pick a neck,
  ring or trinket)". Je ziet alleen het hoofd van je eigen factie (Alliance 18423, Horde 18422). Probeer het op een
  Horde- én een Alliance-character.
- [ ] **The Barrow Deeps**, Ravus and Darlissa: nieuwe regel "Ravish hits so hard that only a tank survives it."
- [ ] Barrow Deeps, Sonya Darkhallow: nieuwe regel met "Assumption:" ervoor: "Kill the Avatar of Vengeance fast …".
- [ ] **Hyjal Summit**, Gharalis: nieuwe regel "When Gharalis dies, Kathris comes out. Hit her: at 40% she flies off,
  and the fight is won."
- [ ] In een andere taal (bv. Deutsch): "Ravish" heet daar "Hinreißen" (de naam uit je eigen spel).

## 16 dec (raidgids: controleronde Onyxia + Hyjal + Barrow Deeps) — FOREVER (`/reload` is genoeg)

Rob (in /mhtest): *"inmiddels zal er wel meer info zijn dus uitzoeken, dat geld voor elke dungeon en raid"*.
- [ ] Bazengids → Raids → **Onyxia's Lair**: de tip zegt nu "Taunt works on her, but give the tank a head start anyway."
  De ring in de lootlijst: "tank (ring with armor, all resistances and Defense)", zonder getallen. De regel over de
  guards in fase 2 heeft geen "Assumption:" meer; die over Knock Away nog wel.
- [ ] **Hyjal Summit**: bovenaan staat niet meer dat alleen de noordvleugel bekend is. Bij Sylvestris: "Stormwraith joins
  at about 75-80%. From 60% you fight both at once." Bij Stillwind: Serrated Barb is een bloeding, niet te genezen.
  Bij Council: Sendariel casts Hurricane; Tranquilizing Shot haalt Baelin's Tiger's Fury weg.
- [ ] Hyjal: Gharalis, Sylvestris, Council en Nythus hebben bijna geen "Assumption:" meer. Ancient of Decay heeft er
  nu één (de paddenstoelen).
- [ ] **The Barrow Deeps**: bij Del'lynar Songwood en Ravus and Darlissa staat geen "Assumption:" meer. Bij Sonya
  Darkhallow nog twee regels met "Assumption:" (Fan of Knives, Avatar of Vengeance bij ongeveer 20%). Bovenaan bij de
  deur: "Only the player who makes the brooch needs Honored …". Bij Umbrinoth: "He only appears after Sonya …".
- [ ] In een Hyjal-run: na de Time-Lost Battalion krijgt die nu ook een vinkje (als het spel ENCOUNTER_END stuurt).
  `/mh bosses runs` zegt per baas hoe hij is afgevinkt.

## 16 dec (raidgids: verlopen datumregel weg) — FOREVER (`/reload` is genoeg)

Rob via Sparring 16-12: *"tot 10 december … die moet wel standaard ook up to date zijn"*.
- [ ] Bazengids in Forever → Raids → **The Barrow Deeps**. Bovenaan staat NIET meer "On 10 December nobody had beaten
  bosses 6 to 8 yet." De andere regels (deur, Umbrinoth, broche) staan er nog.
- [ ] Bazen 6, 7 en 8: hun regels beginnen nog steeds met "Assumption:".

## 16 dec (Legacy: welke perk eerst, in de tooltip) — FOREVER (`/reload` is genoeg)

Rob via Sparring 16-12: *"ja"*. Nodig: een character met ongebruikte Legacy Points.
- [x] ✅ (Rob in het spel, 16-12-2026) MH-venster → Now: muis op de Legacy-regel (bovenaan of in de lijst) en op het Now-rondje in Your path. Onder de
      gewone tekst staat nu: "No perk is right for everyone. For levelling, guides pick either Thrill of Adventure or
      Well Rested (which leads to Talented). You can reset your perks later at your class trainer."
- [x] ✅ (Rob in het spel, 16-12-2026) Onder level 60 staat daaronder nog: "Talented needs Well Rested at 5/5 first (so its first rank costs 6 points)
      and stops helping at level 60." Op level 60 staat die regel er niet.
- [x] ✅ (Rob in het spel, 16-12-2026) De perk-namen zijn die van je eigen client (in een andere taal: de namen uit het Legacy-venster).
- [x] ✅ (Rob in het spel, 16-12-2026) Zonder ongebruikte punten: geen Legacy-regel en dus ook geen advies.

## 16 dec (Quiet helpers: drie nieuwe schakelaars) — FOREVER (`/reload` is genoeg)

Sparring 16-12, met Robs Discord-belofte (12 dec): *"Every line, window and warning has its own switch there."*
- [x] ✅ (Rob in het spel, 16-12-2026) MH-venster → tandwiel → Quiet helpers. Na "Offer the tour once" staan nu: **Tank alarm**, het **groepspaneel**
      (die stond eerst alleen op Dungeons & group) en **Seconds left on the group panel**.
- [x] ✅ (Rob in het spel, 16-12-2026) Zet "Seconds left on the group panel" uit met een debuff-rand in beeld: het getal verdwijnt, de rand blijft.
      Weer aan: het getal komt terug. `/mh partytargets check` zegt bij uit "switched off (Quiet helpers)".
- [x] ✅ (Rob in het spel, 16-12-2026) Zet "Tank alarm" aan of uit: `/mh threat alarm` zegt hetzelfde.

## 16 dec (tank-alarm + meting doel van groepsleden) — FOREVER (`/reload` is genoeg)

Rob via Sparring 16-12: *"beide ja"*. Met een TANK-character (groepsrol Tank, of richting Protection / Feral als beer).
- [x] ✅ (Rob in het spel, 16-12-2026) Na de `/reload` vraagt het venster "New choices" (of `/mh new`) met de kaart "Tank alarm": aan of uit. Onderaan
      de kaart staat de tip "zet "Aggro Display" op "Health Bar Color"". Op een niet-tank-character komt die kaart niet.
- [x] ✅ (Rob in het spel, 16-12-2026) Kies **On**. Typ `/mh threat alarm test`: midden in je scherm "Losing Threat" met het raid-warning-geluid.
- [x] ✅ (Rob in het spel, 16-12-2026) In een dungeon: tank een mob die je als target hebt. Raakt een groepslid hem bijna van je af: "Losing Threat" +
      geluid. Gaat hij echt naar iemand anders: "Changed Target!" + geluid. (Een ander target kiezen geeft geen alarm.)
- [x] ✅ (Rob in het spel, 16-12-2026) Na het gevecht: `/mh threat alarm` zegt "tank: yes (...)" en bij "last alarm" welke het laatst was.
- [x] ✅ (Rob in het spel, 16-12-2026) De tip proberen: Opties van het spel, zoek "Aggro Display", kies "Health Bar Color". Een mob die niet op jou zit
      krijgt dan een andere kleur naamplaat (dat doet het spel zelf).
- [x] ✅ (Rob in het spel, 16-12-2026) MEETING voor idee 2 (doel van een groepslid): in een groep `/mh threat partyprobe`. 30 s lang staat bovenaan een
      klein vak met "party1target: …" t/m 4. Eerst buiten een gevecht, dan een gevecht in. Zie je NAMEN in het vak, of
      alleen "secret"/"-"? Zeg het tegen Sparring, daarna `/reload` (Sparring leest foreverPartyTargetProbe).

## 16 dec (aftelcijfer op de debuffrand) — FOREVER (`/reload` is genoeg)

Party Target Master idee 1 (Rob: *"ik volg je advies"*, na de kleurtest). Groepspaneel aan, een debuff die jij kunt
weghalen (poison, curse …), ook alleen (`/mh partytargets solo`).
- [ ] Zodra de gekleurde rand verschijnt, staat er rechts in die rij (links van "Tank"/"Damage") een wit getal: de
      seconden die de debuff nog duurt. Het telt af, ook in een gevecht, en verdwijnt met de rand.
- [ ] Een debuff zonder eindtijd: geen getal (of een leeg vakje), de rand blijft.
- [ ] Na de eerste rand: `/mh partytargets check`. De regel "seconds left on the edge" zegt "on (white, counted by the
      game)". Zegt hij "failed" of "has no SetDurationText", stuur die regel naar Sparring.
- [ ] Voor de kleur (geel bij 6 s, rood bij 3 s, nog niet gebouwd): met zo'n debuff op je, buiten een gevecht,
      `/mh partytargets colorprobe`, dan `/reload` en zeg het tegen Sparring (die leest foreverColorProbe.durationInfo).

## 16 dec (Legacy klikbaar in Your path) — FOREVER (`/reload` is genoeg)

Rob, bij de Now-tooltip "You have 1 unused Legacy Points…": *"Kunnen we dat hier ook klikbaar maken, dat hij
automatisch dat Legacy Points-venster opent?"* Gekozen (via Sparring 16-12): *"jou advies"* = een beveiligde klik op de
Legacy-knop van het spel in Your path, en je eigen Legacy-toets in de regel van "Do this now". Nodig: een character met
ongebruikte Legacy Points.
- [x] ✅ (Rob in het spel, 16-12-2026) MH-venster → Now → onderin "Your path", het eerste rondje "Now": muis op het rondje of op de regel eronder. In de
      tooltip staat onderaan in groen "Click to open Legacy".
- [x] ✅ (Rob in het spel, 16-12-2026) Klik erop: het Legacy-venster van het spel gaat open (net als met de Legacy-knop in de menubalk). Nog een klik:
      het gaat weer dicht.
- [x] ✅ (Rob in het spel, 16-12-2026) Sleep het MH-venster ergens anders heen en klik weer op het Now-rondje: het werkt nog (de klik schuift mee).
- [x] ✅ (Rob in het spel, 16-12-2026) In een gevecht doet een klik op het Now-rondje niets (dat hoort zo). Na het gevecht werkt de klik weer.
- [x] ✅ (Rob in het spel, 16-12-2026) Het kleine venster "Do this now" en de Now-kaart: de Legacy-regel eindigt nu met "Or press Y." (jouw eigen
      Legacy-toets). Heb je geen toets ingesteld, dan staat dat stukje er niet.
- [x] ✅ (Rob in het spel, 16-12-2026) Na een klik: typ `/mh legacy`. Onderaan staat "click on the Now node: over the Now node in Your path" en
      "last click: … Legacy window opened". Staat er "did not open", stuur dan die regels.
- [x] ✅ (Rob in het spel, 16-12-2026) Na een dungeon of gevecht met de klik gebruikt: geen rode foutmelding van MidnightHelper (BugSack).

## 16 dec (Your path: "+ N more" en groepspaneel in de rondleiding) — FOREVER (`/reload` is genoeg)

Rob via Sparring 16-12: *"Bij 30 [Bash] en 8 meer kan ik er niet op klikken om te kijken wat er werkelijk meer is."* en
over het groepspaneel in de rondleiding: *"Zet hij hem dan automatisch open, of kunnen we dan een voorbeeld ervoor maken?"*
- [x] (Rob in het spel, 16 dec, via Sparring: *"Wanneer ik mijn muis bij +7 [more] hou, zie ik inderdaad een lijst met
      alles."*) MH-venster → Now → onderin "Your path": muis op de naam of op "+ 8 more" = tooltip met ALLE spells.
- [x] ✅ (Rob in het spel, 16-12-2026) RONDE 2 (Rob: *"De klik, dat werkt niet."*, nu echte knoppen): klik op de naam, op "+ 8 more" of op het
      spell-icoon: de trainer-pagina gaat open. Links staat "Back" om terug te gaan. (Naar het juiste level springen
      doet hij niet: de trainer-pagina heeft geen springpunt per level.)
- [x] ✅ (Rob in het spel, 16-12-2026) Bij "Now" (het eerste rondje): de regel onder "Now" loopt nu door over max. 3 regels ("You have 1 unused Legacy
      Points. Open … and pick a perk."), en met de muis erop staat de hele zin ook in de tooltip.
- [x] ✅ (Rob in het spel, 16-12-2026) Rondleiding met het groepspaneel UIT (Quiet helpers): typ `/mh tour`, klik Next tot "The group panel". Het
      paneel verschijnt met alleen jouw rij, en de ballon zegt dat het alleen voor deze stap is. Klik Next (of Skip,
      of Escape): het paneel is weer weg.
- [x] ✅ (Rob in het spel, 16-12-2026) Rondleiding met het paneel AAN: de stap laat gewoon jouw paneel zien, en daarna blijft het staan.
- [x] ✅ (Rob in het spel, 16-12-2026) In een gevecht een rondleiding doen: de paneel-stap wordt overgeslagen (secure knoppen kunnen dan niet open).

## 16 dec (afstandsband B: meting met items) — FOREVER (`/reload` is genoeg)

Rob via Sparring 16-12: *"ik wil b proberen"*. Alleen een METING: de band zelf verandert niet. Je hoeft de items niet
in je tas te hebben (of dat nodig is, meet dit juist).
- [x] GEMETEN (Rob in het spel, 16 dec; SV `foreverRangeItemProbe`, gelezen door Sparring 16-12 én Bouwchat 16-12),
      doel Crag Boar (vijand). Buiten een gevecht (09:11:33, ~10 en ~28 yd allebei false = ver weg) en IN een gevecht
      (09:11:49, ~10 en ~28 yd allebei true = dichtbij): alle 4 items "no answer", in bags 0, data loaded true. In het
      gevecht hadden de drie bommen (15/20/30 yd) "true" moeten zeggen. AFGELEID: zonder het item in je tas antwoordt
      IsItemInRange in Forever niet. Met het item in de tas: NIET GEMETEN. Rob kiest nu (via Sparring): A bouwen, of
      eerst één meting met een item in de tas.

## 16 dec (rondleiding met Next) — FOREVER (nieuwe bestanden → **WoW helemaal herstarten**)

Rob via Sparring 16-12: *"Dat wil ik ook"* (rondleiding zoals DropCounter), *"forever"*, en over de vraag bij de eerste
keer: *"en over dat ander je advies"*.
- [x] ✅ (Rob in het spel, 16-12-2026) **De vraag, één keer.** Open het MH-venster. Er komt één vraag: "Midnight Helper: would you like a short tour of
      this window?" met Yes en No. Kies No. Sluit het venster en open het weer: de vraag komt NIET meer. Log in op een
      ander character en open het venster: ook daar niet (het is per account).
- [x] ✅ (Rob in het spel, 16-12-2026) **De vraag opnieuw zien:** typ `/mh tour reset` en open het venster opnieuw. Nu kies je Yes: de rondleiding begint.
- [x] ✅ (Rob in het spel, 16-12-2026) **Niet in een gevecht of dungeon:** typ `/mh tour reset`, ga in een gevecht of een dungeon, en open daar het
      venster. Er komt GEEN vraag. Zodra je buiten bent (en uit het gevecht), komt hij wel.
- [x] ✅ (Rob in het spel, 16-12-2026) **De rondleiding.** Klik bovenin het venster op "? Tour" (naast het tandwiel). Een gouden kader en een ballon met
      Back, Next en Skip. Onderin de ballon "Step 1 of 13" (of 14 met het groepspaneel) en een gouden balkje dat
      meegroeit.
- [x] ✅ (Rob in het spel, 16-12-2026) Klik steeds op Next. Elke stap opent zelf het goede tabblad (Your class, Find, Professions, Dungeons & group, Keys &
      macros, Characters) en zet het kader om de knop. Klopt wat de ballon zegt met wat je ziet? Staat de ballon niet
      over het kader heen?
- [x] ✅ (Rob in het spel, 16-12-2026) Stap "The gear": de pagina met alle schakelaars gaat open. Daar staat ook "Offer the tour once": uit = de vraag
      komt nooit.
- [x] ✅ (Rob in het spel, 16-12-2026) Back gaat een stap terug, Skip of Escape stopt. Na de laatste stap (Done) sta je weer op Now.
- [x] ✅ (Rob in het spel, 16-12-2026) Het groepspaneel-stapje komt alleen als het paneel op je scherm staat (in een groep, of alleen met "Group panel
      also when alone"). Anders slaat hij die stap over.
- [x] ✅ (Rob in het spel, 16-12-2026) `/mh tour check`: per stap "found" of "SKIPPED — waarom". Stuur dat naar Sparring als een stap niet klopt.
- [x] ✅ (Rob in het spel, 16-12-2026) Midnight (retail): de oude rondleiding (Start Here → "How it works") werkt nog en zegt nu ook "Step N of M".

## 16 dec (afstandsband + schild-balk) — FOREVER (nieuwe bestanden → **WoW helemaal herstarten**)

Rob via Sparring 16-12: *"ja doe maar"* (ideeën uit MageKit). Beide staan standaard UIT.

**De vraag "wil je de afstandsband?"** (Rob via Sparring 16-12: *"Ja, daar ben ik het mee eens. Als die maar wel bij
nieuwe gebruikers eerst gevraagd wordt: wil je het hebben, ja of nee?"*):
- [x] ✅ (Rob in het spel, 16-12-2026) Heb je de band nog nooit aan- of uitgezet, dan komt bij het inloggen (buiten een gevecht en buiten een dungeon)
      het venster "New choices" met een kaart "Distance to your target" en de knoppen On / Off. Kies er één.
- [x] ✅ (Rob in het spel, 16-12-2026) Je had hem al aan of uit gezet? Dan komt de kaart NIET (dat hoort zo).
- [x] ✅ (Rob in het spel, 16-12-2026) De kaart en de vraag over de rondleiding komen nooit tegelijk: eerst New choices (bij het inloggen), de
      rondleidingsvraag pas als dat venster dicht is en je het MH-venster opent.
- [x] ✅ (Rob in het spel, 16-12-2026) Opnieuw testen: typ `/mh distance reset` (weer "nog niet gekozen", band uit) en dan `/mh new`: de kaart staat er
      weer.

**Afstandsband** (elke class):
- [x] ✅ (Rob in het spel, 16-12-2026) Hoofdvenster → Quiet helpers → zet "Distance to your target" aan. Of typ `/mh distance on`.
- [x] ✅ (Rob in het spel, 16-12-2026) **Vakken (optie A, Rob: *"a"*).** Target een vijand en loop er langzaam naartoe. Het balkje zegt nu een vak in
      plaats van één getal. Als Druid bijvoorbeeld: rood "Out of range" → "28-30 yd" → "10-28 yd" → "within 10 yd" →
      groen "Melee Range" (in Cat/Bear Form). Welke grenzen je ziet, hangt af van je spells. Groen = een spell van je
      komt erbij, oranje = alleen de afstandscheck van het spel zegt "dichtbij".
- [x] ✅ (Rob in het spel, 16-12-2026) **Meters** (Rob: *"Kunnen we hier ook meters kiezen in plaats van yards?"*): zet de instelling van de routepijl
      "Show route distance in meters" aan. Nu zegt het balkje bijvoorbeeld "9-26 m" in plaats van "10-28 yd" (MH rekent
      zelf om: 1 yd = 0,9144 m). Weer uit = weer yards. "Melee Range", "Target too close" en "Out of range" blijven
      gelijk.
- [x] ✅ (Rob in het spel, 16-12-2026) Hunter: ga heel dicht bij een vijand staan, maar net niet in melee (zo'n 5-8 stappen). Staat er oranje "Target too
      close (Auto Shot)"?
- [x] (Rob in het spel, 16 dec, via Sparring: *"buitenom en in gevecht afstands meting, maar volgens mij per 5 yards"*)
      werkt buiten en in een gevecht. De stappen: zie de handoff (16 dec, afstandsband). Nog open in dit punt: `/mh
      distance` + `/reload` in een gevecht.
- [x] ✅ (Rob in het spel, 16-12-2026) Ook IN een gevecht: blijft het balkje kloppen? Typ dan in het gevecht `/mh distance`. Na het gevecht `/reload` en
      zeg het tegen Sparring: die leest dan wat de game in en buiten een gevecht antwoordde.

**Schild-balk** (Priest, Mage of Warlock):
- [ ] Quiet helpers → zet "Shield bar" aan. Of typ `/mh shield on`.
- [ ] Zet je schild op jezelf (Priest: Power Word: Shield op jezelf; Mage: Ice Barrier, Mana Shield, Fire Ward of
      Frost Ward; Warlock: Shadow Ward). Onder je player frame komt een balk met de naam en de seconden. Hij loopt leeg.
- [ ] Rechts op de balk staat misschien een getal: hoeveel het schild nog tegenhoudt. Staat het er? Klopt het ongeveer?
- [ ] Priest: zet Power Word: Shield op iemand ANDERS. Nu komt er GEEN balk bij jou.
- [ ] Doe het ook in een gevecht. Daarna `/mh shield`, `/reload` en zeg het tegen Sparring.
- [x] ✅ (Rob in het spel, 16-12-2026) Geen schild bij de hand? `/mh shield test` laat de balk 20 seconden zien met "No shield right now".
- [x] ✅ (Rob in het spel, 16-12-2026) Rechtsklik op het balkje of de band: "Switch this off" zet hem weer uit.

## 16 dec (Forever: Waylaid Crates en mage Study — terug uit het archief) — FOREVER (`/reload` is genoeg)

Rob via Sparring 16-12, letterlijk: *"ik volg je advies"* (advies: nu testen; goed = de site-chat mag het op de site
zetten). Gebouwd op 21 nov, zit sinds 5.7.0 in de addon. Deze punten stonden in het archief als "vervallen, niet getest".
Op 16 dec in de code nagekeken: alles bestaat nog.

**Waylaid Crates** (een character van level 10 of hoger):
- [ ] Typ `/mh crates`. In de chat staan nu: je Merchant's Favor, je rang bij je handelsgroep (Alliance: Azeroth
      Commerce Authority, Horde: Durotar Supply and Logistics), of je eerste Shipping Label al gedaan is, en bij wie je
      inlevert. Daarna `/reload` en zeg het tegen Sparring: die leest dan wat de game over je kratten zegt.
- [ ] Muis op een krat met een soort erachter, bijvoorbeeld "Waylaid Crate: Apprentice Herbs". Onder de tooltip staat een
      gele regel "fill it with ONE of these bundles". Daaronder elke bundel met "you have N", met een groen vinkje als je
      genoeg hebt en een rood kruisje als dat niet zo is. Kloppen de aantallen met je tassen en bank? Maak een screenshot.
- [ ] Muis op een lege "Waylaid Crate": de regel "Right-click to read the label …".
- [ ] Muis op een dichte (verzegelde) krat of een Shipping Label: "Deliver it to Marcy Baker" (Alliance) of "Dokimi"
      (Horde), met de zone en de afstand. Heb je je eerste label nog niet ingeleverd, dan staat er ook een regel "Your
      first shipping label gives once …".
- [ ] Komt er een verzegelde krat of een Shipping Label in je tas, dan verschijnt een klein venster "…: ready to deliver"
      met een knop "Show the way". Zet die knop de pijl naar Marcy Baker (Redridge Mountains) of Dokimi (The Barrens)?
      Klopt de plek? Geen krat bij de hand? Typ `/mh crates test`, dan zie je het venster meteen.
- [ ] Hoofdvenster → Find → In town → "Deliver crates": één regel voor jouw kant, met bovenaan je Favor en je rang.
      "Show the way" zet de pijl.
- [ ] Hoofdvenster → Quiet helpers → zet "Help with Waylaid Crates" uit. Nu komen er geen regels in de tooltip en geen
      venster meer. Zet hem daarna weer aan.

**Mage: waar je Study kunt doen** (een mage die Study kent):
- [ ] Hoofdvenster → Overview → Professions → het Comprehension-kaartje. Daar staat een regel "Library for Study: Garion
      Wendell, Stormwind City, …" (Alliance) of "Owen Thadd, Undercity, …" (Horde), en een regel "Light Feather: you have
      N. Not sold by vendors …".
- [ ] Hoofdvenster → Find → In town → "Library (Study)": één regel voor jouw kant. "Show the way" zet de pijl naar de
      bibliothecaris. Andere classes zien deze regel niet.
- [ ] Open je spellbook en zet de muis op Study: dezelfde twee regels staan onder de tooltip van het spel.
- [ ] Is Study klaar (geen wachttijd meer)? Dan staat bij Do this now, bij de tips: "Study is ready. Library for Study: …".
      Werkt Study echt als je bij die bibliothecaris staat?

## 16 dec (raidgids Barrow Deeps: Honored + Umbrinoth) — FOREVER (`/reload` is genoeg)

- [x] ✅ (Rob in het spel, 16-12-2026) Open de bazengids in Forever, kopje Raids, **The Barrow Deeps**. Bovenaan bij de uitleg over de deur staat nu:
      "…and **Honored** reputation with The Watchers" (was: "enough reputation").
- [x] ✅ (Rob in het spel, 16-12-2026) Daaronder twee nieuwe regels: "There is also a hidden ninth boss: Umbrinoth. …" en, met het label
      "Assumption:" ervoor, "Players report that he only appears after the eighth boss is beaten."
- [x] ✅ (Rob in het spel, 16-12-2026) De bazenlijst zelf blijft 8 bazen (Umbrinoth heeft nog geen eigen kaart).  — inmiddels zal er wel meer info zijn dus uitzoeken, dat geld voor elke dungeon en raid natuurlijk

## 15 dec (speltips: drie kleine zinnen) — MIDNIGHT (`/reload` is genoeg)

- [x] ✅ (Rob in het spel, 16-12-2026) Speltips-kaart **Protection Paladin**, regel Templar: "after Divine Toll, its button turns into Hammer of Light
      for 20 seconds". Beide namen in goud (spell-links).
- [x] ✅ (Rob in het spel, 16-12-2026) Kaart **Retribution Paladin**, uitleg bij stap 4: "With the talent Greater Judgment, Judgment also makes the enemy
      take more damage…". Greater Judgment in goud.
- [x] ✅ (Rob in het spel, 16-12-2026) Kaart **Unholy Death Knight**, regel Rider of the Apocalypse: "With Apocalypse Now, Army of the Dead calls all 4 at
      once…". Drie namen in goud.

## 15 dec (kleur per debuff: gebouwd) — FOREVER (`/reload` is genoeg)

- [x] ✅ (Rob 16 dec, screenshot dungeon: paars bij curse op 2 rijen — Ima (Tank) en Ragnor (Damage); de andere drie
      rijen gewoon) Een curse geeft een **paarse** rand en waas.
- [ ] Groepspaneel aan, ook alleen (`/mh partytargets solo`). Loop een poison op (bv. een spin of slang). Je rij in het
      paneel krijgt nu een **groene** rand en waas in plaats van rood. Een disease **bruin**, magic **blauw**. Iets
      zonder type blijft **rood**. (Curse paars: hierboven afgevinkt; poison-groen nog niet gezien.)
- [ ] Ook in een gevecht: de kleur komt en gaat met de debuff, net als de rode rand eerst.
- [ ] Rechtsklik op die rij haalt de poison weg (Druid); de kleur verdwijnt dan.
- [ ] Na de eerste debuff: typ `/mh partytargets check`. De regel "colour per type" moet zeggen "MH colours 5". Zegt hij
      "Blizzard colours 5", dan kleurt het ook, maar met Blizzards eigen tinten. "fixed red 5" = de kleur werkt niet;
      stuur dan die regel naar Sparring.

## 15 dec (kleur per debuff: meting) — FOREVER (`/reload` is genoeg)

- [ ] Druid (of een class met een dispel), buiten een gevecht, zonder debuff: typ `/mh partytargets colorprobe`. Er komt
      één chatregel "colour probe (out of a fight): valid filters: …". Niets op je scherm.
- [ ] Haal een POISON op je (of een curse) en typ in een GEVECHT nog een keer `/mh partytargets colorprobe`. De regel zegt
      nu "in a fight" en "filled slots now: …".
- [ ] Daarna `/reload` en zeg het tegen Sparring (die leest foreverColorProbe in de SavedVariables).

## 15 dec (groepspaneel ook alleen + rechtsklik kiest curse of poison) — FOREVER (`/reload` is genoeg)

- [ ] Alleen (geen groep): typ `/mh partytargets solo`. Chat: "group panel: now also when you are alone …". Het
      groepspaneel verschijnt met alleen jouw eigen rij.
- [x] (Rob GEMETEN 15 dec, via Sparring) De twee-regels-rechtsklik werkte NIET: Forever castte Remove Curse zonder curse.
      Vervangen (Rob: "A+ kleur"): zie de punten hieronder.
- [ ] Druid, alleen een POISON op jezelf: gewone rechtsklik op je rij → poison weg (ook vanuit Cat Form).
- [ ] Druid, alleen een CURSE op jezelf: Shift+rechtsklik → curse weg.
- [ ] `/mh partytargets check` zegt "also when alone: on" en "right-click: Abolish Poison (…) / Cure Poison; shift+right-click:
      Remove Curse (…)".
- [ ] Nog een keer `/mh partytargets solo`: het paneel verdwijnt weer als je alleen bent.
- [ ] Instellingen: er staat een schakelaar "Group panel also when alone" onder "Group panel".

## 15 dec (Druid: dispel vanuit Cat Form in één druk) — FOREVER (`/reload` is genoeg; MH schrijft zijn MH-macro's dan zelf bij)

- [ ] Cat Form, een curse op jezelf: druk de curse-toets (oud blok Shift-V, 12×4 Ctrl-E). Ga je in één druk uit Cat Form
      EN is de curse weg? (Dat Forever hiervoor zelf de vorm verlaat, is nog niet gemeten.)
- [ ] Hetzelfde met poison (oud blok Shift-C, 12×4 Shift-Q).
- [ ] In een groep: muis op een groepsgenoot met een curse of poison (of hem als target) en druk de toets in Cat Form:
      gaat de dispel naar HEM?
- [ ] 12×4 in Bear Form: Shift-Q doet nog steeds Challenging Roar.
- [ ] Terug naar Cat Form: één druk op de Cat Form-toets (Ctrl-2).
- [ ] `/mh` → Your class → How you play, in Cat Form: de regel "Poison on you or a friend? … also from Cat Form: one
      press leaves the form. Your form key brings you back."

## 15 dec (Druid kat: Faerie Fire-tip + regel voor 2+ vijanden) — FOREVER (`/reload` is genoeg)

- [ ] Druid (level 16 of hoger, Swipe geleerd), richting kat: `/mh` → Your class → How you play. Er staat een nieuwe
      regel "Two or more enemies? In Cat Form you only ever hit one at a time. In Bear Form, Swipe (4) hits up to
      three." Staat er echt "(4)" achter Swipe?
- [ ] In Bear Form verandert er niets: daar blijft de oude Swipe-regel / de rij voor 2+ vijanden.

- [ ] Druid in Cat Form: `/mh` → Your class → How you play. De regel over Faerie Fire zegt nu "whenever you are not in
      Prowl, for example right after your opener. Not during Prowl: it breaks Prowl." (nl: "zodra je niet in Prowl
      bent …").

## 15 dec (repair-pijl: geen Ba'sha meer) — FOREVER (`/reload` is genoeg)

- [ ] Horde in Orgrimmar, bij Ba'sha in de buurt: `/mh` → Find → "Repair & sell". Bovenaan staat NIET meer Sergeant
      Ba'sha, maar een andere verkoper in Orgrimmar. Loop erheen: kun je daar repareren?
- [ ] Typ `/mh vendor check`. Er staat "left out on purpose …: 6" met daaronder Ba'sha, Officer Areyn, Magnus
      Frostwake, Haunted Anvil, Anvil en de G00 DV-1B3 Generator, elk met de reden.
- [ ] (als je er toch langskomt) Quartermaster Kyleen in Ashenvale, rond 89.4, 40.4: staat ze er, en opent ze een
      venster waar je kunt repareren? En Blacksmith Verringtan in Southshore (Alliance): kan hij repareren? Zeg het
      Sparring: dan halen we ze weg of houden we ze.

## 15 dec (tank-alarm meting 2) — FOREVER (`/reload` is genoeg)

- [ ] Als TANK in een dungeon, met groepsgenoten die zelf iets targeten. Typ vlak voor een pull `/mh threat tankprobe`
      en tank de pull 30 seconden. Er komt niets op je scherm.
- [ ] Na 30 s staan in de chat een paar regels: per soort ("target", "focus", "mouseover", "targettarget",
      "party1target" …) wat er leesbaar was, plus "your threat state (no monster)", en de oude regel "tank probe done".
- [ ] Daarna `/reload` en zeg het tegen Sparring. Die leest de uitslag zelf (foreverTankProbe in de SavedVariables).

## 15 dec (geen pop-ups in een gevecht) — BEIDE SPELLEN (`/reload` is genoeg)

- [ ] Midnight, bij een oefenpop (training dummy): sla hem tot je in gevecht bent en typ `/mh calm toast`. Chat zegt
      "you are in a fight, so it waits"; er verschijnt GEEN melding. Loop weg tot het gevecht stopt: de testmelding
      verschijnt dan bovenin.
- [ ] Nog in gevecht: typ `/mh calm`. Onderaan staat "waits for the fight to end: toasts (...)".
- [ ] Buiten gevecht: `/mh calm toast` → de melding komt meteen.
- [ ] Midnight: `/mh` → tandwiel/All settings. Onder de intro staat een tweede regel "No windows or pop-ups in a fight
      ..." (nl: "Geen vensters of pop-ups in een gevecht ..."). De lijst eronder schuift mee en wordt niet overlapt.
- [ ] Forever: `/mh` → tandwiel → Quiet helpers. Onder de intro staat dezelfde soort regel, met "the pull light".
      Ook in een lange taal (Deutsch) geen overlap met de eerste schakelaar.
- [ ] Gewoon spelen: zie je een rare spawnen terwijl je vecht, dan komt de rare-melding wél meteen (zolang die aanstaat).

## 14 dec (Demonology: Power Siphon eerst) — MIDNIGHT (`/reload` is genoeg)

- [ ] Demonology Warlock, stap 3: begint die nu met "Power Siphon first, if you took it" en daarna "3 or more Soul
      Shards: Hand of Gul'dan"? Stap 4 zegt alleen nog "2 or more Demonic Cores? Demonbolt"?
- [ ] Quiz: vraagt stap 3 nog Hand of Gul'dan en stap 4 Demonbolt?

## 14 dec (Rogue-speltips 12.1.7, de laatste 2 kaarten) — MIDNIGHT (`/reload` is genoeg)

Portie 12: de speelkaarten van Assassination en Subtlety Rogue zijn nagekeken. Daarmee zijn alle 40 kaarten klaar voor
12.1.7. `/mh playcards check` hoort nu "stamp only, still to recheck: 0" te tonen.
- [ ] Assassination, quiz stap 2: vraagt hij nu Rupture (niet meer Garrote)? Staat er "At 5 or more Combo Points, also
      keep Rupture on it"?
- [ ] Assassination, hero-regel Deathstalker: staat er "When Darkest Night is active"?
- [ ] Subtlety, uitleg bij stap 1: staat er "a strong finisher with a short cooldown, so you start the window when it
      is ready" (niet meer "save it for that window")?
- [ ] Subtlety, hero-regel Trickster: staat er "After 4 Unseen Blade hits … your Eviscerate button turns into Coup de
      Grace"? Speel je Trickster: zie je de knop echt veranderen? Licht hij ook op? (NIET GEMETEN)
- [ ] Subtlety, regel bij veel vijanden: staat er "but Darkest Night and Coup de Grace still go on Eviscerate"?
- Bij een quizfout: `/mh playcards check` en stuur de regels.

## 14 dec (Paladin- en Death Knight-speltips 12.1.7) — MIDNIGHT (`/reload` is genoeg)

Portie 11: de speelkaarten van Retribution en Protection Paladin en van Blood en Frost Death Knight zijn nagekeken.
- [ ] Retribution, quiz stap 1: vraagt hij nu Execution Sentence (niet meer Wake of Ashes)? Speel je Radiant Glory in
      plaats van Execution Sentence, dan hoort stap 1 geen vraag te hebben.
- [ ] Protection, quiz stap 5: vraagt hij nu Hand of Reckoning? En stap 3 nu Judgment (ook met Blessed Hammer)?
- [ ] Protection stap 4: "Throw Avenger's Shield when Judgment is on cooldown"?
- [ ] Blood: stap 3 zegt "or right away when it is free"; San'layn "best for raids and Mythic+", Deathbringer
      "easier, and the guides' pick for Delves"?
- [ ] Frost: stap 1 noemt "keep 60 Runic Power ready"; Rider zegt dat Frostwyrm's Fury alle 4 de ruiters roept?
- Bij een quizfout: `/mh playcards check` en stuur de regels.

## 14 dec (Evoker-speltips 12.1.7) — MIDNIGHT (`/reload` is genoeg)

Portie 10: de speelkaarten van Devastation, Preservation en Augmentation Evoker zijn nagekeken.
- [ ] Augmentation, quiz stap 4: vraagt hij nu Fire Breath (niet meer Ebon Might)? Typ bij een fout
      `/mh playcards check` en stuur de regels.
- [ ] Augmentation, hero-regel Chronowarden: staat er "best for raids and high keys"?
- [ ] Preservation, regel bij veel schade: staat er "cast 3 heals" bij Stasis? En zegt de uitleg van Echo "the mark"
      (niet meer drie keer de Echo-knop)?
- [ ] Devastation, regel bij veel vijanden: staat er "as Flameshaper about 3 or more"? En bij Scalecommander de zin
      over Disintegrate eerst?

## 14 dec (vinkje per baas) — FOREVER (`/reload` is genoeg)

Idee 9, optie A (Rob: *"A"*). In de bazengids ("Bosses" of `/mh bosses`) krijgt elke baas die in deze run stierf een
groen vinkje, en bovenaan staat "Next boss: …".
- [ ] Doe een dungeon (bijv. Ragefire Chasm). Open na de eerste baas de bazengids. Staat er een groen vinkje vóór die
      baas, met een grijze naam? Staat bovenaan "Next boss: 2. …" met de goede baas?
- [ ] Na de laatste baas: staat bovenaan "Every boss is down in this run."?
- [ ] Geen vinkje gekomen? Typ `/mh bosses runs` en stuur de regels (per baas "ticked" of "not seen dead"). Tip: klik
      de baas aan als hij dood is; dan ziet MH het ook als het spel geen eindsignaal stuurt.
- [ ] Ga naar buiten en kom na een uur terug: de vinkjes zijn weg (nieuwe run).

## 14 dec (gouden randje links) — FOREVER én MIDNIGHT (`/reload` is genoeg)

Rob: *"ik mis hier het linker lijntje"* (venster "Bags almost full"). Alle dunne randen van MH zijn nu minstens één
echte pixel breed (41 plekken + 3 in UI.lua/Guide.lua).
- [x] Forever: vul je tassen tot "Bags almost full" opent. Zie je nu ook links het gouden lijntje? (Rob via Sparring
      14-12 (2), screenshot "Bags full": alle vier kanten, ook links; niet dikker.)
- [ ] Kijk ook naar een paar andere MH-vensters (Doe dit nu, het Forever-overzicht, de bazengids): zijn alle vier de
      kanten er? Zijn de randen niet ineens dik geworden?

## 14 dec (Demon Hunter-speltips 12.1.7) — MIDNIGHT (`/reload` is genoeg)

Portie 9: de speelkaarten van Havoc, Vengeance en Devourer Demon Hunter zijn nagekeken.
- [ ] Vengeance, quiz stap 2: vraagt hij nu Fiery Brand (niet weer Demon Spikes, zoals stap 1)? Zonder Fiery Brand
      als talent hoort stap 2 geen vraag te hebben.
- [ ] Devourer, quiz bij "meer vijanden": één gat in de zin (Eradicate), niet twee? Typ bij een fout
      `/mh playcards check` en stuur de regels.
- [ ] Devourer: lees in het spel de tooltip van Eradicate. Hoeveel souls pakt hij: 4, of 10 met Moment of Craving?
      Zo zegt de kaart het nu.
- [ ] Devourer, hero-regels: Void-Scarred "top pick for Delves", Annihilator "top pick for Mythic+"; na de dubbele
      punt staat nu een spatie.

## 14 dec (Agility voor Ret en Enh) — FOREVER (`/reload` is genoeg)

Agility telt nu meer mee voor een Retribution Paladin en een Enhancement Shaman (groene regel in de tooltip, de
quest-hint en "Do this now").
- [ ] Ret Paladin: houd je muis op een item met alleen Agility (bv. +4 Agility) en vergelijk met je eigen item met
      +2 Strength. Zegt de groene regel nu dat het Agility-item beter is?
- [ ] Enh Shaman onder level 30: daar wint +2 Strength nog van +4 Agility. Vanaf level 30 wint +4 Agility.
- [ ] Typ `/mh donow check` (Shaman): staat er "Agility x0.3 (level …)" onder 30 en "Agility x0.6" vanaf 30?

## 14 dec (Monk-speltips 12.1.7) — MIDNIGHT (`/reload` is genoeg)

Portie 8: de speelkaarten van Brewmaster, Windwalker en Mistweaver Monk zijn nagekeken.
- [ ] Brewmaster, quiz stap 2: vraagt hij de brew die JIJ gekozen hebt (Celestial Brew of Celestial Infusion)? Typ bij
      een fout `/mh playcards check` en stuur de regels.
- [ ] Brewmaster, quiz bij "meer vijanden": vraagt hij nu Exploding Keg (niet Spinning Crane Kick)?
- [ ] Windwalker, quiz stap 1: vraagt hij nu Zenith (niet Tigereye Brew)? Staat het woord Zenith niet meer los in de vraag?
- [ ] Mistweaver, stap 5: staat er "5 or more enemies in a dungeon? Spinning Crane Kick"? En vraagt de quiz bij stap 5
      nog Blackout Kick?

## 14 dec (route-lijn op de wereldkaart) — FOREVER (`/reload` is genoeg)

Idee 7: zet een pijl naar iets ver weg (bv. een trainer op een ander continent), zodat het routepaneel stappen toont.
Open dan de wereldkaart (M).
- [ ] Zie je een stippellijn van jou naar het doel? Wit = lopen, blauw = boot of zeppelin, goud = vlucht. Op elke stop
      een grotere gouden stip, op het doel de grootste.
- [ ] Kijk op de kaart van je zone, van het continent én van de hele wereld (Azeroth). Op welke zie je de lijn wel en
      op welke niet? Typ `/mh travel` en stuur de regel "map line: …" mee.
- [ ] Met OpenMap aan: staat de lijn op de goede plek als je inzoomt of schuift?
- [ ] Zet in Quiet helpers "Route steps next to the arrow" uit: is de lijn dan ook weg?

## 14 dec (gratis tassen + library books) — FOREVER (`/reload` is genoeg)

Idee 8: in het Forever-overzicht, tab Extras.
- [ ] Onderaan Extras staat "Library books (every class)", ook op een character dat geen mage is. Je ziet hoeveel boeken
      je inleverde en bij hoeveel de volgende beloning komt. Klopt het aantal ongeveer?
- [ ] Alliance, low level: staan er kleine tassen bij, zoals Old Blanchy's Feed Pouch (Westfall) en Wizbang's Gunnysack
      (Darkshore)? Horde: Scuffed Shipping Crate (Ratchet) en Spidersilk Pouch (Mulgore)?
- [ ] Druk bij één tas op "Help me with this": wijst de pijl naar de juiste persoon? Een tas die je al hebt of waarvan
      je de quest al deed, staat op "done".
- [ ] Horde, met 10+ library books: geeft Owen Thadd in Undercity je de beloning (quest "10 boeken")?

## 14 dec (Warlock-speltips 12.1.7) — MIDNIGHT (`/reload` is genoeg)

Portie 7: de speelkaarten van Affliction, Demonology en Destruction Warlock zijn nagekeken.
- [ ] Affliction, stap 2: "Keep Corruption on the target all the time, and above all Agony". Vraagt de quiz bij stap 2
      nu Agony?
- [ ] Affliction met het talent Drain Soul: krijg je in de quiz nog de vraag over Shadow Bolt (stap 5)? Typ ook
      `/run print(IsPlayerSpell(686), IsSpellKnownOrOverridesKnown(686), C_Spell.GetOverrideSpell(686))` en stuur de regel.
- [ ] Demonology, stap 4: eerst Power Siphon (bij 2 of minder Demonic Cores), dan Demonbolt.
- [ ] Destruction, stap 4: gloeit de knop van Shadowburn soms op (ook boven 20% health van de vijand)?
- [ ] Destruction als Hellcaller: krijg je in de quiz de vraag over Immolate (stap 2), nu je knop Wither heet?

## 14 dec (run-log) — FOREVER (`/reload` is genoeg)

Idee 6: de bazengids onthoudt je runs per dungeon.
- [ ] Loop een dungeon helemaal uit (tot en met de laatste baas). Open daarna de bazengids van die dungeon
      (`/mh bosses`). Bovenaan staat "Your runs here": aantal runs, snelste tijd, en de vorige run met tijd, doden, XP en
      geld. Kloppen de doden en ongeveer de tijd?
- [ ] Open de gids midden in een run: staat er "This run: … so far"?
- [ ] Staat er bij de snelste tijd "none yet" terwijl de laatste baas wel dood is? Typ `/mh bosses runs` en stuur de
      regels uit de chat.

## 14 dec (Shaman-speltips 12.1.7) — MIDNIGHT (`/reload` is genoeg)

Portie 6: de speelkaarten van Elemental, Enhancement en Restoration Shaman zijn nagekeken.
- [ ] Resto Shaman, quiz: stap 1 vraagt nu Healing Stream Totem (eerst vroeg stap 1 Riptide, net als stap 2).
- [ ] Resto Shaman, stap 1: de zin zegt nu "the upgrade waits up to a minute and can stack twice" (niet meer dat de
      totem een minuut blijft staan). "Tidal Waves" in de uitleg is nu een spellnaam met icoon.
- [ ] Elemental Shaman, quiz: stap 2 vraagt nu Flame Shock. Werkt de quiz bij "meer vijanden" ook als je Earthquake op
      je doel (in plaats van op de grond) koos?
- [ ] Elemental Shaman, Stormbringer: "When your Lightning Bolt button turns into Tempest, cast it." Klopt dat in het spel?
- [ ] Enhancement Shaman, Totemic: gloeit bij Hot Hand de knop Lava Lash? En kijk één keer op de tooltip van Surging
      Totem: hoe lang is de cooldown (de kaart zegt "every minute", de spelgegevens zeggen 25 seconden)?

## 14 dec (talentvenster) — FOREVER (`/reload` is genoeg)

Idee 2: in het talentvenster knippert een gouden rand om het talent dat "Do this now" noemt.
- [x] Heb je een vrij talentpunt? Open zelf je talentvenster (toets N). Om één talent zit een knipperende gouden rand.
      Is dat hetzelfde talent als de regel "Talent point: put it in …" in Do this now?
      ✅ Rob, 28 dec (via Sparring 28-12, gedicteerd): "Toen ik het talent opende, zag ik ook welke ik kon kiezen, want de gele gloed eromheen ging, dus dat ging helemaal goed."
- [ ] Geen vrij punt? Open het talentvenster en typ `/mh talent glow test`. Dan staat de rand er 60 seconden, op het
      volgende talent van je lijst.
- [ ] Geen rand te zien? Typ `/mh talent glow` en stuur de regels uit de chat (vooral de regel "edge: …").
- [ ] Sluit het venster: de rand is weg. Geen rode foutmelding (BugSack)?

## 14 dec (tank-alarm: eerst meten) — FOREVER (`/reload` is genoeg)

Idee 1 (een monster loopt bij de tank weg). Eerst moeten we weten of het spel dit laat lezen. Er verschijnt niets.
- [ ] Ga tanken in een dungeon. Typ vlak voor een pull `/mh threat tankprobe` en tank 30 seconden. In de chat komt een
      regel "tank probe done (...)". Stuur die regel. Doe `/reload` en stuur ook het bestand
      `WTF\Account\<account>\SavedVariables\MidnightHelper.lua` uit de Forever-map (het stuk `foreverTankProbe`).
- [ ] Als het kan: doe het ook één keer buiten een dungeon (een groepje monsters in de wereld), voor de vergelijking.

## 14 dec (Priest-speltips 12.1.7) — MIDNIGHT (`/reload` is genoeg)

Portie 5: de speelkaarten van Discipline, Holy en Shadow Priest zijn nagekeken.
- [ ] Holy Priest, kaart "How to play", hero-stap Archon: de zin zegt nu "Took Spiritwell? Then spend Surge of Light on
      Prayer of Healing…".
- [ ] Shadow Priest, stap 3: Shadow Word: Madness staat er nog maar één keer in. De quiz vraagt bij stap 3 nu Shadow Word:
      Madness (eerst vroeg hij Voidform, net als bij stap 2).
- [ ] Discipline Priest, quiz: stap 2 vraagt Power Word: Shield, stap 3 Penance. Op max level slaat de quiz stap 2 niet
      meer over.
- [ ] Holy Priest, quiz: stap 3 vraagt Flash Heal.

## 14 dec (Tier 1-token inleveren) — FOREVER (`/reload` is genoeg)

Idee 4: onder de drie Onyxia-helmtokens staat nu waar je ze inlevert.
- [ ] Open de bazengids van Onyxia's Lair (`/mh dungeons`, raid Onyxia). Onder "Corrupted Helm of the Warden" (en de
      Sentinel en Harbinger) staat een grijze regel: "Hand it in to Loren Ravenlock (Mount Hyjal, 68.6, 47.6) with Eye of
      Blackhand and Eye of Drakkisath from Blackrock Spire (Upper)…". Staat er "#285808" of zo? Dan was het item nog niet
      geladen: sluit en open de gids nog eens.
- [ ] Als je er toevallig bent: staat Loren Ravenlock echt daar op Mount Hyjal, en kan je character (Horde of Alliance)
      de quest krijgen? Dat laatste is niet gemeten.

## 14 dec (Attack Power telt mee) — FOREVER (`/reload` is genoeg)

Groene "+X Attack Power" op een item telt nu mee voor elke fysieke rol (Warrior, Ret, Enhancement, Rogue, Hunter, kat).
- [ ] Beweeg met de muis over een item met "+Attack Power" (bv. Tracker's Signet of Ferocity, +24 AP) met een Warrior,
      Rogue of Hunter. De groene regel in de tooltip noemt "Attack Power" bij de stats (een getal erbij). Eerst zei hij
      niets over AP.
- [ ] Hunter: een item met "+Ranged Attack Power" noemt nu "Ranged Attack Power". Dat MH die regel kan lezen is NIET
      gemeten: ziet hij hem niet, stuur dan `/dump C_Item.GetItemStats(<shift-klik het item>)`.
- [ ] Een gewone "+Attack Power" geeft een Hunter ook ranged AP (DB2 + forum, niet door ons gemeten). Check op het
      karakterblad: trek het item aan, gaat "Ranged Attack Power" omhoog?

## 14 dec (dood in een dungeon) — FOREVER (`/reload` is genoeg)

Idee 3: stierf je in een dungeon of raid, dan wijst het venster na je dood de weg naar de ingang.
- [ ] Zonder dood: typ `/mh ghost test rfc` (of `dm`, `sfk`, `ony`). Je ziet het venster "You died" met "Your corpse lies
      inside <naam>. The entrance: … away" en de knop "Arrow to the entrance". Klik de knop: de pijl wijst naar de ingang.
- [ ] Echt: ga dood IN een dungeon. Vóór je op Release drukt staat er "You died inside <naam>. Release: you appear at a
      graveyard outside…".
- [ ] Druk op Release. Buiten, als geest, staat er hoe ver de ingang is, en de knop "Arrow to the entrance". De pijl wijst
      naar de ingang. Zodra je weer leeft, is de pijl weg.
- [ ] Typ als geest (buiten) `/mh ghost` en stuur de regels "died in" en "corpse position here". Dan weten we wat het
      spel zelf over je lijk zegt. Staat daar een kaartpositie, dan wijst MH naar je lijk zelf en niet naar de ingang.

## 14 dec (dungeonquests delen) — FOREVER (`/reload` is genoeg)

Open het dungeonquest-venster van een dungeon waarvan je quests in je log hebt (`/mh dungeons quests`).
- [ ] Rechtsonder staat een knop "Share with group (N)". Niet in een groep: de knop is grijs, en de muis erop zegt
      "Join a group first". In een groep: de muis erop noemt de quests.
- [ ] In een groep op de knop drukken: je groepsgenoot krijgt de quests één voor één aangeboden (ongeveer elke 1,5 s).
      In de chat: "offering N quest(s) to your group". Komt er niets aan? Typ `/mh dungeons quests check` en stuur de
      regel "share:" (die zegt of het spel de deel-functies heeft; dat konden we niet meten).

## 14 dec (speelkaarten Hunter, portie 4) — MIDNIGHT (`/reload` is genoeg)

Beast Mastery, Marksmanship en Survival nagekeken tegen 12.1.7. Alleen te zien met een Hunter van die spec.
- [ ] **Marksmanship, quiz**: de vraag over meerdere vijanden vraagt nu Multi-Shot (vroeger stil Rapid Fire). In de
      kaart, "meer vijanden": Multi-Shot staat er één keer in, en de zin eindigt op "So fire it again before each of those."
- [ ] **Marksmanship** Sentinel-regel: "Moonlight Chakram" is nu een link (goud of grijs). Uitleg stap 1: Volley laat
      alleen Aimed Shot en Rapid Fire stuiteren.
- [ ] **Beast Mastery** uitleg "meer vijanden": "Wild Thrash makes your pet hit every enemy near it once". Uitleg stap 1
      noemt "(Scent of Blood talent)". Dark Ranger-regel: "but do not let Kill Command sit at 2 charges".
- [ ] **Survival** stap 3: "Boomstick whenever ready. Throw Wildfire Bomb before it reaches 2 charges".
      **Quiz Survival**: vraag 3 vraagt nu Wildfire Bomb.
- [ ] **Survival** Sentinel-regel: "after Takedown that button becomes Moonlight Chakram once; throw it soon". Wordt de
      Takedown-knop echt Moonlight Chakram? Meld het als dat niet zo is. Pack Leader-regel: "your next Kill Command sends
      a Stampede from you toward the target".

## 14 dec (beer: Attack Power op items) — FOREVER (`/reload` is genoeg)

Alleen met een Feral Druid die de beer koos. Attack Power op een item telt nu mee (0,225 per punt, een halve Strength).
- [ ] Houd de muis op een item met een groene regel "+X Attack Power" (bv. Heavy Earthen Gloves, +16 Attack Power). De
      MH-regel in de tooltip noemt nu "+16 Attack Power" bij het verschil. Staat er géén Attack Power in die regel, typ
      dan `/dump C_Item.GetItemStats(<itemlink>)` (shift-klik het item in de chat na de haakjes) en stuur de uitkomst:
      dan geeft het spel de sleutel ITEM_MOD_ATTACK_POWER_SHORT niet, en dat konden we niet meten.
- [ ] Een item met alleen Attack Power tegen een kaal item van hetzelfde slot: MH zegt nu "beter" (vroeger "niet beter").

## 14 dec (speelkaarten Druid, portie 3) — MIDNIGHT (`/reload` is genoeg)

Balance, Feral, Guardian en Restoration nagekeken tegen 12.1.7. Alleen te zien met een Druid van die spec.
- [ ] **Balance**: de kaart noemt nu "Eclipse" (niet overal "Solar Eclipse"). Stap 3: "Press Eclipse when you have
      Astral Power saved up". Is "Eclipse" in de kaart **goud of grijs**? Grijs = de addon denkt dat je hem niet hebt;
      meld het dan. De uitleg van stap 1 en de begrippen noemen Solar Eclipse én Lunar Eclipse apart.
- [ ] **Balance** stap 2: "Renew them just before Eclipse; inside it, only if one fell off."
- [ ] **Feral** stap 1 eindigt met "Took Incarnation instead of Convoke the Spirits? It takes over the first button".
      **Quiz Feral**: vraag 1 vraagt nu Berserk (vroeger nooit).
- [ ] **Feral** stap 2: "Feral Frenzy on cooldown too, inside Tiger's Fury when both are ready."
- [ ] **Feral** Druid of the Claw-regel: "now and then Ferocious Bite turns into Ravage" (Ravage is nu een link).
      **Guardian** idem: "Maul (or Raze) sometimes turns into Ravage … Use it soon, if you have Rage to spare."
      Gloeit de Ravage-knop in het spel? Meld het; dat kon niet gemeten worden.
- [ ] **Restoration** stap 1: Lifetreading is nu een link. AOE-uitleg: "Wild Growth heals several friends at once".
      **Quiz Restoration** vraag 2 vraagt nu Swiftmend (was Power of the Archdruid, een talent).
- [ ] **Unholy DK** stap 1: "…press that just before your big moment ends, then Putrefy." **Quiz Unholy** vraag 1
      vraagt nu Dark Transformation (vroeger nooit).
- [ ] `/mh playcards check`: "stamp only, still to recheck" is nu **27** (was 31).

## 14 dec (speelkaarten Warrior, portie 2) — MIDNIGHT (`/reload` is genoeg)

Arms, Fury en Protection nagekeken tegen 12.1.7. Alleen te zien met een Warrior van die spec (`/mh` → speelkaart).
- [ ] **Arms** stap 1: "Colossus Smash whenever it is ready, with Avatar if that is ready too". AOE-uitleg: "For a
      while, Sweeping Strikes makes your single-target hits…" (geen "next few" meer).
- [ ] **Fury** Slayer-regel: "Bladestorm when ready, right after a Rampage; early in Recklessness is best."
- [ ] **Protection** uitleg Shield Block: de zin "Pressing it while it is still up adds the time on" is weg. Uitleg
      stap 4 eindigt met "on a nearly dead enemy, use Execute instead".
- [ ] Wil je de weggehaalde Shield Block-zin terug? Test: druk Shield Block twee keer kort na elkaar. Staat de buff dan
      op ongeveer 12 seconden (in plaats van 6), meld het; dan zetten we de zin terug.
- [ ] `/mh playcards check`: "stamp only, still to recheck" is nu **31** (was 34).
- [ ] **Quiz Arms**, AOE-vraag: er staat nu "With the ______ talent, ______ becomes your main button". Het woord
      Cleave verklapt het antwoord niet meer. (Geldt voor elke quizvraag: staat de naam van het antwoord als gewoon
      woord in de zin, dan wordt die ook een streepje.)

## 14 dec (speelkaarten Mage, portie 1) — MIDNIGHT (`/reload` is genoeg)

Arcane, Fire en Frost nagekeken tegen 12.1.7. Alleen te zien met een Mage van die spec.
- [ ] **Arcane** stap 2: "Clearcasting lit up and fewer than 12 Arcane Salvo stacks (15 with Spellslinger)?"
- [ ] **Fire** "Mistake": spaar Fire Blast-charges pas als Combustion bijna klaar is. De quiz vraagt bij stap 5 nu
      Fireball.
- [ ] **Frost** AOE: Blizzard alleen als hij oplicht en instant is. "Mistake": de straal geeft 8 Freezing, max 20.
- [ ] Speel je Fire met **Frostfire**: gloeit de Frostfire Bolt-knop als hij instant is? (DB2 zegt ja, in het spel niet
      gezien.) Zo niet: meld het, dan past de HERO2-zin aan.
- [ ] `/mh playcards check`: "stamp only, still to recheck" is nu **34** (was 37).

## 14 dec (speelkaarten 12.1.7) — MIDNIGHT (`/reload` is genoeg)

Drie speelkaarten nagekeken tegen de 12.1.7-gidsen. Alleen te zien met een character van die spec (`/mh` → speelkaart).
- [ ] **Unholy DK**: stap 1 zegt nu dat je Blightfall drukt *vlak voordat Dark Transformation afloopt*, daarna Putrefy.
      Stap 3 begint met Festering Scythe. AOE zegt: tijdens Forbidden Knowledge pas vanaf 4 vijanden.
- [ ] **Holy Paladin**: de Herald of the Sun-regel zegt "the guides pick it for raid and M+". De uitleg van Holy Power
      noemt 4 knoppen die elk 1 punt geven.
- [ ] **Outlaw**: stap 4 vraagt "Have the Opportunity buff?" in plaats van "lit up".
- [ ] De **"waarom"-regels** (de uitleg onder elke stap) staan er weer, op ÁLLE kaarten (jouw keuze 1c: de andere 37
      kregen de stempel 12.1.7 zonder controle). Zie je ze niet: `/mh playcards check` en stuur de regel. Die toont nu ook
      "stamp only, still to recheck: 37" met de spec-nummers.
- [ ] **Unholy DK** stap 2 eindigt nu met Soul Reaper: "Enemy below 35% health? Soul Reaper. With the Reaping talent,
      also a few seconds after Dark Transformation starts."
- [ ] **Quiz Holy Paladin**: bij de vraag "Spend Holy Power on ______ (with Herald of the Sun: Eternal Flame)" staat
      Eternal Flame niet meer tussen de foute antwoorden.
- [ ] Alle spellnamen op de drie kaarten tonen een naam en icoontje (geen "?").

## 14 dec (drankjes en eten 12.1.7) — MIDNIGHT (`/reload` is genoeg)

Nagekeken tegen de 12.1.7-gidsen. Bijna alles bleef hetzelfde; dit is veranderd:
- [ ] Een **Unholy Death Knight** ziet in het consumables-bord als flask nu **Flask of the Shattered Sun** (was Flask of
      the Magisters; die staat nu als eerste alternatief).
- [ ] Een **Protection Paladin** ziet als flask nu **Flask of the Shattered Sun** (jouw keuze B), met Flask of the Blood
      Knights als eerste alternatief.
- [ ] Een **Arms/Fury Warrior, Affliction Warlock, Assassination Rogue of Devourer Demon Hunter** ziet bij de potions
      ook **Liquid Luster** als alternatief.
- [ ] Een **tank (Blood DK, Protection Paladin, Protection Warrior)** of **Devourer** ziet bij het eten ook
      **Champion's Bento** als alternatief. Een **Discipline Priest** ziet ook Loa's Gathering, Feast of Knowledge en
      Venom-Spiced Cutlets.
- [ ] Nieuwe items tonen een naam en een icoontje (geen "?"). Lukt dat niet, meld het item.

## 14 dec (icoontjes Doe dit nu) — FOREVER, ⚠️ HERSTART het spel (nieuwe plaatjes; `/reload` is niet genoeg)

Nieuw: jouw drie gekozen icoontjes staan nu vóór drie soorten regels in **Doe dit nu**.
- [ ] Heb je spells te leren: in het kleine **Doe dit nu**-venster staat het **trainer-icoon** (open boek met gouden
      veer) vóór "… new to learn now (…)".
- [ ] Heb je nog plek voor een beroep: het **beroepen-icoon** (hamer en groene flacon) vóór "You can still learn …
      main profession(s)".
- [x] (Rob, 14 dec, via Sparring 14-12: *"Eén tot en met vier zijn goedgekeurd"*, punt 1: herkenbaar) Past er een
      dungeon bij je level: het **dungeon-icoon** (poort) vóór "Dungeons for your level …".
- [x] (Rob, 14 dec, via Sparring 14-12, punt 3: groter op de Now-kaart) Open het overzicht (`/mh` → Now): dezelfde
      icoontjes staan vóór dezelfde regels, ook groot bij de bovenste regel.
- [ ] Zie je een **groen vierkant of een vraagteken** in plaats van het plaatje: dan is het plaatje niet geladen. Meld het
      (met screenshot).
- [x] (Rob, 14 dec, via Sparring 14-12, punten 1, 3 en 4: herkenbaar, groter, geen regels over elkaar)
      **Groter (14 dec, jouw "iets groter"; `/reload` is genoeg):** de icoontjes zijn nu ongeveer 1,5× zo hoog als de
      tekst (klein venster 16 px, regels op de Now-kaart 20 px, de grote bovenste regel 26 px). Is de dungeon-poort nu
      herkenbaar, en lopen de regels niet over elkaar?
- [x] (Rob, 14 dec, via Sparring 14-12, punt 2) Nieuw: het **trainer-boek** staat ook vóór "You can learn … weapon skill …" (de wapentrainer-regel).

## 14 dec (Druid als beer-tank) — FOREVER (`/reload` is genoeg), met je tank-Druid

Nieuw: je kunt bij Feral kiezen voor beer (tank). Kat blijft standaard.
- [ ] Typ `/mh direction`. Je ziet nu **vier** knoppen: Balance, Feral, Restoration en **"Feral: bear (tank)"**. Bij
      Feral staat nu "Do damage as a cat …". Kies de beer-knop. In chat staat "direction for this character: Feral …:
      bear (tank)".
- [ ] `/mh direction check` zegt onderaan: "Feral as a bear (tank): yes".
- [x] (14 dec: bevestigd met twee screenshots van Rob met de beer-keuze aan, via Sparring 14-12; niet met Robs eigen
      woorden) **Doe dit nu** → stats: "Stamina, then Armor, then Agility"
      (niet meer Agility/Strength zoals bij de kat).
- [ ] Heb je een talentpunt vrij: **Doe dit nu** noemt een beer-talent. `/mh talent` toont een beer-lijst (de bron
      noemt de beer).
- [ ] Muis over een item met veel **Stamina** of **Armor**: de groene regel zegt nu "beter" waar de kat "niet beter"
      zou zeggen. Daaronder een **lichtblauwe** regel: "As a cat (damage) this is not better." Die regel komt alleen
      als kat en beer het oneens zijn.
- [x] (14 dec: bevestigd met een screenshot van Rob via Sparring 14-12; daarna gerepareerd: "as a cat" noemt nu de kat,
      niet "bear (tank)") **Makkelijker (14 dec)**: muis over een stuk gear, typ dan `/mh geartip feral`. Chat zegt "as a cat: …" en "as a
      bear: …". Staat er bij de één BETTER en bij de ander "not better", dan hoort de lichtblauwe regel in de tooltip.
      Voorbeeld (AFGELEID): draag je de Bounty Hunter's Ring (+3 Agility, +1 Stamina), dan is een ring met alleen
      Stamina (+4) beter voor de beer en niet voor de kat.
- [ ] De groene regel zegt nu "main stats for a Druid, Feral …: bear (tank)" (komma, geen dubbele haakjes).
- [ ] Kies weer gewoon **Feral** (de kat): alles is zoals eerst; de lichtblauwe regel zegt dan "As a bear (tank) …"
      bij items waar de beer het anders ziet.
- [x] (Rob, 14 dec, screenshot via Sparring 14-12) **Doe dit nu → Coming up (next 3 levels)**: met je Druid van 22
      staat daar **geen** regel "For Feral …: Primal Bite (… level 40)" meer.
- [ ] Zelfde regel **vanaf level 37**: dan komt "For Feral …: Primal Bite (… level 40)" wél onder Coming up. Zo'n
      talentregel komt alleen als het talent binnen 3 levels valt; geldt voor elke class.
- [ ] Open vraag (alleen jij kunt dit zien): in **Dire Bear Form** (vanaf 40), wordt de groene "+armor" op een item ook
      groter in je armor-cijfer, of alleen de gewone armor? Meld wat je ziet.

## 13 dec (rechtsklik → "Switch this off") — BEIDE spellen, ⚠️ HERSTART nodig (nieuw bestand)

Nieuw: rechtsklik op een MH-kaart of -venster op je scherm geeft een menuutje.
- [ ] Forever: rechtsklik op het **Doe dit nu**-kaartje. Je ziet een menu met de naam van de instelling, "Switch this
      off" en "Show this setting".
- [ ] Kies **Show this setting**: de instellingen gaan open, liefst op die regel.
- [ ] Kies **Switch this off**: het kaartje gaat weg en midden-onder op je scherm staat een regel: "… is off now. To turn
      it back on: type /mh settings -> … -> …". Volg die weg en zet het weer aan.
- [ ] Forever: zelfde bij een kaart uit Quiet helpers, bv. de **dreigingsmeter** in een groep of het **class-quest-
      venster**. De regel noemt dan "/mh -> the gear button -> Quiet helpers -> …".
- [ ] Midnight: rechtsklik op een **toast** (bv. een rare-melding): alleen die soort gaat uit (rare alerts), niet alle
      toasts.
- [ ] `/mh switchoff` toont welke kaarten het menu al hebben (een kaart krijgt het pas als hij één keer getoond is).
- [x] (Rob, 14 dec via Sparring 14-12: *"Dit klopt nu"*) **14 dec, reparatie na Robs test** (`/reload`): na **Switch this off** op het Doe dit nu-kaartje staat de keuze in
      de instellingen (Blizzard-paneel, kop Midnight Helper) nu op **off**, niet meer op "always". `/mh switchoff` toont
      per kaart "saved … , Blizzard panel …"; die twee moeten gelijk zijn (anders staat er rood DIFFERENT).
- [x] (Rob, 14 dec via Sparring 14-12: *"hij sprong naar de regel"*) **14 dec**: **Show this setting** in Forever opent het instellingenpaneel en springt (hopelijk) naar die regel. Niet
      zeker of de Forever-client dat kan; springt hij niet, meld het. `/mh switchoff` zegt onderaan wat MH vroeg.
- [ ] Linksklik op die kaarten doet nog precies wat het deed.

## 13 dec (Priest: Vampiric Embrace op 25) — FOREVER, met een Shadow-Priest

- [ ] **Shadow-Priest van 25: heb je Vampiric Embrace al?** (Talentvenster, zonder de Legacy-perk Talented.) MH zegt
      nu 25 (How you play → Priest); de spell-tooltip zegt 30. Lukt het niet op 25-29: meld het, dan gaat het terug.
- [ ] Shadow-Priest: "Doe dit nu" noemt het volgende talent. Op 20 moet dat **Mind Flay** zijn, op 25 **Vampiric
      Embrace**, op 40 **Shadowform**. Wand Specialization komt pas daarna (41-42). `/mh talent` toont de hele lijst
      met "can buy".
- [ ] In Shadowform: zet de Shadowform-toets het ook UIT als je hem nog eens indrukt? (MH zegt nu: rechtsklik op het
      icoon rechtsboven.) Meld wat je ziet.
- [ ] Keys/macro's → Renew-macro, tooltip: "Shift = Rank 5 (from level 32; cheaper than your top rank from level 38)".

## 13 dec (Druid-controleronde) — FOREVER (`/reload` is genoeg), met een Druid

Tekst + één macro. Alleen te testen met een Druid; heb je er geen, sla over.
- [ ] Hoofdvenster → Keys/macro's: **Innervate** (level 40). Ga in **Moonkin Form** staan en druk de macro: je blijft
      Moonkin en Innervate gaat af. In Bear/Cat Form: je gaat uit de form en Innervate gaat af. `/mh macros check`
      toont de macrotekst (`/cancelform [noform:N]`).
- [ ] Tooltip van de macro's Heal Touch, Wild Buffs, Travel, Innervate, Moonkin Heal: de nieuwe zinnen
      ("Ctrl = Rank 4 (from level 20 …)", "Thorns (from level 6) … from a book at level 50", "in the same place",
      "Moonkin Form stays", "within 10 seconds").
- [ ] How you play → Druid: Shift-E noemt ook "Walk on Air for a Skyborne"; Furor "with all 5 points"; Gift of the
      Wild-boek "not bound … Auction House"; "Your weapon counts in a form" noemt auto attack en enchants/procs.
- [ ] Wapen-advies (startpagina / Doe dit nu / How you play → Which weapon?): geen "a two-hander almost always wins"
      meer, wel "some staves have about a quarter less … compare the number".

## 13 dec (FAQ_A16) — MIDNIGHT (`/reload` is genoeg)

- [ ] FAQ, vraag over de upgrade-melding in je tassen: het antwoord zegt "Type /mh pickup off. /mh pickup on brings it
      back." (geen instelling meer: die bestaat alleen in Forever). Typ `/mh pickup off`, dan `/mh pickup on`: chat
      bevestigt beide.

## 13 dec (pull-lampje tekst) — FOREVER (`/reload` is genoeg)

Alleen tekst. Het lampje staat boven je target, de tekst zei "naast je target frame".
- [ ] Settings → Quiet helpers: de schakelaar heet "Pull light above your target". Muis erop: de uitleg zegt "on top of
      its nameplate (no nameplate showing: above your target frame)".
- [ ] Als de New choices-kaart "pull light" nog komt: daar staat "a small light above the monster you target".

## 12 dec (laat: pull-lampje standaard uit) — FOREVER (`/reload` is genoeg)

Rob: *"Kan je dat standaard uitzetten als mensen dat krijgen, en dat we gewoon een melding gaan maken van: 'Hey, dit is
nieuw. Wil je het aan of wil je het uit hebben?'"*
- [ ] Na `/reload`: het lampje naast je target is **weg** (ook bij jou: "aan" werd vroeger niet opgeslagen, dus jij staat
      nu ook op uit). `/mh pull` zegt "switch off".
- [ ] Het venster New choices komt (buiten een gevecht en buiten een dungeon) met de kaart **"Pull light next to your
      target"** en de knoppen On / Off. Kies On: het lampje komt terug. `/mh new` toont de kaart ook.
- [ ] Quiet helpers: de schakelaar "Pull light next to your target" staat er nog en volgt je keuze.

## 12 dec (avond: rust in dungeons, Samtat) — FOREVER en Midnight (`/reload` is genoeg)

Speler Samtat (Discord): *"when i get lvl in dungeon, addons shouldn't interrupt tanking with popups"*.
- [ ] Raap in een dungeon (tussen twee pulls) een item op dat beter is dan wat je draagt: **geen venster** "Upgrade in
      your bags", wel één chatregel. Loop de dungeon uit: dan komt het venster (één keer).
- [ ] In de dungeon `/mh calm`: "popups and windows: waiting: in an instance (party)" en een regel "waits:
      pickup-upgrade (… upgrade(s) in your bags …)".
- [ ] Krijg je in een dungeon een tas of kistje: de knop "open dit" (met geluid) komt pas als je buiten bent.
- [ ] Na een MH-update inloggen of `/reload` in een dungeon: het venster New choices / What's new komt pas buiten.
- [ ] Buiten een dungeon en buiten een gevecht werkt alles zoals altijd (venster meteen).

## 12 dec (wapenvaardigheden, alle classes) — FOREVER (`/reload` is genoeg)

Rob via Sparring: *"Het is natuurlijk onzin dat we dat op deze manier doen."* Nu telt "Doe dit nu" alleen de wapens die
bij je richting passen.
- [ ] Hunter met richting Beast Mastery die nog wapens kan leren: "Doe dit nu" zegt **"You can learn 1 weapon skill that
      fits Beast Mastery (player guides)."** (of "%d weapon skills"), met daaronder een **kleine grijze regel** "N others you
      can also learn, but you do not need them." Kijk in het losse Doe dit nu-venster én op de Nu-pagina.
- [ ] Een character waarvan niets past (bv. Hunter die al alle afstandswapens kent): **geen** wapenregel in "Doe dit nu".
      Op de startpagina, bij de trainer: "You can learn N new weapon skills now. According to player guides, <richting>
      does not need a new one." met de knop Weapon trainers.
- [ ] Caster of Druid met een richting: geen wapenregel in "Doe dit nu"; startpagina: "… You only need one for a weapon
      you will use."
- [ ] Een character zonder gekozen richting: de wapenregel staat bij de **tips** (onderaan, het venster komt er niet
      vanzelf door): "… Pick your direction in How you play to see which fit."
- [ ] `/mh weapons check`: onderaan de regel "do-this-now weapon line: …" met de reden.
- [ ] **Prijs meten:** open één keer een wapenmeester (bv. Woo Ping in Stormwind of Hanashi in Orgrimmar), typ daarna
      `/mh weapons check`. Achter elke rij staat nu "c<koper> L<level>" (1000 = 10 silver). Stuur ons die regels of doe
      `/reload` (dan lezen wij ze uit de SavedVariables). Tot dan noemt MH **geen getal**: het wapenvenster zegt "it costs
      some money". Na het openen van die wapenmeester staat er voor zijn wapens "It costs about <prijs>".

## 12 dec (aspect-knop, Hunter) — FOREVER, Hunter (`/reload` is genoeg)

- [ ] Cast Aspect of the Hawk, daarna Aspect of the Cheetah, en zet hem uit. Muis op de aspect-knop: **"Why Aspect of
      the Hawk: it is the last fighting aspect you cast."** (niet meer "the one you cast last").
- [ ] De fout van vandaag (na een gevecht bood de knop Monkey aan): gebeurt het weer, typ dan meteen `/mh buffs`. Onder
      de aspect-regel staat **"remembered: … ; changed by: …"**: welke spell (naam + id) het onthouden aspect veranderde,
      hoe laat, en of dat **IN A FIGHT** was. Stuur ons die regel.

## 12 dec (Shaman-controleronde) — FOREVER, Shaman (`/reload` is genoeg)

Helpers keken alle Shaman-teksten na (3 stukken × 2), daarna een derde check en een releasepoort (0 fouten). Dit veranderde.
- [ ] "How you play" → Shaman: Stoneskin Totem "you and your group near the totem take less Physical damage, such as melee
      hits"; Ghost Wolf-fout "cannot be cast in wolf form: leave it first … (instant with the Improved Ghost Wolf talent)".
- [ ] Elemental en Enhancement, regel "50:": "stronger ranks of your spells, for example …", zonder Earth Shock (die
      wordt pas op 60 weer sterker).
- [ ] Restoration: "remove Poison and Disease from friends, but no curses and no magic (Purge only takes magic off an enemy)".
- [ ] Macroteksten (Toetsen & macro's): Riptide "while it lasts, your Chain Heal on them heals more"; Fire Nova "Shift =
      drop a Searing Totem, then press again without Shift"; Earthbind en Flame Shock-swing "(all shocks share one
      6-second cooldown)".
- [ ] Enhancement onder level 15 (zonder Mental Dexterity): "Doe dit nu" en de groene tooltipregel noemen alleen
      **Strength**. Met Mental Dexterity: "Strength, then Intellect". Op een Ret Paladin vanaf Champion of the Light (35):
      "Strength and Intellect count the same". Klopt het niet: `/mh donow check`, regel "later: … ON/off, …".
- [ ] Ghost Wolf, even proberen: druk in wolfsvorm op Healing Wave. Gaat de wolf weg, of krijg je een rode foutmelding?
      (Zeg welke; de tekst dekt nu allebei.)

## 12 dec (avond: Nu-pagina ververst vanzelf) — FOREVER (`/reload` is genoeg)

Rob, letterlijk: *"ik heb de tas gewisseld maar dt blijft in het scherm staan, kan dat dynamisch worden geupdate ??"*
- [ ] Open het grote venster op **Nu**, laat het open en wissel de tas (knop **Wissel**, of zelf slepen). Binnen een halve
      seconde is de tas-regel in "Doe dit nu" weg.
- [ ] Zelfde met een upgrade aantrekken (de regel "Aantrekken" verdwijnt) en na de trainer (wapenvaardigheden of nieuwe
      spells: de regel verandert of verdwijnt).
- [ ] Blijft een regel toch staan: typ `/mh donow why`. De regel "Now page (overview): …" zegt wat er gebeurde.

## 12 dec (Warlock- en Paladin-controleronde) — FOREVER (`/reload` is genoeg)

Twee helpers keken alle Warlock- en Paladin-teksten na, daarna een derde check en een releasepoort. Dit veranderde.

**Warlock**
- [ ] "How you play" → Warlock: Inferno (class quest in Felwood, alleen buiten, 5 minuten, daarna Subjugate Demon),
      Curse of Tongues "(from 26)", Fear-fout "Curse of Recklessness does not help here", Amplify Curse "50% … or Curse of
      Exhaustion 20%; within 30 seconds", Fel Domination "6 seconds … 50% less mana … cooldown 5 minutes".
- [ ] **Demon Sac-macro** (Demonology): zonder het talent Demonic Pact staat er "(from level 40)" en maakt MH hem niet.
      Met Demonic Pact: offer je demon en druk een ANDERE toets dan die demon (geen toets = Imp, Shift = Voidwalker, Ctrl =
      Succubus, Alt = Felhunter, net als je Summon-macro). Kijk of de buff van 2 uur blijft staan.
- [ ] MH-macro's (muis op de knop): Fear "(then your demon comes back first)", Demon Button "Careful with the Voidwalker",
      Summon "Fel Domination too (a talent, from level 25)".
- [ ] Gnome-Warlock met Eureka: zet Immolate op een oefenpop, met en zonder Eureka. In het combat log: de eerste klap
      hoort 10% hoger, de brand-tikken gelijk. (Helpers: AFGELEID uit de data.)
- [ ] Een Firestone of Spellstone op je wapen, daarna een wizard oil erop: blijven ze allebei staan? (Blizzard 7 okt zegt ja.)

**Paladin**
- [ ] "How you play" → Paladin: Purify "one poison and one disease (not magic, not curses)", blessings "the long ones
      (Might, Wisdom, Kings) last 60 minutes", Hall of Thanes "(in an Alliance city, open to both) from 13" (ook bij de
      Druid).
- [ ] Blok-uitleg (muis op de toets): X Templar's Bulwark "not within a minute of Z …", Ctrl-R Divine Intervention "YOU
      die …", 4 "Hammer of Wrath (44) … before 44 Exorcism (Undead and Demons only)".
- [ ] **Light's Vigil-macro** (Holy, vanaf 40): Shift ingedrukt zonder doel en zonder muis-over = Holy Shock op jezelf
      (vroeger Light's Vigil).
- [ ] **Ret-Paladin, quest-beloning** (Rob koos "Wissel op 35"): onder 35 wint een item met Strength van een item met
      evenveel Intellect. Vanaf Champion of the Light (35) tellen ze even zwaar. Geldt met en zonder gekozen richting.
- [ ] **Hammer of the Righteous** (Prot, 40+): typ `/dump IsPlayerSpell(407632)`. true of false? Hoe je hem leert, weten we
      niet. De macro heeft geen Shift meer (Holy Strike deelt dezelfde cooldown).

## 12 dec (Mage-controleronde) — FOREVER, Mage (`/reload` is genoeg)

Twee helpers keken alle Mage-teksten na, daarna een derde check en een releasepoort. Dit veranderde.

- [ ] "How you play" → Arcane, regel "10:": Improved Channeling "(5 points; with all 5, Arcane Missiles is no longer cut
      short … 70% chance …)".
- [ ] MH-macro's (muis op de knop): Arcane Wrath "Presence of Mind (from level 30) … Arcane Power (from 40)", Ice Block
      "Cold Snap (Frost talent, from level 30)", Ice Lance "Cone of Cold (from level 26)", Arcane Power "then Arcane Blast
      if you have it (Arcane Blast waits until a channel ends)".
- [ ] **Arcane Wrath-macro** (Arcane, vanaf 25): druk hem twee keer snel achter elkaar zonder Presence of Mind. Je cast
      gaat gewoon door (vroeger brak de tweede druk hem af en begon hij opnieuw). Druk je hem midden in een Frostbolt, dan
      wacht hij nu tot die klaar is.
- [ ] **Arcane Power-macro zonder Arcane Blast** (alleen als je Arcane Power hebt maar Arcane Blast niet koos): het icoon
      is Arcane Power en de macro geeft geen foutregel. Druk hem ook twee keer: blijft de Arcane Power-buff staan?
- [ ] Wapen-advies (FWADV, Mage-scrolls): "…a few a dagger, and one (Scroll of Imbue Spark) a sword."
- [ ] Mage zonder gekozen richting, een item met Intellect en een met Spirit: ze tellen nu even zwaar (zoals al in elke
      richting).

## 12 dec (Warrior-controleronde) — FOREVER, Warrior (`/reload` is genoeg)

Twee helpers keken alle Warrior-teksten na, daarna een derde check en een releasepoort. Dit veranderde.

- [ ] "How you play" → "Level and tank as a Warrior": dungeons in deze volgorde: Ragefire Chasm 13, Hall of Thanes 13
      ("in an Alliance city, open to both"), **Wailing Caverns 15, Deadmines 17**. En: "Defensive Stance raises all your
      threat by **80%**". Kijk in de dungeonzoeker of WC echt op 15 en DM op 17 openstaat.
- [ ] Class-blok, toets F1: Bloodrage "costs 20% of your base health". Arms-regel "20:": Spearing Strike "Battle Stance
      only … Giants, Dragonkin and mounted enemies, and it knocks riders off their mount".
- [ ] MH-macro's (muis op de knop): Taunt "Mocking Blow (from level 16)", Revenge "Shield Block (from level 16 …)",
      Shield Bash "Pummel in Berserker Stance (from level 38)", Mortal Strike "(Battle or Berserker Stance)", Death Wish
      "Bloodrage (costs some health)".
- [ ] **Charge-macro met Vanguard** (Protection-talent, vanaf 25): sta in Defensive Stance, buiten gevecht, doel op
      afstand. Eén druk = Charge, en je **blijft** in Defensive Stance (vroeger wisselde hij eerst naar Battle Stance).
      Zonder Vanguard wisselt hij nog wel eerst naar Battle Stance.
- [ ] Blok in 12x4 (`/mh block style 12x4`), Battle Stance, Arms met Spearing Strike: hij staat op **Shift-C**.
- [ ] **Disarm op een beest** (Defensive Stance): lukt dat? Onze tekst zegt nu "It only works on an enemy that holds a
      weapon (most beasts do not)". Die regel komt uit de oude game; voor Forever niet gemeten.
- [ ] Wapen-advies (FWADV, Arms): de Weaponmaster-link toont het talent uit je Arms-boom (id 1290261).

## 12 dec (Rogue-controleronde) — FOREVER, Rogue (`/reload` is genoeg)

Alleen lezen, behalve de laatste.

- [ ] "How you play" → Assassination, regel "30: Venom …": Seal Fate "can give you an extra point (a 33% chance per
      talent point, so always with all 3)".
- [ ] MH-macro's (muis op de knop): Opener noemt de levels (Ambush 18 met een dagger, Cheap Shot 26, Garrote 14). Pick
      Pocket: "Cheap Shot (from level 26; Shift = Garrote, from 14)". Stealth: Sprint "from level 10". Finisher: Slice and
      Dice "from level 10". Cold Blood: "(once you have Mutilate)".
- [ ] "Which weapon?": Mutilate "level 40 at the earliest, up to 5 levels sooner with the Legacy perk Talented".
      Subtlety: "Hemorrhage hits harder with a dagger equipped, Ghostly Strike with one in your main hand".
- [ ] Kies de richting Assassination. Bovenaan "How you play": de Mutilate-regel noemt "at the earliest at level 40". Heb
      je de Legacy-perk Talented, dan staat daar een lager level (40 min je Talented-rang).
- [ ] **Gif-knop** ("buff ontbreekt", wapen zonder gif): draag Instant Poison én een Crippling of Mind-numbing Poison.
      De knop biedt Instant Poison aan (daarna Deadly), niet de andere.
- [ ] Gif + steen: zet eerst een Sharpening Stone op je wapen. Biedt de knop daarna nog een gif aan? (MH denkt nu "er zit
      al iets op". "Wat is wat" zegt dat gif en steen samen kunnen.) Meld wat je ziet.
- [ ] MH-macro's: Blind zegt "Blind costs a Blinding Powder", Preparation "Vanish costs a Flash Powder". "Wat is wat" →
      Poisons noemt nu ook Crippling Poison (50% trager lopen, 12 seconden).
- [ ] Druid (tank): "How you play" → Bear, regel 5: Lacerate "build it to 5 stacks, then keep casting it as your filler".
- [ ] Test (als je een Rogue met Mutilate hebt): dolk in de main hand, zwaard in de off-hand. Werkt Mutilate? Onze
      tekst zegt van niet ("needs a dagger in each hand"). Meld wat je ziet.

## 12 dec (Hunter-controleronde: zes reparaties) — FOREVER, Hunter (`/reload` is genoeg)

Twee helpers keken alle Hunter-teksten na. Dit is wat er veranderde.

- [ ] **Drankje op Ctrl-Z.** Draag een zwak en een sterk drankje (bv. Minor Healing Potion én een Rejuvenation Potion of
      Restored Healing Potion). Je ziet op Ctrl-Z het drankje dat het meeste geneest, niet het eerste uit de lijst.
      Restored geneest 30% van je max leven: hoe meer leven je hebt, hoe eerder hij wint.
- [ ] **Mana-drankje** (12 x 4-blok, met mana): hetzelfde. Restored Mana Potion geeft 20% van je max mana en wint als
      dat meer is dan je andere mana-drankje. Een Rejuvenation Potion telt nu ook mee voor mana.
- [ ] **Discolored Healing Potion**: telt nu op wat er netto overblijft (25%; de rest komt terug als schade). Een Major
      Discolored wint dus van een Greater Healing Potion, maar niet van een Superior.
- [ ] **Aspect-knop** (het knopje "buff ontbreekt"). Zet Aspect of the Cheetah aan en daarna weer uit (of klik hem weg).
      De knop biedt nu Aspect of the Hawk (of Monkey) aan, nooit Cheetah of Pack. Met Cheetah AAN zeurt de knop niet.
      Muis op de knop: de lijst "andere keuzes" noemt Cheetah en Pack niet.
- [ ] **Pet-macro "Pet Care"** (MH-macro's): de uitleg zegt nu "Pet dead: hold Shift for Revive Pet". Klopt dat met wat
      de knop doet als je pet dood is? (Zonder Shift probeert hij Call Pet.)
- [ ] **Melee-macro**: uitleg zegt "…and Raptor Strike on your next swing" (niet meer "otherwise").
- [ ] "How you play" → Hunter: in "What comes later" staat nu **Volley** op 40. Marksmanship: Rapid Fire zegt "Rapid
      Killing makes it shorter"; Trueshot Aura zegt "party or raid within 45 yards". Survival: "From 30, in the row of
      Strider Kick: Expose Prey, …". Beast Mastery: Rapid Fire ook met "Rapid Killing makes it shorter".
- [ ] Wapenadvies (Which weapon?): de bow/gun-zin noemt nu ook Serpent Sting en "your other shots". "Wat is wat" →
      reagents: "arrows (bow or crossbow)".

## 12 dec (class tuning van 7 dec) — FOREVER (`/reload` is genoeg)

Blizzard veranderde op 7 dec een paar class-spells. Zes zinnen in "How you play" zeiden daardoor iets wat niet meer klopt.
Alleen lezen, niets te doen in een gevecht.

- [ ] Rogue: "How you play" → Assassination, regel "40: Mutilate" zegt **50%** meer schade op een vergiftigde vijand.
      Subtlety, regel "30: Hemorrhage …" eindigt met Boot Knife: "…your next finisher costs 10 Energy less."
- [ ] Paladin: "How you play" → regel "Seal of Fury (10)" zegt "an absorb shield as big as the seal's Holy damage". Het
      wapenadvies voor tanken (Which weapon?) zegt hetzelfde, zonder "small".
- [ ] Shaman: "How you play" → Elemental "40: Lightning Mastery … cooldown **2 minutes**". Eerste regel van Elemental noemt
      Call of Thunder vanaf 30. Enhancement: "The stacks only work for Lightning Bolt (faster, cheaper and stronger)".

## 12 dec (ijsmuur Flooded Chamber, na de hotfix van 7 dec) — MIDNIGHT (geen code veranderd)

Onze tip zegt: alleen vuur smelt de ijsmuur, ook de Omnium Folio-rune Rune of Unleashed Fire. Twee onderzoeksrondes
vonden geen hotfix die dat verandert. Eén keer in het spel kijken is het enige echte bewijs.

- [ ] Labyrinth of Kindo'jan, kist in de Flooded Chamber. Kies in je Omnium Folio de Core Rune **Rune of Unleashed
      Fire**. Duik in de ingang onder water. Target de **Ice Wall** en val aan met iets dat GEEN vuur is. Wacht tot de
      rune afgaat. Valt de muur? Dan klopt de tip nog. Blijft hij staan, ook na een minuut? Meld het: dan past de tip niet meer.

## 12 dec ("I have 30 minutes" vinkt zelf af) — FOREVER (`/reload` is genoeg)

Rob, 11 dec: *"wanneer ik dingen inlever of doe onderweg terwijl ik hem open heb staan, dan wordt hij niet afgevinkt."*

- [ ] Typ `/mh time 30` en laat het venster open staan. Maak een quest uit de lijst af (alle doelen klaar). Binnen een
      seconde krijgt de "Do:"-regel van die quest een groen vinkje en wordt grijs; zijn "Way"-knop verdwijnt.
- [ ] Lever een quest uit de lijst in. Zijn "Hand in:"-regel krijgt een vinkje. De gele regel springt naar de eerste
      stap die nog open staat.
- [ ] Gooi een quest uit de lijst weg (abandon). Die regel wordt grijs, zonder vinkje.
- [ ] Alles gedaan en je loopt de herberg in (rusten): de laatste regel "End at the inn" krijgt ook een vinkje.
- [ ] Het venster schuift NIET om terwijl het open staat. Dicht en opnieuw open (`/mh time 30`) = een nieuw plan.
- [ ] Met het venster open: `/mh time check` zegt onderaan "open window (30 min): N of M steps ticked off" en per stap
      open/done met de reden.

## 12 dec (FAQ-tab "Questions") — MIDNIGHT + FOREVER (⚠️ nieuw bestand: spel HERSTARTEN, `/reload` is niet genoeg)

Rob: *"Tab in het MH-venster"*.
- [ ] **Midnight: `/mh` → zijbalk Tools → "Questions"** (of typ `/mh faq`, of zoek "faq" in de zoekbalk). Bovenaan de
  Discord-link in een vak: klik erin, Ctrl+C, plak hem ergens: het is de goede link. Klik op een vraag: het antwoord klapt
  open, "+" wordt "-"; nog een klik = dicht. 23 vragen; geen Forever-vragen (11-13).
- [ ] **Midnight, Tools-kamer:** er staat een kaart "Questions" tussen de kaarten.
- [ ] **Forever: `/mh` → tab "Questions" rechts, onder Characters** (of `/mh faq`). Zelfde werking; 23 vragen, de
  Midnight-vragen (balken, gear, vensters) staan er niet in. De rij tabs past nog in het venster.
- [ ] **In het Nederlands** (`/mh lang nl`): tab "Vragen", alle vragen en antwoorden in het Nederlands. Even in een andere
  taal kijken mag: de knopnamen in de antwoorden moeten de namen zijn die je in die taal ziet.
- [ ] **Forever, reset-vraag (K3):** onderaan de popup staat nu dat "Only settings" de Quiet helpers-schakelaars laat staan.

## 12 dec (checkup, blok K: back-ups, aanbevolen, reset, Vault) — MIDNIGHT + FOREVER (`/reload` is genoeg)

Robs keuzes: K1 *"Alleen actieve layout (Aanbevolen)"*, K2 *"Nee, laten staan (Aanbevolen)"*, K3 *"Ja, met twee keuzes
(Aanbevolen)"*, K4 *"Alleen popup + icoon (Aanbevolen)"*.
- [ ] **K1, typ `/mh editmode`:** de chat noemt nog al je layouts. Na een `/reload` is het bestand
  `WTF\Account\…\SavedVariables\MidnightHelper.lua` kleiner (alleen je actieve layout wordt bewaard).
- [ ] **K1, toetsenblok (Midnight, op een layout van jezelf):** zet het blok neer, `/reload`, verplaats daarna je minimap in
  Edit Mode, druk dan "Put <layout> back". Je balken staan weer zoals vroeger, en je minimap blijft op de NIEUWE plek.
  `/mh editmode` noemt onderaan "key block way back: <naam> (N changed system(s))" zolang het blok staat.
- [ ] **K2, Instellingen → "Set everything to recommended":** staan "Speak the cast name" of "Accessible danger
  alert" aan, dan blijven ze aan. Zelfde met de knop "Back to recommended" van één blok. De tooltip noemt het nu.
- [ ] **K3, Midnight: Instellingen-tab helemaal onderaan → "Reset Midnight Helper":** een vraag met "Only settings",
  "Cancel" en "Also my data". "Only settings" = alles terug op de beginstand (taal en toegankelijkheid blijven), regel in
  chat met het aantal. ⚠️ Test "Also my data" alleen op een test-account: het vraagt nog één keer, wist dan alles behalve
  taal, toegankelijkheid en de weg terug voor balken/toetsen, en laadt opnieuw.
- [ ] **K3, Forever: tandwiel → Quiet helpers, helemaal onderaan:** kop "Start over" met dezelfde knop. Zoek "reset" in
  de zoekbalk: hij vindt hem. ⚠️ "Only settings" zet in Forever alleen de instellingen uit Blizzards lijst terug, niet de
  losse Quiet helpers-schakelaars (die hebben geen vastgelegde beginstand). De vraag-popup zegt dat nu in Forever met een
  extra zin onderaan.
- [ ] **K4 (nieuw character of nieuwe installatie):** op Vault-dag alleen de popup en de minimap-regels; geen chatregel
  en het minimap-icoon pulseert niet. Bestaande spelers: alles blijft zoals het stond. "Set everything to recommended"
  zet chat en pulseren nu UIT.

## 12 dec (checkup, blok F: Forever-overzicht en vensters) — FOREVER (`/reload` is genoeg)

Rob: *"Alles meteen laten bouwen"*.
- [ ] **Professions-venster, Herbalism of Mining → knop "Gathering loop":** na een klik staat ONDER de knop wat er
  gebeurt ("Gathering loop: N spots …", of "No spots you can gather on this map yet …"). Stopt het rondje (jij, of een
  andere pijl neemt het over), dan staat daar "Gathering loop stopped." Geen plekken op deze kaart = de knop is grijs;
  muis erop = waarom.
- [ ] **Tandwiel → Commands:** klik op een regel = het commando staat in je chatvak (nog niet verstuurd). Muis erop = het
  hele commando. Typ iets onzinnigs in het zoekvak: "Nothing found. Try another word." Spaties voor/achter maken niet uit.
- [ ] **Typ `/mh keys`** (een Midnight-commando): de melding zegt nu ook "In WoW Forever, try /mh mykeys." Zo ook
  `/mh quest` → /mh stuck, `/mh gear` → /mh geartip, `/mh zone` → /mh zonetip, `/mh bosscard` → /mh bosses,
  `/mh fp` → /mh flighttimer.
- [ ] **Tandwiel → Quiet helpers:** nieuwe koppen "While levelling", "Buffs for your group" en "Professions and
  gathering". Blessing-tip en blessing-knop staan bij elkaar; verzamelplekken en de erts/kruid-icoontjes ook. Zoek
  "sparkle" in de zoekbalk: hij springt nog steeds naar de goede schakelaar.
- [ ] **Quiet helpers in het Duits/Russisch:** de inleiding bovenaan loopt niet meer onder de lijst.
- [ ] **Richting-venster** (`/mh direction`): met een lange tekst staat alles netjes onder elkaar, de knoppen onderaan
  blijven vrij. "No choice" staat er alleen als jíj de richting koos (niet als je talenten beslissen).
- [ ] **Eerste talentpunt** op een nieuw character: How you play en /mh weapons tonen meteen de richting (geen chatregel
  bij inloggen).
- [ ] **Zoekbalk:** zoek een item uit de bazengids (bv. een wapen uit Deadmines): de gids opent op die dungeon, het item
  staat blauw gemarkeerd met ">" en is in beeld. Zoek een dungeon: de drie regels eindigen nu verschillend
  ("Dungeons & group" / "Way" / "Boss guide").
- [ ] **Tandwiel → klik nog eens:** je gaat terug naar de pagina waar je was (niet altijd naar Now).
- [ ] **Kopjes in hoofdletters in het Frans/Duits/Russisch** (bv. de Quiet helpers-koppen): letters met accent en
  Russische letters staan nu ook in hoofdletters.
- [ ] **Overzicht-tabs rechts:** met Characters open (4 sub-tabs) past de kolom nog in het venster.
- [ ] **Verzamelplekken-minikaart** direct na een laadscherm: de stipjes komen binnen een paar seconden (gaf soms de hele
  sessie niets).

## 12 dec (checkup, blok M deel 2: uitleg, gevecht, meldingen) — MIDNIGHT (`/reload` is genoeg)

Rob: *"Alles meteen laten bouwen"*.
- [ ] **Instellingen van MH, muis op "Window scale" (bazenvenster), "Open Midnight Helper on login", "Compact mode" en
  "Stat profile" (Vault):** elk heeft nu een uitleg. Bij Compact staat dat het venster ook 8% kleiner wordt.
- [ ] **Muis op "Speak the cast name"**, "Guide tab" en "Enable vault reminders": gewone woorden, geen vaktaal meer.
- [ ] **Sub-opties** (bv. "Speak the cast name" onder Combat Safety, of de vault-keuzes): in de uitleg staat
  "Only works while "…" is on." Dat zie je zowel in MH's eigen instellingen als in Blizzards scherm
  (Esc → Options → AddOns → Midnight Helper).
- [ ] **Muis op "Accessible danger alert"**: de tekst noemt nu de ene debuff die hij kent (Devouring Rift, Mythic+).
  Druk op Preview: de melding staat netjes in het zwarte vak, ook als de tekst lang is.
- [ ] **In gevecht** Ctrl+klik op een achievement-kaartje: er opent niets, chat zegt "Can't open that window during combat".
  Buiten gevecht opent het gewoon.
- [ ] Macro-gebruikers: `/run MidnightHelper_ToggleDelvesDashboard()` opent/sluit Delver's Journey (de oude naam
  `ToggleDelvesDashboard` zet MH niet meer neer).

## 12 dec (checkup, blok M deel 1: instellingen en knoppen) — MIDNIGHT + FOREVER (`/reload` is genoeg)

Rob: *"Alles meteen laten bouwen"*.
- [ ] **Instellingen van MH → "Set everything to recommended"**: er komt eerst een vraag met het aantal instellingen.
  Ja = rechts van de knop staat "N settings put back to recommended." Muis erop = uitleg.
- [ ] **Instellingen → Window size** (onder Text size): schuif = het MH-venster wordt groter/kleiner. Ctrl+klik op de
  regel = terug naar 100%. **Shift + muiswiel** boven het venster: bovenin staat even "Window size: 105%".
- [ ] **"Set everything to recommended"** laat nu ook "Home solo", "Several windows" en "Windows per character" staan.
- [ ] **`/mh help`** (of `/mh ?`): Midnight = de Tools-tab (onderaan alle commando's); Forever = de Commands-pagina.
  **`/mh blabla`** zegt nu kort: "Unknown command "blabla". Type /mh help."
- [ ] **Instellingen → Advanced**: "Reset boss window", "Reset toast", "Panels back" en "Reset nudges" zeggen 2 s
  "Done". **"Forget rare models"** vraagt eerst.
- [ ] **Lange knopteksten** (bv. in het Duits of Russisch) passen nu: knoppen in de instellingen, "Open" in Tools en
  "Done" van `/mh move` groeien mee. Muis erop = de hele tekst.
- [ ] **Nieuwe speler (test met `/mhfirstrun reset`, dan uitloggen/inloggen):** de welkom-popup komt; druk Esc. Log
  opnieuw in: hij komt nog één keer. Daarna niet meer. In een dungeon of gevecht wacht hij tot je eruit bent.

## 12 dec (checkup, blok S: snelheid) — MIDNIGHT + FOREVER (`/reload` is genoeg)

Rob: *"Alles meteen laten bouwen"*. Niets nieuws om te zien: MH doet minder werk achter de schermen. Wat moet blijven werken:
- [ ] **Midnight, dungeon:** het cast-icoon (Combat Safety) verschijnt nog bij een cast op jou, iets na de start van de cast.
  Zet je Combat Safety uit, dan verschijnt er niets meer.
- [ ] **Midnight:** het actie-lampje (interrupt/dispel nu) werkt nog in gevecht; uitzetten = het verdwijnt meteen.
  `/mh prompt test` toont het nog steeds even, ook als het uit staat.
- [ ] **`/mh cleanup`**: noemt nu ook ptrProbe / ptrProbeCast / ptrProbeSecret als je die ooit maakte (de PTR-proef).
- [ ] **Forever:** de boot/zeppelin-tijden worden nog steeds geleerd (een rit maken → vertrektijd telt mee).

## 11 dec (richting uit je talenten) — FOREVER (`/reload` is genoeg)

Rob: *"dat we het kunnen zien aan de talenten."* MH's richting (tank / dps / heal) volgt nu vanzelf je talentpunten: de
boom met de meeste punten. Wissel je van spec, dan wisselt MH mee. Zelf kiezen kan nog; dat blijft staan tot je
talenten veranderen. ⚠️ Een keuze van vóór vandaag telt alleen nog als je talenten niets zeggen (geen punten of gelijk).
- [ ] **Open `/mh direction`**: onderaan staat "Nu: <boom>, uit je talenten (de meeste punten) …", met een vinkje bij
  die boom.
- [ ] **Wissel van spec** (dual spec, bv. tank → dps): na ±1 seconde zegt chat "je talenten zijn veranderd: je richting
  is nu …". "How you play" en de toetsenblokken volgen.
- [ ] **Kies zelf een andere boom** in `/mh direction`: die blijft staan. Wissel daarna van spec: dan nemen je
  talenten het weer over.
- [ ] **`/mh direction check`**: zegt "direction: <boom>, by talents" (of "by own") en waarop je eigen keuze rust.

## 11 dec (zoekbalk vindt bazen) — FOREVER (`/reload` is genoeg)

Rob: *"ik vind dat we ook de bosses en dat soort dingen allemaal moeten kunnen vinden in de zoekbalk."* De zoekbalk van
het overzicht vindt nu elke baas uit de bazengids (dungeons én raids), elke raid, en de spullen die de gids noemt.
- [ ] **Typ een baasnaam** (bv. "Taragaman" of "Mutanus"): je ziet hem met grijs erachter "Ragefire Chasm · Boss guide".
  Klik: de bazengids opent op die dungeon, de baas staat blauw met ">" ervoor en is in beeld gescrold.
- [ ] **Typ een raidnaam** (bv. "Barrow Deeps" of "Onyxia's Lair"): je ziet hem met "Raids · Boss guide". Klik: de
  gids opent op die raid. "Onyxia" zelf geeft ook de baas.
- [ ] **Typ een item uit de gids** (een naam uit het lijstje "items worth knowing" van een dungeon): klik = de gids op
  die dungeon.
- [ ] **Kies in de gids een andere dungeon**: de blauwe markering is weg.

## 11 dec (waar "weinig XP" op gebaseerd is) — FOREVER (`/reload` is genoeg)

✅ **Getest door Rob, 11 dec avond** (via Sparring 11-12, letterlijk: *"werkt keurig"*; geldt voor deze sectie en de
twee hieronder: dungeonquests en pull-lampje op het monster).
Rob: *"Geen idee waar het op gebaseerd is."* Bovenaan "Vast bij een quest?" staat nu een grijze regel met de maat.
- [ ] **Open "Vast bij een quest?"**. Onder de eerste regel: "Een gewone quest voor jouw level geeft ongeveer 1.350 XP
  (de middelste van 5 quests in je log rond jouw level). Minder dan een kwart daarvan = weinig XP." Klopt het getal
  ongeveer met de "+X XP" achter je quests?
- [ ] **Te weinig quests rond jouw level** (minder dan 3): de regel zegt "Je hebt er N met XP; nodig zijn er 3."
- [ ] **De lijst begint iets lager** dan eerst; niets valt over elkaar.

## 11 dec (dungeonquests in "Vast bij een quest?") — FOREVER (`/reload` is genoeg)

Rob: *"Slaying the Beast en de Power of Destroy. Dat zijn toevallig Dungeon Quest."* MH kijkt nu in zijn eigen
dungeonquest-lijst (die van het dungeonvenster).
- [ ] **Open "Vast bij een quest?"** met Slaying the Beast en The Power to Destroy... in je log. Onder de quest staat
  niet meer "MH weet geen plek", maar **"Dungeonquest: Ragefire Chasm (ingang: Orgrimmar)"** (en: "Dungeon quest: …
  (entrance: …)"), met de knop **Weg**.
- [ ] **Klik Weg**: de pijl wijst naar de ingang van die dungeon (net als de Weg-knop in het dungeonvenster).
- [ ] **Heeft MH wél een plek** (QuestieDB aan, of het spel zet een teken op je kaart)? Dan blijft die plek staan en
  komt "Dungeonquest: …" er als tweede regel onder.

## 11 dec (pull-lampje op het monster) — FOREVER (`/reload` is genoeg)

Rob: *"liever bovenop mijn target"*. Het lampje hangt nu boven de **nameplate** (het naambalkje boven het monster) van
je target en loopt met het monster mee. Geen nameplate te zien → boven je target frame; pas dan boven het midden.
- [ ] **Nameplates van vijanden aan (V)**, target een monster: het lampje + woord staat vlak boven zijn naambalkje.
  Loop rond: het blijft op dat monster.
- [ ] **Klik een ander monster aan**: het lampje springt naar dat monster.
- [ ] **`/mh pull`**: de regel "place:" zegt "on top of your target's nameplate". Nameplates uit (V): het lampje gaat
  naar je target frame of het midden, en "place:" zegt waarom ("enemy nameplates are off").

## 11 dec (twee fixes, avond) — FOREVER (`/reload` is genoeg)

- [ ] **`/mh time`** in Forever opent nu het venster "I have 30 minutes" (zei eerst "alleen in Midnight").
- [ ] **Bazengids, Barrow Deeps baas 8:** de tip begint met één oranje label **"Tip (aanname):"** (en: "Tip
  (assumption):"), niet meer "Tip: Aanname:".

## 11 dec ("Ik heb 30 minuten") — FOREVER (⚠️ HERSTART het spel: nieuw bestand ForeverTime.lua)

Rob koos "2". Een venster dat uit je questlog kiest wat in 20, 30, 45 of 60 minuten past, in een handige volgorde, en
eindigt bij de dichtstbijzijnde inn. Werkt het best met QuestieDB aan (dan weet MH ook waar je inlevert). Buiten het
spel getest (nep-client, 24 controles, ook 300 willekeurige questlogs: nooit over de tijd, inleveren altijd na het doel).
NIET in het spel gezien. Alle tijden zijn een schatting.
- [ ] **Open het:** overzicht → Tools → **"I have some time"** (nl: "Ik heb even tijd"), of typ `/mh time`. Je ziet
  "I have 30 minutes", knoppen 20 / 30 / 45 / 60 min, en een genummerde lijst: "1. Do: <quest>" of
  "Hand in: <quest>", met eronder de zone en "about N min there, N min to do". De laatste regel is "End at the inn: …".
- [ ] **Klopt de volgorde?** Eerst het doel van een quest, later het inleveren. Dichtbij eerst. Niets van een ander
  werelddeel tussendoor.
- [ ] **Klik 20 en dan 60:** bij 60 staan er meer stappen.
- [ ] **De Weg-knop** bij stap 1: de pijl wijst erheen, chat zegt "the arrow points to …".
- [ ] **Onderaan:** je rested XP nu ("Rested XP now: N% of a level"), of "No rested XP now".
- [ ] **Voelt de tijd ongeveer goed?** Speel de 30 minuten en zeg of het veel te veel of te weinig was. `/mh time check`
  laat per stap de minuten zien.

## 11 dec (pull-stoplicht) — FOREVER (⚠️ HERSTART het spel: nieuw bestand ForeverPull.lua)

Rob koos "1". Boven je target frame staat nu een klein lampje met een woord: groen **Easy**, oranje **Careful**, rood
**Risky** (nl: Makkelijk / Pas op / Riskant). Alleen buiten een gevecht, bij een levend monster dat je kunt aanvallen.
Buiten het spel getest (nep-client, 48 controles). NIET in het spel gezien.
⚠️ **Jij hebt Scoutkin.** Staat Scoutkin's eigen pull check aan, dan blijft MH's lampje weg (netjes opzij). Typ dan eerst
`/mh pull`: die zegt "Scoutkin's pull check is on". Test MH's lampje met **`/mh pull test`** (20 seconden), of zet
Scoutkin's pull check uit in Scoutkin's eigen instellingen.
- [ ] **Target een gewoon monster van jouw level**, buiten een gevecht. Boven je target frame: groen lampje + "Easy".
  Muis erop: een lijstje met het waarom ("Level 12: your level or lower.", "No other enemies close to you.").
- [ ] **Target een monster 1-2 levels hoger** → oranje "Careful". **3+ levels hoger of een elite** (alleen) → rood "Risky".
- [ ] **Een monster met andere vijanden vlak bij je** (zet nameplates van vijanden aan met V): 1 erbij = oranje, 2+ = rood.
  Staan nameplates uit, dan zegt de tooltip "Enemy nameplates are off (key V) …" en telt hij niet.
- [ ] **Met weinig health** (onder 60%) wordt het oranje, onder 35% rood.
- [ ] **Begin het gevecht**: het lampje gaat weg. Na het gevecht, met een nieuw target, komt het terug.
- [ ] **Staat je target frame ergens anders** (DandersFrames)? Dan staat het lampje boven het midden van je scherm.
  `/mh pull` zegt waar ("place: …"). Zeg het als dat niet fijn staat.
- [ ] **Uit te zetten:** overzicht → Stille helpers → "Pull light next to your target".

## 11 dec (weinig XP-label) — FOREVER (`/reload` is genoeg; test samen met "quest-XP" hieronder)

Rob koos "7". Achter "+X XP" in "Stuck on a quest?" staat nu oranje **"low XP"** (nl: "weinig XP") als een quest
minder dan een kwart geeft van een gewone quest op jouw level. "Gewoon" = de middelste XP (mediaan) van de andere
quests in je log die binnen 2 levels van jou zitten, en alleen als er minstens 3 zijn. Buiten het spel getest
(nep-client, 12 controles). NIET in het spel gezien.
- [ ] **Open "Stuck on a quest?"** (overzicht → Tools) met een paar quests van jouw level in je log. Een quest met
  heel weinig XP (bv. een "breng dit even naar"-quest) heeft oranje "low XP" achter de grijze XP. Gewone quests niet.
  Minder dan 3 quests rond jouw level in je log: nergens "low XP" (dan kan MH niet vergelijken). Op level 60 nergens.
- [ ] **Waarom (of waarom niet):** `/mh stuck check` print per quest: "low-XP: quest level …; ordinary = median of N
  other quest(s) … ; LOW / not low / fewer than 3 to compare".

## 11 dec (quest-XP) — FOREVER (samen met "vast bij een quest?": HERSTART)

Dagplan van Sparring, klus 5. Onderzoek A + B: de Forever-client geeft zelf de XP van een quest
(`docs/forever/QUEST_XP_2026-12-11.md`). Buiten het spel getest met een nep-client. NIET in het spel gezien.
- [x] (Niet meer nodig: 31 dec gezien via de infobalk, Forever geeft echte getallen.) **Eerst de meting:** typ in Forever (met een paar quests in je log):
  `/run for i=1,C_QuestLog.GetNumQuestLogEntries() do local q=C_QuestLog.GetInfo(i) if q and not q.isHeader then local t,b=GetQuestLogRewardXP(q.questID) print(q.questID,q.title,t,b,HaveQuestRewardData(q.questID)) end end`
  Per quest: nummer, naam, twee getallen en true/false. Zijn de getallen groter dan 0 en gelijk aan de XP die je
  questlog zelf toont? Dan klopt het.
- [ ] **Open "Stuck on a quest?"** (overzicht → Tools): achter elke quest staat grijs "+1,250 XP (13% of a level)".
  Quests waar het spel nog niets weet, hebben geen XP-stukje (nooit "+0 XP"). Op level 60 staat er nergens XP.

## 11 dec (netjes opzij gaan) — FOREVER (`/reload` is genoeg)

Dagplan van Sparring, klus 4. De lijst staat in `docs/OPZIJ_GAAN_2026-12-11.md`. Eén gat gevuld: de threat-meter zwijgt
nu ook als Scoutkin_Kampf geladen is (die heeft een eigen threat-venster). NIET in het spel gezien.
- [ ] Typ `/mh threat`. In de chat staat "threat meter: hidden — Details_TinyThreat is loaded …" (of Scoutkin_Kampf, als
  je Details_TinyThreat uitzet). Zo hoort het.
- [ ] **Kijken, niet bouwen (punt C2 van de lijst):** zet met MH een pijl (bv. Doe dit nu → een knop met een pijl). Zie je
  dan TWEE pijlen (die van MH en een van Scoutkin)? Zeg het; dan kies jij of MH dan opzij gaat.

## 11 dec (vast bij een quest?) — FOREVER (HERSTART nodig: nieuw bestand)

Dagplan van Sparring, klus 3. Een venster met elke quest in je log: wat hij vraagt (de eigen tekst van het spel, met je
voortgang) en de dichtstbijzijnde plek, met een knop voor de pijl. Plekken uit QuestieDB (als je het hebt), anders het
eigen questteken van het spel op deze kaart. Buiten het spel getest met een nep-client. NIET in het spel gezien.
- [ ] **Openen:** overzicht → Tools → "Stuck on a quest?" (of `/mh stuck`). Je ziet al je quests: titel in geel (groen +
  "ready to turn in" als hij af is), daaronder de doelen ("Raptor slain: 2/8"), daaronder "Nearest place: <zone>
  (QuestieDB)" of "Turn it in: <zone>".
- [ ] **Klik "Way ›"** bij een quest. De pijl wijst naar een plek waar die monsters/dingen echt zijn (of naar wie hem
  aanneemt). Klopt de plek? Dat is de belangrijkste test.
- [ ] **QuestieDB uit** (Instellingen → "Use QuestieDB if you have it" uit): nu alleen quests met een teken op de kaart
  waar je staat ("(game marker)"); de rest zegt "MH knows no place for this quest."
- [ ] **Vanzelf aanbieden (standaard UIT):** Stille helpers → "Hulp aanbieden als een quest niet vooruitkomt" aan. Doe 20
  minuten niets aan een quest (wel spelen). In "Doe dit nu" komt één tip "No progress on <quest> for a while. Stuck?" met
  een knop "Where to go". Niet in een gevecht, dungeon of als je dood bent.
- [ ] **`/mh stuck check`** zegt per quest welke plek MH koos en waar die vandaan komt.

## 11 dec (welkom terug) — FOREVER (HERSTART nodig: nieuw bestand)

Dagplan van Sparring, klus 2. Na 2 uur of langer weg van een character: één regel in de chat, geen venster. Buiten het
spel getest met een nep-client. NIET in het spel gezien.
- [ ] **Log in op een character waar je 2+ uur niet op speelde.** Na een paar seconden staat in de chat één regel:
  "Welcome back! You were away … hours. You are in <plek>. Half done: … Ready to turn in: … Rested XP: …% of a level.
  Next: …". Stukken die niet gelden (geen quests half af, geen rested XP) vallen weg.
- [ ] **Open "Doe dit nu"** (de eerste 15 minuten): dezelfde regel staat bij de tips. Het venster gaat er NIET vanzelf
  door open.
- [ ] **`/reload`**: geen nieuwe regel (je was niet weg). Typ `/mh welcome`: in de chat staat waarom niet ("away … s,
  says something from 7200 s").
- [ ] **Zelf zien zonder te wachten:** `/mh welcome show` zegt de regel nu.
- [ ] **De schakelaar:** Stille helpers → "Welkom terug na een pauze". Uit = geen regel meer.
- [ ] **In een dungeon inloggen** (als dat zo uitkomt): de regel komt pas als je eruit bent.

## 11 dec (pijl rustig: verzamelroute) — FOREVER (`/reload` is genoeg)

Dagplan van Sparring: *"pijl rustig houden"*. Gemeten in de code: alle andere Forever-pijlen kies jij met een knop en ze
blijven tot je er bent. Alleen de verzamelroute sprong vanzelf naar een ander plekje, bij elke kaartwissel (een
zonegrens, een grot met een eigen kaart). Nu blijft hij op hetzelfde plekje zolang dat binnen 250 yards is. Buiten het
spel getest met een nep-client. NIET in het spel gezien.
- [ ] **Start de route** met `/mh gather route ore` (of `herb`) vlak bij een zonegrens of een mijngrot. Loop over de
  grens of de grot in. De pijl blijft naar hetzelfde plekje wijzen. Typ `/mh gather`: in de chat staat "kept the spot on
  map … (… yd away, keeps under 250)".
- [ ] **Loop ver een andere zone in** (meer dan 250 yards van het plekje). Nu kiest de pijl een plekje in de nieuwe zone.

## 11 dec (threat-meter) — FOREVER (HERSTART nodig: nieuw bestand)

Jouw woorden via Sparring: *"nee maak hem maar"* (een threat-meter zoals Scoutkin). Buiten het spel getest met een
nep-client. NIET in het spel gezien.
- [ ] **Je hebt Details_TinyThreat aan.** Typ `/mh threat`. In de chat staat "threat meter: hidden — Details_TinyThreat is
  loaded: that meter does the job, MH stays quiet". Zo hoort het: MH zit dan niet dubbel.
- [ ] **Toch zien:** target een monster en typ `/mh threat show`. 20 seconden lang staat er een klein venster
  "Threat: <naam>" met per persoon een balk in classkleur en een %. Alleen en buiten een gevecht is het leeg ("Nog
  niemand in je groep heeft threat op dit target").
- [ ] **In een groep en in een gevecht** (met `/mh threat show` of met Details_TinyThreat uit): » staat bij wie het
  monster aanvalt; jouw balk wordt rood vanaf 90% als hij jou nog niet aanvalt.
- [ ] **Versleep het venster;** na `/reload` staat het op dezelfde plek. Shift+scroll maakt het groter of kleiner.
- [ ] **De schakelaar:** Stille helpers → "Threat-meter in een groep". Uit = het venster komt niet meer.

## 11 dec (raidgids stap 2 en 3: Barrow Deeps en Hyjal Summit) — FOREVER (samen met stap 0: HERSTART)

De bazengids voor de andere twee raids. Buiten het spel getest. NIET in het spel gezien.
- [ ] **`/mh bosses` → The Barrow Deeps.** Bovenaan: meer dan één ingang (de bazen zijn een lijst, geen route), de weg
  via de dungeon Blackmaw Hold, de dichte deur voor de laatste drie (Brooch of the Wardens + genoeg reputatie bij The
  Watchers), hoe je aan de broche komt, en dat baas 6-8 op 10 december nog door niemand verslagen waren.
- [ ] **Daaronder 8 bazen.** Bij baas 6, 7 en 8 staat voor ELKE regel oranje "Aanname:". Bij Khalith en Amethrax staat
  één regel met "Aanname:".
- [ ] **"Het weten waard" bij Barrow:** eerst de vijf scherven (voor de broche), dan vijf items.
- [ ] **`/mh bosses` → Hyjal Summit.** Bovenaan de route (Bandalar eerst, drie vleugels in elke volgorde, dan de laatste
  drie) en "geen quest nodig, voor 20 spelers". De 13 bazen staan onder kopjes: "Eerst", "Noordvleugel", "Nog een
  vleugel", "De derde vleugel", "De laatste drie".
- [ ] **`/mh bosses check`:** Barrow heeft 8 bazen, Hyjal 13. Het totaal aan aannames staat onderaan.
- [ ] **Als je toevallig in Hyjal of Barrow bent:** target een baas. Het kleine kaartje verschijnt met wat hij doet.

## 11 dec (raidgids stap 1: Onyxia) — FOREVER (samen met stap 0: HERSTART)

De bazengids voor Onyxia's Lair. Feiten uit onderzoeksronde B; wat maar één bron heeft staat er met "Aanname:".
Buiten het spel getest. NIET in het spel gezien.
- [ ] **`/mh bosses` → Onyxia's Lair.** Onder de ingang staan vier regels: je hebt de Drakefire Amulet in je tassen
  nodig; de questketen voor JOUW kant (Horde: "17 quests. Begin met Blood and Thunder bij Warlord Goretooth in Kargath,
  Badlands"; een Alliance-character ziet de Alliance-regel); en "Blizzard raadt aan om fire resistance op te bouwen".
- [ ] **Daaronder "1. Onyxia"** met wat ze doet in fase 1, op 65% en op 40%, de regel over Fear Ward / Tremor Totem, en
  twee regels met oranje **"Aanname:"** (bewakers in fase 2, Knock Away). Dan de Tip.
- [ ] **"Het weten waard":** zes items (tas, Ring of Binding, iets voor Hunters, drie helmen per class). Muis erop = de
  tooltip van het spel.
- [ ] **Muis op "1. Onyxia":** een draaiend plaatje van Onyxia naast de gids (lukt het niet, dan verdwijnt het vakje).
- [ ] **`/mh bosses check`:** "raid Onyxia's Lair (map 249): in the guide, 1 boss(es), 2 assumption line(s)" en onderaan
  "raids: 3 assumption line(s) in total".

## 11 dec (raidgids stap 0: de raids in de bazengids) — FOREVER (HERSTART nodig: nieuw bestand)

Jouw woorden via Sparring: *"ja, raidgids"*. Eerst het fundament: de drie raids staan in de bazengids, nog zonder bazen.
Buiten het spel getest (en, nl, de, ru). NIET in het spel gezien.
- [ ] **Herstart het spel** (niet alleen `/reload`: er is een nieuw bestand). Typ `/mh bosses`. In de lijst links staat
  onder de dungeons een kopje **Raids**, met daaronder Onyxia's Lair, The Barrow Deeps en Hyjal Summit (de namen zoals
  jouw spel ze geeft).
- [ ] **Klik op Onyxia's Lair.** Bovenaan staat "60" (niet "60-60"). Daaronder: "Ingang: Dustwallow Marsh, 52.9, 78.2" en
  "MH heeft nog geen bazengids voor deze raid. Die komt stap voor stap."
- [ ] **Klik op The Barrow Deeps.** Voor de ingang staat in oranje **"Aanname:"** ("Aanname: Ingang: Mount Hyjal, 70.0,
  62.0"). Zo ziet elke regel eruit waar we nog niet zeker van zijn.
- [ ] **Typ `/mh bosses check`.** Je ziet per raid een regel, bijvoorbeeld "raid The Barrow Deeps (map 3052): in the
  guide, 0 boss(es), 1 assumption line(s)", en onderaan "raids: 1 assumption line(s) in total".
- [ ] **De dungeons doen het nog:** klik een dungeon aan (bijvoorbeeld Ragefire Chasm); de bazen staan er zoals altijd.

## 10 dec (BugSack-fout na /reload) — FOREVER (`/reload` is genoeg)

Jouw BugSack: *"9x [ADDON_ACTION_FORBIDDEN] AddOn 'MidnightHelper' tried to call the protected function 'UNKNOWN()'"*
(ForeverBuffs.lua:180). Dat kwam van de dode-pet-reparatie. Weggehaald. NIET in het spel gezien.
- [ ] **Doe `/reload` in Forever.** BugSack meldt geen nieuwe fout van MidnightHelper meer.
- [ ] **Laat Poessie sterven (als het toevallig gebeurt):** de knop zegt nog steeds Revive Pet, niet Call Pet.

## 10 dec (upgrade-venster) — FOREVER (`/reload` is genoeg)

Jouw woorden over het wear-icoon: *"Ik vind dit erg klein en bijna niet te zien."* Nu komt er een eigen venster als er
een upgrade in je tas valt. Buiten het spel getest met een nep-client. Niet gereleased.
✅ **10 dec GEZIEN door Rob (screenshots, nlNL, via Sparring 10-12):** "UPGRADE IN JE TAS / [Embossed Leather Pants] /
+1 Stamina, +10 Armor / Beter dan wat je draagt (hoofdstats voor een Hunter (Beast Mastery)). Je verliest de enchant op
wat je draagt: +8 Armor, +1 Stamina.", met het grote icoon "Aantrekken" en de knop "Deze niet". De winst is al ná het
verlies van de enchant (GEMETEN in de code, ForeverQuestHint.lua Stats/WornSlot). Klikken, de wachtrij, het gevecht en
de instelling: nog niet gemeld.
- [x] **Het venster zelf** (item, winst groot en groen, groot icoon, "Deze niet"). Gezien 10 dec.
- [ ] **Onderkant van het venster (gerepareerd 10 dec).** Jouw woorden: *"de tekst staat niet goed onderop"*. Doe
  `/reload` en `/mh pickup test`: de onderste regel ("Liever geen venster? Kies Melding of Uit in de instellingen van
  Midnight Helper.") staat nu ruim binnen de rand, er staat geen commando meer in, en het venster groeit mee met de tekst.
- [ ] **Snel kijken zonder een item te zoeken:** typ `/mh pickup test`. Er komt een venster met bovenaan het item, de
  winst groot en groen (bijvoorbeeld "+1 Stamina, +10 Armor"), daaronder jouw wear-icoon groot met "Aantrekken" eronder,
  en de knop "Deze niet". Heb je geen upgrade in je tas, dan staat er "(test: geen upgrade)" bij.
- [ ] **Echt:** loot of koop gear die beter is (verkoper dicht). Het venster komt vanzelf en blijft staan tot je kiest.
  Komen er twee tegelijk, dan staat er "Hierna nog 1 upgrade(s)" en komt de tweede na je keuze.
- [ ] **Klik op het icoon:** je trekt het aan. **"Deze niet":** MH biedt dit item nooit meer aan (ook niet in "Doe dit nu").
- [ ] **Muis op het item of het icoon:** de tooltip van het item, of "Aantrekken".
- [ ] **In een gevecht:** het venster wacht tot het gevecht voorbij is. Staat het al open, dan is het icoon grijs.
- [ ] **Versleep het venster**, doe `/reload`: het komt weer op dezelfde plek. Shift+scrollen maakt het groter/kleiner.
- [ ] **Instelling:** in het overzicht (Instellingen, scherm) en in de spelinstellingen van MH: "Venster / Korte melding /
  Uit". Kies "Korte melding": dan komt de oude melding weer. `/mh pickup` laat zien wat er gekozen is en waarom.
- [ ] **"Doe dit nu"** houdt gewoon de regel met het kleine icoon.

## 10 dec (pet-regel na Beast Training, reparatie) — FOREVER, Hunter (`/reload` is genoeg)

Jouw melding: na het openen van Beast Training stond er "Leer nu aan met Beast Training: Cower (0 Training Points),
Great Stamina (0 Training Points), Great Stamina (0 Training Points)", terwijl Poessie alles al kent. Opgelost: wat de pet
zelf zegt te kennen gaat nu vóór het venster. Uit het venster komt nooit meer een regel met 0 punten of twee keer
dezelfde regel. Buiten het spel getest met jouw stand. NIET in het spel gezien. Niet gereleased.
- [x] **Doe `/reload`, met Poessie erbij.** In "Doe dit nu" staat weer "… 52 Training Points vrij. Nu niets aan te
  leren. Op pet-level 18 bij de pet trainer: …". Géén "Leer nu aan …" meer. ✅ Gezien 10 dec (Robs screenshot: "Poessie,
  level 15 (414/3600 XP): 52 Training Points vrij. Nu niets aan te leren. Op pet-level 18 …").
- [ ] **Open Beast Training één keer en sluit het weer.** De regel blijft hetzelfde ("Nu niets aan te leren").
- [ ] **`/mh pet`** met het Beast Training-venster open: stuur een screenshot van de chat. Onder "teach now" staat nu per
  vaardigheid de reden (bijvoorbeeld "the pet knows it already"). De regel "window as read" laat zien wat het spel over
  het venster zei; daarmee zien we waarom het venster alles als "available" doorgaf.

## 10 dec (pet in "Doe dit nu", stap 2) — FOREVER, Hunter (⚠️ HERSTART het spel: nieuw bestand)

Jouw melding: "Besteed ze met Beast Training" terwijl er niks te trainen viel. Nu zegt MH wat er echt kan, of wat de
volgende stap is. Buiten het spel getest met jouw stand (pet level 15, 52 punten).
✅ **10 dec GEZIEN door Rob (screenshots, nlNL, via Sparring 10-12):** "Poessie, level 15 (27/3600 XP): 52 Training Points
vrij. Nu niets aan te leren. Op pet-level 18 bij de pet trainer: Great Stamina (Rank 3), Natural Armor (Rank 3). Tem een
dier dat het kent, voor: Cower (Rank 2)." `/mh pet`: IsSpellKnown(petSpell, true) zegt ja voor Cower 1, Great Stamina 2,
Growl 2, Natural Armor 2 — de pet-meting werkt in Forever (GEMETEN). Daardoor stond "Nu niets aan te leren" er al zonder
het Beast Training-venster; de weg via het venster is niet gezien en nu alleen een reserve.
- [x] **Nu, met Poessie (level 15):** in "Doe dit nu" bij de tips (niet als klus): "Poessie, level 15 (…): 52 Training
  Points free. At pet level 18, at the pet trainer: Great Stamina (Rank 3), Natural Armor (Rank 3). Tame a beast that
  knows it for: Cower (Rank 2)." Géén "Spend them with Beast Training" meer.
- [x] ~~**Open één keer Beast Training en sluit het weer.** Daarna staat er ook "Nothing to teach now." in die regel.~~
  Vervalt: "Nu niets aan te leren" stond er al (zie hierboven).
- [ ] **Geen knop "Alles leren"** meer onder het Beast Training-venster. Bij een gewone class trainer staat hij er nog wel.
- [ ] **Als Poessie level 18 is** en jij nog niet bij de pet trainer was: de regel wordt een klus: "New at the pet trainer:
  Great Stamina (Rank 3), Natural Armor (Rank 3)."
- [x] **`/mh pet`**: stuur een screenshot van de chat. Belangrijk: de regels "family: …", "teach now: …" en
  "IsSpellKnown(petSpell, true) yes for: …". (Gezien 10 dec.)

## 10 dec (pet in "Doe dit nu", stap 1) — FOREVER, Hunter (⚠️ HERSTART het spel: nieuw bestand)

⚠️ Vervangen door stap 2 hierboven: de regel "Besteed ze met Beast Training" bestaat niet meer.

Rob: *"Het ontwerp voor Pussy hier wil ik ook graag in 5.18.5 hebben."* Stap 1 van 2. Buiten het spel gecontroleerd
(syntax, lint). NIET in het spel gezien. Niet gereleased.
- [ ] **Heeft je pet vrije trainingspunten** (bijvoorbeeld net een level omhoog): in "Doe dit nu" staat
  "Poesie, level N (xp/xp XP): P Training Points vrij. Besteed ze met Beast Training."
- [ ] **Geen vrije punten:** die regel staat er niet.
- [ ] **`/mh pet`** (met je pet erbij): stuur een screenshot van de chat. Belangrijk: de regel "teach spells: … IsSpellKnown
  yes for …". Dat getal bepaalt hoe stap 2 ("Nieuw: Claw rang 3") gebouwd wordt. Doe daarna een `/reload`.

## 10 dec (wear-icoon) — FOREVER, "Doe dit nu" (⚠️ HERSTART het spel, niet alleen `/reload`: er is een nieuw plaatje)

Jouw gekozen icoon 1.2 (borstplaat met groene pijl). Buiten het spel gecontroleerd (syntax, lint). NIET in het spel
gezien. Niet gereleased.
- [ ] **Overzicht, kaart "Doe dit nu", met een betere broek/helm/… in je tas:** de knop "Wear it" is nu een vierkant
  **icoon** (borstplaat met groene pijl). Muis erop: "Wear it". Klik: je trekt het aan.
- [ ] **Zie je een groen vierkant of niets** in plaats van het icoon? Dan laadt het plaatje niet: stuur een screenshot.
- [ ] **In een gevecht:** het icoon is grijs; muis erop zegt waarom het nu niet kan.
- [ ] **Het kleine "Doe dit nu"-venster:** het icoon staat vóór "[Wear it]".
- [ ] **Een betere tas** houdt gewoon de knop met tekst ("Put it on" / "Swap").

## 10 dec (beste potion op Ctrl-Z) — FOREVER, toetsenblok (`/reload`)

Rob: *"Ik wil dat automatisch hebben: dat op het moment dat er een betere is, die erin komt."* Buiten het spel
gecontroleerd (syntax, lint). Niet gereleased; mee in 5.18.5 alleen als jij dat zegt.
De regel (GEMETEN in de code): MH kijkt naar de LIJST, niet naar wie het item neerzette. Zet jij zelf een andere healing
potion op Ctrl-Z, dan zet MH er weer de beste op. Alleen iets buiten de lijst (eten, een trinket, een macro) blijft staan.
- [x] **Hunter 15 met drie soorten healing potions in je tas:** na de `/reload` (en een paar seconden, buiten een
  gevecht) staat op **Ctrl-Z** de beste: Healing Potion, niet meer de Minor. Je minor en lesser blijven gewoon in je tas.
  ✅ GETEST 10 dec (Rob via Sparring 10-12: *"Ctrl+Z geeft inderdaad nu de beste potion, en ik had voor de zekerheid even
  die andere erop gezet. Die heeft hij weer keurig geüpdate."*). De punten hieronder zag hij nog niet.
- [ ] **Drink je beste potion op** (of verkoop ze): na het gevecht staat op Ctrl-Z de volgende, de Lesser Healing Potion.
- [ ] **Zelfde voor de andere vaste vakken:** mana potion (Ctrl-X), healthstone (Ctrl-C), bandage (Ctrl-F). Koop of
  maak een betere: hij komt erop.
- [ ] **`/mh block potion`**: per vak staat in de chat wat erop staat, wat het beste is en wat MH doet. Stuur een
  screenshot als iets niet wisselt.

## 10 dec (dode pet) — FOREVER, Hunter: de knop "pet ontbreekt" (`/reload`)

Rob: *"geen pet bij je, call pet, maar die is hartstikke dood"*. Buiten het spel gecontroleerd (syntax). NIET in het spel
gezien. Niet gereleased.
✅ **Goedgekeurd op vertrouwen, NIET getest** (Rob via Sparring 10-12: *"En ook doodgaan wil ik niet vrijwillig doen. …
ook die keuren we maar even goed."*). De vinkjes hieronder blijven open: ziet hij het ooit, dan horen we het graag.
- [ ] **Laat je pet sterven** (of hij is al dood): de MH-knop toont het icoon van **Revive Pet** met de tekst "REVIVE PET",
  niet meer Call Pet. Klik erop (buiten een gevecht): je pet komt terug en de knop verdwijnt.
- [ ] **Had je al op Call Pet gedrukt** en zag je de rode tekst "Your pet is dead. Use Revive Pet": de knop wisselt dan
  meteen naar Revive Pet.
- [ ] **`/mh buffs`**: de regel "pet:" zegt "remembered dead: …" en "button Revive Pet". Stuur een screenshot als het
  anders is.

## 10 dec (raid-tekst noemt de resetdag) — FOREVER: "Wat is wat" → Raids en de raid lock (`/reload`; punt RR)

Blizzard noemde op 9 dec de vaste resetdag per regio. Buiten het spel gecontroleerd (syntax, lint, drift). NIET in het
spel gezien. Niet gereleased.
- [ ] **Forever-overzicht, tab "Wat is wat" → "Raids en de raid lock":** de tekst zegt nu "Alle raids resetten één keer per week op een vaste
  tijd: Europa op woensdag om 5:00 CET, …" (ook Noord-Amerika, Korea en Taiwan). De zin "Blizzard noemt geen dag" is weg.

## 10 dec (tassen-melding: enkelvoud en punt) — FOREVER, chat (`/reload`; punt BG)

Rob: *"Je hebt één grijze spullen, samen 73. Dat loopt niet."* Buiten het spel gecontroleerd.
✅ **BG GETEST 10 dec** (Rob via Sparring 10-12, screenshot nlNL zonder tekst: "Nog maar 2 plekken vrij in je tassen. Je
hebt 1 grijs ding (waarde 1 zilver 46 koper): verkoop het bij een handelaar."): punt tussen de zinnen en het enkelvoud
"grijs ding" zijn goed. Van PL (enkelvoud overal) is alleen dit voorbeeld gezien; de rest hieronder blijft open.
- [x] **Bijna volle tassen, met 1 grijs ding in je tas:** in chat "Nog maar 2 plekken vrij in je tassen. Je hebt 1 grijs
  ding (waarde …): verkoop het bij een handelaar." (met een punt tussen de twee zinnen).
- [ ] **Met 2 of meer grijze dingen:** "… Je hebt 3 grijze spullen (samen …): verkoop ze bij een handelaar."
- [ ] **Nog maar 1 plek vrij:** de grote melding en de chat zeggen "Nog maar 1 plek vrij in je tassen".
- [ ] **Enkelvoud overal in Forever (punt PL, nieuw 10 dec):** waar MH "1" zegt, staat geen meervoud meer. Makkelijk te
  zien: (a) verkoop 1 grijs ding met MH's verkoopknop: "1 grijs item verkocht voor …"; (b) staat er 1 knop met een oude
  rank op je balk: "1 knop op je balken gebruikt nog de oude rank."; (c) bij de trainer met 1 nieuwe spell, knop "alles
  leren" twee keer: "Klik nog eens: 1 spell, …".

## 10 dec (Writ-tekst in "Wat is wat" en het weekoverzicht) — FOREVER (`/reload`; punt W2)

WR (9 dec) miste deze plekken. Buiten het spel gecontroleerd. NIET in het spel gezien. Niet gereleased.
✅ **Getest 10 dec** (Rob via Sparring 10-12, screenshot nlNL "Wat is wat" > Craftsman's Writs met alle drie de nieuwe
zinnen). De twee andere regels (reputatie, weekoverzicht) niet apart gezien.
- [x] **Forever-overzicht, tab "Wat is wat" → "Craftsman's Writs":** zegt nu "elke verschillende writ kun je maar één keer
  doen", reputatie "(175, 225 of 300)", en aan het eind "De writ zelf vraagt level 10 (Journeyman), 20 (Expert) of 35
  (Artisan)." Geen "één keer per dag" meer.
- [ ] **Reputatie → Merchant-uitleg ("hoe kom je eraan"):** "Craftsman's Writs (elk maar één keer)".
- [ ] **Weekoverzicht (`/mh week`-venster):** de writ-regel zegt "elke opdracht kan maar één keer, niet elke dag."

## 10 dec (twee verkeerde npc-namen) — FOREVER (`/reload`; punt NP)

Wowhead Forever gaf voor twee nummers een andere naam dan wij. Buiten het spel gecontroleerd. NIET in het spel gezien.
- [ ] **Horde, pijlen/kogels of reparatie zoeken in Alterac Mountains:** de verkoper heet nu "Jekyll Flandring" (was
  "Jorek Ironside"). Staat daar in het spel iemand anders? Zeg het.
- [ ] **Reparatie zoeken in Mount Hyjal:** de plek bij 69, 47 heet nu "Toron Rockhoof" (was "Bubbling Cauldron").

## 9 dec (na de trainer: ook spells die niet op het toetsenblok passen) — FOREVER, Hunter (`/reload`; punt LS)

Rob via Sparring: *"we gaan voor b"*. Buiten het spel getest (7 controles, 0 fouten). NIET in het spel gezien.
📸 **10 dec, Hunter 16 (Robs screenshot via Sparring 10-12): blokvraag op 16 gezien, listed-deel niet te testen op 16.**
Het venster zei "Nieuw voor je toetsenblok: Immolation Trap -> Shift 2, Mongoose Bite -> Shift C" [Zet neer] [Later]: de
vraag van het toetsenblok werkt. Beide spells horen dus wél op het blok (de regel hieronder dacht dat Immolation Trap
er niet op stond). Op 16 kwam geen spell die niet op het blok past; de drie regels hieronder blijven open tot een
level waar dat wel gebeurt. "Alles leren" onder de Hunter Trainer: hoort daar, goed (Rob).
- [ ] **Hunter 16 bij de trainer, leer Immolation Trap (staat niet op het blok):** het venstertje "You just learned"
  komt, met "Immolation Trap: new, not on a bar yet" en de knoppen "On my bar / Not now / Never". Een spell die wél op
  het blok hoort, krijgt nog steeds de vraag van het toetsenblok, niet deze lijst.
- [ ] **Klik "On my bar":** de spell komt op een lege knop van een gewone balk, NIET op een lege toets van je
  toetsenblok. Is er geen plek, dan zegt de chat "no free button on your bars".
- [ ] **Klik "Never":** bij een volgende rank van dezelfde spell komt hij niet meer terug.

## 9 dec (quiver alleen met boog of kruisboog) — FOREVER, Hunter (`/reload`; punt QV)

Rob, Hunter, bij de Medium Quiver: *"waar gebruik ik dat ?"* Buiten het spel gecontroleerd (syntax, drift). NIET in het
spel gezien. Niet gereleased.
- [ ] **Hunter, Wapenadvies (de Ammo-regel):** na "…10 procent sneller" staat nu "maar alleen met het juiste wapen: een
  quiver met een bow of crossbow, een ammo pouch met een gun."
- [ ] **"Wat is wat?" → reagents (Hunters schieten pijlen …):** aan het eind staat "(een quiver met een boog of kruisboog,
  een ammo pouch met een geweer)".

## 9 dec (Craftsman's Writ-tekst na Blizzards hotfix) — FOREVER: muis op een writ (`/reload`; punt WR)

Blizzard maakte writs op 8 dec eenmalig en gaf meer reputatie. Buiten het spel gecontroleerd (syntax, lint). NIET in het
spel gezien. Niet gereleased.
- [ ] **Muis op een Craftsman's Writ in je tas:** de gele uitleg zegt "Elke writ kun je maar één keer doen" (niet meer
  "één keer per dag"). De blauwe regel zegt "Levert op: 175 reputatie" (Journeyman), 225 (Expert) of 300 (Artisan),
  met "(Blizzard)" aan het eind.
- [ ] **Een writ die je al eens hebt ingeleverd:** de oranje regel zegt "Deze writ heb je al gedaan: elke writ kun je maar
  één keer doen." Komt de reputatie die je echt krijgt niet overeen met het getal? Zeg het.

## 8 dec (tooltip van MH-macro's) — FOREVER: muis op een MH-knop zonder spell (`/reload`; punt TT)

Rob: *"waarom heet dit nog mh ctrl-3 ??"* (Hunter). Buiten het spel getest (scratch fb_test 11/11). NIET in het spel gezien.
- [x] **Hunter, muis op Ctrl-3:** onder "MH CTRL-3" een blauwe regel "MH: Pet: Stay" (Ctrl-1 "Pet: Attack", Ctrl-2
  "Pet: Follow"). Op een Duitse client in de woorden van de client. ✅ Gezien op Robs screenshot 8 dec (Hunter, na
  /reload: "MH CTRL-3" met daaronder in het blauw "MH: Pet: Stay"; via Sparring 08-12). Ctrl-1/Ctrl-2 en de Duitse
  woorden niet apart gezien.
- [ ] **Shaman 20, muis op Ctrl-3 (Call of the Spirits, nog niet geleerd):** "MH: Call of the Spirits — you learn it at
  level 40. Until then this button does nothing." Een gewone MH-knop met een spell houdt de tooltip van het spel.
  ➡️ 10 dec: NIET gezien. Rob: *"De Control 3-tooltip kan ik niet zien, want mijn shaman is nog niet zo hoog genoeg."*
  GEMETEN in de code (ForeverBlock.lua:2297-2367): er is GEEN minimumlevel; de regel komt juist zolang de spell NIET
  geleerd is. Voorwaarden: de macro "MH CTRL-3" staat op een actieknop en het spel kan er geen spell of item aan koppelen.
  AFGELEID: een Shaman onder 40 hoort hem te zien. Navraag via Sparring (wat zag Rob precies?).

## 8 dec (pijl springt niet meer naar een extra) — FOREVER (`/reload`; punt FX)

Rob, Shaman 20: *"in één keer krijg ik Route Burnout Remains"*. Buiten het spel getest (Robs eigen situatie nagespeeld;
met de oude code kwam precies zijn regel terug). NIET in het spel gezien. Niet gereleased.
- [x] **Na het inleveren van de laatste quest van een class-keten:** de pijl verdwijnt; er komt GEEN route naar de
  slaapzak (Burned-Out Remains). `/mh classquest` zegt bij "follow": "stopped: no class quest step left", en bij
  "extras here": "sleepingbag ON (…)" met de reden.
  ✅ 10 dec getest door Rob (via Sparring 10-12; "paalnaamketen" = Willow voor "pijl na een keten"): *"De paalnaamketen,
  die verdwijnt inderdaad, dus dat is goed."* De `/mh classquest`-regels niet apart gezien.
- [ ] **Wil je de slaapzak wel:** Extras-tab → "Help me with this" (of de knop "Show the way" op het slaapzak-kaartje):
  dan volgt de pijl de slaapzak wél, stap voor stap.

## 8 dec (kwijt? haal een nieuwe) — FOREVER: class-quest-kaartje zegt waar je een nieuwe sapta e.d. haalt (`/reload`; punt LO)

Rob via Sparring 08-12, letterlijk: *"… dat ze weten dat ze gewoon terug moeten om een nieuw flesje te halen."* Buiten het
spel getest (scratch lost_test: 8 controles, 0 fouten; fcq_check 0 fouten). NIET in het spel gezien. Niet gereleased.
🤝 **10 dec: goedgekeurd op vertrouwen, NIET getest en NIET gezien** (Rob via Sparring 10-12, letterlijk: *"De Water Sapta
kan ik ook niet testen, maar die keuren we ook goed. Gaan vanuit, ja, dat dat gewoon goed geschreven is. Vol vertrouwen in
jou."*). De regels hieronder blijven daarom open; ze tellen niet als gezien.
- [ ] **Shaman Call of Water, stap 7 (quest 63, jij nu):** onder de opdracht een oranje regel "Opgebruikt, of ging het mis?
  Haal een nieuwe bij Islen Waterseer (The Barrens): quest "Water Sapta"." Ga erheen, haal de quest, en het kaartje gaat
  verder zoals normaal.
- [ ] **Knop "Nieuwe halen" (nieuw, 8 dec avond; Rob: *"ik heb ook een stap nodig waarmee ik weer terug kan"*):** op
  het kaartje van stap 7 staat links onderaan "Nieuwe halen" (alleen als je geen Water Sapta in je tas hebt). Klik:
  het kaartje zegt "haal de quest bij Islen Waterseer" en de pijl wijst naar Islen. Neem de quest aan: kaartje en pijl
  zeggen "lever in bij Islen". Na het inleveren wijzen ze weer naar het vuur in Silverpine. Ook te zien in
  `/mh classquest`, regel "get a new one: …".
- [ ] **Later, stap 8 (praten met de waterspirit in Silverpine):** een oranje regel "Zie je de geest niet meer? Tiev Mordune
  (Silverpine Forest) helpt je hem weer te zien: quest "Call of Water". Haal eerst wat hij vraagt bij Islen Waterseer
  (quest "Water Sapta")." Staat Tiev daar echt (37.3, 44.2)? Zeg het als je hem niet ziet.

## 8 dec (eigen foutenlog) — `/mh errors` en de fouten in `/mh report` (HERSTART het spel: nieuw bestand)

Rob via Sparring 08-12, letterlijk: *"Ik volg jouw advies over het verbeteren van ons systeem dus begin nou met
uitvoeren."* Buiten het spel getest (scratch el_test, het echte ErrorLog.lua + SupportReport.lua: 18 controles, 0 fouten).
NIET in het spel gezien. Niet gereleased.
✅ **Getest 8 dec in Forever, na een herstart** (via Sparring 08-12). Robs /mh report: "Last MH errors: 1. 1x
Modules/ErrorLog.lua:230 (v5.18.3, 08 Dec 20:32) … attempt to perform indexed assignment on local 'missing'" en "Other
addons (56): !BugGrabber v12.1.3, …". Rob letterlijk: *"tot nu toe blijkt het helemaal goed te gaan"*. Afgevinkt op
Sparrings opdracht; de regel "clear" noemde Rob niet apart.
- [x] **`/mh errors test`:** in chat "Test: MH maakt nu expres een echte fout …". BugSack toont daarna een rode fout van
  MidnightHelper (dat hoort zo, het is de test). Typ dan `/mh errors`: bovenaan "1x Modules/ErrorLog.lua:<regel>" en
  onderaan "listening via: BugGrabber …".
- [x] **`/mh report`:** in het vakje staat onder "What I saw" nu "Last MH errors:" met die testfout, en een regel
  "Other addons (…): …" met je andere addons en hun versies.
- [x] **`/mh errors clear`**, daarna `/mh errors`: "Geen fouten van Midnight Helper bewaard."

## 8 dec (toetsen terug na Blizzard) — toetsenblok: vraag "toetsen terugzetten?" en veilig ongedaan maken (`/reload`; punt KB)

Rob via Sparring 08-12, letterlijk: *"B"*. Waarom: op 9 dec (EU 10 dec) zet Blizzard bij veel spelers de toetsen terug naar
een oude back-up; MH's geheugen gaat niet mee terug. Buiten het spel getest (scratch kb_test, het echte KeyBlock.lua en
ApplyLayout.lua: 20 controles, 0 fouten). NIET in het spel gezien. Niet gereleased.
✅ **Getest 8 dec** (Rob via Sparring 08-12, letterlijk: *"Ja, de blokken-checktest is helemaal gelukt. Alles wat jij
gevraagd hebt, heb ik gedaan en kwam positief terug, dus dat is goed."*). Open: de laatste regel (de echte terugzet).
- [x] **Op een character met het toetsenblok neergezet:** typ `/mh block check test`. MH haalt echt één bloktoets weg
  (in chat: "test: Alt 1 no longer presses the block …") en er komt een venster: "1 van de 48 toetsen van je toetsenblok
  drukken niet meer op het blok: …", met de knoppen "Toetsen terugzetten" en "Nu niet". Druk "Toetsen terugzetten":
  in chat "1 toetsen drukken weer op je toetsenblok." en die toets werkt weer.
- [x] **"Nu niet":** doe `/mh block check test` nog eens en druk "Nu niet". Daarna `/reload`: het venster komt NIET
  terug (MH onthoudt het voor precies die toets). `/mh block check` laat het wel weer zien; druk dan "Toetsen terugzetten".
- [x] **`/mh block check`** zonder test: in chat "key check: all 48 block keys still press the block: nothing to ask",
  plus een regel met AutoPushSpellToActionBar.
- [x] **Na de echte terugzet (10 dec, EU):** log in op een character met het blok. Staan je toetsen terug, dan komt het
  venster vanzelf, ongeveer 8 seconden na het inloggen. Kwam er niets, stuur dan wat `/mh block check` zegt.
  ➡️ **10 dec: gedaan, venster niet nodig: geen toets teruggezet** (Rob via Sparring 10-12, screenshot zonder tekst; in
  zijn chat letterlijk: *"key check: all 48 block keys still press the block: nothing to ask / placed as 12x4, layout now
  12x4; AutoPushSpellToActionBar now 0 (MH keeps it 0)"*). Het venster is NIET gezien: de echte trigger (een
  teruggezette toets) kwam niet voor. Sparring GEMETEN: `_retail_\WTF` byte-gelijk aan de kopie van vóór het inloggen.
  Dit was **Forever** (Rob: *"Dit was op Forever die ik getest heb."*); die meting van `_retail_\WTF` gaat dus niet over
  deze login. Of Forever door de terugzet geraakt wordt: niet bekend. **Midnight daarna ook goed** (Rob: *"In beide
  feesten staat dus alles goed. … Alles werkt zoals het moet."*); in retail is geen terugzet gezien (bindings en macro's
  gelijk aan vóór het inloggen, GEMETEN door Sparring).

## 7 dec (stappen op het kaartje) — FOREVER: het class-quest-kaartje zegt "Quest N of M" (`/reload`; na 5.18.3)

Rob via Sparring 07-12, letterlijk: *"Kunnen wij ook aangeven in ons schermpje hoeveel stappen het zijn"* … *"Ja, doe
alleen maar de stappen, en de tijd doen we niet."* Buiten het spel getest (fcq_check: 0 fouten). NIET in het spel gezien.
NIET in 5.18.3: komt in de volgende versie.
✅ **Getest 8 dec** (Rob via Sparring 08-12, letterlijk: *"1 en 2 gecontroleerd en goed gekeurd"*; punt 1 = deze test in
het spel, punt 2 = de site /forever/). Alleen de eerste regel is afgevinkt: de andere twee noemde Rob niet apart, en
Warlock/Paladin kan hij als Shaman niet gezien hebben. Die blijven open.
- [x] **Shaman level 20 (Call of Water, Horde):** bovenaan het kaartje klein "QUEST 1 VAN 9 · SHAMAN · LEVEL 20" (Engelse
  client: "QUEST 1 OF 9"; dezelfde tekst als bij de extra's). Na elke ingeleverde quest gaat het getal één omhoog; bij de
  laatste quest staat er "9 of 9".
- [ ] **Een extra (slaapzak, tas):** onveranderd "Quest N of M · <questnaam>" boven de beloning.
- [ ] **Geen getal** bij een keten van één quest (de level 1-brief) en bij de lange ketens met twee takken tegelijk
  (Warlock Dreadsteed, Paladin Charger): daar is "de volgende" geen één getal.

## 7 dec (gear-tip enchant) — FOREVER: grijze regel "not better: you would lose the enchant" (`/reload`; punt GT)

Rob via Sparring 07-12, letterlijk: *"ja doe maar"*. Buiten het spel getest met Robs eigen getallen (scratch gt_test: 0
fouten; de oude score -0.2 kwam exact terug).
✅ **Getest 7 dec** (Rob via Sparring 07-12, letterlijk: *"Zoals je op het plaatje kan zien, heeft hij het inderdaad
aangepast. Ik heb daarna ook een enchant op hetzelfde chest gedaan en daarna die why gedaan. ... Volgens mij gaat alles
goed zo, toch?"*). Op zijn screenshot stond de naam dubbel: "Armor +8, Stamina +1 (+8 Armor, +1 Stamina)"; de client
noemt hem "Stamina +1 and Armor +8". Gerepareerd: alleen nog de stats (nieuwe regel hieronder).
- [x] **Shaman 19, muis op Grizzly Jerkin of Spirit in je tas** (je draagt Burnt Leather Vest met de Light Armor Kit):
  onder de tooltip een GRIJZE regel "MH: not better: you would lose the enchant on what you wear: <naam> (+8 Armor,
  +1 Stamina)." De naam is wat MH voor enchant 15 vindt; klopt hij niet met je tooltip, zeg het.
- [x] **`/mh wear why`:** de regel van de Jerkin zegt nu "score -0.2 = main stats +0 + minor [...]; stamina -1, armor
  +5 ... without that enchant it WOULD be better: ...". Eerst stond er "main -0.2, stamina +0".
- [x] **Geen ruis:** muis op een duidelijk slechter stuk (bv. Patched Leather Belt of Canvas Bracers): GEEN grijze
  regel. Stuur de `/mh wear why`-regels van die twee mee: daar zie je nu waar hun "-1.52" uit bestaat.
- [ ] **Doe dit nu:** de Jerkin komt NIET als upgrade ("Wear it"). Zelfde oordeel als de tooltip. (Niet apart genoemd.)
- [ ] **Nieuw (na de test):** de grijze regel noemt de enchant nog maar één keer: "MH: niet beter: je verliest de
  enchant op wat je draagt: +8 Armor, +1 Stamina." (Leg de kit weer op het oude vest om dit te zien.)
- [ ] **Nieuw: overal dezelfde woorden** (Sparring 07-12: "doe de hele soort"). Waar MH een enchant noemt, staan nu de
  stats in de woorden van je client, niet meer onze eigen naam: (1) de GROENE upgrade-regel "… Je verliest de enchant op
  wat je draagt: +8 Armor, +1 Stamina."; (2) dezelfde zin in de oppak-melding en in Doe dit nu; (3) de Gear check naast
  je karakterscherm (open je karakterscherm, C): "Chest: +8 Armor, +1 Stamina" (de woorden van je client). Een enchant zonder zulke stats (bv. Crusader) houdt zijn naam.

## 7 dec (Extras-tab + kaartje) — FOREVER: Extras is een eigen tab; het kaartje van een extra toont de beloning groot (`/reload`)

Rob via Sparring 07-12, letterlijk: *"Ja, de [Extras] krijgt een eigen tabblad"* en over het slaapzak-kaartje: *"bovenaan
grooter gewoon staan dat dit dus voor de cozy bag is"*. Buiten het spel getest (fcqextras, fcqsbB, fcqquiet: 0 fouten).
✅ **Goedgekeurd 7 dec** (Rob via Sparring 07-12, letterlijk: *"Ook heb ik de extra's bekeken, en dat is goedgekeurd, dus
we gaan de goede kant op."*).
- [x] **`/mh overview`:** rechts staan nu de tabs Now · Your class · **Extras** · Find · … Extras staat NIET meer onder
  Your class. Klik Extras: dezelfde pagina als eerst (slaapzak, tassen, eerste mount).
- [x] **Zoekbalk "sleeping bag" / "bag" / "mount":** klik → de Extras-tab gaat open. "Help me with this" werkt zoals eerst.
- [x] **Het kaartje van een extra** (na "Help me with this"): bovenaan klein "Quest 1 of 6 · <questnaam>", daaronder GROOT
  de beloning ("Cozy Sleeping Bag", "Red Bag", …) met links het icoon van dat item (bij de eerste mount een paardje).
  Het regeltje "For every class · reward: …" onderaan is weg.
- [x] **Een gewoon class-quest-kaartje:** onveranderd (class-icoon, "SHAMAN · LEVEL 19", questnaam groot).
- [x] **Oude indeling** (als je die nog gebruikt): 8 tabs naast elkaar passen in de rij.

## 7 dec (teksten na Robs test) — FOREVER: vliegzin, bootzin en de Knapsack-rol (`/reload`)

Rob testte 7 dec in Forever (Shaman 19, Crossroads, nlNL); geen MH-fouten (*"We hebben geen foutmelding gehad"*), en
Midnight na een volledige herstart: *"dat werkte zonder problemen, geen foutmeldingen."* Drie zinnen lazen raar; zo nu:
- [ ] **Bij een flight master met de pijl** (midden in beeld): "Je staat bij de flight master: vlieg naar Ratchet, The
  Barrens. Na de landing wijst de pijl verder." (niet meer "loop erdoor").
- [ ] **Knapsack-kaartje, "Zo kom je er":** "… dan de boot naar Booty Bay, vanuit Ratchet." (niet meer "naar Stranglethorn
  Vale in The Barrens"). Elke boot/tram/portal-regel zegt nu "…, vanuit <plek>".
- [ ] **Knapsack stap 1:** "Pak hier Cortello's Riddle op; als je die gebruikt, begint de quest" (niet meer "Haal hem bij").

## 7 dec (tassen + eerste mount) — FOREVER: drie tassen en de gratis eerste mount als Extras (`/reload`)

Rob via Sparring 07-12, letterlijk: *"Alles bouwen"*. Buiten het spel getest (scratch fcqextras 0 fouten over 10
ras/factie-combinaties, fcq_check 0 fouten, oude tests slaapzak 4/4 en kaartje 16/16). NIET in het spel gezien.
Open `/mh overview` → Extras.
- [ ] Op de Extras-pagina staan (naast de slaapzak): **Explorer's Knapsack**, **Red Bag**, **Hyjal Postal Satchel** en
  **Your first mount (free)**, elk met een uitleg en de knop "Help me with this". Te laag level: "Possible from level N."
- [ ] **Tauren (later op 7 dec toegevoegd):** "Your first mount" staat er wel. Rijles bij Kar Stormsinger (Mulgore), inleveren
  bij Harb Clawhoof ernaast, dan de drie kodo's bekijken. Wie de kodo al bij Tylana Clawhoof in Stonetalon haalde: "Done".
- [ ] **Al eerder een eerste mount gehaald** (ook ergens anders, bv. de Black Stallion in Wetlands): op Extras "Done: you have it."
- [ ] **Red Bag, meet:** staat de pijl bij Sebastian Jurgens nu goed (55.3, 95.5 in Tanaris)?
- [ ] **Help me with this terwijl er een class quest openstaat:** het kaartje toont de tas/mount ("Quest 1 of 3"), niet de
  class quest. "Show the way" in Do this now zet het kaartje terug op de class quest. (Ook gerepareerd voor de slaapzak.)
- [ ] **Knapsack (vanaf 35):** pijl naar het middelste piratenschip in Stranglethorn; onder op het kaartje "inside a pirate
  ship, on the middle or lower deck …". Met de rol in je tas: "use Cortello's Riddle in your bags". Daarna Swamp of
  Sorrows (onder de brug), Dustwallow (kleine grot), Hinterlands (onder de waterval).
- [ ] **Hyjal Satchel (vanaf 56):** Sebelia in Mount Hyjal ("inside the building") → Innkeeper Vizzie in Everlook → de yeti's
  ten oosten van Everlook ("the quest text says north") → terug. **Meet:** staat de pijl goed bij Sebelia en de yeti's?
- [ ] **Red Bag (vanaf 55):** Half-Buried Mech op het strand van Tanaris → zwemmen naar het booreiland. **Meet:** staat
  Sebastian Jurgens echt rond 55.3, 95.5 (Tanaris)? Of rond 59.2, 99.6? Krijg je de Red Bag echt?
- [ ] **Eerste mount (vanaf 40):** stap 1 "Learn to ride here: 100 gold (90 gold at Honored)" bij de rij-trainer, inleveren
  bij de mount-verkoper ernaast, dan "Look at the mounts standing here". Klopt de prijs?
- [ ] Na de laatste quest: vuurwerk, en op Extras "Done: you have it."
- [ ] Zoekbalk: "bag", "knapsack", "red bag", "satchel", "mount" vinden de juiste regel; klik → Extras.

## 7 dec (zoekbalk extra's) — FOREVER: de zoekbalk vindt de slaapzak (`/reload`)

Rob via Sparring 07-12, letterlijk: *"Ja dat mag gebouwd worden"*. Buiten het spel getest (scratch fovxsearch 4/4).
NIET in het spel gezien. Open het Forever-overzicht (`/mh overview`) en typ in de zoekbalk bovenaan.
- [ ] Typ **"sleeping bag"**: in de lijst staat "Cozy Sleeping Bag" met eronder "Extras".
- [ ] Typ ook eens **"cozy"**, **"camp"** en **"extra"**: dezelfde regel komt.
- [ ] Klik erop: het overzicht springt naar de pagina **Extras**, met de slaapzak erop.
- [ ] **Andere taal (bv. Duits):** de regel heet zoals jouw client de slaapzak noemt; Engelse woorden als "sleeping bag" vinden hem ook.

## 7 dec (slaapzak B) — FOREVER: slaapzak-kaartje zegt "Quest N of 6" en vraagt om een flight master (`/reload`)

Idee van Samtat; Rob via Sparring 07-12, letterlijk: *"ik volg jouw advies met betrekking tot de slaapzak"* (= optie B).
Buiten het spel getest (scratch fcqsbB 4/4, fcq_check 0 fouten). NIET in het spel gezien. Eerst Extras → Cozy Sleeping
Bag → "Help me with this".
- [ ] Onder op het slaapzak-kaartje staat "Quest 1 of 6" (bij de tweede quest "Quest 2 of 6", enz.).
- [ ] **Een character dat nog nooit met een flight master praatte:** onderaan staat "Talk to a flight master once, so MH
  knows where you can fly. Until then MH counts no flights."
- [ ] **Na één keer de vluchtkaart open:** die regel is weg; "The way there: …" kan nu een vlucht noemen als dat sneller is.
- [ ] De gewone class-quest-kaartjes (niet de slaapzak) zijn niet veranderd: geen "Quest N of …", geen flight-master-regel.

## 7 dec (regie-fixes) — FOREVER: verborgen talenten tellen niet mee + Hemorrhage zonder percentage (`/reload`)

Rob via Sparring 07-12, letterlijk: *"Op vraag twee en drie is het antwoord ja."* Buiten het spel getest (scratch specband
5/5). NIET in het spel gezien.
- [ ] **Elke class, `/mh macros check`:** de regel "spec: …" noemt dezelfde richting als vóór de update (je eigen talenten zijn
  niet veranderd). Alleen wie met een macro een verborgen talent kocht, ziet erachter "[… hidden talent(s) off the grid
  not counted …]".
- [ ] **Rogue, MH → Forever → Zo speel je → Subtlety, regel "30: Hemorrhage":** er staat "your Rupture and Garrote do
  more damage to that enemy", zonder "15%". (Ook in het Nederlands: "meer schade op die vijand".)

## 7 dec (class-quest-kaartje rustig) — FOREVER: het class-quest-kaartje komt alleen nog bij een nieuwe stap (`/reload`)

Rob, 6 dec in Sparring 06-12, letterlijk: *"Ja maar dat doen we morgen"*. Buiten het spel getest (scratch fcqquiet 16/16,
fcq_check 0 fouten). NIET in het spel gezien. Het gaat om het kleine kaartje met je class-icoon (de class-quest-stap).
- [x] *(Rob, 7 dec, Shaman 19 in Crossroads, via Sparring: "Er komt geen Class Quest-kaartje vanzelf in beeld op dit
  moment.")* **Na `/reload` en na inloggen:** het kaartje komt NIET vanzelf in beeld, ook niet als het vóór de reload open
  stond. `/mh classquest` zegt onderaan "small step window: … just logged in or after a loading screen: this step noted
  quietly …".
- [ ] **Andere zone, vliegen, dungeon in/uit, een quest van iets anders aannemen:** het kaartje komt niet.
- [ ] **Een nieuwe stap** (class-quest aannemen, een doel afronden, inleveren, level-up met een nieuwe class-quest): het
  kaartje komt. Gebeurt dat in een gevecht of dungeon, dan pas als je daaruit bent.
- [ ] **Kaartje open en je loopt verder:** het blijft staan en volgt de stappen, zoals altijd.
- [ ] **Kaartje dicht met Escape of het kruisje, daarna `/reload`:** het blijft weg tot de volgende stap.
- [ ] **"Show the way"** (Doe dit nu of het overzicht): het kaartje komt meteen terug.
- [ ] `/mh classquest` noemt onderaan ook "last step it came up for: …".

## 6 dec (slaapzak-kaartje) — FOREVER: het slaapzak-kaartje springt niet meer ongevraagd in beeld (`/reload`)

Rob (level-14 Shaman), letterlijk: *"Ik krijg onverwachts deze meldingen tussendoor. Zie je dat ik eigenlijk niet precies
weet wanneer die kwam, maar ineens stond hij weer in beeld."* Oorzaak (Sparring GEMETEN in de SavedVariables): het
"aan"-vinkje gold voor je hele account. Buiten het spel: fcq_check OK, luac OK. NIET in het spel gezien.
- [x] *(Rob, 7 dec: "Ik zie ook geen slaapzak meer in beeld komen.")* **Na `/reload` op een character waar je niets met de slaapzak deed:** het kaartje komt NIET. `/mh classquest` zegt
  bij Cozy Sleeping Bag "extra switched on for this character: false (…)" en onderaan "small step window: … an extra
  (sleepingbag): its card only comes up after Help me with this …".
- [x] *(Rob, 7 dec, zelfde zin)* **Inloggen, andere zone, quest aannemen van iets anders:** het slaapzak-kaartje komt niet uit zichzelf.
- [ ] **Overzicht → Your class → Extras → "Help me with this":** nu komt het kaartje wel. Bovenaan staat "EXTRA · FROM
  LEVEL 14" (niet meer "SHAMAN · LEVEL 14").
- [ ] **Zelf een quest van de slaapzak aannemen of inleveren:** het kaartje komt (in een gevecht of dungeon pas daarna).
- [ ] **Kaartje met Escape weg:** het komt pas terug bij de volgende slaapzak-quest of als je weer op de knop drukt.
- [ ] **Een ander character:** moet zelf op "Help me with this" drukken; het vinkje van je Shaman geldt daar niet meer.
  (Het oude account-vinkje is weggegooid; ook je Shaman moet één keer opnieuw drukken, tenzij hij de quest al heeft.)

## 6 dec (shaman shocks) — FOREVER: Shaman Flame Shock in de rij, Earth Shock om te onderbreken (`/reload`; punt SH)

Rob via Sparring, letterlijk: *"Ik heb meer het idee dat Earth Shock een interrupt meer is dan iets wat je erop doet"*, en
op het voorstel: *"ja"*. Buiten het spel gezien in de class_check-dump (level 18 Enhancement). NIET in het spel gezien.
Waar: MH → Forever → "Wat druk je in", met je Shaman (Enhancement), level 10 of hoger.
- [x] *(Rob, 7 dec, Shaman 19: screenshot toont deze rij; Sparring: "Klopt.")* **Rij "1 vijand":** Searing Totem (4) →
  Lightning Bolt (1) → Flame Shock (2). Earth Shock (E) staat er NIET meer in.
- [x] *(zelfde screenshot)* **Direct onder die rij** (niet weggevouwen) twee regels: "Enemy will die within 12 seconds, or is it already
  burning? Earth Shock (**E**) instead of Flame Shock." en "Enemy that casts spells? Use no shock until it starts a spell, then Earth Shock (**E**)
  stops it. All shocks share one cooldown."
- [ ] De oude regel "In a group? Flame Shock (2) one time, Earth Shock the next: take turns." is WEG.
- [ ] **Muis op het Flame Shock-icoon:** "… keep it free for Earth Shock." en (vanaf 12, als er een rij voor meer vijanden
  is) "Several enemies: first on the one with the most health, then on another enemy that will live long."
- [ ] **Vanaf 25, met Stormstrike:** muis op het Stormstrike-icoon: "After Stormstrike your next Earth Shock hits harder:
  use it now if the shocks are ready." (Buiten het spel NIET te zien: de checker kent geen talenten.)
- [ ] **Rij voor meer vijanden** blijft Searing Totem → Fire Nova → Flame Shock.
- [ ] Zo speel je → Enhancement, stap 4: "Flame Shock (2, from 10) on an enemy that will live 12 more seconds. Already
  burning, or the enemy will die sooner: Earth Shock (E). With Stormstrike (from 25), press it right after Stormstrike …"
- [ ] (Als je een Elemental of Restoration Shaman hebt) de caster-regel staat daar ook onder de rij; de rij zelf is niet
  veranderd.

## 6 dec (rust bij level-up) — FOREVER + MIDNIGHT: geen pop-ups bij een level-up in een gevecht of dungeon — 🔴 spel HELEMAAL herstarten (nieuw bestand)

Samtat (Discord #suggestions): *"When in combat or in dungeons get lvl, i hope, that midnight helper do not make any pop
up on screen, it's bit annoying."* Rob via Sparring, letterlijk: *"doe maar A"*. Buiten het spel getest (scratch
calmtest 12/12; fcq_check 0 fouten). NIET in het spel gezien.
- [ ] **Level-up buiten een dungeon en buiten een gevecht:** alles zoals altijd en meteen: vuurwerk, en (Forever) de
  trainer-pagina en "Doe dit nu" als er iets nieuws is.
- [ ] **Level-up in een dungeon (of delve):** geen vuurwerk, geen trainer-pagina, "Doe dit nu" en het class-quest-kaartje
  gaan niet open. Chatregels mogen wel. `/mh calm` zegt "waiting: in an instance (party)" en wat er wacht.
- [ ] **Daarna de dungeon uit:** binnen een paar tellen komt alles één keer, met je nieuwste level (bij twee level-ups
  in de dungeon dus niet twee keer vuurwerk).
- [ ] **Level-up midden in een gevecht (buiten):** hetzelfde, en het komt zodra het gevecht klaar is.
- [ ] **Stond "Doe dit nu" al open in de dungeon?** Dan blijft hij gewoon open.
- [ ] **Midnight, max level halen in een dungeon:** het "You are 90"-venstertje komt pas als je eruit bent.
- [ ] `/mh fireworks` zegt nu "Last burst: …" (met "waiting" als hij wacht).

## 6 dec (slaapzak) — FOREVER: questketen Cozy Sleeping Bag, voor elke class (`/reload`; idee van Samtat)

Rob via Sparring, letterlijk: *"Ja slaapzak"*, en later: *"We moeten iets anders vinden op de extra's, zoals de sleeping
bag, zodat dat ergens een soort iets apart wordt. Want hierbij, 'doe dit nu', wordt het een beetje verplicht, en dat klopt
niet."* → *"Ik kies voor optie A"*. Zes quests, alleen dingen op de grond die je aanklikt. Horde begint in The Barrens,
Alliance in Westfall. Buiten het spel getest (scratch fcqsb 16/16; fcq_check 0 fouten). NIET in het spel gezien.
- [ ] **"Doe dit nu", op elk level:** NIETS over de slaapzak (ook niet als tip), en "Wijs de weg" wijst er nooit uit
  zichzelf naartoe.
- [ ] **Overzicht → Your class → nieuw tabje "Extras":** één rij "Cozy Sleeping Bag" met uitleg (wat je krijgt, Well-Rested,
  zes quests vanaf level 14, geen monsters, de vier gebieden) en onderaan "Not started …". Knop "Help me with this".
  Onder level 14: "Possible from level 14.".
- [ ] **Druk op "Help me with this":** de pijl gaat naar het eerste ding (Horde: The Barrens 46.4, 73.9; Alliance: Westfall
  37.4, 50.7) en het losse kaartje verschijnt ("For every class · reward: Cozy Sleeping Bag"). De knop heet nu "Show the way".
- [ ] **Zonder de knop, maar zelf de eerste quest aangenomen:** het kaartje komt ook (de slaapzak staat dan "aan").
  (6 dec later: kop "EXTRA · FROM LEVEL 14", en het kaartje komt alleen op dat moment, niet bij elke login; zie
  "slaapzak-kaartje".)
- [ ] **Na elke stap:** het kaartje wijst naar het volgende ding; na "Wijs de weg" loopt de pijl vanzelf mee.
- [ ] **Stap 1 inleveren:** klik je op Burned-Out Remains of op een Nailed Plank? (De bronnen zijn het oneens; ze liggen
  op dezelfde plek.) Zeg welke het was, dan zetten we de goede naam erin. `/mh classquest` zegt hetzelfde bij "NOT SURE".
- [ ] **Loch Modan (Carved Figurine):** de plek-regel zegt "on a ledge above the waterfall, below the dam; jump down
  carefully". Klopt dat?
- [ ] **Arathi (Messenger Bag en de slaapzak zelf):** de plek-regel zegt "on top of the wall; on foot, climb up from the
  Hillsbrad Foothills side over a cart". Klopt dat?
- [ ] **Laatste quest ingeleverd:** vuurwerk (zoals bij een level-up; in een gevecht pas daarna). `/mh fireworks` zegt
  "Last burst: Cozy Sleeping Bag: shown". Daarna is het kaartje weg en zegt het tabje Extras "Done: you have it.".
- [ ] **Class quests-pagina:** de slaapzak staat daar NIET (het is geen class quest).
- [ ] **Duits of Frans (wie dat heeft):** de dingen heten zoals het spel ze noemt, bv. deDE "Ausgebrannte Überreste".

## 6 dec (Kor Gem) — FOREVER: een zij-quest blijft niet meer hangen na de hoofdketen (`/reload`; Discord-melding)

Samtat (Discord): *"Is this a notification from Midnighthelper? How can I get rid of it? I completed that questline the
day before yesterday."* Zijn Home-kaart bleef "Seeking the Kor Gem" tonen, terwijl hij Wolfsbane al af had.
- Buiten het spel getest (scratch fcqgem, 5/5): Undead Paladin 26 met Wolfsbane af en 95042 nooit ingeleverd → "not
  needed any more: quest 95036 of the main chain is done"; zonder 95036 wordt de Kor Gem nog wél gevraagd (controle);
  Alliance-tweeling Verigan's Fist: erts- en gem-quest niet meer nodig na 1654.
- [ ] **Rob heeft geen Undead Paladin 20+.** Wie er wel een heeft: `/mh classquest` toont bij de Kor Gem de reden hierboven,
  en de Home-kaart toont de volgende keten.

## 6 dec (post) — FOREVER: envelopje in "Doe dit nu" als er post klaarstaat (`/reload`)

Rob, letterlijk: *"Kunnen wij in (doe ik nu in het fancy onderin links naast de gear) een envelopje krijgen? En als ik
die aanklik, de link naar de dichtstbijzijnde brievenbus"*. Dorpsbrievenbussen (Robs "B") komen later, na onderzoek
ronde B; nu kent MH de bussen in de hoofdsteden, Gadgetzan en Everlook.
- [x] **Eerst één keer, in Forever:** `/run print(HasNewMail)`. Zegt de chat "function: …", dan kan MH het lezen.
  Zegt hij "nil", geef dat door (dan kan het envelopje niet werken). ✅ Rob 6 dec, letterlijk: *"Als ik die opdracht
  "print has new mail" doe, dan krijg ik `true`."* → HasNewMail bestaat in Forever en werkt (GEMETEN).
- [x] **Post klaar (bijv. van de auction house):** onderin "Doe dit nu", links naast het getal van je gear, staat een
  klein envelopje. Muis erop: "You have mail" en "Nearest mailbox: <plek>, <afstand>". Klik: de pijl gaat naar die bus.
  ✅ Rob 6 dec (screenshots: "Je hebt post / Dichtstbijzijnde brievenbus: Orgrimmar, 2327 meter / Klik: …"; pijl "de
  flight master: vlieg naar Orgrimmar, Durotar 480 m", Rob in The Barrens), letterlijk: *"Ik krijg inderdaad een keurig
  envelopje … en als ik die aandruk, dan krijg ik keurig de pijl … Dus dat stukje werkt."* Na de dorpsbussen hoort hier
  Crossroads te winnen.
- [x] **Post opgehaald:** het envelopje is weg. ✅ Rob 6 dec, letterlijk: *"Ik heb mijn post opgehaald. Er zat allemaal
  geld in, dus daar was ik blij mee. Even kijken: het envelopje is inderdaad verdwenen, dus dat kan je ook afvinken."*
- [x] **Dorpsbussen (nieuw, `/reload`):** met post in The Barrens bij de Crossroads: de muis op het envelopje noemt nu
  The Barrens met een korte afstand (de bus van Crossroads), niet meer Orgrimmar. Ook te zien zonder post met
  `/mh mail test`. In Find → Mailbox staan nu ook de dorpen. ✅ Rob 6 dec via Sparring, letterlijk: *"En ik heb net ook
  weer post gekregen, en hij stuurt me inderdaad keurig naar de dichtstbijzijnde brievenbus … Als de post opgehaald
  heb, dan gaat het envelopje ook weer weg."* en *"En het was de briefbus in Crossroads."*
- [ ] **In een gevecht, als geest, of in een dungeon:** geen envelopje.
- [ ] **Zonder echte post:** `/mh mail test` toont het envelopje (zelfde knop en pijl); `/mh mail stop` haalt het weg.
  `/mh mail` zegt of het spel post meldt en welke bus het dichtst bij is.

## 6 dec (dood) — FOREVER + MIDNIGHT: geen "doe iets"-meldingen als je dood of een geest bent (`/reload`; niet in 5.18.1)

Rob, letterlijk: *"Nu staat er midden in het beeld: 'Je shield is weg, lightning shield. Klik op het icoon om te casten.'
Maar dat kan pas als ik weer in leven ben."*
- [ ] **Forever, Shaman zonder Lightning Shield: ga dood.** De buff-melding midden in beeld (icoon + "Je shield is weg …")
  verdwijnt. Ook als geest blijft hij weg.
- [ ] **Revive (bij je lijk of de Spirit Healer):** de melding komt meteen terug.
- [ ] **Als geest `/mh buffs`:** de chat zegt "icon hidden: you are dead or a ghost".
- [ ] **"Doe dit nu" open, ga dood:** het venster gaat weg; `/mh donow check` zegt "you are dead or a ghost". Na reviven
  komt het terug (als er iets te doen is). Het venster "Je bent dood" zelf blijft gewoon.
- [ ] **Iets om te openen in je tas (knop "open"), ga dood:** de knop gaat weg; na reviven terug.
- Midnight (zelfde regel, niet apart te zien zonder doodgaan): de buff-melding, de "open"-knop, de interrupt/dispel-
  melding en het Delve-itemsvenster (alleen als het vanzelf opende).

## 6 dec (vluchten Midnight) — MIDNIGHT: dezelfde aftelklok, nu ook in Midnight — 🔴 spel HELEMAAL herstarten

🔴 Nieuwe bestanden: sluit WoW helemaal af en start opnieuw (een `/reload` is niet genoeg). Ook Forever herstarten: de
vluchtcode is daar verhuisd naar een gedeeld bestand (zelfde gedrag).
- [ ] **`/mh flighttimer test`** (Midnight): bovenaan in beeld een klein donker paneel "Test flight", telt af vanaf ~0:30
  met een goud balkje. Na ~30 s weg. Verslepen kan (niet in een gevecht).
- [ ] **Eerste vlucht op een route:** klik een vliegpunt. Het paneel telt OP ("To <plek> (first time: counting up)").
  Bij de landing is het weg.
- [ ] **Daarna `/mh flighttimer`:** "learning:" zegt "flight <getal>><getal> timed: … s". De regel "where from / to"
  noemt "flight map pins" (of "GetAllTaxiNodes"). Geef door wat er staat.
- [ ] **Dezelfde vliegkaart nog eens, muis op dat vliegpunt:** onder de naam "Flight time: 1:52" (de geleerde tijd).
  Een vliegpunt waar je nog niet heen vloog: géén regel (Midnight schat niet).
- [ ] **Dezelfde route nog eens vliegen:** het paneel telt nu AF, zonder ~.
- [ ] **Instellingen → Route-pijl → "Flight timer and flight times" uit:** geen paneel en geen tooltip-regel meer.
- [ ] **Forever (na herstart):** de klok en tooltip werken als vóór vandaag (geleerde tijden blijven).

## 6 dec (vluchten) — FOREVER: aftelklok tijdens een vlucht, vliegtijd op de vliegkaart — 🔴 spel HELEMAAL herstarten

🔴 Nieuw bestand: sluit WoW helemaal af en start opnieuw (een `/reload` is niet genoeg).
⚠️ FlightGames staat ook aan in je Forever-map. Dan blijft MH stil (Rob via Sparring 06-12, letterlijk: *"ik kies voor
a maar ik wil wel een optie voor mezelf om hem te testen"*). Om MH's klok tóch te zien: **`/mh flighttimer force on`**
(terug: `force off`). Of zet FlightGames even uit (karakterscherm → AddOns).
- [ ] **FlightGames aan, `/mh flighttimer`:** de chat zegt "FlightGames: loaded; force: off -> MH stays quiet". Vlieg of
  wijs een vliegpunt aan: alleen FlightGames' klok en regel, niet die van MH.
- [x] **FlightGames aan, `/mh flighttimer force on`:** nu zie je MH's klok en tooltip-regel náást die van FlightGames.
  De punten hieronder kun je zo testen. ✅ Rob 6 dec (2 screenshots via Sparring 06-12: MH's paneel en tooltip-regel
  naast die van FlightGames).
- [ ] **`/mh flighttimer test`**: bovenaan in beeld komt een klein donker paneel "Test flight" met een tijd die aftelt
  vanaf ~0:30 en een goud balkje dat leegloopt. Na ~30 s verdwijnt het. Je kunt het verslepen (niet in een gevecht).
- [x] **Bij een flight master, vliegkaart open, muis op een ander vliegpunt:** onder de naam staat "Flight time: about
  1:50" (een schatting, op 10 s afgerond). Een route die je al eens vloog: "Flight time: 1:52" (zonder "about").
  ✅ Rob 6 dec (screenshot: "Orgrimmar, Durotar … Flight time: 2:21 [FlightGames] / Vliegtijd: 2:22 [MH]"), letterlijk:
  *"zie screen dat hij ook de vliegtijd keurig bijhoudt. Ben hier stiekem heel blij mee."* (1 s verschil met FlightGames.)
- [ ] **Daarna `/mh flighttimer`:** de regel "flight map tooltip: last hovered on …" zegt **TaxiFrame (buttons)** of
  **FlightMap (pins)**. Graag doorgeven welke: dat weten we nog niet (nooit gemeten welke vliegkaart Forever heeft).
- [x] **Vlieg een route:** het paneel telt af naar de landing ("~1:50" met ~ = schatting; zonder ~ = geleerd), met
  "To <plek>" eronder. Een route zonder bekende tijd telt op ("first time: counting up"). Bij de landing is het weg.
  ✅ Rob 6 dec (screenshot: "0:43 / Naar Crossroads, The Barrens", geel balkje, geleerde tijd zonder ~), letterlijk:
  *"Ja, die mag je afvinken"*.
- [ ] **Na de landing `/mh flighttimer`:** de regel "learning:" zegt "flight 23>25 timed: … s". Vlieg dezelfde route
  nog eens: nu zonder ~.
- [ ] **`/reload` midden in een vlucht:** het paneel komt terug en telt gewoon verder (niet opnieuw vanaf het begin).
- [ ] **Quiet helpers → "Flight timer and flight times" uit:** geen paneel en geen tooltip-regel meer.
- Buiten het spel getest (scratch flytest, de travel-harness): direct Orgrimmar → Crossroads 110 s, twee hops 218 s,
  zonder route-info dezelfde uitkomst via de kortste weg, een geleerde tijd wint, je eigen punt en een onbekend punt
  geven geen tijd. 8/8 goed.

## 6 dec (secret-tooltip) — FOREVER + MIDNIGHT: geen foutmelding meer bij spell-tooltips in een gevecht (`/reload`)

Een speler kreeg via Discord "ForeverProfGuide.lua:148: attempt to compare field 'id' (a secret number value …)". Dat
gebeurde met de muis op een spell in Blizzards damage meter, in een gevecht.
- [ ] **Forever, in een gevecht:** open Blizzards damage meter en ga met de muis over de spells. BugSack blijft stil.
- [ ] **Mage, buiten een gevecht:** de tooltip van Study (spell 1302508) toont nog steeds de bibliotheek-regel en de
  veren-regel.
- [ ] **Bij een verkoper, met je laatste beroeps-tool in je tas:** de rode regel "dit is je laatste" staat er nog.
- Buiten het spel: lint-regel [35] keurt alle 17 tooltip-plekken goed. Een secret value kun je niet nabouwen, dus
  alleen in het spel echt te zien.

## 6 dec (gear-tip) — FOREVER: Agility, Stamina en Armor tellen een beetje mee (Shaman, Paladin, Prot); Hunter (`/reload`)

Waar: Forever, de tooltip van een item in je tas (de groene regel "MH: …" onderaan).
- [ ] **Ima Shammydude (Shaman), Fine Leather Belt in je tas, Handstitched Leather Belt aan:** de groene regel "MH: -1
  Strength, +2 Agility, +2 Stamina, +9 Armor over what you wear (the extra stats outweigh it for a Shaman)." In "Doe
  dit nu" komt hij als upgrade met [Wear it].
- [ ] **Shaman: een item met alleen meer Strength:** de reden blijft "(main stats for a Shaman)".
- [ ] **Paladin (zonder richting of Retribution):** zelfde soort riem → ook een groene regel, met "(the extra stats
  outweigh it for a Paladin)". In "Doe dit nu" staat bij de stats NIET meer de zin over Stamina bij een gelijkspel
  (Stamina telt nu altijd een beetje mee, zoals bij de Shaman).
- [ ] **Hunter zonder richting / Beast Mastery / Marksmanship:** in "Doe dit nu" staat bij de stats nu ook de zin dat
  Stamina een gelijkspel beslist (zoals bij de andere classes). Twee items met dezelfde Agility: meer Stamina wint.
- [ ] **Paladin met richting Protection (tank):** een item met meer Stamina en iets minder armor heet nu "beter"
  (was vaak "ongeveer gelijk"); een item met alleen meer armor zegt "(more armor, no stat difference)"; +4 Strength wint
  NIET van +2 Stamina. Gewichten (AFGELEID): Armor 0,025, Intellect 0,15, Strength 0,1, Agility 0,1 per punt.
- [ ] **Bijvangst:** een verlies van precies 10 spell damage staat nu als "-10" in de regel (was "-11").
- Buiten het spel getest: Robs riem = upgrade; +3 Strength wint van +3 Stamina +10 Armor; +2 Strength wint van +4
  Agility; Warrior ongewijzigd; Prot 5 gevallen goed (scratch qhtest).

## 6 dec (gebied-tip) — FOREVER: "Tijd voor een nieuw gebied" in "Doe dit nu" — 🔴 spel HELEMAAL herstarten

🔴 Nieuw bestand: sluit WoW helemaal af en start opnieuw (een `/reload` is niet genoeg).
✅ De meting van eerder vandaag (`/mh queststeps`) is gedaan (Rob, 2× gedraaid) en weer uit MH gehaald.
⚠️ De tip zwijgt als Polestar of Zygor geladen is (zo gekozen). Rob gebruikt Polestar: test met `/mh zonetip test
<level>`, of zet Polestar even uit (karakterscherm → AddOns) voor de echte tip.
- [ ] **`/mh zonetip`** (Polestar aan): de chat zegt "No tip: a quest guide runs (Polestar)". Zo bedoeld.
- [x] **`/mh zonetip test 26`** in The Barrens (ook met Polestar aan): de chat toont de regel die je zou zien
  ("Next zone: …") en zet meteen de pijl, met "Arrow to …". ✅ Rob 6 dec (screenshot via Sparring 06-12: "level 26,
  zone The Barrens (10-25), faction H, guide Polestar … Volgend gebied: Ashenvale (levels 19-30) … Pijl naar
  Ashenvale"; op de vraag of de pijl echt naar Ashenvale wees, letterlijk: *"JA"*).
- [ ] **Polestar uit, in een gebied dat te laag is** (bijv. level 21+ in The Barrens, of 11+ in Durotar): in "Doe dit
  nu" staat bij de tips "Your zone is getting too low for your level. Next zone: … (levels …)". De gebiedsnaam zoals
  jouw spel hem noemt.
- [ ] **Knop "Next zone"** onder het venster: de pijl wijst naar het midden van dat gebied; in de chat "Arrow to …".
- [ ] **In een gebied dat nog past** (bijv. level 15 in The Barrens): geen tip. `/mh zonetip` zegt "not too low yet".
- [ ] **In een stad** (Orgrimmar): geen tip; `/mh zonetip` zegt dat MH voor dat gebied geen levels heeft.
- Buiten het spel getest: 13 gevallen goed (Horde/Alliance, stad, gevecht, instance, Polestar, Zygor, level 60).

## 5 dec (avond) — FOREVER: Target-knop van het rare-venster + Hearthstone op dezelfde kaart (`/reload`)

**Rare-venster, knop Target** (Rob kreeg 2× "[ADDON_ACTION_FORBIDDEN] … RunMacroText()" bij Captain Flat Tusk).
Waar: Forever, het venster dat opent als je een rare ziet (bovenaan het scherm), knop links onderin.
- [ ] **Een rare zien, op Target klikken:** de rare wordt je target. Geen foutmelding (BugSack blijft stil).
- [ ] **Staat de rare te ver weg** (geen naamplaatje boven zijn hoofd): geen knop, maar de tekst "Target: kom dichterbij".
  Loop dichterbij: de knop komt terug. ⚠️ Staan je vijand-naamplaatjes uit (toets V), dan is er nooit een knop.
- [ ] **Zonder rare testen:** target een gewoon monster, typ `/mh rares test`, druk Escape (geen target meer), klik
  Target in het venster: het monster is weer je target, zonder fout.
- [ ] **`/mh rares why`:** de regel "Target button:" zegt welke unit de knop target (bijv. "nameplate3").

**Hearthstone op dezelfde kaart** (Rob: *"b"* = alleen als lopen meer dan 3 minuten langer duurt).
Waar: Forever, de pijl/route naar een doel (bijv. een trainer), met je Hearthstone in je tas en klaar.
- [ ] **Robs geval: 977 m naar de trainer in Razor Hill, HS ook in Razor Hill:** MH laat je nog steeds lopen (dat
  scheelt minder dan 3 min). Zo bedoeld.
- [ ] **Ver weg op dezelfde kaart** (bijv. ver buiten Razor Hill in Durotar, HS in Razor Hill, doel in Razor Hill):
  de eerste stap is "Use Hearthstone", met ongeveer een halve minuut.
- [ ] **HS op cooldown:** dan nooit de HS, gewoon lopen.
- [ ] **`/mh travel`** (met een doel op de pijl): de regel "hearthstone on your own map" zegt "used", "ready, but walking
  is not more than 3 min longer" of "not ready".
- Buiten het spel getest (`tools/travel_harness/forever_test.lua`): 10 van 10 goed, ook Moonglade en de Mage-teleports
  blijven uit.

## 5 dec (na 5.18.0) — FOREVER: tooltip op de spellnamen in "Zo speel je" (`/reload`)

Waar: Forever, het overzicht (`/mh play`, of het tabblad "Zo speel je"), elk tabblad.
✅ Rob 5 dec (via Sparring 05-12), letterlijk: *"onderstaan getest en goed gekeurd :"*, met daaronder Sparrings lijstje
(lichtblauw/goud, tooltip met jouw rang, shift-klik). Daarmee is ook de blauwe kleur goedgekeurd. De drie punten
daaronder zaten niet in dat lijstje en staan nog open.
- [x] **Spellnamen zijn lichtblauw.** In de tekst staan de spellnamen nu lichtblauw (zoals een link in de chat). Een
  vetgedrukte (gouden) naam blijft goud. Wat je ziet: verder dezelfde tekst, niets verschoven.
- [x] **Muis op een blauwe (of gouden) spellnaam:** de tooltip van het spel zelf, met de rang die jij kent (kent je
  character hem nog niet: de eerste rang). Muis eraf: de tooltip gaat weg.
- [x] **Shift-klik op een spellnaam** met de chat open: de spell-link komt in je chatregel.
- [ ] **Een naam IN een ander woord wordt niet blauw** (bijv. "Heal" in "Healing Touch" is één link: Healing Touch).
- [ ] **Andere taal (als je een niet-Engelse client hebt):** de namen zoals jouw client ze noemt worden blauw. ⚠️ Een
  verbogen vorm (Russisch, of een Duits woord met een andere uitgang) wordt NIET blauw; dat is zo gebouwd.
- [ ] **`/mh howtolinks`** (na het openen van "Zo speel je"): in de chat hoeveel plekken een link kregen en welke spells.
  Buiten het spel getest (alle 9 classes, Engels): 2293 links, 0 fouten in de opmaak.

## 5 dec (code-doorlichting C1) — Forever-bestanden alleen nog in de Forever-toc — 🔴 spel HELEMAAL herstarten

🔴 **Een `/reload` is hier NIET genoeg.** De toc is veranderd: sluit WoW helemaal af en start opnieuw. Doe dat in
Midnight én in Forever. 106 Forever-bestanden staan nu alleen nog in de Forever-toc. In Midnight deden ze toch al niets
(ze stoppen bovenaan). Midnight laadt nu alleen sneller.

✅ **Beide punten: Rob 5 dec** (via Sparring 05-12, letterlijk: *"Ik heb zowel de Midnight als de Forever-varianten
allebei opgestart, en alles werkt probleemloos zonder fouten."*).

- [x] **Midnight, na het herstarten: geen rode foutmelding** (BugGrabber leeg). Open `/mh`: alles werkt zoals altijd.
- [x] **Forever, na het herstarten: geen rode foutmelding**, en alles doet het nog: "Doe dit nu", het overzicht, de
  trainer met de pijl, de toetsenblok, buffs en tassen, de dungeon-gids. Wat je ziet: precies zoals gisteren.

## 5 dec (code-doorlichting) — onderhoud, MIDNIGHT én Forever (`/reload` is genoeg)

Geen nieuw bestand en geen toc-wijziging, dus een `/reload` is genoeg (geen herstart). De meeste punten zie je niet:
ze maken de addon lichter of zuiniger. Test vooral dat alles nog werkt zoals altijd.

- [x] **Na `/reload`: geen rode foutmelding** (BugGrabber leeg). Waar: meteen na het laden, in Midnight en in Forever.
  ✅ Forever gezien (Rob via Sparring 05-12, 5 dec: *"forever reload gedaan geen errors, ik log nu in in midnight"*).
  ✅ Midnight gezien (Rob via Sparring 05-12, 5 dec: *"zowel midnight als in een dungeon met buffs geen errors !!"*).
- [ ] **Delve: de lijst met delve-spullen en de coach doen het nog.** Waar: in een delve. Wat je ziet: de popup met
  spullen en de coach-regels komen zoals altijd (ze kijken nu 4× per seconde i.p.v. elk beeldje; je merkt geen verschil).
- [ ] **Reispopup met de Hearthstone (verkeerde zone voor een delve) in een gevecht + Escape.** Wat je ziet: Escape sluit
  hem NIET zolang je vecht, en er komt GEEN rode fout. Na het gevecht sluit Escape hem weer gewoon.
- [ ] **Het venster met de Hearthstone/teleport-knop van een route (onder "Reizen") in een gevecht.** Wat je ziet:
  slepen doet niets tijdens het gevecht en Escape sluit hem niet; GEEN rode fout. Buiten een gevecht: slepen en Escape
  werken gewoon. Begon je te slepen vlak voor het gevecht, dan zet hij zich neer zodra het gevecht klaar is.
- [x] **Ontbrekende buff (Midnight), solo en in een 5-man dungeon.** Wat je ziet: de buff-melding komt en gaat zoals
  altijd, ook voor een groepslid zonder jouw buff. ⚠️ Dit is het testpunt voor de dungeon: de melding luistert nu alleen
  naar jou en party1-4 (in een raid nog naar iedereen). Komt de melding te laat of niet meer → meld het.
  ✅ Geen errors, solo en in een dungeon (Rob via Sparring 05-12, 5 dec: *"zowel midnight als in een dungeon met buffs
  geen errors !!"*). ✅ Op tijd (Rob via Sparring: *"buff meldingen kwamen keurig op tijd trouwens"*).
- [ ] **De pijl van een route (bijv. een rare of een delve) wijst en verspringt zoals altijd.** Wat je ziet: geen verschil.
- [ ] **Startscherm (Home) en het Rares-scherm open laten staan terwijl je een quest inlevert of loot.** Wat je ziet: ze
  werken zich bij zoals altijd, hooguit een fractie van een seconde later.
- [ ] **Toetsen opslaan (indeling, balk 8, Forever-macro's) en een macro bijwerken.** Wat je ziet: gewoon zoals altijd.
  Lukt het opslaan niet, dan staat er nu een regel in de chat ("the game did not save the keys…") i.p.v. niets.

## 5 dec (later) — FOREVER: "Doe dit nu" blijft staan in een gevecht + stille kamer-meter (`/reload`)

**A. "Doe dit nu" in een gevecht** (nieuwe instelling, staat standaard AAN)
- [x] **Forever, "Doe dit nu" staat open. Begin een gevecht:** het venster blijft staan (vroeger verdween het).
  ✅ Rob 5 dec (via Sparring 05-12, letterlijk: *"Doe dit nu, blijft in een gevecht keurig openstaan."*).
- [x] **Zelfde, met een upgrade in je tas:** de regel "Upgrade … [Aantrekken]" wordt in het gevecht grijs en zegt "na
  het gevecht". Na het gevecht wordt [Aantrekken] weer groen.
  ✅ Rob 5 dec (via Sparring 05-12): screenshot in een gevecht, "Upgrade: [Rusty Hatchet] · Main Hand · +0.8 damage per
  second  na het gevecht  [Deze niet]", met als tekst letterlijk *":)"*. Na het gevecht: op de vraag "Kwam [Aantrekken]
  na het gevecht terug, en kon je de bijl aantrekken?" Rob letterlijk: *"Ja dat kwam weer terug"*.
- [ ] **Stond het venster dicht toen het gevecht begon:** het komt in het gevecht NIET vanzelf open.
- [ ] **Tandwieltje op het venster:** onder de drie keuzes staat een vierde regel "[x] Laten staan in een gevecht".
  Klik erop: in de chat "doe dit nu: verdwijnt in een gevecht en komt daarna terug." Begin een gevecht: het venster gaat
  weg, en komt na het gevecht terug (het oude gedrag). Klik nog een keer: weer aan.
- [ ] **Opties → AddOns → Midnight Helper:** onder "Venster 'Doe dit nu'" staat een vinkje "\"Doe dit nu\": laten staan
  in een gevecht" (aan). Het volgt het tandwieltje.
- [ ] **In een gevecht `/mh donow check`:** er staat "in combat: stays up …" en een regel "keep it up in a fight: on
  (in combat now: true …)".
- [ ] Geen rode foutmelding, ook niet in een gevecht ("Interface action blocked" mag ook niet komen).

**B. Stille kamer-meter** (je ziet niets; het is een meting voor het idee "Je bent in: [kamer]")
- [ ] **Ga je toevallig een Forever-dungeon in (liefst Blackrock Depths):** speel gewoon, en doe daarna (buiten de
  dungeon mag ook) één keer `/reload`. Dan staat de meting in je SavedVariables; ik lees die zelf.
- [ ] Wil je zelf kijken: in de dungeon `/mh bosses rooms`. Je ziet "now: sub '…' · minimap '…'" (in welke kamer
  je staat) en de kamers en bazen die hij opschreef. `/mh bosses check` heeft er ook één regel over.
- [ ] (Alleen als je opnieuw wilt beginnen: `/mh bosses rooms reset` gooit de meting weg.)

## 5 dec — FOREVER: drie teksten na Blizzards hotfix van 4 dec (`/reload`)

- [ ] **Hunter, Zo speel je → Marksmanship:** de zin over Lone Wolf zegt nu **15%** meer schade zonder pet (was 20%).
- [ ] **Hunter, Zo speel je → Survival, stap 5:** na "Strider Kick (vanaf 30) steeds als hij klaar is" staat nu: "hij
  deelt een cooldown met Aimed Shot en Multi-Shot".
- [ ] **Bazengids, Blackmaw Hold → Elder Shaman Bloodmane:** hij heeft nu **2** regels (geestwolven, springende bliksem).
  De regel "Haalt een nuttige spell van een speler af" is weg (Blizzard haalde dat weg in de hotfix).

## Oude tests 2-3 dec (samengevoegd 5 dec) — alles `/reload`, behalve de Overview (⚠️ HERSTART als je die nog nooit zag)

Rob via Sparring 05-12, letterlijk: *"Beide ja"* (op: "de oude tests van 2 en 3 december opschonen tot één korte lijst").
Hier staan ALLE open punten uit de secties van 2 en 3 dec, korter en per spel/onderwerp. Niets afgevinkt, niets
weggegooid. De oude tekst (ook alles wat al ✅ was) staat in `TESTLIJST_ARCHIEF.md`, "Vierde verhuizing, 5 dec".
4 dec heeft geen open punten (GEMETEN).

### Midnight — Overview (eerste pagina van MH)
- [ ] `/mh` opent op **"Overzicht"** (en: "Overview"), bovenaan in de zijbalk, boven "Deze week".
- [ ] Vijf kaarten: bovenaan breed **"Wat doe ik nu?"** (zelfde stap als "Volgende" op Deze week), daaronder **Great
  Vault** ("2 van 9 …"), **Delves** (keys, shards, Valeera-level), **Deze week in het spel**, **Gear upgraden**.
- [ ] Elke knop opent het goede tabblad: Deze week / Delves & Vault / Delves & Vault / Events / "Mijn gear".
- [ ] Venster smal maken: kaarten onder elkaar. Shift+scroll maakt alles groter of kleiner.
- [ ] Ander tabblad, MH dicht en weer open: je komt weer op Overzicht.
- [ ] Vinkje onderaan **"Open MH op Deze week, zoals vroeger"** aan: MH blijft op het laatste tabblad. Weer uit = Overzicht.
- [ ] Andere taal (als je kunt): titels en knoppen vertaald.
- [ ] **Talebound:** op Overzicht ("Deze week in het spel") en op Deze week ("In the game now") twee regels: "Nieuw sinds
  1 december: Talebound … [+]" en "Let op bij Talebound: … reservekopie maakt. [+]".
- [ ] Klik op zo'n regel: de uitleg klapt open, [+] wordt [-]. Nog een klik: dicht.
- [ ] `/mh news` toont `talebound` (tot 13 jan) en `talebound_backup` (tot 16 dec).

### Midnight — december-events in "In the game now"
- [ ] `/mh news`: onderaan `ev_delves_dec26`, `ev_middungeon_dec26`, `ev_winterveil_26`, elk "hidden — shows from …"
  (EU: Delves 9 dec, Dungeon 16 dec, Winter Veil 8 dec).
- [ ] Vanaf 8/9 dec op "This Week" in het oranje blok: "Delves Bonus Event, Dec 16 to Dec 23: …". De knop "News" wordt
  oranje. Na het event verdwijnt de regel vanzelf.
- [ ] Andere taal (als je een tweede client hebt): de eventnaam van het spel, bv. Duits "Bonusereignis: Tiefen".
- [ ] (Alleen met een Spaanse client, anders overslaan; Rob heeft die niet) De stad heet overal "Ciudad de Lunargenta".

### Forever — voor elke class
- [ ] **Paneel "What to press":** plusje/minnetje voor "Keep on" en "When needed". Klik op het kopje: klapt in met een
  teller ("When needed (9)"). Elk character onthoudt zijn eigen stand.
- [ ] **Keep on toont alleen wat je NU mist.** Zet een buff op: icoon weg binnen een seconde (buiten een gevecht). Alles
  aan: "Everything is on." met een groen vinkje. Valt er één af: icoon terug.
- [ ] Een buff van een ander (Prayer of Fortitude, Arcane Brilliance, Gift of the Wild, Greater Blessing) telt als "aan".
  Stance of vorm (Defensive Stance, Bear Form): weg zodra je erin staat.
- [ ] `/mh order why`: per buff "on / missing / unreadable", en wat ingeklapt is.
- [ ] **Tas:** helemaal vol = titel "Bags full", bijna vol = "Bags almost full". Verkoop wat het noemt: de lijst wordt
  korter; boven je grens (standaard 2 vrij) gaat het venster dicht. Met `/mh bagfull show` blijft het open.
- [ ] **Recept-tooltip:** beroep dat geen van je characters heeft = "MH: none of your characters has <beroep>". Alleen
  aan de andere kant = "MH: <beroep> only on characters you can't mail to: <namen>".
- [ ] **Troll Warrior met alleen een healing potion:** Keys & macros → macro "Healing potion" ("Press: your best healing
  potion. …") en de chatregel "a new macro you can make now: Healing potion". Een Warlock ziet nog "Healthstone …".
- [ ] **Writ-venster** open en de writ inleveren: het venster gaat vanzelf dicht.
- [ ] **Skill up (`/mh skillup`):** achter elk ontbrekend ingrediënt "about 50c (vendor)", "(auction house, from
  Auctionator)" of grijs "no price". Onder de lijst: "Buying the rest costs about …" (+ "plus 1 item(s) without a
  price"). Vendor-prijs klopt (kan lager met korting); kruid/erts alleen met een Auctionator-scan.
- [ ] **"Doe dit nu" met een upgrade:** muis op [Aantrekken] = GEEN tooltip; op de itemnaam = item-tooltip met
  vergelijking; op [Deze niet] = de korte zin. Klik op [Aantrekken] trekt het nog aan.
- [ ] **What is what (niet-Hunter):** de vier hunter-pet-onderwerpen, "Rogue poisons" en "Comprehension (mage)" staan er
  niet. Zoek "kat"/"cat" of typ "pet" in de zoekbalk bovenaan: geen pet-onderwerpen.
- [ ] Rechtsboven "Toon alle classes" AAN: alles terug. Past de tekst (ook Duits/Frans)?
- [ ] Hunter: pet-onderwerpen staan er, ook met de knop UIT. Rogue: poisons. Mage: Comprehension.
- [ ] What is what → "Finding a group": "Looking For Group. Open it with the I key".
- [ ] **Spirit Healer:** `/mh new` punt 4 zegt "free up to level 10. From level 11 … (bags too) … 25% …". What is what →
  "Resurrection Sickness" noemt "(bags too)". Sterf onder 11: MH zegt "free below level 11".
- [ ] **Ras-spells** in "Als het nodig is": Orc Blood Fury + Shatter Curse; Undead Will of the Forsaken + Cannibalize;
  Dwarf Stoneform; Human Will to Survive (Human Rogue/Hunter: Shift-E = Will to Survive); Gnome Eureka! + Escape Artist;
  Tauren War Stomp; Night Elf Elune's Light + Shadowmeld. Skyborne: geen regel.
- [ ] Night Elf als tank (Prot Warrior/Bear): GEEN Shadowmeld-regel; als dps wel. Human Rogue/Hunter: blok D heeft
  Perception. Gnome → Your race: Escape Artist "no root or slow can hold you (it does not help against a stun or fear)".
- [ ] **Toetsenblok op je andere characters:** komt "Nieuw voor je toetsenblok"? "Plaats het" (of /mh block →
  Bijwerken): daarna geen lege knoppen.
- [ ] Geen rode foutmelding na `/reload`.

### Forever — per class (Waar: "What to press" → "When needed"/"Keep on", of How you play. Regel alleen als je de spell kent.)
- [ ] **Druid:** caster: Nature's Grasp (X), 18+ Hibernate, 8+ Entangling Roots. Cat 26+ Dash (R), in een groep Cower
  (F); Cat 36+ Pounce ("from Prowl, behind it …"). Bear in een groep 28+ Challenging Roar.
- [ ] **Druid:** Barkskin (44+) in elke vorm. Als caster: poison-regel (14-25 Cure Poison, 26+ Abolish Poison, nooit
  allebei) en curse-regel; in Bear/Cat niet. Resto in een groep: Tranquility. Rebirth alleen in een groep (20+).
- [ ] **Druid Balance 40+ (talent):** Keep on = Mark of the Wild, Thorns, Moonkin Form (Ctrl-3), tooltip "(no heals in it
  …)". Ctrl-3 nog eens: weer caster? Andere richting: geen Moonkin-icoon. How you play: regel 22/32 (Soothe Animal,
  Track Humanoids).
- [ ] **Hunter:** 20+ Freezing Trap, 28+ Frost Trap. How you play → What comes later: regels op 14, 22, 24, 28, 32, 40,
  46, tracking (8 spells), traps (4); Beginner mistakes: Cheetah/Pack.
- [ ] **Mage:** Polymorph-regel. 12+ ALLEEN: Dampen Magic (in een groep weg); 20+ Mana Shield (Z). Remove Lesser Curse
  (18+), Fire Ward (20+), Frost Ward (22+). Frost 30+: Cold Snap (Shift-C).
- [ ] **Mage How you play:** 12/18 "Both go on your own Alt keys (block D)"; Dampen/Amplify-regel; 20 = de 12
  teleports/portals bij naam, runen, prijs, "group clicks the portal", "not in a fight"; 28 = Jade/Citrine/Ruby, 2 min
  gedeelde cooldown. (Shaman, Paladin, Hunter: hun Keep on is niet veranderd.)
- [ ] **Mage/Priest/Warlock → `/mh weapons`:** "New weapon type?" zegt "A weapon type you don't know yet".
- [ ] **Paladin:** Ret: Seal of the Crusader. 22+ Seal of Justice, 24+ Turn Undead, Holy/Prot 50+ Holy Wrath, 38+ Seal
  of Wisdom. "In trouble?": Divine Protection (6-33), 34+ Divine Shield, nooit allebei, vóór Lay on Hands. 18+ Blessing
  of Freedom. Blessing of Protection ("not the tank") alleen in een groep.
- [ ] **Paladin How you play:** "Seals and auras" noemt de drie resistance auras; 40 "Summon Warhorse"; Greater
  Blessings = "one cast blesses every player … of the same class".
- [ ] **Priest:** 20+ Fear Ward en Shackle Undead. Psychic Scream. Disease-regel (14-31 Cure, 32+ Abolish, nooit
  allebei). Dispel Magic (18+). Shadow: Vampiric Embrace met het talent; How you play "25 or 30".
- [ ] **Priest 30+ Keep on:** Divine Spirit (eigen toets of "block D"; hogere rang op je balk gevonden?). 60 met Prayer
  of Spirit: tooltip "(in a group: Prayer of Spirit)". How you play: Shadow 30 noemt Divine Spirit; regel vóór
  "Talents:" (Mind Soothe … Prayer of Spirit).
- [ ] **Rogue:** Gouge (6+), Sprint (10+), in een groep 16+ Feint (alleen: niet), Kidney Shot (30+), Blind (34+). Te druk?
  Zeg het: dan gaat Gouge eruit.
- [ ] **Rogue 20+ Keep on:** Instant Poison in je tas = één itemicoon, tooltip "(on both weapons)", toets van je rang op
  de balk. Geen in je tas = geen icoon; level 25 met alleen rang II = geen icoon. Alleen een slijpsteen op je wapen:
  icoon blijft; gif op main hand (en off hand als je die hebt): weg. What is what "Rogue poisons" noemt Mind-numbing en
  Wound Poison.
- [ ] **Shaman:** met Earth Totem 8+ Stoneclaw, 18+ Tremor; met Air Totem 30+ Grounding; met Water Totem 22+ Poison
  Cleansing, in een groep 38+ Disease Cleansing. Purge (12+): Shift-Q op het 4-rijen-blok, op 12x4 "block D".
- [ ] **Shaman Keep on:** weapon buff op je wapen = icoon weg (binnen 5 seconden). Alleen een slijpsteen: icoon blijft.
- [ ] **Shaman How you play:** Frostbrand-zin "Since 12 Nov"; nieuwe regels bij What comes later; Beginner mistakes:
  het element. Learn now/Next: Frost Resistance Totem "needs the Fire Totem", Fire Resistance "needs the Water Totem",
  Nature Resistance/Sentry/Windwall "needs the Air Totem".
- [ ] **Warlock:** 14+ Curse of Recklessness, 20+ Curse of the Elements (Shift-V), 26+ Curse of Tongues, 28+ Banish
  (Shift-Q), 32+ Shadow Ward, 40+ Howl of Terror, 42+ Death Coil. How you play: regel vóór "Talents:" (Eye of Kilrogg …
  Ritual of Doom).
- [ ] **Warrior:** Arms/Fury Hamstring (V); Prot geen Hamstring (V = Disarm, 18+). Prot 16+ in een groep Mocking Blow
  ("only works in Battle Stance …"), 26+ Challenging Shout; solo en Arms niet.
- [ ] **Warrior:** Arms Retaliation; Prot Shield Wall; iedereen 22+ Intimidating Shout. Fury 30-35: geen Berserker
  Rage, Intercept of Recklessness; 36+ Berserker Rage en Intercept, 50+ Recklessness. Arms 50+: geen Recklessness.
  Beginner mistakes: "… and Shield Wall … All four need a shield".
- [ ] **Warrior in een andere stance:** een stance-toets (bv. Overpower in Defensive) toont het plaatje, geen "?".

### Meetpunten (Rob kijkt en zegt wat hij ziet; er is geen goed of fout)
- [ ] Warrior: in een gevecht na Battle Shout `/mh order why`: "(read)" of "(your cast in this fight)", en bij "own cast
  in a fight" een spell-id of "secret"?
- [ ] Tracking (Find Herbs, Track Humanoids) en Trueshot Aura: verdwijnen ze uit Keep on als ze aan staan?
- [ ] Shaman: Rockbiter Weapon op je wapen: 60 of 30 minuten?
- [ ] Mocking Blow midden in een gevecht: werkt "Battle Stance, F, Defensive Stance" vlot?
- [ ] Entangling Roots op een caster: blijft hij casten terwijl hij vastzit?
- [ ] Rogue zonder richting, 30+: zie je de Kidney Shot-regel, en de Cheap Shot-regel nog?
- [ ] Vampiric Embrace: op welk level mag het talent (25, 27 of 30)? Castbaar in Shadowform?
- [ ] Berserker Rage terwijl je gefeard wegrent: kun je hem drukken, en stopt de fear?
- [ ] Paladin 34+: na Divine Shield is Blessing of Protection op jezelf geweigerd, op een groepslid lukt hij? Divine
  Protection grijs na Divine Shield?
- [ ] Shadow Priest in Shadowform: Abolish Disease op jezelf zonder uit de vorm te gaan? Divine Spirit ook?
- [ ] Prot Warrior zonder schild: geeft Shield Wall een foutmelding?
- [ ] Firestone/Spellstone: hoe lang blijft het op je wapen (2 uur of 30 min)?
- [ ] Paladin 40 na de Warhorse-quest: krijg je ook riding, en is het paard 60%?
- [ ] Druid: blijft Track Humanoids aan na Cat Form?
- [ ] Shaman: Far Sight casten of kanaliseren? Hoe vaak gaat Frostbrand af? Verkoopt een vendor Fish Oil/Shiny Fish
  Scales, en dekt Reagent Economy ze?
- [ ] Hunter: Eagle Eye zelf een plek kiezen? Eyes of the Beast: sta je stil en weerloos, en mag het in een gevecht?
  Welke regels toont Beast Lore? Haalt Viper/Scorpid Sting je Serpent Sting weg; krijg je mana van Viper Sting?
  Trackingknop bij de minimap met "Hunter Tracking"? "Enchanted Flare" (32): waar leer je hem, vervangt hij Flare?
- [ ] Mage: haalt Amplify Magic Dampen Magic weg (en andersom)? Dampen/Amplify op jezelf zonder groep? Mana Agate én
  Mana Jade tegelijk, en wacht de andere 2 minuten? Kost een teleport met Reagent Economy nog een rune?
- [ ] Gnome Priest: sterkere Power Word: Shield door Eureka!? Gnome Mage: telt damage over time mee voor Eureka!?
- [ ] Tauren Cultivation: 5 of 10 yards, instant of 3 seconden? Skyborne: Read Leyline tijdens Innervate?

## 4 dec (na 5.17.1) — FOREVER: leeg vakje op een toets die in je vorm niets doet (`/reload`)

Rob: *"Maar dit is inderdaad wat ik wil: dat als we in bear vorm gaan, die tijdelijk weg is."* Gebouwd voor elke class
met vormen of houdingen (Druid, Rogue in Stealth, Warrior-stances). Alleen op Blizzards eigen balken.

✅ **Druid-deel afgevinkt** (Rob via Sparring 04-12, getest als Druid: *"Ja, dit ziet er keurig uit. Dus dit: ja, super,
ben blij mee."*). Zijn zin is een algemene ja op de Druid; de vijf Druid-punten zijn niet één voor één genoemd.

- [x] **Druid, Bear Form:** de toetsen 2 en 3 (Moonfire, Starfire) zijn een **leeg vakje**, met het randje en de
      toetsletter nog zichtbaar. Ga je uit de vorm, dan komt Moonfire/Starfire **vanzelf** terug.
- [x] **Druid, Cat Form:** toets 3 toont **Shred** (als je die kent) en toets 2 **Rake** (vanaf 24). Een toets zonder
      kat-spell is leeg.
- [x] **In een gevecht** van vorm wisselen (Bear → Cat → normaal): de vakjes gaan mee, en er komt **geen** melding
      "Interface action blocked".
- [x] **Shift- en Ctrl-balken:** ook daar wordt een caster-spell leeg in een vorm (bijvoorbeeld Shift-1 Hurricane).
- [x] **C** blijft altijd een plaatje houden (C doet in elke vorm iets).
- [ ] **Warrior:** een toets zonder spell voor jouw stance is leeg, bijvoorbeeld F (Taunt / Mocking Blow) in Berserker
      Stance en Z (Shield Block) in Battle Stance. Wissel je van stance, dan komt het plaatje terug.
      ⚠️ Weer open (5 dec): NIET getest. Rob neemt aan dat het werkt (*"dus ik ga ervan uit dat dat bij Warrior ook
      doet"*). Het vinkje van "1 t/m 4 is goed gekeurd" ging hier dus te ver.
- [x] **Rogue in Stealth:** Evasion (Z) is leeg; uit Stealth komt het terug.
      ✅ Rob 5 dec (via Sparring 05-12, letterlijk: *"het lege vakje bij rook, dat werkt ook keurig"*; "rook" = Rogue,
      spraakherkenning).
- [x] Klopt iets niet? Typ **`/mh blockicons`** in die vorm: MH zegt per toets "EMPTY" of "shown", en waarom.

## 4 dec (dag) — FOREVER Druid: C brengt je terug naar je vorm, ook als je IN het gevecht wisselt (`/reload`)

Robs melding: *"Net was ik in B-form en ik was aan het vechten. Ik drukte op C en gelijk weer op C en ik kwam terug in
cat-form."* Nu zit het gevecht-deel van C in een verborgen knop die je vorm volgt, ook tijdens een gevecht.
⚠️ Versie 2 (4 dec avond): de eerste versie (e8960db) deed in een gevecht **niets** (vraagteken, geen spell). Nu is de
knop een gewone spell-knop, het soort dat in Forever wél werkt. En Robs regel zit erin: *"wie weet wil ik C gewoon
gebruiken om mezelf te healen"*.
Druid level 20 of hoger, met Bear Form en Cat Form, richting Bear of Cat. Eerst `/reload`, dan één keer van vorm
wisselen buiten een gevecht (dan schrijft MH je C-macro opnieuw).
✅ Versie 2 (9ca48cb) getest door Rob (via Sparring 04-12): *"Ja, alles is goed. Ik ging in beer-vorm C-D, wat hij moest
doen, dubbel kat-vorm precies hetzelfde, en in gevecht ook."* Versie 3 verandert alleen "niet in een vorm" (hieronder).
- [x] **Gewoon, in Bear:** begin een gevecht in Bear Form. Druk **C**: je komt uit Bear Form en krijgt **Rejuvenation**
  op jezelf. Druk meteen nog eens **C**: je bent weer in **Bear Form**. Een derde C: weer Rejuvenation.
- [x] **Gewoon, in Cat:** hetzelfde in Cat Form: C = Rejuvenation, C = terug in **Cat Form**.
- [x] **Robs geval:** begin in **Bear Form**, wissel IN het gevecht naar **Cat Form**. C, C: Rejuvenation, dan **Cat
  Form** (niet Bear).
- [x] **Andersom:** begin in **Cat Form**, wissel in het gevecht naar **Bear Form**, C, C: Rejuvenation, dan **Bear Form**.
- [x] **Niet in een vorm (versie 3, Rob 4 dec avond: *"anders hebben we de C niet als we tussendoor willen"*):** sta
  zonder vorm (of ga er met de hand uit) en vecht. Druk C, C, C: elke keer **Healing Touch**, net als buiten een
  gevecht. C kiest dan GEEN vorm. (Rejuvenation zonder vorm staat op F4.)
- [x] **Met de hand terug:** in Cat, C (Rejuvenation), dan zelf Cat Form aanklikken. De volgende C is weer Rejuvenation.
- [x] **Buiten een gevecht** doet C hetzelfde als eerst (geen verandering).
- [x] **Het plaatje op C tijdens een gevecht:** in Bear/Cat **Rejuvenation**, zonder vorm **Healing Touch**, geen
  vraagteken. Vlak na een C uit je vorm toont het Healing Touch, terwijl de volgende C je terugzet (dat kan een macro
  niet volgen). Geen rode foutmelding, geen "actie geblokkeerd".
- [x] **Korter gemaakt (4 dec avond, Rob: *"Maak hem eerst maar korter"*), buiten een gevecht:** het laatste stukje van
  je C-macro is korter, met dezelfde werking. Check buiten een gevecht: zonder vorm C = **Healing Touch**, in Cat Form
  C = **Rejuvenation** (je gaat uit Cat), in Bear Form C = **Rejuvenation**. Zoals altijd.
  (Level 36+ met Frenzied Regeneration op C in Bear: daar paste de plaatjes-regel eerst niet; nu wel, 245 van de 255
  tekens. Rob is 21, dus dat stuk is alleen offline getest.)
- [x] **Vraagteken weg (4 dec laat, `/reload`):** Rob zag na df5f325 nog een **?** op C in een gevecht in Bear en Cat.
  Oorzaak: bij muis-over AAN was de macro te lang, en de plaatjes-regel viel weg. Nu korter. Doe `/reload`, ga in **Bear**
  of **Cat Form** en begin een gevecht: op C staat het plaatje van **Rejuvenation**, geen vraagteken. Zonder vorm:
  **Healing Touch**. Drukken werkt zoals eerst. Kijk ook in `/macro` bij "MH C": de eerste regel is nu
  `#showtooltip [bonusbar:1/2/3] Rejuvenation; Healing Touch`.
  (Nog open, niet voor jou nu: vanaf level 36 MET muis-over past het plaatje nog niet; daar blijft het "?".)
- [x] **`/mh healbtn`:** vijf regels in de chat. Regel 1 eindigt op "ready". Regel 2: "form now" = je vorm nu, "last C
  was pressed in" = bear/cat vlak na een C in die vorm, anders nil; "useOnKeyDown: false". Regel 3: "next press casts:"
  = wat de volgende C doet, met "type spell, unit player". Na een gevecht met C staat bij "clicks this session" meer dan 0.
- [x] **Doet C in een gevecht nog steeds niets?** Typ dan `/mh healbtn` en stuur een screenshot.
- [x] **(Mage, alleen als je er een hebt van 26+, Frost, `/reload`) Cone of Cold (controleronde 4 dec laat):** zonder
  het talent **Ice Lance** staat Cone of Cold gewoon als stap in de rij van "Order now". Mét Ice Lance staat het
  eronder als losse regel: "Enemy close and Ice Lance not ready? Cone of Cold (…)".

## 4 dec (nacht) — FOREVER rol-knopjes op "Wat druk je in" + talent-reset-prijs (`/reload`)

Het schermpje "Wat druk je in" staat boven level 10 vanzelf uit: zet het aan met de knop **Wat druk je in** (tab Zo
speel je) of `/mh order`.
Sinds Robs tweede test (4 dec, "we kunnen ook de iconen gebruiken ipv tekst :)") zijn de knopjes **vierkante iconen**,
even groot als de spell-iconen eronder. Bear en Cat = het icoon van Bear Form en Cat Form; de andere rollen = het icoon
van hun talentboom (zoals in je talentenscherm).
- [x] **Druid (Carola), level 20+ met Bear Form en Cat Form:** bovenaan het schermpje, onder de titel, staan 4 iconen
  op één rij: **Bear Form**, **Cat Form**, **Balance** (icoon van de Balance-boom), **Restoration** (hetzelfde icoon als Healing Touch). Niets gekozen:
  het icoon van wat je nu ziet heeft een **witte rand** en is in kleur, de rest is grijs en dof, en achter de rij staat
  "automatisch". Klik **Balance**: dat icoon krijgt een **gouden rand met gloed**, "automatisch" verdwijnt, de rij wordt
  Wrath → Moonfire (schade van afstand, zonder vorm). Klik **Restoration**: de heal-rij (alleen: Moonfire → Wrath).
  Klik **Bear**: de Bear-rij (Maul enz.), ook als je in Cat Form staat. Er komt GEEN waarschuwing "niet in Cat Form".
  Je talenten en je richting veranderen niet.
- [x] **Nog eens klikken op het gouden icoon:** de gloed is weg, "automatisch" staat er weer, en het schermpje volgt
  weer vanzelf je vorm (Cat Form → Cat-rij).
- [x] **In een gevecht van Bear naar Cat klikken:** de rij springt meteen naar de Cat-rij (Shred, Claw, Rake, Rip), het
  Cat-icoon krijgt de gouden rand. Geen rode foutmelding, geen "actie geblokkeerd".
- [x] **Muis op een icoon:** bovenaan de tooltip in goud de naam van de rol (Bear, Cat, Balance, Restoration), dan wat
  een klik doet, en: "In Forever kies je geen spec: elke Druid
  krijgt Bear, Cat, de Balance-spells van afstand en de heals. Talenten maken er alleen één sterker. Deze knopjes veranderen alleen wat dit
  schermpje toont."
- [x] **Druid level 10-19 (wel Bear Form, nog geen Cat Form):** 3 iconen, **Bear**, **Balance** en **Restoration**; geen Cat.
- [x] **Zo speel je, bij de Druid:** de kopjes heten "Bear: tank" en "Cat: schade van dichtbij" (niet meer Beer/Kat).
- [x] **Priest, Paladin, Shaman (level 20+):** 3 iconen, de iconen van hun 3 talentbomen (Discipline/Holy/Shadow;
  Holy/Protection/Retribution; Elemental/Enhancement/Restoration). De naam staat in de tooltip. Andere classes en elk
  character onder level 10: geen iconen.
- [x] **Slot dicht (hangslotje):** de iconen blijven klikbaar en tonen hun tooltip.
- [x] **Uitzetten:** tab Toetsen & macro's → **Rol-knopjes op het volgorde-schermpje** uit: de knopjes zijn weg en het
  schermpje volgt weer je richting en vorm. Weer aan: ze zijn terug. (`/mh order roles off` / `on` doet hetzelfde.)
- [x] **`/mh order why`:** een tweede regel "role buttons: 3 drawn (Druid 20+: 4 drawn); shown role: … (your button / automatic …)".
- [x] **Zo speel je → "Talents: reset and Dual Spec":** de reset-zin zegt nu "Het begint bij 1 goud en wordt elke keer
  duurder." (geen "dan 5, dan 10" meer).

## 4 dec (laat) — FOREVER "Volgorde nu": Mage onder 10, Frost Ice Lance, Priest Holy alleen (`/reload`)

- [x] **Mage level 4-9, "Volgorde nu":** Fireball staat NIET meer in de rij (Frostbolt wel). Eronder: "Fireball (…) works
  too, instead of Frostbolt." (nlNL: "kan ook, in plaats van"). **Mage level 1-3:** de rij is alleen Fireball.
- [x] **Mage Frost, level 20+ (met het Ice Lance-talent):** de rij is Frostbolt → Fire Blast. Ice Lance staat NIET in de
  rij. Eronder: "Enemy frozen (by Frost Nova or a talent)? Ice Lance (**F**) instead of Fire Blast."
- [x] **Priest Holy, alleen (niet in een groep):** de rij is alleen Smite (**1**). Eerst stond hier de rij van
  Discipline (Holy Fire, Smite, Mind Blast, Shadow Word: Pain). Met een wand: de wand-zin eronder.

## 4 dec (avond) — FOREVER "Volgorde nu": "alleen als"-spells uit de rij, als zin eronder (`/reload`)

Overal: Hoe speel je → "Volgorde nu". De spell staat NIET meer in de rij, wel als zin eronder (nlNL in het Nederlands).
- [x] **Mage Fire, level 22+:** geen Scorch in de rij. Zin: "Enemy close, or you have to move soon? Scorch (…) instead of Fireball: a shorter cast."
- [x] **Mage Frost, level 26+:** geen Cone of Cold in de rij. Zin: "Enemy close and Ice Lance not ready? Cone of Cold (…)."
- [x] **Shaman Enhancement, level 12+:** geen Fire Nova in de gewone rij. Hij staat nog wel in de rij voor 3+ vijanden (zoals eerst).
- [x] **Warlock Affliction, level 10+:** geen Immolate in de rij. Zin: "A strong enemy? Immolate (…)."
- [x] **Warlock Destruction, level 10+:** geen Bane of Agony in de rij. Zin: "A strong enemy? Bane of Agony (…)."
- [x] **Druid Cat Form, level 24+:** geen Ferocious Bite in de rij (Rip blijft). Zin: "Enemy dies soon? Ferocious Bite (…) instead of Rip."
  ✅ **Getest door Rob, 4 dec** (via Sparring: *"Nu met mijn Druid heb ik precies hetzelfde en ook daar staat hij goed"*).
- [x] **Rogue Assassination of Subtlety, level 20+:** geen Rupture in de rij. Zin: "An enemy that will live long (an elite, a boss)? Rupture (…) instead of Eviscerate."
- [x] **Rogue Subtlety, level 10+:** geen Slice and Dice in de rij. Zin: "A long fight? Slice and Dice (…) first, then Eviscerate."
  ⏸️ Weer open (Sparring, 4 dec): Rob testte zijn Rogue (*"Ik heb een reload gedaan op mijn Rogue en de rugzak is leeg.
  Onder de volgorde staat nu die zin die we moeten hebben."*), maar zei niet welke zin; die ging waarschijnlijk over de
  Backstab-zin van "4 dec (later)". Deze twee punten nog niet bewezen.

## 4 dec (later) — FOREVER "Volgorde nu": eerst achter de vijand, dan van voren (`/reload`)

- [x] **Forever, Rogue met een dagger in de hoofdhand (laag level), Hoe speel je → "Volgorde nu":** de rij is Stealth →
  Backstab (2) → Sinister Strike (1) → Eviscerate (4). Dus 2 staat vóór 1. Onder de rij staat: "Backstab (**2**) only
  works from behind the enemy; once the enemy faces you, use Sinister Strike (**1**)." (nlNL: "werkt alleen achter de
  vijand; kijkt de vijand je aan, gebruik dan …").
  ✅ **Getest door Rob, 4 dec** (via Sparring, letterlijk: *"backstep staat op de goede plek"*).
- [x] **Zelfde Rogue met een zwaard, knots of de Mining Pick in de hoofdhand:** Backstab staat NIET meer in de rij, en
  die zin eronder is er ook niet. (Wissel van wapen en `/reload` of open het venster opnieuw.)
- [x] **Druid in Cat Form (level 20 of hoger), "Volgorde nu":** Shred staat direct vóór Claw, met eronder "Shred (…)
  only works from behind the enemy; once the enemy faces you, use Claw (…)."
  ✅ **Getest door Rob, 4 dec** (via Sparring: *"Nu met mijn Druid heb ik precies hetzelfde en ook daar staat hij goed"*).

## 4 dec — FOREVER: geen "Upgrade" meer voor een wapen dat je spells uitzet (`/reload`)

✅ **Hele sectie, incl. de 2 controles: Rob 5 dec** (via Sparring 05-12, letterlijk: *"1 2 4 en 5 gedaan en goed gekeurd"*).

- [x] **Forever, Rogue (Ima Roquedude), Mining Pick in de tas:** in "Doe dit nu" staat GEEN regel "Upgrade: [Mining
  Pick] · Main Hand" meer. Hover over de Mining Pick: een oranje regel "MH: With this you can no longer use … Sinister
  Strike …" (welke spells precies hangt af van wat je kent). `/mh wear why` zegt bij de Mining Pick "switches off spells
  you know: …".
  ✅ **Getest door Rob, 4 dec** (via Sparring, letterlijk: *"De mining pick is inderdaad weg"*). Hover-regel en
  `/mh wear why` niet apart genoemd.
- [x] **Controle, zelfde Rogue:** een dagger of zwaard met meer damage per second dan je huidige wapen krijgt nog wél
  "Upgrade" (alleen als je daarmee geen spell verliest; een zwaard over een dagger kost Backstab, zie de regel hieronder).
- [x] **Als je een richting hebt gekozen en je wapen past erbij** (bv. Combat + zwaard): de upgrade blijft staan, met
  erachter "With this you can no longer use Backstab." Zonder zo'n richting: geen upgrade, wel de oranje regel.
- [x] **Warrior met een shield** (als je die hebt): een two-hander in de tas geeft geen "Upgrade" meer, wel de oranje
  regel met Shield Bash / Shield Block.
