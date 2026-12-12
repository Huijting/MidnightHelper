# Shaman derde check, deel 2 (12 dec 2026)

Helper: mh-research (Opus). Alleen gelezen. Er is geen code veranderd.

Spel-data via de voordeur (wago.tools DB2):
- Forever 1.60.1.71346
- Classic Era 1.15.9.71313 (om te vergelijken)
- retail 12.1.7.71423

Dit stuk gebruikt twee woorden:
- **GEMETEN**: ik heb het zelf gezien in een bron met een naam en een datum.
- **AFGELEID**: ik heb het beredeneerd.

Kort overzicht:

| Punt | Tekst | Besluit |
|---|---|---|
| 1 | FWADV_SHA_4: imbue + steen tegelijk | KLOPT |
| 2 | FWADV_SHA_1: geen twee wapens | KLOPT |
| 3 | Stormstrike "25 at the earliest" | KLOPT |
| 4 | Intellect als tweede hoofdstat vanaf level 1 | VOORSTEL: Intellect pas na Mental Dexterity |
| 5 | Searing Totem (10, quest) / Magma Totem (26) | KLOPT |

---

## Punt 1. Imbue en slijpsteen tegelijk (enUS r.5612, FWADV_SHA_4)

Tekst: "…It lasts 60 minutes, stays on that weapon, and a sharpening stone works on top."

**Besluit: KLOPT.**

**Waarom:**
- GEMETEN, Blizzard. Het gaat om "World of Warcraft: Forever Class Deep Dives — Mage and Shaman", met een aanvulling van Nethaera op 8 okt 2026 (gelezen via arctium.io/blue-posts/1160). Daar staat: "All weapon imbues (Frostbrand Weapon, Flametongue Weapon, Rockbiter Weapon, Windfury Weapon) have their duration increased to 60 minutes from 5 minutes. In addition, they can now be active at the same time as temporary weapon enchantments like Sharpening Stones, Weight Stones, and Wizard Oil."
- GEMETEN, DB2 Forever 1.60.1.71346:
  - De Shaman-imbues gebruiken een nieuw effect (360). Dat effect bestaat alleen in Forever. Classic Era 1.15.9 en retail 12.1.7 hebben 0 rijen met effect 360.
  - Stenen en oils gebruiken nog het oude effect 54 (tijdelijke enchant).
  - In Classic Era gebruikten de imbues ook effect 54. Daardoor konden ze daar niet samen met een steen.
  - De imbue duurt in Forever 3600 s (60 minuten). De steen duurt 1800 s (30 minuten).
- AFGELEID: imbue en steen gebruiken nu elk een eigen soort effect. Dat past bij wat Blizzard zegt: ze zitten elkaar niet meer in de weg.
- GEMETEN, gidsen die hetzelfde zeggen:
  - theforeverguides.com (7 dec 2026): "later hotfixes have not reversed the stacking lines".
  - mmojugg (14 nov 2026): "your 30-minute stone can expire while the imbue is still active".
  - classicwowforever.com (gecontroleerd 12 dec 2026).
  - wowforeverplaybook (gelezen 7 dec 2026).
- Eén afwijking: het Duitse artikel op wofwforever noemt 6 minuten in plaats van 60. Blizzard en de DB2 zeggen allebei 60 minuten. Ik zie dit als een tikfout in dat artikel (AFGELEID).

**Voorstel:**
- De tekst mag blijven.
- Optioneel: "a sharpening stone or weightstone works on top".
  - Waarom (AFGELEID): FWADV_SHA_2 noemt ook de two-handed mace (<S:199>). Op een stomp wapen gebruik je een weightstone, geen sharpening stone. Dat is algemene spelkennis; ik heb het hier niet gemeten.
  - Blizzard noemt Weight Stones wel letterlijk in dezelfde zin (GEMETEN, hierboven).

**In het spel testen (zou fijn zijn, niet nodig):** zet Rockbiter op het wapen. Gebruik daarna een sharpening stone. Kijk of de wapen-tooltip beide toont.

