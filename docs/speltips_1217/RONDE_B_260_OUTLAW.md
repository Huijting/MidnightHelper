# Ronde B - Outlaw Rogue (spec 260) - speelkaart-controle 12.1.7

Gemaakt: 14 dec 2026, door de ronde-B-helper (Opus). Alleen gelezen en gemeten, niets aan code of locales veranderd.
Ronde A heb ik pas gelezen toen dit oordeel al klaar was (zie de tabel "A vs B" onderaan).

Gecontroleerd: `Locales/enUS.lua` regels 2302-2316 (`PLAYCARD_260_*`) en `Modules/PlayCards.lua` regels 257-264.

## Bronnen

| Code | Bron | URL | Datum op de pagina |
|---|---|---|---|
| ICY-R | Icy Veins, Outlaw Rotation, Cooldowns and Abilities, "12.1.7" | https://www.icy-veins.com/wow/outlaw-rogue-pve-dps-rotation-cooldowns-abilities | Last Updated: Nov 30, 2026 |
| ICY-T | Icy Veins, Outlaw Spec, Builds and Talents, "12.1.7" | https://www.icy-veins.com/wow/outlaw-rogue-pve-dps-spec-builds-talents | Last Updated: Nov 30, 2026 |
| ICY-G | Icy Veins, Outlaw Spell List and Glossary, "12.1.5" | https://www.icy-veins.com/wow/outlaw-rogue-pve-dps-spell-summary | Last Updated: Oct 12, 2026 |
| ICY-P | Icy Veins, Outlaw PvP Rotation and Playstyle, "12.1.5" | https://www.icy-veins.com/wow/outlaw-rogue-pvp-rotation-and-playstyle | Last Updated: Oct 12, 2026 |
| MET-R | Method, Outlaw Playstyle and Rotation, "Patch 12.1.7" | https://www.method.gg/guides/outlaw-rogue/playstyle-and-rotation | Last Updated: 5th Dec, 2026 |
| MET-T | Method, Outlaw Talents, "Patch 12.1.7" | https://www.method.gg/guides/outlaw-rogue/talents | Last Updated: 5th Dec, 2026 |
| WH-R | Wowhead, Outlaw Rotation Guide - Midnight (JustGuy) | https://www.wowhead.com/guide/classes/rogue/outlaw/rotation-cooldowns-pve-dps | Updated: 2026/10/19 |
| WH-A | Wowhead, Outlaw Abilities and Talents Guide (JustGuy) | https://www.wowhead.com/guide/classes/rogue/outlaw/abilities-talents-pve-dps | Updated: 2026/10/13 |
| TT | Wowhead tooltip-JSON (live) | https://nether.wowhead.com/tooltip/spell/<id> | geen datum op de pagina; opgehaald 14 dec 2026 |
| WIKI | Warcraft Wiki, Roll the Bones (lijst "Patch 12.0.0") | https://warcraft.wiki.gg/wiki/Roll_the_Bones | geen paginadatum |

Let op: Icy Veins gaf zonder extra parameter nog de oude versie van 12 Oct 2026 (12.1.5). Pas met een cache-parameter
(`?area=1217`) kwam de versie van 30 Nov 2026 (12.1.7). Wowhead-rotatie (19 Oct) heeft twee lijsten via een
hero-schakelaar; dat de eerste Trickster is en de tweede Fatebound is AFGELEID uit de volgorde, en past bij ICY-T
("only small differences to the CP threshold at which Fatebound casts Dispatch").

## Kort oordeel

| Sleutel | Oordeel |
|---|---|
| IDEA | OK |
| S1 | OK |
| S2 | OK (met noot) |
| S3 | OK |
| S4 | TWIJFEL - alleen het woord "lit up"; de getallen kloppen |
| AOE | OK |
| MISTAKE | OK |
| HERO1 | OK |
| HERO2 | OK |
| W1 | OK |
| W2 | OK |
| W3 | OK |
| W4 | TWIJFEL - alleen "lights up"; de rest klopt |
| WAOE | OK |
| TERMS | OK |

Geen FOUT gevonden. Twee keer TWIJFEL, allebei over dezelfde vraag: gloeit de Pistol Shot-knop in 12.1.7 echt op bij
Opportunity? Dat heb ik niet in een 12.1.7-bron gezien.

## Per sleutel

### IDEA - OK
Tekst: "A fast pirate: hit quickly and spend Combo Points fast, and your cooldowns come back sooner."
- Restless Blades: 1 s cooldown-verkorting per verbruikte Combo Point. GEMETEN, ICY-R (30 Nov 2026).
- ICY-T (30 Nov 2026): "a spec with no major cooldowns ... instead providing high sustained DPS". De pirate-toon is smaak. AFGELEID dat het klopt.

