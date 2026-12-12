# Rogue controleronde Forever, ronde A, stuk 3 van 3 (12 dec 2026)

Wat: Rogue-teksten in `Locales/enUS.lua` en het Rogue-deel van ForeverMainStats, ForeverDirection en ForeverTalentNext.
Niet gedaan: ForeverHowToPlay-blokken en macro's (buiten scope).

Bron van alle metingen: Blizzard DB2 via `tools/gamedata.py`, game forever, build 1.60.1.71346 (wago-cache),
gemeten op 12 dec 2026. "GEMETEN" = gezien in die tabel. "AFGELEID" = beredeneerd.

Telling: FOUT 0, TWIJFEL 4, OK 20, Niet kunnen nakijken 11.

---

## FOUT

Geen.

---

## TWIJFEL

### T1. `Locales/enUS.lua:6720` FWIW_POISONS_B mist Crippling Poison
- Oud: de zin noemt Instant, Deadly, Mind-numbing en Wound Poison, met kans en charges. Crippling Poison staat er niet in.
- Waarom:
  - GEMETEN: `ForeverTrainerData.lua` ROGUE-blok: Crippling Poison 3420 op level 20.
  - GEMETEN: Spell 3408 (Crippling Poison): 30% kans per hit, 1800 s (30 min). Het effect is spell 3409, een slow van 12 s.
  - De cijfers die er wel staan kloppen (zie OK). Alleen deze ene poison ontbreekt. Het is de eerste die je leert, op level 20.
- Voorstel (Engels, los toe te voegen):
  "Crippling Poison (level 20): 30% chance on each hit to slow the enemy for 12 seconds. Handy against enemies that run away."
  Let op: "handy against runners" is AFGELEID (advies). De rest is GEMETEN.

### T2. `Locales/enUS.lua:5595` FWADV_ROG_4 "level 40 at the earliest" (en `Modules/ForeverDirection.lua:255`, Mutilate 399956 met level 40)
- Oud: "<S:399956> (a talent, level 40 at the earliest) needs a dagger in each hand."
- Waarom:
  - GEMETEN: TraitCond 43439 (de poort van Mutilate, node 105709): SpentAmountRequired 30, geteld in groep 11580.
  - GEMETEN: groep 11580 = de Assassination-nodes (o.a. 105709 tot 105723). Dus: 30 punten in Assassination.
  - GEMETEN: TraitCurrencySource voor munt 3820: 1 punt per level van 10 tot en met 60 (51 rijen).
  - AFGELEID: zonder extra punten krijg je het 31e punt op level 40. Dus "level 40 at the earliest" klopt dan.
  - MAAR, GEMETEN: dezelfde tabel heeft ook 5 rijen "Talented Rank 1 (Level 9)" tot "Talented Rank 5 (Level 5)". Elk geeft 1 punt, op level 9, 8, 7, 6 en 5. Ze hangen aan TraitNodeEntry 136852, 137374, 137373, 137372 en 137371.
  - AFGELEID: wie die "Talented"-ranks heeft, krijgt tot 5 punten eerder. Dan kan het 31e punt al op level 35 komen.
  - Niet nagekeken: wat "Talented" precies is en wie het heeft. `ForeverTalentNext.lua:32` noemt een "Talented note" in ForeverMacros.lua. Die heb ik niet gelezen.
- Voorstel (Engels): "<S:399956> (a talent deep in <T:1>, around level 40) needs a dagger in each hand."
  Of laat het staan als de bouwchat weet dat "Talented" voor bijna niemand geldt.

### T3. `Locales/enUS.lua:5595` FWADV_ROG_4 "<S:8676> only from <S:1784>" (klein)
- Oud: "...; <S:8676> only from <S:1784>."
- Waarom:
  - GEMETEN: Spell 8676 (Ambush): "Must be stealthed".
  - GEMETEN: Spell 14278 (Ghostly Strike, een Subtlety-talent): je volgende Ambush of Garrote heeft geen Stealth nodig.
  - Dus de zin klopt voor bijna iedereen. Met Ghostly Strike is er één uitzondering.
- Voorstel (Engels): "...; <S:8676> only from <S:1784> (the <S:14278> talent can lift that once)."
  Of laten staan: het is een randgeval.

