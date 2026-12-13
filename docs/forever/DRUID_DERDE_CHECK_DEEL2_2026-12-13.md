# Druid controleronde Forever: derde (beslissende) check, deel 2 (13 dec 2026)

Gemaakt door een onderzoekshelper (Opus), alleen-lezen. Er is niets aan de code veranderd.

**Bronnen (allemaal bekeken op 13 dec 2026):**
- **DB2 Forever** 1.60.1.71346 en **DB2 Classic Era** 1.15.9.71313, via `tools/gamedata.py` door de voordeur.
- **Wowhead Forever tooltip-JSON** (`nether.wowhead.com/forever/tooltip`), via gamedata.
- **Blizzard, "World of Warcraft: Forever Class Deep Dives — Hunter and Druid"**, 30 sep 2026:
  https://worldofwarcraft.blizzard.com/en-us/news/24301515/world-of-warcraft-forever-class-deep-dives-hunter-and-druid
- **Blizzard hotfix-draad (Kaivax)**, thread 2403040, titel nu "WoW: Forever Hotfixes - December 11, 2026":
  https://us.forums.blizzard.com/en/wow/t/2403040. Alleen de eerste 100.000 tekens zijn gelezen.

**Twee kanttekeningen:**
- **docs/ niet gelezen.** Mijn vaste regels verbieden mij iets onder `MidnightHelper/docs/` te lezen. Ik heb dus de
  rapporten van ronde A/B niet gelezen. Ik ken hun standpunten alleen uit de opdracht. Alles hieronder is opnieuw
  gemeten of opnieuw opgezocht.
- **probe_job botste één keer.** Een andere helper pakte mijn eerste `probe_job.txt`. Na elk resultaat heb ik
  gecontroleerd dat de regel `job: scratch dru3b.py` van mij was. Alle cijfers hieronder komen uit mijn eigen runs.

---

## Punt 1: Teleport: Moonglade

**Waar:** `Modules/ForeverHowToPlay.lua:115`

**Oud:** "- 10: Teleport: Moonglade, from a quest: you learn it the moment you accept the quest Moonglade (on the way to
Bear Form; Skyborne: after Child of Nature). It goes on your own Alt keys (block D). It is one way: back with your
Hearthstone, or with the druid flight master in Nighthaven."

**Besluit: KLOPT.** Geen nieuwe tekst nodig.

**Waarom:**
- GEMETEN (DB2 Forever 71346): spell 19027 heeft het effect LEARN_SPELL 18960. Spell 18960 is Teleport: Moonglade,
  met SpellLevels BaseLevel 10.
