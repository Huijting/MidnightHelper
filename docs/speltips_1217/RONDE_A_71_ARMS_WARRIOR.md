# Ronde A — speelkaart 71 Arms Warrior (12.1.7)

Nagekeken op 14 dec 2026. Alleen gelezen, niets veranderd.
Gecontroleerd: `Locales/enUS.lua` regels 2030-2045 (PLAYCARD_71_*) en `Modules/PlayCards.lua` regels 135-142 (quizAnswer).

## Uitslag

**15 sleutels: 14 OK, 0 FOUT, 1 TWIJFEL.**
quizAnswer `{ [1] = 167105, [2] = 772, [3] = 12294, [4] = 163201, AOE = 845 }` klopt nog. Niets hoeft te veranderen.

**TWIJFEL — PLAYCARD_71_WAOE** (klein)
- Nu: "{SPELL:260708} makes your next few single-target hits also strike a second enemy close by."
- Probleem: het zijn er geen "paar". De tooltip zegt: "Your next 12 damaging single-target abilities hit 1 additional
  target within 8 yds for 75% damage. Lasts 30 sec." (GEMETEN: nether.wowhead.com tooltip 260708, gelezen 14 dec 2026;
  DB2 SpellEffect 260708 index 3 = 12, SpellMisc DurationIndex 9 = 30000 ms.) Een beginner denkt bij "few" aan 2 of 3.
- Voorstel (zelfde stijl, zonder getal dat met een patch kan veranderen):
  "For a while, {SPELL:260708} makes your single-target hits also strike a second enemy close by. With the Cleave talent, {SPELL:845} hits everyone in front of you and puts {SPELL:772} on all of them in one press."
- quizAnswer: hoeft niet te veranderen (WAOE is geen quizstap; AOE = 845 blijft goed).
- Let op: verandert de enUS-tekst, dan daarna `tools/check_drift.py` voor de andere talen.

## Bronnen

| Bron | Datum op de pagina | Gebruikt voor |
|---|---|---|
| Icy Veins, "Arms Warrior DPS Rotation, Cooldowns, and Abilities - 12.1.7" (Archimtiros) | Last Updated: Nov 30, 2026 | rotatie, execute, multitarget, Slayer/Colossus, Rage, Ravager |
| Icy Veins, Arms Warrior talents/builds (Archimtiros) | 30 Nov 2026 ("Added two new Omnium powers for Patch 12.1.7") | Slayer beste keuze ST en multi |
| Method, Arms Warrior Playstyle and Rotation (Danwarr) | Patch 12.1.7, Last Updated: 10th Dec, 2026 | prioriteit, execute-rotatie, openers, Rage uit auto-attacks |
| Method, Arms Warrior Talents (Danwarr) | Patch 12.1.7, 10th Dec, 2026 | builds, Unrelenting Onslaught, apex |
| Wowhead, "Arms Warrior Rotation Guide - Midnight" (Archimtiros) | Updated: 2026/10/13 — Season 2, NIET bijgewerkt voor 12.1.7 | alleen steun: "Rage starts from zero and decays out of combat" |
| nether.wowhead.com tooltip 260708 en 1269314 | geen datum op de pagina; gelezen 14 dec 2026 | Sweeping Strikes 12 hits / 30 sec; Master of Warfare |
| DB2 lokale cache build 12.1.7.71423 (wago.tools) | build 12.1.7.71423; gelezen 14 dec 2026 | SpellName, Spell, SpellEffect, SpellPower, SpellMisc, SpellDuration, SpellAuraOptions, SpellActivationOverlay, Trait* |
| Blizzard, "Level Up Your Talents in Midnight" | 1 Oct 2025 | apex vanaf level 81 |
| Blizzard, "Power Up with New Apex Talents in Midnight" | 23 Feb 2026 | apex vanaf level 81, Master of Warfare-tekst |
| Warcraft Wiki, "Talent" | geen datum; "Patch 12.0.1 (2026-02-10): Apex talents introduced at level 81" | apex vanaf level 81 |

## Spell-ids

Alle namen GEMETEN in SpellName.csv, build 12.1.7.71423.

