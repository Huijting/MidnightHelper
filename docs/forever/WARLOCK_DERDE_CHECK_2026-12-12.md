# Warlock derde check (beslissend), WoW Forever, 12 dec 2026

Alleen gemeten. Er is geen code veranderd.
Bron voor de spelgegevens: Blizzards DB2-tabellen voor Forever, build 1.60.1.71346 (via `tools/gamedata.py`, wago.tools CSV), en Wowhead Forever-tooltips (nether.wowhead.com/forever). Alles gelezen op 12 dec 2026.

- GEMETEN = ik heb het zelf gezien in een bron met naam en datum.
- AFGELEID = ik heb het beredeneerd.

## Kort

| Punt | Tekst | Oordeel |
|---|---|---|
| 1 | FWADV_WLK_7: "a Wizard Oil works on top" | KLOPT. Eén kleine fout: de link wijst naar Wizard Oil, maar die werkt pas vanaf level 40. |
| 2 | FRACE_GNO_C_WLK: "DoT spells get nothing from Eureka" | FOUT, want het is te stellig. Immolate krijgt wél iets: het kost minder mana en de eerste klap doet meer. |

---

## Punt 1: FWADV_WLK_7, Wizard Oil bovenop Firestone/Spellstone

### Oordeel: KLOPT. Pas wel de level-fout aan.

### Waarom

1. **GEMETEN, officiële Blizzard-bron.** "World of Warcraft: Forever Class Deep Dives — Rogue and Warlock", gepubliceerd 7 oktober:
   https://worldofwarcraft.blizzard.com/en-us/news/24310968
   Letterlijk: *"Firestone and Spellstone now apply Weapon Imbues, that can be stacked with other temporary enchantments like Wizard Oil."*
   Hetzelfde artikel zegt ook:
   - *"Firestone grants increased Fire damage and critical strike chance"*
   - *"Spellstone grants increased Shadow damage and spell haste"*
   - "Improved Firestone" en "Improved Spellstone" zijn geschrapte talenten.
   - Voor Rogues staat er iets vergelijkbaars: gif mag samen met Weightstones en Sharpening Stones op het wapen.
2. **GEMETEN, tweede bron.** Warcraft Tavern (Luxrah, 7 okt 2026) citeert dezelfde zin:
   https://www.warcrafttavern.com/forever/news/poison-pets-rogue-warlock-deep-dive-for-wow-forever/
3. **GEMETEN, latere bron.** lfcarry, bijgewerkt 3 dec 2026, zegt: *"Firestone/Spellstone apply as 60-minute weapon imbues."* Wizard Oil wordt daar niet genoemd. Ik zag geen hotfix die het stapelen terugdraait. Let op: dat ik niets vond, bewijst niet dat zo'n hotfix er niet is.
   https://lfcarry.com/guides/wow-forever-patch-notes
4. **GEMETEN, DB2 (Forever 1.60.1.71346).** De stenen en de olie gebruiken een ander soort effect.

   | Ding | Item | Use-spell | Effect | Enchant (misc) |
   |---|---|---|---|---|
   | Lesser Firestone (uit Create Firestone 6366) | 1254 | 758 "Firestone" | 360 | 1803 |
   | Firestone | 13699 | 17945 "Firestone" | 360 | 1823 |
   | Spellstone (uit Create Spellstone 2362) | 5522 | 1237152 "Spellstone" | 360 | 8059 |
   | Spellstone | 13602 | 1237156 | 360 | 8060 |
   | Wizard Oil | 20750 | 25121 "Wizard Oil" | 54 | 2627 |
   | Brilliant Wizard Oil | 20749 | 25122 "Brilliant Wizard Oil" | 54 | 2628 |

   Effect 360 komt in deze DB2 ook voor bij Rogue-gif en Shaman-imbues:
   - Rogue-gif: 2823 Deadly Poison, 8679 Instant Poison, 13219 Wound Poison, en meer.
   - Shaman-imbues: 8017 Rockbiter, 8024 Flametongue, 8033 Frostbrand, 8232 Windfury, en meer.

   Effect 54 is de gewone tijdelijke betovering, zoals olie en slijpsteen.
5. **AFGELEID.** Effect 360 is een apart imbue-vakje naast het gewone vakje voor een tijdelijke betovering (effect 54). Daarom kunnen ze samen op één wapen. Dat past precies bij wat Blizzard schrijft. Helper B had gelijk over 360 tegenover 54. Maar dat verschil laat juist zien dat het stapelen werkt, niet dat het niet werkt.
6. **GEMETEN, Wowhead Forever-tooltips, 12 dec 2026.**
   - Lesser Firestone 1254: item level 28. *"Use: Imbues your weapon with Fire, increasing your spell critical strike chance by 1% and the damage done by your Fire spells by up to 10."* Dus de steen gaat op het wapen, niet in de off-hand.
   - Spellstone 5522: item level 36. *"Use: Imbues your weapon with Shadow, increasing your spell haste by 1% and the damage done by your Shadow spells by up to 14."*
   - Minor Wizard Oil 20744: *Requires Level 5*.
   - Lesser Wizard Oil 20746: *Requires Level 30*.
   - Wizard Oil 20750: *Requires Level 40*.
   - Alle drie de oliën: 30 minuten en 5 charges.
