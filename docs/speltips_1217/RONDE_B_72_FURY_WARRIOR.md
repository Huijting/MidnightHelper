# Ronde B — speelkaart 72 Fury Warrior (12.1.7)

Tweede, losse controle op 14 dec 2026. Alleen gelezen. Niets aan code of locales veranderd.
Kaart: `Locales/enUS.lua` regels 2046-2060 (PLAYCARD_72_*), `Modules/PlayCards.lua` regels 143-149.

Werkwijze:
- Eerst mijn eigen oordeel per sleutel. Pas daarna `RONDE_A_72_FURY_WARRIOR.md` gelezen.
- Onder `docs/` heb ik alleen dat ene bestand gelezen. De opdracht vroeg erom.
- DB2: de cache-CSV's direct gelezen (build 12.1.7.71423). `tools/_probe.py` NIET gebruikt.
- Tooltips: `nether.wowhead.com/tooltip/spell/<id>`, opgehaald op 14 dec 2026.

## Uitslag

15 sleutels. **14 OK** (bij 4 een noot), **1 TWIJFEL** (HERO1), **0 FOUT**.

quizAnswer `{ [1] = 1719, [3] = 23881, [4] = 5308, AOE = 190411 }` hoeft **niet** te veranderen.

### TWIJFEL — HERO1

Nu: "Slayer: {SPELL:227847} right after a {SPELL:184367}, during {SPELL:1719}. Press {SPELL:5308} every time it lights up."

Het woord "during {SPELL:1719}" kan een beginner laten wachten. Dan verliest hij soms een hele Bladestorm.
- Method (10 dec 2026): "Use on cooldown unless you have a damage amp or moment of AoE approaching in the next 10 seconds or so. You can also hold Bladestorm to line up with Recklessness if there is, at most, 15 seconds left on Recklessness's displayed cooldown." GEMETEN.
- Icy Veins (30 nov 2026): "It should almost always be used either on cooldown, or timed with groups of adds." En: "Bladestorm triggers multiple talents, making it better to use early in Recklessness." GEMETEN.
- Wowhead (13 okt 2026): "It has a unique form of cooldown reduction, so it will not always align with other cooldowns." En bij Advanced Tips: alle cooldowns "on cooldown as much as possible", niet lang uitstellen. GEMETEN.
- Tegengeluid: in de Wowhead-lijsten staat Bladestorm alleen onder "During Cooldowns" (Slayer single target nr. 3, Slayer AoE nr. 3). Icy Veins zet "Cast Bladestorm during Recklessness" in de lijst. GEMETEN. Dus de huidige zin is niet fout, alleen te streng.
- Bladestorm en Recklessness hebben allebei 1,5 min cooldown (tooltips). GEMETEN. Bij Slayer haalt Sudden Death gebruiken de cooldown van Bladestorm omlaag (Icy Veins "Consuming Sudden Death reduces the cooldown of Bladestorm"; Method "Unrelenting Onslaught"). GEMETEN. Ze lopen dus uit de pas. AFGELEID.

Voorstel (Engels, zelfde stijl en lengte):

> "Slayer: {SPELL:227847} when ready, right after a {SPELL:184367}; early in {SPELL:1719} is best. Press {SPELL:5308} every time it lights up."

- Alle id's gemeten in DB2 SpellName 12.1.7.71423: 227847 Bladestorm, 184367 Rampage, 1719 Recklessness, 5308 Execute.
- Let op: zeg NIET "Bladestorm when it lights up". De knop gloeit door Imminent Demise (overlay-rij 4712, aura 445606, mask_1 16384). GEMETEN. Icy Veins: "this is not an indicator of when Bladestorm should be used". GEMETEN.
- HERO1 heeft geen quizAnswer. Niets te veranderen.

### Noten bij OK (geen verplichte wijziging)

