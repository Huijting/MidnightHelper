# Sortering: 209 spells die wel uitgelegd zijn, maar niet in "Wat druk je in" staan (2 dec 2026)

Rob via Sparring 02-12, letterlijk: *"Ja, sorteer maar."* Alleen sorteren, niets gebouwd. Bron van de 209:
`docs/forever/DEKKING_GATEN.md` ("niet in Wat druk je in"), na de dekkingsronde van 2 dec.

**Indeling:**
- **a** = echte gevechtsknop die in de volgorde of onder "Als het nodig is" hoort (met waarom).
- **b** = buff of iets dat je aan laat staan ("Laat aan staan" / Keep on).
- **c** = geen gevechtsknop (reizen, tracking, rez buiten een gevecht, maken, beroep, vormen voor water …).
- **d** = twijfel: hangt af van richting, groep of PvP.

**Hoe gemeten:** de indeling is AFGELEID (wat de spell doet, uit de MH-tekst en de spelinfo). Twee dingen zijn GEMETEN:
1. Het data-vlag "niet in een gevecht" (SpellMisc Attributes_0 0x10000000, DB2 wowf 1.60.1.71139). Positieve controle:
   Summon Warhorse en alle Portals hebben het. Het staat ook op Teleport: Moonglade, Revive, de Mage-Teleports, Redemption,
   Resurrection, Ancestral Spirit, Astral Recall, Ritual of Summoning en (deels) Water Walking en Feed Pet. Dat bevestigt c.
   De rest van c (tracking, conjure, Ghost Wolf …) heeft het vlag niet; dat bewijst niets (ze kunnen in een gevecht, maar
   horen er niet in).
2. Blinde vlek in `tools/forever_coverage.py` (gerepareerd 2 dec): de Keep on-notities (KEEP_NOTE) noemen Flametongue
   Weapon (8024, bij Rockbiter) en Mage Armor (6117, bij de armor) wél in het paneel. Die telt de controle nu mee:
   209 → 207. ⚠️ Eerder stond hier ook Frostbrand Weapon: FOUT van mij. KEEP_ON is een filter (waar een spell heen gaat
   ALS hij op een toets staat), geen lijst van wat het paneel toont. Frostbrand blijft dus in b.

✅ **2 dec (nacht), Rob: *"Ja begin met de nood knoppen"*:** de noodknoppen en dispels uit a (29: Retaliation,
Intimidating Shout, Shield Wall, Berserker Rage, Barkskin, Tranquility, Rebirth, Cure/Abolish Poison, Remove Curse,
Remove Lesser Curse, Fire/Frost Ward, Divine Protection/Shield, Blessing of Protection/Freedom, Psychic Scream,
Cure/Abolish Disease, Dispel Magic, Sprint, Tremor/Grounding Totem, Purge, Shadow Ward, Howl of Terror, Death Coil) zijn
GEBOUWD als "When needed"-regels. Frenzied Regeneration had al een regel (de controle telde hem toch, want die regel
staat in de code, niet in een tabel). De controle: 207 → 178. De telling hieronder is van vóór die ronde.
⚠️ Daarna een tweede blinde vlek (GEMETEN): de controle telde commentaar in de code als paneel. Gerepareerd → **192**.
Nieuw zichtbaar (niet in de telling hieronder): Study (6, alle rassen: c), Bear Form en Cat Form (vormknoppen: d,
staan ze in het paneel?), Teleport: Orgrimmar en Teleport: Stormwind (c).

✅ **2 dec (later), Rob: *"Ik volg jouw advies"*:** de rest van a GEBOUWD (Polymorph, Freezing Trap, Kidney Shot, Gouge,
Blind, Entangling Roots, Pounce, Hamstring, Mocking Blow, Intercept, Recklessness, Vampiric Embrace, Stoneclaw Totem).
Niet: Magma Totem (staat al als tip op Searing Totem in de rij voor meer vijanden). Stapel a is daarmee op.

✅ **2 dec (laatst), Rob: *"Begin maar met b"*:** van b zijn er maar 3 echte keep-ons, GEBOUWD: Moonkin Form, Divine
Spirit (+ Prayer of Spirit als notitie), Instant Poison (als item; rang 1 is level 20 en komt met Poisons, niet 28).
De rest van b is een situatie of een pull-stap (totems) en blijft bewust uit Keep on.

## Telling per class

| Class | a | b | c | d | totaal |
|---|---|---|---|---|---|
| Druid | 9 | 1 | 6 | 6 | 22 |
| Hunter | 1 | 1 | 18 | 6 | 26 |
| Mage | 4 | 2 | 18 | 3 | 27 |
| Paladin | 4 | 3 | 5 | 8 | 20 |
| Priest | 5 | 3 | 4 | 4 | 16 |
| Rogue | 4 | 5 | 4 | 3 | 16 |
| Shaman | 5 | 9 | 8 | 6 | 28 |
| Warlock | 3 | 0 | 13 | 9 | 25 |
| Warrior | 8 | 0 | 0 | 2 | 10 |
| Rassen (17 regels) | 0 | 0 | 17 | 0 | 17 |
| **Samen** | **43** | **24** | **93** | **47** | **207** |

## a — gevechtsknoppen die erbij horen (43)

