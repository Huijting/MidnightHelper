# Mage controleronde A, deel 1 (Forever) - 12 dec 2026

Wat is nagekeken: `Modules/ForeverHowToPlay.lua`, regel 169-198 (Mage class-blok) en regel 648-714 (Arcane, Fire, Frost).
Niets in de code is veranderd.

**Bronnen**
- Forever DB2, build **1.60.1.71346**, via `tools/gamedata.py` (voordeur `_probe.py`), gelezen op 12 dec 2026.
  Tabellen: TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond,
  TraitEdge, TraitDefinitionEffectPoints, CurvePoint, SpellCooldowns, SpellCategories, SpellEffect, SpellLevels,
  SpellRadius, SpellName, ItemSparse, ItemXItemEffect, ItemEffect.
- Wowhead Forever tooltips (`nether.wowhead.com/forever/tooltip`), gelezen op 12 dec 2026.
- Trainer-niveaus: `Modules/ForeverTrainerData.lua` (Mage-deel, regel 348-522).
- Blizzard hotfix-notities: NIET gelezen (zie "Niet nagekeken").

**Telling: FOUT 0, TWIJFEL 2**

---

## FOUT

Geen.

---

## TWIJFEL

### T1. Improved Channeling werkt pas helemaal met 5 punten

- **Waar:** `Modules/ForeverHowToPlay.lua:661`
- **Oude tekst:** "First talent: Improved Channeling (Arcane Missiles is no longer cut short when you are hit)."
- **Waarom:**
  - GEMETEN (Wowhead Forever tooltip 11237, 12 dec 2026): rang 1 van 5 geeft Arcane Missiles 20% kans, en Arcane
    Blast en Arcane Wrath 14% kans, om geen cast-tijd te verliezen als je geraakt wordt.
  - GEMETEN (DB2 TraitNodeEntry, build 71346): MaxRanks = 5.
  - GEMETEN (DB2 TraitDefinitionEffectPoints 135343 -> CurvePoint 83114 en 85472, build 71346): per punt
    20 / 40 / 60 / 80 / 100% voor Arcane Missiles, en 14 / 28 / 42 / 56 / 70% voor Arcane Blast en Arcane Wrath.
  - AFGELEID: de tekst klopt dus alleen met alle 5 punten. Met 1 punt (het "eerste talent" op level 10) is het maar 20%
    kans. Arcane Blast en Arcane Wrath worden ook geholpen, maar nooit helemaal.
- **Voorstel:** "First talent: Improved Channeling, 5 points. With all 5, Arcane Missiles is no longer cut short when
  you are hit, and Arcane Blast and Arcane Wrath have a 70% chance not to lose cast time."

### T2. Conjure Water op level 60 maakt meteen 10, en komt niet van de trainer

- **Waar:** `Modules/ForeverHowToPlay.lua:182`
- **Oude tekst:** "Right after you learn a new rank from your trainer it makes only 2 per cast; that grows by 2 each level,
  up to 20. (The level-60 rank of Conjure Food comes from a book and makes 10.)"
- **Waarom:**
  - GEMETEN (DB2 SpellEffect + SpellLevels, build 71346): de trainer-rangen maken 2 bij het leren, plus 2 per level.
    Voorbeelden: Conjure Water 5504 (level 4 tot 13), Conjure Food 587 (level 6 tot 15), Conjure Water 10139 (level 50
    tot 59). AFGELEID: 2 + 2 x 9 = 20. Dat klopt met de tekst.
  - GEMETEN: Conjure Food 10145 (Sweet Roll, level 52) groeit met 2,25 per level, niet 2. AFGELEID: op level 60 is dat
    2 + 2,25 x 8 = 20. Het eindgetal klopt dus, de stap is iets anders. Klein punt.
  - GEMETEN: Conjure Food 28612 (Conjured Cinnamon Roll, item 22895) maakt 10 bij level 60. Het boek bestaat: Tome of
    Conjure Food VII (item 22897, ItemSparse). Die zin klopt.
  - GEMETEN: Conjure Water 10140 (Crystal Water, item 8079, level 60) maakt OOK 10 bij level 60 (SpellEffect basis 10,
    SpellLevels basis 60). En 10140 staat NIET in `ForeverTrainerData.lua` (daar stopt Conjure Water bij 10139 op level
    50). De tekst noemt alleen het food-boek. Waar je 10140 leert, is NIET nagemeten.
  - GEMETEN, maar niet opgelost: de Wowhead-tooltip van Conjure Water 10139 en 10140 toont een formule uit spell 442543
    ("S03 - Tuning and Overrides Passive - Mage") in plaats van een getal. In DB2 heeft 442543 twee effecten (-100%
    kosten en -300 seconden cooldown, elk op een eigen spell-groep). Of dat het aantal water verandert, weet ik niet.
