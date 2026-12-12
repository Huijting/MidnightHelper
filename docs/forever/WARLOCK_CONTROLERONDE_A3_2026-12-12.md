# Warlock-controleronde Forever, ronde A, stuk 3 (12 dec 2026)

Onderwerp: wapen-advies, race-tips, richting, stats en volgend talent voor de Warlock.
Alleen gelezen en gemeten. Er is niets aan de code veranderd.

## Bronnen

- **Forever DB2, build 1.60.1.71346.** Gemeten op 12 dec 2026 via `tools/gamedata.py` (de voordeur).
  - Tabellen: SpellName, Spell (beschrijving), SpellEffect, SpellClassOptions en SpellLevels.
  - Talenten: TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNode, TraitEdge, TraitCond en TraitNodeGroupXTraitNode.
  - Items: ItemSparse, ItemXItemEffect, ItemEffect en SpellItemEnchantment.
  - Wowhead-tooltip-JSON van de items, opgehaald via `gamedata item`.
- **Blizzard, "World of Warcraft: Forever Class Deep Dives — Rogue and Warlock", 7 okt 2026.**
  - Link: worldofwarcraft.blizzard.com/en-us/news/24310968.
  - Ook op Wowhead News, 7 okt 2026.
- **Wowhead (Serenal), "Consumables for Raiding Overview Guide - Forever"**, bijgewerkt 9 dec 2026.
- **Wowhead (Zephan), "Best Enchants & Consumables for Affliction Warlocks in WoW: Forever"**, bijgewerkt 5 dec 2026.
- **MMONerds, "WoW Forever Warlock Guide"**, 23 okt 2026 (bijgewerkt 26 okt).
- Let op: de vier webbronnen heb ik gezien via de zoekresultaten van Exa (stukjes tekst). Ik heb de volledige pagina's niet geopend.
- Het Mage-voorbeeld (MAGE_CONTROLERONDE_A3) heb ik NIET gelezen. Mijn regels verbieden lezen onder `docs/`.

Telling: FOUT 0, TWIJFEL 3

## 1. TWIJFEL: Gnome-tip over Eureka en DoTs

- **Waar:** `Locales/enUS.lua:5545`.
- **Oude tekst:**
  `FRACE_GNO_C_WLK = "Your damage over time (DoT) spells get nothing from <S:EUREKA>. <S:689>, <S:1120> and <S:1316697> do."`
- **Waarom:**
  - GEMETEN (DB2 71346): Eureka 1259821 heeft drie effecten.
    - Effect 0: kosten -10% (misc 14).
    - Effect 1: +10% (misc 0).
    - Effect 2: +10% (misc 22).
  - GEMETEN: effect 2 raakt precies de class-masks van Drain Life (689), Drain Soul (1120) en Wrack (1316697).
  - GEMETEN: Corruption (172), Bane of Agony (980) en Siphon Life (18265) vallen in geen enkel effect. Dat deel van de tekst klopt met de data.
  - GEMETEN: Immolate (348, mask 4) zit wel in effect 0 (kosten) en effect 1. Immolate is half direct, half DoT. Een speler die Immolate een DoT noemt, leest "krijgt niets". Volgens de data krijgt het wel iets.
  - AFGELEID: misc 0 = directe schade en misc 22 = schade per tik. Dat weet ik uit de bekende indeling van spell-modifiers, niet uit een tabel.
    Dan krijgt de eerste klap van Immolate +10%, maar de tikken niet.
  - GEMETEN: de beschrijving van 1259821 zegt "Your non-periodic damaging abilities ...". De beschrijving zegt dus "geen tikken". De data zegt dat de drie gekanaliseerde spells wel +10% per tik krijgen.
    MH volgt de data. Dat kan goed zijn, maar het is niet in het spel gemeten.
- **Voorstel:**
  - Eerst een test in het spel, als Gnome Warlock bij een oefenpop.
  - Kijk naar de tikken van Drain Life met en zonder Eureka.
  - Doe hetzelfde met de tikken van Corruption.
  - Verwachting volgens de data: Drain Life +10% per tik, Corruption gelijk.
  - Daarna eventueel een halve zin over Immolate toevoegen, bijvoorbeeld "<S:348> only on its first hit".
    Dat voorstel is AFGELEID en moet dan ook getest worden.

