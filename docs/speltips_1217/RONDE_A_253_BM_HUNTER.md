# Ronde A — speelkaart 253 Beast Mastery Hunter (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb de oude WHY-verslagen onder `docs/` bewust NIET gelezen. Mijn opdracht zegt: niets onder `docs/` lezen, behalve het
Feral-verslag (alleen voor de vorm). Ronde B kan de oude verslagen naast dit verslag leggen.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

## Uitslag

- **15 sleutels nagekeken: 14 OK, 0 FOUT, 1 TWIJFEL.**
- **FOUT:** geen.
- **TWIJFEL:** WAOE (klein: de eerste zin zegt dat jij raakt, maar je pet doet het).
- **OK:** IDEA, S1, S2, S3, S4, AOE, MISTAKE, HERO1, HERO2, W1, W2, W3, W4 en TERMS.
- **quizAnswer:** in orde. `[1] = 19574`, `[4] = 193455` en `AOE = 1264359` staan elk precies 1 keer in hun stap.
  S2 en S3 hebben geen override en maar één {SPELL}; de quiz vraagt dan 34026 en 217200 (AFGELEID uit de code).
- **Bronregel van de kaart:** die is verouderd (nu "Icy Veins 12 Oct · Method 13 Oct · Wowhead 13 Oct 2026").
  Voorstel: `"Icy Veins 30 Nov · Method 3 Dec · Wowhead 13 Oct 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` eruit). Zo staat het al bij kaart 252.
- **Notities voor ronde B (geen fout op de kaart):**
  - Bestial Wrath: DB2 en de tooltip zeggen 90 sec (1.5 min). Icy Veins en Method zeggen 30 sec. Welk talent de 60 sec
    korting geeft, heb ik NIET GEMETEN. De kaart volgt de gidsen.
  - Icy Veins spreekt zichzelf tegen over de tierset: de tekst zegt "3 stacks with Pack Leader", de prioriteitslijst zegt 4.
    De kaart zegt 4. Dat is ook het maximum (GEMETEN, tooltip 1299389). Bij 3 of bij 4: de kaart is niet fout.
  - Method zegt bij Nature's Ally "+30%" voor Barbed Shot en Cobra Shot. De tooltip van 1273126 zegt 15%. De kaart noemt geen getal.
  - Wowhead (13 okt) is nog niet bijgewerkt voor 12.1.7. Ik heb Wowhead alleen als steun gebruikt.
  - Kill Command heeft alleen 2 charges met het talent Alpha Predator (269737). MISTAKE en TERMS gaan daarvan uit. Alle drie
    de gidsen ook.
- **Wat niet op de kaart staat (geen fout):**
  - De 2-set van de tierset en de details van de 4-set (alleen "4 Cobra Fang stacks" staat erin).
  - Hoe je een Kill Command bewaart voor Howl of the Pack Leader.
  - Dat is goed voor een beginnerskaart.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, BM rotation — https://www.icy-veins.com/wow/beast-mastery-hunter-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "Reviewed for Patch 12.1.7" | Lijsten voor één doel en meer doelen, voor Pack Leader en Dark Ranger. "your first Kill Command cast after every Bestial Wrath will spawn a Stampede, a 30-ish-yard long line". "Bestial Wrath activates your Howl of the Pack Leader, causing your next Kill Command to summon a Beast". DR: "Cast Black Arrow during Withering Fire (the first 10 seconds of Bestial Wrath)" en "Cast Wailing Arrow when Withering Fire is about to expire". Changelog 24 aug: het extra beest doet zijn eigen Bestial Wrath 1,5 sec later en erft Beast Cleave niet; daarom Wild Thrash direct na Bestial Wrath. Tierset: tekst "3 stacks with Pack Leader", lijst "4 stacks". |
