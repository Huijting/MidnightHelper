# Releasepoort Druid, ronde B, deel 2: zinnen 9-16 (13 dec 2026)

**Wat:** dit is een onafhankelijke tweede controle van Deel 2 (zinnen 9-16) uit `RELEASEPOORT_DRUID_ZINNEN_2026-12-13.md`.
Ik heb het A-rapport en de andere documenten in `docs/` niet gelezen. Alles hieronder heb ik zelf gemeten of zelf beredeneerd.

**Bronnen:**
- **DB2 WoW Forever, build 1.60.1.71346** (product wowf; volgens wago.tools de nieuwste build, gemaakt op 9 dec 2026).
  Opgehaald via wago.tools-CSV op 13 dec 2026, met de scripts `druB2gate1.py` en `druB2gate2.py` (in de scratchpad).
- **Wowhead Forever-tooltips** (`nether.wowhead.com/forever/tooltip/...`), opgehaald op 13 dec 2026: 119 wapens en 7 npc's.
  Er mislukte niets.
- **Blizzard deep dive** "World of Warcraft: Forever Class Deep Dives — Hunter and Druid", 30 sep 2026,
  https://worldofwarcraft.blizzard.com/en-us/news/24301515. Gelezen op 13 dec 2026.
- **Blizzard Forever-hotfixthread** us.forums.blizzard.com/en/wow/t/2403040, de entry van 17 nov 2026.
- **De code van de addon** (alleen gelezen): `ForeverHowToPlay.lua`, `ForeverWeapons.lua`, `ForeverDirection.lua`,
  `ForeverBlock_Druid.lua`, `ForeverTalentNext.lua` en `Locales/enUS.lua`.

**Telling: 8 zinnen. 7 KLOPT, 0 FOUT, 1 TWIJFEL (zin 11).**

GEMETEN betekent: gezien in een bron die bij naam en datum hierboven staat. AFGELEID betekent: beredeneerd.

---

## Zin 9: KLOPT

> "**Shift-E** = your race spell (Shadowmeld for a Night Elf, War Stomp for a Tauren, Walk on Air for a Skyborne)."

- **GEMETEN (DB2):** spell 1259416 heet "Walk on Air". In SkillLineAbility hoort hij bij SkillLine 2980 "Skyborne Racial",
  met AcquireMethod 2 en RaceMasks_1 3.
  Zijn beschrijving: "Glide downward through the air for $d while controlling your direction of travel."
- **GEMETEN (DB2):** Shadowmeld 20580 hoort bij SkillLine 126 "Night Elf Racial". War Stomp 20549 hoort bij 124 "Tauren Racial".
- **GEMETEN (DB2 CharBaseInfo):** bij ClassID 11 (Druid) horen de rassen 4 (Night Elf), 6 (Tauren),
  95 (High Order Skyborne) en 96 (Windshaper Skyborne). Een Skyborne kan dus een Druid zijn.
- **GEMETEN (code):** in `ForeverBlock_Druid.lua` r.77 staat SHIFT-E = Shadowmeld / War Stomp / Walk on Air.
- **AFGELEID:** Walk on Air is volgens mij dé actieve Skyborne-racial. SkillLine 2980 heeft nog vier spells:
  Read Leyline, Elemental Insight, Wind Blessed en Skysight. Alleen Walk on Air heeft een duur ($d). Dat die vier
  passief zijn, heb ik niet gemeten.

## Zin 10: KLOPT

> "… you start with 0 Rage (10 Rage with all 5 points in the talent Furor; with fewer points it is a chance)."

- **GEMETEN (DB2 Spell):** de tekst van Furor 17056 is: "Gives you a $m1% chance to gain $/10;17057s1 Rage when
  shapeshifting into Bear Form or Dire Bear Form. …". Spell 17057 heeft effect 30 (energize) met base 100.
  100 gedeeld door 10 is 10 Rage.
