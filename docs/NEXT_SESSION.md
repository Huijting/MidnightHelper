# Midnight Helper — waar we staan

## ▶▶▶ 20 dec (Bouwchat 20-12) — de stand
- Robs testuitslag Midnight (via Sparring 20-12): Midnight en Forever starten zonder fouten; zoekbalk `winterveil` en
  `greench` vinden de Codex-kaart; kaart begint met "What is it.". Klacht: `/mh winterveil` opende het Codex bovenaan
  (Weekly reset/Great Vault), hij moest zelf scrollen.
- ✅ GEBOUWD (Sparring 20-12, vaste ja voor bevestigd ongemak): Core.lua `/mh winterveil` (retail-tak) roept na
  `OpenMidnightCodex("weekly")` nu `ns.MH_ScrollCodexToArticle("winter_veil_2026")` aan, dezelfde landing als een klik
  in de zoekbalk (NavSearch.lua r.397). De zoekbalk-landing zelf niet aangeraakt (code gelezen: werkt via
  pendingArticleId; Rob klaagde er niet over). GETEST: Rob via Sparring 20-12 *"midnight versie goed gekeurd :)"*.
- ✅ TESTLIJST Midnight afgevinkt (Rob 20 dec): 20 dec punt 1; 18 dec Codex-kaart punt 1 + 2; 19 dec Midnight-zoekbalk
  en "What is it.". OPEN: 18 dec punt 3 (tekst tegen het spel) en 4 (na 9 jan), 20 dec punt 2.
- ✅ TESTLIJST Forever afgevinkt (Rob 20 dec, *"forever 1 goed"* + screenshot Boss guide): 19 dec Camping punt 1;
  dungeongids Whitemane + Herod/Ravager. Rest open. Rob vindt de Boss guide-layout onoverzichtelijk: Sparring overlegt
  eerst met hem, NIETS bouwen tot er een opdracht is.
- ✅ GEBOUWD: Boss guide nieuwe opmaak (Rob via Sparring 20-12, letterlijk *"toch wil ik een betere layout in deze
  release voor de boss guide"*; Sparring gaf 6 punten). ForeverDungeonGuide.lua: `ForeverDungeonGuideText` geeft nu
  blokken met een `kind` (text/wing/boss/line/warn/tip/note/loothead/loot/section/foot); `Fill` tekent per soort
  (BLOCK_STYLE: inspringing, ruimte, lettertype, bolletje, lijn onder een wing, goud streepje bij een tip). Buit staat
  onder de baas die hem laat vallen (regel 2 = de stats tussen de haakjes van de rol-tekst, kleiner en grijs; in alle 7
  talen 109 van 113 rol-teksten met haakjes, GEMETEN). Waarschuwing = de ENGELSE tekst van de sleutel begint met
  "Do not/Don't/Never" (GEMETEN: 1 van 681 regels, FDG_SM_11_D3). Beide kolommen nu S.Card + S.Scroll (slanke balk; de
  grijze vierkantjes waren de knoppen van UIPanelScrollFrameTemplate, AFGELEID), plus een vervaging bovenaan.
  Gekozen dungeon: S.SetMarked (goud vlak) i.p.v. een uitgeschakelde knop. Geen teksten veranderd. NIET gedaan: een
  knop per wing (koppen met lijn zijn rustiger; meld het als Rob knoppen wil). Test: offline met nep-API (scratch
  guide_test.lua): 28 pagina's, venster voor alle 28 gevuld, 0 fouten; luac OK. Echte opmaak NIET gezien: wacht op
  Robs test (TESTLIJST "20 dec (Boss guide …)").
- ✅ Release 5.21.0 KLAARGEZET, NIET GETAGD (Sparring 20-12, Robs *"ben met je eens dat we klaar zijn voor de release
  maar toch wil ik een betere layout in deze release voor de boss guide"* = ja voor klaarzetten, GEEN tag-go): beide
  toc's 5.21.0, Changelog.lua + CHANGELOG_5210_1-6 (enUS), RELEASE_NOTES.md = docs/CURSEFORGE_5.21.0.md (cmp: gelijk),
  CHANGELOG.md, SITE_SEIN. NOG TE DOEN na Robs letterlijke go, vóór de tag: Rob `/reload` in Forever, dan
  `run build_gather_seed` (proefrun) + `--write`; dan `git tag -a v5.21.0 -m "…"` + push. Forever moet herstarten
  (nieuw bestand ForeverWinterVeil.lua); Midnight: /reload.
- ✅ RELEASE 5.21.0 (Rob via Sparring 20-12, letterlijk *"voor nu GO voor 5.21.0"*). Rob zag de nieuwe bazengids na een
  /reload: *"Dit ziet er veel beter uit, maar kan beter 🙂 maar dat doen we na de release"*. Gather-seed opnieuw: 157
  plekken op 9 kaarten. Tag v5.21.0 op de release-commit. SITE_SEIN = "getagd"; op "staat op CurseForge" zetten zodra
  de CF-API het bestand toont. NA de release (IDEEEN, niets gebouwd): bazengids kan beter (Rob kiest hoe); tips per rol
  tank/dps/healer (Rob: *"we kunnen natuurlijk ook de tank dps en healer tips toevoegen"*).
- ✅ 5.21.0 STAAT OP CURSEFORGE (Robs screenshot via Sparring: beide bestanden "Approved"; run 50597447666 groen;
  GitHub-release met beide zips GEMETEN). SITE_SEIN bijgewerkt; site-chat is door Sparring geseind.
- ✅ GEBOUWD voor 5.21.1: KERSTTHEMA (Rob via Sparring 20-12: *"a en b"*, *"graag ook voor de midnight versie :)"*,
  *"en de kerst sfeer is goed"*). NIEUW `Modules/WinterTheme.lua` (beide toc's, na LevelUpFireworks) + `Media/Winter/*.tga`
  (7 bestanden, gekopieerd uit de kluis E:\ComfyMCP\mh_kerst\00_KLUIS_goedgekeurd via scratch kerst_tga.py; TGA met
  oorsprong linksboven zoals Addon_Icon.tga, teruggelezen = de PNG, GEMETEN).
  A winterjasje 15 dec-2 jan (pc-datum, zoals de Codex-kaart): muts-logo (ns.MHLogoPath; UI.lua titel, Broker
  minimap), hulst + lint ACHTER het hoofdvenster (ns.WinterDecorate in UI.lua en ForeverOverview.lua: alleen het deel
  buiten de rand zichtbaar), sneeuw 5 px onder de knoptekst (ns.WinterSnowButton: Midnight ns.tabButtons, Forever
  S.Button). B aftellen: 31 dec vanaf 22:00 PC-klok (bewust niet de realmklok), klokje MidnightHelperNewYearClock
  (schaalbaar, sleepbaar, rechtsklik = vannacht weg); 0:00 → ns.PlayFireworksShow(3) (nieuw in LevelUpFireworks.lua,
  los van de level-up-schakelaar) via ns.WhenCalm, maar alleen tot 0:15. Schakelaars WINTER_SW / NEWYEAR_SW in
  Settings + Quiet helpers (standaard aan). `/mh xmas` (diagnose) + `/mh xmas test` (doet alsof het 23:59:50 is, zelfde
  code). 7 teksten in 7 talen + esMX (door ons; dungeon/delve/raid-woorden uit REZLUST_CLOSE_TIP). Test: scratch
  winter_test.lua met nep-klok, 16/16 OK; luac OK; lint 0 HARD. HERSTART nodig. Wacht op Robs test (TESTLIJST
  "20 dec (kerst: …)"). Niet gedaan: QuickBar-icoon blijft het gewone logo; versienummer 5.21.1 nog niet gezet.
- 🔧 Kerstthema RONDE 2 (Robs test in Forever, via Sparring: *"volgens mij mis ik dingen, zoals de kerst hulst en mutje
  op de icoon"*; sneeuw over de letters op lage knoppen; /mh xmas en de test werkten). Oorzaak hulst (AFGELEID uit de
  code): de deco hing aan het OnShow-hook van het venster, en ForeverOverview zet daarna zijn eigen OnShow (SetScript wist
  een eerder HookScript). Nu: deco = KIND van het venster (toont/verbergt vanzelf), BOVENOP (level +60, muis erdoor),
  hoeken 56 px waarvan 22 px buiten de rand (~13x6 px hulst binnen; titel x22 en X-knop vrij), lint 6 px óp de randlijn.
  Muts: het hele muts-logo had een ~11% kleiner schild en de muts in een hoek die het ronde minimapknopje wegsnijdt. Nu het
  GEWONE logo + een losse muts (Media/Winter/hat_64.tga, op kleur uitgeknipt uit kluis kerstlogo_vol_1024, scratch
  hat_cut.py) schuin over de rand: minimapknop (LibDBIcon GetMinimapButton, ook als die na de login komt), Midnight-titel,
  QuickBar-MH-knop (nieuw: ns.WinterHatOnButton). logo_hat_128/256.tga weggehaald (Rob via Sparring, letterlijk
  *"ja op jouw advies"*; ze staan nog in de git-geschiedenis en in de ComfyUI-kluis).
- 🔧 Kerstthema RONDE 3 (Rob via Sparring: *"ik vind de muts mooi maar staat net te ver af, verder hoort de hulst in de
  schermen, toch ? en de wat is nieuw heeft niets"*). (1) Muts aan LibDBIcon's button.icon (17-18 px midden in de 31 px
  knop, GEMETEN in Libs/LibDBIcon-1.0.lua r.608-614) i.p.v. de knophoek. (2) Hulst in ELK MH-venster: DialogPopup.lua
  AttachScaling (de deur van alle benoemde MH-vensters) roept ns.WinterDecorate; kleine vensters (<260x160) en het
  nieuwjaarsklokje niet. Hoeken 84 px, 30 px buiten de rand; deco op het frame-level van het venster zelf, dus knoppen
  (ook de X) en kaarten liggen erboven. (3) Lint → effen lijn 2 px (goud/koper), Sparrings advies (Rob reageerde niet
  apart: terugdraaien als hij het niet wil). ribbon_*.tga zijn nu ongebruikt (laten staan: weghalen = Robs ja).
  (4) Changelog 5.21.1 + CHANGELOG_5211_1/_2 (Engels). /mh xmas telt vensters (drawn / too small / closed / off).
  Test nep-klok 20/20 OK. `/reload` genoeg. Versie nog 5.21.0 in de toc; geen tag.
- ✅ RELEASE 5.21.1 KLAARGEZET (Rob via Sparring 20-12, letterlijk *"Nee, is goed zo. Doe maar een go."* na ronde 3 in
  Forever): toc's 5.21.1, Changelog 5.21.1 (CHANGELOG_5211_1/_2), RELEASE_NOTES = docs/CURSEFORGE_5.21.1.md (cmp gelijk),
  CHANGELOG.md, SITE_SEIN, gather-seed 158 plekken op 9 kaarten. Notes eerst naar Sparring ter nalezing; tag v5.21.1 pas
  na Sparrings seintje. Midnight-kant van ronde 3 heeft Rob NIET gezien (alleen Forever).
- ✅ TAG v5.21.1 op 4733211 (Sparring: notes nagelezen, "TAG"; grond Robs go hierboven). Release-actie run 50610508373
  groen, GitHub-release met beide zips (GEMETEN). ✅ STAAT OP CURSEFORGE (CF-API ~10:28 UTC: beide zips, GEMETEN);
  SITE_SEIN bijgewerkt, Sparring seint de site-chat.
- ✅ GEBOUWD: Boss guide v2 deel b/c) rol-tips, PROEF Scarlet Monastery. Ronde A tips-xhigh
  (docs/forever/ROLTIPS_SM_A_2026-12-20.md: 30 tips, 27 met 2+ bronnen) + controleronde B mh-research
  (ROLTIPS_SM_B_2026-12-20.md: 16 BEVESTIGD, 9 ZWAKKER, 1 FOUT Fairbanks-schild = DispelType None, 4 ONZEKER; 29/29
  spell-ids GEMETEN in Forever DB2 71542). In de data alleen B's "safe" lijst (25 regels), als roles = { tank/dps/healer
  = { key, spell-id of {npc=}, … } } in ForeverDungeonGuideData.lua; namen komen uit de client (C_Spell.GetSpellName,
  boss names), dus geen spellnaam-meting per taal nodig. Rol: groepsrol, anders ns.ForeverIsTank / IsForeverHealerBand
  (ns.ForeverGuideMyRole). Labels = client-globals TANK/HEALER/DAMAGER. Blokken rolemine (jouw rol, goud streepje),
  rolemore (klikbaar, f.rolesOpen), roleother. FDG_ROLE_OTHERS + FDG_SM_*_RT/RD/RH: enUS + nlNL door mij; de/fr/es/pt/ru
  (+esMX) door mh-writer. Weggelaten (B): Herod Enrage-%, Divine Shield-duur, Deep Sleep breekt op schade?, Doan
  Polymorph onderbreekbaar?. Test: guide_test.lua (Whitemane-kaart, klik op andere rollen) OK.
- ✅ GEBOUWD: Boss guide v2 deel a) (Rob via Sparring: *"en de boss window volg ik je advies"*). ForeverDungeonGuide.lua:
  blokken dragen nu `part` (wing) en `owner` (baas); Fill maakt een tabrij (S.Button) per wing tussen kop en kaart (kaart
  schuift 28 px omlaag), toont alleen de actieve wing (blokken zonder wing op elke tab), laat wing-koppen weg, en
  klapt kaartjes: open = target/zoekhit (boss of item), anders de eerste baas van de tab; klik op de naamrij (nu een
  Button met highlight) wisselt, die keuze wint (f.openSet, per sessie). Nieuwe target in een andere wing zet de tab één
  keer om (f.autoTabKey). Kaartachtergrond per baas (vlak + goud streepje). Portret in het kaartje NIET: Forever DB2
  Creature heeft 190 rijen zonder deze bazen (GEMETEN, geen display-id) en een PlayerModel in een ScrollFrame knipt niet
  af (AFGELEID); muis-over-3D blijft. Test (scratch guide_test.lua): 28 pagina's + vensters 0 fouten; SM tabs/kaartjes/
  klik gecontroleerd. b/c) rol-tips: tips-xhigh ronde A voor SM loopt (→ docs/forever/ROLTIPS_SM_A_2026-12-20.md),
  daarna controleronde B, dan pas tekst + rol uit talenten.
