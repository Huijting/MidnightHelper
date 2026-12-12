# Rogue controleronde B, stuk 3 van 3 (12 dec 2026)

Ronde B, onafhankelijk. Alleen gelezen, niets veranderd.
Bron "DB2" = Forever DB2 build 1.60.1.71346 (gamedata via de voordeur, en de gamedata-cache van dezelfde build), gelezen 12 dec 2026.
Gestopt op de beurtengrens. Wat niet af is staat onder "Niet kunnen nakijken".

Telling: FOUT 1, TWIJFEL 2, OK 9 groepen, Niet kunnen nakijken 11.

---

## FOUT

### F1. "Mutilate op zijn vroegst level 40" klopt niet met het Legacy-perk Talented
- **Bestanden:**
  - `Locales/enUS.lua:5595` (FWADV_ROG_4).
  - `Modules/ForeverDirection.lua:256` (`{ 399956, "dagger", 40 }`), getoond via `:318` met FDIRB_TALENT_FMT (`enUS.lua:5415`).
- **Oud:**
  - FWADV_ROG_4: "<S:399956> (a talent, level 40 at the earliest)".
  - De richting-blok: "(a talent: at the earliest at level 40)".
- **Waarom:**
  - GEMETEN (DB2):
    - Mutilate is node 105709 in boom 1111, rij 7 (PosY 5730).
    - Node 105709 zit in groep 11574. TraitCond 43439 vraagt 30 punten in groep 11580 (de Assassination-tab).
    - Talentpunten komen uit TraitCurrencySource 36242-36292: 1 punt per level 10 t/m 60 (munt 3820).
    - Het perk Talented geeft extra rijen 37163-37167: "Talented Rank 1 (Level 9)" t/m "Rank 5 (Level 5)". Elk is 1 punt in munt 3820. Spell 1225474 heet "Talented".
  - AFGELEID:
    - Zonder perk heb je 30 punten op level 39. Mutilate is dan je 31e punt, op level 40. Dat klopt.
    - Met Talented rang 5 begint het op level 5. Dan heb je 30 punten op level 34, en Mutilate kan op level **35**.
    - "At the earliest" is dus te laat voor spelers met het perk.
    - MH weet dit zelf al. `ForeverDirection.lua:176-177` zegt dat ns.ForeverTalentLevel corrigeert "where MH shows a talent level", maar regel 318 gebruikt die correctie niet. FWIW_TALENTED_B (`enUS.lua:6658`) legt het perk ook uit.
- **Voorstel:**
  - In `ForeverDirection.lua:318` het level via ns.ForeverTalentLevel laten lopen, net als "Do this now".
  - Of de tekst aanvullen, bijvoorbeeld FDONOW_TALENTED_HINT ", up to 5 levels sooner with the Legacy perk Talented".
  - In FWADV_ROG_4: "level 40 at the earliest (up to 5 levels sooner with the Legacy perk Talented)".
  - Andere classes hebben waarschijnlijk hetzelfde in de richting-blok (Warrior 23922 op 40, Paladin 20925 op 30, Hunter 1310687 op 40). Dat is AFGELEID en valt buiten dit stuk.

---

## TWIJFEL

### T1. "Mutilate needs a dagger in each hand"
- **Bestanden:**
  - `Locales/enUS.lua:5595` (FWADV_ROG_4).
  - Ook FDIRB_W_TWODAGGERS ("two daggers.", `enUS.lua:5409`) via `ForeverDirection.lua:256`.
- **Oud:** "<S:399956> ... needs a dagger in each hand."
- **Waarom:**
  - GEMETEN (DB2): SpellEquippedItems voor 399956 vraagt een dolk (subclass-masker 32768). De beschrijving zegt "attacks with both weapons".
  - Nergens in de DB2 staat dat de dolk ook in de off-hand moet. Het masker zegt niet welke hand.
  - Dat het fout is, is dus niet bewezen. Dat het goed is, ook niet.
