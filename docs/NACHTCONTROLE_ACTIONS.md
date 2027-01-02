# Nachtcontrole via GitHub Actions — events en spel-nummers (C1 + C2), PROEF

Logboek van `.github/workflows/nightcheck.yml` + `tools/nightcheck_actions.py` (sinds 10 dec 2026, proef; Sparring
10-12 op Robs "Ik volg jouw advies op" over verbruik). Zelfde vaste scripts als de Claude-routine (`docs/NACHTCONTROLE.md`),
zonder Claude. Op **17 dec** vergelijken we beide logboeken; de Claude-routine blijft tot dan aan.

- Netwerk weg, wago niet bereikbaar, een script faalt of een positieve controle faalt = **NIET GEDRAAID**, nooit schoon.
- Per punt: **nieuw** of **al open sinds <datum>** (lijst in `docs/NACHTCONTROLE_ACTIONS.json`).
- Meldt alleen, repareert nooit. Alles is "nakijken", nooit "fout". Nieuwste regel onderaan.

---

- [2026-12-10 10:42 UTC] 🤖 **Actions-nachtcontrole** (run 48527710633) — C1: **NIET GEDRAAID** (eventlijst ophalen: urlopen error [Errno 111] Connection refused>). C2: **NIET GEDRAAID** (could not read https://wago.tools/api/builds -- <urlopen error [Errno 111] Connection refused>).

- [2026-12-10 10:42 UTC] 🤖 **Actions-nachtcontrole** (run 48527844891) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71401) / ptr 12.1.7 (71238) / forever 1.60.1 (71346), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 795, builds live 12.1.7.71401 / ptr 12.1.7.71238 / forever 1.60.1.71346.

- [2026-12-11 18:37 UTC] 🤖 **Actions-nachtcontrole** (run 48849315494) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71401) / ptr 12.1.7 (71238) / forever 1.60.1 (71346), snapshot repo: actueel. C2: 3 nakijken (3 nieuw), controle OK, blinde vlek 7, npc-regels 816, builds live 12.1.7.71401 / ptr 12.1.7.71238 / forever 1.60.1.71346.
  - nakijken `C2 map 249` (Modules/ForeverRaidGuideData.lua:28) — **nieuw**
  - nakijken `C2 map 2981` (Modules/ForeverRaidGuideData.lua:35) — **nieuw**
  - nakijken `C2 map 3052` (Modules/ForeverRaidGuideData.lua:31) — **nieuw**

- [2026-12-12 17:16 UTC] 🤖 **Actions-nachtcontrole** (run 49002705331) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71423) / ptr 12.1.7 (71238) / forever 1.60.1 (71346), snapshot repo: achter (live 12.1.7 (71401) -> 12.1.7 (71423)). C2: 3 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 816, builds live 12.1.7.71423 / ptr 12.1.7.71238 / forever 1.60.1.71346.
  - nakijken `C2 map 249` (Modules/ForeverRaidGuideData.lua:28) — al open sinds 2026-12-11
  - nakijken `C2 map 2981` (Modules/ForeverRaidGuideData.lua:35) — al open sinds 2026-12-11
  - nakijken `C2 map 3052` (Modules/ForeverRaidGuideData.lua:31) — al open sinds 2026-12-11

- [2026-12-13 16:35 UTC] 🤖 **Actions-nachtcontrole** (run 49134985618) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71423) / ptr 12.1.7 (71238) / forever 1.60.1 (71346), snapshot repo: achter (live 12.1.7 (71401) -> 12.1.7 (71423)). C2: 3 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 816, builds live 12.1.7.71423 / ptr 12.1.7.71238 / forever 1.60.1.71346.
  - nakijken `C2 map 249` (Modules/ForeverRaidGuideData.lua:28) — al open sinds 2026-12-11
  - nakijken `C2 map 2981` (Modules/ForeverRaidGuideData.lua:35) — al open sinds 2026-12-11
  - nakijken `C2 map 3052` (Modules/ForeverRaidGuideData.lua:31) — al open sinds 2026-12-11

- [2026-12-14 17:56 UTC] 🤖 **Actions-nachtcontrole** (run 49354009625) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71423) / ptr 12.1.7 (71238) / forever 1.60.1 (71346), snapshot repo: achter (live 12.1.7 (71401) -> 12.1.7 (71423)). C2: 3 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 817, builds live 12.1.7.71423 / ptr 12.1.7.71238 / forever 1.60.1.71346.
  - nakijken `C2 map 249` (Modules/ForeverRaidGuideData.lua:28) — al open sinds 2026-12-11
  - nakijken `C2 map 2981` (Modules/ForeverRaidGuideData.lua:35) — al open sinds 2026-12-11
  - nakijken `C2 map 3052` (Modules/ForeverRaidGuideData.lua:31) — al open sinds 2026-12-11

