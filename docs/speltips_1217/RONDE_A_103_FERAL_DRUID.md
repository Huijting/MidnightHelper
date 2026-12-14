# Ronde A — speelkaart 103 Feral Druid (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb `docs/WHY_DRUID_2026-10-11.md` bewust NIET gelezen. Mijn opdracht zegt: niets onder `docs/` lezen.
Ronde B kan dat stuk naast dit verslag leggen.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

## Uitslag

- **17 sleutels nagekeken: 13 OK, 1 FOUT, 3 TWIJFEL.**
- **FOUT:** S1.
- **TWIJFEL:** S2, HERO1 en W2.
- **OK:** IDEA, S3, S4, S5, AOE, MISTAKE, HERO2, W1, W3, W4, W5, WAOE en TERMS.
- **quizAnswer:** dit hoeft niet te veranderen als S1 de voorgestelde zin krijgt. Nu werkt `quizAnswer[1] = 106951` niet. 106951 staat twee keer in S1. Daardoor vraagt de quiz Incarnation of Convoke en niet Berserk (zie S1).
- **Bronregel van de kaart:** die is verouderd. Voorstel: `"Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }`. Zo staat het al bij kaarten 62-65 en 71-73.
- **Wat niet op de kaart staat (geen fout):**
  - Chomp: Icy Veins zegt "on cooldown", Method zegt "you should never take it".
  - De naam Frantic Frenzy.
  - Moonfire met Lunar Inspiration.
  - Dat is goed voor een beginnerskaart. De gidsen zijn het daar niet over eens, of het is een keuze-talent (DB2 TraitNode 82108 = Lunar Inspiration of Chomp, GEMETEN).

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Feral rotation — https://www.icy-veins.com/wow/feral-druid-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | Volgorde voor één doel en voor meerdere doelen. Berserk "Always cast alongside Tiger's Fury". Feral Frenzy "Always cast during Tiger's Fury". Incarnation is een "weaker pick in Season 2". Hero: raid Wildstalker, M+ Druid of the Claw. |
| Method, Playstyle — https://www.method.gg/guides/feral-druid/playstyle-and-rotation | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" | Tiger's Fury en Berserk on cooldown. "Feral Frenzy / Frantic Frenzy - use off cooldown without caring about TF". Ferocious Bite met Apex meteen. Rip op 5 CP. Ferocious Bite op 5 CP en 50 energy. AoE: Primal Wrath, Swipe en Rake. |
| Method, Talents — https://www.method.gg/guides/feral-druid/talents | zelfde pagina-datum, 2 dec 2026 | "Convoke The Spirits vs Incarnation: Avatar Of Ashamane: Both are equally viable". "In single target, currently neither has any direct gameplay impact" (hero). "Ravage is an enhanced Ferocious Bite". M+ kiest Frantic Frenzy. |
| Wowhead, Feral rotation — https://www.wowhead.com/guide/classes/druid/feral/rotation-cooldowns-pve-dps | "Updated: 2026/10/13". NIET bijgewerkt na 12.1.7 | Alleen als steun gebruikt. Feral Frenzy "with TF active". Rip, Rake en Moonfire zijn het zuinigst met energy. Bleeds in TF blijven sterker "for the entire duration". |
| Tooltips nether.wowhead.com (`/tooltip/spell/<id>`) | opgehaald 14 dec 2026 | Kosten, cooldowns en "Awards ... combo point" (zie Spell-ids). |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpellEffect, SpellActivationOverlay, TraitDefinition, TraitNode) | build 12.1.7.71423 | Clientnamen, welke knop welke vervangt, wat oplicht en keuze-knopen. |
| `Modules/PlayCards.lua` regels 175-182, 474, 485 en 566-720 | huidige werkmap | De kaartinstellingen en hoe de quiz zijn antwoord kiest. |

## Spell-ids

Alle namen hieronder zijn GEMETEN in DB2 SpellName 12.1.7.71423, tenzij er iets anders staat.