**Warrior (8):** Hamstring (vijand rent weg of moet langzaam), Mocking Blow (tank: taunt als Taunt op cooldown is),
Retaliation (veel melee op je, noodknop), Intimidating Shout (te veel vijanden, noodknop), Shield Wall (tank-noodknop),
Berserker Rage (bang gemaakt: breekt fear), Intercept (Berserker Stance: vijand ver weg), Recklessness (grote
cooldown voor een sterke vijand).

**Druid (9):** Entangling Roots (vijand op afstand houden / weglopen), Cure Poison en Abolish Poison (vergif op jou of
groep), Remove Curse (vloek), Rebirth (iemand dood in een gevecht; healer), Tranquility (healer: groep in nood),
Frenzied Regeneration (beer: weinig health), Pounce (kat: opener uit Prowl), Barkskin (noodknop, in elke vorm).

**Hunter (1):** Freezing Trap (een tweede vijand: vastzetten).

**Mage (4):** Polymorph (een tweede vijand: schaap), Remove Lesser Curse (vloek), Fire Ward en Frost Ward (vijand die
vuur of vorst cast).

**Paladin (4):** Divine Protection en Divine Shield (noodknoppen), Blessing of Protection (vriend in nood),
Blessing of Freedom (vastgezet of vertraagd).

**Priest (5):** Cure Disease en Abolish Disease (ziekte), Dispel Magic (magie op vriend / buff van vijand),
Psychic Scream (te veel vijanden, noodknop), Vampiric Embrace (Shadow: elke fight zetten, talent).

**Rogue (4):** Gouge (vijand even stil, bv. om te bandagen of weg te lopen), Sprint (wegrennen), Kidney Shot (finisher
die stunt), Blind (tweede vijand / ontsnappen).

**Shaman (5):** Stoneclaw Totem (te veel vijanden: trekt ze naar het totem), Purge (buff van een vijand weghalen),
Tremor Totem (fear-vijanden), Magma Totem (meerdere vijanden, past in de rij voor "3 of meer"), Grounding Totem
(vijand die cast).

**Warlock (3):** Shadow Ward (vijand die shadow cast), Howl of Terror (te veel vijanden, noodknop), Death Coil
(noodknop: fear + heal).

## d — twijfel (47)

**Warrior (2):** Disarm (alleen tegen sterke melee), Challenging Shout (tank, groep).
**Druid (6):** Nature's Grasp, Hibernate (CC op beast/dragonkin, groep), Dash (weglopen als kat), Challenging Roar
(beer, groep), Cower (kat, groep), Dire Bear Form (vervangt Bear Form: staat de beer-knop dan nog goed? nameten).
**Hunter (6):** Distracting Shot (groep), Scare Beast, Scorpid Sting, Viper Sting, Frost Trap (kiten/meer vijanden),
Flare (PvP / stealth).
**Mage (3):** Cold Snap (talent: tweede Ice Block e.d.), Mana Shield (genoeg mana, weinig health), Frostfire Bolt (40).
**Paladin (8):** Seal of the Crusader, Seal of Justice, Seal of Light, Seal of Wisdom (andere seals: richting/groep),
Turn Undead, Divine Intervention, Blessing of Sacrifice (groep), Holy Wrath (veel undead/demons).
**Priest (4):** Fear Ward, Shackle Undead, Mana Burn (PvP), Mind Control.
**Rogue (3):** Expose Armor (groep), Feint (groep), Distract.
**Shaman (6):** Poison Cleansing Totem, Disease Cleansing Totem (groep), Windwall Totem, Totemic Call, Call of the
Ancestors, Call of the Spirits (totembalk-knoppen: zitten die al in het panel via Call of the Elements? nameten).
**Warlock (9):** Curse of Weakness, Curse of Recklessness, Curse of the Elements, Curse of Tongues (welke vloek: richting
en groep), Drain Mana, Banish, Subjugate Demon, Inferno, Bane of Doom.

## b — aan laten staan (24), kort

Druid: Moonkin Form. Hunter: Aspect of the Wild. Mage: Dampen Magic, Amplify Magic. (Mage Armor zit al in het paneel.)
Paladin: Shadow/Frost/Fire Resistance Aura. Priest: Divine Spirit, Shadow Protection, Prayer of Spirit. Rogue: Crippling,
Mind-numbing, Instant, Deadly en Wound Poison. Shaman: Frostbrand Weapon (Flametongue Weapon zit al in het paneel),
Strength of Earth Totem, Mana Spring Totem, Flametongue Totem, Windfury Totem, Grace of Air Totem, Frost/Fire/Nature
Resistance Totem.

## c — geen gevechtsknop (93), kort

Reizen/teleport/portal, rez buiten een gevecht (Revive, Redemption, Resurrection, Ancestral Spirit), tracking (alle
Track-spells, Sense Demons), maken (Conjure *, Create *), pets en demonen oproepen buiten een gevecht, Ghost Wolf,
Aquatic/Travel Form, Eagle Eye, Eyes of the Beast, Far Sight, Mind Vision, Eye of Kilrogg, Levitate, Slow Fall, Water
Breathing/Walking, Unending Breath, Pick Lock/Pocket, Disarm Trap, Blinding Powder, Mind Soothe, Soothe Animal,
Greater Blessings (raid-voorbereiding), Summon Warhorse, Totemic Recall, Sentry Totem, Ritual of Summoning, Ritual of
Doom, en alle 17 ras-regels (Find Treasure, Perception, Cultivation, Read Leyline, Walk on Air, Skysight, Comprehend
Scroll).
