Telling: FOUT 0, TWIJFEL 1

# Releasepoort Warrior, ronde B, deel 1 (zinnen 1-8), 12 dec 2026

Wat: zinnen 1-8 uit `docs/forever/RELEASEPOORT_WARRIOR_ZINNEN_2026-12-12.md`, gecontroleerd voor WoW Forever
build 1.60.1.71346. Ik heb elke zin ook in het echte bestand gelezen. De tekst daar is gelijk aan de lijst.
Onafhankelijk gedaan: geen andere RELEASEPOORT_WARRIOR-, CONTROLERONDE- of DERDE_CHECK-rapporten gelezen. Geen code veranderd.

Bronnen (allemaal 12 dec 2026 gemeten):
- DB2 = Blizzards eigen tabellen, Forever build 1.60.1.71346, via `tools/gamedata.py` (wago.tools).
- Tooltip = Wowhead Forever tooltip (nether.wowhead.com/forever), via `tools/gamedata.py`.
- Gidsen (web, gevonden met Exa op 12 dec 2026): Wowhead Forever Protection stat-gids (Riyani, 21 nov 2026),
  timesaver.gg (4/5 dec 2026), mobalytics KallTorak (5 dec 2026), mobalytics Cliptis (geen datum),
  foreverspec.com (9 dec 2026, build 1.60.1.71346), lootguard.de (11 dec 2026).

Talentlevels: uit TraitCond (punten nodig in de boom). Talentpunten: 1 per level van 10 t/m 60 (DB2
TraitCurrencySource 3820, rijen 36242-36292). Dus vroegste level = 10 + punten nodig. De perk "Talented" geeft extra
punten op level 9/8/7/6/5 (rijen 37163-37167), dus tot 5 levels eerder.

---

## Zin 1: Bloodrage (F1). OK

Tekst: "Bloodrage (10): gives you Rage right away and a bit more over a few seconds. It costs 20% of your base health,
so less than a fifth once your gear adds Stamina. Cooldown 1 minute."

- Level 10: GEMETEN. Tooltip 2687 "Requires level 10". `ForeverTrainerData.lua` regel 1317: `l = 10, id = 2687`.
- Rage meteen en daarna meer: GEMETEN. DB2 SpellEffect 2687: effect 0 = energize 100 (= 10 Rage), effect 1 start spell
  29131. DB2 SpellEffect 29131: elke 1000 ms 10 (= 1 Rage per seconde). Tooltip 2687: "Generates 10 rage ... and then an
  additional 10 rage over 10 sec."
- 20% van je base health: GEMETEN. Tooltip 2687 "20% of base health".
- "less than a fifth once your gear adds Stamina": AFGELEID. De prijs hangt aan je basis-health. Stamina van gear
  maakt je max health groter, dus het deel wordt kleiner. Klopt.
- Cooldown 1 minuut: GEMETEN. DB2 SpellCooldowns 2687: RecoveryTime 60000 ms. Tooltip: "1 min cooldown".
- F1: GEMETEN in code. `ForeverBlock_Warrior.lua` regel 35 `["F1"] = { all = "Bloodrage" }`.

Kleine wens (geen fout): "a bit more over a few seconds" is eigenlijk 10 Rage extra over 10 seconden. Wie het precies
wil: "gives you 10 Rage right away and 10 more over 10 seconds".

## Zin 2: Spearing Strike (F3) op 25. OK

Tekst: "Spearing Strike (F3, a talent, Battle Stance only) at 25: an extra hard hit on Giants, Dragonkin and mounted
enemies, and it knocks riders off their mount."

- Talent: GEMETEN. Tooltip 1310222 "Talent". DB2 TraitDefinition 135480 = spell 1310222.
- Alleen Battle Stance: GEMETEN. Tooltip 1310222 "Requires Battle Stance".
- Level 25: GEMETEN. Node 105949, groep 11647, TraitCond 43518 = 15 punten in groep 12823. 10 + 15 = level 25
  (AFGELEID uit de puntenregel hierboven). Met de perk kan het tot 5 levels eerder; dat staat al in de zin ervoor.
- Extra hard op Giants, Dragonkin en mounted: GEMETEN. Tooltip: 75% wapenschade, en nog eens 75% tegen Giants,
  Dragonkin en mounted targets.
- Riders van hun mount: GEMETEN. Tooltip: "Mounted targets are dismounted."
- F3: GEMETEN in code. `ForeverBlock_Warrior.lua` regel 54 `["F3"] = { battle = "Spearing Strike" }`.

## Zin 3: dungeons en levels. OK

Tekst: "Ragefire Chasm (Horde) from level 13, the Hall of Thanes (in an Alliance city, open to both) from 13, Wailing
Caverns from 15, the Deadmines from 17."

- Levels: GEMETEN. DB2 GroupFinderActivity, MinLevel: Ragefire Chasm (798) 13, Hall of Thanes (1984) 13, Wailing
  Caverns (796) 15, Deadmines (799) 17. Gelijk aan `ForeverDungeons.lua` regels 59-67.
