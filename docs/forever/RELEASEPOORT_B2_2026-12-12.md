# Releasepoort 12 dec 2026, ronde B, deel 2 (zin 8 t/m 26)

Wie: ronde B (Opus), los van ronde A. Alleen lezen; niets veranderd, geen git.
Gemeten tegen Forever build 1.60.1.71346 (wago DB2 via `tools/gamedata.py`, 12 dec 2026).
Onder `docs/` heb ik alleen `docs/forever/RELEASEPOORT_ZINNEN_2026-12-12.md` gelezen. Geen andere RELEASEPOORT-rapporten.
Code gelezen: `Locales/enUS.lua`, `Modules/ForeverMacros.lua`, `Modules/ForeverHowToPlay.lua`,
`Modules/ForeverReadyBoardData.lua`, `Modules/ForeverBuffs.lua`, `Modules/ForeverTrainerData.lua`.

GEMETEN = gezien in DB2 build 1.60.1.71346 (12 dec 2026) of in de code.
AFGELEID = zelf beredeneerd.

Talentrijen (geldt voor 13, 17, 21, 22): een talent zit in een rij van de boom (TraitNode PosY).
De rij vraagt N bestede punten (TraitCond SpentAmountRequired). GEMETEN.
Rij 0 = 0 punten, rij 1 = 5, rij 2 = 10, rij 3 = 15, rij 4 = 20, rij 5 = 25, rij 6 = 30. GEMETEN.
Eerste punt op level 10, daarna één per level, dus rij met N punten = level 10+N. AFGELEID.
Talented haalt dat tot 5 levels eerder. AFGELEID uit de perk-tekst.

## Uitslag in het kort

- OK: 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 21, 22, 23, 24, 25.
- TWIJFEL: 16 en 26 (licht).
- FOUT: geen.

## Blok 2: Hunter

### 8. FMAC_C_HUNTER_PETCARE: OK
- Mend Pet (136) level 12. GEMETEN (SpellLevels).
- Call Pet (883) level 10, Revive Pet (982) level 10. GEMETEN.
- "Pet dood = Shift voor Revive Pet" past bij de macro petcare. GEMETEN (code).
- Dat een dode pet als "geen pet" telt bij de [nopet]-voorwaarde, en Shift dus nodig is: AFGELEID. Niet in het spel getest.
- Voorstel: niets.

### 9. FMAC_C_HUNTER_MELEEWEAVE: OK
- Mongoose Bite (1495) level 16. GEMETEN.
- Raptor Strike (2973) heeft GCD 0 en werkt op de volgende slag (next-swing). GEMETEN (SpellCooldowns, SpellMisc).
- Voorstel: niets.

### 10. Rapid Fire (Q, vanaf 26, cooldown 5 min, Rapid Killing korter): OK
- Rapid Fire (3045) level 26, cooldown 300 s = 5 minuten. GEMETEN.
- Rapid Killing heeft 2 ranks: -60 s en -120 s (curve 82807). GEMETEN.
- Rapid Killing zit in de MM-boom, rij 2 (10 punten), dus vanaf 20. Rij GEMETEN, level AFGELEID.
- Voorstel: niets.

### 11. Volley op 40, Arcane: OK
- Volley (1510) level 40, school Arcane, gekanaliseerd (channel). GEMETEN.
- `ForeverTrainerData.lua` zet Volley ook op 40. GEMETEN.
- Voorstel: niets.

### 12. Trueshot Aura 45 yards, 30 minuten: OK
- Trueshot Aura (1299346): straal 45 yards, duur 30 minuten, meer Ranged Attack Power. GEMETEN.
- Talent in rij 3 (15 punten), dus vanaf 25. Dat klopt met "from 25" in ForeverHowToPlay. Rij GEMETEN, level AFGELEID.
- Voorstel: niets.

### 13. SV: Predator's Edge vanaf 25; vanaf 30 in de rij van Strider Kick: OK
- Predator's Edge zit in rij 3 (15 punten), dus vanaf 25. GEMETEN (rij), AFGELEID (level).
- Strider Kick, Expose Prey, Resourcefulness en Survivalist's Discipline zitten alle vier in rij 4 (PosY 4530, 20 punten). GEMETEN.
- Dus vanaf 30. AFGELEID.
- Voorstel: niets.

### 14. FWADV_HUN_1 (schoten hebben een wapen nodig): OK
- De wapenmasker-waarde van die schoten is 262156 = bow + gun + crossbow. GEMETEN (SpellEquippedItems).
- Voorstel: niets.

### 15. FWIW_REAGENTS_B (pijlen voor bow/crossbow, kogels voor gun): OK
- Arrows = ammo-subklasse 2, shots/bullets = subklasse 3. GEMETEN (Item).
- Voorstel: niets.

### 16. Ctrl-Z = grootste heal/mana nu, plus neverPick: TWIJFEL
Wat klopt:
- Alle heal- en mana-getallen en levels in `hpot` en `mpot` kloppen met DB2. GEMETEN (ItemSparse, ItemEffect, SpellEffect).
- neverPick: de Aspect-knop slaat Cheetah en Pack over, met spell ids, los van de taal van de client. GEMETEN (code).

Waar de zin niet letterlijk klopt:
- a) De code kiest eerst op groep, pas daarna op grootte. Groep 1 = gewoon + rejuvenation, groep 2 = Discolored, groep 3 = SoD. GEMETEN (code).
  - Gevolg: een Minor Healing Potion (100) wint van een Major Discolored (3500). "Grootste heal" is dus niet letterlijk waar.
  - Dit lijkt een bewuste keuze. Bij Discolored komt 75% van de heal terug als schade. AFGELEID uit de code-volgorde; niet in het spel gemeten.
