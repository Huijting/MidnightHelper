# Rogue-controleronde Forever, ronde A, stuk 1 (12 dec 2026)

Onderwerp: de Engelse Rogue-tekst in `Modules/ForeverHowToPlay.lua`.
- Class-blok: regel 294-338.
- Rol-blok: regel 781-845 (Assassination, Combat, Subtlety).

Bronnen:
- **DB2** = Forever DB2, build 1.60.1.71346, via `tools/gamedata.py` (wago.tools), gemeten op 12 dec 2026.
  Tabellen: Spell, SpellName, SpellEffect, SpellMisc, SpellDuration, SpellCooldowns, SpellPower,
  TraitDefinition, TraitNodeEntry, TraitDefinitionEffectPoints, CurvePoint, ItemEffect, PowerType, Talent.
- **Trainer** = `Modules/ForeverTrainerData.lua` regel 877-992 (bron in dat bestand: WhatsTraining + Forever SpellName).

Telling: **FOUT 1**, **TWIJFEL 1**.

Let op, de voordeur:
- De andere agent (ronde B) gebruikt dezelfde scratchpad als ik.
- Twee keer draaide mijn `_probe.py` dus een job van de andere agent. Dat waren een Spell-job (ids 399956, 16511, 14278, 1329283, 13960, 674, 2842, 53, 8676, 20591, 1329284) en een SpellName-job (14082, 1329328, 1310703, 921, 1752).
- Ik zag daardoor alleen hun ruwe uitvoer, niet hun conclusies. Mijn eigen jobs heb ik daarna opnieuw gedraaid.
- Misschien hebben zij ook een job van mij gekregen. Dat kan ik niet zien.

---

## FOUT

### 1. Seal Fate is een kans, geen zekerheid
- **Waar:** `Modules/ForeverHowToPlay.lua:795`
- **Oude tekst:** "Seal Fate (a talent, passive) at 35: a crit with an attack that gives combo points gives you an extra point."
- **Waarom:**
  - GEMETEN (DB2):
    - Spell 14186 zegt: "Your critical strikes from abilities that add Combo Points have a $m1% chance to add an additional Combo Point."
    - TraitNodeEntry 130439: MaxRanks = 3.
    - TraitDefinitionEffectPoints: curve 83040. CurvePoint geeft 33% (1 punt), 66% (2 punten) en 100% (3 punten).
  - De tekst zegt dat het altijd gebeurt. Dat klopt pas met alle 3 punten.
  - Op 35 heb je er hooguit 1 (AFGELEID uit de regel "eerste punt op 10, één per level" in `ForeverMacros.lua`). Dan is het 33%.
- **Voorstel:** "Then Blind (**Shift-V**) at 34, Seal Fate (a talent, passive, 3 points) at 35: a crit with an attack that gives combo points can give you an extra point (a 33% chance per point, so always with all 3)."

---

## TWIJFEL

### 1. Wat Preparation klaarzet, staat drie keer anders
- **Waar:**
  - `Modules/ForeverHowToPlay.lua:327`: "Preparation on F3 (resets the cooldown of your other Rogue spells, like Evasion, Sprint and Vanish)"
  - `Modules/ForeverHowToPlay.lua:833`: "Preparation (**F3**, from 30) makes Vanish and Evasion ready again right away."
  - `Modules/ForeverHowToPlay.lua:837`: "Preparation (**F3**, a talent): makes the cooldown of your other Rogue spells ready right away; its own cooldown is 10 minutes."
- **Waarom:**
  - GEMETEN (DB2): de cooldown is 10 minuten. Dat klopt.
  - NIET GEMETEN: welke spells hij klaarzet. Die staan in een class-mask in SpellEffect. Die heb ik niet uitgezocht.
  - AFGELEID: de drie zinnen spreken elkaar niet hard tegen. Wel noemt 327 Sprint en 833 niet. En 837 zegt "alle andere".
  - Zet Preparation in Forever echt alles klaar (ook Cold Blood, Blind, Kidney Shot)? Dat weet ik niet.
- **Voorstel:** eerst meten (SpellEffect van 14185 met de class-mask, of in game kijken). Daarna één zin, drie keer hetzelfde. Bijvoorbeeld als Sprint erbij hoort: "Preparation (**F3**, from 30) makes Vanish, Evasion and Sprint ready again right away."

---

## OK

Alles hieronder is GEMETEN in DB2 (build 1.60.1.71346, 12 dec 2026), tenzij er iets anders staat.

### Eerdere twijfels die nu opgelost zijn
- **Flash of Steel, r.816**: "Shank gives up to 15 Energy extra and is ready up to 2 seconds sooner." **Klopt.**
  - Het spell 1329284 zelf zegt 15 Energy en -2500 ms. Dat zijn alleen de basiswaarden.
  - De talent heeft 5 punten (TraitNodeEntry 130469, MaxRanks 5).
  - De echte waarden komen uit curves (TraitDefinitionEffectPoints):
    - Energy: 3, 6, 9, 12, 15 (curve 83037).
    - Cooldown: -0,4 / -0,8 / -1,2 / -1,6 / -2,0 s (curve 128124).
  - Dus "up to 15" en "up to 2 seconds" is precies goed.
  - Mijn eerste gedachte (2,5 s, dus FOUT) was verkeerd. Ronde B: let op deze valkuil.
