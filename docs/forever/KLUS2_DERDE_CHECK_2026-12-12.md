# Klus 2: derde check (12 dec 2026)

Drie twijfelteksten in `Modules/ForeverHowToPlay.lua` (WoW: Forever, level 1-60), na de Class Tuning van 7 dec 2026.
Ik heb alleen gelezen. Ik heb niets veranderd en geen git gebruikt.

Uitslag:
1. Lacerate "until it has 5 stacks": **BEVESTIGD**. Nieuwe zin staat hieronder.
2. Bear Form "makes a lot more threat": **VERWORPEN**. De zin klopt.
3. Chain Lightning "costs a lot of mana": **VERWORPEN**. De zin klopt.

## Bronnen

- DB2-tabellen via `tools/gamedata.py` (wago.tools):
  - build 1.60.1.71346 (9 dec 2026, NA de tuning);
  - build 1.60.1.70938 (Forever, VOOR de tuning);
  - classic era 1.15.9.71313 (het oude spel, ter vergelijking).
- Forum 2438971, Kaivax, "Class Tuning Incoming – December 4, 7", 4 dec 2026. Gelezen via WebFetch (samenvatting van de pagina).
- Method.gg, Forever Bear-rotatie, bijgewerkt 11 dec 2026 (patch 1.60.1).
- Icy Veins: gaf 403. Alleen een zoekfragment gezien, zonder datum.
- Warcraft Tavern, Forever druid-gids: geen datum. Geen dreigingscijfers.
- Blizzard "WoW: Forever Hotfixes" (artikel 24315281): gaf een 308-doorverwijzing. Niet gelezen.

Let op: de wago-tabellen missen soms hotfixes die alleen op de server staan.
Build 71346 bevat wel de Lacerate-wijziging uit de tuning (zie punt 1). Dus de tuning zit erin.

## Punt 1: Lacerate "until it has 5 stacks" (regel 499) - BEVESTIGD

Huidige tekst:
`5. Lacerate (**2**, from 25, a talent) until it has 5 stacks.`

GEMETEN:
- Forever-ranks: 1328617 (R1), 1328616 (R2), 414644 (R3), 1235826 (R4), 1235827 (R5).
- Beschrijving: "...bleed for $o1 damage over $d plus $s2% weapon damage per existing application of Lacerate on the target. Causes a high amount of threat. This effect stacks up to $u times on the same target."
- Maximaal 5 stacks (CumulativeAura 5).
- Duur 15 seconden (DurationIndex 8 = 15000 ms). Elke 3 seconden een tik.
- $s2 (wapenschade per stack) = 20 in build 71346. In build 70938 was het 10 (R5).
- Forum 2438971: "weapon damage per stack" naar 20% (was 10%).
- Geen cooldown. Global cooldown 1,5 seconde.
- Method.gg (11 dec 2026): "If there are already 5 stacks of Lacerate on the target and Lacerate has 3s or less remaining: cast Lacerate." / "Cast Lacerate as your filler." / "Do not let a 5 stack of Lacerate fall off a target unless absolutely necessary."
- Icy Veins (zoekfragment, geen datum): "Cast Lacerate if the target already has 5 stacks that are about to run out... Cast Lacerate."

AFGELEID:
- Kosten 150 in de tabel. Dat is 15 Rage (de tabel telt Rage keer 10).
- Bij 5 stacks doet elke nieuwe Lacerate 5 x 20% = 100% wapenschade. Hij ververst ook de bloeding.
- Dus doordrukken is goed. Stoppen bij 5 kost schade en dreiging, en de stacks vallen na 15 seconden weg.
- "until it has 5 stacks" leest als "daarna niet meer drukken". Dat is misleidend.

Nieuwe zin (regel 499):
`5. Lacerate (**2**, from 25, a talent): build it to 5 stacks, then keep casting it as your filler so the stacks never run out (they last 15 seconds). MH's talent advice follows the cat: if you tank, pick Lacerate and Primal Bite yourself.`

## Punt 2: "Bear Form makes a lot more threat" (regel 1167) - VERWORPEN

