# Agility-gewicht voor Ret Paladin en Enh Shaman (ronde B, 14 dec 2026)

Ronde B (Opus). Een onafhankelijke controle van ronde A.
Vraag: wat moet `AGILITY` in `minor` zijn voor PALADIN, BY_TREE.PALADIN[3], SHAMAN en BY_TREE.SHAMAN[2]
in `Modules/ForeverMainStats.lua`? Nu staat daar overal 0.2. Strength = 1.
Speltype: WoW Forever 1.60.1 (build 71346), alleen questen tijdens het levelen.

Let op: ik heb de drie docs-bestanden die de opdracht noemde NIET gelezen
(AGI_RET_ENH_A, SHAMAN_STATWAARDE_RONDE_B, AP_GEWICHT_STR_B). Mijn vaste regel verbiedt lezen in `docs/`.
Ik ken ronde A dus alleen uit de samenvatting in de opdracht.

Labels: GEMETEN = gezien in een bron met naam en datum. AFGELEID = door mij beredeneerd of uitgerekend.
NIET GEMETEN = niemand heeft het gemeten (ik ook niet).

---

## 1. Advies (één advies)

| Rij | Nu | Advies | Waarom kort |
|---|---|---|---|
| SHAMAN (klasse-rij) en BY_TREE.SHAMAN[2] (Enh) | 0.2 | **0.3 onder level 30, 0.6 vanaf level 30**. Een trap via `UnitLevel`, net als de beer-rij. | Twee bronnen geven samen 0.27-0.30 op level 20. Een van die twee geeft 0.56-0.71 op level 30-60. Andere bronnen geven 0.60-0.74 op level 60. |
| PALADIN (klasse-rij) en BY_TREE.PALADIN[3] (Ret) | 0.2 | **0.7, één getal, voor elk level** | Gemeten 0.59-0.62 op level 20 en 0.70-0.85 op level 30-60. Een trap levert nog geen 0.1 op. |

- Ret en Enh verschillen echt van elkaar. Op level 20 is Agility voor Ret ongeveer 2x zoveel waard als voor Enh (GEMETEN, twee bronnen).
- De klasse-rijen krijgen hetzelfde getal als de melee-tak. Die rij geldt voor iemand die nog geen richting koos. De rol is dan "melee" (GEMETEN in `ForeverStatDef`, regel 284-286).
- Gevolg voor de uitleg in de code: de zin "+2 Strength beats +4 Agility" (regel 86) klopt straks niet meer:
  - Voor Ret: 4 x 0.7 = 2.8. Dat is meer dan 2.
  - Voor Enh vanaf level 30: 4 x 0.6 = 2.4. Dat is meer dan 2.
  - Voor Enh onder level 30 klopt de zin nog: 4 x 0.3 = 1.2.
  - Dit is AFGELEID. De sims zeggen hetzelfde: vier Agility is meer dan twee Strength.
- Prot Paladin (`AGILITY = 0.1`) heb ik niet bekeken.

---

## 2. Crit per Agility (de getallen van A kloppen)

GEMETEN. Bron: foreverdb.net, tabel PlayerExpectedStat, build 1.60.1.71346, gelezen op 13 dec 2026.
Getoond: hoeveel Agility je nodig hebt voor 1% crit.

| Level | Paladin | Shaman |
|---|---|---|
| 1 | 4.7 | 6.1 |
| 10 | 5.8 | 7.3 |
| 18 | 7.7 (= 0.130% per punt) | 8.8 (= 0.114% per punt) |
| 20 | 8.1 | 9.4 |
| 30 | 10.7 | 11.5 |
| 40 | 13.5 | 13.9 |
| 50 | 16.5 | 16.7 |
| 60 | 19.8 (= 0.051% per punt) | 19.7 (= 0.051% per punt) |

- StatRat (build 70205, 4 okt 2026) geeft hetzelfde beeld. GEMETEN. +10 Agility geeft dit aantal procentpunten crit:

  | Level | Paladin | Shaman |
  |---|---|---|
  | 10 | 1.72 | 1.375 |
  | 20 | 1.229 | 1.065 |
  | 30 | 0.935 | 0.868 |
  | 60 | 0.506 | 0.508 |

- wowsims/forever v1.0.35 geeft voor level 60 (CritPerAgiMaxLevel): Paladin 0.0506, Shaman 0.0508. GEMETEN.
- Agility geeft deze twee klassen geen attack power. Wel crit, dodge en 2 armor per punt. GEMETEN: client-teksten, foreverdb, StatRat, Icy Veins en Wowhead.
- Conclusie: A's getallen (0.051% op 60, 0.114-0.130% op 18) kloppen.