- GEMETEN (Wowhead Forever tooltip):
  - De quests 94913 en 94914 zeggen: "Use the spell "Teleport: Moonglade" to travel to Moonglade… speak with Dendrite
    Starblaze in the village of Nighthaven". Je hebt de spell dus al tijdens die quest.
  - Child of Nature is 94911 (Horde, "Speak with Turak Runetotem in Thunder Bluff") en 94912 (Alliance, "Speak with
    Sheldras Moontree in Stormwind").
- AFGELEID: "Leren op het moment dat je de quest aanneemt" is servergedrag en staat niet in DB2. Het volgt uit twee
  dingen:
  - de questtekst hierboven;
  - MH's eigen tabel, `ForeverClassQuests.lua:3417`, met de spell bij het aannemen (19027 → 18960).
- AFGELEID: "Skyborne: after Child of Nature" komt uit MH's eigen ketentabel (`ForeverClassQuests.lua` 236-249). De
  tooltips tonen geen voorgaande quest. Ze laten wel zien dat beide quests bestaan en dat de tekst klopt met die
  volgorde.
- GEMETEN, de vliegmeesters in Nighthaven (Wowhead Forever tooltip en DB2):
  - Silva Fil'naveth (11800) heeft de ondertitel "Darnassus Flight Master". Bunthen Plainswind (11798) heeft
    "Thunder Bluff Flight Master".
  - Allebei horen bij Cenarion Circle en staan in zone 493 (Moonglade).
  - DB2 TaxiNodes 62 en 63 heten "Nighthaven, Moonglade" (Horde en Alliance).
  - Per kant is er dus één vliegmeester. Het enkelvoud "the druid flight master" klopt dus vanuit de speler gezien.
- AFGELEID: dat die vliegmeesters alleen druids vliegen, is servergedrag (gossip). Het past bij hun ondertitel en bij
  Classic.
- AFGELEID: "One way" wil zeggen dat er geen terug-spell is. Er bestaan ook gewone Moonglade-vliegpunten (TaxiNodes 49
  en 69, GEMETEN). De tekst is dus niet fout, alleen niet volledig. Dat is geen reden om hem te veranderen.

---

## Punt 2: "a perk can bring them up to 5 levels sooner"

**Waar:** `Modules/ForeverHowToPlay.lua` regels 504, 526, 546 en 566. Steeds dezelfde zin: "Talent levels here are
the earliest; a perk can bring them up to 5 levels sooner."

**Besluit: KLOPT.**

**Waarom:**
- GEMETEN (DB2 Forever 71346, TraitCurrencySource, valuta 3820):
  - Normaal krijg je 1 punt per level, van level 10 tot en met 60 (51 rijen).
  - Talented rank 1 tot en met 5 geeft elk 1 extra punt, op de levels 9, 8, 7, 6 en 5.
- GEMETEN: TraitCurrency 3820 heeft SourcedMax 51. Het totaal blijft dus 51.
- AFGELEID: met rank 5 heb je vanaf level 9 steeds 5 punten meer. Elk talent dat N punten nodig heeft, komt dan 5
  levels eerder. Met een lagere rank is dat minder, en dat dekt "up to".
- AFGELEID: alle vier de druid-regels noemen levels van 20 of hoger: 20, 25, 30, 32, 36 en 40. Met de perk wordt dat
  15 of hoger. Het is dus geen probleem dat de talentboom misschien pas op 10 opengaat.
- De bron van ronde A1 (`ForeverDirection.lua:176`, Legacy-perk Talented, 17 nov) heb ik niet opnieuw gelezen. De
  DB2-meting hierboven is zelfstandig en zegt hetzelfde.

---

## Punt 3: "Your weapon counts in a form"

**Waar:** `Modules/ForeverHowToPlay.lua:1166`

**Oud:** "- **Your weapon counts in a form.** Blizzard: in Bear and Cat Form your normal hits do the damage of the weapon
you hold. So keep the best two-handed staff or mace, also for tanking."

**Besluit: FOUT (klein).** Blizzard zegt het in grote lijnen. Maar Blizzard noemt de schade per seconde, niet de schade
per klap. En het advies "two-handed staff or mace" botst met punt 5.

**Nieuwe tekst:**
```
- **Your weapon counts in a form.** Blizzard: in Bear, Cat and Dire Bear Form your auto attack does the damage per second of the weapon you hold; the form sets the speed. Enchants and procs on the weapon work too. So keep the weapon with the most damage per second, also for tanking.
```

**Waarom:**
- GEMETEN (Blizzard Deep Dive, 30 sep 2026, Druid → Shapeshifting): "While Shapeshifted, the Druid's melee auto attack
  DPS (Damage Per Second) while in Bear Form, Cat Form, or Dire Bear Form … is now the same as the DPS of the Druid's
  equipped weapon." Volgens de pagina bepaalt de vorm de aanvalssnelheid: 1,0 of 2,5 seconden.
- GEMETEN, dezelfde pagina: "Weapon enchantments and procs now all work while shapeshifted, including effects like
  weightstones, Crusader enchant, and Windfury Totem."
- GEMETEN (DB2 Forever 71346, SpellShapeshiftForm): CombatRoundTime is 1000 voor Cat, 2500 voor Bear en 2500 voor Dire
  Bear.
- AFGELEID: per klap doe je dus níet de schade van het wapen. Een staf met snelheid 2,9 doet in Cat Form (1,0 s) per
  klap veel minder dan op de tooltip staat. Per seconde klopt het wel. "The damage of the weapon" zet spelers dus op
  het verkeerde been.
- AFGELEID: "the best two-handed staff or mace" botst met punt 5. Sommige staven hebben ongeveer een kwart minder
  schade per seconde.

---

## Punt 4: "In Forever, Bear Form makes a lot more threat than in the old game"

**Waar:** `Modules/ForeverHowToPlay.lua:1167`

**Besluit: KLOPT.**

**Waarom:**
- GEMETEN, Bear Form (Passive2), spell 21178, effect MOD_THREAT (aura 10), alle scholen:
  - Forever 71346: +115%.
  - Classic Era 1.15.9.71313: +30% (EffectBasePoints 29, dus 29+1).
- GEMETEN, controle op de pantser-effecten in beide builds:
  - 1178: 180% in Forever, 180% in Classic (179+1).
  - 9635: 360% in beide.
  - De vormmaskers van 1178 en 9635 zijn in beide builds gelijk. Alleen de threat is veranderd.
- AFGELEID: SpellShapeshift heeft in geen van beide builds een rij voor 21178. Dat de server de passive aan Bear en
  Dire Bear Form koppelt, is dus afgeleid, uit de naam en uit Classic.
- GEMETEN (Blizzard Deep Dive, 30 sep 2026): het talent Feral Instinct "No longer increases threat in Bear Form."
  - De extra threat van dat oude talent heb ik niet gemeten.
  - AFGELEID: in Forever zit de bear-threat dus in de vorm zelf, niet meer in een talent.
- GEMETEN (hotfix-draad 2403040, 7 dec 2026): Blizzard verlaagde de threat-vermenigvuldiger van drie aanvallen:
  - Maul: 1.2 (was 1.75).
  - Lacerate: 1.5 en 2.3 (was 3.33).
  - Primal Bite: 2.1 (was 3).
  Dat gaat over de aanvallen, niet over de vorm. Het spreekt de zin niet tegen.

---

## Punt 5: "a two-hander almost always wins"

**Waar:** `Locales/enUS.lua`:
- 5431 `FWEAP_DIR_FORM_FMT`
- 5653 `FWADV_TWOHAND_FMT`
- 5662 `FDIRB_W_DRUIDFORM`

**Oud:**
- 5431: "Your direction %s: take the weapon with the most damage per second, whatever its kind; a two-hander almost
  always wins. More under \"Which weapon?\" in How you play."
- 5653: "Take the weapon with the most %s. A two-hander (%s) beats a one-hander of the same level almost every time."
- 5662: "the one with the most damage per second; in a form the weapon type does not matter, and a two-hander almost
  always wins. More under \"Which weapon?\"."

**Besluit: FOUT.** Een normale tweehander wint, maar een staf voor casters verliest net van een normale eenhander van
hetzelfde level. Ronde A3 had gelijk met ongeveer 74%. Ik heb dat opnieuw gemeten.

**Nieuwe tekst (de placeholders blijven gelijk, in dezelfde volgorde):**
```
FWEAP_DIR_FORM_FMT = "Your direction %s: take the weapon with the most damage per second, whatever its kind. Some staves have about a quarter less than other two-handers of the same level, so compare the number. More under \"Which weapon?\" in How you play.",
FWADV_TWOHAND_FMT = "Take the weapon with the most %s. A two-hander (%s) often beats a one-hander of the same level, but some staves have about a quarter less: compare the number.",
FDIRB_W_DRUIDFORM = "the one with the most damage per second; in a form the weapon type does not matter. Some staves have about a quarter less than other two-handers, so compare the number. More under \"Which weapon?\".",
```

**Waarom:**
- GEMETEN, normale schade per seconde (DB2 Forever 71346):
  - ItemDamageTwoHand en ItemDamageOneHand op ilvl 40: Q2 29,01 tegen 22,31, Q3 35,71 tegen 27,47.
  - Een normale tweehander is dus ongeveer 1,30 keer een eenhander.
- GEMETEN: de DB2-tabellen ItemDamageTwoHandCaster en OneHandCaster zijn precies gelijk aan de normale tabellen (ilvl 10,
  20, 40, 58 en 65). Die tabellen verklaren de echte waarden dus niet.
- GEMETEN, Wowhead Forever tooltip tegen DB2 ItemDamageTwoHand, op 13 dec:

  | Wapen | ilvl en kwaliteit | Tooltip-DPS | Tabel | Verhouding |
  |---|---|---|---|---|
  | Ley Staff (9513) | ilvl 10 Q2 | 5,34 | 7,16 | 74,6% |
  | Staff of the Deeproar (275291) | ilvl 58 Q2 | 33,48 | 45,08 | 74,3% |
  | Whiteout Staff (19101) | ilvl 65 Q3 | 41,29 | 55,70 | 74,1% |

  Alle drie hebben in ItemSparse bit 0x100 in Flags_4 (768, 1280 en 768).
- AFGELEID: een casterstaf haalt 0,74 × 1,30 ≈ 0,96 van een normale eenhander van hetzelfde level en dezelfde
  kwaliteit. Hij verliest dus net. Daarom is "almost always" fout.
- Let op: de bron in `ForeverWeapons.lua:319-320` leest de hotfix van 17 nov verkeerd.
  - GEMETEN (hotfix-draad, 17 nov): de regel luidt "Corrected Whiteout Staff and Crackling Staff so that they have the
    same stats: 25 Stamina, 25 Intellect, … 74 Spell Power from Weapon damage."
  - Dat zijn 74 punten spell power, geen 74% schade per seconde.
  - Het 74%-cijfer zelf klopt wel, maar alleen door de tooltip-meting hierboven.
- AFGELEID: de speler ziet die vlag niet. Het veilige advies is dus "vergelijk het getal". De tooltip toont de echte,
  verlaagde schade per seconde.
- Niet opnieuw gemeten: het cijfer van ongeveer 66% voor casterdolken. Daarom staat het niet in de nieuwe tekst.

---

## Punt 6: FWADV_DRU_NEWTYPE

**Waar:** `Locales/enUS.lua:5648`

**Oud:** "**New weapon type?** Learn it at a weapon master first, or you can't wear it. In your bear and cat forms your
hits use the form's own skill, not the weapon's, so a newly learned type works in a form right away: only its damage
per second counts. A small upgrade is not worth a long trip."

**Besluit: NIET TE MAKEN voor het deel over de skill. Dat deel moet weg.** Er is geen bron voor "use the form's own
skill, not the weapon's, so a newly learned type works in a form right away". Ook "only its damage per second counts"
is te sterk, want enchants en procs tellen ook mee.

**Veiligste tekst:**
```
FWADV_DRU_NEWTYPE = "**New weapon type?** Learn it at a weapon master first, or you can't wear it. In your bear and cat forms your auto attack does the weapon's damage per second. A small upgrade is not worth a long trip.",
```

**Waarom:**
- GEMETEN (Blizzard Deep Dive, 30 sep 2026): de pagina noemt wapenskill in vormen nergens. Wel staan er twee dingen:
  - de auto attack doet de DPS van het wapen;
  - "Weapon enchantments and procs now all work while shapeshifted".
- GEMETEN: in de hotfix-draad 2403040 staat niets over wapenskill in vormen. Ik heb alleen de eerste 100.000 tekens
  gelezen. Een lege zoekactie bewijst niets.
- GEMETEN (DB2, SpellShapeshiftForm Flags, puur als feit): Classic Era heeft Cat 112 en Bear/Dire Bear 80. Forever
  heeft 216 voor alle drie. De vorm is in Forever dus anders ingesteld. Wat elke bit betekent, heb ik niet
  vastgesteld. Het bewijst niets over skill.
- AFGELEID: in Classic Era telde in een vorm je level en niet je wapenskill. Dat is serverlogica, en niets wijst erop
  dat Forever het zo houdt nu het wapen wél meetelt. Zonder bron mag die belofte er niet in. Een nieuw geleerd type
  met lage skill kan in Forever vaker missen. Dat weten we niet.
- "Learn it at a weapon master first, or you can't wear it" en "A small upgrade is not worth a long trip" vallen
  buiten deze vraag. Die heb ik laten staan, maar niet opnieuw gecontroleerd.

---

## Punt 7: losse punten die nog niemand had gemeten

### 7a. Ragefire Chasm vanaf 13

**Waar:** HowToPlay:1167, "Ragefire Chasm (Horde) from level 13"

**Besluit: KLOPT.**

- GEMETEN (DB2 Forever 71346): LFGDungeons ID 3 (Ragefire Chasm) heeft ContentTuning 5244, met MinLevelSquish 13 en
  MaxLevelSquish 13.
- AFGELEID: min en max zijn allebei 13. De dungeon is dus op 13 afgesteld. Dat de server je pas vanaf 13 binnenlaat,
  is afgeleid.

### 7b. Dual Spec vanaf 40

**Waar:** HowToPlay:1169 (ook 78, 1155 en 1162)

**Besluit: KLOPT.**

- GEMETEN (Blizzard Deep Dive, 30 sep 2026, in de inleiding over talenten wisselen bij de class trainer):
  "Dual Specialization also becomes available at level 40."
- GEMETEN (DB2 Forever 71346): de spells 63644 (Activate Secondary Spec), 63645 (Activate Primary Spec) en 465546 "(DNT) Dual
  Spec" hebben geen SpellLevels-rijen. Het level staat dus niet in DB2. De bron is Blizzard.

### 7c. Book: Gift of the Wild, "a rare dungeon drop or the Auction House"

**Waar:** HowToPlay:568

**Oud:** "- 50: Gift of the Wild (**Shift-X** in a group): from a book (Book: Gift of the Wild, a rare dungeon drop or the
Auction House), not from the trainer; it needs Wild Berries. A stronger Wild Growth."

