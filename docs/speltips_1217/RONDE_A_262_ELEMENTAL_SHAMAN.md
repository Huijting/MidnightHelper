# Ronde A — speelkaart 262 Elemental Shaman (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb de oude WHY-verslagen onder `docs/` bewust NIET gelezen. Alleen het Shadow Priest-verslag heb ik gelezen, voor de vorm.
Ronde B kan de oude verslagen naast dit verslag leggen.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

Korte woorden: LvB = Lava Burst, FS = Flame Shock, VB = Voltaic Blaze, EB = Elemental Blast, ES = Earth Shock,
EQ = Earthquake, LB = Lightning Bolt, CL = Chain Lightning, SK = Stormkeeper, AS = Ancestral Swiftness,
MotE = Master of the Elements (een buff waar de gidsen op letten; staat niet op de kaart).

## Uitslag

- **17 sleutels nagekeken: 13 OK, 0 FOUT, 4 TWIJFEL.**
- **TWIJFEL:**
  - **S1:** "every 2 to 3 minutes". De tooltip van {SPELL:114050} zegt 3 min cooldown. Een talent dat dit korter maakt,
    heb ik NIET GEMETEN. De volgorde SK, dan AS, dan Ascendance klopt wel (alle drie de gidsen).
  - **HERO2:** "whenever it lights up". In DB2 SpellActivationOverlay (12.1.7.71423) vond ik GEEN rij voor Tempest
    (454009 of 454015). De buff 454015 zegt: "Lightning Bolt replaced by Tempest". De knop van LB wordt dus Tempest.
    Of die knop ook oplicht: NIET GEMETEN.
  - **W2 (klein):** "Renew it in the last 6 seconds: the time that was left is added on." Het pandemic-venster is 30%
    van 18 sec = 5,4 sec (AFGELEID). Icy Veins zegt: zonder verlies "when it has 5 seconds or less remaining". Tussen
    6 en 5,4 sec verlies je dus een klein beetje. Het advies (onder 6 sec) is wel wat Method en Icy Veins zeggen.
  - **W3 (klein):** "it fills your Maelstrom bar a lot". LvB geeft 8 Maelstrom (tooltip). EB kost 90. Dat is niet
    "veel". De rest van W3 klopt en is GEMETEN (ook het oplichten van Lava Surge).
- **OK:** IDEA, S2, S3, S4, S5, AOE, MISTAKE, HERO1, W1, W4, W5, TERMS en WAOE.
- **Voorstellen (enUS), alleen als ronde B de twijfel bevestigt:**
  - S1: `Your big moment, every 3 minutes: {SPELL:191634}, then {SPELL:443454}, then {SPELL:114050}. In between, the first two whenever ready.`
    (Alleen als ronde B geen talent vindt dat de cooldown van Ascendance korter maakt.)
  - HERO2: `Stormbringer: no {SPELL:443454}. When your {SPELL:188196} button turns into {SPELL:454009}, cast it.`
  - W2: alleen "the time that was left is added on" vervangen door "almost all the time that was left is added on".
  - W3: alleen "and it fills your Maelstrom bar a lot" vervangen door "and it fills your Maelstrom bar".
- **quizAnswer:**
  - `[3] = 51505`: staat 1 keer in S3. In orde.
  - `[4] = 117014`: staat 1 keer in S4. In orde.
  - `AOE = 61882`: staat 1 keer in AOE. In orde.
  - S1 heeft geen override. De quiz vraagt de laatste {SPELL}: 114050 (Ascendance). Staat 1 keer. In orde (AFGELEID uit de code).
  - S5 heeft geen override. De quiz vraagt 188196 (Lightning Bolt). Staat 1 keer. In orde (AFGELEID uit de code).
  - **S2 heeft geen override. De quiz vraagt dan 470057 (Voltaic Blaze), want dat is de laatste {SPELL} in S2.**
    Maar de kern van S2 is Flame Shock. En VB is een talent dat je kunt kiezen (de kaart zegt zelf "if you took it").
    Wie VB niet nam, krijgt op max level S2 nooit als vraag (AFGELEID uit `ns.GetPlayCardQuiz`, skipUnknown).
    **Voorstel: `[2] = 470411`** (Flame Shock). Die staat 1 keer in S2.
    Let op: er bestaan twee Flame Shock-id's (470411 en 188389). Ronde B moet in het spel kijken welke de speler kent
    (bijvoorbeeld met IsPlayerSpell), anders slaat de quiz S2 alsnog over.
  - Na het voorstel vraagt de quiz 6 verschillende spells: Ascendance, Flame Shock, Lava Burst, Elemental Blast,
    Lightning Bolt, Earthquake (AFGELEID). Ook nu al vraagt elke stap iets anders (met VB in S2).
