# Warrior-controleronde Forever, ronde B, stuk 2 (toetsen, macro's, "Doe dit nu", buffs)

Datum: 12 dec 2026. Onafhankelijk gedaan: geen andere WARRIOR_CONTROLERONDE-rapporten gelezen. Niets aan de code veranderd.

**Bronnen**
- Forever DB2, build **1.60.1.71346**, via de voordeur (`tools/_probe.py`, gamedata, `--game forever`). Bij elke meting gecontroleerd dat de regel `job:` van mij was.
  Gebruikte tabellen: SpellShapeshift, SpellLevels, SpellMisc, SpellDuration, SpellRange, SpellEffect, SpellCooldowns,
  SpellPower, SpellAuraOptions, SpellMechanic, Spell (Description_lang).
- Trainer-levels: `Modules/ForeverTrainerData.lua` (Warrior-deel, r. 1309-1398).
- Code: `Modules/ForeverMacros.lua`, `Modules/ForeverBlock_Warrior.lua`, `Modules/ForeverHowToPlay.lua`, `Modules/ForeverBuffs.lua`, `Locales/enUS.lua`.

**Telling: FOUT 0, TWIJFEL 5**

Uitleg stance-masker (SpellShapeshift.ShapeshiftMask_0): 65536 = Battle Stance, 131072 = Defensive Stance,
262144 = Berserker Stance, 196608 = Battle + Defensive, 327680 = Battle + Berserker. Dat de bits zo bij de stances horen
is AFGELEID (bit = form-id min 1; forms 17/18/19). Het klopt met alle bekende gevallen (Overpower alleen Battle, Revenge
alleen Defensive, Whirlwind alleen Berserker).

## FOUT

Geen gevonden.

## TWIJFEL

### T1. Charge-macro haalt een tank met Vanguard onnodig uit Defensive Stance
- **Waar:** `Modules/ForeverMacros.lua` r. 402-403 (Warrior-rij `charge`); tekst `Locales/enUS.lua` r. 6098 (`FMAC_C_WARRIOR_CHARGE`).
- **Oude code:** `/cast [nocombat,stance:1] {100}; [combat,stance:3] {20252}; [nocombat] {2457}; {2458}`
  Tekst: "Charge out of combat, Intercept in combat (from level 30); switches to the right stance first if needed."
- **Waarom:**
  - GEMETEN (DB2 Spell 1310317, Description_lang): "Your Charge ability is now usable while in Defensive Stance." (talent Vanguard).
  - GEMETEN (SpellShapeshift 100 = 65536): zonder Vanguard werkt Charge alleen in Battle Stance.
  - AFGELEID: buiten gevecht in Defensive Stance kiest de macro altijd `[nocombat] {2457}` = Battle Stance. Ook als je Vanguard hebt. De tank verliest dan zijn stance (wat een stance-wissel met Rage doet heb ik niet gemeten). Het blok zelf zet Charge in Defensive wel op R (`ForeverBlock_Warrior.lua` r. 44 en 82), dus macro en blok doen hier iets anders.
- **Voorstel:** Laten meten of een macro-conditie voor "talent gekend" in de Forever-client werkt. Zo ja: een tak `[nocombat,stance:2,<Vanguard bekend>] {100}` vóór de Battle Stance-tak. Zo nee: in de tekst één zin: "With the Vanguard talent, use Charge on R instead; this key still switches to Battle Stance."

### T2. Taunt-macro: Shift (Mocking Blow) werkt pas vanaf level 16, de rij staat er vanaf 10
- **Waar:** `Modules/ForeverMacros.lua` r. 393-395 (rij `taunt`, need=355, level=10); tekst `Locales/enUS.lua` r. 6094.
- **Oude tekst:** "Taunts the enemy under your mouse, else your target; Shift = Mocking Blow. Swaps stance first if needed."
- **Waarom:**
  - GEMETEN (SpellLevels): Taunt 355 = level 10, Mocking Blow 694 = level 16.
  - GEMETEN (SpellShapeshift): 694 alleen Battle Stance, 355 alleen Defensive Stance.
  - AFGELEID: van level 10 tot 15 doet Shift in Battle Stance niets (onbekende spell). Buiten Battle Stance wisselt Shift naar Battle Stance, voor een spell die je nog niet hebt.
- **Voorstel:** Klein. Of in de tekst "Shift = Mocking Blow (from level 16)". Of de Shift-tak alleen invullen als 694 bekend is (zoals `TopKnown` al per id kijkt).