**Besluit: NIET TE MAKEN voor "dungeon drop". Waar het boek valt, vond ik nergens.**

**Veiligste tekst:**
```
- 50: Gift of the Wild (**Shift-X** in a group): from a book (Book: Gift of the Wild; it is not bound, so you can also buy it on the Auction House), not from the trainer; it needs Wild Berries. A stronger Wild Growth.
```

- GEMETEN (DB2 Forever 71346, ItemSparse) bestaan er twee boeken:
  - 17682 "Book: Gift of the Wild": ilvl 50, vereist level 50, kwaliteit 3 (Rare, blauw), Bonding 0.
  - 17683 "Book: Gift of the Wild II": vereist level 60.
  - In Classic Era 1.15.9 zijn ze hetzelfde.
- GEMETEN (Wowhead Forever tooltip 17682): "Classes: Druid", "Requires Level 50", geen regel "Binds when …".
- AFGELEID: Bonding 0 betekent niet gebonden. Je kunt het boek dus verhandelen, ook op de Auction House.
- AFGELEID: "rare" klopt als kwaliteit (blauw). Waar het boek vandaan komt, is niet gevonden:
  - DB2 kent geen dropbronnen.
  - De Wowhead Forever-pagina gaf op 13 dec geen bron (geen "Dropped by").
  - metaforge gaf 403.
  - Een zoekactie op 13 dec vond geen bron voor Forever.
