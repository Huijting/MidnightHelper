# Warrior-controleronde Forever, ronde A, stuk 1 (12 dec 2026)

Wat is nagekeken: `Modules/ForeverHowToPlay.lua` regel 254-293 (Warrior class-blok), regel 575-647 (rol-blok Arms, Fury, Protection) en regel 1158-1163 ("Level and tank as a Warrior").

Bronnen:
- Forever DB2, build **1.60.1.71346**, via de voordeur (`run gamedata db2 ... --game forever`). Tabellen: SpellEquippedItems, SpellMisc, SpellDuration, TraitDefinition, TraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, GroupFinderActivity.
- Wowhead Forever-tooltips (`run gamedata spell <id> --game forever`, nether.wowhead.com/forever/tooltip), opgehaald 12 dec 2026.
- Trainer-levels: `Modules/ForeverTrainerData.lua`.
- Dungeon-levels ook in `Modules/ForeverDungeons.lua` regel 59-67 (zelfde bron: GroupFinderActivity).

**Telling: FOUT 1, TWIJFEL 3**

## FOUT

### FOUT 1. Dungeon-levels van Wailing Caverns en Deadmines kloppen niet
- **Waar:** `Modules/ForeverHowToPlay.lua:1160`
- **Oude tekst:** "Ragefire Chasm (Horde) from level 13, the Hall of Thanes (Alliance) from about 13, the Deadmines from 16, Wailing Caverns from 17."
- **Waarom:**
  - GEMETEN (GroupFinderActivity, build 1.60.1.71346): Wailing Caverns (id 796) MinLevel **15**. Deadmines (id 799) MinLevel **17**. Ragefire Chasm (id 798) MinLevel 13. Hall of Thanes (id 1984) MinLevel 13.
  - GEMETEN: `Modules/ForeverDungeons.lua` regel 59-67 zegt hetzelfde (WC 15, DM 17, RFC 13, Thanes 13).
  - De tekst draait WC en DM om en noemt allebei het verkeerde level. Ook "about 13" bij Thanes is niet nodig: het is precies 13.
- **Voorstel:** "Ragefire Chasm (Horde) from level 13, the Hall of Thanes (Alliance) from 13, Wailing Caverns from 15, the Deadmines from 17."

## TWIJFEL

### TWIJFEL 1. Bloodrage kost 20% van je *base* health, niet "een vijfde van je health"
- **Waar:** `Modules/ForeverHowToPlay.lua:273`
- **Oude tekst:** "It costs about a fifth of your health."
- **Waarom:**
  - GEMETEN (Wowhead Forever-tooltip Bloodrage 2687, 12 dec 2026): kost "20% of base health". Cooldown 1 min (klopt). Level 10 (klopt).
  - AFGELEID: base health is je health zonder de Stamina van je gear. Met gear is het dus minder dan een vijfde van je volle health. "About a fifth" is niet fout, maar wel net verkeerd uitgelegd.
- **Voorstel:** "It costs 20% of your base health (less than a fifth once your gear adds Stamina)."

### TWIJFEL 2. Spearing Strike doet ook iets tegen vijanden op een mount
- **Waar:** `Modules/ForeverHowToPlay.lua:614`
- **Oude tekst:** "Spearing Strike (**F3**, a talent) at 25: an extra hard hit on Giants and Dragonkin."
- **Waarom:**
  - GEMETEN (Wowhead Forever-tooltip Spearing Strike 1310222, 12 dec 2026): alleen in Battle Stance. Extra schade tegen Giants, Dragonkin **en mounted targets**. Die laatste worden van hun mount gehaald (dismount).
  - GEMETEN: talent-tier groep 11647 vraagt 15 punten. AFGELEID: 15 punten = level 25. Het level in de tekst klopt dus.
  - De tekst is niet fout, maar mist een deel. Ook "Battle Stance only" ontbreekt.
- **Voorstel:** "Spearing Strike (**F3**, a talent, Battle Stance only) at 25: an extra hard hit on Giants, Dragonkin and mounted enemies (it knocks them off their mount)."

