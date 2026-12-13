# Druid Forever: derde (beslissende) check, deel 1 (13 dec 2026)

Helper: mh-research (Opus), alleen lezen. Er is geen code veranderd.

**Bronnen**
- **DB2 Forever**: `tools/gamedata.py` via de voordeur, build **1.60.1.71346**, gemeten op 13 dec 2026. Tabellen: Spell,
  SpellName, SpellEffect, SpellLevels, SpellShapeshift, SpellReagents, ItemSparse.
- **DB2 classic era**: build **1.15.9.71313** (`--build`), gemeten op 13 dec 2026. Alleen ter vergelijking.
- **MH-code**, gelezen op 13 dec 2026: `Modules/ForeverBlock_Druid.lua`, `Modules/ForeverMacros.lua`,
  `Modules/ForeverSpellIds.lua`, `Modules/ForeverHowToPlay.lua`, `Modules/ForeverClassVendorData.lua` en `Locales/enUS.lua`.
- **Onafhankelijk.** De rapporten A2 en B2 heb ik NIET gelezen. Mijn regels verbieden lezen onder `docs/`. Eén grep op
  "Swipe" liet toevallig één regel uit `docs/forever/DRUID_CONTROLERONDE_A2_2026-12-12.md:29` zien. Daar stond alleen de
  oude tekst, geen besluit. Dat bestand heb ik niet geopend.
- **Labels.** GEMETEN = gezien in een bron hierboven, met build en datum. AFGELEID = mijn redenering.

---

## Punt 1: Swipe "hits all enemies in front of the bear"

- **Waar:** `Modules/ForeverBlock_Druid.lua:89` (keys12, toets 4, `why`).
- **Oud:** `"Swipe hits all enemies in front of the bear; Rip finishes as cat; Insect Swarm as caster"`
- **Besluit: FOUT.**
- **Waarom:**
  - GEMETEN (DB2 Forever 71346, SpellEffect): de bear-Swipe-ranks 779, 780, 769, 9754 en 9908 hebben allemaal
    `EffectChainTargets = 3` (Effect 2, ImplicitTarget_0 6).
  - GEMETEN (DB2 Forever 71346, Spell.Description 779 en 9908): "Swipe $x1 nearby enemies, inflicting $s1 damage."
    `$x1` is het aantal chain targets, dus 3. Classic era 71313 heeft dezelfde tekst (GEMETEN).
  - GEMETEN: de cat-versie 411128 (SpellName "Swipe", subtext "Cat") heeft `EffectChainTargets = 1000`. Die zit niet
    onder bear op toets 4. Als kat staat daar Rip.
  - AFGELEID: "all enemies" is fout, want het maximum is 3. "In front" heb ik niet gemeten: de tooltip zegt "nearby".
    De nieuwe tekst laat dat daarom weg.
  - Er staat nergens anders in `Modules/` of `Locales/` "front of the bear" (grep, 13 dec). Rest van de MH-tekst
    klopt al: `ForeverHowToPlay.lua` r.2837-2840 zegt "up to 3" (GEMETEN, eigen tekst).
- **Nieuwe tekst (en):**
  `why = "Swipe hits up to 3 nearby enemies as bear; Rip finishes as cat; Insect Swarm as caster"`

## Punt 2: Travel-macro "Press again to leave the form"

- **Waar:** `Locales/enUS.lua:6155` `FMAC_C_DRUID_TRAVEL`. Macro: `Modules/ForeverMacros.lua:544-545`,
  `/cast [swimming] {1066}; [outdoors] {783}; {768}`.
- **Oud:** `"Aquatic Form in water, Travel Form outdoors, Cat Form indoors. Press again to leave the form."`
- **Besluit: KLOPT.**
- **Waarom:**
  - GEMETEN (DB2 Forever 71346): 783 Travel Form, beschrijving "...Only useable outdoors."; SpellLevels 783 = 30. Dat
    past bij `level = 30` in de macro.
  - AFGELEID: `/cast <vorm>` zonder `!` haalt je uit de vorm als je daar al in zit. De macro gebruikt geen `!`. Op
    dezelfde plek kiest de macro dezelfde vorm, dus een tweede druk = uit de vorm.
  - AFGELEID, randgeval: ben je intussen verplaatst (het water in, of van binnen naar buiten), dan kiest de macro een
    andere vorm. Dan wissel je van vorm in plaats van eruit te gaan.
  - Bijzaak, GEMETEN: 783 heeft `ShapeshiftExclude_0 = 1073741824` (Moonkin). Wat dat in het spel doet als je in
    Moonkin Form drukt, heb ik niet getest. De tekst zegt daar niets over, dus geen fout.
