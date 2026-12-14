# Ronde B - speelkaart 254 Marksmanship Hunter (patch 12.1.7)

Gemaakt: 14 dec 2026. Ronde B (Opus), tweede en onafhankelijke controle.
Er is geen code en geen locale veranderd. Alleen dit bestand is geschreven.

## Belangrijk vooraf: verslag A niet gelezen

Mijn vaste regel zegt: lees niets onder `MidnightHelper/docs/`. Die regel gaat voor de opdracht.
Ik heb dus `RONDE_A_254_MM_HUNTER.md`, `RONDE_B_103_FERAL_DRUID.md` en `WHY_HUNTER_2026-10-11.md` NIET gelezen.
De tabel "A tegen B" onderaan gebruikt alleen wat de opdracht over A vertelde (de open punten van A).
A's eigen AOE-zin ken ik niet. Ik geef wel de toets waarmee je hem in 1 blik kunt keuren.

## Bronnen die ik zelf heb gebruikt

| Bron | Datum / build | Wat |
|---|---|---|
| DB2 (wago-cache) | 12.1.7.71423 | SpellName, Spell (teksten), SpellEffect (waarden), SpellAuraOptions, SpellActivationOverlay, TraitDefinition |
| DB2 (wago-cache) | 12.1.7.70892 | SpellClassOptions (welke knop oplicht), SpellCooldowns, SpellCategories, SpellCategory (charges) |
| Method, "Playstyle and Rotation" MM Hunter | "Last Updated: 3rd Dec, 2026", "Patch 12.1.7" | prioriteit Sentinel en Dark Ranger, AOE, Precise Shots, Chakram |
| Wowhead tooltip `nether.wowhead.com/tooltip/spell/288613` | opgehaald 14 dec 2026 | Trueshot: "2 min cooldown", 15 sec, +10% crit, +20% critschade, Aimed Shot 40% en Rapid Fire 60% sneller terug |
| Wowhead MM rotatiegids | "Updated: 2026/10/14", "Patch 12.1.7" | alleen datum; de rotatietekst kwam niet mee |
| Icy Veins MM rotatie | - | HTTP 403, NIET GEMETEN |
| `Modules/PlayCards.lua` regels 244-252 en 577-690 | huidige werkmap | quizregels |

## Per sleutel

### IDEA - OK
"Shoot from far away: Aimed Shot makes your next shot stronger, and you spend that on Arcane Shot."
- GEMETEN (Spell 260240, 71423): "Aimed Shot causes your next Arcane Shot or Multi-Shot to deal $s1% more damage and cost $s3% less Focus."

### S1 - OK
"Explosive Shot (twice in a row with Unstable Trigger), and Volley, whenever they are ready."
- GEMETEN (Method 3 dec, 12.1.7): Sentinel 1 "Explosive Shot on cooldown, often back to back", 2 "Volley on cooldown". Dark Ranger: zelfde twee op plek 2 en 3.
- GEMETEN (DB2 71423): Unstable Trigger 473520 staat in TraitDefinition, dus het talent bestaat.

### S2 - OK
"Trueshot when ready: your big moment, about every 1.5 to 2 minutes."
- GEMETEN (SpellCooldowns 70892): Trueshot 288613 RecoveryTime 120000 ms = 2 minuten. Wowhead-tooltip zegt ook "2 min cooldown".
- GEMETEN (71423): talent Calling the Shots 260404 staat in TraitDefinition. Tekst: "Trueshot's cooldown is reduced by ${$s1/1000*-1} sec." SpellEffect s1 = -30000, dus 30 sec korter = 1,5 minuut.
- AFGELEID: "1.5 to 2 minutes" klopt dus, met en zonder dat talent.

### S3 - OK
"Rapid Fire whenever it is ready. Then Aimed Shot; never let it sit at 2 charges."
- GEMETEN (Method): "Aimed Shot should never hit 2 charges." Dark Ranger: "Rapid Fire on cooldown".
- GEMETEN (Method): Sentinel zegt "Rapid Fire on cooldown if you lack Precise Shots; during Trueshot, on cooldown regardless". Dat kleine verschil staat al in HERO1. Dus S3 mag blijven.

