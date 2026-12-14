# Ronde B — speelkaart 103 Feral Druid (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde B, tweede controle). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Werkwijze: eerst heb ik zelf elke sleutel beoordeeld. Pas daarna heb ik `RONDE_A_103_FERAL_DRUID.md` gelezen. Onderaan staat de tabel "A vs B".

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

## Uitslag

- **17 sleutels. Definitief: 13 OK, 1 FOUT, 3 TWIJFEL.** Dat is dezelfde telling als ronde A.
- **FOUT:** S1.
- **TWIJFEL:** S2, HERO1, W2.
- **OK:** IDEA, S3, S4, S5, AOE, MISTAKE, HERO2, W1, W3, W4, W5, WAOE, TERMS.
- **Mijn eigen oordeel vóór ronde A** was: 13 OK, 1 FOUT (HERO1), 3 TWIJFEL (S1, S2, W2).
  - Na het lezen van A heb ik S1 naar FOUT gezet en HERO1 naar TWIJFEL. De reden staat bij die sleutels.
- **quizAnswer:** niet veranderen. `{ [1] = 106951, AOE = 285381 }` blijft goed, als S1 de nieuwe zin krijgt.
- **Bronregel van de kaart:** die is oud (Icy 12 Oct, Method 28 Oct). Ik ben het eens met A: `"Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026"`.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Feral rotation (icy-veins.com/wow/feral-druid-pve-dps-rotation-cooldowns-abilities) | bijgewerkt 30 nov 2026 (12.1.7) | Berserk samen met Tiger's Fury. Convoke in Berserk + TF, met Rip op het doel. "Feral Frenzy on cooldown. Always cast during Tiger's Fury". Bite op 5 CP met Rip, 50+ Energy. Apex meteen. Ravage werkt als Bite. Incarnation: 20 sec en 25% minder Energy-kosten. Wildstalker: Implant zet Vines bij TF. |
| Method, Playstyle and Rotation (method.gg/guides/feral-druid/playstyle-and-rotation) | 2 dec 2026 (12.1.7) | Berserk samen met TF. Feral/Frantic Frenzy "use off cooldown without caring about TF". Bite op 5 CP en 50 energy. Ravage komt van auto-attacks; met Killing Strikes geeft TF een gratis Ravage. AoE: Primal Wrath, Swipe, Rake. |
| Method, Talents (method.gg/guides/feral-druid/talents) | 2 dec 2026 | "Convoke The Spirits vs Incarnation: Avatar Of Ashamane: Both are equally viable." Hero: "In single target, currently neither has any direct gameplay impact". |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpellEffect, SpellActivationOverlay, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode, SpecializationSpells) | build 12.1.7.71423 | Clientnamen, welke knop welke vervangt, wat oplicht, keuze-knopen. |
| `Modules/PlayCards.lua` regels 175-182 en 566-680 | huidige werkmap | Kaartinstellingen en hoe de quiz zijn antwoord kiest. |

Wowhead heb ik niet zelf geopend. Ronde A meldt dat de Wowhead-gids van 13 okt is, dus van vóór 12.1.7.

## Spell-ids (alle namen GEMETEN in DB2 SpellName 12.1.7.71423)

| id | Naam | Wat ik verder mat |
|---|---|---|
| 106951 | Berserk | — |
| 102543 | Incarnation: Avatar of Ashamane | TraitDefinition 108183: OverridesSpellID = 106951. Incarnation neemt dus de knop van Berserk over (GEMETEN). |
| 391528 | Convoke the Spirits | Zit met Incarnation in TraitNode 82114. Rij `82114,793,12299,6299,2,9,0`: Type 2 = keuze-knoop (GEMETEN). |
| 5217 | Tiger's Fury | Tekst: schade van je aanvallen hoger "for their full duration" (GEMETEN). |
| 274837 | Feral Frenzy | BasePoints 5 (GEMETEN). Dat dit de 5 CP is, is AFGELEID. |
| 1243807 | Frantic Frenzy | TraitDefinition 138989: neemt de knop van 274837 over (GEMETEN). Niet op de kaart. |
| 1244544 | Focused Frenzy | Niet op de kaart. |
| 1822 / 1079 | Rake / Rip | Bleeds. |
| 22568 | Ferocious Bite | Tekst: "consumes up to $s2 additional Energy to increase damage by up to 100%" (GEMETEN). |
| 5221 / 213764 | Shred / Swipe | CP-makers. |
| 285381 | Primal Wrath | Zet Rip op alle vijanden in de buurt (GEMETEN). |
| 391881 / 391882 | Apex Predator's Craving (talent / aura) | 391882 heeft een rij in SpellActivationOverlay: knop-gloed (GEMETEN). |
| 441583 / 441585 / 441591 | Ravage (talent / aura / Feral-finisher) | SpellEffect: aura 441585, type 332, zet knop 22568 om naar 441591 (GEMETEN). Geen rij in SpellActivationOverlay voor 441585 of 441591 (zie HERO1). |
| 135700 | Clearcasting | Rij in SpellActivationOverlay met een plaatje op het scherm (overlay 510823), geen knop-gloed (GEMETEN). |

