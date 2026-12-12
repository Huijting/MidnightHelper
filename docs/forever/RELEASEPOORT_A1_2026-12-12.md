# Releasepoort ronde A, deel 1 (zin 1-7 en 27), 12 dec 2026

Build: Forever 1.60.1.71346. Bronnen: Forever DB2 via wago.tools (Talent, SpellName) en Wowhead forever-tooltips
(`gamedata spell <id> --game forever`), alles gemeten op 12 dec 2026. Niets aangepast.

GEMETEN = gezien in de genoemde bron. AFGELEID = geredeneerd.

## Samenvatting

| Zin | Oordeel |
|---|---|
| 1 | OK |
| 2 | TWIJFEL (lichte) |
| 3 | OK |
| 4 | OK |
| 5 | OK |
| 6 | OK |
| 7 | TWIJFEL, waarschijnlijk FOUT ("from 30" moet 20 zijn) |
| 27 | TWIJFEL (level 25 niet te meten) |

## Per zin

**1. Mutilate "50% more damage on a poisoned enemy"** - OK
- GEMETEN: Mutilate rang 1 (spell 399956): 60 Energy, 2 combo points, +50% schade op een vergiftigde vijand. Rang 2 (1241582, level 50) en rang 3 (1241584, level 60) hebben ook 50%. Het oude Classic-spell 1329 zegt 20%, maar dat is een andere spell-familie.
- Niet gemeten: "you need Venom first" en level 40 van de talent (Mutilate staat niet in de Talent-tabel; Forever-talents zitten daar niet in).

**2. Boot Knife "Shank can give 2 combo points; when it does, your next finisher costs 10 Energy less"** - TWIJFEL (licht)
- GEMETEN: Boot Knife (spell 1329286): "100% chance to add 2 Combo Points ... next Finishing Move costs 10 less Energy". ProcChance 100, effectwaarden 100 / 2 / -10. De Shank-tooltip zegt: "[Boot Knife: 100% chance to award 2 Combo Points]".
- De getallen kloppen. Maar "can give ... when it does" doet denken aan een kans. Het is 100%.
- Level 35 niet gemeten.
- Voorstel: "Boot Knife (a talent, passive) at 35: Shank always gives 2 combo points, and your next finisher costs 10 Energy less."

**3. Paladin Seal of Fury "an absorb shield as big as the seal's Holy damage on that hit"** - OK
- GEMETEN: Seal of Fury rang 3 (spell 20163, level 26): "absorb shield equal to 100% of the Holy damage dealt", alleen met een schild. Duur 30 sec.
- Niet gemeten: rang 1 (level 10, geleerd via item-spell 1037, effect-spell 20231): is het absorb-percentage daar ook 100%?

**4. FWADV_PAL_4 (enUS.lua regel 5620)** - OK
- Dezelfde zin als 3, plus: Seal of Fury "only works with a shield" en de taunt (<S:20271>). GEMETEN: spell 20163 eist een schild; de taunt (3 sec bij unleash) staat in de tooltip.
- Let op: "(from level 10)" staat naast <S:20163>, maar dat spell zelf is level 26. Het is een naamlink naar de eerste rang (level 10, niet gemeten). Geen fout als de tekst "Seal of Fury" als familie bedoelt.

**5. Lightning Mastery "cooldown 2 minutes"** - OK
- GEMETEN: spell 16166: cooldown 2 min, duur 15 sec, Lightning Bolt 0.5 sec sneller, Chain Lightning geen cooldown. Talent-rij 573, TierID 6, vereist talent 565 (Talent-tabel, build 1.60.1.71346).
- AFGELEID: TierID 6 = level 40 (10 + 5 per tier, zie `Modules/ForeverDirection.lua` regel 175).

**6. Maelstrom Weapon "(faster, cheaper and stronger)" alleen Lightning Bolt** - OK
- GEMETEN: Maelstrom Weapon (spell 408505): "Reduces the cast time and Mana cost of your next Lightning Bolt spell". Modifiers: cast time -20%, mana cost -20%, schade +15%, en de lijst met geraakte spells bevat alleen Lightning Bolt (20 keer vermeld, geen Chain Lightning, geen heal).
- Dus "faster, cheaper and stronger" en "not heals, not Chain Lightning" kloppen. Aantal stacks en de 5-stacks-regel niet opnieuw gemeten (buiten deze zin).
- Let op: spell 1291078 heet "Lightning Bolt Can Activate Maelstrom Weapon" (niet uitgelezen).

