# Paladin-controleronde Forever, ronde B, stuk 1 (12 dec 2026)

Onafhankelijke tweede controle. Alleen gelezen en gemeten. Niets aan de code veranderd.
Andere PALADIN_CONTROLERONDE-rapporten heb ik niet gelezen.

Nagekeken in `Modules/ForeverHowToPlay.lua`:
- regel 129-168: PALADIN class-blok;
- regel 1064-1137: PALADIN rol-blok (Holy 1065-1088, Protection 1089-1112, Retribution 1113-1137);
- regel 1152-1157: PLANS.PALADIN. Let op: de titel is "Level as Retribution, tank as Protection", niet "Level and tank as a Paladin".

## Bronnen

- **Wowhead Forever tooltip** (nether.wowhead.com/forever/tooltip), via `tools/gamedata.py`, gemeten op 12 dec 2026.
- **Blizzard DB2 Forever** (wago.tools), build 1.60.1.71346, via `tools/gamedata.py`, gemeten op 12 dec 2026. Gebruikte tabellen:
  - SpellCategories, SpellEffect, SpellAuraRestrictions, SpellEquippedItems, SpellName;
  - TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, TraitEdge;
  - TraitDefinitionEffectPoints, CurvePoint, CharBaseInfo.
- **MH-data** (gelezen, niet zelf nagemeten):
  - `Modules/ForeverTrainerData.lua` r523-671 (trainer-levels);
  - `Modules/ForeverDungeons.lua` r59 en r64;
  - `Modules/ForeverClassQuests.lua` (grep);
  - `Modules/ForeverWeapons.lua` r65.
- Talent-level = punten in de boom + 10. Die formule komt uit de opdracht (AFGELEID). Let op: "Requires level" in de tooltip van een talent is NIET het talent-level. Voorbeeld: Repentance zegt 20, maar vraagt 20 punten, dus level 30.

## Telling: FOUT 0, TWIJFEL 2

---

### 1. TWIJFEL: Purify haalt niet "een slecht effect" weg, alleen poison en disease

- **Waar:**
  - `Modules/ForeverHowToPlay.lua:150` (class-blok);
  - `Modules/ForeverHowToPlay.lua:1075` (Holy, stap 7).
- **Oude tekst:**
  - r150: `**Shift-C** = Purify (8): removes a bad effect from a friend.`
  - r1075: `7. A bad effect on a friend: Purify (**Shift-C**, from 8), later Cleanse (from 42).`
- **Waarom:** GEMETEN, Wowhead Forever tooltip 1152 (12 dec 2026). Purify haalt 1 disease en 1 poison weg. Magic en curse staan er niet in. Cleanse 4987 (zelfde bron) haalt poison, disease en magic weg. Curses kan een Paladin dus nooit weghalen.
  - Een beginner leest "a bad effect". Hij drukt dan Purify op een magic- of curse-effect en er gebeurt niets.
  - Het is TWIJFEL en geen FOUT: de tekst is vaag, maar niet echt onwaar.
- **Voorstel:**
  - r150: `- **Shift-C** = Purify (8): removes one poison and one disease from a friend. It does not remove magic or curses.`
  - r1075: `7. Poison or disease on a friend: Purify (**Shift-C**, from 8). From 42 Cleanse also removes magic. A Paladin cannot remove curses.`

### 2. TWIJFEL: "a blessing lasts 60 minutes" klopt niet voor alle blessings

- **Waar:** `Modules/ForeverHowToPlay.lua:132`
- **Oude tekst:** `A **blessing** is a buff you put on yourself or a friend; it lasts 60 minutes, and a player can have only one blessing from you.`
- **Waarom:** GEMETEN, Wowhead Forever tooltips (12 dec 2026).
  - Deze duren 1 uur: Blessing of Might 19740, Blessing of Wisdom 19742, Blessing of Kings 20217 en Greater Blessing of Kings 25898. Dat is anders dan in Classic, en de tekst heeft dat goed.
  - Deze duren maar kort: Blessing of Protection 1022 6 sec, Blessing of Freedom 1044 10 sec en Blessing of Sacrifice 6940 30 sec.
  - r152 zegt bij Blessing of Protection al "a few seconds". Het risico is dus klein.
  - AFGELEID: r132 is de uitleg van het woord "blessing". Een beginner kan denken dat ook zijn reddings-blessings een uur blijven staan.