Waarom dit niet betekent dat Agility op laag level meer waard is (AFGELEID):

- Per punt geeft Agility op level 18 ongeveer 2.5x zoveel crit als op level 60.
- Maar je schade groeit met je level veel sneller dan dat.
- Daarom is Agility op laag level minder Strength waard, niet meer.
- De sims hieronder laten precies dat zien: de verhouding stijgt met het level.

---

## 3. Wat sims en gidsen zeggen: Agility gedeeld door Strength

De gewichten zijn GEMETEN per bron. De deling heb ik zelf gemaakt (AFGELEID).

### Per level

| Bron (datum) | Soort meting | Lvl 20 | Lvl 30 | Lvl 40 | Lvl 50 | Lvl 60 |
|---|---|---|---|---|---|---|
| SixtySim "Leveling Stats" Ret (5 nov 2026) | solo questen, mobs van gelijk level | **0.59** (0.46/0.78) | - | - | - | - |
| SixtySim "Leveling Stats" Enh (5 nov 2026) | solo questen | **0.30** (0.14/0.46) | - | - | - | - |
| Rabble's Ready Raiders Ret (sim 6 dec 2026) | 1 doel 3 levels hoger, 3 min | **0.62** | 0.70 | 0.85 | 0.79 | 0.77 |
| Rabble's Ready Raiders Enh (sim 11 dec 2026) | 1 doel 3 levels hoger, 3 min | **0.27** | 0.57 | 0.56 | 0.71 | 0.66 |

- Twee onafhankelijke bronnen zeggen op level 20 bijna hetzelfde:
  - Ret: 0.59 en 0.62.
  - Enh: 0.30 en 0.27.
- Rabble schrijft zelf dat er op 9 dec een nieuwe client kwam en dat de getallen opnieuw worden nagerekend. GEMETEN.
- SixtySim heeft alle levels 10-60. Ik kon alleen level 20 lezen: de pagina toont andere levels pas na een klik. Andere levels zijn dus NIET GEMETEN door mij.

### Alleen level 60

| Bron (datum) | Ret | Enh |
|---|---|---|
| wowhandbook, gewichten voor levelen, client 71346 (13 dec 2026) | 2.07/2.43 = 0.85 | 1.32/2.2 = 0.60 |
| Wowhead Ret (23 nov 2026), met raid-buffs | 1.9/2.4 = 0.79 | - |
| Swing Timer (13 dec 2026), raid | 1.85/2.40 = 0.77 (Shockadin 0.73) | 1.44/2.19 = 0.66 |
| SixtySim level 60 (13 dec 2026), baas | 1.19 (Strength = 1) | 1.62/2.20 = 0.74 |
| Naowh Forever (2 dec 2026), Strength = 1 | 1.15 | 1.0 |
| foreverdb Ret-sim (geen datum op de pagina) | 1.33/2.20 = 0.60 | - |
| Timesaver (8 en 12 dec 2026) | - | 1.3/2 = 0.65 |
| Conquestcapped (5 dec 2026) | - | Agility "iets meer dan 1 AP", dus ongeveer 0.5 of iets meer |

### Gidsen (rangorde, GEMETEN)

- Icy Veins Ret levelen (15 nov 2026): Agility staat onder Strength.
- Icy Veins Enh levelen (7 dec 2026): Agility staat onder Strength. "Iets beter zodra je Flurry hebt."
- Method Ret (9 nov 2026): Agility wordt niet gezocht.
- Method Enh (3 dec 2026): Crit = Agility, na Strength en Intellect.
- Wowhead Enh (6 dec 2026): Agility staat 9e.
- Al deze gidsen zetten Agility onder Strength. Met 0.6-0.7 blijft dat zo.

### Flurry (Enh)

- GEMETEN in DB2 1.60.1.71346:
  - Talent 602 staat in tab 263 "Enhancement" (TalentTab), op TierID 3.
  - Rang 1 is spell 16256. In SpellName heet die "Flurry".
- AFGELEID: met 5 punten per rij en 1 punt per level vanaf level 10 kun je Flurry vroegst rond level 25 nemen.
- De sprong voor Enh tussen level 20 (0.27) en level 30 (0.57) past bij de opmerking van Icy Veins over Flurry. AFGELEID.
- Waar de sprong precies valt tussen level 21 en 29 is NIET GEMETEN. Daarom de trap op 30: daar ligt een gemeten punt.

