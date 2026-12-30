# Druid en Rogue in WoW Forever: controle, ronde A (30 dec 2026)

Alleen gelezen. Er is niets aan addon-bestanden veranderd. Er is geen ander bestand onder `docs/` geopend. (De
project-`CLAUDE.md` in de hoofdmap kwam automatisch mee; die staat niet onder `docs/`.)

## Uitslag in het kort

| Punt | Uitslag | In één zin |
|---|---|---|
| D1 | KLOPT | Ravage slaat op elk level 32-60 veel harder dan Shred, voor dezelfde Energy. |
| D2 | KLOPT | Shred is de opener tot 32, daarna Ravage. Gidsen zeggen hetzelfde. |
| D3 | FOUT | Rake hoort vóór Shred en Claw, niet erna. |
| D4 | KLOPT | Pounce: 2 seconden stun op elke rank, plus een bleed. |
| D5 | KLOPT | Ravage 32, Pounce 36. |
| D6 | FOUT (één stuk) | "Cannot cast for 4 seconds" is te sterk. De 5 Rage ontbreekt. De rest klopt. |
| D7 | KLOPT | Regels en code kloppen. Er mist: het kost twee keer mana. |
| D8 | KLOPT, levelgrens TWIJFEL | Tekst past bij de code. De tweede druk (terug in de vorm) staat er niet in. "Min 10" heeft geen Forever-bron. |
| R1 | TWIJFEL | Garrote is goed zonder dagger, maar niet dé opener voor alle drie de richtingen. |
| R2 | KLOPT | Achter de vijand en uit Stealth. Geen wapeneis. |
| R3 | TWIJFEL | De talent haalt "achter" weg. Of 1 punt genoeg is, is niet zeker. |
| R4 | KLOPT | 4 seconden; levels 14, 18 en 26 kloppen. |

## Bronnen

- **DB2**: Blizzards eigen tabellen, build 1.60.1.71619, gelezen 30 dec 2026 via `tools/gamedata.py`.
  Vorm: `https://wago.tools/db2/<Tabel>/csv?build=1.60.1.71619`. Levels = kolom SpellLevel in SpellLevels.
- **Tooltip**: `https://nether.wowhead.com/forever/tooltip/spell/<id>`, gelezen 30 dec 2026.
- **Gidsen voor Forever, pagina zelf gelezen (30 dec 2026)**
  - Method Druid (bijgewerkt 29 nov 2026): https://www.method.gg/wow-forever/wow-forever-druid-leveling-guide-and-talents
  - Method Rogue (bijgewerkt 14 nov 2026): https://www.method.gg/wow-forever/wow-forever-rogue-leveling-guide-and-talents
  - Warcraft Tavern, geen datum op de pagina ("Copyright 2026"): https://www.warcrafttavern.com/forever/guides/druid-leveling/ ,
    https://www.warcrafttavern.com/forever/guides/feral-druid/ , https://www.warcrafttavern.com/forever/guides/rogue-leveling/
  - RankedBoost (26 dec 2026): https://rankedboost.com/world-of-warcraft/forever/abilities/ met druid/ravage, druid/feral-charge,
    rogue/garrote, rogue/ambush, rogue/cheap-shot
- **Alleen als zoekfragment gezien, dus zwakker** (de pagina's weigeren het ophalen): Icy Veins Forever (feral-druid-leveling,
  assassination-, combat- en subtlety-rogue-leveling) en Wowhead Forever (feral en subtlety dps-leveling-tips).

---

## DRUID, Cat

### D1. Ravage slaat veel harder dan Shred: KLOPT

GEMETEN (DB2 + tooltip 6785):

| Level | Ravage | Shred die je dan hebt |
|---|---|---|
| 32 | 6785: 435% + 42 | 6800 (level 30): 200% + 32 |
| 38 | 6785: 435% + 42 | 8992 (level 38): 200% + 44 |
| 42 | 6787: 435% + 62 | 8992: 200% + 44 |
| 46 | 6787: 435% + 62 | 9829 (level 46): 200% + 64 |
| 50 | 9866: 435% + 78 | 9829: 200% + 64 |
| 54 | 9866: 435% + 78 | 9830 (level 54): 200% + 80 |
| 58 | 9867: 435% + 98 | 9830: 200% + 80 |

