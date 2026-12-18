# Winter Veil: namen per taal meten (klaar voor thuis)

Rob, 18 dec 2026 ("Alle 4"): punt 3 kon niet in de cloud-chat. `wago.tools` en `nether.wowhead.com` zijn daar
geblokkeerd (GEMETEN 18 dec: `tools/gamedata.py` gaf HTTP 403 van de proxy). Er is dus NIETS vertaald of geraden:
de 6 talen de/fr/es/pt/it/ru tonen de Engelse FWV_-tekst (`ns:L` valt terug op enUS).

## Wat gemeten moet worden (op Robs pc, via de voordeur)
Per taal (deDE, frFR, esES, ptBR, itIT, ruRU, en esMX voor de woorden die Mexico anders zegt) de naam die DIE client toont.

NPC's met id (uit `Modules/ForeverWinterVeil.lua`, tabel `P`):
- 1365  Goli Krumn
- 2784  King Magni Bronzebeard
- 2916  Historian Karnik
- 3057  Cairne Bloodhoof
- 5112  Gwenna Firebrew
- 5611  Barkeep Morag
- 9550  Furmund
- 13417  Sagorne Creststrider
- 13418  Kaymard Copperpinch
- 13429  Nardstrum Copperpinch
- 13431  Whulwert Copperpinch
- 13433  Wulmort Jinglepocket
- 13435  Khole Jinglepocket
- 13444  Greatfather Winter
- 13445  Greatfather Winter
- 13602  Abominable Greench
- 13636  Strange Snowman
- 15664  Metzen the Reindeer
- 15732  Wonderform Operator

Commando per NPC, bijvoorbeeld:
```
run gamedata npc 13444 --game forever --locale deDE
```
(NPC-namen per taal: `run gamedata db2 Creature ... --locale` of de tooltip; kies wat `gamedata help` zegt.)

Namen zonder id in de module (eerst het id METEN, niet raden): Winter's Presents, Gingerbread Cookie, Ice Cold Milk,
Small Egg, Deeprock Salt, Preserved Holly, Holly Preserver, Smokywood Satchel, Reindeer Dust, Greatfather Winter,
Feast of Winter Veil, Smokywood Pastures, en de quest-titels bij de ids in `STEPS`.

## Daarna
Pas de FWV_-teksten aan met de gemeten namen, zet de talen via `Locales/Translations2026.lua`, draai
`python tools/check_drift.py` en `lua5.1 tools/locale_probe.lua FWV_GW FWV_TREATS` (regel in CLAUDE.md).
