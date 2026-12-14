# Ronde A: speelkaart 260 Outlaw Rogue, gecheckt tegen 12.1.7

Datum: 14 dec 2026. Gedaan door een ronde-A-hulp. Ik heb alleen gelezen, niets aan code of locale veranderd.
Gelezen in de repo: `Locales/enUS.lua` regels 2302-2316 en `Modules/PlayCards.lua` regels 257-264.

## Uitkomst in het kort

- 15 sleutels gecheckt: **15 OK, 0 FOUT, 0 TWIJFEL**.
- Alle 15 spell-id's op de kaart bestaan nog en hebben de naam die de kaart bedoelt (GEMETEN, tooltips 14 dec 2026).
- `quizAnswer` (`[1]=51690, [2]=1214909, [3]=315341`) hoeft niet te veranderen.
- HERO1 "Trickster (best this season)" klopt nog in 12.1.7. Icy Veins (30 nov) en Method (5 dec) zeggen het allebei (GEMETEN).
- Waarschuwing voor later: in patch 12.2 (nu op de PTR) verdwijnt Keep It Rolling. Dan moet S2 anders. Zie het eind van dit verslag.

## Bronnen (met datum op de pagina)

Ik heb de gidsen opgehaald met Exa en een cache-buster (`?patch=12.1.7`). Zonder die buster kreeg ik de oude versie van 12 okt.

| Code | Bron | URL | Datum op de pagina |
|---|---|---|---|
| IV-R | Icy Veins Outlaw rotation | https://www.icy-veins.com/wow/outlaw-rogue-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026", changelog "30 Nov. 2026: Reviewed for Patch 12.1.7." |
| IV-T | Icy Veins Outlaw talents/builds | https://www.icy-veins.com/wow/outlaw-rogue-pve-dps-spec-builds-talents | Last Updated Nov 30, 2026 (12.1.7) |
| IV-S | Icy Veins Outlaw spell list | https://www.icy-veins.com/wow/outlaw-rogue-pve-dps-spell-summary | Oct 12, 2026 (12.1.5), alleen gebruikt voor "7 Combo Points" |
| IV-P | Icy Veins Outlaw PvP rotation | https://www.icy-veins.com/wow/outlaw-rogue-pvp-rotation-and-playstyle | Oct 12, 2026 (12.1.5), alleen gebruikt voor de namen van de RtB-buffs |
| ME-R | Method Outlaw playstyle and rotation | https://www.method.gg/guides/outlaw-rogue/playstyle-and-rotation | Patch 12.1.7, "Last Updated 5th Dec 2026" |
| ME-T | Method Outlaw talents | https://www.method.gg/guides/outlaw-rogue/talents | 5 dec 2026 (12.1.7) |
| WH-R | Wowhead Outlaw rotation | https://www.wowhead.com/guide/classes/rogue/outlaw/rotation-cooldowns-pve-dps | "Updated: 2026/10/19". Er is geen nieuwere versie, ook niet bij een verse ophaalbeurt. |
| WH-A | Wowhead Outlaw abilities/talents | https://www.wowhead.com/guide/classes/rogue/outlaw/abilities-talents-pve-dps | "Updated: 2026/10/13" |
| BL | Blizzard, Midnight Pre-Expansion Content Update Notes | https://news.blizzard.com/en-us/article/24244455/midnight-pre-expansion-content-update-notes | 21 jan 2026 |
| WH-N | Wowhead nieuws, 12.2 PTR development notes | https://www.wowhead.com/news/midnight-season-3-class-changes-patch-12-2-ptr-development-notes-384070 | gepubliceerd 3 dec 2026 |
| TT | Wowhead tooltips | https://nether.wowhead.com/tooltip/spell/<id> | opgehaald 14 dec 2026 (de tooltip noemt geen build) |

Over de inhoud van IV-R: de 30-nov-versie is inhoudelijk gelijk aan de 12-okt-versie waar de kaart op leunt (GEMETEN, beide versies gelezen).

## Spell-id's op de kaart

Bron: TT, opgehaald 14 dec 2026. Het veld "name" uit de tooltip heb ik letterlijk gelezen. Bij lange tooltips gaf het
fetch-hulpje alleen een samenvatting van de werking, geen letterlijke tekst. Dat staat erbij.

