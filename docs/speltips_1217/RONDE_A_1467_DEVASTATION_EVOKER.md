# Ronde A - speelkaart 1467 Devastation Evoker - patch 12.1.7 (interface 120107)

Gemaakt: 14 dec 2026. Alleen gelezen en gemeten. Geen code of locales veranderd.
Kaarttekst: `Locales/enUS.lua` regels 2499-2514. Instellingen: `Modules/PlayCards.lua` regels 431-439.

## Legenda

- **GEMETEN**: ik heb het zelf gezien in een bron met naam en datum (gids, DB2-tabel of code).
- **AFGELEID**: ik heb het beredeneerd uit gemeten dingen. Niet zelf gezien.
- **NIET GEMETEN**: ik heb het niet kunnen controleren. Een lege zoekactie bewijst niets.

## Uitslag

| Sleutel | Uitslag | Kort |
|---|---|---|
| IDEA | OK | Vuur en blauwe magie, dan Essence uitgeven aan de straal (Disintegrate). Klopt met alle drie de gidsen. |
| S1 | OK | Dragonrage elke 2 min, dan Tip the Scales en Eternity Surge. Unbound Flame 4 keer, als Essence Burst niet aan staat. |
| S2 | OK | Fire Breath en Eternity Surge op cooldown, op level 1. Alle drie de gidsen. |
| S3 | OK | Disintegrate als uitgever; Essence Burst = gratis. |
| S4 | OK | Living Flame als vuller, Azure Strike in beweging, Azure Sweep eerst. |
| AOE | TWIJFEL (licht) | "about 5" klopt voor Scalecommander (Icy Veins). Flameshaper zit op 3, Method op 4. |
| MISTAKE | OK | Level 1 is het beste: Icy Veins, Method, Wowhead. |
| HERO1 | OK | "Best this season" staat letterlijk bij Icy Veins (30 nov). Deep Breath voor Dragonrage, vlucht snel stoppen. |
| HERO2 | OK | Fire Breath-brand houden, Disintegrate laat hem ontploffen, geen Tip the Scales op Fire Breath (Wowhead). |
| W1 | OK | Dragonrage = 100% Essence Burst; Animosity +5 s per empower; Tip the Scales = direct. |
| W2 | OK | Hoger level verschuift schade naar voren; Eternity Surge raakt meer doelen. |
| W3 | OK | Disintegrate kost 3 Essence; Essence Burst 1 stapel (2 met talent). |
| W4 | OK | Vullers geven Essence Burst; Azure Sweep na Eternity Surge. |
| WAOE | OK | Azure Strike 2 doelen; Eternity's Span verdubbelt; Pyre ook 3 Essence. |
| TERMS | OK | Essence max 5, vult vanzelf; 3 kosten; Essence Burst gratis. "6 met talent" is AFGELEID. |

Totaal: **14 OK, 0 FOUT, 1 TWIJFEL** (15 sleutels).

### Quiz (GetPlayCardQuiz)

Alle 5 quizstappen zijn **OK** (GEMETEN in de code en de kaarttekst):

| Stap | Antwoord | Waarom OK |
|---|---|---|
| S1 | 375087 Dragonrage | quizAnswer [1]; staat 1x in de stap; het woord "Dragonrage" staat niet los in de stap. |
| S2 | 357208 Fire Breath | quizAnswer [2]; 1x; geen losse naam. |
| S3 | 356995 Disintegrate | geen override, dus de laatste spell; 1x. "Essence Burst" staat los, maar is niet het antwoord. |
| S4 | 361469 Living Flame | quizAnswer [4]; 1x; geen losse naam. 362969 staat 2x in S4, maar is niet het antwoord. |
| AOE | 357211 Pyre | quizAnswer AOE; 1x; geen losse naam. Pool: 362969, 359073, 357211, 356995 (4 spells). |

