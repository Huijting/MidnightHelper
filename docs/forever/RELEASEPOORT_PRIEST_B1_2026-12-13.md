**Telling: FOUT 0 / TWIJFEL 4**

# Releasepoort Priest, ronde B, deel 1 (zinnen 1-8), WoW Forever build 1.60.1.71346

Datum: 13 dec 2026. Onafhankelijk gemeten. Ik las alleen Deel 1 van `RELEASEPOORT_PRIEST_ZINNEN_2026-12-13.md`
en de code waar de zinnen staan.

Bronnen (allemaal via de voordeur `tools/_probe.py` → `gamedata`, op 13 dec 2026):
- **DB2** `--game forever`, build 1.60.1.71346: SpellEffect, SpellClassOptions, SpellMisc, SpellLevels, SpellName,
  SkillLineAbility, TraitNode/TraitNodeEntry/TraitDefinition, TraitNodeGroup, TraitCond,
  TraitCurrencySource, TraitDefinitionEffectPoints en CurvePoint.
- **Wowhead Forever-tooltip** (`gamedata spell <id> --game forever`) voor 1259823, 14751, 15473, 14524 en de Renew-ranks.

GEMETEN betekent: gezien in die bron. AFGELEID betekent: geredeneerd uit wat gemeten is. Niets is in-game getest.

---

## Zin 1: `FRACE_GNO_C_PRI` (Eureka! niet op Shield en Renew): KLOPT

- 1259823 heet "Eureka!", Priest, 2 min cooldown, duur 8 s. **GEMETEN** (tooltip en SpellName). Tooltip: "Your non-periodic
  damaging or healing abilities have their Mana cost reduced by 10% and deal 10% more…"
- SpellEffect van 1259823 (**GEMETEN**):
  - effect 0: PowerCost0 -10%, mask [150224528, 8388614];
  - effect 1: HealingAndDamage +10%, mask [150224528, 8486918];
  - effect 2: PeriodicHealingAndDamage +10%, mask [10485760, 98304].
- SpellClassOptions (**GEMETEN**):
  - Power Word: Shield 17 = familiebit 0;
  - Renew 139 (en 6077) = bit 6;
  - Greater Heal 2060 = bit 12, Heal 2054 = bit 10, Lesser Heal 2050 = bit 18, Flash Heal 2061 = bit 11.
- Bit 0 en bit 6 staan in **geen** van de drie masks. De heals (bits 10, 11, 12, 18) staan wel in effect 0 en 1.
  Dus Eureka! werkt op de heals, maar niet op Shield en niet op Renew. **AFGELEID** uit de masks hierboven, die gemeten zijn.
- Kanttekening, niet nodig voor deze zin: Mind Flay (bit 23) krijgt wel de periodieke +10%, terwijl de tooltip
  "non-periodic" zegt. **GEMETEN** mask, de conclusie is AFGELEID.
- Dat 1259823 de Gnome-racial is: **AFGELEID** uit de sleutelnaam en de EUREKA-tabel (`ForeverHowToPlay.lua`,
  `PRIEST = 1259823`). Ik heb het ras-masker van 1259823 niet apart gemeten.

## Zin 2: `FRACE_PRI_OWN` (twee eigen spells per ras): TWIJFEL (alleen "from a quest")

Rijen in SkillLineAbility op de Priest-skilllines 56, 78 en 613, met RaceMask (**GEMETEN**). Namen uit SpellName,
levels uit SpellLevels.

| Ras | level 10 | level 20 |
|---|---|---|
| Human | Divine Grace 1277370 (7 rijen) | Feedback 13896 (5 rijen) |
| Dwarf | Desperate Prayer 13908 (7) | Chastise 1277331 (5) |
| Night Elf | Starshards 10797 (7) | **Elune's Grace 2651 (1 rij)** |
| Undead | Touch of Weakness 2652 (7) | Dark Sacrifice 1277324 (5) |
| Troll | Hex of Weakness 9035 (6) | Shadowguard 18137 (6) |
| Gnome | **Confounding Flash 1277455 (1 rij)** | Contingency Plan 1277462 (5) |

- Elk ras heeft twee eigen Priest-spells. Eén komt op 10, de andere op 20. **GEMETEN**.
- Fear Ward 6346 en Devouring Plague 2944 hebben in Forever RaceMask -1 (alle rassen). Het zijn dus geen ras-spells meer,
  en de zin noemt ze ook niet. **GEMETEN**.
- Alleen Elune's Grace en Confounding Flash hebben één rij. Alle andere ras-spells hebben 5 tot 7 rij-ids.
  **GEMETEN**. Dat de trainer die hogere ranks verkoopt is **AFGELEID**: de rijen bestaan, maar wie ze verkoopt staat op de server.