1. **AOE en WAOE — Improved Whirlwind.** "Your next hits also hit the enemies around you" werkt alleen met het talent {SPELL:12950} (Improved Whirlwind). GEMETEN (tooltip 190411 en 12950; TraitDefinition: het is een talent).
   - Wowhead (13 okt 2026), AoE-deel: "Improved Whirlwind allows Fury to cleave its normal single target rotation to 4 additional targets". Beide AoE-lijsten starten met de Whirlwind-buff (Slayer: Whirlwind, Thane: Thunder Clap "if the Whirlwind buff is not active"). GEMETEN.
   - Icy Veins talents: de Slayer single-target-build neemt het niet vast ("only useful when regularly hitting multiple targets"). GEMETEN. Wie alleen de single-target-build heeft, mist dus het doorslaan. AFGELEID.
   - Mijn oordeel: OK voor de aangeraden AoE-build. Vóór de Wowhead-gids twijfelde ik licht. Na de Wowhead-AoE-lijsten (nog vóór ik A las) heb ik OK gekozen.
   - Alleen als jullie het willen afdekken: "With {SPELL:12950}, {SPELL:190411} first, so your next hits also hit the enemies around you. {SPELL:385059} on cooldown." Ik raad het niet aan; het maakt de zin zwaarder voor een beginner.

2. **AOE — Odyn's Fury bij Mountain Thane.**
   - Odyn's Fury is een talent met een eigen schakelaar bij Icy Veins. GEMETEN.
   - Icy Veins (30 nov 2026) zet Odyn's Fury in de gewone lijsten (multitarget nr. 2 buiten cooldowns). GEMETEN. Die lijsten zijn voor beide hero-bomen samen (er staan Thunder Blast én Bladestorm in). GEMETEN.
   - Wowhead (13 okt 2026): Odyn's Fury staat in de Slayer-lijsten, NIET in de Thane-lijsten. GEMETEN. Wel staat in de opener-noten: "Odyn's Fury is used before opening cooldowns, in order to avoid further cluttering the already busy rotation." GEMETEN. Die noot staat in hetzelfde blok als de Thunder Blast- en Avatar-noten. Dus hoort hij bij de Thane-opener, en neemt de Wowhead-Thane-build Odyn's Fury wél. AFGELEID (de tabnaam staat niet in de tekst).
   - Method (10 dec 2026) noemt Odyn's Fury in geen enkele lijst. GEMETEN.
   - Conclusie: "on cooldown" klopt voor Slayer en voor Icy Veins. Voor Thane is het minder hard. Geen fout, want het is een talent. Eens met A: optioneel "{SPELL:385059} on cooldown, if you have it."

3. **HERO2 — Avatar.**
   - Icy Veins: "Avatar is necessary for the proper function of Mountain Thane." GEMETEN.
   - Wowhead: Avatar is "a much more important cooldown for Mountain Thane ... though Slayer will instead talent into Bladestorm." GEMETEN.
   - Avatar en Bladestorm zitten op één keuze-knoop (Icy Veins "Now on a choice node with Bladestorm"). GEMETEN.
   - S1 zegt al "with {SPELL:107574} if you have it". Een speelkaart is geen talentkaart. Dus OK. AFGELEID.
   - Optioneel, als er ruimte is: "Mountain Thane: always take {SPELL:107574}. {SPELL:6343} instead of {SPELL:190411}. {SPELL:435222} whenever it lights up; do not let 2 pile up."

4. **Extra (A noemde dit niet) — Odyn's Fury bij single target.**
   - Wowhead Slayer single target: Odyn's Fury nr. 3 buiten cooldowns, nr. 7 tijdens cooldowns. GEMETEN. Icy Veins single target buiten cooldowns noemt Odyn's Fury ook. GEMETEN.
   - De kaart noemt Odyn's Fury alleen bij AOE. Een beginner denkt dan misschien: alleen bij groepen. AFGELEID.
   - Method noemt het nergens, en het is een talent. Daarom geen TWIJFEL, alleen een noot.
   - Optioneel voor S4 (quizAnswer [4] = 5308 blijft goed, want die staat er vast in): "{SPELL:5308} when it lights up or the target is almost dead. {SPELL:385059} on cooldown if you have it. Nothing else ready? {SPELL:190411}."

