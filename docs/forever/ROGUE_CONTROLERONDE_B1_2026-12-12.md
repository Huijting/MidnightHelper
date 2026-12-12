# Rogue controleronde B, stuk 1 van 3 (12 dec 2026)

Ronde B, onafhankelijk. Ik heb geen ronde-A-verslag gelezen.

Bereik: `Modules/ForeverHowToPlay.lua`, de Engelse Rogue-tekst:
- class-blok, regels 294-338
- rol-blok, regels 781-845

Bron voor alle metingen: de Forever-DB2 van build 1.60.1.71346 (wago.tools-CSV, lokaal gecachet door `tools/gamedata.py`).
Ik noem steeds de tabel en de rij-id.
Tweede bron: `Modules/ForeverTrainerData.lua`, die zelf ook uit DB2 komt.

Telling: 1 FOUT, 1 TWIJFEL, de rest OK of niet na te kijken.

---

## FOUT

### 1. Flash of Steel: "2 seconds" moet "2.5 seconds" zijn
- **Waar:** `Modules/ForeverHowToPlay.lua:816` (Combat, 30-regel).
- **Oude tekst:** "Flash of Steel (a talent, passive) at 35: Shank gives up to 15 Energy extra and is ready up to 2 seconds sooner."
- **Waarom:**
  - GEMETEN in SpellEffect, spell 1368948. Eén effect heeft basiswaarde -2500 op misc 11, dat is de cooldown in ms.
  - Een ander effect heeft +15 op misc 12, dat is de Energy.
  - GEMETEN in TraitNodeEntry: het talent heeft 5 ranks.
  - AFGELEID: hoe de waarde per rank oploopt, staat niet in de tabellen.
  - -2500 per rank kan niet, want Shank heeft maar 10 s cooldown. Dus -2500 is de waarde bij de hoogste rank, net als die +15.
  - Daarmee is "up to 15 Energy" consistent, en "up to 2 seconds" een halve seconde te laag.
- **Voorstel:** "Flash of Steel (a talent, passive) at 35: Shank gives up to 15 Energy extra and is ready up to 2.5 seconds sooner."

---

## TWIJFEL

### 1. Seal Fate: de tekst zegt dat het altijd werkt, het spel zegt "kans"
- **Waar:** `Modules/ForeverHowToPlay.lua:795` (Assassination, 30-regel).
- **Oude tekst:** "Seal Fate (a talent, passive) at 35: a crit with an attack that gives combo points gives you an extra point."
- **Waarom:**
  - GEMETEN in Spell 14186, de omschrijving: "Your critical strikes from abilities that add Combo Points have a $m1% chance to add an additional Combo Point."
  - GEMETEN in SpellEffect 14186: basiswaarde 0. In SpellAuraOptions staat ProcChance 100.
  - GEMETEN in TraitNodeEntry: 3 ranks.
  - De echte kans per rank kan ik niet meten. Mogelijk is het bij 3 ranks wel 100%.
  - Maar "gives you an extra point" belooft dat het altijd gebeurt. Bij 1 rank is dat waarschijnlijk niet zo (AFGELEID uit "$m1% chance" plus 3 ranks).
- **Voorstel:** "Seal Fate (a talent, passive) at 35: a crit with an attack that gives combo points has a chance to give you an extra point (a bigger chance with more ranks)."

---

## OK

### Class-blok (regels 294-338)
- **L300, Stealth.** De tekst noemt half speed, en minder traag vanaf 20, 40 en 60. GEMETEN: de snelheden zijn -50, -40, -35 en -30 procent.
- **L307 en L330, Stealth cooldown 10 s.** GEMETEN.
- **L301, de toetsen in Stealth.** Garrote 14, Ambush 18, Cheap Shot 26, Sap 10, Pick Pocket 4. Ze kloppen met `ForeverTrainerData.lua`.
- **L305, Hemorrhage en Mutilate.** "Hemorrhage (Subtlety, 30 at the earliest) or Mutilate (Assassination, 40 at the earliest)". GEMETEN met TraitNode PosY en TraitCond (zie onder).
- **L308, Throw.** Throw heeft een werpwapen nodig. GEMETEN in SpellEquippedItems, mask 65536 = thrown.
- **L309, Backstab.** Backstab heeft een dagger nodig. GEMETEN in SpellEquippedItems, mask 32768 = dagger. "Behind the enemy" is spelregel (AFGELEID).
- **L311, Gouge.** 4 s, het doel moet naar je kijken, 1 combo point. GEMETEN.
- **L312, Evasion.** 15 s, cooldown 5 minuten. GEMETEN.
- **L315, Sap.** Alleen humanoid, niet in gevecht, en Sap breekt Stealth niet. GEMETEN.
- **L323, Ambush.** Dagger en van achteren. GEMETEN (dagger-mask). Rupture op 20 klopt met de trainerdata.
- **L324, Touch of Zanzil.** -15 Agility, -50 Stealth, 7 dagen. GEMETEN.
- **L324, Thistle Tea.** 100 Energy, cooldown 5 minuten. GEMETEN in ItemEffect. Cooking 60 is GEMETEN in ItemSparse (skill 185, waarde 60).
- **L325, Distract.** Breekt Stealth niet. GEMETEN.
- **L325, Vanish.** Kost een Flash Powder. GEMETEN: reagent 5140.
- **L325, Shank.** Off-hand-wapen nodig, cooldown 10 s, 15 Energy terug. GEMETEN.
  - Kleine noot: Shank kost zelf 5 Energy (GEMETEN, SpellPower 315168). Netto win je dus 10.
  - Wat er staat is niet fout. Je kunt het zo laten.
