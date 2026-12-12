# Rogue controleronde, ronde B, stuk 2 (toetsen, macro's, "Doe dit nu") - 12 dec 2026

Ronde B, onafhankelijk. Geen A-rapport gelezen. Niets veranderd.

Bron "DB2" = Forever DB2 build 1.60.1.71346 (wago, via `tools/gamedata.py`), gemeten 12 dec 2026.
Bron "trainer" = `Modules/ForeverTrainerData.lua`.
GEMETEN = gezien in die bron. AFGELEID = beredeneerd uit code of regels.

Telling: 1 FOUT, 6 TWIJFEL.

---

## FOUT

### F1. Opener-macro werkt in Stealth pas vanaf level 18, en alleen met een dagger

- Waar: `Modules/ForeverMacros.lua:405-406` (rij `opener`), tekst `Locales/enUS.lua:6099`.
- Oud: rij `need = 1752, level = 1`. Macro:
  `/cast [stealth,mod:shift] {1833}; [stealth,mod:ctrl] {703}; [stealth] {8676}; {1752}` en `/startattack [nostealth]`.
  Tekst: "From Stealth: Ambush, Shift = Cheap Shot, Ctrl = Garrote. Out of Stealth: Sinister Strike and auto-attack."
- Waarom:
  - De rij staat vanaf level 1 "aan", want `need` is Sinister Strike (level 1). AFGELEID uit `ClassRow` (`ForeverMacros.lua:592`).
  - Ambush 8676 = trainer level 18 (`ForeverTrainerData.lua:898`). Garrote 703 = 14 (`:893`). Cheap Shot 1833 = 26 (`:914`). GEMETEN (trainer).
  - Ambush: "Must be stealthed and behind the target. Requires a dagger in the main hand." GEMETEN (DB2 Spell 8676).
  - Dus: van level 1 tot 17 doet een gewone druk in Stealth niets. `/startattack [nostealth]` loopt ook niet.
    Met een zwaard of bijl (Combat) werkt de gewone druk nooit. AFGELEID.
  - De tekst belooft "From Stealth: Ambush" zonder level of dagger.
- Voorstel (bouwchat kiest):
  - a) Tekst: "From Stealth: Ambush (level 18, needs a dagger), Shift = Cheap Shot (level 26), Ctrl = Garrote (level 14). Out of Stealth: Sinister Strike and auto-attack."
  - b) Of: zonder dagger de gewone druk in Stealth Garrote laten doen (Garrote vraagt geen dagger, wel "behind"; GEMETEN DB2 703). Dan klopt de tekst ook voor Combat.

---

## TWIJFEL

### T1. Shank Venom: de belofte "Venom boosts your poisons" geldt alleen met het talent Venom

- Waar: `Modules/ForeverMacros.lua:664-665` (rij `shankvenom`), tekst `Locales/enUS.lua:6008`.
- Oud: `need = 399956` (Mutilate), `level = 40`. Tekst: "Shank (off-hand) when ready, so Venom boosts your poisons, else Mutilate; keeps auto-attack on."
- Waarom:
  - Shank 1329283: "...dealing $s1% weapon damage`$?s1329328[`, increasing your Poison damage ...`]`...". Het gif-stuk staat er alleen als je spell 1329328 hebt. GEMETEN (DB2 Spell).
  - 1329328 heet "Venom": "Causes your Shank ability to increase your Poison damage by ...". GEMETEN (DB2 SpellName + Spell).
  - De rij kijkt naar Mutilate, niet naar Venom. Wie Mutilate heeft maar Venom niet, krijgt een valse belofte. AFGELEID.
  - Of elke Mutilate-speler Venom ook heeft: niet gemeten (talentboom niet bekeken).
  - Shank zelf is trainer level 24 (`ForeverTrainerData.lua:912`, GEMETEN). De macro werkt dus al eerder dan 40.
- Voorstel: `need = 1329328` (Venom), of tekst: "Shank when ready (with the Venom talent it also boosts your poisons), else Mutilate; keeps auto-attack on."

### T2. Gif-knop kiest het eerste gif in de lijst, niet Instant Poison

- Waar: `Modules/ForeverBuffs.lua:411-422` (lijst) en `:562-571` (`PickWeaponItem`).
- Oud: de lijst staat grofweg op level, alle soorten door elkaar. `PickWeaponItem` neemt het eerste gif uit je tassen dat past.
- Waarom:
  - Voorbeeld: level 50 met Crippling Poison II (3776) en Instant Poison IV (8926) in de tas. Regel 416 komt voor regel 417. De knop zet dan Crippling Poison II op je wapen. AFGELEID (code).
  - Zo kan ook Mind-numbing of Wound Poison gekozen worden boven Instant.
  - "Doe dit nu" zegt juist: Instant Poison op beide wapens (`ForeverHowToPlay.lua:4037-4041`). Die twee spreken elkaar dan tegen. AFGELEID.
  - De levels zelf kloppen wel (zie OK).
