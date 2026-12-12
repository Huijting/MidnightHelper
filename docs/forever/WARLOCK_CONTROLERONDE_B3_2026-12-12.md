# Warlock-controleronde Forever — ronde B, stuk 3 (wapen-advies, race-tips, richting, stats, volgend talent)

12 december 2026. Ronde B is een onafhankelijke tweede controle: alleen lezen en meten, niets aan de code veranderd.
Andere WARLOCK_CONTROLERONDE-rapporten heb ik niet gelezen.

## Bronnen

- **Blizzard DB2 van WoW Forever, build 1.60.1.71346**, via `tools/gamedata.py` (wago.tools), gelezen op 12 dec 2026.
  Gebruikte tabellen: SpellName, Spell (beschrijvingen), SpellLevels, SpellEffect, SkillLineAbility, ItemSparse,
  SpellItemEnchantment, TraitNode, TraitNodeEntry, TraitDefinition, TraitCond, TraitNodeGroupXTraitCond,
  TraitNodeGroupXTraitNode, TraitEdge.
- **Code gelezen:** `Locales/enUS.lua` (FWADV_WLK_*, FRACE_*_WLK*, de gedeelde FRACE/FWADV_CAST-regels),
  `Modules/ForeverWeapons.lua`, `Modules/ForeverMainStats.lua`, `Modules/ForeverDirection.lua`,
  `Modules/ForeverTalentNext.lua`, `Modules/ForeverHowToPlay.lua` (RACE_INFO, EUREKA).
- Bij elke lege of "niet gevonden" uitkomst zat een positieve controle in dezelfde meting.

Telling: FOUT 0, TWIJFEL 3

---

## Punt 1 — TWIJFEL: "a Wizard Oil works on top" heeft geen bron

**Waar:** `Locales/enUS.lua:5591` (FWADV_WLK_7), gebruikt in `Modules/ForeverWeapons.lua:369-372`.

**Oude tekst:** "<S:6366> (level 28) and <S:2362> (level 36) put the stone on your weapon, not in your off-hand;
a <I:20750|Wizard Oil> works on top. ..."

**Waarom:**
- GEMETEN (SpellEffect/SpellItemEnchantment): de steen en de olie werken via een ander soort effect.
  - Firestone: spell 6366 maakt item 1254. Dat item gebruikt spell 758, met Effect 360 en enchant 1803 "Firestone 1" (7200 s).
  - Spellstone: spell 2362 maakt item 5522. Dat item gebruikt spell 1237152, met Effect 360 en enchant 8059 "Spellstone 1" (7200 s).
  - Wizard Oil 20750 gebruikt spell 25121, met Effect 54 (tijdelijke wapen-enchant) en enchant 2627 "Wizard Oil" (1800 s).
- GEMETEN (ItemSparse): Wizard Oil heeft RequiredLevel 40 en Brilliant Wizard Oil (20749) RequiredLevel 45.
  Tussen level 28 en 39 kan een speler de olie dus nog niet gebruiken.
- AFGELEID: omdat de effecten verschillen, *kan* het dat beide tegelijk op het wapen zitten. Bewezen is het niet.
  Wat Effect 360 betekent, weet ik niet.
- GEMETEN (code): in de code staat geen bron voor "works on top". Ik zocht op 20750, "Wizard Oil", "on top" en "stack".
  De enige treffer is `ForeverWeapons.lua:426`; dat is alleen het voorladen van het item. Positieve controle: de
  bronregels voor level 28/36 (SpellLevels) en voor Life Tap ("research") staan er wél.

**Voorstel:** test het in het spel. Zet eerst een Firestone op het wapen, dan Wizard Oil, en kijk of de tooltip beide
toont. Tot die test: haal "a Wizard Oil works on top" weg, of schrijf "from level 40, try a Wizard Oil on top".

## Punt 2 — TWIJFEL (klein): Gnome-tip zegt "DoT krijgt niets", maar de eerste klap van Immolate krijgt het wel

**Waar:** `Locales/enUS.lua:5545` (FRACE_GNO_C_WLK).

**Oude tekst:** "Your damage over time (DoT) spells get nothing from <S:EUREKA>. <S:689>, <S:1120> and <S:1316697> do."

