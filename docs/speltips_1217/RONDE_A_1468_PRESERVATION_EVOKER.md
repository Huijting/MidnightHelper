# Ronde A - speelkaart 1468 Preservation Evoker - patch 12.1.7 (interface 120107)

Gemaakt: 14 dec 2026. Alleen gelezen en gemeten. Geen code of locales veranderd.
Kaarttekst: `Locales/enUS.lua` regels 2515-2532. Instellingen: `Modules/PlayCards.lua` regels 440-448.

## Legenda

- **GEMETEN**: ik heb het zelf gezien in een bron met naam en datum (gids, DB2-tabel of code).
- **AFGELEID**: ik heb het beredeneerd uit gemeten dingen. Niet zelf gezien.
- **NIET GEMETEN**: ik heb het niet kunnen controleren. Een lege zoekactie bewijst niets.

Alle DB2-metingen: build **12.1.7.71423**, map `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`,
direct gelezen met Grep/Read (niet via `_probe.py`).

## Uitslag

| Sleutel | Uitslag | Kort |
|---|---|---|
| IDEA | OK | Eerst Echo zetten, dan één heal die naar iedereen met Echo kopieert. Klopt met Method en Icy Veins. |
| EASY | OK | Temporal Anomaly op cooldown, Dream Breath op rang 1, Living Flame op de vijand. Alle drie gemeten. |
| S1 | OK | Temporal Anomaly op cooldown; schild + Echo op tot 5 mensen. |
| S2 | OK | Dream Breath op rang 1; op level 90 geeft hij altijd Merithra's Blessing (apex rang 4). |
| S3 | OK | Essence naar Echo; Essence Burst naar Emerald Blossom. Letterlijk in beide gidsen. |
| S4 | OK | Merithra's Blessing is een sterkere Reversion; Echo kopieert hem. |
| S5 | OK | Verdant Embrace voor één persoon; Living Flame op de vijand; Fire Breath op max rang voor Essence Burst. |
| AOE | TWIJFEL | Stasis bewaart **3** heals. De kaart noemt er maar 2. Gidsen: Dream Breath, Dream Breath, Temporal Anomaly. |
| MISTAKE | OK | Living Flame geeft 80% van zijn mana terug als hij een vijand raakt. Gemeten in DB2. |
| HERO1 | OK | Flameshaper is "best choice" (Icy Veins); 2 charges Dream Breath gemeten in DB2. |
| HERO2 | OK | Tip the Scales en Verdant Embrace geven haste bij Chronowarden. Gemeten in DB2. |
| W1 | OK | Lijn naar voren, schild, zwakkere Echo op de eerste 5, kost geen Essence. Alles gemeten. |
| W2 | OK | "Totale healing blijft gelijk, welke rang ook" staat letterlijk in Method. |
| W3 | OK | Echo 2 Essence, Emerald Blossom 3; Emerald Blossom gebruikt Echo niet op. |
| W4 | OK | Heelt het doel en springt naar 4 anderen. DB2 en Method. |
| W5 | OK | Verdant Embrace vliegt (niet met Dream Simulacrum); Living Flame geeft mana terug en kan Essence Burst geven. |
| WAOE | OK | Echo eerst, heal daarna; Rewind en Dream Flight kloppen met DB2. |
| TERMS | TWIJFEL | Feitelijk goed, maar de zin "{SPELL:364343} gives a full {SPELL:364343}" is dubbelop. Er hoort geen ander id. |

Totaal: **16 OK, 0 FOUT, 2 TWIJFEL** (18 sleutels, met EASY).

### Quiz (GetPlayCardQuiz)

Alle 6 quizstappen zijn **OK** (GEMETEN in de code `Modules/PlayCards.lua` regels 624-727 en in de kaarttekst):

| Stap | Antwoord | Waarom OK |
|---|---|---|
| S1 | 373861 Temporal Anomaly | geen override, dus de laatste (en enige) spell; staat 1x; naam niet als los woord. |
| S2 | 355936 Dream Breath | geen override, laatste en enige spell; 1x; naam niet als los woord. |
| S3 | 364343 Echo | quizAnswer [3]; 1x; geen los woord "Echo" in S3. |
| S4 | 1256577 Merithra's Blessing | quizAnswer [4]; 1x; naam niet als los woord. Reversion staat als tag in de stap, dus valt af als fout antwoord. |
| S5 | 360995 Verdant Embrace | quizAnswer [5]; 1x; naam niet als los woord. |
| AOE | 363534 Rewind | quizAnswer AOE; 1x; naam niet als los woord. |

