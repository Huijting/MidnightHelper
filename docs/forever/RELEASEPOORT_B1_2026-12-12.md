# Releasepoort 12 dec 2026, ronde B, deel 1 (blok 1: zin 1-7, blok 4: zin 27)

Gemeten op 12 dec 2026. Alleen gelezen, niets veranderd.

Bronnen:
- **DB2** = Forever DB2 via `tools/gamedata.py` (wago), build **1.60.1.71346**, enUS. Elke uitvoer had mijn eigen "job:"-regel.
- **Forum** = Kaivax, "Class Tuning Incoming – December 4, 7", 4 dec 2026,
  https://us.forums.blizzard.com/en/wow/t/2438971.
- **Level-regel** (uit `Modules/ForeverMacros.lua` r. 731-733 en 826-828): TraitCond SpentAmountRequired N betekent
  talentpunt N+1, en dat is level N+10. Die regel zelf is AFGELEID, niet door mij gemeten.

Uitkomst: **alle 8 zinnen OK**. Bij zin 2 staat een klein voorstel (mag, hoeft niet). Bij zin 4 staan twee bijvangsten.
Geen van beide is fout.

---

## 1. Mutilate: "50% more damage on a poisoned enemy" — OK

- GEMETEN (DB2): Mutilate 399956, ook de hogere ranks 1241582 en 1241584.
  - EffectIndex 3 heeft base 50.
  - De beschrijving zegt "Damage increased by $m4% against Poisoned targets".
- GEMETEN (Forum): "now deals 50% increased damage to Poisoned targets (was 20%)".
- GEMETEN (DB2): "2 combo points" klopt. EffectIndex 0 is Effect 30, base 2, misc 4.
- GEMETEN (DB2): "40" klopt.
  - SpellLevels 399956 heeft SpellLevel 40.
  - TraitNode 105709 → groep 11574 → TraitCond 43439 heeft SpentAmountRequired 30. Met de level-regel is dat level 40.
- GEMETEN (DB2): er is geen rank-curve.
  - TraitNodeEntry 130438 heeft MaxRanks 1.
  - TraitDefinitionEffectPoints van 135239 is leeg.
  - Positieve controle: in dezelfde run kwamen wel curves voor 135280 en 134202.
- Niet gemeten: "60 Energy" en "you need Venom first".
- Voorstel: niets veranderen.

## 2. Boot Knife: "Shank can give 2 combo points; when it does, your next finisher costs 10 Energy less." — OK

- GEMETEN (DB2): de beschrijving van Boot Knife 1329286 is: "Grants your Shank ability a $s1% chance to add $s2 Combo
  Points to the target and cause your next Finishing Move to cost $s3 less Energy."
  - $s2 = 2.
  - $s3 = -10.
- GEMETEN (DB2): de buff 1329285 heeft effect 2: aura 107, misc 14 (kosten), -10. De buff-tekst is "Energy cost of next
  Finishing Move reduced by $w3."
- GEMETEN (DB2): Shank (1329283 en 1329549) geeft zelf alleen Energy, geen combo points. Dus "2" is het totaal. Dat
  klopt met de zin.
- GEMETEN (DB2): de kans hangt af van de rank.
  - Rank-curve 83008: 1→20, 2→40, 3→60, 4→80, 5→100.
  - TraitNodeEntry 130479 heeft MaxRanks 5.
  - Dus 20% per punt. Pas met 5/5 is het altijd raak.
- GEMETEN (Forum): "Boot Knife now also decreases the cost of your next Finishing Move by 10 Energy when it triggers."
- GEMETEN (DB2): "at 35" klopt. TraitNode 105750 → groep 11561 → TraitCond 43452 heeft SpentAmountRequired 25. Met de
  level-regel is dat level 35.
- Voorstel (mag, hoeft niet): zet het erbij in dezelfde stijl als Seal Fate (r. 795). Bijvoorbeeld: "Shank can give 2
  combo points (a 20% chance per talent point, so always with all 5); ...". "can" is nu ook al juist.

