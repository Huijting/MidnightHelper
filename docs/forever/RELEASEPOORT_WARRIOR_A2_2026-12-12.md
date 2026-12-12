# Releasepoort Warrior, ronde A, deel 2 (zinnen 9-16), 12 dec 2026

Telling: FOUT 0, TWIJFEL 3

Build: WoW Forever 1.60.1.71346. Bron "DB2" = wago.tools-tabellen voor Forever, gemeten op 12 dec 2026 via de voordeur
(`tools/_probe.py`). Alles hieronder is GEMETEN (DB2, 12 dec 2026) tenzij er AFGELEID staat. Er is niets aan code veranderd.

De zinnen in `Locales/enUS.lua` zijn woord voor woord gelijk aan de lijst (regels 6004, 6094, 6096, 6098, 9145, 9147, 9197).

Meting aan het eind liep vast: een andere helper nam een paar keer mijn probe-job over, en de tabel `TraitNodeXTraitCond`
bestaat niet voor Forever (HTTP 400). Daarom is het talent-level van zin 16 niet gemeten. Op last van de coordinator zijn er geen
nieuwe metingen meer gedaan.

## Zin 9 - FMAC_S_WARRIOR_REVENGE: OK
"Revenge (Defensive Stance) with auto-attack; hold Shift to also raise Shield Block (from level 16, needs a shield)."
- Revenge 6572: stance-mask Defensive (DB2 SpellShapeshift), level 14 (SpellLevels). GEMETEN.
- Shield Block 2565: mask Defensive, level 16 (SpellLevels), heeft een schild nodig (SpellEquippedItems: klasse 4, subklasse 64). GEMETEN.
- Macro (`ForeverMacros.lua`): `/cast [mod:shift] {2565}` dan `/cast {6572}`. Past bij de zin. GEMETEN (code).
- Let op (geen fout): onder level 16 doet Shift niets, want Shield Block is er nog niet. De zin zegt "from level 16", dus dat klopt.

## Zin 10 - FMAC_C_WARRIOR_TAUNT: OK
"Taunts the enemy under your mouse, else your target; Shift = Mocking Blow (from level 16). Swaps stance first if needed."
- Mocking Blow 694: mask Battle, level 16. Taunt 355: level 10. Defensive Stance 71: level 10. GEMETEN.
- Macro: `[mod:shift,stance:1,@mouseover,harm,nodead][mod:shift,stance:1] {694}; [mod:shift] {2457}; [stance:2,@mouseover,harm,nodead][stance:2] {355}; {71}`.
  Muis eerst, dan target; in de verkeerde stance wissel je eerst. Past bij de zin. GEMETEN (code).
- Kleine opmerking, AFGELEID: tussen level 10 en 15 wisselt Shift alleen naar Battle Stance (2457), er is dan nog geen Mocking Blow. De zin zegt "from level 16", dus OK.

## Zin 11 - FMAC_C_WARRIOR_SHIELDBASH: TWIJFEL
"Interrupts your focus, else your target: Shield Bash (needs a shield), or Pummel in Berserker Stance (from level 38)."
- Pummel 6552: mask Berserker, level 38. GEMETEN.
- Shield Bash 72: mask Battle + Defensive (NIET Berserker), level 12, schild nodig (klasse 4, subklasse 64). GEMETEN.
- Macro: `[stance:3,@focus,harm,nodead][stance:3] {6552}; [@focus,harm,nodead][] {72}`.
- Probleem, AFGELEID uit de macro plus de masks: in Berserker Stance onder level 38 gebruikt de macro Pummel dat je nog niet kent, dus er gebeurt niets.
  De zin zegt niet dat Pummel pas vanaf 38 werkt en dat je daarvoor in Berserker niets krijgt. Ook valt Shield Bash in Berserker weg.
- Voorstel: zin aanvullen: "Shield Bash (needs a shield, not in Berserker Stance), or Pummel in Berserker Stance (from level 38)."
  Of in de macro: `[stance:3,known:6552]` gebruiken, zodat je onder 38 in Berserker een duidelijk gedrag hebt. Niet gemeten of `known:` hier werkt.

## Zin 12 - FHOWTO_EARLY_BRAGE_FMT: OK
"An enemy that fears or saps? Berserker Rage first: for 10 seconds you cannot be feared, sapped or incapacitated, and hits you take give you extra Rage."
- Berserker Rage 18499: Berserker Stance, level 30, duur 10 s (SpellDuration). GEMETEN.
- Effecten: immuniteit voor mechanic 5, 14 en 30 (aura 77). De namen fear, incapacitate en sapped zijn AFGELEID uit de mechanic-getallen; de officiele spelbeschrijving noemt Sap niet.
- Beschrijving: "extra rage when taking damage". Past bij "hits you take give you extra Rage". GEMETEN.

