# Druid als beer (tank): welke stats tellen? Ronde B, 14 dec 2026

Dit is een onafhankelijke controle (ronde B) voor WoW Forever, client 1.60.1, levelen en dungeons van level 1 tot 60.
Ik heb het rapport van ronde A (`DRUID_BEER_STATS_A_2026-12-14.md`) NIET gelezen, en ook het Prot Paladin-methodedoc niet.
De regel voor deze helper is: niets lezen onder `MidnightHelper/docs/`. Ik controleer daarom de beweringen zoals ze in mijn
opdracht staan. Alles is opnieuw opgezocht in de bron.

Labels:
- **GEMETEN**: gezien in een bron met naam en datum. Dat is DB2 (wago.tools, Forever-build 1.60.1.71346, opgehaald
  14 dec 2026 via `tools/gamedata.py`), een Wowhead-tooltip (14 dec 2026), Blizzard-nieuws of een gids met datum.
- **gids**: een gids zegt het letterlijk, maar het is niet in de speldata gemeten.
- **AFGELEID**: dit heb ik zelf beredeneerd.

Niets hiervan is in het spel zelf getest.

## Kort

| # | Bewering | Oordeel | Soort bewijs |
|---|----------|---------|--------------|
| 1 | Str = 2 AP, Agi = 0 AP in Bear/Dire Bear | **KLOPT** | GEMETEN (DB2) + 4 gidsen |
| 1b | Agi geeft een beer wel: 2 armor, dodge en crit | **KLOPT** | gids (4 gidsen); de omrekening zelf niet in DB2 gevonden |
| 2a | Stamina = 15 HP per punt | **KLOPT** (alleen boven de eerste 20 Stamina) | GEMETEN (Blizzard-hotfix 1 dec) |
| 2b | Heart of the Wild: +20% Stamina in bear form | **KLOPT** voor de 20% | GEMETEN (DB2 + tooltip) |
| 2c | ...met 1 of met 5 talentpunten? | **TWIJFEL** | DB2 is onduidelijk; gidsen zeggen 5/5 |
| 3a | Bear +180%, Dire Bear +360% vanaf level 40 | **KLOPT** | GEMETEN (DB2 SpellEffect + SpellLevels) |
| 3b | De basis-armor van het item wordt vermenigvuldigd | **KLOPT** | GEMETEN (spelltekst "Armor contribution from items") |
| 3c | Groene "+armor" op items telt ook mee | **waarschijnlijk ja, TWIJFEL** | gids (ConquestCapped 11 dec) + AFGELEID (DB2); niet in het spel gemeten |
| 3d | Armor uit Agility telt niet mee | **waarschijnlijk niet, TWIJFEL** | gids (ConquestCapped) + AFGELEID |
| 5 | A's gewichten: Str 0.45, Agi 0.4, Armor 0.10, Int/Spi 0 | Str **KLOPT**, Agi **KLOPT**, Armor **TWIJFEL**, Int/Spi **KLOPT** | AFGELEID uit 2 sims + DB2 |
| 6 | "Twee sets (tank + dps) is normaal voor een Feral" | **KLOPT** met een kanttekening | gids (Icy Veins 12 dec, LFCarry 21 nov, Leprestore 5 dec) |

