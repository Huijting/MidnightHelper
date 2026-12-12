# Warlock-controleronde Forever, ronde A, stuk 1 (12 dec 2026)

Wat: `Modules/ForeverHowToPlay.lua` regel 429-489 (WARLOCK class-blok) en 990-1062 (WARLOCK rol-blok:
Affliction, Demonology, Destruction). Alleen gelezen en gemeten. Niets aan de code veranderd.

## Bronnen

- **Wowhead Forever tooltips** (nether.wowhead.com/forever/tooltip, Wowhead's eigen data), via `run gamedata spell`,
  12 dec 2026.
- **Blizzard DB2, Forever build 1.60.1.71346** (wago.tools), via `run gamedata db2`, 12 dec 2026: TraitDefinition,
  TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, TraitEdge,
  SpellMisc, SpellDuration, SpellCooldowns.
- **Repo**: `Modules/ForeverTrainerData.lua` (trainer-levels), `Modules/ForeverClassQuests.lua` (class quests),
  `Modules/ForeverBlock_Warlock.lua` (toetsen, oude blok), `Modules/ForeverTalentNext.lua`.
- Talent-level = TraitCond.SpentAmountRequired + 10. Positieve controle: Shadowburn, Conflagrate, Siphon Life, Wrack en
  Incinerate geven via TraitCond 20, 25, 30, 40, 40; hun tooltips zeggen hetzelfde.
- Het Warrior-voorbeeld is NIET gelezen: mijn opdracht verbiedt lezen onder `MidnightHelper/docs/`. De vorm hier volgt
  de beschrijving in de taak.

**Telling: FOUT 2, TWIJFEL 3**

---

## 1. FOUT: Fel Domination is 6 seconden sneller, niet 5,5

- **Waar:** `Modules/ForeverHowToPlay.lua:1031`
- **Oude tekst:** "Fel Domination (**Shift-F1**, a talent; you need Master Summoner first) at 25: your next summon is
  5.5 seconds faster and 50% cheaper."
- **Waarom:**
  - Tooltip 18708 (Wowhead Forever, 12 dec 2026): "casting time reduced by 6 sec and its Mana cost reduced by 50%",
    "5 min cooldown". GEMETEN.
  - SpellCooldowns 18708: RecoveryTime 300000 = 5 minuten (DB2 1.60.1.71346). GEMETEN.
  - "Master Summoner first" klopt: TraitEdge 131987 gaat van node 105898 naar 105895 (Fel Domination). Node 105898 =
    entry 130628 = definitie 135429 = spell 18709 = Master Summoner (tooltip 12 dec 2026). GEMETEN.
  - Level 25 klopt: TraitCond 43506, SpentAmountRequired 15. GEMETEN.
- **Voorstel:** "Fel Domination (**Shift-F1**, a talent; you need Master Summoner first) at 25: your next summon is
  6 seconds faster and 50% cheaper; cooldown 5 minutes."

## 2. FOUT: Curse of Tongues staat onder level 20, maar komt op 26

- **Waar:** `Modules/ForeverHowToPlay.lua:461`
- **Oude tekst:** "- 20: Ritual of Summoning brings a group member to you: [...] Curse of Tongues is rarely used.
  Neither is on the block: put them on your own bar."
- **Waarom:**
  - In deze lijst geeft het getal vooraan het level. Curse of Tongues staat dus op 20. AFGELEID (zo leest een speler het).
  - Tooltip 1714 (Wowhead Forever, 12 dec 2026): "Requires level 26". Effect: spells van de vijand 50% langzamer,
    30 seconden. GEMETEN.
  - `ForeverTrainerData.lua`: 1714 op level 26. GEMETEN.
  - SpellMisc 1714 DurationIndex 9 = 30000 ms (SpellDuration). GEMETEN.
- **Voorstel:** regel 461 eindigt met "It is not on the block: put it on your own bar." (Curse of Tongues eruit). In
  regel 467 (de lijst "Not on the block") erbij, na Sense Demons: "26: Curse of Tongues makes an enemy's spells 50%
  slower for 30 seconds; you will rarely need it."

## 3. TWIJFEL: Inferno mist de class quest en de 5 minuten

- **Waar:** `Modules/ForeverHowToPlay.lua:440` (ook 466, 1011, 1034 en 1056 noemen alleen "50: Inferno")
- **Oude tekst:** "- **Inferno** (50) is on **F3**. Each cast needs an Infernal Stone. Cooldown 1 hour."
- **Waarom:**
  - Tooltip 1122 (Wowhead Forever, 12 dec 2026): level 50, Infernal Stone, 1 hour cooldown, 2 sec cast. "An Infernal
    rises from the crater, under the command of the caster for 5 min. Once control is lost, the Infernal must be
    Subjugated to maintain control. Can only be used outdoors." GEMETEN. Wat er staat klopt dus.
  - Inferno komt niet van de trainer. `ForeverClassQuests.lua:267-268` en `:429-431`: Inferno 1122 is de beloning van
    quest 7603 "Kroshius' Infernal Core" (keten 7601, 7602, 7603, bij Niby en Impsy in Felwood). GEMETEN (repo).
  - 1122 staat niet in `ForeverTrainerData.lua`. GEMETEN. Een speler die op 50 bij de trainer zoekt, vindt hem dus niet.
    AFGELEID.
  - Zonder de zin over 5 minuten valt de Infernal de speler na 5 minuten onverwacht aan of loopt weg. AFGELEID uit de
    tooltip ("control is lost").
- **Voorstel:** "- **Inferno** (50, from a class quest chain in Felwood: Niby and Impsy) is on **F3**. Each cast needs
  an Infernal Stone; outdoors only; cooldown 1 hour. The Infernal obeys you for 5 minutes. After that, take it over with
  Subjugate Demon or you lose it."

## 4. TWIJFEL: Amplify Curse laat Curse of Exhaustion weg

- **Waar:** `Modules/ForeverHowToPlay.lua:1008`
- **Oude tekst:** "20: Amplify Curse (**Shift-3**, a talent): your next Curse of Weakness or Bane of Agony is 50%
  stronger; cooldown 3 minutes."
- **Waarom:**
  - Tooltip 18288 (Wowhead Forever, 12 dec 2026): "Increases the effect of your next Curse of Weakness or Bane of Agony
    by 50%, or your next Curse of Exhaustion by 20%. Lasts 30 sec." en "3 min cooldown". GEMETEN.
  - SpellCooldowns 18288: 180000 ms. SpellMisc 18288 DurationIndex 9 = 30 s. GEMETEN.
  - Dezelfde regel zegt even later dat Curse of Exhaustion op 25 komt en Amplify Curse nodig heeft. Dus juist deze speler
    gebruikt de twee samen. AFGELEID.
- **Voorstel:** "20: Amplify Curse (**Shift-3**, a talent): your next Curse of Weakness or Bane of Agony is 50%
  stronger, or your next Curse of Exhaustion 20% stronger; it waits 30 seconds; cooldown 3 minutes."

## 5. TWIJFEL: Decimation, de kortere cooldown van Soul Fire ontbreekt

- **Waar:** `Modules/ForeverHowToPlay.lua:1028`
- **Oude tekst:** "9. From 48, with Decimation: enemy under 35% health? Shadow Bolt or Searing Pain, then Soul Fire
  (**Q**): faster, and no Soul Shard."
- **Waarom:**
  - Tooltip 440870 (Wowhead Forever, 12 dec 2026): Shadow Bolt of Searing Pain op een vijand onder 35% geeft 10 seconden
    lang Soul Fire met 40% kortere cast, zonder Soul Shard, en de cooldown van Soul Fire is 90% korter. GEMETEN.
  - Decimation heeft 2 ranks (TraitNodeEntry 130627, MaxRanks 2). Of 40% en 90% bij rank 1 of rank 2 horen, is niet
    gemeten. Daarom geen getal in het voorstel.
  - Soul Fire heeft 1 minuut cooldown (regel 466). Zonder deze zin denkt een speler dat hij maar één Soul Fire per
    minuut kan doen. AFGELEID.
- **Voorstel:** "9. From 48, with Decimation: enemy under 35% health? Shadow Bolt or Searing Pain, then Soul Fire
  (**Q**) within 10 seconds: faster, no Soul Shard, and a much shorter cooldown, so you can cast it again and again."

---

## Klopt

Alles GEMETEN: tooltips Wowhead Forever, DB2 1.60.1.71346 en repo, 12 dec 2026.

- **Talent-levels** (TraitCond + 10), alle 16 zoals de tekst zegt:
  - Amplify Curse, Demonic Sacrifice en Shadowburn op 20.
  - Nightfall, Curse of Exhaustion, Fel Domination, Demonic Brand, Decimation en Conflagrate op 25.
  - Siphon Life, Soul Link en Bane of Havoc op 30.
  - Shadow and Flame op 35. Het heeft 5 ranks, dus 5/5 op 39 (AFGELEID).
  - Wrack, Demonic Pact en Incinerate op 40.
- **"You need X first"** (TraitEdge):
  - Curse of Exhaustion na Amplify Curse.
  - Wrack na Siphon Life.
  - Soul Link na Demonic Sacrifice.
  - Demonic Pact na Soul Link.
  - Fel Domination na Master Summoner.
- **Duur en tijden:**
  - Eye of Kilrogg 45 seconden (SpellMisc 126 DurationIndex 22 = 45000 ms) en 5 sec cast.
  - Soulstone 30 minuten (20707 DurationIndex 30 = 1800000 ms).
  - Detect Invisibility 10 minuten.
- **Spells en ranks:**
  - Corruption: 4, 14 en 24, met 12, 15 en 18 s. Met Improved Corruption is de cast 2 s.
  - Shadow Bolt rank 3 op 12 (2,8 s), rank 4 op 20 (3 s).
  - Drain Soul op 10. Bane of Agony op 8. Sense Demons op 24.
  - Ritual of Summoning op 20 (1 Soul Shard, jij + 2, niet in gevecht).
  - Subjugate Demon op 30 (Soul Shard, tot 5 min).
  - Curse of Recklessness op 14 (vijand negeert Fear: de beginnersfout op regel 1016 klopt).
  - Bane of Doom op 60 (1 min, niet op spelers).
  - Ritual of Doom (jij + 4, willekeurig offer, Demonic Figurine, 1 uur, Doomguard overnemen; quest 7583).
- **Talent-effecten:**
  - Nightfall: 4% kans, volgende Shadow Bolt instant.
  - Demonic Brand: 10 seconden.
  - Demonic Pact: buff blijft bij een andere demon.
  - Soul Siphon.
  - Shadow and Flame: Conflagrate laat Immolate staan, Shadowburn geeft de shard terug.
  - Siphon Life: 30 s.
- **Demon-boeken:** Blood Pact (4), Sacrifice (16), Consume Shadows (18), Torment rank 2 (20), Suffering (24),
  Spell Lock (36).
- **Ranks uit `ForeverTrainerData.lua`:** Shadowburn, Conflagrate, Incinerate en Siphon Life, zoals in regel 1053-1057
  en 1009-1010.
- **Toetsen:** alle toetsen in de tekst = het oude `keys`-blok in `ForeverBlock_Warlock.lua`. Block D en `listed`
  kloppen ook (Curse of Tongues, Ritual of Summoning, Create Soulstone en Eye of Kilrogg staan in `listed`).

## Niet nagekeken

- **Soulstone** "You can use one every 30 minutes" (regel 460): spell 20707 heeft geen SpellCooldowns-rij. Dat het lege
  resultaat iets zegt, blijkt uit de controle in dezelfde run (18288 en 18708 gaven wel een rij). Een wachttijd zit dan
  waarschijnlijk op het item. Dat is niet gemeten.
- **Torment rank 1** "stops growing at 15" (regel 439): de tooltip van 3716 noemt geen max-level.
- **Passieve talents zonder gemeten level:** Master Summoner (wel spell 18709, level niet), Demonic Energies, Unholy
  Power, Demonic Embrace, Improved Imp, Improved Health Funnel, Fel Vitality, Improved Voidwalker, Demonic Knowledge,
  Master Demonologist, Shadow Mastery, Improved Drains, Soul Harvest, Suppression, Pyroclasm.
- **Overig:** namen en plaatsen van de Demon Trainers, de soul bag-groottes (14 en 16), de 12x4-toetsen (`keys12`) en
  de schade-curves per rank.
- `keys12` in `ForeverBlock_Warlock.lua:127` zegt bij Amplify Curse ook alleen "next curse or bane 50% stronger" (zie
  punt 4). Buiten de opdracht, wel even meenemen.
