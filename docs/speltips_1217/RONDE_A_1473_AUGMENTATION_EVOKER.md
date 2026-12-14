# Ronde A - speelkaart 1473 Augmentation Evoker - patch 12.1.7 (interface 120107)

Gemaakt: 14 dec 2026. Alleen gelezen en gemeten. Geen code of locales veranderd.
Kaarttekst: `Locales/enUS.lua` regels 2533-2549. Instellingen: `Modules/PlayCards.lua` regels 449-456.
Quizcode: `Modules/PlayCards.lua` `ns.GetPlayCardQuiz`, regels 624-729.

## Legenda

- **GEMETEN**: ik heb het zelf gezien in een bron met naam en datum (gids, DB2-tabel of code).
- **AFGELEID**: ik heb het beredeneerd uit gemeten dingen. Niet zelf gezien.
- **NIET GEMETEN**: ik heb het niet kunnen controleren. Een lege zoekactie bewijst niets.

## Uitslag

| Sleutel | Uitslag | Kort |
|---|---|---|
| IDEA | OK | Buffs op je groep houden, Essence uitgeven tijdens Ebon Might. Klopt met alle drie de gidsen. |
| S1 | OK | Ebon Might opnieuw bij 4 s of minder. Icy Veins, Wowhead en Method zeggen 3-4 s. |
| S2 | OK | Prescience op je sterkste damage dealers. Klopt. |
| S3 | OK | Breath of Eons op cooldown, dan Tip the Scales en Fire Breath. Klopt. |
| S4 | **FOUT** | Inhoud klopt (Wowhead), maar Fire Breath staat 2x in de stap. De quiz vraagt daardoor Ebon Might, niet Fire Breath. |
| S5 | OK | Essence naar Eruption, Living Flame als vuller. Klopt (zie notitie voor Scalecommander). |
| AOE | OK | Upheaval langer vasthouden voor een grotere cirkel. Klopt. |
| MISTAKE | OK | Geen Essence uitgeven als Ebon Might weg is. Klopt. |
| HERO1 | TWIJFEL | "best this season" klopt alleen voor raid en hoge keys. Voor M+ en Delves noemt Wowhead Scalecommander "Best". |
| HERO2 | OK | Eruption sterker, Maneuverability, ongeveer 2 s wachten op het squadron. Klopt. |
| W1 | OK | Ebon Might geeft een deel van je main stat; restduur telt op. Klopt. |
| W2 | OK | Prescience geeft crit; Fate Mirror maakt een kleine kopie. Klopt. |
| W3 | OK | Breath of Eons, Duplicate en Tip the Scales: alles gemeten in DB2. |
| W4 | OK | Klopt. Kleine opmerking: het deel over Living Flame hoort bij het talent Leaping Flames. |
| W5 | OK | Eruption verlengt Ebon Might; Essence Burst maakt Eruption gratis. Klopt. |
| WAOE | OK | De cirkel van Upheaval groeit per level. Klopt (DB2). |
| TERMS | OK | Eruption kost 3, met Volcanism 2; Power Nexus geeft 6 orbs. Gemeten. Basis 5 orbs is AFGELEID. |

Totaal: **15 OK, 1 FOUT, 1 TWIJFEL** (17 sleutels).

### Quiz (GetPlayCardQuiz)

Hoe de code werkt (GEMETEN, `Modules/PlayCards.lua` regels 630-720):
- Het antwoord is `quizAnswer[stap]`. Zonder override is het de LAATSTE `{SPELL:id}` van de stap.
- Staat het antwoord meer dan 1x in de stap? Dan loopt de code van achter naar voren. Hij kiest de eerste spell die maar 1x in de stap staat.
- De naam van het antwoord als los woord wordt ook weggestreept.
- De pool van deze kaart heeft 8 spells (S1-S5 en AOE). Dat is genoeg (minstens 3 nodig).

