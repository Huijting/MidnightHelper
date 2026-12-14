# Ronde B — speelkaart 71 Arms Warrior (12.1.7)

Nagekeken op 14 dec 2026. Ik heb alleen gelezen en niets veranderd.
Gecontroleerd: `Locales/enUS.lua` regels 2030-2045 (alle `PLAYCARD_71_*`) en `Modules/PlayCards.lua` regels 135-142 (quizAnswer).
Werkwijze: eerst mijn eigen oordeel per sleutel. Pas daarna las ik `RONDE_A_71_ARMS_WARRIOR.md`. Dat is het enige
bestand onder `docs/` dat ik las, omdat de opdracht het noemt. Ik gebruikte `tools/_probe.py` niet. DB2 las ik rechtstreeks
uit de cache.

## Uitslag

**15 sleutels: 13 OK, 0 FOUT, 2 TWIJFEL (S1 en WAOE, allebei klein).**
quizAnswer `{ [1] = 167105, [2] = 772, [3] = 12294, [4] = 163201, AOE = 845 }` klopt. Het hoeft ook na mijn voorstellen
niet te veranderen.

**TWIJFEL 1 — PLAYCARD_71_S1** (klein, A vond dit OK)
- Nu: "{SPELL:167105} and {SPELL:107574} together when ready: your big moment. Hit hardest while it lasts."
- Probleem: "together when ready" kan een beginner lezen als "wacht met Colossus Smash tot Avatar ook klaar is".
  Dat kost veel schade. Colossus Smash heeft 45 sec cooldown, Avatar 1,5 min (GEMETEN, tooltips 167105 en 107574,
  gelezen 14 dec 2026). Wachten op Avatar kost dus om de ronde een hele Colossus Smash (AFGELEID).
  Icy Veins (30 nov 2026) zegt: Avatar "on cooldown" (#5) en Colossus Smash "on cooldown" (#6) (GEMETEN).
  Method (10 dec 2026): cooldowns "send on cooldown", alleen bij Avatar wat meer nadenken (GEMETEN).
  Samen indrukken als het kan, blijft goed advies.
- Voorstel (zelfde stijl en lengte):
  "{SPELL:167105} whenever it is ready, with {SPELL:107574} if that is ready too: your big moment. Hit hardest while it lasts."
- quizAnswer: blijft `[1] = 167105`. De laatste {SPELL} in de zin is nog steeds 107574, dus de override blijft nodig.

**TWIJFEL 2 — PLAYCARD_71_WAOE** (klein, A vond dit ook)
- Nu: "{SPELL:260708} makes your next few single-target hits also strike a second enemy close by. ..."
- Probleem: het zijn er geen "paar". De tooltip zegt: "Your next 12 damaging single-target abilities hit 1 additional
  target within 8 yds for 75% damage. Lasts 30 sec." (GEMETEN, nether.wowhead.com tooltip 260708, gelezen 14 dec 2026).
- Extra vondst die A niet noemde: met het talent Improved Sweeping Strikes zijn het er 18 in plaats van 12
  (GEMETEN, Method talents 10 dec 2026: "more stacks (18 instead of 12)"). DB2 SpellAuraOptions 260708 heeft
  CumulativeAura = 18 (GEMETEN, build 12.1.7.71423). Een vast getal "12" zou dus voor een deel van de spelers
  niet kloppen. Daarom kies ik A's voorstel zonder getal.
- Voorstel (gelijk aan A):
  "For a while, {SPELL:260708} makes your single-target hits also strike a second enemy close by. With the Cleave talent, {SPELL:845} hits everyone in front of you and puts {SPELL:772} on all of them in one press."
- quizAnswer: hoeft niet te veranderen. WAOE is een waarom-regel; AOE = 845 blijft goed.

Let op: verandert de enUS-tekst, dan moeten de andere talen mee.

## Bronnen

| Bron | Datum op de pagina | Gebruikt voor |
|---|---|---|
| Icy Veins, Arms Warrior rotatie 12.1.7 (Archimtiros) | Last Updated: Nov 30, 2026; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | prioriteit ST, execute, multitarget, Slayer/Colossus, Rage |
| Icy Veins, Arms Warrior talents 12.1.7 (Archimtiros) | Last Updated: Nov 30, 2026 | Slayer beste keuze; apex-uitleg |
| Method, Arms Warrior playstyle (Danwarr) | Patch 12.1.7, Last Updated: 10th Dec, 2026 | prioriteit, execute-volgorde, openers |
| Method, Arms Warrior talents (Danwarr) | Patch 12.1.7, Last Updated: 10th Dec, 2026 | hero trees, apex, Sweeping Strikes 18 i.p.v. 12 |
| nether.wowhead.com tooltips 167105, 772, 845, 260708, 163201, 1269383, 1269306, 1269391, 52437, 29725, 7384, 1464, 12294, 107574, 227847, 228920, 436358, 152278 | geen datum op de pagina; gelezen 14 dec 2026 (live) | kosten, cooldowns, effecten |
| DB2-cache build 12.1.7.71423 (wago.tools) | build 12.1.7.71423; gelezen 14 dec 2026 | SpellName, SpellActivationOverlay, SpellAuraOptions, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode, SpecializationSpells |
| Blizzard, "Power Up with New Apex Talents in Midnight" | 23 Feb 2026 | apex vanaf level 81 |
| Wowhead, "Apex Talents Overview Guide" (iMX3) | Updated 2026/02/25 | eerste apex-knoop op level 81 |

De twee apex-bronnen zijn ouder dan Seizoen 2. Dat dit in 12.1.7 nog zo is: AFGELEID (geen enkele 12.1.7-bron noemt een wijziging).

## Meetpunten die meerdere sleutels raken

- "Lit up" = gloeiende knop, geen plaatje op het scherm. GEMETEN (SpellActivationOverlay 12.1.7.71423, positieve
  controle: de zoekactie gaf rijen):
  - rij 4519: aura 52437 (Sudden Death), IconHighlightSpellClassMask_0 = 536870912, OverlayFileDataID = 0.
  - rij 4978: aura 1269391 (Master of Warfare, "Slam has been upgraded to Heroic Strike"), IconHighlightSpellClassMask_0 = 2097152, OverlayFileDataID = 0.
  - Dat de gloed precies op de Execute- en Heroic Strike-knop zit: AFGELEID (SpellClassOptions zit niet in de cache).
- Sudden Death 52437 stapelt tot 2: GEMETEN (SpellAuraOptions CumulativeAura = 2). Buff 12 sec: GEMETEN (tooltip).
- Keuzeknoop Bladestorm/Ravager: GEMETEN. TraitNode 90441 (boom 850, Type 2) heeft entry 112314 → definitie 117319 =
  227847 Bladestorm, en entry 136702 → definitie 141474 = 228920 Ravager. Dat dit de Arms-knoop is: AFGELEID (de
  spec-voorwaarden staan niet in de cache). Dit is dezelfde meting als A, onafhankelijk herhaald.
- Talenten bestaan als talent in boom-data: GEMETEN (TraitDefinition): Sudden Death 29725, Anger Management 152278,
  Cleave 845 (vervangt Whirlwind 1680), Rend 772, Overpower 7384, Mortal Strike 12294, Master of Warfare 1269306.
- Sweeping Strikes 260708 is een vaste Arms-spell: GEMETEN (SpecializationSpells, SpecID 71).

## Per sleutel (mijn eigen oordeel, gevormd vóór ik A las)

### PLAYCARD_71_IDEA — OK
- Mortal Strike is de kern: GEMETEN (Icy Veins 30 nov ST #1; Rage-deel: "missing a Mortal Strike" is erger dan Slam overslaan).
- Colossus Smash maakt het doelwit open: GEMETEN (tooltip 167105: +30% schade van jou, 10 sec).
- Geen Rage verspillen: GEMETEN als thema (Icy Veins 30 nov, Rage-deel; Method 10 dec: Rage-tekort komt vaak voor).

### PLAYCARD_71_S1 — TWIJFEL (klein)
- Zie Uitslag. Beide knoppen "on cooldown": GEMETEN (Icy Veins 30 nov #5 en #6).
- Samen drukken als het kan: GEMETEN als advies (Method-opener Colossus: "Avatar + Colossus Smash").
- quizAnswer [1] = 167105: klopt.

### PLAYCARD_71_S2 — OK
- Cleave zet Rend op alle doelen: GEMETEN (tooltip 845: "If you know Rend, inflicts Rend on all targets").
- Cleave is een talent: GEMETEN (TraitDefinition 117152/122013; Method: "need to talent Cleave").
- Vernieuwen onder 5 sec: GEMETEN (Icy Veins 30 nov: Rend en Cleave-voor-Rend bij minder dan 5 sec).
- quizAnswer [2] = 772: klopt.

### PLAYCARD_71_S3 — OK
- Mortal Strike zodra klaar: GEMETEN (Icy Veins 30 nov #1).
- Execute met Sudden Death en Heroic Strike hoog: GEMETEN (Icy Veins 30 nov; Method 10 dec #4 Execute met 2 stapels,
  #5 Heroic Strike, #7 Execute met 1 stapel).
- "As soon as they light up" is iets te gretig: Sudden Death stapelt tot 2 en "does not need to be used immediately,
  but should not be delayed unnecessarily" (GEMETEN, Icy Veins 30 nov). Voor een beginner niet misleidend (AFGELEID).
- Level 81+: GEMETEN (Blizzard 23 feb 2026; Wowhead apex-gids 25 feb 2026: eerste knoop op 81, ook 20 punten in de
  spec-boom nodig).
- quizAnswer [3] = 12294: klopt.

### PLAYCARD_71_S4 — OK
- Overpower vóór Slam: GEMETEN (Icy Veins 30 nov #16 en #19; Method 10 dec #8 en #9).
- Execute in plaats van Slam bij een bijna dood doelwit: GEMETEN (Icy Veins 30 nov execute-fase vanaf 35%; Method
  execute-volgorde zonder Slam).
- In de execute-fase staat Execute eigenlijk ook boven Overpower (Method 10 dec). De zin zegt alleen "instead of Slam".
  Dat is onvolledig, maar niet fout. Voor een beginner prima (AFGELEID).
- quizAnswer [4] = 163201: klopt. De laatste {SPELL} is Slam, dus de override is nodig.

### PLAYCARD_71_AOE — OK
- Sweeping Strikes op cooldown: GEMETEN (Icy Veins 30 nov multitarget).
- Cleave de hoofdknop: GEMETEN (Icy Veins 30 nov: "Cleave is the main ability when facing 3+ targets").
- Rend op iedereen: GEMETEN (tooltip 845).
- quizAnswer AOE = 845: klopt. Zie ook de quiz-opmerking hieronder.

### PLAYCARD_71_MISTAKE — OK
- GEMETEN (Icy Veins 30 nov: "skipping an extra cast of Slam is less important than missing a Mortal Strike" en
  "only spend it so long as it will not keep you from casting a follow on Mortal Strike").
- "Always comes first" is absoluut. Method zet Execute met 2 stapels en Heroic Strike boven Mortal Strike. Maar
  tegenover Slam, waar de zin over gaat, klopt het altijd (AFGELEID).

### PLAYCARD_71_HERO1 — OK
- Slayer beste keuze: GEMETEN (Icy Veins talents 30 nov: "Slayer continues to be significantly ahead in single-target"
  en "Slayer has risen to be the main multi-target damage dealing hero tree choice"). Method 10 dec is neutraler
  ("play the hero talent you prefer"). Geen wijziging nodig (AFGELEID).
- Bladestorm tijdens Colossus Smash: GEMETEN (Icy Veins 30 nov: Bladestorm vroeg in Colossus Smash). Slayer-builds
  nemen Bladestorm: GEMETEN (Icy Veins talents: "multi-target capability through Sweeping Strikes and Bladestorm").
- Keuze tegenover Ravager: GEMETEN als keuzeknoop in DB2; Arms-knoop AFGELEID.
- Sudden Death haalt Bladestorm sneller terug: GEMETEN (Icy Veins 30 nov; Method 10 dec Unrelenting Onslaught: 5 sec
  per Executioner-stapel). Zonder stapels geen winst; Slayer krijgt die stapels vanzelf (AFGELEID). Vereenvoudiging is prima.
- De Bladestorm-knop gloeit ook bij 3 Imminent Demise-stapels; volgens Icy Veins is dat géén signaal om te drukken
  (GEMETEN). De kaart zegt niet "druk als Bladestorm gloeit", dus geen probleem.

### PLAYCARD_71_HERO2 — OK
- Demolish tijdens Colossus Smash: GEMETEN (Icy Veins 30 nov).
- Bijna niet bewegen: GEMETEN (Icy Veins: "severely reduces movement speed").
- Niet te stunnen: GEMETEN (tooltip 436358: immuun voor stuns, knockbacks en forced movement). Icy Veins zegt "most stuns".
- Opmerking (geen FOUT): Ravager krijgt op de kaart geen moment. Icy Veins 30 nov zegt "Ravager just before Colossus
  Smash" (GEMETEN). Maar de Colossus-opener van Method noemt Ravager niet (GEMETEN). De bronnen zijn het niet eens.
  Daarom stel ik niets voor. Een mogelijke aanvulling, als Rob dat wil:
  "Colossus: {SPELL:228920} just before {SPELL:167105}, then {SPELL:436358} during it. You barely move while it hits; nothing can stun you then."

### PLAYCARD_71_W1 — OK
- Colossus Smash +30% schade van jou op het doelwit, 10 sec: GEMETEN (tooltip). "Cracks the armor" is beeldtaal;
  A mat in DB2 de tekst "shatter the armor" (volgens A, niet zelf gemeten).
- Avatar +20% op al je schade: GEMETEN (tooltip 107574).
- Optellen: AFGELEID.

### PLAYCARD_71_W2 — OK
- Rend is een bloeding over 15 sec: GEMETEN (tooltip 772).
- Vlak voor Colossus Smash eerder vernieuwen: GEMETEN (Icy Veins 30 nov: Rend onder 10 sec als Colossus Smash klaar is).

### PLAYCARD_71_W3 — OK
- Sudden Death: gratis, op elke health, alsof je 40 Rage betaalde: GEMETEN (tooltip 52437/29725). Execute kost 20-40
  Rage: GEMETEN (tooltip 163201). Dus "full Rage" klopt.
- Heroic Strike is een opgewaardeerde Slam die vanzelf komt: GEMETEN (tooltip 1269391; Method: "chance to transform Slam").
- Beide verdwijnen: GEMETEN (Sudden Death 12 sec, Master of Warfare-aura 15 sec).

### PLAYCARD_71_W4 — OK
- Overpower kan niet ontweken, geblokt of gepareerd worden: GEMETEN (tooltip 7384).
- "Much bigger hit": op de tooltips is Execute met 40 Rage tot 2 x 242,125% = ca. 484% AP, Slam 303,5% AP voor 20 Rage
  (GEMETEN, tooltips 163201 en 1464). Per klap groter, ongeveer 1,6 keer (AFGELEID, zonder spec-bonussen).
  Per Rage is Slam op de tooltip iets zuiniger (AFGELEID). De gidsen zetten Execute toch boven Slam (GEMETEN). De zin
  stuurt dus niet verkeerd.

### PLAYCARD_71_WAOE — TWIJFEL (klein)
- Zie Uitslag. Tweede vijand binnen 8 yds: GEMETEN (tooltip 260708). Cleave + Rend op allemaal: GEMETEN (tooltip 845).

### PLAYCARD_71_TERMS — OK
- Vult vooral via automatische zwaaien, bijna elke aanval kost Rage: GEMETEN (Icy Veins 30 nov: "Nearly every ability
  Arms uses spends Rage, with the majority generated through auto-attack swings").
- "Starts empty" en "drains away after a fight": zelf niet gemeten. A vond dit in Wowhead 13 okt 2026 ("Rage starts
  from zero and decays out of combat"). Ik neem dat over als GEMETEN door A.
- Anger Management: per 20 Rage 1 sec van Avatar en Colossus Smash: GEMETEN (tooltip 152278). "Every bit" is een
  vereenvoudiging (AFGELEID).

## Ontbreekt er een belangrijke knop?

Nee. Alle knoppen uit de 12.1.7-lijsten van Icy Veins en Method staan op de kaart. Alleen Ravager heeft geen eigen
moment (zie HERO2). Skullsplitter, Warbreaker, Whirlwind en Thunder Clap staan in geen van beide 12.1.7-lijsten (GEMETEN:
de lijsten zelf gelezen). Charge staat in beide openers, maar is geen draaiknop (AFGELEID).

## Quiz-opmerking (geen FOUT)

Bij de AOE-vraag staat vlak voor het gat de gewone tekst "With the Cleave talent". De speler ziet dus al "Cleave" staan
voordat hij kiest. Het antwoord 845 klopt wel. Dit is een vormpunt voor de bouwchat, geen feitenfout (AFGELEID uit de
quizregel in `PlayCards.lua` regels 33-37: alleen de {SPELL} wordt weggelaten).

## A tegenover B

| Sleutel | A | B | Eens? | Toelichting |
|---|---|---|---|---|
| IDEA | OK | OK | ja | |
| S1 | OK | TWIJFEL (klein) | nee | B: "together when ready" kan leiden tot Colossus Smash vasthouden voor Avatar. Voorstel hierboven. |
| S2 | OK | OK | ja | |
| S3 | OK | OK | ja | Allebei: "as soon as" is iets gretig, maar prima. |
| S4 | OK | OK | ja | B: Execute staat in de execute-fase ook boven Overpower; zin is onvolledig, niet fout. |
| AOE | OK | OK | ja | B: quiz-opmerking over "Cleave talent" vóór het gat. |
| MISTAKE | OK | OK | ja | |
| HERO1 | OK | OK | ja | Zelfde keuzeknoop 90441 gemeten. |
| HERO2 | OK | OK | ja | B: Ravager heeft geen moment; bronnen oneens, dus alleen een optionele aanvulling. |
| W1 | OK | OK | ja | |
| W2 | OK | OK | ja | |
| W3 | OK | OK | ja | |
| W4 | OK | OK | ja | B mat de tooltipgetallen: Execute ca. 1,6 keer Slam per klap. |
| WAOE | TWIJFEL (klein) | TWIJFEL (klein) | ja | B neemt A's voorstel over; extra reden: met Improved Sweeping Strikes 18 i.p.v. 12. |
| TERMS | OK | OK | ja | |
| quizAnswer | klopt | klopt | ja | Geen wijziging, ook niet na de voorstellen. |

**Beslissing over WAOE:** aanpassen, met A's tekst zonder getal.