## Antwoorden op de vragen uit de opdracht

**Klopt de volgorde S1-S4 nog met de gidsen?** Ja, als beginnersvolgorde.
- S1 Recklessness (+ Avatar): nr. 1 bij Method (Slayer en Thane), Wowhead (buiten cooldowns) en Icy Veins. GEMETEN.
- S2 Rampage met voorwaarde: nr. 2 bij Method ("if not Enraged or 100+ Rage"), Wowhead ("over 100 rage or if Enrage is about to expire") en Icy Veins. GEMETEN.
- S3 en S4: de gidsen mengen Execute, Raging Blow, Bloodthirst en Rampage door elkaar. Bij Slayer staat Execute hoger (Method nr. 4 en 6, Wowhead nr. 4). Bij Thane lager (Wowhead nr. 9). GEMETEN. S4 zegt "when it lights up", dus de speler drukt hem op het goede moment. AFGELEID OK.
- Whirlwind als laatste opvuller: Wowhead "Whirlwind when nothing else is available", Icy Veins idem, Method Slayer laatste plek. GEMETEN.

**S2 en MISTAKE kloppen?** Ja.
- S2: zie hierboven. "Almost full" voor "meer dan 100 Rage" is AFGELEID. Het maximum van de Rage-balk heb ik NIET gemeten.
- MISTAKE: Icy Veins "Rampage when over 100 Rage or if Enrage is about to expire" en "maintaining a high uptime is paramount". Wowhead "Enrage is constantly maintained". GEMETEN.

**Thunder Blast "do not let 2 pile up"?** Klopt.
- Max 2 ladingen: tooltip 435607 "stacking up to 2". GEMETEN.
- Wowhead: "Thunder Blast is only prioritized when it has two stacks available in order to prevent overcapping." GEMETEN. Method: "Thunder Blast (With 2 charges of Thunder Blast)" nr. 4. Icy Veins: "Cast Thunder Blast with 2 stacks". GEMETEN.
- "Whenever it lights up" is iets ruimer dan de gidsen. Maar Thunder Blast staat bij Wowhead Thane buiten cooldowns op nr. 5, boven Rampage en Bloodthirst. GEMETEN. Voor een beginner OK. AFGELEID.

**Mist er een belangrijke knop?** Nee, niet echt.
- Avatar staat in S1, Bladestorm in HERO1, Thunder Blast en Thunder Clap in HERO2. GEMETEN (kaart).
- Odyn's Fury bij single target: zie noot 4 (optioneel).
- Wrecking Throw: Wowhead "extremely small damage optimization, which may be skipped". GEMETEN. Niet nodig.
- Onslaught (315720) staat in geen enkele 12.1.7-lijst die ik las. GEMETEN voor die drie lijsten; dat het in het spel nutteloos is: NIET gemeten.

**Zijn de "lights up"-zinnen meetbaar?** Ja, beide.
- Execute (S4, W4, HERO1): overlay-rij 3853, aura 280776 (Sudden Death), IconHighlightSpellClassMask_0 = 536870912, OverlayFileDataID = 0. Dus: knop gloeit, geen schermplaatje. GEMETEN. Dat het om de Execute-knop gaat: SpellEffect van 280776 heeft aura 408 naar 5308 en 280735. GEMETEN. Dat het mask precies Execute raakt: AFGELEID (tabel SpellClassOptions zit niet in de cache).
- Thunder Blast (HERO2): overlay-rij 4471, aura 435615, mask_0 = 128, OverlayFileDataID = 0. Knop gloeit, geen schermplaatje. GEMETEN. SpellEffect van 435615: aura 332 met mask 128 en basis 435222. Thunder Clap wordt dus Thunder Blast op dezelfde knop. GEMETEN.
- Geen van beide geeft een plaatje midden op het scherm. De kaart zegt ook alleen "lights up". Klopt.

