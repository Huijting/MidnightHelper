# Releasepoort Shaman, ronde A, deel 1 (teksten) - 12 dec 2026

**Telling: FOUT 0, TWIJFEL 2**

Bronnen: Forever DB2 build 1.60.1.71346 via `tools/gamedata.py` (SpellEffect, SpellCategories, SpellCooldowns, SpellMisc,
SpellShapeshift, SpellName), Wowhead Forever-tooltips (12 dec 2026), `Modules/ForeverTrainerData.lua`, `Modules/ForeverMacros.lua`,
`Locales/enUS.lua`, `Modules/ForeverHowToPlay.lua`.
GEMETEN = in een bron gezien. AFGELEID = geredeneerd.

## Punt 1 - Stoneskin Totem (class-blok r.395) - Goed, kleine opmerking

- **Zin:** "Z = Stoneskin Totem (4, from a quest): you and your group take less Physical damage, such as melee hits. Melee = fighting up close."
- **Waar:** `Modules/ForeverHowToPlay.lua` r.395.
- **Waarom:**
  - GEMETEN: Stoneskin Totem 8071 is level 4, Earth-totem, "protects party members within 30 yards, reducing Physical damage taken by 4. Lasts 5 min."
  - GEMETEN: buff 8072 = aura 14 (MOD_DAMAGE_TAKEN), school Physical, -4 per hit, via party-area-aura (radius 30).
  - Dus waar: "you and your group", "less Physical damage".
  - Let op, GEMETEN: het is een vast bedrag per klap (4 bij rang 1), geen procent. De zin belooft dat niet. "Such as melee hits" is goed, want Physical is meer dan melee.
  - AFGELEID: "from a quest" is niet door mij gemeten (alleen het level, 4).
- **Voorstel:** laten staan. Wil je preciezer zijn: "...take a little less Physical damage from each hit, such as melee hits."

## Punt 2 - Ghost Wolf (Beginner mistakes, r.425) - TWIJFEL

- **Zin:** "Casting in Ghost Wolf. Your spells do not work in wolf form, and getting back in is another 3-second cast. Cast before you shift, or once you have stopped."
- **Waarom:**
  - GEMETEN: Ghost Wolf 2645 is een 3-seconden cast, level 20, alleen buiten. Het is een shapeshift (aura 36).
  - GEMETEN: SpellMisc Attributes_0 bit 0x10000 ("cannot be used while shapeshifted") staat op Lightning Bolt 403, Healing Wave 331, Earth Shock 8042 en Earthbind 2484.
  - GEMETEN: SpellShapeshift heeft GEEN rij voor 331, 403, 2645, 8042 en 8050. De positieve controle (druid-spells 1082, 768, 5221) gaf wel rijen. Het lege resultaat telt dus: er is geen uitzondering voor Shamans in wolfvorm.
  - Wat het spel DOET (foutmelding of de vorm stopt vanzelf en het spell gaat door) is NIET te meten. Dat is ONBESLIST. Bronnen die ik vond (Wowhead-comments, een Blizzard-forumdraad over retail) zeggen niets zeker voor Forever.
  - "Your spells do not work in wolf form" is AFGELEID uit de vlag. Het kan fout zijn als het spel de vorm automatisch stopt.
  - "Or once you have stopped" is dubbelzinnig: gestopt met rennen? Dan ben je nog steeds een wolf. Een speler kan dat verkeerd lezen.
- **Voorstel:** "Casting while in Ghost Wolf. A spell cannot be cast in wolf form (or it ends the form first), and getting back in is another 3-second cast. Cast before you shift, or leave the form first."
  Korter en veiliger: "...Leave wolf form before you cast. Getting back in is another 3-second cast."

## Punt 3 - Elemental "- 50:" (r.937) - Goed, opmerking (TWIJFEL licht)