Alle 13 spell-id's van de kaart bestaan in DB2 met de juiste naam (GEMETEN, `SpellName`, build 12.1.7.71423):
375087 Dragonrage, 370553 Tip the Scales, 359073 Eternity Surge, 1292321 Unbound Flame, 359565 Essence Burst,
357208 Fire Breath, 356995 Disintegrate, 361469 Living Flame, 362969 Azure Strike, 1265867 Azure Sweep, 357211 Pyre,
357210 Deep Breath, 375797 Animosity.

## De TWIJFEL

### AOE (licht)

**Kaart zegt:** "{SPELL:362969} becomes your filler. Hold {SPELL:359073} longer: each level hits more enemies. Big packs
(about 5 or more): {SPELL:357211} instead of {SPELL:356995}."

**Wat klopt:**
- Azure Strike als vuller bij een groep: GEMETEN. Wowhead 18 okt 2026: "Azure Strike as filler" (AoE). Method 16 okt 2026:
  "Fill with Azure Strike on 3+ targets".
- Eternity Surge langer vasthouden bij meer vijanden: GEMETEN. Wowhead 18 okt: "Uprank Eternity Surge based on target
  count. Assuming Eternity's Span: Rank 1: 1-2 Targets Rank 2: 3-4 Targets". Wowhead zegt er wel bij: "the difference
  in damage is minor".
- De grens voor Pyre verschilt per gids en per hero tree (GEMETEN):
  - Icy Veins 30 nov 2026, Scalecommander M+: "Cast Pyre when you are fighting 5 or more targets, on 4 or less switch to
    Disintegrate." Dit is precies wat de kaart zegt.
  - Icy Veins 30 nov 2026, Flameshaper M+: "Pyre on everything 3 targets or above, switch to Disintegrate at 2 targets."
  - Method 16 okt 2026 (12.1.5): "When fighting 4 or more (stacked) enemies, spend essence on Pyre". Maar ook: "When
    playing Scalecommander, Mass Disintegrate has higher priority than Pyre on any amount of targets".
  - Wowhead 18 okt 2026: in de Scalecommander-AoE-lijst staat geen gewone Pyre, alleen (Mass) Disintegrate.
- Conclusie (AFGELEID): voor Scalecommander, de beste keuze dit seizoen, klopt "about 5". Voor Flameshaper is het 3.
  De kaart is dus niet fout, maar zegt maar één van de twee getallen.

**Voorstel enUS (AOE):**
"{SPELL:362969} becomes your filler. Hold {SPELL:359073} longer: each level hits more enemies. Big packs (about 5 or
more, or 3 or more as Flameshaper): {SPELL:357211} instead of {SPELL:356995}."

**quizAnswer:** hoeft niet te veranderen. Pyre staat nog 1x in de stap, "Pyre" staat niet los, en de pool blijft 4 spells.

Ronde B mag ook kiezen om de kaart te laten zoals hij is. Hij klopt voor de aanbevolen hero tree.

## Wat per OK-regel gemeten is

