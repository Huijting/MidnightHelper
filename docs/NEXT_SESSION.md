# Midnight Helper — waar we staan

✅ **Rob: CF-description plakken — GEDAAN 30 nov (via Sparring)** — `CURSEFORGE_DESCRIPTION.md` is bijgewerkt voor
5.14.0 (30 nov, op Robs vraag "is er een nieuwe description ??" via Sparring): What to press per klasse (Keep on, rij voor
meer vijanden, When needed, class-quest-regel), pijl volgt de keten, trainer-melding (Cat Form → Shred), Train all tweede
klik, beroepen-tools één keer. CurseForge → project → Description → Markdown → alles vervangen → opslaan.

## ▶▶▶ 2 dec (Bouwchat 02-12): werk van Rob via Sparring 02-12

- 🚀 **RELEASE 5.15.0** (Rob, letterlijk: *"Dan gaan we nu voor een go voor een release."*; gewone release, geen beta).
  Beide toc's 5.15.0; CHANGELOG_5150_1..8; `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.15.0.md` (byte-gelijk, `cmp`);
  CHANGELOG.md; SITE_SEIN (release-regel + 6 regels "getagd"); ForeverGatherSeed opnieuw (55 plekken, 3 kaarten).
  NIEUWE bestanden → spelers moeten herstarten (staat in de notes). ✅ STAAT OP CURSEFORGE (GEMETEN CF-API 2 dec):
  9968193 Midnight (12.0.7-12.1.7), 9968207 Forever (1.60.1), Release; tag v5.15.0 op 6c3af12, run 46891750340 groen.
  SITE_SEIN bijgewerkt. `CURSEFORGE_DESCRIPTION.md` bijgewerkt (12.1.7, Coreway, Folio, What is what, verzamelplekken,
  ras-spells, macro's opruimen) → **Rob moet hem plakken** (CF → Description → Markdown → alles vervangen). SITE_SEIN:
  11 oude regels van vóór 5.14.0 ("alleen op main") rechtgezet naar "staat op CurseForge (uit in 5.12.0 / 5.6.0)".
  Rob: *"Ja, de tekst is goed."* (na herstart werkte alles) → twee alinea's (excuus macro's + "who we are") letterlijk
  bovenaan RELEASE_NOTES.md = docs/CURSEFORGE_5.15.0.md, en `docs/CF_COMMENT_5.15.0.md` als CF-reactie. Geen nieuwe
  tag: **Rob plakt zelf** in de changelog van 9968193 én 9968207, en de reactie.
- 🧪 **Proef dekkingsgaten met Sonnet** (Rob: *"Begin nu maar met het testen."*): Mage, 17 spells. Ronde A =
  mh-research op Sonnet (model-override, agentbestand ongewijzigd), B = Opus los, daarna B over A. Uitslag: **A 5 F
  (1 ernstig: "walk through" i.p.v. klikken) + 8 T klein**; alle feiten (id's, levels, runen, prijzen, getallen) A+B
  gelijk. Advies aan Sparring: doorgaan met Sonnet-A zolang B Opus blijft. Rapporten `Tools\verhuizing\magegaten-*`.
  Gebouwd: Mage "What comes later" (Dampen/Amplify, 12 teleports/portals bij naam, gems) + 7 vertalingen (mh-writer,
  clientnamen gemeten). Meetpunten op TESTLIJST. NIET in een release; releasepoort geldt.
  Rob: *"ja, maak ze maar af"* → Hunter (16): Sonnet-A **1 F ernstig** (Pack: "hele groep dazed bij één klap"; fout:
  alleen wie geraakt wordt) + 6 T klein; B's advies per item gebouwd (Hunter What comes later + 1 Beginner mistake),
  7 vertalingen. Shaman (12): Sonnet-A 1 F (klein: Flametongue Totem "alle melee" → main-hand) + 7 T; gebouwd
  (Frostbrand, 6 regels What comes later, 1 Beginner mistake, "Since 12 Nov" i.p.v. 10 nov: Blizzard zette het pas
  12 nov live), TOTEM_ITEM +9 totems (A+B gelijk gemeten), 7 vertalingen. Priest/Warlock/Paladin/Druid/Rogue (23):
  Sonnet-A 9 F (0 ernstig, rank-details/woorden) + 9 T. 3 skips (forever_coverage_skip.json, met gemeten reden):
  Priest Racial Ability (SoD-runeslot), Berserk (verwijderd 2 nov), Occult Poison (alleen SoD-boeken). BESTAANDE FOUT
  gerepareerd: Paladin "Greater Blessings last longer" → beide 1 uur (DB2 DurationIndex 42, A+B), 8 packs. Gebouwd:
  Paladin auras/Warhorse/Greater Blessings, Priest + Warlock bullet, Druid 22/32, FWIW_POISONS_B (+ esMX-overlay
  Veneno hiriente). Daarmee is "niet uitgelegd" 0 voor alle klassen (zie DEKKING_GATEN). Klaar met Robs "maak ze af".
- Rob: *"Ja, sorteer maar."* → `docs/forever/WTP_SORTERING.md`: de 209 "niet in Wat druk je in" ingedeeld: a 43
  (gevechtsknop), b 26 (aan laten staan), c 93 (geen gevechtsknop; data-vlag "niet in gevecht" bevestigt een deel), d 47
  (twijfel). Blinde vlek forever_coverage: Flametongue/Frostbrand Weapon en Mage Armor staan al in KEEP_ON. Niets
  gebouwd; Rob kiest.
- Rob: *"Misschien moeten we de buffs inklapbaar maken of zoiets"* → op Sparrings twee opties *"Allebei"*: (1) kopjes
  Keep on / When needed inklapbaar (klik; per character in ns.db.foreverOrderFold[GUID]; ingeklapt "+ kop (n)"; na
  Robs test ("daar kan ik helemaal niks mee doen", paneel op slot) ook OP SLOT klikbaar: alleen de smalle kopregel vangt
  de klik, tooltip FORDER_FOLD_TIP, 7 talen), (2) Keep on toont alleen wat je NU mist (KeepIsOn: ns.Aura + covers, stance-balk,
  wapen-enchant voor Shaman-imbues en Instant Poison; onleesbaar = tonen), alles aan = "Everything is on." met vinkje-
  textuur (FORDER_KEEP_ALLON, 7 talen). UNIT_AURA ververst het paneel (0,5 s, niet in een gevecht). `/mh order why`
  meldt per buff on/missing/unreadable en de vouwstand. Alleen visueel (paneel heeft geen secure frames, GEMETEN:
  SpellButton = Frame). TESTLIJST "2 dec (nacht, allerlaatst)". SITE_SEIN-regel (alleen op main).
- Rob: *"Begin maar met b"* → stapel b (24 buffs), A en B Opus, B over A (`Tools\verhuizing\stapel-b-*`). **Opus-A: 2 F,
  0 ernstig** (Windfury terug naar "10 Nov" = fout: aankondiging 10 nov, live 12 nov volgens Kaivax-forumpost; Deadly
  Poison rang V gemist). Maar 3 echte keep-ons gebouwd: Moonkin Form (Balance, KEEP_ALWAYS notBand 2/3 + notitie
  KEEP_MOONKIN), Divine Spirit (Priest 30+, notitie "(in a group: Prayer of Spirit)" via KEEP_FLAME_FMT), Instant Poison
  (Rogue: ITEM-icoon in Keep on, beste rang die je level toelaat, toets van je balk of block D; KEEP_POISON). Alle
  totems, resist-aura's/-totems, Aspect of the Wild, Dampen/Amplify, Shadow Protection, andere poisons, Frostbrand: NEE
  (situatie of pull-stap; Dampen eventueel later als solo-optie als Rob wil). Tekst: Mage r.185 "block D", Shadow r.768
  Divine Spirit. Windfury "Since 12 Nov" BLIJFT. Drukte max 4 iconen (Shadow Priest, Holy Paladin). Dekking 178 → 174.
- Rob: *"Ik volg jouw advies en die 3 testjes, is dat niet online te vinden dan?"* → (1) online: Blessing of Freedom
  (haalt bestaande root weg) en Rebirth (Moonkin blijft, Bear/Cat niet) BESLIST, van de TESTLIJST (1b2fc99); Berserker
  Rage tijdens fear blijft meetpunt. (2) Rest van stapel a (14), A én B op Opus (Sonnet te zwak voor tactiek):
  **Opus-A: 2 F, 1 ernstig** (Roots "één vijand tegelijk": fout met Overgrowth). Gebouwd 13 regels (Polymorph, Freezing
  Trap, Kidney Shot, Gouge, Blind, Roots, Pounce, Hamstring, Mocking Blow [tank, groep], Intercept, Recklessness,
  Vampiric Embrace, Stoneclaw), 12 nieuwe FMT-keys (7 talen); Magma Totem niet (tip op Searing Totem dekt hem). Priest
  r.368 "25" → "25 or 30" (gelijk aan r.767), Pounce "and behind the enemy". liveD-terugval controleert nu ook het
  Totem-item (A vond het gat). Rapporten `Tools\verhuizing\stapel-a-rest-*`. Rogue: als het paneel te druk is, gaat Gouge
  eerst weg (advies B). Stapel a is daarmee op (behalve Magma); b en d wachten op Rob. Dekking 192 → 178 (GEMETEN;
Magma Totem in CODE_PANEL: zijn tip op Searing Totem staat in het paneel).
- Rob: *"Ja begin met de nood knoppen"* → stapel a uit WTP_SORTERING: 29 noodknoppen/dispels (8 classes) als "When
  needed"-regels (ORDER_EXTRA situ). Ronde A = mh-research op Sonnet, B = Opus los, B over A
  (`Tools\verhuizing\noodknoppen-{opdracht,A,B,B-over-A}-02-12.md`). **Sonnet-A: 5 F, 3 ernstig** (Purge onzichtbaar op
  12 x 4; Rebirth-zin "uit je vorm" fout voor Moonkin/Tree; BoP-zin zonder "not the tank") + 2 licht. Gebouwd wat A+B
  eens zijn: 19 nieuwe FHOWTO_EARLY_*_FMT (7 talen), hergebruik BIGHIT/TROUBLE/RACE_ROOT. Code: nieuwe situ-optie
  `group` (alleen in een groep: Rebirth, Blessing of Protection) en `liveD` (terugval op balk/blok D, alleen Purge).
  Frenzied Regeneration niet (staat al in de Bear-regel). Warrior Beginner mistake: Shield Wall heeft ook een schild
  nodig. Dekking: "niet in Wat druk je in" 207 → 178 (GEMETEN). Daarna tweede blinde vlek gerepareerd (hele soort):
  forever_coverage telde Lua-COMMENTAAR in ORDER_EXTRA e.d. als paneel (mijn eigen "Frenzied Regeneration already has…"
  telde mee). Nu zonder commentaar + CODE_PANEL (Frenzied Regeneration, door de code gebouwd) + 2 positieve controles.
  Eerlijk getal: **192**; nieuw zichtbaar: Study (6, alle 10 rassen), Bear Form, Cat Form, Teleport: Orgrimmar/Stormwind
  (stonden alleen in commentaar). Niet gebouwd: Rob kiest. Meetpunten op TESTLIJST. NIET in een release.
  Nog open uit WTP_SORTERING: CC (Polymorph, Blind, Freezing Trap, Gouge, Entangling Roots …), de rest van a
  (Hamstring, Mocking Blow, Intercept, Recklessness, Pounce, Kidney Shot, Stoneclaw/Magma Totem, Vampiric Embrace), b
  en d: Rob kiest.
- Tussendoor (Rob via Sparring): (1) ForeverBagFull: venster leest de tas opnieuw bij BAG_UPDATE_DELAYED; automatisch
  geopend en weer boven /mh bags-grens = dicht (Rob: *"Kan dit dynamisch meewerken?"*). Hele soort nagelopen (mh-sweep +
  zelf): Writs-venster ververst alleen bij een NIEUWE writ (open, klein). (2) First Aid = 1 silver (Rob GEMETEN bij
  Rawrk), 7 talen. (3) AltProfTip: "MH: none of your characters has <beroep>" als niemand het heeft (Rob: *"Ja, op je
  vraag"*), naam = client-subklasse. (4) Heal-macro (go Sparring): niet-Warlock met alleen potions → "Healing potion"
  + eigen uitleg, ook in de chatmelding (plainTitleFn/descFn, FMAC_HEAL_POTION_*). (5) Writs-venster: GEMETEN dat het
  geen tas-aantal toont (vaste data); het gaat nu dicht als je die writ niet meer hebt (afgegeven). (6) AltProfTip
  Reach(): FOUT gevonden via Robs /mh alttip: 13 chars "another realm (CAMWOW EU4 Realm 10 RP)" terwijl ALLE GUIDs
  server 6944 hebben (GEMETEN SV). De opgeslagen realmnaam is in Forever niet stabiel (oud "CAMWOW…", nieuw leeg/geen,
  BEVESTIGD door Rob: `/dump GetRealmName()` = "" op de Warrior, en mail naar Ima Druiddude "mail sent". Reparatie
  gebouwd: het GUID-servernummer beslist, een lege of ontbrekende naam sluit nooit uit; plus FALT_RECIPE_NONE/FAR-regels.
  Hele soort (GEMETEN): alleen AltProfTip vergeleek op realmnaam; ForeverCharKey/ForeverClassQuests kennen de lege naam
  al, ForeverChars slaat alleen een niet-lege naam op en gebruikt hem alleen voor de weergave.
- ⚠️ Site: `tools/build_site.py` PATCH_LIVE kreeg 120107 (cf5a3e5). De nachtbouw van de site draait uit de TAG, dus
  CODEX_TT6/LOREWALK komen pas met de VOLGENDE release-tag op /guides/ (site-chat GEMETEN).
- TESTLIJST: Rob 2 dec: Show the way naar Lor'themar werkt; Missive WAS nodig; Spaanse client niet testbaar.

- ✅ Mini-ronde A+B op ededef3..56ae9b2 (releasepoort; rapporten `Tools\verhuizing\controleronde-delta-02-12-avond.md`
  A 4F/7T, `-avond-B.md` B 3F/6T). Gerepareerd: FWIW_SICK_B "tot en met 10 gratis, vanaf 11 …" (A+B; ook "(korter op
  laag level)" weg: niet gemeten) + FWIW_DURABILITY_B "vanaf 11" (A; zelfde gemeten feit), 7 talen; ruRU "Esc >
  Параметры" 2× (A+B, GlobalStrings 44098); Priest soloRow = Discipline-tekst r.694 (Holy Fire, Smite, Mind Blast, SW:P;
  A+B: rij en "Alone"-regel gaven twee antwoorden); deDE "Geistheilerin" (A; zelf GEMETEN Wowhead npc 6491 locale 3);
  esMX "Runa de teletransporte" (B, client-schrijfwijze). Ook (A+B eens, T's): Holy Paladin/Disc Priest krijgen ook
  ONDER 40 de eerlijke zin (FTALENT_HEAL_NOORDER, niet meer de belofte van FTALENT_HEAL_LEVEL); Fire stap 5 "Blast Wave
  … while the enemy is still right next to you" (8 packs); frFR "tu vois"; es/fr/pt "camino/voie/caminho". Niet
  aangepast: "toets I" (Rob GEMETEN), "gratis t/m 10" (Blizzard-code + Rob), "één gids" (rapport Warlock A T8).
- ✅ Ras-spells in "Wat druk je in" GEBOUWD (Rob, later, letterlijk: *"voordat release, repareren. Waarom maak ik niet
  nou die andere ras-spellen ook gelijk regelen?"* — vervangt zijn eerdere "niet in de release"). ForeverHowToPlay.lua
  RACE_SITU (per ras-id, alleen A+B-feiten; regel ook zonder bloktoets via LiveD "block D"); 7 nieuwe FHOWTO_RACE_*_FMT
  (7 talen); Rogue/Hunter Shift-E: Will to Survive i.p.v. Perception; FRACE_GNO_1 "geen root of slow … niet tegen stun
  of fear" (7 talen). forever_coverage kent RACE_SITU (146 i.p.v. 159 "niet in Wat druk je in"). Meetpunten (Eureka!/
  Shield, DoT Gnome Mage, Cultivation, Skyborne/Innervate) NIET als feit: TESTLIJST. Mini-ronde A+B GEDAAN (rapporten
  `Tools\verhuizing\controleronde-ras-02-12.md` A 4F/5T, `-B.md` B 3F/8T). Gerepareerd (A+B eens): Rogue/Hunter toBlockD
  Perception i.p.v. dubbele Will to Survive; Shadowmeld niet voor bear/defensive (`notank`) + "stand still … moving,
  attacking or taking a hit ends it" (7 talen); es/pt clientwoorden (LOSS_OF_CONTROL: Asustado/Embelesado/Enraizado/
  Frenado; Amedrontado/Enfeitiçado/Enraizado/Lerdo). Overige T's niet aangepast.
  Coreway-controle (`controle-coreway-02-12.md`, 3F/11T): es/esMX "Ciudad de Lunargenta" (UiMap 2393 GEMETEN) in mijn
  regels + HOME_PROMISE/HOME_CAMPAIGN_AVAILABLE; 2 commentaren.
- ✅ es/esMX "Lunargenta" → "Ciudad de Lunargenta" overal waar de stad als plek bedoeld is (Sparring: valt onder Robs
  vaste regel 20 okt). Telling op es-regels: 208 → 25. Bewust NIET veranderd (GEMETEN in DB2 of een object-naam):
  "Corte de Lunargenta" (Faction 2710), "Portal a Lunargenta" (PORTAL_NAME_SILVERMOON = Engels "Portal to Silvermoon",
  zonder City; es-objectnaam niet gemeten), "Estantería de biblioteca de Lunargenta" (item), MH's eigen titel "Guía de la
  ciudad de Lunargenta". Italiaans "Lunargenta" klopt (UiMap 2393 itIT) en is niet aangeraakt. Script + rapport:
  scratchpad `lunar_fix.py` / `lunar_fix.txt`.
- ✅ Coreway-gat GEBOUWD (Rob: *"mee in deze release"*). CampaignLeadIn.lua COREWAY: startplek Lor'themar Theron
  Silvermoon 45.43/70.33 (Zygor "The Coreway Advance Campaign" ~19247; Shift-J = Rob GEMETEN) → nu een routeknop.
  HOME_CORE_AVAILABLE noemt Lor'themar + Shift-J (8 packs; Adventure Guide/Suggested Content/Shift per taal GEMETEN in
  GlobalStrings 25748/25749/17213). OMNIUM_WK_OBJ_6 = route Missive (50.9, 73.6) → Umbric → Rommath; campagne uitspelen;
  Runic Archive Orb + de quest van het eind (99647, automatisch na 95307, Zygor) naar Rommath (8 packs incl. esMX). NPC-/
  itemnamen GEMETEN (Wowhead per taal; esMX via DB2 Creature/ItemSparse). Quest-titels 12.1.7 in andere talen NIET
  meetbaar (Wowhead "Unbekannt") → niet genoemd; de Missive staat in geen DB2 → esMX "la carta del magíster".
  AFGELEID/open: of de Missive altijd nodig is (Zygor: alleen zonder 99509) → TESTLIJST "2 dec (nacht)".
  Rob test 1 (GEMETEN): Home-regel + knop OK. Maar de Folio-route stond alleen in de tooltip van de account-tab
  (AccountWeeklyChecklist, en alleen zolang deze week nog geen stap gedaan). Nu ook op de Folio-tab zelf onder
  "Unlocked: 5/7 steps" (OmniumFolio.lua BodyText, alleen 12.1.7 en stap 6 de volgende) + link "mhfoliomissive" →
  waypoint Missive (OMNIUM_MISSIVE_NAME, 8 packs). Rob: *"doe die tijdelijke campagne maar naar boven toe … Dat mag
  voor de release nog."* → CampaignLeadIn `current = true` (Coreway); HomeDashboard bouwt die vóór "Also handy"
  (reference.campaignNow); af = weg. Bij een nieuwe patch de vlag verhuizen.
  Rob: *"Misschien moeten we, voor als mensen voor het eerst, nog een pop-up geven en dit eenmalig aanbieden. Ja, zet hem
  aan de teller bij."* → teller HOME_CAMPAIGN_PROGRESS_FMT (alleen `current`, per character via IsQuestFlaggedCompleted;
  8 packs) + NewChoices-kaartje "campaignnow" (perChar, alleen zolang de keten op dit char niet af is; knoppen route +
  "Got it"). Het account-brede kaartje "patch1217" kon het niet dragen (al gezien). ⚠️ Bij de volgende patch: `current`
  verhuizen én het kaartje een `again` geven (anders ziet niemand de nieuwe).
- ⏸️ Talebound: NIETS voor bouwen (Rob: *"We gaan er niks voor maken … Ik kom op terug, maar op dit moment zeker niet."*);
  IDEEEN.md "Talebound … LATER".

**Avond — macro's opruimen + "MH …"-label weg + terugval-icoon** (Rob: *"Ja, die mogen weggehaald worden"*, *"Ja, de
Bouwchat mag de vraagtekens zo oplossen."*). ForeverBlock.lua onderaan:
- OldMacros/ForeverMacroClean: alleen "MH <bloktoets>[ <tag>]", nooit op een actieslot 1-180 (Robs muis 7/9 = "MH SHIFT-X"/
  "MH SHIFT-Z", GEMETEN macros-cache), nooit wat het blok gebruikt, nooit een andere tag. 🔴 Eerste versie haalde ook
  GEDEELDE account-macro's zonder tag weg: Robs Warrior verloor er 10 ("MH 4", "MH CTRL-Q" 2× …; GEMETEN chat). Nu alleen
  met `/mh macros clean shared` + waarschuwing. Herstel op andere chars: KeyBlock ziet de lege knop → "Nieuw voor je
  toetsenblok" / Bijwerken (AFGELEID KeyBlock.lua r.1967). Kaartje NewChoices "macroclean" (per char, alleen als N>0).
- Label: hooksecurefunc op Update van de Blizzard-knoppen; Name leeg bij MH-blokmacro's (ActionButton.lua r.622 GEMETEN).
- TipLine: `#showtooltip [cond] X; …; fallback` waar geen clause altijd past (vormbeveiliging, Stealth, Warrior-stances);
  eerst weg bij >255 bytes. Niet op de heal-toets (formHeal). Offline GEMETEN (eigen class_check-dump, 12x4, 1-60): "?"
  mogelijk alleen bij Druid C op levels zonder vorm; Warrior 11 en Rogue 6 toetsen met terugval-icoon; Shaman 21/21,
  Paladin 19/19, Mage 17/18, Priest 16/17, Hunter 17/22, Warlock 16/19, Druid 4/21 toetsen = de spell zelf.
  Of het icoon in een vorm dof is: niet gemeten (testpunt).

**Middag — Robs keuzes, letterlijk "We volgen even jouw advies" (via Sparring 02-12). GEBOUWD, niet in het spel gezien:**
- Ctrl-R/F3 (Druid rez) `open = true`: geen vormbeveiliging meer (ForeverBlock_Druid.lua).
- Holy Paladin / Discipline Priest: zonder healer-ORDERS blijft ook na 40 de levelvolgorde + FTALENT_HEAL_NOORDER (7 talen).
- Resto Shaman <40: zo gelaten. Vorm-onderwerpen What is what: LATER (IDEEEN.md).
- Macro's 3: `MAX_CHARACTER_MACROS or 18` → Constants.MacroConsts (30 in Forever, GEMETEN branch forever) op alle 6
  plekken (ForeverBlock MaxChar/MaxAcct, ForeverMacros, InterruptMacros).
- Macro's 4: een toets zonder keuze (PlainBody: alleen "#showtooltip\n/cast X", geen [ ] ; !, geen cmd) krijgt de
  spell zelf (occ.spell zonder macroName). KeyBlock PlacePlan: dezelfde toets in een andere vorm (oudere rank, eigen oude
  "MH <key>"-macro, of omgekeerd) = keep + row.foreverSwap (ns.ForeverBlockSameKey), nooit opzij naar blok D;
  ns.ForeverBlockSwapInPlace (na elke RefreshExisting, buiten gevecht) zet hem ter plekke goed. Diagnose:
  ns.db.foreverSwapLast + /mh block why ("Forever spell (no choice, no macro)"). Oude "MH …"/"28B"-macro's NIET verwijderd
  (Robs aparte go). Druid 1 (Maul-lampje) blijft een macro: het lampje-punt is op Robs woord afgesloten.
- Teksten: FHOWTO_ROLES_FOLDED_FMT "op de knop Alle rollen" (niet "bovenaan"; 6 talen). Shifting Power: GEMETEN Wowhead
  Forever-tooltip 1322605 = kost 55% basismana, geeft 40 Energy → "costs mana … gives 40 Energy" (8 packs); de
  beginnersfout klopte. PRD-zin ook bij Cat (stond alleen bij Bear; menunamen per taal al GEMETEN 30 nov).
- Korte Druid-20-testlijst bovenaan TESTLIJST.

