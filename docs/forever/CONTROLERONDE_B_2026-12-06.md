# Controleronde B, 6 december 2026 (onafhankelijk)

Wat is gecontroleerd: de vier delta-punten van vandaag.
1. Hunter zonder richting: de Stamina-zin bij "Doe dit nu".
2. De groene regel en de beloningstip met de kleine gewichten (`minor`) voor Shaman, Paladin/Ret en Prot.
3. De nieuwe teksten in enUS, nlNL, de/fr/es/pt (Translations2026) en ruRU.
4. De gebied-tip: `ForeverZoneTip.lua` en `ForeverZoneLevelData.lua`.

Werkwijze: eerst mijn eigen controle. Daarna pas ronde A gelezen. Ik heb niets in het spel getest en geen code gewijzigd.

## Telling

| Ernst | Aantal | Punten |
|---|---|---|
| FOUT | 3 | G1, G2, G3 (alle drie in de groene regel en de beloningstip) |
| T (twijfel / kleine verbetering) | 7 | G4, G5, G6, G7, G8, G9, G10 |
| OK | 7 | G11 t/m G17 |

Wat dit voor de release betekent: de drie FOUTEN zitten in de uitlegzin achter de groene regel ("waarom beter").
Een speler kan een groene "beter" krijgen met een reden die niet klopt.
Bij G2 kan hij zelfs "beter" zien bij twee spullen die volgens MH's eigen weging precies gelijk zijn.
De gebied-tip zelf heeft geen FOUT. Hij heeft wel twee gaten (G7, G8).

Gelezen code (GEMETEN door lezen, 6 dec 2026):
- `Modules\ForeverQuestHint.lua`: Score r.338-355, Explain r.525-590, Sidegrade r.825-836, IsBetter r.838-882, de berekening van ds/dsta/darm r.928-935.
- `Modules\ForeverMainStats.lua`: r.24-51, BY_TREE, en ForeverStatDef r.181-191.
- `Modules\ForeverDoNow.lua`: StatSentence r.290-339 en StatLines r.341-360.
- `Modules\ForeverZoneTip.lua`: CurrentZone r.60-74 en Decide r.82-124.
- `Modules\ForeverZoneLevelData.lua`: helemaal.
- `tools\forever_zonelevels.py`: helemaal.

---

## FOUTEN

### G1. FOUT: "geen statverschil" terwijl er een hoofdstat afgaat
- **Wat de speler ziet** (AFGELEID uit de code, Explain r.568-585):
  - Shaman, Paladin of Ret: een beloning met 1 Strength minder en 60 Armor meer.
    De regel wordt: `-1 Strength, +60 Armor (more armor, no stat difference)`.
  - Prot: 1 Stamina minder en 60 Armor meer.
    De regel wordt: `-1 Stamina, +60 Armor (more armor, no stat difference)`.
- **Waarom het gebeurt:**
  - Shaman: ds = -1 + 60 x 0.02 = +0.2. Prot: ds = -1 + 60 x 0.025 = +0.5.
  - Sidegrade gaat niet af. dsta is 0, omdat Stamina in `minor` of in `main` zit (r.347). Het armorverlies telt niet mee als ARMOR in `minor` zit (r.834).
  - IsBetter geeft dus "beter" (r.872).
  - In Explain kijkt `statDiff` (r.574-579) alleen naar de minor-stats zonder ARMOR. De hoofdstats telt hij niet. Dus kiest hij `FQH_WHY_ARMOR`.
  - Het commentaar op r.572-573 zegt zelf: "Only Armor differs (no stat at all)". De code controleert dat "no stat at all" niet.
- **Bewijs:** AFGELEID uit de code. De gewichten zijn GEMETEN: MainStats r.31 en r.48, en BY_TREE Prot.
- **Kleinste voorstel:** zet in Explain ook `statDiff = true` als de hoofdstats verschillen:
  `MainOnly(row.stats, main) ~= MainOnly(row.worn and row.worn.stats, main)`.
  Dan volgt `FQH_WHY_MINOR_FMT` ("the extra stats outweigh it"). Dat klopt hier wel.

