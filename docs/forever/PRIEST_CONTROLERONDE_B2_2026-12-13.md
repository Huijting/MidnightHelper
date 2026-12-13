# Priest-controleronde Forever, ronde B, stuk 2 (13 dec 2026)

## Wat

Tweede, onafhankelijke controle van elke bewering over de Priest-macro's en -knoppen in WoW Forever (level 1-60).
Er is niets in de code veranderd. Het rapport van de andere helper is niet gelezen.

Gecontroleerd:
- `Modules/ForeverMacros.lua`: de PRIEST class-rijen en spec-rijen.
- `Locales/enUS.lua`: alle `FMAC_*_PRIEST_*` sleutels en de gebruikte `FHOWTO_EARLY_*` sleutels.
- `Modules/ForeverBlock_Priest.lua`: het hele bestand.
- `Modules/ForeverHowToPlay.lua`: de PRIEST EARLY-rij en de AOE-tabel, plus de Priest-classteksten die over knoppen en levels gaan.
- `Modules/ForeverBuffs.lua`: het Priest-deel.

Power Infusion is niet beoordeeld. Die staat apart onderaan in "PI — na 16 dec opnieuw".

## Bronnen

- **DB2 Forever, build 1.60.1.71346** (wago.tools, via `tools/gamedata.py`). Gemeten op 13 dec 2026. Gebruikte gegevens:
  - spellbeschrijvingen, levels, cooldowns, duur, kosten en reagents;
  - `SpellEffect`;
  - de talent-keten `TraitDefinition` → `TraitNodeEntry` → `TraitNodeXTraitNodeEntry` → `TraitNodeGroupXTraitNode` → `TraitNodeGroupXTraitCond` → `TraitCond.SpentAmountRequired`.
- **Talent-level** = SpentAmountRequired + 10. Zo rekent de addon zelf ook: Inner Focus 20, Penance 30 en Shadowform 40 kloppen allemaal met deze formule.
- **Repo-tabel** `Modules/ForeverTrainerData.lua` (stand 13 dec 2026). Die gebruik ik voor trainer-levels die ik niet zelf in DB2 heb gemeten. Dit staat per bewering apart vermeld.
- Er zijn geen webgidsen gebruikt. Alle cijfers komen uit DB2 van de huidige Forever-build.

## Telling

- FOUT: 1
- TWIJFEL: 2

---

## FOUT 1 — Vampiric Embrace komt op 25, niet op 30

Dit is één fout feit, op twee plekken.

**Waar**
- `Modules/ForeverHowToPlay.lua:371` (classtekst "What comes later", regel Talents)
- `Modules/ForeverHowToPlay.lua:770` (Shadow-tekst, regel "- 20:")

**Oude tekst**
- :371: `Vampiric Embrace on Ctrl-3, 30.`
- :770: `Then Vampiric Embrace (**Ctrl-3**, a talent) at 30: you are healed for 20% of your Shadow damage, and the rest of your group for 10%.`

**Waarom**
- GEMETEN (DB2 1.60.1.71346, 13 dec 2026): Vampiric Embrace zit in de Shadow-tab (groep 11622). De talent-keten geeft SpentAmountRequired = 15. Dat is talent-level 25.
- GEMETEN, dezelfde meting en dezelfde formule:

  | Talent | Level |
  |---|---|
  | Inner Focus | 20 |
  | Mind Flay | 20 |
  | Holy Nova | 20 |
  | Penance | 30 |
  | Silence | 30 |
  | Shadowform | 40 |
  | Prayer of Mending | 40 |

  Die zeven andere levels staan in de addon zoals hier gemeten. Alleen Vampiric Embrace wijkt af.
- AFGELEID: een voorganger-talent kan een talent niet later maken dan zijn tier, want de voorganger zit in een eerdere tier. Dus 25 is "at the earliest".
- GEMETEN, en goed: het tweede deel van :770. Vampiric Embrace heeft een duur van 30 s. De groep krijgt 10% van je Shadow-schade als heal, en jij krijgt daar 100% meer van. Dat is 20% voor jou.

