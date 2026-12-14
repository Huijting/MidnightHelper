# Ronde A - speelkaart 70 Retribution Paladin - patch 12.1.7 (interface 120107)

Gemaakt: 14 dec 2026, ronde A (alleen lezen en meten; geen code of locales veranderd).
Kaarttekst: `Locales/enUS.lua` r.1909-1922 (`PLAYCARD_70_*`). Instellingen: `Modules/PlayCards.lua` r.67-75
(`steps = 4, aoe = false, hero = 2, quizAnswer = { [2] = 383328, [4] = 184575 }`).
Blizzard-data: DB2-CSV's van build **12.1.7.71423** in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`,
direct gelezen met Grep/Read (SpellName, Spell, SpellEffect, SpellPower, TraitDefinition, SpecializationSpells).

## Legenda

- **GEMETEN** = zelf gezien in een genoemde bron met datum (DB2-bestand, gidspagina, patch notes).
- **AFGELEID** = beredeneerd uit wat wel gemeten is.
- **NIET GEMETEN** = kon ik niet meten; staat erbij zodat het niet als "gecontroleerd" leest.
- Uitslag: **OK** = klopt met DB2 en de gidsen. **TWIJFEL** = deels waar of onduidelijk. **FOUT** = klopt niet (of de quiz
  breekt de regel).

## Uitslag

| Sleutel | Uitslag | Kort |
|---|---|---|
| IDEA | OK | Holy Power tot 5, snelle hits maken, grote hit geeft uit. DB2 + alle drie de gidsen. |
| S1 | **FOUT (quiz)** | Tekst klopt (AW + ES samen, trinkets/potion erbij, Radiant Glory: WoA zet AW aan). Maar {SPELL:31884} staat 2x in de stap en er is geen `quizAnswer[1]`: de quiz vraagt dan Wake of Ashes in de Radiant Glory-zin. |
| S2 | OK | Bij 5 HP meteen uitgeven: FV, bij 2+ vijanden DS. "Divine Arbiter (tier set)" klopt: de 12.1-set (4pc, 1296661) geeft na Divine Purpose een buff "Divine Arbiter" voor de ANDERE spender. |
| S3 | OK | WoA en Divine Toll zodra klaar (IV prio 7-8, Wowhead/Method idem). |
| S4 | OK | BoJ vóór Judgment; tijdens AW wordt Judgment Hammer of Wrath (DB2 talent 1241288). |
| MISTAKE | OK | Niet doorbouwen op 5 HP (IV 30 nov, Wowhead 13 okt). |
| HERO1 | OK | Templar: na WoA één Hammer of Light, kost 3 HP, meteen drukken (Wowhead 13 okt; DB2 kosten). |
| HERO2 | OK | Herald: geen Hammer of Light; HoW met 2 charges direct na WoA en Divine Toll (Wowhead + Method 13 okt). Kleine kanttekening, zie ronde B. |
| W1 | OK | AW = meer schade + crit; ES = hamer valt later en telt 20% van je schade op de geraakte doelen. DB2. |
| W2 | OK | HP-plafond 5; FV één doel, DS alle vijanden rondom; AoE-prioriteit vanaf 2 doelen (alle drie de gidsen). |
| W3 | OK | WoA: kegel voor je, brandt, 3 HP. Divine Toll: Judgment op meerdere doelen, extra sterk. DB2. |
| W4 | OK | BoJ en Judgment maken HP; Judgment-debuff voor de volgende spender (talent Greater Judgment); tijdens AW wordt het HoW. |
| TERMS | OK | Alle getallen GEMETEN in DB2: Judgment 1, BoJ 1 (+1 Holy Blade), WoA 3, FV/DS kosten 3, max 5. |

**Totaal: 13 sleutels. 12 OK, 1 FOUT (alleen de quiz van S1; de tekst van S1 zelf klopt). 0 TWIJFEL.**

### Quiz (GetPlayCardQuiz)

