# Paladin (WoW Forever, 1-60): derde, beslissende check, 12 dec 2026

Alleen gelezen en gemeten. Er is niets in de code veranderd.

## Bronnen

- **[DB2]**: Blizzard-tabellen van WoW Forever, build **1.60.1.71346** (wago.tools), via `tools/gamedata.py`, gelezen op 12 dec 2026.
- **[WH]**: Wowhead Forever tooltip-JSON (`nether.wowhead.com/forever/tooltip/spell/<id>`), gelezen op 12 dec 2026.
- **[CODE]**: de MH-code zelf, gelezen op 12 dec 2026.
- **GEMETEN** = ik heb het zelf in die bron gezien.
- **AFGELEID** = ik heb het beredeneerd, maar niet in het spel gezien.

## Kort

| Punt | Oordeel |
|---|---|
| 1. Hammer of the Righteous 407632 | **ONBESLIST** (hoe je hem leert). Wel **FOUT** in de Shift-uitleg: hij deelt zijn cooldown met Holy Strike. |
| 2. Exorcism op twee toetsen | **KLOPT**: de motor zet hem niet dubbel. Wel een **kleine FOUT** in de why-tekst van toets 4, van level 20 tot 43. |
| 3. Shift doet lang niets | **FOUT (klein)**: de tekst moet het level noemen. |
| 4. "Doe dit nu": Swift Judgement als taunt | **FOUT (klein)**: hij taunt alleen met Seal of Fury aan. |
| 5. Light's Vigil-macro | **FOUT**: Shift zonder doel cast Light's Vigil op jezelf, geen Holy Shock. |

---

## PUNT 1: Hammer of the Righteous (407632)

### Oordeel

- **Hoe je hem leert: ONBESLIST.** De data laat geen weg zien die zeker in Forever bestaat.
- **Shift = Holy Strike in de macro: FOUT.** Beide spells delen één cooldown.

### Waarom

**De spell zelf**
- GEMETEN [WH 407632]: 6% van je basis-mana. Melee-bereik. Instant. Cooldown 6 sec. "Requires level 40".
  - Hij raakt je doel plus "up to 3 additional nearby targets".
  - De tooltip zegt ook "Cooldown shared with Crusader Strike". Dat is een oude tekst uit Season of Discovery.
- GEMETEN [DB2 SpellCategories]: 407632 zit in **Category 2404**. Holy Strike (678, 679, 1866, 10333) zit daar ook in.
- GEMETEN [DB2 SpellCooldowns]: beide hebben een **CategoryRecoveryTime** en geen gewone RecoveryTime.
  - 407632: CategoryRecoveryTime 6000.
  - Holy Strike 679: CategoryRecoveryTime 10000.
  - Judgement 20271 heeft wél een eigen RecoveryTime (10000). Dat is de controle dat ik het verschil goed lees.
- AFGELEID (normale WoW-regel voor een categorie-cooldown):
  - Na de Hammer kun je Holy Strike 6 sec niet gebruiken.
  - Na Holy Strike kun je de Hammer 10 sec niet gebruiken.
  - Dus met Shift Holy Strike drukken houdt je Hammer langer tegen.
  - Die regel geldt ook voor de gewone toetsen: toets 1 (Holy Strike) en Shift-2 (Hammer) zijn samen één cooldown.
- GEMETEN [DB2 SpellEffect 1328544, Shieldsworn]: aura 107, misc 11, -4000. De tooltip zegt "Reduces the cooldown of your Holy Strike ability by 4 sec".
  - Dit talent geeft de Hammer niet.

**Hoe je hem leert**
- GEMETEN [DB2 SkillLineAbility]: rij 59214, SkillLine 267 (Protection), AcquireMethod 0.
  - Die rij staat vlak bij de Forever-rijen van Swift Judgement (59239) en Holy Strike (59243).
  - De SoD-rune Crusader Strike 409914 heeft géén rij.
  - AFGELEID: Forever heeft de Hammer dus bewust in de spellijst gezet.