## Per sleutel (mijn eigen oordeel, gevormd vóór ik A las)

**IDEA — OK.** Rampage maakt je Enraged (tooltip 184367/184361). Enrage hoog houden is de kern (Icy Veins "maintaining a high uptime is paramount", Wowhead "maximizing Enrage uptime"). GEMETEN.

**S1 — OK.** Recklessness nr. 1, Avatar mee "if talented" (Method), "may be macroed together" (Wowhead). Avatar is een keuze met Bladestorm, dus "if you have it" klopt. GEMETEN.

**S2 — OK.** Zie boven. GEMETEN, met "almost full" AFGELEID.

**S3 — OK.** Bloodthirst en Raging Blow geven Rage (tooltips). Reckless Abandon (396749) is een talent en maakt er Bloodbath (335096) en Crushing Blow (335097) van tijdens Recklessness (tooltip, SpellEffect 1719 aura 332, Wowhead "Bloodbath automatically replaces Bloodthirst during Recklessness while Reckless Abandon is talented"). GEMETEN.

**S4 — OK.** Execute onder 20% en gloeit door Sudden Death. Whirlwind als opvuller. GEMETEN. Bij Thane is Thunder Clap de opvuller; dat staat in HERO2. AFGELEID.

**AOE — OK, met noot 1 en 2.** Icy Veins multitarget "1. Cast Whirlwind if Improved Whirlwind is not active 2. Cast Odyn's Fury". Wowhead AoE Slayer nr. 1 Whirlwind. GEMETEN.

**MISTAKE — OK.** Zie boven. GEMETEN.

**HERO1 — TWIJFEL.** Zie de Uitslag.
- "Right after a Rampage": Icy Veins "preferably immediately after a fresh Rampage", Wowhead "Rampage as much as possible immediately before using Bladestorm", Method opener "Rampage, Bladestorm". GEMETEN.
- "Execute every time it lights up": Icy Veins zegt dat Sudden Death 2 keer stapelt en "should not be delayed unnecessarily". GEMETEN. Voor een beginner is "elke keer" veilig. AFGELEID.

**HERO2 — OK, met noot 3.** "Thunder Clap instead of Whirlwind": Icy Veins "Mountain Thane effectively replaces Whirlwind with Thunder Clap"; Wowhead Thane-lijsten eindigen met Thunder Clap; tooltip Crashing Thunder 436707 (Improved Whirlwind werkt ook op Thunder Clap). GEMETEN.

**W1 — OK.** Recklessness: Rage +50%, crit +20%, 1,5 min. Avatar: +20% schade bij Fury. GEMETEN (tooltips). "Press them together": Wowhead "may be macroed together". GEMETEN.

**W2 — OK.** Rampage 4 slagen, 80 Rage, geeft Enrage. Enrage +11% schade, 4 s. GEMETEN (tooltips). "Rage boven een volle balk gaat verloren": AFGELEID (Wowhead "Avoid wasting Rage" staat er wel, GEMETEN, maar niet letterlijk deze regel).

**W3 — OK.** Bloodthirst heelt 3% en 30% kans op Enrage. Reckless Abandon-vormen. GEMETEN (tooltips).

**W4 — OK.** Execute normaal onder 20%. Met Sudden Death (29725, Fury-tekst) op elk doel. GEMETEN (tooltip). Whirlwind vult gaten. GEMETEN (gidsen).

**WAOE — OK, met noot 1.** Improved Whirlwind: volgende 4 slagen raken tot 4 extra doelen voor 65%. Odyn's Fury: alle vijanden binnen 12 yd, bloeding, "Enrages you". GEMETEN (tooltips).

**TERMS — OK.** Enrage +11%, 4 s. Rampage altijd, Odyn's Fury ook, Bloodthirst 30%. GEMETEN (tooltips; Icy Veins "Odyn's Fury and Fresh Meat automatically trigger Enrage").

