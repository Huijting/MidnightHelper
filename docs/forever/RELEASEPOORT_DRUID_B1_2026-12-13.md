# Releasepoort Druid — ronde B, deel 1 (zinnen 1-8) — 13 dec 2026

- **Wat:** tweede, onafhankelijke controle van Deel 1 (zinnen 1-8) uit `RELEASEPOORT_DRUID_ZINNEN_2026-12-13.md`.
  Het A-rapport is niet gelezen. Andere rapporten onder `docs/` zijn ook niet gelezen.
- **Bronnen:**
  - Blizzard DB2 via `tools/gamedata.py` (wago.tools CSV, `--game forever`). De tabellen: Spell, SpellName, SpellLevels,
    SpellPower, SpellMisc, SpellShapeshift, SpellShapeshiftForm, SpellEffect, SpellReagents,
    SpellTargetRestrictions, TraitDefinition, SkillLineAbility en ItemSparse.
  - Locales: enUS, ruRU en deDE.
  - Repo-code: `Modules/ForeverMacros.lua`, `Modules/ForeverBlock_Druid.lua`, `Modules/ForeverTrainerData.lua` en
    `Modules/ForeverClassVendorData.lua`.
- **Build:** WoW Forever **1.60.1.71346**. wago product `wowf` heeft deze build op 2026-12-09 (GEMETEN, `gamedata builds`).
- **Datum van de meting:** 13 dec 2026.
- **GEMETEN** = gezien in DB2 (build 1.60.1.71346, 13 dec 2026) of in de repo-code (13 dec 2026).
  **AFGELEID** = beredeneerd. Daaronder vallen macro-regels, server-logica en API-kennis.

## Telling: FOUT 1 / TWIJFEL 0 / KLOPT 7

| Zin | Wat | Oordeel |
|---|---|---|
| 1 | HEALTOUCH | KLOPT. Kleine opmerking over ruRU (korte versie). |
| 2 | INNERVATE + `DruidInnervateTpl` | KLOPT. De code klopt ook. Er is een optionele verbetering. |
| 3 | MOONKINHEAL | KLOPT |
| 4 | WILDBUFFS | **FOUT** (onvolledig): rang 2 van Gift of the Wild vraagt een ander reagens. |
| 5 | TRAVEL | KLOPT |
| 6 | Toets 4 | KLOPT |
| 7 | Toets E | KLOPT |
| 8 | Toets SHIFT-4 | KLOPT |

---

## Zin 1 — `FMAC_C_DRUID_HEALTOUCH` — KLOPT

> "Healing Touch on the friend under your mouse, else your friendly target, else you; Ctrl = Rank 4 (from level 20;
> cheaper than your top rank from level 26)."

**De doelvolgorde.** De macro is (ForeverMacros.lua r.538):
`[mod:ctrl,@mouseover,help,nodead][mod:ctrl,help,nodead][mod:ctrl,@player] {5188:rank}; [@mouseover,help,nodead][help,nodead][@player] {5185}`.
- Zonder Ctrl gaat het eerst naar de muis, dan naar het vriendelijke doel, dan naar jezelf. GEMETEN (code).
- Ctrl gebruikt dezelfde volgorde, met `5188` als "Name(Rank 4)". GEMETEN (code r.538 en FillTpl r.614-623).

**De rangen.** Healing Touch-rangen in SpellLevels en SpellPower (vaste mana; PowerCostPct is 0). GEMETEN:

| Spell | Rang | Level | Mana |
|---|---|---|---|
| 5185 | 1 | 1 | 25 |
| 5186 | 2 | 8 | 55 |
| 5187 | 3 | 14 | 110 |
| 5188 | "Rank 4" | 20 | 190 |
| 5189 | "Rank 5" | 26 | 280 |
| 6778 | 6 | 32 | 350 |
| 8903 | "Rank 7" | 38 | 425 |

- **"from level 20":** 5188 heeft SpellLevels 20. ForeverTrainerData r.63 zegt `l = 20, id = 5188`. GEMETEN.
- **"cheaper than your top rank from level 26":**
  - Op level 20-25 is rang 4 zelf je hoogste rang.
  - Vanaf 26 heb je 5189 (280 mana; trainer r.82 `l = 26`). Dat is meer dan de 190 van rang 4.
  - Hogere rangen kosten nog meer.
  - GEMETEN (getallen); de vergelijking is AFGELEID.
