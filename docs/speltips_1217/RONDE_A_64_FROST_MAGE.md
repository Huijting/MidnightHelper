# Ronde A — speelkaart Frost Mage (specID 64) tegen 12.1.7

Gemaakt op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Er is niets veranderd aan code of locales.
De tekst die ik heb nagekeken: `Locales/enUS.lua` regels 1993-2011 (`PLAYCARD_64_*`). De kaartgegevens: `Modules/PlayCards.lua` regels 110-116
(`steps = 5, aoe = true, hero = 2, quiz = true`, bronnen IV 10 Aug, Method 11 Aug, Wowhead 29 Aug 2026).
De kaart heeft geen EASY, geen W5 en geen WAOE. Daarom zijn er 15 sleutels nagekeken.
`tools/_probe.py` heb ik NIET gebruikt (opdracht). Wat ik alleen daarmee had kunnen meten, staat hieronder als NIET GEMETEN.

## Uitkomst

**10 OK · 0 FOUT · 5 TWIJFEL** (S2, S3, AOE, MISTAKE, TERMS).
Geen enkele stap stuurt een beginner de verkeerde kant op. De twijfels gaan over:
- "lit up" en "lights up": niet gemeten;
- Ray of Frost bij Frostfire: de bronnen zijn het daar niet over eens;
- het getal 1 bij Frostbolt: niet gemeten in 12.1.7.

quizAnswer (de laatste `{SPELL}` van elke stap) hoeft bij geen enkel voorstel te veranderen.

## Bronnen (allemaal gelezen op 14 dec 2026)

| Code | Bron | Datum op de pagina | URL |
|---|---|---|---|
| IV-R | Icy Veins rotatie (Kuni) | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | https://www.icy-veins.com/wow/frost-mage-pve-dps-rotation-cooldowns-abilities |
| IV-T | Icy Veins talenten/hero (Kuni) | Nov 30, 2026 | https://www.icy-veins.com/wow/frost-mage-pve-dps-spec-builds-talents |
| IV-G | Icy Veins spell list/glossary | "12 Oct. 2026: Reviewed for Patch 12.1.5" | https://www.icy-veins.com/wow/frost-mage-pve-dps-spell-summary |
| ME | Method rotatie (Khaelt) | "Patch 12.1.7 Last Updated: 5th Dec, 2026" | https://www.method.gg/guides/frost-mage/playstyle-and-rotation |
| ME-T | Method talenten (Khaelt) | 5th Dec, 2026 | https://www.method.gg/guides/frost-mage/talents |
| WH | Wowhead rotatie (Dorovon), gelezen via Exa (kan een cache zijn) | "Updated: 2026/10/13" | https://www.wowhead.com/guide/classes/mage/frost/rotation-cooldowns-pve-dps |
| WH-S2 | Wowhead "How to Play … Season 2" | 2026-10-13 | https://www.wowhead.com/guide/classes/mage/frost/midnight-season-2 |
| NW | nether.wowhead tooltips (raw JSON via curl) | live, 14 Dec 2026; de build staat er niet bij | https://nether.wowhead.com/tooltip/spell/<id> |
| DV | dving.net (Tardius), extra bron | "Last Updated: 16 Oct 2026", 12.1.5 | https://dving.net/guides/wow-midnight-frost-mage-guide |
| BF | Blizzard-forum "Frost Mage Freezing rant" | 2 Jun 2026 (vóór Season 2) | https://us.forums.blizzard.com/en/wow/t/frost-mage-freezing-rant/2312314 |
| SK | SKTools talent calculator | "patch 12.1.0", zonder datum | https://sktools.gg/talents/mage/frost |

## Spell-ID's (NW, live, 14 dec 2026) — alle 14 kaart-ID's bestaan onder de naam die de kaart bedoelt

