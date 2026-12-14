# Ronde A — speelkaart 266 Demonology Warlock (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb de oude WHY-verslagen onder `docs/` bewust NIET gelezen. Alleen het Elemental Shaman-verslag heb ik gelezen, voor de vorm.
Ronde B kan de oude verslagen naast dit verslag leggen.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

Korte woorden: Tyrant = Summon Demonic Tyrant, HoG = Hand of Gul'dan, Core = Demonic Core, DB = Demonbolt,
SB = Shadow Bolt, PS = Power Siphon, IV = Icy Veins.

## Uitslag

- **17 sleutels nagekeken: 15 OK, 0 FOUT, 2 TWIJFEL.**
- **TWIJFEL:**
  - **S4:** "Fewer Cores and 2 or more Wild Imps out? {SPELL:264130} first". Na "2 or more" betekent "Fewer" hier: 0 of 1
    Core. De gidsen gebruiken PS ook bij precies 2 Cores. IV (30 nov): PS "with 2 or less Demonic Core and at least 2
    Wild Imps out", en PS staat in de lijst bóven DB. Method (7 dec): PS "unless you have 3+ core procs". GEMETEN.
    Bij 2 Cores zegt de kaart dus DB, de gidsen PS eerst. Klein verschil, maar het is een regel die de speler leert.
  - **HERO1:** "Diabolist (best this season)". De gidsen zijn het niet eens. IV (30 nov): "Soul Harvester is tuned around
    3% higher than Diabolist in pure single-target", en "Diabolist is the better choice at any key level" (AoE).
    Method (7 dec): "In 12.1 Diabolist looks to be the stronger hero talent". Wowhead (13 okt): alle builds Diabolist
    "(Best)", maar "if you were to go strictly off sim DPS you would play Soul Harvester". GEMETEN.
    De rest van HERO1 klopt (Pit Lord, Ruination, opraken). GEMETEN.
- **OK:** IDEA, S1, S2, S3, S5, AOE, MISTAKE, HERO2, W1, W2, W3, W4, W5, WAOE en TERMS.
- **Voorstellen (enUS), alleen als ronde B de twijfel bevestigt:**
  - S4: `2 or more Wild Imps out and 2 or fewer Demonic Cores? {SPELL:264130} first, if you took it. Then, with 2 or more Demonic Cores lit up: {SPELL:264178}: it is instant then.`
    (De volgorde wordt die van IV: eerst PS, dan DB. {SPELL:264178} staat nog steeds 1 keer in S4.)
    Kleiner alternatief, alleen één woord: "Fewer Cores" wordt "2 or fewer Cores".
  - HERO1: `Diabolist (the usual pick, best on groups): after a Pit Lord shows up, {SPELL:105174} becomes Ruination. Press it before it fades.`
- **quizAnswer:**
  - `[1] = 265187`: staat 1 keer in S1. Actieve spell (2 sec cast, 1 min cd). In orde.
  - `[2] = 104316`: staat 1 keer in S2. Actieve spell. In orde. Zonder deze override zou de quiz 1276672 (Summon
    Doomguard) vragen, de laatste {SPELL} in S2 (AFGELEID uit de code). De override is dus nodig en goed.
  - `[4] = 264178`: staat 1 keer in S4. Actieve spell. In orde. Blijft ook in orde met het S4-voorstel.
  - `AOE = 196277`: staat 1 keer in AOE. Actieve spell (15 sec cd). In orde.
    Let op: Implosion en Power Siphon zijn één keuze-knoop in de talentboom (GEMETEN, Wowhead-talentpagina 13 okt).
    Wie PS nam, kent Implosion niet. Die speler krijgt op max level de AOE-vraag niet (skipUnknown, AFGELEID uit
    `ns.GetPlayCardQuiz`). Dat is geen fout; de kaart zegt zelf "If you took".
  - S3 heeft geen override. De quiz vraagt 105174 (HoG), de enige {SPELL}. In orde (AFGELEID uit de code).
  - S5 heeft geen override. De quiz vraagt 686 (SB), de enige {SPELL}. In orde (AFGELEID uit de code).
  - Geen stap noemt dezelfde spell twee keer. Geen quizantwoord is een passief talent.
    Doom (460551) is wel passief (DB met Core zet Doom op het doel, tooltip). Doom staat in AOE, maar is daar geen
    antwoord. Het kan wel als fout keuze-antwoord in de quiz komen (AFGELEID). Dat is onschuldig.
  - Opmerking over de opdracht: zonder override pakt de quiz de **laatste** {SPELL} van een stap, niet de eerste.
    Dat komt doordat de gmatch-lus `answer` steeds overschrijft (AFGELEID uit `ns.GetPlayCardQuiz`, rond regel 603).
  - Na alles vraagt de quiz 6 verschillende spells: Tyrant, Call Dreadstalkers, HoG, DB, SB, Implosion (AFGELEID).
