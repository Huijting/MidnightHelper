# Releasepoort Warlock, ronde B (onafhankelijk), deel 1 (12 dec 2026)

**Telling: FOUT 0, TWIJFEL 1**

Gecontroleerd: zinnen 1 tot en met 6 uit Deel 1 van `RELEASEPOORT_WARLOCK_ZINNEN_2026-12-12.md`, voor WoW Forever (build 1.60.1.71346).
De zinnen staan in `Modules/ForeverHowToPlay.lua`: r.440, r.461, r.476 (class-blok) en r.1008, r.1031, r.1034 (rol-blok).
Ik heb niets aan de code veranderd. Ik heb geen andere A/B-rapporten gelezen.

Bronnen (allemaal 12 dec 2026):
- Tooltips: `nether.wowhead.com/forever/tooltip`, via `tools/gamedata.py`.
- DB2: wago.tools, build 1.60.1.71346, via `tools/gamedata.py`.
- Code: `ForeverBlock_Warlock.lua`, `ForeverClassQuests.lua`, `ForeverTrainer.lua`, `ForeverTrainerData.lua` en `ForeverTalentNext.lua`.

GEMETEN = met eigen ogen gezien in een bron hierboven. AFGELEID = beredeneerd, niet gezien.

---

## Zin 1: class-blok, Inferno (r.440): KLOPT

> "**Inferno** (50) is on **F3**. You learn it from a class quest in Felwood, not from the trainer. Each cast needs an
> Infernal Stone. Cooldown 1 hour. Only outdoors. The Infernal obeys you for 5 minutes; after that you must take it over
> with Subjugate Demon, or it attacks you."

| Bewering | Uitslag | Bron |
|---|---|---|
| Level 50 | klopt, GEMETEN | Tooltip 1122: "Requires level 50" |
| Op F3 | klopt, GEMETEN | `ForeverBlock_Warlock.lua` r.67: `["F3"] = { base = "Inferno" }` |
| Uit een class quest in Felwood | klopt, GEMETEN | `ForeverClassQuests.lua` r.429-445: keten 7601-7602-7603, `spell = 1122, level = 50`. Startnpc's: Niby the Almighty (npc 14469, zone 361 = Felwood, 41.4, 44.8) en Impsy (14470, zone 361), allebei uit hun npc-tooltip. Dat 7603 de beloning is, heb ik niet zelf opnieuw gemeten: het staat in het code-commentaar (Wowhead Forever 7603, check van 17 nov 2026). |
| Niet van de trainer | klopt, GEMETEN | `ForeverTrainerData.lua` heeft geen Inferno-regel. De zoekopdracht vond wel andere Warlock-spells in hetzelfde bestand, dus de zoekopdracht werkte. `ForeverTrainer.lua` r.45 zet 1122 bij de spells die uit een quest komen. |
| Infernal Stone per cast | klopt, GEMETEN | Tooltip 1122: "Reagents: Infernal Stone" |
| Cooldown 1 uur | klopt, GEMETEN | Tooltip 1122: "1 hour cooldown" |
| Alleen buiten | klopt, GEMETEN | Tooltip 1122: "Can only be used outdoors." |
| 5 minuten gehoorzaam, daarna Subjugate Demon | klopt, GEMETEN | Tooltip 1122: "under the command of the caster for 5 min. Once control is lost, the Infernal must be Subjugated to maintain control." |
| "or it attacks you" | klopt waarschijnlijk, AFGELEID | De tooltip zegt dit **niet** letterlijk. Wel zegt hij "control is lost". SpellEffect van 1122 (effect 28, summon) wijst naar SummonProperties 6632 met `Flags_0 = 1`. In de vlaggennamen van TrinityCore heet bit 0x1 "AttackSummoner". Dat is uit mijn geheugen, dus AFGELEID. |

Lezen als beginner: de zin klopt. Er staan twee dingen niet in.
- Subjugate Demon kost een Soul Shard (tooltip 1098/11725/11726, GEMETEN). Dat staat wel in hetzelfde blok (r.463), maar bij het 30-regeltje, ver van Inferno.
- Subjugate Demon duurt zelf ook maar "up to 5 min" (GEMETEN). Daarna moet je het opnieuw doen.

Rangen van Subjugate Demon (tooltips, GEMETEN):
- Rang 1 (1098, level 30): werkt tot level 45.
- Rang 2 (11725, level 44): werkt tot level 59.
- Rang 3 (11726, level 58): werkt tot level 74.

Rang 1 is dus te laag voor een Infernal van level 50 of hoger. Wie bij de trainer bijkoopt, heeft op level 50 rang 2.