| id | Naam in tooltip | Klopt met kaart? | Wat de tooltip zegt (kort) |
|---|---|---|---|
| 13750 | Adrenaline Rush | ja (GEMETEN) | 15 sec: Energy regen +75%, max Energy +50, attack speed +20%. 3 min cooldown (samenvatting) |
| 395422 | Improved Adrenaline Rush | ja (GEMETEN) | "Generate full combo points when you gain Adrenaline Rush." (letterlijk) |
| 51690 | Killing Spree | ja (GEMETEN) | finisher, 1 tot 7 CP. CP boven 7 geven elk +15% schade (samenvatting) |
| 271877 | Blade Rush | ja (GEMETEN) | 1 min cooldown, charge + schade rondom (samenvatting) |
| 315341 | Between the Eyes | ja (GEMETEN) | "increasing your damage dealt by 4%. Multiple instances of this bonus can overlap." Duur 4 sec bij 1 punt tot 16 sec bij 7 punten (letterlijk, in stukjes) |
| 1277933 | Preparation | ja (GEMETEN) | 4 min cooldown. Reset AR, BtE, Blade Flurry, Blade Rush en Killing Spree (samenvatting) |
| 1214909 | Roll the Bones | ja (GEMETEN) | "1 set or better ... 2 sets or better: Add increased combo point generation. 3 sets or better ... Jackpot" (letterlijk) |
| 381989 | Keep It Rolling | ja (GEMETEN) | "Increase the remaining duration of your active Roll the Bones combat enhancement by 30 sec." (letterlijk) |
| 2098 | Dispatch | ja (GEMETEN) | finisher, 1 tot 5 CP, met [6] en [7] tussen haken (samenvatting) |
| 193315 | Sinister Strike | ja (GEMETEN) | Opportunity 30%: slaat nog een keer, volgende Pistol Shot 30% goedkoper en 30% sterker. "Awards 1 combo point each time it strikes." |
| 185763 | Pistol Shot | ja (GEMETEN) | 40 Energy, 20 yd, geeft 1 CP, vertraagt 30% (samenvatting) |
| 381846 | Fan the Hammer | ja (GEMETEN) | "When you gain Opportunity, gain 1 additional charge. Max 6 charges." (letterlijk) |
| 13877 | Blade Flurry | ja (GEMETEN) | "causes your single target attacks to also strike up to 4 additional nearby enemies" "for 28% of normal damage for 10 sec." (letterlijk) |
| 470347 | Supercharger | ja (GEMETEN) | Outlaw: Adrenaline Rush laadt een combo point op. Een finisher die dat punt gebruikt, telt alsof hij 2 punten extra uitgaf (samenvatting) |
| 381878 | Deft Maneuvers | ja (GEMETEN) | "Blade Flurry's initial damage is increased by 100% and it generates 1 combo point per target struck" (letterlijk) |

Trickster-id's (de kaart gebruikt ze NIET; alleen ter info als de bouwchat ooit `{SPELL:}` wil):
- 441423 Coup de Grace (talent) en 441146 Unseen Blade: GEMETEN via TT, 14 dec 2026.
- 441776 Coup de Grace, 462239 "Dispatch (Coup de Grace)", 441786 Escalating Blade: gezien als wowhead.com/spell-pagina in
  Exa-zoekresultaten. Die pagina's hebben geen datum. Niet via TT nagemeten.

## Per sleutel

### IDEA: OK
Kaart: "A fast pirate: hit quickly and spend Combo Points fast, and your cooldowns come back sooner."
- IV-R (30 nov 2026), Restless Blades: "1 second per Combo Point consumed by a finisher". GEMETEN.
- "pirate" is sfeer, geen mechaniek. AFGELEID.

### S1: OK
Kaart: AR (met Improved AR bij weinig CP), dan Killing Spree bij 6+, Blade Rush op cooldown, Preparation als alles op cooldown staat.
- IV-R: "Use Adrenaline Rush on cooldown, at low Combo Points." GEMETEN.
- ME-R (5 dec 2026): "Cast Adrenaline Rush on cooldown at 2 or fewer combo points, followed by Killing Spree." GEMETEN.
- TT 395422: "Generate full combo points when you gain Adrenaline Rush." GEMETEN.
- IV-R: "Use Killing Spree on cooldown, at 6+ Combo Points. Always make sure to cast it while Supercharger is active." GEMETEN.
- IV-R: "Use Blade Rush on cooldown as if it were a regular builder (if talented)." ME-R: "Cast Blade Rush on cooldown." GEMETEN.
- ME-R: "Cast Preparation whenever Between The Eyes, Adrenaline Rush, Killing Spree, and Blade Rush are on cooldown." GEMETEN.
  TT 1277933 noemt dezelfde vier plus Blade Flurry. GEMETEN.
