# Druid en Rogue, WoW Forever: blinde ronde B (30 dec 2026)

Build 1.60.1.71619, spel "forever". Gemeten op 30 dec 2026.

Afkortingen:
- **DB2** = wago.tools-CSV van deze build, via `gamedata`.
- **TT** = `https://nether.wowhead.com/forever/tooltip/spell/<id>`, gelezen op 30 dec 2026.
- **GEMETEN** = zelf gelezen in DB2, tooltip of code. **AFGELEID** = geredeneerd.
- **GIDS** = een gids zegt het. Ik las gidsen via WebFetch: een klein model geeft de zinnen uit de pagina door. Ik zag dus niet de ruwe pagina.

Blind gewerkt: ik heb geen ander bestand onder `MidnightHelper/docs/` geopend of gezien. In de repo is niets veranderd, alleen dit bestand is nieuw.

## Uitslag in het kort

| Punt | Uitslag |
|---|---|
| D1 | KLOPT |
| D2 | KLOPT |
| D3 | FOUT: Rake hoort voor Claw (en voor de gewone Shred) |
| D4 | KLOPT |
| D5 | KLOPT |
| D6 | FOUT op een stuk: "cannot cast for 4 seconds". De rest klopt |
| D7 | KLOPT, maar er ontbreekt iets (Gift of the Wild) |
| D8 | TWIJFEL: twee zinnen niet precies, Druid in een vorm ontbreekt, geen Forever-bron voor "min 10" |
| R1 | Per richting anders. Assassination vanaf 18: FOUT. Combat vanaf 26: FOUT. Subtlety: TWIJFEL |
| R2 | KLOPT |
| R3 | TWIJFEL: 1 punt of 2 punten, bronnen verschillen |
| R4 | KLOPT |

---

## DRUID, Cat

### D1. Ravage slaat veel harder dan Shred: KLOPT

GEMETEN (DB2 SpellLevels, SpellEffect, SpellPower, SpellMisc; TT 5221 en 6785):

| Level | Ravage | Shred |
|---|---|---|
| 32-37 | r1 (6785): 435% wapenschade + 42 | r2 (6800): 200% + 32 |
| 38-41 | r1: 435% + 42 | r3 (8992): 200% + 44 |
| 42-45 | r2 (6787): 435% + 62 | r3: 200% + 44 |
| 46-49 | r2: 435% + 62 | r4 (9829): 200% + 64 |
| 50-53 | r3 (9866): 435% + 78 | r4: 200% + 64 |
| 54-57 | r3: 435% + 78 | r5 (9830): 200% + 80 |
| 58-60 | r4 (9867): 435% + 98 | r5: 200% + 80 |

- Kosten: allebei 60 Energy. Allebei 1 combo point.
- Ravage TT: "Must be prowling and behind the target". Dus ja: uit Prowl en achter de vijand.
- Shred TT: "Must be behind the target". Geen eis van Prowl (Attributes_0 mist het stealth-bit 0x20000; Ravage heeft het wel).
- AFGELEID: het wapendeel is op elk level meer dan twee keer zo groot, voor dezelfde prijs.
- Toets 3: `Modules/ForeverBlock_Druid.lua` geeft in prowl Ravage, in cat Shred. "Out of Prowl this key is Shred again" klopt met de code.

### D2. De opener: KLOPT

- Shred werkt vanuit Prowl (GEMETEN, zie D1).
- GIDS Method (29 nov 2026), https://www.method.gg/wow-forever/wow-forever-druid-leveling-guide-and-talents : level 20-30 Prowl en dan Shred van achteren. Level 30-60: "Open with Ravage, then cast Faerie Fire on your target, followed by Rake."
- GIDS rankedboost (26 dec 2026, bijgewerkt 29 dec), https://rankedboost.com/world-of-warcraft/forever/abilities/druid/ravage/ : "From level 32: Open with Ravage from Prowl, behind the target."
- GIDS games.gg (26 dec 2026), https://games.gg/world-of-warcraft/guides/wow-forever-druid-leveling-guide/ : level 20-29 Shred uit Prowl, daarna openen uit Prowl.
- Kanttekening van Method: "Stealthing with Prowl is optional when chain-killing adds". Prowl hoeft dus niet bij elke vijand. MH zegt dat niet. Het is geen fout.

### D3. De rij Prowl, Ravage, Shred, Claw, Rake, Rip: FOUT in de volgorde