- **Voorstel:** "Right after you learn a new rank from your trainer it makes only 2 per cast; that grows by about 2 each
  level, up to 20. (The level-60 ranks of Conjure Food and Conjure Water make 10. The food one comes from a book.)"
  - Eerst laten nameten in het spel: hoeveel water maakt 10139 op level 50, en waar leer je 10140?

---

## Nagekeken en OK

Alles hieronder is GEMETEN in build 71346 of op Wowhead Forever (12 dec 2026), tenzij er AFGELEID staat.

**Talent-niveaus** (TraitCond via TraitNodeGroupXTraitCond; level = 10 + punten in de boom). Alles klopt met de tekst:
- Arcane: Improved Channeling 10, Missile Barrage 15, Arcane Blast 20, Arcane Wrath 25, Presence of Mind 30, Arcane Power 40.
- Fire: Accelerant 10, Ignite en Impact 15, Pyroblast 20, Heating Up 25, Blast Wave en Critical Mass 30, Fire Power 35, Combustion 40.
- Frost: Improved Frostbolt 10, Frostbite 15, Ice Lance 20, Ice Block 25, Cold Snap en Fingers of Frost 30, Winter's Chill 35, Ice Barrier 40.
- Tooltips 1312002, 11366, 1326079 en 11113 zeggen ook "Requires level 20 / 20 / 25 / 30".

**"Je hebt X eerst nodig"** (TraitEdge). Alles klopt:
- Arcane Blast -> Arcane Wrath. Presence of Mind -> Arcane Power.
- Pyroblast -> Heating Up. Critical Mass -> Combustion.
- Ice Lance -> Fingers of Frost. Cold Snap -> Ice Barrier.

**Trainer-niveaus** (`ForeverTrainerData.lua`): alle levels in regel 169-198 en 648-714 kloppen. Ook de lijsten
"stronger ranks" op 50 en 60 voor Arcane, Fire en Frost.

**Cooldowns** (SpellCooldowns + tooltip):
- Fire Blast 8 s, Frost Nova 25 s, Evocation 8 min, Cold Snap 10 min, Arcane Power 3 min, Presence of Mind 3 min.
- Fire Ward en Frost Ward 30 s, Ice Block 5 min, Blast Wave 45 s, Ice Lance 8 s.
- Portal 1 min. Teleport heeft geen cooldown.

**Gedeelde cooldowns** (SpellCategories):
- Fire Blast (2136, 8412) en Ice Lance (400640, 1240044, 1312002): allemaal categorie 19. Dus "share one 8-second
  cooldown" (regel 712) klopt.
- Fire Ward (543, 8457) en Frost Ward (6143, 8461): allemaal categorie 56. Dus regel 194 klopt.
- Mana-gems Agate, Jade, Citrine, Ruby (5514, 5513, 8007, 8008): ItemEffect categorie 1153, 120000 ms. Dus "one
  2-minute cooldown" (regel 190) klopt.
- "You can carry one of each kind": ItemSparse MaxCount = 1 voor alle vier. Klopt.

**Wat spells en talenten doen:**
- Frost Nova (122): bevriest tot 8 s; schade kan het breken; straal 10 yards (SpellEffect radius-index 13 ->
  SpellRadius 13 = 10). Regel 181 klopt.
