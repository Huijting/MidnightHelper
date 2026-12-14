# Consumables tegen 12.1.7 — samenvatting ronde A (14 dec 2026, Bouwchat 14-12 (2))

Opdracht: Sparring 14-12 (Rob: *"3. Ja"* op opnieuw controleren tegen 12.1.7). 13 helpers `mh-research-a`, één per
class. Verslagen: `<CLASS>_A_2026-12-14.md` in deze map. Bronnen: Icy Veins "gems-enchants-consumables" (alle 39
pagina's volledig gelezen, allemaal "Reviewed for Patch 12.1.7", 30 nov) + Method.gg (meest 12.1.7, 2-10 dec) +
soms Wowhead (13 okt = vóór 12.1.7) en Noxxic (9 dec, rekenwerk). Id's van nieuwe items: `ITEMNAMEN.md` (GEMETEN).
⚠️ Correctie (vraag van Sparring 14-12): het zijn **40** IV-pagina's, niet 39. `data/vault_stat_catalog.json` heeft 39
`icyVeinsUrl`'s: **Devourer DH ontbreekt** daar (GEMETEN: alleen Havoc en Vengeance). De DH-helper vond de Devourer-
pagina zelf en las hem volledig (30 nov, 12.1.7). De wachter (`tools/check_consumables.py`, CONTENT_WATCH r.5933)
leest uit dezelfde catalogus en slaat Devourer dus elke week over (AFGELEID). Spec-index DH [3] = Devourer is AFGELEID
(volgorde + inhoud), niet gemeten.

## Flask en combat potion: klopt bijna overal

Tegen Icy Veins 12.1.7 wijken alleen de drie al bekende keuzes van 12 okt af (toen bewust na 3 bronnen):
1. **Unholy DK flask** — wij Magisters; IV Shattered Sun ("go-to"; Magisters bij veel Crit / weinig Mastery);
   Noxxic 9 dec Shattered Sun bovenaan; Method Unholy-consumables nog 12.1.5.
2. **Protection Paladin flask** — wij Blood Knights; IV Shattered Sun "in all content"; Noxxic 9 dec ook; Method
   2 dec (12.1.7) Blood Knights.
3. **Outlaw Rogue combat potion** — wij Light's Potential; IV Recklessness; Wowhead (13 okt) ons; Method noemt geen.
Verder: een tweede bron kiest soms anders, maar dan staat die keuze bij ons in `alternates` (geen fout).

## Feast: hier zit het meeste verschil

IV en Method zijn het vaak onderling oneens tussen **Silvermoon Parade** en **Harandar Celebration**.
- IV ≠ ons: Holy Paladin (IV + Method 2 dec: Parade; wij Harandar), Devastation + Augmentation Evoker (IV Parade; wij
  Harandar), Arcane + Fire Mage (IV Parade; Method Harandar = ons), Subtlety Rogue, Windwalker, Arms, Fury (IV
  Harandar; wij Parade), Preservation Evoker (IV + Method: Royal Roast als feast — label lijkt verwisseld).
- Devourer DH: IV Feast of Knowledge (275266/275269, staat niet in onze data).
- Discipline Priest Voidweaver: IV Loa's Gathering of Feast of Knowledge (niet in onze data); Oracle = ons.
- Restoration Druid: Method Blooming Feast (niet in Resto-lijst), IV noemt ook Quel'dorei Medley.
- Protection Paladin: wij Hearty Blooming Feast (secundair); IV "allebei goed"; Method primair.

## Persoonlijk eten

- Champion's Bento (242274/242746, niet in onze data): IV bij Blood DK, Protection Paladin, Devourer DH, Protection
  Warrior. Noxxic zet bij Prot Pal onze Royal Roast hoger.
- Discipline Voidweaver: IV Venom-Spiced Cutlets (275258/275259). Restoration Druid: IV Impossibly Royal Roast (alt).

## Overig

- **Restoration Druid mana potion**: wij Lightfused Mana Potion (12 okt toegevoegd); IV noemt mana potions "very
  weak" en raadt een stat-potion aan; Method noemt Lightfused wel.
- Method noemt vaak de gewone Silvermoon Health Potion i.p.v. Concentrated; IV Concentrated = ons. Geen actie.
- Liquid Luster: IV noemt hem als alternatief bij Affliction, Arms, Fury; Method bij Devourer, Assassination. Staat
  bij die specs niet in onze `alternates`.

## Volgende stap: ronde B (mh-research, Opus)

- B1: wat geven de feasts/gerechten in 12.1.7 echt (DB2), en zijn Parade en Harandar gelijkwaardig? Dan per spec:
  moet `best` om, of mag het blijven?
- B2: de drie bekende flask/potion-keuzes + Resto Druid mana potion opnieuw wegen met de 12.1.7-bronnen.
