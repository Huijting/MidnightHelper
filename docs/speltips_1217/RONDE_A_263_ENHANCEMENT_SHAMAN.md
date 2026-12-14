# Ronde A — speelkaart 263 Enhancement Shaman (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.
Gelezen: `Locales/enUS.lua` regels 2332-2346, `Modules/PlayCards.lua` regels 327-334 en `ns.GetPlayCardQuiz`
(regels 594-653), en voor de vorm `RONDE_A_258_SHADOW_PRIEST.md`. Verder niets onder `docs/`.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron die ik noem, met datum.
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag. Niet zelf in het spel gezien.
- **NIET GEMETEN** = ik heb het niet kunnen nakijken.

## Uitslag

- **15 sleutels: 15 OK, 0 FOUT, 0 TWIJFEL.** De kaart klopt met alle drie de gidsen voor 12.1.7.
- **Alle 16 spell-id's bestaan nog** in 12.1.7 (build 71423) met de goede Engelse naam (GEMETEN, DB2).
- **"Primordial Storm" en "Hot Hand" als gewoon woord: klopt.** Het zijn precies de Engelse clientnamen (GEMETEN,
  DB2 SpellName). Ook "Windstrike" (W1) is de goede clientnaam. Het is geen fout. Wel een keuze: een token vertaalt
  zichzelf in andere talen, een gewoon woord niet. Als je tokens wilt: `{SPELL:1218090}` (de Primordial Storm-knop),
  `{SPELL:215785}` (de Hot Hand-buff die oplicht) en `{SPELL:115356}` (Windstrike). Dat maakt de kaart niet langer.
  HERO2 en W1 zitten niet in de quiz, dus de quiz verandert er niet door.
- **"Tempest lights up" (HERO1) klopt waarschijnlijk** (AFGELEID uit DB2): Tempest heeft geen eigen glow-regel, maar
  de glow-regel van Maelstrom Weapon (SpellActivationOverlay rij 4758, waarde 10) licht knoppen op met klasse-masker
  0x820. Tempest (452201) heeft bit 0x800 en Primordial Storm (1218090) bit 0x20. Lightning Bolt heeft geen van
  beide. Dus bij (waarschijnlijk) 10 stacks gloeit de Tempest-knop. Dat de 10 "aantal stacks" betekent, is
  AFGELEID. Ronde B mag dit in het spel bekijken.
- **quizAnswer: goed.** S1 vraagt Ascendance (override, 1x in S1). S2 vraagt Crash Lightning, S3 Lightning Bolt,
  S4 Lava Lash (elk de laatste en enige keer in de stap). AOE vraagt Chain Lightning (override, 1x in AOE).
  Vijf stappen, vijf verschillende antwoorden. Geen override die stil wordt overgeslagen.
- **Nieuwe source-regel (voorstel):**
  `source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",`
  en na ronde B: `why = { checked = "2026-12-14", interface = 120107 },` (stampOnly eruit).
- **Kleine punten voor ronde B (geen fout):**
  1. HERO1 "every 3 minutes, or every 2 with {SPELL:384444}" klopt (GEMETEN). Wowhead zegt dat Stormbringer maar één
     build speelt en dat Thorim's Invocation altijd mee wordt genomen. Inkorten tot "every 2 minutes" mag, hoeft niet.
  2. Surging Totem: alle drie de gidsen zeggen 1 minuut. De DB2-rij voor 444995 zegt 25 sec. Die spell is gedeeld
     met Restoration (Healing Rain-totem); de Enhancement-tijd komt waarschijnlijk via een andere regel (AFGELEID).
     De kaart volgt de gidsen. Niet veranderen.
  3. S2 "Voltaic Blaze whenever ready" leunt op de 2-set van dit seizoen (Icy Veins). Alle drie de lijsten zetten hem
     bovenaan. Prima zo.
  4. S4 "Stormstrike, then Lava Lash" is de Stormbringer-volgorde. Totemic doet buiten Hot Hand Lava Lash vóór
     Stormstrike (Wowhead). Stormbringer is de aanrader, dus prima zo.