### G2. FOUT: rekenruis maakt "precies gelijk" tot een groene "beter"
- **Wat de speler ziet** (GEMETEN met het scratch-script `fpcheck.py`, 6 dec 2026, Python-doubles):
  - Een Shaman (of Paladin/Ret) draagt een riem met +2 Stamina. De beloning heeft +3 Agility.
  - Volgens MH's eigen weging is dat precies gelijk: 3 x 0.2 = 0.6 en 2 x 0.3 = 0.6.
  - Maar de computer rekent: ds = +1.11e-16. Dat is groter dan 0, dus de beloning is "beter".
  - De regel: `+3 Agility, -2 Stamina (the extra stats outweigh it for a Shaman)`.
  - Andersom (+2 Stamina tegen gedragen +3 Agility) geeft ds = -1.11e-16: geen verdict. Het oordeel hangt dus af van welk spul je toevallig draagt.
  - Prot: +3 Agility tegen +2 Intellect geeft ds = +5.55e-17. Ook daar komt er een groene "beter".
- **Hoe vaak** (GEMETEN, dezelfde run, 200.000 willekeurige paren per stat-rij, seed 6122026):

  | Stat-rij | Precies gelijk | Ruis wordt "beter" | Ruis wordt "slechter" |
  |---|---|---|---|
  | Shaman / Paladin-classrij | 1074 | 89 | 74 |
  | Ret (equal, spellW 0.5) | 1216 | 64 | 47 |
  | Prot | 1145 | 101 | 120 |

  Dus heeft 9 tot 19 procent van de precieze gelijkstanden ruis.
- **Waarom ik dit veilig naar Lua mag vertalen:** Lua 5.1 rekent met dezelfde doubles. Bij elk voorbeeld heb ik alle volgordes van `pairs` geprobeerd. Elke volgorde gaf dezelfde uitkomst. Die vertaling is AFGELEID: niet in het spel gemeten.
- **Kleinste voorstel:** rond in Score af, bijvoorbeeld `s = math.floor(s * 1000 + 0.5) / 1000`. Of gebruik in IsBetter en Explain een marge: `ds > 1e-6` in plaats van `ds > 0`, en `math.abs(ds) < 1e-6` geldt als 0.

### G3. FOUT: precies gelijk met meer armor geeft "more armor, no stat difference", terwijl er een stat afgaat
- **Wat de speler ziet** (AFGELEID uit de code; de ds is GEMETEN met `fpcheck.py`):
  - Een Shaman draagt +1 Agility en 50 Armor. De beloning heeft 60 Armor.
  - ds = 60 x 0.02 - (0.2 + 50 x 0.02) = 0, en in de computer ook precies 0.0.
  - IsBetter r.881: `dsta == 0 and darm > 0` geeft "beter".
  - Explain r.568-569 kiest `FQH_WHY_ARMOR`.
  - De regel wordt: `-1 Agility, +10 Armor (more armor, no stat difference)`.
- **Waarom het fout is:**
  - Bij deze stat-rijen zit Armor al in ds.
  - Als ds precies 0 is en darm niet 0, dan móét er een andere gewogen stat gedaald zijn.
  - "No stat difference" is hier dus altijd onwaar.
  - Bovendien telt Armor twee keer: eerst in ds, daarna nog eens als tiebreak.
  - Met meer DPS geldt hetzelfde voor `FQH_WHY_DPS`.
- **Waar ik het deels oneens ben met beide onderbouwings-docs** (SHAMAN_STATWAARDE_RONDE_B en PROT_PALADIN_STATS_RONDE_B):
  - Zij noemen de armor-tiebreak bij een precieze gelijkstand "geen kwaad".
  - Over het oordeel kun je twisten: één punt Armor breekt een gelijkspel. Dat is beleid, en Rob kiest.
  - Maar de zin die de speler leest, is onwaar. Daar ben ik het niet mee eens.
- **Kleinste voorstel:**
  - (a) Toon in Explain `FQH_WHY_ARMOR` en `FQH_WHY_DPS` alleen als er geen stat en geen spell damage verschilt. Gebruik daarvoor dezelfde controle als in G1, plus de minor-stats.
  - (b) Rob kiest of IsBetter de darm-tiebreak overslaat als `curMinor.ARMOR` gezet is. Dan wordt zo'n geval stil, zoals elke andere gelijkstand.