**Dekkingscontrole GEBOUWD** (Rob via Sparring 02-12: *"eigenlijk moeten we dat dus voor alles en voor iedereen
hebben"* → *"ik zeg ja"*; zonder helpers): `run forever_coverage` (tools/forever_coverage.py). Universum = DB2 wowf 71139:
class-spells die je echt krijgt (MH-trainerlijst ∪ forever_spellsource auto/quest ∪ TraitDefinition), ras-spells
(SkillLine categorie 9), zonder passives / runes / talen / wapen-skills; ranks = één spell. Twee vragen: UITGELEGD
(naam of `<S:id>`-token in ForeverHowToPlay CLASSES/ROLES/PLANS/COMMON + enUS FHOWTO/FWIW/FDONOW/FTALENT/FORDER/FRACE)
en IN WAT DRUK JE IN (ORDER_EXTRA/AOE_ORDER/KEEP_* + "Simple order"). Controles OK (Wrath, Heroic Strike, Berserking via
<S:20554>, negatief). Uitkomst 2 dec: 68 nergens uitgelegd (alle ras-spells WEL), 159 niet in Wat druk je in.
Lijst: `docs/forever/DEKKING_GATEN.md` (`--write` maakt hem opnieuw + baseline). Lint [32] (SOFT): een NIEUWE
onuitgelegde spell t.o.v. `tools/forever_coverage_baseline.json`. "Niet nodig" = `tools/forever_coverage_skip.json`
(alleen met gemeten reden; nu leeg). ⚠️ Berserking stond WEL in "Your race" (als <S:20554>, daarom vond grep niets);
wat ontbrak is de regel in Wat druk je in.

**Kleine controleronde A+B op 5614ec8..ededef3** (Sparring 02-12 onder Robs ja "de tweede ronde ... en de class check";
rapporten `Tools\verhuizing\controleronde-delta-02-12.md` (A, 2F/6T) en `-B.md` (B, 3F/10T)). Gerepareerd, A+B eens:
- F1 Fury Warrior 10-29 kreeg de kale class-volgorde (1e5ec48 `return nil` vóór de playAs-terugval) → `and not low.playAs`
  (ForeverHowToPlay.lua RoleOrderSecs; zelf nagelezen).
- ptBR "Serguei Hinoto" / "A ajuda de Hinoto", ruRU «Помощь Хинотта» (pack-eigen namen, GEMETEN door beide).
- Blast Wave raakt alleen rond jou (beide, DB2) → Fire AoE-zin herschreven (8 packs); Charger "350 gold in total (150 of it
  is a donation)" (8 packs); esMX "una Palabra de poder".
- ✅ Keuzes daarna GEBOUWD (Sparring 02-12: Robs vaste ja van 30 nov "Ik volg uiteraard weer jouw advies ... gewoon
  doorgaan"): Prot Warrior 10 zo gelaten; Frost AoE + "Cone of Cold and Arcane Explosion can break it too" (8 packs);
  Priest `soloRow` = Holy Fire, Shadow Word: Pain, Mind Blast, Smite (volgt de eigen Priest-teksten; Shield niet erbij);
  Thistle Tea "The poison quest also gives" (8 packs); esMX FWIW_REAGENTS_B "Pólvora cegadora"; Symbol of Divinity-
  commentaar; MBUFF_PET_WHY_SOLO_SUCC "one guide says" (8 talen); nlNL Arcane Brilliance-zin. Mind Control channeled:
  niet aangepast (Classic-gedrag, niet in Forever-data te meten).
- (was) OPEN, keuzes naar Sparring: Prot Warrior 10 zonder Defensive Stance krijgt nu de kale volgorde (A T3 / B T10); Frost
  AoE-zin waarschuwt alleen voor Blizzard (B T2); Priest solo-rij vs eigen Priest-tekst (B T3); Thistle Tea-zin (B T5);
  esMX FWIW_REAGENTS_B poedernaam (B T6); Symbol of Divinity (B T7); Mind Control channeled (B T8); Succubus "the guides"
  = één gids (A T2); nlNL "cast je toets van Arcane Intellect" leest scheef (A T6).

- ✅ B GEBOUWD: What is what verbergt onderwerpen van een andere class (WIW_TOPICS `cls`: PETS/PETTRICKS/PETBEST/PETRARE
  Hunter, POISONS Rogue, COMP Mage), op de pagina én in de zoekbalk; knop "Show all classes" (`ns.db.foreverWiwAllClasses`).
  7 talen (zelf vertaald). Er is GEEN Cat Form-onderwerp: gemeld, niet verzonnen. Niet in het spel gezien.
- ✅ What is what "Finding a group": toets I + naam "Looking For Group" nu zeker (Rob GEMETEN 2 dec); namen per taal
  GEMETEN (GlobalStrings LFG_TITLE, Forever 71139). TESTLIJST: Maple Seed, toets I, `/mh new` op [x].
- A (uitzoeken, niets bouwen): Druid Ctrl-R toont in Cat Form "MH CTRL-R 28B". Oorzaak GEMETEN: de vormbeveiliging
  (ForeverBlock.lua BodyRaw pair-tak, r.~631, `[nobonusbar:1/2/3]` op Rebirth én Revive) → in een vorm past geen
  clause, #showtooltip heeft niets, de knop toont de macronaam. Voorstel + macro-systeemvraag: naar Sparring.
- C GEMETEN, gemeld aan Sparring (keuzes, niets gebouwd): V1 Holy Paladin en Discipline Priest hebben geen ORDERS-band 1
  → vanaf 40 (of met "heal from the start") geen talentregel; V2 Resto Shaman <40 krijgt Enhancement-talenten terwijl
  het paneel solo cast (geen Elemental-volgorde). class_check 0 FOUT; Lightning Bolt "from 5" = vals alarm (r.926).
- ✅ Spirit Healer-teksten (Robs vaste ja, Sparring 02-12; bron zelf nagemeten: Forever EventImplementation.lua r.863,
  MIN_RES_SICKNESS_LEVEL 11, CONFIRM_XP_LOSS 25% "equipped and inventory"): FDEATH_COST_NONE (was "durability toch weg"
  = FOUT), FDEATH_COST_FMT (+armor), NEWC_FIVE_4 (vast 25%, tassen, vanaf 11), FWIW_SICK_B (+tassen). 7 talen, zelf vertaald.
  SicknessMinutes() (ForeverTravel.lua r.2208, min(10, level-10)) NIET aangepast: MEETPUNT in de TESTLIJST.

## ▶▶▶ 1 dec avond laat: ROBS FOUT "Wat druk je in" (Priest healer solo) — vaste ja (Sparring 01-12), NOG TE BOUWEN

Rob (Willow; "Aaron" = addon), letterlijk: "Er staat nu volgorde nu. En daaronder krijgen we alleen niemand om te healen.
Doen we eerst smite, mindblast en shadow with pain. En maak af met je wond. Behalve dat ik mijn wond er niet heb ... Maar
wat moet ik nou precies doen? ... Of is dat fout van onze Aaron? En als het een fout van onze Aaron is, hebben we meer van
dit soort fouten." Screenshot: Priest level 10, healer-richting, solo, nlNL. Opdracht Sparring:
1. SOLO vs GROEP: niet in een groep → "Volgorde nu" = de solo-schadevolgorde, en de heal-volgorde wordt een regel "In een
   groep: …"; in een groep andersom. Alle healer-richtingen (Priest Holy/Disc, Druid Resto, Shaman Resto, Paladin Holy).
   Zoek ook andere plekken waar de rol-volgorde solo/groep niet volgt.
2. WAND: "maak af met je wand" alleen met een wand in het ranged-vak.
3. LAYOUT: een situatieregel met meerdere iconen + lange tekst overlapt de regel erboven (hoogte/uitlijning).
4. Daarna een paneel-dump (zoals hunterA_dump.lua 30 nov) per class/richting, level 1-20, solo én groep: past de
   volgorde, geen spell die je niet hebt, geen item dat je niet draagt, geen afgekapte/overlappende tekst. Melden.
Wat ik al GEMETEN heb in de code (ForeverHowToPlay.lua, regelnummers 1 dec avond):
- r.3215 `local healer = opt and opt.healer`; r.3241 healer houdt heals in de rij. ORDER_EXTRA r.2431 PRIEST
  `solo = { Holy Fire, Smite, Penance, Mind Blast, Shadow Word: Pain }`, Shaman r.2503 `soloKey = FHOWTO_EARLY_SOLOSH_FMT`,
  Druid r.2461 Wrath-regel FHOWTO_EARLY_SOLO_FMT (healer = true).
- r.3950-3962: de solo-regel (max 3 iconen) gebruikt FHOWTO_EARLY_SOLOB_FMT = "Alone, nobody to heal? %s, then finish
  with your wand." ZONDER wand-check. De losse wand-regel r.3883 gebruikt wél `HasWand()` (r.~3860-3882, slot 18,
  ItemWeaponSubclass Wand 19). ✅ Fix 2 GEBOUWD (1 dec avond): SOLOB alleen als HasWand(), anders SOLOSH ("Alone,
  nobody to heal? %s."). Niet in het spel gezien. Andere wand-zinnen: r.3883 had de check al.
- Groep-check: nog niets in deze functie (geen IsInGroup); de volgorde-rij komt uit de rol-tekst (RoleOrderSecs) +
  data.seq. Het paneel: OrderPanel, rijen data.seq / data.situ / data.orderNotes (r.~4880-4940).
- Layout: de situ-rijen worden in het paneel getekend rond r.4880-4990 (rijhoogte per regel met iconen).
- ✅ Fix 1 GEBOUWD (Bouwchat 01-12 (6)): healer NIET in een groep (`IsInGroup()`) → rij = aanvallen (ORDER_EXTRA
  `solo` / nieuw `soloRow`: Priest Holy Fire/Smite/Penance/Mind Blast/SW:P, Shaman Flame Shock/Lightning Bolt, Druid
  Moonfire/Wrath, Paladin Seal/Judgement/Holy Strike/Holy Shock — uit MH's eigen roltekst), plus "Low on health?" en
  een regel "In a group, you heal with: …" (FHOWTO_EARLY_GROUPHEAL_FMT, alleen heals uit `groupHeal`, max 3; 7 talen,
  zelf vertaald). In een groep: zoals het was (heals in de rij + "Alone, nobody to heal?"). Paneel ververst bij
  GROUP_ROSTER_UPDATE. Druid "Level as a caster"-regel alleen in een groep (soloOff). Niet in het spel gezien.
- 🔧 Nieuw: `run panel_dump` (tools/panel_dump.py + class_check_dump.lua "panel"-stand): alle classes/richtingen,
  level 1-20, alleen + groep, zonder wand → `C:\Users\RobHu\Tools\verhuizing\paneel-dump.md`, met markeringen
  SPELL/WAND/HEAL-S/HEAL-G/SAME/LONG/ERROR. GEMETEN 1 dec na fix 1: 1080 schermen, 0 errors, healers 10-20 schoon;
  alleen 68× LONG (regel met 2+ iconen en >90 tekens = fix 3). Onder 10 heeft een class nog geen richting (geen healer).
- ✅ Fix 3 GEBOUWD: oorzaak GEMETEN in LayoutIcons (When needed-rijen): het label hing met "LEFT" aan "RIGHT" van het
  laatste icoon, dus verticaal gecentreerd; een label hoger dan het icoon (28 px) stak boven de rij uit. Nu TOPLEFT op
  de rij (gecentreerd alleen als het label lager is dan het icoon). Niet in het spel gezien.
- ✅ TALENTEN A+B GEBOUWD (Rob "a en b" via Sparring): ForeverTalentNext.lua. A: healer-richting (Priest Holy/Disc,
  Shaman Resto, Druid Resto, Paladin Holy) onder 40 → levelvolgorde HEAL_LEVEL (Priest 3 Shadow = Wand Spec 2 + Spirit
  Tap 5 eerst, Shaman 2 Enh, Druid 2 Feral, Paladin 3 Ret); vanaf 40 de healer-volgorde (Dual Spec). B: schakelaar
  per character "I heal dungeons from the start" (Stille hulpjes, FTALENT_HEALEARLY_SW, ns.db.foreverHealEarly[GUID],
  standaard uit). De talentregel in Doe dit nu krijgt dan FTALENT_HEAL_LEVEL (uitleg + naam van de schakelaar).
  Bronnen GEMETEN door mh-research 1 dec (Wowhead/Icy Veins/Mobalytics/stillsixty/warcraftmaps/conquestcapped): voor
  alle 5 richtingen levelen de meeste gidsen in de levelboom en kopen ze op 40 Dual Spec. Wij weken af omdat we een
  DUNGEON-volgorde (warcraftmaps/stillsixty Holy, Holy Specialization 5 eerst) vanaf 10 toonden. Teksten 6 talen
  (zelf vertaald); itIT niet (Dual Spec-naam in it niet gemeten → Engels). Niet in het spel gezien.
  Keuzes, Rob via Sparring: "advies": (1) Disc: zo laten (Shadow als levelvolgorde). (2) ✅ Druid Resto onder 40 →
  Balance-levelvolgorde GEBOUWD: ORDERS.DRUID[1] (wowfdb.com, na Blizzards Balance-rework van 25 nov), HEAL_LEVEL.DRUID
  = 1. Twee losse mh-research-rondes eens (alle node/spell-paren GEMETEN DB2 71139 boom 1089, rij-eisen OK). Let op: DB2
  heeft de hotfix nog niet (oude namen, Improved Starfire 5 rangen; hotfix = 2). Bijeffect: richting Balance krijgt nu
  ook een talentvolgorde (had er geen). Niet in het spel gezien. (3) LATER: vanaf 40 leest MH de ACTIEVE talentset; staat je levelset actief,
  dan noemt hij toch healer-talenten (bestond al).
  🔴 Vóór de release: de healer-levelvolgordes van 506fb21 (HEAL_LEVEL) krijgen nog een tweede onafhankelijke
  controle; ze zijn nu door één onderzoeksronde gemeten (Sparring 01-12, Rob: juistheid gaat voor).
- Later (Sparring 01-12, Rob): stable masters in de nieuwe gebieden.

## ▶▶▶ 1 dec avond (Bouwchat 01-12 (5)): controleronde op de delta sinds v5.14.0 (bfc36c0), per class A+B

Opdracht Sparring 01-12 (onder Robs go): alleen de tekst die sinds 5.14.0 bij kwam; A (met voordeur) en B (zonder,
leest A niet) per class; eens = repareren, oneens of keuze = naar Sparring. Diff: `C:\Users\RobHu\Tools\verhuizing\
delta-01-12.diff`. Rapporten: `...\verhuizing\controleronde-<class>-01-12.md` en `-B.md`.
Stand per class:
- ✅ Hunter (A 2F/8T, B 2F/9T). Gerepareerd: mana-regel COMMON (wand alleen Mage/Priest/Warlock, DB2 SkillRaceClassInfo
  228 ClassMask 400), pet trainers +Harruk/Keldas/Quel'dora (FWIW_PETTRICKS_B/_K), Tracking "all creatures of one kind",
  stal-reden, FCITY_SUB_PETTRAINER (jij leert, dan Beast Training), Trueshot Aura kop "put back on" (KeepIsToggle;
  DB2 30 min), en op Sparrings keuze: voorraadregel munitie = wat in je ammo-vak zit (anders meest in tassen; anders
  beste voor je level; ForeverAmmoHave 2e return), "40: Mail" bij de Hunter, Dismiss Pet "a little less happy".
  Vertaald door mh-writer (7 packs). Harruk ruRU = Харрук (GEMETEN, gezet). Open: deDE/esES
  Shaman-tekst zegt "Panzer"/"Armadura de mallas" voor Mail, de client zegt "Schwere Rüstung"/"Mallas" (SkillLine 413,
  cache 71139) → in de Shaman-ronde meenemen.
- ✅ Warlock (A 5F/9T, B 6F/5T). Gerepareerd (A+B eens): rijden = gratis via Felsteed-quest (Do this now 30-39 en 40+
  eigen regels FDONOW_RIDE_SAVE_WARLOCK_FMT / _WARLOCK_ONLY_FMT, knop naar class quest; welkomstkaart NEWC_FIVE_5_WARLOCK
  → What is what Riding); ForeverBuffs: Imp-advies volgen is geen eigen keuze meer; Summon Incubus in DEMONS; "20:
  Ritual of Summoning … out of a fight"; Blood Pact = boek vanaf 4 (HTP + MBUFF_PET_WHY_GROUP); Dreadsteed vóór 25 nov
  → warlock trainer Org/SW gratis; Curse of Recklessness "from 14"; FCITY_SUB_DEMONTRAINER "first villages: only Imp
  and Voidwalker books, the guides say". FDONOW_RIDE_WARLOCK_FMT wordt niet meer gebruikt (sleutel blijft staan).
- ✅ Warlock gecommit 6f79870.
- ✅ Paladin (A 2F/7T, B 2F/7T). Gerepareerd (A+B eens): volgorde "What comes later" (60 onderaan); rijden: paard op
  40 gratis en zonder rij-skill (DB2 MountCapability 555/556 ReqRidingSkill 0, GEMETEN; in het spel niet gezien) →
  Do this now eigen takken (FDONOW_RIDE_SAVE_PALADIN_FMT 30-39, _PALADIN_ONLY_FMT 40 zonder paard, _PALADIN_FMT als
  tip met paard, _PALADIN_CHARGER_FMT met Charger zonder rij-skill → Grayson/Danitha gratis) en welkomstkaart
  NEWC_FIVE_5_PALADIN; Charger-regel met snelheid en "Did it before that?"; "Forsaken" → "Undead" (ChrRaces). Ook
  (twee losse B-helpers, Warlock+Paladin): COMMON First Aid "the bigger ones come from manuals".
  Vertaald (mh-writer). GEMETEN 1 dec: ChrRaces 5 = Untoter/Untote, Mort-vivant, No-muerto, Morto-vivo, Нежить (de
  meervouden in de tekst volgen daaruit, AFGELEID); SpellName 13819 esES "Invocar a caballo de combate", esMX "Invocar
  caballo de guerra" (klopt met de packs).
- ✅ Paladin gecommit e543ded.
- ✅ Mage (A 2F/8T, B 2F/8T). Gerepareerd (A+B eens): Immune-regel per school (Fire Blast is ook vuur, DB2 SchoolMask
  4); Conjure rang 60 uit een boek maakt 10 (DB2 28612); Teleport: Dalaran (Alliance 50) niet bij de Portal Trainer,
  plek onbekend; "his own city" → "their"; Well Fed niet van elk gekookt eten (Charred Wolf Meat, DB2) ook in
  FWIW_FIRSTAID_B. Vertaling loopt.
- ✅ Priest (A 1F/5T, B 2F/2T; nieuwe Priest-zinnen zelf kloppen met DB2). Gerepareerd (A+B eens): welkomstkaart
  NEWC_FIVE_4 (bij lage levels minder of geen Resurrection Sickness; GEEN getal, zie keuzes); Light Feather voor
  Levitate 1706 in de voorraadregel (MADE_SUPPLIES PRIEST); Touch of Weakness "hits you up close" + 10-min-buff.
- ✅ Mage + Priest gecommit c4a766b.
- ✅ Warrior (A 1F/4T, B 2F/3T). Gerepareerd (A+B eens): welkomstkaart punt 1 voor Warrior/Rogue = NEWC_FIVE_1_MELEE
  (nieuwe rank komt vanzelf op je knop; DB2 SupercedesSpell-ketens GEMETEN, in het spel NIET gezien) en FWIW_RANKS_B
  (mana-spells houden de oude rank, Warrior/Rogue/Bear-Cat niet); Bloodthrill "30 at the earliest" (rij 5, DB2);
  "A fight starts with little or no Rage" (Charge geeft 9 vanaf 4) in HS_RAGE-zin en Warrior-tekst r.252.
- ✅ Warrior gecommit 4a9b92c.
- ✅ Rogue (A 0F/5T, B 1F/8T; Rogue-spelregels zelf kloppen met DB2). Gerepareerd (A+B eens): Touch of Zanzil krijg je
  altijd bij de kist en kost Agility; Pick Lock heeft Thieves' Tools nodig (class quest 16 of kopen); Garrote/Ambush-
  vraag bevat nu "behind the enemy" (het paneel toont alleen de vraag); "no heal spell of its own (some races have
  one: F4)". Ook (Warrior B T3 + Rogue B F1, twee losse helpers): rijzinnen "next to the trainer" i.p.v. "him" (Velma
  Warnam is een vrouw) en "on Zephras Isle the trainer does both" (Genn).
  Vertaald (mh-writer). Open: esMX noemt Lockpicking "Forzar cerraduras" (ForeverClassQuests_esMX r.203) én "Ganzúa"
  (ForeverHowToPlay_esMX) — SkillLine 633 esMX meten.
- ✅ Rogue gecommit 33ee73e.
- ✅ Shaman (A 2F/7T, B 2F/4T). Gerepareerd (A+B eens): de/fr perk-naam Reagenzwirtschaft / Économie des composants
  (DB2 1225503); Windfury Totem "(32, on the totem bar, needs the Air Totem)"; Astral Recall "(block D)". Ook (A F2 +
  mijn open punt van vanmiddag, DB2 GEMETEN): Mail-namen es "Mallas", mx "Malla", pt "Malha", de "Panzer" (trainer,
  SpellName 8737) / "Schwere Rüstung" (vaardigheid) — ook de Hunter-regel deDE. En "40: Mail" in de Shaman-klasseregel
  (A T6; zelfde DB2-feit als bij de Hunter, Sparring koos dat daar). Vertaling loopt.
- ✅ Druid (A 1F/5T, B 0F/5T). Gerepareerd (A+B eens): Skyborne-keten "moonglade" `untilDone` (de teleport komt bij het
  AANNEMEN van de laatste quest, dus de keten loopt tot die is ingeleverd; ForeverClassQuests StepRaw); Teleport:
  Moonglade "from a quest …"; Feral Swiftness "15 at the earliest" + Dash "R in Cat Form"; "Stuck in roots … From level
  10 (Bear Form)". Vertaling loopt.
  Één helper: Maple Seed rood zonder "For Rebirth" (B T4); Alfina-stap misschien overbodig (A T4: meten of Sheldras
  "Moonglade" ook zonder Child of Nature geeft); Balance 32+ label "Eclipse (3 points)?" kort (A T5, oud).
  Vertaald. Nog meten: questnaam "Child of Nature" (94911/94912) per taal (staat Engels); deDE "Moonglade"/"Nighthaven"
  Engels in de packs — AreaTable 493 / 7. deDE meten (Thunder Bluff blijft daar Engels, dus kan kloppen).
- CONTROLERONDE KLAAR voor alle 9 classes. Daarna: Robs fout hierboven (fix 1, 3, dump), stable masters nieuwe gebieden.

### ▶▶ BESLIST 1 dec laat — Rob via Sparring 01-12, letterlijk "advies" voor ALLE keuzes hieronder. NOG TE BOUWEN.
Regels (Sparring) voor elk punt, ook de niet genoemde (Rogue/Shaman/Priest/Druid verderop): gemeten feit = repareren;
gidsen oneens = beide noemen of zachter; alleen in het spel te meten = testpunt en de tekst niet stellig. Rob: juistheid
gaat voor zuinigheid. Wel: één nette ronde, zelf meten waar het kan, weinig helpers (weeklimiet). Lint, push, geen tag.
Vertalen: enUS + nlNL zelf, de 5 packs + it via één mh-writer-batch aan het eind.
- Hunter: afleren/aanvalssnelheid → alleen testpunt. Hunter's Mark → "others skip it on enemies that will die soon (it
  costs mana)". Kat → "a cat or a raptor". Start-quiver → "keep it: it holds your ammo and shoots faster". Niet temmen
  boven je level → toevoegen als tooltip/DB2 het bevestigt. Slaapzak Thoradin's Wall → meten (Zygor), dan repareren.
  "see Your pet" → "(on the Your keys tab)". Ammo (Hunter) → rood bij 0, oranje onder 200.
- Warlock: "No stone … makes one" → alleen zeggen als de knop de MH-macro is (code). Na 20 → "Alone: the Voidwalker (or
  Succubus/Incubus)". Soul bags → "the guides say". Felsteed/rijden-detectie → testpunt met de /run uit rapport A.
- Paladin: Charger-kosten erbij (data heeft MH al). Seal of the Crusader → laten. Symbol of Divinity/Kings → niet
  rood/oranje. Plate Mail → testpunt op 40 + tekst "at your trainer if the game does not teach it". Holy/Prot-tekst →
  paard en Charger ook noemen. What is what Riding → Paladin-paard + Journeyman-terugweg toevoegen.
- Mage: Shift-X op 12x4 (Arcane Brilliance-zin) → juiste toets of geen toets. Teleports in Overzicht/Do this now →
  Portal Trainer i.p.v. class trainer. Mage Armor vs Ice Armor → één lijn: Ice/Frost Armor bij levelen, Mage Armor als
  mana het probleem is; paneel en tekst gelijk. "half of your mana keeps coming back" → duidelijker. "Step back before
  you cast" bij meer vijanden → toevoegen.
- Overige keuzes in dit blok (Priest/Rogue/Shaman/Druid): volgens de regels hierboven.
STAND Bouwchat 01-12 (7) (bijwerken per commit; enUS + nlNL zelf, de 5 packs nog NIET vertaald):
- ✅ Hunter: Hunter's Mark "others skip it on enemies that will die soon"; "a cat or a raptor (both have Claw)" (DB2
  SkillLineAbility 217 Raptor ↔ 16827 Claw, GEMETEN); koker "Keep … until you have a better one"; temmen boven je level
  kan niet (GlobalStrings 12194 PETTAME_TOOHIGHLEVEL, GEMETEN; de grens "boven je level" zelf AFGELEID); slaapzak
  "top of Thoradin's Wall … climb up from the Hillsbrad side, over a cart" (Zygor Forever GEMETEN: Arathi 22.48,24.13,
  kar Hillsbrad 87.58,47.88); "(see "Your pet", on the Your keys tab)"; Hunter-munitie rood bij 0, oranje onder 200
  (ForeverClassVendors). Afleren/aanvalssnelheid = testpunt.
- ✅ Warlock: "No stone … makes one" noemt alleen nog de toets van MH's healthstone-MACRO (ForeverHowToPlay ~r.1340);
  demon-regel MBUFF_PET_WHY_SOLO_SUCC zodra je Succubus/Incubus hebt; FWIW_BAGS_B "the guides say soul bags fit too".
  Felsteed = testpunt met de /run uit rapport A.
