# Ronde A — speelkaart 258 Shadow Priest (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb de oude WHY-verslagen onder `docs/` bewust NIET gelezen. Mijn opdracht zegt: niets onder `docs/` lezen, behalve het
BM Hunter-verslag (alleen voor de vorm). Ronde B kan de oude verslagen naast dit verslag leggen.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

## Uitslag

- **15 sleutels nagekeken: 13 OK, 1 FOUT, 1 TWIJFEL.**
- **FOUT:** S3. {SPELL:335467} staat er 2 keer in. De quiz slaat het antwoord dan stil over en vraagt {SPELL:228260}
  (Voidform). Dat is dezelfde vraag als S2. De inhoud van S3 klopt wel.
- **TWIJFEL:** TERMS (klein). "does not drain in a fight" kon ik NIET METEN. De rest van TERMS klopt.
- **OK:** IDEA, S1, S2, S4, AOE, MISTAKE, HERO1, HERO2, W1, W2, W3, W4 en WAOE.
- **Voorstel S3 (enUS):**
  `Spend Insanity on {SPELL:335467} before the bar is full, or when it is about to run out on the target. During {SPELL:228260}: every time you can.`
  Nu staat 335467 er precies 1 keer in. De clientnaam "Shadow Word: Madness" staat er ook niet als gewoon woord in
  ("it" in de plaats). De betekenis blijft gelijk. `quizAnswer[3] = 335467` kan dan blijven staan.
- **quizAnswer:**
  - `[1] = 589`: staat 1 keer in S1. In orde.
  - `[2] = 228260`: staat 1 keer in S2. In orde.
  - `[3] = 335467`: staat 2 keer in S3. FOUT (zie boven). Na het voorstel in orde.
  - S4 en AOE hebben geen override. De quiz vraagt dan de laatste {SPELL}: 15407 (Mind Flay) en 34914 (Vampiric Touch).
    Beide staan 1 keer in hun stap (AFGELEID uit de code).
  - Na de fix vraagt de quiz 5 verschillende spells: SW:Pain, Voidform, SW:Madness, Mind Flay, Vampiric Touch (AFGELEID).
  - De commentaarregel in PlayCards.lua ("S3 ends on Voidform") moet dan mee: bijvoorbeeld "S3 asks Shadow Word: Madness".
  - De andere talen: of hun PLAYCARD_258_S3 ook 2 keer {SPELL:335467} heeft, heb ik NIET GEMETEN. Ik heb alleen enUS gelezen.
    Waarschijnlijk wel, want vertalingen volgen de enUS-tekst (AFGELEID). De bouwchat moet dat nakijken.
- **Bronregel van de kaart:** die is verouderd (nu "Method 27 Aug · Wowhead 12 Aug · Icy Veins 11 Aug 2026").
  Voorstel: `source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` eruit).
- **Notities voor ronde B (geen fout op de kaart):**
  - Spell 335467 heet in 12.1.7 "Shadow Word: Madness" (vroeger Devouring Plague). GEMETEN in DB2 SpellName 71423.
    De kaart gebruikt {SPELL:335467}, dus de naam komt goed.
  - HERO1 zegt "When {SPELL:391403} lights up, cast it." Alle drie de gidsen voegen toe: "if Shadow Word: Madness is
    active". Wie S3 volgt, heeft SW:Madness bijna altijd op het doel (AFGELEID). Voor een beginner vind ik het niet fout.
  - HERO1: Halo heeft 1 min cooldown, Voidform 2 min (beide GEMETEN, tooltip). "On cooldown, just before Voidform" klopt
    dus maar bij de helft van de Halo's. Wowhead en Icy Veins zetten Halo net boven Voidform in de lijst. Niet fout.
  - Wowhead (13 okt) zegt "Updated: 2026/10/13". Dat is ná 18 aug, maar vóór Icy Veins en Method. Ik heb Wowhead als
    steun gebruikt. De lijsten zijn bijna gelijk aan Icy Veins.
  - Voor Mind Blast geeft DB2 SpellEffect 71423 een Energize-rij met waarde 0. De 6 Insanity komt uit de Shadow-variant
    van de tooltip (spec-spell 137033). De kaart zegt 6; dat klopt met de tooltip.
