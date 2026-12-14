# Ronde A — speelkaart 269 Windwalker Monk (patch 12.1.7, interface 120107)

Gemaakt op 14 dec 2026 door een ronde-A-helper. Alleen gelezen en gemeten; geen code en geen locales veranderd.
Ronde B moet dit nog onafhankelijk nakijken.

## Woorden in dit verslag

- **GEMETEN**: zelf gezien in een bron met naam en datum (DB2-tabel met build, tooltip, gids met datum).
- **AFGELEID**: zelf beredeneerd uit wat wel gemeten is.
- **NIET GEMETEN**: niet bekeken of niet te zien. Een lege zoekopdracht bewijst niets.

## Uitslag

15 sleutels bekeken (IDEA, S1-S4, AOE, MISTAKE, HERO1, HERO2, W1-W4, WAOE, TERMS).

- **OK: 13**
- **FOUT: 2**
  - **S1** (quiz-vorm, de inhoud klopt): {SPELL:1249625} (Zenith) staat er 2 keer in. Dan pakt de quiz-code een
    andere spell, namelijk Tigereye Brew (1261849). Dat is de verkeerde vraag. Dit was het bekende probleem.
  - **W4**: "Blackout Kick costs little Chi" klopt niet. Blackout Kick kost 3 Chi, net zoveel als Fists of Fury
    en meer dan Rising Sun Kick (2). GEMETEN in DB2 SpellPower 12.1.7.71423 en in de tooltip.
- **TWIJFEL: 0**

### Voorstellen (alleen enUS; de vertalingen moeten daarna mee)

**S1** (Zenith nog maar 1 keer als {SPELL}; het tweede "Zenith" wordt "the buff", geen los woord "Zenith"):

```
PLAYCARD_269_S1 = "{SPELL:1249625} when ready (2 charges): your big moment. Follow it with {SPELL:113656} and {SPELL:107428}. Low on Chi, or the buff almost over? With the last step of {SPELL:1261849}, press the same button again for a stomp that gives Chi.",
```

- `quizAnswer[1] = 1249625` **blijft staan** en is nodig. Zonder override zou de quiz de laatste {SPELL} vragen,
  en dat is 1261849 (Tigereye Brew). AFGELEID uit de quiz-code (Modules\PlayCards.lua regel 646-675).
- Schrijf in de nieuwe tekst nergens het losse woord "Zenith" (ook niet "Zenith Stomp"). Sinds 14 dec maakt de
  code van de clientnaam van het antwoord als heel woord ook een gat (regel 680-690). Dan heb je weer 2 gaten.
  AFGELEID uit de code.
- Let op: alle vertalingen hebben hetzelfde probleem (2x {SPELL:1249625} in S1). GEMETEN met grep op 14 dec:
  enUS.lua:2432, nlNL.lua:2315, ruRU.lua:4308, en in Translations2026.lua de, fr, es, pt, it
  (regels 11336, 12198, 13060, 13922, 14784). Die moeten op dezelfde manier mee (werk voor mh-writer).

**W4** ("costs little Chi" eruit; de rest klopt):

```
PLAYCARD_269_W4 = "{SPELL:100784} is your filler: every time you use it, {SPELL:107428} and {SPELL:113656} are ready sooner. {SPELL:137384} sometimes lets {SPELL:100780} make your next {SPELL:100784} free; you can hold two, so a third is wasted.",
```

Ook W4 in de andere talen nakijken op "kost weinig Chi" (NIET GEMETEN, niet gegrept).

**Bronregel** (Modules\PlayCards.lua, kaart [269]):

```lua
source = "Method 2 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026",
```

**Commentaarregel 11 Oct** vervangen door (de inhoud klopt nog, zie "Talentboom" hieronder):

```lua
-- 14 Dec: Strike of the Windlord and Whirling Dragon Punch are still one choice node (DB2 12.1.7.71423, node 101207).
```

**why** (pas als ronde B het bevestigt; `stampOnly` weg):

```lua
why = { checked = "2026-12-14", interface = 120107 },
```

`quizAnswer = { [1] = 1249625, [2] = 113656, AOE = 101546 }` blijft zoals het is.

### Notities voor ronde B