| ID | Naam (NW) | Wat de tooltip zegt (GEMETEN) |
|---|---|---|
| 116 | Frostbolt | De tooltip noemt zelf geen aantal Freezing |
| 30455 | Ice Lance | "Shatters 4 stacks of Freezing", Instant |
| 84714 | Frozen Orb | 1 min cooldown, 15 sec |
| 199786 | Glacial Spike | 1.75 sec cast, "Applies 3 stacks of Freezing" |
| 44614 | Flurry | "Applies (3 / Frigid Winds 7 / Improved Flurry 4) stacks of Freezing", 2 charges, 30 sec recharge |
| 205021 | Ray of Frost | "Channel … for 4 sec … every 0.50 sec. Applies 8 stacks of Freezing over its duration", 1 min cooldown |
| 190356 | Blizzard | 2 sec cast, 12 sec cooldown |
| 431044 | Frostfire Bolt | "Applies 1 stack of Freezing" |
| 153595 | Comet Storm | bestaat; de tooltip noemt het vervangen van Ray of Frost niet |
| 1247729 | Thermal Void | "Consuming Brain Freeze has a 100% chance to cause your next Ice Lance to Shatter 4 additional stacks of Freezing." |
| 1246832 | Icicles | "generating an Icicle every 6.0 sec. Upon generating 5 Icicles, [Frostfire Bolt / Frostbolt] upgrades to Glacial Spike for its next cast." |
| 190447 | Brain Freeze | "reset the remaining cooldown on Flurry and cause your next Flurry to deal 50% increased damage" |
| 112965 | Fingers of Frost | 15% uit Frostbolt; "Shatter damage equal to 4 stacks of Freezing and does not consume Freezing stacks. Maximum 2 charges." |
| 1246769 | Shatter | "Damage from Frostbolt and Flurry applies Freezing … Stacks up to 20 times … Ice Lance … consuming 4 stacks" |

Ook nagekeken (staat niet als `{SPELL}` op de kaart):
- 1221389 Freezing (debuff, 15 sec);
- 270233 Freezing Rain: "Frozen Orb makes Blizzard instant cast. Blizzard damage increased by 20%."

## Per sleutel

### IDEA — OK
"Pile Freezing on the enemy with {SPELL:116}, then shatter it with {SPELL:30455}."
- GEMETEN, IV-R (30 Nov): "the premise of Frost Mage is to spam Frostbolt to stack Freezing or until you gain a proc."
- GEMETEN, NW Shatter: Frostbolt brengt Freezing aan en Ice Lance verbruikt 4.

### S1 — OK
"{SPELL:84714} whenever it is ready. When {SPELL:116} turns into {SPELL:199786}, press it."
- GEMETEN, ME (5 Dec): "smashing your cooldown abilities like Frozen Orb, Blizzard (only AoE!) and Glacial Spike whenever they are ready".
- GEMETEN, positie in de lijsten:
  - Frozen Orb: #3 bij IV-R Spellslinger en bij ME en WH;
  - Glacial Spike: #4-5 bij Spellslinger en #1 bij Frostfire.
- GEMETEN, NW Icicles: Frostbolt "upgrades to Glacial Spike".
- quizAnswer = Glacial Spike (199786). Dat blijft zo.

### S2 — TWIJFEL (alleen het woord "lit up")
"Brain Freeze lit up? {SPELL:44614}."
- Inhoud GEMETEN:
  - NW Brain Freeze: "reset the remaining cooldown on Flurry";
  - ME #1 "Flurry if you have Brain Freeze buff up and Thermal Void buff down";
  - WH #1 en IV-R zeggen hetzelfde.
- "lit up" is NIET GEMETEN. Geen enkele bron zegt dat er iets oplicht. Alle drie zeggen "buff"/"active". Of de Flurry-knop gloeit, kon ik niet meten zonder probe of game.
- Voorstel: **"Brain Freeze active? Press {SPELL:44614}."**
- quizAnswer: Flurry (44614). Blijft zo.
- Gat (geen fout): alle drie de bronnen voegen toe "alleen als Thermal Void niet actief is".

### S3 — TWIJFEL (alleen "lit up")
"Fingers of Frost lit up, or lots of Freezing on the enemy: {SPELL:30455}."
- Inhoud GEMETEN:
  - IV-R "Use Fingers of Frost and Brain Freeze as they come";
  - ME #5 "Ice Lance if the enemy has 6 or more Freezing stacks or if you have a Fingers Of Frost buff up";
  - WH #5/#6.
- "lit up" is NIET GEMETEN (zelfde reden als S2).
- Voorstel: **"Fingers of Frost active, or lots of Freezing on the enemy? {SPELL:30455}."**
- quizAnswer: Ice Lance (30455). Blijft zo.