| id | Clientnaam | Op de kaart in | Wat ik verder mat (tooltip 14 dec 2026, tenzij anders) |
|---|---|---|---|
| 106951 | Berserk | S1, W1 | 15 sec, 3 min cd. Geeft +1 CP elke 1,5 sec. CP-makers geven +1 CP. +15% schade. |
| 5217 | Tiger's Fury | S1, S2, W1, W2 | 30 sec cd. Geeft 50 Energy. +15% schade, en bleeds blijven sterker "for their full duration". |
| 391528 | Convoke the Spirits | S1, W1 | 4 sec channel, 2 min cd, 16 spells. Ook heals, "favoring your current shapeshift form". |
| 102543 | Incarnation: Avatar of Ashamane | S1 | Neemt de plek van 106951 in (DB2 TraitDefinition 108183). Zit in dezelfde keuze-knoop als Convoke (TraitNode 82114, type 2). |
| 274837 | Feral Frenzy | S2, W2 | 45 sec cd, 30 sec met Focused Frenzy (1244544). "Awards 5 combo points". Laat een bleed achter. |
| 1822 | Rake | S3, AOE, W3, WAOE | 35 Energy. Bleed van 15 sec. "Awards 1 combo point". |
| 1079 | Rip | S3, S4, AOE, MISTAKE, W3, W4, WAOE, TERMS | 20 Energy, 1-5 CP. "Lasts longer per combo point". |
| 22568 | Ferocious Bite | S4, MISTAKE, HERO1, W4, TERMS | 25 Energy. Kan tot 25 extra Energy eten voor tot +100% schade. |
| 5221 | Shred | S5, AOE, W5 | 40 Energy. "Awards 1 combo point". |
| 285381 | Primal Wrath | AOE, WAOE | Rip op alle vijanden binnen 10 yd. "Lasts longer per combo point". |
| 213764 | Swipe | AOE, WAOE | "Awards 1 combo point" (Feral). |
| 1243807 | Frantic Frenzy | niet op de kaart | 25 Energy, 45 sec cd. 5 klauwen op vijanden dichtbij. "Awards 5 combo points". Neemt de plek van 274837 in (TraitDefinition 138989). Zit in dezelfde keuze-knoop als Focused Frenzy (TraitNode 82111). |
| 441591 | Ravage | HERO1 (als gewoon woord) | DB2 SpellEffect: aura 441585 (type 332) zet knop 22568 om naar 441591. Talent-tooltip 441583: "Your auto-attacks have a chance to make your next Ferocious Bite become Ravage". |
| 135700 | Clearcasting | W5 (als gewoon woord) | Komt van Omen of Clarity 16864 (SpellEffect). Tooltip 16864: de volgende Shred of Swipe kost geen Energy. Oplicht-rij 1899: Overlay 510823 = plaatje op het scherm. |
| 391882 | Apex Predator's Craving | S4 (als gewoon woord) | Aura (komt van 391881, SpellEffect). Effect 108 -100 = kost niets. Oplicht-rij 4239: knop-gloed (mask_3 = 4096). |

## Per sleutel

Hoe de quiz werkt (GEMETEN, code `ns.GetPlayCardQuiz`, regels 566-679):
- Het antwoord is `quizAnswer[stap]`. Is die er niet, dan is het de laatste {SPELL} in de zin.
- Staat het antwoord twee keer in de stap? Dan loopt de code de ids van achter naar voor. Hij pakt de eerste die maar één keer voorkomt.
- Bij je eigen spec op max level slaat hij spells over die je niet kent.
- Alleen S1-S5 en AOE worden gevraagd.

### IDEA — OK
"Build Combo Points with your claws, then spend 5 at once on bleeds and big bites."
- Klopt het? Ja.
  - Shred, Rake en Swipe geven elk 1 CP (GEMETEN, tooltips).
  - Rip en Ferocious Bite geven CP uit (GEMETEN, tooltips).
- Is het nog het advies? Ja. Icy Veins zegt Rip en Bite op 5 CP. Method zegt "always have 5 combo points" (GEMETEN).
- Niet in de quiz.

### S1 — FOUT
"Your big moment: {SPELL:106951} together with {SPELL:5217}, and {SPELL:391528} in the same window. Took {SPELL:102543} instead? It replaces {SPELL:106951}: same moment."
- **Wat klopt:**
  - Berserk samen met Tiger's Fury. Icy Veins: "Always cast alongside Tiger's Fury". Method: "Berserk on cooldown" (beide GEMETEN).
  - Convoke in hetzelfde venster. Icy Veins: "line up with Berserk and TF" (GEMETEN).
  - Incarnation neemt de plek van Berserk in (GEMETEN, DB2 TraitDefinition 108183).
- **Probleem 1, de quiz (AFGELEID uit de code):**
  - `quizAnswer[1] = 106951` werkt nooit, want 106951 staat twee keer in S1.
  - De code pakt dan een andere spell: Incarnation als je die kent of als het niet je eigen spec is, anders Convoke.
  - De vraag gaat dus nooit over Berserk, terwijl dat wel de bedoeling is.
