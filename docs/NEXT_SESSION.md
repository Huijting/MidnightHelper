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

## ▶▶▶ 12 dec (Bouwchat 12-12) — de stand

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

## ▶▶▶ 10 dec (Bouwchat 10-12) — de stand

🏰 **RAIDGIDS (stap 3 van "dungeons en raids") — PLAN, bouwen pas NA de tag van 5.18.5.** Rob via Sparring 10-12:
   *"Start het onderzoek vast. Uitgebreid !!!"*, *"Nee, nu alles."*, en: onzeker mag erin, maar zeg dat het een aanname
   is. Onderzoek A+B (tips-xhigh) in `C:\Users\RobHu\Tools\verhuizing\raids\`; bij een verschil wint B. IDEEEN bovenaan.
   Bestaand (GEMETEN): `ForeverDungeonGuide.lua` + `ForeverDungeonGuideData.lua` (per baas npc, encounter, names per
   taal, does/tip-keys, `one` = één bron; loot), lijst = `ns.FOREVER_DUNGEONS` (daar staan GEEN raids in).
   Stappen, elk een eigen commit + TESTLIJST-regel + Robs test:
   0. **Fundament:** de drie raids in de lijst van de gids (kop "Raids" onder de dungeons; map-id, level, ingang); nieuwe
      vlag `guess = true` per regel → zichtbaar label "Assumption:" (key FDG_ASSUME, 7 talen); `/mh bosses check` telt
      de aanname-regels per raid. Generator: een tool in `tools/` (de oude dg_gen.lua stond in een scratchpad).
   1. **Onyxia** (sterkst): tekst = onyxia_B "definitief"; ingang 52.9,78.2 Dustwallow Marsh; de Horde-amuletketen
      (17 quests) als één korte regel.
   2. **Barrow Deeps:** baas 1-4 (barrow_B1) en 5 (B2) vast; 6-8 nog door niemand verslagen → elke regel "Assumption".
      Ingang: Hyjal ~70,62 + de weg via Blackmaw Hold (zeker); Winterspring-ingang NIET tonen (plek onzeker).
      Watchers: "genoeg reputatie", geen rang. Quest 96265.
   3. **Hyjal Summit:** 13 bazen in volgorde (hyjal_B1/B2/B3; B weerlegde 8 punten uit A); ingang uiMap 2482 89,32.
   4. **Herzien ~17 dec:** één lijst van alle "Assumption"-regels (uit de data gegenereerd) voor een nieuwe ronde.
   Namen: baas- en raidnaam uit de client of per taal GEMETEN (DB2 DungeonEncounter per locale via gamedata, zoals
   stap 1); niets met de hand vertalen. Teksten nlNL + de/fr/es/pt/it/ru via mh-writer; daarna `check_drift`.
   Per stap: syntax, lint, mh-sweep-vergelijking "gebouwde tekst = B-tekst".
   ✅ **Besloten (Sparring 10-12, 10 dec):** label = "Assumption:" / nlNL "Aanname:" (Robs woord "aannames"). De
   OPVOLGER bouwt, na de tag van 5.18.5, te beginnen met stap 0 + Onyxia. Sparring start die opvolger.

🐞 **FOUT WEG 10 dec (Bouwchat 10-12 (4)): ADDON_ACTION_FORBIDDEN door de dode-pet-fix.** Robs BugSack (Forever, na
   /reload), letterlijk: *"9x [ADDON_ACTION_FORBIDDEN] AddOn 'MidnightHelper' tried to call the protected function
   'UNKNOWN()'. … [MidnightHelper/Modules/ForeverBuffs.lua]:180: in main chunk"*. Regel 180 = RegisterEvent
   COMBAT_LOG_EVENT_UNFILTERED (fb9f05f). pcall vangt een forbidden-actie niet. Weg: de CLEU-registratie, de
   pet-GUID-sterft-tak en `lastPetGUID`. Dode pet blijft herkend via UnitIsDead("pet") (UNIT_PET/UNIT_HEALTH/login) en
   UI_ERROR_MESSAGE (PETTAME_DEAD e.d.); `/mh buffs` noemt de reden nog. GEMETEN met grep (hele soort): verder registreert
   alleen Retrospective.lua CLEU (Midnight, alleen in dungeons/raids, niet in Camelot.toc); EventProbe.lua (`/mh events`,
   Midnight) probeerde CLEU ook → uit de lijst gehaald. Andere nieuwe registraties sinds v5.18.4 (git log -G): TRAINER_*,
   UNIT_PET_*, UNIT_SPELLCAST_* (player), PLAYER_REGEN_*, UNIT_PET/UNIT_HEALTH, UI_ERROR_MESSAGE, PLAYER_ENTERING_WORLD —
   gewone events (lint [23]: bestaan). Syntax OK, lint 0 HARD. NIET in het spel gezien.

🚀 **5.18.5 STAAT OP CURSEFORGE 10 dec (Bouwchat 10-12 (4)).** Rob via Sparring 10-12, letterlijk: *"ok release"* (na
   zijn /reload-check). Tag v5.18.5 op d78bb47, run 48647368649 groen; CF-API: 10202562 (Midnight) + 10202582 (Forever),
   status 4. Gather-seed 131 plekken op 5 kaarten. CURSEFORGE_DESCRIPTION.md bijgewerkt (eaf50ad): Rob plakt hem zelf.
   Nu mag de RAIDGIDS beginnen (blok bovenaan; Sparring start de opvolger).

📦 **RELEASE 5.18.5 VOORBEREID 10 dec (Bouwchat 10-12 (4)), NIET GETAGD.** Toc's (beide) 5.18.5, Changelog.lua +
   CHANGELOG_5185_1.._5 (enUS), `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.18.5.md`, CHANGELOG.md, SITE_SEIN (2 regels,
   "alleen op main"). Geen beta-alinea: 5.18.0-5.18.4 hadden die ook niet (GEMETEN: grep "Beta" in CURSEFORGE_5.1*.md
   raakt alleen 5.1.0). **Tag pas na Robs ok op zijn /reload-check, met zijn woorden, via Sparring** (Rob: *"Nee, we
   checken wel voor we gaan releasen."*). Bij de tag, in deze volgorde:
   1. Rob heeft in Forever een `/reload` gedaan → `run build_gather_seed` (proef), dan `--write` → ForeverGatherSeed.lua
      (RELEASE_CHECKLIST "Verzamelplekken meesturen"); lint; commit.
   2. `git tag -a v5.18.5 -m "Midnight Helper 5.18.5 — Forever: upgrade window, hunter pet, best potion on its key"`,
      `git push origin v5.18.5`; run nakijken (twee zips).
   3. SITE_SEIN: de release-regel naar "getagd" (+ commit), later "staat op CurseForge" na de CF-API; CHANGELOG.md-kop
      bijwerken met Robs letterlijke ok.

🪟 **UPGRADE-VENSTER GEBOUWD 10 dec (Bouwchat 10-12 (4)), mee in 5.18.5. ✅ GEZIEN door Rob 10 dec (screenshot via
   Sparring: Embossed Leather Pants, "+1 Stamina, +10 Armor" + enchant-verlies-regel, icoon + "Deze niet"); de
   pet-reparatie ook gezien ("Nu niets aan te leren"). De winst is al ná het enchant-verlies (GEMETEN: Stats() telt de
   enchant van het gedragen item mee, r.230-238). Tag wacht nog op Robs letterlijke ok via Sparring.**
   🔧 Daarna Rob (via Sparring): *"Nee, bij het eerste plaatje zie je: de tekst staat niet goed onderop"*: de voettekst
   lag op de onderrand en brak midden in "/mh pickup off". Gerepareerd: Layout hangt elke regel aan de bovenrand van het
   venster (hoogte per tekst uit GetStringHeight; icoon+naam-rij zo hoog als de langste), hoogte = laatste regel + 16 px;
   één frame na het tonen opnieuw gemeten (Remeasure, GetTop/GetBottom). PICKUP_WIN_FOOT zonder commando ("Kies Melding
   of Uit in de instellingen van Midnight Helper", 7 talen). Nep-test met lange naam + Duitse tekst: voettekst eindigt
   16 px boven de rand. NIET in het spel gezien. Rob via Sparring
   10-12, letterlijk: *"doe er nu maar in, daarna een release"*; daarna: *"Nee, we checken wel voor we gaan releasen."* →
   GEEN tag bij stilte, alleen na Robs ok (met zijn woorden) via Sparring.
   - `Modules/PickupUpgrade.lua`: drie standen. `ns.GetPickupMode()` / `ns.SetPickupMode(m)`: "window" (Forever-standaard),
     "notice" (oude korte melding), "off". Opslag: `ns.db.pickupMode` = "notice" of nil; `ns.db.pickupUpgrade == false`
     blijft "uit", dus de oude schakelaar en `/mh pickup on|off` werken nog. Midnight: geen venster (geen wear-icoon of
     wear-by-link daar) → altijd de korte melding; `/mh pickup window` zegt dat (PICKUP_WIN_ONLY_FOREVER).
   - Venster `MidnightHelperPickupWindow`: item (icoon + link, tooltip), winst groot groen (ns.ForeverGearTipText, zelfde
     als Doe dit nu), wear-icoon 64 px als knop (ns.FOREVER_WEAR_ICON), "Deze niet". Eén item tegelijk, de rest in een
     wachtrij; vóór tonen opnieuw gecontroleerd (nog in de tas, nog beter, niet overgeslagen). Versleepbaar
     (`ns.db.pickupWindowPos`), Shift+scroll, Escape. In een gevecht wacht het (bestaande queue); open venster → icoon grijs.
   - `ForeverWear.lua`: nieuw `ns.ForeverWearByLink`, `ns.ForeverWearSkipLink`, `ns.ForeverWearIsSkipped` (zelfde deur
     als [Wear it]/[Not this one]).
   - Instellingen: SettingsDefs (Forever) Dropdown `mh_pickupMode`; ForeverOverview cycle-chip (1/2/3). `/mh pickup`
     [window|notice|off|on|test] toont stand + reden + venster/wachtrij; `test` = venster met gear uit je tassen.
   - Teksten: enUS + nlNL; de/fr/es/pt/ru in ForeverClassQuests_* (vertalingen van ons); PICKUP_WIN_ONLY_FOREVER (ook
     Midnight) in Translations2026 + ruRU.lua. check_drift: 3 oude gedrifte keys, geen nieuwe.
   - Offline getest (nep-UI): venster + wachtrij, Aantrekken → volgende, Deze niet → dicht, standen notice/off/on, test,
     Midnight = notice. Syntax OK, lint 0 HARD (2 SOFT [28] op f.head/f.foot = vals: dat zijn fontstrings van 296 px,
     de lint koppelt de 120 px van de skip-knop eraan). NIET in het spel gezien. TESTLIJST "10 dec (upgrade-venster)".

🔧 **PET-REGEL NA BEAST TRAINING GEREPAREERD 10 dec (Bouwchat 10-12 (4)), wacht op test (`/reload`), NIET gereleased,
   mee in 5.18.5 alleen op Robs zin.** Fout (Sparring 10-12, vaste ja; Robs screenshot): na het openen van Beast Training
   "Leer nu aan met Beast Training: Cower (0 TP), Great Stamina (0 TP), Great Stamina (0 TP)", terwijl Poessie alles kent.
   - GEMETEN in de Forever-SV (`foreverPetWindow.Poessie`, t=1796906564): 7 rijen, alle 7 als "available" gelezen, alle 0
     punten, zonder rang = precies de 7 rangen die Poessie kent. Rob zag het venster leeg (Available + Unavailable aan).
     Waarom GetTrainerServiceInfo die rijen "available" noemt: NIET gemeten. ReadWindow slaat nu per rij `raw` (de
     ruwe sub/state-waarden) op; `/mh pet` toont ze in "window as read". Dat is de volgende meting.
   - Reparatie (ForeverPet.lua, Plan): IsSpellKnown(petSpell, true) gaat vóór het venster; het venster alleen als die API
     voor niets ja zegt. Uit het venster: alleen state "available", nooit 0 punten, geen dubbele tekst, genoeg vrije
     punten. `plan.log` = reden per vaardigheid; `/mh pet` print die (gesorteerd).
   - ⚠️ GEMETEN in ForeverPetData: Growl kost in alle rangen 0 TP (DB2). Daarom staat de 0-punten-regel alleen in de
     vensterweg; via IsSpellKnown wordt een nieuwe Growl-rang wel genoemd. Via het venster blijft hij onbenoemd.
   - Offline getest (nep-client, Robs stand: lvl 15, 75/23 TP, kat, zijn opgeslagen venster): A IsSpellKnown werkt →
     "Nothing to teach now …" (tip); B IsSpellKnown zwijgt → venster, alle 7 rijen overgeslagen → tip; C een echte
     vensterrij twee keer → één keer "Teach now"; D pet mist GS 2 + NA 2 → "Teach now: … 2 (5), … 2 (10)". Syntax OK,
     lint 0 HARD. NIET in het spel gezien. TESTLIJST "10 dec (pet-regel na Beast Training, reparatie)".

✅ **PET-REGEL STAP 2 GEBOUWD 10 dec (Bouwchat 10-12 (3)), wacht op test (HERSTART: nieuw bestand), NIET gereleased,
   mee in 5.18.5 alleen op Robs zin.** Ook Robs nieuwe fout (Sparring 10-12, vaste ja): "Besteed ze met Beast
   Training" bij 52 punten terwijl het venster leeg was. TESTLIJST "10 dec (pet in "Doe dit nu", stap 2)".
   - Data: nieuw `tools/forever_petdata.py` → `Modules/ForeverPetData.lua` (Camelot.toc vóór ForeverPet.lua). GEMETEN in
     DB2 Forever 1.60.1.71346: teach → pet-spell = SpellEffect Effect 36 EffectTriggerSpell; level = SpellLevels.SpellLevel
     van de teach-spell; **TP-kosten staan in `CharacterPoints_1`** (niet _0, zoals hierboven stond) op de rij van de
     pet-spell; familie via SkillLine (270 = alle families); familienaam per clienttaal → id (UnitCreatureFamily).
     103 teach-spells, 20 abilities. Weggelaten: de Forever-nieuwe skills (in DB2 level 1 en 0 TP), Harass (geen
     SpellLevels), Cobra Reflexes (geen familie). Pet-trainer vs temmen = de ontwerplijst op Engelse naam (geen serverdata).
   - Regel (`ns.ForeverPetLine`, ForeverPet.lua): (1) "Teach now with Beast Training: X (Rank R) (N TP)" = klus, alleen
     als het zeker is: uit het Beast Training-venster zelf (onthouden per pet, `ns.db.foreverPetWindow`, geldig zolang
     pet-level, gebruikte punten en de teach-spells van de hunter gelijk blijven) of uit IsSpellKnown(petSpell, true) mét
     positieve controle (minstens één ja). (2) Pet trainer heeft een rang die de hunter mist en het pet-level mag →
     "New at the pet trainer: …" = klus. (3) Anders, alleen bij vrije punten: TIP "…: P Training Points free. [Nothing
     to teach now.] At pet level N, at the pet trainer: …. Tame a beast that knows it for: …" ("Nothing" alleen als
     gemeten). Temmen noemt alleen een hogere rang van wat de hunter al heeft (een kat kent Claw vanzelf; AFGELEID).
   - Kosten bij een hogere rang (verschil of vol?): NIET gemeten. Robs getallen (8 → 23 gebruikt na GS2 + NA2) passen
     bij beide. MH toont de DB2-kosten van de rang, of de kosten uit het venster als dat open was.
   - "Alles leren" stond onder Beast Training (Robs screenshot): ForeverTrainAll WhyNot vraagt nu
     `ns.ForeverBeastTrainingOpen()` (Beast Training < 5 s vóór TRAINER_SHOW gecast, of npc = pet, of geen npc).
   - Keys: FDONOW_PET_HEAD_FMT/TEACH_FMT/TRAINER_NOW_FMT/NOTHING/AT_LEVEL_FMT/TAME_FMT in enUS, nlNL,
     ForeverClassQuests_de/fr/es/pt/ru (vertalingen van ons; "Tierausbilder" e.d. uit FCITY_SUB_PETTRAINER).
     FDONOW_PET_FMT is weg. Offline getest met nep-client (7 gevallen, Robs stand); syntax OK, lint 0 HARD.
     NIET in het spel gezien.
   - ✅ **GETEST 10 dec (Robs screenshots, nlNL):** tip-regel klopt, met "Nu niets aan te leren". `/mh pet`:
     IsSpellKnown(petSpell, true) = ja voor Cower 1, GS 2, Growl 2, NA 2 → pet-meting werkt in Forever (GEMETEN); de
     venster-weg is reserve en niet gezien. Nog open: geen "Alles leren" onder Beast Training, en de klus op pet-level 18.
     Bijvangst GEMETEN: GetPetActionInfo geeft in Forever de autocast-vlag (Growl slot 5, id 14916; Cower 1742) →
     PetTauntProbe-commentaar en IDEEEN ("Growl-waarschuwing … niet gebouwd" klopte niet) rechtgezet. `/mh pet` noemt
     "Beast Training: true" nu alleen nog met een trainer-venster open (zei het eerst ook zonder venster).
   - Daarna (Sparring 10-12): LS in TESTLIJST bijgewerkt (blokvraag op 16 gezien, listed-deel niet te testen op 16);
     nieuw idee in IDEEEN.md "Forever trainer: geldtekort volgende 2-3 bezoeken + riding-spaargeld" (Polestar-idee,
     Rob beslist nog wanneer; NIET bouwen).

🟢 **VOOR DE OPVOLGER VAN BOUWCHAT 10-12 (2) — EERST LEZEN.** Gebouwd en gepusht vandaag (laatste 5afbceb + deze
   handoff): dode pet (fb9f05f, goedgekeurd op vertrouwen), beste potion Ctrl-Z (538c6a9, GETEST goed), wear-icoon
   (fe88434, wacht op test na herstart), pet-regel stap 1 (5afbceb). Geen tag zonder Robs letterlijke go.
   **(✅ gedaan door Bouwchat 10-12 (3), zie het blok erboven) pet-regel STAP 2** ("kan nu aanleren: <ability> rang R (P TP)" / "nieuw bij de pet-trainer of temmen").
   Meting van Robs `/mh pet` (Sparring 10-12 las de Forever-SV, foreverPetProbe, t=1796904203; GEMETEN):
   - pet "Poessie" level 15, xp 27/3600, tpTotal 75, tpUsed 8, **tpFree 67**, tpApi C_PetInfo.GetPetTrainingPoints →
     de API's antwoorden in Forever. (De stap-1-regel toont dus nu al "67 Training Points vrij".)
   - **IsPlayerSpell(teachSpellID) = de juiste test** voor "de hunter kan dit aanleren": ja voor 5149 (Beast Training),
     1853 + 14922 (Growl R1/R2), 4195 + 4196 (Great Stamina R1/R2), 1747 (Cower R1), 24547 + 24556 (Natural Armor R1/R2).
     **IsSpellKnown: alleen 5149** → niet bruikbaar.
   - Geen Claw/Bite-teach (2980/17254) bij de hunter, wel Cower R1. AFGELEID: de kat kent Claw/Bite vanzelf (getemd);
     de hunter leert een rang pas om aan te leren door een dier met die rang te temmen.
   - Nog meten (Sparring-advies): wat de PET zelf al kent (IsSpellKnown(petSpellID, true) of het pet-spellbook), zodat de
     regel alleen noemt wat Poesie nog niet heeft. Bouw dat in /mh pet erbij als het niet zeker is.
   - Data nog te maken (tool, niet met de hand): teach-spell → pet-spell (SpellEffect, learn-pet-spell effect) → eis =
     SpellLevel van de teach-spell, TP-kosten = CharacterPoints_0 op de SkillLineAbility-rij van de PET-spell, familie via
     CreatureFamily → SkillLine (Cat = 209). Ontwerp verder: blok 🐾 hieronder. De 155 teach-ids staan in ForeverPet.lua.
   Context Bouwchat 10-12 (2) was vol; daarom deze wissel.

✅ **GEBOUWD 10 dec (Bouwchat 10-12 (2)), door Rob GOEDGEKEURD OP VERTROUWEN (niet getest: "doodgaan wil ik niet
   vrijwillig doen"), NIET gereleased:** de Forever-knop zit NIET in MissingBuff.lua
   maar in `ForeverBuffs.lua` (`ns.GetMissingBuffs` geeft in Forever meteen `ns.GetForeverMissingBuffs`); daar zat
   hetzelfde gat. Nu: `ns.ForeverPetDeadWhy()` onthoudt per character (`ns.db.foreverPetDead[guid]`) dat de pet dood is,
   uit (a) UnitIsDead("pet") bij UNIT_PET/UNIT_HEALTH/PLAYER_ENTERING_WORLD, (b) COMBAT_LOG UNIT_DIED met de laatst geziene
   pet-GUID, (c) UI_ERROR_MESSAGE gelijk aan `PETTAME_DEAD` / `ERR_PET_SPELL_DEAD` / `SPELL_FAILED_CUSTOM_ERROR_63`
   (GEMETEN in GlobalStrings Forever 71346: "Your pet is dead. Use Revive Pet" / "Your pet is dead."). Een levende pet
   wist het. Geen pet + onthouden dood → Revive Pet. De secure knop wisselt via ns.UpdateMissingBuff (bestaand: alleen
   buiten combat). Diagnose: `/mh buffs`, regel "pet: … remembered dead: … -> button …". Syntax OK; NIET in het spel
   gezien. Midnight (retail): zelfde vorm in MissingBuff.lua:388-396; of een dode retail-pet als unit blijft is NIET
   gemeten — alleen gemeld, niet aangeraakt. TESTLIJST "10 dec (dode pet)".

🔴 **EERST — bevestigde fout, mag mee in 5.18.5 (Sparring 10-12, vaste ja): Forever pet-knop zegt Call Pet bij een DODE
   pet.** Rob letterlijk (Hunter 15): *"Dan krijg ik keurig het icoontje: geen pet bij je, call pet, maar die is
   hartstikke dood. Ik kan blijven drukken wat ik wil. Het enige wat hij doet, is fluiten, en ik krijg hem niet terug."*
   Screenshot: rood "Your pet is dead. Use Revive Pet." en onder de MH-knop "Geen pet bij je: Call Pet …".
   GEMETEN door Sparring: `MissingBuff.lua:388-396` — `not UnitExists("pet")` → MBUFF_TXT_PET + Call Pet; alleen
   `UnitIsDead("pet")` op een bestaande pet geeft Revive Pet. AFGELEID: in Forever verdwijnt een dode pet als unit.
   Te doen: (1) onthoud "pet is dood" (UnitIsDead gezien vóór hij verdwijnt, of COMBAT_LOG UNIT_DIED met de pet-GUID, of
   UI_ERROR_MESSAGE na Call Pet — meet in de Forever-UI-code welke string/constante); (2) zolang dood: knop = Revive Pet
   (982) met MBUFF_TXT_PET_DEAD; na geslaagde Revive of levende pet weer normaal; (3) secure knop: alleen buiten combat
   omzetten (bestaand patroon nakijken); (4) /mh-diagnose die zegt waarom Call Pet of Revive Pet; (5) Midnight (retail)
   zelfde gat? alleen melden. TESTLIJST-regel: laat je pet sterven, de knop zegt Revive Pet.

🆕 **Rob wil er nu twee dingen bij in 5.18.5** (via Sparring 10-12, letterlijk: *"Het ontwerp voor Pussy hier wil ik ook
   graag in 5.18.5 hebben. En nog iets: we hebben een icoontje laten maken om het aantrekken van gear wat we onderweg
   krijgen wat mooier te maken. Die wil ik in 'Doe dit nu', overigens. Dat wil ik ook."*; "Pussy" = Poesie, zijn kat,
   Willow). Dit VERVANGT "pet-ontwerp pas na 5.18.5" hieronder.
   - **WEAR-ICOON: GEBOUWD 10 dec, wacht op test (HERSTART nodig: nieuw bestand).** `Media/Icons/forever_wear_64.tga` en
     `_128.tga` (1:1 omgezet uit `Downloads\MH_iconen_wear_proef\gekozen\wear_1_2_64/128.png`; sha256 van de bron =
     LEESMIJ, GEMETEN). TGA i.p.v. PNG: of Forever PNG laadt is NIET gemeten (andere Forever-addons hebben PNG's =
     kandidaat); TGA laadt elke client. package.ps1 sluit .tga niet uit (GEMETEN); de Forever-map ziet het bestand
     (GEMETEN). Code: `ns.FOREVER_WEAR_ICON` (ForeverWear.lua); overzicht `SetWearIcon` (ForeverOverview.lua, vóór SetGo):
     "Wear it" wordt een vierkant icoon 24 px met de tekst in de tooltip, grijs + FWEAR_COMBAT in een gevecht; tassen
     houden hun woord. Klein venster: icoon vóór "[Wear it]" in dezelfde link. TESTLIJST "10 dec (wear-icoon)".
   - **PET-REGEL in "Do this now": STAP 1 GEBOUWD 10 dec, wacht op test (HERSTART: nieuw bestand).** Nieuw
     `Modules/ForeverPet.lua` (alleen Camelot.toc, na ForeverZoneTip): `ns.ForeverPetLine()` = to-do (kind "pet") in
     ForeverDoNow Collect, alleen bij vrije trainingspunten: "<naam>, level N (xp/next XP): P <TRAINING_POINTS_LABEL> vrij.
     Besteed ze met <Beast Training>" (label en spellnaam uit de client; 5149 en TRAINING_POINTS_LABEL GEMETEN in Forever
     71346). Key FDONOW_PET_FMT in enUS, nlNL, ForeverClassQuests_de/fr/es/pt/ru (vertalingen van ons). `/mh pet`: in
     Forever eerst ForeverPetSlash (beslissing + reden + de meting IsSpellKnown/IsPlayerSpell over de 155 teach-spells van
     SkillLineAbility SkillLine=261, opgeslagen in `ns.db.foreverPetProbe`), daarna de oude Growl-autocast-probe (geen
     return ertussen). AFGELEID/niet gemeten: of GetPetExperience en C_PetInfo.GetPetTrainingPoints in Forever antwoorden
     (pcall; /mh pet zegt het). **STAP 2 = "Nieuw: <ability> rang R (pet-trainer | temmen)"**: pas bouwen na Robs /mh
     pet-screenshot; data (teach-spell → pet-spell → level, TP-kosten, familie) moet nog gegenereerd worden.
     BG (tassen-melding) GETEST 10 dec, zie TESTLIJST.

✅ **GEBOUWD 10 dec (Bouwchat 10-12 (2)), Ctrl-Z GETEST door Rob (goed; "op → één lager" niet gezien), NIET gereleased;
   mee in 5.18.5 alleen op Robs zin.** ⚠️ De regel is de LIJST, niet wie het item neerzette: een potion uit dezelfde lijst
   die Rob zelf op Ctrl-Z zette, werd weer de beste (Rob: *"Die heeft hij weer keurig geüpdate"*, vindt het goed).
   `ns.KeyBlockSwapConsumables` (KeyBlock.lua, vóór CheckNew). GEMETEN in de code: Update voegde alleen toe; een vast vak
   met een item telde nooit als vrij (alleen leeg, of de Warlock-healthstone-macro). Nu: bij elke CheckNew (tas-wijziging
   en SPELLS_CHANGED, 2 s later, nooit in combat) krijgt elk vast vak potion/manapotion/healthstone/bandage dat een item
   uit ZIJN eigen lijst (ns.FOREVER_CONSUMABLES hpot/mpot/hs/bandage) draagt, het item van FixedWant (beste in de tas dat
   je level mag; count 0 = valt door naar de volgende). Een ander item (van de speler) of een macro blijft staan; geen
   enkel item uit de lijst = blijft staan. snap.slots[].ours wordt bijgewerkt, zodat Undo (MayLift) het nieuwe item nog
   als het onze ziet. Draait vóór MissingRows, dus een betere potion wordt niet meer op een ander vak aangeboden.
   Bewust GEEN macro (keuze bouwchat, gemeld aan Sparring): geen macroplekken, en bandages (channel) vallen AFGELEID niet
   door meerdere /use-regels; nadeel: wisselt pas na het gevecht. Alleen Forever. Diagnose `/mh block potion`
   (CommandList, Core.lua); laatste wissel in `ns.db.keyBlockLastSwap`. Syntax OK, lint 0 HARD. NIET in het spel gezien.
   TESTLIJST "10 dec (beste potion op Ctrl-Z)".

🧪 **TWEEDE — Forever toetsenblok: beste potion automatisch op Ctrl-Z (en de hele soort). Robs wens, NOG NIET GEBOUWD;
   mag mee in 5.18.5 als het lukt, anders erna (Rob beslist bij zijn go).** Rob letterlijk (Hunter 15, 12x4-blok): *"Ik
   heb drie soorten … health potions … minor 88 tot 112 … lesser healing potion 175 tot 225 … healing potion 350 tot 450.
   Maar als ik ga kijken in mijn bar, zie ik alleen maar Control Z. Daar staat de minor, dus de kleinste. Ik wil dat
   automatisch hebben: dat op het moment dat er een betere is, die erin komt. Als die op is, dat we dan één stap lager
   doen, enzovoort. Kan dat?"*
   - GEMETEN door Sparring: Syndicator (Forever-SV, level-15-regels) toont items 929, 858 en 118; alle drie in
     `ForeverReadyBoardData.lua:246-260` (hpot, best eerst, 929 lvl 12); `KeyBlock.lua:776-790` kiest dus 929;
     `KeyBlock.lua:2599-2604` (1 dec): "het blok vult de vaste vakken ... als er zo'n item in de tas komt".
     AFGELEID (nakijken in de code): het blok vult alleen een LEGE vaste plek; een slechter item wordt niet vervangen
     door een beter, en bij "op" zakt het niet terug.
   - Ontwerp-richting (Sparring): Ctrl-Z, en hetzelfde voor de hele soort (mana potion Ctrl-X, healthstone, bandage),
     wordt een MH-macro die MH buiten combat bij BAG_UPDATE_DELAYED herschrijft naar het beste bruikbare item (patroon:
     de Warlock-healthstone-macro in ForeverBlock.lua). In combat kan MH niet herschrijven: laat de macro alle gedragen
     items aflopen, best eerst (meerdere /use-regels; de gedeelde potion-cooldown stopt de rest), of kies iets beters en
     zeg waarom. `/mh block check` (of een eigen diagnose) zegt welk item op welke plek staat en waarom.
   - Nog doen: verzoek in IDEEEN.md zetten (vaste vorm, met Robs zin) en een TESTLIJST-regel bij het bouwen.

🐾 **Forever hunter-pet in "Do this now": ONTWERP KLAAR, bouwen PAS NA de tag van 5.18.5** (Rob letterlijk: *"ja, ik volg
   je advies over de pets."*; main mag 5.18.5 niet ophouden). Ontwerp (kleine versie), van Sparring 10-12:
   - Plek: regel in "Do this now" voor hunters met pet; alleen bij een nieuw pet-level of vrije trainingspunten.
   - Inhoud: "<petnaam>: level N (xp/next XP), P punten vrij. Nieuw: <ability> rang R (pet-trainer | tem een dier dat het
     kent)."
   - Data (onderzoek A+B Sparring, GEMETEN tenzij gezegd): eis = pet-level = SpellLevel van de TEACH-spell (SkillLine
     261), niet van de pet-spell; Blizzard_TrainerUI forever: UnitLevel("pet") >= reqLevel. TP-kosten op de rij van de
     pet-spell (SkillLineAbility CharacterPoints_0); teach-rijen 0. Pet-trainer: Growl R3+ (R1/R2 vanzelf, AcquireMethod
     1), Great Stamina, Natural Armor, 5 resistances (pet-lvl 20/30/40/50). Temmen: Claw, Bite, Cower, Dash, Prowl
     (wiki + DB2; trainerlijst = serverdata, niet gemeten). Familie: CreatureFamily → SkillLine (Cat = 2, skill 209).
     API (wow-ui-source forever 71346): GetPetExperience(), C_PetInfo.GetPetTrainingPoints() (total, used),
     C_PetInfo.GetPetLoyalty(), UNIT_PET_EXPERIENCE, UNIT_PET_TRAINING_POINTS; Beast Training = Trainer-API.
   - Weglaten tot gemeten: dierennamen bij temmen; Forever-nieuwe skills (Swipe, Dismember, Web, Tendon Rip, Dust Cloud,
     Lava Breath, Pinch, Thunderstomp, "Mine!", Savage Rend, Trickster's Dance).
   - Eerst in het spel testen met een /mh pet-diagnose (beslissing + reden): werkt IsSpellKnown(teachSpellID) voor "de
     hunter kent deze rang al"? Zo ja: toon alleen wat echt aan te leren is; zo nee: later onthouden via Beast Training.
   - Bijvangst (klein): FCITY_SUB_PETTRAINER (enUS:6546) zegt "Growl" zonder rang; de trainer leert pas R3+. Nakijken.
   - IDEEEN.md "pet-XP": Rob zegt is bijgewerkt (zijn eerdere zin); deze ja hoort er ook bij.

🟢 **VOOR DE OPVOLGER — eerst lezen** (Sparring 10-12, eind van de dag):
1. **5.18.5 wacht op Rob. Geen go = geen tag.** Nog open in TESTLIJST: LS (Hunter 16 trainer, Immolation Trap), W2 (Writ
   in "Wat is wat" — ✅ GETEST 10 dec, zie TESTLIJST), BG + PL (enkelvoud), NP (twee npc-namen), TT (Shaman Ctrl-3: geen minimumlevel, navraag bij Rob).
   RR (raid-dag) is door Rob goedgekeurd in "Wat is wat" (zijn letterlijke zin staat bij Sparring). Al getest/goed: FX,
   KB, quiver; LO goedgekeurd op vertrouwen (niet getest).
2. **Midnight: 80 keys met "%d <meervoud>" (punt PL) — GEPARKEERD, niet doen zonder Sparring.**
3. **Nieuw, Robs eigen wens: Forever hunter-pet in "Do this now"** (pet-level/XP/trainingspunten, welke rang er nu bij
   komt: pet-trainer of temmen). Rob letterlijk: *"Als ik het mis, dan hoor ik het graag, maar anders vind ik dat het wel
   bij hoort, eigenlijk."* Staat in IDEEEN.md ("Forever, hunter: pet-XP …", Rob zegt bijgewerkt). Ronde A klaar, B loopt
   bij Sparring. ➡️ Ontwerp is er nu (🐾 hierboven, Rob: "ja"); **bouwen pas NA de tag van 5.18.5.**
4. Lint [18] SOFT: de 17 `_FMT_ONE`-keys (ns:LN bouwt ze bij het draaien) verschijnen als LONE; later stil maken (bv.
   `_ONE` als runtime-suffix in `tools/lint_addon.py`).
5. Nachtproef Actions: vergelijken op **17 dec** (punt NA hieronder).

PL. 🔢 **Forever: enkelvoud voor de hele soort "%d <meervoud>" — GEBOUWD, wacht op test, NIET gereleased, mag mee in
   5.18.5** (Sparring 10-12: *"repareer de hele soort, niet alleen de tassen"*; onder de vaste ja).
   - Per key GEMETEN in de code (scratch plural_sites, elke aanroep met 3 regels ervoor), van de 31 resterende keys:
     **al afgevangen** (eigen tekst voor 1): FCHARS_SEEN_DAYS (days==1 → YDAY), FDONOW_WEAP_MANY, FENCH_DONOW,
     FOV_TRAINER_MANY, FQDB_TURNIN_MORE, FRARE_LOOT, FTALENT_NEXT_MANY (free>1). **Kan geen 1 zijn of is goed Engels**:
     FDUNG_ONLY_MINE (NEAR = 2, ForeverDungeons.lua:267), FWEEK_RAID ("1 of 10 bosses" klopt), FCQ_SALVE_TIP (data
     uses = 10), FBAGUP_PUT/SWAP (tasgrootte; AFGELEID nooit 1), FHOWTO_EARLY_ORDER_AOE (min; AFGELEID ≥ 2), FCQ_AREAS
     (data; AFGELEID ≥ 2). **Gerepareerd (17)**: FBAGUP_EMPTY, FBAGUP_TIP_MORE, FBAG_SELL_DONE, FBLOCK_MCLEAN_DONE,
     FCHARS_TOTAL_COUNT, FCLICK_DONE, FGATHER_ROUTE_START, FGATHER_ROUTE_FEW, FPROF_COUNT, FRANK_DONE, FRANK_HOME,
     FRANK_OFFER, FTRAIN_ALL_CONFIRM, FTRAIN_METERS, FTRAIN_YARDS, FVEND_COUNT, FWARN_BAGS_AT (alle `_FMT`).
   - Gebouwd: één helper `ns:LN(key, n, ...)` in `Locales/Locale.lua` (n == 1 → `<key>_ONE` als die bestaat, zelfde
     argumenten); 20 aanroepen in 14 modules omgezet; `<key>_ONE` in enUS, nlNL, ruRU en Translations2026 de/fr/es/pt (4
     nieuwe fill-blokken onderaan; esMX krijgt esES; geen itIT, geen Forever-client). Vertalingen van ons.
   - Test: scratch plural_check: 119 `_ONE`-waarden, 0 met andere placeholders dan hun meervoud, alle 17 in 7 talen;
     grep: geen oude `ns:L("<key>"):format` meer voor de 17; luac -p 19 bestanden OK; check_drift alleen de 3 oude keys.
     NIET in het spel gezien.
   - **Midnight (retail), alleen geteld:** 80 enUS-keys met "%d <meervoud>" die alleen in niet-Forever-modules staan
     (o.a. ACCOUNT_WEEKLY_*_FMT, CHARPANEL_ENCH_FMT, CLICK_BLIZZ_DONE_FMT, DEATH_RECAP_TOP_FMT). Niet nagekeken welke al
     een enkelvoud hebben; niet gerepareerd. Met `ns:LN` is dat later per key één regel code + `_ONE`-teksten.

BG. 🎒 **Forever tassen-melding: enkelvoud en punt — GEBOUWD, wacht op test, NIET gereleased** (Rob, nlNL: *"Je hebt één
   grijze spullen, samen 73. Dat loopt niet."*; Sparring 10-12, onder de vaste ja voor bevestigde fouten).
   - Oorzaak (GEMETEN, Sparring + zelf gelezen): `ForeverWarnings.lua` BagMessage plakte LOW_FMT + " " + GREYS_FMT
     ("tassen Je"); geen enkelvoud voor 1 plek of 1 grijs ding.
   - Gebouwd: ". " tussen de zinnen in de code (niet in LOW_FMT, want de grote melding toont die zin los, zonder punt);
     nieuwe keys `FWARN_BAGS_LOW_ONE`, `FWARN_BAGS_GREYS_ONE_FMT`, `FWARN_BAGS_GREYS_ONE_NOPRICE` in enUS, nlNL, ruRU en
     Translations2026 de/fr/es/pt (esMX krijgt esES; itIT valt terug op Engels, geen Forever-itIT-client). Vertalingen van
     ons. Test: luac -p OK, check_drift alleen de 3 oude keys, lint 0 HARD ([1] 0 ontbrekende keys). `locale_probe` niet gedraaid. NIET in
     het spel gezien.
   - Dekkingscontrole, ALLEEN GEMELD (scratch plural_sweep; positieve controle FWARN_BAGS_LOW_FMT gevonden): 116 enUS-keys
     met "%d <meervoud>", 34 daarvan in een Forever*-module. Echte "1 …s"-kandidaten o.a. FBAG_SELL_DONE_FMT ("sold %d grey
     items"), FBAGUP_EMPTY_FMT, FRANK_DONE_FMT / FRANK_HOME_FMT / FRANK_OFFER_FMT ("%d buttons"), FQDB_TURNIN_MORE_FMT,
     FTRAIN_ALL_CONFIRM_FMT, FCHARS_SEEN_DAYS_FMT ("1 days ago"), FENCH_DONOW_FMT, FGATHER_ROUTE_*. Keys met _MANY
     (FDONOW_WEAP_MANY_FMT, FTALENT_NEXT_MANY_FMT, FOV_TRAINER_MANY_FMT) hebben AFGELEID al een enkelvoud-broer. Niet
     per key nagekeken of de code n=1 al apart afvangt.

W2. 🛠️ **Writ-tekst: de plekken die WR (4febff6) miste — GEBOUWD, wacht op test, NIET gereleased** (Sparring 10-12 vond
   `FWIW_WRITS_B` met "once a day" en 75/125/200; onder de vaste ja voor bevestigde fouten; Rob keek "Wat is wat":
   *"De quiven, de witte tekst en de reed dag: als die allemaal in 'wat is wat' staan, staan ze goed."*).
   - Dekkingscontrole (scratch writ_sweep: elke Lua-regel in Locales/ + Modules/ met een writ-woord in 7 talen én een oud
     feit; positieve controle 8/8 FWIW_WRITS_B gezien): 3 keys fout, in alle kopieën: `FWIW_WRITS_B` (8 bestanden),
     `FREP_HOW_MERCHANT` (8), `FWEEK_WRITS` (enUS, nlNL, ruRU, Translations2026 de/fr/es/pt; geen itIT-kopie). Na de
     reparatie alleen nog: "level 10" bij de Sealed Writs (klopt), ruRU-treffers op "задание" = gewone quests (vals alarm),
     ForeverTalentNext:615 (geen writ), en oude commentaarregels (ForeverWrits.lua 12/33 noemen "daily until 8 Dec",
     klopt; ForeverWritData.lua:5 "daily quest" is GEGENEREERD door tools/forever_writs.py, niet aangeraakt).
   - GEMETEN (Wowhead Forever-tooltips, `gamedata item`): Sealed Journeyman's/Expert's/Artisan's Writ 262888-262890
     alle drie "Requires Level 10" (dus "(level 10)" bleef staan); Craftsman's Writ 264011 / 264060 / 264150 =
     level 10 / 20 / 35 (nieuwe zin "De writ zelf vraagt level 10, 20 of 35").
   - Gebouwd: "once a day" → "only once", 75/125/200 → 175/225/300, plus de levelzin; ForeverWeek.lua kop-commentaar.
     de/es/esMX/fr/pt/ru door ons vertaald. `check_drift --mark FWEEK_WRITS` (6 talen). Test: luac -p 11 bestanden OK,
     check_drift daarna alleen de 3 oude keys, lint 0 HARD. NIET getest: het spel. Waar FREP_HOW_MERCHANT en FWEEK_WRITS
     in het spel staan (TESTLIJST W2) is AFGELEID uit de key-namen, niet in de code nagelopen.

NA. 🤖 **Nachtcontrole zonder Claude, via GitHub Actions — PROEF, draait naast de Claude-routine** (Sparring 10-12:
   *"akkoord met je plan, bouw het"*; advies van Sparring op Robs "Ik volg jouw advies op" over verbruik, geen letterlijke
   Rob-ja op dit plan). 📅 **Afspraak: op 17 dec `docs/NACHTCONTROLE.md` (Claude) en `docs/NACHTCONTROLE_ACTIONS.md`
   (Actions) naast elkaar leggen; daarna beslissen Sparring en Rob of de Claude-routine uit kan.** (Voor REGIE.md: Sparring
   neemt het daar op; dat bestand is van de regisseur.)
   - GEMETEN vooraf met een hand-gestarte proef-workflow (run 48525295951, daarna verwijderd): een GitHub-runner komt bij
     wago.tools (builds HTTP 200, SpellName-CSV Forever 1.60.1.71346 HTTP 200) en bij Wowhead (HTTP 200). Repo is
     openbaar (`gh api`: public); dat Actions dan gratis is, is AFGELEID uit GitHubs prijsregels, niet in de facturering gezien.
   - Gebouwd: `.github/workflows/nightcheck.yml` (cron 02:37 UTC = 03:37 CET, vóór alle wachters van REGIE tabel 1, niet op
     minuut 0; ook met de hand, met de testknop `break_network`), `tools/nightcheck_actions.py` (C1 = verse eventlijst +
     event_check, C2 = data_check --c2; per deel "NIET GEDRAAID (reden)" bij netwerk-/scriptfout of falende controle;
     "nieuw"/"al open sinds" via `docs/NACHTCONTROLE_ACTIONS.json`; builds per tak in elke regel). Pushen: pull --rebase,
     4 pogingen met wachten. DB2-cache via actions/cache; de builds-lijst wordt elke run vers gehaald (een oude lijst zou
     een dode wago levend laten lijken). `tools/event_snapshot.py` gebruikt `GITHUB_TOKEN` als die er is (anonieme API-
     limiet op een gedeelde runner). Lokale proefrun `--dry`: C1 0 / C2 0 nakijken, blinde vlek 7, npc-regels 795.
   - `.github` in de CurseForge-zip? GELEZEN (niet met een proefpakket gemeten): `tools/package.ps1:23` zet `.github` in
     `$excludeDirs` (robocopy /XD).
   - GEMETEN op GitHub: **expres-kapotte run 48527710633** (`break_network`, alle verkeer naar een dode proxy): C1 en C2
     allebei "NIET GEDRAAID" met de reden (Connection refused), en tóch gepusht. **Eerste echte run 48527844891** (3 min
     35 s): C1 0 / C2 0 nakijken, controles OK, builds live 12.1.7 (71401) / ptr 12.1.7 (71238) / forever 1.60.1
     (71346), blinde vlek 7, npc-regels 795. Eerste nachtelijke run: 11 dec 02:37 UTC.
   - Waarschuwing van GitHub (niet erg, nakijken): actions/checkout@v4, setup-python@v5 en cache@v4 draaien op Node 20,
     dat afgeschaft wordt; ze worden nu op Node 24 gedwongen. Bij een volgende ronde de versies ophogen.
   - Eerste fout bij het bouwen: `runner.temp` mag niet in de job-env (GitHub weigerde de workflow); vaste map
     `/tmp/mh-appdata` (57f7d67).

T5. 🧪 **Robs testuitslagen 10 dec (voor 5.18.5)** — via Sparring 10-12, letterlijk: *"De Control 3-tooltip kan ik niet
   zien, want mijn shaman is nog niet zo hoog genoeg. De paalnaamketen, die verdwijnt inderdaad, dus dat is goed. De Water
   Sapta kan ik ook niet testen, maar die keuren we ook goed. … Vol vertrouwen in jou."*
   - **FX (pijl na een keten): getest, goed** ("paalnaamketen" = Willow). TESTLIJST eerste FX-regel [x].
   - **LO (Water Sapta, knop "Nieuwe halen"): goedgekeurd op vertrouwen, NIET getest.** Regels blijven open.
   - **TT, Shaman-regel: niet gezien.** GEMETEN `ForeverBlock.lua:2297-2367`: geen minimumlevel; de regel staat er
     juist zolang de spell niet geleerd is (macro "MH CTRL-3" op een actieknop, zonder spell/item). AFGELEID: Rob
     verwachtte dat hij 40 moest zijn. Navraag via Sparring; niets veranderd.

KB. ⌨️ **Toetsen terug na Blizzard (punt KB, TESTLIJST "8 dec (toetsen terug)") — laatste regel gedaan, venster niet
   nodig.** Rob via Sparring 10-12 (screenshot, zijn chat letterlijk): *"key check: all 48 block keys still press the
   block: nothing to ask / placed as 12x4, layout now 12x4; AutoPushSpellToActionBar now 0 (MH keeps it 0)"*. GEMETEN
   in `KeyBlock.lua:2072`: "now 0" is de huidige CVar-waarde, "MH keeps it 0" vaste tekst; alle 48 toetsen werkten. Het
   venster is dus NIET in het echt gezien (geen toets teruggezet); de test met `/mh block check test` (8 dec) blijft het
   enige bewijs dat het venster werkt. **Dit was Forever** (Rob via Sparring, letterlijk: *"Dit was op Forever die ik
   getest heb."*). Blizzards terugzet noemt alleen de gewone WoW; of Forever geraakt wordt: niet bekend. ⚠️ Sparrings
   meting "`_retail_\WTF` byte-gelijk" zegt daarom niets over deze login (Forever schrijft in `_forever_\WTF`).
   **Midnight (retail) daarna ook goed** (Rob via Sparring, letterlijk: *"In beide feesten staat dus alles goed. … Alles
   werkt zoals het moet."*; "feesten" = games, Willow-dictaat, lezing van Sparring). Sparring GEMETEN na Robs Midnight-
   login: `bindings-cache.wtf` en `macros-cache.txt` inhoudelijk gelijk aan de kopie van vóór het inloggen (wel herschreven
   11:17); `edit-mode-cache-account.txt` 14225 → 14130 bytes en `config-cache.wtf` anders (niet uitgezocht). AFGELEID: in
   retail geen terugzet zichtbaar. Of Blizzard hem nog gaat doen: niet bekend. Komt hij later, dan hoort het venster
   vanzelf te komen; punt KB staat verder niet open.

RR. 🗓️ **Forever raid-tekst `FWIW_RAIDS_B` noemt nu de resetdag — GEBOUWD, wacht op test, NIET gereleased** (Sparring
   10-12: *"begin met 3 (FWIW_RAIDS_B)"*; geen letterlijke Rob-ja, valt onder de vaste ja voor bevestigde fouten;
   aanleiding REGIE.md + CONTENT_WATCH [2026-12-10]). GEMETEN, zelf gelezen via Exa: Blizzard "World of Warcraft:
   Forever Raids Now Live!" (news.blizzard.com artikel 24320506, 9 dec), tabel "Raid Reset Timing": *"All raids in each
   region reset at the same time weekly."* NA/LatAm dinsdag 7:00 PST, Europa woensdag 5:00 CET, Korea donderdag 8:00
   KST, Taiwan donderdag 7:00 CST (alle vier GEMETEN). Gebouwd: de zin "Blizzard has not named the day" eruit, de vier
   resettijden erin, "open" → "opened" (9 dec is voorbij). 8 bestanden: enUS, nlNL, ForeverClassQuests_deDE/esES/esMX/
   frFR/ptBR/ruRU (de/es/fr/pt/ru door ons vertaald; deDE schrijft MEZ i.p.v. CET). Test: luac -p op de 8 bestanden OK,
   lint 0 HARD, check_drift alleen de 3 oude keys (geen FWIW). NIET getest: het spel.

R4. 🧹 **Kleine punten uit REGIE.md tabel 2 (rij "DICHT 9 dec" + nachtcontrole) — afgehandeld.**
   - `DELVE_CHEST_FLOODED_HINT` (hotfix 7 dec, Rune of Unleashed Fire procte te weinig): GEMETEN `enUS.lua:1588`, de tekst
     noemt de rune alleen als een van drie manieren en zegt niets over hoe vaak hij proc't. Geen tegenspraak, niets veranderd.
   - Dire Maul Tribute (Forever-hotfixes begin dec: buffs overleven de dood niet; BoP-loot en de Tribute-kist alleen
     voor wie bij de baas was): GEMETEN `enUS.lua:6649` `FWIW_TRIBUTE_B` zegt over geen van beide iets. Niets veranderd.
     De hotfix-teksten zelf zijn overgenomen uit CONTENT_WATCH (5722, 5814), niet zelf in het artikel gelezen.
   - Nachtcontrole-snapshot ververst (`run event_snapshot --write`): live 12.1.7 (71401), ptr 12.1.7 (71238), forever
     1.60.1 (71346); positieve controle ADDON_LOADED in alle drie. Lint daarna: [23] 0 nakijken, 0 HARD.

NP. 🔢 **C2-blinde vlek (802) uitgezocht + npc-nummers één keer nagekeken** (Sparring 10-12: *"Doe A nu en B één keer"*;
   geen letterlijke Rob-ja, onder zijn vaste "ga door").
   - Oorzaak, GEMETEN (scratch loose_scan): 795 van de 802 waren `npc = N`-regels (ForeverDungeonQuestsData 505,
     ForeverDungeonGuideData 266, …). Die kan geen DB2 nakijken: de Forever-tabel Creature heeft 189 rijen (huisdieren
     e.d.; baas 11517 staat er niet in, GEMETEN met `gamedata db2 Creature`).
   - **A, gebouwd:** `tools/data_check.py` telt `npc = N` nu apart ("npc lines", NPC_LINE/NPC_LINES), niet meer als blinde
     vlek. `run data_check --c2` na de wijziging: blinde vlek 7, npc lines 795 (samen de oude 802), 0 nakijken, controles OK.
   - **B, eenmalig** (scratch npc_check.py, alle `npc =`/`npcID =` in alle Lua, Wowhead Forever-tooltip via de gamedata-
     cache, 0,4 s tussen downloads): 2429 verschillende nummers. Positieve controle 11517 = Oggleflint OK.
     KLOPT 2338. GEEN NAAM BIJ ONS 82 (bestaan bij Wowhead, niets te vergelijken; vooral ForeverWritData en ForeverTravel).
     NIET TE METEN 3: 10931 (Medallion of Faith, ForeverDungeonQuestsData:473/488) en 26502 (An Ancient Grudge, :505) geven
     404 bij Wowhead Forever — NIET in orde verklaard; 243280 (UI.lua:1303) is retail: Wowhead retail zegt Theremis, klopt.
     KLOPT NIET 6, zelf beoordeeld: 4 zijn groepsgevechten met opzet (`extraNpc` + groepsnaam: 5714 Atal'ai Defenders,
     6906 The Lost Dwarves, 9039 The Seven, 261811 Tor'Rel & Izha'Rel) — geen fout. 2 echte fouten, **gerepareerd**:
     13219 heette bij ons "Jorek Ironside", Wowhead Forever zegt Jekyll Flandring <Frostwolf Supply Officer> op precies
     onze plek 62.8, 59.4 (ForeverClassVendorData:142, :231; ForeverRepairData:307). 243855 heette in ForeverRepairData:338
     "Bubbling Cauldron", Wowhead zegt Toron Rockhoof <Blacksmithing Supplies> op 69, 47.4 (ForeverVendorSpots had het al
     goed). Test: luac -p OK, lint 0 HARD. NIET getest: het spel.
   - ⚠️ Blinde plek van B: retail-bestanden zijn óók tegen de Forever-tooltip gelegd; een retail-nummer dat in Forever
     een ander wezen is, zou als "klopt niet" verschijnen (gebeurde niet, behalve 243280).

## ▶▶▶ 9 dec (Bouwchat 09-12) — de stand

LS. 📋 **Forever: met het toetsenblok aan vraagt de lijst na de trainer ook naar de "listed"-spells — GEBOUWD, wacht op
   test, NIET gereleased** (Rob, Hunter: *"Normaal gesproken krijg ik altijd van: weer dit plaatsen en dit keer niet"*
   na Eagle Eye, Eyes of the Beast, Scare Beast; via Sparring 09-12 keuze B, Rob letterlijk: *"we gaan voor b"*).
   GEMETEN oorzaak: alle drie staan in `listed` van ForeverBlock_Hunter.lua:73-75 (Robs keuze 6 nov: zelf plaatsen);
   de blokvraag MH_KEYBLOCK_NEW gaat alleen over blok-spells (KeyBlock.lua CheckNew/MissingRows) en `ns.ForeverNoBarList`
   gaf `{}` zodra het blok stond, dus de "You just learned"-lijst (ForeverRanks.lua) zweeg. In Robs Forever-SV stond
   niets uit (geen keyBlockNewMode, geen listOff). Gebouwd: ForeverDoNow.lua `BlockListedIds()` (ids van de class-
   `listed`-namen via ns.ForeverSpellIdsFor) en `ns.ForeverNoBarList` geeft met het blok aan alleen die spells (blok-
   spells blijven bij de blokvraag). ForeverRanks.lua `FreeSlot()` slaat met het blok aan de blokbalken over
   (ns.KeyBlockBars; zelfde balknummers als KeyBlock BAR_FRAMES): "Op mijn balk" zet nooit iets op een lege bloktoets.
   De Doe-dit-nu-regel "nieuw, niet op een balk" blijft stil met het blok (niet gevraagd). Test: scratch listed_test
   (echte ForeverDoNow/ForeverSpellIds/ForeverBlock_Hunter) 7/7, waaronder blok uit = alle 3, blok aan = alleen Eagle Eye
   + Eyes of the Beast, Never onthoudt; de eerste run vond een eigen fout (`UnitClass and UnitClass()` geeft één
   waarde), gerepareerd. NIET getest: FreeSlot met het blok (AFGELEID) en het spel.

QV. 🏹 **Forever Hunter: quiver-bonus alleen met boog/kruisboog — GEBOUWD, wacht op test, NIET gereleased** (Rob, Hunter
   "Ima Hunterdude", bij de Medium Quiver: *"waar gebruik ik dat ?"*; via Sparring 09-12, Rob letterlijk: *"ja stuur maar
   door"*). GEMETEN door twee helpers van Sparring (Forever DB2 1.60.1.71346): Medium Quiver 11362 InventoryType 18,
   BagFamily 1; equip-spell 29418 subclass-mask 262148 = Bow + Crossbow; ammo pouch-spell 14824 mask 8 = Gun. Wapen-
   namen zelf GEMETEN (gamedata ItemSubClass ClassID=2, 1.60.1.71346): deDE Bogen/Armbrust/Schusswaffe, frFR Arc/
   Arbalète/Arme à feu, esES Arco/Ballesta/Arma de fuego, ptBR Arco/Besta/Arma de fogo, ruRU Лук/Арбалет/Огнестрельное,
   itIT Engels. Gebouwd: FWADV_HUN_4 (enUS, nlNL, ruRU.lua, Translations2026 de/fr/es/pt) "…10 percent faster, but only
   with the right weapon: a quiver with a bow or crossbow, an ammo pouch with a gun."; FWIW_REAGENTS_B (enUS, nlNL,
   ForeverClassQuests de/es/esMX/fr/pt/ru) dezelfde regel tussen haakjes. itIT-FWADV_HUN_4 (oudere, kortere tekst) NIET
   aangeraakt: Forever heeft geen itIT-client (DB2 geeft Engels). Vertalingen van ons. Test: luac OK, check_drift geen
   nieuwe drift, lint (zie commit). NIET getest: het spel.

WR. 🛠️ **Forever Craftsman's Writ-tekst bijgewerkt na Blizzards hotfix van 8 dec — wacht op test, NIET gereleased**
   (Sparring 09-12: *"ja, begin met punt 2"*; geen letterlijke Rob-ja, valt onder zijn vaste "ga door" voor bevestigde
   fouten; aanleiding CONTENT_WATCH [2026-12-09] + REGIE.md). GEMETEN door mh-research-a (Blizzard "WoW: Forever Hotfixes -
   December 8, 2026", artikel 24315281, Professions; zelfde tekst bij Wowhead news 384153, Output Lag e.a.): writs zijn
   nu eenmalige quests (waren daily); Journeyman 175 / Expert 225 / Artisan 300 reputatie (was 75/125/200); Expert eist
   level 20, Artisan 35 (Wowhead Forever item-tooltips 264060/264100 "Requires Level 20", 264150 "Requires Level 35";
   Journeyman 264011 "Requires Level 10", onveranderd). Gebouwd: `ForeverWrits.lua` `REP = { 175, 225, 300 }` + kop-
   commentaar; `/mh writs` zegt "already done (one-time)" i.p.v. "today". Teksten in enUS, nlNL, deDE, esES, esMX
   (alleen FWRIT_WHAT), frFR, ptBR, ruRU (de/es/fr/pt/ru door ons vertaald): FWRIT_WHAT "only once" i.p.v. "once a
   day"; FWRIT_DONE_TODAY "You already did this writ: each writ can be done only once."; FWRIT_REWARD_FMT bron
   "(Wowhead)" → "(Blizzard)". Geen eigen levelregel: het spel toont "Requires Level" al in de item-tooltip (AFGELEID uit
   de Wowhead-tooltip, niet in de client gezien). NIET gemeten: welke factie de reputatie krijgt en of de Coin Pouch nog
   een beloning is (staat niet in de hotfix; ongewijzigd gelaten). Niet gebouwd: de twee nieuwe eenmalige quests
   "You're Hired!" en "Special Deliveries" (geen quest-id's bekend). Test: luac 440 bestanden OK, lint 0 HARD,
   check_drift geen FWRIT-drift. NIET getest: het spel; `lua5.1 tools/locale_probe.lua` niet gedraaid (geen voordeur-tool).

## ▶▶▶ 8 dec (Bouwchat 08-12) — de stand

TT. 🏷️ **Tooltip van een MH-macro die de game niet kan benoemen — GEBOUWD, wacht op test, NIET gereleased** (Rob:
   *"waarom heet dit nog mh ctrl-3 ??"*, op zijn HUNTER; Sparring 08-12 corrigeerde eerst "Shaman" → Hunter, dus
   `/petstay` op Ctrl-3 klopt en er is NIETS opgeruimd; een opruim-poging is teruggedraaid vóór de commit).
   ForeverBlock.lua onderaan: `hooksecurefunc(GameTooltip, "SetAction")` → `ActionHint(slot)`: alleen voor een macro
   "MH <KEY>" (ook "MH <KEY> <tag>") waar GetMacroSpell/GetMacroItem niets geven. `KeyHint(key)`: pet-commando →
   "MH: Begleiter: Bleiben" in clientwoorden (PET + PET_ACTION_WAIT/FOLLOW/ATTACK, GEMETEN GlobalStrings deDE 71309;
   Engelse label als reserve); spell niet geleerd → "MH: Call of the Spirits — you learn it at level 40 …" (level uit
   FOREVER_TRAINER_SPELLS; GEMETEN SpellLevels 71309: 66844 = 40); geleerd maar niets op te lossen → "MH: this key
   casts …". 4 teksten FBLOCK_TIP_* in 7 talen. Test: scratch fb_test 11/11 (echte ForeverBlock*.lua: Shaman Ctrl-3
   level 40, controle met spell = geen regel, niet-MH-macro = niets, Hunter + Warlock Attack/Follow/Stay, deDE-woorden,
   account-macro met tag). ✅ Pet-regel GEZIEN op Robs screenshot 8 dec (Hunter Ctrl-3 "MH: Pet: Stay"); open: de regel
   "spell nog niet geleerd" (Shaman Ctrl-3).

FX. 🐞 **Fout gerepareerd: de pijl sprong na een keten vanzelf naar een extra — wacht op test, NIET gereleased** (Rob,
   Shaman 20, net 96 ingeleverd: *"in één keer krijg ik Route Burnout Remains"*; via Sparring 08-12). GEMETEN oorzaak:
   `FollowStep` (ForeverClassQuests.lua) koos na het einde van de keten met `NowPick(true)`, dus mét aangezette extra's.
   Op zijn Shaman (GUID Player-6944-011B5537, Enhancement) staan in de Forever-SV `fcqExtrasChar` sleepingbag, knapsack
   en firstmount AAN (ooit "Help me with this"). Dat botste met Robs keuze van 6 dec (een extra pakt nooit vanzelf de
   pijl). Reparatie: FollowStep kiest vanzelf alleen class-ketens (`NowPick()`); een extra die je zelf koos via "Show the
   way" krijgt nu `follow.chain` (zoals "Help me with this" al deed) en wordt dus wél verder gevolgd. Hele soort: de
   andere plekken die de pijl zetten zijn klikken (Go, ForeverExtraStart, de rij in het overzicht). Diagnose:
   `/mh classquest` regel "extras here: <key> ON/off (reden) … The arrow moves on by itself to class chains only".
   Test: scratch lost_test 30/30; tegenproef met de oude `NowPick(true)` gaf precies Robs regel ("moved on to
   sleepingbag:79007:get:1413,46.36,73.9", pijl op Burned-Out Remains). fcq_check 0 fouten.

LO. 🧪 **"Kwijt of mislukt? Haal een nieuwe" op het class-quest-kaartje — GEBOUWD, wacht op test, NIET gereleased**
   (Rob via Sparring 08-12: *"… dat ze weten dat ze gewoon terug moeten om een nieuw flesje te halen."*). Nieuw veld
   `lost = { q, name, from[, obj] }` op een quest-stap (ForeverClassQuests.lua); StepRaw geeft het mee op de "do"-stap,
   het kaartje toont `FCQ_LOST_FMT` (oranje, onder SalveLine): NPC (NpcName), zone, questtitel van de client (QuestTitle)
   of de Engelse naam. 7 talen (geen itIT: Forever-only). `ns.ForeverCQCardData` nieuw voor de scratch-test.
   Hele soort, GEMETEN: Polestar `ClassRewards.lua` quests-tabel (quest → keten) min alles wat MH kent → 25 kandidaten
   in ketens die MH volgt; questteksten in Spoken QuestText, gever/inleveraar in Polestar_QuestDB Quests.lua:
   972 Water Sapta (Islen, stap 63) · 94616 Water Sapta (Norric, 94502) · 94472 Earth Sapta (Teo, 94374) · 94473 Fire
   Sapta (Braldir, 94467) · 1790 / 1789 The Symbol of Life (Duthorian 1786 / Tiza 1783; tekst: "return to me and I will
   give you another Symbol of Life") · 7666 Again Into the Great Ossuary (Grayson, 7647, alleen bij het Scryer-doel).
   ✅ Ook gebouwd (Sparring 08-12: "alleen als je het in de quest-tekst kunt meten"; GEMETEN Spoken 1103: "Tiev can help
   you plenty if you be needin' to see the pure water spirit again. Bring me a water sapta from Islen"): stap 100
   (inleveren bij de geest) krijgt `lost.help` + `lost.turn` → `FCQ_LOST_HELP_FMT` "Can't see the spirit any more? Tiev
   Mordune (Silverpine) … quest Call of Water. First get what he asks for from Islen (quest Water Sapta)". Tiev 7007 in
   S (plek Polestar Npcs.lua; Wowhead geeft geen spawn) en NPC_NAMES (GEMETEN gamedata per taal: ptBR "Tiev Borduno",
   ruRU "Тьев Мордун", rest Engels). Een inleverstap toont `lost` alleen met `turn`. Niet bij 96 (inleveren bij Islen).
   Horde earth/fire-sapta: geen vervang-quest gevonden.
   ✅ **Knop "Nieuwe halen" + omweg** (Rob via Sparring 08-12: *"ik heb ook een stap nodig waarmee ik weer terug kan. Dus
   die optie moet erin zitten. Ik zal echt niet de enige zijn die doodgaat."*). ForeverClassQuests.lua blok "Get a new
   one" vóór StepRaw: `LostStep(e)` (in StepRaw na PreStep, alleen bij open doel of `lost.turn`): vervang-quest in log →
   "turn" bij `lost.to or lost.from` en het gedrukt-merk weg; gedrukt (`ns.db.fcqLost[guid][stap]`) → "get" bij de
   gever; `lost.help` (Tiev) eerst help.item via help.q. `LostButton(s)` → `d.lostBtn` → knop `f.lostBtn` links onder
   (FCQ_LOST_BTN / FCQ_LOST_BACK_BTN, 7 talen); weg als `lost.item` in je tas zit (GEMETEN ItemSparse 71309: 6637 Water
   Sapta, 6635 Earth Sapta, 6866 Symbol of Life, 18746 Divination Scryer; 94502 en 94467 zonder item: daar altijd).
   Klik = `ns.ForeverCQLostToggle` → kaartje ververst + `ns.ForeverClassQuestGo()` (dezelfde pijl-deur, dus eigenaar en
   label volgens de route-regels); FollowStep schuift daarna mee. Diagnose: `/mh classquest` regel "get a new one: …;
   pressed for: …". Test: scratch lost_test 23/23, fcq_check 0 fouten. NIET getest: het venster zelf (knopbreedte,
   plek) en het spel.
   Andere kandidaten (Warlock Orb of Orahil, Rogue Touch of Zanzil, Warrior Essence of the Exile …) zijn geen vervanging.
   Test: scratch lost_test 11/11 (63 Engels + clientnaam, controle zonder regel, 94502, 94374, 94467, 1786, 1783, 100
   Tiev + ptBR-naam, controle: inleverstap van 63 zonder regel);
   fcq_check 0 fouten. NIET getest: het 7647-filter.

R4. 🚀 **RELEASE 5.18.4 — getagd door Bouwchat 08-12** (Rob via Sparring 08-12, letterlijk: *"Go voor 5.18.4."*). Bevat
   v5.18.3..HEAD: toetsenblok na Blizzards terugzet (KB), eigen foutenlog + /mh report (EL), Forever "Quest N of M" (SN),
   gather-seed 120 plekken. `RELEASE_NOTES.md` = `docs/CURSEFORGE_5.18.4.md` (cmp gelijk). Eerste release door het slot
   (RS). Release-commit 80a4d90; run 48149000328 groen (slot + vaste SHA 01e8631 GEMETEN in het log). ✅ **Staat op
   CurseForge** (GEMETEN, CF-API 8 dec): 10144743 MidnightHelper-v5.18.4.zip (12.0.7-12.1.7) en 10144780
   MidnightHelper-v5.18.4-forever.zip (1.60.1), beide status 4, release.

EL. 🧾 **Eigen foutenlog (klus 4)** (zelfde zin van Rob als RS hieronder). ✅ GETEST door Rob 8 dec in Forever na een
   herstart (via Sparring 08-12: *"tot nu toe blijkt het helemaal goed te gaan"*; zijn /mh report toonde de testfout
   ErrorLog.lua:230 en 56 andere addons). NIET gereleased; Sparring vroeg Rob om een go voor 5.18.4. Nieuw `Modules/ErrorLog.lua`, als eerste van
   onze bestanden in BEIDE toc's. Bewaart de laatste 20 fouten waarvan tekst of stack "MidnightHelper" noemt in
   `MidnightHelperDB.errorLog` {msg, where = bestand:regel, stack, ver, first, last, count}; vóór ADDON_LOADED in een
   wachtrij, bij PLAYER_LOGIN in de db. Drie ingangen, de eerste die bestaat wint (GEMETEN in BugGrabber v12.1.3):
   (1) BugGrabber: EventRegistry "BugGrabber.BugGrabbed" + `BugGrabber:GetErrorByID` (BugGrabber zet zelf
   seterrorhandler op een no-op, r. 924); (2) zonder BugGrabber met C_ScriptErrors: eigen SCRIPT_ERROR-luisteraar;
   (3) anders seterrorhandler-wrapper die de vorige handler ALTIJD aanroept en alleen op de melding beslist. Alles in
   pcall, secrets worden weggegooid. `/mh errors [test|clear]` (Core.lua) toont lijst + ingang; "test" gooit via
   C_Timer een echte fout in ErrorLog.lua. `/mh report` (SupportReport.lua): laatste 3 MH-fouten + "Other addons (n):
   naam versie, …". 4 teksten in 8 talen (de/fr/es/pt/it/ru door ons vertaald). Test: scratch el_test 18/18.
   NIET getest: of 12.1.7/Forever C_ScriptErrors hebben (ingang 2) en of SCRIPT_ERROR ook vuurt met scriptErrors uit.

RS. 🔒 **Slot vóór de release (klus 3)** (Rob via Sparring 08-12, letterlijk: *"Ik volg jouw advies over het verbeteren
   van ons systeem dus begin nou met uitvoeren."*). `.github/workflows/release.yml`: vóór de packager nu Gate 1 = lint
   (0 HARD) en Gate 2+3 = tag (zonder `v` en `-forever`) gelijk aan `## Version` in MidnightHelper.toc én
   MidnightHelper_Camelot.toc, en RELEASE_NOTES.md byte-gelijk (`cmp`) aan docs/CURSEFORGE_<ver>.md. Faalt er één, dan
   stopt de run vóór CurseForge/Wago/GitHub. Packager vast op `01e8631a…3812 # v2.7.0` (GEMETEN: run 47905832212 van
   5.18.3 laadde @v2 als die SHA; `git ls-remote --tags`: v2^{} = v2.7.0^{}). Nieuw: `workflow_dispatch` met invoer
   `tag` draait ALLEEN het slot (alle packager-stappen eisen `github.event_name == 'push'`). Commit f35b79c. GEMETEN op
   GitHub: run 48087381533 (tag=v5.18.3) groen, packager-stappen overgeslagen; run 48087389110 (tag=v9.9.9) rood in
   Gate 2+3 met 3 fouten (beide toc's 5.18.3, docs/CURSEFORGE_9.9.9.md bestaat niet). NIET getest: een rode lint in CI
   (AFGELEID: lint_addon.py geeft exit 1 bij HARD), het "tekst wijkt af"-pad met een bestaand bestand, de `-forever`-tag
   en een echte tag-push met de vaste SHA (dat is pas de volgende release).

KB. 🔴 **Blizzard zet op 9 dec (EU 10 dec) toetsen, macro's, CVars en Edit Mode terug** (regie 8 dec, API_WATCH.md
   [2026-12-08]). ✅ **Optie B GEBOUWD** (Rob via Sparring 08-12, letterlijk: *"B"*) en ✅ GETEST door Rob 8 dec (*"Ja, de
   blokken-checktest is helemaal gelukt."*); open: de testregel "na de echte terugzet (10 dec)". NIET gereleased. KeyBlock.lua (blok onder "8 Dec 2026", vóór
   `ns.KeyBlockUndo`): `KeyMap`/`LostKeys` (welke door MH gezette bloktoetsen iets anders doen), `CheckKeys` bij login
   (na `CheckLayoutAtLogin`, alleen als de indeling klopt) → StaticPopup `MH_KEYBLOCK_KEYS_LOST`; Ja = `RestoreLostKeys`
   (alleen die toetsen + AutoPush 0), Nu niet = `db.keyBlockKeysDeclined[MyKey()]` = die sleutelset. `/mh block check
   [test]` (Core.lua) print beslissing + reden, `db.keyBlockKeyCheck`; "test" haalt echt één bloktoets weg (zelfde deur).
   Undo: alleen terug als de toets nog doet wat MH zette; nieuw veld `set` in snap.binds (Place, Update) en in
   `db.bindSnapshot` (ApplyLayout apply/clean, BarEightKeys). Oude rijen zonder `set`: KeyBlock = blokcommando / "" /
   blokbalk-prefix; ApplyLayout = leeg of ACTIONBUTTON/MULTIACTIONBAR. AutoPush alleen terug als hij nog "0" is.
   5 nieuwe teksten in 8 talen (enUS, nlNL, ruRU + de/fr/es/pt/it in Translations2026, door ons vertaald; spelwoord
   KEY_BINDINGS GEMETEN per client in GlobalStrings 12.1.7.71319). Test: scratch kb_test (echte KeyBlock.lua +
   ApplyLayout.lua, 20 controles, 0 fouten). Oorspronkelijke meting:
   GEMETEN: (1) stil fout: KeyBlock denkt "blok staat" (snapshot in SV), maar de login-controle (KeyBlock.lua
   `CheckLayoutAtLogin`) vergelijkt alleen de indeling, niet of de toetsen er nog op staan (`BlockKeysLive` bestaat al);
   (2) blind terugzetten bij undo: KeyBlock.lua `ns.KeyBlockUndo` (binds + AutoPush-CVar) en ApplyLayout.lua `undo`
   (`db.bindSnapshot`, ook van BarEightKeys); (3) veilig: ForeverMacros `UndoFreedKeys` (alleen lege toets),
   ForeverKeyExtras (alleen als nog van MH), macro's overal op naam. Advies B: login-venster "Blizzard zette je toetsen
   terug; bloktoetsen terugzetten?" + undo alleen als de toets nog van MH is. Werkt ook als het ná 9 dec uitkomt.
   Omweg nu al: `/mh block undo`, dan opnieuw plaatsen.

