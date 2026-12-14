# Ronde B - speelkaart 1480, Devourer Demon Hunter (12.1.7)

Gemaakt: 14 dec 2026. Ronde B (Opus), onafhankelijk van ronde A.
Ik heb alleen gelezen en gemeten. Geen code of locales aangepast.

## Bronnen die ik zelf heb gezien

| Bron | Datum | Wat ik eruit haal |
|---|---|---|
| DB2-cache build 12.1.7.71423 (SpellName, SpellEffect, SpellAuraOptions, Trait-tabellen) | 14 dec 2026 gelezen | Namen, tooltips, getallen |
| Method Playstyle (Nintern) | 2 dec 2026, 12.1.7 | Prioriteit per hero-pad, enkel doel en AoE |
| Method Talents (Nintern) | 2 dec 2026, 12.1.7 | Keuze tussen de hero-paden |
| Icy Veins Rotation | 30 nov 2026 | Souls, Moment of Craving, max 10 souls op de grond |
| Icy Veins Talents | 30 nov 2026 | Keuze per inhoud, ook Delves |
| Wowhead Talent Builds (VooDooSaurus) | 26 nov 2026 | Keuze per inhoud, ook Delves |
| Wowhead Rotation (VooDooSaurus) | 22 okt 2026 | Reap-gebruik, "4+ souls (10 for Eradicate)" |
| Wowhead Abilities | 13 okt 2026 | "up to 10 total" met Moment of Craving |

Niet gebruikt: Archon M+ (Murder Row). Daar staat "Fel-Scarred (89%)" voor een Devourer. Dat label klopt niet, dus die cijfers vertrouw ik niet.

## Hoofdvraag: hoeveel souls pakt Eradicate?

**Antwoord: 4 zonder Moment of Craving, tot 10 met Moment of Craving.**

- GEMETEN (DB2 12.1.7.71423): de tooltips van Reap (1226019), Cull (1245453) en Eradicate (1225826) zeggen alle drie "gathers up to $1227619s2 nearby souls". In Shattered Souls (1227619) is effect 2 = **4**.
- GEMETEN (DB2): Moment of Craving (1238488): "After fully channeling Void Ray, the cooldown of Reap is reset and your next Reap will collect up to $1238495s1 additional Soul Fragments." In 1238495 is s1 = **6**. Dus 4 + 6 = **10**.
- GEMETEN (Wowhead Abilities, 13 okt 2026): "next Reap can collect 6 additional Soul Fragments, up to 10 total".
- GEMETEN (Icy Veins Rotation, 30 nov 2026): "allows your next Reap following a fully channelled Void Ray to consume up to 10 Souls" en "You can only have a maximum of 10 Souls on the ground at a time."
- AFGELEID: Eradicate en Moment of Craving starten allebei door een volle Void Ray. De extra 6 souls gelden dus voor die Eradicate. De gidsen zeggen hetzelfde ("Eradicate at 10 souls": Wowhead 22 okt, Method 2 dec, Icy Veins 30 nov).
- GEMETEN (Wowhead Talent Builds, 26 nov 2026): elke build met Eradicate heeft ook Moment of Craving. Daarom klopt "about 10 souls" voor bijna iedereen die Eradicate heeft.

Andere metingen (DB2): Eradicate is een kegel van 25 yd (s2 = 25). De schade wordt minder boven 5 doelen. Het talent Eradicate (1226033) zegt: "Fully channeling Void Ray upgrades your Reap to Eradicate."

## Per punt

### Punt 1 - AOE (quizstap). Eens met A: de huidige regel is fout.

- Fout 1: het losse woord "Eradicate" staat in de stap. Dat is de naam van het antwoord (1225826). Dat mag niet. GEMETEN (de quizregel).
- Fout 2: "Skip plain Reap" is te streng. Icy Veins (30 nov) en Method (2 dec, Void-Scarred AoE) houden "Reap at 4+ souls" als lage stap. Wowhead (22 okt) zegt wel dat Void-Scarred in AoE Reap bijna nooit gebruikt, omdat hij souls van Eradicate afpakt. GEMETEN.
- Het talent heet ook "Eradicate". Je kunt het talent dus niet bij naam noemen. Daarom: "a talent".

**Definitieve regel:**

`{SPELL:1226019} at 4+ souls, unless you are saving souls for its big version. After a full {SPELL:473728}, a talent turns it into {SPELL:1225826}: use that with about 10 souls around.`

Quizcheck: volgorde 1226019, 473728, 1225826. Laatste = 1225826 (geen override voor AOE). Geen spell dubbel. Geen los "Eradicate". OK.

### Punt 2 - HERO1 (Void-Scarred). Eens met A.

- Er mist een spatie na "season):". GEMETEN (enUS.lua).
- "guides pick Annihilator this season" klopt niet voor iedereen:
  - Icy Veins Talents (30 nov): Void-Scarred is de aanbevolen keuze voor **Delves**. GEMETEN.
  - Wowhead Talent Builds (26 nov): "whereas Void-Scarred wins in Delves". Ook "can perform the highest possible damage on multiple fights in the raid, but is riskier and has a lower floor". GEMETEN.
  - Method Talents (2 dec): Void-Scarred "will not be recommended due to their severe weakness to interruption". Wel "a higher ceiling". GEMETEN.
- Voor MH tellen Delves zwaar. Dus een neutrale zin: sterkst als je het goed speelt, en de keuze voor Delves.
- De mechaniek in de rest van de zin klopt. "Each Star makes Predator's Wake ready again": Method Talents (2 dec) "casts of Collapsing Star now reset the cooldown of Predator's Wake". GEMETEN.

**Definitieve regel:**

