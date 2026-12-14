# Ronde A - speelkaart 259 Assassination Rogue (12.1.7, interface 120107)

Gemaakt: 14 dec 2026. Alleen gelezen en gemeten, geen code of locales gewijzigd.
Getoetst: `Locales/enUS.lua` r. 2286-2301 (PLAYCARD_259_*), `Modules/PlayCards.lua` r. 318-326 (kaart) en r. 644-761 (quiz).

## Uitslag per sleutel

| Sleutel | Uitslag | Bron | Soort |
|---|---|---|---|
| IDEA | OK | DB2 Envenom 32645 / Garrote 703 / Rupture 1943; Icy Veins 30 nov | GEMETEN |
| S1 | OK | DB2 SpellCooldowns + SpellCategory; Icy Veins 30 nov; Method 18 okt | GEMETEN |
| S2 | **FOUT (quiz)**, inhoud OK | DB2 Rupture 1943; Icy Veins; quizcode r. 709-725 | GEMETEN (code + tekst) |
| S3 | OK | DB2 Mutilate 1329 (2 combo points) | GEMETEN |
| S4 | OK | DB2 Envenom 32645; Icy Veins (Envenom op 5+ en aan elkaar rijgen) | GEMETEN |
| AOE | OK | DB2 Crimson Tempest 1247227, Fan of Knives 51723; Icy Veins; Method | GEMETEN |
| MISTAKE | OK | Icy Veins/Method (Garrote + Rupture onderhouden) | AFGELEID (uit gemeten bronnen) |
| HERO1 | OK | DB2 457052 / 457058; Icy Veins 30 nov; Method 18 okt | GEMETEN (de "7 voor de meeste spelers" AFGELEID) |
| HERO2 | OK | DB2 Hand of Fate 452536; Wowhead 30 okt | GEMETEN |
| W1 | OK (kleine vereenvoudiging) | DB2 Deathmark 360194, Kingsbane 385627, Improved Garrote 381632; Icy Veins; Method | GEMETEN |
| W2 | OK | DB2 Venomous Wounds 79134, Rupture 1943 | GEMETEN |
| W3 | OK | DB2 Mutilate 1329, Seal Fate 14190 | GEMETEN (alleen "daggers" NIET GEMETEN) |
| W4 | **TWIJFEL** | DB2 Envenom 32645; Icy Veins (rijgen) | GEMETEN + AFGELEID |
| WAOE | OK | DB2 1247227 + 51723 | GEMETEN |
| TERMS | OK | DB2 PowerType (COMBO_POINTS max 5, ENERGY regen), Rupture-tekst (6/7 punten) | GEMETEN |

Quiz: S1, S3, S4 en AOE goed. **S2 vraagt nu {SPELL:703} Garrote in plaats van {SPELL:1943} Rupture** (details onder).

**Veranderde er iets in 12.1.7 voor Assassination? Nee.** Wowhead (1 dec 2026): "Patch 12.1.7 includes no direct
class changes". Wel twee nieuwe Omnium Folio-runen, maar die veranderen de knoppen niet. (GEMETEN, zie bronnen.)

## Bronnen (met datum)

- **DB2 build 12.1.7.71423** (wago.tools CSV uit de lokale cache `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423`):
  SpellName, Spell, SpellEffect, SpellCooldowns, SpellCategories, SpellCategory, TraitDefinition, TraitNodeEntry,
  TraitNodeXTraitNodeEntry, TraitNode en PowerType. Direct gelezen met Grep/Read. `probe_job.txt` is bewust niet gebruikt,
  omdat andere helpers dat bestand delen.
- **Icy Veins** Assassination Rogue Rotation, Seliathan, "Last Updated: Nov 30, 2026", patch 12.1.7. De changelog van
  30 nov 2026 zegt bij Rotation: "Reviewed for Patch 12.1.7" en bij Talents: "Added two new Omnium powers for Patch 12.1.7".