Regel (PlayCards.lua r.632-761, gelezen 14 dec): antwoord = `quizAnswer[i]`, anders de LAATSTE {SPELL} van de stap.
Staat het antwoord 2x als {SPELL}, dan kiest de code (van achter af) een andere spell die er 1x staat (= fout volgens de
opdracht). Op max level voor je eigen spec vallen onbekende spells weg (`skipUnknown`, r.661-666 en r.691-693).

| Stap | Antwoord | Waarom |
|---|---|---|
| S1 | **FOUT.** Code wil 31884 (laatste {SPELL}), maar die staat 2x → kiest 255937 Wake of Ashes | Tags in volgorde: 31884, 343527, 255937, 31884. Vraag wordt: "Took Radiant Glory? Then ______ turns on Avenging Wrath by itself." De hoofdzaak (AW + ES samen) wordt niet gevraagd, en spelers zonder Radiant Glory krijgen een vraag over een talent dat ze niet hebben. GEMETEN (tekst + code) / AFGELEID (uitkomst). |
| S2 | 383328 Final Verdict (quizAnswer) - OK | 1x als {SPELL}; de naam "Final Verdict" staat niet als los woord in de stap. GEMETEN. |
| S3 | 375576 Divine Toll (laatste {SPELL}) - OK | 1x; geen losse naam. GEMETEN. |
| S4 | 184575 Blade of Justice (quizAnswer) - OK | 1x; geen losse naam. (Zonder quizAnswer zou het 24275 worden; 20271 staat 2x, dus de override is nodig en goed.) GEMETEN. |

Geen AOE-stap (`aoe = false`). Pool foute keuzes = 9 spells uit S1-S4 (AFGELEID uit r.646-656); genoeg (>= 3).

## Per FOUT

### S1 (quiz)

**Kaart zegt:** "Your big moment: {SPELL:31884} and {SPELL:343527} together. Trinkets and potion go with them. Took Radiant
Glory? Then {SPELL:255937} turns on {SPELL:31884} by itself."
`quizAnswer` heeft geen [1].

**Wat klopt (de tekst is goed):**
- Wowhead (Bolas, 13 okt 2026): "Avenging Wrath is a straightforward off-GCD damage buff that you'll want to make sure you
  have active before using other cooldowns." en trinkets: "You should use them with Avenging Wrath". Opener: "Avenging
  Wrath / Potion of Recklessness and any on-use trinkets / Execution Sentence". GEMETEN.
- Method (Seqq, 13 okt 2026): "Avenging Wrath should always be paired with Execution Sentence if talented." GEMETEN.
- Radiant Glory: Wowhead 13 okt: "Radiant Glory removes Avenging Wrath as an active ability and instead automatically
  applies it when Wake of Ashes is used." DB2 458359 (TraitDefinition 107530): "Avenging Wrath is replaced with Radiant
  Glory ... Wake of Ashes activates Avenging Wrath". GEMETEN.

**Het probleem:** alleen de quiz. 31884 staat 2x, dus de code vraagt 255937 in de Radiant Glory-zin.
Extra (AFGELEID uit r.691-693): wie Radiant Glory WEL heeft, mist Avenging Wrath als knop; dan zou 31884 als antwoord
op max level wegvallen. Dat is goed gedrag, maar dan krijgt juist alleen de speler ZONDER Radiant Glory de Radiant
Glory-vraag.

**Voorstel A (kleinste wijziging, tekst blijft):** `quizAnswer = { [1] = 343527, [2] = 383328, [4] = 184575 }`.
Vraag wordt: "Your big moment: Avenging Wrath and ______ together." 343527 staat 1x, naam niet als los woord. Execution
Sentence is een talent: zonder dat talent valt de vraag op max level weg (r.691-693). AFGELEID.

