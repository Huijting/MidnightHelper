# Hunter controleronde B (Forever, 1-60), 12 dec 2026

Ronde B, los van ronde A (geen _A-bestand gelezen). Bronnen:
- Forever DB2 build 1.60.1.71346 via gamedata (TraitNode, TraitNodeEntry, TraitDefinition, TraitEdge, SpellMisc, SpellLevels);
- Wowhead Forever-tooltips via gamedata, opgehaald op 12 dec 2026;
- Modules/ForeverTrainerData.lua.

De coördinator vroeg om te stoppen. Dit rapport is dus niet compleet. Kijk onderaan wat ik niet heb kunnen nakijken.

## FOUT

### F1. ForeverHowToPlay.lua:882 (Marksmanship, "What to press")
- Oud: `9. Tough enemy: Rapid Fire (**Q**, from 26; cooldown 5 minutes) at the start.`
- Waarom, GEMETEN: dezelfde MM-tekst laat de speler Rapid Killing nemen op 20 (r.875 en r.885). Dat talent staat in MM-rij 3; vroegste level 20 volgens TraitNode PosY, build 71346. De Wowhead Forever-tooltip van Rapid Killing (415405, en ook 415817), opgehaald 12 dec 2026, zegt: "Reduces the cooldown on your Rapid Fire ability by 2 min."
- Gevolg, AFGELEID: een MM-Hunter die het advies volgt, heeft dus geen cooldown van 5 minuten.
- Open punt: hoeveel minuten rang 1 en rang 2 precies schelen. Beide tooltips zeggen "2 min".
- Voorstel: `9. Tough enemy: Rapid Fire (**Q**, from 26) at the start. Rapid Killing (from 20) makes its cooldown shorter.`

## TWIJFEL

### T1. ForeverHowToPlay.lua:909 (Survival, levelregel)
- Oud, deel: `Predator's Edge (a talent, passive) from 25. Also in this row: Expose Prey, Resourcefulness, Survivalist's Discipline.`
- Waarom, GEMETEN (TraitNode PosY, build 71346):
  - Predator's Edge staat in SV-rij 4, dus vanaf 25.
  - Expose Prey, Resourcefulness en Survivalist's Discipline staan in rij 5, dus vanaf 30. Strider Kick staat daar ook.
  - "this row" staat direct na "from 25". Daardoor lijkt het alsof die drie ook vanaf 25 kunnen.
- Voorstel: `Predator's Edge (a talent, passive) from 25. At 30, in Strider Kick's row: Expose Prey, Resourcefulness, Survivalist's Discipline.`

### T2. ForeverHowToPlay.lua:886 (Marksmanship, Trueshot Aura)
- Oud, deel: `at 25: more Ranged Attack Power for your party, for 30 minutes`
- Waarom, GEMETEN: de Wowhead Forever-tooltip (12 dec 2026) noemt "party or raid members within 45 yds". De 30 minuten kloppen (DB2).
- Klein punt: de tekst zegt alleen "party".
- Voorstel: `at 25: more Ranged Attack Power for your party or raid within 45 yards, for 30 minutes`

### T3. ForeverHowToPlay.lua:888 (Marksmanship, band "50")
- Oud: `50: stronger ranks: Aimed Shot at 44 and 52, Sniper Shot at 48, Trueshot Aura and Volley at 50.`
- Waarom, GEMETEN: alle levels kloppen met ForeverTrainerData.lua. Alleen valt 52 na de band "50".
- Voorstel: `50: stronger ranks: Aimed Shot at 44, Sniper Shot at 48, Trueshot Aura and Volley at 50 (Aimed Shot again at 52).`

### T4. ForeverHowToPlay.lua:858 (Beast Mastery, Rapid Fire "cooldown 5 minutes")
- Waarom, AFGELEID: tot 50 klopt de tekst. Volgens de BM-volgorde in ForeverTalentNext.lua:298-328 krijgt een BM-Hunter na Bestial Wrath (40) eerst Lethal Attacks 5 en Careful Aim 5, en daarna Rapid Killing 2. Rapid Killing komt dus op ongeveer level 51-52. Vanaf dan klopt "5 minutes" niet meer. Zie de tooltip-meting bij F1.
- Voorstel: `Bestial Wrath (F1, from 40) together with Rapid Fire (Q, from 26).` Het getal kan weg, of: `(cooldown 5 minutes, shorter once you take Rapid Killing)`.

## Wel nagekeken, klopt (kort)