- **Method** Assassination guide, Whispyr, patch 12.1.5, "Last Updated: 18th Oct, 2026". Niet bijgewerkt voor 12.1.7.
- **Wowhead**:
  - "How to Play Assassination Rogue in Midnight Season 2", Whispyr, 2026/10/13;
  - "Assassination Rogue DPS Guide - Midnight", Whispyr, 2026/10/30 (12.1.0-wijzigingen + hero-uitleg).
  - Ik zag alleen zoek-uittreksels (www.wowhead.com geeft scripts een 403). De volledige prioriteitenlijst van Wowhead
    heb ik NIET GEMETEN.
- **Wowhead News**:
  - "Patch 12.1.7 Guide Compendium", Squishei, ca. 1 dec 2026 (datum AFGELEID uit "Posted 13 days ago").
    Daarin: "Patch 12.1.7 includes no direct class changes, but it adds two new traits to the Omnium Folio."
  - "Midnight Patch 12.1.7 Official Patch Notes", ca. 30 nov 2026. Daarin geen kopje Classes.
- **Blizzard** Hotfixes 2-11 dec 2026: voor klassen alleen Parry/Dodge en het runeforgen van de Death Knight, niets voor Rogue.
- **Full Send** (fullsendwow.com/changes/live): 12.1.7 "Went live Dec 1, 2026".
- **Niet gelezen:** de voorbeeldverslagen onder `MidnightHelper/docs/` (o.a. RONDE_A_70, RONDE_A/B_260). De systeemregel van
  deze helper verbiedt lezen onder `docs/`. Daarom is de opmaak van dit verslag niet tegen die voorbeelden gelegd.

## Details per sleutel

### IDEA - OK
"Poison and bleed the enemy, then finish with {SPELL:32645} for a big poison hit."
- Envenom 32645 = "Finishing move ... dealing instant Nature damage and increasing your poison application chance". GEMETEN (DB2 Spell).
- Garrote en Rupture zijn bleeds, gif komt van Deadly/Amplifying Poison (2823 / 381664 bestaan). GEMETEN (DB2 SpellName).

### S1 - OK
"Every 2 minutes: {SPELL:1856}, {SPELL:703}, then {SPELL:360194} and {SPELL:385627} together. Use {SPELL:385627} alone in between."
- Deathmark 360194: 120000 ms. Kingsbane 385627: 60000 ms. Vanish 1856: 1 lading, 120000 ms (laadcategorie 2058). GEMETEN (DB2).
- Om de 2 minuten valt Kingsbane dus samen met Deathmark. Daartussen is hij één keer los klaar. AFGELEID uit de cooldowns.
- Icy Veins (30 nov): Garrote vanuit Vanish vóór elke Deathmark; Deathmark op cooldown; Kingsbane op cooldown, gelijk met
  Deathmark. Method (18 okt): "Vanish then Improved Garrote, ideally with Deathmark". GEMETEN.
- Deathmark en Kingsbane zijn gewone talentknopen (node 90769 / 90770, Type 0, geen keuzeknoop). GEMETEN (DB2 TraitNode).

### S2 - FOUT (quiz); inhoud OK
"Keep {SPELL:703} and {SPELL:1943} on the target. Cast {SPELL:1943} with 5 or more Combo Points."
- Inhoud: Rupture is een finisher en duurt langer per punt (8 s op 1 punt, 24 s op 5, 28 s op 6, 32 s op 7). GEMETEN (DB2).
  Icy Veins: "maintain Rupture at 5+ CP". GEMETEN.
- Quiz: zie "Quizcontrole". Rupture staat twee keer in de stap, dus de code vraagt Garrote. De bedoelde vraag (Rupture)
  valt weg. Een `quizAnswer[2] = 1943` helpt niet: de tweemaal-controle (r. 709-711) geldt ook voor een override.
