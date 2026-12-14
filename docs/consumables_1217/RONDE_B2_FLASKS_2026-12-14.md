# Ronde B2: flasks en potions tegen 12.1.7 (14 dec 2026)

Opdracht: ronde B2 uit `SAMENVATTING_RONDE_A.md`. Het gaat om vijf punten: drie bekende flask- en potion-keuzes,
de mana potion bij Resto Druid en Liquid Luster in de alternates.
Ik heb alleen gelezen en niets gewijzigd. Geen `_probe.py` en geen shell. Het web heb ik gelezen via Exa
`web_fetch_exa` en WebFetch (alleen voor de Wowhead-tooltip-JSON).
Uit `docs/` las ik alleen wat de opdracht noemde: `SAMENVATTING_RONDE_A.md`, `ITEMNAMEN.md` en de ronde-A-verslagen
in deze map, die laatste alleen voor de URL's. Het oordeel van ronde A heb ik niet overgenomen. Ik heb alles zelf
opnieuw gelezen.

Legenda: **GEMETEN** = zelf gezien in een bron met URL en datum (gelezen op 14 dec 2026). **AFGELEID** = mijn eigen
redenering.

## Bronnen (allemaal GEMETEN, 14 dec 2026)

| Bron | URL-patroon | Datum en patch op de pagina |
|---|---|---|
| Icy Veins (IV) | `https://www.icy-veins.com/wow/<spec>-<class>-pve-<dps/tank/healing>-gems-enchants-consumables` | Alle pagina's hieronder: "Last Updated: Nov 30, 2026" en "30 Nov. 2026: Reviewed for Patch 12.1.7" |
| Method.gg | `https://www.method.gg/guides/<spec>-<class>/stats-races-and-consumables` | Alle pagina's hieronder: "Patch 12.1.7". De datum en de auteur staan per spec in de tabellen |
| Noxxic | `https://www.noxxic.com/wow/guide/<spec>-<class>/consumables-food-flasks-potions-oils-stones` | Unholy en Prot Pal: "Updated Dec 9, 2026". Outlaw: "Updated Nov 30, 2026". Alle drie: "updated for Patch 12.1.7" |
| Wowhead-guide | `https://www.wowhead.com/guide/classes/<class>/<spec>/enchants-gems-pve-<dps/tank>` | Prot Pal en Outlaw: "Updated: 2026/10/13". Dat is **vóór** 12.1.7, dus het weegt minder. Unholy: Exa gaf alleen de titel en geen inhoud. Dat bewijst niets |
| Wowhead-tooltip-JSON | `https://nether.wowhead.com/tooltip/item/<id>` | Live data. WebFetch geeft een samenvatting, niet de letterlijke tekst |

Noxxic zegt zelf (GEMETEN): *"No consumable here was simmed on its own. Each option's gain is its stats times the
stat weights … What a potion is worth to you also depends on how it lines up with your cooldowns, which a weight
can't see."* Noxxic is dus een rekensom en geen sim. Bij Prot Pal staat er ook: *"For a tank that's a ranking by
damage alone: what keeps you alive is a separate choice these weights don't measure."*

Op alle drie de Noxxic-pagina's die ik las, staat Potion of Recklessness bovenaan bij de potions (GEMETEN). Liquid
Luster staat er niet in. Noxxic noemt alleen Recklessness, Draught of Rampant Abandon, Light's Potential en Potion
of Zealotry (GEMETEN).
AFGELEID: dat Noxxic Recklessness bovenaan zet, zegt dus weinig over één spec in het bijzonder. En dat Liquid
Luster ontbreekt, bewijst niets.

### Wat de flasks en potions doen (Wowhead-tooltip, GEMETEN 14 dec, samenvatting van WebFetch)

| id | naam | effect |
|---|---|---|
| 241326 | Flask of the Shattered Sun | Critical Strike +165, 1 uur, blijft na doodgaan (rank 1, ilvl 295) |
| 241322 | Flask of the Magisters | Mastery +165, 1 uur, idem |
| 241324 | Flask of the Blood Knights | Haste +165, 1 uur, idem |
| 241288 | Potion of Recklessness | Je hoogste secondary stat +1725 en je laagste −232, 30 s (spell 1236994) |
| 241309 | Light's Potential | Primary stat +593, 30 s (spell 1236616) |
| 271887 | Liquid Luster | 30 s lang krijg je elke 6 s een stack Lustrous Gleam, tot 5 stacks. Dat is Versatility. Spells 1295132 en 1295147. Het getal "420" stond in de samenvatting, maar of dat per stack of in totaal is, weet ik niet. **Niet gebruiken als cijfer** |

