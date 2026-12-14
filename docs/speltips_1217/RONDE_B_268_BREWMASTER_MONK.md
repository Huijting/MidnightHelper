# Ronde B — speelkaart 268 Brewmaster Monk (12.1.7, interface 120107)

Onafhankelijke tweede blik op de 6 punten van ronde A. Alleen gelezen en gemeten. Geen code en geen locales aangepast.
Datum: 14 dec 2026.

## Uitslag

| # | Punt van A | Oordeel B | Kort |
|---|---|---|---|
| 1 | AOE: Spinning Crane Kick alleen bij verzamelen | **BEVESTIGD** (met kanttekening) | Nieuwste gids (Icy Veins Easy Mode, 30 nov) zegt het letterlijk. Shado-Pan-lijsten van Wowhead en Method houden SCK nog als laatste vuller, maar Tiger Palm is nooit fout. |
| 2 | `quizAnswer.AOE = 325153` | **BEVESTIGD** | 325153 staat 1 keer in A's AOE-tekst. Anders zou de quiz naar 322729 vragen, juist de knop die de tekst afraadt. |
| 3 | W4 "miss" → "do no damage" | **ANDERS** | Allebei waar (gemeten). Advies: oude tekst houden, geen vertaalwerk nodig. A's tekst mag ook. |
| 4 | S2: 322507 of 1241059 | **ANDERS** | Infusion is GEEN override, het is een keuzeknoop (je kiest er één). Elk vast antwoord slaat de andere groep over. Lichte voorkeur `[2] = 1241059`; beste is een kleine codefix (zie onderaan). |
| 5 | W2 "has to be there before the hit lands" te streng | **ANDERS** | Oude zin is niet fout. A's reden (schild eet ook Stagger-tikken) heb ik NIET GEMETEN. Zachtere zin mag; voorstel hieronder. "For longer" klopt: 16 s tegen 8 s (gemeten). |
| 6 | Bronregel `Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026` | **BEVESTIGD** | Alle drie de datums zelf gezien. Let op: dat zijn de nieuwste pagina's per site, niet de rotatiepagina's. |

De andere sleutels (IDEA, S1, S3, S4, MISTAKE, HERO1, HERO2, W1, W3, WAOE, TERMS) kloppen. Ik vond geen fout die A miste.

## Bronnen die ik zelf zag

- **DB2** via `tools/gamedata.py` (direct, zonder `_probe.py`), retail build **12.1.7.71423** (12 dec 2026): SpellName, Spell, SpellEffect, SpellMisc/Duration, TraitNode, TraitNodeEntry, TraitDefinition, TraitTreeLoadout.
- **Wowhead** Brewmaster rotatiegids (Sinzhu), bijgewerkt **13 okt 2026**.
- **Icy Veins** rotatiepagina (Sinzhu), "Last Updated: Oct 12, 2026" (12.1.5).
- **Icy Veins** Easy Mode (Sinzhu), "Last Updated: Nov 30, 2026", changelog "30 Nov. 2026: Reviewed for Patch 12.1.7".
- **Method** playstyle-pagina (Nate), "Last Updated: 14th Oct, 2026" (12.1.5).
- **Method** overzicht (Nate), "Last Updated: 10th Dec, 2026" (12.1.7).
- **Method** talentpagina (Nate), "Last Updated: 5th Dec, 2026".

## Per punt

### 1. AOE-slotzin over Spinning Crane Kick (322729) — BEVESTIGD

