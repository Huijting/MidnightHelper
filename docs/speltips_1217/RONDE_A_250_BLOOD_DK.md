# Ronde A - speelkaart 250 Blood Death Knight - patch 12.1.7 (interface 120107)

Gemaakt: 14 dec 2026. Alleen gelezen en gemeten. Geen code of locales veranderd.
Kaarttekst: `Locales/enUS.lua` regels 2142-2157. Instellingen: `Modules/PlayCards.lua` regels 213-220.
DB2: `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\` (build 12.1.7.71423). Ik las de CSV's direct met Grep en Read.

## Legenda

- **GEMETEN**: zelf gezien in een bron met naam en datum, of in een DB2-tabel van build 12.1.7.71423.
- **AFGELEID**: zelf beredeneerd uit wat ik wel zag.
- **NIET GEMETEN**: niet gezien of niet gezocht.

## Uitslag

| Sleutel | Uitslag | Kort |
|---|---|---|
| IDEA | OK | Death Strike heelt, Marrowrend houdt Bone Shield op. Klopt in alle drie de gidsen. |
| S1 | OK | Icy Veins zegt "more than 70 Runic Power". Method en Wowhead zeggen 75. De kaart zegt 70: dat valt binnen de bronnen. |
| S2 | OK | Method en Wowhead: "at least 5" Bone Shield. Icy Veins zegt in de tekst "seven or fewer". Zie noot 1. |
| S3 | TWIJFEL (licht) | Death and Decay steeds opnieuw neerleggen klopt voor Deathbringer en voor Method. Icy Veins en Wowhead zeggen voor San'layn bij één doel: alleen als hij gratis is (Crimson Scourge). |
| S4 | OK | Blood Boil heeft 2 charges en vult zichzelf bij (DB2). Heart Strike is de vuller (alle gidsen). |
| AOE | OK | Blood Boil raakt alle vijanden dichtbij (DB2). "more often" is AFGELEID. |
| MISTAKE | OK | Death Strike heelt een deel van de schade van de laatste 5 sec (DB2 s4 = 5). |
| HERO1 | TWIJFEL (licht) | Wat je doet klopt. "best this season" is te stellig: Wowhead noemt Deathbringer "Best" voor Delves en ook voor Mythic+. |
| HERO2 | OK | Reaper's Mark eerst, dan Dancing Rune Weapon: alle drie de gidsen. |
| W1 | OK | 5 sec (DB2). Niet laten vollopen: Icy Veins. |
| W2 | OK | 3 charges per Marrowrend, Ossuary bij 5+, Haste-talent: allemaal DB2. 2,5 sec: Icy Veins. |
| W3 | OK | Kopie van je aanvallen en 30% parry (DB2). Eén deel NIET GEMETEN, zie noot 6. |
| W4 | OK | Blood Boil kost geen Runes, Heart Strike 1 Rune en +15 RP (DB2). 3 Runes tegelijk: Icy Veins en Method. |
| WAOE | OK | Blood Boil geeft Blood Plague aan alle vijanden, Hemostasis en Cleaving Strikes: DB2. |
| TERMS | OK | 6 Runes, 3 tegelijk bijvullen: Icy Veins en Method. Death Strike kost RP (DB2). |

Totaal: **13 OK, 0 FOUT, 2 TWIJFEL** (15 sleutels).

Patch 12.1.7 veranderde niets aan Blood (GEMETEN):
- Icy Veins (30 nov 2026): "there is no class tuning or balancing happening alongside 12.1.7".
- De hotfixes van 2 dec 2026 (gezien op de pagina van 11 dec) noemen alleen een reparatie voor Parry en Dodge uit stats en een reparatie aan de DK Runeforge. Er is geen wijziging aan de Blood-rotatie.

### Quiz (GetPlayCardQuiz)

| Stap | Antwoord | Waarom OK |
|---|---|---|
| S1 | 49998 Death Strike | De laatste spell staat er 1x in. Er staat geen losse naam. |
| S2 | 195182 Marrowrend | De laatste spell staat er 1x in. "Bone Shield" staat er alleen als {SPELL}. |
| S3 | 43265 Death and Decay | De laatste spell staat er 1x in. Let op: de stap gaat vooral over Dancing Rune Weapon, maar het antwoord is wel juist. |
| S4 | 206930 Heart Strike | De laatste spell staat er 1x in. |
| AOE | 50842 Blood Boil | quizAnswer = 50842. Het staat er 1x in. |

- Alle spell-ids bestaan in DB2 SpellName 12.1.7.71423 met de goede naam (GEMETEN).
- De pool heeft genoeg spells (minstens 3).
- quizAnswer hoeft niet te veranderen.
- Voorstel B voor S3 (hieronder) houdt 43265 als laatste spell, en 1x. Dan blijft de quiz goed.

## Per TWIJFEL

### S3 - TWIJFEL (licht)

**Kaart zegt:** "{SPELL:49028} when ready. Stand in your {SPELL:43265}; put it down again when it runs out."

**Wat klopt:**
- Dancing Rune Weapon "when ready":
  - Icy Veins (30 nov 2026, San'layn): DRW on cooldown. GEMETEN.
  - Bij Deathbringer komt Reaper's Mark eerst. Dat staat al in HERO2. GEMETEN.
- Death and Decay opnieuw neerleggen als hij afloopt:
  - Method (7 dec 2026): Death and Decay is "considered a maintenance buff". GEMETEN.
  - Deathbringer, Icy Veins (30 nov 2026): Death and Decay "if the buff ... not currently up". GEMETEN.
  - Deathbringer, Wowhead (13 okt 2026): "if you are not currently affected by the buff it provides". GEMETEN.
- Maar San'layn buiten Gift, bij één doel:
  - Icy Veins (30 nov 2026): Death and Decay "if you have a Crimson Scourge proc, or you are fighting 4+ targets and Death and Decay's buff is not currently active". GEMETEN.
  - Wowhead (13 okt 2026): bij San'layn buiten Gift alleen met Crimson Scourge. GEMETEN.
- Crimson Scourge in DB2 12.1.7.71423 (GEMETEN):
  - 81136: "Your auto attacks on targets infected with your Blood Plague have a $h% chance to make your next Death and Decay cost no runes and reset its cooldown."
  - 81141: "Your next Death and Decay costs no Runes and generates no Runic Power."
- Death and Decay kost 1 Rune (DB2 SpellPower). Hij heeft 1 charge en 30 sec (DB2 SpellCategory). GEMETEN.
- Conclusie (AFGELEID): de kaart noemt San'layn de beste keuze. Voor San'layn bij één doel zeggen twee van de drie gidsen: niet steeds opnieuw neerleggen, alleen als hij gratis is. Method zegt wel steeds opnieuw. De bronnen zijn het oneens, dus het is TWIJFEL en niet FOUT.

**Voorstel enUS:**
- A: laten staan.
- B: `{SPELL:49028} when ready. Stand in your {SPELL:43265}; put it down again when it runs out, or right away when it is free.`

B klopt met alle drie de gidsen: "free" is de Crimson Scourge-proc. Ronde B kiest.

**quizAnswer:** niets nodig. Het antwoord blijft 43265: de laatste spell, en 1x.

### HERO1 - TWIJFEL (licht)

**Kaart zegt:** "San'layn (best this season): during {SPELL:49028}, {SPELL:50842} once, then just {SPELL:433895} and {SPELL:49998}."

**Wat klopt:**
- De inhoud klopt:
  - Icy Veins (30 nov 2026): in Gift "cast nothing but a single Blood Boil and then chain Vampiric Strike and Death Strike". GEMETEN.
  - DB2 434152 Gift of the San'layn: "While Dancing Rune Weapon is active you gain Gift of the San'layn". GEMETEN.
- "best this season":
  - Icy Veins (30 nov 2026): "We broadly recommend San'layn as a sensible default this tier". Er is ook een build "Blood Delves - Deathbringer". GEMETEN.
  - Method (7 dec 2026): "Currently I recommend playing San'layn in all content". Ook: "San'layn out-performing Deathbringer in Mythic+, but Deathbringer remains the more approachable spec". GEMETEN.
  - Wowhead (13 okt 2026): "San'layn or Deathbringer on pure single target and San'layn everywhere else". In de talentlijst staat Deathbringer als "Best" voor Mythic+ en voor Delves. San'layn staat als "Best" voor Raid en Mythic+. GEMETEN.
- Conclusie (AFGELEID): San'layn is de hoofdkeuze. Maar "best" zonder meer klopt niet voor Delves, en Midnight Helper heeft veel Delve-spelers. Daarom TWIJFEL.

**Voorstel enUS:** `San'layn (the guides' main pick for raids and Mythic+): during {SPELL:49028}, {SPELL:50842} once, then just {SPELL:433895} and {SPELL:49998}.`

Een andere keuze: HERO1 laten staan en HERO2 aanvullen:
`Deathbringer (easier, and the pick for Delves): {SPELL:439843} first, then {SPELL:49028}. When {SPELL:195182} lights up, use it before it runs out.`

**quizAnswer:** niets nodig. HERO1 en HERO2 zijn geen quizstap.

## Wat per OK-regel gemeten is (kort)

- **IDEA**: SpellName 49998, 195181 en 195182 kloppen (DB2). Death Strike heelt en Marrowrend geeft Bone Shield (DB2-tekst).
- **S1**: Icy Veins (30 nov): "more than 70 Runic Power" en "used after taking high damage". Method (7 dec): ">75 RP". Wowhead (13 okt): "above 75 Runic Power". Death Strike kost 45 RP (DB2 SpellPower).
- **S2**: Marrowrend geeft 3 charges (DB2 195182 s3 = 3). Ossuary werkt vanaf 5 (DB2 219786 s1 = 5). Method en Wowhead: "at least 5". "5 or fewer, then Marrowrend" geeft 3 nieuwe charges voordat je onder 5 zakt (AFGELEID).
- **S4**: Blood Boil heeft 2 charges en 7,5 sec per charge (DB2 SpellCategory). Hij kost niets: geen rij in SpellPower. De positieve controle in dezelfde zoekactie vond de andere ids wel. Method: "never cap your Blood Boil charges". Heart Strike is de vuller (Icy Veins, Method).
- **AOE**: Blood Boil "infects all enemies within $A1 yds with Blood Plague" (DB2). Icy Veins: Blood Boil in AoE. Wowhead: AoE "does not fundamentally change", en "the penalty for mismanaging Death and Decay is stricter". "more often" is AFGELEID: met meer doelen is één Blood Boil meer waard.
- **MISTAKE**: "% of all damage taken in the last $s4 sec" met s4 = 5 (DB2). Icy Veins: "capping your Runic Power ... should also be avoided". Daarom klopt "unless your Runic Power is almost full".
- **HERO2**:
  - Icy Veins, Method en Wowhead: Reaper's Mark voor Dancing Rune Weapon. GEMETEN.
  - DB2 441378 Exterminate: na de ontploffing van Reaper's Mark worden Marrowrends goedkoper. GEMETEN.
  - DB2 441416 en 447954: "Your next Marrowrend costs 1 Rune ...". Beide hebben een knopgloed in SpellActivationOverlay. GEMETEN.
  - Dat het precies de Marrowrend-knop is die gloeit, is AFGELEID.
  - Icy Veins: Marrowrend gebruiken als Exterminate "about to expire (< 3s)". Dat past bij "use it before it runs out". GEMETEN.
- **W1**:
  - DB2: 5 sec. GEMETEN.
  - "bar stops filling when it is full" is AFGELEID. Icy Veins zegt dat je RP niet moet laten vollopen.
- **W2**:
  - DB2 Bone Shield: "Each melee attack against you consumes a charge". GEMETEN.
  - "spells never do" is AFGELEID uit "melee attack".
  - 2,5 sec internal cooldown: Icy Veins. GEMETEN.
  - Improved Bone Shield 374715 geeft 10% Haste (DB2 s1 = 10). Icy Veins: "essential for Rune regeneration". GEMETEN.
  - Ossuary bij 5+ charges en Marrowrend 3 charges: DB2. GEMETEN.
- **W3**:
  - DB2 49028: "mirrors your melee attacks". DB2 81256: parry s1 = 30. Wowhead: "30% parry for 12 seconds". GEMETEN.
  - Cleaving Strikes 316916: "Heart Strike hits up to $s1 additional enemies while you remain in Death and Decay" (DB2). GEMETEN.
- **W4**:
  - Blood Boil kost niets. Heart Strike kost 1 Rune en geeft 15 RP. DB2 SpellPower, RP-waarden x10. GEMETEN.
  - Charges laden niet verder als ze vol zijn: Method "never cap your Blood Boil charges". AFGELEID uit hoe charges werken.
  - "only 3 refill at the same time": Icy Veins "At most, 3 of your runes can be charging". Method: "3 Runes recharging". GEMETEN.
- **WAOE**:
  - Blood Boil: Blood Plague op alle vijanden (DB2). GEMETEN.
  - Hemostasis 273946: elke vijand die Blood Boil raakt, maakt je volgende Death Strike sterker (DB2). GEMETEN.
  - Cleaving Strikes in Death and Decay (DB2). GEMETEN.
- **TERMS**:
  - 6 Runes en 3 tegelijk bijvullen: Icy Veins. GEMETEN.
  - Runes uitgeven vult RP:
    - Icy Veins: 10 RP per rune. GEMETEN.
    - DB2: Heart Strike +15, Marrowrend +20, Death and Decay +10. GEMETEN.
  - "Every Rune you spend fills your Runic Power bar" is dus in grote lijnen juist (AFGELEID).
  - Uitzondering: Death and Decay met Crimson Scourge geeft geen RP (DB2 81141). GEMETEN.

## Nieuwe bronregel en why-stempel (voorstel)

```lua
source = "Method 7 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },
```

`stampOnly` gaat eruit. Dit is een echte hercontrole van alle why-regels (W1-W4, WAOE) tegen DB2 12.1.7.71423 en de gidsen.

## Bronnen

| Bron | Datum / build | Wat ik eruit haalde | Status |
|---|---|---|---|
| Icy Veins Blood DK (rotatie, talenten, gids), Mandl/Panthea | "Last Updated: Nov 30, 2026", "Reviewed for Patch 12.1.7" | RP 70, Bone Shield-regels, 3 Runes tegelijk, San'layn Gift-rotatie, DnD-regel San'layn, Deathbringer-volgorde, "no class tuning" in 12.1.7 | GEMETEN |
| Method Blood DK-gids, Reholy | "Patch 12.1.7, Last Updated: 7th Dec, 2026" | RP >75, minstens 5 Bone Shield, DnD als onderhoud, Blood Boil-charges niet vol laten lopen, San'layn overal, Deathbringer makkelijker | GEMETEN |
| Wowhead Blood DK (rotatie, talenten, overzicht), Mandl | "Updated: 2026/10/13" (Season 2) | RP >75, minstens 5 Bone Shield, San'layn of Deathbringer per inhoud, DnD alleen met Crimson Scourge (San'layn), 30% parry | GEMETEN |
| Blizzard hotfixes 12.1.7 | regel van 2 dec 2026, pagina gezien 11 dec | Parry en Dodge uit stats gerepareerd, DK Runeforge gerepareerd; niets aan de Blood-rotatie | GEMETEN |
| warcraft.wiki patch 12.1.7 | 1 dec 2026 | De releasedatum van 12.1.7 | GEMETEN |
| DB2 SpellName, Spell, SpellEffect, SpellPower, SpellCategories, SpellCategory, SpellActivationOverlay, TraitDefinition, TraitNodeEntry | build 12.1.7.71423 | Namen, teksten, getallen, kosten, charges, knopgloed en talent-bestaan (zie boven) | GEMETEN |

## Notities voor ronde B

1. Bone Shield: Icy Veins zegt in de tekst "seven or fewer stacks" en in de prioriteitenlijst "5+ or fewer". Method en Wowhead zeggen "at least 5". De kaart (5) volgt Method, Wowhead en Ossuary (DB2 = 5). Kijk of Icy Veins echt 7 bedoelt.
2. S3: kies voorstel A of B voor Death and Decay bij San'layn (Method tegenover Icy Veins en Wowhead).
3. HERO1: "best this season". Wowhead noemt Deathbringer "Best" voor Delves en Mythic+. Kies de nieuwe HERO1-zin, of vul HERO2 aan.
4. Icy Veins zegt in Gift "Maintain yourself at 1+ Bone Shield charges". Method en Wowhead zeggen overal "at least 5". De kaart zegt nergens iets apart voor Gift. Kijk of dat zo moet blijven.
5. De DRW-sectie van Icy Veins zegt nog "20% chance to parry ... with Everlasting Bond". Dat is verouderd: DB2 81256 = 30 en Wowhead = 30%. Dit verandert niets aan de kaart, want W3 zegt alleen "more parry".
6. W3 zegt "more damage and more Runic Power for a short time". Dat de kopieën van DRW ook Runic Power geven, staat niet in de DB2-tekst van 49028. Dat is NIET GEMETEN. Wowhead zegt wel dat Heart Strike, Marrowrend, Blood Boil en Death Strike gekopieerd worden. Ook "with the right talents you hit harder and heal more there" is vaag. Welke talenten dat zijn, is NIET GEMETEN.
7. Of 316916, 273946, 374715, 219786 en 439843 in de Blood-boom zitten, is NIET GEMETEN. Ze bestaan als talent (TraitDefinition, GEMETEN), maar de TraitTree heb ik niet gevolgd. Bij 316916 noemt de DB2-tekst wel Heart Strike, en dat is een Blood-spell.
8. W2 "spells never do" is AFGELEID uit "melee attack". Er is geen bron die het letterlijk zegt.
9. AOE "more often" is AFGELEID.
10. HERO2 "lights up": de gloed van de Exterminate-buffs 441416 en 447954 is GEMETEN in SpellActivationOverlay. Dat de Marrowrend-knop gloeit, is AFGELEID. Test het in het spel.
11. Wowhead is de oudste bron (13 okt 2026). Hij is wel van na 18 aug 2026, dus Season 2. Kijk of er een nieuwere versie is.
