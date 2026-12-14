# Ronde B — speelkaart 581, Vengeance Demon Hunter (tank)

Datum: 14 dec 2026. Patch 12.1.7, interface 120107. Alleen gelezen en gemeten, niets veranderd.

## Mijn bronnen (zelf gelezen, met datum)

- **Icy Veins**, rotatiepagina, "Last Updated: Nov 30, 2026", changelog "30 Nov. 2026: Reviewed for Patch 12.1.7".
  https://www.icy-veins.com/wow/vengeance-demon-hunter-pve-tank-rotation-cooldowns-abilities
- **Method**, Playstyle and Rotation, "Patch 12.1.7 Last Updated: 2nd Dec, 2026" (plus de Talents-pagina, zelfde datum).
  https://www.method.gg/guides/vengeance-demon-hunter/playstyle-and-rotation
- **Wowhead**, Rotation Guide, Itamae, "Updated: 2026/11/24" (gelezen via de zoek-uitsnede; de pagina zelf geeft 403).
- **DB2-tabellen** van build 12.1.7.71423 (wago-cache op deze pc): SpellName, Spell, SpellEffect, SpellDuration,
  SpellCategory, SpecializationSpells, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode.

## Uitkomst in het kort

- 3 van de 3 twijfels van ronde A: **eens**. Zelfde nieuwe regels als A.
- 3 open vragen voor mij: **geen fout**. Geen extra wijziging nodig.
- Al het andere op de kaart: **klopt**, ook met mijn eigen bronnen.

---

## Punt 1 — S2 en W2: "about a third"

**Eens met A.** "Een derde" is te laag voor wie de aanbevolen talenten heeft.

- GEMETEN (DB2): Fiery Brand duurt 12 s, 1 lading, 60 s laden. Metamorphosis duurt 15 s, 120 s laden.
- GEMETEN (DB2): Down in Flames = 12 s minder laden en 1 lading extra. Vengeful Beast = Meta 5 s langer.
- GEMETEN (Icy Veins 30 nov): Meta duurt "15 seconds, or 20 seconds with Vengeful Beast".
- GEMETEN (Icy Veins 30 nov): voor Annihilator verlaagt World Killer het gemiddelde laden van Meta naar "between 60 and 80 seconds".
- GEMETEN (Icy Veins 30 nov): Untethered Rage geeft soms een extra Meta van 10 s.
- AFGELEID (rekenen, zonder overlap):
  - Kale kaart: 12/60 + 15/120 = 32,5 %. Dan klopt "een derde".
  - Met Down in Flames + Vengeful Beast: 12/48 + 20/120 = ongeveer 42 %.
  - Met Annihilator en World Killer (Meta elke ~70 s): 25 % + ongeveer 29 % = ongeveer de helft, plus de extra Meta's.
- Dus: een vast getal klopt voor de ene speler wel en voor de andere niet. "A big part" klopt voor iedereen.

**Nieuwe S2 (quiz-stap):**

```
{SPELL:204021} and {SPELL:187827} close to on cooldown, taking turns. Together they cover a big part of the fight; {SPELL:203720} fills the gaps.
```

**Nieuwe W2:**

```
{SPELL:204021} makes you take far less damage and sets the enemy on fire. {SPELL:187827} gives you extra health and much more armor. Each lasts only a short time, so use them one after the other: together they cover a big part of the time, and {SPELL:203720} covers the rest.
```

- GEMETEN (DB2 + Icy Veins 30 nov): Fiery Brand = 40 % minder schade op ALLES wat je krijgt, plus een brandend effect op de vijand.
- GEMETEN (Icy Veins 30 nov): Meta = 40 % meer leven en 200 % meer armor. "far less" en "much more" kloppen.
- GEMETEN (Method 2 dec, Wowhead 24 nov, Icy Veins 30 nov): alle drie zeggen "zo vaak mogelijk" of "on cooldown".
  "close to on cooldown" klopt.

## Punt 2 — S2-quiz vraagt hetzelfde als S1

**Eens met A.**

- AFGELEID (code PlayCards.lua regel 675-679): zonder override vraagt S2 de laatste spell = Demon Spikes (203720).
  S1 vraagt ook Demon Spikes. Twee keer dezelfde vraag.
- Oplossing: `[2] = 204021` (Fiery Brand).

