# Druid-controleronde Forever — ronde B, stuk 2 (12 dec 2026)

**Wat:** onafhankelijke tweede controle van de Druid-macro's en -knoppen in WoW Forever (level 1-60):
`Modules/ForeverMacros.lua` (alle `class = "DRUID"`-rijen r.520-530, 553, 569, 849-873, `DruidProwlTpl`, SPEC_NAMES
r.950-958), de uitlegteksten `FMAC_[CS]_DRUID_*` in `Locales/enUS.lua` (r.6075-6083, 6142-6146, 6163, 6169),
`Modules/ForeverBlock_Druid.lua` (hele bestand), `Modules/ForeverHowToPlay.lua` r.2565-2578, 2668, 2827-2836, 3088,
`Modules/ForeverBuffs.lua` r.42-50, `Modules/ForeverClickCast.lua` r.51 en r.72, `Modules/ForeverPartyPanel.lua` r.40.
Er is niets in de code veranderd.

**Bronnen:**
- wago DB2, WoW Forever build **1.60.1.71346**, via `tools/gamedata.py` (voordeur), gemeten 12 dec 2026. Tabellen:
  SpellName, SpellLevels, Spell (Description_lang), SpellShapeshift, SpellEffect, SpellMisc (Attributes_0),
  SpellCooldowns, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode,
  TraitNodeGroupXTraitCond, TraitCond (tree 1089; talent-level = SpentAmountRequired + 10).
- Repo-data (claims, geen spelbron): `Modules/ForeverTrainerData.lua` (DRUID r.33-221), `Modules/ForeverClassQuests.lua`,
  `Modules/ForeverClassVendorData.lua` r.15, `Modules/ForeverHowToPlay.lua` r.568.
- Lezing vormbits in SpellShapeshift (AFGELEID, maar sluit overal): bit n-1 = vorm n. Dus 1 = Cat, 2 = Tree,
  16 = Bear, 128 = Dire Bear, 1073741824 = Moonkin. Controle in dezelfde run: Swipe 779 en Growl 6795 = 144 (Bear + Dire
  Bear); "Leap behind an enemy" 414924 = 1 (Cat); Starfire 2912, Wrath 5176 en Hurricane 16914 = 1073741824; Healing
  Touch 5185, Regrowth 8936 en Nature's Swiftness 17116 sluiten 1073741824 uit, en Moonkin Form 24858 zegt "prevents the
  use of healing spells".
- Niet gebruikt: Wowhead, guides, forums, in-game metingen (geen tijd binnen de beurtgrens).

**Telling: FOUT 0, TWIJFEL 5**

---

## TWIJFEL 1 — Toets E: in Cat Form "kickt" Feral Charge niet

**Waar:** `Modules/ForeverBlock_Druid.lua:91` (en de oude tabel r.55)

**Oude tekst:**
`["E"] = { bear = "Feral Charge", cat = "Feral Charge", why = "kick key: Feral Charge stops a cast; a caster druid has none" },`

**Waarom:**
- GEMETEN (DB2 Forever 1.60.1.71346, 12 dec 2026): Feral Charge 1238122 heeft in SpellShapeshift ShapeshiftMask_0 =
  **145** (Cat + Bear + Dire Bear). De spell werkt dus ook in Cat Form. Dat Cat op toets E staat, klopt.
- GEMETEN (Spell 1238122, Description_lang): "Charge an enemy, immobilizing them and interrupting any spell they are
  casting ... `$@spelltooltip414924`". Spell 414924 = "Leap behind an enemy.", en die heeft vormmasker **1** (alleen Cat).
- GEMETEN (SpellEffect): 1238122 = effect 96 (charge) + effect 64 (trigger) naar 19675. 19675 = effect **68**
  (interrupt cast, mechanic 26) + aura 26 (root). 414924 = effect 175 + effect 3, **geen 68**. Positieve controle in
  dezelfde run: Pummel 6552 heeft effect 68.