- **Bronregel van de kaart:** nu "Icy Veins 12 Oct · Method 13 Oct · Wowhead 13 Oct 2026". Die is verouderd.
  Voorstel: `source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` eruit).
- **Notities voor ronde B (geen fout op de kaart):**
  - HERO2: de 3 shards komen van **Shadow of Death (449638)**. Tooltip (14 dec): "Your Summon Demonic Tyrant spell is
    empowered by the demonic entity within you, causing it to grant 3 Soul Shards that each contain a Succulent Soul."
    Method (7 dec) noemt Shadow of Death de capstone van Soul Harvester. GEMETEN.
    Er bestaat ook een oud talent **Soulbound Tyrant (334585)** met bijna hetzelfde effect ("instantly generates 3 Soul
    Shards", tooltip). In de Demonology-boom van Wowhead (13 okt) vond ik het niet. Of het nog te kiezen is: NIET GEMETEN.
    Voor de kaart maakt het niet uit: HERO2 noemt geen talentnaam.
  - Tyrant-duur: tooltip 265187 zegt 15 sec. IV-tekst zegt 20 sec (lijkt oud). De kaart noemt geen duur. Geen actie.
  - Dominion of Argus (1276163): tooltip zegt portaal 15 sec, demon 10 sec, "every 2" HoG-casts een demon.
    Method (7 dec) zegt portaal 25 sec en demonen 14 sec, met extra rangen ("Apex"). De kaart noemt geen getallen.
    Let op: W1 zegt "it also calls extra demons" bij elke HoG. Volgens de tooltip is het elke 2e HoG. Dat is vaag genoeg
    om te laten staan (AFGELEID).
  - Demonic Core heeft twee id's met dezelfde naam en hetzelfde icoon: 267102 (talent, op de kaart) en 264173 (de buff).
    Het oplichten zit op 264173 (DB2 SpellActivationOverlay rij 3697). Niet in de quiz, dus geen probleem.
  - MISTAKE en Soul Harvester: met Shadow of Death geeft de Tyrant zelf 3 shards. Dan is "Tyrant met 0 shards" minder
    erg dan voor Diabolist (AFGELEID). De MISTAKE noemt "no Soul Shards AND no Demonic Core"; dat blijft een slecht moment.
  - Archon (raid-builds) geeft Diabolist 99,4% gebruik. Maar die pagina noemt patch 12.1.5. Daarom heb ik "most played"
    niet in het HERO1-voorstel gezet.
- **Wat niet op de kaart staat (geen fout):**
  - Infernal Bolt (Diabolist): SB wordt soms Infernal Bolt, die 3 shards geeft (tooltip). IV: Infernal Bolt bij 2 of
    minder shards.
  - Vóór de Tyrant 2 Cores en 4-5 shards sparen (IV, Method, Wowhead). MISTAKE dekt de kern.
  - De Grimoires (Imp Lord, Fel Ravager) en Doomguard staan bij IV bóven Call Dreadstalkers. S2 noemt ze in één zin. Goed genoeg.
  - Implosion in 1 doel alleen met To Hell and Back (IV). Tier-set seizoen 2 (IV: "do not alter the priorities").
  - Doomguard raakt max 5 doelen (Wowhead). Doom-schade wordt minder boven 8 doelen; HoG haalt 3 sec van Doom af (tooltip).
  - Dat is goed voor een beginnerskaart.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Demonology rotation (Motoko) — https://www.icy-veins.com/wow/demonology-warlock-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | Lijst 1 doel: Grimoire Imp Lord, Fel Ravager, Tyrant, Doomguard, PS "with 2 or less Demonic Core and at least 2 Wild Imps out", Implosion "with 6 Wild Imps out", Dreadstalkers "whenever available", HoG "if you have 4-5 Soul Shards", DB "if you have 2+ stacks of Demonic Core", Infernal Bolt bij 2 of minder shards, SB. "post-Tyrant cast sequence". "no snapshot as the damage is being calculated dynamically". Doom: "cast Demonbolt at different targets". Max 4 Cores; 2 Cores voor de Tyrant; DB "to cover movement". Tier S2: "do not alter the priorities". |
| Icy Veins, Demonology talents — https://www.icy-veins.com/wow/demonology-warlock-pve-dps-spec-builds-talents | "Last Updated: Nov 30, 2026" | "Soul Harvester is tuned around 3% higher than Diabolist in pure single-target"; "Diabolist is the better choice at any key level". |
| Method, Playstyle (Sjeletyven) — https://www.method.gg/guides/demonology-warlock/playstyle-and-rotation | "Last Updated: 7th Dec, 2026", patch 12.1.7 | "Cast Call Dreadstalkers on cooldown"; "Implode with 6+ Imps if talented"; opener met Tyrant en dan "Hand of Gul'dan if 3+ shards"; PS "unless you have 3+ core procs or 2+ core procs and dreadstalkers are about to expire"; "Hand of Gul'dan on 3+ Shards"; "Instant Demonbolt if 2+ Demonic Core available"; "Try to hold on to 1 core proc for movement or refreshing Doom if talented"; "save 2-3 Demonic Core and have 4-5 shards before entering a tyrant"; Doom op mobs "that do not already have Doom". |
| Method, Talents — https://www.method.gg/guides/demonology-warlock/talents | "Last Updated: 7th Dec, 2026" | "In 12.1 Diabolist looks to be the stronger hero talent of the two". Shadow of Death is de capstone van Soul Harvester: "Summon Demonic Tyrant generates 3 shards so you would want to cast it with 2 out of 5 shards to avoid overcapping". Dominion of Argus: portaal 25 sec, demonen 14 sec (met Apex-rangen). |
| Wowhead, Demonology rotation (NotWarlock) — https://www.wowhead.com/guide/classes/warlock/demonology/rotation-cooldowns-pve-dps | "Updated: 2026/10/13" (Midnight Season 2) | "Soul Shards should never sit at their cap of 5"; Tyrant-bonus "dynamically updated per demon summoned"; Implosion "15s cooldown and consumes a maximum of 6 Wild Imps", "always implode with the 6 Wild Imp maximum"; Cores max 4; opener Tyrant, HoG, HoG; AoE: DB gebruiken om Doom te verspreiden. |
| Wowhead, Demonology talents — https://www.wowhead.com/guide/classes/warlock/demonology/talent-builds-pve-dps | "Updated: 2026/10/13" | Alle builds Diabolist "(Best)"; "if you were to go strictly off sim DPS you would play Soul Harvester". In de boom: keuze-knoop "Implosion / Power Siphon"; geen Soulbound Tyrant gevonden. |
| Wowhead, Demonology abilities — https://www.wowhead.com/guide/classes/warlock/demonology/abilities-talents-pve-dps | "Updated: 2026/10/13" (Midnight Season 2) | "Soul Shards - Secondary power, passively regenerates up to three Soul Shards when out of combat." SB "generates one Soul Shard". Shadow of Death als "three guaranteed stacks of Succulent Soul". |
| Wowhead, Demonology overview — https://www.wowhead.com/guide/classes/warlock/demonology/overview-pve-dps | "Updated: 2026/10/13" | "Soul Shards are your resource and are limited to a maximum of 5." |
| Archon, raid-builds — https://www.archon.gg/wow/builds/demonology/warlock/raid/talents/normal/explorers | pagina noemt patch 12.1.5 | Diabolist 99,4% gebruik. Alleen als achtergrond gebruikt. |
| Tooltips nether.wowhead.com (`/tooltip/spell/<id>`) | opgehaald 14 dec 2026 | Kosten, cooldowns, wat elk talent doet (zie Spell-ids). |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpellPower, SpellActivationOverlay) | build 12.1.7.71423 | Clientnamen; HoG-kosten (SpellPower rij 4987: 30 fragmenten, PowerType 7, OptionalCost 0); welke buff oplicht. |
| `Locales/enUS.lua` regels 2381-2397, `Modules/PlayCards.lua` regels 358-365 en `ns.GetPlayCardQuiz` (rond regel 603) | huidige werkmap | De kaartteksten, de kaartinstellingen en hoe de quiz zijn antwoord kiest. |

