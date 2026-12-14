# Ronde B - speelkaart 1468 Preservation Evoker (patch 12.1.7)

Datum: 14 dec 2026. Onafhankelijke controle van ronde A.
Alleen gelezen en gemeten. Geen code of locales veranderd.

Labels:
- GEMETEN = zelf gezien in een bron met naam en datum (of in de DB2-tabel).
- AFGELEID = zelf beredeneerd.
- NIET GEMETEN = niet zelf bekeken.

DB2-tabellen: `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`. Die heb ik direct gelezen met Read en Grep.

---

## Kort

| Punt | Uitslag |
|---|---|
| 1. AOE: hoeveel heals slaat Stasis op? | **ANDERS.** Stasis slaat 3 spells op, niet 2. De AOE-zin moet anders. |
| 2. TERMS: de woorden | **BEVESTIGD.** A's nieuwe zin is goed. Neem hem over. |
| 3a. Datum van de Wowhead-gids | **BEVESTIGD:** 13 okt 2026. |
| 3b. Neemt elke build Rewind? | **BEVESTIGD:** ja. Er hoeft geen "als je hem nam" bij. |
| 3c. Echo van Temporal Anomaly: 30% of 50%? | **Open**, maar de tekst blijft goed. De kaart zegt alleen "weaker". |
| 3d. Level 90: geeft Dream Breath altijd Merithra's Blessing? | **BEVESTIGD.** S2 en W2 kloppen. |
| 4. Iets nieuws in 12.1.7 dat A miste? | **Nee.** Ik vond geen Evoker-wijziging in de patch notes of hotfixes. |

Er veranderen 2 sleutels (AOE en TERMS) en de stempel.

---

## Punt 1 - AOE: Stasis slaat 3 spells op

**Uitslag: ANDERS.**

De kaart zegt nu: "Press it, cast {SPELL:355936} and {SPELL:373861}, then press it again". Dat zijn 2 spells. Stasis slaat er 3 op. Na maar 2 spells laat de speler één plek leeg.

Bewijs:

- **DB2, Stasis 370537 (GEMETEN):**
  - De beschrijving zegt "`${$s1*3}` helpful spells".
  - In SpellEffect is effect 0 gelijk aan 1. Dus 1 x 3 = **3 spells**.
  - Effect 1 is 30. Dat is de tijd in seconden.
- **Icy Veins, Preservation Evoker gids, bijgewerkt 30 nov 2026 (GEMETEN):**
  - Citaat: "store the next 3 healing spells".
  - Combo's per hero-boom:
    - Flameshaper: Dream Breath, Dream Breath, Temporal Anomaly.
    - Chronowarden: Dream Breath, Temporal Anomaly, Emerald Blossom.
  - Citaat: "always best to end your Stasis with Temporal Anomaly".
- **Method, Preservation Evoker gids, bijgewerkt 2 dec 2026 (GEMETEN):**
  - Citaat: "cast three eligible helpful spells ... release all three".
  - Citaat: "The strongest Stasis combo is Dream Breath → Dream Breath → Temporal Anomaly".
  - Citaat: "In most situations, the three spells you want to store are Dream Breath, Verdant Embrace, and Temporal Anomaly".
- **Wowhead, Preservation-gids van Voulk, "Updated: 2026/10/13" (GEMETEN):**
  - Citaat: "store and then re-cast three spells".
  - In raids met Flameshaper: twee keer Dream Breath. Is die nog niet klaar, dan "replace one with a Emerald Blossom".
  - Voor M+: "Just make sure you are storing 1x Temporal Anomaly and at least 1x Dream Breath."

**Welke zin past bij beide hero-bomen? (AFGELEID)**

- A stelt voor: "{SPELL:355936}, {SPELL:355936} again and {SPELL:373861}".
  - Dat is de Flameshaper-combo. Flameshaper geeft Dream Breath 2 charges (dat staat al in HERO1).
  - Chronowarden heeft maar 1 charge. Die speler kan dus geen 2 keer Dream Breath achter elkaar casten. A's zin klopt dan niet voor hem.