- GEMETEN [DB2 SpellEffect]: de enige leer-weg die ik zag is 410013 "Engrave Bracers - Hammer of the Righteous".
  - Effect 54, enchant 6849, SkillLine 2851. Dat is het rune-graveren uit Season of Discovery.
  - Of graveren in Forever bestaat, weet ik niet. NIET GEMETEN.
- Niet gevonden in drie bronnen. Een leeg resultaat bewijst niets, behalve waar er een controle was:
  - **SpellLearnSpell**: 0 rijen. Controle: de tabel geeft wel 66 rijen.
  - **TraitDefinition**: geen talent dat 407632 geeft.
  - **MH's ForeverTrainerData**: geen 407632. De andere Paladin-spells staan er wel in.
- [CODE] `ForeverQuestHint.lua:671 { false, 145, 0, { 407632 } }` gaat alleen over welk wapen de spell nodig heeft. Het zegt niets over hoe je hem leert.

### Wat Rob in het spel test

1. Zoek een Protection-paladin van level 40 of hoger. Typ `/dump IsPlayerSpell(407632)`.
   - Kijk ook of de spell in het spellboek staat of bij de trainer te koop is.
2. Heeft hij de Hammer? Druk de Hammer en kijk direct naar de Holy Strike-knop.
   - Wordt die meteen grijs met een klokje, dan is de gedeelde cooldown bevestigd.

### Voorstel

Tekst (`Locales/enUS.lua:6028`, daarna de andere talen bijwerken met check_drift):

```lua
FMAC_S_PALADIN_RIGHTEOUS = "Hammer of the Righteous (also hits up to 3 enemies near your target) with auto-attack. It shares its cooldown with Holy Strike.",
```

Code (`Modules/ForeverMacros.lua`, de macro `righteous`): Shift weghalen.

```lua
tpl = "#showtooltip {407632}\n/startattack\n/cast {407632}",
```

- Wil de bouwchat Shift houden, dan moet de tekst eerlijk zijn: "Shift = Holy Strike; same cooldown, so pressing it delays the Hammer."
- Het tweede deel (ook toets 1 en Shift-2 in de normale indeling) is een keuze voor de bouwchat. Ik heb er geen tekst voor.

---

## PUNT 2: Exorcism op twee toetsen (12x4, level 20 tot 43)

### Oordeel

- **De twee toetsen: KLOPT.** Exorcism staat niet dubbel. De motor laat Shift-4 leeg zolang Exorcism op toets 4 staat.
- **De why-tekst van toets 4: kleine FOUT** van level 20 tot 43.

### Waarom

**De code** (GEMETEN [CODE])
- `ForeverBlock_Paladin.lua:80`: `["4"] = { base = { "Hammer of Wrath", "Exorcism" }, why = "execute at 20% health; Exorcism until Hammer of Wrath (44)" }`.
- Regel 95: `["SHIFT-4"] = { base = "Exorcism", ... }`.
- `ForeverBlock.lua` `FallbackHeld` (regels 475-525): staat in een lijst de eerste bekende spell op plek 2 of later, dan "houdt" die toets hem vast.
  - Van 20 tot 43 is dat zo: Hammer of Wrath ken je nog niet, dus Exorcism op plek 2.
- `ForeverBlock.lua` `FirstFor` (regels 531-551): een toets met dezelfde spell die door een andere toets wordt vastgehouden, krijgt `nil`.
  - De macro-bouwer maakt dan niets (regel 915).
- AFGELEID (code gelezen, niet in het spel gezien):
  - Van 20 tot 43: toets 4 = Exorcism, Shift-4 = leeg.
  - Vanaf 44: toets 4 = Hammer of Wrath, Shift-4 = Exorcism.
- AFGELEID: de toets-namen in HowToPlay volgen dit, via KeyMap in `ForeverHowToPlay.lua:1414-1511`.
  - Daar telt "held" eerst, dan "primary", dan "any".
  - Dus "Exorcism (4)" tot 43, en "(Shift-4)" vanaf 44.

**De spells**
- GEMETEN [WH 879]: Exorcism. "Causes 80 to 90 Holy damage to an Undead or Demon target." Cooldown 15 sec, 30 yd, level 20.
- GEMETEN [WH 24275]: Hammer of Wrath. "Only usable on enemies that have 20% or less health". Level 44, cooldown 6 sec, cast 1 sec.

