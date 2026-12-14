# Midnight Helper — waar we staan

## 🔴 VASTE REGELS TEGOED SPAREN — sinds 3 dec 2026 (elke bouwchat leest dit)

Rob via Sparring 03-12, letterlijk: *"ja doe 1 en 2 maar"*. Aanleiding, GEMETEN met session-report 26 nov-3 dec:
helpers 40% van alle tokens, mh-research alleen al 36% (gem. 18 mln tokens per opdracht); de rest vooral bouwchats die
groeien tot ~900k context (elke stap herleest alles; één beurt Bouwchat 02-12 = 1,26 mld = 16% van de week).
1. **Wissel rond 220-250k context, vóór het automatisch samenvatten (grens 300k, globale autoCompactWindow).** Werk
   deze handoff bij en laat de ingang ("Master-PC MH") je opvolger starten; Rob klikt Allow (geheugen
   successor-chat-via-ingang). NIET leunen op automatisch samenvatten. Rob via Sparring 03-12, letterlijk: *"Laat wat
   erop houden dat ik gewoon altijd even op de knop druk. Ik denk dat dat het meest veilig is, dat ze dan ook het meest
   compleet zijn."*
2. **Helpers kleiner inzetten.** Eén afgebakende klus per helper (bv. één class, niet vier). Ronde A feiten (id's,
   levels, prijzen, plekken) via `mh-research-a` (Sonnet, high; nieuw 3 dec); ronde B en tactisch advies (Wat druk je in,
   noodknoppen) blijven `mh-research` (Opus). Geef helpers alleen de bestanden/regels die ze nodig hebben, nooit
   "lees alles".

## ▶▶▶ 14 dec (Bouwchat 14-12) — de stand

🔥 **PORTIE 7 WARLOCK GEBOUWD (Bouwchat 14-12 (8))** — A + B per spec (6× `mh-research`), verslagen
   `docs/speltips_1217/RONDE_{A,B}_26{5,6,7}_*`. Geen FOUT in ronde A; wel bevestigde twijfels gebouwd. Volgende portie =
   8 Monk 268, 269, 270 (+ 269 S1 quiz-override).
   - ⚠️ Les (GEMETEN, PlayCards.lua r.33-35 + 638-667): de quiz pakt de LAATSTE {SPELL} van een stap, en bij een spell
     die 2x in de stap staat kiest hij zelf een andere die er 1x staat. Zet dat in elke A/B-opdracht.
   - Affliction 265: S2 Agony stond 2x (quiz vroeg daardoor Corruption) → Agony 1x en als laatste; HERO1 "best in
     dungeons" → "the best pick almost everywhere" + eerst tot 2 shards uitgeven (Icy Veins 30 nov); TERMS shards gaan
     buiten gevecht TERUG naar 3 (PowerType: midden 3, GEMETEN). AOE "up to about 10" bleef (B: Icy Veins 30 nov).
   - Demonology 266: S4 Power Siphon bij 2 of MINDER Cores, vóór Demonbolt (alle drie de gidsen); HERO1 "best this
     season" → "best on groups", HERO2 "best on one enemy"; TERMS idem. Niet gebouwd (B optie B, kan later): Power
     Siphon BOVEN Hand of Gul'dan zetten (gidsen eens). Open: Method zegt "4-5 shards sparen" vóór Tyrant midden in
     het gevecht, botst met HERO2 "2 or less" (voor welke hero: NIET GEMETEN).
   - Destruction 267: AOE Rain of Fire vanaf 5 (was 3 / 4 Hellcaller; Method talents 5 dec + Icy Veins 30 nov; Method
     rotatie 10 dec zegt 8+ voor Diabolist: NIET toegevoegd); S4 Shadowburn ook onder 20%; HERO-labels per aantal
     doelen; Ruination = {SPELL:434635}; Hellcaller: Malevolence na Wither. Shadowburn-gloed: overlay-rij 4888 (mask =
     Shadowburn AFGELEID) → TESTLIJST.
   - Vertaald: en/nl zelf, de/fr/es/pt/it/ru + esMX (3 sleutels die daar staan) via mh-writer; check_drift: precies
     deze 11 gedrift, --mark (77 taal-regels). Nog 15 `stampOnly` (GEMETEN). TESTLIJST "14 dec (Warlock-speltips)".

📚 **IDEE 8 GEBOUWD (Bouwchat 14-12 (8))** — library books voor elke class + 8 kleine gratis tassen, in de Extras-tab
   (opt-in, nooit in Doe dit nu; Sparring 14-12: bouwen zonder voorleggen, achteraf melden). Onderzoek A + B + namen:
   `C:\Users\RobHu\Tools\verhuizing\idee8_{library_tassen_A,library_tassen_B,namen}_2026-12-14.md`.
   - `ForeverClassQuests.lua`: blok "Small free bags" (na de Red Bag) met `FreeBag(...)` → CHAINS.ALL, key `fb_<naam>`,
     één gedeelde tekst FCQ_FB_BODY_FMT + notitie FCQ_FB_NOTE_*. Tassen: 2082 (1003, A), 1537 (151, A), 277332 (97253,
     beide), 918 (1486 Wailing Caverns, beide), 270017 (271 → 531, A, elite), 1729 (58, A), 3352 (470, A), 276891
     (96260, H). Niet: Captain Sander's Booty Bag (kistje, ~87%).
   - `ns.ForeverLibraryRow()` (boven ItemName): telt voltooide BOOK_QUESTS + volgende beloning (78150/79536/82208/84394 =
     10/20/25/35 boeken). Rij onderaan ForeverExtrasList, geen knop. Toont nooit "x van 40": 81951 bestaat niet op
     Wowhead Forever (B).
   - NPC/object-namen per taal GEMETEN (Wowhead Forever ?locale=; 2 fr, 3 de, 6 es, 7 ru, 8 pt, 11 esMX).
   - NIET GEMETEN: wie de beloningsquests aan de Horde geeft; inleveren 470/96260 bij dezelfde npc (AFGELEID).
   - Volgende: idee 7 (route-lijn boot/zeppelin), dan 9 (groot); portie 8 Monk ertussen.

⏭️⏭️⏭️⏭️⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (9)) — DE RIJ** (Bouwchat (8) wisselt om de context; alles gepusht
   t/m de commit die dit blok bevat; geen release). Klaar in (8): portie 7 Warlock (70fcc90), idee 8 library books +
   8 gratis tassen (3e5ab41); details in de blokken 🔥 en 📚 hieronder.
   1. Wacht op Rob/Sparring (NIET bouwen zonder Robs ja): Agility Ret/Enh (3b) en de tankprobe-uitslag (3c).
   2. Om en om: speltips-portie 8 Monk 268, 269, 270 (+ 269 S1 quiz-override) en de ideeën 7 (route-lijn
      boot/zeppelin), 9 (kaart per dungeon, groot). Bij een nieuw idee hoeft het niet eerst langs Sparring (Sparring
      14-12: Rob zei ja op alle 9); alleen langs Sparring als B het idee weerlegt of als iets vanzelf opduikt bij spelers.
   3. Werkwijze portie 7 werkte: 3× A tegelijk (`mh-research`, "~50 stappen"), na elk A meteen B; geef in de opdracht
      mee dat de quiz de LAATSTE {SPELL} pakt (en bij dubbel een andere). en/nl zelf, rest één mh-writer, check_drift
      --mark. Later (Sparring eens): Demonology Power Siphon boven Hand of Gul'dan zetten.
   4. Forever-packs (`Locales/ForeverClassQuests_*.lua`) worden NIET gelezen door `tools/locale_probe.lua` en niet
      gevolgd door check_drift (GEMETEN door mh-writer 14 dec): controleer daar zelf met een grep.

⏭️⏭️⏭️⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (8)) — DE RIJ** (Bouwchat (7) wisselt om de context; alles gepusht t/m
   de commit die dit blok bevat; geen release). Klaar in (7): idee 2 talentrand (ecba622), portie 6 Shaman (e37785b),
   idee 6 run-log (7c6edb3); details punten 3-5 hieronder.
   1. Wacht op Rob/Sparring (NIET bouwen zonder Robs ja): Agility Ret/Enh (3b) en de tankprobe-uitslag (3c).
   2. Om en om: speltips-portie 7 Warlock 265, 266, 267 en de ideeën 8 (Library books + gratis tassen-quests), 7
      (route-lijn boot/zeppelin), 9 (kaart per dungeon, groot). Werkwijze portie 6 werkte: 3× A tegelijk (`mh-research`,
      Opus, "~50 stappen"), na elk A meteen B; en/nl zelf, rest één mh-writer per klus; check_drift --mark <keys>.
      B-helpers lezen `docs/` NIET (hun regel): geef A's punten in de opdracht zelf mee.
   3. Lint-valkuil (GEMETEN 14 dec): een `local s` na een eerdere `("%s ..."):format(` in hetzelfde bestand geeft lint
      [6] vals HARD "calls s()". Gebruik een langere naam.

⏭️⏭️⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (7)) — DE RIJ** (Bouwchat (6) wisselt om de context; alles gepusht t/m de
   commit die dit blok bevat; geen release). Klaar in (6): AP-gewicht alle fysieke rollen (28b6306), idee 3 pijl naar
   ingang (bdf8fb0), idee 4 Tier 1-token (5d1bf65), portie 5 Priest (9ba7f53), idee 1 stille meting + Agility-onderzoek
   (60844b0). Zie de punten 1-3d hieronder.
   1. Wacht op Rob/Sparring: Agility Ret/Enh (3b; advies B klaar, NIET bouwen zonder Robs ja via Sparring) en de
      tankprobe-uitslag (3c).
   2. Om en om: speltips-portie 6 Shaman 262, 263, 264 en een idee: 2 (talentvenster laten oplichten), dan 6, 8, 7, 9
      (Notion-kaartje "Ideeën uit andere Forever-addons"). Les uit (6): mh-research-helpers lopen op 60 stappen vast →
      zet in elke opdracht "~50 stappen, schrijf je verslag ruim op tijd"; A-helpers niet naar `docs/` sturen (hun regel
      verbiedt het, ze lezen het dan toch niet).
   3. ✅ **Idee 2 GEBOUWD (Bouwchat 14-12 (7))** — gouden knipperrand om het volgende talent als de speler zelf het
      talentvenster opent (`ForeverTalentNext.lua`, eigen frame op UIParent, alleen geankerd aan Blizzards knop, poll 0,4 s
      alleen als PlayerSpellsFrame open is, niet in combat; zelfde schakelaar als de regel). PlayerSpellsFrame = GEMETEN
      (10 nov); `.TalentsFrame:GetTalentButtonByNodeID` = AFGELEID (retail-UI), terugval EnumerateAllTalentButtons; NIET
      GEMETEN in Forever. Diagnose `/mh talent glow` (+ `test`: 30 s zonder vrij punt), `/mh talent` noemt de rand ook.
      Geen tekst = niets te vertalen. TESTLIJST "14 dec (talentvenster)". Volgende idee: 6.
   4. ✅ **Portie 6 Shaman GEBOUWD (Bouwchat 14-12 (7))** — A + B per spec (6× `mh-research`), verslagen
      `docs/speltips_1217/RONDE_{A,B}_26{2,3,4}_*`. Volgende portie = 7 Warlock 265, 266, 267.
      - Elemental 262: geen FOUT. S2 quiz [2] = 470411 Flame Shock (vroeg keuzetalent Voltaic Blaze); HERO2 "button turns
        into Tempest" (geen overlay-rij, GEMETEN); W2 bij 6 s gaat ~0,6 s verloren (30% van 18 s); W3 "a lot" → "more
        than Lightning Bolt" (8 vs 6, GEMETEN). S1 "2 to 3 minutes" blijft (First Ascendant −60 s, B). Earthquake
        61882/462620 = keuzeknoop 80985 → CHOICE_TWINS in PlayCards.lua.
      - Enhancement 263: geen FOUT. HERO2: Hot Hand laat de Lava Lash-KNOP gloeien (overlay GEMETEN); Hot Hand, Primordial
        Storm, Windstrike nu tokens. Open: Surging Totem "every minute" (gidsen) vs DB2 cooldown 25 s → TESTLIJST.
      - Resto 264: S1/W1 de sterke totem duurt 15 s, de UPGRADE (buff 1267089) wacht een minuut en stapelt 2x (A+B FOUT);
        "Stormstream Totem" als gewoon woord weg; W2 Tidal Waves = {SPELL:51564}; HERO1 "best on Chain Heal" (Icy, B);
        AOE neutraal "Healing Tide or Ascendance, whichever you took"; quiz [1] = 5394 (vroeg 2x Riptide).
      - Vertaald: en/nl zelf, de/fr/es/pt/it/ru/esMX via mh-writer (van ons), check_drift --mark (11 sleutels, 77 taal-regels;
        vóór --mark waren precies deze 11 gedrift, GEMETEN).
      - Nog 18 `stampOnly` (GEMETEN, grep). Quiz-overrides 2x genoemd: nog 2 (269 S1, 1473 S4).
   5. ✅ **Idee 6 GEBOUWD (Bouwchat 14-12 (7))** — run-log per dungeon, onderaan `ForeverDungeonGuide.lua` (blok
      "Your runs here" in de bazengids; `ns.db.foreverRuns[GUID][map]`, max 20 runs, `cur` = lopende run). Start bij
      binnenkomen (guide-map via ForeverCurrentDungeonMap of GetInstanceInfo-id), zelfde run als je binnen 30 min terug
      bent. "Volle run" = laatste niet-rare baas van de (vleugel van de) gids dood: ENCOUNTER_END (NIET GEMETEN in
      Forever) of UnitIsDead op target/focus/boss1-5 met die npc. XP zoals ForeverXPRate, geld = uit − in. Teksten
      FDG_RUNS_* in en/nl/de/fr/es/pt/ru (zelf vertaald; itIT valt terug op en zoals de rest van FDG). Diagnose
      `/mh bosses runs` (+ reset). TESTLIJST "14 dec (run-log)". Volgende: portie 7 Warlock, dan idee 8.

