# Druid-controleronde Forever — ronde A, stuk 2 (12 dec 2026)

**Wat:** de Druid-macro's en -knoppen.
- `Modules/ForeverMacros.lua`: de DRUID-rijen (r.519-530, 553-554, 569-570), `DruidProwlTpl` (r.407-418), de
  spec-rijen (r.849-873), SPEC_NAMES (r.950-958) en `FillTpl` (r.596-620).
- `Locales/enUS.lua`: alle `FMAC_*_DRUID_*`-sleutels (r.6075-6083, 6099, 6142-6146, 6155, 6163, 6169).
- `Modules/ForeverBlock_Druid.lua`: welke spell op welke toets, de levels en de "why"-teksten.
- `Modules/ForeverHowToPlay.lua` r.2565-2578, 2668, 2827-2830 en 3088.
- `ForeverBuffs.lua` r.42-45, `ForeverClickCast.lua` r.51 en r.72, `ForeverPartyPanel.lua` r.40.

Er is niets in de code veranderd.

**Bronnen:**
- **DB2:** wago DB2 via `tools/gamedata.py`, Forever build **1.60.1.71346**, gelezen op 12 dec 2026. Gebruikte tabellen:
  SpellName, Spell, SpellMisc, SpellEffect, SpellShapeshift, SpellShapeshiftForm, TraitDefinition, TraitNodeEntry,
  TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond en TraitCond.
- **Repo-data, stand 12 dec 2026:**
  - `Modules/ForeverTrainerData.lua` (DRUID r.33-220): welk level de trainer iets leert.
  - `Modules/ForeverClassQuests.lua` (r.102-134): wat een class-quest geeft.
- Geen webbronnen gebruikt.

**Telling: FOUT 1, TWIJFEL 5**

---

## FOUT 1 — Swipe raakt niet "alle vijanden voor de beer"

- **Waar:** `Modules/ForeverBlock_Druid.lua:89`. Dit is de "why"-tekst van toets 4.
- **Oude tekst:** `why = "Swipe hits all enemies in front of the bear; Rip finishes as cat; Insect Swarm as caster"`
- **Waarom:**
  - **GEMETEN (DB2 1.60.1.71346, SpellEffect, Swipe 779 t/m 9908):** Swipe heeft Effect 2 met
    `EffectChainTargets = 3` en `ImplicitTarget_0 = 6` (dat is "het vijandige doel"). De spellbeschrijving zegt
    "Swipe $x1 nearby enemies". Swipe raakt dus ten hoogste 3 vijanden: je doel en er nog 2 vlakbij. Het zijn niet
    "alle" vijanden.
  - **GEMETEN:** de eigen code zegt hetzelfde in `ForeverHowToPlay.lua:2567` ("Swipe 779 EffectChainTargets 3").
  - **AFGELEID:** het woord "all" is daardoor fout. Of de 2 extra doelen ook vóór de beer moeten staan, staat niet
    los in DB2. Daarom noemt het voorstel "voor de beer" niet.
- **Voorstel nieuwe tekst:** `why = "Swipe hits your target and up to 2 enemies near it; Rip finishes as cat; Insect Swarm as caster"`

---

## TWIJFEL 1 — "Ctrl = cheaper Rank 4" geldt pas vanaf level 20

- **Waar:**
  - `Locales/enUS.lua:6142` (`FMAC_C_DRUID_HEALTOUCH`).
  - De macro in `Modules/ForeverMacros.lua:520-522`. Die rij heeft `level = 1`.
- **Oude tekst:** `"Healing Touch on the friend under your mouse, else your friendly target, else you; Ctrl = cheaper Rank 4."`
- **Waarom:**
  - **GEMETEN (DB2 1.60.1.71346, SpellName/Spell):** 5188 is Healing Touch, met subtekst "Rank 4".
  - **GEMETEN (`ForeverTrainerData.lua:63`):** de trainer leert 5188 pas op **level 20**.
  - **GEMETEN (code, `ForeverMacros.lua` FillTpl r.596-620):** `{5188:rank}` wordt altijd
    "Healing Touch(Rank 4)". De code kijkt daar niet of je die rank al kent.
  - **GEMETEN (code):** de rij is er al vanaf level 1, en die poort kijkt alleen naar 5185.
  - **AFGELEID:** onder level 20 doet Ctrl dus niets. De client vindt "Healing Touch(Rank 4)" niet, omdat je die
    rank nog niet hebt. Dit heb ik niet in het spel getest.
  - **NIET GEMETEN:** dat Rank 4 "goedkoper" is. Een lagere rank kost in Classic minder mana, maar dat is AFGELEID.
    SpellPower van 5188 heb ik niet tegen de hoogste rank gelegd.