- **Voorstel:** `A **blessing** is a buff you put on yourself or a friend. Most blessings last 60 minutes; the rescue blessings (Protection, Freedom, Sacrifice) last only seconds. A player can have only one blessing from you.`

---

## Klopt

Alles hieronder is GEMETEN, tenzij er iets anders staat.

**Levels**
- **Talent-levels.** DB2 TraitCond, punten + 10.
  - Holy: Divine Favor 20, Oath of Light 25, Infusion of Light 25, Holy Shock 30, Light's Vigil 40.
  - Prot: Templar's Bulwark 20, Swift Judgement 25, Holy Shield 30, Shieldsworn 40.
  - Ret: Seal of Command 20, Repentance 30, Unsealed Wrath 40.
  - Alle levels in de tekst kloppen.
- **Talent-ouders.** DB2 TraitEdge. Repentance gaat voor Unsealed Wrath, Holy Shield voor Shieldsworn, Templar's Bulwark voor Swift Judgement en Holy Shock voor Light's Vigil. Alle "you need X first" kloppen.
- **Trainer-levels en rang-levels.** Alles in het class-blok en het rolblok klopt met `ForeverTrainerData.lua`. Dat bestand is MH-data, niet door mij nagemeten.
  - Voorbeelden: Holy Shock r2/r3/r4 op 40/48/56, Light's Vigil r2/r3 op 50/60, Holy Shield r2/r3/r4 op 40/50/60, Seal of Command r2/r4/r5 op 30/50/60.
  - Ook: Hammer of Wrath r2 52, Holy Wrath 50, Blessing of Sacrifice 46, Cleanse 42, Divine Shield 34, Divine Intervention 30.

**Seals en Judgement**
- Een seal duurt 30 sec, en je hebt er één tegelijk (Seal of Righteousness 20154).
- Seal of the Crusader: de Judgement geeft 40 sec meer holy-schade.
- Seal of Fury: alleen met een schild krijg je een absorb, zo groot als de holy-schade. De Judgement taunt 3 sec.
- Seal of Command: de Judgement doet dubbele schade op een doel dat gestund of incapacitated is.
- Judgement: 10 yd, cooldown 10 sec. Hij verbruikt de seal NIET. Dat is anders dan in Classic, en de tekst heeft het goed.

**Auras en blessings**
- Je hebt één aura per paladin aan, met een bereik van 30 yd.
- Je geeft één blessing per paladin per speler.
- Greater Blessing: één cast voor iedereen van dezelfde class in je groep of raid, 1 uur, kost een Symbol of Kings.
- Oath of Light: 1 uur, maar één Oath tegelijk.

