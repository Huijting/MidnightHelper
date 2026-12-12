**Telling: FOUT 0, TWIJFEL 3**

Releasepoort Shaman (WoW Forever), ronde A, deel 2: de code-wijzigingen (punt 9-12).
Datum: 12 dec 2026. Alleen gelezen. Geen code veranderd.

Bronnen: de Lua-bestanden in `Modules/` (gelezen op 12 dec 2026) en de DB2-tabel SpellName en Spell (Forever build
1.60.1.71346, via `tools/gamedata.py`, 12 dec 2026).

GEMETEN = ik zag het in een bron met datum. AFGELEID = ik heb het geredeneerd, niet gezien.
De telling FOUT/TWIJFEL is mijn oordeel.

---

## Punt 9 - ForeverMainStats: `main = { "STRENGTH" }` plus `later`

**Waar:** `Modules/ForeverMainStats.lua`, SHAMAN class-rij (r.52-54) en `BY_TREE.SHAMAN[2]` (r.131-139).

**Wat:** Beide rijen hebben nu één stat in `main` en een `later`-blok met talent "Mental Dexterity" en twee stats.

**Waarom:**
- GEMETEN (code lezen, 12 dec 2026): één stat in `main` geeft geen nil-fout in de lezers.
  - QuestHint (MainFor, Score, Explain, Physical): gebruikt `ipairs` en heeft `if not main`-bewakers.
  - DoNow (StatSentence): gebruikt `main[1]` met bewaker `main and main[1]`.
  - ForeverBlock (KnownRaw): leest `main` niet. Geen risico.
- GEMETEN: de tweede stat kreeg gewicht 0,5 uit `WEIGHT = {1, 0.5}`. Met één stat telt alleen gewicht 1. Dat is bedoeld.
- AFGELEID: hoe het in het spel er uitziet. Niet in het spel gezien.

**Voorstel:** Geen wijziging nodig. Het oude commentaar op r.41-43 van ForeverMainStats.lua is een beetje verouderd
(het noemt nog de oude volgorde). Klein, mag mee in dezelfde commit.

---

## Punt 10 - ForeverDoNow: StatSentence leest ook `later`

**Waar:** `Modules/ForeverDoNow.lua` r.313-369.

**Wat:** De zin leest nu `later` als het talent bekend is. Raakt Enhancement Shaman, Ret Paladin en Hunter.

**Waarom:**
- GEMETEN (code lezen): geen nieuwe nil-fouten. Alle `main`-lezers beschermen tegen een lege lijst.
- GEMETEN: de talentnamen in `later.talent` staan in `ForeverTalentNext.lua` met id
  (r.117 Mental Dexterity 415140, r.73 Champion of the Light 1311084, r.324 Careful Aim 1223984).
- TWIJFEL (diagnose): `/mh donow check` (r.1802-1804) print alleen `def.main` en `def.equal`. Het print NIET `later`.
  Dan kan de check niet laten zien waarom de zin "Strength" zegt en niet "Strength, Intellect". Dat is een bouwen-dat-kan-zwijgen-geval.
- TWIJFEL (in het spel): of `later` ooit omschakelt hangt af van punt 12 (spellboek-plek van een passief talent).

**Voorstel:** Laat `/mh donow check` ook `later.talent`, "bekend ja/nee" en de reden printen.

---

## Punt 11 - ForeverTalentNext: commentaar SETTLED

**Waar:** `Modules/ForeverTalentNext.lua` r.43-52.

**Wat:** Alleen commentaar.

**Waarom:** GEMETEN (code lezen): het commentaar staat op SETTLED. Er verandert geen code.

**Voorstel:** Geen.

---

## Punt 12 - ForeverSpellIds: drie nieuwe regels (r.502-504)

**Waar:** `Modules/ForeverSpellIds.lua` r.502-504.

### 12a - Werkt het met één stat en zijn er nieuwe nil-fouten?
GEMETEN (code lezen): nee, zie punt 9 en 10.

### 12b - Kloppen de ids met de namen?
GEMETEN (DB2 SpellName, build 1.60.1.71346, 12 dec 2026): ja. 415140 = Mental Dexterity.
1311084 = Champion of the Light. 1223984 = Careful Aim.
GEMETEN (grep op `Modules/` en `tools/`): geen dubbele sleutel of dubbel id eerder in het bestand.

