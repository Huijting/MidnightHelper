# Paladin controleronde A, deel 1 (Forever 1-60) - 12 dec 2026

Bestand: `Modules/ForeverHowToPlay.lua`. Ik heb drie stukken nagekeken: het class-blok (regels 129-168), de rollen Holy, Protection en Retribution (regels 1064-1137) en het plan "Level as Retribution, tank as Protection" (regels 1152-1157).

## Bronnen

- wago DB2, Forever build 1.60.1.71346, gemeten op 12 dec 2026 via de voordeur (`tools/_probe.py`). Tabellen: TraitCond, TraitNodeGroupXTraitCond, TraitNodeGroupXTraitNode, TraitNodeXTraitNodeEntry, TraitNodeEntry, TraitDefinition, SpellName, TraitEdge, LFGDungeons en SpellCategories.
- Wowhead Forever-tooltips (nether.wowhead.com/forever/tooltip), opgehaald op 12 dec 2026.
- Code in MH zelf: `ForeverTrainerData.lua`, `ForeverTalentNext.lua`, `ForeverClassQuests.lua` en `ForeverDungeons.lua`.
- Rekenregel talentlevel: TraitCond SpentAmountRequired + 10. Nodes zonder poort = level 10.

Telling: FOUT 0, TWIJFEL 2

## Punt 1 - TWIJFEL: Hall of Thanes "for the Alliance"

- **Waar:** `Modules/ForeverHowToPlay.lua:1154`
- **Oude tekst:** "Ragefire Chasm for the Horde (from level 13), the Hall of Thanes for the Alliance (about 13): ..."
- **Waarom:**
  - De Hall of Thanes is open voor beide facties. In LFGDungeons heeft ID 3273 Faction -1 en conditie 0. **GEMETEN** (DB2 Forever, 12 dec 2026).
  - Ragefire Chasm is wel alleen voor de Horde. MH meet dat zelf al in `ForeverDungeons.lua:59-63` (conditie 923, side-locked; gemeten 17 nov 2026). **GEMETEN**, door MH op 17 nov. Ik heb dat vandaag niet opnieuw gemeten.
  - De Hall of Thanes ligt in een Alliance-stad (`cityOf = "Alliance"` in `ForeverDungeons.lua:64`). Blizzard schreef op 20 okt 2026: "Horde groups will need to brave the journey into Alliance territory". Dat staat als citaat in die code-comment. Ik heb de blogpost zelf niet geopend.
  - Het minimumlevel 13 staat in `ForeverDungeons.lua:64` (`min = 13`). Dus "about 13" mag gewoon "from level 13" worden. **AFGELEID** uit MH's eigen data.
  - Gevolg: een Horde-Paladin denkt nu dat hij alleen Ragefire heeft. Hij mag de Hall of Thanes ook doen, maar moet dan naar Alliance-gebied reizen.
- **Voorstel (Engels):** "Ragefire Chasm (Horde only, from level 13) or the Hall of Thanes (from level 13; open to both factions, but its entrance is in an Alliance city): Righteous Fury and Seal of Fury both come at 10."

## Punt 2 - TWIJFEL: Holy Light "from the start" klopt niet voor Undead

- **Waar:** `Modules/ForeverHowToPlay.lua:1066` (Holy-blok)
- **Oude tekst:** "From level 1: Holy Light is there from the start."
- **Waarom:**
  - In het class-blok (regel 143) staat zelf dat Undead Paladins Holy Light krijgen uit de quest "Rediscovering the Light" op level 2. De twee regels spreken elkaar dus tegen.
  - Quest 90902 heet "Rediscovering the Light". **GEMETEN** (Wowhead Forever, 12 dec 2026).
  - Dat de spell komt als je de quest aanneemt, staat in `ForeverClassQuests.lua:1423-1427` met het label AFGELEID. Ik neem het over als **AFGELEID**.
- **Voorstel (Engels):** "From level 1: Holy Light is there from the start (Undead Paladins get it at level 2 from the quest "Rediscovering the Light")."

## Klopt

Alles hieronder is **GEMETEN**, tenzij er iets anders staat.