`Void-Scarred (highest damage if played cleanly, and the top pick for Delves): {SPELL:1245412}, then {SPELL:1246167}, right before {SPELL:1217605}. As a demon, use {SPELL:1245483} and {SPELL:1259431} before every {SPELL:1221150}: each Star makes {SPELL:1259431} ready again. Then {SPELL:1245470} takes the place of {SPELL:1245483}: press it too.`

(HERO is geen quizstap. Dubbele spells mogen hier.)

### Punt 3 - HERO2 (Annihilator). Eens met A.

- "best this season" is te stellig. Icy Veins (30 nov) en Wowhead (26 nov) zetten Void-Scarred bovenaan voor Delves en voor veel raidgevechten. GEMETEN.
- Wat wel klopt: veiliger en simpeler, en de keuze voor Mythic+.
  - Method Talents (2 dec): "safer than Void-Scarred since it doesn't have forced movement" en "For the majority of players, Annihilator will perform a noticeable margin better". GEMETEN.
  - Wowhead Talent Builds (26 nov): "simpler rotational execution" en "In Mythic +, Annihilator remains comfortably ahead". GEMETEN.
- "On both hero paths" moet weg. Void-Scarred drukt eerst Pierce the Veil en Predator's Wake vóór elke Star (zie HERO1). AFGELEID.
- "at 3 Voidfall stacks, Reap right away": DB2 Voidfall 1256301 heeft max 3 stacks. Voidfall 1253304: "Upon reaching $1256301u stacks of Voidfall, Reap consumes a stack to ... call down a meteor". GEMETEN.
- Kleine noot: Method (2 dec) zegt in de vorm: Star bij 35+ souls, anders eerst Void Ray. "whenever it lights up" is dus iets ruimer. Voor een simpele kaart vind ik het goed genoeg. AFGELEID.

**Definitieve regel:**

`Annihilator (safer and simpler, and the top pick for Mythic+): at 3 Voidfall stacks, {SPELL:1226019} right away. As a demon, cast {SPELL:1221150} whenever it lights up.`

### Punt 4 - WAOE (uitleg). Deels oneens met A.

- A vond "up to 10 souls" twijfelachtig. Het klopt wél, maar **alleen met Moment of Craving**. Zonder dat talent pakt Eradicate er 4. Zie de hoofdvraag. GEMETEN.
- "Plain Reap would eat the souls you are saving up" klopt (Wowhead 22 okt: "robs souls from Eradicate"). GEMETEN.
- Kegel van 25 yd: DB2 1225826 s2 = 25. GEMETEN.
- WAOE is geen quizstap. Het woord "Eradicate" en dubbele spells mogen hier.

**Definitieve regel:**

`Plain {SPELL:1226019} grabs up to 4 souls, so it can eat the souls you are saving. With the Eradicate talent, a full {SPELL:473728} turns your next {SPELL:1226019} into {SPELL:1225826}, a 25-yard cone that hits many enemies. {SPELL:1238488} lets it pull in up to 10 souls (also the most that can lie on the ground), so let them pile up for it.`

### Punt 5 - S4 en W4 (Soul Immolation). Eens met A.

- Alle drie de gidsen gebruiken Soul Immolation ook als de vorm eindigt:
  - Method Playstyle (2 dec): "Soul Immolation as you're exiting". GEMETEN.
  - Wowhead Rotation (22 okt): "as you drop out of Void Metamorphosis". GEMETEN.
  - Icy Veins Rotation (30 nov): "Soul Immolation as you drop out". GEMETEN.
- Wat hij geeft: Method Talents (2 dec): "generates 3 Soul fragments, 30 Fury and heals you for 24% of your maximum health over 5 seconds". GEMETEN. De huidige "souls, Fury and a heal" klopt dus.

**Definitieve regel S4:**

`{SPELL:1241937} when it is not running, outside demon form or just as it ends: it gives souls, Fury and a heal.`

Quizcheck: één token, 1241937. Geen override voor stap 4, dus het antwoord is 1241937. De naam "Soul Immolation" staat niet los in de zin. OK.

**Definitieve regel W4:**

`{SPELL:1241937} sets your soul on fire for a few seconds: it heals you, gives Fury and breaks souls loose while you keep casting. In demon form your time is better spent on {SPELL:1217610}, so use it outside the form, or just as the form ends.`

### Punt 6 - S3 (Void Ray). Laten staan.

- "100 Fury" en "As a demon it costs nothing": Method Talents (2 dec): "usable at 100 Fury outside Void Metamorphosis... doesn't have a Fury cost inside Void Metamorphosis, but receives a short cooldown". GEMETEN.
- Noot: Method zet Void Ray in de vorm bij Annihilator onder de Star als je 35+ souls hebt. Dat hoort bij HERO2, niet bij S3. Geen wijziging nodig. AFGELEID.

### Andere regels

- S1, S2, S5, IDEA, W1, W2, W3, W5, TERMS, MISTAKE: geen fout gevonden. Niet aanpassen.
- Kleine extra (niet verplicht): MISTAKE kan ook zeggen dat een afgebroken Void Ray bij Annihilator de Voidfall-stack mist. Method Talents (2 dec): "fully channeling Void Ray guarantees a stack". GEMETEN. Ik stel dit niet voor als fix, alleen als idee.

## PlayCards.lua [1480]

- `source = "Method 2 Dec · Icy Veins 30 Nov · Wowhead 26 Nov 2026"`
- `why.checked = "2026-12-14"`
- `quizAnswer = { [2] = 1226019, [5] = 473662 }` blijft. AOE heeft geen override nodig: het laatste token is 1225826.

## Wat ik niet heb gemeten

- Niets in de game-client zelf getest. De tooltips komen uit de DB2-cache, niet uit het spel.
- Of de vertalingen (de/fr/es/pt/it/nl) dezelfde fouten hebben, heb ik niet bekeken.