## ▶▶▶ 7 dec (Bouwchat 07-12 (2)) — de stand

R3. 🚀 **RELEASE 5.18.3 — getagd door Bouwchat 07-12 (3)** (Rob via Sparring 07-12, letterlijk: *"Go voor 5.18.3.
   Vermeld ook duidelijk bij de changelog dat we nu een tabblad Extra's hebben voor de extra dingen die we zoveel mogelijk
   gaan vullen in de komende tijd. Zoiets."*). Bevat alles v5.18.2..HEAD (Extras-tab, rust bij level-up, class-quest-
   kaartje, Shaman shocks, gear-tip enchant, fixes). class_check 0 FOUT (Forever build 1.60.1.71309), gather-seed 119
   plekken. ✅ **Staat op CurseForge** (GEMETEN, CF-API 7 dec): 10120359 MidnightHelper-v5.18.3.zip (12.0.7-12.1.7),
   10120399 MidnightHelper-v5.18.3-forever.zip (1.60.1), beide status 4, release; run 47905832212 groen.

SN. 🔢 **"Quest N of M" op het gewone class-quest-kaartje — ✅ GETEST door Rob 8 dec (via Sparring 08-12: *"1 en 2
   gecontroleerd en goed gekeurd"*; open: de regels "extra onveranderd" en "geen getal bij Dreadsteed/Charger"), NIET in
   5.18.3, geen go voor een release** (Rob via Sparring 07-12, letterlijk: *"Kunnen wij ook aangeven in ons schermpje hoeveel stappen het zijn"*
   … *"Ja, doe alleen maar de stappen, en de tijd doen we niet."*). ForeverClassQuests.lua: `StepLineOf(c)` = plek
   van `Current(c)` in `c.quests` / aantal (een alt-quest = dezelfde stap). Weggelaten bij een keten van 1 quest en bij
   `strict`-ketens (takken naast elkaar: Dreadsteed, Charger). CQWUpdate zet hem vóór "SHAMAN · LEVEL 20"; extra's
   gebruiken dezelfde hulp (de oude vergelijking `e.alt == s.q` raakte nooit: alt is een lijst). fcq_check 0 fouten.
   ✅ itIT zonder `FCQ_CARD_STEP_FMT` is GOED, geen fout (Bouwchat 08-12, 8 dec, GEMETEN): Forever-itIT GlobalStrings
   (1.60.1.71309) zijn Engels (QUESTS_LABEL "Quests", QUEST_LOG "Quest Log"; controle frFR = "Quêtes"), dus de client
   toont "Quest". Live itIT zegt "Missioni", maar het kaartje is Forever-only. Zelfde vaste keuze als de andere
   Forever-blokken in Translations2026.lua ("No itIT: Forever has no Italian client"). Niets aan veranderd.

GT. 🦺 **GETEST door Rob 7 dec (via Sparring 07-12: *"Volgens mij gaat alles goed zo, toch?"*) — Forever draag-advies
   zwijgt bij een upgrade** (Rob via Sparring 07-12, letterlijk: *"ja doe maar"*). Na de test (GEMETEN op Robs nlNL-
   screenshot): de naam stond dubbel, "Armor +8, Stamina +1 (+8 Armor, +1 Stamina)", en onze naam is niet die van de
   client ("Stamina +1 and Armor +8"). Gerepareerd: `EnchantCost` geeft nu alleen de stats; de naam alleen voor een
   enchant zonder weegbare stats. Daarna de hele soort (Sparring 07-12, onder Robs ja): `ns.ForeverEnchantName`
   (ForeverEnchantCheck.lua) geeft nu zelf de stats in clientwoorden, de spellnaam alleen zonder stats; zo volgen de
   groene upgrade-regel (LoseText), de oppak-melding, Doe dit nu, de grijze regel én het enchant-overzicht (row.name)
   dezelfde deur. Gegrept: dit waren de enige plekken waar FOREVER_ENCH_BY_ID als naam naar de speler gaat. Wacht op
   twee testregels (TESTLIJST "Nieuw (na de test)" en "Nieuw: overal dezelfde woorden"). Belt/Bracers (b) dicht:
   why "score -1.52 = main stats -1.5 + minor [...]; stamina +0, armor -1" leest logisch. Uitkomst B (GEMETEN in een Lua-test met Robs getallen, scratch gt_test,
   score -0.2 exact terug): "main -0.2" was de HELE score (main stats + `minor` Stamina 0,3 / Armor 0,02 / Agility 0,2
   per punt). Nieuw 71 armor = 1,42; gedragen 58 + 8 (kit) armor = 1,32 plus 1 Stamina = 0,3 → -0,2. Spirit telt niet
   voor Enhancement. "stamina +0" was een fout in het why-regeltje: Stamina is `minor`, dus de tie-kolom is altijd 0.
   Het OORDEEL klopt (netto +5 armor, -1 Stamina, +2 Spirit = bijna gelijk); Pawn/Polestar rekenen de kit AFGELEID niet
   mee. Gebouwd A: `EnchantCost` (ForeverQuestHint.lua, na IsBetter): hetzelfde IsBetter-oordeel op het gedragen stuk
   ZONDER de enchant(s) die je kwijtraakt; zegt dat "beter", dan 9e return van `ns.ForeverGearTipText` = grijze
   tooltipregel `FGEAR_ENCH_COST_FMT` (8 talen: enUS/nl/ru + de/fr/es/pt/it in Translations2026, door ons vertaald) met
   naam (`ns.ForeverEnchantName`) + stats ("+8 Armor, +1 Stamina", client-woorden). Gaat vóór de gele sidegrade-regel.
   `/mh wear why` toont nu "score … = main stats … + minor [..]; stamina <echt>, … without that enchant it WOULD be
   better: …". Doe dit nu/Wear it lezen alleen de 1e return: blijven stil (zelfde deur). Belt/Bracers "-1.52": niet te
   meten zonder hun links; Rob stuurt de nieuwe why-regels (TESTLIJST). Testregel in TESTLIJST "7 dec (gear-tip enchant)".
   Oude tekst van het punt: Aanleiding: Rob,
   Ima Shammydude, Shaman 19 Enhancement, Forever. In zijn tas Grizzly Jerkin of Spirit (71 armor, +4 Spirit, BoE); hij
   draagt Burnt Leather Vest (58 armor, +2 Spirit, enchant "Stamina +1 and Armor +8"). Pawn en Polestar: +38% tot +88%.
   MH zwijgt. Rob: *"waarom geen advies voor deze ??"* `/mh wear why`: "[Grizzly Jerkin of Spirit] (INVTYPE_CHEST, bag 0
   slot 20): not better (main -0.2, stamina +0, armor +5, dps n/a, spell damage +0 x 0; enchant(s) you would lose: 15)".
   Ook Patched Leather Belt / Canvas Bracers met "main -1.52".
   A. Bouwen: als MH een draagbaar stuk "net niet beter" vindt, vooral door een enchant die je kwijtraakt, een grijze
      MH-regel in de tooltip met de reden, bv. "MH: not better: you would lose your enchant (+8 Armor, +1 Stamina)" — de
      enchant zoals de client hem noemt. 7 talen. Zelfde deur als `ns.ForeverGearTipText` (ForeverQuestHint.lua:1192),
      zodat tooltip, Doe dit nu en `/mh wear why` het eens zijn. Geen regel bij duidelijk slechtere spullen (geen ruis).
   B. Uitzoeken + fixen als het fout is: waar komt "main -0.2" vandaan als geen van beide Str/Agi heeft (telt Spirit
      negatief? `Score` in ForeverQuestHint.lua:338)? Waarom "stamina +0" terwijl de enchant +1 Stamina geeft (en "armor
      +5": 71 − 58 − 8 = 5, dus de enchant-armor telt wél)? Meet met echte itemdata (gamedata item-tooltips; id's uit de
      links in Robs chat-dump/SavedVariables), per punt GEMETEN of AFGELEID.
   Testregel in TESTLIJST, lint 0 HARD, commit-hash naar Sparring 07-12. Geen release zonder Robs letterlijke go.
   Werk: eerst `docs/OCHTENDRONDE`-achtig ophalen (git status, pull --rebase), dan ForeverQuestHint.lua lezen rond 338 en
   1192 en ForeverWear.lua (`/mh wear why`).