**Voorstel B (tekst + quizAnswer):**
- enUS S1: "Your big moment: {SPELL:31884} and {SPELL:343527} together. Trinkets and potion go with them. Took Radiant
  Glory? Then {SPELL:255937} turns that buff on by itself."
- `quizAnswer = { [1] = 31884, [2] = 383328, [4] = 184575 }`.
- Nu staat 31884 1x; geen losse naam "Avenging Wrath". Vraag: "Your big moment: ______ and Execution Sentence together."
  Met Radiant Glory (AW-knop weg) valt de vraag op max level weg. AFGELEID.
- Let op: B verandert enUS, dus daarna `check_drift` en de 6 packs bijwerken. A raakt geen tekst.

Mijn advies: **A** (geen tekstwijziging, geen vertaalwerk, en de vraag gaat over de kern van de stap).

## Wat per OK-regel gemeten is (kort)

- **Spell-id's (alle 9 GEMETEN in SpellName.enUS, 12.1.7.71423):** 20271 Judgment, 24275 Hammer of Wrath, 31884
  Avenging Wrath, 53385 Divine Storm, 184575 Blade of Justice, 255937 Wake of Ashes, 343527 Execution Sentence, 375576
  Divine Toll, 383328 Final Verdict. Geen fout id.
- **IDEA / TERMS / W2:** Holy Power-opbrengst (SpellEffect energize, PowerType 9): WoA 3, Judgment (220637) 1, BoJ 1,
  Holy Blade 383342 "+1" (dus 2), HoW 1. Kosten (SpellPower type 9): Final Verdict 3, Divine Storm 3, Templar's Verdict
  3, Hammer of Light 3. GEMETEN. Max 5: IV 30 nov "You do not want to continue to generate Holy Power when you already
  have 5". GEMETEN.
- **S2:** IV 30 nov prio 5-6: "Cast Divine Storm with a Divine Arbiter proc from Final Verdict and 5 Holy Power." / "Cast
  Final Verdict if you have 5 Holy Power." Wowhead 13 okt idem. DB2: 1296661 "Paladin Retribution 12.1 Class Set 4pc":
  "Consuming Divine Purpose grants Divine Arbiter, empowering your other Holy Power spenders ..."; buff 1306162 "Your next
  Final Verdict and Hammer of Light unleashes Divine Arbiter", 1306161 "Your next Divine Storm and Hammer of Lights
  unleashes Divine Arbiter". GEMETEN. ("Divine Arbiter" is ook een talentnaam, 404306; dezelfde naam, ander ding. De kaart
  zegt "(tier set)", dus klopt.)
  AoE vanaf 2 doelen: Wowhead "Retribution swaps to the AoE priority on 2+ targets in all talent builds." GEMETEN.
- **S3:** IV prio 7-8, Wowhead Templar 7-8 / Herald 5-6, Method idem: Wake of Ashes, dan Divine Toll. GEMETEN.
- **S4:** IV 15 BoJ vóór 17 Judgment; Wowhead Templar 12 BoJ, 13 HoW, 14 Judgment. DB2 1241288 "Hammer of Wrath": "During
  Avenging Wrath, Judgment is empowered into Hammer of Wrath." GEMETEN. (Herald zet HoW vóór BoJ; dat staat in HERO2.)
- **MISTAKE:** IV 30 nov (zie boven) en Wowhead 13 okt "Make sure to not waste it by generating it above the level you
  need." GEMETEN. ("Every button" is een kleine overdrijving: AW en ES maken geen HP. AFGELEID; past bij de kaarttoon.)
- **HERO1:** Wowhead 13 okt: "right after pressing Wake of Ashes, where it costs 3 Holy Power ... You should always
  immediately cast Hammer of Light after Wake of Ashes". DB2 SpellPower Hammer of Light 3 HP. GEMETEN.
