# Ronde A — speelkaart 257 Holy Priest (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code, geen locales en geen git veranderd.

Onder `docs/` heb ik alleen het BM-verslag gelezen (`RONDE_A_253_BM_HUNTER.md`, voor de vorm). Ronde B kan de oude
verslagen naast dit verslag leggen.

De coördinator vroeg om nu te stoppen. Alle 16 sleutels zijn nagekeken; ik heb niets open gelaten. Wat ik niet kon meten,
staat hieronder als NIET GEMETEN.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

## Uitslag

- **16 sleutels nagekeken: 15 OK, 0 FOUT, 1 TWIJFEL.**
- **FOUT:** geen.
- **TWIJFEL:** HERO1. "Surge of Light op Prayer of Healing" werkt alleen met het keuzetalent Spiritwell (1247178).
  De kaart noemt dat talent niet. Zonder Spiritwell kan Prayer of Healing Surge of Light niet gebruiken (GEMETEN, tooltips).
- **OK:** IDEA, EASY, S1, S2, S3, S4, AOE, MISTAKE, HERO2, W1, W2, W3, W4, WAOE en TERMS.
- **quizAnswer:** de twee overrides zijn in orde. `[2] = 2050` staat 1 keer in S2. `AOE = 64843` staat 1 keer in AOE.
  Hun namen staan niet als gewoon woord in de zin (AFGELEID uit de code).
  - **Maar S3 vraagt de verkeerde spell.** S3 heeft geen override. Dan vraagt de quiz de laatste {SPELL} van de zin:
    109186 Surge of Light (een passief talent), niet Flash Heal. Op max level zonder dat talent valt S3 stil weg
    (AFGELEID uit de code, regels 622-630).
  - Voorstel: `quizAnswer = { [2] = 2050, [3] = 2061, AOE = 64843 }`. 2061 staat 1 keer in S3. "Flash Heal" staat niet als
    gewoon woord in S3. Dus dit werkt (AFGELEID uit de code).
- **Bronregel van de kaart:** die is verouderd (nu "Icy Veins 12 Oct · Method 13 Oct · Wowhead 13 Oct 2026").
  Voorstel: `source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` eruit).
- **Notities voor ronde B (geen fout op de kaart):**
  - Spiritwell is een keuzeknoop (node 109775) tegen Realized Potential (1272326) (GEMETEN, DB2). Alle drie de gidsen spelen
    Archon met Spiritwell (GEMETEN). Daarom TWIJFEL en geen FOUT.
  - Icy Veins zet in M+ "Flash Heal with Surge of Light" (punt 10) boven "Prayer of Healing with Surge of Light" (punt 11).
    In raid is het andersom (punt 6 en 9) (GEMETEN). HERO1 volgt de raid-volgorde en Method ("should not be used on Flash Heal").
  - Wowhead (13 okt) is niet bijgewerkt na 12.1.7, voor zover ik zag. Of er een nieuwere versie is: NIET GEMETEN.
  - Icy Veins raid: "Only use Flash Heal if someone is in danger of death" (GEMETEN). S3 zegt "on someone hurt". Voor een
    beginnerskaart vind ik dat goed; Flash Heal haalt ook 6 sec van Serenity af.
  - Holy Fire en Holy Word: Chastise zijn talenten (GEMETEN, tooltips). S4 noemt ze zonder "if you have it". Smite is het
    laatste woord en dus de quizvraag; dat werkt altijd.
- **Wat niet op de kaart staat (geen fout):**
  - Holy Nova (ook goed tegen veel vijanden en geeft ook Surge of Light).
  - Lightweaver (Prayer of Healing na Flash Heal), Renew, Guardian Spirit.
  - Dat is goed voor een beginnerskaart.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Holy Priest rotation (Niphyr) — https://www.icy-veins.com/wow/holy-priest-pve-healing-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "Reviewed for Patch 12.1.7" | Holy Words en PoM "should be thought of as rotational spells and cast almost as soon as they are available". "An example of this mistake would be casting Flash Heal instead of Holy Word: Serenity". PoM "on cooldown, usually on melee". "With Archon's talent Spiritwell, you should aim to use all of your Surge of Light procs on Prayer of Healing." Archon: Halo samen met Apotheosis en Divine Hymn. Oracle: PoM op gewonde spelers waar het kan. Raid: "Only use Flash Heal if someone is in danger of death". Smite en Holy Nova in rustige momenten voor Surge of Light. Apotheosis geeft een charge van elke Holy Word terug. |