**Quiz-regels gecontroleerd op de nieuwe S2:**

- Elke spell staat één keer in de stap (204021, 187827, 203720). OK.
- De naam "Fiery Brand" staat niet als los woord in de zin. Dus geen extra gat. OK.
- Fout-antwoorden komen uit de andere stappen (263642, 258920, 204596, 247454, 228477, 212084). Genoeg keus. OK.

Kleine kanttekening (GEMETEN): Fiery Brand is een talent (TraitDefinition 117869), geen vaste spec-spell.
Heeft een speler op max level hem niet, dan slaat de quiz deze stap gewoon over (code regel 680-682).
Metamorphosis (187827) is wél een vaste spec-spell (SpecializationSpells, spec 581). Dat kan ook als antwoord.
Mijn keus blijft 204021, zoals A: het is de eerste knop van de stap en vrijwel iedere Vengeance heeft hem.

**Definitieve quizAnswer:**

```
quizAnswer = { [2] = 204021, [3] = 263642 },
```

## Punt 3 — W4 en TERMS: "up to 5" en "up to 2"

**Eens met A.**

- GEMETEN (Icy Veins 30 nov, letterlijk): "up to 2 for Soul Cleave and up to 5 for Spirit Bomb, further increased to 3
  and 6 respectively if you talent into the second Apex Talent point Untethered Rage."
- GEMETEN (Icy Veins 30 nov): het eerste punt van die knoop geeft al de extra soul. Eén punt is genoeg.
- GEMETEN (Method 2 dec): "Spirit Bomb with 6 souls", "Soul Cleave with 3 souls".
- GEMETEN (DB2): basis 5 (Spirit Bomb $s2) en 2 (Soul Cleave $s3). Untethered Rage 1270448: "can consume an additional soul fragment".

**Nieuwe W4:**

```
Every soul you eat heals you, and {SPELL:247454} and {SPELL:228477} hit harder for each soul they eat. {SPELL:247454} eats up to 5 at once (6 with the right talent) but has a cooldown; {SPELL:228477} eats up to 2 (3 with the right talent), hits what is in front of you and heals you on top.
```

**Nieuwe TERMS:**

```
Souls are little orbs that break out of enemies, mostly from {SPELL:263642}. Eating one heals you, more if you just took a lot of damage. {SPELL:228477} eats up to 2 and {SPELL:247454} up to 5 (3 and 6 with the right talent), and both hit harder for every soul they eat.
```

W4 en TERMS zijn geen quiz-stappen. Toch nagekeken: geen spell dubbel binnen een zin waar het uitmaakt.

- GEMETEN (DB2): Soul Cleave raakt "all other enemies in front of you" en heelt je. Klopt.
- GEMETEN (Icy Veins 30 nov): een soul heelt 6 % van de schade van de laatste 5 s, of 1 % van je leven. "more if you just
  took a lot of damage" klopt.

## Open vraag A — Spirit Bomb: "5+" (S4) of "ideally 6" (Method)?

**Geen fout. S4 blijft.**

- GEMETEN (Icy Veins 30 nov): "Cast Spirit Bomb ... with at least 5 Soul Fragments".
- GEMETEN (Wowhead 24 nov): "Use Spirit Bomb with 5+ Souls".
- GEMETEN (Method 2 dec): "Use Spirit Bomb, ideally with 6 souls".
- AFGELEID: Method zegt 6 omdat de max met het talent 6 is. "ideally" = het mooiste, geen ondergrens.
  Twee van de drie bronnen zeggen letterlijk 5+. Voor een beginner is "5 or more" goed.
  Met de nieuwe W4 ("6 with the right talent") ziet de speler ook dat 6 kan.

## Open vraag B — Fel Devastation: "below 70% health" of "whenever it is ready"?

**Geen fout. S5 blijft.**

- GEMETEN (Wowhead 24 nov): in de tabel "Offensive Cooldowns": "Generally on cooldown". In de tabel "Defensive
  Cooldowns": "Generally on cooldown when you are below 70% health". In de prioriteit: "Use Fel Devastation if you
  have at least 50 Fury".
