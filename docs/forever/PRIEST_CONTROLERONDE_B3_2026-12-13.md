# Priest-controleronde Forever, ronde B, stuk 3 (13 dec 2026)

## Wat

Tweede, onafhankelijke controle van wat MH over de Priest zegt in WoW Forever. Het rapport van de andere helper heb ik niet gelezen.
Ik heb niets in de code veranderd.

Wat ik controleerde:
- `Modules/ForeverHowToPlay.lua` r.737-778: het blok "Holy: healer" en het blok "Shadow: damage from a distance".
- `Locales/enUS.lua`: `FRACE_GNO_C_PRI` (r.5555), `FWADV_PRI_5` (r.5599) en `FWADV_PRI_7` (r.5600). Elke `<S:id>` heb ik gevolgd.
  Een grep naar `FWADV_PRI_` en `FRACE_*_PRI` gaf alleen deze drie sleutels.
- `ForeverTalentNext.lua`: PRIEST, ORDERS[2] (Holy) en ORDERS[3] (Shadow).
- `ForeverMainStats.lua`, `ForeverDirection.lua` en `ForeverWeapons.lua` (r.430-446): alles over PRIEST.

## Bronnen (build + datum)

- **DB2 Forever, build 1.60.1.71346.** Gelezen via `tools/gamedata.py` (wago.tools CSV, `--game forever`) op 13 dec 2026.
  Tabellen: SpellName, SpellLevels, SkillLineAbility, Spell (tekst), SpellEffect, SpellCooldowns, SpellPower,
  SpellAuraOptions, SpellClassOptions, SpellMisc, TraitTree/TraitNode/TraitNodeEntry/TraitDefinition, TraitCond,
  TraitNodeGroupXTraitCond, TraitEdge, TraitDefinitionEffectPoints, CurvePoint, SkillRaceClassInfo en ItemSparse.
- **Rekenregel talentniveau (AFGELEID).** Het eerste punt komt op level 10, dus op level L heb je L-9 punten.
  Een poort van "N punten in deze tak" geeft daarom als vroegste level N+10:
  5→15, 10→20, 15→25, 20→30, 25→35, 30→40.
- Priester-takken in boom 1114: groep 11608 = Discipline, 11615 = Holy, 11622 = Shadow.

## Telling

- **2 FOUT.**
- **3 twijfel.** Die tel ik niet als fout.
- Ongeveer 75 beweringen zijn gecontroleerd en goed.
- **0 PI-beweringen** in mijn deel.

---

## FOUT 1: Eureka! werkt niet op Power Word: Shield

**Waar:** `Locales/enUS.lua` r.5555, `FRACE_GNO_C_PRI`.

**Oude tekst:**
`<S:EUREKA> also works on your heals and on <S:17>, but not on <S:139> (it heals over time).`

**Waarom (GEMETEN, DB2 1.60.1.71346, 13 dec 2026):**
- Eureka! 1259823 zegt in zijn eigen tekst: "Your non-periodic damaging or healing abilities ...". Een schild is geen schade en geen heal.
- Beide effecten van Eureka! (misc 14 = manakosten, en schade/heling) hebben `EffectSpellClassMask_0 = 150224528` (0x08F43E90).
  Daarin staan de bits 4, 7, 9, 10, 11, 12, 13, 18, 20, 21, 22, 23 en 27.
- `SpellClassOptions` (SpellClassSet 6 = Priest) gaf deze maskers:

  | Spell | Masker | Bit | In Eureka? |
  |---|---|---|---|
  | Power Word: Shield 17 | 1 | 0 | **nee** |
  | Renew 139 | 64 | 6 | nee |
  | Smite 585 | 128 | 7 | ja |
  | Prayer of Healing 596 | 512 | 9 | ja |
  | Heal 2054 | 1024 | 10 | ja |
  | Flash Heal 2061 | 2048 | 11 | ja |
  | Lesser Heal 2050 | 262144 | 18 | ja |

- Conclusie:
  - "works on your heals" klopt.
  - "not on Renew" klopt.
  - "works on Power Word: Shield" klopt **niet**.

**Voorstel nieuwe Engelse tekst:**
`<S:EUREKA> also works on your heals, but not on <S:17> (it is a shield, not a heal) or on <S:139> (it heals over time).`

---

## FOUT 2: verkeerd spell-id voor Wand Specialization bij de Priest

**Waar:**
- `Locales/enUS.lua` r.5599, `FWADV_PRI_5`.
- Dezelfde vergissing staat in het commentaar van `Modules/ForeverWeapons.lua` r.436-437: "Ids GEMETEN ... Wand Specialization 6057".