**Voorstel nieuwe Engelse tekst**
- :371: `- Talents: Mind Flay (takes over key 1), Holy Nova on Shift-1 and Inner Focus on F1, 20 at the earliest. Vampiric Embrace on Ctrl-3, 25. Penance on Shift-F1 and Silence on E (your **interrupt**: it stops an enemy's spell), 30. Power Infusion on Q, Shadowform on Ctrl-1, Prayer of Mending on Ctrl-2, 40.`
  Laat het Power Infusion-stuk staan tot na 16 dec.
- :770: `Then Vampiric Embrace (**Ctrl-3**, a talent) at 25: you are healed for 20% of your Shadow damage, and the rest of your group for 10%.`
- AFGELEID: kijk of vertalingen van deze classteksten elders staan. Die moeten dan mee. Ik heb dat niet gecontroleerd.

---

## TWIJFEL 1 — Inner Focus: "cheaper" is te zwak

**Waar**
- `Locales/enUS.lua:6076` (`FMAC_S_PRIEST_INNERFOCUS`)
- de rij staat in `Modules/ForeverMacros.lua:849`

**Oude tekst**
`Inner Focus (cheaper, more crit), then Greater Heal on mouseover, else target, else you.`

**Waarom**
- GEMETEN (DB2 1.60.1.71346, 13 dec 2026): Inner Focus heeft een aura-effect 108 met waarde -100. De volgende spell kost dus helemaal geen mana. "Cheaper" klopt technisch, maar het is gratis.
- De andere teksten zeggen het al goed:
  - `FHOWTO_EARLY_IFOCUS_FMT` zegt "it costs no mana".
  - Block Ctrl-Q zegt "your next spell costs no mana".
  - `ForeverHowToPlay.lua:728` zegt "your next spell costs no mana".
- Het crit-deel ("more crit") heb ik niet zelf in DB2 nagemeten. Ik laat het staan zoals het was.

**Voorstel nieuwe Engelse tekst**
`Inner Focus (your next spell costs no mana and crits more often), then Greater Heal on mouseover, else target, else you.`

---

## TWIJFEL 2 — Renew Shift = Rank 5 werkt pas vanaf level 32

**Waar**
- `Locales/enUS.lua:6079` (`FMAC_S_PRIEST_RENEW`)
- de rij staat in `Modules/ForeverMacros.lua:856`: level 8, met `{6077:rank}` op Shift

**Oude tekst**
`Renew on the friend under your mouse, else your friendly target, else you; Shift = cheaper Rank 5.`

**Waarom**
- GEMETEN (DB2 1.60.1.71346, 13 dec 2026):
  - Renew Rank 5 (6077) kost 170 mana en wordt geleerd op level 32.
  - Rank 9 (10929) kost 365 mana.
  - "Cheaper" klopt dus.
- AFGELEID: de macro komt al op level 8. Tussen level 8 en 32 kent de speler Rank 5 nog niet. Dan doet Shift niets, of de client meldt een onbekende spell. Ik heb niet in het spel gemeten wat er precies gebeurt.

**Voorstel nieuwe Engelse tekst**
`Renew on the friend under your mouse, else your friendly target, else you; Shift = cheaper Rank 5 (from level 32).`

---

## Gecontroleerd en goed

Alle punten met GEMETEN komen uit DB2 Forever 1.60.1.71346, gemeten op 13 dec 2026, tenzij er iets anders bij staat.

### Levels en talenten

- **Levels van de macro-rijen**: GEMETEN. De `level`-waarde van elke Priest-rij in `ForeverMacros.lua` klopt met het spell-level van `need`:

  | Rij | Level |
  |---|---|
  | flashheal | 20 |
  | dispel | 18 |
  | pwshield | 6 |
  | penance | 30 |
  | swpain | 4 |
  | fortitude | 1 |
  | spirit | 30 |
  | res | 10 |
  | shackle | 20 |
  | innerfocus | 40 (via Greater Heal 2060 op 40) |
  | prayerheal | 30 |
  | mending | 40 |
  | renew | 8 |
  | holynova | 20 |
  | silence | 30 |
  | mindflay | 20 |
  | shadowform | 40 |