| Stap | Antwoord nu | Uitslag | Waarom |
|---|---|---|---|
| S1 | 395152 Ebon Might | OK | Geen override, dus de laatste spell. Staat 1x. Naam niet als los woord. |
| S2 | 409311 Prescience | OK | Geen override. Staat 1x. Naam niet als los woord. |
| S3 | 403631 Breath of Eons | OK | quizAnswer [3]. Staat 1x. Naam niet als los woord. |
| S4 | **395152 Ebon Might** (bedoeld: 357208 Fire Breath) | **FOUT** | quizAnswer [4] = 357208, maar 357208 staat 2x in de stap. Code loopt terug: 396286 (3x), 357208 (2x), 396286, 395152 (1x). Dus vraagt de quiz Ebon Might. Fire Breath en Upheaval blijven zichtbaar in de vraag. |
| S5 | 395160 Eruption | OK | quizAnswer [5]. Staat 1x. "Essence" is niet de naam "Eruption". |
| AOE | 396286 Upheaval | OK | Geen override; de enige spell in de stap. Staat 1x. "its circle" is niet de naam. |

Alle 11 spell-ids op de kaart bestaan in 12.1.7 met de juiste naam. GEMETEN, DB2 `SpellName.enUS.csv`, build 12.1.7.71423:

| Id | Naam |
|---|---|
| 395152 | Ebon Might |
| 409311 | Prescience |
| 403631 | Breath of Eons |
| 370553 | Tip the Scales |
| 357208 | Fire Breath |
| 396286 | Upheaval |
| 395160 | Eruption |
| 361469 | Living Flame |
| 412774 | Fate Mirror |
| 1259173 | Duplicate |
| 396187 | Essence Burst |

**quizAnswer hoeft niet te veranderen.** Met de nieuwe S4-zin hieronder werkt `[4] = 357208` weer zoals bedoeld.

## Per FOUT en TWIJFEL

### S4 - FOUT (quiz)

- **Kaart zegt:**
  `"{SPELL:357208} and {SPELL:396286} on cooldown while {SPELL:395152} is up. {SPELL:396286}: let go at the first level. {SPELL:357208}: hold it to the top, unless {SPELL:396286} is ready too."`
- **Telling in de stap** (GEMETEN, kaarttekst): 357208 = 2x, 396286 = 3x, 395152 = 1x.
  - Gevolg (GEMETEN, code regels 689-704): de quiz vraagt 395152 Ebon Might en niet 357208 Fire Breath.
  - De vraag wordt dan: "Fire Breath and Upheaval on cooldown while ______ is up. ..." Dat is niet waar de stap over gaat. AFGELEID.
- **Inhoud klopt wel** met de nieuwste gids die het uitlegt:
  - Wowhead (Jereico, 13 okt 2026, Season 2): "consider casting Fire Breath at Rank 1 if Upheaval is off cooldown, or if there is less than 4-5 seconds of buff duration remaining on either Ebon Might or Duplicate. In summary, consider casting Fire Breath at Max Rank when suitable, in order to maximize value from Leaping Flames". GEMETEN.
  - Icy Veins (Saeldur, 30 nov 2026, 12.1.7): "Cast Fire Breath at the highest rank available." en "Cast Upheaval on Cooldown." GEMETEN. Dat past bij "hold it to the top". De uitzondering voor Upheaval noemt Icy Veins niet.
  - Method (Daylea, 7 dec 2026): "Use Fire Breath at rank 1." GEMETEN. Maar deze pagina is deels oud: hij noemt nog bazen uit TWW (Salhadaar, Dimensius, Manaforge Omega). Zie notitie voor ronde B.
  - Upheaval: "Empowering expands the area of effect." GEMETEN, DB2 Spell 396286. Op één vijand is level 1 dus genoeg. AFGELEID.
- **Voorstel enUS** (357208 nog maar 1x, geen "Fire Breath" als los woord):
  `"While {SPELL:395152} is up, use {SPELL:396286} on cooldown and let go at the first level. Use {SPELL:357208} on cooldown too and hold it to the top level; only let go at the first level when {SPELL:396286} is also ready."`
  - Telling nieuw: 395152 = 1x, 396286 = 2x, 357208 = 1x. AFGELEID uit de tekst.
  - quizAnswer [4] = 357208 staat 1x, dus de quiz vraagt weer Fire Breath. AFGELEID uit de code.
  - Geen losse namen "Fire Breath", "Upheaval" of "Ebon Might" in de zin.
  - Upheaval mag 2x blijven: het is niet het antwoord. Beide keren is het in de vraag zichtbaar en geen fout antwoord (code regels 725-728).
- **quizAnswer:** blijft `[4] = 357208`.

### HERO1 - TWIJFEL

- **Kaart zegt:**
  `"Chronowarden (best this season): {SPELL:370553} also makes you faster. Press it on cooldown; pair it with {SPELL:403631} only when both are ready."`
