# Ronde A: speelkaart 1480 Devourer Demon Hunter (patch 12.1.7)

Gemaakt op 14 dec 2026 door de mh-research-helper (ronde A). Ik heb alleen gelezen en gemeten.
Er is geen code en geen locale veranderd.

Kaarttekst: `Locales/enUS.lua` regels 2550-2566. Instellingen: `Modules/PlayCards.lua` regels 452-461.

## Wat de woorden betekenen

- **GEMETEN**: ik heb het zelf gezien in een bron met een naam en een datum (een gids, of de DB2-tabellen van
  build 12.1.7.71423 uit de gamedata-cache).
- **AFGELEID**: ik heb het beredeneerd uit wat ik gemeten heb. Het is niet letterlijk zo gezien.
- **NIET GEMETEN**: ik kon het niet nagaan. Een lege zoekactie bewijst niets.

## Uitslag

17 sleutels: **13 OK, 2 FOUT, 2 TWIJFEL.**

| Sleutel | Uitslag | Kort |
|---|---|---|
| IDEA | OK | |
| S1 | OK | 50 souls, vorm eindigt op 0 Fury (GEMETEN) |
| S2 | OK | 4 souls (GEMETEN) |
| S3 | OK | 100 Fury, in de vorm gratis (GEMETEN) |
| S4 | OK, met noot | zie Notities voor ronde B |
| S5 | OK | geen cooldown (GEMETEN) |
| AOE | **FOUT** | quiz-gat: "Eradicate" staat als los woord. Ook: "Skip plain Reap" is te stellig |
| MISTAKE | OK | talent-tekst GEMETEN |
| HERO1 | **FOUT** | spatie ontbreekt na ":"; "guides pick Annihilator" klopt maar voor 1 van 3 gidsen |
| HERO2 | TWIJFEL | "best this season" te stellig; "On both hero paths" botst met HERO1 |
| W1 | OK | |
| W2 | OK | |
| W3 | OK | Fury drain trager tijdens Void Ray (GEMETEN) |
| W4 | OK, met noot | zelfde noot als S4 |
| W5 | OK | |
| WAOE | TWIJFEL | "Plain Reap would eat the souls" te stellig; "up to 10 souls" tegen tooltip 4 |
| TERMS | OK | 50 en 35 (GEMETEN) |

## Wat ik gemeten heb (OK-punten, met bron)

Alle 17 spell-id's op de kaart bestaan in DB2 12.1.7.71423, met de juiste naam (GEMETEN, SpellName).
1217605 = Void Metamorphosis, 1226019 = Reap, 1245453 = Cull, 473728 = Void Ray, 1241937 = Soul Immolation,
473662 = Consume, 1217610 = Devour, 1225826 = Eradicate, 1245412 = Voidblade, 1246167 = The Hunt,
1245483 = Pierce the Veil, 1259431 = Predator's Wake, 1221150 = Collapsing Star, 1245470 = Reaper's Toll,
1247534 = Soul Glutton.

- **"50 souls (35 with talent 1247534)"** (TERMS): GEMETEN. SpellAuraOptions: CumulativeAura van 1225789 = 50.
  Soul Glutton haalt er 15 af, dus 35.
- **"100 Fury"** (S3, W3): GEMETEN. SpellPower van 473728: kosten 100, PowerType 17 (= Fury).
  In de vorm kost het niets en het "substantially reduces your Fury drain" (tooltip, GEMETEN).
- **"You stay a demon until your Fury runs out"** (S1, W1): GEMETEN. De vorm eindigt op 0 Fury (tooltip).
- **"4 or more souls"** (S2, W2, TERMS): GEMETEN. Reap/Cull pakt "up to $1227619s2" souls; die waarde is 4.
  Alle drie de gidsen zeggen ook "4+ souls" (Wowhead 22 okt, Icy Veins 30 nov, Method 2 dec 2026).