- Kleine verschillen, geen fout: IV-R noemt bij Preparation alleen "AR, BtE, and Blade Rush". WH-R (19 okt) laat in de
  Trickster-ST-lijst Blade Rush weg. De kaart volgt Method en de tooltip. AFGELEID.

### S2: OK
Kaart: "Roll the Bones on cooldown. Only skip it when your current roll is stage 2 or higher. Stage 3 or higher? Keep It Rolling keeps it going."
- IV-R: "Use Roll the Bones on cooldown unless you are already in Stage 2 or higher." GEMETEN.
- ME-R: "Cast Roll The Bones on cooldown if at stage 1 or less." GEMETEN.
- IV-R: "Use Keep It Rolling when you are in Stage 3. If your next Roll the Bones is unlikely to be used alongside Loaded Dice, you can KIR at Stage 2 as well." GEMETEN.
- ME-R: "Cast Keep It Rolling if you have a stage 3 or higher Roll The Bones active." GEMETEN.
- Nuance, geen fout: WH-R zegt bij Fatebound "Cast Keep It Rolling if you have a stage 2 or higher". De kaart houdt de
  simpele regel van Method en Icy aan. AFGELEID.

### S3: OK
Kaart: "6 or more Combo Points: Between the Eyes when ready, otherwise Dispatch."
- IV-R: "Cast Between the Eyes on cooldown with 6+ CP." GEMETEN.
- ME-R: "Cast Between The Eyes at 6 or more combo points." en "Cast Dispatch at 6 or more combo points." GEMETEN.
- Fatebound gebruikt 5+ voor Dispatch. Dat staat al in HERO2. AFGELEID.

### S4: OK
Kaart: "Build with Sinister Strike. Pistol Shot lit up: with Fan the Hammer fire it at 6 stacks, or at 3 with few Combo Points."
- IV-R: "Cast Pistol Shot if you have 6 stacks of Opportunity. If you have 3 stacks, use it at 1-3 CPs only." GEMETEN.
- IV-R: "Cast Sinister Strike to generate Combo Points." GEMETEN.
- ME-R en WH-R geven dezelfde regel (6 stacks, of 3 stacks bij 1-3 CP). GEMETEN.
- "lit up" (de knop licht op bij Opportunity): NIET GEMETEN. Dat is een schermdetail. Ronde B kan het nakijken.

### AOE: OK
Kaart: "Blade Flurry when 2 or more enemies are close: your hits then also hit them."
- ME-R: "Blade Flurry if there are 2 or more targets in range..." GEMETEN.
- WH-R: "Cast Blade Flurry if there are 2 or more targets in range." GEMETEN.
- IV-R: "use BF on cooldown whenever there is a second target in cleave range". GEMETEN.
- TT 13877: "causes your single target attacks to also strike up to 4 additional nearby enemies". GEMETEN.

### MISTAKE: OK
Kaart: "Sitting on full Combo Points: every finisher makes your cooldowns come back faster, so spend them right away."
- IV-R, Restless Blades: "1 second per Combo Point consumed by a finisher". GEMETEN.
- ME-R en WH-R: "Cast Sinister Strike at 5 or fewer combo points." (dus niet bouwen als je vol zit). GEMETEN.
- "Spend them right away" volgt uit die twee. AFGELEID.

### HERO1: OK
Kaart: "Trickster (best this season): after 4 Unseen Blade hits, Dispatch turns into Coup de Grace. Press it right away: it counts as 5 extra Combo Points, so your cooldowns come back sooner too."
- "Best this season", nog steeds waar in 12.1.7:
  - IV-T (30 nov 2026): "Trickster is the recommended build for virtually all content." en "Trickster has the upper hand as of now." GEMETEN.
  - ME-T (5 dec 2026): "Going into Season 2, the best overall Hero Talent for all content is Trickster by about 5%." GEMETEN.
- TT 441423 (Coup de Grace): "After 4 strikes with Unseen Blade, your next Dispatch will be performed as a Coup de Grace," "functioning as if it had consumed 5 additional combo points". GEMETEN.
- IV-R: "These additional CP count towards our cooldown reduction from Restless Blades, so you will want to use this as soon as possible." GEMETEN.
- Ter info: ME-T zegt dat Trickster "focused on using Killing Spree to build stacks" is, en dat een talent Pistol Shot
  Unseen Blade laat geven. Dat botst niet met "after 4 Unseen Blade hits". AFGELEID.

