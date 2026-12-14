# Ronde A — speelkaart 254 Marksmanship Hunter, tegen 12.1.7

Nagekeken op 14 dec 2026 (ronde A, alleen lezen). Builds: PTR **12.1.7.71423** en live **12.1.5.70961** (DB2-cache).
Teksten gelezen in `Locales/enUS.lua` regels 2206-2222. Kaart in `Modules/PlayCards.lua` regels 244-252. Quizregel in
`ns.GetPlayCardQuiz`.

## 1. Uitslag

**17 sleutels: 15 OK, 1 FOUT, 1 TWIJFEL.**

- **FOUT (1):** AOE. De quiz-override `{SPELL:257620}` staat er twee keer in. De quiz slaat hem dan stil over. De inhoud
  zelf klopt wel.
- **TWIJFEL (1):** W1. "a second one right after is **free**" staat niet in de tooltip. "makes your shots bounce" is te
  breed: alleen Aimed Shot en Rapid Fire stuiteren.
- **OK (15):** IDEA, S1, S2, S3, S4, S5, MISTAKE, HERO1, HERO2, W2, W3, W4, W5, WAOE, TERMS.

**Belangrijk misverstand opgelost (GEMETEN):** `473520` is **niet** Double Tap. De client noemt hem **"Unstable
Trigger"**. De kaart noemt Double Tap nergens. Double Tap (`473370`) bestaat nog als spell, maar hangt in 12.1.7 aan
geen enkele talentknoop. Dat is dus geen probleem voor de kaart.

**quizAnswer:** laat `{ [1] = 212431, [4] = 185358, AOE = 257620 }` zo staan. Hij werkt zodra de nieuwe AOE-zin erin
staat (257620 dan 1x, en het woord "Multi-Shot" komt niet los in de tekst).
- S1: 212431 staat 1x. OK (GEMETEN in de tekst).
- S4: 185358 staat 1x. Het losse woord "Arcane Shot" staat er niet in. OK (GEMETEN in de tekst).
- AOE nu: 257620 staat 2x. Dan kiest de code de laatste andere spell die 1x voorkomt: **257044 (Rapid Fire)**. De
  quiz vraagt dus ongemerkt naar Rapid Fire in plaats van Multi-Shot (AFGELEID uit de code van `ns.GetPlayCardQuiz`).

**Voorgestelde bronregel:**
`source = "Icy Veins 30 Nov · Method 3 Dec · Wowhead 14 Oct 2026",`

## 2. Bronnen

| Bron | Datum op de pagina | Voor 12.1.7? | Hoe gelezen |
|---|---|---|---|
| Icy Veins, MM Rotation, Cooldowns and Abilities (Azortharion) | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7." | Ja (GEMETEN) | Via Exa, 14 dec 2026 (gewone fetch gaf 403) |
| Method, MM Playstyle and Rotation | "Last Updated: 3rd Dec, 2026", "Patch 12.1.7" | Ja (GEMETEN) | WebFetch, 14 dec 2026 |
| Method, MM Talents | "Last Updated: 3rd Dec, 2026", "Patch 12.1.7" | Ja (GEMETEN) | WebFetch, 14 dec 2026 |
| Wowhead, MM Rotation guide | "Updated: 2026/10/14", "Patch 12.1.7" | Kop zegt ja | Alleen de kop leesbaar. De gidstekst zelf kwam niet mee: **inhoud NIET GEMETEN** |
| Wowhead-tooltips (nether.wowhead.com), live en `/ptr/` | opgehaald 14 dec 2026 | live = 12.1.5, ptr = 12.1.7 | curl |
| Blizzard DB2 (wago-csv) | builds 12.1.7.71423 en 12.1.5.70961 | Ja | Direct uit `%LOCALAPPDATA%\MidnightHelper\gamedata_cache` |

## 3. Spell-ids

Alle namen uit `SpellName.enUS.csv`. "Beide" = gelijk in 12.1.7.71423 en 12.1.5.70961 (GEMETEN).

