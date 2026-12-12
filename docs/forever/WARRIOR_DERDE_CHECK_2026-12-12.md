# Warrior derde check (WoW Forever, level 1-60) — 12 dec 2026

Wat is dit: twee helpers keken los van elkaar naar de Warrior-teksten. Vijf punten zag maar één van de twee.
Hier staat per punt of het klopt. Ik heb niets in de code veranderd.

- GEMETEN = ik zag het zelf in een bron met naam en datum (code, DB2, tooltip, gids).
- AFGELEID = ik heb het beredeneerd, niet gezien.
- DB2 = Blizzard-tabellen van Forever build **1.60.1.71346**, via de voordeur (`run gamedata db2 ... --game forever`).
- Let op: de bestanden `docs/forever/WARRIOR_CONTROLERONDE_*.md` heb ik **niet** gelezen. Mijn regels verbieden lezen onder
  `MidnightHelper/docs/`. Dit rapport staat dus los van die rondes.

## Korte uitkomst

| Punt | Oordeel |
| --- | --- |
| 1. Spearing Strike zonder toets in keys12 | **BEVESTIGD** (klein): geen eigen toets, hij valt in block D (Alt) |
| 2. Disarm "Not on beasts" | **BEVESTIGD** (klein): half waar; de regel is "alleen met een wapen" |
| 3. Retaliation "every enemy" | **BEVESTIGD**: misleidend, het stopt na 30 slagen |
| 4. Charge-macro wisselt onnodig van stance met Vanguard | **BEVESTIGD** |
| 5. Tank: Stamina, dan Agility vóór Strength | **VERWORPEN**: de code klopt met de meeste gidsen |

---

## Punt 1 — Spearing Strike (1310222) heeft geen toets in keys12

**Oordeel: BEVESTIGD (klein).** De toets ontbreekt echt. Maar de speler raakt de spell niet kwijt, en de tekst "F3" is
niet fout.

Waarom:
- GEMETEN (code, `Modules/ForeverBlock_Warrior.lua`): in het oude blok `keys` staat `["F3"] = { battle = "Spearing Strike" }`.
  In `keys12` (r.68-113) staat Spearing Strike nergens.
- GEMETEN (code, `Modules/ForeverBlock.lua`, ClassTableRaw r.150-188): in de 12x4-indeling gaat een spell die wel in
  `keys` staat maar niet in `keys12` naar block D (de Alt-toetsen), "so it is never lost".
- GEMETEN (code, `Modules/ForeverHowToPlay.lua`, KeyMap r.1412-1512 en LiveKeys r.1535-1631): de tekst zet "F3" om naar de
  toets waar de spell echt staat. AFGELEID: in het spel ziet een 12x4-speler dus een Alt-toets, niet F3. Niet in het spel
  getest.
- GEMETEN (DB2 SpellShapeshift, 1310222): ShapeshiftMask = 65536 = alleen Battle Stance. GEMETEN (Wowhead Forever-tooltip
  1310222): "Requires Battle Stance".
- GEMETEN (DB2 TraitCond 43518): het talent vraagt 15 punten in de boom. AFGELEID: dat is level 25 (eerste punt op 10,
  daarna één per level). Dat past bij de tekst in ForeverHowToPlay r.284 en r.614.

Welke toets is vrij in keys12:
- GEMETEN (code): **SHIFT-C** is in alle stances vrij. Het commentaar op r.102 zegt: "Sunder Armor moved to 4 (Defensive
  Stance); Shift-C is free." `SHIFT-C` komt in keys12 niet voor (wel in het oude blok, r.61).
- GEMETEN (code): **Z** is vrij in Battle Stance (r.84: alleen `defensive` en `berserker` gevuld). Maar Z is de toets
  "small defensive"; een aanval past daar niet bij.

Voorstel (code, in `keys12` van `Modules/ForeverBlock_Warrior.lua`):

```lua
		["SHIFT-C"] = { battle = "Spearing Strike", why = "talent strike from 25, Battle Stance only" },
```

Pas dan ook het commentaar op r.102 aan ("Shift-C is free" klopt dan niet meer). De tekst in ForeverHowToPlay r.284 en
r.614 ("F3") kan blijven: LiveKeys zet hem zelf om naar SHIFT-C. AFGELEID; in het spel nakijken.

## Punt 2 — Disarm (676): "Not on beasts"

**Oordeel: BEVESTIGD (klein).** "Not on beasts" is half waar. De echte regel is: alleen op een vijand die een wapen vasthoudt.
De meeste beesten hebben geen wapen, maar ook een mens zonder wapen kun je niet ontwapenen.

Waarom:
- GEMETEN (DB2 SpellTargetRestrictions, Forever 1.60.1.71346): voor 676 is er **geen rij**. Er is dus geen regel op soort
  vijand (beest, mens enz.). Positieve controle in dezelfde tabel: 2637 geeft 3 (Beast + Dragonkin) en 118 geeft 193
  (Beast + Humanoid + Critter). Het filter werkt dus.
