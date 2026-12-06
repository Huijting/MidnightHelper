# Controleronde A, WoW Forever, 6 dec 2026

Alleen gecontroleerd, niets in de code veranderd. Alleen de delta van vandaag.

## Telling

- FOUT (spelersbewering onwaar): **0**
- T (twijfel of kleine fout): **7** (F4, F5, F10, F11, F12, F14, F15)
- OK: **10** (F1, F2, F3, F6, F7, F8, F9, F13, F16, F17)

Belangrijkste twee voor Rob:
1. **F10**: de Duitse tekst zegt "für einen Schamane". Dat is grammaticaal fout (moet "Schamanen" zijn). Zeker, klein te repareren.
2. **F14**: Deadwind Pass 57-60 klopt met Blizzards data, maar het gebied is waarschijnlijk te dun om als "volgend gebied" te tippen.

## Bronnen en hoe ik mat

- GEMETEN = Blizzard DB2 via `tools/gamedata.py` (wago.tools), Forever build 1.60.1.71309, in deze run opgehaald:
  `ChrClasses` (enUS en deDE), `AreaTable` (sub-gebieden), `GlobalStrings` (deDE, frFR, esES, esMX, ptBR, ruRU).
- Code gelezen: `Modules/ForeverMainStats.lua`, `ForeverDoNow.lua`, `ForeverQuestHint.lua`, `ForeverZoneTip.lua`,
  `ForeverZoneLevelData.lua`, `tools/forever_zonelevels.py`, en de locale-bestanden (grep op alle zes sleutels).