- **Voorstel nieuwe tekst:**
  `"Healing Touch on the friend under your mouse, else your friendly target, else you; Ctrl = cheaper Rank 4 (from level 20)."`
  - Andere optie: zet de rij op `level = 20`. Dan verliest de speler wel de gewone heal-macro van level 1 tot 19.
    Rob kiest.

---

## TWIJFEL 2 — Travel: "Press again to leave the form" is te stellig

- **Waar:**
  - `Locales/enUS.lua:6145` (`FMAC_C_DRUID_TRAVEL`).
  - De macro in `Modules/ForeverMacros.lua:527-528`: `/cast [swimming] {1066}; [outdoors] {783}; {768}`.
- **Oude tekst:** `"Aquatic Form in water, Travel Form outdoors, Cat Form indoors. Press again to leave the form."`
- **Waarom:**
  - **AFGELEID:** een vormspell nog eens casten terwijl je in die vorm staat, haalt je eruit. Dat werkt alleen als de
    macro dezelfde tak kiest als de eerste keer.
  - **AFGELEID:** stel, je staat in Travel Form en loopt het water in. Dan kiest de macro Aquatic Form, en je wisselt
    van vorm in plaats van eruit te gaan. Zo ook als je in Bear Form of Cat Form buiten staat: een druk geeft dan
    Travel Form.
  - **NIET GEMETEN:** dit heb ik niet in het spel getest.
- **Voorstel nieuwe tekst:**
  `"Aquatic Form in water, Travel Form outdoors, Cat Form indoors. Press again in the same place to leave the form."`

---

## TWIJFEL 3 — Innervate: /cancelform haalt een Moonkin zonder reden uit zijn vorm

- **Waar:**
  - `Modules/ForeverMacros.lua:529-530`:
    `#showtooltip {29166}\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {29166}`.
  - De tekst `Locales/enUS.lua:6146` (`FMAC_C_DRUID_INNERVATE`).
- **Oude tekst:** `"Leaves your form and casts Innervate on the friend under your mouse, else your friendly target, else you."`
- **Waarom:**
  - **GEMETEN (DB2 1.60.1.71346, SpellShapeshift 29166):** Innervate mag je casten in Moonkin Form en Tree of Life.
    Het masker is Moonkin + Tree. In Bear Form en Cat Form kan het niet.
  - **AFGELEID:** voor Bear, Cat en Travel is `/cancelform` dus nodig, en daar klopt het. Een Balance-druid in Moonkin
    Form verliest door deze macro wel zijn Moonkin Form, en dat hoeft niet.
  - **AFGELEID:** de tekst zegt eerlijk wat de macro doet. Het punt gaat over de macro, niet over de tekst.
- **Voorstel:** dit is een bouwkeuze voor de bouwchat.
  - Optie A: macro laten zoals hij is en tekst ongewijzigd laten.
  - Optie B: `/cancelform` alleen laten werken als je niet in Moonkin Form staat. Het vormnummer verschilt per
    character, omdat het afhangt van welke vormen je kent. Gebruik dus het berekende nummer, zoals `DruidProwlTpl` dat
    al doet met `noform:%d`. Geen vast getal.
  - Tekst bij optie B (Engels):
    `"Leaves Bear, Cat or Travel Form (not Moonkin Form) and casts Innervate on the friend under your mouse, else your friendly target, else you."`

---

## TWIJFEL 4 — Toets E: "Feral Charge stops a cast" geldt ook voor de kat