- **Voorstel:**
  - In het spel testen met een dolk in de main-hand en een zwaard in de off-hand.
  - Tot die test: "needs a dagger and hits with both weapons" (alleen wat gemeten is).
  - Het advies "two daggers" mag blijven als advies. Dan niet als eis brengen.

### T2. Hemorrhage "met een dolk in de main-hand"
- **Bestand:** `Locales/enUS.lua:5596` (FWADV_ROG_5).
- **Oud:** Hemorrhage en Ghostly Strike slaan harder met een dolk in de main-hand.
- **Waarom:**
  - GEMETEN (DB2):
    - De beschrijving van Ghostly Strike noemt de dolk-bonus in de main-hand. Dat klopt.
    - Hemorrhage zegt alleen "if a Dagger is equipped". Daar staat geen hand bij.
  - Klein punt. Mogelijk telt alleen de main-hand, maar dat is niet gemeten.
- **Voorstel:** Voor Hemorrhage "with a dagger" schrijven, of in het spel testen. Ghostly Strike blijft zoals het is.

---

## OK

Alle punten zijn GEMETEN in de DB2, tenzij er iets anders staat.

1. **Talentvolgorde Combat** (`Modules/ForeverTalentNext.lua:329-362`, boom 1111):
   - **Spells:** alle 22 nodes bestaan in boom 1111 en dragen de genoemde spell. Gemeten via TraitNode → TraitNodeXTraitNodeEntry → TraitNodeEntry → TraitDefinition → SpellName. Alle namen kloppen.
   - **Ranks:** MaxRanks is overal groter dan of gelijk aan "to". Een paar voorbeelden:
     - Precision 3.
     - Hack and Slash 5.
     - Malice 5.
     - Flash of Steel 5.
     - Lightning Reflexes 5 (de lijst gebruikt er 1).
   - **Rij-poorten:** TraitCond 43439-43450 en 46500 vragen 5, 10, 15, 20, 25 en 30 punten per tab. Bij elke stap van de lijst is de poort gehaald. Dat is AFGELEID: ik heb de lijst stap voor stap nagerekend.
   - **Voorwaarden** (TraitEdge type 2) komen allemaal eerder in de lijst:
     - Deflection → Riposte (105738→105735).
     - Precision → Weapon Expertise (105737→105726).
     - Blade Flurry → Adrenaline Rush (105728→105724).
     - Malice → Lethality (105722→105716). Malice staat al op 5 vóór Lethality.
   - **Tabs:** Assassination 16, Combat 35, Subtlety 0. Samen 51. Dat klopt met het commentaar "16/35/0". De tab volgt uit PosX en uit de telgroepen 11580 en 11573.
   - **Level-eis:** RequiredLevel is 0 in al deze TraitCond-rijen.
2. **Talentpunten:** 1 punt per level, van level 10 tot en met 60 (munt 3820). Zonder perk zijn dat 51 punten.
3. **Mutilate-poort zelf:** 30 punten in Assassination. Daarnaast moet je eerst node 105712 hebben (TraitEdge 136775). Zonder het perk Talented is "level 40" dus juist. Zie F1 voor spelers met het perk.
4. **"Only works with" in `ForeverDirection.lua:256-259`:**
   - 399956, 53 en 8676 vragen een dolk.
   - 53 en 8676 vragen de main-hand.
   - Bron: SpellEquippedItems en de beschrijvingen.
5. **FWADV_ROG_2 en 4** (`enUS.lua:5593`, `5595`):
   - Dual Wield 674 komt op level 10 (ForeverTrainerData).
   - Backstab en Ambush raken met de main-hand en werken alleen van achteren. Ambush werkt alleen vanuit Stealth.
   - Shank 1329283 komt op level 24 en is een off-hand-slag die niet kan missen. De beschrijving is eerder in deze ronde gelezen.