- GEMETEN (Wowhead Forever-tooltip 676): de tekst noemt geen beesten.
- GEMETEN (Classic, oude bronnen): Blizzard-forum 31 aug 2020: "cannot disarm beasts or NPCs without a weapon in their hand".
  De 1.12-client kent de fout TARGET_NO_WEAPONS "Target has no weapons equipped". Wowpedia, patch 0.7 (2004): "Will only
  work on targets that are carrying weapons".
- AFGELEID: in Forever werkt het net zo. Voor Forever zelf is de wapenregel niet gemeten (de server bepaalt het; DB2 laat
  het niet zien).

Voorstel (tekst, `Locales/enUS.lua` r.9197, `FHOWTO_EARLY_DISARM_FMT`):

```
A strong enemy with a weapon hits you very hard? %s (%s) takes its weapon away for 10 seconds. It only works on an enemy that holds a weapon (most beasts do not). Defensive Stance only.
```

De 10 seconden en "Defensive Stance only" heb ik in deze ronde niet opnieuw gemeten; die laat ik staan.
Na de wijziging: `python tools/check_drift.py` en de andere talen bijwerken.

## Punt 3 — Retaliation (20230): "every enemy"

**Oordeel: BEVESTIGD (misleidend, niet echt fout).** Je slaat terug, maar hooguit 30 keer. Bij veel vijanden is dat snel op.

Waarom:
- GEMETEN (DB2 SpellAuraOptions, 20230, Forever 1.60.1.71346): ProcCharges = **30**.
- GEMETEN (Wowhead Forever-tooltip 20230): "A maximum of 30 attacks will cause retaliation" en aanvallen van achteren
  ("from behind") worden niet teruggeslagen.
- De huidige tekst (r.9145) zegt al "from the front". Dat deel klopt. Alleen het maximum mist.

Voorstel (tekst, `Locales/enUS.lua` r.9145, `FHOWTO_EARLY_RETAL_FMT`):

```
Several enemies hitting you up close? %s (%s): for 15 seconds you hit back at each enemy that hits you from the front, up to 30 times.
```

De 15 seconden heb ik in deze ronde niet opnieuw gemeten; die laat ik staan. Na de wijziging: `check_drift.py`.

## Punt 4 — Charge-macro en Vanguard (1310317)

**Oordeel: BEVESTIGD.** Met Vanguard werkt Charge ook in Defensive Stance. Toch wisselt de macro buiten gevecht eerst naar
Battle Stance. Dat is een onnodige extra druk, en daarna staat de tank in de verkeerde stance.

Waarom:
- GEMETEN (code, `Modules/ForeverMacros.lua` r.402-403): de macro is
  `/cast [nocombat,stance:1] {100}; [combat,stance:3] {20252}; [nocombat] {2457}; {2458}`.
  In Defensive Stance (stance 2), buiten gevecht, kiest hij `[nocombat] {2457}` = Battle Stance. Altijd, ook met Vanguard.
- GEMETEN (DB2, Forever 1.60.1.71346): Vanguard 1310317 heeft aura 332 (vervangt een spell). Het vervangt Charge 100, 6178
  en 11578 door 1240287, 1240288 en 1240289. Die heten alle drie "Charge" en hebben ShapeshiftMask 196608 = Battle +
  Defensive. De gewone Charge heeft 65536 = alleen Battle.
- GEMETEN (code, `Modules/ForeverTalentNext.lua` r.160 en r.175, DB2 71037): Vanguard zit in de **Protection**-boom.
- GEMETEN (DB2 TraitCond 43536): 15 punten in de boom nodig. AFGELEID: level 25. Dat past bij ForeverHowToPlay r.580 en
  r.590 ("from 25").
- AFGELEID (niet in het spel getest): `/cast Charge` in Defensive Stance pakt de Vanguard-versie, omdat die dezelfde naam
  heeft en de oude vervangt.

Voorstel (code, `Modules/ForeverMacros.lua`). Er is al een helper `KnownSpell` (r.122) en een vorm voor rijen die hun eigen
tekst bouwen (`tplFn`, r.609-616; voorbeeld `HunterAspectTpl` r.372-376). Zet bij de andere `...Tpl`-functies:

```lua
local function WarriorChargeTpl()
	-- Vanguard (1310317, Protection talent) gives a Charge that also works in Defensive Stance (DB2 forever
	-- 1.60.1.71346: aura 332 -> 1240287/1240288/1240289, ShapeshiftMask 196608 = Battle + Defensive). GEMETEN.
	local st = KnownSpell(1310317) and "1/2" or "1"
	return "#showtooltip\n/startattack\n/cast [nocombat,stance:" .. st .. "] {100}; [combat,stance:3] {20252}; [nocombat] {2457}; {2458}"
end
```