- **Zin:** "50: stronger ranks of Lightning Bolt, Chain Lightning, Flame Shock, Fire Nova and Searing Totem; nothing new for this role."
- **Waarom:** GEMETEN in `ForeverTrainerData.lua` (Shaman):
  - Lightning Bolt 50 en 56
  - Searing Totem 50
  - Chain Lightning 48 en 56
  - Flame Shock 52
  - Fire Nova 42 en 52
  - Earth Shock 48 en 60 (geen rang op 50)
  - Elke genoemde spell heeft dus een rang rond 50. Niets is fout.
- **Opmerking:** het "50"-blok beslaat blijkbaar de rangen van ongeveer level 42 tot 58 (zie Chain Lightning 48 en Fire Nova 42/52). Earth Shock rang op 48 valt in dat bereik, net als Chain Lightning 48. Het weglaten is niet fout, de zin zegt niet "alle". Een speler kan wel denken dat Earth Shock niet sterker wordt.
- **Voorstel:** laten staan. Of "Earth Shock at 48" toevoegen. Kies Rob.

## Punt 4 - Enhancement "- 50:" (r.960) - Goed, zelfde opmerking (TWIJFEL licht)

- **Zin:** "50: stronger ranks of Windfury Weapon, Rockbiter Weapon, Lightning Bolt and Strength of Earth Totem; nothing new for this role."
- **Waarom:** GEMETEN in `ForeverTrainerData.lua`:
  - Windfury Weapon 50 en 60
  - Rockbiter Weapon 44 en 54
  - Lightning Bolt 44, 50 en 56
  - Strength of Earth Totem 52
  - Alles klopt. Earth Shock (48) weg is niet fout, zelfde opmerking als punt 3.
- **Voorstel:** laten staan.

## Punt 5 - Restoration, eerste alinea (r.967) - Goed, "no curses" AFGELEID

- **Zin:** "A Shaman can remove Poison and Disease from friends, but no curses and no magic (Purge only takes magic off an enemy)."
- **Waarom:**
  - GEMETEN: Cure Poison 526 = Effect 38 (dispel), type poison, doel vriend. Cure Disease 2870 = Effect 38, type disease, doel vriend. Purge 370 = Effect 38, type magic, doel VIJAND.
  - GEMETEN: de Shaman-trainerlijst in `ForeverTrainerData.lua` bevat alleen Purge, Cure Poison en Cure Disease. Er is geen Cleanse, Remove Curse of Purify bij de Shaman. Positieve controle: die namen staan wel bij andere classes (Remove Curse r.76, Purify r.533, Cleanse r.607, Cure Disease r.687).
  - Poison/Disease Cleansing Totem (8166, 8170) zijn Effect 28 (summon). Ze zijn in de gewone zin geen "remove from friends" en de zin noemt ze niet; goed.
  - AFGELEID: "no curses" voor talents en runes. Trainerdata bevat geen talents. Ik heb talents niet apart nagekeken.
- **Voorstel:** laten staan. Optioneel: Poison/Disease Cleansing Totem noemen als een speler dat mist.

## Punt 6 - FMAC_S_SHAMAN_RIPTIDE (`Locales/enUS.lua` r.6040) - Goed

- **Zin:** "Riptide on the friend under your mouse, else your target, else you; while it lasts, your Chain Heal on them heals more."
- **Waarom:**
  - GEMETEN, macro `ForeverMacros.lua` (riptide): `/cast [@mouseover,help,nodead][help,nodead][@player] {408521}`. De volgorde is vriend onder de muis, dan doel, dan jezelf. Past bij de tekst.
  - GEMETEN: Wowhead Forever-tooltip: "Heals a friendly target for 445 over 15 sec, and increases the effectiveness of your Chain Heal casts directly on that target by 25%." SpellEffect 408521 effect 2 = aura 4, 25 punten.
  - AFGELEID: "while it lasts" (Riptide wordt niet opgebruikt door Chain Heal). De Forever-tooltip zegt dat niet. Wel schreef de Warcraft-wiki: SoD patch 1.15.4 (24 sep 2024): "Healing over time effect is no longer consumed by Chain Heal". Dat is SoD, geen Forever en ouder dan 18 aug 2026. Past bij de tooltip, maar bewijst Forever niet.
  - "Heals more" is vaag maar niet fout (+25%). Misleidt niet.