- **Wat niet op de kaart staat (geen fout):**
  - Shadow Word: Death onder 20% hp en bij een schild (Wowhead-lijst).
  - Void Volley heeft 3 keer per Voidform (5 met Improved Voidform). De kaart noemt geen aantal.
  - Insanity sparen als Voidform binnen 25 sec terugkomt (Icy Veins).
  - Dat is goed voor een beginnerskaart.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Shadow rotation — https://www.icy-veins.com/wow/shadow-priest-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; "All our content is updated for World of Warcraft Patch 12.1.7" | TL;DR: "Keep Vampiric Touch + Shadow Word: Pain up, spend Insanity on Shadow Word: Madness (refresh if less than 1 second remaining or Insanity deficit less than 35), use Mind Blast to avoid losing their cooldowns, and sync Voidform + Power Infusion for burst windows." SW:Madness: "Refresh it when it is about to expire, when you are closing to capping Insanity, or while in Voidform". Rollover: "whatever damage the DoT has left when you refresh the DoT gets carried over". "100 Insanity (or 150 with Voidtouched)". Voidform: "2-minute cooldown that syncs nicely with Power Infusion and gives you access to Void Volley". Tentacle Slam: "applies Vampiric Touch to up to 6 enemies". Mind Blast "is transformed into Void Blast while Entropic Rift is active". AoE: "Do not bother manually DoTing any target that will not last for at least 18 seconds". Mind Flay: "Interrupt this". |
| Method, Playstyle — https://www.method.gg/guides/shadow-priest/playstyle-and-rotation | "Patch 12.1.7", "Last Updated: 7th Dec, 2026" | SW:Madness als "it's not active, is about to fall off, or you are about to cap on insanity". "Having everything ready and applied before you cast your Voidform will stop you from wasting globals." Power Infusion in de opener. Void Torrent "to open up Entropic Rift". Mind Flay: "Interrupt this for any other action as it becomes available." AoE: Tentacle Slam, dan Vampiric Touch op "a maximum of 4-5 additional targets". "Every spell we have in our rotation cleaves from Psychic Link". |
| Wowhead, Shadow rotation — https://www.wowhead.com/guide/classes/priest/shadow/rotation-cooldowns-pve-dps | "Updated: 2026/10/13" (Season 2) | Lijst Archon: SW:Pain, Vampiric Touch (via Tentacle Slam of zelf), Halo, Voidform, Power Infusion, SW:Madness, Mind Blast, Mind Flay: Insanity "if Shadow Word: Madness is active", ..., Void Volley, Mind Flay. Lijst Voidweaver: ..., Void Blast, SW:Madness, Void Torrent "to activate Entropic Rift", Mind Blast, ... "keep your insanity from capping at 100". Voidform: de waarde zit vooral in Void Volley. |
| Tooltips nether.wowhead.com (`/tooltip/spell/<id>`) en de tooltip-cache (`gamedata_cache\tooltip\retail`) | opgehaald 14 dec 2026 | Cooldowns, Insanity per spell, wat elk talent doet (zie Spell-ids). |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpellEffect, SpellActivationOverlay) | build 12.1.7.71423 | Clientnamen, Energize-rijen (Insanity = power 13), welke spell oplicht. |
| `Locales/enUS.lua` regels 2271-2285, `Modules/PlayCards.lua` regels 285-292 en `ns.GetPlayCardQuiz` (vanaf regel 585) | huidige werkmap | De kaartteksten, de kaartinstellingen en hoe de quiz zijn antwoord kiest. |

## Spell-ids

