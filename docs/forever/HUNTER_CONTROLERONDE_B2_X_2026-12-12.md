# Hunter controleronde B2, deel X (Forever, level 1-60): 12 dec 2026

Gecontroleerd: FMAC_S/C_*HUNTER*, FHOWTO_EARLY_* over de Hunter of de pet, FDONOW_PET_*, ForeverPet.lua, het Hunter-deel van ForeverBuffs.lua en de potion op Ctrl-Z.
Bronnen:
- Forever DB2 via gamedata (`--game forever`, build 1.60.1.71346, gemeten 12 dec 2026). In de tekst heet dit "DB2".
- `Modules/ForeverTrainerData.lua`.
- Robs melding van 10 dec 2026, vastgelegd in ForeverBuffs.lua:129-131.

## FOUT

### FOUT 1: de pet-macro reanimeert een dode pet niet zonder Shift
- **Waar:**
  - Locales/enUS.lua:6108 (FMAC_C_HUNTER_PETCARE)
  - Modules/ForeverMacros.lua:416-425 (het sjabloon `petcare`)
- **Oude tekst:** "No pet: Call Pet. Dead pet or Shift: Revive Pet. Otherwise: Mend Pet (from level 12)."
- **Code:** `/cast [@pet,dead][mod:shift] {982}; [nopet] {883}; {136}`
- **Waarom het fout is:**
  - GEMETEN (Robs melding van 10 dec 2026, Hunter level 15, in ForeverBuffs.lua:129-131): in Forever verdwijnt een dode pet als unit.
  - AFGELEID: dan klopt `[@pet,dead]` nooit. `[nopet]` klopt wel, dus de macro cast Call Pet, en die faalt met "your pet is dead". De tekst belooft "Dead pet: Revive Pet", maar dat gebeurt alleen met Shift.
  - ForeverBuffs.lua:727-740 lost dit wel goed op: de knop onthoudt dat de pet dood is en kiest dan Revive Pet.
- **Advies (kies één):**
  - a) Code: is `ns.ForeverPetDeadWhy()` gezet en is de speler buiten een gevecht? Bouw de macro dan opnieuw met Revive Pet zonder modifier, net als ForeverBuffs:734. Is de pet weer terug? Zet dan het oude sjabloon terug.
  - b) Alleen de tekst aanpassen: "No pet: Call Pet. Shift: Revive Pet (use it when Call Pet says your pet is dead). Otherwise: Mend Pet (from level 12)."

## TWIJFEL

### TWIJFEL 1: "otherwise" bij Raptor Strike klopt niet met de macro
- **Waar:**
  - Locales/enUS.lua:6105 (FMAC_C_HUNTER_MELEEWEAVE)
  - ForeverMacros.lua:416-425 (`/startattack`, `/cast {1495}`, `/cast {2973}`)
- **Oude tekst:** "Melee key: Mongoose Bite when it lights up (from level 16), otherwise Raptor Strike on your next swing."
- **Waarom:**
  - GEMETEN (DB2 SpellCooldowns): Raptor Strike 2973 heeft geen GCD (StartRecoveryTime 0) en Mongoose Bite 1495 wel (1500).
  - AFGELEID: de macro probeert dus allebei in één druk. Raptor Strike komt er ook bij als Mongoose Bite gaat, niet alleen "otherwise".
- **Nieuwe zin:** "Melee key: Mongoose Bite when it lights up (from level 16), and Raptor Strike on your next swing."

### TWIJFEL 2: de "beste potion" is niet altijd de beste
- **Waar:**
  - Modules/KeyBlock.lua:774-791: neemt de eerste uit de lijst die in de tassen zit en die je op je level mag gebruiken.
  - Modules/ForeverReadyBoardData.lua:244-269: de lijst `hpot`.
- **Waarom:**
  - GEMETEN (code):
    - Restored 282011 (30% HP) staat op plek 2, en het eigen commentaar zegt "place in the list is a guess".
    - De rejuv-potions staan onder alle healing potions, ook onder Minor Healing 118 (80 HP).
  - AFGELEID (gevolg 1): een level-50-character met Major Rejuvenation 18253 (1600) en Minor Healing 118 (80) krijgt de Minor op Ctrl-Z.
  - AFGELEID (gevolg 2): 30% van de HP kan op een hoog level meer zijn dan Major (1400). Op een laag level kan het juist minder zijn.