- **De naam "Rank 4":** Spell.NameSubtext_lang van 5188 is enUS "Rank 4", deDE "Rang 4", ruRU "Уровень 4". GEMETEN.

**Opmerking (geen fout), ruRU.**
- De volle macro is in ruRU **258 bytes**. Dat is meer dan MAX_LEN 255 (r.25). Daarom kiest de code `tplShort`
  (r.539, r.666-667). GEMETEN: byte-telling met een scratch-script op de DB2-namen.
- In die korte versie is Ctrl gewoon `[mod:ctrl] {5188:rank}`, zonder de volgorde muis > doel > jij.
  - Een ruRU-speler met Ctrl healt dus zijn huidige doel. Of hij zichzelf healt, hangt af van de self-cast-instelling
    van de client. AFGELEID.
  - ruRU heeft geen eigen MH-pack. Deze speler leest dus de enUS-zin.
- De zin belooft voor Ctrl geen doelvolgorde. Daarom is dit geen FOUT. Wel goed om te weten.

## Zin 2 — `FMAC_C_DRUID_INNERVATE` + `DruidInnervateTpl` — KLOPT (code klopt)

> "Leaves Bear, Cat or Travel Form (Moonkin Form stays) and casts Innervate on the friend under your mouse, else your
> friendly target, else you."

**Codecontrole (ForeverMacros.lua r.423-435, rij r.546-548 `tplFn = DruidInnervateTpl`).** GEMETEN:
- De code loopt `GetShapeshiftFormInfo(i)` af voor `i = 1..GetNumShapeshiftForms()`.
- Is de spell-ID van een vorm `24858`, dan wordt het `/cancelform [noform:i]`. Anders blijft het een kale `/cancelform`.
- Daarna volgt `/cast [@mouseover,help,nodead][help,nodead][@player] {29166}`.
- De doelvolgorde in de zin klopt met de code. GEMETEN.

**Is 24858 Moonkin Form in Forever?** Ja. GEMETEN:
- SpellName 24858 = "Moonkin Form".
- SpellEffect 24858, index 0: Effect 6, Aura 36 (shapeshift), MiscValue **31**.
- SpellShapeshiftForm 31 = "Moonkin Form".
- SpellLevels geeft level 40. Het is een talent: TraitDefinition 134257/134398/137673, SkillLine 574.

**Mag Innervate in Moonkin Form?** Ja. GEMETEN (mask) + AFGELEID (betekenis):
- SpellShapeshift van 29166: ShapeshiftMask_0 = **1073741826** en ShapeshiftExclude = 0. GEMETEN.
- Bit voor vorm F = `1 << (F-1)`. Dus 1073741826 = bit van vorm 31 (Moonkin, 1073741824) + bit van vorm 2 (Tree Form, 2).
  AFGELEID.
- Moonkin staat dus expliciet in de toegestane vormen. Server-logica (TrinityCore `CheckShapeshift`): een vorm in
  `Stances` = cast mag. AFGELEID.
- SpellMisc 29166 Attributes_2 = **524288** (0x80000, "hoeft geen vorm"). Daardoor mag Innervate ook in casterform.
  Waarde GEMETEN, betekenis AFGELEID.
- Innervate krijg je op level 40 (SpellLevels; trainer r.138 `l = 40`). GEMETEN.

**Doet `[noform:N]` wat de zin zegt?** AFGELEID (macro-regels):
- `[noform:N]` is waar als je **niet** in vorm N staat.
- In Moonkin Form wordt `/cancelform` dus overgeslagen. Je blijft Moonkin en Innervate mag daar (zie boven).
- In elke andere vorm verlaat je die vorm eerst.
- Heb je geen Moonkin Form (geen talent), dan wordt het een kale `/cancelform`. Dat is ook goed.

**Wordt de index bijgewerkt?** Ja, GEMETEN:
- Events SPELLS_CHANGED en TRAIT_CONFIG_UPDATED → `RefreshAuto()` (r.1984-1990). Die bouwt class-rijen met `tplFn`
  opnieuw, als de macro al bestaat en je buiten combat bent (r.1277-1291).
- Krijg je Moonkin of een nieuwe vorm, dan klopt de index na de volgende refresh. AFGELEID.

