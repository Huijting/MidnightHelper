# Ronde A — speelkaart 104 Guardian Druid (12.1.7)

Gedaan op 14 dec 2026. Alleen gelezen. Geen code en geen locales veranderd.
Kaart in `Modules/PlayCards.lua`: `[104] = { steps = 4, aoe = true, hero = 2, ..., why = { checked = "2026-11-09", interface = 120107, stampOnly = "2026-12-14" }, quiz = true, quizAnswer = { [2] = 33917, [3] = 61336, [4] = 6807 } }`.
Tekst: `Locales/enUS.lua` regels 2111-2125.

## Uitslag

- **15 sleutels: 14 OK, 0 FOUT, 1 TWIJFEL** (HERO1).
- **Quiz klopt overal.** Stap 1 en AOE: de laatste {SPELL} is Ironfur, dat is goed. Stap 2 = Mangle, stap 3 = Survival Instincts, stap 4 = Maul: alle drie goed. `quizAnswer` hoeft niet te veranderen.
- **Niemand wacht verkeerd.** Elke "on cooldown" of "as often as you can" past bij de gidsen van 30 nov en 2 dec 2026. Alleen Survival Instincts zegt de kaart te bewaren, en dat zegt Icy Veins ook.
- **Geen oude mechaniek gevonden.** De Wowhead-gids is wel oud (19 okt 2026, vóór 12.1.7). Ik gebruik hem alleen als extra bron.
- **Niet gemeten:** of Ravage op de knop oplicht (gloed). Gemeten is alleen dat de knop van Maul in Ravage verandert. Dat kan alleen in het spel.
- **Niet gelezen:** `docs/WHY_DRUID_2026-10-11.md`. Mijn opdracht verbiedt mij te lezen in `MidnightHelper/docs/`.
- `tools/_probe.py` niet gebruikt (opdracht). DB2 direct uit de cache gelezen.
- Gestopt op verzoek (beurtlimiet). Wat ik niet opnieuw kon nalopen, staat hieronder als NIET GEMETEN.

## Bronnen

| # | Bron | Datum | Patch | Gebruikt voor |
|---|------|-------|-------|---------------|
| 1 | Icy Veins rotatie — https://www.icy-veins.com/wow/guardian-druid-pve-tank-rotation-cooldowns-abilities | Last Updated 30 nov 2026 | "Reviewed for Patch 12.1.7" | volgorde, Rage-bronnen, filler, Raze/Ravage boven 80 Rage, Ironfur sparen voor pieken, 85%-plafond (7-8 stacks), Barkskin op cooldown, Survival Instincts voor grote klappen, pantser niet tegen magie of bloedingen |
| 2 | Icy Veins talenten — https://www.icy-veins.com/wow/guardian-druid-pve-tank-spec-builds-talents | Last Updated 30 nov 2026 (12 okt: reviewed 12.1.5) | 12.1.7 | builds per hero-boom, Ravage = vervanger van Maul |
| 3 | Method playstyle-and-rotation — https://www.method.gg/guides/guardian-druid/playstyle-and-rotation | Last Updated 2 dec 2026 (Tactyks) | 12.1.7 | volgorde per hero-boom, minstens 1 Ironfur, Frenzied Regeneration net vóór schade, Incarnation/Lunar Beam zo vaak mogelijk, Barkskin en Survival Instincts niet tegelijk |
| 4 | Method talents — https://www.method.gg/guides/guardian-druid/talents | Last Updated 2 dec 2026 (Tactyks) | 12.1.7 | Ursol's Warding 5-8% tegen magie |
| 5 | Wowhead rotatie — https://www.wowhead.com/guide/classes/druid/guardian/rotation-cooldowns-pve-tank | Updated 2026/10/19 (Pumps) | 12.1.5-tijd, niet bijgewerkt voor 12.1.7 | extra bron: zelfde volgorde ST en AoE, Red Moon op cooldown, Swipe maakt geen Rage |
| 6 | Wowhead-tooltips — `https://nether.wowhead.com/tooltip/spell/<id>` | gelezen 14 dec 2026 | live = 12.1.7 (zie 7) | kosten, cooldowns, procenten, Ravage-tekst |
| 7 | Blizzard DB2 (wago-cache) build 12.1.7.71423 | build gemaakt 12 dec 2026; `builds.json` zegt: product "wow" (live) = 12.1.7.71423 | 12.1.7 | SpellName, Spell, SpellEffect, SpellMisc, SpellDuration, SpellActivationOverlay, TraitDefinition |

## Spell-ids

