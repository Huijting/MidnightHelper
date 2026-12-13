# Priest-controleronde Forever, ronde A, stuk 3 (13 dec 2026)

## Wat

- Gecontroleerd: de Priest-teksten en -code voor Forever (level 1-60). Er is niets aan de code veranderd.
  - `Modules/ForeverHowToPlay.lua`: het Holy-blok (regels 737-757) en het Shadow-blok (regels 758-778). Discipline (715-736) was al gedaan.
  - `Locales/enUS.lua`: `FWADV_PRI_5`, `FWADV_PRI_7`, `FRACE_PRI_OWN`, `FRACE_GNO_C_PRI`. Elke `<S:id>` is nagelopen.
  - De PRIEST-delen van `ForeverMainStats.lua`, `ForeverDirection.lua`, `ForeverTalentNext.lua` en `ForeverWeapons.lua`.
- Power Infusion is NIET beoordeeld (tuning op 16 dec EU). Zie de laatste lijst.

## Bronnen (build en datum)

- **DB2 Forever 1.60.1.71346** via wago.tools CSV, opgehaald op 13 dec 2026 met `tools/gamedata.py` (scratch-scripts `pria3`, `pria3b`). Gebruikte tabellen: SpellName, Spell, SpellLevels, SpellEffect, SpellClassOptions, SpellCooldowns, SkillLineAbility, SkillRaceClassInfo, TraitTree/TraitNode/TraitNodeEntry/TraitDefinition, TraitNodeGroupXTraitCond, TraitCond, TraitCurrencySource, TraitDefinitionEffectPoints, CurvePoint, ItemSparse, ItemEffect, GlobalStrings.
  - Niet te laden (HTTP 400 voor deze build): TraitNodeXTraitCond, TraitNodeEntryXTraitCond, TraitSubTree.