### T3. Interrupt-macro: in Berserker Stance van level 30 tot 37 een dode knop
- **Waar:** `Modules/ForeverMacros.lua` r. 398-399 (rij `shieldbash`); tekst `Locales/enUS.lua` r. 6096.
- **Oude code:** `/cast [stance:3,@focus,harm,nodead][stance:3] {6552}; [@focus,harm,nodead][] {72}`
- **Waarom:**
  - GEMETEN (SpellLevels): Berserker Stance 2458 = level 30, Pummel 6552 = level 38, Shield Bash 72 = level 12.
  - GEMETEN (SpellShapeshift): 72 = Battle + Defensive (196608), 6552 = alleen Berserker (262144).
  - AFGELEID: in Berserker Stance (vanaf 30) probeert de knop Pummel, die je pas op 38 hebt. Shield Bash kan daar niet. Acht levels lang doet de knop in die stance dus niets.
- **Voorstel:** Klein. In de tekst: "or Pummel in Berserker Stance (from level 38)".

### T4. Berserker Rage-regel: "hits give you extra Rage" is dubbelzinnig
- **Waar:** `Locales/enUS.lua` r. 9147 (`FHOWTO_EARLY_BRAGE_FMT`); gebruikt in `Modules/ForeverHowToPlay.lua` r. 2963.
- **Oude tekst:** "...for 10 seconds you cannot be feared, sapped or incapacitated, and hits give you extra Rage."
- **Waarom:**
  - GEMETEN (Spell 18499, Description_lang): "...generating extra rage when taking damage."
  - AFGELEID: een speler leest "hits" als zijn eigen klappen. Het gaat om klappen die je krijgt.
  - De rest klopt, zie "Nagekeken en OK".
- **Voorstel:** "...and hits you take give you extra Rage."

### T5. Death Wish-macro noemt niet dat Bloodrage health kost
- **Waar:** `Modules/ForeverMacros.lua` SPEC_MACROS Warrior r. 638-658 (rij `deathwish`); tekst `Locales/enUS.lua` r. 6001.
- **Oude tekst:** "Burst: Bloodrage, Death Wish and your lower trinket (slot 14) in one press."
- **Waarom:**
  - GEMETEN (SpellPower 2687): PowerType -2 (health), PowerCostPct 20. Bloodrage kost dus 20% health.
  - GEMETEN (Spell 12328): Death Wish "increases all damage you take".
  - AFGELEID: één druk kost health én je krijgt meer schade. De Reckless Swings-regel zegt dat er wel bij ("it costs health"). Hier niet.
- **Voorstel:** "Burst: Bloodrage (costs some health), Death Wish and your lower trinket (slot 14) in one press."

## Nagekeken en OK

**Macro's (`ForeverMacros.lua`, CLASS r. 392-403, SPEC r. 638-658), stance-condities tegen SpellShapeshift (GEMETEN):**
- Overpower `[stance:1] {7384}; {2457}`: 7384 alleen Battle. OK. Level 12 GEMETEN (SpellLevels).
- Execute `[stance:2] {2457}; {5308}`: 5308 = Battle + Berserker. OK, tekst r. 6097 klopt.
- Taunt/Mocking Blow: stance-takken kloppen (355 Defensive, 694 Battle).
- Interrupt: Shield Bash Battle + Defensive, Pummel Berserker. Stance-takken kloppen.
- Charge/Intercept: 100 Battle, 20252 Berserker. "from level 30" GEMETEN (SpellLevels 20252 = 30, 2458 = 30).
- Sweeping `[nostance:1] {2457}`: 12292 alleen Battle. Twee keer drukken nodig, de tekst zegt dat. "next attacks also hit a nearby enemy": GEMETEN 12292 ("next $n melee attacks", ProcCharges 5).
- Whirlwind `[nostance:3] {2458}`: 1680 alleen Berserker. OK.
- Shield Wall `[nostance:2] {71}`: 871 alleen Defensive. Shift Last Stand: 12975 heeft geen GCD (StartRecoveryTime 0), dus samen in één druk werkt. GEMETEN.
- Revenge + Shift Shield Block: 2565 heeft geen GCD (StartRecoveryTime 0), dus "also" klopt. 6572 alleen Defensive. GEMETEN.
- Bloodthirst + Shift Heroic Strike: 23881 heeft GCD 1500. Heroic Strike 78 heeft geen SpellCooldowns-rij (andere ids in dezelfde run wel) en geen stance-eis (SpellShapeshift: geen rij, positieve controle 7384 wel). Off-GCD is AFGELEID.
- Death Wish-macro: Bloodrage 2687 geen GCD, Death Wish 12328 GCD 1500, dus beide in één druk. GEMETEN.
- Shield Slam-reeks (Shield Slam, dan Revenge, dan Sunder): 23922, 6572 en 7386 hebben alle drie GCD 1500. De eerste die lukt blokkeert de rest. Tekst klopt (AFGELEID uit GEMETEN GCD).
- Mortal Strike "cuts the enemy's healing": GEMETEN (Spell 12294). Shift Hamstring: 1715 = Battle + Berserker. OK.
- Spearing Strike "extra damage to giants, dragonkin and mounted enemies", "in Battle Stance": GEMETEN (Spell 1310222, SpellShapeshift 65536).