- **HERO2:** Wowhead 13 okt Herald ST: "5. Cast Wake of Ashes 6. Cast Divine Toll 7. Cast Blade of Justice with 2 stacks
  of Art of War if Avenging Wrath isn't active 8. Cast Hammer of Wrath with 2 charges". Method 13 okt idem (7 BoJ "with Art
  Of War and Avenging Wrath inactive", 8 "Hammer Of Wrath at 2 charges"). GEMETEN. Dat BoJ-geval geldt alleen buiten AW,
  en HoW komt van Judgment tijdens AW (1241288), dus in de praktijk komt HoW direct na WoA en Divine Toll. AFGELEID.
- **W1:** DB2 31884 "increasing your damage, healing, and critical strike chance by $s2% for $d"; 343527 "call down a
  hammer that slowly falls ... After $d, they suffer $s2% of the Holy damage you dealt to all targets affected by
  the initial blast" ($s2 = 20: SpellEffect 845391, EffectIndex 1, EffectBasePointsF 20). Wowhead: "All damage done to targets hit by the initial damage count towards the funnel portion".
  GEMETEN.
- **W3:** DB2 255937 "all enemies within $a1 yds in front of you ... burning ... Generates $s2 Holy Power" (3); 375576
  "Instantly cast Judgment on up to $s1 targets ... Divine Toll's Judgment deals $s6% increased damage". GEMETEN.
- **W4:** DB2 20271: "...$?s231663[, and causing them to take ... increased damage from your next Holy Power
  ability.]" - dat deel hangt aan 231663 Greater Judgment, een talent (TraitDefinition 107595). GEMETEN. Method 13 okt:
  "Try to maintain Expurgation and Judgement debuffs on your target, as it'll massively increase your damage overall,
  especially your spenders." GEMETEN. Of élke build Greater Judgment heeft: NIET GEMETEN. "hits harder": IV 30 nov "It also
  converts Judgment into Hammer of Wrath, upgrading its effects." GEMETEN; exacte schade NIET GEMETEN.

### 12.1.7 en hotfixes

- Wowhead nieuws "Midnight Patch 12.1.7 Official Patch Notes" (Squishei, ~30 nov 2026): de inhoudsopgave heeft geen
  class-hoofdstuk (verhaal, Talebound, Lorewalking, Timeways, Omnium Folio, Housing, Professions, UI). GEMETEN (alleen
  de getoonde stukken).
- epiccarry.com (bijgewerkt 6 dec 2026): "Patch 12.1.7 does not bring a major class overhaul." GEMETEN (derde partij).
- Blizzard "Hotfixes: December 11, 2026" (2 t/m 11 dec): in de getoonde stukken geen Paladin-regel. Een deel was
  ingekort ("..."), dus: NIET volledig GEMETEN. Hotfixes vóór 2 dec: NIET GEMETEN.
- Icy Veins changelog: "30 Nov. 2026: Reviewed for Patch 12.1.7." Geen rotatiewijziging gemeld. GEMETEN.
- Conclusie: geen aanwijzing dat 12.1.7 iets aan Retribution veranderde. AFGELEID (lege zoektocht bewijst niets).

## Nieuwe bronregel en why-stempel (voorstel)

```lua
source = "Icy Veins 30 Nov · Method 13 Oct · Wowhead 13 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },
quizAnswer = { [1] = 343527, [2] = 383328, [4] = 184575 },   -- voorstel A
```