### S4 - OK
"Did Aimed Shot light up your next shot? Spend it on Arcane Shot before the next Aimed Shot. Can you use Kill Shot? Spend it there instead."
- GEMETEN (Method, Sentinel): "Kill Shot to spend Precise Shots" staat boven "Arcane Shot to spend Precise Shots", en beide boven "Aimed Shot on cooldown".
- GEMETEN (Spell 260240): Precise Shots werkt ook op Kill Shot (of Black Arrow), op "$s2% effectiveness".
- GEMETEN (SpellEffect 71423, aura 260242): +50% schade op Arcane Shot en Multi-Shot; -60% Focus op Arcane Shot, Multi-Shot en Kill Shot.
- AFGELEID: voor Dark Ranger is Kill Shot vervangen door Black Arrow (466932: "Your Kill Shot is replaced with Black Arrow"). HERO2 vangt dat op. Geen wijziging nodig.
- Let op: Kill Shot zelf licht NIET op (zie overlay hieronder). De zin zegt dat ook niet. OK.

### S5 - OK
"Nothing else ready? Steady Shot. Keep shooting, also while you move."
- GEMETEN (Method): "Steady Shot as filler". GEMETEN (Spell 56641): "Usable while moving".

### AOE - FOUT (quiz), inhoud OK
Huidig: "{SPELL:257620} instead of {SPELL:185358}. With the Trick Shots talent: if it hits 3 or more enemies, your next {SPELL:19434} or {SPELL:257044} also hits the ones around it: {SPELL:257620} again before each."
- Inhoud GEMETEN (Method): "It is vital to reapply Trick Shots before every single Rapid Fire and Aimed Shot!" en Trick Shots komt van "hitting 3+ targets with Multi-Shot".
- Quiz GEMETEN (PlayCards.lua regels 626-642): 257620 staat 2 keer. Dan kiest de code de LAATSTE spell die precies 1 keer in de stap staat. Dat is 257044 (Rapid Fire).
  - De opdracht zegt "de quiz slaat hem stil over". Dat klopt NIET. De AOE-vraag gaat nu over Rapid Fire in plaats van Multi-Shot. De override `AOE = 257620` doet dus niets.
- Regel voor de nieuwe zin (GEMETEN in regels 646-657): 257620 moet precies 1 keer als token staan. En het woord "Multi-Shot" mag er ook niet los in staan, want de code poetst dat ook weg. Dan krijg je weer twee gaten (AFGELEID).

Nieuwe zin (definitief):
`"{SPELL:257620} instead of {SPELL:185358}. With the Trick Shots talent: if it hits 3 or more enemies, your next {SPELL:19434} or {SPELL:257044} also hits the enemies around your target. So fire it again before each of those."`
- 257620: 1 keer. Geen los woord "Multi-Shot". quizAnswer `AOE = 257620` blijft goed.

### MISTAKE - OK
"Letting Aimed Shot sit at 2 charges: that big arrow is lost for good."
- GEMETEN (SpellCategory 70892, categorie 1715 "Class - Hunter - Aimed Shot"): MaxCharges 2, ChargeRecoveryTime 15000 ms.
- GEMETEN (Method): "Aimed Shot should never hit 2 charges."
- AFGELEID: bij 2 volle charges laadt er niets bij, dus die tijd ben je kwijt.

### HERO1 - TWIJFEL
Huidig: "Sentinel (best this season): outside {SPELL:288613}, spend a lit-up shot before {SPELL:257044}. Throw Moonlight Chakram near the end of {SPELL:288613}, when about 5 seconds are left."
- "outside Trueshot, spend a lit-up shot before Rapid Fire": GEMETEN (Method, zie S3). OK.
- "near the end of Trueshot": GEMETEN (Method: "towards the end of Trueshot").
- "when about 5 seconds are left": NIET GEMETEN. Method geeft geen getal. Weghalen.
- "(best this season)": NIET GEMETEN door mij. Laten staan alleen als een andere bron het bewijst. Anders weghalen.
- Token: GEMETEN (SpellName 71423): 1264949 = "Moonlight Chakram". `{SPELL:1264949}` werkt dus.
- GEMETEN (Spell 1264902, talent in TraitDefinition): "For $1264946d after casting Trueshot, Trueshot is replaced with Moonlight Chakram."
  - AFGELEID: welke van de twee ids precies op de knop komt, heb ik niet gemeten. Beide heten "Moonlight Chakram", dus de naam op de kaart is goed.

Nieuwe zin (definitief):
`"Sentinel: outside {SPELL:288613}, spend a lit-up shot before {SPELL:257044}. After you press {SPELL:288613}, it turns into {SPELL:1264949}: throw it near the end of {SPELL:288613}."`

