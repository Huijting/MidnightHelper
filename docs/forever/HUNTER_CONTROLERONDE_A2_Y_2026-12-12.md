# Hunter controleronde A2, deel Y (12 dec 2026)

Ik heb de Forever-teksten voor de Hunter (level 1-60) nagekeken in build 1.60.1.71346.

**Bronnen** (alle GEMETEN op 12 dec 2026 via `tools/gamedata.py --game forever`, build 1.60.1.71346):
- DB2-tabellen: SpellName, SpellEffect, SpellEquippedItems, SpellCategories, SpellCooldowns, SpellMisc, SpellRange en ItemSparse.
- De talentketen: TraitDefinition → TraitNodeEntry → TraitNodeXTraitNodeEntry → TraitNodeGroupXTraitNode → TraitNodeGroupXTraitCond → TraitCond.
- Het bestand `Modules/ForeverTrainerData.lua`.

## FOUT

Geen. Ik vond geen verkeerd level, geen verkeerde rang, geen verkeerd getal, geen spell die niet bestaat en geen advies tegen de spelregels.

## TWIJFEL

**T1. ForeverHowToPlay.lua:2603 (AOE, Survival) en het commentaar op :2595**

- Oud (code): `{ band = 3, min = 3, need = { "Multi-Shot" }, drop1 = { "Explosive Trap" }, ...}`
- Oud (commentaar): "it shares its cooldown with Aimed Shot".
- Wat de code doet: voor Survival blijft <S:2643> in de rij voor één vijand staan.
- Waarom het twijfel is, GEMETEN in SpellCategories en SpellCooldowns:
  - <S:2643>, <S:19434> én <S:1317257> (Strider Kick) zitten allemaal in Category 2.
  - De wachttijd die ze elkaar opleggen (CategoryRecoveryTime) is 6 s voor Multi-Shot, 6 s voor Aimed Shot en 8 s voor Strider Kick.
  - Een Survival vanaf level 30 die Multi-Shot op één vijand gebruikt, zet dus zijn Strider Kick 6 s op slot. Andersom zet Strider Kick Multi-Shot 8 s op slot.
- Wat ik niet weet: of de Survival-rij (regels 199-252 en 846-916, niet mijn deel) dit al opvangt.
- Het commentaar is dus niet fout, maar wel onvolledig.
- Voorstel voor een nieuwe zin, als een tekst dit moet zeggen: "<S:2643>, <S:19434> and <S:1317257> share a cooldown: after one of them, the other two wait 6 to 8 seconds."

## Klopt (kort)

**Spellnamen.** Alle ids bestaan, met de naam die de code verwacht (GEMETEN, SpellName): 75, 264, 266, 674, 1495, 1499, 1510, 2643, 2973, 3044, 3045, 5011, 5118, 13163, 13165, 13795, 13809, 13813, 19306, 19434, 20554, 20576, 1223984, 1259686, 1259721, 1259918, 1310687 en 1317257.

**FWADV_HUN_1 (enUS.lua:5600).** De shots 75, 3044, 19434 en 2643 hebben mask 262156 (GEMETEN, SpellEquippedItems). Dat is bow + gun + crossbow, zonder thrown.

**FWADV_HUN_2 (enUS.lua:5601).** 19434 en 2643 hebben Effect 121, normalized weapon damage (GEMETEN, SpellEffect). Dat ze dus één schot van je wapen afvuren, is GEMETEN. Dat een tragere boog harder raakt per schot, is AFGELEID.

**FWADV_HUN_4 (enUS.lua:5603).**
- De pijlen 2515, 3030 en 11285 en de kogels 2519, 3033 en 11284 hebben RequiredLevel 10, 25 en 40 (GEMETEN, ItemSparse).
- Alle ammo heeft Stackable 200 (GEMETEN).
- Light Quiver 2101 en Small Ammo Pouch 2102 bestaan, met 6 vakjes (GEMETEN).

**FWADV_HUN_5 (enUS.lua:5604).** 75, 3044, 2643 en 19434 gebruiken RangeIndex 114, "Hunter Range", met minimaal 8 en maximaal 35 yd (GEMETEN, SpellMisc en SpellRange).

**FWADV_HUN_6 en _8 (enUS.lua:5605 en 5607).**
- 2973 en 1495 hebben mask 173555, dus een melee-wapen, en DefenseType 2 (GEMETEN).
- 1317257 heeft DefenseType 2 en Effect 121/31 met 100% wapenschade (GEMETEN).
- Dual Wield 674 leer je op level 20 (GEMETEN, TrainerData:253).
- Strider Kick heeft TraitCond 42835 met SpentAmountRequired 20 (GEMETEN). Daaruit volgt "level 30 at the earliest" (AFGELEID: één punt per level vanaf 10).

**FWADV_HUN_9 (enUS.lua:5608).** Careful Aim zit op node 105008 met MaxRanks 5. Je krijgt hem na 5 punten in de MM-tak (TraitCond 42826) (GEMETEN). Het effect van Intellect naar attack power heb ik NIET gemeten.

