# Mage-controleronde Forever, ronde B, stuk 1 (12 dec 2026)

Wat: elke Engelse bewering in `Modules/ForeverHowToPlay.lua` r. 169-198 (MAGE class-blok) en r. 648-714 (Arcane, Fire, Frost).
Onafhankelijk gedaan: geen ander MAGE_CONTROLERONDE-rapport gelezen. Geen code veranderd.

**Bronnen**
- Forever DB2, build **1.60.1.71346**, enUS, via de voordeur (`tools/gamedata.py`, gemeten 12 dec 2026). Tabellen:
  SpellCooldowns, SpellCategories, SpellEffect, Spell (Description), SpellName, TraitCond, TraitNodeGroupXTraitCond,
  TraitNodeGroupXTraitNode, TraitNodeXTraitNodeEntry, TraitNodeEntry, TraitDefinition, TraitEdge.
- `Modules/ForeverTrainerData.lua` (Mage-deel, r. 348-521) voor trainerlevels.
- `Modules/ForeverTalentNext.lua` r. 421-451 (node- en spell-ids Mage-boom 1112, daar gemeten 21 nov 2026).
- Regel talentlevel: punten nodig + 10 (TraitCond SpentAmountRequired; zelfde regel als `tools/class_check.py`, bv. Lacerate 15 punten = 25).

**Telling: FOUT 0, TWIJFEL 1**

## FOUT

Geen. Alle gemeten cijfers en talentlevels kloppen.

## TWIJFEL

### T1. Improved Channeling: "no longer cut short" na het eerste punt
- **Waar:** `Modules/ForeverHowToPlay.lua:661`
- **Oude tekst:** "First talent: Improved Channeling (Arcane Missiles is no longer cut short when you are hit)."
- **Waarom:**
  - GEMETEN (DB2 71346, 12 dec 2026): Improved Channeling = spell 11237, node 105813, entry 130542, **MaxRanks 5**. Het zit in geen enkele poort-groep, dus open vanaf 0 punten = level 10. Het level klopt dus.
  - AFGELEID: een talent met 5 rangen werkt meestal per punt een stukje. Dan geeft 1 punt nog geen volle bescherming. De tekst zegt "no longer cut short", alsof het meteen helemaal werkt.
  - NIET gemeten: het effect zelf (SpellEffect van 11237 en een eventuele rangcurve via TraitDefinitionEffectPoints → CurvePoint). Meet dat eerst, dan pas herschrijven.
- **Voorstel** (alleen als de meting een kans per punt laat zien): "First talent: Improved Channeling (5 points; each point makes it less likely that a hit cuts Arcane Missiles short)."

## Nagekeken en OK

Cooldowns. Alles GEMETEN in SpellCooldowns en SpellCategories, DB2 71346, 12 dec 2026:
- Fire Blast 2136: 8 s (r. 178).
- Frost Nova 122: 25 s (r. 181).
- Evocation 12051: 8 min (r. 188).
- Portal: Stormwind 10059: 1 min (r. 188, "cooldown 1 minute").
- Fire Ward 543 en Frost Ward 6143: allebei categorie 56, 30 s. Dus één gedeelde cooldown van 30 s (r. 194).
- Fire Blast 2136 en Ice Lance 1312002: allebei categorie 19, 8 s. Dus één gedeelde cooldown van 8 s (Frost-blok, Beginner mistakes).
- Arcane Power 12042: 3 min (r. 670).
- Cold Snap 12472: 10 min (r. 706).

Effecten. Alles GEMETEN in SpellEffect en Spell.Description, DB2 71346:
- Mage Armor 6117: aura 134 met waarde 50. Dus de helft van je gewone mana-regen loopt door tijdens casten (r. 195).
- Arcane Power 12042: +30% schade en +30% manakosten (r. 664).
- Presence of Mind 12043: castijd -100%, dus instant (r. 663).
- Arcane Blast-debuff 400573: kosten +100% per keer (r. 654, 668).
- Missile Barrage-proc 400589:
  - duur -50%, dus twee keer zo snel;
  - kosten -100%, dus gratis (r. 655).
- Heating Up 400624 en 400625 (r. 676-677, 684):
  - castijd van Pyroblast -25% per stack, met waarde 3 als maximum aantal stacks;
  - de procs komen van crits met Fireball, Frostfire Bolt, Fire Blast en Scorch;
  - Fire Blast geeft bij elke treffer een extra stack.
- Pyroblast met 3 stacks (r. 691): AFGELEID dat het "nog 1.5 s" is (6 s × 25%). Dat klopt als de stacks optellen. De castijd van 6 s zelf is niet gemeten.
- Blast Wave 11113: vertraging -50% (r. 685).
- Ice Lance 1312002: +300% schade op Frozen (r. 705).
- Fingers of Frost 400647: m1 = 2, dus "next 2 spells" (r. 706).

