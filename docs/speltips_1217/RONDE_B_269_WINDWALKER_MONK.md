# Ronde B — speelkaart 269 Windwalker Monk (12.1.7, interface 120107)

Onafhankelijke tweede blik op ronde A. Alleen gelezen en gemeten; geen code of locales aangeraakt.
Datum: 14 dec 2026. Spel-data: DB2 build 12.1.7.71423 (wago.tools, via `tools/gamedata.py`).

## Uitslag

- **Punt 1 (S1-quizfout): BEVESTIGD.** De fout is echt. A's nieuwe tekst klopt en lost hem op.
- **Punt 2 (W4 "costs little Chi"): BEVESTIGD.** Blackout Kick kost 3 Chi. A's nieuwe tekst klopt.
- **Punt 3 (Strike of the Windlord of Whirling Dragon Punch): BEVESTIGD, de kaart blijft op Whirling Dragon Punch.**
- **Punt 4 (Icy Veins "passive" tegen Method "rank 3"): ANDERS.** Icy Veins heeft ongelijk. Method heeft gelijk,
  maar "rank 3" is in punten het vierde (laatste) punt. De kaarttekst "last step" is goed.
- **Punt 5 (bronregel): DEELS.** Method 2 Dec en Icy Veins 30 Nov heb ik zelf gezien. Wowhead 13 Oct kon ik niet
  openen. Alleen houden als ronde A Wowhead echt gelezen heeft.
- **Andere sleutels:** geen nieuwe fouten gevonden. Alleen S1 en W4 veranderen.
- **quizAnswer: blijft gelijk** `{ [1] = 1249625, [2] = 113656, AOE = 101546 }`.

## Punt 1 — S1: Zenith staat twee keer in de stap

**Wat er nu misgaat (GEMETEN in de code, `Modules/PlayCards.lua` r.646-676, gelezen 14 dec 2026):**
- S1 noemt `{SPELL:1249625}` (Zenith) twee keer.
- De code ziet dat en zoekt dan van achter naar voren een spell die maar één keer staat.
- De laatste is `{SPELL:1261849}` (Tigereye Brew). Dus vraagt de quiz nu Tigereye Brew, niet Zenith.
  (AFGELEID uit de code; niet in het spel getest.)

**A's oplossing: de tweede "Zenith" wordt "the buff".**
- Daarna staat 1249625 nog maar één keer. `quizAnswer[1] = 1249625` werkt dan wel. (AFGELEID uit de code.)
- De code maakt ook de naam van het antwoord als los woord tot een gat (r.685-690). Dat gebeurt op de ruwe tekst,
  vóór de andere `{SPELL}`-namen worden ingevuld. In A's tekst staat "Zenith" nergens los en er staat geen
  `{SPELL:1272696}` (Zenith Stomp) in. Er lekt dus niets. (AFGELEID uit de code.)
- Foute keuzes komen uit de andere stappen: Whirling Dragon Punch, Tiger Palm, Blackout Kick, Spinning Crane Kick.
  Genoeg (minstens 3). (AFGELEID uit de code.)

**Klopt de inhoud?**
| Bewering | Uitslag | Bron |
|---|---|---|
| Zenith heeft 2 charges | Klopt | GEMETEN: Wowhead-tooltip 1249625 "1.5 min recharge, 2 Charges"; Icy Veins 30 Nov "Zenith has two stacks" |
| Daarna Fists of Fury en Rising Sun Kick | Klopt | GEMETEN: DB2 1249625 "Activating Zenith resets the remaining cooldown on Rising Sun Kick"; Icy Veins 30 Nov opener Zenith → SotW → FoF → RSK; Method 2 Dec zet FoF vóór RSK |
| Weinig Chi of buff bijna op → stomp | Klopt | GEMETEN: Method 2 Dec "Cast Zenith Stomp if low on Chi or Zenith is almost over"; Icy Veins 30 Nov "low on Chi OR Zenith is about to run out" |
| De stomp geeft Chi | Klopt | GEMETEN: DB2 1272696 "Generates 2 Chi" (effect energize Chi 2), 1 sec cooldown |
| Dezelfde knop nog eens indrukken | Klopt | GEMETEN: DB2 1249625 effect 13 = aura 332 (knop-vervanging) naar 1272696; 1291484 aura 408 koppelt 1272696 aan 1249625. Dat de knop in het spel echt wisselt: AFGELEID |
| "Last step of Tigereye Brew" | Klopt | GEMETEN: apexknoop 110436 heeft 4 punten: 1261703 (1), 1261844 (2), 1261849 (1). 1261849 = "Zenith now grants access to 2 additional Zenith Stomps." Dat dit het laatste punt is: AFGELEID uit de volgorde |