- ✅ Paladin: Charger-keten "three dungeons (Stratholme, Dire Maul, Scholomance), materials and 350 gold" (Wowhead
  Forever, GEMETEN door rapport A); Plate Mail "if the game does not teach it to you by itself" (testpunt op 40);
  Holy/Prot-teksten noemen nu Warhorse (40) en Charger (60); FWIW_RIDING_B: paard gratis op 40 zonder rij-skill +
  Journeyman-terugweg (Grayson/Danitha); Symbol of Divinity 17033 / Symbol of Kings 21177 nooit rood/oranje, geen
  koop-regel, geen opraak-melding (ForeverClassVendors OPTIONAL_REAGENT). Seal of the Crusader: gelaten.
- ✅ Mage: Arcane Brilliance-zin "your Arcane Intellect key (**Shift-X**)" — vet, dus de 12x4-omzetting pakt hem nu
  (was platte tekst = niet omgezet; de oorzaak GEMETEN in KeyMap-commentaar r.~1188); teleports/portals uit
  `now`/`total` van ForeverTrainerCompute naar `out.portal` (Overzicht, Doe dit nu, trainer-pijl tellen ze niet meer;
  "Learn now" noemt ze nog met hun Portal Trainer); Keep on Ice/Frost Armor + "(mana runs out before your health?
  Mage Armor instead)" alleen als je Mage Armor kent (KEEP_NOTE `known`); Mage Armor-zin "half of your normal mana
  regeneration" (DB2 6117, GEMETEN door B); Fire/Frost "step away" vóór Flamestrike/Blizzard. OPEN: de AoE-rij in het
  paneel zelf heeft geen "stap weg"-noot (AOE_ORDER kent geen noten).
- ✅ Warrior: "A swing of yours that misses, or that the enemy dodges or parries, gives no Rage."
- ✅ Priest: Weakened Soul uitgelegd waar hij eerst staat (Human-regel); Mind Control "it is a **channel** …"; nieuwe tip
  FDONOW_RIDE_FREEMOUNT op 40-41 mét rijden (niet Warlock/Paladin), want de oude regel verdween juist als je de gratis
  mount kon halen. Res Sickness-grens = testpunt (getal blijft weg).
- ✅ Rogue: Blind-regel "recipe from your class trainer at 34 (some guides: Poisons 150); Fadeleaf is a herb" (DB2 6510
  GEMETEN door A); Horde leert Poisons pas bij Serge Hinott (quest 2480, WH GEMETEN door A); Pick Pocket-kistjes "from
  about level 20" (ItemSparse 16882 iLvl 20, GEMETEN door B); voorraadregel Blinding Powder krijgt tooltip
  FDONOW_SUP_MAKE_BLIND; welkomstkaart "no extra cost" i.p.v. "free"; esMX FCQ_CHAIN_RO_TOOLS "Ganzúa" (SkillLine 633
  esMX + esES = Ganzúa, GEMETEN). "most guides" bij Stealth: gelaten (A: 4/5 gidsen).
- ✅ Shaman: FWIW_REAGENTS_B "players report that Reincarnation still asked for an Ankh, so keep one with you".
  esES/esMX Plate Mail GEMETEN: SpellName 750 = "Peto de malla" / "Malla de placas", 8737 = "Mallas" / "Malla" (de packs
  kloppen).
- ✅ Druid: Maple Seed-tooltip FDONOW_SUP_REBIRTH_HINT; deDE "Moonglade" (AreaTable 493) en "Nighthaven" (2361) zijn in de
  client Engels (GEMETEN, packs kloppen). OPEN: questnaam "Child of Nature" per taal niet gemeten; Alfina = testpunt.
- ✅ VERTAALD (één mh-writer-batch, zelf vertaald, niet door moedertaalsprekers nagekeken): ForeverHowToPlay_de/fr/es/
  esMX/pt/ru, ForeverClassQuests_de/fr/es/esMX/pt/ru, Translations2026 (de/fr/es/pt/it), ruRU.lua. Namen GEMETEN in de
  gamedata-cache (PETTAME_TOOHIGHLEVEL, Tarren Mill, Hillsbrad, Mage Armor, Rebirth, Succubus/Incubus, Warhorse,
  Charger; quest 2479 de/fr/es). Engels gebleven: questnaam "Hinott's Assistance" in ptBR/ruRU (niet gemeten);
  "raptor" als diersoort niet gemeten (CreatureFamily). itIT heeft geen ForeverHowToPlay/ClassQuests-bestand (valt
  terug op Engels); itIT FWADV_HUN_4 is een oudere korte versie zonder koker-zin. check_drift: 3 oude gedrifte keys
  (CODEX_VENOMSTONE_BODY, GEARLADDER_FOOT, MBUFF_EUI_OVERLAP_HINT), geen van deze ronde.
- ✅ DRUID ZONDER BEAR FORM (Rob + Cisca via Sparring, vaste ja): oorzaak GEMETEN — RoleOrderSecs nam `pick or low`, dus
  de Beer-rol zonder Bear Form (panel_dump: alleen Demoralizing Roar). Nu: geen rol bereikt én de eerste rol mist zijn
  vorm → nil → de class-volgorde (Moonfire → Wrath) + "You get Bear Form from a class quest: do it now" (dump GEMETEN).
  `run panel_dump` heeft nu per class-quest-level een scherm "solo, zonder quest N (…)" en de markering LEEG:
  1551 schermen, 0 errors, LEEG 9 = alleen Paladin 1-3 zonder Seal of Righteousness (quest op 1; dan heb je alleen
  autoattack en Holy Light: AFGELEID onschuldig, niet aangepast). Cat 20 zonder Cat Form: bleef Bear (al zo sinds 30 nov).
  Testpunten: TESTLIJST "1 dec (heel laat)".

### 🗳️ Keuzes voor Rob (controleronde) — Sparring legt ze hem voor
Hunter (elk door één helper gevonden, niet gerepareerd):
- Pet laten afleren kan ook zijn aanvalssnelheid wissen (A T4; Warcraft Tavern beta, launch-fix alleen tweedehands).
  a) laten; b) zin "Check your pet's attack speed in its tooltip before and after."; c) één keer laten meten.
- Hunter's Mark "enemies that need 3 or 4 shots" staat in geen gids (A T3). Voorstel: "others skip it on enemies that
  will die soon (it costs mana)".
- Kat is niet als enige het sterkst: raptor doet even veel (B T8).
- "Do not sell the quiver or pouch you start with" is als vaste regel te streng (B T7).
- Geen dier boven je eigen level temmen ontbreekt (B T5).
- Slaapzak (Cozy Sleeping Bag): laatste stap aan de Hillsbrad-kant van Thoradin's Wall; één bron noemt twee tassen (B T9).
- "see Your pet" op tabblad Levels verwijst naar tabblad Your keys (A T7): a) tekst "(on the Your keys tab)"; b) de
  sectie naar het eerste tabblad.
- Munitie wordt rood onder 200 (één stapel), dus na het eerste schot al (B T6, deel 2). Niet aangepast.
Warlock (één helper):
- ✅ Greshka (npc 12807, Stonard, "Demon Master") TOEGEVOEGD (Sparring: vaste ja) in Find en de Warlock-tekst.
  Clientnamen GEMETEN 1 dec (Wowhead per locale + AreaTable 75/8, controle Turak/Thunder Bluff): ru Грешка; Stonard =
  de Stonard, fr Pierrêche, es/mx Rocal, pt Pedregal, ru Каменор; Swamp of Sorrows = de Sümpfe des Elends, fr Marais
  des Chagrins, es/mx Pantano de las Penas, pt Pântano das Mágoas, ru Болото Печали. Harruk ru = Харрук (gezet).
- "No stone in your bags yet: [toets] makes one" kan een gewone Healthstone-itemknop noemen die niets maakt (A F4, code).
- Na 20 blijft het demon-icoon "Alone: the Voidwalker" zeggen; gidsen: Succubus/Incubus tankt ook (A T8).
- "Soul bags fit too" (FWIW_BAGS_B) als feit; alleen gidsen (A T9). Voorstel: "(the guides say soul bags fit too…)".
- Felsteed gedaan, rijden toch niet "bekend": Do this now-regel kan blijven staan (A T6, spelersmeldingen); `/run`
  in rapport A om te meten. Ook: ziet `Knows(5784)` een Felsteed als verzamel-mount? (B T5).
- ✅ COMMON First Aid-recepten: gerepareerd (Warlock B T4 + Paladin B T6).
Paladin (één helper):
- Charger-keten: kosten (350 goud + spullen + 3 dungeons) staan er niet bij (A T1).
- Seal of the Crusader: wat doe je na de Judgement? Voorstel A T3 (kost een extra knop per gevecht).
- Voorraadregel kleurt Symbol of Divinity (30+) / Symbol of Kings (52+) rood/oranje, terwijl de tekst zegt dat je ze
  bij het levelen niet nodig hebt (A T4). Advies: die twee niet rood maken.
- Plate Mail "bij de trainer" vs What is what "als hij niet vanzelf komt" (A T5) — Rob kan meten op 40.
- Holy/Prot-teksten noemen paard en Charger niet, Ret wel (A T7).
- Welkomstkaart punt 4: Resurrection Sickness pas vanaf ~10 (B T5).
- What is what "Riding": Paladin-paard en Journeyman-terugweg ontbreken (B T7).
- Rob kan meten: Paladin 40 na class quest: rijdt het Warhorse zonder Apprentice Riding, en staat die in het spellbook?
Mage:
- ✅ GEBOUWD (Sparring: "ja"): Light Feather 17056 in de voorraadregel zodra je Slow Fall 130 kent (MADE_SUPPLIES
  MAGE, zonder klik); teleport- en portal-levels in de Mage-regel (20/30, 40/50).
- "In a group, Shift-X casts it" (Arcane Brilliance) klopt niet op 12x4: daar is Shift-X Fire Ward (A F2, code).
- Teleports/portals tellen in Overzicht/Do this now nog als "bij je class trainer leren" (A T1, code van vóór 5.14.0).
- Tekst raadt Mage Armor aan, paneel zegt "Keep on: Ice Armor" (A T2).
- Mage Armor "half of your mana keeps coming back" leest als "helft terug" (B T4).
- "Stap weg vóór je cast" niet in de regels voor meer vijanden (A T8).
- "Learning to Ride" geeft zelf geen mount; de mount-verkoper geeft een vervolgquest (B T8). Ook Priest B T2 zegt dit
  (twee losse B-helpers): ✅ FWIW_RIDING_B en FCITY_SUB_RIDING bijgesteld (Sparring: ja).
Priest:
- A en B ONEENS over de levelgrens zonder Resurrection Sickness: B GlobalStrings 20435 "below level 10" (en dan ook
  geen durability), A volgt MH's dood-venster "below 11" (durability wel). Nu zonder getal ("at low levels less or
  none"). Meten in het spel: sterf met een character van level 10 en lees de Spirit Healer-vraag. Na die meting ook
  FWIW_DURABILITY_B ("Spirit Healer costs 25% extra", vast getal) gelijktrekken.
- "Channel" bij Mind Control niet uitgelegd (A T3); "Weakened Soul" vóór de uitleg (A T4); de "first mount is free"-tip
  verdwijnt zodra je Apprentice Riding hebt, net als je hem nodig hebt (A T5).
Warrior:
- ✅ GEBOUWD (Sparring: "ja"): Warrior/Rogue-munitie rood pas bij 0, oranje onder 20, zonder "one stack"-hint; ook de
  oude ammo-tip pas onder 20 (ForeverClassVendors). Hunter blijft 200 (keuze Rob).
- "A miss or a dodge gives no Rage": wiens dodge? Voorstel "A swing of yours that misses, or that the enemy dodges or
  parries" (A T4).
- ✅ Skyborne/Genn en "him": gerepareerd (zie Rogue).
Shaman:
- ✅ GEBOUWD (Sparring: "optie a", "oranje bij 1"): Fish Oil/Scales tooltip-hint FDONOW_SUP_LOOT_HINT; klik alleen naar
  verkopers van een rode/oranje regel mét winkel (SupClickKey, ForeverDoNow); Ankh oranje bij 1, rood bij 0.
- Reincarnation zonder Ankh kan je laten vastzitten tot je opnieuw inlogt (spelers 20/29 nov) (A T7 + B T4, optioneel).
- FWIW_REAGENTS_B zegt dat de Ankh met de perk niet meer nodig is; spelers melden van wel (B buiten scope).
- esES/esMX Warrior/Paladin "Peto de malla" / "Malla de placas" (Plate Mail) niet als clientnaam gemeten (writer zag
  het; SpellName 750 Plate Mail es/mx meten).
Rogue (één helper):
- Blinding Powder: recept bij de trainer op 34, Poisons 150 (gidsen), Fadeleaf is een kruid (A T3).
- Horde: Poisons leer je pas aan het eind bij Serge Hinott (quest 2480) (A T1).
- "most guides say" bij Stealth: gidsen 4/5 tegen 3 (A zegt "most" mag, B twijfelt).
- Pick Pocket "locked box" pas vanaf ~20 (B T3); Blinding Powder rood zonder uitleg in de voorraadregel (B T7);
  welkomstkaart "walk back: that is free" (B T8: doodgaan zelf kost in Classic 10% durability; Forever niet gemeten).
- MEET (Rob, Warrior 8): Heroic Strike rank 2 kopen, niets slepen: toont je eigen knop nu rank 2?

## ▶▶▶ 1 dec middag (Bouwchat 01-12): WACHTRIJ beginnersvragen Forever — Robs go (via Sparring), geen tag

Rob (voor de lunch, via Sparring): *"Zoek eens even goed rond ... dat als ik volgende keer weer een andere ga proberen te
levelen, dat ik niet weer tegen diezelfde vragen aanloop"* en *"Tot die tijd heb je de go. Eventueel ook voor het maken
van dingen die eigenlijk best wel heel erg logisch zijn."* Bron per punt: `C:\Users\RobHu\Tools\verhuizing\
beginnersvragen-forever-2026-12-01.md` (secties per class) + Sparrings berichten 1 dec (lijst 1-6). Elk punt zelf
nameten vóór bouwen; gidsen oneens = opties; clientnamen per taal meten; per brok testpunt; class-controleronde per
class NA zijn aanvulling (releasepoort). Volgorde (Sparring): F1-F4 eerst, dan Hunter, Algemeen (rijden op 40 bovenaan),
dan Warlock/Paladin/Mage/Priest-gaten, Warrior/Rogue, Shaman/Druid. Find-categorieën (Pet trainer, Stable master,
Riding trainer) na de tekstrondes. Growl-waarschuwing naar Forever = keuze voor Rob (PetTauntProbe.lua staat NIET in
de Forever-toc, GEMETEN).
Stand (bijwerken bij elke commit):
- ✅ (Bouwchat 01-12 (4), Sparrings volgorde na Robs go "tot je echt helemaal niet meer verder kan"):
  - Shaman Water Breathing 131 → Shiny Fish Scales 17057 en Water Walking 546 → Fish Oil 17058 in MADE_SUPPLIES
    (ForeverClassVendors.lua): reagent-regel zonder verkoper-klik. forever_classvendors.py leest nu BaseLevel of
    SpellLevel (was alleen BaseLevel = 0 voor die twee).
  - frFR ForeverHowToPlay: "Premiers soins" → "Secourisme" (SkillLine 129/2942 frFR, GEMETEN; de andere frFR-bestanden
    hadden het al goed). Itemnaam "Trousse de premiers soins" ongemoeid. Sweep van alle beroepsnamen (mh-sweep, 14 beroepen × 6
    talen, SkillLine 71139): deDE/esMX/ptBR/ruRU 0 verschillen; frFR Ingénierie al goed. OPEN, niet aangepast: esES
    heeft per beroep TWEE SkillLines: 182 "Botánica" + 2944 "Herboristería", 197 "Costura" + 2948 "Sastrería"
    (GEMETEN); het pack gebruikt meest de tweede. Welke het esES-beroepenvenster toont = niet gemeten (in-game:
    GetProfessionInfo-naam op een esES-client). frFR 129 én 2942 = "Secourisme", dus daar was het zeker.
  - Earth Shock rank 1 als goedkope interrupt: alleen testpunt (TESTLIJST 1 dec), nog niets gebouwd.
- ✅ GEBOUWD (Bouwchat 01-12 (5), Robs go via Sparring "tot je echt helemaal niet meer verder kan"), NIET in het spel
  gezien: testpunten TESTLIJST "1 dec (avond)".
  1. Lijst 7 punt 1 + Hunter 10: Find kreeg 4 categorieën, elk alleen voor de class die ze nodig heeft
     (ForeverVendors.lua CATS `classes`): Pet Trainer + Stable Master (Hunter), Demon Trainer (Warlock), Portal Trainer
     (Mage). Ook in "Which city?" (ForeverCityServiceRows). Aliassen `/mh vendor pet|stablemaster|demon|portal`. Data:
     ForeverCitySpots.lua kinds pettrainer (17), demontrainer (12), portaltrainer (6), stable (46), GEMETEN mh-research
     1 dec (Wowhead Forever-tooltip, spawn-midden, Zygor NPCData-controle; HandyNotes_ClassTrainers alleen vergeleken).
     Categorienamen = NPC-ondertitel per taal (Wowhead per locale GEMETEN, niet in de client). De class-trainer-pijl
     (ForeverTrainer.lua `not node.kind`) blijft ze bewust overslaan: de pijl zit nu op de Find-rij.
     Open: geen stable master gevonden in Stonetalon Peak, Light's Hope, Valanaar/Shen'dar, Riverglades, Hyjal,
     Azshara-dorpen; Banteazo 228176 (Moonglade) weggelaten (geen ondertitel op Wowhead); welke stad elke portal trainer
     leert = AFGELEID (eigen stad); Penny 9982 (Redridge) 21.53 gekozen boven Zygor 26.80 (AFGELEID Forever-kaartmaat);
     Killium 10061 side A = AFGELEID. Venster `/mh vendor` (660x480) had al meer knoppen dan hoogte (oud, niet vandaag).
  2. Lijst 7 punt 2: Troll-warlock krijgt de Orgrimmar-ketens op 20/30/40 terug (ForeverClassQuests.lua WL_ORC =
     ORCTROLL). Wowhead Forever zegt nu "Orc, Undead, Troll" op 1507-1513/1515, 6560x, 2996/3001/180x, 3631 (GEMETEN).
     Bijvangst, niet aangepast: imp 1485 / voidwalker 1501+1504 race-masks verschillen per bron (SP/QDB/WH).
  3. Lijst 7 punt 3: Skyborne-druid keten "moonglade" (spell 18960): H 94911 Muln Earthfury → Turak → 94913 → Dendrite;
     A 94912 Alfina Nightgaze → Sheldras → 94914 → Dendrite. 94912 → 94914 en "leert Teleport: Moonglade" = AFGELEID.
     NPC_NAMES voor 259118/270459/5504 in 6 talen GEMETEN (Turak als controle).
  Controlerondes per class: later (Sparring), niet vandaag. ⚠️ Releasepoort: de nieuwe Find-teksten (SUB_*) en de
  ketens zijn class-teksten → class_check + controleronde vóór een release.
- ✅ STAP 4 GEBOUWD (Bouwchat 01-12 (4)): Warrior/Rogue/Shaman/Druid-gaten + COMMON "healing potions via First Aid" in
  ForeverHowToPlay.lua (korte blokken), uit `C:\Users\RobHu\Tools\verhuizing\GATEN_WAR_ROGUE_2026-12-01.md` en
  `...\GATEN_SHAM_DRUID_2026-12-01.md`. Fout gerepareerd: Rogue "You move at half speed" gold alleen rank 1 (DB2
  1784-1787: -50/-40/-35/-30%). Bewust niet: Redirect (niet bewezen leerbaar), tankwapen-snelheid, "vecht tegen
  geel/groen", Earth Shock rank 1 als interrupt (Robs macrotest nodig), Flametongue/Windfury Totem (alleen gidsen),
  Int/Natural Shapeshifter (gidsen oneens), Polymorph bij "een vorm bevrijdt je". Vertaald door 2× mh-writer (namen
  uit de gamedata-cache). Open uit het Shaman-rapport: reagent-regel Water Breathing 131 → Shiny Fish Scales 17057 en
  Water Walking 546 → Fish Oil 17058 (geen verkoper; generator forever_classvendors.py r.137 leest alleen BaseLevel = 0
  voor die twee). Releasepoort: controleronde per class nog te doen.
  Open uit de vertaalronde: frFR schrijft overal "Premiers soins" (spell 3273), maar het BEROEP heet in SkillLine
  129/2942 frFR "Secourisme" (GEMETEN cache 71139) — pack-breed nakijken, ouder dan vandaag. deDE: Pick Lock-knop
  "Schloss knacken" vs skill 1809 "Schlossknacken" (spell van Pick Lock zelf niet gemeten).
- ✅ GEBOUWD (vaste ja; Rob via Sparring: "ja goed zo"): 3 fouten in "Wat druk je in". (1) ShortSitu toonde alleen de
  vraag → "Nog geen Rage?" las als "druk 1". Nu: de hele zin als er na de vraag meer dan 4 woorden staan (zonder
  spellnamen en haakjes). (2) HS_RAGE en BEAR_RAGE staan op het paneel onder "Volgorde nu" (data.orderNotes), niet in
  "Als het nodig is"; class_check_dump geeft ze als U/FU-regels door (C1 blijft werken). Tekst ongewijzigd. (3) Kop
  FORDER_H_KEEP_RENEW ("opnieuw zetten als hij weg is") zodra er een buff met duur bij staat; stances/auras/forms/
  aspects/tracking houden "Laat aan staan" (KeepIsToggle, op Engelse naam). Battle Shout 3 min GEMETEN (SpellMisc 6673
  DurationIndex 25 = 180000 ms). 7 talen zelf vertaald. NIET in het spel gezien: testpunt TESTLIJST 1 dec.
- ✅ GEBOUWD (Bouwchat 01-12 (4), Robs vraag via Sparring, letterlijk: "dat ik kan doen alsof ik me ga looten ... maar dat
  hij dan toch de database vult", daarna ":)"): ForeverGatherSpots.lua bewaart een plek ook bij een rechtsklik ZONDER
  beroep. UI_ERROR_MESSAGE-tekst vergeleken met client-strings (UNIT_SKINNABLE_HERB/_ROCK, ERR_USE_LOCKED_WITH_SPELL_S
  en _KNOWN_SI + spellnaam 2366/2575; GEMETEN GlobalStrings 71139; alleen enUS in het spel gezien, andere talen
  AFGELEID). Node = laatste GameObject uit de tooltip-data (Object) of PLAYER_SOFT_INTERACT_CHANGED, binnen 3 s.
  `/mh gather` toont de beslissing + laatste node. forever_nodes.py scant nu ook 656100-656300: GEMETEN (Wowhead Forever-tooltips)
  656160 Wilted Peacebloom en 656161 Stunted Silverleaf, herb skill 1; ForeverNodeSkillData.lua nu 76 nodes. NIET in het spel getest: testpunt TESTLIJST 1 dec.
- ✅ STAP 3 GEBOUWD (Bouwchat 01-12 (4), 1 dec, Robs go via Sparring): gaten Warlock/Paladin/Mage/Priest + COMMON
  mana-regel (5 seconden) in ForeverHowToPlay.lua (korte class-blokken, niet de ROLES), uit de twee GATEN-rapporten.
  Warlock: soul bags ("de gidsen zeggen"), healthstone weggeven, Soulstone 30 min, Subjugate Demon 30, Felsteed 40 +
  Apprentice Riding (Blizzard 9 nov), Dreadsteed 60 + Journeyman (25 nov), Fear-fout. Paladin: Crusader-Judgement,
  Judgement/HoJ 10 yd, HoJ 1 min, BoP vervangt je blessing, Redemption veel mana, Plate Mail bij de trainer + paard op
  40, Charger 60. Mage: Polymorph-types, Nova breekt door Blizzard (13 nov), Conjure 2/cast +2/level, Well Fed, Blink,
  Evocation 8 min, armor-keuze, Arcane Brilliance-boek 56, Immune. Priest: race-spells uitgelegd, PW:S pushback +
  rage (Blizzard 30 sep), Inner Fire 20, Psychic Scream-risico, Fear Ward, Mind Control, Codex-naam. Bewust NIET:
  Warhorse-riding (bronnen oneens), drop-plekken boeken, Dalaran-trainer, BoP-niet-op-tank, frost-immune mobs.
  Vertaald door 2× mh-writer (7 packs). ⚠️ Releasepoort: class_check + controleronde per class nog te doen.
- ✅ DEMON-KNOP (Bouwchat 01-12 (3), vaste ja, Robs test 1 dec: icoon zei "Summon Imp" terwijl hij alleen was):
  ForeverBuffs.lua PickDemon/DemonAdvice: eigen keuze eerst; anders alleen + Voidwalker bekend + Soul Shard (item
  6265, GEMETEN in CLIENT_NAMES_FOREVER) = Voidwalker, groep of geen shard = Imp; reden in de zin onder het icoon
  (MBUFF_PET_WHY_SOLO/GROUP/NOSHARD, 7 talen + nl, zelf vertaald). Keuze onder nieuwe sleutel warlockDemon2: de oude
  bewaarde ook de Imp van level 1-9. Een summon telt alleen als keuze als hij afwijkt van het advies; het advies volgen
  wist de keuze. `/mh buffs` toont de beslissing. NIET in het spel gezien: testpunt TESTLIJST 1 dec.
  ✅ Rob testte solo: goed (2 screenshots, via Sparring). Groep en geen-shard nog niet getest.