- **GEMETEN (DB2 Trait):** de code gebruikt TraitNode 104939. Die gaat via TraitNodeEntry 129599 naar TraitDefinition 134400.
  Die heeft MaxRanks 5. De curves 85337 en 112809 geven 1→20, 2→40, 3→60, 4→80 en 5→100.
  De kans is dus **20% per punt** en 100% bij 5 punten.
- **GEMETEN (code):** `ForeverTalentNext.lua` r.229 bevat `S(104939, 17056, "Furor", 5)`.
- **AFGELEID:** "you start with 0 Rage". Dit staat niet in de tekst van Bear Form of Dire Bear Form, en ook niet in de deep dive.
  Het volgt wel uit de Furor-tekst: Furor geeft een kans op 10 Rage, dus zonder Furor krijg je niets.
- **Opmerking (GEMETEN, deep dive):** Furor op 5 punten laat je ook Energy opbouwen buiten Cat Form, en die Energy is
  weg zodra je Bear Form ingaat. Enrage "Now generates 10 initial Rage." Geen van beide spreekt de zin tegen.
- **Buiten de poort:** de rest van r.512 ("costs a good half of your base mana", "Leave the form and your Rage is gone")
  staat niet in de poortzin. Die heb ik niet gecontroleerd.

## Zin 11: TWIJFEL

> "- 50: Gift of the Wild (**Shift-X** in a group): from a book (Book: Gift of the Wild; it is not bound, so you can also
> buy it on the Auction House), not from the trainer; it needs Wild Berries. A stronger Wild Growth."

- **GEMETEN (DB2):** Gift of the Wild 21849 heeft BaseLevel 50 en het reagent Wild Berries (item 17021).
- **GEMETEN (DB2):** item 17682 "Book: Gift of the Wild" is via ItemXItemEffect gekoppeld aan ItemEffect 223037.
  Die heeft spell 21849 en TriggerType 6 (leren), plus 402265 "Learning" met Effect 36. Het boek leert dus 21849.
- **GEMETEN (DB2 ItemSparse 17682):** Bonding 0 (niet gebonden), RequiredLevel 50, BuyPrice 35000.
- **AFGELEID:** "you can also buy it on the Auction House". Een item met Bonding 0 is verhandelbaar. Of er echt boeken op het
  AH staan, hangt af van waar het boek vandaan komt (drop of verkoper). Dat heb ik niet gemeten.
- **GEMETEN (DB2):** er is een sterkere Wild Growth-rang 1238214 met BaseLevel 50.
- **GEMETEN (code):** in `ForeverBlock_Druid.lua` r.75 staat SHIFT-X = [group] Gift of the Wild / Mark of the Wild.
- **NIET GEMETEN — de reden voor TWIJFEL:** "not from the trainer". In SkillLineAbility heeft 21849 AcquireMethod 0 en
  ClassMask 1024. Mark of the Wild 1126 heeft precies dezelfde waarden, en die leer je wél bij de trainer.
  DB2 kan het verschil dus niet laten zien. Ook de deep dive noemt Gift of the Wild niet.
  Dat de spell alleen uit het boek komt, is dus niet bewezen. Het is ook niet weerlegd.
  - Zo los je het op: open in het spel op level 50 een druid trainer en kijk of Gift of the Wild ertussen staat.
    Of lees de tab "Teaches" van een druid trainer op wowhead.com/forever (in een browser).
  - Een veiligere zin, voor als het niet gemeten wordt:
    "- 50: Gift of the Wild (**Shift-X** in a group): from a book (Book: Gift of the Wild; it is not bound, so you can
    also buy it on the Auction House); it needs Wild Berries. A stronger Wild Growth."

## Zin 12: KLOPT

> "**Your weapon counts in a form.** Blizzard: in Bear, Cat and Dire Bear Form your auto attack does the damage per second
> of the weapon you hold; the form sets the speed. Enchants and procs on the weapon work too. So keep the weapon with the
> most damage per second, also for tanking."

