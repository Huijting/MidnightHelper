# Shaman: derde check, deel 1 (12 dec 2026)

Bestand: `Modules/ForeverHowToPlay.lua`. Zes regels gecheckt. Alleen gelezen, niets veranderd.

Bronnen in het kort:
- **DB2** = Blizzard-speldata van WoW Forever, build 1.60.1.71346, via `tools/gamedata.py`, gelezen op 12 dec 2026.
- Websites en forums: per punt staat de naam en de datum erbij.
- **GEMETEN** = met eigen ogen gezien in een bron met naam en datum.
- **AFGELEID** = beredeneerd, niet direct gezien.

Kort overzicht:

| Punt | Regel | Besluit |
|---|---|---|
| 1 | r.387 Calls kosten de mana van alle totems | KLOPT |
| 2 | r.963 Lightning Bolt onder 5 stacks reset de swing timer | KLOPT |
| 3 | r.967 / r.987 geen curses, geen magie | r.987 KLOPT, r.967 KLOPT maar beter uitleggen |
| 4 | r.395 Stoneskin = minder schade van melee | FOUT (te smal) |
| 5 | r.414 Flametongue Totem werkt niet samen met Windfury Totem | KLOPT, ook na de wijziging van november |
| 6 | r.425 Casten in Ghost Wolf | Kern KLOPT, zin is vaag; wat er precies gebeurt is ONBESLIST |

---

## Punt 1. r.387: de Calls kosten de mana van alle totems

**Besluit: KLOPT.**

**Waarom:**
- GEMETEN (DB2, 12 dec 2026): de drie Calls (66842, 66843, 66844) hebben **geen** rij in de tabel SpellPower. Ze hebben dus geen eigen manaprijs. Ter controle: andere spells hebben daar wel een rij (Ghost Wolf 2645 = 100 mana, Stoneskin Totem 8071 = 30 mana, 437009 = 25% mana). Dus het lege resultaat is echt leeg.
- GEMETEN (DB2): de Calls hebben een cast van 3000 ms (3 seconden). Ze zetten meerdere totems neer (Effect 97).
- GEMETEN: Blizzard-noot op bindonforever.com/spell/66842 (build 71346, 9 dec 2026): "This costs Mana equal to the sum of the Mana cost of all 4 totems."
- GEMETEN: hetzelfde staat op theforeverera.com (7 okt 2026), nossuary.com (13 nov 2026), hearthproof.com (16 nov 2026) en loreforeverwow.com (16 nov 2026).
- GEMETEN: Wowhead Forever spell=66842 toont Cost "None". Dat past erbij: de prijs komt uit de totems, niet uit de spell zelf.

**Voorstel:** niets veranderen.

---

## Punt 2. r.963: Lightning Bolt onder 5 stacks Maelstrom Weapon reset je swing timer

**Besluit: KLOPT.** Let op: dit staat niet in de speldata. De server regelt het. Het bewijs komt uit gidsen en een spelerstest. Er is geen Blizzard-tekst over.

**Waarom:**
- GEMETEN: Icy Veins, Forever Enhancement-gids (bijgewerkt 7 dec 2026): "not below 5 as this resets the swing timer" en "At 5 stacks it becomes instant, and will not reset the swing timer when cast".
- GEMETEN: conquestcapped.com (5 dec 2026): "Hard-casting Lightning Bolt below 5 Maelstrom Weapon stacks. It resets your swing timer."
- GEMETEN: hetzelfde bij muchamielwow.github.io (28 nov 2026) en swingtimer.com (8 dec 2026).
- GEMETEN: Blizzard-forum, topic "Maelstrom Weapon and Swing Timer", speler PapaGoosa (15 nov 2026). Hij testte het zelf: "Confirmed that it is not the WotLK version. You seemingly need 5 stacks to not reset swing timer." Ook EU-forum, speler Nitrum (2 nov 2026).
- GEMETEN, tegenbron: het rekenmodel gunba/wow-forever-sim (docs/auto_attack_audit.md) reset de timer zelfs bij 5 stacks. AFGELEID: dat is een keuze in hun model, geen meting in het spel. Het weegt minder dan de spelerstest.
- AFGELEID: een swing-timer-reset is serverlogica. Die staat niet in DB2. Een lege DB2-zoektocht bewijst hier dus niets.