---

## T (twijfel of kleine verbetering)

### G4. T: Hunter met alleen meer Stamina krijgt "main stats for a Hunter"
- **Wat de speler ziet** (AFGELEID, Explain r.568 en r.586-587):
  - Een Hunter (nu met stamTie = true, MainStats r.35) krijgt een beloning met dezelfde hoofdstats en +2 Stamina.
  - ds = 0 en dsta = +2. Daardoor valt Explain in de else-tak.
  - De regel wordt: `+2 Stamina (main stats for a Hunter)`.
  - Stamina is geen hoofdstat van de Hunter. Het is de tiebreak.
- Dit patroon bestond al bij elke class met stamTie (Warrior, Rogue, Priest, Mage). Nieuw is alleen dat de Hunter er nu bij hoort.
- **Kleinste voorstel:** een eigen reden voor `ds == 0 and dsta > 0`, bijvoorbeeld "same main stats, more Stamina". Dat is een nieuwe sleutel, dus er zijn vertalingen nodig. Rob beslist.

### G5. T: de MINOR-zin zegt "outweigh it" terwijl er niets te compenseren valt
- `FQH_WHY_MINOR_FMT` ("the extra stats outweigh it for a %s"; nl "de extra stats wegen zwaarder voor een %s") komt ook als:
  - de hoofdstats gelijk blijven (de voorwaarde is `<= 0`, r.571) en alleen een minor-stat stijgt;
  - een Ret of Prot alleen meer spell damage krijgt (spellDiff, r.580). Spell damage is geen "extra stat" in de zin van `minor`;
  - er óók een minor-stat daalt, bijvoorbeeld bij een Shaman `-2 Stamina, +40 Armor` (ds = +0.2).
    Dat is volgens de gewichten waar, maar "extra stats" leest als "alleen winst".
- Dit is niet onwaar. De zin is wel onduidelijk.
- **Bewijs:** AFGELEID uit de code.
- **Kleinste voorstel:** een woordkeus die bij beide gevallen past, bijvoorbeeld "the other stats tip it for a %s". Of laat het zo; dit is geen releaseblokker.

### G6. T: Paladin-classrij en Ret gebruiken de Shaman-gewichten zonder eigen onderzoek
- GEMETEN, MainStats r.26-27: "the Shaman's weights, not researched for the Paladin on their own".
- Rob heeft dit goedgekeurd ("alles ja"). Dit is dus beleid en geen fout.
- Ik meld het omdat de releaseregel om een controleronde vraagt. De gewichten zelf heeft niemand voor de Paladin onderzocht.
- Er is één extra verschil (AFGELEID): de Paladin-classrij heeft spellW 0.5 en `later` (Champion of the Light). De Shaman-onderbouwing ging niet over spell damage. Hoe 0.02 Armor zich verhoudt tot 0.5 per punt spell damage, heeft niemand afgewogen.

### G7. T: de gebied-tip zwijgt op level 59 en springt op 58 naar een ander continent
- **Stil op 59:**
  - Op level 59 in Blasted Lands, Western Plaguelands, Azshara, Felwood en Un'Goro is het gebied "te laag", maar er komt geen tip.
  - Reden: Decide eist `hi >= level + 2` (r.112), dus hi ≥ 61. De hoogste hi in de tabel is 60, alleen Winterspring (GEMETEN, LevelData r.50).
  - Uitkomst van `zonesim.py`, mijn naspeling van Decide (AFGELEID). Op 60 zwijgt hij overal. Dat is logisch als 60 het eindlevel is, maar dat eindlevel heb ik niet gemeten.
- **Ander continent op 58:**
  - Op level 58 in Blasted Lands of Western Plaguelands wijst de tip naar Winterspring (Kalimdor).
  - Eastern Plaguelands (54-59) en Burning Steppes (50-59) liggen op hetzelfde continent. Ze vallen af omdat hi 59 kleiner is dan 60.