---

## Punt 2. Geen twee wapens (enUS r.5609, FWADV_SHA_1)

Tekst: "A Shaman can't hold a weapon in each hand."

**Besluit: KLOPT.**

**Waarom:**
- GEMETEN, DB2 Forever 1.60.1.71346:
  - De Enhancement-boom (tree 1082) heeft geen Dual Wield-talent.
  - SkillLineAbility 674 (Dual Wield) heeft voor de Shaman AcquireMethod 3. Voor de klassen die het wel krijgen (mask 13) is het 2.
  - Spell 1300344 heeft geen bron die hem geeft.
  - 413031 ("Dual Wield + Engrave Gloves - Lava Lash") is een overblijfsel uit Season of Discovery. Niets in Forever roept hem aan.
- AFGELEID uit die DB2-feiten: een Shaman kan in Forever geen Dual Wield leren.
- GEMETEN, web: timesaver.gg stats-pagina (8 dec 2026, opnieuw gecontroleerd 12 dec 2026): "Dual wielding is gone in Forever; Enhancement is a two-hand spec."
- Wat nog overblijft: een verborgen bron buiten de DB2 (bijvoorbeeld een script). Dat kan ik niet uitsluiten. Een lege zoektocht bewijst niets. Maar er is ook geen enkele gids of speler die zegt dat het wel kan.

**Voorstel:** niets veranderen.

---

## Punt 3. Stormstrike "25 at the earliest"

Plekken: ForeverHowToPlay r.391, 419, 944, 948, 950, 957. Verder ForeverMacros r.766 (`level = 25, talent = true`).

**Besluit: KLOPT. Level 25 is juist. SpellLevels 40 is een oud restje.**

**Waarom:**
- GEMETEN, DB2 Forever 1.60.1.71346:
  - Stormstrike 17364 staat in de talentboom op een plek die 15 punten vraagt.
  - Een talent op 15 punten kan pas op level 25 (punten + 10).
- GEMETEN, DB2: SpellLevels van 17364 zegt 40, in Forever én in Classic Era.
- GEMETEN, DB2, ter vergelijking. Andere vroegere "31-punts-talents" houden ook 40 in SpellLevels, terwijl hun plek in de boom veranderd is:
  - Mortal Strike 12294
  - Bloodthirst 23881
  - Bestial Wrath 19574
  - Trueshot Aura 19506
  - Power Infusion 10060
  - Holy Shock 20473
- GEMETEN, DB2: bij een paar andere spells heeft Blizzard het getal wél aangepast:
  - Mana Tide Totem 16190: 40 → 1.
  - Holy Shield 20925: 40 → 30.
  - Sweeping Strikes 12292: 1 → 30.
  - Water Shield 408510: 1 → 20.
- AFGELEID: het getal 40 bij Stormstrike is niet bijgewerkt. Het zegt niet wanneer je het talent krijgt.
- GEMETEN, spelers die het op 25 gebruiken:
  - Blizzard-forum, BroxigarZ (7 dec 2026), een level 25 Enhancement: "Stormstrike needs to be 7 seconds not 8 seconds… comes off CD - AFTER earth shock". Hij gebruikt het dus al op 25.
  - Blizzard-forum, Orrion (10 nov 2026): "no melee attacks except auto attack until 25 … Stormstrike at 25".
  - systematic.gg (17 okt 2026): "Testers at Icy Veins, Wowhead and wowf.io use it from 25".
- GEMETEN, gidsen die 25 noemen:
  - talentsforever (gecontroleerd 8 dec 2026, build 71309): "level 25 at the earliest… (20 with the Legacy perk Talented at 5/5)… game files still put the spell itself at level 40".
  - mobalytics, NickTew (4 dec 2026): "as early as level 25".
  - Icy Veins (7 dec), simplifiedforever (6 dec), timesaver (12 dec), howtovideogame (10 dec), method.gg (24 nov) en wowforeverguides (5 dec: "Stormstrike opens at level 25").