### S4 — OK (met noot)
"{SPELL:205021} after those: it is your big beam. Stand still while you channel it."
- GEMETEN voor Spellslinger:
  - IV-R #7 van 9;
  - ME #7 van 8;
  - WH #7 "Ray of Frost if at 3 or fewer Icicles".
- GEMETEN, ME (5 Dec): "Only after you're done with all the Flurries and Ice Lance, you should be pressing Ray Of Frost."
- GEMETEN: "big beam" volgt WH "Ray of Frost and Frozen Orb deal a lot of damage". NW: 4 sec channel.
- AFGELEID: stilstaan tijdens een channel (algemene spelregel). WH zegt het ook: "making sure that you can get the full channel off. Be ready to Shimmer to safety instead of canceling it."
- Noot Frostfire: IV-R zet Ray hoger. #5 is "Cast Ray of Frost and interrupt it as soon as you have 2 stacks of Fingers of Frost" en #6 is "Cast Ray of Frost and interrupt it as soon as possible with another cast", allebei vóór Frozen Orb. WH Frostfire zet Ray op #5. ME Frostfire ST noemt Ray helemaal niet. Zie MISTAKE.

### S5 — OK
"Nothing else? {SPELL:116}."
- GEMETEN: Frostbolt (of Frostfire Bolt) staat in alle drie de lijsten onderaan.
- Gat: in alle drie staat "Flurry" (zonder Brain Freeze) nog net vóór Frostbolt.

### AOE — TWIJFEL (alleen "lights up")
"3 or more enemies: aim {SPELL:84714} at the pack, then {SPELL:190356} (with the Freezing Rain talent it lights up and is instant)."
- GEMETEN "3 or more":
  - IV-R: "the AoE rotation does not take over until 3 or more";
  - WH: "In AoE scenarios (3 or more targets) … incorporate Blizzard … make sure that Frozen Orb is hitting as many targets as possible."
- GEMETEN instant: NW Freezing Rain "Frozen Orb makes Blizzard instant cast".
- GEMETEN, de lijsten:
  - ME AoE #1 "Blizzard if you have Freezing Rain buff up";
  - IV-R Spellslinger AoE #2 "Cast Blizzard if Freezing Rain is active".
- "lights up" is NIET GEMETEN.
- Voorstel: **"3 or more enemies: aim {SPELL:84714} at the pack, then {SPELL:190356}. With the Freezing Rain talent, the orb makes it instant."**
- quizAnswer: Blizzard (190356). Blijft zo.
- Gat: zonder Freezing Rain gebruiken de gidsen Blizzard met cast-tijd alleen bij meer vijanden:
  - IV-R Spellslinger: "Cast Blizzard if you are fighting 5 or more enemies" en "Non-instant Blizzard is fairly weak";
  - WH Frostfire: "Blizzard against 8 or more targets".

### MISTAKE — TWIJFEL (Frostfire: de bronnen spreken elkaar tegen)
"Pressing {SPELL:205021} first because it is your big button. Spend Freezing with {SPELL:30455} first, then the beam."
- Voor (GEMETEN):
  - IV-R FAQ (30 Nov): "Why is Ray of Frost Such a Low Priority? Since Ray of Frost generates so many Freezing stacks, it is better to consume as many as required for your Hero Talent before casting it."
  - ME (5 Dec): "Ray Of Frost, is at the bottom of the priority and only serves as a Freezing builder."
  - Alle drie de Spellslinger-lijsten zetten Ray na Ice Lance.
