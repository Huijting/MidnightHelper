# Paladin-controleronde Forever, ronde B, stuk 2 (keys, macro's, "Doe dit nu", buffs), 12 dec 2026

Onafhankelijke tweede controle. Alleen gelezen en gemeten; niets aan de code veranderd.
Geen andere PALADIN_CONTROLERONDE-rapporten gelezen.

## Bronnen

- Blizzard DB2, WoW Forever build 1.60.1.71346, enUS, via `tools/gamedata.py` (voordeur `_probe.py`), gemeten op 12 dec 2026.
  Tabellen: Spell (beschrijvingen), SpellMisc (DurationIndex, CastingTimeIndex), SpellDuration, SpellEffect,
  SpellCooldowns / SpellCategories, SkillLineAbility, TraitDefinition.
- Code (gelezen op 12 dec 2026):
  - `Modules/ForeverMacros.lua` (Paladin-rijen 456-474, 563-564, 731-752)
  - `Modules/ForeverBlock_Paladin.lua` (heel)
  - `Modules/ForeverBuffs.lua` (49-56)
  - `Modules/ForeverHowToPlay.lua` (2789-2820)
  - `Modules/ForeverTrainerData.lua` (PALADIN vanaf 523)
  - `Modules/ForeverTalentNext.lua`
  - `Modules/ForeverSpellIds.lua`
  - `Locales/enUS.lua` (FMAC_S/C_PALADIN_*, FHOWTO_EARLY_*)

GEMETEN = met eigen ogen gezien in een bron hierboven. AFGELEID = beredeneerd, niet in het spel getest.

**Telling: FOUT 1, TWIJFEL 6**

---

## Punt 1 (FOUT, gevaarlijk): Redemption-toets doet in een gevecht Divine Intervention, en dan ga je zelf dood

- **Waar:**
  - `Modules/ForeverBlock_Paladin.lua:110` (12x4, toets CTRL-R)
  - `Modules/ForeverBlock_Paladin.lua:34` (oude indeling, toets F3)
- **Oude code:**
  - `["CTRL-R"] = { pair = { cond = "[combat]", first = "Divine Intervention", second = "Redemption" }, why = "Redemption brings a friend back; in a fight Divine Intervention" }`
  - `["F3"] = { pair = { cond = "[combat]", first = "Divine Intervention", second = "Redemption" } }`
- **Waarom:**
  - GEMETEN (DB2 Spell 19752): Divine Intervention offert de Paladin op ("sacrifices"). De cooldown is 60 minuten.
  - GEMETEN (DB2): Redemption kan niet in een gevecht.
  - AFGELEID: een speler wil een vriend terughalen en drukt dezelfde toets terwijl het gevecht nog loopt. Dan doodt hij zichzelf, en de spell is een uur weg.
  - De why-tekst zegt alleen "in a fight Divine Intervention". Dat je zelf sterft, staat er niet.
- **Voorstel:** haal de `pair` weg.
  - CTRL-R en F3 worden alleen Redemption.
  - Divine Intervention krijgt een eigen plek (blok D), met een why-tekst als "saves a friend; you die yourself, 60 min cooldown".
  - Lukt dat niet? Zet die waarschuwing dan minstens in de why-tekst van CTRL-R.

## Punt 2 (TWIJFEL): Templar's Bulwark heet "second defensive", maar kan niet na je Z-schild

- **Waar:** `Modules/ForeverBlock_Paladin.lua:86` (X) en `:85` (Z)
- **Oude tekst:**
  - X: `why = "second defensive: absorbs damage for 8 seconds"`
  - Z: `why = "your shield: one key, they share a cooldown"`
- **Waarom:**
  - GEMETEN (DB2 Spell 1311015): "Applies Forbearance ... Cannot be cast while Forbearance is active."
  - GEMETEN (eerder deze sessie, DB2 642/498): Divine Shield en Divine Protection werken ook met Forbearance.
  - AFGELEID: druk je eerst Z, dan doet X niets meer. Druk je eerst X, dan doet Z niets meer. Het woord "second" laat denken dat je ze na elkaar kunt gebruiken.
  - De 8 seconden kloppen wel: SpellMisc DurationIndex 31 = 8000 ms (GEMETEN).
  - De gids in het nlNL-bestand (`ForeverHowToPlay_nlNL.lua:152`) zegt het wél goed. Alleen de toets-uitleg mist het.
- **Voorstel:** X-tekst wordt bijvoorbeeld "other defensive: absorbs damage for 8 seconds; not together with Z (Forbearance)".

## Punt 3 (TWIJFEL): de "Protect Ally"-macro kan Blessing of Protection op jezelf zetten zonder dat je het wilt

- **Waar:**
  - `Modules/ForeverMacros.lua:465-466`
  - `Locales/enUS.lua:6113` (FMAC_C_PALADIN_PROTECTALLY)