- **Talent-levels in de addon**: GEMETEN met de Trait-keten:
  - Inner Focus 20, en `talentLevel = 20` op `ForeverMacros.lua:849` klopt.
  - Mind Flay 20 en Holy Nova 20.
  - Penance 30 en Silence 30. Block E zegt "talent, 30".
  - Shadowform 40 en Prayer of Mending 40.
  - Zo staat het in `ForeverHowToPlay.lua:341, 371, 376, 721, 725, 728-730, 738, 741, 744, 749, 751, 759, 765, 771-772`. Vampiric Embrace is de uitzondering, zie FOUT 1.
- **Tabs**: GEMETEN.
  - Prayer of Mending zit in Holy (11615). Block Ctrl-2 "Holy talent" klopt.
  - Vampiric Embrace, Silence en Mind Flay zitten in Shadow (11622). Block Ctrl-3 "Shadow talent" klopt.
  - Inner Focus en Penance zitten in Discipline (11608).
- **Divine Spirit (14752)**: GEMETEN. Er is geen `TraitDefinition`-rij, dus het is geen talent en `talent = false` klopt. Positieve controle: 9 andere spells gaven in dezelfde run wel een rij.
- **Abolish Disease op 32**: GEMETEN in de repo-tabel (`ForeverTrainerData.lua:747`, l=32, id 552). Het staat zo in:
  - `FMAC_C_PRIEST_DISPEL` (enUS:6147, "from 32");
  - `ForeverHowToPlay.lua:369, 729, 750`.
- **Shadow Word: Death op 32**: GEMETEN in de repo-tabel (`ForeverTrainerData.lua:751`, l=32, id 1309595). Het staat zo in `ForeverHowToPlay.lua:369, 767, 771`.
- **Devouring Plague op 20**: GEMETEN in de repo-tabel (`ForeverTrainerData.lua:699`, l=20, id 2944). Het staat zo in `ForeverHowToPlay.lua:368, 770`.

### Spells, effecten en cooldowns

- **Prayer of Healing**: GEMETEN. Het heelt het doelwit en diens party, binnen bereik van het doelwit. Deze teksten kloppen:
  - `FMAC_S_PRIEST_PRAYERHEAL` (enUS:6077);
  - Block Shift-2 "AoE heal for a group";
  - `ForeverHowToPlay.lua:736, 755`.
- **Mind Blast**: GEMETEN. De cooldown is 8000 ms. Block 3 "8 s cooldown" klopt.
- **Penance**: GEMETEN. De cooldown is 12000 ms, en het doelwit mag elk wezen zijn: een vriend wordt geheeld, een vijand geraakt. Deze teksten kloppen:
  - `FMAC_C_PRIEST_PENANCE` (enUS:6149);
  - Block Shift-Q "every 12 s (talent)";
  - `ForeverHowToPlay.lua:729, 735`.
- **Inner Focus**: GEMETEN. De cooldown is 180 s, de volgende spell is gratis (aura 108, -100). Deze teksten kloppen:
  - Block Ctrl-Q;
  - `FHOWTO_EARLY_IFOCUS_FMT` (enUS:9156);
  - `ForeverHowToPlay.lua:728` "cooldown 3 minutes".
- **Vampiric Embrace**: GEMETEN. Duur 30 s, cooldown 30 s, groep 10%, jij 20%. Deze teksten kloppen:
  - `FHOWTO_EARLY_VEMBRACE_FMT` (enUS:9212);
  - Block Ctrl-3 "your damage heals your group".
- **Shadow Word: Death**: GEMETEN. Als het doelwit blijft leven, verlies je 30% van je maximale health. De cooldown is 18 s.
  - `FHOWTO_EARLY_SWDB_FMT` (enUS:9161) klopt. "of your own health" is wat vaag, want het gaat om je maximale health. Dat is klein.
  - Block Shift-4 "only when it will kill" klopt.
- **Psychic Scream**: GEMETEN. Duur 8 s, cooldown 30 s, schade kan het beëindigen. `FHOWTO_EARLY_PANIC_FMT` (enUS:9165) en `ForeverHowToPlay.lua:367` kloppen.
  - "while running they can pull more enemies" is AFGELEID. Dat is gewoon spelgedrag.