Wat de gidsen zeggen:
- Alleen, Method (29 nov 2026): opener, Faerie Fire, **Rake**, dan Claw tot 5 combo points, dan Ferocious Bite. Bij 20-30: Faerie Fire, Rake, Claw, dan Rip als de vijand lang leeft, anders Ferocious Bite.
- Alleen, games.gg (26 dec 2026): opener, Faerie Fire en **Rake**, dan Claw of Shred, dan Rip of Ferocious Bite bij 4-5 combo points.
- Alleen, Warcraft Tavern (geen datum, © 2026), https://www.warcrafttavern.com/forever/guides/druid-leveling/ : Rake tenzij het doel bijna dood is, Claw als opbouwer, Shred als je erachter staat. "You won't be able to Shred much while solo".
- Groep, Warcraft Tavern Feral (geen datum), https://www.warcrafttavern.com/forever/guides/feral-druid/ : Faerie Fire, Rip bij 5 combo points, Ferocious Bite, Rake erop houden, Shred als opbouwer, Claw als je niet achter de vijand staat.

Geen enkele gids die ik las zet Claw voor Rake. MH spreekt ook zichzelf tegen: "How you play" stap 2 is Rake, stap 3 is Claw/Shred (`Modules/ForeverHowToPlay.lua` 518-521).

Hoe de rij ontstaat (GEMETEN in `Modules/ForeverHowToPlay.lua` 3853-3985):
- Per stap pakt MH de spells in de volgorde waarin ze in de zin staan. Elke toets komt één keer.
- Stap 1 is de openerzin: "Prowl ... Shred ... Claw". Daardoor staan Shred en Claw al voor Rake.
- Rake komt uit stap 2, Rip uit stap 4. Ravage wordt direct voor Shred gezet (ORDER_OPENER, 3964-3985).
- **Zonder Ravage**: Prowl, Shred (3), Claw (1), Rake (2), Rip (4).
- Ferocious Bite en Faerie Fire staan niet in de rij, maar hebben een eigen regel. Faerie Fire is er met opzet uit gelaten, want het haalt je uit Prowl (2861-2864).

Voorstel voor de rij:
- Vanaf 32: `Prowl, Ravage (3), Rake (2), Shred (3), Claw (1), Rip (4)`
- 24-31: `Prowl, Shred (3), Rake (2), Claw (1), Rip (4)`
- 20-23 (nog geen Rake): `Prowl, Shred (3), Claw (1), Rip (4)`: is al goed.

Let op bij 24-31: daar is Shred de opener. Claw blijft de opbouwer van voren.

### D4. Pounce: KLOPT

- GEMETEN (DB2, TT 9005): stun 2 seconden op alle drie de ranks (9005, 9823, 9827). 50 Energy. 1 combo point. "Must be prowling and behind the target".
- GEMETEN: bleed 9007 / 9824 / 9826 = 19 / 25 / 31 per 3 seconden, 18 seconden. Samen 114 / 150 / 186.
- "For damage, Ravage opens better": GIDS rankedboost Ravage (29 dec 2026): "Choose Ravage for upfront damage at 60 Energy, or Pounce at 50 Energy for a 2 s stun and 186 damage over 18 s." En rankedboost Pounce, https://rankedboost.com/world-of-warcraft/forever/abilities/druid/pounce/ : "Open with Pounce instead of Ravage when you want to stun the enemy first."
- Kleine aanvulling: met het talent Brutal Impact (16940) duurt de stun 3 seconden. GEMETEN, TT 16940: "Increases the stun duration of your Bash and Pounce abilities by 1 sec and reduces the cooldown of Bash by 30 sec."

### D5. Levels: KLOPT

GEMETEN (DB2 SpellLevels): Ravage 6785 = 32. Pounce 9005 = 36. Rankedboost noemt dezelfde levels.

---

## DRUID, Feral Charge (E)

### D6. FOUT op een stuk: "cannot cast for 4 seconds"