**Oude tekst:**
`Pick a wand by its damage per second. Early on your wand does a big part of your damage. Some levelling guides take <S:6057> (<T:1>, 2 points: +25 percent) first.`

**Waarom (GEMETEN, DB2 1.60.1.71346, 13 dec 2026):**
- De Priest-talent staat in boom 1114, node 105850, groep 11608 (Discipline), maxRanks 2.
  Die node wijst naar **spell 14524**, niet naar 6057.
- Spell 6057 is een andere "Wand Specialization", met basiswaarde 13.
  `ForeverTalentNext.lua` gebruikt 6057 alleen voor node 105815 (r.448, een andere boom). Voor de Priest gebruikt het zelf al 14524 (r.378).
- De getallen in de tekst kloppen wel. TraitDefinitionEffectPoints 23489 → Curve 83144 geeft rank 1 = 13 en rank 2 = 25.
  "2 points: +25 percent" is dus juist.
- Gevolg voor de speler (AFGELEID): de naam blijft gelijk, want beide spells heten "Wand Specialization". Maar een tooltip of link naar 6057 hoort bij de verkeerde talent.

**Voorstel nieuwe Engelse tekst** (alleen het id verandert):
`Pick a wand by its damage per second. Early on your wand does a big part of your damage. Some levelling guides take <S:14524> (<T:1>, 2 points: +25 percent) first.`

Voor het commentaar in ForeverWeapons.lua r.437: "Wand Specialization 14524 (Priest tree 1114, node 105850); 6057 is a different tree's".

---

## Twijfel (niet als FOUT geteld)

1. **Vampiric Embrace "at 30"** (ForeverHowToPlay r.770).
   - GEMETEN: de poort in de boom is 15 punten, dus vroegste level 25. SpellLevels van 15286 is 30.
   - De tekst volgt SpellLevels (30). De eigen volgorde in ForeverTalentNext neemt VE op level 27; dat staat al als notitie in de code.
   - Welke van de twee het spel echt afdwingt, is niet gemeten. Advies: in het spel nakijken of VE op 25-29 te gebruiken is.
2. **Shadowform "at 40" en Mind Flay "from 20"** zijn de vroegste levels.
   - Dat klopt met de poorten: Shadowform 30 → 40, Mind Flay 10 → 20.
   - Maar de eigen Shadow-volgorde van MH zet eerst 2 punten in Wand Specialization (Disc). Daardoor komt Mind Flay daar op 22 en Shadowform op 42 (AFGELEID, punten geteld).
   - Geen fout, wel een klein verschil voor wie de MH-volgorde volgt.
3. **"Shadow has no spell that hits many enemies at once"** (r.759).
   - GEMETEN: Mind Sear 413259/413260/415738 heeft alleen spell level 1 en hoort bij SoD-rijen (acq 3). Het is geen gewone Forever-spell (AFGELEID).
   - Holy Nova is een Holy-talent.
   - Devouring Contagion (Shadow-talent) springt Devouring Plague over naar 2 vijanden binnen 10 yd als het doel sterft. Dat is geen "tegelijk raken".
   - De zin houdt stand, maar is streng geformuleerd.

---

## Gecontroleerd en goed

Bron: steeds DB2 Forever 1.60.1.71346, gelezen 13 dec 2026. "GEMETEN" tenzij anders vermeld.

**Holy-blok (r.737-757)**
- Levels (SpellLevels):
  - Lesser Heal 2050: 1. PW:Shield 17: 6. Renew 139: 8. Fade 586: 8. Resurrection 2006: 10.
  - Inner Fire 588: 12. Cure Disease 528: 14. Heal 2054: 16. Dispel Magic 527: 18.
  - Flash Heal 2061: 20. Holy Fire 14914: 20. Fear Ward 6346: 20.
  - Prayer of Healing 596: 30. Divine Spirit 14752: 30. Abolish Disease 552: 32. Greater Heal 2060: 40.
- Fear Ward: geen rasbeperking in SkillLineAbility.
- Divine Spirit is een gewone trainer-spell (class 16, ranks op 30/40/50/60) en geen talent.
  Een grep in de boomuitvoer vond geen node voor Divine Spirit. De positieve controle (de SkillLineAbility-regels) werd wel gevonden.
