# Ronde B - speelkaart 250 Blood Death Knight (12.1.7)

Datum: 14 dec 2026. Ronde B (Opus). Ik heb alles zelf gemeten. A's woord telt niet als bewijs.
Ik heb alleen gelezen. Code en locales zijn niet veranderd.

Labels per bewering:
- **GEMETEN** = ik heb het zelf gezien, in een bron met naam en datum.
- **AFGELEID** = mijn eigen redenering.
- **NIET GEMETEN** = niet gecontroleerd.

## Bronnen (allemaal op 14 dec 2026 geopend)

| Bron | Datum op de pagina | Hoe |
|---|---|---|
| Icy Veins Blood DK rotatie (Mandl, Panthea) | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7." | Exa fetch |
| Icy Veins Blood DK talents/builds | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Added two new Omnium powers for Patch 12.1.7." | Exa fetch |
| Method Blood DK Playstyle & Rotation (Reholy) | "Patch 12.1.7 Last Updated: 7th Dec, 2026" | Exa fetch |
| Wowhead Blood DK Rotation (Mandl) | "Updated: 2026/10/13" | Exa fetch |
| Wowhead Blood DK Talent Builds (Mandl) | "Updated: 2026/10/13" | Exa fetch |
| DB2-tabellen, build 12.1.7.71423 | wago-cache | Grep, direct gelezen |

Een nieuwere Wowhead-versie dan 13 okt heb ik niet gezien. Dat geldt voor de rotatiepagina én de talentpagina. **GEMETEN**

---

## Punt 1 - S3 (TWIJFEL bij A): **BEVESTIGD**, A's voorstel B

Huidige tekst:
`"{SPELL:49028} when ready. Stand in your {SPELL:43265}; put it down again when it runs out."`

Wat de gidsen zeggen over Dancing Rune Weapon:
- Alle drie zeggen: op cooldown. **GEMETEN**
  - Icy Veins: "Cast Dancing Rune Weapon on cooldown."
  - Method: "Dancing Rune Weapon on cooldown".
  - Wowhead: "Cast Dancing Rune Weapon on cooldown".
- "when ready" klopt dus.

Wat de gidsen zeggen over Death and Decay (DnD):
- **Deathbringer**: steeds opnieuw neerleggen. Alle drie zeggen dit. **GEMETEN**
  - Icy Veins: "Cast Death and Decay if the buff it provides is not currently up."
  - Method: "Death And Decay, this should be considered a maintenance buff".
  - Wowhead: "Cast Death and Decay and stand in it if you are not currently affected by the buff it provides."
- **San'layn, buiten Dancing Rune Weapon**:
  - Method zegt ook: altijd onderhouden ("this should be considered a maintenance buff"). **GEMETEN**
  - Icy Veins zegt: alleen met Crimson Scourge, of bij 4+ doelen. Citaat: "Cast Death and Decay if you have a Crimson Scourge proc, or you are fighting 4+ targets and Death and Decay's buff is not currently active." **GEMETEN**
  - Wowhead op één doel zegt: alleen met Crimson Scourge. Citaat: "Cast Death and Decay and stand in it if you get a Crimson Scourge proc and Visceral Strength is not currently active." **GEMETEN**
  - Wowhead bij een groep zegt: wel onderhouden. Citaat: "Cast Death and Decay and stand in it if you are not currently affected by the buff it provides, or if you get a Crimson Scourge proc." **GEMETEN**
- **Tijdens Dancing Rune Weapon / Gift**: alle drie zeggen alleen met Crimson Scourge. **GEMETEN**
  - Icy Veins: "Cast Death and Decay if you have a Crimson Scourge proc and Visceral Strength is not currently active."
  - Method: "Death And Decay if you get a Crimson Scourge proc".
  - Wowhead: "Cast Death and Decay if you have a Crimson Scourge proc".

Wat Crimson Scourge is (DB2):
- 81136: "Your auto attacks on targets infected with your Blood Plague have a $h% chance to make your next Death and Decay cost no runes and reset its cooldown." **GEMETEN**
- 81141: "Your next Death and Decay costs no Runes and generates no Runic Power." **GEMETEN**
- 81141 heeft een rij in SpellActivationOverlay (rij 3166): OverlayFileDataID 511104 en een knop-masker 32. **GEMETEN**
- Dat de DnD-knop dan oplicht, met een plaatje op het scherm, is **AFGELEID** uit die rij.