Alle namen GEMETEN in `SpellName.enUS.csv` (12.1.7.71423).
"Talent" = GEMETEN als rij in `TraitDefinition` (12.1.7.71423). "Basis" = AFGELEID: geen TraitDefinition-rij, terwijl dezelfde zoekopdracht de talenten hieronder wel vond.

| id | Naam | Soort |
|----|------|-------|
| 33917 | Mangle | basis |
| 77758 | Thrash | basis |
| 192081 | Ironfur | talent |
| 8921 | Moonfire | basis |
| 1252871 | Red Moon | talent (TraitDefinition 140103), vervangt 8921 Moonfire |
| 22842 | Frenzied Regeneration | talent |
| 22812 | Barkskin | basis |
| 61336 | Survival Instincts | talent |
| 102558 | Incarnation: Guardian of Ursoc | talent, vervangt 50334 Berserk |
| 204066 | Lunar Beam | talent |
| 6807 | Maul | talent |
| 400254 | Raze | talent, vervangt 6807 Maul |
| 213764 | Swipe | talent |
| 471492 | Ursol's Warding | talent |
| 238049 | Scintillating Moonlight | talent |
| 377210 | Ursoc's Fury | talent |
| 441583 | Ravage | hero-talent Druid of the Claw |
| 441602 | Ravage | de proc-buff (Guardian). Duurt 20 s. Zet de Maul-knop om naar 441605 |
| 441605 | Ravage | de klap zelf (Guardian). **Nieuw id voor het voorstel bij HERO1** |

## Per sleutel

### PLAYCARD_104_IDEA — OK
"Hit with Mangle and Thrash for Rage, and spend it on Ironfur: that is your armor."
- Mangle geeft 12 Rage, Thrash 5 Rage. GEMETEN: SpellEffect Energize 120 en 50 (×10), en de tooltips (14 dec).
- Ironfur kost 40 Rage en geeft pantser. GEMETEN: tooltip 192081.
- Rage verdedigend in Ironfur steken: GEMETEN in Icy Veins (30 nov), Method (2 dec) en Wowhead (19 okt).

### PLAYCARD_104_S1 — OK (quiz stap 1 = Ironfur, klopt)
"Physical hits coming in: keep at least 1 Ironfur up. Stack more for big hits."
- Minstens 1 stack: GEMETEN. Method (2 dec): "maintain at least 1 stack of whenever you're taking physical damage". Icy Veins (30 nov): "having at least one stack of Ironfur up as often as possible is recommended".
- Rage sparen voor een piek: GEMETEN, Icy Veins (30 nov): "pool your Rage to put up multiple stacks of Ironfur for a short period to deal with a spike in damage".
- Meerdere Ironfurs lopen naast elkaar: GEMETEN, tooltip ("Multiple uses of this ability may overlap").

### PLAYCARD_104_S2 — OK (quiz stap 2 = 33917 Mangle, klopt)
"Mangle and Thrash on cooldown: they give Rage. Keep Moonfire on the target (or Red Moon on cooldown, if you took it)."
- Mangle en Thrash op cooldown: GEMETEN in alle drie de gidsen.
- Moonfire op het doel houden: GEMETEN, Wowhead en Method zetten het op plek 1.
- "Cast Red Moon on cooldown": GEMETEN, Icy Veins (30 nov) en Wowhead (19 okt). Red Moon vervangt Moonfire: GEMETEN (TraitDefinition). 30 s cooldown: GEMETEN (tooltip).
- Red Moon is een keuze-talent: GEMETEN (TraitDefinition 140103). "if you took it" klopt dus.
- Een talentengids (30 nov / 2 dec) bespreekt Red Moon onder de kop "Red Moon and Galactic Guardian": GEMETEN. In welke build precies (en of dat Method of Icy Veins is): NIET GEMETEN, niet meer nagelopen. Doet voor de zin niet ter zake.

### PLAYCARD_104_S3 — OK (quiz stap 3 = 61336 Survival Instincts, klopt)
"Before a big hit or when your health dips: Frenzied Regeneration. Barkskin often; Survival Instincts for the biggest hits. Incarnation and Lunar Beam (if you took it) as often as you can."
- Frenzied Regeneration net vóór de schade: GEMETEN, Method (2 dec).
- Barkskin op cooldown: GEMETEN. Icy Veins (30 nov): "we want to use on CD as much as possible". Wowhead (19 okt): "Use your cooldowns Barkskin/Incarnation ... as frequently as possible". Cooldown 1 min: GEMETEN (tooltip).
- Survival Instincts voor heel gevaarlijke klappen: GEMETEN, Icy Veins (30 nov): "Generally saved for very dangerous damage intake or huge hits". Cooldown 3 min: GEMETEN (tooltip).
- Incarnation en Lunar Beam zo vaak als kan: GEMETEN. Method (2 dec): "maximize the number of times you can use these abilities". Icy Veins: Incarnation "best used off cooldown". Wowhead: "as frequently as possible".
- Lunar Beam: Method EC-volgorde plek 3 (GEMETEN). Talent met 1 min cooldown (GEMETEN).
- Niet op de kaart, wel in Method en Icy Veins: Barkskin en Survival Instincts niet tegelijk. Geen fout; beginners-detail.