### S1 - OK
Tekst: AR when ready (Improved AR: at few CP). Then KS at 6 or more. Blade Rush on cooldown. Those and BtE on cooldown? Preparation.
- AR bij weinig punten: ICY-R "Use Adrenaline Rush on cooldown, at low Combo Points." MET-R en WH-R: "Cast Adrenaline Rush on cooldown at 2 or fewer combo points, followed by Killing Spree." GEMETEN.
- Improved AR (TT 395422): "Generate full combo points when you gain Adrenaline Rush." GEMETEN. Dus de haakjes-zin klopt.
- KS bij 6+: ICY-R "Use Killing Spree on cooldown, at 6+ Combo Points. Always make sure to cast it while Supercharger is active." GEMETEN.
- Blade Rush on cooldown: ICY-R "Use Blade Rush on cooldown as if it were a regular builder." MET-R/WH-R: "Cast Blade Rush on cooldown." GEMETEN.
- Preparation: MET-R "Cast Preparation whenever Between The Eyes, Adrenaline Rush, Killing Spree, and Blade Rush are on cooldown." GEMETEN; de kaart zegt precies dit. TT 1277933 (samengevat): reset AR, BtE, Blade Flurry, Blade Rush en Killing Spree, 4 min cooldown. GEMETEN.
- Noot: WH-R (Trickster) noemt Blade Rush niet bij Preparation, ICY-R noemt KS niet. Kaart volgt Method. Geen fout.

### S2 - OK (met noot)
Tekst: "RtB on cooldown. Only skip it when your current roll is stage 2 or higher. Stage 3 or higher? KIR keeps it going."
- ICY-R: "Use Roll the Bones on cooldown unless you are already in Stage 2 or higher." GEMETEN.
- MET-R: "Cast Roll The Bones on cooldown if at stage 1 or less." GEMETEN.
- KIR: MET-R "Cast Keep It Rolling if you have a stage 3 or higher Roll The Bones active." ICY-R "Use Keep It Rolling when you are in Stage 3. If your next Roll the Bones is unlikely to be used alongside Loaded Dice, you can KIR at Stage 2 as well." WH-R (Trickster-lijst): "stage 3 or higher". GEMETEN.
- TT 381989 (samengevat): KIR verlengt RtB met 30 s, 6 min cooldown. GEMETEN.
- Noot 1: WH-R zegt bij beide lijsten ook "While Loaded Dice is active, recast at stage 2 or less." De kaart laat dat weg. Dat is een kleine optimalisatie, geen fout voor een beginner. AFGELEID.
- Noot 2: WH-R (Fatebound-lijst) zegt KIR al bij "stage 2 or higher". Een Fatebound-speler die de kaart volgt (pas bij 3+) doet niets fout volgens ICY-R en MET-R. AFGELEID.

### S3 - OK
Tekst: "6 or more Combo Points: BtE when ready, otherwise Dispatch."
- ICY-R: "Cast Between the Eyes on cooldown with 6+ CP." MET-R/WH-R: "Cast Between The Eyes at 6 or more combo points." en "Cast Dispatch at 6 or more combo points." GEMETEN.
- Fatebound gebruikt Dispatch al bij 5; dat staat in HERO2. GEMETEN (WH-R Fatebound-lijst).
- Noot: MET-R/WH-R hebben ook "Cast Dispatch with the 4-set bonus active." Tier-set; terecht weggelaten op een beginnerskaart. AFGELEID.

### S4 - TWIJFEL (alleen "lit up")
Tekst: "Build with SS. PS lit up: with FtH fire it at 6 stacks, or at 3 with few Combo Points."
- Getallen: ICY-R "Cast Pistol Shot if you have 6 stacks of Opportunity. If you have 3 stacks, use it at 1-3 CPs only." MET-R en WH-R: "Opportunity has 6 stacks" / "Opportunity has 3 stacks, and you are at 1-3 combo points." GEMETEN. "Build with SS": MET-R "Cast Sinister Strike at 5 or fewer combo points." GEMETEN.
- FtH (TT 381846): "When you gain Opportunity, gain 1 additional charge. Max 6 charges. Pistol Shot consumes 1 additional charge of Opportunity to fire 1 additional bullet." GEMETEN.
- "Lit up" (de gloed op de Pistol Shot-knop): NIET gemeten voor 12.1.7. Wat ik wel zag:
  - mmo-champion, 21 jul 2016 (Legion), https://www.mmo-champion.com/threads/2032251-Pistol-Shot-No-visual-clue : "I get the gunshot sound and the icon being highlighted when the proc is up." en "a golden box moving around my icon". GEMETEN, maar tien jaar oud.
  - Blizzard EU-forum, 22 mei 2023, https://eu.forums.blizzard.com/en/wow/t/pistol-shot-opportunity-trigger/449540 : "difficult to notice the trigger" / "Personally i think is very noticeable". GEMETEN, oud, zegt niet precies wat er gloeit.
  - Geen enkele 12.1.7-gids zegt dat de knop gloeit; ze zeggen alleen "Opportunity proc" (ICY Easy Mode 30 Nov 2026: "Pistol Shot when you have an Opportunity proc"). Een lege zoektocht bewijst niets.
