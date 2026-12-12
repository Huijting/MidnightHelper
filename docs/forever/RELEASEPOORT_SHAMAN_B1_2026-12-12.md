# Releasepoort Shaman, ronde B, deel 1: de nieuwe teksten (12 dec 2026)

**Telling: FOUT 0, TWIJFEL 4**

Ik heb de 8 punten uit deel 1 van `RELEASEPOORT_SHAMAN_ZINNEN_2026-12-12.md` gecontroleerd. Ik keek naar de tekst zoals die NU in de
code staat. De vertalingen heb ik niet gecontroleerd.

Bronnen:
- **DB2** = Blizzards speltabellen van WoW Forever, build 1.60.1.71346. Opgehaald via `tools/gamedata.py` (wago.tools) op 12 dec 2026.
- **WH** = de Wowhead Forever-tooltip (nether.wowhead.com/forever/tooltip). Gelezen op 12 dec 2026.
- **TD** = `Modules/ForeverTrainerData.lua`, het SHAMAN-deel (vanaf r.993).

## TWIJFEL 1 (de belangrijkste): Ghost Wolf, "another 3-second cast" (punt 2)

**Waar:** `Modules/ForeverHowToPlay.lua` r.425, in het class-blok onder Beginner mistakes.

**Zin:** "Casting in Ghost Wolf. Your spells do not work in wolf form, and getting back in is another 3-second cast. Cast before
you shift, or once you have stopped."

**Waarom:**
- GEMETEN (DB2): Ghost Wolf (2645) heeft een cast van 3 seconden (CastingTimeIndex 14 = 3000 ms). Zonder talent klopt de zin dus.
- GEMETEN (DB2): ik heb 27 Shaman-spells getest: shocks, heals, totems, weapon buffs, Purge en de cures.
  - Ze hebben allemaal de vlag "niet te gebruiken in een vorm" (Attributes_0 0x10000).
  - Alleen het passieve Reincarnation heeft die vlag niet.
  - "Your spells do not work in wolf form" klopt dus.
- GEMETEN (DB2 en WH): het talent **Improved Ghost Wolf** (16262) staat in de Enhancement-boom.
  - Het haalt 3000 ms van de cast van Ghost Wolf af. De tooltip zegt: "Reduces the cast time of your Ghost Wolf spell by 3.0 sec,
    and Ghost Wolf may be used indoors."
  - Het talent werkt op beide versies van Ghost Wolf (2645 en 1238640). Ze hebben hetzelfde klassenmasker, 2048.
  - Met 1 punt is Ghost Wolf dus al instant.
- Het gevolg:
  - Voor een Enhancement-speler met dit talent klopt "another 3-second cast" niet.
  - De addon zegt in r.957 zelf dat Ghost Wolf met dit talent instant wordt. De twee zinnen spreken elkaar dus tegen.
  - De guides kiezen meestal Enhancement om te levelen (r.922 en r.944). Veel spelers hebben dit talent dus.
- Een kleinigheid: "once you have stopped" kan een speler lezen als "als je geen wolf meer bent". Bedoeld is waarschijnlijk "als
  je stilstaat" (AFGELEID).

**Voorstel:** "... and getting back in is another 3-second cast (instant with the Improved Ghost Wolf talent). Cast before you
shift, or once you have stopped running."

## TWIJFEL 2: "one 6-second cooldown" in de EARTHBIND-macro (punt 8)

**Waar:** `Locales/enUS.lua` r.6035, FMAC_S_SHAMAN_EARTHBIND. Dit is de macro voor Elemental (`Modules/ForeverMacros.lua` r.760).

**Zin:** "... (all shocks share one 6-second cooldown)."

**Waarom:**
- GEMETEN (DB2): alle 16 shock-rangen vallen in Category 19, met een cooldown van 6000 ms.
  - "Ze delen één cooldown" klopt dus.
  - "6 seconden" klopt zonder talent.
- GEMETEN (DB2 en WH): het Elemental-talent **Reverberation** (16040, Talent 575, Elemental-boom) maakt die cooldown korter.
  - Per punt gaat er 0,2 seconden af.
  - Het werkt op alle drie de shocks: Earth Shock, Flame Shock en Frost Shock.
  - De tooltip zegt: "Reduces the cooldown of your Shock spells by 0.2 sec."