- **Bronregel van de kaart:** nu "Icy Veins 10 Aug · Method 1 Sep · Wowhead 20 Sep 2026". Die is verouderd.
  Voorstel: `source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` eruit).
- **Notities voor ronde B (geen fout op de kaart):**
  - Twee id's met dezelfde naam, allebei GEMETEN in DB2 SpellName 71423:
    Flame Shock 470411 en 188389; Earthquake 61882 en 462620; Ascendance 114050 en 1219480.
    De tooltip van 470411 heeft een cooldown van 6 sec; die van 188389 heeft geen cooldown-regel.
    De tooltip van 462620 zegt "cast at your target"; 61882 is op een plek naar keuze.
    Welke id de speler echt in zijn spellbook heeft: NIET GEMETEN. Belangrijk voor de quiz (`AOE = 61882` en het voorstel `[2] = 470411`).
  - Lightning Bolt 188196 zelf heeft geen Maelstrom-regel in de tooltip en geen Energize-rij in DB2 SpellEffect.
    Wel bestaat spell 214815, ook "Lightning Bolt", met een Energize-rij: Maelstrom (power 11), waarde 6 (GEMETEN, DB2
    SpellEffect 71423). Dat 188196 die 214815 aanroept, is AFGELEID (zelfde naam). Een test in het spel kan dat bevestigen.
  - In mijn aantekening van de Icy Veins-lijst staat laag in de lijst ook "LvB ONLY with Lava Surge, never hardcast".
    Hoger in dezelfde lijst staat LvB wel gewoon: als FS op het doel staat, zonder overcap en zonder MotE. Bij welke
    voorwaarde die regel hoort, kon ik niet opnieuw nakijken: NIET GEMETEN. Method en Wowhead zetten LvB gewoon in de lijst.
  - Icy Veins noemt bugs met de tier-set (4-delig). Staat niet op de kaart; geen actie.
- **Wat niet op de kaart staat (geen fout):**
  - Master of the Elements: de gidsen zetten EB, SK-LB en Tempest in MotE, en LvB juist buiten MotE.
  - Flame Shock verversen als Fire Elemental nog minder dan 3 sec heeft (Method, Icy Veins).
  - SK een paar seconden vasthouden (Method en Icy Veins: tot 10 sec), en Ascendance met Bloodlust.
  - EB "within 15 of cap" (Method, Wowhead). De kaart zegt "before the bar is full". Dat is goed genoeg voor een beginner.
  - Dat is goed voor een beginnerskaart.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Method, Playstyle — https://www.method.gg/guides/elemental-shaman/playstyle-and-rotation | "Last Updated: 2nd Dec, 2026", patch 12.1.7 | Lijst 1 doel: SK (tot 10 sec vasthouden), AS, Ascendance (met Bloodlust), FS/VB verversen als Fire Elemental < 3 sec, FS/VB verversen onder 6 sec, EB "within 15" van vol, LvB als MotE niet actief is, SK-LB in MotE, EB in MotE, LB. "always cast Ascendance after Stormkeeper". AoE: 2 doelen VB op cooldown + CL. Raid: 3 doelen nooit LvB; EQ vanaf 4. M+ 3-5 doelen: EQ als de Ancestors er zijn, anders EB. M+ 5+: altijd EQ. Geen hero-advies en geen Tempest. |
