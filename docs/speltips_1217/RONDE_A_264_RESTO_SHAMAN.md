# Ronde A — speelkaart 264 Restoration Shaman (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb de oude WHY-verslagen onder `docs/` bewust NIET gelezen. Mijn opdracht zegt: niets onder `docs/` lezen, behalve het
Shadow Priest-verslag (alleen voor de vorm). Ronde B kan de oude verslagen naast dit verslag leggen.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

## Uitslag

- **16 sleutels nagekeken: 12 OK, 2 FOUT, 2 TWIJFEL.**
- **FOUT:**
  - **S1 (alleen de quiz).** De tekst klopt. Maar de quiz vraagt nu {SPELL:61295} (Riptide), want dat is de laatste
    {SPELL} in S1. S2 vraagt ook Riptide. Dus twee keer dezelfde vraag, en S1 gaat over {SPELL:5394}. AFGELEID uit de code.
  - **W2 (alleen de vorm).** "Tidal Waves" staat er als gewoon woord. Het is een talent met een eigen id: 51564
    (GEMETEN, DB2 SpellName 71423). De inhoud klopt wel (20% sneller, 2 stacks, GEMETEN in de tooltip).
- **TWIJFEL:**
  - **W1 (woorden).** "that lasts a minute and can stack twice" leest alsof de totem een minuut blijft staan. Maar de
    totem zelf blijft 15 sec. Wat een minuut blijft, is de upgrade (buff 1267089, "1 minute remaining"). GEMETEN.
  - **AOE (klein).** De gidsen zijn het niet eens over de grote cooldown voor Totemic. Icy Veins (30 nov): {SPELL:108280}
    is voor Totemic, {SPELL:114052} voor Farseer. Wowhead (13 okt) toont de Ascendance-reeks voor beide. Method (10 dec)
    noemt beide. De kaart zegt "{SPELL:114052} (or {SPELL:108280} ...)". Dat dekt beide, dus niet fout.
- **OK:** IDEA, EASY, S2, S3, S4, MISTAKE, HERO1, HERO2, W3, W4, WAOE en TERMS.
- **Alle getallen van de kaart kloppen** (allemaal GEMETEN):
  - 25% bij {SPELL:73685} (tooltip).
  - "up to 6 allies" bij {SPELL:73920} (tooltip).
  - "a minute" voor de upgrade (tooltip 1267089).
  - "stack twice" (Icy Veins en Wowhead).
  - "level 90" voor de bovenste rang van {SPELL:1267016} (DB2 TraitCond).
- **Voorstel W2 (enUS):**
  `{SPELL:61295} heals at once and then keeps healing for a while; many of your talents work better the more allies have it, so give it to someone new. With the {SPELL:51564} talent, each cast also speeds up your next {SPELL:77472} or {SPELL:1064}, and with the {SPELL:1267016} talent it can light that totem up.`
  Alleen "Tidal Waves" wordt {SPELL:51564}. W-sleutels tellen niet mee voor de quiz-keuzes (AFGELEID uit de code: de
  keuzes komen alleen uit S1-S4 en AOE).
- **Voorstel W1 (enUS):**
  `{SPELL:5394} is a totem that keeps healing hurt allies while you do other things. A charge that sits full is healing you never get back. With the {SPELL:1267016} talent, {SPELL:61295} can upgrade your next one into a much stronger version; you can keep that upgrade for a minute, and save up two.`
- **Voorstel AOE (mag, hoeft niet; ronde B kiest):**
  `{SPELL:73920} goes down whenever it is ready, under the group. Group hurt: {SPELL:1064} on top. Big hit coming: {SPELL:108280} (Totemic) or {SPELL:114052} (Farseer). Someone about to die: {SPELL:98008}.`
  Dit volgt Icy Veins. De quiz blijft {SPELL:98008} vragen (laatste id, 1 keer).