- **"about 10 souls"** (AOE): OK volgens de gidsen. GEMETEN: Wowhead 22 okt "10 for Eradicate";
  Icy Veins 30 nov "10 Souls on the ground"; Method 2 dec "8-10 souls".
- **Consume zonder cooldown, ook lopend** (W5): GEMETEN. SpellCooldowns 473662: 0 / 0, alleen GCD 1500 ms.
  SpellCategories: ChargeCategory 0 (Reap heeft 2409). Tooltip: castable while moving.
  Een soul erbij met Predator's Thirst (1215617): GEMETEN.
- **Devour maakt Reap sneller klaar** (W5): GEMETEN in de tooltip van Devour.
- **Soul Immolation geeft heal, Fury en souls** (S4, W4): GEMETEN (tooltip, 3 souls).
- **Eradicate na een volle Void Ray** (AOE, MISTAKE, WAOE): GEMETEN. Talent 1226033: "Fully channeling Void Ray
  upgrades your Reap to Eradicate". Eradicate is een kegel (cone); minder schade boven 5 doelen.
- **3 Voidfall stacks, dan Reap** (HERO2): GEMETEN. Aura 1256301 heeft max 3 stacks; Reap verbruikt ze voor een
  meteoor. Alle drie de gidsen zeggen het ook.
- **HERO1-volgorde Voidblade, dan The Hunt, vlak voor Void Metamorphosis**: GEMETEN in alle drie de gidsen
  (met Vengeful Retreat ertussen, dat staat niet op de kaart; dat is prima).
- **"each Star makes Predator's Wake ready again"** (HERO1): GEMETEN. Method 2 dec 2026: "Collapsing Star now
  reset the cooldown of Predator's Wake" (nieuw in 12.1.5). DB2: Demonic Intensity 452415, Collapsing Star reset
  The Hunt.
- **"Reaper's Toll takes the place of Pierce the Veil"** (HERO1): OK. GEMETEN in de gidsen. Kleine nuance:
  Icy Veins schrijft "Predator's Wake / Pierce the Veil -> Reaper's Toll". Dat is geen fout op de kaart.

### Quiz-controle S1-S5 (GEMETEN in de kaarttekst, regels uit `ns.GetPlayCardQuiz`)

| Stap | Antwoord | Spell 2x? | Naam los in de zin? | Uitslag |
|---|---|---|---|---|
| S1 | 1217605 (laatste) | nee | nee | OK |
| S2 | 1226019 (quizAnswer) | nee (1226019 en 1245453 elk 1x) | nee | OK |
| S3 | 473728 (laatste) | nee | nee | OK |
| S4 | 1241937 (laatste) | nee | nee | OK |
| S5 | 473662 (quizAnswer) | nee (473662 en 1217610 elk 1x) | nee | OK |
| AOE | 1225826 (laatste) | nee | **ja: "With the Eradicate talent"** | **FOUT** |

Let op: de opdracht zei dat AOE 1226019 twee keer noemt. GEMETEN: dat is niet zo. 1226019 staat 1x in AOE.

AFGELEID uit de code: op max level zonder het Eradicate-talent valt de AOE-vraag weg (skipUnknown). Een build
zonder Eradicate bestaat echt: GEMETEN in Wowhead 26 nov 2026, "Annihilator Pure ST" heeft Eradicate 0/1.

---

## FOUT 1: AOE, quiz-gat door het losse woord "Eradicate"

- **Wat er staat:** "Skip plain {SPELL:1226019}. With the Eradicate talent, a full {SPELL:473728} turns it into
  {SPELL:1225826}: use that with about 10 souls around."
- **Wat klopt:** de quiz vraagt de laatste spell, dat is 1225826 (Eradicate). De clientnaam "Eradicate" staat ook
  als los woord in "With the Eradicate talent". Dan komen er twee gaten in de vraag (regel 3). GEMETEN in de tekst.
