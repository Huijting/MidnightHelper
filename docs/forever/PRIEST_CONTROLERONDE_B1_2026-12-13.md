# Priest-controleronde Forever, ronde B, stuk 1 (13 dec 2026)

## Wat

Onafhankelijke tweede controle (ronde B) van de Priest-teksten voor WoW Forever (level 1-60):

- `Modules/ForeverHowToPlay.lua` r.339-377, het PRIEST-classblok.
- `Modules/ForeverHowToPlay.lua` r.715-736, het PRIEST Discipline-rolblok.

Gecontroleerd zijn levels, toetsen, talenten (waar en wanneer), quests, getallen, cooldowns en volgorde-advies.
Power Infusion is NIET beoordeeld (zie de PI-lijst onderaan). Ik heb niets aan de code veranderd. Het rapport van
de andere helper heb ik niet gelezen.

## Bronnen (build + datum)

- **Forever DB2, build 1.60.1.71346.** Gelezen via `tools/gamedata.py` (wago.tools CSV en de cache), gemeten op
  13 dec 2026. Gebruikte tabellen:
  - Spell, SpellName, SpellMisc, SpellEffect, SpellDuration, SpellCooldowns, SpellLevels, SpellCastTimes,
    SpellTargetRestrictions, SpellShapeshiftForm, ItemSparse.
  - Voor de talentboom: TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode,
    TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, TraitEdge, TraitTreeXTraitCurrency,
    TraitCurrencySource.
- **Wowhead Forever-tooltips** (`nether.wowhead.com/forever/tooltip`), 13 dec 2026. Spells 15286 (Vampiric Embrace),
  402000 (Soul Warding), 15487 (Silence), 15407 (Mind Flay) en 402174 (Penance).
- **Repo-data**, stand 13 dec 2026: `Modules/ForeverTrainerData.lua` (PRIEST), `Modules/ForeverClassQuests.lua` en
  `Modules/ForeverBlock_Priest.lua`.

**Regel voor het vroegste talentlevel (AFGELEID):**
- GEMETEN: TraitCurrency 3820 geeft vanaf level 10 tot en met 60 één punt per level (TraitCurrencySource).
- Daaruit volgt: op level L heb je L-9 punten. Een talent met `SpentAmountRequired` S kan dus op zijn vroegst op
  level S+10.
- GEMETEN: elke TraitCond telt de punten in één groep knopen (veld `TraitNodeGroupID`, bij VE groep 12772, waar ook
  Mind Flay in zit), niet in de hele boom. S+10 is dus het vroegste level als je al je punten in dat deel van de boom
  zet (AFGELEID).
- GEMETEN: de perk-bronnen "Talented" (spell 1225474, rank 1-5, effect 5, boom 1188) geven punten eerder.

## Telling

**FOUT 0, TWIJFEL 4**

## Punten

### TWIJFEL 1: Vampiric Embrace op 30 of op 25?

- **Waar:** `Modules/ForeverHowToPlay.lua:371`
- **Oude tekst:** `Vampiric Embrace on Ctrl-3, 30.`
- **Waarom:**
  - GEMETEN (DB2 TraitCond 43493, groep 12772): Vampiric Embrace heeft `SpentAmountRequired` **15**. Soul Warding
    heeft dezelfde waarde (TraitCond 43481, 15), en de tekst zet Soul Warding zelf op 25 (r.717 en r.728). Volgens de
    boom kan VE dus op **25**.
  - GEMETEN (DB2 SpellLevels 102527): spell 15286 heeft `BaseLevel` 30 en `SpellLevel` 30. De Wowhead
    Forever-tooltip (13 dec 2026) toont "Requires level 30".
  - GEMETEN: bij elk ander talent met een SpellLevels-rij is `SpellLevel` precies S+10. Mind Flay: S 10, level 20.
    Holy Nova: S 10, level 20. Penance: S 20, level 30. VE is de enige waar boom (25) en spell (30) verschillen.
  - AFGELEID: wat het spel doet met een VE-spell die "Requires level 30" zegt, op level 25-29, is NIET gemeten. Mag
    je het talent kiezen en de spell ook gebruiken? De tekst kan dus goed of fout zijn.
  - Test die het beslist: een Priest op level 25-29 met 15 punten uitgegeven. Kan hij VE kiezen? Werkt Ctrl-3 dan
    meteen?