| Stuk | Uitslag | Bewijs |
|---|---|---|
| Talent, op zijn vroegst 20 | KLOPT | TT 1238122 en 16979: level 20 (GEMETEN) |
| "you charge the enemy" | KLOPT | Effect 96 = charge (GEMETEN) |
| "it cannot move ... for 4 seconds" | KLOPT | 19675: aura 26 (root), 4000 ms (GEMETEN) |
| **"cannot cast for 4 seconds"** | **FOUT** | 19675 heeft effect 68 (spell onderbreken) en aura 26 (root). Aura 27 (silence) zit er niet in (GEMETEN) |
| Cooldown 15 seconden (Bear) | KLOPT | 1238122 en 16979 (GEMETEN) |
| "as a cat you leap behind the enemy" | KLOPT | TT 414924: "Leap behind an enemy." (GEMETEN) |
| Macrotekst "in Bear Form it also stops a spell cast" | KLOPT | 414924 heeft geen interrupt en geen root, 19675 wel (GEMETEN) |
| "closer than 8 yards, does not work" | KLOPT | SpellRange 95: 8 tot 25 yard (GEMETEN) |
| `FHOWTO_EARLY_FAR_FMT`: 8 to 25 yards | KLOPT | idem |
| `FHOWTO_EARLY_FAR_FMT`: **"cannot move or cast for 4 seconds"** | **FOUT** | zelfde reden als hierboven |

De tooltip (1238122) zegt letterlijk: "Charge an enemy, immobilizing them and interrupting any spell they are casting for 4 sec." warcraft.wiki.gg/wiki/Feral_Charge (laatst bewerkt 25 okt 2026) heeft dezelfde zin bij Forever. Rankedboost Feral Charge (29 dec 2026), https://rankedboost.com/world-of-warcraft/forever/abilities/druid/feral-charge/ : "holds it in place and interrupts its spell, for 4 s".

Wat het betekent:
- Is de vijand bezig met een spell, dan stopt die spell. AFGELEID: daarna is die soort spell 4 seconden op slot, zoals bij andere interrupts. Een Forever-bron voor dat slot vond ik niet, alleen de tooltipzin.
- Is de vijand niet aan het casten, dan kan hij daarna gewoon een spell beginnen. AFGELEID uit het ontbreken van aura 27.

Kosten en cooldown per vorm (GEMETEN): Bear 5 Rage, 15 seconden. Cat gratis (geen rij in SpellPower; de Bear-versie had in dezelfde run wel een rij), **30 seconden**. MH noemt de 30 seconden van de Cat niet. Beide delen categorie 2182, dus waarschijnlijk een gedeelde cooldown (AFGELEID).

Voorstel voor de Engelse zinnen:
- Bear: `Feral Charge (a talent, 20 at the earliest): you charge the enemy. It cannot move for 4 seconds, and a spell it is casting stops. Cooldown 15 seconds.`
- FAR_FMT: `Enemy 8 to 25 yards away? %s (%s): you charge it. It cannot move for 4 seconds, and a spell it is casting stops.`
- Cat, als er ruimte is: `As a cat you leap behind the enemy. That does not hold it or stop a spell. Cooldown 30 seconds.`

---

## DRUID, buff geven vanuit een diervorm

### D7. KLOPT, met een gat

De spelregels (GEMETEN):
- Mark of the Wild (1126) en Thorns (467) kunnen niet in een diervorm (Attributes_0 bit 0x10000). Je moet er dus uit.
- Global cooldown 1,5 seconde (1126, 467, 21849, 768, 5487, 783). "Wait about two seconds" past daarbij.
- Bereik 30 yard.

De code (GEMETEN, `Modules/ForeverBlock.lua` 761-1014 en `Modules/ForeverBlock_Druid.lua`):
- Werkt alleen met de schakelaar "Mouseover on the key block" aan. Tabnaam "Keys & macros" en kop "Switches" kloppen met `enUS.lua` 7031-7035.
- Vriend onder de muis, buiten gevecht: vorm uit, dan de buff op die vriend.
- Volgende druk, niemand onder de muis, binnen 20 seconden: terug naar de vorm van daarnet.
- In een gevecht in een vorm: er gebeurt niets.
- De code doet dus wat de zin zegt.

Wat een speler mist:
1. **Gift of the Wild.** Zit je in een groep en ken je Gift of the Wild (vanaf 50, uit een boek, kost Wild Berries), dan cast Shift-X die. GEMETEN in de code (`[@mouseover,help,nodead,group] Gift of the Wild`). Gift raakt alleen je eigen groep of raid (DB2 ImplicitTarget 56; TT 21849: "all party and raid members"). Een vriend **buiten** je groep krijgt dan niets (AFGELEID). De zin "your friend gets the buff" klopt dan niet.
2. Teruggaan kost mana: Cat en Bear Form 55% van je base mana, Travel Form 20% (GEMETEN, SpellPower 768, 5487, 783). Travel Form werkt alleen buiten (TT 783).
3. Twee buffs geven? Eerst allebei, dan pas terug. Anders betaal je de vorm twee keer (AFGELEID).
4. Is je vriend verder dan 30 yard weg, dan ga je uit je vorm maar komt er geen buff (AFGELEID).

