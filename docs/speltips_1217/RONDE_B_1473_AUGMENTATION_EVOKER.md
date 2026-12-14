# Ronde B - speelkaart 1473 Augmentation Evoker (12.1.7)

Datum: 14 dec 2026. Ronde B = een onafhankelijke controle van `RONDE_A_1473_AUGMENTATION_EVOKER.md`.
Ik heb alleen gelezen en gemeten. Er is geen code of locale veranderd.

Stempels per bewering:
- **GEMETEN** = ik heb het zelf gezien, in een bron met naam en datum.
- **GEMETEN (A)** = ronde A zag het, en ik heb het niet opnieuw opgehaald.
- **AFGELEID** = mijn eigen redenering.
- **NIET GEMETEN** = niet nagekeken.

DB2 = build 12.1.7.71423, cache `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`.

## Uitslag in het kort

| # | Punt | Uitslag | Moet het veranderen? |
|---|------|---------|----------------------|
| 1 | S4 + quiz + rang van Fire Breath | **ANDERS** (A heeft gelijk: de quiz vraagt nu de verkeerde spell) | **Ja** |
| 2 | Label van HERO1 | **ANDERS** (A heeft gelijk: "best this season" is te breed) | **Ja** |
| 3 | HERO2 "No new buttons" + tags | **BEVESTIGD** | Nee (tags zijn een keuze) |
| 4 | W4 + Leaping Flames | **BEVESTIGD** | Nee (A's zin is een keuze) |
| 5 | Vuller in S5 (Azure Strike bij Scalecommander) | **BEVESTIGD voor S5**, klein verschil bij Scalecommander | Nee. Een zin in HERO2 is een keuze |
| 6 | 5 Essence + talenten in elke build | Essence **BEVESTIGD**. Elke build: deels **NIET GEMETEN** | Nee |
| 7 | Veranderingen in 12.1.7 | Geen veranderingen voor de rotatie gevonden. Blizzard-notes **NIET GEMETEN** | Nee |

Twee sleutels moeten echt veranderen: **S4** en **HERO1**. De rest klopt, of is alleen een keuze.

---

## 1. S4, de quiz en de rang van Fire Breath: ANDERS

**De fout zit in de quiz, niet in het advies.**
- De huidige S4 noemt `{SPELL:357208}` (Fire Breath) **2 keer**. GEMETEN in `Locales/enUS.lua`.
- `quizAnswer[4] = 357208`. Staat het antwoord meer dan 1 keer in de stap? Dan pakt `ns.GetPlayCardQuiz` van achter
  naar voren de laatste spell die precies 1 keer voorkomt (`Modules/PlayCards.lua` r.689-704). GEMETEN.
- In de huidige S4 is dat `{SPELL:395152}` (Ebon Might). De quiz vraagt dus naar Ebon Might, terwijl het antwoord
  Fire Breath had moeten zijn. AFGELEID uit de code; A kwam los van mij op hetzelfde uit.
- In A's nieuwe zin staat 357208 **1 keer**. Upheaval (396286) staat er 2 keer, maar dat mag: alleen het antwoord moet
  uniek zijn. AFGELEID: de quiz vraagt dan naar Fire Breath, zoals bedoeld.

**Het advies zelf klopt (de rang van Fire Breath).**
- SimulationCraft APL, tak `midnight`, `ActionPriorityLists/default/evoker_augmentation.simc`. Opgehaald 14 dec 2026,
  commit van 19 sep 2026. GEMETEN:
  - `fire_breath,...,empower_to=1,if=buff.ebon_might_self.up&cooldown.upheaval.up`
  - `fire_breath,...,empower_to=3,if=buff.ebon_might_self.up&!cooldown.upheaval.up`
  - `upheaval,...,empower_to=1,if=buff.ebon_might_self.up&...`
- Wowhead (13 okt 2026): zegt hetzelfde. GEMETEN (A).
- Icy Veins rotatie (30 nov 2026): "Cast Fire Breath at the highest rank available." GEMETEN.
- Method (7 dec 2026): "rank 1". Dit stuk is deels oud (er staan nog TWW-bazen in). GEMETEN (A).
- Kleine kanttekening: simc kiest rang **3**. Font of Magic (375783 / 408083 / 411212) zegt "maximum level is increased
  by 1". GEMETEN in DB2. Of Augmentation dat talent in de builds heeft: NIET GEMETEN. "To the top level" volgt Icy Veins
  letterlijk. Ik laat het staan.

**Nieuwe zin (A's voorstel, door mij goedgekeurd):**

```
S4 = "While {SPELL:395152} is up, use {SPELL:396286} on cooldown and let go at the first level. Use {SPELL:357208} on cooldown too and hold it to the top level; only let go at the first level when {SPELL:396286} is also ready."
```

`quizAnswer` blijft `{ [3] = 403631, [4] = 357208, [5] = 395160 }`.

## 2. Label van HERO1: ANDERS

- Icy Veins talentpagina (30 nov 2026, "Last Updated: Nov 30, 2026"). GEMETEN:
  - "We are recommending Chronowarden for the default raiding choice, as it will vastly outperform Scalecommander in all
    scenarios in Raid. We currently recommend playing Scalecommander in weekly keys and Chronowarden for higher keys."
  - "This is currently our recommended Hero Talent tree for High End Mythic+ and Raiding".
- Method (7 dec 2026): "For raiding content and high keys, Chronowarden is recommended. Scalecommander ... lower key
  levels or weekly vault keys." GEMETEN (A).
- Wowhead (13 okt 2026): Scalecommander "Mythic+ (Best)" en "Delves (Best)". GEMETEN (A).
- AFGELEID: "best this season" klopt niet voor iedereen. "Best for raids and high keys" staat in alle nieuwe bronnen.

**Nieuwe zin (A's voorstel, door mij goedgekeurd):**

```
HERO1 = "Chronowarden (best for raids and high keys): {SPELL:370553} also makes you faster. Press it on cooldown; pair it with {SPELL:403631} only when both are ready."
```

## 3. HERO2 "No new buttons" en de tags: BEVESTIGD

- TraitDefinition 120548: 403631 Breath of Eons vervangt 357210 Deep Breath (`OverridesSpellID`). GEMETEN.
- SkillLineAbility rij 46050: 357210 is een basisspell van de Evoker (SkillLine 2810, ClassMask 4096). GEMETEN.
- 1236943 "Deep Breath" staat niet in SkillLineAbility en niet in TraitDefinition. Er is ook geen override naar die
  spell. GEMETEN. 442255 maakt van 403631 de spell 442204 "Breath of Eons" (SpellEffect, aura 332). GEMETEN.
- Talentteksten in Spell.csv schrijven "$?s403631[Breath of Eons][Deep Breath]" (bv. 433871, 1260745). GEMETEN.
- AFGELEID: voor Augmentation is Deep Breath dezelfde knop als Breath of Eons. Icy Veins schrijft "Cast Deep Breath on
  cooldown" (GEMETEN), en simc heeft een regel `deep_breath` (GEMETEN). Ik lees dat als een algemene regel die voor
  Augmentation niets nieuws doet. Dus "No new buttons" klopt.
- Maneuverability (433871, TraitDefinition 122550) en Volcanism (406904, TraitDefinition 120517) zijn de juiste
  talent-spells. GEMETEN. Ze taggen mag ("clientnaam wint altijd"), maar het hoeft niet.
- Icy Veins over Maneuverability (opnieuw landen, ongeveer 2 sec): GEMETEN, klopt met HERO2.
- Label voor HERO2: Icy Veins noemt Scalecommander "Weekly Mythic+/Delve Build". Maar Delve staat bij Icy Veins **ook**
  bij de Chronowarden-tab ("High Keys, Delve and Open World"). GEMETEN. Daarom liever "weekly keys" dan "Delves".

## 4. W4 en Leaping Flames: BEVESTIGD

- 369939 Leaping Flames: "Fire Breath causes your next Living Flame to strike 1 additional target per empower level."
  GEMETEN in DB2. Het is een talent (TraitDefinition 92691 en 120669). GEMETEN.
- Wowhead: Leaping Flames zit in elke build. Method: "keep Leaping Flames talented even in single target". GEMETEN (A).
- Icy Veins Scalecommander-build: "You still need to use Living Flame to consume Leaping Flames." GEMETEN.
- AFGELEID: W4 is niet fout. A's toevoeging "With the {SPELL:369939} talent, ..." is een keuze, geen fix. W4 is geen
  quizstap.

## 5. De vuller in S5: BEVESTIGD voor S5, klein verschil bij Scalecommander

- simc filler, GEMETEN:
  `living_flame,if=(...)&(talent.pupil_of_alexstrasza&active_enemies>1|!talent.echoing_strike&!variable.azure_st_filler|talent.chrono_flame&variable.azure_st_filler<2)|buff.leaping_flames.up`
  en daarna `azure_strike`. Standaard staat `azure_st_filler` op 1.
  AFGELEID: Chronowarden (Chrono Flame) gebruikt Living Flame. Na Fire Breath (Leaping Flames) ook. Scalecommander
  gebruikt op één doel Azure Strike.
- Icy Veins rotatie (30 nov 2026): "Currently Azure Strike is a better builder on Single Target for Scalecommander even
  without Echoing Strike." In de FAQ: zonder Echoing Strike is de dps "identical". GEMETEN.
- Icy Veins talentpagina (30 nov 2026): "Due to playing Echoing Strike you will use Azure Strike over Living Flame at all
  target counts. You still need to use Living Flame to consume Leaping Flames." GEMETEN.
- Wowhead (13 okt) en Method (7 dec): Living Flame als vuller. GEMETEN (A).
- AFGELEID: S5 is niet fout. Voor Chronowarden (de beste keuze) klopt Living Flame precies. Voor Scalecommander is het
  verschil klein, en de bronnen zijn het niet eens. S5 blijft staan.
- ID's in DB2 SpellName: 362969 "Azure Strike", 410784 "Echoing Strike", 361469 "Living Flame", 369939 "Leaping Flames".
  GEMETEN.

**Keuze, geen fix (alleen als de bouwchat HERO2 toch aanpast):**

```
HERO2 = "Scalecommander (good for weekly keys): {SPELL:395160} hits harder. No new buttons, but with {SPELL:433871} {SPELL:403631} flies straight ahead: steer it, and press it again to land once your squadron has fired (about 2 sec). On one target, {SPELL:362969} is your filler instead of {SPELL:361469}, except right after {SPELL:357208}."
```

Mijn advies: niet nodig. Elke wijziging maakt drift in 5 talen. HERO1 en S4 zijn de echte fouten.

## 6. Essence en de builds

- PowerType ESSENCE: ID 130, MaxBasePower 5, DefaultPower 5, RegenPeace en RegenCombat 0.2. GEMETEN. Dus 5 orbs klopt.
- Power Nexus geeft +1, dus 6. GEMETEN (A).
- Eruption kost 2 Essence (3 zonder Volcanism): GEMETEN (A). Door mij NIET opnieuw gemeten.
- Duplicate is het "Apex Talent" van Augmentation (Icy Veins talentpagina, 30 nov 2026). GEMETEN. Elke build krijgt
  dus Duplicate: AFGELEID.
- Leaping Flames: in elke build volgens Wowhead (GEMETEN (A)). Ook in de Scalecommander-build van Icy Veins (GEMETEN).
- Of Prescience en Fate Mirror in **elke** build zitten: NIET GEMETEN. De talentcodes heb ik niet uitgepakt.
  Icy Veins noemt Prescience wel bij de belangrijke actieve talenten (GEMETEN). De tier set 4pc versterkt Fate Mirror
  (GEMETEN). Geen bron zegt dat ze ontbreken.

## 7. Veranderingen in 12.1.7

- Icy Veins talentpagina, changelog: "30 Nov. 2026: Added two new Omnium powers for Patch 12.1.7." GEMETEN.
- Icy Veins rotatie: "30 Nov. 2026: Reviewed for Patch 12.1.7". Er worden geen rotatiewijzigingen genoemd. GEMETEN.
- Icy Veins over Season 2 (niet 12.1.7): "For Midnight Season 2 Wingleader got massively nerfed". GEMETEN. Raakt de
  kaart niet (er staat geen Wingleader in).
- Tier set S2: 2pc = Upheaval -10 sec cooldown; 4pc = Upheaval versterkt Fate Mirror. Icy Veins zegt: "No direct impact
  on ... rotational decision making." GEMETEN.
- Blizzard patch notes en hotfixes voor Augmentation in 12.1.7: **NIET GEMETEN**. Een lege zoektocht zou ook niets
  bewijzen.

## Extra (buiten de 7 punten)

- Icy Veins talentpagina: Duplicate "heavily incentivises pressing Breath of Eons on cooldown". GEMETEN. Dat steunt de
  quiz van S3 (`quizAnswer[3] = 403631`). De tekst van S3 heb ik niet opnieuw gecontroleerd: NIET GEMETEN.

---

## Stempel voor `Modules/PlayCards.lua` (kaart 1473)

```lua
[1473] = { -- Augmentation Evoker
	steps = 5, aoe = true, hero = 2,
	source = "Method 7 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026",
	-- 14 Dec 2026 (12.1.7, docs/speltips_1217/RONDE_{A,B}_1473_*): Fire Breath to the top level unless Upheaval is ready (Wowhead, APL; Icy Veins says highest rank; Method is stale).
	why = { checked = "2026-12-14", interface = 120107 },
	quiz = true,
	quizAnswer = { [3] = 403631, [4] = 357208, [5] = 395160 },
},
```

`stampOnly` gaat weg, want de kaart is nu echt gecontroleerd.

Na het aanpassen van S4 en HERO1 in `enUS.lua`: `nlNL.lua` bijwerken, `python tools/check_drift.py` draaien en de
5 vertalingen zelf bijwerken.

## Bronnen

| Bron | Datum | Wat |
|------|-------|-----|
| Icy Veins, Augmentation rotatie | 30 nov 2026 | Fire Breath "highest rank", Azure Strike bij Scalecommander, Deep Breath, Maneuverability |
| Icy Veins, Augmentation talents | 30 nov 2026 (opgehaald 14 dec) | Chronowarden raid/high keys, Scalecommander weekly keys, Echoing Strike-build, Duplicate, changelog 12.1.7 |
| SimulationCraft APL `midnight` | commit 19 sep 2026 (opgehaald 14 dec) | rang van Fire Breath, Upheaval rang 1, vuller |
| Method guide | 7 dec 2026 | via A: hero-keuze, Leaping Flames, Living Flame |
| Wowhead guide | 13 okt 2026 | via A: rang van Fire Breath, builds |
| DB2 12.1.7.71423 | build | TraitDefinition, SkillLineAbility, Spell, SpellEffect, SpellName, PowerType |
| `Modules/PlayCards.lua` r.449-456, r.624-729 | huidig bestand | stempel en quizregel |
| `Locales/enUS.lua` r.2533-2549 | huidig bestand | huidige teksten |
