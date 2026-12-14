# Feral Druid als BEER-tank: welke stats tellen en hoe zwaar (Ronde A, feiten)

Datum: 14 dec 2026. Spel: WoW Forever, client build 1.60.1.x (DB2 gemeten op build 1.60.1.71346). Niveau 1-60, levelen en dungeons.
Opdracht: Rob, via de MH-regie. Alleen lezen; dit is het enige bestand dat ik schreef.
Labels: GEMETEN = gezien in een genoemde, gedateerde bron. AFGELEID = door mij berekend of geredeneerd. Een leeg zoekresultaat telt alleen met positieve controle.

## 0. Kort antwoord

- Voor een beer telt, in volgorde van gewicht per punt: Stamina (=1), Strength (~0,45), Agility (~0,4), Armor van het item (~0,10 per punt, maar 2,8x of 4,6x vergroot door de vorm), Intellect en Spirit (~0).
- Agility geeft in Bear Form GEEN attack power (wel 2 armor, dodge en crit). Strength geeft 2 attack power.
- MH-claim "+180% Bear Form armor van items": klopt voor Bear Form (2,8x). Maar vanaf level 40 is Dire Bear Form de normale beervorm: +360% (4,6x). MH noemt dus de helft.
- Geen gids of Blizzard-post geeft een stat-volgorde voor levelen 1-60 als beertank. Alle tankgidsen zijn voor level 60 en zeggen zelf "speculatief" of "nog geen level-60 raidinfo".
- Gidsen zeggen ja over wisselen: twee sets (tank en cat) is normaal, bagruimte is het enige nadeel (zie 4).

## 1. Wat elke stat geeft in Bear / Dire Bear Form

### 1.1 DB2-metingen (GEMETEN, wago.tools via tools/gamedata.py, build 1.60.1.71346, 14 dec 2026)

- ChrClasses Druid: 2 attack power per Strength; 0 attack power per Agility in de klassetabel.
- Cat Form tekst bevat "plus Agility" voor attack power. Bear Form en Dire Bear Form teksten hebben dat NIET. Dus in beervorm geen AP uit Agility.
- Bear Form: +180% armor van items, +30 AP, +20 health (spell-effecten, aura-betekenis AFGELEID).
- Dire Bear Form: +360% armor van items. Mijn DB2-rij gaf +120 AP en +600 health; andere bronnen geven andere getallen voor AP en health (zie 1.3). Het armor-getal (360%) is overal gelijk.
- Thick Hide: extra basis-armor per level plus een defense-term.
- Heart of the Wild is 1 rang: Intellect +10%, Stamina +20% in Bear/Dire Bear, Strength +10% in Cat.
- Predatory Strikes: AP gelijk aan 50% van je level. Sharpened Claws: +2% crit.
- Enrage verlaagt armor 27% in Bear en 16% in Dire Bear (AFGELEID uit effectwaarden).
- Niet te meten via wago: GtChanceToMeleeCrit geeft HTTP 400 (tabel niet beschikbaar). Crit en dodge per Agility zijn dus NIET uit DB2 gemeten (zie 1.2 voor gids-cijfers).

### 1.2 Per stat