- **Probleem 2, de inhoud:**
  - Incarnation is een keuze TEGEN Convoke, niet tegen Berserk. Ze zitten in dezelfde keuze-knoop (GEMETEN, DB2 TraitNode 82114, type 2). Method noemt de builds "DoTC Convoke + Rake" en "DoTC Incarn + Swipe" en zegt "Both are equally viable" (GEMETEN).
  - Wie Incarnation neemt, heeft dus geen Convoke. De zin noemt Convoke toch als knop voor hetzelfde moment. Een beginner gaat zoeken naar een knop die hij niet heeft (AFGELEID).
- **Voorstel (Engels):**
  `Your big moment: {SPELL:106951} together with {SPELL:5217}, and {SPELL:391528} in the same window. Took {SPELL:102543} instead of {SPELL:391528}? It takes the place of the first one: same moment.`
- **quizAnswer:** niet veranderen. 106951 staat nu één keer in de zin, dus `quizAnswer[1] = 106951` gaat werken. De vraag wordt dan: "Your big moment: ______ together with Tiger's Fury ..." (AFGELEID uit de code).
- **Let op:**
  - Een speler met Incarnation ziet op zijn knop Incarnation, maar de kaart en de keuzes tonen "Berserk". `Expand` gebruikt `C_Spell.GetSpellName(id)` zonder de vervangende spell (GEMETEN, code regels 474 en 485).
  - De code ziet 106951 als bekend via `IsSpellKnownOrOverridesKnown` (AFGELEID uit de naam van die API). In het spel NIET GEMETEN.

### S2 — TWIJFEL
"{SPELL:5217} on cooldown. {SPELL:274837} while {SPELL:5217} is running."
- **Klopt het?**
  - Tiger's Fury on cooldown: ja. Icy Veins en Method zeggen dat allebei (GEMETEN).
  - Feral Frenzy geeft 5 CP (GEMETEN, tooltip).
- **Is het nog het advies? Daar zijn de gidsen het niet over eens:**
  - Icy Veins (30 nov): "Always cast during Tiger's Fury" (GEMETEN).
  - Wowhead (13 okt, oud): "with TF active" (GEMETEN).
  - Method (2 dec): "Feral Frenzy / Frantic Frenzy - use off cooldown without caring about TF" (GEMETEN).
- **Waarom dit een beginner kan laten wachten:**
  - Met Focused Frenzy heeft Feral Frenzy een cd van 30 sec, net als Tiger's Fury. Dan lopen ze vanzelf gelijk (AFGELEID uit de tooltips).
  - Wie Frantic Frenzy neemt (Method: M+), heeft 45 sec cd tegen 30 sec voor Tiger's Fury (GEMETEN). Dan laat "while TF is running" hem soms wachten met een knop die klaar is (AFGELEID).
- **Ook:** een Frantic-speler ziet op zijn knop "Frantic Frenzy". De kaart toont "Feral Frenzy", omdat `Expand` de vervangende spell niet opzoekt (GEMETEN in de code; dat de knop omdraait is GEMETEN in DB2 TraitDefinition 138989). Dat is een code-punt, geen tekst-punt.
- **Voorstel (Engels):**
  `{SPELL:5217} on cooldown. {SPELL:274837} on cooldown too, inside {SPELL:5217} when both are ready.`
- **quizAnswer:** niet veranderen.
  - Nu staat 5217 twee keer in de stap, dus de code kiest al 274837. Dat blijft zo (AFGELEID uit de code).
  - Wie het netjes wil, zet `quizAnswer[2] = 274837`. Dat is niet nodig.

### S3 — OK
"Keep {SPELL:1822} and {SPELL:1079} on the target. {SPELL:1079} wants 5 Combo Points."
- **Klopt het?** Ja. Rake en Rip zijn bleeds. Rip duurt langer per CP (GEMETEN, tooltips).
- **Is het nog het advies?** Ja. Icy Veins zegt Rip op 5 CP en Rake. Method zegt Rip op 5 CP (GEMETEN).
- **Quiz:** 1079 staat twee keer, dus de code vraagt 1822 Rake (AFGELEID uit de code). Dat is een goede vraag.

### S4 — OK
"5 Combo Points and {SPELL:1079} is up: {SPELL:22568}. Wait for 50 Energy first. A free one lit up (Apex Predator's Craving talent)? Press it right away."
- **Klopt het?**
  - Een volle Bite is 25 + 25 = 50 Energy (GEMETEN, tooltip 22568).
  - Apex geeft een gratis Bite (GEMETEN, DB2 391882: effect 108 -100).
  - De knop gloeit (GEMETEN, oplicht-rij 4239 met knop-gloed). Hoe het er in het spel uitziet is NIET GEMETEN.
