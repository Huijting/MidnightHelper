# Releasepoort Mage, ronde B, deel 1 (12 dec 2026)

**Telling: FOUT 0, TWIJFEL 1**

Gecontroleerd: zin 1 t/m 4 uit `RELEASEPOORT_MAGE_ZINNEN_2026-12-12.md`, deel 1. Geen andere rapporten gelezen.
Bron: Forever DB2, build 1.60.1.71346 (wago.tools via `tools/gamedata.py`), en de Forever-tooltips van Wowhead
(nether.wowhead.com/forever, opgehaald 12 dec 2026). Verder `Modules/ForeverTrainerData.lua`.

De zinnen in de echte bestanden zijn gelijk aan de lijst (GEMETEN):
- zin 1: `Modules/ForeverHowToPlay.lua` regel 661.
- zin 2, 3, 4: `Locales/enUS.lua` regels 6044, 6048, 6049.
- macro's: `Modules/ForeverMacros.lua` regels 772-775 (`arcanewrath`), 784-785 (`iceblock`), 786-787 (`icelance`).

Hoe talent-levels hier zijn bepaald: in Forever krijg je 1 talentpunt per level, van level 10 tot 60
(GEMETEN, TraitCurrencySource, currency 3820: rijen "Level 10" t/m "Level 60", elk Amount 1). De perk "Talented"
geeft 1 tot 5 extra punten op level 5-9 (GEMETEN, zelfde tabel). Een talent dat "X punten uitgegeven" eist, kan dus
op zijn vroegst op level 10 + X (AFGELEID). De eisen komen uit TraitCond (SpentAmountRequired), niet uit de Classic
Talent-tabel.

Let op: andere helpers gebruiken dezelfde scratchpad. Twee keer draaide een job die niet van mij was. Ik heb die
opnieuw gedraaid. Elke uitkomst hieronder had mijn eigen `job:`-regel.

Niet nagekeken: Blizzard Forever-hotfixes tot en met 11 dec 2026 (de hotfix-tabellen heb ik niet gelezen). En niets
hiervan is in het spel getest.

---

## Zin 1: Improved Channeling (Arcane, "10:") — OK

Tekst: "First talent: Improved Channeling (5 points; with all 5, Arcane Missiles is no longer cut short when you are
hit, and Arcane Blast and Arcane Wrath have a 70% chance not to lose cast time)."

- **Spell 11237 = Improved Channeling.** GEMETEN (SpellName). Tooltip rang 1: "Gives your Arcane Missiles spell a
  20% chance and your Arcane Blast and Arcane Wrath spells a 14% chance to not lose casting time when you take
  damage." GEMETEN (Forever-tooltip).
