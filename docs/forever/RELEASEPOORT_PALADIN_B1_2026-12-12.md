# Releasepoort Paladin, ronde B, deel 1 (12 dec 2026)

Onafhankelijke controle van zin 1-6 uit `RELEASEPOORT_PALADIN_ZINNEN_2026-12-12.md`, voor WoW Forever (build 1.60.1.71346).
Alleen gelezen en gemeten, niets veranderd.

## Telling: FOUT 0, TWIJFEL 0

Alle zes zinnen kloppen. Hieronder staan wel twee kleine bijvangsten. Die zitten niet in de zes zinnen zelf, maar wel in
hetzelfde blok.

Bronnen:
- **Tooltip** = Wowhead Forever-tooltip (`nether.wowhead.com/forever/tooltip`), opgehaald op 12 dec 2026.
- **DB2** = Blizzards tabellen via wago, build 1.60.1.71346, opgehaald op 12 dec 2026.
- Beide via `tools/gamedata.py`.

## Zin 1: blessing, 60 minuten, maar één blessing van jou

**KLOPT. GEMETEN.**
- Volgens de tooltips duren Blessing of Might (19740, level 4), Blessing of Wisdom (19742, level 14) en Blessing of Kings
  (20217, level 20) "1 hour".
- Elk van de drie tooltips zegt ook: "Players may only have one Blessing on them per Paladin at any one time."
- Het doel is "friendly target". Dat kan jijzelf zijn of een vriend. De zin klopt dus.
- Voor een beginner belooft de zin niet te veel.

## Zin 2: Shift-C = Purify (8), één gif en één ziekte, geen magie en geen curse

**KLOPT. GEMETEN.**
- De tooltip van 1152 Purify zegt "removing 1 disease effect and 1 poison effect". De trainer leert hem op level 8
  (ForeverTrainerData).
- In DB2 SpellEffect heeft 1152 twee Dispel-effecten (Effect 38), met de typen 3 en 4.
- Volgens DB2 SpellDispelType is 3 Disease, 4 Poison, 1 Magic en 2 Curse. Geen magie en geen curse klopt dus.
- Toets: in het oude blok staat Purify op Shift-C (`ForeverBlock_Paladin.lua`, `["SHIFT-C"]`). In het 12x4-blok staat hij
  op Shift-V. Het blok zet vette toetsen om via de KeyMap in ForeverHowToPlay. AFGELEID uit de code, niet in het spel
  getest.
- Kleine nuance, geen fout: de macro valt terug op jezelf (`[@player]`, ForeverMacros r. 473-474). "From a friend" is dus
  niet het enige doel.

## Zin 3: Holy Light vanaf level 1, Undead op 2 via een quest

**KLOPT. GEMETEN, deels uit eerder gemeten codedata.**
- Volgens DB2 CharBaseInfo kunnen in Forever alleen Human, Dwarf en Undead (ras 1, 3 en 5) Paladin zijn. Er zijn dus
  geen andere rassen die de zin mist.
- De kop van `ForeverTrainerData.lua` zegt: "Holy Light: Human/Dwarf start spell, Undead quest at 2".
- `ForeverClassQuests.lua` r. 1425 bevat een keten met spell 635 (Holy Light), level 2, alleen voor Undead.
- Dit stemt overeen met het klasseblok (r. 143: "the level-2 quest 'Rediscovering the Light'").
- Ik heb het startspell voor Human/Dwarf niet zelf in het spel gemeten. Dat deel steunt op de codedata. Daarom AFGELEID
  voor Human/Dwarf.

## Zin 4: Purify (Shift-C, vanaf 8), later Cleanse (vanaf 42), ook tegen magie