- [2026-12-15 22:04 UTC] 🤖 **Actions-nachtcontrole** (run 49658783149) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71423) / ptr 12.1.7 (71238) / forever 1.60.1 (71427), snapshot repo: achter (live 12.1.7 (71401) -> 12.1.7 (71423); forever 1.60.1 (71346) -> 1.60.1 (71427)). C2: 3 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 817, builds live 12.1.7.71423 / ptr 12.1.7.71238 / forever 1.60.1.71427.
  - nakijken `C2 map 249` (Modules/ForeverRaidGuideData.lua:28) — al open sinds 2026-12-11
  - nakijken `C2 map 2981` (Modules/ForeverRaidGuideData.lua:35) — al open sinds 2026-12-11
  - nakijken `C2 map 3052` (Modules/ForeverRaidGuideData.lua:31) — al open sinds 2026-12-11

- [2026-12-16 13:42 UTC] 🤖 **Actions-nachtcontrole** (run 49810603307) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71423) / ptr 12.1.7 (71238) / forever 1.60.1 (71427), snapshot repo: achter (live 12.1.7 (71401) -> 12.1.7 (71423); forever 1.60.1 (71346) -> 1.60.1 (71427)). C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 817, builds live 12.1.7.71423 / ptr 12.1.7.71238 / forever 1.60.1.71427.
  - niet meer gezien (C2): `C2 map 249`, `C2 map 2981`, `C2 map 3052`

- [2026-12-17 08:47 UTC] 🤖 **Actions-nachtcontrole** (run 50013627664) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71423) / ptr 12.1.7 (71238) / forever 1.60.1 (71427), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 819, builds live 12.1.7.71423 / ptr 12.1.7.71238 / forever 1.60.1.71427.

- [2026-12-18 08:41 UTC] 🤖 **Actions-nachtcontrole** (run 50259109575) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71535) / ptr 12.1.7 (71238) / forever 1.60.1 (71542), snapshot repo: achter (live 12.1.7 (71423) -> 12.1.7 (71535); forever 1.60.1 (71427) -> 1.60.1 (71542)). C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 819, builds live 12.1.7.71535 / ptr 12.1.7.71238 / forever 1.60.1.71542.

- [2026-12-19 08:29 UTC] 🤖 **Actions-nachtcontrole** (run 50465385924) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71542), snapshot repo: achter (live 12.1.7 (71423) -> 12.1.7 (71586); forever 1.60.1 (71427) -> 1.60.1 (71542)). C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 819, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71542.

- [2026-12-20 08:41 UTC] 🤖 **Actions-nachtcontrole** (run 50603156330) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71542), snapshot repo: achter (live 12.1.7 (71423) -> 12.1.7 (71586); forever 1.60.1 (71427) -> 1.60.1 (71542)). C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 819, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71542.

- [2026-12-21 09:33 UTC] 🤖 **Actions-nachtcontrole** (run 50770955257) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71542), snapshot repo: achter (live 12.1.7 (71423) -> 12.1.7 (71586); forever 1.60.1 (71427) -> 1.60.1 (71542)). C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 830, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71542.

- [2026-12-22 09:28 UTC] 🤖 **Actions-nachtcontrole** (run 51022283738) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71542), snapshot repo: achter (live 12.1.7 (71423) -> 12.1.7 (71586); forever 1.60.1 (71427) -> 1.60.1 (71542)). C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 834, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71542.

- [2026-12-23 09:01 UTC] 🤖 **Actions-nachtcontrole** (run 51292877068) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: achter (live 12.1.7 (71423) -> 12.1.7 (71586); forever 1.60.1 (71427) -> 1.60.1 (71619)). C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 834, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2026-12-24 09:15 UTC] 🤖 **Actions-nachtcontrole** (run 51553402529) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: achter (live 12.1.7 (71423) -> 12.1.7 (71586); forever 1.60.1 (71427) -> 1.60.1 (71619)). C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 834, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2026-12-25 09:26 UTC] 🤖 **Actions-nachtcontrole** (run 51762785144) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: achter (live 12.1.7 (71423) -> 12.1.7 (71586); forever 1.60.1 (71427) -> 1.60.1 (71619)). C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 834, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2026-12-26 08:58 UTC] 🤖 **Actions-nachtcontrole** (run 51925011752) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 834, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2026-12-27 09:21 UTC] 🤖 **Actions-nachtcontrole** (run 52087358990) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 834, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2026-12-28 10:16 UTC] 🤖 **Actions-nachtcontrole** (run 52274018586) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 884, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2026-12-29 09:56 UTC] 🤖 **Actions-nachtcontrole** (run 52495864902) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 7, npc-regels 884, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2026-12-30 09:48 UTC] 🤖 **Actions-nachtcontrole** (run 52724518705) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 8, npc-regels 884, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2026-12-31 09:48 UTC] 🤖 **Actions-nachtcontrole** (run 52942528824) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 8, npc-regels 884, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2027-01-01 10:08 UTC] 🤖 **Actions-nachtcontrole** (run 53123506214) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 8, npc-regels 884, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.

- [2027-01-02 09:32 UTC] 🤖 **Actions-nachtcontrole** (run 53278823539) — C1: 0 nakijken (0 nieuw), controle OK, builds live 12.1.7 (71586) / ptr 12.1.7 (71238) / forever 1.60.1 (71619), snapshot repo: actueel. C2: 0 nakijken (0 nieuw), controle OK, blinde vlek 9, npc-regels 884, builds live 12.1.7.71586 / ptr 12.1.7.71238 / forever 1.60.1.71619.
