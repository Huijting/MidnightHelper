# Ronde A — speelkaart 268 Brewmaster Monk (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb de oude WHY-verslagen onder `docs/` bewust NIET gelezen. Alleen het Affliction-verslag heb ik gelezen, voor de vorm.
Ronde B kan de oude verslagen naast dit verslag leggen.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

Korte woorden: KS = Keg Smash, TP = Tiger Palm, BoK = Blackout Kick, BoF = Breath of Fire, EK = Exploding Keg,
PB = Purifying Brew, CB = Celestial Brew, CI = Celestial Infusion, SCK = Spinning Crane Kick, PtA = Press the Advantage,
SP = Shado-Pan (hero), MoH = Master of Harmony (hero), IV = Icy Veins.

## Uitslag

- **15 sleutels nagekeken: 14 OK, 0 FOUT, 1 TWIJFEL.** Plus 1 zwakke quizvraag (AOE) en 1 quiznotitie (S2).
- **Patch 12.1.7 veranderde niets aan Brewmaster.** Method (10 dec 2026, 12.1.7): "With Patch 12.1.7, Brewmaster
  didn't receive any changes." GEMETEN. Alle 12 spell-ids van de kaart bestaan in DB2 build 12.1.7.71423 met de goede
  naam. GEMETEN.
- **TWIJFEL:**
  - **AOE:** "Energy left over after that can go into {SPELL:322729}". De gidsen zeggen niet hetzelfde:
    - IV Easy Mode (30 nov 2026, 12.1.7): "Spinning Crane Kick is only used as a gathering tool and will not be used
      even in AoE combat." En: "If fighting multiple targets, you will still use Tiger Palm instead of Spinning Crane
      Kick." GEMETEN.
    - IV rotatie (kopie 12 okt, 12.1.5): "you will only use the ability occasionally when gathering enemies in AoE
      rather than rotationally." GEMETEN.
    - Wowhead (13 okt 2026), MoH-AoE: "will rarely, if ever, cast Spinning Crane Kick." GEMETEN.
    - Wowhead (13 okt 2026), SP-AoE: "Use Spinning Crane Kick when there are no other abilities to press and Blackout
      Combo is not active." GEMETEN. Dat past wél bij de kaart.
    - Method playstyle (14 okt 2026, 12.1.5): de AoE/M+-lijst eindigt op Spinning Crane Kick. GEMETEN. Ook dat past.
    - Dus: 2 van de 3 gidsen (de nieuwste, IV 30 nov, voorop) zeggen "TP, ook in AoE; SCK alleen bij het verzamelen".
      De kaart zegt "over na TP: SCK". Fout is het niet voor een SP-speler. Maar de quiz vraagt juist deze knop (zie
      quiz hieronder).
- **OK:** IDEA, S1, S2, S3, S4, MISTAKE, HERO1, HERO2, W1, W2, W3, W4, WAOE en TERMS.
- **Voorstellen (enUS), alleen als ronde B het bevestigt:**
  - **Altijd (ook zonder tekstwijziging):** `quizAnswer.AOE = 325153` (Exploding Keg). Zie de quiz hieronder.
  - **AOE-tekst, als ronde B IV zwaarder weegt:**
    `Same buttons: {SPELL:121253} and {SPELL:325153} already hit the whole group, {SPELL:115181} only the enemies in front of you. Keep using {SPELL:100780} after {SPELL:205523}, also in a pack; {SPELL:322729} only while you gather enemies.`
    Dan zegt AOE hetzelfde als WAOE ("while you gather a pack"). 325153 staat in deze tekst 1 keer. De laatste {SPELL}
    is nog steeds 322729, dus de override `AOE = 325153` blijft nodig.
  - **Klein, mag ook blijven (W4):** "makes them miss their melee attacks" → `makes their melee attacks do no damage for a moment`.
    De tooltip zegt "deal 100% reduced damage", geen missers. Voor de speler is het effect gelijk (AFGELEID).