- **Waar:** `Modules/ForeverBlock_Druid.lua:91`.
- **Oude tekst:** `["E"] = { bear = "Feral Charge", cat = "Feral Charge", why = "kick key: Feral Charge stops a cast; a caster druid has none" }`
- **Waarom:**
  - **GEMETEN (DB2 1.60.1.71346):** de beer-versie van Feral Charge onderbreekt een cast.
  - **GEMETEN (DB2):** de kat-versie, 414924, heeft als beschrijving "Leap behind an enemy". Die beschrijving noemt
    geen onderbreking.
  - **GEMETEN (`enUS.lua:6078`):** `FMAC_S_DRUID_FERALCHARGE` zegt het al goed: "(in Bear Form it also stops a spell
    cast)".
  - **AFGELEID:** toets E wordt ook in Cat Form gebruikt, en daar stopt Feral Charge geen cast. Dat de kat-versie
    helemaal geen onderbreek-effect heeft, heb ik niet regel voor regel in SpellEffect nagemeten. Daarom staat dit
    als TWIJFEL en niet als FOUT.
- **Voorstel nieuwe tekst:**
  `why = "kick key: as bear, Feral Charge stops a cast (as cat it only leaps behind the target); a caster druid has none"`

---

## TWIJFEL 5 — "Swiftmend eats your HoT" is niet te bewijzen

- **Waar:** `Modules/ForeverBlock_Druid.lua:109`.
- **Oude tekst:** `why = "Swiftmend eats your HoT for an instant heal (the cat's Ferocious Bite is on X)"`
- **Waarom:**
  - **GEMETEN (DB2 1.60.1.71346, Swiftmend 18562):**
    - De beschrijving in Forever zegt niet dat Swiftmend je HoT opgebruikt.
    - SpellEffect heeft alleen Effect 10, een heal.
    - DB2 laat niet zien of de HoT verdwijnt. Het kan dus niet bewezen worden, en ook niet weerlegd.
  - **GEMETEN (`enUS.lua:6083`):** `FMAC_S_DRUID_SWIFTMEND` zegt alleen dat er een Rejuvenation of Regrowth van jou
    op moet staan. Dat is veilig.
  - **AFGELEID:** in Classic Era verbruikt Swiftmend de HoT. Of Forever dat ook doet, weet ik niet. Laat Rob het in
    het spel kijken, of houd de tekst neutraal.
- **Voorstel nieuwe tekst:**
  `why = "Swiftmend: instant heal on someone with your Rejuvenation or Regrowth (the cat's Ferocious Bite is on X)"`

---

## Gecontroleerd en goed

Alles hieronder is GEMETEN in DB2 1.60.1.71346, tenzij er een andere bron staat.

**Namen en ranks**
- Alle 46 spellnamen in de DRUID-macro's en -knoppen bestaan.
- 5188 = Healing Touch "Rank 4".

**Talent-levels** (TraitCond.SpentAmountRequired + 10, keten TraitDefinition → TraitNodeEntry → TraitNode → groep →
TraitCond)
- Ze kloppen allemaal met de macro-levels:
  - Feral Charge 1238122: node 104944, cond 42785, 10 punten → **20**.
  - Insect Swarm 5570: node 104930, cond 42770, 15 punten → **25**.
  - Swiftmend 18562: node 104912, cond 42774, 15 punten → **25**.
  - Nature's Swiftness 17116: node 104921, cond 42794, 20 punten → **30**.
  - Moonkin Form 24858: node 104937, cond 42765, 30 punten → **40**.
  - Primal Bite 407995: node 104956, cond 42781, 30 punten → **40**.
- Primal Bite was de positieve controle: node 104956 staat ook in het code-commentaar.
- Wild Growth 408120: node 104910, cond 42792, 30 punten → talent op **40**. Volgens `ForeverTrainerData.lua` komt
  rank 2 op 50.

**Trainer-levels** (bron `ForeverTrainerData.lua`)
- Ze kloppen met de macro- en knop-levels: Rejuvenation 4, Hibernate 18, Starfire 20, Rebirth 20, Travel Form 30,
  Frenzied Regeneration 36, Innervate 40 en Hurricane 40.