(De `stampOnly` valt weg: dit is een echte controle. Method en Wowhead zijn sinds 13 okt niet bijgewerkt; GEMETEN op hun
pagina's. Icy Veins wel: 30 nov, GEMETEN.)

## Notities voor ronde B

1. **S1-quiz:** kies A (`quizAnswer[1] = 343527`) of B (tekst + `[1] = 31884`). Controleer in de game dat de vraag één gat
   heeft.
2. **Execution Sentence / Radiant Glory als keuzeknoop?** Icy Veins toont ze in één rij cooldown-talenten; Wowhead noemt
   "if you're using both of them". Of ze in dezelfde keuzeknoop zitten: NIET GEMETEN (TraitNode/TraitNodeEntry niet
   gelezen). Bij A: zonder ES valt de S1-vraag weg op max level (geen gat, gewoon geen vraag).
3. **Icy Veins-lijst gemengd:** de opgehaalde IV-prioriteit bevat Hammer of Light (Templar) én "Hammer of Wrath with 2
   charges" en "BoJ ... Avenging Wrath not active" (Herald). IV heeft tabbladen per hero; welk tabblad ik las: NIET
   GEMETEN. Wowhead en Method splitsen het wel; daarop steunen HERO1 en HERO2.
4. **Method spreekt zichzelf tegen:** Templar ST prio 4 "Divine Storm with Divine Arbiter and 5 Holy Power", maar de
   noot eronder: "You do not actively spend Divine Arbiter procs from your tier set on Single Target when playing Seal Of
   The Templar." IV 30 nov en Wowhead 13 okt zeggen wél gebruiken. S2 volgt IV/Wowhead; even nakijken.
5. **HERO2:** is Hammer of Wrath ook buiten Avenging Wrath te drukken (bijv. op lage HP van het doel)? De DB2-tekst van
   24275 noemt geen HP-grens (GEMETEN), maar of de knop buiten AW bestaat: NIET GEMETEN. Zo ja, dan zit "BoJ met 2 Art of
   War" er soms tussen.
6. **W4 / Greater Judgment 231663:** talent, maar zit het in alle gangbare builds? NIET GEMETEN.
7. **Divine Arbiter-naam:** talent 404306 en set-buff 1306161/1306162 heten allebei "Divine Arbiter". De kaart zegt
   "(tier set)", dus goed; wel even bevestigen dat het talent 404306 in 12.1.7 nog in de boom zit (TraitDefinition 107519
   bestaat, GEMETEN; of het kiesbaar is: NIET GEMETEN).

## Brontabel

| Bron | Datum / build | Wat ik eruit haalde | Status |
|---|---|---|---|
| Blizzard DB2 (wago-cache): SpellName, Spell, SpellEffect, SpellPower, TraitDefinition, SpecializationSpells | build 12.1.7.71423 | Alle 9 id's + namen, HP-opbrengst en -kosten, teksten AW/ES/WoA/DT/FV/DS/Judgment/HoW, talenten 458359, 383342, 1241288, 231663, 404306, set 1296660/1296661 en buffs 1306161/1306162 | GEMETEN |
| Icy Veins, Retribution rotation (Bolas) | "Last Updated: Nov 30, 2026"; changelog "Reviewed for Patch 12.1.7" | Prioriteit ST/AoE, opener, tier set S2, "spend Holy Power as soon as possible", AW "converts Judgment into Hammer of Wrath", ES-uitleg | GEMETEN (tabblad: zie ronde B punt 3) |
| Method, Playstyle and Rotation (Seqq) | "Patch 12.1.5 Last Updated: 13th Oct, 2026" | Templar- en Herald-lijsten apart, AW + ES samen, Judgment-debuff, noot over Divine Arbiter op ST | GEMETEN |
| Wowhead, Rotation Guide (Bolas) | "Updated: 2026/10/13", Midnight Season 2 | Templar/Herald-lijsten, Hammer of Light na WoA (3 HP), Radiant Glory, trinkets met AW, AoE vanaf 2+ | GEMETEN |
| Wowhead nieuws 12.1.7 Official Patch Notes (Squishei) | ~30 nov 2026 ("14 days ago") | Geen class-hoofdstuk in de inhoud | GEMETEN (deels) |
| Blizzard Hotfixes: December 11, 2026 | 2-11 dec 2026 | Geen Paladin-regel in de getoonde delen | NIET volledig GEMETEN |
| epiccarry.com 12.1.7 patch notes | bijgewerkt 6 dec 2026 | "does not bring a major class overhaul" | GEMETEN (derde partij) |
