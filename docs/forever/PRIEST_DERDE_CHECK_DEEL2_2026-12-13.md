# Priest-controleronde Forever: beslissende derde check, deel 2 (13 dec 2026)

Build: WoW Forever 1.60.1.71346. Niets in de code veranderd. Niets onder `docs/` gelezen.
Niet beoordeeld: Power Infusion (tuning 16 dec) en Vampiric Embrace (staat al op 25).

Bronnen:
- DB2 via `tools/gamedata.py` (wago.tools, `--game forever`, build 1.60.1.71346), via de voordeur, 13 dec 2026.
  Tabellen: SpellName, Spell, SpellEffect, SpellLevels, SkillLineAbility, SpellRadius, TraitTree 1114 (TraitNode,
  TraitNodeEntry, TraitDefinition, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond,
  TraitCond), TraitCurrency, TraitCurrencySource, QuestV2.
  `TraitNodeXTraitCond` gaf HTTP 400 bij wago voor deze build; de poorten komen via `TraitNodeGroupXTraitCond`.
- Wowhead Forever quest- en spell-tooltips (JSON via gamedata.py), 13 dec 2026.
- Code gelezen (alleen lezen): `Modules/ForeverHowToPlay.lua`, `Modules/ForeverTalentNext.lua`,
  `Modules/ForeverMacros.lua`, `Modules/ForeverClassQuests.lua`, `Locales/enUS.lua`.

---

## Punt 1. Prayer of Healing "heals your group"

**Waar:** `Modules/ForeverHowToPlay.lua` r.369 (levels-tab, Priest-blok). Ter vergelijking r.736.

**Oud (r.369):** `- 30: Prayer of Healing on Shift-2 (heals your group), Mind Control on Shift-F ...`

**Oud (r.736):** `- Prayer of Healing on the wrong player. It heals the group of the player you pick.`

**Besluit:** r.369 FOUT. r.736 KLOPT.

**Waarom:**
- GEMETEN (DB2 Spell, Forever 1.60.1.71346, 13 dec 2026): Prayer of Healing rank 1 (spell 596) heeft als tekst
  "heals the target and their party ... Party members must be within $a1 yards of target". De hogere ranks hebben
  dezelfde tekst. SpellLevels BaseLevel 30, dus "30" in r.369 klopt.
- GEMETEN (zelfde bron): ter controle staat bij Holy Nova een gebied rond de caster, en bij Prayer of Fortitude
  "all party and raid members". Prayer of Healing is dus echt "doel plus diens groep, gemeten vanaf het doel".
- AFGELEID: in een gewone groep van 5 is de groep van je doel ook jouw groep. Het verschil zit in een raid (je kiest
  dan welke subgroep) en in het bereik: dat telt vanaf het doel, niet vanaf jou. "heals your group" is dus te kort en
  spreekt r.736 tegen.

**Nieuwe tekst (r.369, alleen het stukje tussen haakjes):**
`- 30: Prayer of Healing on Shift-2 (heals the player you pick and their group), Mind Control on Shift-F ...`

---

## Punt 2. Talented-perk

### A1. Noemt het classblok (r.371) de perk niet?

**Waar:** `Modules/ForeverHowToPlay.lua` r.371 (levels-tab), plus de start-tab r.341 en r.376.

**Oud (r.371):** `- Talents: Mind Flay (takes over key 1), Holy Nova on Shift-1 and Inner Focus on F1, 20 at the earliest. Vampiric Embrace on Ctrl-3, 25. Penance on Shift-F1 and Silence on E (...), 30. Power Infusion on Q, Shadowform on Ctrl-1, Prayer of Mending on Ctrl-2, 40.`

**Oud (r.341, start-tab):** `Later it can choose **Shadowform** (a talent, level 40 at the earliest)`

**Oud (r.376, start-tab):** `The Priest only gets one from the Silence talent (30 at the earliest)`

**Besluit:**
- A1 als bevinding: FOUT. De perk-uitleg staat er wel, direct onder r.371.
- Wel een kleine FOUT in de start-tab: r.341 en r.376 noemen "at the earliest" zonder de perk.

