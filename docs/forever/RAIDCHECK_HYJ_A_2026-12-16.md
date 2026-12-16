# RAIDCHECK Hyjal Summit - ronde A - 16 dec 2026

Raid: Hyjal Summit (map 2981, 13 bazen), WoW Forever, build 1.60.1.71427 (DB2, 16 dec 2026).
Onze tekst is van 11 dec. Raids openden 9 dec. Dit is ronde A; ronde B volgt onafhankelijk.
Alleen gelezen. Geen addon-bestand aangeraakt, geen git, niets onder `docs/` gelezen.

Labels: GEMETEN = gezien in een genoemde bron met datum. AFGELEID = door mij geredeneerd.
Regel: twee onafhankelijke bronnen = bevestigd. Een lege zoekactie bewijst niets.

Statuswoorden: KLOPT / FOUT / NU BEVESTIGD (guess eraf) / NOG ONZEKER.

## Bronnenlijst (afkortingen)

- METHOD = Method.gg Hyjal Summit gidsen, 7-15 dec (o.a. Gharalis, Kathris, Nythus, Council, Minderel, Sylvestris).
- MOBA = Mobalytics Forever gidsen, 11-13 dec.
- PULL = pullplan.net Hyjal Summit (gevechtslogs): Gharalis 12 dec, Sylvestris 12/13 dec, Council 13 dec.
- CC = Conquest Capped, 13 dec.
- WCM = warcraftmaps.com, 14 dec ("Datamined (Wowhead)/(WoWSims)").
- WT = Warcraft Tavern, https://www.warcrafttavern.com/forever/guides/hyjal-summit/ (zonder datum).
- IV = Icy Veins, 12 dec.
- MUSC = Muscalab, 10 dec.
- UM = Umbral Market, 12 dec (logs).
- FS = Forever Sync, 13 dec.
- WFBE = wowforever.be, 15 dec.
- WH = Wowhead Forever, "Hyjal Summit Rewards Guide: Loot & Item Levels" (Serenal), bijgewerkt 14 dec,
  https://www.wowhead.com/forever/guide/raids/hyjal-summit/rewards-loot-item-levels
- BLIZZ = https://news.blizzard.com/en-us/article/24315281/wow-forever-hotfixes-december-14-2026 en
  forumpost Kaivax https://us.forums.blizzard.com/en/wow/t/wow-forever-raid-adjustments-%E2%80%93-december-10/2446356

## Per sleutel

### Algemeen

- FDG_HY_INFO_ROUTE - FOUT (gedeeltelijk). Zie kopje Route. "Only the north wing's order is known" klopt niet meer:
  alle bronnen geven nu per vleugel dezelfde lijstvolgorde, maar GEEN bron noemt een bevestigde kill-volgorde (FS 13 dec: "No list is a confirmed kill order").
  Voorstel: "Bandalar comes first. Then three wings of three bosses, in any order you like. Then the last three bosses in the Rootspire."
- FDG_HY_INFO_NOATT - KLOPT (GEMETEN: WT, METHOD: geen attunement; 20 spelers; DB2 zegt 20 spelers). Geen tegenbewijs gezien.

### 1 Bandalar