- b) `mpot` heeft geen Major/Minor Rejuvenation en geen Wildvine. Een caster die alleen die heeft, krijgt geen manadrankje op Ctrl-Z. GEMETEN (de lijst), gevolg AFGELEID.
- c) Restored (`pct = 30` heal, `pct = 20` mana): is UnitHealthMax/UnitPowerMax geheim of faalt de pcall, dan telt hij als 0. Dan wint elk ander drankje in zijn groep. GEMETEN (code), gevolg AFGELEID.

Voorstel:
- Zeg in de zin "de beste veilige heal" of "grootste heal, maar gewone drankjes eerst (Discolored en SoD alleen als er niets anders is)".
- Of zet Rejuvenation en Wildvine ook in `mpot`, als de bouwchat dat wil. Eerst meten welke ids mana geven.

## Blok 3: Rogue

### 17. Seal Fate: 33% per talentpunt, dus altijd met alle 3: OK
- Seal Fate heeft 3 ranks. Curve 83040 = 33 / 66 / 100. GEMETEN (TraitDefinitionEffectPoints, CurvePoint).
- Met 3 punten dus 100% = altijd. Rij 5 (25 punten), dus vanaf 35; klopt met "Seal Fate at 35" in ForeverHowToPlay. Rij GEMETEN, level AFGELEID.
- Voorstel: niets.

### 18. FMAC_C_ROGUE_OPENER: OK
- Ambush (8676) level 18 en vraagt een dagger. GEMETEN.
- Cheap Shot (1833) level 26. Garrote (703) level 14. GEMETEN.
- Voorstel: niets.

### 19. FMAC_C_ROGUE_PICKPOCKET: OK
- Pick Pocket (921) level 4, geen GCD. GEMETEN.
- Cheap Shot 26 en Garrote 14: zie 18. GEMETEN.
- Voorstel: niets.

### 20. STEALTH en FINISHER "vanaf level 10": OK
- Sprint (2983) level 10, Slice and Dice (5171) level 10. GEMETEN.
- Voorstel: niets.

### 21. FMAC_S_ROGUE_COLDBLOOD: OK
- Cold Blood heeft GCD 0 en de tekst noemt Mutilate. GEMETEN.
- Cold Blood zit in rij 3 (15 punten), dus vanaf 25. Rij GEMETEN, level AFGELEID.
- Voorstel: niets.

### 22. FWADV_ROG_4: Mutilate op z'n vroegst 40, tot 5 levels eerder met Talented: OK
- Mutilate zit in rij 6 (30 punten), dus 40. GEMETEN (rij), AFGELEID (level).
- SpellLevels zegt ook 40. GEMETEN.
- Talented: tot 5 levels eerder. AFGELEID uit de perk-tekst.
- Voorstel: niets.

### 23. FWADV_ROG_5: dagger-zin: OK
- Hemorrhage en Ghostly Strike: de dagger-waarden in DB2 passen bij de zin. GEMETEN.
- Voorstel: niets.

### 24. FWIW_POISONS_B: Crippling 50%, 12 s, 30%: OK
- Crippling Poison (3408): level 20, kans 30%. GEMETEN (SpellAuraOptions).
- Het effect (3409): -50% loopsnelheid, 12 seconden. GEMETEN.
- Voorstel: niets.

### 25. Blind kost Blinding Powder, Vanish kost Flash Powder: OK
- Blind gebruikt reagent 5530 (Blinding Powder). Vanish gebruikt 5140 (Flash Powder). GEMETEN (SpellReagents, ItemSparse).
- Voorstel: niets.

### 26. Gif-knop: Instant, dan Deadly, dan de rest: OK in de code, lichte TWIJFEL bij randgevallen
Wat klopt:
- POISON_PRIO: Instant = 1, Deadly = 2, de rest = 3, stenen en olie = 4. De lijst sorteert op prio, dan op volgorde. GEMETEN (code).
- Alle 20 gif-levels in WEAPON_ITEMS kloppen met ItemSparse. GEMETEN.
- Er zijn geen extra Instant- of Deadly-ids. Ik vond er precies 11, allemaal Rogue (class 8). GEMETEN.

Randgevallen:
- a) Soort wint van rang: Instant I (level 20) wint van Deadly V (level 60). Past bij de zin, maar is niet altijd het sterkste gif. GEMETEN (code), "sterkst" AFGELEID.
- b) Voor een rogue komen gifs vóór stenen en olie. GEMETEN (code).
- c) Zit er al iets tijdelijks op het wapen (bv. een Sharpening Stone), dan biedt de knop geen gif aan. FWIW_POISONS_B zegt juist dat gif en steen samen op één wapen kunnen. GEMETEN (code + tekst), het effect in het spel AFGELEID; zonder het spel niet te meten.
- d) Binnen "de rest" (Wound, Mind-numbing, Crippling) telt de volgorde van de lijst, van hoog naar laag level. GEMETEN (code).

Voorstel:
- Zin mag blijven.
- Kijk of c) een probleem is. Kunnen gif en steen echt samen in Forever, dan mist de knop een gif-aanbod als er al een steen op zit.
- Eerst in het spel meten: steen op het wapen, dan kijken of de knop nog een gif biedt.