- ✅ GEBOUWD: schakelaar "Damage numbers over enemies" (Rob via Sparring: *"kunnen we dat als een knop in de settings
  zetten"*). CameraZoom.lua: ns.IsDamageNumbersOn / ns.SetDamageNumbers over 5 floatingCombatText…_v2-CVars; alleen
  namen die de client kent (C_CVar.GetCVarInfo), de stand = CombatDamage_v2 live gelezen, in gevecht wachten op
  PLAYER_REGEN_ENABLED. Settings (Midnight, Toggle zonder rec = niet in "Recommended") + Quiet helpers (Forever, +
  zoekwoorden). `/mh camera` toont nu ook elke naam met zijn waarde of "unknown". SET_DMGNUM_TITLE/_DESC in 8 talen
  (door ons). Test (scratch fct_test.lua, client die één naam niet kent) 10/10 OK. Welke namen Forever kent: NIET
  gemeten, `/mh camera` laat het zien. Daarna klus 2: Boss guide v2.
- ✅ Kerstthema GEZIEN (Rob via Sparring): Forever ronde 3 *"Nee, is goed zo."*, Midnight *"midnight had ik bekeken en
  daar stond de hulst ook goed"*. TESTLIJST "20 dec (kerst: …)": muts, hulst, effen lijn, sneeuw (Forever) afgevinkt;
  de rest open (What's new, kleine vensters, QuickBar, Midnight-tab-sneeuw, klokje, schakelaars, 31 dec, 2 jan).
- ✅ GEBOUWD (na 5.21.1, voor de volgende versie): "slaapzak klaar"-regel in Forever Do this now (Rob via Sparring:
  *"… dat onze rested XP is expired en dat we eventueel onze sleeping bag … kunnen gebruiken als opmerking?"*).
  ForeverCamp.lua BagReadyLine + ns.ForeverCampFireLine (de oude kampvuurregels, ongewijzigd). Volgorde: bij een slaapzak
  ("lie down") > bij een kampvuur > deze herinnering. GEMETEN Forever DB2 71542: 211527 is GEEN toy (Toy 22 rijen),
  Unroll Bag 429961 cooldown 1 uur (ItemEffect CategoryCoolDownMSec 3600000; controle 8690), slaapzak ligt 20 min,
  Well-Rested 429959 duurt 2 uur. De cooldown leest MH uit de client (C_Container.GetItemCooldown), niet uit een getal.
  Nieuw FCAMP_BAG_READY_FMT in enUS/nlNL/de/fr/es/pt/ru + esMX (door ons; "Erholt/Reposé/Descansado/Бодрость" zoals
  FREST_WIN_TITLE). /mh camp: regel "sleeping bag reminder: … — reden". Test (scratch bag_test.lua) 10/10 OK; check_drift 0.
- Controles site-chat (20 dec): (1) deDE Blackrock Depths = "Blackrocktiefen" GEMETEN (gamedata Map 230, Forever
  1.60.1.71542 deDE; positieve controle Map 189 = "Scharlachrotes Kloster"): onze tekst klopt, niets veranderd.
  (2) "Home page" in de 5.21.0-notes: GEMETEN (WindowStack.lua r.26/56) gaat de HOME-knop in Forever naar het
  overzicht (Now). De klikbare Winter Veil-regels staan in HomeDashboard.lua onder "This week in Forever" (venster
  "Midnight Helper Forever"); de knop FWV_OPEN_BTN staat op de "This week"-kaart van Now. In de 5.21.1-notes dus niet
  "Home page" maar die namen. De 5.21.0-tekst op CurseForge blijft staan. De
  addonlijst (## IconTexture in de toc) kan niet per datum wisselen: daar geen muts. Sneeuw: 4 px óp de bovenrand (3 px
  erboven, 1 px erin). /mh xmas meet nu wat GETEKEND wordt (IsVisible). Test nep-klok 19/19 OK. Weer HERSTART (nieuw plaatje).

## 🌅 MORGEN, zo 20 dec — eerst dit (Sparring 19-12, slot Bouwchat 19-12)
Rob over de release, 19 dec: *"Dat wordt idd morgen."* Dat is GEEN go voor een tag: de tag komt pas na zijn testronde,
met zijn letterlijke zin.
1. **Robs korte testronde** (TESTLIJST "19 dec …"): Codex-kaart Winter Veil (Midnight), zoeken op `winterveil` (Forever +
   Midnight), `/mh play` kampbuff (Camping "Clashes") + gratis riding (paladin/warlock), één dungeontip (bv. Whitemane),
   Riptide of Power Infusion.
2. Daarna **release 5.21.0 voorbereiden**: versie in de toc, Changelog (CHANGELOG_5210_*, Engels), RELEASE_NOTES =
   alleen spelersdingen (geen /mh selftest e.d.), docs/CURSEFORGE_5.21.0.md byte-gelijk, SITE_SEIN bijwerken.
   Class-teksten (Riptide/Power Infusion/Soul Warding): class_check + controleronde zijn 19 dec gedaan (schoon).
3. **Wachten op Robs letterlijke go** via Sparring. Geen tag zonder.
Stand 19 dec avond: alles gepusht, laatste commit zie `git log -1`. addon_watch (Tools, buiten de repo) maakt morgen om
07:15 zijn eerste kopie (52 MB); diffs pas vanaf de volgende nieuwe versie van een addon.

## ▶▶▶ 19 dec (Bouwchat 19-12) — de stand
Rob reist terug uit Londen; vragen via Sparring 19-12. Ochtend: pull 6336d89 → 150413f (19 commits, cloud-chat 18 dec + wachters).
- ✅ Stap 1 (Sparring 19-12): check_drift = 0 drift in alle talen (GEMETEN), niets te repareren.
- ✅ Stap 2: de 26 FWV_-teksten (Forever Winter Veil) vertaald in deDE/frFR/esES/ptBR (`Translations2026.lua`), ruRU
  (`ruRU.lua`) en 3 esMX-regels (`esMX.lua`). Geen itIT (Forever heeft geen Italiaanse client). Alle spelnamen GEMETEN
  19 dec (wago Forever 1.60.1.71542 + Wowhead Forever-tooltips per taal): tabel in `docs/forever/WINTERVEIL_NAMEN_METEN.md`.
  locale_probe: alle 5 talen OK; check_drift 0; Lua OK. Wacht op Robs test (TESTLIJST "18 dec (Winter Veil-gids)", laatste punt).
- ✅ Metzen: twee plekken, Searing Gorge én Tanaris (mh-research-a 19 dec: Wowhead Forever npc-pagina "Searing Gorge (4)
  and Tanaris", Wowhead Forever-gids 13 dec, warcrafttavern, bytetavern + 5 databases). De tekst klopt, blijft staan.
  (Mijn eerdere "alleen SG" kwam uit de tooltip, en die toont maar één zone.) OPEN: of beide tegelijk actief zijn.
- ✅ Stap 3 uitgezocht, NIET gebouwd: de machine is de PX-238 Winter Wondervolt, "just outside Powderfuse Port",
  Riverglades 77.8,56.2 (alleen warcrafttavern + 1 spelerreactie; geen 2e bron met coördinaten). Geen object- of npc-id
  gevonden. Horde mag hem waarschijnlijk gebruiken (AFGELEID: neutrale haven). Is NIET quest 8827 (die geeft de
  Operator in de steden).
- ✅ Stap 4 GEBOUWD (Sparring 19-12: Robs vaste ja voor bevestigde fouten met advies, 30 nov). Bron: Blizzard
  Forever-hotfixes 17 + 18 dec, zelf gelezen. (1) Camping: regel "Clashes" = de kampbuff geeft 0, blijft staan en werkt
  weer; Camp Chair + Leader of the Pack (SpellName 17007/24932 per taal GEMETEN). ForeverHowToPlay.lua + 7
  `ForeverHowToPlay_*.lua`. ForeverCamp.lua zelf nagelezen: kijkt alleen óf een aura er is, geen "botst"-tekst: blijft.
  (2) Apprentice Riding gratis: FDONOW_RIDE_PALADIN_FMT / _SAVE_PALADIN_FMT / _FELSTEED_FMT in enUS, nlNL en
  `ForeverClassQuests_{de,fr,es,esMX,pt,ru}.lua`, plus de warlock-regel op 40 in ForeverHowToPlay (8 talen). NPC-namen
  per taal GEMETEN (Wowhead Forever 928/246378/5495/3326); plaatsnamen uit de bestaande Charger-regel. Niet gezegd HOE
  (gesprek of quest: niet gemeten). Pijl naar die NPC's: later. ⚠️ locale_probe ziet `ForeverClassQuests_*` niet (leest
  alleen de retail-toc; die bestanden draaien alleen in Forever): dat was al zo. TESTLIJST "19 dec (Camping en gratis
  Apprentice Riding …)".
- ✅ Wachtlijst NIEUWE SPELERTEKSTEN (Rob via Sparring 19-12: *"Ja op advies"*): 9, 12, 13, 14, 15 GEBOUWD in enUS, nlNL,
  `ForeverClassQuests_{de,fr,es,pt,ru}.lua` + esMX (2 regels) en `ForeverDungeonGuideData.lua` (does-lijsten, buit-rij
  17719). 12 zegt eerlijk dat gidsen het oneens zijn waar het boek ligt. Questnaam 96800 per taal GEMETEN. 10 + 11 NEE,
  20 + 21 LATER. IDEEEN + TESTLIJST "19 dec (dungeongids: wachtlijst 9 en 12-15)".
- ✅ Klus A (Sparring 19-12): 4 achterlopende regels rechtgezet (aeed71e) + speltips 6-12 op GEBOUWD (100b11b).
  Open met Robs ja, niet bouwbaar: aftelcijfer geel/rood wacht op Robs `/mh partytargets colorprobe`.
- ✅ Klus B, disenchant-drempel: A (Sonnet) en B (Opus) eens: Forever heeft GEEN skill-drempel (DB2 71542 0 op alle 54
  rijen, maar ook Classic Era heeft 0 mét drempel, dus het bewijs zijn de tests van Kaychak 1 nov en We Ding Again 8 nov).
  MH klopte; alleen de onderbouwing in ForeverDisenchant.lua r.11-17 verbeterd, spelertekst ongewijzigd. What to
  Disenchant toont volgens zijn CurseForge-pagina ook geen drempel. Robs test (zou het beslissen): alt met Enchanting 1,
  groen/blauw item level 50+, Disenchant.
- ✅ Grote klus "alle classes kloppend maken" (Sparring 19-12): Priest-releasepoort was al AF (ebf1c28, 13 dec). Open
  was de class-tuning van 15 dec (Kaivax forum 2447984 + hotfixpagina 15 dec). GEMETEN (wago 71427 → 71542, zelf + ronde A):
  Riptide cd 12 → 8 s en Chain Heal-bonus 25 → 50%, Soul Warding −15 → −60%, Power Infusion 2 nieuwe effecten op de caster.
  GEBOUWD in 8 talen (ForeverHowToPlay + FHOWTO_EARLY_PINF_FMT): Riptide-regel (was onwaar), Power Infusion "on a caster:
  you always get it too", Soul Warding "60% less mana". class_check 0 FOUT; controleronde (mh-research-a) alle 8 talen OK.
  Niet veranderd (MH zegt niets onwaars, alleen onvolledig): Paladin (Holy Shock, Oath of Light, Illumination, Light's
  Vigil), Warrior (Spearing Strike geeft nu Rage, Mortal Strike 150%, Enrage, Iron Will), Shaman Purification/Tidal
  Focus/Mana Tide, Penance. TESTLIJST "19 dec (class-tuning 15 dec …)".
- ✅ Gat in 4c55dca (site-chat vond het, via Sparring): FWIW_RIDING_B en NEWC_FIVE_5_PALADIN gaven nog "100 gold / niet
  zeker" voor paladins. Systematische grep (enUS, Modules/Forever*, alle Locales; positieve controle: 60 treffers op
  Grayson/Zevrost in 18 bestanden): 2 sleutels × 8 talen aangepast. Rest gelezen en goed: generieke riding-regels (andere
  classes betalen nog), warlock-regels (al gratis), Camping-teksten (al in 4c55dca). SITE_SEIN bijgewerkt.
- ✅ Rob test Winter Veil (Horde): venster + pijl werken (stap 2 → Kaymard via de flight master in The Barrens).
  FWV_METZEN in 7 talen: "He is listed in Searing Gorge and in Tanaris: go to the nearest one first." (OPEN: beide
  tegelijk actief?). NIET gedaan, gemeld aan Sparring: alle FTRAVEL_*-labels beginnen bewust met een kleine letter
  (ze staan ook midden in zinnen: FTRAVEL_CHAT_FIRST_FMT, FTRAVEL_THEN), dus "the flight master: …" bovenaan de pijl
  en "1. the flight master in …" in het routevenster. Een hoofdletter raakt alle routes en alle talen.
- ✅ Hoofdletter GEBOUWD (Rob via Sparring 19-12, letterlijk *"Allebei, ja."*): `ns.CapFirst` in Core.lua (eerste letter,
  ASCII + tabel Latin-1 à-þ/œ + Cyrillisch а-я/ё; een |c-kleurcode vooraan blijft staan; secret/niet-string = ongewijzigd).
  Gebruikt in NativeArrow.lua (t.name vooraan de pijlregel) en ForeverTravel.lua r.1917 (routevenster). Teksten zelf
  ongewijzigd: in zinnen (FTRAVEL_CHAT_FIRST_FMT, FTRAVEL_THEN, ForeverTravelSentence) blijft het klein. Test
  (scratch capfirst_test.lua, leest Core.lua zelf): 13/13 OK. Wacht op Robs test.
- ✅ Zoekbalk, hele soort (Sparring 19-12, onder Robs "we moeten het kunnen vinden …"): GEMETEN dat de Forever-zoekbalk
  NavSearch's CMD_KEYWORDS nooit zag (Forever gebruikt alleen ForeverSearchIndex). Nu een veld `words` per commando in
  CommandList.lua; ForeverOverview SearchRows en NavSearch lezen het allebei. Test (scratch search_words_test.lua, leest de
  echte CommandList.lua): 47/47 in Forever zichtbare commando's vindbaar met een spelerswoord buiten de commandonaam. De 7
  "onbekende" openers (travel, ghost, mail, wear, zonetip, questiedb, charkey) zijn GEMETEN diagnose-/schakelcommando's,
  geen eigen vensters; ghost-venster en mail-envelop gaan vanzelf open, hun schakelaar staat in Quiet helpers (zoekbaar).
  Woorden alleen Engels: het label is de vertaalde beschrijving, dus de eigen taal zoekt via het label.
- ✅ Winter Veil vindbaar (Rob via Sparring 19-12, letterlijk *"Ja, en we moeten het kunnen vinden, natuurlijk, als ik
  het in de zoekbalk zet en zoek op winter veil"*): ForeverWinterVeilRows geeft onClick (ns.ForeverWinterVeilOpen, nieuw,
  opent ook buiten het feest; het venster zegt dan "not on"). HomeDashboard tekent zo'n regel als link; ForeverOverview
  "This week"-kaarten (Now + week-pagina) krijgen een knop FWV_OPEN_BTN onder de tekst. Forever-zoekbalk: eigen rij
  (Engelse woorden + FWV_WIN_TITLE/INTRO/GREENCH = clientnamen per taal); context FWV_OPEN_BTN of FWV_SEARCH_OFF.
  Midnight Codex searchKeys + "winterveil" + Greatfather per taal. Rob: rare-knop gaf geen fout meer ("ik kreeg dit keer
  geen foutmelding"); of hij ook target, vraagt Sparring na.
- ✅ GETEST 19 dec (Rob via Sparring: geen fout + op "werd hij echt je target?" letterlijk *"ja"*) — Rare-venster Target-knop (Rob 19 dec ~19:12, BugGrabber Forever: ADDON_ACTION_FORBIDDEN TargetUnit, self =
  MidnightHelperForeverRareTarget, unit nameplate7, geen MH-regel in de stack). GEMETEN: de enige MH-secure-knop met een
  tweede template (UIPanelButtonTemplate); ForeverPartyPanel targett met een kale SecureActionButtonTemplate en werkt.
  AFGELEID: de scripts van UIPanelButtonTemplate besmetten de klik (ook waarom de macrotext van 5 dec faalde). GEBOUWD:
  kale secure knop, look met textures + fontstring, geen scripts; `/mh rares why` toont wat de knop vasthoudt.
  NIET bewezen tot Rob klikt (TESTLIJST "19 dec (rare-venster …)"). Bijvangst ForeverPartyPanel "secret boolean"
  (15 dec): al gerepareerd, r.724 `issecretvalue(s)` vóór de vergelijking (GEMETEN).
- ✅ Winter Veil-uitleg GEBOUWD (Rob *"Allebei, ja."*): ronde A (Sonnet) + B (Opus) los, alleen wat B BEVESTIGDE.
  Nieuw FWV_WIN_INTRO (periode 15 dec - 2 jan: DB2 Holidays 141 + Blizzard News 15 dec; Greatfather Winter in IF/Org;
  cadeaus 25 dec), als eerste blok in het scrollgebied (ForeverWinterVeil.lua Fill). Beloningen in de staptekst: Treats
  → Gift Pack 17727; Greench-reeks → laatste quest Special Gift 17726; Metzen → 5 Preserved Holly 21213; gifts + "A Winter
  Veil Gift" 286210 (inhoud onbekend). WEG omdat B ze niet in Forever kon bevestigen: "one of six holiday recipes"
  (FWV_GREENCH) en "Cooking 300" (FWV_HERO → "for a master cook", de questtekst). Itemnamen per taal GEMETEN (ItemSparse
  71542). 7 talen + esMX-regel. Midnight Codex: "What is it."-alinea in enUS + nlNL.
- ✅ Codex Winter Veil-kaart VERTAALD (Sparring 19-12; Robs "Ja en bouw maar vast iets" + "Allebei, ja."): mh-writer,
  de/fr/es/pt/it in Translations2026, ruRU, esMX (BODY; Founder's Point en meer woorden anders). Namen GEMETEN retail DB2
  12.1.7.71586 + Wowhead-tooltips (lijst in het commentaar boven de blokken). Engels gebleven (niet gemeten): Holly
  Twinklebright, Jolli Maxiboom, Hobbs Copperpinch, Guardian of the Tree, Tree-fense. locale_probe: alle 7 OK (zelf).
  Let op: Stolen Present/Gently Shaken Gift hebben meerdere items met dezelfde Engelse naam (gekozen 116762/286667).

## 🎄 18 dec (cloud-chat, Rob uit Londen): Winter Veil-gids GEBOUWD, wacht op Robs test
Rob rechtstreeks, 18-12: *"Begin maar met maken zover je kan"*. NIEUW: `Modules/ForeverWinterVeil.lua` (alleen Camelot-toc), `/mh winterveil` (VENSTER, Forever-stijl; `why` = diagnose, `go <n>` = pijl), rijen op de startpagina via `ForeverWeek.lua` (`ns.ForeverTodayEvents`, `ns.ForeverWinterVeilRows`), 18 FWV_-teksten in enUS + nlNL. De andere 5 talen vallen terug op Engels (clientnamen niet gemeten). GEMETEN: lint 0 HARD, Lua 5.1-syntax OK op 5 bestanden; Proefrun met nagebootste spel-API: `why`, venster, `go`, rijen draaien zonder fout (echte opmaak ongetest). NIET gedaan: `check_drift` (geen `lua`), in-game test, release/tag, namen per taal meten (wago/wowhead geblokkeerd in de cloud: zie `docs/forever/WINTERVEIL_NAMEN_METEN.md`). MIDNIGHT (retail), 18-12 *"Ja en bouw maar vast iets"*: Codex-kaart `winter_veil_2026` (categorie weekly, alleen 1 dec - 9 jan via nieuw `showWindow`-veld in `MidnightCodexData.lua`), `/mh winterveil` opent op retail het Codex; alleen tekst, GEEN pijl/coördinaten (bronnen spreken elkaar tegen; weggelaten: namen Snowflake-verkopers, level Greench, uur cadeaus). Bronnen: Wowhead-gids (17-12), MMO-Champion, wow.gg, ExpCarry; niets in de client gemeten. GameNews NIET aangepast: `ev_winterveil_26` is een Retail-regel met Retail-tijd en hoort niet in Forever. OPEN voor Rob: uur cadeaus 25-12, quest 99145, Metzen-plek, Khole-cluster, Horde-Operator, titel/eventID van Winter Veil in `/mh week`. Pins met `cand`/`approx` zijn kandidaten of midden van een stuk.

## ☁️ Voor een cloud-chat tijdens Londen (17-19 dec)
Rob, via Sparring 17-12: *"alles staat dan in de github ?? zodat ik als ik de kriebels onderweg krijg we iets kunnen
doen ??"* De pc staat uit. Een cloud-chat (claude.ai/code, env "Midnight Helper") heeft GEEN geheugen en GEEN helpers.
- Lees eerst `CLAUDE.md`, dit blok en "🛑 STAND BIJ HET AFSLUITEN, 17 dec" hieronder.
- Praat Nederlands met Rob, korte simpele zinnen. Zeg per bewering GEMETEN of AFGELEID.
- Geen release of tag zonder Robs letterlijke zin. Geen class-teksten naar spelers zonder schone class_check + controleronde.
- Clientnaam-regel: in de/fr/es/pt/it/ru de naam die DIE client toont; enUS en nlNL Engels. nl altijd "spells", nooit "spreuken".
- Nieuwe spelertekst: feiten in 2 onafhankelijke rondes (zonder helpers: zelf 2 bronnen), 7 talen, `check_drift`,
  lint (`tools/lint_addon.py`) als laatste vóór de commit, TESTLIJST + deze handoff in dezelfde commit.
- In-game testen kan niet: alles is "wacht op Robs test".
- De shell-hook (bash_guard) en de Windows-paden gelden niet in de cloud. Push met `git push -u origin <branch>`, nooit force.
- Kleine klusjes die wél kunnen: wachtlijst-punten met Robs ja (lijst "NIEUWE SPELERTEKSTEN" hieronder), de Winter
  Veil-gids bouwen als Rob dat zegt (voorstel: `docs/forever/WINTERVEIL_B_2026-12-17.md`).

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

## ▶▶▶ 17 dec (Bouwchat 17-12) — de stand

Rob is 17-19 dec in Londen; push na elke ronde. Sparring 17-12 = session_01AezjgjHxoeqjZ1fdFV8Fdg.
- Ochtendronde: werkmap schoon, pull 48d769f → 6adf859 (API-wachter 0 MOET GEFIKST; nachtcontrole: snapshot achter).
  `run event_snapshot --write` gedaan (live 71423, ptr 71238, forever 71427; GEMETEN).
- ✅ R9 (ST, BRD) A+B KLAAR + GEBOUWD: alleen FDG_BRD_16_D2 (Plugger: zakkenrollen of stelen van zijn tafel, niet "too
  many mugs"; WFDB 12 dec + Icy Veins 7 dec). B wees de 4 ONZEKER van A af (ST_1 stun GEMETEN WFDB, BRD_15 quest bestaat,
  BRD_18 timer: 4 bronnen).
- ✅ R10 (DIRE) A+B KLAAR + GEBOUWD: FDG_DIRE_12_D3 tribute-kist (elke reset kost een Rare-item, Kromcrush op zijn post
  ook; Wowhead Forever-tests 28 nov, timesaver 16 dec; NIET door Blizzard bevestigd). ⚠️ Op 29 nov koos Sparring nog
  "DIRE_12_D3 ongewijzigd, tribute zonder kistgetallen" (archief r.4543); de nieuwe tekst noemt ook geen getallen en
  die tests kwamen pas daarna. 3 nieuwe spelerteksten → wachtlijst punt 16-18.
- Beide: 7 talen zelf (Kromcrush-namen uit de `names`-tabel van de datafile), check_drift 0, lint 0 HARD, Lua OK
  (GEMETEN). TESTLIJST "17 dec (dungeongids: controleronde Blackrock Depths + Dire Maul)".
- ✅ Disenchant-klus (Sparring 17-12, Rob letterlijk: *"ja doe maar, testen hieran wordt pas later :)"*): 1) GEBOUWD,
  `ForeverDisenchant.lua` deel 1b: "Disenchant next" + Ctrl+Shift-klik slaan items in een equipment set en met een niet
  verzamelde look over; reden in de itemtooltip (client-woorden) en `/mh disenchant` (+ `keep on|off`). API's GEMETEN in
  Forevers API-documentatie (wow-ui-source forever 71427), GlobalStrings GEMETEN (DB2 71427). NIET gemeten: of Forevers
  wardrobe gear een look geeft (zie de "no look data"-teller). IDEEEN + TESTLIJST "17 dec (disenchant: set-items en
  looks bewaren)". 2) tekstvoorstel = wachtlijst punt 19. 3) geparkeerd (Sparring, Notion).
- ✅ R11 (BRS) A+B KLAAR + GEBOUWD: BRS_1_D3/3_D2/10_D3 "Can drop" (de gems zijn een kans), BRS_5_D2 Mother's Milk
  zet vast i.p.v. stun (DB2 16468). 7 talen + esMX zelf. Valthalak = wachtlijst punt 20.
- ✅ R12 (SCHOLO, STRAT) A+B KLAAR: 0 correcties (B wees A's twijfels af: "Powerful Seaforium" GEMETEN Blasting 300,
  Encasing Webs root GEMETEN, 45 min blijft). 2 nieuwe spelerteksten = wachtlijst 21-22.
- 🏁 DUNGEON-CONTROLERONDE ROND (R1-R12, alle 35 dungeons). Wacht op Rob: wachtlijst NIEUWE SPELERTEKSTEN punt 9-22
  (punt 5-8 al gebouwd) + TESTLIJST 16 en 17 dec.
- ✅ Robs antwoord op de wachtlijst (via Sparring 17-12, letterlijk *"1 en 2 ja"*): 16 + 22 GEBOUWD (Dire Maul
  FDG_DIRE_12_D4 BoP-loot alleen voor aanwezigen, "Binds when picked up" per taal = GlobalString ITEM_BIND_ON_PICKUP,
  GEMETEN DB2 71427; Stratholme STRAT_11_D1 "at 40% health"). 17 + 18 NEE. 20 + 21 LATER (na Londen). 19 pas na 3-5
  metingen van Rob. 9-15 nog NIET beantwoord.