7. **De level-fout (AFGELEID uit punt 6).** De tekst noemt "(level 28)" en linkt direct daarna naar Wizard Oil (20750). Maar die olie werkt pas vanaf level 40. Op level 28 kan de speler alleen Minor Wizard Oil gebruiken. Lesser Wizard Oil kan vanaf level 30.
8. **Niet gemeten.** Helper A noemde ook "Wowhead 9 dec 2026", maar die bron heb ik niet gevonden. Dat is niet erg, want de Blizzard-bron van 7 okt is officieel en zegt het letterlijk. Ook de leerlevels 28 en 36 van spell 6366 en 2362 heb ik in deze ronde niet gemeten.

### Voorstel (Engels). Alleen het eerste stuk verandert, de rest blijft gelijk.

Kies A of B.

**A:**
> `<S:6366> (level 28) and <S:2362> (level 36) put the stone on your weapon, not in your off-hand. A wizard oil works on top: <I:20744|Minor Wizard Oil> from level 5, <I:20746|Lesser Wizard Oil> from level 30, <I:20750|Wizard Oil> from level 40.` (rest ongewijzigd: `<S:1454> gives more mana ...`)

**B, korter:**
> `<S:6366> (level 28) and <S:2362> (level 36) put the stone on your weapon, not in your off-hand; a wizard oil works on top (<I:20746|Lesser Wizard Oil> from level 30, <I:20750|Wizard Oil> from level 40).` (rest ongewijzigd)

Test voor Rob (niet nodig, wel extra zekerheid): doe een steen op het wapen en daarna een olie op hetzelfde wapen. Kijk of beide in de tooltip van het wapen blijven staan.

---

## Punt 2: FRACE_GNO_C_WLK, Gnome-racial Eureka (1259821) voor een Warlock

### Oordeel: FOUT. De tekst is te stellig.

Huidige tekst: *"Your damage over time (DoT) spells get nothing from <S:EUREKA>. <S:689>, <S:1120> and <S:1316697> do."*

Het tweede deel klopt. Het eerste deel klopt niet voor Immolate.

### Waarom

1. **GEMETEN, Wowhead Forever-tooltip 1259821 (12 dec 2026).** *"Your non-periodic damaging abilities have their Mana cost reduced by 10% and deal 10% more damage for 8 sec."* Cooldown 2 minuten, alleen voor Warlocks.
2. **GEMETEN, SpellEffect 1259821 (DB2 1.60.1.71346).** Alle vier de effecten zijn hieronder te zien. Effect 0, 1 en 2 hebben aura 108, een procent-modifier.

   | Effect | Misc | Waarde | Mask0-bits | Mask1-bits |
   |---|---|---|---|---|
   | 0 | 14 | -10 | 0,2,3,5,6,7,8,14,19 | 7,18,23 |
   | 1 | 0 | +10 | 0,2,5,6,7,8,19 | 7,23 |
   | 2 | 22 | +10 | 3,14 | 18 |
   | 3 | aura 4 (dummy) | 1 | – | – |

   **AFGELEID (TrinityCore SpellModOp):** misc 14 = manakosten, misc 0 = directe schade, misc 22 = schade per tick. De waarden (-10 / +10 / +10) passen bij de tooltip.
3. **GEMETEN, welke spell bij welke bit hoort (SpellClassOptions, klasse-set 5 = Warlock, plus SpellName).**

   **Mask0:**
   - bit 0: Shadow Bolt (686)
   - bit 1: Corruption (172)
   - bit 2: Immolate (348 en ranks)
   - bit 3: Drain Life (689)
   - bit 5: Rain of Fire (5740, schade-spell 1282380)
   - bit 6: Hellfire (1949/5857) en Soul Fire (6353, ook mask1 bit 7)
   - bit 7: Shadowburn (17877)
   - bit 8: Searing Pain (5676)
   - bit 10: Bane of Agony (980)
   - bit 14: Drain Soul (1120)
   - bit 19: Death Coil (6789)
   - bit 31 + mask1 bit 2: Bane of Doom (603)

   **Mask1:**
   - bit 0: Siphon Life (18265)
   - bit 18: Wrack (1316697) en Haunt (403501/1293693)
   - bit 23: Conflagrate (17962)