- **Voorstel (Engels):** "Keep {SPELL:703} on the target. At 5 or more Combo Points, also keep {SPELL:1943} on it."
  Beide spells staan er dan één keer in en Rupture staat laatst, dus de quiz vraagt Rupture zonder override.
  Geen van beide namen staat er als los woord in.

### S3 - OK
"{SPELL:1329} to build Combo Points."
- Mutilate 1329: "Attack with both weapons"; SpellEffect energize (effect 30, MiscValue 4 = combo points), 2 punten. GEMETEN.
- Kanttekening: Icy Veins en Method noemen ook Ambush als de Blindside-proc er is. Wowhead 12.1.0: Blindside-kans 10%
  (20% bij lage health). De kaart laat dat weg. Bij 4 stappen is dat een redelijke keuze, geen fout. AFGELEID.

### S4 - OK
"5 or more Combo Points: {SPELL:32645}. Cast the next one before the last one runs out."
- Icy Veins: Envenom op 5+ CP, en de volgende Envenom casten terwijl de vorige buff nog loopt. Method: Envenom op 5+ CP. GEMETEN.

### AOE - OK
"{SPELL:1247227} until every enemy bleeds, then {SPELL:51723} instead of {SPELL:1329}."
- Crimson Tempest 1247227 is een builder (geen finisher): "Slash all enemies ... Copy the longest Garrote and Rupture on
  the enemies you hit onto up to $s2 other enemies. Awards $s3 combo point." s2 = 2, s3 = 1, minder schade na 5 doelen. GEMETEN (DB2).
- Talentknoop: def 122151, node 94557. GEMETEN.
- Icy Veins: Crimson Tempest om bleeds te verspreiden; "If all targets have bleeds already, use Fan of Knives instead".
  Method: Crimson Tempest in AoE, Fan of Knives bij 2+ doelen. Wowhead 13 okt: "In AoE, these can be spread using Crimson Tempest". GEMETEN.

### MISTAKE - OK
"Letting {SPELL:703} or {SPELL:1943} run out: a big part of your damage stops with them."
- Alle drie de gidsen zetten Garrote en Rupture onderhouden bovenaan. Deathmark, Venomous Wounds en de Deathstalker's Mark
  hangen aan deze bleeds. AFGELEID uit GEMETEN bronnen.

### HERO1 - OK
"Deathstalker: {SPELL:703} puts your mark on the target. On one enemy, {SPELL:5938} on cooldown. When Darkest Night lights up, {SPELL:32645} at full Combo Points (7 for most players)."
- Deathstalker's Mark 457052: "[Garrote] ... applies $s1 stacks of Deathstalker's Mark to your target, unless already active". GEMETEN (DB2).
- Darkest Night 457058: "causing your next Envenom cast with 5 or more combo points to critically strike, deal additional damage". GEMETEN (DB2).
- Icy Veins (Deathstalker): "Cast Shiv on cooldown"; Envenom op 7 CP met Darkest Night. Method: Envenom op 7 CP met Darkest Night. GEMETEN.
- Shiv 5938: laadcategorie 2086, 30000 ms. GEMETEN.
- "7 for most players": Icy Veins rekent met Sanguine Stratagem en 7 max. AFGELEID.
- Kanttekening: Icy Veins noemt ook Mark for Death om van doel te wisselen, en bij precies 6 CP met Darkest Night: eerst
  Shiv of Fan of Knives. Die details mist de kaart. Prima om weg te laten. AFGELEID.

### HERO2 - OK
"Fatebound: nothing extra to press. Your finishers flip coins on their own; just play the normal buttons."
- Hand of Fate 452536: "Flip a Fatebound Coin each time a finishing move consumes $s1 or more combo points". GEMETEN (DB2).
- Wowhead (30 okt): Fatebound "much easier to play, and not requiring the multiple extra keybind". GEMETEN.

