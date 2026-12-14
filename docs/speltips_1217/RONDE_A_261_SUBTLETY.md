# Ronde A — speelkaart 261 Subtlety Rogue (12.1.7, interface 120107)

Datum: 14 dec 2026. Alleen gelezen en gemeten. Geen code of locales veranderd.
Kaarttekst: `Locales/enUS.lua` r.2317-2331. Instellingen: `Modules/PlayCards.lua` r.336-342.
DB2: `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\` (direct gelezen, niet via probe_job.txt).
Vergelijking met 12.1.5: `...\db2\12.1.5.70961\Spell.enUS.csv`.

Niet gelezen: de voorbeeldverslagen in `docs/` (RONDE_A_70_RET_PALADIN, RONDE_A/B_260_OUTLAW). Mijn opdrachtregel
verbiedt mij alles onder `MidnightHelper/docs/` te lezen. Dit verslag volgt dus alleen de vorm uit de opdracht.

## Bronnen (met datum)

| Bron | Datum | Patch | Hoe gelezen |
|---|---|---|---|
| Icy Veins, Subtlety rotation (Eleem) | Last Updated 30 nov 2026 ("reviewed for 12.1.7") | 12.1.7 | Exa web_fetch, 14 dec 2026 |
| Method, Playstyle and Rotation (Stealthi) | Last Updated 2 dec 2026 | 12.1.7 | Exa web_fetch, 14 dec 2026 |
| Method, overzichtspagina "What has changed" | 2 dec 2026 | 12.1.7 | Exa zoek-uittreksel |
| Wowhead, Rotation Guide (fuu1) | Updated 2026/10/16 | 12.1.5 (geen 12.1.7-update) | Exa web_fetch, 14 dec 2026 (pagina na ~19.700 tekens afgekapt) |
| Blizzard, 12.1.5 Content Update Notes | 13 okt 2026 | 12.1.5 | Exa zoek-uittreksel |
| Wowhead nieuws, class tuning | 23 okt 2026 (live 27 okt) | 12.1.5 hotfix | Exa zoek-uittreksel |
| DB2 Spell / SpellName / SpellEffect / TraitDefinition / SpecializationSpells / SpellActivationOverlay | build 12.1.7.71423 | 12.1.7 | CSV direct |

## Uitslag per sleutel

| Sleutel | Uitslag | Belangrijkste bron | Status |
|---|---|---|---|
| IDEA | OK | DB2 185313 | GEMETEN |
| S1 | OK | Icy Veins 30 nov, Method 2 dec, Wowhead 16 okt | GEMETEN |
| S2 | OK | Method 2 dec, Wowhead 16 okt, DB2 Stratagems | GEMETEN (de "5 zonder Stratagem" is AFGELEID) |
| S3 | OK | Icy Veins 30 nov (bijna woordelijk), Method, Wowhead | GEMETEN |
| S4 | OK | Method 2 dec, Wowhead 16 okt | GEMETEN |
| AOE | TWIJFEL (klein) | Method 2 dec, Wowhead 16 okt, Icy Veins 30 nov | GEMETEN |
| MISTAKE | OK | Wowhead 16 okt, Icy Veins 30 nov | GEMETEN |
| HERO1 | TWIJFEL | DB2 457058 + alle drie gidsen | GEMETEN |
| HERO2 | TWIJFEL (woordkeus) | DB2 441423 / SpellActivationOverlay, Method, Icy Veins | "lights up" NIET GEMETEN |
| W1 | TWIJFEL (klein) | DB2 185313/185422, Wowhead 16 okt | deels GEMETEN, "biggest" NIET GEMETEN |
| W2 | OK | DB2 185438, 470347; Wowhead 16 okt | GEMETEN ("far harder" NIET GEMETEN) |
| W3 | OK | DB2 426591, 1856, 343160 | GEMETEN |
| W4 | OK | DB2 53, 196912; Wowhead 16 okt; Icy Veins 30 nov | GEMETEN |
| WAOE | OK | DB2 197835, 319175, 280719 | GEMETEN ("in one press" AFGELEID) |
| TERMS | OK | DB2 193531, 394320, 196912, 196819 | GEMETEN |
| source-veld | FOUT (verouderd) | datums van de gidsen | GEMETEN |
| Quiz (S1-S4, AOE) | OK | PlayCards.lua r.644-761 + kaarttekst | AFGELEID (code gelezen, niet in het spel gedraaid) |

## Wat veranderde in 12.1.5 en 12.1.7

- **12.1.5** (live 13/14 okt 2026), GEMETEN in de Blizzard-notes van 13 okt:
  - Alle Shadow-schade-bonussen zijn rechtgezet. Ze stapelden soms dubbel (Secret Technique, Shadow Blades, Goremaw's Bite).
  - Alle schade van Subtlety +14%.
  - Shadow Blades kreeg nieuwe beelden.
- **Hotfix 27 okt 2026**, GEMETEN in Wowhead-nieuws van 23 okt:
  - Alle schade -8%.
  - Trickster: Fazed 5% (was 7%).
- **12.1.7**: Method (2 dec) zegt letterlijk: "There are zero changes to Subtlety rogue with the 12.1.7 patch". GEMETEN.
- **DB2-controle**, GEMETEN: de beschrijvingen van 13 kernspells zijn gelijk in 12.1.5.70961 en 12.1.7.71423.
  - Het gaat om 1856, 121471, 185313, 185438, 196819, 196912, 280719, 319175, 343160, 426591, 470347, 457058 en 441423.
  - Alleen de beschrijvingen zijn vergeleken, niet de getallen in SpellEffect.
- **Gevolg**, AFGELEID: niets in 12.1.5 of 12.1.7 verandert de knopvolgorde op de kaart. Het zijn schade-getallen en bugfixes.
  - Method zegt wel dat de bugfixes van 12.1.5 "changed what is recommended to play". Welke talenten dat zijn, heb ik niet nagelopen: NIET GEMETEN.
- **Wowhead** (16 okt) noemt Trickster de aanbevolen hero "in all situations". GEMETEN. De kaart behandelt beide gelijk; dat is prima.

## Details per sleutel

### IDEA — OK
"Strike from the shadows: {SPELL:185313} lets you use your stealth attacks in the middle of a fight."
- DB2 185313 Shadow Dance: "Allows the use of Stealth abilities, grants the combat benefits of Stealth ... Effect not broken from taking damage or attacking." GEMETEN.

### S1 — OK
"{SPELL:185313} when {SPELL:280719} is ready. Add {SPELL:121471} to it when that is ready too."
- Icy Veins (30 nov): Shadow Dance als Secret Technique klaar is of Shadow Blades actief is. Shadow Blades tijdens Dance. GEMETEN.
- Method (2 dec): "Cast Shadow Dance ... when Secret Technique is ready", "Cast Shadow Blades during Shadow Dance". GEMETEN.
- Wowhead (16 okt): "All cooldowns are aligned to Secret Technique", "Use Shadow Blades if you have Shadow Dance ready". GEMETEN.
- Hoeveel Combo Points je meeneemt, verschilt per hero. Dat staat in HERO1 en HERO2.
- Niet op de kaart, wel in de gidsen: houd 2 Dances klaar als Shadow Blades over 10 sec of minder terugkomt (Method + Icy Veins). GEMETEN. Dit is een verfijning, geen fout.

### S2 — OK
"In {SPELL:185313}: {SPELL:185438} to build. At 6 or more Combo Points (5 without the Stratagem talents): {SPELL:280719} first, then {SPELL:196819}."
- Method: "When you play with the Deeper Stratagem and Secret Stratagem talents, you will finish at 6 or more combo points". In Dance: "Secret Technique over Coup de Grace over Eviscerate". GEMETEN.
- Wowhead: in Dance "Finishing Moves when on 6 or more Combo Points", eerst Secret Technique, dan Eviscerate (Trickster). GEMETEN.
- DB2: Deeper Stratagem 193531 en Secret Stratagem 394320 geven elk +1 maximum. GEMETEN. Zonder beide is het maximum dus 5, en "5 without" klopt. AFGELEID.
- De Deathstalker-uitzondering (Darkest Night vóór Secret Technique) staat in HERO1. OK.

### S3 — OK
"{SPELL:426591} whenever ready, right before your other cooldowns. {SPELL:1856} outside {SPELL:185313} with few Combo Points, then {SPELL:185438}."
- Icy Veins zegt bijna woordelijk: "Goremaw's Bite whenever ready, right before your other cooldowns". En: Vanish buiten Shadow Dance, gevolgd door Shadowstrike. GEMETEN.
- Method: "Cast Goremaw's Bite on cooldown", "Cast Vanish outside of Shadow Dance and at low combo points followed by a Shadowstrike". GEMETEN.
- Wowhead: "Use Goremaw's Bite on cooldown before Shadow Dance", "Use Vanish on cooldown with low Combo Points". GEMETEN.

### S4 — OK
"Outside {SPELL:185313}: {SPELL:53} to build, {SPELL:196819} at 6 or more Combo Points (5 without the Stratagem talents)."
- Method: "Outside of Shadow Dance use Backstab", "finishers with 6 or more combo points". GEMETEN.
- Wowhead: buiten Dance Eviscerate bij 6 of meer, anders Backstab. GEMETEN.
- Let op: het talent Gloomblade (200758) vervangt Backstab. GEMETEN in DB2. Geen van de drie gidsen noemt Gloomblade in de volgorde, dus de kaart is OK. AFGELEID.

### AOE — TWIJFEL (klein)
Nu: "{SPELL:197835} instead of {SPELL:53} and {SPELL:185438}, {SPELL:319175} instead of {SPELL:196819}. {SPELL:280719} stays first."
- Het basisdeel klopt.
  - Method: Shuriken Storm bij 2 of meer doelen, ook in Dance. Black Powder bij 2 of meer. "Always prioritise Secret Technique over Coup de Grace over Black Powder". GEMETEN.
  - Wowhead AoE: in Dance eerst Secret Technique, dan Eviscerate met Darkest Night of Coup de Grace, dan Black Powder. GEMETEN.
  - Icy Veins AoE: hetzelfde. GEMETEN.
- De twijfel: "Black Powder instead of Eviscerate" klinkt als "nooit meer Eviscerate". Alle drie de gidsen houden Eviscerate juist wél voor Darkest Night en Coup de Grace, ook in AoE.
  - Method zegt dat letterlijk: "always consume Coup de Grace (as Trickster) with an Eviscerate whenever its ready". GEMETEN.
- Voorstel:
  > {SPELL:197835} instead of {SPELL:53} and {SPELL:185438}. {SPELL:319175} instead of {SPELL:196819}, but Darkest Night and Coup de Grace still go on {SPELL:196819}. {SPELL:280719} stays first.
- Quiz na het voorstel: het antwoord 197835 staat 1 keer in de stap. 196819 staat er 2 keer in, maar dat is een ander spell dan het antwoord, dus dat mag. Darkest Night en Coup de Grace staan als gewone woorden, maar zijn niet het antwoord. AFGELEID OK.

### MISTAKE — OK
"Using {SPELL:185313} while {SPELL:280719} is not ready. Exceptions: the second one during {SPELL:121471}, and as Deathstalker when Darkest Night is lit."
- Wowhead: "a second instance of Shadow Dance is typically used right after the first ended (the second cast won't have Secret Technique ready)". GEMETEN.
- Wowhead Deathstalker: "Use Shadow Dance with low Combo Points when Darkest Night is up or Secret Technique is ready". GEMETEN.
- Icy Veins: Dance als Secret Technique klaar is óf Shadow Blades actief is. GEMETEN.
- "Lit": Darkest Night (buff 457280) heeft een rij in SpellActivationOverlay (rij 4618, alleen knop-glow, geen schermplaatje). GEMETEN.
  - Dat die glow op de Eviscerate-knop zit, is AFGELEID uit het class-masker.

### HERO1 — TWIJFEL
Nu: "Deathstalker: open with {SPELL:185438} to put your mark on, and enter {SPELL:185313} with few Combo Points. When Darkest Night lights up, your next {SPELL:196819} at 5 or more points comes first."
- Klopt:
  - Openen met Shadowstrike voor Deathstalker's Mark. DB2 457052 ("Shadowstrike applies ... Deathstalker's Mark") en Icy Veins. GEMETEN.
  - Dance met weinig Combo Points. Method: "For Deathstalker ... you wanna start at low combo points". Wowhead: "Use Shadow Dance with low Combo Points". GEMETEN. Icy Veins staat ook vol-CP toe in sommige gevallen; dat is een uitzondering.
- Twijfel 1: "5 or more points". DB2 457058 zegt "Eviscerate cast with 5 or more combo points" (GEMETEN). Dat is alleen de ondergrens van het effect. Alle drie de gidsen gebruiken Darkest Night bij **6 of meer** (GEMETEN):
  - Icy Veins: "Eviscerate at 6 or more combo points when Darkest Night is active".
  - Wowhead: Darkest Night staat in de lijst "Finishing Moves when on 6 or more Combo Points".
  - Method: alle finishers bij 6 of meer.
  - Een speler met 7 maximum die op 5 drukt, verspilt het buffje. AFGELEID.
- Twijfel 2: "comes first". Op één doel klopt dat: Darkest Night vóór Secret Technique (Wowhead, Icy Veins). In AoE gaat Secret Technique eerst (Wowhead AoE, Icy Veins AoE). GEMETEN.
- Voorstel:
  > Deathstalker: open with {SPELL:185438} to put your mark on, and enter {SPELL:185313} with few Combo Points. When Darkest Night lights up, spend it on {SPELL:196819} at 6 or more points. On one target it even goes before {SPELL:280719}.

### HERO2 — TWIJFEL (woordkeus)
Nu: "Trickster: enter {SPELL:185313} with full Combo Points. When Coup de Grace lights up, press {SPELL:196819} for it."
- Klopt:
  - Vol de Dance in. Icy Veins: Trickster met 7 CP. Method en Wowhead: 6 of meer. GEMETEN.
  - Coup de Grace gaat via Eviscerate. DB2 441423: "your next Eviscerate will be performed as a Coup de Grace". GEMETEN.
- Twijfel 1: "lights up" is NIET GEMETEN.
  - In SpellActivationOverlay staat geen rij voor 441423, 441776, 441786, 462127, 462128, 450743 of 450749. De positieve controle (457280 Darkest Night) gaf in hetzelfde bestand wel een treffer.
  - De buff 441786 ("Building to a Coup de Grace") is in SpellEffect een gewone dummy-aura met stapels. Ik vond daar geen knop-vervanging.
  - Of de knop oplicht of van vorm wisselt, weet ik dus niet. Laat Rob dit in het spel kijken, of kies woorden die er niet van afhangen.
- Twijfel 2: de plek in de volgorde ontbreekt. Method: "Secret Technique over Coup de Grace over Eviscerate". Icy Veins: Secret Technique (6) vóór Coup de Grace (7) vóór gewone Eviscerate (8). GEMETEN.
- Extra (GEMETEN, Wowhead 16 okt): "Coup de Grace is still buggy and causes an 1.2 second global cooldown". Niet nodig op de kaart.
- Voorstel:
  > Trickster: enter {SPELL:185313} with full Combo Points. After a few Unseen Blade hits, your next {SPELL:196819} becomes a Coup de Grace. Use it right after {SPELL:280719}.

### W1 — TWIJFEL (klein)
Nu: "{SPELL:185313} is a short window in which you can use your stealth attacks and your hits do more damage. {SPELL:280719} is your biggest finisher, so you save it for that window. {SPELL:121471} doubles the Combo Points you build and adds Shadow damage to every hit, so it makes the window even stronger."
- "Your hits do more damage": de Shadow Dance-buff 185422 heeft basis 0% schade (GEMETEN). De extra schade komt van de stealth-voordelen en van talenten:
  - Shadowstrike doet extra schade uit stealth (245623). GEMETEN.
  - Shuriken Storm Rank 2 (1279401) doet extra schade in stealth. GEMETEN.
  - Talenten zoals Dark Shadow. GEMETEN dat het talent bestaat.
  - De zin klopt dus in de praktijk. AFGELEID.
- Shadow Blades: "deal $s1% additional damage as Shadow ... generate double combo points". GEMETEN. OK.
- Twijfel 1: "your biggest finisher" is NIET GEMETEN. Ik heb geen schadegetallen naast elkaar gezet.
- Twijfel 2: "you save it for that window". Wowhead (16 okt) zegt eerder het omgekeerde: "The optimal use of Secret Technique is as soon as possible ... You still want to cast it if Shadow Dance is on cooldown ... You ideally hold your Shadow Dance casts for it." GEMETEN. Je wacht dus met Dance op Secret Technique, niet lang met Secret Technique op Dance.
- Voorstel:
  > {SPELL:185313} is a short window in which you can use your stealth attacks and your hits do more damage. {SPELL:280719} is a big finisher with a short cooldown, so you start the window when it is ready. {SPELL:121471} doubles the Combo Points you build and adds Shadow damage to every hit, so it makes the window even stronger.
  - Of de cooldown van Secret Technique "short" is: Icy Veins noemt 25 sec, korter door Haste. GEMETEN. "short" is AFGELEID.

### W2 — OK
- Shadowstrike geeft 2 Combo Points: DB2 SpellEffect Energize, basis 2, misc 4 (combo points). GEMETEN.
- Shadow clones: DB2 280719 "You and your shadow clones each perform a piercing attack". GEMETEN.
- Supercharger:
  - DB2 470347: "Shadow Dance supercharges $m1 combo point ... function as if they spent $m2 additional". GEMETEN.
  - Wowhead: "Supercharger (first 2 finishers in Dance)". GEMETEN.
  - "The first finishers" klopt dus.
- "Hits far harder than Backstab" is NIET GEMETEN, want de schade staat als formule in DB2. Method noemt Shadowstrike "big hitting builder damage" (GEMETEN), dus de richting klopt.

### W3 — OK
- Goremaw's Bite 426591 (gelijk in 12.1.5 en 12.1.7): "$1309274s2% of all damage from Finishing Moves is repeated as Shadow". 1309274 basis 20. GEMETEN.
  - "For a while" is AFGELEID: 1309274 is een aura. De duur heb ik niet uitgelezen.
- Vanish 1856: stealth in combat. GEMETEN.
- Premeditation 343160: "After entering Stealth, your next combo point generating ability generates full combo points." GEMETEN.
- "Do it with few": alle drie de gidsen zeggen "Vanish at low combo points". GEMETEN.

### W4 — OK
- Backstab 53: "Damage increased by $s4% when you are behind your target". GEMETEN. "Hits harder from behind" klopt.
- Weinig Energy buiten Dance is normaal:
  - Wowhead: "it's completely normal to feel resource-starved". GEMETEN.
  - Icy Veins: buiten Dance niet genoeg Energy voor elke global. GEMETEN.
- Shadow Techniques 196912: auto attacks slaan Combo Points op. GEMETEN.
  - Wowhead: "this makes staying within auto attack range essential". GEMETEN. "Stay close and keep hitting" klopt.

### WAOE — OK
- Shuriken Storm 197835: "all enemies within ... yards". SpellEffect index 1 heeft basis 1. GEMETEN.
  - Dat die waarde de "$s2 combo points per target hit" is, is AFGELEID uit de volgorde van de kolommen. Dus 1 punt per doel.
- "In a group your points fill in one press": waar bij 5+ doelen (7+ met beide Stratagems), of met Shadow Blades / Shadow Techniques. AFGELEID. Voor een spelerskaart prima.
- Black Powder 319175: "at all nearby enemies". GEMETEN.
- Secret Technique: "all enemies near your target". GEMETEN. Wowhead: soft cap 5 doelen. GEMETEN, niet nodig op de kaart.

### TERMS — OK
- Finishers "hit harder per point": de tabellen per punt in DB2 196819, 280719 en 319175. GEMETEN.
- "You hold 5, or 7 with talents": Deeper Stratagem 193531 en Secret Stratagem 394320 geven elk +1 maximum. GEMETEN.
- Shadow Techniques 196912: "store $m1 combo point ... Attacks that generate combo points can expend those stored". GEMETEN.

## source-veld — FOUT (verouderd)

Nu (`Modules/PlayCards.lua` r.338-339): `source = "Wowhead 24 Aug · Method 19 Aug · Icy Veins 10 Aug 2026"`, `checked = "2026-10-11"`.

GEMETEN: alle drie de gidsen zijn sindsdien bijgewerkt.
- Icy Veins: 30 nov 2026 (12.1.7).
- Method: 2 dec 2026 (12.1.7).
- Wowhead: 16 okt 2026 (12.1.5, nog geen 12.1.7-update).

Voorstel. De volgorde is dezelfde als bij de andere kaarten in PlayCards.lua: Icy Veins, Method, Wowhead.
Dat staat bijvoorbeeld op r.69, 83 en 95. GEMETEN met grep, 14 dec.
```
source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 16 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },
```
Of `stampOnly` blijft, beslist de bouwchat. Bij een nieuwe inhoudscheck lijkt die niet meer nodig. AFGELEID.

## Quiz-controle (PlayCards.lua r.644-761)

`quizAnswer = { [1] = 185313, [2] = 185438, [3] = 426591, AOE = 197835 }`. S4 heeft geen vast antwoord, dus het laatste {SPELL} telt.

| Stap | Antwoord | Hoe vaak in de stap | Losse naam van het antwoord als gewoon woord? | Uitslag |
|---|---|---|---|---|
| S1 | 185313 Shadow Dance | 1x | nee | OK |
| S2 | 185438 Shadowstrike | 1x | nee | OK |
| S3 | 426591 Goremaw's Bite | 1x | nee | OK |
| S4 | 196819 Eviscerate (laatste) | 1x | nee | OK |
| AOE | 197835 Shuriken Storm | 1x | nee | OK |
| AOE (met voorstel) | 197835 | 1x | nee (196819 staat 2x, maar dat is niet het antwoord) | OK |

- 185313 staat in S1-S4 en AOE. Dat mag: het is alleen in S1 het antwoord, en daar staat het 1 keer.
- Foute keuzes komen uit andere stappen. Elke stap heeft genoeg andere spells (53, 121471, 196819, 280719, 1856, 197835, 319175). AFGELEID.
- Status: AFGELEID uit het lezen van de code en de tekst. Niet in het spel gedraaid.

## Spell-ID's die in de voorstellen staan (DB2 SpellName 12.1.7.71423, GEMETEN)

53 Backstab · 185313 Shadow Dance · 185438 Shadowstrike · 196819 Eviscerate · 197835 Shuriken Storm ·
280719 Secret Technique · 319175 Black Powder · 121471 Shadow Blades.
In de voorstellen staan geen nieuwe ID's. Darkest Night, Coup de Grace en Unseen Blade staan bewust als gewoon woord: het zijn procs of talentnamen, geen knop die je zelf indrukt.

## Niet gemeten

- Of Coup de Grace de knop laat oplichten of van vorm laat wisselen. Hiervoor moet Rob in het spel kijken als Trickster.
- Schadegetallen: "biggest finisher" en "far harder than Backstab".
- Welke talentkeuzes 12.1.5 veranderde (Method noemt dit, zonder details in mijn uittreksel).
- Het Wowhead-deel na "Advanced Tips" (de pagina was afgekapt).
- SpellEffect-getallen tussen 12.1.5 en 12.1.7 (ik vergeleek alleen beschrijvingen).