- Daarmee kloppen ook "Frenzied Regeneration as bear from 36" (`ForeverBlock_Druid.lua:104`) en de levels in het
  ClickCast-commentaar (r.68-69).

**Teksten die kloppen**
- Hibernate werkt alleen op Beasts en Dragonkin ("beast or dragonkin", `ForeverBlock_Druid.lua:118`).
- Insect Swarm verlaagt de kans dat het doel raakt ("misses more").
- Revive kan niet in combat. Rebirth kan wel in combat. De rebirth-macro (`[combat]` 20484 / `[nocombat]` 437138)
  en de tekst kloppen.
- `FMAC_S_DRUID_FERALCHARGE`: alleen de beer onderbreekt, en zo staat het er.
- Primal Bite en Growl werken alleen in Bear Form en Dire Bear Form. Primal Bite geeft veel threat.
- Faerie Fire kan in Cat, Bear, Dire Bear en Moonkin Form. "Works in almost every form" (`ForeverBlock_Druid.lua:113`)
  klopt.
- Barkskin heeft geen vorm-rij en Attributes_0 = 0, net als Nature's Grasp, dat "Castable while shapeshifted" zegt.
  "Works in every form" (r.94) klopt.
- Nature's Swiftness heeft vlag 0x10000 (niet te casten in een vorm). De `/cancelform` in swifttouch is dus nodig.
- Moonkin Form blokkeert heal-spells. De `/cancelform` in moonkinheal is dus nodig.
- Nature's Grasp laat aanvallers vastzitten (rooted).
- Pounce en Ravage hebben Prowl nodig en moet je van achteren doen. Shred moet ook van achteren. Dat klopt met
  "Pounce from Prowl" (r.105) en ORDER_BEHIND Shred → Claw (`ForeverHowToPlay.lua:2668`).
- Gift of the Wild raakt party en raid. "Gift of the Wild in a group" (r.116) klopt.

**Overige bestanden**
- `ForeverHowToPlay.lua`:
  - r.2565-2578: de beer-AoE-rij, "Cat: no row" en Hurricane 40.
  - r.2827-2830: de heal- en situatielijsten. Alle namen bestaan, en de levels kloppen zoals hierboven.
  - r.3088: Moonkin Form, een talent op 40.
- `ForeverBuffs.lua` r.42-45: Mark of the Wild, gedekt door Gift of the Wild, en Thorns.
- `ForeverClickCast.lua` r.51-53 en r.72: alle namen bestaan.
- `ForeverPartyPanel.lua` r.40: Remove Curse en Abolish/Cure Poison.

## Niet gedaan

- **SPEC_NAMES (r.950-958) per taal:** niet nagemeten tegen de talent-tab-namen per locale.
- **Vormnummers:** de waarden van SpellShapeshiftForm en de vormbalk (`warn = "formbar"`, `FMAC_WARN_FORMBAR`) heb ik
  niet per vorm nagemeten.
- **Levels zonder trainer:** voor Cat Form 768, Prowl 5215, Aquatic Form 1066 en Dire Bear heb ik de bron niet
  gevonden. Volgens de trainerdata leert de trainer ze niet. Ik heb niet nagekeken welke quest of welk talent ze dan
  geeft. Bear Form 5487 komt wel uit de class-quest op level 10 (`ForeverClassQuests.lua`).
- **"A book, Wild Berries" bij Gift of the Wild (`ForeverBlock_Druid.lua:73`):** dit staat alleen in een
  code-commentaar, niet in een tekst voor de speler. Niet nagemeten.
- **Vrijgeblevene TraitDefinitions:** Moonkin Form heeft er nog twee (134257 en 137673) en Insect Swarm nog één
  (134263). Hun nodes (104796 en 104802) zitten in geen enkele groep met een voorwaarde, en 137673 heeft geen node.
  Waarschijnlijk is dat een andere boom. Niet uitgezocht.
- **In-game gedrag:** niets in het spel getest. Dat gaat om `/cast Healing Touch(Rank 4)` als je die rank nog niet
  kent, de Travel-toggle en de Innervate-macro in Moonkin Form.
- **Andere talen:** de `FMAC_*_DRUID_*`-teksten heb ik alleen in enUS gelezen.