- **Voorstel:** laten staan. Optioneel "heals 25% more", dan klopt het met HowToPlay r.981.

## Punt 7 - FMAC_C_SHAMAN_FIRENOVA (`Locales/enUS.lua` r.6120) - Goed

- **Zin:** "Fire Nova around your Fire totem; Shift = drop a Searing Totem, then press again without Shift."
- **Waarom:**
  - GEMETEN, macro `ForeverMacros.lua` r.485: `/cast [mod:shift] {3599}; {408341}`. 3599 is Searing Totem rang 1, 408341 is Fire Nova rang 1. De tekst volgt de macro.
  - GEMETEN: Fire Nova 408341: level 12, instant, 10 s cooldown, "enemies within 10 yd of your active Fire totem". Dus "around your Fire totem" klopt.
  - "Press again without Shift" is juist: Shift zet alleen het totem neer.
  - GEMETEN: rang 2+ staan in `ForeverTrainerData.lua` (408342 op 22, enz.). De macro stuurt de rang-1-id. Dat is een bestaande keuze en valt buiten deze tekstcheck.
- **Voorstel:** laten staan.

## Punt 8 - FMAC_S_SHAMAN_EARTHBIND en FMAC_S_SHAMAN_SHOCKSWING (`Locales/enUS.lua` r.6035 en r.6037) - Goed

- **Zin:** "(all shocks share one 6-second cooldown)"
- **Waarom:**
  - GEMETEN: Earth Shock 8042, Flame Shock 8050 en Frost Shock 8056 hebben allemaal category 19 (SpellCategories) met CategoryRecoveryTime 6000 ms (SpellCooldowns). Dus waar.
  - GEMETEN: Earthbind Totem 2484 zit NIET in die categorie (category 0, eigen cooldown van 15 s). In de EARTHBIND-tekst staat de zin direct achter het Frost Shock-deel; goed te lezen. Een lezer kan kort denken dat het totem de cooldown deelt, maar de zin zegt "shocks".
  - Past bij de macro: Shift geeft 8056 (Frost Shock), zonder Shift 2484 (Earthbind) of 8050 (Flame Shock).
  - EARTHBIND-macro: `/stopcasting` staat er altijd, ook bij Shift. Dat staat in de tekst ("Stops your cast"). Klopt.
- **Voorstel:** laten staan.

## Goed (kort, per zin)

- Stoneskin-zin: waar, vast bedrag per klap, belooft niet te veel.
- Riptide-zin: volgorde muis/doel/jezelf klopt met de macro, +25% klopt.
- Fire Nova-zin: past exact bij de macro en de tooltip.
- Shock-cooldown-zin: Category 19, 6000 ms, drie shocks.
- Restoration-zin: Poison en Disease vanaf vriend, Purge alleen magic van een vijand, geen Shaman-curse-spell in de trainerlijst.
- Elemental- en Enhancement-"50"-regels: elke genoemde spell heeft een rang rond 50.

## Niet gecontroleerd

- Wat Forever echt doet als je in Ghost Wolf een spell indrukt (foutmelding of vorm stopt vanzelf). Niet te meten met DB2. In het spel testen.
- Of Chain Heal de Riptide-buff opmaakt in Forever (tooltip zegt het niet, SoD-wiki zegt "niet meer").
- "From a quest" voor Stoneskin Totem (alleen level 4 gemeten).
- Talents en runes voor curse-removal (alleen de trainerlijst bekeken).
- Het hele rol-blok buiten de 8 punten, en de vertalingen (de, fr, es, pt, it).