**De why-tekst**
- "execute at 20% health" is waar voor Hammer of Wrath, maar niet voor Exorcism.
- Van 20 tot 43 staat er Exorcism op de toets, dus dan klopt de tekst half.
- GEMETEN [CODE `ForeverBlock.lua:1518`]: why-teksten zie je alleen via `/mh block why`, in het Engels. Het risico is dus klein.

### Wat Rob in het spel test

- Zet een paladin van level 20 tot 43 op 12x4.
- Controleer dat Shift-4 leeg is en toets 4 Exorcism is.
- Lees `/mh block why`.

### Voorstel

`Modules/ForeverBlock_Paladin.lua:80`:

```lua
["4"] = { base = { "Hammer of Wrath", "Exorcism" }, why = "execute: Hammer of Wrath (44), only on an enemy at 20% health or less; before 44 Exorcism here (Undead and Demons only)" },
```

---

## PUNT 3: Shift doet lang niets

### Oordeel

**FOUT (klein).** Twee macro's beloven Shift vanaf het begin, maar de Shift-spell komt later.

### Waarom

**Holy Light-macro** (`holylight`)
- GEMETEN [CODE]: de macro komt op level 1 (need 635). Shift = Flash of Light 19750.
- GEMETEN [CODE ForeverTrainerData]: Flash of Light komt op level 20.
- GEMETEN [CODE enUS:6109]: de tekst zegt alleen "Shift = Flash of Light".

**Judgement-macro** (`judgement`, Protection)
- GEMETEN [CODE]: de macro komt op level 4 (need 20271). Shift = Swift Judgement 1310994.
- [CODE] `ForeverHowToPlay.lua:1097` en de toets-tabel zeggen: talent, vanaf 25.
  - In deze check niet opnieuw in DB2 nagemeten.
- GEMETEN [CODE enUS:6027]: de tekst zegt "Shift = Swift Judgement, own cooldown" zonder level.

**Wat er gebeurt** (AFGELEID uit de macro-regels)
- Met Shift ingedrukt past de Shift-regel altijd. Daar staat `[mod:shift,@player]` of `[mod:shift]` zonder verdere voorwaarde.
- Dus de macro valt níet terug op Holy Light of Judgement. Hij probeert een spell die je nog niet hebt.
- Gevolg: er gebeurt niets, of je krijgt een foutmelding.
- Kiest een speler Swift Judgement nooit als talent, dan doet Shift de hele game niets.

**Ter controle**
- GEMETEN [CODE]: de Divine Favor-macro (level 20) gebruikt ook Flash of Light op Shift. Die is wél goed, want beide komen op 20.

### Wat Rob in het spel test

- Neem een paladin onder level 20. Houd Shift ingedrukt en druk de Holy Light-macro.
- Kijk wat er gebeurt: niets, een foutmelding, of toch Holy Light?

### Voorstel

`Locales/enUS.lua` (daarna nlNL en de andere talen):

```lua
FMAC_C_PALADIN_HOLYLIGHT = "Holy Light on the friend under your mouse, else your friendly target, else you; Shift = Flash of Light (from level 20).",
FMAC_S_PALADIN_JUDGEMENT = "Judgement on mouseover, else target (taunts with Seal of Fury); Shift = Swift Judgement (talent, from 25), own cooldown.",
```

---

## PUNT 4: de "Doe dit nu"-regel noemt Swift Judgement een taunt

### Oordeel

**FOUT (klein).** Swift Judgement taunt alleen als Seal of Fury aan staat. De regel zegt dat niet.

### Waarom

**De regel zelf**
- GEMETEN [CODE `ForeverHowToPlay.lua:2804`]: `{ "Swift Judgement", "FHOWTO_EARLY_TAUNT2_FMT", band = 2, names = { 20271 } }`.
- GEMETEN [CODE enUS:9113]: "Enemy runs to someone else and %s is not ready? %s (%s)." Er staat geen voorwaarde in.
- GEMETEN (Grep in `Modules/`): TAUNT2 wordt alleen door de Paladin gebruikt.
  - Controle in dezelfde zoekopdracht: `FHOWTO_EARLY_TAUNT_FMT` vond wel Growl (2829) en Taunt (2945).
  - Een andere tekst raakt dus geen andere class.

