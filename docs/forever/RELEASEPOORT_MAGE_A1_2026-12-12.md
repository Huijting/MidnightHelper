Telling: FOUT 0, TWIJFEL 1

# Releasepoort Mage, ronde A, deel 1 (zinnen 1-4), 12 dec 2026

Spel: WoW Forever, build 1.60.1.71346. Bron van de meting: wago.tools DB2 (forever) en Wowhead Forever-tooltip (nether.wowhead.com/forever/tooltip, 12 dec 2026), plus `Modules/ForeverTrainerData.lua`.
Niets in de code of docs veranderd. Elke bewering is GEMETEN of AFGELEID.

## Zin 1: Improved Channeling (HowToPlay, Arcane, "10:") — OK

- 5 punten: GEMETEN. TraitNodeEntry MaxRanks = 5 (TraitDefinition met SpellID van Improved Channeling, node 105813, boom 1112).
- Arcane Missiles niet onderbroken bij een treffer: GEMETEN. Curve 83114 (TraitDefinitionEffectPoints naar CurvePoint) = 20/40/60/80/100 over rang 1-5. Rang 5 = 100%.
- Arcane Blast en Arcane Wrath 70% kans geen cast-tijd te verliezen: GEMETEN. Curve 85472 = 14/28/42/56/70. Rang 5 = 70%. De tooltip bevestigt het effect.
- "Eerste talent, level 10": AFGELEID. Node 105813 zit alleen in groepen zonder TraitCond. Dan zijn 0 punten nodig, dus level 10 + 0 = 10. (Positieve controle van de methode: groep 11353 naar cond 42798 gaf wel een treffer.)
- Zinsdeel "perk kan talent tot 5 levels eerder brengen" niet nagekeken (staat niet in zin 1 van de lijst).

## Zin 2: FMAC_S_MAGE_ARCANEWRATH + macro `arcanewrath` — OK, met 1 TWIJFEL (macro-gedrag)

Levels (allemaal GEMETEN, TraitCond = 10 + punten):
- Presence of Mind: level 30 (TraitCond 43460, 20 punten). Tekst "from level 30" klopt.
- Arcane Power: level 40 (TraitCond 43463, 30 punten). Tekst "from 40" klopt.
- Arcane Wrath: level 25 (TraitCond 43461, 15 punten; tooltip "Requires level 25"). Macrorij `level 25` klopt.
- Arcane Blast: level 20 (TraitCond 43462, 10 punten).
Mechanica:
- Arcane Wrath heeft 3,5 s cast en 6 s cooldown: GEMETEN (Wowhead-tooltip). Dat komt overeen met het commentaar in de macrorij.
- Presence of Mind maakt de volgende Mage-spell met cast onder 10 s instant: GEMETEN (tooltip). Dus een instant Arcane Wrath klopt.
- Presence of Mind en Arcane Power zitten niet op de GCD: GEMETEN (SpellCategories StartRecoveryCategory = 0). Dus alle drie `/cast`-regels kunnen in een druk.
- Shift voegt beide trinkets (slot 13 en 14) en Arcane Power toe: GEMETEN uit de macrotekst (`/use [mod:shift] 13`, `/use [mod:shift] 14`, `/cast [mod:shift] 12042`).

TWIJFEL (macro zonder `/stopcasting`):
- Wat we niet kunnen meten in de tabellen: wat een tweede druk doet terwijl Arcane Wrath (3,5 s) al aan het casten is zonder Presence of Mind. De regel `/cast 1326079` start dan opnieuw, en de client kan je eigen cast afbreken. Dat is AFGELEID, niet GEMETEN.
- Onder level 30 (level 25-29) kent de speler Presence of Mind nog niet. `/cast 12043` doet dan niets of geeft een foutmelding; de Wrath-regel werkt nog wel.
- De zin in de tekst zelf beweert dit niet, dus de zin klopt. Alleen het gedrag van de macro is niet bewezen.
- Voorstel: laat dit staan zoals het is, en laat Rob het in het spel testen (level 30+: twee keer snel drukken tijdens de cast). Zet dit in `docs/TESTLIJST.md`.

## Zin 3: FMAC_S_MAGE_ICEBLOCK — OK

- Cold Snap is een Frost-talent en vanaf level 30: GEMETEN. TraitCond 43473 = 20 punten in groep 12741, dus 10 + 20 = 30.
- Cold Snap zet de cooldown van je andere Frost-spells terug: GEMETEN (Wowhead-tooltip: "Finishes the remaining cooldown on all your other Frost spells").
- Ice Block is een Frost-spell: GEMETEN (SpellMisc SchoolMask 16 voor 11958). Dus "Ice Block is ready again" is AFGELEID uit die twee metingen en klopt.
- Ice Block-talent: level 25 (TraitCond 43474), 5 min cooldown: GEMETEN. Past bij de macrorij `iceblock` (level 25).
- "Press again to break it early": AFGELEID uit de macro (`/cancelaura 11958` staat erin, plus `/stopcasting`). Niet in-game gemeten, maar de regel is er.
- Shift = Cold Snap: GEMETEN uit de macro (`#showtooltip [mod:shift] 12472; 11958` en `/cast [mod:shift] 12472; 11958`; 12472 is Cold Snap).

## Zin 4: FMAC_S_MAGE_ICELANCE — OK

- Ice Lance vraagt level 20: GEMETEN (tooltip "Requires level 20", TraitCond 43475 = 10 punten). Macrorij `icelance` heeft level 20. Klopt.
- "More damage to frozen enemies": GEMETEN. Tooltip: "Deals 300% increased damage to Frozen targets."
- Shift = Fire Blast (2136): GEMETEN. Trainerlevel 6 (`ForeverTrainerData.lua` regel 354, `l = 6`). School Fire, op de GCD. Er is geen probleem met bereik of level.
- Ctrl = Cone of Cold (120), "from level 26": GEMETEN. `ForeverTrainerData.lua` regel 399: `l = 26, id = 120, "Cone of Cold"`. Klopt met de tekst. (Rang 2, id 8492, komt op level 34.)
- Macro `/stopcasting` vooraan: AFGELEID uit de macrotekst, past bij "Stops your cast for Ice Lance".
- Opmerking, geen fout: tussen level 20 en 25 doet Ctrl niets, want Cone of Cold komt pas op 26. De zin zegt "from level 26", dus de tekst is eerlijk.

## Samenvatting

| Zin | Uitslag | Soort |
|---|---|---|
| 1 | OK | GEMETEN (rangen, percentages), level 10 AFGELEID |
| 2 | OK, 1 TWIJFEL | Levels GEMETEN; macro-gedrag zonder `/stopcasting` AFGELEID |
| 3 | OK | GEMETEN, reset van Ice Block AFGELEID uit twee metingen |
| 4 | OK | GEMETEN |

Telling: FOUT 0, TWIJFEL 1 (zin 2, macro-gedrag, niet meetbaar in DB2).
