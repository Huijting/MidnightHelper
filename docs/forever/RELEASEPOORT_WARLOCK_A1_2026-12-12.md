# Releasepoort Warlock, ronde A, deel 1 (12 dec 2026)

Telling: FOUT 0, TWIJFEL 3

Gemeten voor WoW Forever, build 1.60.1.71346, via `gamedata` (Wowhead Forever-tooltips en wago DB2), 12 dec 2026.
Alleen gelezen; er is niets in de code veranderd. De coordinator stopte het meten vóór alles klaar was.
Wat NIET gemeten is, staat per zin en onderaan.

## Zin 1 (Inferno, class-blok r.440): TWIJFEL

Wat klopt (GEMETEN):
- Level 50: DB2 SpellLevels (spell 1122): BaseLevel 50, SpellLevel 50. Tooltip Forever: "Requires level 50".
- Cooldown 1 uur, reagens Infernal Stone, "Can only be used outdoors": tooltip Forever spell 1122.
- Infernal staat 5 min onder jouw bevel: tooltip "under the command of the caster for 5 min".
- Subjugate Demon bestaat in Forever (spell 1098) en is een warlock-spell van level 30 (DB2 SpellLevels 30; tooltip "Requires level 30").
- Niet bij de trainer: spell 1122 staat niet in `ForeverTrainerData.lua`. Positieve controle: 1098 staat er wel (grep, GEMETEN in onze eigen data).
- Class quest in Felwood: `ForeverClassQuests.lua` r.429-445 zegt: quest 7603, keten 7601, 7602, 7603 bij Niby en Impsy in Felwood. Dat staat als "Wowhead Forever 7603" in de code-commentaar. Ik heb het NIET opnieuw gemeten (AFGELEID uit onze eigen data).
- "Anders valt hij je aan": de tooltip zegt alleen "Once control is lost, the Infernal must be Subjugated to maintain control". Dat hij je aanvalt is AFGELEID (klassiek gedrag), niet in een bron gelezen.

Wat ontbreekt en gevaarlijk is:
- Subjugate Demon kost een Soul Shard (reagens, tooltip 1098), 300 mana en een cast van 3 seconden. Wie na 5 minuten geen shard heeft, kan de Infernal niet overnemen en wordt aangevallen. De zin noemt dat niet. GEMETEN (tooltip) dat het een shard kost.
- Rank 1 van Subjugate Demon werkt tot demon-level 45; rank 2 (level 44) tot 59 (tooltips 1098 en 11725). Het level van de Infernal heb ik NIET gemeten. Een speler van 50 die rank 2 heeft, is waarschijnlijk veilig, maar dat is AFGELEID.

Voorstel: voeg toe "Keep a Soul Shard for it: Subjugate Demon costs one." Zeg ook "rank 2 (from 44)" alleen als iemand het Infernal-level meet.

## Zin 2 (Curse of Tongues vanaf 26, r.461): KLOPT, met kanttekening

- Level 26: DB2 SpellLevels spell 1714: BaseLevel 26, SpellLevel 26 (GEMETEN). `ForeverTrainerData.lua` r.1199 zegt ook l = 26.
- "Is rarely used" is een mening, geen feit. Niet te meten in data (AFGELEID).
- Kleinigheid: rank 2 (spell 11719) komt op 50. De zin zegt "from 26" en dat klopt voor het eerste rank.

## Zin 3 (Fear en Curse of Recklessness, r.476): KLOPT

- Tooltip Forever spell 704: "Cursed enemies will not flee and will ignore Fear and Horror effects" (GEMETEN). Level 14 (DB2 SpellLevels 704 = 14).
- De zin is dus waar. Het voorbeeld in het rol-blok r.1016 (Affliction, "That enemy ignores Fear") ook.
- Voorstel (niet verplicht): noem ook Horror. Death Coil en Howl of Terror worden dus ook genegeerd door een vervloekte vijand. Dat is gevaarlijk voor wie Death Coil als noodknop gebruikt. Of de Forever-spells Death Coil/Howl "Horror" heten heb ik niet gemeten.

## Zin 4 (Amplify Curse, Affliction 20, r.1008): KLOPT