| Id | Clientnaam | Builds | Bestaat in 12.1.7? |
|---|---|---|---|
| 19434 | Aimed Shot | beide | Ja, talentknoop 103982 (GEMETEN) |
| 185358 | Arcane Shot | beide | Ja (GEMETEN, SpellName) |
| 212431 | Explosive Shot | beide | Ja, knoop 110575 (GEMETEN) |
| 473520 | **Unstable Trigger** | beide | Ja, knoop 110573. Keuzeknoop (Type 2) met Tactical Reload 1301406 (GEMETEN) |
| 260243 | Volley | beide | Ja, knoop 103956 (GEMETEN) |
| 288613 | Trueshot | beide | Ja, knoop 103947 (GEMETEN) |
| 257044 | Rapid Fire | beide | Ja, knoop 103961 (GEMETEN) |
| 53351 | Kill Shot | beide | Ja, knoop 109490 (GEMETEN) |
| 56641 | Steady Shot | beide | Ja (GEMETEN, SpellName + tooltip) |
| 257620 | Multi-Shot | beide | Ja (GEMETEN, PTR-tooltip). Geen talentknoop gevonden, dus waarschijnlijk basis (AFGELEID) |
| 466930 | Black Arrow | beide | Ja, knoop 109961 in hero-subboom 44 = Dark Ranger (GEMETEN) |
| 392060 | Wailing Arrow | beide | Ja (GEMETEN) |
| 389019 | Bulletstorm | beide | Ja, knoop 103962 (GEMETEN) |
| 260240 | Precise Shots | beide | Ja, knoop 103977 (GEMETEN) |
| 473370 | Double Tap | beide | Spell bestaat, maar **geen talentknoop** in 12.1.7 (GEMETEN, met positieve controle). Staat niet op de kaart |

Extra gemeten id's (12.1.7.71423): 257621 Trick Shots (keuzeknoop 103957 met Aspect of the Hydra 470945);
260242 Precise Shots (de buff); 459808 Wailing Arrow (Dark Ranger-talent); 1264902 en 1264949 Moonlight Chakram;
260404 Calling the Shots; 1253830 Can't Miss, Won't Miss; 474738 Unerring Vision; 1301406 Tactical Reload.
Hero-subbomen (TraitSubTree): 42 Sentinel, 43 Pack Leader, 44 Dark Ranger (GEMETEN).

**Geen enkele id is fout** (GEMETEN). Elke id geeft de naam die de kaart bedoelt.

## 4. Per sleutel

### IDEA — OK
"Shoot from far away: {SPELL:19434} makes your next shot stronger, and you spend that on {SPELL:185358}."
- Precise Shots: "Aimed Shot causes your next Arcane Shot or Multi-Shot to deal 50% more damage and cost 60% less
  Focus" (GEMETEN, tooltip 260240, live 14 dec).

### S1 — OK
"{SPELL:212431} (twice in a row with {SPELL:473520}), and {SPELL:260243}, whenever they are ready."
- Unstable Trigger: "Explosive Shot can now be used a second time if cast within 3.0 sec" (GEMETEN, tooltip 473520,
  live en PTR).
- Icy Veins: "Cast Explosive Shot on cooldown. Thanks to Unstable Trigger, you can cast it twice in a row and should do
  so." en "Cast Volley on cooldown." (GEMETEN, 30 nov). Method: "Explosive Shot on cooldown (usually back to back)",
  "Volley on cooldown" (GEMETEN, 3 dec).
- Let op: Unstable Trigger is een keuze-talent tegen Tactical Reload (GEMETEN). "with" maakt het al voorwaardelijk. Goed.
- Quiz: 212431 staat 1x (GEMETEN).

### S2 — OK
"{SPELL:288613} when ready: your big moment, about every 1.5 to 2 minutes."
- Tooltip 288613: "2 min cooldown"; met 260404 (Calling the Shots) "1.5 min cooldown" (GEMETEN, PTR 14 dec).
- Icy Veins: "It has either a 90-second or 2-minute cooldown, depending on whether you choose Calling the Shots or
  Unerring Vision." (GEMETEN, 30 nov). "1.5 to 2 minutes" klopt.