- **Ook (TWIJFEL, zelfde sleutel):** "Skip plain Reap" is te stellig. De gidsen gebruiken Reap in AoE wel, bij 4+
  souls, zolang het geen souls steelt van de volgende Eradicate. GEMETEN: Method 2 dec 2026 ("as long as it won't
  steal souls from your next Eradicate"); Wowhead 22 okt 2026 (AoE-lijst, Reap bij 4+ souls); Icy Veins 30 nov 2026
  (AoE-lijst, Reap bij 4+ souls).
- **Voorstel enUS (lost beide op):**
  `"Use {SPELL:1226019} at 4+ souls, but not when you are saving souls for the upgrade. With that talent, a full {SPELL:473728} turns it into {SPELL:1225826}: use that with about 10 souls around."`
  Controle (AFGELEID uit de quizregels): elke spell staat 1x; het laatste antwoord is 1225826; het woord
  "Eradicate" staat niet meer los. "that talent" is wat vaag; ronde B mag een betere woordkeus zoeken, zolang
  het woord "Eradicate" niet los terugkomt.
- **Kleiner voorstel (alleen het gat):** "With the Eradicate talent" vervangen door "With the right talent".
- **quizAnswer:** hoeft niet te veranderen als de tekst zo wordt aangepast.
  Andere route zonder tekstwijziging: een override op de AOE-stap naar 473728 (Void Ray, staat 1x, naam niet los).
  Welke index de AOE-stap in quizAnswer heeft, heb ik in dit verslag NIET GEMETEN.

## FOUT 2: HERO1, ontbrekende spatie en een te stellige herokeuze

- **Wat er staat:** "Void-Scarred (guides pick Annihilator this season):{SPELL:1245412}, then ..."
- **Fout a (GEMETEN in de tekst):** na "):" staat geen spatie. De speler ziet "season):Voidblade".
- **Fout b:** "guides pick Annihilator this season" klopt maar voor 1 van de 3 gidsen.
  - Method (2 dec 2026, 12.1.7): Annihilator "Recommended" voor raid en M+; Void-Scarred "will not be
    recommended" (te gevoelig voor onderbreking). GEMETEN.
  - Icy Veins (30 nov 2026, 12.1.7): Void-Scarred "recommended for most raid fights this tier"; Annihilator voor
    M+ en cleave. GEMETEN.
  - Wowhead talentbuilds (26 nov 2026, Season 2): Void-Scarred "Best" voor Raid ST, Raid Cleave en Delves;
    Annihilator "Best" voor Raid Cleave en Mythic+. Letterlijk: "In Mythic+, Annihilator remains comfortably ahead,
    whereas Void-Scarred wins in Delves." Void-Scarred "is riskier and has a lower floor". GEMETEN.
- **Voorstel enUS:**
  `"Void-Scarred (strong in raids and Delves, but easy to lose damage): {SPELL:1245412}, then {SPELL:1246167}, right before {SPELL:1217605}. As a demon, use {SPELL:1245483} and {SPELL:1259431} before every {SPELL:1221150}: each Star makes {SPELL:1259431} ready again. Then {SPELL:1245470} takes the place of {SPELL:1245483}: press it too."`
  Alleen het kopje verandert, plus de spatie. De rest van HERO1 is OK.
- **quizAnswer:** niet van toepassing (HERO-sleutels zijn geen quizstap; AFGELEID uit de quizregels).

## TWIJFEL 3: HERO2, "best this season" en "On both hero paths"

- **Wat er staat:** "Annihilator (best this season): at 3 Voidfall stacks, {SPELL:1226019} right away. On both hero
  paths: as a demon, {SPELL:1221150} whenever it lights up."
- **a. "best this season":** klopt voor Mythic+ (alle drie de gidsen, GEMETEN) en voor Method overal. Het klopt
  niet voor Delves en raid single target volgens Wowhead 26 nov 2026, en niet voor de meeste raids volgens
  Icy Veins 30 nov 2026 (GEMETEN). Te stellig.
- **b. "On both hero paths: ... Collapsing Star whenever it lights up":** voor Void-Scarred zetten de gidsen
  Collapsing Star NA Void Ray, Reaper's Toll, Pierce the Veil en Predator's Wake. Method 2 dec 2026: Collapsing Star
  "when both The Hunt and Voidblade / Pierce The Veil are on cooldown" (GEMETEN). HERO1 zegt zelf al "use Pierce
  the Veil and Predator's Wake before every Collapsing Star". De twee zinnen botsen (AFGELEID).
- **Voorstel enUS:**
  `"Annihilator (safer and simpler; best for Mythic+): at 3 Voidfall stacks, {SPELL:1226019} right away. As a demon, {SPELL:1221150} whenever it lights up."`
- **quizAnswer:** niet van toepassing.

## TWIJFEL 4: WAOE, "Plain Reap would eat the souls" en "up to 10 souls at once"

- **Wat er staat:** "Plain {SPELL:1226019} would eat the souls you are saving up. With the Eradicate talent,
  {SPELL:1225826} after a full {SPELL:473728} hits a whole cone of enemies and can pull in up to 10 souls at once,
  so let them pile up for it."
- **a. "Plain Reap would eat the souls":** te stellig, zelfde reden als bij AOE. De gidsen gebruiken Reap bij
  4+ souls, als het de volgende Eradicate niet raakt (GEMETEN: Method 2 dec, Wowhead 22 okt, Icy Veins 30 nov 2026).
- **b. "can pull in up to 10 souls at once":** de DB2-tooltip van Eradicate zegt "up to $1227619s2" souls, en die
  waarde is 4 (GEMETEN in DB2 12.1.7.71423). De gidsen zeggen alleen "Eradicate at 10 souls" / "8-10 souls"
  (GEMETEN). Dat is een advies over wachten, geen getal over hoeveel souls Eradicate pakt. Hoe de client het echt
  toont is NIET GEMETEN. Rob kan de in-game tooltip van Eradicate lezen.
- **"hits a whole cone of enemies":** OK (GEMETEN, kegel; minder schade boven 5 doelen).
- **Voorstel enUS:**
  `"{SPELL:1226019} at 4+ souls is fine, but not when you are saving souls. With the Eradicate talent, {SPELL:1225826} after a full {SPELL:473728} hits a whole cone of enemies, so guides let about 10 souls pile up for it."`
  (WAOE is geen quizstap; het losse woord "Eradicate" mag hier blijven. AFGELEID uit de quizregels.)
- **quizAnswer:** niet van toepassing.

---

## Nieuwe source-regel en why

```lua
source = "Method 2 Dec · Icy Veins 30 Nov · Wowhead 26 Nov 2026 (12.1.7)",
why = { checked = "2026-12-14", interface = 120107 },
```

`stampOnly` vervalt, want de kaart is nu echt nagelopen. Wowhead 26 nov is de talentpagina; de Wowhead-rotatiepagina
is van 22 okt 2026 (vóór 12.1.7). Die laatste ondersteunt alleen punten die Method en Icy Veins ook bevestigen.

## Notities voor ronde B

1. **S4 en W4 (Soul Immolation "but not as a demon"):** ik reken het OK. Maar: alle drie de gidsen casten Soul
   Immolation ook vlak als de vorm afloopt ("as you drop out of Void Metamorphosis"). Method 2 dec 2026 zegt dat
   Annihilator het eigenlijk alleen buiten gevecht, als verdediging, of bij het aflopen van de vorm gebruikt.
   Mogelijk voorstel S4: "{SPELL:1241937} when it is not running, outside demon form or just as it ends: it gives
   souls, Fury and a heal." De quiz blijft dan OK (1241937 staat 1x, naam niet los; AFGELEID).
   Violent Transformation (452409) reset Voidblade en Soul Immolation bij het ingaan van de vorm (GEMETEN, DB2).
2. **S3 (Void Ray in de vorm "whenever it is ready"):** voor Annihilator zeggen de gidsen "unless it will overcap
   you on Souls" (Wowhead 22 okt) en "<35 souls" (Method 2 dec). Een nuance; ik laat de tekst OK.
3. **WAOE "up to 10 souls":** DB2 zegt 4, de gidsen zeggen "wacht op 10". Graag een tweede blik, of de in-game
   tooltip laten lezen. Kan Eradicate meer souls pakken via een ander effect dat ik niet zag? NIET GEMETEN.
4. **Herokeuze:** de drie gidsen zijn het niet eens. Kies een neutrale zin. Voor Midnight Helper zijn Delves
   belangrijk: daar wint Void-Scarred volgens Wowhead 26 nov 2026.
5. **"hit harder" in IDEA en W1:** ik heb de schade-bonus van Void Metamorphosis niet apart in de tooltip
   nagemeten. De gidsen beschrijven de vorm zo (AFGELEID). Lage prioriteit.
6. **Werkwijze:** de scratchpad met `probe_job.txt` werd tegelijk door andere helpers gebruikt. Mijn job werd
   overschreven; `probe_job.done.txt` liet een job van een ander zien (bijv. `db2 Spell ID=258860,188499,162794`).
   Daarom heb ik de cache-CSV's in `C:\Users\RobHu\AppData\Local\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`
   direct gelezen (alleen lezen). Ronde B: start geen probes tegelijk met andere helpers, of lees de cache.
7. **Quiz-index:** welke sleutel in `quizAnswer` bij de AOE-stap hoort, heb ik niet nagemeten. Alleen nodig als
   je de AOE-fout met een override oplost in plaats van met de tekst.

## Bronnen

| Bron | URL | Datum | Patch | Waarvoor |
|---|---|---|---|---|
| Method, rotatie | https://www.method.gg/guides/devourer-demon-hunter/playstyle-and-rotation | 2 dec 2026 | 12.1.7 | volgorde, Reap 4+, Eradicate 8-10, Collapsing Star 30 souls, reset Predator's Wake, Void-Scarred CS-moment |
| Method, talenten | https://www.method.gg/guides/devourer-demon-hunter/talents | 2 dec 2026 | 12.1.7 | Annihilator aanbevolen, Void-Scarred niet |
| Icy Veins, rotatie | https://www.icy-veins.com/wow/devourer-demon-hunter-pve-dps-rotation-cooldowns-abilities | 30 nov 2026 | 12.1.7 | Void-Scarred voor de meeste raids, Annihilator M+, AoE-lijst, 10 souls |
| Wowhead, talentbuilds | https://www.wowhead.com/guide/classes/demon-hunter/devourer/talent-builds-pve-dps | 26 nov 2026 | Season 2 | "Best"-labels per inhoud, Delves = Void-Scarred, build zonder Eradicate |
| Wowhead, rotatie | https://www.wowhead.com/guide/classes/demon-hunter/devourer/rotation-cooldowns-pve-dps | 22 okt 2026 | vóór 12.1.7 | "4+ souls (10 for Eradicate)", AoE-lijst |
| wago DB2 (cache) | `gamedata_cache\db2\12.1.7.71423\` (SpellName, Spell, SpellEffect, SpellPower, SpellAuraOptions, SpellCooldowns, SpellCategories) | build 12.1.7.71423, gelezen 14 dec 2026 | 12.1.7 | id's, 50/35 souls, 100 Fury, 4 souls, geen cooldown, 3 Voidfall stacks |
| wago DB2 (cache, vergelijking) | `gamedata_cache\db2\12.1.5.70961\` | build 12.1.5.70961 | 12.1.5 | vergelijking oudere build |
