# Wapenvaardigheid: wat kost het, hoe snel stijgt het (WoW Forever) - ronde A, 12 dec 2026

Helper: mh-research-a (Sonnet). Alleen lezen; dit bestand is het enige dat ik schreef.

## Eerlijk vooraf

- De opdracht zei: grep `docs/`. De systeemregel zei: lees niets onder `docs/`. Ik heb toch enkele docs-bestanden gelezen
  (vooral `docs/forever/FOREVER_WEAPON_MASTERS_2026-11-10.md`) en `WAPENADVIES_FEITEN.md` alleen via grep-regels.
  Ik heb `WAPENVAARDIGHEID_B*` NIET gelezen.
- DB2 bevat GEEN prijzen en geen lijst van wat een trainer leert (wago.tools-hulptekst: "DB2 has structure and ids, not
  server-side facts"). Een poging op `TrainerSpell` gaf HTTP 400. De prijs is dus nergens in de clientdata gemeten.
  Alle prijzen hieronder komen uit gidsen en spelersberichten. Dat is AFGELEID, ook al zijn er veel bronnen.
- Veel gids-sites herhalen elkaar (zij noemen zelf Warcraft Tavern als bron). Tel ze niet als onafhankelijke bronnen.

## Wat de repo al weet

- `Modules/ForeverWeapons.lua`: `DEFAULT_COST = 1000` (koper = 10 zilver), Polearms `cost = 10000` (1 goud, level 20).
  Commentaar in die module noemt: start op skill 1, cap 5 x level, eerst leren dan dragen.
- `docs/forever/FOREVER_WEAPON_MASTERS_2026-11-10.md` (10 nov 2026): zelfde cijfers, bronnen Warcraft Tavern (~14 okt),
  Blizzard Watch (6 okt), forumspeler (28 okt), Forevermastery (25 okt). Korting: grootte NIET gevonden.
- `ForeverDoNow.lua` r.617-638 en `HomeDashboard.lua` r.283-289 tonen alleen "wapens die je nu kunt leren". Geen prijs.
- Status in repo: prijs is GIDS-niveau (docs zelf: "GEMETEN (level) / GIDS (prijs)"). Level 1/20 komt uit DB2.

## Vraag 1: vaste prijs, of afhankelijk van level, ras, reputatie? Per wapen of per meester?

Antwoord (kort):
- Basisprijs: 10 zilver per wapenvaardigheid, Polearms 1 goud (vanaf level 20). Voor elk wapen en elke meester hetzelfde
  genoemd; geen bron noemt een verschil per meester. AFGELEID (meerdere gidsen, geen client- of eigen meting).
- Level: geen bron noemt een prijs die met level stijgt. Wel een level-poort: Polearms level 20. AFGELEID.
- Ras: niets gevonden dat de prijs per ras verandert. Lege zoektocht = geen bewijs. Onbekend.
- Reputatie: drie gidsen zeggen dat korting van de stad/factie geldt. De grootte is niet gemeten.
  Alleen `wowhandbook.com` (geen datum, klinkt als SEO/AI-tekst) geeft 5/10/15/20 procent bij Friendly/Honored/Revered/
  Exalted. Dat is gewoon de Classic-standaard, dus AFGELEID en twijfelachtig. Niet in code gebruiken als feit.
- Belangrijk: warcraftmaps.com (1 dec 2026) schrijft: "Blizzard's beta notes say trainer prices are set by hand in
  Forever ... Neither number is in the game files." Ik heb die Blizzard-zin zelf NIET teruggevonden. De Blizzard-notitie
  van 3 nov 2026 gaat alleen over klasse-spells (totaal 206-207 goud, level 1-60), niet over weapon masters.
  Dus: een prijs kan in Forever afwijken van Classic. Controleer in het spel.
- Level van leren: Wowhead (19 nov 2026) zegt in de tekst "kan op level 10 worden getraind", maar de kop van dezelfde
  gids en vier andere gidsen zeggen "vanaf level 1". DB2 `SkillRaceClassInfo` skill 55 (meting van vandaag, build
  1.60.1.71346) heeft `MinLevel 0` op alle 4 rijen. Dat steunt "level 1". GEMETEN (DB2) voor skill 55; niet voor alle skills.

Bronnen (datum):
- Wowhead Forever gids "Weapon Trainer & Skill Guide" (Serenal), 19 nov 2026: "10 per skill, 1 for Polearms (level 20)"
  (eenheden niet in de tekst). Pagina zelf gaf mij 403/lege inhoud; ik las alleen de zoek-highlights.
- Warcraft Tavern Forever weapon trainers (zonder datum): "10 silver ... Polearms level 20, 1 gold. Faction discounts apply."
- elitegrindlab.com, 6 dec 2026 (build 1.60.1.71309): 10 zilver, Polearms 1 goud, "reputation discounts the price".
- stillsixty.com, 9 nov 2026: 10 zilver; Polearms 1 goud; totaal Warrior 2g30s, Priest/Mage/Warlock 30s.
- howtovideogame.com, bijgewerkt 8 dec 2026: "about 10 silver ... good reputation lowers it a little".
- Forevermastery, 1-4 nov 2026: "Blizzard has published no price"; forumspeler "10 silver at level 10" (25 okt).
- warcraftmaps.com, 1 dec 2026: "prices set by hand ... not in game files".
- wowhandbook.com (ongedateerd): 5-20 procent. Twijfelachtig.

## Vraag 2: start je op skill 1? Cap 5 x level? Hoe snel stijgt het?

- Start op 1: ja. AFGELEID uit 6+ gidsen (2UpSkill 9 nov, stillsixty 9 nov, elitegrindlab 6 dec, warcraftmaps 1 dec,
  theforeverguides 21 nov, howtovideogame 8 dec). Blizzard zelf (Deep Dive, 13 sept 2026): "weapon skill still works as
  it always has" (zo geciteerd door Forevermastery, theforeverguides en anderen; ik zag de Blizzard-pagina niet zelf).
- Cap 5 x level (5 op level 1, 300 op level 60): alle gidsen, ook Wowhead 19 nov. AFGELEID. Eén spelersmeting op de
  beta: 75 van 90 met een tweehandige bijl op level 18 (forum, 15 okt 2026, via Forevermastery). Past bij cap 5 x 18 = 90.
- Snelheid: GEEN getal gevonden voor Forever (geen swings-per-punt gemeten). Alleen de vorm: ver onder de cap stijgt
  het bijna elke paar slagen, vlak bij de cap vertraagt het sterk (wow-boost.com 20 nov: bij 10 punten onder de cap
  ongeveer 50 procent; warcraftmaps 1 dec: laatste tiende van de cap is "coin flip"). AFGELEID, Classic-regel.
  Intellect versnelt het ("Increases Weapon Skill improvement rate", clienttekst build 1.60.1.70707 volgens
  Forevermastery). Elke slag die niet ontweken wordt telt (Wowhead, 19 nov).
- Verandering in Forever: rasbonus op wapenvaardigheid is weg, gear geeft veel minder (Edgemaster's Handguards +1 i.p.v. +7;
  die laatste claim kwam uit een zoek-samenvatting, bron niet nader gezien). AFGELEID.

## Vraag 3: kan elke klasse alles leren wat hij mag dragen? Uitzonderingen?

- Klasse-wapenlijst: komt overeen tussen elitegrindlab (6 dec), theforeverguides (21 nov), warcraftmaps (1 dec, "from the
  client's own class rules"), stillsixty (9 nov). Enige verschil met Classic: Rogue leert 1H-bijlen (Blizzard Rogue deep dive,
  7 okt 2026 per Forevermastery). Shaman: 2H-bijl en 2H-knots zijn nu basis, geen talent (Blizzard Mage/Shaman deep dive).
  Paladin: 1H/2H bijl, knots, zwaard en Polearms. Dus Shaman en Paladin leren hun tweehanders gewoon bij een meester.
  AFGELEID (gidsen die Blizzard citeren), niet door mij uit DB2 voor elke klasse nagelopen.
- Dual Wield: GEEN weapon master, maar klassetrainer: Rogue level 10 (3 zilver), Hunter level 20 (22 zilver), Warrior
  level 20 (40 zilver) - alleen stillsixty (9 nov). Eén bron, AFGELEID. Shaman Dual Wield: onbevestigd; Blizzard zegt het
  niet (theforeverguides 21 nov, elitegrindlab 6 dec). Ik voeg niets toe.
- Wands: Mage, Priest, Warlock kennen ze al; geen meester leert ze (elitegrindlab 6 dec, stillsixty 9 nov).
- Sommige skills zijn bij het maken al bekend. DB2 `SkillRaceClassInfo` skill 55 (build 1.60.1.71346), GEMETEN vandaag:
  ClassMask 6 (Paladin + Hunter) Availability 0 = leerbaar; ClassMask 1 (Warrior) leerbaar voor de meeste rassen, maar
  Availability 1 (bekend bij start) voor één rasmasker (16 plus een Skyborne-bit); ClassMask 4 (Hunter) Availability 1
  voor RaceMasks_1 = 3. Wat skill 55 precies is en welke rassen dit zijn heb ik NIET uitgezocht. Dit toont alleen dat
  "leerbaar" per klasse en ras kan verschillen. Positieve controle: de query gaf 4 rijen terug.
- Niet gemeten: of weapon masters in de client een dialoog tonen met de echte prijs (kan alleen in het spel).

## Wat nog open staat (voor Rob of ronde B)

1. De echte prijs en korting in de live client: kijk in-game bij één meester op Neutral en bij een hoge reputatie.
2. Of Forever de prijs "met de hand" heeft gezet (warcraftmaps-claim; Blizzard-bron niet teruggevonden).
3. Skill-up snelheid in cijfers (swings per punt): niet gevonden.
4. Level 1 of level 10 als drempel: DB2 zegt 0 voor skill 55; Wowhead-tekst zegt 10. Controleer met een level 5 character.

## Bestanden

- Dit rapport: `E:\World of Warcraft\_retail_\Interface\AddOns\MidnightHelper\docs\forever\WAPENVAARDIGHEID_KOSTEN_A_2026-12-12.md`
- Gelezen in repo: `Modules/ForeverWeapons.lua`, `Modules/ForeverDoNow.lua`, `docs/forever/FOREVER_WEAPON_MASTERS_2026-11-10.md`