### S3 — OK
"{SPELL:257044} whenever it is ready. Then {SPELL:19434}; never let it sit at 2 charges."
- Aimed Shot heeft 2 charges, 15 sec recharge (GEMETEN, tooltip 19434).
- Icy Veins (Dark Ranger): "Cast Rapid Fire on cooldown." Sentinel spaart Rapid Fire buiten Trueshot even op tot de
  lit-up shot weg is; dat staat al in HERO1 (GEMETEN, 30 nov).
- Quiz zonder override: laatste token = 19434, staat 1x (GEMETEN in de tekst).

### S4 — OK
"Did {SPELL:19434} light up your next shot? Spend it on {SPELL:185358} before the next Aimed Shot. Can you use
{SPELL:53351}? Spend it there instead."
- "Light up" bestaat echt: `SpellActivationOverlay` rij 5035 hoort bij buff 260242 "Precise Shots" en laat knoppen
  oplichten (GEMETEN, 12.1.7.71423). Welke knoppen precies (klasse-masker 4096 / 512) heb ik niet uitgezocht (NIET
  GEMETEN).
- Icy Veins: "we always want to spend our Precise Shots Spenders ... before our next Aimed Shot" en "Cast Kill Shot to
  spend Precise Shots" boven "Cast Arcane Shot to spend Precise Shots" (GEMETEN, 30 nov). Method Sentinel: "Kill Shot to
  consume Precise Shots" vóór "Arcane Shot to consume Precise Shots" (GEMETEN, 3 dec).
- Tooltip 260240: "Precise Shots benefits Kill Shot's (Black Arrow's) damage at 100% effectiveness" (GEMETEN).
- Kill Shot alleen onder 20% leven (GEMETEN, tooltip 53351). "Can you use" dekt dat.
- Quiz: 185358 staat 1x (GEMETEN in de tekst).

### S5 — OK
"Nothing else ready? {SPELL:56641}. Keep shooting, also while you move."
- Steady Shot: "Usable while moving", geeft 20 Focus (GEMETEN, tooltip 56641). Icy en Method: Steady Shot als filler
  (GEMETEN).

### AOE — FOUT (alleen de quiz; inhoud klopt)
Nu: "{SPELL:257620} instead of {SPELL:185358}. With the Trick Shots talent: if it hits 3 or more enemies, your next
{SPELL:19434} or {SPELL:257044} also hits the ones around it: {SPELL:257620} again before each."
- **Fout:** 257620 staat 2x. De quiz vraagt dan stil naar 257044 (AFGELEID uit `ns.GetPlayCardQuiz`).
- Inhoud klopt:
  - Trick Shots: "When Multi-Shot hits 3 or more targets, your next Aimed Shot or Rapid Fire will ricochet and hit up to
    5 (7) additional targets" (GEMETEN, tooltip 257621).
  - Trick Shots is een keuze-talent tegen Aspect of the Hydra (GEMETEN, keuzeknoop 103957). "With the Trick Shots
    talent" klopt dus.
  - Icy Veins: "Cast Multi-Shot instead of Arcane Shot to spend Precise Shots on more than one target" en "following up
    every single Aimed Shot and Rapid Fire with a Multi-Shot on AoE" (GEMETEN, 30 nov).
- **Voorstel (257620 precies 1x, het woord "Multi-Shot" niet los erin):**
  > {SPELL:257620} instead of {SPELL:185358}. With the Trick Shots talent: if it hits 3 or more enemies, your next {SPELL:19434} or {SPELL:257044} also hits the ones around it. So use it again before each of them.
- Na deze wijziging in enUS: de andere 6 talen hebben waarschijnlijk dezelfde dubbele token. Die heb ik niet gelezen
  (NIET GEMETEN). `check_drift.py` zal AOE melden.

### MISTAKE — OK
"Letting {SPELL:19434} sit at 2 charges: that big arrow is lost for good."
- 2 charges, 15 sec recharge (GEMETEN, tooltip). Bij volle charges laadt er niets bij, dus die tijd is weg (AFGELEID).
- Icy Veins Dark Ranger: Aimed Shot "if Aimed Shot is about to reach 2 charges"; Method: "when it is about to cap on
  charges" (GEMETEN).