GEMETEN:
- 5487 (Bear Form) en 9634 (Dire Bear Form) hebben zelf geen dreigingsaura.
- 21178 "Bear Form (Passive2)": aura 10 (meer dreiging), waarde 115. Zo in build 71346 en in 70938. De tuning veranderde dit niet.
- Classic era 1.15.9.71313: 21178, aura 10, waarde 29 + 1 = 30.
- IJkpunt: Bear Form-pantser (1178) is 180 in Forever en 179 + 1 in classic. Dus Forever toont de echte waarde, niet "min 1".
- Forum 2438971: niets over Bear Form zelf. Wel lager gezet: Maul-dreiging 1.2 (was 1.75), Lacerate-wapenschade 1.5 (was 3.33), Lacerate-bloeding 2.3 (was 3.33), Primal Bite 2.1 (was 3).
- Warcraft Tavern: vergelijkt bear-dreiging niet met het oude spel.

AFGELEID:
- Forever: +115% dreiging (x 2,15). Het oude spel: +30% (x 1,3). Dat is ruim meer. "A lot more" klopt.
- Kanttekening: de tuning maakte de knoppen zelf minder dreigend. Als de getallen vermenigvuldigen: Maul nu ongeveer 2,15 x 1,2 = 2,58, oud spel 1,3 x 1,75 = 2,28. Nog steeds meer, maar minder verschil dan vóór 7 dec.
- Geen nieuwe zin nodig.

Zijnoot (warrior, regel 1160, "Defensive Stance makes a lot more threat"):
- GEMETEN: 7376 (Defensive Stance passief) aura 10 = 80 in build 70938; 30 in classic era.
- Niet nagemeten in build 71346. Het forum noemt geen wijziging. De zin lijkt dus ook te kloppen (AFGELEID).

## Punt 3: "Chain Lightning costs a lot of mana" (regels 922 en 941) - VERWORPEN

GEMETEN (build 71346):

| Spell | Rank (id) | Mana | Basisschade |
|---|---|---|---|
| Lightning Bolt | R6 (6041), level 32 | 110 | 148 |
| Chain Lightning | R1 (421), level 32 | 245 | 215 |
| Lightning Bolt | R10 (15208) | 220 | 353 |
| Chain Lightning | R4 (10605) | 495 | 510 |

- Andere ranks Lightning Bolt: 403 = 15, 529 = 30, 548 = 45, 915 = 60, 943 = 85, 10391 = 135, 10392 = 160, 15207 = 190.
- Andere ranks Chain Lightning: 930 = 360, 2860 = 425.
- Kosten zijn vaste getallen (ManaCost). Geen procent van de basismana (PowerCostPct 0).
- Cast time: beide 2,5 seconde (Lightning Bolt R1 1,5 seconde).
- Chain Lightning cooldown 6000 ms in alle ranks. Lightning Bolt heeft geen cooldown. Regel 941 ("6-second cooldown") klopt dus.
- Chain Lightning raakt 3 doelen, x 0,7 per sprong.
- Call of Thunder (16120) in build 71346: "Increases the critical strike chance of your Lightning Bolt and Chain Lightning spells by $s1% and reduces their Mana cost by $s2%." Dat is +5% crit en -50% mana. In build 70938 alleen het crit-deel. Het mana-deel is dus nieuw sinds de tuning.
- Forum 2438971: Call of Thunder geeft ook -50% mana op Lightning Bolt en Chain Lightning. Geen andere kostenwijziging voor deze twee.

AFGELEID:
- Op één doel, level 32: Lightning Bolt 1,35 schade per mana, Chain Lightning 0,88.
- Level 56: Lightning Bolt 1,60, Chain Lightning 1,03.
- Chain Lightning kost dus ongeveer 2,2 keer zoveel mana voor ongeveer 1,45 keer zoveel schade.
- Call of Thunder halveert beide. De verhouding blijft gelijk. "Costs a lot of mana" klopt.
- Dit rekent met basisschade. Spreiding en spell power zitten er niet in.
- Niet nagemeten: dat Call of Thunder vanaf level 30 te kiezen is (regel 922).
- Geen nieuwe zin nodig.