- Alleen wofwforever (14 nov) en gitm (30 nov) twijfelen. Ze zeggen geen ander level.

**Voorstel:**
- De teksten niet veranderen.
- De open notitie in ForeverTalentNext r.45 ("Stormstrike 17364 (SpellLevels 40 … guides 25)") mag dicht. Schrijf erbij: "25 is right; SpellLevels 40 is a leftover, like Mortal Strike/Bloodthirst/Bestial Wrath (DB2 1.60.1.71346, 12 Dec 2026)."
- Kanttekening, geen fout: met de Legacy-perk Talented (5/5) kan het al op 20. Dat geldt voor álle talent-levels in MH, niet alleen hier.

**In het spel testen (zou fijn zijn):** een Shaman op level 25 zonder Talented, met 15 punten in Enhancement. Kan hij Stormstrike nemen en casten?

---

## Punt 4. Intellect als tweede hoofdstat vanaf level 1

Plekken: ForeverMainStats r.49-50 (klasse-rij SHAMAN) en r.130-131 (BY_TREE.SHAMAN[2], Enhancement). Beide hebben nu `main = { "STRENGTH", "INTELLECT" }`.

Dat botst met FWADV_SHA_5 (enUS r.5613): "Intellect helps once you have the talent <S:415140>" (Mental Dexterity).

**Besluit: VOORSTEL DOEN. De gidsen zijn het duidelijk eens.**

**Waarom:**
- GEMETEN, gidsen die Strength boven Intellect zetten:
  - method.gg (3 dec 2026)
  - timesaver.gg stats (8 en 12 dec 2026). Volgorde voor levelen: Weapon > Hit > Str > Int > Crit.
  - timesaver.gg hoofdgids (12 dec 2026)
  - conquestcapped (5 dec 2026)
  - expcarry (4 dec 2026)
  - allthings.how (11 nov 2026): Intellect "Only as a secondary stat".
  - wowforeverguides (5 dec 2026)
  - Blizzard blue post (6 nov 2026): "Strength and Attack Power gear… along with some Intellect or Spell Power".
- GEMETEN: elke gids die zegt *waarom* Intellect telt, noemt Mental Dexterity (soms samen met Mental Quickness). Dat zijn conquestcapped, beide timesaver-pagina's, Wowhead, expcarry, allthings.how en wowforeverguides.
- GEMETEN: in de volgordes voor levelen komt Mental Dexterity rond level 15-17 (timesaver, expcarry, allthings.how). wowforeverguides noemt rij 2 met "Earliest level 15".
- GEMETEN, DB2 Forever 1.60.1.71346: Mental Dexterity 415140 staat op rij 2 van de boom (5 punten). Dat is dus level 15.
- GEMETEN (commentaar in ForeverMainStats r.41-44): na de hotfix van 10 nov 2026 geeft Mental Dexterity 33/66/100% van je Intellect als Attack Power.
- GEMETEN: geen enkele gids noemt Intellect vóór level 15 als stat voor schade.
- Tegengeluid:
  - Wowhead (Yebb, 6 dec 2026) zet op level 60 Int > Str. Dezelfde pagina zegt elders het omgekeerde, dus ze spreekt zichzelf tegen.
  - De levellijst van timesaver zet Int na Str, maar noemt geen level-grens voor Int.
- AFGELEID, deels GEMETEN (timesaver): vóór 15 geeft Intellect wel mana en spell crit. Het geeft dan geen Attack Power. Voor een melee-Shaman is het dan dus geen echte schade-stat.
- AFGELEID: MH zegt nu tegen een level 5 Shaman dat Intellect zijn tweede stat is. FWADV_SHA_5 zegt in dezelfde addon dat Intellect pas helpt met Mental Dexterity. De twee spreken elkaar tegen.

**Voorstel (Rob kiest):**

Voor de klasse-rij (r.49-50) én voor BY_TREE.SHAMAN[2] (r.130-131):

```lua
main = { "STRENGTH" },
later = { talent = "Mental Dexterity", main = { "STRENGTH", "INTELLECT" } },
```

