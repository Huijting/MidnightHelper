# Warlock controleronde B, deel 1 (12 dec 2026)

Wat: de Warlock-teksten voor Forever (level 1-60) in `Modules/ForeverHowToPlay.lua`.
- Class-blok: regels 429-477.
- Rol-blok: regels 990-1062 (Affliction, Demonology, Destruction).

Ik heb alleen gelezen en gemeten. Ik heb geen code veranderd.
Ik heb geen andere WARLOCK_CONTROLERONDE-rapporten gelezen.

## Bronnen

1. **Forever DB2** via `tools/gamedata.py` (wago.tools), build **1.60.1.71346**, enUS, gelezen op 12 dec 2026.
   Tabellen: SpellName, Spell, SpellEffect, SpellMisc, SpellDuration, SpellCastTimes, SpellCooldowns,
   SpellReagents, SpellLevels, ItemSparse, TraitDefinition, TraitNodeEntry, TraitDefinitionEffectPoints, CurvePoint.
   (De code noemt build 1.60.1.70938. Ik heb de nieuwere gemeten.)
2. **Wowhead Forever tooltips** (`nether.wowhead.com/forever/tooltip`) via `gamedata.py`, 12 dec 2026.
   Spells 1122, 1098, 1225228, 426316, 17810, 18094, 17804, 1293695, 425464, 440870, 6307, 19244, 7812, 17767,
   7809, 17735, 3716, 20707, 18540.
   Let op: één van die probe-uitvoeren had een `job:`-regel die niet van mij was (iemand anders gebruikte dezelfde
   scratchpad tegelijk). De gegevens zelf komen wel uit het hulpmiddel. Ik heb de belangrijke punten daaruit
   (Inferno, Subjugate Demon, Bane of Havoc, Shadow and Flame) daarna met mijn eigen probe opnieuw gehaald.
3. **MH-bestanden** (eigen data, geen onafhankelijke bron):
   `Modules/ForeverTrainerData.lua` (uit WhatsTraining, Forever-data) en `Modules/ForeverClassQuests.lua`.

## Telling: FOUT 1, TWIJFEL 4

---

### 1. FOUT: Curse of Tongues staat bij level 20, maar komt op 26

**Waar:** `Modules/ForeverHowToPlay.lua:461`

**Oude tekst:**
> 20: Ritual of Summoning brings a group member to you: ... Curse of Tongues is rarely used. Neither is on the block: put them on your own bar.

**Waarom:**
- GEMETEN: DB2 SpellLevels, spell 1714 Curse of Tongues: SpellLevel = **26** (Forever 1.60.1.71346, 12 dec 2026).
- GEMETEN: `ForeverTrainerData.lua:1199`: `{ l = 26, id = 1714, n = "Curse of Tongues" }`. Rang 2 (11719) is 50 (regel 1267).
- AFGELEID: een speler zoekt hem op 20 bij de trainer en vindt hem niet.

**Voorstel (regel 461):**
> - 20: Ritual of Summoning brings a group member to you: you and 2 helpers click the portal, out of a fight, and it costs 1 Soul Shard. In Forever the meeting stones summon nobody, so in a group you will often be asked for it. It is not on the block: put it on your own bar.

En in regel 467, na Detect Invisibility (26):
> 26: Curse of Tongues makes an enemy cast more slowly; it is rarely used.

---

### 2. TWIJFEL: er staat niet waar je Inferno krijgt

**Waar:** `Modules/ForeverHowToPlay.lua:440`, ook 466, 1011, 1034, 1056

**Oude tekst (440):**
> - **Inferno** (50) is on **F3**. Each cast needs an Infernal Stone. Cooldown 1 hour.

**Waarom:**
- GEMETEN: DB2 SpellLevels 1122 Inferno: SpellLevel 50. Dat klopt.
- GEMETEN: Inferno staat **niet** in de trainerlijst (`ForeverTrainerData.lua`, zoeken op "Inferno": geen regel; dezelfde
  zoekopdracht vond Subjugate Demon en Curse of Tongues wel, dus de zoekopdracht werkt).
- GEMETEN (in MH-data, niet door mij opnieuw bij de bron nagekeken): `ForeverClassQuests.lua:267-268` en `429-431`:
  Inferno 1122 is de beloning van class quest 7603 "Kroshius' Infernal Core". De keten is 7601 → 7602 → 7603,
  bij Niby en Impsy in Felwood. Voor beide facties gelijk.
- AFGELEID: de andere demonen staan er wel met "(quest)" bij (regel 436). Bij Inferno niet.
  Een speler op 50 gaat naar de trainer en vindt niets.

**Voorstel (regel 440):**
> - **Inferno** (50) is on **F3**. The trainer does not teach it: it is the reward of the class quest "Kroshius' Infernal Core" (Niby and Impsy, Felwood).

In 466, 1011, 1034 en 1056 is "(class quest)" achter Inferno genoeg.

---

### 3. TWIJFEL (gevaar): de Infernal luistert maar 5 minuten, en alleen buiten

