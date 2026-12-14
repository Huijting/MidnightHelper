# Ronde B - speelkaart 104 Guardian Druid (12.1.7)

Gedaan op 14 dec 2026. Onafhankelijke tweede controle. Alleen gelezen.
Geen code en geen locales veranderd. Geen `tools/_probe.py` gebruikt: DB2 rechtstreeks uit de cache-csv's.
Eerst mijn eigen oordeel gemaakt, pas daarna Ronde A gelezen.

Kaart: `Modules/PlayCards.lua` `[104]` (steps 4, aoe, hero 2, quiz, `quizAnswer = { [2] = 33917, [3] = 61336, [4] = 6807 }`).
Tekst: `Locales/enUS.lua` regels 2111-2125.

## Uitslag

- **15 sleutels: 14 OK, 1 FOUT (HERO1), 0 TWIJFEL.**
- HERO2 is OK, maar met een kanttekening (bronnen zeggen niet allemaal hetzelfde). Zie onder.
- **quizAnswer klopt en hoeft niet te veranderen.** Stap 1 en AOE: laatste {SPELL} is Ironfur. Stap 2 Mangle, stap 3 Survival Instincts, stap 4 Maul. HERO-regels zitten niet in de quiz.
- Eens met A over de inhoud van HERO1. Ik noem het FOUT in plaats van TWIJFEL, en ik voeg Raze toe aan het voorstel.

## Bronnen

| # | Bron | Datum | Gebruikt voor |
|---|------|-------|---------------|
| 1 | Blizzard DB2, wago-cache build 12.1.7.71423 (`C:\Users\RobHu\AppData\Local\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`) | gelezen 14 dec 2026 | SpellName, SpellEffect, TraitDefinition, SpellActivationOverlay |
| 2 | Wowhead-tooltips `https://nether.wowhead.com/tooltip/spell/<id>` | gelezen 14 dec 2026 (live) | kosten, cooldowns, procenten, Ravage-tekst |
| 3 | Icy Veins Guardian rotatie | bijgewerkt 30 nov 2026, 12.1.7 | volgorde, Rage-bronnen, Ironfur, filler, 80-Rage-drempel |
| 4 | Method Guardian playstyle-and-rotation (Tactyks) | bijgewerkt 2 dec 2026, 12.1.7 | volgorde per hero-boom, Ironfur, Frenzied Regeneration |
| 5 | Wowhead Guardian rotatie-gids (Pumps) | bijgewerkt 19 okt 2026 (gelezen 14 dec 2026) | extra bron, ouder dan 12.1.7 |

## Gebruikte spell-id's (namen GEMETEN in SpellName 12.1.7.71423)

6807 Maul, 8921 Moonfire, 22812 Barkskin, 22842 Frenzied Regeneration, 33917 Mangle, 61336 Survival Instincts,
77758 Thrash, 102558 Incarnation: Guardian of Ursoc, 192081 Ironfur, 204066 Lunar Beam, 213764 Swipe,
238049 Scintillating Moonlight, 377210 Ursoc's Fury, 400254 Raze, 471492 Ursol's Warding, 1252871 Red Moon,
441583 / 441585 / 441602 / 441605 = alle vier "Ravage".

## Per sleutel

### IDEA - OK
- Mangle en Thrash geven Rage. GEMETEN: tooltips 14 dec (Mangle 12 Rage, Thrash 5 Rage, beide 6 s cooldown).
- Rage in Ironfur steken voor pantser. GEMETEN: tooltip Ironfur (40 Rage, 7 s), Icy Veins 30 nov, Method 2 dec.

### S1 - OK (quiz stap 1 = Ironfur)
- "Minstens 1 stack": GEMETEN. Method 2 dec: "maintain at least 1 stack ... whenever you're taking physical damage". Icy Veins 30 nov: "at least one stack up as often as possible".
- "Meer stacks voor grote klappen": GEMETEN. Icy Veins 30 nov: extra stacks opsparen voor pieken.
- Stacks lopen naast elkaar: GEMETEN. Tooltip: "Multiple uses may overlap".

### S2 - OK (quiz stap 2 = 33917 Mangle)
- Mangle en Thrash op cooldown: GEMETEN in Icy Veins, Method en Wowhead-gids.
- Moonfire op het doel: GEMETEN. Method 2 dec en Wowhead-gids zetten het bovenaan.
- Red Moon vervangt Moonfire: GEMETEN. TraitDefinition-rij ID 140103: SpellID 1252871, OverridesSpellID 8921. Icy Veins 30 nov: "Red Moon (which replaces Moonfire)". Dus "(or ... if you took it)" klopt.
- Red Moon op cooldown: GEMETEN. Icy Veins 30 nov en Wowhead-gids ("Cast Red Moon on cooldown"). Tooltip: 30 s cooldown.