1. Welke van de twee kiezen de gidsen nu: Whirling Dragon Punch of Strike of the Windlord? NIET GEMETEN. Wowhead
   (13 Oct) en Icy Veins (30 Nov) zetten ze allebei bij "Options"; Method (2 Dec) zegt in AoE "WDP or Strike of the
   Windlord". Ik heb de import-codes niet ontleed. De kaart noemt alleen WDP (S2, W2, HERO2). Wie SotW kiest, ziet
   WDP grijs (de kaart doet dat zelf). Het oude commentaar "which the guides take" is dus niet opnieuw gemeten.
2. Tigereye Brew "last step": DB2 zegt dat de stomp-knop (1261849) het laatste punt van de Apex-knoop is (zie
   "Talentboom"). Method noemt het "Rank 3"; Icy Veins zegt "After the first talent point, the other three are
   passive damage increases". Die zin van Icy Veins botst met de tooltip van 1261849. Ik houd het op DB2 + tooltip
   + Method. Graag nog eens wegen.
3. "when ready" bij Zenith (S1): Wowhead en Icy Veins zeggen dat je de 2 charges mag plannen. Voor beginners vind
   ik "when ready" goed genoeg; geen fout. AFGELEID.

## Bronnen

| Bron | Datum op de pagina | Wat ik eruit haalde |
|---|---|---|
| Method, playstyle-and-rotation (method.gg/guides/windwalker-monk/playstyle-and-rotation), J-Funk | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" | prioriteit, tier 4pc: SCK na FoF op 2+ doelen, "Zenith Stomp if low on Chi or Zenith is almost over" (beide hero's), TP tegen vol Energy, BoK met Combo Breaker, CotC: Conduit als er geen Heart of the Jade Serpent van WDP/SotW loopt, Shado-Pan "much more simpler" |
| Method, talents (method.gg/guides/windwalker-monk/talents), J-Funk | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" | Zenith Stomp = nieuw talent; "The rank 3 of your Apex Talent replaces your Zenith button upon activation with multiple charges of the Zenith Stomp ability ... generate 2 Chi ... use these before your Zenith expires"; FoF "your highest damage ability" |
| Icy Veins, rotation (icy-veins.com/wow/windwalker-monk-pve-dps-rotation-cooldowns-abilities), Babylonius | "Last Updated: Nov 30, 2026", changelog "Reviewed for Patch 12.1.7" | Zenith: Chi -1, extra BoK-CDR, reset RSK, +2 Chi, BoK gratis tijdens Zenith, 2 stacks; Dance of Chi-Ji en Combo Breaker "can stack to 2"; tier 4pc SCK na FoF op >1 doel; Xuen vooral om daarna Conduit te kanalen |
| Icy Veins, talents (icy-veins.com/wow/windwalker-monk-pve-dps-spec-builds-talents), Babylonius | "Last Updated: Nov 30, 2026" | Shado-Pan "recommended for beginners", "no additional buttons"; Shado-Pan voor alle bossen; import Delves/M+ = Conduit; Apex Tigereye Brew |
| Wowhead, rotation (wowhead.com/guide/classes/monk/windwalker/rotation-cooldowns-pve-dps), Babylonius, via Exa | "Updated: 2026/10/13" | "Don't hit the same ability twice in a row"; Energy en Chi niet laten overlopen; "Season 2 4-piece bonus, Unbroken Rhythm"; Options WDP / SotW; Conduit niet casten met de buff van WDP of SotW; Xuen "mainly a button you press so that you can then channel Celestial Conduit" |
| DB2 via tools\gamedata.py (wago.tools) | build 12.1.7.71423 (retail) | SpellName, SpellPower, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode |
| Tooltips via tools\gamedata.py (nether.wowhead.com) | opgehaald 14 dec 2026 | tekst van alle spells hieronder |

Wowhead is ouder (13 Oct) dan 12.1.7. Ik gebruik het alleen waar Method of Icy Veins (dec/nov) hetzelfde zeggen.

## Spell-ids (allemaal GEMETEN in DB2 SpellName 12.1.7.71423)

