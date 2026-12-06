# Shaman statwaarde, ronde B (controle en weging) - 6 dec 2026

**Gewichten per punt (Strength = 1): Agility 0,2 · Stamina 0,3 · Armor 0,02.** Voor een Shaman zonder richting of Enhancement, solo levelen. Alle drie AFGELEID.

Ik heb alleen onderzoek gedaan en geen code gewijzigd.
Onder `docs/` heb ik alleen het ronde A-bestand gelezen (dat stond de opdracht toe). Verder heb ik alleen dit bestand geschreven.
GEMETEN = gezien in een genoemde bron met datum. AFGELEID = zelf beredeneerd.

## 1. Toetsing van ronde A

| # | Getal van A | Oordeel | Waarom |
|---|---|---|---|
| 1 | Crit per Agility bij level 15-25: 8,2 / 9,4 / 10,3 Agility per 1% crit | ONZEKER (waarschijnlijk goed) | foreverdb heb ik op 6 dec opnieuw gelezen ("build 1.60.1.71309, extracted 2026-12-05"). Het gaf dezelfde getallen (GEMETEN). Maar de client rekent crit niet in Lua uit. Hij vraagt het aan de C-functie `GetCritChanceFromStat` (PaperDollFrameStats.lua, Forever-tak 71309, 5 dec; GEMETEN). Ik kan het getal dus niet zelf narekenen. Er is één bron, van een derde partij. Het getal voor level 60 (ongeveer 20) klopt wel bij drie bronnen. Voor de weging maakt het weinig uit: 30% ernaast verandert het Agility-gewicht maar 0,04 (AFGELEID). |
| 2 | 2 armor per Agility | BEVESTIGD | In de client-Lua staat `local ARMOR_PER_AGILITY = 2;` (PaperDollFrameStats.lua, Forever 71309, 5 dec; GEMETEN). foreverdb zegt hetzelfde. |
| 3a | Health per Stamina: 15 (hotfix) of 10 (foreverdb) | 15 BEVESTIGD. 10 is VEROUDERD (FOUT voor nu) | De Blizzard-hotfix van 1 dec zegt: "Stamina now provides 15 health per point (was 10 health per point) of Stamina above 20 points of Stamina." (GEMETEN). De client heeft dit getal niet vast in de code. Hij vraagt het op met `UnitHPPerStamina("player")` (PaperDollFrameStats.lua; GEMETEN). De "10" van foreverdb komt dus waarschijnlijk uit een oude of vaste tabel (AFGELEID). |
| 3b | De eerste 20 Stamina geven 1 health per punt | BEVESTIGD | `STAMINA_BREAK = 20;` (PaperDollFrameConstants.lua). De rekenregel in de client is: min(20, Sta) + (Sta boven 20) x UnitHPPerStamina (GEMETEN). Dat klopt met "above 20 points" in de hotfix. |
| 4 | Armor-formule (Classic: armor / (armor + 400 + 85 x level)) | ONZEKER | De client rekent dit niet in Lua uit. Hij vraagt het aan `C_PaperDollInfo.GetArmorEffectiveness(armor, attackerLevel)` (PaperDollFrame.lua, Forever 71309; GEMETEN). De Classic-formule blijft dus onbevestigd. Het plafond van 75% is wel BEVESTIGD (GlobalStrings ARMOR_MAX_EFFECTIVENESS_TOOLTIP, Forever 71309; GEMETEN). |
| 5 | 14 AP = 1 DPS | BEVESTIGD voor de client | `ATTACK_POWER_MAGIC_NUMBER = 14`. De tooltip deelt AP door dit getal voor de extra schade (PaperDollFrameStats.lua; GEMETEN). Dat de server hetzelfde rekent, is AFGELEID: anders zou de tooltip liegen. |
| 6 | Agility geeft de Shaman 0 AP, Strength geeft 2 AP | BEVESTIGD | DB2 ChrClasses, Forever build 1.60.1.71309 (nieuwer dan de 70959 van A), via gamedata op 6 dec. Shaman: AttackPowerPerAgility 0, AttackPowerPerStrength 2, RangedAttackPowerPerAgility 0. Positieve controle: Warrior heeft RangedAttackPowerPerAgility 2 (GEMETEN). |
| 7 | Mental Dexterity 50/100/150% van Intellect (3 nov) | ONZEKER | Het commentaar in MH (ForeverMainStats.lua r.35-38) zegt dat een hotfix van 10 nov het terugzette naar 33/66/100%. Ik vond geen bron voor die hotfix. De Blizzard-hotfixpagina (p/31138095) toont alleen 1 dec en noemt Mental Dexterity niet. Eén zoekopdracht gaf ook niets. Leeg zoeken bewijst niets. Dit raakt het Int-gewicht, niet mijn drie gewichten. |

