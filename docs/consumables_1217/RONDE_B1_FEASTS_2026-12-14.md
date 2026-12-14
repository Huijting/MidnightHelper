# Ronde B1: feasts en eten in 12.1.7 (14 dec 2026, mh-research Opus)

Bronnen:
- **DB2**: wago.tools via `tools/gamedata.py`, build **12.1.7.71423**, enUS. Gevolgde weg: ItemXItemEffect, dan
  ItemEffect, dan Spell/SpellEffect, en voor de getallen SpellScaling.
- **Wowhead-tooltip**: JSON (nether.wowhead.com), gelezen op 14 dec 2026.
- **Icy Veins**: de 12.1.7-pagina's "Last Updated Nov 30, 2026", gelezen via Exa op 14 dec. **Method** van 2 dec 2026 en
  **Noxxic** van 9 dec 2026.

De waardes van alle gerechten komen uit één tabel: spell **1219179 "Become Well Fed"** (SpellScaling, level 90).
- s2 = primary stat (coëfficiënt 0.381445).
- s4 = hoogste secondary stat (coëfficiënt 0.326582).
- s7 = Stamina (coëfficiënt 0.747632).
- GEMETEN (DB2).

## 1. Meet-tabel

De getallen komen uit de Wowhead-tooltip; de formules komen uit de DB2-beschrijving. Alles is GEMETEN, behalve waar
AFGELEID staat. Alle buffs duren **1 uur** (GEMETEN, `$462209d`; bij Medley `$461960d`).

| gerecht | id normaal / Hearty | use-spell normaal / Hearty | buff | effect |
|---|---|---|---|---|
| Silvermoon Parade (feast) | 255845 / 266985 | 1259659 / 1278895 | 457049 Well Fed / 462210 Hearty Well Fed | 98 Stamina + 50 primary stat |
| Harandar Celebration (feast) | 255846 / 266996 | 1259658 / 1278929 | 457049 / 462210 | 98 Stamina + 50 primary stat (precies gelijk aan Parade) |
| Blooming Feast (feast) | 242273 / 242745 | 1259656 / 1278909 | 457049 / 1232078 Hearty Well Fed | 98 Stamina + 64 hoogste secondary |
| Quel'dorei Medley (feast) | 242272 / 242744 | 1259657 / 1278915 | 461960 / 1232078 | 98 Stamina + 64 hoogste secondary (`$1219179s4*1`). **Geen primary.** |
| Feast of Knowledge (feast, nieuw recept) | 275266 / 275269 | 1296434 / 1303409 | 457049 / 1232078 | 1,1× Stamina + 1,1× secondary (`s7*1.1`, `s4*1.1`). Tooltip: "(98 * 1.1) Stamina and (65 * 1.1)". Uitgerekend ongeveer 108 Stamina + 71 à 72 secondary (AFGELEID). |
| Loa's Gathering (feast, nieuw recept) | 275265 / 275268 | 1296433 / 1303408 | 457049 / 1232078 | gelijk aan Feast of Knowledge |
| Royal Roast (eigen eten) | 242275 / 242747 | 1232917 "Refreshment" / 1233767 "Hearty Refreshment" | (Hearty) Well Fed | 50 primary stat, **geen Stamina** |
| Impossibly Royal Roast (eigen eten) | 255847 / 268679 | dezelfde use-spells als Royal Roast (ItemEffect GEMETEN) | idem | gelijk aan Royal Roast |
| Champion's Bento (eigen eten) | 242274 / 242746 | 1232919 / 1233768 | idem | 64 hoogste secondary, **geen Stamina** |
| Venom-Spiced Cutlets (eigen eten, nieuw recept) | 275258 / 275259 | dezelfde use-spells als Bento (ItemEffect GEMETEN) | idem | gelijk aan Champion's Bento |

Een paar losse punten.
- Wowhead toont de secondary bij oudere items als 64 en bij de 275xxx-items als 65. In DB2 is het dezelfde waarde (s4).
  Het verschil komt waarschijnlijk door afronding (AFGELEID).
- **Hearty**: het effect, de getallen en de duur zijn gelijk aan de gewone versie. Het enige verschil is dat de buff
  "persists through death" (blijft na doodgaan). Hearty items zijn ook Warband-bound. GEMETEN in de tooltip en de
  buff-beschrijving.

**Wat NIET gemeten is:**
- De beschrijving van 1219179 noemt "additional effects depending on the type of Midnight Food". In de tooltips staat
  geen extra effect. Een effect dat alleen op de server zit, kan ik niet meten. Of er per gerecht nog iets extra's is,
  weet ik dus niet.
- De nieuwe recepten (275xxx): ik weet niet hoe makkelijk spelers eraan komen, en ook niet of groepen ze echt neerzetten.
- Ik heb niet gesimmed. Welke stat per spec meer waard is, komt uit de gidsen, niet uit mijn eigen rekenwerk.

## 2. Zijn Silvermoon Parade en Harandar Celebration gelijk?

**Ja, precies gelijk. GEMETEN.**
- Dezelfde waardetabel: 98 Stamina + 50 primary, 1 uur.
- Dezelfde buff: 457049, en bij Hearty 462210.
- Het verschil zit alleen in de naam en het neergezette object.

