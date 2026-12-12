# Releasepoort Warrior, ronde B, deel 2 (zinnen 9-16), 12 dec 2026

Telling: FOUT 0, TWIJFEL 0

Ik heb onafhankelijk gewerkt. Ik heb geen andere RELEASEPOORT_WARRIOR-rapporten gelezen en geen controleronde- of
derde-check-rapporten. Ik heb niets aan de code veranderd.

Bron "DB2" = WoW Forever DB2, build 1.60.1.71346, via de voordeur (`tools/gamedata.py`, gemeten op 12 dec 2026).
Bron "tooltip" = Forever-tooltip van Wowhead (`run gamedata spell <id> --game forever`), opgehaald op 12 dec 2026.
Bron "TrainerData" = `Modules/ForeverTrainerData.lua`, blok WARRIOR.

## Wat ik eerst heb gemeten (geldt voor meerdere zinnen)

**Welke stance hoort bij welk nummer:**
- SpellShapeshiftForm (DB2, GEMETEN): 17 = Battle Stance (BonusActionBar 1), 18 = Defensive Stance (2), 19 = Berserker
  Stance (3). Het masker is bit (form-id - 1): 65536 = Battle, 131072 = Defensive, 262144 = Berserker.
- StanceBarOrder (DB2, GEMETEN): Defensive Stance (71) = 1, Berserker Stance (2458) = 2. Battle Stance (2457) heeft geen
  rij. Dus in een macro is `stance:1` Battle, `stance:2` Defensive en `stance:3` Berserker. Dat is AFGELEID uit die
  volgorde.

**In welke stance mag elke spell (SpellShapeshift, DB2, GEMETEN):**
- 19 rijen voor 20 gevraagde id's. Alleen 2457 ontbrak, en die hoort geen rij te hebben. Dat is mijn positieve controle.

| Spell | Id | Masker | Stance |
|---|---|---|---|
| Charge | 100, 6178, 11578 | 65536 | alleen Battle |
| Charge van Vanguard | 1240287, 1240288, 1240289 | 196608 | Battle en Defensive |
| Intercept | 20252 | 262144 | alleen Berserker |
| Shield Bash | 72 | 196608 | Battle en Defensive |
| Pummel | 6552 | 262144 | alleen Berserker |
| Taunt | 355 | 131072 | alleen Defensive |
| Mocking Blow | 694 | 65536 | alleen Battle |
| Revenge | 6572 | 131072 | alleen Defensive |
| Shield Block | 2565 | 131072 | alleen Defensive |
| Disarm | 676 | 131072 | alleen Defensive |
| Retaliation | 20230 | 65536 | alleen Battle |
| Berserker Rage | 18499 | 262144 | alleen Berserker |
| Spearing Strike | 1310222 | 65536 | alleen Battle |

**Levels:**
- SpellLevels (DB2, GEMETEN): 100 L4, 72 L12, 355 L10, 6572 L14, 2565 L16, 694 L16, 676 L18, 20230 L20, 18499 L30,
  20252 L30, 6552 L38.
- TrainerData (GEMETEN in het bestand) geeft dezelfde levels: Charge 4, Shield Bash 12, Revenge 14, Mocking Blow 16,
  Shield Block 16, Disarm 18, Retaliation 20, Berserker Rage 30, Pummel 38.

## Zin 9: `FMAC_S_WARRIOR_REVENGE`: OK

Tekst (`Locales/enUS.lua` regel 6004): "Revenge (Defensive Stance) with auto-attack; hold Shift to also raise Shield Block
(from level 16, needs a shield)."

Macro (`Modules/ForeverMacros.lua`, spec 3, need 6572, level 14):
`#showtooltip {6572}` / `/startattack` / `/cast [mod:shift] {2565}` / `/cast {6572}`.

- **Revenge alleen in Defensive Stance**: GEMETEN, masker 131072.
- **Auto-attack**: GEMETEN in de code (`/startattack`).
- **Shield Block vanaf level 16**: GEMETEN. SpellLevels 2565 = 16, TrainerData 2565 = L16.
- **"also"**: GEMETEN, dit klopt.
  - SpellCooldowns (DB2): Shield Block 2565 heeft StartRecoveryTime 0. Hij zit dus niet op de global cooldown.
  - Revenge 6572 heeft StartRecoveryTime 1500.
  - Met Shift gaan daardoor allebei in één druk af: eerst Shield Block, dan Revenge.
  - Positieve controle: 4 rijen voor 4 gevraagde id's.