- Alle drie de gidsen zijn het over één ding eens: minstens één Dream Breath en één Temporal Anomaly. Wowhead zegt het letterlijk.
- Daarom deze zin: "3 heals, at least one Dream Breath and one Temporal Anomaly". Die klopt voor beide bomen. Hij blijft ook kort.

**Quizcontrole (AFGELEID, uit `ns.GetPlayCardQuiz` in PlayCards.lua):**

- Het quiz-antwoord voor AOE is vastgezet op 363534 (Rewind). Dat komt 1 keer voor in de nieuwe zin. Goed.
- Het woord "Rewind" staat niet los in de zin. Er wordt dus niets verraden.
- 370537, 359816, 355936 en 373861 staan in de stap. Die tellen daarom niet mee als foute keuze. Dat verandert niet.

---

## Punt 2 - TERMS: de woorden

**Uitslag: BEVESTIGD. Neem A's zin over.**

Wat er nu mis is: "{SPELL:364343} gives a full {SPELL:364343} for 2 Essence". Dat leest als "Echo geeft Echo". Dat is verwarrend.

A's zin lost dat op met "Casting Echo costs 2 Essence and gives one friend a full mark".

Bewijs voor de feiten in A's zin:

- **DB2, Echo 364343 (GEMETEN):**
  - Effect 1 is 70. De kopie is dus 70% sterk. "A bit weaker" klopt.
  - De beschrijving zegt: "Essence spells cannot be Echoed". "(not an Essence spell)" klopt dus.
- **Icy Veins, 30 nov 2026 (GEMETEN):** citaat "Costing 2 Essence, Echo". "Costs 2 Essence" klopt dus.
- **DB2, Temporal Anomaly 373861 (GEMETEN):** effect 1 is 5 doelen en effect 3 is 30. Hij geeft dus een zwakkere Echo. "Weaker ones without Essence" klopt.

Over de quiz: TERMS staat niet in de `quizAnswer`-tabel van 1468 (alleen 3, 4, 5 en AOE). Hij wordt dus niet als quizvraag gebruikt (AFGELEID uit de code). A's zin noemt {SPELL:364343} 2 keer. Daar is dan geen probleem mee.

---

## Punt 3 - De open punten van A

### 3a. Datum van de Wowhead-gids

**BEVESTIGD (GEMETEN).**

- Alle gidspagina's van Voulk op Wowhead (overzicht, rotatie, talenten, leveling) tonen "Updated: 2026/10/13".
- Dat is na 18 aug 2026 (Season 2), maar vóór 12.1.7.
- In de bronregel blijft het dus "Wowhead 13 Oct 2026".

### 3b. Neemt elke build Rewind?

**BEVESTIGD (GEMETEN).**

- **Method talentenpagina, 2 dec 2026:** het bovenste deel noemt Echo, Reversion, Dream Breath, Rewind en Time Dilation.
  - Citaat: "The upper section is fully fixed. Every build takes all of these talents".
- **DB2 (GEMETEN):** Rewind 363534 is een talent (TraitDefinition 92614 en 120663).
- Gevolg (AFGELEID): "Whole group drops fast: {SPELL:363534}" mag zonder "if you took it" blijven.

### 3c. Echo van Temporal Anomaly: 30% of 50%?

**Open, maar geen tekstwijziging nodig.**

- **DB2, Temporal Anomaly 373861 (GEMETEN):** effect 3 is 30. Dat is 30%.
- **Method, 2 dec 2026 (GEMETEN):** citaat "Temporal Anomaly Echoes are only about 50 percent strength".
- Waarom die twee verschillen weet ik niet.
  - Misschien maakt een talent het sterker (AFGELEID).
  - Ik heb dat talent niet gevonden (NIET GEMETEN).
- De kaart noemt geen getal. W1 en TERMS zeggen alleen "weaker". Dat klopt met 30% én met 50%. Er hoeft dus niets te veranderen.

### 3d. Level 90: geeft Dream Breath altijd Merithra's Blessing?

**BEVESTIGD (GEMETEN).**

- **DB2, 1256689 (GEMETEN):**
  - Beschrijving: "Dream Breath's healing is increased by $s1% and Dream Breath has a $s2% chance to grant Merithra's Blessing".
  - Effect 0 is 60, effect 1 is **100**. Dus 100% kans.