- **Shackle Undead**: GEMETEN. Rank 1 duurt 30 s, één doelwit tegelijk, en elke schade bevrijdt het. `FHOWTO_EARLY_SHACKLE_FMT` (enUS:9230) en Block Shift-V kloppen.
  - Macro shackle: `/focus` plus `[@focus,harm,nodead]`. Dat past bij "één doelwit tegelijk". AFGELEID.
- **Fear Ward**: GEMETEN. De volgende Fear mislukt. Duur 180 s, cooldown 180 s. `FHOWTO_EARLY_FEARWARD_FMT` (enUS:9229) en `ForeverHowToPlay.lua:368` kloppen.
  - "every race" is AFGELEID: de trainer-tabel heeft geen ras-veld.
- **Resurrection**: GEMETEN. Je kunt het niet in een gevecht casten. `FMAC_C_PRIEST_RES` (enUS:6175) "Not in a fight." en Block Ctrl-R "out of combat" kloppen.
- **Fade**: GEMETEN. Duur 10 s, cooldown 30 s. `FHOWTO_EARLY_AGGRO_PRI_FMT` (enUS:9155) klopt.
  - "Alone it does not help" is AFGELEID. De bron is de code-commentaar "Icy Veins Holy"; ik heb die niet opnieuw gelezen.
- **Silence**: GEMETEN. Duur 5 s, cooldown 45 s, het onderbreekt. Deze teksten kloppen:
  - `FMAC_S_PRIEST_SILENCE` (enUS:6081);
  - Block E;
  - `ForeverHowToPlay.lua:771` "cooldown 45 seconds".
- **Shadowform**: GEMETEN. Geen heal-spells in de vorm. Deze teksten kloppen:
  - `FMAC_S_PRIEST_SHADOWFORM` (enUS:6083) "to heal";
  - `ForeverHowToPlay.lua:341, 373`.
- **Holy Nova**: GEMETEN. Het raakt vijanden en heelt party-leden.
  - Rank 1 kost 185 mana. Rank 5 (27801) kost 750 mana.
  - `FMAC_S_PRIEST_HOLYNOVA` (enUS:6080) "for little mana" klopt.
  - Block Shift-1 klopt.
  - `ForeverHowToPlay.lua:744, 757` "costs a lot of mana" klopt voor de hoge rank.
- **Mind Flay**: GEMETEN. Het is een channel die ook vertraagt.
  - `FMAC_S_PRIEST_MINDFLAY` (enUS:6082) gebruikt `[nochanneling]`. Dat het de channel niet herstart is AFGELEID uit de macrovoorwaarde.
- **Prayer of Mending**: GEMETEN. Het springt over, de cooldown is 10 s, het is een Holy-talent op 40.
  - `FMAC_S_PRIEST_MENDING` (enUS:6078) en Block Ctrl-2 kloppen.
  - Klein: de tekst noemt alleen "damage". Ik heb niet nagemeten of ook iets anders de heal laat afgaan. Niet aangepast.
- **Devouring Plague**: GEMETEN. Het heelt de caster. Block Shift-3 "it also heals you" klopt.
- **Dispel Magic**: GEMETEN. Het haalt schadelijke magie van een vriend, of goede magie van een vijand. `FMAC_C_PRIEST_DISPEL` (enUS:6147) en Block Shift-X kloppen.

### Buffs en kaarsen

- **Prayer of Fortitude en Prayer of Spirit**: GEMETEN.

  | Spell | Level | Reagent | Mana | Duur |
  |---|---|---|---|---|
  | Prayer of Fortitude 21562 | 48 | Holy Candle 17028 | 2600 | 1 uur |
  | Prayer of Fortitude 21564 | 60 | Sacred Candle 17029 | 3400 | — |
  | Prayer of Spirit 27681 | 60 | Sacred Candle | 1940 | — |

  Deze teksten kloppen:
  - `FMAC_C_PRIEST_FORTITUDE` (enUS:6167);
  - `FMAC_C_PRIEST_SPIRIT` (enUS:6168);
  - het commentaar op `ForeverBlock_Priest.lua:44` ("a Holy Candle and 2600 mana");
  - `ForeverHowToPlay.lua:369, 731, 752, 773` ("at 48", "costs a Holy Candle").