### HERO2: OK
Kaart: "Fatebound: nothing extra to press, coins flip on their own. Use Dispatch already at 5 Combo Points."
- ME-T: "every time you cast a finisher, you flip a coin... All of this happens automatically and doesn't interfere with the base rotation." GEMETEN.
- WH-R (19 okt), Fatebound-lijst: "Cast Dispatch at 5 or more combo points." GEMETEN.
- IV-T: "only small differences to the CP threshold at which Fatebound casts Dispatch". GEMETEN.
- IV-R heeft regels voor 5+ CP en 6+ CP. In de scrape zaten de Trickster- en Fatebound-tabbladen door elkaar. Welke regel
  bij welk tabblad hoort, kon ik niet scheiden. Dat 5+ bij Fatebound hoort, haal ik uit WH-R en IV-T. AFGELEID.

### W1: OK
Kaart: AR geeft snellere Energy en snellere aanvallen. Met Improved AR vult het je CP (dus drukken bij weinig punten). Supercharger laadt een punt op en Killing Spree met dat punt slaat harder.
- TT 13750: Energy regen +75%, max Energy +50, attack speed +20% (samenvatting). GEMETEN.
- IV-R: "increases your Energy Regen, maximum Energy, and Attack Speed dramatically". GEMETEN.
- TT 395422: "Generate full combo points when you gain Adrenaline Rush." GEMETEN.
- TT 470347: Outlaw, Adrenaline Rush laadt een combo point op. Een finisher die het gebruikt, telt als 2 extra punten (samenvatting). GEMETEN.
- WH-A (13 okt): "Supercharger - Adrenaline Rush causes your next finisher to spend two additional combo points." GEMETEN.
- TT 51690: elk CP boven 7 geeft Killing Spree +15% schade (samenvatting). GEMETEN.
- IV-R: "Always make sure to cast it while Supercharger is active." GEMETEN.
- "hits harder" volgt uit Supercharger (+2 punten) plus de Killing Spree-tooltip. AFGELEID.

### W2: OK
Kaart: RtB geeft een bonus in 4 stages, elke stage heeft alles eronder. Vanaf stage 2 (Double Trouble) geeft Sinister Strike een extra CP. Een nieuwe roll gooit de oude weg, dus alleen rollen bij geen roll of stage 1 (One of a Kind).
- IV-R: "you will also receive all the buffs of the previous stages". GEMETEN.
- IV-R: "Stage 2 Sinister Strike and Ambush generate 1 additional combo points and deal 15% increased damage." GEMETEN.
- BL (21 jan 2026): "One of a Kind: Sinister Strike has a 20% increased chance to strike twice and grant Opportunity." en
  "Double Trouble: Add Sinister Strike and Ambush generate 1 additional combo points and deal 15% increased damage." GEMETEN.
- IV-P (12 okt 2026) noemt dezelfde namen: "One of a Kind, Double Trouble, Triple Threat, or Jackpot". En: "You can only have one buff active at a time." GEMETEN.
- Let op: de RtB-tooltip (TT 1214909) zelf zegt "1 set or better" en "2 sets or better", niet "One of a Kind" of
  "Double Trouble". Die twee namen zijn de namen van de buffs. De kaart klopt dus. GEMETEN.
- "Een nieuwe roll gooit de oude weg" volgt uit "only one buff active at a time". AFGELEID.

### W3: OK
Kaart: BtE slaat hard en maakt daarna al je schade een beetje hoger. Meer CP = langer. Dispatch is de gewone finisher als BtE nog wacht.
- TT 315341: "increasing your damage dealt by 4%. Multiple instances of this bonus can overlap." Duur van "4 sec" bij 1 punt tot "16 sec" bij 7 punten. GEMETEN.
- IV-R: "your main finisher to deal damage, and it increases the damage you deal with all your abilities for each use". GEMETEN.

