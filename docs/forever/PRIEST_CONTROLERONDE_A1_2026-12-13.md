# Priest-controleronde Forever — ronde A, stuk 1 (13 dec 2026)

**Wat:** elke bewering in `Modules/ForeverHowToPlay.lua`:
- het PRIEST-classblok, r.339-378;
- het PRIEST-rolblok, r.715-736 (band 1 "Discipline: healer").

Gecontroleerd zijn levels, toetsen, talenten, getallen, cooldowns en "doe X vóór Y"-advies. Er is geen code veranderd.
Power Infusion is niet beoordeeld; zie de lijst "PI — na 16 dec opnieuw".

**Bronnen:**
- **DB2 WoW Forever, build 1.60.1.71346**, via wago.tools (`tools/gamedata.py` en een scratch-script dat dezelfde
  cache leest), gemeten op 13 dec 2026. Tabellen: Spell, SpellName, SpellLevels, SpellMisc, SpellCooldowns,
  SpellCategories, SpellEffect, SpellPower, SpellDuration, SkillLineAbility, TraitDefinition, TraitNodeEntry,
  TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, TraitCurrency,
  TraitCurrencySource en ItemSparse.
- **`Modules/ForeverTrainerData.lua`**: repo-data, met de kop "GENERATED … gen_trainer_data.py (7 Nov 2026)". Het
  PRIEST-deel begint op r.672. Gelezen op 13 dec 2026.
- **`Modules/ForeverBlock_Priest.lua`**: de toetsen. Gelezen op 13 dec 2026.
- Niet gebruikt: Wowhead-pagina's en een meting in de game.

**Telling: FOUT 0, TWIJFEL 4**

---

## TWIJFEL 1 — Vampiric Embrace: level 30 of 25?

- **Waar:** `Modules/ForeverHowToPlay.lua:371`
- **Oude tekst:** "Vampiric Embrace on Ctrl-3, 30."
- **Waarom:**
  - **De boom wijst op 25:**
    - GEMETEN (DB2 Forever 1.60.1.71346, 13 dec 2026): de groepsvoorwaarde van VE is TraitCond 43493, met
      SpentAmountRequired = 15 punten in de boom.
    - GEMETEN (TraitCurrencySource, zelfde build): je krijgt 1 talentpunt per level, van level 10 t/m 60.
    - AFGELEID: 10 + 15 = level 25 als vroegste.
  - **De spell zelf wijst op 30:**
    - GEMETEN (SpellLevels, zelfde build): spell 15286 heeft BaseLevel 30 en SpellLevel 30.
  - **De doorslag ontbreekt:**
    - NIET GEMETEN: de voorwaarden per node (TraitNodeXTraitCond en TraitNodeEntryXTraitCond) gaven HTTP 400 op wago
      voor deze build. Zo'n voorwaarde kan level 30 afdwingen. Dus 25 of 30 is niet beslist.
  - **Vergelijking:**
    - GEMETEN: Soul Warding vraagt ook 15 punten (TraitCond 43481). De tekst zegt daar 25 (r.717 en r.728).
    - AFGELEID: als VE echt 30 is, zijn de twee talenten met dezelfde puntendrempel verschillend. Dat kan alleen door
      een node-voorwaarde, en die is niet gemeten.
- **Voorstel nieuwe tekst:**
  - Eerst in de game nameten: open de talentboom op level 25, met 15 punten besteed en zonder Talented-perk. Kun je
    VE dan kiezen?
  - Is het 25: "Vampiric Embrace on Ctrl-3, 25."
  - Is het 30: de tekst laten staan.

## TWIJFEL 2 — het classblok noemt de Talented-perk niet

- **Waar:**
  - `Modules/ForeverHowToPlay.lua:341` ("level 40 at the earliest");
  - `Modules/ForeverHowToPlay.lua:371` ("20 at the earliest", "30", "40");
  - `Modules/ForeverHowToPlay.lua:376` ("30 at the earliest").
