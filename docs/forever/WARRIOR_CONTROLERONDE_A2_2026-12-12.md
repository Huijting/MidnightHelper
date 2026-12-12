# Warrior-controleronde Forever, ronde A, stuk 2 (toetsen, macro's, "Doe dit nu", buffs)

Datum: 12 december 2026. Onafhankelijk gedaan: geen andere WARRIOR_CONTROLERONDE-rapporten gelezen. Niets aan de code veranderd.

Bronnen:
- Forever DB2, build **1.60.1.71346**, enUS, opgehaald via `tools/gamedata.py` (de voordeur), 12-12-2026.
  Gebruikte tabellen: SpellShapeshift, SpellLevels, Spell (Description_lang), SpellEffect, SpellPower, SpellCooldowns,
  SpellCategories/SpellMisc (GCD = StartRecoveryTime), SpellDuration, SpellRange, SpellTargetRestrictions,
  TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond.
- Code (gelezen op 12-12-2026): `Modules/ForeverBlock_Warrior.lua`, `Modules/ForeverMacros.lua`, `Locales/enUS.lua`,
  `Modules/ForeverHowToPlay.lua`, `Modules/ForeverBuffs.lua`, `Modules/ForeverSpellIds.lua`, `Modules/ForeverTalentNext.lua`,
  `Modules/ForeverTrainerData.lua`.
- Talentlevel = 10 + punten die de rij vraagt. Die +10 is AFGELEID (zoals de code zelf ook zegt, ForeverMacros.lua:636).

**Telling: FOUT 0, TWIJFEL 7**

## FOUT

Geen. Ik vond geen tekst of code die met de DB2 in strijd is.

## TWIJFEL

### T1. Arms-speler in 12x4 heeft geen toets voor Spearing Strike
- **Waar:** `Modules/ForeverBlock_Warrior.lua:68-114` (keys12). Ter vergelijking: de gewone indeling heeft hem wel, op `:54` (`["F3"] = { battle = "Spearing Strike" }`).
- **Oude code:** keys12 noemt Spearing Strike nergens. `SHIFT-C` is leeg (commentaar `:102`: "Shift-C is free").
- **Waarom:**
  - GEMETEN (bestand gelezen 12-12): in keys12 staat geen "Spearing Strike". In keys staat hij wel.
  - GEMETEN (DB2 71346):
    - Spearing Strike 1310222 is een Arms-talent. Het knooppunt is 105949 (PosX 1020, de Arms-band), met TraitCond 15 punten. Dat is level 25 (AFGELEID: 10 + 15).
    - Hij werkt alleen in Battle Stance (SpellShapeshift-masker 65536).
  - GEMETEN (ForeverHowToPlay.lua:2957): "Doe dit nu" heeft een regel voor Spearing Strike, met `form = "battle"`.
  - AFGELEID: een Arms-speler met de 12x4-indeling heeft het talent, maar krijgt er geen toets voor. Hoe die regel er dan uitziet, heb ik niet in het spel getest.
- **Voorstel:** voeg in keys12 toe: `["SHIFT-C"] = { battle = "Spearing Strike", why = "Arms talent: extra damage to giants, dragonkin and mounted enemies" }`. Of leg vast dat hij bewust ontbreekt.

### T2. Shield Bash-macro: in Berserker Stance doet hij van level 30 tot 37 niets
- **Waar:**
  - `Modules/ForeverMacros.lua:398-399` (macro `shieldbash`, level 12).
  - `Locales/enUS.lua:6096` (FMAC_C_WARRIOR_SHIELDBASH).
- **Oude code/tekst:**
  - Code: `/cast [stance:3,@focus,harm,nodead][stance:3] {6552}; [@focus,harm,nodead][] {72}`
  - Tekst: "Interrupts your focus, else your target: Shield Bash (needs a shield), or Pummel in Berserker Stance."
- **Waarom:**
  - GEMETEN (SpellLevels, 71346): Berserker Stance 2458 = level 30. Pummel 6552 = level 38.
  - AFGELEID: van level 30 tot 37 kan de speler al in Berserker Stance staan. De macro probeert dan Pummel, maar die kent hij nog niet. De knop doet dan niets.
  - De Charge-tekst noemt zo'n level wel ("from level 30", enUS:6098). Deze tekst niet.
- **Voorstel:** "...or Pummel in Berserker Stance (from level 38)."

### T3. Shift-extra in twee macro's komt pas later dan de macro zelf
- **Waar:**
  - Taunt: `Modules/ForeverMacros.lua:393-395` (level 10) en `Locales/enUS.lua:6094`. Tekst: "...; Shift = Mocking Blow."
  - Revenge: `Modules/ForeverMacros.lua:655-656` (level 14) en `Locales/enUS.lua:6004`. Tekst: "...hold Shift to also raise Shield Block (needs a shield)."