| Icy Veins, Elemental rotation — https://www.icy-veins.com/wow/elemental-shaman-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | Hero: Farseer "best choice" voor raid en M+; Stormbringer "not recommended". Lijst 1 doel: SK (tot 10 sec), AS, Ascendance (Bloodlust), FS verversen als Fire Elemental < 3 sec, FS en VB verversen bij 6 sec of minder, ..., LvB als FS erop staat, zonder overcap en zonder MotE, ..., Tempest/LB als vuller. 3 doelen: EQ als de Ancestors er zijn, anders EB; 4+: EQ. CL altijd bij meer doelen. Pandemic: "refresh ... without wasting any duration when it has 5 seconds or less remaining, and it will be extended by 18 seconds". FS: +10% schade (Inferno Arc); ticks kunnen Lava Surge geven, dat zet de cooldown van LvB terug; LvB crit altijd met FS. |
| Wowhead, Elemental rotation (HawkCorrigan) — https://www.wowhead.com/guide/classes/shaman/elemental/rotation-cooldowns-pve-dps | "Updated: 2026/10/13" (Midnight Season 2) | Farseer staat standaard aan. Farseer 1 doel: SK op cooldown, AS op cooldown, Ascendance altijd na SK, EB, ES, LvB, LB in MotE, FS/VB verversen in het pandemic-venster (30%), LB als vuller. Stormbringer 1 doel: geen AS; SK, Ascendance, FS/VB, LvB, Tempest, SK-LB, EB, ES, LB/Tempest. AoE vanaf 2 doelen (CL in plaats van LB). Farseer AoE: EQ bij 3+, EB bij 2. Stormbringer AoE: EQ bij 4+. Ascendance: "makes all spells that can overload do so exactly one additional time". De Ancestors komen van SK of AS en doen je casts na. |
| Tooltips nether.wowhead.com (`/tooltip/spell/<id>`) | opgehaald 14 dec 2026 | Cooldowns, Maelstrom per spell, wat elk talent doet (zie Spell-ids). |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpellEffect, SpellActivationOverlay) | build 12.1.7.71423 | Clientnamen, Energize-rijen (Maelstrom = power 11), welke spell oplicht. |
| `Locales/enUS.lua` regels 1958-1975, `Modules/PlayCards.lua` regels 96-104 en `ns.GetPlayCardQuiz` (rond regel 594) | huidige werkmap | De kaartteksten, de kaartinstellingen en hoe de quiz zijn antwoord kiest. |

## Spell-ids

Alle namen hieronder zijn GEMETEN in DB2 SpellName 12.1.7.71423. "Tooltip" = nether.wowhead.com, 14 dec 2026.
Alle id's op de kaart bestaan nog in 12.1.7.

| id | Clientnaam | Op de kaart in | Wat ik verder mat |
|---|---|---|---|
| 191634 | Stormkeeper | S1, W1 | Tooltip: 1,5 sec cast, 1 min cd. Volgende 2 LB instant en +150%, of 2 CL instant. "Generates 10 Maelstrom". |
| 443454 | Ancestral Swiftness | S1, HERO1, HERO2, W1 | Tooltip: 30 sec cd. Volgende spell instant, kost geen mana, +10%. Vervangt Nature's Swiftness en roept "an Ancestor to your side for 8 sec". Farseer-icoon. |
| 114050 | Ascendance | S1, W1 | Tooltip: instant, **3 min cooldown**, 15 sec. Cast FS + een LvB op tot 6 vijanden. Overload +30% schade, "1 additional Elemental Overload". (1219480 heet ook Ascendance.) |
| 470411 | Flame Shock | S2, S3, MISTAKE, W2 | Tooltip: instant, 6 sec cd, DoT van 18 sec, max 6 doelen, "Generates 3 Maelstrom". (188389 heet ook Flame Shock; tooltip zonder cd-regel.) |
| 470057 | Voltaic Blaze | S2, AOE, WAOE | Tooltip: instant, 10 sec cd. Doel en 5 vijanden binnen 10 yd, zet er Flame Shock op, "Always critically strikes". Elemental: 6 Maelstrom. |
| 51505 | Lava Burst | S3, MISTAKE, W2, W3, TERMS | Tooltip: 2 sec cast, 8 sec cd. "always critically strike if the target is affected by Flame Shock". Elemental: 8 Maelstrom. |
| 77756 | Lava Surge | W3 | Tooltip: "Flame Shock periodic damage has a chance to reset the remaining cooldown on Lava Burst and cause your next Lava Burst to be instant." |
| 77762 | Lava Surge (buff) | (niet op de kaart) | Tooltip: "next Lava Burst casts instantly", 10 sec. DB2 SpellActivationOverlay rij 1204: knop-oplichten (mask_1 = 4096) en een schermplaatje (449491). Dus "lights up" in W3 is GEMETEN. |
| 117014 | Elemental Blast | S4, AOE, W4, TERMS | Tooltip: 90 Maelstrom, 2 sec cast, 12 sec cd. Elemental: +8% Crit, Haste of Mastery voor 10 sec (de "short boost"). |
| 8042 | Earth Shock | S4, W4, TERMS | Tooltip: 60 Maelstrom, instant. |
| 188196 | Lightning Bolt | S5, AOE, HERO2, W5, TERMS | Tooltip: 2,5 sec cast, geen cd-regel, geen Maelstrom-regel. DB2 SpellEffect: alleen een schade-rij (274643). |
| 214815 | Lightning Bolt | (niet op de kaart) | DB2 SpellEffect rij 319073: Energize (30), power 11 (Maelstrom), waarde 6. Dat dit bij LB 188196 hoort, is AFGELEID. |
| 188443 | Chain Lightning | AOE, WAOE | Tooltip: 2 sec cast, 3 doelen, "Generates 2 Maelstrom per target hit". |
| 61882 | Earthquake | AOE, TERMS, WAOE | Tooltip: 60 Maelstrom, instant, 8 yd rond een plek naar keuze, 6 sec. (462620 heet ook Earthquake: "cast at your target".) |
| 454009 | Tempest | HERO2 | Tooltip: 2 sec cast, slag op een groep. Elemental: "Each Maelstrom spent has a 0.30% chance to upgrade your next Lightning Bolt to Tempest". Geen rij in SpellActivationOverlay gevonden. |
| 454015 | Tempest (buff) | (niet op de kaart) | Tooltip: "Lightning Bolt replaced by Tempest", 30 sec. Geen rij in SpellActivationOverlay gevonden. |
| 168534 | Mastery: Elemental Overload | (niet op de kaart) | Tooltip: LB, Tempest, LvB en CL hebben 15% kans op "a second cast on the same target, dealing 25% of normal damage and generating less Maelstrom". |
| 343725 | Maelstrom (passief) | (niet op de kaart) | Tooltip: LvB +8, Flame Shock en Frost Shock +3. |

