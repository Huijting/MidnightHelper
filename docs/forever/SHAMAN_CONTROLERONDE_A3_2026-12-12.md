# Shaman-controleronde Forever, ronde A, stuk 3 (12 dec 2026)

**Wat:** wapens, rassen, stats, richting en talentvolgorde van de Shaman in WoW Forever (level 1-60).
Bestanden: `Modules/ForeverWeapons.lua`, `Locales/enUS.lua` (FWADV_SHA_*, FRACE_*), `Modules/ForeverMainStats.lua`,
`Modules/ForeverDirection.lua`, `Modules/ForeverTalentNext.lua`, `Modules/ForeverHowToPlay.lua` (rassen-tabel).

**Bronnen (build):**
- Blizzard DB2 van Forever, build **1.60.1.71346** (wago.tools via `tools/gamedata.py`, gelezen 12 dec 2026).
  Tabellen: SpellName, SpellEffect, SkillLineAbility, SkillRaceClassInfo, CharBaseInfo, TraitDefinition, TraitNodeEntry,
  TraitNodeXTraitNodeEntry, TraitNode, TraitEdge, TraitCond, TraitNodeGroupXTraitNode.
- Wowhead Forever-tooltips (nether.wowhead.com/forever/tooltip, gelezen 12 dec 2026) voor 8017, 8024, 8033, 8232.
- Niets onder `docs/` gelezen.

**Telling: FOUT 0, TWIJFEL 2**

---

## TWIJFEL 1 - Slijpsteen "bovenop" de wapenbuff is niet bewezen

- **Waar:** `Locales/enUS.lua:5612` (FWADV_SHA_4).
- **Oude tekst:** "It lasts 60 minutes, stays on that weapon, and a sharpening stone works on top."
- **Waarom:**
  - Levels 1/10/20/30 en "60 minutes" kloppen. GEMETEN: Wowhead Forever-tooltips, 12 dec 2026
    ("Requires level 1/10/20/30", "Lasts for 60 minutes").
  - "Een slijpsteen werkt erbovenop" vond ik nergens gemeten. Het broncommentaar in `ForeverWeapons.lua` (r.321-331)
    noemt dit deel ook niet als gemeten. AFGELEID.
  - Aanwijzing één kant: in DB2 is effect 0 van 8017 `Effect 360`, niet 54 (de oude "tijdelijke betovering").
    GEMETEN (SpellEffect, 1.60.1.71346). Dat kan betekenen dat de buff een eigen plek heeft. AFGELEID.
  - Aanwijzing andere kant: in Classic Era deelden wapenbuff en slijpsteen dezelfde plek en verdreven ze elkaar.
    AFGELEID (geheugen, niet gemeten in Forever).
  - Spelers kopen hierdoor misschien stenen die hun buff weghalen.
- **Voorstel:** in het spel testen (buff op, dan steen, kijk of de buff blijft). Tot dan het stuk
  "and a sharpening stone works on top" weghalen, of de bron noemen als die er is.

## TWIJFEL 2 - Intellect telt al als hoofdstat vóór Mental Dexterity

- **Waar:** `Modules/ForeverMainStats.lua:49` en `:130` (SHAMAN, Enhancement).
- **Oude code:** `main = { "STRENGTH", "INTELLECT" }` zonder talent-voorwaarde.
- **Waarom:**
  - MH zegt zelf in FWADV_SHA_5 (`enUS.lua:5613`): "Intellect helps once you have the talent <S:415140>".
  - Mental Dexterity 415140 is een echte talent (node 104755, max 3). GEMETEN (TraitDefinition 134216 →
    TraitNodeEntry 129415 → node 104755, 1.60.1.71346).
  - In MH's eigen volgorde komt die talent pas bij stap 2, dus levels 15-17. Daarvoor geeft Intellect een Enhancement
    Shaman alleen mana. AFGELEID uit SHA_5 en het commentaar op r.41-44 (hotfix 10 nov: 33/66/100% van Int).
  - De stat-weging tegen meerdere gidsen heb ik NIET geteld (geen tijd). Dus geen FOUT.
  - Klein effect: alleen levels 10 tot ongeveer 17.