Alle namen hieronder zijn GEMETEN in DB2 SpellName 12.1.7.71423. "Tooltip" = nether.wowhead.com of de retail-cache, 14 dec 2026.

| id | Clientnaam | Op de kaart in | Wat ik verder mat |
|---|---|---|---|
| 589 | Shadow Word: Pain | S1 | Staat bovenaan de Wowhead-lijst en in de Icy Veins TL;DR. |
| 34914 | Vampiric Touch | S1, AOE, W1, WAOE, TERMS | Tooltip: DoT van 21 sec, "heals you for 30% of damage dealt", "Generates 4 Insanity". DB2 SpellEffect: Energize (30), power 13, waarde 400. |
| 1227280 | Tentacle Slam | S1, AOE, W1, WAOE | Tooltip: 2 charges, 15 sec herladen. "Applies Vampiric Touch to up to 6 enemies". "Generates 6 Insanity". DB2 SpellEffect: Energize, power 13, waarde 600 (dus 100 = 1 Insanity). |
| 228260 | Voidform | S2, S3, MISTAKE, HERO1, W2, W4 | Tooltip: 2 min cd. "+20% spell damage for 20 sec". "During Voidform, Void Volley replaces this spell and can be used up to 3 times" (5 met 341240 Improved Voidform). |
| 10060 | Power Infusion | S2, W2 | Tooltip: 2 min cd, 15 sec, "increasing haste by 20%". |
| 335467 | Shadow Word: Madness | IDEA, S3 (2 keer), W3, TERMS | Tooltip: 50 Insanity, instant. "When reapplied to a target, all remaining damage is added to the new effect." |
| 8092 | Mind Blast | S4, HERO2, W4, TERMS | Tooltip (Shadow-deel): "Generates 6 Insanity", 9 sec cd. DB2 SpellEffect: Energize-rij met waarde 0 (de 6 komt dus van de spec-variant). |
| 1242173 | Void Volley | S4, W4 | Tooltip: instant, "Generates 10 Insanity". DB2 SpellEffect: Energize, power 13, waarde 1000. |
| 15407 | Mind Flay | S4, TERMS | Tooltip: kanaal van 4.5 sec, "Generates 18 Insanity over the duration". |
| 120644 | Halo | HERO1 | Tooltip: 1 min cd, "Shadow: Generates 5 Insanity". |
| 391403 | Mind Flay: Insanity | HERO1 | Tooltip: kanaal van 1.5 sec, 8 Insanity. DB2 SpellActivationOverlay: rij 4290 voor buff 391401 (Mind Flay: Insanity). Dus "lights up" klopt. |
| 263165 | Void Torrent | HERO2 | Tooltip: 30 sec cd, kanaal van 3 sec, "tearing open an Entropic Rift", 24 Insanity. |
| 450983 | Void Blast | HERO2 | Tooltip: de knop zelf (1.5 sec cast, 9 sec cd, 210% SP). 450405 is het talent: "Entropic Rift upgrades Mind Blast into Void Blast while it is active." Dus 450983 is de goede id voor "becomes". |
| 199484 | Psychic Link | WAOE | Tooltip: "Your direct damage spells inflict 20% of their damage on all other targets afflicted by your Vampiric Touch within 40 yards." |
| 1279354 | Crushing Void | W4 (als gewoon woord) | Tooltip: "When Voidform ends, you can cast Void Volley 1 additional time within 30 sec." |
| 407430 | Voidtouched | TERMS (als gewoon woord) | Naam GEMETEN in DB2 (186135 is een oude raid-debuff met dezelfde naam). "150 with Voidtouched": Icy Veins. |

## Per sleutel

### IDEA — OK
"Keep your slow shadow spells ticking on enemies, build Insanity, and spend it on {SPELL:335467}."
- Klopt het? Ja. Wowhead: "Insanity is Shadow's only resource which it uses to cast Shadow Word: Madness." GEMETEN.
- Is het nog het advies? Ja, alle drie de gidsen.