- **Oude code:** `/cast [mod:alt,@player][@mouseover,help,nodead][help,nodead][@player] {1022}`
- **Oude tekst:** "Blessing of Protection on the friend under your mouse, else your target, else you; Alt = always you."
- **Waarom:**
  - AFGELEID: het laatste `[@player]` vangt ook het gewone geval op waarin je een vijand als doel hebt. Een druk zonder vriend onder de muis geeft dan BoP op jezelf.
  - GEMETEN (DB2 1022): BoP duurt 6 seconden (SpellMisc DurationIndex 32 = 6000 ms). Er komt Forbearance bij.
  - AFGELEID: je kunt 6 seconden niet aanvallen. Z en X zijn dan geblokkeerd (zie punt 2).
  - `FHOWTO_EARLY_BOP_FMT` (`enUS.lua:9162`) waarschuwt wel dat ze "cannot attack". De macro-tekst doet dat niet.
- **Voorstel:** kies één van twee.
  - Haal het laatste `[@player]` weg. Alt blijft de manier om jezelf te kiezen.
  - Of zet in de tekst: "on yourself you cannot attack for 6 sec and Divine Shield is locked".

## Punt 4 (TWIJFEL): Divine Protection (onder level 34) laat je niet aanvallen; dat staat er niet

- **Waar:**
  - `Locales/enUS.lua:6111` (FMAC_C_PALADIN_DIVINESHIELD)
  - `Modules/ForeverMacros.lua:461-462`
  - `Modules/ForeverBlock_Paladin.lua:85` (Z)
- **Oude tekst:** "Divine Shield, or Divine Protection until you learn Divine Shield at 34; Shift = cancel it early."
- **Waarom:**
  - GEMETEN (eerder deze sessie, DB2 Spell 498): Divine Protection = "cannot attack or use physical abilities".
  - GEMETEN: het duurt 6 seconden (DurationIndex 32).
  - AFGELEID: een speler van level 6-33 drukt de macro midden in een gevecht. Daarna slaat hij niets meer, en hij snapt niet waarom. Shift heft het wel op, dus de macro zelf is goed.
- **Voorstel:** voeg toe: "Divine Protection: you cannot attack while it lasts; Shift ends it."

## Punt 5 (TWIJFEL): "free" bij Holy Shock op een Vigil-doel

- **Waar:** `Locales/enUS.lua:6024` (FMAC_C_PALADIN_LIGHTSVIGIL)
- **Oude tekst:** "Shift = Holy Shock (free on a Vigil target, heals party)."
- **Waarom:**
  - GEMETEN (eerder deze sessie, DB2 Spell 1310911): er staat "incurs no cooldown". Er staat niets over geen mana.
  - AFGELEID: "free" leest als "kost geen mana".
- **Voorstel:** "Shift = Holy Shock (no cooldown on a Vigil target, heals party)."

## Punt 6 (TWIJFEL): Hammer of the Righteous-macro en toets: hoe leer je de spell?

- **Waar:**
  - `Modules/ForeverMacros.lua:742-743` (`need = 407632, level = 40, talent = false`)
  - `Modules/ForeverBlock_Paladin.lua:29` (`["SHIFT-2"] = { base = "Hammer of the Righteous" }`)
- **Waarom:**
  - GEMETEN:
    - 407632 staat niet in `ForeverTrainerData.lua`. Het is ook geen TraitDefinition.
    - SkillLineAbility ID 59214 (in de uitvoer regel 267) heeft AcquireMethod 0.
    - SpellMisc 407632 bestaat wel in Forever.
  - AFGELEID:
    - `talent = false` met level 40 laat elke Protection-speler zien: "train it at level 40" of "you are too low".
    - Dat leren bij de trainer kan niet waar zijn als de trainer hem niet heeft.
    - Hoe je hem wel krijgt (rune, boek, quest?), heb ik niet kunnen vinden.
  - GEMETEN (DB2 beschrijving): "Cooldown shared with Crusader Strike". Of dat in Forever met Holy Strike is, heb ik niet gemeten.
- **Voorstel:** eerst uitzoeken hoe 407632 in Forever geleerd wordt. Daarna:
  - de level- en leer-tekst juist maken;
  - of de macro alleen tonen als de spell bekend is (`talent = true`-gedrag).

## Punt 7 (TWIJFEL, klein): Light's Vigil-macro, Shift zonder doel cast Light's Vigil op jezelf

- **Waar:** `Modules/ForeverMacros.lua:732-733`
- **Oude code:** `/cast [mod:shift,@mouseover,exists,nodead][mod:shift,exists,nodead] {1311606}; [@mouseover,help,nodead][help,nodead][@player] {1310911}`
- **Waarom:**
  - AFGELEID: met Shift en zonder doel en zonder muis-doel faalt het Shift-deel. De macro valt dan door naar `[@player] {1310911}`.
  - Je wilde Holy Shock, maar je krijgt Light's Vigil op jezelf, en die cooldown is weg.