- AFGELEID: in Bear Form onderbreekt Feral Charge een cast. In Cat Form springt hij alleen achter de vijand, zonder
  interrupt. "kick key: Feral Charge stops a cast" klopt dus voor Bear, niet voor Cat. Of de server in Cat Form echt
  414924 gebruikt, is niet in-game gemeten. Ik leid het af uit het masker en de tooltip-verwijzing.

**Voorstel nieuwe tekst:**
`why = "kick key: in Bear Form Feral Charge stops a cast (in Cat Form it only leaps behind the enemy); a caster druid has none"`

---

## TWIJFEL 2 — Healing Touch: "Ctrl = cheaper Rank 4" klopt pas vanaf level 26

**Waar:** `Locales/enUS.lua:6142` (FMAC_C_DRUID_HEALTOUCH); macro `Modules/ForeverMacros.lua:520-522` (rij-level 1)

**Oude tekst:**
"Healing Touch on the friend under your mouse, else your friendly target, else you; Ctrl = cheaper Rank 4."

**Waarom:**
- GEMETEN (SpellLevels, Forever 1.60.1.71346): 5188 (Healing Touch Rank 4) BaseLevel **20**.
- GEMETEN (repo `ForeverTrainerData.lua`, DRUID-blok): 5186@8, 5187@14, **5188@20**, **5189@26**, 6778@32.
- GEMETEN (code): de rij staat op `level = 1`, dus de macro bestaat vanaf level 1.
- AFGELEID:
  - Level 1-19: rank 4 ken je nog niet, dus Ctrl geeft geen heal.
  - Level 20-25: rank 4 is je hoogste rank, dus Ctrl is niet goedkoper dan zonder Ctrl.
  - Pas vanaf 26 is de zin waar.
- Niet gemeten:
  - De manakosten per rank (SpellPower). "Goedkoper" is AFGELEID uit hoe ranks werken.
  - Wat `{5188:rank}` oplevert als je rank 4 nog niet kent.

**Voorstel nieuwe tekst:**
"Healing Touch on the friend under your mouse, else your friendly target, else you; Ctrl = Rank 4 (from level 20; cheaper than your top rank from level 26)."

---

## TWIJFEL 3 — Moonkin Heal: "the next press" geldt maar 10 seconden

**Waar:** `Locales/enUS.lua:6077` (FMAC_S_DRUID_MOONKINHEAL); macro `Modules/ForeverMacros.lua:855`

**Oude tekst:**
"Leaves Moonkin Form and casts Regrowth on you; the next press goes back into Moonkin Form."

**Waarom:**
- GEMETEN (code): `/cancelform` + `/castsequence [@player] reset=10 {8936}, {24858}`.
- AFGELEID (gewone werking van `/castsequence reset=N`): na 10 seconden zonder druk begint de reeks opnieuw bij
  Regrowth. Druk je later, dan krijg je weer Regrowth en geen Moonkin Form. "The next press" is dus te stellig.
- GEMETEN (SpellShapeshift): Regrowth 8936 sluit Moonkin uit (ShapeshiftExclude_0 = 1073741824). De `/cancelform`
  vooraan is dus nodig. Dat deel klopt.

**Voorstel nieuwe tekst:**
"Leaves Moonkin Form and casts Regrowth on you; press again within 10 seconds to go back into Moonkin Form."

---

## TWIJFEL 4 — Innervate haalt je ook uit Moonkin Form, en dat hoeft niet

**Waar:** macro `Modules/ForeverMacros.lua:530`; tekst `Locales/enUS.lua:6146` (FMAC_C_DRUID_INNERVATE)

**Oude tekst:**
- Macro: `#showtooltip {29166}\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {29166}`
- Tekst: "Leaves your form and casts Innervate on the friend under your mouse, else your friendly target, else you."