**Waarom:**
- GEMETEN (SpellEffect van 1259821, eerder in deze ronde): de spell-maskers van Eureka bevatten Drain Life (689),
  Drain Soul (1120) en Wrack (1316697). De hoofdzin klopt dus.
- GEMETEN, zelfde meting: Immolate zit in het masker voor directe schade. De eerste klap van Immolate krijgt de bonus dus wél.
- AFGELEID: een speler leest "DoT krijgt niets" en denkt dan dat Immolate helemaal niets krijgt.

**Voorstel:** maak het fijner (mag ook blijven zoals het is), bijvoorbeeld: "... get nothing from <S:EUREKA>, except
the first hit of <S:348>." Het id van Immolate (348) heb ik in deze ronde NIET gemeten. Meet dat eerst.

## Punt 3 — TWIJFEL/info: Demonology heeft geen talentvolgorde

**Waar:** `Modules/ForeverTalentNext.lua:453-504` (ORDERS.WARLOCK heeft alleen [1] Affliction en [3] Destruction),
en `Modules/ForeverDirection.lua:279-280` (GUIDE WARLOCK biedt drie bomen aan).

**Oude code:** er is geen `ORDERS.WARLOCK[2]`.

**Waarom:**
- GEMETEN (code): bij boom 2 geeft `Order()` nil terug. De speler ziet dan "no talent order for this class and tree yet"
  (`ForeverTalentNext.lua:690`). Dat is netjes afgevangen, geen crash.
- AFGELEID: wie Demonology kiest, krijgt dus geen "volgend talent". Andere classes hebben ook zulke gaten. Daarom is
  het geen fout, maar wel een gat.
- GEMETEN (DB2, voor als er een volgorde komt):
  - Demonology-nodes en hun drempels (punten in de boom):
    - 105890 Demonic Pact: 30
    - 105891 Master Demonologist: 25
    - 105892 Soul Link, 105893 Demonic Knowledge, 105894 Improved Felhunter: 20
    - 105895 Fel Domination, 105896 Demonic Brand, 105897 Decimation: 15
    - 105898 Master Summoner, 105900 Demonic Sacrifice, 105901 Improved Sayaad: 10
    - 105899 Demonic Energies, 105902 Demonic Aegis, 105903 Fel Vitality, 105904 Improved Voidwalker: 5
    - 105905-105908 (rij 0): geen drempel
  - Ouder-kind-pijlen:
    - 105898 → 105895
    - 105900 → 105892
    - 105892 → 105890

**Voorstel:** Rob kiest. Of een Demonology-volgorde laten maken uit een gids (met de drempels hierboven als controle),
of het gat laten en accepteren.

---

## Klopt

- **FWADV_WLK_5** (`enUS.lua:5590`), "Warlock heeft geen wand-talent".
  - GEMETEN: alle 52 nodes van boom 1116 hebben een naam.
  - Deze ronde heb ik 19 namen extra opgevraagd, met Improved Shadow Bolt 17793 als positieve controle. Voorbeelden:
    Pyroclasm, Nightfall, Improved Life Tap, Soul Link, Demonic Pact, Decimation, Master Demonologist.
  - Geen enkel talent gaat over wands.
- **FWADV_WLK_7**, de steen-niveaus.
  - GEMETEN (SpellLevels): 6366 Firestone is level 28 en 2362 Spellstone is level 36.
  - GEMETEN (ItemSparse): item 1254 heeft ItemLevel 28 en item 5522 ItemLevel 36.
- **"Op je wapen, niet in je off-hand".**
  - GEMETEN (Spell-beschrijving 6366): "can be used to enchant your weapon".
  - GEMETEN (ItemSparse): items 1254 en 5522 hebben InventoryType 0. Het zijn dus geen off-hand-items.
- **Life Tap (1454).**
  - GEMETEN (Spell-beschrijving): "Converts ${($m1+$SPI*1)*...} Health into ... Mana. Spirit increases the amount converted."
  - In die formule zit geen spell-damage-term, alleen Spirit.
  - GEMETEN (SpellLevels): level 6.
  - De zin in de tekst klopt dus.