Kleine dingen, geen fout (AFGELEID uit de code):
- S2 heeft "Merithra's Blessing" als losse tekst. S3 heeft "Essence Burst" als losse tekst. S1 en S4 hebben "Echo" als
  losse tekst. De quiz sluit alleen spells uit die als **tag** in de stap staan. Zo'n spell kan dus als fout
  antwoord verschijnen terwijl zijn naam in de vraag staat. Dat verraadt het goede antwoord niet. Het kan wel even
  verwarren.

Alle 15 spell-ids op de kaart bestaan in 12.1.7 met de juiste naam (GEMETEN, DB2 SpellName, build 12.1.7.71423):
373861 Temporal Anomaly, 355936 Dream Breath, 361469 Living Flame, 364343 Echo, 355913 Emerald Blossom,
366155 Reversion, 1256577 Merithra's Blessing, 360995 Verdant Embrace, 369297 Essence Burst, 357208 Fire Breath,
363534 Rewind, 370537 Stasis, 359816 Dream Flight, 370553 Tip the Scales, 1291636 Temporal Barrier.

De twee TWIJFELs: AOE is een quizstap, maar het voorstel houdt Rewind 1x in de stap. **quizAnswer hoeft niet te veranderen.**

## Per TWIJFEL

### AOE - TWIJFEL

- **Kaart zegt:** "Before big group damage: Echo on many people. Whole group drops fast: {SPELL:363534}. Took {SPELL:370537} (the guides' usual pick over {SPELL:359816})? Press it, cast {SPELL:355936} and {SPELL:373861}, then press it again when the damage hits."
- **Wat klopt:**
  - Stasis bewaart 3 heals. GEMETEN, DB2 Spell 370537: "Causes your next ${$s1*3} helpful spells to be duplicated and stored in a time lock. You may reactivate Stasis any time within $s2 sec".
  - De gidsen stoppen er 3 spells in. GEMETEN:
    - Method (2 dec 2026, 12.1.7), raid: "The strongest Stasis combo is Dream Breath → Dream Breath → Temporal Anomaly."
    - Icy Veins (30 nov 2026, 12.1.7), Flameshaper raid: "Activate Stasis and cast Dream Breath. Cast your second Dream Breath charge.. Cast Temporal Anomaly as your final Stasis spell."
    - Icy Veins (30 nov 2026), Chronowarden: "Dream Breath, Temporal Anomaly, and then either Emerald Blossom or Echo."
    - Icy Veins (30 nov 2026), Mythic+: Dream Breath, Temporal Anomaly, dan "Merithra's Blessing or Verdant Embrace".
  - De kaart noemt er maar 2. Met 2 spells kun je Stasis wel loslaten (de tekst zegt "any time"), maar dan mis je de derde heal. AFGELEID.
  - "The guides' usual pick over Dream Flight" klopt. GEMETEN:
    - Method (2 dec 2026): "Right now, Stasis looks like the default choice on most raid fights." En: "Dream Flight can still be a good choice depending on the fight."
    - Icy Veins (30 nov 2026): raid-prioriteit begint met "Keep Stasis on cooldown".
    - Stasis en Dream Flight zijn één keuzeknoop (node 93267, type 2). GEMETEN in DB2 TraitNode.
  - "Before big group damage: Echo on many people" klopt. GEMETEN, Method (2 dec 2026): "Before known damage events, build an Echo ramp by placing Echoes ahead of time".
  - Rewind klopt. GEMETEN, DB2 Spell 363534: "Rewind $s3% of damage taken in the last $s2 seconds by all allies within $a1 yds".