- **"needs a shield"**: AFGELEID, niet gemeten. Het is de bekende Classic-eis en de naam zegt het al. Ik zie geen reden
  om eraan te twijfelen.
- **Randgeval**: in een andere stance doet de macro niets. De tekst zegt zelf "(Defensive Stance)", dus dat is goed
  uitgelegd.

## Zin 10: `FMAC_C_WARRIOR_TAUNT`: OK

Tekst (regel 6094): "Taunts the enemy under your mouse, else your target; Shift = Mocking Blow (from level 16). Swaps
stance first if needed."

Macro (need 355, level 10):
`[mod:shift,stance:1,@mouseover,harm,nodead][mod:shift,stance:1] {694}; [mod:shift] {2457}; [stance:2,@mouseover,harm,nodead][stance:2] {355}; {71}`

- **Muis, anders je doel**: GEMETEN in de code (`@mouseover,harm,nodead`, daarna zonder doel-voorwaarde).
- **Taunt hoort in Defensive**: GEMETEN, Taunt 355 heeft masker 131072, en dat is `stance:2`.
- **Mocking Blow hoort in Battle**: GEMETEN, Mocking Blow 694 heeft masker 65536, en dat is `stance:1`.
- **Mocking Blow vanaf level 16**: GEMETEN. SpellLevels 694 = 16, TrainerData 694 = L16.
- **"Swaps stance first"**: GEMETEN in de code. In de verkeerde stance zet de macro eerst de juiste stance:
  Battle Stance (2457) of Defensive Stance (71). Druk je nog een keer, dan taunt hij. De tekst zegt "first", dus dat
  klopt.
- **Opmerking**: de korte versie (`tplShort`) heeft voor Mocking Blow geen mouseover. Dat speelt alleen bij een te lange
  macro en verandert de zin niet.

## Zin 11: `FMAC_C_WARRIOR_SHIELDBASH`: OK

Tekst (regel 6096): "Interrupts your focus, else your target: Shield Bash (needs a shield), or Pummel in Berserker Stance
(from level 38)."

Macro (need 72, level 12): `[stance:3,@focus,harm,nodead][stance:3] {6552}; [@focus,harm,nodead][] {72}`

- **Focus, anders je doel**: GEMETEN in de code.
- **Shield Bash in Battle en Defensive**: GEMETEN, masker 196608. Level 12: GEMETEN (SpellLevels en TrainerData).
- **Pummel alleen in Berserker**: GEMETEN, masker 262144, en dat is `stance:3`.
- **Pummel vanaf level 38**: GEMETEN. SpellLevels 6552 = 38, TrainerData 6552 = L38.
- **"needs a shield"**: AFGELEID (bekende Classic-eis), niet gemeten.
- **Randgeval**: tussen level 30 en 37 kun je al in Berserker Stance staan, maar heb je nog geen Pummel. Dan doet de
  macro niets. De tekst zegt "from level 38", dus dat is eerlijk gezegd.

## Zin 12: `FHOWTO_EARLY_BRAGE_FMT`: OK

Tekst (regel 9147): "An enemy that fears or saps? %s (%s) first: for 10 seconds you cannot be feared, sapped or
incapacitated, and hits you take give you extra Rage."

- **10 seconden**: GEMETEN. De tooltip van 18499 zegt "Lasts 10 sec."
- **Geen fear, geen sap, geen incapacitate**: GEMETEN in SpellEffect (DB2). 18499 heeft drie effecten met aura 77
  (bescherming tegen een soort effect), met de waarden 5, 14 en 30.
  - 5 = Fear, 14 = Knockout/Incapacitate, 30 = Sapped. Die namen bij de nummers zijn AFGELEID uit de standaard
    mechanic-lijst.
  - De tooltip noemt alleen "Fear and Incapacitate". Het sap-effect staat er alleen in de DB2. "Sapped" in de zin klopt
    dus met de DB2.
- **Extra Rage als je geraakt wordt**: GEMETEN. De tooltip zegt "generating extra rage when taking damage".
- **"first"**: klopt. Het is een bescherming vooraf.
- **Stance**: Berserker Rage werkt alleen in Berserker Stance (masker 262144, GEMETEN). De zin noemt dat niet.
  - Maar de regel staat in `ForeverHowToPlay.lua` (regel 2963) met `form = "berserker"`.
  - `SituActive` (regel 3727) laat zo'n regel alleen zien als je rol-stance Berserker is. GEMETEN in de code.
  - De speler ziet de zin dus alleen waar hij klopt. Geen fout.