Voorstel voor een extra zin: `Two buffs? Press both keys on your friend first, then go back: changing form costs mana. In a group, once you know Gift of the Wild (from 50), Shift-X buffs your whole group, but not a friend outside it.`

Niet getest in het spel.

### D8. `FSBUFF_SW_DESC` (MH Smart Buff): TWIJFEL

| Zin | Uitslag |
|---|---|
| "For a Mage, Priest or Druid: MH makes one macro ... with your class buff" | KLOPT met de code |
| "It buffs the friendly player under your mouse, otherwise your target." | Bijna. De macro gebruikt `help`: dat is elk vriendelijk doel, ook een pet of een NPC. Heb je geen van beide, dan gebeurt er niets |
| "Put it on any bar." | KLOPT |
| "On a low-level player it picks the highest rank that works on them" | KLOPT met de code (`LEVEL_GAP = 10`, rank 1 mag altijd, leert van de fout "too low") |
| "in a fight it always uses your highest rank" | KLOPT met de code |
| "MH keeps it up to date, outside a fight." | KLOPT |
| "The key block's mouseover mode does the same on its own keys." | **Niet precies.** Het blok cast in een groep je groepsbuff (`ForeverBlock_Mage.lua` 60, `ForeverBlock_Priest.lua` 45, `ForeverBlock_Druid.lua` 90) en buft jezelf als er geen vriend is. De macro doet dat allebei niet |
| Druid in een diervorm | **Ontbreekt.** De macro haalt je buiten een gevecht uit je vorm. Nog een keer drukken binnen 20 seconden, zonder vriend onder de muis, zet je terug. In een gevecht in een vorm doet hij niets |

Eén ding hangt aan het laatste punt: de "terug"-druk kijkt of er iemand onder de muis zit. Dat staat zo in de code (GEMETEN); in het spel niet getest.

De levelgrens "leerlevel min 10":
- https://warcraft.wiki.gg/wiki/Buff (laatst bewerkt 22 nov 2026): "the target cannot receive a buff with a spell level greater than their level + 10." Zelfde formule als de code.
- Die pagina noemt geen spelversie en noemt Forever niet. Het is dus alleen een aanwijzing.
- Alleen als zoekfragment gezien (de pagina gaf 404): de Forever-addon Keepward, "a level 12 gets Mark of the Wild rank 2, not rank 7". Past bij de regel, maar geeft geen formule.
- **Een bron die de regel voor Forever noemt, vond ik niet.** Ook niet na een tweede zoekronde. Meten in het spel is de enige zekerheid. De code vangt het deels op, want hij leert van de foutmelding.

Voorstel:
`For a Mage, Priest or Druid: MH makes one macro, "MH Smart Buff", with your class buff (Arcane Intellect, Power Word: Fortitude or Mark of the Wild). It buffs the friend under your mouse, otherwise your friendly target. Put it on any bar. On a low-level player it picks the highest rank that works on them; in a fight it always uses your highest rank. MH keeps it up to date, outside a fight. Druid: outside a fight it takes you out of your animal form first. Press it again within 20 seconds, with no friend under your mouse, to go back. In a fight it does nothing in a form. Paladins have Smart Bless for this. The key block's mouseover mode is much like it on its own keys, but there it uses your group buff in a group, and buffs you when there is no friend.`

---

## ROGUE

### R1. Garrote (1) als vaste knop na Stealth: per richting anders

Feiten (GEMETEN): Garrote 14, 50 Energy, bleed over 18 seconden, 1 combo point. Ambush 18, 60 Energy, 250% wapenschade + 70 (rank 1), dagger, 1 combo point. Cheap Shot 26, 60 Energy, 4 seconden stun, 2 combo points.