- Tegen, alleen bij Frostfire (GEMETEN):
  - IV-R Frostfire ST zet Ray (#5/#6) vóór Frozen Orb en vóór "Ice Lance at 12 or more stacks of Freezing" (#10);
  - WH Frostfire zet "Ray of Frost" (#5) vóór "Ice Lance if Freezing at 12 or more stacks".
  - Een Frostfire-speler die precies dat doet, maakt volgens IV en WH dus géén fout.
- Ook: in de openers van alle drie komt Ray vroeg.
  - ME: "Precast Frostbolt, Use Potion / Trinkets, Ray Of Frost";
  - WH: "Be sure you are using Ray of Frost early in your opener".
  - AFGELEID: dat botst niet echt met de kaart, want in de opener ligt er nog bijna geen Freezing.
- Voorstel (ronde B kiest):
  - (a) Laten staan. IV-FAQ en ME steunen het algemeen.
  - (b) Alleen voor Spellslinger: **"Spellslinger: pressing {SPELL:205021} while the enemy still has 6 or more Freezing. Spend it with {SPELL:30455} first, then the beam."** Het getal 6 is GEMETEN (IV-R, ME, WH).
- quizAnswer: Ice Lance (30455), in beide gevallen. Blijft zo.

### HERO1 — OK
"Spellslinger (best on one target): {SPELL:30455} from 6 Freezing stacks on the enemy."
- GEMETEN, IV-T (30 Nov): "Spellslinger is the go-to for lower target counts". IV-R-kop: Spellslinger = Single Target "best choice".
- GEMETEN 6:
  - IV-R "Ice Lance whenever you are at or above 6 Freezing";
  - IV-R FAQ "6+ on Spellslinger";
  - ME #5 "6 or more";
  - WH #6 "6 or more stacks".

### HERO2 — OK (met noot)
"Frostfire (a bit better in dungeons): {SPELL:431044} replaces {SPELL:116}. {SPELL:153595} when it shows. {SPELL:30455} from 12 Freezing stacks. Keep a single Fingers of Frost: spend it only while {SPELL:1247729} is active, or once you have 2."
- GEMETEN, IV-T: "Frostfire pulls slightly ahead in dungeon-style content". IV-R-kop: Frostfire = AoE "best choice".
- GEMETEN, ME-T (5 Dec): "Frostfire Bolt: Replaces Frostbolt." NW Icicles: "[Frostfire Bolt / Frostbolt]".
- GEMETEN, Comet Storm na Ray:
  - IV-R "the button transforms into Comet Storm after a cast";
  - ME-T "it replaces Ray Of Frost immediately after you finish channeling it".
- GEMETEN 12, in de ST-lijsten van alle drie:
  - IV-R "Ice Lance at 12 or more stacks of Freezing";
  - ME "Ice Lance at 12+";
  - WH "Ice Lance if Freezing at 12 or more stacks".
- Noot over 12: elders staat 10.
  - IV-R FAQ "10+ on Frostfire";
  - ME-tekst "Frostfire if your enemy has 10 or more Freezing stacks";
  - IV-R Frostfire AoE "10 or more".
  - De ST-lijsten zeggen 12. Dus 12 klopt voor één doel.
- GEMETEN, de regel over Fingers of Frost en Thermal Void, in alle drie:
  - "Ice Lance at 2 Fingers of Frost";
  - "Ice Lance when you have Fingers of Frost and Thermal Void is up".
- Gat: bij Frostfire staat Glacial Spike bovenaan (#1). Ray komt vroeg en wordt kort gehouden (zie S4/MISTAKE).

### W1 — OK
"{SPELL:84714} is one of your strongest spells, so never let it wait. Your {SPELL:1246832} grow by themselves: at five, {SPELL:116} becomes the giant {SPELL:199786}."
- GEMETEN, WH-S2/WH: "Ray of Frost and Frozen Orb deal a lot of damage and should be used often."
- GEMETEN, NW Icicles: "every 6.0 sec … 5 Icicles … upgrades to Glacial Spike".
- GEMETEN, ME-T: "This new iteration of Icicles grants you Glacial Spike passively".
- "giant" volgt ME-T "massive spike".

### W2 — OK
"{SPELL:190447} gives {SPELL:44614} back right away and makes it hit harder. {SPELL:44614} puts 3 Freezing on at once."
- GEMETEN, NW Brain Freeze: reset + 50% meer schade.
- GEMETEN, NW Flurry: basis 3.
- GEMETEN, IV-PvP en DV: "Flurry applies 3 stacks of Freezing".
- Noot: de tooltip noemt ook Improved Flurry 4 en Frigid Winds 7. Of die in de standaard-build zitten, heb ik niet nagekeken.

### W3 — OK
"{SPELL:30455} breaks 4 Freezing at once (more with talents) for big damage. With {SPELL:112965} it hits just as hard, and the Freezing stays on."
- GEMETEN, NW Ice Lance: "Shatters 4 stacks of Freezing".
- GEMETEN, NW Thermal Void: "+4 additional" (dat is "more with talents").
- GEMETEN, NW Fingers of Frost: "equal to 4 stacks … does not consume Freezing stacks".
- GEMETEN, IV-R: "including a target with none on it at all".

### W4 — OK (met noot)
"{SPELL:205021} pours on 8 new Freezing. An enemy holds at most 20, so spend the old Freezing first."
- GEMETEN 8: NW Ray of Frost "Applies 8 stacks". IV-G zegt "generates 8 Freezing stacks".
- GEMETEN 20: NW Shatter "Stacks up to 20 times".
- Noot: de raad "spend the old Freezing first" hoort bij hetzelfde Frostfire-punt als MISTAKE. IV-R zegt ook: "You will routinely over-cap the stack cap of 20."
- Als ronde B bij MISTAKE voor (b) kiest, kan W4 blijven staan. Het is een "waarom"-regel.

### TERMS — TWIJFEL (alleen "Frostbolt adds 1")
"Freezing is an icy mark on your enemy. {SPELL:116} adds 1, {SPELL:44614} adds 3, {SPELL:205021} adds 8, and one enemy holds at most 20. {SPELL:30455} breaks 4 at once (more with talents) for extra damage: that is called {SPELL:1246769}."
- GEMETEN, met NW (14 Dec):
  - Flurry 3, Ray 8, max 20, Ice Lance 4;
  - de naam Shatter;
  - Frostfire Bolt "Applies 1 stack".
- Frostbolt 1 is NIET GEMETEN in 12.1.7. De NW-tooltip van Frostbolt noemt geen getal.
- Steun, maar oud of indirect:
  - BF (2 Jun 2026, vóór S2): "Frost Bolt generates 1-2 stacks of Freezing";
  - SK (12.1.0), Frostbite: "When Frostbolt critically strikes, it applies 1 additional stack of Freezing" (AFGELEID: dus basis 1).
- Voorstel:
  - Laten staan als ronde B 1 meet in DB2 12.1.7.
  - Anders: **"{SPELL:116} adds 1 (more with talents), {SPELL:44614} adds 3, …"** Dit volgt de stijl van W3.
- quizAnswer: Shatter (1246769). Blijft zo.

## Gaten (geen fout; ter info voor ronde B / de bouwchat)
1. Flurry met Brain Freeze. Alle drie zeggen "alleen als Thermal Void niet actief is" (IV-R 30 Nov, ME 5 Dec, WH 13 Oct).
2. Ice Lance bij 2 Fingers of Frost staat hoog (ME #2, WH #2). S3 dekt dit grotendeels.
3. Flurry-charges zonder Brain Freeze komen vóór Frostbolt (alle drie).
4. Frostfire:
   - Glacial Spike #1;
   - Ray vroeg en kort (IV-R "interrupt it as soon as possible with another cast"; WH "Against 2 or more targets, it is beneficial to cancel the channel at the end of the GCD");
   - ME Frostfire ST noemt Ray niet.
5. Openers: Ray komt vroeg (alle drie). WH: "If you have 5 Icicles, opening with Glacial Spike is ideal".
6. WH Spellslinger: Ray alleen "if at 3 or fewer Icicles".
7. AoE: Blizzard zonder Freezing Rain wordt alleen gebruikt bij 5+ (IV-R Spellslinger) of 8+ (WH Frostfire). IV-R Frostfire AoE gebruikt Blizzard wel gewoon.
8. Comet Storm staat bij IV-R Spellslinger #1. Maar IV-T zegt over Spellslinger "not really being able to spec for Comet Storm", en ME/WH Spellslinger hebben geen Comet Storm. Dit spreekt elkaar tegen binnen IV. Het raakt de kaart niet.

## Voor ronde B (niet gemeten in deze ronde)
- Licht de Flurry-, Ice Lance- of Blizzard-knop op bij Brain Freeze, Fingers of Frost of Freezing Rain? Ik vond geen bron. Dat kan alleen in de game, of met gamedata als die een tabel daarvoor heeft (dat heb ik niet nagekeken).
- Frostbolt (116) Freezing = 1 in DB2 12.1.7 (SpellEffect).
- WH is gelezen via Exa met datum 13 Oct. De live pagina kan nieuwer zijn.