- **"Stamina beslist alleen bij gelijk".** Dat past bij de code: `ForeverMainStats.lua:54` (WARLOCK INT/SPI, stamTie,
  SHADOW). GEMETEN door de code te lezen.
- **FRACE_ORC_C_CMD_WLK** (`enUS.lua:5550`), "<S:20575>: your demon does 5% more damage".
  - GEMETEN (SkillLineAbility): 20575 hoort bij Warlock + Orc. 20576 is de Hunter-versie.
  - GEMETEN (Spell 20575 en SpellEffect): "Damage dealt by Hunter and Warlock pets increased by $s1%", met $s1 = 5.
- **FRACE_GNO_C_WLK**, de ids.
  - GEMETEN (SkillLineAbility): 1259821 Eureka hoort bij Warlock + Gnome. `ForeverHowToPlay.lua:2459` gebruikt hetzelfde id.
  - GEMETEN (SpellLevels): 689 is level 14, 1120 is level 10 en Wrack 1316697 is level 40. Alle drie zijn Warlock-spells.
- **Talentvolgorde Affliction en Destruction** (`ForeverTalentNext.lua:453-504`).
  - GEMETEN: elke node hoort bij de juiste spell, in beide volgordes. Elke `to` is kleiner of gelijk aan de max rank.
  - GEMETEN: alle drempels en ouder-pijlen kloppen. Ik vond 8 ouder-kind-pijlen; dat is de positieve controle.
  - AFGELEID (simulatie): beide volgordes komen op 51 punten. Bij geen enkele stap wordt een drempel of ouder overgeslagen.
  - Wrack is punt 31, dus level 40. Dat past bij SpellLevels 40.
- **Levels in ForeverTalentNext.**
  - GEMETEN (code, `ForeverTalentNext.lua:681-743`): de code leest de echte ranks uit de client en slaat stappen over
    die de client weigert. Hij rekent zelf geen levels uit, dus `ns.ForeverTalentLevel` is daar niet nodig.
  - `ForeverDirection.lua:320` gebruikt `ns.ForeverTalentLevel` wel voor "needs". Warlock heeft geen needs, dus dat speelt hier niet.
- **ForeverWeapons.**
  - GEMETEN (code): de WARLOCK-regels op 369-372 noemen alleen keys die bestaan.
  - CAST_6 stopt na level 20.
  - WAND_CLASSES bevat WARLOCK (`:434`).
- **ForeverDirection.** Warlock krijgt cloth (`:226`). GEMETEN (code).
- **ForeverMainStats BY_TREE** (`:139-150`).
  - Affliction en Demonology krijgen {SHADOW}, Destruction krijgt {SHADOW, FIRE}.
  - AFGELEID: dit past bij de bomen. Destruction heeft fire-talents (Incinerate, Conflagrate, Fire and Brimstone);
    Affliction en Demonology draaien op shadow.
  - Het is een keuze, geen fout.

## Niet nagekeken

- Of steen + Wizard Oil echt samen op het wapen kunnen. Dat kan alleen in het spel (zie punt 1).
- Wat Effect 360 betekent (de steen-gebruik-spells), en wat node-Flags 8 betekent (Malevolence 110876).
- Wat Spellstone (enchant 8059) precies doet. Waar je Wizard Oil vindt of koopt, en wat het kost.
- Het spell-id van Immolate (348) in punt 2 heb ik niet gemeten.
- De gedeelde race-regels heb ik gelezen, maar niet gemeten:
  - FRACE_GNO_2
  - FRACE_ORC_2
  - FRACE_ORC_C_CURSE (spell 1299026, potion vanaf 47)
  - FRACE_UND_C_CAST (1260189, 30% tegen 20%)
  - FRACE_HUM_C_SPIRIT
- De gedeelde FWADV_CAST_*-regels en FDIRB_W_CASTER zijn niet Warlock-specifiek. Die heb ik niet apart gemeten.
- De gidsen achter de volgordes (Crix 21 nov, Seren 9 nov) heb ik niet zelf gelezen. Ik heb alleen gecontroleerd dat
  de volgordes in de spel-data passen.
- Hoe alles er in het spel uitziet: dit is alleen data en code.