De namen bij de id's komen uit `ITEMNAMEN.md` (GEMETEN, build 12.1.7.71423).

AFGELEID: Recklessness verhoogt je *hoogste* secondary stat. Dat is niet altijd de stat die je spec het meest helpt.
IV Arms en IV Fury noemen precies dit risico (zie punt 5).

---

## Punt 1. Unholy DK flask: wij Magisters (241322), IV Shattered Sun (241326)

Onze data (GEMETEN, `Modules/ConsumablesWowheadData.lua` r.94-98):
- best `{ 241322 }`
- alternates `{ 241326, 241324, 241320 }`
- noteKey `CONS_NOTE_01`. In het Engels is dat: *"The listed flask is the guide default for this spec. The four
  secondary-stat flasks are close, so sim your character if your stats differ."* (`Locales/ConsumablesNotes.lua`
  r.19)

| Bron | Datum, patch | Keuze (GEMETEN) |
|---|---|---|
| IV, Taeznak | 30 nov, 12.1.7 | *"Use Flask of the Shattered Sun as your go-to choice … If you have lots of Mastery and not much Crit, Shattered Sun is likely best. If you have lots of Crit and not much Mastery, Magisters is better. You need to simulate yourself…"* |
| Method.gg, Taeznak | 2 dec, 12.1.7 | Flask of the Magisters. *"Flasks are a bit more flexible in Season 2, and will vary based on gear. Make sure you sim your own character…"* Stat-volgorde op dezelfde pagina: Crit > Mastery => Haste > Vers |
| Noxxic | 9 dec, 12.1.7 | Shattered Sun +3.46%, Blood Knights +2.65%, **Magisters +2.41%**, Thalassian Resistance +2.30% |
| Wowhead-guide | - | Geen inhoud gekregen. Dat bewijst niets |

Correctie op ronde A (GEMETEN): Method Unholy staat **wel** op 12.1.7 (2 dec), niet op 12.1.5.

Weging (AFGELEID):
- Twee van de drie 12.1.7-bronnen zetten Shattered Sun bovenaan: IV noemt hem "go-to", Noxxic zet hem op 1 en
  Magisters pas op 3.
- Method kiest Magisters. Maar Method zet op dezelfde pagina Crit als hoogste stat. De Crit-flask is Shattered Sun.
  Dat past dus eerder bij Shattered Sun.
- Het is dezelfde auteur (Taeznak), twee dagen na elkaar. Hij zegt allebei keren "sim". Het hangt dus echt af van de
  gear.
- Onze notitie zegt "the guide default". De grootste en nieuwste volledige gids (IV) heeft nu Shattered Sun als
  default.

**Advies: om naar Shattered Sun (241326).** Zet Magisters (241322) vooraan in de alternates. Bijvoorbeeld:
best `{ 241326 }`, alternates `{ 241322, 241324, 241320 }`.
Zekerheid: zwak tot middel. Het is geen harde fout. De note zegt al "sim", en beide flasks staan in de lijst. Wil Rob
het laten staan, dan kan dat ook. Dan klopt alleen "guide default" nog maar voor één van de drie bronnen.

## Punt 2. Prot Paladin flask: wij Blood Knights (241324), IV Shattered Sun (241326)

Onze data (GEMETEN, r.912-916):
- best `{ 241324 }`
- alternates `{ 241326, 241320 }`
- noteKey `CONS_NOTE_13`: *"Use the listed flask as the default tank choice; swap to Versatility when you want a
  safer defensive fallback."*