- **Wat niet op de kaart staat (bewust kort, geen voorstel):** Sundering voor Stormbringer, Thunder Capacitor,
  Storm Unleashed, Ascendance-opener met Crash Lightning vooraf. Niet nodig voor een korte kaart.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, https://www.icy-veins.com/wow/enhancement-shaman-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026", patch 12.1.7. Gelezen 14 dec 2026 via Exa (gewone fetch gaf 403; de kopie zei "12d ago") | Stormbringer = "go-to pick in Season 2. Recommended in all content". Tempest / Lightning Bolt op 10 stacks. Voltaic Blaze op cooldown met de 2-set, Crash Lightning zodra klaar, dan Stormstrike, Lava Lash als laatste. Totemic: Surging Totem "as close to every minute as possible", Sundering, Lava Lash (Hot Hand), Doom Winds. Primordial Storm op 10. AoE: Chain Lightning vanaf het 2e doel. "Hard cast" onder 5: "Never". Maelstrom Weapon: 20% per stack, instant op 5, max 10 met Overflowing Maelstrom, 10 uitgeven met Raging Maelstrom. Elemental Tempo 0,3 sec per stack. 2-set: Voltaic Blaze laat het doel Fire Novas geven (elke 2 sec, 6 sec). Crash Lightning-buff 12 sec, splash tot 5 vijanden. |
| Method, https://www.method.gg/guides/enhancement-shaman/playstyle-and-rotation | "10 Dec 2026", patch 12.1.7. Gelezen 14 dec 2026 (gewone fetch) | Stormbringer: Voltaic Blaze, Crash Lightning, Stormstrike in Doom Winds, Tempest op 10, Lightning Bolt op 10, Stormstrike, Lava Lash, Lightning Bolt 5+. Totemic: Voltaic Blaze, Lava Lash in Hot Hand, Crash Lightning, Primordial Storm op 10, ... "At two targets replace Lightning Bolt with Chain Lightning." "Only spend at the minimum of 5 stacks if you have nothing else to do." "Ascendance now replaces Doom Winds, turning it into a 2 minute cooldown." Surging Totem: 1 minuut. Totemic-opener: Voltaic Blaze, Surging Totem, Sundering, Lava Lash, Doom Winds. Geen voorkeur voor een heldenboom; geen tier set genoemd. |
| Wowhead, https://www.wowhead.com/guide/classes/shaman/enhancement/rotation-cooldowns-pve-dps | "Updated: 2026/10/13", Midnight Season 2. Gelezen 14 dec 2026 via Exa (crawl-datum van de kopie niet zichtbaar) | Aanrader Raid en M+: Stormbringer. Stormbringer: Voltaic Blaze, Crash Lightning, Ascendance, Windstrike in Ascendance, Stormstrike in Doom Winds, Tempest/Lightning Bolt op 10, Stormstrike, Lava Lash, Lightning Bolt 5+. Totemic: "always casts Surging Totem every minute. Follow with Sundering, then begin Hot Hand using Lava Lash. Finally, cast Doom Winds". Ascendance: 3 min, 2 min met Thorim's Invocation, duurt 15 sec, vervangt Doom Winds. Thorim's Invocation: in Doom Winds Stormstrike/Crash Lightning, in Ascendance Windstrike/Crash Lightning geven een spender af. AoE: Chain Lightning op 9+ of 10 stacks. |
| wago.tools DB2-cache | build 12.1.7.71423 (SpellName, Spell, SpellEffect, SpellAuraOptions, SpellActivationOverlay) en 12.1.7.71138 (SpellCooldowns, SpellClassOptions), cache gelezen 14 dec 2026 | Namen, beschrijvingen, cooldowns, glow-regels, klasse-maskers. Zie tabel hieronder. |
| Repo | 14 dec 2026 | enUS.lua 2332-2346, PlayCards.lua 327-334 en 594-653. |

## Spell-ids

Alle namen GEMETEN in SpellName 12.1.7.71423.

