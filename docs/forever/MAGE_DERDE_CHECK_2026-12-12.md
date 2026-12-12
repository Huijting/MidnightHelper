# Mage, derde check (WoW Forever, level 1-60), 12 dec 2026

Wat is dit: de derde check op 8 punten die maar één van de twee eerdere helpers zag.
Ik heb niets aan de code veranderd. Ik schrijf alleen dit bestand.

## Bronnen

- **Forever-DB2**, build 1.60.1.71346. Dat zijn de wago.tools-CSV's in
  `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\1.60.1.71346\`, gelezen op 12 dec 2026.
  Tabellen: TraitNode, TraitEdge, TraitCond, TraitNodeEntry, SpellMisc, SpellCastTimes, ItemSparse, ItemXItemEffect,
  ItemEffect, SpellEquippedItems, ItemSubClass en SpellName.
- **Wowhead forever-tooltip** van Cold Snap 12472, gelezen op 12 dec 2026.
- **Code**, gelezen op 12 dec 2026: `Modules/ForeverBlock_Mage.lua`, `Modules/ForeverMacros.lua`,
  `Modules/ForeverBlock.lua` (r.40-42, 46-68, 150-185), `Modules/ForeverBuffs.lua` (r.40, 126-132, 205-219, 801-839),
  `Modules/ForeverHowToPlay.lua` (r.3080-3093, 4071-4112) en `Locales/enUS.lua` (r.5587, 6042, 6044, 6050).
- **Niet gelezen:** alles onder `docs/`, dus ook de MAGE_CONTROLERONDE-rapporten. Dat was de opdracht.

Hoe je de woorden leest:
- **GEMETEN**: ik heb het zelf in een bron hierboven gezien.
- **AFGELEID**: ik heb het beredeneerd uit wat ik zag.
- **Talent-level**: talentpunten komen vanaf level 10, één per level. "N punten nodig" betekent dus level N+10.
  Dat is AFGELEID.

---

## Punt 1: Conjure Water/Food, "2, plus 2 per level, up to 20" (ForeverHowToPlay r.182)

**Oordeel: ONBESLIST. Niet nagekeken.**

Ik had geen tijd meer voor deze meting. Ik heb het volgende NIET zelf gemeten:
- de staptelling (stap 2,25 bij Sweet Roll 10145);
- dat de level-60-rang Conjure Water 10140 meteen 10 maakt;
- dat 10140 ontbreekt in ForeverTrainerData;
- dat spell 442543 op de water-tooltips staat.

Dit zijn dus nog beweringen van de eerdere helper.

**Voorstel:** nog geen tekst. Meet eerst SpellEffect (EffectBasePoints, EffectBonusCoefficient, scaling) voor 10140,
10145 en 442543, en grep ForeverTrainerData op 10140. Pas dan een tekst kiezen. Tot die tijd liever geen harde
getallen in r.182 zetten.

---

## Punt 2: Arcane Power-macro gebruikt Arcane Blast (ForeverMacros r.758-759)

**Oordeel: BEVESTIGD.**

**Waarom:**
- GEMETEN (Forever-DB2, 12 dec):
  - Arcane Power (node 105798) heeft maar één inkomende edge: 124786, van Presence of Mind (105801), Type 2.
  - Arcane Blast (105806) is geen voorwaarde voor Arcane Power. AB is alleen de ouder van Arcane Wrath (edge 136763).
  - Arcane Power vraagt 30 punten in telgroep 11582. Presence of Mind vraagt 20 punten in telgroep 12731.
- AFGELEID: tel je in groep 11582 alle MaxRanks op zonder AB, AW en AP, dan kom je op 42 punten. Dat is meer dan 30.
  Een speler kan dus Arcane Power hebben zonder Arcane Blast.
- AFGELEID: dan toont `#showtooltip {400574}` het icoon van een spell die hij niet kent. De laatste regel
  `/cast [nochanneling] {400574}` doet dan niets.
  `FillTpl` (r.575) vult de naam ook in voor een spell die je niet kent.