| Bron | Datum, patch | Keuze (GEMETEN) |
|---|---|---|
| IV, Panthea | 30 nov, 12.1.7 | *"Use Flask of the Shattered Sun as a general-use flask in all content types."* |
| Method.gg, Tactyks | 2 dec, 12.1.7 | Flask of the Blood Knights |
| Noxxic | 9 dec, 12.1.7 | Shattered Sun +2.66%, Magisters +2.64%, Thalassian Resistance +2.53%, Blood Knights +2.43%. Dit gaat **alleen over damage**, zegt Noxxic zelf |
| Wowhead-guide, Pumps | 13 okt (vóór 12.1.7) | *"The best Flask for Protection Paladin is Flask of the Blood Knights."* *"While Haste is generally recommended as the safest option…"* |

Weging (AFGELEID):
- 12.1.7-bronnen: IV en Noxxic zeggen Shattered Sun, Method zegt Blood Knights.
- Het Noxxic-verschil is heel klein (0,23%) en telt alleen damage. Voor een tank is dat een zwak argument.
- Wowhead zegt Blood Knights, maar is van vóór 12.1.7.
- Het blijft dus 1 tegen 1 voor de tank-gidsen die wél over overleven gaan.

**Advies: 50/50. Rob beslist.**
- Kiest Rob voor de regel "bij twijfel volgen we IV", dan **om naar 241326**, met Blood Knights vooraan in de
  alternates: best `{ 241326 }`, alternates `{ 241324, 241320 }`.
- Anders **blijft** het zoals het is. Shattered Sun staat al als eerste alternate.

Bijzaak (GEMETEN): bij de Prot Pal-potion kiest Method (2 dec) Recklessness. Wij hebben Light's Potential, net als IV
(*"Light's Potential should be your combat potion of choice."*). Recklessness staat bij ons in de alternates. Geen actie.

## Punt 3. Outlaw combat potion: wij Light's Potential (241308/241309), IV Recklessness (241288)

Onze data (GEMETEN, r.1145-1149, ROGUE [2]):
- best `{ 241308, 241309 }`
- alternates `{ 241288, 241292 }`

| Bron | Datum, patch | Keuze (GEMETEN) |
|---|---|---|
| IV, Seliathan | 30 nov, 12.1.7 | *"Potion of Recklessness is your best option, and should be paired with major cooldowns and Bloodlust / Heroism."* |
| Method.gg, Guy | 5 dec, 12.1.7 | Light's Potential |
| Noxxic | 30 nov, 12.1.7 | Recklessness +2.95%, Draught +1.94%, Light's Potential +1.74% (rekensom, zie boven) |
| Wowhead-guide, JustGuy | 13 okt (vóór 12.1.7) | *"The best combat potion for Outlaw Rogue is Light's Potential."* |

Correctie op ronde A (GEMETEN): Method Outlaw noemt wél een potion, namelijk Light's Potential.

Weging (AFGELEID):
- Method is de nieuwste 12.1.7-bron (5 dec) en zegt wat wij hebben.
- Noxxic zet Recklessness bij elke spec bovenaan die ik las. Dat telt dus weinig voor Outlaw zelf.
- Recklessness verhoogt je hoogste secondary stat. Bij Outlaw stuurt Wowhead op een Haste-breakpoint en noemt
  "Flawless Versatile Garnet in all other sockets". De hoogste stat is dan niet vanzelf de beste. Dit is AFGELEID en
  niet gesimd.