- **Voorstel enUS** (alleen de Stasis-zin anders; Flameshaper is de beste keuze dit seizoen, zie HERO1):
  `"Before big group damage: Echo on many people. Whole group drops fast: {SPELL:363534}. Took {SPELL:370537} (the guides' usual pick over {SPELL:359816})? Press it, then cast 3 heals: {SPELL:355936}, {SPELL:355936} again and {SPELL:373861}. Press it again when the damage hits."`
  - Zonder 2 charges (Chronowarden) gaat Dream Breath twee keer niet. Wil de bouwchat beide hero-keuzes dekken, dan:
    `"... Press it, then cast 3 heals: {SPELL:355936}, {SPELL:373861} and one more ({SPELL:355936} again if you have 2 charges). Press it again when the damage hits."`
- **quizAnswer:** verandert niet. AOE = 363534 Rewind, staat ook in het voorstel 1x. Dream Breath 2x is geen probleem, want Dream Breath is niet het antwoord.

### TERMS - TWIJFEL (vorm, geen feitfout)

- **Kaart zegt:** "{SPELL:364343} is a bronze mark on a friend. The next heal you cast (not an Essence spell) is also cast on everyone with {SPELL:364343}, a bit weaker. {SPELL:364343} gives a full {SPELL:364343} for 2 Essence; {SPELL:373861} gives weaker ones without Essence."
- **Hoort er een ander id?** Nee.
  - 364343 is de knop: hij kost 2 Essence. GEMETEN, DB2 SpellPower (PowerType 19 = Essence, 2) plus 1,9% mana.
  - De beschrijving van 364343 gaat over het effect op de vriend: "causing your next healing spell to cast an additional time on that ally at ${ceil($s2)}% of normal healing. Essence spells cannot be Echoed." GEMETEN, DB2 Spell.
  - Dat de buff op de vriend hetzelfde id 364343 gebruikt is AFGELEID. Ik vond geen apart buff-id met de naam Echo, maar een lege zoekactie bewijst niets. In de client tonen beide de naam "Echo", dus een ander id geeft dezelfde tekst.
  - De zin "{SPELL:364343} gives a full {SPELL:364343}" leest dus als "Echo gives a full Echo". Dat is dubbelop. Het bedoelde verschil is: de knop Echo (2 Essence, vol) tegenover Temporal Anomaly (geen Essence, zwakker).
- **Wat verder klopt:**
  - "(not an Essence spell)": GEMETEN, "Essence spells cannot be Echoed".
  - "a bit weaker": GEMETEN, s2 = 70, dus 70% healing.
  - "{SPELL:373861} gives weaker ones without Essence": GEMETEN, DB2 Spell 373861 "Applies Echo at $s4% effectiveness on the first $s2 allies", s4 = 30, s2 = 5; kost 7,5% mana, geen Essence.
  - "bronze mark": NIET GEMETEN (kleur van het effect). Echo is een bronze-dragonflight-spell; AFGELEID. Geen reden om het te veranderen.
- **Voorstel enUS:**
  `"{SPELL:364343} is a bronze mark on a friend. The next heal you cast (not an Essence spell) is also cast on everyone with the mark, a bit weaker. Casting {SPELL:364343} costs 2 Essence and gives one friend a full mark; {SPELL:373861} gives weaker ones without Essence."`
- **quizAnswer:** verandert niet. TERMS is geen quizstap.

## Wat per OK-regel gemeten is (kort)

- **IDEA**: Method (2 dec 2026): "prepare first, heal second"; Echo "causes your next healing spell to also apply to the echoed target". GEMETEN.
- **EASY**: drie punten, elk gemeten (zie S1, S2, MISTAKE). "It shields the group" = schild op iedereen in de lijn, Echo op de eerste 5 (DB2). Voor 5 man klopt "the group". AFGELEID.
- **S1**: Icy Veins (30 nov 2026): "Keep Temporal Anomaly on cooldown as much as possible." Method (2 dec 2026): "pressing your key spells as often as possible: Dream Breath, Temporal Anomaly". "If you took it": Temporal Anomaly (node 93257) en Temporal Barrier (node 93258, keuzeknoop, Temporal Barrier vervangt 373861 via OverridesSpellID) - GEMETEN in DB2.
- **S2**:
  - Rang 1: Icy Veins (30 nov 2026): "Remember that you will want to cast this at Rank 1." Method (2 dec 2026): "you will usually cast it at Rank 1". GEMETEN.
  - Level 90: Wowhead apex-gids (25 feb 2026): "the final node unlocking at Level 90". Warcraft Wiki: "Rank 4: Dream Breath's healing is increased by 60% and Dream Breath has a 100% chance to grant Merithra's Blessing." DB2 1256689: zelfde tekst, s1 = 60, s2 = 100. Method (2 dec 2026): "Dream Breath also always grants a Merithra's Blessing proc." GEMETEN.