**De spells**
- GEMETEN [WH 1310994]: Swift Judgement. "Refer to individual Seals for Judgement effect. Does not share a cooldown with your Judgement ability." Cooldown 1 min, 10 yd.
- GEMETEN [WH 1311649]: Seal of Fury. "Unleashing this Seal's energy inflicts 26 to 28 Holy damage ... and taunts the target to attack you for 3 sec."
- AFGELEID: de taunt zit dus in het zegel, niet in Swift Judgement. Zonder Seal of Fury taunt hij niet.

**Wat MH elders al goed zegt** (GEMETEN [CODE])
- De Prot-uitleg zegt het wel (`ForeverHowToPlay.lua:1094`): "With Seal of Fury on, Judgement is your taunt (3 seconds)."
- De macro-tekst zegt het ook (enUS:6027): "(taunts with Seal of Fury)".
- Alleen de korte "Doe dit nu"-regel mist het.

### Voorstel

`Locales/enUS.lua:9113` (daarna de andere talen):

```lua
FHOWTO_EARLY_TAUNT2_FMT = "Enemy runs to someone else and %s is not ready? %s (%s), with Seal of Fury on.",
```

---

## PUNT 5: de Light's Vigil-macro, Shift zonder doel

### Oordeel

**FOUT.** De tekst belooft "Shift = Holy Shock". Maar Shift zonder mouseover en zonder doel cast **Light's Vigil op jezelf**.

### Waarom

**De macro** (GEMETEN [CODE ForeverMacros, `lightsvigil`])

```
/cast [mod:shift,@mouseover,exists,nodead][mod:shift,exists,nodead] {1311606}; [@mouseover,help,nodead][help,nodead][@player] {1310911}
```

**Wat er gebeurt** (AFGELEID uit de macro-regels)
- `/cast` neemt de eerste regel die past.
- Met Shift, maar zonder mouseover en zonder doel:
  - De twee Shift-regels hebben `exists` nodig. Ze passen dus niet.
  - Na de `;` past `[@player]`. Dan wordt het **Light's Vigil (1310911) op jezelf**.
- `#showtooltip` toont met Shift wél het Holy Shock-icoon. Het icoon belooft dus iets anders dan wat er gebeurt.

**De tekst**
- GEMETEN [CODE enUS:6024]: "Light's Vigil on mouseover, else target, else you; Shift = Holy Shock (no cooldown on a Vigil target, heals party)."

**De spells**
- GEMETEN [WH 1311606]: Holy Shock. Talent, 20-40 yd, cooldown 10 sec, "Requires level 30". Heelt een vriend of doet schade aan een vijand.
- GEMETEN [WH 1310911]: Light's Vigil. De volgende Holy Shock op dat doel heeft geen cooldown en heelt ook de groep van dat doel.

### Wat Rob in het spel test

- Neem een Holy-paladin van 40 of hoger. Zet geen doel en houd je muis op niets.
- Houd Shift ingedrukt en druk de macro. Kijk wat er gecast wordt.
- Verwachting (AFGELEID): Light's Vigil op jezelf.

### Voorstel (kies er één)

**Code (beste)**: Holy Shock op jezelf als er niets anders is. `Modules/ForeverMacros.lua`, macro `lightsvigil`:

```lua
tpl = "#showtooltip [mod:shift] {1311606}; {1310911}\n/cast [mod:shift,@mouseover,exists,nodead][mod:shift,exists,nodead][mod:shift,@player] {1311606}; [@mouseover,help,nodead][help,nodead][@player] {1310911}",
```

- AFGELEID: Holy Shock mag op jezelf, want het is een heal op een vriend. Rob test dat na de wijziging.

**Of alleen de tekst** (enUS:6024):

```lua
FMAC_S_PALADIN_LIGHTSVIGIL = "Light's Vigil on mouseover, else target, else you; Shift = Holy Shock on mouseover or target (no cooldown on a Vigil target, heals party). Shift with no target: Light's Vigil on you.",
```