**Lengte:** ruRU 123 bytes en deDE 105 bytes (met een index van 2 cijfers). Ruim onder 255. GEMETEN (scratch-telling).

**Optionele verbetering (geen FOUT).** De macro verlaat ook Aquatic Form (1066) en Dire Bear Form (9634, level 40,
vervangt Bear Form 5487). Die vormen bestaan in Forever (GEMETEN: SpellEffect aura 36, vorm 4 en 8). De zin noemt ze niet.
Dire Bear valt voor een speler onder "Bear". Alleen Aquatic ontbreekt echt. Voorstel:
> "Leaves any form except Moonkin Form (Bear, Cat, Travel or Aquatic) and casts Innervate on the friend under your
> mouse, else your friendly target, else you."

## Zin 3 — `FMAC_S_DRUID_MOONKINHEAL` — KLOPT

> "Leaves Moonkin Form and casts Regrowth on you; press again within 10 seconds to go back into Moonkin Form."

- **De macro:** `/cancelform` en dan `/castsequence [@player] reset=10 {8936}, {24858}` (r.872). GEMETEN (code).
- **Regrowth kan niet in Moonkin Form:**
  - SpellShapeshift 8936: ShapeshiftExclude_0 = 1073741824 (Moonkin), Mask 2. GEMETEN.
  - De Moonkin-beschrijving zegt "prevents the use of healing spells". GEMETEN.
  - Daarom moet `/cancelform` er eerst staan. AFGELEID.
- **Regrowth mag in casterform:** Attributes_2 = 524288 (0x80000). GEMETEN.
- **Op jezelf:** de macro gebruikt `[@player]`. GEMETEN.
- **Tweede druk binnen 10 s:**
  - `/cancelform` doet niets, want je staat in casterform.
  - Daarna gaat de castsequence naar stap 2 = Moonkin Form (24858).
  - `reset=10` zet de reeks 10 s na de laatste druk terug naar stap 1.
  - Alle drie AFGELEID (macro-regels).
- **Lengte:** ruRU 126 bytes en deDE 85 bytes. GEMETEN.

## Zin 4 — `FMAC_C_DRUID_WILDBUFFS` — FOUT (onvolledig)

> "Mark of the Wild on mouseover, else target, else you; Ctrl = Thorns (from level 6), Shift = Gift of the Wild (from a
> book at level 50; needs Wild Berries)."

**Wat klopt:**
- De doelvolgorde voor Mark of the Wild (1126) en Thorns (467) volgt de code (r.543). GEMETEN.
- Thorns 467 krijg je op level 6 (SpellLevels). GEMETEN.
- Gift of the Wild 21849 krijg je op level 50 (SpellLevels). GEMETEN.
- Het reagens van 21849 is 17021 "Wild Berries" (SpellReagents, ItemSparse). GEMETEN.
- Het boek:
  - ItemSparse 17682 "Book: Gift of the Wild" heeft RequiredLevel 50 en Bonding 0. GEMETEN.
  - Gift of the Wild staat niet in ForeverTrainerData. Dat is GEMETEN met een positieve controle: dezelfde grep vond
    21849 wél in ForeverClassVendorData.lua r.15. GotW komt dus van een boek, niet van de trainer.

**Wat ontbreekt:**
- Rang 2 bestaat. Spell **21850** heeft level 60 en reagens **17026 "Wild Thornroot"**. GEMETEN (SpellLevels,
  SpellReagents, ItemSparse).
- Het boek ervoor is ItemSparse **17683 "Book: Gift of the Wild II"**, RequiredLevel 60, Bonding 0. GEMETEN.
- De repo kent die rang zelf ook: ForeverClassVendorData.lua r.15 bevat `{ 21850, 17026, 60 }`. GEMETEN.
- De macro gebruikt `{21849}`. FillTpl zet daar de naam van **de hoogste rang die je kent** in (`TopKnown`, r.627).
  GEMETEN (code).
- Wie rang 2 heeft, cast dus rang 2. Die vraagt Wild Thornroot, geen Wild Berries. AFGELEID uit code + DB2.
- Op level 60 met boek II klopt "needs Wild Berries" dus niet meer.