- Strength blijft altijd op één. Dat past bij Robs keuze van 11 nov 2026 ("Strength first, ALWAYS", r.41-44).
- Het past bij FWADV_SHA_5 en bij hoe PALADIN het al doet (r.32 en BY_TREE.PALADIN[3] r.114-116, met `later = { talent = "Champion of the Light", ... }`).
- De commentaarregels moeten mee:
  - r.15: daar staat nu dat Enhancement "settled on Strength" is.
  - r.41-44: zet erbij dat Intellect pas na Mental Dexterity als tweede telt.
- Voor de bouwchat (AFGELEID, niet nagekeken):
  - Kijk of een `main` met maar één stat werkt. De HUNTER-rij (r.38) gebruikt `later` ook; kijk wat daar in `main` staat.
  - Kijk hoe `talent = "…"` wordt gevonden: op naam (en in welke taal) of op ID. Mental Dexterity is spell 415140.

---

## Punt 5. Searing Totem en Magma Totem (enUS r.6167 en ForeverHowToPlay r.400)

Teksten: "Searing Totem. Ctrl = Magma Totem (from level 26)." en "Searing Totem (10, from a quest)".

**Besluit: KLOPT (allebei).**

**Waarom:**
- GEMETEN, DB2 Forever 1.60.1.71346, SpellLevels:
  - Searing Totem 3599 = 10.
  - Searing Totem rang 2 (6363) = 20.
  - Magma Totem 8190 = 26.
- GEMETEN, DB2: SpellTotems van 3599 en 8190 vragen allebei de Fire Totem 5176. Die krijg je met de vuur-quest.
- GEMETEN, MH-code (alleen ter vergelijking):
  - ForeverClassQuests r.1056: de Fire-quest (10) geeft 3599 en de Fire Totem 5176.
  - ForeverTrainerData: Magma 8190 op 26, Searing rang 2 (6363) op 20.
  - ForeverMacros r.578-580 (`need = 3599, level = 10`, Ctrl = 8190).
- GEMETEN, web:
  - Icy Veins (7 dec 2026): "10 Fire Totem Quest".
  - method.gg (24 nov 2026): "Searing Totem 10".

**Voorstel:** niets veranderen.

---

## Bronnen

Spel-data (via de voordeur, 12 dec 2026):
- wago.tools DB2, Forever 1.60.1.71346. Tabellen: SpellLevels, SpellName, SpellEffect, SpellDuration, SpellTotems, SkillLineAbility, TraitNode/TraitCond.
- wago.tools DB2, Classic Era 1.15.9.71313 en retail 12.1.7.71423 (om te vergelijken).
- Scratch-scripts en uitvoer staan in de scratchpad van deze helper: sham_d3.py en sham_d4.py, met hun _out.txt.

Blizzard:
- "World of Warcraft: Forever Class Deep Dives — Mage and Shaman", aanvulling van Nethaera op 8 okt 2026 (arctium.io/blue-posts/1160).
- Blue post over Enhancement-stats, 6 nov 2026.
- Hotfix van 10 nov 2026: Mental Dexterity terug naar 33/66/100%.
- Blizzard-forum: BroxigarZ (7 dec 2026), Orrion (10 nov 2026).

Gidsen:
- theforeverguides.com (7 dec), mmojugg (14 nov), classicwowforever.com (12 dec), wowforeverplaybook (7 dec)
- timesaver.gg stats (8 en 12 dec) en hoofdgids (12 dec)
- talentsforever (8 dec, build 71309), mobalytics NickTew (4 dec), Icy Veins (7 dec), simplifiedforever (6 dec)
- howtovideogame (10 dec), method.gg (24 nov en 3 dec), wowforeverguides (5 dec), systematic.gg (17 okt)
- conquestcapped (5 dec), expcarry (4 dec), allthings.how (11 nov), Wowhead Yebb (6 dec)
- wofwforever (14 nov), gitm (30 nov)