### PLAYCARD_104_S4 — OK (quiz stap 4 = 6807 Maul, klopt)
"Rage left over and you are safe: Maul (or Raze). Nothing else? Swipe."
- Icy Veins (30 nov): "Spend rage on either Raze (offensively) or Ironfur (defensively)". GEMETEN. Wowhead zegt hetzelfde met Maul.
- Swipe als je niets anders hebt: GEMETEN, Wowhead ("Cast Swipe if you have nothing else to press") en Method (DotC: "Swipe as filler").
- Wowhead waarschuwt dat te veel Maul DPS kost. Dat past bij "Rage left over". GEMETEN.
- Elune's Chosen vult met Moonfire. Dat staat in HERO2, dus hier geen fout.

### PLAYCARD_104_AOE — OK (laatste {SPELL} = Ironfur, klopt)
"Same buttons. More enemies hit you, so keep more Ironfur stacks up."
- "The AoE and Single Target rotation of Guardian is essentially the same": GEMETEN, Wowhead.
- Meer vijanden, meer stacks: AFGELEID (meer klappen tegelijk). Past bij Icy Veins (30 nov): Ironfur sparen voor pieken, en het 85%-plafond "can generally be achieved on 5-10 targets". GEMETEN.

### PLAYCARD_104_MISTAKE — OK
"Spending all your Rage on Maul. Then nothing is left for Ironfur when the hits land."
- Wowhead (19 okt): "pressing Maul too often is a significant dps loss". GEMETEN.
- Wowhead noemt ook de andere fout (te veel Ironfur kost DPS). De kaart kiest de fout die een beginner doodt. Dat is een keuze, geen fout.

### PLAYCARD_104_HERO1 — TWIJFEL
"Druid of the Claw: Ravage sometimes lights up in place of Maul: a bigger hit that also strikes enemies in front of you."
- Klopt: Ravage komt soms in plaats van Maul. GEMETEN: `Spell.enUS` 441602 = "Your next $?s400254[Raze][Maul] becomes Ravage."; SpellEffect 441602 = aura 332 (knop vervangen) naar 441605; tooltip 441602 = "Your auto-attacks have a chance to make your next Maul become Ravage."
- Klopt: grotere klap, ook vijanden vóór je. GEMETEN: Ravage 272% AP plus 142,8% op de anderen vóór je; Maul 212,5% (tooltips 14 dec).
- **"lights up": NIET GEMETEN.** `SpellActivationOverlay` (12.1.7.71423) heeft geen rij voor 441583, 441585, 441602 of 441605. Positieve controle in hetzelfde bestand: 135286 Tooth and Claw, 93622 Gore en 213708 Galactic Guardian staan er wel. Dus de gloed is niet bewezen. Dat de knop van uiterlijk wisselt is wel GEMETEN (aura 332). Of hij ook gloeit: alleen in het spel te zien.
- **Mist: het duurt maar even.** De buff duurt 20 seconden. GEMETEN: SpellMisc 441602 DurationIndex 18, SpellDuration 18 = 20000 ms; tooltip "20 seconds remaining".
- **Mist: hoe belangrijk hij is.** Method (2 dec) DotC-volgorde: "3. Ravage if above 60 rage", boven Thrash en Mangle. Icy Veins (30 nov): Raze/Ravage boven 80 Rage. GEMETEN. Stap 4 zegt "Maul alleen met Rage over". Een beginner kan Ravage dus laten liggen tot hij weg is. AFGELEID.
- Klein: met Raze wordt Raze de Ravage, niet Maul (Spell-tekst hierboven, GEMETEN). Voor de speler is het dezelfde knop.
- Klein: "Ravage" staat er als losse tekst. De vertalingen gebruiken al de juiste clientnaam (GEMETEN: SpellName 441605 de = Verheeren, es = Despedazar, esMX = Devastar, it = Devastazione, pt = Assolar, ru = Терзание; zo staat het in de packs). Met {SPELL:441605} gaat dat vanzelf.
- **Voorstel (Engels):**
  "Druid of the Claw: {SPELL:6807} sometimes turns into {SPELL:441605}: a bigger hit that also strikes enemies in front of you. Use it soon, if you have Rage to spare."