- **S3**: Method (2 dec 2026): "Always spend Essence Burst procs on Emerald Blossom". Icy Veins (30 nov 2026): "Cast as many Echos as possible, whenever you have the Essence". GEMETEN. (Method noemt één uitzondering: met al 2 stacks Twin Echoes de Burst op Echo. Te diep voor de kaart.)
- **S4**: DB2 1256577: "infuse your next Reversion ..., upgrading it to Merithra's Blessing". Icy Veins (30 nov 2026): "When you consume Echo with this ability, you gain a ton of burst healing". GEMETEN.
- **S5**:
  - Verdant Embrace: Method (2 dec 2026): "Verdant Embrace as your go-to single-target heal". GEMETEN.
  - Living Flame op de vijand: Icy Veins (30 nov 2026): "cast Living Flame on enemies to generate Essence Bursts". GEMETEN.
  - Fire Breath op max rang: Method (2 dec 2026): "Fire Breath should usually be cast at max rank ... it can generate Essence Burst through Essence Well." Icy Veins (30 nov 2026): "cast Fire Breath to trigger Leaping Flames which you can use to help you generate Essence Bursts." GEMETEN. Essence Well (1265993, 50%) is Flameshaper; Leaping Flames werkt voor beide. AFGELEID.
- **MISTAKE**: DB2 Spell 400006 "Energizing Flame": "Living Flame restores $s1% of its mana cost when striking an enemy." SpellEffect: EffectBasePointsF = 80. Dus 80% terug: "most of its mana" klopt. GEMETEN. Icy Veins (30 nov 2026): "Because you cast it offensively, it will refund some of the mana cost. Using it for healing can often be very costly." 400006 staat niet in TraitDefinition (dus geen talent) en wel in SkillLineAbility; dat het een vaste passive is, is AFGELEID.
- **HERO1**: Icy Veins (30 nov 2026): Flameshaper "best choice" voor Raid en Mythic+. Method (2 dec 2026): "Flameshaper, since it is generally the strongest Hero Talent choice for raid." DB2 1264269 Legacy of the Lifebinder: "Dream Breath and Fire Breath gain an additional charge." GEMETEN. "Use the second when big damage comes" past bij de gidsen, die beide charges sparen voor Stasis (DB, DB, TA). AFGELEID.
- **HERO2**: DB2 431657 Primacy: haste per Verdant Embrace-HoT (3%, max 9%); 431695 Temporal Burst: Tip the Scales geeft haste. Icy Veins (30 nov 2026): "Use Tip the Scales as often as possible." GEMETEN. Tip the Scales is een talent (TraitDefinition 120677), dus "if you took it" klopt.
- **W1**: DB2 373861 (zie TERMS): lijn naar voren, schild, Echo 30% op de eerste 5, geen Essence. GEMETEN. Method zegt "about 50 percent strength" (2 dec 2026); de kaart zegt alleen "weaker", dus geen botsing.
- **W2**: Method (2 dec 2026): "Its total healing stays the same regardless of Empower rank". GEMETEN. DB2 355936: hogere rang = meer direct, minder over tijd. GEMETEN. "Quickest to cast" = korter vasthouden. AFGELEID.
- **W3**: DB2 SpellPower: Echo 2 Essence, Emerald Blossom 3 Essence. GEMETEN. Icy Veins (30 nov 2026): "Emerald Blossom ... will no longer consume Echo" en "1 Essence more expensive than Echo". GEMETEN.
- **W4**: DB2 1256581: "healing them and up to ${$x2-1} other allies", EffectChainTargets = 5, dus 4 anderen. Method (2 dec 2026): "bounces up to 4 additional times". GEMETEN.
- **W5**: DB2 360995: "Fly to an ally and heal them". Dream Simulacrum (1241669): "no longer causes you to leap to your target". Essence Burst 369297: Living Flame 20%. Method (2 dec 2026): "Living Flame (20% per cast...)". GEMETEN.
- **WAOE**: Method (2 dec 2026): "Before known damage events, build an Echo ramp". DB2 Rewind en Dream Flight ("healing all allies in your path"). GEMETEN.