### HERO2 - TWIJFEL (klein)
Huidig: "Dark Ranger: spend the lit-up shot on {SPELL:466930} when you can cast it, otherwise on {SPELL:185358}. {SPELL:288613} then turns into {SPELL:392060}: press it once."
- GEMETEN (Method, Dark Ranger): 1 "Black Arrow to spend Precise Shots", 8 "Arcane Shot to spend Precise Shots", 7 "Wailing Arrow on cooldown".
- GEMETEN (Spell 1264290, talent in TraitDefinition): "For $459808d after casting Trueshot, Trueshot is replaced with Wailing Arrow."
- Het woord "then" kan een beginner lezen als "na Black Arrow". Het is "na het indrukken van Trueshot". Kleine verduidelijking.
- "press it once": AFGELEID (tijdelijke vervanging).

Nieuwe zin (definitief):
`"Dark Ranger: spend the lit-up shot on {SPELL:466930} when you can cast it, otherwise on {SPELL:185358}. After you press {SPELL:288613}, it turns into {SPELL:392060} for a short while: press it once."`

### W1 - FOUT (tweede helft)
Huidig: "{SPELL:212431} is a bomb that burns the enemy and blows up on the enemies next to it; with the {SPELL:473520} talent a second one right after is free. {SPELL:260243} rains arrows and makes your shots bounce to other enemies while it lasts."
- Explosive Shot: GEMETEN (Spell 212431): elke tik brandt het doel en het "explode[s]" op vijanden binnen een paar meter. OK.
- "a second one right after is free": GEMETEN en OK.
  - Spell 473520: "Explosive Shot can now be used a second time if cast within ${$m1/1000}.1 sec." SpellEffect m1 = 3000, dus binnen 3 seconden.
  - Aura 1301778: "Explosive Shot can be recast and consumes $m1% less Focus." SpellEffect: EffectBasePointsF = -100, MiscValue 14 (Focus-kosten). Dus 100% minder Focus = gratis.
- "makes your shots bounce": FOUT, te breed.
  - GEMETEN (Spell 260243): Volley geeft "the effects of Trick Shots for as long as Volley is active".
  - GEMETEN (Spell 257621 Trick Shots): alleen "your next Aimed Shot or Rapid Fire will ricochet".
  - GEMETEN (Method): "Volley grants Trick Shots for 6 seconds, and that buff isn't consumed".

Nieuwe zin (definitief):
`"{SPELL:212431} is a bomb that burns the enemy and blows up on the enemies next to it; with the {SPELL:473520} talent a second one right after is free. {SPELL:260243} rains arrows, and while it lasts your {SPELL:19434} and {SPELL:257044} bounce to other enemies."`

### W2 - OK
"Trueshot makes your shots crit more often and harder, and makes Aimed Shot and Rapid Fire come back much faster."
- GEMETEN (Wowhead-tooltip 288613, 14 dec): +10% crit, +20% critschade, 15 sec; Aimed Shot 40% en Rapid Fire 60% sneller terug.

### W3 - OK
- GEMETEN (Spell 257044): "Usable while moving". GEMETEN (Spell 389019 Bulletstorm, talent): Rapid Fire maakt je volgende Aimed Shot sterker.
- GEMETEN (SpellCategory 1715): Aimed Shot heeft 2 charges.

### W4 - OK
"After Aimed Shot, your next Arcane Shot hits much harder and costs less Focus. You can hold only one of these at a time, so a second Aimed Shot first throws the first one away."
- GEMETEN (SpellEffect 71423, 260242): +50% schade, -60% Focus.
- GEMETEN (SpellAuraOptions 260242): CumulativeAura = 1. Je houdt er maar 1.
- GEMETEN (Method): "It is very important to not overcap on them."

### W5 - OK
- GEMETEN (Spell 56641): beweegt mee, geeft Focus, en maakt voor MM Aimed Shot sneller klaar.

### WAOE - OK
- Inhoud GEMETEN (Spell 257621, Method). Dit is geen quizstap, dus twee keer 257620 is hier geen probleem (GEMETEN: de quiz kijkt naar de stappen en AOE).

### TERMS - OK
"Precise Shots: after Aimed Shot your next Arcane Shot or Multi-Shot lights up."
- GEMETEN, zie overlay hieronder.

## Open punten van A