**Voorstel (code, ForeverMacros r.758-759).** Geef de rij een `tplFn`. `ClassRow.build` (r.608-634) gebruikt die al.
`KnownSpell` staat op r.121 in hetzelfde bestand.

```lua
tplFn = function()
	if KnownSpell(400574) then
		return "#showtooltip {400574}\n/use 13\n/use 14\n/cast {12042}\n/cast [nochanneling] {400574}"
	end
	return "#showtooltip {12042}\n/use 13\n/use 14\n/cast {12042}"
end,
```

**Tekst (enUS r.6042):**
`FMAC_S_MAGE_ARCANEPOWER = "Burst: both trinkets and Arcane Power, then Arcane Blast if you have it; it never cuts off a channel."`

Na deze wijziging: `check_drift` draaien.

---

## Punt 3: Arcane Wrath-macro met `/stopcasting` (ForeverMacros r.762-763)

**Oordeel: BEVESTIGD.**

**Waarom:**
- GEMETEN (SpellMisc en SpellCastTimes, Forever-DB2, 12 dec):
  - Arcane Wrath 1326079 heeft cast-tijd-index 22, dat is 3500 ms.
  - Presence of Mind 12043 is instant (index 1, 0 ms).
- AFGELEID: druk je een tweede keer terwijl Arcane Wrath nog cast (zonder Presence of Mind), dan breekt `/stopcasting`
  je eigen cast af en begint hij opnieuw. Wie de toets vaker indrukt, maakt Arcane Wrath dus nooit af.
- Nergens in FMAC_S_MAGE_ARCANEWRATH staat dat de macro je cast afbreekt.

**Voorstel (code, r.763).** Haal `/stopcasting` weg:

```
tpl = "#showtooltip {1326079}\n/use [mod:shift] 13\n/use [mod:shift] 14\n/cast [mod:shift] {12042}\n/cast {12043}\n/cast {1326079}" },
```

De tekst FMAC_S_MAGE_ARCANEWRATH (r.6044) kan blijven zoals hij is.

---

## Punt 4: Ice Barrier-macro, Shift = Cold Snap (r.776-777, FMAC_S_MAGE_ICEBARRIER)

**Oordeel: VERWORPEN.** Macro en tekst kloppen.

**Waarom:**
- GEMETEN (Forever-DB2, 12 dec):
  - Ice Barrier (node 105762) heeft maar één inkomende edge: 124783, van Cold Snap (105766), Type 2.
    Wie Ice Barrier heeft, heeft dus Cold Snap.
  - Ice Barrier 11426 en Cold Snap 12472 zijn allebei instant en Frost (SchoolMask 16).
- GEMETEN (Wowhead forever-tooltip Cold Snap, 12 dec): "Finishes the remaining cooldown on all your other Frost spells."
- AFGELEID: Cold Snap maakt Ice Barrier dus weer klaar. "hold Shift to Cold Snap first, so it is ready again" klopt.

**Voorstel:** niets veranderen.

---

## Punt 5: keys12 heeft geen armor, Arcane Intellect en Arcane Brilliance

**Oordeel: ONBESLIST.** Voor de armor is het VERWORPEN. Voor Arcane Intellect en Arcane Brilliance heb ik het niet
nagekeken.

**Waarom:**
- GEMETEN (code, ForeverBlock.lua r.156-182): kies je 12x4, dan zet de motor elke spell die in `keys` staat maar niet
  in `keys12` op **blok D**. Die gaan EERST, nog vóór de eigen `toBlockD` van de class. Het commentaar zegt:
  "so it is never lost", en "then the armor buffs were the ones left off" (het oude probleem dat hiermee opgelost is).
- GEMETEN (code, r.46-68): `KeyNames` loopt recursief door tabellen.
  - SHIFT-Z = `{ "Ice Armor", "Frost Armor" }` is een gewone lijst. AFGELEID: Ice Armor en Frost Armor gaan dus naar
    blok D. De speler raakt ze niet kwijt.