- **GEMETEN (deep dive, 30 sep 2026):** "While Shapeshifted, the Druid's melee auto attack DPS (Damage Per Second) while in
  Bear Form, Cat Form, or Dire Bear Form is now the same as the DPS of the Druid's equipped weapon. But the speed of
  attack is changed to 1.0 or 2.5 seconds, depending on the form. Abilities that deal weapon damage likewise use these
  damage values."
- **GEMETEN (deep dive):** "Weapon enchantments and procs now all work while shapeshifted, including effects like
  weightstones, Crusader enchant, and Windfury Totem."
- **GEMETEN (DB2 SpellShapeshiftForm):** de CombatRoundTime is 1000 voor Cat, 2500 voor Bear en 2500 voor Dire Bear.
- De bron "Blizzard" klopt dus: het is de deep dive op worldofwarcraft.blizzard.com van 30 sep 2026.
- **AFGELEID:** "So keep the weapon with the most damage per second, also for tanking" is advies.
  Het volgt logisch uit de twee citaten.

## Zinnen 13, 14 en 15: KLOPT (alle drie)

> 13. "Your direction %s: take the weapon with the most damage per second, whatever its kind. Some staves have about a
> quarter less than other two-handers of the same level, so compare the number. …"
> 14. "Take the weapon with the most %s. A two-hander (%s) often beats a one-hander of the same level, but some staves have
> about a quarter less: compare the number."
> 15. "the one with the most damage per second; in a form the weapon type does not matter. Some staves have about a quarter
> less than other two-handers, so compare the number. …"

**De meting (GEMETEN, Wowhead Forever-tooltips en DB2 ItemDamageTwoHand, 13 dec 2026):**
Voor elk wapen deelde ik de DPS uit de tooltip door de DPS in de tabel ItemDamageTwoHand, bij hetzelfde item level en dezelfde quality.

| Soort | Aantal | Laagste | Hoogste | Midden (mediaan) |
|---|---|---|---|---|
| Staff | 59 | 0.727 | 1.005 | 0.742 |
| Two-Handed Axe | 15 | 0.990 | 1.005 | 0.998 |
| Two-Handed Mace | 15 | 0.992 | 1.002 | 0.998 |
| Polearm | 15 | 0.994 | 1.015 | 0.998 |
| Two-Handed Sword | 15 | 0.990 | 1.005 | 0.998 |

- **38 van de 59 staven** zitten op 0.727-0.745 (gemiddeld 0.740, dus ongeveer 26% minder). De andere 21 staven en alle
  60 andere tweehanders zitten rond 1.0. "About a quarter less" klopt dus, en "some staves" ook (38 van de 59).
- **Positieve controle:** de 60 niet-staven geven allemaal ongeveer 1.0. De methode meet dus goed.
- **Kenmerk:** alle 38 lage staven hebben in ItemSparse de vlag Flags_4 0x100, en geen van de 21 normale staven heeft die.
  Het zijn meestal casterstaven met een Equip-regel voor spell power.
  - Voorbeeld: Whiteout Staff 19101 en Crackling Staff 19102, ilvl 65, quality 3: 41.3 DPS tegenover een tabelwaarde van
    55.70 (0.741). Ze hebben "Equip: … magical spells and effects by up to 74." Die +74 past bij de hotfix-entry van
    17 nov 2026 in thread 2403040.
- **Paren met hetzelfde item level en dezelfde quality** (een staf tegenover de beste andere tweehander):
  - ilvl 20 q2: Wind Rider Staff 9.6 tegenover Dwarven Tree Chopper 13.0, dus 0.74.
  - ilvl 40 q3: Celestial Stave 26.5 tegenover Whirlwind Axe 35.6, dus 0.75.
  - ilvl 60 q4: Ironbark Staff 42.1 tegenover The Unstoppable Force 56.5, dus 0.74.
  - ilvl 33 q3: Lorekeeper's Staff 27.8 tegenover Heavehammer 27.7, dus 1.00. Dit is een normale staf.