- "Not from the trainer" en "it needs Wild Berries" vallen buiten deze vraag en zijn niet opnieuw gecontroleerd.

### 7d. Kruiden plukken in Travel Form

**Waar:** HowToPlay:121, "(40% faster, outdoors only; the guides say you can pick herbs without leaving it)"

**Besluit: KLOPT.** De zin zegt al "the guides say".

- GEMETEN, SpellMisc Attributes_0, in Forever 71346 en in Classic Era 1.15.9 hetzelfde:
  - 2366 (Herbalism / Herb Gathering) = 128, zonder bit 0x10000.
  - Controle in dezelfde run: 2575 (Mining) = 65680, mét bit 0x10000.
- GEMETEN: SpellShapeshift heeft geen rijen voor 2366 en 2575. De controle 5221 en 6807 heeft er wel.
- AFGELEID: bit 0x10000 is de bekende vlag NOT_SHAPESHIFT. Herbalism mist die vlag, dus plukken in een vorm mag.
  Mining heeft hem wel. Wat de server echt doet, is afgeleid.

### 7e. "Agility gives crit, armor and dodge"

**Waar:** `Locales/enUS.lua` 5654 `FWADV_STATS_FMT` en 5655 `FWADV_STATS_LOW_FMT`

**Besluit: KLOPT.**