- Ik heb niet van elk extra rank-id de naam gecontroleerd. Wel gecontroleerd: 19236, 19296, 19261, 19281, 19308, 28377 en
  alle 1277xxx-ids. Dat Elune's Grace geen extra ranks heeft zonder ras-masker is niet apart gezocht.
- **"You get the first rank of each from a quest": NIET GEMETEN.** DB2 laat niet zien dat een quest de spell geeft.
  Daarom TWIJFEL. De rest van de zin klopt. Als de bouwchat geen bron voor de quest heeft, is dit een veilige zin:
  "Every race also has two Priest spells of its own, from level 10 and level 20. Your trainer sells stronger ranks of
  most of them, but not of Elune's Grace (Night Elf) or Confounding Flash (Gnome): see \"Your race's own spells\" in
  Your keys."

## Zin 3: `FWADV_PRI_5` (wand, Wand Specialization): KLOPT

- 14524 = Wand Specialization. Tooltip: "Increases your damage with Wands by 25%". **GEMETEN**.
- SpellEffect: aura 79, BasePoints 25, misc 126. **GEMETEN**.
- De talent-node (TraitNodeEntry 130579, TraitDefinition 135380) heeft MaxRanks 2. **GEMETEN**.
- TraitDefinitionEffectPoints 23489 koppelt def 135380, effect 0, aan Curve 83144. **GEMETEN**.
- CurvePoint 83144: rank 1 = 13, rank 2 = 25. Dus 2 punten = +25% in totaal, niet +50%. **GEMETEN**.
- `<T:1>` = Discipline: **AFGELEID**. De node zit in groepen 11608 en 12760-12764 en niet in de Shadow-groep 12772
  (GEMETEN). De code noemt tab 1 Discipline.
- "Some levelling guides take it first": **NIET GEMETEN** (web niet gelezen). De bewering is zacht ("some"), dus laag
  risico. Ik tel het niet als twijfel.
- "Early on your wand does a big part of your damage": gamepraktijk, **AFGELEID**, niet meetbaar in DB2.

## Zin 4: `FMAC_S_PRIEST_RENEW` (Shift = cheaper Rank 5, from level 32): TWIJFEL ("cheaper")

Renew-ranks (Forever-tooltips en SpellLevels, **GEMETEN**):

| Rank | Id | Level | Mana |
|---|---|---|---|
| 1 | 139 | 8 | 30 |
| 2 | 6074 | 14 | 65 |
| 3 | 6075 | 20 | 105 |
| 4 | 6076 | 26 | 140 |
| **5** | **6077** | **32** | **170** |
| 6 | 6078 | 38 | 205 |
| 7 | 10927 | 44 | 250 |
| 8 | 10928 | 50 | 305 |
| 9 | 10929 | 56 | 365 |
| 10 | 25315 | 60 | 410 |

- Rank 5 = 6077 = level 32: KLOPT. De rank-nummers zijn **AFGELEID** uit de volgorde van level en mana.
- "Cheaper" klopt pas vanaf level 38. Van level 32 tot 37 is rank 5 je hoogste rank. Gewone Renew kost dan ook 170 mana,
  dus Shift is niet goedkoper. **AFGELEID** uit de gemeten tabel.
- De macro: `[mod:shift] {6077:rank}`, anders `{139}` (code). Die doet wat de zin zegt, maar de zin belooft te vroeg
  "cheaper".
- Voorstel: "Renew on the friend under your mouse, else your friendly target, else you; Shift = Rank 5 (from level 32;
  cheaper than your top rank from level 38)."

## Zin 5: `FMAC_S_PRIEST_INNERFOCUS`: KLOPT

- Tooltip van 14751: "reduces the Mana cost of your next spell by 100% and increases its critical effect chance by 25%
  if it is a non-periodic spell". **GEMETEN**.
- SpellEffect (**GEMETEN**):
  - effect 0: PowerCost0 -100%, mask word0 0xD4F7FFFB, met bit 12 (Greater Heal);
  - effect 1: CritChance +25 (aura 107, vast getal), mask word0 0xD9F43E90, met bit 12.
- Greater Heal is niet-periodiek, dus krijgt het de +25 crit. **AFGELEID**.
- De macro: eerst `/cast` Inner Focus (14751), dan Greater Heal (2060) op mouseover, anders target, anders jezelf.
  Dat komt overeen met de zin.
- Kleine leesnoot: "+25% crit chance" is +25 procentpunt. Dat is precies hoe de tooltip het zegt, dus geen fout.

## Zin 6: `ForeverBlock_Priest.lua` r.94, CTRL-1 why: KLOPT (deels AFGELEID)