- **ForeverBuffs COVER_EQUIV**: GEMETEN in `SpellEffect`. Gemeten op 13 dec 2026, job-regel teruggelezen.
  - 21562 en 10937 geven allebei aura 29, misc 2 (Stamina), +56.
  - 21564 en 10938 geven allebei +70.
  - `[21562] = 10937, [21564] = 10938` en "56 / 70 Stamina" kloppen. Prayer of Fortitude dekt dus Power Word: Fortitude (regels 34-37, 636-645).

### Macro's en knoppen (AFGELEID)

- **Block-knop Shadowform (Ctrl-1)**: "press again to leave it". AFGELEID.
  - De block-engine zet een gewone spell neer (`ForeverBlock.lua:1314-1317`, PickupSpell), zonder `bang`.
  - De FMAC-macro (`noform:1`, Shift = cancelaura) is een andere knop. "pressing again keeps it" is daar AFGELEID uit `[nomod,noform:1]`.
  - Ze spreken elkaar dus niet tegen. Wel in het spel testen, zie "Niet gecontroleerd".

## Niet gecontroleerd

- **In het spel**:
  - of `{id:rank}` echt `Name(Rank N)` geeft dat Forever accepteert;
  - of `noform:1` Shadowform is;
  - of een tweede druk op gewone Shadowform de vorm uitzet;
  - wat Shift doet bij Renew vóór level 32.
- `ForeverBlock_Priest.lua:10`: "form 28, BonusActionBar 0 (DB2 70790)".
- AOE-claim "no Mind Sear in Forever" (`ForeverHowToPlay.lua`, AOE_ORDER), en de Eureka-spell 1259823 (regel 2459).
- De ras-spellnamen in X, Shift-R en Shift-E (Block regels 37, 40, 53, 76, 85, 87).
- Getallen en eisen in de classteksten die ik niet heb nagemeten:
  - Shadowform "10% more Shadow damage, half cost, 15% less physical damage" (:772);
  - Weakened Soul 15 s (:717);
  - Soul Warding, Holy Binding, Spirit of Redemption, Divine Aegis, Spiritual Healing en Darkness (passieve talenten en hun levels);
  - Improved Mind Flay "last tick is the strongest" (:777);
  - Devouring Plague "cooldown 24 seconds" (:770);
  - Levitate op 34 en de Light Feather;
  - Inner Fire "20 hits or 10 minutes" (:367);
  - de details van Mind Soothe, Mind Vision, Mana Burn en Shadow Protection (:370);
  - Prayer of Mending "up to 5 times" (:751);
  - de voorganger-eisen "you need Spirit of Redemption / Vampiric Embrace / Penance first" (:730, :751, :772);
  - "from a rare book, Codex: Prayer of Fortitude" (:369, :731, :752, :773);
  - het crit-deel van Inner Focus.
- Andere talen dan enUS.

## PI — na 16 dec opnieuw

Hier staat geen oordeel. Dit zijn alleen de plekken.

- `Modules/ForeverMacros.lua:845`: rij powerinfuse (`need = 10060, level = 40, talent = true`).
  - Info zonder oordeel: de Trait-keten gaf op 13 dec 30 punten, dus level 40.
- `Locales/enUS.lua:6075`: `FMAC_S_PRIEST_POWERINFUSE`.
- `Locales/enUS.lua:9157`: `FHOWTO_EARLY_PINF_FMT` "Hard fight? %s (%s) on yourself or a caster."
- `Modules/ForeverBlock_Priest.lua:31`: Q = Power Infusion.
- `Modules/ForeverBlock_Priest.lua:71`: keys12 Q "big cooldown: more spell damage and healing (talent)".
- `Modules/ForeverHowToPlay.lua:2753-2754`: commentaar "Inner Focus / Power Infusion (3 min cooldowns)".
- `Modules/ForeverHowToPlay.lua:2768`: situ-rij Power Infusion.
- `Modules/ForeverHowToPlay.lua:371`: "Power Infusion on Q, ..., 40".
- `Modules/ForeverHowToPlay.lua:725`: "Power Infusion (**Q**, from 40) on yourself or a caster".
- `Modules/ForeverHowToPlay.lua:730`: "Power Infusion (**Q**, a talent; you need Penance first): 20% more spell damage and healing; cooldown 3 minutes".