**Eén ding om te weten (geen fout):** er bestaat ook een talent dat bij het indrukken van Zenith zelf al een stomp doet
(1272694, knoop 101162, "Activating Zenith causes you to release a powerful stomp ... Generates 2 Chi"). Beide
Icy Veins-builds van 30 Nov nemen het (GEMETEN, gedecodeerde talentstrings). S1 gaat over de extra stomps die je zelf
indrukt. Dat blijft juist.

## Punt 2 — W4: "Blackout Kick costs little Chi"

- **Fout bevestigd.** DB2 SpellPower: Blackout Kick 3 Chi. Dat is de duurste, samen met Fists of Fury (3).
  Rising Sun Kick 2, Spinning Crane Kick 2. (GEMETEN, DB2 12.1.7.71423; Wowhead-tooltip 100784 toont ook "3 Chi".)
- **A's nieuwe tekst klopt:**
  - "every time you use it, RSK and FoF are ready sooner": GEMETEN. De BoK-tekst heeft dat stuk alleen met
    Sharp Reflexes (261917, talent bovenaan de boom, knoop 101036). Beide Icy Veins-builds nemen het (GEMETEN).
  - "Combo Breaker sometimes lets Tiger Palm make your next BoK free": GEMETEN, DB2 137384 "8% chance when you
    Tiger Palm to cause your next Blackout Kick to cost no Chi".
  - "you can hold two": GEMETEN, buff 116768 heeft maximaal 2 stapels (CumulativeAura 2). Icy Veins 30 Nov:
    "Both of these can stack to 2."
  - "a third is wasted": AFGELEID (bij 2 stapels kan er geen derde bij).
  - "is your filler": AFGELEID. Past bij S4 ("Spend leftover Chi on BoK") en bij de lage plek van BoK in de lijsten.
- **Let op, Icy Veins zegt "While Zenith is active, Blackout Kick becomes free."** Dat klopt niet met DB2: Zenith
  haalt 1 Chi van de kosten af (GEMETEN, 1249625 "Chi costs are reduced by 1"), dus BoK kost dan 2. Niet overnemen.

## Punt 3 — Strike of the Windlord of Whirling Dragon Punch

- Keuzeknoop 101207 (type 2 = keuze): keuze 1 = Strike of the Windlord (392983), keuze 2 = Whirling Dragon Punch
  (152175). GEMETEN, DB2 TraitNode/TraitNodeEntry/TraitDefinition.
- **Icy Veins 30 Nov:** beide talentstrings (Raid Shado-Pan en M+/Delves Conduit) nemen Whirling Dragon Punch.
  GEMETEN (eigen decodering van de strings). Dat keuze-index 1 = WDP is AFGELEID uit de volgorde in DB2.
- **Method 2 Dec:** Shado-Pan- en Conduit-ST-lijsten noemen alleen WDP. In de AoE-lijst staat "Whirling Dragon Punch
  or Strike Of The Windlord". De opener zegt bij beide "(if talented)". GEMETEN.
- **Conclusie:** de kaart blijft op WDP. Het comment in PlayCards ("which the guides take") klopt nog steeds.

## Punt 4 — Tigereye Brew: passief of niet?

- **Icy Veins 30 Nov:** "After the first talent point, the other three are passive damage increases that don't
  change anything." GEMETEN dat ze dit zeggen.
- **Method 2 Dec:** "The rank 3 of your Apex Talent replaces your Zenith button upon activation with multiple
  charges ... any remaining charges will be lost." GEMETEN dat ze dit zeggen.
- **DB2:** het laatste punt (1261849) geeft "access to 2 additional Zenith Stomps". Dat is een knop, geen passief.
  GEMETEN. Icy Veins' eigen prioriteitslijst gebruikt ook "Cast Zenith Stomp ...". GEMETEN.
- **Uitslag: ANDERS.** Icy Veins heeft ongelijk over het laatste punt. Method heeft gelijk. Method zegt "rank 3"
  omdat het derde onderdeel (1261849) bedoeld is; in punten is dat het vierde, want onderdeel 2 (1261844) heeft
  2 punten. AFGELEID.
- Gevolg voor de kaart: "With the last step of Tigereye Brew" is juist.
- Kanttekening: de Raid-build van Icy Veins neemt maar een deel van deze knoop (deels-rang 2), dus zonder de
  stomps. De M+-build neemt alles. GEMETEN (gedecodeerd). De kaart zegt "With the last step", dus dat past.

## Punt 5 — Bronregel