## 2. TWIJFEL (gat, geen foute tekst): geen talent-volgorde voor Demonology

- **Waar:**
  - `Modules/ForeverTalentNext.lua:453-504`: alleen `[1]` (Affliction) en `[3]` (Destruction).
  - `Modules/ForeverTalentNext.lua:676-677` en `689-691`: `Order()`.
- **Oude code:**
  - `local byClass = ORDERS[cls]`
  - `return byClass and band and byClass[band], band, src, cls`
  - Daarna: `st.why = "no talent order for this class and tree yet"`.
- **Waarom:**
  - GEMETEN (code gelezen): er is geen `ORDERS.WARLOCK[2]`.
  - AFGELEID: in Richting kan een speler `FDIR_WARLOCK_2` kiezen ("Your demon gets stronger ..."). Dan krijgt hij geen volgend-talent-advies.
  - Niet nagekeken: wat de speler dan precies op het scherm ziet.
  - Zonder gekozen richting valt de code terug op `DEFAULT WARLOCK = 1`. Dat werkt wel.
- **Voorstel:**
  - Keuze voor Rob/Sparring:
    - (a) een Demonology-volgorde laten onderzoeken (eerst ronde A/B, met een gedateerde gids);
    - (b) bewust zo laten, en zorgen dat de speler een eerlijke regel ziet ("nog geen volgorde voor deze richting").
  - Eerst nakijken wat de speler nu ziet.

## 3. TWIJFEL (klein, alleen commentaar): boomnummers bij Wand Specialization

- **Waar:** `Modules/ForeverWeapons.lua:355`.
- **Oude tekst:**
  `-- 6366 = 28, 2362 = 36; trees 1112/1114/1116: Wand Specialization 2 ranks 13/25%, the Warlock tree has none); Wowhead`
- **Waarom:**
  - GEMETEN (DB2 71346): alle 50 spells met "Wand" in de naam gezocht. Alleen 6057 en 14524 (allebei "Wand Specialization") hebben een TraitDefinition.
  - GEMETEN: de nodes zijn:
    - 103892 in boom 1058 (6057);
    - 105815 in boom 1112 (6057);
    - 105850 in boom 1114 (14524).
  - GEMETEN: boom 1116 is de Warlock-boom (`TREE`, ForeverTalentNext.lua:31) en heeft er geen.
  - AFGELEID: het commentaar noemt 1116 in het rijtje bomen met Wand Specialization. Daarna zegt het "the Warlock tree has none". Dat spreekt zichzelf tegen.
  - De conclusie klopt wel. Spelers zien dit niet.
- **Voorstel:**
  - Commentaar aanpassen naar: "Wand Specialization: 6057 in trees 1058 and 1112, 14524 in tree 1114; Warlock tree 1116 has none (DB2 71346)".
  - De "13/25%" heb ik niet nagemeten.

## Klopt

- **Alle `<S:id>`-tags** in de Warlock-teksten en de 46 spell-ids in de code: de namen kloppen met SpellName. GEMETEN (71346).
- **FWADV_WLK_5** (`enUS.lua:5590`), "A Warlock has no wand talent":
  - GEMETEN: geen wand-talent in boom 1116.
  - Positieve controle in dezelfde zoekrondes: de wand-talenten in 1058, 1112 en 1114 werden wel gevonden.
  - "free finisher" (een wand kost geen mana): AFGELEID.