## Zin 13: `FHOWTO_EARLY_RETAL_FMT`: OK

Tekst (regel 9145): "Several enemies hitting you up close? %s (%s): for 15 seconds you hit back at each enemy that hits you
from the front, up to 30 times."

- **15 seconden en maximaal 30 keer**: GEMETEN. De tooltip van 20230 zegt: "counterattack any enemy that strikes you in
  melee for 15 sec. Melee attacks made from behind cannot be counterattacked. A maximum of 30 attacks will cause
  retaliation."
- **"from the front"**: AFGELEID. De tooltip zegt "niet van achteren". Voor en achter zijn in WoW twee helften, dus dat
  is hetzelfde.
- **Alleen in Battle Stance**: GEMETEN (masker 65536). De regel heeft `form = "battle"` (regel 2961). Hij komt dus alleen
  in de Battle-rol in beeld.
- **Opmerking**: de cooldown is 15 minuten (tooltip, GEMETEN). De zin noemt dat niet. Dat hoeft ook niet.

## Zin 14: `FHOWTO_EARLY_DISARM_FMT`: OK

Tekst (regel 9197): "A strong enemy with a weapon hits you very hard? %s (%s) takes its weapon away for 10 seconds. It
only works on an enemy that holds a weapon (most beasts do not). Defensive Stance only."

- **10 seconden**: GEMETEN. De tooltip van 676 zegt "Disarm the enemy's weapon for 10 sec."
- **Alleen Defensive Stance**: GEMETEN. Masker 131072, en de tooltip zegt "Requires Defensive Stance".
  - De regel heeft ook `form = "defensive"` (regel 2966).
- **Extra uit de tooltip**: kost 20 Rage, cooldown 1 minuut, level 18 (GEMETEN). Dat staat niet in de zin, en dat is
  goed zo.
- **"Only works on an enemy that holds a weapon (most beasts do not)"**: AFGELEID, niet gemeten.
  - SpellEffect (DB2) laat zien dat 676 aura 67 heeft. Dat is het afpakken van het wapen.
  - Of een dier zonder wapen immuun is, staat per vijand in de spel-data. Dat kan ik met DB2 niet meten.
  - Het is het bekende Classic-gedrag. Geen reden tot twijfel.

## Zin 15: `FMAC_C_WARRIOR_CHARGE` + `WarriorChargeTpl`: OK (met één in-game test en één klein randgeval)

Tekst (regel 6098): "Charge out of combat, Intercept in combat (from level 30); switches to the right stance first if
needed (with Vanguard, Charge also works in Defensive Stance)."

Code (`Modules/ForeverMacros.lua`):

```lua
local st = KnownSpell(1310317) and "1/2" or "1"
"#showtooltip\n/startattack\n/cast [nocombat,stance:" .. st .. "] {100}; [combat,stance:3] {20252}; [nocombat] {2457}; {2458}"
```

**De beweringen in de zin:**
- **Charge alleen in Battle Stance**: GEMETEN. 100, 6178 en 11578 hebben masker 65536.
- **Intercept in combat, alleen Berserker, vanaf 30**: GEMETEN. 20252 heeft masker 262144 en SpellLevels 30.
- **Vanguard (1310317)**: GEMETEN. De tooltip zegt: "Your Charge ability is now usable while in Defensive Stance."
- **Hoe Vanguard dat doet**: GEMETEN in SpellEffect (DB2). 1310317 heeft drie effecten met aura 332 (vervangt een
  spell). Per rang krijgt Charge een eigen vervanger:
  - 100 → 1240287
  - 6178 → 1240288
  - 11578 → 1240289
- **De vervangers**: GEMETEN. Ze heten allemaal "Charge" (SpellName) en hebben masker 196608 (Battle en Defensive).
- **"switches to the right stance first"**: GEMETEN in de code.
  - Buiten combat in de verkeerde stance zet de macro Battle Stance (2457).
  - In combat buiten Berserker zet hij Berserker Stance (2458).

**De macro-syntax:**
- `stance:1/2` betekent "stance 1 of 2". Dat is gewone macro-syntax (AFGELEID).
- Met de stance-volgorde hierboven betekent het Battle of Defensive. Dat past precies bij het masker 196608 van de
  Vanguard-Charge.