- **Is het nog het advies?** Ja.
  - Icy Veins: Bite met Apex eerst, Bite op 5 CP met Rip, "Try to have 50+ Energy".
  - Method: Bite met Apex meteen, Bite op 5 CP en 50 energy (GEMETEN).
  - "Wait for 50 Energy" is dus geen verkeerd wachten.
- **Quiz:** de laatste {SPELL} is 22568 en die staat er één keer. Goed.

### S5 — OK
"Nothing else? {SPELL:5221} for Combo Points."
- **Klopt het?** Ja. Shred geeft 1 CP (GEMETEN, tooltip).
- **Is het nog het advies?** Ja. Shred is de laatste regel in de lijst van Icy Veins (GEMETEN).
- **Quiz:** 5221. Goed.

### AOE — OK
"With the {SPELL:285381} talent: use it instead of {SPELL:1079}. {SPELL:213764} instead of {SPELL:5221}. Put {SPELL:1822} on several enemies."
- **Klopt het?** Ja.
  - Primal Wrath legt Rip op alle vijanden binnen 10 yd (GEMETEN, tooltip).
  - Swipe geeft 1 CP (GEMETEN, tooltip, 14 dec 2026).
- **Is het nog het advies?** Ja.
  - Method AoE: Primal Wrath, Swipe en Rake. Brutal Slash is weg.
  - Icy Veins AoE: Primal Wrath, Rake en Swipe.
  - Method over Wildstalker in M+: "rake-spreading isn't a choice but a necessity" (alles GEMETEN).
- **Quiz:** `quizAnswer.AOE = 285381` staat er één keer in. Goed. Wie Primal Wrath niet heeft (eigen spec, max level), krijgt deze vraag niet (AFGELEID uit de code).

### MISTAKE — OK
"Pressing {SPELL:22568} before {SPELL:1079} is on the target. Your bleeds fall off and your damage drops."
- **Klopt het?** Ja.
  - Icy Veins zet Rip boven Bite.
  - Wowhead noemt Rip een van de zuinigste spells voor energy (GEMETEN; Wowhead is van 13 okt).
- **Is het nog het advies?** Ja (AFGELEID uit de volgorde in beide gidsen).
- Niet in de quiz.

### HERO1 — TWIJFEL
"Druid of the Claw: Ravage lights up in place of {SPELL:22568}. Press it at 5 Combo Points and 50 Energy."
- **Wat klopt:**
  - Ravage komt op de plek van Ferocious Bite (GEMETEN, DB2 SpellEffect 441585 type 332: 22568 wordt 441591).
  - Ravage komt "now and then": "Your auto-attacks have a chance ..." (GEMETEN, tooltip 441583). Method zegt ook: "Ravage procs off of attacks" en "free Ravage proc from Tiger's Fury".
  - 5 CP en 50 Energy: Method zegt "Ravage is an enhanced Ferocious Bite". Icy Veins zet "Ravage/FB" op dezelfde plek. Ravage eet ook tot 25 extra Energy (GEMETEN, tooltip).
- **Wat ik niet kon meten:**
  - "lights up" is NIET GEMETEN. Er is geen oplicht-rij in SpellActivationOverlay voor 441583, 441585, 441591, 441602 of 441605.
  - Ter controle zocht ik met dezelfde zoekopdracht ook 391882 (Apex). Die vond ik wel. Het zoeken werkt dus.
  - De knop verandert wel van plaatje. Of hij ook gloeit, weet ik niet. Een beginner kan wachten op een gloed die niet komt (AFGELEID).
- **Voorstel (Engels):**
  `Druid of the Claw: now and then {SPELL:22568} turns into Ravage. Press it at 5 Combo Points and 50 Energy.`
- **Quiz:** HERO wordt niet gevraagd. quizAnswer verandert niet.
- **Ronde B:** kan in het spel kijken of de Ravage-knop gloeit. Gloeit hij wel, dan is de oude zin OK.

### HERO2 — OK
"Wildstalker: no new buttons. Play the steps above."
- **Klopt het?** Ja, voor zover ik kon meten. Method: "In single target, currently neither has any direct gameplay impact" (GEMETEN).
- Een eigen Wildstalker-knop heb ik niet gezocht en dus ook niet gevonden (NIET GEMETEN).
- Wat Wildstalker in M+ vraagt (Rake op veel doelen) staat al in AOE (GEMETEN, Method).
- Niet in de quiz.

### W1 — OK
"{SPELL:106951} makes all your hits stronger and hands you extra Combo Points for a while, and {SPELL:5217} adds its own boost on top. With the {SPELL:391528} talent you fire a quick burst of free attacks, so it does the most when both boosts are on."
- **Klopt het?** Ja.
  - Berserk: +15% schade, extra CP, 15 sec (GEMETEN, tooltip).
  - Tiger's Fury: +15% (GEMETEN, tooltip).
  - Convoke: 16 spells in 4 sec (GEMETEN, tooltip).