- **Optioneel scherper (en):** `"Aquatic Form in water, Travel Form outdoors, Cat Form indoors. Press again in the same place to leave the form."`

## Punt 3: Swiftmend "eats your HoT"

### 3a. Block-tekst
- **Waar:** `Modules/ForeverBlock_Druid.lua:109` (keys12, Shift-4, `why`).
- **Oud:** `"Swiftmend eats your HoT for an instant heal (the cat's Ferocious Bite is on X)"`
- **Besluit: FOUT.**
- **Waarom:**
  - GEMETEN (DB2 Forever 71346, Spell.Description 18562): "Instantly heals a target with your active Rejuvenation or
    Regrowth effect for an amount equal to the full duration of the periodic effect." Er staat geen "consumes".
  - GEMETEN (DB2 classic era 71313, Spell.Description 18562): de tekst heeft twee takken.
    `$?s436895[Instantly heals a target with an active Rejuvenation or Regrowth effect for][Consumes a Rejuvenation or Regrowth effect on a friendly target to instantly heal them]`.
    436895 = "S03 - Tuning and Overrides Passive - Druid" (GEMETEN, SpellName classic era). Dus: met de SoD-tuning
    zegt de tekst "heals a target with", zonder die tuning "Consumes".
  - AFGELEID: Forever gebruikt de woorden zonder "consumes". Swiftmend eet de HoT in Forever dus waarschijnlijk niet op.
  - Niet meetbaar: SpellEffect 18562 heeft alleen Effect 10 (HEAL). Of de HoT verdwijnt, staat niet in de DB2.
    Daarom is de nieuwe tekst ook veilig als het toch wél opeet.
- **Nieuwe tekst (en):**
  `why = "Swiftmend: an instant heal on someone who has your Rejuvenation or Regrowth (the cat's Ferocious Bite is on X)"`

### 3b. Macro-tekst
- **Waar:** `Locales/enUS.lua:6092` `FMAC_S_DRUID_SWIFTMEND`.
- **Oud:** `"Swiftmend on mouseover, else target, else you; it needs your Rejuvenation or Regrowth on them."`
- **Besluit: KLOPT.** GEMETEN: dezelfde Forever-beschrijving van 18562 ("your active Rejuvenation or Regrowth").

### 3c. HowToPlay "The new one replaces the old one"
- **Waar:** `Modules/ForeverHowToPlay.lua:571-572`.
- **Oud:** `"- Casting a HoT on someone who still has it. The new one replaces the old one."`
- **Besluit: KLOPT.**
- **Waarom:** AFGELEID. Dezelfde HoT van dezelfde caster stapelt niet. Een nieuwe cast vervangt de oude. Dat heb ik
  niet in de DB2 gemeten (SpellAuraOptions niet opgevraagd). Randgeval, AFGELEID: een lagere rank over een hogere rank
  kan worden geweigerd. Voor een tip "verspil geen mana" maakt dat niet uit.

## Punt 4: Moonkin Heal "the next press goes back into Moonkin Form"

- **Waar:** `Locales/enUS.lua:6086` `FMAC_S_DRUID_MOONKINHEAL`. Macro: `Modules/ForeverMacros.lua:872-873`,
  `/cancelform` + `/castsequence [@player] reset=10 {8936}, {24858}`.
- **Oud:** `"Leaves Moonkin Form and casts Regrowth on you; the next press goes back into Moonkin Form."`
- **Besluit: FOUT.**
- **Waarom:**
  - GEMETEN (MH-code): de macro heeft `reset=10`.
  - AFGELEID: druk je niet binnen 10 seconden opnieuw, dan begint de reeks weer bij Regrowth. "The next press" klopt
    dan niet.
  - GEMETEN (DB2 Forever 71346): Regrowth 8936 heeft `ShapeshiftExclude_0 = 1073741824` (Moonkin). 24858 Moonkin
    Form zegt "...prevents the use of healing spells." De `/cancelform` vooraan is dus nodig. Dat deel klopt.