- GEMETEN (Icy Veins Easy Mode, 30 nov 2026): "Spinning Crane Kick is only used as a gathering tool and will not be used even in AoE combat." En: "If fighting multiple targets, you will still use Tiger Palm instead of Spinning Crane Kick."
- GEMETEN (Wowhead, 13 okt 2026), Master of Harmony AoE: "Even in AoE, you must still spend most of your spare Energy on Tiger Palm … will rarely, if ever, cast Spinning Crane Kick."
- GEMETEN, de kanttekening: Wowhead Shado-Pan AoE eindigt met "Use Spinning Crane Kick when there are no other abilities to press and Blackout Combo is not active". De Method AoE-lijst (14 okt) eindigt ook met Spinning Crane Kick.
- GEMETEN (Wowhead 13 okt; Icy Veins 12 okt): bij het verzamelen "a cast or two of Spinning Crane Kick as you are moving around to gather them".
- AFGELEID: A's zin is veilig voor beide hero-paden. Tiger Palm in een groep is nergens fout; SCK als laatste vuller (alleen Shado-Pan) is een kleine winst die niet op een simpele kaart hoeft.
- De rest van A's zin klopt (GEMETEN in DB2):
  - Keg Smash 121253 raakt het doel en "all other enemies within $A2 yds", minder schade boven 5 doelen.
  - Exploding Keg 325153 raakt "nearby enemies" op de plek waar hij landt.
  - Breath of Fire 115181: "Breathe fire on targets in front of you".

### 2. `quizAnswer.AOE = 325153` — BEVESTIGD

- GEMETEN (tekst van A): 325153 staat precies 1 keer in de AOE-stap. Dus de code kiest hem echt en wijkt niet uit.
- AFGELEID: zonder deze regel vraagt de quiz de laatste spell, 322729. Dat is de knop die de zin juist afraadt.
- AFGELEID: Exploding Keg is een talent. Een speler op max level die hem niet heeft, krijgt deze vraag overgeslagen (`skipUnknown`). Dat is goed gedrag.

### 3. W4: "miss their melee attacks" of "do no damage" — ANDERS (allebei waar)

GEMETEN (DB2 12.1.7.71423, Exploding Keg 325153):
- Tooltip: "causing their melee attacks to deal $s2% reduced damage for the next $d". De waarde s2 = −100 (aura 344).
- Een tweede effect is aura 54 met waarde −99. Dat dit de kans om te raken is, is AFGELEID uit het aura-nummer.
- Debufftekst (AuraDescription): "Misses melee attacks."
- Duur: 3000 ms ("for a moment" klopt).

Oordeel: de oude tekst volgt de debufftekst, A's tekst volgt de tooltip. Allebei waar.
Advies: oude tekst houden. Dan hoeven de vertalingen niet opnieuw. Kiest de bouwchat toch A's zin, dan is dat ook goed.

### 4. S2: Celestial Brew 322507 of Celestial Infusion 1241059 — ANDERS

GEMETEN (DB2 12.1.7.71423):
- Infusion 1241059 is **geen override** van 322507. TraitDefinition `OverridesSpellID = 0` voor de Brew-definities (106465, 129679) en de Infusion-definities (138295, 140379, 140901).
- Het is een **keuzeknoop**: TraitNode 101067 (boom 1000, Type 2 = keuze). Daarin zit entry 124841 (def 129679 → 322507) en entry 136146 (def 140901 → 1241059).
- Geen SpellEffect start de ene spell vanuit de andere. Controle: dezelfde zoekvraag met 228563 vond wél een regel (196736 effect 4), dus de lege uitslag telt.
- Blizzard schrijft ze zelf als "of-of". Talent 1236378: "Casting $?s322507[Celestial Brew]?s1241059[Celestial Infusion]…".

AFGELEID uit de code (PlayCards.lua, `KnowsOne`, `skipUnknown`):
- Een speler met Infusion op max level "kent" 322507 niet. Met `[2] = 322507` slaat de quiz S2 dus over voor hem.
- Met `[2] = 1241059` gebeurt hetzelfde voor Brew-spelers.
- `CHOICE_TWINS` past hier niet. Dat is alleen voor versies met dezelfde naam. Hier zou de quiz dan vragen naar een knop met een andere naam en een ander icoon dan wat de speler heeft.