- **Waarom:**
  - GEMETEN (SpellLevels, 71346): Mocking Blow 694 = level 16. Shield Block 2565 = level 16. Taunt 355 = level 10. Revenge 6572 = level 14.
  - AFGELEID: Taunt in Battle Stance met Shift doet van level 10 tot 15 niets. Revenge met Shift geeft van level 14 tot 15 geen Shield Block. Revenge zelf werkt wel.
- **Voorstel:** "Shift = Mocking Blow (from level 16)" en "hold Shift to also raise Shield Block (from level 16, needs a shield)."

### T4. Berserker Rage: "hits give you extra Rage" is vaag
- **Waar:** `Locales/enUS.lua:9147` (FHOWTO_EARLY_BRAGE_FMT). De rij staat in `Modules/ForeverHowToPlay.lua:2963`.
- **Oude tekst:** "...for 10 seconds you cannot be feared, sapped or incapacitated, and hits give you extra Rage."
- **Waarom:**
  - GEMETEN (Spell 18499, Description_lang, 71346): de extra Rage komt "when taking damage", dus als jij geraakt wordt.
  - GEMETEN: duur 10 s. Immuun voor mechanic 5 (Fear), 14 (Incapacitate) en 30 (Sapped). Dat klopt.
  - AFGELEID: "hits" kan ook je eigen slagen betekenen. Dat is niet juist.
- **Voorstel:** "...and hits you take give you extra Rage."

### T5. Disarm: "Not on beasts" kan ik niet bewijzen
- **Waar:** `Locales/enUS.lua:9197` (FHOWTO_EARLY_DISARM_FMT). De rij staat in `Modules/ForeverHowToPlay.lua:2966`.
- **Oude tekst:** "...takes its weapon away for 10 seconds. Not on beasts. Defensive Stance only."
- **Waarom:**
  - GEMETEN (71346): 10 s klopt. "Defensive Stance only" klopt (SpellShapeshift 676 = 131072).
  - GEMETEN: de beschrijving van 676 is alleen "Disarm the enemy's weapon for $d." Daar staat niets over beesten in.
  - SpellTargetRestrictions voor 676 gaf 0 rijen. Dat was zonder positieve controle in dezelfde run, dus het bewijst niets.
  - AFGELEID: beesten hebben meestal geen wapen. De zin is dus waarschijnlijk waar, maar niet gemeten.
- **Voorstel:** laat ronde B dit met een bron nakijken. Lukt dat niet, haal dan "Not on beasts." weg. Het begin van de zin zegt al "A strong enemy with a weapon".

### T6. Retaliation: de tekst noemt geen maximum
- **Waar:** `Locales/enUS.lua:9145` (FHOWTO_EARLY_RETAL_FMT). De rij staat in `Modules/ForeverHowToPlay.lua:2961`.
- **Oude tekst:** "...for 15 seconds you hit back at every enemy that hits you from the front."
- **Waarom:**
  - GEMETEN (Spell 20230, 71346): "counterattack any enemy that strikes you in melee ... A maximum of $n attacks will cause retaliation."
  - GEMETEN: duur 15 s en "niet van achteren" kloppen.
  - AFGELEID: met veel vijanden kan het maximum vóór de 15 s op zijn. De waarde van $n heb ik niet gemeten.
- **Voorstel:** meet $n (bijvoorbeeld SpellAuraOptions.ProcCharges van 20230). Schrijf dan: "...hits you from the front, up to N times."

### T7. Mortal Strike-macro: Shift (Hamstring) doet niets in Defensive Stance
- **Waar:**
  - `Modules/ForeverMacros.lua:639-640`.
  - `Locales/enUS.lua:5997` (FMAC_S_WARRIOR_MORTALSTRIKE).
- **Oude tekst:** "Mortal Strike (cuts the enemy's healing) with auto-attack; hold Shift for Hamstring to slow instead."
- **Waarom:**
  - GEMETEN (SpellShapeshift, 71346):
    - Hamstring 1715 werkt alleen in Battle en Berserker (masker 327680).
    - Mortal Strike 12294 heeft geen rij, dus die werkt in elke stance.
  - AFGELEID: in Defensive Stance doet de Shift-druk niets. Dit is klein, want Arms staat zelden in Defensive Stance.
- **Voorstel:** "...hold Shift for Hamstring to slow instead (Battle or Berserker Stance)." Of laat het zo.

## Nagekeken en OK

- **Stances bij elke toets** (keys en keys12), bij elke situatie-regel (ForeverHowToPlay.lua:2944-2967) en bij de AoE-rijen (2579-2592). Alles GEMETEN met SpellShapeshift 71346 (22 rijen):
  - Overpower, Mocking Blow, Charge, Sweeping Strikes, Retaliation en Spearing: alleen Battle.
  - Shield Bash, Thunder Clap en Rend: Battle en Defensive.
  - Taunt, Disarm, Shield Wall, Shield Block en Revenge: alleen Defensive.
  - Whirlwind, Pummel, Recklessness, Berserker Rage, Intercept en Berserker Stance-spells: alleen Berserker.
  - Hamstring en Execute: Battle en Berserker.