- **Voorstel nieuwe Engelse tekst:**
  - Werkt VE vanaf 25: `Vampiric Embrace on Ctrl-3, 25.`
  - Werkt VE pas vanaf 30: de tekst laten staan.

### TWIJFEL 2: "a perk can bring them up to 5 levels sooner"

- **Waar:** `Modules/ForeverHowToPlay.lua:728`
- **Oude tekst:** `Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.`
- **Waarom:**
  - GEMETEN: de bronnen "Talented" rank 1-5 bestaan (TraitNodeEntry 136852 en 137371-137374, spell 1225474,
    effect 5). "Up to 5" past daarbij.
  - AFGELEID: dat dit de perk is die de speler ziet.
  - GEMETEN: Penance (402174) heeft een eigen SpellLevels-rij met level 30. Wowhead zegt "Requires level 30". Mind
    Flay, Holy Nova en Prayer of Mending hebben die ook (20, 20 en 40).
  - Inner Focus, Soul Warding, Divine Aegis, Silence en Shadowform hebben géén SpellLevels-rij (GEMETEN).
  - Dezelfde open vraag als bij TWIJFEL 1: telt de spell-level? Zo ja, dan haalt een perk Penance niet eerder. Dan
    geldt "them" maar voor een deel van de talenten. Dat is NIET gemeten.
- **Voorstel nieuwe Engelse tekst:**
  `Talent levels here are the earliest without perks; a perk can bring some talents up to 5 levels sooner.`
  Gebruik deze tekst, tenzij de test van TWIJFEL 1 laat zien dat de spell-level niet telt. Dan blijft de oude tekst.

### TWIJFEL 3: "Prayer of Healing ... (heals your group)"

- **Waar:** `Modules/ForeverHowToPlay.lua:369`
- **Oude tekst:** `30: Prayer of Healing on Shift-2 (heals your group)`
- **Waarom:**
  - GEMETEN (DB2 Spell 596, Description): "heals the target and their party". De spell heelt dus de groep van je
    doel.
  - GEMETEN (repo): r.736 in dezelfde tekst zegt dat ook: "It heals the group of the player you pick." In een groep
    van 5 is dat jouw groep. In een raid hoeft dat niet (AFGELEID).
  - De tekst in r.369 spreekt de waarschuwing in r.736 dus half tegen.
- **Voorstel nieuwe Engelse tekst:**
  `30: Prayer of Healing on Shift-2 (heals the group of the player you pick)`

### TWIJFEL 4 (zwak): "nothing new for this role" op 60

- **Waar:** `Modules/ForeverHowToPlay.lua:732`
- **Oude tekst:** `60: stronger ranks again; nothing new for this role.`
- **Waarom:**
  - GEMETEN: de trainer geeft op 60 Prayer of Spirit (27681, met req Divine Spirit rank 4 27841). r.370 noemt die
    spell ook.
  - GEMETEN: verder komen er op 60 alleen nieuwe ranks bij (Penance 1316995, Prayer of Healing 10961, Prayer of
    Mending 1240827, PW:S 10901 en andere).
  - AFGELEID: het rolblok noemt op 30 wel "Divine Spirit (block D)" als iets voor deze rol. Volgens die logica is
    Prayer of Spirit op 60 ook "nieuw". Wie alleen naar de heal-toetsen kijkt, kan "nothing new" goed vinden.
- **Voorstel nieuwe Engelse tekst:**
  `60: stronger ranks again, and Prayer of Spirit (block D).`

## Gecontroleerd en goed

Bron: DB2 is Forever build 1.60.1.71346, gemeten 13 dec 2026. Repo is de stand van 13 dec 2026.

**Classblok r.339-377**

- **r.341 Shadowform** "a talent, level 40 at the earliest", "more shadow damage, but no healing":
  - GEMETEN: TraitCond 43490 heeft S 30, dus 40 (AFGELEID). Er is geen SpellLevels-rij (GEMETEN).
  - GEMETEN: de beschrijving zegt dat healing spells niet werken.