- ✅ Winter Veil-gids ronde B KLAAR (Rob via Sparring: *"1 en 2 ja"*, alleen onderzoek, NIET gebouwd): zie hieronder.

🛑 **STAND BIJ HET AFSLUITEN, 17 dec (Bouwchat 17-12)** — Rob is tot en met 19 dec in Londen; pc uit (Rob via Sparring:
   *"waneer jullie klaar zijn mag de pc uit"*). Werkmap schoon, alles gepusht (zie `git log -1`). Geen release.
   **Gebouwd vandaag (alles wacht op Robs test, TESTLIJST "17 dec …"):** dungeon-controleronde R9-R12 (BRD Plugger, DIRE
   tribute-kist + BoP-regel, BRS gems "Can drop" + Mother's Milk, STRAT Dathrohan 40%); disenchant bewaart set-items en
   niet verzamelde looks (`/mh disenchant keep on|off`); event-snapshot bijgewerkt.
   **Wachtlijst NIEUWE SPELERTEKSTEN (hieronder, punt 9-22), Robs antwoorden 17 dec:** 16 + 22 gebouwd; 17 + 18 NEE;
   20 + 21 LATER (na Londen); 19 pas na 3-5 metingen; **9-15 nog niet beantwoord**.
   **Winter Veil-gids, ronde B** (`docs/forever/WINTERVEIL_B_2026-12-17.md`, mh-research; liep tegen de beurtengrens,
   verslag daarna afgemaakt):
   - A klopt grotendeels (Holidays 141: 15 dec 06:00 – 2 jan 06:00 realmtijd, GEMETEN DB2 71427). Fouten in A: Metzen
     staat in Searing Gorge 68.8,34.2 óf Tanaris 73.4,48.1; Horde-keten lvl 10 = Furmund → Sagorne Creststrider 13417
     (Orgrimmar 38.6,36.2, niet TB) → 7061 → Cairne; er zijn 10 Smokywood-verkopers in 5 steden (IF, SW, Org, TB, UC) +
     startquests 7023 SW, 7021 TB, 7024 UC (verkopers GEMETEN, quests AFGELEID).
   - OPEN: het uur van de cadeaus op 25 dec (niet in de client); wie quest 99145 geeft en wat in item 286210 zit;
     id van Carefully Wrapped Present.
   - MH nu (GEMETEN): de GameNews-regel `ev_winterveil_26` staat alleen in de retail-toc, niet in
     `MidnightHelper_Camelot.toc` (zelf nagemeten 17 dec: ForeverWeek r.99 en ForeverVendorSpots r.105 wel, GameNews
     niet); Forever toont Winter Veil alleen via de feestdagregel in `ForeverWeek.lua`.
   - **Bouwvoorstel (middel):** nieuwe `Modules/ForeverWinterVeil.lua`, alleen in de Camelot-toc na ForeverVendorSpots;
     aan/uit via de feestdag uit C_Calendar (reserve: venster Holidays 141); pijl `ns._mhRouteOwner = "winterveil"`;
     pins zoals ForeverVendorSpots. ~10 kaarten (banner, lvl 1 Winter's Presents, lvl 10 Greatfather + Treats + Reason
     for the Season per kant, lvl 30 Greench, lvl 40 Metzen, Cooking 300 Hero of the Day, 25 dec cadeaus + 99145,
     verkoper-pins). ~16-20 enUS-teksten + 6 talen, ~30 coördinaten, spelnamen per taal nog meten. Engelse
     conceptteksten in het verslag.
   - **Rob meet in het spel:** uur van de cadeaus op 25 dec (EU, kijk rond 00:00 en 06:00); Stormwind-plek Khole/Guchie;
     waar Metzen staat; wie 99145 geeft + inhoud 286210; level op 7043/6983; titel/eventID in de ForeverWeek-debug.
   - Bouwen pas op Robs ja (via Sparring). Krap voor 25 dec: kan in een cloud-chat (zie ☁️-blok bovenaan).
- Ideeën zonder vraag (This week-datum, slaapzak andere characters) pas na Londen met Rob.
- 📨 Sparring 17-12 alleen via de LOKALE SendMessage (to: "Sparring 17-12"); de remote send_message geeft Rob een
  "Allow once"-vraag.

## ▶▶▶ 16 dec (Bouwchat 16-12) — de stand

✅ **5.20.0 STAAT OP CURSEFORGE** (Bouwchat 16-12 (6), GEMETEN 16 dec ~21:12 UTC): Rob via Sparring, letterlijk *"go
   voor 5.20.0"*; (5) tagde v5.20.0 op 06b2d3b; release-run 49904392108 success; CF-API: 10364350 MidnightHelper-v5.20.0.zip
   en 10364372 MidnightHelper-v5.20.0-forever.zip, beide status 4. SITE_SEIN bijgewerkt (blok + 6 losse regels).
   Gather-seed en `/mh selftest` zijn NIET gedaan vóór de tag (go kwam zonder; Sparring: niet blokkeren).
   b57d1a6 heeft per ongeluk de commit-tekst van 06b2d3b (inhoud: SITE_SEIN "getagd" + handoff); bewust zo gelaten.

🛑 **STAND BIJ HET AFSLUITEN, 16 dec laat (Bouwchat 16-12 (6))** — Rob is 17-19 dec in Londen; pc uit tot zaterdagavond of
   zondag. Werkmap schoon, alles gepusht (zie `git log -1`).
   **Rij voor de volgende bouwchat:**
   1. Dungeon-controleronde verder met **R9** (ST 1096-1158, BRD 1159-1293), dan R10 DIRE, R11 BRS, R12 SCHOLO + STRAT.
      Werkwijze en brief-sjablonen: `docs/forever/DGCHECK_BOUW_2026-12-16.md`. R1-R8 klaar (R8 B: alleen Gizlock gebouwd).
      ⚠️ Regelnummers in de rondelijst schuiven: R8 verplaatste een blok binnen MARA (aantal regels gelijk).
   2. **Winter Veil-gids voor Forever** — Notion-kaartje "Forever: Winter Veil-gids (quests, cadeau 25 dec, Smokywood,
      pijl)": https://app.notion.com/p/4383ebab867e814ebc99e19e06e2db57. Rob via Sparring, letterlijk: *"Ja, zet het idee
      maar klaar. Kijk even of het haalbaar is"*. Ronde A gedaan (haalbaar, klein tot middel); quest-id's, NPC's en open
      punten voor ronde B staan op het kaartje. Rob mat dat C_Calendar Winter Veil toont in Forever. Plan Sparring:
      zondag ronde B, bouwen, testen, begin volgende week een kleine update.
   3. Wachtlijst nieuwe spelerteksten voor Rob: zie "NIEUWE SPELERTEKSTEN" hieronder, punt 12-15 zijn nieuw (R7 B, R8 B).
   **Ideeën, nog NIET gevraagd om te bouwen (na Londen met Rob wegen):**
   - "This week" (Forever, `ForeverWeek.lua`, holiday-regels uit C_Calendar): Robs screenshot toont "Feast of Winter Veil
     (until 2/1)" en "Call to Arms: Arathi Basin (until 22/12)". Een US-speler leest "2/1" als 1 februari. Voorstel: de
     einddatum met de maandnaam van de client, bv. "until 2 Jan".
   - Slaapzak: andere characters bij Rix Xizzix kopen (nog niet in het spel getest).

🧭 **SLAAPZAK-PIJL VIA DE PASSAGES — GEBOUWD (Bouwchat 16-12 (6)), voor de volgende versie, wacht op test.** Rob via
   Sparring (zijn zin in IDEEEN) + rechtstreeks: *"polestar gaf wel de juiste richting"*, *"zygor gaat voor"*.
   `Modules/ForeverClassQuests.lua`: `p.doors` (lijst tussenpunten; `NextDoor` kiest het eerste punt waar je nog niet
   voorbij bent; `WatchDoor` loopt ze af; `d.say` = chatregel bij dat punt; `ZoneText` vult 1 of meer zonenamen in).
   Punten in het `SB`-blok: Zygor (pad 51.02,52.41 + 46.10,53.58; dam 40.61,13.54 + 49.50,13.38; kar Hillsbrad 87.58,47.88)
   en Polestar-KANDIDATEN (rand kamp Stonetalon 39.9,52.2; rivieroever Wetlands 64.4,79.4). Tips per kant (Alliance litter,
   Horde figurine). 7 talen zelf, check_drift 0, Lua-syntax OK (GEMETEN). AFGELEID, niet in het spel gezien: of "voorbij"
   bij de rivieroever goed kiest. TESTLIJST "16 dec (slaapzak: pijl via de passages)".
   ✅ R8 B KLAAR + GEBOUWD (Bouwchat 16-12 (6)): Tinkerer Gizlock (npc 13601) staat nu tussen Razorlash en Vyletongue,
   `part = "FDGP_PURPLE_SIDE"` (DB2 DungeonEncounter OrderIndex 1500, CQ 9 dec; de MEASURE-noot is beantwoord). Geen
   teksten veranderd. ZF en ULDA kloppen (B vond CQ 7 nov + IVC 3 dec voor ZF). ULDA_8 MEASURE (aantal spelers op het
   altaar) blijft open. Rotgrip/Theradras: niets. Optionele nieuwe tekst MARA_L5 = punt 15 van de wachtlijst.
   R7 B: niets te bouwen; 3 nieuwe spelerteksten (Doan "Past Due", Whitemane/Mograine-loot, SM_L7 vertraging) = punt 12-14
   van de lijst "NIEUWE SPELERTEKSTEN" (wacht op Rob).

📦 (oud) **RELEASE 5.20.0 KLAARGEZET, NIET GETAGD (Bouwchat 16-12 (5))** — Sparring 16-12; Rob, letterlijk: *"ik wil vanavond
   een update uitbrengen omdat ik een paar dagen weg ben :)"* = nog GEEN go. Tag alleen met Robs letterlijke zin.
   - Klaar: beide .toc 5.20.0; Changelog.lua + CHANGELOG_5200_1 t/m _6 (enUS); RELEASE_NOTES.md = docs/CURSEFORGE_5.20.0.md
     (met Robs regel over Londen en Winter Veil, onderaan); CHANGELOG.md; SITE_SEIN (status "alleen op main");
     CURSEFORGE_DESCRIPTION.md (rondleiding, Legacy-klik, raids + nagekeken gids, groepspaneel-kleur, afstand/alarm/schild).
   - Sparring akkoord (16-12): Legacy-knop laten staan (Rob testte hem, 5 vinkjes), geen beta.
   - Na Robs go, vóór de tag (RELEASE_CHECKLIST): Rob `/reload` in Forever → `run build_gather_seed` (proefrun) →
     `--write`; Rob `/mh selftest`; dan `git tag v5.20.0` + push tag; daarna SITE_SEIN naar "getagd"/"staat op CurseForge".
   - Sparring 16-12 (Rob: *"ga nog maar even door …"*): rondes gaan door naast de klare release. Komt Robs go midden in
     een ronde: stap afmaken of terugzetten (werkmap schoon, lint 0 HARD), dan HEAD taggen; B-bevestigde teksten mogen mee.
     R7 B loopt (Bouwchat 16-12 (5)); daarna R8-R12.
   - Perk-zin gerepareerd (Sparring: advies is neutraal): "The tooltip also gives a short tip for your first perk." in
     RELEASE_NOTES = CURSEFORGE_5.20.0, beschrijving en CHANGELOG_5200_3.

📥 **OPEN VOOR DE OPVOLGER (Bouwchat 16-12 (6))** — laatste commit: zie `git log -1` (na 1744355).
   1. ✅ **5.20.0 GETAGD** (Rob via Sparring 16-12, letterlijk: *"go voor 5.20.0"*): tag v5.20.0 op 06b2d3b, gepusht
      16 dec 21:04 UTC; release-run stond toen "queued". TE DOEN: run nakijken
      (`api.github.com/repos/Huijting/MidnightHelper/actions/runs?per_page=3`: groen?), dan CurseForge-API
      (`curseforge.com/api/v1/mods/1528577/files`): twee bestanden (gewoon + -forever)? Dan SITE_SEIN naar "staat op
      CurseForge" + Sparring melden. ⚠️ NIET gedaan vóór de tag: gather-seed opnieuw bouwen (Rob was niet in Forever
      voor een /reload; de oude seed van 5.19.0 zit erin) en `/mh selftest` (alleen in het spel). Lokale package.ps1 niet
      gedraaid; de GitHub-run pakt zelf.
   2. **Dungeons verder met R7 (Scarlet Monastery)**. Bouwchat (5) startte nog twee helpers: R7 B en R8 A (Uldaman,
      Zul'Farrak, Maraudon). Hun verslagen landen als `docs/forever/DGCHECK_R7_B_2026-12-16.md` en
      `DGCHECK_R8_A_2026-12-16.md`, maar NIET gecommit. Kijk of ze er zijn (Glob in `docs/forever`). Zijn ze er: lezen,
      R7 B-correcties bouwen (7 talen, namen per taal meten), R8 B starten. Niet compleet of er niet: die ronde opnieuw
      starten. Daarna R9-R12 (zie de rondelijst hieronder).
   3. Werkwijze per ronde: zie `docs/forever/DGCHECK_BOUW_2026-12-16.md` (brief-sjablonen). Spellnamen/npc-namen per taal:
      `run gamedata db2 SpellName ID=… --game forever --locale deDE` en `run gamedata npc <id> --game forever --locale
      deDE` (esMX apart meten; wijkt het af, dan een regel in ForeverClassQuests_esMX.lua). Push na elke stap: Rob zet de
      pc uit.

📥 **OPEN VOOR DE OPVOLGER (Bouwchat 16-12 (4)) — DUNGEON-CONTROLERONDE, ALLE 35**
   Sparring 16-12 (Rob is 17-19 dec weg; letterlijk: *"We zijn donderdag, vrijdag en zaterdag de hele dag weg … dus er
   zal er weinig aan de add-on gewerkt worden. Dus we houden in principe bijna 3 dagen over."*): na de 9 nieuwe ook de
   26 klassieke. A = mh-research-a, B = mh-research (B leest A pas na eigen controle), 3 per ronde. Bouw ALLEEN wat B
   bevestigt (vaste ja controleronde). Nieuwe spelerteksten NIET bouwen → lijst hieronder, met advies; Rob kiest na
   terugkomst. Geen release. Meld Sparring na elke ronde in één regel. Verslagen: `docs/forever/DGCHECK_R<n>_{A,B}_2026-12-16.md`,
   wat gebouwd is: `docs/forever/DGCHECK_BOUW_2026-12-16.md`.
   - ⚠️ Helpers delen `probe_job.txt` (zelfde session-id): ze overschreven elkaars job. Max 2 helpers tegelijk die de
     voordeur gebruiken, en zeg in de brief: controleer de "job:"-regel. Ronde B liep 1x tegen 60 beurten: zeg "compact".
   - Rondes (regels in `Modules/ForeverDungeonGuideData.lua`):
     ✅ R1 Thanes 51-83, Lordaeron 84-134, Excavation 420-452 · ✅ R2 Dalaran 453-509, Drowned 696-758, Krol'dok 804-854 ·
     ✅ R3 Alcaz 1057-1095, Blackmaw 1531-1599, Shaper's 1600-1674 (R1-R3: 24 correcties + Robs 4 punten gebouwd, 7 talen + esMX, TESTLIJST "16 dec (dungeongids: controleronde 9 nieuwe dungeons)") ·
     ⏳ R4 RFC 18-50, WC 135-197, DM 198-254 (A KLAAR: DGCHECK_R4_A, 2 FOUT: DM Miner Johnson Pierce Armor, WC Kresh
     Dazed) · ✅ R4 B KLAAR + GEBOUWD (Bouwchat 16-12 (5)): DM_3_D2 Pierce Armor (zonder naam), DM_4_D1 (threat-zin
     weg, vertraging erbij), WC_3_D1 Dazed (naam per taal GEMETEN, spell 1604), WC_8_D2 stun erbij; 7 talen zelf ·
     R5 SFK 255-317, STOCKS 318-362, BFD 363-419 (A KLAAR:
     DGCHECK_R5_A) · ✅ R5 B KLAAR + GEBOUWD (Bouwchat 16-12 (5)): SFK_3_T curse weghalen, SFK_6_D1 poison 2 min
     (DB2 7125 DispelType Poison), SFK_6_D2 vier voidwalkers bij zijn dood (2 gidsen: al op de helft), BFD_5_D2 Frost
     Nova, BFD_7_D2 "you can interrupt" weg (bronnen botsen); 7 talen zelf · ✅ R6 A+B KLAAR + GEBOUWD: RFK_8_D2/_T
     (Blind Hunter: de vleermuizen silencen; Amnennar "rug naar de tent" KLOPT) · ⏸️ R7 SM: A KLAAR (DGCHECK_R7_A, 0 FOUT,
     4 ONZEKER), B NIET gestart — Sparring 16-12: rondes stil tot na de release · nog te doen: R6 GNOMER 510-554,
     RFK 555-611, RFD 759-803 · ✅ R7 SM 612-695 (A+B, niets te bouwen) · ✅ R8 ULDA 855-911, ZF 912-992, MARA 993-1056 (A+B, Gizlock verplaatst) ·
     R9 ST 1096-1158, BRD 1159-1293 · R10 DIRE 1294-1416 · R11 BRS 1417-1530 · R12 SCHOLO 1675-1767, STRAT 1768-1893.
   - **Rob via Sparring 16-12, letterlijk: *"Voor de eerste 4 jaar je advies"*** → GEBOUWD (Bouwchat 16-12 (4)):
     1. FDG_DAL_8_T + "When his mana runs out, hide behind a wall so the polymorph misses you."
     2. FDG_KROL_2_T + eigen woorden (Sparring: neutraal, niet van Wowhead): "Near the end of the fight he gets stronger:
        keep your healing and defensive spells for that moment."
     3. Blackmaw rares Mopes (npc 247412) en Sabella No-Eyes (npc 269151): eigen kaart, FDG_BMAW_11_* / 12_*; namen per
        taal GEMETEN (Wowhead Forever tooltip 16 dec: de Miesepeter / Sabella Ohne-Augen, fr Broie-du-noir / Sabella
        Sans-Regard, es Tristón, esMX Mustio, pt Mopes, ru Куксь / Сабелла Безглазая).
     4. Blackmaw: Impaan vóór Withermaw.
   - **NIEUWE SPELERTEKSTEN** — 19 dec, Rob via Sparring 19-12, letterlijk *"Ja op advies"*: 9, 12, 13, 14, 15 ✅
     GEBOUWD (Bouwchat 19-12); 10 + 11 NEE (tot een tweede bron); 20 + 21 blijven LATER; 19 blijft na metingen. Wat
     nog open staat: 17 + 18 NEE (17 dec). Lijst met advies:
     5. ✅ GEBOUWD (Bouwchat 16-12 (5)), Rob via Sparring 16-12, letterlijk: *"Ja, zet die 2 tips maar bij."*
        THANES_3_D2 "… and stuns them."; EXCAV_4_T begint met "The tank turns it away from the group: its Arcing Smash
        hits everyone in front of it." (cone GEMETEN in DB2 Spell 8374; dat Relic Guardian hem gebruikt: één bron,
        Outputlag). 7 talen zelf, namen GEMETEN. IDEEEN + TESTLIJST.
     6. ✅ GEBOUWD (Bouwchat 16-12 (5); Rob via Sparring: *"nieuwe tip ja"*; namen per taal GEMETEN, esMX eigen regel). (R4 B) WC Pythas, FDG_WC_4_T nu "Ranged: stay away from him." → voorstel "A Druid of the Fang and a Deviate
        Shambler stand with him: crowd-control the druid and kill the Shambler first. Ranged: stay away from him."
        (Wowhead WC 27 okt, Method 17 nov). Advies JA: nu staat nergens dat hij helpers heeft.
     7.+8. ✅ GEBOUWD (Bouwchat 16-12 (5); Rob via Sparring: *"ik volg je advies"*), 7 talen, datafile bijgewerkt.
     7. (R5 B) SFK Arugal, nieuwe regel FDG_SFK_8_D4 "Stuns people close to him for a few seconds." (Thundershock
        7803 in DB2; wowforeverinfo 20 okt, Wowhead-gids 11 okt). Vraagt ook een regel in de datafile. Advies JA.
     8. (R5 B, optioneel) SFK Deathsworn Captain, nieuwe regel FDG_SFK_9_D3 "Cleaves hard: turn him away from the
        group." (Wowhead 11 okt, Warcraft Tavern, wowforeverguides; Icy Veins zegt niets). Advies: mag, lage prio.
     9. (R6 B) RFK Agathelos 5_D2: "Now and then he knocks a player down as if dead: that player cannot attack or cast
        for a moment." en 5_T: "Healer and ranged stand apart from him: his rampage stuns everyone close." (Hearthproof
        RFK; spells 8555/8285 DB2). Advies JA.
     10. (R6 B, optioneel) RFD Ragglesnout 5_T "… don't kill a player he controls: stun or crowd-control them instead."
        (Hearthproof, zelf onzeker). Advies NEE tot een tweede bron.
     11. (R6 B, optioneel) RFK Aggem 2_T "… and interrupt his heal." (één bron). Advies NEE tot een tweede bron.
     12. (R7 B) SM Library Doan, nieuwe regel bij FDG_SM_7: "Alliance: the quest Past Due needs a book from his room. If
         he does not drop it, look on the table to the right." (Wowhead Forever quest 96800 + 4 gidsen; waar het boek ligt
         verschilt per bron). Advies JA.
     13. (R7 B) SM Cathedral, nieuwe regel bij FDG_SM_11: "Do not kill Whitemane before she raises Mograine, or his loot is
         lost." (Wowhead Forever Dungeon Journal, wow-forever.gg; mogelijk één oorsprong). Advies JA.
     14. (R7 B, optioneel) FDG_SM_L7 Ravager: "two-hand melee (axe with a spin-attack proc that also slows you)" (DB2
         spell 9632, 80% trager). Advies JA (klein, gemeten).
     15. (R8 B, optioneel) Maraudon Gizlock-buit, nieuwe rij `{ item = 17719, boss = 13601, role = "FDG_MARA_L5", part =
         "FDGP_PURPLE_SIDE" }` tussen de rijen van 17744 en 17752, enUS FDG_MARA_L5 = "caster/healer (main-hand sword,
         +60 spell power)". Item "Inventor's Focal Sword" (Wowhead Forever tooltip 16 dec; 31.74% drop; CQ 9 dec). Advies
         JA (gemeten, klein); vraagt 7 talen.
     16. (R10 B) Dire Maul King Gordok, nieuwe regel FDG_DIRE_12_D4: "Only players who were there when the king died
         can get the chest's bind-on-pickup loot." (Blizzard-hotfix 7 dec, geciteerd op wowforeverguides 8 dec). Advies JA.
     17. (R10 B) Isalien (encounter 3759) als baas toevoegen? Alleen via de quest (Brazier of Beckoning). Advies NEE. Zo
         ja, alleen D1 "Quest boss: only appears when summoned with the Brazier of Beckoning; not part of a normal clear."
     18. (R10 B) Lord Hel'nurath (encounter 2793) toevoegen? Alleen in het warlock Dreadsteed-ritueel; mechanics alleen
         uit Classic-bronnen. Advies NEE. Zo ja: D1 "Quest boss: only appears in the warlock Dreadsteed ritual in
         Immol'thar's room."
     19. (Sparring 17-12, What to Disenchant-idee 2; ALLEEN tekstvoorstel, pas bouwen na meer metingen + Robs ja) De
         Enchanting-route (`ForeverSkillup*.lua`) zegt nergens dat disenchanten skill geeft (Sparring GEMETEN: grep
         "disenchant" in ForeverSkill*.lua = 0). Concept enUS: "Disenchant your green items too: that can also raise your
         Enchanting skill." Meting tot nu toe (Rob): Brown Linen Robe (groen, req 5) gedisenchant bij Enchanting 40 → 41
         (1 van 1). Nodig: meer metingen (hoe vaak, tot welk niveau). Advies: JA na 3-5 metingen.
     20. (R11 B) Blackrock Spire: Lord Valthalak (encounter 3070, npc 16042) als optionele baas toevoegen. Alleen D1:
         "Optional: only there if a player summons him in The Beast's room, at the end of a long quest chain." (DB2 +
         Wowhead Forever + hotfix 10 dec; tactiek alleen uit Classic-bronnen, dus niet). Advies: mag, lage prio.
         Mor Grayhoof (3761): B zegt niet toevoegen (geen Forever-bron dat je hem kunt oproepen).
     21. (R12 B) Stratholme: Jarien and Sothos als optionele baas (encounter 3760, npc 16101 + extraNpc 16102, part
         FDGP_MAIN_GATE, optional, one; na Balnazzar). D1: "Optional: only for the Dungeon Set 2 quests; summon them in
         Balnazzar's room with the brazier from those quests." Optioneel D2: "Since the 1 December hotfix their loot goes
         to the whole group." (DB2 + 4 gidsen nov-dec; hotfix 1 dec). Geen tip (niet gemeten). Advies: mag, lage prio.
     22. (R12 B) FDG_STRAT_11_D1 preciezer: "Starts as Grand Crusader Dathrohan; at 40% health he turns into the demon
         Balnazzar." (Blizzard-hotfix 9 dec: "always transform when his health reaches 40%"). Huidige zin "partway
         through" is niet onwaar. Advies JA (klein, gemeten).
     (Controleronde rond: R1-R12 klaar, 17 dec.)
   - **Opvolger starten als je vol zit en Sparring er niet is** (Sparring 16-12, voor 17-19 dec): stuur de ingang
     "Master-PC MH 16-12" (session_01AezjgkJij8ZZpArayfGzFx) een verzoek met `mcp__claude-code-remote__send_message`
     (of `SendMessage` naar "Master-PC MH 16-12" als die in ListAgents staat): "Start een opvolger voor Bouwchat …,
     lees NEXT_SESSION blok OPEN VOOR DE OPVOLGER." Eerst handoff bijwerken en pushen. Niet zelf testen of het werkt
     (dat start echt een chat); NIET GEMETEN of het van een lokale chat naar de ingang aankomt — controleer daarna met
     ListAgents of de nieuwe chat draait (geheugen night-handover-verify-new-chat).