## Per sleutel

### IDEA — OK
- Shred en Swipe maken CP. Rip en Bite geven CP uit. Beide gidsen: Rip en Bite op 5 CP (GEMETEN).

### S1 — FOUT (mijn eerste oordeel: TWIJFEL)
Nu: "Your big moment: {SPELL:106951} together with {SPELL:5217}, and {SPELL:391528} in the same window. Took {SPELL:102543} instead? It replaces {SPELL:106951}: same moment."
- **Wat klopt:**
  - Berserk samen met Tiger's Fury, Convoke in hetzelfde venster (GEMETEN, Icy 30 nov en Method 2 dec).
  - Incarnation neemt de knop van Berserk over (GEMETEN, TraitDefinition 108183).
- **Probleem 1, de quiz (GEMETEN in de code):**
  - 106951 staat twee keer in S1. Dan neemt de code niet `quizAnswer[1]`, maar het laatste id dat maar één keer voorkomt.
  - De quiz vraagt dus nooit naar Berserk. `quizAnswer[1] = 106951` doet nu niets.
- **Probleem 2, de inhoud:**
  - Incarnation is een keuze tegen Convoke, niet tegen Berserk (GEMETEN, TraitNode 82114 Type 2; Method: "Both are equally viable").
  - Wie Incarnation neemt, heeft geen Convoke. De zin noemt Convoke toch. Een beginner zoekt dan een knop die hij niet heeft (AFGELEID).
- **Waarom ik van TWIJFEL naar FOUT ging:** de zin is niet echt onwaar. Maar de quiz-instelling werkt aantoonbaar niet. Dat is een fout die je kunt meten, geen twijfel. Daarin heeft A gelijk.
- **Definitief voorstel (Engels):**
  `Your big moment: {SPELL:106951} together with {SPELL:5217}, and {SPELL:391528} in the same window. Took {SPELL:102543} instead of {SPELL:391528}? It takes over the first button: same moment.`
  - Dit is de zin van A. Alleen "the first one" is "the first button" geworden. In het spel draait de Berserk-knop echt om naar Incarnation (GEMETEN, DB2). "button" zegt dat beter.
  - Berserk niet een tweede keer noemen. Anders werkt de quiz weer niet.
- **quizAnswer:** niet veranderen. 106951 staat dan één keer in de zin. De vraag wordt: "Your big moment: ______ together with Tiger's Fury ..." (AFGELEID uit de code).
- **Code-punt, geen tekstpunt:** een speler met Incarnation ziet op de kaart "Berserk", want de kaart zoekt de vervangende spell niet op (ronde A, GEMETEN in de code).

### S2 — TWIJFEL
Nu: "{SPELL:5217} on cooldown. {SPELL:274837} while {SPELL:5217} is running."
- Tiger's Fury on cooldown: beide gidsen (GEMETEN).
- Feral Frenzy:
  - Icy 30 nov: "on cooldown. Always cast during Tiger's Fury" (GEMETEN).
  - Method 2 dec: "use off cooldown without caring about TF" (GEMETEN).
  - Allebei zeggen "on cooldown". De huidige zin kan een beginner laten wachten met een knop die klaar is (AFGELEID).
- **Definitief voorstel (Engels), gelijk aan A:**
  `{SPELL:5217} on cooldown. {SPELL:274837} on cooldown too, inside {SPELL:5217} when both are ready.`