- **"all"-spells zonder stance-grens.** Het kopcommentaar (`:11`) klopt. Deze spells hebben geen SpellShapeshift-rij: Heroic Strike, Mortal Strike, Bloodthirst, Shield Slam, Demoralizing Shout, Death Wish, Bloodrage, Last Stand, Sunder Armor, Victory Rush, Intimidating Shout, Challenging Shout, Piercing Howl, Cleave, Concussion Blow en Battle Shout.
  - Ook Reckless Swings 1329555 en Slam 1240193 hebben geen rij. Charge 100 stond als positieve controle in dezelfde run.
- **Macro-levels** (GEMETEN, SpellLevels):
  - Charge 4, Taunt 10, Overpower 12, Shield Bash 12, Execute 24, Revenge 14, Shield Wall 28, Whirlwind 36 (Berserker Stance 30 komt eerder).
- **Talentmacro's** (GEMETEN, TraitCond, boom 1117):
  - Mortal Strike, Bloodthirst en Shield Slam: 30 punten, dus 40.
  - Sweeping Strikes en Death Wish: 20 punten, dus 30.
  - Spearing Strike: 15 punten, dus 25.
  - Elke macro hoort bij de goede boom (PosX-band). De +10 is AFGELEID.
- **Charge-macro**: "Intercept in combat (from level 30)" klopt. GEMETEN: 20252 en 2458 zijn level 30. GEMETEN: Charge 100 zegt "Cannot be used in combat".
- **"Also"-regels in macro's**: Revenge + Shield Block, Bloodthirst + Heroic Strike, Bloodrage + Death Wish + trinket, Shield Wall + Last Stand, Shield Slam > Revenge > Sunder.
  - GEMETEN: Shield Block, Bloodrage en Last Stand hebben GCD 0 (StartRecoveryTime). Heroic Strike heeft geen GCD-rij (het is een "volgende slag"-spell).
  - AFGELEID: deze regels werken dus in één druk.
- **Twee keer drukken (twopress)**:
  - GEMETEN: Battle, Defensive en Berserker Stance hebben GCD 0.
  - AFGELEID: de waarschuwing klopt toch. Een `/cast ...; ...`-regel doet één ding per druk. Bij losse regels moet de stance eerst echt gewisseld zijn. Niet in het spel getest.
- **Teksten met getallen** (alle GEMETEN, 71346):
  - Recklessness: 15 s, crit +100, 20% meer schade, Fear-immuun, cooldown 30 min.
  - Intercept: 8-25 m (range 95), stun 3 s (20253).
  - Mocking Blow: 6 s, alleen Battle.
  - Challenging Shout: 6 s.
  - Berserker Rage: 10 s.
  - Disarm: 10 s.
  - Retaliation: 15 s, niet van achteren.
  - Execute: 20%.
- **Andere teksten** (alle GEMETEN, 71346):
  - Spearing Strike geeft extra schade tegen Giants, Dragonkin en mounted (Description 1310222).
  - Reckless Swings kost leven (25%, PowerType -2) en geeft Rage (1329554).
  - Victory Rush is na een kill (402927).
  - Mortal Strike verlaagt heling.
  - Sweeping Strikes raakt een extra doel.
- **Shield Bash staat bij "Doe dit nu" alleen in Defensive** (`ForeverHowToPlay.lua:2951`), hoewel 72 ook in Battle werkt.
  - Het commentaar op `:2942` noemt "72 Battle+Defensive". Dit is dus bewust gekozen.
  - AFGELEID: Arms speelt in Battle Stance meestal met een tweehandig wapen, zonder schild. Ik tel dit niet als punt.
- **ForeverBuffs.lua:18** laat Battle Shout bewust weg, "costs rage". GEMETEN: 6673 kost 10 Rage. Klopt.

## Niet nagekeken

- bonusbar 1/2/3 = Battle/Defensive/Berserker (SpellShapeshiftForm.BonusActionBar). Het kopcommentaar noemt build 70790. In 71346 heb ik dit niet opnieuw gemeten.
- Hoe `need` werkt in de AoE-rijen (ForeverHowToPlay.lua:2579-2592). De stances daar heb ik wel nagekeken.
- De $n-waarden en CurvePoints: het maximum van Retaliation, het aantal slagen van Sweeping Strikes en van Reckless Swings.
- Of Disarm echt niet op beesten werkt (zie T5).
- Of Berserker Stance en Intercept van de trainer komen of uit een class quest. Voor de stances heb ik ForeverTrainerData niet apart nagekeken.
- De getallen van Demoralizing Shout, Thunder Clap, Cleave en Victory Rush.
- Niets is in het spel getest.