### HERO1 — OK
"Sentinel (best this season): outside {SPELL:288613}, spend a lit-up shot before {SPELL:257044}. Throw Moonlight
Chakram near the end of {SPELL:288613}, when about 5 seconds are left."
- **Best this season:** Icy Veins zet "best choice" bij Sentinel Single Target, Sentinel AoE en Hydra Cleave (GEMETEN,
  30 nov, 12.1.7). Method labelt "Sentinel Single Target / Raid Recommended", "Sentinel Cleave / Raid Recommended" en
  "Sentinel AoE / Trick Shots Recommended"; de Dark Ranger M+-build heeft geen "Recommended" (GEMETEN, 3 dec). Klopt.
- **Lit-up shot voor Rapid Fire:** Icy Veins: "As Sentinel, also spend your Precise Shots before you cast Rapid Fire,
  unless Trueshot is up." (GEMETEN). Method: "Rapid Fire on cooldown if you lack Precise Shots; during Trueshot, use it
  on cooldown regardless" (GEMETEN).
- **Moonlight Chakram bestaat:** "For 15 sec after casting Trueshot, Trueshot is replaced with Moonlight Chakram"
  (GEMETEN, tooltip 1264902, live 14 dec; SpellName 1264902 en 1264949 in 12.1.7).
- **5 seconden:** Icy Veins: "Cast Moonlight Chakram with around 5 seconds left on Trueshot." en "on single-target we
  prefer to cast it with around 5 seconds left on Trueshot. On AoE, we just send it right before Trueshot expires."
  (GEMETEN, 30 nov). Method: "toward the end of Trueshot", zonder getal (GEMETEN). Trueshot duurt 15 sec, 17 met Can't
  Miss, Won't Miss (GEMETEN, PTR-tooltip). Klopt.
- Kan beter, niet nodig: zeg dat de Trueshot-knop zelf Moonlight Chakram wordt, en gebruik een token. Bijvoorbeeld:
  > Sentinel (best this season): outside {SPELL:288613}, spend a lit-up shot before {SPELL:257044}. {SPELL:288613} turns into {SPELL:1264949}: throw it when about 5 seconds of {SPELL:288613} are left.

  (1264949 = "Moonlight Chakram", GEMETEN in SpellName 12.1.7. Niet gemeten in 12.1.5.)

### HERO2 — OK
"Dark Ranger: spend the lit-up shot on {SPELL:466930} when you can cast it, otherwise on {SPELL:185358}.
{SPELL:288613} then turns into {SPELL:392060}: press it once."
- Spell 459808 "Wailing Arrow": "For 15 sec after casting Trueshot, Trueshot is replaced with Wailing Arrow." (GEMETEN,
  tooltip). DB2: effect 1166885 van 459808 is aura 332 die 288613 vervangt door 392060 (GEMETEN, SpellEffect 12.1.7).
- Icy Veins Dark Ranger: "Cast Black Arrow if you have Precise Shots" bovenaan, later "Cast Arcane Shot to spend Precise
  Shots" (GEMETEN). Method: "Black Arrow to consume Precise Shots" (1e) en "Arcane Shot to consume Precise Shots" (8e)
  (GEMETEN).
- "Press it once": Method: castable once during that window (GEMETEN). Icy Veins zegt het later te drukken, niet meteen,
  maar wel binnen de 15 sec (GEMETEN). "Once" klopt.
- Black Arrow alleen boven 80% of onder 20% leven (GEMETEN, tooltip 466930). "when you can cast it" dekt dat.

### W1 — TWIJFEL
Nu: "{SPELL:212431} is a bomb that burns the enemy and blows up on the enemies next to it; with the {SPELL:473520}
talent a second one right after is free. {SPELL:260243} rains arrows and makes your shots bounce to other enemies while
it lasts."
- Explosive Shot: 20 Focus, 30 sec cooldown, brandt 3 sec en ontploft op vijanden binnen 8 yd (GEMETEN, tooltip 212431).
  "bomb that burns ... blows up" klopt.
- **Twijfel 1:** de tooltip van Unstable Trigger zegt "can now be used a second time if cast within 3.0 sec". Er staat
  niets over gratis (geen Focus). Of de tweede minder Focus kost: NIET GEMETEN. "Free" kan dus fout zijn.
