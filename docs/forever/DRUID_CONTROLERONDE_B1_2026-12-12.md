# Druid-controleronde Forever, ronde B, stuk 1 (12 dec 2026)

**Wat:** onafhankelijke tweede controle (ronde B) van elke bewering in `Modules/ForeverHowToPlay.lua`:
r.97-128 (DRUID class-blok), r.490-574 (DRUID rol-blokken Bear / Cat / Balance / Restoration) en r.1164-1170
(Druid tank-blok). Gecontroleerd: spellnamen, levels, talent-levels, cooldowns, duur, getallen, toetsen, vormen,
class quests en waar je iets leert. Gewerkt van achter naar voren (rol-blokken eerst). Geen code veranderd.

**Bronnen:**
- wago DB2 via de voordeur (`tools/gamedata.py`), Forever build **1.60.1.71346**, gemeten 12 dec 2026. Tabellen:
  SpellCooldowns, SpellMisc (DurationIndex, RangeIndex, Attributes_0), SpellDuration, SpellRange, SpellPower,
  SpellShapeshift, SpellAuraOptions, SpellReagents, SpellLevels, ItemSparse, Spell (beschrijvingen), SpellEffect,
  TraitCond, TraitDefinition, TraitDefinitionEffectPoints, CurvePoint.
  Let op: een deel van de Spell- en SpellMisc-rijen kwam uit de job van een andere helper op dezelfde
  probe-voordeur, maar wel uit dezelfde build 1.60.1.71346 op dezelfde dag. Ik citeer die als
  "DB2 Forever 1.60.1.71346".
- Talent-level = TraitCond.SpentAmountRequired + 10 (tree 1089; tab-groepen 11328 Balance, 11347 Feral,
  11340 Restoration).
- Repo-data (GEMETEN in de repo, 12 dec 2026): `Modules/ForeverTrainerData.lua` (DRUID vanaf r.33),
  `Modules/ForeverClassQuests.lua` (DRUID r.102), `Modules/ForeverBlock_Druid.lua`, `Modules/ForeverTalentNext.lua`
  (r.221-290).
- Geen webbronnen gebruikt (www.wowhead.com geeft 403/CAPTCHA aan scripts).

**Telling: FOUT 0, TWIJFEL 6**

---

## TWIJFEL 1 — Race spell op Shift-E noemt Skyborne niet

**Waar:** `Modules/ForeverHowToPlay.lua:110` (en indirect r.126 "your race spell")

**Oude tekst:** `- **Shift-E** = your race spell (Shadowmeld for a Night Elf, War Stomp for a Tauren).`

**Waarom:**
- GEMETEN (repo, `ForeverBlock_Druid.lua`, 12 dec 2026): de standaard Shift-E is Shadowmeld / War Stomp /
  Walk on Air (Skyborne).
- GEMETEN (repo, `ForeverClassQuests.lua` DRUID): er is een aparte Skyborne-Druid-questketen naar Moonglade
  (94911/94913, 94912/94914). Skyborne kan dus Druid zijn.
- De zin is niet fout, wel onvolledig: een Skyborne-Druid ziet zijn eigen race spell niet genoemd.

**Voorstel:** `- **Shift-E** = your race spell (Shadowmeld for a Night Elf, War Stomp for a Tauren, Walk on Air for a Skyborne).`

---

## TWIJFEL 2 — Teleport: Moonglade "zodra je de quest aanneemt" en de weg terug

**Waar:** `Modules/ForeverHowToPlay.lua:115`

**Oude tekst:** `- 10: Teleport: Moonglade, from a quest: you learn it the moment you accept the quest Moonglade (on the way to Bear Form; Skyborne: after Child of Nature). It goes on your own Alt keys (block D). It is one way: back with your Hearthstone, or with the druid flight master in Nighthaven.`

**Waarom:**
- GEMETEN (repo, `ForeverClassQuests.lua` DRUID, 12 dec 2026): de Moonglade-quests geven 18960 op level 10.
  Maar het bestand zegt er zelf bij dat "de quest leert het" AFGELEID is. Het precieze moment
  ("the moment you accept") is dus niet gemeten.
- "One way" en de weg terug (Hearthstone, flight master in Nighthaven): niet gemeten. AFGELEID uit de classic
  spreuk; geen Forever-bron in mijn bereik.
- De questnaam "Child of Nature" voor Skyborne heb ik niet nagemeten.
- De toetsen (block D, Alt) kloppen wel (GEMETEN, `ForeverBlock_Druid.lua`).

**Voorstel:** `- 10: Teleport: Moonglade, from the Moonglade quest (on the way to Bear Form; Skyborne: after Child of Nature). It goes on your own Alt keys (block D). To get back, use your Hearthstone or the flight master in Nighthaven.`
(Laat "the moment you accept" en "one way" weg tot iemand het in het spel ziet.)

---

## TWIJFEL 3 — "10 Rage met het talent Furor" is alleen waar bij 5/5

**Waar:** `Modules/ForeverHowToPlay.lua:512`