Daarom doen de IV-verschillen tussen Parade en Harandar er niet toe. Dat geldt voor Holy Paladin, Devastation,
Augmentation en Preservation Evoker, Arcane en Fire Mage, Subtlety Rogue, Windwalker, Arms en Fury. Bij al deze specs
staat de andere feast al in `alternates`.

## 3. Advies per spec

### Specs die alleen Parade en Harandar wisselen: **blijft**
Holy Paladin, Devastation Evoker, Augmentation Evoker, Arcane Mage, Fire Mage, Subtlety Rogue, Windwalker, Arms, Fury:
**blijft**. Reden: het effect is identiek (GEMETEN, zie punt 2).

### Preservation Evoker: **blijft** (feast 266996)
IV schrijft: *"Hearty Royal Roast as the desired feast or Hearty Silvermoon Parade for your own personal food"*. De
labels zijn verwisseld: Royal Roast is eigen eten en de Parade is de feast. Allebei geven ze 50 primary (GEMETEN). Onze
feast en ons eigen eten (242747) zijn dus al wat IV bedoelt.

### Restoration Druid: **blijft** (feast 266996, eten 242747)
- IV: *"The different intellect Feast options are all very good (Silvermoon Parade, Quel'dorei Medley, Harandar
  Celebration)… The secondary stat food options are not viable."*
- **IV heeft het mis over Medley.** In DB2 geeft Medley Stamina + secondary, en geen Intellect (GEMETEN).
- Voeg Medley dus niet toe.
- Voeg ook Blooming Feast niet toe: dat is secondary, en IV noemt secondary "not viable". Method noemt Blooming wel.
- Impossibly Royal Roast staat al in `alternates`.

### Protection Paladin: feast **blijft** (242745). Eten: **Bento toevoegen aan alternates**
- IV: *"Use Champion's Bento (secondary stat) as your food buff of choice if a Feast is not available. If a Harandar
  Celebration (primary stat) / Blooming Feast (secondary stat) is provided… Either are fine… advisable to sim both."*
- Noxxic (9 dec, alleen schade): Harandar, Parade en Hearty Royal Roast staan op +1,30%. Medley, Blooming en Bento staan
  op +1,03%.
- Mijn advies: **voeg 242746 (en 242274) toe aan `alternates` van personalFood**.
- Rob kan ook kiezen voor **om naar 242746** als eten. Dat past bij IV en bij onze secondary-feast. Noxxic wijst juist
  naar Royal Roast. De bronnen zijn het dus oneens; daarom adviseer ik toevoegen, niet wisselen.

### Blood DK: feast **blijft** (242745). Eten: **Bento 242746 (+242274) toevoegen aan alternates**
IV: *"Harandar Celebration (primary) or Blooming Feast (secondary stats); either option is fine… personal food
equivalents… Royal Roast (primary stat) or Champion's Bento (secondary stat)."* Ons huidige eten (Royal Roast) blijft
best.

### Protection Warrior: feast **blijft** (242745). Eten: **Bento 242746 (+242274) toevoegen aan alternates**
IV: *"Harandar Celebration or Blooming Feast… Champion's Bento and Royal Roast are your two alternative food buffs… you
will not go wrong with either of them."*

### Tanks, extra en optioneel: **Hearty Feast of Knowledge 275269 toevoegen aan feast-alternates**
Dit geldt voor Blood DK, Prot Paladin en Prot Warrior. Feast of Knowledge is precies 1,1× Blooming Feast (GEMETEN). Hij
is dus strikt beter voor wie Blooming kiest (AFGELEID). Geen bron noemt hem bij deze tanks. Ook weet ik niet hoe vaak
hij beschikbaar is.

### Devourer DH: **Feast of Knowledge toevoegen aan feast-alternates, Bento toevoegen aan eten-alternates**
- IV (30 nov): *"secondary stats from food have started to outweigh the value of Intellect… seek to eat Feast of
  Knowledge when it is available, or Champion's Bento when it is not."*
- Method (2 dec, 12.1.7): *"Food: Harandar Celebration or Royal Roast"*. Dat is primary, gelijk aan ons nu.
- De twee bronnen zijn het oneens. Daarom raad ik nog **geen** wissel van `best` aan. Mijn advies:
  - **Voeg 275269 (+275266) toe aan de feast-alternates.**
  - **Voeg 242746 (+242274) toe aan de eten-alternates.**
- Als Rob IV volgt, wordt het **om naar 275269**.
- Let op: onze Devourer-best is de gewone **255845**. Bijna alle andere specs hebben een Hearty feast als best. Overweeg
  266985 of 266996 als best; dat is hetzelfde effect en blijft na doodgaan.

### Discipline Priest: **blijft** (best primary). **Voidweaver-keuzes toevoegen aan alternates**
- IV: *"For Voidweaver… Loa's Gathering or Feast of Knowledge… (or Venom-Spiced Cutlets as a personal food
  alternative.) For Oracle… Silvermoon Parade or Harandar Celebration… (or Royal Roast…)"*
- Onze data is per spec, niet per hero talent. Primary als best past bij Oracle en is veilig (NOTE_06).
- Advies:
  - **Voeg 275268 (+275265) en 275269 (+275266) toe aan de feast-alternates.**
  - **Voeg 275259 (+275258) toe aan de eten-alternates.**

### Alle andere specs: **blijft**
Ik heb bij geen andere spec een 12.1.7-verschil gevonden.