## Per sleutel

### IDEA — OK
"Burn with lava, zap with lightning, and spend Maelstrom on a big hit before the bar is full."
- Klopt het? Ja. Lava (FS, LvB) en bliksem (LB) maken Maelstrom; EB of ES geeft de grote klap. Method en Wowhead: EB
  vóór je vol zit ("within 15"). GEMETEN.

### S1 — TWIJFEL
"Your big moment, every 2 to 3 minutes: {SPELL:191634}, then {SPELL:443454}, then {SPELL:114050}. In between, the first two whenever ready."
- Volgorde: klopt. Method: "always cast Ascendance after Stormkeeper". Icy Veins en Wowhead: SK, AS, Ascendance. GEMETEN.
- "In between, the first two whenever ready": klopt. Wowhead: SK en AS op cooldown. SK 1 min, AS 30 sec (tooltip). GEMETEN.
- "every 2 to 3 minutes": de tooltip van 114050 zegt 3 min. Een talent dat dit korter maakt: NIET GEMETEN. Daarom TWIJFEL.
- Voorstel (alleen als ronde B geen kortere cooldown vindt):
  `Your big moment, every 3 minutes: {SPELL:191634}, then {SPELL:443454}, then {SPELL:114050}. In between, the first two whenever ready.`
- Quiz: geen override; vraagt 114050, staat 1 keer. In orde (AFGELEID uit de code).

### S2 — OK (quiz: voorstel)
"Keep {SPELL:470411} on the target (with the {SPELL:470057} talent, that button does it). Renew it when less than 6 seconds are left."
- Klopt het? Ja. Method: FS/VB verversen onder 6 sec. Icy Veins: FS en VB bij 6 sec of minder. VB zet FS op het doel
  (tooltip 470057). GEMETEN.
- Quiz: geen override, dus de quiz vraagt 470057 (VB). Wie VB niet nam, krijgt S2 op max level niet als vraag
  (AFGELEID uit de code). Voorstel: `[2] = 470411`. Staat 1 keer in S2. Zie de notitie over twee Flame Shock-id's.

### S3 — OK
"{SPELL:51505} whenever it is ready and {SPELL:470411} is on the target."
- Klopt het? Ja voor een beginner. Wowhead en Method zetten LvB in de lijst; LvB crit altijd met FS (tooltip). GEMETEN.
- De gidsen voegen toe: niet als MotE al actief is, en niet als je Maelstrom dan overloopt. Wowhead Farseer zet EB
  boven LvB. Zie ook de notitie over de Icy Veins-regel "LvB ONLY with Lava Surge" (NIET GEMETEN in welke situatie).
- quizAnswer `[3] = 51505`: staat 1 keer. In orde.