**Waarom:**
- GEMETEN (code gelezen, 13 dec 2026): `ForeverHowToPlay.lua` r.2279-2284 en r.4786-4788 hangen
  `FHOWTO_TALENTED_NOTE` (en bij een perk-rank `FHOWTO_TALENTED_RANK_FMT`) aan met `tab = "levels"`. `ClassTab`
  r.2391-2402 zet "What comes later" in de levels-tab. De perk-zin komt dus direct na r.371 in beeld.
- GEMETEN (`Locales/enUS.lua` r.9007): "The talent levels above count your first talent point at level 10. The Legacy
  perk Talented gives talent points sooner: up to 5 levels earlier." En r.9283: "... You have the Legacy perk Talented
  at rank %d: your talents come that many levels sooner."
- GEMETEN (code): die note gaat alleen naar de levels-tab. De start-tab (r.341, r.376) heeft geen perk-zin.
- AFGELEID: een speler met de perk die alleen de start-tab leest, ziet "40 at the earliest" en "30 at the earliest",
  terwijl het voor hem tot 5 levels eerder kan.

**Nieuwe tekst (r.341):** `(a talent, level 40 at the earliest, or up to 5 levels sooner with the Talented perk)`

**Nieuwe tekst (r.376):** `(30 at the earliest, or up to 5 levels sooner with the Talented perk)`

r.371 zelf: geen wijziging nodig.

### B1. Geldt "a perk can bring them up to 5 levels sooner" (r.728 / r.749) voor alle Priest-talenten?

**Waar:** `Modules/ForeverHowToPlay.lua` r.728 en r.749 (dezelfde zin staat bij Warrior op r.638).

**Oud:** `Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.`

**Besluit:** KLOPT, ook voor talenten met een eigen SpellLevels.

**Waarom:**
- GEMETEN (DB2 TraitCond, tree 1114, 13 dec 2026): alle 19 conds van de Priest-boom zijn puntpoorten in currency 3820
  (punten uitgegeven in een node-groep, dus de rijen erboven in dezelfde tab). RequiredLevel is 0 in alle 19, en ook
  in alle 171 TraitCond-rijen van deze build. Er is dus geen levelpoort in de boom.
- GEMETEN (DB2 TraitCurrencySource, currency 3820): 51 gewone punten op level 10 t/m 60. Talented geeft per rank één
  extra punt: rank 1 rij 37163 op level 9 (entry 136852), rank 2 rij 37164 op level 8 (137374), rank 3 rij 37165 op
  level 7 (137373), rank 4 rij 37166 op level 6 (137372), rank 5 rij 37167 op level 5 (137371). TraitCurrency 3820
  heeft SourcedMax 51.
- AFGELEID (rekenen): met rank r krijg je elk punt precies r levels eerder; het plafond van 51 bereik je op 60-r.
  Elke puntpoort gaat dus r levels eerder open, maximaal 5.
- GEMETEN (DB2 SpellLevels): sommige talenten hebben een eigen SpellLevels, bijvoorbeeld Mind Flay 15407 (Base 20),
  Holy Nova 15237 (20), Vampiric Embrace 15286 (30), Penance 402174 (30), Power Infusion 10060 (40), Prayer of Mending
  401859 (40). Inner Focus 14751, Silence 15487 en Shadowform 15473 hebben er geen.
- AFGELEID (precedent): SpellLevels houdt een talent niet tegen. Stormstrike (SpellLevels 40) staat sinds 12 dec op 25
  en Vampiric Embrace (SpellLevels 30) sinds 13 dec op 25, allebei op basis van de puntpoort (zie
  `ForeverTalentNext.lua` r.45-51). Dan geldt de perk-verschuiving ook voor Mind Flay, Holy Nova, Penance en Prayer of
  Mending. Voorbeeld: Mind Flay op level 15 met Talented rank 5.
- Rest-onzekerheid: AFGELEID, niet in de game getest met een perk-character. Het precedent komt uit de game-test van
  Stormstrike en de VE-gidsen, niet uit een test met de perk.