- **quizAnswer:** de kaart heeft er nu geen. Voorstel: `quizAnswer = { [1] = 5394 },`
  - `[1] = 5394`: staat 1 keer in S1. In orde. AFGELEID uit de code.
  - S2 vraagt dan 61295 (Riptide), S3 1064 (Chain Heal), S4 188196 (Lightning Bolt), AOE 98008 (Spirit Link Totem).
    Elk staat 1 keer in zijn stap. AFGELEID uit de code.
  - Na de fix vraagt de quiz 5 verschillende spells (AFGELEID).
- **Bronregel van de kaart:** die is verouderd (nu "Icy Veins 10 Aug · Method 11 Aug · Wowhead 5 Sep 2026").
  Voorstel: `source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` eruit).
- **Notities voor ronde B (geen fout op de kaart):**
  - "Stormstream Totem" staat als gewoon woord in S1, HERO1 en HERO2. In enUS is dat de clientnaam (GEMETEN). Alle
    ids 1267016, 1267068, 1267089, 1267093 en 1267120 heten in DB2 "Stormstream Totem", in elke taal die ik zag
    (deDE, enUS, esES, esMX, frFR, itIT, ptBR, ruRU; GEMETEN, DB2 SpellName 71423).
    - In HERO1 en HERO2 kan {SPELL:1267068} (de totem-knop) in de plaats. HERO-sleutels tellen niet mee voor de quiz
      (AFGELEID uit de code).
    - In S1 liever NIET: dan staan in de quiz twee keuzes met dezelfde naam (1267016 en 1267068). AFGELEID uit de code.
      In S1 kan "turn it into Stormstream Totem" ook "upgrade it" worden, zonder naam.
    - Of de andere talen hier de clientnaam gebruiken, heb ik NIET GEMETEN. Ik heb alleen enUS gelezen.
  - Of de andere talen in W2 ook "Tidal Waves" als gewoon woord hebben, heb ik NIET GEMETEN. Waarschijnlijk wel
    (AFGELEID). De bouwchat moet dat nakijken. Clientnamen 51564: deDE "Flutwellen", frFR "Raz-de-marée", esES/esMX
    "Maremotos", itIT "Onde di Marea", ptBR "Mar Revolto", ruRU "Приливные волны" (GEMETEN).
  - "Lights up" (HERO1, HERO2, W2): DB2 SpellActivationOverlay 71423, rij 4973, hoort bij buff 1267089. Dus de knop
    licht op zolang die buff er is. GEMETEN. Dat {SPELL:378081} / {SPELL:443454} precies die buff geeft, is AFGELEID
    (tooltip 1267120: "grants a use of Stormstream Totem").
  - Spirit Link Totem: Icy Veins zegt "15% damage reduction", de tooltip zegt 10% (Method ook 10%). De kaart noemt geen
    getal, dus geen fout.
  - S1 "the two talents that give it a second charge": GEMETEN. {SPELL:5394} nog een keer nemen geeft "1 additional
    charge", en 108283 Echo of the Elements geeft "2 charges". Of die twee samen 3 charges geven, heb ik NIET GEMETEN.
  - Wowhead zet bij Totemic {SPELL:73685} niet in de lijst. Icy Veins en Method wel. De kaart zegt "on cooldown if you
    have it". {SPELL:73685} is geen talent (tooltip: "Requires level 15"). Dus "if you have it" geldt alleen onder level
    15. Niet fout.
  - W2 "many of your talents work better the more allies have it": het advies (Riptide op iemand zonder) staat bij
    Wowhead en Method. De reden zelf heb ik NIET GEMETEN in de gidsen.