### S3 - OK (quiz stap 3 = 61336 Survival Instincts)
- Frenzied Regeneration vlak voor de klap: GEMETEN. Method 2 dec: "slightly before taking incoming damage". Tooltip: 24% leven over 3 s, 36 s cooldown.
- Barkskin vaak: GEMETEN. Icy Veins 30 nov: "on CD as much as possible". Tooltip: 20%, 8 s, 1 min.
- Survival Instincts voor de grootste klappen: GEMETEN. Icy Veins 30 nov: grootste verdediging, bewaren voor gevaar. Tooltip: 50%, 6 s, 3 min.
- Incarnation en Lunar Beam zo vaak als kan: GEMETEN. Method 2 dec en Wowhead-gids ("as frequently as possible"). Lunar Beam is een talent met 1 min cooldown (tooltip).
- Kleine noot: ladingen van Survival Instincts. Tooltip zegt 1, Icy Veins zegt "2 charges baseline". De kaart noemt geen aantal. Geen fout.

### S4 - OK (quiz stap 4 = 6807 Maul)
- Rage over en veilig: Maul of Raze. GEMETEN. Icy Veins 30 nov: Rage op Raze (aanvallend) of Ironfur (verdedigend). Wowhead-gids: "Maul (offensively) or Ironfur (defensively)".
- Swipe als er niets anders is: GEMETEN. Wowhead-gids: "Cast Swipe if you have nothing else to press". Method DotC: Swipe als filler. Tooltip: geen cooldown, geen Rage.

### AOE - OK (laatste {SPELL} = Ironfur)
- "Same buttons": GEMETEN. Wowhead-gids: "The AoE and Single Target rotation of Guardian is essentially the same".
- Meer vijanden, meer stacks: AFGELEID (meer fysieke klappen tegelijk). Past bij Icy Veins 30 nov: het 85%-plafond (7-8 stacks) haal je bij 5-10 vijanden. GEMETEN.

### MISTAKE - OK
- Alle Rage in Maul is fout: GEMETEN. Wowhead-gids: "pressing Maul too often is a significant dps loss". Method 2 dec: Ironfur in balans houden met de aanvallende knop.

### HERO1 - FOUT
Huidige tekst: "Druid of the Claw: Ravage sometimes lights up in place of {SPELL:6807}: a bigger hit that also strikes enemies in front of you."

Wat klopt:
- Ravage komt soms in plaats van Maul. GEMETEN. Tooltip 441583: "Your auto-attacks have a chance to make your next Maul become Ravage". SpellEffect 1136165 (spell 441602): aura 332 met trigger 441605. Dat aura 332 "knop vervangen" betekent is AFGELEID (uit de betekenis van het nummer), A meldt hetzelfde.
- Grotere klap, ook vijanden voor je. GEMETEN in SpellEffect 12.1.7.71423: Ravage 441605 = 2,72 AP op het doel en 1,428 op anderen. Maul = 2,125. Raze = 2,125 (en 1,156 op anderen). Ravage is dus groter dan allebei.

Wat niet klopt:
1. **"lights up" is niet bewezen.** SpellActivationOverlay (12.1.7.71423) heeft geen rij voor 441583, 441585, 441602 of 441605. Positieve controle: de rij van 93622 Gore en 135286 wordt in hetzelfde bestand wel gevonden. GEMETEN. Of de knop toch gloeit, kan alleen in het spel blijken.
2. **Ook Raze wordt Ravage.** Tooltip 441602 (buff): "Your next [Raze / Maul] becomes Ravage. 20 seconds remaining". GEMETEN. S4 noemt Maul en Raze al samen; HERO1 noemt alleen Maul. Icy Veins 30 nov schrijft ook "Raze/Ravage at above 80 rage". GEMETEN. Een speler met Raze zoekt dus de verkeerde knop.
3. **"Ravage" is losse tekst, geen {SPELL}.** Met {SPELL:441605} komt de juiste clientnaam vanzelf in elke taal.
4. **Mist dat het kort duurt en dat je hem moet gebruiken.** Buff duurt 20 s (tooltip, GEMETEN). Method 2 dec DotC: "Ravage if above 60 rage", boven Thrash en Mangle. Icy Veins 30 nov: Raze/Ravage boven 80 Rage. GEMETEN. Dat een beginner hem anders laat verlopen, is AFGELEID.

**Voorstel (Engels):**
"Druid of the Claw: {SPELL:6807} (or {SPELL:400254}) sometimes turns into {SPELL:441605}: a bigger hit that also strikes enemies in front of you. Use it soon, if you have Rage to spare."

- Alle id's GEMETEN in SpellName 12.1.7.71423.
- "Use it soon, if you have Rage to spare": past bij de 20 s buff en bij de drempels van Method (60) en Icy Veins (80). Het botst niet met MISTAKE.
- quizAnswer: **niet veranderen.** HERO zit niet in de quiz.
- Bij bouwen: nlNL en de andere taalpakketten moeten mee.