- ✅ GEBOUWD, Robs ja via Sparring (letterlijk: "Ja, de welkomkaart is een absolute topper. En de goal [Growl] staat
  aan de groep is ook absoluut een topper. Dus zeker doen."):
  - Welkomstkaart "5 things to know" (NewChoices.lua id fivethings, per character, vanzelf t/m level 15, `/mh new`
    altijd): ranks/trainer, elite, rested XP, doodgaan, sparen voor rijden; knoppen naar What is what-onderwerpen en
    Find riding. Bewust NIET Sparrings "één vijand tegelijk / eten" (geen gemeten onderwerp) en niets uit Algemeen 3-9.
    Vertaald door mh-writer (namen uit FWIW_* per pack); itIT-blok met Engelse namen (Forever-itIT-client is Engels).
  - Growl-waarschuwing op Forever: PetTauntProbe.lua nu ook in MidnightHelper_Camelot.toc (⚠️ HERSTART). Taunts =
    Growl 2649, Torment 3716, Suffering 17735 (Wowhead Forever-tooltips "Taunt…", GEMETEN 1 dec), op Forever ook op
    NAAM (veel rank-id's). Geen rolcheck voor jezelf op Forever (hunter/warlock tanken niet: AFGELEID); rol "NONE"
    van anderen = onbekend = toch melden. NIET GEMETEN: of GetPetActionInfo op Forever de autocast-vlag geeft (1/nil
    of true/false; beide geaccepteerd) → testpunt `/mh pet`.
- In-game testlijst ververst (1 dec 15:38, was 21 nov); Robs 4 vinkjes uit het spel eerst in TESTLIJST gezet.
- ✅ GEBOUWD, Robs ja via Sparring ("En ja op je vraag over die region-regel onderin de do-this naam"): een eigen regel
  boven het geld in Do this now (ForeverDoNow.lua SupText, data ns.ForeverClassSupplies in ForeverClassVendors.lua):
  icoon + aantal van wat je class NU gebruikt (reagents van bekende spells uit FOREVER_CLASS_REAGENTS, ammo bij een
  boog/geweer, Soul Shards vanaf 10). Rood = 0 (ammo < 200), oranje < 5 (eigen keuze). Tooltip + klik naar Find.
  Zelfde schakelaar als de reagent-regels. Eigen regel omdat de geld-rij al vol is (W 300). Sparrings Blinding Powder
  (34) zit niet in de DB2-data van FOREVER_CLASS_REAGENTS, dus niet getoond. Vertalingen zelf gemaakt.
- STAP 3 deels: rapport Warlock/Paladin binnen (`C:\Users\RobHu\AppData\Local\Temp\claude\GATEN_WL_PAL_2026-12-01.md`).
  ✅ Fout gerepareerd (vaste ja): Retribution-60 "the Charger quest (Alliance)" → "(Human, Dwarf and Forsaken; it also
  teaches Journeyman Riding)" in 8 talen; Journeyman Riding per taal GEMETEN (SpellName 33391 wowf 71139: de Geübtes
  Reiten, fr Compagnon cavalier, es/esMX Oficial jinete, pt Profissional de Montaria, ru Верховая езда (подмастерье)).
  Rasnamen = zoals die packs ze al schreven. Drain Soul-claim van ronde 1 verworpen (DB2: kans per tik).
  Rest van de gaten (soul bags, Healthstone, Soulstone, Subjugate Demon, Felsteed/Dreadsteed-riding, Seal of the
  Crusader, BoP, Redemption, Plate Mail bij trainer): ✅ gebouwd 1 dec (zie STAP 3 bovenaan) — releasepoort blijft.
- Reagent-regel: Blinding Powder erbij voor Rogues (Blind 2094 → item 5530, SpellReagents 71139 GEMETEN), zonder
  verkoper-klik (zelf maken). Priest zat er al in (Prayer of Fortitude → Holy/Sacred Candle, vanaf 48).
- ✅ ALGEMEEN 3-9 + RIDING: tweede ronde klaar en vergeleken → `C:\Users\RobHu\Tools\verhuizing\algemeen3-9-beide-eens-01-12.md`.
  Gebouwd: 7 What is what-onderwerpen (GROUPFIND, COLORS, BAGS, ARMOR40, SLEEPBAG, FIRSTAID, RIDING; enUS +
  WIW_TOPICS in ForeverOverview.lua), vertaling door mh-writer. Niet gebouwd (nog open uit de lijst): Do this now-tips
  op 14 (sleeping bag) / 40 (mail/plate) en de schedel. Rapporten gekopieerd naar `C:\Users\RobHu\Tools\verhuizing\`.
- ALLE DRIE RAPPORTEN BINNEN (scratchpad `C:\Users\RobHu\AppData\Local\Temp\claude\`): ALGEMEEN3-9_RONDE2_2026-12-01.md,
  GATEN_WL_PAL_2026-12-01.md, GATEN_MAGE_PRIEST_2026-12-01.md. Mage/Priest: geen foute zin, wel gaten (5-secondenregel,
  Conjure 2/cast +2/level, Polymorph-types, Inner Fire 20, PW:S geen pushback + geen rage-verlies, Fear Ward-uitleg …).
- LOOPT: tweede ronde Algemeen 3-9 + Riding (mh-research, zonder ronde 1), en gaten-check Warlock/Paladin en
  Mage/Priest (rapporten komen in de scratchpad, worden naar `C:\Users\RobHu\Tools\verhuizing\` gekopieerd).
- ✅ GEDAAN + gepusht (commit "Hunter beginner questions …"): F1 (Priest: Fear Ward-zin weg), F2 (Warlock: Ritual of
  Summoning herschreven), F3 (Portal Trainer), Hunter 1-9/11-15 in How to play (nieuwe sectie "Your pet", Cheetah,
  Tracking, Feign Death, Hunter's Mark-opties, 2 beginnersfouten, Improved Tracking), FWADV_HUN_4 (ammo slepen),
  FWIW_PETTRICKS_B (Beast Training-tab + Alliance-trainers). 7 talen (mh-writer), namen GEMETEN; niet gemeten en door
  de vertaler gekozen: "meeting stones", "dazed", Xao'tsu per taal, de/fr-NPC-namen (Wowhead gaf Engels). Hunter-punt
  10 (Find-categorieën) en de Growl-waarschuwing op Forever: open (zie boven).
- F4 ONDERZOCHT (mh-research, rapport `C:\Users\RobHu\Tools\verhuizing\F4_undead_charger_2026-12-01.md`): de Forsaken
  Charger-keten is compleet in Forever (12 quests 97174-97186, QuestV2 71139 GEMETEN; spelers + Blizzard-hotfix 25 nov
  "Justice and Retribution"). Beloning mount 3001 / spell 1296534 (teach 1296537 geeft ook Journeyman Riding 33391).
  Nieuwe NPC's: Zayus 5994, Nathanos 11878, evt. Alodan 246344. AFGELEID: inlevering 97182/97185 en gever 97183
  (in dungeons). ✅ F4 GEBOUWD (Bouwchat 01-12 (2), 1 dec): keten "charger" Horde/UD, strict, spell 1296534, 11
  stappen (97186 binnen 97182) in ForeverClassQuests.lua; nieuwe plekken Zayus 5994 (Wowhead, 35.5,87.4) en Nathanos
  11878 (Zygor 1423 22.23,63.52) + hun namen in 6 talen (Wowhead Forever, GEMETEN). Teksten = de bestaande Alliance-
  FCQ_OBJ_PA_*-sleutels; ptBR SATCHEL noemde "Lorde Grayson" → algemeen gemaakt. Oude header-opmerking bijgewerkt.
  fcq_check: 0 fouten, 348 sleutels compleet (GEMETEN). Testpunt in TESTLIJST (4 AFGELEIDE punten). Niet gedaan:
  Alodan 246344 als extra gever (zelfde quest-id, niet nodig). Releasepoort Paladin (controleronde) blijft gelden.
- RIJDEN OP 40 ONDERZOCHT (rapport `C:\Users\RobHu\Tools\verhuizing\RIDING40_2026-12-01.md`): Apprentice Riding 33388
  (teach 33389), Journeyman 33391; "Learning to Ride" = 9 quests, één per ras (97170, 97018, 97188, 97074, 97194, 97200,
  97203, 97204, 97205 Skyborne), trainer/verkoper per ras met NPC-id + Zygor-coördinaten in het rapport; eerste mount
  gratis, training ~100 g (90 bij Honored; serverfeit = "about"). ⚠️ CORRECTIE op Sparrings lijst: Blizzard 9 nov =
  alleen de Warlock-quest op 40 (Felsteed) geeft riding; 25 nov = level 60 voor beide classes. Voor de Paladin op 40
  GEEN Blizzard-regel, en spelers melden dat Alliance-paladins 33388 dan NIET kennen. Dus niet "nooit betalen" voor
  paladins; niet alleen op 33388 vertrouwen. ERR_NO_RIDING_SKILL zegt in Forever nog "level 10": niet hergebruiken.
- ✅ ALGEMEEN 1+2 GEBOUWD (Bouwchat 01-12 (2), 1 dec): rijden op 40. ForeverCitySpots.lua: 9 rij-trainers (kind
  "riding", Zygor-coördinaten, race-token) + ns.ForeverRidingTrainerOf. ForeverVendors.lua: Find-categorie "Riding
  Trainers" (svc riding, jouw ras gemarkeerd FCITY_RIDING_YOURS, alias /mh vendor ride). ForeverDoNow.lua: 30-39 tip
  "sparen", 40+ to-do met de zone van je eigen trainer (geen NPC-naam: data = Engels), Warlock-zin (Felsteed-quest,
  Blizzard 9 nov), Felsteed bekend maar geen riding = "summon hem één keer" (Blizzard-ontwikkelaarsnoot), Paladin =
  eerlijke "niet zeker"-zin. ACTS.riding = Find + pijl. Riding bekend = 33388 of 33391 (Knows). 9 sleutels in 7 talen
  (zelf vertaald, niet door een moedertaalspreker nagekeken); questnaam per taal en "Honored" GEMETEN (Wowhead /
  GlobalStrings 71139), esMX-overlay apart. Prijzen = "about" (niet door Blizzard gepost). Offline: syntax 12
  bestanden OK, 9 trainers per ras gevonden, %s-tellingen kloppen. NIET offline getest: de Do-this-now-regel zelf.
  ⚠️ Releasepoort: de Warlock/Paladin-zin is class-tekst.
- ALGEMEEN 3-9 ONDERZOCHT (1 ronde mh-research, rapport `C:\Users\RobHu\Tools\verhuizing\ALGEMEEN3-9_2026-12-01.md`),
  NOG NIET GEBOUWD. What is what-regel = twee onafhankelijke rondes eens → eerst een tweede ronde (andere helper, zonder
  het eerste rapport), dan bouwen. Kern: geen Dungeon Finder, listing-tool (toets I volgens beta-bron, naam oneens:
  Looking For Group / Group Finder); kleuren kloppen maar grijs-grens oneens (vast 5 of formule); rugzak 16 + 4 met
  Authenticator+SMS (Wowhead zegt 20 voor iedereen: conflict), Reagent Bag-vak bestaat; Mail/Plate MinLevel 40
  GEMETEN (prijs oneens); Cozy Sleeping Bag = GEEN tas maar XP-item 211527 (+1%/stack, max 3), de 12-vaks tas = Old
  Toolbox 221498, keten start bij objecten (79007/79008…); First Aid/Cooking NIET gratis (1 zilver), Minor Healing
  Potion zit in Forever onder First Aid (DB2). 4 dingen alleen in het spel te meten (staan in het rapport).
- Ook open: What is what "Riding" (feiten uit 1 ronde; tweede ronde nodig).
- VOLGENDE: rest van lijst 2-7 (Hunter-woorden meten, Warlock/Paladin/Mage/Priest-gaten …). Oud: Algemeen 1 (Do this now-regel op 40 + Find-categorie "Riding trainer"). Onderzoek loopt
  (mh-research, 1 dec middag): rapporten komen in `C:\Users\RobHu\Tools\verhuizing\F4_undead_charger_2026-12-01.md`
  en `...\RIDING40_2026-12-01.md` — eerst daar kijken, niet opnieuw laten zoeken.
- ✅ GEMETEN (Bouwchat 01-12 (2), 1 dec) de 4 woorden: "Dazed" = SpellName 15571 per taal (de Benommen, fr Hébétement,
  es/esMX Atontado: klopten; ptBR "tonto" → "Estonteado", ruRU "головокружение" → «Замедление»). "Meeting stone" =
  GlobalStrings ERR_MEETING_STONE_* (de/fr/pt/ru klopten; esES+esMX "piedras" → "rocas de encuentro"). Pet-trainers
  + Präriewolfalpha per taal (Wowhead Forever) en 9 plaatsnamen (AreaTable 71139): alles klopte behalve ruRU
  Xao'tsu → "Ксао'цу". Klaar voor de controleronde Hunter (releasepoort).
- F3 gedaan (Engels + vertaling in deze ronde): teleports/portals van de Portal Trainer van die stad (Wowhead Forever
  3567→Thuul 5958, 3561→Larimaine Purdue 2485, GEMETEN; class trainer niet = AFGELEID, testpunt). Code: LearnNow
  plakt FHOWTO_EARLY_PORTAL_FMT met de stadsnaam uit C_Map.GetAreaInfo (PORTAL_AREA). F4 (Undead Charger) nog open.
- Hunter-feiten GEMETEN (mh-research): Track Beasts lvl 1, één tracking tegelijk; Improved Tracking 24293 = +5%
  schade tegen het gevolgde type; Feign Death 6 min; Tame Beast 20 s/armor -100%/60% basismana/"lose the beast's
  attention"; Revive Pet 10 s/100%/15%; Dismiss −50 geluk. Pet trainers A: 2879 SW, 10090 IF, 10089 Darn, 258930
  Goldshire, 2878 Kharanos; H: 3688, 10086, 10088 Org. Portal trainers: 2485, 5958, 2489, 4165, 5957 (staat in TB),
  2492.
- Open meting: verbruikt Forever ammo? (testpunt).
- Lijst 7 (lokale addons, achteraan): (1) pijl naar pet-/demon-/portal-trainers: ForeverTrainer.lua r.1150
  `not node.kind` en ForeverTrainerSpots.lua r.8 slaan die soorten uit HandyNotes over; zonder HandyNotes een eigen
  lijst met npc-id's uit Zygor (portal: 2485, 2489, 4165, 5958, 2492, 5957; demon o.a. 6376, 12776, 5749; pet: zie
  rapport) — lost ook de Find-categorieën op. (2) Troll-warlock keten 20/30/40 (MHQ r.325-328 sluit uit; Spoken
  SP:1326 quest 1507 hele Horde, SP:4805 quest 98575): opnieuw meten, bij zekerheid uitsluiting weg. (3) Skyborne-druid
  Child of Nature (H 94911, A 94912) + Moonglade 94913/94914: bouwen in MHQ. (4) Rogue Lockpicking-oefenplekken + Thieves'
  Tools (Gerald Crawley 3090). (5) Alleen idee: voer-check pet, Claw/Dash-rangen door temmen, Warrior-pantserketen 20,
  Tiara of the Deep, Cloak of the Divine Storm, Polestar-ideeën (Restock-knop, kaart per keten).

## ▶▶▶ 1 dec (Bouwchat 01-12): Warlock-demonen uitgelegd (`/reload`; geen tag) — ⚠️ CLASS-TEKST: releasepoort

- Rob (via Sparring): *"moet ik die nu standaard gebruiken ? … moet ik ook meer leren nu voor de pets van een warlock ?"*
  Feiten: twee mh-research-rondes van Sparring (eens) + twee eigen meet-rondes (mh-research) voor de namen.
- How to play WARLOCK "Your demon": 3 nieuwe regels (welke demon; demon-spells = boeken/Grimoire bij de Demon Trainer,
  8 trainers met plaats; Voidwalker-boeken 16/18/20/24, Torment rank 2 meteen op 20). Drain Soul: shard-kans tijdens de
  schade, shards stapelen niet. Demonology "- 10:"/"- 20:": "book". "Wat druk je in": FHOWTO_EARLY_VWSOLO_FMT (Summon
  Voidwalker met de echte toets via LiveD, Summon Imp in een groep; client-namen 697/688).
- 7 vertalingen door mh-writer, namen GEMETEN: spells/items/plaatsen DB2 Forever 1.60.1.71139 (ook AreaTable.esMX
  bestaat, eerdere aanname "geen esMX" klopte niet voor deze build), NPC-namen + ondertitels Wowhead Forever. Let op:
  Forever deDE houdt "Undercity"/"Ironforge" Engels; frFR Firebolt = "Eclair de feu" zonder accent; ptBR ondertitel
  "Treinamento de Demônios" (Wowhead-patroon, de client zegt elders "Instrutor": NIET in een ptBR-client gezien).
  Dorpen Goldshire/Kharanos/Razor Hill/Brill: AFGELEID uit coördinaten naast de herbergier.
- 🔴 Releasepoort (Rob 30 nov): vóór de volgende release class_check schoon + een controleronde Warlock (1-60).
  Sparring 1 dec: die ronde NIET nu, maar één keer per class zodra de beginnersvragen-aanvullingen (8 helpers, lijst
  per class volgt van Sparring) erin zitten.
- ✅ esMX-plaatsnamen nagelopen (Sparring, vaste ja): AreaTable esES vs esMX 71139 = 122 verschillen (GEMETEN, cache
  gamedata). Gezocht in ForeverClassQuests_esES/esMX, ForeverHowToPlay_esES/esMX en esMX.lua: 4 namen komen voor.
  Gerepareerd in de esMX-overlay: "La Muralla de Cringris" (was Cringrís) en FCQ_CHAIN_PA_KEEP "Fuerte de Bandarion"
  (nieuwe esMX-regel). Al goed: Isla Zephras (3 regels in de overlay), "La Marra" voor The Maul; Dire Maul = "La Masacre"
  in esES én esMX (2557/2577), dus de dungeonregels kloppen. Niet doorzocht: Forever-esES-teksten buiten die 5 bestanden.

## ▶▶▶ 1 dec (Bouwchat 01-12): /mh macros zonder "Ctrl = maken" bij Healthstone/Soulstone (`/reload`; geen tag)

- Rob testte A+C: *"ja werkt :)"* (afgevinkt). B-testpunt (drankje bijvullen) nog open.
- Sparring (vaste ja): de Handy-macros-rij Healthstone zonder Ctrl-regel, en Soulstone/Mana Gem nalopen.
  GEMETEN: ItemSparse wowf 1.60.1.71139 MaxCount = 1 voor 5512/5509/9421 (Healthstone), 5232/16896 (Soulstone),
  5514/8008 (Mana Gem). Dus "Ctrl = nog een steen maken" kon nooit iets doen → weg bij Healthstone en Soulstone
  (ForeverMacros.lua + FMAC_C_WARLOCK_* in 7 talen). Mana Gem NIET veranderd: daar is Ctrl = Evocation, een andere
  spell; dezelfde Ctrl-valkuil als alle "Ctrl throughout"-rijen (r.482, /mh macros keys waarschuwt).

## ▶▶▶ 1 dec (Bouwchat 01-12): healthstone A+B+C (`/reload`; geen tag)

- Meting eerst (GEMETEN in Robs SV en macros-cache): Ima Warlocky heeft MH's 12x4-blok (account-stijl 12x4, export
  layout=12x4). Healthstone = Ctrl-C (vast item-vak), Shift-T hoort bij het oude blok. Er was geen "MH+ Healthstone":
  die maakt alleen de Make-knop in /mh macros. 15 macro's, 3 vrij.
- Rob (via Sparring): *"A, B, and C."*
  - A: `ForeverBlock_Warlock.lua` STONE_CMD op keys["SHIFT-T"] en keys12["CTRL-C"] (cmd.textFn: steen in tas =
    `/use item:<id>` uit FOREVER_CONSUMABLES.hs, anders `/cast <Create Healthstone>`). BEWUST zonder `[mod:ctrl]`: op
    Ctrl-C is Ctrl altijd ingedrukt. `ForeverBlock.lua`: BodyRaw kent cmd.textFn; ForeverKeyBlockBuild slaat een
    `fallbackFixed`-key over als alle macroplekken vol zijn (dan het item; trace in /mh block why);
    `ns.ForeverRefreshDynamicMacros`.
  - B: `KeyBlock.lua` watcher ook op BAG_UPDATE_DELAYED (pcall), zelfde 2 s-wachten, CheckNew wacht op einde gevecht,
    herschrijft eerst de tas-macro's. MissingRows: een item op een vast vak telt als vrij als daar nu een macro hoort
    (anders kwam de macro op een andere toets). Geldt ook in Midnight voor vaste vakken.
  - C: `ForeverHowToPlay.lua` StoneLines (+ `ns.LiveKeyForAction` in LiveKeys.lua): healthstone- en drankregel met de
    echte toets; namen = client-namen op runtime (GetItemNameByID / GetSpellName). 4 sleutels FHOWTO_EARLY_ITEM*/HSMAKE*
    in 7 talen (de/fr/es/pt/ru zelf vertaald).
- ⚠️ Gevonden, NIET gerepareerd: de Handy-macros-rij "Healthstone" (ForeverMacros.lua WarlockHealthstoneTpl) heeft
  `[mod:ctrl] = maken`; sleept iemand die naar een Ctrl-toets, dan maakt hij altijd en gebruikt nooit. Gemeld aan Sparring.
- Offline: stone_test 15/15 (A-tekst, C-regels). B en het plaatsen zelf NIET offline getest.

## ▶▶▶ 1 dec (Bouwchat 01-12): Robs uitslag na de herstart

- Rob (via Sparring): *"de eerste 3 zijn goed , de 4e geeft netjes aan dat ik hier te weinig heb gevonden (ik ben in
  orgrimmar op dit moment) en test dat zo in durator weer"*. Afgevinkt in TESTLIJST: keuzekaartje, ronde stipjes,
  skill-balk (Herbalism). Rondje: alleen de "te weinig"-melding gezien; het echte rondje in Durotar is OPEN.

## ▶▶▶ 1 dec (Bouwchat 01-12): eenmalige vraag verzamelplekken aan/uit (`/reload` genoeg ná de herstart hieronder; geen tag)

- Rob (via Sparring, letterlijk in IDEEEN.md): bij het aannemen van het beroep één keer de keuze aan/uit, met uitleg.
- Kaartje `gatherspots` in `NewChoices.lua` (kop = FGATHER_SW, tekst NEWC_GATHER_BODY met %s = FOV_SUB_QUIET),
  per ACCOUNT (de schakelaar `ns.db.foreverGatherOn` is per account). avail = `ns.ForeverGatherHasProfession()`.
  Bestaande spelers met het beroep: bij de volgende login (gewone login-ronde). Leren tijdens het spelen:
  `ForeverGatherSpots.lua` kijkt bij SKILL_LINES_CHANGED of je van geen naar wel een verzamelberoep gaat en roept dan
  `ns.NewChoicesCheckNow` (nieuw; zelfde wachtregels als bij login). GEMETEN in de code: met de schakelaar uit wordt er
  niets onthouden (LOOT_OPENED-pad), dus de uitleg zegt dat.
- AFGELEID: de venstertitel kan dan "New in this version" zijn (OpenMode: account-kaartje + eerder venster gezien).
  Sparring: "prima".
- Beroepsnamen in de uitleg GEMETEN (SkillLine 182/186, DB2 wowf 1.60.1.71139): de Kräuterkunde/Bergbau, fr
  Herboristerie/Minage, esES Botánica/Minería, esMX Herboristería/Minería (eigen regel in ForeverClassQuests_esMX),
  ptBR Herborismo/Mineração, ru Травничество/Горное дело.
- Offline: 27/27 (nieuw: geen beroep → geen vraag; Mining geleerd → 1×; skillpunt erna → niet opnieuw). Het venster
  zelf is NIET offline getest.

## ▶▶▶ 1 dec (Bouwchat 01-12): verzamelrondje + meegestuurde plekken (HERSTART: nieuw bestand; geen tag)

- Rob via Sparring (letterlijk in IDEEEN.md): routeplanner voor Mining/Herbalism met een knop, en zijn plekken bij een
  update meesturen, "niet in plaats van".
- Rondje: `ForeverGatherSpots.lua` (Candidates/Pick/Advance/RouteTick), pijl-owner `gather` (groen, NativeArrow
  OWNER_STYLE; NIET in de loslaat-bij-aankomst-lijst: het rondje gaat zelf door). Dichtstbijzijnde niet-bezochte plek
  op de huidige kaart; skillfilter via `FOREVER_NODE_SKILL` (onbekende node = mag); 15 yd = door, pluk binnen 40 yd =
  door; bezocht telt 600 s; alles bezocht → langst geleden. Neemt een andere route de pijl, dan stopt het rondje stil
  en laat die pijl met rust. Knop `f.loop` in `/mh skillup` (plek van de route-knop). `/mh gather route herb|ore`, `stop`.
- Meesturen: `Modules/ForeverGatherSeed.lua` (beide toc's, vóór GatherSpots; nu LEEG), `tools/build_gather_seed.py`
  (proefrun GEMETEN: Robs SV 3 spots op 1411). `SpotsOn(map)` telt seed op bij eigen plekken (dubbel binnen 1,2% = één
  plek), schrijft nooit in `ns.db`. `clear` wist alleen eigen plekken. Stap in RELEASE_CHECKLIST §1.
- Teksten: 8 sleutels FGATHER_ROUTE_* in enUS, nlNL, de/fr/es/pt/ru (ForeverClassQuests_*); de/fr/es/pt/ru zijn door
  ons vertaald, niet nagekeken door een moedertaalspreker. itIT valt terug op Engels (zoals FGATHER_SW).
- Offline: gather_test 9/9, gather_map_test 24/24 GEMETEN. De knop en de pijl in het spel: NIET getest.

## ▶▶▶ 1 dec (Bouwchat 01-12): ronde stipjes + skill-balk bij de verzamelberoepen (`/reload`; geen tag)

- Rob: a7280c8 werkt met én zonder OpenMap (screenshots via Sparring). De laag-reparatie was dus de oplossing
  (AFGELEID welke van de twee; beide staan erin).
- Rond (Rob: *"kunnen we van die vierkantjes rondjes maken?"*): elk stipje = klein frame met een donkere rand + gekleurde
  vulling, beide met het ronde masker `TempPortraitAlphaMask` (al in gebruik in ForeverStyle.lua op Forever); geen eigen
  plaatje. Kaart: maat max(8, canvasbreedte/110); minimap: 8.
- Balk (Rob: *"En ja, wat betreft de balken voor herbalism, mining, skinning en fishing."*): `GatherText` geeft nu ook
  de "nu"-regel en de skill; `Fill` toont dezelfde balk (50/125/200) en gebruikt de bestaande route-sleutels
  (FSROUTE_NOW_RANK/BOOK, FSROUTE_NEXT_RANK(_NOW)/BOOK, FSROUTE_RANK_WHAT). Rangen per 75 (cap + 75), Fishing
  Expert/Artisan = boek/quest-regel. Geen nieuwe tekstsleutels.
- Offline: 9/9 + 11/11 (nieuw: rond stipje = 2 texturen + 2 maskers). De balk is NIET offline getest.

## ▶▶▶ 1 dec (Bouwchat 01-12): FOUT geen stipje op Blizzards wereldkaart — reparatie + diagnose (`/reload`; geen tag)

Rob: minimap-stipjes ✅; op de grote kaart geen stipje, ook met OpenMap uit. Oorzaak NIET gemeten; twee kandidaten in
de code: (1) onze laag op canvas-level +20 onder Blizzards eigen kaartlagen (AFGELEID), (2) `shownMap` werd gezet
vóór de maatcontrole, dus een canvas zonder maat werd nooit opnieuw getekend. Beide gerepareerd: laag = hoogste frame
op het canvas +10 (gemeten bij elk tekenen, max 9000); zonder maat → `shownMap = nil` → OnUpdate probeert opnieuw.
`/mh gather` toont nu canvasmaat, canvas-level, hoogste frame, onze laag, en de positie van het eerste stipje.
Offline 9/9 + 10/10. Rob: stappen in TESTLIJST ("Wereldkaart, ronde 3").

## ▶▶▶ 1 dec (Bouwchat 01-12): verzamelplekken ook op OpenMap en de minimap (`/reload`; geen tag)

Rob: onthouden werkt (screenshot: node 1619 op 1411). Stipje niet gezien: *"Ik gebruik OpenMap … ook op de minimap
zetten. Allebei"*. `ForeverGatherSpots.lua`:
- OpenMap: alleen hun publieke `OpenMapAPI` aanroepen (MIT, niets gekopieerd). Gestitcht → elke opgeslagen plek via
  `WorldFromMap(kaart,x,y)` → `MapFromWorld(WorldMapFrame:GetMapID(),u,v)` op het canvas; laag boven `ArtTopLevel()`;
  hertekenen op `OpenMap_ViewChanged`/`StitchedChanged`. AFGELEID: de "host"-kaart = WorldMapFrame:GetMapID() (API.lua
  zegt dat de kaart eronder het beeld volgt). `CanvasFromWorldPos` bewust niet: yards in een volgorde waar OpenMap zelf
  beide probeert (Dungeons.lua r.2300).
- Minimap: plekken van je huidige kaart binnen de cirkel; yards uit `GetWorldPosFromMapPos` (afstand, dus volgorde maakt
  niet uit); minimapdiameter per zoom = klassieke waarden (AFGELEID, niet in Forever gemeten); rotateMinimap +
  GetPlayerFacing; 5× per seconde, alleen als de schakelaar aan staat.
- `/mh gather` zegt op welke kaart MH tekent (Blizzard/OpenMap) en waarom, en de minimap-stand.
- Offline: gather_test 9/9 + gather_map_test 10/10 (kaart, OpenMap, OpenMap geladen maar uit → Blizzard, minimap
  noord-boven en draaiend, buiten bereik, uit).
- Rob: *"Niet iedereen heeft open map natuurlijk, dus het moet ook op de andere manier wel kunnen blijven werken."* →
  OpenMap is een extra, nooit een vereiste: zonder OpenMap of met `IsStitched() = false` tekent MH op Blizzards kaart.

## ▶▶▶ 1 dec (Bouwchat 01-12): verzamelplekken op de kaart GEBOUWD (HERSTART; geen tag)

Rob via Sparring: *"ja bouwen maar"*. `Modules/ForeverGatherSpots.lua` (Camelot-toc na ForeverNodeSkillData):
UNIT_SPELLCAST_SUCCEEDED (Herbalism 2366/2368/3570/11993, Mining 2575/2576/3564/10248; DB2 wowf GEMETEN) + binnen 5 s
LOOT_OPENED → GetLootSourceInfo(1) GameObject-GUID veld 6 = node-id + spelerpositie → `ns.db.foreverGather.maps[map]`
= "kind:node:x:y:n" (x/y in 1/1000). Samenvoegen binnen 1,2%, max 400 per kaart. Stipjes = eigen textures op
`WorldMapFrame:GetCanvas()` (geen Blizzard-pinpools), alleen eigen beroepen, niet als GatherMate2 geladen is.
Schakelaar `FGATHER_SW` in Quiet helpers (standaard uit), `/mh gather [on|off|clear]`. Offline 9/9 (scratch
`gather_test.lua`). NIET getest: het tekenen op de kaart, en een ader (AFGELEID dezelfde weg). TESTLIJST 1 dec.
🔴 Rob, 1 dec (via Sparring): *"We gaan alleen zelf verzamelen :)"* — geen externe node-data in MH, nu en later
(IDEEEN.md "Forever beroepen (3)": waarom geen bron schoon is).

## ▶▶▶ 1 dec (Bouwchat 01-12): node-meting kruid gedaan (idee beroepen (3)); niets gebouwd

- Rob (via Sparring): `CAST 2366 Herbalism`, `LOOT true false GameObject-…-1617-… 1`, `[Silverleaf]`. GetLootSourceInfo
  werkt in Forever; node-id 1617 = Silverleaf (`ForeverNodeSkillData.lua`). Ader en vissen nog niet. In IDEEEN.md bij
  "Forever beroepen (3)" en in de TESTLIJST (met de twee /run-regels uit het archief, r.196-197). Keuze bij Rob.

## ▶▶▶ 1 dec (Bouwchat 01-12): Forever-uitslag Rob + skill per plant/erts (`/reload`; geen tag)

- Rob in Forever (via Sparring): Demon Skin a-1 *"1 staat goed"*; changelog alleen 5.14.0 + "Oudere versies" (screenshot);
  Skill up Herbalism zichtbaar en *"en hij update dynamisch :)"*. "Your quests here" nog niet te testen (geen quest).
- FOUT (Sparring zag het op de screenshot; GEMETEN in `ForeverNodeSkillData.lua`): "Met je skill 34: pluk … Mageroyal"
  terwijl Mageroyal 50 vraagt (Bruiseweed 100, Silver 75, Gold 155, Truesilver 230). Reparatie: `ITEM_NEED` in
  `ForeverSkillup.lua`; een item boven je skill krijgt "(from N)" (`FSKILL_GATHER_FROM_FMT`, 7 talen). Skinning en
  Fishing hadden dit niet (skinregel per skill; elke visband begint boven de minimumskill van de zone).

## ▶▶▶ 1 dec (Bouwchat 01-12): PTR-uitslag + Polestar-idee 4 stap 1 "Your quests here" (`/reload`; geen tag)

- PTR (Rob via Sparring: punten 2, 3, 4, 6a gezien). Punt 5 en 6b GEMETEN in de code, niet kapot: het campagneblok staat
  onderaan "This Week" in "Also handy" (standaard dicht, Robs keuze 21 okt); Vyranoth staat onder "Collected" als ✓
  zonder uitleg als je hem al hebt (AFGELEID dat Rob hem heeft). Mijn PTR-testlijst wees de verkeerde plek aan.
- Polestar-idee 4 (Rob: *"4 en 1+2 ja"*; alleen het idee, Polestar = GPLv3): `ns.ForeverDungeonQuestsInLog(map)` in
  `ForeverDungeonQuests.lua` + blok "Your quests here" bovenaan de bazengids (`ForeverDungeonGuide.lua`), met de
  doelregels van `C_QuestLog.GetQuestObjectives`; ververst op QUEST_LOG_UPDATE (0,5 s). Niet in het spel getest.
  Stap 2 (baas → quest-item) wacht op data (mh-research loopt) en op Robs `/run` ENCOUNTER_START/END-meting (TESTLIJST).
- Idee 1+2 GEBOUWD (later dezelfde dag): `ForeverSkillup.lua` `GATHER` + `GatherText`: per verzamelberoep een regel
  voor je skill-band (wat, welke zone, vanaf welk level) + de volgende band + knop "The way to <zone>". Bronnen en
  licenties: scratchpad `polestar_research.md` (mh-research 1 dec). Forever Nodes/GatherLite NIET gebruikt (GatherLite:
  GPL-3.0-melding sinds 8.2.0). "from level" = Zygor-levelgids-bracket (AFGELEID). Open: Forever-nieuwe nodes (Heavy
  Thorium, Marefoil, Demonsage, Death Lotus) zonder id; welk leer per band niet gemeten.
- ✅ Polestar `recorded.json` in `ForeverReagentSourceData.lua` r.14-20: GEMETEN bij de bron (GitHub fitzforge/polestar
  op commit 7ea56b6, THIRD_PARTY.md: "our own recordings", CC BY 4.0; LICENSE r.13: "Third-party components and data
  keep their own licences") en in Robs geïnstalleerde Polestar_Codex/LICENSE-DATA.txt ("Polestar's own recordings: CC
  BY 4.0"). MH's vermelding heeft titel, makers, bron-URL, licentie + link, wat veranderd is en "do not endorse". Mag
  blijven; niets aangepast (Sparring 01-12).
- Quest 3527 (Mosh'aru) alleen nog onder ZF: `QUEST_ONLY_IN` in `tools/build_dungeon_quests.py`, data opnieuw
  gegenereerd (precies 2 regels weg, GEMETEN met git diff --stat).
- TESTLIJST: PTR-punten Folio-intro, runen, Codex, campagne en Vyranoth afgevinkt; nulmeting 99509/99647 = false.
  Daarna ook PTR 1 (geen fout), 7 (Talebound bij Venomstones) en 8 (Aqir weg) afgevinkt (Rob: "geen fout meldingen",
  "7 en 8 ja"). Meetpunten A, B (na stap 6) en C: morgen 2 dec na het EU-onderhoud op de echte server.
- Stap 2 dungeons: inventaris klaar (56 quests met een baas-item, scratchpad `polestar_research.md` taak 3), nog niet
  gebouwd: wacht op Robs ENCOUNTER-meting. Data-noot: quest 3527 staat onder LBRS, ST én ZF (tabletten 1-2 = ZF).
- IDEEEN.md: beide ideeën met Robs woorden.

## ▶▶▶ 1 dec (Bouwchat 01-12): Demon Skin "D" (FOUT, Rob) + changelog alleen nieuw (`/reload`; geen tag)

- **Demon Skin "D"** (Rob, Warlock 9: *"de knop D is een movement key dus kan nooit demon skin zijn, hij staat op alt 1
  !!"*). Oorzaak GEMETEN in de code: `code = "D"` is in `ForeverHowToPlay.lua` het teken voor "blok D, geen vaste
  toets"; het paneel drukte dat af als toets (`ShortKey(k.code)`). Elke "D"-entry (blok-D-spells, KEEP_ALWAYS: armors /
  aspects / auras, Righteous Fury, Aspect of the Monkey) gaat nu door `LiveD`: de echte toets van de speler via
  `ns.LiveKeyForSpell` (label "Alt-1", icoon "a-1"), anders geen letter. Cache ververst op ACTIONBAR_SLOT_CHANGED /
  UPDATE_BINDINGS. Niet in het spel getest. Waarom Demon Skin niet uit het blok (Shift-Z) kwam: AFGELEID, Rob gebruikt
  (nog) zijn eigen indeling; niet gemeten.
- **Changelog** (Rob: *"Changelog, jouw advies"* → B): `Changelog.lua` toont alleen versies nieuwer dan
  `db.changelog.lastShownVersion` (anders `lastSeenVersion`; onbekend = alleen de nieuwste), knop "Older versions" /
  "Only what is new". Offline test 8/8 (scratch `cl_test.lua`). Midnight én Forever (zelfde bestand in beide TOC's).
- Frans: 3 runenamen met `’` zoals de client.
- Ochtendronde-regel (gids-addons: "wat kunnen wij leren?" + elke versie melden): NIET in `OCHTENDRONDE.md` gezet;
  CLAUDE.md zegt recepten alleen op Robs eigen woorden in deze chat. Gevraagd aan Sparring.

## ▶▶▶ 1 dec (Bouwchat 01-12): PTR-kopie, testlijst afgevinkt, Venomstones-regel, Folio-runenamen per taal (`/reload`; geen tag)

Na Sparring 01-12 (push = ja; Rob "1 ja" voor de Venomstones-regel; runenamen = vaste ja, bevestigde fout tegen 20 okt).
- e18955d gepusht en `copy_to_ptr.bat` gedraaid (GEMETEN: nieuwe code staat in `_ptr_`). PTR-testlijst naar Sparring.
- TESTLIJST: Venomstones-lijstje (28 nov), één venster/Back-Home (27 nov) en "Move MH elements" (26 nov) afgevinkt met
  Robs woorden; het kaart-deelpunt van 27 nov vervallen (Rob: "4 afgehandeld").
- `CODEX_VENOMSTONE_BODY` (9 talen): de crest-cap-regel is geen bolletje in "Where they drop" meer maar een eigen regel
  eronder (scratch `venom_move.py`, proefrun eerst).
- Oude Folio-runenamen: mijn restpunt was FOUT. De 13 namen stonden al goed in it/de/fr/es/pt via `fill()` in
  `Translations2026.lua` (GEMETEN: gelijk aan DB2 SpellName 12.1.7.71138; lint [3] vond het toen ik ze dubbel zette, dus
  teruggedraaid). Echt gerepareerd: de rij-titel `OMNIUM_ROW_LING` (stond "Rune of Lingering (…)" in 5 talen) en
  esMX-overrides voor alle 15 runenamen (esMX-client spelt anders dan esES). ru had alles al; nl/en blijven Engels.
  Open (klein): fr-fill gebruikt `'` waar de client `’` toont; beschrijvingen noemen soms "Lingering"/"Core Rune".