## Spell-ids

Alle namen hieronder zijn GEMETEN in DB2 SpellName 12.1.7.71423, tenzij anders gezegd. "Tooltip" = nether.wowhead.com, 14 dec 2026.
Alle 11 id's op de kaart bestaan nog in 12.1.7 en hebben de goede naam.

| id | Clientnaam | Op de kaart in | Wat ik verder mat |
|---|---|---|---|
| 265187 | Summon Demonic Tyrant | S1, MISTAKE, HERO2, W1, W2 | Tooltip: 2 sec cast, 1 min cd, 15 sec. "Damage dealt by Demonic Tyrant is increased by 10% for each Wild Imp and Dreadstalker active". |
| 105174 | Hand of Gul'dan | S1, S3, MISTAKE, HERO1, W1, W3, TERMS | Tooltip: 3 Soul Shards, 1,5 sec cast, 3 Wild Imps. DB2 SpellPower rij 4987: kost 30 (fragmenten), PowerType 7, OptionalCost 0. Dus altijd 3 shards. |
| 104316 | Call Dreadstalkers | S2, W2 | Tooltip: 2 shards, 2 sec cast, 20 sec cd, 2 Dreadstalkers voor 12 sec. |
| 1276672 | Summon Doomguard | S2 | Tooltip: 1 shard, instant, 2 min cd, 12 sec. Of het een talent is: NIET GEMETEN (de kaart zegt "if you have them"). |
| 264178 | Demonbolt | S4, AOE, W4, WAOE, TERMS | Tooltip: 4,5 sec cast, geeft 2 Soul Shards. Met Core instant. |
| 264130 | Power Siphon | S4 | Tooltip: 30 sec cd, offert tot 2 Wild Imps voor 2 Cores. Zelfde keuze-knoop als Implosion (Wowhead-boom). |
| 686 | Shadow Bolt | S5, W5, TERMS | Tooltip: 2 sec cast, geen cd, 1 Soul Shard. |
| 196277 | Implosion | AOE, WAOE | Tooltip: 15 sec cd, tot 6 Wild Imps, 8 yd. |
| 460551 | Doom | AOE, WAOE | Tooltip: DB die een Core gebruikt zet Doom; schade binnen 10 yd na 20 sec of als het eraf gaat; minder schade boven 8 doelen; HoG haalt 3 sec af. Passief talent. |
| 1276163 | Dominion of Argus | W1 | Tooltip: portaal 15 sec; elke 2 HoG-casts een demon voor 10 sec. (1264292 heet ook Dominion of Argus.) |
| 267102 | Demonic Core | W2, W3, W4 | Tooltip: Wild Imps 10% kans als ze verdwijnen of imploderen; Dreadstalkers 100% als ze verdwijnen; max 4 stacks; DB instant. |
| 264173 | Demonic Core (buff) | (niet op de kaart) | DB2 SpellActivationOverlay rij 3697: knop-oplichten en een schermplaatje. Dus "lit up" in S4 is GEMETEN. |
| 449638 | Shadow of Death | (niet op de kaart; hoort bij HERO2) | Tooltip (Demonology): Tyrant geeft "3 Soul Shards that each contain a Succulent Soul". Soul Harvester-capstone volgens Method. |
| 449793 | Succulent Soul | (niet op de kaart) | Alleen de naam gemeten. |
| 334585 | Soulbound Tyrant | (niet op de kaart) | Tooltip: "Summoning your Demonic Tyrant instantly generates 3 Soul Shards". Niet gevonden in de Wowhead-boom (13 okt). |
| 428522 | Ruination | (niet op de kaart; HERO1 noemt de naam) | Tooltip: Pit Lord maakt de volgende HoG tot Ruination (meteoor, 3 Wild Imps). Ook 433885 (buff, "20 seconds remaining"), 434635 en 434636 heten Ruination. |
| 432795 | Demonic Art: Pit Lord | (niet op de kaart) | Alleen naam; hoort bij Diabolist (AFGELEID). |
| 428514 | Diabolic Ritual | (niet op de kaart) | Alleen naam; hoort bij Diabolist (AFGELEID). |
| 433891 | Infernal Bolt | (niet op de kaart) | Tooltip: vervangt soms SB (Diabolist), geeft 3 shards. (434506 heet ook Infernal Bolt.) |
| 1276452 | Grimoire: Imp Lord | (niet op de kaart; S2 zegt "your Grimoire") | Alleen naam. |
| 1276467 | Grimoire: Fel Ravager | (niet op de kaart; S2 zegt "your Grimoire") | Alleen naam. |
| 246985 | Soul Shards | (niet op de kaart; hoort bij TERMS) | Naam uit de tooltip (niet in DB2 nagekeken). Tooltip: "While out of combat you regenerate up to 3 Soul Shards." |