**Advies: blijft (Light's Potential).** Recklessness staat al als eerste alternate. Zekerheid: middel. IV en Noxxic
zeggen anders, dus wil Rob IV volgen, dan kan omdraaien ook.

Bijvangst flask Outlaw (GEMETEN): wij Shattered Sun. IV zegt Shattered Sun. Method zegt "Shattered Sun / Blood
Knights". Wowhead (13 okt) zegt hetzelfde als Method. Noxxic zet Shattered Sun op 1. Klopt.

## Punt 4. Mana potion bij healers

Onze data (GEMETEN): `manaPotion` best `{ 241300, 241301 }` (Lightfused Mana Potion) met `CONS_NOTE_MANA` bij:
- Resto Druid r.374-378
- Pres r.457-459
- MW r.804-806
- Holy Pal r.886-888

`CONS_NOTE_MANA` (GEMETEN, r.36): *"Only when you run low on mana. It shares its 5-minute cooldown with your combat
potion, so you drink it instead of that one, not as well."*
Andere healers hebben geen `manaPotion` in onze data (grep op 241300: alleen deze vier, GEMETEN).

| Spec | Bron, datum | Tekst (GEMETEN, alle IV 30 nov 12.1.7; Method 12.1.7) |
|---|---|---|
| Resto Druid | IV, Voulk | *"You will also use Potion of Recklessness as your default potion. Mana potions are very weak currently and burst healing cooldowns are weaker than in previous expansions, so it is recommended to use a stat-potion…"* |
| Resto Druid | Method, BirraGzeeZ, 10 dec | "Lightfused Mana Potion / Light's Potential" |
| Holy Pal | IV, Mytholxgy | *"… Potion of Recklessness and Lightfused Mana Potion … share cooldowns … In any situation where mana is concerned, you should be using Lightfused Mana Potion only. When you do not need the mana you can instead use Potion of Recklessness alongside your major cooldowns."* |
| Holy Pal | Method, Joki, 2 dec | Lightfused Mana Potion |
| Pres | IV, Mytholxgy | Zelfde tekst als bij Holy Pal: Lightfused als mana telt, anders Recklessness |
| Pres | Method, Cryve, 2 dec | *"Lightfused Mana Potion for mana recovery, Potion Of Recklessness for more healing-throughput"* |
| MW | IV, Dhaubbs | *"… Potion of Devoured Dreams for maximal mana return, Lightfused Mana Potion for immediate mana return, and Light's Potential for throughput. Generally, in raids you will be using Potion of Devoured Dreams and in Mythic+ you will be using Lightfused Mana Potion."* |
| MW | Method, Tincell, 7 dec | Potion: Light's Potential. Mana Potions: Lightfused |

Weging (AFGELEID):
- IV zegt alleen op de Resto Druid-pagina dat mana potions "very weak" zijn. Op de Holy Pal-, Pres- en MW-pagina
  zegt IV juist: Lightfused gebruiken als mana telt.
- Bij Resto Druid hebben wij Recklessness al als combat potion (r.365). Dat is precies wat IV aanraadt.
- De mana potion staat apart, met een note die zegt "alleen als je mana opraakt". Dat botst niet met IV. En Method
  (10 dec) noemt Lightfused bij Resto Druid gewoon.
- MW klopt ook met beide bronnen: Lightfused als best, Devoured Dreams als alternate, Light's Potential als combat
  potion.

**Advies: blijft, bij alle vier.** Wil Rob IV letterlijk volgen bij Resto Druid, dan kan de `manaPotion` daar weg.
Ik raad dat niet aan, want Method noemt hem en onze note maakt hem al voorwaardelijk.

Bijzaak (GEMETEN): bij Resto Druid is de combat-potion-alternates alleen `{ 241292 }` (r.366). Light's Potential
(241308, 241309) ontbreekt daar. Method (10 dec) noemt hem wel.
Advies (AFGELEID): **241308, 241309 toevoegen aan de alternates** bij Resto Druid. Lage prioriteit.

## Punt 5. Liquid Luster (271887, 271886) in de alternates

Liquid Luster staat nu al in de alternates van de combat potion bij Feral (r.292), Hunter (r.530, r.567) en
Enhancement (r.1262). Het patroon is `{ 241308, 241309, 241292, 271887, 271886 }`. Bij Brewmaster is hij best:
`{ 271887, 271886 }` (r.757). Dit is allemaal GEMETEN.

| Spec | Onze combat-potion-regel (GEMETEN) | Bron (GEMETEN) |
|---|---|---|
| Affliction | r.1334 alternates `{ 241288, 241292 }` (best Light's Potential) | IV, Motoko, 30 nov: *"Potion of Recklessness should be the first choice if your gearset has little to no Versatility, otherwise use Light's Potential. After acquiring Font of Venomous Rage, Liquid Luster becomes a stronger choice, particularly in the last 5 seconds."* Method, Omnithic, 10 dec: Light's Potential |
| Arms | r.1448 alternates `{ 241308, 241309, 241292 }` (best Recklessness) | IV, Archimtiros, 30 nov: *"Potion of Recklessness is the best combat potion, though it requires very careful allocation of stats to ensure Critical Strike is highest and Versatility is minimized, making Light's Potential or Liquid Luster much simpler to use."* Method, Danwarr, 10 dec: Recklessness |
| Fury | r.1485 alternates `{ 241308, 241309, 241292 }` (best Recklessness) | IV, Archimtiros, 30 nov: *"Potion of Recklessness is the best … requires very careful allocation of stats to ensure it always provides Mastery. If this is not the case, or upon acquiring Lu'selama, Light's Justice, Liquid Luster becomes a better option to avoid triggering the wrong secondary stat."* Method, Danwarr, 10 dec: Light's Potential |
| Devourer | r.215 alternates `{ 241308, 241309, 241292 }` (best Recklessness) | Method, Nintern, 2 dec: "Potion Of Recklessness or Liquid Luster". IV, Wordup/Voodoo, 30 nov: Recklessness, geen Liquid Luster |
| Assassination | r.1110 alternates `{ 241288, 241292 }` (best Light's Potential) | Method, Whispyr, 3 dec: "Liquid Luster or Potion Of Recklessness" (Luster eerst). IV, Seliathan, 30 nov: *"Light's Potential is your best option"*, geen Liquid Luster |

Weging (AFGELEID):
- Bij alle vijf noemt minstens één 12.1.7-bron Liquid Luster als echte keuze.
- Geen enkele bron zet hem bij deze vijf als enige beste. Alternate is dus de juiste plek, niet best.
- Het is hetzelfde patroon als bij Feral, Hunter en Enhancement.

**Advies: toevoegen aan alternates bij alle vijf**, achteraan, met hetzelfde patroon:
- Affliction r.1334 wordt `{ 241288, 241292, 271887, 271886 }`
- Arms r.1448 wordt `{ 241308, 241309, 241292, 271887, 271886 }`
- Fury r.1485 wordt `{ 241308, 241309, 241292, 271887, 271886 }`
- Devourer r.215 wordt `{ 241308, 241309, 241292, 271887, 271886 }`
- Assassination r.1110 wordt `{ 241288, 241292, 271887, 271886 }`. Method noemt Luster daar eerst, dus vooraan zetten
  mag ook. Dat is een smaakkeuze.

Let op (AFGELEID): Liquid Luster deelt waarschijnlijk dezelfde potion-cooldown. Dat heb ik **niet** gemeten.
`patchedSince` 2026-10-05 noemt hem al als alternate bij andere specs. Dit punt verandert dus niets aan de werking.

## Bijvangst: andere flask- en potion-keuzes van deze specs (GEMETEN, geen afwijking)

- **Unholy potion**: wij Recklessness. IV, Method en Noxxic ook.
- **Devourer flask**: wij Magisters. IV zegt Magisters, bij heel weinig Haste Blood Knights. Method zegt Magisters.
- **Assassination flask**: wij Blood Knights. IV zegt Blood Knights, bij veel Haste Shattered Sun. Method zegt Blood
  Knights.
- **Affliction flask**: wij Blood Knights. IV zegt *"For Season 2, Flask of the Blood Knights is the default choice."*
  Method (10 dec) zegt Shattered Sun. Die staat bij ons in de alternates.
- **Arms flask**: wij Blood Knights. IV zegt "Blood Knights or Shattered Sun". Method zegt "Blood Knights (Haste)".
- **Fury flask**: wij Blood Knights. IV zegt "Magisters or Blood Knights". Method zegt "Blood Knights (Haste)".
- **Healer-flasks**:
  - Resto Druid: wij Blood Knights. IV zegt in de raid Blood Knights, in M+ Magisters. Method zegt Blood Knights.
  - Holy Pal: wij Magisters. IV zegt Magisters. Method zegt "Blood Knights or Magisters".
  - Pres: wij Magisters. IV en Method zeggen Magisters.
  - MW: wij Blood Knights. IV en Method zeggen Blood Knights.

## Kort

| Punt | Advies | Zekerheid |
|---|---|---|
| 1 Unholy flask | om naar 241326 (Shattered Sun), 241322 vooraan in alternates | zwak tot middel |
| 2 Prot Pal flask | 50/50, Rob beslist (volg IV: om naar 241326; anders blijft) | echt 50/50 |
| 3 Outlaw potion | blijft (241308/241309) | middel |
| 4 Mana potion | blijft bij alle vier; plus 241308, 241309 in Resto Druid combat-alternates | middel |
| 5 Liquid Luster | 271887, 271886 toevoegen aan alternates bij Affliction, Arms, Fury, Devourer, Assassination | hoog |