**Nieuwe tekst:** geen (KLOPT).

---

## Punt 3. "You get both from a quest, not from the trainer" (r.344)

**Waar:** `Modules/ForeverHowToPlay.lua` r.344 (start-tab, Priest).

**Oud:** `Every Priest race has two Priest spells of its own: one at level 10 and one at level 20. You get both from a quest, not from the trainer. MH puts them on **X** and **Shift-R** ...`

**Besluit:** KLOPT voor het leren van de spell (rank 1). Een kleine verfijning is optioneel.

**Waarom:**
- GEMETEN (DB2 SkillLineAbility + SpellEffect, 13 dec 2026): elke rank 1 van deze race-spells heeft een
  SkillLineAbility-rij met een RaceMask én een eigen "teach"-spell (Effect 36). Positieve controle: Mind Flay, Shadowform,
  Renew 139 en Smite 585 hebben géén teach-spell. De zoekmethode vindt dus wel iets als het er is.
- GEMETEN (Wowhead Forever quest-tooltips, 13 dec 2026): alle 13 quests bestaan: 94773 en 94774 Divine Grace (94774:
  "Speak to High Priestess Laurena in Stormwind"), 5676 Arcane Feedback, 5639 Desperate Prayer, 5641 Chastise, 94817
  Confounding Flash, 94818 Contingency Plan, 5627 Stars of Elune, 5672 Elune's Grace, 5652 Hex of Weakness, 5680
  Shadowguard, 5658 Touch of Weakness, 5679 Dark Sacrifice. De quest-teksten zeggen "I would teach you ... spell / lesson".
  QuestV2 heeft ook rijen voor deze quests.
- GEMETEN (DB2): de meeste race-spells hebben hogere ranks mét SkillLineAbility-rij en zónder teach-spell: Divine Grace,
  Desperate Prayer en Starshards R2-R7 (18 t/m 58); Feedback, Chastise, Contingency Plan en Dark Sacrifice R2-R5
  (30 t/m 60); Hex of Weakness en Touch of Weakness R2-R6 (20 t/m 60); Shadowguard R2-R6 (28, 36, 44, 52, 60).
  Confounding Flash en Elune's Grace hebben maar één rank.
- AFGELEID: hogere ranks zonder teach-spell volgen hetzelfde patroon als gewone trainer-spells (Renew- en
  Mind Blast-ranks hebben ook geen teach-spell). Die hogere ranks koop je dus vermoedelijk bij de trainer. Niet in de
  game getest.
