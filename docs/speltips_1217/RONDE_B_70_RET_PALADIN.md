# Ronde B - kaart 70 Retribution Paladin (12.1.7)

Datum: 14 dec 2026. Ronde B controleert ronde A (`RONDE_A_70_RET_PALADIN.md`) los opnieuw.
Alleen gelezen en gemeten. Geen code en geen locales veranderd.

## Legenda

- **GEMETEN**: zelf gezien in een bron met naam en datum, of in de DB2-tabellen.
- **AFGELEID**: zelf beredeneerd uit wat gemeten is.
- **NIET GEMETEN**: niet kunnen meten. Een lege zoektocht bewijst niets.
- **BEVESTIGD**: A had gelijk. **ANDERS**: B komt op iets anders uit.

DB2-bron: `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\` (TraitDefinition, TraitNodeEntry,
TraitNodeXTraitNodeEntry, TraitNode, TraitNodeGroupXTraitNode, Spell.enUS). Rechtstreeks gelezen met Read/Grep.

---

## Kort

| Punt | Oordeel | Wat |
|---|---|---|
| 1. S1-quiz FOUT | **BEVESTIGD** | ES en RG zijn geen keuzeknoop. Fix: `[1] = 343527` (optie A). Geen lijst. |
| 2a. IV-prio gemengd | **BEVESTIGD** | IV 30 nov mengt Templar en Herald. Kaart klopt toch. Geen wijziging. |
| 2b. Divine Arbiter S2 | **BEVESTIGD** | 2 van 3 bronnen: wel indrukken. S2 blijft. |
| 2c. HERO2: HoW buiten AW? | **BEVESTIGD** | In 12.1.7 alleen tijdens AW gemeten. HERO2 klopt. |
| 2d. W4: Greater Judgment | **BEVESTIGD (met gat)** | De W4-zin hangt aan talent 231663. Of élke build het neemt: NIET GEMETEN. |
| 2e. Divine Arbiter 404306 | **BEVESTIGD** | 404306 is een ander, oud ding. De kaart bedoelt de tier set. Goed. |
| 2f. Nieuwere versies | **ANDERS (klein)** | Alleen Method *talents* is nieuwer (2 dec). Method rotatie en Wowhead: nog 13 okt. |

Eindadvies: zie onderaan. Geen nieuwe Engelse zinnen nodig.

---

## Punt 1 - S1-quiz (FOUT bij A)

### De meting: delen ES en RG een keuzeknoop?

| Spell | TraitDefinition | TraitNodeEntry | TraitNode | Positie | Type |
|---|---|---|---|---|---|
| Execution Sentence 343527 | 120447 | 115435 | 109373 | 12000 / 6300 | 0 |
| Radiant Glory 458359 | 107530 | 102525 | 81549 | 12600 / 6900 | 0 |

- **GEMETEN**: twee aparte knopen, allebei Type 0 (gewone knoop). **Geen keuzeknoop.**
- **GEMETEN, positieve controle**: knoop 81584 is wél Type 2 (keuze). Daarin zitten Avenging Wrath (entry 107574) en
  Avenging Crusader (entry 107573). Mijn zoekmethode vindt keuzeknopen dus echt.
- **GEMETEN**: beide knopen zitten in dezelfde knoopgroepen 8478, 8481, 8487, 8489 en 9081.
- **NIET GEMETEN**: of ze elkaar via een voorwaarde uitsluiten. TraitCond staat niet in de cache.
- **AFGELEID**: de bronnen noemen RG "in plaats van" ES. Spelers nemen dus in de praktijk één van de twee.
  Maar de boom zelf maakt er geen keuzeknoop van. Een lijst in `quizAnswer` is in de code bedoeld voor
  "the entries of one choice node" (PlayCards.lua r.40-41). Die regel past hier dus niet.

### Waarom S1 nu fout gaat (AFGELEID uit de code, `ns.GetPlayCardQuiz`, PlayCards.lua r.632-761)

- Zonder `quizAnswer[1]` is het antwoord de LAATSTE {SPELL} van de stap. Dat is {SPELL:31884} (Avenging Wrath).
- 31884 staat 2 keer in S1. Dan zoekt de code van achteren naar een spell die 1 keer staat en bekend is: 255937
  (Wake of Ashes), in de zin "Took Radiant Glory? Then ... turns on ...".
- De vraag wordt dan over Wake of Ashes in een RG-bijzin. Dat is niet de kern van de stap. A had dit goed.

### De drie opties gewogen

**Optie A: `[1] = 343527`** (A's advies)
- **AFGELEID**: de vraag wordt "Your big moment: Avenging Wrath and ______ together. ..." Antwoord: Execution Sentence.
  Dat is precies de kern van de stap.
- **AFGELEID**: wie op max level géén ES heeft (RG-speler), krijgt geen S1-vraag. Onbekende spells vallen bij je eigen
  spec op max level weg. De andere stappen blijven gewoon vragen geven.
- Wat de meeste spelers nemen (GEMETEN):
  - Icy Veins Builds, "Last Updated: Nov 30, 2026": *"the default builds recommended here use Herald of the Sun"*.
    RG is een optie: *"Swapping Execution Sentence for Radiant Glory will also give you smoother cooldowns..."*.
    En: *"Herald of the Sun has no real swap options for single-target."*
  - Method Talents, "Patch 12.1.7 Last Updated: 2nd Dec, 2026" (Seqq): *"Currently Herald of the Sun is recommended
    for both Mythic+ and Raid."* Templar ST: *"This build can also be played with Radiant Glory instead of Execution
    Sentence."*
  - Wowhead Talent Builds, "Updated: 2026/10/13" (Bolas), Herald M+: *"Radiant Glory is also a reasonable option instead
    of Execution Sentence, to reduce the number of active abilities and minimize cooldown descync."*
- **AFGELEID**: alle drie de standaardbuilds hebben ES. RG is overal "kan ook". Optie A geeft dus de meeste spelers
  een goede vraag.

**Lijst `{343527, 31884}`**
- **AFGELEID**: slecht. Heeft de speler geen ES, dan valt hij terug op 31884. Die staat 2 keer, dus de code springt weer
  naar 255937. Dan is het oude probleem terug, alleen voor RG-spelers.
- **AFGELEID**: de code beschrijft lijsten alleen voor één keuzeknoop (r.40-41). ES/RG is dat niet (zie meting).
- Een lijst `{343527, 458359}` kan ook niet: 458359 staat niet als {SPELL} in S1.

**Optie B (zin herschrijven)**
- **AFGELEID**: dat kost enUS plus 6 taalpakketten. Het lost niets op dat optie A niet ook oplost.

**Oordeel punt 1: BEVESTIGD.** Het is FOUT, en optie A is de beste fix. Geen lijst.

---

## Punt 2a - Is de IV-prio gemengd?

- **GEMETEN**: IV rotatie, "Last Updated: Nov 30, 2026 - 4:30 PM", changelog *"30 Nov. 2026: Reviewed for Patch
  12.1.7."* De pagina heeft tabs per heldenboom (*"Herald of the Sun ... best choice"*, plus Templar, Crusading Strikes,
  ES en RG als schakelaars).
- **GEMETEN**: de opgehaalde tekst laat de lijst gemengd zien. *"3. Cast Hammer of Light if it is castable from using
  Wake of Ashes"* is Templar. *"10. Cast Blade of Justice with 2 stacks of Art of War and Avenging Wrath not active.
  11. Cast Hammer of Wrath with 2 charges."* is Herald. HoW staat op 11, 14 en 16.
- **AFGELEID**: dat komt waarschijnlijk doordat de scraper alle tabs tegelijk leest. De pagina zelf toont per tab.
- **AFGELEID**: HERO1 (Templar) en HERO2 (Herald) rusten op Wowhead en Method. Die splitsen de bomen wel netjes.
  De kaart klopt dus. **Geen wijziging.**

**Oordeel: BEVESTIGD.**

---

## Punt 2b - Divine Arbiter in S2 (Method spreekt zichzelf tegen)

Kaarttekst S2: *"Divine Arbiter lit up (tier set)? Then press the other one of the two once."*

- **GEMETEN**: Method rotatie, "Patch 12.1.5 Last Updated: 13th Oct, 2026". Dat is nog de oude versie.
  - Templar ST, notitie: *"You do not actively spend Divine Arbiter procs from your tier set on Single Target when
    playing Seal Of The Templar."*
  - Maar dezelfde Templar ST-lijst heeft *"4. Divine Storm with Divine Arbiter and 5 Holy Power"* en *"9. Divine Storm
    with Divine Arbiter"*.
  - Herald ST: *"3. Divine Storm with Divine Arbiter and 5 Holy Power"*.
- **GEMETEN**: Wowhead rotatie, "Updated: 2026/10/13", Templar ST: *"5. Cast Divine Storm with a Divine Arbiter proc
  from Final Verdict and 5 Holy Power"*. AoE: *"Cast Final Verdict with a Divine Arbiter proc from Divine Storm"*.
- **GEMETEN**: IV, 30 nov 2026, tier set: *"To use it optimally you'll want to weave in Divine Storm casts after
  consuming Divine Purpose on single-target and Final Verdict casts on AoE."*
- **AFGELEID**: IV (nieuwste), Wowhead en Method's eigen lijsten zeggen allemaal: indrukken. Alleen die ene
  Method-notitie zegt nee, op een pagina van 12.1.5. Ik zie dat als een oude zin die niet is bijgewerkt.

**Oordeel: BEVESTIGD.** S2 blijft zoals hij is.

---

## Punt 2c - HERO2: kan Hammer of Wrath buiten Avenging Wrath?

Kaarttekst HERO2: *"{SPELL:24275} with 2 charges comes right after {SPELL:255937} and {SPELL:375576}, before your other
fillers."*

- **GEMETEN** (Spell 24275): *"Hurls a divine hammer that strikes an enemy for $<damage> Holy damage. Generates $s2 Holy
  Power."* Geen levensgrens in de tekst.
- **GEMETEN** (Spell 1241288): *"During Avenging Wrath, Judgment is empowered into Hammer of Wrath."* Aura 1241410 en
  1277026: *"Hammer of Wrath can be cast."*
- **GEMETEN**: de huidige Final Verdict 383328 reset Judgment (*"Has a $s2% chance to reset the cooldown of
  Judgment"*), niet HoW.
- **GEMETEN**: de oude tekst van 383327 (FV reset HoW, elk doel) staat nog in Spell. Maar 383327 staat NIET in
  TraitDefinition. Positieve controle: 383328 = def 107509, 231663 = def 107595, 1241288 = def 138267. Die vond ik wel.
- **AFGELEID**: in 12.1.7 is de enige gemeten weg naar HoW: tijdens AW. Of een ander talent HoW ook buiten AW opent:
  **NIET GEMETEN**.
- **GEMETEN**: Wowhead en Method (Herald) zetten *"Blade of Justice ... if Avenging Wrath isn't active"* boven *"Hammer of
  Wrath with 2 charges"*. Dat past: HoW met 2 charges speelt tijdens AW.
- **AFGELEID**: HERO2 zegt niet "buiten AW". Hij zegt alleen waar HoW in de volgorde staat. Dat klopt.

**Oordeel: BEVESTIGD.** Geen wijziging.

---

## Punt 2d - W4: neemt elke build Greater Judgment 231663?

Kaarttekst W4: *"... {SPELL:20271} makes the enemy take more damage from your next spender. ..."*

- **GEMETEN** (Spell 20271, Judgment): *"Judges the target, dealing $s1 Holy damage$?s231663[, and causing them to take
  $197277s1% increased damage from your next Holy Power ability.][.]"* De debuff staat er dus **alleen** als je 231663
  kent.
- **GEMETEN** (Spell 231663): *"Judgment causes the target to take $s1% increased damage from your next Holy Power
  ability."* Def 107595, knoop 81603, positie 6004/2703, class-boom, Type 0.
- **GEMETEN** (Spell 404512): *"...applies an additional stack of Greater Judgment if it is known"*. Het is dus een
  talent, geen basis.
- **NIET GEMETEN**: of élke build het neemt. Exa geeft bij Wowhead en Method de hele boom terug, niet alleen de gekozen
  knopen. Dat het woord "Greater Judgment" op de pagina staat, bewijst dus niets.
- **AFGELEID**: het is een vroege knoop in de class-boom (y = 2703, bovenin). Waarschijnlijk zit hij op het pad, maar dat
  blijft een vermoeden.
- Risico als het mis is: de W4-zin klopt dan niet voor een speler zonder het talent. Het is een uitlegzin, geen
  quizantwoord.

**Oordeel: BEVESTIGD dat het een talent is.** "Elke build": NIET GEMETEN. Advies: geen wijziging nu. Wil de bouwchat het
zeker weten, kijk dan in de game of met een build-export (talentstring) van IV of Wowhead. Dat kon ik hier niet.

---

## Punt 2e - Divine Arbiter: talent 404306 of de tier-buff?

- **GEMETEN** (Spell 404306): *"Highlord's Judgment and Holystrike damage abilities grant you a stack of Divine
  Arbiter."* Def 107519, entry 102514. Die entry heeft geen rij in TraitNodeXTraitNodeEntry.
- **AFGELEID**: 404306 zit waarschijnlijk niet (meer) in de 12.1.7-boom. Het is een ouder ding met dezelfde naam.
- **GEMETEN** (Spell 1296661, tier set): *"Consuming Divine Purpose grants Divine Arbiter, empowering your other Holy
  Power spenders..."*
- De kaart zegt *"Divine Arbiter lit up (tier set)?"*. Dat is de tier-buff. De kaart gebruikt geen {SPELL}-tag voor
  Divine Arbiter, dus er is ook geen verkeerde id.

**Oordeel: BEVESTIGD.** Geen verwarring op de kaart.

---

## Punt 2f - Nieuwere versies dan 13 okt?

| Bron | Datum op de pagina | Gemeten |
|---|---|---|
| Icy Veins rotatie | "Last Updated: Nov 30, 2026 - 4:30 PM" (+ "Reviewed for Patch 12.1.7") | GEMETEN |
| Icy Veins builds | "Last Updated: Nov 30, 2026" | GEMETEN |
| Method talents | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" | GEMETEN, **nieuwer** |
| Method rotatie | "Patch 12.1.5 Last Updated: 13th Oct, 2026" | GEMETEN, niet nieuwer |
| Wowhead rotatie | "Updated: 2026/10/13" | GEMETEN, niet nieuwer |
| Wowhead talent builds | "Updated: 2026/10/13" | GEMETEN, niet nieuwer |

- **AFGELEID**: de kaart steunt op de *rotatie*-pagina's. Die van Method en Wowhead zijn niet veranderd. Method 2 dec is
  een talentpagina. Die bevestigt alleen dat Herald de aanrader is en dat RG een ruiloptie voor ES is. Niets op de kaart
  gaat daardoor om.

**Oordeel: ANDERS (klein).** A zag geen nieuwere Method. Er is wel één: Method talents, 2 dec. Het verandert de kaart niet.

---

## Eindadvies

1. **quizAnswer** (de enige echte fix):

```lua
quizAnswer = { [1] = 343527, [2] = 383328, [4] = 184575 },
```

2. **Geen nieuwe Engelse zinnen.** S1 t/m S4, HERO1, HERO2 en W1 t/m W4 blijven zoals ze zijn.

3. **Stempel** (gelijk aan A):

```lua
source = "Icy Veins 30 Nov · Method 13 Oct · Wowhead 13 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },
```

`stampOnly = "2026-12-14"` gaat eruit, want er verandert nu echt iets (quizAnswer).

- Ik houd "Method 13 Oct". De kaart gebruikt de Method-rotatiepagina, en die is nog van 13 okt.
- Wil de bouwchat in de bronregel liever de nieuwste Method-pagina noemen, dan kan "Method 2 Dec". Dat is een keuze,
  geen fout.

4. **Open voor later** (geen blokkade):
   - W4 / Greater Judgment: of élke build 231663 neemt is NIET GEMETEN. Even nakijken in de game.
   - ES/RG uitsluiting via TraitCond: NIET GEMETEN. Doet er voor optie A niet toe.

## Bronnen

| Bron | URL | Datum op pagina | Gelezen via |
|---|---|---|---|
| Icy Veins rotatie | icy-veins.com/wow/retribution-paladin-pve-dps-rotation-cooldowns-abilities | 30 nov 2026 | Exa web_fetch |
| Icy Veins builds | icy-veins.com/wow/retribution-paladin-pve-dps-spec-builds-talents | 30 nov 2026 | Exa web_fetch |
| Method talents | method.gg/guides/retribution-paladin/talents | 2 dec 2026 | Exa web_fetch |
| Method rotatie | method.gg/guides/retribution-paladin/playstyle-and-rotation | 13 okt 2026 | Exa web_fetch |
| Wowhead rotatie | wowhead.com/guide/classes/paladin/retribution/rotation-cooldowns-pve-dps | 13 okt 2026 | Exa web_fetch |
| Wowhead talent builds | wowhead.com/guide/classes/paladin/retribution/talent-builds-pve-dps | 13 okt 2026 | Exa web_fetch |
| DB2 12.1.7.71423 | lokale cache (zie boven) | build 71423 | Read/Grep |