- **Voorstel:** óf Intellect pas als tweede hoofdstat tellen als de talent gekocht is, óf het zo laten en in de tekst
  niets beloven. Rob kiest. Eerst ronde B laten tellen in de gidsen.

---

## Opmerkingen (niet geteld)

- **Dwarf en Troll Shaman krijgen geen eigen Shaman-raszin.** `ForeverHowToPlay.lua` r.2419-2452. Dwarf (3) en Troll
  zijn wel Shaman-rassen. GEMETEN (CharBaseInfo ClassID 7: Orc, Tauren, Troll, Dwarf, Skyborne 96). De algemene
  raszinnen kloppen voor hen. Een gat, geen fout.
- **Geen Elemental-volgorde.** `ForeverTalentNext.lua` r.676-677 geeft dan `nil`: wie Elemental kiest krijgt geen
  volgende-talent-hint. Lijkt een keuze (r.109: 6 van 7 gidsen levelen als Enhancement). Geen fout.
- **Stormstrike bij level 25 tegen SpellLevels 40.** Stap 7 valt op punt 16 = level 25. Dit staat al als open punt in
  de code (r.45 en de `note` op r.111-113). Niet nieuw.
- **TAU_C_SHA en SKY_C_SHA ("de snelste telt", "voegt niets toe").** Ghost Wolf 2645 = +40% loopsnelheid. GEMETEN
  (SpellEffect 681059: aura 31, waarde 40). Maar 1259918 werkt via een dummy/periodiek effect (aura 226 met 2, 5, 60),
  en 1259686 start spell 1259688 "Elemental Blessing". Welke snelheids-aura die echt geven, heb ik niet gezien. Dus
  "telt niet op" is niet bewezen, maar ook niet weerlegd. GEMETEN: SpellEffect 1.60.1.71346. Conclusie AFGELEID.

---

## Nagemeten en goed

Alles GEMETEN in DB2 Forever 1.60.1.71346, tenzij anders staat.

**Wapens (ForeverWeapons.lua 373-374, enUS 5609-5616)**
- Alle `<S:id>` in de SHA- en rasregels bestaan met de goede naam (SpellName).
- SHA_1 "geen wapen in elke hand": Dual Wield 674 en 30798 zijn geen talent (TraitDefinition leeg; in dezelfde run
  wél 28 andere Shaman-talents gevonden = positieve controle).
- SHA_2: staf vanaf start klopt (SkillRaceClassInfo Staves, Shaman: Availability 1). 197 en 199 zonder talent klopt:
  16269 "Two-Handed Axes and Maces" staat niet in TraitDefinition (controle: 17364, 1223030, 16255, 415140 wel), en
  SkillLineAbility 197/199 hebben de Shaman-bit (64) in hun ClassMask. 2H Axes/Maces: Availability 0 = te leren
  (AFGELEID). Welke wapenmeester het leert = code-data (TRAINERS), niet door mij gemeten.
- Windshaper Skyborne kent 2H Maces al (SkillRaceClassInfo 2533, Availability 1).
- SHA_3: Flametongue "Slower weapons cause more fire damage per swing" (Wowhead-tooltip 8024, 12 dec 2026).
  Windfury geeft "2 extra attacks with 104 extra melee attack power" (tooltip 8232). Langzamer = harder: AFGELEID.
- SHA_4: levels 1/10/20/30 en 60 minuten (tooltips 8017/8024/8033/8232, 12 dec 2026).
- SHA_8: Mail vanaf 40 (SkillRaceClassInfo Mail, Shaman: MinLevel 40; trainer-data 8737 op 40).
- Richting (`ForeverDirection.lua:262-266`): Elemental/Resto éénhander + schild, Enhancement mace2/axe2/staf. Past bij
  de skills die de Shaman heeft (1H Maces, Axes, Daggers, Fist, Staves, 2H Axes, 2H Maces).