Welke komt het meest voor?
- GEMETEN: Icy Veins Easy Mode (30 nov) noemt alleen Celestial Infusion ("You can also use Celestial Infusion…").
- GEMETEN: Wowhead (13 okt) noemt Infusion in de hoofdtekst ("You also have Celestial Infusion and Fortifying Brew for defense").
- GEMETEN: Method talenten (5 dec): "you can swap between Celestial Brew and Celestial Infusion depending on the encounter".
- AFGELEID: Infusion lijkt de standaard voor de meeste spelers. Daarom een **lichte voorkeur voor `[2] = 1241059`**. Dat is ook gewoon de laatste spell van S2, dus je zou `[2]` ook mogen weglaten.
- Beste oplossing is de codefix onderaan.

De S2-tekst zelf blijft zoals hij is. Beide spells staan er 1 keer in.

### 5. W2 "so it has to be there before the hit lands" — ANDERS

- GEMETEN (DB2): Celestial Brew 322507 is een schild (absorb van $s1) van 8 s.
- GEMETEN (DB2): Celestial Infusion 1241059 vangt s2 = 30% van elke klap op, tot een maximum ($s1), 16 s lang. Dus "for longer" klopt.
- AFGELEID: een schild vangt alleen schade die ná het opzetten komt. Voor de klap zelf is de oude zin dus niet fout.
- NIET GEMETEN: A's reden, dat het schild ook Stagger-tikken opeet. Dat heb ik niet kunnen meten.
- AFGELEID: "has to" klinkt als een harde regel, terwijl HERO2 zegt "use one even without a big hit". Een zachtere zin past beter bij HERO2 en is net zo waar.

Voorstel (definitief hieronder): "so press it just before a big hit".

### 6. Bronregel — BEVESTIGD

- GEMETEN: Method overzicht "Last Updated: 10th Dec, 2026" (Patch 12.1.7).
- GEMETEN: Icy Veins Easy Mode "Last Updated: Nov 30, 2026" (12.1.7).
- GEMETEN: Wowhead rotatiegids bijgewerkt 13 okt 2026.

Kanttekening: de rotatiepagina's zelf zijn ouder (Icy Veins 12 okt, Method playstyle 14 okt). Method 12.1.7 meldt: "With Patch 12.1.7, Brewmaster didn't receive any changes." (GEMETEN, 10 dec). De rotatie van oktober geldt dus nog (AFGELEID).

Let op voor de bouwchat: de huidige `source` in PlayCards.lua is nog "Icy Veins 12 Oct · Method 14 Oct · Wowhead 13 Oct 2026". Die moet dan mee veranderen.

## Andere sleutels (kort nagelopen)

- **IDEA** — GEMETEN:
  - Keg Smash: brews −3 s (s4).
  - Tiger Palm: "Reduces the remaining cooldown on your Brews by $s3 sec".
  - Press the Advantage 418359: "Your main hand auto attacks reduce the cooldown on your Brews by …".
  - Klopt.
- **S1 / W1 / TERMS** — GEMETEN:
  - Purifying Brew 119582 haalt 50% weg (s1 = 50).
  - Wowhead (13 okt): 2 charges, geel bij 30–59%, rood vanaf 60%.
  - Easy Mode (30 nov): "when you are about to reach 2 charges".
  - Klopt.
- **S3 / MISTAKE** — GEMETEN:
  - Icy Veins (12 okt): "absolutely imperative that you have enough Energy to cast Keg Smash on cooldown".
  - Blackout Combo 196736/228563: Tiger Palm +100% schade ("twice as hard").
  - Klopt.
- **S4** — GEMETEN:
  - Wowhead: "Invoke Niuzao and Exploding Keg are used on cooldown".
  - Kleine nuance: Icy Veins zegt Niuzao alleen als het gevecht nog 25 s of langer duurt. Op een simpele kaart geen fout.
