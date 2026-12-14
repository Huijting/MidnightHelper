# Ronde B - Fire Mage (specID 63) - speltips-kaart, check voor 12.1.7

Gemaakt: 14 dec 2026 door een mh-research-helper (ronde B, Opus). Ik heb alleen gelezen. Geen code en geen locales aangepast.
Getoetst: `Locales/enUS.lua` r.1976-1992 (PLAYCARD_63_*) en `Modules/PlayCards.lua` r.103-109 (`quizAnswer = { [1] = 190319, [3] = 11366, AOE = 1254851 }`).
Ik heb mijn oordeel eerst klaar gezet en pas daarna RONDE_A gelezen (zie de tabel "A vs B" onderaan).

## Bronnen (allemaal opgehaald op 14 dec 2026)

| Code | Bron | Datum op de pagina | URL |
|---|---|---|---|
| IV | Icy Veins, Fire Mage rotatie (Dutchmagoz) | "12.1.7", Last Updated Nov 30, 2026 | https://www.icy-veins.com/wow/fire-mage-pve-dps-rotation-cooldowns-abilities |
| ME | Method, Playstyle and Rotation (Tamir) | "Patch 12.1.7 Last Updated: 3rd Dec, 2026" | https://www.method.gg/guides/fire-mage/playstyle-and-rotation |
| MT | Method, Talents (Tamir) | "Patch 12.1.7 Last Updated: 3rd Dec, 2026" | https://www.method.gg/guides/fire-mage/talents |
| WH | Wowhead, Fire Mage Rotation Guide (Preheat) | "Updated: 2026/10/13", Season 2. Er is geen 12.1.7-versie: dit is de oudste van de drie | https://www.wowhead.com/guide/classes/mage/fire/rotation-cooldowns-pve-dps |
| TT | Wowhead tooltips | live tooltip, opgehaald 14 dec 2026. Citaten zijn soms parafrase (citaatlimiet van de fetch-tool) | https://nether.wowhead.com/tooltip/spell/<id> |
| DB2 | Lokale gamedata-cache, build 12.1.7.71423 (nieuwste in de cache). Tabellen SpellName, Spell, TraitDefinition, SpellActivationOverlay. Ik heb de csv-bestanden direct gelezen, NIET via `_probe.py` | cache | `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\` |

Let op: IV en Method zijn verlopen via Exa met een `?x=1`/`?area=1`-parameter. Zonder die parameter gaf Exa een oude cache (IV 12.1.5).

## Oordeel per sleutel

### IDEA - OK
"Crit twice in a row to light up Hot Streak, then throw an instant {SPELL:11366}."
- GEMETEN TT 48108 "Hot Streak!": "Your next Pyroblast or Flamestrike spell is instant cast". TT 195283: twee crits op rij geven Hot Streak.
- GEMETEN DB2 SpellActivationOverlay: 48108 heeft een rij met een schermplaatje en een knop-masker. "light up" klopt dus.

### S1 - OK (met een klein gat)
"Your big moment, every minute with the Kindling talent: {SPELL:190319} with {SPELL:153561}. Everything crits: chain {SPELL:108853} and {SPELL:11366}."
- "every minute with Kindling": GEMETEN.
  - TT 1254194 "Kindling": "Combustion's cooldown is reduced by 60 sec." TT 190319: basis-cooldown 2 min.
  - MT: "Kindling now makes Combustion a static 1 minute cooldown."
  - IV: "available every minute when talented into Kindling".
- "Everything crits": GEMETEN. IV: "It guarantees all your spells critically strike". WH: "Combustion makes all spells guaranteed Critical Strikes".
- "with Meteor": GEMETEN.
  - ME: "Try to line up Meteor with Combustion if talented."
  - WH (Sunfury): "Meteor (if it will land during Combustion)".
- Gat (geen fout): met Blast Zone (Meteor 30 s) gebruik je Meteor OOK een keer tussen twee Combustions.
  - IV: "Cast Meteor immediately as it becomes available. If you had to delay it more than 10 seconds, skip the usage and save Meteor for Combustion."
  - WH: "Meteor if your next Combustion will happen in around 30 seconds."
  - Een beginner die Meteor alleen bij Combustion drukt, mist dus ongeveer een Meteor per minuut. Dat is minder schade, maar geen verkeerde knop. Ik laat het staan. Wil de bouwchat het dichten, dan kan W1 een zin krijgen. Optionele zin: "With the Blast Zone talent, also use {SPELL:153561} once between two {SPELL:190319}s."
- Gat (klein): WH en IV zeggen dat je Combustion aan het EINDE van een cast drukt ("castable while casting"). Niet nodig voor een beginnerskaart.
- quizAnswer [1] = 190319: goed.

### S2 - OK
"Heating Up lit up? {SPELL:108853} turns it into Hot Streak. It even works during another cast."
- GEMETEN ME: "convert them into Hot Streak! via Fire Blast - remember that it's off the GCD, so you can convert Heating Up to Hot Streak! mid Fireball cast."
- GEMETEN WH: "Fire Blast can be cast while casting. This means you can cast it during Fireball, Scorch, etc."
- GEMETEN TT 108853: Fire Blast kan tijdens een andere cast.
- Voor de bouwchat: Heating Up (48107) heeft in DB2 een overlay-rij met een schermplaatje op halve grootte (scale 0.5), maar ZONDER knop-masker. "Heating Up lit up" klopt dus als schermeffect. De knop Fire Blast gaat door deze rij NIET gloeien. GEMETEN (rij), conclusie over "geen knopgloed" AFGELEID uit masker 0.
- Quiz-antwoord (laatste spell) = 108853: goed.

### S3 - OK
"Hot Streak lit up? {SPELL:11366}. Best right as a {SPELL:133} finishes, so both land together."
- GEMETEN IV: "Cast Pyroblast when you have Hot Streak. Cast it after a Fireball cast so they both land at the same time".
- GEMETEN ME: "Fireball > Pyroblast (with Hot Streak! proc) at the end of the Fireball, this is the bread and butter".
- GEMETEN WH: "Queue Pyroblast ( Hot Streak!) as the cast ends."
- quizAnswer [3] = 11366: goed. Zonder override zou het antwoord Fireball worden; de override is nodig en juist.

### S4 - OK
"Pyroclasm lit up (if you took that talent)? Cast a slow {SPELL:11366}: it hits much harder."
- GEMETEN IV: "Hardcast Pyroblast when Pyroclasm procs."
- GEMETEN TT 269650/269651: "next non-instant Pyroblast or Flamestrike ... deal 230% additional damage", max 2 stacks, 20 s.
- GEMETEN WH buiten Combustion: "Spend Hot Streak! > Spend Pyroclasm > Use Fire Blasts". De kaart zet S3 (Hot Streak) voor S4. Dat klopt.
- Nuance, niet nodig voor beginners: tijdens Combustion pas als Fire Blast op is (WH, IV, ME: "if you have 4 seconds left on combustion").
- Voor de bouwchat: Pyroclasm-buff 269651 heeft een overlay-rij met schermplaatje, knop-masker 0. GEMETEN.
- Quiz-antwoord = 11366: goed.

### S5 - OK (quiz: advies)
"Nothing else? {SPELL:133}. On the move: {SPELL:2948}, if you took it."
- GEMETEN IV: fillers zijn Fireball/Frostfire Bolt; "Cast Scorch as filler when on the move".
- GEMETEN WH: "Fireball as filler." ME: "Fill with Fireball or Frostfire Bolt if you are playing Frostfire".
- GEMETEN TT 2948: "Castable while moving."
- Gat (klein): voor Sunfury is Scorch ook filler onder 30% hp.
  - WH: "In Execute: Scorch if the target is below 30% health."
  - Voor Frostfire juist niet. IV: "Scorch is worse than casting Frostfire Bolt in practically all situations, even when the target is below 30% health".
  - Te verschillend per boom voor een beginnerskaart. Laten zoals het is.
- Quiz: zonder override is het antwoord Scorch (2948), want dat is de laatste spell. De vraag "On the move: ___" is waar, maar:
  - de kern van de stap (Fireball is je filler) wordt nooit gevraagd;
  - met `skipUnknown` valt de vraag op max level weg voor wie Scorch niet heeft gekozen.
  - Advies (AFGELEID): `quizAnswer [5] = 133`. Zelfde patroon als Warlock (`[5] = 686`). Geen tekstwijziging nodig.

### AOE - OK
"4 or more enemies: {SPELL:1254851} instead of {SPELL:11366} when Hot Streak lights up (or {SPELL:2120}, the one you aim yourself, if you took that)."

Vanaf hoeveel vijanden Flamestrike? Alles GEMETEN:

| Bron (datum) | Sunfury | Frostfire |
|---|---|---|
| IV (30 nov 2026, 12.1.7) | 4+ ("Both during and outside of Combustion: 4 or more targets") | 4+ |
| ME (3 dec 2026, 12.1.7) | 5+ ("Flamestrike should be used on 5 or more targets"), maar in het eigen Combustion-voorbeeld: "Flamestrike on 4 Targets or more" | geen apart getal (ME raadt Frostfire af) |
| WH (13 okt 2026, Season 2, ouder) | 3+ ("Sunfury replaces Pyroblast with Flamestrike at 3 or more targets.") | 4+ ("Frostfire replaces Pyroblast with Flamestrike at 4 or more targets.") |

Beste getal voor een beginnerskaart: **4** (AFGELEID).
- 4 is de nieuwste expliciete regel (IV, voor beide bomen, binnen en buiten Combustion).
- 4 ligt in het midden van 3 (WH, ouder) en 5 (ME).
- ME gebruikt zelf 4 in zijn Combustion-voorbeeld.
- Een verschil van een doel kost weinig; een beginner telt toch al grof.
- De kaart hoeft niet te veranderen.

Verder:
- "instead of Pyroblast": GEMETEN.
  - IV: "Only replace Pyroblast, never replace a Fireball cast with Flamestrike!"
  - WH: "In AoE, Fire simply replaces Pyroblast with Flamestrike".
  - De kaart zegt het goed.
- 1254851 als hoofdkeuze: GEMETEN.
  - IV FAQ: "For most players, the auto-targeted option will be the best choice".
  - TT 1254851: "This spell is cast at your target". TT 2120: op een gekozen plek.
  - quizAnswer AOE = 1254851: goed.
- Gat 1: IV: "When the target is above 90% health with Firestarter specced: Never use Flamestrike". Te gedetailleerd voor een beginner, maar het hoort bij het getal.
- Gat 2: IV: "you should always be specced into Fuel the Fire to make casting Flamestrike worth it". WAOE noemt Fuel the Fire al.
- Gat 3: in AoE wordt Pyroclasm een harde Flamestrike, geen Pyroblast.
  - IV: "Hardcast Flamestrike when Pyroclasm procs."
  - WH AoE: "Hard-cast Flamestrike with Pyroclasm."
  - Een beginner die S4 volgt in een groep cast een trage Pyroblast. Dat is geen ramp, maar wel minder schade.
  - Optionele aanvulling als de bouwchat ruimte heeft: "With Pyroclasm, a slow {SPELL:1254851} instead." Dan blijft quizAnswer AOE = 1254851 juist.

### MISTAKE - TWIJFEL (formulering)
"{SPELL:108853} sitting at full charges. Keep it recharging, but save your charges for {SPELL:190319}."
- De kern klopt. GEMETEN:
  - ME: "Don't cap on Fire Blast Charges, let it always be on recharge, but always have a charge available".
  - ME: "When Combustion is at around 12 seconds from being available... start banking on Fire Blast charges... Ideally, this should be 3, but 2 is also okay. NEVER overcap".
  - WH: "Sitting on capped Fire Blast charges, or using them when you already have Hot Streak! up is wasteful."
- Twijfel (AFGELEID): "save your charges for Combustion" heeft geen tijdsgrens. Een beginner kan lezen: "gebruik Fire Blast niet buiten Combustion". Dat botst met S2 (Fire Blast bij elke Heating Up) en met IV/WH ("Cast Fire Blast to convert Heating Up into Hot Streak" buiten Combustion). Sparen hoort alleen in de laatste ~12 s voor Combustion (ME).
- Voorstel (zelfde stijl): **"{SPELL:108853} sitting at full charges. Keep it recharging. Only when {SPELL:190319} is almost ready, hold 2 charges for it."**
- Quiz: MISTAKE wordt niet gevraagd. quizAnswer hoeft niet mee.

### HERO1 - OK
"Sunfury (best this season): when {SPELL:190319} ends, {SPELL:11366} is instant and always crits for a short while. Keep pressing it."
- "best this season": GEMETEN.
  - MT: "The recommended Hero Talents are Sunfury." en "I don't recommend playing Frostfire at all at this point going into Season 2."
  - IV: Sunfury "best choice" voor ST en AoE.
- "when Combustion ends ... instant and always crits": GEMETEN.
  - IV: "After Combustion ends, you will gain Hyperthermia. While Hyperthermia is active, cast Pyroblast."
  - WH: "For Sunfury the Combustion window is longer, summons an Arcane Phoenix, and ends with Hyperthermia ... These casts are free, guaranteed to Crit, and ramp in damage."
  - TT/DB2 449619 "Memory of Al'ar": "When your Arcane Phoenix expires it empowers you, granting ... Hyperthermia for 4.0 sec" (TT). ME zegt 5 s. Beide zijn "a short while".
  - TT/DB2 383874 "Hyperthermia" (buff): "Pyroblast and Flamestrike have no cast time, are guaranteed to critically strike".
- Precies genomen start Hyperthermia als de Arcane Phoenix verdwijnt (449619), niet op de seconde dat Combustion eindigt. Voor een beginner valt dat samen (IV en WH zeggen het ook zo).
- Klein gat: in AoE geldt het ook voor Flamestrike (WH AoE: "Flamestrike with Hyperthermia"). Niet nodig.
- Voor de bouwchat: 383874 heeft een overlay-rij met schermplaatje EN knop-masker. Het gaat dus ook "oplichten". GEMETEN.

### HERO2 - OK
"Frostfire: {SPELL:431044} replaces {SPELL:133}. When it lights up, it is instant and hits hard: cast it."
- "replaces Fireball": GEMETEN.
  - DB2 TraitDefinition rij 141214: SpellID 431044, OverridesSpellID 133.
  - Ook rij 122251: 431044 vervangt 116 (Frostbolt, voor Frost).
  - WH: "Any reference to Fireball also applies to Frostfire Bolt, as this is the Frostfire version of the spell."
- "When it lights up, it is instant and hits hard": GEMETEN.
  - TT/DB2 431177 "Frostfire Empowerment" (buff): "Your next Frostfire Bolt deals 60% additional damage, explodes for 60% of its damage to nearby enemies, and is instant cast." 20 s.
  - WH: "Frostfire Bolt can sometimes be instant cast due to Frostfire Empowerment. Meteor always triggers this effect."
- "cast it": klopt. Hij duurt 20 s. In WH's volgorde komt hij na Hot Streak, Pyroclasm en Fire Blast ("Spend Hot Streak! > Spend Pyroclasm > Use Fire Blasts to build Hot Streak! > Spend Frostfire Empowerment"). Een beginner die de stappen van boven naar beneden volgt, doet dat al vanzelf. OK.

### W1 - OK
- "every spell crit for a short time": GEMETEN. TT 190319: 10 s, +100% crit. IV: "guarantees all your spells critically strike".
- "Pyroblast after Pyroblast": GEMETEN. WH: "you will alternate between Pyroblast (with Hot Streak!) and builders".
- "Meteor lands a moment after you cast it": GEMETEN. TT 153561: landt na 3 s.
- "make sure it lands while Combustion is still on": GEMETEN. WH: "Meteor (if it will land during Combustion)". IV: Meteor moet landen voor Combustion eindigt.

### W2 - OK
- GEMETEN TT 48107: "Scored a spell critical. A second spell critical in a row will make your next Pyroblast or Flamestrike spell..."
- "Fire Blast always crits": GEMETEN. TT 108853 (vuurstoot die altijd crit). IV en WH noemen hem de omzetter.
- "while casting something else ... without costing you time": GEMETEN. ME: "it's off the GCD". TT 108853: castable while casting.

### W3 - OK
- GEMETEN IV: "If only one of the spells critically strikes, Heating Up will proc ... if you cast both at the same time, if only one of them crits, you keep your Heating Up."
- GEMETEN WH: "If two spells Crit at the same time, you skip Heating Up, straight to Hot Streak!"

### W4 - OK
- "sometimes gives Pyroclasm (a talent)": GEMETEN. TT 269650: "Consuming Hot Streak has a 15% chance".
- "next Pyroblast with a cast time does a lot more damage": GEMETEN. +230%.
- "With this season's tier set it also always crits": GEMETEN.
  - IV: "2pc: Pyroclasm causes Pyroblast and Flamestrike to always critically strike."
  - WH: "The 12.1 tier set greatly improves the potency of Pyroclasm making it stronger, faster, and always crit."

### W5 - OK
- GEMETEN TT 2948: "When cast on a target below 30% health, Scorch is a guaranteed critical strike." en "Castable while moving."
- "every crit it lands builds toward Hot Streak": GEMETEN. TT 48107 (elke spell-crit telt). WH: "Critical strikes generate Heating Up and Hot Streak!".
- W5 zegt alleen dat Scorch crit op lage hp. Het zegt niet dat je hem dan als filler moet gebruiken. Dus geen botsing met IV's Frostfire-noot.

### WAOE - OK
- "Hot Streak makes Flamestrike instant too": GEMETEN. TT 48108.
- "burns every enemy in the circle": GEMETEN. TT 2120/1254851: "Deals reduced damage beyond 8 targets". Alle vijanden worden geraakt; boven 8 met minder schade. Goed genoeg.
- "With Fuel the Fire it hits harder for every enemy it hits": GEMETEN. TT 416094: "Flamestrike deals 5% increased damage for each enemy it damages, up to 25%."
- "so in a group it beats Pyroblast": AFGELEID uit de 3/4/5-regels hierboven.
- Klein punt (AFGELEID, geen fout): WAOE en TERMS gebruiken {SPELL:2120} (zelf mikken). De AOE-stap en het quiz-antwoord gebruiken 1254851 (de gidskeuze). Allebei heten "Flamestrike". Wil de bouwchat het gelijk trekken, dan kan in WAOE en TERMS 1254851 staan.

### TERMS - OK
- GEMETEN TT 48107 en 48108 (een crit = Heating Up; tweede crit op rij = Hot Streak; volgende Pyroblast of Flamestrike instant).
- "A hit that does not crit in between, and Heating Up is gone again": AFGELEID uit "in a row" in TT 48107. Ik heb geen gids-citaat dat het letterlijk zo zegt.

## Lijst aura -> knop (voor de bouwchat)

Namen en id's: GEMETEN in DB2 SpellName 12.1.7.71423 en TT. De overlay-rijen komen uit de gecachete SpellActivationOverlay (12.1.7.71423), die ik direct heb gelezen. Welke knop bij welk masker-bit hoort, heb ik NIET gemeten; dat staat in SpellClassOptions (niet in de cache). De bouwchat meet dat zelf.

| Aura (buff) | Id | Knop die volgens de kaart/gidsen moet oplichten | Overlay-rij in DB2 (ID: masker_0..3, schermplaatje, scale) | Wat de kaart zegt |
|---|---|---|---|---|
| Heating Up | 48107 | Fire Blast 108853 (S2) | 1162: 0,0,0,0, plaatje 449490, scale 0.5 | Alleen schermeffect, GEEN knopgloed (masker 0). "Heating Up lit up?" klopt als schermeffect |
| Hot Streak! | 48108 | Pyroblast 11366 en Flamestrike 1254851 / 2120 (IDEA, S3, AOE) | 117: 4194308,0,0,0, plaatje 449490, scale 1 | Scherm + knop. Twee bits gezet (4194304 + 4), past bij twee knoppen (AFGELEID) |
| Pyroclasm (buff) | 269651 | Pyroblast 11366 (S4); in AoE Flamestrike | 3739: 0,0,0,0, plaatje 457658, scale 0.7 | Alleen schermeffect, geen knopgloed |
| Hyperthermia (buff, Sunfury via Memory of Al'ar 449619) | 383874 | Pyroblast 11366 (HERO1) | 4184: 4194304,0,0,8, plaatje 6160021, scale 1.5, geluid 139438 | Scherm + knop |
| Frostfire Empowerment (buff) | 431177 | Frostfire Bolt 431044 (HERO2) | 4442: 0,0,268435456,0, geen plaatje | Alleen knopgloed, geen schermplaatje |
| Heat Shimmer (buff) | 458964 (talent 457735) | Scorch 2948 | 4633: 16,0,0,0, geen plaatje | Alleen knopgloed. Staat NIET op de kaart (gat, niet nodig voor beginners) |

## Wat de bouwchat kan veranderen (samenvatting)

1. MISTAKE (TWIJFEL): nieuwe zin "{SPELL:108853} sitting at full charges. Keep it recharging. Only when {SPELL:190319} is almost ready, hold 2 charges for it." Geen quiz-wijziging.
2. Quiz S5 (advies): `quizAnswer [5] = 133` zodat de filler-vraag over Fireball gaat en niet wegvalt voor spelers zonder Scorch.
3. Optioneel: in AOE "With Pyroclasm, a slow {SPELL:1254851} instead." en in W1 de Blast Zone-zin. Optioneel: WAOE/TERMS 2120 -> 1254851.
4. `source` in PlayCards.lua [63] kan naar: "Icy Veins 30 Nov · Method 3 Dec · Wowhead 13 Oct 2026". `stampOnly` mag weg na A + B.

## A vs B

Ik heb RONDE_A_63_FIRE_MAGE.md pas gelezen nadat alles hierboven klaar stond.

| Sleutel | A | B | Eens? | Toelichting |
|---|---|---|---|---|
| IDEA | OK | OK | ja | A: "light up" via Spell Alert (WH-UI, BF-1). B: DB2-rij 117 voor 48108 (scherm + knop). Dat past bij elkaar. |
| S1 | OK + gat Meteor | OK + gat Meteor | ja | Allebei: Meteor ook buiten Combustion (IV) en Combustion aan het eind van een cast. |
| S2 | OK | OK | ja | B voegt toe: Heating Up (48107) heeft in DB2 alleen een schermplaatje (scale 0.5), geen knopgloed op Fire Blast. |
| S3 | OK | OK | ja | quizAnswer [3] = 11366 goed. |
| S4 | TWIJFEL ("lit up" niet gemeten) | OK | **nee** | B heeft het WEL gemeten: Pyroclasm-buff 269651 heeft DB2-rij 3739 met schermplaatje 457658 (scale 0.7), knop-masker 0. Er is dus een schermeffect, geen knopgloed. A's zin ("Got Pyroclasm in your buffs") is niet fout, maar niet nodig. Laat de bouwchat in het spel kijken of het plaatje verschijnt; zo ja, dan blijft de kaart. |
| S5 | OK, quiz 2948 blijft | OK, quiz advies `[5] = 133` | **nee (quiz)** | Tekst: eens. Quiz: B wil 133. Reden, GEMETEN in PlayCards.lua r.580-596: op max level zet `skipUnknown` het antwoord op nil als je de spell niet kent. Wie Scorch niet koos, krijgt dus geen vraag over stap 5. En de kern van de stap (Fireball is je filler) wordt nooit gevraagd. |
| AOE | OK, 4 | OK, 4 | ja | Zelfde bronnen en getallen (IV 4+, ME 5+ / 4+ in Combustion, WH 3+ Sunfury / 4+ Frostfire). B voegt het gat toe: in AoE gaat Pyroclasm naar een harde Flamestrike (IV, WH). |
| MISTAKE | OK | TWIJFEL | **nee** | Zelfde bronnen (ME, WH). A leest "save your charges" als "hold 2 charges when going inside Combustion" (ME). B vindt dat de zin geen tijdsgrens heeft, zodat een beginner Fire Blast buiten Combustion kan laten liggen. Dat botst met S2. B's zin: "{SPELL:108853} sitting at full charges. Keep it recharging. Only when {SPELL:190319} is almost ready, hold 2 charges for it." |
| HERO1 | OK | OK | ja | A voegt een gat toe: bij Sunfury geeft Meteor Pyroclasm (WH-A). B voegt toe: Hyperthermia 383874 heeft DB2-rij 4184 (scherm + knop + geluid). Hyperthermia duurt 4 s (TT) of 5 s (ME). |
| HERO2 | TWIJFEL ("lights up" niet gemeten; BF-2 nov 2025: geen proc-plaatje) | OK | **nee** | A en B kloppen allebei voor een deel. DB2 12.1.7 (rij 4442) heeft voor 431177 GEEN schermplaatje (OverlayFileDataID 0), wat past bij BF-2. Maar dezelfde rij heeft WEL een knop-masker (masker_2 = 268435456), dus de knop gaat gloeien. Welke knop dat is, heb ik AFGELEID (Frostfire Bolt). Laat de bouwchat meten of Frostfire Bolt gloeit. Gloeit hij, dan blijft de kaart. Gloeit hij niet, neem dan A's zin. |
| W1 | OK | OK | ja | Zelfde cijfers: 10 s, +100% crit, Meteor landt na 3 s. |
| W2 | OK | OK | ja | |
| W3 | OK | OK | ja | A citeert ook IV's "0.2-second grace period". |
| W4 | OK | OK | ja | 15% kans, +230%, tier 2pc altijd crit. |
| W5 | OK | OK | ja | |
| WAOE | OK | OK | ja | Allebei: hier 2120, bij AOE 1254851. Zelfde naam, geen fout. |
| TERMS | OK | OK | ja | A heeft een bron voor de laatste zin, die B alleen als AFGELEID had. IV-R: "normally, if only one of them crits, and the other does not, you will lose the Heating Up." Daarmee is de laatste zin GEMETEN. |

Samengevat:
- Eens: 13 van de 17 sleutels.
- Oneens: S4 en HERO2 (B heeft DB2-overlayrijen die A niet had), MISTAKE (formulering) en de quiz van S5.
- Gat dat alleen A noemt, en dat ik ondersteun: Spell Alerts moeten aan staan om Heating Up en Hot Streak te zien (WH-UI: "set Spell Alert Opacity to 50% or higher"). Dat geldt voor de schermplaatjes van 48107, 48108, 269651 en 383874. Dat het niet geldt voor de knopgloed, heb ik AFGELEID; het is niet gemeten.
