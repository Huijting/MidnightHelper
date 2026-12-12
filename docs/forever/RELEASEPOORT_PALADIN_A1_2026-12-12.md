# Releasepoort Paladin, ronde A, deel 1 (zinnen 1-6), 12 dec 2026

Telling: FOUT 0, TWIJFEL 1

Gemeten met `gamedata` (Wowhead Forever-tooltip en wago DB2, build 1.60.1.71346, 12 dec 2026) en met de code in
`Modules/`. Er is niets aan de code veranderd.

## Zin 1: blessings duren 60 minuten, een speler heeft maar één blessing van jou. KLOPT

- GEMETEN (Wowhead Forever-tooltip, 12 dec 2026): Blessing of Might 19740 "for 1 hour" (level 4); Blessing of Wisdom
  19742 "for 1 hour" (level 14); Blessing of Kings 20217 "for 1 hour" (level 20).
- GEMETEN: alle drie zeggen "Players may only have one Blessing on them per Paladin at any one time." Dat is precies
  "maar één blessing van jou".
- GEMETEN: alle drie zijn "friendly target" op 30 yd, dus jezelf of een vriend.

## Zin 2: Purify (8) haalt één poison en één disease weg, niet magic, niet curses. KLOPT

- GEMETEN (tooltip 1152): "removing 1 disease effect and 1 poison effect", Requires level 8.
- GEMETEN: `ForeverTrainerData.lua` regel 533 heeft Purify op level 8 (die lijst komt uit What's Training?, niet uit
  mijn eigen meting; de tooltip bevestigt het).
- AFGELEID: "niet magic, niet curses" volgt uit de tooltip, want die noemt alleen disease en poison. Cleanse (4987)
  noemt magic wél, dus het verschil is echt.
- Niet gemeten: de toets Shift-C (dat is MH-indeling, geen spelfeit).

## Zin 3: Holy Light vanaf level 1; Undead krijgt hem op 2 via een quest. TWIJFEL (alleen "op 2")

- GEMETEN (DB2 SkillLineAbility, spell 635, twee rijen): rij 6501 heeft RaceMasks 5 (Human 1 + Dwarf 4) met
  AcquireMethod 2; rij 59546 heeft RaceMasks 16 (Undead) met AcquireMethod 0. Andere rassen hebben geen rij. Dus Holy
  Light is een aparte route voor Undead. Dat past bij de zin.
- GEMETEN (Wowhead Forever quest 90902): "Rediscovering the Light", "Heal 5 Injured Deathguard with your Holy Light
  ability." De quest bestaat en je hebt Holy Light al nodig om hem te doen. Dus Holy Light komt bij het aannemen van
  de quest.
- NIET GEMETEN: "op level 2". Het level van de quest staat niet in DB2 en niet in de tooltip. In
  `ForeverClassQuests.lua` regel 1423-1425 staat `level = 2, needs = 364`, met het woord AFGELEID erbij.
  `ForeverTrainerData.lua` regel 10-11 zegt "Undead quest at 2", zonder eigen meting. De zin is dus AFGELEID op "2".
- Advies: laat "at 2" staan als Rob dat goed vindt, of schrap "at 2" ("Undead Paladins get it from a quest"). Eén
  Undead-Paladin op level 1-2 in het spel maakt het GEMETEN.

## Zin 4: Purify (8), later Cleanse (42), die ook magic weghaalt. KLOPT

- GEMETEN (tooltip 4987): "Requires level 42", "removing 1 poison effect, 1 disease effect, and 1 magic effect".
- GEMETEN: `ForeverTrainerData.lua` regel 607 heeft Cleanse op level 42.

## Zin 5: Ragefire Chasm (Horde) vanaf 13, Hall of Thanes (in een Alliance-stad, open voor beide) vanaf 13; Righteous Fury en Seal of Fury allebei op 10. KLOPT

- GEMETEN (DB2 GroupFinderActivity, Forever 1.60.1.71346): Ragefire Chasm (id 798, map 389) MinLevel 13, MaxLevelSuggestion
  18, PlayerConditionID 923. Hall of Thanes (id 1984, map 3065) MinLevel 13, MaxLevelSuggestion 20, PlayerConditionID 0.
  Dus allebei vanaf 13. Ragefire heeft een voorwaarde, Thanes niet.
- AFGELEID: dat 923 "alleen Horde" betekent. De code (`ForeverDungeons.lua` regel 22 en 60-63) zegt dat dit eerder
  gemeten is (17 nov 2026: LFGDungeons Faction 0 voor Ragefire en -1 voor Thanes). Ik kon dat zelf niet herhalen:
  mijn filter op MapID in LFGDungeons gaf 0 rijen, en dat bewijst niets (geen positieve controle). De tweede poging op
  naam werd door een andere helper overschreven en is niet gedraaid.
- AFGELEID: "in een Alliance-stad" komt uit `ForeverDungeons.lua` (`cityOf = "Alliance"`, zone 1455). Niet zelf gemeten.
- GEMETEN (`ForeverTrainerData.lua` regel 537-538): Righteous Fury (25780) en Seal of Fury (1311649) staan allebei op
  level 10 (de lijst komt uit What's Training?, Fusionpit; ze is door MH eerder tegen het onderzoek gelegd).
  Niet zelf in DB2 of de tooltip herhaald; geen reden tot twijfel.

## Zin 6: Druid, dezelfde dungeonzin. KLOPT

- Zelfde meting als zin 5 (alleen de dungeon-helft): beide vanaf 13, Ragefire alleen Horde, Thanes open voor beide.
  Dezelfde kanttekening: de Faction -1 in LFGDungeons heb ik niet zelf herhaald; GroupFinderActivity PlayerCondition
  0 voor Thanes steunt het wel.

## Wat ik niet kon doen

- Meten ging door een gedeeld `probe_job.txt`: veel van mijn regels werden door andere helpers overschreven of
  weggehaald, dus sommige metingen zijn herhaald en twee zijn niet gelukt (LFGDungeons Faction, quest-level).
- Geen docs/ gelezen buiten het zinnenbestand.