**Waarom:**
- GEMETEN (SpellShapeshift): Innervate 29166 ShapeshiftMask_0 = **1073741826** (Moonkin + Tree).
- GEMETEN (SpellMisc): Attributes_0 = 65536 ("niet in een vorm", behalve de vormen in het masker).
- AFGELEID: Innervate werkt in Moonkin Form, maar niet in Bear, Cat, Travel of Aquatic Form. De macro doet altijd
  `/cancelform`. Een Balance-druid verliest zo Moonkin Form (talent, level 40) en moet hem opnieuw aanzetten (kost mana).
- De tekst beschrijft de macro correct. Dit is dus geen tekstfout, maar de macro doet meer dan nodig.

**Voorstel:**
- Code (bouwchat): `/cancelform [noform:<Moonkin-index>]`. MH leest de vormbalk al voor Prowl (`DruidProwlTpl`).
- Tekst daarna:
  "Leaves Bear, Cat or Travel Form (Moonkin Form stays) and casts Innervate on the friend under your mouse, else your friendly target, else you."
- Verandert de code niet, laat de tekst dan staan.

---

## TWIJFEL 5 — Wild Buffs: Gift of the Wild komt niet vanzelf op 50, en Thorns pas op 6

**Waar:** `Locales/enUS.lua:6144` (FMAC_C_DRUID_WILDBUFFS); macro `Modules/ForeverMacros.lua:525-526` (rij-level 1)

**Oude tekst:**
"Mark of the Wild on mouseover, else target, else you; Ctrl = Thorns, Shift = Gift of the Wild (level 50)."

**Waarom:**
- GEMETEN (SpellLevels): Gift of the Wild 21849 BaseLevel **50**. Thorns 467 BaseLevel **6**.
- GEMETEN (repo):
  - 21849 staat niet in het DRUID-blok van `ForeverTrainerData.lua`.
  - `ForeverClassVendorData.lua:15` heeft `{ 21849, 17021, 50 }`.
  - `ForeverHowToPlay.lua:568` zegt: "from a book ... not from the trainer; it needs Wild Berries".
  - Dat het een boek is, is een repo-claim. Ik heb het niet zelf in een spelbron gemeten.
- AFGELEID: "(level 50)" klinkt alsof je de spell op 50 krijgt. Op level 1-5 doet Ctrl niets, want dan ken je Thorns nog
  niet.

**Voorstel nieuwe tekst:**
"Mark of the Wild on mouseover, else target, else you; Ctrl = Thorns (level 6), Shift = Gift of the Wild (level 50, from a book)."

---

## Opmerkingen (geen FOUT of TWIJFEL, wel nuttig voor de bouwchat)

- **Swift Touch (enUS r.6081, macro r.867-869):**
  - GEMETEN (SpellCooldowns): Nature's Swiftness 17116 StartRecoveryTime = **0**, dus geen GCD. Healing Touch 5185 heeft
    1500 (positieve controle). NS + Healing Touch in één druk werkt dus.
  - NS heeft 180 s cooldown (GEMETEN). Is NS niet klaar, dan is de Healing Touch een gewone, trage cast.
  - Mag erbij: "(when Nature's Swiftness is ready)".
  - NS sluit Moonkin uit (GEMETEN), dus de `/cancelform` is nodig.
- **Feral Charge-macro (enUS r.6078):** "(in Bear Form it also stops a spell cast)" klopt (zie TWIJFEL 1 voor de
  metingen). Mag erbij: "in Cat Form it leaps behind the target".
- **Geen `/cancelform` in Rebirth, Healing Touch, Rejuvenation, Swiftmend en Wild Buffs:**
  - Rebirth 20484, Healing Touch 5185 en Mark of the Wild 1126 hebben Attributes_0 = 65536 ("niet in een vorm";
    GEMETEN).
  - Niet gemeten: het SpellShapeshift-masker van Rebirth 20484 en Revive 437138.
  - Niet gemeten: of de Forever-client je bij zo'n cast vanzelf uit je vorm haalt.
  - Innervate, Swift Touch en Moonkin Heal doen wél `/cancelform`. Dat is een ontwerpkeuze om één keer in-game te testen
    (bijv. Rebirth vanuit Bear Form).
