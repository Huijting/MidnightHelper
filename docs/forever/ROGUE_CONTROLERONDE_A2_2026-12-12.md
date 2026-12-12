# Rogue-controleronde Forever (1-60), ronde A, stuk 2 van 3: toetsen, macro's, "Doe dit nu"

Datum: 12 dec 2026. Ronde A (alleen lezen, niets veranderd, geen git).

Bronnen:
- **DB2** = wago DB2 Forever, build 1.60.1.71346, gelezen op 12 dec 2026 via `tools/gamedata.py` (voordeur `_probe.py`).
  Tabellen: Spell, SpellName, SpellMisc, SpellDuration, SpellCooldowns, SpellReagents, SpellEffect, ItemSparse.
- **TD** = `Modules/ForeverTrainerData.lua`: het level waarop de trainer een spell leert.

Telling: **0 FOUT, 6 TWIJFEL**. De rest is OK of staat onder "Niet kunnen nakijken".

---

## FOUT

Geen gevonden.

---

## TWIJFEL

### T1. Opener-macro komt op level 1, maar de Stealth-tak werkt pas vanaf 14/18/26
- **Waar:**
  - `Modules/ForeverMacros.lua:405-406`: `level = 1`
  - `Locales/enUS.lua:6099` (FMAC_C_ROGUE_OPENER)
- **Oud:**
  - Macro: `/cast [stealth,mod:shift] {1833}; [stealth,mod:ctrl] {703}; [stealth] {8676}; {1752}`
  - Tekst: "From Stealth: Ambush, Shift = Cheap Shot, Ctrl = Garrote. Out of Stealth: Sinister Strike and auto-attack."
- **Waarom:**
  - GEMETEN (TD): Ambush komt op 18, Garrote op 14 en Cheap Shot op 26.
  - GEMETEN (`ForeverMacros.lua:577-585`): de macro vult ook namen in van spells die je nog niet kent.
  - AFGELEID: in Stealth kiest de macro dus vóór level 18 een spell die je niet kent. Er gebeurt dan niets. De val-terug naar Sinister Strike komt in Stealth niet aan de beurt. Een speler van level 1 tot 17 ziet in de tekst knoppen die nog niets doen.
- **Voorstel (kies één):**
  - (a) Zet `level = 18` (Ambush, de gewone tak).
  - (b) Laat het level staan en vul de tekst aan, zoals de Shaman-regel `enUS.lua:6167` al doet met "(from level 26)": "From Stealth: Ambush (from level 18), Shift = Cheap Shot (from 26), Ctrl = Garrote (from 14). Out of Stealth: Sinister Strike and auto-attack."

### T2. Pick Pocket-macro komt op level 4, maar "then Cheap Shot" werkt pas vanaf 26
- **Waar:**
  - `Modules/ForeverMacros.lua:411-412`: `level = 4`
  - `Locales/enUS.lua:6102`
- **Oud:**
  - Macro regel 2: `/cast [stealth,mod:shift] {703}; [stealth] {1833}; {1752}`
  - Tekst: "From Stealth: Pick Pocket, then Cheap Shot (Shift = Garrote). Out of Stealth: Sinister Strike."
- **Waarom:**
  - GEMETEN (TD): Pick Pocket komt op 4, Garrote op 14, Cheap Shot op 26.
  - AFGELEID: van 4 tot 25 doet de tweede regel in Stealth niets. Shift doet niets tot 14.
- **Voorstel:** maak de tekst eerlijk, zonder de macro te veranderen. Bijvoorbeeld: "From Stealth: Pick Pocket, then Cheap Shot (from level 26; Shift = Garrote, from 14). Out of Stealth: Sinister Strike."

### T3. Ctrl-tak voor een spell van level 10 in macro's van level 1 (klein)
- **Waar:**
  - Stealth-macro: `Modules/ForeverMacros.lua:542-543` (level 1) en `Locales/enUS.lua:6164`.
  - Finisher-macro: `Modules/ForeverMacros.lua:546-547` (level 1) en `Locales/enUS.lua:6166`.
- **Oud:**
  - "Ctrl + press also Sprints (Sprint does not break Stealth)."
  - "Eviscerate on your target and starts attacking. Ctrl = Slice and Dice."
