# Ronde B - speelkaart 265 (Affliction Warlock) tegen 12.1.7

Datum: 14 dec 2026. Alleen gelezen, niets veranderd. `tools/_probe.py` niet gebruikt.

## Bronnen

- **DB2 12.1.7.71423** (de cache in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`):
  SpellName, Spell, SpellEffect, SpellMisc, SpellDuration, SpellPower, PowerType, TraitNode(-Entry), TraitSubTree.
- **Icy Veins, rotatie-pagina**, "Last Updated: Nov 30, 2026", "Reviewed for Patch 12.1.7".
  Daar staat ook: de rotatie is voor het laatst echt aangepast op 31 aug 2026.
- **Icy Veins, talent-pagina**, "Last Updated: Nov 30, 2026", voor 12.1.7.
- **Code**: `Locales/enUS.lua` regel 2363-2380, `Modules/PlayCards.lua` regel 26-40, 350-357, 603-716 en 736-759.

Woorden: **GEMETEN** = zelf gezien in een genoemde bron. **AFGELEID** = beredeneerd.
**NIET GEMETEN** = niet kunnen zien.

## Uitslag per punt van ronde A

### Punt 1 - 15 van 17 regels OK, alle id's bestaan, UA = 1259790
**EENS.** GEMETEN in SpellName 71423. Alle 15 id's van de kaart bestaan en hebben de goede naam.
Het gaat om 172, 686, 980, 27243, 48181, 205180, 445468, 108558, 1259790, 198590, 442726, 1261149,
1260264 en 1257052.

Ik heb ook alle why-teksten (W1-W5, WAOE) en HERO2 naast de spell-teksten in 71423 gelegd. Alles klopt. GEMETEN.
- Nightfall 108558: "[Wither][Corruption] damage has a chance to cause your next [Drain Soul][Shadow Bolt] or
  Malefic Grasp to deal ...% increased damage". Dus W2 klopt.
- MISTAKE ("needs time to grow strong again") klopt met Icy Veins: "Agony has a ramp-up period" (GEMETEN).

### Punt 2 - AOE "up to about 10" twijfelachtig
**ONEENS met A.** GEMETEN in Icy Veins, 30 nov 2026, bij de lijst voor meer doelen:
- "Maintain Agony on up to 10 targets."
- "Maintain Agony on up to 14 targets." (dat is de andere talentkeuze)

"Up to about 10" klopt dus. A's voorstel "4 to 6 is plenty" staat in geen enkele bron. Dat zou fout zijn.

De Seed-regels kloppen ook. GEMETEN in Icy Veins:
- "If there are 3+ targets stacked together, use Seed of Corruption to apply and maintain Corruption."
- "Cast Seed of Corruption if already at 5 Soul Shards and 3 targets are close." (in de ene build)
- "... and at least 6 targets are close." (in de andere build)

Sow the Seeds 196226 (GEMETEN, 71423): "Seed of Corruption now embeds demon seeds into $s1 additional nearby
enemies". Dus "vanaf 3 met Sow the Seeds, anders vanaf 6" past erbij. Dat 3 bij Sow the Seeds hoort, is AFGELEID.
Icy Veins zet de twee builds door elkaar op één pagina.

**Voorstel: AOE niet veranderen.**

### Punt 3 - HERO1 "(best in dungeons)" te smal
**EENS.** GEMETEN in Icy Veins talent-pagina, 30 nov 2026:
- "In Season 2, Soul Harvester positions itself as the dominant choice."
- "Single Target - Soul Harvester offers around 2% higher single-target ..."
- "AoE - Soul Harvester is better in any dungeon environment."
- Delves: "Hero talents do not make much of a difference".

De rotatie-pagina zet "best choice" bij Soul Harvester voor één doel én voor AoE (GEMETEN).

Ik zag nog een verbetering. Icy Veins: "Make sure to have 2 or less Soul Shards before casting Dark Harvest"
en "Soul Harvester Shadow of Death requires to go down to 2 shards before casting Dark Harvest" (GEMETEN).
Dark Harvest geeft 3 shards terug (GEMETEN in 71423: Shadow of Death 449638 geeft 1 per seconde, en het kanaal
duurt 3 s). 2 + 3 = 5. Dus "2 or fewer" legt meteen uit waarom (AFGELEID, klopt met de bron).

**Voorstel HERO1:**
`Soul Harvester (the best pick almost everywhere): first spend down to 2 Soul Shards or fewer, then {SPELL:1257052}: it gives you 3 back.`

### Punt 4 - de quiz vraagt in S2 Agony 980, dat 2x in de tekst staat
**ONEENS met A en met de correctie van de coördinator, op één punt.** GEMETEN in de code
(`PlayCards.lua` regel 642-667):
- Zonder override is het antwoord de laatste {SPELL}: 980.
- Maar 980 staat 2x in S2. Dan zoekt de code vanaf het eind een andere spell die maar 1x in de stap staat
  en die de speler kent. Dat is 172 (Corruption).
- **De quiz vraagt bij S2 nu dus al Corruption, niet Agony.** `[2] = 172` toevoegen verandert niets.

Er zit wel een risico in (AFGELEID). Bij Hellcaller wordt 172 vervangen door Wither 445468. Als de client
172 dan niet als "bekend" telt, valt 172 af. Dan blijft 980 het antwoord, met twee gaten in de zin.

**Advies: kies optie A, maar dan met Agony als antwoord.** Agony is "by far your most important spell"
(Icy Veins, GEMETEN). Agony 980 kent elke Affliction-speler. Zet Agony 1x in de tekst, als laatste.
Dan is er geen override nodig, en geen risico met Hellcaller.

**Voorstel S2:**
`Keep {SPELL:172} on the target all the time, and above all {SPELL:980}: it makes your Soul Shards.`

Let op: andere talen moeten mee vertaald worden.

### Punt 5 - quiz [1] 205180, [5] 686, AOE 27243
**EENS.** GEMETEN (id's en namen in 71423, en de code).
- Zonder [1] zou S1 Unstable Affliction vragen. Met [1] vraagt hij Summon Darkglare. Goed.
- Zonder [5] zou S5 Drain Soul 198590 vragen. Die stap valt dan weg voor spelers met Improved Shadow Bolt.
  Met [5] = 686 vraagt hij Shadow Bolt. Goed.
- Zonder AOE-override zou de quiz Unstable Affliction vragen. 27243 (Seed of Corruption) is beter.

### Punt 6 - kent `PlayCardKnowsSpell` Shadow Bolt 686 bij een Drain Soul-speler?
**NIET GEMETEN in de client. AFGELEID: waarschijnlijk wel.**

GEMETEN in 71423:
- Drain Soul-talent 388667 en Improved Shadow Bolt 453080 zitten in dezelfde keuzenode, 72045.
- 388667 heeft een effect met aura 332 (spell op de actiebalk vervangen): 686 wordt 198590.
- Shadow Bolt wordt dus vervangen, niet afgeleerd. Dan geeft `IsSpellKnownOrOverridesKnown(686)` meestal true.

`CHOICE_TWINS` heeft alleen 2120/1254851 en 61882/462620. Shadow Bolt/Drain Soul staat er niet in. GEMETEN.

Hetzelfde geldt voor Corruption 172 bij Hellcaller (Wither, aura 332, effect 1264873).

**Test voor Rob** (Affliction met Drain Soul, max level):
1. `/run print(IsPlayerSpell(686), IsSpellKnownOrOverridesKnown(686), C_Spell.GetOverrideSpell(686))`
2. `/mh playcards check`

Je verwacht 6 vragen. Zie je er 5, dan valt een stap weg.

Valt de test fout uit? Zet dan 686/198590 en 172/445468 bij `CHOICE_TWINS`.

### Punt 7 - TERMS "Out of combat they slowly fill back up to 3"
**De inhoud klopt, maar het woord "fill" is te smal.** GEMETEN in PowerType 71423, rij SOUL_SHARDS:
- MaxBasePower 50 en DisplayModifier 10: dat is max 5.
- CenterPower 30 en DefaultPower 30: dat is 3 shards.
- RegenPeace -5, RegenCombat 0, RegenInterruptTimeMS 12000.

Buiten een gevecht gaan je shards dus naar 3. AFGELEID uit het middelpunt (CenterPower 30): heb je er meer
dan 3, dan zakken ze ook terug naar 3. Daarom past "go back to 3" beter dan "fill back up to 3".

**Voorstel TERMS (alleen de laatste zin anders):**
`Soul Shards are your Warlock power: you can hold at most 5. As Affliction, {SPELL:980} makes them while it hurts; {SPELL:1259790} and {SPELL:27243} each spend 1. Out of combat they slowly go back to 3.`

## Miste A een fout?

Nee. Ik vond geen nieuwe fout in de regels die A OK noemde.
- S1-S5, MISTAKE, AOE, HERO2 en W1-W5 kloppen met Icy Veins van 30 nov 2026 en met 71423 (GEMETEN).
- De enige verbetering die ik zelf vond: HERO1 "spend down to 2 or fewer". Dat is preciezer, geen fout.

## Wat er nog moet gebeuren (bouwchat)

1. Bronregel van kaart [265] bijwerken. Hij zegt nu "Icy Veins 31 Aug". Icy Veins is op 30 nov 2026 nagekeken
   voor 12.1.7, zonder nieuwe rotatie (GEMETEN). Voorstel: "Icy Veins 30 Nov 2026".
   `stampOnly` mag weg als de gidsen nu echt gelezen zijn.
2. Rob doet de test van punt 6.
3. Nieuwe enUS-teksten: HERO1, S2 en TERMS. Daarna de andere talen.