### S1 — OK
"Keep {SPELL:34914} and {SPELL:589} on the target. {SPELL:1227280} puts {SPELL:34914} on many enemies at once."
- Klopt het? Ja. Wowhead-lijst punt 1 en 2: SW:Pain, en Vampiric Touch "either with Tentacle Slam or hard cast". Icy Veins
  TL;DR: "Keep Vampiric Touch + Shadow Word: Pain up". Tentacle Slam: tot 6 vijanden (tooltip). GEMETEN.
- quizAnswer `[1] = 589`: staat 1 keer. In orde.

### S2 — OK
"{SPELL:228260} together with {SPELL:10060}: your big moment. Put your shadow spells on the target first."
- Klopt het? Ja. Icy Veins: "sync Voidform + Power Infusion for burst windows". Method: "Having everything ready and
  applied before you cast your Voidform will stop you from wasting globals." GEMETEN.
- quizAnswer `[2] = 228260`: staat 1 keer. In orde.

### S3 — FOUT (alleen de quiz)
"Spend Insanity on {SPELL:335467} before the bar is full, or when {SPELL:335467} on the target is about to run out. During {SPELL:228260}: every time you can."
- Klopt het? Ja. Method: SW:Madness als "it's not active, is about to fall off, or you are about to cap on insanity".
  Icy Veins: "... or while in Voidform". Wowhead: "Cast Shadow Word: Madness if Voidform is active." GEMETEN.
- quizAnswer `[3] = 335467`: staat 2 keer. De quiz zoekt dan van achteren de laatste id die 1 keer staat. Dat is 228260
  (Voidform). Dezelfde vraag als S2. AFGELEID uit de code.
- Voorstel:
  `Spend Insanity on {SPELL:335467} before the bar is full, or when it is about to run out on the target. During {SPELL:228260}: every time you can.`

### S4 — OK
"{SPELL:8092} and {SPELL:1242173} whenever they are ready. Nothing else ready? {SPELL:15407}."
- Klopt het? Ja. Wowhead-lijst: Mind Blast, later Void Volley, onderaan Mind Flay "interrupting as soon as anything of
  higher priority becomes available". Void Volley bestaat alleen in Voidform (tooltip 228260), dus "whenever ready" klopt
  vanzelf. GEMETEN.
- quizAnswer: geen override. De quiz vraagt 15407; die staat 1 keer (AFGELEID uit de code).

### AOE — OK
"{SPELL:1227280} on the pack first, then {SPELL:34914} on enemies that will live a while. Same buttons after that."
- Klopt het? Ja. Icy Veins: "Use Tentacle Slam to get your DoTs rolling" en geen DoT op doelen die geen 18 sec leven.
  Method: Vampiric Touch op "a maximum of 4-5 additional targets". Wowhead: AoE-lijst "almost identical" aan één doel. GEMETEN.
- quizAnswer: geen override. De quiz vraagt 34914; die staat 1 keer (AFGELEID uit de code).

### MISTAKE — OK
"{SPELL:228260} before your shadow spells are on the target: you waste your big moment putting them on."
- Klopt het? Ja. Method-citaat bij S2. GEMETEN.

### HERO1 — OK
"Archon: {SPELL:120644} on cooldown, just before {SPELL:228260}. When {SPELL:391403} lights up, cast it."
- Klopt het? Ja. Icy Veins: Halo "used on cooldown". Wowhead: Halo net boven Voidform; opener Halo dan Voidform.
  Mind Flay: Insanity licht op (DB2 SpellActivationOverlay rij 4290). GEMETEN.
- Kleine notitie: de gidsen zeggen "if Shadow Word: Madness is active". Zie notities voor ronde B.

### HERO2 — OK
"Voidweaver: {SPELL:263165} opens a rift. While it is open, {SPELL:8092} becomes {SPELL:450983}: press it whenever ready."
- Klopt het? Ja. Tooltip 263165: "tearing open an Entropic Rift". Tooltip 450405: "Entropic Rift upgrades Mind Blast
  into Void Blast while it is active." Icy Veins en Wowhead: Void Blast hoog in de lijst. GEMETEN.