- Ragefire alleen Horde: GEMETEN + AFGELEID. GroupFinderActivity 798 heeft PlayerCondition 923. DB2 PlayerCondition 923
  RaceMasks_0 = 1309324210. Die bits zijn o.a. Orc, Undead, Tauren, Troll, Goblin en Blood Elf (mijn eigen uitrekening,
  AFGELEID). Dus Horde.
- Hall of Thanes open voor beide: GEMETEN. GroupFinderActivity 1984 heeft PlayerCondition 0 (geen beperking).
- In een Alliance-stad: GEMETEN in code-data. `ForeverDungeons.lua` regel 64 zet de ingang in zone 1455. DB2 UiMap
  1455 = Ironforge. (De ingang zelf komt uit HandyNotes v1.02; dat heb ik niet opnieuw nagelopen.)
- Let op, geen fout: Ruins of Lordaeron (GroupFinderActivity 1982, vanaf 15, PlayerCondition 0) staat niet in het rijtje.
  Dat mag; de zin noemt voorbeelden.
- Een leeg resultaat in DB2 LFGDungeons (filter op MapID gaf 0 rijen) heb ik NIET gebruikt: zonder positieve controle
  bewijst dat niets.

Bijzaak (buiten deel 1): het Paladin-blok (regel 1154) en het Druid-blok (regel 1167) zeggen "the Hall of Thanes for
the Alliance". Volgens dezelfde meting is die dungeon open voor beide kanten. Misschien gelijk trekken met de Warrior-zin.

## Zin 4: Defensive Stance, 80% threat. OK

Tekst: "In Forever, Defensive Stance raises all your threat by 80%, so enemies stay on you."

- 80%, alle threat: GEMETEN. DB2 SpellEffect 7376 (het passieve deel van Defensive Stance): effect 2, aura 10
  (threat), waarde 80, school-masker 127 (alle scholen). Tooltip 71: "Increases all threat generated by 80%."
- "so enemies stay on you": AFGELEID uit de 80%.
- Ter info: dezelfde stance geeft ook -10% schade genomen en -10% schade gedaan (SpellEffect 7376 effect 0 en 1, -10).
  Dat staat niet in de zin; hoeft ook niet.

## Zin 5: Stats for tanking. TWIJFEL

Tekst: "Stamina first. The guides disagree on the rest: one puts Defense last, another wants Defense up to 440 early.
For threat: hit." (Expertise is eruit gehaald.)

Wat klopt:
- Defense bestaat in Forever: GEMETEN. DB2 SkillLine 95 "Defense".
- Hit bestaat in Forever: GEMETEN. DB2 Spell, tekst "Improves your chance to hit": 55 rijen (o.a. 13705, 15464).
- "another wants Defense up to 440 early": GEMETEN. Wowhead-gids (21 nov 2026, defensieve lijst) en foreverspec
  (9 dec 2026, raid) zetten "Defense to 440" op plek 2.
- "one puts Defense last": ongeveer GEMETEN. Mobalytics KallTorak (5 dec 2026) zet Defense als laatste genummerde stat
  (9 van 9); alleen Haste, Parry, Dodge en Block chance staan daar nog onder.