- **Kleine punten:**
  - Convoke werpt ook heals, dus "attacks" is wat simpel. Dat is goed genoeg voor een beginner.
  - Dat het "free" is, staat niet letterlijk in de tooltip (AFGELEID).
  - Met de nieuwe S1 past W1 nog steeds.

### W2 — TWIJFEL
"{SPELL:5217} gives you a big gulp of Energy and makes your hits stronger; a bleed you start during it stays stronger until it ends. {SPELL:274837} gives 5 Combo Points at once and leaves a bleed, so start it inside {SPELL:5217}."
- **Wat klopt:**
  - 50 Energy en +15% (GEMETEN, tooltip 5217).
  - Feral Frenzy geeft 5 CP en een bleed (GEMETEN, tooltip 274837).
- **Twijfel 1:**
  - "until it ends" kan slaan op Tiger's Fury of op de bleed.
  - Tooltip 5217 zegt "for their full duration". Wowhead zegt "for the entire duration ... even when you no longer have the buff active" (GEMETEN).
  - Het gaat dus om de bleed. Een beginner kan denken dat het voordeel stopt als Tiger's Fury stopt (AFGELEID).
- **Twijfel 2:** "so start it inside Tiger's Fury" heeft dezelfde spanning als bij S2. Method zegt "without caring about TF" (GEMETEN).
- **Voorstel (Engels):**
  `{SPELL:5217} gives you a big gulp of Energy and makes your hits stronger; a bleed you start during it stays stronger for as long as that bleed lasts. {SPELL:274837} gives 5 Combo Points at once and leaves a bleed, so inside {SPELL:5217} is best when both are ready.`
- **Quiz:** W-zinnen worden niet gevraagd. quizAnswer verandert niet.

### W3 — OK
"{SPELL:1822} and {SPELL:1079} are bleeds: they keep hurting on their own, and they are your best damage for the Energy you pay. {SPELL:1079} lasts longer for every Combo Point you spend, so with 5 it lasts longest."
- **Klopt het?** Ja.
  - Rip "Lasts longer per combo point" (GEMETEN, tooltip).
  - Rip en Rake zijn het zuinigst met energy (GEMETEN, Wowhead 13 okt). Die bron is ouder dan 12.1.7. Ik vond niets dat het tegenspreekt, maar een lege zoektocht bewijst niets.

### W4 — OK
"{SPELL:22568} can eat extra Energy to hit up to twice as hard, and 50 Energy fills it all the way. Only use it once {SPELL:1079} is safely on, because the bleed is worth more."
- **Klopt het?** Ja.
  - Tot 25 extra Energy voor tot +100%. 25 + 25 = 50 (GEMETEN, tooltip 22568; Wowhead zegt hetzelfde).
  - Rip eerst: zie MISTAKE.

### W5 — OK
"{SPELL:5221} is your main way to earn Combo Points: one for every hit. Now and then Clearcasting lights up and makes the next one free."
- **Klopt het?** Ja.
  - Shred geeft 1 CP (GEMETEN, tooltip).
  - Omen of Clarity geeft Clearcasting. Dan kost de volgende Shred geen Energy (GEMETEN, tooltip 16864 en SpellEffect).
  - Clearcasting heeft een plaatje op het scherm (GEMETEN, oplicht-rij 1899, Overlay 510823). "lights up" klopt hier dus.

### WAOE — OK
"If you took {SPELL:285381}, it puts a {SPELL:1079} bleed on every enemy around you in one press. {SPELL:213764} hits them all at once for a Combo Point, and every extra {SPELL:1822} is one more bleed ticking away."
- **Klopt het?** Ja.
  - Primal Wrath legt Rip op alle vijanden binnen 10 yd (GEMETEN).
  - Swipe geeft 1 CP (GEMETEN).
  - Rake is een bleed (GEMETEN).

### TERMS — OK
"Combo Points are the little points your claw attacks collect, up to 5. A finisher like {SPELL:1079} or {SPELL:22568} spends them all at once: more points means a stronger finisher. Energy pays for every attack and fills up again by itself."
- **Klopt het?** Ja.
  - Rip gebruikt 1-5 CP (GEMETEN, tooltip). "up to 5" is AFGELEID daaruit.
  - Bij Rip betekent "stronger" eigenlijk "duurt langer", dus meer schade in totaal. Voor een beginner is dat goed genoeg (AFGELEID).