- GEMETEN (Icy Veins 30 nov): gewoon "Cast Fel Devastation", zonder leven-voorwaarde.
- GEMETEN (Method 2 dec): "when you have Fiery Brand applied to the target" (voor extra schade).
- AFGELEID: de 70 % is alleen Wowhead's tip voor als je hem als verdediging bewaart. Alle drie gebruiken hem in de
  rotatie zonder leven-grens. "whenever it is ready" is de eenvoudige beginnersversie en klopt.
  De Method-tip (samen met Fiery Brand) laat ik weg: dan komt er een tweede spell in S5 en wordt de quiz lastiger.
- GEMETEN (DB2): Fel Devastation raakt "enemies directly in front of you" en heelt je (via 320639, vast voor spec 581).

## Open vraag C — S2 "taking turns" tegenover HERO1 "Meta met Fiery Brand"

**Geen botsing. Niets veranderen.**

- GEMETEN (Icy Veins 30 nov): "maintaining a high spread of defensive uptime alongside our other major defensive
  cooldown" = om de beurt, voor verdediging. Dat is S2.
- GEMETEN (Icy Veins 30 nov): "For Annihilator you want to align at least a portion of Metamorphosis with Fiery Brand
  ... which only causes some overlap". En: "you can get away with some defensive overlap for more damage".
- GEMETEN (Method 2 dec, Annihilator): "Use Fiery Brand, if you have ... Metamorphosis available".
- AFGELEID: S2 is de basis (om de beurt). HERO1 is de extra tip alleen voor Annihilator, en zegt zelf "if you can spare
  it". Dat is precies wat Icy Veins zegt: een beetje overlap als het veilig is.

## De rest van de kaart (eigen controle)

- **HERO1** klopt.
  - GEMETEN (Icy Veins 30 nov): Annihilator is "best choice" bij één doel én bij groepen.
  - GEMETEN (Method 2 dec): "Use Metamorphosis if you have 0 or 1 stacks of Voidfall". Icy Veins: "unless you currently
    have 2 or more stacks". Klopt met "at 0 or 1 stacks".
  - GEMETEN (DB2 1253391 Meteoric Fall): "While at 3 stacks of Voidfall, Spirit Bomb and Soul Cleave consumes all 3".
    Het is een gewone knoop (TraitNode 109446, Type 0, geen keuze-knoop) in de Annihilator-boom (subtree 124).
    Dus "Spirit Bomb or Soul Cleave" klopt. Zonder dat talent werkt alleen Soul Cleave; de zin zegt "or", dus blijft waar.
- **HERO2** klopt. GEMETEN (Icy Veins 30 nov): "always use Fracture first and Soul Cleave second". Method 2 dec: zelfde.
- **S1 / W1** kloppen. GEMETEN (Method 2 dec): Demon Spikes vult "situations when Fiery Brand or Metamorphosis are not
  available". DB2: armor + parry, 12 s.
- **S3 / W3 / MISTAKE** kloppen. GEMETEN (DB2): Fracture heeft 2 ladingen. Method: "Use Fracture if you have close to 2
  charges". Icy Veins: "if you have 2 charges, or you are about to reach 2 charges".
- **S4** klopt (zie open vraag A).
- **AOE** klopt. GEMETEN (Wowhead 24 nov): "In AoE, the Vengeance priority is roughly the same as for ST, but Fel
  Devastation is a bit higher priority."
- **IDEA, W5, WAOE** kloppen met DB2 (Spirit Bomb ontploft rond je, Fel Devastation raakt alles voor je).

Niet gemeten: of iedere beginner Fiery Brand en Spirit Bomb al heeft (dat zijn talenten). De kaart zegt het niet anders,
dus dit maakt geen tekst fout.

## Wat de bouwchat moet zetten (PlayCards.lua, regel 418-425)

```
[581] = { -- Vengeance Demon Hunter
	steps = 5, aoe = true, hero = 2,
	source = "Method 2 Dec · Icy Veins 30 Nov · Wowhead 24 Nov 2026",
	why = { checked = "2026-12-14", interface = 120107 },
	quiz = true,
	quizAnswer = { [2] = 204021, [3] = 263642 },
},
```

- `stampOnly` weg: de kaart is nu echt opnieuw nagekeken (A + B).
- Te wijzigen in enUS.lua: PLAYCARD_581_S2, _W2, _W4, _TERMS (tekst hierboven). Daarna `check_drift.py` voor de
  andere talen.