- **Code-advies:** sorteer op de verwachte heal op dit moment. Voor procent-potions: pct × UnitHealthMax("player"). Voor de rest: het vaste getal. Of zet de rejuv-potions op hun heal-plek in de lijst en zeg in het commentaar waarom.

## OK (gemeten, geen actie)
- **Levels (ForeverTrainerData):**
  - Monkey 4, Hunter's Mark 6, Concussive 8, Raptor 14260 op 8
  - Hawk 10, Mend Pet 12 (met de eis 1515), Wing Clip 12, Mongoose 16, Multi-Shot 18
  - Cheetah 20, Disengage 20, Freezing Trap 20, Scorpid 22, Rapid Fire 26, Frost Trap 28
  - Beast 30, Feign Death 30, Explosive Trap 34, Viper 36, Volley 40
  - Aimed Shot 19434 op 20 bij de trainer (regel 248, 2100 koper). `talent=false` in ForeverMacros:690 klopt dus met de trainerdata.
  - DB2 heeft wel een Talent-rij 1345 voor 19434. AFGELEID: dat is waarschijnlijk een restje uit Classic.
- **Cooldowns (DB2 SpellCooldowns):**
  - Rapid Fire 3045: 5 min, geen GCD, duur 15 s.
  - Feign Death: 30 s cooldown, duur 6 min.
  - Deterrence: 5 min, duur 10 s.
  - Bestial Wrath: 2 min, geen GCD, duur 18 s.
  - Intimidation: 60 s. Scatter Shot: 30 s.
  - Traps: 30 s, en ze delen de cooldown.
  - Mend Pet, Revive Pet, Call Pet en de aspects: geen cooldown, wel een GCD.
- **Freezing Trap:** 10, 15 en 20 s (Effect 3355, 14308, 14309). "frozen for 10 seconds or more" (enUS:9177) klopt. De koppeling 1499 → 3355 is AFGELEID.
- **Rapid Killing:**
  - DB2 heeft spells die de cooldown van Rapid Fire korter maken: 26174 (set-bonus) en 415405 (Rapid Killing, een SoD-rune).
  - Geen tekst in dit deel noemt de cooldown van Rapid Fire. Er is dus niets fout.
  - De Bestial Wrath-macro cast Rapid Fire alleen met Shift. Dat werkt ook met een kortere cooldown.
- **Talent-levels (DB2 Talent, level = 10 + tier × 5):**
  - Deterrence 20, Counterattack 30, Scatter 30, Intimidation 30, Bestial Wrath 40.
  - Deze komen overeen met de levels in ForeverMacros.
- **Forever-spells bestaan (DB2 SpellName/Description) en passen bij de tekst:**
  - Summon Hawk 1293241: deelt de cooldown met Arcane Shot.
  - Sniper Shot 1310687.
  - Strider Kick 1317257: deelt de cooldown met Aimed Shot en Multi-Shot.
- **Disengage als hulp bij aggro:** klopt. DB2 781: "reducing threat. Disables auto-attack." Het is geen sprong.
- **ForeverPet.lua:**
  - Een pet-spell staat alleen op "nu leren" als de checks kloppen: IsPlayerSpell, het pet-level, de family en IsSpellKnown.
  - Een dode pet geeft geen regel.
  - Bij 0 vrije punten zonder iets te leren: geen regel.
  - Geen fout gevonden.
- **ForeverBuffs, het Hunter-deel:**
  - De aspect-keuze (regels 62-64) is in orde.
  - De herkenning van een dode pet (regels 140-198, drie foutmeldingen, onthouden per character) is in orde.
  - Revive Pet en Call Pet (regels 727-740) zijn in orde.

## FOUT 1 / TWIJFEL 2

## Niet kunnen nakijken
- De heal-getallen en de levels van de potions in Forever (ItemSparse niet gemeten). Ook niet of 282011 (Restored) echt 30% is.
- Het level van de talenten Summon Hawk (25), Strider Kick (30) en Sniper Shot (40). DB2 Talent gaf geen rij; leeg bewijst niets.
- Of 26174 en 415405 (kortere cooldown voor Rapid Fire) in Forever echt te krijgen zijn.
- Het slow-percentage van Frost Trap.
- Of `!` bij aspects en `[@pet,dead]` in Forever werken zoals gedacht. Dit is AFGELEID en niet in de game getest.
- Of het gebruik van een trinket (`/use 13`) een GCD heeft.
- FDONOW_SUP_AMMO_LOW (200).