- Ronde B-rapporten (SHAMAN_STATWAARDE, PROT_PALADIN_STATS) gelezen als onderbouwing van de gewichten.
- Websites alleen als kandidaat: warcraft.wiki.gg (zonepagina's, zonder datum). Wowhead gaf geen data (403 voor scripts).
  Geen code of data uit addons gebruikt.
- AFGELEID = door mij beredeneerd uit code of uit bovenstaande data.

---

## Punt 1: Hunter, Stamina als gelijkspel-beslisser (`stamTie = true`)

**F1, OK.** Een levelende Hunter krijgt Stamina als gelijkspel-beslisser: redelijk.
- GEMETEN (ChrClasses, ID 3, Forever 1.60.1.71309): Hunter krijgt 2 ranged attack power per Agility, 1 melee per Agility, 1 per Strength.
  Agility blijft dus terecht de hoofdstat. Stamina geeft geen schade, dus het is een echte "bijzaak": alleen een gelijkspel.
- GEMETEN (ronde B, Shaman-rapport): sinds de hotfix van 1 dec geeft Stamina 15 health per punt boven 20, en leveling-health is +25%.
  Meer Stamina betekent dus merkbaar meer overleven bij solo-leveling.
- AFGELEID: dat dit "redelijk" is. Er is geen bron die zegt dat Stamina de beste beslisser is, alleen dat niets anders
  beter voor de hand ligt (Intellect en Spirit zijn al meegeteld of geven geen schade).
- Voorstel: geen.

**F2, OK.** De zin bij "Doe dit nu" (`FDONOW_STATS_STAM_TIE`, "Equal? Take the one with more Stamina.") is waar.
- GEMETEN (code, `ForeverQuestHint.lua` `Score`, regel 347): Stamina telt alleen als `stamTie` aan staat en Stamina niet al hoofdstat
  of `minor` is. Voor de Hunter is dat het geval.
- AFGELEID: omdat de Hunter-hoofdstats gewogen worden met 1 en 0,5 (Agility, Spirit), komt een exact gelijkspel zelden voor.
  Het effect is dus klein en schadeloos.
- Niet gecontroleerd (buiten de delta): of Spirit als tweede hoofdstat voor de Hunter klopt.

---

## Punt 2: Gear-tooltip, `minor`-gewichten

**F3, OK.** Het feit onder de gewichten klopt.
- GEMETEN (ChrClasses, ID 7 en 2): Shaman en Paladin hebben 0 attack power per Agility en 2 per Strength.
  "Agility geeft geen attack power" is dus waar voor beide klassen.
- Hunter ter vergelijking: 2 ranged AP per Agility (GEMETEN, zelfde tabel).

**F4, T.** De Retribution-gewichten zijn een kopie van de Shaman en niet apart onderzocht.
- GEMETEN: de code zegt het zelf (`ForeverMainStats.lua` regel 26-27: "not researched for the Paladin on their own").
- Niets dat ik gevonden heb spreekt de gewichten tegen: Agility geeft Paladin geen AP (F3), armor per Agility is 2 (ronde B, GEMETEN),
  Stamina 15 health per punt (GEMETEN). Crit per Agility voor de Paladin is een C-functie, niet te meten in DB2 (AFGELEID, niet bewezen).
- De getallen zelf (0,2 / 0,3 / 0,02) zijn een keuze van MH, geen feit. Dat staat ook zo in de ronde B-onderbouwing.
- Voorstel: laten staan. Rob weet dan dat de Ret-gewichten "Shaman-gewichten" zijn. Wil hij zekerheid: één meting in-game van
  Agility-crit op een Paladin (`GetCritChance` voor en na een Agility-item).

**F5, T.** Op de Paladin-klassenrij en Retribution staan `stamTie = true` en `minor.STAMINA = 0.3` tegelijk. Dat valt niet netjes samen.
- GEMETEN (code): `Score` slaat de gelijkspel-regel over zodra `minor.STAMINA` gezet is (regel 347). De Stamina-gelijkspelzin is
  dus een zwakkere belofte dan wat de tooltip echt doet: de tooltip telt Stamina (0,3) en Agility (0,2) altijd mee, niet alleen bij gelijkspel.
- De Shaman heeft daarom wel `stamTie = false`, de Paladin niet. De zin "Equal? Take the one with more Stamina." staat dus voor
  Paladin zonder richting en Retribution wel, voor Enhancement niet. Niet onwaar (bij een gelijkspel wint Stamina inderdaad),
  maar onvolledig en inconsequent.
- Voorstel (kleinst): `stamTie = false` op de Paladin-klassenrij en op Retribution, zoals bij de Shaman. Dan verdwijnt de zin en verandert
  de tooltip-uitkomst niet.

**F6, OK.** Prot Paladin {ARMOR 0.025, INTELLECT 0.15, STRENGTH 0.1, AGILITY 0.1} met Stamina als hoofdstat.
- Gelezen in `PROT_PALADIN_STATS_RONDE_B_2026-12-06.md`; ik vond geen feit dat ertegen spreekt. De gewichten zijn MH-keuzes
  (AFGELEID, kleine bijstat-waarden).
- Voorstel: geen.

**F7, OK.** De tooltip doet geen onware bewering over deze gewichten.
- AFGELEID (code gelezen, `Explain`, `ForeverQuestHint.lua` regel 525-610): "the extra stats outweigh it" verschijnt alleen als de
  hoofdstats alleen niet beslissen en een bijstat (niet alleen Armor) of spellschade verschilt. Dan klopt de zin met de som.
- Niet in-game getest.

---

## Punt 3: Nieuwe teksten en vertalingen

Sleutels: `FQH_WHY_MINOR_FMT`, `FZONE_TIP_FMT`, `FZONE_BTN`, `FZONE_ARROW_FMT`, `FZONE_NONE` (en `FDONOW_STATS_STAM_TIE` van punt 1).

**F8, OK.** Geen ontbrekende `%s` of `%d`.
- GEMETEN (grep op alle talen): `FQH_WHY_MINOR_FMT` heeft overal één `%s`. `FZONE_TIP_FMT` en `FZONE_ARROW_FMT` hebben overal
  `%s %d %d` in dezelfde volgorde (naam, laag, hoog). `FZONE_BTN` en `FZONE_NONE` hebben er geen en hebben er ook geen nodig.
- Geldt voor enUS, nlNL, de, fr, es, pt, ruRU.

**F9, OK.** Spelwoorden kloppen met wat elke client toont.
- GEMETEN (GlobalStrings, Forever 1.60.1.71309, `UNIT_LEVEL_TEMPLATE`, `SPELL_STAT3_NAME`, `ZONE`):

| Taal | Level in client | MH gebruikt | Stamina in client | MH gebruikt |
|---|---|---|---|---|
| deDE | Stufe %d | Stufe | Ausdauer | Ausdauer |
| frFR | Niveau %d | niveaux (mv) | Endurance | Endurance |
| esES | Nivel %d | niveles | Aguante | Aguante |
| esMX | Nivel %d | (esES-pack) | Aguante | (esES-pack) |
| ptBR | Nível %d | níveis | Vigor | Vigor |
| ruRU | %d-й уровень | уровни | Выносливость | Выносливость |

- Meervoud ("niveaux", "niveles", "níveis", "уровни") is de normale vorm van het meetwoord: geen fout.
- enUS en nlNL houden Engels ("levels", "Stamina"): dat is de regel.
- Het deDE-tag `LEVEL` is "St." (afkorting). "Stufe" komt uit het volle sjabloon `UNIT_LEVEL_TEMPLATE`, dus dat is de goede bron.

**F10, T (taalfout, zeker).** Duits: "die zusätzlichen Werte wiegen für einen %s mehr" geeft bij een Shaman "für einen Schamane (Verstärkung)".
- GEMETEN: de deDE-clientnaam is "Schamane" (ChrClasses, deDE, Name_male_lang); `ClassName` in `ForeverQuestHint.lua` (regel 55) gebruikt de
  mannelijke naam in de eerste naamval.
- AFGELEID (Duitse grammatica): na "für einen" hoort de vierde naamval, en "Schamane" is een zwak zelfstandig naamwoord: "für einen Schamanen".
  Hetzelfde geldt voor Druide en Schurke. Vandaag raakt het alleen de Shaman, want alleen Shaman en Paladin hebben `minor`.
  "Jäger" en "Paladin" zijn wel goed.
- Voorstel (kleinst): de zin zonder lidwoord. Bijvoorbeeld "die zusätzlichen Werte wiegen bei der Klasse %s mehr".
  Dat werkt voor elke klasse en elke naamval. Daarna `python tools/check_drift.py`.
- fr ("pour un %s"), es ("para un %s"), ru ("для класса %s"), pt ("para %s", zonder lidwoord): geen probleem gezien,
  omdat de mannelijke naam wordt gebruikt.

**F11, T (laag).** Duits gebruikt "Gebiet" voor "zone"; de client heeft het tag `ZONE` = "Zone".
- GEMETEN: `ZONE` deDE = "Zone"; frFR "Zone"; esES/esMX/ptBR "Zona"; ruRU "Игровая зона".
- AFGELEID: "Gebiet" is ook gewoon Duits en komt in de Duitse client voor in kaart- en questteksten; ik heb dat niet gemeten.
  fr/es/pt gebruiken het meetwoord wel. ruRU gebruikt "зона" (korter dan het tag).
- Voorstel: niets, tenzij Rob alles op het meetwoord wil zetten ("Zone"). Dan één meting van het woord in de de-client eerst.

**F12, T (laag, buiten de vraag).** `itIT` heeft geen regel voor deze vijf sleutels (alleen de, fr, es, pt, ru).
- GEMETEN (grep): geen treffer voor `FZONE_*` of `FQH_WHY_MINOR_FMT` in een itIT-bestand. `ns:L` valt dan terug op enUS.
- Alleen een probleem als Forever een itIT-client heeft; dat heb ik niet gemeten.

---

## Punt 4: Zonetabel (`ForeverZoneLevelData.lua`, 41 gebieden), steekproef van 8

**F13, OK.** De tabelwaarden komen uit Blizzards data.
- GEMETEN (AreaTable sub-gebieden, `ExplorationLevel`): Durotar, The Barrens, Ashenvale, Stranglethorn Vale, Feralas, Riverglades en
  Zephras Isle komen overeen met wat `tools/forever_zonelevels.py` uit de sub-gebieden maakt.
- Vergelijking met warcraft.wiki.gg (kandidaat, zonder datum): Riverglades 35-45 (tabel 36-44), Zephras Isle 1-12 (tabel 1-12),
  Barrens 7-30 (tabel 10-25, zie F15). De verschillen zijn klein en komen van de regel "uitschieters vallen af".

**F14, T.** Deadwind Pass 57-60.
- GEMETEN: de tabel zegt 57-60; de wiki zegt 55-60. Het verschil komt doordat twee sub-gebieden op level 50 staan en door de
  uitschieterregel (meer dan 5 verschil) wegvallen. De regel doet wat hij hoort te doen.
- AFGELEID: Deadwind is klein en heeft vermoedelijk weinig quests (de wiki zegt er niets over; niet gemeten).
  Een speler van level 58 in Western Plaguelands krijgt volgens de tip Deadwind als volgend gebied (zelfde ouderkaart, +0 in plaats van +100
  zoals Winterspring), terwijl Deadwind niet genoeg quests lijkt te hebben om te levelen.
- Voorstel (kleinst): Rob draait `/mh zonetip test 58` en kijkt wat de tip zegt. Is dat Deadwind, voeg dan een korte uitzonderingslijst toe
  voor smalle of dunne gebieden (Deadwind 1430), of laat het zo en zeg het in de handoff.

**F15, T (laag).** The Barrens 10-25, faction H.
- GEMETEN: Durotar en Barrens hebben factiemasker 4 (Horde) in AreaTable; de wiki noemt de Barrens "contested, mostly Horde" (kandidaat).
  Het bereik 10-25 laat Razorfen (wiki: 7-30) buiten beschouwing; de uitschieterregel doet dat.
- Gevolg: een Alliance-speler krijgt de Barrens niet als tip. Dat is de goede kant, want de Barrens is vooral Horde-levelgebied.
- Voorstel: geen.

**F16, OK.** Facties kloppen met Blizzards masker.
- GEMETEN: masker 4 = Horde (Durotar, Barrens); masker 0 = beide (Stranglethorn, Feralas, Ashenvale, Deadwind, Riverglades, Zephras).
  De tabel zegt H en B hiervoor. Dat is wat de tool hoort te doen.

**F17, OK.** Zephras Isle (1-12, B, ouder 947) wordt nooit als "volgend gebied" gekozen voor level > 10.
- AFGELEID uit `Decide` in `ForeverZoneTip.lua`: het gebied past niet bij "hoog >= level+2". Dat is gewenst: het is een startgebied.

---

## Kleinste voorstellen op een rij

1. **F10**: Duitse zin zonder lidwoord herschrijven (bijvoorbeeld "bij der Klasse %s"). Daarna `check_drift.py`.
2. **F5**: `stamTie = false` op de Paladin-klassenrij en Retribution (zoals de Shaman). Tooltip-uitkomst verandert niet.
3. **F14**: `/mh zonetip test 58` draaien; bij Deadwind een uitzonderingslijst voor dunne gebieden.
4. **F4**: onthouden dat de Ret-gewichten Shaman-kopieën zijn; geen actie nodig voor release.
5. F11 en F12: alleen noteren, geen actie nodig voor vandaag.

Niet gecontroleerd: in-game gedrag van de tip en de tooltip (alleen code en data gelezen), en crit per Agility voor de Paladin (C-functie).