| id | naam | op de kaart? |
|---|---|---|
| 12294 | Mortal Strike | ja |
| 167105 | Colossus Smash | ja |
| 107574 | Avatar | ja |
| 772 | Rend | ja |
| 845 | Cleave | ja |
| 163201 | Execute | ja |
| 1269383 | Heroic Strike | ja |
| 7384 | Overpower | ja |
| 1464 | Slam | ja |
| 260708 | Sweeping Strikes | ja |
| 227847 | Bladestorm | ja |
| 228920 | Ravager | ja |
| 436358 | Demolish | ja |
| 152278 | Anger Management | ja |
| 29725 | Sudden Death (talent) | nee, meetbron |
| 52437 | Sudden Death (aura) | nee, meetbron |
| 1269314 | Master of Warfare (talent) | nee, meetbron |
| 1269391 | Master of Warfare (aura "Slam has been upgraded to Heroic Strike") | nee, meetbron |
| 208086 | Colossus Smash (debuff) | nee, meetbron |
| 262161 | Warbreaker (vervangt 167105 als je die talent kiest) | nee |
| 137049 | Arms Warrior (spec-aura in SpellPower) | nee, meetbron |

Meetpunten die meerdere sleutels raken (allemaal GEMETEN, DB2 12.1.7.71423):
- "Lit up" = gloeiende knop. SpellActivationOverlay rij 4519: aura 52437 (Sudden Death), IconHighlightSpellClassMask_0 =
  536870912, OverlayFileDataID = 0. Rij 4978: aura 1269391 (Heroic Strike-proc), IconHighlightSpellClassMask_0 = 2097152,
  OverlayFileDataID = 0. Dus: knop gloeit, geen plaatje op het scherm.
- Sudden Death-aura 52437: duurt 12 sec (DurationIndex 29 = 12000 ms), stapelt tot 2 (SpellAuraOptions CumulativeAura 2).
- Heroic Strike-proc 1269391: duurt 15 sec (DurationIndex 8 = 15000 ms). Effect: vervangt 1464 door 1269383 (aura 332).
- Execute 163201 (Arms, RequiredAura 137049): kost 200 + OptionalCost 200 (PowerType 1 = Rage), dus 20 tot 40 Rage.
  Sudden Death 29725 $s1 = 40 ("as if you spent 40 Rage"). Dat 200 = 20 Rage is AFGELEID (Rage staat x10 in DB2).
- Kosten: Slam 1464 = 200, Mortal Strike 12294 = 300, Rend 772 = 100, Cleave 845 = 200, Heroic Strike 1269383 = 200.
  Overpower 7384 heeft geen SpellPower-rij (positieve controle in dezelfde zoekactie: de andere ids gaven wel rijen).
- Anger Management 152278: $s1 = 20 ("Every 20 Rage you spend reduces the remaining cooldown on Avatar and Colossus Smash by 1 sec").
- Avatar 107574: +20% schade ($s1 = 20).
- Keuzeknoop Bladestorm/Ravager: TraitNode 90441 (boom 850, Type 2 = keuze): index 100 = entry 112314 -> definitie 117319
  = 227847 Bladestorm; index 200 = entry 136702 -> definitie 141474 = 228920 Ravager. GEMETEN.
  Dat dit de Arms-knoop is: AFGELEID (de spec-voorwaarden, TraitCond, zitten niet in de cache). Steun: Icy Veins 30 nov
  noemt Ravager "The Colossus counterpart to Bladestorm"; Slayer-lijsten gebruiken Bladestorm, Colossus-lijsten Ravager.
- Er is ook een keuzeknoop 90415 Avatar/Bladestorm (definities 117290/117289). Welke spec die heeft: NIET GEMETEN.
  AFGELEID dat het niet om Arms 12.1.7 gaat: Icy Veins (opener ST: Avatar, Colossus Smash, Bladestorm) en Method
  (Slayer-opener: Avatar + Execute, Bladestorm) gebruiken Avatar en Bladestorm samen.

## Per sleutel