## Zin 13 - FHOWTO_EARLY_RETAL_FMT: OK
"Several enemies hitting you up close? Retaliation: for 15 seconds you hit back at each enemy that hits you from the front, up to 30 times."
- Retaliation 20230: Battle Stance, level 20, duur 15 s, ProcCharges 30 (SpellAuraOptions). GEMETEN.
- Spelbeschrijving: melee-aanvallen van achteren kunnen niet teruggeslagen worden, dus "from the front" klopt. GEMETEN.

## Zin 14 - FHOWTO_EARLY_DISARM_FMT: TWIJFEL
"A strong enemy with a weapon hits you very hard? Disarm takes its weapon away for 10 seconds. It only works on an enemy that holds a weapon (most beasts do not). Defensive Stance only."
- Disarm 676: mask Defensive (alleen), level 18, duur 10 s. GEMETEN.
- "Only works on an enemy that holds a weapon (most beasts do not)": niet in DB2 te meten, want de spell heeft geen eis aan de doelwit-uitrusting.
  Webzoekopdracht 12 dec 2026 (Wowpedia "Disarm": sinds patch 0.7 werkt Disarm alleen op doelwitten met een wapen; Vanilla-archief: bijna alleen humanoids en demons;
  privateserver-bugmeldingen geven "Target has no weapons equipped"). Dat zijn community-bronnen en geen Forever-meting. AFGELEID voor Forever.
- Voorstel: zin laten staan als Rob het goed vindt, maar eerst in-game testen op een beest (bijvoorbeeld een wolf) en op een humanoid, of "(most beasts do not)" weghalen.

## Zin 15 - FMAC_C_WARRIOR_CHARGE: OK
"Charge out of combat, Intercept in combat (from level 30); switches to the right stance first if needed (with Vanguard, Charge also works in Defensive Stance)." Plus code `WarriorChargeTpl`.
- Charge 100: Battle Stance, level 4. Intercept 20252: Berserker Stance, level 30 (quest 8616 "Path of the Berserker"). Berserker Stance 2458: level 30. GEMETEN.
- Vanguard-override-spells 1240287/88/89 hebben mask 196608 (Battle + Defensive). De tekst "Charge ... usable while in Defensive Stance" staat in de spelbeschrijving. GEMETEN.
- Vanguard 1310317 is een echt talent (TraitDefinition 135497, TraitNodeEntry 130696). GEMETEN. Het level van dat talent is niet gemeten.
- Macro: `st = KnownSpell(1310317) and "1/2" or "1"`, dan `[nocombat,stance:st] {100}; [combat,stance:3] {20252}; [nocombat] {2457}; {2458}`. Gevolgd; gedrag past bij de zin. GEMETEN (code).
- Niet gemeten: of `KnownSpell(1310317)` in-game true geeft voor Vanguard (het is de talent-spell-id, geen override-id). AFGELEID dat dit klopt omdat 1310317 in TraitDefinition de talent-spell is.

## Zin 16 - ForeverBlock_Warrior.lua keys12, SHIFT-C = Spearing Strike: TWIJFEL
"alleen Battle Stance ('talent strike from 25')"
- Spearing Strike 1310222: ShapeshiftMask 65536 = Battle Stance alleen. GEMETEN (DB2 SpellShapeshift, 12 dec 2026).
- Het is een talent: TraitDefinition 135480 -> TraitNodeEntry 130679 -> TraitNode 105949. GEMETEN.
- "from 25": talent-level NIET gemeten (TraitNodeXTraitCond bestaat niet voor Forever; de rest van de keten via TraitCond is niet gelopen). Niet nagekeken.
- Voorstel: eerst het level meten (TraitNodeXTraitCond ontbreekt; probeer TraitNodeGroupXTraitNode en TraitCond voor node 105949), of "from 25" weglaten uit de `why`-tekst tot het gemeten is. Het gaat om een interne `why`, niet om speltekst voor spelers, dus laag risico.

## Eindstand
OK: 9, 10, 12, 13, 15. TWIJFEL: 11, 14, 16. FOUT: geen. Niet nagekeken: alleen het talent-level in zin 16 en de in-game werking van `KnownSpell(1310317)` in zin 15.