### T4. `Locales/enUS.lua:5596` FWADV_ROG_5 "<S:16511> ... hit harder with one [a dagger in your main hand]" (klein)
- Oud: "**<T:3>:** best with a dagger in your main hand (<S:16511> and <S:14278> hit harder with one), ..."
- Waarom:
  - GEMETEN: Spell 14278 (Ghostly Strike): 125% weapon damage, 180% "if a Dagger is equipped in your Main Hand". Klopt.
  - GEMETEN: Spell 16511 (Hemorrhage): 145% weapon damage, 210% "if a Dagger is equipped". Daar staat geen main hand bij.
  - AFGELEID: voor Hemorrhage is "in your main hand" mogelijk te streng. Een dagger in de off-hand kan ook tellen. Dat is niet in het spel getest.
- Voorstel (Engels): "**<T:3>:** best with daggers (<S:16511> hits harder with a dagger, <S:14278> with a dagger in your main hand), but any one-hander works."

---

## OK

1. `enUS.lua:5592` FWADV_ROG_1. GEMETEN (SkillRaceClassInfo, Rogue mask 8): axes, daggers, maces, swords, fist weapons, bows, guns, crossbows, thrown. Geen 2H axes/swords/maces, polearms of staves. "Rogues can't use two-handers" klopt.
2. `enUS.lua:5593` FWADV_ROG_2. GEMETEN: Dual Wield 674 op level 10 (TrainerData); 53 en 8676 "Requires a dagger in the main hand"; Shank 1329283 op level 24 (TrainerData), Spell-tekst: "strike with your off-hand weapon", "generating $s2 Energy", "Shank cannot Miss".
3. `enUS.lua:5595` FWADV_ROG_4, het deel "need a dagger in your main hand and work only from behind". GEMETEN: Spell 53 en 8676: "Requires a dagger in the main hand" en "behind the target".
4. `enUS.lua:5595` FWADV_ROG_4, "<S:399956> needs a dagger in each hand". GEMETEN: SpellEquippedItems vraagt een dagger voor 399956, 399960 en 399961 (het main- en off-hand-deel). Spell 399956: "attacks with both weapons". "Each hand" is AFGELEID uit die twee.
5. `enUS.lua:5596` FWADV_ROG_5, het Hack and Slash-deel. GEMETEN: Spell 13960: axe/sword = extra aanval, dagger/fist = crit, mace = negeert armor.
6. `enUS.lua:5596` FWADV_ROG_5, de tabs. GEMETEN: Hemorrhage (node 105748) en Ghostly Strike (node 105754) staan in Subtlety (TraitNode PosX 9680-10280).
7. `enUS.lua:5597` FWADV_ROG_6, "30 minutes" en "each hit has a chance". GEMETEN: alle poisons 1800 s; kans per hit 20-30%. "Fast weapon poisons more often" is AFGELEID.
8. `enUS.lua:5598` FWADV_ROG_7, "one item, not a stack". GEMETEN: ItemSparse 2947, 3107, 3111 (werpwapens): Stackable 1. Ammo bestaat (2512, 2516: stack 200, InventoryType 24). "Those need ammo" is AFGELEID.
9. `enUS.lua:5529` FRACE_DWA_C_ROG. GEMETEN: Stoneform 20594 haalt Bleed, Poison en Disease weg.
10. `enUS.lua:5536` FRACE_NE_C_ROG. GEMETEN: Quickness 20582: "Night Elf Rogues and Druids are harder to detect in Stealth as if they were 1 level higher."
11. `enUS.lua:5543` FRACE_GNO_C_ROG. GEMETEN: Eureka 1259812: 8 s, -10% Energy-kosten, +10% schade.
12. `enUS.lua:6720` FWIW_POISONS_B, de cijfers die er staan. GEMETEN: Instant 8679 20% en 60 charges; Deadly 2823 30%, 90 charges, stapelt 5; Mind-numbing 5761 20%, 75 charges, 5760 = -40% cast time 10 s; Wound 13219 30%, 90 charges, stapelt 5, 13218 = -67 healing 15 s. (Alleen Crippling ontbreekt, zie T1.)
13. `enUS.lua:6655` FWIW_REAGENTS_B, het Rogue-deel. GEMETEN: SpellReagents: Vanish 1856 en 1857 vragen Flash Powder 5140 x1; Blind 2094 vraagt reagent 5530.
14. `Modules/ForeverDirection.lua:225` ROGUE = leather. AFGELEID OK (Rogue draagt leer; niet apart gemeten in deze ronde).
15. `Modules/ForeverDirection.lua:255-260` needs. GEMETEN: 53 en 8676 vragen een dagger in de main hand; 399956 vraagt daggers (SpellEquippedItems). Het level 40 zie T2.
16. `Modules/ForeverTalentNext.lua` ROGUE: alle 22 nodes bestaan in boom 1111 met de juiste spell, en elke "to" past binnen MaxRanks. GEMETEN (SpellName → TraitDefinition → TraitNodeEntry → TraitNode).
17. TalentNext tabs en totaal. GEMETEN: Assassination PosX 1020-2820, Combat 5020-6820. Optelling: 16 Assassination + 35 Combat = 51. GEMETEN: TraitCurrencySource geeft 51 punten (level 10-60). Klopt precies.
18. TalentNext voorwaarden (edges, type 2). GEMETEN: Malice 105722 → Lethality 105716, Deflection 105738 → Riposte 105735, Precision 105737 → Weapon Expertise 105726, Blade Flurry 105728 → Adrenaline Rush 105724. In de volgorde staat elke ouder vol vóór het kind.
19. TalentNext rijpoorten. GEMETEN (TraitCond): Assassination rij 2/3/4 = 5/10/15 punten; Combat rij 2 t/m 7 = 5/10/15/20/25/30 punten. Groep 12779 (poort Assassination rij 2) = de nodes 105742, 105723, 105722. AFGELEID (doorrekenen van de volgorde): elke stap haalt zijn poort. Mutilate (30 punten in Assassination) staat niet in de volgorde; die heeft maar 16 in Assassination, dus dat is goed.
20. TalentNext level per punt. GEMETEN: 1 punt per level vanaf 10. De volgorde gebruikt dus precies level 10 t/m 60.