| Method, Holy Priest playstyle (Grafe) — https://www.method.gg/guides/holy-priest/playstyle-and-rotation | "Last Updated" 10 dec 2026, "Patch 12.1.7" | Oracle: PoM "as much as possible, even if everyone is at full health". "Never let this sit on 2 charges." Archon: "Thanks to the Archon talent Spiritwell, you can use your Surge Of Light procs on Prayer Of Healing and should not be used on Flash Heal." Halo: 1 min, geeft 4 Surge of Light procs. Schade: Chastise, Holy Fire, Smite (Holy Nova bij 4+). |
| Wowhead, Holy Priest rotation (AutomaticJak) — https://www.wowhead.com/guide/classes/priest/holy/rotation-cooldowns-pve-healer | "Updated: 2026/10/13" (gelezen via Exa). Nieuwere versie: NIET GEMETEN | Alleen als steun. "Consume any Surge of Light procs on Prayer of Healing whenever possible, you can hold up to two stacks." "make sure to not overcap on Benediction stacks (2)". "Cast Smite during downtime to farm for Surge of Light procs." Halo samen met Apotheosis. |
| Tooltips nether.wowhead.com (`/tooltip/spell/<id>`) en de tooltip-cache | cache 24 nov 2026; 2050, 109186, 1247178, 1248423, 1262755-1262766 en meer opgehaald op 14 dec 2026 | Kosten, cooldowns, charges, wat elk talent doet (zie Spell-ids). |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpecializationSpells, TraitDefinition, TraitNode, TraitCond, SpellAuraOptions, SpellActivationOverlay, SpellClassOptions) | build 12.1.7.71423 | Clientnamen, wat baseline is, welke talent wat vervangt, op welk level Benediction rangen komen, het "oplichten". |
| `Locales/enUS.lua` regels 2255-2270, `Modules/PlayCards.lua` regels 277-284 en `ns.GetPlayCardQuiz` (regels 585-698) | huidige werkmap, 14 dec 2026 | De kaartteksten, de kaartinstellingen en hoe de quiz zijn antwoord kiest. |

## Spell-ids

Alle namen hieronder zijn GEMETEN in DB2 SpellName 12.1.7.71423.

| id | Clientnaam | Op de kaart in | Wat ik verder mat (tooltip, tenzij anders) |
|---|---|---|---|
| 2061 | Flash Heal | IDEA, EASY, S2, S3, MISTAKE, HERO1, W2, W3, TERMS | 10% mana, 1.5 sec cast, 682% SP. |
| 2050 | Holy Word: Serenity | EASY, S2, MISTAKE, W2, W3, TERMS | 2.375% mana, instant, 1 min cd, 2144.93% SP. Flash Heal haalt er 6 sec af; met Ultimate Serenity ook Prayer of Healing. |
| 585 | Smite | IDEA, EASY, S4, W3, W4, TERMS | Haalt 4 sec van Chastise af (via Serendipity) en kan Surge of Light geven. |
| 596 | Prayer of Healing | IDEA, AOE, HERO1, WAOE, TERMS | Talent. 4.347% mana, 2.5 sec cast. Heelt het doel en 4 gewonde bondgenoten (5 samen). |
| 33076 | Prayer of Mending | EASY, S1, HERO2, W1 | 10% mana, instant, 12 sec cd. Heelt zodra het doel schade krijgt, springt dan door (tot 4 keer, 30 yd), 30 sec na elke sprong. DB2 SpecializationSpells: baseline voor 257 (rij 7243). |
| 88625 | Holy Word: Chastise | EASY, S4, W4, TERMS | Talent. 1 min cd. Schade plus 4 sec incapacitate (een stun met Censure). |
| 14914 | Holy Fire | EASY, S4 | Talent, 10 sec cd. Vervangt Shadow Word: Pain 589 (TraitDefinition 139056). |
| 34861 | Holy Word: Sanctify | AOE, TERMS | Talent. 1 min cd, heelt tot 5 bondgenoten binnen 10 yd. Prayer of Healing haalt er 6 sec af. |
| 64843 | Divine Hymn | AOE, HERO1, WAOE | Talent. 5 sec channel, 3 min cd (2 min met Seraphic Crescendo 419110). Heelt de hele groep/raid binnen 40 yd. Elke heal geeft +4% healing taken voor 15 sec, stapelt. |
| 200183 | Apotheosis | AOE, HERO1, WAOE | Talent, 2 min cd. Zet de Holy Words terug (of geeft een charge met Miracle Worker 235587). Holy Word-cdr +200%, kosten -70%, 20 sec. |
| 109186 | Surge of Light | S3, HERO1, W3, W4 | Talent, level 40. Heals en Smite: 8% kans. Volgende Flash Heal instant en 50% goedkoper. Stapelt tot 2. |
| 120517 | Halo | HERO1 | 1.5 sec cast, 1 min cd. Archon (TraitDefinition 139046, node 108724, subtree 19). |
| 63733 | Serendipity | niet op de kaart | Baseline (SpecializationSpells rij 2954, spec 257). Flash Heal -6 sec Serenity, Prayer of Healing -6 sec Sanctify, Smite en Holy Nova -4 sec Chastise. |
| 114255 | Surge of Light (buff) | S3, W3 ("lights up") | DB2 SpellActivationOverlay rij 1080: deze buff licht de knop met mask_0 2048 op. Dat is de mask van Flash Heal (SpellClassOptions). Plus een overlay op het scherm. |
| 1247178 | Spiritwell | niet op de kaart | Archon, keuzeknoop 109775 tegen Realized Potential (1272326). "Surge of Light can now be consumed by Prayer of Healing in addition to Flash Heal." |
| 1248423 | Guiding Light | HERO2 ("a second charge") | Oracle (subtree 20, node 94683, geen keuzeknoop). PoM +1 charge. |
| 1246517 | Ultimate Serenity | TERMS ("A talent can replace") | TraitDefinition 108750: OverridesSpellID 34861, dus vervangt Sanctify. |
| 1262755 / 1262758 / 1262760 | Benediction | S2 | Apex-knoop 110409. Rang 1 op level 81 (PoM-proc), rang 2-3 op level 84 (+6% healing), rang 4 op level 90 (Serenity maakt de volgende Flash Heal 100% Benediction). DB2 TraitCond 49330/49329/49328. |
| 1262766 | Benediction (buff) | S2 ("you can hold 2") | 30 sec, CumulativeAura 2 (SpellAuraOptions). Eigen overlay (SpellActivationOverlay rij 4955). |
| 440681 | Waste No Time | niet op de kaart | PoM -1.5 sec. |