Talentlevels. Alles GEMETEN via TraitCond → TraitNodeGroupXTraitCond → TraitNodeGroupXTraitNode → entry → definition → SpellName, boom 1112, DB2 71346. Bij elk talent staat het aantal punten en het level dat daaruit volgt:
- Arcane:
  - Improved Channeling 11237: 0 punten = 10.
  - Missile Barrage (node 105809): 5 = 15.
  - Arcane Blast (105806): 10 = 20.
  - Arcane Wrath 1326079 (node 113627): 15 = 25.
  - Presence of Mind 12043: 20 = 30.
  - Arcane Power 12042: 30 = 40.
- Fire:
  - Accelerant 11069: 0 = 10.
  - Ignite 11119 en Impact 11103: 5 = 15.
  - Pyroblast 11366: 10 = 20.
  - Heating Up 400624: 15 = 25.
  - Blast Wave 11113 en Critical Mass 11115: 20 = 30.
  - Fire Power 11124: 25 = 35.
  - Combustion 11129: 30 = 40.
- Frost:
  - Improved Frostbolt (105779): 0 = 10.
  - Frostbite (105774): 5 = 15.
  - Ice Lance (105767): 10 = 20.
  - Ice Block (105769): 15 = 25.
  - Cold Snap (105766) en Fingers of Frost (105764): 20 = 30.
  - Winter's Chill 11180: 25 = 35.
  - Ice Barrier (105762): 30 = 40.
- Class-blok r. 192: "Talents from level 20 … Ice Block (25 at the earliest)" klopt hiermee.

"Je hebt eerst X nodig". GEMETEN in TraitEdge (type 2), DB2 71346:
- Arcane Wrath ← Arcane Blast.
- Arcane Power ← Presence of Mind.
- Heating Up ← Pyroblast.
- Combustion ← Critical Mass.
- Fingers of Frost ← Ice Lance.
- Ice Barrier ← Cold Snap.

Trainerlevels. GEMETEN als bestandsdata in `ForeverTrainerData.lua`. Alle levels in het class-blok r. 169-198 komen overeen, van Fireball 1 tot Conjure Mana Ruby 58. Hetzelfde geldt voor de trainerlevels in de rolblokken (Scorch 22, Counterspell 24, Cone of Cold 26, Mage Armor 34, Frostfire Bolt 40 en meer).

"50:"-regels (r. 665, 687, 708). AFGELEID OK als "50:" betekent: level 50-59 (zo lezen de andere classes het ook, zie r. 889). De rangen in de trainerdata:
- Arcane: Arcane Blast 50 en Arcane Missiles 56.
- Fire: Fireball 54, Pyroblast 54, Blast Wave 52 en Frostfire Bolt 50.
- Frost: Frostbolt 50, Cone of Cold 50, Ice Armor 50, Ice Barrier 52 en Blizzard 52.

## Niet nagekeken

- Frost Nova: 10 yards en "up to 8 seconds" (r. 181). In SpellEffect stond de straal-index op 0; niet verder gezocht.
- Duren:
  - Arcane Power 15 s (r. 664);
  - Blast Wave 6 s (r. 685);
  - Frostbite 5 s (r. 704; dit staat in spell 12494);
  - Dampen Magic 10 min;
  - Evocation 8 s;
  - portal "lasts 1 minute";
  - castijd teleport/portal "10 seconds";
  - Pyroblast 6 s cast.
- Presence of Mind: de grens "cast under 10 seconds" (r. 663).
- Blink 20 yards; Fire Blast instant; Blast Wave instant.
- Polymorph: welke doelen, en of het doel snel heelt.
- Conjure Water/Food: aantallen; het boek voor level 60; verdwijnen na 15 min uitgelogd; geen Well Fed.
- Mana gems: "one of each kind", de gedeelde cooldown van 2 min (r. 190), en "costs more mana than it gives".
- Slow Fall-reagent; prijzen van de runes (10 en 20 silver); de Portal Trainer.
- Teleport: Dalaran op 50, alleen Alliance. Staat niet in de trainerdata; niet gezocht.
- Arcane Brilliance op 56 uit een boek. Staat niet in de trainerdata, dus "boek" past erbij; het level is niet gemeten.
- Wat Accelerant, Improved Frostbolt, Ignite en Impact per punt doen. Alleen hun level is gemeten.
- Lange regel 188 en de Beginner mistakes van het class-blok zijn alleen op de genoemde cijfers nagekeken.
- Blizzard breekt Frost Nova "since 13 Nov": geen Blizzard-hotfix gelezen.