### W4: OK
Kaart: Sinister Strike slaat soms twee keer en laat Pistol Shot oplichten: goedkoper, harder, geeft CP. Met Fan the Hammer spaar je tot 6, meer gaat verloren. Eén schot geeft veel punten, dus bij 3 alleen schieten met weinig punten.
- TT 193315: Opportunity, 30% kans: de slag raakt nog een keer, de volgende Pistol Shot kost 30% minder Energy en doet 30% meer schade (samenvatting). GEMETEN.
- TT 381846: "When you gain Opportunity, gain 1 additional charge. Max 6 charges." GEMETEN.
- IV-R: "every Opportunity PS you cast generated 4 Combo Points". GEMETEN.
- "more are lost" volgt uit "Max 6 charges". AFGELEID. "Oplichten": NIET GEMETEN (zie S4).

### WAOE: OK
Kaart: BF laat elke klap op je doel ook een paar vijanden om je heen raken, een korte tijd. Het telt vanaf jou, niet vanaf je doel. Met Deft Maneuvers geeft het een CP per geraakte vijand.
- TT 13877: "causes your single target attacks to also strike up to 4 additional nearby enemies" "for 28% of normal damage for 10 sec." GEMETEN.
- IV-R: "the source of Blade Flurry cleave is you, not the target". GEMETEN.
- TT 381878: "it generates 1 combo point per target struck". GEMETEN.
- In de Blade Flurry-tooltip komt de CP-tekst uit een invulplek voor 381878. De punten komen dus van het talent, niet van
  BF zelf (zo meldde het fetch-hulpje over de tooltip-HTML). GEMETEN (via hulpje).

### TERMS: OK
Kaart: Sinister Strike en Pistol Shot geven punten. Finishers geven ze allemaal uit en worden sterker per punt. Je houdt er 5, of 7 met talents. Elke finisher haalt je cooldowns sneller terug, per punt een beetje.
- TT 193315: "Awards 1 combo point each time it strikes." TT 185763: geeft 1 CP. GEMETEN.
- TT 2098 en TT 315341: kosten "1 to 5 Combo Points", met 6 en 7 tussen haken. Dat past bij "5, of 7 met talents". GEMETEN.
- IV-S (12 okt 2026, 12.1.5): "Devious Stratagem ... Stacks with Deeper Stratagem for a total of 7 maximum CP." GEMETEN.
  Dat dit in 12.1.7 nog zo is: AFGELEID (IV-R van 30 nov is gelijk aan de okt-versie).
- IV-R, Restless Blades: "1 second per Combo Point consumed by a finisher". GEMETEN.

## Kanttekeningen (geen FOUT)

1. **Tier set.** ME-R (5 dec) en WH-R (19 okt) hebben de regel "Cast Dispatch with the 4-set bonus active."
   IV-R (30 nov) zegt over de tier set: "has no effect on our rotation whatsoever". De bronnen zijn het oneens.
   De kaart noemt het niet. Dat is goed voor beginners. AFGELEID.
2. **Supercharger-volgorde.** WH-R (19 okt): "if both Between the Eyes, and Killing Spree are off cooldown at the same
   time, Supercharge the Between the Eyes first". IV-R (30 nov) zegt bij Killing Spree: "Always make sure to cast it
   while Supercharger is active." ME-R: "Adrenaline Rush ... followed by Killing Spree." De kaart (S1, W1) volgt de
   twee nieuwste bronnen. Geen fout. AFGELEID.
3. **"Lit up" bij Pistol Shot** (S4, W4) is NIET GEMETEN. Ronde B kan het nakijken.

## Vooruitblik op 12.2 (nu nog niet live)

WH-N (3 dec 2026), de 12.2 PTR-notes van Blizzard:
- "Keep It Rolling is being removed to reduce the number of buttons on Outlaw's action bars" (GEMETEN).
- Nieuw talent: "Better Lucky Than Good – If a Roll the Bones result would have been One of a Kind, you roll Double Trouble instead." (GEMETEN)

Dit is PTR, dus niet live in 12.1.7 (AFGELEID). Als 12.2 live gaat:
- De laatste zin van S2 ("Stage 3 or higher? Keep It Rolling keeps it going.") moet eruit.
- Check W2 dan opnieuw.
- `quizAnswer[2] = 1214909` (Roll the Bones) kan blijven.

## Voor de bouwchat (voorstel, AFGELEID; ik heb niets veranderd)

- De teksten hoeven niet te veranderen voor 12.1.7.
- Na ronde B kun je in `PlayCards.lua` de bronregel bijwerken naar "Icy Veins 30 Nov · Method 5 Dec · Wowhead 19 Oct 2026".
  Werk dan ook `why.checked` en `interface` bij.