- **FWADV_WLK_7** (`enUS.lua:5591`):
  - **"(level 28)" en "(level 36)":**
    - GEMETEN: SpellLevels BaseLevel 6366 = 28 en 2362 = 36.
    - GEMETEN: Wowhead 5 dec 2026: "Spellstone | 36 ... the level is when you learn to conjure them".
  - **"on your weapon, not in your off-hand":**
    - GEMETEN: de tooltips van items 1254 (Lesser Firestone) en 5522 (Spellstone) zeggen "Imbues your weapon".
    - GEMETEN: enchants 1803 en 8059.
    - GEMETEN: Blizzard 7 okt 2026: "Firestone and Spellstone now apply Weapon Imbues".
    - GEMETEN: MMONerds 23 okt 2026: "instead of an item you equip in the off hand".
  - **"a Wizard Oil works on top":**
    - GEMETEN: Blizzard 7 okt 2026: "can be stacked with other temporary enchantments like Wizard Oil".
    - GEMETEN: Wowhead 9 dec 2026: "the Warlock Spellstone is its own imbue ... it stacks with Wizard Oil".
    - GEMETEN: Wowhead 5 dec 2026: "Your Spellstone stacks with a wizard oil. Use both."
    - GEMETEN: item 20750 is Wizard Oil (use-spell 25121, enchant 2627).
    - Mijn eerdere twijfel (stapelen is serverkant) is hiermee weg.
  - **Life Tap 1454 geeft meer mana met Spirit, niet met spell damage:**
    - GEMETEN: de DB2-formule `($m1+$SPI*1)*(1+$18182m1/100)` heeft geen spell-damage-term.
    - GEMETEN: Blizzard 7 okt 2026: "Life Tap now scales with Spirit".
- **FRACE_ORC_C_CMD_WLK** (`enUS.lua:5550`): Command 20575 geeft pets 5% meer schade. GEMETEN (effect 0, base 5, en de beschrijving).
- **Talent-volgordes Affliction en Destruction** (`ForeverTalentNext.lua:453-504`):
  - GEMETEN: elk node-, spell- en rank-getal klopt, en alles zit in boom 1116. Elke doelrank is kleiner dan of gelijk aan de maximale rank.
  - GEMETEN: de ouders (TraitEdge) komen altijd eerst:
    - 105912 voor 105909;
    - 105876 voor 105874;
    - 105880 voor 105877;
    - 105916 voor 105913.
  - GEMETEN: de poorten in TraitCond: 5/10/15/20/25/30 punten per tab.
  - AFGELEID: beide volgordes zijn haalbaar en komen uit op 51 punten.
- **Eureka** (`ForeverHowToPlay.lua:2459`): voor de Warlock is het 1259821. GEMETEN. De drie genoemde spells (689, 1120 en 1316697) zitten echt in het effect voor schade per tik. GEMETEN.
- **FDIR_WARLOCK_1/2/3** (`enUS.lua:5445-5447`) passen bij Affliction, Demonology en Destruction. AFGELEID.
- **ForeverMainStats** (`:139-150`):
  - Alle drie de richtingen: spell damage eerst, dan Intellect en Spirit, en Stamina alleen bij een gelijkspel.
  - Dat past bij Life Tap/Spirit (GEMETEN).
  - Scholen: [1] en [2] SHADOW, [3] SHADOW+FIRE. AFGELEID uit de spells in de bomen. Niet gemeten in SpellMisc.
- **ForeverDirection** (`:279-280`): drie keer `FDIRB_W_CASTER` voor de Warlock. AFGELEID, dat past (stof, caster).

## Niet nagekeken

- FWADV_CAST_1..4, _6 en CAST_NEWTYPE. Die worden gedeeld met Mage en Priest.
- FRACE_GNO_2 (8 seconden, 2 minuten), FRACE_HUM_C_SPIRIT, FRACE_UND_C_CAST en FRACE_ORC_C_CURSE.
- "Stamina gives you and your demon more health" (`enUS.lua:5591`):
  - Blizzard 7 okt 2026 zegt alleen "Pets now scale from their summoner's stats" (GEMETEN).
  - Dat het specifiek om Stamina gaat, staat alleen in het code-commentaar (dev notes 3 nov). Die bron heb ik zelf niet gezien.
- De volgorde "spell damage, Intellect and Spirit come first". Dat is advies, geen meetbaar feit.
- De gidsen achter de talent-volgordes (Mobalytics/Crix 21 nov, wofwforever 9 nov). Niet opnieuw geopend.
- Het getal per punt van de talenten (TraitDefinitionEffectPoints → CurvePoint).
- Of Wrack (1316697) gekanaliseerd is.
- Wat effect-type 360 precies is.
- De "13/25%" van Wand Specialization.
- Boom 1058: welke klasse dat is.
- Het Mage-voorbeeld (verbod op `docs/` lezen).