### W1 - OK (kleine vereenvoudiging)
- Deathmark: "Damage dealt to the target by your Garrote, Rupture, and Lethal Poisons is increased" en "Each time you apply
  a Lethal Poison to the target, apply it twice". GEMETEN (DB2). Wowhead 12.1.0: nu +75% (was 100%). GEMETEN.
- Kingsbane: "Each time you apply a Lethal Poison to a target affected by Kingsbane, Kingsbane damage increases". GEMETEN (DB2).
  Method: "During Deathmark, poison applications are doubled, causing Kingsbane to ramp twice as fast." GEMETEN.
- Improved Garrote 381632: meer schade vanuit stealth en kort daarna; Icy Veins noemt de snapshot (blijft zolang die
  Garrote loopt). GEMETEN.
- Vereenvoudiging: DB2 zegt "Lethal Poison", de kaart zegt "poison". Crippling/Numbing/Atrophic tellen niet. Voor een
  speler maakt het weinig uit; geen wijziging nodig. AFGELEID.

### W2 - OK
- Venomous Wounds 79134: "regain Energy each time your Garrote or Rupture deal Bleed damage to a target affected by your
  weapon poisons". Talentknoop 90768. GEMETEN (DB2). Rupture langer per punt: GEMETEN (zie S2).

### W3 - OK
- Mutilate: "Attack with both weapons", 2 combo points. GEMETEN.
- Seal Fate 14190: "Critical strikes with attacks that generate combo points grant an additional combo point per critical strike." GEMETEN.
- "each dagger can land a poison": twee wapenslagen, elk kan gif zetten. AFGELEID.
- "daggers" (dat Mutilate dolken vraagt): NIET GEMETEN. SpellEquippedItems zat niet in de cache.