- **Twijfel 2:** Volley "grants the Trick Shots effect while active" (GEMETEN, tooltip 260243). Trick Shots laat alleen
  Aimed Shot en Rapid Fire stuiteren (GEMETEN, tooltip 257621). "your shots" is dus te breed.
- **Voorstel:**
  > {SPELL:212431} is a bomb that burns the enemy and then blows up on the enemies next to it. With the {SPELL:473520} talent you can fire a second one right after, without waiting. {SPELL:260243} rains arrows, and while it lasts your {SPELL:19434} and {SPELL:257044} bounce to other enemies.

### W2 — OK
"{SPELL:288613} makes your shots crit more often and harder, and makes {SPELL:19434} and {SPELL:257044} come back much
faster."
- Trueshot: +10% crit chance, +20% crit damage; Aimed Shot 40% sneller terug, Rapid Fire 60% sneller terug (GEMETEN,
  PTR-tooltip 14 dec).

### W3 — OK
"{SPELL:257044} fires a fast burst of arrows, even while you walk, and with the {SPELL:389019} talent it makes your next
{SPELL:19434} hit harder. {SPELL:19434} holds 2 charges; while both are full, no new one is loading."
- Rapid Fire: 2 sec kanaal, bruikbaar tijdens lopen (GEMETEN, tooltip 257044).
- Bulletstorm: "Rapid Fire increases the damage of your next Aimed Shot by 20%" (GEMETEN, tooltip 389019); talentknoop
  103962 bestaat in 12.1.7 (GEMETEN).
- 2 charges (GEMETEN); "no new one is loading" (AFGELEID, gewoon gedrag van charges).

### W4 — OK
"After {SPELL:19434}, your next {SPELL:185358} hits much harder and costs less Focus. You can hold only one of these at
a time, so a second {SPELL:19434} first throws the first one away."
- 50% meer schade, 60% minder Focus (GEMETEN, tooltip 260240).
- Icy Veins: "Precise Shots does not stack (or, more precisely, you cannot generate it twice without wasting some of
  it)" (GEMETEN, 30 nov).
- De comment in PlayCards.lua noemt dat 12.1.5 Unload weghaalt. Unload staat in geen enkele sleutel meer. Of Unload
  echt weg is: NIET GEMETEN (niet nodig voor deze kaart).

### W5 — OK
"{SPELL:56641} works while you walk, gives Focus and makes {SPELL:19434} come back sooner."
- Steady Shot: bruikbaar tijdens lopen, 20 Focus, Marksmanship: "reduces the cooldown of Aimed Shot by 2.0 sec"
  (GEMETEN, tooltip 56641).

### WAOE — OK
"{SPELL:257620} hits everything near your target. If you took Trick Shots and it hits 3 or more, your next
{SPELL:19434} or {SPELL:257044} also bounces to the enemies around it, so press {SPELL:257620} again before each of them."
- Multi-Shot: "hitting your current target and all enemies within 10 yards" (GEMETEN, PTR-tooltip 257620).
- Trick Shots: 3 or more targets, Aimed Shot or Rapid Fire stuitert (GEMETEN, tooltip 257621).
- Geen quiz-stap, dus twee keer 257620 mag hier.

### TERMS — OK
"{SPELL:260240}: after {SPELL:19434} your next {SPELL:185358} or {SPELL:257620} lights up. It hits harder and costs
less Focus. You can only hold one, so spend it before your next {SPELL:19434}."
- Tooltip 260240 noemt precies Arcane Shot of Multi-Shot (GEMETEN).
- Oplichten: SpellActivationOverlay rij 5035 voor buff 260242 "Precise Shots" (GEMETEN, 12.1.7.71423).
- Kleine aanvulling, niet nodig: met het talent No Scope geeft ook Rapid Fire Precise Shots (Icy Veins, GEMETEN). Voor
  een beginner is "after Aimed Shot" genoeg.

## Wat ik niet heb gemeten

- De inhoud van de Wowhead-gids (alleen de kop met datum kwam mee).
- Welke knoppen precies oplichten bij SpellActivationOverlay 5035 (het klasse-masker heb ik niet vertaald).
- Of de tweede Explosive Shot met Unstable Trigger Focus kost.
- Of Unload in 12.1.5 echt weg is.
- De andere 6 taalpakketten (alleen enUS gelezen).