- **quizAnswer:** niet veranderen. 5217 staat twee keer, 274837 één keer. De code vraagt dus Feral Frenzy, net als nu (AFGELEID uit de code).

### S3 — OK
- Rake en Rip bijhouden, Rip op 5 CP (GEMETEN, beide gidsen). Icy: Rip op 5 CP duurt 24 sec (GEMETEN).
- Quiz: 1079 staat twee keer, dus de vraag gaat over Rake. Dat is een goede vraag (AFGELEID uit de code).

### S4 — OK
- Bite op 5 CP, met Rip op het doel en 50+ Energy (GEMETEN, beide gidsen).
- Apex meteen gebruiken (GEMETEN, beide gidsen). Apex-aura 391882 heeft een knop-gloed (GEMETEN, SpellActivationOverlay). Dat die gloed op de Bite-knop zit, is AFGELEID.

### S5 — OK
- Shred als vulling en CP-maker (GEMETEN, Icy).

### AOE — OK
- Primal Wrath in plaats van Rip, Swipe als vulling, Rake verspreiden (GEMETEN, beide gidsen).
- Rake verspreiden: bij Wildstalker altijd, bij Druid of the Claw hangt het af van je talenten (GEMETEN, Method). Voor een beginnerskaart is "Put Rake on several enemies" goed genoeg (AFGELEID).
- Quiz: 285381 staat één keer. Goed.

### MISTAKE — OK
- Bite alleen met Rip op het doel (GEMETEN, Icy en Method). De zin klopt.

### HERO1 — TWIJFEL (mijn eerste oordeel: FOUT)
Nu: "Druid of the Claw: Ravage lights up in place of {SPELL:22568}. Press it at 5 Combo Points and 50 Energy."
- **Wat klopt:**
  - Ravage komt op de plek van Bite: aura 441585 (type 332) zet 22568 om naar 441591 (GEMETEN, SpellEffect).
  - Ravage werkt als Bite, met 50+ Energy (GEMETEN, Icy 30 nov). Method: Ravage komt van auto-attacks; met Killing Strikes geeft TF een gratis Ravage (GEMETEN, 2 dec).
- **Wat niet bewezen is:**
  - "lights up". Er is geen rij in SpellActivationOverlay voor 441585 of 441591 (GEMETEN).
  - Ter controle vond dezelfde zoekactie wel 391882 (Apex) en 135700 (Clearcasting). Het zoeken werkt dus.
  - De knop krijgt wel een ander plaatje en een andere naam.
- **Waarom ik van FOUT naar TWIJFEL ging:** dat ik geen gloed vond, is een lege zoektocht. Die bewijst niet dat de knop in het spel nooit gloeit. A heeft hier gelijk. Rob kan het in het spel bekijken. Ik kan dat niet.
- **Het juiste id voor Feral Ravage: 441591** (GEMETEN, SpellName + SpellEffect type 332). 441583 is het talent, 441585 is de aura.
- **Definitief voorstel (Engels):**
  `Druid of the Claw: now and then {SPELL:22568} turns into {SPELL:441591}. Press it at 5 Combo Points and 50 Energy.`
  - Gelijk aan A, maar met het id in plaats van het losse woord "Ravage". Zo toont de kaart de clientnaam in elke taal.
  - Deze zin klopt of de knop nu gloeit of niet.
- **quizAnswer:** HERO wordt niet gevraagd. Geen verandering.

### HERO2 — OK
- Method 2 dec: "In single target, currently neither has any direct gameplay impact" (GEMETEN).
- Wildstalker geeft Bloodseeker Vines via Rake/Rip, Bursting Growth via Bite en Implant via TF (GEMETEN, Icy en Method). Dat zijn geen nieuwe knoppen.
- Dat Wildstalker echt geen eigen knop heeft, heb ik niet in DB2 gemeten (AFGELEID uit de gidsen).

### W1 — OK
- Berserk: sterker en extra CP. TF: eigen boost erbovenop. Convoke: snelle reeks spells. Klopt met de gidsen (GEMETEN).
- Kleine punten: Convoke werpt ook heals; dat is goed genoeg voor een beginner (AFGELEID).