- Polestar (Forever) 0.4.3.1 → 0.4.4.1: `addon_updates` zag hem vanochtend WEL (+21 modules, plus nieuw
  Polestar_FreeMode); ik liet hem weg uit mijn samenvatting aan Sparring. Fout van mij, niet van het script.

## ▶▶▶ 1 dec (Bouwchat 01-12): patchdag 12.1.7 (VS) — Folio, Codex, campagne (`/reload`; geen tag; zichtbaar pas op 12.1.7)

Opdracht: Sparring 01-12 (vaste ja van Rob 30 nov voor bevestigde fouten; geen tag). Alles GEMETEN in live build
12.1.7.71138 (wago DB2) en Wowhead-tooltips van 1 dec.
- **Folio:** `OMNIUM_INTRO` zei op 12.1.7 nog "Five rows … All five". Nu `OMNIUM_INTRO_1217` (8 talen). Twee nieuwe rijen
  (`rows1217` in `OmniumFolioData.lua`): Rune of Empowerment 1324888 (TraitNode 113632, naast de stat-rij) en Rune of
  Critical Mass 1324904 (node 113576, nieuwe rij onder de capstone, die schoof naar y 3900). Beide zonder keuze. Welke van
  stap 6/7 welke rune opent is NIET gemeten → label "Step 6 or 7", en na stap 6 "one of these two is open now".
- **Codex** `CODEX_FOLIO_BODY_1217` (9 talen): stap 6 heet live "Archival Logic" (was "Core Logic"); stap 7 heeft 2 routes
  (Traveling Raven óf 40 Imprinted Tales, item 288441); bijhalen alleen voor stap 1-5 beweerd.
- **Campagne:** QuestLine 6210 = "The Coreway Advance", 14 quests (95287 … 95307). "Return to Dornogal" = Blizzards
  verhaalnaam in de notes, dezelfde campagne (AFGELEID: geen aparte questline met die naam, positieve controle "Coreway"
  wel raak). Nieuw blok `COREWAY` in `CampaignLeadIn.lua` met `needs1217` (EU = morgen). Geen startcoördinaten, gate of
  beloning: niet gemeten.
- Namen per taal GEMETEN (QuestLine/SpellName/AreaTable). Questtitels niet te meten (Wowhead heeft nog geen vertaling) →
  Engels. Vertalingen door mh-writer, niet door een moedertaalspreker nagekeken.
- Ook: `event_snapshot --write` (ptr 71087 → 71138); handoff gesplitst bij "28 nov ochtend" (1965 → 1210 regels).
- **Open:** TESTLIJST "1 dec" (welke rune na stap 6, 99509 of 99647 voor de Mote, startplek campagne). Oude Folio-packs
  houden Engelse rune-namen (oude regel); de nieuwe twee volgen de 20-okt-regel. Gelijktrekken = apart klusje.

## ▶▶▶ 30 nov (Bouwchat 30-11): RELEASE 5.14.0 (Rob via Sparring 30-11: *"Go"*)

Beide .toc 5.14.0, Changelog.lua + CHANGELOG_5140_1.._6 (enUS), `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.14.0.md`
(byte-gelijk, uit het concept in `C:\Users\RobHu\Tools\verhuizing\release-concept-30-11.md` zonder HTML-kop), CHANGELOG.md,
SITE_SEIN. Geen nieuwe bestanden → `/reload`. ✅ Getagd bfc36c0, run 46519829073 groen; ✅ STAAT OP CURSEFORGE (GEMETEN
CF-API 30 nov): 9938917 (12.x) en 9938943 (-forever, 1.60.1), Release; ook Wago + GitHub ("Success!" in de log).
SITE_SEIN op "staat op CurseForge". CF-description: Rob heeft hem geplakt (via Sparring 30-11).
**Volgende sessie, open (na de release):** N6 (12x4 + Frenzied Regeneration + mouseover), T3 (Paladin Voice of Truth
13/12), lint-check per taal op macrolengte, Engelse twijfels (Ice Lance-rang in Frost "50", Frost-richting-zin zonder
Swap keys, Improved Channeling 5 punten), pt "jardas", Rob: Oath of Light 1 uur/5 min, wand Ctrl-3 vanaf 40 (keuze),
Demo-40 IsPlayerSpell (LATER), en de TESTLIJST-punten van 30 nov.

## ▶▶▶ 30 nov (Bouwchat 30-11): Moonglade-fout (Rob) — geen teleport naar de kaart waar je al staat (`/reload`; geen tag)

Rob (via Sparring): *"Wanneer ik in Moonglade sta en ik wil naar mijn trainer toe gaan, dan zegt hij cast teleport naar
Moonglade, terwijl ik er al ben."* Oorzaak GEMETEN in de code: `ForeverTravel.lua` Plan voegde elke teleport als start
toe; Teleport: Moonglade (geen cooldown, ~0,5 min) won van lopen binnen Moonglade (~2 min). Loganaar staat wél in
`ForeverTrainerSpots.lua` en wás het doel. Fix: een teleport die landt op de kaart waar je staat wordt overgeslagen
(algemeen: Moonglade, Mage-steden, Hearthstone), reden in `tpWhy` ("you are already on its landing map", `/mh travel`).
Ook de class-quest-tip "FCQ_MOONGLADE_TIP" niet meer als je in Moonglade staat. Offline test (`moonglade_test.lua`,
scratchpad): fix = lopen, vanuit Thunder Bluff nog wel de teleport; tegenproef op HEAD gaf precies Robs fout. Zat al in
5.13.0 (GEMETEN: `pcall(Teleports)` in aa08df3) → release-tekst onder Fixed.

## ▶▶▶ 30 nov (Bouwchat 30-11): Mage-controleronde gebouwd + releasecheck (code + teksten, Fable) verwerkt + Cat → Shred (`/reload`; geen tag)