- **Kleinste voorstel:** `hi >= math.min(level + 2, hoogste hi in de tabel)`. Dat lost 59 op. Voor 58 moet Rob kiezen tussen "+2" en "+1". Allebei is één getal.

### G8. T: vanaf Zephras Isle springt de tip per level heen en weer tussen de continenten
- Zephras Isle heeft parent 947 (Azeroth). Elk ander gebied krijgt dus +100 straf, en de kandidaten worden alleen op het midden van hun levels vergeleken (Decide r.113).
- Uitkomst van `zonesim.py` (AFGELEID):
  - **Alliance:** L13 Westfall, L14 Loch Modan, L15-17 Darkshore (Kalimdor), L18-20 Redridge (Oostelijke Koninkrijken).
  - **Horde:** L13-16 Silverpine, L17-18 Barrens (Kalimdor), L19-20 Redridge.
- Wie elk level opnieuw kijkt, ziet de pijl over de zee heen en weer springen.
- **Kleinste voorstel:** laat de 100-straf wegvallen als het huidige gebied parent 947 heeft, en kies vast het continent van de eerste tip. Of geef per factie één vaste vervolgzone voor Zephras. Rob beslist.
- **Niet gecontroleerd:** of Horde-spelers in Redridge (FactionGroupMask 0, dus "beide", GEMETEN) echt quests hebben. Hetzelfde geldt voor Silverpine L21 → Redridge.

### G9. T: de FZONE-teksten in fr, es en ru zijn letterlijk vertaald
- "Your zone is getting too low" is fr "trop basse", es "baja", ru "слишком низкой".
- Het is te begrijpen, maar het klinkt als een vertaling.
- Markup, `%s` en `%d-%d` zijn overal heel (GEMETEN, grep).
- Dit is geen releaseblokker.

### G10. T (stijl, bestond al): dubbele haakjes
- WhoFor geeft "Hunter (Beast Mastery)" als er een richting gekozen is (GEMETEN, r.492-501).
- De haakjes om de reden komen uit de tekst-sleutels (GEMETEN, enUS r.5396-5399):
  `FQH_TAKE_EMPTY_FMT` "Take %s: %s (%s). ...", `FQH_TAKE_FMT` "Take %s: %s over what you wear (%s).",
  `FGEAR_TIP_FMT` "MH: %s over what you wear (%s).". De reden komt op de laatste `%s`.
- Zo ontstaat bijvoorbeeld `MH: +2 Stamina over what you wear (main stats for a Hunter (Beast Mastery)).`
- **Bewijs:** de sleutels en WhoFor zijn GEMETEN door lezen. De samengestelde zin is AFGELEID (niet op een scherm gezien).
- **Kleinste voorstel:** in WhoFor `%s, %s` of `%s %s` gebruiken in plaats van `%s (%s)`.

---

## OK

### G11. OK: Hunter zonder richting, de Stamina-zin (punt 1)
- MainStats r.35: HUNTER `stamTie = true`, zonder `minor` (GEMETEN).
- DoNow r.335-336 plakt dan `FDONOW_STATS_STAM_TIE` achter de zin. In enUS is dat "Equal? Take the one with more Stamina." (GEMETEN).
- De beloningstip doet hetzelfde. In Score r.347 telt de tie, omdat Stamina niet in `main` en niet in `minor` zit. IsBetter r.881 kiest bij ds = 0 het spul met meer Stamina (AFGELEID).
- De zin en de tip zeggen dus hetzelfde. Survival (BY_TREE Hunter[3]) had dit al.
- Ter info, buiten de delta: StatSentence (DoNow r.290-309) gebruikt altijd `def.main` en nooit `def.later` (GEMETEN: in ForeverDoNow.lua komt `.later` niet voor).
  Na Careful Aim zegt "Doe dit nu" bij een Hunter dus nog "Agility, then Spirit". De tip rekent dan met Agility en Intellect (QuestHint r.307-308).
  Bij de Paladin-classrij geldt hetzelfde na Champion of the Light. Dit bestond al.