- **Boot Knife, r.837** (aangepast op 7 dec): "Shank can give 2 combo points; when it does, your next finisher costs 10 Energy less." **Klopt.**
  - Spell 1329286: "$s1% chance to add $s2 Combo Points ... cost $s3 less Energy". s2 = 2, s3 = -10.
  - Spell 1329285: "Energy cost of next Finishing Move reduced by $w3."
  - 5 punten (TraitNodeEntry 130479). De kans is 20/40/60/80/100% (curve 83008). "can" is dus juist.
  - Niet terugdraaien.
- **Mutilate, r.796** (aangepast op 7 dec): 60 Energy, 2 combo points, 50% meer schade op een vergiftigde vijand. **Klopt**, voor alle 3 ranks. Niet terugdraaien.
- **Hemorrhage 40%** (oude twijfel): Rupture en Garrote doen 40% meer schade, 15 seconden. **Klopt.**
  - Verder: 35 Energy, 1 combo point, geen cooldown.
  - 145% wapenschade, 210% met een dolk. Dus "with a dagger it hits harder" (r.825) klopt ook.
- **Thistle Tea, r.324**: "cooldown 5 minutes". **Klopt.**
  - ItemEffect 98288 (spell 9512): CoolDownMSec = 300000 (5 min).
  - De gedeelde categorie-cooldown is 120000 (2 min). De spell-categorie zegt 60 s. Voor de speler telt het item: 5 min.
  - "100 Energy" heb ik niet zelf gemeten.
- **Energy, r.297**: "an empty bar is full again in about 10 seconds". **Klopt.**
  - PowerType ENERGY: max 100, RegenPeace 10, RegenCombat 10. Dat is 10 per seconde, dus 10 seconden.

### Class-blok (r.294-338)
- r.300 Stealth: "at half speed at first, a little less slow from 20, 40 and 60". Gemeten -50 / -40 / -35 / -30% (1784, 1785, 1786, 1787). Trainer: level 1, 20, 40, 60.
- r.301 levels in Stealth: Garrote 14, Ambush 18, Cheap Shot 26, Sap 10, Pick Pocket 4. Klopt met Trainer.
- r.307 en r.330: "cannot go back in for 10 seconds". Stealth-cooldown is 10 s.
- r.309 Backstab (4): dolk en achter de vijand. GEMETEN in de uitvoer van de verwisselde job (spell 53: "behind", "dagger in the main hand"). Level 4 klopt met Trainer.
- r.311 Gouge (6): 4 seconden, 1 combo point. Cooldown 10 s. "The enemy must face you" heb ik niet gemeten.
- r.312 Evasion (8): 15 seconden, cooldown 5 minuten.
- r.313-315 Slice and Dice, Sprint en Sap op 10. Klopt met Trainer. Sap duurt 25 s.
- r.321-323 Kick 12, Expose Armor 14, Garrote 14, Feint 16, Pick Lock 16, Ambush 18, Rupture 20. Klopt met Trainer.
- r.324 Touch of Zanzil: -15 Agility, Stealth veel zwakker (-50), 7 dagen (spell 9991). Klopt.
- r.325 Distract 22, Vanish 22, Shank 24. Klopt met Trainer.
  - Shank (1329283): cooldown 10 s, geeft 15 Energy (kost er 5), hit met de off-hand.
- r.326 Cheap Shot 26, Kidney Shot 30, Disarm Trap 30, Blind 34, Blinding Powder 34. Klopt met Trainer.
- r.337 Ghostly Strike: Ambush/Garrote zonder Stealth, 7 seconden. Duur 7 s gemeten.