- **IDEA**: GEMETEN in Wowhead 18 okt ("Disintegrate and Pyre spend Essence ... Living Flame and Azure Strike are the
  filler spells"). Fire Breath en Eternity Surge zijn de vuur- en blauwe-magie-knoppen (GEMETEN DB2-namen).
- **S1**:
  - Dragonrage cooldown 120000 ms: GEMETEN (`SpellCooldowns`). Wowhead: "Try to use it every 2 minutes."
  - Tip the Scales en Eternity Surge meteen na Dragonrage: GEMETEN. Method-opener (Scalecommander): Deep Breath,
    Dragonrage, Tip The Scales, Eternity Surge, Fire Breath rank 1. Wowhead-prioriteit: Deep Breath, Dragonrage, Tip the
    Scales, Eternity Surge Rank 1, Fire Breath Rank 1.
  - Tip the Scales is een talent: GEMETEN (370553 staat in `TraitDefinition`). "(if you took it)" klopt dus.
  - Dragonrage wordt Unbound Flame als hij eindigt: GEMETEN in DB2 1271788 ("Dragonrage becomes Unbound Flame") en
    Wowhead ("After the buff expires, it turns into Unbound Flame (if running the talent) ... It can only be used 4
    times").
  - 4 keer: GEMETEN (`SpellAuraOptions`, aura 1292323, CumulativeAura = 4).
  - "Soon": GEMETEN. Icy Veins rotatie 30 nov: "spend all 4 of your charges inside the damage and haste amp window".
    Method: "Use Unbound Flame as filler when you need an Essence Burst shortly after Dragonrage ends."
  - "When Essence Burst is not lit": GEMETEN. Icy Veins: "You want to be spending a charge when you are below 4 essence
    and have no Essence Burst stacks." De kaart laat "below 4 essence" weg. Dat is een kleine versimpeling, geen fout.
- **S2**: GEMETEN. Icy Veins: "Cast Fire Breath always at Empower level 1", "Cast Eternity Surge always at Empower level 1".
  Method: "Use Fire Breath (Rank 1) on cooldown", "Use Eternity Surge (Rank 1) on cooldown". Wowhead: "should generally
  be used at rank 1".
- **S3**: GEMETEN. Icy Veins: "Cast Disintegrate to spend your Essence". Wowhead: "Spend Essence Burst / Essence to
  channel Disintegrate". Essence Burst maakt hem gratis: Wowhead "a proc that allows you to use these abilities without
  spending Essence".
- **S4**: GEMETEN. Wowhead: "Living Flame as filler", "Azure Strike if needed for movement". Method: "Cast Azure Sweep as
  filler if you have a stack, if not use Living Flame as a filler. Finally use Azure Strike instead if you can't use
  hover". DB2 1265867: "Eternity Surge upgrades your next Azure Strike to Azure Sweep".
- **MISTAKE**: GEMETEN, zie S2.
- **HERO1**:
  - "Best this season": GEMETEN. Icy Veins talentpagina 30 nov 2026: "Scalecommander is the best Hero Talent for
    Devastation in every form of content for Season 2, with Flameshaper only being comparable in pure single-target
    scenarios."
  - Deep Breath op cooldown, vóór Dragonrage: GEMETEN. Method: "Use Deep Breath on cooldown.(Scalecommander)" staat boven
    "Use Dragonrage". Wowhead: Deep Breath op plek 1, Dragonrage op plek 2.
  - Vlucht snel stoppen: GEMETEN. Icy Veins: "Cast Deep Breath canceling it as soon as you hit your target". Wowhead: "you
    don't want to stay in the animation longer than needed".
- **HERO2**: GEMETEN in Wowhead 18 okt (Flameshaper): "Cast Fire Breath to maintain the DoT debuff", "Disintegrate and
  Pyre convert Fire Breath damage over time into explosions via Consume Flame", "Do not use Tip the Scales on Fire
  Breath. This is a massive damage loss." Method-opener Flameshaper zet Tip the Scales ook op Eternity Surge.
- **W1**:
  - 100% Essence Burst tijdens Dragonrage: GEMETEN (DB2 375087, s2 = 100). Wowhead: "guarantees Essence Burst procs from
    Living Flame and Azure Strike".
  - Animosity: GEMETEN (DB2 375797, "Casting an empower spell extends the duration of Dragonrage by 5 sec").
  - Tip the Scales: GEMETEN (DB2 370553, "next empowered spell cast instantly at its maximum empower level").
- **W2**:
  - Hoger level Fire Breath = meer schade meteen, minder over tijd: GEMETEN. DB2: "Empowering causes more of the damage
    to be dealt immediately instead of over time". Wowhead: "Empowering Fire Breath moves damage from the debuff it
    applies into the initial hit".
  - "Does no more damage in total": AFGELEID uit "moves damage". Niet als getal nagerekend.
  - Eternity Surge raakt alleen meer doelen: GEMETEN (DB2-levels, Wowhead "Empowering Eternity Surge increases the target
    count"). Wowhead noemt ook een klein effect op talenten zoals Shattering Stars.
- **W3**:
  - Disintegrate kost 3 Essence: GEMETEN (`SpellPower`, PowerType 19).
  - Weinig sparen: GEMETEN. Essence Burst 359618 heeft CumulativeAura 1. Essence Attunement 375722 maakt het 2.
- **W4**: GEMETEN. Ruby Essence Burst 376872 (Living Flame 20%) en Azure Essence Burst 375721 (Azure Strike 15%). Azure
  Strike is direct (Wowhead: "Azure Strike if needed for movement"). "For a while" bij Azure Sweep is NIET GEMETEN (DB2
  zegt alleen "your next Azure Strike").
- **WAOE**:
  - Azure Strike 2 doelen: GEMETEN (DB2 362969, s1 = 2).
  - Eternity's Span verdubbelt: GEMETEN (DB2 375757 "hits twice as many targets"; Wowhead "doubles the target count per
    level").
  - Pyre 3 Essence en raakt alles rond het doel: GEMETEN (`SpellPower`; DB2 357211 "your target and all enemies within").
- **TERMS**:
  - Essence max 5, vult 0.2 per seconde: GEMETEN (`PowerType`, ESSENCE, MaxBasePower 5, RegenCombat 0.2).
  - "6 with a talent": AFGELEID. Power Nexus 369908 zegt "Increases your maximum Essence to $<max>". Het getal 6 heb ik
    niet in de tabel gezien.

## Voorstel voor de nieuwe bronregel en why-stempel

- `source = "Icy Veins 30 Nov · Method 16 Oct · Wowhead 18 Oct 2026"`
- `why = { checked = "2026-12-14", interface = 120107 }` (dus zonder `stampOnly`).

## Notities voor ronde B

1. Method (16 okt) en Wowhead (18 okt) zijn nog van 12.1.5. Alleen Icy Veins is nagekeken voor 12.1.7 (30 nov).
2. Unbound Flame: Icy Veins zegt "below 4 essence and have no Essence Burst stacks". De kaart noemt alleen Essence Burst.
3. Icy Veins zegt dat bijna alle Scalecommander-builds Apex 1 kiezen. Of Unbound Flame al bij Apex 1 hoort of pas
   later, heb ik NIET GEMETEN. De kaart zegt "can turn into" en "(a talent)", dus hij blijft veilig.
4. Power Nexus = 6 Essence is AFGELEID, niet gemeten.
5. Wowhead noemt dat Fire Breath twee charges heeft. De kaart zegt "on cooldown". Dat botst niet.
6. Bij de AOE-TWIJFEL: als ronde B de Flameshaper-grens liever in HERO2 zet, moet je daar de quiz niet raken (HERO2
   heeft geen quizstap).

## Bronnen

| Bron | Datum/build | Wat ik eruit haalde | Status |
|---|---|---|---|
| Icy Veins, Devastation rotation (Blueprint) | Last Updated 30 nov 2026, "Reviewed for Patch 12.1.7" | Level 1, Unbound Flame-regel, Pyre 5+ (SC) en 3+ (FS), Deep Breath annuleren | GEMETEN |
| Icy Veins, Devastation talents (Blueprint) | Last Updated 30 nov 2026, 12.1.7 | "Scalecommander is the best Hero Talent ... Season 2"; Rising Fury en 4 Unbound Flame | GEMETEN |
| Method, Devastation playstyle (Daylea) | 16 okt 2026, patch 12.1.5 | Prioriteit, openers, Pyre 4+, Mass Disintegrate boven Pyre (SC) | GEMETEN |
| Wowhead, Devastation rotation (Preheat) | Updated 2026/10/18 | ST- en AoE-prioriteit per hero tree, Eternity Surge-levels, geen Tip the Scales op Fire Breath (FS) | GEMETEN |
| wago DB2 `SpellName`, `Spell`, `SpellEffect`, `SpellAuraOptions`, `SpellCooldowns`, `SpellPower`, `PowerType`, `TraitDefinition` | 12.1.7.71423 (cache) | Namen, beschrijvingen, getallen | GEMETEN |
| `Locales/enUS.lua`, `Modules/PlayCards.lua` | repo, 14 dec 2026 | Kaarttekst, quizAnswer, why | GEMETEN |