4. **GEMETEN, Immolate 348.** Deze spell heeft twee soorten schade:
   - een directe klap (Effect 2, waarde 8);
   - een brand per 3 seconden (aura 3).

   Bit 2 staat wel in de mana-mask en in de directe-schade-mask (misc 0). Bit 2 staat níet in de tick-mask (misc 22).
5. **GEMETEN, structuur. AFGELEID, betekenis.** Blizzard maakt in dezelfde DB2 zelf onderscheid tussen directe schade en tick-schade:
   - Emberstorm 17954 heeft misc 0 (mask 868) én een aparte misc 22 (mask 100) voor Immolate, Rain of Fire en Hellfire.
   - Shadow Mastery 18271 heeft ook misc 0 én misc 22.
   - Improved Immolate 17815 heeft alleen misc 0 op bit 2, voor de "initial damage".

   Dus misc 0 geldt alleen voor de directe klap, en voor ticks is misc 22 nodig. Let op: Blizzard noemt Emberstorm en Improved Immolate geschrapt. De regels laten alleen zien hoe de data werkt.
6. **Wat de Warlock echt krijgt.** De bits zijn GEMETEN. Wat ze in het spel doen is AFGELEID uit punt 2 en 5.

   | Spell | Mana -10% | Schade +10% |
   |---|---|---|
   | Shadow Bolt, Searing Pain, Soul Fire, Shadowburn, Death Coil, Conflagrate, Rain of Fire, Hellfire | ja | ja |
   | Immolate | ja | alleen de eerste klap, de brand niet |
   | Drain Life, Drain Soul, Wrack | ja | ja, op elke tick |
   | Corruption, Bane of Agony, Bane of Doom, Siphon Life | nee | nee |
   | Haunt (als je die hebt) | ja | nee (bit 18 staat niet in misc 0, en Haunt heeft geen ticks) |

7. **Conclusie.** "Your DoT spells get nothing" klopt voor de pure DoTs: Corruption, de Banes en Siphon Life. Ze worden zelfs niet goedkoper. Het klopt niet voor Immolate. Immolate wordt 10% goedkoper en de eerste klap doet 10% meer. De tooltip zegt "non-periodic", maar Drain Life, Drain Soul en Wrack krijgen de bonus wél per tick (misc 22). Dat deel van de huidige tekst klopt dus.

### Voorstel (Engels)

**B, mijn advies:** veilig, en noemt alleen spells die de speler zeker heeft.
> `Pure damage over time (DoT) spells like <S:172> get nothing from <S:EUREKA>. <S:348> costs less and its first hit does more, but its burning does not. <S:689>, <S:1120> and <S:1316697> get the full bonus on every tick.`

**A, uitgebreider:**
> `<S:EUREKA> does nothing for <S:172>, <S:980>, <S:603> and <S:18265>. <S:348> costs less and its first hit does more, but its burning does not. <S:689>, <S:1120> and <S:1316697> get the full bonus on every tick.`

Bij A: of Bane of Agony (980), Bane of Doom (603) en Siphon Life (18265) in Forever echt voor de speler te leren zijn, heb ik niet gemeten. Ik heb alleen hun klasse-bits gemeten. Gebruik A alleen als de bouwchat dat al weet.

### Test voor Rob (zekerheid over de Immolate-brand)

1. Cast Immolate twee keer op een trainingspop: één keer zonder Eureka en één keer direct na Eureka.
2. Vergelijk in het combat log:
   - de eerste klap: verwacht ongeveer +10% met Eureka;
   - de brand-ticks: verwacht geen verschil.
3. Kijk ook naar de manakosten in de tooltip terwijl Eureka aan staat. Verwacht 10% minder.

---

## Buiten de opdracht (niet gemeten, alleen een vlag)

Regel 5540 (FRACE_GNO_2, algemene tekst) zegt *"Damage over time (DoT) does not count; spells you keep casting (channeled) do."* Bij de Warlock telt Wrack mee: aura 3 per 1 seconde, en misc 22 op mask1 bit 18. Of Wrack een channel is, heb ik niet gemeten. Die regel misschien eens nalopen.

## Bronnen

- Blizzard, 7 okt 2026: https://worldofwarcraft.blizzard.com/en-us/news/24310968
- Warcraft Tavern, 7 okt 2026: https://www.warcrafttavern.com/forever/news/poison-pets-rogue-warlock-deep-dive-for-wow-forever/
- lfcarry, bijgewerkt 3 dec 2026: https://lfcarry.com/guides/wow-forever-patch-notes
- Wowhead Forever-tooltips (nether.wowhead.com/forever), 12 dec 2026: spell 1259821; items 1254, 5522, 20744, 20746, 20750.
- DB2 Forever build 1.60.1.71346 (wago.tools via `tools/gamedata.py`), 12 dec 2026. Tabellen: SpellEffect, SpellClassOptions, SpellName, ItemXItemEffect, ItemEffect.