6. **FWADV_ROG_5** (`enUS.lua:5596`): de getallen van Hack and Slash (5/15/5) kloppen met de beschrijving. Het deel over Ghostly Strike klopt ook.
7. **Gifs** (FWADV_ROG_6 `enUS.lua:5597` en FWIW_POISONS_B `enUS.lua:6720`):
   - Elk gif duurt 1800 s, dus 30 min.
   - Instant: 60 ladingen, 20%.
   - Deadly: 90 ladingen, 30%, stapelt tot 5.
   - Mind-numbing: 75 ladingen, 20%, -40% cast speed. De duur is 10 s (SpellDuration ID 1 = 10000 ms, nu gemeten).
   - Wound: 90 ladingen, 30%, stapelt tot 5. Healing wordt minder.
   - De levels 24 (Mind-numbing) en 32 (Wound) kloppen met ForeverTrainerData.
8. **FRACE-regels:**
   - FRACE_GNO_3 (5541): Gnome geeft +5% max Energy (1259803), +5% max Rage (1259802) en +5% max mana (20591).
   - FRACE_GNO_C_ROG (5543): EUREKA voor de Rogue is 1259812. Het effect duurt 8 s.
   - FRACE_NE_C_ROG (5536): Quickness 20582 maakt je moeilijker te zien in Stealth.
   - FRACE_DWA_C_ROG (5529): Stoneform haalt gif weg.
9. **Flash Powder bij Vanish** (FWIW_REAGENTS_B `enUS.lua:6655`): Vanish 1856 gebruikt 1x item 5140 (SpellReagents 19541). Ook gemeten: Blind 2094 gebruikt 1x item 5530.

---

## Niet kunnen nakijken

1. **Wapens** (FWADV_ROG_1 `enUS.lua:5592`): of bijlen in Forever te leren zijn, en dat de Rogue geen tweehanders kan gebruiken. SkillRaceClassInfo heb ik niet meer gemeten.
2. **Ranged-slot** (FWADV_ROG_7 `enUS.lua:5598`):
   - Gemeten: Throw 2764 vraagt een thrown-wapen (masker 65536).
   - Niet gemeten: "one item, not a stack" (Item/ItemSparse stack) en de regel over ammo.
3. **Wapenkeuze** (FWADV_ROG_3 `enUS.lua:5594`): langzame main-hand, snelle off-hand, kiezen op DPS. Dit is gids-advies en staat niet in de DB2.
4. **Stats:**
   - FWADV_ROG_8 (`enUS.lua:5599`): wat Agility en Strength geven.
   - ForeverMainStats.lua:37 (`AGILITY, STRENGTH`, lead `mhdps`).
   - De stat-formules staan niet in de DB2-tabellen die ik heb.
5. **Gif-zinnen** (FWIW_POISONS_B):
   - De questnamen "Klaven's Tower" en "Hinott's Assistance".
   - "More charges than Classic".
   - "Shares a weapon with a Sharpening Stone".
6. **Reagentia** (FWIW_REAGENTS_B):
   - De naam van item 5140. In SpellName is 5140 een spell ("Detonate"), dus dat zegt niets over het item. ItemSparse is niet gelezen.
   - Het perk Reagent Economy.
7. **FDIR_ROGUE_1..3** (`enUS.lua:5433-5435`): niet inhoudelijk nagekeken.
8. **De Rogue-klassequests FCQ** (`enUS.lua:8711-8744`) en FCQ_RB_BODY (8595): niet nagekeken.
9. **Pantser** (`ForeverDirection.lua:225`, `ROGUE = { { "leather" } }`): niet opnieuw gemeten in SkillRaceClassInfo.
10. **Hotfixes:** Blizzard "WoW: Forever Hotfixes" en Kaivax Class Tuning 7 dec (forum 2438971) heb ik niet gelezen. Een hotfix na build 71346 kan dus nog iets veranderen.
11. **`enUS.lua:2286`:** is retail (PLAYCARD), niet Forever. Buiten dit stuk.