**Niet gemeten:** of boek II in Forever echt te krijgen is (drop, AH). Dat is een serverfeit; DB2 laat alleen zien dat het
item bestaat. Kan niemand het krijgen, dan is de zin in de praktijk juist.

**Betere zin:**
> "Mark of the Wild on mouseover, else target, else you; Ctrl = Thorns (from level 6), Shift = Gift of the Wild (from a
> book at level 50; needs Wild Berries, or Wild Thornroot once you learn rank 2 from the level-60 book)."

**Lengte:** ruRU 213 bytes, deDE 193 bytes, enUS 194 bytes. Alles onder 255 (GEMETEN, scratch-telling met de naam van 21849).
Deze rij heeft geen `tplShort`. De naam van rang 2 (21850) in ruRU is niet apart gemeten. Rangen delen normaal hun naam,
en er is 42 bytes ruimte. AFGELEID.

## Zin 5 — `FMAC_C_DRUID_TRAVEL` — KLOPT

> "Aquatic Form in water, Travel Form outdoors, Cat Form indoors. Press again in the same place to leave the form."

- **De macro:** `/cast [swimming] {1066}; [outdoors] {783}; {768}` (r.545). GEMETEN.
- **De spells:** 1066 Aquatic Form (level 16, vorm 4), 783 Travel Form (level 30, vorm 3) en 768 Cat Form (level 20,
  vorm 1). GEMETEN (SpellLevels; SpellEffect aura 36 MiscValue).
- **Travel Form alleen buiten:**
  - De beschrijving van 783 zegt "Only useable outdoors". GEMETEN.
  - Attributes_0 van 783 = 360464. Dat bevat 0x8000 (alleen buiten). De andere vormen hebben 327696, zonder die bit.
    GEMETEN.
- **De rij:** `need = 783`, level 30. Op dat level ken je ook Aquatic (16) en Cat (20). GEMETEN (code + DB2).
- **"Press again in the same place to leave":** `/cast` van de vorm waar je al in staat, zet die vorm uit. Op dezelfde
  plek kiest de macro dezelfde vorm. AFGELEID (macro-/vormregels).
- **Lengte:** ruRU 116 bytes en deDE 83 bytes. GEMETEN.

## Zin 6 — toets 4 (ForeverBlock_Druid.lua r.89) — KLOPT

> "Swipe hits up to 3 nearby enemies as bear; Rip finishes as cat; Insect Swarm as caster"

- **De toets:** in de code is toets 4 = beer Swipe, kat Rip, basis Insect Swarm (r.89). GEMETEN.
- **Swipe, rang 1:**
  - 779 heeft de beschrijving "Swipe $x1 nearby enemies". GEMETEN.
  - SpellEffect EffectChainTargets is **3** voor alle vijf rangen (779, 780, 769, 9754, 9908). GEMETEN.
  - Alle vijf staan op SkillLine 134 met ClassMask 1024 (druid) en vormen een SupercedesSpell-keten. GEMETEN.
- **Swipe alleen als beer:** SpellShapeshift Mask = **144** voor alle vijf rangen. 144 = bit 5 (Bear) + bit 8
  (Dire Bear). GEMETEN (waarde); bit-uitleg AFGELEID.
- **Rip:**
  - 1079 heeft de beschrijving "Finishing move…". GEMETEN.
  - SpellShapeshift Mask = 1 (Cat). GEMETEN.
- **Insect Swarm:**
  - 5570 is een talent (TraitDefinition 134263/134391, SkillLine 574). GEMETEN.
  - Mask = 1073741824 (Moonkin) en Attributes_2 = 524288 (0x80000). Waarden GEMETEN. Dat het daardoor ook in casterform
    mag, is AFGELEID (TrinityCore-logica).
- De "Swipe"-spells 1264494-1264502 (MaxTargets 4) zijn geen druid-spells: SkillLine 210, ClassMask 0. GEMETEN.
  Ze raken deze zin dus niet.

## Zin 7 — toets E (r.91) — KLOPT

> "kick key: in Bear Form Feral Charge stops a cast (in Cat Form it only leaps behind the enemy); a caster druid has none"

