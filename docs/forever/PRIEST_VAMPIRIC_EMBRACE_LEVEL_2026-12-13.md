# Priest: op welk level kan Vampiric Embrace (15286) in WoW Forever? (13 dec 2026)

Vraag: vanaf welk character-level kan een Priest in WoW Forever (build 1.60.1.71346) het talent
Vampiric Embrace (spell 15286) op zijn vroegst leren? 25 of 30? Zonder de Legacy-perk "Talented".

Gedaan door een onderzoekshelper. Alleen gelezen en gezocht; niets in de code veranderd.
Elke bewering heeft een label: **GEMETEN** = met eigen ogen gezien in een bron met naam en datum.
**AFGELEID** = beredeneerd.

## Besluit

**25** (alleen Shadow-punten, zonder Talented).

Hoe zeker: hoog, maar niet 100%. Geen enkele bron meldt een priest die VE zelf op level 25-29 in
het spel had. Het besluit rust op een keten van drie stukken:

1. Wat de talentboom eist (DB2): alleen 15 bestede punten, geen level.
2. Een ander talent met dezelfde situatie (Mind Flay) is in het spel gezien vóór zijn "Requires level".
3. Meerdere gidsen van nov-dec 2026 zeggen 25, waaronder Icy Veins.

Het enige tegenargument (de tooltip "Requires level 30") wordt door stuk 2 ontkracht.

Wat MH nu zegt: "30" in `Modules/ForeverHowToPlay.lua` r.371 en r.770. Dat heb ik niet zelf nagekeken;
het staat zo in de opdracht.

## 1. Wat de spelbestanden zeggen (DB2, forever, build 1.60.1.71346)

Opgevraagd via `tools/gamedata.py` en de voordeur `_probe.py`, op 13 dec 2026.

- **GEMETEN.** `TraitCond ID=43493`: `43493,0,1114,0,0,0,0,12772,0,0,3820,15,0,0,0,911,0`.
  Hierin is SpentAmountRequired = 15 en RequiredLevel = 0. De eis is dus 15 bestede punten en
  geen level.
- **GEMETEN.** Alle 19 TraitCond-rijen van de Priest-boom (TraitTreeID 1114, ID 43477 t/m 43495)
  hebben RequiredLevel 0. De enige drempels zijn 5, 10, 15, 20, 25 en 30 bestede punten.
  De talentboom zelf heeft dus nergens een level-eis.
- **GEMETEN** (al bekend uit de opdracht, niet opnieuw gedaan): je krijgt 1 talentpunt per level vanaf
  level 10 (TraitCurrencySource 3820).
- **AFGELEID.** Op level 24 heb je 15 punten. Zitten die allemaal in Shadow, dan staat VE open en
  komt het 16e punt op level 25. Dat is Blizzards "16-point gold medal talent".
- **GEMETEN.** `SpellLevels` (forever):

  | Spell | ID | BaseLevel / SpellLevel |
  |---|---|---|
  | Vampiric Embrace | 15286 | 30 / 30 |
  | Mind Flay | 15407 | 20 / 20 |
  | Holy Nova | 15237 | 20 / 20 |
  | Lightwell | 724 | 40 / 40 |
  | Power Infusion | 10060 | 40 / 40 |

  Uit dit veld komt de regel "Requires level 30" in de tooltip.
- **GEMETEN.** foreverdiff.com/spells/vampiric-embrace-15286/ (build 70532, 22 okt 2026, vergeleken met
  Classic Era van 27 okt 2026): baseLevel en spellLevel gingen van 1 naar 30. Forever heeft die 30 dus
  zelf toegevoegd.
- **AFGELEID.** In Classic zat VE in rij 5 van Shadow (21 punten, dus level 30). Blizzard verplaatste
  het naar het 16-puntenrijtje (zie 3). De 30 in SpellLevels past bij de oude plek en lijkt niet
  bijgewerkt. Ik heb geen bron die zegt waarom die 30 erin staat.