- **L326, Blind.** Kost een Blinding Powder. GEMETEN: reagent 5530.
- **L326, Blinding Powder.** Gemaakt uit Fadeleaf (3818), 3 per keer. GEMETEN.
- **L326, Cheap Shot 26, Kidney Shot 30.** Kloppen met de trainerdata.
- **L327, talentniveaus.** Kloppen allemaal: 20, 25, 30 en 40.
  - GEMETEN: TraitTree 1111, TraitCond 5/10/15/20/25/30 punten voor rij 2-7.
  - De rijen zitten op PosY 2130, 2730, 3330, 3930, 4530, 5130 en 5730.
- **L327, Preparation.** "resets the cooldown of your other Rogue spells". GEMETEN in de omschrijving: "finishes the cooldown on your other Rogue abilities".
- **L332, Dirty Deeds.** Garrote werkt dan ook van voren. GEMETEN.
- **L337, Ghostly Strike.** De volgende Ambush of Garrote werkt zonder Stealth, binnen 7 s. GEMETEN.

### Rol-blok, Assassination (regels 782-802)
- **L783 en L800, Mutilate.** Een dagger in elke hand. GEMETEN: het spell heeft de dagger-mask en raakt met beide wapens.
- **L786, Poised.** "your first attack then costs 10 Energy less". GEMETEN in Spell 1328825: "While at maximum Energy, and out of combat, reduce the Energy cost of your next ability".
  - "Out of combat" staat er niet bij. Stap 2 zegt al "wait for full Energy" vóór het gevecht, dus het klopt in de praktijk.
- **L787, Cheap Shot.** Een stun van 4 s. GEMETEN.
- **L789 en L795, Venom.** +30% schade en +20% kans, 6 s. GEMETEN.
- **L794, Cold Blood.** Op 25. Lijst: Sinister Strike, Backstab, Ambush, Eviscerate en Mutilate. Cooldown 3 minuten. GEMETEN.
- **L796, Mutilate.** 60 Energy, 2 combo points, 50% meer schade op een vergiftigd doel. GEMETEN.
- **L796, "you need Venom first".** GEMETEN in TraitEdge 136775: van node 105712 (Venom) naar node 105709 (Mutilate).
  - Venom staat op PosY 4530 (= 30), Mutilate op PosY 5730 (= 40).
- **L796, Slice and Dice rank 2 op 42, Shank rank 2 op 44.** Kloppen met de trainerdata.
- **L797, Mutilate rank 2 en Kidney Shot rank 2 op 50.** Kloppen met de trainerdata (1241582 en 8643, beide `l = 50`).
- **L798, Mutilate rank 3 op 60.** Klopt met de trainerdata (1241584).

### Rol-blok, Combat (regels 803-823)
- **L804, Sinister Strike.** Werkt met elk één-hand-wapen. GEMETEN: mask 173555 = alle melee-wapens.
- **L815, Riposte.** 10 Energy, disarm 6 s, Deflection eerst nodig. GEMETEN.
- **L815, Flawless Execution.** Eviscerate kost 15 Energy minder. GEMETEN.
  - In de live node 108100 zit definitie 138268 met 1 rank.
  - Er bestaat ook een definitie 142617 met 2 ranks, maar die zit in geen enkele node. Dus 1 rank, en de tekst klopt.