Extra GEMETEN uit dezelfde client-Lua: `MANA_PER_INTELLECT = 15` en `INTELLECT_BREAK = 20`.

Rob kan twee dingen zelf in het spel nakijken:
- Muis op Stamina. De regel "Increases Health by X" toont zijn echte health uit Stamina.
- Muis op Armor. De regel "Total Armor Physical Damage Reduction: x%" toont zijn echte schadevermindering (string STAT_ARMOR_TOTAL_TOOLTIP; GEMETEN).

## 2. Hoe ik weeg (alles AFGELEID)

Uitgangspunt: solo levelen. Wat telt, is de tijd per mob: de tijd om hem te doden plus de rusttijd (eten, healen). Daarbovenop telt een klein beetje "niet doodgaan".

**Strength (1).**
- 1 Str = 2 AP = 2/14 = 0,143 DPS. Dit is een rekensom op GEMETEN getallen.
- Ik schat Rob's melee-DPS op level 18 op 15 tot 20: zijn wapen doet ongeveer 9-12 DPS, plus AP/14. Dit is NIET gemeten.
- Dus 1 Str = ongeveer 0,7 tot 1,0% sneller doden.
- Wie sneller doodt, krijgt ook minder klappen en hoeft dus minder te rusten. 1 Str scheelt daarom ongeveer 0,7-1,0% tijd per mob.

**Agility (0,2, marge 0,15-0,25).**
- Bij level 18 geeft ongeveer 8,9 Agility 1% crit (dat ligt tussen 8,2 en 9,4). Per punt is dat 0,112% crit.
- Een melee-crit doet dubbele schade. Dat is de Classic-regel; voor Forever is het NIET gemeten.
- Extra DPS per punt = 0,00112 x 15-20 = 0,017-0,022. Gedeeld door 0,143 is dat 0,12-0,16 Str.
- Daarbij komt 2 armor x 0,02 = 0,04.
- Dodge is onbekend. Het levert misschien 0 tot 0,04 op.
- Totaal: 0,16-0,24. Ik neem 0,2.
- Dit telt niet dubbel met het Armor-gewicht. De armor-regel op een item toont alleen de armor van het item zelf, niet de armor uit Agility (AFGELEID).

**Armor (0,02, marge 0,015-0,03).**
- Met de Classic-formule (onbevestigd) haalt elk armorpunt ongeveer 0,04% van de klappen weg bij een mob van level 18-20. Dat volgt uit 1 / (armor + 400 + 85 x level), ongeveer 1/2300.
- Minder klappen scheelt alleen rusttijd. Ik schat de rusttijd op ongeveer een derde van de tijd per mob (NIET gemeten).
- 0,04% x 1/3 = 0,013% tijd. Gedeeld door 0,85% (wat 1 Str scheelt) is dat 0,016 Str.
- Daarbij komt een heel klein beetje voor "niet doodgaan": ongeveer 0,003.
- Totaal: ongeveer 0,02.

**Stamina (0,3, marge 0,2-0,4).**
- 1 Stamina geeft 15 health, voor elk punt boven de 20.
- Rob's health op level 18 is NIET gemeten. Ik schat 300-600. Dan geeft 1 Stamina 2,5-5% meer health.
- Tijd scheelt het bijna niet. Eten en heals geven een vast aantal health terug. Meer maximale health maakt het eten niet korter.
- De waarde zit in veiligheid: minder kans om dood te gaan of te moeten vluchten.
- Je kunt health en schade even zwaar laten tellen. Dan is 1 Stamina ongeveer 3-4 Str waard. Dat is te veel:
  - Blizzard zegt: "Strength is altijd hun sterkste stat" (6 nov).
  - Solo ben je meestal niet bijna dood.
  - Rob wil dat het "een beetje" telt.
- Daarom tel ik veiligheid zwak: 1% meer health telt als 0,07% snelheid. Dat getal is mijn keuze, geen meting.
- Dan geldt: 2,5-5% x 0,07 = 0,18-0,35% tijd, en dat is 0,2-0,4 Str. De middenwaarde kwam uit op ongeveer 0,27, afgerond 0,3.
- Eerlijk gezegd: dit gewicht is een beleidskeuze. 0,2 of 0,4 is ook te verdedigen.
- Ik houd het onder Intellect (0,5). Intellect geeft ook 15 per punt, maar dan aan mana. Mana is healing die steeds terugkomt, en het betaalt je spells.
- Er zijn ook argumenten om Stamina wel te tellen. De hotfix van 1 dec maakte Stamina 50% sterker, en vijanden buiten slaan sindsdien 20% harder (GEMETEN, Blizzard 1 dec).