| Icy Veins, BM talents — https://www.icy-veins.com/wow/beast-mastery-hunter-pve-dps-spec-builds-talents | "Last Updated: Nov 30, 2026" | "Beast Mastery plays Pack Leader in all content". Dark Ranger "far behind on damage in all situations". De 3 Apex-punten heten allemaal Nature's Ally. |
| Method, Playstyle — https://www.method.gg/guides/beast-mastery-hunter/playstyle-and-rotation | "Patch 12.1.7", 3 dec 2026 | Bestial Wrath heeft een "static 30 second cooldown". Wild Thrash vervangt Multi-Shot. Wild Thrash "as your first global after Bestial Wrath". Nature's Ally: nooit 2 Kill Commands achter elkaar. |
| Method, Talents — https://www.method.gg/guides/beast-mastery-hunter/talents | "Patch 12.1.7", 3 dec 2026 | Pack Leader "Recommended" voor één doel/raid en AoE/M+. Apex 1 = extra pet bij Bestial Wrath; Apex 3 = de volgende Kill Command +30%. |
| Wowhead, BM overview en rotation — https://www.wowhead.com/guide/classes/hunter/beast-mastery/overview-pve-dps en https://www.wowhead.com/guide/classes/hunter/beast-mastery/rotation-cooldowns-pve-dps | "Updated: 2026/10/13". NIET bijgewerkt na 12.1.7 | Alleen als steun. "Pack Leader is the strongest hero tree in all situations at the moment." "Kill Command never reaches two charges ... always buffed by Nature's Ally". AoE: Barbed Shot bijna op 2 charges, Wild Thrash, Bestial Wrath "as long as Beast Cleave is active". Stampede: lijn van 30 yd, mist makkelijk. |
| Tooltips nether.wowhead.com (`/tooltip/spell/<id>`) en de tooltip-cache | opgehaald 14 dec 2026 | Kosten, cooldowns, charges en wat elk talent doet (zie Spell-ids). |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpellEffect, SpellAuraOptions, TraitDefinition) en 12.1.7.71138 (SpellCooldowns, SpellCategories) | builds 12.1.7.71423 en 12.1.7.71138 | Clientnamen, cooldowns, charge-groepen, of een buff stapelt, welke knop welke vervangt. |
| `Locales/enUS.lua` regels 2190-2205, `Modules/PlayCards.lua` regels 235-243 en `ns.GetPlayCardQuiz` (regels 577-684) | huidige werkmap | De kaartteksten, de kaartinstellingen en hoe de quiz zijn antwoord kiest. |

## Spell-ids

Alle namen hieronder zijn GEMETEN in DB2 SpellName 12.1.7.71423, tenzij er iets anders staat.

| id | Clientnaam | Op de kaart in | Wat ik verder mat (tooltip 14 dec 2026, tenzij anders) |
|---|---|---|---|
| 19574 | Bestial Wrath | S1, AOE, HERO1, HERO2, W1, W4, WAOE | Tooltip: 1.5 min cd, 800% AP directe schade, +20% schade voor 15 sec. "With Scent of Blood: grants 0 charges of Barbed Shot" (zonder dat talent). DB2 SpellCooldowns 71138: RecoveryTime 90000 (90 sec). Gidsen: 30 sec. |
| 34026 | Kill Command | S2, S4, MISTAKE, HERO1, W2, W4, TERMS | 30 Focus, 7.5 sec cd, 247.2% AP. Basis 1 charge. DB2 SpellCategories: ChargeCategory 2067. |
| 217200 | Barbed Shot | S1, S3, S4, MISTAKE, W1, W3, TERMS | 2 charges, 18 sec herladen. Bleed van 12 sec. De rest van de oude bleed gaat bij de nieuwe. Geeft Focus over 8 sec. DB2 SpellCategories: ChargeCategory 1675. |
| 193455 | Cobra Shot | S4, W4 | 35 Focus, 40 yd. "Reduces the cooldown of Kill Command by 1 sec." |
| 1264359 | Wild Thrash | AOE, WAOE | 35 Focus, 50 yd, 8 sec cd (ook DB2 SpellCooldowns: 8000). "Command your pet to thrash all enemies within 10 yds". +300% bij 2 of meer doelen (DB2 SpellEffect-rij 1275672 heeft 300). Minder schade boven 8 doelen. Talent-spell (TraitDefinition). |
| 115939 | Beast Cleave | AOE, WAOE | Na Wild Thrash raken de melee-aanvallen van je pet alle vijanden in de buurt voor 70%, 10 sec. |
| 1273043 | Nature's Ally | WAOE | Bestial Wrath roept 15 sec een Animal Companion uit je stal op. Die doet ook mee met Kill Command, Wild Thrash en Stomp. |
| 1273126 | Nature's Ally | W2 | Barbed Shot en Cobra Shot +15%. Barbed Shot, Cobra Shot en Black Arrow maken de volgende Kill Command 30% sterker. DB2 SpellEffect: triggert buff 1276720 (aura 108, waarde 30). |
| 199532 | Killer Cobra | W4 | "While Bestial Wrath is active, Cobra Shot resets the cooldown on Kill Command." |
| 466930 | Black Arrow | HERO2 | 10 Focus, 10 sec cd. Alleen als het doel boven 80% of onder 20% hp is. |
| 392060 | Wailing Arrow | HERO2 | 1400% AP op het doel en 700% AP binnen 8 yd. DB2 TraitDefinition: OverridesSpellID 0. |
| 269737 | Alpha Predator | niet op de kaart | "Kill Command now has 2 charges, and deals 15% increased damage." Talent-spell (TraitDefinition). |
| 193532 | Scent of Blood | niet op de kaart | "Activating Bestial Wrath grants 1 charge of Barbed Shot." Talent-spell (TraitDefinition). |
| 1299389 | Cobra Fang | S4 (als gewoon woord) | Item Effect (tierset). "stacking up to 4 times". De buff duurt 15 sec. |
| 471876 | Howl of the Pack Leader | HERO1 (als "a beast") | Alleen de naam gemeten. Wat het doet: zie Icy Veins hierboven. |
| 1276720 | Nature's Ally (buff) | W2 (als "that bonus") | DB2 SpellEffect: aura 108, waarde 30. Geen rij in SpellAuraOptions 71423 (de rij van 1273126 staat er wel, met CumulativeAura 0). |