| id | naam | op de kaart in | extra (tooltip 14 dec, GEMETEN) |
|---|---|---|---|
| 100780 | Tiger Palm | IDEA, S3, W3, W4, TERMS | 50 Energy, geeft 2 Chi |
| 100784 | Blackout Kick | S4, W1, W4 | 3 Chi (SpellPower ook 3), 3 sec cd |
| 101546 | Spinning Crane Kick | AOE, WAOE | 2 Chi; alle vijanden binnen 8 yd, minder boven 5 |
| 107428 | Rising Sun Kick | S1, S2, W1, W2, W4 | 2 Chi, 10 sec cd |
| 113656 | Fists of Fury | S1, S2, AOE, W1, W2, W4, WAOE | 3 Chi, 24 sec cd, 4 sec kanaal |
| 115636 | Mastery: Combo Strikes | TERMS | 19% als het geen herhaling is |
| 123904 | Invoke Xuen, the White Tiger | HERO2 | 2 min cd, 20 sec |
| 137384 | Combo Breaker | W4 | 8% op Tiger Palm: volgende BoK kost geen Chi (15 sec) |
| 152175 | Whirling Dragon Punch | S2, HERO2, W2 | 35 sec cd; alleen als FoF en RSK allebei cooldown hebben |
| 325201 | Dance of Chi-Ji | WAOE | ongeveer 1 PPM; volgende SCK kost geen Chi |
| 443028 | Celestial Conduit | HERO2 | 1.5 min cd, 4 sec kanaal |
| 1249625 | Zenith | S1, W1 | 2 charges, 1.5 min; Chi-kosten -1; BoK extra 1 sec CDR; reset RSK |
| 1261849 | Tigereye Brew | S1, W1 | Apex; "Zenith now grants access to 2 additional Zenith Stomps" |
| 1272696 | Zenith Stomp | W1 | 1 sec cd, 700% AP Nature rond je, minder boven 5, geeft 2 Chi |