**Twee kanttekeningen bij Stamina.**
- Zit Rob's totale Stamina op 20 of lager? Dan geeft elk punt maar 1 health en is Stamina bijna niets waard. Een Shaman van level 15-20 zit waarschijnlijk boven de 20 (AFGELEID, niet gemeten).
- Toughness geeft +2% Stamina per rang (rang 1 GEMETEN in ronde A). Dat verandert hier bijna niets.

## 3. Doorrekeningen

### Rob's riem

Fine Leather Belt tegenover Handstitched Leather Belt: -1 Str, +2 Agi, +2 Sta, +9 armor (40 - 31).

- **Middenwaarden** (0,2 / 0,3 / 0,02): -1 + 0,4 + 0,6 + 0,18 = **+0,18**. Uitkomst: **aantrekken**, maar net.
- **Laagste marge** (0,15 / 0,2 / 0,015): -0,17. Dan niet aantrekken.
- **Hoogste marge** (0,25 / 0,4 / 0,03): +0,57.
- **Omslagpunt.** Met Agi 0,2 en Armor 0,02 moet Stamina minstens 0,21 zijn. Met Agi 0,15 moet Stamina minstens 0,26 zijn.
- **Voorbeeld.** Agi 0,15 met Sta 0,25 geeft -0,02. Dan dus net niet.

Eerlijk gezegd:
- Mijn middenwaarden geven "aantrekken". Ik heb ze niet naar die uitkomst gebogen.
- De Stamina-som gaf ongeveer 0,27. Ook dan wint de riem: +0,12.
- Maar de voorsprong (0,18) is kleiner dan de onzekerheid. Dit is echt een twijfelgeval. Dat past bij de riem: hij is ongeveer even goed.

**Wat MH dan toont** (gelezen in de code, GEMETEN; in het spel niet getest):
- Met deze gewichten wint de riem alleen door de kleine stats. De hoofdstat alleen geeft -1.
- De code kiest dan de reden FQH_WHY_MINOR_FMT: de kleine stats geven de doorslag.
- De onderdelen zijn "-1 Strength, +2 Agility, +2 Stamina, +9 Armor" (Explain, ForeverQuestHint.lua r.525-575).
- Dat is een eerlijk verhaal.

### Tegenvoorbeeld (a): +3 Str tegen +3 Sta en +10 armor

- 3 tegen 0,9 + 0,2 = 1,1. Strength wint ruim. Dat is goed.
- Het slaat pas om als Stamina 0,93 of meer waard is. Dat ligt ver weg.

### Tegenvoorbeeld (b): +2 Str tegen +4 Agi

- 2 tegen 0,8 (marge 0,6-1,0). Strength wint. Mijn mening: dat klopt.
- 2 Str = 0,29 DPS. 4 Agi = 0,45% crit = 0,07-0,09 DPS, plus 8 armor.
- Agility zou 0,5 moeten wegen om gelijk te spelen. Dat haalt het nergens.
- Wat ik niet heb gecheckt: of een Forever-talent iets extra doet bij een crit. Als dat zo is, telt Agility iets zwaarder. Ook dan wint Strength hier, tenzij zo'n talent de waarde van Agility meer dan verdubbelt (AFGELEID).

### Extra controles (AFGELEID)

| Geval | Som | Uitkomst | Redelijk? |
|---|---|---|---|
| +5 Sta +5 Agi tegen +2 Str | 1,5 + 1,0 = 2,5 tegen 2 | Het Sta/Agi-item wint | Ja. 75 health extra (ongeveer 12-25%) tegenover 0,29 DPS. |
| +3 Str +3 Sta tegen +4 Str | 3,9 tegen 4 | Bijna gelijk | Ja |
| +1 Str en -15 armor tegen niets | 1 - 0,3 = 0,7 | Beter | Ja. 15 armor is ongeveer 0,6% minder klappen. |
| +2 Int tegen +3 Sta | 1,0 tegen 0,9 | Int wint net | Ja |

## 4. Sidegrade-advies (dubbel tellen)