- **quizAnswer:**
  - S1 heeft geen override. De quiz vraagt de laatste {SPELL}: 119582 (PB). Staat 1 keer in S1. In orde (GEMETEN in
    de tekst, regel uit de code AFGELEID).
  - `[2] = 322507` (CB): staat 1 keer in S2. In orde.
  - `[3] = 121253` (KS): staat 1 keer in S3. In orde.
  - `[4] = 132578` (Niuzao): staat 1 keer in S4. In orde.
  - **AOE heeft geen override. De quiz vraagt dan 322729 (SCK), de laatste {SPELL} in AOE.** Staat 1 keer, dus
    technisch in orde. Maar het is een zwakke vraag: het punt van de stap is "same buttons, KS en EK raken de hele groep".
    En SCK is precies de knop waar de gidsen het over oneens zijn (zie TWIJFEL). De quiz leert dan "in AoE druk je
    SCK". **Voorstel: `AOE = 325153` (EK).** EK staat 1 keer in AOE (GEMETEN in de tekst). EK is nergens anders het
    quiz-antwoord. Alle drie gidsen gebruiken EK in AoE (GEMETEN). Alternatief: `AOE = 121253`, maar KS is al het
    antwoord van S3.
  - Na het voorstel vraagt de quiz 5 verschillende spells: PB, CB, KS, Niuzao, EK (AFGELEID).
  - **Notitie S2 (geen fout):** CB en CI zijn één keuzeplek ("its alternate choice of Celestial Infusion", Wowhead
    13 okt, GEMETEN). Wowhead raadt CI aan voor de meeste spelers ("most players will have a better Brewmaster experience
    by defaulting to Celestial Infusion", GEMETEN). IV Easy Mode noemt alleen CI (GEMETEN). Een speler met CI kent
    322507 waarschijnlijk niet. Dan valt S2 op max level weg als vraag (AFGELEID uit skipUnknown in
    `ns.GetPlayCardQuiz`; of `ns.PlayCardKnowsSpell(322507)` waar is bij CI: NIET GEMETEN). Ik stel hier niets voor:
    de tekst "a shield that eats the damage" past beter bij CB, en tegen grote klappen is CB de betere keus (Wowhead).
    Ronde B kan kiezen of `[2] = 1241059` beter is.
- **Bronregel van de kaart:** nu "Icy Veins 12 Oct · Method 14 Oct · Wowhead 13 Oct 2026".
  Voorstel: `source = "Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026"`.
  - Method 10 dec = de hoofdgids voor 12.1.7 (GEMETEN). De playstyle-pagina zelf staat nog op 14 okt (GEMETEN).
  - IV 30 nov = "30 Nov. 2026 (rotation page): Reviewed for Patch 12.1.7." (changelog van de IV-hoofdgids, GEMETEN).
    De kopie van de rotatiepagina die ik las, had nog de kop van 12 okt. Wat er op 30 nov in die pagina veranderde:
    NIET GEMETEN. "Reviewed" wijst op weinig of niets (AFGELEID).
  - Wowhead: geen nieuwere datum gezien dan 13 okt. Een lege zoektocht bewijst niets.
  - Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` eruit).
- **Notities voor ronde B (geen fout op de kaart):**
  - W2 "so it has to be there before the hit lands": voor het directe deel van een klap klopt dat. Maar Wowhead (13 okt)
    zegt dat CB/CI ook de Stagger-schade opvangen: "they will also absorb the damage you would take from your Stagger
    DoT". CB na een klap helpt dus nog een beetje. Ik vind de zin goed genoeg voor een speler. Ronde B mag kijken.
  - Method (14 okt) noemt CB "A 1 minute cooldown". De tooltip zegt 1.5 min (GEMETEN, nether.wowhead.com 14 dec).
    Patch 12.1 maakte de cooldown 100% langer (Method 10 dec, GEMETEN). Staat niet op de kaart, dus geen actie.
  - HERO1 "(the guides' standard dungeon pick)": IV rotatie (12 okt) zet SP op "best choice" bij Standard Mythic+ en
    MoH bij High Key (GEMETEN; de opmaak van de kiezer was wat rommelig). IV Easy Mode (30 nov): SP voor beginners in
    AoE (GEMETEN). Method en Wowhead: hero-keus voor dungeons NIET GEMETEN. Ik houd het op OK.
  - NIET GEMETEN: de live IV-rotatiepagina zelf (403; alleen een Exa-kopie), het patchlabel op de Wowhead-pagina, hoe
    lang Potential Energy blijft, of CI de spell CB vervangt voor `IsPlayerSpell`, en de Method talents-pagina.
- **Wat niet op de kaart staat (alleen ter info, geen voorstel):** Touch of Death (bovenaan elke Wowhead-lijst), Chi
  Burst (Method), en Empty Barrel van het apex-talent Bring Me Another ("Aim to use these triggers of Empty Barrel as
  soon as you can!", IV Easy Mode 30 nov). Allemaal GEMETEN in de gidsen.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Method hoofdgids, https://www.method.gg/guides/brewmaster-monk (via Exa-zoekresultaat) | 10 dec 2026, "Patch 12.1.7" | 12.1.7 geen Brewmaster-wijzigingen; lijst van 12.1-wijzigingen (CB/CI absorb +150%, cooldown +100%) |
| Method playstyle, https://www.method.gg/guides/brewmaster-monk/playstyle-and-rotation (via Exa) | 14 okt 2026, "Patch 12.1.5" | ST- en AoE-lijsten, SP-lijst tijdens Niuzao, MoH-opener, Stagger 1-29 / 30-59 / 60+ %, PB 2 charges 50% |
| IV rotatie, https://www.icy-veins.com/wow/brewmaster-monk-pve-tank-rotation-cooldowns-abilities (via Exa) | kopie met kop 12 okt 2026 (12.1.5); volgens changelog "Reviewed for Patch 12.1.7" op 30 nov 2026 | hero-kiezer, KS "absolutely imperative", PB-regels, SCK alleen bij verzamelen, EK reset KS, MoH 2 charges CB/CI (Endless Draught) |
| IV hoofdgids + IV changelog (via Exa-zoekresultaat) | 30 nov 2026, 12.1.7 | changelog-regels: rotatie- en M+-pagina "Reviewed for Patch 12.1.7" |
| IV Easy Mode, https://www.icy-veins.com/wow/brewmaster-monk-pve-tank-easy-mode (via Exa-zoekresultaat) | 30 nov 2026, 12.1.7 | "SCK ... will not be used even in AoE combat"; TP ook bij meer doelen; Blackout Combo is een keuzeplek met PtA; Bring Me Another |
| Wowhead rotatie, https://www.wowhead.com/guide/classes/monk/brewmaster/rotation-cooldowns-pve-tank (via Exa) | "Updated: 2026/10/13" (patch op de pagina NIET GEMETEN) | SP- en MoH-lijsten ST en AoE, Stagger-uitleg (groen/geel/rood), PB-regels, CB 8 s / CI 16 s, CI "alternate choice", CB/CI vangen ook Stagger-schade |
| DB2 SpellName en Spell (wago, via `tools/gamedata.py`) | build 12.1.7.71423, 14 dec 2026 | alle 12 ids bestaan; Harmonic Surge 1270958 ruwe tekst met CB/CI |
| Tooltips nether.wowhead.com (via `tools/gamedata.py spell`) | 14 dec 2026 | kosten, cooldowns en effecten per spell, zie hieronder |

Ik heb `tools/gamedata.py` direct aangeroepen, niet via `_probe.py`, zoals de opdracht vroeg.

## Spell-ids

Alle namen GEMETEN in DB2 SpellName, build 12.1.7.71423. Alle tooltip-feiten GEMETEN op nether.wowhead.com, 14 dec 2026.

| id | Clientnaam | Op de kaart in | Wat ik verder mat |
|---|---|---|---|
| 100780 | Tiger Palm | IDEA, S3, S4, AOE, MISTAKE, HERO2, W3, W4 | 50 Energy; Brewmaster: "Reduces the remaining cooldown on your Brews by 1 sec" |
| 119582 | Purifying Brew | S1, W1, TERMS | Talent, 2 charges, 20 sec; "Clears 50% of your Staggered damage, or a minimum of 8% of your maximum health" |
| 121253 | Keg Smash | IDEA, S3, S4, AOE, MISTAKE, HERO1, W3, W4, WAOE | Talent, 40 Energy, 8 sec; raakt doel en "all other enemies within 8 yds"; "Grants Shuffle for 5 sec and reduces the remaining cooldown on your Brews by 3 sec" |
| 132578 | Invoke Niuzao, the Black Ox | S4, HERO1, W4 | Talent, 2 min, 25 sec; "40% of damage delayed by Stagger is instead Staggered by Niuzao" |
| 196736 | Blackout Combo | S3, W3 | Talent; "Tiger Palm: Damage increased by 100%" na BoK |
| 322507 | Celestial Brew | S2, HERO2, W2 | Talent, 1.5 min, 1 charge; absorb-schild (getal niet ingevuld in de tooltip) |
| 1241059 | Celestial Infusion | S2, HERO2, W2 | Talent, 1.5 min; "absorbing 30% of incoming damage"; duur 16 s volgens Wowhead-gids |
| 115181 | Breath of Fire | S4, AOE, HERO1, W4, WAOE | Talent, 15 sec; raakt "targets in front of you"; doelen met KS "dealing 5% reduced damage to you for 12 sec" |
| 205523 | Blackout Kick | S3, AOE, W3 | 4 sec cooldown; "granting Shuffle for 3 sec" |
| 322729 | Spinning Crane Kick | AOE, WAOE | 25 Energy, kanaal 1.5 sec, 8 yds; "grants Shuffle for 1 sec" |
| 325153 | Exploding Keg | S4, AOE, W4, WAOE | Talent, 1 min; "melee attacks to deal 100% reduced damage for the next 3 sec. Resets the cooldown of Keg Smash." |
| 322120 | Shuffle | W3, WAOE | "increasing the effectiveness of your Stagger by 100%"; komt van KS, BoK en SCK |

Extra gemeten (niet op de kaart, wel nodig voor de toets):

| id | Naam | Wat ik mat |
|---|---|---|
| 418359 | Press the Advantage | Talent, "Replaces Tiger Palm"; "Your main hand auto attacks reduce the cooldown on your Brews by 0.50 sec" |
| 450892 | Endless Draught | Brewmaster: "Celestial Brew and Celestial Infusion have 1 additional charge." |
| 1270958 | Harmonic Surge (talent) | Ruwe DB2-tekst: "Casting $?s322507[Celestial Brew]?s1241059[Celestial Infusion]... grants ... charges of Potential Energy. Your next cast of Tiger Palm or Vivify consumes all charges of Potential Energy to cause a Harmonic Surge." Surge = schade aan doel en vijanden in de buurt + heal op tot 5 bondgenoten (1271011) |

## Per sleutel

### IDEA — OK
"Hits turn into slow damage called Stagger. Drink brews to wash it away; {SPELL:121253} and {SPELL:100780} (or your auto attacks, with Press the Advantage) bring the brews back."
- KS haalt 3 sec van je Brews af, TP 1 sec (tooltips, GEMETEN).
- PtA: auto attacks halen 0.5 sec van je Brews af; PtA vervangt TP (tooltip 418359, GEMETEN). IV Easy Mode: Blackout
  Combo is een keuzeplek met PtA (GEMETEN).
- "Hits turn into slow damage" is een vereenvoudiging: alleen een deel van elke klap wordt Stagger (Wowhead, GEMETEN).
  TERMS en W1 zeggen het precies. Goed genoeg voor het idee (AFGELEID).

### S1 — OK
"Stagger turns yellow or red? {SPELL:119582}. Don't let both charges sit unused."
- PB 2 charges, haalt 50% weg (tooltip, GEMETEN). Geel = 30-59%, rood = 60%+ (Wowhead 13 okt, Method 14 okt, GEMETEN).
- "Do not have both charges of Purifying Brew off-cooldown" (IV, GEMETEN). "Avoid having both charges of Purifying Brew
  sitting off cooldown" (Wowhead, GEMETEN).
- Wowhead zegt ook: soms PB bij groen of geel, als de tweede charge bijna klaar is. De kaart dekt dat met de tweede zin.

### S2 — OK (zie quiznotitie)
"Big hit coming? {SPELL:322507} (or {SPELL:1241059}) first: a shield that eats the damage."
- CB: "a large damage absorbing shield for up to 8 seconds ... can allow you to handle dangerous mechanics all on its
  own" (Wowhead, GEMETEN). CI: kleiner deel, 16 s (Wowhead, GEMETEN).
- Patch 12.1: absorb +150%, cooldown +100% (Method 10 dec, GEMETEN). Dat maakt het meer een "grote klap"-knop (AFGELEID).
- Wowhead raadt CI aan als standaard. De kaart noemt CI tussen haakjes. Goed genoeg.

### S3 — OK
"{SPELL:121253} every time it is ready, so keep Energy for it. {SPELL:205523} on cooldown; with the {SPELL:196736} talent, press {SPELL:100780} right after it."
- "It is absolutely imperative that you have enough Energy to cast Keg Smash on cooldown" (IV, GEMETEN).
- "By casting Blackout Kick and Keg Smash on cooldown" (Wowhead, GEMETEN). "Use Blackout Kick on cooldown" (IV Easy
  Mode 30 nov, GEMETEN).
- "Use Blackout Kick to trigger Blackout Combo" en daarna "Consume your Blackout Combo buff with Tiger Palm"
  (Wowhead, Method, GEMETEN).

### S4 — OK
"{SPELL:115181}, {SPELL:132578} and {SPELL:325153} when ready. Spare Energy goes into {SPELL:100780}."
- "Invoke Niuzao, the Black Ox and Exploding Keg are used on cooldown" (Wowhead, GEMETEN). BoF in elke lijst (IV,
  Method, GEMETEN). "Tiger Palm and Spinning Crane Kick spend your spare Energy" (Wowhead, GEMETEN).
- IV: Niuzao alleen als het gevecht nog minstens 25 sec duurt (GEMETEN). Te fijn voor de kaart.

### AOE — TWIJFEL
"Same buttons: {SPELL:121253} and {SPELL:325153} already hit the whole group, {SPELL:115181} only the enemies in front of you. Keep using {SPELL:100780} after {SPELL:205523}; Energy left over after that can go into {SPELL:322729}."
- Eerste zin klopt: KS raakt "all other enemies within 8 yds", EK "nearby enemies", BoF "targets in front of you"
  (tooltips, GEMETEN). "Your rotation will mostly stay the same" (IV, GEMETEN).
- TP na BoK ook in AoE: klopt (Wowhead SP- en MoH-AoE-lijst, IV, GEMETEN).
- Laatste zin: zie TWIJFEL in de Uitslag. IV (30 nov en 12 okt) en Wowhead-MoH: geen SCK in AoE, alleen bij het
  verzamelen. Wowhead-SP en Method: SCK als laatste knop. Voorstel staat in de Uitslag.

### MISTAKE — OK
"Spending all your Energy on {SPELL:100780}: then you can't pay for {SPELL:121253} when it is ready, and your brews come back slower."
- KS kost 40 Energy en haalt 3 sec van je Brews; TP maar 1 sec (tooltips, GEMETEN).
- KS is de "main source of both cooldown reduction for your Brew-based abilities and Shuffle" (IV, GEMETEN).
  "Make sure you will still have enough Energy for your next Keg Smash" (IV, GEMETEN).

### HERO1 — OK
"Shado-Pan (the guides' standard dungeon pick): during {SPELL:132578}, keep pressing {SPELL:115181} and {SPELL:121253}."
- Method (14 okt): "Your goal during Niuzao, as the Shado-pan Hero talents, is to Breath of Fire as many times as
  possible ... a Keg Smash and Breath Of Fire rotation spam" (GEMETEN).
- Wowhead SP-AoE: tijdens Niuzao eerst BoF, dan KS (GEMETEN). IV: "heavily focusing on it [KS] and Breath of Fire
  during Invoke Niuzao" (GEMETEN).
- Hero-keus voor dungeons: zie notitie in de Uitslag.

### HERO2 — OK
"Master of Harmony: after {SPELL:322507} or {SPELL:1241059}, your next {SPELL:100780} hits and heals extra. Press it soon. You get 2 charges: at 2, use one even without a big hit."
- Harmonic Surge (1270958, DB2 build 12.1.7.71423): CB of CI geeft Potential Energy; je volgende TP verbruikt die voor
  een Harmonic Surge: schade aan doel en vijanden in de buurt, en een heal op tot 5 bondgenoten (GEMETEN).
- Endless Draught: CB en CI "have 1 additional charge" (tooltip 450892, GEMETEN). IV: dat is de passieve van MoH
  (GEMETEN).
- Wowhead MoH-lijst: "Only to deal additional damage, consume one charge of Celestial Brew/Celestial Infusion if at two
  charges" (GEMETEN). IV zegt hetzelfde (GEMETEN).
- "Press it soon": hoe lang Potential Energy blijft, is NIET GEMETEN. Het is een veilig advies (AFGELEID).

### W1 — OK
"Stagger lets part of every hit drip on you over the next seconds; yellow or red means a lot is still waiting. {SPELL:119582} washes half of it away at once, and while both charges sit full, no new charge is coming."
- Stagger: een deel direct, een deel elke 0.5 sec over 10 sec (Wowhead, GEMETEN). PB 50% (tooltip, GEMETEN).
- Twee volle charges = geen nieuwe charge: "You are wasting cooldown reduction if you do!" (Wowhead, GEMETEN).

### W2 — OK (zie notitie)
"{SPELL:322507} puts a shield on you that soaks up damage, so it has to be there before the hit lands. {SPELL:1241059} (same talent spot, you pick one) instead soaks a part of every hit for longer."
- "Celestial Brew (or its alternate choice of Celestial Infusion)" en "8 or 16 seconds" (Wowhead, GEMETEN).
- CI: "absorbing 30% of incoming damage" (tooltip, GEMETEN); "only absorbs a portion of the damage you receive for up
  to 16 seconds" (Wowhead, GEMETEN).
- Notitie: CB/CI vangen ook Stagger-schade op (Wowhead). Zie de Uitslag.

### W3 — OK
"{SPELL:121253} hits every enemy near your target, gives you {SPELL:322120} (more of each hit goes into Stagger) and makes all your brews come back sooner. {SPELL:205523} also gives {SPELL:322120}, and with the {SPELL:196736} talent your next {SPELL:100780} hits twice as hard."
- KS: doel + "all other enemies within 8 yds", Shuffle 5 sec, Brews -3 sec (tooltip, GEMETEN). Dat de 8 yds rond het
  doel zijn: AFGELEID uit de tooltip-zin.
- Shuffle: "increasing the effectiveness of your Stagger by 100%" (tooltip, GEMETEN); "increase the amount of damage
  that reaches your Stagger pool" (Wowhead, GEMETEN).
- BoK: Shuffle 3 sec (tooltip, GEMETEN). Blackout Combo: TP "Damage increased by 100%" (tooltip, GEMETEN).

### W4 — OK (kleine woordkeus)
"{SPELL:115181} sets enemies hit by {SPELL:121253} on fire, so they hit you a little softer; {SPELL:325153} makes them miss their melee attacks for a moment and gives {SPELL:121253} back at once. {SPELL:132578} takes over part of your Stagger, and every spare {SPELL:100780} brings your brews back a bit sooner."
- BoF: doelen met KS branden en doen "5% reduced damage to you for 12 sec" (tooltip, GEMETEN).
- EK: "melee attacks to deal 100% reduced damage for the next 3 sec. Resets the cooldown of Keg Smash." (tooltip,
  GEMETEN). "miss" is niet het woord van de tooltip; het effect is gelijk (AFGELEID). Voorstel staat in de Uitslag.
- Niuzao: 40% van je Stagger gaat naar Niuzao (tooltip, GEMETEN). TP: Brews -1 sec (tooltip, GEMETEN).

### WAOE — OK
"{SPELL:121253} and {SPELL:325153} already hit every enemy in range, and {SPELL:115181} every enemy in front of you, so a pack needs no new buttons. {SPELL:322729} hits everyone around you and keeps {SPELL:322120} going while you gather a pack, but only spend Energy on it that {SPELL:121253} won't need."
- Bereik KS, EK, BoF: tooltips (GEMETEN). SCK: 8 yds rond je, "grants Shuffle for 1 sec" (tooltip, GEMETEN).
- "include a cast or two of Spinning Crane Kick as you are moving around to gather them" (Wowhead, GEMETEN). "Make sure
  you will have enough Energy available by the time Keg Smash is available" (IV, GEMETEN).
- Deze zin past bij alle drie gidsen. Hij is beter dan de laatste zin van AOE.

### TERMS — OK
"Stagger is how a Brewmaster takes hits: part of every hit does not land at once but drips on you over the next seconds. The bar turns yellow when that waiting damage reaches 30% of your health and red at 60%; {SPELL:119582} washes half of it away."
- Geel 30-59%, rood 60%+ van je max HP (Wowhead 13 okt, Method 14 okt, GEMETEN). PB 50% (tooltip, GEMETEN).