Alles GEMETEN in DB2 71346, de Wowhead Forever-tooltips van 12 dec 2026, of ForeverTrainerData.lua.

- **Klastekst ForeverHowToPlay.lua:199-252:**
  - alle levels, cooldowns en duren;
  - de dead zone van 8 yd;
  - een melee weapon is nodig voor Raptor Strike en de andere melee-spells;
  - traps mogen in een gevecht (geen not-in-combat-bit in SpellMisc);
  - één Fire trap en één Frost trap tegelijk;
  - Dismiss Pet kost 50 happiness;
  - een nieuw getemd dier is "very unhappy";
  - Feign Death 6 minuten;
  - de Aspect-regels: maar één aspect tegelijk (tooltip 13161), en Cheetah en Pack geven 4 s daze;
  - Viper Sting en Scorpid Sting;
  - Aspect of the Wild 46/56.
- **Rolteksten ForeverHowToPlay.lua:846-916:**
  - alle talentrijen en vroegste levels van BM, MM en SV (rij n = 10+5×(n-1));
  - de voorwaarden in TraitEdge: Bestial Swiftness→Intimidation, Ferocity→Frenzy, Trueshot Aura→Sniper Shot, Deterrence→Counterattack, Expose Prey→Lacerating Strikes;
  - Summon Hawk: 18 s, maximaal 2, en een gedeelde cooldown met Arcane Shot;
  - Aimed Shot: 2 s cast en 6 s cooldown, gedeeld met Multi-Shot;
  - Sniper Shot: 8-45 yd en 4 s cast;
  - Lone Wolf +15%;
  - Disengage: "reducing threat, disables auto-attack, melee range";
  - Expose Prey vraagt Hunter's Mark;
  - alle trainer-rangen in de "stronger ranks"-regels.
- **ForeverBlock_Hunter.lua:** de toetsen passen bij de teksten (KeyMap ForeverHowToPlay.lua:1405-1505).
- **ForeverTalentNext.lua:298-328:** de BM-volgorde past bij de rijen en de voorwaarden.

## Telling

**FOUT 1 / TWIJFEL 4**

## NIET kunnen nakijken (stop op verzoek, of geen bron)

Niet meer gelezen of getoetst:

- **ForeverHowToPlay.lua:**
  - r.2996-3060 (Keep on / aspects HUNTER);
  - r.3700-3750;
  - r.4017-4030;
  - r.4269-4290;
  - r.4606-4615;
  - r.5312-5320;
  - r.5530-5565;
  - COMMON r.31 (alleen gezien: "Auto Shot and your pet ... costs no mana". Niet getoetst).
- **ForeverHowToPlay.lua:2598-2605 en 2684-2697 (AOE_ORDER en ORDER_EXTRA):** wel gelezen, niet getoetst. Twee dingen staan open:
  - het commentaar "all traps share 30 s (DB2 Category 411)";
  - of de situatiezinnen (FHOWTO_EARLY_*) een cooldown voor Rapid Fire noemen. Zo ja, dan geldt F1 daar ook.
- **ForeverTalentNext.lua:** de volgorde voor MM en SV.
- **Hele bestanden, alleen het Hunter-deel:**
  - ForeverMainStats.lua (HUNTER);
  - ForeverDirection.lua (Hunter);
  - ForeverPet.lua en ForeverBuffs.lua (de pet-zinnen).
- **Locales/enUS.lua:**
  - FWADV_HUN_*;
  - FMAC_*HUNTER*;
  - FHOWTO_EARLY_* (PETHEAL, SLOW, TROUBLE, AGGRO, FTRAP, FROSTTRAP, STRONG, RUNAWAY, HAWK);
  - FDONOW_* (pet);
  - FWIW_* (quiver en ammo);
  - FRACE_*_HUN.

Geen bron gevonden (niet in DB2 of tooltip):
- r.212: welke quest welke pet-spells geeft (Training the Beast → Revive Pet en Feed Pet);
- r.217: de pet krijgt 25% XP, en de precieze "too high level"-melding;
- r.219: "A happy pet does more damage";
- r.249: Auto Shot pas na ongeveer 0,5 s stilstaan;
- r.860, r.884, r.907: "a perk can bring them up to 5 levels sooner";
- "Serpent Sting en Arcane Shot starten Auto Shot": volgens het commentaar door Rob in het spel gemeten, niet door mij;
- het precieze verschil per rang van Rapid Killing (zie F1).
