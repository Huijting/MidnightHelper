# Releasepoort Warlock, ronde B (onafhankelijk), deel 2: punten 7-14 (12 dec 2026)

Gecontroleerd voor WoW Forever, gelezen als een beginnende speler. Alleen gelezen en gemeten, niets veranderd.

Bronnen:
- Wowhead Forever tooltip-JSON (nether.wowhead.com/forever/tooltip), opgehaald 12 dec 2026 (deels uit cache, max 3 dagen oud).
- wago.tools DB2, Forever-build 1.60.1.71346 (via `tools/gamedata.py`).
- De code in `Modules/ForeverMacros.lua` (WarlockDemonSacTpl r.395-405, rijen fear/demonbutton/summon r.498-506,
  demonsac r.810-812, ClassRow r.622-657).

Talentlevel = TraitCond SpentAmountRequired + 10. Gemeten keten TraitDefinition -> TraitNodeEntry -> node -> groep ->
TraitCond:

| Talent | TraitCond | Spent | Level |
|---|---|---|---|
| Demonic Pact 425464 | 43503 | 30 | 40 |
| Fel Domination 18708 | 43506 | 15 | 25 |
| Demonic Sacrifice 18788 | 43507 | 10 | 20 |
| Amplify Curse 18288 | 43501 | 10 | 20 |

## Telling: FOUT 0, TWIJFEL 3

- TWIJFEL: 7-code (kleine melding in het venster), 8 (Banish pas vanaf 28), 13 ("oil works on top" niet bewezen).
- Geen enkele zin is aantoonbaar fout.

---

## 7. FMAC_S_WARLOCK_DEMONSAC + WarlockDemonSacTpl

**Tekst: KLOPT. Code: TWIJFEL (klein).**

Wat klopt:
- "2-hour buff": GEMETEN. Tooltip 18788 Demonic Sacrifice: "...effect that lasts 2 hrs. The effect is canceled if any
  Demon is summoned."
- "Pick a different demon ... or the buff is gone": GEMETEN. Tooltip 425464 Demonic Pact: "no longer cancelled by
  summoning a different Demon pet. Resummoning the sacrificed pet will still cancel the effect."
- "Comes with Demonic Pact (from level 40)": GEMETEN (TraitCond 43503, spent 30 = level 40).
- Toetsen gelijk aan de Summon-macro: GEMETEN in de code. Beide gebruiken
  `[mod:shift] {697}; [mod:ctrl] {712}; [mod:alt] {691}; {688}`.
- Werkt het in één druk? AFGELEID: ja. 18788 heeft geen rij in SpellCooldowns, dus geen global cooldown. Ter controle:
  5782, 1120 en 6201 hebben wel StartRecoveryTime 1500. Eerst gaat de demon weg, daarna start de summon.
- Zonder Demonic Pact geeft de code geen macro. Dat klopt: zonder Pact breekt élke summon de buff (GEMETEN, 18788).

Waar de speler zich kan vergissen (AFGELEID, de tekst waarschuwt er al voor):
- Zonder Shift, Ctrl of Alt komt er een Imp.
- Heb je de Imp geofferd en druk je de kale toets? Dan roep je de Imp terug en is de buff weg. De zin "Pick a
  different demon" dekt dit.

Code-twijfel (AFGELEID, uit de code):
- WarlockDemonSacTpl geeft zonder Pact altijd `FMAC_WHY_LEVEL_FMT` = "(from level 40)".
- Ook een speler van level 45 of 50 die Pact níet koos, ziet dus "(from level 40)". Dat leest als "nog te laag", terwijl
  het talent ontbreekt.
- ClassRow maakt dat onderscheid wel voor de `need`-spell (te laag = LEVEL, anders WHY_TRAIN). De tplFn doet het niet.
- Klein, want de beschrijving zegt erbij "Comes with Demonic Pact". Advies: boven het talentlevel een talentreden tonen
  in plaats van de levelreden.

## ClassRow met tplFn + tplShort (r.622-657)

**KLOPT.**

