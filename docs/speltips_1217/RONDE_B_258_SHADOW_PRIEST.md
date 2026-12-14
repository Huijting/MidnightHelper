# Ronde B — speelkaart 258 Shadow Priest (12.1.7, interface 120107)

Datum: 14 dec 2026. Onafhankelijke controle van ronde A. Alleen gelezen, niets aan code of locales veranderd.

## Uitslag in het kort

| Sleutel | Oordeel B | Wat |
|---|---|---|
| S3 | FOUT (eens met A) | Nieuwe tekst, iets andere volgorde dan A. |
| TERMS | OK, houden | De bijzin "does not drain in a fight" is gemeten in de DB2 en klopt met de gidsen. |
| HERO1 | AANPASSEN (kort) | Beide gidsen geven een voorwaarde: alleen als Shadow Word: Madness op het doel staat. |
| S1, S2, S4, AOE, MISTAKE | OK | Steekproef: inhoud en quiz kloppen. |

## Bronnen die ik zelf gezien heb

- GEMETEN: Icy Veins, "Shadow Priest DPS Rotation, Cooldowns, and Abilities - 12.1.7", "Last Updated: Nov 30, 2026". Gelezen op 14 dec 2026 via Exa.
- GEMETEN: Method, "Shadow Priest Midnight Playstyle and Rotation Guide", "Patch 12.1.7 Last Updated: 7th Dec, 2026" (Jaerv). Gelezen op 14 dec 2026 via Exa.
- NIET ZELF GEMETEN: Wowhead 13 Oct 2026. Komt van ronde A. Wowhead geeft 403.
- GEMETEN: DB2 PowerType en SpellEffect, build 12.1.7.71423, via de voordeur (`tools/_probe.py`).
- GEMETEN: tooltips via nether.wowhead.com (de voordeur), 14 dec 2026.

## S3

Huidige tekst: "Spend Insanity on {SPELL:335467} before the bar is full, or when {SPELL:335467} on the target is about to run out. During {SPELL:228260}: every time you can."

Probleem (eens met A): 335467 staat 2 keer in de stap. Dan pakt de quiz stil de laatste id die maar 1 keer staat. Dat is 228260 (Voidform), niet Shadow Word: Madness. AFGELEID uit de code van ns.GetPlayCardQuiz.

Nieuwe tekst van B:
"Spend Insanity on {SPELL:335467} when it is about to run out on the target, or before the bar is full. During {SPELL:228260}: every time you can."

Waarom een andere volgorde dan A: bij A staat "it" direct na "the bar". Dan kan "it" ook "de balk" betekenen. Bij B staat "it" direct na de spell. AFGELEID (taal).

Inhoud:
- GEMETEN (Icy Veins 30 Nov): "refresh if less than 1 second remaining or Insanity deficit less than 35".
- GEMETEN (Icy Veins 30 Nov): "Refresh it when it is about to expire, when you are closing to capping Insanity, or while in Voidform".
- GEMETEN (Method 7 Dec, Archon): "Spend insanity on Shadow Word: Madness if it's not active, is about to fall off, or you are about to cap on insanity."
- GEMETEN (tooltip 335467): kost 50 Insanity, schade over 6 sec. "When reapplied to a target, all remaining damage is added to the new effect." Vroeg verversen kost dus geen schade.
- GEMETEN (DB2 SpellEffect 335467): aura 53 met periode 2000 ms. Het is een DoT met ticks van 2 sec.

Quiz met de nieuwe tekst: 335467 staat 1 keer. 228260 staat 1 keer. De override `[3] = 335467` werkt dan. De naam "Shadow Word: Madness" staat niet als los woord in de tekst. AFGELEID uit de code.

Andere talen: GEMETEN (grep in `Locales/`): de, fr, es, pt, it (Translations2026.lua), nl (nlNL.lua) en ru (ruRU.lua) hebben ook 335467 twee keer in S3. Die moeten dus ook mee. Andere talen vond deze grep niet. Dat bewijst niet dat ze er niet zijn.

## TERMS

Tekst: "... It stops at 100 (150 with the Voidtouched talent) and does not drain in a fight, so spend it before it is full."

- GEMETEN (DB2 PowerType, INSANITY): RegenCombat = 0, RegenPeace = -100, RegenInterruptTimeMS = 30000, DisplayModifier = 100.
- GEMETEN (dezelfde tabel): Rage en Runic Power hebben ook RegenCombat 0 en een negatieve RegenPeace.
- AFGELEID: RegenCombat 0 betekent dat Insanity in een gevecht niet vanzelf zakt. Buiten een gevecht zakt het wel, net als Rage. Dat past bij de bijzin "in a fight".
- GEMETEN (SpellEffect 228260 en tooltip): Voidform heeft alleen dummy-effecten. Er is geen effect dat Insanity laat zakken.
- GEMETEN (Icy Veins 30 Nov): "Pool Insanity if Voidform will be available in 25 seconds or less" en "By banking up 100 Insanity (or 150 with Voidtouched)". AFGELEID: opsparen heeft alleen zin als de balk niet zakt.
- GEMETEN (tooltip 407430 en DB2 aura 418, base 5000): Voidtouched geeft +50 maximale Insanity. Dus "150 with the Voidtouched talent" klopt.
- NIET GEMETEN: een test in het spel.