- Allebei 60 Energy, 1 combo point, global cooldown 1 seconde, alleen in Cat Form.
- Ravage, letterlijk: "Must be prowling and behind the target. Awards 1 combo point."
- Het vaste getal van Shred is op 38-41, 46-49 en 54-57 twee hoger. Dat valt weg tegen 435% tegenover 200%.
- "Out of Prowl this key is Shred again" klopt: Ravage heeft in DB2 het kenmerk "alleen vanuit stealth", Shred niet.

### D2. Openen met Shred of Claw, vanaf 32 met Ravage: KLOPT

- GEMETEN: Shred (5221, level 20) moet achter de vijand, zonder Prowl-eis en zonder verbod. Claw (1082, level 20) heeft geen
  plaats-eis. Shred vanuit Prowl werkt dus gewoon.
- GEMETEN in de gids van Method: level 20-30 "Enter Cat Form and use Prowl to stealth before opening with Shred from behind the
  target."; level 30-60 "Open with Ravage, then cast Faerie Fire on your target, followed by Rake."
- RankedBoost: "From level 32: Open with Ravage from Prowl, behind the target."
- Icy Veins (fragment): Shred is vooral opener "until Ravage unlocks at Level 32".
- Geen gelezen gids noemt Pounce of Rake als vaste opener uit Prowl. Method slaat Prowl over als je snel achter elkaar doodt.

### D3. De rij Prowl, Ravage, Shred, Claw, Rake, Rip: FOUT

Ravage vooraan klopt. De volgorde daarna niet: Rake hoort eerst.