| id | Clientnaam | Op de kaart in | Wat ik verder mat |
|---|---|---|---|
| 114051 | Ascendance | S1, HERO1, W1 | Cooldown 180000 ms (71138). Beschrijving: Stormstrike wordt een windaanval, laat Doom Winds los. |
| 384352 | Doom Winds | S1, HERO2, W1 | Cooldown 60000 ms (71138). |
| 187874 | Crash Lightning | S1, S2, AOE, W2, WAOE | Raakt alle vijanden voor je; daarna geven Stormstrike en Lava Lash Nature-schade aan vijanden voor je. |
| 17364 | Stormstrike | S1, S4, W1, W2, W4 | "Energizes both your weapons with lightning". |
| 470057 | Voltaic Blaze | S2, W2 | Crit altijd, zet Flame Shock op doel + een paar vijanden, geeft Maelstrom Weapon. |
| 188196 | Lightning Bolt | S3, AOE, MISTAKE, HERO1, W3, TERMS | "Consumes Maelstrom Weapon for increased cast speed". Klasse-masker_3 = 0x40000000 (geen Maelstrom-glow). |
| 60103 | Lava Lash | S4, HERO2, W2, W4 | Cooldown 18 sec (71138). |
| 188443 | Chain Lightning | AOE, TERMS, WAOE | Bestaat, juiste naam. |
| 454009 | Tempest | HERO1 | Talent. Buff 454015 "Tempest" vervangt Lightning Bolt door 452201 Tempest (aura 332). Geen eigen glow-rij. 452201 masker_3 = 0x40000800: bit 0x800 valt in de Maelstrom-glow (0x820). |
| 444995 | Surging Totem | HERO2 | Cooldown-rij 25000 ms (71138); gidsen zeggen 1 minuut (zie Uitslag punt 2). |
| 197214 | Sundering | HERO2 | Cooldown 30000 ms (71138). |
| 384411 | Static Accumulation | W1 | "During Doom Winds or Ascendance, you generate ... Maelstrom Weapon stack(s) every ... sec." |
| 384444 | Thorim's Invocation | HERO1, W1 | Ascendance-cooldown -60 sec (SpellEffect -60000). In Doom Winds of Ascendance: Stormstrike en Crash Lightning geven tot 10 stacks uit aan Lightning Bolt of Chain Lightning. |
| 187880 | Maelstrom Weapon | S3, W1, W2, W3, W4, TERMS | 20% per stack: GEMETEN in Icy Veins 30 nov 2026 (de DB2-tekst verwijst naar 187881; dat getal heb ik niet zelf in DB2 gelezen). Basis max 5 (SpellAuraOptions, buff 344179: 5). Glow-rij 4758 op buff 344179. |
| 470411 | Flame Shock | W2 | Bestaat, juiste naam. |
| 1250364 | Elemental Tempo | W4, TERMS | Elke uitgegeven stack: Stormstrike en Lava Lash 0,3 sec sneller klaar (300/300). |
| gewoon woord | Primordial Storm | HERO2 | Talent 1218047, knop 1218090 (beide "Primordial Storm"). Sundering wordt eenmalig Primordial Storm. Knop masker_3 = 32: valt in de Maelstrom-glow. |
| gewoon woord | Hot Hand | HERO2 | Talent 201900, buff 215785 (beide "Hot Hand"). Glow-rij 3206 op buff 215785: licht op. |
| gewoon woord | Windstrike | W1 | 115356 "Windstrike". |

## Per sleutel

### IDEA — OK
"Hit with your weapons to fill Maelstrom Weapon, then spend it on an instant lightning spell."
- Klopt. Maelstrom Weapon komt uit wapenhits en maakt Lightning Bolt / Chain Lightning instant. GEMETEN (DB2
  187880; Icy Veins 30 nov 2026).

### S1 — OK
"Your big moment: {SPELL:114051} (Totemic: {SPELL:384352}). While it lasts, press {SPELL:187874} and {SPELL:17364} as
much as you can."
- Stormbringer gebruikt standaard Ascendance, Totemic altijd Doom Winds. GEMETEN (Wowhead 13 okt 2026).
- In het venster zoveel mogelijk Crash Lightning en Stormstrike (in Ascendance: Windstrike, zelfde knop). GEMETEN
  (Icy Veins 30 nov, Wowhead 13 okt, Method 10 dec 2026).