### TWIJFEL 3. "Expertise" bestaat misschien niet in Forever
- **Waar:** `Modules/ForeverHowToPlay.lua:1163`
- **Oude tekst:** "For threat: hit and expertise."
- **Waarom:**
  - NIET GEMETEN. Ik heb niet nagekeken of de stat Expertise in Forever bestaat.
  - AFGELEID (uit kennis van het oude spel): in Classic 1.12 bestond Expertise nog niet; die kwam pas met The Burning Crusade. Forever is op Classic gebouwd, dus het kan zijn dat de stat er niet is. Dit is geen bewijs.
  - Ronde B: kijk in de Forever DB2 of er gear met Expertise bestaat (bijvoorbeeld ItemSparse/ItemBonus stat-type voor expertise), of zoek een Forever-guide van na 18 aug 2026.
- **Voorstel (alleen als Expertise niet bestaat):** "For threat: Hit, so your attacks do not miss."

## Nagekeken en OK

Alles hieronder is GEMETEN (tooltip 12 dec 2026 of DB2 1.60.1.71346), tenzij er AFGELEID staat.

**Class-blok (regel 254-293):**
- Tactical Mastery 1310185: level 14, houdt 10 Rage (25 met Improved Tactical Mastery).
- Heroic Strike 78: 15 Rage, op je volgende melee-slag.
- Charge 100: 8-25 yd, alleen Battle Stance, "Cannot be used in combat", geeft 9 Rage, cooldown 15 sec, level 4.
- Rend 772: Battle en Defensive Stance, level 4.
- Thunder Clap: level 6, cooldown 6 sec, raakt 4 vijanden, Battle en Defensive Stance.
- Hamstring: level 8, 15 sec, Battle en Berserker Stance.
- Bloodrage 2687: level 10, cooldown 1 min (zie TWIJFEL 1 voor de kosten).
- Taunt 355: cooldown 8 sec, alleen Defensive Stance. Houdt 3 sec: SpellMisc DurationIndex 27 → SpellDuration 3000 ms. Positieve controle: Demo Shout index 22 = 45000 ms.
- Sunder Armor 7386: tot 5 keer, level 10. Defensive Stance 71: level 10.
- Overpower 7384: Battle Stance, na een dodge, level 12.
- Shield Bash 72: Battle en Defensive Stance, interrupt, level 12.
- Revenge 6572: Defensive Stance, level 14.
- Demoralizing Shout 1160: 45 sec, 10 yd, level 14.
- Mocking Blow 694: Battle Stance, level 16. Shield Block 2565: Defensive Stance, level 16.
- Disarm 676: Defensive Stance, level 18.
- Level 20: Cleave, Dual Wield 674, Retaliation 20230, Slam 1240193, Victory Rush 402927 (trainerdata).
- Victory Rush 402927: cooldown 30 sec, heelt 10% van je max health, alleen binnen 20 sec nadat je een "non-trivial enemy" doodde. "Heelt zichzelf alleen met Victory Rush (20)" klopt dus.
- Slam 1240193: 1,5 sec cast, cooldown 15 sec.
- Retaliation 20230: Battle Stance, cooldown 15 min. Shield Wall 871: Defensive Stance, cooldown 15 min, level 28.
- Intimidating Shout 22, Execute 24, Challenging Shout 26 (trainerdata).
- Execute 5308: Battle en Berserker Stance, als het doel op 20% of minder staat.
- Berserker Stance 2458, Intercept 20252, Berserker Rage 18499: level 30, alle drie Berserker Stance.
- Whirlwind 1680: Berserker Stance, 4 vijanden, level 36. Pummel 6552: Berserker Stance, level 38.
- Plate Mail 750: level 40. Recklessness 1719: Berserker Stance, level 50.
- De vier Shield-spells hebben een schild nodig: Shield Bash 72, Shield Wall 871, Shield Block 2565, Shield Slam 23922 hebben in SpellEquippedItems EquippedItemClass 4 met subclass-mask 64. AFGELEID: mask 64 = Shield. Positieve controle: Heroic Strike 78 en Concussion Blow 12809 hebben class 2 (wapen).

