# Warrior-controleronde Forever, ronde A, stuk 3 (advies, richting, stats, volgend talent)

12 dec 2026. Onafhankelijk: ik heb geen andere WARRIOR_CONTROLERONDE-rapporten gelezen. Er is niets aan de code veranderd.

**Bronnen**
- Forever DB2, build **1.60.1.71346** (via de voordeur `tools/_probe.py` → gamedata), gemeten op 12 dec 2026. Tabellen:
  SpellName (enUS en deDE), SpellEquippedItems, SpellEffect, SpellMisc, SpellRange, Item, ChrClasses, TraitDefinition,
  TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond.
- Wowhead Forever-tooltips (nether.wowhead.com/forever/tooltip, gelezen op 12 dec 2026): Mortal Strike 12294 en Shield Slam 23922.
- Trainer-levels: `Modules/ForeverTrainerData.lua` (WARRIOR-blok, regels 1309-1398).
- Talentlevels: TraitCond (punten nodig) + `ns.ForeverTalentLevel` (`Modules/ForeverMacros.lua:1089`, met de Legacy-perk Talented).
- Web: Warcraft Tavern "Rage Will Benefit from Crit: Priest & Warrior Deep Dive" (1 okt 2026); Warcraft Tavern Forever
  Warrior Guide (zonder datum, © 2026); Blizzard-forum "Warrior Rage Normalization - Auto Attack Crits Don't Generate
  Extra Rage" (20-21 sep 2026, beta). Icy Veins gaf 403.

**Telling: FOUT 0, TWIJFEL 1**

---

## FOUT

Geen.

---

## TWIJFEL

### T1. Weaponmaster heeft de verkeerde spell-id (12281 in plaats van 1290261)

- **Waar:** `Locales/enUS.lua:5631` (FWADV_WAR_7, twee keer `<S:12281>`). Ook het commentaar in
  `Modules/ForeverWeapons.lua:296` ("Weaponmaster 12281").
- **Oude tekst:** "... the <T:1> talent <S:12281>: axes and polearms give crit, maces and staves ignore armor, swords give
  extra attacks. ... <S:12281> needs 20 points in <T:1>. ..."
- **Waarom:**
  - GEMETEN (TraitDefinition, 71346): 12281 → definitie 135474. 1290261 → definitie 135475.
  - GEMETEN (TraitNodeEntry): 135474 → entry 130673; 135475 → entry 130674.
  - GEMETEN (TraitNodeXTraitNodeEntry): 130674 → node **105944**. Voor 130673 is er **geen** rij. Positieve controle in
    dezelfde run: 130671, 130674, 130678 en 130689 kwamen wel terug. 12281 zit dus niet in de talentboom.
  - GEMETEN (spellbeschrijving): 12281 = "a $m1% chance to get an extra attack ... with your Sword" (alleen zwaarden).
    1290261 = bijlen/polearms crit, maces/staves negeren armor, zwaarden extra aanval. De tekst beschrijft dus 1290261.
  - GEMETEN: `Modules/ForeverTalentNext.lua:206/208` gebruikt al `S(105944, 1290261, "Weaponmaster", ...)`.
  - GEMETEN (SpellName): beide heten "Weaponmaster" (enUS) en "Waffenmeister" (deDE). De speler ziet nu dus de goede naam.
    Andere talen heb ik niet gemeten.
- **Waarom maar TWIJFEL:** nu ziet niemand een fout. Maar de tekst leunt op een losse, oude spell. Als Blizzard die
  hernoemt of weghaalt, toont de regel iets verkeerds (of niets).
- **Voorstel:** in FWADV_WAR_7 (alle talen) `<S:12281>` vervangen door `<S:1290261>`. Commentaar in ForeverWeapons.lua:296
  aanpassen naar "Weaponmaster 1290261 (12281 is an orphan, not in tree 1117)".

---

## Nagekeken en OK

**FWADV_WAR_2** (enUS.lua:5626)
- GEMETEN: 12294 Mortal Strike, 7384 Overpower, 1464 Slam: beschrijving "weapon damage plus $s" (een slag van je wapen).
- GEMETEN: in Forever is 1464 Slam rang 2 (trainer level 30); rang 1 = 1240193 (level 20). De naam is gelijk ("Slam"),
  dus de tekst klopt.
- Kleine kanttekening (geen fout): GEMETEN (SpellEffect) Mortal Strike en Overpower hebben Effect **121**, Slam heeft
  Effect **17**. AFGELEID (uit de bekende effect-lijst): 121 = "genormaliseerde wapenschade". Dan telt bij Mortal Strike
  en Overpower het Attack Power-deel niet mee met de snelheid; alleen de eigen schade van het wapen. Een traag wapen slaat
  dan nog steeds harder per slag, maar het voordeel is kleiner. "Take the slower one" blijft dus goed advies.

**FWADV_WAR_3** (5627)
- GEMETEN: Dual Wield 674, trainer level 20 (ForeverTrainerData). Klopt ook met FDIRB_W_DUAL (enUS) en GUIDE[2] wSpell=674.

**FWADV_WAR_4** (5628)
- GEMETEN (SpellEquippedItems): 72, 2565 en 23922 vragen ItemClass 4 (armor), subklasse-masker 64 (= shield). "Only work
  with a shield" klopt.
- GEMETEN: Shield Slam 23922 "increased by your Block Value"; Revenge 6572 rekent met `$<APRatio>*$apm` (Attack Power).
- GEMETEN: 71 = Defensive Stance, 9116 = Shield.

**FWADV_WAR_5** (5629), rage
- GEMETEN (Warcraft Tavern Warrior Guide, © 2026): "your Rage generation is based on your weapon speed, not your weapon
  damage". Ook: rage komt van "dealing and taking damage".