**KLOPT. GEMETEN.**
- Het Purify-deel is gemeten zoals bij zin 2.
- In DB2 SpellEffect heeft 4987 Cleanse de dispeltypen 4, 3 en 1. Dat is Poison, Disease en Magic, dus ook magie.
- De trainer leert Cleanse op level 42 (ForeverTrainerData).
- Er is geen botsing in het blok. Het klasseblok zegt (r. 161): "42: Cleanse replaces Purify on Shift-C". Het blok zelf
  zet `{ "Cleanse", "Purify" }` op dezelfde toets.

## Zin 5: Paladin-tank, RFC (Horde) en Hall of Thanes vanaf 13, Righteous Fury en Seal of Fury op 10

**KLOPT. GEMETEN.**

Hall of Thanes:
- DB2 GroupFinderActivity 1984: MinLevel 13, MaxLevelSuggestion 20, PlayerConditionID 0 (open voor iedereen).
- DB2 LFGDungeons 3273: Faction -1 (beide kanten).
- "Open to both" klopt dus.

Ragefire Chasm:
- DB2 GroupFinderActivity 798: MinLevel 13, MaxLevelSuggestion 18, PlayerConditionID 923.
- DB2 LFGDungeons 3: Faction 0.
- Dat 0 "Horde" betekent, is AFGELEID. Het steunt op de Classic-gewoonte en op het verschil met The Stockade (1) en Hall
  of Thanes (-1), zoals het commentaar in ForeverDungeons r. 22 en 61 zegt.

Seal of Fury en Righteous Fury:
- De tooltip van 1311649 Seal of Fury zegt "Requires level 10".
- Voor Righteous Fury 25780 staat in ForeverTrainerData ook level 10. Die tooltip heb ik niet zelf opgehaald.

Leesbaarheid:
- De dubbele punt in "... from 13: Righteous Fury and Seal of Fury both come at 10" leest een beetje vreemd. Het is geen
  fout.
- Een beginner kan er niets verkeerd door doen: hij kan op 13 beide spells al hebben.

## Zin 6: Druid-tank, dezelfde tekst over RFC en Hall of Thanes

**KLOPT. GEMETEN.** Dit zijn dezelfde metingen als bij zin 5: Thanes heeft Faction -1, condition 0 en MinLevel 13. RFC
heeft MinLevel 13 en condition 923.

Opmerking, AFGELEID: voor een Horde-speler ligt Hall of Thanes in een Alliance-stad (ForeverDungeons r. 64,
`cityOf = "Alliance"`).
- "Open to both" klopt voor de kerker zelf.
- Hoe een Horde-speler van 13 die stad in komt, zegt de zin niet. Dat heb ik niet gemeten.
- Het is geen fout in de zin. Wel kan de zin iets meer beloven dan een Horde-beginner makkelijk kan halen.

## Bijvangst (niet geteld, buiten de zes zinnen)

1. **Blessing of Freedom vervangt je blessing.** GEMETEN.
   - De tooltip van 1044 Blessing of Freedom (level 18, 10 sec, 20 sec cooldown) heeft dezelfde regel: "Players may only
     have one Blessing on them per Paladin at any one time."
   - Druk je R op jezelf of een vriend, dan verdwijnt dus je Might, Wisdom of Kings op die speler.
   - Het klasseblok waarschuwt dit wel bij Blessing of Protection (r. 152: "replaces the blessing you gave them"). Bij
     Freedom (r. 158) staat het niet.
   - Zin 1 zegt het wel in het algemeen. Wil de bouwchat het ook bij r. 158 noemen, dan is dat een kleine aanvulling.
   - Blessing of Sacrifice (46) is waarschijnlijk hetzelfde. Dat heb ik NIET gemeten.
2. **Seal of Fury duurt maar 30 seconden.** GEMETEN, tooltip 1311649: "for 30 sec".
   - De rest van r. 1154 noemt Seal of Fury bij "Before the dungeon".
   - Zet een beginner hem op vóór hij de kerker in loopt, dan is hij bij het eerste gevecht al weg.
   - Ik heb de precieze zin daar niet opnieuw gelezen. Laat de bouwchat r. 1154 nalezen.