- Talentpoorten:
  - Holy Nova: poort 10 → 20. SpellLevels 20 klopt daarmee.
  - Holy Binding: poort 15 → 25.
  - Spirit of Redemption: poort 20 → 30.
  - Spiritual Healing: poort 25 → 35.
  - Prayer of Mending: poort 30 → 40, met een edge vanaf Spirit of Redemption ("you need Spirit of Redemption first" klopt).
- Holy Nova 15237:
  - "hurts enemies around you and heals your group, without threat" klopt: "These effects cause no threat", schade rond de caster en heling van de party.
  - "instant": CastingTimeIndex 1 (GEMETEN). Dat is dezelfde index als PoM en VE; Flash Heal heeft index 16 als positieve controle. Dat index 1 instant betekent, is AFGELEID.
  - "only works right around you" klopt: "within $a1 yards" rond de caster.
- Holy Binding: 50%, dus "heals you for half" klopt.
- Prayer of Mending 401859:
  - Heelt als het doel schade krijgt en springt naar een groepslid.
  - "Jumps up to $s2" met s2 = 5: "up to 5 times" klopt.
  - CategoryRecoveryTime 10000: "cooldown 10 seconds" klopt.
  - De tekst laat weg dat PoM ook afgaat op "non-periodic healing". Dat is weglating, geen fout.
- Prayer of Healing 596: "heals the target and their party", dus "heals the group of the player you pick" klopt.
- Rank-levels:
  - 50-regel: PoM 1240826/1313379 op 50, Holy Nova-ranks op 52, PoH 10960 op 50, Renew 10928 op 50 en 10929 op 56.
  - 60-regel: PoM 1240827/1313381, Holy Nova, PoH 10961/25316 en Renew 25315, allemaal op 60.
- Prayer of Fortitude:
  - 21562 op 48 en 21564 op 60.
  - Boek: item 17413 "Codex: Prayer of Fortitude", reqLevel 48, kwaliteit 3 (= rare). Item 17414 "... II", reqLevel 60, kwaliteit 3. "From a rare book" klopt.
  - "Not the trainer" is AFGELEID uit het bestaan van het boek. Welke spell het boek leert, kwam niet uit ItemEffect.

**Shadow-blok (r.758-778)**
- Levels:
  - SW:Pain 589: 4. Mind Blast 8092: 10. Psychic Scream 8122: 14.
  - Devouring Plague 2944: 20, baseline met class 16.
  - Mind Control 605: 30. SW:Death 1309595: 32. Levitate 1706: 34.
- Talentpoorten:
  - Mind Flay: poort 10 → 20. SpellLevels 20.
  - Improved Mind Flay: poort 10, met een edge vanaf Mind Flay.
  - Silence: poort 20 → 30.
  - Darkness: poort 25 → 35.
  - Shadowform: poort 30 → 40, met een edge vanaf VE ("you need Vampiric Embrace first" klopt).
- Mind Blast:
  - CategoryRecoveryTime 8000: "cooldown 8 seconds" klopt.
  - De tekst "causes a high amount of threat" bevestigt de fout "Opening with Mind Blast in a group".
- Devouring Plague: "Damage ... heals the caster" en CategoryRecoveryTime 24000. Beide kloppen.
- Vampiric Embrace 15286:
  - s1 = 10% voor de party, s2 = +100% voor jezelf. Dat maakt 20% voor jou (AFGELEID). De tekst klopt.
- Silence 15487: interrupt en RecoveryTime 45000. Klopt.
- Shadowform 15473:
  - +10% Shadow-schade, Shadow-spells kosten 50% minder, 15% minder fysieke schade, geen heals. Klopt.
  - Weglating: Shadowform geeft ook een hogere critbonus voor Shadow-spells.
- SW:Death 1309595 (en de ranks 1309633/1309635/1309636):
  - "backlash damage equal to $s3% of your maximum health", met effect 3 basis 30. "you lose 30% of your own health" klopt (r.767 en r.776).
  - Let op: 401955 is een SoD-versie met 50%. Die geldt niet voor Forever.
- Improved Mind Flay: elke tick +20% op de vorige. "the last tick is the strongest" klopt.
- Rank-levels:
  - 50-regel: Mind Flay 17314 op 52, Mind Blast 10946 op 52 en 10947 op 58, SW:Pain 10893 op 50 en 10894 op 58, DP 19279 op 52, SW:Death 1309636 op 56.
  - 60-regel: Mind Flay 18807 op 60, DP 19280 op 60.
- "You already have ... at 10" (Smite, SW:Pain, PW:Shield, Fade, wand): de levels hierboven kloppen. Wands 5009 heeft acq 2, dus de spell is automatisch bekend.