- **Hibernate (r.569-570) en Shackle (r.567-568), hetzelfde idioom:**
  - Niet gemeten: of `/focus [@focus,noexists][@focus,dead][mod:ctrl]` echt je target focust. De `@focus` in de
    voorwaarde kan ook de eenheid worden die /focus gebruikt.
  - Dat is een in-game test, en hij geldt voor alle klassen met dit idioom, niet alleen Druid.
  - Hibernate "Only works on Beasts and Dragonkin" is GEMETEN (Spell 2637).

## Gecontroleerd en goed

- **Rij-levels tegen SpellLevels (GEMETEN):** rejuv 774 = 4, wildbuffs 1126 = 1, travel 783 = 30, innervate 29166 = 40,
  prowl 5215/768 = 20, hibernate 2637 = 18, growl 6795 = 10, starwrath 2912 = 20, rebirth 20484 = 20.
- **Talent-levels via TraitCond, tree 1089 (GEMETEN):** Insect Swarm 25, Swiftmend 25, Feral Charge 20, Nature's
  Swiftness 30, Moonkin Form 40, Primal Bite 40. Ook gemeten: Eclipse 30 en Wild Growth 40.
- **Vormen (GEMETEN, SpellShapeshift):**
  - Growl 6795 en Primal Bite 407995 alleen Bear/Dire Bear (144), dus de "Bear Form"-teksten kloppen.
  - Starfire en Wrath in Moonkin.
  - Faerie Fire 770 in Cat, Bear, Dire Bear en Moonkin (1073741969). "works in almost every form" klopt dus.
  - Barkskin 22812: geen SpellShapeshift-rij en Attributes_0 = 0 (andere ids gaven in dezelfde run wel rijen en 65536).
    "works in every form" klopt dus (AFGELEID uit die twee metingen).
- **Uitleg (GEMETEN, Spell Description_lang):** Swiftmend "your active Rejuvenation or Regrowth"; Insect Swarm
  "decreasing their chance to hit"; Primal Bite "high amount of threat"; Revive "Cannot be cast when in combat" (dus
  Rebirth in combat, Revive erbuiten klopt); Nature's Grasp roots wie je slaat.
- **Prowl-macro:** `[noform:%d] !{768}; [nostealth] {5215}` doet wat de tekst zegt (AFGELEID uit macrosyntax).
- **Travel-macro:** `[swimming] {1066}; [outdoors] {783}; {768}`. Aquatic 1066 = 16, Cat 768 = 20, Travel 783 = 30, dus
  op rij-level 30 ken je alle drie (GEMETEN SpellLevels).
- **Block (repo, ForeverTrainerData):** Frenzied Regeneration 36 en Challenging Roar 28 kloppen.
- **ClickCast r.51 en r.72, PartyPanel r.40, Buffs r.42-45:** spellnamen bestaan en passen bij de rol. Remove Curse 24,
  Abolish Poison 26, Cure Poison 14 (quest), uit de repo-data.

## Niet gedaan (binnen de beurtgrens)

- SPEC_NAMES r.950-958 niet per locale tegen DB2 TalentTab gemeten.
- Niet gemeten of Shifting Power, Elune's Light en Walk on Air (Block_Druid r.48, 77, 82) in Forever SpellName bestaan.
- 408248 (eclipse-voorwaarde in HowToPlay situ) niet op naam gemeten.
- AOE-volgorde (HowToPlay r.2565-2575) en ORDER_BEHIND (r.2668) niet tegen een guide gelegd; alleen de levels.
- Manakosten per Healing Touch-rank (SpellPower) niet gemeten.
- SpellShapeshift van Rebirth 20484, Revive 437138, Rejuvenation 774, Swiftmend 18562, Thorns 467 en Gift of the Wild
  21849 niet gemeten.
- Geen in-game test van het /focus-idioom, van `{id:rank}` voor een onbekende rank of van auto-unshift.