- GEMETEN (DB2): Talent 575 noemt 5 rangen (16040 en 16113 t/m 16116).
  - Alleen 16040 heeft in Forever een spell-rij. 16113 t/m 16116 hebben er geen, in SpellName en in SpellEffect niet.
  - Wowhead geeft voor 16116 een 404 (niet gevonden).
  - Positieve controle: dezelfde zoekvraag vond 2645 en 1238640 wel.
  - Hoeveel het talent in totaal scheelt, weet ik dus niet: 0,2 seconden of 1 seconde.
- GEMETEN (DB2): geen ander Shaman-talent maakt de shocks sneller klaar.
  - Ik zocht alle Shaman-effecten die een cooldown aanpassen en die de shocks raken.
  - Ik vond alleen Reverberation, en Noxious Breath. Dat laatste is een debuff van een vijand, geen talent.
- Deze macro is juist bedoeld voor Elemental.
  - Met Reverberation is de cooldown ergens tussen 5 en 5,8 seconden.
  - Het verschil is klein. De speler hoeft nooit langer te wachten dan de zin zegt. Daarom is dit alleen een TWIJFEL.

**Voorstel:** "(all shocks share one cooldown: 6 seconds, a little less with Reverberation)". Of korter: "(all shocks share one
cooldown)". Kies hetzelfde voor de zin in het class-blok, r.421. Die is niet nieuw.

## TWIJFEL 3: bij Stoneskin ontbreekt het bereik (punt 1)

**Waar:** `Modules/ForeverHowToPlay.lua` r.395.

**Zin:** "**Z** = Stoneskin Totem (4, from a quest): you and your group take less Physical damage, such as melee hits. **Melee** =
fighting up close."

**Waarom:**
- GEMETEN (WH, spell 8071): "The totem protects party members within 30 yards, reducing Physical damage taken by 4. Lasts 5 min."
- GEMETEN (DB2, spell 8072): het effect werkt op de groep (een party-aura, Effect 35), binnen 30 yards (radius-index 10). Het
  vermindert Physical schade (aura 14, school Physical).
- "Physical damage, such as melee hits" klopt.
  - Physical is alle fysieke schade, dus ook pijlen en kogels (AFGELEID uit aura 14 met school Physical).
  - Door "such as" is melee alleen een voorbeeld. Dat is juist.
- "less" klopt en belooft niet te veel. Er gaat een vast getal per klap af: 4 bij de eerste rang.
- Wat ontbreekt:
  - Het werkt alleen in de buurt van het totem, binnen 30 yards.
  - In een raid werkt het alleen voor je eigen groepje (AFGELEID uit de party-aura, Effect 35).
  - Andere totem-regels zeggen wel "near the totem", bijvoorbeeld r.410 en r.412.

**Voorstel:** "you and your group near the totem (30 yards) take less Physical damage, such as melee hits."

## TWIJFEL 4 (klein): de "- 50:"-regels noemen niet alles (punten 3 en 4)

**Waar:** `Modules/ForeverHowToPlay.lua` r.937 (Elemental) en r.960 (Enhancement).

**Zinnen:**
- "- 50: stronger ranks of Lightning Bolt, Chain Lightning, Flame Shock, Fire Nova and Searing Totem; nothing new for this role."
- "- 50: stronger ranks of Windfury Weapon, Rockbiter Weapon, Lightning Bolt and Strength of Earth Totem; nothing new for this
  role."

**Waarom:**
- GEMETEN (TD): Earth Shock heeft rangen op level 48 en 60. Tussen 50 en 59 zit er geen. Earth Shock eruit halen was dus terecht.
- GEMETEN (TD): elke spell die nog genoemd wordt, heeft wel een rang tussen 50 en 59.
  - Elemental: Lightning Bolt 50 en 56, Chain Lightning 56, Flame Shock 52, Fire Nova 52, Searing Totem 50.
  - Enhancement: Windfury Weapon 50, Rockbiter Weapon 54, Lightning Bolt 50 en 56, Strength of Earth Totem 52.
- Maar de lijst leest alsof hij compleet is, en dat is hij niet (GEMETEN, TD):
  - Enhancement mist:
    - Flame Shock 52. Die staat in de eigen volgorde (stap 4) en in de SHOCKSWING-macro.
    - Searing Totem 50 en Lightning Shield 56. Die staan allebei bij "Before you start".
    - Flametongue Weapon 56.
  - Elemental mist Frost Shock 58 en Lightning Shield 56.
- "nothing new": in TD zitten tussen 50 en 59 alleen hogere rangen, geen nieuwe spells (GEMETEN). Talenten heb ik hier niet apart
  gemeten.