## 2. Doorslaggevend: een ander talent wél gezien vóór zijn "Requires level"

- **GEMETEN.** Blizzard-forum EU, "I saw Shadow Priest at level 19 using Mindflay", 30 nov 2026,
  https://eu.forums.blizzard.com/en/wow/t/i-saw-shadow-priest-at-level-19-using-mindflay/646885
  - blooderdukii: *"How Priest does have Mindflay at level 19 and kill everyone in WSG? Isn't suppose
    Mind Flay to be at level 20 ?"*
  - Avendesora: *"Legacy points makes you get talent points earlier. Working as intended."*
- **GEMETEN** (zie 1): Mind Flay 15407 heeft SpellLevels 20. Wowhead Forever toont daarom ook
  "Requires level 20".
- **AFGELEID.** Een priest van level 19 had dus het talent Mind Flay én castte het, terwijl SpellLevels
  20 zegt. Het "Requires level" uit SpellLevels houdt een talent dus niet tegen; alleen de punten tellen.
  Bij VE is het precies zo: punten op 25, SpellLevels 30. Dus: VE kan op 25.
- Kanttekeningen bij deze melding:
  - De speler zag het bij een andere speler. De priest meldt het niet zelf.
  - Dat die priest level 19 was, blijkt uit de titel en uit "WSG". Dat Forever-WSG een bracket tot 19
    heeft, heb ik niet nagekeken (**AFGELEID**).
  - "Working as intended" komt van een speler, niet van Blizzard.

## 3. Bronnen die "25" zeggen (allemaal na 18 aug 2026)

- **GEMETEN.** Blizzard deep dive, 30 sep 2026,
  https://worldofwarcraft.blizzard.com/news/24301514. Over VE: *"Moved to the row 3 as the 16-point gold
  medal talent."* Over het systeem: *"Talents become available starting at level 10 ... one-point
  milestone talents at 11, 21, and 31 points, now joined by a new 16-point milestone."*
  - Let op: Blizzard noemt het "row 3". Het spel en de DB2 hebben het op de rij met 15 punten
    (rij 4 als je bij 1 begint te tellen). De punteneis is hetzelfde.
- **GEMETEN.** Icy Veins, WoW Forever Shadow Priest Leveling Guide (Anshlun; gepubliceerd 17 okt 2026,
  bijgewerkt 17 nov 2026), https://www.icy-veins.com/wow-forever/shadow-priest-leveling. In de tabel
  Leveling Milestones: *"| 25 | Earliest Vampiric Embrace (Talent) |"*. Daar staat ook *"| 20 | Earliest
  Mind Flay (Talent) |"*.
- **GEMETEN.** timesaver.gg, WoW Forever Priest Leveling Guide (Sam Okonkwo, "Reviewed by Zhizen ·
  Priest main", "Verified after hotfixes 8 Dec 2026"), https://timesaver.gg/guides/wow-forever/priest/leveling.
  Daar staat: *"16. Level 25: Vampiric Embrace 1/1"* en *"Vampiric Embrace Rank 1/1 Requires 15 points in
  Shadow Talents"*.
- **GEMETEN.** forever-tavern.com, Priest Leveling Guide ("Updated December 2026 · December 1 hotfixes"),
  https://forever-tavern.com/guides/priest-leveling-guide/. Daar staat: *"| 25 | | Vampiric Embrace 1/1"*
  en *"Vampiric Embrace from 25"*.
- **GEMETEN.** theforeverera.com/en/spells/priest/vampiric-embrace/ (bijgewerkt 13 dec 2026, build
  1.60.1.71346). Daar staat *"Learned at level 25"*, met de oude 30 doorgestreept. Gebaseerd op
  clientdata.
- **GEMETEN.** talentsforever.com/priest/talents/vampiric-embrace (nagekeken tegen de hotfixes van
  1.60.1.71309, 8 dec 2026). Daar staat: *"Vampiric Embrace opens at level 25, after 15 points in Shadow."*
  Op de abilities-pagina: *"Row 4 of Shadow opens at level 25 (20 with the Legacy perk Talented at
  5/5) ... The game files still put the spell itself at level 30."*