### S4 — OK
"Spend Maelstrom on {SPELL:117014} (or {SPELL:8042}) before the bar is full."
- Klopt het? Ja. Method en Wowhead: EB "within 15" van vol. EB 90, ES 60 Maelstrom (tooltip). GEMETEN.
- quizAnswer `[4] = 117014`: staat 1 keer. In orde.

### S5 — OK
"Nothing else ready? {SPELL:188196}."
- Klopt het? Ja. Alle drie de gidsen: LB als vuller. LB heeft geen cooldown (tooltip). GEMETEN.
- Quiz: geen override; vraagt 188196, staat 1 keer. In orde (AFGELEID uit de code).

### AOE — OK
"{SPELL:470057} whenever it is ready (if you took it), {SPELL:188443} instead of {SPELL:188196}. 3 or more enemies: {SPELL:61882} instead of {SPELL:117014}."
- VB op cooldown: Method (2 doelen) en Icy Veins (4+). CL in plaats van LB: Wowhead ("AoE vanaf 2 doelen") en Icy Veins
  ("CL altijd bij meer doelen"). GEMETEN.
- "3 or more enemies: EQ": Wowhead Farseer zegt EQ bij 3+. GEMETEN. Icy Veins en Method zeggen bij 3 doelen: EQ als de
  Ancestors er zijn, anders EB; Method raid: EQ vanaf 4. Stormbringer (Wowhead): EQ vanaf 4. De kaart volgt de
  aangeraden hero (Farseer) en Wowhead. Voor een beginner goed genoeg (AFGELEID). Ronde B kan dit wegen.
- quizAnswer `AOE = 61882`: staat 1 keer. In orde. (Zie notitie: 61882 of 462620.)

### MISTAKE — OK
"{SPELL:51505} without {SPELL:470411} on the target: then it no longer always crits."
- Klopt het? Ja. Tooltip 51505: "always critically strike if the target is affected by Flame Shock". Icy Veins zegt
  hetzelfde. GEMETEN.

### HERO1 — OK
"Farseer (best this season): {SPELL:443454} on cooldown, then a spell with a cast time."
- "best this season": Icy Veins (30 nov): Farseer "best choice" voor raid en M+. Wowhead zet Farseer standaard aan. GEMETEN.
- "on cooldown": Wowhead Farseer-lijst. GEMETEN.
- "then a spell with a cast time": AS maakt je volgende spell instant (tooltip). Op een spell met cast tijd haal je
  er dus het meeste uit (AFGELEID).

### HERO2 — TWIJFEL
"Stormbringer: no {SPELL:443454}. Cast {SPELL:454009} whenever it lights up, instead of {SPELL:188196}."
- "no AS": de Wowhead Stormbringer-lijst heeft geen AS (GEMETEN). AS heeft het Farseer-icoon (tooltip). Dat
  Stormbringer AS niet kan nemen, is AFGELEID.
- "Cast Tempest instead of LB": klopt. Buff 454015: "Lightning Bolt replaced by Tempest" (tooltip). Wowhead en Icy Veins
  zetten Tempest in de lijst. GEMETEN.
- "whenever it lights up": geen rij voor 454009 of 454015 in SpellActivationOverlay 71423 (GEMETEN dat ik er geen vond).
  Of de knop in het spel toch oplicht: NIET GEMETEN. De knop van LB wordt Tempest; dat is wel GEMETEN (buff-tekst).
- Voorstel: `Stormbringer: no {SPELL:443454}. When your {SPELL:188196} button turns into {SPELL:454009}, cast it.`
- Opmerking: Icy Veins noemt Stormbringer "not recommended". De kaart zegt dat al in HERO1 ("best this season").

### W1 — OK
"{SPELL:114050} makes your spells fire an extra copy for a while. So charge up {SPELL:191634} just before it: your strongest bolts then land in that time. As Farseer, {SPELL:443454} also calls a spirit that casts along with you."
- Extra kopie: tooltip 114050 "1 additional Elemental Overload", 15 sec. Wowhead: "exactly one additional time". GEMETEN.
- SK vlak ervoor: Method "always cast Ascendance after Stormkeeper". SK: 2 sterke LB's (+150%). GEMETEN.
- De geest: tooltip AS "call an Ancestor to your side for 8 sec"; Wowhead: de Ancestors doen je casts na. GEMETEN.