- Zonder Vanguard blijft het `stance:1`. Dat is hetzelfde als de oude `tpl`.

**Wordt de macro opnieuw gebouwd na een respec?**
- AFGELEID uit de code: ja.
- `ClassRow` gebruikt `tplFn` als die er is. `RefreshAuto` bouwt de macro opnieuw bij SPELLS_CHANGED en
  TRAIT_CONFIG_UPDATED, en dat gebeurt buiten combat.
- Zet je Vanguard aan of uit, dan klopt de macro dus weer.

**Is er een geval waarin de macro nu slechter werkt dan vroeger?**
1. **In-game test aanbevolen (AFGELEID)**
   - Met Vanguard in Defensive Stance zegt de macro `/cast Charge`. Vroeger zette hij hier Battle Stance.
   - Dit werkt alleen als de client bij `/cast Charge` de vervanger uit aura 332 kiest.
   - Alles wijst daarop: de vervanger heet ook "Charge", en zo werkt een aura-332-vervanging in de huidige client. Toets
     R in de keyblock (`ForeverBlock_Warrior.lua`, defensive = "Charge") rekent ook al hierop.
   - Maar ik heb het niet in het spel gezien.
   - Test: Warrior met Vanguard, Defensive Stance, buiten combat, doel op afstand, macro indrukken. Je moet stormen en
     in Defensive Stance blijven.
2. **Klein randgeval (AFGELEID, zeer zeldzaam)**
   - Het stance-nummer telt alleen de stances die je kent.
   - Een Warrior die Berserker Stance wel heeft maar Defensive Stance niet (de quest op level 10 overgeslagen), heeft
     Berserker als `stance:2`.
   - Heeft zo iemand ook Vanguard, dan probeert de macro buiten combat in Berserker Stance Charge. Dat mislukt, terwijl
     de oude macro dan naar Battle Stance wisselde.
   - De oude macro had al hetzelfde soort gat bij `stance:3` (Intercept).
   - Voorstel (geen must): later kan `[bonusbar:1/2]` in plaats van `stance:1/2` dit dichten.
     - bonusbar hangt vast aan de form (Battle 1, Defensive 2, Berserker 3, GEMETEN SpellShapeshiftForm).
     - De keyblock gebruikt bonusbar al.
     - Dat moet dan wel eerst in het spel getest worden.

## Zin 16: `ForeverBlock_Warrior.lua` keys12 `SHIFT-C` = Spearing Strike: OK

Code (regel 104): `["SHIFT-C"] = { battle = "Spearing Strike", why = "talent strike from 25, Battle Stance only" }`.

- **Alleen Battle Stance**: GEMETEN. 1310222 heeft masker 65536.
  - In de code staat de toets alleen bij `battle`, dus de andere stances blijven leeg. Dat klopt.
- **Vanaf 25**: talentketen GEMETEN in DB2, het level zelf AFGELEID.
  - 1310222 → TraitDefinition 135480 → TraitNodeEntry 130679 → TraitNode 105949 → groep 11647 → TraitCond 43518.
  - TraitCond 43518: SpentAmountRequired 15, RequiredLevel 0.
  - Je moet dus eerst 15 punten in de boom zetten. Het eerste punt komt op 10, daarna één per level (de regel in
    `ForeverMacros.lua` bij `ForeverDirectionTalents`). Dan heb je op level 24 vijftien punten gezet, en zet je op 25 het
    zestiende punt in Spearing Strike. Dat is AFGELEID.
  - Ter controle: Mortal Strike, TraitCond 43515, vraagt 30 punten. Dat geeft level 40. Dat past bij "your level-40
    talent strike" op toets 3.
- **Opmerking**: met het Legacy-perk Talented kan het eerder.
  - De macro's houden daar rekening mee (`ns.ForeverTalentLevel`).
  - Deze vaste "why"-tekst niet. Dat is geen fout: "from 25" is het normale level.
- **Klopt de id?** Ja: de spell-id in het commentaar (1310222) is dezelfde als in de talentketen hierboven.

## Wat ik niet heb gemeten

- De schild-eis van Shield Bash (72) en Shield Block (2565) (zinnen 9 en 11): AFGELEID.
- "Most beasts have no weapon" bij Disarm (zin 14): AFGELEID.
- Of `/cast Charge` met Vanguard in Defensive Stance echt de vervanger cast (zin 15): AFGELEID. Dit is de enige
  in-game test die ik aanraad.