- AFGELEID uit de code: eerst wordt gekeken of de `need`-spell (18788) bekend is, dan pas wordt tplFn aangeroepen.
- Geeft tplFn nil, dan stopt de rij met de reden van tplFn.
- tplShort wordt pas gebruikt als `#body > MAX_LEN`, dus nadat tplFn al een template gaf. Pact is dan zeker bekend.
- Voor de demonsac-rij is tplShort dezelfde macro, alleen zonder de spellnaam achter `#showtooltip`. Dat is goed.
- Kleine kanttekening (AFGELEID): de lengte van de tplShort-body wordt niet opnieuw gecontroleerd. Voor deze rij is
  dat geen probleem. De korte versie is ongeveer 20 tekens korter, en dat is ruim genoeg.
- Kanttekening voor later: tplShort is één vaste tekst. Laat een tplFn ooit verschillende templates kiezen, dan negeert
  tplShort die keuze. Nu speelt dat niet.

## 8. FMAC_C_WARLOCK_FEAR

**TWIJFEL.**

- Code: `/petfollow [nomod,@mouseover,noexists]` en
  `/cast [mod:ctrl,@mouseover,harm,nodead][mod:ctrl] {710}; [@mouseover,harm,nodead][] {5782}`.
- "Fears the enemy under your mouse, else your target": KLOPT (code).
- "Ctrl = Banish instead": belooft te veel voor een beginner.
  - GEMETEN: tooltip 710 Banish zegt "Requires level 28" en "Only works on Demons and Elementals."
  - De rij verschijnt al vanaf level 8 (need 5782 Fear).
  - Van level 8 tot 27 doet Ctrl dus niets. Ook daarna werkt Banish alleen op Demons en Elementals.
  - Advies: "Ctrl = Banish (from level 28, only Demons and Elementals)".
- "then your demon comes back first": KLOPT voor het gewone geval: geen muis op een unit en geen modifier.
- Randgeval (AFGELEID): staat er een vriendelijke of dode unit onder je muis, dan gaat Fear naar je target, maar komt
  de demon níet terug. `noexists` is dan onwaar. Klein; mag blijven zoals het is.

## 9. FMAC_C_WARLOCK_DEMONBUTTON

**KLOPT.**

- "Sacrifice kills it for a shield": GEMETEN. Tooltip 7812 Sacrifice: "Sacrifices the Voidwalker, giving its owner a
  shield that will absorb 319 damage for 30 sec".
- "a new one costs a Soul Shard": GEMETEN. SpellReagents 697 = 1x item 6265 (Soul Shard). Ook 691 en 712 kosten er
  één; 688 (Imp) heeft geen reagent-rij.
- Kanttekening (GEMETEN + AFGELEID): Sacrifice heeft "Requires level 16". De rij staat er vanaf level 10 (need 697).
  Een Voidwalker onder 16 heeft de knop dus nog niet. Niet fout, de zin belooft geen level.

## 10. FMAC_C_WARLOCK_SUMMON

**KLOPT.**

- "Fel Domination too (a talent, from level 25)": GEMETEN (TraitCond 43506, spent 15 = level 25; tooltip 18708 "Talent").
- In dezelfde druk: GEMETEN dat 18708 StartRecoveryTime 0 heeft (geen global cooldown), met RecoveryTime 300000
  (5 min). AFGELEID: daarom start de summon direct na Fel Domination.
- AFGELEID: zit Fel Domination op cooldown of heb je het talent niet, dan geeft regel 1 een foutje, maar de summon gaat
  gewoon door. Geen schade.

## 11. FHOWTO_EARLY_SHARD_FMT (Drain Soul)

**KLOPT.**

- GEMETEN, tooltip 1120 Drain Soul (level 10): "Non-trivial targets killed by Drain Soul will always grant you a Soul
  shard."
- "as the last hit" = "killed by Drain Soul": KLOPT.
- "not from grey, too-easy enemies" = "non-trivial": AFGELEID. "Trivial" is in WoW de term voor grijze vijanden.

## 12. ForeverBlock_Warlock.lua SHIFT-Q, Amplify Curse

**KLOPT.**