✅ **CLIENTNAMEN RAIDGIDS — AF (Bouwchat 16-12 (4))**. Geen release. Verslag + tabel: `docs/forever/RAIDNAMES_2026-12-16.md`.
   - GEMETEN (DB2 SpellName per locale, Forever build 71427; positieve controle 18435 Flammenatem; scratch raidnames.py
     liep alle FDG_ONY/BAR/HY-regels van enUS naast de 5 packs + esMX): Onyxia al goed (spells, plaatsen AreaTable,
     npc 9562/9077). Hyjal: alleen HY_1_D1 Wild Slash + HY_1_D2 Heaven's Wrath nog Engels → zelf gerepareerd.
     Barrow Deeps: 25 spellnamen in bazen 1-8 nog Engels in alle 5 packs → 2 mh-writers (de/fr/ru en es/pt/esMX),
     20 sleutels per taal; esMX 11 nieuwe regels (ForeverClassQuests_esMX.lua, na FDG_BAR_L_SHARD). Tweede meting na
     de bouw: 0 spellnamen meer Engels.
   - Blijven Engels (NIET te meten): bazen- en add-namen; Wowhead Forever deDE geeft "[Sonya Darkhallow]" en
     "[Kathris]" (haken = geen vertaling). Corrupted Tears / Avatar + Spirits of Vengeance: spellnaam ≠ bewezen npc-naam.
     "Blizzard" in ONY_INFO_FIRE en BAR_INFO_UMBRINOTH = het bedrijf.
   - AFGELEID: Stalagmite Upheaval frFR "Soulèvement de stalagmite" (4 van 5 id's; 1320984 zegt "Agitation des
     stalagmites"; welke id de cast is niet gemeten). ru: namen soms verbogen binnen «» (bv. «Снежную бурю»).
   - TESTLIJST "16 dec (raidgids: spellnamen in je eigen taal)".
   - Volgende: dungeons (zelfde werkwijze) — eerst melden bij Sparring.

📥 **OPEN VOOR DE OPVOLGER (Bouwchat 16-12 (3))**:
   1. ✅ AF (zie blok hierboven). **Clientnamen in ALLE raidgids-regels (de/fr/es/pt/ru)** — Sparring 16-12: bevestigde regelbreuk, de vaste ja van
      de controleronde geldt, als hele soort. Eén controle over ALLE `FDG_ONY_*`, `FDG_BAR_*`, `FDG_HY_*` in
      `Locales/ForeverClassQuests_{deDE,frFR,esES,ptBR,ruRU}.lua` (+ esMX-overrides): elke spellnaam/itemnaam = de
      naam van die client, gemeten in DB2 per locale (`run gamedata db2 SpellName ID=<id> --game forever --locale deDE`;
      spell-id's staan in de comments van `Modules/ForeverRaidGuideData.lua` en in `docs/forever/RAIDCHECK_*_B`).
      Voorbeelden die nu nog Engels staan: Arcane Vulnerability, Arcane Orb, Heartbreak, Passion Nova, Shadow Strike.
      Al gemeten vandaag (mh-writer): Prismatic Aegis 1291148, Serrated Barb 1287976, Tiger's Fury, Primal Attraction
      1292375, Arcane Vulnerability 1298674, Shadow Barrage 1305053, Fan of Knives 1292395/6 (id AFGELEID). Bazennamen
      blijven Engels (geen locale-namen gemeten). Eerst een lijst (welke naam, welke regel, gemeten of niet), dan per
      raid één mh-writer. Lint, commit, push. Geen release.
   2. **De 7 nieuwe teksten** — Rob via Sparring 16-12, letterlijk: *"Advies"*. 1-4 GEBOUWD (Bouwchat 16-12 (3)):
      FDG_ONY_L_HEAD (lootrijen 18423 Alliance / 18422 Horde met `side`; ForeverDungeonGuide.lua filtert lootrijen nu
      per factie, net als info-regels), FDG_BAR_7_D4 Ravish (spell 1292465, namen per taal GEMETEN: de Hinreißen, fr
      Capture, es Destruir, pt Devassar, ru Растление), FDG_BAR_8_D4 Avatar (guess), FDG_HY_3_D3 Kathris na Gharalis.
      esMX: eigen regel voor FDG_ONY_L_HEAD (abalorio). TESTLIJST "16 dec (raidgids: vier nieuwe regels)".
      **LATER (Rob: Advies)**: 5 = tier-tokens Kathris/Wild King + Tome of Tranquilizing Shot (eerst item-id's meten);
      6 = eigen bazenkaart Umbrinoth (npc 259913, encounter 3488, 11 spell-id's in RAIDCHECK_BAR_B; loot NIET bevestigd).
      **NEE**: 7 = geen vervanger voor de datumregel FDG_BAR_INFO_UNBEATEN (blijft verborgen).
   3. **Dungeons**: nog niet. Alleen na Sparrings ja.

🔎 **RAIDGIDS CONTROLERONDE 16 DEC (Bouwchat 16-12 (3))** — Rob (via /mhtest): *"inmiddels zal er wel meer info zijn dus
   uitzoeken, dat geld voor elke dungeon en raid"*; Sparring 16-12: eerst de 3 raids, A (mh-research-a) + B (mh-research),
   bevestigde fouten bouwen, nieuwe spelersteksten eerst aan Sparring, dungeons pas na melding. Geen release.
   - Verslagen: `docs/forever/RAIDCHECK_{ONY,HYJ,BAR}_{A,B}_2026-12-16.md` (B wint).
   - **Onyxia GEBOUWD** (A en B eens): FDG_ONY_1_T taunt werkt wél (was "can't be taunted"); FDG_ONY_L2 ring zonder
     getallen (hotfix 14 dec: +40/+8/+6, Blizzard past items nog aan); FDG_ONY_1_D5 guards bevestigd → guess eraf, tekst
     "can come in" (niet elke pull). FDG_ONY_1_D6 Knock Away blijft guess (geen log). 7 talen zelf.
   - **Hyjal GEBOUWD**: 14 sleutels herschreven via mh-writer in 7 talen (INFO_ROUTE, 3_D2, 5_D3, 5_T, 6_T, 7_D3, 8_D2,
     9_D2, 10_T, 11_D2, 11_D4, 11_D5, 13_D4, L_CASTER). Guess eraf: 3_D2, 3_T, 7_D2, 7_D3, 7_T, 11_D5, 12_D3, 12_T; guess
     erbij: 5_D3 (alleen MOB). Encounter-id's 3337-3349 in de data (DB2 build 71427, GEMETEN door B) → ook Time-Lost
     Battalion kan nu een vinkje krijgen (ENCOUNTER_END; of Forever dat stuurt: NIET GEMETEN). Spellnamen per taal
     GEMETEN (Prismatic Aegis 1291148, Serrated Barb 1287976, Tiger's Fury); "Druid of the Claw" Engels (npc niet in DB2).
   - **Barrow Deeps GEBOUWD**: bazen 6-8 + Umbrinoth verslagen 15-16 dec (GEMETEN door A en B: WCL/AWF/UM). Guess eraf:
     INFO_UMBRINOTH_HOW, 3_D4, 5_D4, 6_D1-3, 6_T, 7_D1-3, 7_T, 8_D1, 8_T. Herschreven (mh-writer, 7 talen): INFO_DOOR
     (alleen wie de broche maakt heeft Honored nodig), INFO_UMBRINOTH_HOW (na Sonya: lijk opwekken, praten, gang in),
     6_T, 7_D1, 7_T, 8_D2, 8_D3 (8_D2/8_D3 blijven guess: één kill-gids, UM). Sonya encounter = 3490 (DB2, B).
     Ravus "Torment of the Sayaad" 3485 is AFGELEID → NIET in de data. Spelling Darkhallow GEMETEN. Ronde B kwam niet
     toe aan bazen 1-5 (behalve 2_D1/D3, 3_D1, 5_T: klopt) en INFO_BLACKMAW → die zijn NIET opnieuw nagelopen.
     check_drift nlNL: 2 sleutels gemarkeerd. ⚠️ check_drift ziet de ForeverClassQuests_*-packs niet ("onvertaald").
   - ⚠️ **Open, hele soort** (mh-writer zag het): in de/fr/es/pt/ru staan in OUDERE raidgids-regels nog Engelse
     spellnamen (Arcane Vulnerability, Arcane Orb, Heartbreak, Passion Nova, Shadow Strike …), terwijl de nieuwe regels
     de clientnaam hebben. Tegen de clientnaam-regel. Niet gerepareerd; aparte klus (één dekkingscontrole over alle
     FDG_-regels van de raids).
   - **Nieuwe teksten, wachten op Sparring** (NIET gebouwd): Head of Onyxia (18423/18422, quest in je hoofdstad); Hyjal
     Gharalis-start met parels + Kathris tot 40%; tier-tokens Kathris/Wild King + Tome of Tranquilizing Shot.
   - TESTLIJST "16 dec (raidgids: controleronde Onyxia + Hyjal)".

✅ **DE TWEE KLUSJES VAN DE OPVOLGER — AF (Bouwchat 16-12 (3))**. Geen release.
   1. /mhtest-antwoorden (Rob: *"Controleer die, en je kunt het dan uit de lijst, denk ik."*): GEMETEN via
      `run testlist_ingame read`: 52 goed, 0 fout, 3 overgeslagen (renown, oude punten). 52 regels afgevinkt in
      TESTLIJST.md, `run testlist_ingame` opnieuw gebouwd (630 open). Robs notitie bij Barrow Deeps "8 bazen":
      *"inmiddels zal er wel meer info zijn dus uitzoeken, dat geld voor elke dungeon en raid"* → nieuwe
      onderzoeksvraag, naar Sparring (NIET begonnen; ForeverRaidGuideData.lua r.16 noemde al een controleronde ~17 dec).
      Oude notitie (cf64374e91, geen Goed/Fout): *"ik denk dat ik dit op mijn paladin moet testen ?!?"* — dat punt
      staat niet meer open in de lijst.
   2. Verlopen datum (Rob: *"bijvoorbeeld tot 10 december: deze dungeon of deze raid bekeken"*): GEMETEN één spelertekst,
      FDG_BAR_INFO_UNBEATEN "On 10 December nobody had beaten bosses 6 to 8 yet." (raidgids Barrow Deeps, handwerk-data
      in ForeverRaidGuideData.lua). Verborgen (uit de info-lijst; sleutel blijft in de packs). Bazen 6-8 houden hun
      "Assumption:"-label. ForeverWeek.lua ("This week") leest alles live uit de client (GEMETEN in de kop + code), dus
      daar kan niets verlopen. KEYBLOCK_KEYS_ASK_FMT noemt "9 and 10 December" als gebeurtenis, niet als stand: blijft.
      TESTLIJST "16 dec (raidgids: verlopen datumregel weg)".

🎓 **LEGACY: WELKE PERK EERST (Bouwchat 16-12 (2))** — Rob via Sparring 16-12: *"ja"*. Geen release.
   - Bron: ronde A `docs/forever/LEGACY_ADVIES_A_2026-12-16.md` + ronde B (mh-research Opus, via Sparring): Talented
     vereist Well Rested 5/5 (eerste rang = 6 punten); Talented/Well Rested helpen niet meer vanaf 60 (AFGELEID); reset
     bij de class trainer (DB2-string), prijs NIET bevestigd → niet genoemd; geen gids geeft advies per class/rol.
     ⚠️ Rechtgezet door Sparring 16-12 (ronde B letterlijk): de koppeling Well Rested → Talented en de poort op 5
     punten zijn GEMETEN (DB2 TraitEdge/TraitCond); dat Well Rested daarvoor 5/5 moet zijn is AFGELEID (uit het type
     koppeling; Method 9 okt en allthings.how 11 nov zeggen hetzelfde). Dus NIET bevestigd, zoals LEGACY_VERIFIED r.370
     al zei. De spelerstekst blijft.
   - `ns.ForeverLegacyAdvice()` (ForeverLegacy.lua): alleen als ForeverLegacyNow een regel geeft; perk-namen via
     C_Spell.GetSpellName(1225472 / 1225478 / 1225474, GEMETEN LEGACY_VERIFIED hfst 9), Engels als terugval. Tweede zin
     alleen onder level 60. ForeverOverview: veld `advice` op het legacy-item → Now-kaart (mainHover), rij-tooltip, en
     het Now-rondje (textHover + de secure klik-knop krijgt dezelfde tekst).
   - NIET in het kleine "Do this now"-venster: dat heeft geen tooltip per regel.
   - Teksten FLEGACY_ADVICE_FMT / _LOW_FMT in 7 talen, zelf. TESTLIJST "16 dec (Legacy: welke perk eerst …)".

🔕 **QUIET HELPERS: 3 SCHAKELAARS ERBIJ (Bouwchat 16-12 (2))** — Sparring 16-12, met Robs Discord-belofte aan Samtat
   (12 dec): *"Every line, window and warning has its own switch there."* Geen release.
   - GEMETEN in ForeverOverview.lua (Quiet-lijst): afstandsband (FRANGE_SW), schild-balk (FSHIELD_SW) en de
     rondleidingsvraag (FTOUR_OFFER_SW) stonden er al. Ontbraken: het tank-alarm, het aftelcijfer, en het groepspaneel
     zelf (stond alleen op Dungeons & group, GROUP_SWITCHES). Alle drie toegevoegd na FTOUR_OFFER_SW.
   - Aftelcijfer: `ns.db.foreverPartyCountdown` (nil/true = aan, false = uit); `ns.SetForeverPartyCountdown` geeft de al
     gebouwde vakjes ClearDurationText/SetDurationText (lijst durSlots). Nieuwe teksten FTANKALARM_SW_DESC, FPARTY_DUR_SW,
     FPARTY_DUR_SW_DESC in 7 talen (zelf; de/fr/es/pt/ru-woord voor debuff AFGELEID, niet gemeten in GlobalStrings).
   - TESTLIJST "16 dec (Quiet helpers: drie nieuwe schakelaars)".
   - ✅ Daarmee is de bouwchat KLAAR voor vandaag: geen open bouwklus. Volgende stappen hangen af van Robs tests
     (Legacy-klik, aftelcijfer + colorprobe voor geel/rood, tank-alarm, partyprobe voor idee 2). Legacy-adviesregel:
     wacht op Robs besluit.

🛡️ **TANK-ALARM + PARTYPROBE (Bouwchat 16-12 (2))** — Rob via Sparring 16-12: *"beide ja"*. Legacy-adviesregel NIET
   gebouwd (Rob besliste nog niet). Geen release.
   - GEMETEN (Forever DB2 GlobalStrings 71427, 6 talen): COMBAT_THREAT_DECREASE_2 "Losing Threat" (de Bedrohung sinkt,
     fr Perte de menace, es Perdiendo amenaza, pt Perdendo ameaça, ru Снижение уровня угрозы), _1 "Changed Target!",
     UNIT_NAMEPLATES_THREAT_DISPLAY "Aggro Display" (de Aggroanzeige …), _HEALTHBAR_COLOR "Health Bar Color", TANK
     (de **Schutz**, fr Tank, es/pt Tanque, ru Танк). In de code komen ze uit de client (rawget), Engels als terugval.
   - ForeverThreat.lua: `ns.ForeverIsTank()` (groepsrol TANK, of Warrior richting 3 = Protection AFGELEID uit de
     boomvolgorde, of ForeverStatDef-rol "tank" = Prot Paladin / Feral-beer). Ticker 0,25 s alleen in een gevecht;
     alarm alleen bij een daling op HETZELFDE target (reset bij target-wissel en gevechtsbegin). `ns.db.foreverTankAlarm`
     nil = niet gekozen = uit. `/mh threat alarm [on|off|test|reset]`; test gaat door dezelfde Fire().
   - NewChoices.lua kaart "tankalarm" (bodyFn = uitleg + tip), alleen als tank en nog niet gekozen.
   - `/mh threat partyprobe`: 30 s, vak bovenaan met SetText(naam) per party1-4target; telt name/icon ok/secret/nil per
     fight/calm in `ns.db.foreverPartyTargetProbe`. Secret wordt nooit vergeleken of aan tekst geplakt.
   - NIET gemeten: of het alarm in het echt afgaat (status-dalingen in een dungeon), en of het venster van New choices
     de kaart op een tank laat zien. TESTLIJST "16 dec (tank-alarm + meting doel van groepsleden)".
   - Niet gedaan (optie voor later): een schakelaar in Quiet helpers; nu alleen de kaart en /mh threat alarm.

⏱️ **AFTELCIJFER OP DE DEBUFFRAND (Bouwchat 16-12 (2))** — Party Target Master idee 1, via Sparring 16-12 na Robs
   kleurtest (GEMETEN 16 dec, screenshot dungeon: paars bij curse op Ima en Ragnor; TESTLIJST afgevinkt). Geen release.
   - GEMETEN: het engine-vakje van de rand heeft SetDurationText/SetDurationCooldown/SetDurationBar (Robs
     foreverColorProbe.slotKeys, 15 dec 22:18). Bron (Gethe forever 71427, Blizzard_CustomAuraButton.lua):
     `SetDurationText(fontString, options)`; opties binding / textFormatter / textFormat / textColor {curve, property}.
   - GEBOUWD (ForeverPartyPanel.lua PaintSlot): wit getal met rand (OUTLINE), rechts in de rij op -50 px, op het canvas
     van het vakje (komt en gaat met de rand). Zonder opties = Blizzards standaardformaat; faalt dat, dan nog één keer met
     `{}`. `/mh partytargets check` regel "seconds left on the edge".
   - NIET gebouwd: geel 6 s / rood 3 s. De types van textColor.curve/property en het enum staan niet in de spiegel.
     colorprobe slaat nu `durationInfo` op (methodes van de binding, C_CurveUtil, C_DurationUtil, Enum-namen met
     Duration/Curve/Timer). Daarna kan stap 2.
   - TESTLIJST "16 dec (aftelcijfer op de debuffrand)".
   - Tank-meting 2 (foreverTankProbe 11:43, zelf gelezen): alleen "target" geeft threat (28 van 29 ok; tanking 21 / niet
     7; status 2 komt voor). Elke "is zijn doel ik?" (UnitIsUnit x.."target","player") is secret, ook voor target zelf.
     Advies naar Sparring; niets gebouwd. NIET gemeten: UnitName("partyNtarget").

🖱️ **LEGACY KLIKBAAR IN YOUR PATH (Bouwchat 16-12 (2))** — Rob, letterlijk: *"Kunnen we dat hier ook klikbaar maken, dat
   hij automatisch dat Legacy Points-venster opent?"*; keuze via Sparring 16-12: *"jou advies"* (B + C). Geen release.
   - GEMETEN (Gethe forever, build 71427): LegacyMicroButton → `ToggleLegacySystemUI()` → `ToggleFrame(LegacySystemFrame)`
     (UI-paneel, PortraitFrameTemplate, niet protected). OnShow: geluid, UpdateMicroButtons, punten, talentboom; geen
     actiebalk/EditMode in de 12 .lua-bestanden. NIET gemeten: UIParent.lua (paneelbeheer, 404 in de spiegel).
   - B: `ForeverLegacy.lua` maakt één SecureActionButton (type "click", clickbutton = LegacyMicroButton) op UIParent,
     DIALOG, state driver "[combat] hide; nil". Hij volgt de buitenrand van het Now-rondje + de tekst eronder (OnUpdate
     0,2 s, alleen buiten een gevecht) en heeft de oude tooltip + groene regel FLEGACY_CLICK_FMT. Alleen als de Now-regel
     over Legacy gaat (`ns.ForeverLegacyClickFollow`, aangeroepen uit ForeverOverview.lua FillPath). Geen micro-knop =
     geen klik, tekst blijft. "AnyUp","AnyDown" zoals CharacterForever: of dat één of twee keer schakelt is NIET gemeten
     (`/mh legacy` zegt "opened" of "did not open").
   - C: de "Do this now"-regel krijgt FLEGACY_KEY_FMT ("Or press %s.") met de eigen toets TOGGLELEGACYSYSTEM, alleen als
     er een toets is. Teksten en/nl/de/fr/es/pt/ru, zelf, zonder spelnamen (LEGACY_BUTTON komt van de client); geen itIT.
   - TESTLIJST "16 dec (Legacy klikbaar in Your path)". IDEEEN bovenaan "Open".
   - Het bestand `docs/forever/LEGACY_ADVIES_A_2026-12-16.md` (als het er staat) is van de helper van Sparring 16-12.

✂️ **HANDOFF GESPLITST (Bouwchat 16-12)** — regie meldde 1570 regels (grens 1500). `split_handoff --resplit "## ▶▶▶ 12 dec
   (Bouwchat 12-12) — de stand"`: 668 regels (2 secties vanaf die kop) naar `NEXT_SESSION_ARCHIVE.md`. GEMETEN:
   hier nu 936 regels, archief 29428 (alleen toegevoegd, niets gewist). Geen nieuwere sectie verwees naar die kop (grep).

🏰 **RAIDGIDS BARROW DEEPS: HONORED + UMBRINOTH (Bouwchat 16-12)** — regie/blue-post-wachter 16 dec; Sparring 16-12
   akkoord ("eerst de bron meten"). Geen release.
   - Watchers-rang GEMETEN in Blizzard-data (Forever DB2 build 71427): ItemSparse 277153 Intricate Filigree (nodig voor
     de broche-quest) MinFactionID 2819 = Faction "The Watchers", MinReputation 5 = Honored. FDG_BAR_INFO_DOOR zegt nu
     "Honored" i.p.v. "enough". Rangnaam per client = MH's eerder gemeten FACTION_STANDING_LABEL6 (de Wohlwollend, fr
     Honoré, es/pt Honrado, esMX Honorable, ru Уважение).
   - Umbrinoth GEMETEN: DungeonEncounter 3488 op map 3052, OrderIndex 9000 (Sonya 3490 = 7000). Blizzard-post zelf
     gelezen (Kaivax, forum 2452302, 16 dec): "will not be adjusted … intended to be an optional challenge". Naam per
     client GEMETEN: Umbrinoth in en/de/fr/es/esMX/pt, ru Мраконот. npc-id NIET bekend → geen bazenkaart, maar twee
     info-regels: FDG_BAR_INFO_UMBRINOTH en FDG_BAR_INFO_UMBRINOTH_HOW (guess = true: "verschijnt pas na de achtste
     baas"; bron alleen Wowhead-nieuws + spiegels + DB2-volgorde). 7 talen zelf (itIT valt terug op en). check_drift
     --mark: nlNL gemarkeerd; Forever-packs ziet hij niet ("onvertaald"), zoals eerder. TESTLIJST "16 dec (raidgids …)".
   - Klus 3 (Sparring: alleen uitzoeken): raid-loot ilvl 65 → 68/70/72. GEMETEN: geen MH-tekst of code noemt 65 voor
     raid-loot (grep met positieve controle "ilvl 75" en VaultAdvisor MIN_GEAR_ILVL). Wowhead Forever-tooltip 16 dec:
     Hexcalibur 278661 = ilvl 70, speed 3.40 (past bij de hotfix); Chillhowl's Dominion 279493 = ilvl 75 (klopt met
     het commentaar r.~181). Loot staat NIET in Forever-DB2 ItemSparse (controle 277153 wel). Niets te bouwen.
   - C2 nachtcontrole (`ForeverRaidGuideData.lua` map = 249/3052/2981): vals alarm. GEMETEN: die 3 regels zijn de enige
     `map =` in het bestand en het zijn instance-Map-id's (kop r.13). Advies aan Sparring: het bestand toevoegen aan
     `MAP_IS_INSTANCE` in `tools/data_check.py` (zoals ForeverDungeons.lua op 15 nov). ✅ GEDAAN na Sparrings ja
     (controleronde-vaste-ja). GEMETEN `run data_check --c2`: 0 nakijken, instance 28 → 31, map 77 → 74, controles OK.
   - Daarna: GEEN nieuwe klus (Sparring 16-12). Wacht op Rob.

🧭 **RONDLEIDING MET NEXT, FOREVER (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"Dat wil ik ook. Bedenk
   daar een goed plan voor."* (DropCounter-screenshot), *"forever"*, en *"en over dat ander je advies"* (één keer vanzelf
   vragen). IDEEEN bovenaan "Open", TESTLIJST "16 dec (rondleiding met Next)". Nieuw bestand → HERSTART.
   - `Modules/Tour.lua` = DE motor (geen tweede): `ns.RegisterUITour(id, def)`, `ns.StartTour(id)`, `ns.UITourCheck(id)`;
     stap-velden `open` (tab openen), `frameFn` (1 of 2 frames: kader spant), `title`/`body` als functie, `anchor` ook
     "LEFT" of een functie. Een stap zonder zichtbaar doel valt uit deze run (de teller krimpt mee). Voortgangsbalk +
     TOUR_STEP_FMT "Step N of M". Midnight-tour = "midnight", `ns.StartUITour()` werkt zoals vroeger. ⚠️ Raakt ook
     RETAIL: de oude teller "1 / 5" is nu "Step 1 of 5", en een doel dat bestaat maar verborgen is valt nu uit (eerst
     kreeg het een kader om niets). ✅ In retail getest door Rob 16-12 (TESTLIJST "16 dec (rondleiding met Next)", laatste punt).
   - Forever-toc: + `Locales\StartHere.lua` (de woorden Back/Next/Skip/Done, TOUR_CM_*, stonden alleen in de retail-toc:
     GEMETEN), + `Modules\Tour.lua`, + `Modules\ForeverTour.lua`.
   - `Modules/ForeverTour.lua`: 14 stappen (jij links, de tabs, zoeken, Now-rij, je pad, Your class, Find, Professions,
     Dungeons & group, Keys & macros, Characters, tandwiel/Quiet helpers, groepspaneel als het zichtbaar is, "? Tour").
     Knop "? Tour" in de titelrij links van het tandwiel (ForeverOverview.lua; zoekbalk 70 px smaller). `f.leftCard` toegevoegd.
   - Eenmalige vraag: StaticPopup (YES/NO van de client) bij de eerste opening van het venster, via ns.WhenCalm (niet in
     een gevecht/instance). Per ACCOUNT: `MidnightHelperDB.foreverTourAsked` (datum), gezet zodra de vraag verschijnt.
     De Forever-toc heeft alleen `## SavedVariables: MidnightHelperDB` (GEMETEN r.9), geen per-character-bestand.
     Schakelaar FTOUR_OFFER_SW (`ns.db.foreverTourOffer == false` = nooit). `/mh tour reset` = opnieuw vragen.
   - `/mh tour` (Forever: Forever-tour; retail: de Midnight-tour), `/mh tour check`, `/mh tour reset`; "/mh tour" in de
     spelers-commandolijst (CMDLIST_TOUR).
   - Teksten: en/nl + de/fr/es/pt (Translations2026, eigen blok) + ru (ruRU.lua), zelf, zonder spelnamen. itIT alleen
     de twee gedeelde keys (TOUR_STEP_FMT, CMDLIST_TOUR): Forever heeft geen Italiaanse client (GlobalStrings itIT =
     Engels, GEMETEN 8 en 16 dec), vaste regel; de Forever-only itIT-regels zijn weer weg (Sparring 16-12). NIET GEMETEN:
     of de StaticPopup boven het venster komt (strata opgetild, AFGELEID), en de stappen in het spel.
   - ✅ Daarna GEBOUWD (Sparring 16-12, Rob letterlijk: *"Kunnen we hier ook meters kiezen in plaats van yards?"*):
     afstandsband in meters volgens de routepijl-instelling "Show route distance in meters" (`ns.GetNativeArrowMeters`,
     zoals ForeverTrainer.lua Distance). Geen nieuwe schakelaar. MH rekent om (×0,9144, afgerond) met een eigen tekst
     FRANGE_METERS_FMT in 7 talen, want de client heeft geen meters-GlobalString: deDE SPELL_RANGE "%s m Reichweite"
     plakt alleen "m" op het yard-getal (GEMETEN 71427). Melee/te dichtbij/te ver blijven de client-woorden.
     TESTLIJST "16 dec (afstandsband + schild-balk)", punt Meters.

🧭 **RONDLEIDING: ROBS TEST (Bouwchat 16-12)** — Rob: rondleiding *"op zich goed"*. Twee punten (via Sparring 16-12):
   - YOUR PATH, Rob letterlijk: *"Bij 30 [Bash] en 8 meer kan ik er niet op klikken om te kijken wat er werkelijk meer
     is."* GEMETEN: de hele lijst stond alleen in de tooltip van het level-rondje (ForeverOverview.lua FillNow). Nu:
     `n.textHover` over naam + "+ N more" met dezelfde tooltip (één spell per regel) + klik = trainer-pagina (met Back).
     Op "Now": de afgekapte regel (main.title) heel in de tooltip. Nieuwe key FOV_TIP_NODE_CLICK (en/nl/de/fr/es/pt/ru).
     RONDE 2 (Rob: hover werkt GEMETEN; *"De klik, dat werkt niet."*): textHover is nu een Button (OnClick,
     RegisterForClicks, framelevel +5) en er is `n.iconBtn` over het icoon (spell-tooltip + klik). Oorzaak van de dode
     klik NIET GEMETEN (AFGELEID: een Frame met OnMouseUp). `n.sub` loopt nu door (max. 3 regels). Naar het level
     springen kan de trainer-pagina niet (geen springpunt): gezegd in TESTLIJST.
   - GROEPSPANEEL-STAP, Rob letterlijk: *"Zet hij hem dan automatisch open, of kunnen we dan een voorbeeld ervoor
     maken?"* (Sparrings besluit: tijdelijk open in solo-vorm). ForeverPartyPanel.lua: `preview` (niet opgeslagen) in
     Wanted(); `ns.ForeverPartyPanelPreview(on)` weigert in een gevecht (secure knoppen). Tour.lua: stappen kunnen nu
     `leave` hebben (bij Next/Back/Skip/Escape/einde en na /mh tour check). ForeverTour.lua: de paneel-stap opent de
     preview alleen als het paneel niet al echt staat; FTOUR_PARTY_PREVIEW legt het uit (en/nl/de/fr/es/pt/ru). Geen
     nepspelers of nep-debuffs. TESTLIJST "16 dec (Your path … groepspaneel …)". NIET GEMETEN in het spel.

📦 **AFSTANDSBAND OPTIE A: VAKKEN (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"a"* (B vervalt).
   - ForeverRange.lua Judge: elk antwoord maakt het vak smaller. "Ja" op een grens = dichterbij (hi), "nee" = verder
     (lo). Grenzen: CheckInteractDistance ~10 en ~28 yd (GEMETEN: antwoorden ook in een gevecht) + de max-range van elke
     eigen harmful spell. Een "nee" van een spell met minimum-range telt niet (kan ook te dichtbij zijn); een "ja" van
     zo'n spell telt ook zijn minimum als lo. lo ≥ hi (afronding) → alleen hi. Volgorde: Melee Range → dode zone (zoals
     het was) → vak ("within 10 yd", "10-28 yd", "28-30 yd"; groen als een spell reikt, oranje als alleen de
     afstandscheck) → "Out of range". `/mh distance` print de regel "box: lo to hi yd".
   - Eenheid: FRANGE_YD_FMT = het etiket dat de client zelf voor yards gebruikt (GEMETEN GlobalStrings SPELL_RANGE 71427:
     en "yd"; de/fr/es/pt "m"; ru "м"). Meters (routepijl-instelling): MH rekent om, FRANGE_M_FMT. FRANGE_WITHIN_FMT
     in 7 talen. FRANGE_METERS_FMT is weg (vervangen).
   - `/mh distance items` BLIJFT als alleen-diagnose (B-uitslag in het commentaar; "met item in de tas" blijft NIET
     GEMETEN).

🧪 **AFSTANDSBAND B: PROBE `/mh distance items` (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"ik wil b
   proberen"*. Stap 1 = alleen meten; de band zelf is NIET veranderd. Stap 2 (de echte 5-yd-band) pas na de meting;
   zegt IsItemInRange in een gevecht niets of secret, dan valt B af (Sparring legt Rob dan A voor).
   - Eigen itemlijst, GEMETEN Forever-DB2 71427 (ItemSparse → ItemXItemEffect → ItemEffect.SpellID → SpellMisc.RangeIndex
     → SpellRange): 4370 Large Copper Bomb 15 yd, 4360 Rough Copper Bomb 20 yd, 4358 Rough Dynamite 30 yd, 1251 Linen
     Bandage 15 yd (vriendelijk item = controle). Ook gevonden: 4365 Coarse Dynamite 30, 4374 Small Bronze Bomb 20,
     6451 Heavy Silk Bandage 15. Alleen 15/20/30 dus; voor 5-yd-stappen zijn meer items nodig (later, na de meting).
   - Probe (ForeverRange.lua ItemProbe): per item IsItemInRange(target) true/false/geen antwoord/secret, GetItemCount,
     IsItemDataCachedByID (vraagt het laden aan), plus CheckInteractDistance ter vergelijking. SV
     `foreverRangeItemProbe.inFight / outOfFight`. TESTLIJST "16 dec (afstandsband B: meting met items)".
   - NIET GEMETEN: of het item in je tas moet zitten, en of een bom (op een plek gegooid) voor een unit antwoordt.
   - ✅ UITSLAG (Rob in het spel 16 dec 09:11, SV gelezen door Sparring en door mij): alle 4 items "no answer" (nil),
     in bags 0, data loaded true, zowel buiten (ver weg) als IN een gevecht (binnen ~10 yd: de bommen hadden true
     moeten zijn). AFGELEID: zonder item in de tas geen antwoord. Met item in de tas: NIET GEMETEN. Dan werkt B alleen
     voor wie zulke items bij zich heeft. Niets gebouwd; Rob kiest via Sparring: A, of eerst een meting mét item.

❓ **AFSTANDSBAND: EERST VRAGEN, DAN AAN (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"Ja, daar ben ik het
   mee eens. Als die maar wel bij nieuwe gebruikers eerst gevraagd wordt: wil je het hebben, ja of nee?"*
   - NewChoices.lua: kaart id "distanceband" (head FRANGE_SW, body NEWC_RANGE_BODY, On/Off = ns.SetForeverRange). Geldt
     alleen als `ns.db.foreverRange == nil` (nog niets gekozen; ook bestaande spelers). Tot de keuze: uit. Eén keer per
     account (newChoicesSeen), wacht op WhenCalm zoals alle kaarten.
   - Volgorde: New choices komt bij het inloggen; de rondleidingsvraag wacht tot dat venster dicht is (ForeverTour.lua
     NewChoicesOpen + OnHide). Andersom wacht New choices zolang de rondleidingsvraag of de rondleiding loopt
     (`ns.ForeverTourBusy` in OtherQuestionOpen). Nooit tegelijk.
   - `/mh distance reset` = weer "niet gekozen" (testen: daarna `/mh new`). NEWC_RANGE_BODY in en/nl/de/fr/es/pt/ru.
   - NIET GEMETEN in het spel.

📐 **AFSTANDSBAND: ROBS TEST + WAAROM IN STAPPEN (Bouwchat 16-12, alleen uitgezocht)** — Rob via Sparring 16-12,
   letterlijk: *"buitenom en in gevecht afstands meting, maar volgens mij per 5 yards"*. TESTLIJST afgevinkt.
   - GEMETEN (Robs Forever-SV `foreverRangeProbe`, Druid, 16 dec 08:50 buiten / 08:51 in een gevecht, "Outraged
     Pillager"): IsSpellInRange en CheckInteractDistance(3/4) geven OOK in een gevecht gewone true/false. Zijn edges:
     melee-spells (0 yd: Claw/Bash/Growl/Ferocious Bite false, War Stomp/Demoralizing Roar geen antwoord), Feral Charge
     (Bear) 8-25, Entangling Roots 0-30, Soothe Animal 0-40 (geen antwoord: alleen op beesten), CID 3 ~10, CID 4 ~28.
     Getoond beide keren "30 yd range" (CID 3 zei in het gevecht al true = binnen ~10 yd).
   - Waarom stappen: de band toont alleen de KLEINSTE spell-range waar je binnen zit. Voor deze Druid dus "30 yd range"
     van 5 tot 30 yd; CID 3 (~10) en 4 (~28) worden gemeten maar alleen gebruikt voor de dode zone / als terugval.
   - Fijner kan op twee manieren (Sparring legt Rob de keuze voor): A) zonder nieuwe data een vak "10-28 yd" uit wat we
     al meten; B) vaste items met een bekende range via C_Item.IsItemInRange (MageKit's idee; hun itemlijst is ARR, dus
     eigen lijst uit Forever-DB2). Forever API-docs: IsItemInRange heeft alleen `SecretArguments = "AllowedWhenUntainted"`,
     geen SecretReturns. Of hij op een vijand IN een gevecht antwoordt: NIET GEMETEN (eerst één probe in het spel).

📏 **AFSTANDSBAND + SCHILD-BALK (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"ja doe maar"* (ideeën uit
   MageKit v1.6.6, All Rights Reserved: alleen het idee). Beide nieuw (HERSTART), Stille helpers, standaard UIT
   (Sparrings voorstel; Rob kiest na zijn test). IDEEEN bovenaan "Open", TESTLIJST "16 dec (afstandsband + schild-balk)".
   - `Modules/ForeverRange.lua`: je eigen harmful spells met een bereik uit het spellbook (C_SpellBook + C_Spell.GetSpellInfo
     min/maxRange), per spell C_Spell.IsSpellInRange; plus CheckInteractDistance 3 (~10 yd) en 4 (~28 yd). Woorden uit
     de client (GlobalStrings GEMETEN 71427: SPELL_RANGE, MELEE_RANGE, ERR_OUT_OF_RANGE, SPELL_FAILED_TOO_CLOSE).
     `/mh distance [test|on|off]`; SV `foreverRangeProbe` (in / buiten een gevecht).
   - `Modules/ForeverShield.lua`: schilden GEMETEN (DB2 71427, SkillLineAbility + SpellMisc/SpellDuration): PW:S 10 ranks
     30 s, Ice Barrier 4 / Mana Shield 6 = 60 s, Fire Ward 5 / Frost Ward 5 / Shadow Ward 4 = 30 s. Start op je eigen
     cast (UNIT_SPELLCAST_SUCCEEDED; PW:S alleen als UNIT_SPELLCAST_SENT jou noemde); buiten een gevecht leest hij de
     buff (echte eindtijd, weg = balk weg). In een gevecht: eigen buffs onleesbaar (GEMETEN 2 dec), dus de klok beslist.
     Hoeveelheid: UnitGetTotalAbsorbs = `SecretReturns = true` (Forever API-docs, Gethe forever 71427, gelezen) →
     alleen aan SetText gegeven, nooit vergeleken. `/mh shield [test|on|off]`; SV `foreverShieldProbe`.
   - API-feiten (Gethe/wow-ui-source forever 1.60.1 (71427), gelezen 16 dec): IsSpellInRange, GetSpellInfo,
     IsSpellHarmful, C_SpellBook-functies en C_Item.IsItemInRange hebben géén SecretReturns; GetPlayerAuraBySpellID
     heeft SecretWhenUnitAuraRestricted + RequiresNonSecretAura; CheckInteractDistance staat niet in de docs.
   - NIET GEMETEN in het spel: of IsSpellInRange/CheckInteractDistance op een vijand in een gevecht antwoorden; of
     UNIT_SPELLCAST_SENT de doelnaam leesbaar geeft; of de geheime hoeveelheid op de tekst mag. Voidwalker's Sacrifice
     niet meegenomen (pet-spell, aura niet gemeten).

📦 **WAYLAID CRATES + MAGE STUDY: TESTS TERUG (Bouwchat 16-12)** — Rob via Sparring 16-12, letterlijk: *"ik volg je
   advies"* (nu testen; goed = site mag). De 11 punten uit TESTLIJST_ARCHIEF (21 nov, "vervallen, niet getest") staan
   nu in TESTLIJST "16 dec (Forever: Waylaid Crates en mage Study …)". Eerst in de code nagekeken (GEMETEN 16 dec):
   `/mh crates` en `crates test` (ForeverCrates.lua r.481-531, Core.lua r.4933), tooltipregels FCRATE_*, Find → In town
   "Deliver crates" en "Library (Study)" (ForeverVendors.lua r.64), Quiet helpers FCRATE_SW (ForeverOverview.lua
   r.1484), Comprehension-kaartje (ForeverProfGuide.lua r.233-242), Study-tooltip (r.144-154), Do this now
   FDONOW_STUDY_READY_FMT (ForeverDoNow.lua r.633). SITE_SEIN "21 nov Waylaid Crates": "Mag op de site: na Robs test
   (16 dec)". Geen release.
   - Party Target Master (Sparring 16-12): Rob koos idee 1 = aftelcijfer op de debuffrand van het groepspaneel. Bouwen
     pas NA Robs kleur-test bij een echte poison. Idee 2 (doel van een groepslid) pas na tank-meting 2. Nu niets. Hyjal-tokens en idee 9 B staan op "later", door Rob nog
     niet gestart.

## ▶▶▶ 15 dec (Bouwchat 15-12) — de stand

✏️ **DRIE KLEINE SPELTIPS-PUNTEN AF (Bouwchat 15-12 (2))** — punt 4 van de rij (Sparring 15-12; controleronde-vaste-ja:
   alleen wat al GEMETEN was, ronde B-advies gevolgd). Quiz raakt het niet: die gebruikt alleen S1-S5 en AOE (GEMETEN,
   PlayCards.lua r.657-661).
   - Prot 66 HERO1: "lights up" → "its button turns into {SPELL:427453} for 20 seconds" (ronde B 66 r.130-141: 427441
     aura 332 → 427453, duur 20 s, GEMETEN). Naam nu via de client in alle talen.
   - Ret 70 W4: "With the talent {SPELL:231663}, {SPELL:20271} also makes…" (Greater Judgment = talent, def 107595,
     GEMETEN in ronde B 70; of elke build hem neemt blijft NIET GEMETEN, daarom de zin met "talent").
   - Unholy 252 HERO1: "With {SPELL:444040}, {SPELL:42650} calls all 4 at once, so keep it together with
     {SPELL:1233448} as above." Apocalypse Now-tekst GEMETEN (ronde B 251 r.55); 42650 en 444040 zijn talenten
     (TraitDefinition 101335 en 122650, GEMETEN vandaag; controle 279302 = 101238 raakte ook).
   - en/nl + de/fr/es/pt/it (Translations2026) + ru + esMX (2 regels) zelf vertaald; check_drift --mark (21 regels).
     TESTLIJST "15 dec (speltips: drie kleine zinnen)".
   - "Bubbling Cauldron" (243855) OPGELOST: geen nieuwe fout, maar een TERUGGEKEERDE. 87f3802 (10 dec) had 243855 → Toron
     Rockhoof en 13219 → Jekyll Flandring met de hand in het gegenereerde bestand gezet; de `--emit` van 15 dec zette
     Zygors oude namen terug (de vangst-regel hieronder las het dus andersom). GEMETEN 15 dec, Wowhead Forever-tooltip:
     243855 = Toron Rockhoof, Blacksmithing Supplies, 69,47.4; 13219 = Jekyll Flandring, Frostwolf Supply Officer.
     `tools/forever_repair.py`: Wowheads naam wint nu van Zygor; een verschil komt in de uitvoer en in het rij-commentaar
     ("Zygor says …"). Hele soort: 353 rijen, precies 2 verschillen (die twee). Opnieuw gegenereerd. Robs test van
     10 dec (Notion "twee verkeerde npc-namen") geldt weer.

🎨 **KLEUR PER DEBUFFTYPE OP HET FOREVER-GROEPSPANEEL — GEBOUWD (Bouwchat 15-12 (2))** — punt 1 van de rij hieronder.
   - Bron (GEMETEN, gelezen 15 dec): `Blizzard_CustomAuraButton.lua` in Gethe/wow-ui-source, branch `live`.
     `AddDispelTypeTexture(texture, options)`, geen return; options via
     `C_AuraContainerUtil.ProcessCustomAuraButtonDispelTypeTextureOptions` (AuraContainerUtilDocumentation.lua):
     showWhenHarmful, showWithoutDispelType, style (enum CustomAuraButtonDispelTypeTextureStyle: 0 Border,
     1 BorderWithIcon, 2 Icon, 3 PreserveAsset, 4 CustomAsset), customDispelColorMap (sleutel = dispelName of "None";
     toegepast met `color:GetRGBA()`). De engine doet zelf Show/Hide en SetVertexColor per aura, ook in een gevecht.
     Ook: `SetDispelTypeText(fontString, options)` (+ customDispelTextMap) bestaat; NIET gebruikt.
   - `ForeverPartyPanel.lua` PaintSlot: de waas en de 4 randstukken zijn nu wit en gaan via `TakeDispelColour` naar de
     engine (style PreserveAsset + eigen kleurenkaart DT_BAR / DT_WASH; poison groen, curse paars, disease bruin, magic
     blauw, None/Bleed rood). Ladder: met kaart → zonder kaart (Blizzards eigen tinten) → oude vaste rode kleur.
     showWithoutDispelType = true, zodat iets zonder type rood blijft (zoals vroeger).
   - `/mh partytargets check`: nieuwe regel "colour per type" (hoeveel stukken MH-kleur / Blizzard-kleur / rood).
   - NIET GEMETEN: of de Forever-client dezelfde Blizzard_CustomAuraButton-code heeft als retail live (colorprobe zag de
     methodes op het slot, dus AFGELEID ja); of CreateColor-objecten door de optie-check komen (anders valt hij terug
     op Blizzards tinten). Een debuff nabootsen kan niet (de engine maakt die toestand). TESTLIJST "15 dec (kleur per
     debuff: gebouwd)". De colorprobe blijft staan. Geen release.

⏭️ **VOOR DE OPVOLGER (Bouwchat 15-12 (2)) — DE RIJ** (Bouwchat 15-12 wisselt om de context; alles gepusht t/m de commit
   die dit blok bevat; geen release).
   1. ✅ GEBOUWD door Bouwchat 15-12 (2), zie het 🎨-blok hierboven; wacht op Robs test.
      **Kleur per debufftype op het Forever-groepspaneel** (Rob: *"A+ kleur"*; Sparring 15-12 gaf de opdracht). Uitslag
      colorprobe (GEMETEN, SV foreverColorProbe 22:18:40, via Sparring): GEEN filter per type (|POISON, |CURSE, |DISEASE,
      |MAGIC ongeldig; geldig: HARMFUL, |RAID, |RAID_PLAYER_DISPELLABLE, |DISPELLABLE, |RAID_IN_COMBAT, |CROWD_CONTROL,
      |IMPORTANT). Tellen zegt niets (pool, IsShown secret). MAAR het rode-rand-slot heeft de methodes
      AddDispelTypeTexture, GetDispelTypeTexture, GetDispelTypeTextureCount, ClearDispelTypeTextures, GetDispelTypeText,
      ClearDispelTypeText (+ Icon/SpellName/Duration-regio's). AFGELEID: de engine kan zelf het type tonen. Bouw: in
      `PaintSlot` (ForeverPartyPanel.lua) per slot een DispelTypeTexture (evt. icoon) via die methodes, zodat poison
      groen / curse paars enz. door de engine getekend wordt, ook in een gevecht. EERST de signatuur van
      AddDispelTypeTexture vinden (Blizzard_AuraContainer in wow-ui-source, Forever- of retail-tak; let op: Grep in de
      Forever-Interface-map liep vast, zet een smaller pad). Niet te vinden → één kleine probe. Diagnose in `/mh
      partytargets check`. TESTLIJST: Rob met een poison op zich, solo-paneel aan. De colorprobe mag blijven of weg.
   2. Wacht op Rob: tank-alarm meting 2 (`/mh threat tankprobe` v2, als tank in een dungeon).
   3. Te testen door Rob (TESTLIJST 15 dec): pop-ups in een gevecht, repair-pijl, Faerie Fire-/kat-regels, dispel
      vanuit Cat Form, groepspaneel solo + rechtsklik poison/Shift curse.
   4. ✅ Unholy/Prot/Ret AF en "Bubbling Cauldron" (243855) opgelost (zie ✏️ hierboven). Was: vangst "Bubbling Cauldron" (243855)
      in de repair-lijst.

👥 **FOREVER GROEPSPANEEL: OOK ALLEEN + SLIMME RECHTSKLIK (Bouwchat 15-12)** — Rob via Sparring 15-12 (zie IDEEEN).
   - `ForeverPartyPanel.lua`: `ns.db.foreverPartyPanelSolo` (standaard uit); Wanted() laat solo toe (één rij,
     MemberCount = 1). `/mh partytargets solo` (Core.lua; zet ook het paneel zelf aan), instelling
     `mh_foreverPartyPanelSolo` (SettingsDefs.lua). NIET op de groepskaart van het overzicht (GROUP_SWITCHES): of een
     derde schakelaar daar past is niet gemeten.
   - Rechtsklik, ronde 2 (Rob via Sparring 15-12, letterlijk: *"A+ kleur"*): de twee-regels-macro (SMART_RIGHT) is weer
     WEG. Rob GEMETEN in Cat Form, solo, alleen poison: Forever castte Remove Curse zonder curse (GCD), de poison-regel
     kwam niet. Ook GEMETEN: een dispel haalt je zelf uit Cat Form (auto-unshift, dus ook formDispel klopt). Nu: Druid
     DISPELS omgedraaid → rechtsklik = Abolish/Cure Poison, Shift+rechtsklik = Remove Curse. Andere classes ongewijzigd.
   - KLEUR per debufftype (het "+ kleur"-deel): toen NIET gebouwd; later WEL (15 dec, IDEEEN "A+ kleur"; 19 dec
     rechtgezet, GEMETEN: `customDispelColorMap` in ForeverPartyPanel.lua r.180). Auras lezen in een gevecht is geweigerd (GEMETEN 12 nov);
     of Blizzards AuraContainer per type kan filteren of kleuren, is NIET bekend (geen lokale bron gevonden). Aan Sparring
     voorgelegd; Sparring koos optie 1 (meting eerst). GEBOUWD: `/mh partytargets colorprobe` (ForeverPartyPanel.lua,
     Core.lua). Test met AuraUtil.IsValidFilterString 14 filters (controles: HARMFUL en HARMFUL|RAID geldig,
     HARMFUL|NOT_A_REAL_TOKEN_XYZ ongeldig), bouwt buiten een gevecht per geldig filter een onzichtbare testcontainer op
     "player" en telt zichtbare slots, plus de sleutels van container (+ metatable) en van het eerste rode-rand-slot. SV
     `foreverColorProbe`, één chatregel. TESTLIJST "15 dec (kleur per debuff: meting)". Kleur zelf: wacht op de uitslag.
   - 🐞 GEFIKST (Rob's BugSack, eerste run): r.579 "attempt to compare … secret boolean" in CpShown. GEMETEN: IsShown van
     een engine-aura-slot (Blizzard_AuraContainerFrameProviders.lua:184) is SECRET, ook BUITEN een gevecht (Rob's eerste
     run, via Sparring). Tellen via IsShown kan dus nooit; de chatregel noemt nu het aantal slot-frames (kids, leesbaar).
     Nu: issecretvalue → apart
     geteld, `shown[f] = { shown, secret, kids }`, en elke box in pcall zodat de rest van de probe doorloopt.
     Dekkingscontrole: de overige IsShown in dit bestand en ForeverThreat gaan over MH's eigen frames (geen engine-slots;
     niet-secret AFGELEID).
   - `/mh partytargets check` toont solo aan/uit en de echte type2/spell2 van jouw rij.
   - GEMETEN: MH zelf toont in Forever solo niets bij een poison (alleen het paneel leest HARMFUL; grep). Wat Rob "ziet als
     ik een poison op me heb" is dus AFGELEID Blizzards eigen debuff-icoon.
   - Teksten: FPARTY_SOLO_ON/OFF, SET_FOREVER_PARTY_SOLO_TITLE/DESC; en/nl + de/fr/es/pt (Translations2026) + ru, zelf,
     zonder spellnamen in de vertalingen (clientnamen niet gemeten).

💧 **DRUID: DISPEL VANUIT CAT/BEAR IN ÉÉN DRUK (Bouwchat 15-12)** — Rob via Sparring 15-12, letterlijk: *"als ik in katvorm
   ben en ik wil mezelf even snel dispellen, dan moet ik eerst uit katvorm gaan, dan ook weer terug in katvorm gaan.
   kunnen we dat beter maken ?"* Sparring-advies gevolgd.
   - `ForeverBlock.lua` BodyRaw: nieuw `def.formDispel = true`. In een bewaakte vorm zonder eigen spell op die toets:
     `[bonusbar:…,@mouseover,help,nodead]`, `[bonusbar:…,help,nodead]`, `[bonusbar:…,@player]` + de base-dispel. Geen
     castsequence terug (anders dan formHeal). SKIP_FIELD + ForeverTrainer slaan het veld over.
   - `ForeverBlock_Druid.lua`: oud blok SHIFT-V (Remove Curse) en SHIFT-C (poison); 12×4 CTRL-E (curse) en SHIFT-Q
     (poison; de beer houdt Challenging Roar). GEMETEN in de class_check-dump: ~200 tekens, en bij SHIFT-Q
     "[bonusbar:3] Challenging Roar; [bonusbar:1/2,@mouseover,help,nodead] Abolish Poison; …".
   - ForeverHowToPlay: eigen Druid-regels FHOWTO_EARLY_POISON_DRUID_FMT (niet in Bear Form) en _CURSE_DRUID_FMT, nu ook
     in een vorm ("one press leaves the form. Your form key brings you back."). 7 talen zelf. De gedeelde
     POISON/CURSE-sleutels van andere classes bleven gelijk.
   - AFGELEID (niet gemeten): dat Forever ook bij een dispel zelf de vorm verlaat (bij Rejuvenation wel GEMETEN door Rob).
     TESTLIJST "15 dec (Druid: dispel vanuit Cat Form in één druk)". class_check 0 FOUT. Geen release.

🐱 **DRUID KAT: FAERIE FIRE-TIP RUIMER (Bouwchat 15-12)** — Rob via Sparring 15-12, letterlijk: *"Overigens, ik gebruik hem
   wel, maar dan gewoon wanneer ik uit Prowl ben, dus misschien is dat een handige tip voor erin."* FHOWTO_EARLY_FF_CAT_FMT
   (ForeverHowToPlay.lua r.2849): "whenever you are not in Prowl, for example right after your opener. Not during Prowl:
   it breaks Prowl." en/nl + de/fr/es/pt/ru zelf (ForeverClassQuests_<taal>.lua, dezelfde woorden als ervoor; itIT valt
   terug op en). check_drift --mark: alleen nlNL gemarkeerd; de Forever-packs ziet check_drift niet ("onvertaald"),
   zoals eerder. TESTLIJST "15 dec (Druid kat: Faerie Fire-tip + regel voor 2+ vijanden)".
   - Tweede kat-regel (Sparring 15-12, controleronde-vaste-ja; Rob vroeg: *"En vanaf wanneer kan je in katvorm eigenlijk
     een beetje goed damage doen aan meerdere vijanden?"*; ronde A + B eens: nooit, Swipe is alleen Bear, mask 144, DB2
     71427; verslagen `Tools\verhuizing\kat_aoe_{A,B}_2026-12-15.md`): nieuwe situatieregel `{ "Swipe",
     "FHOWTO_EARLY_CAT_AOE_FMT", form = "cat" }` (ForeverHowToPlay.lua, na Dash), alleen als Swipe geleerd is. Toets via
     KeyOfMap = 4 (AFGELEID, in het spel nameten). Bear Form Ctrl-1 staat NIET in de tekst (geen toets-lookup voor een
     vorm hier). 7 talen zelf (zelfde vormnamen als de packs; esMX gelijk aan esES, gemeten). Releasepoort class-teksten
     geldt.

🔧 **FOREVER REPAIR-PIJL: 6 NPC'S ERUIT (Bouwchat 15-12)** — bug van Rob in het spel (Sergeant Ba'sha, Orgrimmar, kan
   niet repareren; via Sparring 15-12). IDEEEN bovenaan "Open", TESTLIJST "15 dec (repair-pijl: geen Ba'sha meer)".
   - `tools/forever_repair.py`: `SKIP_NPCS = {npc: (naam, reden)}`, met positieve controle (6 van 6 gevonden in Zygors
     blok; een oude id wordt gemeld). Gegenereerd: 359 → 353 rijen + `ns.FOREVER_REPAIR_SKIPPED`. `/mh vendor check`
     (ForeverVendors.lua) toont die lijst met de reden.
   - Weg (ronde A + B eens): 12799, 12805, 11278, 240568, 242954, 235164. Onzeker en BLIJVEN staan: 2404 Verringtan,
     Pyrewood 3528/3530/3532, kwartiermeesters 222684-222687. Rob test Kyleen/Verringtan als hij er langskomt.
   - Vangst bij het opnieuw genereren (verse Wowhead-tooltips): 13219 heet nu "Jorek Ironside" (was "Jekyll
     Flandring"), 243855 "Bubbling Cauldron" (was "Toron Rockhoof", tag Blacksmithing Supplies, map 2482): VERDACHT, niet
     nagekeken. ✅ Later dezelfde dag opgelost: andersom gelezen, Zygor zette de oude foute namen terug (zie ✏️ bovenaan). 275622 Kerta the Bold: "Wowhead has no spawns" (was agrees). NIET aangepast.
   - Vervangers in Orgrimmar die wél repareren volgens Fextralife (Lady Palanseer, Sergeant Thunderhorn) staan NIET in
     Zygors lijst (GEMETEN, grep). MH voegt ze vanzelf toe zodra iemand er een vendorvenster opent.

🛡️ **TANK-ALARM (idee 1) — UITSLAG 2 VAN DE PROBE (via Sparring 15-12; niets bouwen)** — GEMETEN in Forever-SV
   `foreverTankProbe`: Rob als DPS in een dungeon (party), 15 dec 09:17-09:18, 30 ticks: plates 393, attackable 273,
   inCombat 40; threat secret 28 / nil 245 / ok 0; target ok 0 / secret 23 / none 250. Uitslag 1 (wereld, solo, beer =
   tank): target ok 38 (allemaal "= you"), secret 0.
   - AFGELEID: valt een mob iemand ANDERS aan (hier de tank), dan is UnitIsUnit(plate-target, "player") secret. In de
     wereld was "= you" wel leesbaar. "Secret" zou dus zelf het signaal "niet jij" kunnen zijn. NIET bewezen.
   - Nodig: één meting als TANK in een dungeon (blijft "= you" leesbaar, en wordt het secret als een mob wegloopt?).
     Sparring vraagt Rob die meting. Tot dan wacht idee 1.
   - UITSLAG 3 (als tank, dungeon, 09:25, GEMETEN): nameplateN target secret 85 / ok 0, threat secret 83 / nil 83.
   - WEL leesbaar (Rob zag het, via Sparring): balkjes in de MH-threatmeter in een Forever-dungeon, nadat hij
     Details_TinyThreat uitzette. Dus UnitDetailedThreatSituation(u, "target") werkt daar. AFGELEID: het secret zit op
     de nameplate-tokens, niet op threat zelf.
   - Mogelijke volgende meting (wacht op Robs A/B): dezelfde vraag via target, focus, mouseover, targettarget en
     party1-4target.
   - ✅ Rob koos A, via Sparring 15-12, letterlijk: *"voor de volgende keer 2a"*. GEBOUWD (Bouwchat 15-12):
     `/mh threat tankprobe` (ForeverThreat.lua) meet nu óók per tick, per token (target, focus, mouseover, targettarget,
     party1-4target): threat ok/secret/nil/error (+ tanking) en target ok/secret/none/error (+ "= you"), max 60 samples
     in `foreverTankProbe.tokenSamples`, plus UnitThreatSituation("player") in `.overall`. `version = 2` in de SV. Chat:
     één regel per gezien token. Raid-tokens niet meegenomen. Rob meet de volgende keer dat hij tankt (TESTLIJST "15 dec
     (tank-alarm meting 2)"); Sparring leest de SV. Niets aan het alarm zelf gebouwd.
   - Voor later (Rob beslist): OtherMeter() kijkt alleen of een andere meter-addon GELADEN is, niet of zijn venster
     zichtbaar is. TinyThreat stond aan zonder open venster, en MH week toch opzij.

🛑 **GEEN POP-UPS IN EEN GEVECHT — GEBOUWD (Bouwchat 15-12)** — Rob via Sparring 15-12, letterlijk: *"doe maar alleen 1"*
   en daarna *"B met rare toast als je die hebt aangezet"*. IDEEEN bovenaan "Open", TESTLIJST "15 dec (geen pop-ups in
   een gevecht)", SITE_SEIN 15 dec. Geen release.
   - GEMETEN vóór de bouw (helper-sweep, de hoofdpunten zelf nagegrept met een positieve controle in Calm.lua): zonder
     gevecht-check waren MidnightToast, BriefNotice, VaultReminder en Retrospective (automatisch openen van Death Recap).
   - `Calm.lua`: nieuw `ns.AfterFight(key, fn, why)` en `ns.MHInFight()`. Wacht ALLEEN op PLAYER_REGEN_ENABLED (niet op
     het verlaten van een instance, anders dan WhenCalm), zodat meldingen in een dungeon tussen de pulls nog komen. Zelfde
     sleutelregel: een nieuwere oproep met dezelfde sleutel vervangt de wachtende. `/mh calm` toont ook wat op het einde
     van een gevecht wacht; `/mh calm toast` stuurt een testtoast door de gewone deur (Core.lua).
   - `MidnightToast.lua` ShowNextMidnightToast: in een gevecht blijft de rij staan en loopt na het gevecht verder; alleen
     een spec met `duringFight` mag (springt voor). `Rares.lua` zet `duringFight` op de rare-toast. `mh_rareAlert` staat
     standaard AAN (GEMETEN, SettingsDefs.lua r.245 `s.enabled ~= false`, r.994) → voor de meeste spelers komt de rare in
     een gevecht dus gewoon. Gemeld aan Sparring.
   - `BriefNotice.lua`, `VaultReminder.lua` (popupDone pas gezet als hij echt toont), `Retrospective.lua` (alleen het
     automatisch openen van Blizzards recap + de vraag daarna; de dood-toast liep al via de toast-motor). Dat je na je dood
     meestal al uit het gevecht bent: AFGELEID, niet gemeten.
   - Zin: FIGHT_PROMISE (Midnight, met rare-melding) en FIGHT_PROMISE_F (Forever, met pull-lampje) als tweede regel onder
     SET_ALL_INTRO (SettingsPage.lua) en FOV_Q_INTRO (ForeverOverview.lua; de lijst schuift mee, r.5055). en/nl zelf, de
     rest via mh-writer (Translations2026.lua + ruRU.lua; esMX niet nodig), onze eigen vertaling. check_drift 0, --mark
     gedaan. Te checken: itIT "luce di pull" is zelf bedacht (geen itIT Forever-pack); deDE gebruikt "seltenem Gegner"
     (SETTINGS_RARE_ALERT), terwijl SET_LAUNCH_TEST_RARE "Rare-Meldung" zegt. CURSEFORGE_DESCRIPTION.md r.8-9: Rob plakt die zelf op CurseForge (pas bij de volgende release).
   - NIET gedekt (bewust, combat-hulp): waarschuwingen (FireAccessibleAlert), threat, pull-lampje, baasknopje,
     ontbrekende buff. Level-up-vuurwerk wacht al (GEMETEN, LevelUpFireworks.lua r.145 ns.WhenCalm). Niet nagelopen door
     de sweep: o.a. DelveBossCard-trigger, KeyBlock reload/switch-vraag, CraftShopping-vraag (trigger onbekend).

🕰️ **FOREVER 71427: DB2-VERGELIJKING AF — RAAKT ONS NIET** (punt 2 van "VOOR MORGEN (15 dec)"). Wago had hem op 15 dec
   wel (GEMETEN, `run gamedata builds`: wowf 1.60.1.71427, 14 dec 18:41). De API-wachter deed vannacht al
   SkillRaceClassInfo, SpellShapeshiftForm en ItemDamageTwoHand t/m ilvl 89 (API_WATCH.md [2026-12-15]). Ik deed de rest,
   hele CSV's 71346 vs 71427, met positieve controle (één veranderde cel per tabel wordt gezien). GEMETEN:
   - Identiek (zelfde md5): ChrClasses, ItemDamageOneHand, ItemDamageTwoHand (alle 100 rijen), Talent (432), TalentTab
     (27), SkillRaceClassInfo, SpellShapeshiftForm, SkillLine, SkillLineAbility.
   - SpellEquippedItems: 7 rijen erbij (monster-spells 1299876-1308857, o.a. Rupture, Shoot, Mortal Strike). 0 in MH.
   - SpellLevels: 100 rijen erbij (spells 1250468-1335347, vooral monsters/bazen) + 3 veranderd: 17288 Balnazzar
     Transform (lvl 30 → 0), 24905 **Moonkin Form (Passive)** (Base/SpellLevel 40 → 0), 1288972 Enrage (1 → 0).
     Van de nieuwe staat alleen 1291088 Boulder Toss in MH (ForeverRaidGuideData.lua r.223, als id in een
     commentaar; alleen een rij erbij, niets veranderd).
   - Moonkin: MH zegt "Moonkin Form is a talent, 40 at the earliest" (ForeverHowToPlay.lua r.125/533/547, ForeverMacros
     r.872 level = 40). De hoofdspell 24858 en de Talent-tabel bewogen NIET (GEMETEN). Dat 24905 = alleen de passieve
     aura en de zin dus klopt: AFGELEID. Niets aangepast.
   - Scripts: scratchpad `forever_diff.py` en `forever_diff2.py` (niet in de repo).
   - Klasse-tuning onderhoud 15/16 dec (Warrior, Paladin, Priest, Shaman): NIET in deze build te zien (server-kant);
     de wachters lezen de hotfix-artikelen.

## ▶▶▶ 14 dec (Bouwchat 14-12) — de stand

⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️ **VOOR MORGEN (15 dec) — DE RIJ** (Bouwchat 14-12 (12) stopt op Sparrings verzoek; geen opvolger
   vannacht; alles gepusht t/m de commit die dit blok bevat; geen release). Speltips-klus AF (alle 40 kaarten).
   1. Wacht op Rob: idee 1 tank-alarm (groepsmeting nodig).
   2. Forever 71427: DB2-vergelijking 71346→71427 (WATCHER_FOREVER.md) zodra wago hem heeft (14 dec avond nog niet).
      Let op: Blizzard kondigde klasse-tuning aan voor onderhoud 15 dec (US) / 16 dec (EU): Warrior, Paladin, Priest,
      Shaman (`docs/forever/BUILD_71427_2026-12-14.md` r.14).
   3. Later: Hyjal-tokens (Tier 1 Onyxia → Loren Ravenlock, BUILD_71427 punt 3); idee 9 optie B (groter dan A).
   4. Kleine open punten uit (11): Unholy 252_HERO1, Prot 66 HERO1 "lights up", Ret W4 (zie blok (12) hieronder, punt 4).

📚 **LIBRARY 20-BOEKEN-TEKST NAGELOPEN (restklus 3): NIETS TE FIXEN** — forumpost (BUILD_71427 r.25): "de 20-boeken-ring
   is voor iedereen gemaakt in plaats van alleen Rogue". Onze tekst (FCQ_LIB_BODY_FMT) noemt geen class en geen ring.
   Ronde A + B van idee 8 (`Tools\verhuizing\idee8_library_tassen_{A,B}_2026-12-14.md`) zijn het al eens: 79536 geeft
   281634 Field Researcher's Loop of 281635 Philanthropist's Ring, tooltip zonder class-regel (GEMETEN, B r.31). "You
   pick one of two or three items" klopt (2 bij 20, 3 bij 25, A r.32-33). Geen nieuwe helpers ingezet. Open (zelfde
   forumpost, NIET GEMETEN): bij 25 boeken nam Garion "Necromancy 101" niet aan (18-30 nov; mogelijk gefixt 13 nov-
   hotfix voor Owen/Garion is ouder).

🧹 **LINT-SOFT'S (Bouwchat 14-12 (12), restklus 2)** — `run data_check --emit` → `Modules/SelftestData.lua` (3 regels);
   lint [26] nu "yes" (GEMETEN). [28] routeBtn DungeonBossWindow.lua:869 ruRU ~2 px: NIET veranderd — staat al sinds 12
   nov bewust zo in de code (r.870-871: binnen de meetfout, breder raakt de "all"-knop bij 340 px venster).

🔥 **DEMONOLOGY POWER SIPHON BOVEN HAND OF GUL'DAN (Bouwchat 14-12 (12))** — Sparring 14-12 (2): restklus 1, ronde B
   optie B (controleronde-vaste-ja; alle drie de gidsen eens, `RONDE_B_266_DEMONOLOGY_WARLOCK.md`). S3 begint nu met
   Power Siphon (2+ imps, 2 of minder Cores), dan Hand of Gul'dan; S4 alleen nog Demonbolt bij 2+ Cores. Quiz blijft
   105174 (S3, laatste spell) en 264178 (S4). Vertalingen zelf omgezet (zelfde woorden, andere volgorde; esMX heeft
   deze keys niet); check_drift --mark. TESTLIJST "14 dec (Demonology: Power Siphon eerst)".

🗡️ **PORTIE 12 ROGUE GEBOUWD (Bouwchat 14-12 (12)) — ALLE 40 KAARTEN NAGEKEKEN VOOR 12.1.7** — A + B per spec (4×
   `mh-research`), verslagen `docs/speltips_1217/RONDE_{A,B}_{259_ASSASSINATION,261_SUBTLETY}.md`. Geen 12.1.7-wijziging
   voor Rogue (Wowhead "no direct class changes", Method "zero changes", hotfixes 2-11 dec niets). `stampOnly`: 0 kaarten
   (GEMETEN, grep: alleen de commentaarregel r.43 raakt).
   - Assassination 259: S2 noemde Rupture 2x → quiz vroeg Garrote; nu elk 1x ("At 5 or more Combo Points, also keep
     Rupture on it"). HERO1 "lights up" → "is active" (gloed NIET GEMETEN). TERMS "up to 7" (6 met één Stratagem, DB2).
     W4 "just before the buff runs out" BLEEF (A twijfelde; B: Wowhead 8 dec "last 1-2 seconds", Icy Veins idem).
     source Icy Veins 30 Nov · Method 18 Oct · Wowhead 8 Dec.
   - Subtlety 261: W1 stond andersom ("save ST for the window") → Dance wacht op Secret Technique (Wowhead). HERO1 6+
     CP, op één vijand vóór ST. HERO2: 4 Unseen Blade-treffers maken Eviscerate tot Coup de Grace (DB2 441786 / 462128;
     geen overlay-rij → geen "lights up"). AOE: DN/CdG blijven op Eviscerate. source Icy Veins 30 Nov · Method 2 Dec ·
     Wowhead 16 Oct. Niet gedaan: "Trickster (recommended)" in het label (Wowhead "all situations"; IV/Method beide).
   - en/nl zelf; de/fr/es/pt/it/ru + esMX (3 regels) via mh-writer; esMX 261_AOE zelf toegevoegd ("La noche más
     oscura", stond er nog niet); check_drift --mark (49 taal-regels). TESTLIJST "14 dec (Rogue-speltips 12.1.7)".
   - Vooruitblik 12.2 (PTR, AFGELEID): Assassination krijgt Shiv in de rotatie (S3-set) → kaart dan opnieuw nakijken.

⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (13) of later) — DE RIJ**: speltips-klus is AF (alle 40 kaarten).
   Wacht op Rob: idee 1 tank-alarm (groepsmeting). Geen release. Kleine open punten uit (11) staan in het blok hieronder
   (punt 4: Unholy HERO1, Prot HERO1 "lights up", Ret W4). Vraag Sparring om de volgende klus.

⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (12) of later) — DE RIJ** (Bouwchat (11) wisselt om de context;
   alles gepusht t/m de commit die dit blok bevat; geen release). Klaar in (11): idee 9 optie A (f18bf33), portie 10
   Evoker (58cb0f3), portie 11 Paladin + DK (2ac83ac). Details: ✅ 🐉 🛡️ hieronder.
   1. **Portie 12 Rogue 259 (Assassination), 261 (Subtlety)** — de LAATSTE 2 kaarten met `stampOnly` (GEMETEN, grep
      PlayCards.lua r.323 en r.339). Daarna zijn alle 40 kaarten echt nagekeken voor 12.1.7.
   2. Wacht op Rob: idee 1 tank-alarm (groepsmeting nodig). Agility Ret/Enh is al gebouwd (f65b000).
   3. Werkwijze die werkte (portie 10 + 11): A per spec tegelijk (`mh-research`, "~50 stappen", schrijf ruim op tijd,
      lees DB2-CSV's DIRECT in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`, NIET probe_job.txt);
      na elk A meteen B met A's punten IN de opdracht. Quizregel meegeven (code PlayCards.lua r.694-710: alleen het
      ANTWOORD mag niet 2x staan; een andere spell 2x mag). en/nl zelf, rest één mh-writer (de/fr/es/pt/it in
      Translations2026.lua, ruRU.lua, esMX.lua: laat hem esMX-namen nakijken), check_drift --mark, steekproef 1x-regel
      per taal, syntax, lint als laatste.
   4. Kleine open punten (niet gebouwd): Unholy 252_HERO1 zegt nog "no extra button … just play the steps" (Frost kreeg
      de Frostwyrm's Fury-zin; voor Unholy is dat Army of the Dead: NIET nagekeken). Prot 66 HERO1 "lights up" NIET
      GEMETEN. Ret W4 Greater Judgment in elke build NIET GEMETEN.

🛡️ **PORTIE 11 PALADIN + DK GEBOUWD (Bouwchat 14-12 (11))** — A + B per spec (8× `mh-research`), verslagen
   `docs/speltips_1217/RONDE_{A,B}_{70,66,250,251}_*`. Geen 12.1.7-wijziging voor deze specs gevonden.
   - Ret 70: alleen quiz. S1 noemde Avenging Wrath 2x zonder override → quiz vroeg Wake of Ashes; nu [1] = 343527
     Execution Sentence (in alle 3 standaardbuilds; ES en Radiant Glory zijn losse knopen, DB2). RG-spelers: geen S1-vraag.
   - Prot 66: S5 noemde Hand of Reckoning 2x → quiz vroeg Avenger's Shield (= AOE-vraag); nu 1x + [5] = 62124. S3
     vroeg de "of"-hamer 53595 → [3] = 275779 Judgment. S4 "whenever it is ready" → "when Judgment is on cooldown"
     (4 van 5 gidslijsten). HERO1 "lights up" NIET GEMETEN (knop wordt 20 s Hammer of Light, DB2 GEMETEN).
   - Blood 250: S3 + "or right away when it is free" (Crimson Scourge); HERO1 "best for raids and Mythic+", HERO2
     "easier, and the guides' pick for Delves" (Wowhead + Icy Veins; Method zegt overal San'layn).
   - Frost 251: S1 + "keep 60 Runic Power ready" (Breath, DB2); HERO2: neem Frostwyrm's Fury (talent), roept alle 4
     ruiters, direct na Pillar. Icy Veins en Method = dezelfde schrijver (Taeznak).
   - en/nl zelf; rest via mh-writer; check_drift --mark. Nog 2 kaarten `stampOnly`: Rogue 259, 261 (= portie 12, de
     laatste; GEMETEN, grep). TESTLIJST "14 dec (Paladin- en Death Knight-speltips 12.1.7)".

🐉 **PORTIE 10 EVOKER GEBOUWD (Bouwchat 14-12 (11))** — A + B per spec (6× `mh-research`), verslagen
   `docs/speltips_1217/RONDE_{A,B}_{1467,1468,1473}_*`. Geen 12.1.7-tuning voor Evoker gevonden (Icy Veins 30 nov,
   Method 7 dec; Blizzard-hotfixes dec zonder Evoker, niet volledig GEMETEN).
   - Devastation 1467: AOE Pyre "about 5 or more; as Flameshaper about 3 or more" (Icy Veins 30 nov; Method 4+);
     WAOE Azure Strike "(3 with a talent)" (Protracted Talons, DB2); HERO1 + Mass Disintegrate eerst, ook op een pack.
   - Preservation 1468: AOE Stasis bewaart 3 heals (DB2 370537 + 3 gidsen) → "cast 3 heals, at least one Dream Breath
     and one Emerald Blossom" (klopt voor beide hero trees); TERMS "{Echo} gives a full {Echo}" → "the mark".
   - Augmentation 1473: S4 noemde Fire Breath 2x → quiz vroeg Ebon Might; nu 1x (de LAATSTE "2x genoemd"-override is
     weg). HERO1 "best this season" → "best for raids and high keys". Fire Breath-rang: kaart volgt Wowhead + simc APL
     (top, behalve als Upheaval klaar is); Icy Veins zegt "highest rank", Method "rank 1" (deels oud).
   - en/nl zelf; de/fr/es/pt/it/ru + esMX (2 HERO1-regels) via mh-writer; check_drift --mark. Nog 6 kaarten
     `stampOnly` (GEMETEN, grep). TESTLIJST "14 dec (Evoker-speltips 12.1.7)". Volgende portie = 11 Paladin 66, 70 +
     DK 250, 251.

✅ **IDEE 9 OPTIE A GEBOUWD (Bouwchat 14-12 (11))** — Rob via Sparring 14-12 (2), letterlijk: *"A"* (ook doorgestuurd
   door de ingang). `ForeverDungeonGuide.lua`: `RunBossDead` onthoudt nu ELKE baas die in de open run sterft
   (`c.killed[index] = hoe`, index in `Data()[map].bosses`), niet alleen de laatste. `ns.ForeverRunKilled(map)` en
   `ns.ForeverRunNextBoss(map)` (gidsvolgorde, zeldzame bazen tellen niet, met vleugels eerst de vleugel van je laatste
   kill; false = alles dood). `ForeverDungeonGuideText`: groen vinkje + grijze naam per verslagen baas, bovenaan
   FDG_NEXT_FMT / FDG_ALL_DOWN (en/nl + de/fr/es/pt/ru in ForeverClassQuests_<taal>.lua, zelf vertaald; itIT valt terug
   op en, zoals de andere FDG_RUNS_*). `/mh bosses runs` toont per baas "ticked (hoe)" / "not seen dead" en de
   next-boss-regel. NIET GEMETEN: of Forever ENCOUNTER_END stuurt (terugval: baas dood op target/focus/boss1-5).
   TESTLIJST "14 dec (vinkje per baas)". Volgende: portie 10 Evoker.

⏭️⏭️⏭️⏭️⏭️⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (10) of later) — DE RIJ** (Bouwchat (9) stopt: Rob herstart de pc;
   alles gepusht t/m de commit die dit blok bevat; geen release). Klaar in (9): idee 7 route-lijn (90ecf6d), portie 8
   Monk (35dc8c0); details in de blokken 🧘 en 🗺️ hieronder.
   1. ✅ Portie 9 Demon Hunter: GEBOUWD in (10), zie 😈 bovenaan. Agility Ret/Enh (3b) ook gebouwd (💪).
   2. Daarna idee 9 (kaart per dungeon/raid met bazen + pad, groot); daarna portie 10 Evoker (+ 1473 S4 quiz-override:
      de laatste "2x genoemd").
   3. Wacht op Rob/Sparring (NIET bouwen zonder Robs ja): Agility Ret/Enh (3b) en de tankprobe-uitslag (3c).
   4. Werkwijze die werkte (portie 7 + 8): 3× A tegelijk (`mh-research`, "~50 stappen", schrijf ruim op tijd), na elk A
      meteen B met A's punten IN de opdracht (B leest docs/ niet); quiz-regel meegeven (LAATSTE {SPELL}, 2x = fout, naam
      als los woord = gat). en/nl zelf, rest één mh-writer, check_drift, --mark. NIEUW: quizAnswer mag een lijst zijn
      (keuzeknoop met verschillende namen), zie PlayCards.lua `GetPlayCardQuiz`.
   5. Forever 71427: DB2-vergelijking zodra wago hem heeft (regel ⚠️ hieronder).
   6. Grep-valkuil (GEMETEN vandaag): `glob` met `{Modules/…,Locales/…}` gaf vals leeg; zet de map in `path`.

⏭️⏭️⏭️⏭️⏭️⏭️⏭️⏭️ **VOOR DE OPVOLGER (Bouwchat 14-12 (11) of later) — DE RIJ** (Bouwchat (10) wisselt om de context;
   alles gepusht t/m de commit die dit blok bevat; geen release). Klaar in (10): Agility Ret/Enh (f65b000), portie 9
   Demon Hunter (56a85ed), randje links (a4ad1b6; Rob GETEST: "Bags full" vier kanten). Details: 💪 😈 🖼️ hieronder.
   1. ✅ **Idee 9: Rob koos "A", GEBOUWD in (11)** (zie ✅ bovenaan). Oude tekst: A + B klaar, `docs/forever/IDEE9_DUNGEONKAART_{A,B}_2026-12-14.md`.
      GEMETEN (wago Forever 71346): geen JournalEncounter/Instance, geen dungeon-UiMap (type 4), geen UiMapAssignment
      voor RFC 389 / DM 36, geen tabel met baasposities. Kaartplaatjes wel in ManifestInterfaceData (Ragefire1_1.blp
      449736, TheDeadmines1_1.blp 449591; laden NIET GEMETEN). MH heeft al een genummerde bazenlijst; wijkt af van DB2
      OrderIndex bij DM (Greenskin vóór Smite) en LORD. WMOAreaTable heeft DM-kamernamen; foreverRoomLog is nog leeg.
      Advies B (naar Sparring gestuurd): volle kaart met stippen/pad NU NIET; WEL klein: vinkje per verslagen baas +
      "volgende baas"-regel; MISSCHIEN plaatje als achtergrond als Robs plaatjestest lukt. Rob meet eerst (deel 8 van B).
      NIET bouwen zonder Robs keuze.
   2. ✅ Portie 10 Evoker GEBOUWD in (11) (zie 🐉 bovenaan). Oude tekst: 1467, 1468, 1473 (+ 1473 S4 quiz-override).
   3. Wacht op Rob: idee 1 tank-alarm (uitslag 1 binnen, zie 3c; groepsmeting nog nodig).
   4. Werkwijze: 3× A tegelijk, na elk A meteen B met A's punten in de opdracht. ⚠️ Helpers delen `probe_job.txt` →
      laat ze de gamedata-cache-CSV's direct lezen (`%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\<build>\`).

🖼️ **RANDJE LINKS (Bouwchat 14-12 (10))** — Rob via Sparring 14-12 (2): "Bags almost full" mist het gouden linker
   lijntje. Oorzaak AFGELEID (niet gemeten op Robs UI-schaal): een rand van 1 UI-eenheid is < 1 pixel bij UI-schaal < 1;
   elke kant rondt los af, één kant kan 0 worden. Fix voor de hele soort: `ns.EdgeSize(f)` in Core.lua (minstens 1
   pixel: 768 / schermhoogte / effective scale; GetPhysicalScreenSize in Forever AFGELEID, anders 1). Alle 41
   `edgeSize = 1` in Modules/ + 2 in UI.lua + 1 in Addons/Guide.lua; ForeverStyle SkinWindow meet hem bij elke skin
   opnieuw en de knop-randen (SkinButton) ook. Niet aangeraakt: Addons/DetailsProfile.lua (profiel vóór Details!),
   tools/testlist_addon. TESTLIJST "14 dec (gouden randje links)".

😈 **PORTIE 9 DEMON HUNTER GEBOUWD (Bouwchat 14-12 (10))** — A + B per spec (6× `mh-research`), verslagen
   `docs/speltips_1217/RONDE_{A,B}_{577,581,1480}_*`. Volgende: idee 9 (groot), dan portie 10 Evoker (+ 1473 S4).
   - Havoc 577: alleen W5 ("but slowly" fout: auto attacks = HOOFDbron van Fury, Demon Blades baseline sinds 12.0,
     SpecializationSpells 203555 GEMETEN). HERO1 "Delves" bleef (B: Wowhead "Delves (Best)", Icy Veins Delve-build).
   - Vengeance 581: S2/W2 "about a third" → "a big part" (32,5% kaal, ~42% met gids-talenten, AFGELEID); W4/TERMS
     6/3 souls met Untethered Rage 1270448; quiz S2 vroeg Demon Spikes zoals S1 → quizAnswer [2] = 204021 Fiery Brand
     (talent: zonder hem geen S2-vraag).
   - Devourer 1480: AOE had los "Eradicate" (2 gaten) + "skip plain Reap" (gidsen: Reap bij 4+) → nieuwe zin; HERO1
     spatie + labels per inhoud (Void-Scarred Delves, Annihilator M+), "On both hero paths" weg; WAOE: Eradicate 4
     souls, 10 met Moment of Craving 1238488 (DB2 GEMETEN); S4/W4 Soul Immolation ook als de vorm afloopt.
   - Vertaald: en/nl zelf, de/fr/es/pt/it/ru(+esMX) via mh-writer; check_drift --mark. Nog 9 kaarten `stampOnly`
     (GEMETEN, grep: 10 treffers incl. de commentaarregel). TESTLIJST "14 dec (Demon Hunter-speltips 12.1.7)".
   - ⚠️ Les: helpers delen `probe_job.txt` en overschreven elkaars jobs (A 1480). B-opdrachten lieten ze daarom de
     gamedata-cache-CSV's direct lezen (`%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`); werkte.

💪 **AGILITY RET/ENH GEBOUWD (Bouwchat 14-12 (10))** — Rob via Sparring 14-12 (2), letterlijk: *"Wat die acute betreft,
   heb ik geen idee waar je het over hebt, dus graag jouw advies."* ("acute" = Agility, Willow) → advies B.
   `ForeverMainStats.lua`: PALADIN + BY_TREE.PALADIN[3] `AGILITY` 0,2 → 0,7 (elk level); SHAMAN + BY_TREE.SHAMAN[2]
   0,2 → 0,3, en vanaf level 30 0,6 via `SHAMAN_AGI_HIGH` (kopie van de rij, alleen `minor` anders) in
   `ns.ForeverStatDef`; de bron-tekst (`/mh donow check` e.d.) noemt nu "Agility x0.3/0.6 (level N)". Commentaar "+2
   Strength beats +4 Agility" aangepast (klopt nu alleen onder 30). Waar de Enh-sprong tussen 21 en 29 ligt: NIET GEMETEN.
   Geen tekst = niets te vertalen. TESTLIJST "14 dec (Agility voor Ret en Enh)". Daarna rij: portie 9 DH, idee 9.

⚠️ **Forever 71427 lokaal sinds 14 dec avond** (GEMETEN, `E:\World of Warcraft\.build.info`: wowf 1.60.1.71427; laatste
   bekende 71346). DB2-vergelijking 71346→71427 (WATCHER_FOREVER.md) zodra wago hem heeft — om 14 dec avond nog niet
   (GEMETEN, `gamedata builds`). Hotfix-nieuws sinds 9 dec: `docs/forever/BUILD_71427_2026-12-14.md`.

🧘 **PORTIE 8 MONK GEBOUWD (Bouwchat 14-12 (9))** — A + B per spec (6× `mh-research`), verslagen
   `docs/speltips_1217/RONDE_{A,B}_26{8,9}_*` en `_270_*`. Volgende portie = 9 Demon Hunter 577, 581, 1480.
   - Brewmaster 268 (Method 10 dec: geen 12.1.7-wijziging): AOE Spinning Crane Kick alleen bij verzamelen (IV Easy Mode
     30 nov; Shado-Pan-lijsten houden hem nog als vuller), quiz AOE = Exploding Keg; W2 zachter ("just before a big
     hit"); W4 bleef. Quiz S2 = lijst `{ 322507, 1241059 }`: NIEUW in `GetPlayCardQuiz` — een quizAnswer mag een lijst
     zijn (keuzeknoop met verschillende namen, geen override, GEMETEN node 101067); op max level pakt hij wat je kent.
   - Windwalker 269: S1 Zenith 2x → "the buff" (quiz vroeg Tigereye Brew; dat was de 269 S1-override van de lijst);
     W4 FOUT "Blackout Kick costs little Chi" (kost 3, DB2) → "is your filler". SotW/WDP nog één knoop, gidsen WDP.
   - Mistweaver 270: MISTAKE Mana Tea "once it has 20 stacks" (max 20); S5 + Spinning Crane Kick bij 5+ in dungeons,
     quiz [5] = 100784; HERO1 + "casting another heal or attack stops it" (spelltekst 443028).
   - Vertaald: en/nl zelf, de/fr/es/pt/it/ru(+esMX) via mh-writer; check_drift --mark. Quiz-overrides 2x: nog 1 (1473 S4).
     Nog 12 `stampOnly` (GEMETEN, grep).
     TESTLIJST "14 dec (Monk-speltips 12.1.7)".

🗺️ **IDEE 7 GEBOUWD (Bouwchat 14-12 (9))** — route-lijn op de wereldkaart. `ForeverTravel.lua`: `Plan` geeft nu
   `steps.path` (elk punt van de gekozen weg met map/x/y/cont/wx/wy en hoe je er komt: walk/ride/fly/tp); een blok onder
   het vluchtkaart-ringetje tekent die als stippen op WorldMapFrame's canvas of via OpenMapAPI (zoals de gather-stippen).
   Zelfde schakelaar als het routepaneel; uitlegzin achter FROUTE_SW_DESC (en/nl/de/fr/es/pt/ru zelf, itIT valt terug
   op en; check_drift --mark). Diagnose: `/mh travel` → "map line: …". NIET GEMETEN: lijn op continent-/wereldkaart
   (GetMapPosFromWorldPos in Forever). TESTLIJST "14 dec (route-lijn op de wereldkaart)". Volgende: idee 9 (groot).
   ⚠️ Ingang van vandaag heet "Master-PC MH 14-12" (Sparring); opvolger aanvragen via Sparring met de commit-hash.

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
      🧪 **UITSLAG 1 (Sparring 14-12 (2), 14 dec 21:09, GEMETEN in Forever-SV foreverTankProbe):** beer, in de wereld,
      30 ticks: plates 66, inCombat 41, threat secret 38 / nil 28, target "you" leesbaar 38 / none 28. Threat-getallen
      onleesbaar, het doel van een mob via `nameplateN-target` wél (AFGELEID: alarm op target i.p.v. threat). NIET GEMETEN:
      "target = andere speler" in een groep → later één groeps-/dungeonmeting vragen. Nog niet bouwen (Sparring: eerst DH).
      Volgorde daarna (Sparring 14-12 (2)): idee 2, 6, 8, 7, 9.
   3b. ✅ **GEBOUWD 14 dec avond (Bouwchat 14-12 (10)), zie 💪 bovenaan.** Oud: Agility Ret/Enh GEMETEN, wacht op Rob via Sparring (Sparring 14-12 (2): *"zet het in de rij en laat het
      nameten (A+B), maar BOUW het niet zelf"*). Verslagen `docs/forever/AGI_RET_ENH_{A,B}_2026-12-14.md`. Advies B (naar
      Sparring gestuurd): Ret 0,2 → 0,7 vast; Enh 0,2 → 0,3 onder level 30, 0,6 vanaf 30 (level-trap zoals BEAR_LOW/HIGH).
      Bij bouwen ook de commentaarzin "+2 Strength beats +4 Agility" (SHAMAN-rij) aanpassen.
   3d. Drift: CODEX_VENOMSTONE_BODY, FWIW_POISONS_B, GEARLADDER_FOOT, MBUFF_EUI_OVERLAP_HINT waren al vertaald
      (mh-writer; steekproef GEMETEN); alleen check_drift --mark. ⚠️ Blinde vlek: FWIW_POISONS_B staat in de
      ForeverClassQuests_*-packs, die check_drift niet volgt ("onvertaald, niet gemarkeerd").
   4. Daarna om en om: speltips-portie 5 (Priest 256, 257, 258 + 258 S3 quiz-override) en een idee (1 meten, 2, 6, 8, 7,
      9; lijst op Notion-kaartje "Ideeën uit andere Forever-addons"). Elk idee: IDEEEN, TESTLIJST, `/mh`-diagnose, alle
      talen. Echte keuzes kort naar Sparring met advies.

✅ **KLAAR (19 dec rechtgezet, GEMETEN in git log + code): alle 12 porties GEBOUWD op 14 dec.** 6 Shaman e37785b, 7 Warlock
   70fcc90, 8 Monk 35dc8c0, 9 DH 56a85ed, 10 Evoker 58cb0f3, 11 Pal+DK 2ac83ac, 12 Rogue 8806a5c. Grep `stampOnly` in
   Modules/: alleen de code in PlayCards.lua (r.43-45, 640-642, 852-855), geen kaart meer met een stempel-zonder-controle.
   Het blok hieronder is geschiedenis.
⏭️⏭️⏭️ **(was) VOOR DE OPVOLGER — SPELTIPS: DE 37 ANDERE SPECS NAKIJKEN** (Rob via Sparring 14-12, letterlijk: *"1c en 2 ja"*;
   1c = eerst de stempel, dan nakijken). ✅ Stempel GEBOUWD: de 37 kaarten hebben `why = { …, interface = 120107,
   stampOnly = "2026-12-14" }` (PlayCards.lua) = stempel ZONDER controle. `/mh playcards check` telt en noemt ze ("stamp
   only, still to recheck: N"). Bij elke nagekeken kaart: `stampOnly` weghalen, `checked` = datum, bronregel bijwerken.
   Aanpak per portie = de proef hieronder: per spec ronde A + ronde B (`mh-research`, Opus; tactisch advies), max 3
   tegelijk, NIET `_probe.py` als er meer helpers lopen (B mag hem als enige). Verslagen `docs/speltips_1217/`.
   Bevestigde fouten bouwen (vaste ja), niet-gemeten beweringen eruit, vertalen via mh-writer, check_drift --mark, lint.
   Eén à twee porties per bouwchat, wissel volgens de 3-dec-regel. Volgorde (portie → specs):
   1. ✅ Mage 62, 63, 64 (Bouwchat 14-12 (3); zie hieronder) · 2. ✅ Warrior 71, 72, 73 (Bouwchat 14-12 (4)) · 3. ✅ Druid 102, 103, 104, 105 · 4. ✅ Hunter 253, 254, 255 (Bouwchat 14-12 (5)) ·
   5. ✅ Priest 256, 257, 258 (Bouwchat 14-12 (6)) · 6. ✅ Shaman 262, 263, 264 · 7. ✅ Warlock 265, 266, 267 · 8. ✅ Monk 268, 269, 270 ·
   9. ✅ Demon Hunter 577, 581, 1480 · 10. ✅ Evoker 1467, 1468, 1473 · 11. ✅ Paladin 66, 70 + DK 250, 251 ·
   12. ✅ Rogue 259, 261.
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