Mijn voorstel voor de gewichten (Stamina = 1):
- **Strength 0.45 tot 0.5** (A's 0.45 is goed).
- **Agility 0.4 tot 0.45** (A's 0.4 is goed).
- **Armor 0.10 van level 10 tot 39 en 0.17 vanaf level 40.** Als MH maar één getal kan gebruiken, neem dan ongeveer 0.15.
- **Intellect en Spirit 0.**

De werkwijze staat bij punt 5.

---

## Punt 1: Strength en Agility in bear form

**Str = 2 AP, Agi = 0 AP: KLOPT (GEMETEN).**

DB2 `ChrClasses` (Forever), Druid:
- AttackPowerPerStrength = 2
- AttackPowerPerAgility = 0
- RangedAttackPowerPerAgility = 0

Positieve controle in dezelfde run: Warrior heeft 2/0/2 en Rogue heeft 1/1/2. De tabel geeft dus echt per class
een andere waarde.

De Agility-AP van een druid komt alleen uit Cat Form. De spelltekst van Cat Form 768 zegt "Attack Power by $3025s1
plus Agility". Bear Form 5487 en Dire Bear Form 9634 hebben die zin "plus Agility" niet (GEMETEN, DB2 SpellDescription).

Gidsen die hetzelfde zeggen:
- Mobalytics (Visp, bijgewerkt 6 dec 2026): "Note that for bears agility does NOT provide any AP."
- ConquestCapped (Sibop, bijgewerkt 11 dec 2026), over Agility: "In Bear Form it gives no attack power." Over Strength:
  "2 attack power".
- Icy Veins (Meyra, stat priority, bijgewerkt 4 nov 2026): 1 AP per Agi "in Cat Form only".
- Method (Perseis, 11 dec 2026): Str = 2 AP.

**Wat Agility een beer wel geeft: KLOPT (gids). Vier gidsen zeggen hetzelfde:**
- **2 armor per punt Agility.** Volgens ConquestCapped wordt dat NIET verhoogd door bear form: "Armor from Agility ...
  is not raised by your form."
- **20 Agility = 1% dodge.** Dodge betekent dat je een aanval ontwijkt.
- **20 Agility = 1% crit.** Crit is een kritieke treffer, dus extra schade en extra Rage.
- Bronnen: Icy Veins (4 nov), Method (11 dec), Wowhead (L0uki, 6 dec) en ConquestCapped (11 dec).

Kanttekening (AFGELEID): de omrekening "20 Agi = 1%" geldt voor level 60. Ik heb de tabel voor Agi naar crit/dodge niet in
DB2 gemeten. Of die verhouding op lagere levels anders is, weet ik dus niet.

## Punt 2: Stamina en Heart of the Wild

**Stamina = 15 HP: KLOPT (GEMETEN).**

Blizzard, "WoW: Forever Hotfixes - December 11, 2026" (worldofwarcraft.blizzard.com/en-us/news/24315281), stukje van 1 december:
> "Stamina now provides 15 health per point (was 10 health per point) of Stamina above 20 points of Stamina."

Wowhead-nieuws (1 dec) en foreverhotfixes.com zeggen hetzelfde. ConquestCapped (11 dec) zegt "15 Health (after your
first 20 Stamina)".

Voor gewichten maakt die grens van 20 niet uit. Stamina van items komt altijd bovenop die eerste 20.

Let op (gids): Method (11 dec) schrijft in de tekst nog "10 Health" per Stamina. Hun EP-gewichten gaan dus misschien nog
uit van de oude waarde. Zie punt 5.

**Heart of the Wild +20% Stamina in bear form: KLOPT voor de waarde (GEMETEN).**

DB2, spell 17003 Heart of the Wild:
- Effect 0 is aura 137 (stat-procent), waarde 10, stat-masker 8 (Intellect).
- Effect 1 is een dummy met waarde 20 (Stamina in bear form).
- Effect 2 is een dummy met waarde 10 (Strength in cat form).

Er zijn ook twee hulp-spells:
- 24899 "Bear Effect": aura 137, masker 4 (Stamina).
- 24900 "Cat Effect": aura 137, masker 1 (Strength).

Spelltekst: "Increases your Intellect by $s1%. In addition, while in Bear Form or Dire Bear Form your Stamina is increased by
$s2% and while in Cat Form your Strength is increased by $s3%."

De Wowhead-tooltip (forever, 14 dec) toont 10% Int, 20% Stamina in bear en 10% Str in cat.

**Met hoeveel talentpunten: TWIJFEL.**

DB2 `Talent` toont vijf rang-spells: 17003, 17004, 17005, 17006 en 24894 (TierID 5). Alleen 17003 heeft effecten. De
rangen 2 tot 5 hebben in DB2 geen effect-rijen. 17003 verscheen in dezelfde run als positieve controle.

De gidsen gaan uit van 5 punten:
- ConquestCapped: "5/5 Heart of the Wild raises your Stamina by 20%".
- Mobalytics zet 5 punten op level 42 tot 46.

Of 1 punt al 20% geeft, is niet uitgezocht. Vast staat wel: HotW is een talent op rij 5. Op lage levels heb je het dus nog
niet. Tijdens het levelen geldt meestal 15 HP per punt; met HotW is het 18 HP in form (AFGELEID: 15 × 1,2).

## Punt 3: armor in bear form

**+180% en +360%, Dire Bear vanaf 40: KLOPT (GEMETEN, DB2).**

| Spell | Effect | Waarde |
|-------|--------|--------|
| 1178 Bear Form (passief) | aura 466 (bonus-armor %) | 180 |
| 1178 | aura 142 (base-armor %, misc 1 = armor) | 180 |
| 1178 | aura 230 (max health) | 20, +18 per level |
| 1178 | aura 99 (attack power) | 30, +3 per level |
| 9635 Dire Bear Form (passief) | aura 466 | 360 |
| 9635 | aura 142 | 360 |
| 9635 | aura 230 | 600, +32 per level |
| 9635 | aura 99 | 120, +3 per level |

SpellLevels:
- Bear Form 5487/1178 heeft level 10 (max 40).
- Dire Bear Form 9634/9635 heeft level 40 (max 70).
- Cat Form 768 heeft level 20, als controle.

Dus de armor van items gaat **× 2,8 in Bear Form (level 10 tot 39)** en **× 4,6 in Dire Bear Form (level 40+)**. Twee gidsen
bevestigen dat:
- Method (11 dec): "Armor from gear is multiplied by 4.6x while in Dire Bear Form".
- ConquestCapped (11 dec): "4.6 armor in Dire Bear Form, 2.8 in Bear Form".

Kanttekening (AFGELEID): de Wowhead-tooltip toont de waarden op het hoogste level van de schaal.
- Dire Bear: AP 210 en HP 1560. Dat is level 70: 120 + 3×30 en 600 + 32×30.
- Bear Form: AP 120 en HP 560. Dat is level 40.
- Op level 60 geeft Dire Bear volgens dezelfde DB2-formule AP 180 en HP 1240. ConquestCapped noemt ook "180 in Dire Bear
  Form". Gebruik die tooltipgetallen dus niet als waarden voor level 60.

**Welke armor wordt vermenigvuldigd?**

- **De basis-armor van het item: KLOPT (GEMETEN).** De spelltekst van Bear Form en Dire Bear Form zegt "Armor contribution
  from items by ...%".
- **Groene "+armor" (bonus-armor op items): waarschijnlijk ja, TWIJFEL.** Er zijn drie aanwijzingen:
  1. **AFGELEID uit DB2.** In Classic Era (1.15.9) hebben 1178 en 9635 alleen aura 142, 34 en 99, zonder aura 466. Forever heeft
     aura 466 erbij gezet, met hetzelfde percentage. Dat patroon zie je ook elders: aura 466 staat in Forever op 8 spells,
     waaronder Moonkin Form (Passive) 24905 met 360 en Toughness 12299 met 10. Dat wijst erop dat Forever bewust ook
     bonus-armor meeneemt. Let op: de betekenis van aura 466 heb ik uit mijn geheugen van TrinityCore, niet gemeten.
  2. **Hotfix 1 dec (GEMETEN, Blizzard):** "The Plated Armorfish no longer has its Armor multiplied by Bear Form and Dire Bear
     Form." Armor van buiten het item werd dus wel vermenigvuldigd. Blizzard haalde één bron eruit, maar niet alles.
  3. **gids, ConquestCapped (11 dec):** "Bonus armor on rings, cloaks and leather counts as item armor, which is why it is worth
     so much to a bear." Method (11 dec) geeft "Armor / bonus armor" ook één gewicht.

  Hoe groene armor in de itemdata zit, heb ik in DB2 NIET kunnen vinden. Aura 465 (vaste bonus-armor) heeft maar 1 rij.
  Aura 22 met armor heeft 5 rijen, en aura 22 in totaal 638. Het is dus waarschijnlijk geen equip-spell. **Een test in het
  spel beslist het**: zet een ring met groene armor aan en uit, in Dire Bear Form, en kijk of het verschil × 4,6 is.
- **Armor uit Agility en Mark of the Wild: waarschijnlijk NIET vermenigvuldigd (gids + AFGELEID).** ConquestCapped:
  "Armor from Agility and from Mark of the Wild is not raised by your form." Dat past bij "from items" in de spelltekst.

## Punt 4: wat de gidsen letterlijk zeggen

| Gids | Datum | Voor de beer |
|------|-------|--------------|
| Icy Veins, stat priority (Meyra) | gepubliceerd 26 okt, bijgewerkt **4 nov 2026** (vóór de Stamina-hotfix) | Mitigation: "Armor > Defense (to 440) > Stamina > Agility > Dodge". Threat: Weapon DPS > Expertise > Hit > Agility > Strength. Agility: 2 armor, 20 = 1% crit en dodge, AP alleen in Cat. De pagina noemt zowel 440 als "140 Defense" en spreekt zichzelf dus tegen. |
| Wowhead, stat priority tank (L0uki) | **6 dec 2026** | Defensief: "Stamina > Defense (<440, Thick Hide) > Armor > Defense (>440) > Agility > Avoidance". Offensief: "Expertise > Hit > Crit > Haste > Weapon DPS > Strength > Agility > Feral Combat Skill". Pawn-string (WoWSims): Strength 0.486, Agility 0.433, Stamina 1.003, Armor 0.174. Spell power heeft alleen een niche-waarde voor Thorns bij levelen en dungeons. In een reactie op de hotfixdag verwacht de schrijver dat de gewichten "shift a bit". Of de Pawn-string daarna is bijgewerkt, is niet duidelijk. |
| Method (Perseis) | **11 dec 2026**, patch 1.60.1 | Str = 2 AP. Agi = 0.05% crit, 0.05% dodge en 2 armor. "Int/Spirit not important for Bears." EP: Str 0.49, Agi 0.56, Stam 0.87, Armor/bonus armor 0.21. "Agility is ok, but you'll get most of it naturally from your leather gear." De tekst zegt nog Stamina = "10 Health" (verouderd). |
| ConquestCapped, Feral Tank stat priority (Sibop) | bijgewerkt **11 dec 2026** | Raid: Stamina > Defense tot 440 > Armor > Expertise > Hit > Weapon DPS > Strength > Agility. **Dungeon:** Stamina > Armor > Weapon DPS > Strength > Expertise > Hit > Agility > Defense tot 435. "Intellect, Spirit and spell power do nothing for a bear, apart from a little damage on Thorns." De waarden gelden voor level 60 in pre-raid gear. |
| Mobalytics, tank guide (Visp) | bijgewerkt **6 dec 2026** | Levelen: "Weapon dps > Strength > Agility > AP > Spellpower > Int > Spirit". Verder: "Proper weights are currently hard to estimate." Neem in dungeons geen spellpower-gear ten koste van casters. Thick Hide heb je niet nodig tijdens het levelen. Eén vijand: Cat Form. Meer vijanden of elites: Bear Form. |
| Wowhead leveling guide | 7 dec 2026 (alleen het zoekfragment gelezen) | Cat Form voor quests, Bear Form voor groepen vijanden en dungeons. |

Samengevat (AFGELEID):
- Voor overleven staan Stamina en Armor bovenaan.
- Voor threat (dat de vijanden op jou blijven slaan) komen wapen-DPS en Strength vóór Agility. Dat zeggen Wowhead,
  ConquestCapped (dungeon) en Mobalytics (levelen).
- Alleen Method zet Agility boven Strength (0.56 tegen 0.49).
- Geen enkele gids geeft aparte gewichten voor levels onder 60. Mobalytics zegt dat zelfs letterlijk.

## Punt 5: de gewichten narekenen (Stamina = 1)

A stelt voor: Strength 0.45, Agility 0.4, Armor 0.10, Int en Spirit 0.

**Stap 1: de twee sims omrekenen naar Stamina = 1 (AFGELEID, rekenwerk op GEMETEN gidsgetallen).**

| Bron | Str | Agi | Armor |
|------|-----|-----|-------|
| Wowhead/WoWSims (6 dec): elke waarde gedeeld door 1.003 | 0.486 → **0.48** | 0.433 → **0.43** | 0.174 → **0.17** |
| Method (11 dec): elke waarde gedeeld door 0.87 | 0.49 → **0.56** | 0.56 → **0.64** | 0.21 → **0.24** |

Beide sims rekenen op **level 60 en raid**, dus in Dire Bear Form met × 4,6.

**Stap 2: armor terugschalen naar Bear Form, level 10 tot 39 (AFGELEID).**

In Bear Form levert een punt item-armor 2,8 op in plaats van 4,6. Omrekenen:
- Wowhead: 0.17 × 2,8 / 4,6 ≈ **0.105**
- Method: 0.24 × 2,8 / 4,6 ≈ **0.147**

**Stap 3: waarom armor op lage levels nog minder waard is (AFGELEID).**

De armorformule uit de gidsen is DR = Armor / (Armor + 400 + 85 × level vijand). DR is het percentage schade dat je niet
krijgt. Icy Veins en ConquestCapped gebruiken die formule: 17.265 armor is de cap tegen level 63.

Met "effectieve HP" (HP / (1 − DR)) volgt:
- 1 punt Stamina is waard: HP-per-Stamina × (Armor + K) / K.
- 1 punt item-armor is waard: vermenigvuldiger × HP / K.
- Hier is K = 400 + 85 × level vijand.

Het gewicht van armor tegenover Stamina is dan **vermenigvuldiger × jouw HP / (HP-per-Stamina × (jouw armor + K))**. Dat
gewicht groeit dus mee met je HP. Een beer op lage level heeft weinig HP, dus daar is armor per punt relatief minder waard
dan op level 60. Ik heb geen gemeten HP- of armorwaarden per level. Daarom geef ik hier geen getal, alleen de richting.

**Oordeel per gewicht:**

- **Strength 0.45: KLOPT.** Het ligt net onder Wowhead (0.48) en onder Method (0.56). Strength is de threat-stat van de beer
  en de gidsen zetten Strength vóór Agility bij levelen en dungeons (Mobalytics, ConquestCapped dungeon, Wowhead offensief).
  0.45 tot 0.5 is redelijk.
- **Agility 0.4: KLOPT.** Het ligt dicht bij Wowhead (0.43). Method (0.64) is de uitschieter. Method rekent Stamina in de tekst
  nog als 10 HP; als hun EP dat ook doet, is hun Stamina te laag gewogen en zijn de andere stats na omrekenen te hoog
  (AFGELEID, niet nagegaan). Agility < Strength past bij de meeste gidsen.
- **Armor 0.10: TWIJFEL.**
  - Voor level 10 tot 39 (Bear Form) is 0.10 goed. Het past precies bij Wowhead teruggeschaald (0.105).
  - Vanaf level 40 (Dire Bear) geven beide sims meer: 0.17 tot 0.24.
  - Mijn voorstel: **0.10 onder level 40 en 0.17 vanaf level 40.** Kan MH maar één getal aan, neem dan ongeveer **0.15**.
    Dat is een compromis (AFGELEID) en geen gidsgetal.
  - Zolang groene "+armor" niet in het spel getest is (punt 3c), is het onzeker of het gewicht ook voor groene armor geldt.
    Volgens ConquestCapped wel.
- **Intellect en Spirit 0: KLOPT voor de beer (gids).** ConquestCapped: "do nothing for a bear, apart from a little damage on
  Thorns". Method: "not important for Bears". Kleine kanttekening: Mobalytics zet bij levelen "Spellpower > Int > Spirit"
  onderaan de lijst. Het is daar dus niet nul, maar er staat ook geen getal bij. Voor een beer-profiel is 0 verdedigbaar.

**Twee onzekerheden die voor alle getallen gelden:**
- Alle sim-gewichten zijn voor level 60 en raid. Voor levelen en dungeons bestaan geen gemeten gewichten.
- Het is niet duidelijk of de Wowhead-Pawn-string van vóór of na de Stamina-hotfix (10 → 15 HP) is. Is hij van vóór de
  hotfix, dan is Stamina nu meer waard en zakken Str, Agi en Armor na omrekenen iets. Dat pleit eerder voor A's iets lagere
  getallen dan voor hogere.

**Niet gelezen:** het Prot Paladin-methodedoc in `docs/`. Ik kan dus niet controleren of A de methode van dat doc goed
heeft gevolgd. Ik heb alleen de getallen zelf nagerekend.

## Punt 6: "Twee sets (tank + dps) is normaal voor een Feral"

**KLOPT (gids), met een kanttekening.** Ik heb de drie bronnen van A zelf opnieuw gelezen:

- **Icy Veins, Feral Druid guide (Meyra, "Last Updated: Dec 12, 2026")**: "This balance also comes with some gear choices,
  where offensive gear will come at mitigation costs. This means Feral Druids that fill hybrid roles likely end up needing
  two gear sets, which can take up a lot of bag space."
- **LFCarry, Feral Druid PvE (bijgewerkt 21 nov 2026)**:
  - Week 2 tot 3: "Keep a Bear set and a Cat set if bags allow."
  - FAQ: "Do I bring 1 set or 2 for raids? 2 is normal. Cat DPS wants Agility and weapon DPS, Bear wants Stamina, Armor and
    Defense."
  - Week 1 (levelen) noemt alleen "Quest leather every 5 levels".
- **Leprestore, Feral Druid Guide (Graham Smith, bijgewerkt 5 dec 2026)**:
  - "A weapon upgrade can affect both forms, but that does not make one full gear set optimal for every role."
  - "Keep separate Cat and Bear sets when your assignments justify them".
- Extra bron, **Azeroth Trail** ("Last verified November 10, 2026"): "Build a Bear set. Armor, Defense toward 440 and Stamina,
  separate from your Cat gear."

Kanttekening (gids + AFGELEID): "normaal" geldt vooral voor level 60, voor wie beide rollen speelt, en voor raids. Bij levelen
zeggen de gidsen het voorzichtiger: "if bags allow" (LFCarry) en "when your assignments justify them" (Leprestore).
Mobalytics en de Wowhead leveling guide zeggen dat je bij quests vooral Cat speelt. Dus voor een levelende druid is één set
plus een paar beer-stukken net zo gewoon.

## Buiten de vraag, wel nuttig

- **Defense is voor een beer in Forever meer waard dan in Classic.**
  - GEMETEN, Wowhead-tooltip 16929 Thick Hide (forever, 14 dec): "...another 1.00 base Armor for each point of defense skill
    beyond five times your level. This amount can be further increased by multipliers from those forms."
  - DB2 1306459 "Thick Hide" heeft aura 22 armor 180 en een aura 673 met waarde 1. De betekenis van aura 673 ken ik niet.
  - ConquestCapped (11 dec) noemt 3 armor per Defense-punt bij 3/3, sinds een hotfix van 7 december.
  - Als MH Defense weegt voor de beer, kijk daar dan naar. Thick Hide is een talent; Mobalytics zegt dat je het bij levelen
    niet nodig hebt.
- **Bear Form kan pas vanaf level 10** (GEMETEN, SpellLevels). Onder level 10 bestaat er geen beer-profiel.

## Open punten die alleen een test in het spel beslist

1. Wordt groene "+armor" op een ring of cloak × 4,6 gedaan in Dire Bear Form? Dit is punt 3c.
2. Geeft Heart of the Wild met 1 punt al 20%, of pas met 5/5? Dit is punt 2c.