**Oude tekst:** `... you start with 0 Rage (10 with the talent Furor).`

**Waarom:**
- GEMETEN (DB2 Forever 1.60.1.71346, Spell 17056): "$m1% chance to gain ... Rage when shapeshifting into Bear
  and Dire Bear Form". Het is een kans.
- GEMETEN (DB2 Forever 1.60.1.71346, SpellEffect 17057): Energize 100 = 10 Rage per keer.
- GEMETEN (DB2 Forever 1.60.1.71346, TraitDefinitionEffectPoints 134400 effect 0 → CurvePoint 85337): de kans per
  punt is 20 / 40 / 60 / 80 / 100%. Furor heeft 5 punten.
- Dus: met 5 punten altijd 10 Rage; met 1-4 punten alleen soms. De zin zegt het te stellig.

**Voorstel:** `... you start with 0 Rage (10 Rage with all 5 points in the talent Furor; with fewer points it is a chance).`

---

## TWIJFEL 4 — "Een perk kan talenten tot 5 levels eerder maken"

**Waar:** `Modules/ForeverHowToPlay.lua:504`, `:526`, `:546`, `:566`

**Oude tekst:** `Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.`

**Waarom:**
- GEMETEN (DB2 Forever 1.60.1.71346, TraitCond): de rij-poorten van tree 1089 vragen alleen een aantal bestede
  punten (SpentAmountRequired 5/10/15/20/30). Ik zag daar geen level-korting.
- Welke perk dit doet, hoeveel levels en voor wie: geen bron gevonden in mijn bereik. Niet gemeten.
- Het kan kloppen (bv. een perk die extra talentpunten geeft), maar ik kan het niet bewijzen.
- Let op de tegenspraak: de zin zegt eerst "the earliest" en dan "can be sooner".

**Voorstel:** óf de bron erbij zetten (welke perk), óf korter: `Talent levels here are the earliest with normal talent points.`

---

## TWIJFEL 5 — "Blizzard: wapenschade telt in vormen"

**Waar:** `Modules/ForeverHowToPlay.lua:1166`

**Oude tekst:** `- **Your weapon counts in a form.** Blizzard: in Bear and Cat Form your normal hits do the damage of the weapon you hold. So keep the best two-handed staff or mace, also for tanking.`

**Waarom:**
- De zin noemt Blizzard als bron, maar zonder naam of datum van het bericht. Ik vond in DB2 geen meetbare
  regel die dit bevestigt of weerlegt (niet gezocht in SpellEffect van de vormen; geen tijd).
- In de oude classic telde het wapen NIET in vormen (AFGELEID, algemene kennis), dus dit is een echte
  Forever-wijziging en verdient een bron.
- Niet aangetoond fout; wel onbewezen.

**Voorstel:** de bron (titel + datum van de Blizzard-post of patch notes) in de onderzoeksnotities vastleggen.
Kan dat niet: `- **Your weapon counts in a form.** In Bear and Cat Form your normal hits use the damage of the weapon you hold, so keep your best two-handed staff or mace, also for tanking.` alleen houden als ronde A of een speler het bevestigt.

---

## TWIJFEL 6 — "Bear Form maakt veel meer threat dan vroeger"

**Waar:** `Modules/ForeverHowToPlay.lua:1167`

**Oude tekst:** `In Forever, Bear Form makes a lot more threat than in the old game.`

**Waarom:**
- Niet gemeten. Ik heb de threat-modifier van Bear Form (5487) en Dire Bear Form niet opgevraagd (SpellEffect).
  Geen bron met datum gezien.
- "A lot more" is een stellig, ongemeten vergelijk.

**Voorstel:** meten (SpellEffect van Bear Form en Dire Bear Form, threat-aura) of weglaten. Zonder meting: `In Forever, Bear Form is built for tanking.` of de zin schrappen.

---

## Gecontroleerd en goed

Alle punten hieronder GEMETEN (DB2 Forever 1.60.1.71346, 12 dec 2026, of repo-data 12 dec 2026), tenzij anders
gezegd.

**Toetsen**
- Alle genoemde toetsen in de drie blokken komen overeen met `ForeverBlock_Druid.lua` (Ctrl-1 beer, Ctrl-2 kat,
  Ctrl-3 Moonkin, Shift-E race spell, block D voor Track Humanoids / Ravage / Teleport, C wordt Frenzied
  Regeneration in Dire Bear op 12 x 4 vanaf 36, enz.).

**Trainer-levels** (`ForeverTrainerData.lua`)
- Thorns 6, Entangling Roots 8, Nature's Grasp 10, Demoralizing Roar 10, Enrage 12, Regrowth 12, Revive 12, Bash 14,
  Swipe 16, Faerie Fire 18, Hibernate 18, Starfire 20, Shred 20, Rebirth 20, Omen of Clarity 20, Soothe Animal 22,
  Rake 24, Ferocious Bite 24, Remove Curse 24, Abolish Poison 26, Dash 26, Challenging Roar 28, Cower 28,
  Travel Form 30, Tranquility 30, Ravage 32, Track Humanoids 32, Frenzied Regeneration 36, Pounce 36,
  Dire Bear Form 40, Hurricane 40, Innervate 40, Barkskin 44.