### G12. OK: Shaman, Paladin-classrij, Ret en Prot tonen geen Stamina-zin
- stamTie = false op MainStats r.29 en r.47, BY_TREE Prot, Ret en Shaman[2] (GEMETEN).
- Dus geen STAM_TIE-zin, en Stamina telt niet twee keer.

### G13. OK: Sidegrade ("about equal") gaat niet ten onrechte af bij de minor-rijen
- dsta is 0 als Stamina in `minor` of `main` zit (r.347 en r.933).
- Armorverlies telt niet mee als ARMOR in `minor` zit (r.834). Dus geldt `loss = 0`.
- **Bewijs:** AFGELEID.

### G14. OK: de teksten van punt 3 (markup, spelwoorden, grammatica met een ingevulde naam)
Alles GEMETEN door grep in de Locales, 6 dec 2026.
- **enUS** r.5303, 5394, 5395 en **nlNL** r.4361, 4445, 4446: "for a %s", "voor een %s" en "voor de %s". Dat klopt met "Shaman" en met "Paladin (Retribution)".
- **de** (Translations2026 r.20608, 20624, 20625): "für die Klasse %s". Er hoeft dan geen naamval achter de classnaam. De fout "für einen Schamane" (ronde A F10) is weg.
- **fr** r.20852 ("pour la classe %s") en r.20868-9 ("pour un %s"): met "un" klopt het voor de mannelijke classnamen die de client toont.
- **es** r.21096 ("para la clase %s") en r.21112-3 ("para un %s"): idem.
- **pt** r.21340, 21356, 21357: zonder lidwoord ("para %s", "de %s"). Dat is veilig.
- **ru** r.6377, 6553, 6554: "класса %s" en `Для класса "%s"`. Na "класса" mag de naam in de eerste naamval blijven staan.
- **FZONE-teksten:** `%s` en `%d-%d` staan in elke taal op een logische plek. Ook de de-variant "(Stufe %d-%d)" en de ru-variant "Стрелка к зоне %s" kloppen.

### G15. OK: de gebiedstabel klopt met Blizzards data (40 gebieden)
- Ik heb `run forever_zonelevels` droog gedraaid: Forever-build 1.60.1.71309, 6 dec 2026 (GEMETEN).
  - Dat gaf 40 gebieden, precies gelijk aan het Lua-bestand.
  - Deadwind Pass valt nu af ("only 2 sub-area(s) left after outliers"). Moonglade valt af (2).
  - De zes steden vallen af (hun zone-rij heeft level 10). Mount Hyjal en Shen'dralas vallen af (geen levels).
- **Steekproef van 5 gebieden die ronde A niet deed** (GEMETEN, AreaTable en UiMapAssignment, Forever 71309):

| Gebied | UiMap / Area | Factie (mask) | Sub-areas | Levels in de data | Tabel | Klopt |
|---|---|---|---|---|---|---|
| Westfall | 1436 / 40 | A (2) | 15 | 9 t/m 18 | 9-18 | ja (laagste 9 > 5, dus niet vanaf 1) |
| Silverpine Forest | 1421 / 130 | H (4) | 15 | 10 t/m 20 | 10-20 | ja |
| Hillsbrad Foothills | 1424 / 267 | B (0) | 12 | 20 t/m 31 | 20-31 | ja |
| Thousand Needles | 1441 / 400 | B (0) | 11 | Scalding Ridge 6 valt af (18 van de buur); Shimmering Flats 35 blijft (precies 5 van de buur) | 24-35 | ja, randgeval van de regel |
| Azshara | 1447 / 16 | B (0) | 21 | 42 (Ruined Reaches) t/m 55 (Temple of Arkkoran) | 42-55 | ja |

### G16. OK (deels niet gemeten): steden en kaartjes binnen een gebied
- CurrentZone (r.60-74) loopt via `parentMapID` omhoog tot een gebied uit de tabel (GEMETEN door lezen).
- De zes steden (1453-1458) staan niet in de tabel (GEMETEN, droge run 6 dec 2026: "city (zone row level 10)").
- **Niet nagemeten:** de parent van elke stad in UiMap. Is dat het continent, dan zwijgt de tip in een stad (AFGELEID).
  Is de parent een gebied uit de tabel (bijvoorbeeld Undercity onder Tirisfal), dan doet de tip alsof je in dat gebied
  staat. Dat is niet schadelijk, maar ik heb het niet gemeten. Meten kan met
  `run gamedata db2 UiMap ID=1453,1454,1455,1456,1457,1458 --game forever`.