Breken de nieuwe sleutels andere lezers van `FOREVER_SPELL_IDS`?
- ForeverRanks r.43: lijsten met één id vallen weg ("minder dan twee echte ranks"). Onschadelijk.
- ForeverMacros r.144 (rankIndex): onschadelijk.
- ForeverTrainer r.122: gebruikt alleen vaste namen. Onschadelijk.
- `tools/class_check_dump.lua` r.68 en r.175: drie regels meer in de dump. Onschadelijk.
- ForeverBlock (IdsFor, KnownRaw): werkt met één id. Zie TWIJFEL 1.
- GEMETEN: **ForeverHowToPlay NotYetLine (r.1989-2050)** zoekt in de Engelse tekst naar ALLE sleutels van
  `FOREVER_SPELL_IDS`. De drie nieuwe namen staan in de teksten:
  r.885 (Hunter, Careful Aim), r.956 (Shaman Enhancement, Mental Dexterity) en r.1130 (Paladin Ret, Champion of the Light).
  Zie TWIJFEL 2.
- Niet gelezen tot het eind: ForeverHowToPlay r.2070-2170 en r.3097-3120 (LinkSpells, ID2EN, SpellsIn). AFGELEID: ook onschadelijk,
  want ze doen alleen een naam naar id opzoeken.

### 12c - Krijgt Enhancement alleen AP uit Intellect via Mental Dexterity?
GEMETEN (DB2 Spell/SpellEffect, 12 dec 2026): 415140 zegt "Increases your Attack Power by an amount equal to $m1% of your Intellect."
Effect 0: aura 598, basis 100. Effect 1: aura 4 (dummy), basis 20. MaxRanks 3. Hulp-spell 415144 geeft AP (aura 99)
en spell damage (aura 13, mask 126) uit Intellect.
NIET gemeten: de schaling per rank en wat aura 598 precies doet.
AFGELEID: dat het "alleen" via dit talent gaat. De data laten niet zien of er een andere bron is.
AFGELEID: een helm-rune (spell 415713, "Engrave Helm - Mental Dexterity" 416055) kan 415140 ook bekend maken.

---

## TWIJFEL (3)

**TWIJFEL 1 - Spellboek-plek voor een passief talent.**
GEMETEN: `KnownRaw` (ForeverBlock ~r.331) eist `KnownId(id) and InSpellBook(id)`. `InSpellBook` is
`C_SpellBook.FindSpellBookSlotForSpell` (r.193-194). Het talent staat niet in TALENT_GATED.
AFGELEID: heeft een passief talent in Forever een spellboek-plek? Zo niet, dan is `ForeverKnownSpell("Mental Dexterity")` altijd
false, schakelt `later` nooit om, en veranderen de drie nieuwe regels niets.
Voorstel: één controle in het spel op een Enhancement Shaman met het talent: print
`ns.ForeverKnownSpell("Mental Dexterity")`, `IsPlayerSpell(415140)`, `IsSpellKnown(415140)` en
`C_SpellBook.FindSpellBookSlotForSpell(415140)`. Is de slot nil maar IsPlayerSpell true, laat `later` dan alleen op KnownId-niveau controleren.

**TWIJFEL 2 - Grijze regel "Not learned yet" in ForeverHowToPlay.**
GEMETEN (code lezen): NotYetLine kent nu de drie talentnamen en gebruikt `KnownAny` (IsPlayerSpell / IsSpellKnown) en `FirstLevel`
(alleen trainerdata, dus een talent heeft geen level). Zonder het talent kan de regel nu "Not learned yet: Mental Dexterity"
(of Careful Aim, of Champion of the Light) tonen. LinkSpells maakt er ook spell-links van.
AFGELEID: of dat gewenst is. Het kan goed zijn (de speler ziet wat hij nog mist) of fout (een talent is geen les van de trainer).
Of IsPlayerSpell voor passieve talenten true geeft, is niet gemeten. Dan kan de regel ook bij een bekend talent blijven staan.
Voorstel: Rob kiest. Zo niet gewenst: houd de drie namen buiten NotYetLine.

**TWIJFEL 3 - Diagnose `/mh donow check` zwijgt over `later`.**
Zie punt 10. Voorstel: print `later.talent`, bekend ja/nee en reden.

---

## Goed

- Eén stat in `main` is veilig in QuestHint, DoNow en KnownRaw (GEMETEN, code lezen).
- De drie ids kloppen met de namen in DB2 (GEMETEN).
- Geen dubbele sleutel of dubbel id in `ForeverSpellIds.lua` (GEMETEN, grep).
- Ranks, Macros, Trainer en class_check_dump hebben geen last van de drie nieuwe regels (GEMETEN, code lezen).
- Punt 11 is alleen commentaar.
- Het effect van 415140 is gemeten (AP uit Intellect). Alleen de schaling per rank is open.