Conclusie:
- Alle drie de gidsen noemen de gratis DnD (Crimson Scourge). De kaart noemt die nu niet. Dat is een echt gat. **AFGELEID**
- A's voorstel B vult dat gat, met maar een paar woorden.
- "put it down again when it runs out" blijft staan. Dat steunen Method (alle San'layn-spel buiten DRW) en alle drie (Deathbringer, groepen).
- Alleen San'layn op één doel wijkt af, bij 2 van de 3 gidsen. Daar zeggen Icy Veins en Wowhead: alleen als hij gratis is.
- Een aparte "San'layn on one enemy"-zin raad ik NIET aan. Die maakt S3 lang en hero-specifiek, en Method (7 dec, de nieuwste) zegt juist: onderhouden. **AFGELEID**

**Nieuwe S3 (advies):**
```
PLAYCARD_250_S3 = "{SPELL:49028} when ready. Stand in your {SPELL:43265}; put it down again when it runs out, or right away when it is free.",
```
Quizregel-check: {SPELL:43265} staat er precies 1x in en is de laatste {SPELL}. De naam "Death and Decay" staat er niet los in. Quizantwoord blijft 43265. **GEMETEN** (zelf geteld)

Kleine andere optie, als Rob "free" te vaag vindt: "...or right away when it lights up (then it is free)." Dat "oplichten" is wel **AFGELEID**, uit de overlay-rij. Mijn hoofdadvies blijft A's B.

---

## Punt 2 - HERO1 "best this season": **ANDERS**, de labels moeten preciezer

Wat de gidsen per soort inhoud aanraden:

**Method (7 dec 2026)** **GEMETEN**
- "Currently I recommend playing San'layn in all content."

**Icy Veins talents (30 nov 2026)** **GEMETEN**
- "We broadly recommend San'layn as a sensible default this tier, as there are very few true single-target fights."
- "Single Target — San'layn and Deathbringer both shine in their respective ways. ... either may win out."
- "Mythic+ — San'layn does absurd damage".
- "For Mythic+, ... San'layn has a distinct offensive advantage ... Deathbringer is still simpler but falls behind in AoE and on priority target damage."
- Import-codes: "Blood Single Target - San'layn", "Blood Mythic+ - San'layn", **"Blood Delves - Deathbringer"**.
- Deathbringer-builds: "Entry-Level Build / Beginner-friendly", "Mythic+/Delve Build".
- "Deathbringer is about simplicity — it trivializes the entire Bone Shield management chore".
- "Deathbringer retains its ease of use."
- Let op: deze hero-tekst noemt "Season 2". De changelog zegt bij 30 nov alleen "Added two new Omnium powers". De hero-tekst kan dus ouder zijn (12 okt of 10 aug). Hij staat nog wel op de pagina van 30 nov. **GEMETEN** (datum), **AFGELEID** (dat de tekst ouder kan zijn)

**Wowhead talents (13 okt 2026)** **GEMETEN**
- Deathbringer: "Raid", "Mythic+ (Best)", **"Delves (Best)"**.
- San'layn: **"Raid (Best)"**, "Mythic+ (Best)", "Delves".
- "Deathbringer and San'layn are technically neck-and-neck on pure single target. The moment you add persistent targets ... San'layn pulls ahead significantly. Deathbringer's defensive and ease of play benefits remain".
- "Unlike San'layn, Deathbringer provides a mostly plug-and-play experience in Mythic+."
- "San'layn is punishing in Mythic+."

**Wowhead rotatie (13 okt 2026)** **GEMETEN**
- "current recommendation in all content is San'layn or Deathbringer on pure single target and San'layn everywhere else."

Conclusie **AFGELEID**:
- Raid: San'layn (Wowhead Best, Icy Veins default, Method).
- M+: San'layn bij Method en Icy Veins. Bij Wowhead zijn beide "Best".
- **Delves: Deathbringer** bij Icy Veins (import "Blood Delves - Deathbringer") en Wowhead ("Delves (Best)"). Alleen Method zegt San'layn overal.
- Deathbringer is makkelijker. Dat zeggen Icy Veins en Wowhead allebei.
- "best this season" zonder meer is dus te breed. Voor Delves, waar MH veel spelers heeft, kiezen 2 van de 3 gidsen Deathbringer.

**Nieuwe HERO1 en HERO2 (advies, alleen het label verandert):**
```
PLAYCARD_250_HERO1 = "San'layn (best for raids and M+): during {SPELL:49028}, {SPELL:50842} once, then just {SPELL:433895} and {SPELL:49998}.",
PLAYCARD_250_HERO2 = "Deathbringer (easier, and the guides' pick for Delves): {SPELL:439843} first, then {SPELL:49028}. When {SPELL:195182} lights up, use it before it runs out.",
```
- Dezelfde stijl staat al op andere kaarten, bijvoorbeeld 577 "(the guides' pick for Delves and most keys)" en 1473 "(best for raids and high keys)". **GEMETEN** (enUS.lua)
- De {SPELL}-codes blijven gelijk. Het quiz-effect is daarom nul. **AFGELEID**

Wil Rob het nog kleiner houden? Laat HERO1 dan staan en verander alleen HERO2. Maar dan zegt HERO1 "best this season" en HERO2 "pick for Delves". Dat botst een beetje. Daarom raad ik beide aan. **AFGELEID**

Rest van HERO2 klopt:
- "{SPELL:439843} first, then {SPELL:49028}": Method zegt "The Deathbringer opener prioritises Reaper's Mark before Dancing Rune Weapon". Icy Veins zet Reaper's Mark (4) vóór DRW (5). **GEMETEN**
- "lights up": 441416 en 447954 (Exterminate) hebben elk een rij in SpellActivationOverlay (4575 en 4574), met een knop-masker en OverlayFileDataID 0. Er is dus wel knopgloed, maar geen schermplaatje. **GEMETEN**
  - Hun tekst zegt "Your next Marrowrend costs 1 Rune". **GEMETEN**
  - Dat de gloed op de Marrowrend-knop zit, is **AFGELEID**.
- "use it before it runs out": Icy Veins zegt "Cast Marrowrend if you have an Exterminate proc available and it is about to expire (< 3s)". Method zegt "we want to delay Exterminate casts". Dat past allebei bij "voor hij afloopt". **GEMETEN**

---

## Punt 3 - de open punten van A

**3a. Icy Veins "seven or fewer" tegenover "5 or fewer": BEVESTIGD, S2 blijft**
- In de lopende tekst zegt Icy Veins: "use Marrowrend when you have seven or fewer stacks of Bone Shield". **GEMETEN**
- Dezelfde pagina zegt ook "you will still maintain Bone Shield at 5+ stacks" (FAQ). In de lijst staat "at 5+ or fewer". **GEMETEN**
- Method zegt "Maintain at least 5 charges of Bone Shield". Wowhead zegt "Maintain at least 5 charges of Bone Shield". **GEMETEN**
- Ossuary volgens Icy Veins: "with five or more stacks of Bone Shield, the cost of Death Strike is reduced by 5 Runic Power". **GEMETEN**
- "5 or fewer" op S2 houdt je dus op 5 of meer. De "seven" is één losse plek bij Icy Veins. **AFGELEID**

**3b. Icy Veins tijdens Gift "1+ Bone Shield": BEVESTIGD, geen kaartwijziging**
- Icy Veins zegt: "Maintain yourself at 1+ Bone Shield charges." **GEMETEN**
- Method zegt in DRW: "Maintain at least 5 charges of Bone Shield". **GEMETEN**
- De kaart zegt niets aparts over Gift en Bone Shield. Er is dus niets te veranderen. **AFGELEID**

**3c. W3 "more Runic Power" door de DRW-kopie: BEVESTIGD**
- Icy Veins: "Uses of Heart Strike will cause your rune weapon to strike and grant 3 additional Runic Power." En: "roughly doubling the RP generated from Heart Strike". **GEMETEN**
- Wowhead: "up to 10 Runic Power per second for the first 8 seconds" (met talenten). **GEMETEN**
- W3 "more parry": Wowhead zegt "grants you 30% parry for 12 seconds when cast". **GEMETEN**
- Icy Veins noemt nog "20% chance to parry for 12 seconds with Everlasting Bond selected". Dat lijkt verouderd. "more parry" klopt in beide gevallen. **AFGELEID**

**3d. "with the right talents you hit harder and heal more there" (W3): BEVESTIGD**
- DB2 391458 heet "Sanguine Ground". De tekst is: "You deal $391459s1% more damage and receive $391459s2% more healing while standing in your Death and Decay." **GEMETEN**
- Wowhead zet "Sanguine Ground 1/1" in elke Blood-build die ik zag. **GEMETEN**
- San'layn-talent 434033 "Blood-Soaked Ground" geeft in DnD minder fysieke schade, plus meer kans op Vampiric Strike. Dat valt niet onder "hit harder / heal more". **GEMETEN** (tekst)
- "the right talents" = vooral Sanguine Ground. De zin klopt. **AFGELEID**

**3e. Zitten de talent-ID's in de DK-boom? BEVESTIGD**

Ik volgde per spell de keten TraitDefinition, dan TraitNodeEntry, dan TraitNodeXTraitNodeEntry, dan TraitNode. **GEMETEN**

| Spell | Naam (SpellName) | TraitNode | TraitTreeID | SubTree | PosX |
|---|---|---|---|---|---|
| 195182 (controle) | Marrowrend | 76168 | 750 | 0 | 12000 |
| 316916 | Cleaving Strikes | 76073 | 750 | 0 | 5400 |
| 273946 | Hemostasis | 76137 | 750 | 0 | 13200 |
| 374715 | Improved Bone Shield | 76142 | 750 | 0 | 12000 |
| 219786 | Ossuary | 76144 | 750 | 0 | 11400 |
| 433901 (controle) | Vampiric Strike | 95051 | 750 | 31 = San'layn | 15600 |
| 439843 | Reaper's Mark | 95062 | 750 | 33 = Deathbringer | 8100 |

- TraitSubTree 31 = "San'layn" en 33 = "Deathbringer", allebei TraitTreeID 750. **GEMETEN**
- Op de Wowhead-talentpagina staan Hemostasis, Ossuary en Improved Bone Shield in het **Blood**-deel. Cleaving Strikes staat in het **Death Knight** (class)-deel. **GEMETEN**
- Cleaving Strikes is dus een class-talent, geen Blood-talent. De kaart zegt alleen "the {SPELL:316916} talent". Dat klopt. **AFGELEID**
- Dat 273946, 374715 en 219786 juist bij Blood horen, en niet bij Frost of Unholy, haal ik uit Wowhead plus de PosX naast Marrowrend. Een spec-conditie in DB2 heb ik niet gemeten. **AFGELEID**
- In SkillLineAbility vond ik deze talenten niet. Dat bewijst niets, want ik deed daar geen positieve controle. **NIET GEMETEN**

**3f. HERO2 "lights up": BEVESTIGD.** Zie punt 2 (rijen 4574 en 4575).

**3g. Is er een nieuwere Wowhead dan 13 okt? Nee.** De rotatie- en talentpagina zeggen allebei "Updated: 2026/10/13". **GEMETEN**

---

## Stempel (advies voor Modules/PlayCards.lua, kaart 250)

```lua
source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026",
-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S3 free Death and Decay; hero labels (Delves = Deathbringer).
why = { checked = "2026-12-14", interface = 120107 },
```
- `stampOnly` gaat eruit, net als A voorstelde. Er veranderen nu echte teksten. **AFGELEID**
- De volgorde is dezelfde als op kaart 105 (Icy Veins, Method, Wowhead). A had Method eerst. Allebei is goed.
- `interface = 120107` is gelijk aan kaart 105. Dat het nummer bij 12.1.7 hoort, heb ik niet apart gemeten. **AFGELEID**

## Samenvatting

| Sleutel | Uitslag | Actie |
|---|---|---|
| S3 | BEVESTIGD (A's voorstel B) | nieuwe zin, zie punt 1 |
| HERO1 | ANDERS | label "(best for raids and M+)" |
| HERO2 | aanvulling | label "(easier, and the guides' pick for Delves)" |
| S2, W2, W3, WAOE | BEVESTIGD | niets |
| stempel | nieuw | zie hierboven |

De andere sleutels (IDEA, S1, S4, AOE, MISTAKE, W1, W4, TERMS) heb ik niet opnieuw gelezen. Dat was niet mijn opdracht. Ik zag ook niets dat ze tegenspreekt. **NIET GEMETEN** (los per sleutel)