- **Wat klopt niet helemaal:** "best this season" geldt niet overal. GEMETEN:
  - Wowhead talents (13 okt 2026): Chronowarden "Raid (Best)"; Scalecommander "Mythic+ (Best)" en "Delves (Best)". En: "Chronowarden looks to be the frontrunner for all raid content. When it comes to Mythic+, Scalecommander is expected to remain the more comfortable ch[oice]".
  - Icy Veins talents (30 nov 2026): Chronowarden is "the default raiding choice, as it will vastly outperform Scalecommander in all scenarios in Raid. We currently recommend playing Scalecommander in weekly keys and Chronowarden for higher keys."
  - Method talents (7 dec 2026): "For raiding content and high keys, Chronowarden is recommended. Scalecommander is recommended for lower key levels or weekly vault keys."
- **Wat wel klopt:**
  - Tip the Scales maakt je sneller met Chronowarden: Temporal Burst (431695) geeft haste, movement speed en snellere cooldowns, die langzaam afnemen. GEMETEN, DB2 Spell.
  - "Press it on cooldown; pair with Breath of Eons only when both are ready": Wowhead (13 okt 2026) zegt Tip the Scales op cooldown en samen met Breath of Eons als dat vanzelf uitkomt. GEMETEN. Icy Veins (30 nov 2026): "Cast Tip the Scales on Cooldown." GEMETEN.
- **Voorstel enUS:**
  `"Chronowarden (best for raids and high keys): {SPELL:370553} also makes you faster. Press it on cooldown; pair it with {SPELL:403631} only when both are ready."`
- **Mag erbij (keuze, geen fout):** HERO2 kan zeggen waar Scalecommander goed is. Wowhead noemt Scalecommander "Best" voor M+ en Delves. GEMETEN.
  `"Scalecommander (good for weekly keys and Delves): {SPELL:395160} hits harder. ..."` (rest van HERO2 blijft gelijk).
- **quizAnswer:** verandert niet. HERO1 is geen quizstap.

## Wat per OK-regel gemeten is (kort)

- **IDEA / MISTAKE:**
  - Ebon Might (395152): "Eruption, Breath of Eons, and your empower spells extend the duration." GEMETEN, DB2 Spell.
  - Wowhead (13 okt 2026): "When Ebon Might is down ... build resources and hold onto abilities which extend Ebon Might". GEMETEN.
  - Icy Veins maakt een uitzondering: met 2 Essence Burst-stacks mag je wel uitgeven. GEMETEN, Icy Veins (30 nov 2026). Geen reden om MISTAKE te veranderen. AFGELEID.
- **S1 / W1:**
  - Icy Veins prioriteit (30 nov 2026): "it has 4 or less seconds remaining on its duration". GEMETEN. Het Ebon Might-stukje van dezelfde pagina zegt "3 or less". GEMETEN.
  - Wowhead (13 okt 2026): "no more than 3-4 seconds". GEMETEN.
  - Method (7 dec 2026): "Ebon Might if there is less than around 4 seconds left on the buff". GEMETEN.
  - Ebon Might verhoogt de primary stat van bondgenoten met een deel van je eigen stat, en je eigen schade. GEMETEN, DB2 Spell 395152.
  - De restduur telt op bij opnieuw casten (tot 30%). GEMETEN, Wowhead en Icy Veins.
- **S2 / W2:**
  - Wowhead (13 okt 2026): "choosing 2-3 of your strongest dps players". GEMETEN. Icy Veins: de best presterende spelers. Method: "Maintain Prescience on DPS players of your choice". GEMETEN.
  - Prescience (409311) geeft crit. Fate Mirror (412774) maakt een kopie van een deel van hun schade. GEMETEN, DB2 Spell.
- **S3 / W3:**
  - "Cast Breath of Eons on cooldown." GEMETEN, Icy Veins (30 nov 2026). Wowhead en Method zeggen ook op cooldown. GEMETEN.
  - "Cast Tip the Scales if Fire Breath is up." GEMETEN, Icy Veins.
  - Breath of Eons (403631): Temporal Wound; een % van de schade van bondgenoten met Ebon Might wordt later als extra Arcane-schade gedaan. GEMETEN, DB2 Spell.
  - Duplicate (1259173): Breath of Eons roept een toekomstige versie van jou op die Eruption, Fire Breath en Upheaval cast. GEMETEN, DB2 Spell. Icy Veins: Breath of Eons "on cooldown to maximise the uptime of Duplicate". GEMETEN.
  - Tip the Scales (370553): "next empowered spell cast instantly at its maximum empower level". GEMETEN, DB2 Spell.