---

## Niet kunnen nakijken

1. `enUS.lua:5594` FWADV_ROG_3 (welk wapen kiezen: slow main hand, fast off-hand). Dat is advies, geen data.
2. `enUS.lua:5599` FWADV_ROG_8 en `Modules/ForeverMainStats.lua:37` (Agility geeft AP, crit, dodge en armor; Strength alleen AP; volgorde AGILITY, STRENGTH). Niet in DB2 gevonden in deze ronde. Niet gemeten.
3. `enUS.lua:5597` FWADV_ROG_6: "from level 20 a class quest teaches you" en "work together with sharpening stones". Questdata niet nagekeken.
4. `enUS.lua:6720` FWIW_POISONS_B: "more charges than Classic" en de quest-namen. Geen Classic-vergelijking gedaan.
5. `enUS.lua:8711-8734` FCQ_*_RO_* (class-quest-teksten). Niet gemeten.
6. `enUS.lua:5433-5435` FDIR_ROGUE_1..3. Dat zijn smaakzinnen. Geen feiten om te meten. "Poison and two daggers" past bij Assassination/Mutilate (AFGELEID).
7. `enUS.lua:2286`. Dat is een retail PLAYCARD-comment, geen Forever-tekst.
8. FRACE_GNO_3 "Energy for a Rogue" (buiten de _ROG-sleutel). GEMETEN: 20591 heeft aura 178 met misc 0 en 5%. Of dat Energy is voor een Rogue, kon ik niet vaststellen.
9. `enUS.lua:6652` FWIW_RANKS_B, Rogue-deel. Alleen AFGELEID OK (Shank r2 1329549 op level 44 en Mutilate r2 1241582 op 50 in TrainerData, GEMETEN). Niet zin voor zin nagelopen.
10. `enUS.lua:6705` FWIW_DISPEL_B, Rogue-deel. Alleen AFGELEID OK.
11. Wat "Talented" (TraitCurrencySource 37163-37167) is en wie het krijgt. Zie T2.

---

## Opmerking over de werkwijze

- De scratchpad (en dus `probe_job.txt`) werd gedeeld met een ander agent, waarschijnlijk ronde B. Onze jobs botsten een paar keer: ik draaide twee keer hun job, en één keer heb ik hun job overschreven. Elke uitvoer heb ik gecontroleerd op mijn eigen "job:"-regel. Alleen eigen uitvoer en één bruikbare job van hen (SpellEquippedItems 399956/399960/399961) zijn gebruikt.
- Mijn eigen eerdere werk staat in het transcript van deze helper. Geen bestanden onder `docs/` gelezen.