### W4 - TWIJFEL
"{SPELL:32645} is a big poison hit that also leaves a short buff: while it lasts, your poisons land more often. Talents reward you for casting the next one while that buff is still on, so press it just before the buff runs out."
- Buff en meer gif: GEMETEN (DB2 Envenom). Talenten belonen rijgen: GEMETEN (Icy Veins noemt o.a. Rapid Injection,
  Inspiring Strike en Poisoner's Drive).
- Twijfel zit in "press it just before the buff runs out". Geen gids zegt "wacht tot vlak voor het einde". De gidsen zeggen:
  Envenom op 5+ CP, en laat de buff niet wegvallen. Wie gaat wachten, verliest punten boven het maximum: Mutilate geeft
  2+ punten, met Seal Fate meer. AFGELEID.
- **Voorstel (Engels):** "{SPELL:32645} is a big poison hit that also leaves a short buff: while it lasts, your poisons
  land more often. Talents reward you for casting the next one while that buff is still on. So do not wait until it is gone."
  (W-regels worden niet gequizd; 32645 staat er één keer in.)

### WAOE - OK
- Crimson Tempest: zie AOE. Kopieert de langste Garrote en Rupture naar 2 extra vijanden per cast. GEMETEN.
- Fan of Knives 51723: "Sprays knives at all enemies within $A1 yards ... applying your active poisons at their normal
  rate". GEMETEN (DB2 Spell). Dus "can poison every one of them" klopt.

### TERMS - OK
- COMBO_POINTS MaxBasePower = 5. GEMETEN (DB2 PowerType).
- 6 en 7 punten bestaan via Deeper Stratagem 193531 plus Secret/Devious/Sanguine Stratagem (394320 / 394321 / 457512);
  de Rupture-tekst noemt 6 en 7 punten. GEMETEN. Icy Veins: "With Sanguine Stratagem and 7 maximum Combo Points". GEMETEN.
- "more are lost": AFGELEID.
- ENERGY: RegenPeace 10, RegenCombat 10. Dat is "refills by itself". GEMETEN (DB2 PowerType).

## Quizcontrole (regel uit PlayCards.lua r. 644-761)

Antwoord = `quizAnswer[i]`, anders de LAATSTE {SPELL} in de stap. Staat het antwoord twee keer in de stap, dan kiest de
code (r. 709-725) de laatste spell die er één keer in staat. Dat geldt ook voor een override. De kaart heeft
`quizAnswer = { [1] = 360194, AOE = 1247227 }`. De pool heeft ruim 3 spells.

| Stap | Gekozen antwoord | Telt in stap | Los woord? | Uitslag |
|---|---|---|---|---|
| S1 | 360194 Deathmark (override) | 1x (Kingsbane 2x mag) | nee | OK |
| S2 | bedoeld 1943 Rupture (laatste) -> staat 2x -> code vraagt **703 Garrote** | 1943: 2x, 703: 1x | nee | **FOUT** |
| S3 | 1329 Mutilate (laatste, enige) | 1x | nee | OK |
| S4 | 32645 Envenom (laatste, enige) | 1x | nee | OK |
| AOE | 1247227 Crimson Tempest (override; zonder override was het Mutilate) | 1x | nee | OK |

- S2: de opmerking in PlayCards.lua r. 322 zegt "S1/S2 named the answer once as plain text: now {SPELL}". Daardoor staat
  Rupture nu twee keer als {SPELL} in S2, en valt de vraag om naar Garrote. GEMETEN (code + tekst); het gevolg AFGELEID uit de code.
- Oplossing: de S2-zin hierboven. Geen override nodig.

## Wat 12.1.7 veranderde (en wat eraan komt)

- 12.1.7 (live 1 dec 2026): geen klassewijzigingen. Wel twee nieuwe Omnium Folio-runen: Rune of Empowerment en Rune of
  Critical Mass. GEMETEN (Wowhead News; Full Send). Hotfixes tot 11 dec: niets voor Rogue. GEMETEN (Blizzard).
- Icy Veins heeft de Rotation-pagina op 30 nov alleen "Reviewed", niet herschreven. GEMETEN. De kaart hoeft voor 12.1.7
  dus inhoudelijk niet te veranderen. AFGELEID.
- Wat Icy Veins op 30 nov noemt (Implacable als apex, Inspiring Strike, Poisoner's Drive, Rapid Injection, Unstable
  Toxin) komt uit 12.1.0 (Wowhead-lijst 13/30 okt), niet uit 12.1.7. Implacable is passief, dus geen knop voor de kaart. AFGELEID.
- **Vooruitblik 12.2 (Season 3, PTR, kan nog veranderen):** de 2-set maakt Shiv een grote aanval (+2000%, Void Wave), en
  de 4-set reset Shiv via Envenom. Blizzard: "The one button rotation now uses Shiv as a rotational generator when you have
  the Season 3 class set bonus." Bij 12.2 moet deze kaart dus opnieuw nagekeken worden (Shiv waarschijnlijk in S3).
  GEMETEN (Wowhead News, 12.2 PTR development notes, ca. 3 dec 2026); het gevolg voor de kaart AFGELEID.

## Overige punten voor de bouwchat

- `source` in PlayCards.lua r. 320 noemt nog "Icy Veins 12 Oct · Method 18 Oct · Wowhead 13 Oct 2026". Nieuwer is:
  Icy Veins 30 Nov 2026 en Wowhead 30 Oct 2026. Method is nog steeds 18 Oct. GEMETEN (de datums); voorstel AFGELEID.
- `why = { checked = "2026-11-09", interface = 120107, stampOnly = "2026-12-14" }`: na deze ronde (plus ronde B) kan dat
  net als bij andere 12.1.7-kaarten `checked = "2026-12-14"` worden, zonder `stampOnly`. Voorstel, AFGELEID.
- Verandert S2 of W4 in enUS, dan raken de andere 6 packs uit de pas: daarna `tools/check_drift.py` draaien en zelf
  vertalen. AFGELEID uit CLAUDE.md.