- **HERO1** — GEMETEN:
  - Icy Veins (12 okt): Shado-Pan "best choice" voor Standard Mythic+.
  - Method talenten (5 dec): "Mythic+ Standard (Shado-Pan) - Recommended".
  - Tijdens Niuzao: Breath of Fire en Keg Smash (Icy Veins AoE-punten 4 en 5, Method, Wowhead).
- **HERO2** — GEMETEN (DB2):
  - 1236378: Celestial Brew/Infusion "guarantees that your next … casts of Tiger Palm will trigger a Harmonic Surge".
  - 1270958: Brew/Infusion geeft Potential Energy; "your next cast of Tiger Palm … to cause a Harmonic Surge".
  - 1236377: Harmonic Surge doet Nature-schade en heelt "up to … injured allies".
  - "2 charges, at 2 use one": Icy Veins en Wowhead "if at two charges".
  - Klopt.
- **W3** — GEMETEN:
  - Keg Smash raakt alles bij het doel.
  - Shuffle 5 s (s6). Brews sneller terug.
  - Blackout Kick geeft Shuffle (met 117906).
  - Blackout Combo +100% Tiger Palm.
  - Klopt.
- **W4** — GEMETEN:
  - Breath of Fire laat Keg Smash-doelen branden (123725) en minder schade doen.
  - Exploding Keg reset Keg Smash.
  - Niuzao neemt 40% van je Stagger over (25 s).
  - Tiger Palm haalt brews terug.
  - Klopt.
- **WAOE** — GEMETEN:
  - Spinning Crane Kick geeft Shuffle (DB2 via 322700; Icy Veins "Spinning Crane Kick also applies Shuffle"; Easy Mode).
  - Past bij de nieuwe AOE-zin.
  - Klopt.
- Niet fout, wel gemist (optioneel, geen must):
  - Easy Mode noemt de Apex-talent Bring Me Another: Keg Smash wordt soms Empty Barrel.
  - Easy Mode zegt ook dat Keg Smash de cooldown van Breath of Fire reset.
  - Allebei staan niet op de kaart. Ze maken geen zin fout.

## Definitieve enUS-teksten

Alleen deze twee sleutels veranderen. Al het andere blijft zoals het nu in `Locales/enUS.lua` staat.

**AOE** (A's tekst, ongewijzigd overgenomen):
```
Same buttons: {SPELL:121253} and {SPELL:325153} already hit the whole group, {SPELL:115181} only the enemies in front of you. Keep using {SPELL:100780} after {SPELL:205523}, also in a pack; {SPELL:322729} only while you gather enemies.
```

**W2** (zachtere zin):
```
{SPELL:322507} puts a shield on you that soaks up damage, so press it just before a big hit. {SPELL:1241059} (same talent spot, you pick one) instead soaks a part of every hit for longer.
```

**W4** blijft zoals hij is (A's variant "makes their melee attacks do no damage for a moment" is ook juist, maar niet nodig).

**S2** blijft zoals hij is.

## quizAnswer

```
quizAnswer = { [2] = 1241059, [3] = 121253, [4] = 132578, AOE = 325153 }
```

- `[2] = 1241059`: lichte voorkeur (AFGELEID, zie punt 4). `[2] = 322507` houden kan ook. Elke keuze slaat op max level de andere groep over.
- `[3] = 121253` en `[4] = 132578`: ongewijzigd.
- `AOE = 325153`: nieuw (punt 2).

Bronregel (`source`): `Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026`.

## Voor de bouwchat (voorstel, niet gedaan)

Kleine codefix, zodat geen enkele speler de S2-vraag mist. Laat `quizAnswer[step]` ook een lijst mogen zijn, bijvoorbeeld `[2] = { 322507, 1241059 }`. De quiz kiest dan de eerste spell die de speler kent (`KnowsOne`), en anders de eerste uit de lijst. Dit is een ontwerpidee (AFGELEID). Het is niet getest.
