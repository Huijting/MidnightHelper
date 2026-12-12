# Hunter controleronde B2, deel Y (12 dec 2026)

Forever build 1.60.1.71346. Class HUNTER, level 1-60.

**Bronnen.**
- **DB2 Forever.** De gamedata-cache van build 1.60.1.71139 (wago.tools). Build 71346 staat niet in de cache.
- **ItemSparse.** Die is wel op 71346 gemeten, via de voordeur.
- **`Modules/ForeverTrainerData.lua`.**

Elke bewering staat hieronder als GEMETEN (gezien in een bron) of AFGELEID (beredeneerd).

## FOUT

Geen.

## TWIJFEL

1. **Locales/enUS.lua:6655 (FWIW_REAGENTS_B, Hunter-deel)**
   - Oud: "Hunters shoot arrows (bow) or bullets (gun) from the ammo slot; ..."
   - Waarom: de zin is onvolledig, niet fout. Een crossbow gebruikt ook arrows. Dat staat ook in FWADV_HUN_3 van MH zelf: "Bows and crossbows use arrows". AFGELEID; in DB2 kon ik dat niet meten.
   - Nieuw: "Hunters shoot arrows (bow or crossbow) or bullets (gun) from the ammo slot; ..." De rest van de zin blijft gelijk.

## Nagekeken en goed

**Locales/enUS.lua, FWADV_HUN_\***
- **HUN_1 (5600).** Auto Shot 75, Arcane Shot 3044, Aimed Shot 19434 en Multi-Shot 2643 hebben een bow, gun of crossbow nodig. Een thrown weapon telt niet. GEMETEN: in SpellEquippedItems 71139 hebben ze alle vier ItemClass 2 en subclass-mask 262156. Dat is bit 2 (bow), bit 3 (gun) en bit 18 (crossbow), zonder bit 16 (thrown).
- **HUN_4 (5603).**
  - Ammo komt in stacks van 200. Betere ammo komt op level 10, 25 en 40. GEMETEN in ItemSparse 71346:
    - level 1: Rough Arrow en Light Shot
    - level 10: Sharp Arrow en Heavy Shot
    - level 25: Razor Arrow en Solid Shot
    - level 40: Jagged Arrow en Accurate Slugs
    - Stackable is overal 200.
  - Light Quiver en Small Ammo Pouch hebben 6 slots (GEMETEN).
- **HUN_6 (5605).**
  - Raptor Strike 2973 heeft een melee-wapen nodig. GEMETEN: in SpellEquippedItems is mask 173555 alleen melee-subclasses.
  - "Hunters can't use maces" klopt. GEMETEN: in SkillRaceClassInfo 71139 heeft geen rij van skill 54 (Maces) of 160 (Two-Handed Maces) class-bit 4 (Hunter).
- **HUN_8 (5607).**
  - Strider Kick 1317257 doet "melee weapon damage" (GEMETEN, beschrijving in Spell 71139).
  - Mongoose Bite 1495 heeft een melee-wapen nodig. GEMETEN: dezelfde mask 173555.
  - Dual Wield kan vanaf level 20. GEMETEN op twee plekken:
    - In SkillRaceClassInfo heeft skill 118 class-mask 5 (Warrior en Hunter) en MinLevel 20.
    - In ForeverTrainerData staat r.253: l = 20, id = 674.
- **HUN_9 (5608).** Careful Aim 1223984 geeft "Attack Power by $s1% of your Intellect" (GEMETEN, Spell 71139). Dat het een talent uit de tweede boom is (`<T:2>`), is AFGELEID uit MH zelf; het staat in de MM-hoek van de BM-volgorde.

**Locales/enUS.lua, FRACE_\*_HUN**
- **DWA (5530).** Big Game Hunter 1259721 geeft +5% tegen Beasts. GEMETEN: de basiswaarde in SpellEffect 71139 is 5.
- **ORC (5549).** Command 20576 geeft pets +5%. GEMETEN: de basiswaarde in SpellEffect is 5.
- **SKY (5578).**
  - 1259686 is echt de snelheids-spell (Skysight). GEMETEN in Spell 71139: "increasing your movement and mounted movement speeds by $1259688s1%".
  - De buff 1259688 geeft 15%; geladen komt daar +100% bij, dus 30%. Aspect of the Cheetah 5118 geeft 30%. Beide gebruiken aura-type 31. GEMETEN in SpellEffect 71139.
  - "Adds nothing" klopt dus. AFGELEID uit de gewone regel dat bij aura 31 de hoogste telt.
- **TAU (5563) en TRO (5570).** De spells bestaan en de omschrijving past bij Spell 71139 (GEMETEN). Of het stapelt, of dat ook voor ranged geldt, is AFGELEID; zie "niet nagekeken".