Open punt: welk level krijgt de Infernal?
- De npc-tooltip van Infernal (npc 89) zegt "Level 60 Demon" (GEMETEN).
- SummonProperties 6632 heeft géén bit 0x100 ("UseCreatureLevel"). Daarom krijgt de Infernal waarschijnlijk jouw level (AFGELEID).
- Als hij tóch level 60 is, werkt rang 2 (max 59) niet. Dan valt hij je op level 50-57 aan.
- Niet gemeten. **Voorstel TESTLIJST:** op level 50+ Inferno casten, het level van de Infernal aflezen, en na 5 minuten Subjugate Demon proberen.

**Voorstel (optioneel, geen fout):** zet in de zin erbij dat het een Soul Shard kost: "...take it over with Subjugate Demon
(costs a Soul Shard; keep one ready), or it attacks you."

## Zin 2: class-blok, "What comes later" 20 (r.461): KLOPT

> "Curse of Tongues (from 26) is rarely used."

- **Level 26: GEMETEN.** De tooltip van 1714 zegt "Requires level 26". `ForeverTrainerData.lua` heeft ook `l=26` (1714), plus rang 2 op 50 (11719).
- **"Rarely used": AFGELEID.** Dit is een oordeel. Je mag maar één Curse per Warlock op een vijand hebben (tooltip 704, GEMETEN). Daarom kies je bij het levelen meestal een andere Curse.
- **Botst niet met het blok.** Op dezelfde regel staat "Neither is on the block: put them on your own bar". `ForeverBlock_Warlock.lua` r.98-99 zet Curse of Tongues bij `listed` (niet op een toets), GEMETEN.

**Voorstel (optioneel):** zeg in een paar woorden wat het doet. Dan weet een beginner wanneer het tóch handig is. Volgens de
tooltip van 1714 (GEMETEN): "increasing the casting time of all spells by 50% ... Lasts 30 sec." Bijvoorbeeld:
"Curse of Tongues (from 26: an enemy caster casts 50% slower for 30 seconds) is rarely used."

## Zin 3: class-blok, beginnersfout Fear (r.476): KLOPT

> "... Watch where it runs. (Curse of Recklessness does not help here: an enemy with that curse ignores Fear.)"

- **GEMETEN.** Tooltip 704 Curse of Recklessness (level 14): "Cursed enemies will not flee and will ignore Fear and Horror effects."
- **Botst niet met het blok.** Het rol-blok zegt hetzelfde (r.1016: "That enemy ignores Fear").
- **Lezen als beginner:** de zin waarschuwt goed. Hij voorkomt dat je Recklessness zet op een vijand die je wilt laten vluchten.
- **Kleinigheid:** Curse of Recklessness wordt in het class-blok verder niet voorgesteld. De 14-regel op r.459 noemt hem niet. Geen fout: de zin legt zelf uit wat de curse doet.

## Zin 4: Affliction 20, Amplify Curse (r.1008): KLOPT

> "Amplify Curse (**Shift-3**, a talent): your next Curse of Weakness or Bane of Agony is 50% stronger, or your next Curse
> of Exhaustion 20%; use it within 30 seconds; cooldown 3 minutes."

| Bewering | Uitslag | Bron |
|---|---|---|
| Talent, level 20 | klopt, GEMETEN | TraitDefinition 135447 (spell 18288), dan NodeEntry 130646 (MaxRanks 1), TraitNode 105916, groep 11627, TraitCond 43501 met `SpentAmountRequired 10`. Dus 10 + 10 = level 20. |
| Shift-3 | klopt, GEMETEN | `ForeverBlock_Warlock.lua` r.66: `["SHIFT-3"] = { base = "Amplify Curse" }` |
| 50% en 20% | klopt, GEMETEN | Tooltip 18288: "Increases the effect of your next Curse of Weakness or Bane of Agony by 50%, or your next Curse of Exhaustion by 20%." |
| 30 seconden | klopt, GEMETEN | Tooltip 18288: "Lasts 30 sec." |
| Cooldown 3 minuten | klopt, GEMETEN | Tooltip 18288: "3 min cooldown" |

Lezen als beginner, twee kleine dingen (geen fout):
- **Curse of Exhaustion heb je op 20 nog niet.** Het is een talent op level 25: TraitCond 43500 heeft `SpentAmountRequired 15` (GEMETEN). Je kunt het pas nemen ná Amplify Curse: TraitEdge 136547 loopt van 105916 (Amplify Curse) naar 105913 (Curse of Exhaustion), GEMETEN.
- **Curse of Weakness zit vanaf 20 niet meer op een toets.** Hetzelfde class-blok zegt op r.449: "From 20, Curse of the Elements takes over this key" (Shift-V). Wat overblijft op een toets is Bane of Agony op **5** (r.451). Daar heb je Amplify Curse dus voor nodig. De zin laat de speler niets verkeerds doen.

**Voorstel (optioneel):** "Amplify Curse (**Shift-3**, a talent): press it just before Bane of Agony (**5**): 50% stronger.
Later also Curse of Weakness (50%) or the talent Curse of Exhaustion (20%). Use it within 30 seconds; cooldown 3 minutes."