- Voorstel: voor de Rogue eerst Instant (en daarna Deadly). Crippling, Mind-numbing en Wound alleen als er niets anders is.

### T3. Pick Pocket-macro: "then Cheap Shot" pas vanaf level 26

- Waar: `Modules/ForeverMacros.lua:411-412`, tekst `Locales/enUS.lua:6102`.
- Oud: rij vanaf level 4. Tekst: "From Stealth: Pick Pocket, then Cheap Shot (Shift = Garrote). Out of Stealth: Sinister Strike."
- Waarom:
  - In één druk werkt het wel: Pick Pocket heeft geen GCD. GEMETEN: DB2 SpellCategories 921 StartRecoveryCategory 0, geen SpellCooldowns-rij; controle Sinister Strike 1752 = 133.
  - Maar Cheap Shot = level 26, Garrote = 14 (trainer, GEMETEN). Van 4 tot 25 doet de druk alleen Pick Pocket. AFGELEID.
- Voorstel: tekst "... then Cheap Shot (from level 26; Shift = Garrote, from 14) ...".

### T4. Cold Blood-macro: Shift (Mutilate) doet niets tussen 25 en 39

- Waar: `Modules/ForeverMacros.lua:660-661`, tekst `Locales/enUS.lua:6006`.
- Oud: rij Cold Blood level 25. Tekst: "...hold Shift for Cold Blood and Mutilate instead."
- Waarom: de rij Mutilate in dezelfde tak staat op level 40 (`:662`). Beide levels zijn de +10-regel, zelf AFGELEID.
  Cold Blood werkt wel op Mutilate (GEMETEN, DB2 Spell 14177: "...Eviscerate, or Mutilate").
- Voorstel: "(Mutilate once you have it)" achter Shift.

### T5. Backstab en Ambush vragen een dagger; de uitleg zegt dat niet

- Waar: `Modules/ForeverBlock_Rogue.lua:74` (why toets 2), `Modules/ForeverMacros.lua:676-677` (Ghostly, terugval `{53}`), tekst `Locales/enUS.lua:6013`.
- Oud: "Backstab from behind; Ambush from Stealth". En: "Ghostly Strike when it is ready, else Backstab; ...".
- Waarom: Backstab en Ambush: "Requires a dagger in the main hand." GEMETEN (DB2 Spell 53 en 8676).
  Met een ander wapen doet toets 2 niets, en de Ghostly-macro ook niet als Ghostly Strike niet klaar is. AFGELEID.
  "Doe dit nu" regelt de dagger wel (`ForeverHowToPlay.lua:2667`, `dagger = true`).
- Voorstel: "Backstab from behind, Ambush from Stealth (both need a dagger)". Ghostly: "else Backstab (dagger, from behind)".

### T6. Poeder niet genoemd bij Blind en bij Preparation-Shift

- Waar: `Locales/enUS.lua:6103` (Blind), `Locales/enUS.lua:6014` (Preparation, Shift = Vanish).
- Oud: Blind-tekst noemt geen Blinding Powder. Preparation-tekst noemt bij Shift: Vanish geen Flash Powder.
- Waarom: Blind 2094 kost 1x Blinding Powder (item 5530). Vanish 1856 kost 1x Flash Powder (item 5140). GEMETEN (DB2 reagents).
  De Vanish-macro (`enUS:6165`) en het blok (`ForeverBlock_Rogue.lua:86, 103`) noemen het poeder wel. Klein punt.
- Voorstel: Blind: "... Costs a Blinding Powder." Preparation: "(Shift: Vanish, costs a Flash Powder)".

---

## OK

Macro's (alles GEMETEN in DB2 tenzij anders):
- Alle 25 spell-id's in de Rogue-macro's hebben de juiste naam (SpellName).
- GCD: Stealth, Sprint, Vanish, Evasion, Cold Blood, Premeditation, Riposte hebben geen GCD (StartRecoveryTime 0). De rest wel (1000). Daarmee werken deze "één druk"-macro's (AFGELEID uit de GCD-waarden):
  - Stealth + Ctrl Sprint (`ForeverMacros.lua:543`, `enUS:6164`). Sprint: "Does not break stealth". Stealth: "Lasts until cancelled". `[nostealth]` haalt je er niet uit. Klopt.
  - Vanish + Sprint (`:545`, `enUS:6165`). Rij level 22 = trainer Vanish 22. Flash Powder klopt.
  - Preparation (`:679`, `enUS:6014`): Evasion/Vanish en Sprint eerst (geen GCD), Preparation laatst. Preparation: "immediately finishes the cooldown on your other Rogue abilities".
  - Riposte + Sinister Strike (`:672`, `enUS:6011`). Riposte: "active after parrying ... disarms the target".
  - Cold Blood + Eviscerate (`:661`).
  - Premeditation + Garrote/Ambush (`:675`, `enUS:6012`). Premeditation geeft 2 combo points (SpellEffect 14183, effect 0, waarde 2).
  - Pick Pocket + Cheap Shot (geen GCD op 921, zie T3).