**Rol-blok (regel 575-647):**
- Talent-levels. GEMETEN: tiers in de boom (TraitCond, TraitTree 1117): Last Stand en Piercing Howl 10 punten; Spearing Strike, Vanguard en Reckless Swings 15; Sweeping Strikes, Bloodthrill en Concussion Blow 20; Improved Slam en Bastion 25; Mortal Strike en Shield Slam 30. AFGELEID: 10 → level 20, 15 → 25, 20 → 30, 25 → 35, 30 → 40. Dat past bij de GEMETEN "Requires level" in de tooltips: Piercing Howl 20, Sweeping 30, Concussion 30, Mortal Strike/Bloodthirst/Shield Slam 40. Alle talent-levels in de tekst kloppen.
- Protection: Vanguard 1310317 (Charge in Defensive Stance) op 25. Last Stand 12975: 30% max health voor 20 sec. Concussion Blow 12809: 5 sec stun, op 30. Bastion 16538: +10% schade met een schild, op 35. Shield Slam 23922: op 40. Ranks op 54/58 (trainerdata: Shield Slam, Revenge 54; Sunder 11597, Thunder Clap 11581 op 58).
- Arms: Sweeping Strikes 12292: alleen Battle Stance, 5 aanvallen, op 30. Improved Slam 12862: op 35, cast −0,5 sec, cooldown −5 sec, onderbreekt je melee-slag niet meer. Mortal Strike 12294: 30 Rage, 50% minder healing voor 10 sec, op 40. Bloodthrill 1289682: 15% kans met Rend.
- Fury: Dual Wield 20 (trainerdata). Reckless Swings 1329555: kost "25% of base health", dus kost health (klopt), op 25. Piercing Howl 12323: alle vijanden binnen 10 yd Dazed, 50% trager, op 20. Death Wish 12328: 30 sec, +5% schade ontvangen. Bloodthirst 23881: heelt NIET, geeft +10% loopsnelheid, op 40. Whirlwind alleen in Berserker Stance; Rend en Thunder Clap werken daar niet (Rend: Battle/Defensive; Thunder Clap: Battle/Defensive).

**Tank-blok (regel 1158-1163):**
- RFC 13, Hall of Thanes 13 (zie FOUT 1 voor WC en DM).
- Revenge 14, Shield Block 16, Shield Slam 40 (talent), Plate Mail 40.
- "Defensive Stance makes a lot more threat": GEMETEN Defensive Stance 71 = +80% threat (met Defiance 7376: 107%). AFGELEID (kennis): in het oude spel was dat 30%.

## Niet nagekeken

- Rage-mechaniek (regel 257) en of een Heroic Strike-slag geen Rage geeft (regel 266).
- De quest "The Affray" voor Berserker Stance.
- Of de class-quest op 10 echt Defensive Stance, Taunt en Sunder Armor geeft. AFGELEID: ze staan niet in de trainerdata en hun tooltips zeggen level 10.
- Death Wish: welke tier (level 30) en of Bloodthirst echt Death Wish vereist. Wel GEMETEN: TraitDefinition 135458 (Death Wish), 135461 (Bloodthirst), positieve controle 135472 (Mortal Strike); TraitNodeEntry 130657, 130660, 130671 (alle drie MaxRanks 1). De node-groep, TraitCond en TraitEdge heb ik niet meer gelezen.
- Of Retaliation en Shield Wall een gedeelde cooldown hebben (SpellCategories). De tekst zegt "each with its own 15-minute cooldown"; de 15 min zelf is GEMETEN.
- Dual Spec vanaf 40 (regel 1162).
- Expertise (zie TWIJFEL 3).
- "A perk can bring them up to 5 levels sooner" (regel 614).
- Meningen uit guides: welke spec het snelst levelt, stat-volgorde, Defense 440, advies over Demo Shout en Slam-timing.
- Shoot/Throw en de toetsen (keybinds).
- Rank-curves: geen enkele bewering in deze regels hangt af van een getal per talentpunt, dus niet nodig.