## Zin 5: Demonology 20, Fel Domination (r.1031): TWIJFEL

> "Fel Domination (**Shift-F1**, a talent; you need Master Summoner first) at 25: your next summon is 6 seconds faster
> and 50% cheaper; cooldown 5 minutes."

| Bewering | Uitslag | Bron |
|---|---|---|
| Talent, level 25 | klopt, GEMETEN | TraitDefinition 135426 (spell 18708), dan NodeEntry 130625, TraitNode 105895, groep 11633, TraitCond 43506 met `SpentAmountRequired 15`. Dus 15 + 10 = level 25. |
| Shift-F1 | klopt, GEMETEN | `ForeverBlock_Warlock.lua` r.68: `["SHIFT-F1"] = { base = "Fel Domination" }` |
| Eerst Master Summoner | klopt, GEMETEN | TraitEdge 131987: `LeftTraitNodeID 105898` (Master Summoner) naar `RightTraitNodeID 105895` (Fel Domination), Type 2. Master Summoner zelf is level 20 (TraitCond 43507, `SpentAmountRequired 10`), GEMETEN. |
| 6 seconden sneller | klopt, GEMETEN | Tooltip 18708: "casting time reduced by 6 sec" |
| 50% goedkoper | half, GEMETEN | Tooltip 18708: "its Mana cost reduced by 50%". Het gaat alleen om **mana**. |
| Cooldown 5 minuten | klopt, GEMETEN | Tooltip 18708: "5 min cooldown" |
| "your next summon" | **te ruim**, GEMETEN | Tooltip 18708: "Your next Imp, Voidwalker, Succubus, Incubus, or Felhunter Summon spell". Dus alleen die vijf demonen. |

Waarom TWIJFEL? Een beginner leest "your next summon" en "50% cheaper". Dan kan hij twee dingen verkeerd doen.
- **Hij verspilt de cooldown.** Hij drukt Shift-F1 en dan Inferno (**F3**, dat staat in hetzelfde blok) of zijn paard (Felsteed/Dreadsteed). Volgens de tooltip helpt Fel Domination daar niet. Zijn 5 minuten cooldown is dan weg. AFGELEID uit de tooltiptekst.
- **Hij denkt dat de Soul Shard niet meer nodig is.** Summon Voidwalker (697) kost een Soul Shard, 100% basis-mana en duurt 10 seconden (tooltip 697, GEMETEN). Fel Domination haalt alleen de helft van de mana eraf. De Soul Shard blijft nodig.

Kleinigheid (niet meegeteld): Master Summoner heeft 2 punten (NodeEntry 130628, MaxRanks 2, GEMETEN). Of je allebei
de punten nodig hebt vóór Fel Domination, heb ik niet gemeten. Dat hoort bij de TESTLIJST, niet in de zin.

**Voorstel:** "Fel Domination (**Shift-F1**, a talent; you need Master Summoner first) at 25: your next Imp, Voidwalker,
Succubus or Felhunter comes 6 seconds faster and costs half the mana (a Soul Shard is still needed); cooldown 5 minutes."

## Zin 6: Demonology 50, Inferno (r.1034): KLOPT

> "Inferno (**F3**, class quest in Felwood): an Infernal; 1 Infernal Stone each time; cooldown 1 hour; only outdoors. It
> obeys you for 5 minutes, then take it over with Subjugate Demon."

- Alles is hetzelfde gemeten als bij zin 1: F3, de quest in Felwood, de Infernal Stone, 1 uur, buiten, 5 minuten en Subjugate Demon. Bronnen: tooltip 1122, `ForeverBlock_Warlock.lua` r.67 en `ForeverClassQuests.lua`. Alles GEMETEN.
- **Botst niet met zin 1.** Deze zin is alleen korter: "or it attacks you" staat er niet in.
- Ook hier kan een beginner het missen dat Subjugate Demon een Soul Shard kost.

**Voorstel (optioneel):** gelijk trekken met zin 1: "...then take it over with Subjugate Demon (a Soul Shard), or it
attacks you."

Hetzelfde open punt als bij zin 1 (level van de Infernal tegenover rang 2 van Subjugate Demon) hoort op de TESTLIJST.

---

## Kort

- FOUT: geen.
- TWIJFEL: zin 5. "Your next summon" en "50% cheaper" beloven te veel. Het werkt alleen voor Imp, Voidwalker, Succubus,
  Incubus en Felhunter, en alleen de mana wordt goedkoper. De Soul Shard blijft nodig.
- Optionele verbeteringen: zin 1 en 6 (Soul Shard noemen bij Subjugate Demon), zin 2 (zeggen wat Curse of Tongues doet)
  en zin 4 (Bane of Agony op 5 noemen).
- TESTLIJST:
  - Welk level heeft de Infernal? Werkt Subjugate Demon rang 2 erop?
  - Moet Master Summoner 2/2 zijn voordat je Fel Domination kunt nemen?