**Talentlevels.** Ik heb de poort-keten gevolgd: TraitCond -> TraitNodeGroupXTraitCond -> TraitNodeGroupXTraitNode -> namen. Alle talentlevels in de tekst kloppen:
- **Holy:** Spiritual Focus 10, Reverence en Healing Light 15, Divine Favor en Illumination 20, Oath of Light en Infusion of Light 25, Holy Shock 30, Holy Power 35, Light's Vigil 40.
- **Protection:** Redoubt 10; Precision, Guardian's Favor en Sacred Duty 15; Templar's Bulwark en Shield Specialization 20; Swift Judgement en Improved Righteous Fury 25; Holy Shield en Reckoning 30; Iron Creed 35; Shieldsworn 40.
- **Retribution:** Benediction en Deflection 10; Improved Judgement, Conviction en Sanctified Judgement 15; Seal of Command en Pursuit of Justice 20; Sacred Arbiter en Two-Handed Weapon Specialization 25; Repentance en Vengeance 30; Champion of the Light 35; Unsealed Wrath 40.

**Voorgangers.** Alle 7 "you need X first"-regels kloppen met TraitEdge. Een voorbeeld: Shieldsworn heeft Holy Shield nodig.

**Tooltips.** Deze kloppen met de tekst:
- Holy Shield, Templar's Bulwark, Swift Judgement, Repentance en Vengeance.
- Divine Favor, Light's Vigil, Oath of Light, Holy Shock en Infusion of Light.
- Righteous Fury (30 minuten).
- Consecration ("only the first 4").
- Seal of Command: dubbele Judgement-schade op een gestunde vijand.
- Pursuit of Justice: 15% bij 2/2.
- Unsealed Wrath.
- Shieldsworn: Holy Strike elke 6 seconden. De losse waarden (10 s, min 4 s) zijn GEMETEN. De som van 6 s is **AFGELEID**.

**Class-blok.** Deze kloppen met de tooltips en met `ForeverTrainerData.lua`:
- Seals, blessings en hun levels.
- Judgement (4): cooldown 10 s, bereik 10 yards.
- Divine Protection (6): 6 s, cooldown 5 minuten.
- Hammer of Justice (8): bereik 10 yards, cooldown 1 minuut.
- Lay on Hands (10): cooldown 20 minuten.
- Divine Shield (34).
- Divine Intervention (30).
- Plate Mail (40).
- Cleanse (42).
- De Greater Blessings (52/54/60).

**Nog meer tooltips, vandaag opgehaald:**
- Exorcism: level 20, alleen Undead of Demon.
- Hammer of Wrath: level 44, alleen op 20% leven of minder.
- Turn Undead: level 24, alleen Undead.
- Concentration Aura: level 22, minder kans om onderbroken te worden.
- Retribution Aura: level 16, holy schade op wie je groep slaat.
- Shadow Resistance Aura: level 28, "within 30 yards".

**Gedeelde cooldown.** Divine Protection (498) en Divine Shield (642) hebben dezelfde SpellCategories Category 37. Dat is **GEMETEN**. Dat ze daardoor één cooldown delen, is **AFGELEID**.

## Niet nagekeken

- **Paardsnelheden:** "60% faster" (Summon Warhorse, regel 160) en "100% instead of 60%" (Charger, regel 163). De tooltips tonen geen snelheid.
- **Charger en Journeyman Riding:** dat de Charger sinds 25 nov ook Journeyman Riding leert, en dat Lord Grayson Shadowbreaker en Danitha Morr het gratis leren. Dit staat alleen in een code-comment. Niet zelf gemeten.
- **Kosten Charger-keten:** "350 gold in total (150 of it is a donation)".
- **Twee-handig zwaard:** dat Archibald in Undercity Two-Handed Swords leert (regel 1157).
- **Dual Spec vanaf 40** (regel 1155).
- **Foutmelding:** de tekst "You can't do that yet" bij Judgement zonder seal.
- **Reagents:** de Symbol of Kings bij de Greater Blessings en de Symbol of Divinity bij Divine Intervention.
- **Overige resistance-auras:** alleen Shadow is gemeten. Frost (32) en Fire (36) komen uit TrainerData en zijn niet opnieuw gemeten.
- **Pursuit of Justice per rank:** de waarde per rank is niet gemeten, alleen de 15% bij 2/2.
- **Het voorbeeldrapport:** het Warrior-rapport in `docs/` heb ik niet gelezen, want ik mocht niets onder `docs/` lezen. Ik heb de opbouw uit de opdracht gebruikt.