- Method: "Last Updated: 2nd Dec, 2026", patch 12.1.7. GEMETEN.
- Icy Veins: "Last Updated: Nov 30, 2026", 12.1.7. GEMETEN.
- Wowhead 13 Oct 2026: **NIET GEMETEN.** De pagina gaf mij alleen de titel.
- Advies: `Method 2 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026` alleen als ronde A Wowhead echt gelezen heeft.
  Anders: `Method 2 Dec · Icy Veins 30 Nov 2026`.

## De andere sleutels nagekeken

| Sleutel | Uitslag | Bron |
|---|---|---|
| IDEA | Klopt | GEMETEN: Tiger Palm 50 Energy (SpellPower), Chi = PowerType 12; 115636 = Mastery: Combo Strikes |
| S2 | Klopt | GEMETEN: DB2-tekst WDP alleen bruikbaar als FoF en RSK beide op cooldown staan |
| S3 | Klopt | GEMETEN: Tiger Palm kost 50 Energy |
| S4 | Klopt | GEMETEN: Combo Breaker maakt de volgende BoK gratis (137384) |
| AOE | Klopt | GEMETEN: tier-set Windwalker = 4-delig (ItemSetSpell 7709, spec 269, Threshold 4, spell 1296624). Method 2 Dec en Icy Veins 30 Nov: SCK na FoF bij 2+ doelen |
| WAOE | Klopt | GEMETEN: 1296624 "Unbroken Rhythm": "Fists of Fury increases the damage of your next Rising Sun Kick ... or Spinning Crane Kick ... each time it strikes, stacking". 325201 Dance of Chi-Ji: "Spending Chi has a chance to make your next Spinning Crane Kick cost no Chi" |
| MISTAKE | Klopt | GEMETEN: naam 115636 Mastery: Combo Strikes |
| HERO1 | Klopt | GEMETEN: Icy Veins 30 Nov "recommended for beginners", "a safer pick for newer players" |
| HERO2 | Klopt | GEMETEN: Method 2 Dec "Cast Celestial Conduit if no active Heart of the Jade Serpent from Whirling Dragon Punch/Strike of the Windlord"; Icy Veins 30 Nov idem. "speed boost" = Heart of the Jade Serpent (snellere cooldowns en FoF) volgens Icy Veins. De volgorde Xuen → Conduit heb ik NIET apart nagemeten |
| W1 | Klopt | GEMETEN: 1249625 "Chi costs are reduced by 1 and Blackout Kick reduces the cooldown ... by an additional 1 sec"; 1261849 en 1272696 zoals bij punt 1 |
| W2 | Klopt | GEMETEN: WDP-voorwaarde in DB2 |
| W3 | Klopt | GEMETEN: Tiger Palm 50 Energy en geeft Chi. "Energy over de rand is weg" = AFGELEID (gewone werking van een vol balkje) |
| TERMS | Klopt | GEMETEN: zelfde bronnen als IDEA |

Kleine opmerking (niet voor de spelers): de "why"-tekst (W1) bij de quizvraag S1 noemt Zenith wel. Of die tekst vóór
of na het antwoord verschijnt, heb ik niet gemeten. In de code (r.718) wordt de why-tekst niet leeggemaakt.

## Definitieve enUS-teksten

Alleen deze twee veranderen. De rest blijft zoals nu in `Locales/enUS.lua`.

`PLAYCARD_269_S1`:
```
{SPELL:1249625} when ready (2 charges): your big moment. Follow it with {SPELL:113656} and {SPELL:107428}. Low on Chi, or the buff almost over? With the last step of {SPELL:1261849}, press the same button again for a stomp that gives Chi.
```

`PLAYCARD_269_W4`:
```
{SPELL:100784} is your filler: every time you use it, {SPELL:107428} and {SPELL:113656} are ready sooner. {SPELL:137384} sometimes lets {SPELL:100780} make your next {SPELL:100784} free; you can hold two, so a third is wasted.
```

## quizAnswer-tabel

```
quizAnswer = { [1] = 1249625, [2] = 113656, AOE = 101546 },
```
Ongewijzigd. Na de nieuwe S1 vraagt stap 1 echt Zenith (AFGELEID uit de code).

## Voor de bouwchat (alleen melden, niet door mij gedaan)

- Na het bouwen: `check_drift.py` draaien; S1 en W4 zijn in de andere talen dan gedrift.
- De `why`-regel van kaart 269 staat op `checked = "2026-10-11"` met `stampOnly = "2026-12-14"`. Na deze
  controle kan de bouwchat zelf kiezen of hij de datum bijwerkt.
- Het comment "which the guides take" klopt nog (Icy Veins 30 Nov, Method 2 Dec).