- Meetbaar? Ja, in de client. Twee manieren (AFGELEID, API-naam in 12.1.7 zelf nog controleren):
  1. Rob speelt Outlaw op een dummy en kijkt of de Pistol Shot-knop gaat gloeien zodra Opportunity er is.
  2. `/etrace`, filter op `SPELL_ACTIVATION_OVERLAY_GLOW_SHOW`, en kijken of daar spellID 185763 langskomt.
- Als het gloeit: de tekst klopt. Als het niet gloeit: een beginner wacht op een gloed die nooit komt. Daarom TWIJFEL.
- Voorstel (alleen nodig als de gloed niet bevestigd wordt; werkt in beide gevallen):
  `"Build with {SPELL:193315}. Have the {SPELL:195627} buff? With {SPELL:381846} fire {SPELL:185763} at 6 stacks, or at 3 with few Combo Points."`
  - Onderbouwing: TT 195627 heeft een buff-deel ("Opportunity Your next Pistol Shot costs 50% less Energy and deals 100% increased damage. 12 seconds remaining") met icoon `ability_rogue_pistolshot`. GEMETEN. Dat de buff het aantal stacks als getal toont is AFGELEID (zo werken stapelende buffs).

### AOE - OK
Tekst: "Blade Flurry when 2 or more enemies are close: your hits then also hit them."
- MET-R en WH-R: "Blade Flurry if there are 2 or more targets in range." ICY-R: "use BF on cooldown whenever there is a second target in cleave range". GEMETEN.

### MISTAKE - OK
Tekst: "Sitting on full Combo Points: every finisher makes your cooldowns come back faster, so spend them right away."
- Restless Blades 1 s per CP: ICY-R. GEMETEN. Max CP 7 (zie TERMS) en de finishers gaan al bij 6+. Wie op vol zit, verspilt dus. AFGELEID.

### HERO1 - OK
Tekst: "Trickster (best this season): after 4 Unseen Blade hits, Dispatch turns into Coup de Grace. Press it right away: it counts as 5 extra Combo Points, so your cooldowns come back sooner too."
- "Best this season": ICY-T (30 Nov 2026): "Trickster is the recommended build for virtually all content", Fatebound "~5%" lager. MET-T (5 Dec 2026): "Going into Season 2, the best overall Hero Talent for all content is Trickster by about 5%." GEMETEN.
- TT 441776 Coup de Grace: "After 4 strikes with Unseen Blade, your next Dispatch will be performed as a Coup de Grace, functioning as if it had consumed 5 additional combo points". GEMETEN.
- "Press it right away": ICY-R "These additional CP count towards our cooldown reduction from Restless Blades, so you will want to use this as soon as possible." GEMETEN.

### HERO2 - OK
Tekst: "Fatebound: nothing extra to press, coins flip on their own. Use Dispatch already at 5 Combo Points."
- TT 452536 Hand of Fate: "Flip a Fatebound Coin each time a finishing move consumes 5 or more combo points." GEMETEN.
- MET-T (5 Dec 2026): "every time you cast a finisher, you flip a coin ... All of this happens automatically and doesn't interfere with the base rotation." GEMETEN.
- Dispatch bij 5: WH-R (Fatebound-lijst) "Dispatch at 5 or more combo points"; ICY-R noemt ook "5+ CP" voor Dispatch; ICY-T "only small differences to the CP threshold at which Fatebound casts Dispatch". GEMETEN.
- Past bij Hand of Fate: een Dispatch bij 5 flipt nog net een munt. AFGELEID.