- **GEMETEN.** Fextralife WoW Forever Wiki, Vampiric_Embrace (bewerkt 26 nov 2026). Daar staat
  *"Requires Level 25"* en *"so a character can take it at level 25 at the earliest"*. Dat is rekenwerk.
- **GEMETEN.** hearthproof.com/classes/priest/leveling/ (samengesteld 16 nov 2026, build 70888). Daar
  staat: *"16-point gold-medal talent (25 in pure Shadow, 27 on this path)"*. Hun 27 komt doordat de
  route eerst 2 punten in Discipline (Wand Specialization) zet. Het label is "LIVE data, SPEC
  spend/play", dus de level-keuze is niet in het spel gezien.

## 4. Bronnen die "30" zeggen of twijfelen

- **GEMETEN.** Wowhead Forever-tooltip en spellpagina,
  nether.wowhead.com/forever/tooltip/spell/15286 en www.wowhead.com/forever/spell=15286 (gelezen op
  13 dec 2026). Daar staat *"Talent ... Requires Priest Requires level 30"*. Dat komt uit SpellLevels.
  De reacties op die pagina gaan over oud Classic (Thottbot/Allakhazam), niet over Forever.
- **GEMETEN.** wofwforever.com/en/guides/wow-forever-priest-leveling-talents/ (Seren, laatst nagekeken
  18 nov 2026). Daar staat: *"Blizzard calls Vampiric Embrace a 16-point talent, which points to level 25.
  Its Wowhead tooltip still lists required level 30, and we could not test it in game. So the table takes
  it at 30"*.
- **GEMETEN.** wowcamp.fun/en/classes/priest/ (bijgewerkt 25 nov 2026) en
  wowcamp.fun/en/leveling/undead-priest/. Daar staat: *"The tooltip lists level 30 for Vampiric Embrace,
  which is why this order takes it at 30. If your client allows it earlier, take it at 27"*.
- **GEMETEN.** wowforever.wclbox.com (Vampiric Embrace): *"Learned from level 30"*, met *"Data comes from
  the World of Warcraft: Forever beta client"*. Dat is ook SpellLevels.
- **AFGELEID.** Alle "30"-bronnen lezen hetzelfde veld (SpellLevels / de tooltip). Twee zeggen er zelf
  bij dat ze het niet in het spel konden testen. Geen enkele zegt dat VE op 25-29 geblokkeerd was.

## 5. Gezocht, niets gevonden

Een leeg zoekresultaat bewijst niets.

- Er is geen melding van een priest die VE zelf op level 25-29 had, of daar juist werd tegengehouden.
  Gezocht met Exa op Reddit, de Blizzard-forums en Wowhead-reacties.
- Blizzard-forum US "Vampiric Embrace" (us.forums.blizzard.com/en/wow/t/vampiric-embrace/2348143,
  sep-okt 2026) gaat alleen over de cooldown.
- Blizzard-forum EU "Full Shadow Priest Feedback after Beta" (Ambuscade, 22 okt 2026) zegt *"I played as
  priest up until level 30"* en bespreekt VE, maar noemt geen level waarop VE kwam.
- mobalytics gaf 403. www.wowhead.com geeft 403 aan scripts, maar via Exa was de spellpagina wel leesbaar.

## 6. Wat het nog 100% zou maken

Eén zin of screenshot van een priest op level 25-29 die VE in zijn talentvenster heeft gekozen en kan
casten. Of Rob test het met een Shadow-priest zonder Talented op level 25.

## Advies voor de bouwchat

Dit is AFGELEID en niet gebouwd. Overweeg in `ForeverHowToPlay.lua` "30" te vervangen door "25 (16e punt
in Shadow)". Of zet erbij dat de tooltip 30 zegt, maar dat het talent er op 25 al is.