**Voorstel:** "- 50: stronger ranks of your spells, for example ...; nothing new for this role." Of voeg de ontbrekende namen toe.

## Bijvangst

Dit is niet nieuw en valt buiten deel 1. Ik meld het alleen.

- **r.957 "(instant with both points)":**
  - GEMETEN: 1 punt in Improved Ghost Wolf (16262) haalt al 3,0 seconden eraf. Ghost Wolf is dan al instant.
  - De tweede rang (16287) staat wel in Talent 605. Maar in Forever heeft die rang geen spell-gegevens (DB2 leeg, WH 404).
  - Voorstel: "Ghost Wolf becomes instant". Kijk graag in het spel hoeveel punten het talent heeft.
- **r.957 "from 25":**
  - GEMETEN (DB2): Talent 605 staat in TierID 1. Dat is de tweede rij van de Enhancement-boom.
  - In de klassieke talentboom hoort de tweede rij bij level 15 (AFGELEID, niet gemeten in Forever).
  - Ghost Wolf zelf komt op level 20.
  - Ga na of "from 25" echt "op zijn vroegst" betekent, zoals r.956 zegt.
- **r.421 (class-blok):** daar staat dezelfde "6-second cooldown" als bij TWIJFEL 2.

## Goed

- **Punt 2, eerste helft:** "Your spells do not work in wolf form" klopt.
  - GEMETEN: de vlag 0x10000 staat op alle 27 geteste spells.
  - r.408 "3-second cast, outdoors only" klopt ook. GEMETEN: spell 2645 heeft 3000 ms en de vlag "alleen buiten".
- **Punt 5, Restoration (r.967):** "A Shaman can remove Poison and Disease from friends, but no curses and no magic (Purge only takes
  magic off an enemy)." Dat klopt.
  - GEMETEN (DB2): dit zijn alle effecten die iets weghalen en bij de Shaman horen:
    - Cure Poison 526: poison, op een vriend.
    - Cure Disease 2870: disease, op een vriend.
    - Poison Cleansing Totem (8168) en Disease Cleansing Totem (8171).
    - 370, 8012 en 27626: magie, op een vijand.
    - 17012 Devour Magic: magie, op een vijand.
  - Er zit geen curse bij en geen magie van een vriend.
  - "Cleanse Spirit" bestaat niet in Forever: 0 rijen. Positieve controle: Riptide en Stoneskin vond dezelfde zoekvraag wel.
- **Punt 6, de RIPTIDE-macro (r.6040):** klopt.
  - GEMETEN (DB2 en WH, spell 408521): het is een heal over 15 seconden.
  - Een Chain Heal die je "directly on that target" cast, werkt 25% beter. Volgens de aura-tekst geldt dat zolang de buff loopt.
  - De macro `[@mouseover,help,nodead][help,nodead][@player]` past bij "friend under your mouse, else your target, else you".
  - Mag beter, hoeft niet: "your Chain Heal cast directly on them". r.985 legt dit al uit.
- **Punt 7, de FIRENOVA-macro (r.6120):** klopt.
  - GEMETEN (DB2, spell 408341): de tekst is "... to enemies within ... yd of your active Fire totem". De cooldown is 10 seconden.
  - De macro `[mod:shift] {3599}; {408341}`: met Shift zet je Searing Totem (3599) neer. Zonder Shift cast je Fire Nova.
  - `{id}` wordt de naam van de hoogste rang die je kent (`ForeverMacros.lua` r.607-609). Later krijg je dus ook de sterkste rang.
- **Punt 8, de SHOCKSWING-macro (r.6037, Enhancement):** klopt.
  - GEMETEN: de shocks delen een cooldown van 6 seconden.
  - Reverberation is een Elemental-talent. Voor Enhancement maakt het dus bijna nooit uit (AFGELEID).
  - Frost Shock komt op level 20 (GEMETEN, TD). Het vertraagt met 50% (GEMETEN, DB2: spell 8056, aura 33, -50).
  - De macro `/startattack` met `[mod:shift] {8056}; {8050}` past bij de zin.
- **Punt 8, de rest van de EARTHBIND-macro:** klopt.
  - `/stopcasting` met `[mod:shift,@mouseover,harm,nodead][mod:shift] {8056}; {2484}` past bij "Stops your cast and drops
    Earthbind Totem; Shift = Frost Shock on the enemy under your mouse, else target".
  - Ook met Shift stopt de macro je cast. Dat kan geen kwaad.