- "Wanneer klaar, anders ..." (beide op GCD): Shank/Mutilate (`:665`), Ghostly/Backstab (`:677`). Klopt als werking.
- Doelvolgorde in tekst = volgorde in macro: Kick (`:410`, `enUS:6101`), Blind (`:414`, `enUS:6103`), Sap (`:408`, `enUS:6100`).
- Sap: "Does not break Stealth", alleen Humanoids buiten gevecht.
- Mutilate: "attacks with both weapons" (`enUS:6007`).
- Blade Flurry: "strike an additional nearby opponent"; Shift = `/cancelaura` (`:670`, `enUS:6010`).
- Finisher: Eviscerate, Ctrl = Slice and Dice (`:547`, `enUS:6166`).
- Rij-levels tegen trainer: Sap 10, Kick 12, Pick Pocket 4, Blind 34, Vanish 22, Stealth 1. GEMETEN (trainer).

Toetsenblok (`ForeverBlock_Rogue.lua`):
- X: Vanish kost Flash Powder (r. 86). SHIFT-V: Blind kost Blinding Powder (r. 103).
- C: Preparation zet Vanish, Evasion, Sprint klaar (r. 87).
- SHIFT-Z: Riposte ontwapent na een parry (r. 100). SHIFT-X: Ghostly Strike geeft meer dodge (r. 101).
- SHIFT-C: Premeditation = 2 combo points (r. 102). SHIFT-3: Shank, cooldown 10 s, geeft Energy terug (r. 93).
- F: Feint "lowering your threat" (r. 84).
- SHIFT-1: Blade Flurry raakt een tweede vijand (r. 90). "only" = AFGELEID.
- Stealth-staat `[bonusbar:1]` (r. 21): AFGELEID uit de kop (form 30, BonusActionBar 1).

"Doe dit nu" (`ForeverHowToPlay.lua` en FHOWTO_EARLY in `enUS.lua`):
- Cheap Shot 4 s (`enUS:9129`), Gouge 4 s, moet naar je kijken, schade breekt het (`:9175`), Blind 10 s (`:9176`), Sprint 15 s en Stealth blijft (`:9163`). GEMETEN (SpellDuration + beschrijving).
- Kidney Shot (`:9174`): rang 1 = 1 s per combo point; rang 2 (8643, trainer 50) = 2 tot 6 s, dus "one more from level 50" klopt.
- Garrote "behind" (`:9126`), en Dirty Deeds (14082): "Garrote no longer requires you to be behind" (`:9127`). Klopt.
- Ambush "behind, with a dagger" (`:9128`). Sap "Humanoid ... does not break Stealth" (`:9130`). Preparation (`:9131`). Cold Blood (`:9132`).
- ORDER_BEHIND met `dagger = true` (r. 2667). AOE-rij band 2, Blade Flurry eerst (r. 2616-2622).
- Instant Poison-tak (r. 4040-4069): levels 20/28/36/44/52/60 voor 6947/6949/6950/8926/8927/8928. GEMETEN (ItemSparse RequiredLevel).
- Gifquest (r. 4619): "Poisons" in QUEST_WANT. Gifitems vragen level 20 (ItemSparse). GEMETEN.

Gif-lijst (`ForeverBuffs.lua:413-422`): alle 20 gif-id's hebben het juiste level en AllowableClass 8 (Rogue). GEMETEN (ItemSparse), bijvoorbeeld Crippling 20/50, Mind-numbing 24/38/52, Deadly 30/38/46/54/60, Wound 32/40/48/56.

---

## Niet kunnen nakijken

- Of `[stealth]`, `[bonusbar:1]` en `!` in de Forever-client werken zoals bedoeld. Geen test in het spel.
- Talentlevels (+10-regel, `ForeverMacros.lua:635-636` zegt zelf "Not tested in the client"): Mutilate 40, Hemorrhage 30, Cold Blood 25, Adrenaline Rush / Death Mark "level-40 talent" (`ForeverBlock_Rogue.lua:81`).
- Of elke Mutilate-speler het talent Venom heeft (T1).
- Of `/use 13` en `/use 14` (trinkets) zonder GCD gaan (Adrenaline-macro `:668`).
- "free combo points" bij Premeditation (`enUS:6012`): energiekosten niet gemeten.
- Of Mutilate 399956 een dagger vraagt: de beschrijving zegt het niet; wapeneis niet gemeten.
- Of de lootvenster na Pick Pocket de tweede `/cast` tegenhoudt. Niet gemeten.
- Of `QuestNow` de Poisons-quest pas vanaf 20 toont: die functie niet gelezen.