### HERO2 - OK (met kanttekening)
Tekst: "Elune's Chosen: {SPELL:204066} on cooldown. Fill with {SPELL:8921} instead of {SPELL:213764}."
- Lunar Beam op cooldown: GEMETEN. Method 2 dec EC-volgorde, plek 3. Icy Veins 30 nov: Lunar Beam op cooldown.
- Moonfire als vuller in plaats van Swipe: GEMETEN. Method 2 dec EC: "Moonfire as filler" en "Moonfire pushes Swipe out of the rotation".
- Kanttekening: de Wowhead-gids (19 okt, ouder dan 12.1.7) zet bij beide hero-bomen Swipe als vuller. Icy Veins 30 nov AoE zegt "Moonfire or Swipe as filler", en haalde op 9 aug 2026 een "moonfire filler note" weg. GEMETEN. De nieuwste 12.1.7-bron (Method, 2 dec) steunt de kaart letterlijk. Het gaat alleen om de vuller. Daarom OK, geen TWIJFEL.

### W1 - OK
- Ironfur maakt pantser dikker, 7 s, stapelt: GEMETEN (tooltip).
- Pantser niet tegen magie: GEMETEN (Icy Veins 30 nov).
- Ursol's Warding: magische schade min 10% van je pantser-verlaging. GEMETEN (tooltip). "only a little" klopt.

### W2 - OK
- Mangle en Thrash zijn de Rage-knoppen: GEMETEN (tooltips).
- Scintillating Moonlight: vijanden met Moonfire doen 1% minder schade. GEMETEN (tooltip). "hit you softer" is waar. Het is wel weinig, maar geen fout.

### W3 - OK
- Frenzied Regeneration heelt over een paar seconden (3 s): GEMETEN.
- Barkskin kleine hap, snel terug (20%, 1 min): GEMETEN.
- Survival Instincts halveert schade, lange cooldown (50%, 3 min): GEMETEN.

### W4 - OK
- Maul zet Rage om in een grote klap (40 Rage, 212,5% AP): GEMETEN (tooltip).
- Ursoc's Fury geeft een schild van 35% van de schade bij Thrash en Maul: GEMETEN (tooltip).
- Swipe: geen cooldown, geen Rage: GEMETEN (tooltip).

### WAOE - OK
- Plafond: Icy Veins 30 nov: 85% pantser-verlaging, rond 7-8 stacks. GEMETEN.

### TERMS - OK
- Rage uit Mangle, Thrash, eigen auto-attacks en klappen die je krijgt: GEMETEN. Icy Veins 30 nov: auto-attack 4 Rage, zelf geraakt 3 Rage (maximaal 1 keer per seconde).
- "every melee hit you take" is iets te ruim, door die grens van 1 per seconde. Stuurt niemand verkeerd. Geen fout.
- Volle balk kan niet meer bevatten: Icy Veins 30 nov noemt een maximum van 100. GEMETEN.

## A vs B

| Sleutel | A | B | Eens? |
|---------|---|---|-------|
| IDEA | OK | OK | ja |
| S1 | OK | OK | ja |
| S2 | OK | OK | ja |
| S3 | OK | OK | ja |
| S4 | OK | OK | ja |
| AOE | OK | OK | ja |
| MISTAKE | OK | OK | ja |
| HERO1 | TWIJFEL | FOUT | inhoud ja, label nee. B voegt "(or {SPELL:400254})" toe |
| HERO2 | OK (met noot) | OK (met noot) | ja |
| W1 | OK | OK | ja |
| W2 | OK | OK | ja |
| W3 | OK | OK | ja |
| W4 | OK | OK | ja |
| WAOE | OK | OK | ja |
| TERMS | OK | OK | ja |
| quizAnswer | niet veranderen | niet veranderen | ja |

### Over HERO1
- A's voorstel: "Druid of the Claw: {SPELL:6807} sometimes turns into {SPELL:441605}: a bigger hit that also strikes enemies in front of you. Use it soon, if you have Rage to spare."
- Ik neem A's zin over en voeg "(or {SPELL:400254})" toe. Reden: de buff zegt zelf "Your next [Raze / Maul] becomes Ravage" (GEMETEN), en S4 noemt beide knoppen al. A zag dit ook, maar vond het "dezelfde knop voor de speler". Dat klopt niet helemaal: met het Raze-talent heet en toont de knop Raze, niet Maul.
- Waarom FOUT en niet TWIJFEL: "lights up" is een bewering zonder bewijs (geen overlay-rij, positieve controle werkte). Daarnaast mist de huidige zin Raze. Dat is meer dan twijfel.

### Wat A mist
- Niets groots. A dekte knopvolgorde S1-S4, AOE, MISTAKE en HERO2 al. Mijn bevindingen daar zijn gelijk.