**Rassen**
- Shaman-rassen: Orc, Tauren, Troll, Dwarf, Windshaper Skyborne 96 (CharBaseInfo ClassID 7).
- ORC_C_CURSE "geen spell tegen vloeken": geen curse-removal in de Shaman-trainerlijst (`ForeverTrainerData.lua`,
  code-data uit WhatsTraining). Talents niet allemaal op naam nagelopen.
- TAU_2: 1259918 heeft waarden 2, 5 en 60 (SpellEffect). Past bij "2% per 5 seconden tot 60%" en "ongeveer 2,5
  minuut" (30 x 5 s). AFGELEID.
- Ghost Wolf +40% (zie boven).

**Talentboom 1082 (ForeverTalentNext.lua 107-158)**
- Boom 1082 heeft 50 nodes, 104724-104773 (TraitNode). Tabs op X: Elemental 1020-2820, Enhancement 5020-6820,
  Restoration 9080-10880. Rijen op Y: 2130, 2730, ... 5730 (7 rijen).
- Alle 28 spell ↔ node-paren in beide volgordes kloppen (TraitDefinition → TraitNodeEntry → TraitNodeXTraitNodeEntry).
  Concussion 16035 heeft twee entries; node 104772 (die MH gebruikt) zit in boom 1082, node 104722 niet.
- Alle `to`-rangen zijn ≤ MaxRanks (TraitNodeEntry). Bijvoorbeeld Riptide 1, Flurry 5, Mental Quickness 2,
  Totemic Focus 5 (MH neemt 2), Concussion 5 (MH neemt 4).
- Rij-poorten: 18 TraitCond-rijen, per tab 5/10/15/20/25/30 punten (valuta 3820), RequiredLevel 0. De tellende groepen
  (TraitNodeGroupXTraitNode) zijn precies de rijen erboven. Dus vroegste level per rij = punten + 10:
  rij 2 = 15, rij 3 = 20, rij 4 = 25, rij 5 = 30, rij 6 = 35, rij 7 = 40.
- Voorwaarden (TraitEdge): Stormstrike → Improved Stormstrike, Mental Quickness → Rage of the Farseer,
  Mental Dexterity → Flurry, Healing Way → Riptide. In beide volgordes komt de voorwaarde eerst, en op max-rang.
- Enhancement-volgorde nagerekend stap voor stap: elke poort gehaald. Eind 4/36/11 = 51 punten = level 60.
  Rage of the Farseer (rij 7) op punt 42 = level 51.
- Restoration-volgorde nagerekend: elke poort gehaald. Riptide (rij 7) = punt 31 = level 40. Eind 0/10/41 = 51.

---

## Niet gecontroleerd

- Of een slijpsteen echt naast de wapenbuff blijft (TWIJFEL 1).
- De items in SHA_8: 263412 "Totem of Charged Flames" uit de level 10 Fire-quest, relic 27763, en de totems
  5175-5178. Niet opnieuw gemeten.
- Purification Potion 13462 "vanaf level 47" (ORC_C_CURSE). Niet gemeten.
- Welke snelheids-aura 1259918 en 1259688 echt geven (TAU_C_SHA, SKY_C_SHA).
- Strength = 2 attack power per punt, en Agility zonder attack power (SHA_5). Niet gemeten.
- Stat-advies tegen meerdere actuele gidsen tellen (TWIJFEL 2). Niet gedaan.
- Of er in de Shaman-boom tóch een talent is dat vloeken weghaalt: niet alle 50 nodes op naam nagelopen.
- Wat de `learn = { "staff", "mace2", "axe2" }`-lijst precies doet, terwijl de staf al vanaf start bekend is.
  Code niet gelezen.