- **Waarom:**
  - GEMETEN (TD): Sprint en Slice and Dice komen allebei op 10.
  - AFGELEID: vóór 10 doet Ctrl niets.
- **Voorstel:** zet "(from level 10)" achter Sprint en achter Slice and Dice, net als `enUS.lua:6167`.

### T4. Cold Blood-macro: Shift = Mutilate pas vanaf 40, macro al vanaf 25 (klein)
- **Waar:**
  - `Modules/ForeverMacros.lua:660-661`: `level = 25`
  - `Locales/enUS.lua:6006`
- **Oud:**
  - Macro: `/cast {14177}` en dan `/cast [mod:shift] {399956}; {2098}`
  - Tekst: "...hold Shift for Cold Blood and Mutilate instead."
- **Waarom:**
  - GEMETEN (DB2 SpellCooldowns, eerder deze ronde): Cold Blood zit niet op de GCD, dus hij gaat altijd af.
  - De macro-tabel zelf zegt: Mutilate is het talent van 40 (`ForeverMacros.lua:662`).
  - AFGELEID: van 25 tot 39 verbruikt Shift dus Cold Blood, en dan gebeurt er niets.
- **Voorstel:** tekst "hold Shift for Cold Blood and Mutilate instead (from level 40)". Of haal de Shift-tak weg tot 40.

### T5. Ghostly Strike in Forever opent Ambush/Garrote zonder Stealth, maar het blok toont die alleen in Stealth (ontwerp, klein)
- **Waar:**
  - `Modules/ForeverBlock_Rogue.lua:31-33` en `:71-74`: Garrote en Ambush staan alleen in de staat `stealth`.
  - `Modules/ForeverBlock_Rogue.lua:101`: why "defensive hit: Ghostly Strike gives more dodge".
- **Waarom:** GEMETEN (DB2 Spell 14278, Description): Ghostly Strike "increases your chance to dodge by $s2% for $d, and causes your next Ambush or Garrote cast within $1329326d to not require Stealth". AFGELEID: na Ghostly Strike buiten Stealth staat op toets 1 en 2 niet Garrote of Ambush. Dat deel van het talent kan de speler dus niet via het blok gebruiken. De why-tekst klopt wel, maar mist dit stuk.
- **Voorstel:** dit is een ontwerpkeuze voor Rob/bouw. Optie 1: zet in de why-tekst "...more dodge; your next Ambush or Garrote then works without Stealth". Optie 2: niets doen.

### T6. Commentaar "C stays empty" klopt niet meer voor keys12 (alleen commentaar)
- **Waar:** `Modules/ForeverBlock_Rogue.lua:9`.
- **Oud:** "C stays empty".
- **Waarom:** GEMETEN (dezelfde file, regel 87): in `keys12` staat op C Preparation. Voor de oude `keys` klopt het commentaar nog wel, want daar staat geen C.
- **Voorstel:** "C stays empty in the old layout (keys12: Preparation on C)". Spelers merken hier niets van.

---

## OK

### Macro's (`Modules/ForeverMacros.lua`)
Alle spell-ids in de Rogue-macro's bestaan. GEMETEN (DB2 SpellName).

Geen GCD, GEMETEN (DB2 SpellCooldowns): Stealth, Sprint, Vanish, Evasion, Cold Blood, Premeditation en Riposte. Daarom gaan twee `/cast`-regels samen af.