**Modules/ForeverDirection.lua**
- **r.224.** Leather, en mail vanaf 40. GEMETEN: in SkillRaceClassInfo heeft skill 413 (Mail) class-mask 68 (Shaman en Hunter) en MinLevel 40.
- **r.247-254.** Survival-wapens zonder maces: GEMETEN, zoals bij HUN_6.

**Modules/ForeverTalentNext.lua**
- Er zijn geen MM- of SV-volgordes voor Hunter. Er is alleen [1] Beast Mastery. GEMETEN met grep: "HUNTER" staat alleen op r.30, 39 en 301. Er was dus niets om na te kijken.

**Modules/ForeverHowToPlay.lua**
- **r.2595-2605 (AOE).**
  - Multi-Shot en Aimed Shot delen hun cooldown. GEMETEN: in SpellCategories 71139 hebben ze allebei Category 2, en in SpellCooldowns allebei CategoryRecoveryTime 6000.
  - De volgorde Multi-Shot, Explosive Trap, Volley gebruikt spells die bestaan. De trainer-levels zijn GEMETEN in ForeverTrainerData:
    - Multi-Shot: 18
    - Explosive Trap: 34
    - Volley: 40 (id 1510)
- **r.2684-2697 (ORDER_EXTRA).**
  - "All traps share 30 s (Category 411)." GEMETEN:
    - In SpellCategories 71139 hebben deze traps Category 411: 1499, 13795, 13809, 13813, 14302-14305, 14310, 14311, 14316 en 14317.
    - In SpellCooldowns hebben ze CategoryRecoveryTime 30000.
  - "Rapid Fire 5 min." GEMETEN: in SpellCooldowns heeft 3045 CategoryRecoveryTime 300000.
  - Trainer-levels in ForeverTrainerData (GEMETEN):
    - Freezing Trap: 20
    - Frost Trap: 28
    - Rapid Fire: 26
- **r.3053-3057 en r.4017-4026 (aspects).**
  - Aspect of the Beast 13161 is "untrackable and increasing Melee Attack Power" (GEMETEN, Spell 71139). Beast is dus terecht de keuze voor Survival van dichtbij. Hij komt op level 30 bij de trainer (r.270).
  - Monkey 13163 komt op 4 en geeft 8% dodge. GEMETEN: TrainerData r.224 en de basiswaarde in SpellEffect is 8.
  - Hawk 13165 komt op 10 (GEMETEN, TrainerData r.231).

## Niet nagekeken

- **De build.** Bijna alles is gemeten op cache-build 71139, niet op 71346. Alleen ItemSparse is op 71346 gemeten.
- **Kolomkoppen van SpellEffect.** De kopregel was te lang om te tonen. "Kolom 24 = basiswaarde" heb ik afgeleid uit de waarden (Cheetah 30, Monkey 8).
- **FWADV_HUN_5 "8 yards".** SpellMisc/SpellRange van Auto Shot heb ik niet gemeten.
- **FWADV_HUN_4 "10 percent faster".** Het haast-effect van quivers en ammo pouches heb ik niet gemeten. Ook niet of betere quivers meer geven, of dat je er maar één kunt dragen.
- **FHOWTO_FTRAP "10 seconds or more".** De duur van het Freezing Trap-effect heb ik niet gemeten. Ook niet dat schade de trap breekt.
- **De wapenlijst in ForeverDirection.** Polearm, staff, fist en dagger voor Hunter staan niet per skill in SkillRaceClassInfo nagekeken. Alleen maces, mail en Dual Wield zijn nagekeken.
- **Sniper Shot 1310687 op 40 en Strider Kick 1317257 op 30.** Dat het talents zijn, en op welk level, zag ik alleen in MH zelf (ForeverMacros). Er is geen onafhankelijke DB2-meting.
- **Stapelen bij Plainsrunning en Cheetah (TAU).** Plainsrunning gaat in stappen van 2% tot 60%. Dat leid ik af uit de SpellEffect-waarden 2, 5 en 60, en die heb ik niet gecontroleerd. Ik heb niet gemeten of het stapelt met Cheetah.
- **Berserking (TRO).** Niet gemeten of Berserking ook ranged attack speed geeft.
- **ForeverMainStats.** De keuze Agility + Spirit, en later Agility + Intellect, is advies. Daar is geen DB2-feit voor; ik heb het niet beoordeeld.
- **FWIW_BAGS_B.** Niet gemeten dat quivers niet in het Reagent Bag-slot passen.
- **QUEST_WANT Tame Beast vanaf 10.** Niet gemeten.

FOUT 0 / TWIJFEL 1