| Level | Assassination (dagger) | Combat | Subtlety |
|---|---|---|---|
| 14-17 | Garrote: goed, de enige van de drie | Garrote: goed | Garrote: goed |
| 18-25 | **Ambush duidelijk beter** bij gewone vijanden | Zonder dagger Garrote: goed. Met dagger Ambush | Gidsen verschillen |
| 26-39 | **Ambush**. Cheap Shot bij een gevaarlijke vijand | **Cheap Shot duidelijk beter**. Garrote tweede | Gidsen verschillen |
| 40+ | **Ambush** | **Cheap Shot** (met daggers Ambush) | Ambush-build: Ambush. Bleed-build: Garrote |

Bij 14-17: Warcraft Tavern waarschuwt dat elke vijand met een Stealth-opener beginnen je op laag level "can seriously slow you down".

**Assassination: FOUT als standaard vanaf 18.**
- GIDS Warcraft Tavern leveling (© 2026), https://www.warcrafttavern.com/forever/guides/rogue-leveling/ : "Use Stealth + Ambush to engage combat". Cheap Shot bij gevaarlijke vijanden.
- GIDS Warcraft Tavern Assassination (geen datum), https://www.warcrafttavern.com/forever/guides/assassination-rogue/ : "Start in Stealth and use Ambush to engage your target."
- GIDS rankedboost Ambush (29 dec 2026), https://rankedboost.com/world-of-warcraft/forever/abilities/rogue/ambush/ : Assassination opent met Ambush, of met Garrote als het doel 18 seconden overleeft.
- GIDS Method (14 nov 2026), https://www.method.gg/wow-forever/wow-forever-rogue-leveling-guide-and-talents : "Out of Stealth, you should look to Garrote if the target will survive the entire duration, and Ambush otherwise."
- MH zegt zelf in "How you play" stap 3 al eerst Ambush, dan Garrote (`ForeverHowToPlay.lua` 788). De rij spreekt dat tegen.

**Combat: FOUT als standaard vanaf 26. Tot 25 zonder dagger: KLOPT.**
- GIDS gamingcy (26 dec 2026), https://gamingcy.com/blog/wow-forever-rogue-leveling-guide : "Cheap Shot (26) is the best opener for Combat: the mob is stunned while you build points."
- GIDS Warcraft Tavern leveling: "Start with Stealth and open with Cheap Shot. Alternatively, walk up to mobs and attack directly." En: "If you play Combat with Daggers, use Ambush instead."
- GIDS games.gg (27 dec 2026), https://games.gg/world-of-warcraft/guides/wow-forever-rogue-leveling-guide-1-60/ : "Open from Stealth with Cheap Shot on anything that can be stunned, or Garrote for extra damage."
- GIDS rankedboost Cheap Shot (29 dec 2026): "From level 26: Stun from Stealth with Cheap Shot."
- Zachter: Warcraft Tavern Combat (geen datum): "Cast Garrote/Cheap Shot as an opener if you use any other weapon". Die noemt beide.
- MH zegt zelf in stap 2: "Garrote ... or with Cheap Shot (V, from 26)" (`ForeverHowToPlay.lua` 808).

**Subtlety: TWIJFEL, de gidsen verschillen.**
- Voor Ambush: Method leveling ("As Subtlety you should always Ambush where possible"), gamingcy ("Subtlety opens with Ambush"), Warcraft Tavern Ambush-build.
- Voor Garrote: Warcraft Tavern Bleed-build ("Use Stealth + Garrote to engage combat."), Method talenten, eindspel (10 dec 2026: "prioritises 100% uptime of Garrote where possible"), kami-labs (simulatie 15 nov 2026: Premeditation, Garrote als die niet loopt, dan Ambush).
- Zonder dagger is Garrote gewoon goed.
- MH zegt zelf: "Icy Veins: always open with Garrote" (`ForeverHowToPlay.lua` 830). Icy Veins gaf 403. Dat citaat kon ik **niet** controleren.

Voorstel voor de rij, na Stealth:
- Assassination: `Ambush (2)` vanaf 18 met een dagger in de main hand. Anders `Garrote (1)`.
- Combat: vanaf 26 `Cheap Shot (V)`. Daarvoor, of met een vijand die niet te stunnen is, `Garrote (1)`. Met een dagger vanaf 18 `Ambush (2)`.
- Subtlety: laat `Garrote (1)` staan en noem Ambush ernaast. Dat is een keuze voor Rob, geen fout.
- Zin erbij: `Garrote (1) is for an enemy that lives long enough for the 18-second bleed.`