**Waar:** `Modules/ForeverHowToPlay.lua:440` en `1034`

**Oude tekst (1034):**
> - 50: Inferno (**F3**): an Infernal; 1 Infernal Stone each time; cooldown 1 hour. Otherwise stronger ranks.

**Waarom:**
- GEMETEN: Wowhead Forever tooltip 1122 (12 dec 2026), gelijk aan de DB2-tekst van spell 1122:
  "An Infernal rises from the crater, under the command of the caster for 5 min. Once control is lost, the Infernal
  must be Subjugated to maintain control. Can only be used outdoors."
- GEMETEN: DB2 SpellReagents 1122: 1x item 5565 Infernal Stone. DB2 SpellCooldowns 1122: 3600000 ms = 1 uur. Dat klopt.
- GEMETEN: Wowhead tooltip 1098 Subjugate Demon rang 1: "up to level 45". DB2 SpellLevels 1098: MaxLevel 43.
  Rang 2 (11725) komt op 44 (`ForeverTrainerData.lua:1253`).
- AFGELEID: na 5 minuten is de Infernal niet meer van jou. In Classic valt hij je dan aan. De tooltip zegt dat niet
  letterlijk, maar "must be Subjugated to maintain control" wijst er wel op. Het level van de Infernal heb ik niet
  gemeten, dus of rang 2 genoeg is, weet ik niet.
- AFGELEID: de tekst zegt niets over "alleen buiten". In een grot of gebouw werkt de knop niet.

**Voorstel (regel 440, samen met punt 2):**
> - **Inferno** (50) is on **F3**. The trainer does not teach it: it is the reward of the class quest "Kroshius' Infernal Core" (Niby and Impsy, Felwood). It only works outdoors. Each cast needs an Infernal Stone. Cooldown 1 hour. The Infernal obeys you for 5 minutes. After that it is no longer yours: take it over with Subjugate Demon, or be done before then.

**Voorstel (regel 1034):**
> - 50: Inferno (**F3**, class quest): an Infernal, outdoors only; 1 Infernal Stone each time; cooldown 1 hour. It obeys you for 5 minutes, then you must take it over with Subjugate Demon. Otherwise stronger ranks.

---

### 4. TWIJFEL: Curse of Recklessness bij Fear leest als een oplossing, maar zet Fear uit

**Waar:** `Modules/ForeverHowToPlay.lua:476`

**Oude tekst:**
> - Fear (V) on an enemy near another group. A feared enemy runs away, and it can run into more enemies and bring them along. Watch where it runs. Curse of Recklessness (block D, from 14) makes it stop fleeing.

**Waarom:**
- GEMETEN: DB2 Spell 704 Curse of Recklessness: "reducing the target's armor ... Cursed enemies will not flee and
  will ignore Fear and Horror effects." Level 14 klopt (`ForeverTrainerData.lua:1176`).
- AFGELEID: de zin klopt, maar staat in een stukje over Fear. Je kunt lezen: "doe Fear, en dan Recklessness om het
  wegrennen te stoppen". Maar met die curse doet Fear niets meer op dat enemy. Death Coil (horror) en Howl of Terror
  ook niet. Regel 1016 waarschuwt daar wel voor; regel 476 niet.

**Voorstel (regel 476):**
> - Fear (V) on an enemy near another group. A feared enemy runs away, and it can run into more enemies and bring them along. Watch where it runs. Do not want it to run at all? Use Curse of Recklessness (block D, from 14) instead: then it does not flee, but your Fear, Howl of Terror and Death Coil do nothing on it either.

---

### 5. TWIJFEL (klein): Fel Domination mist zijn cooldown van 5 minuten

**Waar:** `Modules/ForeverHowToPlay.lua:1031`

**Oude tekst:**
> Fel Domination (**Shift-F1**, a talent; you need Master Summoner first) at 25: your next summon is 5.5 seconds faster and 50% cheaper.

**Waarom:**
- GEMETEN: DB2 SpellEffect 18708: -5500 ms en -50% mana. Dat klopt.
- GEMETEN: DB2 SpellCooldowns 18708: RecoveryTime 300000 ms = **5 minuten**. Dat staat er niet.
- AFGELEID: wie zijn demoon in een gevecht kwijtraakt, denkt dat hij hem meteen weer snel kan oproepen.

**Voorstel (regel 1031, alleen dit stuk):**
> Fel Domination (**Shift-F1**, a talent; you need Master Summoner first) at 25: your next summon is 5.5 seconds faster and 50% cheaper; cooldown 5 minutes.

---

## Klopt (GEMETEN in Forever DB2 1.60.1.71346 of Wowhead Forever tooltip, 12 dec 2026)