- **Oude tekst (r.371):** "- Talents: Mind Flay (takes over key 1), Holy Nova on Shift-1 and Inner Focus on F1, 20 at
  the earliest. Vampiric Embrace on Ctrl-3, 30. Penance on Shift-F1 and Silence on E (your **interrupt**: it stops an
  enemy's spell), 30. Power Infusion on Q, Shadowform on Ctrl-1, Prayer of Mending on Ctrl-2, 40."
- **Waarom:**
  - GEMETEN (TraitCurrencySource, Forever 1.60.1.71346, 13 dec 2026): de rangen 1-5 van "Talented" geven elk een extra
    talentpunt, op level 9, 8, 7, 6 en 5.
  - AFGELEID: met de hele perk komen talenten tot 5 levels eerder. Shadowform kan dan op 35 in plaats van 40.
  - GEMETEN (de tekst zelf, r.728): het rolblok zegt dit al: "Talent levels here are the earliest; a perk can bring
    them up to 5 levels sooner." Het classblok zegt het niet.
  - AFGELEID: zonder perk klopt elk getal in het classblok. Daarom staat dit als TWIJFEL en niet als FOUT. Het woord
    "earliest" is wel letterlijk onwaar voor een speler die de perk heeft.
- **Voorstel nieuwe tekst:** zet achter r.371: "These are the earliest levels without perks; a perk can bring talents
  up to 5 levels sooner."

## TWIJFEL 3 — "You get both from a quest, not from the trainer"

- **Waar:** `Modules/ForeverHowToPlay.lua:344`
- **Oude tekst:** "Every Priest race has two Priest spells of its own: one at level 10 and one at level 20. You get both
  from a quest, not from the trainer."
- **Waarom:**
  - GEMETEN (`ForeverTrainerData.lua`, 13 dec 2026): de eerste rangen staan niet als trainer-regel. Het gaat om 13908,
    10797, 2652 en 1277331; ze komen alleen voor in `req`-velden. Positieve controle in dezelfde zoektocht: de hogere
    rangen wél gevonden.
  - GEMETEN (`ForeverTrainerData.lua`): de trainer verkoopt de hogere rangen. Voorbeelden:
    - Desperate Prayer 19236 op level 18, kosten 100 (r.693);
    - Starshards 19296 op level 18 (r.698);
    - Touch of Weakness 19261 op level 20 (r.709);
    - Chastise 1277332 op level 30 (r.732).
  - AFGELEID: "from a quest" klopt voor rang 1. Maar "not from the trainer" leest alsof je deze spells nooit bij de
    trainer haalt. Wie dat gelooft, mist de sterkere rangen.
  - NIET GEMETEN: dat rang 1 echt uit een quest komt. Dat is AFGELEID uit het ontbreken in de trainerdata; het is niet
    in een questtabel gemeten.
- **Voorstel nieuwe tekst:** "You get the first rank of both from a quest, not from the trainer; the trainer sells the
  stronger ranks later."

## TWIJFEL 4 — "60: nothing new for this role"

- **Waar:** `Modules/ForeverHowToPlay.lua:732`
- **Oude tekst:** "60: stronger ranks again; nothing new for this role."
- **Waarom:**
  - GEMETEN (`ForeverTrainerData.lua` r.872): Prayer of Spirit 27681 komt op level 60, met `req = { 27841 }`. Dat is
    Divine Spirit rang 4 (r.859).
  - GEMETEN (`ForeverTrainerData.lua`, PRIEST op level 60): Prayer of Spirit is de enige nieuwe spell op 60; de rest
    zijn sterkere rangen.
  - GEMETEN (de tekst zelf, r.729): het rolblok noemt Divine Spirit (block D) al op level 30. Prayer of Spirit is de
    groepsversie daarvan.
  - GEMETEN (DB2 Forever 1.60.1.71346): Prayer of Spirit duurt 1 uur en kost een Sacred Candle (ItemSparse 17029).
  - GEMETEN (`ForeverBlock_Priest.lua` r.59): "Prayer of Spirit" staat in `toBlockD`.
  - AFGELEID: Divine Spirit staat al in dit rolblok. Dan is de groepsversie op 60 ook nieuw voor deze rol, en klopt
    "nothing new" niet helemaal. Of een buff "voor deze rol" telt, is een keuze; daarom staat dit als TWIJFEL.
- **Voorstel nieuwe tekst:** "60: stronger ranks again, and Prayer of Spirit (block D): Divine Spirit for your whole
  group; it costs a Sacred Candle."

---

## PI — na 16 dec opnieuw

Zonder oordeel. Blizzard tunet Power Infusion op 16 dec (EU).

- `Modules/ForeverHowToPlay.lua:371` — "Power Infusion on Q, … 40."
- `Modules/ForeverHowToPlay.lua:725` — "Power Infusion (**Q**, from 40) on yourself or a caster."
- `Modules/ForeverHowToPlay.lua:730` — "40: Power Infusion (**Q**, a talent; you need Penance first): 20% more spell
  damage and healing; cooldown 3 minutes."
  - Hierin zitten deze beweringen: de toets Q, level 40, "you need Penance first", "20%" en "cooldown 3 minutes".
  - Ter informatie, zonder oordeel: TraitCond 43477 (PI) vraagt 30 punten (DB2 Forever 1.60.1.71346, 13 dec).
    De toets Q staat zo in `ForeverBlock_Priest.lua`.

---

## Gecontroleerd en goed

Alles GEMETEN in DB2 Forever 1.60.1.71346 (13 dec 2026), tenzij er een andere bron bij staat.

### Talentlevels

Vroegste level = 10 + het aantal punten dat TraitCond vraagt. TraitCurrencySource geeft 1 punt per level vanaf 10.

| Talent | TraitCond | Punten | Vroegste level | Tekst (regel) |
|---|---|---|---|---|
| Mind Flay | 43494 | 10 | 20 | 20 (r.371) |
| Holy Nova | 43488 | 10 | 20 | 20 (r.371) |
| Inner Focus | 43482 | 10 | 20 | 20 (r.371, r.725, r.728) |
| Soul Warding | 43481 | 15 | 25 | 25 (r.717, r.728) |
| Penance | 43480 | 20 | 30 | 30 (r.371, r.717, r.729) |
| Silence | 43492 | 20 | 30 | 30 (r.371, r.376) |
| Divine Aegis | 43479 | 25 | 35 | 35 (r.729) |
| Shadowform | 43490 | 30 | 40 | 40 (r.341, r.371) |
| Prayer of Mending | 43484 | 30 | 40 | 40 (r.371) |

- De zin "a perk can bring them up to 5 levels sooner" (r.728) klopt: Talented rang 1-5 geeft punten op level 9 t/m 5.

### Toetsen

Alle toetsen in beide blokken komen overeen met `ForeverBlock_Priest.lua` (gelezen op 13 dec 2026):
- X en Shift-R = de race-spells;
- Shift-X = [group] Prayer of Fortitude / Power Word: Fortitude;
- E = Silence, Q = PI, F1 = Inner Focus, Shift-F1 = Penance;
- Ctrl-1 = Shadowform, Ctrl-2 = Prayer of Mending, Ctrl-3 = Vampiric Embrace;
- toets 1 = Mind Flay / Smite;
- Prayer of Healing op Shift-2, Abolish Disease op Shift-C, Greater Heal op C, Holy Fire op 4;
- Divine Spirit en Prayer of Spirit in block D.

### Spells en getallen

- **Power Word: Shield** (r.357, r.717, r.719):
  - level 6 (trainerdata r.676);
  - cooldown 4 seconden;
  - Weakened Soul 15 seconden;
  - "spellcasting will not be interrupted by damage".
- **Soul Warding** 402000: PWS-cooldown -4 seconden, dus geen cooldown meer; mana -15%.
- **Inner Focus** 14751: cooldown 3 minuten; mana -100%, dus "costs no mana"; +25% crit.
- **Penance** 402174:
  - BaseLevel 30;
  - categorie-cooldown 12 seconden;
  - schade op een vijand óf heling op een vriend (r.729, r.735).
  - Rang-ups: 1240720 op level 40 (trainerdata r.783), 1240721 op 50 (r.824), 1316995 op 60 (r.867).
- **Silence** 15487: 5 seconden, cooldown 45 seconden. Het is een interrupt (r.371).
- **Shadowform** 15473: "you may not cast healing spells while in this form" (r.341).
- **Race-spells** (r.345-350):
  - race-maskers in SkillLineAbility: Desperate Prayer = Dwarf (4), Hex of Weakness = Troll (128), Touch of Weakness =
    Undead (16), Divine Grace = Human (1);
  - Fear Ward 6346 en Devouring Plague 2944 hebben geen race-masker, dus elke race;
  - Desperate Prayer en Divine Grace: cooldown 10 minuten;
  - Divine Grace: onder 50%, niet op jezelf, haalt Weakened Soul weg;
  - Starshards: cooldown 30 seconden;
  - Touch of Weakness: de buff duurt 10 minuten; de debuff 2943 duurt 120 seconden en verlaagt melee attack power
    ("hits weaker for 2 minutes");
  - Contingency Plan: schild en heling onder 35%.
- **Spells en hun level** (r.367-370):
  - Fade: level 8, cooldown 30 seconden.
  - Mind Blast: level 10, cooldown 8 seconden.
  - Resurrection: level 10, niet in combat.
  - Inner Fire: level 12, 20 charges, 10 minuten.
  - Psychic Scream: level 14; 8 seconden; schade breekt het; cooldown 30 seconden.
  - Mind Control: level 30; humanoid; 60 seconden; channel.
  - Shadow Word: Death en Abolish Disease: level 32 (r.729 noemt Abolish Disease op 32).
  - Levitate: level 34.
- **Andere spells:**
  - Mind Soothe: 15 seconden; humanoid; 10 yard; tot level 40.
  - Mind Vision: 60 seconden, channel.
  - Mana Burn: 3 seconden casttijd; 0,5 schade per mana.
  - Shadow Protection: 10 minuten.
  - Fear Ward: duurt 3 minuten, cooldown 3 minuten.
  - Prayer of Spirit: 1 uur, Sacred Candle.
- **Prayer of Healing** 596: heelt het doelwit plus diens party (r.729, r.736).
- **Prayer of Fortitude** (r.731):
  - level 48, uit een zeldzaam boek en niet van de trainer;
  - ItemSparse 17413 "Codex: Prayer of Fortitude": RequiredLevel 48, kwaliteit 3 (rare);
  - spell 21562 staat niet in de trainerdata (positieve controle in dezelfde grep: 14752 wel gevonden).
- **Divine Spirit** (r.729): level 30 (trainerdata r.735, 14752), en in block D.
- **Rang-ups op 50** (r.731): Flash Heal 10916 (r.821), Penance 1240721 (r.824), Prayer of Healing 10960 (r.825) en
  Renew 10928 (r.827), allemaal op level 50 in de trainerdata.
- **Level 60** (r.732): "stronger ranks again" klopt; voor het deel "nothing new" zie TWIJFEL 4.
- **Reagentia** (ItemSparse): 17056 = Light Feather, 17028 = Holy Candle, 17029 = Sacred Candle.
- **Beginnersfouten** (r.373-377 en r.734-736): Weakened Soul geldt per speler; Penance heelt óf doet schade, niet
  allebei; PoH heelt de groep van de speler die je kiest. Dit klopt met de spelldata hierboven.

---

## Niet gecontroleerd

Deze punten zijn NIET gemeten. Ze zijn dus ook niet "goed".

- **De voorwaarden per talentnode.** TraitNodeXTraitCond en TraitNodeEntryXTraitCond gaven HTTP 400 op wago voor build
  1.60.1.71346. Een node-voorwaarde kan een talentlevel hoger maken dan de puntendrempel; zie TWIJFEL 1. Voor de
  andere talenten past het level in de tekst wél bij de puntendrempel.
- **r.357**: dat Power Word: Shield in Forever een Warrior geen rage kost. Dit is serverkant; niet in DB2 te zien.
- **r.369**: dat andere spelers je het boek (Codex) kunnen verkopen. Of het verhandelbaar is, is niet gemeten.
- **r.342 en r.373**: dat Shadowform je actiebalk niet verandert, en dat je eruit gaat door Ctrl-1 nog eens te
  drukken.
- **r.717**: de meningen en het advies uit guides in deze regel. Alleen de getallen erin zijn gecontroleerd.
- **De beschrijving van Prayer of Spirit** ("de Spirit-buff van Divine Spirit voor de groep") is niet uit DB2
  gelezen. Alleen de trainerdata (`req = { 27841 }`), de duur en de kaars zijn gemeten.
- **Mind Control**: "not much above your level" (de grens `$s1`) is niet uitgerekend.
- **Fear Ward**: de woorden "the next Fear fails" zijn niet woord voor woord met de beschrijving vergeleken.
- **De quests** die rang 1 van de race-spells geven: niet in `ForeverClassQuests.lua` of een questtabel nagelopen
  (zie TWIJFEL 3).
- **Een Wowhead Forever-tooltip voor VE 15286.** Die is niet opgehaald: de gedeelde `probe_job.txt` was door een andere
  helper overschreven. Ik heb het niet opnieuw geprobeerd vanwege de beurtengrens.