- **Method, 2 dec 2026 (GEMETEN):** citaat "The final rank ... Dream Breath now always triggers it."
- **Icy Veins Spell List, 30 nov 2026 (GEMETEN):** citaat "Dream Breath is guaranteed to proc it."
- **Wowhead Leveling-gids, 13 okt 2026 (GEMETEN):**
  - Van level 80 naar 90 krijg je 10 punten.
  - Merithra's Blessing is keuze 1, 4, 7 en 10.
  - Op de talentpagina's staat "Req Level: 90".
- De laatste rang valt dus op level 90 (AFGELEID uit die volgorde).
- Gevolg: S2 ("At level 90 it lights up Merithra's Blessing") en W2 ("At level 90, every {SPELL:355936} also lights up {SPELL:1256577}") kloppen. Ze blijven zoals ze zijn.

---

## Punt 4 - Veranderde 12.1.7 iets dat A miste?

**Nee (GEMETEN voor de bronnen hieronder; dat er echt niets is, is AFGELEID).**

- **Officiële 12.1.7 patch notes op Wowhead (rond 30 nov 2026):** er is geen class-deel. Ik zag niets over Evoker.
- **Blizzard Hotfixes 2 t/m 11 dec (verschenen 12 dec 2026):** geen regel over Evoker.
- **Pullwise:** "changed no class". De datum van die pagina is onduidelijk, dus dit is zwak bewijs.
- **Epiccarry, 18 nov 2026:** geen class-ombouw.
- Ook de DB2-waarden van build 12.1.7.71423 kloppen met de kaart (punten 1 t/m 3).

Let op: dat ik niets vond, bewijst niet dat er niets is. Wel noemen drie losse bronnen geen Evoker-wijziging.

### Overige kaartregels die ik nakeek (geen wijziging)

- **HERO1, "Flameshaper (best this season)":** Method (2 dec 2026) zegt "Flameshaper provides the best performance in both environments ... Chronowarden is a viable alternative." Goed (GEMETEN).
- **W1, "a weaker Echo on up to 5":** DB2 Temporal Anomaly effect 1 = 5 doelen. Goed (GEMETEN).

---

## Eindadvies

### PLAYCARD_1468_AOE (veranderen)

Nu:

> Before big group damage: Echo on many people. Whole group drops fast: {SPELL:363534}. Took {SPELL:370537} (the guides' usual pick over {SPELL:359816})? Press it, cast {SPELL:355936} and {SPELL:373861}, then press it again when the damage hits.

Nieuw:

```
Before big group damage: Echo on many people. Whole group drops fast: {SPELL:363534}. Took {SPELL:370537} (the guides' usual pick over {SPELL:359816})? Press it, then cast 3 heals, at least one {SPELL:355936} and one {SPELL:373861}. Press it again when the damage hits.
```

Waarom niet A's versie: "{SPELL:355936}, {SPELL:355936} again" werkt alleen voor Flameshaper. Chronowarden heeft maar 1 charge Dream Breath (AFGELEID uit HERO1 en de gidsen). A's versie mag wel als de bouwchat alleen Flameshaper wil volgen. Die boom noemt de kaart "best this season".

### PLAYCARD_1468_TERMS (veranderen, A's zin)

```
{SPELL:364343} is a bronze mark on a friend. The next heal you cast (not an Essence spell) is also cast on everyone with the mark, a bit weaker. Casting {SPELL:364343} costs 2 Essence and gives one friend a full mark; {SPELL:373861} gives weaker ones without Essence.
```

### Niet veranderen

S2, W2, HERO1, W1, WAOE, de Rewind-regel en "weaker" bij Temporal Anomaly.

### Stempel (Modules/PlayCards.lua, [1468])

```lua
source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },
```

- `stampOnly` gaat eruit, omdat de tekst nu echt verandert.
- `quizAnswer` blijft hetzelfde.
- De andere talen moeten AOE en TERMS ook bijwerken. De client-namen van de spells komen uit {SPELL:id}. Dat is werk voor de bouwchat en mh-writer (AFGELEID).