- **Wowhead Forever-tooltips** (`nether.wowhead.com/forever/tooltip`), 13 dec 2026: spells 401955, 21562, 21564, 14524, 1259823; items 16789, 19116, 279255, 279262.
- Positieve controles in dezelfde run: SkillLineAbility vond Heal 2054 en Flash Heal 2061. Het zoeken naar "leer-effecten" vond 31 effecten die wel een Priest-spell leren (zoals 19357 dat Elune's Grace 2651 leert).

## Telling

- **FOUT: 5**
- **TWIJFEL: 1.** Er is tegenbewijs, maar het is niet sluitend. Zie punt 6.
- **Gecontroleerd en goed: 44 punten** (lijst hieronder).
- **Niet gecontroleerd: 16 punten** (lijst hieronder).
- **PI, na 16 dec opnieuw: 2 regels.**
- Eén eerdere verdenking is ingetrokken: regel 774 klopt (zie "goed", punt 34).

---

## FOUT 1: Wand Specialization wijst naar de Mage-talent

- **Waar:**
  - `Locales/enUS.lua` `FWADV_PRI_5` (regel 5599).
  - Ook het commentaar in `Modules/ForeverWeapons.lua` regel 443. Dat noemt 6057; het is alleen commentaar, de speler ziet het niet.
- **Oude tekst:** "Pick a wand by its damage per second. Early on your wand does a big part of your damage. Some levelling guides take <S:6057> (<T:1>, 2 points: +25 percent) first."
- **Waarom (GEMETEN, DB2 1.60.1.71346, 13 dec):**
  - 6057 is de Mage-versie: SkillLineAbility SkillLine 237 (Mage), talentboom 1058/1112.
  - De Priest-talent is **14524**:
    - SkillLineAbility SkillLine 613 (Discipline).
    - Node 105850 in boom 1114, 2 ranks, curve 13/25.
    - Wowhead Forever-tooltip 14524: "Wand Specialization, Talent, Requires Priest. Increases your damage with Wands by 25%."
  - "<T:1>, 2 points: +25 percent" klopt dus wel. Alleen het id is fout.
  - AFGELEID: de naam is in beide gevallen gelijk. Maar een tooltip of icoon via `<S:6057>` toont de Mage-talent.
- **Voorstel nieuwe Engelse tekst:** "Pick a wand by its damage per second. Early on your wand does a big part of your damage. Some levelling guides take <S:14524> (<T:1>, 2 points: +25 percent) first."
  - In `ForeverWeapons.lua` regel 443: in het commentaar 6057 vervangen door 14524.

## FOUT 2: Shadow Word: Death, het terugslag-getal

- **Waar:** `Modules/ForeverHowToPlay.lua` regel 767 en regel 776.
- **Oude tekst:**
  - Regel 767: "...Shadow Word: Death (**Shift-4**, from 32) only when it will kill the enemy: if it lives, you lose 30% of your own health."
  - Regel 776: "- Shadow Word: Death on an enemy with lots of health. If it does not die, you lose 30% of your own health."
- **Waarom (GEMETEN):**
  - DB2 Spell 401955: "the caster takes damage equal to $m2% of the damage attempted", met effect-waarde m2 = 50.
  - Wowhead Forever-tooltip 401955 (13 dec): "If the target is not killed by Shadow Word: Death, the caster takes damage equal to 50% of the damage attempted against the target."
  - Het is dus 50% van de schade die de spell probeerde te doen, en niet 30% van je eigen health.
- **Voorstel nieuwe Engelse tekst:**
  - Regel 767: "...Shadow Word: Death (**Shift-4**, from 32) only when it will kill the enemy: if it lives, you take half of that damage yourself."
  - Over "from 32": zie TWIJFEL 6.
  - Regel 776: "- Shadow Word: Death on an enemy with lots of health. If it does not die, you take half of the damage yourself."

## FOUT 3: "stronger ranks of ... Shadow Word: Death"

- **Waar:** `Modules/ForeverHowToPlay.lua` regel 773.
- **Oude tekst:** "- 50: stronger ranks of Mind Flay, Mind Blast, Shadow Word: Pain, Devouring Plague and Shadow Word: Death. Prayer of Fortitude (**Shift-X** in a group) at 48, from a rare book, not the trainer."
- **Waarom (GEMETEN):**
  - SpellName/SkillLineAbility kent voor de Priest maar één "Shadow Word: Death", namelijk 401955.
  - Geen enkele SkillLineAbility-rij heeft SupercedesSpell = 401955.
  - Positieve controle: dezelfde naamtelling vond 9 ids voor Mind Blast en 8 voor Shadow Word: Pain.
  - Wowhead-tooltip 401955: de schadeformule rekent met het level ("9.456667 + 0.635108 * 60 + 0.039063 * 60 * 60"). AFGELEID: de spell groeit mee met je level, zonder ranks.
  - De rest van de regel klopt wel (zie "goed", punt 33).
- **Voorstel nieuwe Engelse tekst:** "- 50: stronger ranks of Mind Flay, Mind Blast, Shadow Word: Pain and Devouring Plague. Prayer of Fortitude (**Shift-X** in a group) at 48, from a rare book, not the trainer."

## FOUT 4: Eureka werkt niet op Power Word: Shield

- **Waar:** `Locales/enUS.lua` `FRACE_GNO_C_PRI` (regel 5555).
- **Oude tekst:** "<S:EUREKA> also works on your heals and on <S:17>, but not on <S:139> (it heals over time)."
- **Waarom (GEMETEN):**
  - De effect-maskers van Eureka (1259823, SpellClassSet 6) hebben we vergeleken met de mask van elke Priest-spell.
  - **Wel geraakt:**
    - Heals: Lesser Heal 2050, Heal 2054, Greater Heal 2060, Flash Heal 2061, Prayer of Healing 596, Holy Nova 15237.
    - Schade: Smite, Holy Fire, Mind Blast, Mind Flay, Shadow Word: Death.
  - **Niet geraakt:**
    - Power Word: Shield 17 (mask 0x1), Renew 139, Prayer of Mending 401859.
    - Shadow Word: Pain en Devouring Plague.
  - Wowhead Forever-tooltip 1259823 (13 dec): "Your non-periodic damaging or healing abilities have their Mana cost reduced by 10% and deal 10% more damage or healing for 8 sec."
  - "Not on Renew" klopt dus. "And on Power Word: Shield" klopt niet.
- **Voorstel nieuwe Engelse tekst:** "<S:EUREKA> also works on your direct heals, such as <S:2061> and <S:596>, but not on <S:139> (it heals over time) or on <S:17>."

## FOUT 5 (klein): niet elke race-spell heeft sterkere ranks

- **Waar:** `Locales/enUS.lua` `FRACE_PRI_OWN` (regel 5590).
- **Oude tekst:** "Every race also has two Priest spells of its own. You get the first rank of each from a quest (level 10 and 20), stronger ranks from your trainer: see \"Your race's own spells\" in Your keys."
- **Waarom (GEMETEN):**
  - Twee race-spells hebben in DB2 maar één id: Elune's Grace 2651 en Confounding Flash 1277455.
  - Daar zijn dus geen sterkere ranks.
  - Het level-deel (10 en 20) klopt (zie "goed", punt 41).
- **Voorstel nieuwe Engelse tekst:** "Every race also has two Priest spells of its own. You get the first rank of each from a quest (level 10 and 20); for spells with more ranks, your trainer has the stronger ones: see \"Your race's own spells\" in Your keys."
  - Let op: of de sterkere ranks echt van de trainer komen, staat niet in DB2. Zie "Niet gecontroleerd".

## TWIJFEL 6: Shadow Word: Death "from 32"

- **Waar:** `Modules/ForeverHowToPlay.lua` regel 767 ("from 32") en regel 771 ("Then Shadow Word: Death (**Shift-4**) at 32").
- **Waarom (GEMETEN tegenbewijs, niet sluitend):**
  - Er is geen enkele bron voor level 32 gevonden. Wat we wel zagen:
    - DB2 SpellLevels 401955 = (SpellLevel 1, BaseLevel 0, MaxLevel 0).
    - SkillLineAbility: SkillLine 78, AcquireMethod 3. Dat is anders dan de gewone trainer-spells, die AcquireMethod 0 hebben.
    - Geen leer-effect (SpellEffect 36/57) leert 401955, en geen effect roept het aan. Positieve controle: 31 andere leer-effecten werden wel gevonden.
    - Geen item leert het.
    - Wowhead Forever-tooltip: "Requires level 1".
  - Hoe en wanneer een speler deze spell krijgt, is uit DB2 en de tooltip niet te meten.
- **Voorstel:**
  - Eerst in het spel laten nakijken (Rob of Cisca): bij welk level staat Shadow Word: Death in het spellbook of bij de trainer?
  - Is er geen bevestiging, laat het level dan weg:
    - Regel 767: "...Shadow Word: Death (**Shift-4**) only when it will kill the enemy: if it lives, you take half of that damage yourself."
    - Regel 771: "...Mind Control (**Shift-F**), Divine Spirit (block D). Then Levitate (**R**) at 34."

Na een wijziging aan enUS: `check_drift` draaien (de vertaalde packs doen anders de oude bewering).

---

## Gecontroleerd en goed

Alles GEMETEN in DB2 1.60.1.71346 (13 dec), tenzij er AFGELEID staat.

### Trainer-levels (SpellLevels + SkillLineAbility)

1. Lesser Heal level 1.
2. Power Word: Shield 6.
3. Renew 8.
4. Fade 8.
5. Resurrection 10. Het werkt niet in een gevecht (spell-attributen).
6. Inner Fire 12.
7. Cure Disease 14.
8. Psychic Scream 14.
9. Heal 16.
10. Dispel Magic 18.
11. Flash Heal, Holy Fire, Fear Ward en Devouring Plague: 20.
12. Prayer of Healing, Divine Spirit en Mind Control: 30.
13. Abolish Disease 32.
14. Levitate 34.
15. Greater Heal 40. Het neemt **C** over (regel 751).
16. Shadow Word: Pain 4.
17. Mind Blast 10.

### Talent-levels

Bron: de tier-eisen in TraitNodeGroupXTraitCond (10/15/20/25/30 punten). Je krijgt 1 punt per level vanaf 10 (TraitCurrencySource). AFGELEID: de vroegste levels zijn 20/25/30/35/40.

18. Holy Nova 20 en Mind Flay 20.
19. Holy Binding 25.
20. Spirit of Redemption 30, Silence 30 en Vampiric Embrace 30. VE heeft SpellLevels 30.
21. Spiritual Healing 35 en Darkness 35.
22. Prayer of Mending 40 en Shadowform 40.
23. "A perk can bring them up to 5 levels sooner": de perk "Talented" geeft punten op 9/8/7/6/5. AFGELEID: tot 5 levels eerder.

### Voorwaarden

24. Prayer of Mending heeft Spirit of Redemption nodig. Shadowform heeft Vampiric Embrace nodig.

### Spell-details (Spell-beschrijving, SpellEffect, SpellCooldowns)

25. Prayer of Mending: heelt bij schade, springt door, tot 5 keer, cooldown 10 s.
26. Holy Nova: instant, schade rond je en heal op de groep, zonder threat.
27. Holy Binding: Flash Heal op een ander heelt jou voor 50%.
28. Prayer of Healing heelt de groep van het doel dat je kiest (regel 755).
29. Mind Blast: cooldown 8 s en hoge threat (regel 778).
30. Devouring Plague: een DoT die jou ook heelt, cooldown 24 s.
31. Vampiric Embrace: 20% voor jou, 10% voor de groep. AFGELEID uit de base points.
32. De overige spell-details:
    - Silence: cooldown 45 s.
    - Shadowform: +10% Shadow-schade, Shadow-spells kosten de helft, 15% minder fysieke schade, geen healing spells.
    - Improved Mind Flay: de ticks lopen op, dus de laatste is het sterkst.

### Ranks per level-band

33. **Shadow, band 50 (regel 773):** de ranks van alles behalve Shadow Word: Death kloppen.
    - Mind Flay 52 (17314).
    - Mind Blast 52 en 58 (10946, 10947).
    - Shadow Word: Pain 50 en 58 (10893, 10894).
    - Devouring Plague 52 (19279).
34. **Shadow, band 60 (regel 774):** "stronger ranks of Mind Flay and Devouring Plague" klopt.
    - Mind Flay 18807 en Devouring Plague 19280 zitten op level 60.
    - Mind Blast en Shadow Word: Pain hebben hun laatste rank op 58.
    - Mijn eerdere verdenking is hiermee ingetrokken.
35. **Holy, band 50 (regel 752):** ranks van Prayer of Mending, Holy Nova, Prayer of Healing en Renew.

### Prayer of Fortitude (regels 752 en 773)

36. Level 48: SpellLevels 21562, plus Wowhead-tooltip "Requires level 48".
37. "From a rare book":
    - Item 17413 "Codex: Prayer of Fortitude" heeft RequiredLevel 48 en kwaliteit 3 (rare).
    - ItemEffect 223035 (TriggerType 6) leert 21562.
    - Rank 2: item 17414, level 60, ook rare. Wowhead noemt "Requires level 60" voor 21564.
    - AFGELEID: de koppeling tussen item en effect leg ik via naam en level.

### Tekst FWADV_PRI_7

38. "The line shows both numbers": dat staat in de GlobalString. Wowhead 19116 toont "Increases healing done by up to 22 and damage done by up to 7".
39. "About a third as much damage":
    - Over 321 items met beide regels is de verhouding schade/healing gemiddeld (mediaan) 0,333. Laagste 0,167, hoogste 3,0.
    - Wowhead 19116 geeft 22/7 en 279255 geeft 30/10.

### Wapens, harnas en items

40. De Priest kan maces, staves, daggers, wands en cloth dragen. Geen swords, axes of two-handed maces (SkillRaceClassInfo, ClassMask 16).
    - `ForeverDirection.lua`: cloth en caster-wapen, klopt.
    - `ForeverWeapons.lua` regel 438: item 247789 heeft req 1, Lesser Magic Wand 11287 heeft req 5.

### Race-spells

41. Het level-deel van `FRACE_PRI_OWN` klopt: de eerste ranks zijn er op level 10 en 20 (6 + 6 spells).

### Stats (`ForeverMainStats.lua`)

42. PRIEST main = Intellect en Spirit. Boom 1 en 2 zijn heal, boom 3 is caster met school Shadow.
    - AFGELEID: dit past bij de spells (Shadow-boom = Shadow-schade).

### Talent-volgordes (`ForeverTalentNext.lua`)

43. Shadow (20/0/31) en Holy (18/33/0) tellen op tot 51. Dat is het maximum van 51 punten (TraitCurrencySource).
44. Elke voorwaarde komt in de volgorde vóór het talent dat hem nodig heeft. Elke tier-eis wordt gehaald. AFGELEID: met de hand nagelopen.

## Niet gecontroleerd

1. Stat-volgordes en gids-advies:
   - `FWADV_PRI_7` "spell damage first, then Intellect, then Spirit".
   - "Most guides level as Shadow; some play Discipline until 40".
   - "Some levelling guides take Wand Specialization first".
2. Of de talent-volgordes echt de genoemde gidsen volgen (MMOJUGG 13 nov, warcraftmaps.com 17 nov). Alleen de geldigheid is nagelopen.
3. Toetsen en blokken: F4, C, Shift-X, Ctrl-2, "block D" enzovoort. Ook de gedeelde `FWADV_CAST`-regels.
4. Manakosten-uitspraken:
   - "Holy Nova costs a lot of mana" (regels 744 en 757).
   - "Flash Heal is fast but expensive" (regel 756).
   - "Low on mana? Skip Devouring Plague and Mind Flay" (regel 767).
5. "Shadow has no spell that hits many enemies at once" (regel 759). Niet gezocht.
6. Of de eerste race-spell rank van een **quest** komt, en of sterkere ranks van de **trainer** komen. DB2 heeft geen trainerlijsten en geen quest-beloningen.
   - De race-koppeling zelf is ook niet nagelopen: SkillLineAbility RaceMask is leeg.
7. "Not the trainer" voor Prayer of Fortitude. Er bestaat een rare book (gemeten), maar trainerlijsten staan niet in DB2.
8. Vampiric Embrace en de perk: SpellLevels is 30, terwijl de tier al op 25 open kan.
   - AFGELEID: misschien kan de perk VE níet eerder geven.
   - De tekst zegt "up to", dus dit is geen FOUT. Wel nakijken in het spel.
9. Holy en Shadow band 60: "nothing new for this role". Alleen de ranks zijn nagelopen, niet of er iets nieuws komt.
10. Touch of the Grave (30% of 20%) en de details van Shadowmeld.
11. De HTTP-400-tabellen TraitNodeXTraitCond, TraitNodeEntryXTraitCond en TraitSubTree. De tier-levels zijn daarom alleen uit de groep-voorwaarden gehaald.
12. Overige PRIEST-plekken in `ForeverHowToPlay.lua`: regels 2421, 2428, 2434, 2441, 2459, 2481-2482, 2755, 3087, 4619-4623 en 5223.
13. Hoe Shadow Word: Death geleerd wordt (zie TWIJFEL 6).
14. "Pull", "DoT", "channel" en "interrupt": dit zijn uitleg-woorden, geen spelfeiten.
15. "Holy alone levels slowly; quest with Smite and wand, heal in dungeons" (regel 738). Dit is gids-advies.
16. "Opening with Mind Blast in a group": het threat-deel is gemeten (punt 29). Het advies "let the tank go first" is advies.

## PI — na 16 dec opnieuw

Niet beoordeeld. In de Holy- en Shadow-blokken (737-778) staat geen Power Infusion. Dat is GEMETEN: beide blokken zijn helemaal gelezen.

1. Discipline, regel 725: "Power Infusion (**Q**, from 40) on yourself or a caster."
2. Discipline, regel 730: "40: Power Infusion (**Q**, a talent; you need Penance first): 20% more spell damage and healing; cooldown 3 minutes."