- quizAnswer: override 114051, staat 1x in S1. Goed.

### S2 — OK
"{SPELL:470057} and {SPELL:187874} whenever they are ready."
- Voltaic Blaze en Crash Lightning staan bovenaan in alle drie de lijsten. GEMETEN (Method 10 dec, Wowhead 13 okt,
  Icy Veins 30 nov 2026). Icy Veins zegt dat Voltaic Blaze op cooldown gaat door de 2-set.
- Quiz vraagt Crash Lightning (laatste id, 1x). Goed.

### S3 — OK
"At 10 Maelstrom Weapon stacks (5 if your talents do not let you hold 10): {SPELL:188196}. Never cast it with fewer
than 5."
- Uitgeven op 10, alleen op 5+ als er niets anders is; nooit onder 5. GEMETEN (Icy Veins 30 nov, Method 10 dec,
  Wowhead 13 okt 2026; Wowhead noemt bij AoE 9+ of 10).
- Max 10 alleen met talenten (Overflowing / Raging Maelstrom). GEMETEN (Icy Veins 30 nov 2026; DB2 384149).
- Quiz vraagt Lightning Bolt (1x). Goed.

### S4 — OK
"Nothing else ready? {SPELL:17364}, then {SPELL:60103}."
- Stormbringer: Stormstrike, dan Lava Lash, dan Lightning Bolt 5+. GEMETEN (Method 10 dec, Wowhead 13 okt,
  Icy Veins 30 nov 2026).
- Totemic draait dit om buiten Hot Hand (Wowhead 13 okt 2026). Stormbringer is de aanrader, dus prima.
- Quiz vraagt Lava Lash (laatste id, 1x). Goed.

### AOE — OK
"From 2 enemies: {SPELL:188443} instead of {SPELL:188196}. Keep pressing {SPELL:187874} whenever it is ready."
- Chain Lightning vanaf het tweede doel. GEMETEN (Icy Veins FAQ 30 nov, Method 10 dec 2026).
- Crash Lightning zodra klaar, ook in AoE. GEMETEN (Icy Veins 30 nov, Wowhead 13 okt 2026).
- quizAnswer: override 188443, staat 1x in AOE. Goed.

### MISTAKE — OK
"{SPELL:188196} with fewer than 5 stacks: then it gets a slow cast and hits weakly."
- Icy Veins FAQ "Should I Hard Cast...? Never": onder 5 stacks een cast-tijd, minder schade-bonus, swing timer
  reset. GEMETEN (Icy Veins 30 nov 2026). 20% per stack: GEMETEN (Icy Veins 30 nov 2026).

### HERO1 — OK
"Stormbringer (best this season): {SPELL:454009} lights up: cast it at 10 stacks instead of {SPELL:188196}.
{SPELL:114051} is your big burst: every 3 minutes, or every 2 with {SPELL:384444}."
- Stormbringer is de aanrader in Season 2 voor alles. GEMETEN (Icy Veins 30 nov, Wowhead 13 okt 2026). Method geeft
  geen voorkeur.
- Tempest op 10 stacks, in plaats van Lightning Bolt. GEMETEN (Icy Veins 30 nov, Method 10 dec, Wowhead 13 okt 2026).
- "lights up": geen eigen glow-rij voor Tempest. Wel valt de Tempest-knop (452201) in de glow-regel van Maelstrom
  Weapon (rij 4758, masker 0x820, waarde 10). AFGELEID: bij 10 stacks gloeit de knop. Niet in het spel gezien.