## Per sleutel

Hoe de quiz werkt (GEMETEN, code `ns.GetPlayCardQuiz`, regels 577-684):
- Het antwoord is `quizAnswer[stap]`. Is die er niet, dan is het de laatste {SPELL} in de zin.
- Staat het antwoord meer dan 1 keer in de stap? Dan zoekt de code de eerste id die maar 1 keer voorkomt.
- Bij je eigen spec slaat hij spells over die je niet kent.
- De clientnaam van het antwoord wordt ook als gewoon woord weggelaten.
- Alleen S1-S4 en AOE worden gevraagd.

### IDEA — OK
"Your pets do the hard work: you send them in and keep them angry."
- Klopt het? Ja. Kill Command, Wild Thrash en Beast Cleave laten je pet het werk doen (GEMETEN, tooltips).
- Is het nog het advies? Ja. Alle gidsen draaien om Kill Command, Barbed Shot en Bestial Wrath (GEMETEN).
- Niet in de quiz.

### S1 — OK
"{SPELL:19574} every time it is ready, about every 30 seconds. Fire a {SPELL:217200} just before it."
- **Klopt het?**
  - "About every 30 seconds": Method zegt "static 30 second cooldown" (GEMETEN, 3 dec). Icy Veins rekent ook met 30 sec (GEMETEN, 30 nov).
  - Let op: DB2 SpellCooldowns en de tooltip zeggen 90 sec (GEMETEN). Welk talent het 30 sec maakt, is NIET GEMETEN. Ronde B kan dat nakijken.
- **Is het nog het advies?** Ja.
  - Icy Veins: Barbed Shot als Bestial Wrath bijna klaar is, dan Bestial Wrath on cooldown (GEMETEN).
  - Wowhead (oud): Barbed Shot als Bestial Wrath binnen 3 sec komt (GEMETEN).
- **quizAnswer:** `[1] = 19574` staat 1 keer in S1. 217200 ook 1 keer. Werkt (AFGELEID uit de code).

### S2 — OK
"{SPELL:34026} whenever it is ready, but put another shot between two of them."
- **Klopt het?** Ja. Nature's Ally (1273126): Barbed Shot, Cobra Shot en Black Arrow maken de volgende Kill Command 30% sterker (GEMETEN, tooltip). De buff stapelt niet (AFGELEID: geen SpellAuraOptions-rij voor 1276720; positieve controle: de rij van 1273126 staat er wel).
- **Is het nog het advies?** Ja. Method: nooit 2 Kill Commands achter elkaar (GEMETEN). Wowhead: "always buffed by Nature's Ally" (GEMETEN, oud).
- **quizAnswer:** geen override. Er staat maar één {SPELL}, dus de quiz vraagt 34026 (AFGELEID uit de code).

### S3 — OK
"{SPELL:217200} before it reaches 2 charges: the bleed grows and it gives Focus."
- **Klopt het?** Ja. 2 charges; de rest van de oude bleed gaat bij de nieuwe; Focus over 8 sec (GEMETEN, tooltip).
- **Is het nog het advies?** Ja. Icy Veins en Wowhead: Barbed Shot als hij bijna op 2 charges staat (GEMETEN).
- **quizAnswer:** geen override. De quiz vraagt 217200 (AFGELEID uit de code).

### S4 — OK
"Nothing else ready? {SPELL:193455}. It also brings {SPELL:34026} back sooner. With the 4-piece tier set at 4 Cobra Fang stacks, it even goes before {SPELL:217200}."
- **Klopt het?**
  - Cobra Shot haalt 1 sec van Kill Command af (GEMETEN, tooltip 193455).
  - Cobra Fang stapelt tot 4 (GEMETEN, tooltip 1299389).