**Mage** (Sparring: vaste ja, B's set D): `ORDER_EXTRA.MAGE` Counterspell, Evocation, PoM+AP (`pair`, STRONG2), Combustion,
Ice Block+Blink alleen Frost (`pair`, TROUBLE2), `wandKey`, Ice Lance vervangt Fire Blast (tooltip `ICELANCE_TIP`), Cone of
Cold-tooltip; KEEP_ALWAYS armor / Arcane Intellect / Ice Barrier; DEFAULT_BAND Frost; Arcane AoE vanaf 4 zonder
Flamestrike, Fire Blast Wave `drop1`; Shift-X `[group]`-paar Arcane Brilliance (N1); Fire `dirKeys[2]` (T7); `low` uit
Next (F9); HasWand-terugval (N2); teleports/portals met rune en niet in het geld (N7); teksten F10, N3-N6, N8, N9, T3.
T13/T14 (wand op Ctrl-3 vanaf 40) ZO GELATEN: keuze voor Rob, door Sparring genoteerd. Dump (B's eigen, 1885 schermen):
0 fouten, max 5 regels, 0 dubbele labels.
**Releasecheck code** (`C:\Users\RobHu\Tools\verhuizing\releasecheck-code-30-11.md`): A1 Druid C gaf na één keer Cat/Bear
nooit meer Healing Touch in een gevecht voor Resto/Balance → `ForeverHealBackForm` alleen bij een rol met vorm; A2
class-quest-pijl/chat sprong bij gebied-stappen → `StepId` met `p.static`; A3 C-macro te lang met mouseover → heal-vormen
in één `[bonusbar:1/2/3]`; A4 Paladin Resistance Auras naar `listed` (Greater Blessings passen weer op D, AFGELEID 12/12);
B1 paneel noemt de vorm waar C heen gaat; B2 "Show the way" op paneel/overzicht volgt de keten; B4 Survival-tekst "met
Swap keys aan"; C1 elke macro ≤ 255 BYTES: eerst zonder mouseover, dan zonder castsequence, met één chatregel
(`FBLOCK_MACRO_SHORT_*`). Open: B3 (paneel volgt vorm niet in gevecht), B5 "Ctrl 1"/"Ctrl-1", B6, B7 (spellbook-opname
altijd aan), een lint/class_check-controle per taal op macrolengte (Sparring vroeg erom; nog niet gebouwd).
**Releasecheck teksten** (`...\releasecheck-teksten-30-11.md`): bewezen fouten (esMX Shaman-macro's, RAGEHEALTH de/nl,
Prowl fr/es/pt/ru, ECLIPSE-lidwoord, ru AUTO, nl yards, Judgement-zin in 6 talen) door mh-writer verwerkt. Open: Oath
of Light 1 uur (Wowhead) of 5 min (DB2) → TESTLIJST.
**Cat → Shred** (IDEEEN): `CheckReqLearned` meldt één keer in chat welke trainer-spells een nieuw geleerde spell opent.
**Releasecheck ronde 2** (`...\releasecheck2-code-30-11.md`, `...\releasecheck2-teksten-30-11.md`, Fable): geen Lua-fout.
Gerepareerd: N1 Cat→Shred-regel ook bij level-up (nu alleen bij een req-spell die je NET leerde: `AllReq`), N2 "Show the
way" volgt ook een andere keten (`follow.chain`), N3 heal-regel: rij-vorm voor "leaves", terug-vorm voor "back", N4/N5
macro-te-lang-regel per soort en alleen bij echt schrijven (`SayShortened` in ForeverEnsureMacro); tekst: ru Ignite
(Воспламенение, GEMETEN), esMX Poder de fuego, fr Morsure du froid (elle), es "salgan", de "Das Makro", fr mouseover,
Hunter regel 831 "Swap keys on" (8 talen). Open: N6 (12x4 + Frenzied Regeneration + mouseover: mouseover valt weg, keuze),
T3 Paladin met Voice of Truth 13 voor 12 plekken, Engelse twijfels (Ice Lance in de Frost "50"-regel, Frost-richting-zin
zonder "Swap keys", Improved Channeling pas met 5 punten), pt "jardas". De lint gaf één keer 2 FOUT met Warrior-macro's in
een Druid-scherm terwijl de stop-hook van de sparring-chat tegelijk lintte; los en opnieuw: 0 FOUT (AFGELEID: gelijktijdig).

## ▶▶▶ 30 nov (Bouwchat 30-11): Warlock-controleronde gebouwd (A 12 FOUT/12 TWIJFEL, B 24 bevestigd + N1-N7) + Rogue-toetsvolgorde (`/reload`; geen tag)

Vaste ja (Sparring, K1-K14 "prima"). B's geteste variant B letterlijk toegepast (`warlockBuild_apply.py`, 14 ankers
elk precies goed). `ForeverHowToPlay.lua`: ORDER_EXTRA.WARLOCK situ Fear (Aff), Shadowburn (Destro), Demonic Sacrifice
(Demo, needs 425464), Soul Fire (Demo, needs 440870), Drain Soul (`SHARD_FMT`, C6-veilig), Shadow Bolt → "Shadow Trance
lit up?" vanaf Nightfall (`skipNeeds`), Health Funnel alleen met demon (`needs` als lijst), `blockD` (Conflagrate met
tooltip in client-namen `CONFLAG_TIP_FMT`/`tipNames`, Incinerate vervangt Shadow Bolt, Wrack, Searing Pain met Demonic
Brand) als "(block D)"; Soul Link in KEEP_ON; KEEP_ALWAYS Demon Armor/Skin; "Demon in first"-regel; QUEST_WANT Imp/
Voidwalker + poort onder 10; Hellfire uit de AoE-rijen; DEFAULT_BAND Affliction. Life Tap-label aangepast (bestaande
sleutel). Tekst: from-N (F12), Affliction-zin Demonic Sacrifice (K14). 8 talen (mh-writer). Open: T12 (12x4 "takes over
this key" bij blok D, algemene tekstomzetting) niet gedaan. Passieve talenten via IsPlayerSpell NIET gemeten (Robs
Warlocks zijn 8 en 1) → LATER in TESTLIJST; zonder true zwijgen die regels.
Dump (B's eigen dump op de gebouwde code, 1920 schermen): 0 fouten, cijfers = B's variant, 0 C6; andere klassen 0 verschil.
**Rogue "Swap keys" (B N7):** `ForeverBlock.lua` KeyNames liep met `pairs` over de velden (stealth/base) → "**1** becomes
Garrote" las soms "**3**". Velden nu gesorteerd; KeyMap houdt een toets op zijn plek als een van zijn spells daar nog
staat, en loopt `keys12` gesorteerd af. Alle 8 klassen-dumps 0 verschil, 4 Rogue- en 4 Druid-runs gelijk (GEMETEN).
📣 Release-tekst: *Warlock: the panel no longer lists Fear, Hellfire and other situation spells as steps.*

## ▶▶▶ 30 nov (Bouwchat 30-11): Shaman-controleronde gebouwd (A 8 FOUT/12 TWIJFEL, B 19 bevestigd + N1-N9) + wand-regel (`/reload`; geen tag)

Vaste ja (Sparring) op B's adviezen. `ForeverHowToPlay.lua`: `TOTEM_ITEM` + `HasTotemItem` (5175-5178; K geeft geen
toets voor een totem zonder item, F2), `TotemNeeds` in Learn now/Next (N6), `QUEST_WANT.SHAMAN` (Stoneskin/Searing/
Healing Stream, poort ook onder 10, F1) + `want["chain:air"]` zolang 5178 ontbreekt (N8; `ForeverClassQuestList` geeft
nu `key` en `startAt`). AoE: Ele `drop1` Fire Nova/Chain Lightning (F3); Enh Lightning Bolt alleen met Maelstrom
Weapon 408498 (`ifKnown`, N2; id uit ForeverTalentNext, niet apart in DB2 gemeten). ORDER_EXTRA: `step` (Earth Shock blijft
Enh-stap, F5), `pair` (één regel twee iconen: Earthbind/Frost Shock band 1, Cure Poison/Cure Disease healer; F4/N3/N4),
Flame Shock = Enh-groepsregel (N1), LM/RotF "A strong enemy?" (T1), NS "Emergency?" (T2), LHW in heal (F6), Resto
solo-regel `soloKey` (T3). `ORDER_ALIAS` Lightning↔Water Shield (F8). `KEEP_ALWAYS` wapenbuff met `word`/`notBand`
(Windfury vanaf 30, anders Rockbiter; niet voor Ele/Resto, ook onder 10 via `band`; F7/N9), Rockbiter-noot "in a
group: Flametongue" (`KEEP_NOTE` met client-naam). Tooltips: Enh Lightning Bolt (T6), shock-cooldown op Flame Shock
(T8), Magma op Searing in de AoE-rij (T12). `DEFAULT_BAND.SHAMAN = 2` (T5). Resto-tekst alleen Call of the Elements (T4),
Ghost Wolf "casts faster" (T11), 6 macro's "(from level N)" (T10/N5). `ForeverTrainer.lua` TotemNote: starter + level uit
de class-quest-data, alle rassen/talen (N7). T7/T9: zo gelaten. 8 talen (mh-writer, eigen vertalingen).
Dump (B's eigen dump op de nieuwe code, 2040 schermen): 0 fouten, 0 dubbele labels, nooit twee shocks na elkaar.
**Wand-regel (Mage F4 via Sparring):** alleen met een wand in slot 18 (zelfde check als ForeverMacros AttackKind);
raakte ook de Priest. Niet in het spel gezien. 📣 Release-tekst: *Shaman: the panel now sends you to your totem quests.*

**Warlock:** ronde B klaar (`C:\Users\RobHu\Tools\verhuizing\controleronde-warlock-30-11-B.md`, 24 bevestigd, N1-N7).
Gebouwd, zie de sectie hierboven (ook de Rogue "Swap keys"-wisseling).

## ▶▶▶ 30 nov (Bouwchat 30-11): Train all weg van de Train-knop + tweede klik (`/reload`; geen tag)

Bron: Forever-vragenlijst 30 nov (Druid 20-39): "The location makes it easy to accidentally press it." Rob via
Sparring: *"kan je die nakijken en evt behandelen"* + vaste ja op het advies. `ForeverTrainAll.lua`: knop
`TOPLEFT` van het venster `BOTTOMLEFT` (+8, -4) i.p.v. 6 px onder ClassTrainerTrainButton; eerste klik zet `btn.armed`
(tekst `FTRAIN_ALL_CONFIRM_FMT`, 3 s), tweede klik leert. `ForeverRanks.lua`: onder onze knop nu links uitgelijnd.
8 talen (de/fr/es/pt in Translations2026, ru in ruRU.lua). Uitzetknop blijft. Niet in het spel gezien.
📣 Voor de release-tekst: *Train all is no longer right under the Train button and asks for a second click.*

## ▶▶▶ 30 nov (Bouwchat 30-11): Priest-controleronde gebouwd (A 14 FOUT/12 TWIJFEL, B 26 bevestigd + N1-N7) + Lacerate/Mana Tide (`/reload`; geen tag)

Vaste ja + Robs keuzes 1-7 "jouw advies" (Sparring; bij 1: "meet of vijf iconen passen, anders max 3"). GEMETEN in
de paneelcode: 280 px breed, icoon 28 + 4 → met 5 iconen ~118 px voor het label (te smal in de/fr, AFGELEID uit
tekenbreedte) → max 3 iconen (de eerste drie bekende uit `solo`). `ForeverHowToPlay.lua`: `ORDER_ALIAS.PRIEST` "big
heal" → C ("Heal$"), `KEEP_ALWAYS` (Fortitude, Inner Fire; anders blok D), Shadowform in `KEEP_ON`, heal-regel met
Greater Heal/Heal + Shadowform-variant (`HEAL_SFB_FMT`), `wandKey`, `solo`-regel voor healers (`SOLOB_FMT`), situ Fade
(`AGGRO_PRI_FMT`), Silence, Inner Focus, Power Infusion, Shadow Word: Death (band 3), Weakened Soul-tooltip,
`DEFAULT_BAND.PRIEST = 3`, `QUEST_WANT.PRIEST` (12 ras-spells). Disc "Alone:" naar de intro. `ForeverBlock_Priest.lua`
Shift-X pair (Prayer in een groep). Tekst: VE 10/20%, 12x4-toetsen, from N, Prayer of Fortitude uit een boek.
Twee zinnen van ronde B herschreven zodat C6 ze niet als spellnaam leest. Vampiric Embrace-/Psychic Scream-regels:
NIET (keuze 6). Checker IGNORE: Lacerate (talent 25) en Mana Tide (GEMETEN TraitCond 42810 = 15 punten = 25).

## ▶▶▶ 30 nov (Bouwchat 30-11): Rogue-controleronde gebouwd (A 9 FOUT/9 TWIJFEL, B 18 bevestigd + N1-N5) (`/reload`; geen tag)

Vaste ja + Robs keuzes 1-13 "jouw advies" in B's vorm (Sparring). `ForeverHowToPlay.lua` `ORDER_EXTRA.ROGUE`:
opener-regels Garrote (Assa/Combat "from behind"; Sub `GARROTE_SUB_FMT` met Dirty Deeds via `after = { 14082 }`, esMX
heeft een eigen naam), Ambush (Assa), Cheap Shot ("from Stealth"; buiten Stealth is V Kidney Shot), Sap; Kick
(interrupt); Vanish (trouble), Adrenaline Rush (strong, uit de AoE-rij), Preparation (`PREP_FMT`, names Vanish/Evasion),
Cold Blood (`COLDBLOOD_FMT`, after Eviscerate); nieuw veld `replaces` (Mutilate/Hemorrhage → weg met Backstab en
Sinister Strike, code van ronde B); `FINISHER`-tooltip "build combo points first" (`FINISHER_TIP`, alleen data.tips);
AoE Combat `drop1` Blade Flurry; `DEFAULT_BAND.ROGUE = 2`; `QUEST_WANT.ROGUE = Poisons`. `ForeverTrainerData.lua`:
Mutilate rang 2 `req = { 399956 }` (was 1310706, geen SpellName). Tekst: Swap keys, klasse-volgorde Backstab vóór
Eviscerate, Garrote van achteren, from N, Sub Garrote-opener (Icy Veins), Ghostly Strike → Garrote, Death Mark
hoofd-finisher, Sprint uit Sub stap 8. GEMETEN: `rogueB_counts.txt` (2400 schermen, 0 fouten): openers 0x in een rij,
Kick 1568 schermen, Mutilate/Hemorrhage + Backstab 0 rijen, Blade Flurry 1 vijand 0, max 7 regels onder "When needed";
class_check Rogue 0 FOUT. Clientnamen Dirty Deeds/Garrote/Ambush GEMETEN per taal.

## ▶▶▶ 30 nov (Bouwchat 30-11): Hunter-controleronde gebouwd (A 5 FOUT/12 TWIJFEL, B 17 bevestigd + N1-N4) (`/reload`; geen tag)

Vaste ja + Robs keuzes 1-12 "jouw advies" (Sparring). `ForeverHowToPlay.lua`: situ-regels Feign Death/Deterrence
(trouble), Disengage/Scatter Shot/Intimidation (aggro), Bestial Wrath/Rapid Fire (strong), Wing Clip (SV, `RUNAWAY_FMT`);
pet-regel `PETFIRST_FMT` (Call Pet 883 bekend; geen /petattack in toets 1, keuze 3); `closeBand = 3`: SV houdt Raptor
Strike als stap (+ next-swing-uitleg); AoE BM/MM `min = 2` + `drop1` Multi-Shot, SV `drop1` Explosive Trap;
`KEEP_ONE.HUNTER` Beast boven Hawk (`HAWK_FMT`); Aspect of the Monkey (blok D) in Keep on tot de Hawk; pet-quest
`QUEST_WANT` (Tame Beast) vanaf 10; `DEFAULT_BAND.HUNTER = 1`. `ForeverBlock_Hunter.lua` `dirKeys[3]`: SV oud F1 =
Strider Kick, Shift-4 = Aspect of the Beast; 12x4 Shift-4 = Strider Kick, Ctrl-Q = Aspect of the Beast (plekken van
andere-boom-talenten). `ForeverBlock.lua`: een spell op een dirKeys-toets gaat niet ook naar blok D. Tekst: Swap
keys-zinnen, pet-advies zonder zone, Deadly Aspects, from-levels, MM Serpent Sting eerst + Rapid Killing, Summon Hawk na
15 BM, SV "From level 10", Deterrence eerst. Checker: IGNORE Counterattack (25 of 30, bewust).
📣 **Voor de release-tekst** (Sparring 30 nov: "noteer het … als iets voor spelers"): *Survival Hunters: Aspect of the
Beast and Strider Kick now have their own key (with Swap keys on).* (Volley NIET: die blijft op blok D; mijn bericht aan Sparring noemde
Volley per abuis.)
Vertaling (mh-writer, 7 + 5 packs). Nagemeten (DB2 SpellName per locale): pet-Swipe (skill lines 210/261) heet in ptBR
"Patada" (writer had "Revés", de Druid-naam van de hogere rangen) → gerepareerd; de/fr/es/ru één naam voor alle Swipes.
ptBR Druid Swipe rang 1 (779, level 16) heet "Patada", rang 2+ "Revés" (GEMETEN): de Bear-tekst zegt nu "Patada (… do grau 2
em diante o jogo a chama de Revés)" (Sparring: "meteen gelijktrekken").
GEMETEN na de bouw: `hunterB_out.txt` 0 fouten (SV 30: Keep on Aspect of the Beast, rij met Raptor Strike/Strider
Kick; BM/MM 20: Multi-Shot alleen in de 2+-rij); class_check Hunter 0 FOUT na IGNORE.

## ▶▶▶ 30 nov (Bouwchat 30-11): Paladin-controleronde gebouwd (A 9 FOUT/12 TWIJFEL, B 21 bevestigd + N1-N10) (`/reload`; geen tag)

Vaste ja (Rob 30 nov, via Sparring) + Robs keuzes 1-7 "jouw advies": (1) Retribution Aura voor alle drie, Devotion als
regel; (2a) Ret Consecration alleen in de 3+-rij (`drop1`); (3) Prot Consecration ook op één vijand met mana (tekst);
(4) Greater Blessings naar blok D, gewone blessing op de toets (`ForeverBlock_Paladin.lua`); (5) Seal of Righteousness
naar blok D zodra Seal of Command bekend is (nieuw: toBlockD-item `{ naam, ifKnown = … }`, `ForeverBlock.lua` +
`ForeverTrainer.lua`); (6) Paladin zonder richting = Ret (`DEFAULT_BAND`); (7) Seal of the Crusader niet in de volgorde.
`ForeverHowToPlay.lua`: `KEEP_ONE` (één aura, één blessing in Keep on; verliezer met regel `DEVOTION_FMT`/`CONC_FMT`),
Kings/Oath of Light/Concentration in `KEEP_ON`, Righteous Fury in Keep on voor Prot (blok D, nep-k met code "D");
situ-regels Hammer of Wrath, Lay on Hands, Templar's Bulwark, Swift Judgement, Purify/Cleanse, Divine Favor, Light's
Vigil, Repentance (nieuw situ-veld `after` = clientnamen ná spell+toets); AoE `formOk` gebruikt nu `roleBand`.
Tekst: één aura/blessing, Lay on Hands, class-volgorde met aura+blessing, Divine Intervention, Greater Blessing, F3 vet
(12x4), Holy "guides disagree", Seal met hoofdletter, levels. Checker: T10 "at 20%" geen level; Holy Light 635 in de
bron (spellbook GEMETEN). Clientnamen Humanoid/Symbol of Kings/Symbol of Divinity GEMETEN per taal (DB2).
GEMETEN na de bouw: Paladin 0 FOUT (was 1), totaal 2 FOUT (Lacerate, Mana Tide: bekend); `paladinB_out.txt` 0 fouten.
Open: N7 rest (controleur simuleert geen talenten); blok D kan op 60 te vol zijn (Greater + SoR staan achteraan).
Vertaling (mh-writer): 7 packs + 5 ClassQuests-packs. Nagemeten: RAID = Schlachtzug/Raid/Banda/Raide/Рейд (ok);
ruRU "Улучшенное провосудие" is Blizzards eigen spelling (SpellName, laten staan). esMX-pack: "Sello de rectitud" →
"Sello de Rectitud" (esMX-client, GEMETEN SpellName 20154; Sparring: "gewoon meenemen"). "Greater Blessings" meervoud
AFGELEID.
🔴 OPEN GAT controleur (Sparring 30 nov: "noteer het als open gat"): `class_check_dump.lua` simuleert GEEN talenten.
Gevolg: een schone class_check bewijst niets over talent-knoppen (Paladin Holy Shock/Light's Vigil/Templar's Bulwark,
Warrior Mortal Strike enz.). De controlerondes per class gebruiken daarom een eigen dump mét talenten (`*B_dump.lua`).
Spellbook-vergelijking (18 chars): alleen Holy Light echt gemist; Shaman Dual Wield/Parry "quest op 1" = AFGELEID fout,
raakt geen volgorde.

## ▶▶▶ 30 nov (Bouwchat 30-11): Warrior-controleronde gebouwd (F1-F6, N1-N3, tekstronde) (`/reload`; geen tag)

Rob via Sparring: *"Ik volg uiteraard weer jouw advies, dus wat dat betreft kan je ook de volgende keer gewoon doorgaan
op het moment dat je dit allemaal vraagt."* → **VASTE JA voor de rest van de controleronde** (Paladin t/m Warlock): na
ronde A + B de bevestigde vondsten met mijn advies meteen bouwen; per class een korte lijst naar Sparring; twijfel of
een echte spelerskeuze → eerst Sparring. Geen release/tag.
`ForeverHowToPlay.lua`: F1 Fury (`playAs`/`playAsUntil = "Whirlwind"`, `ROLE_FROM_OVERRIDE` Fury 10) speelt tot
Whirlwind de Arms-volgorde; F2 een stance die niet de eigen vorm is gaat uit rij én Keep on; F3 tekst "Rage over" +
regel `FHOWTO_EARLY_HS_RAGE_FMT` (lost C1 op); F4 Execute regel; F5/N4 `pullCharge`: Prot zonder Vanguard (1310317)
en Fury in Berserker krijgen een pull-regel (`PULL_STANCE_FMT`, + `PULL_RAGE_FMT` zonder Tactical Mastery 1310185);
F6/N1 situ-veld `noform` (Thunder Clap niet in Berserker), Taunt alleen Defensive; N2 Sweeping Strikes in drop1; N3
Reckless Swings + Death Wish regels; T5 Shield Bash/Pummel; T4 Spearing Strike-regel + Slam in Arms; T14 Warrior
zonder richting = Arms. Tekst: T1 Prot Rend, T3 Bloodrage, T6 Battle Shout "if you have the Rage", T7 "a fifth", T8
Demo Shout, N7 Pummel 38, Fury "from N". Checker: T13 stop-woorden (Vanguard …) in C10; T12 auto-spell zonder
SpellLevels maar op de trainerlijst = trainer (`forever_spellsource.py`, data opnieuw). Clientnamen Giant/Dragonkin
GEMETEN (DB2 CreatureType 5/2, per taal). GEMETEN na de bouw: class_check Warrior 0 FOUT (was 12), totaal 3 FOUT
(Lacerate, Paladin HoW, Shaman Mana Tide: alle drie bekend), dump `warriorB_out.txt` 0 fouten; lint 0 HARD.
Paladin ronde A: `Tools\verhuizing\controleronde-paladin-30-11.md` (9 FOUT, 12 TWIJFEL); ronde B volgt.

## ▶▶▶ 30 nov (Bouwchat 30-11): class_check N6 — trainerspells met een voorwaarde (alleen de checker)

`tools/class_check_dump.lua`: een trainerspell telt in de checker pas als "bekend" als zijn `req` (een andere spell)
ook bekend is (2 rondes). GEMETEN na de run: uitslag gelijk (15 FOUT, 117 NAKIJKEN), controles OK, lint 0 HARD.
Nog niet aangepast: de "vers"-lus en C7 gebruiken de oude trainerlogica.

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid-controleronde gebouwd (punten 1-8) + healer-rij voor álle healers (`/reload`; geen tag)