## Per sleutel

### IDEA — OK
"Call a Tyrant, then spend Soul Shards on an army of demons: every Wild Imp and Dreadstalker makes the Tyrant hit harder."
- Klopt het? Ja. Tooltip 265187: +10% per actieve Wild Imp en Dreadstalker. IV: "post-Tyrant cast sequence". GEMETEN.

### S1 — OK
"Your big moment: {SPELL:265187}. Right after, cast as many {SPELL:105174} as you can."
- Klopt het? Ja. IV: eerst Tyrant, daarna casten ("post-Tyrant"). Wowhead-opener: Tyrant, HoG, HoG. Method-opener:
  Tyrant, dan "Hand of Gul'dan if 3+ shards". GEMETEN.
- De bonus telt de hele tijd mee, niet alleen bij het oproepen (IV "no snapshot"; Wowhead "dynamically updated"). GEMETEN.
- Quiz: `[1] = 265187`, staat 1 keer. In orde.

### S2 — OK
"{SPELL:104316} whenever it is ready. {SPELL:1276672} and your Grimoire too, if you have them."
- Klopt het? Ja. Method: "Cast Call Dreadstalkers on cooldown". IV: "whenever available". GEMETEN.
- IV zet Grimoire Imp Lord, Fel Ravager en Doomguard hoog in de lijst. De kaart noemt ze; goed genoeg. GEMETEN.
- Quiz: `[2] = 104316`, staat 1 keer. In orde. De override is nodig, anders vraagt de quiz 1276672 (AFGELEID uit de code).