- **Wat niet op de kaart staat (geen fout):**
  - Downpour vóór Surging Totem afloopt (Method, Wowhead).
  - Stormstream-procs als eerste gebruiken (Wowhead nr. 1 in beide lijsten, Icy Veins nr. 1).
  - Earth Shield, en Wind Shear om te onderbreken.
  - Dat is goed voor een beginnerskaart.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Resto Shaman rotation — https://www.icy-veins.com/wow/restoration-shaman-pve-healing-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | Totemic is "best choice" voor Raid en Mythic+. Lijst: 1. HST/Stormstream "whenever you hit maximum charges" of in Ascendance; 2. Unleash Life + Ancestral Swiftness; 3. Unleash Life; 4. "Cast Nature's Swiftness on cooldown for Stormstream Totem procs and use it on Chain Heal preferably"; 5. Healing Rain "if multiple allies will be standing within it for most of its duration"; 6. Surging Totem; 7. "Cast Riptide on cooldown"; 8-10. Chain Heal / Healing Wave; 11. "DPS if no one is in danger". Stormstream: "can be cast without using regular HST charges once you fully unlock the talent", "stays active for up to 60 seconds and stacks twice". HTT "meant to be used by Totemic", Ascendance "meant to be used by Farseer". Spirit Link "15% damage reduction". "Lightning Bolt is cost-free ... while your Mana bar fills up". |
| Method, Playstyle — https://www.method.gg/guides/restoration-shaman/playstyle-and-rotation | "Patch 12.1.7", "Last Updated: 10th Dec, 2026" | Totemic: Surging Totem actief, HST on cooldown, Downpour, "Use Riptide. Prioritize targets that don't already have it.", Unleash Life on cooldown, dan Healing Wave of Chain Heal. Farseer: "Riptide on cooldown (important to not overcap this ability)". DPS: Lava Burst, Flame Shock, Lava Burst on cd, dan Lightning Bolt. Grote cooldowns: HTT, Ascendance, Spirit Link; "Spirit Link Totem if you are about to die". Spirit Link 10%. Noemt Stormstream Totem niet. |
| Wowhead, Resto Shaman rotation — https://www.wowhead.com/guide/classes/shaman/restoration/rotation-cooldowns-pve-healer | "By Harreks Updated: 2026/10/13" (Season 2) | "always aim to put Riptide on people that don't already have it". Healing Wave "very cheap", Chain Heal "considerably stronger but costs significantly more mana". Farseer-lijst: Stormstream-procs, Riptide, Ancestral Swiftness, Unleash Life, Healing Rain, HST, CH/HW. Totemic-lijst: Stormstream-procs, Riptide, Nature's Swiftness, Surging Totem, HST, CH/HW. Stormstream: "One of your biggest sources of healing"; procs vooral van Ancestral/Nature's Swiftness; "the buff ... lasts 60 seconds"; "the maximum amount of stacks you can have is two". Ascendance-reeks voor beide bomen. |
| Tooltips nether.wowhead.com (`/tooltip/spell/<id>`) en de tooltip-cache (`gamedata_cache\tooltip\retail`) | opgehaald 14 dec 2026 | Cooldowns, mana, charges, wat elk talent doet (zie Spell-ids). |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpellActivationOverlay) | build 12.1.7.71423 | Clientnamen in 8 talen, welke spell oplicht (rij 4973). |
| DB2 build 12.1.7.71087 / 71138 (wago-cache: TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeXTraitCond, TraitCond) | builds 12.1.7.71087 en 71138 | Stormstream-knoop 110403: rang 1 op level 81, tot rang 3 op level 84, rang 4 op level 90. Rang 4 = 1267120 (Swiftness geeft een Stormstream, kost geen HST-charge). |
| `Locales/enUS.lua` regels 2347-2362, `Modules/PlayCards.lua` regels 335-340 en `ns.GetPlayCardQuiz` (vanaf regel 594) | huidige werkmap | De kaartteksten, de kaartinstellingen en hoe de quiz zijn antwoord kiest. |

## Spell-ids

Alle namen hieronder zijn GEMETEN in DB2 SpellName 12.1.7.71423 (enUS). "Tooltip" = nether.wowhead.com of de retail-cache, 14 dec 2026.

