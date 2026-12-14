# Ronde B - speelkaart 262 Elemental Shaman (12.1.7, interface 120107)

Datum: 14 dec 2026. Tweede, onafhankelijke controle (Opus). Alleen gelezen, niets aan code of locales veranderd.

Labels: **GEMETEN** = gezien in een genoemde, gedateerde bron. **AFGELEID** = beredeneerd uit gemeten stukken.
**NIET GEMETEN** = niet kunnen zien.

## 0. Wat ik wel en niet gelezen heb

- Gelezen: `Locales/enUS.lua` regels 1958-1975 (alle `PLAYCARD_262_*`), `Modules/PlayCards.lua` regels 96-104 en
  `ns.GetPlayCardQuiz` (rond regel 594-605).
- **Niet gelezen**: `docs/speltips_1217/RONDE_A_262_ELEMENTAL_SHAMAN.md` en `RONDE_B_258_SHADOW_PRIEST.md`. Mijn
  vaste regels verbieden mij alles onder `MidnightHelper/docs/` te lezen. Ik heb de punten van ronde A dus gecontroleerd
  zoals de opdracht ze noemt (S1, HERO2, W2, W3, quizAnswer [2]). De vorm van dit verslag kan daardoor iets afwijken van
  B-258.
- DB2: rechtstreeks uit de cache `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\`, builds 12.1.7.71087,
  12.1.7.71138 en 12.1.7.71423 (nieuwste). Niet via `_probe.py`.
- Gidsen (via Exa gelezen):
  - Icy Veins, Elemental rotatie, "Last Updated: Nov 30, 2026", 12.1.7, auteur Stormy.
  - Method, Elemental playstyle, "Last Updated: 2nd Dec, 2026", 12.1.7, auteur Celz.
  - Wowhead, Elemental rotatie, "Updated: 2026/10/13", Midnight Season 2, auteur HawkCorrigan.

## 1. De punten van ronde A

### S1 "every 2 to 3 minutes" - EENS

- Ascendance 114050: cooldown 180000 ms = 3 min. GEMETEN (SpellCooldowns 12.1.7.71138). 1219480 (de vlam-versie
  waar 114050 naar verwijst) ook 180000. GEMETEN.
- Talent First Ascendant 462440: "The cooldown of Ascendance is reduced by X sec", SpellEffect basis -60000 = -60 s.
  Dan wordt het 2 min. GEMETEN (Spell + SpellEffect 71423). Zit op keuzeknopen in boom 786. GEMETEN.
- Method (2 dec 2026): Ascendance "can be improved with either First Ascendant or Preeminence depending on what the
  fight requires". GEMETEN.
- Dus: 3 min zonder, 2 min met First Ascendant. "2 to 3 minutes" klopt. AFGELEID uit gemeten stukken.
- Volgorde Stormkeeper, Ancestral Swiftness, Ascendance: Icy (30 nov), Method (2 dec) en Wowhead (13 okt) zetten ze
  alle drie in die volgorde bovenaan. GEMETEN. Method: "Stormkeeper should always be used just prior to Ascendance";
  Icy: Stormkeeper 1-2 GCD's voor Ascendance. Ancestral Swiftness ertussen past daarin. AFGELEID.
- Kanttekening: Oath of the Farseer 381785 verlaagt Ascendance met 45 s (GEMETEN), maar staat alleen in bomen
  1033/1034, niet in 786. Of dat talent nu echt te kiezen is: NIET GEMETEN. Geen van de gidsen noemt het.
- Stormkeeper 191634 = 60 s, Ancestral Swiftness 443454 = 30 s. GEMETEN (SpellCooldowns 71138). "In between, the first
  two whenever ready" klopt dus.

### HERO2 "whenever it lights up" - ONEENS

- Tempest 454009 (Elemental-tak): "Each Maelstrom spent has a X% chance to upgrade your next Lightning Bolt to
  Tempest". GEMETEN (Spell 71423).
- Awakening Storms 462131: "your Lightning Bolt is replaced with Tempest". GEMETEN.
- Dus de **Lightning Bolt-knop wordt Tempest**. Dat is wat de speler ziet. GEMETEN.
- Een glans (SpellActivationOverlay) voor Tempest: geen rij gevonden voor 452201, 454009, 454015. De zoekopdracht werkt
  wel: Lava Surge 77762 staat er wel in (rij 1204). Toch NIET GEMETEN, want het buff-id van Tempest weet ik niet zeker.
- Ancestral Swiftness hoort bij Farseer: "If you know Nature's Swiftness, it is replaced by Ancestral Swiftness and
  causes Ancestral Swiftness to call an Ancestor to your side" (GEMETEN), en Method noemt het "This Farseer ability"
  (GEMETEN). "Stormbringer: no Ancestral Swiftness" klopt dus.
- Wowhead (13 okt) Stormbringer: "Cast Lightning Bolt/Tempest as your filler", en Tempest ook om Master of the Elements
  te gebruiken. GEMETEN. "instead of Lightning Bolt" klopt.
- Voorstel: zeg dat de knop verandert, niet dat hij oplicht.

### W2 "6 seconds" en pandemic - DEELS ONEENS

- Flame Shock debuff 188389: duur 18 s (SpellMisc DurationIndex 85 = 18000 ms). GEMETEN (71423).
- 30% van 18 s = 5,4 s. AFGELEID (rekensom).
- Icy (30 nov), mechanica-stuk: pandemic is 30%, "refresh Flame Shocks without wasting any duration when it has 5
  seconds or less remaining". GEMETEN.
- Maar Icy's prioriteitslijst en Method (2 dec) zeggen allebei: vernieuwen bij **6 seconden of minder**. GEMETEN.
  Wowhead: "within the pandemic window (30%...)". GEMETEN.
- Conclusie:
  - **S2 ("less than 6 seconds") mag blijven**: zo zeggen de gidsen het.
  - **W2 klopt niet helemaal**: "the time that was left is added on" is bij 6 s niet waar. Er gaat tot ongeveer 5 s mee,
    de rest (ongeveer 0,6 s) is weg. Klein verschil, maar de zin belooft "alles". Aanpassen.

### W3 "fills your Maelstrom bar a lot" - ONEENS

- Lava Burst 51505: "Generates $343725s3 Maelstrom". SpellEffect 343725, effect 3 = **8**. GEMETEN (71423).
- Lightning Bolt 188196: "Generates $343725s1 Maelstrom" = **6**. GEMETEN.
- 8 tegen 6 is niet "a lot". Met Overloads komt er wat bij. AFGELEID.
- "Always crits" op Flame Shock: "will always critically strike if the target is affected by Flame Shock". GEMETEN.
- "Does it light up early? That is Lava Surge": 77756 "Flame Shock periodic damage has a chance to reset the remaining
  cooldown on Lava Burst and cause your next Lava Burst to be instant". GEMETEN. De glans: SpellActivationOverlay rij
  1204, SpellID 77762 (Lava Surge buff). GEMETEN (71423).
- Voorstel: "a lot" vervangen door "more than Lightning Bolt".

### quizAnswer [2] = 470411 - EENS

- SkillLineAbility (12.1.7.71087): rij 43434, SkillLine 924, spell **470411**. Lightning Bolt staat op dezelfde lijn.
  Geen rij voor 188389. GEMETEN.
- 470411 heeft beschrijving `$@spelldesc188389` en geen eigen duur; 188389 heeft de 18 s. GEMETEN.
- Dus 470411 is de knop die de speler kent; 188389 is de debuff op het doel. AFGELEID.
- Voltaic Blaze 470057: TraitDefinition 106850/106869 met **OverridesSpellID 470411**. GEMETEN. Dat ondersteunt de
  zin in S2 "with the Voltaic Blaze talent, that button does it".
- In S2 staat 470411 één keer. Zonder quizAnswer pakt de quiz de LAATSTE `{SPELL:}`; dat is ook 470411. De extra regel
  maakt het alleen duidelijk. AFGELEID uit de code.
- Let op: met Voltaic Blaze wordt de knop overschreven. De quiz-check (`IsSpellKnownOrOverridesKnown`, faalt open)
  houdt de vraag dan naar verwachting. In het spel NIET GEMETEN.

## 2. Welke id's kent een Elemental Shaman?

- **Flame Shock: 470411** (de knop, op de class-skilllijn). 188389 is de debuff. GEMETEN (zie boven).
- **Earthquake: beide**, het is een **keuzeknoop**. 462620 (entry 101855) en 61882 (entry 127925) zitten allebei op
  knoop 80985 in boom 786, Type 2 = keuze. GEMETEN (71423).
  - 61882: "within $a1 yards of the target location" = op de grond richten. GEMETEN.
  - 462620: "within $a1 yards of your target" = op je doel. GEMETEN.
- **Earth Shock 8042 / Elemental Blast 117014**: ook een keuzeknoop (80984, boom 786, Type 2). GEMETEN.
- Werkt de quiz?
  - AOE = 61882: werkt voor wie de grond-versie koos. Wie 462620 koos, verliest op max level die vraag (de
    `PlayCardKnowsSpell`-check). Dat is veilig, geen fout antwoord. AFGELEID uit de code.
  - [4] = 117014: wie Earth Shock koos, verliest die vraag op max level. Ook veilig. AFGELEID.
  - Pool heeft genoeg verschillende spells (minstens 3). AFGELEID.
  - Optioneel (code, niet tekst): een CHOICE_TWINS-paar {61882 <-> 462620}, zoals {2120 <-> 1254851}. Dan houdt ook de
    462620-speler de AOE-vraag.

## 3. De hele kaart tegen de gidsen

| Sleutel | Oordeel | Bewijs |
|---|---|---|
| IDEA | blijft | Icy/Method/Wowhead: Flame Shock, Lava Burst, Lightning Bolt, Maelstrom uitgeven. GEMETEN |
| S1 | blijft | zie 1. GEMETEN + AFGELEID |
| S2 | blijft | Icy en Method: 6 s of minder. GEMETEN |
| S3 | blijft | Icy #15 "Cast Lava Burst if Flame Shock is up"; Method ST; Wowhead Farseer #13-14. GEMETEN |
| S4 | blijft | Icy/Method/Wowhead: Elemental Blast of Earth Shock, niet overcappen (Method: binnen 15 van de top). GEMETEN |
| S5 | blijft | Lightning Bolt als filler in alle drie. GEMETEN |
| AOE | blijft | Wowhead Farseer AoE: "Cast Earthquake against 3 or more targets", Chain Lightning vanaf 2. Method raid 4+: Voltaic Blaze, Earthquake, Chain Lightning. GEMETEN |
| MISTAKE | blijft | Lava Burst-beschrijving. GEMETEN. Icy: "only cast Lava Burst when Flame Shock is active". GEMETEN |
| HERO1 | blijft | Icy: Farseer "best choice" voor raid en M+; Stormbringer "not recommended". GEMETEN |
| HERO2 | **aanpassen** | zie 1 |
| W1 | blijft | 1219480: "spells cause additional Elemental Overloads". Wowhead: overloads "exactly one additional time". GEMETEN |
| W2 | **aanpassen** | zie 1 |
| W3 | **aanpassen** | zie 1 |
| W4 | blijft | Earth Shock kost 60 Maelstrom, Elemental Blast 90 (SpellPower 71423). GEMETEN. Elemental Blast geeft Crit, Haste of Mastery "for $118522d". GEMETEN. Earth Shock instant: SpellMisc CastingTimeIndex 1 (kolom uit de schoolmasker-kolom afgeleid). AFGELEID |
| W5 | blijft | Lightning Bolt zonder cooldown en +6 Maelstrom. GEMETEN. "kleinere extra bolt" = Overload; Mastery-tekst niet helemaal gelezen. AFGELEID |
| TERMS | blijft | Lava Burst en Lightning Bolt maken Maelstrom (GEMETEN); spenders kosten Maelstrom (GEMETEN). Voltaic Blaze geeft ook Maelstrom (s14 = 6, GEMETEN) |
| WAOE | blijft | Voltaic Blaze vervangt Flame Shock-knop (GEMETEN). Chain Lightning "jumping to additional nearby enemies" (GEMETEN). "meer Maelstrom per doel": in dit build niet opnieuw nagekeken, NIET OPNIEUW GEMETEN |

### Icy's "Lava Burst ONLY when you have Lava Surge. Never hardcast"

- Icy zet alle schakel-varianten (held, build) tegelijk op de pagina. Regel #15 zegt "Cast Lava Burst if Flame Shock
  is up", regel #16 "ONLY when you have Lava Surge. Never hardcast". GEMETEN.
- Bij welke build #16 hoort: **NIET GEMETEN** (de schakelaar is in de tekst niet te zien).
- Steun voor het idee dat het een AoE- of Stormbringer-variant is:
  - Wowhead Stormbringer ST #9: "Cast Lava Burst if you will not overcap and Lava Surge is active". GEMETEN.
  - Wowhead Farseer AoE: Lava Burst alleen met Lava Surge en Purging Flames; "If you run Crackling Fury, you will need
    to cast some Lava Burst as hardcasts". GEMETEN.
  - Method raid 3 doelen: "never press Lava Burst". GEMETEN.
  - Maar Wowhead Farseer ST #13-14 en Method ST: gewoon Lava Burst casten. GEMETEN.
- Conclusie: geen botsing met S3 voor de aanbevolen Farseer single-target build. AFGELEID. In AoE drukt de kaart
  sowieso ander werk naar voren (AOE-regel).

### Speelt een goede Elemental zo?

- Ja, in grote lijnen. Cooldowns samen, Flame Shock aanhouden, Lava Burst met Flame Shock, Maelstrom uitgeven vóór de
  top, Lightning Bolt als vulling, in AoE Chain Lightning en Earthquake. AFGELEID uit drie gidsen.
- Weggelaten (bewust, kaart blijft kort): Master of the Elements-volgorde, tier-set buff, Purging Flames.

## 4. Definitieve lijst

Alleen sleutels die veranderen. De rest blijft zoals het is.

**HERO2**
```
Stormbringer: no {SPELL:443454}. When your {SPELL:188196} button turns into {SPELL:454009}, cast it.
```

**W2**
```
While {SPELL:470411} burns, {SPELL:51505} always crits on that enemy. Each burn tick can also make {SPELL:51505} ready again. Renew it in the last 6 seconds: up to about 5 seconds of the time left is added on. Renew earlier and you lose more.
```

**W3**
```
On a burning enemy {SPELL:51505} always crits: one of your hardest hits, and it fills your Maelstrom bar more than {SPELL:188196}. Does it light up early? That is {SPELL:77756}: ready again and instant.
```

**PlayCards.lua [262]**
```lua
source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },
quizAnswer = { [2] = 470411, [3] = 51505, [4] = 117014, AOE = 61882 },
```
- Optioneel (code): CHOICE_TWINS {61882 <-> 462620}.
- Commentaar `enUS.lua` regel 1968 bijwerken naar de vorm
  `-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): Icy Veins 30 Nov, Method 2 Dec, Wowhead 13 Oct 2026 + DB2 12.1.7.71423.`

## 5. Wat niet gemeten is

- Of Tempest een glans geeft. Daarom de tekst "button turns into".
- Of Oath of the Farseer (381785) live te kiezen is.
- Bij welke build Icy's "never hardcast" hoort.
- Of de quiz met Voltaic Blaze in het spel de S2-vraag houdt (code faalt open, dus naar verwachting wel).
- Niets van deze kaart is in het spel zelf gezien.