### W1 - OK
- TT 13750 (samengevat): +75% Energy-regen, +50 max Energy, +20% attack speed, 15 s, 3 min cooldown. "Energy refill much faster and your attacks quicker" klopt. GEMETEN.
- Improved AR vult je punten (TT 395422). GEMETEN. "Press it with few points or the extra ones are lost": AFGELEID uit "full combo points" + max 7.
- Supercharger (TT 470347, samengevat): AR geeft 1 supercharged CP; een schadelijke finisher die hem gebruikt telt extra punten. GEMETEN. "KS spent with a charged point hits harder": TT 51690 "Each combo point spent above ... increases damage by 15%". GEMETEN. ICY-R: "Always make sure to cast it while Supercharger is active." GEMETEN.
- Noot: WH-R zegt dat BtE de Supercharger krijgt als BtE en KS tegelijk klaar zijn. Detail; de kaart zegt niet "alleen KS". Geen fout. AFGELEID.

### W2 - OK
- "4 stages, each stage also has everything below it": WH-R "Each stage gives you a bonus alongside all the previous stages." TT 1214909 "1 set or better ... 2 sets or better ... 3 sets or better ... Jackpot". GEMETEN.
- Namen "One of a Kind" (stage 1) en "Double Trouble" (stage 2): ICY-P (12.1.5, 12 Oct 2026): "1. One of a Kind 2. Double Trouble 3. Triple Threat 4. Jackpot". WIKI (Patch 12.0.0): "One of a Kind: Sinister Strike has a 20% increased chance to strike twice ... Double Trouble: Add Sinister Strike and Ambush generate 1 additional combo points". GEMETEN. (Noot: de live tooltip zelf noemt de namen niet; de buffs wel.)
- "From stage 2 on, SS gives an extra Combo Point": ICY-R "Sinister Strike and Ambush generate 1 additional combo points". GEMETEN.
- "A new roll throws the old one away": ICY-P "You can only have one buff active at a time." GEMETEN. Dat een nieuwe worp de oude dus vervangt is AFGELEID.
- "Roll only when you have none or just stage 1": MET-R "if at stage 1 or less". GEMETEN.

### W3 - OK
- TT 315341 (samengevat): finisher, 45 s cooldown, geeft een kleine schadebuff (+4%), duur 4 s bij 1 CP tot 16 s bij 7 CP. "Hits hard, then all your damage a little higher; more CP make it last longer" klopt. GEMETEN.
- "Dispatch is the plain finisher for when BtE is still waiting": ICY-R/MET-R volgorde BtE boven Dispatch. GEMETEN.

### W4 - TWIJFEL (alleen "lights up")
- "SS sometimes strikes twice": TT 193315 "Opportunity: Has a 30% chance to hit an additional time and make your next Pistol Shot cost 30% less Energy and deal 30% increased damage". GEMETEN. (Noot: TT 195627 zegt "50% less Energy and deals 100% increased damage". Twee tooltips met andere getallen; de kaart noemt geen getal, dus geen probleem.)
- "Cheaper, harder shot that also gives Combo Points": TT 195627 + Quick Draw TT 196938 "Each charge of Opportunity consumed by Pistol Shot generates 1 combo point." GEMETEN.
- "With FtH up to 6; more are lost, so fire at 6": TT 381846 "Max 6 charges". GEMETEN. "More are lost" AFGELEID.
- "One shot gives a lot of points, so at 3 fire it only when you have few": ICY-R "every Opportunity PS you cast generated 4 Combo Points" en de 1-3 CP-regel. GEMETEN.
- "Lights up": zelfde twijfel als S4.
- Voorstel (alleen nodig als de gloed niet bevestigd wordt):
  `"{SPELL:193315} sometimes strikes twice and gives you {SPELL:195627}: your next {SPELL:185763} is cheaper, hits harder and gives Combo Points. With {SPELL:381846} you can save up to 6; more are lost, so fire at 6. One shot gives a lot of points, so at 3 fire it only when you have few."`

### WAOE - OK
- TT 13877 (samengevat): raakt tot 5 vijanden dichtbij, daarna 10 s lang tot 4 extra vijanden voor 28%. "Every hit also hits a few enemies around you, for a short while" klopt. GEMETEN.
- ICY-R: "the source of Blade Flurry cleave is you, not the target." GEMETEN.
- TT 381878 Deft Maneuvers (samengevat): 1 CP per geraakt doel bij het casten. ICY-G: "it generates 1 Combo Point per target hit when cast." GEMETEN.