---

## 4. Waarom deze getallen (AFGELEID)

- **0.2 is overal te laag.** Het dichtstbij is Enh op level 20 (0.27-0.30). Bij Ret is 0.2 overal 3-4x te laag.
- **Ret hoger dan Enh.** Bij Ret maakt crit ook de seals, Judgement en Holy Strike sterker. Strength doet dat niet.
- **Enh trap (0.3 / 0.6):**
  - Onder 30 klopt dit met beide metingen op level 20.
  - Vanaf 30 ligt 0.6 binnen 0.1 van Rabble (0.56-0.71).
  - Het ligt ook binnen 0.1 van de meeste level-60-bronnen (0.60-0.74).
  - Naowh (1.0) is de uitschieter.
- **Ret één getal 0.7:**
  - Het grootste gat met de gemeten reeks is 0.15 (level 40: 0.85).
  - Een trap (0.6 / 0.8) verkleint dat gat maar weinig.
  - Daarom geen extra code voor Ret.
- **Onder level 20 heeft niemand iets gemeten (NIET GEMETEN).** Ik houd dezelfde getallen aan als op level 20.
- **Armor van Agility dubbel tellen?**
  - De DPS-sims tellen armor niet mee.
  - 2 armor x ARMOR 0.02 = 0.04 per punt Agility. Dat is te klein om iets te veranderen.
- **Bouwen:** dezelfde aanpak als de beer.
  - Twee Shaman-rijen, gekozen met `UnitLevel("player") >= 30` in `ns.ForeverStatDef`.
  - Dat moet voor de klasse-rij en voor tak 2.
  - Voor Ret is alleen het getal anders.

---

## 5. Wat ronde A fout had of miste

1. **A behandelde Ret en Enh hetzelfde.** Gemeten is Agility voor Ret op level 20 ongeveer 2x zoveel waard als voor Enh (0.59-0.62 tegen 0.27-0.30).
2. **A's formule (0.2 tot level 20, dan oplopend naar 0.7 op 60) is te laag.**
   - Op level 20 gemeten: 0.27-0.30 (Enh) en 0.59-0.62 (Ret).
   - Op level 30-40 geeft A's formule 0.33-0.45. Gemeten: Enh 0.56-0.57, Ret 0.70-0.85.
3. **A's ene getal 0.5 past bij geen van beide.**
   - Voor Ret is het te laag.
   - Voor Enh onder level 30 is het te hoog.
4. **A las Icy Veins, Method en Wowhead niet.** Die gidsen bevestigen de volgorde: Strength boven Agility.
5. **Goed bij A:** de crit-per-Agility-getallen en de band van de level-60-sims (0.60-0.86). Daar vallen wel een paar hogere bronnen buiten: SixtySim 60 (1.19), Naowh (1.15 en 1.0).

---

## 6. Bronnen

- foreverdb.net, crit-tabel (PlayerExpectedStat, build 1.60.1.71346), gelezen 13 dec 2026. Ret-sim: geen datum.
- StatRat, build 70205, 4 okt 2026.
- wowsims/forever v1.0.35, CritPerAgiMaxLevel.
- sixtysim.com/guides/paladin/leveling/stats/ en de Shaman-versie (engine 7fb69ed, 5 nov 2026).
- sixtysim.com/guides/paladin/retribution/stats/ (13 dec 2026). Enh level 60: 13 dec 2026.
- rabblesreadyraiders.com/forever/levelbis/retribution-paladin (sim 6 dec 2026).
- rabblesreadyraiders.com/forever/levelbis/enhancement-shaman (sim 11 dec 2026).
- wowhandbook.com, gewichten voor levelen, client 1.60.1.71346 (13 dec 2026).
- Wowhead Ret (23 nov 2026), Wowhead Enh (6 dec 2026).
- Swing Timer (13 dec 2026).
- Timesaver (8 en 12 dec 2026).
- Conquestcapped (5 dec 2026).
- naowh.gg/forever/stat-weights (2 dec 2026).
- Icy Veins Ret levelen (15 nov 2026), Icy Veins Enh levelen (7 dec 2026).
- Method Ret (9 nov 2026), Method Enh (3 dec 2026).
- DB2 1.60.1.71346 (cache van wago.tools): Talent.enUS.csv (rij 602), TalentTab.enUS.csv (263), SpellName.enUS.csv (16256).
- Code: `Modules/ForeverMainStats.lua`, regels 55-62, 83-92, 162, 178, 251-287. Alleen gelezen.