- **Nieuwe tekst (en):**
  `"Leaves Moonkin Form and casts Regrowth on you. Press again within 10 seconds to go back into Moonkin Form."`

## Punt 5: Wild Buffs "Ctrl = Thorns, Shift = Gift of the Wild (level 50)"

- **Waar:** `Locales/enUS.lua:6154` `FMAC_C_DRUID_WILDBUFFS`. Macro: `Modules/ForeverMacros.lua:542-543`
  (Shift = 21849, Ctrl = 467, anders 1126; `level = 1`).
- **Oud:** `"Mark of the Wild on mouseover, else target, else you; Ctrl = Thorns, Shift = Gift of the Wild (level 50)."`
- **Besluit: FOUT (onvolledig).** "Level 50" klopt. Maar er staat niet bij dat je het uit een boek leert, en dat het
  een reagent kost. Wie level 50 is, denkt dat Shift dan vanzelf werkt.
- **Waarom:**
  - GEMETEN (DB2 Forever 71346, SpellLevels): 21849 = 50, 21850 = 60, 467 Thorns = 6, 1126 = 1.
  - GEMETEN (DB2 Forever 71346, ItemSparse): 17682 "Book: Gift of the Wild", RequiredLevel 50, "Teaches Gift of the
    Wild (Rank 1)."; 17683 "Book: Gift of the Wild II", RequiredLevel 60, "Teaches Gift of the Wild (Rank 2)."
  - GEMETEN (DB2 Forever 71346, SpellReagents): 21849 kost 1x item 17021; 21850 kost 1x item 17026. 1126 heeft geen
    reagent (geen rij). ItemSparse: 17021 = "Wild Berries", 17026 = "Wild Thornroot".
  - GEMETEN (DB2 Forever 71346, Spell.Description 21849): "Gives the Gift of the Wild to all party and raid members..."
  - AFGELEID: of de trainer Gift of the Wild óók leert, staat niet in de DB2. Er bestaat een boek dat rank 1 leert, en
    MH zegt zelf al "from a book" (`ForeverHowToPlay.lua:568`, blokcommentaar `ForeverBlock_Druid.lua:73`).
  - AFGELEID: `/cast` op naam kiest je hoogste rank. Op 60 met rank 2 kost Shift dus Wild Thornroot.
  - Stijl: de mage- en priest-teksten noemen hun reagent al (`enUS.lua:6166-6168`). Deze tekst sluit daarop aan.
- **Nieuwe tekst (en):**
  `"Mark of the Wild on mouseover, else target, else you; Ctrl = Thorns, Shift = Gift of the Wild for the whole group (from a book at level 50, needs Wild Berries; rank 2 from a book at level 60 needs Wild Thornroot)."`
- **Kortere variant (en), als die te lang is:**
  `"Mark of the Wild on mouseover, else target, else you; Ctrl = Thorns, Shift = Gift of the Wild (from a book at level 50; needs Wild Berries)."`
- **Bijzaak, geen besluit:** `ForeverHowToPlay.lua:544` noemt Thorns (Shift-Z) bij de groep "10", en r.556 zegt
  "from 6". GEMETEN: Thorns 467 is level 6. Of de groep "10" "tot en met level 10" betekent, heb ik niet nagekeken.

## Punt 6: bestaan van drie ids, en vijf spells in Bear/Cat

### 6a. Bestaan de ids in Forever?
- **Waar:** `Modules/ForeverSpellIds.lua` r.155 (Elune's Light 1259799), r.403 (Shifting Power 1322605), r.483 (Walk
  on Air 1259416). Gebruikt in `ForeverBlock_Druid.lua:48/77/82/90/111`.
- **Besluit: KLOPT.**
- **Waarom (alles GEMETEN, DB2 Forever 71346, SpellName/Spell):**
  - 1322605 = "Shifting Power", "Instantly convert $c Mana into $s2 Energy...". SpellShapeshift Mask_0 = 1 (Cat).
    Dat past bij toets Q als kat.
  - 1259416 = "Walk on Air", Racial, glijden.
  - 1259799 = "Elune's Light", Racial, crit.

