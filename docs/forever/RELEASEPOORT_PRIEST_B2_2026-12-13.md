**Telling: FOUT 0 / TWIJFEL 2** (zin 10 en zin 17; allebei dezelfde oorzaak: Vampiric Embrace op 25)

# Releasepoort Priest, ronde B, deel 2: zinnen 9-17 nagemeten (13 dec 2026)

Onafhankelijke controle. Gelezen: alleen `RELEASEPOORT_PRIEST_ZINNEN_2026-12-13.md` (Deel 2) en de genoemde regels in
`Modules/ForeverHowToPlay.lua` (r.355-378, r.720-778). De tekst in de Lua klopt woord voor woord met de zinnen.
NIET gelezen: PRIEST_CONTROLERONDE, DERDE_CHECK, VAMPIRIC_EMBRACE en het A-rapport.

Bronnen:
- **DB2** = wago DB2-tabellen, WoW Forever build 1.60.1.71346, via `tools/gamedata.py` (cache), gemeten op 13 dec 2026.
- **WH** = Wowhead forever-tooltip (nether.wowhead.com/forever/tooltip), via `gamedata spell`, 13 dec 2026.
- **Blok** = `Modules/ForeverBlock_Priest.lua` (MH's eigen toetsindeling; geen spelfeit, alleen gecontroleerd dat de tekst
  hetzelfde zegt als het blok).

Rekenregel talent-levels (GEMETEN in DB2 TraitCurrencySource, valuta 3820): 1 talentpunt per level van 10 t/m 60.
Een talent dat "X punten besteed" vraagt, kost zelf punt X+1. Punten op level L = L-9. Dus X besteed = level X+10:
10 = level 20, 15 = level 25, 20 = level 30, 30 = level 40 (AFGELEID uit de gemeten poorten).

---

## Zin 9 (r.369): KLOPT
"30: Prayer of Healing on Shift-2 (heals the player you pick and their group)"
- Level 30: GEMETEN. DB2 SpellLevels 596 (Prayer of Healing): BaseLevel 30, SpellLevel 30.
- "heals the player you pick and their group": GEMETEN. DB2 Spell 596: "heals the target and their party for $s1. Party
  members must be within $a1 yards of target."
- Shift-2: GEMETEN in Blok (`["SHIFT-2"] = Prayer of Healing`).

## Zin 10 (r.371): TWIJFEL (alleen Vampiric Embrace 25; de rest klopt)
- Mind Flay, Holy Nova, Inner Focus "20 at the earliest": KLOPT. GEMETEN poorten (DB2 TraitCond, boom 1114):
  Mind Flay groep 11620 -> cond 43494 = 10 besteed; Holy Nova 11613 -> 43488 = 10; Inner Focus 11606 -> 43482 = 10.
  Level 20 is AFGELEID (rekenregel). Steun: DB2 SpellLevels 15407 Mind Flay = 20, 15237 Holy Nova = 20 (GEMETEN).
- **Vampiric Embrace "25": TWIJFEL.**
  - GEMETEN: de talentpoort is 15 besteed (VE node 105820 -> groep 11619 -> cond 43493, SpentAmountRequired 15,
    RequiredLevel 0). Dat geeft level 25 (AFGELEID).
  - GEMETEN: maar DB2 SpellLevels 15286 (Vampiric Embrace) zegt BaseLevel 30, SpellLevel 30.
  - Bij de andere talenten valt SpellLevel precies samen met de poort (Mind Flay 20/20, Holy Nova 20/20,
    Penance 402174: 30/30, Prayer of Mending 401859: 40/40). Vampiric Embrace is de enige die afwijkt (poort 25, SpellLevel 30).
  - Welke van de twee het spel echt gebruikt, kan ik uit DB2 niet meten. Eén test in het spel beslist het: een Priest
    op level 25 met 15 punten besteed: kan hij Vampiric Embrace kiezen?
- Penance en Silence "30": KLOPT. GEMETEN: Penance (spell 402174 -> TraitDefinition 135364 -> entry 130563 -> node 105834
  -> groep 11604 -> cond 43480) = 20 besteed; Silence (15487 -> 135354 -> 130553 -> node 105824 -> groep 11618 -> cond 43492)
  = 20 besteed. Level 30 AFGELEID. Steun: SpellLevels 402174 = 30 (GEMETEN).
- Shadowform "40": KLOPT. GEMETEN: groep 11616 -> cond 43490 = 30 besteed -> level 40 (AFGELEID).
- (Prayer of Mending 40 staat ook in r.371: KLOPT. GEMETEN: groep 11609 -> cond 43484 = 30 besteed; SpellLevels 401859 = 40.)
- Positieve controle in dezelfde keten: cond 43493 (VE) kwam in deze ronde opnieuw terug met 15, net als eerder.
- Toetsen Shift-1, F1, Ctrl-3, Shift-F1, E, Ctrl-1, toets 1 (Mind Flay neemt Smite over): GEMETEN in Blok.
- Power Infusion: buiten de opdracht, niet gecontroleerd.

## Zin 11 (r.373): KLOPT
"No healing spell works in Shadowform. Leave it first: right-click the Shadowform icon at the top right of your screen."
- "No healing spell works": GEMETEN. DB2 Spell 15473 (Shadowform): "However, you may not cast healing spells while in
  this form." Aura-tekst: "You may not cast healing spells."
- Uitzetten met rechtsklik: DB2 SpellMisc 15473 Attributes_0 = 33882112 (= 0x02050000) GEMETEN. Het bit 0x80000000
  ("kan niet weggeklikt worden" in de gangbare attribuut-lijst) staat NIET aan. Dat de buff dus wegklikbaar is: AFGELEID.
  Geen positieve controle met een spell die dat bit wel heeft.