- **5 punten.** GEMETEN: TraitDefinition 135343 → TraitNodeEntry 130542, MaxRanks 5 (node 105813, boom 1112).
- **Met 5 punten 100% en 70%.** GEMETEN: TraitDefinitionEffectPoints 135343 → curve 83114 (20/40/60/80/**100**)
  en curve 85472 (14/28/42/56/**70**). Dat curve 83114 bij Arcane Missiles hoort en 85472 bij Arcane Blast/Wrath is
  AFGELEID (rang 1 = 20 en 14, zoals de tooltip zegt).
- **"no longer cut short when you are hit".** AFGELEID: Arcane Missiles wordt gekanaliseerd. "Geen casttijd
  verliezen" bij een kanaal betekent: het kanaal wordt niet korter door schade. Met 100% gebeurt dat nooit meer.
- **Eerste talent op level 10.** GEMETEN: het eerste punt komt op level 10 (TraitCurrencySource). Node 105813 heeft
  geen TraitCond (geen van zijn groepen 11582, 12730-12734 heeft een conditie; TraitNodeGroupXTraitCond gaf voor
  andere groepen wél 6 rijen, dus de zoekopdracht werkte). Er loopt ook geen pijl (TraitEdge) naar node 105813
  (dezelfde zoekopdracht vond wél 2 pijlen naar andere nodes). Dus hij kan op level 10 als eerste punt. AFGELEID.

## Zin 2: macro `arcanewrath` + `FMAC_S_MAGE_ARCANEWRATH` — OK

Tekst: "Presence of Mind (from level 30) for an instant Arcane Wrath; hold Shift to add both trinkets and Arcane Power
(from 40)." Macro (level 25), nu zonder `/stopcasting`:
`/use [mod:shift] 13` · `/use [mod:shift] 14` · `/cast [mod:shift] {12042}` · `/cast {12043}` · `/cast {1326079}`

Getallen en levels:
- **Spell-id's kloppen.** GEMETEN (SpellName): 12042 Arcane Power, 12043 Presence of Mind, 1326079 Arcane Wrath.
- **Arcane Wrath 3,5 s cast, level 25.** GEMETEN (tooltip: "3.5 sec cast", "6 sec cooldown", "Requires level 25").
  Macro-rij level 25 klopt daarmee.
- **Presence of Mind maakt Arcane Wrath instant.** GEMETEN (tooltip PoM: "your next Mage spell with a casting time
  less than 10 sec becomes an instant cast spell"). 3,5 s is minder dan 10 s, dus instant. AFGELEID.
- **PoM vanaf level 30.** GEMETEN: TraitCond 43460 op groep 11585 (waar PoM-node 105801 in zit): 20 punten
  uitgegeven in groep 12731. AFGELEID: op level 29 heb je 20 punten, het 21e punt (voor PoM) komt op level 30.
- **Arcane Power vanaf level 40.** GEMETEN: TraitCond 43463 op groep 11583 (node 105798): 30 punten uitgegeven in
  groep 11582. Plus een pijl van PoM naar Arcane Power (TraitEdge 124786: 105801 → 105798), dus je hebt PoM eerst
  nodig. AFGELEID: het 31e punt komt op level 40. Klopt.
- **Alles in één druk.** GEMETEN (SpellCooldowns + SpellCategories): PoM en Arcane Power hebben StartRecoveryTime 0
  en StartRecoveryCategory 0, dus geen global cooldown. AFGELEID: na PoM (en Arcane Power) kan Arcane Wrath in
  dezelfde druk nog worden gecast. Trinkets met `/use` zitten normaal ook niet op de global cooldown (AFGELEID).

De vraag: is de macro zonder `/stopcasting` beter of slechter? (alles AFGELEID uit de gemeten getallen en de gewone
werking van WoW-macro's; niet in het spel getest)
- **Je drukt twee keer terwijl je al Arcane Wrath cast en PoM is niet klaar** (de normale situatie; PoM heeft 3 min
  cooldown). Met `/stopcasting` breekt de tweede druk je eigen cast van 3,5 s af en begint opnieuw. Wie snel twee
  keer drukt, verliest dus casttijd. Zonder `/stopcasting` doet de tweede druk niets en loopt je cast gewoon door.
  **Hier is zonder beter.** Dit is het grootste punt, want het gebeurt vaak.
- **Je drukt midden in een ándere cast** (Frostbolt, Arcane Missiles), PoM is klaar. Met `/stopcasting` stopt die
  andere cast en komen PoM + Arcane Wrath meteen. Zonder `/stopcasting` gebeurt er niets tot die cast klaar is
  (alleen vlak voor het eind zet het spel je druk in de wachtrij). Hier was mét iets sneller, maar je verliest dan
  wel de andere cast. PoM en Arcane Power hebben in Forever niet de vlag "mag tijdens een andere cast"
  (SpellMisc Attributes_4 = 0, GEMETEN; wat die bit betekent is AFGELEID).
- **Je drukt midden in een andere cast en PoM is níét klaar.** Met `/stopcasting` breek je die cast af en start je
  een Arcane Wrath van 3,5 s. Zonder gebeurt er niets. Zonder is beter.
- **Conclusie: zonder `/stopcasting` is beter voor deze knop.** Het enige nadeel: midden in een andere cast moet je
  even wachten. De tekst belooft niets over afbreken, dus de tekst klopt.

Kleine opmerking (geen fout): zolang PoM op cooldown staat, geeft elke druk een rode foutmelding ("not ready") voor
de PoM-regel. De macro gaat daarna gewoon door naar Arcane Wrath. Dat is normaal voor dit soort macro's.

## Zin 3: macro `iceblock` + `FMAC_S_MAGE_ICEBLOCK` — OK (met een opmerking)

Tekst: "Ice Block; press again to break it early. Shift = Cold Snap (Frost talent, from level 30), so Ice Block is
ready again." Macro (level 25): `/stopcasting` · `/cancelaura {11958}` · `/cast [mod:shift] {12472}; {11958}`

- **Spell-id's kloppen.** GEMETEN (SpellName): 11958 Ice Block, 12472 Cold Snap. Beide zijn talenten in Forever
  (TraitDefinition 135299 en 135296).
- **"press again to break it early".** AFGELEID uit de macro: de tweede druk doet eerst `/cancelaura Ice Block`
  (blok weg) en probeert dan Ice Block te casten. Dat lukt niet, want Ice Block heeft 5 min cooldown (GEMETEN:
  tooltip "5 min cooldown", SpellCooldowns CategoryRecoveryTime 300000). Dus de tweede druk breekt het blok. Klopt.
- **Cold Snap zet Ice Block klaar.** GEMETEN: tooltip Cold Snap "Finishes the remaining cooldown on all your other
  Frost spells." Ice Block heeft SchoolMask 16 = Frost (SpellMisc). AFGELEID: Cold Snap reset Ice Block. Klopt.
- **Cold Snap is een Frost-talent vanaf level 30.** GEMETEN: TraitCond 43473 op groep 11597 (Cold Snap-node
  105766): 20 punten uitgegeven in groep 12741. Groep 12741 bevat ook Ice Lance (105767) en Ice Block (105769), dus
  de Frost-boom. AFGELEID: 21e punt = level 30. Klopt.
- **Macro-rij level 25 voor Ice Block.** GEMETEN: TraitCond 43474 op groep 11598 (Ice Block-node 105769): 15 punten
  in groep 12742. AFGELEID: level 25. Klopt.

Opmerking (geen fout, wel iets wat de tekst niet zegt): `/cancelaura` staat vóór de Shift-keuze. Druk je Shift
terwijl je ín je Ice Block zit, dan breekt de macro óók je blok, en daarna gaat Cold Snap af. Dat is niet erg:
in Ice Block kun je toch geen spells casten (GEMETEN, tooltip Ice Block: "you cannot attack, move, or cast spells"),
en Cold Snap zit niet op de global cooldown (StartRecoveryTime 0, GEMETEN). Dus Shift in het blok, dan nog een keer
drukken = meteen een nieuw blok. Wil je het melden, dan kan het zo (voorstel, niet nodig):
"... Shift = Cold Snap (Frost talent, from level 30), so Ice Block is ready again (inside the block, Shift also
breaks it)."

Ook (geen fout): "from level 30" is zonder de perk "Talented". Met die perk kan het tot 5 levels eerder. Zin 1 legt
dat uit in de speluitleg; de macro-zinnen noemen steeds het level zonder perk. Dat is consequent.

## Zin 4: macro `icelance` + `FMAC_S_MAGE_ICELANCE` — TWIJFEL

Tekst: "Stops your cast for Ice Lance (more damage to frozen enemies); Shift = Fire Blast, Ctrl = Cone of Cold (from
level 26)." Macro (level 20): `/stopcasting` · `/cast [mod:shift] {2136}; [mod:ctrl] {120}; {1312002}`

Wat klopt:
- **Spell-id's.** GEMETEN (SpellName): 1312002 Ice Lance, 2136 Fire Blast, 120 Cone of Cold.
- **Ice Lance is instant, meer schade tegen bevroren vijanden.** GEMETEN (tooltip: "Instant", "Deals 300% increased
  damage to Frozen targets"). Dus "stops your cast" is zinvol, en "more damage to frozen enemies" klopt.
- **Ice Lance vanaf level 20.** GEMETEN: tooltip "Requires level 20"; TraitCond 43475 op groep 11599: 10 punten in
  groep 12743 (AFGELEID: level 20). Macro-rij level 20 klopt.
- **Cone of Cold vanaf level 26.** GEMETEN: tooltip "Requires level 26" en ForeverTrainerData (l = 26, id 120).
- `{2136}` en `{120}` worden de naam zonder rang, dus je cast je hoogste rang (GEMETEN, `FillTpl` in
  ForeverMacros.lua regel 595-597).

Waarom TWIJFEL:
- **Fire Blast en Ice Lance delen waarschijnlijk hun cooldown.** GEMETEN (SpellCategories): Fire Blast (2136, 2137,
  8412, 10199) en Ice Lance (1312002, 400640, 1240047) hebben allemaal Category 19, "Quick Damage - Spell"
  (SpellCategory). En beide hebben hun 8 s cooldown als **categorie**-cooldown (SpellCooldowns: CategoryRecoveryTime
  8000, RecoveryTime 0, voor 2136 en voor 1312002). AFGELEID: spells in dezelfde categorie met een categorie-cooldown
  delen die cooldown. Dan staat Fire Blast na een Ice Lance ook 8 s op cooldown, en andersom. Niet in het spel getest.
- De zin is dus niet onwaar. Maar een speler leest "Shift = Fire Blast" als een extra aanval na Ice Lance. Als de
  cooldown gedeeld is, werkt dat niet: het is óf Ice Lance óf Fire Blast. (Fire Blast is dan het alternatief als de
  vijand niet bevroren is; dat het dan meer schade doet dan Ice Lance heb ik niet gemeten.)

Voorstel:
1. Eerst in het spel testen (Rob of Cisca, Frost-mage vanaf level 20 met Fire Blast): cast Ice Lance en kijk of
   Fire Blast op de actiebalk meteen ook 8 s cooldown krijgt.
2. Is de cooldown gedeeld, pas dan de zin aan, bijvoorbeeld:
   "Stops your cast for Ice Lance (more damage to frozen enemies); Shift = Fire Blast instead (they share one
   cooldown), Ctrl = Cone of Cold (from level 26)."
   Daarna `tools/check_drift.py` draaien, want de vertalingen volgen het Engels.
3. Is de cooldown níét gedeeld (bv. door een hotfix), dan is de zin OK zoals hij is.