### 6b. Kunnen Rebirth, Rejuvenation, Swiftmend, Thorns en Gift of the Wild in Bear of Cat Form?
- **Gemeten maskers (GEMETEN, DB2 Forever 71346, SpellShapeshift).** Bit = 1 << (vorm - 1): Cat = 1, Tree = 2,
  Bear = 16, Dire Bear = 128, Moonkin = 1073741824.

  | Spell | ShapeshiftMask_0 | ShapeshiftExclude_0 |
  |---|---|---|
  | 20484 Rebirth | 1073741826 (Tree + Moonkin) | 0 |
  | 467 Thorns | 1073741826 (Tree + Moonkin) | 0 |
  | 21849 Gift of the Wild | 1073741826 (Tree + Moonkin) | 0 |
  | 1126 Mark of the Wild | 1073741826 (Tree + Moonkin) | 0 |
  | 774 Rejuvenation | 2 (Tree) | 1073741824 (Moonkin) |
  | 18562 Swiftmend | 2 (Tree) | 1073741824 (Moonkin) |
  | 8936 Regrowth | 2 (Tree) | 1073741824 (Moonkin) |
  | Positieve controle: 779 Swipe, 5229 Enrage, 6807 Maul | 144 (Bear + Dire Bear) | |

- **AFGELEID:** geen van de vijf heeft het Bear- of Cat-bit. Ze zijn dus niet te casten in Bear of Cat Form.
  Rejuvenation, Swiftmend en Regrowth werken ook niet in Moonkin Form (Exclude-bit).
- **Besluit: geen FMAC_*_DRUID_*-tekst is hierdoor fout (KLOPT).** Geen enkele FMAC-druidtekst zegt dat deze spells
  in Bear of Cat werken:
  - `FMAC_S_DRUID_REBIRTH` (enUS 6091), `FMAC_S_DRUID_SWIFTMEND` (6092), `FMAC_C_DRUID_REJUV` (6153) en
    `FMAC_C_DRUID_WILDBUFFS` (6154) zeggen niets over vormen.
  - `FMAC_S_DRUID_MOONKINHEAL` (6086) en `FMAC_S_DRUID_SWIFTTOUCH` (6090) zeggen "Leaves ... form". Hun macro's
    beginnen met `/cancelform`. Dat past bij de maskers.
- **Kanttekening (geen tekstfout, niet gemeten):** de macro's voor Rebirth, Swiftmend en Rejuvenation hebben geen
  `/cancelform`. In Bear of Cat Form werkt zo'n druk alleen als de client je zelf uit de vorm haalt. Dat heb ik niet
  gemeten. Het commentaar bij F3 in `ForeverBlock_Druid.lua:52-54` ("one press leaves the form and rezzes") hangt
  daarvan af.
- **Niet nagekeken (buiten deze vraag):** `FMAC_C_DRUID_INNERVATE` (6156) zegt "(Moonkin Form stays)". Het masker van
  Innervate heb ik niet opgevraagd.

---

## Samenvatting

| # | Plek | Besluit | Nieuwe tekst (en) |
|---|---|---|---|
| 1 | ForeverBlock_Druid.lua:89 | FOUT | Swipe hits up to 3 nearby enemies as bear; Rip finishes as cat; Insect Swarm as caster |
| 2 | enUS FMAC_C_DRUID_TRAVEL | KLOPT | (optioneel) ... Press again in the same place to leave the form. |
| 3a | ForeverBlock_Druid.lua:109 | FOUT | Swiftmend: an instant heal on someone who has your Rejuvenation or Regrowth (the cat's Ferocious Bite is on X) |
| 3b | enUS FMAC_S_DRUID_SWIFTMEND | KLOPT | |
| 3c | ForeverHowToPlay.lua:572 | KLOPT | |
| 4 | enUS FMAC_S_DRUID_MOONKINHEAL | FOUT | Leaves Moonkin Form and casts Regrowth on you. Press again within 10 seconds to go back into Moonkin Form. |
| 5 | enUS FMAC_C_DRUID_WILDBUFFS | FOUT (onvolledig) | ... Shift = Gift of the Wild for the whole group (from a book at level 50, needs Wild Berries; rank 2 from a book at level 60 needs Wild Thornroot). |
| 6 | ids + vormen | KLOPT | geen FMAC-tekst fout |

Let op: de nieuwe teksten 1, 3a, 4 en 5 zijn Engels. Andere talen moeten mee als deze sleutels vertaald zijn. Of de
`why`-teksten uit het blok vertaald worden, heb ik niet nagekeken.
