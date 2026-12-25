# Forever: stats om te tanken, Warrior Protection en Druid beer (25 dec 2026)

Klus 2 van Sparring 25-12. Twee rondes (A en B, los van elkaar), client 1.60.1.71619. Dit is de samenvatting van beide rapporten.

## Waar A en B het over eens zijn
- **Warrior, tanken:** Stamina, dan armor, dan Agility. Icy Veins (Protection, 20 dec) geeft dezelfde volgorde als onze `TANK.WARRIOR`.
- **Beer:** Stamina, dan armor, dan Agility, voor en na level 40. Per punt wint Stamina ruim: vier sims op 60 geven 1 armor 0,12 tot 0,24 Stamina.
  Pagina's met armor voorop zijn van vóór de hotfix van 1 dec (15 health per Stamina boven 20).
- **Defense 440:** gaat over raidbazen op level 60 (een baas van level 63 telt als 440). De gidsen zijn het oneens of je het nodig hebt.
- **Beer, threat:** wapenschade, dan Strength, dan Agility. Agility geeft een beer geen attack power (GEMETEN, ChrClasses).
- **Warrior alleen levelen:** wapenschade en Strength eerst.
- De hotfixes van 14 tot 24 dec veranderen hier niets aan (GEMETEN op de hotfixpagina tot 18 dec, foreverchanges.pro 21-23 dec).

## Gebouwd
De regel "Stats for tanking" bij Warrior en Druid in `Modules/ForeverHowToPlay.lua` (PLANS) en 7 vertaalbestanden.
Oud bij de Druid: "armor, then Defense up to 440, then Stamina" en "Agility, then Strength" voor threat. Beide fout.

## Een eigen rij voor Warrior Protection (A en B verschilden)
✅ **GEBOUWD later op 25 dec: voorstel B, tanken voorop.** Rob via Sparring 25-12, letterlijk: *"b en ja"*. `BY_TREE.WARRIOR[3]` in
`Modules/ForeverMainStats.lua`. De getallen zijn AFGELEID. Hieronder de afweging van toen.

Toen gebruikte een Protection Warrior in de tooltip en de quest-hint de damage-rij: Strength 1, Agility 0,5, Stamina alleen bij gelijke stand.
"Do this now" toont die rij, met daaronder "When you tank" met Stamina voorop. "What to press" toont de tankrij. Dat is geen fout in de feiten,
maar twee situaties: alleen levelen en tanken.

| | Voorstel A | Voorstel B |
|---|---|---|
| Rij | levelen, wapenschade voorop | tank |
| Strength | 1 | 0,5 |
| Stamina | 0,8 tot 0,9 | 1 |
| Agility | 0,5 | 0,5 |
| Attack Power | 0,45 (zoals nu) | 0,23 |
| Armor | niet genoemd | 0,03 |

In beide voorstellen telt Stamina echt mee. De gewichten zijn AFGELEID; geen van beide vond een Forever-sim voor levelen als Protection.
Wat het zwaarst telt (alleen levelen of tanken) was een keuze voor Rob: tanken.

## Open, alleen in het spel te meten
1. **Groene "+Armor" op een item:** `ForeverQuestHint.lua` `Armor()` leest alleen `RESISTANCE0_NAME`. De client heeft ook `ITEM_MOD_EXTRA_ARMOR_SHORT`
   ("Bonus Armor", GEMETEN in GlobalStrings). Komt de groene regel onder die sleutel, dan mist MH die armor (AFGELEID, niet bevestigd).
   Meting in Forever: `/dump C_Item.GetItemStats("item:252536")` (Warden's Leather Shoulders: 104 armor, +65 Armor).
2. **Telt die groene armor mee met de beervorm?** B: waarschijnlijk ja. Meting: in Bear Form zo'n item uitdoen en de armor op het karakterscherm vergelijken.
3. `BEAR_LOW` 0,10 is volgens B ongeveer twee keer te hoog (0,04 tot 0,055). Het effect is meestal minder dan 1 Stamina per item. Niet veranderd.

## Bronnen
Blizzard hotfixpagina 24315281; Icy Veins Protection 20 dec en weekoverzicht 22 dec; Wowhead beer 6 dec en Protection BiS 23 dec; Method 11 en 14 dec;
conquestcapped 23 dec; WoWSims Forever (GitHub, 9 dec); sixtysim en mythicsim 24 dec; classicwowforever.com 23 dec; timesaver.gg 5 dec;
foreverdb 24 dec; wago DB2 71619. Ronde A las deels alleen zoekuittreksels.