- Fire Blast (2136): instant, level 6. Klopt.
- Polymorph (118): tot 20 s, schaap heelt snel, elke schade breekt het, één doel, alleen Beasts, Humanoids, Critters. Klopt.
- Blink (1953): 20 yards vooruit, stopt bij een obstakel, 35% van basis-mana, bevrijdt van stun en root. Klopt.
- Evocation (12051): kanaal van 8 s. Klopt.
- Slow Fall (130) level 12 met Light Feather. Dampen Magic (604) level 12, 10 min, op groepslid. Amplify Magic (1008)
  level 18, het omgekeerde. Klopt.
- Teleport (3561) en Portal (10059): 10 s cast. Rune of Teleportation 10 zilver, Rune of Portals 20 zilver (ItemSparse
  17031 en 17032, BuyPrice 1000 en 2000 koper). Klopt.
- Conjure Mana Agate (759): kost 530 mana, geeft 375-425 terug. Dus "costs more mana than it gives back" klopt voor de
  Agate. AFGELEID voor de andere gems.
- "Gone when logged out for more than 15 minutes": staat in de tooltips van alle conjure-spells. Klopt.
- Arcane Brilliance (23028): level 56, Arcane Powder. Klopt.
- Mage Armor (6117): 50% van je mana-regen loopt door tijdens het casten (SpellEffect aura 134 = 50). Klopt.
- Ice Armor (7302): level 30, ook frost resistance. Klopt.
- Arcane Blast (400574): elke stapel +100% mana-kosten, tot 4 stapels. Regel 654 en 668 kloppen.
- Missile Barrage (400588 / 400589): volgende Arcane Missiles -50% duur (dus twee keer zo snel) en -100% mana. Klopt.
- Presence of Mind (12043): volgende spell met cast onder 10 s wordt instant. AFGELEID: Arcane Wrath (3,5 s) dus ook. Klopt.
- Arcane Power (12042): 15 s, +30% schade, +30% mana-kosten, 3 min. Klopt.
- Heating Up (400624 / 400625): crit met Fireball, Frostfire Bolt, Fire Blast of Scorch geeft -25% cast-tijd op je
  volgende Pyroblast, tot 3 stapels; Fire Blast geeft een extra stapel. Klopt.
- Pyroblast (11366): 6 s cast. AFGELEID: met 3 stapels (-75%) 1,5 s. Regel 691 klopt.
- Blast Wave (11113): instant, rond je heen, 50% trager voor 6 s. Klopt.
- Accelerant (11069): Fireball cast sneller. Klopt. Optioneel: de tooltip noemt ook Frostfire Bolt en Arcane Wrath.
- Improved Frostbolt (11070): kortere cast. Klopt.
- Frostbite (11071): kans om 5 s te bevriezen. Klopt.
- Ice Lance (1312002): 300% meer schade op een Frozen doel. Klopt.
- Fingers of Frost (400647): je volgende 2 spells werken alsof het doel Frozen is. Klopt.
- Cold Snap (12472): reset je andere Frost-cooldowns, 10 min. Klopt.

---

## Niet nagekeken

- Regel 181 en 196: "also your own Blizzard (since 13 Nov)". De tooltip zegt alleen dat schade het kan breken.
  Blizzard hotfix-notities niet gelezen.
- "A perk can bring them up to 5 levels sooner" (regel 661, 683, 704): geen bron gezocht.
- Regel 188: hoe lang een portal open blijft (1 minuut); "do not work in a fight"; dat je ze leert bij de Portal
  Trainer; Teleport: Dalaran voor Alliance op 50.
- Regel 191: het boek "Tome of Arcane Brilliance" (item niet opgezocht).
- Regel 692: "Fire has none" (Ice Block). Niet nagemeten of een Fire-mage in Forever punten in de Frost-boom kan zetten.
- Waar je Conjure Water 10140 (level 60) leert. Zie T2.
- Blizzard Forever hotfixes en class-tuning tot en met 11 dec 2026: niet gelezen. DB2-build 71346 is de gemeten stand.