- **De toets:** in de code is E = beer en kat Feral Charge. Er is geen basis-actie (r.91). GEMETEN.
- **Feral Charge in Forever is 1238122:**
  - Het is een talent (TraitDefinition 134405), level 20, SkillLine 134. GEMETEN.
  - De beschrijving zegt: "Requires Bear Form, Dire Bear Form … interrupting any spell … $@spelltooltip414924". GEMETEN.
  - Effects 96 (charge) en 64 → trigger 19675. 19675 heeft effect 68 (interrupt) en aura 26 (root). GEMETEN.
- **De katvariant:**
  - 1238124 heeft aura 332 (override) op 16979/1238122. GEMETEN.
  - 414924 = "Leap behind an enemy.", met effects 175 en 3. Er zit geen interrupt-effect in. GEMETEN.
- **"a caster druid has none":** AFGELEID.
  - "Solar Beam" gaf 0 rijen. De positieve controle "Feral Charge" gaf in dezelfde soort query 9 rijen.
  - "Skull Bash" bestaat alleen als SoD-ID's (410176, 414621, 415759, 416046). Hun skill line is niet gecontroleerd.
  - Een volledige lijst van alle druid-spells met effect 68 is niet gemaakt.

## Zin 8 — toets SHIFT-4 (r.109) — KLOPT

> "Swiftmend: an instant heal on someone who has your Rejuvenation or Regrowth (the cat's Ferocious Bite is on X)"

- **Swiftmend 18562:**
  - De beschrijving zegt: "Instantly heals a target with your active Rejuvenation or Regrowth effect for an amount equal
    to the full duration of the periodic effect." GEMETEN.
  - Effect 10 (heal). Het is een talent (TraitDefinition 134373, SkillLine 573). GEMETEN.
  - Attributes_2 = 524288. Dus het mag in casterform. AFGELEID.
- **De toetsen:** SHIFT-4 basis = Swiftmend (r.109) en X kat = Ferocious Bite (r.98). GEMETEN (code).
- **Ferocious Bite:** 22568 heeft level 32. GEMETEN.

---

## 255-byte-controle (MAX_LEN, ForeverMacros.lua r.25)

**Hoe gemeten:**
- Script `drub3.py` in de scratchpad. Het vult de echte templates met de DB2-namen (SpellName en
  Spell.NameSubtext_lang) en telt UTF-8-bytes.
- Dat volgt FillTpl: `{id:rank}` → `Name(Subtext)`, `{id}` → Name.
- GEMETEN, 13 dec 2026.

| Macro | enUS | deDE | ruRU | Gevolg |
|---|---|---|---|---|
| healtouch (vol) | 176 | 188 | **258** | ruRU te lang → code kiest tplShort |
| healtouch tplShort | 113 | 125 | 195 | ok |
| wildbuffs | 194 | 193 | 213 | ok (geen tplShort nodig) |
| travel | 76 | 83 | 116 | ok |
| innervate `[noform:NN]` | 109 | 105 | 123 | ok |
| innervate kale `/cancelform` | 97 | 93 | 111 | ok |
| moonkinheal | 80 | 85 | 126 | ok |

- De code-opmerking op r.337 ("ruRU measured 258 for … Healing Touch") klopt met deze meting.
- frFR, esES, ptBR, itIT en de Aziatische clients zijn **niet** gemeten.

## Niet gemeten (eerlijk)

- **Boek II van Gift of the Wild:** of het in Forever te krijgen is (drop, AH, prijs). Dat is een serverfeit. Zie zin 4.
- **Server-logica:** het oordeel "mag in Moonkin / in casterform" komt uit de DB2-waarden plus de TrinityCore-logica. Het
  is niet in het spel getest.
- **De macro-regels zelf:** `[noform:N]`, het gedrag van castsequence/`reset=10`, en het uitzetten van een vorm met een
  tweede `/cast`. Allemaal AFGELEID.
- **De form bar:** dat `GetShapeshiftFormInfo` als 4e waarde de spell-ID 24858 geeft in Forever, is AFGELEID (API-kennis).
  - De code noemt zelf een "druid form bar bug" (r.330, `warn = "formbar"`).
  - Advies voor Robs test: ga in Moonkin Form, druk de Innervate-macro en kijk of je Moonkin blijft.
- **Interrupts:** de skill lines van de "Skull Bash"-ID's, en een volledige lijst van druid-interrupts.
- **Rang 2 in ruRU:** de ruRU-naam van GotW rang 2 (21850).