**FRACE_DWA_C_HUN (:5530).** 1259721 heeft aura 168, waarde 5, op wezentype 1 (Beast) (GEMETEN).

**FRACE_ORC_C_CMD_HUN (:5549).** 20576 heeft de waarde 5 (GEMETEN). Of aura 107 met misc 8 echt "pet damage" betekent, heb ik niet nagekeken.

**FRACE_TRO_C_HUN (:5570).** 20554 heeft aura 140 (ranged haste) 10, naast 319 en 65 (GEMETEN). Hij versnelt dus ook je schoten. De cooldown is 180 s (GEMETEN).

**FRACE_SKY_C_HUN (:5578).**
- Het effect van 1259686 start 1259688. Die heeft aura 31 = 15 en aura 172 = 15 (GEMETEN).
- 5118 heeft aura 31 = 30 (GEMETEN).
- Twee keer hetzelfde soort snelheid stapelt niet: de hoogste telt. Dat Skysight naast Cheetah niets toevoegt, is dus AFGELEID.

**ForeverDirection.lua:249.**
- Sniper Shot 1310687 heeft mask 262156, dus een afstandswapen (GEMETEN).
- Hij vraagt 30 punten in de MM-tak (TraitCond 42821) (GEMETEN). Daaruit volgt level 40 (AFGELEID).
- Hij heeft range 582, 8 tot 45 yd (GEMETEN).

**ForeverDirection.lua:224.** Mail leer je op level 40 (GEMETEN, TrainerData:296).

**ForeverMainStats.lua:89.** Strider Kick op level 30 klopt met TraitCond 42835 (zie hierboven).

**ForeverHowToPlay.lua:2502.** Aspect of the Hawk leer je op level 10 (GEMETEN, TrainerData:231).

**ForeverHowToPlay.lua:2595.** Multi-Shot en Aimed Shot delen Category 2 met 6 s (GEMETEN).

**ForeverHowToPlay.lua:2682.** Rapid Fire 3045 heeft CategoryRecoveryTime 300000, dus 5 min (GEMETEN).

**ForeverHowToPlay.lua:2690.**
- De vallen 1499, 13809, 13813 en 13795 zitten alle vier in Category 411 met 30 s (GEMETEN).
- Je leert ze op level 20, 28, 34 en 16 (GEMETEN, TrainerData).
- Volley leer je op 40 en Multi-Shot op 18 (GEMETEN).

**ForeverHowToPlay.lua:4019.** Aspect of the Monkey leer je op level 4, Aspect of the Hawk op level 10 (GEMETEN, TrainerData:224 en :231).

**Bijvangst uit de BM-order (niet mijn deel).**
- Careful Aim staat op rang 5. Dat is gelijk aan MaxRanks 5.
- Trueshot Aura staat op rang 1. Dat is gelijk aan MaxRanks 1 (GEMETEN).

FOUT 0 / TWIJFEL 1

## Kon ik NIET nakijken

- **ForeverTalentNext, MM en SV:** die orders bestaan niet. `ORDERS.HUNTER` heeft alleen band [1] (BM) (regels 298-328; commentaar "No second order"). Voor MM en SV blijft de talentregel stil. Er waren dus geen talenten, rijen of TraitEdge-voorwaarden om na te kijken.
- **FRACE_TAU_C_HUN (:5563):** 1259918 heeft alleen dummy-aura's (226 en 4). De echte snelheidsbuff heb ik niet gevonden. Of hij stapelt met Cheetah, is dus niet gemeten.
- **Quiver en ammo pouch:** de +10% schietsnelheid, dat je er maar één kunt dragen, en of je er met één begint (FWADV_HUN_4, FWIW_REAGENTS_B :6655). Ook "quivers do not" in de Reagent Bag-slot (FWIW_BAGS_B :6731) heb ik niet gemeten.
- **FWADV_HUN_6 "Hunters can't use maces":** het mask van de spell staat maces toe. Het verbod moet dus uit SkillRaceClassInfo komen. Volgens het code-commentaar is dat GEMETEN; ik heb het niet opnieuw gemeten.
- **FWADV_HUN_9:** het effect van Careful Aim, en dat Strength alleen helpt voor melee.
- **Freezing Trap:** "10 seconds or more" (FHOWTO_EARLY_FTRAP_FMT :9177).
- **Aspect of the Beast:** het effect van 13161 en 1299445, en de keuze in KEEP_ONE (:3055-3057).
- **De andere situ-spells:** dat Deterrence, Scatter Shot, Intimidation en Bestial Wrath bestaan en wat ze doen.
- **Andere race-teksten:** FRACE_HUM_C_STUN, _HUM_C_PERC, _NE_C_MELD en _ORC_C_CURSE, die ook bij de Hunter komen.
- **Wapensoorten van band 3:** polearm, staff, fist en dagger.
- **Het tamme dier:** dat de pet er op level 10 is.