🔴 **WERKREGEL (Sparring 07-12, op Robs vraag *"Zijn alle vragen eerst goed onderzocht in de addons en online?"*): bij elk
"niet te meten" eerst ALLE lokale addons van `_forever_` grepen** — Spoken (`SpokenQuests*\generated\*_lookups.lua`,
`text_table.lua`: gever/inleveraar/questtekst), Polestar (`Polestar_QuestDB\Quests.lua` + `Npcs.lua`, `Polestar_Codex`:
alleen vergelijken, GPL), Zygor (`Guides-Forever`, `Data-Forever\QuestDBData.lua`, `Chains.lua`), QuestieDB. Pas daarna
"NIET GEMETEN" zeggen. Snel: een scratch-script dat `os.walk` over `_forever_\Interface\AddOns` doet en per id een stukje
context print (zo vond ik op 7 dec in één run: Tauren-gever, 97446, de exclusieve mount-groep, Sebastians tweede bron).

ET. 🗂️ **Extras eigen tab + kaartje van een extra — ✅ GOEDGEKEURD door Rob 7 dec** (via Sparring 07-12: *"Ook heb ik de
   extra's bekeken, en dat is goedgekeurd"*) (Rob via
   Sparring 07-12, letterlijk: *"Ja, de [Extras] krijgt een eigen tabblad, en ik volg jouw advies waar je hem neerzet"*; en
   *"bovenaan grooter gewoon staan dat dit dus voor de cozy bag is"*). ForeverOverview.lua: TABS Now · Your class ·
   **Extras** · Find …; weg uit GROUPS.class; TAB_SLOTS 7 → 8 (layout D: 96 + 8×46 + 4×30 = 584 van 600 px, AFGELEID uit
   de constanten, niet in het spel gezien). Optie C (tip in Doe dit nu), B en D bewust NIET (Rob 6 dec: Doe dit nu voelt
   dan "verplicht"). Kaartje (ForeverClassQuests.lua CardData/CQWUpdate): voor `c.optIn` → head = "Quest N of M ·
   <questnaam>", title = beloning (ChainName), icoon = `C_Item.GetItemIconByID(nameItem)` of `c.icon` (mount:
   Ability_Mount_RidingHorse, ook gebruikt in ForeverKeyExtras.lua); de note houdt alleen "open a flight map". Gewone
   kaartjes: class-icoon terug via `f.classIcon`. Tests fcqextras/fcqsbB/fcqquiet 0 fouten.
   Checker-uitzoekwerk (Sparring vroeg): de 7 zachte C6-FOUT (Rogue 12x4 lvl 27 met Priest-macro's) kwamen NIET terug:
   `run class_check --keep` op dezelfde bestanden = 0 FOUT (GEMETEN). Oorzaak AFGELEID: twee lint-runs tegelijk (de
   stop-hook van Sparring en mijn eigen) schrijven hetzelfde `class_check_dump.txt` in de gamedata-cache; de M-regels
   (macro's) hangen aan het laatst geschreven scherm, dus een gemengd bestand plakt Priest-macro's aan een Rogue-scherm.
   Fix-idee (niet gebouwd): een dumpnaam per run (pid) in class_check.py.

RT. 🧪 **Robs test 7 dec (Shaman 19, Crossroads, nlNL) — 3 zinnen gerepareerd, wacht op test** (Sparring 07-12; bugs
   onder Robs eerdere ja). Afgevinkt in TESTLIJST: shaman-rij + 2 regels, class-quest-kaartje en slaapzak komen niet
   vanzelf; Midnight-herstart zonder fouten. Gerepareerd: (1) `ns.ArrowAtStepText` (NativeArrow.lua): `linkKind ==
   "flight"` → nieuw `ARROW_AT_FLIGHT_FMT` ("fly to %s … where you land") i.p.v. "go through". (2) `FTRAVEL_IN_FMT` enUS
   "%s, from %s" (nl "vanuit", es "desde", pt "saindo de", ru "отправление:"; de "ab"/fr "depuis" bleven) + vertrek-haven
   bij naam: step `fromName` = link.aName/bName; N1 kreeg `FTRAVEL_RATCHET`/`FTRAVEL_BOOTYBAY` (AreaTable 392/35, GEMETEN
   per taal; ⚠️ gamedata `--locale` wil de VOLLEDIGE code, `frFR`; `fr`/`de` geven stil Engels). (3) Plek met `pickup =
   true` (Knapsack-rol) → `FCQ_CARD_PICKUP_FMT`/`FCQ_PICKUP_FMT`. Slaapzak heeft dit patroon niet (daar geeft een object
   de quest). Open (Rob kiest): Extras beter vindbaar — opties in het bericht aan Sparring.

XT. 🐂 **Tauren-mount + twijfels — GEBOUWD door Bouwchat 07-12 (2), wacht op test** (Sparring 07-12, onder Robs
   "Alles bouwen"). GEMETEN in lokale addons: 97204 Kar 3690 → Harb Clawhoof 3685 (Polestar Quests.lua ender 3685); 96982
   Harb → Harb (Spoken questlog_npc_lookups + quest_id_lookups "Harb Clawhoof" = 96982; Polestar hetzelfde), doelen Grey
   267226 /1, Brown 267227 /2, White 267216 /3 (Polestar + WH-volgorde). 97446 = dezelfde kodo-quest bij Tylana Clawhoof
   269152, Stonetalon 46.0, 59.9 (Spoken + Polestar). Alle "Your First …"-quests (13 id's) zijn één exclusieve groep
   (Polestar): nieuw `c.doneAny` in Step → één ervan af = mount klaar (ook 97171/98166/99326, de andere Human-paarden).
   `MOUNT_NOT_SHOWN` is nu leeg (mechaniek blijft). Twijfels: (a) Sebastian: Polestar Npcs 55.3, 95.5 = Zephras → pijl
   verplaatst van 59.2, 99.6 naar 55.3, 95.5 (twee tegen één, Icy Veins + één reactie). (b) Red Bag als beloning: NIET
   lokaal te bewijzen; Polestar heeft geen beloning voor 84146, de questtekst (Spoken) zegt alleen dat je de tas op de tafel
   vindt; WH News en Icy Veins zeggen Red Bag 226697 (NIET 10959, dat is de Demon Hide Sack). Open → Rob in het spel.
   (c) Rijprijs: Spoken-questtekst zegt alleen "for a fee"; Zygor discountgold(…,1000000) = 100g; gidsen 100/90g. In-game
   prijs open → Rob. Alles staat in `/mh classquest` (NOT SURE). Checks: fcqextras 0 fouten (incl. Tauren, 97446, 97171),
   fcq_check 0 fouten.

XB. 🎒 **Forever Extras: drie tassen + gratis eerste mount — GEBOUWD door Bouwchat 07-12 (2), wacht op test** (Rob via
   Sparring 07-12, letterlijk: *"Alles bouwen"*). `ForeverClassQuests.lua`, na de slaapzak: `BothFactions(make)` zet een
   keten voor beide facties in CHAINS.ALL. Keys `knapsack` (11324; 624 → 626, start item 4056 uit object 2554 op de STV-
   schepen, `e.item`), `hyjalsatchel` (260307 + Clasp 260308; 93197 → 93406 met objs idx 1 → 93269), `redbag` (226697;
   84135 → 84146), `firstmount` (per ras via `races`, 8 rassen incl. Skyborne beide facties; leer-quest objs idx 1 bij de
   trainer, inleveren bij de mount-verkoper; mount-quest 3-4 "look"-doelen). Tauren eerst weg, ✅ later toegevoegd (XT). Nieuw in de motor: `c.bodyArgs(c, H)` voor eigen Extras-teksten, `c.unsure` (lijst "NOT SURE" in
   /mh classquest, ook de slaapzak-regel nu zo), `cardPrefer` (kaartje volgt de extra van "Help me with this"; Show the way
   in Do this now zet het terug; te zien in de kaartregel van /mh classquest). NPC/OBJ-namen per taal: 25 nieuwe regels
   (WH-tooltips). Zoekwoorden: EXTRA_WORDS in ForeverOverview.lua. Teksten: 15 keys enUS + nlNL, de/fr/es/pt/ru door
   mh-writer (door ons vertaald). Data: `Tools\verhuizing\extras_data_{knapsack,hyjal,redbag,mount}_2026-12-07.md`;
   controleronde `extras_teksten_controle_{A,B}_2026-12-07.md` → gebouwd uit B (vaste ja): mount-inlevering bij de
   verkoper, Red Bag stealth -2 voor Rogues/Druids + fatigue + nieuwe potion in Booty Bay, Knapsack "none are elite".
   NIET ZEKER (in /mh classquest): plek Sebastian Jurgens (59.2, 99.6 uit Icy Veins/reactie; Zephras 55.3, 95.5), Red Bag
   op Wowhead nog "unconfirmed", Hyjal req 56 uit één database, rijles 100g uit gidsen (niet in-game).
   Checks: scratch fcqextras 0 fouten (10 ras/factie-combinaties), fcqsbB 4/4, fcqquiet 16/16, fcq_check 0 fouten,
   luac OK, lint 0 HARD, SelftestData opnieuw (data_check --emit). TESTLIJST "7 dec (tassen + eerste mount)", SITE_SEIN.

## ▶▶▶ 7 dec (Bouwchat 07-12) — de stand

Ochtend: werkmap schoon op dd1d4be; pull bracht 57c78bd (alleen docs van de nachtwachters). Gereleased: 5.18.2.

CQ. 🤫 **Forever: class-quest-kaartje rustiger, net als de slaapzak — GEBOUWD door Bouwchat 07-12, wacht op test** (Rob, 6 dec
   in Sparring 06-12, letterlijk: *"Ja maar dat doen we morgen"*; Sparring 07-12 gaf het door als "Ga"). ForeverClassQuests.lua,
   blok bij `cqwClosedFor`: `CardSeen(id)` = per character (`ns.db.fcqCardSeenChar[<GUID via ns.ForeverCharKey("fcqCardSeen",
   copy=false)>]`) de stap-id waarvoor het kaartje laatst opkwam of stil genoteerd werd. CQWUpdate: kaartje niet op en geen
   `extraWake`/`cardWake` → (a) binnen `CARD_QUIET_S` = 10 s na PLAYER_ENTERING_WORLD (QUEST_LOG_UPDATE rekt dat met 3 s, nooit
   voorbij 30 s) alleen noteren; (b) zelfde id als genoteerd → weg; (c) nieuwe id maar niet `ns.IsCalm()` → `ns.WhenCalm(
   "classquest new step", CQWUpdate)`; anders op + noteren. Al open = blijft volgen. `cardWake`: "Show the way"
   (`ns.ForeverClassQuestGo` wordt onderaan het bestand ingepakt) en aanzetten in Quiet helpers. Kruisje/Escape houden het nu ook
   na /reload weg (punt K hieronder is daarmee opgelost). `/mh classquest`: reden + "last step it came up for". Geen nieuwe teksten.
   Offline: scratch fcqquiet 16/16 (login, zone, questlog, nieuwe stap, Escape, /reload, Go, gevecht, laat-ladende log,
   schakelaar), fcq_check 0 fouten. TESTLIJST "7 dec (class-quest-kaartje rustig)", IDEEEN bovenaan. AFGELEID, niet gemeten:
   10 s is genoeg voor de questlog in Forever na het inloggen (zo niet: een stap die later "landt" geeft nog één keer het kaartje).
   Commit 4143259.

SV. ✈️ **Slaapzak: vliegadvies + route-begeleiding — optie B GEBOUWD, wacht op test** (Samtat; Rob via Sparring 07-12:
   *"Ja, vliegadvies over slaapzak uitzoeken en de route onthouden en begeleiden."* → *"ik volg jouw advies met betrekking
   tot de slaapzak"* = B). Het meeste bestond al (reisplanner, "The way there", routepaneel, ring op de vluchtkaart, pijl
   volgt de keten). Nieuw: CardData (ForeverClassQuests.lua) zet voor een extra (`c.optIn`) "Quest N of #c.quests"
   (`FCQ_CARD_STEP_FMT`) vóór de note, en `FCQ_CARD_OPEN_TAXI` erachter als `ns.ForeverTaxiLearnedCount()` (nieuw,
   ForeverTravel.lua) 0 is. 2 teksten in enUS/nlNL + ForeverClassQuests_{de,es,fr,pt,ru}.lua (door ons vertaald; termen
   als FTRAVEL_FLY_FMT: Flugmeister, maître de vol, maestro de vuelo, mestre de voo, распорядитель полетов). Scratch
   fcqsbB 4/4, fcq_check 0 fouten. TESTLIJST "7 dec (slaapzak B)".
   ✅ Zoekbalk vindt de extra's — GEBOUWD door Bouwchat 07-12 (2), wacht op test (Rob via Sparring 07-12, letterlijk:
   *"Ja dat mag gebouwd worden"*). SearchRows (ForeverOverview.lua, blok "Extras" na de class quests): per extra uit
   ns.ForeverExtrasList één rij, label = e.title (clientnaam), zoekwoorden "extra optional " .. EXTRA_WORDS[e.key]
   (tabel boven SEARCH_TTL; sleepingbag = "sleeping bag cozy bag rest camp"), context FOV_TAB_EXTRAS, klik →
   ShowForeverOverviewPage("extras"). Nieuwe extra = vanzelf mee; eigen woorden in EXTRA_WORDS. Geen nieuwe teksten.
   Scratch fovxsearch 4/4 (96 rijen totaal), luac OK. TESTLIJST "7 dec (zoekbalk extra's)". Tassen/extra's: onderzoek A+B KLAAR, lijst + advies in IDEEEN
   bovenaan ("grotere tassen"), wacht op Robs keuze.

RF. 🛠️ **Regie r.107 [MOET GEFIKST] — GEBOUWD door Bouwchat 07-12, wacht op test** (Rob via Sparring 07-12, letterlijk:
   *"Op vraag twee en drie is het antwoord ja."*).
   1. `SpecBand` (ForeverMacros.lua ~933): nodes buiten X 800-11100 / Y 1900-6000 tellen niet mee; de reden ("N hidden
      talent(s) off the grid not counted, M point(s) in them") komt in `/mh macros check` en ForeverDirection. GEMETEN (DB2 TraitNode
      1.60.1.71309, scratch traitpos): 470 nodes in de 9 bomen; 467 in X 1020-10880 / Y 2120-5740; buiten het raster: Hunter
      104982 (X 102800), Hunter 105003 (Y 39300), Priest 105865 (Y 21300). AFGELEID: posX/posY van C_Traits.GetNodeInfo =
      de DB2-getallen (dat nam de band-code al aan). Zonder posY telt een node zoals vroeger. Scratch specband 5/5.
      Niet aangeraakt: `Modules/SimcExport.lua:407-412` (zelfde vorm; exporteert een gekocht verborgen talent mee naar
      Raidbots) — vraag voor Sparring.
   2. Hemorrhage (ForeverHowToPlay.lua:836 + de/fr/es/esMX/pt/ru/nl, itIT valt terug op enUS): "15%" weg → "do more damage".
      Ronde A (mh-research-a): Kaivax' Forever-post zegt 40% (was 15%); DB2 71309 (5 dec) nog 15% (SpellEffect 693309), geen
      hotfix van 7 dec gevonden → live niet bevestigd. 35 Energy (SpellPower 181408), 1 cp (SpellEffect 693308), 15 s
      (SpellDuration 8), level 30, Serrated Blades ervoor (TraitEdge 132628) GEMETEN. Ronde B (mh-research, Opus) op r. 824 +
      836: alles KLOPT (ook "elk wapen, harder met dagger": SpellEquippedItems 173555; bonus-masker 0x100100 = Garrote +
      Rupture; Preparation 10 min); "van voren" AFGELEID (geen Behind-vlag). Kaivax' post maakt niets anders onwaar. Open,
      niet gebouwd: Boot Knife krijgt volgens de post ook "volgende finisher 10 Energy minder" (r. 836 onvolledig, niet
      onwaar).
   Vervolg (Rob via Sparring 07-12, letterlijk: *"En de andere punten die je vroeg, daarbij volg ik jouw advies."*):
   - SimcExport: GEEN fix nodig. GEMETEN: `Modules\SimcExport.lua` staat alleen in `MidnightHelper.toc` (r. 136), niet in
     `MidnightHelper_Camelot.toc` (positieve controle: ForeverMacros.lua wél daar, r. 98). AFGELEID: de Forever-client laadt
     alleen de Camelot-toc, dus de export draait nooit waar verborgen talenten bestaan.
   - Boot Knife: blijft liggen tot het getal live bevestigd is (Robs keuze).
   - r. 824 "levelen alleen trager dan met Combat": KLOPT, niet veranderd (mh-research, Opus: Mobalytics 4 dec ×2, timesaver
     6 dec, Method 14 nov, games.gg 2 dec zeggen Combat voor solo; geen gids zegt het tegendeel). Alle gidsen zijn van vóór
     of rond de tuning van 4/7 dec, die Subtlety meer gaf dan Combat → over een paar weken opnieuw nakijken. Veiligere
     zin als het moet: "Most guides advise Combat for levelling alone, and Subtlety in a group or with a good dagger."
   Checks: check_drift alleen de 3 oude. TESTLIJST "7 dec (regie-fixes)", IDEEEN bovenaan.

## ▶▶▶ 6 dec (Bouwchat 06-12) — de stand

SB. 🛏️ **Slaapzak-kaartje sprong ongevraagd in beeld — GEREPAREERD door Bouwchat 06-12 (5), wacht op test** (taak van
   Sparring; Rob, letterlijk: *"Ik krijg onverwachts deze meldingen tussendoor … ineens stond hij weer in beeld."*).
   Oorzaak GEMETEN door Sparring in de account-SavedVariables: `fcqExtras = { sleepingbag = true }` gold voor het hele
   account. Nu `ExtraDB()` in `Modules/ForeverClassQuests.lua`: `ns.db.fcqExtrasChar[<player GUID via ns.ForeverCharKey,
   copy=false>][key]`; de oude `ns.db.fcqExtras` wordt weggegooid (`fcqExtrasOldDropped`), niet overgezet. Kaartje voor
   een extra (`d.extra` uit CardData) komt alleen op met `extraWake`: "Help me with this" (ForeverExtraStart) of
   QUEST_ACCEPTED/QUEST_TURNED_IN van een quest van die keten (via ns.WhenCalm; QUEST_ACCEPTED leest `arg2 or questID`
   zoals ResetRoutine). Al open = blijft volgen. Kop `FCQ_CARD_EXTRA_HEAD_FMT` (7 talen, door ons vertaald).
   `/mh classquest`: "extra switched on for this character: … (waarom)" + de kaartregel zegt waarom hij wegbleef.
   Gemeld, toen NIET veranderd: de class-quest-kaartjes zelf kwamen wél ongevraagd op (login, zone, questlog-ververs) —
   ✅ 7 dec veranderd, zie CQ hierboven. Checks: fcq_check OK, luac OK, drift 3 oude, lint.

SH. 🌩️ **Forever Shaman: Earth Shock vs Flame Shock in de class-teksten — GEBOUWD door Bouwchat 06-12 (5), wacht op test**
   (TESTLIJST "6 dec (shaman shocks)", IDEEEN bovenaan; `/reload`). Wat er nu staat (GEMETEN in de class_check-dump):
   Enhancement-rij 1 vijand = Searing Totem → Lightning Bolt → Flame Shock (Earth Shock geen stap meer, ook niet `step`);
   onder de rij via nieuw `s.order` (data.orderNotes, zoals ORDER_BEHIND) `FHOWTO_EARLY_ESHOCK_SOON_FMT` (band 2, needs de
   Flame Shock-ranks uit ForeverSpellIds) en `FHOWTO_EARLY_ESHOCK_CAST_FMT` (alle richtingen; vervangt INTERRUPT voor de
   Shaman). Weg: FHOWTO_EARLY_FSHOCK_GRP_FMT (key uit alle packs). Tooltips: SHOCKCD (nu 3x %s), FSHOCK_AOE_TIP (zonder
   getallen: Call of Flame 16038 maakt FS langer), SSTRIKE_TIP_FMT (Stormstrike 17364 + Earth Shock, clientnamen; NIET in de
   dump te zien, checker kent geen talenten). Enh-stap 4 herschreven in enUS + 7 ForeverHowToPlay-vertalingen (FS vóór ES).
   Controleronde A+B (Opus): `C:\Users\RobHu\Tools\verhuizing\shaman_shocks_controle_{A,B}_2026-12-06.md`. Feiten KLOPT
   (DB2 71309). Gebouwd uit B (vaste ja): AoE-tip zonder "hooguit 2", vanaf 25 Earth Shock direct na Stormstrike, "brandt
   al? Earth Shock". Bewust NIET: CAST-regel alleen band 2 (A; de oude interrupt-regel stond ook bij alle richtingen);
   SHOCKCD noemt Frost Shock al vóór 20 (A; was al zo). Open bijvangst (A): frFR RMAC_SH_FLAMESHOCK "Horion de flamme" →
   client "Horion de flammes" (Translations2026.lua ~23808). Level 4-9: Earth Shock staat niet in de rij (was al zo;
   Mobalytics zegt daar "on cooldown") — niet aangeraakt. Checks: class_check 0 FOUT / 60 NAKIJKEN, drift alleen de 3
   oude, lint HARD 0.
   Oorspronkelijk: Bouwchat 06-12 (4) gaf het meteen door wegens grote context. Rob via Sparring, letterlijk:
   *"ik speel nu een shaman. Het valt me op dat, als ik één vijand heb, ik Earth Shock moet doen aan het einde, en als ik
   meerdere vijanden heb, moet ik Flame Shock doen. Ik heb het gevoel dat dat niet helemaal klopt. Ik heb meer het idee
   dat Earth Shock een interrupt meer is dan iets wat je erop doet. Kan je dat eens even goed uitzoeken?"* en *"niet
   zomaar zeggen dat ik gelijk heb"*, en op het voorstel hieronder: *"ja"*.
   Onderzoek (twee onafhankelijke Opus-helpers, oordeel "deels goed"): `C:\Users\RobHu\Tools\verhuizing\shaman_shocks_A_2026-12-06.md`
   en `..._B_2026-12-06.md` — lees BEIDE. GEMETEN (DB2 71309, volgens Sparring): alleen Earth Shock onderbreekt (2 s);
   Earth/Flame/Frost delen 6 s cooldown (Category 19); mana ES r3 85, FS r2 95, Frost 115; FS 12 s DoT. Gidsen na aug
   (Mobalytics 4 dec, Method 24 nov, ForeverDB, Warcraft Tavern): 1 vijand eerst Flame Shock als hij 12+ s leeft, Earth
   Shock voor casters/onderbreken; alleen Icy Veins zegt "Earth Shock on cooldown".
   Voorstel (Robs ja):
   1. Enhancement-rij "1 vijand" (rond 18-20): Searing Totem → Lightning Bolt → Flame Shock als de vijand nog 12+ s leeft,
      anders Earth Shock.
   2. Duidelijke regel: "Caster? Houd je shock vrij en druk Earth Shock zodra hij een spell begint." — waar de speler het
      ziet (in/bij de rij, niet alleen in een tooltip).
   3. Tegenspraak weg: E = "your interrupt" + class-tekst regel 404/420 + tooltip "houd er één vrij" moeten bij de rij passen.
   4. Rij 3+ blijft (Searing → Fire Nova → Flame Shock), met de kanttekening uit het rapport (FS op hooguit 2 vijanden;
      vanaf 26 Magma Totem) als dat in de bestaande opzet past.
   5. Dekking: kijk of Elemental en zonder-richting dezelfde Earth-Shock-als-schade-fout hebben (zelfde regel).
   6. check_drift, class_check, lint HARD 0, controleronde (class-teksten releasepoort: A mh-research-a / B mh-research op
      Opus; tactisch → A ook Opus), TESTLIJST, IDEEEN met Robs woorden. Meld elke stap aan Sparring.

C. 🤫 **Geen pop-ups bij een level-up in een gevecht of dungeon — GEBOUWD door Bouwchat 06-12 (4), wacht op test** (idee
   van Samtat, Discord #suggestions; Rob via Sparring 06-12, letterlijk: *"doe maar A"*). Nieuw `Modules/Calm.lua` (beide
   toc's → spel herstarten): `ns.WhenCalm(key, fn, why)` (rustig = niet InCombatLockdown én IsInInstance-type niet
   party/raid/scenario/pvp/arena; wacht op PLAYER_REGEN_ENABLED / PLAYER_ENTERING_WORLD (+2 s) / ZONE_CHANGED_NEW_AREA;
   zelfde key = vervangen, dus één keer de nieuwste stand), `ns.IsCalm()`, `/mh calm` (Core.lua + CommandList).
   Dekking, alle 14 PLAYER_LEVEL_UP-modules GELEZEN: erdoor gaan LevelUpFireworks (`ns.FireFireworks`; de oude
   "max 60 s"-regel is weg), ForeverTrainer (OnLevel: regel + trainer-pagina), ForeverDoNow (`levelHold`: gaat niet open,
   al open blijft), ForeverClassQuests (kaartje, `ns._fcqLevelHold`), MaxLevelWelcome (Midnight "You are 90").
   Niets op het scherm (alleen data/chat/verversen van wat al open is): ForeverChars, ForeverHowToPlay (2×), ForeverMacros,
   SpellbookDump, PlayCardWindow, KeyboardLayoutPrototype, ZoneLevelGate, EventProbe. Bewust NIET: Openables (klein
   secure knopje, al verborgen in gevecht; in een dungeon blijft het, ook voor gewone buit) — gemeld aan Sparring.
   AFGELEID: housing telt als rustig (niet gemeten). Offline: scratch calmtest 12/12, fcq_check 0 fouten.
   TESTLIJST "6 dec (rust bij level-up)".

S. 🛏️ **Forever: quest-helper Cozy Sleeping Bag — GEBOUWD door Bouwchat 06-12 (4), wacht op test** (idee van Samtat,
   Discord #suggestions; Rob via Sparring 06-12, letterlijk: *"Ja slaapzak"*).
   GEBOUWD (GEMETEN in de code): ForeverClassQuests.lua `CHAINS.ALL` (blok "Cozy Sleeping Bag", 2 ketens H/A, velden
   `general`, `low`, `always`, `doneItem = 211527`, `nameItem` = clientnaam van het item); MyChains leest CHAINS.ALL;
   StepRaw "done: item in your bags"; Listed verbergt `general` (geen class-quest-pagina/Zo speel je); CardData pas na
   de eerste quest (`Started`); plek-veld `tip`/`tipMap` (muur Arathi met clientnaam Hillsbrad 1424, richel Loch Modan);
   OBJ_NAMES +9 objecten (63/63 uit het meetbestand); QUEST_TURNED_IN 79976 → `ns.FireFireworks` (nieuw in
   LevelUpFireworks.lua, zelfde schakelaar + gevecht-wacht als de level-up). Overzicht-titel "Quest chain: %s". 5 nieuwe
   teksten (enUS + nlNL + de/fr/es/pt/ru in ForeverClassQuests_<taal>.lua, door ons vertaald; it valt terug op Engels).
   UiMap 1442 Stonetalon / 1417 Arathi / 1424 Hillsbrad GEMETEN (DB2 71309). Offline: fcq_check 0 fouten (1.039.501
   runs), scratch fcqsb 16/16; lua_syntax OK; check_drift alleen de 3 oude; lint HARD 0. NIET in het spel gezien.
   TESTLIJST "6 dec (slaapzak)", IDEEEN, SITE_SEIN. Open: welk object stap 1 echt afsluit (Rob/testers melden).
   🔄 VERANDERD (Rob via Sparring: *"… 'doe dit nu', wordt het een beetje verplicht, en dat klopt niet …"* → *"Ik kies
   voor optie A"*): keten-veld `optIn` + `ExtraOn(c)` (aan = `ns.db.fcqExtras[key]` of zelf een quest genomen);
   `NowPick(withExtras)`: "Doe dit nu"/NowParts NOOIT extras, kaartje/Go/FollowStep alleen aangezette. Nieuw
   `ns.ForeverExtrasList()` + `ns.ForeverExtraStart(key)` (onderaan het bestand, na de CQW-locals). Overzicht: page
   "extras" in groep class (FillExtrasPage, rijen van WiwRow, knop 170 px). 12 nieuwe teksten (FOV_TAB_EXTRAS…,
   FCQ_EXTRA_*, FCQ_SB_BODY met clientnamen) in 7 talen (door ons vertaald). Scratch fcqsb 16/16, fcq_check 0 fouten.
   Hieronder de oude opdracht (ter info):
   Onderzoek: `C:\Users\RobHu\Tools\verhuizing\slaapzak_ronde_A_2026-12-06.md` en `..._ronde_B_2026-12-06.md` (B =
   bevestigd, met bron per cel). Keten: H 79007 / A 79008 → 79192 → 79980 → 79974 → 79975 → 79976 (beloning item
   211527); vereist level 14; alleen wereldobjecten. Onzeker: eindobject stap 1 (415107/415106 vs plank 424010/417072,
   zelfde plek) en de zone van 415106 (3 bronnen Barrens, Wowhead-tooltip Westfall) → in de diagnose melden, niet raden.
   Objectnamen per taal: KLAAR → `docs/forever/SLAAPZAK_OBJNAMEN_2026-12-06.md` (mh-research-a, 63/63 cellen GEMETEN
   in Wowhead Forever-tooltips; controle 61934 deDE klopte). Let op: plank 424010 en 417072 heten in deDE/frFR
   verschillend → per object-id, niet per naam; deDE 424007 "Geschnitzte Figure" letterlijk uit de bron; esMX wijkt af
   bij 6 objecten. Wowhead zet 415106 wéér in Westfall (37.4,50.6) — de tegenstrijdigheid met P/Q/Z (Barrens) blijft.
   Sparrings plan (Robs ja geldt hiervoor):
   1. In de ForeverClassQuests-motor, maar voor iedereen: kaartje per stap, knop = onze pijl, weg via de reisplanner.
   2. Vóór de eerste quest een tip in "Doe dit nu" vanaf level 14 (pijl naar het startobject van jouw factie); weg zodra
      je 211527 hebt of 79976 done is; laag (zoals Study, `low = true`).
   3. Klaar → vuurwerk via dezelfde deur als LevelUpFireworks.
   4. Bronnen: Zygor/Wowhead/DB2 (bron per regel); Polestar (GPL) en Questie alleen vergelijken.
   5. Geen game-ping (SendMacroPing protected) — onze pijl.
   6. Diagnose via `/mh classquest`, offline `tools/fcq_check.lua` (H en A), niet dood/geest, 7 talen (objectnamen =
      clientnaam), TESTLIJST, IDEEEN (Robs woorden + "idee van Samtat"), lint HARD 0, Sparring kort melden.
   GELEZEN door (3) in ForeverClassQuests.lua (alleen Forever-toc, `if not ns.IS_FOREVER`): `CHAINS[CLASS]` = lijst
   ketens `{ key, nameKey, level, faction, races, low, spell, doneAfter, quests = { { q, alt, from, to, objs } } }`;
   plekken `{ npc = "Naam", obj = <objectid>, m, x, y }` — een object-plek gebruikt `OBJ_NAMES[obj]` (r. ~2557, per
   locale) via `NpcName` (r. 2563; zonder `npc` geeft hij "?"!). `MyChains()` (r. 2597) leest alleen
   `CHAINS[classToken]` → daar een tweede bron bij (bv. `CHAINS.ALL`) voor class-loze ketens. `Ready` (r. 2653: level +
   needs), `Current` (r. 2702: laatste done/in-log beslist), `StepRaw` (r. 2985: spell known / doneAfter / get / do /
   turn), `NowPick` (r. 3377: pass 4 = `low`). Zonder `spell` is het een item-keten: `NowSkip` verbergt die na
   level+10 (`ITEM_CHAIN_SPAN`) tenzij `always = true` — voor de slaapzak `always` overwegen, en "klaar" = item 211527
   in bezit (eigen veld, bv. `doneItem`). Vuurwerk: zoek de deur in LevelUpFireworks.lua.

R2. 🚀 **RELEASE 5.18.2** (Rob via Sparring 06-12, letterlijk: *"Testronje voor Midnight Forever is goed gegaan. Je hebt
   een go voor 5.18.2."*). Alles van v5.18.1 t/m 1b7545b + de release-commit: V (Midnight-vliegklok), D2 (dood/geest),
   M (post-envelop + 38 dorpsbussen), K (Kor Gem/Verigan doneAfter, bedankt Samtat). In-game CHANGELOG_5182_1-4;
   RELEASE_NOTES = docs/CURSEFORGE_5.18.2.md. Gather-seed 116 plekken. Herstart in beide spellen. Tag v5.18.2 op
   355bb46, run 47683319376 groen; staat op CurseForge (GEMETEN, CF-API): 10092509 (Midnight) + 10092534 (Forever),
   status 4.

K. 🐞 **Discord (Samtat): Kor Gem bleef hangen — GEREPAREERD** (Rob: *"Kijk maar eventjes."*; Discord-fouten mogen
   gerepareerd worden). ForeverClassQuests.lua: nieuw veld `doneAfter` op een zijketen = klaar zodra die quest van de
   hoofdketen af is (StepRaw, reden in /mh classquest). wolfsbanegem doneAfter 95036; veriganore + verigangem doneAfter
   1654 (zelfde patroon, Alliance). Dekking: de andere ketens met chain-`needs` (whirlwind, bhossca, holylight, mage
   items, tempest, training, firstweapon, notes) zijn geen "haal iets voor de hoofdquest"-zijketens. Offline scratch
   fcqgem 5/5. AFGELEID (niet gemeten in QuestV2): 95036/1654 vragen de gems/het erts (onze eigen objectieven) → de
   zij-quest is daarna niet meer nodig. Het × bestaat WEL (GEMETEN door Sparring: ForeverClassQuests.lua ~4053-4058,
   `cqwClosedFor = f.stepId`), maar een gewone variabele, dus na /reload of inloggen komt de kaart terug (AFGELEID).
   Samtat kan tot de update op × klikken (helpt tot de volgende /reload). ✅ 7 dec meegekomen met CQ: × (en Escape) wordt
   nu per character in ns.db onthouden (fcqCardSeenChar), ook na /reload — wacht op test.
M. ✉️ **Forever-post: envelopje GEBOUWD + getest; dorpsbussen GEBOUWD** — 37 rijen + Booty Bay live (ForeverCitySpots.lua,
   blok "Village mailboxes", uit ronde B hoofdstuk 8; 37 GEMETEN met grep). Niet erin: de 24 met één bron (Hyjal 2482,
   Zephras 2521, Riverglades 2548, Alterac 1416, Felwood alleen H, …). Ronde B: Hyjal-id 198 was FOUT (2482); Lakeshire
   21.3,46.5 (Zygor in het Classic-kader). TESTLIJST "6 dec (post)" punt dorpsbussen. Oude kop hieronder:
   **Forever-post: envelopje GEBOUWD, dorpsbussen OPEN** (Rob via Sparring 06-12, letterlijk: *"Kunnen wij in (doe ik
   nu in het fancy onderin links naast de gear) een envelopje krijgen? En als ik die aanklik, de link naar de
   dichtstbijzijnde brievenbus"*; *"ik kies ook B, ook dorpen"*). Code: ForeverVendors.lua (ForeverMailWaiting/Nearest/
   GoNearest/Slash), ForeverDoNow.lua (MailText links naast DurText; events UPDATE_PENDING_MAIL/MAIL_INBOX_UPDATE/
   MAIL_CLOSED). TESTLIJST "6 dec (post)". OPEN voor de opvolger: (1) ronde B (`DORPSBUSSEN_RONDE_B_2026-12-06.md`,
   mh-research) afwachten/lezen, dan de 2+-bronnen-rijen in ForeverCitySpots.lua (kind "mail", bron per regel, zelfde
   vorm als de stadsrijen; ONE SOURCE als commentaar); (2) Sparring melden hoeveel. Ronde A: 38 live / 21 één bron;
   Lakeshire twijfel (Zygor x 26.4 tegen wowfdb/Wowhead 21.3-21.6). HasNewMail GEMETEN in Forever (Rob: `true`);
   envelop + tooltip + klik = pijl getest door Rob (*"Dus dat stukje werkt."*), en weg na ophalen ook (*"het
   envelopje is inderdaad verdwenen"*). Open: alleen de dorpsbussen.
V. ✈️ **Vliegklok ook voor Midnight — GEBOUWD, wacht op test** (Bouwchat 06-12 (3); Rob, letterlijk: *"Kunnen we dit
   ook in de Midnight Helper zelf voor Midnight bouwen, of zit dat er nu al in?"* en *"Ja."*). Nieuw
   `Modules/FlightTrips.lua` (beide toc's): reis in de lucht + leren, ONGEWIJZIGD verhuisd uit ForeverTravel.lua;
   elk spel geeft een deur via `ns.FlightTripSetup(cfg)`. Forever-deur in ForeverTravel.lua (zelfde db-sleutels
   foreverFlight*, zelfde landingscheck bij de meester). Nieuw `Modules/FlightTripsMidnight.lua` (alleen retail-toc):
   van/naar uit de vliegkaart-pins (slotIndexToPin[slot].taxiNodeData.nodeID; state 0 = waar je staat — GEMETEN in
   Robs SavedVariables taxiSeen, bv. Shadebasin Watch 3129 state 0), terugval GetAllTaxiNodes.slotIndex (NIET gemeten)
   en de stand bij het openen. GEEN schatting (snelheid niet gemeten): eerste vlucht telt op, tooltip pas na één vlucht.
   Landing in Midnight niet te controleren → telt tenzij vroeg landen (nieuwe TaxiRequestEarlyLanding-hook, ook
   Forever), laadscherm of < 70%. db: flightTimes/flightCounts/flightNow. ForeverFlightTimer.lua nu in beide toc's
   (guard weg, API ns.FlightTrip*, PinSlot-terugval, dood/geest = paneel weg, `/mh flighttimer` noemt het spel en de
   deur). Schakelaar Midnight: SettingsDefs.lua kopje Route-pijl (FFLY_SW + nieuw FFLY_SW_DESC_MN, 6 talen; it valt
   terug zoals de andere FFLY_*). Offline 24/24 (scratch flytest2: Midnight leren/70%/vroeg/laadscherm/gemiddelde/
   /reload, Forever-schatting 110,1 s via de kern), luac schoon, lint HARD 0 ([34]: 7 oude volgordemeldingen, geen
   nieuwe), drift 3 oude. NIET in het spel gezien. HERSTART beide spellen. TESTLIJST "6 dec (vluchten Midnight)".
   Open: laadscherm-routes in Midnight leren nooit (zelfde regel als Forever) — alleen aanpassen als Rob het ziet.
D2. 💀 **Fout-reparatie: geen "doe iets"-meldingen als je dood/geest bent** (Rob via Sparring 06-12, letterlijk: *"Kunnen
   we deze meldingen weghalen totdat ik weer tot leven ben, zodat ze niet hinderlijk in het scherm staan?"*). NIET in
   5.18.1. `ns.PlayerDeadOrGhost` (MissingBuff.lua, UnitIsDeadOrGhost + secret-check). Toegepast: MissingBuff (buff-,
   wapen- en pet-melding, beide spellen; ook Forever via GetForeverMissingBuffs), Openables ("open"-knop), ForeverDoNow
   (Decision), ActionPrompt (interrupt/dispel, Midnight), DelveItemsPopup (alleen auto-show; verbergt bij doodgaan).
   Events PLAYER_DEAD/ALIVE/UNGHOST (pcall). Diagnoses: /mh buffs, /mh open, /mh donow check, Midnight-buffcheck.
   Bewust NIET: PotionButton en ForeverBlessTip (verborgen toetsknoppen, geen melding), ForeverDisenchant (tas-icoon/
   tooltip), ReadyBoards (alleen bij een ready check / op afroep), PickupUpgrade (je kunt als geest niet looten),
   ForeverRares (informatie over de wereld), het "Je bent dood"-venster en de reisroute (die heb je als geest juist nodig).
   TESTLIJST "6 dec (dood)". luac schoon; NIET in het spel gezien.
R. 🚀 **RELEASE 5.18.1** (Rob via Sparring 06-12, letterlijk: *"go voor 5.18.1"*). Alles van v5.18.0 t/m dd4da20 + de
   release-commit: vluchten (F), gebied-tip (A), gear-tip (B/C), secret-tooltip-fix (E), How you play-tooltips en
   rare-knop/Hearthstone (5 dec). In-game CHANGELOG_5181_1-5; RELEASE_NOTES = docs/CURSEFORGE_5.18.1.md (byte-gelijk,
   GEMETEN). class_check 0 FOUT, gather-seed 115 plekken. Forever herstart, Midnight /reload. Tag v5.18.1 op 8dec061,
   run 47643332993 groen; staat op CurseForge (GEMETEN, CF-API): 10082742 (Midnight) + 10082771 (Forever), status 4.
F. ✈️ **Forever-vluchten GEBOUWD** (Bouwchat 06-12 (2); Rob via Sparring 06-12, letterlijk: *"1, 2 ,3 ja , 4 nee"*).
  Nieuw `Modules/ForeverFlightTimer.lua` (alleen Forever-toc → HERSTART): aftelpaneel tijdens een vlucht, vliegtijd in
  de vliegpunt-tooltip, `/mh flighttimer [test|stop]`, schakelaar FFLY_SW (Quiet helpers). ForeverTravel.lua:
  `ns.ForeverFlightSlotTime`, reis bewaard per char (`foreverFlightNow`, /reload in de lucht), netter leren (laadscherm
  en < 70% tellen niet, gewogen gemiddelde max. 5, `foreverFlightCounts`). Welke vliegkaart Forever heeft (TaxiFrame of
  FlightMap): NIET gemeten, beide gehaakt; Robs `/mh flighttimer` zegt het. 9 teksten FFLY_* (de/fr/es/pt/ru van ons;
  it valt terug). Offline 8/8 (scratch flytest), lint HARD 0. NIET in het spel gezien. TESTLIJST "6 dec (vluchten)".
  FlightGames-dubbeling: Rob via Sparring 06-12, letterlijk: *"ik kies voor a maar ik wil wel een optie voor mezelf om
  hem te testen"* → GEBOUWD: MH-klok en -tooltipregel zwijgen als FlightGames geladen is (reden in `/mh flighttimer`);
  `/mh flighttimer force on|off` (`ns.db.foreverFlightTimerForce`, standaard uit) laat MH toch tonen.
G. 🤖 **Discord-bot #bug-reports** (buiten de repo): `C:\Users\RobHu\Tools\discord_bugs\` (`bug_reader.py`, `nieuw.md`,
  `bijlagen\`, Taakplanner "MH Discord bug-reader" elk uur). Geheugen-item `discord-bug-reports-bot`. Token nooit lezen.

E. 🐞 **Discord-fout gerepareerd: secret spell-id in tooltip** (Rob via Sparring 06-12, letterlijk: *"de Discord-fout, ja,
   die mag natuurlijk gerepareerd worden en alle zestien tooltplekken nalopen."*). Speler: "ForeverProfGuide.lua:148:
   attempt to compare field 'id' (a secret number value …)" via Blizzard_DamageMeter (Forever heeft de damage meter; in
   een gevecht is de spell-id geheim). Gerepareerd: ForeverProfGuide (eerst type + issecretvalue, dan == 1302508),
   ForeverToolGuard (TOOLS[id] zonder check), LootUpgrade (data.hyperlink + GetDisplayedItem in pcall), DelveBossShowcase
   (poiId alleen als leesbaar getal). Nagelopen en in orde (GEMETEN, gelezen): AltProfTip, CraftShoppingList, ForeverBagFull,
   ForeverBlessTip (Clean), ForeverCrates, ForeverDisenchant (geen data-veld), ForeverGatherSpots, ForeverItemTips,
   ForeverQuestHint (link-check; CannotUse in pcall), ForeverSkillup, ForeverWrits, ReagentUse; Achievements.lua:2216 is
   geen tooltip (eigen popup-data). Nieuwe lint-regel **[35]** (HARD): een PostCall die een data-veld leest zonder
   secret-check; 17 plekken beoordeeld, 0 fout, controle OK. NIET in het spel nagespeeld (secret value kun je niet
   nabouwen). Geen release: Sparring stelt 5.18.1 voor, Robs go apart. TESTLIJST "6 dec (secret-tooltip)".
A. 🔨 **Gebied-tip GEBOUWD** (Rob via Sparring 06-12, letterlijk: *"alles ja, paladin is best belangrijk en word het
   meest voor tanken gebruikt,,"*; idee 1 NEE: *"we zijn geen levelingsguide …"*). Nieuw: `tools/forever_zonelevels.py`
   → `Modules/ForeverZoneLevelData.lua` (41 gebieden), `Modules/ForeverZoneTip.lua` (tip + knop "Next zone" + `/mh
   zonetip [test <level>]`), beide alleen in de Forever-toc (HERSTART). Haak in ForeverDoNow.lua (Collect, ACTS.zonetip,
   f.btnZone). 4 teksten FZONE_* (de/fr/es/pt/ru/nl van ons; it valt terug). `/mh queststeps` weer weg (ForeverQuestieDB,
   Core, CommandList); meetuitkomst staat in IDEEEN. Offline 13 gevallen goed (scratch zttest). TESTLIJST "6 dec
   (gebied-tip)". Details en regels: IDEEEN bovenaan.
B. 🔨 **Hunter zonder richting / BM / MM: stamTie aan** (zelfde ja). ForeverMainStats.lua HUNTER. "Doe dit nu" krijgt
   daardoor de bestaande Stamina-gelijkspel-zin (class-tekst → releasepoort: controleronde nodig vóór release).
C. 🔨 **Shaman gear-tip, optie A** (Rob via Sparring 06-12: *"optie a , trek aan"*): rekenwerk GEBOUWD in
   ForeverQuestHint.lua (`curMinor`, Score, MainOnly, Sidegrade zonder dubbel tellen, Explain toont Agility/Stamina,
   nieuwe reden FQH_WHY_MINOR_FMT in 6 talen). GEWICHTEN GEBOUWD uit ronde B (`docs/forever/SHAMAN_STATWAARDE_RONDE_B_
   2026-12-06.md`, AFGELEID): `minor = { AGILITY = 0.2, STAMINA = 0.3, ARMOR = 0.02 }` op SHAMAN + BY_TREE.SHAMAN[2] en
   (zelfde ja, "dezelfde regel") PALADIN + BY_TREE.PALADIN[3] (Paladin-gewichten niet apart onderzocht). Offline (scratch
   qhtest): Robs riem = upgrade (+0,18, B noemt het een twijfelgeval), +3 Str wint van +3 Sta +10 armor, +2 Str wint van
   +4 Agi, Warrior ongewijzigd. TESTLIJST "6 dec (gear-tip)". Controleronde (releasepoort) nog te doen, samen met Prot.
   Prot Paladin GEBOUWD (ronde A + B: `PROT_PALADIN_STATS_RONDE_A/B_2026-12-06.md`): BY_TREE.PALADIN[2] `minor = { ARMOR =
   0.025, INTELLECT = 0.15, STRENGTH = 0.1, AGILITY = 0.1 }`, spellW blijft 0,5 (B: 0,4 ook te verdedigen als spell-items
   te vaak winnen). Defense/Block leest MH niet (sleutelnamen niet gemeten; eerst een /dump van schild 9607). Explain: als
   alleen armor verschilt blijft de reden "more armor". Bijvangst gerepareerd: spell-damage-verlies -10 stond als -11
   (afronden). Offline qhtest 11/11. Controleronde op de delta van vandaag: zie D.
D. 🔎 **Controleronde (releasepoort) op de delta van 6 dec** (Hunter-zin, gear-tip Shaman/Paladin/Prot, reden-teksten,
   gebied-tip-teksten): ronde A (mh-research-a) → ronde B (mh-research) → `docs/forever/CONTROLERONDE_A/B_2026-12-06.md`.
   Ronde A KLAAR: 0 FOUT, 7 twijfel. Meteen gerepareerd (vaste ja controleronde): F10 deDE "für einen %s" → "für die
   Klasse %s" in FQH_WHY_MAIN_FMT, FQH_WHY_MINOR_FMT en (zelfde soort) FHOWTO_NOT_WRITTEN_FMT ("Für den %s");
   F5 Paladin + Ret stamTie=false (Stamina zit al in minor; de gelijkspel-zin in "Doe dit nu" valt voor hen weg);
   F14 zonetabel: ook NA de uitschieters minstens 3 sub-gebieden → Deadwind Pass eruit (40 gebieden). Alleen
   genoteerd: F4 (Ret-gewichten = Shaman-kopie), F11 (de "Gebiet" vs client "Zone"), F12 (itIT valt terug op Engels).
   Ronde B KLAAR (`CONTROLERONDE_B_2026-12-06.md`): 3 FOUT, 7 twijfel. Gerepareerd: G1 "no stat difference" terwijl
   een hoofdstat afging (Explain kijkt nu ook naar de hoofdstats); G2 rekenruis (1e-16) maakte een exacte gelijkstand
   "beter" (Score rondt af op 6 decimalen); G3 armor telde dubbel als tiebreak bij minor.ARMOR (IsBetter slaat die nu
   over); G7 gebied-tip zweeg/ sprong op 58-59 (volgend gebied: hoogste ≥ level+1, was +2). Offline qhtest 14/14,
   zttest goed. Genoteerd, NIET gedaan: G4 Hunter met alleen meer Stamina ziet "main stats" (oud patroon, alle
   stamTie-classes); G5 "the extra stats outweigh it" ook zonder iets te compenseren (onduidelijk, niet onwaar); G6
   Paladin/Ret-gewichten niet apart onderzocht; G8 vanaf Zephras Isle springt de tip per level tussen continenten;
   G9 FZONE in fr/es/ru letterlijk; G10 dubbele haakjes "(main stats for a Hunter (Beast Mastery))" (sinds 26 nov).
   ➡️ Controleronde op de delta van 6 dec is hiermee AF (A + B, bevestigde fouten gerepareerd).

0. 📏 **NEXT_SESSION gesplitst** (vaste regel; Sparring 06-12 akkoord): bij "1 dec middag (… WACHTRIJ …)", 18 secties /
   462 regels naar het archief (proefrun eerst, `--resplit`). Geen verwijzing vanuit de nieuwere secties (GEMETEN, grep).
1. 🔬 **Forever "volgende quest-stap" + "volgend questgebied": STAP 0** (Rob via Sparring 06-12, letterlijk: *"werk een
   plan uit voor eeen en twee"*, en op 1A/2A/3B: *"jouw advies 🙂 en ik gebruik nu zelf polestar voor forever :)"*).
   NIET bouwen vóór de meting en Robs nieuwe ja. IDEEEN bovenaan.
   - Idee 1 GEBOUWD: `/mh queststeps` (onderaan ForeverQuestieDB.lua, Core.lua-route, CommandList unlisted) →
     `ns.db.questStepsProbe` (laatste 5 runs). Per quest: GetInfo, GetNextWaypoint(+Text), ReadyForTurnIn, IsComplete,
     GetQuestObjectives, GetQuestWatchType, IsOnMap, GetQuestDifficultyLevel; GetQuestsOnMap(je kaart);
     GetSuperTrackedQuestID; UnitQuestTrivialLevelRange; C_Map.GetMapLevels voor je kaart + 7 vaste ids + alle zones
     onder de continenten van 947. "missing"/"error: …"/"nil" apart. lua_syntax OK, lint HARD 0, offline stubtest goed
     (scratch qstest). NIET in het spel gezien. Na Robs test: SavedVariables `_forever_/WTF/Account/…/SavedVariables/
     MidnightHelper.lua`, sleutel questStepsProbe, lezen en Sparring melden. TESTLIJST "6 dec".
   - Idee 2 onderzoek: ronde A (mh-research-a) KLAAR → `docs/forever/ZONE_LEVELS_RONDE_A_2026-12-06.md` (build 71309):
     GEEN zone-bereik in de Forever-DB2 (LFGDungeons TypeID 4 → CT 5146 = nullen; UiMap.ContentTuningID overal 0), dus
     `C_Map.GetMapLevels` geeft op Forever waarschijnlijk 0 (AFGELEID; de meting hierboven beslist). WEL
     AreaTable.ExplorationLevel per sub-gebied (707 rijen) → bereik per zone AFGELEID (bv. Durotar 5-10, Barrens 10-25,
     Riverglades 36-44, Zephras Isle 3-12). Mount Hyjal en Shen'dralas: geen data.
     Ronde B (mh-research, Opus) KLAAR → `ZONE_LEVELS_RONDE_B_2026-12-06.md`: 1, 3 en 5 BEVESTIGD (GEMETEN); 2 bevestigd
     met kanttekeningen. Correcties: startzones beginnen op 1 (valleien hebben ExplorationLevel 0; mobs 1-2 in Elwynn/
     Durotar, Wowhead Forever); A haalt uitschieters niet overal gelijk weg (Duskwood 799, STV Jaguero Isle) → bij de
     bouw één regel kiezen. Factie = AreaTable.FactionGroupMask op de ZONE-rij (2 Alliance, 4 Horde, 0 beide). Nieuw:
     CT 6147-6156 zijn levelbanden (13-18 … 46-55) maar geen client-tabel wijst ernaar (AFGELEID: server). Niet gemeten:
     quest-levels zelf, GetMapLevels in de client. Eindrapport aan Sparring gemeld 6 dec.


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