### S3 — OK
"3 or more Soul Shards: {SPELL:105174}."
- Klopt het? Ja. Method: "Hand of Gul'dan on 3+ Shards". GEMETEN.
- IV zegt "4-5 Soul Shards"; Wowhead: nooit op 5 blijven staan. Klein verschil tussen de gidsen; de kaart volgt Method. GEMETEN.
- Quiz: geen override; vraagt 105174, de enige {SPELL}. In orde (AFGELEID uit de code).

### S4 — TWIJFEL
"Demonic Core lit up (2 or more)? {SPELL:264178}: it is instant then. Fewer Cores and 2 or more Wild Imps out? {SPELL:264130} first, if you took it."
- DB met 2+ Cores: klopt. Method: "Instant Demonbolt if 2+ Demonic Core available". IV: DB "if you have 2+ stacks". GEMETEN.
- "lit up": DB2 SpellActivationOverlay rij 3697 (buff 264173) heeft knop-oplichten. GEMETEN.
- PS: de kaart zegt "Fewer Cores" (dus 0 of 1). IV: "2 or less Demonic Core and at least 2 Wild Imps out", en PS staat
  bóven DB. Method: PS "unless you have 3+ core procs". Bij precies 2 Cores zeggen beide gidsen dus: eerst PS. GEMETEN.