- "icon at the top right": AFGELEID (standaard plek van buffs in de Blizzard-UI; een andere UI-addon kan ze verplaatsen).

## Zin 12 (r.732, Discipline): KLOPT
"60: stronger ranks again, and Prayer of Spirit (block D): Divine Spirit for your whole group; it costs a Sacred Candle."
- Nieuwe ranks op 60: GEMETEN in DB2 SpellLevels (SpellLevel 60): Prayer of Healing 10961, Holy Nova 27801,
  Penance 1316995, Prayer of Mending 1240827, Divine Spirit 27841. Namen GEMETEN in DB2 SpellName. "Stronger" is AFGELEID
  (hogere rank).
- Prayer of Spirit op 60: GEMETEN. SpellLevels 27681 = 60.
- "Divine Spirit for your whole group": GEMETEN. Spell 27681: "Power infuses all party and raid members, increasing their
  Spirit by $s1 for $d". SpellEffect s1 = 40, aura 29, misc 4: precies dezelfde waarden als Divine Spirit 27841.
- Sacred Candle: GEMETEN. DB2 SpellReagents 27681 -> item 17029 x1; ItemSparse 17029 = "Sacred Candle".
  Positieve controle: 21562 -> 17028 "Holy Candle".
- "(block D)": MH-indeling, niet als spelfeit gecontroleerd.

## Zin 13 (r.753, Holy): KLOPT
Zelfde zin als 12, zelfde metingen.

## Zin 14 (r.774, Shadow): KLOPT
"60: stronger ranks of Mind Flay and Devouring Plague, and Prayer of Spirit ..."
- GEMETEN: SpellLevels 18807 (SpellName "Mind Flay") = 60; 19280 (SpellName "Devouring Plague") = 60.
- Prayer of Spirit en Sacred Candle: zie zin 12.

## Zin 15 (r.767): KLOPT
"Shadow Word: Death (Shift-4, from 32) ... if it lives, you lose 30% of your maximum health."
- Level 32: GEMETEN. SpellLevels 1309595 = 32.
- 30%: GEMETEN. Spell 1309595: "If your target is not killed ..., you take backlash damage equal to $s3% of your maximum
  health"; SpellEffect EffectIndex 2 ($s3) = 30.
- Shift-4: GEMETEN in Blok.

## Zin 16 (r.776): KLOPT
"If it does not die, you lose 30% of your maximum health." Zelfde meting als zin 15.

## Zin 17 (r.770): TWIJFEL (alleen "at 25")
"Then Vampiric Embrace (Ctrl-3, a talent) at 25: you are healed for 20% of your Shadow damage, and the rest of your
group for 10%. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner."
- "at 25": TWIJFEL, zelfde punt als zin 10 (poort 15 = 25, maar SpellLevels 15286 = 30).
- 10% voor de groep: GEMETEN. Spell 15286: "causes all party members to be healed for $s1% of any Shadow spell damage
  ... You receive $s2% increased healing on yourself from this effect."; s1 = 10, s2 = 100.
- 20% voor jezelf: AFGELEID uit "100% increased" op 10% = 20%.
- Ctrl-3, "a talent": GEMETEN (Blok; VE zit als node 105820 in de Priest-talentboom 1114).
- "up to 5 levels sooner": KLOPT. GEMETEN: spell 1225474 "Talented" (DB2 en WH): "You gain talent points every level
  starting at level $s1 instead of starting at level 10, but you still may not have more than 51 total talent points."
  s1 = 5. DB2 TraitCurrencySource geeft per rank 1 extra punt op level 9, 8, 7, 6, 5. Met alle 5 ranks is elk talent dus
  precies 5 levels eerder (AFGELEID).
- Het woord "perk": AFGELEID. GEMETEN is alleen dat Talented NIET in de class-boom zit: node 110298 hoort bij boom 1188
  (TraitSystem 45), de Priest-talentboom is 1114 (TraitSystem 10). Geen bron gezien die het letterlijk "perk" noemt;
  de Wowhead-tooltip zegt alleen "Talented". MH noemt het overal zo ("Legacy perk Talented"), dus de zin is wel
  consistent met de rest van MH. Geen fout.

---

## Voorstel bij de TWIJFEL (zin 10 en 17)
Geen FOUT, dus geen verplichte nieuwe zin. Advies: eerst de test in het spel (Priest level 25, 15 punten besteed,
lukt Vampiric Embrace?). Lukt het: zinnen laten staan. Lukt het niet: dan wordt het 30, bijvoorbeeld:
- zin 10: "Vampiric Embrace on Ctrl-3, 30."
- zin 17: "Then Vampiric Embrace (**Ctrl-3**, a talent) at 30: you are healed for 20% of your Shadow damage, and the rest
  of your group for 10%. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner."

## Wat ontbreekt / niet gemeten
- Of het spel bij Vampiric Embrace de talentpoort (25) of SpellLevel (30) volgt: alleen in het spel te meten.
- Het woord "perk" voor Talented: geen bron gezien (AFGELEID).
- Rechtsklik om Shadowform weg te halen en "top right": AFGELEID (attribuut-bit, standaard UI), niet in het spel getest.
- "(block D)" en de toetsen zijn MH-indeling: alleen vergeleken met ForeverBlock_Priest.lua, niet als spelfeit.
- De weggelaten stukken ("…") van zin 9, 10 en 15 vallen buiten deze lijst en zijn niet gecontroleerd.
- Power Infusion: buiten de opdracht.