- GEMETEN (code): r.28 zegt al algemeen "You buy new ranks from your class trainer as you level up." De zin op r.344 is
  dus niet echt fout; hij gaat over het leren van de spell. Zelfde opbouw als Warlock r.440 (Inferno "from a class
  quest ..., not from the trainer").

**Nieuwe tekst:** geen verplichte wijziging (KLOPT). Optioneel, als de bouwchat het scherper wil:
`You learn both from a quest, not from the trainer. Their higher ranks you buy from the trainer, like your other spells.`
Let op: het trainer-deel is AFGELEID (DB2-patroon), niet in de game getest. Confounding Flash en Elune's Grace hebben
geen hogere ranks.

---

## Punt 4. MH's Shadow-volgorde zet Wand Specialization 2 eerst

**Waar:** `Modules/ForeverTalentNext.lua` r.374-378 (Shadow-volgorde, bron MMOJUGG 13 nov 2026) tegenover de tekst
`ForeverHowToPlay.lua` r.371 ("20 at the earliest", Shadowform "40") en r.341 ("level 40 at the earliest").

**Oud (volgorde):** Wand Specialization 2 (Discipline), Spirit Tap 5, Improved Shadow Word: Pain 2, Shadow Focus 3,
Mind Flay 1, Improved Mind Flay 2, Improved Mind Blast 2, Vampiric Embrace 1, Shadow Weaving 3, Shadow Focus 4,
Devouring Contagion 2, Shadow Focus 5, Improved Mind Blast 4, Darkness 5, Shadowform 1, dan de rest.

**Oud (note bij die volgorde, r.376-377):** `This order takes Vampiric Embrace at 27, the game's own data says 30: if the game refuses it, MH names the next talent.`

**Besluit:** de tekst KLOPT als spel-feit ("at the earliest"). Naast MH's eigen volgorde is hij wel misleidend.
Advies: pas de volgorde aan, niet de tekst. Dat is een keuze voor Rob/bouwchat, omdat het afwijkt van MMOJUGG.

**Waarom:**
- GEMETEN (DB2 tree 1114): Mind Flay 15407 (node 105826) zit in groep 12773 met een poort van 10 punten; Vampiric Embrace
  15286 groep 12772, 15 punten; Shadowform 15473 (node 105817) groep 11622, 30 punten. De Shadow-groepen zijn 11622 en
  12770-12774.
- GEMETEN (DB2): Wand Specialization 14524 (node 105850) staat in de Discipline-tab (x1620, groepen 11608 en
  12760-12764). Punten daarin tellen niet mee voor de Shadow-poorten.
- AFGELEID (rekenen, eerste punt op 10, daarna 1 per level): zonder Wand komt Mind Flay als 11e punt op 20, VE als 16e
  punt op 25 en Shadowform als 31e punt op 40. Met Wand 2 eerst schuift alles 2 levels op: Mind Flay 22, VE 27,
  Shadowform 42.
- GEMETEN (code): de note in de volgorde zegt zelf al "This order takes Vampiric Embrace at 27". Dat past bij de
  berekening hierboven.
- AFGELEID: de spelregel klopt dus ("at the earliest" = 20 / 40). Maar wie MH's knop "volgende talent" volgt, krijgt
  Mind Flay pas op 22 en Shadowform op 42.

**Advies (geen codewijziging nu):**
1. Voorkeur: zet Wand Specialization 2 ná Shadowform in de Shadow-volgorde. Dan klopt de tekst ook voor MH's eigen
   pad (Mind Flay 20, VE 25, Shadowform 40). Nadeel: wijkt af van de MMOJUGG-volgorde.
2. Alternatief (volgorde laten staan), een extra regel in de levels-tab:
   `MH's own order gets Mind Flay at 22, Vampiric Embrace at 27 and Shadowform at 42, because it takes Wand Specialization first.`
3. Los daarvan: de note op r.376-377 is verouderd. "the game's own data says 30" botst met het besluit van 13 dec
   (VE op 25, SpellLevels houdt talenten niet tegen). Voorstel bij keuze 1:
   `Every guide levels as Shadow; Icy Veins and Mobalytics stay Discipline-heavy until 40, then respec. Wand Specialization is moved after Shadowform so Mind Flay, Vampiric Embrace and Shadowform come at 20, 25 and 40.`
   Bij keuze 2:
   `Every guide levels as Shadow; Icy Veins and Mobalytics stay Discipline-heavy until 40, then respec. This order takes Wand Specialization first, so Vampiric Embrace comes at 27.`
   Ook de comment op r.827 ("Vampiric Embrace (27 vs 30)") is daarmee verouderd; dat is alleen een code-comment.

---

## Kort

| Punt | Besluit | Nieuwe tekst |
|---|---|---|
| 1 PoH r.369 | FOUT (r.736 KLOPT) | `(heals the player you pick and their group)` |
| 2 A1 r.371 | FOUT als bevinding: perk-note staat direct onder r.371 | geen |
| 2 start-tab r.341 / r.376 | kleine FOUT | `level 40 at the earliest, or up to 5 levels sooner with the Talented perk` / `30 at the earliest, or up to 5 levels sooner with the Talented perk` |
| 2 B1 r.728 / r.749 | KLOPT | geen |
| 3 r.344 | KLOPT | optioneel: `... Their higher ranks you buy from the trainer, like your other spells.` (trainer-deel AFGELEID) |
| 4 Shadow-volgorde | tekst KLOPT, volgorde misleidend | advies: Wand Specialization na Shadowform; anders regel "MH's own order gets Mind Flay at 22, Vampiric Embrace at 27 and Shadowform at 42"; note r.376-377 verouderd |