### W2 — TWIJFEL (klein)
"While {SPELL:470411} burns, {SPELL:51505} always crits on that enemy. Each burn tick can also make {SPELL:51505} ready again. Renew it in the last 6 seconds: the time that was left is added on. Renew earlier and you lose some."
- Crit: tooltip 51505. GEMETEN.
- Tick maakt LvB weer klaar: tooltip 77756 Lava Surge. GEMETEN.
- "last 6 seconds: the time that was left is added on": Wowhead noemt het pandemic-venster 30%. 30% van 18 sec = 5,4 sec
  (AFGELEID). Icy Veins: zonder verlies "when it has 5 seconds or less remaining". Tussen 6 en 5,4 sec gaat dus een
  klein stukje verloren. Het advies "onder 6 sec" zelf is wat Method en Icy Veins zeggen.
- Voorstel (klein): `Renew it in the last 6 seconds: almost all the time that was left is added on. Renew earlier and you lose some.`
  Zo blijft S2 (6 sec) gelijk.

### W3 — TWIJFEL (klein)
"On a burning enemy {SPELL:51505} always crits: one of your hardest hits, and it fills your Maelstrom bar a lot. Does it light up early? That is {SPELL:77756}: ready again and instant."
- Crit op een brandend doel: tooltip 51505. GEMETEN.
- Oplichten = Lava Surge: SpellActivationOverlay rij 1204 voor 77762 (knop en scherm). Tooltip 77762: "next Lava Burst
  casts instantly". Tooltip 77756: reset de cooldown. GEMETEN.
- "fills your Maelstrom bar a lot": LvB geeft 8 Maelstrom (tooltip 51505 en 343725). EB kost 90. Dat is niet veel.
  Wel iets meer dan LB (6, AFGELEID via 214815).
- Voorstel (klein): `... one of your hardest hits, and it fills your Maelstrom bar. Does it light up early? ...`
- "one of your hardest hits": NIET GEMETEN (geen schadegetallen vergeleken). Altijd crit maakt het aannemelijk (AFGELEID).

### W4 — OK
"The Maelstrom bar stops when it is full: anything you earn then is lost. {SPELL:117014} also gives you a short boost. Took {SPELL:8042} instead? It costs less and is instant, handy when you have to move."
- Vol = verlies: de gidsen waarschuwen voor "overcap" (Icy Veins) en EB "within 15" van vol (Method). GEMETEN als advies.
- Short boost: tooltip 117014, +8% Crit, Haste of Mastery voor 10 sec. GEMETEN.
- ES kost 60 en is instant; EB kost 90 en heeft 2 sec cast (tooltips). GEMETEN.

### W5 — OK
"{SPELL:188196} has no cooldown, so it fills every gap and fills your Maelstrom bar. Sometimes it fires a smaller extra bolt for free."
- Geen cooldown: tooltip 188196 heeft geen cd-regel. GEMETEN.
- Vult Maelstrom: spell 214815 "Lightning Bolt" geeft 6 Maelstrom (DB2 SpellEffect). GEMETEN dat die rij er is; dat
  hij bij 188196 hoort, AFGELEID. De Mastery-tooltip zegt dat een overload "less Maelstrom" geeft (dus de gewone cast
  geeft er ook). Ronde B kan dit in het spel bevestigen.
- Kleinere extra bolt: Mastery 168534: 15% kans, 25% van de schade. GEMETEN.

### TERMS — OK
"Maelstrom is your Elemental bar. {SPELL:51505}, {SPELL:188196} and your other spells fill it; {SPELL:117014} (or {SPELL:8042}) and {SPELL:61882} spend it. It stops when it is full, so spend it before then."
- Vullen: LvB 8, FS 3, VB 6, CL 2 per doel, SK 10 (tooltips). LB: zie W5 (6, AFGELEID). GEMETEN.
- Uitgeven: EB 90, ES 60, EQ 60 (tooltips). Wowhead noemt EQ, ES en EB als de spenders. GEMETEN.
- Vol = stoppen: zie W4.

### WAOE — OK
"With the {SPELL:470057} talent, one press sets a whole group burning. {SPELL:188443} jumps from enemy to enemy and gives more Maelstrom the more it hits. Spend it on {SPELL:61882}: it hurts everything standing in it."
- VB: doel + 5 vijanden binnen 10 yd, zet er Flame Shock op (tooltip 470057). GEMETEN.
- CL: 3 doelen, "Generates 2 Maelstrom per target hit" (tooltip 188443). GEMETEN.
- EQ: 8 yd rond een plek, 6 sec (tooltip 61882). GEMETEN.