- 3 min, 2 met Thorim's Invocation: GEMETEN (DB2: 180000 ms en -60000; Wowhead 13 okt 2026).
- Optioneel korter: "every 2 minutes" (Thorim's wordt altijd genomen, Wowhead). Geen fout.

### HERO2 — OK
"Totemic: every minute {SPELL:444995}, then {SPELL:197214}, then {SPELL:384352}. Hot Hand lit up? {SPELL:60103}
first. Primordial Storm ready (if you took it)? Cast it at 10 stacks."
- Surging Totem elke minuut, dan Sundering, dan (Lava Lash) Doom Winds. GEMETEN (Wowhead 13 okt, Icy Veins 30 nov,
  Method-opener 10 dec 2026).
- Hot Hand licht op: GEMETEN (DB2 glow-rij 3206 op buff 215785). Lava Lash in Hot Hand hoog: GEMETEN (alle drie).
- Primordial Storm op 10 stacks: GEMETEN (alle drie). "If you took it": het is een talent (DB2 1218047). Klopt.
- "Primordial Storm" en "Hot Hand" als gewoon woord: juiste clientnamen (GEMETEN DB2). Zie Uitslag voor tokens.
- DB2 zegt 25 sec voor 444995; gidsen 1 minuut. Kaart volgt de gidsen (zie Uitslag punt 2).

### W1 — OK
"With the talents {SPELL:384411} and {SPELL:384444}, during {SPELL:114051} or {SPELL:384352} you get {SPELL:187880} by
itself, and every {SPELL:17364} and {SPELL:187874} also spends it on a lightning spell without an extra press. So those
two buttons hit and spend at once (in {SPELL:114051}, {SPELL:17364} becomes Windstrike)."
- Static Accumulation en Thorim's Invocation: precies zo in de DB2-teksten. GEMETEN (DB2 384411, 384444).
- Ascendance maakt van Stormstrike Windstrike. GEMETEN (Wowhead 13 okt 2026; DB2 114051).

### W2 — OK
"{SPELL:470057} always crits, sets {SPELL:470411} on your target and a few enemies nearby, and gives you
{SPELL:187880}; with this season's tier set it also sets off Fire Novas. {SPELL:187874} hits everything in front of
you, and for a short time after, {SPELL:17364} and {SPELL:60103} zap those enemies too."
- Voltaic Blaze: GEMETEN (DB2 470057).
- 2-set: "Voltaic Blaze causes your target to erupt in a Fire Nova every 2 sec for 6 sec". GEMETEN (Icy Veins 30 nov
  2026).
- Crash Lightning: buff 12 sec, Stormstrike en Lava Lash splashen tot 5 vijanden voor je. GEMETEN (Icy Veins 30 nov
  2026; DB2 187874).

### W3 — OK
"Every {SPELL:187880} stack makes {SPELL:188196} faster and stronger, and at 5 it is instant. With your talents you
can hold 10, so wait for 10 for one big hit, but do not go over: stacks above 10 are lost."
- 20% per stack, instant op 5, max 10 met talent, niet boven 10 gaan. GEMETEN (Icy Veins 30 nov 2026; DB2).

### W4 — OK
"{SPELL:17364} hits with both weapons, and weapon hits are what give you {SPELL:187880}. With the talent
{SPELL:1250364}, every stack you spend makes {SPELL:17364} and {SPELL:60103} ready sooner, so keep them rolling."
- Beide wapens: GEMETEN (DB2 17364). Wapenhits geven Maelstrom Weapon: GEMETEN (DB2 187880).
- Elemental Tempo 0,3 sec per stack op Stormstrike en Lava Lash. GEMETEN (DB2 1250364; Icy Veins 30 nov 2026).

### WAOE — OK
"{SPELL:188443} jumps from enemy to enemy, so from 2 enemies the same stacks do more damage than with
{SPELL:188196}. {SPELL:187874} makes your strikes zap the enemies in front of you too, so keep it going."
- Wissel op 2 doelen: GEMETEN (Icy Veins 30 nov, Method 10 dec 2026). "Meer schade met dezelfde stacks": AFGELEID uit
  die wissel.
- Crash Lightning-splash: GEMETEN (Icy Veins 30 nov 2026; DB2).

### TERMS — OK
"{SPELL:187880} is a stack you build by hitting with your weapons. Each stack makes your next {SPELL:188196} or
{SPELL:188443} faster and stronger: at 5 it is instant, and with your talents you can hold and spend 10. With
{SPELL:1250364}, spending it also makes your strikes come back sooner."
- Alles GEMETEN (DB2 187880, 1250364; Icy Veins 30 nov 2026).