### PLAYCARD_71_IDEA — OK
"Hit hard with Mortal Strike, crack the target open with Colossus Smash, and never waste Rage."
- Mortal Strike is de kern: GEMETEN (Icy Veins 30 nov: ST-prioriteit #1 Mortal Strike; Method 10 dec #6).
- Colossus Smash "kraakt" het doelwit: GEMETEN (DB2 167105 "shatter the armor ... increasing damage you deal to them").
- Geen Rage verspillen: GEMETEN (Wowhead 13 okt "Avoid wasting Rage"; Icy Veins 30 nov "Managing Rage").

### PLAYCARD_71_S1 — OK (quizAnswer [1] = 167105 klopt)
"Colossus Smash and Avatar together when ready: your big moment. Hit hardest while it lasts."
- Samen gebruiken: GEMETEN (Icy Veins 30 nov ST #5 Avatar on cooldown, #6 Colossus Smash on cooldown; Wowhead 13 okt
  "Avatar shortly before or with Colossus Smash"; Method 10 dec #2 Avatar, #3 Colossus Smash).
- "Hit hardest while it lasts": GEMETEN (Icy Veins 30 nov: "ensuring you fill as many abilities as possible during the
  Colossus Smash debuff is paramount").
- Kanttekening: Icy Veins noemt Avatar nu "a fairly minor cooldown". Zin blijft waar; geen wijziging nodig (AFGELEID).

### PLAYCARD_71_S2 — OK (quizAnswer [2] = 772 klopt)
"Keep Rend on the target; with the Cleave talent, Cleave puts it on for you. Renew it when less than 5 seconds are left."
- Cleave zet Rend: GEMETEN (DB2 845: "Inflicts Rend on all targets").
- Cleave is een talent (vervangt Whirlwind): GEMETEN (TraitDefinition 117152/122013, OverridesSpellID 1680).
- Vernieuwen onder 5 sec: GEMETEN (Icy Veins 30 nov #17 en #18 "less than 5 seconds remaining").

### PLAYCARD_71_S3 — OK (quizAnswer [3] = 12294 klopt)
"Mortal Strike whenever it is ready. A lit-up Execute (Sudden Death talent) and Heroic Strike (Master of Warfare talent,
level 81+): press them as soon as they light up."
- Mortal Strike zodra klaar: GEMETEN (Icy Veins 30 nov #1).
- "Lit up": GEMETEN als gloeiende knop voor beide procs (SpellActivationOverlay rij 4519 en 4978, zie boven).
- Heroic Strike hoog in de lijst: GEMETEN (Icy Veins 30 nov #8; Method 10 dec #5, boven Mortal Strike #6).
- Execute met Sudden Death: GEMETEN (Method 10 dec #4 met 2 stapels, #7 met 1 stapel; Icy Veins: "does not need to be
  used immediately, but should not be delayed unnecessarily"). "As soon as" is iets te gretig bij 1 stapel, maar voor
  een beginner niet misleidend (AFGELEID).
- Level 81+: GEMETEN (Blizzard 1 okt 2025 "Apex Talents first unlock after reaching level 81"; Warcraft Wiki "Patch
  12.0.1: Apex talents introduced at level 81"). Dat dit in 12.1.7 niet veranderde: AFGELEID (geen bron noemt een wijziging).
- Master of Warfare is het apex-talent: GEMETEN (TraitNode 110407 onderaan boom 850; Blizzard 23 feb 2026).

### PLAYCARD_71_S4 — OK (quizAnswer [4] = 163201 klopt)
"Then Overpower. Nothing else ready? Slam. Target almost dead? Execute instead of Slam."
- Overpower boven Slam: GEMETEN (Icy Veins 30 nov #16 Overpower, #19 Slam; Method 10 dec #8, #9).
- Execute in plaats van Slam bij een bijna dood doelwit: GEMETEN (Icy Veins 30 nov execute-rotatie vanaf 35%: #12
  Overpower, #13 Execute, #14 Slam).
- "Almost dead" voor 35%: vereenvoudiging, AFGELEID. Prima voor een beginner.

### PLAYCARD_71_AOE — OK (quizAnswer AOE = 845 klopt)
"Sweeping Strikes whenever it is ready. With the Cleave talent, Cleave becomes your main button; it also puts Rend on everyone."
- Sweeping Strikes op cooldown: GEMETEN (Icy Veins 30 nov multitarget #1; Wowhead 13 okt #1).
- Cleave de hoofdknop: GEMETEN (Icy Veins 30 nov "Cleave is the main ability when facing 3+ targets").
- Rend op iedereen: GEMETEN (DB2 845).

### PLAYCARD_71_MISTAKE — OK
"Spending all your Rage on Slam, so Mortal Strike has to wait. Mortal Strike always comes first."
- GEMETEN (Icy Veins 30 nov: "skipping an extra cast of Slam is less important than missing a Mortal Strike" en "only
  spend it so long as it will not keep you from casting a follow on Mortal Strike").

### PLAYCARD_71_HERO1 — OK
"Slayer (best this season): Bladestorm during Colossus Smash, if you took it over Ravager. Every lit-up Execute brings
Bladestorm back sooner."
- "Best this season": GEMETEN (Icy Veins talents 30 nov: "Slayer continues to be significantly ahead in single-target",
  "Slayer has risen to be the main multi-target choice"; rotatiepagina markeert Slayer ST en multi "best choice").
  Method 10 dec is neutraler ("play the hero talent you prefer"). Geen reden om te wijzigen (AFGELEID).
- Bladestorm tijdens Colossus Smash: GEMETEN (Icy Veins 30 nov #11; Wowhead 13 okt).
- "If you took it over Ravager": GEMETEN als keuzeknoop in DB2 (node 90441, Bladestorm of Ravager); dat het de
  Arms-knoop is, is AFGELEID (zie boven).
- Execute met Sudden Death haalt Bladestorm sneller terug: GEMETEN (Icy Veins 30 nov "Consuming Sudden Death reduces the
  cooldown of Bladestorm based on the number of Executioner stacks"; Method 10 dec Unrelenting Onslaught).

### PLAYCARD_71_HERO2 — OK
"Colossus: Demolish during Colossus Smash. You barely move while it hits; nothing can stun you then."
- Tijdens Colossus Smash: GEMETEN (Icy Veins 30 nov #7 "Demolish during Colossus Smash").
- Bijna niet bewegen: GEMETEN (Icy Veins 30 nov "severely reduces movement speed").
- Niet te stunnen: GEMETEN (DB2 436358 "immune to stuns, knockbacks, and forced movement effects"). Icy Veins zegt
  "most stuns"; de tooltip zegt "stuns". Geen wijziging nodig.

### PLAYCARD_71_W1 — OK
- Colossus Smash: doelwit krijgt meer schade van jou, een tijd lang: GEMETEN (DB2 167105 met debuff 208086).
- Avatar: al je schade sterker: GEMETEN (DB2 107574 "increasing all damage you deal by 20%").
- "The two add up, so save your hardest hits": GEMETEN als advies (Icy Veins 30 nov, zie S1). Optellen zelf: AFGELEID.

### PLAYCARD_71_W2 — OK
- Rend is een bloeding: één klap, daarna schade over tijd: GEMETEN (DB2 772 "Physical damage instantly and an additional
  Bleed damage over $d").
- Vlak voor Colossus Smash eerder vernieuwen: GEMETEN (Icy Veins 30 nov #2 "less than 10 seconds remaining and Colossus
  Smash ready to use").
- "Free damage" en "keeps bleeding through that whole moment": AFGELEID.

### PLAYCARD_71_W3 — OK
- Mortal Strike wacht nooit: GEMETEN (Icy Veins 30 nov #1).
- Sudden Death-Execute kost niets, werkt op elke health, slaat alsof je volle Rage betaalde: GEMETEN (DB2 29725 "cost
  no Rage, be usable on any target regardless of health, and deal damage as if you spent 40 Rage"; Execute kost
  maximaal 20 + 20 = 40 Rage via SpellPower 163201).
- Heroic Strike is een opgewaardeerde Slam die vanzelf komt: GEMETEN (DB2 1269391 "Slam has been upgraded to Heroic
  Strike"; 1269314 "chance to upgrade Slam to Heroic Strike").
- "Both fade after a while": GEMETEN (Sudden Death 12 sec, Heroic Strike-proc 15 sec).

### PLAYCARD_71_W4 — OK
- Overpower kan niet ontweken, geblokt of gepareerd worden: GEMETEN (DB2 7384 "Cannot be blocked, dodged, or parried").
- Slam geeft alleen overbodige Rage uit: GEMETEN als laagste prioriteit (Icy Veins 30 nov #19); kost 20 Rage (DB2).
- Execute maakt van dezelfde Rage "a much bigger hit": rol GEMETEN (Icy Veins execute-rotatie); "much bigger" als
  getal NIET GEMETEN.

### PLAYCARD_71_WAOE — TWIJFEL (klein)
- Sweeping Strikes raakt een tweede vijand dichtbij: GEMETEN (DB2 260708 $s1 = 1 extra doelwit, 8 yds, 75%).
- "Your next few single-target hits": klopt niet goed. Het zijn er 12, binnen 30 sec: GEMETEN (tooltip 14 dec 2026;
  DB2 SpellEffect 260708 index 3 = 12; SpellDuration 9 = 30000 ms).
- Cleave raakt iedereen voor je en zet Rend op allemaal: GEMETEN (DB2 845).
- Voorstel: zie Uitslag. quizAnswer blijft.

### PLAYCARD_71_TERMS — OK
- Rage begint leeg en loopt na een gevecht weg: GEMETEN (Wowhead 13 okt "Rage starts from zero and decays out of
  combat"; oudere pagina, maar dit is geen 12.1.7-wijziging).
- Vult vooral via automatische zwaaien: GEMETEN (Icy Veins 30 nov "the majority generated through auto-attack swings";
  Method 10 dec "auto attacks, which are the main Rage generation tool").
- Bijna elke aanval kost Rage: GEMETEN (Icy Veins 30 nov "Nearly every ability Arms uses spends Rage"; Overpower heeft
  geen kosten in DB2, dus "almost" klopt).
- Anger Management: elke uitgegeven Rage brengt Colossus Smash en Avatar sneller terug: GEMETEN (DB2 152278: per 20
  Rage 1 sec; Icy Veins 30 nov Avatar "Now also reduced by Anger Management"). "Every bit" is een vereenvoudiging, AFGELEID.