## 3. Seal of Fury (ForeverHowToPlay.lua r. 136): "an absorb shield as big as the seal's Holy damage on that hit" — OK

- GEMETEN (DB2): EffectIndex 1 heeft base 100 ($m2). Dat geldt op alle drie de ranks: 20163, 1311649 en 1311656.
- GEMETEN (DB2): de beschrijving zegt "While a shield is equipped, each attack also grants an absorb shield equal to $m2%
  of the Holy damage dealt."
- GEMETEN (Forum): "Seal of Fury will now convert 100% of the damage it deals into an absorb (was 50%)."
- GEMETEN (DB2): "30 seconds" (r. 132) klopt. DurationIndex 9 = 30000 ms.
- Voorstel: niets veranderen.

## 4. enUS FWADV_PAL_4: dezelfde Seal of Fury-zin — OK

- Bewijs voor de absorb: zie zin 3.
- Bijvangst a, de zin eromheen: "adds the same Holy damage to every swing, so a fast weapon is better".
  - GEMETEN (DB2): de schade per hit staat vast. De schade-spells hebben Effect 2 (school damage):
    - 1311647: base 5
    - 1311654: base 7
    - 20231: base 11
  - Alle drie hebben coëfficiënt 0.082. Er staat geen factor voor de wapensnelheid in.
  - Het advies "fast weapon" is AFGELEID: meer hits geeft meer Holy-schade en meer absorb. Het is logisch, maar niet in
    het spel gemeten.
- Bijvangst b: `<S:20163> (from level 10)`.
  - GEMETEN (DB2): 20163 is de rank van level 26. Volgens SpellLevels:
    - 1311649: level 10
    - 1311656: level 18
    - 20163: level 26
  - Toch is dit geen fout voor de speler. `<S:>` toont alleen de naam (`Modules/ForeverWeapons.lua` r. 391-392). Die naam
    is bij alle ranks "Seal of Fury".
  - Voorstel (optioneel): kies 1311649, zodat het id past bij "from level 10".
- GEMETEN (Forum, ter info): de schade van Seal of Fury, Judgement of Fury en Holy Shield is "reduced by approximately
  18%". De zin noemt geen schadegetal, dus dit raakt de zin niet.

## 5. Lightning Mastery: "cooldown 2 minutes" — OK

- GEMETEN (DB2): de cooldown is 2 minuten. SpellCooldowns 16166 heeft RecoveryTime 120000 ms.
- GEMETEN (Forum): "Lightning Mastery cooldown reduced to 2 minutes (was 3 minutes)."
- De rest van de zin is ook GEMETEN (DB2):
  - "15 seconds": DurationIndex 8 = 15000 ms.
  - "0.5 seconds faster": effect 0, aura 107, misc 10 (cast time), -500.
  - "Chain Lightning has no cooldown": effect 1, aura 108, misc 11 (cooldown), -100.
  - Er is geen rank-curve (MaxRanks 1).
- GEMETEN (DB2): "40" klopt. TraitNode 104758 → groep 11356 → TraitCond 42801 heeft SpentAmountRequired 30. Met de
  level-regel is dat level 40.
- Voorstel: niets veranderen.

## 6. Enhancement: "The stacks only work for Lightning Bolt (faster, cheaper and stronger)" — OK

- GEMETEN (DB2): de buff 408505 heeft drie effecten:
  - aura 108, misc 10 (cast time), -20
  - aura 108, misc 14 (kosten), -20
  - aura 108, misc 0 (schade), +15
- GEMETEN (DB2): de buff-tekst noemt alleen Lightning Bolt: "Reduces the cast time and Mana cost of your next Lightning
  Bolt spell by $w1% and increases its damage by $w3%." De class mask (welke spells precies) heb ik niet gemeten.
- GEMETEN (DB2): de max is 5 stacks. SpellAuraOptions 408505 heeft CumulativeAura 5.
- GEMETEN (DB2): de rank-curves van talent 408498 (MaxRanks 5):
  - cast time en mana: -20 op elke rank
  - schade: 3/6/9/12/15
  - spell hit: 1/3/5/7/9