- quizAnswer: **niet veranderen.** De HERO-regels zitten niet in de quiz.
- Let op bij bouwen: na de enUS-wijziging moeten nlNL en de 5 vertalingen + esMX en ruRU mee (check_drift).

### PLAYCARD_104_HERO2 — OK
"Elune's Chosen: Lunar Beam on cooldown. Fill with Moonfire instead of Swipe."
- Method (2 dec) EC-volgorde: "3. Lunar Beam ... 7. Moonfire as filler", en "Moonfire pushes Swipe out of the rotation". GEMETEN.
- Icy Veins (30 nov) AoE: "Cast Moonfire or Swipe as filler". GEMETEN.
- Afwijkend: Wowhead (19 okt, ouder) zet ook bij EC Swipe als vuller. Icy Veins schrapte op 9 aug 2026 een "moonfire filler note". De nieuwste 12.1.7-bron (Method) zegt het letterlijk. Geen beginner wordt hier verkeerd gestuurd: het is alleen de vuller.

### PLAYCARD_104_W1 — OK
- Ironfur duurt 7 s en stapelt naast elkaar. GEMETEN (tooltip).
- Ursol's Warding = magische schade-reductie gelijk aan 10% van je pantser-reductie. GEMETEN (tooltip). Method: "generally sitting between 5-8% against magic". GEMETEN. "only a little" klopt.
- Pantser werkt niet tegen magie: GEMETEN, Icy Veins (30 nov): "Armor does not normally reduce Bleed damage (typically ... "Physical DoT") or Magic damage. However, there are exceptions".
- Klein: ook bloedingen worden meestal niet door pantser verlaagd. Geen fout; beginners-detail.

### PLAYCARD_104_W2 — OK
- Mangle en Thrash zijn de Rage-knoppen, 6 s cooldown. GEMETEN (tooltips, SpellEffect).
- Scintillating Moonlight: "Moonfire reduces damage dealt to you by 1%." GEMETEN (tooltip). "hit you softer" is waar, maar het is weinig. Optioneel: "a little softer". Geen fout.
- Of dit talent 2 punten heeft: NIET GEMETEN. Doet voor de zin niet ter zake.

### PLAYCARD_104_W3 — OK
- Frenzied Regeneration: 24% heling over 3 s, 36 s cooldown. GEMETEN (tooltip). "Just before or as the hit lands" = Method (2 dec): "pressing this button slightly before taking incoming damage". GEMETEN.
- Barkskin: 20% minder schade, 8 s, 1 min cooldown. GEMETEN. "small bite ... comes back quickly" klopt naast Survival Instincts.
- Survival Instincts: 50% minder schade, 6 s, 3 min cooldown. GEMETEN. "cuts damage in half" klopt.
- Ladingen van Survival Instincts: tooltip zegt "1 Charge", Icy Veins zegt "2 charges baseline". NIET GEMETEN welke klopt. De kaart noemt geen ladingen, dus geen probleem.

### PLAYCARD_104_W4 — OK
- Maul: 40 Rage, 212,5% AP. GEMETEN (tooltip).
- Ursoc's Fury: "Thrash and Maul grant you an absorb shield for 35% of the damage dealt for 15 sec." GEMETEN (tooltip).
- Swipe: geen cooldown, geen kosten (tooltip, GEMETEN). Geen Energize-rij in SpellEffect voor 213764/213771; in dezelfde zoekopdracht wel voor 33917 en 77758 (positieve controle). Dus geen Rage: GEMETEN. Wowhead: Swipe "generate no rage and deal very little damage". GEMETEN.

### PLAYCARD_104_WAOE — OK
- Icy Veins (30 nov): pantser stopt bij 85%, rond 7-8 Ironfur-stacks. GEMETEN. "past a lot of layers, extra ones stop helping" klopt.

### PLAYCARD_104_TERMS — OK
- Icy Veins (30 nov): "Auto-attacks generate 4 Rage", "Being auto-attacked generates 3 Rage (can only occur once every second)", Bear Form geeft 25 Rage. GEMETEN.
- "every melee hit you take" is iets te ruim (max 1 keer per seconde). Stuurt niemand verkeerd. Geen fout.
- Icy Veins noemt Mangle 10 Rage; DB2 en tooltip zeggen 12. De kaart noemt geen getal, dus geen probleem.
- Maximum van de Rage-balk: NIET GEMETEN. De kaart noemt geen getal.