### Rol-blok (r.781-845)
- r.786 en r.806 Poised (18): de eerste aanval kost 10 Energy minder. Alleen bij volle Energy en buiten een gevecht.
- r.787 en r.829 Cheap Shot: 4 seconden stun. Ook 2 combo points en 60 Energy.
- r.787 Ambush: dolk in de main hand, achter de vijand. GEMETEN via de verwisselde job (spell 8676).
- r.789 en r.795 Venom: 30% meer gifschade, 20% meer kans, 6 seconden (spell 1310703).
- r.794 Cold Blood: zeker een crit, cooldown 3 minuten. Welke spells precies meetellen, heb ik niet gemeten.
- r.796-798 ranks: Slice and Dice r2 op 42, Shank r2 op 44, Mutilate r2 op 50 en r3 op 60, Kidney Shot r2 op 50. Klopt met Trainer.
- r.815 Riposte: 10 Energy, disarm 6 seconden (spell 14251).
- r.815 Flawless Execution: Eviscerate kost 15 Energy minder.
- r.816 Blade Flurry: 15 seconden, 20% sneller, cooldown 2 minuten. Kost 25 Energy.
- r.817 Adrenaline Rush: 15 seconden, Energy twee keer zo snel (+100%), cooldown 5 minuten.
- r.817 Slice and Dice r2 (42): 30% in plaats van 20%. Shank r2 (44): 25 Energy in plaats van 15 (spell 1329549).
- r.829 en r.332 Dirty Deeds: Garrote werkt ook van voren. Cheap Shot en Garrote kosten 20 Energy minder.
- r.836 Premeditation: 2 combo points, 20 seconden, cooldown 2 minuten.
- r.836 Ghostly Strike: 40 Energy, 1 combo point, 15% meer dodge, 7 seconden, cooldown 20 seconden.
- r.838 Death Mark: finisher, 25 Energy, cooldown 10 seconden, 6 seconden. Rupture- en Garrote-schade telt dubbel.
- r.838-840 ranks: Vanish r2 op 42, Death Mark r2/r3/r4 op 48/56/60. Klopt met Trainer.

### Verborgen talenten (commit 1dbd5bf)
- Git mocht ik niet gebruiken. Ik heb de commit dus niet gezien.
- Wel gemeten: elke talent die de tekst noemt, staat als trait in DB2 (TraitDefinition). Dat zijn Mutilate, Seal Fate, Cold Blood, Adrenaline Rush, Blade Flurry, Riposte, Flash of Steel, Premeditation, Preparation, Hemorrhage, Boot Knife en Ghostly Strike (ids 135239-135284).
- Dat bewijst alleen dat ze bestaan. Of ze in game zichtbaar zijn, zegt het niet.

---

## Niet kunnen nakijken

- **Talent-levels** (r.305, 327, 783, 794-796, 804, 815-817, 825, 836-838):
  - In de code zijn ze AFGELEID ("first point at 10, one per level", `ForeverMacros.lua:1097-1099`).
  - Ik heb de rij-poorten in de Forever-boom (TraitNode / TraitCond) niet gemeten. Geen tijd meer.
  - Let op: de oude DB2-tabel `Talent` geeft andere rijen. Daar staan Cold Blood en Hemorrhage op dezelfde rij, en Premeditation op de rij van Adrenaline Rush.
  - Maar die tabel heeft ClassID 0 en oude Classic-ids (205, 223, 280 ...). AFGELEID: het is een overblijfsel uit Classic, niet de Forever-boom. Gebruik hem niet als bewijs.
  - Hetzelfde geldt voor "one at 30, the other at 31" (r.837).
- **"You need X first"** (Riposte na Deflection, Mutilate na Venom, Adrenaline Rush na Blade Flurry, Hemorrhage na Serrated Blades, Death Mark na Preparation): de randen van de boom (TraitEdge) heb ik niet gemeten.
  - Wel staat in `ForeverTalentNext.lua:329-330` dat mh-research op 21 nov de randen heeft nagekeken (DB2 71037). Dat is een oudere build.
- **Aggression-volgorde** (oude twijfel):
  - Die staat niet in stuk 1, maar in `Modules/ForeverTalentNext.lua:347` (Combat-volgorde).
  - De bron is Mobalytics (Djexde, 12 nov 2026). Dat is van vóór de Class Tuning van 7 dec.
  - Een volgorde is gids-advies, dus niet te meten in DB2. Er is een gids van na 7 dec nodig.
- **Wapen-eisen die ik niet heb gemeten:** Mutilate "a dagger in each hand" (r.783, 800), Shank "a weapon in each hand" (r.325), Ghostly Strike "no dagger needed" (r.825), Garrote "no dagger" (r.829). De tabel SpellEquippedItems heb ik niet bekeken.
- **Reagentia:** Vanish kost een Flash Powder, Blind een Blinding Powder (r.325, 326, 335). Blinding Powder "from Fadeleaf, 3 at a time" (r.326). SpellReagents niet bekeken.
- **Gids-claims:** Lockpicking 75-80 (r.324), "up to 5 times your level" (r.322), "Poisons 150" (r.326), "Icy Veins: always open with Garrote" (r.829), Serge Hinott en "Hinott's Assistance" (r.324). Dit zijn gids-woorden, niet uit DB2.
- **Overig:**
  - Touch of Zanzil "anything that cures poison removes it" (r.324): het dispel-type is niet gemeten.
  - Gouge "the enemy must face you" (r.311): niet gemeten.
  - Blade Flurry "also hits a second enemy" (r.816): het aantal doelwitten is niet gemeten.
  - Cold Blood: welke spells het zeker laat critten (r.794): niet gemeten.

## Kleine extra's (geen fout, alleen als jullie willen)
- r.837 Hemorrhage: het getal kan erbij. "for 15 seconds your Rupture and Garrote do 40% more damage to that enemy."
- r.837 Boot Knife: de kans kan erbij. "Shank has a 20% chance per point (always with all 5) to give 2 combo points; ..."