- Dus "faster, cheaper and stronger" klopt op elke rank.
- GEMETEN (Forum): "increases damage done by Lightning Bolt per stack of Maelstrom by 3/6/9/12/15%". Ook nieuw: "Spell
  Hit chance by 1/3/5/7/9%".
- AFGELEID: bij 5 stacks is 5 × 20% = 100%. Dan is de spell instant en gratis. Dat klopt met r. 949.
- GEMETEN (DB2): "from 35" (r. 949) klopt. TraitNode 104741 → groep 11351 → TraitCond 42796 heeft SpentAmountRequired
  25. Met de level-regel is dat level 35.
- Niet gemeten: "It resets your swing timer".
- Voorstel: niets veranderen. De spell hit hoeft er niet bij.

## 7. Elemental eerste regel: "from 30 the talent Call of Thunder halves the cost of Lightning Bolt and Chain Lightning" — OK

- GEMETEN (DB2): Call of Thunder 16120 heeft twee effecten:
  - effect 0: aura 107, misc 7 (crit), +5
  - effect 1: aura 108, misc 14 (kosten), -50
- GEMETEN (DB2): de beschrijving zegt "...reduces their Mana cost by $s2%". Het geldt voor Lightning Bolt en Chain
  Lightning.
- GEMETEN (Forum): "Call of Thunder talent now also reduces the mana cost of Lightning Bolt and Chain Lightning by 50%."
- GEMETEN (DB2): "from 30" klopt.
  - Shaman-boom 1082: TraitNode 104760 (def 134221) → groep 11358 → TraitCond 42803 heeft SpentAmountRequired 20.
  - Met de level-regel is dat level 30.
  - Er is geen rank-curve (MaxRanks 1).
- Bijvangst: de tweede definitie 134173 zit op node 104712 in een andere boom (1081, Flags 8) en heeft geen voorwaarde.
  Of boom 1081 voor spelers telt, is niet gemeten. AFGELEID: het raakt de zin niet.
- Voorstel: niets veranderen.

## 27. Druid tank: "Lacerate (**2**, from 25, a talent): build it to 5 stacks, ... (they last 15 seconds)." — OK

- GEMETEN (DB2): "5 stacks" klopt. SpellAuraOptions heeft CumulativeAura 5 voor 1328617 en voor 1328616.
  - Positieve controle: in dezelfde run had Maelstrom 408505 ook 5.
- GEMETEN (DB2): "15 seconds" klopt. DurationIndex 8 = 15000 ms.
- GEMETEN (DB2): "from 25" klopt.
  - SpellLevels 1328617 heeft SpellLevel 25.
  - Ook TraitNode 104949 (boom 1089) → groep 11344 → TraitCond 42784 heeft SpentAmountRequired 15. Met de level-regel is
    dat level 25.
- GEMETEN (DB2): "a talent" klopt. Het hoort bij TraitDefinition 134410 met MaxRanks 1.
- GEMETEN (Forum): "Lacerate weapon damage per stack increased to 20% (was 10%)". In de DB2 heeft effect 1 base 20. De
  zin noemt geen getal, dus dit raakt de zin niet.
- AFGELEID: "keep casting it as your filler so the stacks never run out" past bij 15 seconden. Dat elke cast de duur
  ververst, heb ik niet gemeten.
- Voorstel: niets veranderen.

---

## Wat ik NIET heb gemeten

- Mutilate: 60 Energy en "you need Venom first" (SpellPower en TraitEdge).
- Maelstrom Weapon: de class mask (dat het echt geen heals of Chain Lightning raakt). Ik weet het alleen uit de
  buff-tekst.
- Het resetten van de swing timer.
- Of elke Lacerate-cast de duur ververst.
- De level-regel (SpentAmountRequired + 10). Die komt uit de code-comments van ForeverMacros.lua. Het punt-schema van
  Forever heb ik niet zelf gemeten. Wel passen alle zes de levels uit de tekst precies bij die regel. Voor Mutilate en
  Lacerate is SpellLevels een tweede, losse bevestiging.
