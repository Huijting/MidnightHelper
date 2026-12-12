# Releasepoort Mage, ronde A, deel 2 (zin 5-7), 12 dec 2026

Telling: FOUT 0, TWIJFEL 1 (zin 5). Zin 6 is niet nagekeken (alleen namen en niveau gemeten). Zin 7 is OK.

Build: Forever 1.60.1.71346. Bron van metingen: Blizzard DB2-tabellen via `tools/gamedata.py` (wago.tools, cache). Er is niets aan code veranderd.

## Zin 5: FMAC_S_MAGE_ARCANEPOWER en MageArcanePowerTpl (ForeverMacros.lua)

Uitkomst: TWIJFEL.

De code klopt met de beschrijving:
- GEMETEN (ForeverMacros.lua r.386-393): met Arcane Blast (400574) bekend geeft de macro `#showtooltip {400574}`, `/use 13`, `/use 14`, `/cast {12042}`, `/cast [nochanneling] {400574}`. Anders `#showtooltip {12042}`, `/use 13`, `/use 14`, `/cast {12042}`.
- GEMETEN (rij `arcanepower`, r.767-769): de vaste `tpl` is gelijk aan de Arcane Blast-tak. `tplFn=MageArcanePowerTpl` bouwt de juiste tak.

De grond "Arcane Power vraagt alleen Presence of Mind":
- GEMETEN (TraitEdge): Arcane Power (12042) heeft precies een inkomende lijn, vanaf Presence of Mind (12043), Type 2. Presence of Mind heeft zelf geen inkomende lijn. Arcane Blast (400574, TraitDefinition 135336) is een apart talent en ligt niet stroomopwaarts. Dus Arcane Power is te kiezen zonder Arcane Blast. Dat klopt.
- AFGELEID: Type 2 betekent "genoeg om beschikbaar te worden" (uit mijn geheugen van de enum, niet in een bron gezien).
- GEMETEN: er is ook een punten-poort, TraitCond 43463 (30 punten uitgegeven in de boom, TraitTreeID 1112). "Alleen Presence of Mind" is dus los gezegd: je hebt ook genoeg punten in de boom nodig. De code (`level=40`) dekt dat al.
- GEMETEN (SpellCategories): Arcane Power en Presence of Mind staan buiten de GCD (StartRecoveryCategory 0). Arcane Blast staat op de GCD (133).

De zin "it never cuts off a channel":
- GEMETEN: alleen de Arcane Blast-regel heeft `[nochanneling]`. De regels `/use 13`, `/use 14` en `/cast {12042}` hebben dat niet.
- AFGELEID: of een trinket of Arcane Power een kanaal afbreekt, kan DB2 niet bewijzen. Ik heb dit niet in het spel gemeten.
- Dus "never" is alleen zeker voor de Arcane Blast-stap.

Voorstel (kies een):
1. Zin aanpassen: "Burst: both trinkets and Arcane Power, then Arcane Blast if you have it (Arcane Blast is skipped while you channel)."
2. Of `[nochanneling]` toevoegen aan `/use 13`, `/use 14` en `/cast {12042}`, dan klopt "never" wel. Dat is een gedragswijziging: tijdens een kanaal doet de burst dan helemaal niets.

## Zin 6: FWADV_MAG_7 (imbue-scrolls)

Uitkomst: niet nagekeken (alleen een deel gemeten).

GEMETEN (ItemSparse, forever, 1.60.1.71346):
- 274947 = "Scroll of Imbue Lesser Flame", RequiredLevel 5. Dat klopt met "level 5".
- 277489 = "Scroll of Imbue Spark", RequiredLevel 16. De naam en het id kloppen met de tekst.
- Er zijn 16 "Scroll of Imbue ..."-items, op niveau 5, 16, 25 en 46: Lesser Flame, Chillknife, Frost, Striking, Baleflame, Iceknife, Spark, Accuracy, Quickening, Balefrost, Flame, Manablade, Greater Flame, Greater Frost, Precision, Spellbreak.

NIET gemeten:
- Welk wapentype elke scroll vraagt (staf, dolk, zwaard). Ik wilde ItemEffect en daarna SpellEquippedItems opvragen. Die stap is niet af, omdat de coordinator stopte.
- "Most need a staff, a few a dagger, one a sword": niet bevestigd en niet weerlegd.
- "for 1 hour": niet gemeten.
- "So for a Mage a staff has one extra plus": niet gemeten.
- AFGELEID, zwak: de namen Chillknife, Iceknife en Manablade wijzen op dolk of mes. Dat is geen bewijs.

Voorstel: laat een volgende ronde per scroll het wapentype en de duur meten (ItemEffect, dan SpellEquippedItems en de Spell-duur) voor deze 16 scrolls, voordat de telling "most / a few / one" wordt vrijgegeven.

## Zin 7: ForeverMainStats.lua, MAGE class-rij met `equal = true`

Uitkomst: OK.

- GEMETEN (ForeverMainStats.lua r.51): `MAGE = { main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1 }`.
- GEMETEN (r.130-138): BY_TREE.MAGE [1] ARCANE, [2] FIRE en [3] FROST hebben alle drie `equal = true`, `main = {"INTELLECT","SPIRIT"}`, `lead = "spell"`, `spellW = 1`.
- De zin zegt dus terecht dat de class-rij en alle drie de richtingen Intellect en Spirit even zwaar tellen.
- AFGELEID: dat dit de juiste weging is voor Mages (1-60) is een ontwerpkeuze uit guides. Ik heb dit niet aan het spel gemeten.