- FDG_HY_1_D1 Wild Slash frontaal - KLOPT (METHOD 7 dec).
- FDG_HY_1_D2 Heaven's Wrath - KLOPT (METHOD 7 dec: op 3 spelers, schade binnen 10 yd). Tekst "around a player" is goed.
- FDG_HY_1_D3 Force of Nature / Treants - KLOPT (METHOD: 7 Treants, ca. 15-20 s na pull, daarna elke minuut). Hotfix 10/15 dec: Treant-gezondheid -20%, Thorns Aura -15% (BLIZZ).
- FDG_HY_1_T Entangling Roots dispellen - KLOPT (METHOD: 9 s root, dispel voor Heaven's Wrath 3 s later).

### 2 Old Gloomlurker (NIET opnieuw nagelopen in ronde A)

- FDG_HY_2_D1, _D2, _D3, _T - NOG ONZEKER (niet gecontroleerd; geen weerlegging gezien).
  GEMETEN: hotfix 10 dec Mist-Forgotten Horrors gezondheid -25%, Gruesome Wail -10% (BLIZZ). Dat bevestigt dat de Horrors bestaan.

### 3 Gharalis the Abyssal

- FDG_HY_3_D1 acid bolts - NOG ONZEKER (alleen het schooltype). GEMETEN: PULL 12 dec noemt "Rotting Spit": inslag raakt iedereen binnen 10 yd voor 1.562, zuurplas blijft 40 s.
  Het schooltype "Shadow" vond ik in geen bron; AFGELEID: het is Nature/zuur. Voorstel: "He spits Rotting Spit bolts. Each one hits everyone within 10 yards and leaves acid on the floor."
- FDG_HY_3_D2 (guess) - NU BEVESTIGD voor de getallen, FOUT voor de woorden.
  GEMETEN: PULL 12 dec (4 logs), METHOD, WT, CC: elke keer dat Kathris de romp verlaat en terugkeert, komt de romp terug met +1 Unstable Possession (+5% schade, -20% = 20% meer schade genomen).
  "slowly falls apart" is dus niet wat er gebeurt. Voorstel: "Each time Kathris goes back in, the hull comes back at full health. It deals 5% more damage and takes 20% more, per stack."
- FDG_HY_3_T (guess) - NU BEVESTIGD ("step out of acid"): METHOD, PULL 12 dec, CC. Mist een tip: niet in het water staan bij Boiling Scream (PULL: 3.093 per halve seconde).
- Extra (NIEUW): Boiling Scream raakt iedereen binnen 60 yd, plus 30 s schade. Reeking Miasma: 3 spelers, 30% slow. Vicious Bite op de tank elke 19-20 s met bleed. Einde: Piercing Wail (8 s stun). (PULL 12 dec)
- Hotfix: Boiling Scream beginschade -10%, periodiek -20% (10 dec); periodiek -20% nogmaals (15 dec) (BLIZZ).

### 4 Kathris the Haunted

- FDG_HY_4_D1 - KLOPT. Start op ca. 40%, souls 5/8/10 bij 30/20/10% (METHOD 12 dec, MOBA 12/13 dec, PULL 13 dec). Klein conflict: WCM zegt 11-12 souls voor de derde golf. Hotfix 15 dec: Fragmented Soul gezondheid -20%.
- FDG_HY_4_D2 Shrouding Bolt - KLOPT (METHOD/MOBA: volgende bolt +100% 25 s, tankwissel).
- FDG_HY_4_D3 Shriek en Tortured Mind - KLOPT (MOBA: Shriek 2 s cast, 6 s silence, onderbreekbaar; Tortured Mind curse 12 s, 7 spelers, mind control bij aflopen).
- FDG_HY_4_T - KLOPT.

### 5 Ancient of Decay

- FDG_HY_5_D1 Rotting Breath kegel - KLOPT (MOBA 11 dec: 15 yd, ca. 3.400, -25% healing 30 s stapelend; wissel bij 2 stacks).
- FDG_HY_5_D2 Mycosis ziekte - KLOPT in grote lijnen (MOBA, METHOD, WCM 14 dec, Destructoid 14 dec). Mist: NIET dispellen in de raid, wel buiten de raid; elke dispel laat een paddenstoelplek achter die Mycosis opnieuw geeft; Spore-Scarred = +20% Nature schade per stack. Voorstel tip: "Run out of the raid before you cure Mycosis. Never cure it inside the raid."
- FDG_HY_5_D3 paddenstoelen exploderen na 5 s - KLOPT (Spore Explosion 5 s cast, ca. 3.600, melee range; Putrefaction 7-8 s channel elke 30-40 s).
- FDG_HY_5_T - KLOPT (Priest/Shaman/Paladin kunnen cureren; Druid niet, AFGELEID uit de bronnen).
- Hotfixes: gezondheid -20% en Mycosis -20% (10 dec); Mycosis periodiek -33% (15 dec).

### 6 Time-Lost Battalion

- FDG_HY_6_D1 - NOG ONZEKER op "low health". GEMETEN: Vaelorian, Basaltus, Astraea, een voor een (METHOD 11 dec, CC 13 dec, MOBA 11 dec, WCM 14 dec). Basaltus komt bij ca. 40-50% van Vaelorian, Astraea bij Basaltus 50%. Ze komen later terug (METHOD: de volgende commandant komt bij 10% in de tweede ronde; WCM/CC: ze houden hun oude threat). Exacte HP-grenzen verschillen per bron.
  Voorstel: "Three commanders fight you one at a time. Each steps out at about 40-50% health and comes back later."
- FDG_HY_6_D2 extra troepen - KLOPT in grote lijnen (waves van adds; niet in detail nagelopen).
- FDG_HY_6_D3 Basaltus - KLOPT (METHOD: Boulder Toss 2 s cast, one-shot; Avalanche Wave 4 s cast, 625-1.250 Physical, lanceert de raid; Curse of the Mountain root 10 s).
- FDG_HY_6_T - FOUT (deels). GEMETEN (METHOD, CC): Prismatic Aegis is een schild van ca. 100.000 dat de hele raid moet breken, met raid-brede pulsen van 2.284-2.402 Arcane; de orbs (slow) zijn te ontwijken. "Ranged: stay away from Astraea" is dus onvolledig/misleidend.
  Voorstel: "Everyone: burn the Prismatic Aegis shield fast. Dodge the slow orbs."
- Hotfix: Chaotic Attack -10%, Phasic Rend -10% (10 dec).

### 7 Sylvestris Dusksong en Stormwraith

- FDG_HY_7_D1 gedeelde HP-balk - KLOPT (PULL 12/13 dec, 5 combatlogs, ca. 2,8 M gedeeld; METHOD; MOBA 13 dec).
- FDG_HY_7_D2 (guess) - NU BEVESTIGD. GEMETEN: PULL 12/13 dec: Elune's Grace (99% minder schade) staat bij de pull op de Stormwraith en gaat bij ca. 80% naar Sylvestris; in fase 3 heeft niemand het. Voorstel (duidelijker): "Elune's Grace gives one of them 99% less damage. It moves from the bird to Sylvestris at about 80%. In the last phase, neither has it."
- FDG_HY_7_D3 (guess) - FOUT (waarschijnlijk). GEMETEN: PULL: de twee kills na 10 dec laten de eerste wissel zien op 77,6-79,3% gedeelde HP en de tweede op 58,3-58,7%. METHOD 80%/60%, MOBA 100-75/75-60/60-0 (13 dec), WT ca. 75-80% dan ca. 60%. Maar MUSC 10 dec en CC 13 dec zeggen 75%/50%, WCM 14 dec "75 of 80%, dan 60%, bronnen verschillen". Dus: log-metingen wijzen op ca. 80/60.
  Voorstel: "At about 80% health the Stormwraith takes over from Sylvestris. At about 60% Sylvestris mounts and they fight together."
- FDG_HY_7_T (guess) - NU BEVESTIGD. PULL 12/13 dec en CC gebruiken bijna dezelfde woorden ("hit the one without Elune's Grace").
- Extra: Ruination (curse op 8 spelers, elke 22-27 s vanaf fase 2); Charged Shot op de tank (4 s cast, ca. 7.810); Lightning Aura rond de Stormwraith (ca. 164 Nature per 0,3 s) (METHOD).

### 8 Anara Chillwind (Priestess of the Eclipse)

- FDG_HY_8_D1, _D2, _D3, _T - NOG ONZEKER (mechanica niet opnieuw nagelopen; geen weerlegging gezien).
  GEMETEN: de cijfers zijn bijgesteld door hotfixes (10, 11, 15 dec, zie onder). Singularity is nu weerstaanbaar (-35%), Starfall ook (-35%, inslag +0,5 s met indicator), Lunar Mark nu 4 doelwitten (was 6), schade -10%.
  AFGELEID: onze tekst "Falling into the centre kills" en "kills on touch" kunnen na de nerfs te sterk klinken. Ronde B moet dit nakijken.

### 9 Elder Minderel / Restoration of Ala'ro

- FDG_HY_9_D1 Ala'ro healen - KLOPT (METHOD 15 dec, MOBA 11 dec: fase 1 Ala'ro naar 100%, fase 2 Minderel). Tekst "then you can attack Elder Minderel" klopt met de tweefasen-opzet.
- FDG_HY_9_D2 adds en water - NOG ONZEKER ("keep them away from the water, or they reset" niet gezien). GEMETEN: twee Huntresses (Sylandris, Aelandra; Lunar Rage bij 50%; uit elkaar houden), Druid of the Claw (one-shot op de kite), Druid of the Talon (Debilitate drain op Ala'ro).
- FDG_HY_9_D3 Crystallize / extra Fire schade - NOG ONZEKER (niet in METHOD/MOBA/WCM gezien; geen weerlegging).
- FDG_HY_9_T Bloom is een gif - NOG ONZEKER. GEMETEN: Bloom en Wither staan in METHOD als dispels, het schooltype niet geverifieerd.
- Hotfix 10 dec: Ala'ro gezondheid -10%, Minderel gezondheid -10%, Moonfire direct -10% en periodiek -10%.

### 10 Tracker Stillwind

- FDG_HY_10_D1 kegel - KLOPT (MOBA 11/13 dec: Multi-Shot, frontaal kanaal; stap opzij).
- FDG_HY_10_D2 Freezing Arrow - KLOPT in grote lijnen (MOBA: 3 spelers, Frost Traps wapenen na 3 s, stun 6 s).
- FDG_HY_10_D3 wind - KLOPT (Howling Wind: wegduwen; traps verminderen het). "Falling off kills you" niet in een bron gezien: NOG ONZEKER voor dat deel.
- FDG_HY_10_D4 Pierce Armor tankwissel - KLOPT (-75% armor 15 s).
- FDG_HY_10_T - FOUT (waarschijnlijk). GEMETEN: MOBA noemt Serrated Barbs een BLEED op 6 spelers over 12 s, niet een gif. Voorstel: "Healers: keep the raid up through Serrated Barbs. It is a bleed on 6 players."
  AFGELEID: een bleed is niet te cureren, dus "cure" valt weg.
- Extra: Enrage bij ca. 15%.

### 11 Council of Thorns

- FDG_HY_11_D1 vier druids tegelijk - KLOPT (alle bronnen).
- FDG_HY_11_D2 "Baelin casts Hurricane" - FOUT of NOG ONZEKER (naam). GEMETEN: CC 13 dec, MOBA, MUSC (logs), PULL, WFBE 15 dec, WCM 14 dec zeggen Elder Sendariel cast Hurricane en Force of Nature; Baelin Ashleaf is de melee kat/beer. UM 12 dec (logs) en FS draaien Sendariel en Baelin om. WCM: "sources swap two names". Meerderheid = Sendariel.
  Veilige tekst zonder naam: "The druid who casts Hurricane: leave it at once, and keep the other druids out of it."
- FDG_HY_11_D3 Mave + Tranquility onderbreken - KLOPT (Mave Whisperwind, Priestess of Thorns; 1,5 s cast, 10 s channel).
- FDG_HY_11_D4 "Sendariel's enrage" - NOG ONZEKER (zelfde naamconflict). Veilige tekst: "Hunters: Tranquilizing Shot removes the enrage."
- FDG_HY_11_D5 (guess) - NU BEVESTIGD voor "gedeelde HP-pool". GEMETEN: MOBA 13 dec, MUSC 10 dec, PULL 13 dec (schadesommen 2,50-2,51 M in 3 kill-logs), UM 12 dec, WCM 14 dec, WFBE 15 dec, FS 13 dec, CC 13 dec. "So the kill order does not matter" = AFGELEID en waarschijnlijk te sterk: Barkskin laat het doelwit wisselen en PULL zegt "blijf op het geroepen doelwit".
  Voorstel: "They share one health pool. Hit the druid the raid leader calls."
- FDG_HY_11_T Mass Insect Swarm is gif - KLOPT (Lady Starsong, Augur of Thorns).
- Naamcontrole GEMETEN (Wowhead Forever tooltip, 16 dec): 250082 Elder Sendariel "Druid of Thorns", 250083 Lady Starsong "Augur of Thorns", 250084 Baelin Ashleaf "Naturalist of Thorns", 250085 Mave Whisperwind "Priestess of Thorns". Welke van deze de Hurricane cast, staat NIET in Wowhead's tooltip (AFGELEID: spreukbron niet gemeten).

### 12 Nythus the Dreambound

- FDG_HY_12_D1 Unstable Dream - KLOPT (METHOD 16 dec: +1000% manaregen en +15% Haste 30 s).
- FDG_HY_12_D2 Dreamless Waking - KLOPT (METHOD: ca. 10 s stun, dubbele schade).
- FDG_HY_12_D3 (guess) - NU BEVESTIGD. METHOD 16 dec en CC 13 dec: Emerald Lightning springt tussen dicht bij elkaar staande spelers (METHOD: binnen 12 yd). Voorstel: "Emerald Lightning jumps between players within 12 yards. Spread out."
- FDG_HY_12_T (guess) - NU BEVESTIGD. METHOD en CC: cooldowns bewaren voor Dreamless Waking.
- Extra: gevecht eindigt bij ca. 10% (hij wordt vriendelijk; alleen METHOD, dus NOG ONZEKER).

### 13 The Wild King (Valdrus Blackthorne)

- FDG_HY_13_D1 Dreamfall - KLOPT (3 s cast, 321-354 Nature per 2 s; MOBA 11 dec, WCM 14 dec). Hotfix 10 dec -10%, 15 dec periodiek -15%.
- FDG_HY_13_D2 Assimilation - KLOPT (poelen genezen de baas).
- FDG_HY_13_D3 Convoke the Spirits - KLOPT (ca. 60-65%, Wild Spirit elke 8 s, fixeert een speler, explodeert binnen 10 yd). Hotfix 10 dec: bug dat Dreamfall/Convoke niet werden gecast is gefixt. Wild Spirits gezondheid -25% (15 dec).
- FDG_HY_13_D4 Malignancy en Dreadful Screech - KLOPT (MOBA 11 dec, WCM 14 dec, Talents Forever: Malignancy Poison op 5 spelers 1.250 Nature per 3 s 30 s; Dreadful Screech fear 4-5 spelers, Magic). De eerdere twijfel (CC) is opgelost. Chain Lightning niet apart nagelopen: NOG ONZEKER.
- FDG_HY_13_T Dire Laceration - KLOPT (-50% healing taken, tankwissel).

### Loot (FDG_HY_L_*)

- Labelregels (L_MELEE, L_CASTER, L_TANK, L_AGI, L_HEALER, L_BOOTS) - NOG ONZEKER. De rolnamen (melee/caster/tank/Agi/healer) zijn door mij NIET geverifieerd (AFGELEID).
- Alle 9 items staan wel bij de juiste baas (GEMETEN, WH 14 dec): Bandalar (Dreampiercer, Bandalar's Grasp, Seed of Eternity), Gloomlurker (Gloomrunner's Ring), Kathris (Soulrip Staff, Whisperchain Amulet), Stillwind (3 Corrupted Boots-tokens).
- Item-ids vs namen: NIET gemeten. De ItemSparse-probe (`ID=278202`, forever, build 1.60.1.71427, 16 dec) gaf 0 rijen; ook de lijst gaf 0 rijen. Een lege uitkomst bewijst niets (geen positieve controle gelukt). De ids 278202/278209/278208/278426/278229/278453/279040-2 blijven dus ONGEVERIFIEERD.

## Route

GEMETEN:
- WT, METHOD 13 dec, CC 13 dec, IV 12 dec, FS 13 dec: ingang in de Rootspire (west). Bandalar bewaakt de paden. Drie vleugels van drie bazen, in willekeurige volgorde. Daarna opent de cirkel onder Bandalar naar de Rootspire (Council, Nythus, Wild King).
- Noord, "The Undergrove" (WT): Gloomlurker, Gharalis, Kathris. (METHOD: "Crocolisk Wing").
- Oost, "The Verdant Labyrinth" (WT): Ancient of Decay, Time-Lost Battalion, Sylvestris. (METHOD: "Hippogriff Wing", Sylvestris is de laatste baas.) CC 13 dec: "You reach Sylvestris right after the Time-Lost Battalion". De Battalion-pagina eindigt op "Next up in the raid is Sylvestris Dusksong".
- Zuid, "The Southern Peaks" (WT): Anara, Minderel, Stillwind.
- IV 12 dec: Council is encounter 11, eerste baas van de Rootspire.
- DB2 DungeonEncounter, map 2981 (16 dec) heeft de encounters: 3337 Bandalar Summit Guardian; 3338 Old Gloomlurker; 3339 Time-Lost Battalion; 3340 Sylvestris and Stormwraith; 3341 Priestess of the Eclipse (= Anara); 3342 The Restoration of Ala'ro (= Minderel-gevecht); 3343 Tracker Stillwind; 3344 Ancient of Decay; 3345 Gharalis the Abyssal; 3346 Kathris the Haunted; 3347 Council of Thorns; 3348 Nythus the Dreambound; 3349 The Wild King.
- FS 13 dec: "No list is a confirmed kill order".

Oordeel:
- "Bandalar eerst, drie vleugels in elke volgorde, dan de laatste drie" = KLOPT (meerdere bronnen).
- "Alleen de noordvleugel is bekend" = verouderd: noord en oost hebben nu meerdere bronnen; zuid is alleen lijstvolgorde. Maar geen bron noemt een afgedwongen volgorde in een vleugel. AFGELEID: kill-volgorde per vleugel is vrij tot iemand het tegendeel laat zien.
- Voorstel: naam de vleugels (Undergrove, Verdant Labyrinth, Southern Peaks) en zeg: "The bosses are listed in this order, but nobody has confirmed a fixed order inside a wing."
- Niet gelezen: https://wowforever.be/guides/raids/hyjal-summit/ (hele pagina) en https://warcraft.wiki.gg/wiki/Hyjal_Summit_(instance). De vleugelnamen kan ronde B daar controleren. De vleugelnamen "Hippogriff/Crocolisk Wing" (METHOD) verschillen van WT: de speler ziet waarschijnlijk geen van beide op de kaart (NOG ONZEKER).

## Ids (npc / encounter)

GEMETEN (Wowhead Forever tooltips, 16 dec, zone 16597; DB2 16 dec): 
- 253861 Elder Minderel (ca. 34,56); 250074 Tracker Stillwind (ca. 31,55); 250082 Elder Sendariel; 250083 Lady Starsong (5 spawns); 250084 Baelin Ashleaf (3 spawns); 250085 Mave Whisperwind (3 spawns); 250078 Nythus (35.1, 44); 257638 Sylvestris Dusksong (ca. 51-52, 43-44); 249787 Anara Chillwind (ca. 36, 50); 250076 Ancient of Decay (ca. 43, 44).
- 250079 Valdrus Blackthorne "The Wild King": 0 spawns in de tooltip-lijst, naam wel bevestigd.
- Deze komen overeen met UM's npc-ids.
- Niet opnieuw gemeten in ronde A: 249790 Bandalar, 250070 Gloomlurker, 250075 Gharalis, 250077 Kathris (Time-Lost Battalion heeft geen npc in onze data).
- Encounter-ids: zie Route (DB2, 16 dec). Onze data gebruikt npc-ids, geen encounter-ids; geen verschil gevonden.

## Nieuw sinds 11 dec

1. Eerste logs-analyses (PULL 12-13 dec) geven harde cijfers: Sylvestris-wissels ca. 80%/60%, Council gedeelde pool ca. 2,5 M, Gharalis +5%/+20% per stack.
2. Raid-loot: item level 65 standaard, "chaser"-items 75 (WH 14 dec). Tier-tokens als quest naar een dungeon: Helm = Onyxia, Shoulders = Kathris, Chest = The Wild King, Boots = Tracker Stillwind, Legs en Gloves = geen. Tokenklassen: Warrior/Shaman/Warlock; Paladin/Rogue/Priest; Hunter/Mage/Druid. Hotfix 14 dec: raid-gear "modestly improved", dus item levels kunnen nu hoger zijn dan 65/75 (niet gemeten).
3. Legendary healer-staf Taldramir: quest start bij Twisted Bough of the World Tree (Nythus) (WH 14 dec).
4. Namenconflict bij de Council (zie 11). Meerderheid: Sendariel cast Hurricane en Force of Nature.
5. Anara en Wild King zijn veel makkelijker gemaakt (zie hotfixes). Teksten met "kills on touch" of getallen kunnen verouderd zijn.
6. Quest "The Wild King Must Die" kreeg op 15 dec een beloning (eerdere voltooiers halen die op bij Rix Xizzix, Booty Bay).

### Loot die we NIET hebben (GEMETEN, WH 14 dec, tenzij anders genoemd)

Wij hebben maar 9 items bij 4 bazen. Geen loot-regel voor Gharalis, Ancient of Decay, Time-Lost Battalion, Sylvestris, Anara, Minderel, Council, Nythus en Wild King. Bandalar heeft 19 items (wij 3).
- Gloomlurker: Dreadmire Hatchet, Wand of Forgotten Wails, Old Gloomlurker Eye, Shroud of Bygone Thrones, Robe of Unseen Whispers, Last Seer's Handwraps, Mirewoven Mitts, Spaulders of Lost Paths, Miststalker Leggings, Boots of Hidden Tracks, Helm of the Murkwatch, Gloomhide Chestguard, Thunderwake Handguards, Belt of Faded Steps, Patient Terror Pauldrons, Suffocating Gauntlets, Girdle of the Drowned.
- Kathris: ook Corrupted Pauldrons-tokens (Harbinger/Sentinel/Warden), ontbreken bij ons.
- Nythus: Despair's End, Gorget of Remorse, Dreambound Husk, Gloves of Bitter Service, Sky-Shorn Bracers, Drake Root Pauldrons, Twisted Bough of the World Tree.
- Council: Sacred Glade Talwar, Wild God's Blessing, Gloves of Flourishing Grace, Starsong Circlet, Nightsaber Leggings, Rootbinder's Boots, Ashleaf Treads, Final Bloom Spaulders, Leggings of Ancient Council.
- Wild King: Sorlandris, Darkened Apotheosis Signet, Corrupted Chestguard of the Harbinger/Sentinel/Warden. (CC noemt ook Worldspine Maul, Amalgamation Splitter, Wild God's Blessing en Final Bloom Spaulders, maar WH zet die bij andere bazen: niet overnemen.)
- Anara: Eventide Blade, Wand of Pale Light, Prism of Duality, Ring of Last Light, Oath of Elune, Shoulders of the First Priestess, Robe of Veiled Stars, Moonstep Slippers, Starshaper Vestments, Astral Bindings, Crown of the Crescent Hunt, Moon Guard Warhelm, Starfall Leggings, Phasewalkers, Gauntlets of Lunar Resolve, Shattering Star Girdle.
- Minderel: Beastbreaker, Shroud of Vitality, Headdress of Enduring Faith, Frozen Shoulderpads, Vest of Unshackled Beasts, Blackthorne Boots (ilvl 75), Cowl of Winter's Grace, Dreamsap Wristguards, Leggings of the White Summit, Foreststalker Treads, Chain of the Dark Elder, Wildfang Chainmail, Snowdrift Bindings, Waistband of Ala'ro, Helm of the Unbreakable, Bearclaw Bracers (METHOD voegt Great Bear's Mark en Froststride Sabatons toe).
- Stillwind: ook Cloak of the Unerring, Wildweave Pants, Godhunter Grips, Spaulders of the King's Hunt, Tome of Tranquilizing Shot (MOBA voegt Yjn'raathma en Crown of Vigilance toe).
- Time-Lost Battalion: Rumination, Wraithfang Knives, Basaltus' Seal, Phantom Commander Cloak, Astral Veil e.a.
- Trash: Dream's Divide, Nordrassil's Ward, Springtide Sash, Howling Peak Helm, Overgrowth Leggings, Frost Giant Belt, Gift of Cenarius.

## Hotfixes 9-16 dec

GEMETEN (BLIZZ-artikel 24315281 van 14 dec, Kaivax-forumpost 10 dec, Wowhead nieuws, IV, WT, theforeverguides.com, forevermeta.gg):

- 10 dec: alle vijanden melee -25%. Snow Giant Frostbolt Volley raakt 10 (was 15), +20% schade; Frost Nova -50%. Bandalar gezondheid -20%, Treants -20%, Thorns-aura -15%. Time-Lost Battalion Chaotic Attack -10%, Phasic Rend -10%. Old Gloomlurker: Mist-Forgotten Horrors gezondheid -25%, Gruesome Wail -10%. Minderel: Ala'ro gezondheid -10%, Minderel gezondheid -10%, Moonfire direct -10% en periodiek -10%. Ancient of Decay gezondheid -20%, Mycosis -20%. Gharalis Boiling Scream begin -10%, periodiek -20%. Anara gezondheid -20%, Lunar Cascade -20%, Starfall inslagtijd +0,5 s met indicator, Singularity periodiek -20%. Wild King Dreamfall -10%; bugfix Dreamfall en Convoke the Spirits werden niet gecast. Bekend probleem: quest "The Wild King Must Die" gaf geen beloning.
- 11 dec (artikel 12 dec): Anara Singularity -35% en weerstaanbaar; Starfall -35% en weerstaanbaar, startcooldown +2 s; Lunar Mark cooldown +7 s, nu 5 doelwitten (was 6), schade -4%; Lunar Fire cooldown -2 s; Lunar Venting -35%.
- 14 dec (artikel 15 dec 01:08 UTC): Underdusk Frenzies melee-kracht sterk verlaagd; raid-gear uit Barrow Deeps, Hyjal Summit en Onyxia's Lair "modestly improved"; Mount Hyjal vliegpunt kreeg meer wachters.
- 15 dec: alle niet-encounter vijanden in Hyjal -15% gezondheid; Jereman verdwijnt niet meer na een eindbaas van een vleugel; Bandalar Thorns-aura -15% (nogmaals); Kathris Fragmented Soul gezondheid -20%; Ancient of Decay Mycosis periodiek -33%; Gharalis Boiling Scream periodiek -20% (nogmaals); Anara Lunar Mark nu 4 doelwitten, schade -10%, Lunar Bombardment -15%; Wild King Wild Spirits gezondheid -25%, Dreamfall periodiek -15%; quest "The Wild King Must Die" heeft nu een beloning (eerdere voltooiers: Rix Xizzix, Booty Bay).
- Raakt onze tekst: Gharalis (D2 getallen blijven), Anara (D1-D3: aantallen/dodelijkheid), Wild King D1 (periodiek), Ancient of Decay D2. Geen hotfix verandert de volgorde of de mechanica-namen.

## Open punten voor ronde B

1. Sylvestris D3: 80/60 (logs) of 75/50 (MUSC/CC)? Nog een log-bron nodig.
2. Council: wie cast Hurricane (Sendariel of Baelin)? Wowhead-spell-tooltips bekijken.
3. Anara, Gloomlurker, Minderel (Crystallize, Bloom), Stillwind (Serrated Barbs bleed/poison, valdood) nalopen.
4. Item-ids (ItemSparse gaf 0 rijen) en rolnamen van de 9 loot-items.
5. Vleugelnamen en kill-volgorde: wowforever.be en warcraft.wiki.gg lezen.