Oordeel: houden zoals het is. Mocht de bouwchat toch geen afgeleide bijzin willen, dan is dit de reserve-tekst (niet nodig volgens B):
"Insanity is your Shadow bar. {SPELL:8092}, {SPELL:34914}, {SPELL:15407} and your other spells fill it; {SPELL:335467} spends it. It stops at 100 (150 with the Voidtouched talent), so spend it before it is full."

## HERO1

Huidige tekst: "Archon: {SPELL:120644} on cooldown, just before {SPELL:228260}. When {SPELL:391403} lights up, cast it."

- GEMETEN (Method 7 Dec, Archon-lijst): "Cast Mind Flay: Insanity if Shadow Word: Madness is active". In de Voidweaver-lijst staat Mind Flay: Insanity niet. Dus HERO1 hoort terecht bij Archon.
- GEMETEN (Icy Veins 30 Nov, beide prioriteitslijsten): "Cast Mind Flay: Insanity if Shadow Word: Madness is active."
- GEMETEN (Method en Icy Veins): Halo staat direct vóór Voidform in de lijst en in de opener. "Halo on cooldown, just before Voidform" klopt.
- GEMETEN (tooltip 391403): kanaal van 1,5 sec, geeft 8 Insanity.
- NIET GEMETEN: wat de proc (Surge of Insanity) precies start, en of de knop echt "oplicht".

Oordeel: de voorwaarde moet erbij, kort. Shadow Word: Madness komt in beide gidsen eerst.
Nieuwe tekst:
"Archon: {SPELL:120644} on cooldown, just before {SPELL:228260}. When {SPELL:391403} lights up, cast it if {SPELL:335467} is on the target."

"it" staat direct na 391403, dus het slaat op Mind Flay: Insanity. HERO zit niet in de quiz, dus de extra 335467 geeft geen quizprobleem (AFGELEID uit de code). Ook alle andere talen moeten mee voor HERO1.

## Steekproef S1, S2, S4, AOE, MISTAKE

- S1: GEMETEN (Icy Veins, Method): houd Vampiric Touch en Shadow Word: Pain op het doel. GEMETEN (tooltip 1227280): Tentacle Slam "Applies Vampiric Touch to up to 6 enemies". Quiz: override `[1] = 589`, en 589 staat 1 keer. OK.
- S2: GEMETEN (Icy Veins): "sync Voidform + Power Infusion for burst windows". GEMETEN (Method, regel 1): "apply your DoTs BEFORE going into your cooldown windows". Quiz: override `[2] = 228260`, en 228260 staat 1 keer. OK.
- S4: GEMETEN (tooltip): Mind Blast 9 sec cooldown. Void Volley (1242173) is instant en "Generates 10 Insanity". Mind Flay is een kanaal van 4,5 sec dat 18 Insanity geeft. GEMETEN (Icy Veins): "Use short-cooldown Insanity generators (e.g., Void Volley or Mind Blast)" en "Fill with Mind Flay". Quiz: laatste id is 15407, 1 keer. OK.
- AOE: GEMETEN (Icy Veins): "Do not bother manually DoTing any target that will not last for at least 18 seconds". GEMETEN (Method): "our multi target priority is the same as our Single Target priority". Quiz: laatste id is 34914, 1 keer. OK.
- MISTAKE: GEMETEN (Method, regel 1): "Having everything ready and applied before you cast your Voidform will stop you from wasting globals inside your cooldowns reapplying dots". OK. MISTAKE zit niet in de quiz.

## Voor de bouwchat (alleen voorstel; B verandert niets)

- `PLAYCARD_258_S3` en `PLAYCARD_258_HERO1`: nieuwe Engelse tekst hierboven. Andere talen moeten mee.
- `PLAYCARD_258_TERMS`: blijft.
- `quizAnswer = { [1] = 589, [2] = 228260, [3] = 335467 },` blijft.
- Bronregel: `source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026",` (Wowhead-datum komt van A).
- `why = { checked = "2026-12-14", interface = 120107 },`
- Commentaar bijvoorbeeld: `-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S3 names Shadow Word: Madness once (quiz asks it); HERO1 adds the Madness condition.`