- GEMETEN (GlobalStrings Forever 71346, DRUID_AGILITY_TOOLTIP): Agility geeft crit, Attack Power in Cat Form, armor en
  dodge.
- AFGELEID, voor de twee teksten:
  - 5654 zegt "crit, armor and dodge, and in %s also %s". Dat is compleet als daar Cat Form en attack power komen.
  - 5655 (de lage-levelversie) laat Cat Form weg. Dat klopt zolang je Cat Form nog niet hebt (Cat Form komt op 20,
    zie het commentaar in `ForeverWeapons.lua:324`).
  - Welke woorden de code in de %s zet, heb ik niet opnieuw nagelopen.

---

## Samenvatting

| Punt | Besluit |
|---|---|
| 1. Teleport: Moonglade (HowToPlay:115) | KLOPT |
| 2. Perk tot 5 levels eerder (504, 526, 546, 566) | KLOPT |
| 3. Wapen telt in een vorm (1166) | FOUT (klein): nieuwe tekst bij punt 3 |
| 4. Meer bear-threat dan vroeger (1167) | KLOPT (+115% tegen +30%) |
| 5. Tweehander wint bijna altijd (enUS 5431, 5653, 5662) | FOUT: drie nieuwe teksten bij punt 5 |
| 6. FWADV_DRU_NEWTYPE (enUS 5648) | NIET TE MAKEN voor het skill-deel: veiligste tekst bij punt 6 |
| 7a. Ragefire Chasm vanaf 13 | KLOPT |
| 7b. Dual Spec vanaf 40 | KLOPT |
| 7c. Book: Gift of the Wild (568) | NIET TE MAKEN voor "dungeon drop": veiligste tekst bij 7c |
| 7d. Kruiden in Travel Form (121) | KLOPT |
| 7e. Agility (enUS 5654, 5655) | KLOPT |