Waarom twijfel:
1. Expertise weghalen botst met de bronnen. Alle zes gidsen die ik vond noemen Expertise voor de Warrior-tank in Forever,
   vaak heel hoog: Wowhead (21 nov), timesaver (4 dec: "New in Forever; shows on items"), KallTorak (5 dec: "Expertise
   up to 6.5% - New in WoW: Forever", plek 1 op level 60), foreverspec (9 dec), lootguard (11 dec), Cliptis. Caps volgens
   die gidsen: 6.5% en 14%. In DB2 vond ik het effect ook: Spell 30919 (talent "Weapon Expertise", node 105726) "Reduces
   the chance for your attacks to be Dodged or Parried" en Spell 1213201 (rune) "less chance to be Dodged or Parried".
   Het woord "Expertise" als item-stat heb ik NIET in DB2 gemeten; dat komt alleen uit de gidsen.
2. "Stamina first" klinkt alsof alle gidsen het eens zijn. Dat is niet zo. Eerst Stamina: Cliptis, foreverspec (raid),
   Wowhead en timesaver (alleen hun defensieve lijst). Niet eerst Stamina: Wowhead en timesaver gebalanceerd (Expertise
   6.5% eerst), KallTorak op 60 (Expertise eerst), lootguard (Hit eerst). Tijdens levelen zetten foreverspec en
   KallTorak wapen/Strength vóór Stamina.

Voorstel (Engels, eenvoudig):
"**Stats for tanking:** the guides disagree. Most put Stamina near the top, and Defense up to 440 so raid bosses cannot
crit you. For threat: hit (8% against bosses) and Expertise (fewer dodges and parries)."
Of, als de bouwchat Expertise bewust weghaalde om een andere reden: zet die reden met bron in de code-commentaar, want
de gidsen van nov-dec 2026 zeggen het tegenovergestelde.

## Zin 6: FWADV_WAR_7, Weaponmaster (1290261). OK

Tekst (enUS.lua regel 5631): "the Arms talent Weaponmaster: axes and polearms give crit, maces and staves ignore armor,
swords give extra attacks. Two-Handed Weapon Specialization helps every two-hander. Your race no longer gives a weapon
bonus. Weaponmaster needs 20 points in Arms. Tanking with a shield in Protection? Then the weapon type does not matter:
pick by damage per second and stats."

- Id 1290261 is het talent: GEMETEN. DB2 TraitDefinition 135475 = spell 1290261 (node 105944, MaxRanks 5). De oude id
  12281 is nu de proc-spell ("Proc chance 5%", tooltip), niet het talent. Wissel klopt.
- Bijl/polearm crit, mace/staf armor negeren, zwaard extra aanval: GEMETEN. Tooltip 1290261 (5% crit, 15% armor
  negeren, 5% kans op extra aanval). DB2 SpellEffect 1290261: 5, 15, 5.
- 20 punten in Arms: GEMETEN. Groep 11646, TraitCond 43517 = 20 punten in groep 12821. Die groep bevat Arms-nodes
  105948 en 105949 (AFGELEID: dus de Arms-boom). Vroegste level 30.
- Two-Handed Weapon Specialization helpt elke tweehander: GEMETEN. Tooltip 12163 "+1% damage with two-handed melee
  weapons" (per rank, MaxRanks 3), geen wapensoort genoemd.
- Ras geeft geen wapenbonus meer: GEMETEN voor Human en Orc. Tooltip 20597 heet nu "Ruthless" (+1% crit met alles);
  tooltip 20574 heet nu "Savage" (+1% crit met alles). DB2 SkillLineAbility: 20597 hoort bij Human (lijn 754). NIET
  gemeten voor Dwarf (20595) en Troll (26290): Wowhead gaf 404, en dat bewijst niets.
- Protection met schild, wapensoort maakt niet uit: AFGELEID. Weaponmaster zit in de Arms-boom, dus zonder Arms-punten
  geeft de wapensoort geen bonus.

## Zin 7: FMAC_S_WARRIOR_MORTALSTRIKE. OK

Tekst (enUS.lua regel 5997): "Mortal Strike (cuts the enemy's healing) with auto-attack; hold Shift for Hamstring to
slow instead (Battle or Berserker Stance)."

- Mortal Strike verlaagt healing: GEMETEN. Tooltip 12294: healing -50% voor 10 sec.
- Talent, level 40: GEMETEN. Groep 11644, TraitCond 43515 = 30 punten in Arms (groep 11650). 10 + 30 = 40. Gelijk aan
  de macro (`ForeverMacros.lua` regel 648-658: level 40).
- Hamstring vertraagt, Battle of Berserker Stance: GEMETEN. Tooltip 1715: "Requires Battle Stance, Berserker Stance",
  40% trager, 15 sec. Level 8 (`ForeverTrainerData.lua` regel 1315).
- Met auto-attack: GEMETEN in code. De macro heeft `/startattack`.

Bijzaak: de de/fr/es/pt/ru-vertalingen missen het stuk "(Battle or Berserker Stance)". Geen fout in de Engelse zin.

## Zin 8: FMAC_S_WARRIOR_DEATHWISH. OK

Tekst (enUS.lua regel 6001): "Burst: Bloodrage (costs some health), Death Wish and your lower trinket (slot 14) in one
press."

- Bloodrage kost health: GEMETEN (zie zin 1).
- Alles in één druk: GEMETEN + AFGELEID. DB2 SpellCooldowns: Bloodrage 2687 StartRecoveryTime 0 (geen global cooldown),
  Death Wish 12328 StartRecoveryTime 1500. Dus Bloodrage blokkeert Death Wish niet. Een trinket gebruiken heeft geen
  global cooldown nodig (AFGELEID, algemene spelregel). Bloodrage geeft meteen 10 Rage; Death Wish kost 10 Rage
  (tooltip 12328). Dat past precies.
- Death Wish: talent, level 30: GEMETEN. Groep 11660, TraitCond 43529 = 20 punten in groep 12827. 10 + 20 = 30. Gelijk
  aan de macro (level 30). Tooltip 12328: +20% fysieke schade, immuun voor fear, +5% schade genomen, 30 sec, 3 min
  cooldown (DB2 RecoveryTime 180000).
- Slot 14 = onderste trinket: AFGELEID (WoW-standaard: slot 13 boven, 14 onder). De macro heeft `/use 14`.

---

## Kort

- FOUT: 0.
- TWIJFEL: 1, zin 5 (Expertise eruit, terwijl alle zes gevonden Forever-gidsen van nov-dec 2026 Expertise noemen, vaak
  bovenaan; en "Stamina first" is geen gedeelde mening van de gidsen).
- Bijzaken buiten deel 1: Paladin- en Druid-blok zeggen "Hall of Thanes for the Alliance" (meting: open voor beide);
  vertalingen van zin 7 missen de stance.