- "So you can heal": de tooltip van 15473 zegt "you may not cast healing spells while in this form". **GEMETEN**.
- Shadowform is een shapeshift-aura (aura 36, form 28). **GEMETEN**.
- Rechtsklik om te verlaten:
  - SpellMisc Attributes_0 van 15473 = 33882112 (0x02050000). Daarin staat bit 0x80000000 niet aan. **GEMETEN**.
  - Volgens mijn kennis van de attribuut-namen is dat de "aura mag niet weggeklikt worden"-vlag. De buff is dus gewoon
    weg te klikken. **AFGELEID**.
- "At the top right": de standaard-buffbalk staat rechtsboven. **AFGELEID**, niet in Forever bekeken.
- In-game test aanbevolen, maar ik zie geen reden voor twijfel.

## Zin 7: `FHOWTO_EARLY_HEAL_SFB_FMT`: TWIJFEL ("%s only turns it on")

- "No heal works in it": **GEMETEN** (tooltip, zie zin 6). Nuance: potions, bandages en de passieve heal van Vampiric
  Embrace genezen je wel. "No heal" slaat hier op je heal-spells. **AFGELEID**, mag blijven.
- "Right-click its icon at the top right": zie zin 6, KLOPT (AFGELEID).
- **"(%s only turns it on)": NIET GEMETEN.** DB2 zegt niet of nog eens op Shadowform drukken de vorm uitzet.
  - Shadowform heeft de vlag 0x00010000. Volgens mijn kennis van de attribuut-namen is dat "not while shapeshifted".
  - Maar Cat Form 768 heeft diezelfde vlag (Attributes_0 = 327696), en een druid zet zijn vorm wél uit door nog eens te drukken.
  - De vlag beslist het dus niet. **GEMETEN** waarden, conclusie **AFGELEID**.
  - Dit moet in-game getest worden: in Shadowform nog eens op Ctrl-1 drukken.
- Valt de test uit als "zet hem ook uit", dan is dit voorstel: "Low on health, in %s? Leave it first: press %s again or
  right-click its icon at the top right. No heal works in it. Then %s." Valt de test uit als "doet niets", dan klopt de
  zin zoals hij nu is.

## Zin 8: `ForeverTalentNext.lua` r.375-377 (Shadow-noot): TWIJFEL (de gids-beweringen)

- "Takes Vampiric Embrace at 27 (the talent opens at 25)":
  - VE (node 105820) zit in groep 11619. Die groep heeft TraitCond 43493: 15 punten in groep 12772 (de Shadow-groep,
    met Spirit Tap), currency 3820. **GEMETEN**.
  - TraitCurrencySource 3820 geeft 1 punt per level van 10 tot 60, plus de perks "Talented Rank 1-5". **GEMETEN**.
  - Dus zonder perks valt het 16e punt op level 25 en het 18e op 27. **AFGELEID**.
  - De volgorde in de code is Wand Spec 2, Spirit Tap 5, Imp. SW:P 2, Shadow Focus 3, Mind Flay 1, Imp. Mind Flay 2,
    Imp. Mind Blast 2, en dan VE. Dat is 15 Shadow-punten vóór VE, en VE is het 18e punt.
  - Conclusie: "at 27" en "opens at 25" KLOPPEN. Dat de 6 Shadow-nodes vóór VE in groep 12772 zitten is **AFGELEID**.
  - Nuance: met de Talented-perks kan het tot 5 levels eerder. Zin 17 zegt dat al.
- **"Every guide levels as Shadow; Icy Veins and Mobalytics stay Discipline-heavy until 40, then respec": NIET GEMETEN**
  (web niet gelezen). De zin spreekt zichzelf ook tegen: "every guide" levelt als Shadow, maar twee gidsen blijven
  Discipline-zwaar tot 40. Daarom TWIJFEL.
- Voorstel, zonder de gids-claims: "Most levelling guides go Shadow; some stay Discipline-heavy until 40, then respec. This
  order takes Vampiric Embrace at 27 (the talent opens at 25): if the game refuses it, MH names the next talent."
  Alleen gebruiken als de bouwchat een bron heeft voor "some stay Discipline-heavy". Anders schrapt hij dat deel.

---

## Wat niet gemeten is (open)

1. Zin 2: dat de eerste rank van elke ras-spell uit een quest komt (DB2 toont geen quest-beloning; web of in-game nodig).
2. Zin 7: of nog eens op Shadowform drukken de vorm uitzet (alleen in-game te zien).
3. Zin 8, en een beetje zin 3: wat de levelgidsen (Icy Veins, Mobalytics, andere) echt aanraden. Web niet gelezen.
4. Zin 6 en 7: de rechtsklik in-game en de plek van het icoon (rechtsboven). Afgeleid, niet bekeken.
5. Zin 2: namen van een paar extra rank-ids, en of Elune's Grace ranks zonder ras-masker heeft. Niet allemaal nagelopen.
6. Zin 1: het ras-masker van 1259823 (Gnome) niet apart gemeten.