- In een instance en in een gevecht zwijgt hij ook (r.83-90, GEMETEN door lezen).

### G17. OK: het eerste advies per factie, direct na elk gebied
- Uitkomst van `zonesim.py` (AFGELEID uit Decide, met de 40 gemeten gebieden):

| Waar je bent | Level | Tip |
|---|---|---|
| Durotar (H) | L11 | Barrens |
| Tirisfal (H) | L13 | Silverpine |
| Elwynn (A) | L11 | Westfall |
| Dun Morogh (A) | L13 | Westfall |
| Teldrassil (A) | L12 | Darkshore |
| Silverpine (H) | L21 | Redridge (zie G8) |
| Darkshore (A) | L20 | Stonetalon |
| Barrens (H) | L26 | Ashenvale |
| Alterac | L40 | Riverglades |
| Badlands | L46 | Searing Gorge |
| Blasted Lands | L56 | Eastern Plaguelands |

- Dat zijn allemaal gebieden op hetzelfde continent, met levels die passen.
- Een tip naar een gebied van de andere factie heb ik niet gezien.

---

## Waar ik het oneens ben met ronde A

1. **A F7 ("geen onware bewering" in de groene regel): oneens.** Zie G1, G2 en G3. De reden "more armor, no stat difference" kan onwaar zijn, en rekenruis kan een groene "beter" maken bij een precieze gelijkstand.
2. **A F2 ("klein en schadeloos"): deels eens.** De Stamina-zin zelf klopt (G11). Maar bij alleen meer Stamina zegt de beloningstip "main stats for a Hunter" (G4).
3. **A F17 (gebied-tip OK): eens met de OK, maar A miste twee gaten.** Het gat op level 59 en de sprong naar een ander continent op 58 (G7), en het heen en weer springen vanaf Zephras (G8).
4. **A F5, F10 en F14 zijn al opgelost in de huidige code** (GEMETEN):
   - F5 (Paladin/Ret stamTie): nu false, MainStats r.28-29.
   - F10 ("für einen Schamane"): nu "für die Klasse %s", Translations2026 r.20624-20625.
   - F14 (Deadwind Pass): de header van de tool en de droge run tonen dat het weg is.
   - A schreef "41 gebieden". Nu zijn het er 40.
5. **Eens met A** over F4, F9, F11 en F12.

## Wat ik niet kon controleren

- Niets in het spel getest. Alle "wat de speler ziet"-regels zijn AFGELEID uit de code, niet op een scherm gezien.
- De Stamina-, Armor- en level-woorden per client heb ik niet zelf in de client gemeten. Ronde A deed dat wel.
- Of de gewichten (0.2 / 0.3 / 0.02 en 0.025 / 0.15 / 0.1 / 0.1) goed zijn. Dat is beleid uit de onderbouwings-docs, en Rob heeft het goedgekeurd.
- Dat level 60 het eindlevel van Forever is (AFGELEID uit de tabel).
- Of het midden van een gebied (pijl op 50,50, ZoneTip r.147) ergens bereikbaar ligt en niet in een meer of op een berg.
- Of Horde-spelers in Redridge quests hebben (G8).
- De UiMap-parent van de zes steden (G16). Ik stopte op verzoek van de coördinator vóór die meting.

## Over de leesregel voor docs

Mijn vaste regel zegt: lees niets onder `MidnightHelper/docs/`.
De taak noemde zelf vier bestanden daar. Ik heb alleen die gelezen:
- de twee onderbouwings-docs (SHAMAN_STATWAARDE_RONDE_B en PROT_PALADIN_STATS_RONDE_B);
- ronde A (CONTROLERONDE_A_2026-12-06.md), pas na mijn eigen controle;
- dit uitvoerbestand.

Mijn hulpscripts `fpcheck.py` en `zonesim.py` staan in mijn scratchpad, niet in de repo.