Niet op de kaart, wel gemeten: 392983 Strike of the Windlord (2 Chi, 35 sec cd); 1272694 Zenith Stomp (talent:
"Activating Zenith causes you to release a powerful stomp ... Generates 2 Chi"); 1261703 / 1261844 Tigereye Brew
(stacks / +5% crit damage); 1296624 / 1297033 Unbroken Rhythm (item effect: "Fists of Fury increases the damage of
your next Rising Sun Kick by 10% or Spinning Crane Kick by 20% each time it strikes, stacking up to 6 times").

## Talentboom (DB2 12.1.7.71423)

- **SotW en WDP zijn nog één keuzeknoop.** GEMETEN: TraitNode 101207 (boom 1000, Type 2) heeft entry 125014
  (TraitDefinition 129852 = 392983 Strike of the Windlord, _Index 100) en entry 134452 (TraitDefinition 139223 =
  152175 Whirling Dragon Punch, _Index 200). Er zijn ook oude knopen 80658 / 80675 in boom 781 (Flags 8).
  AFGELEID: boom 1000 is de huidige, want Zenith (1249625, nieuw in Midnight) zit daar ook in (knoop 101053).
  NIET GEMETEN: welke boom bij welke spec hoort (TraitTree-koppeling niet opgevraagd).
- **Tigereye Brew-knoop 110436** (boom 1000, Type 1). GEMETEN: _Index 200 = 1261703 (stacks, 1 rank), _Index 300
  = 1261844 (+5% crit damage, MaxRanks 2), _Index 400 = 1261849 (2 extra Zenith Stomps, 1 rank). Samen 4 punten.
  AFGELEID: 1261849 is het laatste punt, dus "the last step of Tigereye Brew" klopt.
- Icy Veins: Apex talents "unlocked between Level 80 and 90" (GEMETEN). AFGELEID: op level 90 kan iedereen alle
  4 punten hebben. NIET GEMETEN: op welk level elk punt vrijkomt.

## Quiz per stap (AFGELEID uit Modules\PlayCards.lua regel 610-723)

Pool van foute keuzes (alle {SPELL} uit S1-S4 en AOE): 1249625, 113656, 107428, 1261849, 152175, 100780, 100784,
101546. Dat zijn er 8, dus genoeg (minstens 3 nodig).

| stap | vraagt nu | telt in stap | uitkomst nu | met voorstel |
|---|---|---|---|---|
| S1 | override 1249625 | 2x | code wisselt naar 1261849 Tigereye Brew = **verkeerde vraag** | 1249625 1x, vraagt Zenith = goed |
| S2 | override 113656 | 1x | goed (Fists of Fury) | ongewijzigd |
| S3 | laatste = 100780 | 1x | goed (Tiger Palm) | ongewijzigd |
| S4 | laatste = 100784 | 1x | goed (Blackout Kick) | ongewijzigd |
| AOE | override 101546 | 1x | goed (Spinning Crane Kick) | ongewijzigd |

- Los woord van de clientnaam van het antwoord: in S2, S3, S4 en AOE staat de naam van het antwoord nergens als los
  woord (alleen als {SPELL}). GEMETEN in enUS.lua regel 2431-2445. In de andere talen NIET GEMETEN.
- Op level 90 valt een antwoord weg als de speler die spell niet heeft. Zenith (1249625) is een talent
  (TraitDefinition 129664, GEMETEN). AFGELEID: vrijwel iedereen neemt Zenith, want alle drie gidsen bouwen erop.
- In S1 met voorstel zijn de foute keuzes: 152175, 100780, 100784, 101546 (113656, 107428 en 1261849 staan in de
  stap zelf en tellen dus niet mee). AFGELEID.

## Per sleutel

### IDEA — OK
"Turn Energy into Chi with Tiger Palm, spend Chi on big kicks, and never press the same button twice in a row."
- Tiger Palm: 50 Energy, geeft 2 Chi. GEMETEN (tooltip, SpellPower).
- Niet twee keer dezelfde knop: Wowhead 13 Oct "Don't hit the same ability twice in a row" GEMETEN; Mastery-tooltip
  GEMETEN.

### S1 — FOUT (alleen quiz-vorm; inhoud OK)
- Zenith 2 charges: GEMETEN (tooltip).
- Daarna FoF en RSK: Zenith reset RSK (tooltip GEMETEN); Method-opener Zenith, dan FoF, dan RSK (GEMETEN 2 Dec).
- "Low on Chi, or Zenith almost over" → stomp: Method 2 Dec en Icy Veins 30 Nov, "Zenith Stomp if low on Chi or
  Zenith is almost over" GEMETEN. Method talents: niet gebruikte stomps gaan verloren als Zenith afloopt (GEMETEN).
- "Last step of Tigereye Brew" + zelfde knop opnieuw: tooltip 1261849 en DB2-knoop GEMETEN; Method "replaces your
  Zenith button upon activation" GEMETEN.
- Fout: 1249625 staat 2x → quiz vraagt Tigereye Brew. Voorstel zie Uitslag.

### S2 — OK
- FoF en RSK "whenever ready": alle drie gidsen, cooldowns niet laten liggen (GEMETEN).
- WDP "when it lights up": alleen bruikbaar als FoF en RSK allebei cooldown hebben (tooltip GEMETEN). "Lights up"
  = de knop wordt bruikbaar: AFGELEID.
- Open: wat de gidsen kiezen, WDP of SotW (zie notitie 1). Keuzeknoop zelf: GEMETEN.

### S3 — OK
- Tiger Palm geeft Chi, kost Energy (GEMETEN). "Before your Energy bar is full": Method "Tiger Palm to avoid capping
  energy", Wowhead "Avoid Overcapping Resources" (GEMETEN).

### S4 — OK
- BoK als laatste filler en met Combo Breaker gratis: Method 2 Dec GEMETEN; Combo Breaker-tooltip GEMETEN.
- "When it lights up it is free": AFGELEID uit de Combo Breaker-proc (knop licht op is niet gemeten, NIET GEMETEN).

### AOE — OK
- "Same buttons": Wowhead "Windwalker AOE differs very little" GEMETEN.
- Tier set: SCK direct na FoF. Method 2 Dec (4pc, 2+ doelen) en Icy Veins 30 Nov (>1 doel) GEMETEN; Wowhead "Season 2
  4-piece bonus, Unbroken Rhythm" GEMETEN. AFGELEID: Season 2 loopt nog in 12.1.7 (Method 2 Dec noemt de 4pc nog).
- "Whenever it lights up": Dance of Chi-Ji maakt SCK gratis (tooltip GEMETEN).

### MISTAKE — OK
- Mastery: Combo Strikes geeft 19% alleen als de knop anders is dan de vorige (tooltip GEMETEN).
- Kleine kanttekening: Icy Veins FAQ zegt Tiger Palm 2x mag zonder Hit Combo. Niet nodig op de kaart. AFGELEID.

### HERO1 — OK
- Icy Veins 30 Nov: Shado-Pan "recommended for beginners", "no additional buttons or mechanics" GEMETEN.
- Method 2 Dec: Shado-Pan "much more simpler" GEMETEN.
- Kanttekening: Icy Veins-import voor Delves en M+ is Conduit of the Celestials (GEMETEN). De kaart zegt alleen
  "the guides' pick for beginners" en dat klopt nog.

### HERO2 — OK
- Xuen, dan Celestial Conduit: Wowhead "mainly a button you press so that you can then channel Celestial Conduit"
  GEMETEN (Icy Veins 30 Nov zegt hetzelfde).
- Wachten tot de speed boost van WDP voorbij is: Method "Celestial Conduit if no active Heart of the Jade Serpent from
  WDP/SotW" GEMETEN; Icy Veins: die buff maakt cooldowns en FoF veel sneller GEMETEN.
- Alleen WDP genoemd, niet SotW: zie notitie 1.

### W1 — OK
- Zenith: Chi-spells -1 Chi, BoK extra 1 sec cooldown-verkorting (tooltip GEMETEN).
- "Fire FoF and RSK while it lasts": AFGELEID uit de reset van RSK en de extra CDR; Method-opener GEMETEN.
- Laatste stap Tigereye Brew → knop wordt Zenith Stomp, raakt alles rond je, geeft Chi: tooltip 1272696 en 1261849
  GEMETEN; Method "replaces your Zenith button" GEMETEN.

### W2 — OK
- FoF "your highest damage ability": Method talents GEMETEN. RSK als "hardest hit": AFGELEID (gidsen zetten RSK en
  FoF bovenaan).
- WDP alleen als beide cooldown hebben: tooltip GEMETEN.

### W3 — OK
- Tiger Palm kost Energy en geeft Chi; Energy vult vanzelf en wat overloopt is weg: GEMETEN (tooltip) en Wowhead /
  Method over niet laten overlopen (GEMETEN).

### W4 — FOUT
- "costs little Chi": FOUT. BoK kost 3 Chi (DB2 SpellPower 12.1.7.71423 en tooltip GEMETEN). Dat is evenveel als
  FoF (3) en meer dan RSK en SCK (2). Tijdens Zenith is BoK gratis (Icy Veins / Wowhead GEMETEN), maar dat staat al
  in W1.
- "makes RSK and FoF ready sooner": Wowhead "Blackout Kick ... your primary filler in order to get [RSK] and [FoF]
  back from cooldown" GEMETEN; Zenith-tooltip noemt "extra" BoK-CDR GEMETEN.
- Combo Breaker maakt de volgende BoK gratis: tooltip GEMETEN. "You can hold two": Icy Veins 30 Nov "can stack to 2"
  GEMETEN.
- Voorstel zie Uitslag.

### WAOE — OK
- SCK raakt alle vijanden binnen 8 yd (minder boven 5): tooltip GEMETEN.
- Tier set: elke tik van FoF maakt de volgende SCK sterker: Unbroken Rhythm-tooltip 1296624 "Spinning Crane Kick by
  20% each time it strikes, stacking up to 6 times" GEMETEN. (Ook RSK +10%; niet nodig op de kaart.)
- Dance of Chi-Ji maakt SCK gratis: tooltip GEMETEN.

### TERMS — OK
- Chi = punten van Windwalker, Tiger Palm maakt ze uit Energy, kicks geven ze uit: GEMETEN (SpellPower, tooltips).
- Mastery: Combo Strikes alleen als de knop anders is: tooltip GEMETEN.

## Wat niet gemeten is

- Welke van WDP / SotW de gidsen nu kiezen (import-codes niet ontleed).
- Bij welke spec TraitTree 1000 hoort (AFGELEID uit Zenith in dezelfde boom).
- Of de knoppen echt "oplichten" in de client (proc-glow); niet in het spel getest.
- De andere talen op het losse woord "Zenith" en op "kost weinig Chi" in W4.
- PTR-build (wowt 12.1.7.71238) niet apart vergeleken; alles is op retail 12.1.7.71423 gemeten.
- Wowhead-pagina zelf is van 13 Oct (vóór de 12.1.7-datums van Method en Icy Veins).