- PS geeft 2 Cores (tooltip); 2 + 2 = 4 = het maximum (AFGELEID). Daarom kan PS bij 2 Cores nog zonder verlies.
- Voorstel: `2 or more Wild Imps out and 2 or fewer Demonic Cores? {SPELL:264130} first, if you took it. Then, with 2 or more Demonic Cores lit up: {SPELL:264178}: it is instant then.`
- Quiz: `[4] = 264178`, staat 1 keer (ook in het voorstel). In orde.

### S5 — OK
"Nothing else? {SPELL:686}: it makes Soul Shards."
- Klopt het? Ja. Tooltip 686: 1 Soul Shard. Laatste in de lijst bij IV. GEMETEN.
- Diabolist: SB wordt soms Infernal Bolt (staat niet op de kaart; zie boven).
- Quiz: geen override; vraagt 686. In orde (AFGELEID uit de code).

### AOE — OK
"If you took {SPELL:196277}, use it when 6 or more Wild Imps are out. With {SPELL:460551}, spread {SPELL:264178} over different enemies."
- Implosion bij 6: IV "with 6 Wild Imps out"; Method "Implode with 6+ Imps if talented"; Wowhead "always implode with
  the 6 Wild Imp maximum". GEMETEN.
- Doom verspreiden: IV "cast Demonbolt at different targets"; Method: DB op mobs "that do not already have Doom". GEMETEN.
- Quiz: `AOE = 196277`, staat 1 keer. In orde. Wie PS koos, krijgt deze vraag niet (keuze-knoop; AFGELEID).

### MISTAKE — OK
"Pressing {SPELL:265187} with no Soul Shards and no Demonic Core: then you cannot fill it with {SPELL:105174}."
- Klopt het? Ja. Method: "save 2-3 Demonic Core and have 4-5 shards before entering a tyrant". IV: 2 Cores voor de Tyrant. GEMETEN.
- Met Soul Harvester geeft de Tyrant zelf 3 shards (Shadow of Death). Dan is het minder erg, maar nog steeds zwak (AFGELEID).

### HERO1 — TWIJFEL
"Diabolist (best this season): after a Pit Lord shows up, {SPELL:105174} becomes Ruination. Press it before it fades."
- Mechaniek: klopt. Tooltip 428522: Pit Lord maakt de volgende HoG tot Ruination. Buff 433885 heeft een timer
  ("20 seconds remaining"), dus "before it fades" klopt. GEMETEN.
- "best this season": IV (30 nov) zegt Soul Harvester ~3% beter in puur 1 doel, Diabolist beter in AoE. Method (7 dec)
  en Wowhead (13 okt) kiezen Diabolist. GEMETEN. Daarom TWIJFEL: niet fout, maar te stellig.
- Voorstel: `Diabolist (the usual pick, best on groups): after a Pit Lord shows up, {SPELL:105174} becomes Ruination. Press it before it fades.`

### HERO2 — OK
"Soul Harvester: press {SPELL:265187} at 2 Soul Shards or less: it gives you 3 back."
- Klopt het? Ja. Tooltip 449638 (Shadow of Death, Demonology): Tyrant geeft "3 Soul Shards". Method (7 dec): "cast it
  with 2 out of 5 shards to avoid overcapping". GEMETEN.
- Wowhead (13 okt) beschrijft Shadow of Death als "three guaranteed stacks of Succulent Soul". De tooltip zegt beide:
  3 shards, elk met een Succulent Soul. GEMETEN. Geen tegenspraak met de kaart.