**Blok (`ForeverBlock_Warrior.lua`, helemaal):**
- Alle stance-toewijzingen (4x3 en 12-knops) kloppen met SpellShapeshift: Overpower/Revenge/Whirlwind op 2; Execute alleen Battle en Berserker; Thunder Clap en Rend Battle + Defensive; Shield Block, Shield Wall, Disarm, Taunt alleen Defensive; Retaliation, Sweeping, Mocking Blow, Spearing Strike alleen Battle; Pummel, Intercept, Recklessness, Berserker Rage alleen Berserker; Hamstring Battle + Berserker. GEMETEN.
- "Every 'all' spell works in every stance": geen SpellShapeshift-rij voor 1160, 5246, 1161, 12323, 402927, 845, 6673, 78, 1240193, 12809, 1329555 (positieve controle 7384 in dezelfde run wel), en eerder ook niet voor 12294, 23881, 23922, 1464, 12328, 2687, 12975, 7386. GEMETEN.
- R = Charge in Defensive Stance alleen met Vanguard: GEMETEN (Spell 1310317). Het commentaar klopt.

**"Doe dit nu" (`ForeverHowToPlay.lua` r. 2579-2592 en 2944-2967):**
- AOE_ORDER: alle spells in elke stance-rij werken in die stance (GEMETEN, zie boven).
- Situ-regels: alle `form`/`noform` kloppen met SpellShapeshift. Shield Bash alleen voor de tank (`form = "defensive"`) is een keuze: de Arms-tekst (r. 622) zegt zelf dat Shield Bash een schild nodig heeft. Fury speelt tot Whirlwind als Arms (`playAs`, r. 624 en 5358).
- Getallen in de FHOWTO-teksten, allemaal GEMETEN (SpellMisc + SpellDuration, SpellRange, SpellEffect, SpellCooldowns):
  - Retaliation 15 s (20230, duur-index 8 = 15000).
  - Berserker Rage 10 s (18499, index 1); immuun voor fleeing/incapacitated/sapped (SpellEffect aura 77, mechanic 5/14/30; SpellMechanic).
  - Recklessness 15 s, +100% crit (aura 290), +20% damage taken (aura 87), cooldown 30 min (1800000).
  - Disarm 10 s, alleen Defensive.
  - Challenging Shout 6 s.
  - Mocking Blow 6 s, alleen Battle.
  - Intercept 8 tot 25 yards (SpellRange 95), stun 3 s (20253, index 27).
  - Intimidating Shout 8 s ("a few seconds").
  - Reckless Swings kost health: GEMETEN (SpellPower 1329555: PowerType -2, 25%).
- Retaliation "every enemy that hits you from the front": in DB2 maximaal 30 tegenaanvallen (SpellAuraOptions ProcCharges 30) en niet van achteren. Dat is goed genoeg voor deze regel.

**Buffs (`ForeverBuffs.lua`):** geen Warrior-rijen. Alleen r. 18: Battle Shout is met opzet weggelaten. Geen fout.

## Niet nagekeken

- Talentlevels uit TraitCond (Forever) voor de spec-rijen: Spearing Strike 25, Sweeping Strikes 30, Death Wish 30, Mortal Strike/Bloodthirst/Shield Slam 40. Ik heb alleen gezien dat de code-commentaar de "+10" AFGELEID noemt.
- Waar Intercept 20252 geleerd wordt: in `ForeverTrainerData.lua` staat alleen rank 20616 (level 42, vereist 20252).
- "Not on beasts" bij Disarm: niet gemeten.
- Execute "below 20% health": niet nagemeten in DB2.
- Of een macro-conditie voor een bekend talent (voor T1) in de Forever-client werkt: niet getest.
- Niets in de client getest; alles komt uit DB2 en het lezen van de code.