- Method (30-60): Ravage, Faerie Fire, Rake, dan Claw tot 5 combo points, dan de finisher.
- Warcraft Tavern (beide pagina's): Rip, Rake, en pas daarna Claw of Shred.
- Icy Veins (fragment): Ravage, dan Rake, dan Shred als je achter de vijand staat, anders Claw.
- MH's eigen "How you play" zegt het ook goed: stap 2 is Rake, stap 3 is Claw/Shred.
- Alleen spelen: na de opener kijkt de vijand je aan, dus Shred lukt dan meestal niet. Warcraft Tavern: "you won't be able to
  Shred much while solo". Claw is dan de gewone knop.
- Oorzaak (AFGELEID uit `Modules/ForeverHowToPlay.lua`): de rij neemt elke spell op de plek waar hij in de tekst het EERST
  genoemd wordt. Shred en Claw staan al in stap 1 (de opener), dus komen ze vóór Rake.

**Voorstel voor de rij:** `Prowl, Ravage (3), Rake (2), Claw (1), Shred (3), Rip (4)`, met Shred alleen als je achter de vijand
staat. Onder level 32: `Prowl, Shred (3), Rake (2), Claw (1), Rip (4)`.
**Voorstel als zin:** "Prowl, Ravage (3), then Rake (2). Claw (1) for combo points; Shred (3) only when you stand behind the
enemy. Rip (4) at 4-5 combo points."
Extra: Method zet Faerie Fire direct na de opener. MH heeft dat als losse regel; dat mag zo blijven.

### D4. Pounce: KLOPT

- GEMETEN (DB2 + tooltip 9005): 9005 (level 36), 9823 (46), 9827 (56). Stun 2 seconden op alle drie de ranks, 50 Energy, 1 combo
  point, "Must be prowling and behind the target".
- Bleed over 18 seconden: 114, 150 en 186 (9007, 9824, 9826).
- "For damage, Ravage opens better": AFGELEID uit de getallen (435% wapenschade ineens). RankedBoost zegt het ook: "Choose Ravage
  for upfront damage at 60 Energy, or Pounce at 50 Energy for a 2 s stun and 186 damage over 18 s."

### D5. Levels: KLOPT

GEMETEN: Ravage 6785 = 32, Pounce 9005 = 36. Allebei uit Prowl en achter de vijand. De stun hoort alleen bij Pounce; de zin zegt
dat ook zo.

---

## DRUID, Feral Charge

### D6. Per stuk

| Stuk | Uitslag | Bewijs |
|---|---|---|
| Talent, 20 op z'n vroegst | KLOPT | Tooltip 1238122: level 20, Talent. DB2 (talenttabellen): 10 punten in Feral eerst nodig, dus punt 11 = level 20 (AFGELEID). De MH-regel "a perk can bring them up to 5 levels sooner" heb ik niet nagekeken. |
| Vijand kan 4 seconden niet weg | KLOPT | GEMETEN: 16979 start 19675 = root, 4000 ms. |
| **Vijand kan 4 seconden niet casten** | **FOUT** | GEMETEN: 19675 heeft "interrupt cast" en een root. Geen stun en geen silence. Tooltip: "immobilizing them and interrupting any spell they are casting for 4 sec." |
| Cooldown 15 seconden | KLOPT | GEMETEN voor de Bear (16979). Cat (414924) heeft **30** seconden, en de cooldown is gedeeld. |
| Cat springt achter de vijand | KLOPT | GEMETEN 414924: "Leap behind an enemy." Geen root en geen interrupt in DB2. RankedBoost: de Cat "does not hold or interrupt it". |
| Alleen in Bear stopt hij een cast | KLOPT | GEMETEN (zelfde rijen). Warcraft Tavern: "works as an interrupt, but only in Bear Form". |
| Werkt niet onder 8 yards | KLOPT | GEMETEN: bereik 8-25 yards, Bear en Cat. |
| Macrotekst | KLOPT | Macro = `/cast` plus `/startattack`. |
| **Kosten** | **ONTBREEKT** | GEMETEN: Bear kost **5 Rage**, Cat niets. Rob heeft gelijk: je hebt Rage nodig, en de Bear rent (charge), alleen de Cat springt (leap). |

Waarom "cannot cast" te sterk is: hij stopt de spell die bezig is. Dat dezelfde soort magie daarna 4 seconden op slot zit is
AFGELEID uit de duur en de gewone interrupt-regel. Een vijand die nog niets castte, kan daarna gewoon beginnen.

**Voorstel Bear:** "Feral Charge (a talent, 20 at the earliest): you run at the enemy and it cannot move for 4 seconds. If it was
casting, that spell is stopped. Costs 5 Rage. Cooldown 15 seconds."

**Voorstel Cat:** "As a cat you leap behind the enemy. That costs nothing, but it does not hold the enemy or stop a spell. Cooldown
30 seconds."

**Zelfde fout op een tweede plek**, `Locales/enUS.lua` regel 9982 (`FHOWTO_EARLY_FAR_FMT`): "... you charge it, it cannot move or cast
for 4 seconds." **Voorstel:** "Enemy 8 to 25 yards away? %s (%s): you run at it, it cannot move for 4 seconds, and a spell it is
casting is stopped. Costs 5 Rage."

Niet opgelost: één zoekfragment zegt dat de Cat-sprong de vijand 3 seconden "dazed". DB2, de tooltip en RankedBoost noemen dat
niet. MH beweert het niet, dus er hoeft niets.

---

## DRUID, buff geven vanuit een diervorm

### D7. De tekst over Shift-X en Shift-Z: KLOPT

Spelregels, GEMETEN in DB2:
- Mark of the Wild (1126 t/m 9885) en Thorns (467 t/m 9910) kunnen niet in een vorm. De naam van dat kenmerk komt uit de
  TrinityCore-lijst (AFGELEID), het kenmerk zelf is gelezen.
- Global cooldown 1,5 seconde voor deze buffs en voor de vormen. "Wait about two seconds" is dus ruim genoeg.

Code, gelezen in `Modules/ForeverBlock.lua` (755-1154): alleen met de schakelaar aan, alleen buiten een gevecht, eerst uit de
vorm, dan de buff op de vriend onder je muis. De tweede druk zonder vriend onder je muis en binnen 20 seconden zet je terug.

Wat een speler mist (geen fout, wel handig):
1. **Mana, twee keer.** De buff kost mana en de weg terug ook: Bear en Cat 55% van je basis-mana, Travel en Aquatic 20% (GEMETEN).
2. Ben je te laat (na 20 seconden), dan gaat de buff naar je target of naar jezelf (code).
3. In een groep, met Gift of the Wild geleerd, geeft Shift-X Gift of the Wild (code). Die kost 900 mana op rank 1 (GEMETEN, 21849).

**Mogelijke extra zin:** "Going back into your form costs mana again: about half of your base mana for Bear and Cat."

### D8. Uitleg bij MH Smart Buff: KLOPT met de code, levelgrens TWIJFEL

Klopt met `Modules/ForeverSmartBuff.lua`: muis eerst, dan target; in een gevecht de hoogste rank; bijwerken alleen buiten een
gevecht. Voor een Druid in een diervorm klopt het ook, maar de tekst zegt niet dat de macro je uit de vorm haalt en dat de tweede
druk je terugzet. Een Druid ziet dus iets gebeuren dat nergens staat.

**Voorstel om toe te voegen:** "Druid in an animal form, outside a fight: you leave the form and give the buff. Take your mouse off
your friend, wait about two seconds and press again (within 20 seconds): you are back in your form. In a fight it cannot buff from an
animal form."

**De levelgrens "leerlevel min 10": TWIJFEL**
- **Dat er een grens is in Forever: GEMETEN in een spelerspost.** Blizzard-forum, 20 nov 2026, "WoW Forever /Cast Macro Bug":
  https://us.forums.blizzard.com/en/wow/t/2423628 . Vanaf de balk krijgt een level 5 vanzelf de goede rank. Een macro met alleen
  de naam geeft "Target is Too Low Level". Dat de macro zelf een rank moet noemen, klopt dus.
- **Dat de grens precies 10 is: geen Forever-bron gevonden.** Alleen aanwijzingen:
  - warcraft.wiki.gg, World buff (Classic-pagina, noemt geen versie, staat als "moet opgeruimd" gemarkeerd): "the target cannot
    receive a buff with a spell level greater than their level + 10." https://warcraft.wiki.gg/wiki/World_buff
  - Wowhead Classic, reactie bij Power Word: Fortitude: rank 3 (leerlevel 24) vanaf 14, rank 4 (36) vanaf 26. Past op min 10.
  - MH's eigen notitie in de code (28 dec, 16 casts): rank 3 werkte op 15 en rank 4 op 23. Past, maar de rand zelf is niet gemeten.
- RankedBoost (Mark of the Wild en Fortitude, 26 dec 2026) zegt niets over een levelgrens. De addon DruidBuffDownranker
  ondersteunt 1.60.1, maar de pagina noemt geen getal.
- **Meten kan zo:** rank 3 van Mark of the Wild (leerlevel 20) op een speler van level 10 (moet lukken) en van level 9 (moet
  "too low" geven).

De tekst zelf noemt het getal 10 niet, dus er hoeft nu geen zin te veranderen.

---

## ROGUE

### R1. Garrote als opener in alle drie de richtingen: TWIJFEL

Wat vaststaat (GEMETEN, DB2):

| Knop | Level | Energy | Eis | Wat |
|---|---|---|---|---|
| Garrote 703 | 14 | 50 | Stealth, achter | 168 schade over 18 seconden (rank 1), 1 combo point |
| Ambush 8676 | 18 | 60 | Stealth, achter, dagger in main hand | 250% wapenschade + 70 ineens, 1 combo point |
| Cheap Shot 1833 | 26 | 60 | Stealth | 4 seconden stun, 2 combo points |

Garrote doet zijn volle schade alleen als de vijand 18 seconden leeft. Method zegt dat precies zo: "you should look to Garrote if the
target will survive the entire duration, and Ambush otherwise."

| Levels | Assassination | Combat | Subtlety |
|---|---|---|---|
| 14-17 | Garrote: KLOPT (enige keuze) | Garrote: KLOPT | Garrote: KLOPT |
| 18-25 | Met dagger liever Ambush (Warcraft Tavern, Method). Zonder dagger Garrote. | Garrote. Met daggers Ambush (Warcraft Tavern). | Gidsen verschillen: Icy Veins Garrote; Method "you should always Ambush where possible"; Wowhead: hangt af van hoe zwak de vijand is. |
| 26+ | Ambush of Cheap Shot; Garrote voor schade (Icy Veins, fragment) | **Cheap Shot eerst** (Warcraft Tavern: "Start with Stealth and open with Cheap Shot."; Icy Veins ook). Garrote is tweede keus. | Icy Veins Garrote; Wowhead: Cheap Shot is de ideale opener. |
| 40+ | Zelfde | Zelfde | Garrote wordt sterker: Hemorrhage (16511, level 30) geeft +40% Garrote-schade (GEMETEN). Icy Veins opent met Garrote, dan Hemorrhage. |

Dus: Garrote is een goede standaard als MH niet weet of je een dagger hebt. Het is niet de beste knop voor iedereen. Het zwakst
is Combat vanaf 26. Bij Subtlety ontbreekt Ambush als regel, terwijl Method en Warcraft Tavern (Ambush-build) hem daar juist als
opener noemen.

**Voorstel:**
1. Geen dagger in de main hand: Garrote laten staan.
2. Wel een dagger, vanaf 18, Assassination en Subtlety: Ambush naast Garrote tonen, ook bij Subtlety als regel.
3. Combat vanaf 26: Cheap Shot als eerste knop, Garrote als tweede.
4. **Zin:** "Opening from Stealth, behind the enemy? Garrote (1) if it will live long: it bleeds for 18 seconds. With a dagger in
   your main hand and an enemy that dies fast: Ambush (2)."

### R2. Garrote achter de vijand, uit Stealth: KLOPT

GEMETEN (DB2 op alle ranks, tooltip 703): "Must be stealthed and behind the target." Geen wapeneis op 703, 8631, 8632, 8633, 11289
en 11290. Controle in dezelfde meting: Ambush en Backstab hebben wél een dagger-eis.

### R3. Dirty Deeds: TWIJFEL

- GEMETEN, tooltip 14082, letterlijk: "Reduces the Energy cost of your Cheap Shot and Garrote abilities by 20, and your Garrote
  ability no longer requires you to be behind your target." Dat de talent "achter" weghaalt, **klopt**.
- GEMETEN, DB2: één spell-id (14082) met **2 punten**. Punt 1 = 10 Energy minder, punt 2 = 20 minder. Andere ranks met een eigen
  id bestaan niet in Forever.
- Is 1 punt genoeg? **Niet te zien in DB2.** Alleen de Energy-korting heeft een rij; het stuk over "achter" heeft er geen. Uit de
  gewone tekst zou je zeggen dat 1 punt genoeg is (AFGELEID). Maar RankedBoost (26 dec 2026) schrijft: "With 2 points: you no longer
  have to stand behind the enemy to use it." Icy Veins (fragment) noemt geen aantal punten.
- MH's controle: de code vraagt of 14082 bekend is. Omdat beide punten hetzelfde id hebben, is dat bij 1 punt al waar (AFGELEID, niet
  in het spel gemeten). Klopt RankedBoost, dan zegt MH bij 1 punt iets dat niet waar is.