### TERMS - OK
- "You hold 5, or 7 with talents": ICY-G (12 Oct 2026): Devious Stratagem "Stacks with Deeper Stratagem for a total of 7 maximum CP." WH-A (13 Oct 2026): Deeper Stratagem in de class-boom, Devious Stratagem in de Outlaw-boom, elk "+1 max combo points". TT 193531 en TT 394321: "Gain 1 additional max combo point. Your finishing moves that consume more than 5 combo points ...". GEMETEN. Basis 5: Warcraft Wiki "Combo point": "The maximum amount of combo points a player can normally have is 5". GEMETEN.
- "Finishers spend them all": Warcraft Wiki "Combo point": "using a finishing moves will consume all available combo points." GEMETEN.
- "Cooldowns back sooner, a bit for each point": Restless Blades 1 s per CP, ICY-R. GEMETEN.

## Niet-tekst-noten (geen oordeel gevraagd, wel gezien)
- `PlayCards.lua` regel 259: `source = "Icy Veins 12 Oct · Method 18 Oct · Wowhead 19 Oct 2026"` en `why.checked = "2026-11-09"`, `interface = 120105`. De 12.1.7-bronnen zijn nu Icy 30 Nov 2026 en Method 5 Dec 2026. De inhoud van de kaart verandert daardoor niet. Bijwerken van de bronregel is een keuze voor de bouwchat. AFGELEID.
- `quizAnswer` (51690 / 1214909 / 315341) heb ik niet gecontroleerd: de quizvragen vallen buiten de opdracht.

## A vs B

RONDE_A_260_OUTLAW.md gelezen op 14 dec 2026, nadat het oordeel hierboven al vaststond. Uitkomst A: 15 OK, 0 FOUT, 0 TWIJFEL.

| Sleutel | A | B | Verschil |
|---|---|---|---|
| IDEA, S1, S2, S3, AOE, MISTAKE, HERO1, HERO2, W1, W2, W3, WAOE, TERMS | OK | OK | Geen verschil in oordeel. |
| S4 | OK ("lit up" niet gemeten) | TWIJFEL | Zelfde feit, ander label. Beide vinden: de gloei van Pistol Shot bij Opportunity is voor 12.1.7 nergens in een bron gezien. A laat de zin staan, B stelt een zin voor die alleen over de buff praat. |
| W4 | OK | TWIJFEL | Idem ("lights up"). |

Extra punten:

| Punt | A | B | Oordeel |
|---|---|---|---|
| 12.2 haalt Keep It Rolling weg (S2, laatste zin) | Genoemd, WH-N 3 dec 2026 | Nagemeten op 14 dec 2026 in WH-N (https://www.wowhead.com/news/midnight-season-3-class-changes-patch-12-2-ptr-development-notes-384070, "PTR", Squishei): "Better Lucky Than Good replaces Keep It Rolling in the talent tree." en "The following talents have been removed: Keep It Rolling, Dancing Steel". GEMETEN. | Eens met A. Geldt niet voor 12.1.7 live; pas bij 12.2 moet de KIR-zin uit S2 (en de 12.2-wijzigingen in Ruthlessness, Ace Up Your Sleeve, Cut to the Chase en Blade Flurry opnieuw bekeken). |
| Tier set 4-set | Noemt het meningsverschil (Icy "no effect", Method/Wowhead "Dispatch with the 4-set") | Vond weglaten terecht | Zelfde oordeel: de kaart noemt de set niet. Terechte aanvulling van A. |
| Opportunity-tooltip 193315 (30%/30%) tegen 195627 (50%/100%) | Niet genoemd | Genoemd | Alleen B. Geen gevolg: de kaart noemt geen kansgetal. |
| Coup de Grace-tooltip | TT 441423 | TT 441776 | Zelfde tekst; geen gevolg. |
| Loaded Dice bij S2 | Niet genoemd | Noot | Alleen B; geen tekstwijziging nodig. |
| Fatebound en KIR "stage 3 or higher" | Nuance genoemd (WH-R stage 2+) | Nuance genoemd | Eens. |
| Bronregel PlayCards.lua (12 Oct / 18 Oct / 19 Oct) | Bijwerken | Bijwerken | Eens. Voorstel A: "Icy Veins 30 Nov · Method 5 Dec · Wowhead 19 Oct 2026". |

Waar B het oneens is met A: alleen het label bij S4 en W4. B vindt dat een niet-gemeten bewering over iets wat de speler op zijn scherm moet zien (de gloei) niet OK kan heten zolang niemand het in 12.1.7 heeft gezien. Meten kan Rob op een dummy, of met `/etrace` op `SPELL_ACTIVATION_OVERLAY_GLOW_SHOW` voor spellID 185763 (AFGELEID).