- **Voorstel:** voeg `[mod:shift,@player] {1311606}` toe aan het einde van het Shift-deel. Dan krijg je Holy Shock op jezelf, net als bij de andere val-terug (AFGELEID, niet getest in het spel).

---

## Klopt

Alles hieronder is GEMETEN in DB2 Forever 1.60.1.71346 op 12 dec 2026, tenzij anders gezegd.

- **Macro's "in één druk":** Judgement en Divine Favor staan los van de global cooldown. De macro's holystrike (`/cast {20271} /cast {679}`), holyshield en divinefavor werken dus in één druk.
- **Swift Judgement:** eigen cooldown van 60 s, los van de global cooldown, niet gedeeld met Judgement. De teksten "own cooldown" (`ForeverBlock_Paladin.lua:93`, `enUS.lua:6027`) kloppen.
- **Divine Shield en Divine Protection:**
  - Ze delen Category 37 (300 s). "they share a cooldown" klopt.
  - Divine Shield bij de trainer op 34 klopt.
  - Divine Shield duurt 10 s, Divine Protection 6 s.
- **Seal of Fury:** Judgement met deze seal taunt (`:84`, `enUS.lua:6027`).
- **Redemption:** "Not in a fight" (`enUS.lua:6161`).
- **Lay on Hands:** heelt voor je maximale health en kost al je mana. "full heal, all your mana" klopt.
- **Trainerlevels:** Hammer of Wrath 44, Exorcism 20, Turn Undead 24, Flash of Light 20, Cleanse 42, Divine Intervention 30, Hammer of Justice en Purify 8, BoP 10. Alle teksten met een level kloppen.
- **Blessings van 60 minuten:** Might 19740, Wisdom 19742 en Kings 20217 hebben DurationIndex 42 = 3.600.000 ms (`:107-109`).
- **Templar's Bulwark:** 8 seconden (DurationIndex 31 = 8000 ms). Het schild is 100% van je max health (SpellEffect aura 69, waarde 100).
- **Divine Favor:** SpellEffect aura 107, misc 7, waarde 100, duur -1 (tot gebruik). "your next heal is a sure crit" klopt. De lezing van aura 107/misc 7 als "+100% crit" is AFGELEID.
- **Hammer of Wrath:** "Only usable on enemies that have 20% or less health" (24275).
  - "execute at 20% health" klopt.
  - "or running away" in `FHOWTO_EARLY_HOW_FMT` (`enUS.lua:9111`) klopt in de praktijk, omdat vluchtende vijanden meestal al laag staan (AFGELEID).
- **Undead en Demons:**
  - Exorcism alleen tegen Undead of Demon (879).
  - Turn Undead alleen tegen Undead (2878).
- **Repentance:** alleen Humanoids, en schade maakt ze wakker (20066). In `FHOWTO_EARLY_REPENT_FMT` (`enUS.lua:9117`) klopt "double damage": Seal of Command doet volle Judgement-schade op een doel dat incapacitated is, anders de helft (20375).
- **Holy Shield:** meer blokkans, Holy-schade per blok, en charges (20925). De why-teksten kloppen.
- **Oath of Light:** meer heling van Holy Light, Flash of Light en Holy Shock op dat ene doel (1328548).
- **Hammer of Justice:** het is een stun, geen echte interrupt. Dat staat er eerlijk (`enUS.lua:6114`, `:82`).
- **Divine Shield-macro:** `/cancelaura [mod:shift]` voor beide schilden, en `[nomod]` eerst 642 en dan 498. Die volgorde is goed: wie 642 nog niet kent, krijgt 498 (AFGELEID uit de macro-regels).
- **ForeverBuffs.lua 49-56:** de Paladin-keuze (Might, Wisdom of Kings, met Greater als dekking, en Devotion, Retribution of Concentration Aura) gaf geen probleem.
- **ForeverHowToPlay.lua 2794:** de opmerking dat DS en DP Category 37 en 5 minuten cooldown delen, klopt.

## Niet nagekeken

- De Paladin-rijen in FHOWTO_AOE*. Die heb ik niet gevonden of niet gecontroleerd.
- Talent-levels via TraitCond, bijvoorbeeld Templar's Bulwark 20, Swift Judgement 25 en Holy Shield 30.
- Hoe Hammer of the Righteous (407632) in Forever geleerd wordt (punt 6).
- Of Hammer of the Righteous en Holy Strike een cooldown delen.
- De duur van Forbearance: DurationIndex 3 heb ik niet omgezet naar ms. De nlNL-gids zegt 1 minuut.
- De cast-tijd van Light's Vigil (CastingTimeIndex 16 niet opgezocht).
- Talent 1328544 (Holy Strike met je schild). Daar staat geen tekst bij die ik kon nakijken.
- De nlNL-teksten en de andere talen van FMAC_* en FHOWTO_*.
- Niets in het spel getest. Hoe `pair` precies wordt opgebouwd (`/cast [combat] A; B`), is AFGELEID uit de code.