- Maul sterkere ranks 18 / 26 / 34 / 42 / 50 / 58.
- Level 50: Primal Bite rank 2, Lacerate sterker, Wild Growth rank 2. Band 50-59: Ferocious Bite 56, Rip 52,
  Shred 54, Hurricane 50, Starfire 50 / 58.
- Gift of the Wild staat NIET in de trainerlijst (klopt met "not from the trainer").

**Class quests** (`ForeverClassQuests.lua`)
- Bear Form 10, Cure Poison 14, Aquatic Form 16, Cat Form 20.

**Talent-levels** (TraitCond, tree 1089)
- Feral Swiftness 15, Feral Charge 20, Lacerate 25, Leader of the Pack 30, Primal Bite 40, Shifting Power 40.
- Insect Swarm 25, Eclipse 30 voor punt 1 (dus 3 punten op 32: AFGELEID), Moonkin Form 40.
- Swiftmend 25, Nature's Swiftness 30, Wild Growth 40.
- De nodes van Lacerate (104949) en Primal Bite (104956) zijn AFGELEID via de vaste offset 24660 (geldt voor alle
  11 bekende paren; beide in Feral-groep 11347).
- "MH's talent advice follows the cat": `ForeverTalentNext.lua` Feral-lijst bevat geen Lacerate en geen
  Primal Bite. Klopt.

**Getallen, duur, cooldowns**
- Enrage: 10 s, cooldown 1 min, base armor -27% in Bear en -16% in Dire Bear.
- Feral Charge: 4 s vast + onderbreking, cooldown 15 s, minimaal **8 yards** (SpellRange 95: RangeMin 8,
  RangeMax 25); de kat-versie springt achter het doel.
- Lacerate: 15 s, stapelt tot **5** (SpellAuraOptions 1328617: CumulativeAura 5).
- Feral Swiftness: **15% / 30%** sneller in Cat Form (CurvePoint 85344: 15, 30).
- Shifting Power: 55% base mana, 40 Energy, cooldown 8 s, alleen Cat Form.
- Dash: 50% voor 15 s. Travel Form: 40%, alleen buiten.
- Soothe Animal: 15 s, 10 yards, beasts tot level 40.
- Rebirth: cooldown 30 min; reagent rank 1 = **Maple Seed** (17034), rank 2 = Stranglethorn Seed (17035):
  "Maple Seed at first" klopt.
- Gift of the Wild: level **50** (SpellLevels 21849), reagent **Wild Berries** (17021).
- Moonkin Form: kost mana (35%), +3% crit voor de groep, geen heals.
- Eclipse: Wrath maakt de volgende 2 Starfires sneller.
- Vorm wisselen naar Bear of Cat kost 55% base mana ("a good half").
- Frenzied Regeneration zet Rage om in health.

**Vormen**
- Faerie Fire werkt in Cat, Bear, Dire Bear en Moonkin; niet in Travel of Aquatic.
- Track Humanoids alleen in Cat Form; één soort tracking tegelijk.
- Barkskin werkt in elke vorm (geen SpellShapeshift-rij, Attributes_0 = 0; de bit-lezing is AFGELEID).
- Heals niet in vormen (Moonkin: "prevents the use of healing spells").
- Een vorm aannemen bevrijdt van Polymorph en vertraging/roots.
- Pounce, Shred en Ravage alleen van achteren (Pounce en Ravage ook vanuit Prowl).
- Swiftmend alleen op een doel met jouw Rejuvenation of Regrowth.
- Revive alleen buiten gevecht.
- Moonfire: directe schade, dan schade over tijd.

## Niet gecontroleerd (geen tijd of geen bron in bereik)

- Gidsclaims zonder bron of datum: "guides call the cat smoother / fastest", "Zygor at 53", "levelling as
  Balance is slower", "guides do not advise healing for solo levelling", de stats-lijsten in r.1170
  (Defense tot 440 e.d.), en "you can pick herbs without leaving Travel Form" (r.121). Die laatste is
  meetbaar (SpellShapeshift / SpellMisc van Herb Gathering 2366); niet gedaan.
- Book: Gift of the Wild als zeldzame dungeon-drop of uit het Auction House (r.568): niet gemeten.
- Ragefire Chasm vanaf level 13 en Dual Spec vanaf 40 (r.1167, r.1169): niet gemeten.
- "The new HoT replaces the old one" (r.572): niet gemeten (AFGELEID uit classic gedrag).
- "Wrath is cheap" (r.542): mana-kosten van Wrath niet opgevraagd.
- "Out of a fight your mana comes back while you stay in the form" en het pad naar de Personal Resource Display
  (r.512, r.531): niet gemeten.
- Of de Bear- en Cat-quest echt Maul + Growl en Claw + Rip + Prowl meegeven: AFGELEID (die spells staan niet als
  rank 1 in de trainerlijst), niet in een questbeloning nagemeten.