### W1 — OK
"{SPELL:265187} hits harder for every Wild Imp and Dreadstalker that is out, counted the whole time he fights. So every {SPELL:105174} right after him adds imps that make him stronger, and with {SPELL:1276163} it also calls extra demons."
- +10% per Imp en Dreadstalker (tooltip). "counted the whole time": IV "no snapshot ... dynamically"; Wowhead
  "dynamically updated per demon summoned". GEMETEN.
- Dominion of Argus: tooltip zegt elke 2 HoG-casts een extra demon. De kaart zegt "it also calls extra demons". Vaag
  maar niet fout (AFGELEID). Of die extra demonen ook de Tyrant sterker maken: de tooltip noemt alleen Imps en
  Dreadstalkers. De kaart beweert dat ook niet.

### W2 — OK
"{SPELL:104316} calls two Dreadstalkers that hit hard. When they leave, they always give you a {SPELL:267102}, and while they are out they make your {SPELL:265187} stronger."
- 2 Dreadstalkers (tooltip 104316). Dreadstalkers geven 100% een Core als ze verdwijnen (tooltip 267102). Ze tellen
  mee voor de Tyrant (tooltip 265187). GEMETEN.
- Of het 1 of 2 Cores is: NIET GEMETEN. "a Demonic Core" (minstens 1) klopt hoe dan ook.

### W3 — OK
"{SPELL:105174} always costs 3 Soul Shards and drops Wild Imps that fight for you. Each imp that fades can also leave a {SPELL:267102} behind."
- Altijd 3: tooltip "3 Soul Shards"; DB2 SpellPower rij 4987: 30 fragmenten, OptionalCost 0. GEMETEN.
  (10 fragmenten = 1 shard: AFGELEID uit tooltip 3 en kost 30.)
- 3 Wild Imps (tooltip). Imps 10% kans op een Core als ze verdwijnen (tooltip 267102). "can also" klopt. GEMETEN.

### W4 — OK
"{SPELL:267102} makes {SPELL:264178} instant, and {SPELL:264178} gives you Soul Shards fast. You can hold 4 stacks of {SPELL:267102} at most, so spend them before new ones are wasted; keeping one back is handy for when you must move."
- Core maakt DB instant; max 4 stacks (tooltip 267102; IV en Wowhead ook 4). DB geeft 2 shards (tooltip 264178). GEMETEN.
- Eén bewaren voor bewegen: Method "Try to hold on to 1 core proc for movement or refreshing Doom". IV: DB "to cover
  movement". GEMETEN.

### W5 — OK
"{SPELL:686} has no cooldown and gives you a Soul Shard every cast, so it fills every gap."
- Tooltip 686: geen cd, 1 shard. GEMETEN.

### WAOE — OK
"If you took {SPELL:196277}: it blows up to 6 Wild Imps at once and then has a cooldown, so wait until 6 are out. With {SPELL:460551}, each {SPELL:264178} that uses a Demonic Core plants a slow bomb on its enemy, so give every enemy its own."
- Implosion: tot 6 Imps, 15 sec cd (tooltip; Wowhead "15s cooldown and consumes a maximum of 6 Wild Imps"). GEMETEN.
- Doom: DB die een Core gebruikt zet Doom; ontploft na 20 sec (tooltip 460551). Ieder doel zijn eigen: IV en Method. GEMETEN.

### TERMS — OK
"Soul Shards are your Warlock power: you can hold at most 5. As Demonology, {SPELL:686} and {SPELL:264178} make them, and {SPELL:105174} spends 3 to call Wild Imps. Out of combat they slowly fill back up to 3."
- Max 5: Wowhead-overzicht "limited to a maximum of 5". GEMETEN.
- SB 1 shard, DB 2 shards, HoG kost 3 (tooltips en DB2 SpellPower). GEMETEN.
- Buiten gevecht tot 3: tooltip 246985 "While out of combat you regenerate up to 3 Soul Shards"; Wowhead-abilities
  (13 okt) "passively regenerates up to three Soul Shards when out of combat". GEMETEN.
- "slowly": een Wowhead-reactie zonder datum zegt 10 sec wachten, dan 1 shard per 2 sec. Zwakke bron; het woord
  "slowly" is onschuldig.