- Tooltip Forever spell 18288: "Increases the effect of your next Curse of Weakness or Bane of Agony by 50%, or your next Curse of Exhaustion by 20%. Lasts 30 sec." Talent, 3 min cooldown (GEMETEN).
- Level 20: knoop 105916, groep 11627, TraitCond 43501, SpentAmountRequired 10 in boom 1116 (Warlock), dus 10 + 10 = level 20 (GEMETEN, DB2). Let op: die knoop zit in 5 groepen, maar alleen groep 11627 heeft een voorwaarde.
- "Shift-3": niet gemeten (komt uit `ForeverBlock_Warlock.lua` r.66, GEMETEN dat het daar staat).

## Zin 5 (Fel Domination, Demonology 20, r.1031): TWIJFEL

Wat klopt (GEMETEN, tooltip Forever spell 18708): cast-tijd 6 seconden korter, mana 50% minder, cooldown 5 min, talent. Master Summoner (spell 18709) bestaat als talent.

Wat NIET gemeten is:
- Level 25. Ik vond knoop 105895 (Fel Domination, 1 rank) en 105898 (Master Summoner, 2 ranks), maar de laatste stap (de TraitCond van hun groep) is niet gedraaid. Dus level 25 is onbevestigd.
- "You need Master Summoner first": de voorwaarde tussen de twee knopen is niet gemeten. Onbevestigd.

Wat niet precies is (GEMETEN):
- De tooltip zegt "Imp, Voidwalker, Succubus, Incubus, or Felhunter Summon spell". "Your next summon" is dus te breed. Het geldt niet voor Felsteed, Dreadsteed, Inferno of Ritual of Summoning. Voorstel: "your next demon summon (Imp, Voidwalker, Succubus, Incubus or Felhunter)".
- Master Summoner (tooltip) maakt de summons 4 s sneller en 40% goedkoper (waarschijnlijk de waarde van het hoogste rank; 2 ranks, rank-verdeling niet gemeten).

## Zin 6 (Inferno, Demonology 50, r.1034): TWIJFEL

- Zelfde bewijs en dezelfde gaten als zin 1: level 50, 1 Infernal Stone, cooldown 1 uur, alleen buiten, 5 minuten: GEMETEN (tooltip 1122). Class quest in Felwood: AFGELEID uit onze eigen data (zie zin 1).
- Zelfde ontbrekende gevaar: Subjugate Demon kost een Soul Shard. Zonder shard geen overname.
- Voorstel: "... then take it over with Subjugate Demon (needs a Soul Shard)."

## Kort overzicht

| Zin | Oordeel | Reden in één regel |
|---|---|---|
| 1 | TWIJFEL | Feiten kloppen; "valt je aan" is AFGELEID; shard voor Subjugate ontbreekt |
| 2 | KLOPT | Level 26 gemeten; "rarely used" is een mening |
| 3 | KLOPT | Tooltip 704 bevestigt het (ook Horror) |
| 4 | KLOPT | Tooltip en level 20 gemeten |
| 5 | TWIJFEL | 6 s, 50%, 5 min gemeten; level 25 en Master Summoner-eerst NIET gemeten; "next summon" te breed |
| 6 | TWIJFEL | Zelfde als zin 1 |

## Niet gemeten (ter volledigheid)

- Fel Domination: level 25 en de eis "Master Summoner eerst" (laatste stap van de keten niet gedraaid).
- Het level van de Infernal en dus of Subjugate rank 1 of 2 hem aankan.
- Of de Felwood-class quest echt in Forever zo loopt: alleen onze eigen codecommentaar gelezen, geen nieuwe meting.
- Toetsen (Shift-3, Shift-F1, F3): alleen gezien in onze eigen code, niet in het spel.

## Bronnen

- Wowhead Forever-tooltips (nether.wowhead.com/forever/tooltip), 12 dec 2026: spells 1122, 1098, 11725, 704, 18288, 18708, 18709.
- wago DB2 Forever 1.60.1.71346: SpellLevels, SpellName, TraitDefinition, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond.
- Eigen code: `Modules/ForeverTrainerData.lua`, `Modules/ForeverClassQuests.lua`, `Modules/ForeverHowToPlay.lua`, `Modules/ForeverBlock_Warlock.lua`.
