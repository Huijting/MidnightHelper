# Ronde B - speelkaart 263 Enhancement Shaman (12.1.7)

Datum: 14 dec 2026. Controle door: Opus (ronde B, onafhankelijk).
Alleen gelezen. Geen code of locales veranderd.

## Bronnen

- DB2 uit de cache `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\`: build 12.1.7.71423 (ptr), 12.1.7.71138 en live 12.1.5.70961.
  Tabellen: Spell, SpellName, SpellCooldowns, SpellCategories, SpellAuraOptions, SpellEffect, SpellMisc, SpellDuration,
  SpellActivationOverlay, SpellClassOptions, TraitNode/TraitDefinition.
- Icy Veins, Enhancement Shaman gids (rotatie, talenten, FAQ), 12.1.7, bijgewerkt 30 nov 2026.
- Method, Enhancement Shaman gids (rotatie, talenten), 12.1.7, bijgewerkt 10 dec 2026.
- Wowhead: NIET GEMETEN in deze ronde (403 voor scripts, CAPTCHA in de browser).

Let op: het verslag van ronde A en het vormvoorbeeld (ronde B 258) heb ik NIET gelezen.
Mijn vaste regel is: niets lezen onder `MidnightHelper/docs/`. Dit verslag is dus echt los van A.

## Uitkomst in het kort

- 0 FOUT in de feiten.
- 1 betere zin: HERO2 "Hot Hand lit up?" Wat in het spel oplicht is de Lava Lash-knop, niet "Hot Hand".
- 1 TWIJFEL (geen wijziging): Surging Totem "every minute" (guides) tegen 25 s in DB2.
- 3 tokens erbij: Windstrike (W1), Primordial Storm en Hot Hand (HERO2). Andere talen krijgen dan de clientnaam.
- quizAnswer blijft gelijk. Alleen de source-regel krijgt nieuwe datums.

## Per sleutel

### IDEA - OK
"Hit with your weapons to fill Maelstrom Weapon, then spend it on an instant lightning spell."
- Wapenslagen geven Maelstrom Weapon, bij 5 stacks is de spell instant. GEMETEN (DB2 187880: -20% cast time per stack).

### S1 - OK
"Your big moment: Ascendance (Totemic: Doom Winds). While it lasts, press Crash Lightning and Stormstrike as much as you can."
- Ascendance cooldown 180 s, Doom Winds 60 s. GEMETEN (SpellCooldowns 71138, 71423 en live gelijk).
- Keuzeknoop 92219: Deeply Rooted Elements of Ascendance. Beide vervangen de Doom Winds-knop. GEMETEN (Trait 71423).
- Method (10 dec): "Ascendance now replaces Doom Winds, turning it into a 2 minute cooldown". GEMETEN.
- Icy Veins (30 nov): "Fill every GCD with these to trigger Thorim's Invocation" en "cast Crash Lightning whenever it resets, filling every other GCD with Windstrike". GEMETEN.
- Method: in Doom Winds/Ascendance Stormstrike en Crash Lightning gebruiken "instead of spending with Lightning Bolt or Chain Lightning". GEMETEN.
- Kanttekening (AFGELEID): wie Deeply Rooted Elements kiest, heeft geen eigen druk-moment. Geen fout op de kaart; de kaart volgt de aanbevolen build.
- Quiz: antwoord 114051 (override). Staat 1x in de stap. OK.

### S2 - OK
"Voltaic Blaze and Crash Lightning whenever they are ready."
- Voltaic Blaze cooldown 10 s. GEMETEN (SpellCooldowns).
- Method prioriteit Stormbringer: "1. Voltaic Blaze 2. Crash Lightning ...". GEMETEN.
- Icy Veins: "Voltaic Blaze should be cast on cooldown to take advantage of the new 2-piece. Similarly, Crash Lightning should cast whenever available." GEMETEN.
- Let op: een algemene alinea bij Method noemt Voltaic Blaze nog "mainly a filler button". Die botst met Methods eigen prioriteitslijst en met het 2-piece-advies. Ik volg de prioriteitslijst. AFGELEID.
- Quiz: antwoord = laatste token = Crash Lightning 187874. OK.

### S3 - OK
"At 10 Maelstrom Weapon stacks (5 if your talents do not let you hold 10): Lightning Bolt. Never cast it with fewer than 5."
- Basis maximaal 5 stacks (344179 CumulativeAura = 5), talent Overflowing Maelstrom 384143: "can now stack 5 additional times". GEMETEN.
- Method: "Lightning Bolt at 10 MW" en "Lightning Bolt at 5+ MW". Icy Veins: "Try to spend it with 10 stacks". GEMETEN.

### S4 - OK
"Nothing else ready? Stormstrike, then Lava Lash."
- Icy Veins: "Stormstrike is your main filler ability, with Lava Lash as your last resort". Method: "6. Stormstrike 7. Lava Lash". GEMETEN.

### AOE - OK
"From 2 enemies: Chain Lightning instead of Lightning Bolt. Keep pressing Crash Lightning whenever it is ready."
- Icy Veins FAQ: "switch over to Chain Lightning the moment there's a second target". Method: "At two targets replace Lightning Bolt with Chain Lightning". GEMETEN.

### MISTAKE - OK
"Lightning Bolt with fewer than 5 stacks: then it gets a slow cast and hits weakly."
- Onder 5 stacks is er nog cast time (5 x 20% = instant). GEMETEN (DB2 187880). Icy Veins FAQ: niet onder 5 hard casten. GEMETEN.

### HERO1 - OK (geen wijziging)
"Stormbringer (best this season): Tempest lights up: cast it at 10 stacks instead of Lightning Bolt. Ascendance is your big burst: every 3 minutes, or every 2 with Thorim's Invocation."
- "Best this season": Icy Veins (30 nov): Stormbringer "is the go-to pick in Season 2. Recommended in all content"; Totemic "Slightly weaker in Season 2". GEMETEN.
- 3 of 2 minuten: Ascendance 180 s; Thorim's Invocation verlaagt de cooldown met 60 s (effect s4 = -60000). GEMETEN.
- "Tempest lights up": zie het overlay-antwoord hieronder. GEMETEN dat de Tempest-knop gloeit; dat dit bij 10 stacks gebeurt is AFGELEID.
- Method: "4. Tempest at 10 MW". GEMETEN.

### HERO2 - BETERE ZIN + TWIJFEL
"Totemic: every minute Surging Totem, then Sundering, then Doom Winds. Hot Hand lit up? Lava Lash first. Primordial Storm ready (if you took it)? Cast it at 10 stacks."
- Hot Hand: wat oplicht is de Lava Lash-knop. DB2 SpellActivationOverlay rij 3206: aura Hot Hand 215785 laat de knop met klassemasker mask_2 = 4 gloeien; dat is Lava Lash 60103. Geen scherm-overlay. GEMETEN.
  Het advies "Lava Lash eerst" klopt: Icy Veins "Cast Lava Lash with Hot Hand or Whirling Fire active"; Method "2. Lava Lash in Hot Hand". GEMETEN.
- Volgorde: Icy Veins: "Surging Totem ... Sundering should come first ..., followed by Lava Lash to start Hot Hand. Finally, use Doom Winds". Method opener: Surging Totem, Sundering, Lava Lash, Doom Winds. GEMETEN. Method's "typical sequence" zet Doom Winds voor Sundering; de guides verschillen licht. De kaart is OK.
- Primordial Storm: talent 1218047 "Sundering transforms into a single use Primordial Storm"; Icy Veins "Cast Primordial Storm with 10 Maelstrom Weapon stacks"; Method "Primordial Storm at 10 Maelstrom Weapon". GEMETEN. "If you took it" klopt (het is een talent).
- TWIJFEL "every minute": DB2 geeft Surging Totem 444995 een cooldown van 25 s en een duur van 25 s (12.1.7.71138, 71423 en live). GEMETEN.
  Maar Icy Veins (30 nov): "As Totemic, Surging Totem should be cast as close to every minute as possible", en Method (10 dec): "Surging Totem has been changed from a maintenance totem to a 1 minute cooldown ... Use it right before Doom Winds to keep them synced up". GEMETEN.
  Een talent dat de 25 s naar 60 s brengt heb ik in SpellEffect niet gevonden. NIET GEMETEN. Niet gevonden bewijst niets.
  Advies: tekst laten staan (twee gedateerde guides). Rob kan in het spel de tooltip van Surging Totem bekijken. Staat daar 25 s, dan meld het terug.

### W1 - TOKEN
"... (in Ascendance, Stormstrike becomes Windstrike)."
- Static Accumulation 384411: "During Doom Winds or Ascendance, you generate 1 Maelstrom Weapon stack every ... sec". GEMETEN.
- Thorim's Invocation 384444: "During Doom Winds or Ascendance, Stormstrike and Crash Lightning consume up to 10 Maelstrom Weapon to discharge a Lightning Bolt or Chain Lightning". GEMETEN.
- Ascendance verandert Stormstrike in een Wind-aanval; Windstrike 115356 bestaat. GEMETEN.
- Alleen "Windstrike" wordt een token, zodat andere talen de clientnaam zien.

### W2 - OK
- Voltaic Blaze 470057: "Always critically strikes", zet Flame Shock op het doel en enkele vijanden, geeft Maelstrom Weapon. GEMETEN.
- Tier set: 1296627 "Shaman Enhancement 12.1 Class Set 2pc": "Voltaic Blaze causes your primary target to erupt in a Fire Nova ...". Icy Veins noemt het "Midnight Season 2 Tier Set". GEMETEN.
- Crash Lightning 187874: raakt alles voor je, daarna laten Stormstrike en Lava Lash extra schade overspringen. GEMETEN.

### W3 - OK
- 20% sneller per stack, 5 = instant, met talent 10 stacks. GEMETEN. "Stacks above 10 are lost": AFGELEID uit het maximum van 10.

### W4 - OK
- Elemental Tempo 1250364: "Each stack of Maelstrom Weapon consumed reduces the cooldown of Stormstrike by 0.3 sec and Lava Lash by 0.3 sec". GEMETEN.
- Stormstrike slaat met beide wapens. AFGELEID uit de naam en de spell; niet apart gemeten.

### WAOE - OK
- Chain Lightning springt, Crash Lightning laat slagen overspringen. GEMETEN (beschrijvingen + guides).

### TERMS - OK
- Zelfde feiten als S3, W3 en W4. GEMETEN.

## Opdrachtpunt 2: lichten Tempest en Hot Hand op? (DB2 SpellActivationOverlay)

Build 12.1.7.71423 heeft maar 2 Enhancement-rijen (positieve controle: beide gevonden).
- Rij 3206: aura Hot Hand 215785 -> knop met mask_2 = 4 gloeit = Lava Lash 60103. Geen scherm-overlay. GEMETEN.
  Dus "Hot Hand lit up" klopt niet helemaal. Je ziet de Lava Lash-knop gloeien.
- Rij 4758: aura Maelstrom Weapon 344179 -> knoppen met mask_3 = 0x820 gloeien = Tempest 452201 (0x800) en Primordial Storm 1218090 (0x20). Lightning Bolt en Chain Lightning gloeien niet. GEMETEN.
  Het veld met waarde 10 is waarschijnlijk de drempel van 10 stacks. AFGELEID.
  Dus "Tempest lights up" klopt. Ronde A leidde dit af; nu is het gemeten.

## Opdrachtpunt 3: tokens

- Windstrike -> {SPELL:115356} in W1. Ja. Andere talen krijgen de clientnaam. W-stappen zitten niet in de quiz.
- Primordial Storm -> {SPELL:1218090} in HERO2. Ja. HERO zit niet in de quiz.
- Hot Hand -> {SPELL:215785} in HERO2. Ja, samen met de nieuwe zin over de Lava Lash-knop.

## Definitieve lijst

Alleen waar iets verandert:

PLAYCARD_263_HERO2 (nieuw):
"Totemic: every minute {SPELL:444995}, then {SPELL:197214}, then {SPELL:384352}. {SPELL:60103} lit up ({SPELL:215785})? Press it first. {SPELL:1218090} ready (if you took it)? Cast it at 10 stacks."

PLAYCARD_263_W1 (nieuw):
"With the talents {SPELL:384411} and {SPELL:384444}, during {SPELL:114051} or {SPELL:384352} you get {SPELL:187880} by itself, and every {SPELL:17364} and {SPELL:187874} also spends it on a lightning spell without an extra press. So those two buttons hit and spend at once (in {SPELL:114051}, {SPELL:17364} becomes {SPELL:115356})."

Alle andere sleutels: geen wijziging.

quizAnswer: ongewijzigd `{ [1] = 114051, AOE = 188443 }`.
Antwoorden: S1 Ascendance, S2 Crash Lightning, S3 Lightning Bolt, S4 Lava Lash, AOE Chain Lightning.

source (nieuw): "Icy Veins 30 Nov · Method 10 Dec 2026"
(Wowhead is in deze ronde niet gemeten. De why-check-datum is aan de bouwchat.)

Open punt voor Rob (geen tekstwijziging): kijk in het spel naar de cooldown op de tooltip van Surging Totem (Totemic).