**7. "from 30 the talent Call of Thunder halves the cost of Lightning Bolt and Chain Lightning"** - TWIJFEL, waarschijnlijk FOUT
- GEMETEN, "halves": Call of Thunder (16120, rang 5): +5% crit en mana-kosten -50% voor Lightning Bolt en Chain Lightning. Klopt.
- GEMETEN, "from 30": Call of Thunder = Talent-rij 562, TierID 2, kolom 2 (rangen 16041, 16117, 16118, 16119, 16120). Elemental Focus (16164) = rij 574, ook TierID 2. In dezelfde Talent-tabel hebben Lightning Mastery (TierID 6) en Elemental Fury (rij 721, TierID 5) het level dat de tekst noemt (40 en 35), dus de formule 10 + 5 x TierID past bij de rest van de tekst.
- Dus: Call of Thunder en Elemental Focus staan in dezelfde rij. De tekst zet Elemental Focus op level 20 (regel 934) en Call of Thunder op level 30 (regel 922 en 935). Dat spreekt zichzelf tegen. AFGELEID: beide level 20.
- Niet gemeten: Lightning Overload (tekst: 30) en Earthbound (tekst: 25); de zin zegt daar niets over. Wel handig om mee te nemen in de controle van de rij-niveaus (Lightning Overload lijkt TierID 3 = level 25, niet 30).
- Voorstel: in regel 922 "from 30" wordt "from 20", en in regel 935 verplaats Call of Thunder naar de 20-regel (regel 934), naast Elemental Focus. Daarbij is het level een AFGELEIDE waarde (talent-niveaus zijn in MH altijd "at the earliest"); liefst één keer in-game bevestigen.

**27. Druid tank "Lacerate (2, from 25, a talent): build it to 5 stacks, then keep casting it as your filler so the stacks never run out (they last 15 seconds)"** - TWIJFEL (alleen level 25)
- GEMETEN: Druid-Lacerate rang 2 (1328616, level 34): 15 Rage, "bleed for 30 damage over 15 sec plus 20% weapon damage per existing application ... stacks up to 5 times". Rang 3 (414644, level 42) en rang 4 (1235826, level 50): bleed 15 sec, 5 stacks. Talent-spell 415760: "Gain the Lacerate ability", level 1, zelfde tekst met 50 damage over 15 sec (rang 1).
- Dus 5 stacks en 15 seconden kloppen.
- Level 25: NIET GEMETEN. De Forever-talents van de Druid (Lacerate, Mutilate, Boot Knife) staan niet in de Talent-tabel (0 rijen voor 415760, 414647, 414644, 1235826, 399956 en 1329286; positieve controle: Lightning Mastery vond ik wel). Rang 2 is level 34; dat past bij een rang 1 rond 25, maar bewijst het niet.
- Het advies "build to 5, then keep casting it" is AFGELEID uit "stacks up to 5, bleed 15 sec": elke cast ververst de stacks. Niet in-game getest.
- Let op: Lacerate bestaat ook als Hunter-spell (24118, 24119, 24120, 1299332; level 30 / 60, andere spell). Niet verwarren bij een volgende query.
- Voorstel: laat het level 25 in-game bevestigen (Druid, talentenboom bekijken) of vervang door "a talent (earliest level 25)". Verder niets veranderen.

## Niet gemeten (eerlijk)
- "You need Venom first" (zin 1), level 35 van Boot Knife (zin 2), Seal of Fury rang 1 op level 10 (zin 3/4), talent-level 25 van Lacerate (zin 27).
- Talent-levels in MH zijn AFGELEID (`ForeverDirection.lua` regel 175: "first point at 10, one per level"). Forever-eigen talents staan niet in de DB2 Talent-tabel, dus daar is geen DB2-meting mogelijk.