- GEMETEN, tooltip 18288 Amplify Curse (Talent, 3 min cooldown): "Increases the effect of your next Curse of Weakness
  or Bane of Agony by 50%, or your next Curse of Exhaustion by 20%. Lasts 30 sec."
- "(talent)" klopt. Het talent komt op level 20 (GEMETEN, TraitCond 43501). De zin noemt geen level, en hoeft dat ook niet.

## 13. FWADV_WLK_7 (Firestone, Spellstone, wizard oil)

**TWIJFEL** (alleen het stuk "a wizard oil works on top").

Wat klopt (GEMETEN, tooltips):
- 6366 Create Firestone: level 28.
- 2362 Create Spellstone: level 36.
- 20746 Lesser Wizard Oil: Requires Level 30.
- 20750 Wizard Oil: Requires Level 40.
- "on your weapon": GEMETEN.
  - Item 1254 Lesser Firestone: "Use: Imbues your weapon with Fire...".
  - Item 5522 Spellstone: "Imbues your weapon with Shadow...".

Wat niet bewezen is, "a wizard oil works on top":
- GEMETEN, de keten ItemXItemEffect -> ItemEffect -> SpellEffect:
  - Steen 1254 -> spell 758, Effect 360.
  - Spellstone 5522 -> spell 1237152, Effect 360.
  - Lesser Wizard Oil 20746 -> spell 25119, Effect 54.
  - Wizard Oil 20750 -> spell 25121, Effect 54.
- Effect 54 is de klassieke tijdelijke wapen-enchant. De stenen gebruiken een ánder effect.
- AFGELEID: daarom bezetten steen en oil waarschijnlijk niet hetzelfde plekje en overschrijft de een de ander niet.
- Dit is niet in het spel gemeten. Wat Effect 360 precies doet, staat niet in deze tabellen.
- Advies: zet het op de TESTLIJST. Eerst de steen gebruiken, dan de oil, en kijken of beide nog op het wapen staan
  (wapen-tooltip of buffbalk).

## 14. FRACE_GNO_C_WLK (Eureka! bij de Warlock)

**KLOPT.** Mijn eerdere vermoeden van een FOUT is door de meting weggenomen.

De tooltip 1259821 zegt alleen "non-periodic damaging abilities". Dat leek in strijd met "full bonus on every tick".
Maar de spell heeft drie effecten met elk een eigen spell-lijst.

GEMETEN, SpellEffect 1259821 (alle drie: Effect 6, aura 108):
- index 0: MiscValue 14, -10. Lijst (class mask) 541165 / 8650880.
- index 1: MiscValue 0, +10. Lijst 524773 / 8388736.
- index 2: MiscValue 22, +10. Lijst 16392 / 262144.

AFGELEID, uit de bekende nummering van spell-modifiers: 14 = kosten, 0 = schade, 22 = periodieke schade (ticks).
Dat past bij de tooltip: 10% minder mana, 10% meer schade.

GEMETEN, SpellClassOptions (class set 5 = Warlock):

| Spell | Mask | Kosten -10% | Schade +10% | Ticks +10% |
|---|---|---|---|---|
| Corruption 172 | 2 | nee | nee | nee |
| Immolate 348 | 4 | ja | ja | nee |
| Drain Life 689 | 8 | ja | nee | ja |
| Drain Soul 1120 | 16384 | ja | nee | ja |
| Wrack 1316697 | 262144 (2e veld) | ja | nee | ja |
| Shadow Bolt 686 (controle) | 1 | ja | ja | nee |

Dat is precies wat de tekst zegt:
- Corruption krijgt niets.
- Immolate kost minder en de eerste klap doet meer, maar het branden niet.
- Drain Life, Drain Soul en Wrack krijgen de bonus op elke tick.

Restpunt (AFGELEID): dat het branden van Immolate écht geen bonus krijgt, hangt af van hoe de server "schade +10%"
toepast op ticks. De data zegt van niet. De in-game controle in het combat log staat al op de TESTLIJST (zie het
zinnenbestand, "Open"). Laat die staan.

Voor de speler: de spelltooltip zegt "non-periodic", maar de tekst zegt "every tick" voor de drains. Dat kan verwarren.
De tekst klopt wel met de data.