- **Is het nog het advies?** Ja.
  - Icy Veins: de prioriteitslijst zegt Cobra Shot met 4 stacks vóór Barbed Shot (GEMETEN). De tekst over de tierset zegt "3 stacks with Pack Leader" (GEMETEN). Icy Veins spreekt zichzelf dus tegen. Met 4 stacks is de kaart in beide gevallen juist (AFGELEID).
  - Method zegt "max" stacks; Wowhead zegt "if active" (GEMETEN).
- **quizAnswer:** `[4] = 193455` staat 1 keer in S4. Het woord "Cobra" in "Cobra Fang" is niet de naam "Cobra Shot", dus dat blijft staan (AFGELEID uit de code).

### AOE — OK
"{SPELL:1264359} whenever it is ready, and right after {SPELL:19574}: with the {SPELL:115939} talent your pets then hit every enemy."
- **Klopt het?** Ja. Na Wild Thrash raken de melee-aanvallen van je pet 10 sec alle vijanden in de buurt (GEMETEN, tooltip 115939).
- **Is het nog het advies?** Ja.
  - Method: Wild Thrash "as your first global after Bestial Wrath" (GEMETEN, 3 dec).
  - Icy Veins changelog 24 aug: het extra beest erft Beast Cleave niet, dus Wild Thrash direct na Bestial Wrath (GEMETEN).
  - Wowhead (oud) zet het andersom: Bestial Wrath "as long as Beast Cleave is active" (GEMETEN). Dat is van vóór 12.1.7. Ik volg Icy Veins en Method.
- **quizAnswer:** `AOE = 1264359` staat 1 keer. 19574 en 115939 ook 1 keer. Werkt (AFGELEID uit de code).

### MISTAKE — OK
"Letting {SPELL:217200} or {SPELL:34026} sit at 2 charges: that is free damage thrown away."
- **Klopt het?** Ja. Barbed Shot heeft 2 charges. Kill Command heeft 2 charges met Alpha Predator (GEMETEN, tooltips 217200 en 269737).
- **Is het nog het advies?** Ja. Icy Veins en Wowhead letten op "about to reach 2 charges" (GEMETEN).
- Niet in de quiz.

### HERO1 — OK
"Pack Leader (best this season): after {SPELL:19574}, {SPELL:34026} calls a beast and a Stampede. Aim that line through the pack."
- **Klopt het?** Ja. Icy Veins: "Bestial Wrath activates your Howl of the Pack Leader, causing your next Kill Command to summon a Beast. In addition, your first Kill Command inside Bestial Wrath will also launch a Stampede" (GEMETEN). De lijn is ongeveer 30 yd en moet je richten (Icy Veins en Wowhead, GEMETEN).
- **Is het nog het advies?** Ja. "Best this season": Icy Veins "Pack Leader in all content", Method "Recommended", Wowhead "strongest hero tree in all situations" (alle drie GEMETEN).
- Niet in de quiz.

### HERO2 — OK
"Dark Ranger: {SPELL:466930} whenever you can in the first 10 seconds of {SPELL:19574}; end that window with {SPELL:392060}."
- **Klopt het?** Ja. Icy Veins: "Cast Black Arrow during Withering Fire (the first 10 seconds of Bestial Wrath)" en "Cast Wailing Arrow when Withering Fire is about to expire" (GEMETEN, 30 nov).
- "Whenever you can" past: Black Arrow werkt normaal alleen boven 80% of onder 20% hp (GEMETEN, tooltip). Icy Veins rotation: "the Bestial Wrath button gives you a Black Arrow proc" (GEMETEN). Een talents-pagina (Icy Veins of Method; welke van de twee heb ik niet genoteerd): Withering Fire "massively buffs" Black Arrow in Bestial Wrath (GEMETEN). Of Black Arrow in Withering Fire ook tussen 20% en 80% werkt, heb ik NIET GEMETEN.
- Dat de Bestial Wrath-knop Wailing Arrow wordt, zeggen Icy Veins en Method (GEMETEN). In DB2 TraitDefinition gebeurt dat niet (OverridesSpellID 0, GEMETEN); hoe het dan wel gaat, is NIET GEMETEN. Voor de tekst maakt dat niet uit.
- Niet in de quiz.

### W1 — OK
"{SPELL:19574} makes you and your pets hit harder for a while, and it hands you an extra {SPELL:217200}. Fire one just before, so the extra one has room and is not lost."
- **Klopt het?** Ja.
  - +20% schade voor 15 sec (GEMETEN, tooltip 19574).
  - De extra Barbed Shot komt van het talent Scent of Blood: "Activating Bestial Wrath grants 1 charge of Barbed Shot" (GEMETEN, tooltip 193532). Zonder dat talent: "grants 0 charges" (GEMETEN, tooltip 19574).