## Per sleutel

Hoe de quiz werkt (GEMETEN, code `ns.GetPlayCardQuiz`, regels 585-698):
- Het antwoord is `quizAnswer[stap]`. Is die er niet, dan is het de laatste {SPELL} in de zin.
- Op max level met je eigen spec: kent je personage het antwoord niet, dan valt de stap weg.
- Staat het antwoord meer dan 1 keer in de stap? Dan neemt de code de laatste id die maar 1 keer voorkomt.
- De clientnaam van het antwoord wordt ook als gewoon woord weggelaten.
- Foute keuzes komen alleen uit andere stappen. Alleen S1-S4 en AOE worden gevraagd.

### IDEA — OK
"Heal with your Holy Words. {SPELL:2061} and {SPELL:585} make them come back sooner, and so does {SPELL:596} if you have it."
- Klopt het? Ja. Serendipity (baseline): Flash Heal → Serenity, Prayer of Healing → Sanctify, Smite → Chastise (GEMETEN, tooltip 63733 en SpecializationSpells).
- Is het nog het advies? Ja. Icy Veins: Holy Words zijn "rotational spells" (GEMETEN, 30 nov).
- Niet in de quiz.

### EASY — OK
"1. {SPELL:33076} every time it is ready, even when everyone is full … 2. Someone low? {SPELL:2050} … Not ready? {SPELL:2061} … 3. Nobody needs healing? {SPELL:88625}, {SPELL:14914} and {SPELL:585} on the enemy."
- Klopt het? Ja. Zelfde feiten als S1, S2 en S4 hieronder (GEMETEN).
- Is het nog het advies? Ja. Method: PoM "even if everyone is at full health" (GEMETEN, 10 dec).
- Niet in de quiz.

### S1 — OK
"{SPELL:33076} every time it is ready, even when everyone is full: it heals them when they get hit."
- Klopt het? Ja. PoM heelt pas als het doel schade krijgt en blijft 30 sec staan (GEMETEN, tooltip).
- Is het nog het advies? Ja. Icy Veins: "on cooldown" (wel liefst op een gewonde speler). Method: ook als iedereen vol is. Wowhead: "on cooldown" (GEMETEN).
- quizAnswer: geen override. Er staat één {SPELL}, dus de quiz vraagt 33076 (AFGELEID uit de code). PoM is baseline voor 257 (GEMETEN), dus valt nooit weg.