| id | Clientnaam | Op de kaart in | Wat ik verder mat |
|---|---|---|---|
| 5394 | Healing Stream Totem | EASY, S1, MISTAKE, W1, TERMS (2 keer) | Tooltip: talent, 5% basis-mana, 30 sec cd, totem van 15 sec, heelt elke 2 sec. "If you already know Healing Stream Totem, instead gain 1 additional charge". |
| 61295 | Riptide | IDEA, EASY, S1, S2, MISTAKE, W1, W2, W3, TERMS | Tooltip: 6 sec cd, 2 charges met 108283. |
| 77472 | Healing Wave | EASY, S3, W2, W3 | Tooltip: 2.38% basis-mana. |
| 1064 | Chain Heal | EASY, S3, AOE, W2, W3, WAOE | Tooltip: 15% basis-mana, 2 sec cast, "heal the 3 most injured nearby allies", -30% per sprong. |
| 470411 | Flame Shock | EASY, S4, W4 | Tooltip: 0.3% basis-mana, 6 sec cd, level 3, geen talent. |
| 51505 | Lava Burst | EASY, S4, W4 | Tooltip: talent, 0.5% basis-mana, 8 sec cd, "will always critically strike if the target is affected by Flame Shock". |
| 188196 | Lightning Bolt | EASY, S4 | Tooltip: 0.2% basis-mana, 2.5 sec cast. |
| 1267016 | Stormstream Totem (talent) | S1, HERO1, HERO2, W1, W2, TERMS | Tooltip: "Riptide has a 6% chance to upgrade your next Healing Stream Totem to Stormstream Totem which heals for 10% more, heals 1 additional ally at 100% effectiveness, and heals 2 injured allies ... when used." Apex-knoop 110403. |
| 73685 | Unleash Life | S3, W3 | Tooltip: geen talent, "Requires level 15", 20 sec cd, +25% heling en -30% casttijd op de volgende Riptide, Chain Heal of Healing Wave. |
| 73920 | Healing Rain | AOE, HERO1, WAOE | Tooltip: talent, 4.32% basis-mana, 2 sec cast, 12 sec cd, "to up to 6 allies over 18 sec". |
| 114052 | Ascendance | AOE, HERO2 | Tooltip: talent, 3 min cd, 15 sec. |
| 108280 | Healing Tide Totem | AOE | Tooltip: talent, 3 min cd, 10 sec. |
| 98008 | Spirit Link Totem | AOE, WAOE | Tooltip: talent, 3 min cd, 6 sec, -10% schade binnen 10 yards, "the health of all affected players is redistributed evenly". |
| 444995 | Surging Totem | HERO1 | Tooltip: 25 sec cd, 25 sec, "maintains Healing Rain with 10% increased effectiveness ... Replaces Healing Rain." |
| 378081 | Nature's Swiftness | HERO1, HERO2, TERMS | Tooltip: talent, 1 min cd. |
| 443454 | Ancestral Swiftness | HERO2, TERMS | Tooltip: 30 sec cd. "If you know Nature's Swiftness, it is replaced by Ancestral Swiftness and causes Ancestral Swiftness to call an Ancestor to your side for 8 sec." |
| 51564 | Tidal Waves | W2 (als gewoon woord) | Tooltip: talent. "Casting Riptide grants 1 stack ... reduces the cast time of your next Healing Wave or Chain Heal by 20%. Can accumulate up to 2 stacks." |
| 108283 | Echo of the Elements | niet op de kaart | Tooltip: "Riptide, Healing Stream Totem, and Lava Burst now have 2 charges." |
| 1267068 | Stormstream Totem (de totem) | niet als token (S1, HERO1, HERO2 als gewoon woord) | Tooltip: instant, 30 sec cd, heelt meteen 2 gewonde bondgenoten en daarna elke 2 sec, 15 sec lang. |
| 1267089 | Stormstream Totem (de buff) | niet op de kaart | Tooltip: "Healing Stream Totem is upgraded to Stormstream Totem. 1 minute remaining". DB2 SpellActivationOverlay rij 4973. |
| 1267093 | Stormstream Totem (rang 2-3) | niet op de kaart | Tooltip: "Healing Stream and Stormstream Totem healing increased by 30%". |
| 1267120 | Stormstream Totem (rang 4) | niet op de kaart | Tooltip: "Casting [Ancestral / Nature's] Swiftness grants a use of Stormstream Totem and Stormstream Totem no longer consumes a charge of Healing Stream Totem when used." Level 90 (DB2 TraitCond 49308). |