- **S4 / W4 / AOE / WAOE:**
  - Upheaval (396286): "Empowering expands the area of effect." GEMETEN, DB2 Spell.
  - Method (7 dec 2026): "Cast Upheaval (make sure to uprank to make sure all enemies will be in its radius)". GEMETEN.
  - Leaping Flames (369939): "Fire Breath causes your next Living Flame to strike 1 additional target per empower level." GEMETEN, DB2 Spell.
  - Leaping Flames is een talent. Het zit in elke Wowhead-build, en Method zegt "keep Leaping Flames talented even in single target". GEMETEN. W4 noemt het talent niet. Mag zo blijven; zie notitie 4.
  - Essence Burst (396187): Living Flame (of Azure Strike) kan je volgende Eruption gratis maken. GEMETEN, DB2 Spell.
- **S5 / W5:**
  - Wowhead (13 okt 2026): Living Flame "as filler in nearly all situations". Method (7 dec 2026): "Build Essence with Living Flame". GEMETEN.
  - Eruption verlengt Ebon Might (zie IDEA). GEMETEN.
  - Chrono Flame (431442, Chronowarden): "Living Flame is enhanced with Bronze magic". De knop blijft dus Living Flame. GEMETEN, DB2 Spell.
- **HERO2:**
  - Icy Veins (30 nov 2026): "Scalecommander focuses on ... buffs to Eruption". GEMETEN.
  - Mass Eruption (438587): empower spells laten je volgende Eruption meer doelen raken, met extra schade per ontbrekend doel. GEMETEN, DB2 Spell.
  - Maneuverability (433871): Breath of Eons "can now be steered". GEMETEN, DB2 Spell.
  - Icy Veins: "end it as soon as you can, but wait for all of the Pyre casts ... approximately two seconds". GEMETEN.
  - Command Squadron (1260745): een squadron dat Pyre cast terwijl je vliegt met Breath of Eons. GEMETEN, DB2 Spell.
  - "No new buttons": de Wowhead-prioriteit heeft geen extra knop. GEMETEN. Maar Icy Veins zet "Cast Deep Breath on cooldown" in de lijst. Zie notitie 1.
- **TERMS:**
  - Eruption (395160) kost 3 Essence. GEMETEN, DB2 SpellPower (ManaCost 3, PowerType 19).
  - Volcanism (406904): -1 op de kosten van Eruption, dus 2. GEMETEN, DB2 SpellEffect (aura 107, BasePoints -1).
  - Power Nexus (369908): +1 maximum Essence, dus 6. GEMETEN, DB2 SpellEffect (aura 418, BasePoints 1, MiscValue 19).
  - Het basis-maximum van 5 orbs en "vult langzaam vanzelf" heb ik niet in DB2 gemeten. AFGELEID.
  - Eruption, empower spells en Breath of Eons verlengen Ebon Might. GEMETEN, DB2 Spell 395152.
- **Spec-lijst:** DB2 SpecializationSpells voor SpecID 1473 heeft 11 rijen (o.a. 395153 Sands of Time). GEMETEN.

## Nieuwe bronregel en why-stempel (voorstel)

- source: `"Method 7 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026"`
- why: `why = { checked = "2026-12-14", interface = 120107 }` (zonder stampOnly: deze kaart is nu echt nagekeken)
- Het commentaar "11 Oct: Fire Breath to the top level unless Upheaval is ready (Icy Veins, Wowhead, APL; Method is stale)" klopt nog steeds. Icy Veins zegt nu "highest rank available"; Method zegt nog steeds rank 1. GEMETEN.

## Notities voor ronde B

1. **"Deep Breath on cooldown" bij Icy Veins.** De Icy Veins-lijst (30 nov 2026) zet dit op plek 4. Wowhead en Method noemen het niet. Is dit een echte extra knop voor Augmentation in 12.1.7? Zo ja, dan klopt "No new buttons" in HERO2 misschien niet. In DB2 bestaan 357210, 433874 en 1236943 alle drie als "Deep Breath". Welke de speler drukt, heb ik niet gemeten.
2. **Fire Breath-rang verschilt per gids.**
   - Wowhead (13 okt): max rang, tenzij Upheaval klaar is of Ebon Might/Duplicate bijna op is.
   - Icy Veins (30 nov): "highest rank available".
   - Method (7 dec): "rank 1".
   - De kaart volgt Wowhead. Kijk of je dat goed vindt. Het oude commentaar noemt ook de APL; die heb ik niet gelezen.