**Per zin:**
- **Zin 14, "a two-hander often beats a one-hander":** GEMETEN in DB2. ItemDamageTwoHand is op elk item level ongeveer
  1.30 keer ItemDamageOneHand. Voorbeeld: ilvl 50 q3 geeft 43.51 tegenover 33.47.
  - AFGELEID: een lage staf (0.74 × 1.30 ≈ 0.96) zit ongeveer op het niveau van een eenhander. "Often" klopt dus.
- **Zin 14, de %s-soorten:** GEMETEN in de code (`ForeverWeapons.lua` r.603-605): Staves, Two-Handed Maces en
  "Polearms (from level 20)".
  - GEMETEN in DB2 SkillRaceClassInfo: skill 229 Polearms heeft voor de druid ClassMask 1024 en MinLevel 20.
    Staves (136) en Two-Handed Maces (160) hebben druid-rijen met MinLevel 0.
- **Zin 15, "in a form the weapon type does not matter":** GEMETEN in de deep dive (de auto attack gebruikt de DPS van het
  wapen). AFGELEID: dan maakt de soort niet uit.
- **Zin 13, "whatever its kind" (alleen een opmerking, geen fout):** GEMETEN in DB2 SkillRaceClassInfo.
  Een druid heeft geen rijen voor bijlen of zwaarden (44, 172, 43 en 55). Maces, Daggers, Fist Weapons en Polearms heeft hij wel.
  "Whatever its kind" gaat dus over de soorten die hij kan dragen. Zo leest een speler het ook.

## Zin 16: KLOPT

> "**New weapon type?** Learn it at a weapon master first, or you can't wear it. In your bear and cat forms your auto attack
> does the weapon's damage per second. A small upgrade is not worth a long trip."

- **GEMETEN (Wowhead Forever-tooltips, 13 dec 2026):** er zijn Weapon Masters in Forever, bijvoorbeeld:
  - 11865 Buliwyf Stonehand (Ironforge)
  - 11866 Ilyenia Moonfire (Darnassus)
  - 11867 Woo Ping (Stormwind)
  - 11868 Sayoc (Orgrimmar)
  - 11869 Ansekhwa (Thunder Bluff)
  - 11870 Archibald (Undercity)
  - 2704 Hanashi (Darkspear Trolls)
- **GEMETEN (DB2 GlobalStrings):** ERR_PROFICIENCY_NEEDED = "You do not have the required proficiency for that item."
- **GEMETEN (deep dive):** in Bear en Cat Form doet de auto attack de DPS van het wapen. Zie zin 12.
- **AFGELEID:** welke weapon master welke druid-wapensoort leert, heb ik niet gemeten. De "Teaches"-tab staat niet in de tooltip.
- **AFGELEID:** "A small upgrade is not worth a long trip" is advies.
- **Kleine nuance (GEMETEN in de code):** deze regel verschijnt vanaf level 10 (`ForeverWeapons.lua` r.606-607), maar
  Cat Form komt pas later. Dat maakt de zin niet onwaar.

---

## Samengevat

| Zin | Oordeel | Kern |
|---|---|---|
| 9 | KLOPT | 1259416 Walk on Air zit in Skyborne Racial; Skyborne 95/96 kan een Druid zijn |
| 10 | KLOPT | Furor: 20% per punt, 5 punten = 100%, 10 Rage; "0 Rage" is AFGELEID |
| 11 | TWIJFEL | Het boek leert 21849 (GEMETEN); "not from the trainer" is niet te meten in DB2 |
| 12 | KLOPT | Letterlijk de deep dive van Blizzard (30 sep 2026); CombatRoundTime 1000/2500/2500 |
| 13 | KLOPT | 38 van de 59 staven zitten op ~0.74 van de tabel; andere tweehanders op ~1.0 |
| 14 | KLOPT | Tweehand is ~1.30 keer eenhand; Polearms vanaf 20 |
| 15 | KLOPT | Zoals zin 13; de soort maakt niet uit (deep dive) |
| 16 | KLOPT | Weapon Masters bestaan; de foutmelding over proficiency bestaat; DPS in vorm (deep dive) |