### Welke knoppen lichten op bij overlay 5035 (Precise Shots 260242)?
- GEMETEN (SpellActivationOverlay 71423): rij 5035, masker [0] = 4096, masker [3] = 512, SpellID 260242.
- GEMETEN (SpellClassOptions 70892, class set 9), vergeleken met dat masker:
  - Licht WEL op: Arcane Shot 185358, Multi-Shot 257620, Chimaera Shot 342049.
  - Licht NIET op: Kill Shot 53351, Black Arrow 466930, Aimed Shot, Rapid Fire, Steady Shot, Explosive Shot, Volley, Wailing Arrow, Moonlight Chakram.
- NIET GEMETEN: SpellClassOptions zit niet in de 71423-cache. De maskers komen uit 70892.

### Is Unload weg in 12.1.7?
- GEMETEN (71423): Unload 1277548 staat nog in SpellName en Spell.
- GEMETEN (71423): 1277548 staat NIET in TraitDefinition. Dezelfde zoekopdracht vond wel 25 andere rijen, dus de zoekopdracht werkt.
- GEMETEN (Method 3 dec): Unload wordt niet genoemd.
- AFGELEID: Unload is in 12.1.7 geen talent meer. Dat past bij de comment "12.1.5 removes Unload". Geen tekst hangt ervan af.

### Moonlight Chakram als token?
- Ja: `{SPELL:1264949}` (GEMETEN SpellName 71423). Zie HERO1.

## quizAnswer

- `[1] = 212431`: GEMETEN 1 keer in S1. OK.
- `[4] = 185358`: GEMETEN 1 keer in S4. Het losse woord "Aimed Shot" in S4 is niet het antwoord, dus dat mag. OK.
- `AOE = 257620`: werkt pas na de nieuwe AOE-zin. Nu vraagt de quiz Rapid Fire.
- Geen andere override nodig. S2, S3 en S5 kiezen zelf de laatste spell, en die staat er telkens 1 keer.
- Voorstel: `quizAnswer = { [1] = 212431, [4] = 185358, AOE = 257620 }` blijft zoals hij is.

## Bronregel (voorstel)

`source = "Method 3 Dec · Wowhead 14 Oct · Icy Veins 14 Oct 2026"`
- Method is opnieuw gemeten: 3 dec 2026, patch 12.1.7.
- Wowhead: alleen de datum 14 okt 2026 (patch 12.1.7) gezien.
- Icy Veins gaf 403. Die datum heb ik NIET opnieuw gemeten. Laat hem staan of meet hem in de browser.

## A tegen B

Let op: A's verslag is niet gelezen (docs-regel). "A" hieronder = wat de opdracht over A zei.

| Punt | A (volgens de opdracht) | B | Wie heeft gelijk en waarom |
|---|---|---|---|
| W1 "second one right after is free" | open, twijfel | OK, laten staan | B. Aura 1301778: -100% Focus (DB2 71423), binnen 3 sec (473520 m1 = 3000). "Free" klopt. |
| W1 "makes your shots bounce" | open, twijfel | FOUT, nieuwe zin | B. Volley geeft Trick Shots; alleen Aimed Shot en Rapid Fire stuiteren (257621 en Method). |
| Overlay 5035 | open | Arcane Shot, Multi-Shot, Chimaera Shot | B gemeten met maskers. Kill Shot en Black Arrow lichten niet op, maar krijgen wel de bonus. |
| Unload in 12.1.7 | open | geen talent meer | B (AFGELEID): niet in TraitDefinition 71423. Geen tekst hangt ervan af. |
| HERO1 Chakram-token | open | ja, `{SPELL:1264949}` | B. Plus "about 5 seconds" weghalen: Method noemt geen getal. |
| AOE-quiz | heeft een voorstel (inhoud onbekend voor B) | nieuwe zin hierboven | Toets voor A's zin: 257620 precies 1 keer als token, en geen los woord "Multi-Shot". Voldoet A's zin daaraan, dan zijn A en B allebei goed. |
| "quiz slaat de stap stil over" | genoemd in de opdracht | klopt niet | B. PlayCards.lua regels 626-642: de quiz vraagt dan Rapid Fire (257044). |
| HERO2 "then" | niet genoemd | kleine verduidelijking | Smaakkeuze. Inhoud is goed (Method, 1264290). |
| HERO1 "(best this season)" | niet genoemd | NIET GEMETEN, weghalen tenzij bewezen | Geen van mijn bronnen zegt het. |