- GEMETEN (Blizzard-forum, 20 sep 2026, beta): 1H ≈ 3,46 rage per seconde, 2H ≈ 4,5 per seconde. Dus per seconde gelijk,
  welke snelheid je ook hebt. "Per second it comes out about the same" klopt.
- Crits: het forum (20 sep, beta) zei "geen extra rage op crit". Maar de Blizzard Deep Dive (via Warcraft Tavern,
  **1 okt 2026**, later) zegt: "Critical strike will now give 75% more Rage". "Critical hits give extra Rage" volgt de
  nieuwste bron. Het noemt terecht geen percentage (zie ForeverWeapons.lua:293-294). Niet in het spel gemeten.

**FWADV_WAR_6** (5630), stats
- GEMETEN (ChrClasses rij 1, Warrior): AttackPowerPerStrength = **2**, AttackPowerPerAgility = **0**,
  RangedAttackPowerPerAgility = **2**. "2 Attack Power per point" en "no attack power for melee hits" kloppen precies.
- GEMETEN: past bij `ForeverMainStats.lua:25` (Strength, Agility) en `:165` (tank: Stamina eerst).
- AFGELEID (Classic-regel, niet gemeten): Agility geeft crit, armor en dodge.

**FWADV_WAR_7** (5631), behalve de id (zie T1)
- GEMETEN: de wapenregels kloppen met 1290261 (zie T1).
- GEMETEN (TraitCond 43517): Weaponmaster (node 105944, groep 11646) vraagt **20** punten (SpentAmountRequired=20, boom
  1117). AFGELEID: de groep is Arms (er zit ook 2H Spec 105948 in).
- GEMETEN: 12163 "Increases the damage you deal with two-handed melee weapons by $s1%".
- GEMETEN: geen wapenbonus van je ras: 20574 = Savage, 20597 = Ruthless (beide alleen crit).

**FWADV_WAR_8** (5632), ranged
- GEMETEN (SpellMisc + SpellRange): Throw 2764, en 2480 / 7918 / 7919 gebruiken RangeIndex 74 = "Ranged Weapon",
  **8 tot 30 yards**. (De namen van 2480/7918/7919 heb ik niet apart gemeten.)
- GEMETEN (Item): Worn Shortbow 2504 AmmunitionType 2 (pijlen), Old Blunderbuss 2508 AmmunitionType 3 (kogels), thrown
  3107/2947 AmmunitionType 0. Rough Arrow 2512 en Light Shot 2516 zijn ClassID 6 (munitie), InventoryType 24.
  "Bows and crossbows need arrows and guns need bullets; thrown weapons need nothing" klopt.

**FWADV_WAR_1** (5625): algemeen advies (damage per second). Geen feit om te meten. OK.

**ForeverDirection.lua (WARRIOR)**
- r223 ARMOR: plate vanaf 40. GEMETEN: Plate Mail 750, trainer level 40.
- r239 needs `{ 23922, "shield", 40 }`: GEMETEN TraitCond 43533: Shield Slam (node 105959, groep 11664) vraagt **30**
  punten (boom 1117). AFGELEID: eerste punt op 10 → het 31e punt op level 40. GEMETEN: de Wowhead-tooltip zegt ook
  "Requires level 40". De weergave gaat via `ns.ForeverTalentLevel` (Talented). OK.
- `{ 2565, "shield" }` en `{ 72, "shield" }` zonder level: dat zijn trainer-spells (16 en 12), geen talent. OK.
- GUIDE[1..3] past bij de FDIR_WARRIOR_1..3 en FDIRB-teksten.

**ForeverTalentNext.lua (WARRIOR)**
- GEMETEN: boom 1117 (TraitCond-rijen hebben TraitTreeID 1117).
- GEMETEN: de koppelingen node↔spell 105941↔12294, 105944↔1290261, 105948↔12163 en 105959↔23922.
- Punten-poorten nagerekend (GEMETEN SpentAmountRequired, AFGELEID optelling van de stappen):
  - Arms: 2H Spec (vraagt 15) komt na 16 punten; Weaponmaster (vraagt 20) na 24; Mortal Strike (vraagt 30, TraitCond
    43515) na precies 30 punten → level 40. Klopt met de noot "Mortal Strike at 40".
  - Protection: Shield Slam (vraagt 30) komt na precies 30 punten → level 40. Klopt met ForeverDirection.
  - AFGELEID: ik ging ervan uit dat alle punten vóór die stap in dezelfde boom-groep vallen. De groepen 12821, 12823,
    11650 en 11670 heb ik niet volledig uitgeschreven.

---

## Niet nagekeken

- FWADV_WAR_9: "weapon skill starts at 1, the most is 5 times your level". De code noemt de Wowhead Forever weapon-skill
  guide (19 nov). Zelf niet gemeten.
- FWADV_WAR_3: "the slower one in your main hand" (Fury). Niet getoetst aan een Forever Fury-gids.
- FWADV_WAR_7, slot: "Prot: weapon type does not matter". Niet zelf nagekeken welke Prot-talenten iets met het wapentype doen.
- ForeverMainStats.lua:165: tank Agility vóór Strength. De code noemt Icy Veins Prot (4 nov) en wowhandbook. Niet zelf gelezen.
- Mail vanaf level 1 (ARMOR r223, eerste deel). Niet gemeten in SkillRaceClassInfo.
- In ForeverTalentNext: de overige node↔spell-paren (zoals 105976/12298, 110524/1289682, 113636/1329555,
  110857/1323964) en de volgorde tegen de genoemde gidsen (timesaver.gg/Maxroll, Mobalytics).
- Andere talen dan enUS (behalve de deDE-namen van 12281, 1290261 en 23922).