**Wat de code van 6 dec al doet** (ForeverQuestHint.lua, GEMETEN). Dubbel tellen wordt al voorkomen.
- **Stamina.** Is `curMinor.STAMINA` gezet, dan is de Stamina-tiebreak 0 (Score, r.338). Dan is `row.dsta` 0, en Sidegrade telt geen Stamina-verlies.
- **Armor.** Is `curMinor.ARMOR` gezet, dan slaat Sidegrade het armor-verlies over (r.805-822).
- **Gevolg.** Bij een def met STAMINA en ARMOR als minor gaat Sidegrade nooit meer af. Dat is goed: het verlies zit al in `row.ds`.

**Wat dit voor de Shaman betekent.**
- Voor Stamina verandert er niets. Met `stamTie = false` telde Stamina eerst helemaal niet, ook niet als tiebreak.
- Voor Armor wel. De oude Sidegrade-regel telde 10 armor als 1 hoofdstatpunt: 0,1 per punt, als veto. Mijn schatting is 0,02 per punt, vijf keer minder.
- Voor de Shaman past het wegvallen van die veto dus bij mijn getallen.
- Voor andere classes heb ik niets onderzocht. Een voorbeeld is de Druid-Feral-zaak van 26 nov, waarvoor de oude regel gemaakt is.

**Een klein randgeval** (GEMETEN in de code, AFGELEID dat het geen kwaad doet).
- Bij precies gelijke score (`ds == 0`) kijkt IsBetter nog naar dsta en darm (r.865/867). Met minor STAMINA is dsta altijd 0, dus dan beslist armor.
- Armor zit dan al in ds, dus het telt hier een tweede keer. Dat gebeurt alleen bij een exact gelijke score, en dan is het een redelijke tiebreak.

**Voorstel.**
- Zet in ForeverMainStats.lua in beide Shaman-rijen `minor = { AGILITY = 0.2, STAMINA = 0.3, ARMOR = 0.02 }`:
  - de class-rij (r.39);
  - BY_TREE.SHAMAN[2], Enhancement (r.107).
- Zet het niet in Elemental [1] of Restoration [3]. Dat zijn Int-spelers, en die heb ik niet onderzocht.
- Een band voor "ongeveer gelijk" raad ik af, of hooguit 0,1. Met een band van 0,2 wordt de riem (+0,18) "ongeveer gelijk" in plaats van "aantrekken". De reden-tekst zegt al eerlijk dat de kleine stats de doorslag geven.

## 5. Wat ik niet kon meten

1. **Rob's echte health en melee-DPS op level 15-20.** Mijn gewichten leunen op 300-600 health en 15-20 DPS. Meer health maakt elk Stamina-punt iets minder waard. Meer DPS maakt Agility iets meer waard.
2. **De armor-formule.** Die zit in een C-functie. Rob kan zijn echte percentage lezen in de Armor-tooltip.
3. **Crit per Agility op level 15-25.** Ook een C-functie. Alleen foreverdb geeft getallen.
4. **Crit-schade in Forever.** Ik nam dubbele schade, zoals in Classic.
5. **Dodge per Agility.**
6. **Of `UnitHPPerStamina` in het spel echt 15 teruggeeft.** Rob kan met de muis op Stamina kijken.
7. **Of Rob boven de 20 Stamina zit.**
8. **Rust.** Hoeveel eten, bandages en heals teruggeven, en hoe groot de rusttijd echt is. Ik nam een derde.
9. **Mental Dexterity:** 50/100/150 (ronde A) tegenover 33/66/100 (MH-commentaar, hotfix 10 nov). Dit is niet opgelost.
10. **Forever-talenten die op crit reageren.** Niet gecheckt.
11. **Het veiligheidsgewicht** (1% health = 0,07% snelheid) is mijn keuze, geen meting.

## 6. Bronnen

- Gethe/wow-ui-source, tak `forever`, commit "1.60.1 (71309)", 5 dec 2026. Dit is Blizzard's eigen UI-code, gespiegeld. Gelezen: `Interface/AddOns/Blizzard_UIPanels_Game/Camelot/` PaperDollFrameStats.lua, PaperDollFrameConstants.lua en PaperDollFrame.lua.
- DB2 ChrClasses en GlobalStrings, Forever build 1.60.1.71309, via gamedata.py (voordeur), 6 dec 2026.
- Blizzard-forum "WoW: Forever Hotfixes", kop December 1, 2026 (us.forums.blizzard.com/en/wow/p/31138095).
- foreverdb.net/stats/shaman en foreverdb.net/stats, opnieuw gelezen op 6 dec 2026 ("extracted 2026-12-05"). Derde partij.
- MH-code, alleen gelezen: Modules/ForeverMainStats.lua en Modules/ForeverQuestHint.lua.
- Ik heb geen code of data gebruikt uit New Player Companion of Polestar. Websites zijn alleen gebruikt als bron van getallen.