⏭️⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (6)) — DE RIJ** (Sparring 14-12 (2); Bouwchat (5) wisselt om de context).
   Klaar in (5): addon-wachter (buiten de repo, `C:\Users\RobHu\Tools\addon_watch\`, Taakplanner dagelijks 07:15),
   beer-AP (8e1c0d6), portie 4 Hunter (d7560cb), idee 5 deelknop (zie hieronder). Gepusht t/m d7560cb; idee 5 in de
   commit die dit blok bevat. Geen release.
   1. ✅ **AP-gewicht per fysieke rol GEBOUWD (Bouwchat 14-12 (6))** (Sparring-keuze a; vaste ja op bevestigde fouten).
      Ronde A + B, verslagen `docs/forever/AP_GEWICHT_{STR,AGI}_{A,B}_2026-12-14.md`; waar ze verschillen volgt de bouw B.
      `minor` in `ForeverMainStats.lua`: WARRIOR (ook Prot: `TANK.WARRIOR` is alleen tekst, GEMETEN — alleen
      ForeverDoNow leest ForeverTankStatDef) / PALADIN + Ret / SHAMAN + Enh AP 0,45; ROGUE 0,5; DRUID klasse + kat 0,4;
      HUNTER AP 0,35 + RANGED_ATTACK_POWER 0,35; Survival AP 0,4 + ranged 0,05. Gewone AP geeft in Forever ook ranged AP
      (B: enchant-spells 9136/15807 aura 99 én 124, GEMETEN in DB2; betekenis AFGELEID; forumtest 17 nov). Nieuwe
      STAT_KEY RANGED_ATTACK_POWER (GlobalStrings 19874 GEMETEN; GetItemStats vult hem = NIET GEMETEN). TESTLIJST
      "14 dec (Attack Power telt mee)".
      ⚠️ Open (B STR punt 5, naar Sparring): Ret/Enh `AGILITY = 0.2` staat nu onder AP 0,45; alle bronnen zetten Agility
      boven AP. Bestaande waarde (6 dec, Robs "alles ja"), niet aangeraakt.
   2. ✅ **Idee 3 GEBOUWD (Bouwchat 14-12 (6))** — dood in een dungeon/raid: pijl naar de ingang. `ForeverTravel.lua`:
      PLAYER_DEAD onthoudt GetInstanceInfo's instance-id (`ns.db.foreverDiedIn`, blijft over een /reload); als geest
      buiten en het lijk NIET leesbaar → ingang uit `ns.FOREVER_DUNGEONS` + `ns.FOREVER_RAIDS` (zelfde `map`;
      meerdere ingangen = dichtstbijzijnde). Een leesbaar lijk wint altijd. Vóór release binnen: regel "je verschijnt
      buiten". Nieuwe teksten FDEATH_ENTRANCE*/FDEATH_INSTANCE_RELEASE/FDEATH_ARROW_ENTRANCE in en/nl/de/fr/es/pt/ru
      (zelf vertaald; itIT heeft geen FDEATH, valt terug op en). NIET GEMETEN: wat C_DeathInfo daar echt geeft →
      `/mh ghost` print nu "died in" + "corpse position here"; test `/mh ghost test rfc`. TESTLIJST "14 dec (dood in een dungeon)".
   3. ✅ **Idee 4 GEBOUWD (Bouwchat 14-12 (6))** — Tier 1-token: waar inleveren. Ronde A + B
      (`docs/forever/TIER1_TOKENS_{A,B}_2026-12-14.md`, eens): Onyxia-helmtokens → Loren Ravenlock (npc 268044), Mount
      Hyjal 68.6, 47.6 (uiMap 2482 GEMETEN), quests 98970/98974/98969, + Eye of Blackhand 285808 + Eye of Drakkisath
      285868 (Upper Blackrock Spire). Grijze regel onder elk token in de raidgids (`turnIn` in ForeverRaidGuideData.lua,
      `TurnInText` in ForeverDungeonGuide.lua; FDG_TURNIN_FMT en/nl/de/fr/es/pt/ru). NPC-naam per taal: de/fr/ru GEMETEN
      (Wowhead Forever), es/pt Engels (geen vertaling daar). NIET GEMETEN: factie (geen factie in de zin), helm per class.
      Open, later: schouder/borst/laarzen-tokens (Hyjal; quests 99004/98979/98981, 99020/99025, 99042/99039/99036, ook
      bij Loren, B) staan nog niet in MH's lootlijst; handen/benen: geen bron.
   3c. ⏳ **Idee 1 tank-alarm: stille meting GEBOUWD (Bouwchat 14-12 (6))** — `/mh threat tankprobe` (ForeverThreat.lua):
      30 s elke seconde alle nameplate1-40: aanvalbaar, in combat, UnitDetailedThreatSituation("player", plate) ok /
      secret / nil / error, en plate-target = jij? Tellingen + 30 voorbeelden in `ns.db.foreverTankProbe`, samenvatting
      in chat. Wacht op Robs meting in een dungeon (TESTLIJST "14 dec (tank-alarm: eerst meten)"); daarna pas bouwen.
      Volgorde daarna (Sparring 14-12 (2)): idee 2, 6, 8, 7, 9.
   3b. ⏳ **Agility Ret/Enh GEMETEN, wacht op Rob via Sparring** (Sparring 14-12 (2): *"zet het in de rij en laat het
      nameten (A+B), maar BOUW het niet zelf"*). Verslagen `docs/forever/AGI_RET_ENH_{A,B}_2026-12-14.md`. Advies B (naar
      Sparring gestuurd): Ret 0,2 → 0,7 vast; Enh 0,2 → 0,3 onder level 30, 0,6 vanaf 30 (level-trap zoals BEAR_LOW/HIGH).
      Bij bouwen ook de commentaarzin "+2 Strength beats +4 Agility" (SHAMAN-rij) aanpassen.
   3d. Drift: CODEX_VENOMSTONE_BODY, FWIW_POISONS_B, GEARLADDER_FOOT, MBUFF_EUI_OVERLAP_HINT waren al vertaald
      (mh-writer; steekproef GEMETEN); alleen check_drift --mark. ⚠️ Blinde vlek: FWIW_POISONS_B staat in de
      ForeverClassQuests_*-packs, die check_drift niet volgt ("onvertaald, niet gemarkeerd").
   4. Daarna om en om: speltips-portie 5 (Priest 256, 257, 258 + 258 S3 quiz-override) en een idee (1 meten, 2, 6, 8, 7,
      9; lijst op Notion-kaartje "Ideeën uit andere Forever-addons"). Elk idee: IDEEEN, TESTLIJST, `/mh`-diagnose, alle
      talen. Echte keuzes kort naar Sparring met advies.

⏭️⏭️⏭️ **VOOR DE OPVOLGER — SPELTIPS: DE 37 ANDERE SPECS NAKIJKEN** (Rob via Sparring 14-12, letterlijk: *"1c en 2 ja"*;
   1c = eerst de stempel, dan nakijken). ✅ Stempel GEBOUWD: de 37 kaarten hebben `why = { …, interface = 120107,
   stampOnly = "2026-12-14" }` (PlayCards.lua) = stempel ZONDER controle. `/mh playcards check` telt en noemt ze ("stamp
   only, still to recheck: N"). Bij elke nagekeken kaart: `stampOnly` weghalen, `checked` = datum, bronregel bijwerken.
   Aanpak per portie = de proef hieronder: per spec ronde A + ronde B (`mh-research`, Opus; tactisch advies), max 3
   tegelijk, NIET `_probe.py` als er meer helpers lopen (B mag hem als enige). Verslagen `docs/speltips_1217/`.
   Bevestigde fouten bouwen (vaste ja), niet-gemeten beweringen eruit, vertalen via mh-writer, check_drift --mark, lint.
   Eén à twee porties per bouwchat, wissel volgens de 3-dec-regel. Volgorde (portie → specs):
   1. ✅ Mage 62, 63, 64 (Bouwchat 14-12 (3); zie hieronder) · 2. ✅ Warrior 71, 72, 73 (Bouwchat 14-12 (4)) · 3. ✅ Druid 102, 103, 104, 105 · 4. ✅ Hunter 253, 254, 255 (Bouwchat 14-12 (5)) ·
   5. ✅ Priest 256, 257, 258 (Bouwchat 14-12 (6)) · 6. Shaman 262, 263, 264 · 7. Warlock 265, 266, 267 · 8. Monk 268, 269, 270 ·
   9. Demon Hunter 577, 581, 1480 · 10. Evoker 1467, 1468, 1473 · 11. Paladin 66, 70 + DK 250, 251 ·
   12. Rogue 259, 261.
   Ook gedaan op "2 ja": Soul Reaper (343294) + Reaping (377514) achter Unholy S2, quizAnswer [2] = Putrefy. En de
   quiz (vaste ja): een spell die in de vraag zelf staat is geen fout antwoord meer (Holy Paladin S3 bood Eternal
   Flame aan als fout, terwijl het voor Herald de knop IS).

✝️ **PORTIE 5 PRIEST GEBOUWD (Bouwchat 14-12 (6))** — A + B per spec (6× `mh-research`), verslagen
   `docs/speltips_1217/RONDE_{A,B}_25{6,7,8}_*`. Volgende portie = 6 Shaman 262, 263, 264.
   - Disc 256: alle teksten OK. Quiz S2 vroeg Void Shield 1253593 (30 s knopwissel van 17, geen bekende spell → stil
     overgeslagen, AFGELEID) → quizAnswer { [2] = 17, [3] = 47540, [4] = 585, AOE = 194509 }. HERO2 Oracle blijft (Icy +
     Method tegen Wowhead 13 okt).
   - Holy 257: HERO1 Surge of Light op Prayer of Healing alleen met Spiritwell 1247178 (keuzeknoop met Realized
     Potential; Method 10 dec: Spiritwell voor raid) → "Took {SPELL:1247178}? Then spend…". Quiz [3] = 2061 (vroeg het
     passieve talent 109186).
   - Shadow 258: S3 noemde 335467 2x (quiz-override, de 258 S3 van de lijst) → 1x, alle talen. HERO1 "cast it if
     {SPELL:335467} is on the target" (Icy + Method letterlijk). TERMS blijft (PowerType INSANITY RegenCombat 0, GEMETEN).
   - Vertaald: alles zelf (en/nl/de/fr/es/pt/it/ru; esMX heeft deze sleutels niet), check_drift --mark (21 taal-regels).
   - Nog 21 `stampOnly` (GEMETEN). Quiz-overrides 2x genoemd: nog 2 (269 S1, 1473 S4).
   - ⚠️ check_drift toont 4 andere gedrifte sleutels die NIET van deze portie zijn: CODEX_VENOMSTONE_BODY,
     FWIW_POISONS_B, GEARLADDER_FOOT, MBUFF_EUI_OVERLAP_HINT (+ nlNL 1 extra). Niet aangeraakt.

🤝 **IDEE 5 GEBOUWD: "Share with group" in het dungeonquest-venster (Bouwchat 14-12 (5))** — idee 5 van de 9
   Forever-ideeën (Rob via Sparring 14-12: *"Ehm, alle 9"*; alleen ideeën, niets overnemen). `ForeverDungeonQuests.lua`
   ShareState/PushOne/ShareNow: quests met status "log" van deze dungeon, IsPushableQuest als die er is, één per 1,5 s
   (AFGELEID). API-namen (SetSelectedQuest/SelectQuestLogEntry + QuestLogPushQuest) = kandidaten uit andere addons, NIET
   gemeten → knop controleert `type(...)`, diagnose `/mh dungeons quests check` regel "share:". Teksten in alle
   Forever-talen (FDQ_SHARE_*; itIT valt terug op en, zoals de rest van FDQ). TESTLIJST "14 dec (dungeonquests delen)".

🏹 **PORTIE 4 HUNTER GEBOUWD (Bouwchat 14-12 (5))** — A + B per spec (6× `mh-research`), verslagen
   `docs/speltips_1217/RONDE_{A,B}_25{3,4,5}_*`. Volgende portie = 5 Priest 256, 257, 258 (+ 258 S3 quiz-override 335467!).
   - BM 253: WAOE Wild Thrash raakt rond de PET (tooltip "within 10 yds", A+B); W1 "(Scent of Blood talent)"; HERO2 "do
     not let Kill Command sit at 2 charges" (B, Method 3 dec). S1 "about every 30 seconds" klopt (The Beast Within
     231548 −60 s; 50/50 M+-spelers, B). W4 Killer Cobra blijft (waar, zelden gekozen; Sparring 14-12 (2): laten staan).
   - MM 254: AOE noemde 257620 2x → quiz vroeg stil Rapid Fire (B: code 626-642); nu 1x. W1 Volley: alleen Aimed Shot +
     Rapid Fire stuiteren (Trick Shots 257621). HERO1 Moonlight Chakram = {SPELL:1264949} (GEMETEN 12.1.7); "best this
     season" + "5 seconds" blijven (A: Icy Veins 30 nov; B kon Icy niet lezen).
   - SV 255: S3 Wildfire Bomb "before it reaches 2 charges" (alle 3 gidsen) → quiz [3] vraagt nu Wildfire Bomb. HERO1
     Sentinel's Mark heeft geen overlay-rij (niet "lit up"); HERO2 Stampede = volgende Kill Command na Takedown. A's
     FOUT op S4/W4 (Raptor Swipe) weerlegd door B: Icy Veins 30 nov "Every 2nd Raptor is a Swipe".
   - Vertaald: alles zelf (en/nl/de/fr/es/pt/it/ru + esMX 255 HERO1/2), check_drift --mark (63 taal-regels).
   - Quiz-overrides 2x genoemd: nog 3 (258 S3, 269 S1, 1473 S4). Nog 24 `stampOnly` op kaarten (GEMETEN, grep `why = {…stampOnly`).

🐻 **BEER: ATTACK POWER TELT NU MEE (Bouwchat 14-12 (5))** — Sparring 14-12, na een idee uit de changelog van Forever Coop
   (geen bron). GEMETEN (DB2 Forever 1.60.1.71346): 285 items met item-stat 38 (attack power), 20 ranged AP, 0 feral AP.
   ForeverQuestHint las AP niet. Nu: `STAT_KEY.ATTACK_POWER` (sleutel GEMETEN in GlobalStrings; dat GetItemStats hem
   vult = AFGELEID → TESTLIJST) en de beer-rij `minor.ATTACK_POWER = 0.225` (halve Strength; Method Feral Tank 11 dec).
   Andere rollen: ongewijzigd. Verslag `docs/forever/BEER_ATTACK_POWER_A_2026-12-14.md`.
   ⏭️ **OPEN (Sparring 14-12 (2): keuze a):** AP-gewicht per fysieke rol (Warrior, Rogue, Hunter, Ret, Enh, kat) meten
   met mh-research-a + mh-research B, daarna bouwen; rol zonder bron = geen oordeel bij AP op een item (terugval b).

🌳 **PORTIE 3 DRUID GEBOUWD (Bouwchat 14-12 (4))** — A + B per spec (8× `mh-research`, zonder `_probe.py`), verslagen
   `docs/speltips_1217/RONDE_{A,B}_10{2,3,4,5}_*`. Volgende portie = 4 Hunter 253, 254 (+ 254 AOE quiz-override!), 255.
   - Balance 102 (6 FOUT bij B): {SPELL:1233346} = "Solar Eclipse" (DB2) stond overal voor gewoon Eclipse; Elune's
     Chosen komt alleen in Lunar. IDEA/S3/W3/HERO2/TERMS nu 1239669 "Eclipse" (passief talent, zelfde icoon), W1/TERMS
     noemen 1233346 + 1233272. S2 "renew just before Eclipse; inside it, only if one fell off". NIET GEMETEN: of
     1239669 goud is (IsPlayerSpell) → TESTLIJST.
   - Feral 103: S1 Incarnation = keuze tegen Convoke (TraitNode 82114), neemt Berserk-knop over; Berserk 1x → quiz [1]
     werkt. S2/W2 Feral Frenzy on cooldown, binnen Tiger's Fury als beide klaar. HERO1 Ravage = {SPELL:441591}.
   - Guardian 104: HERO1 "Maul (or Raze) sometimes turns into {SPELL:441605}… Use it soon" ("lights up" niet gemeten).
   - Resto 105: S1 Lifetreading → {SPELL:1217941}; quizAnswer[2] = 18562 (was talent 392302); WAOE "several".
   - Unholy 252 S1: tweede Dark Transformation → "your big moment" (quiz [1] werkt nu).
   - Niet gebouwd: Resto Everbloom, HERO1 "best for raids" (B: botst met gidsen), Feral/Incarnation-naam op de kaart
     (Expand zoekt geen vervangende spell; codepunt, niet gewogen).
   - Vertaald: en/nl zelf, Resto + Unholy zelf in alle talen, 102-104 via mh-writer (van ons). itIT 103/104 HERO1
     vrouwelijk voornaamwoord: itIT-clientnaam van Ravage NIET gemeten.
   - Nog 27 `stampOnly` (GEMETEN). Quiz-overrides 2x genoemd: nog 4 (GEMETEN, scratch quizscan.py): 254 AOE, 258 S3,
     269 S1, 1473 S4.

⚔️ **PORTIE 2 WARRIOR GEBOUWD (Bouwchat 14-12 (4))** — A + B per spec (alle 6 `mh-research`, Opus, zonder `_probe.py`;
   DB2-csv's direct uit de cache gelezen), verslagen `docs/speltips_1217/RONDE_{A,B}_7{1,2,3}_*`. Geen enkele FOUT.
   Gebouwd: Arms S1 (Colossus Smash on cooldown, niet wachten op Avatar; alleen B, GEMETEN in Icy Veins + Method
   "on cooldown", mijn keuze onder de vaste ja) + WAOE ("next few" weg: 12 klappen/30 s, 18 met Improved Sweeping
   Strikes, DB2); Fury HERO1 (Bladestorm when ready, early in Recklessness best; A+B); Prot W1 (zin "pressing it while
   still up adds the time on" eruit: alleen 7.2.5-bronnen, NIET gemeten voor 12.1.7; TESTLIJST vraagt Rob het te
   testen) + W4 ("use Execute instead"; Execute met 20 Rage zwakker dan Revenge, AFGELEID uit tooltips). Bronregels
   Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct (Wowhead NIET bijgewerkt voor 12.1.7). `stampOnly` weg bij
   71/72/73; nog 31 te gaan (GEMETEN, grep). quizAnswer nergens veranderd.
   Niet gebouwd (Sparring 14-12: NIET toevoegen, kaarten kort): Fury Odyn's Fury; Arms Ravager-moment.
   ✅ Quizregel uitgebreid (Sparring 14-12, vaste ja): de naam van het antwoord als GEWOON woord in de zin ("With the
   Cleave talent, ______") wordt ook blanco (`ns.GetPlayCardQuiz`, hele woord, client-naam, vóór Expand). De regel van
   b4be05a keek alleen naar {SPELL}-tokens. Hoeveel andere kaarten dit raakt: NIET geteld (de regel dekt ze allemaal).
   🔎 **Dekkingscontrole quizAnswer (Bouwchat 14-12 (4), GEMETEN met scratch quizscan.py over enUS + PlayCards.lua: 40
   kaarten, 109 overrides):** 6 overrides staan 2x in hun stap, dus de quiz slaat ze ongemerkt over en vraagt een
   andere spell (regel van 22 okt; Sparring vroeg "waarom niet alle keren blanco?": dat zet Robs klacht van 22 okt over
   twee streepjes terug, dus tekstfix). Per portie meenemen: ✅ 103 S1 (Berserk 1x, portie 3), ✅ 252 S1 (tweede
   vermelding → "your big moment", alle talen, Bouwchat 14-12 (4)), 254 AOE
   (257620), 258 S3 (335467), 269 S1 (1249625), 1473 S4 (357208). Oplossing per kaart: de tweede vermelding als
   gewoon woord of anders formuleren, zodat de override 1x staat.
   Vertaald: en/nl zelf; W1-weglating in alle talen zelf; de rest via mh-writer (van ons).

🧙 **PORTIE 1 MAGE GEBOUWD (Bouwchat 14-12 (3))** — A + B per spec, verslagen `docs/speltips_1217/RONDE_{A,B}_6{2,3,4}_*`.
   Geen enkele FOUT in ronde A; B vond: Arcane S2 (Missiles alleen onder 12 Salvo, 15 Spellslinger: alle 3 gidsen);
   Fire MISTAKE (charges pas vlak vóór Combustion sparen, Method) + quizAnswer [5] = Fireball (Scorch is keuzetalent,
   werd op max level overgeslagen); Frost AOE (trage Blizzard is zwak) + MISTAKE (straal +8, max 20, DB2; klopt voor
   beide bomen). `stampOnly` weg bij 62/63/64; nog 34 te gaan.
   🔑 **Tip: "lit up" IS te meten** — DB2 `SpellActivationOverlay` (kolom SpellID = de aura; OverlayFileDataID ≠ 0 =
   plaatje op het scherm; IconHighlightSpellClassMask ≠ 0 = gloeiende knop, welke knop = AFGELEID via SpellClassOptions).
   Gemeten: Clearcasting 263725, Hot Streak 48108, Brain Freeze 190446, Fingers 44544 (scherm+knop); Heating Up 48107,
   Pyroclasm 269651 (scherm); Frostfire Empowerment 431177, Freezing Rain 270232 (knop); Outlaw Opportunity 195627
   (scherm+knop: Outlaw "lit up" was dus waarschijnlijk wél waar; de nieuwe "buff"-zin is ook juist, blijft).
   Geef ronde B de voordeur voor DB2 (alleen B; A's zonder).

🃏 **STAP 2 SPELTIPS-PROEF GEBOUWD (Bouwchat 14-12 (3))** — geen release, `/reload` genoeg, niet in het spel gezien.
   Ronde A + B (alle 6 `mh-research`, Opus) per spec; verslagen `docs/speltips_1217/RONDE_{A,B}_{65,252,260}_*.md`.
   Bronnen GEMETEN: Icy Veins 30 nov (12.1.7), Method 2 dec (Holy/Unholy) en 5 dec (Outlaw); Wowhead NIET bijgewerkt
   (13/19 okt).
   - Unholy 252: S1 Blightfall "just before Dark Transformation ends, then Putrefy" (A+B FOUT); S3 Festering Scythe
     vooraan (A+B: alle 3 gidsen); AOE + "During Forbidden Knowledge, wait until 4 enemies" (B, Method + Icy); TERMS
     zonder de niet-gemeten bijzin "number on the button". Soul Reaper ontbreekt op de kaart = KEUZE (Sparring/Rob).
   - Holy Paladin 65: HERO1 gidsen kiezen Herald ook in M+ (Archon M+: 52,9% Lightsmith, GEMETEN door B); Dawnlight =
     "next 2 Holy Power spends" (tooltip). TERMS noemt nu Holy Shock, Judgment, Flash of Light, Holy Light (elk 1; Tower
     of Radiance 231642, SpecializationSpells GEMETEN). HERO2 OK: Holy Armaments begint als Holy Bulwark (TraitDefinition
     141558 GEMETEN). S3 Word of Glory blijft (Eternal Flame = Herald, TraitDefinition 122704 overrides 85673).
     Open: moet de quiz bij S3 ook 156322 goedrekenen? Niet bekeken.
   - Outlaw 260: alles waar. S4/W4 "lit up" (gloei niet gemeten) → "Have the {SPELL:195627} buff?". ⚠️ 12.2 haalt
     Keep It Rolling weg: dan S2-slotzin eruit (comment in PlayCards.lua).
   - Bronregel + `why = { checked = "2026-12-14", interface = 120107 }` bij alle drie.
   - 🔎 **Bijvangst, GEMETEN in de code:** 37 kaarten hebben nog `interface = 120105`; `ns.PlayCardWhyState` verbergt
     dan de "waarom"-regels op een nieuwere client. Op 12.1.7 (120107, AFGELEID uit de .toc) ziet dus niemand die regels
     op die 37 kaarten. Weegt mee bij de beslissing over de andere 37 specs.
   - Vertaald: en/nl zelf; de/fr/es/pt/it/ru/esMX via mh-writer (van ons).

⏭️⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (3))** — Bouwchat 14-12 (2) deed stap 0 en 1 (zie hieronder), wissel om de
   context (~323k, Sparring 14-12). Laatste commits: a573377 (icoontjes), 4cc4112 (consumables 12.1.7), 73ccc73 (Robs
   "1 b 2 iets groter"), plus de TESTLIJST-vinkjes. Alles gepusht, geen release.
   - ✅ Icoontjes Doe dit nu: GOEDGEKEURD door Rob (via Sparring 14-12, letterlijk: *"Eén tot en met vier zijn
     goedgekeurd"*: dungeon herkenbaar, boek bij wapentrainer, groter op Now-kaart, geen regels over elkaar). Nog open in
     TESTLIJST: trainer- en beroepen-regel apart, "groen vierkant"-check.
   - ✅ Consumables 12.1.7 gebouwd, wacht op test (TESTLIJST "14 dec (drankjes en eten 12.1.7)").
   - ▶ **BEGIN MET STAP 2: speltips-proef met 3 specs** (Holy Paladin 65, Unholy DK 252, Outlaw 260), per spec ronde A
     + ronde B (`mh-research`). Speltips = tactisch advies, dus volgens de regel van 3 dec ook ronde A op Opus
     (`mh-research`). Bestanden: `Modules/PlayCards.lua` (bronregel per spec) + `PLAYCARD_<id>_*` in `Locales/enUS.lua`.
     Neem PLAYCARD_65_S3 mee (zie punt 2 hieronder). Bevestigde fouten bouwen onder de vaste ja; vertalen via mh-writer;
     daarna beslist Sparring/Rob over de andere 37 specs.
   - Werkwijze-tip van (2): helpers geen `_probe.py` als er meer tegelijk lopen (probe_job.txt botst); één helper met
     DB2-werk kan wel (job in de scratchpad van de sessie). Itemnamen meten: `run gamedata db2 ItemSparse
     "Display_lang~woord" --cols ID,Display_lang` (aanhalingstekens; geen losse apostrof in de jobregel).

⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (2)) — volgorde van Sparring 14-12** (laatste commit van 14-12 staat hieronder in
   git log; alles gepusht, geen release). Wissel om de context (regel 3 dec).
   0. ✅ **GEBOUWD door Bouwchat 14-12 (2)**, wacht op Robs test (HERSTART; TESTLIJST "14 dec (icoontjes Doe dit nu)",
      IDEEEN bovenaan Open). 3 PNG's in `Media/Icons/dodn_*_64.png`; `ns.ForeverDoNowIcon(kind)` (ForeverDoNow.lua) vóór
      regels van soort trainer/profs/dungeons, in het kleine venster en op de Now-kaart (ForeverOverview.lua, veld `icon`).
      Niet in het spel gezien. Was:
      **EERST: drie icoontjes voor "Doe dit nu" in de addon.** Rob via Sparring 14-12, letterlijk (op "Mogen ze in de
      addon?"): *"ja dat mag"*. Bestanden: `E:\ComfyMCP\mh_iconen\doe_dit_nu\eindversie\` → `dodn_trainer_64.png`,
      `dodn_beroep_64.png`, `dodn_dungeon_64.png` (PNG 64x64, zelfde patroon als `dungeons_64.png`; lees `LEESMIJ.md`
      daar). Gekozen: trainer 1, beroep 1, dungeon 3. Zoek eerst hoe `dungeons_64.png` in de code zit (Grep) en doe het net
      zo. Nieuw bestand = Rob moet HERSTARTEN; zet dat in TESTLIJST.
   1. ✅ **GEBOUWD door Bouwchat 14-12 (2)** (geen release; `/reload` genoeg). Ronde A = 13 × mh-research-a (alle 40
      IV-pagina's 12.1.7 + Method 12.1.7), ronde B = B1 feasts (DB2 GEMETEN) + B2 flasks (Opus). Alles in
      `docs/consumables_1217/` (SAMENVATTING_RONDE_A, RONDE_B1_FEASTS, RONDE_B2_FLASKS, ITEMNAMEN met de nieuwe id's).
      Gebouwd (JSON + generator, kringloop eerst schoon GEMETEN): Unholy-flask → Shattered Sun (Magisters 1e alt);
      Liquid Luster alt bij Affliction/Arms/Fury/Devourer/Assassination; Champion's Bento alt bij Blood/Prot Pal/Prot
      Warrior/Devourer; Devourer feast → Hearty Parade + Feast of Knowledge alt; Discipline: Loa's Gathering, Feast of
      Knowledge, Venom-Spiced Cutlets als alt (Voidweaver). GEMETEN B1: Silvermoon Parade = Harandar Celebration (zelfde
      buff), dus de IV-vs-ons-feastverschillen bij 10 specs zijn om het even → blijft. Outlaw-potion en mana-potions blijven.
      ✅ Protection Paladin-flask → Shattered Sun, Blood Knights 1e alt (Rob via Sparring 14-12, letterlijk: *"1 b 2
      iets groter"*). "2 iets groter" = de Doe-dit-nu-icoontjes: nu ~1,5× tekst (`ns.ForeverDoNowIcon(kind, px)`: venster
      16, Now-regels 20, Now-titel 26) + trainer-boek ook bij soort `weapons` (keuze Sparring, terug te draaien). 🔎 **Devourer stond niet in `data/vault_stat_catalog.json`**: de wekelijkse wachter
      (`check_consumables.py`, CONTENT_WATCH) sloeg Devourer tot nu toe over. Nu toegevoegd (specID 1480, Intellect,
      IV-URL GEMETEN). Was:
      **12.1.7-controle consumables** (Rob: *"3. Ja"* op de vraag of de bouwchat speltips en drankjes/eten opnieuw mag
      controleren tegen 12.1.7). `Modules/ConsumablesWowheadData.lua` (40 spec-blokken, meta-datum 12 okt). Per KLASSE één
      `mh-research-a` (13 helpers, max ~4 tegelijk: probe_job.txt botst — laat ze de "job:"-regel controleren). Ronde B
      (`mh-research`) ALLEEN bij een gevonden afwijking; eerst de 3 van de wachter (`docs/CONTENT_WATCH.md` r.~5933:
      Unholy DK-flask, Protection Paladin-flask, Outlaw Rogue-combatpotion).
   2. **Speltips: proef met 3 specs** (Holy Paladin 65, Unholy DK 252, Outlaw 260), A + B per spec. `Modules/PlayCards.lua`
      (bronregel per spec) + `PLAYCARD_<id>_*` in `Locales/enUS.lua`. Neem PLAYCARD_65_S3 mee (enUS r.~2018: Word of Glory
      85673; Method 13 okt: Eternal Flame; Icy Veins 12 okt: om het even). Daarna beslist Sparring/Rob over de andere 37.
   3. Bevestigde fouten bouwen onder de vaste ja (controleronde); echte keuzes kort naar Sparring met advies. Vertalen
      via mh-writer; IDEEEN (vaste vorm), TESTLIJST, Notion-kaartje (Nu → Wacht op jou).
   Omvangmeting (mh-sweep, 14 dec): 40 specs, 641 PLAYCARD-sleutels, bronnen aug–16 okt, geen 12.1.7; CONTENT_WATCH
   r.5921/5931: Icy Veins herschreef alle rotatie- en consumables-pagina's op 30 nov voor 12.1.7.
   Nog open van deze chat (wacht op Rob): blauwe Feral-tooltipregel in het echt, Primal Bite-regel vanaf 37, Dire Bear
   groene armor. Zie het beer-blok hieronder.

🐻 **FOREVER DRUID ALS BEER-TANK GEBOUWD** (Samtat, Discord 13 dec). Rob via Sparring 14-12, letterlijk: *"De optie B
   leek me namelijk helemaal niks, juist omdat alles dan heen en weer gaat, dus we gaan voor de A en C. Ja, en begin maar
   met bouwen."* Geen release. Niet in het spel getest; `/reload` is genoeg. TESTLIJST "14 dec (Druid als beer-tank)",
   IDEEEN "Forever Druid: beer-tank naast de kat".
   - A: vierde knop "Feral: bear (tank)" in het richting-venster en de keuzekaart (ForeverDirection.lua;
     `ns.db.foreverFeralBear[GUID]`, `ns.ForeverFeralBear()`; telt alleen als de richting Feral is, ook als de talenten
     Feral kozen; elke andere knop zet hem uit). Kat blijft standaard. `/mh direction check` toont beer ja/nee + reden.
   - Stats (ForeverMainStats.lua BEAR_LOW/BEAR_HIGH): Stamina, dan Armor, dan Agility; minor Strength 0.45, Armor 0.10
     (<40) / 0.17 (40+, Dire Bear). GEMETEN: Str = 2 AP, Agi = 0 AP in beervorm; Stamina 15 health; Bear +180%, Dire Bear
     +360% vanaf 40. Gewichten AFGELEID (A en B eens). Open (spel-test): wordt groene "+armor" ook vermenigvuldigd?
     Rapporten `docs/forever/DRUID_BEER_STATS_{A,B}_2026-12-14.md`.
   - C: lichtblauwe tooltipregel voor een Feral, alleen als het oordeel van de ándere vorm verschilt
     (ForeverQuestHint.lua `ns.ForeverGearTipTextAs`, `OtherShapeLine`; `/mh geartip` toont "feral: …").
   - Talenten: ORDERS.DRUID.bear (ForeverTalentNext.lua) = Wowhead L0uki tank-levelgids (7 dec), 24 stappen, 0/34/17;
     ids GEMETEN door A+B. `docs/forever/DRUID_BEER_TALENTEN_{A,B}_2026-12-14.md`. Twijfel B: L0uki is hybride (Furor,
     Predatory Discipline, Shifting Power i.p.v. Thick Hide / Natural Reaction).
   - Robs test (Druid 22, via Sparring): stats-regel OK, /mh talent OK (L0uki-lijst, volgende = Ferocity).
     Daarna Rob *"a:"*: de "For <boom>: <talent> (… level N)"-regel onder Coming up (ForeverDoNow.lua, ns.ForeverDirectionTalents)
     alleen als N ≤ level + 3, voor elke class (was: altijd het volgende talent, ook Primal Bite 40 op level 22).
     ✅ GETEST (Rob, screenshot, fe6279e): op 22 weg. Open: "vanaf 37 wel".
   - Robs tooltip-test (Bounty Hunter's Ring, leeg slot): groene regel OK, geen lichtblauwe (klopt: leeg slot = beide
     beter). Nieuw: `/mh geartip feral` = het laatst gehoverde item als kat én als beer (zelfde functie als de regel).
     "a Druid (Feral Combat: bear (tank))" → "a Druid, Feral Combat: bear (tank)" (WhoFor, ForeverQuestHint.lua).
     "Scored for Feral · Dungeon" en het blok "Balance / Feral (Damage) / Feral (Tank) …" op zijn screenshot zijn NIET van
     MH (grep "Scored for" in alle AddOns-lua: 0, positieve controle "over what you wear" wel in MH). Het blok is volgens
     Rob van Pawn (*"ik denk van pawn"*); van wie "Scored for" komt is niet gemeten.
   - 7 sleutels (FDIR_DRUID_BEAR*, FDIR_DRUID_2_CAT, FGEAR_FERAL_*) in en/nl (zelf) en de/fr/es/pt/ru (mh-writer, van
     ons); itIT bewust Engels zoals alle FDIR-teksten. locale_probe GEMETEN OK.

🔧 **RECHTSKLIK "SWITCH THIS OFF": TWEE FOUTEN UIT ROBS TEST GEREPAREERD** (Sparring 14-12). Punt 1 ✅ GETEST door Rob
   (via Sparring 14-12: *"Dit klopt nu"*); punt 2 ✅ GETEST (*"hij sprong naar de regel"*): het 2e argument van
   Settings.OpenToCategory werkt in de Forever-client (GEMETEN door Rob).
   1. Na uitzetten toonde het Blizzard-paneel nog "always": SwitchOff schreef ns.db maar niet de proxy van het paneel
      (AFGELEID uit de code). Nu `ns.SyncNativeSetting` erna, zoals SettingsPage AllWrite. Geldt voor elke kaart met een
      Settings-schakelaar.
   2. "Show this setting" in Forever: `ns.OpenNativeSettings(name)` geeft de naam als 2e argument aan
      Settings.OpenToCategory (kandidaat uit MythicDungeonTools; NIET gemeten in Forever).
   `/mh switchoff` toont nu "saved X, Blizzard panel Y" per kaart (rood DIFFERENT) en wat de laatste scroll vroeg.

📦 **Handoff gesplitst** (opdracht Sparring 14-12; regie van vannacht vroeg het ook): 1580 → 1137 regels + index.
   `split_handoff --resplit "## ▶▶▶ 10 dec (Bouwchat 10-12) — de stand" --write`; de secties 10 dec en ouder staan nu
   bovenaan in `docs/NEXT_SESSION_ARCHIVE.md` (archief alleen gegroeid, +444, niets gewist — GEMETEN met git diff --stat).
   Geen code veranderd, geen release.

## ▶▶▶ 13 dec middag (Bouwchat 13-12 (2)) — de stand

🧱 **RECHTSKLIK → "SWITCH THIS OFF" RONDE 1 GEBOUWD** (taak 3). Geen release. Niet in het spel getest; HERSTART nodig
   (nieuw bestand `Modules/SwitchOffMenu.lua`, in beide .toc's na BriefNotice). Lijst + wat wel/niet en waarom:
   `docs/RECHTSKLIK_UITZETTEN_LIJST_2026-12-13.md` bovenaan; metingen `…_METING_DEEL{1,2}_2026-12-13.md`.
   - `ns.AttachSwitchOff(frame, spec)`: HookScript OnMouseUp RightButton → MenuUtil-menu (titel, "Switch this off",
     "Show this setting"). spec = Settings-`var` (SettingsDefs; dropdown → offValue "off") of `quiet` = Forever Quiet
     helpers-titel (nieuw: `ns.FindForeverQuiet`/`ns.FocusForeverQuiet` in ForeverOverview.lua). Na uitzetten: frame weg
     (in combat niet als het protected is) + BriefNotice 8 s met de weg terug. Diagnose `/mh switchoff`.
   - 22 kaarten; de toast krijgt per soort zijn schakelaar via `spec.switchVar` (Rares, ShardCap, DelveItemsPopup
     bounty, TankPullSummary).
   - SWITCHOFF_* in 8 talen (de/fr/es/pt/it/ru door mh-writer, van ons); locale_probe GEMETEN OK. Draaien:
     `cd` naar de repo, dan `"C:/Users/RobHu/AppData/Local/Programs/Lua/bin/lua.exe" tools/locale_probe.lua KEY` (er is
     geen `lua5.1` en geen `run locale_probe`).
   - **1A (geen "weet je het zeker?") en 2A (kaarten zonder schakelaar nu laten) = keuze Sparring 13-12, Rob kan nog
     veranderen.** Vervolg na Robs test: IDEEEN "Vindbaarheid van zet dit uit" (lijst van 15 kaarten + tooltip-regel).
   - Bijvangst GEMETEN, niet veranderd: `mh_accessAlert` stopt de Forever-waarschuwingen niet; `mh_apConsumables` stopt
     het automatisch openen van het consumable-bord na zone-in niet (ConsumableReadyCheck.lua:1126).
   TESTLIJST "13 dec (rechtsklik …)".

✅ **PRIEST-RELEASEPOORT** (taak 1): `docs/forever/RELEASEPOORT_PRIEST_ZINNEN_2026-12-13.md` + `RELEASEPOORT_PRIEST_
   {A,B}{1,2}_2026-12-13.md`. A1 0F/4T, B1 0F/4T, A2 0F/2T, B2 0F/2T. Geen FOUT. Wel gebouwd (B1 zin 4, GEMETEN Renew-ranks:
   rank 5 6077 lvl 32, rank 6 6078 lvl 38): FMAC_S_PRIEST_RENEW "Shift = Rank 5 (from level 32; cheaper than your top
   rank from level 38)" in en/nl/de/fr/es/pt/ru (zelf vertaald, van ons; it valt terug op Engels).
   Twijfels: Vampiric Embrace 25 (boom-poort 15 punten = 25 GEMETEN door B2; spell zelf SpellLevels 30 GEMETEN) = al
   TESTLIJST-punt "Priest: Vampiric Embrace op 25" — gaat terug naar 30 als het in het spel niet lukt (Talentnote r.376
   dan ook). Shadowform wegklikken met rechts = niet in het spel gemeten (B2: "kan niet weggeklikt"-bit staat uit).
   FRACE_PRI_OWN quest/trainer = serverkant, niet meetbaar (A1, B1). B1: of de Shadowform-TOETS het ook uitzet is
   niet meetbaar (Cat Form met dezelfde vlag gaat wel uit) — in het spel testen. TalentNext Shadow-note (gidsen) niet
   op het web nagelezen.
   ✅ **Shadow-volgorde GEBOUWD** (Rob via Sparring 13-12, letterlijk: *"A en ja"*; A = Wand Specialization ná
   Shadowform): ForeverTalentNext.lua PRIEST [3], Wand Spec (2 punten) nu direct na Shadowform. Levels AFGELEID (1 punt
   per level vanaf 10, rijdrempels 10/15/30 Shadow-punten): Mind Flay 20, Vampiric Embrace 25, Shadowform 40, Wand
   Spec 41-42; totaal 51 punten (31 Shadow + 20 Discipline) onveranderd. Note/source = alleen diagnose (Engels, geen
   locale-sleutel), dus niets te vertalen; spelerteksten zeiden al 20/25/40. TESTLIJST-punt.
   ⚠️ Lint [31] gaf één keer 9 "FOUT" C6 (Mage-paneel tegen Hunter-macro's, "richting 1 12x4 level 30"); direct daarna
   `run class_check` los = 0 FOUT (GEMETEN). Eenmalig/flaky, oorzaak niet gevonden. Ziet de opvolger het weer: uitzoeken.
   ⏭️ Daarna: Power Infusion na 16 dec (EU), eerst DB2 meten.

## ▶▶▶ 13 dec (Bouwchat 13-12) — de stand

Volgorde (Sparring 13-12; Rob: *"Begin eraan, maar met de Druid en daarna hadden we, geloof ik, de Priest nog even
over."*): Druid afmaken → Priest zonder Power Infusion. Geen release. Af vandaag: pull-lampje-tekst (0535010) en
FAQ_A16 (15dcb6d), zie punten 4 en 5 in "12 dec" hieronder. Druid AF incl. releasepoort (1c07019, 2c382a8); Priest
gebouwd in alle talen (5a4a522, 02762a7).

⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 13-12 (2))** — ✅ punt 1 en 3 gedaan door (2), zie het blok hierboven. Volgorde was:
   1. **Priest-releasepoort**: maak `docs/forever/RELEASEPOORT_PRIEST_ZINNEN_2026-12-13.md` (alle nieuwe/veranderde
      Priest-zinnen uit 5a4a522 + 02762a7: VE 25 ×2, Eureka, FWADV_PRI_5 id, Renew, Inner Focus, Prayer of Spirit ×3,
      SW: Death ×2, Shadowform-verlaten ×3, FRACE_PRI_OWN, Prayer of Healing, TalentNext-note), dan 2 delen × A
      (mh-research-a) / B (mh-research), max ~4 helpers tegelijk (probe_job.txt botst). Zie het Druid-voorbeeld.
   2. Sparring-keuze Shadow-volgorde verwerken (zie PRIEST-blok hieronder).
   3. **Rechtsklik → "zet dit uit"** op meldingen en kaarten (Sparring 13-12, Rob letterlijk: *"Uitzetten vanaf de
      melding zelf: uitzetten kan al via Settings, de zoekbalk en de FAQ, maar niet vanaf een melding of kaart op je
      scherm. Het voorstel is daarom rechtsklik → "zet dit uit". Bron: CurseForge-reactie, 11 dec. Is een goed idee om
      te bouwen"*). Ruwe lijst (34 items, veel "?"): `docs/RECHTSKLIK_UITZETTEN_LIJST_2026-12-13.md`; bestaand idee
      IDEEEN.md r.~3286-3307; voorbeeld RoomLauncher.lua ShowCardMenu (MenuUtil.CreateContextMenu, r.~408/548).
      Sparring's aanpak: eerst kijken wat er is; ÉÉN lijst van álle meldingen met de instelling die ze uitzet (geen
      instelling = in de lijst, niet overslaan); na uitzetten een korte regel ter plekke (wat staat uit + hoe terug via
      Settings → …), niet alleen chat; let op secure frames (TravelRoute, DelveItemsPopup) en combat; IDEEEN (vaste vorm,
      Ja), TESTLIJST, Notion. Echte keuze (bv. wel/geen "weet je het zeker?") kort naar Sparring met advies.
   4. Daarna: Priest Power Infusion pas NA de tuning van 16 dec (EU), eerst DB2 meten.

🧱 **DRUID-CONTROLERONDE GEBOUWD** (klus 6). Geen release. Niet in het spel getest. Rapporten `docs/forever/
   DRUID_CONTROLERONDE_{A,B}{1,2}_2026-12-12.md`, `…_{A,B}3_2026-12-13.md`, `DRUID_DERDE_CHECK_DEEL{1,2}_2026-12-13.md`.
   A+B eens → gebouwd: Shift-E + Walk on Air (Skyborne); Furor "all 5 points / fewer = chance"; toets E why (Feral
   Charge stopt alleen in Bear Form een cast); **Innervate-macro: nieuwe `DruidInnervateTpl` (ForeverMacros.lua) =
   `/cancelform [noform:<Moonkin-index>]`**, Moonkin Form 24858 blijft staan (Innervate-masker Moonkin+Tree GEMETEN door
   A2+B2); FMAC_C_DRUID_HEALTOUCH "Rank 4 (from 20; cheaper from 26)"; twee oude commentaren (TalentNext Improved
   Starfire, MainStats Bear). Derde check → gebouwd: Swipe "up to 3 nearby enemies" + Swiftmend-why (Block_Druid, alleen
   Engels); MOONKINHEAL "within 10 seconds"; WILDBUFFS "Thorns (from level 6) … from a book at level 50; needs Wild
   Berries"; TRAVEL "in the same place"; HowToPlay "weapon counts in a form" (auto attack DPS, form = speed, enchants/
   procs, Dire Bear) en GotW-boek "not bound … Auction House" (dropplek niet te vinden); FWEAP_DIR_FORM_FMT /
   FWADV_TWOHAND_FMT / FDIRB_W_DRUIDFORM zonder "a two-hander almost always wins" (caster-staven ~¾); FWADV_DRU_NEWTYPE
   zonder het onbewezen "form's own skill"-stuk; ForeverWeapons-commentaar: hotfix "74 Spell Power" ≠ 74% DPS.
   KLOPT (niet veranderd): Teleport Moonglade, perk "5 levels sooner" (Talented), Bear-threat (+115% vs +30%), RFC 13,
   Dual Spec 40, kruiden in Travel Form, Agility-zin, FRACE_TAU_C_DRU (niet weerlegd). en/nl zelf; overige talen
   mh-writer (van ons); esMX.lua kreeg een eigen FMAC_C_DRUID_WILDBUFFS-regel (Don de lo Salvaje).
   ✅ **Releasepoort** (`RELEASEPOORT_DRUID_ZINNEN_2026-12-13.md` + `RELEASEPOORT_DRUID_{A,B}{1,2}_2026-12-13.md`):
   A1 0F/1T, B1 1F, A2 1F/4T (onvolledig, beurtgrens), B2 0F/1T. Gebouwd: WILDBUFFS + "or Wild Thornroot once you learn
   rank 2 from the level-60 book" (B1 + derde check deel 1); INNERVATE "Leaves your form (Moonkin Form stays)" (dekt ook
   Aquatic, B1); HowToPlay GotW "A stronger Wild Growth" → "It is Mark of the Wild for your whole group" (A2, zelf
   nagelezen r.560/567) en "not from the trainer" weg (B2: niet te bewijzen; trainerdata = andere addon). Bevestigd
   GEMETEN: staven 38/59 op 0,73-0,75× (B2), Blizzard Deep Dive 30 sep (news/24301515) voor "weapon counts in a form".
   Twijfel gelaten: key E "a caster druid has none" (A1, AFGELEID; B1 KLOPT). TESTLIJST "13 dec (Druid-controleronde)".
   Rob test straks vooral: Innervate in Moonkin Form (form bar in het spel niet gemeten).
   Wild Thornroot 17026 GEMETEN per locale (mh-writer). ⏭️ Open (oud, niet gemeten): boeknaam esES "Libro: Obsequio de
   las fieras" en ruRU "Книга: дар леса" in ForeverHowToPlay_{esES,ruRU} r.~555/552 → meet item 17682 per locale.

🧱 **PRIEST-CONTROLERONDE (bezig)** — Rob: *"daarna hadden we, geloof ik, de Priest nog even over"*. Power Infusion
   overgeslagen (alleen genoteerd als "PI — na 16 dec opnieuw" in de rapporten). Rapporten `docs/forever/
   PRIEST_CONTROLERONDE_{A,B}{1,2,3}_2026-12-13.md` (A1 0F/4T, B1 0F/4T, A2 0F/4T, B2 1F/2T, A3 5F/1T, B3 2F/3T).
   Gebouwd in en+nl (overige talen NOG NIET, behalve het id in FWADV_PRI_5 = alle talen):
   - **Vampiric Embrace 25 i.p.v. 30** (HowToPlay r.371 + r.770; TalentNext-commentaar SETTLED). Online onderzoek
     `PRIEST_VAMPIRIC_EMBRACE_LEVEL_2026-12-13.md`; Sparring 13-12 koos optie B op Robs *"We moeten voorlopig dat de
     priest zo laten n of goed online checken"* (Sparring's lezing, Rob mag terugdraaien). TESTLIJST-punt.
   - FRACE_GNO_C_PRI: Eureka niet op Power Word: Shield (A3+B3). FWADV_PRI_5 `<S:6057>` (Mage) → `<S:14524>` (A3+B3),
     ForeverWeapons-commentaar r.437. FMAC_S_PRIEST_RENEW "cheaper Rank 5 (from level 32)" (A2+B2).
     FMAC_S_PRIEST_INNERFOCUS "your next spell costs no mana and gets 25% more crit chance" (A2+B2).
   - "60: nothing new for this role" → "and Prayer of Spirit (block D): Divine Spirit for your whole group; it costs a
     Sacred Candle" in ALLE DRIE Priest-rolblokken (A1+B1 voor één blok; Prayer of Spirit krijgt elke Priest).
   ✅ Derde check (`PRIEST_DERDE_CHECK_DEEL{1,2}_2026-12-13.md`) gebouwd: SW: Death "30% of your maximum health"
   (A3's 50% = SoD-kopie 401955; trainer-ranks 32/40/48/56, "from 32" KLOPT); Shadowform verlaten = "right-click the
   Shadowform icon at the top right" (HowToPlay r.373, Block_Priest r.94 why, FHOWTO_EARLY_HEAL_SFB_FMT — nog steeds
   3× %s, dus geen code-wijziging); FRACE_PRI_OWN: Elune's Grace + Confounding Flash hebben geen trainer-ranks;
   Prayer of Healing "heals the player you pick and their group" (r.369); TalentNext Shadow-note "(the talent opens
   at 25)". KLOPT: "both from a quest", perk-zin r.728/749. Alle talen: mh-writer (van ons), esMX geen eigen regels.
   ⏭️ **Keuze bij Sparring (open):** MH's Shadow-volgorde (TalentNext PRIEST [3], MMOJUGG) zet Wand Specialization 2
   eerst → Mind Flay 22 / VE 27 / Shadowform 42 terwijl de tekst 20/25/40 zegt. A) Wand Spec ná Shadowform (advies),
   B) extra regel. Zonder antwoord: laten staan.
   ⏭️ **Priest-releasepoort nog doen** (zinnenlijst zoals RELEASEPOORT_DRUID_ZINNEN, 2 delen × A/B).
   ⏭️ Open, niet gemeten: esES noemt VE "Unirse a vampírica" (esMX "Abrazo vampírico"); pt/fr FDG_HY_7 schrijft
   Elune's Grace anders dan gemeten ("Graça de Eluna"/"Grâce d’Élune" ↔ "A graça de Eluna"/"Grâce d'Elune").
   ⏭️ Alle classes: "N at the earliest" in de class-blokken noemt de Talented-perk niet (derde check deel 2 punt 2);
   bewust niet alleen voor de Priest aangepast — als het moet, één keer voor alle classes.

🧱 **Upgrade-venster "te smal" = vals alarm van lint [28]** (Sparring 13-12 vroeg het te repareren). GEMETEN:
   PICKUP_WIN_HEAD/FOOT zijn 296 px (`WIN_W - 24`, PickupUpgrade.lua r.263), wrappen, en Layout/Remeasure laten het
   venster meegroeien. De fout zat in `tools/button_width_check.py`: de helper-scan liep door na de `end` van
   `local function line()` en gaf die f.skip's 120 px (r.335). Nu stopt de scan bij de `end` met dezelfde inspringing.
   Na de fix: 38 knoppen gecheckt (was 40), PickupUpgrade weg, bewijs + tegenbewijs True. Geen spelwijziging, geen test.
   Over: routeBtn ruRU ~2 px (schatting, laten staan).

## ▶▶▶ 12 dec (Bouwchat 12-12) — de stand

🚀 **RELEASE 5.19.0 (Bouwchat 12-12 (9), 12 dec laat)** — Rob via Sparring, letterlijk: *"Ik heb een reload gedaan. Ik
   krijg geen rode foutmelding, en Wit met helpen gaat normaal open, dus hier komt hij aan, letterlijk go."* Minor-bump
   (veel nieuwe functies). Gather-seed 134 plekken / 6 kaarten. Tag v5.19.0 (823dd8c), run 49021923683 groen. ✅ STAAT
   OP CURSEFORGE (GEMETEN, CF-API 12 dec): 10254992 (12.0.7-12.1.7) en 10255061 -forever (1.60.1), beide status 4.
   SITE_SEIN bijgewerkt, site-chat geseind. Druid/Priest zitten er NIET in.

⏭️⏭️ **VOOR MORGEN (13 dec) — EERST** (Sparring 12-12: *"De Druid en de Priest gaan naar morgen; Rob is moe."*):
   1. **Druid** (klus 6, aanpak "VOOR DE OPVOLGER (Bouwchat 12-12 (7))" hieronder). Stuk 1 en 2 zijn AL gecontroleerd
      (ronde A+B, mh-research, gestart 12 dec avond vóór het stopbericht): rapporten `docs/forever/DRUID_CONTROLERONDE_
      {A,B}{1,2}_2026-12-12.md` (kijk of alle 4 er zijn; brief `druid_brief.md` stond in de scratchpad van (9), inhoud =
      de Shaman-aanpak + "rapport uiterlijk na 45 beurten"). Nog te doen: stuk 3 (FWADV_DRU_*, FRACE_*_DRU, ForeverMain
      Stats r.90/187/215, ForeverDirection r.271, ForeverTalentNext r.223, ForeverWeapons "Which weapon?" r.~290-310),
      derde check, bouwen in alle talen, releasepoort. 2. **Priest** (Power Infusion pas NA de tuning van 16 dec).
   3. Aspect-knop 1c: Robs "changed by"-regel uit `/mh buffs` afwachten (zie 1c hieronder).
   4. ✅ AF (Bouwchat 13-12): FPULL_SW "above your target", NEWC_PULL_BODY "above the monster you target",
      FPULL_SW_DESC "on top of its nameplate (no nameplate showing: above your target frame)" — GEMETEN in ForeverPull.lua
      r.289-309. en/nl zelf; de/fr/es/esMX/pt/ru door mh-writer (van ons), nameplate-woord uit FPULL_R_NOPLATES van elk
      pack overgenomen (AFGELEID, niet in de client gemeten); it valt terug op Engels. TESTLIJST "13 dec (pull-lampje tekst)".
      Oud: **Pull-lampje: tekst kloppend maken** (Sparring 12-12, na Robs test: *"het werkt"*, kaartje gezien). NEWC_PULL_BODY
      en FPULL_SW_DESC zeggen "next to your target frame", maar het lampje staat bovenop de nameplate van je target en
      alleen zonder nameplate bij het target frame (ForeverPull.lua kop + b4bd4ca). Voorstel: "a small light above your
      target (on its nameplate)". Alle talen (NEWC_PULL_BODY/FPULL_SW_DESC: enUS, nlNL, ForeverClassQuests_* incl. esMX).
      Ook FPULL_SW "Pull light next to your target" nalezen.
   5. ✅ AF (Bouwchat 13-12, optie A = keuze van Sparring 13-12 namens Rob, Rob: *"Bij punt 7: geen idee wat ik precies
      moet kiezen."*; mag terug): FAQ_A16 = "Type /mh pickup off. /mh pickup on brings it back." (en/nl + de/fr/es/pt/it
      in Translations2026 + ruRU.lua, van ons). FAQ_A16_F bestond al met de instelling, ongewijzigd. `/mh pickup on|off`
      in Midnight GEMETEN in PickupUpgrade.lua r.653-663. TESTLIJST "13 dec (FAQ_A16)". Site chat geseind.
      Oud: **FAQ_A16 klopt niet in Midnight** (Site chat 12-12, GEMETEN; door (9) nagemeten): de tekst noemt de instelling
      "Notice when an upgrade lands in your bags", maar die bestaat alleen in Forever (SettingsDefs.lua r.197 `if
      ns.IS_FOREVER`, ForeverOverview r.1633). Midnight heeft alleen `/mh pickup on|off`. Kies: A16 → "Type /mh pickup
      off; /mh pickup on brings it back." (+ een _F-versie met de instelling Window/Notice/Off), óf de instelling ook in
      Midnight bouwen. Alle talen. De site toont nu al de gemeten versie.

🧱 **BOUWCHAT 12-12 (9): PULL-LAMPJE STANDAARD UIT** (Rob via Sparring, letterlijk: *"Kan je dat standaard uitzetten als
   mensen dat krijgen, en dat we gewoon een melding gaan maken van: 'Hey, dit is nieuw. Wil je het aan of wil je het uit
   hebben?' Dan gaan we van de week wel even kijken hoe we dat het beste kunnen doen"*). ForeverPull.lua: aan =
   `ns.db.foreverPull == true` (vroeger werd "aan" als nil opgeslagen, dus niemand is van de standaard te onderscheiden;
   het lampje was nog niet uitgebracht → iedereen, ook Rob, staat nu op uit). New choices-kaart "pulllight" (FPULL_SW +
   NEWC_PULL_BODY, On/Off); schakelaar blijft in Quiet helpers. NEWC_PULL_BODY: en/nl + de/fr/es/pt/ru eigen vertaling
   (ForeverClassQuests_*), it valt terug op Engels. ⏭️ "Van de week": samen kijken hoe de vraag-melding het best kan.
   TESTLIJST "12 dec (laat: pull-lampje standaard uit)". Druid-rapporten A1/B1/A2/B2 staan er (A1 0F/2T, B1 0F/6T,
   A2 1F/5T, B2 0F/5T; A2-FOUT Swipe "all enemies" ↔ B2 noemt het niet → derde check).

🧱 **BOUWCHAT 12-12 (9): RUST IN DUNGEONS** (Sparring 12-12, spoedklus; Rob: *"Ja"*; Samtat #general: *"when i get lvl
   in dungeon, addons shouldn't interrupt tanking with popups"*). Geen release (Rob geeft eventueel vanavond go).
   GEMETEN (Sparring): PickupUpgrade Announce wachtte alleen op InCombatLockdown. Nu via ns.WhenCalm (Calm.lua):
   PickupUpgrade (venster + korte melding wachten, chatregel meteen; key "pickup-upgrade"), NewChoices TryAutoShow
   (WhenCalm "new-choices" i.p.v. 10 min pollen), Changelog-boot (WhenCalm "changelog"), Openables (knop + geluid,
   key "openables"). Dekkingscontrole (gelezen, bewust NIET veranderd): ZoneLevelGate (balk ín het hoofdvenster),
   PlayCardWindow/ForeverHowToPlay/KeyBlock (alleen op klik), ForeverMacros (alleen chat), ForeverPull (hoort in het
   gevecht), ForeverReadyBoard (opt-in, bij een ready check), Delve/Dungeon/Raid-coaches + BriefNotice in Labyrinth/
   RunScorecard/DelveChest (Midnight, horen bij de run), MissingBuff-icoon (buff-herinnering vóór de pull), DialogPopup
   (alleen positie-hulp). `/mh calm` print "popups and windows: …" + per wachtend ding key, reden, seconden. Lijst ook
   in de kop van Calm.lua. TESTLIJST "12 dec (avond: rust in dungeons, Samtat)". Niet in het spel getest.

🧱 **BOUWCHAT 12-12 (9): WAPENVAARDIGHEDEN GEBOUWD** (punt 1 hieronder). Geen release. Niet in het spel getest.
   `ns.ForeverWeaponsAdvice` (ForeverWeapons.lua) beslist voor DoNow én startpagina: richting met `fit` en ≥1 past →
   to-do "You can learn N weapon skills that fit X (player guides)." + grijze regel "N others … do not need them" (apart
   veld `nowSub`/item `sub`, NIET in de now-tekst: ForeverWelcomeBack zet de eerste now-regel in een zin); niets past of
   richting zonder `fit` (casters, Druid) → geen to-do, alleen info bij de trainer op de startpagina; geen richting → tip.
   Prijs (Sparring na a26564a: *"We noemen geen getal dat we niet gemeten hebben, ook niet met 'about'"*): geen vaste prijs
   meer (DEFAULT_COST weg); `MeasuredCost(naam)` zoekt "c<koper>" in `foreverWeaponSeen`; zonder meting de NOCOST-zinnen
   ("it costs some money"), met meting "It costs about %s". FWIW_WEAPONSKILL_B zonder 10s/1g. RecordTrainer slaat
   nu per rij `c<koper> L<level>` op (GetTrainerServiceCost/LevelReq, pcall); `/mh weapons check` print de rijen + de
   beslissing. FDONOW_WEAP_FIT_FMT weg. Talen: en/nl zelf; de/fr/es/pt/ru door mh-writer (van ons); it valt terug op
   Engels (had ook de oude zinnen niet); esMX heeft deze keys niet. ⏭️ Zodra Rob een wapenmeester opende: SV
   `foreverWeaponSeen` lezen, prijs gemeten → "about" mag weg / DEFAULT_COST bijstellen. TESTLIJST "12 dec
   (wapenvaardigheden, alle classes)".

⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 12-12 (9) of later)** — volgorde (Sparring 12-12):
   1. ✅ AF (Bouwchat 12-12 (9), zie hierboven) — **WAPENVAARDIGHEDEN-klus** (EERST, vóór de Druid). Rob, letterlijk: *"wat betreft wapenvaardigheden: zoek het
      inderdaad maar uit en dan laten bouwen voor alle classes. Het is natuurlijk onzin dat we dat op deze manier doen."*
      Nu: ForeverDoNow.lua ~r.614-626 en HomeDashboard.lua ~r.288 zeggen "Je kunt nu 6 nieuwe wapenvaardigheden leren
      (passend bij Beast Mastery, volgens spelersgidsen: 1)". Moet worden (alle classes): kop alleen wat bij de richting
      past ("Je kunt 1 wapen leren dat bij Beast Mastery past"); kleine regel eronder "N andere kun je ook leren, maar dat
      hoeft niet"; zonder richting een redelijke tekst (zeg welke); past er niets → geen Doe dit nu-regel, alleen info op
      de trainer-pagina. Kosten in de tekst als ze GEMETEN zijn. Alle talen, TESTLIJST, IDEEEN. Geen release.
      Onderzoek: ronde A `docs/forever/WAPENVAARDIGHEID_KOSTEN_A_2026-12-12.md` (10 zilver per vaardigheid, Polearms 1
      goud, start skill 1, cap 5×level — alles AFGELEID uit gidsen, DB2 heeft geen prijzen). Ronde B (mh-research) KLAAR:
      `WAPENVAARDIGHEID_KOSTEN_B_2026-12-12.md`. Kern: prijs 10 zilver / Polearms 1 goud = alleen gidsen + 1 speler, NIET
      in het spel gemeten (rep-korting waarschijnlijk); leren vanaf level 1, Polearms 20 (DB2 SkillRaceClassInfo GEMETEN);
      start op skill 1 AFGELEID. Waar de regel ontstaat: ForeverWeapons.lua Learnable r.212-230, ForeverDoNow.lua r.617-638
      + ForeverDirectionWeaponFit (ForeverDirection.lua r.331-339), HomeDashboard.lua r.283-290, enUS r.9272-9274.
      Advies B: RecordTrainer (ForeverWeapons.lua r.987-1013) ook GetTrainerServiceCost laten opslaan + tonen in
      `/mh weapons check`, dan meet Rob de prijs bij een wapenmeester. ForeverWeapons.lua r.287-288 noemt de prijs ten
      onrechte "DB2 GEMETEN". Zonder meting uit het spel: prijs NIET als feit in de tekst.
   1b. ✅ AF (Bouwchat 12-12 (9)): PickChoice geeft "lastfight" als de def een neverPick heeft → tooltip
      MBUFF_TIP_PICK_LASTFIGHT_FMT "the last fighting aspect you cast", `/mh buffs` "[last fighting aspect you cast]".
      **Klein (Sparring 12-12, Rob testte de aspect-knop: werkt; na Cheetah biedt hij Hawk, na Monkey Monkey):** de
      tooltip zegt "Why Aspect of the Hawk: it is the one you cast last" terwijl Rob als laatste Cheetah castte (MH sloeg
      Cheetah over, `neverPick` in ForeverBuffs hunterAspect). Fix: is er een neverPick-aspect later gecast, zeg dan "the
      last fighting aspect you cast" (of zeg dat altijd); zelfde voor `/mh buffs` "[cast last]". Alle talen, TESTLIJST.
   1c. 🔶 DIAGNOSE GEBOUWD, oorzaak NIET gevonden (Bouwchat 12-12 (9)): castEv schrijft bij elke wijziging van een
      keuze naar `ns.db.foreverBuffLastSrc[key]` (laatste 5: naam, id, tijd, "IN A FIGHT", vorige); `/mh buffs` print
      "remembered: …; changed by: …". Gelezen (GEMETEN in code): IDS Hawk 13165…25296, Monkey alleen 13163; MH-macro's die
      Monkey casten: HunterAspectTpl alleen met Ctrl, **Deterrence-macro (ForeverMacros r.730) cast `!{13163}` na
      Deterrence** (Survival-talent, level 20) — als Rob die in een gevecht drukte, wordt Monkey de keuze (AFGELEID, niet
      bevestigd). SV nu: hunterAspect = Hawk (.bak: Monkey). foreverBuffLast is account-breed (alle hunters delen het).
      Volgende stap: Robs "changed by"-regel lezen, dan pas repareren. TESTLIJST "12 dec (aspect-knop, Hunter)".
      **FOUT aspect-knop (Sparring 12-12).** Rob, letterlijk: *"Als ik Aspect of the Monkey heb gehad, dan krijg ik
      inderdaad eerst de andere, Aspect of the Hawk. Die ging goed. Ondertussen werd ik aangevallen en dan verdwijnt, zoals
      afgesproken, de knop. Maar toen ik uit aangevallen was, dus toen ik niet meer in het gevecht was, toen kwam Aspect of
      the Monkey."* Zelf Monkey aangezet? *"Nee, niets aangezet"*. Rob wil: *"Laatste vecht-aspect"*.
      Wat (8) zag (GEMETEN in de code, niet in het spel): `Last()[key]` verandert ALLEEN in castEv (ForeverBuffs.lua
      r.822-842) bij UNIT_SPELLCAST_SUCCEEDED "player" met een spellID uit CHOICE_OF (r.800-820, gevuld uit IDS[name]);
      er is geen reset bij PLAYER_REGEN in dat stuk. Vermoedens (AFGELEID, nameten): (a) een id in IDS["Aspect of the
      Monkey"] (of een effect-spell) vuurt ook bij iets anders in een gevecht, bv. een proc of een spell die Monkey zelf
      opnieuw zet; (b) "Hawk" werd niet als SUCCEEDED gezien (andere rank/id dan in IDS), dus Last bleef Monkey en het
      aanbieden van Hawk vóór het gevecht kwam via een andere weg (neverPick/huidige aura?) — lees PickChoice r.205-220 en
      de knop (MissingBuff.lua) samen; (c) de knop leest na het gevecht iets anders dan Last (aura-scan). Bouw ook: sla bij
      elke wijziging id + naam + tijd op (bv. Last()[key.."_src"]) en laat `/mh buffs` tonen "[cast last: <naam> (id
      <id>) om <tijd>]". Commit en push.
   2. **Druid** (zelfde aanpak als Shaman hieronder). Hall of Thanes-zin is al goed. 3. **Priest** (Power Infusion pas
      NA de tuning van 16 dec, eerst DB2 meten).

🧱 **BOUWCHAT 12-12 (8): SHAMAN KLAAR** (Sparring: klus 6). Geen release.
   ✅ Controleronde 3×A+B (`SHAMAN_CONTROLERONDE_*`: A1 0F/8T, B1 2F/6T, A2 0F/2T, B2 0F/5T, A3 0F/2T, B3 0F/2T); derde
   check `SHAMAN_DERDE_CHECK_2026-12-12.md` + `SHAMAN_DERDE_CHECK_DEEL2_2026-12-12.md`; releasepoort
   `RELEASEPOORT_SHAMAN_ZINNEN_2026-12-12.md` + `RELEASEPOORT_SHAMAN_{A,B}{1,2}_2026-12-12.md`: **0 FOUT in alle 4**.
   Gebouwd (lijst in het ZINNEN-bestand): Earth Shock uit de "50:"-regels (rangen 48/60), "stronger ranks of your spells,
   for example"; Stoneskin "you and your group near the totem … Physical damage"; Resto "from friends … (Purge only takes
   magic off an enemy)"; Ghost Wolf-fout (instant met Improved Ghost Wolf); macroteksten Riptide "while it lasts", Fire
   Nova "then press again without Shift", Earthbind/Shockswing "(all shocks share one 6-second cooldown)". Alle talen
   (de/fr/es/esMX/pt/ru door mh-writer, van ons; it heeft deze keys niet).
   Code: Enhancement-stats `main = { "STRENGTH" }` + `later` Mental Dexterity (8 bronnen, derde check deel 2);
   **`ns.ForeverLaterKnown`** (ForeverMainStats.lua) zoekt het `later`-talent op naam én `talentId` (ook niet-Engelse
   clients; zonder spellboek-eis); DoNow StatSentence leest nu `later` (sluit het Ret-open-punt hieronder: "Strength,
   then Intellect" na 35); `/mh donow check` print de later-beslissing. TalentNext: Stormstrike-commentaar SETTLED.
   Bevestigd KLOPT (niet veranderd): Windfury "Since 12 Nov", Calls-mana, swing-timer, Flametongue vs Windfury Totem,
   slijpsteen + imbue, geen Dual Wield, Stormstrike 25, Searing Totem uit een quest.
   ⏭️ Open: Elemental heeft geen talentvolgorde (B3 T2; keuze voor Rob); Ghost Wolf: wat het spel precies doet bij een
   cast (TESTLIJST); Reverberation kort de shock-cooldown iets (B1, niet gemeten); B2 T2/T4 macro-randgevallen.
   TESTLIJST "12 dec (Shaman-controleronde)".

🧱 **BOUWCHAT 12-12 (8)** — tussendoor (Sparring, Rob speelde): **Nu-pagina ververst vanzelf**. Rob: *"ik heb de tas
   gewisseld maar dt blijft in het scherm staan"*. Oorzaak GEMETEN: de Nu-pagina (ForeverOverview) tekende alleen bij
   openen/klik; het losse Doe dit nu-venster wel live. Nu: ForeverDoNow Update → `ns.ForeverOverviewNowChanged(sig)`
   (`ns.ForeverDoNowSig`), tekent opnieuw bij andere regels, niet in een gevecht; diagnose `/mh donow why` regel "Now
   page (overview)". Extra events (pcall) PLAYERBAGS_CHANGED, BAG_CONTAINER_UPDATE, PLAYER_EQUIPMENT_CHANGED,
   LEARNED_SPELL_IN_TAB. TESTLIJST "12 dec (avond: Nu-pagina ververst vanzelf)". Niet in het spel getest.
   Shaman-controleronde loopt (rapporten `docs/forever/SHAMAN_*`); de Shaman-tekstwijzigingen zitten NIET in deze commit.

⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 12-12 (8) of later) — KLUS 6 GAAT DOOR.** Klaar: Hunter, Rogue, Warrior, Mage,
   **Warlock, Paladin**. Volgende: **Shaman, Druid, Priest** (Priest: Power Infusion pas aanpassen NA de tuning van 16 dec
   (EU), eerst in DB2 meten). Twee classes per bouwchat; zelfde aanpak als hieronder (VOOR DE OPVOLGER 12-12 (7)). Druid:
   de Hall of Thanes-zin is al goed (deze chat). ⚠️ Lessen: (a) Sonnet-helpers (mh-research-a) voor de releasepoort lopen
   tegen 60 beurten → in de brief "rapport uiterlijk na 40 beurten" (werkte). (b) probe_job.txt botste weer; ≤4 tegelijk.
   (c) Deze chat wisselde laat (~340k): wissel na elke class als de context boven ~200k zit.
   Open punten (niet gebouwd): Demonology heeft geen talentvolgorde in ForeverTalentNext.lua (spelers zien "no talent
   order yet"); FRACE_GNO_2 (algemene Gnome-zin) misschien te stellig over DoTs; Demon Sac-macro zegt "(from level 40)"
   ook boven 40 zonder Demonic Pact (betere reden-tekst nodig); ✅ AF (Bouwchat 12-12 (8)): "Doe dit nu"-statszin leest nu `later`; polearm in de Ret-wapenlijst zonder levelgrens (20);
   Blessing of Freedom (HowToPlay r.~158) zegt niet dat hij je andere blessing vervangt; Seal of Fury duurt 30 s maar de
   tank-zin zet hem "before the dungeon" (B1 releasepoort, bijvangst, niet nagelezen). Releasepoort-B2 Paladin (TWIJFEL,
   één helper, niet gebouwd): Light's Vigil geeft alleen je VOLGENDE Holy Shock geen cooldown; Divine Intervention-why
   noemt Symbol of Divinity en "de vriend kan 3 min niets doen" niet. Hammer of the Righteous: hoe je hem leert is
   ONBESLIST (TESTLIJST). esMX: Cleanse heet in esMX-HowToPlay "Limpiar", in de esES-macroteksten "Purgación" (oud).

🧱 **BOUWCHAT 12-12 (7): Conjure, WARLOCK en PALADIN KLAAR** (zie hieronder). Geen release.
   ✅ **Warlock**: controleronde 3×A+B (`WARLOCK_CONTROLERONDE_*`: A1 2F/3T, B1 1F/4T, A2 1F/4T, B2 2F/3T, A3 0F/3T, B3
   0F/3T); derde check `WARLOCK_DERDE_CHECK_2026-12-12.md`; releasepoort `RELEASEPOORT_WARLOCK_ZINNEN_2026-12-12.md` +
   `RELEASEPOORT_WARLOCK_{A,B}{1,2}_2026-12-12.md`: **0 FOUT in alle 4, poort dicht**. Gebouwd (de lijst staat in het
   ZINNEN-bestand): Inferno (class quest Felwood, buiten, 5 min, Subjugate Demon kost een shard), Curse of Tongues 26,
   Recklessness-zin (negeert Fear), Amplify Curse 50/20%/30 s, Fel Domination 6 s/mana/5 min, Demon Sac-macro alleen met
   Demonic Pact + zelfde toetsen als Summon (code `WarlockDemonSacTpl`), Fear/Demon Button/Summon-teksten, shard-zin (niet
   van grijze), Amplify-why, Wizard Oil 30/40 (Blizzard 7 okt: stapelt), Gnome-Eureka (Immolate eerste klap wel).
   ✅ **Paladin**: controleronde 3×A+B (`PALADIN_CONTROLERONDE_*`: A1 0F/2T, B1 0F/2T, A2 0F/6T, B2 1F/6T, A3 0F/2T, B3
   0F/2T); derde check `PALADIN_DERDE_CHECK_2026-12-12.md`; releasepoort `RELEASEPOORT_PALADIN_ZINNEN_2026-12-12.md` +
   `RELEASEPOORT_PALADIN_{A,B}{1,2}_2026-12-12.md`. Gebouwd: Purify/Cleanse, blessings 60 min alleen de lange, Undead
   Holy Light, Hall of Thanes (ook Druid), why-teksten X (Forbearance), Ctrl-R (Divine Intervention: JIJ sterft), 4
   (Exorcism), macroteksten Light's Vigil/BoP/Divine Shield/Judgement/Holy Light/Righteous, taunt-zin "with Seal of Fury
   on", libram-zin zonder level 20. Code: Light's Vigil Shift → Holy Shock op jezelf zonder doel; Righteous-macro zonder
   Shift (zelfde cooldown 2404). **Ret-stats** (Rob via Sparring, letterlijk: *"Wissel op 35 (Aanbevolen)"*): klasse-rij
   én BY_TREE.PALADIN[3] = Strength eerst, vanaf Champion of the Light Strength = Intellect (`later.main.equal`).
   Alle talen (de/fr/es/esMX/pt/ru door mh-writer, van ons). TESTLIJST "12 dec (Warlock- en Paladin-controleronde)".
   ✅ **Conjure Water/Food** (HowToPlay Mage r.182, alle 8 talen; de/fr/es/esMX/pt/ru door mh-writer, van ons): "grows by
   about 2 each level, up to 20. (The level-60 ranks make 10: Conjure Food comes from a book, Conjure Water from a class
   quest.)" GEMETEN DB2 1.60.1.71346 (SpellEffect Effect 24 BasePointsF/RealPointsPerLevel + SpellLevels Base/Max): alle
   trainer-rangen 2 + 2/level over 9 levels = 20 (5504, 587, 597, 990, 6127, 10138, 10139, 10144); Sweet Roll 10145 2 +
   2,25/level (52→60 = 20); 10140 water en 28612 food basis 10 op level 60. 10140 niet in ForeverTrainerData (GEMETEN), wél
   class quest 7463 (ForeverClassQuests r.1526/1745, eerdere meting). 442543 = -100% kosten + -300 s cooldown op spell-groepen
   (aura 108/107), raakt het aantal niet (AFGELEID uit de effecten). Welke spells die groepen precies zijn: niet nagemeten.

🧱 **BOUWCHAT 12-12 (6): klus 6 — WARRIOR KLAAR, Mage bijna** (Sparring: Warrior meteen committen). Geen release.
   ✅ **Warrior**: controleronde 3 stukken × A+B (mh-research), rapporten `docs/forever/WARRIOR_CONTROLERONDE_{A,B}{1,2,3}_
   2026-12-12.md` (A1 1F/3T, B1 0F/5T, A2 0F/7T, B2 0F/5T, A3 0F/1T, B3 1F/1T); derde check `WARRIOR_DERDE_CHECK_2026-12-12.md`;
   releasepoort `RELEASEPOORT_WARRIOR_ZINNEN_2026-12-12.md` + `RELEASEPOORT_WARRIOR_{A,B}{1,2}_2026-12-12.md`: **0 FOUT in
   alle 4, poort dicht**. Gebouwd (en+nl zelf; de/fr/es/esMX/pt/ru door mh-writer, van ons; it heeft deze keys niet):
   - Tank-blok: WC 15 / DM 17 (stonden 16/17 omgedraaid; GEMETEN ForeverDungeons + GroupFinderActivity), Hall of Thanes "in
     an Alliance city, open to both" (LFGDungeons Faction -1), Defensive Stance "+80% threat" (tooltip 71 zelf GEMETEN).
   - Bloodrage "20% of your base health …" (A+B); Spearing Strike "Battle Stance only … mounted enemies … knocks riders off"
     (tooltip 1310222 zelf GEMETEN); FWADV_WAR_7 `<S:12281>` → `<S:1290261>` (A3+B3; 12281 hangt aan geen node) in alle talen.
   - Macroteksten: Taunt/Revenge "(from level 16)", Shield Bash "Pummel … (from level 38)" (trainer GEMETEN), Mortal Strike
     Hamstring "(Battle or Berserker Stance)", Death Wish "Bloodrage (costs some health)", Berserker Rage "hits you take",
     Retaliation "up to 30 times" (ProcCharges 30), Disarm "only … an enemy that holds a weapon (most beasts do not)",
     Charge "+ (with Vanguard, Charge also works in Defensive Stance)".
   - Code: `WarriorChargeTpl` (ForeverMacros) — met Vanguard 1310317 `[nocombat,stance:1/2]`; keys12 SHIFT-C = Spearing
     Strike (Battle). Randgeval (B2 releasepoort, niet gebouwd): Warrior zonder Defensive Stance-quest + Vanguard → stance 2 =
     Berserker; voorstel later `[bonusbar:1/2]`, eerst testen.
   - ⚠️ Eigen fout teruggedraaid: "For threat: hit and expertise" → "hit" was fout (ik mat alleen ItemSparse bonusStat 37;
     Expertise bestaat wél: DB2 30919/1213201 + 6 gidsen, releasepoort B1). Overal weer terug, ook in 6 talen.
   - VERWORPEN: tank Agility vóór Strength (derde check: meeste gidsen 21 nov-11 dec zetten Agility eerst; code klopt).
   - ⏭️ Open, niet gebouwd: Paladin- en Druid-tankblok (ForeverHowToPlay r.1154/1167) zeggen "Hall of Thanes for the
     Alliance" → meenemen in hun eigen controleronde. Releasepoort-B1 vond de tank-stats-zin te stellig ("Stamina first";
     drie gidsen zetten Expertise/Hit eerst) — oude tekst, één helper. Bloodrage "a bit more" = precies 10 Rage over 10 s.
   TESTLIJST "12 dec (Warrior-controleronde)".
   ✅ **Mage KLAAR** (commit 771084a deels, rest in de volgende commit): controleronde 3×A+B (`MAGE_CONTROLERONDE_*`: A1
   0F/2T, B1 0F/1T, A2 1F/4T, B2 3F/5T, A3 0F/1T, B3 0F/2T); derde check `MAGE_DERDE_CHECK_2026-12-12.md`; releasepoort
   `RELEASEPOORT_MAGE_ZINNEN_2026-12-12.md` + `RELEASEPOORT_MAGE_{A,B}{1,2}_2026-12-12.md`: **0 FOUT in alle 4, poort dicht**.
   Gebouwd: Improved Channeling "5 points; with all 5 … 70%" (HowToPlay Arcane "10:"); macroteksten Arcane Wrath "PoM (from
   30) … AP (from 40)", Ice Block "Cold Snap (Frost talent, from 30)", Ice Lance "Cone of Cold (from 26)", Arcane Power "then
   Arcane Blast if you have it (Arcane Blast waits until a channel ends)" (A2+B2 releasepoort: "never cuts off a channel"
   beloofde te veel); FWADV_MAG_7 + zwaard-scroll 277489 (16 scrolls: 12 staf, 3 dolk, 1 zwaard, GEMETEN SpellEquippedItems);
   ForeverMainStats MAGE class-rij `equal = true`. Code: `MageArcanePowerTpl` (zonder Arcane Blast 400574 geen AB in de
   macro; AP vraagt alleen PoM, TraitEdge 124786); `/stopcasting` uit de Arcane Wrath-macro (3,5 s cast brak zichzelf af).
   Alle talen (it heeft FMAC_S_MAGE_* niet; valt terug op Engels).
   - VERWORPEN: Ice Barrier + Cold Snap (Cold Snap is de enige ouder, edge 124783); "after Arcane Blast" (edge 136763);
     keys12 zonder Arcane Intellect/Brilliance (ForeverBlock.lua:74-76 leest `pair` al, zelf GEMETEN); KEEP_ALWAYS.MAGE
     Mage Armor (al geregeld: noot "(mana runs out before your health? Mage Armor instead)", HowToPlay r.2534, Rob 1 dec).
   - ⏭️ Open: Conjure Water/Food-getallen (HowToPlay r.182, A1 T2; derde check ONBESLIST, niet gemeten: 10145 stap 2,25,
     10140 maakt 10, tuning-spell 442543). Releasepoort-B2: Arcane Power kan bij een tweede druk wegvallen (Classic-bug
     2020; Forever niet gemeten) → TESTLIJST; zo ja `!{12042}`. Fire Blast/Ice Lance delen 8 s (Category 19) — tekst noemt
     Fire Blast als keuze, niet fout.
   TESTLIJST "12 dec (Mage-controleronde)".
   ⚠️ Les: de voordeur (`probe_job.txt`) botste weer vaak; 4 tegelijk is het maximum. Helpers met >5 punten lopen tegen 60
   beurten: stuur "schrijf NU je rapport".

⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 12-12 (7) of later) — KLUS 6 GAAT DOOR** (Sparring 12-12; Rob letterlijk: *"Ja ik
   volg je advies."*). Hunter, Rogue, **Warrior, Mage KLAAR** (zie Bouwchat 12-12 (6) hieronder).
   🥇 ✅ AF (Bouwchat 12-12 (7)) — **EERST** (Sparring 12-12, na Mage): **Conjure Water/Food-getallen meten en goedzetten**, zoals bij de drankjes
   (ForeverReadyBoardData). Tekst: ForeverHowToPlay.lua Mage class-blok ~r.182 ("2, plus 2 per level, up to 20"). Meet in
   Forever DB2 (gamedata db2: SpellEffect/ SpellLevels per rang, ook 10140 water lvl 60 = 10?, 10145 Sweet Roll stap 2,25?,
   tuning-spell 442543 op de water-tooltips) en in ForeverTrainerData welke rangen van de trainer komen. A1-rapport
   `MAGE_CONTROLERONDE_A1_2026-12-12.md` T2 en `MAGE_DERDE_CHECK_2026-12-12.md` punt 1 hebben de kandidaten. Daarna pas:
   Volgende: **Warlock, Paladin**, dan Shaman, Druid, Priest. **Twee classes per bouwchat.** Paladin/Druid: neem ook "Hall of Thanes for the
   Alliance" (HowToPlay r.1154/1167) mee — hij is open voor beide (Warrior-tekst zegt nu "in an Alliance city, open to both").
   Briefs: zie de WARRIOR_/MAGE_-rapporten (kop) of deze aanpak; regels per class-blok: grep `^\t<CLASS> = {`.
   Per class dezelfde aanpak als Hunter/Rogue:
   1. Volledige controleronde level 1-60, A + B allebei mh-research (Opus), **3 stukken per class** (zoals de Rogue):
      stuk 1 = ForeverHowToPlay class-blok + rol-blok (grep `^\t<CLASS> = {` in Modules/ForeverHowToPlay.lua); stuk 2 =
      ForeverMacros-sjablonen + FMAC_*<CLASS>* + ForeverBlock_<Class>.lua + FHOWTO_EARLY/AOE-rijen + ForeverBuffs-deel;
      stuk 3 = FWADV_<CLS>_*, FRACE_*_<CLS>, ForeverMainStats/ForeverDirection/ForeverTalentNext. Rapporten
      `docs/forever/<CLASS>_CONTROLERONDE_{A,B}{1,2,3}_<datum>.md`. Briefs: kopieer die van de Rogue (zie dit blok).
   2. A+B eens (of zelf GEMETEN) → bouwen in alle talen (en+nl zelf, rest mh-writer; esMX.lua apart nakijken bij namen).
   3. Twijfels van maar één helper → beslissende derde check (mh-research), deels zelf in de code; bevestigd = bouwen.
   4. Als laatste de releasepoort-ronde (lijst van nieuwe zinnen + 2 delen × A mh-research-a / B mh-research).
   Per class een korte melding aan Sparring. Geen release. Priest: Power Infusion pas aanpassen NA de tuning van 16 dec
   (EU) — eerst in DB2 meten.
   ⚠️ Lessen van vandaag: (a) alle helpers delen één `probe_job.txt` (zelfde sessie-id) → ze botsen; zeg in elke brief
   "controleer dat de regel `job:` de jouwe is", en start niet meer dan ~4 tegelijk. (b) Helpers lopen tegen 60 beurten:
   houd stukken klein; bij de grens: SendMessage "schrijf NU je rapport". (c) Een getal per talentpunt staat in een
   rank-curve (TraitDefinitionEffectPoints → CurvePoint), niet in SpellEffect; een helper die alleen SpellEffect leest
   meldt vals "fout" (Flash of Steel, Boot Knife). (d) Sonnet-A keek in de Classic Talent-tabel; Forever-levels komen uit
   TraitCond (B1 zag dat goed).

🧱 **BOUWCHAT 12-12 (5): Hunter-bouwlijst 1-6 GEBOUWD** (opdracht van Bouwchat (4) via de ingang; punt 6 = Rob via
   Sparring, letterlijk: *"Altijd vecht-aspect (Aanbevolen)"*). Geen release. Rob test vandaag niet. TESTLIJST "12 dec
   (Hunter-controleronde: zes reparaties)".
   1. FMAC_C_HUNTER_PETCARE → "No pet: Call Pet. Pet dead: hold Shift for Revive Pet. Otherwise: Mend Pet (from level 12)."
      Alleen tekst (macro-code ongewijzigd; `[@pet,dead]` doet in Forever niets, AFGELEID uit Robs melding 10 dec).
   2. FMAC_C_HUNTER_MELEEWEAVE "otherwise" → "and Raptor Strike on your next swing".
   3. Ctrl-Z-drankje: NIEUW `ns.ForeverBestConsumable(listKey, lvl, have, maxHealth)` (ForeverReadyBoardData.lua, onderaan).
      hpot = grootste verwachte heal nu (pct × UnitHealthMax voor Restored), groepen gewoon+rejuv → Discolored → SoD; gelijk =
      lijstvolgorde. Andere lijsten: lijstvolgorde zoals voorheen. Gebruikt door KeyBlock FixedWant (dus ook de Ctrl-Z-swap)
      en ForeverHowToPlay StoneLines. heal-getallen GEMETEN (DB2 1.60.1.71346, ItemXItemEffect→ItemEffect→SpellEffect
      Effect 10 BasePointsF = gemiddelde): Minor 100, Lesser 200, Healing 400, Greater 650, Superior 1000, Major 1750,
      rejuv 150/938/2000, Discolored 200-3500, SoD 1500/650, Restored = Effect 136 30%. De oude getallen waren ~80%.
      Offline: scratch potiontest 13/13. ✅ Daarna (Sparring) ook mpot: meeste mana nu (Restored Mana 282013 = spell
      1312702 Effect 137, 20% × UnitPowerMax(player,0)); mana-getallen GEMETEN, klopten al. potiontest 19/19.
   4. Rapid Fire BM + MM "(…cooldown 5 minutes; Rapid Killing makes it shorter)" (DB2 415405 zelf nagemeten).
   5. Volley-regel in "What comes later" (DB2 1510 nagemeten); FWADV_HUN_1 + <S:1978> "and your other shots"; SV "From 30, in
      the row of Strider Kick: …"; Trueshot Aura "party or raid within 45 yards" (DB2 19506); FWIW_REAGENTS_B "(bow or
      crossbow)"; code-commentaar SV-AOE (Category 2: Multi/Aimed 6 s, Strider Kick 8 s).
   6. ForeverBuffs hunterAspect `neverPick` Cheetah + Pack: niet onthouden (CHOICE_OF), oude "last" overgeslagen, niet in de
      tooltip-lijst (NEVER_PICK). Cheetah/Pack AAN telt nog als aanwezig. Aspect-macro FMAC_C_HUNTER_ASPECTS ongewijzigd.
   en + nl van mij; de/fr/es/esMX/pt/ru/it door mh-writer (van ons).
   🔴 Releasepoort: deze nieuwe Hunter-zinnen zijn nog niet door een eigen controleronde gegaan.
   ✅ **ROGUE-controleronde gedaan + gebouwd**: 3 stukken × A + B (allemaal mh-research, Opus): 1 = ForeverHowToPlay class
   294 + rol 781; 2 = macro's, ForeverBlock_Rogue, FHOWTO_EARLY/AOE/dagger, poisons; 3 = FWADV_ROG, FRACE_*_ROG, MainStats/
   Direction/TalentNext. Rapporten `docs/forever/ROGUE_CONTROLERONDE_{A,B}{1,2,3}_2026-12-12.md`. Tellingen: A1 1F/1T, B1
   1F/1T, A2 0F/6T, B2 1F/6T, A3 0F/4T, B3 1F/2T. ⚠️ Alle zes deelden één scratchpad (probe_job.txt); ze botsten soms en
   checkten zelf de "job:"-regel. Volgende keer: elke helper een eigen job-bestand of na elkaar.
   Gebouwd (A+B eens, of zelf GEMETEN):
   - Seal Fate (HowToPlay Assa 30): "can give you an extra point (a 33% chance per talent point, so always with all 3)"
     (A FOUT + B TWIJFEL; CurvePoint 83040 33/66/100 zelf nagemeten).
   - Opener-macro FMAC_C_ROGUE_OPENER: levels erbij (Ambush 18 + dagger, Cheap Shot 26, Garrote 14) (A T1 + B F1).
     Pick Pocket-macro: Cheap Shot 26, Garrote 14 (A T2 + B T3). Cold Blood-macro "(once you have Mutilate)" (A T4 + B T4).
     Stealth-macro Sprint en Finisher-macro Slice and Dice "(from level 10)" (alleen A T3, levels zelf GEMETEN in
     ForeverTrainerData). Levels allemaal GEMETEN in ForeverTrainerData.
   - FWADV_ROG_4 Mutilate "…up to 5 levels sooner with the Legacy perk Talented" + ForeverDirection.lua: het talent-level
     in het richtingblok gaat nu door ns.ForeverTalentLevel (A T2 + B F1; TraitCond 43439 30 punten).
   - FWADV_ROG_5: Hemorrhage "with a dagger equipped", Ghostly Strike "in your main hand" (A T4 + B T2).
   - ForeverBlock_Rogue.lua kop-commentaar "C stays empty" bijgewerkt (A T6).
   NIET gebouwd: Flash of Steel "2 seconds" (B FOUT "2.5") — A mat de rank-curve 128124: -400…-2000 ms, ZELF nagemeten →
   "up to 2 seconds" klopt, B had het mis. Preparation-lijsten (A T1): de tooltip zegt "your other Rogue abilities"
   (GEMETEN 14185); onze zinnen noemen voorbeelden → niet fout.
   ⏭️ Open (één ronde, niet gebouwd, voor Sparring): Crippling Poison ontbreekt in FWIW_POISONS_B (A3 T1); de gif-knop
   (ForeverBuffs 411-422/562-571) neemt het eerste gif uit de lijst, ook Crippling/Wound boven Instant (B2 T2, code);
   shankvenom-rij kijkt naar Mutilate i.p.v. talent Venom 1329328 (B2 T1); Ghostly Strike laat Ambush/Garrote zonder
   Stealth toe, het blok toont ze alleen in Stealth (A2 T5 + A3 T3, ontwerpkeuze); Backstab/Ambush dagger niet in de
   Ghostly-macro (B2 T5); Blind/Vanish-macro noemen geen poeder (B2 T6). In het spel testen: Mutilate met dolk + zwaard
   (B3 T1: DB2 noemt geen off-hand-eis).
   ✅ **Derde check** (Sparring 12-12, vaste ja controleronde: "Wat bevestigd is, bouw je meteen … Wat niet bevestigd is,
   valt af"). Rapporten `docs/forever/ROGUE_DERDE_CHECK_2026-12-12.md` en `KLUS2_DERDE_CHECK_2026-12-12.md`.
   - BEVESTIGD + gebouwd: Crippling Poison in FWIW_POISONS_B (+ _K) "(20) … 50% slower for 12 seconds (30% chance)";
     Blind-macro "Blind costs a Blinding Powder", Preparation-macro "Vanish costs a Flash Powder" (SpellReagents 2094→5530,
     1856→5140); Druid tank Lacerate "build it to 5 stacks, then keep casting it as your filler … (they last 15 seconds)".
   - BEVESTIGD in de code (zelf GEMETEN) + gebouwd: gif-knop koos het hoogste level van ELKE soort (Crippling II 50 boven
     Instant IV 44) → ForeverBuffs POISON_PRIO/PICK_ORDER: Instant, dan Deadly, dan de rest (ItemSparse-namen nagemeten).
   - VERWORPEN: Shank/Venom-macro (Mutilate vraagt Venom, TraitEdge 136775); Ghostly Strike (tekst r.337/830 legt het al
     uit); Aggression-volgorde (tuning alleen %, gidsen na 7 dec zelfde plek); Bear Form threat (+115%, ongewijzigd);
     Chain Lightning mana (2,2× Lightning Bolt). Hemorrhage 40% klopte al (B1).
   ✅ **Releasepoort-ronde gedaan, POORT DICHT** voor de Engelse class-zinnen van 12 dec: lijst
   `docs/forever/RELEASEPOORT_ZINNEN_2026-12-12.md` (27 zinnen: tuning, Hunter, Rogue, Druid), 2 delen × A (mh-research-a) +
   B (mh-research), rapporten `RELEASEPOORT_{A,B}{1,2}_2026-12-12.md`. FOUT: 0 in alle vier. Twijfels gewogen:
   - A1 zin 2 Boot Knife "can" → klopt (rank-curve 83008 20-100%, Rogue-A1). A1 zin 7 Call of Thunder "from 20" → B1 mat
     de Forever-TraitCond (30 klopt; A keek in de Classic Talent-tabel). A1 zin 27 Lacerate 25 → class_check TraitCond.
   - A2 (beurtengrens): 15 en 22 niet nagekeken door A (wel door B2: OK). Twijfels 13/18/25 waren eerder vandaag GEMETEN.
   - B2 zin 16: ✅ daarna gebouwd (Sparring): mpot heeft nu ook de 3 rejuvenation-drankjes (mana 1600/938/120, GEMETEN);
     Discolored telt in hpot op netto heal = 25% ("you also suffer $s2% of that amount over time", $s2 = 75, GEMETEN
     Spell 1231578/1244863), in dezelfde groep; SoD blijft laatst. potiontest 26/26. B2 zin 26: een steen op het wapen blokkeert het
     gif-aanbod ("something is on it already"), al vóór vandaag; FWIW_POISONS_B zegt dat beide samen kunnen → TESTLIJST.
   Niet in de poort: de vertalingen zelf (alleen lint-markup + de vertaler die namen in het bestand/DB2 opzocht).

🧱 **BOUWCHAT 12-12 (4): klussen 1, 2, 3 en 6** (Rob via Sparring, letterlijk: *"Begin maar met 1, 2, 3 en 6."*). Geen
   release. Rob test vandaag niet.
   ✅ **Klus 1 Omnium Folio-rune (DELVE_CHEST_FLOODED_HINT/_INSIDE/ALL_SKIPPED_FLOODED): KLOPT, niets veranderd.**
   Ronde A (mh-research-a) en ronde B (mh-research), onafhankelijk, allebei: geen hotfix (2-11 dec, GEMETEN, Blizzard
   24315749 + forum 2437078) noemt Ice Wall, Flooded Chamber, Hexmask of de delve. 7 dec = rune proc't vaker (Lingering-
   doelen, RPPM-telfout); 8 dec = Critical Mass trekt geen doel meer in combat, DPS krijgt evenveel procs; 4 dec = runes
   kiezen geen out-of-combat doel meer ALS het hoofddoel immuun wordt. Namen GEMETEN (12.1.7.71423): 1279599 Rune of
   Unleashed Fire (subtitel Core Rune), 1308804 Fiery Hexmask Familiar, npc 270937 Ice Wall. "Frost does nothing" =
   GEMETEN door Rob 23 okt (Frost Mage, combat log; archief "ijsmuur Flooded Chamber"). Open (AFGELEID, niet gemeten): of de
   4 dec-fix de muur als doel uitsluit; B ziet geen reden (wie de muur target, heeft hem als hoofddoel). Geen speler-
   melding na 4 dec gevonden, niet "werkt" en niet "stuk". → één test in het spel (TESTLIJST "12 dec (ijsmuur)").
   Bewust NIET veranderd: "Core Rune Rune of …" (A: dubbel "Rune"; leest raar maar is niet fout; 8 talen voor cosmetica).
   ✅ **Klus 2 Class Tuning Forever 7 dec (Druid, Paladin, Priest, Rogue, Shaman).** Per class ronde A + ronde B, allebei
   mh-research (Opus), onafhankelijk; bronnen GEMETEN: Kaivax forum 2438971 + Blizzard "WoW: Forever Hotfixes" 24315281
   (t/m 11 dec), DB2 forever 1.60.1.71346. Gebouwd (A+B eens, of A twijfel + B fout; vaste ja controleronde):
   - Rogue Mutilate "20% more damage on a poisoned enemy" → 50% (A+B FOUT). Boot Knife-zin + "when it does, your next
     finisher costs 10 Energy less" (A twijfel, B fout).
   - Paladin Seal of Fury "a small shield" → "an absorb shield as big as the seal's Holy damage on that hit" (100% i.p.v.
     50% van de schade, GEMETEN DB2 20163 $m2=100); zelfde in FWADV_PAL_4 (A twijfel, B fout).
   - Shaman Lightning Mastery cooldown 3 → 2 minuten (A+B FOUT, DB2 16166 = 120000 ms). "Maelstrom Weapon only helps
     Lightning Bolt" → "The stacks only work for Lightning Bolt (faster, cheaper and stronger)" (het talent geeft nu ook
     spell hit; A+B FOUT). Elemental "mana costs very high" + "(from 30 Call of Thunder halves …)" (A+B twijfel, zelfde
     voorstel).
   - Druid 0 fouten (A+B). Priest 0 fouten (A+B).
   - en + nl van mij; de/fr/es/esMX/pt/ru (+ it voor FWADV_PAL_4) door mh-writer (van ons). git diff: 6 regels per
     ForeverHowToPlay_<taal>.lua, 5 in Translations2026, 1 in enUS/nlNL/ruRU. class_check 0 FOUT / 0 NAKIJKEN, lint 0 HARD,
     check_drift alleen de 3 oude keys.
   🔴 Releasepoort: de NIEUWE zinnen zelf zijn nog niet door een aparte controleronde gegaan (ze komen uit de A+B-rondes).
   Vóór een release: mini-controleronde A+B op deze 7 Engelse zinnen + de vertalingen.
   ⏭️ Open, NIET gebouwd: Druid B-twijfels (A zag ze niet): "Lacerate … until it has 5 stacks" (gidsen na de tuning: blijven
   gebruiken + verversen) en "Bear Form makes a lot more threat" (nog waar; form-modifier 115% ongewijzigd). Shaman B-twijfel
   "Chain Lightning costs a lot of mana" (A: klopt). Rogue: Hemorrhage 40% en de Aggression-volgorde (Mobalytics van vóór de
   buff) — alleen B, AFGELEID.
   ⏭️ **Na de reset van 15 dec (US) / 16 dec (EU)**: Kaivax "WoW Forever Class Tuning Incoming - December 15" (forum
   2447984): Power Infusion altijd ook op de Priest zelf → ForeverHowToPlay "on yourself or a caster", FHOWTO_EARLY_PINF_FMT
   en FMAC_S_PRIEST_POWERINFUSE aanpassen; Soul Warding 15% → 60% ("costs less" te zuinig). Ook Paladin, Shaman (healing),
   Warrior. Eerst in DB2 meten als het live is.
   🔄 **Klus 6 grote klus, HUNTER (loopt).** Sparring 12-12 bevestigde de opzet: nieuwe controleronde op de huidige stand,
   alle Hunter-teksten 1-60 (How you play, Wat druk je in, toetsenblok, macro's, wapenadvies, Doe dit nu, pet), A en B
   allebei mh-research (Opus), dan bevestigde fouten repareren in alle talen, daarna de ROGUE. Recent werk niet terugdraaien:
   quiver alleen boog/kruisboog (Rob 10 dec goed), dode pet/potion Ctrl-Z/pet-regel (nog niet getest), Rogue verborgen
   talenten (1dbd5bf).
   - Ronde A en B (elk tegen de 60-beurtengrens; rapporten `docs/forever/HUNTER_CONTROLERONDE_{A,B}_2026-12-12.md`):
     A: FOUT 0, TWIJFEL 5 (FWADV_HUN_1 mist Serpent Sting/Concussive/Scatter als "needs a ranged weapon"; Strider Kick
     melee-wapen? (test); Volley 40 ontbreekt in "What comes later"; aspect-knop kan Cheetah/Pack aanbieden (ForeverBuffs
     PickChoice "last" — GEMETEN in de code, keuze-vraag); Scatter/Intimidation "stop a cast").
     B: FOUT 1 = MM "Rapid Fire … cooldown 5 minutes" terwijl dezelfde tekst Rapid Killing op 20 laat nemen (tooltip 415405
     "Reduces the cooldown on your Rapid Fire ability by 2 min", GEMETEN); TWIJFEL 4 (SV "Also in this row" = rij 30 niet 25;
     Trueshot Aura "party or raid within 45 yards"; MM-band 50 noemt Aimed Shot 52; BM Rapid Fire 5 min na Rapid Killing).
     A en B vonden niet hetzelfde → nog niets gebouwd.
   - Wat geen van beiden nakeek, nu in 2 stukken × A+B (rapporten `HUNTER_CONTROLERONDE_{A2,B2}_{X,Y}_2026-12-12.md`):
     X = FMAC_*HUNTER*, FHOWTO_EARLY_* Hunter, FDONOW pet, ForeverPet.lua, ForeverBuffs Hunter, potion-keuze Ctrl-Z;
     Y = FWADV_HUN_*, FRACE_*_HUN, FWIW quiver/ammo, ForeverMainStats/ForeverDirection Hunter, TalentNext MM/SV,
     ForeverHowToPlay Hunter-blokken buiten r.199-252/846-916.
   - X en Y zijn KLAAR (alle 6 rapporten in docs/forever/). Y: A 0 FOUT/1 TWIJFEL, B 0 FOUT/1 TWIJFEL. X: A 2 FOUT/5 TWIJFEL,
     B 1 FOUT/2 TWIJFEL.
   ⏭️⏭️ **VOOR DE OPVOLGER — HUNTER BOUWLIJST** (gewogen door Bouwchat 12-12 (4); vaste ja controleronde = bevestigde fouten +
   advies bouwen, keuzes naar Sparring). ✅ Punt 1-6 GEBOUWD door Bouwchat 12-12 (5), zie het blok bovenaan.
   Bouwen (A+B eens):
   1. FMAC_C_HUNTER_PETCARE (enUS:6108) + ForeverMacros.lua:416-425: "Dead pet or Shift: Revive Pet" klopt niet — een dode
      pet is in Forever geen unit (Rob 10 dec, ForeverBuffs.lua:129-134), dus `[@pet,dead]` vuurt niet en `[nopet]` geeft
      Call Pet. Tekst → "No pet: Call Pet. Pet dead: hold Shift for Revive Pet. Otherwise: Mend Pet (from level 12)." (code-
      variant met ns.ForeverPetDeadWhy() kan ook; tekst is de veilige keuze). 7 talen.
   2. FMAC_C_HUNTER_MELEEWEAVE (enUS:6105): "otherwise Raptor Strike" → "and Raptor Strike on your next swing" (Raptor
      Strike heeft geen GCD, GEMETEN SpellCooldowns 2973 StartRecoveryTime 0). 7 talen.
   3. Potion op Ctrl-Z (KeyBlock.lua:774-791, lijst `hpot` ForeverReadyBoardData.lua:244-273): neemt de EERSTE uit de lijst;
      rejuvenation-potions (bv. Major Rejuvenation 18253, 1600) staan onder Minor Healing (80); Restored 282011 (30%) staat
      op een gok-plek. Advies A+B: sorteer wat je hebt op verwachte heal (procent × UnitHealthMax). Heal-getallen eerst
      meten (ItemSparse/SpellEffect). Belofte staat in CHANGELOG_5185_3 / FMAC_HEAL_DESC. Offline test erbij.
   Bouwen (één ronde, maar GEMETEN):
   4. ForeverHowToPlay.lua:882 (MM) "Rapid Fire … cooldown 5 minutes" terwijl dezelfde tekst Rapid Killing op 20 laat nemen
      (tooltip 415405 "-2 min", TraitNode MM-rij 3; B). Ook :858 BM (Rapid Killing rond 51-52 in de BM-volgorde). Voorstel:
      "(cooldown 5 minutes; Rapid Killing makes it shorter)". Even zelf de tooltip nameten.
   5. Kleine gaten/zinnen (één ronde, zelf even nakijken): Volley 40 in "What comes later" (A); FWADV_HUN_1 + Serpent Sting/
      Concussive/Scatter als "needs a ranged weapon" (A, SpellEquippedItems); SV ":909 Also in this row" = rij 30, niet 25 (B);
      Trueshot Aura "party or raid within 45 yards" (B); FWIW_REAGENTS_B "arrows (bow or crossbow)" (B2Y); Survival AOE-
      commentaar Multi-Shot/Strider Kick delen cooldown (A2Y).
   KEUZE voor Rob (via Sparring), niet zelf beslissen:
   6. Aspect-knop (ForeverBuffs.lua PickChoice/CHOICE_OF, en de aspect-macro FMAC enUS:6156): biedt het LAATST gebruikte
      aspect aan, ook Cheetah/Pack (daze bij een klap, GEMETEN Spell 5118). A en A2X: fout; B2X: in orde. Opties: Cheetah/Pack
      nooit als keuze onthouden (aanbevolen) / laten zoals het is.
   Open, niet meetbaar zonder Rob: Strider Kick zonder melee-wapen? (test); pet-training kost hogere rank volle prijs of
   verschil (ForeverPet.lua:296-300; Beast Training-venster bekijken); Aimed/Multi-macro Ctrl zonder mouseover valt door naar
   Aimed Shot (code-advies A2X T2).
   Daarna: class_check, lint, commit, TESTLIJST, melding Sparring, en dan de ROGUE (zelfde opzet, kleinere stukken per
   helper: A en B liepen bij de Hunter tegen de 60-beurtengrens; deel vooraf op in 3 stukken).
   ✅ **Klus 3 "I have 30 minutes" vinkt zelf af** (ForeverTime.lua). Terwijl het venster open staat: QUEST_LOG_UPDATE,
   QUEST_TURNED_IN, QUEST_REMOVED (pcall) en PLAYER_UPDATE_RESTING → na 0,3 s `Fill(true)` = zelfde plan, per stap
   `StepState`: target "done" als IsComplete (en nog in log) of IsQuestFlaggedCompleted; turnin "done" als
   IsQuestFlaggedCompleted; uit het log zonder inleveren = "gone" (grijs, geen vinkje); herberg "done" als IsResting() én
   alle andere stappen klaar. Vinkje = ReadyCheck-Ready, grijs, Way-knop weg, geel = eerste open stap. Geen nieuwe
   teksten. `/mh time check` print de toestand van het open venster. Offline: oude timetest 26/26, nieuwe timetick 15/15
   (scratch). Events GEMETEN in Forever-gebruik (ForeverStuck, ForeverRestXP); QUEST_REMOVED in Forever NIET gemeten.
   TESTLIJST "12 dec (I have 30 minutes vinkt zelf af)".

🩺 **CHECKUP 12 DEC** (Sparring 12-12). Rob, letterlijk: *"Run weer een complete checkup van onze addons en website …"*
   en *"Alles meteen laten bouwen"*. Lijst van Sparring (S1-S5, M1-M13, F1-F15), punten van lees-helpers; elk punt
   eerst zelf in de code nagekeken. GEEN release. Rob test vandaag niet. NIET aanraken: ForeverWelcomeBack.lua (Rob:
   *"blijf daar maar even van af"*). FAQ-tab wacht op Robs vragenlijst. TESTLIJST "12 dec (checkup)".
   🔧 Ook (Site chat 12-12): `tools/build_site.py` guides krijgen skip-link `<a class="skip" href="#main">` +
   `<main id="main">`. Script NIET opnieuw gedraaid.
   ✅ **Blok S (snelheid):**
   - S1 CombatSafety: cast-start doet niets als de module uit staat én /mhcsdebug uit (Evaluate/Announce eisen
     Enabled(); DebugPrintCast heeft eigen schakelaar → blijft). Eén vaste FlushPendingCasts + wachtrij unit→tijd;
     elke unit wacht nog steeds ≥0,1 s (wie later binnenkomt, gaat met een volgende flush).
   - S2 ActionPrompt Schedule(): uit (en geen `/mh prompt test`-proef) = frame verbergen en stoppen, geen timer.
     Vaste callback RunScheduled.
   - S3 DispelCapture: scan-rij via vaste LogScanRow(scanned, seen), geen closure per UNIT_AURA.
   - S4 SavedVarCleanup DUMPS + ptrProbe, ptrProbeCast, ptrProbeSecret (GEMETEN: alleen PtrProbe.lua-commando's
     schrijven/lezen ze). ❌ **dispelLookupLog en dispelRecentIds NIET toegevoegd**: DispelCapture leest ze bij elke
     scan (HarvestRecentIds/VerifyLookupCoverage, regels 312/361/698) en de kop van SavedVarCleanup zegt al sinds
     11 sep dat ze er bewust af zijn (kwamen na "yes" meteen terug). Het helper-punt klopte niet.
   - S5 ForeverTravel rit-detector: rideState.pos is één tabel, oude waarden eerst naar locals.
   Commit 9ff61b6. Sparring bevestigde S4 (laten vallen = goed).
   ✅ **Blok M deel 1** (M1, M2, M3, M4, M5, M6, M9, M12):
   - M1 SettingsPage "alles op aanbevolen": Confirm-popup MH_SET_ALL_REC met aantal (ns.CountRecommendedSettings,
     NIEUW in NativeSettings), tooltip SET_RECOMMENDED_TT, regel rechts van de knop SET_ALL_REC_DONE_FMT (aantal dat
     echt veranderde: ApplyRecommendedSettings geeft nu `true, changed`).
   - M2 KEEP_ON_RECOMMENDED + mh_homeSolo, mh_windowsSeveral, mh_windowsPerChar (+ mh_windowScale).
   - M3 NIEUW slider mh_windowScale (SettingsDefs, na mh_fontScale, 50-300%, stap 5%) + ns.SetMainWindowScale (UI.lua,
     één deur voor slider en Shift+wiel; wiel toont 1,5 s "Window size: N%" bovenin het venster). ⚠️ "Standaard"-knop
     NIET als aparte knop: Ctrl+klik op de rij = terug naar 100% (bestaand mechanisme van de pagina, tooltip zegt het).
   - M4 `/mh help` en `/mh ?` (Core.lua, vóór unknown): Forever → overzicht-pagina "cmds"; Midnight → tab
     toolslaunch. UNKNOWN_COMMAND in alle 8 packs kort ("Typ /mh help."). /mh help in MH_COMMANDS (CMDLIST_HELP en+nl).
   - M5 FirstRun: vlag pas bij klik (Ja of Later); Esc = nog één keer bij volgende login (firstRunShows ≥2 = klaar);
     wacht bij gevecht/instance (PLAYER_REGEN_ENABLED, ZONE_CHANGED_NEW_AREA). Oude spelers (firstRunSeen) ongemoeid.
   - M6 SettingsPage MakeBtn: opts.done = 2 s "Done" (SET_BTN_DONE); "Rare-modellen vergeten" vraagt eerst
     (SET_FORGET_CONFIRM); fout in onClick → ns.ErrorLogRecord (NIEUW in ErrorLog.lua, zelfde deur als de rest).
   - M9 knoppen groeien mee + tooltip: SettingsPage MakeBtn (FitButtonToText min w, max 360; ook na taalwissel),
     ToolsLaunchpad openBtn (74-140), MoveMode Done (80-160, tekst eindigt vóór de knop), CommandList cmd-kolom
     (120-200, langer = afbreken, rijhoogte telt cmd mee).
   - M12 ErrorLog: pending → db via dezelfde dubbel-check (zelfde msg = count optellen).
   ✅ **Blok M deel 2 (Bouwchat 12-12 (2))**, elk punt eerst in de code nagekeken:
   - M7 uitleg erbij: SET_BOSSWIN_SCALE_DESC, SET_OPENLOGIN_DESC, SET_COMPACT_DESC (noemt de 8%: GEMETEN UI.lua
     `scale * 0.92`), SET_VAULTPROFILE_DESC (Auto = M+ bij dungeon-beloningen, anders raid: GEMETEN VaultAdvisor.lua
     ResolveContentProfile). Vaktaal weg uit SET_CS_SPEAK_DESC, SETTINGS_HINT, SETTINGS_VAULT_REMINDER_ENABLED_TT
     ("account snapshot" → "voor al je characters": ns.db = account-breed).
   - M8 sub-opties: NativeSettings Tip() zet "Only works while "X" is on." (SET_DEP_FMT) onder de uitleg; naam van de
     ouder uit dezelfde defs. MH's eigen pagina toont die regel nu ook als de ouder AAN staat (grijs). Niets grijs gemaakt.
   - M10 SET_ACCESSALERT_DESC noemt de ene debuff: Devouring Rift (GEMETEN SpellName 440313, build 12.1.7.71423;
     positieve controle 8936 Regrowth) en "dungeon of Delve" (GEMETEN: party/scenario). Tekstvak 570 breed + afbreken,
     paneel groeit mee (Show). 🔴 Nieuwe debuff in ns.DEBUFF_ALERTS = die tekst in alle talen bijwerken (comment staat erbij).
   - M11 ns.ToggleDelvesDashboard en ns.OpenAchievementWindow: in gevecht niets, chat PANEL_COMBAT_BLOCKED (nieuw; de
     SETTINGS_-zin zegt "settings"). Engelse print → DELVES_DASHBOARD_MISSING. `_G.ToggleDelvesDashboard`: GEMETEN niemand
     in de addon roept hem aan (alleen .luarc.json) → nu `MidnightHelper_ToggleDelvesDashboard` (macro's met de oude naam
     werken niet meer; stond nergens voor spelers beschreven).
   - M13 SavedVarCleanup loginregel via SVCLEAN_LOGIN_FMT (het `/mh cleanup`-verslag blijft Engels: gereedschap).
     MidnightHelper.toc kreeg Notes-ruRU (mh-writer). ⚠️ MidnightHelper_Camelot.toc heeft helemaal geen Notes-<taal>.
   - Vertalingen (mh-writer, van ons, niet door moedertaalsprekers nagelezen): de 8 keys van deel 1 + alle nieuwe en
     gewijzigde keys van deel 2, de/fr/es/pt/it + ru.
   - ❌ Niets laten vallen in M. Commit a6222ba.
   ✅ **Blok F (Bouwchat 12-12 (2))**, elk punt eerst in de code nagekeken:
   - F1 ForeverGatherSpots: ROUTE.note + `ns.ForeverGatherRouteNote(kind)` (start / weinig / geen / gestopt, ook bij
     overname van de pijl) en `ns.ForeverGatherSpotsHere(kind)`. ForeverSkillup: regel f.loopNote onder de knop; 0 plekken
     op deze kaart = knop grijs + tooltip FGATHER_ROUTE_NONE; NIEUW `ns.ForeverSkillupRefresh()`. Bestaande teksten.
   - F2 Commands-pagina: klik = ChatFrame_OpenChat(commando tot het eerste argument), NIET uitvoeren; tooltip met het hele
     commando + FOV_CMD_CLICK_TIP; 0 treffers = FOV_SEARCH_NONE; zoektekst getrimd.
   - F3 `ns.ForeverAlternativeCommand` (CommandList.lua FOREVER_ALT) + CMD_FOREVER_TRY_FMT achter de melding. Elk doel
     GEMETEN: keys→/mh mykeys (KeysHub.lua:120 opent in Forever de Keys & macros-tab), quest→/mh stuck, gear→/mh geartip,
     zone→/mh zonetip, bosscard→/mh bosses, fp→/mh flighttimer. "map" bewust zonder (geen tegenhanger).
   - F4 Quiet helpers opnieuw ingedeeld (script, alleen verplaatst): nieuwe koppen FOV_Q_HEAD_LEVELING / _BUFFS / _PROFS;
     sterfvenster → levelen, rare-venster → op je scherm, beroep-waarschuwingen → beroepen. Zoeksprong GEMETEN: gebruikt
     de index uit dezelfde tabel (FocusQuietRow(i)), volgt dus mee.
   - F5 ForeverDirection: vlag measuredOnce; vensters hertekenen altijd, chatregel niet bij de eerste meting.
   - F6 "No choice" alleen bij how == "own".
   - F7 item-treffer → ShowForeverDungeonGuide(map, nil, item): ">" blauw + scrollen; item geladen → ns.ForeverSearchReset().
   - F8 zoekhint/tooltip noemen boss/raid/item + @raid/@boss/@item; dungeonregel 1 eindigt nu op de tabnaam.
   - F9 NIEUW `ns.UTF8Upper` (Core.lua; Latin-1, œ, Cyrillisch). 20 plekken omgezet (ForeverOverview, ForeverRares,
     ForeverTravel 2×, ForeverClassQuests: de "alleen ASCII"-uitzondering is weg). Offline test in echte Lua 5.1
     (scratch upper_test.py): 14/14.
   - F10 Quiet helpers: `sf.SetTop` (NIEUW in ForeverStyle S.Scroll), lijst begint onder de inleiding. Richting-venster
     meet body en voet, opties/voet schuiven, venster groeit (min. 330).
   - F11 RelayoutTabs: krimpt stappen en knoppen (min. 70%) als de kolom voorbij H-16 komt.
   - F12 MapYards: mislukte meting 5 s onthouden i.p.v. de hele sessie.
   - F13 bazengids: focus blijft tot het scrollbereik bekend is én de late refill (0,25 s) geweest is; vangnet 5 s.
   - F14 tandwiel: tweede klik gaat terug naar de pagina van waar je kwam (f.beforeGear); tab-klik wist het.
   - F15 SET_PICKUP_DESC met "on|off" wordt NERGENS getoond (GEMETEN: alleen in locale-bestanden) → niets te doen.
     "Short notice" → overal "Notice" (dropdown = chip). CMDLIST_OVERVIEW: acht tabs incl. Extras (GEMETEN: TABS heeft er 8).
     ⏭️ NIET gedaan: het zonegrens-randgeval van de verzamelroute (ForeverGatherSpots RouteTick) — "alleen samen met de
     offline test"; die test bestaat nog niet.
   - Vertalingen F: mh-writer (van ons).
   ✅ **Blok K (Bouwchat 12-12 (3))**, elk punt eerst in de code nagekeken:
   - K1 EditModeBackup.lua: een snapshot bewaart alleen de ACTIEVE layout (`ActiveOnly`; summary noemt nog alle namen).
     Oude snapshots worden bij de eerstvolgende capture ingekort (`SlimOld`; "before-bars-import" houdt de layout die
     editModeBarsUndo noemt). Toetsenblok: `keyBlockLayoutSaved[naam] = { partial = true, systems = <alleen wat het blok
     veranderde, vergeleken, niet uit een lijst>, owner = CharKey of "account" }`; terugzetten = per (system, systemIndex)
     vervangen (`PutBackSystems`), de rest van de layout blijft zoals hij NU is. Oude volle kopieën zetten nog terug zoals
     vroeger. SaveLayouts geweigerd = kopie weer weg. Opruimen (`ns.MH_EditModePruneGone`, bij login na de capture): een
     kopie met owner waarvan de layout 3 logins op rij ontbreekt; oude kopieën zonder owner blijven (kan een layout van een
     ander character zijn). `/mh editmode` toont de kopieën. Offline test (echte Lua 5.1, nep-Edit Mode, scratch
     editmode_test.py): 24/24, o.a. bars-import + restore = exact vóór, blok + undo = exact vóór behalve een LATER verplaatste
     minimap (blijft), opnieuw neerzetten + undo, oude volle kopie, geweigerde save, opruimen.
   - K2 NativeSettings KEEP_ON_RECOMMENDED: mh_csSpeak en mh_accessAlert = "section"; NIEUW `ns.KeptOnRecommended(var,
     section)`; SettingsPage sectieknop telt en zet ze niet. SET_RECOMMENDED_TT + SET_ALL_REC_CONFIRM_FMT noemen het.
   - K3 NIEUW `ns.AskResetMH` (SettingsPage.lua): keuze 1 `ns.ResetMHSettingsOnly` (alle defs naar rec, anders default;
     NIET mh_locale en toegankelijkheid; verborgen schermen terug), keuze 2 `ns.ResetMHEverything` na een tweede vraag:
     wist MidnightHelperDB behalve `ns.FreshStartKeeps` (editMode*, keyBlock*, locale*, *Snapshot*, *Undo*) en de twee
     toegankelijkheid-schakelaars, dan ReloadUI. Midnight: onderaan de Instellingen-tab (kop SET_RESET_HEAD). Forever:
     onderaan Quiet helpers (action-rij, zoekwoord "reset"). ⚠️ In Forever zet keuze 1 de losse Quiet helpers-schakelaars
     NIET terug (geen vastgelegde beginstand; AFGELEID). Offline test reset_test.py: alles goed.
   - K4 Vault-herinnering: DEFAULT_DB en VaultReminder-fallback chat = false, ping = false; SettingsDefs rec false voor
     mh_vaultChat/mh_vaultPing. MergeDefaults vult alleen ONTBREKENDE sleutels → bestaande spelers ongemoeid (GEMETEN: Core.lua
     MergeDefaults schrijft alleen waar `target[k] == nil`).
   - Vertalingen K: mh-writer (van ons). Commit: zie git log "checkup blok K".
   🔧 K3-nazorg (Sparring, na de K-commit): in Forever kan "Only settings" de Quiet helpers-schakelaars NIET betrouwbaar
     terugzetten (GEMETEN ForeverOverview.lua QUIET: de meeste rijen lezen/schrijven via een eigen ns.Is…/ns.Set… in hun
     module, zonder vastgelegde beginstand; alleen DbFlag/Warn-rijen kennen hun standaard). Dus Sparrings optie 2: de
     vraag-popup zegt het in Forever (SET_RESET_ASK_QUIET_NOTE), FAQ_A19_F ook.
   ✅ **FAQ-tab (Bouwchat 12-12 (3))**: NIEUW Modules/Faq.lua (beide toc's). `ns.FaqBuild(child, {text=…})` = één bouwer,
     klik op een vraag = antwoord klapt open ("+"/"-"), Discord-link in een kopieervak bovenaan (GEMETEN: zelfde link als
     SupportReport.lua). Midnight: tab "faq" (UI.lua TAB_DEFS, zijbalk Tools naast Pop-out windows, LOOK_SCREENS stem
     starthere, RoomLauncher-kaart, NavSearch). Forever: tab rechts na Characters (ForeverOverview TABS, pagina "faq",
     BuildFaqPage/FillFaqPage; zoekbalk vindt hem via TABS). `/mh faq` (Core.lua, MH_COMMANDS CMDLIST_FAQ). Nummers = de
     nummers van de site. Per spel: 8, 9, 18 alleen Midnight; 11, 12, 13 alleen Forever; 7, 10, 14, 16, 19 hebben een
     Forever-antwoord (_F). Elk 🔶-punt GEMETEN: 7 Midnight = /mh help opent Pop-out windows met de commandolijst onderaan
     (Core.lua help → toolslaunch; ToolsLaunchpad BuildCommandList), Forever = "All commands" achter het tandwiel met
     zoekvak, en alleen wat in Forever werkt (CommandItemShown); 10 Midnight "All settings" + zoekbalk, Forever = het
     spel-instellingenvenster (site-chat mat UI.lua); 11 = 8 tabs + Questions; 13 "bij veel ervan" (F3 dekt 6 woorden); 14
     Midnight = zoekbalk + "bijna elk"; 16 Window alleen Forever (PickupUpgrade.lua); 19 = de K3-knop; 20/21 = versies,
     taal, class, zone, laatste 3 MH-fouten, andere addons (SupportReport.lua); 23 zonder "vensters groter". Vertalingen:
     mh-writer (van ons). ⚠️ Site: antwoorden 7, 10, 11, 14, 16, 19, 20 en 21 wijken af van het concept; Sparring kreeg ze.
   ⏭️⏭️ **VOOR DE OPVOLGER VAN BOUWCHAT 12-12 (3) — NIEUWE KLUSSEN** (Sparring 12-12, Rob letterlijk: *"Begin maar met
   1, 2, 3 en 6."*). In deze volgorde. Geen release. Alles in TESTLIJST, IDEEEN en NEXT_SESSION. Zet elk Notion-kaartje
   zelf op Nu en daarna op Af of "Wacht op jou". Per klus een korte melding aan 'Sparring 12-12'.
   1. Delve-tip Omnium Folio-rune klopt niet meer na de hotfix van 7 dec. Kaartje:
      https://app.notion.com/p/4303ebab867e81a9bfced0cf070da9e3. Uitzoeken volgens de modeltabel: ronde A mh-research-a,
      ronde B mh-research. Daarna de tekst repareren, in alle talen.
   2. Class Tuning Forever van ma 7 dec nalopen: kloppen onze class-teksten en "Wat druk je in" nog? Kaartje:
      https://app.notion.com/p/42d3ebab867e8150b851dee70901cac6. Tactisch advies: mh-research in BEIDE rondes.
      Releasepoort: class-teksten pas naar spelers na een schone class_check en een controleronde.
   3. "Ik heb even tijd" (/mh time): de lijst vinkt zichzelf af terwijl hij openstaat. Kaartje:
      https://app.notion.com/p/4333ebab867e8179811bc5b32292225b. Dubbel kaartje
      https://app.notion.com/p/4333ebab867e81bba811cb546aab5f00 → op Vervallen.
   6. De grote klus: alle classes kloppend maken, level 1-60. Kaartje:
      https://app.notion.com/p/4283ebab867e81c0b4b8c8eb954bb02f. 🔴 Begin met de **Hunter**, daarna de **Rogue** (Rob via
      Sparring, letterlijk: *"Giet bij 6, maar met de Hunter en daarna de Rogue."*; "Giet" = goed). De class kiezen op de
      meeste open gaten VERVALT. Ook hier de releasepoort.
   ForeverWelcomeBack.lua blijft NIET aanraken. Laatste commits vandaag: 64be398 (blok K), 85a03d7 (FAQ-tab).
   ⏭️ **VOOR DE OPVOLGER (Sparring 12-12, letterlijk doorgestuurd):**
   1. ✅ AF (zie Blok K hierboven). **Blok K**, Robs letterlijke antwoorden: K1 *"Alleen actieve layout (Aanbevolen)"*, K2 *"Nee, laten staan
      (Aanbevolen)"*, K3 *"Ja, met twee keuzes (Aanbevolen)"*, K4 *"Alleen popup + icoon (Aanbevolen)"*. Uitwerking staat
      hieronder bij K1-K4. K1 raakt Modules/EditModeBackup.lua (MH_EditModeCapture slaat nu `Sanitize(info)` van ALLE
      layouts op, MAX_KEPT 3; restore rond regel 570 en keyBlockLayoutSaved rond 1085/1307): lees de hele module eerst,
      en bewijs undo met een offline test.
   2. ✅ AF (zie FAQ-tab hierboven). **FAQ-tab** "Vragen"/"FAQ" in het MH-venster, Midnight én Forever (Rob: *"Tab in het MH-venster"*), + `/mh faq` in
      ns.MH_COMMANDS (zoekbalk), Discord-link in de tab, klikbare vragen die uitklappen, 7 talen. Bron (Engels is de
      bron, Rob keurde goed met "Gied" = goed): `C:\Users\RobHu\Tools\verhuizing\FAQ_concept_12-12.md` (26 vragen); elk
      🔶-punt eerst zelf meten. Site-chat mat tegen v5.18.5 (site /faq/ is live): 10 = Forever `/mh settings` opent MH in
      de spel-instellingen (UI.lua:5147), Midnight "All settings"; 11 = 8 tabs incl. Extras; 4 = knoppen in de
      Forever-client heten als in Retail; 14 = alleen het Forever-deel (Quiet helpers) en "X" i.p.v. "rode X" — meet waar
      dit in Midnight staat, vul aan en meld Sparring (site past dan aan); 20/21 = `/mh report` geeft "laatste fouten +
      lijst andere addons" (meet Core.lua ~2532); 23 = zonder "vensters groter maken"; 7 = in de addon mag `/mh help`
      erin (zelfde release); zet in docs/SITE_SEIN.md dat de site bij die release vraag 7 bijwerkt en 13 en 19 toevoegt.
   3. **Meld Sparring zodra F3 (✅ gebouwd, deze commit) en K3 klaar zijn**: dan zet de site FAQ-vragen 13 en 19 erbij.
   Geen release, geen tag. ForeverWelcomeBack.lua NIET aanraken.
   📋 **De open punten, letterlijk uit Sparrings lijst** (regelnummers van de lees-helpers, van vóór vandaag; eerst
   zelf nakijken, want ze kunnen niet kloppen):
   - M7 Uitleg voor mh_bossScale, mh_openLogin, mh_compact (zeg ook dat het venster 8% kleiner wordt) en
     mh_vaultProfile. Vaktaal gewoon maken: enUS:9742, :5226, SET_CS_SPEAK_DESC.
   - M8 Sub-opties in Blizzards scherm (SettingsDefs.lua:901-912, de PARENT-tabel): voeg aan de uitleg de zin
     "werkt alleen als X aan staat" toe. Grijs maken NIET.
   - M10 AccessibleAlerts.lua: maak de tekst eerlijk ("nu voor: ...") en geef het tekstvak een breedte.
   - M11 Delves.lua:3823-3848 en Achievements.lua:328-342: InCombatLockdown-check met SETTINGS_COMBAT_BLOCKED. De
     Engelse zin op Delves.lua:3836 via ns:L. Ga na wie _G.ToggleDelvesDashboard gebruikt.
   - M13 SavedVarCleanup.lua:215-226: de melding via ns:L. De toc krijgt een Notes-ruRU.
   - F1 Verzamelroute: zet de reden (geen plekken / weinig / gestopt) als regel onder de knop in het
     Professions-venster, niet alleen in chat. Is er geen plek, dan wordt de knop grijs met een tooltip.
     (ForeverSkillup.lua:817-832, ForeverGatherSpots.lua:920-998)
   - F2 Commands-pagina (ForeverOverview.lua:2059-2077, 5120-5165): een regel "niets gevonden"; de zoektekst
     bijknippen (trim); klik = het commando in het chatvak zetten, NIET uitvoeren; afgekapte tekst krijgt een tooltip.
   - F3 Een MIDNIGHT_ONLY-melding in Forever wijst naar wat Forever wél heeft (keys → Keys & macros/mykeys,
     quest → questhint, gear → geartip, zone → zonetip, bosscard → bosses, fp → vluchttimer, map → wat past). De
     koppeling kies jij en daarna controleer je hem. (CommandList.lua MIDNIGHT_ONLY / FOREVER_VERSION)
   - F4 Quiet helpers (ForeverOverview.lua:1416-1693): rijen onder de juiste kop zetten. Nieuwe koppen mogen ("Tijdens
     het levelen", "Beroepen en verzamelen"), in alle talen.
   - F5 ForeverDirection.lua:146-155: een vlag "eerste keer gemeten" zodat het eerste talentpunt de vensters altijd
     hertekent.
   - F6 ForeverDirection.lua:396: toon "No choice" alleen bij how == "own".
   - F7 Item-treffer in de bazengids: scrollen naar het item en het markeren. Na het laden van itemdata
     ns.ForeverSearchReset() aanroepen.
   - F8 Zoekhint en tooltip noemen boss en @boss/@raid/@item (enUS:6866/6868 + talen). De drie gelijke
     dungeon-treffers krijgen elk een eigen kort achtervoegsel.
   - F9 :upper() op vertaalde kopjes (ForeverOverview.lua:921 … 5778, ForeverRares.lua:646,
     ForeverTravel.lua:1871/2412): één UTF-8-hulp voor accenten en Cyrillisch.
   - F10 Quiet helpers-inleiding (ForeverOverview.lua:1738-1742) en de voettekst van het richting-venster
     (ForeverDirection.lua:404): meet de hoogte en zet de rest eronder.
   - F11 RelayoutTabs (ForeverOverview.lua:5734-5780): krimpen als de kolom voorbij H-16 komt.
   - F12 ForeverGatherSpots.lua:686: een mislukte kaartmeting niet voor de hele sessie onthouden.
   - F13 ForeverDungeonGuide.lua:844-959: focus vasthouden tot het scrollbereik bekend is, in plaats van 1 seconde.
   - F14 Tandwiel-tooltip "Click again to go back" klopt niet (ForeverOverview.lua:2276-2285). Laat de klik echt
     teruggaan, of pas de tekst aan.
   - F15 Teksten laten kloppen: /mh pickup on|off (enUS:453) tegenover window|notice|off (:439); "Short notice"
     tegenover "Notice"; 7 of 8 tabs (enUS:9277).
   - NIET bouwen (ligt bij Rob; K1/K2/K4 zijn inmiddels beslist, zie hieronder): "één gedrag voor de twee
     aanbevolen-knoppen", "meet-modules uitzetten", "KeybindRoles per class laden", "DelveCoach UNIT_TARGET".
   - Let op voor M/F: mijn edits van vandaag verschoven regels in SettingsPage.lua, SettingsDefs.lua (+10 rond 800),
     CommandList.lua, UI.lua (+33 rond 1055), Core.lua en ErrorLog.lua. Zoek op inhoud, niet op regelnummer.
   ⏭️ **Daarna blok F (F1-F15) en blok K** (Robs keuzes via Sparring, letterlijk):
   - K1 Edit Mode-back-ups: *"Alleen actieve layout (Aanbevolen)"*. Alleen de actieve layout bewaren; terugzetten
     blijft werken; keyBlockLayoutSaved liefst alleen wat het toetsenblok verandert; kopieën van verdwenen layouts
     opruimen; offline test bewijst dat undo werkt.
   - K2 Toegankelijkheid: *"Nee, laten staan (Aanbevolen)"*. mh_csSpeak en mh_accessAlert op KEEP_ON_RECOMMENDED, en
     de sectieknop (SectionToRecommended) spaart ze ook. (Vervangt "NIET" uit M2.)
   - K3 *"Ja, met twee keuzes (Aanbevolen)"*: knop onderaan de instellingen, vraagt eerst; keuze 1 "alleen
     instellingen", keuze 2 "ook mijn gegevens". Midnight én Forever.
   - K4 Vault-herinnering: *"Alleen popup + icoon (Aanbevolen)"*. Standaard alleen popup + minimap-icoon; chat en
     pulseren zelf aan te zetten. Bestaande spelers die het zelf instelden NIET aanraken; alleen de standaard.
   FAQ-tab wacht nog op Robs vragenlijst (Sparring stuurt). ForeverWelcomeBack.lua NIET aanraken.

## ▶▶▶ 11 dec (Bouwchat 11-12) — de stand

🌙 **AVONDRONDE BOUWCHAT 11-12 (5)** (Sparring 11-12, Rob test live in Forever). Vijf klussen, volgorde 1-5:
   1 pull-lampje op het monster, 2 dungeonquests in "Vast bij een quest?", 3 low-XP-maat bovenaan, 4 zoekbalk vindt
   bazen, 5 richting uit talenten. Per klus commit + push + seintje Sparring. Geen release.
   ✅ **1 pull-lampje op de nameplate.** Rob: *"die hangt midden in mijn scherm, terwijl ik hem eigenlijk dan liever
   bovenop mijn target heb."* `ForeverPull.lua` Place(): 1) `C_NamePlate.GetNamePlateForUnit("target")` zichtbaar →
   BOTTOM op plate TOP; 2) TargetFrame zichtbaar; 3) midden. Reden (ook "nameplates uit") in `/mh pull` "place:".
   NAME_PLATE_UNIT_REMOVED kijkt een frame later opnieuw. AFGELEID, niet gemeten: GetNamePlateForUnit in Forever.
   /reload genoeg. TESTLIJST "11 dec (pull-lampje op het monster)".
   ✅ **2 dungeonquests in "Vast bij een quest?".** Rob: *"Slaying the Beast en de Power of Destroy. Dat zijn toevallig
   Dungeon Quest."* Nieuw `ns.ForeverDungeonForQuest(q)` (ForeverDungeonQuests.lua): q → dungeonrij uit
   ns.ForeverDungeonList() via ns.FOREVER_DUNGEON_QUESTS (GEMETEN: 5725 en 5761 staan onder RFC). ForeverStuck Place():
   QuestieDB → teken van het spel → NIEUW ingang van de dungeon (src "dungeon"; Weg = d.go() van het dungeonvenster).
   Wel een plek maar dungeonquest (niet klaar) → tweede regel "Dungeonquest: …". Nieuwe key FSTUCK_DUNGEON_FMT, 7 talen
   van mij (woorden uit FDQ_TITLE_FMT van elk pack). /reload genoeg. NIET in het spel gezien.
   ✅ **3 low-XP-maat bovenaan.** Rob: *"Geen idee waar het op gebaseerd is."* ForeverStuck Fill(): head + grijze regel
   FSTUCK_NORM_FMT (mediaan van ALLE quests binnen ±2 levels, dus incl. de quest zelf; het label per quest blijft
   "de andere" — kan bij 3-4 quests een fractie verschillen, bewust) of FSTUCK_NORM_NONE_FMT (te weinig). Geen XP in
   het hele log (bv. level 60) = geen regel. Scroll begint op -96 i.p.v. -70. 7 talen van mij (XP-woord per pack).
   ✅ Rob testte 1-3 (via Sparring): *"werkt keurig"*.
   ✅ **4 zoekbalk vindt bazen.** Rob: *"ik vind dat we ook de bosses en dat soort dingen allemaal moeten kunnen vinden
   in de zoekbalk."* ForeverDungeonGuide.lua: NIEUW `ns.ForeverGuideBosses()`, `ns.ForeverGuidePlaces()`,
   `ns.ForeverGuideLoot()` (alles uit ns.FOREVER_DGUIDE, dus dungeons + raids; GEMETEN 266 + 21 npc-regels in de data);
   `ns.ShowForeverDungeonGuide(map, boss)` = tweede parameter markeert hem blauw (">") en scrolt erheen (1 s lang door
   de late refills heen); andere dungeon kiezen = markering weg. ForeverOverview SearchRows: per gidsplek een rij (raids
   stonden er nog NIET in; dungeons wel, via het dungeonvenster), per baas (naamplaatnaam + Engelse naam als zoekwoord),
   per gids-item (clientnaam; nog niet geladen = deze keer niet, wordt aangevraagd). Hele soort GEMETEN in de gids-tekst:
   dungeon/raid, baas, items, info-regels en tips; info/tips zijn zinnen, geen namen → bewust niet in de index.
   Wat de zoekbalk nog niet vindt (andere vensters): dungeonquest-titels (dungeonquest-venster). Niet gebouwd.
   ✅ **5 richting uit je talenten.** Rob: *"als een speler van tank naar DPS wisselt, moet hij steeds teruggebruiken.
   Ja, doe dat inderdaad, maar dat we het kunnen zien aan de talenten."* ForeverDirection.lua `ns.GetForeverDirection()`
   geeft nu band, naam, how ("own"/"talents"). Regel: eigen keuze telt als ns.db.foreverDirectionAt[GUID] (NIEUW: de
   talent-gok op het moment van kiezen) == de huidige gok, of als de talenten niets zeggen; anders de gok
   (ns.ForeverSpecBand, memo 2 s). Oude keuzes zonder "at" tellen alleen bij geen/gelijke punten (bewust: Robs wens).
   Events PLAYER_TALENT_UPDATE/ACTIVE_TALENT_GROUP_CHANGED/CHARACTER_POINTS_CHANGED/TRAIT_CONFIG_UPDATED → 1 s later
   opnieuw; anders dan vorige band → ForeverDirectionChanged + chat FDIR_FROM_TALENTS_CHAT_FMT (niet bij login).
   Vraag-kaartje: geen kaartje meer als je talenten al iets zeggen. Nieuwe keys FDIR_FROM_TALENTS_FMT/_CHAT_FMT,
   en/nl/ru + de/fr/es/pt (Translations2026, woorden voie/camino/caminho van het pack), van mij. AFGELEID, niet gemeten:
   welke van die 4 events Forever vuurt bij een spec-wissel (pcall-registratie; de memo + PLAYER_ENTERING_WORLD dekken
   het als er geen vuurt, dan pas bij volgende vraag). /reload genoeg.
   🅿️ **Nieuwe wens Rob (via Sparring, 11 dec avond), NIET gebouwd:** het lijstje van `/mh time` ("I have 30 minutes")
   moet zichzelf afvinken terwijl het open staat. Notion "Geparkeerd". IDEEEN "lijstje van /mh time vinkt zichzelf af".
   🛑 **Bouwchat 11-12 (5) stopt hierna** op verzoek van Sparring (Rob slaapt). Alle 5 klussen gebouwd en gepusht.

⏱️ **KLUS 2 "IK HEB 30 MINUTEN" GEBOUWD (Bouwchat 11-12 (4)).** Nieuw `Modules/ForeverTime.lua` (alleen Camelot.toc
   → HERSTART). Venster op aanvraag: overzicht → Tools "I have some time" (FTIME_TOOL_NAME) of `/mh time [N]`
   (Core: Forever-route vóór de retail-TimePlan; TimePlan.lua staat niet in de Forever-toc), knoppen 20/30/45/60.
   Plekken: `ns.ForeverQuestieQuestSpot(q, want)` — NIEUWE optionele 2e parameter "target"/"turnin" (zonder = oud gedrag,
   ForeverStuck ongewijzigd); geen QuestieDB = quest-markering van het spel op je kaart (alleen doel). Reistijd: vanaf
   jou `ns.ForeverTravelMinutes` (planner, boten/vluchten); tussen latere stops `ns.ForeverWalkMinutes` (NIEUW in
   ForeverTravel.lua: WalkCost × WalkFactor, nil = ander land). Werk per doel 1 + 0,5 per ding, max 8; zonder getallen 3;
   geen doelen 5; inleveren 1 (eigen schatting, AFGELEID). Volgorde: telkens de snelste volgende stop die nog ruimte
   laat om alles wat je begon in te leveren + de inn te halen (rest nearest-first geschat); inleveren altijd na het doel.
   Inn = dichtstbijzijnde vanaf de laatste stop (ForeverVendorFindRows("inn") + foreverRestSpots); geen stap = geen inn.
   Rested XP alleen van nu (GetXPExhaustion). Memo per plan + plan max 1× per 2 s per keuze. `/mh time check [N]`.
   Offline proef (scratch timetest): 24/24, incl. 300 willekeurige questlogs (nooit over tijd, inleveren na doel,
   begonnen = ingeleverd, geen dubbele) en snelheid (25 quests + 120 inns: ~3100 loopberekeningen, nep-tijd).
   NIET gemeten: echte C_Map-snelheid in Forever, hoe goed de minuten kloppen. TESTLIJST "11 dec ("Ik heb 30 minuten")".
   Teksten en + nl van mij; de/fr/es/pt/ru door mh-writer. **Beide avondklussen (1 en 2) zijn hiermee gebouwd.**
   Nawerk op verzoek van Sparring 11-12: (1) `/mh time <getal>` gaat naar de dichtstbijzijnde van 20/30/45/60 (ruRU-
   meervoud "минут" klopt alleen voor die vier); proef 26/26. (2) esMX GEMETEN in de lokale Forever-cache
   GlobalStrings.esMX 1.60.1.71309 (wago gaf een time-out voor 71346): de client zegt "Descansado" (TUTORIAL_TITLE26),
   "descansado", "posada", "Desconéctate"; "PE de descanso" komt niet voor (positieve controle: "descans" gaf 30
   treffers). Gelijk aan esES → geen esMX-regel nodig. Open, niet gemeten: frFR "boss hors instance" vs "Boss mondial"
   en ptBR "chefe mundial" vs "Chefe de mundo" in FPULL_R_BOSS (mh-writer koos, niet tegen de client gelegd).
   🔧 **Twee fixes 's avonds (Sparring 11-12, Rob testte in Forever):** (1) `/mh time` in Forever gaf "alleen in
   Midnight": "time" staat in MIDNIGHT_ONLY (CommandList.lua) en dat blok gaat vóór Core's Forever-route. Nu
   FOREVER_VERSION = { time = "ForeverTimeSlash" }: in Forever niet geblokt als die handler bestaat; Midnight ongewijzigd.
   Hele soort GEMETEN (scratch midonly.py, positieve controle "time" gevonden): van de 63 woorden had alleen "time" een
   Forever-handler; codex/news/folio waren ruis (nagelezen in Core.lua); threat/pull/stuck/welcome/gather/direction staan
   niet in de lijst. (2) Bazengids "Tip: Aanname:" → één label FDG_TIP_ASSUME "Tip (aanname):" in GUESS_COLOR, 7 talen
   (uit de eigen FDG_TIP + FDG_ASSUME-woorden van elk pack); Rob via Sparring, letterlijk: *"Ja, doe maar."*
   TipLine() in ForeverDungeonGuide.lua, beide tip-plekken. /reload genoeg.
   🛑 **Bouwchat 11-12 (4) stopte hierna op verzoek van Sparring (geen opvolger nodig vandaag).**

🚦 **KLUS 1 PULL-STOPLICHT GEBOUWD (Bouwchat 11-12 (4)).** Nieuw `Modules/ForeverPull.lua` (alleen Camelot.toc →
   HERSTART). Lampje (ronde stip, TempPortraitAlphaMask zoals ForeverGatherSpots) + woord Easy/Careful/Risky, parent
   UIParent, geankerd boven TargetFrame; TargetFrame verborgen → vaste plek boven het midden. Alleen buiten gevecht,
   levend monster, aanvalbaar, geen speler, niet tapped door anderen. Regels (eigen drempels): level +1/+2 oranje,
   +3/?? rood; worldboss rood; elite rood alleen / oranje in groep; rare oranje; vijanden via C_NamePlate +
   UnitReaction ≤3 + CheckInteractDistance(u,4) (~28 yd), niet target/dood/speler: 1 oranje, 2+ rood; nameplates uit
   (cvar nameplateShowEnemies) = tooltip zegt het, telt niet mee; health <60 oranje / <35 rood; mana (powertype 0) <25
   oranje. Kleur = slechtste reden; tooltip = één regel per reden. Secret level/kind = geen lampje + reden.
   Opzij: Scoutkin geladen → `Pfadfinder.ModulAn("pull_check")` (Scoutkin's publieke schakelaar; alleen aangeroepen, geen
   code overgenomen); aan of onleesbaar = MH zwijgt. Rob HEEFT Scoutkin → zijn test via `/mh pull test` (20 s, slaat
   alleen schakelaar + Scoutkin over, zelfde Update). Stille helpers FPULL_SW (ns.db.foreverPull, standaard aan),
   `/mh pull` = beslissing + reden + plek + redenen. Teksten en + nl van mij; de/fr/es/pt/ru door mh-writer.
   Offline proef (scratch pulltest, nep-client): 48/48 goed. AFGELEID, niet gemeten in Forever: nameplate-tokens,
   CheckInteractDistance op vijanden, TargetFrame-plek. TESTLIJST "11 dec (pull-stoplicht)", IDEEEN, OPZIJ_GAAN deel A,
   SITE_SEIN. Volgende: klus 2 "Ik heb 30 minuten" (let op: `/mh time` bestaat al in retail, Core.lua:1496 ShowTimePlan).

🆕 **AVONDKLUSSEN 11 DEC (Bouwchat 11-12 (3)).** Rob via Sparring 11-12, letterlijk: *"1, 2 en 7."* (Sparrings
   ideeënlijst). Volgorde 7 → 1 → 2. Alles Forever, geen release; per klus TESTLIJST + IDEEEN + Notion-kaartje.
   ✅ **7 "weinig XP"-label GEBOUWD** (`ForeverStuck.lua`): oranje FSTUCK_LOW_XP achter "+X XP" als xp < ¼ van de
   "gewone quest op jouw level". **Maat (vastgelegd):** de MEDIAAN van GetQuestLogRewardXP van de ANDERE quests in je log
   met questlevel (C_QuestLog.GetInfo .level) binnen ±2 van UnitLevel, alleen bij ≥3 zulke quests; anders geen label.
   Waarom zo: alleen clientdata (geen vaste XP-tabel in de client gevonden of gezocht; QuestieDB's xpDB is andermans
   data); mediaan zodat één elite-quest de rest niet "laag" maakt; "andere" zodat de quest zichzelf niet meetelt.
   Niet op 60 (QuestXP geeft daar al nil). `/mh stuck check` print per quest de maat en LOW/not low/te weinig.
   Teksten 7 talen van ons ("wenig EP", "peu d'XP", "poca XP", "pouca EXP", "мало опыта"; XP-woord volgt FSTUCK_XP_FMT
   van hetzelfde pack). Offline proef (scratch lowxptest, nep-client, 12 controles incl. "rijen echt getekend"): goed.
   NIET in het spel gezien. TESTLIJST "11 dec (weinig XP-label)". Commit 19bcdf4. Notion-kaartje "Wacht op jou".
   📋 **VOOR DE OPVOLGER — ✅ AF: klus 1 en 2 gebouwd door Bouwchat 11-12 (4), zie bovenaan (f23bd7d, f71f82d).**
   (oorspronkelijk: nog te bouwen; Bouwchat 11-12 (3) wisselde hier, ~200k context):
   **1. PULL-STOPLICHT (Forever).** Klein lampje groen/oranje/rood bij je target frame, alleen bij een vijandig target
   (buiten instances mag ook). Groen = kun je aan; oranje = pas op, 1 erbij; rood = elite of 2+ erbij. Eigen regels uit
   de client: levelverschil (UnitLevel), UnitClassification (elite/rare/worldboss), vijandige mobs dichtbij die meedoen
   (nameplates in bereik, UnitAffectingCombat / gericht op jou), je eigen health/mana. Tooltip = het WAAROM, één zin per
   reden. Secret values: niets breekt, dan geen lampje. Standaard AAN, uit te zetten bij Stille helpers; `/mh pull` =
   beslissing + reden; `/mh pull test` = via dezelfde deur (regel uit CLAUDE.md: geen testMode-tak die het spel
   overslaat). Gaat opzij als een andere addon dit al doet (Scoutkin PullCheck: GPL, alleen het idee; voeg het toe aan
   `docs/OPZIJ_GAAN_2026-12-11.md`). Nieuw bestand = alleen in `MidnightHelper_Camelot.toc` → HERSTART in TESTLIJST.
   Voorbeelden van de vorm in MH: `ForeverThreat.lua` (Forever-only module met schakelaar, `/mh threat show`, andere
   meter = opzij), Stille helpers-schakelaar FTHREAT_SW. Nameplate-dingen zijn in Forever NIET gemeten: zeg AFGELEID.
   **2. "IK HEB 30 MINUTEN" (Forever).** Op te vragen (Tools-lijst van het overzicht / `/mh time 30`; keuze 20/30/45/60).
   MH kiest uit je questlog wat in die tijd past: afstand via `ns.ForeverQuestieQuestSpot` (ForeverQuestieDB.lua) +
   loop-/vliegtijd zoals de bestaande reisplanner (TravelRoute, `Modules/Travel/`) rekent; inleveren telt mee; logische
   volgorde; eindigt bij de dichtstbijzijnde inn (rested XP; toon rested van morgen alleen als de client dat geeft,
   GetXPExhaustion). Eerlijk "ongeveer". Pijl naar stap 1 met de bestaande Go-knop (zoals ForeverStuck GoTo). Geen
   pop-up, niets vanzelf openen.
   Per klus: commit + push, TESTLIJST + IDEEEN + Notion-kaartje (data source
   `collection://4283ebab-867e-8114-b25b-000b8e9b3976`, Kolom "Wacht op jou", Soort "Test voor Rob", Wie "Bouwchat").
   Geen release. Meld Sparring 11-12 per klus wat Rob test.

🛠️ **MIDDAGPLAN BOUWCHAT 11-12 (3) (Sparring 11-12).** Rob, letterlijk via Sparring: *"Ga door"*. Alleen werk dat Rob
   NIET in het spel hoeft te zien (hij heeft vanavond al 7 tests). Geen release, geen tag. Volgorde: 1 QuestieDB contract 6,
   2 lint C10 (Forever-rolteksten), 3 nachtcontrole C2 blinde vlek, 4 lint [34] toc-volgorde (alleen verslag).
   ✅ **Klus 1 QuestieDB contract 6 AF.** `ForeverQuestieDB.lua` `Lib()`: eerst `GetLibQuestieDB(4, "MidnightHelper")`
   (naam = eerste waarde van `...`), alleen als die functie ontbreekt de oude global `LibQuestieDB` + RequireContract.
   Contract blijft 4 (waar MH op gemeten is; QuestieDB 1.1.13 accepteert 1-6). Geen onWarning-handler (bewust: QuestieDB's
   eigen update-meldingen moeten de speler blijven bereiken). `/mh questiedb` en `/mh questiedb why` zeggen nu "via
   GetLibQuestieDB" of "via LibQuestieDB global". GEMETEN in QuestieDB 1.1.13 (`src/api.lua`, `src/deprecation.lua`,
   `deprecations.lua` leeg): beide wegen doen dezelfde contractcheck en geven dezelfde tabel → zelfde gedrag.
   Offline proef (scratch qdbtest, laadt QuestieDB's ECHTE config/deprecations/deprecation/api.lua, alleen de entiteiten
   nep): 17/17 goed: zelfde tabel; leest met de global weggehaald; toekomstige QuestieDB met `deprecateLibQuestieDBGlobal`
   = MH krijgt geen waarschuwing (controle: de global lezen vanaf MH's stack geeft er wél één); oude QuestieDB → terugval
   met contract 4; geweigerd contract → QuestieDB's reden in `why`; fout/afwezig/combat → niets gelezen, met reden.
   NIET bewezen: de echte client (debugstack-naam, laadvolgorde QuestieDB vóór MH bij het eerste lezen; MH leest pas na
   login, AFGELEID uit de code). Rob hoeft niets te testen; bij zijn volgende `/mh questiedb` hoort "via GetLibQuestieDB".
   ✅ **Klus 4 lint [34] toc-volgorde: VERSLAG, niets veranderd.** De 8 (PetTauntProbe, MissingBuff, Openables,
   PickupUpgrade, CameraZoom, ThanksBuff, Calm, LevelUpFireworks) staan in `MidnightHelper_Camelot.toc` in een andere
   volgorde dan in de retail-toc. Volgorde kan alleen kwaad als code BIJ HET LADEN (niet in een functie of event) iets
   gebruikt dat een later bestand maakt. GEMETEN met grep (positieve controle: het patroon vond de eigen definities):
   (1) geen enkel bestand gebruikt de ns-functies van deze 8 op kolom 0, en niemand kopieert ze naar een local
   (`= ns.IsCalm` e.d.: 0 treffers); (2) de 8 zelf lezen bij het laden alleen `ns.IS_FOREVER` (MissingBuff.lua:1084, Core
   zet die als eerste); (3) ze voegen bij het laden niets toe aan een gedeelde lijst (geen menu-volgorde die meeschuift).
   Wat overblijft: twee frames op hetzelfde event (bv. PLAYER_REGEN_ENABLED) vuren in laadvolgorde. Hun handlers hangen
   niet van elkaar af (`ns.IsCalm()` kijkt live naar InCombatLockdown/IsInInstance) — AFGELEID uit de code, niet in het
   spel gemeten. Advies: laten staan; pas de volgorde gelijk trekken als iemand de Forever-toc toch aanraakt (dan één
   HERSTART-test). Lint [34] blijft SOFT.
   ✅ **Klus 2 lint C10 (Forever-rolteksten) AF — hele soort.** 60 NAKIJKEN nagelopen, alle 9 classes. Uitkomst:
   - **37 waren fouten van de CONTROLE** (60 = 37 + 4 bewust goed + 19 echte gaten) (`tools/class_check.py`), niet van de tekst: (a) een naam die later nog eens
     staat zonder level ("pick Lacerate and Primal Bite yourself" na "Primal Bite (**3**, from 40)") — nu telt één level
     per naam per rol; (b) "From N" VÓÓR de naam ("6. From 20: Shadowburn", "From 34 that key is Explosive Trap", "Several
     enemies (from 14): …") — telt nu als lead-in, alleen bij de eerste vermelding en alleen in dezelfde zin; (c) "at 5
     stacks" las hij als level 5 — uitgesloten, Maelstrom Weapon als stopwoord.
   - **Bewust goed, nu met reden in de controle:** Insect Swarm "from 25" (talent tier 4; DB2 zegt 20; DRUID_ROLES-doc
     r. 117), en 3 namen in een bijzin (Survival: Aimed Shot/Multi-Shot "shares a cooldown"; Subtlety: Evasion na
     Preparation) via de nieuwe `IGNORE_ROLE` (alleen die rol).
   - **19 echte gaten in de tekst** (level ontbrak; de data = MH's Forever-trainerlijst/spellsource, GEMETEN): Balance
     Thorns 6, Moonfire 4; Resto-druid Thorns 6, Rejuvenation 4; Arms Charge 4, Rend 4, Thunder Clap 6; Arcane Frost Nova
     10; Fire Fire Blast 6, Frost Nova 10; Frost Frost Nova 10, Fire Blast 6, Blink 20; Elemental Earth Shock 4, Earthbind
     Totem 6; Enhancement Lightning Shield 8, Searing Totem 10, Earth Shock 4; Affliction Drain Life 14. Geen enkele
     tekst noemde een te VROEG level (0 FOUT). en + nl van mij; de/fr/es/esMX/pt/ru door mh-writer (19/19 per bestand,
     eigen "vanaf"-vorm van elk bestand: ab, dès, desde el, a partir do, с). Alle 8 bestanden: 18 regels gewijzigd
     (GEMETEN, git diff --stat). Vertalingen van ons.
   - `run class_check`: **0 FOUT, 0 NAKIJKEN**, alle controles OK (was 60). Lua syntax OK.
   🔴 **RELEASEPOORT class-teksten:** schone class_check (ja) + controleronde (ja, zie hieronder) → deze 19 regels mogen
   mee met een volgende release. Rob hoeft niets in het spel te zien (alleen "(vanaf N)" erbij).
   ✅ **Controleronde C10 AF** (Sparring 11-12 vroeg erom): ronde A mh-research-a + ronde B mh-research, onafhankelijk,
   Forever DB2 1.60.1.71346: **19/19 KLOPT, 0 FOUT** (ook de bijgetelde getallen in die zinnen). Verslag
   `docs/forever/C10_CONTROLERONDE_2026-12-11.md`. Onzeker: ophaal-level van de Shaman-quest "Call of Fire" (Searing
   Totem rank 1 komt van een quest, niet de trainer). Advies B: "(**5**, from 10, from a quest)" bij Searing Totem →
   GEBOUWD op Sparrings ja (Robs vaste ja voor controlerondes, 30 nov: *"kan je ook de volgende keer gewoon doorgaan"*):
   Elemental en Enhancement "Before you start", 8 talen, elk met de eigen "uit een quest"-vorm die dat bestand al op de
   regel "**5** = Searing Totem (10, …)" gebruikt (aus einer Quest, via une quête, de una misión, de uma missão, из
   задания). Questnaam bewust NIET genoemd (ophaal-level onbekend). class_check 0/0; 2 regels per bestand (git diff).
   ✅ **Klus 3 nachtcontrole "C2 blinde vlek" AF.** Het ging om C1 (`tools/event_check.py`, "calls with a variable"; REGIE
   tabel 5 noemde het C2). GEMETEN 11 dec, de 4 retail-regels: 1 echte (`RoleAcademy.lua:1263`, lus over een vaste lijst
   van 4 events), 1 functie-DEFINITIE (`Core.lua:130` ns.SafeRegisterEvent), 2 `ns.SafeRegisterEvent(f, "LETTERLIJK")`
   (HomeDashboard:1589, LayoutGrowth:224) die al gelezen werden. Forever 3 = dezelfde soort. Nu: definitie telt niet;
   SafeRegisterEvent = "in pcall" (hij pcallt); een variabele met `for _, v in ipairs({ "A", ... }) do` tot 5 regels erboven
   wordt uit die lijst gelezen en gecontroleerd; wat overblijft staat als `blind  bestand:regel` in de uitvoer. Uitkomst:
   retail 0 blind + 1 lus gelezen (4 events, 0 nakijken), Forever 0 blind. Retail "distinct events" 100 → 99 en "in pcall"
   24 → 26: de SafeRegisterEvent-events tellen nu als bewaakt (AFGELEID uit de regels, niet per event nageteld).
   `run event_check --selftest` heeft 5 vaste voorbeeldregels (definitie, letterlijk, lus, echte variabele): OK.
   `nightcheck_actions.py` leest alleen de kopregel en `nakijken`-regels: blijft werken (GEMETEN in de code, niet gedraaid).
   REGIE.md niet aangeraakt (regie-ronde schrijft daar); rij "C2 blinde vlek" kan dicht.

✅ **DAGPLAN 11 DEC AF (Bouwchat 11-12 (2), stopte daarna op verzoek van Sparring; GEEN opvolger gestart).** Alle 5
   klussen gebouwd, gepusht naar main, GEEN release: ab8fab8 (pijl rustig), efeef49 (welkom terug), 46a2a06 (vast bij een
   quest?), 66e00d4 (netjes opzij gaan), 2fc3ad8 (quest-XP). Elk met TESTLIJST-sectie "11 dec (…)" bovenaan, IDEEEN-regel
   bovenaan en Notion-kaartje (Wacht op jou). Alles NIET in het spel gezien; HERSTART nodig (ForeverWelcomeBack.lua en
   ForeverStuck.lua zijn nieuw). Details per klus in de blokken hieronder.
   **Open voor Rob (keuzes, niets gebouwd):**
   - Klus 4, `docs/OPZIJ_GAAN_2026-12-11.md` deel C: C1 Pawn naast MH's upgrade-regel (advies laten), C2 Scoutkin neemt
     elke vreemde kaartpin over → mogelijk twee pijlen (eerst in het spel kijken, dan kiezen), C3 Polestar (niets doen),
     C4 ForeverDungeonJournal naast het baaskaartje, C5 Hekili naast Wat druk je in, C6 GTFO naast Hazards (eerst kijken),
     C7 DBM (niets doen).
   - Klus 5: een "weinig XP"-label kan pas met een grens (bv. % van een level); die grens is Robs keuze. Ook: "+X XP" op
     meer plekken (questlog-tooltip, Doe dit nu) alleen als Rob het wil.
   - Klus 3: vanzelf aanbieden staat standaard UIT (zoals het dagplan zei); aan zetten = Robs keuze na zijn test.
   **Later (techniek):** ~~global `LibQuestieDB` → `GetLibQuestieDB`~~ AF door Bouwchat 11-12 (3), zie hierboven.

📋 **DAGPLAN VOOR DE OPVOLGER (Sparring 11-12, 11 dec; Bouwchat 11-12 wisselde vóór klus 1 wegens lengte).** Rob,
   letterlijk: *"ik ga nu werken en ben vanavond pas weer terug, dus we kunnen voorlopig alleen maar dingen bouwen :)"*,
   *"Het is weer een lange dienst dus we hebben alle tijd."*, *"ook zitten we pas op 33 procent van onze week dus genoeg
   tokens, tenslotte is morgen de reset al"*. Rob test pas vanavond: bouwen + buiten het spel testen; per klus een
   TESTLIJST-regel + IDEEEN-regel + eigen Notion-kaartje. GEEN release. Invulling van Sparring (Rob gaf de vrije hand).
   Scoutkin = GPL: alleen ideeën, nooit code of data. Meld per klus aan Sparring wat Rob vanavond test.
   1. **Pijl rustig houden (Forever).** Meet EERST of onze doelen/pijl (ForeverDoNow, NativeArrow, routes) wisselen naar een
      ander doel terwijl je nog bezig bent. Zo ja: houd het gekozen doel vast (bv. ≥ ~90 s, of tot het af is / je er > X yd
      vandaan bent). Zo nee: melden en overslaan.
   2. **Welkom terug (Forever).** Na 2+ uur pauze een korte terugblik (waar je was, welke quests half af, rested XP, wat
      nu). ⚠️ Discord-klacht over pop-ups (*"i hope, that midnight helper do not make any pop up on screen"*) → GEEN los
      venster: een regel/kaartje op een bestaande plek (Doe dit nu / overzicht) of één chatregel. Nooit in combat of
      dungeon. Uit te zetten.
   3. **"Ik zit vast"-hulp (Forever).** Per quest in je log op te vragen: doel, plek (via de bestaande Questie-runtime-
      koppeling), dropkans alleen als we die zelf hebben. Vanzelf aanbieden (~20 min zonder voortgang, max 1x per quest,
      nooit in combat/dood/dungeon) staat STANDAARD UIT.
   4. **Netjes opzij gaan, hele soort.** Eén lijst van álle MH-functies (Forever én Midnight) die overlappen met een
      bekende addon (TomTom, Leatrix, Details, DBM, ThreatClassic2, Plater/MFNameplates, Pawn, Auctionator, Questie…):
      gaat MH al opzij als die geladen is? Gaten vullen. Lijst in `docs/`. (Voorbeeld van vandaag: ForeverThreat.lua.)
   5. **Quest-XP per quest (Forever).** Eerst onderzoek (mh-research-a, dan mh-research B): geeft de Forever-client zelf
      de XP van een quest in je log (GetQuestLogRewardXP of zo)? Alleen dan, ZONDER andermans data, "+X XP" / "weinig
      XP" tonen. Kan het niet: alleen het verslag.
   NIET vandaag: quests automatisch aannemen/inleveren (keuze voor Rob).
   Werkwijze die vandaag goed ging: helpers delen de probe-map met jou → gebruik de probe NIET terwijl een helper draait
   (twee keer botsing gehad). Onaf code nooit in `Modules/` laten staan (lint [1]/[2] HARD in Robs live map): eerst
   buiten de map, of meteen af.

✨ **KLUS 5 "QUEST-XP" 11 dec (Bouwchat 11-12 (2)).** Onderzoek A (mh-research-a) + B (mh-research, controleerde alles
   zelf): JA. Verslag `docs/forever/QUEST_XP_2026-12-11.md`. Gebouwd in `ForeverStuck.lua` (geen nieuw bestand):
   `QuestXP(q)` = eerste return van GetQuestLogRewardXP, pcall, ≤0/nil = niets + één RequestLoadQuestByID,
   QUEST_DATA_LOAD_RESULT vult opnieuw, niets op 60 (vaste 60, GetMaxLevelForPlayerExpansion in Forever NIET gemeten);
   achter de titel grijs FSTUCK_XP_FMT "+%s XP (%d%% of a level)" (7 talen, XP-woord uit FXPRATE_* per pack: de EP, pt
   EXP, ru опыта). `/mh stuck check` print per quest totalXp/baseXp/HaveQuestRewardData. Offline proef: 20 controles
   goed. NIET in het spel gezien: TESTLIJST "11 dec (quest-XP)" heeft Robs /run-regel.
   📋 **DAGPLAN 11 DEC: ALLE 5 KLUSSEN GEBOUWD.** Wacht op Robs tests vanavond (5 TESTLIJST-secties van 11 dec bovenaan).

🧭 **KLUS 4 "NETJES OPZIJ GAAN" 11 dec (Bouwchat 11-12 (2)).** Lijst `docs/OPZIJ_GAAN_2026-12-11.md` (A: gaat al
   opzij, B: bewust niet, C: overlap = keuze voor Rob, D: niet gemeten). Bron: mh-sweep (IsAddOnLoaded/rawget, positieve
   controle ok) + Robs AddOns-mappen Forever en Midnight (GEMETEN, ls). Gevuld: `ForeverThreat.lua` OTHER_METERS +
   "Scoutkin_Kampf" (toc-Notes "Threat display, …", GEMETEN) + de schakelaartekst in 7 talen (sed, 1 regel per pack).
   Gevonden en NIET gebouwd: Scoutkin (Fenster.lua) neemt elke vreemde Blizzard-pin over als eigen doel → mogelijk twee
   pijlen naast MH (C2, eerst in het spel kijken); Polestar zet de pin alleen met nav.blizzardWaypoint (standaard uit).
   check_drift: 3 oude gedrifte keys (CODEX_VENOMSTONE_BODY, GEARLADDER_FOOT, MBUFF_EUI_OVERLAP_HINT), niet van vandaag.

🧩 **KLUS 3 "VAST BIJ EEN QUEST?" GEBOUWD 11 dec (Bouwchat 11-12 (2)).** Nieuw `Modules/ForeverStuck.lua` (alleen
   Camelot.toc → HERSTART) + `ns.ForeverQuestieQuestSpot(q)` in ForeverQuestieDB.lua (deel B, leest live; in gevecht
   niets). Plek: niet af = spawns van objectives[1] (NPC's), [2] (objects), [3] items → Item npcDrops/objectDrops; af =
   finishedBy (MH's eigen plek eerst). Veldindeling GEMETEN in QuestieDB 1.1.13 `src/meta/normalize.lua` + itemMeta/
   objectMeta. Welke spawn bij welk client-doel hoort is NIET gekoppeld (AFGELEID: zelfde volgorde). Max 4000 punten per
   quest. Terugval: C_QuestLog.GetQuestsOnMap op je eigen kaart (GEMETEN 6 dec: geeft x/y; GetNextWaypoint = nil in
   Forever, dus niet gebruikt). Venster in de Tools-lijst van het overzicht (TOOL_EXTRAS), `/mh stuck [check|offer
   on|offer off]` (unlisted). Aanbod (STANDAARD UIT, `ns.db.foreverStuckOffer == true`): elke 60 s; quest 20 min zonder
   voortgang (som numFulfilled + finished), calm, niet dood, met een plek, max 1x per quest per sessie → tip in Doe dit
   nu 10 min, ACTS/knop "stuck" (btnStuck). Geen dropkans (hebben we niet zelf). Offline proef (scratch stucktest, nep-
   QuestieDB met dezelfde veldindeling, 15 controles): alles goed. NIET in het spel gezien; of de QuestieDB-plekken
   kloppen moet Rob zien. 17 keys: en + nl van mij, 5 talen door mh-writer. TESTLIJST "11 dec (vast bij een quest?)".
   📌 Bijvangst: Robs QuestieDB is nu 1.1.13, contract 6. De global `LibQuestieDB` (die MH leest) geeft de contract-5-
   weergave en waarschuwt nog niet (`config.deprecateLibQuestieDBGlobal = false`), maar gaat ooit weg → `GetLibQuestieDB`.

👋 **KLUS 2 "WELKOM TERUG" GEBOUWD 11 dec (Bouwchat 11-12 (2)).** Nieuw `Modules/ForeverWelcomeBack.lua` (alleen
   Camelot.toc → HERSTART). "Weg" = time() min `ns.db.foreverChars[guid].seen` (ForeverChars.lua zet dat bij elke
   snapshot en bij logout), gelezen bij PLAYER_LOGIN, vóór ForeverChars' nieuwe snapshot (PEW + 2 s). Vanaf 2 uur:
   na 8 s via `ns.WhenCalm` (Calm.lua: niet in gevecht/instance) één chatregel + 15 min een tip bovenaan de tips van
   ForeverDoNow Collect (kind "welcome", geen knop, opent het venster niet). Inhoud: GetZoneText/GetSubZoneText,
   C_QuestLog (half af = een doel begonnen of af, quest niet compleet; klaar = IsComplete), GetXPExhaustion/UnitXPMax,
   eerste `now`-regel van ns.ForeverDoNowCollect. `/mh welcome [show|on|off]` (Core.lua, CommandList unlisted),
   schakelaar FWB_SW in Stille helpers (`ns.db.foreverWelcomeBack == false` = uit). 13 keys: en + nl van mij, de/fr/es/
   pt/ru door mh-writer (Forever-packs). Offline proef (scratch wbtest, 16 controles) ving één echte fout: de uitknop
   gebruikte `(not on) and false or nil` (= altijd nil) → gerepareerd, daarna alles goed. NIET in het spel gezien;
   dat C_QuestLog.GetInfo/IsComplete zo in Forever werken is AFGELEID uit ForeverItemTips.lua/ForeverClassQuests.lua
   (die gebruiken ze al). TESTLIJST "11 dec (welkom terug)". IDEEEN bovenaan.

🧭 **KLUS 1 "PIJL RUSTIG" GEBOUWD 11 dec (Bouwchat 11-12 (2)).** GEMETEN in de code (grep `ns.lastTarget =` in
   Forever*.lua, 15 plekken): elke Forever-pijl komt van een knop/commando en blijft tot aankomst; de Doe-dit-nu-regels
   wisselen hooguit van tekst (bv. "dichtstbijzijnde inlever-NPC"), niet de pijl. Eén uitzondering: de verzamelroute
   (`ForeverGatherSpots.lua` RouteTick) koos bij ELKE kaartwissel (zonegrens, grot met eigen kaart) een nieuw plekje.
   Nu: `WorldYardsBetween` (C_Map.GetWorldPosFromMapPos, zelfde continent) en KEEP = 250 yd: binnen die afstand blijft het
   plekje, `/mh gather` zegt "kept the spot". TravelRoute Replan (eerste stap opnieuw na een echte zonewissel) NIET
   aangeraakt: het doel blijft daar al. Offline proef (scratch gathertest, nep-client, 5 gevallen): allemaal goed; dat
   de proef zonder de wijziging faalt is AFGELEID (oude code koos op kaart 20 direct opnieuw). TESTLIJST "11 dec (pijl
   rustig: verzamelroute)". IDEEEN bovenaan.

📊 **THREAT-METER GEBOUWD 11 dec (Bouwchat 11-12).** Rob via Sparring 11-12, letterlijk: *"nee maak hem maar"* (Scoutkin;
   alleen het idee, GPL-3, geen code). Nieuw `Modules/ForeverThreat.lua` (alleen Camelot.toc): UnitDetailedThreatSituation
   (unit, "target") voor player/pet/party(+pets)/raid(+pets), gesorteerd op scaled %, » = isTanking, eigen balk rood
   ≥90% als jij hem niet tankt. Zichtbaar: schakelaar aan (`ns.db.foreverThreat ~= false`, Stille helpers FTHREAT_SW),
   geen ThreatClassic2/Omen/Details_TinyThreat geladen, in een groep, aanvalbaar target. Geheime waarden: niet vergeleken,
   één regel FTHREAT_SECRET. `/mh threat` = beslissing + reden; `/mh threat show` = 20 s tonen op je echte target (zelfde
   Update, alleen de groep- en andere-meter-poort overgeslagen); `/mh threat on|off`. In Midnight blijft `/mh threat` de
   oude aggro-print (Core.lua). Venster: versleepbaar (`ns.db.foreverThreatPos`), Shift+scroll via
   MakeMidnightWindowScalable — BEWUST niet RegisterMidnightDialogPopup (geen venster-stapel, geen Escape).
   Teksten 7 talen van ons; "Threat/Bedrohung/Menace/Amenaza/Ameaça/Угроза" NIET in de client gemeten (AFGELEID).
   Offline proef (nep-client): groep, geheim, andere meter, show, alleen, geen target, uit/aan: allemaal goed.
   NIET in het spel gezien. TESTLIJST "11 dec (threat-meter)". IDEEEN bovenaan.

🧹 **NEXT_SESSION.md gesplitst 11 dec** (Sparring 11-12, na de regie-ronde: 1813 regels, grens 1500). `split_handoff
   --resplit "## ▶▶▶ VOOR MORGEN (4 dec) — eerst doen"`: 12 secties (4 dec en ouder, 639 regels) naar
   `NEXT_SESSION_ARCHIVE.md` (archief alleen gegroeid: +641, -0, GEMETEN met git diff --stat). Geen nieuwere sectie
   verwees naar een verhuisde kop (GEMETEN met grep). Index onderaan: 20 open-lezende secties.
   RAIDGIDS wacht nog op Robs go via Sparring.

🏰 **RAIDGIDS STAP 0 GEBOUWD 11 dec (Bouwchat 11-12).** Rob via Sparring 11-12, letterlijk: *"ja, raidgids"*.
   - Nieuw `Modules/ForeverRaidGuideData.lua` (alleen Camelot.toc, na ForeverDungeonGuideData): `ns.FOREVER_RAIDS` (map,
     level 60, ingang zone/x/y; Barrow `guess = true`) en lege pagina's in `ns.FOREVER_DGUIDE` (raid = true, recheck).
     Met de HAND geschreven, bron per regel in commentaar; GEEN generator (de oude dg_gen.lua is weg; afwijking van het
     plan: voor 3 raids weegt een generator niet op; de aanname-lijst van stap 4 komt uit `/mh bosses check`).
   - `ForeverDungeonGuide.lua`: lijst = dungeons, kopje FDG_RAIDS_HEAD, raids (rij-y in `b.top`); `LineText()` = regel
     "KEY" of `{ "KEY", guess = true }` → oranje FDG_ASSUME ervoor (in does, tip, info, ook op het kaartje);
     raidpagina: ingang (zone uit C_Map) + info + FDG_RAID_SOON zolang er geen bazen zijn; kop "60" i.p.v. "60-60";
     `/mh bosses check` telt bazen en aanname-regels per raid.
   - 4 nieuwe keys in 7 talen (en, nl + ForeverClassQuests_de/fr/es/pt/ru; Forever heeft geen itIT). Vertalingen van
     ons. FDG_RAIDS_HEAD de/es/pt overgenomen uit DGN_WIN_PICK_RAIDS (Midnight); ruRU "Рейды" NIET gemeten (AFGELEID).
   - Offline proef (scratch raidtest.lua, en/nl/de/ru): drie pagina's goed, Barrow "Aanname:", RFC ongewijzigd, check
     telt 1 aanname. NIET in het spel gezien. TESTLIJST "11 dec (raidgids stap 0)". Volgende: stap 1 Onyxia.

🐉 **RAIDGIDS STAP 1 (ONYXIA) GEBOUWD 11 dec (Bouwchat 11-12).** `G[249]` in ForeverRaidGuideData.lua: tekst = onyxia_B
   hoofdstuk 4 (bron per regel in commentaar). info: amulet, Alliance-keten (16, `side = "Alliance"`), Horde-keten (17,
   `side = "Horde"`; alleen jouw kant wordt getoond, nieuw in de gids), fire resistance (Blizzard). Baas npc 10184 /
   encounter 1084; namen per taal GEMETEN (Wowhead Forever npc per locale: "Onyxia", ru "Ониксия"). does D1-D4 vast,
   D5 (bewakers fase 2) en D6 (Knock Away threat) `guess`. "Deep Breath" NIET bij naam (geen spell met die naam in
   SpellName, onyxia_B 1.5): beschreven als "streep vuur". Buit: 6 items die B zelf "Dropped by: Onyxia" zag. Geen HP,
   geen drop-%, geen fear-duur (B 4.5). Vertalingen de/fr/es/pt/ru (+esMX waar nodig) door mh-writer, namen GEMETEN.
   TESTLIJST "11 dec (raidgids stap 1: Onyxia)". Volgende: stap 2 Barrow Deeps (pas na Robs test of go via Sparring).
   - D4 verbeterd (mh-writer zag het): Tremor Totem staat op de grond, niet "op de tank" → "Fear Ward on the tank, or a
     Tremor Totem near the raid" (alle 7 talen + esMX met de hand bijgewerkt).
   - esMX: 3 eigen regels (D1, D4, D6: andere spellnamen GEMETEN). ⚠️ OPEN frFR: npc 9077 heet in de tooltip "Chef de
     guerre Goretooth", maar de tekst van quest 98325 zegt "seigneur de guerre Sangredent"; tooltip-naam gebruikt, nog
     door een Franse client te bevestigen. ptBR: Kargath = "Karrath" (GEMETEN, AreaTable + tooltips).
   - Offline proef 7 talen: alles bouwt, check telt 1 baas / 2 aannames voor Onyxia, 3 totaal.
   - frFR Goretooth: DB2 Creature heeft in Forever maar 189 rijen (GEMETEN, --count) en Goretooth zit er niet in →
     niet te meten in DB2; de tooltip-naam blijft. Echt beslissen kan alleen een Franse client.

🏔️ **RAIDGIDS STAP 2 (BARROW DEEPS) + STAP 3 (HYJAL SUMMIT) GEBOUWD 11 dec (Bouwchat 11-12).** Sparring 11-12: *"Ga
   door met stap 2 ... en daarna stap 3"* (op Robs "ja, raidgids" voor het hele plan). EÉN commit voor beide (afwijking:
   ze delen ForeverRaidGuideData.lua en zijn tegelijk gebouwd).
   - Barrow `G[3052]`: info (meer ingangen = lijst geen route; via Blackmaw Hold Azshara 38.7,33.4; deur + brooch +
     "genoeg reputatie", GEEN rang; scherven → Corrupted Gemstone → quest 96265 Thera Duskwhisper; baas 6-8 op 10 dec
     onverslagen). Baas 1-5 vast (B1 §10, B2 §9) + Khalith D4 en Amethrax D4 guess; baas 6-8 ALLES guess. Namen Engels
     (geen locale-namen te meten). Encounter alleen 3491/3483. Buit: 5 scherven + 5 items met "Dropped by".
     ⚠️ Sonya: "Darkhallow" (Wowhead) of "Darkhollow" (logs)? In het spel kijken.
   - Hyjal `G[2981]`: 13 bazen met `part`-kopjes (FDGP_HY_*: Eerst / Noordvleugel / Nog een vleugel / De derde vleugel /
     De laatste drie); vleugelnamen en windrichtingen behalve noord NIET (alleen WT). Teksten B1 §7, B2, B3; de 8
     weerlegde punten van A niet. Namen naamplaat: "Kathris", "Valdrus Blackthorne, The Wild King". Guess: Gharalis D2+T,
     Sylvestris D2+D3+T, Council D5, Nythus D3+T. Buit: 9 items (Bandalar 3, Gloomlurker 1, Kathris 2, Stillwind 3
     laars-tokens; class-verdeling niet genoemd, alleen CC).
   - 🔴 Lint [30] (eigen characternaam) ving een naam van Rob in de aanvoerdersrij van Time-Lost Battalion → de drie
     namen uit FDG_HY_6_D1 gehaald (en + nl). De naam NIET opnieuw in tekst zetten.
   - mh-writer vertaalde Barrow (namen GEMETEN: brooch, gemstone, Blackmaw Hold, The Watchers, Winterspring, quest);
     de nieuwe raid-spells staan NIET in DB2 SpellName en Wowhead geeft ze in [haken] Engels → Engels gelaten
     (AFGELEID: client toont Engels; niet in de client zelf gezien). Love Crazed = 1328906 is AFGELEID. Twee Engelse
     regels verbeterd na zijn opmerking (BAR_1_D3 stalagmites, BAR_5_D4 muur/voorkant).
     Hyjal-vertaling (mh-writer): ANDERS dan Barrow staan de Hyjal-spells WEL in DB2 SpellName 71346, in alle talen
     (GEMETEN, 29 id's) → klantnamen gebruikt. Engels gebleven: Wild Slash, Heaven's Wrath, Serrated Barb, Prismatic
     Aegis (geen enUS-rij; positieve controle raakte wel). ⚠️ 1287976 is NIET Serrated Barb maar Serpent Sting (de
     helper ving dit; de data-commentaar noemt het id nog als bron van "poison" — B3 las het zo; nakijken in ronde 17
     dec). 11 esMX-regels. HY_2_T verbeterd: de BAAS reset als hij het water verlaat (B2: "keep him in the water").
     Open: Barrow BAR_2_D3 "Chain Lightning" staat Engels terwijl DB2 een vertaalde naam kent (id van Barrow onbekend).
   TESTLIJST "11 dec (raidgids stap 2 en 3)". Volgende: stap 4 (aanname-lijst rond 17 dec) en Robs tests.


## 📌 Ouder, maar nog niet af — staat in `docs/NEXT_SESSION_ARCHIVE.md`

De historie is afgesplitst (2 sep en 6 nov). Deze secties lezen daar nog als OPEN, dus ze
staan hier bij naam — een openstaand punt mag niet verdwijnen door oud te zijn.

⚠️ Bewust te ruim: de lijst kijkt alleen naar de kop. Is een punt af, zet een stukje van de
kop met de reden in `KNOWN_DONE` in `tools/split_handoff.py` en draai
`python "<repo>/tools/_probe.py" run split_handoff --reindex --write`. Niet met de hand
bewerken: dan loopt de lijst binnen een week uit de pas met het archief.

- ▶▶▶ VOOR MORGEN (4 dec) — eerst doen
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