- **r.342** "Shadowform does not change the keys": GEMETEN, SpellShapeshiftForm BonusActionBar 0.
- **r.344** race spells op 10 en 20 uit een quest, op X en Shift-R:
  - GEMETEN: SpellLevels, ForeverClassQuests en ForeverBlock_Priest.
  - AFGELEID: hogere ranks staan later in de trainerdata (50 en 60). Rank 1 komt uit de quest.
- **r.345-350 race spells** (allemaal GEMETEN):
  - Dwarf: Desperate Prayer heelt de caster, cooldown 600 s.
  - Human: Divine Grace werkt onder 50%, haalt Weakened Soul weg (15 s) en werkt niet op jezelf. Cooldown 600 s.
  - Night Elf: Starshards, cooldown 30 s.
  - Undead: Touch of Weakness. De buff (2652) duurt 10 min. Het effect (2943) duurt 120000 ms, dus 2 min, en verlaagt
    de melee attack power ("hits weaker").
  - Undead: Dark Sacrifice zet health om in mana.
  - Gnome: Contingency Plan is een ward op een bondgenoot.
  - De levels 10 en 20 per spell kloppen.
- **r.352-363 toetsen en levels 1-10:**
  - GEMETEN tegen ForeverBlock_Priest en ForeverTrainerData: Fade 8, Renew 8, Mind Blast 10 en Resurrection 10.
  - PW:S (allemaal GEMETEN):
    - cooldown 4 s;
    - Weakened Soul 15 s;
    - "spellcasting will not be interrupted by damage", wat de tekst als "hits do not slow down your casting" brengt
      (AFGELEID, gelijke betekenis).
  - Cooldowns (GEMETEN): Fade 30 s, Mind Blast 8 s.
- **r.367:**
  - Inner Fire op 12. GEMETEN: 20 charges en 10 min.
  - Cure Disease op 14. GEMETEN.
  - Psychic Scream op 14. GEMETEN: 8 s, cooldown 30 s, en "damage may interrupt".
- **r.368:**
  - Op 18: Dispel Magic. GEMETEN.
  - Op 20: Flash Heal, Holy Fire, Shackle Undead, Devouring Plague en Fear Ward. GEMETEN tegen de trainer.
  - Fear Ward: 3 min, cooldown 180 s. GEMETEN.
- **r.369** (allemaal GEMETEN, behalve wat AFGELEID heet):
  - Mind Control op 30: humanoid, 60 s, channel. Het channel-bit is gemeten met Mind Flay als controle (wel channel)
    en Smite als controle (geen channel).
  - SW:Death 32, Abolish Disease 32, Levitate 34 (met Light Feather 17056).
  - Prayer of Fortitude 48, uit Codex 17413: RequiredLevel 48, quality 3 (rare), Bonding 0, met een Holy Candle.
  - AFGELEID: met Bonding 0 kunnen andere spelers het boek verkopen.
- **r.370 blok D** (allemaal GEMETEN):
  - Mind Soothe 20: 15 s, humanoid, MaxTargetLevel 40, effect -10 yards.
  - Mind Vision 22: 60 s, channel.
  - Mana Burn 24: cast van 3 s, 0,5 shadow damage per mana.
  - Shadow Protection 30: 10 min.
  - Prayer of Spirit 60: 1 uur, met een Sacred Candle 17029. Vereist Divine Spirit rank 4 (27841), ook op 60.
- **r.371 talenten.** GEMETEN in TraitCond, het level is S+10 (AFGELEID):
  - Mind Flay, Holy Nova en Inner Focus: S 10, dus 20.
  - Penance en Silence: S 20, dus 30.
  - Shadowform en Prayer of Mending: 40.
  - Silence: cooldown 45 s, onderbreekt een cast 3 s (Wowhead).
- **r.373** geen healing in Shadowform: GEMETEN, staat in de beschrijving.
- **r.376** "Silence talent (30 at the earliest)": GEMETEN, S 20.

**Rolblok r.715-736**

- **r.717:**
  - Soul Warding 25 en Penance 30: GEMETEN (S 15 en S 20).
  - Weakened Soul 15 s: GEMETEN.
  - Holy Fire vanaf 20: GEMETEN.