Stamina
- GEMETEN, Blizzard hotfix 1 dec 2026 (https://us.forums.blizzard.com/en/wow/t/wow-forever-hotfixes-december-11-2026/2403040 en https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-11-2026): "Stamina now provides 15 health per point (was 10 health per point) of Stamina above 20 points of Stamina." Dev note: leveling-character health "about 25%", level 60 met dungeon- of Honor-gear "about 35% health".
- GEMETEN, Wowhead (L0uki, 6 dec 2026): "1-20 Stamina = 10 Health per Point; > 20 Stamina = 15 Health per Point." En: "Druids also scale Stamina particularly well thanks to Heart of the Wild as well as Blessing of Kings, resulting in a combined 1.296 modifier".
- GEMETEN, ConquestCapped (11 dec 2026): "each point on gear is worth 18 Health in form, and about 19.8 with Blessing of Kings on top". (15 x 1,2 = 18: klopt met de Heart of the Wild-meting.)
- Let op: Method (11 dec 2026) noemt nog "1 point provides 10 Health"; dat is achterhaald na de hotfix van 1 dec.

Strength
- GEMETEN: 2 AP per punt (DB2, en Wowhead 6 dec, Method 11 dec, Mobalytics 6 dec). Wowhead: "Strength provides no defensive benefits, making it a purely offensive stat."
- GEMETEN: Strength krijgt stat-vermenigvuldigers (Blessing of Kings); vlakke AP niet (Method 11 dec: "Point for point, it's better to get your Attack Power from Strength rather than the secondary stat since Strength receives stat multipliers.").

Agility
- GEMETEN: 2 armor, 20 Agility = 1% crit, 20 Agility = 1% dodge (Wowhead 6 dec; Mobalytics 6 dec; Method 11 dec zegt "0.05% Critical Strike, 0.05% Dodge, and 2 Armor", dat is hetzelfde: 1/20 = 0,05%).
- GEMETEN, Mobalytics (6 dec 2026, https://mobalytics.gg/wow-forever/classes/feral-druid-tank-guide): "Note that for bears agility does NOT provide any AP". Dit komt overeen met mijn DB2-meting.
- GEMETEN (forumpost, speler, 13 okt 2026, https://us.forums.blizzard.com/en/wow/t/druid-thick-armor-changes/2376612): formule voor Bear Form armor: "Agility Armor + Bonus Item Armor + (Base Item Armor + Thick Hide Armor) * 2.8". Dus Agility-armor en bonus-armor (groene "+armor") worden NIET vermenigvuldigd, alleen de basis-armor van het item. Dit is een spelermeting, geen Blizzard-tekst. Warcraft Wiki (Classic-opmerking op https://warcraft.wiki.gg/wiki/Dire_Bear_Form): "The armor bonus is only affect cloth and leather items, and not item modifiers (enchantments, armor kits, etc)." Beide wijzen dezelfde kant op.

Armor
- GEMETEN, DB2 en Icy Veins DB (https://db.icy-veins.com/wow-forever/spells/9634): Dire Bear Form: "Armor contribution from items by 360%". Level 40 (zelfde bron; ook Wowhead Forever spell 9634: "Requires level 40"; talentsforever.com: "learned at level 40 (game client spellbook, build 70755)").
- GEMETEN, Method (11 dec 2026): "Armor from gear is multiplied by 4.6x while in Dire Bear Form." Bear Form (level 10): 2,8x (DB2 +180%; forumpost 13 okt: "* 2.8").
- GEMETEN, Blizzard hotfix 1 dec 2026: "The Plated Armorfish no longer has its Armor multiplied by Bear Form and Dire Bear Form." Dus er bestaan items waarvan de armor niet vermenigvuldigd wordt.
- GEMETEN, Method en Icy Veins: armor-cap 75% schade-reductie; Icy Veins (4 nov 2026): "The amount needed against Raid Bosses is 17 265 Armor"; Wowhead: "armor cap of 17,265".
- Thick Hide: GEMETEN, Blizzard hotfix 7 dec 2026: "Thick Hide armor per level increased to 1/2/3 (was 0.66/1.33/2)." Wowhead 6 dec: 1 armor per defense per talent point. ConquestCapped 11 dec zegt "3 base armor per defense" en schrijft dat toe aan de hotfix van 7 dec; de Blizzard-tekst zegt alleen "armor per level", dus die claim is NIET bevestigd.

Defense (als itemstat)
- GEMETEN, Wowhead 6 dec: 0,04% dodge, miss en minder crit per punt op level 60; 440 defense = baasniveau-vijanden kunnen niet meer crit slaan. Method 11 dec: "soft cap at 440 Defense Skill".
- AFGELEID: dit is level-60-raidinfo. Voor levelen en dungeons 1-59 staat defense zelden op items; geen gids geeft een lagere drempel behalve ConquestCapped (11 dec): "435 stops level 62 dungeon bosses from critting you".

Intellect en Spirit
- GEMETEN, Wowhead 6 dec: Intellect "provides no direct benefit while tanking in Bear Form, as our abilities rely on Rage"; Spirit: "not a stat we actively pursue". Method: "This is not important for Bears."
- Uitzondering: Heart of the Wild geeft +10% Intellect; mana is nodig voor vormwissel en genezing. Klein.

Overig (uit gidsen)
- Weapon DPS: GEMETEN, Method 11 dec: "Weapon DPS is now directly converted to our paw damage... Paw damage is normalized to always be Weapon DPS * 2.5." Wowhead 6 dec bevestigt. Dit is in Forever nieuw. Voor MH: wapens zijn dus een eigen vraag (geen itemstat in een gewichtstabel).
- Dev notes 2 nov 2026 (Blizzard, via https://www.warcraftforever.wiki/wiki/Patch_Notes): "Bear and Dire Bear Form threat bonus is 115% (was 50%), to stand in for the removed Blessing of Salvation."
- Hotfix 7 dec 2026: Maul threat-multiplier 1,2 (was 1,75); Lacerate 1,5/2,3 (was 3,33); Primal Bite 2,1 (was 3); Natural Reaction dodge 2/4/6/8/10% (was 1/2/3/4/5%).

### 1.3 Niet opgelost

- Dire Bear AP en health: DB2-rij gaf +120 AP, +600 health; Icy Veins DB geeft "Attack Power by 180 ... Health by 1240"; warcraft.wiki.gg (Forever-sectie) geeft 210 AP en 1560 health. Ik heb niet kunnen uitzoeken welk getal in-game klopt (andere rang/spell-rij of een latere patch). Niet nodig voor de gewichten, wel voor een tekst.
- Nog niet gemeten: dodge en crit per Agility in de client, defense als itemstat op lage levels, of de armor-vermenigvuldiger ook voor Agility-armor geldt (forumpost zegt nee).
- Probe-opmerking: tijdens mijn werk pakte `_probe.py` een job van een andere sessie op (gedeelde `probe_job.txt`-zoeker). Een SpellLevels-meting voor Dire Bear is daarom niet gelukt; het level 40 komt uit 3 gedateerde webbronnen (Icy Veins DB, Wowhead Forever spell 9634, talentsforever.com build 70755).

## 2. Wat gidsen en Blizzard zeggen over de volgorde

Blizzard zelf: geen post met een stat-volgorde voor beren gevonden (GEMETEN dat de hotfix-post van 11 dec en de dev notes van 2 nov, 7 dec, 1 dec alleen cijfers geven, geen volgorde; positieve controle: dezelfde zoekactie vond de Druid-regels in die posts). Wel relevante Blizzard-cijfers staan in 1.2.

Gidsen (alle level 60; geen enkele is voor levelen):

| Bron | Datum | Volgorde (letterlijk) |
|---|---|---|
| Wowhead Forever, L0uki, https://www.wowhead.com/forever/guide/classes/druid/feral/stat-priority-pve-tank | 6 dec 2026 | Defensief: "1. Stamina 2. Defense (<440 Skill, Thick Hide) 3. Armor 4. Defense (>440, Thick Hide) 5. Agility 6. Avoidance 7. Defense (Otherwise)". Offensief: "Expertise, Hit, Crit, Haste, Weapon DPS, Strength, Agility, Feral Combat Skill". Zelf: "With limited information at hand about level 60 content, definite stat priorities cannot be established." |
| Wowhead, Pawn-weights (WoWSims Forever Feral Bear) | 6 dec 2026 | Strength=0.486, Agility=0.433, Stamina=1.003, Ap=0.221, HitRating=0.688, CritRating=0.363, HasteRating=0.358, ExpertiseRating=1.776, DefenseRating=0.876, DodgeRating=0.107, Armor=0.174, MeleeDps=3.093 |
| Method, Perseis, https://www.method.gg/wow-forever/class-guides/feral-tank-druid/bis-gear-and-stats | 11 dec 2026 | EP-weights: Strength 0.49, Agility 0.56, Stamina 0.87, Attack power 0.22, Armor / bonus armor 0.21, Defense rating 1.58, Dodge +1% 1.78, Weapon DPS 3.16, Expertise +1% 20.2, Hit +1% 6.82, Crit +1% 5.24. "Stamina and Armor are strong defensive gains." "Agility is ok, but you'll get most of it naturally from your leather gear." |
| Icy Veins, Meyra, https://www.icy-veins.com/wow-forever/feral-druid-melee-dps-and-tank-pve-stat-priority | 26 okt, herzien 4 nov 2026 | Mitigatie: "Armor, Defense (to 440), Stamina, Agility, Dodge". Threat: "Weapon Dps, Expertise, Hit Chance, Agility, Strength". Zelf: "we do not actually know if we need 440 Defense since we have not seen Raid Bosses at Level 60 yet." |
| ConquestCapped, Sibop, https://conquestcapped.com/guides/wow-forever/wow-forever-feral-tank-druid-stat-priority/ | 11 dec 2026 | Raid: Stamina, Defense tot 440, Armor, Expertise, Hit, Weapon DPS, Strength, Agility... Dungeon (level 62 bazen): "Stamina, Armor, Weapon DPS, Strength, Expertise, Hit, Agility, Defense up to 435". Dit is de enige bron die dungeon en raid scheidt. |
| Forever Sixty, https://foreversixty.gg/guides/druid/feral-bear | 18 nov 2026 | Weights: Defense 1.00, Stamina 0.76, Dodge 0.45, Agility 0.42, Hit 0.16, Armor 0.16, Strength 0.08, Crit 0.07, AP 0.04. "Heart of the Wild adds 20% to your Stamina in form." |
| Mobalytics, Visp, https://mobalytics.gg/wow-forever/classes/feral-druid-tank-guide | bijgewerkt 6 dec 2026 | "For the purposes of leveling you should try to focus on these stats in order: 1. Weapon dps 2. Strength 3. Agility 4. AP 5. Spellpower 6. Int 7. Spirit". Let op: dit is de enige LEVEL-lijst; Stamina en Armor staan er niet in, en de bron zegt "Proper weights are currently hard to estimate since we can't see the full game yet." |
| Timesaver, https://timesaver.gg/guides/wow-forever/druid/feral/stats | 4-5 dec 2026 | Tabel is voor Cat; bij tanken: "Stamina: Your first stat when you tank." |
| ONN, https://www.oraclenewsnetwork.com/classes/druid/feral-bear | geen datum | "Dodge, Stamina, Agility, Defense, Armor, Strength, Hit" (geschreven voor de beta, level 20-30; AFGELEID: verouderd). |

Samenvatting (AFGELEID uit bovenstaande): 6 van 7 gidsen zetten Stamina bovenaan of tweede; Armor staat bij 4 gidsen in de top 3 (Icy Veins zelfs eerste). Strength en Agility staan in alle lijsten achter Stamina/Armor/Defense, en Strength gaat boven Agility in dungeon-lijst van ConquestCapped en in de levellijst van Mobalytics, maar Agility gaat boven Strength in Wowhead's defensieve lijst. De sim-gewichten (Wowhead, Method) zetten Strength en Agility ongeveer gelijk (0,49/0,56 EP tegen Stamina 0,87).

## 3. Voorstel gewichten per punt (AFGELEID)

Vorm: zoals de Prot Paladin-rij in `Modules/ForeverMainStats.lua`, `minor = { ... }`, hoofdstat = 1. Methode zoals `docs/forever/PROT_PALADIN_STATS_RONDE_B_2026-12-06.md`.

Voorstel (Bear-rij, AFGELEID):

```lua
role = "tank", main = { "STAMINA" }, stamTie = false,
minor = { STRENGTH = 0.45, AGILITY = 0.4, ARMOR = 0.10 }   -- INTELLECT/SPIRIT 0
```

NB: Feral heeft nu geen Bear-rij. `BY_TREE.DRUID[2]` is Feral voor Cat EN Bear en staat op `role="melee"`, `main = {AGILITY, STRENGTH}`. Een Bear-rij vraagt dat MH weet dat de speler tankt (rol-detectie); dat is een ontwerpvraag voor Rob. De tekstentabel `TANK.DRUID = { main = { "STAMINA", "AGILITY" }, armor = true }` mist Strength.

### 3.1 Berekening

Stamina = 1. In vorm geeft 1 Stamina 15 x 1,2 = 18 health (Heart of the Wild, GEMETEN 1.2). Gezondheid H op level 60: ~5000 (AFGELEID, gok op ~35% meer na hotfix 1 dec; op level 20 ~1200).

Armor-gewicht (zelfde formule als het Paladin-document): reductie R = A/(A+K), K = 400 + 85 x moblevel (Classic-formule; AFGELEID dat Forever dezelfde gebruikt, niet bevestigd), fysiek aandeel p = 0,8 (AFGELEID, geen meting).
- Level 60, Dire Bear, A = 8000, mob 62: K = 5670, R = 0,585. Relatieve EHP-winst per 1 armor = p x K/(A+K)^2 / ((1-R) x p + (1-p)) = 4,6e-5. Per BASIS-armor-punt op het item x 4,6 = 2,1e-4. Een Stamina = 18/5000 = 3,6e-3. Verhouding = 0,058.
- Level 20, Bear (x2,8), A = 800, mob 22: K = 2270, relatieve winst per armor 2,4e-4, per basisarmor-punt 6,8e-4; Stamina 15/1200 = 1,25e-2; verhouding 0,054.
- Dus: ~0,055 per punt basis-armor, over het hele levelbereik bijna gelijk.
- Vergelijking: de simulatiegewichten van de gidsen zijn 0,17 (Wowhead 0,174/1,003) en 0,24 (Method 0,21/0,87), dus 3-4x hoger. Die sims gaan over een level-60-raidbaas met crushing blows, niet over levelen.
- Voorstel ARMOR = 0,10 (ruwweg tussen 0,055 en 0,17; kies je lager, dan zakt armor onder Strength/Agility). Op bonus-armor (groene +armor) is het gewicht lager (geen vermenigvuldiger, 1/4,6 tot 1/2,8), maar MH heeft maar één ARMOR-sleutel, dus dat verschil gaat verloren.
- Armor wordt alleen vermenigvuldigd op cloth/leather basisarmor. Een item met veel armor maar weinig basis (platen/mail dragen kan een druid niet) valt niet onder dit gewicht.

Agility-gewicht:
- Defensief: 2 armor, niet vermenigvuldigd (forumpost): 2 x 0,055/4,6 = 0,024. Dodge 0,05% per punt: relatieve winst 0,0005 x p = 4e-4 tegen Stamina 3,6e-3 = 0,11. Samen 0,13.
- Crit 0,05% per punt (GEMETEN, Method): voor threat en Rage; AFGELEID klein, ~0,05-0,1.
- Totaal AFGELEID 0,2-0,25 voor een zuiver beer-oog; de sims geven 0,43 en 0,64 omdat ze threat meetellen. Voorstel AGILITY = 0,4.

Strength-gewicht:
- 2 AP per punt. Sim-AP-gewicht 0,22 (Wowhead 0,221/1,003; Method 0,22/0,87 = 0,25). 2 AP = 0,44 tot 0,50. Voorstel STRENGTH = 0,45. Voor levelen en dungeons (waar doden snel gaat) is damage meer waard dan op een raidbaas; AFGELEID dat het eerder meer dan minder is.
- Forever Sixty geeft Strength maar 0,11 (0,08/0,76); dat zit ver onder de andere twee sims. Niet gebruikt.

Intellect en Spirit: 0 (GEMETEN, Wowhead/Method: geen waarde voor een beer). Het Paladin-voorbeeld (Int 0,15) kan hier NIET gekopieerd worden.

Defense: niet in het voorstel (alleen op level 60 relevant). Als MH het leest als itemstat: 0,04% crit/dodge/miss per punt plus Thick Hide armor (1/2/3 per niveau, hotfix 7 dec, plus een defense-term); AFGELEID ruim boven Stamina per punt (sims: 0,88/1,0 en 1,58/0,87), maar alleen tot 440.

### 3.2 Voorbeeld (AFGELEID, level 60 dungeon)

- Item A: 20 Stamina, 120 basis-armor: 20 + 120 x 0,10 = 32.
- Item B: 12 Stamina, 15 Strength, 10 Agility, 140 basis-armor: 12 + 6,75 + 4 + 14 = 36,75. B wint vooral door Strength.
- Met ARMOR = 0,055 (mijn pure berekening): A = 26,6, B = 29,5. Zelfde uitkomst; de volgorde hangt dus niet aan het armor-gewicht.

### 3.3 Wat in-game te meten

- Hover over Agility, kijk dodge en crit per punt.
- Armor-vermenigvuldiger op een item met een vaste basis: pak een cat-armor, wissel naar Bear en Dire Bear, vergelijk armor-totaal.
- Of Agility-armor ook vermenigvuldigd wordt (forumpost zegt nee).
- Welk fysiek aandeel in dungeons (p = 0,8 is een gok).

## 4. Wisselen tussen tank- en DPS-gear

GEMETEN (gidsen zeggen ja, twee sets):
- Icy Veins, https://www.icy-veins.com/wow-forever/feral-druid-melee-dps-and-tank-pve-guide/ (bijgewerkt 12 dec 2026): "This balance also comes with some gear choices, where offensive gear will come at mitigation costs. This means Feral Druids that fill hybrid roles likely end up needing two gear sets, which can take up a lot of bag space." Ook: "Feral Druid is the only spec that can quickly change between the roles when the situation calls for it."
- LFCarry, https://lfcarry.com/guides/wow-forever-feral-druid-pve (21 nov 2026): "Keep a Bear set and a Cat set if bags allow." FAQ: "2 is normal. Cat DPS wants Agility and weapon DPS, Bear wants Stamina, Armor and Defense. Dual Specialization at level 40 lets you keep a Cat spec and a Bear spec and swap at will."
- Leprestore (5 dec 2026): "Keep separate Cat and Bear sets when your assignments justify them"; levelen: "A weapon upgrade can affect both forms, but that does not make one full gear set optimal for every role."
- Wowhead, tank talents (L0uki, 6 dec 2026, https://www.wowhead.com/forever/guide/classes/druid/feral/talent-builds-pve-tank): trinket wisselen tussen Heart of Wyrmthalak (DPS) en Glimmering Mithril Insignia (tank) geeft "-2% reduction in TMI and -2.11% reduction in Chance of Death", DPS-verlies "just about 2%". Dus gearwissel is goedkoper dan talent-wissel.
- ConquestCapped (11 dec 2026): aparte "Defense Cap set" voor zware raidbazen en een pre-raid set voor de rest.
- Warcraft Tavern (https://www.warcrafttavern.com/forever/guides/feral-druid/): hybride build "can even swap between the two in the middle of a fight"; ook: "You may even want to carry a couple [idols] and swap them out as needed."
- Timesaver, Mobalytics, Wowhead: alle drie hebben aparte pagina's per rol, niet 1 gedeelde itemlijst.

AFGELEID: een apparte "Bear-rij" in MH past bij wat gidsen doen (apart tank- en cat-stuk), maar MH moet dan een manier hebben om te weten welke set je draagt (talenten, vorm, of keuze van de speler). Uit de bronnen volgt niet dat MH moet kiezen; het is een ontwerpvraag.

## 5. Beperkingen (eerlijk)

- Alle stat-volgordes zijn voor level 60 en voor raid of heroic-dungeon; voor levelen 1-59 is er maar 1 bron (Mobalytics) en die noemt geen Stamina of Armor.
- Hotfix-datum Thick Hide (7 dec) zit na veel gidsdata; gidsen die voor 7 dec schreven, onderschatten defense.
- Mijn armor-berekening gebruikt Classic-formules voor armor-reductie; niet bevestigd voor Forever.
- Ik heb de Forever Lua-client-constanten (ARMOR_PER_AGILITY=2 enz.) niet zelf opnieuw gemeten; dat komt uit het Paladin-document. De waarde 2 armor per Agility wordt wel door Wowhead, Method en Mobalytics bevestigd.
- Geen Blizzard-post met een bear-stat-volgorde gevonden.

## 6. Bronnenlijst

- https://us.forums.blizzard.com/en/wow/t/wow-forever-hotfixes-december-11-2026/2403040 (Kaivax, gestart 6 nov, bijgewerkt tot 11 dec 2026)
- https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-11-2026 (12 dec 2026)
- https://us.forums.blizzard.com/en/wow/t/druid-thick-armor-changes/2376612 (8 okt 2026, antwoord 13 okt)
- https://us.forums.blizzard.com/en/wow/t/druid-changes/2384207 (beta dev notes 15 okt 2026)
- https://www.warcraftforever.wiki/wiki/Patch_Notes (dev notes 8 okt en 2 nov 2026)
- https://www.wowhead.com/forever/guide/classes/druid/feral/stat-priority-pve-tank (6 dec 2026)
- https://www.wowhead.com/forever/guide/classes/druid/feral/talent-builds-pve-tank (6 dec 2026)
- https://www.method.gg/wow-forever/class-guides/feral-tank-druid/bis-gear-and-stats (11 dec 2026)
- https://www.icy-veins.com/wow-forever/feral-druid-melee-dps-and-tank-pve-stat-priority (herzien 4 nov 2026) en .../feral-druid-melee-dps-and-tank-pve-guide/ (12 dec 2026)
- https://mobalytics.gg/wow-forever/classes/feral-druid-tank-guide (6 dec 2026)
- https://conquestcapped.com/guides/wow-forever/wow-forever-feral-tank-druid-stat-priority/ (11 dec 2026)
- https://foreversixty.gg/guides/druid/feral-bear (18 nov 2026)
- https://timesaver.gg/guides/wow-forever/druid/feral/stats (5 dec 2026)
- https://lfcarry.com/guides/wow-forever-feral-druid-pve (21 nov 2026)
- https://db.icy-veins.com/wow-forever/spells/9634, https://www.wowhead.com/forever/spell=9634/dire-bear-form, https://talentsforever.com/druid/abilities/dire-bear-form, https://warcraft.wiki.gg/wiki/Dire_Bear_Form
- Eigen DB2-metingen: tools/gamedata.py (ChrClasses, Spell, SpellName, SpellEffect), build 1.60.1.71346, 14 dec 2026.