- **Is het nog het advies?** Ja (zie S1).
- **Optioneel (Engels), zodat de speler weet waar het vandaan komt:**
  `{SPELL:19574} makes you and your pets hit harder for a while, and it hands you an extra {SPELL:217200} ({SPELL:193532} talent). Fire one just before, so the extra one has room and is not lost.`
  Of Scent of Blood in elke aanbevolen build zit, heb ik NIET GEMETEN.

### W2 — OK
"{SPELL:34026} sends your pet in for one of your biggest hits. Your other shots make the next {SPELL:34026} hit harder ({SPELL:1273126} talent), but that bonus does not pile up, so using {SPELL:34026} twice in a row wastes it."
- **Klopt het?** Ja. Zie S2. 1273126 is het juiste id voor dit deel van Nature's Ally (GEMETEN, tooltip). "Does not pile up" is AFGELEID (geen SpellAuraOptions-rij voor buff 1276720).
- **Let op:** 1273043 (WAOE) en 1273126 (W2) heten in de client allebei "Nature's Ally" (GEMETEN). Dat klopt met het spel; de speler ziet twee keer dezelfde naam voor twee delen van één Apex-talent.
- Niet in de quiz.

### W3 — OK
"{SPELL:217200} makes the enemy bleed and gives you Focus for 8 seconds. Shooting again adds what was left of the old bleed to the new one, and at 2 charges it stops reloading, so keep using it."
- **Klopt het?** Ja. Focus over 8 sec, de rest van de bleed gaat mee, 2 charges (GEMETEN, tooltip). "Stops reloading at 2 charges" is hoe charges werken (AFGELEID).
- Niet in de quiz.

### W4 — OK
"{SPELL:193455} is your filler shot and makes {SPELL:34026} ready sooner. During {SPELL:19574} it can even make {SPELL:34026} ready right away ({SPELL:199532} talent)."
- **Klopt het?** Ja. Cobra Shot: -1 sec op Kill Command (GEMETEN, tooltip 193455). Killer Cobra: "While Bestial Wrath is active, Cobra Shot resets the cooldown on Kill Command" (GEMETEN, tooltip 199532).
- Niet in de quiz.

### WAOE — TWIJFEL
"{SPELL:1264359} hits every enemy near you once. With the {SPELL:115939} talent, your pets' bites then hit every enemy near them for a short while. With {SPELL:115939} and {SPELL:1273043}, a {SPELL:1264359} right after {SPELL:19574} also spreads the big hit of the extra beast to the whole group."
- **Wat niet klopt (klein):** de eerste zin. Wild Thrash: "Command your pet to thrash all enemies within 10 yds" (GEMETEN, tooltip). Je pet doet het, rond de pet. Jij kunt op 50 yd staan (GEMETEN). "Near you" zet een beginner op het verkeerde been: hij denkt dat hij zelf dichtbij moet staan (AFGELEID).
- **Wat wel klopt:**
  - Beast Cleave: de melee-aanvallen van je pet raken 10 sec iedereen in de buurt (GEMETEN, tooltip 115939).
  - 1273043 roept bij Bestial Wrath een extra beest op (GEMETEN, tooltip). Icy Veins changelog 24 aug: dat beest doet zijn Bestial Wrath-hit 1,5 sec later en erft Beast Cleave niet. Daarom Wild Thrash direct na Bestial Wrath (GEMETEN).
- **Voorstel (Engels), alleen de eerste zin anders:**
  `{SPELL:1264359} makes your pet hit every enemy near it once. With the {SPELL:115939} talent, your pets' bites then hit every enemy near them for a short while. With {SPELL:115939} and {SPELL:1273043}, a {SPELL:1264359} right after {SPELL:19574} also spreads the big hit of the extra beast to the whole group.`
- Niet in de quiz.

### TERMS — OK
"Charges: some buttons can be saved up, like arrows in a quiver. {SPELL:217200} and {SPELL:34026} hold 2 each. While both are full, no new one is loading, and that time is lost."
- **Klopt het?** Ja, met één voetnoot.
  - Barbed Shot: 2 charges (GEMETEN, tooltip).
  - Kill Command: basis 1 charge; met Alpha Predator 2 (GEMETEN, tooltip 269737: "Kill Command now has 2 charges").
  - Alle drie de gidsen spelen met 2 charges Kill Command (GEMETEN). Dat Alpha Predator in elke aanbevolen build zit, is AFGELEID uit die gidsteksten, niet uit een build-string.
- Niet in de quiz.
