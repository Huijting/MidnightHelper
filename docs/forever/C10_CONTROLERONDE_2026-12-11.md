# Controleronde C10 — 19 levels in de Forever-rolteksten (11 dec 2026)

Opdracht: Sparring 11-12 (Rob, letterlijk via Sparring: *"Ga door"*). Onderwerp: de 19 "(from N)"-levels die commit
`3c0bf72` toevoegde aan de "Simple order" van 9 Forever-rollen (en + nl + de/fr/es/esMX/pt/ru). Doel: de releasepoort
voor class-teksten (schone `class_check` + controleronde).

- **Ronde A**: `mh-research-a` (Sonnet, high). **Ronde B**: `mh-research` (Opus, extra high), onafhankelijk (A's verslag
  niet geopend), na elkaar gedraaid (gedeelde probe-map).
- Bron beide rondes: Blizzard DB2 van Forever build **1.60.1.71346** via `tools/gamedata.py` (SpellLevels, SpellEffect,
  SpellCategories, Traits-keten, TraitCurrencySource), plus MH's `Modules/ForeverTrainerData.lua` en
  `tools/forever_spellsource_data.lua`. Brief: per regel het level en de rest van de zin.

## Uitkomst: 19 van 19 KLOPT, in beide rondes. 0 FOUT.

| # | rol | spell (id) | tekst | A | B | bron |
|---|---|---|---|---|---|---|
| 1 | Druid Balance | Thorns (467) | 6 | 6 | 6 | SpellLevels + trainer |
| 2 | Druid Balance | Moonfire (8921) | 4 | 4 | 4 | idem |
| 3 | Druid Resto | Thorns (467) | 6 | 6 | 6 | idem |
| 4 | Druid Resto | Rejuvenation (774) | 4 | 4 | 4 | idem |
| 5 | Warrior Arms | Charge (100) | 4 | 4 | 4 | idem |
| 6 | Warrior Arms | Rend (772) | 4 | 4 | 4 | idem |
| 7 | Warrior Arms | Thunder Clap (6343) | 6 | 6 | 6 | idem |
| 8 | Mage Arcane | Frost Nova (122) | 10 | 10 | 10 | idem |
| 9 | Mage Fire | Fire Blast (2136) | 6 | 6 | 6 | idem |
| 10 | Mage Fire | Frost Nova (122) | 10 | 10 | 10 | idem |
| 11 | Mage Frost | Frost Nova (122) | 10 | 10 | 10 | idem |
| 12 | Mage Frost | Fire Blast (2136) | 6 | 6 | 6 | idem |
| 13 | Mage Frost | Blink (1953) | 20 | 20 | 20 | idem |
| 14 | Shaman Elemental | Earth Shock (8042) | 4 | 4 | 4 | idem; interrupt = SpellEffect 68 (controle: Counterspell 2139 ja, Flame Shock 8050 nee) |
| 15 | Shaman Elemental | Earthbind Totem (2484) | 6 | 6 | 6 | idem |
| 16 | Shaman Enhancement | Lightning Shield (324) | 8 | 8 | 8 | idem |
| 17 | Shaman Enhancement | Searing Totem rank 1 (3599) | 10 | 10 | 10 | SpellLevels 10; NIET bij de trainer (rank 2 6363 op 20 vereist 3599); quest-spell op 10 in forever_spellsource |
| 18 | Shaman Enhancement | Earth Shock (8042) | 4 | 4 | 4 | idem 14 |
| 19 | Warlock Affliction | Drain Life (689) | 14 | 14 | 14 | SpellLevels + trainer |

Bijgemeten (niet de klus, ook KLOPT in A en B): Bloodrage 10, Cleave 20, Sweeping Strikes 30 (talent, TraitCond 43517 =
20 punten), Scorch 22, Heating Up 25 (TraitCond 43468 = 15 punten), Ice Block 25 (TraitCond 43474 = 15 punten), Frost
Shock 20. Talentlevel = 10 + punten (B GEMETEN in TraitCurrencySource 3820: één punt per level 10-60; de perk "Talented"
geeft punten op 9-5, dus tot 5 levels eerder — past bij MH's bestaande zin daarover).

## Onzeker (niet gemeten)
- Op welk level de Shaman-quest "Call of Fire" (rank 1 Searing Totem) op te halen is: serverfeit, niet in DB2/tooltip.
  "from 10" blijft het vroegste level (de spell zelf is 10). Bewijs alleen met een shaman in het spel.
- "until about level 30" (Warlock-wand) is gidsadvies; "until 40" (Mage-wand) is MH's eigen toetsplan (past bij
  Frostfire Bolt op 40).

## Advies van ronde B (geen fouten; niet gebouwd, naar Sparring als keuze)
1. Enhancement/Elemental: "Searing Totem (**5**, from 10)" → "(**5**, from 10, from a quest)", zoals elders in dezelfde
   tekst; wie de Fire-quest oversloeg heeft hem op 10 niet en vindt hem niet bij de trainer.
2. Optioneel: Fire-rol "Per 10 levels" noemt alleen crits als bron van Heating Up; de tooltip zegt ook Fire Blast.
3. Optioneel: Earthbind Totem heeft het item "Earth Totem" nodig (TotemCategory 2).

Ruwe verslagen: scratchpad van Bouwchat 11-12 (3) (`c10_review_A.md`, `c10_review_B.md`), niet in de repo.