Bijvangst (GIDS, games.gg 27 dec 2026): een hotfix van 7 december gaf Garrote en Rupture 18% meer schade. Ik zag geen Blizzard-bron. Gidsen van voor 7 december, zoals Method van 14 november, kunnen Garrote dus wat te laag inschatten.

### R2. Garrote uit Stealth, achter de vijand: KLOPT

- GEMETEN (TT 703): "Must be stealthed and behind the target".
- Geen wapeneis: geen rij voor 703 in SpellEquippedItems. In dezelfde run hadden 8676 (Ambush), 53 (Backstab) en 1833 (Cheap Shot) wel een rij.
- "Out of Stealth this key is Sinister Strike again": de code vult hier de knop van dat moment in. Toets 1 is Mutilate, Hemorrhage of Sinister Strike, wat je kent (`Modules/ForeverBlock_Rogue.lua`). De zin klopt dus zolang die naam wordt ingevuld (`OPENER_BACK_FMT` gebruikt `%s`).

### R3. Dirty Deeds: TWIJFEL over 1 of 2 punten

Letterlijk (GEMETEN, TT 14082, opnieuw gelezen): "Reduces the Energy cost of your Cheap Shot and Garrote abilities by 20, and your Garrote ability no longer requires you to be behind your target."

- GEMETEN: het talent heeft 2 punten. Punt 1 = -10 Energy, punt 2 = -20 Energy.
- GEMETEN: 14082 heeft in SpellEffect maar één effect, de kosten. "Niet meer van achteren" staat nergens als los effect per punt. In dezelfde run kwamen er wel rijen voor 703 en 14079.
- De tekst noemt geen voorwaarde per punt. Dus: vanaf 1 punt (AFGELEID).
- **Maar** rankedboost Garrote (29 dec 2026), https://rankedboost.com/world-of-warcraft/forever/abilities/rogue/garrote/ : "With 2 points: you no longer have to stand behind the enemy to use it."
- Blazingboost (geen datum) noemt "Dirty Deeds now also lets you use Garrote from in front of your target", zonder iets over punten.
- Niemand van deze bronnen laat een meting in het spel zien.

De code (GEMETEN): `KnownAny` (`ForeverHowToPlay.lua` 1950-1960) is waar als `IsPlayerSpell(14082)` waar is, of `IsSpellKnown(14082)`. Er is maar één id voor beide punten. MH zegt dus al bij 1 punt "it works from the front too" (AFGELEID; niet in de client getest).

Voorstel, veilig in beide gevallen:
- Zonder talent: `Opening from Stealth? Garrote (1), from behind the enemy. With 2 points in the talent Dirty Deeds it works from the front too.`
- De "Thanks to your talent"-regel alleen tonen bij 2 van de 2 punten.
- Of eerst meten: een Rogue met precies 1 punt, Stealth, voor de vijand staan, Garrote.

### R4. Ambush en Cheap Shot: KLOPT

GEMETEN (DB2 en TT 8676, 1833, 703):
- Ambush: level 18, uit Stealth, achter de vijand, dagger in de main hand.
- Cheap Shot: level 26, stun 4 seconden, uit Stealth. Hoeft **niet** achter de vijand. Een melee-wapen is nodig.
- Garrote: level 14.
- warcraft.wiki.gg/wiki/Rogue_abilities_(Forever) (laatst bewerkt 5 nov 2026) geeft dezelfde levels.

---

## Controles

- Elk leeg filter had een treffer in dezelfde run: 414924 in SpellPower (1238122 had wel een rij), 703 in SpellEquippedItems (8676, 53, 1833 wel), "achter de vijand" bij 14082 (703 en 14079 gaven wel rijen).
- Een id dat ik niet zag, kan nog steeds bestaan. Serverregels staan niet in DB2.

## Niet gevonden of niet te lezen

- Icy Veins en mobalytics: 403. Niet opnieuw geprobeerd. Het citaat "Icy Veins: always open with Garrote" is dus niet nagekeken.
- Wowhead Forever-gids voor Feral (bijgewerkt 2 dec 2026): de pagina laadde, maar zonder gidstekst.
- Een Forever-bron voor de regel "leerlevel min 10" bij buffs.
- Een Forever-bron voor het slot van 4 seconden op een spellsoort na Feral Charge.
- Een meting van Dirty Deeds met 1 punt.
- Niets is in het spel zelf getest.