Rob via Sparring: *"ik volg uiteraard je advies"* op "ja op alles" (rapporten A + B in `Tools\verhuizing\`).
`ForeverHowToPlay.lua`: (1) F3 `healer = true` op Resto Druid, Holy Paladin, Disc/Holy Priest, Resto Shaman → geen
heal-filter, geen "Low on health?"-regel; Resto Druid alleen-regel (`FHOWTO_EARLY_SOLO_FMT`). (2) F4 Balance: opener
Wrath/Moonfire, Starfire uit de rij → regel met Eclipse (`FHOWTO_EARLY_ECLIPSE_FMT`, alleen band 1, pas met het
Eclipse-talent 408248 bekend). (3) F5 Hurricane/Innervate `caster = true` (niet in Bear/Cat). (4) F6 Growl alleen Bear.
(5) F7 Demoralizing Roar = trainer. (6) F8 C-zin (12x4, Bear 36+ = Frenzied Regeneration). (7) T8 Shift-X `pair [group]`:
Gift of the Wild in een groep, solo Mark of the Wild (`ForeverBlock_Druid.lua`); tekst "uit een boek, Wild Berries".
(8) T1 Mark/Thorns in elke Druid-volgorde (→ Keep on; noot "as a caster" alleen voor Bear/Cat), T2 talent-zin, T3 Furor,
T5 Primal Bite in de beer-AoE-rij, T6 Ravage 32, T7 Eclipse 3 punten/32, T9 Cure Poison quest, T10 zonder richting de
rol van je vorm, T11 Feral Charge als regel (`FHOWTO_EARLY_FAR_FMT`), T16 Regrowth 12, T17 armor, N3 zin weg.
Nieuwe situ-velden: `caster`, `band`, `healer`, `needs`, `names` (clientnamen in de zin via GetSpellName).
8 talen: keys zelf; How you play-packs mh-writer; daarna Furor/Book/Wild Berries GEMETEN per taal (SpellName 17056,
ItemSparse 17682/17021) en vervangen (es/esMX/pt heten echt "Furor"). Voor/na-dump: Druid 320, Paladin 62, Priest 124,
Shaman 62 schermen (healer-rijen houden nu Holy Light/Renew/Healing Wave); healback_test ALL OK; class_check geen nieuwe
fouten (Lacerate "25" = bekend vals alarm van C10, talent via TraitCond: nog in de checker repareren).
Warrior ronde A: `Tools\verhuizing\controleronde-warrior-30-11.md` (6 FOUT, 14 TWIJFEL); ronde B volgt.

## ▶▶▶ 30 nov (Bouwchat 30-11): FOUT spellbook-opslag per character (sleutel) GEREPAREERD (`/reload`)

GEMETEN door Sparring in Robs SavedVariables: `foreverSpellbooks` had maar 5 sleutels: Forever-namen met een spatie gaven
alleen het eerste woord en de realm was leeg, dus alle alts met hetzelfde eerste woord overschreven elkaar. Nu: sleutel
= `UnitGUID("player")`, velden `guid`, `name` (GetUnitName met realm), `realm`; oude sleutels zonder `guid` worden bij de
eerste opslag weggegooid (onbetrouwbaar). `/mh spellbook` print nu "stored characters: N: naam (class level, spells) …".
Rob moet alle alts opnieuw ~10 s inloggen. Syntax OK (luac), niet in het spel gezien.

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid-controle ronde B + reparatie N1 ("Next" vormspells achteraan)

Ronde B (`C:\Users\RobHu\Tools\verhuizing\controleronde-druid-30-11-B.md`, onafhankelijk, probeerde te weerleggen):
19 BEVESTIGD (F3-F8, T1-T3, T5-T12, T16, T17), 0 weerlegd; oneens over aanpak: F3 (healer-rij) speelt ook bij Holy
Paladin/Priest/Resto Shaman → healer-vlag per rol; F4 Balance-Starfire: rij kan Eclipse niet zien; F5 Innervate/Hurricane
kun je in vormen niet casten (DB2) → "verlaat je vorm" of weg; T8 Gift of the Wild = boek (item 17682), Shift-X cast
dan altijd GotW (reagens). Nieuw N1 (door mijn K2-fix): Balance/Resto zagen beer/kat-spells in "Next" (max 3) en verloren
Innervate → GEREPAREERD (duidelijke fout, eigen regressie): spells met een vorm-req (5487/9634/768) die niet bij je rol
horen gaan achteraan. Voor/na: alleen Druid, 68 schermen; Balance 39: "Hurricane, Innervate, Dire Bear Form".
Overige Druid-vondsten wachten op Robs ja (advies naar Sparring).

## ▶▶▶ 30 nov (Bouwchat 30-11): Cat 20-23-volgorde + 3 reparaties; class_check-variant "vers" (`/reload`; geen tag)

Rob via Sparring: *"Ja, voor die kat-volgorde met thread [= Shred], die nog open stond."* (a) `NotYetLine`/`SpellsIn`
leest spellnamen vanaf 3 letters (GEMETEN: 2 van 487 = Rip, Sap; Rip kwam nooit in de rij). (b) `NewSpell`: een `req`
die een vorige rank is = overslaan (zoals eerst); een `req` op een ANDERE spell (Shred/Rake/FB → Cat Form; Bear-spells →
Bear Form) = tonen zodra je die kent. Voor/na-dump: "Next" verandert bij alle classes (meer echte nieuwe spells, bv.
Nature's Grasp 10, Create Soulstone 18); twijfel: Mage "Conjure Mana Jade" (req Agate) telt nu als nieuw. (c) Cat-tekst:
Shred "bij je trainer" (intro, klassetekst level 20, Per 10 levels), stap 1 "of Claw van voren", Faerie Fire uit de
volgorde → situatieregel alleen voor de Cat (`FHOWTO_EARLY_FF_CAT_FMT`, 7 packs; skip nu per vorm, de Bear houdt Faerie
Fire als pull). How you play in 7 ForeverHowToPlay-packs (mh-writer, niet nagekeken; twijfel es "de tu instructor", fr
lange intro). Offline (Robs spellbook): Cat 20 = Prowl → Claw → Rip + FF-regel + "Learn now: Shred"; met Shred Prowl →
Shred → Claw → Rip; Bear houdt FF. class_check: nieuwe variant **"vers"** (net gelevelled, trainer niet bezocht; C1/C8/C9)
vond vóór de fix precies Robs Prowl → Faerie Fire (C8 Druid 20 vers); na de fix weg, Druid C9 weg. Nu 15 FOUT (Warrior C1
1-4 ook "vers", 3× C10-tekst) + 113 NAKIJKEN.
Controleronde Druid (stap 3, eerste helper): `C:\Users\RobHu\Tools\verhuizing\controleronde-druid-30-11.md`, 8 FOUT + 13
TWIJFEL (F1/F2 = deze Cat-fix; F3 Resto-rij zonder heals, F4 Balance Starfire-opener, F5 Hurricane/Innervate bij
vormen, F6 Growl bij niet-Bear (oude indeling), F7 Demo Roar "met de Bear-quest", F8 C-tekst Bear 36+). Lacerate/Insect
Swarm "25" = talent 15 punten (TraitCond): class_check-C10 vals alarm, nog repareren. Tweede, onafhankelijke helper: nog
te doen; reparaties pas na ja.

## ▶▶▶ 30 nov (Bouwchat 30-11): controleplan stap 2 — class_check C8, C9, C10 (alleen melden, niets gerepareerd)

`tools/class_check.py` + dump: **C8** afstand-cast direct na Prowl/Stealth in de rij (DB2 SpellMisc RangeIndex ≠ 2 en geen
Attributes_1 0x20; controle Faerie Fire ja / Claw nee). **C9** builders (SpellEffect 30, MiscValue 4) in de rij, geen
finisher, terwijl je er een kent (SpellPower type 4). **C10** spell in een Simple order later dan de rol begint: FOUT als de
tekst "from N" zegt met N < data (belooft te vroeg), NAKIJKEN zonder "from" of met N > data; talent-rank 1 via SpellLevels
(> 1). Uitslag (alle controles OK): **11 FOUT, 113 NAKIJKEN**. FOUT: Warrior 1-3 Heroic Strike eerst zonder Rage (C1, 6×);
Druid Cat 20-23 geen finisher terwijl Rip bekend (C9, 2× = Robs geval; oorzaak SpellsIn ≥ 4 letters); C10 Lacerate "from
25" vs data 34 (waarschijnlijk talent: te checken), Paladin Hammer of Wrath "from 20" vs 44, Shaman Mana Tide "from 25" vs
38. NAKIJKEN = vooral "geen (from N)" in de Simple orders (alle classes). C8 vond 0: de dump kent Shred op 20 (trainer),
Rob had hem nog niet → Prowl → Faerie Fire alleen zonder Shred; de dump test "alles van de trainer gekocht".

## ▶▶▶ 30 nov (Bouwchat 30-11): controleplan stap 1 — welke spells heb je echt per level (`/reload`; geen tag)

Rob via Sparring: *"We maken trouwens nu heel veel van dit soort kleine foutjes … Dit moeten we voor zijn"* → *"Doen we
1, 2 en 3 tot level 60 … Geen klasteksten meer naar spelers zonder een schone controleur die de controleronde gedaan
heeft."* De release met de Druid-fixes WACHT hierop.
- **DB2-bron** `tools/forever_spellsource.py` → `tools/forever_spellsource_data.lua` (niet in de addon): per class `auto`
  (SkillLineAbility AcquireMethod 2, met ClassMask; Heroic Strike/Battle Stance/Wrath op 1) en `quest` (leerspells:
  SpellEffect 36, class-spell, niet in de trainerlijst; bv. Cat Form-leerspell 1309050 → 768/5215/1082/1079 op 20,
  Defensive Stance-quest → 71 + Taunt + Sunder Armor op 10). Weggelaten (met telling): SoD-runes, riding, spec-switch,
  transmog, ras-rijen (464). Controles OK (Robs Druid 20 Claw/Prowl/Rip/Cat = quest 20; Shred NIET quest; HS/BS/Wrath auto 1).
  Welke quest de leerspell geeft = serverdata (niet in DB2).
- **class_check-dump** gebruikt die bron (quest per level; auto als startspells). Eerste run: 6× FOUT C1 Warrior level 1-3:
  eerste stap Heroic Strike kost Rage, geen uitleg (eerder onzichtbaar: dump kende HS op 1 niet). Gemeld, NIET gerepareerd.
- **Grondwaarheid in het spel**: `SpellbookDump.lua` bewaart nu bij elke login (Forever, 5 s na laden; ook bij
  SPELLS_CHANGED/level-up en `/mh spellbook`) per character het spellbook (alleen echt geleerde spells,
  Enum.SpellBookItemType.Spell) in `MidnightHelperDB.foreverSpellbooks["Naam-Realm"]` = { class, race, faction, level,
  spells = "id|naam|rang" }. Rob: elk alt ~10 s inloggen, daarna uitloggen (SV wordt bij uitloggen geschreven).
- Gevonden in de code (Cat 20, gemeld aan Sparring, NIET gerepareerd): `SpellsIn` leest alleen namen ≥ 4 letters (Rip
  komt nooit in een rij, ForeverHowToPlay.lua:1744); `NewSpell` laat trainer-spells met `req` weg uit Leer nu/Next (Shred,
  Rake, Ferocious Bite). Shred = trainer 20 met Cat Form (Blizzard 15 okt, was 22).

## ▶▶▶ 30 nov (Bouwchat 30-11): dungeon-quests — de pijl volgt de lijst vanzelf (`/reload`; geen tag)

Rob via Sparring: *"ja"* (dungeon-quests ook laten volgen, zoals klus 11). `ForeverDungeonQuests.lua`: "Show the way" op
een rij → `ns.ForeverDungeonQuestGo(e, key)`, `follow = { key, q }`. Bij quest-events (ook met het venster dicht, + na
een gevecht) `FollowNext`: is die quest opgepakt (log/klaar), dan vanzelf naar de volgende "now"-quest met een plek
(lijstvolgorde). Stopt bij: een andere route (via ≠ "/mh dungeons quests"), niets meer op te pakken (pijl los), geen plek.
Diagnose: `/mh dungeons quests check` → regel "follow:" (`ns.db.fdqFollow`). Offline fdq_test ALL OK (A opgepakt → B;
gevecht wacht → E; leeg → los; trainer → stop; Alliance-quest nooit). Niet in het spel gezien.
Cat 20 (Rob's screenshot, alleen GEMETEN en gemeld aan Sparring, niets gerepareerd): Shift-R in Cat = Prowl (geen Rip;
ForeverBlock_Druid.lua:108); Rip rank 1 (1079) = level 20, Ferocious Bite 24 (DB2 SpellLevels), Rip 1079 staat NIET in de
trainerlijst; Robs rij had geen finisher → wacht op Rob (Rip in spellbook?). class_check-dump kent Claw/Prowl/Rip niet
(geen trainer-spells) = blinde vlek voor Cat 20.

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 11 — de pijl volgt de class-questketen vanzelf (`/reload`; geen tag)

Rob: *"de pijl gaat automatisch verder, maar dat is niet zo. Ik moet elke keer weer opnieuw drukken op wijs de weg."*
GEMETEN in de code: "Show the way" (`ns.ForeverClassQuestGo`, ook Home-kaartje en Do this now) zette één pin; niets ging
mee met de volgende stap. Nu (`ForeverClassQuests.lua`): na "Show the way" `follow = { id = stap }`; de bestaande
event-lus (QUEST_LOG_UPDATE/ACCEPTED/TURNED_IN …, + PLAYER_REGEN_ENABLED) roept `FollowStep`: andere stap → pijl
vanzelf naar de nieuwe stap (via GoPlace, dus ook de deur-stop). Stopt als: een ANDERE route `ns.lastTarget` zette (via ≠
"/mh classquest"), de ketens klaar zijn (dan pijl losgelaten: lastTarget nil, owner nil), of de nieuwe stap geen plek
heeft. `ns.lastTarget == nil` alleen stopt NIET (de pijl laat los bij aankomst; CLAUDE.md-pijlregel). In een gevecht:
wachten tot erna. Diagnose: `/mh classquest` → regel "follow:" (`ns.db.fcqFollow`). Offline follow_test ALL OK (Tauren
Druid 20, Cat-keten: aangenomen → vanzelf naar Dendrite; gevecht wacht; trainer-route stopt het volgen; keten klaar →
pijl los). Andere routes (AFGELEID, alleen code gelezen, NIET gerepareerd): trainer/verkoper = één plek (geen keten);
writs = één klant per writ; **dungeon-quests ("quests to pick up first") = lijst, één pin per klik → waarschijnlijk
hetzelfde probleem**; voorgelegd aan Sparring.

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 10 vervolg — beeldnaam per taal, opnieuw sluipen, deur-stop Agamand-crypte (`/reload`; geen tag)

Sparring 30-11, onder Robs vaste clientnaam-regel (20 okt) en zijn *"Ja, dat is een goed idee"* / *"Misschien dat jij
andere goede ideeën hebt?"*: (a) "Great Cat Spirit Statue" = object **673394**, namen GEMETEN per taal (Wowhead Forever-
tooltip, mh-research): de Statue des großen Katzengeists, fr Statue d’esprit du Grand félin, es/esMX Estatua de gran
espíritu felino, pt Estátua do Espírito do Grande Felino, ru Статуя духа Великой Кошки; enUS/nlNL Engels. (b) Relikwie
pakken beëindigt sluipen → "walk back to the statue at the door and click it again (out of a fight)". GEMETEN: 2 spawns,
71.7,61.9 en 72.1,62.6 (bij de deur, geen bij de relikwieën); buff 1309054 = 5 min, alleen buiten gevecht. Dat opnieuw
klikken weer sluipen geeft = alleen gidsen (AFGELEID) → testpunt voor Rob. (5) Agamand Family Crypt (AreaTable 158,
GEMETEN per taal): de 4 wapenrekken (Warrior Undead, 1821) hebben nu de deur-stop, deur = Zygor 52.25, 26.86 (Rob en
HandyNotes niet gemeten). Overgeslagen: Ur'endra's grot (Skyborne Bear, `P.urendra`): geen deur-coördinaat, alleen "van
boven" (Wowhead-commentaar) — open. door_test ALL OK (ook de crypte-plekken uit de module zelf).

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 10 — Cat-quest: pijl eerst naar de deur van de Barrow Dens, label, weg-tip (`/reload`; geen tag)

Rob (Tauren Druid 20, bij de ingang): *"ons pijltje reist naar 116 meter verder. Dat zou best wel eens verwarrend kunnen
zijn"* → *"Ja, dat is een goed idee."* + zijn tip: onderin weg met de Moonglade-teleport, *"je wordt vrij snel toch al in
de gaten gehouden"*. Gebouwd (`ForeverClassQuests.lua`): een plek kan `door` hebben; `GoPlace` zet de pijl eerst op de
deur ("Stormrage Barrow Dens (way in)") en schakelt binnen 10 yd van de deur, of als je al dichter bij het doel bent dan
de deur, door naar het doel (ticker 1 s; stopt als een andere route de pijl neemt). `label` = naam op de pijl i.p.v.
alleen "Moonglade". Diagnose: `/mh classquest` → regel "door:" (`ns.db.fcqDoor`). Deur 71.40, 61.59 = GEMETEN door Rob
(was 71.2, 61.5 uit de tekst; coördinaat-regel: Rob wint), ook in de 7 FCQ_OBJ_RELIC_CLAW-teksten. Gebiedsnaam GEMETEN
AreaTable 2363 per taal (de Sturmgrimms Grabhügel, fr Refuge des saisons de Malfurion, es/esMX Túmulo de Tempestira, pt
Templos de Tempesfúria, ru Кельи Малфуриона). Weg-tip achter het laatste relikwie (FCQ_OBJ_RELIC_SHADOW): Teleport:
Moonglade of Hearthstone, namen GEMETEN SpellName 18960 / item 6948 (esES spell 8690 heet raar "Descorazonado", dus het
item genomen). Offline door_test ALL OK (buiten/halverwege/bij de deur/al binnen/andere route/zonder deur). NIET gemeten:
of GetBestMapForUnit binnen de Barrow Dens een kaart geeft (anders blijft de pijl op de deur staan tot je hem opnieuw zet).
Open voor Sparring: andere class-quests met een doel binnen (Agamand-crypte Warrior: Zygor-deur 52.25, 26.86; Ur'endra's
grot Skyborne "van boven"); "Great Cat Spirit Statue" staat in alle talen nog Engels (clientnaam niet gemeten).

## ▶▶▶ 30 nov (Bouwchat 30-11): FOUT Druid 20 zonder Cat-quest → lege Cat-volgorde, GEREPAREERD + class_check C7 (`/reload`; geen tag)

Rob via Sparring: *"ik ding net 20 en krijg gelijk dit, ik heb nog geen cat class quest gedaan"* (paneel: alleen Faerie
Fire, geen Keep on, geen hint). Oorzaak GEMETEN in de code: `RoleOrderSecs` koos de rol op level alleen (Cat vanaf 20).
Reparatie (`ForeverHowToPlay.lua`): (1) een rol telt pas als je zijn vorm kent (`RoleFormKnown`, `ROLE_FORM_SPELLS`);
zonder Cat Form blijft het de Bear (volgorde, Keep on, C-terugvorm via `ns.ForeverRoleForm`). (2) `QuestNow`: "You get
Cat Form from a class quest: do it now. Until then you play as before. Next step: <npc>, <zone>." + knop "Show the way"
op het paneel (`data.cq`/`cqGo`, de `go` van `ns.ForeverClassQuestList`), voor elke vorm van een rol van jouw richting
die je op level bereikt maar niet kent (ook Bear Form 10, Defensive Stance 10). Quest-ids: al in ForeverClassQuests.lua
(A 98393…98397, H 98340…98362, mh-research 16 nov). Nieuwe keys `FHOWTO_EARLY_CQ_FMT`/`_AT_FMT` in 7 packs (zelf vertaald).
(3) `class_check` C7: per class-quest-vorm een variant zónder die ene quest; FOUT als MH een rol kiest waarvan je de vorm
niet kent terwijl je de vorm van een andere bereikte rol wél hebt, of de quest niet noemt (alleen als de vorm op dat level
al te halen is). Dump kent nu ook de quest-spells van de andere classes en Battle Stance (startspell). BEWEZEN: met de
reparatie tijdelijk uit gaf C7 precies "Druid richting 2 level 20-60: picks the cat role while you have …"; met de
reparatie 0 FOUT. Eerste C7-versie ("lege rij") miste Robs geval (Faerie Fire bleef staan) — daarom de vorm-vraag.
Warrior: alleen één rol per richting, dus niets om op terug te vallen; Fury 20-29 zonder Berserker Stance (quest 30) is
geen fout. Offline: healback_test ALL OK (20 zonder Cat: Bear-volgorde + quest-regel + knop, C → Bear; met Cat: Cat),
voor/na-dump 0 schermen gewijzigd voor spelers mét quests.

## ▶▶▶ 30 nov (Bouwchat 30-11): heal-knop C als Bear GETEST door Rob; volgende release pas op zijn level 20

Rob via Sparring: heal-knop C in Bear Form in een gevecht werkt (*"sorry je had gelijk, we laten het zo"*). Release:
*"een release doen we weer als ik 20 ben zodat we de cat versie ook kunnen testen"*. Dus nu GEEN release-voorbereiding.
Open voor die release: C vanuit Cat Form, Cat-volgorde, en de rest van de 30-nov-punten in TESTLIJST.

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 9 — volgende-klap-uitleg in de tooltip van het icoon (`/reload`; geen tag)

Rob via Sparring: *"Uiteraard volg ik je advies weer."* (optie C). "Maul (1) not hitting at once? …" (en Heroic Strike,
Cleave) staat op het paneel niet meer bij "When needed", maar in de tooltip van dat icoon in de volgorde-rij(en)
(`data.tips`, ook rij 2: Cleave). How you play (tekst) houdt de zin. `class_check` C2 telt de tooltip als uitgelegd en
kijkt nu ook naar rij 2 (dump: regels `P` en `T`). GEMETEN offline: volgende-klap-regels in "When needed" 410 → 0,
Cleave-tooltip 126×; tekst 0 schermen gewijzigd; class_check 0 FOUT met controles OK (dus de tooltip telt echt mee).
Geen nieuwe teksten, dus geen vertaling nodig.

## ▶▶▶ 30 nov (Bouwchat 30-11): klus 7 — tweede rij "2+/3+ vijanden" in What to press + klus 8 mana-tip Bear (`/reload`; geen tag)

Klus 7, Rob via Sparring: *"is het niet handiger om dan 2 soorten lijnen te maken met een volgorde bij 1 vijand en een
volgorde bij meerdere vijanden?"* → *"doe maar klus 7 (en hou ook rekening met de cat vorm …)"*. `AOE_ORDER` in
`ForeverHowToPlay.lua`: rij 1 heet "Order now, 1 enemy", rij 2 "N or more enemies", alleen als de AoE-spell van die rol nu
bekend is; de "Several enemies?"-regel van die spell valt dan weg; pure AoE-spells (`drop1`: Rain of Fire, Hellfire,
Blizzard, Flamestrike, Arcane Explosion, Cleave) gaan uit rij 1 (AFGELEID: op één vijand alleen een zwakkere klap).
GEMETEN (DB2 71139): Faerie Fire 1 doel (dus niet in rij 2), Swipe chain 3, Demoralizing Roar gebied; Thunder Clap mag in
Battle+Defensive, Whirlwind alleen Berserker, Revenge alleen Defensive. Drempels en volgordes: mh-research
`C:\Users\RobHu\Tools\verhuizing\aoe-per-class-30-11.md` (bron per regel in de code-comment). Drempel 2+: Bear, Warrior
(alle 3), Paladin Prot. 3+: Balance, Paladin Ret (bronnen 2+/3+, gekozen 3+), Hunter (Icy Veins 2+, twee andere 3+),
Shaman Ele/Enh, Mage, Warlock, Rogue Combat 2+ (Blade Flurry, talent: offline niet te zien). Geen rij: Cat (alle Cat-spells
1 doel), healers, Assassination, Subtlety, Shadow. Magma Totem heeft geen toets (blok D) → Shaman-rij noemt Searing Totem.
Voor/na-dump (2880 schermen, 1-40, beide indelingen): Warrior 166, Paladin 84, Hunter 138, Shaman 116, Mage 162, Warlock
126, Druid 10, Rogue 0, Priest 0 gewijzigd; 0 fouten, 0 situatieregels zonder vraag. Rob zag de twee rijen al (level 19).
Klus 8 (Rob: *"Ja, dat is een goed idee voor jou."*): Bear-beginnersfout over wisselen + "Esc > Options > Combat >
Personal Resource Display … Rage met je mana eronder; Edit Mode verplaatst hem" (Rob GEMETEN met screenshot). Menunamen
GEMETEN per taal (GlobalStrings wowf: GAMEOPTIONS_MENU, COMBAT_LABEL, DISPLAY_PERSONAL_RESOURCE, HUD_EDIT_MODE_MENU);
7 ForeverHowToPlay-packs + enUS. Vertalingen zelf gemaakt, niet nagekeken.

## ▶▶▶ 30 nov (Bouwchat 30-11): Forever "Next: at level N" noemt nu ook class-quest-spells (Cat Form) (`/reload`; geen tag)

Bijvangst bij klus 7 (Sparring 30-11). GEMETEN: "Next" kwam alleen uit de trainerlijst, dus een Druid op 19 las "at level
20 you get Omen of Clarity, Rebirth" zonder Cat Form (768, questbeloning, "Requires level 20" GEMETEN). `LiveNext` in
`ForeverHowToPlay.lua` voegt nu de spells uit `ns.ForeverClassQuestList()` toe (niet `done`, level > jouw level); het
eerstvolgende level = het laagste van trainer en quest. Offline-test (healback_test): op 19 staat Cat Form erin, met de
quest `done` niet. In het spel nog niet gezien.

## ▶▶▶ 30 nov (Bouwchat 30-11): Krol'dok Stronghold Horde-quests (Zygor) + dungeon-quests opnieuw gegenereerd

Rob via Sparring: *"Ja, jouw advies."* (punt 5). Zygor (toegestane bron, Rob 22 nov) hernoemde de Krol'dok-gids naar
"Krol'dok Stronghold Quests" en voegde een Horde-gids toe; `tools/build_dungeon_quests.py` herkende de naam niet meer
(KROLDOK zou bij een volgende run verdwenen zijn) en weigerde te schrijven door de zone "Arathi Highlands" (UiMap 1417,
GEMETEN wowf 71139). Beide gerepareerd, `--write`: KROLDOK 12 → 40 rijen (24 Horde, Alliance bijgewerkt: A Small Favor,
No Soldier Left Behind, Carving a Path, A Miner Problem; Eye of Mugg nu `inside`), plus 3 nieuwe Alliance-rijen uit eerdere
Zygor-updates (98824 Prehistoric Prism, 94789 Call of Air, 96264 Elemental Aid) en hun NPC-namen per taal. Andere dungeons:
aantallen ongewijzigd. Coördinaten = Zygor (niet in het spel gezien).

## ▶▶▶ 30 nov (Bouwchat 30-11): class-controleur A+B gerepareerd, en in de lint als [31] (`/reload`; geen tag)

Rob via Sparring: *"a en be ja"*. A: `ForeverHowToPlay.lua` NEXT_SWING (Maul, Heroic Strike, Cleave, Raptor Strike; DB2
bit 0x4) → elke next-swing-aanval in de volgorde krijgt de regel FHOWTO_EARLY_MAUL_FMT (algemeen; de Bear-tekst gelijk).
B: KEEP_NOTE Battle Shout → "(costs Rage: use it early in the fight)" achter de Keep-on-regel én in de tooltip van het
icoon (FHOWTO_EARLY_KEEP_RAGE, 7 talen, zelf vertaald). Voor/na-dump: WARRIOR 320 schermen anders (zoals bedoeld); 16
DRUID-schermen (oud, level 4-7) = test-artefact: de test kent Healing Touch rang 1 (startspell 5185) niet, dus C en F4
delen dan het Rejuvenation-plaatje en pairs-volgorde beslist (AFGELEID; in het spel is C dan Healing Touch).
`run class_check` daarna: 0 FOUT, 0 NAKIJKEN. `tools/lint_addon.py` [31]: draait class_check (SOFT) alleen als git status
een Forever-bestand (of class_check) noemt.

## ▶▶▶ 30 nov (Bouwchat 30-11): Enchanting-kampspullen op de beroepskaart + Camping-uitleg (`/reload`; geen tag)

Rob via Sparring: *"Ja, jouw advies."* (punten 4 en 6). `ForeverProfGuide.lua`: INFO.ENCHANTING.extra = twee regels
FPROFG_CAMP_ENCHANTING (Lute 20, Salvager 140, Forge 300, gedeelde cooldown 1 uur) en FPROFG_LATER_ENCHANTING (Legacy Point
150/225/300, Certification op 300, Runed Arcanite Rod 78 recepten). FWIW_CAMP_B noemt de drie Enchanting-features en
"Expert Campfire Kit (Cooking 220, 10; you learn it at 200)". GEMETEN DB2 71139: blauwdrukken 273103=140, 273116=300,
273101 Expert Campfire=200 (de KIT 279974 vraagt 220: de oude tekst klopte dus, punt 6 = geen fout), Lute 279976 skill 20,
reagents, Salvager vraagt Runed Golden Rod (375), achievements 62018-62020, Arcanite Rod 377 = 78 recepten. Clientnamen
per taal GEMETEN (ItemSparse/AreaTable/CharTitles/SpellName per locale + Wowhead-tooltip quest 97917) en ingezet (ook esMX-
overlay). NIET gemeten en dus weggelaten: Shaper's Terrace, Alynsia, Beneris. OVERGENOMEN (helper via Sparring): drops van
de blauwdrukken, Boosted Stats-effect, gedeelde cooldown, prijs Certification, titel voor het hele account. Open (oud):
esMX FWIW_CAMP_B zegt "The Great Outdoors" in het Engels; Merchant's Favor-namen niet gemeten.

## ▶▶▶ 30 nov (Bouwchat 30-11): class-controleur stap 1 gebouwd (`run class_check`; alleen melden)

Rob via Sparring: *"Ja, jouw advies."* (plan stap 1: controles 2, 4, 6 en 1). `tools/class_check_dump.lua` (offline alle
Forever-schermen: 2 indelingen × 9 classes × 3 richtingen × level 1-60 = 3240) + `tools/class_check.py` (DB2 wowf):
C1 eerste stap kost Rage/combo points zonder uitleg (SpellPower; + NAKIJKEN: Keep-on die Rage kost), C2 next-swing zonder
uitlegregel (SpellMisc Attributes_0 0x4), C4 macro leest vorm-voorwaarde na een vormwissel / castsequence naar een vorm
zonder "!", C6 "Spell (**Key**)" en die toets castt hem niet. Elke controle met tegencontrole (Maul/Wrath, Eviscerate/
Sinister Strike, Heroic Strike, synthetische macro's); IGNORE-lijst leeg. Eerste run 30 nov: alle controles OK, 0
paneelfouten, 22565 C6-paren: 12 FOUT (Warrior Heroic Strike vanaf 8, Cleave vanaf 20: geen "next swing"-regel; alle
richtingen/indelingen) en 6 NAKIJKEN (Warrior Battle Shout bij "Keep on" kost Rage). Meldingen + advies bij Sparring;
NIETS gerepareerd. Controles 3 en 5 nog niet. Niet in de lint (eerst Robs ja op het advies).

## ▶▶▶ 30 nov (Bouwchat 30-11): Forever "Rest first"-melding zegt nu "jouw" mana/leven (`/reload`; geen tag)

Rob via Sparring: *"Ja, jouw advies."* De melding komt als je een VIJAND aanklikt; "20% mana. Drink first" las (vooral
fr/es/pt/ru) als de mana van de vijand. FWARN_REST_MANA/HEALTH/BOTH_FMT, LOW_MANA/LOW_HEALTH en ON nu met "your" in enUS,
nlNL, de/fr/es/pt (Translations2026.lua) en ruRU (mh-writer, niet nagekeken). itIT heeft deze keys niet (GEMETEN: alleen
in enUS/nlNL/ruRU/Translations2026) → toont het nieuwe Engels. check_drift: alleen de 2 al bekende (GEARLADDER_FOOT,
MBUFF_EUI_OVERLAP_HINT); deze keys hebben geen vastgelegde herkomst ("ONBEKEND").
Draaiboek 12.1.7: datum GEMETEN bij Blizzard (1 dec; EU 2 dec AFGELEID), commit 8bc067c.

## ▶▶▶ 30 nov (Bouwchat 30-11): Bear-beginnersregel + "mana komt terug" (GEMETEN door Rob; `/reload`, geen tag)

Rob, in Bear Form buiten gevecht, `/run print(UnitPower("player",0))` 2× met ~10 s: *"de eerste keer 511 en bij de tweede
keer 649"* → mana komt in Bear Form terug (buiten een gevecht; in een gevecht NIET gemeten, dus de zin zegt "out of a
fight"). Bear-rol beginnersregel over wisselen + "Out of a fight your mana does come back while you stay in the form."
(ForeverHowToPlay.lua + 7 ForeverHowToPlay_*-packs, mh-writer, niet nagekeken).

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid — MH volgt je vorm (Bear/Cat) voor C en de volgorde (`/reload`; geen tag)

Rob: *"Ik wil als kat gaan levelen, maar als ik een dungeon ga, wil ik als beer gaan tanken … er moet eigenlijk niet één
vaste regel zijn."* → op "MH volgt wat de speler doet": *"Ja"*. Vervangt de keuze (a)/(b) "Feral-rol na 20".
`ForeverBlock.lua`: `lastForm` = laatste dier-vorm buiten een gevecht (GetBonusBarOffset 3 Bear, 1/2 Cat); bij
UPDATE_SHAPESHIFT_FORM / PLAYER_REGEN_ENABLED / PLAYER_ENTERING_WORLD meteen (geen timer) de formHeal-macro's herschrijven
(EnsureMacro, alleen buiten een gevecht, alleen als de macro al bestaat); `ns.ForeverHealBackForm()` = lastForm, anders de
rol per level. Diagnose: `ns.db.foreverHealBack` {back, seen, why, at, keys}. `ForeverHowToPlay.lua` RoleOrderSecs: een
richting met twee vormen kiest de rol van de vorm waarin je NU zit (als je dat level hebt); paneel ververst 0,2 s na een
vormwissel (buiten een gevecht). Tip HEAL_BACK: "(changed form during the fight, or it does not work: Ctrl-1)" (8 talen).
GEMETEN: UPDATE_SHAPESHIFT_FORM in Blizzards Forever-eventlijst; EditMacro vanuit een event buiten gevecht doet MH al
(Robs macros-cache). AFGELEID: dat het event direct vóór een pull op tijd komt. Offline healback_test 10/10 (sessie
844fe08b); voor/na-dump: alleen DRUID anders.

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid Bear — Maul-regel, Swipe vanaf 2 (`/reload`; geen tag)

Rob via Sparring: *"Ja"* (op 3 tekstregels; bron 2 mh-research-rondes, eens: DB2 71139 + Wowhead 6807/6808/779). Vervangt
Robs eerdere "swipe … alleen maar met 3 of meer" (29 nov). `ForeverHowToPlay.lua`: ORDER_EXTRA Swipe → nieuwe key
FHOWTO_EARLY_AOE2_FMT (AOE3 verwijderd; de drempel zat alleen in die tekst); Bear-blok in EarlyBlock + situatie-regel
FHOWTO_EARLY_MAUL_FMT (zolang Maul op een Bear-toets staat; NIET "nog eens drukken annuleert": ongetest); roltekst stap 6
"Swipe on two or more", "10:" + "Maul gets a stronger rank every 8 levels (18 … 58)" (GEMETEN ForeverTrainerData:
6808/6809/8972/9745/9880/9881). De pull/rage-regels van vanmiddag beginnen nu met een vraag (ShortSitu-label; vóór: 20
regels zonder "?"). Voor/na-dump (scratch dump_test, sessie 844fe08b): 2880 schermen, alleen DRUID anders (36), 0 fouten,
0 situatieregels zonder vraag. 8 talen (mh-writer, niet nagekeken).

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid heal-knop C optie B — in een gevecht weer terug in je vorm (`/reload`; geen tag)

Rob via Sparring: *"eerst B proberen"* → GEMETEN door Rob met `/castsequence reset=combat Rejuvenation, Bear Form`, 2× in
Bear Form: *"ja dit werkt :)"* (in of buiten gevecht onbekend). `ForeverBlock.lua` BodyRaw: is je rol-vorm (nieuw
`ns.ForeverRoleForm()` in ForeverHowToPlay.lua = de vorm van RoleOrderSecs: Feral Bear 10-19, Cat vanaf 20, AFGELEID zoals
voorheen) een vorm die C verlaat, dan eerst `/castsequence [combat(,no<eigen vorm>),@player] reset=combat Rejuvenation,
!<vorm>` en de /cast-regel met `nocombat`; een vorm met een eigen spell op C (Bear FR 36+ in 12×4) houdt die spell en zit
niet in de reeks. Balance/Resto ongewijzigd. "!" in een castsequence: AFGELEID, niet gemeten (TESTLIJST). How you play: nieuwe
key FHOWTO_EARLY_HEAL_BACK_FMT als de macro een /castsequence heeft (8 talen; de/es/fr/pt/ru mh-writer). Offline bear_test
(sessie 844fe08b): 3 richtingen × 6 levels × 2 indelingen, max 223 tekens. ⚠️ Keuze bij Sparring: Feral 20+ = Cat volgens MH;
tankt Rob op 20+ als beer, dan zet C hem in een gevecht in Cat Form.

## ▶▶▶ 30 nov (Bouwchat 30-11): Druid Bear level 10-17 — eerst trekken, eerst slaan (`/reload`; geen tag)

Rob via Sparring: *"ja op je advies"*. Feiten: ronde A (29 nov, Wowhead) + ronde B (30 nov, mh-research, DB2 71139;
`C:\Users\RobHu\Tools\verhuizing\bear-opener-ronde-B-30-11.md`), eens over Enrage 12 / Roar 10 Rage / Maul 15 / Bear 55%
basismana; B: Bash 14, Swipe 16, FF in Bear 18. `ForeverHowToPlay.lua` EarlyBlock (Bear-rol): regel FHOWTO_EARLY_BEAR_PULL_FMT
zolang je geen Faerie Fire hebt, FHOWTO_EARLY_BEAR_RAGE zolang je geen Enrage hebt (regels, geen stappen: Wrath en Maul
delen toets 1); ORDER_EXTRA DRUID + Bash (INTERRUPT, alleen Bear). Bear-rol "Beginner mistakes" + regel over wisselen
("ruim de helft van je basismana", Sparring). 8 talen (mh-writer, niet nagekeken). Offline bear_test (sessie 844fe08b)
level 10/11/12/14/16/18/20, beide indelingen: zoals bedoeld; 18+ rij ongewijzigd. Robs "mana komt in beervorm terug": NIET
gemeten (ronde B: overgenomen) → weggelaten; meting voor Rob voorgesteld via Sparring.

## ▶▶▶ 30 nov (Bouwchat 30-11): Blacksmith Hammer "koop 1×" in de route + Druid heal-knop C kapot (`/reload`; geen tag)

**Hamer** (Rob via Sparring, Notion-bord: *"toevoegen dan"*). `tools/forever_skillroute.py`: een tool-categorie die je
koopt (een item dat niemand maakt; GEMETEN 162 = 5956) krijgt een stap `b<item>:<items>` vlak vóór de eerste stap die hem
vraagt (vóór diens leer-regel). GEMETEN: Blacksmithing vóór 2666 (skill 45), Engineering vóór 3922 (30); items die tellen
5956/260811/285280/285281 = precies de `have`-lijst van de Find-categorie "hammer" (`ForeverVendors.lua:34`). Nieuwe
controle in `--report` OK; andere routes ongewijzigd. `ForeverSkillup.lua`: `b` in RouteSteps/RouteText/RouteSimple;
verkoper = eerste rij van de Find-categorie met dat item (`ToolSeller`), ook voor de knop "The way to …". 4 keys
FSROUTE_BUY_FMT/_NOW_BUY_FMT/_BUY_WHY/_THEN_BUY_FMT in 7 talen (de/es/fr/pt/ru mh-writer, niet nagekeken). Offline
`toolroute_test.lua` 12/12, 9 bestanden compileren.

**Druid heal-knop C — FOUT, zit in 5.13.0** (Rob, Notion 07:31 UTC: *"Nee hij doet healing toch, wat ook op c staat
natuurlijk, maar dat duurt te lang midden in een gevecht"*). GEMETEN in Forever `WTF/…/<zijn Druid>/macros-cache.txt`:
"MH C" = `/cancelform [bonusbar:3][bonusbar:1/2]` + `/cast [bonusbar:3,@player] Rejuvenation; [bonusbar:1/2,@player]
Rejuvenation; […nobonusbar:1/2/3] Healing Touch` (zoals bedoeld). AFGELEID: na /cancelform ziet de /cast-regel in Forever
al "geen vorm" → Healing Touch (de bouw nam het omgekeerde aan, NIET gemeten, `ForeverBlock.lua:635`). Test T1/T2 voor Rob
via Sparring gevraagd (T1 = `/cancelform` + `/run print(GetBonusBarOffset(), GetShapeshiftForm())`; T2 = `/cast [@player]
Rejuvenation` in Bear Form: één druk uit de vorm + Rejuvenation?). Reparatie hangt daarvan af: T2 ja → /cancelform weg;
T2 nee → keuze Rob (advies: C in een gevecht altijd Rejuvenation).
✅ GEREPAREERD (zelfde dag): Rob op T2 (level 19, Bear Form), via Sparring: *"ja dat werkt"*. T1 GEMETEN door Rob (2e
poging, met /run): *"hij geeft trouwens dan T1 0 0"* = na /cancelform ziet dezelfde druk al geen vorm meer (de oorzaak). `ForeverBlock.lua` BodyRaw: geen /cancelform meer, C =
`/cast [bonusbar:3,@player] Rejuvenation; [bonusbar:1/2,@player] Rejuvenation; [nobonusbar:1/2/3] Healing Touch` (Forever
haalt je zelf uit de vorm). `ForeverHowToPlay.lua` LiveNow leest de vormen nu uit de `[<vorm>,@player]`-stukken. Offline
heal_test (sessie 844fe08b) 48 gevallen: 0× /cancelform, 0 ERROR, heal-tip 10× (gelijk aan 29 nov). Bestaande macro's
worden bij SPELLS_CHANGED (o.a. /reload) herschreven (AFGELEID). Open: Robs vraag "kan ik met deze ene knop weer in
beer vorm?" — opties bij Sparring, niet gebouwd.

**`/mh order hp` = VERKLAARD, niets gebouwd** (Rob via Sparring: *"doe maar"*). GEMETEN: Forever-SV `foreverHpProbe` 3×
secret=true (1× buiten gevecht). Blizzards Forever-API-docs (Gethe wow-ui-source `forever`, UnitDocumentation.lua; scratch
`hp_doc.py`, sessie 844fe08b): UnitHealth `SecretReturns = true` (altijd, ook buiten een gevecht; live gelijk),
UnitHealthMax alleen `SecretWhenUnitHealthMaxRestricted`, UnitHealthPercent ook `SecretReturns`. De probe klopt (OR van de
twee). Geen andere addon (in Forever alleen Details' `issecretvalue`, die geeft false). Gevolg (AFGELEID): een "weinig
leven"-regel kan MH niet zelf beslissen; alleen tonen (balk/kleurcurve) zou kunnen — nieuw onderzoek, alleen op Robs vraag.

## ▶▶▶ 30 nov (Bouwchat 30-11): nachtcontrole C2 "item 1" (ForeverClassVendors.lua:182) = loos alarm, GESLOTEN

Rob (Notion-bord, via Sparring 30-11): *"Kijk na en als loos alarm sluit dit topic dan"*. GEMETEN: `local tier, item = 1,
list[1] and list[1][1]` geeft in Lua de 1 aan `tier`; `item` = `list[1][1]`, een echt item-id uit FOREVER_AMMO. Het
C2-patroon `\bitem(?:ID|Id)?\s*=\s*(\d+)` (`tools/data_check.py:49`) leest de tekst "item = 1". Het stond ook als Forever-item
"1" in `Modules/SelftestData.lua` (dus ook in `/mh selftest`). Gesloten door de regel te splitsen (`local tier = 1` /
`local item = …`, gedrag gelijk) + `run data_check --emit`: item 566 → 565, `run data_check` C2: 0 nakijken. NACHTCONTROLE.md
en REGIE.md niet aangeraakt (eigen schrijvers); de nachtcontrole van 1 dec hoort 0 te zeggen.

## ▶▶▶ 30 nov (Bouwchat 30-11): Forever beroepen — een tool (rod) maar 1× maken (`/reload`; geen tag)

Opdracht van Sparring 30-11, Robs woorden op "mag ik dit naar de bouwchat sturen?": *"klinkt goed"*. Bron: mh-research-
rapport 30 nov (video Enchanting 1-300). GEMETEN vóór: `ForeverSkillRouteData.lua` had m7421>7, m7795>130, m13628>180,
m13702>220 (Runed Copper/Silver/Golden/Truesilver Rod als skill-stap; ~36 parels, rods BoP).
- `tools/forever_skillroute.py`: een recept dat een tool maakt (ItemSparse.TotemCategoryID > 0) is nooit een skill-stap.
  Twee passes: eerst zonder tools, dan de tools die de stappen vragen (SpellTotems; plus tools die nodig zijn om die te
  maken) als nieuwe stap `o<spell>:<item>/…` op het leermoment; een stap stopt waar zo'n tool leerbaar wordt. Een tool-
  categorie met een item dat niemand maakt = kopen (Blacksmith Hammer 162; Forever heeft ook een gemaakte hamer 1317963 rond
  195, die nemen we dus NIET). De items achter `:` tellen allemaal als die tool (TotemCategory type + masker: rods 1/3/7/15,
  Truesilver telt als Copper; Runed Arcanite Rod 16207 ook). Controles in `--report`: Enchanting maakt de 4 rods 1×, geen
  rod als stap, haalt 300, Truesilver telt als Copper; elke stap heeft zijn tool vóór zich. Alle OK.
- GEMETEN na (zelfde schatting als in het spel, scratch `tool_cost.py`, sessie 844fe08b): Enchanting parels 36 → 2,
  rods-materiaal 48 → 4, gewone crafts iets meer (Inferior Stamina 16 → 22, Greater Magic Wand +9, Strength 6× op 200-205).
  Engineering: Arclight Spanner 1× op 50 (stond er eerst niet in), Gyromatic Micro-Adjustor 16× → 1× (op 175); 185-195 nu
  Explosive Sheep 4×, Advanced Target Dummy 4×, Big Iron Bomb 6× (60 Steel Bar minder; nieuw 16 Heavy Leather, 18 Iron
  Bar, 4 Gyrochronatom). Tussenvraag over Engineering ligt bij Sparring (mijn advies: zo laten). Alchemy, Blacksmithing,
  Leatherworking, Tailoring, Cooking, First Aid: route byte-gelijk.
- `ForeverSkillup.lua`: RouteSteps leest `o`; HaveTool (bags + bank); RouteText "Make X once…" (weg zodra je hem hebt),
  RouteSimple "Now: make X once" / "Then make X once"; Next step (`Surest`) slaat tool-recepten over (TOOL uit de routedata).
  4 nieuwe keys FSROUTE_ONCE_FMT/_NOW_ONCE_FMT/_ONCE_WHY/_THEN_ONCE_FMT in enUS, nlNL, ForeverClassQuests de/es/fr/pt/ru
  (mh-writer; zelf vertaald, niet nagekeken; woord "tool" GEKOZEN, niet gemeten in de client).
- Offline getest (scratch `toolroute_test.lua`, sessie 844fe08b): 9/9 OK (skill 1 zonder rods, 120 met alleen Copper,
  250 met Truesilver = geen rod-regel, Next step op 150 geen rod, Engineering spanner + adjustor 1×). Lint 0 HARD.
  ⚠️ AFGELEID: dat Next step op 150 vóór de fix een rod koos (de test bewijst alleen dat hij het nu niet doet).
- NIET gedaan (Rob: later): verkoper-recepten, disenchant als eerste stap, kampspullen, Legacy-punt op 150/225/300. Ook niet:
  de route zegt niet dat je een Blacksmith Hammer moet kopen (Engineering/Blacksmithing hebben hem nodig) — kandidaat.
- Open uit de ochtendronde: Zygor Forever heeft een nieuwe Horde-gids Krol'dok Stronghold Quests; MH heeft daar alleen
  Alliance (`ForeverDungeonQuestsData.lua` KROLDOK). Kandidaat, niet begonnen. 12.1.7 1 dec (VS) / 2 dec (EU): draaiboek.

## ▶▶▶ 29 nov nacht, laat (Bouwchat 29-11 (2)): Druid heal-knop op C, Ferocious Bite naar X (`/reload`; geen tag)

Rob via Sparring: optie B *"En inderdaad, de healgroep op C, optie B."*, daarna optie A *"Ja, ik volg je advies."*
(Shift-C VERVALT). `ForeverBlock.lua` BodyRaw: nieuw veld `def.formHeal` (in SKIP_FIELD): in een vorm zonder eigen spell
op die toets `/cancelform [bonusbar:…]` + `[…,@player] Rejuvenation`; base blijft Healing Touch. `ForeverBlock_Druid.lua`:
C = formHeal Rejuvenation (12x4: bear Frenzied Regeneration blijft, dus Bear vanaf 36 = FR), X cat = Ferocious Bite (beide
indelingen; de kat verliest daar alleen Nature's Grasp). "Tweede druk terug in de vorm" kan NIET samen met "caster C =
Healing Touch" (AFGELEID: een macro ziet niet of je net uit je vorm kwam) → optie A: nog eens C = Healing Touch, terug met
Ctrl-1/Ctrl-2. `ForeverHowToPlay.lua`: LiveNow `out.formHeal` (uit de eigen /cancelform-regel), EarlyBlock regel
FHOWTO_EARLY_HEAL_FORM_FMT voor Bear/Cat + tooltip (FHOWTO_EARLY_HEAL_GROUP/_WEAK_FMT/_FR_FMT, Situ `tip`), Bear met FR =
"Low on health? FR (key)"; teksten "Ferocious Bite (**C**" → X in 8 talen. Nieuwe keys in enUS, nlNL, ForeverClassQuests
de/fr/es/pt/ru (zelf vertaald, niet door een moedertaalspreker nagekeken; Wut/Ira/Raiva/Rage zoals de packs al zeggen).
GEMETEN offline: macro's per level/rol/indeling (scratch heal_test, sessie d39f29b7: 151-162 tekens), 1440 schermpjes
vóór/na: 31 anders, alleen DRUID (21 Cat oude heal-regel → nieuwe, 10 Bear nieuw, 17 Ferocious Bite C→X). Lint 0 HARD.
⚠️ AFGELEID, niet gemeten: dat `/cancelform` + `/cast Rejuvenation` in Forever in één druk werkt → TESTLIJST.
✅ Daarna ook Enrage (Q) als stap 1 van de Bear-volgorde (Rob via Sparring, na zijn test: X kost Rage, na het wisselen heb
je niets). GEMETEN Wowhead Forever-tooltips 29 nov: Enrage 5229 level 12, 1 min cooldown, 10 Rage meteen + 20 in 10 s,
-27% basis-armor in Bear Form (de "Beginner mistakes"-regel blijft: niet als je harde klappen krijgt); Demoralizing Roar
10 Rage, Maul 15 Rage; Faerie Fire 770 kost 55 mana; Bear Form 55% basismana. Gekozen: stap in de volgorde, niet een
situatieregel, want 1 min cooldown = bijna elk gevecht klaar. Stap 1 noemt geen andere spell (de rij sorteert op de eerste
plek in de tekst). Q = Enrage in beide indelingen. 8 talen (mh-writer). Snap: Bear 12-17 "Enrage → Demoralizing Roar →
Maul", vanaf 18 met Faerie Fire na Enrage; alleen DRUID.
✅ Daarna de drink-knop (Rob: *"Ja, doe die knop ook maar voor Carola. En kunnen we die macro standaard in onze macro's
zetten"*): `ForeverMacros.lua` DEFS-rij `drinkcall` ("MH+ Drinking", auto, niet voor WARRIOR/ROGUE via `noClass`) =
`/mh macros drink` + `/use [nocombat] item:<beste water>`. De melding (FMAC_DRINKCALL_MSG, 7 packs) gaat via DrinkCall:
raid → party → say, met terugvallen, want IsInGroup/IsInRaid staan NIET in Blizzards Forever-API-docs (GEMETEN,
wow-ui-source forever 1.60.1 PartyInfoDocumentation; C_ChatInfo.SendChatMessage wel). Offline getest (scratch drink_test,
sessie d39f29b7): 4 kanaalgevallen goed, 55 tekens, Warrior zonder rij. NIET in het spel.
✅ Fable-controleronde vóór 5.13.0 (2 helpers, Fable, alleen lezen; Robs go via Sparring met deze voorwaarde). Code,
gerepareerd: (1) ShortSitu knipte 9/19 ruRU-labels af (fullwidth "？" in een byte-set) → `^(.-%?)`; (2) ForeverTrainer
KeyFor telde `formHeal` mee (Rejuvenation "op C") → overgeslagen; (3) [?] bij writ-/reagent-regels opende "Profession
tools" → `item(..., wiw)` WRITS/REAGENTS; (4) writ-venster "Show the way" zei altijd "other continent" → eerst de Find-rij
(`go()`), yield-test op de terugval. Teksten, gerepareerd (mh-writer, 7 talen): Keep on-zin ("zet het opnieuw aan als het
weg is"; Lightning Shield/Battle Shout lopen af), Resurrection Sickness "tot 10 minuten (korter op laag level)" + "geen
Sickness bij teruglopen", Druid-beginnersfout noemt C, Nature's Grasp weg uit "werkt in een vorm", knopnaam in
FWRIT_SW_DESC (nl Wijs de weg; de/fr/es/pt/ru eigen FVEND_TIP_WAY), es geen vosotros in de drinkmelding, ru "смотритель
стойл" (GEMETEN npc 10050), "The Great Outdoors" in de/fr/es/pt/ru (GEMETEN quest 95998; esMX niet gemeten, blijft
Engels), pt/es "saia/sal primero", es/pt cajón/caixote, fr "Après un ennemi tué", pt "Pouca mana". NIET gedaan (twijfel of
bewuste keuze, staat in het rapport): raidnamen en Ta'shkal in sommige packs weggelaten (niet gemeten), Fade-zin solo,
"Bane"-woord, fr Secourisme/Premiers soins, es "élite poco común", groupfinder-chat (INSTANCE_CHAT) voor de drinkmelding.
✅ RELEASE 5.13.0 voorbereid en getagd (Robs go via Sparring: *"Go voor een release."*): beide .toc 5.13.0,
Changelog.lua + CHANGELOG_5130_1..6, `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.13.0.md` (byte-gelijk GEMETEN), CHANGELOG.md,
SITE_SEIN (release-regel + 8 regels op "getagd"). Na de tag: Actions-run en CF-bestanden nameten (zie de commit hierna).
✅ 5.13.0 STAAT OP CURSEFORGE (GEMETEN CF-API 29 nov): 9887667 (12.x) en 9887706 (-forever, 1.60.1), Release; run
46258515258 groen; GitHub-release met beide zips. SITE_SEIN bijgewerkt.
OPEN hierna (Sparring 29-11): (2) Bear-opener 10-17 + kosten vormwissel (ronde B, dan tekst); (3) `/mh order hp` gaf 3× secret=true, ook
buiten gevecht: probe zelf nakijken, alleen melden.


## 📌 Ouder, maar nog niet af — staat in `docs/NEXT_SESSION_ARCHIVE.md`

De historie is afgesplitst (2 sep en 6 nov). Deze secties lezen daar nog als OPEN, dus ze
staan hier bij naam — een openstaand punt mag niet verdwijnen door oud te zijn.

⚠️ Bewust te ruim: de lijst kijkt alleen naar de kop. Is een punt af, zet een stukje van de
kop met de reden in `KNOWN_DONE` in `tools/split_handoff.py` en draai
`python "<repo>/tools/_probe.py" run split_handoff --reindex --write`. Niet met de hand
bewerken: dan loopt de lijst binnen een week uit de pas met het archief.

- ▶▶ VOLGENDE BOUWCHAT (21 nov, avond): nieuwe Forever-reeks "leren van Polestar/FlowUp" — punt 4 en 2 GEBOUWD, 1 = B, 3 rust
- ▶▶ VOLGENDE BOUWCHAT: Forever-overzicht "D" — stap 1 en 3 gebouwd; stap 2 wacht op Robs screenshots (20 nov, avond)
- ⏭️ VOLGENDE BOUWCHAT (Bouwchat 17-11 (3) draagt over; laatste commit 542715e, alles gepusht, geen release)
- ▶ OPEN OPDRACHT: `/mh selftest` + vensterlijst (opdracht 7, sparring-chat; Rob: "niks later", dus al op 11 nov)
- 🔜 OPEN na 28 okt (overdracht naar de bouwchat van 29 okt)
- 🔜 OPEN na 26 okt (overdracht naar de bouwchat van 27 okt)
- 🔜 OPEN na 23 okt (overdracht naar de bouwchat van 24 okt)
- 🌅 VOLGENDE CHAT EERST (stand eind 16 okt; bouwchat gearchiveerd door Rob)
- 🌅 16 okt — MORGEN EERST (Rob, 15 okt nacht: "onthoud dit dan kunnen we morgen verder")
- (verslag) 🔴 VOOR MORGEN — Venom Lancer Ori'kassi is geen rare maar een SCENARIO
- 🔴 9 sep — de weekly-vinkjes rusten op bewijs dat niets waard is (OPEN)
- 🆕 30 aug — waar komen onaangeleerde recepten vandaan? (OPEN)
- 🔵 OPEN 29 aug — de SMC-pin zet TWEE waypoints, plus één die niemand vroeg
- 💡 ROB-VERZOEK 19 AUG — "dit soort info moeten wij ook gaan bieden!!!"
- 🎯 MORGEN 19 AUG — PRIORITEIT: de EU-seizoensstart
- ⚠️ OPEN, en het raakt alle vertaalwerk
- 🌅 MORGENVROEG — twee dingen, en Rob brengt data mee
- 🔴 De grootste openstaande vraag (Rob, 11 aug)
- ⏳ Wacht op Rob

📌 Al het afgeronde werk staat in het archief; daar wordt niets meer aan
toegevoegd. Nieuwe regels horen bovenaan dit bestand.