| Macro | Regels | Wat klopt | Soort |
|---|---|---|---|
| sap | 407-408 | Sap: "Does not break Stealth", alleen Humanoids buiten gevecht. Sap komt op 10. | GEMETEN (DB2 6770, TD) |
| kick | 409-410 | Focus > muis > doel. Kick komt op 12. | GEMETEN (TD) |
| blind | 413-414 | Blind komt op 34. Kost item 5530, en dat heet "Blinding Powder". | GEMETEN (TD, DB2 SpellReagents, ItemSparse) |
| vanish | 544-545 | Vanish kost item 5140, en dat heet "Flash Powder". De tekst in `enUS:6165` klopt dus. Sprint en Vanish zonder GCD. | GEMETEN (DB2) |
| mutilate | 662-663 | "strikes with both weapons" klopt: "Instantly attacks with both weapons". | GEMETEN (DB2 399956) |
| shankvenom | 664-665 | "Shank (off-hand)" klopt: "strike with your off-hand weapon". Venom 1329328 verhoogt je Poison-schade. | GEMETEN (DB2 1329283, 1329328) |
| adrenaline | 667-668 | Adrenaline Rush: meer Energy-regeneratie. | GEMETEN (DB2 13750) |
| bladeflurry | 669-670 | Blade Flurry raakt "an additional nearby opponent". | GEMETEN (DB2 13877) |
| riposte | 671-672 | "only right after you parry" klopt: "becomes active after parrying". | GEMETEN (DB2 14251) |
| premed | 674-675 | Premeditation geeft combopunten. Eerder gemeten: 2 punten. Volgorde Garrote 14, Ambush 18, Premeditation 20. | GEMETEN (DB2 14183, TD) |
| preparation | 678-679 | Preparation "immediately finishes the cooldown on your other Rogue abilities". Dus Evasion, Vanish en Sprint eerst, daarna Preparation; dat werkt. | GEMETEN (DB2 14185) |

- **coldblood (660-661):** Cold Blood geldt voor "Sinister Strike, Backstab, Ambush, Eviscerate, or Mutilate". De tekst "(more crit)" en Eviscerate kloppen. GEMETEN (DB2 14177). De Shift-tak staat onder T4.
- **ghostly (676-677):** "when it is ready, else Backstab". Dat klopt als Ghostly Strike op de GCD zit; dat is niet gemeten, zie onder.

### Toetsenblok (`Modules/ForeverBlock_Rogue.lua`)
- Alle spellnamen in het blok bestaan in DB2. GEMETEN (DB2 SpellName), waaronder:
  - Throw 2764, Shoot Bow 2480, Shoot Gun 7918, Shoot Crossbow 7919
  - Hemorrhage 16511, Death Mark 1316709/1325756
- De why-teksten in keys12 kloppen:
  - 84: Feint "lowering your threat". GEMETEN (DB2 1966).
  - 86: Vanish heeft Flash Powder nodig. GEMETEN.
  - 87: Preparation zet Vanish, Evasion en Sprint klaar. GEMETEN (DB2 14185).
  - 90: Blade Flurry raakt een tweede doel. GEMETEN (DB2 13877). "your only two-target tool" is AFGELEID.
  - 93: Shank geeft Energy terug. GEMETEN (DB2 1329283).
  - 100: Riposte ontwapent. GEMETEN (DB2 14251).
  - 102: Premeditation geeft combopunten. GEMETEN.
  - 103: Blind heeft Blinding Powder nodig. GEMETEN.
- Key 3 met Shank als val-terug: Shank komt op 24. GEMETEN (TD).
- De Death Mark-why op regel 81 ("your level-40 talent") past bij de rest van MH:
  - `ForeverHowToPlay.lua:838`: "40: Death Mark (a talent) ... Death Mark rank 2 at 48".
  - TD 960: rank 2 is 1325756 op 48, met req 1316709.
  - De eigen talent-level is niet gemeten, zie onder.