**Voorstel:** niets veranderen.

---

## Punt 3. r.967 en r.987: Shaman haalt geen curses en geen magie weg

**Besluit: r.987 KLOPT. r.967 KLOPT ook, maar "no magic" kan verwarren door Purge.**

**Waarom:**
- GEMETEN (DB2, 12 dec 2026): de Shaman-spells die iets weghalen zijn:
  - Cure Poison (526): gif weg.
  - Cure Disease (2870): ziekte weg.
  - Poison Cleansing Totem (8168) en Disease Cleansing Totem (8171): gif en ziekte weg.
  - Purge (370, 8012, 27626): haalt magie weg, maar alleen van een **vijand** (doelwit-type 6).
  - Tremor Totem (8146): haalt angst, charm en slaap weg. Geen curse, geen magie.
- GEMETEN (DB2): in de talentboom van de Shaman (boom 1082) zit geen talent dat iets weghaalt. Purification (16178) geeft alleen +10% healing.
- GEMETEN (DB2): de namen Cleanse Spirit, Purify Spirit en Cleansing Totem bestaan niet in Forever. Ter controle vond dezelfde zoekmethode wel andere namen terug.
- GEMETEN (DB2 en `Locales/enUS.lua` r.5547 en r.5551): Shatter Curse (1299026) is een Orc-raceskill. Die haalt alleen een curse van **jezelf** weg, niet van een ander.
- GEMETEN (`Modules/ForeverTrainerData.lua`, Shaman-deel r.993 tot r.1157): geen spell die curses of magie van vrienden weghaalt.

**Voorstel r.967** (Engels, vervangt de laatste zin):

> A Shaman can remove Poison and Disease from friends, but no curses and no magic (Purge only takes magic off an enemy).

**Voorstel r.987:** niets veranderen. Wie wil kan erbij zetten:

> An Orc can remove a curse from himself with Shatter Curse.

---

## Punt 4. r.395: Stoneskin Totem = minder schade van melee

**Besluit: FOUT (te smal).** De zin is niet onwaar: melee-klappen worden kleiner. Maar het totem werkt op alle Physical damage, niet alleen op melee. En het werkt ook voor je groep.

**Waarom:**
- GEMETEN (DB2, 12 dec 2026): de buff van Stoneskin (8072) is aura-type 14 (minder schade ontvangen), school 1 (Physical).
- GEMETEN (DB2): de buff gaat naar de groep (Effect 35 = party-aura).
- GEMETEN (DB2): de buff-tekst is "Reduces Physical damage taken by $w1." De spell-tekst van 8071 en 10408 zegt "reducing Physical damage taken".
- AFGELEID: ook fysieke schade van afstand (pijlen, geweerschoten) telt dus mee, want het filter is de school Physical, niet "melee". Dit is niet in het spel getest.

**Voorstel r.395** (Engels):

> - **Z** = Stoneskin Totem (4, from a quest): you and your group take less Physical damage, such as melee hits. **Melee** = fighting up close.

---

## Punt 5. r.414: Flametongue Totem werkt niet samen met Windfury Totem

**Besluit: KLOPT, ook na de wijziging van november.** Die wijziging gaat over wapen-imbues samen met wapen-totems. Hij gaat niet over twee totems samen.