3. **Method-pagina is deels oud.** Hij heeft een datum van 7 dec 2026, maar noemt nog TWW-bazen (Salhadaar, Dimensius, Manaforge Omega). GEMETEN.
4. **W4 noemt Leaping Flames niet.** Mogelijke zin, alleen als B dat beter vindt:
   `"... With the {SPELL:369939} talent, each level of {SPELL:357208} makes your next {SPELL:361469} fly at one more target, and each one can light up {SPELL:396187}."`
   W4 is geen quizstap, dus de quiz verandert niet.
5. **Vuller voor Scalecommander.** Icy Veins (30 nov 2026) gebruikt bij Scalecommander met Echoing Strike Azure Strike als vuller in single target. Wowhead en Method zeggen Living Flame. S5 noemt alleen Living Flame. Kijk of een kleine toevoeging nodig is.
6. **Losse namen zonder tag.** "Volcanism" (TERMS) en "Maneuverability" (HERO2) staan zonder `{SPELL:}`. Ze bestaan in DB2: 406904 Volcanism, 433871 Maneuverability. GEMETEN. Regel "clientnaam wint altijd": met een tag toont elke taal de clientnaam. Alleen doen als B de ids bevestigt als de juiste talenten.
7. **Niet gemeten:**
   - Het basis-maximum van 5 Essence.
   - Of Prescience, Fate Mirror, Duplicate en Leaping Flames in elke aanbevolen build zitten. Ik heb de talent-strings niet ontleed (TraitDefinition/TraitNode niet gelezen).
   - De Wowhead-talentpagina heb ik alleen in het deel over hero trees gelezen.

## Brontabel

| Bron | Datum / build | Wat ik eruit haalde | Status |
|---|---|---|---|
| Icy Veins, Augmentation rotation (Saeldur), icy-veins.com/wow/augmentation-evoker-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026", "Reviewed for Patch 12.1.7" | prioriteit (Ebon Might 4 s, Breath of Eons, Deep Breath, Tip the Scales, Fire Breath hoogste rang, Upheaval), Maneuverability 2 s, Essence Burst-uitzondering, Azure Strike bij Scalecommander | GEMETEN |
| Icy Veins, Augmentation talents (Saeldur), icy-veins.com/wow/augmentation-evoker-pve-dps-spec-builds-talents | "Last Updated: Nov 30, 2026" | hero-keuze: Chronowarden raid en hoge keys, Scalecommander weekly keys | GEMETEN |
| Method, Augmentation Playstyle and Rotation (Daylea), method.gg/guides/augmentation-evoker/playstyle-and-rotation | "Last Updated: 7th Dec, 2026" | Prescience, Ebon Might < ~4 s, Fire Breath rank 1, Upheaval uprank, Living Flame | GEMETEN (deels oude inhoud) |
| Method, Augmentation Talents (Daylea), method.gg/guides/augmentation-evoker/talents | "Last Updated: 7th Dec, 2026" | hero-keuze, Leaping Flames altijd nemen | GEMETEN |
| Wowhead, Augmentation Rotation (Jereico), wowhead.com/guide/classes/evoker/augmentation/rotation-cooldowns-pve-dps | "Updated: 2026/10/13", Season 2 | Fire Breath-rangregel, Prescience 2-3 spelers, Ebon Might 3-4 s, Living Flame als vuller, Tip the Scales op cooldown | GEMETEN |
| Wowhead, Augmentation Talents (Jereico), wowhead.com/guide/classes/evoker/augmentation/talent-builds-pve-dps | "Updated: 2026/10/13" | Chronowarden "Raid (Best)", Scalecommander "Mythic+ (Best)" en "Delves (Best)" | GEMETEN (deel over hero trees) |
| DB2 CSV, rechtstreeks gelezen uit `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\` | build 12.1.7.71423 | SpellName, Spell (teksten), SpellPower (Eruption 3), SpellEffect (Volcanism, Power Nexus), SpecializationSpells 1473 | GEMETEN |
| Code `Modules/PlayCards.lua`, GetPlayCardQuiz | huidige werkmap, 14 dec 2026 | quizregels; quizAnswer van 1473 | GEMETEN |