## Nieuwe bronregel en why-stempel (voorstel)

- `source = "Icy Veins 30 Nov · Method 2 Dec 2026 · DB2 12.1.7.71423"`
- `why = { checked = "2026-12-14", interface = 120107 }` (zonder `stampOnly`, omdat de tekst nu echt nagelopen is).
- De Wowhead-klassegids heb ik **niet** opnieuw gelezen (NIET GEMETEN). Vindt ronde B een Wowhead-datum na 18 aug 2026, dan mag die erbij.

## Notities voor ronde B

1. AOE: kies tussen de twee voorstellen (alleen Flameshaper-combo, of een zin die ook Chronowarden dekt).
2. Rewind (363534) is een talent (TraitDefinition 92614 en 120663). AOE zegt niet "if you took it". Ik heb niet gemeten of elke gidsbuild Rewind neemt (het Icy Veins-deel "Important Cooldowns" niet gelezen). NIET GEMETEN.
3. Wowhead-apexgids (25 feb 2026) noemt op minstens één plek nog "up to 5 other allies" voor Merithra's Blessing (in hetzelfde zoekresultaat staat ook "up to 4"). DB2 12.1.7, Warcraft Wiki en Method zeggen 4. De kaart zegt 4: goed. Oude bron, niet gebruiken.
4. Temporal Anomaly-Echo: DB2 zegt 30%, Method zegt "about 50 percent". Mogelijk verhoogt een talent het. Niet op de kaart, dus niet nagezocht.
5. Losse namen in de tekst (Echo, Essence Burst, Merithra's Blessing in S2) zijn Engels. Voor enUS goed. Of de andere talen daar de clientnaam hebben, heb ik niet gecontroleerd.
6. "Bronze mark" (TERMS): kleur niet gemeten.

## Brontabel

| Bron | Datum / build | Wat ik eruit haalde | Status |
|---|---|---|---|
| Icy Veins, Preservation Evoker Healing Rotation, Cooldowns, and Abilities | Last Updated 30 nov 2026, 12.1.7 | Flameshaper best choice; prioriteitslijst; Dream Breath rang 1; Living Flame op vijand geeft mana terug; Stasis-combo's per hero en M+; Emerald Blossom gebruikt Echo niet op | GEMETEN (Exa web_fetch) |
| Method, Preservation Evoker Playstyle and Rotation | 2 dec 2026, 12.1.7 | Totale healing gelijk per rang; Dream Breath geeft altijd Merithra's Blessing; Stasis default, DB → DB → TA; Fire Breath max rang; Essence Burst op Emerald Blossom | GEMETEN (Exa web_fetch) |
| Method, Preservation Evoker Talents | 2 dec 2026, 12.1.7 | Laatste apex-rang: Dream Breath triggert altijd Merithra's Blessing | GEMETEN (Exa zoekresultaat) |
| Wowhead, Apex Talents Overview | 25 feb 2026 (voor Season 2) | Laatste apex-knoop op level 90 | GEMETEN, oud |
| Warcraft Wiki, Merithra's Blessing (evoker talent) | patchlijst t/m 12.1.5 (13 okt 2026) | Rang 4: Dream Breath +60% en 100% kans op Merithra's Blessing | GEMETEN |
| DB2 SpellName / Spell / SpellEffect / SpellPower | 12.1.7.71423 | Namen van alle 15 ids; beschrijvingen; Echo 70%; TA 30% op 5; Energizing Flame 80%; kosten in Essence en mana | GEMETEN |
| DB2 TraitDefinition / TraitNode / TraitNodeXTraitNodeEntry / TraitSubTree | 12.1.7.71423 | Keuzeknopen (TA/Temporal Barrier, Stasis/Dream Flight, Dream Simulacrum); Flameshaper 2 charges + Essence Well; Chronowarden Primacy + Temporal Burst; apex-knoop 110413 | GEMETEN |
| Wowhead Preservation-klassegids | - | niet gelezen | NIET GEMETEN |
