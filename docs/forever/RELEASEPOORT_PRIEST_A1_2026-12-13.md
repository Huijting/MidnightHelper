# Releasepoort Priest, ronde A, deel 1 (zinnen 1-8) - 13 dec 2026

**Telling: FOUT 0 / TWIJFEL 4** (zinnen 2, 6, 7, 8). KLOPT: zinnen 1, 3, 4, 5.

Build: WoW Forever 1.60.1.71346. Bron voor alles met "GEMETEN": `tools/gamedata.py` (wago.tools DB2 `--game forever` en
nether.wowhead.com/forever/tooltip, beide op 13 dec 2026). AFGELEID = door mij beredeneerd, niet gemeten.
Niet gedaan (beurtenlimiet 45): TraitCond-keten voor de talentlevel van Vampiric Embrace (zin 8). De wago-tabellen
`TrainerSpell` en `TraitNodeXTraitCond` bestaan niet voor deze build (HTTP 400); daarmee is niet te meten wat een trainer verkoopt.

## Spell-ids in de zinnen (GEMETEN, tooltip + DB2 SpellName)
- 17 = Power Word: Shield, 139 = Renew, 14524 = Wand Specialization, 1259823 = Eureka! (Priest). Alle vier kloppen.

## Zin 1 (FRACE_GNO_C_PRI) - KLOPT
- GEMETEN: Eureka! (1259823) werkt via SpellClassMask 150224528 (SpellClassOptions). Dat masker bevat de heal-families
  (Heal, Lesser Heal, Flash Heal, Greater Heal) en NIET Power Word: Shield (bit 0) en NIET Renew (bit 6). De tooltip
  zegt "non-periodic". Dus: werkt op heals, niet op Shield, niet op Renew (heal over time). De zin klopt.

## Zin 2 (FRACE_PRI_OWN) - TWIJFEL
- GEMETEN: elk van de 6 Priest-rassen heeft 2 eigen spells, op level 10 en 20 (CharBaseInfo + SpellLevels; Confounding
  Flash 1277455 "Requires level 10", Elune's Grace 2651 "Requires level 20" in de Forever-tooltip).
- GEMETEN: Elune's Grace (2651) en Confounding Flash (1277455) hebben in SpellLevels geen MaxLevel en geen
  vervolgrang-id in `ForeverSpellIds.lua` (kandidaat) - dat past bij "geen sterkere rang". De andere raciale spells
  hebben wel een vervolgrang (SpellLevels MaxLevel ingevuld, bv. Desperate Prayer 19236).
- NIET GEMETEN: "first rank from a quest" en "your trainer sells stronger ranks". Dat is server-kant (wie leert wat,
  beloning van een quest) en staat niet in DB2; `TrainerSpell` bestaat niet op wago voor deze build. De repo
  (`ForeverClassQuests.lua` r.1212-1237, `ForeverTrainerData.lua`) zegt het wel, maar dat is een bewering, geen bewijs.
  Ook niet gecontroleerd: de ids 19357 en 459706 bij Elune's Grace (zouden een sterkere rang kunnen zijn).
- Voorstel: laat de zin staan; controle in-game door Rob (Night Elf Priest: trainer bij level 20+, kijk of er een
  tweede rang van Elune's Grace is; dwerg/mens: trainer verkoopt Desperate Prayer / Feedback hogere rang).

## Zin 3 (FWADV_PRI_5) - KLOPT
- GEMETEN: Wand Specialization 14524 staat in de Discipline-tab (TalentTab 201 = Discipline, OrderIndex 0 = tab 1);
  boomknoop 105850 (TraitNodeEntry 130579) heeft MaxRanks 2; tooltip Forever: "Increases your damage with Wands by 25%".
  Dus `<T:1>`, 2 points, +25 percent klopt.
- AFGELEID/niet gemeten: "some levelling guides take it first" (de repo noemt MMOJUGG, 13 nov 2026; zelf niet
  nagelezen). "Early on your wand does a big part of your damage" is een algemene bewering, niet gemeten.

## Zin 4 (FMAC_S_PRIEST_RENEW) - KLOPT
- GEMETEN (SpellLevels): Renew Rank 5 = spell 6077, BaseLevel 32, MaxLevel 37. Rank 1 = 139 (level 8), Rank 4 = 6076
  (26), Rank 6 = 6078 (38). Dus "Rank 5 (from level 32)" klopt.
- AFGELEID: "cheaper" (lagere rang kost minder mana). Niet apart gemeten.

## Zin 5 (FMAC_S_PRIEST_INNERFOCUS) - KLOPT
- GEMETEN (Forever-tooltip 14751): "reduces the Mana cost of your next spell by 100% and increases its critical effect
  chance by 25% if it is a non-periodic spell and capable of a critical effect". Greater Heal is niet-periodiek en kan
  crit, dus de zin klopt.
- Let op (GEMETEN): Greater Heal (2060) is pas level 40 (SpellLevels BaseLevel 40). Onder level 40 doet dat deel van de
  macro niets; de zin zegt dat niet, maar beweert het ook niet fout.

## Zin 6 (ForeverBlock_Priest.lua r.94, CTRL-1) - TWIJFEL
- GEMETEN: Shadowform (15473) tooltip: "you may not cast healing spells while in this form". Dus "so you can heal"
  klopt als reden om eruit te gaan.
- NIET GEMETEN: dat je met rechtermuisklik op het icoon rechtsboven eruit gaat. Dat is gewone buff-annulering en
  waarschijnlijk waar, maar ik heb het niet in de client of een bron gezien (AFGELEID).

## Zin 7 (FHOWTO_EARLY_HEAL_SFB_FMT) - TWIJFEL
- GEMETEN: "No heal works in it" klopt (zelfde tooltip als zin 6).
- NIET GEMETEN: "(%s only turns it on)", dus dat de Shadowform-toets de vorm niet uitzet. De tooltip noemt 1.5 sec
  cooldown en geen toggle; of een tweede keer indrukken niets doet, is in-game te testen (AFGELEID, niet gemeten).

## Zin 8 (ForeverTalentNext.lua r.375-377, Shadow-note) - TWIJFEL
- GEMETEN: Vampiric Embrace (15286) is een Shadow-talent (Talent-tabel TabID 203 = Shadow); Forever-tooltip: "Requires
  level 30", SpellLevels BaseLevel 30. Heal: 10% van Shadow-schade voor de groep, 100% extra op jezelf.
- NIET GEMETEN: "the talent opens at 25" en "takes it at 27". De spell zelf eist level 30; 25 kan alleen kloppen via
  een perk (zin 17 zegt "up to 5 levels sooner"), maar die keten (TraitCond) heb ik niet kunnen meten
  (`TraitNodeXTraitCond` is niet op wago). Dus "opens at 25" is onbewezen, en 27 hangt daar weer aan.
- NIET GEMETEN: "Every guide levels as Shadow; Icy Veins and Mobalytics stay Discipline-heavy until 40, then respec"
  (gidsbewering, niet nagelezen).
- Voorstel als Rob dit niet in-game kan bevestigen: noem het niet als feit, bv. "This order takes Vampiric Embrace
  at 27 (the spell itself needs level 30; a perk can lower that): if the game refuses it, MH names the next talent."