### S2 — OK
"{SPELL:2050} on a friend who is low. Don't save it: it comes back fast. At level 90 (top rank of Benediction) your next {SPELL:2061} then turns into Benediction: cast it soon, you can hold 2."
- Klopt het?
  - Serenity 1 min cd, Flash Heal haalt er 6 sec af (GEMETEN, tooltip).
  - Rang 4 van Benediction komt op level 90 (GEMETEN, TraitCond 49328). Dan maakt Serenity de volgende Flash Heal 100% Benediction (GEMETEN, tooltip 1262760).
  - De buff stapelt tot 2 (GEMETEN, CumulativeAura 2).
- Is het nog het advies? Ja. Icy Veins: Benediction voorrang geven. Method: snel gebruiken. Wowhead: "not overcap ... (2)" (GEMETEN).
- quizAnswer: `[2] = 2050` staat 1 keer in S2. "Holy Word: Serenity" staat niet als gewoon woord in S2. Werkt (AFGELEID uit de code).

### S3 — OK (tekst). Quiz: zie hieronder
"{SPELL:2061} on someone hurt, best when it lights up (needs the {SPELL:109186} talent): then it is instant and cheaper."
- Klopt het? Ja.
  - Surge of Light: volgende Flash Heal instant en 50% goedkoper (GEMETEN, tooltip 109186).
  - "Lights up": de buff 114255 licht Flash Heal op (GEMETEN, SpellActivationOverlay rij 1080 + SpellClassOptions mask 2048; positieve controle: de rij is gevonden).
- Is het nog het advies? Ja, als beginnersregel. Icy Veins raid is strenger: Flash Heal alleen bij gevaar voor de dood (GEMETEN). In M+ staat Flash Heal met Surge hoog (punt 10) (GEMETEN).
- **quizAnswer: hier zit een probleem.** Geen override, dus de quiz vraagt de laatste {SPELL}: 109186 Surge of Light, een passief talent. Niet Flash Heal. Op max level zonder Surge of Light valt S3 weg (AFGELEID uit de code).
  Voorstel: `[3] = 2061`. Staat 1 keer in S3; "Flash Heal" staat niet als gewoon woord in S3.

### S4 — OK
"Nobody needs healing? {SPELL:88625}, {SPELL:14914} and {SPELL:585} on the enemy."
- Klopt het? Ja. Alle drie doen schade (GEMETEN, tooltips). Chastise en Holy Fire zijn talenten (GEMETEN).
- Is het nog het advies? Ja. Icy Veins (M+) en Method: Chastise, dan Holy Fire, dan Smite (GEMETEN). Raid-tekst van Icy Veins noemt alleen Smite en Holy Nova (GEMETEN); geen fout.
- quizAnswer: geen override. De quiz vraagt 585 Smite (AFGELEID uit de code). Of Smite in SpecializationSpells staat: niet gevonden; dat het baseline is, is NIET GEMETEN.

### AOE — OK
"Group hurt: {SPELL:596} and {SPELL:34861}, if you have them. Everyone low: {SPELL:64843}, or {SPELL:200183} for more Holy Words."
- Klopt het? Ja. Prayer of Healing 5 doelen, Sanctify tot 5 doelen, Divine Hymn de hele groep, Apotheosis zet de Holy Words terug (GEMETEN, tooltips).
- Is het nog het advies? Ja (GEMETEN, alle drie de gidsen).
- quizAnswer: `AOE = 64843` staat 1 keer in AOE. "Divine Hymn" staat niet als gewoon woord. Werkt (AFGELEID). Divine Hymn is een talent: zonder dat talent valt AOE op max level weg (AFGELEID).

### MISTAKE — OK
"{SPELL:2061} while {SPELL:2050} is ready: it costs more Mana and heals less."
- Klopt het? Ja. Flash Heal 10% mana en 682% SP; Serenity 2.375% mana en 2144.93% SP (GEMETEN, tooltips).
- Is het nog het advies? Ja. Icy Veins noemt precies dit "this mistake" (GEMETEN, 30 nov).

### HERO1 — TWIJFEL
"Archon: {SPELL:120517} about once a minute, just before {SPELL:200183} or {SPELL:64843}. {SPELL:109186} lit up? Spend it on {SPELL:596}, not on {SPELL:2061}."
- Klopt het?
  - Halo: 1 min cd, Archon-talent (GEMETEN).
  - Surge of Light op Prayer of Healing kan alleen met Spiritwell (GEMETEN, tooltip 1247178). Spiritwell is een keuzeknoop tegen Realized Potential (GEMETEN, DB2). De kaart zegt dat niet.