- id 450983 is de knop, 450405 het talent. Beide heten "Void Blast". De kaart gebruikt de goede (GEMETEN, tooltips).

### W1 — OK
"Every shadow spell ticking on the enemy makes all your damage to it a bit stronger. {SPELL:34914} also heals you, and {SPELL:1227280} puts it on up to six enemies in one press."
- Klopt het? Ja. Icy Veins en Wowhead: Mastery: Shadow Weaving groeit met je DoTs. Tooltip 34914: "heals you for 30% of
  damage dealt". Tooltip 1227280: "up to 6 enemies". GEMETEN.

### W2 — OK
"{SPELL:228260} makes all your spells hit harder for a while, and {SPELL:10060} makes you cast faster. Both come back every two minutes, so use them together, once your shadow spells are already ticking."
- Klopt het? Ja. Tooltip 228260: +20% spell damage, 20 sec, 2 min cd. Tooltip 10060: +20% haste, 15 sec, 2 min cd. GEMETEN.

### W3 — OK
"Insanity you earn on a full bar is lost. Recasting {SPELL:335467} early is safe: the damage still left is added to the new one."
- Klopt het? Ja. Tooltip 335467: "When reapplied to a target, all remaining damage is added to the new effect." Icy Veins
  zegt hetzelfde. GEMETEN. "Lost on a full bar" is hoe een balk werkt; alle gidsen zeggen "don't cap" (AFGELEID).

### W4 — OK
"{SPELL:1242173} gives 10 Insanity, {SPELL:8092} gives 6. {SPELL:1242173} shows up on the {SPELL:228260} button during {SPELL:228260}, and once more after it if you took Crushing Void; {SPELL:15407} fills the gaps, and you may stop it as soon as something better is ready."
- Klopt het? Ja.
  - Void Volley 10 Insanity: tooltip en DB2 (1000). GEMETEN.
  - Mind Blast 6 Insanity: tooltip, Shadow-deel. GEMETEN.
  - Op de Voidform-knop: tooltip 228260 "Void Volley replaces this spell". GEMETEN.
  - Crushing Void: tooltip 1279354 "When Voidform ends, you can cast Void Volley 1 additional time within 30 sec." GEMETEN.
  - Mind Flay mag je afbreken: alle drie de gidsen. GEMETEN.

### WAOE — OK
"{SPELL:1227280} puts {SPELL:34914} on up to six enemies in one press. With the {SPELL:199484} talent, your direct hits then also splash onto every enemy with {SPELL:34914}, so a dotted pack takes damage from every big hit."
- Klopt het? Ja. Tooltip 199484: 20% van je directe schade op elk ander doel met Vampiric Touch. Method: "Every spell we
  have in our rotation cleaves from Psychic Link". GEMETEN.

### TERMS — TWIJFEL (klein)
"Insanity is your Shadow bar. {SPELL:8092}, {SPELL:34914}, {SPELL:15407} and your other spells fill it; {SPELL:335467} spends it. It stops at 100 (150 with the Voidtouched talent) and does not drain in a fight, so spend it before it is full."
- Klopt het?
  - Mind Blast 6, Vampiric Touch 4, Mind Flay 18 Insanity; SW:Madness kost 50. GEMETEN (tooltips).
  - 100, of 150 met Voidtouched: Icy Veins. GEMETEN. Wowhead: "capping at 100". GEMETEN.
  - "does not drain in a fight": NIET GEMETEN. De tabel PowerType zit voor 12.1.7 niet in de cache (alleen classic).
    Geen gids noemt het. Ronde B kan dit in het spel of in DB2 PowerType (retail) nakijken.
- Het advies "spend it before it is full" klopt wel (alle drie de gidsen).