**Verdediging en Forbearance**
- **Divine Protection en Divine Shield delen één cooldown.** DB2 SpellCategories: 498, 5573, 642 en 1020 hebben allemaal Category 37. Lay on Hands heeft 56 en Blessing of Protection 20.
- **Forbearance.** DB2 SpellAuraRestrictions met 25771 staat op 498, 642 en 1311015 (Templar's Bulwark), als caster-regel. Op 1022 (Blessing of Protection) staat hij als doel-regel. Lay on Hands 633, 2800 en 10310 hebben geen regel. "Lay on Hands does not" klopt dus.
- **Divine Protection.** DB2 SpellEffect: immuun voor fysiek en alle magic, en je kunt niet aanvallen. Duur 6 sec, cooldown 5 min.
- **Divine Shield.** Immuun, en je schade gaat -50% (EffectBasePoints -50). Duur 10 sec.
- **Blessing of Protection.** Alleen immuun voor fysiek, en het doel kan niet aanvallen. Duur 6 sec.
- **Lay on Hands.** 40 yd, heelt evenveel als je max health, kost alle mana, cooldown 20 min.
- **Divine Intervention.** Cooldown 1 uur, kost een Symbol of Divinity. De paladin sterft. Het doel is 3 min immuun en kan niets doen.

**Spells**
- **Hammer of Justice:** 10 yd, cooldown 1 min, stun 3 sec.
- **Righteous Fury:** 30 min.
- **Holy Shield:** 30% block, 10 sec, 4 charges, cooldown 10 sec.
  - Je hebt een schild nodig. DB2 SpellEquippedItems 20925 en 20927: EquippedItemClass 4 (armor) en subclass-mask 64. Dat het masker "shield" betekent, is AFGELEID (bit 6 = Shield).
- **Templar's Bulwark:** absorb ter grootte van je max health, 8 sec, cooldown 5 min.
- **Swift Judgement:** eigen cooldown van 1 min.
- **Shieldsworn:** Holy Strike gaat van 10 naar 6 sec cooldown. Het werkt samen met Holy Shield.
- **Repentance:** tot 6 sec, cooldown 1 min, alleen Humanoids, schade wekt het doel.
- **Vengeance** (talent 20049): 30 sec, tot 5 stacks.
- **Pursuit of Justice** (26022): 8% op 1/2 en 15% op 2/2 (DB2 CurvePoint 82982). "15% faster at 2/2" klopt.
- **Unsealed Wrath:** slagen bewaren je seal, en een slag met een andere seal verbruikt ze.
- **Holy Shock:** cooldown 10 sec, schade of heal.
- **Light's Vigil:** 30 sec. De volgende Holy Shock op DAT doel heeft geen cooldown en heelt ook de party.
- **Divine Favor:** cooldown 2 min, zekere crit.
- **Infusion of Light** (426065, TraitDefinition 142625): na een crit wordt Holy Light sneller.
- **Exorcism:** alleen Undead en Demons. **Turn Undead:** alleen Undead.
- **Hammer of Wrath:** alleen als het doel op 20% health of minder staat.
- **Consecration:** alleen de eerste 4 vijanden krijgen de extra schade.
- **Redemption:** level 12, niet in een gevecht.
- **Summon Warhorse** (13819): "Requires level 40".

**Rassen, dungeons en class quests**
- **Paladin-rassen.** DB2 CharBaseInfo ClassID 2: alleen Human, Dwarf en Undead. "Human, Dwarf and Undead" klopt.
- **Dungeons.** Ragefire Chasm min 13 (Horde) en Hall of Thanes min 13 (Alliance). Klopt met `ForeverDungeons.lua` r59 en r64 (MH-data).
- **Class quests.** Redemption (12), Verigan's Fist (20), Wolfsbane (20), Warhorse (40) en Charger (60) staan allemaal in `ForeverClassQuests.lua` (MH-data).
- **Archibald.** Npc 11870, Undercity, staat in `ForeverWeapons.lua` r65 (MH-data).

## Niet nagekeken

- **Toetsen en keybinds** (welke toets wat doet).
- **"Rediscovering the Light"** (r143, Undead krijgt Holy Light op level 2). Ik vond het nergens anders in MH-data, maar een lege grep bewijst niets. Niet gemeten.
- **Mounts:**
  - Warhorse 60%, Charger 100%;
  - Charger kost 350 gold, waarvan 150 donatie;
  - "since 25 Nov teaches Journeyman Riding";
  - Lord Grayson Shadowbreaker en Danitha Morr leren het gratis;
  - "starts at a paladin trainer in a capital city".
- **Levels van de passieve talenten.**
  - Spiritual Focus, Reverence, Healing Light, Illumination, Holy Power;
  - Redoubt, Precision, Guardian's Favor, Sacred Duty, Shield Specialization, Improved Righteous Fury, Reckoning, Iron Creed;
  - Benediction, Deflection, Improved Judgement, Conviction, Sanctified Judgement, Pursuit of Justice (20), Sacred Arbiter, Two-Handed Weapon Specialization, Vengeance (30), Champion of the Light.
- **Overige regels:**
  - "a perk can bring them up to 5 levels sooner";
  - Dual Spec vanaf 40;
  - de melding "You can't do that yet".
- **Wat guides zeggen:**
  - welke boom het snelst levelt;
  - de stat-volgorde en wowforeverbuilder;
  - "Seal of Command wants a slow two-handed weapon" (AFGELEID uit 70% wapenschade per slag).
- **Resistance-aura's.** Alleen Fire Resistance Aura heb ik gemeten (30 yd, party en raid). Shadow en Frost niet.
- **Het voorbeeld.** Het WARRIOR-voorbeeldrapport heb ik NIET gelezen, want de systeemregel zegt: niets onder `docs/` lezen.

## Werk-opmerking

- `probe_job.txt` in deze scratchpad werd tijdens mijn ronde drie keer overschreven door een andere helper. Die jobs gingen over het beroepen-overzicht en LFGDungeons Thanes.
- Ik heb elke keer de regel `job:` nagekeken en mijn job opnieuw gedraaid. Alle cijfers hierboven komen uit runs waar `job:` de mijne was.