## Per sleutel

### IDEA — OK
"Drop healing totems, keep {SPELL:61295} rolling, and heal one ally or the whole group at once."
- Klopt het? Ja. Alle drie de gidsen: HST/Surging Totem, Riptide on cooldown, Healing Wave voor één, Chain Heal voor
  meer. GEMETEN.

### EASY — OK
"1. Put down {SPELL:5394} whenever it is ready ... 2. Someone hurt? {SPELL:61295} on them, then {SPELL:77472}. Several people hurt? {SPELL:1064}. 3. Nobody needs healing? {SPELL:470411}, {SPELL:51505} (if you have that talent), then {SPELL:188196} on the enemy."
- Klopt het? Ja. Method: HST on cooldown, Riptide, dan Healing Wave of Chain Heal "depending on targets". Icy Veins:
  "DPS if no one is in danger". Lava Burst is een talent (tooltip). GEMETEN.
- Method opent de DPS met Lava Burst en dan Flame Shock. De kaart zet Flame Shock eerst. W4 legt uit waarom (Lava
  Burst crit altijd op een doel met Flame Shock, GEMETEN). Niet fout.

### S1 — FOUT (alleen de quiz)
"{SPELL:5394} whenever it is ready. With the two talents that give it a second charge, never let both sit full. With the {SPELL:1267016} talent, {SPELL:61295} can turn it into Stormstream Totem, one of your biggest heals: that lasts a minute, so use it within that time."
- Klopt het? Ja.
  - Icy Veins: HST "whenever you hit maximum charges". Method: "HST on cooldown". GEMETEN.
  - Tweede charge: HST nog eens nemen ("1 additional charge") en Echo of the Elements ("2 charges"). GEMETEN (tooltips).
  - Riptide maakt er Stormstream van: 6% kans (tooltip 1267016). GEMETEN.
  - "one of your biggest heals": Wowhead "One of your biggest sources of healing". GEMETEN.
  - "a minute": buff 1267089 "1 minute remaining". GEMETEN.
- Quiz: geen override. De quiz vraagt de laatste {SPELL}: 61295 (Riptide). Dat is ook het antwoord van S2. AFGELEID uit
  de code.
- Voorstel: `quizAnswer = { [1] = 5394 },` — 5394 staat 1 keer in S1. De tekst hoeft niet te veranderen.
- Notitie: Wowhead zegt dat de meeste Stormstream-procs uit Ancestral/Nature's Swiftness komen, niet uit Riptide
  ("somewhat rare"). Dat staat in HERO1, HERO2 en TERMS. Niet fout.

### S2 — OK
"{SPELL:61295} on cooldown, on someone who does not have it yet."
- Klopt het? Ja. Wowhead: "always aim to put Riptide on people that don't already have it". Method: "Prioritize targets
  that don't already have it." Icy Veins: "Cast Riptide on cooldown". GEMETEN.
- Quiz: vraagt 61295, staat 1 keer. In orde.

### S3 — OK
"{SPELL:73685} on cooldown if you have it, then {SPELL:77472} on one hurt ally, or {SPELL:1064} when several are hurt."
- Klopt het? Ja. Method: "Unleash Life on cooldown", dan Healing Wave of Chain Heal. Icy Veins: Unleash Life op plek 2-3.
  GEMETEN.
- Wowhead noemt Unleash Life niet in de Totemic-lijst, wel bij Farseer. Twee van de drie gidsen zeggen "on cooldown".
- Quiz: vraagt 1064, staat 1 keer. In orde.

### S4 — OK
"Nobody needs healing? {SPELL:470411}, {SPELL:51505} (if you have that talent), then {SPELL:188196}: they cost almost no mana."
- Klopt het? Ja. Mana: Flame Shock 0.3%, Lava Burst 0.5%, Lightning Bolt 0.2% van de basis-mana (tooltips). Icy Veins:
  "Lightning Bolt is cost-free". GEMETEN.