- Kleine code-opmerking: `KnownAny` (ForeverHowToPlay.lua:1950) vraagt alleen `IsPlayerSpell` en `IsSpellKnown`. `KnownId` in
  ForeverBlock.lua vraagt ook `C_SpellBook.IsSpellKnown`. Geen bewezen fout, wel een verschil.

**Meten kan zo:** Subtlety Rogue met 1 punt in Dirty Deeds, Garrote uit Stealth van voren.
**Veilige zin tot die tijd:** "Opening from Stealth? Garrote (1), from behind the enemy. With both points in the talent Dirty Deeds it
works from the front too." En de zin "Thanks to your talent..." pas tonen bij 2 punten.

### R4. Ambush- en Cheap Shot-regels: KLOPT

GEMETEN (DB2 + tooltips 8676, 1833, 703): Garrote 14, Ambush 18, Cheap Shot 26. Ambush: Stealth, achter, dagger in main hand. Cheap Shot:
stun 4 seconden, uit Stealth. Mag erbij: Cheap Shot hoeft **niet** achter de vijand en geeft 2 combo points.

---

## Wat ik niet kon vinden of lezen

- Icy Veins (4 pagina's) en Mobalytics weigeren ophalen (403); Wowhead-gidsen alleen als zoekfragment. Alles wat daaruit komt is
  zwakker bewijs.
- De ontwikkelaarsnotities op het Blizzard-forum (thread 2360696) gaven 404.
- Exa (extra zoekdienst) gaf "No API credits available" (402).
- Geen Forever-bron voor de grens "leerlevel min 10", en geen meting van Dirty Deeds met 1 punt.
- Niets hiervan is in het spel zelf getest.

Lege filters en hun controle: talenttabellen getoetst met Hemorrhage (16511), die wél gevonden werd. De tabellen TraitNodeXTraitCond en
TraitNodeEntryXTraitCond bestaan niet voor deze build (fout 400), dus daar is niets uit afgeleid.