## Bronnen

| Bron | Datum op de bron | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Fury Warrior rotatie (Archimtiros) | "Last Updated Nov 30, 2026", "Reviewed for Patch 12.1.7" | Lijsten single target en multitarget, Bladestorm-, Avatar-, Odyn's Fury- en Thane-tips |
| Icy Veins, Fury Warrior talents | "Last Updated Nov 30, 2026"; changelog 25 aug "Adjusted Mountain Thane talents" | Slayer voor single target, Thane voor multi-target; Improved Whirlwind alleen nuttig bij groepen |
| Method, Fury Warrior playstyle-and-rotation (Danwarr) | "Patch 12.1.7, Last Updated: 10th Dec, 2026" | Lijsten Slayer en Thane, opener, Bladestorm "Use on cooldown", max 15 s wachten |
| Method, Fury Warrior talents | "Last Updated: 10th Dec, 2026" | Storm Surge, Capacitance, Unrelenting Onslaught, Unhinged |
| Wowhead, Fury Warrior rotatie (Archimtiros) | "Updated: 2026/10/13", Midnight Season 2 | Lijsten per hero-boom, AoE met Improved Whirlwind, opener-noten (Odyn's Fury, Thunder Blast bij 2), Major Cooldowns, Advanced Tips |
| nether.wowhead.com tooltips | geen datum; opgehaald 14 dec 2026 | Tooltips van alle spells hierboven |
| DB2-cache 12.1.7.71423 | build 12.1.7.71423 | SpellName, SpellEffect, SpellActivationOverlay, TraitDefinition, SpecializationSpells |

## Niet gemeten

- Het maximum van de Rage-balk.
- Of het overlay-mask 536870912 precies de Execute-knop raakt (SpellClassOptions zit niet in de cache). De aura-408-koppeling naar 5308 is wel gemeten.
- Bij welke Wowhead-opener-tab de Odyn's Fury-noot hoort (AFGELEID uit de volgorde).
- Of Method-builds Odyn's Fury nemen (alleen importcodes).
- Niets in het spel zelf getest.

## A vs B

| Sleutel | A | B | Eens? |
|---|---|---|---|
| IDEA | OK | OK | ja |
| S1 | OK | OK | ja |
| S2 | OK | OK | ja |
| S3 | OK | OK | ja |
| S4 | OK | OK (noot 4: Odyn's Fury bij single target, optioneel) | ja; noot is nieuw van B |
| AOE | OK met noot | OK met noot 1 en 2 | ja; B voegt toe dat Wowhead Odyn's Fury wel in de Thane-opener gebruikt |
| MISTAKE | OK | OK | ja |
| HERO1 | TWIJFEL | TWIJFEL | ja, zelfde voorstel; B noemt ook het tegengeluid (Wowhead-lijsten zetten Bladestorm onder "During Cooldowns") |
| HERO2 | OK met noot | OK met noot 3 | ja; B geeft een iets andere optionele zin |
| W1 | OK | OK | ja |
| W2 | OK | OK | ja |
| W3 | OK | OK | ja |
| W4 | OK | OK | ja |
| WAOE | OK met noot | OK met noot 1 | ja |
| TERMS | OK | OK | ja |

Beslissing op de punten van A:
- **HERO1:** eens. "Early in Recklessness is best" (Icy Veins) en "on cooldown" (Method, Wowhead, Icy Veins) gaan samen in A's zin. Neem A's voorstel over.
- **AOE/WAOE Improved Whirlwind:** eens dat het OK is voor de aangeraden AoE-build.
- **AOE Odyn's Fury bij Thane:** eens dat het geen fout is. Nieuw: Wowhead gebruikt het in de Thane-opener, maar zet het niet in de Thane-lijsten. "If you have it" is een veilige, optionele toevoeging.
- **HERO2 Avatar:** eens. Nodig voor Thane (Icy Veins, Wowhead), maar S1 dekt het. Optioneel.