- Quiz: vraagt 188196, staat 1 keer. In orde.

### AOE — TWIJFEL (klein)
"{SPELL:73920} goes down whenever it is ready, under the group. Group hurt: {SPELL:1064} on top. Big hit coming: {SPELL:114052} (or {SPELL:108280}, if you picked that). Someone about to die: {SPELL:98008}."
- Klopt het?
  - Healing Rain: Wowhead (Farseer) "Maintain Healing Rain". Icy Veins: "if multiple allies will be standing within it
    for most of its duration". "under the group" zegt hetzelfde. GEMETEN.
  - Spirit Link: Method "Spirit Link Totem if you are about to die". GEMETEN.
  - Ascendance of HTT: Icy Veins zegt HTT voor Totemic, Ascendance voor Farseer. Wowhead toont Ascendance voor beide.
    De kaart noemt Ascendance eerst. Totemic is de aanrader (HERO1), en daar noemt Icy Veins HTT. Daarom TWIJFEL.
- Voorstel (mag): zie Uitslag.
- Quiz: vraagt 98008, staat 1 keer. In orde.

### MISTAKE — OK
"Letting {SPELL:61295} and {SPELL:5394} sit at full charges: that is free healing thrown away."
- Klopt het? Ja. Method (Farseer): Riptide "important to not overcap this ability". Icy Veins: HST "whenever you hit
  maximum charges". Beide hebben 2 charges met talenten (tooltips). GEMETEN.

### HERO1 — OK
"Totemic (best this season): {SPELL:444995} replaces {SPELL:73920}. Keep it down where the group stands. {SPELL:378081} (if you took it) on cooldown: at level 90, with the top rank of {SPELL:1267016}, it also lights up Stormstream Totem."
- Klopt het? Ja.
  - Totemic "best choice" voor Raid en Mythic+: Icy Veins. GEMETEN.
  - Surging Totem "Replaces Healing Rain" (tooltip). Method: "Keep Surging Totem active". GEMETEN.
  - Nature's Swiftness on cooldown: Icy Veins "Cast Nature's Swiftness on cooldown for Stormstream Totem procs". GEMETEN.
  - Level 90, bovenste rang: DB2 TraitCond 49308 (rang 4 op level 90); rang 4 = 1267120 (Swiftness geeft een
    Stormstream). GEMETEN.
  - Licht op: rij 4973 in SpellActivationOverlay (buff 1267089). GEMETEN. Dat Nature's Swiftness die buff geeft: AFGELEID.
- Notitie: "Stormstream Totem" als gewoon woord. Zie Uitslag.

### HERO2 — OK
"Farseer: {SPELL:443454} on cooldown: if you also took {SPELL:378081}, an Ancestor comes to heal with you. At level 90, with the top rank of {SPELL:1267016}, Stormstream Totem lights up too. Your big cooldown is {SPELL:114052}."
- Klopt het? Ja.
  - Ancestral Swiftness: Wowhead (Farseer) plek 3, Method Farseer ook. GEMETEN.
  - Ancestor: tooltip 443454 "If you know Nature's Swiftness ... call an Ancestor to your side for 8 sec". GEMETEN.
  - Level 90 en licht op: zie HERO1. GEMETEN (DB2), de koppeling AFGELEID.
  - Ascendance voor Farseer: Icy Veins "meant to be used by Farseer". GEMETEN.
- Notitie: "Stormstream Totem" als gewoon woord. Zie Uitslag.

### W1 — TWIJFEL (woorden)
"{SPELL:5394} is a totem that keeps healing hurt allies while you do other things. A charge that sits full is healing you never get back. With the {SPELL:1267016} talent, {SPELL:61295} can turn it into a much stronger version; that lasts a minute and can stack twice."
- Klopt het? De feiten wel. Totem heelt elke 2 sec, 15 sec lang (tooltip). Upgrade 1 minuut (tooltip 1267089), 2
  stacks (Icy Veins, Wowhead). GEMETEN.
