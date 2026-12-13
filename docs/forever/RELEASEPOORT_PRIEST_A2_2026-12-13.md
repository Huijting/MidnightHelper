# Releasepoort Priest, ronde A, deel 2 (zinnen 9-17), WoW Forever build 1.60.1.71346, 13 dec 2026

**Telling: FOUT 0 / TWIJFEL 2**

TWIJFEL: zin 10 en zin 17, allebei om dezelfde reden (Vampiric Embrace "25"). Alle andere zinnen KLOPT.

Alle metingen hieronder zijn van 13 dec 2026, via `tools/gamedata.py` (wago.tools DB2 `--game forever`, build 1.60.1.71346, en
de Wowhead-Forever-tooltip, `nether.wowhead.com/forever/tooltip`, dezelfde dag). GEMETEN = zo gezien in die bron. AFGELEID =
geredeneerd. Ik heb de PRIEST_CONTROLERONDE-, DERDE_CHECK- en VAMPIRIC_EMBRACE-rapporten niet gelezen. Power Infusion is niet
gecontroleerd. Toetsen (Shift-2, Ctrl-3, enz.) zijn MH-eigen en vallen buiten deze poort.

## Zin 9 (r.369): Prayer of Healing op 30, "heals the player you pick and their group" - KLOPT

- GEMETEN: Prayer of Healing (spell 596): "Requires level 30"; tooltip "heals the target and their party for 179 to 191. Party
  members must be within 40 yards of target." (Wowhead Forever, 13 dec 2026). SpellLevels (DB2 Forever) geeft ook 30.
- Opmerking: "the player you pick" = het doelwit; de tooltip zegt "the target and their party". Dat is hetzelfde.

## Zin 10 (r.371): talentlevels - TWIJFEL (alleen Vampiric Embrace "25"; de rest KLOPT)

KLOPT, GEMETEN (DB2 Forever, 13 dec 2026):
- Talentpunten komen uit TraitCurrencySource, valuta 3820: een punt per level van 10 t/m 60 (ID 36242-36292, PlayerLevel
  10..60), dus punt n komt op level n+9.
- Een rij heeft een poort van 5 bestede punten per rij (TraitCond, SpentAmountRequired 5/10/15/20/25/30 per rij; boom 1114 = Priest).
  Een talent in rij r koop je dus als je 5*r punten hebt uitgegeven, het (5*r+1)-ste punt, dus op level 5*r+10 (AFGELEID uit
  deze twee gemeten feiten).
- Rij van elk talent = TraitNode.PosY (GEMETEN): Spirit Tap 2130 (rij 0), Improved Mind Blast 2730 (rij 1), Mind Flay 3330
  (rij 2), Vampiric Embrace 3930 (rij 3), Shadowform 5730 (rij 6); stap 600 per rij.
- Dus Mind Flay = 20 (klopt met de zin), Shadowform = 40 (klopt). Silence en Penance: SpellLevels 30 (GEMETEN) en de legacy
  Talent-tabel zet Silence op tier 4 = 30 (klopt). Holy Nova en Inner Focus: SpellLevels 20 voor Holy Nova (GEMETEN); de
  rij van Inner Focus is niet apart gemeten (AFGELEID uit "zelfde rij als Holy Nova", niet gezien).

TWIJFEL, Vampiric Embrace "25":
- GEMETEN voor 25: VE (node 105820) staat in boom 1114 op PosY 3930 = rij 3 en zit in rijgroep 11619; die rijregel is in
  een latere DB2-rij toegevoegd (TraitNodeGroupXTraitNode ID 268078, de rest staat rond 2530xx). Rij 3 = 15 punten = level 25.
- GEMETEN tegen 25: de spell zelf (15286) zegt "Requires level 30" (Wowhead Forever tooltip), SpellLevels geeft 30, en de
  legacy Talent-tabel zet VE op tier 4 (zoals Silence, dat op 30 staat). Zo lijkt VE verplaatst van rij 4 naar rij 3.
- Niet te meten zonder het spel: weigert Forever het talent op level 25 omdat de spell level 30 vraagt? Het DB2 zegt dat de
  boom het toestaat; of de spell-eis ook wordt afgedwongen is niet te zien. MH's eigen build-volgorde (ForeverTalentNext.lua)
  verwacht dit risico al ("if the game refuses it, MH names the next talent").