- Is het nog het advies? Ja, voor Archon met Spiritwell. Icy Veins, Method en Wowhead zeggen het alle drie (GEMETEN). Icy Veins: Halo samen met Apotheosis en Divine Hymn (GEMETEN).
- Voorstel (Engels): "Archon: {SPELL:120517} about once a minute, just before {SPELL:200183} or {SPELL:64843}. With {SPELL:1247178}: spend a lit-up {SPELL:109186} on {SPELL:596}, not on {SPELL:2061}."

### HERO2 — OK
"Oracle: {SPELL:33076} gets a second charge. Cast it on hurt friends as often as you can."
- Klopt het? Ja. Guiding Light (Oracle): PoM +1 charge (GEMETEN, tooltip 1248423). Het is geen keuzeknoop (GEMETEN, DB2). Op welk level je hem krijgt: NIET GEMETEN.
- Is het nog het advies? Ja. Method: nooit op 2 charges blijven zitten. Icy Veins: op gewonde spelers waar het kan (GEMETEN).

### W1 — OK
"{SPELL:33076} waits on a friend and heals them the moment they get hit, then jumps to another friend. Because it waits, casting it early is almost never wasted."
- Klopt het? Ja. Wacht op schade, springt tot 4 keer, 30 sec per sprong (GEMETEN, tooltip). "Almost never wasted" klopt: alleen als 30 sec niemand geraakt wordt (AFGELEID).

### W2 — OK
"{SPELL:2050} is one of your biggest heals and costs less Mana than {SPELL:2061}. Every {SPELL:2061} you cast takes a few seconds off its cooldown, so it really comes back fast."
- Klopt het? Ja. 2144.93% SP tegen 682% SP; 2.375% tegen 10% mana; 6 sec per Flash Heal (GEMETEN, tooltips 2050 en 63733).

### W3 — OK
"With the {SPELL:109186} talent, your heals and {SPELL:585} sometimes light it up: then {SPELL:2061} is instant and much cheaper. Every {SPELL:2061} also brings {SPELL:2050} back sooner."
- Klopt het? Ja. 8% kans bij heals en Smite; instant en 50% goedkoper; oplichten (GEMETEN, tooltip 109186 en SpellActivationOverlay). Flash Heal → Serenity (GEMETEN).

### W4 — OK
"When nobody needs healing, hitting still helps: {SPELL:585} brings {SPELL:88625} back sooner and can light up {SPELL:109186} (if you took that talent). {SPELL:88625} also stops the enemy for a moment."
- Klopt het? Ja. Smite -4 sec Chastise (GEMETEN, Serendipity). Smite kan Surge of Light geven (GEMETEN). Chastise: 4 sec incapacitate (GEMETEN, tooltip 88625).

### WAOE — OK
"{SPELL:596}, if you have it, heals five friends at once and brings a Holy Word back sooner. {SPELL:64843} heals everyone near you and makes all healing on them stronger; {SPELL:200183} makes your Holy Words ready again right away."
- Klopt het? Ja. Prayer of Healing: doel + 4 = 5, -6 sec Sanctify (GEMETEN). Divine Hymn: iedereen binnen 40 yd, +4% healing taken per heal, stapelt (GEMETEN). Apotheosis zet de Holy Words terug (GEMETEN).

### TERMS — OK
"Holy Words are three strong spells with a long cooldown: {SPELL:2050} for one friend, {SPELL:34861} for a group, {SPELL:88625} for an enemy. Each comes back sooner when you cast its partner: {SPELL:2061}, {SPELL:596} (if you have it) and {SPELL:585}. A talent can replace {SPELL:34861}; then {SPELL:596} feeds {SPELL:2050}."
- Klopt het? Ja.
  - Alle drie 1 min cd (GEMETEN). De partners kloppen met Serendipity (GEMETEN).
  - Ultimate Serenity vervangt Sanctify (GEMETEN, TraitDefinition 108750). Dan haalt Prayer of Healing tijd van Serenity af (GEMETEN, tooltip 2050).
- Klein punt: "long cooldown" hier en "comes back fast" in S2. Allebei waar: 1 min basis, maar elke partner-cast haalt er tijd af (AFGELEID). Geen fout.