- Maar "that lasts a minute" leest alsof de sterkere totem een minuut blijft staan. De totem 1267068 blijft 15 sec
  (tooltip). De minuut is de tijd dat je de upgrade mag bewaren. AFGELEID.
- Voorstel: zie Uitslag.

### W2 — FOUT (alleen de vorm)
"{SPELL:61295} heals at once and then keeps healing for a while; many of your talents work better the more allies have it, so give it to someone new. With the Tidal Waves talent, each cast also speeds up your next {SPELL:77472} or {SPELL:1064}, and with the {SPELL:1267016} talent it can light that totem up."
- Klopt het? De inhoud wel.
  - Tidal Waves: Riptide geeft 1 stack, -20% casttijd op Healing Wave of Chain Heal, tot 2 stacks (tooltip 51564).
    GEMETEN.
  - Riptide kan Stormstream maken: 6% (tooltip 1267016). GEMETEN.
  - "many of your talents work better the more allies have it": het advies staat in de gidsen, de reden heb ik NIET
    GEMETEN.
- De vorm niet: "Tidal Waves" is een gewoon woord. Het moet {SPELL:51564} worden, zodat elke taal de clientnaam krijgt.
- Voorstel: zie Uitslag.

### W3 — OK
"{SPELL:73685} heals and makes your next {SPELL:61295}, {SPELL:77472} or {SPELL:1064} heal 25% more and cast faster. {SPELL:77472} is cheap and strong on one person; {SPELL:1064} costs more mana but jumps to the most hurt allies nearby."
- Klopt het? Ja.
  - Unleash Life: +25% heling en -30% casttijd op de volgende Riptide, Chain Heal of Healing Wave (tooltip). GEMETEN.
  - Healing Wave 2.38% mana, Chain Heal 15% (tooltips). Wowhead: "very cheap" en "costs significantly more mana".
    GEMETEN.
  - Chain Heal: "the 3 most injured nearby allies" (tooltip). GEMETEN.

### W4 — OK
"{SPELL:51505} (an optional talent for Restoration) always crits on an enemy with {SPELL:470411} on it, so put that on first. These three cost almost no mana, so in quiet moments you help kill things while your mana fills up."
- Klopt het? Ja. Lava Burst is een talent en "will always critically strike if the target is affected by Flame Shock"
  (tooltip). Mana 0.2-0.5% (tooltips). Icy Veins: "while your Mana bar fills up". GEMETEN.

### WAOE — OK
"{SPELL:73920} heals up to 6 allies standing in it for a while, so drop it where the group stands, then {SPELL:1064} whoever is still low. {SPELL:98008} spreads health evenly over everyone near it and cuts the damage they take, so one almost-dead player is safe at once."
- Klopt het? Ja.
  - Healing Rain: "to up to 6 allies over 18 sec" (tooltip). GEMETEN.
  - Spirit Link: -10% schade, "Immediately and every 1 sec, the health of all affected players is redistributed
    evenly" (tooltip). GEMETEN.
  - Icy Veins zegt 15%, de tooltip en Method zeggen 10%. De kaart noemt geen getal. Niet fout.

### TERMS — OK
"{SPELL:1267016} is a stronger {SPELL:5394}. {SPELL:61295} sometimes turns your next one into it. It heals more allies and heals some of them right away. At level 90, the top rank of that talent also makes {SPELL:378081} (Farseer: {SPELL:443454}) always give you one, and then it no longer costs you a {SPELL:5394} charge."
- Klopt het? Ja.
  - Sterker: "heals for 10% more", met rang 2-3 nog +30% (tooltips 1267016, 1267093). GEMETEN.
  - Riptide soms: 6% (tooltip). GEMETEN.
  - Meer bondgenoten en meteen: "heals 1 additional ally" en "heals 2 injured allies ... when used" (tooltip). GEMETEN.
  - Level 90, bovenste rang: DB2 TraitCond 49308. Swiftness geeft een Stormstream en kost geen HST-charge (tooltip
    1267120). GEMETEN.