- Voorstel: laat de zin staan als iemand het op een level-25 Priest test, anders zachter, bijvoorbeeld:
  `Vampiric Embrace on Ctrl-3, 25 (30 if the game refuses it earlier).`

## Zin 11 (r.373): "No healing spell works in Shadowform ... right-click the Shadowform icon at the top right" - KLOPT

- GEMETEN: Shadowform (15473), Wowhead Forever: "However, you may not cast healing spells while in this form."
- GEMETEN: SpellMisc voor 15473, Attributes_0 = 33882112 = 0x02050000; bit 0x80000000 (de "kan niet geannuleerd worden"-vlag)
  staat NIET aan. AFGELEID: dus de speler kan de aura annuleren.
- AFGELEID (standaard WoW-UI, niet meetbaar in DB2): het rechtermuisklikken op het buff-icoon rechtsboven annuleert de aura.
  Alleen een speler met een andere buff-UI ziet het icoon elders; dat is geen fout in de zin.

## Zin 12, 13, 14 (r.732, r.753, r.774): Prayer of Spirit op 60, kost een Sacred Candle - KLOPT

- GEMETEN: Prayer of Spirit (27681), Wowhead Forever: "Requires level 60", "Reagents: Sacred Candle", "Power infuses all
  party and raid members, increasing their Spirit by 40 for 1 hour."
- GEMETEN: SpellLevels voor 27681 geeft 60 (eerder in deze ronde).
- "Divine Spirit for your whole group": dat is de Spirit-buff van Divine Spirit voor de groep; de tooltip zegt "increasing
  their Spirit". Prima.
- Zin 14, extra: "stronger ranks of Mind Flay and Devouring Plague" op 60. GEMETEN (SpellLevels Forever): spell 18807 = level
  60, spell 19280 = level 60 (en 19279 / 17314 = 52). De namen en rangen van deze ids komen uit ForeverTrainerData.lua
  (kandidaatbewering, niet als bewijs gebruikt); de levels zelf zijn gemeten.
- Zin 12/13 zeggen "stronger ranks again" zonder spell: niet apart gemeten, hoort bij de trainerdata (ForeverTrainerData),
  buiten deze poort.

## Zin 15 (r.767): Shadow Word: Death "from 32", "if it lives, you lose 30% of your maximum health" - KLOPT

- GEMETEN: Shadow Word: Death (1309595), Wowhead Forever: "Requires level 32" en "If your target is not killed by Shadow
  Word: Death, you take backlash damage equal to 30% of your maximum health." SpellLevels (DB2 Forever) geeft 32.
- Let op: dit is de Forever-versie (spell-id 1309595); het 30%-getal staat letterlijk in de tooltip, onafhankelijk van rank.

## Zin 16 (r.776): zelfde 30% - KLOPT

- Zelfde bron als zin 15.

## Zin 17 (r.770): Vampiric Embrace op 25, 20% eigen schade, 10% groep, perk tot 5 levels eerder - TWIJFEL (alleen "25")

- Percentages, KLOPT. GEMETEN: Vampiric Embrace (15286), Wowhead Forever: "causes all party members to be healed for 10% of
  any Shadow spell damage you deal for 30 sec. You receive 100% increased healing on yourself from this effect."
  AFGELEID: 10% x 2 = 20% voor jezelf, 10% voor de rest van de groep.
- Perk: KLOPT. GEMETEN (TraitCurrencySource, valuta 3820, build 71346): vijf rijen "Talented Rank 1 (Level 9)", "Rank 2
  (Level 8)", "Rank 3 (Level 7)", "Rank 4 (Level 6)", "Rank 5 (Level 5)", elk een extra punt. Dus met alle vijf ranks heb je
  5 punten extra, en elk talent is 5 levels eerder bereikbaar. "up to 5 levels sooner" klopt.
- "Talent levels here are the earliest": klopt, de basisformule (punt n op level n+9) geeft het vroegste.
- "25": zie zin 10 (TWIJFEL, spell zelf zegt level 30).

## Wat ik niet kon meten

- Of Forever het talent Vampiric Embrace echt op level 25 laat leren (spell zegt level 30). Alleen in het spel te zien.
- Het rechtsklik-annuleren van Shadowform zelf (alleen de vlag meetbaar).
- De rij van Inner Focus (alleen afgeleid uit Holy Nova).
- "Stronger ranks again" (zin 12/13): trainerdata, buiten deze poort.