- NIET NAGEKEKEN: SHIFT-X is `{ pair = { cond = ..., first = "Arcane Brilliance", second = "Arcane Intellect" } }`.
  `add()` gebruikt `ipairs`, en dat ziet de velden `first` en `second` niet. Of de veldenlus vanaf r.68 een `pair`
  apart behandelt, heb ik niet gelezen.
  - Doet hij dat niet, dan gaan Arcane Intellect en Arcane Brilliance in 12x4 NIET naar blok D. Dat is AFGELEID en
    niet gecontroleerd.
- GEMETEN (code, ForeverHowToPlay r.4088-4095): de "Keep on"-regel valt terug op blok D als de spell geen toets heeft
  (via `FOREVER_SPELL_IDS` en `KnownAny`). Dat gaat alleen over de tekst, niet over de knoppen.
- NIET NAGEKEKEN: hoeveel plekken blok D heeft. Het commentaar noemt "~14 for 12 places" bij een Mage op level 60.

**Voorstel:**
- Lees ForeverBlock.lua r.68-90 (de veldenlus van `KeyNames`) en kijk of `pair.first` en `pair.second` erin komen.
- Zo niet, voeg dan in die lus toe: bij `field == "pair"` → `add(def.pair.first)` en `add(def.pair.second)`.
  Dat is AFGELEID; lees eerst de lus.
- Daarna een in-game test: Mage 60, `/mh block style 12x4`, en kijk of blok D Arcane Intellect en een armor heeft.

---

## Punt 6: ForeverBlock_Mage r.115, "after Arcane Blast"

**Oordeel: VERWORPEN.** De tekst klopt.

**Waarom:**
- GEMETEN (Forever-DB2, 12 dec): Arcane Wrath (113627) heeft maar één inkomende edge: 136763, van Arcane Blast (105806),
  Type 2. AFGELEID: je kunt Arcane Wrath alleen kopen na Arcane Blast.
- "or Presence of Mind" gaat over instant casten, niet over een voorwaarde. Dat leest een beetje dubbelzinnig.

**Voorstel (mag, hoeft niet).** Om de dubbelzinnigheid weg te nemen:

`["CTRL-4"] = { base = "Arcane Wrath", why = "Arcane talent hit (needs Arcane Blast); instant with Presence of Mind" },`

Staat `why` ook in een locale-key, pas die dan mee aan en draai `check_drift`. Dat heb ik niet nagekeken.

---

## Punt 7: FWADV_MAG_7, "Most need a staff, a few a dagger" (enUS r.5587)

**Oordeel: BEVESTIGD.** De tekst is onvolledig. Er is ook een scroll voor een zwaard.

**Waarom.** Gemeten via ItemSparse → ItemXItemEffect → ItemEffect → SpellEquippedItems (Forever-DB2, 12 dec).
Er zijn 16 items met "Scroll of Imbue" in de naam.

| Wapen | Aantal | Scrolls |
|---|---|---|
| Staff (mask 1024, bit 10) | 12 | Lesser Flame 274947, Frost 277485, Striking 277486, Baleflame 277487, Accuracy 277494, Quickening 277495, Balefrost 277496, Flame 277497, Greater Flame 277500, Greater Frost 277501, Precision 277502, Spellbreak 277503 |
| Dagger (mask 32768, bit 15) | 3 | Chillknife 275067, Iceknife 277488, Manablade 277498 |
| Sword (mask 128, bit 7) | 1 | Spark 277489 (reqlvl 16) |

- Alle 15 spell-rijen hebben EquippedItemClass 2 (Weapon). Dat is GEMETEN.
- Bit 7 = Sword is GEMETEN via ItemSubClass, in de imbue-run eerder vandaag.
- Bit 10 = Staff en bit 15 = Dagger zijn AFGELEID uit de standaard-indeling van wapens. Een tweede grep op ItemSubClass
  gaf vandaag niets: ik ken de kolomvolgorde niet, dus dat bewijst niets. De namen passen wel: "-knife" en "Manablade"
  zijn de dolk-scrolls.
- Vreemd: Spellbreak 277503 wijst naar dezelfde spell als Lesser Flame (1295720). Dat is GEMETEN in ItemEffect.
  Of dat in het spel ook zo werkt, weet ik niet.