en zet in de Charge-rij `tplFn = WarriorChargeTpl,` erbij. Laat `tpl` staan als reserve (de bouwer moet nakijken of andere
code `c.tpl` leest; dat heb ik niet gecontroleerd). `[stance:1/2]` is gewone macro-syntax (AFGELEID). Volgens r.1233-1235
worden `tplFn`-rijen ook bijgewerkt in een macro die de speler al heeft (AFGELEID uit het commentaar). In het spel testen:
Defensive Stance, Vanguard geleerd, buiten gevecht één druk = Charge, zonder stance-wissel.

De tekst `Locales/enUS.lua` r.6098 (`FMAC_C_WARRIOR_CHARGE`) mag blijven. Wie wil kan hem uitbreiden:

```
Charge out of combat, Intercept in combat (from level 30); switches to the right stance first if needed (with Vanguard, Charge also works in Defensive Stance).
```

(Dan weer `check_drift.py`.)

## Punt 5 — Tank: Stamina, dan Agility (vóór Strength)

**Oordeel: VERWORPEN.** De code (`Modules/ForeverMainStats.lua` r.165: `WARRIOR = { main = { "STAMINA", "AGILITY" }, armor = true }`)
klopt met de meeste Forever-tankgidsen. Voor een **tank die wil overleven** gaat Agility vóór Strength. Het verschil is wel
klein, en niet elke gids is het eens.

Wat de gidsen zeggen (GEMETEN, zoekresultaten van 12 dec 2026):
- **Wowhead Forever**, Protection Warrior stats (Riyani, bijgewerkt 21 nov 2026). Defensief: Stamina, Defense, Armor,
  **Agility** (4), ... Attack Power/Strength (11). Gebalanceerd: Agility (7) vóór Strength (9). Alleen "Offensive": Strength
  vóór Agility. Letterlijk: Agility is "our second-best primary stat, after Stamina, from a defensive perspective".
- **Icy Veins** (Abide, bijgewerkt 4 nov 2026). Defensief: Stamina, Armor, Agility, Avoidance, Defense. Offensief:
  Expertise, Hit, Agility, Strength, Stamina. In beide lijsten Agility vóór Strength.
- **Mobalytics** (Cliptis, bijgewerkt 9 dec 2026): Stamina eerst; "Agility will take slight priority over Strength".
- **wowhandbook** (11 dec 2026, client 1.60.1.71346): Protection: Agility 0.57 vóór Strength 0.54 per punt.
  Ook "Protection Leveling": Agility vóór Strength.
- **timesaver.gg** (bijgewerkt 12 dec 2026): op level 60 Agility vóór Strength (gebalanceerd 7 tegen 9; defensief Agility
  in de top 4). Maar tijdens het levelen: Weapon > **Strength** > Stamina > Armor > Agility.
- Andersom: **wowforeverbislist** (11 dec 2026, WoWSims "Pre-BiS - Balanced"): Strength 0.55, Agility 0.50.
  **SixtySim** (6 dec 2026) rekent alleen dreiging (threat): Strength 1.00, Agility 0.25. **wowforeverbuilder** (geen datum)
  noemt Agility niet.

De omrekening (GEMETEN in de gidsen hierboven, niet in DB2; dat heb ik niet kunnen meten):
- 1 Agility = 2 Armor; 20 Agility = 1% crit en 1% dodge (Wowhead 21 nov, Icy Veins 4 nov, Mobalytics 9 dec).
- 1 Strength = 2 Attack Power; 20 Strength = 1 Block Value (Wowhead 21 nov, Icy Veins 4 nov).
- AFGELEID: Agility helpt dus vooral om te overleven (armor en dodge). Strength helpt vooral om schade en dreiging te maken.
  Voor een lijst "wat zoek je als tank" is Stamina, dan Agility, verdedigbaar.

Voorstel: **geen code-wijziging.** Hooguit het commentaar bij r.158-177 aanvullen met de nieuwere bronnen (Mobalytics 9 dec,
wowhandbook 11 dec) en met de kanttekening: "while levelling, timesaver.gg (12 Dec 2026) puts Strength first; wowforeverbislist
(11 Dec) has Strength 0.55 vs Agility 0.50". Rob kan kiezen of een levelende tank een andere volgorde moet zien; dat is een
keuze, geen fout.

---

## Wat ik niet kon meten

- Alles wat in het spel moet blijken: de echte toets in 12x4 (punt 1), Disarm op een mens zonder wapen in Forever (punt 2),
  `/cast Charge` met Vanguard in Defensive Stance (punt 4).
- De stat-omrekening in DB2 (punt 5): alleen uit gidsen.
- De duur van Disarm (10 s) en Retaliation (15 s): niet opnieuw gemeten in deze ronde.
- De scratchpad van de voordeur wordt door andere helpers gedeeld. Twee keer kwam er vreemde uitvoer. Ik heb toen de job
  opnieuw gedraaid en alleen uitvoer met mijn eigen `job:`-regel gebruikt.