- **r.719-725**, de groepsvolgorde:
  - PW:S 6, Renew 8, Penance 30, Flash Heal 20, Prayer of Healing 30, Inner Focus 20. GEMETEN.
  - De toetsen kloppen met ForeverBlock_Priest. GEMETEN.
- **r.727:**
  - Op 10: Lesser Heal, PW:S, Renew, Resurrection en Smite. GEMETEN.
  - Daarna Inner Fire 12, Cure Disease 14, Heal 16, Dispel Magic 18. GEMETEN tegen de trainer.
- **r.728:**
  - Flash Heal, Holy Fire en Fear Ward op 20: GEMETEN.
  - Inner Focus: effect -100% mana cost en +25% crit, cooldown 180 s. GEMETEN.
  - Soul Warding is passief (Attributes-bit). PW:S krijgt -4 s cooldown en -15% mana. GEMETEN.
  - Met een basis-cooldown van 4 s blijft er dus geen cooldown over (AFGELEID).
  - Het perk-deel staat bij TWIJFEL 2.
- **r.729:**
  - Penance 30: heal OF damage, cooldown 12 s. GEMETEN.
  - Prayer of Healing 30 en Divine Spirit 30. Divine Spirit is GEEN talent (geen TraitDefinition) maar komt van de
    trainer. GEMETEN.
  - Abolish Disease 32. GEMETEN.
  - Divine Aegis: S 25, dus 35 (AFGELEID). Passief, GEMETEN.
- **r.730**, het niet-PI-deel: Greater Heal op 40 neemt C over. GEMETEN.
- **r.731:**
  - Op 50: ranks van Penance (1240721), Prayer of Healing (10960), Flash Heal (10916) en Renew (10928). GEMETEN.
  - Prayer of Fortitude op 48, uit een rare boek. GEMETEN.
- **r.734** Weakened Soul per speler: AFGELEID. Het is een debuff op het doel.
- **r.735** Penance heelt of doet damage, niet beide: GEMETEN, staat in de beschrijving.
- **r.736** Prayer of Healing heelt de groep van het doel: GEMETEN, Spell 596.

## Niet gecontroleerd

- **r.357** PW:S "In Forever it does not cost a Warrior any rage (Blizzard)": niet gemeten.
- **r.369** Mind Control "only one not much above your level": het level-maximum ($s1) is niet opgelost.
- **r.369 en r.370**, channel "moving or casting stops it": het channel-bit is GEMETEN. Dat bewegen het stopt, is
  algemeen channel-gedrag (AFGELEID, niet gemeten).
- **r.373** "press Ctrl-1 again" om uit Shadowform te gaan: niet gemeten (AFGELEID).
- **Meningen en advies**, die DB2 niet kan meten:
  - r.717 "strongest at healing one person, the tank" en "guides disagree ... faster than Shadow";
  - r.370 Mana Burn "mostly a PvP spell" en het advies voor Shadow Protection;
  - r.375 Shoot zonder wand;
  - r.377 Shackle Undead alleen op Undead (AFGELEID uit de spellnaam, het doeltype is niet apart gemeten).
- **Kosten en prijzen**: niet gecontroleerd. Bijvoorbeeld of de Codex echt op de Auction House te koop is.
- **De toetsen in het spel zelf**: alleen tegen `ForeverBlock_Priest.lua` gelegd, niet in de client getest.
- **De Holy- en Shadow-banden vanaf r.737**: buiten de opdracht, niet gecontroleerd.

## PI — na 16 dec opnieuw

Zonder oordeel. Blizzard tunet Power Infusion op 16 dec (EU).

- `Modules/ForeverHowToPlay.lua:371`, het PI-deel: `Power Infusion on Q, ... 40.`
- `Modules/ForeverHowToPlay.lua:725`, het PI-deel: `Power Infusion (**Q**, from 40) on yourself or a caster`
- `Modules/ForeverHowToPlay.lua:730`, het PI-deel:
  `Power Infusion (**Q**, a talent; you need Penance first): 20% more spell damage and healing; cooldown 3 minutes.`