- **Kosten (SpellReagents):** Voidwalker 697, Succubus 712, Incubus 713, Felhunter 691, Healthstone 6201,
  Soulstone 693, Firestone 6366, Spellstone 2362, Soul Fire 6353, Shadowburn 17877, Subjugate Demon 1098 en
  Ritual of Summoning 698 kosten elk 1 Soul Shard. Imp 688 had geen rij (andere spells in dezelfde vraag wel).
  Ritual of Doom 18540 kost 1 Demonic Figurine (16583).
- **Soul Shard en tassen (ItemSparse):** Soul Shard 6265 Stackable = 1, dus "shards do not stack" klopt.
  Small Soul Pouch 22243 = 14 plaatsen, Box of Souls 22244 = 16 plaatsen. Klopt.
- **Speltijden:** Corruption 2 s cast, 12/15/18 s (rang 1/2/3); Shadow Bolt rang 3 2,8 s, rang 4 3 s;
  Soul Fire 6 s; Incinerate 2,5 s; Eye of Kilrogg 5 s cast en 45 s; Detect Invisibility 10 min;
  Soulstone 30 min; Siphon Life 30 s; Curse of Exhaustion -30% voor 12 s; Bane of Doom na 60 s, niet op spelers.
- **Cooldowns:** Shadow Ward 30 s, Death Coil 2 min, Soul Fire 1 min, Inferno 1 uur, Shadowburn 15 s,
  Conflagrate 10 s, Amplify Curse 3 min, Ritual of Doom 1 uur.
- **Talenten en wat ze doen:** Improved Corruption heeft 5 rangen, -400 ms per rang (CurvePoint 83229: -400 tot -2000).
  Met 5/5 is Corruption (2 s) dus instant: regel 996 klopt. Nightfall 2 rangen (2% en 4%), Shadow Trance = volgende
  Shadow Bolt instant. Soul Siphon 3 rangen. Wrack 6 s kanaal, schade elke seconde, DoTs 100% sneller, geen heal.
  Amplify Curse +50%. Demonic Sacrifice 2 uur, Imp +15% Shadow, Succubus/Incubus +15% Fire, Voidwalker mana,
  Felhunter health; elke nieuwe demoon haalt de buff weg. Demonic Pact: buff blijft bij een andere demoon, niet bij
  dezelfde. Soul Link 30% en 3%. Master Summoner. Decimation: onder 35% wordt Soul Fire sneller en kost geen shard.
  Demonic Brand: 10 s, minder threat op Searing Pain. Shadow and Flame: Conflagrate eet Immolate niet meer en
  Shadowburn geeft de shard terug (tooltip toont 100%). Shadowburn: shard terug als het enemy binnen 8 s sterft.
  Conflagrate eet Immolate. Incinerate +25% met Immolate. Bane of Havoc (1225228): 5 min, 15%, maar 1 doel.
- **Overige teksten:** Curse of Recklessness: enemy vlucht niet en negeert Fear (regel 1016 klopt).
  Ritual of Summoning: jij en 2 helpers, buiten gevecht. Ritual of Doom: jij en 4 groepsleden, Doomguard meteen
  overnemen of hij valt aan. Subjugate Demon: tot 5 min. Firestone/Spellstone: wat ze geven, weg na 15 min uitgelogd.
  Drain Soul: geen shard van grijze enemies, en een kans op een shard tijdens het drainen.
- **Levels (DB2 of tooltip):** Blood Pact 4, Spell Lock 36 (cooldown 30 s), Sacrifice 16, Consume Shadows 18 (niet in
  gevecht), Torment rang 2 op 20, Suffering 24, Inferno 50. Torment rang 1 (3716): MaxLevel 15, dus "rank 1 stops
  growing at 15" klopt.
- **Levels (trainerbestand):** bijna elke spell en rang in de tekst klopt met `ForeverTrainerData.lua`, onder andere
  Shadowburn rang 2-4 (24, 32, 40), Conflagrate rang 2-6 (32, 40, 48, 54, 60), Siphon Life rang 2-3 (38, 48),
  Incinerate rang 2-3 (50, 60), Curse of the Elements rang 4 op 50, Drain Life rang 3 en 4 (30, 38).

## Niet nagekeken

- **Talent-levels** ("20 at the earliest", 25, 30, 35, 39, 40, 41) en "a perk can bring them up to 5 levels sooner".
  TraitCond heb ik niet gemeten.
- Hoeveel rangen Shadow and Flame heeft (dus of "5/5" klopt).
- Level van de Infernal en van de Doomguard, dus welke rang Subjugate Demon je nodig hebt.
- Of een Healthstone "one of each kind" is, en of je een Soulstone maar elke 30 minuten kunt gebruiken.
- Detect Invisibility rang 38 en 50.
- Toetsen (Ctrl-1/2/3, F1-F4, Shift-…), want dat is MH's eigen indeling.
- Namen van de Demon Trainers, de quest-namen van de Imp, en de bronnen van de soul bags (welke quest).
- Felsteed en Dreadsteed: Apprentice/Journeyman Riding sinds 9 en 25 nov.
- Of Soul Link "lasts as long as your demon is there".
- De meningen uit guides ("most guides level as Affliction", enzovoort).