- Een paar andere scrolls uit hetzelfde ID-blok hebben geen rij in SpellEquippedItems. Dat zijn Scroll of the Saber
  (spell 1302293) en Scroll of Greater Cryoblast (spell 1302309). Het zijn dus geen wapen-imbues. Dat is GEMETEN: de
  regex dekte 1302200-1302319 en vond voor die spells niets.
- NIET NAGEKEKEN:
  - of alle 16 scrolls in Forever echt te krijgen zijn;
  - of de duur "1 hour" klopt.

**Voorstel (enUS r.5587):**

`FWADV_MAG_7 = "**Mage scrolls:** a scroll that imbues a weapon (like <I:274947|Scroll of Imbue Lesser Flame>, level 5) gives it a bonus for 1 hour. Most need a staff, a few a dagger, and one (<I:277489|Scroll of Imbue Spark>) a sword. So for a Mage a staff has one extra plus."`

Daarna `check_drift` draaien en de 6 packs bijwerken. Bij de/fr/es/pt/it gaat de itemnaam volgens de clientnaam-regel.

---

## Punt 8: KEEP_ALWAYS.MAGE mist Mage Armor (ForeverHowToPlay r.3093)

**Oordeel: BEVESTIGD.** Dat was al zo.

**Waarom:**
- GEMETEN (code):
  - ForeverBuffs r.40: `{ choice = { "Ice Armor", "Frost Armor", "Mage Armor" }, key = "mageArmor" }`.
  - r.126-132: de laatst gecaste keuze staat in `ns.db.foreverBuffLast`. Op r.839 schrijft de code
    `Last()[c.key] = c.name`.
  - HowToPlay r.4085-4087 neemt de EERSTE naam uit de groep die `K(n)` vindt.
- AFGELEID: een Arcane-mage die Mage Armor gebruikt, krijgt nu bij "Keep on" Ice Armor of Frost Armor te zien.
- Mage Armor alleen aan de lijst toevoegen is NIET genoeg. Dan blijft Ice Armor winnen, want die staat eerder.

**Voorstel (code, AFGELEID, niet getest):**

1. r.3093:
```lua
MAGE = { { "Ice Armor", "Frost Armor", "Mage Armor", last = "mageArmor" }, { "Arcane Intellect", "Arcane Brilliance" }, { "Ice Barrier" } } }
```
   `ipairs(grp)` slaat het veld `last` over, net als `word` en `notBand`.

2. Zet in de lus, direct na r.4084 (na het `grp.word`-blok), dit stuk:
```lua
			-- Mage armor (12 Dec 2026): the armor you cast last (ForeverBuffs' choice key) comes first
			local order = grp
			local lastName = use and grp.last and ns.db and ns.db.foreverBuffLast and ns.db.foreverBuffLast[grp.last]
			if lastName then
				order = { lastName }
				for _, n in ipairs(grp) do
					if n ~= lastName then
						order[#order + 1] = n
					end
				end
			end
```

3. Vervang in r.4085 en r.4089 `use and grp or {}` door `use and order or {}`.

Wat het doet:
- Nog geen armor gecast? Dan blijft de volgorde Ice, Frost, Mage. Dat is dezelfde volgorde als ForeverBuffs ("first").
- Is de laatste armor niet meer bekend? Dan vindt `K` en `KnownAny` hem niet, en valt hij door naar de volgende.

Niet nagekeken: of `ns.FOREVER_SPELL_IDS["Mage Armor"]` bestaat. Dat is nodig voor de blok-D-terugval op r.4090.
Daarna in-game testen met een Mage die Mage Armor gebruikt.

---

## Bijzaken

- **Race op de voordeur:** een andere helper met hetzelfde sessie-id gebruikte tegelijk `_probe.py`. Jobs werden over
  en weer opgegeten. Daarom heb ik de meeste metingen met Grep direct op de gecachte CSV's gedaan.
- **Mogelijke fout in `gamedata.py`:** het filter `SpellID=` op SpellMisc gaf 0 rijen. Grep op dezelfde CSV vond ze
  wel (met `\r?$`). Vermoeden (AFGELEID): een `\r` in de laatste kolom breekt de vergelijking.