- **L816, Blade Flurry.** 15 s, 20% sneller, cooldown 2 minuten. GEMETEN.
- **L816, Hack and Slash.** "a bonus that depends on your weapon". AFGELEID OK: de effecten zijn per wapensoort.
- **L817, Adrenaline Rush.** 15 s, twee keer zo snel Energy, 5 minuten, Blade Flurry eerst nodig. GEMETEN.
- **L817, Slice and Dice.** 20% en 30%. GEMETEN.
- **L817, Shank rank 2.** 25 Energy terug. GEMETEN.
- **L821, Blade Flurry naast een Sap/Gouge/Blind-doel.** AFGELEID OK: schade breekt die alle drie.
- **L823, Backstab en Ambush.** Een dagger nodig. GEMETEN.

### Rol-blok, Subtlety (regels 824-844)
- **L825, Hemorrhage.** Werkt met elk wapen, harder met een dagger. GEMETEN: 210% met een dagger.
- **L825, Ghostly Strike.** Werkt zonder dagger. GEMETEN: 180% met een dagger, dus andere wapens mogen ook.
- **L829, Dirty Deeds.** Garrote van voren. GEMETEN.
- **L830, Ghostly Strike.** Garrote 7 s zonder Stealth. GEMETEN.
- **L833, Preparation.** Vanish en Evasion zijn meteen weer klaar. GEMETEN.
- **L836, Premeditation.** 2 combo points, 20 s, cooldown 2 minuten. GEMETEN.
- **L836, Ghostly Strike.** 40 Energy, 1 combo point, 15% dodge, 7 s, cooldown 20 s. GEMETEN.
- **L837, Hemorrhage.** 35 Energy, 1 combo point, van voren, 15 s, Rupture en Garrote doen meer schade (+40%). Serrated Blades eerst nodig. GEMETEN.
  - Hiermee is de open twijfel "Hemorrhage 40%" afgehandeld: 40% is GEMETEN.
- **L837, Preparation.** Cooldown 10 minuten. GEMETEN.
- **L837, "one of these two at 30, the other at 31".** AFGELEID OK uit TraitCond plus 1 punt per level vanaf 10.
- **L837, Boot Knife.** 2 combo points, en de volgende finisher kost 10 Energy minder. GEMETEN. Dit is de tekst van vandaag, en die klopt.
- **L838, Death Mark.** 25 Energy, cooldown 10 s, 6 s, Rupture en Garrote tellen dubbel, Preparation eerst nodig. GEMETEN.
- **L838-840, ranks.** Vanish rank 2 op 42, Death Mark rank 2/3/4 op 48, 56 en 60. Kloppen met de trainerdata.
- **L839, Kidney Shot rank 2.** Op 50. Klopt met de trainerdata (8643).

### Wat vandaag is veranderd (niet door mij)
- **Mutilate "50% more damage on a poisoned enemy"** (L796): GEMETEN, klopt.
- **Boot Knife "next finisher costs 10 Energy less"** (L837): GEMETEN, klopt.
- **Commit 1dbd5bf (verborgen Rogue-talenten):** de talenten in de tekst zitten allemaal in live nodes van boom 1111. Flawless Execution gebruikt de juiste node (zie boven).

---

## Niet kunnen nakijken

- **L297, "an empty bar is full again in about 10 seconds".** De PowerType-tabel zit niet in de cache. Niet gemeten.
- **L326, "some guides say you need Poisons 150".** SkillLineAbility geeft MinSkillLineRank 1 en trivial 170/220. Dat beslist het niet. De tekst zegt het al voorzichtig.
- **L322, Lockpicking "up to 5 times your level".** Geen DB2-bron. Het staat er als "the guides say".
- **L324, Serge Hinott en de quest "Hinott's Assistance".** Niet nagekeken.
- **L785, L794, L815, L836, "Poisons, from a quest" op 20.** De quest en het level zijn niet nagekeken.
- **L794, L815, L836, "a perk can bring them up to 5 levels sooner".** Niet nagekeken.
- **L804, "Blade Flurry is the only thing a Rogue has against two enemies at once".** Ik heb niet alle Rogue-spells op AoE doorzocht. AFGELEID: in de lijst tot 60 zie ik niets anders, maar dat is geen meting.
- **L804, "a slow weapon in your main hand and a fast one in your other hand"** en **"Several guides call Combat the easiest tree"**. Dit is gidsadvies. Niet nagekeken.
- **L829, "Icy Veins: always open with Garrote".** De gids niet gelezen.
- **Open twijfel: de volgorde van Aggression.** Aggression staat niet in deze tekst. Ik heb geen hotfix-posts gelezen. Niet beslist.