**ForeverTalentNext (PRIEST)**
- Holy-volgorde: 18 Disc + 33 Holy = 51.
  - Elke poort wordt gehaald: Holy Nova na 13 Holy-punten, Holy Binding na 18, SoR na 20, Spiritual Healing na 25, PoM na 30 (op level 40).
  - De maxRanks kloppen: Inspiration 3, Spiritual Guidance 5, Spiritual Healing 3.
  - Telling is AFGELEID, maxRanks en poorten GEMETEN.
- Shadow-volgorde: 20 Disc (incl. Wand Spec 2) + 31 Shadow = 51.
  - VE na 15 Shadow-punten, Darkness na 25, Shadowform na 30.
  - De maxRanks kloppen: Spirit Tap 5, ISWP 2, Shadow Focus 5, IMF 2, IMB 5, VE 1, Shadow Weaving 3, Devouring Contagion 2, Darkness 5, Shadowform 1.
- Wand Specialization-node 105850 → 14524 (r.378). Juist.

**ForeverMainStats / FWADV_PRI_7**
- "healing line ... about a third as much damage (the line shows both numbers)": GEMETEN aan Forever-items.
  - 22748 "Increase Healing 55": heling 55, schade 19 (0,35).
  - 23796 "Increase Healing 24": heling 24, schade 8 (0,33).
  - Beide teksten noemen beide getallen.
- `schools = { "SHADOW", "HOLY" }` past bij de spells. AFGELEID.

**ForeverDirection / ForeverWeapons (wapens en pantser)** — SkillRaceClassInfo, Priest = bit 16:
- **Cloth-only** klopt:
  - Cloth 415 heeft masker 1503 (met 16).
  - Leather 414 (1103), Mail 413 (68, 3) en Plate 293 (3) hebben geen 16.
- **"no swords, axes or two-handed maces"** klopt:
  - Swords 43 heeft maskers 1, 398, 12 en 128. Axes 44 heeft 4, 66 en 9. 2H Maces 160 heeft 2, 1024, 1, 64 en 1089. Geen van alle bevat 16.
  - Maces 54 (82), Staves 136 (277), Daggers 173 (208) en Wands 228 (400) bevatten wel 16.
- Commentaar ForeverWeapons r.433 "Wand Specialization 2 ranks 13/25%" klopt voor de Priest-boom: Curve 83144 geeft 1 → 13 en 2 → 25.

---

## Niet gecontroleerd

- Toetsadvies: welke toets bij welke spell hoort (F4, Ctrl-2, block D en dergelijke). Dat is een ontwerpkeuze, geen spelfeit.
- Guide-uitspraken:
  - "the guides advise questing with Smite and your wand".
  - "Most guides level as Shadow; some play Discipline until 40".
  - "Some levelling guides take Wand Specialization first".
  - De stat-volgorde in FWADV_PRI_7 en ForeverMainStats (spell damage > Int > Spirit; healer Int = Spirit).
  - Geen guides gelezen.
- "a perk can bring them up to 5 levels sooner" (de Legacy-perk Talented). Niet gemeten.
- "Holy Nova ... costs a lot of mana" en "Flash Heal ... fast but expensive". Relatief. Holy Nova kost 185 mana op rank 1 (GEMETEN); ik heb het niet vergeleken met de andere heals.
- "Resurrection ... outside a fight only". Niet gemeten.
- Gedeelde caster-regels FWADV_CAST_1..4/NEWTYPE/6: wands zonder spell damage, 0,5 s stilstaan, ~74% staven en ~66% dolken. Die zijn niet Priest-eigen en niet opnieuw gemeten.
- Waarden per rank van talenten, behalve Wand Specialization.
- Welke spell het boek 17413 precies leert (ItemEffect gaf geen regel terug).

## PI — na 16 dec opnieuw

- In mijn deel (Holy- en Shadow-blok, FWADV_PRI_5/7, FRACE_GNO_C_PRI, de Holy- en Shadow-volgorde) staat **geen** bewering over Power Infusion.
  - Een grep naar "Power Infusion|105836|10060" in ForeverTalentNext.lua gaf niets. Positieve controle: "Shadowform|Wand Specialization" gaf r.378/392/448.
- Alleen genoteerd, niet beoordeeld:
  - Power Infusion 10060 heeft SpellLevels 40, class 16 en acq 0. Tekst: "+$s2% spell damage and healing", met basis 20.
  - Node 105836 zit in de Disc-tak (poort 30) en volgt na Penance.