### "Doe dit nu" (`Modules/ForeverHowToPlay.lua`)
- **AOE-rij 2617-2622:** Blade Flurry, Slice and Dice, Sinister Strike, Eviscerate, met band 2 = Combat. Blade Flurry raakt een tweede doel. GEMETEN (DB2 13877).
- **Dolkwissel 2666-2669:** Backstab of Sinister Strike, met `dagger = true`. Backstab en Ambush vragen een dolk in de main hand. GEMETEN (DB2 8676: "Requires a dagger in the main hand").
- **Situatieteksten 2871-2899 met hun FHOWTO_EARLY-teksten in `enUS.lua`:**
  - GARROTE (9126): "behind the enemy" klopt: "Must be stealthed and behind the target". GEMETEN (DB2 703).
  - GARROTE_SUB (9127): Dirty Deeds "no longer requires you to be behind your target". GEMETEN (DB2 14082).
  - AMBUSH (9128): achter, dolk, Stealth. GEMETEN (DB2 8676).
  - CHEAPSHOT (9129): 4 seconden stun, "Must be stealthed". GEMETEN: SpellMisc DurationIndex 35, en SpellDuration 35 = 4000 ms.
  - SAP (9130): alleen Humanoid, breekt Stealth niet. GEMETEN (DB2 6770).
  - PREP (9131): Vanish 1856 en Evasion 5277 weer klaar. GEMETEN (DB2 14185).
  - COLDBLOOD (9132): voor Eviscerate met 5 combopunten. Cold Blood geldt voor Eviscerate. GEMETEN (DB2 14177). "5 combo points" is advies, AFGELEID.
  - SPRINT (9163): 15 seconden, Stealth blijft aan. GEMETEN: DurationIndex 8 = 15000 ms, plus "Does not break stealth" (DB2 2983).
  - KIDNEY (9174): rank 1 (408) geeft 1 seconde per combopunt, tot 5. GEMETEN: DurationIndex 187 = 0 basis, 1000 per punt, max 5000.
  - KIDNEY "one more from level 50": rank 2 (8643) geeft 2 tot 6 seconden. GEMETEN (DB2 8643, Description; DurationIndex 285 = 1000 basis, max 6000). 8643 komt op 50. GEMETEN (TD).
  - GOUGE (9175): 4 seconden, het doel moet naar je kijken, elke schade breekt het. GEMETEN: DurationIndex 35 = 4000 ms, plus de Description van 1776.
  - BLIND (9176): tot 10 seconden, elke schade maakt wakker. GEMETEN: DurationIndex 1 = 10000 ms, plus de Description van 2094.
  - THREAT (9202): Feint verlaagt threat. GEMETEN (DB2 1966).
  - TROUBLE, INTERRUPT, STRONG, RUPTURE en SND zijn gewone tips zonder getallen. De bijbehorende spells bestaan.
- **Instant Poison "Keep on" 4037-4069:**
  - De ids en levels zijn 8928/60, 8927/52, 8926/44, 6950/36, 6949/28 en 6947/20.
  - Ze zijn gelijk aan `ForeverBuffs.lua:411-437`. GEMETEN (beide files gelezen).
  - Steekproef in ItemSparse: 6947 heet "Instant Poison", RequiredLevel 20. 8928 heet "Instant Poison VI", RequiredLevel 60. GEMETEN (DB2).
- **Gifquest 4619 (`QUEST_WANT ROGUE = { "Poisons" }`):**
  - In de code staat `lvl >= 10`. `QuestNow` laat de quest pas zien als `e.level <= lvl`.
  - `ForeverClassQuests.lua:885/892` zegt: spell 2842, level 20, Alliance en Horde.
  - Dus hij verschijnt vanaf 20. GEMETEN (code gelezen).

### Gif-tabel (`Modules/ForeverBuffs.lua:411-437`)
- Alle Rogue-giffen hebben `rogue = true` en passen op W_MELEE_SPEAR.
- De Instant-ids en levels kloppen met HowToPlay, zie hierboven.

---

## Niet kunnen nakijken

- **Talent-levels:** Riposte 20, Premeditation 20, Cold Blood 25, Ghostly Strike 25, Blade Flurry 30, Preparation 30, Hemorrhage 30, Mutilate 40, Adrenaline Rush 40, Death Mark 40.
  - Niet gemeten (TraitNode/TraitCond niet gelezen).
  - Ze zijn wel gelijk binnen MH: `ForeverHowToPlay.lua:327` en `:838`, en `ForeverMacros.lua:660-679`.
- **Spec-banden:** band 1/2/3 = Assassination/Combat/Subtlety (`ForeverMacros.lua:659-679`, TREE 1111). Niet zelf gemeten.
- **GCD van Ghostly Strike en Shank:** niet gemeten. Dat telt voor de "else"-regels in de macro's ghostly (676-677) en shankvenom (664-665).
- **Gedrag bij een onbekende spell:** wat doet `/cast` met een spell die je nog niet kent, in de Forever-client? AFGELEID: niets. Niet in het spel getest. Dit is de basis onder T1 tot en met T4.
- **Andere gif-items in ForeverBuffs:** de namen en levels buiten 6947 en 8928 zijn niet zelf nagemeten. Volgens het commentaar heeft mh-research ze GEMETEN in DB2 1.60.1.70938.
- **In het spel:** niets in het spel getest. Alles komt uit DB2 en het lezen van de code.