**Waarom:**
- GEMETEN: theforeverera.com, officiële noot bij Flametongue Totem, automatisch bijgewerkt op 12 nov 2026 (build 70888; de Shaman-pagina is bijgewerkt op 5 dec 2026): "Does not stack via recasting, with Flametongue Weapon, or with Windfury Totem."
- GEMETEN: Blizzard-ontwikkelnoot van 16 okt 2026: "Windfury Totem and Flametongue Totem remain exclusive with each other."
- GEMETEN: talentsforever.com/shaman/questions (build 71309, 8 dec 2026): "Windfury Totem and Flametongue Totem still do not stack with each other (Blizzard's development notes, 16 October 2026)." Dezelfde pagina zegt over de noot van 10 nov: "Weapon imbues and Weapon totems can now be used at the same time." Dat gaat dus over imbue plus totem.
- GEMETEN: halfbakedwarcraft.com (22 nov 2026) noemt ze "exclusive". wowforeverguides.com (4 dec 2026) noemt ze "alternatives".
- GEMETEN: Blizzard-forum, 13 nov 2026, topic "Is Flametongue Totem intended to knock of Windfury Totem?": "Whichever is cast more recently knocks off the other."
- GEMETEN: Blizzard-forum, 7 dec 2026, topic "Shaman Totem Bug?": Flametongue Totem haalt Windfury Totem weg.
- GEMETEN: bindonforever.com spell 8512 (9 dec 2026): beide buffs hebben dezelfde markering (Attributes_11 0x400). AFGELEID: de server gebruikt die om ze elkaar te laten vervangen. Daarom zie je het niet als regel in DB2.
- GEMETEN (DB2, 12 dec 2026): de buffs 8230 (Flametongue) en 8515 (Windfury) zijn allebei een raid-aura met een proc (Effect 65, aura 42). Het zijn geen wapen-enchants.
- Datum-noot: de opdracht noemt "12 nov (Kaivax)". outputlag en talentsforever noemen de hotfix van **10 nov**. Op 12 nov werd de noot op theforeverera bijgewerkt. Voor de inhoud maakt het niet uit.

**Voorstel:** niets veranderen. Wie wil kan erbij zetten:

> Whichever of the two totems you place last wins.

---

## Punt 6. r.425: Casten in Ghost Wolf

**Besluit: de kern KLOPT, maar de zin is vaag.** "Your spells are not made for the wolf" zegt niet wat er gebeurt. Wat er precies gebeurt is **ONBESLIST**: gaat de wolf vanzelf weg en cast je, of krijg je een rode fout?

**Waarom:**
- GEMETEN (DB2, 12 dec 2026): Lightning Bolt, Healing Wave (331), Lesser Healing Wave, Chain Heal, Purge, Cure Poison, Water Walking (546), Water Breathing (131) en de Calls hebben allemaal de markering "Cannot be used while shapeshifted" (attr0 0x10000). Wowhead Forever toont die tekst ook.
- GEMETEN (GlobalStrings van Forever 1.60.1.71346): de fouttekst SPELL_FAILED_NOT_SHAPESHIFT is "You are in shapeshift form".
- GEMETEN: Forever-bugrapport van speler QuartzMage (12 nov 2026): "Casting water walk takes you out of ghost wolf". Water Walking heeft precies dezelfde markering als Healing Wave (DB2, zie boven). AFGELEID: dan haalt een gewone cast je in Forever waarschijnlijk ook vanzelf uit de wolf.
- GEMETEN: wowcalc.net, Forever-macro-pagina (geen datum): "leave the form by casting a spell or clicking off the buff".
- GEMETEN: ForeverDB en endgametools (14 nov 2026): nog eens op Ghost Wolf drukken haalt je uit de wolf. Ghost Wolf is een cast van 3 seconden en kost 100 mana (DB2: SpellPower 100, cast-index 14).
- AFGELEID, tegenkant: in Classic Era (2019) haalde een cast je niet vanzelf uit een vorm (forumverhalen van druids). Of Forever dat anders doet, staat niet zwart op wit van Blizzard. Daarom ONBESLIST.

**Wat nodig is om te beslissen (speltest voor Rob):** ga in Ghost Wolf staan en druk op Healing Wave. Gaat de wolf weg en begint de cast? Of komt er een rode fout "You are in shapeshift form"?

**Voorstel r.425** (Engels, klopt in beide gevallen):

> - Casting in Ghost Wolf. Your spells cannot be cast in wolf form: pressing one either takes you out of the wolf or shows "You are in shapeshift form". Getting back in is another 3-second cast, so cast before you shift or once you have stopped.

Na de speltest kan de zin korter. Bijvoorbeeld, als de wolf vanzelf weggaat:

> - Casting in Ghost Wolf. A spell takes you out of the wolf, and getting back in is another 3-second cast. Cast before you shift or once you have stopped.