### W2 — TWIJFEL
Nu: "... a bleed you start during it stays stronger until it ends. {SPELL:274837} ... so start it inside {SPELL:5217}."
- **Twijfel 1:** "until it ends" kan slaan op Tiger's Fury of op de bleed. Het is de bleed: "for their full duration" (GEMETEN, DB2 5217; ook Icy en Method over snapshot).
- **Twijfel 2:** "so start it inside Tiger's Fury" botst een beetje met Method "without caring about TF" (GEMETEN). Net als bij S2.
- **Definitief voorstel (Engels), gelijk aan A:**
  `{SPELL:5217} gives you a big gulp of Energy and makes your hits stronger; a bleed you start during it stays stronger for as long as that bleed lasts. {SPELL:274837} gives 5 Combo Points at once and leaves a bleed, so inside {SPELL:5217} is best when both are ready.`
  - Ik koos de zin van A boven mijn eigen versie, omdat het slot dan gelijk loopt met de nieuwe S2.
- **quizAnswer:** W-zinnen worden niet gevraagd.

### W3 — OK
- Rip duurt langer per CP; 5 CP = 24 sec (GEMETEN, Icy). "best damage for the Energy" steunt op Wowhead 13 okt (ronde A). Ik vond niets wat het tegenspreekt, maar een lege zoektocht bewijst niets.

### W4 — OK
- Bite eet extra Energy voor tot 100% meer schade (GEMETEN, DB2 22568). "50 Energy fills it" past bij beide gidsen (50+ Energy, GEMETEN). De precieze kosten 25 + 25 heeft A gemeten in de tooltip; ik heb alleen de tekst met `$s2` gezien (AFGELEID).

### W5 — OK
- Shred geeft CP. Clearcasting heeft een plaatje op het scherm (GEMETEN, overlay 510823). "lights up" klopt hier dus.

### WAOE — OK
- Primal Wrath zet Rip op alle vijanden in de buurt (GEMETEN, DB2 285381). Swipe en Rake: zie AOE.

### TERMS — OK
- Klopt en is eenvoudig. Bij Rip betekent "stronger" eigenlijk "duurt langer". Voor een beginner is dat goed genoeg (AFGELEID).

## Wat A mist of wat ik extra zag

- **Knopvolgorde S1-S5:** klopt met Icy 30 nov en Method 2 dec (GEMETEN). Geen punt.
- **AOE, MISTAKE, HERO2:** ik kom op hetzelfde oordeel uit als A (OK).
- **Frantic Frenzy:** wie dat talent neemt, ziet op de knop "Frantic Frenzy" (GEMETEN, TraitDefinition 138989). Dit is een code-punt, net als bij Incarnation. A noemde het ook. Geen tekstfout.
- **HERO1-id:** A liet "Ravage" als los woord staan. Ik stel `{SPELL:441591}` voor.
- **"Ronde B kan in het spel kijken"** (A bij HERO1): dat kan ik niet. Dat moet Rob doen. Het nieuwe voorstel werkt in beide gevallen.

## A vs B

| Sleutel | A | B eigen (vóór A) | B definitief | Eens met A? |
|---|---|---|---|---|
| IDEA | OK | OK | OK | Ja |
| S1 | FOUT | TWIJFEL | FOUT | Ja. Voorstel bijna gelijk ("first button" in plaats van "first one"). |
| S2 | TWIJFEL | TWIJFEL | TWIJFEL | Ja. Zelfde voorstel. |
| S3 | OK | OK | OK | Ja |
| S4 | OK | OK | OK | Ja |
| S5 | OK | OK | OK | Ja |
| AOE | OK | OK | OK | Ja |
| MISTAKE | OK | OK | OK | Ja |
| HERO1 | TWIJFEL | FOUT | TWIJFEL | Ja. Voorstel met `{SPELL:441591}` in plaats van het woord "Ravage". |
| HERO2 | OK | OK | OK | Ja |
| W1 | OK | OK | OK | Ja |
| W2 | TWIJFEL | TWIJFEL | TWIJFEL | Ja. Zelfde voorstel als A. |
| W3 | OK | OK | OK | Ja |
| W4 | OK | OK | OK | Ja |
| W5 | OK | OK | OK | Ja |
| WAOE | OK | OK | OK | Ja |
| TERMS | OK | OK | OK | Ja |
| quizAnswer | niet veranderen | niet veranderen | niet veranderen | Ja |
| Bronregel | bijwerken | — | bijwerken | Ja |
