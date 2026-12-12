# Releasepoort Shaman, ronde B (onafhankelijk), deel 2: de code (12 dec 2026)

Gecontroleerd: deel 2 (punten 9-11) van `RELEASEPOORT_SHAMAN_ZINNEN_2026-12-12.md`, plus de aanvulling van de bouwchat
(drie regels onderaan `Modules/ForeverSpellIds.lua`). Ik heb de code gelezen zoals hij nu staat. Ik heb niets veranderd.
Spel-data via de voordeur (`gamedata`, Forever-build 1.60.1.71346, 12 dec 2026).

**Telling: FOUT 0, TWIJFEL 3**

## TWIJFEL 1: ziet de addon een passief talent wel? Zo niet, dan doet `later` nooit iets

- **Waar:** `Modules/ForeverBlock.lua` r.191-200 (`InSpellBook`) en r.331-353 (`KnownRaw` = `ns.ForeverKnownSpell`).
  Gebruikt door `ForeverDoNow.lua` StatSentence (r.313 e.v.) en `ForeverQuestHint.lua` MainFor (r.295-327).
- **Wat:** `later` gaat pas aan als `ns.ForeverKnownSpell("Mental Dexterity")` een id geeft. Beide wegen in `KnownRaw`
  eisen dat het spellboek de spell heeft:
  - stap 1 (op naam): `C_Spell.GetSpellInfo(name)` en dan `InSpellBook(id)`;
  - stap 2 (op id): `KnownId(id) and InSpellBook(id)`.
  `InSpellBook` geeft `false` als `C_SpellBook.FindSpellBookSlotForSpell(id)` zonder fout `nil` teruggeeft.
  Staat een passief talent (Mental Dexterity, Champion of the Light, Careful Aim) niet in het Forever-spellboek, dan
  blijft `later` altijd uit. Dat geldt dan in elke taal, ook in het Engels, en ook voor Ret Paladin en Hunter.
  Gevolg: Enhancement ziet altijd alleen "Strength", ook op level 60. Dat is geen crash, maar wel een stille fout.
- **Waarom:** de code is GEMETEN (zelf gelezen). Of `FindSpellBookSlotForSpell` een gekocht passief talent vindt, kan
  ik niet meten zonder client: AFGELEID, open.
- **Voorstel:**
  1. Eerst meten. Een Shaman met Mental Dexterity gekocht, in-game:
     `/dump C_SpellBook.FindSpellBookSlotForSpell(415140)`, `/dump C_SpellBook.IsSpellKnown(415140)`,
     `/dump IsPlayerSpell(415140)`. Geeft de eerste `nil` en een van de andere `true`, dan is dit een echte FOUT.
  2. Sterkere vorm (alleen als de meting dat nodig maakt): lees voor `later` de talent-node, zoals de addon al doet.
     `ForeverTalentNext.lua` r.534-603 (`Config(tree)` + `Ranks(cfg, node)`, `C_Traits.GetNodeInfo` →
     `ranksPurchased`) en `ForeverBlock.lua` r.277-313 (`TalentBought`) doen dit al. De nodes staan in
     `ForeverTalentNext.lua`: 104755 (Mental Dexterity, r.117), 110882 (Champion of the Light, r.73), 105008 (Careful Aim,
     r.324). De tree-id per class staat daar ook; die heb ik niet per class nagelopen.

## TWIJFEL 2: de diagnose laat `later` niet zien

- **Waar:** `Modules/ForeverDoNow.lua` r.1793-1807 (de `stats:`-regel van de diagnose).
- **Wat:** de regel print `def.main` en `def.equal`. Hij print niet of er een `later` is, en ook niet of het talent
  herkend is. Het commentaar daar zegt dat dit "the order used by this line, the tooltip and the hint" is. Na deze
  wijziging klopt dat niet meer zodra het talent bekend is. Juist TWIJFEL 1 (het talent wordt nooit gezien) valt zo niet
  op.
- **Waarom:** GEMETEN in de code. CLAUDE.md: "Bouw je iets dat kan zwijgen, bouw dan een manier om te zien dát het
  zweeg."
- **Voorstel:** één extra stuk in die regel, bijvoorbeeld `later: Mental Dexterity -> known 415140` of
  `-> not known`, en de volgorde die echt gebruikt wordt (dezelfde keuze als StatSentence en MainFor maken). Dan kan Rob
  TWIJFEL 1 in één keer meten met de bestaande diagnose.

## TWIJFEL 3: `later` gaat aan bij de eerste talentpunt, ook als het talent meer rangen heeft

- **Waar:** `ForeverDoNow.lua` StatSentence en `ForeverQuestHint.lua` MainFor (allebei: "talent bekend" = aan).
- **Wat:** Mental Dexterity heeft 3 rangen en Champion of the Light 5 (`ForeverTalentNext.lua` r.117 en r.73, laatste
  getal). Eén punt is genoeg om `later` aan te zetten. Voor Ret staat er dan meteen "Strength and Intellect count the
  same", ook als rang 1 maar een deel van Intellect omzet.
- **Waarom:** de rangen in de code: GEMETEN. De Forever-tooltip van 415140 noemt 100% (zie onder); wat rang 1 en 2 geven,
  heb ik niet gemeten. Of rang 1 van Champion of the Light al "evenveel" rechtvaardigt: niet gemeten, AFGELEID.
  Let op: dit gedrag is niet nieuw. De quest-hint (MainFor) deed dit al; StatSentence volgt hem nu alleen.
- **Voorstel:** klein. Voor Shaman maakt het weinig uit (Strength blijft eerst). Voor Ret: meet wat rang 1 van 1311084
  doet. Is dat een deel van Intellect, overweeg dan `ranksPurchased == maxRanks` (via de node-check van TWIJFEL 1) voor
  `equal`, of laat het zo en noem het in de test.

## Aanvulling bouwchat: de drie regels in `ForeverSpellIds.lua`

- **Klopt de analyse?** Ja (GEMETEN in de code). Op een niet-Engelse client faalt stap 1 (op naam). Stap 2 gebruikt
  `IdsFor`, en dat leest alleen `ns.FOREVER_SPELL_IDS` en de trainer-lijsten (`ForeverBlock.lua` r.213-243). Een grep op
  415140, 1311084 en 1223984 in `Modules/` vindt ze alleen in `ForeverSpellIds.lua` r.502-504, `ForeverTalentNext.lua`
  en commentaar (`ForeverMainStats.lua`, `ForeverWeapons.lua`). Positieve controle: dezelfde grep vond de drie nieuwe
  regels zelf. Ze staan dus niet in de trainerdata. Zonder de drie regels vond stap 2 de talenten op een de/fr/es/ru-
  client nooit.
- **Kloppen de ids?** Ja. Ze zijn gelijk aan `ForeverTalentNext.lua` r.73, r.117 en r.324 (GEMETEN). 415140 heet in de
  Forever-tooltip "Mental Dexterity" (GEMETEN, gamedata, 12 dec 2026). De andere twee heb ik niet apart gemeten.
- **Breekt het iets bij andere lezers?** Niet gevonden. Per lezer (GEMETEN in de code):
  - Lezers die op één bekende naam zoeken (Buffs, ClickCast, PartyPanel, ReadyBoard, SmartBuff, Trainer, de losse
    lookups in HowToPlay): vragen deze drie namen nooit op.
  - `ForeverRanks.lua` Info (r.43-55): neemt alleen namen met 2 of meer ids. Deze drie hebben er één.
  - `ForeverHowToPlay.lua` LinkNames: de talentnamen worden een spell-link met tooltip. Onschuldig.
  - NotYetLine en SpellsIn: alleen voor "Simple order"- en "Beginner mistakes"-blokken. De drie namen staan alleen in
    "Per 10 levels"-blokken (r.885 onder kop r.884, r.956 onder kop r.955, r.1130 onder kop r.1127). Ze staan in geen
    enkele "Simple order".
  - Offline test `tools/class_check.py` C10: leest alleen de "Simple order"-blokken. Daar staan de namen niet, dus C10
    verandert niet. (Ik heb class_check niet gedraaid; dat is aan de bouwchat.)
  - Let op voor de toekomst: komt een van deze namen ooit in een "Simple order", dan ziet C10 hem als spellnaam zonder
    trainer-level. AFGELEID.
- **Ziet `InSpellBook` een passief talent?** Niet te zeggen zonder client. Zie TWIJFEL 1. De drie regels lossen het
  taalprobleem op, maar alleen als het spellboek het talent heeft.

## De spelregel: Intellect voor Enhancement vóór Mental Dexterity

- **GEMETEN:** spell 415140 "Mental Dexterity", Forever-tooltip: "Increases your Attack Power by an amount equal to 100%
  of your Intellect." (nether.wowhead.com/forever, 12 dec 2026). DB2 `SpellEffect` (Forever 1.60.1.71346): effect 0
  aura 598, MiscValue 3, basis 100; effect 1 aura 4, basis 20.
- **AFGELEID:** MiscValue 3 is Intellect (de gewone stat-volgorde Strength 0, Agility 1, Stamina 2, Intellect 3). Wat
  aura 598 precies is, en wat effect 1 doet, heb ik niet nagezocht.
- **NIET GEMETEN:** dat Intellect zonder dit talent geen attack power geeft. Dat is een serverformule; DB2 laat dat niet
  zien. Ik heb ook de 8 bronnen uit de derde check niet gelezen (buiten mijn opdracht). Kanttekening, AFGELEID: Intellect
  geeft wel mana, en misschien kritieke kans op spells (shocks). "Telt niet als damage-stat" is dus voor melee-schade
  waarschijnlijk juist, maar niet helemaal nul.

## Goed

- `ForeverMainStats.lua` r.53 (class-rij) en r.135 (BY_TREE.SHAMAN[2]): `main = { "STRENGTH" }` plus
  `later = { talent = "Mental Dexterity", main = { "STRENGTH", "INTELLECT" } }`. Precies zoals punt 9 zegt (GEMETEN).
- StatSentence (`ForeverDoNow.lua` r.313 e.v.): de logica klopt (GEMETEN in de code).
  - `equal` komt uit `later.main.equal` als het talent bekend is, anders uit `def.equal`. Geen rij met `later` heeft
    ook `equal` bovenaan, `armor` of `spell`, dus de Bear- en Paladin-tank-takken worden niet geraakt.
  - Geen nil-fout: `ns.ForeverKnownSpell` wordt eerst getest; `later.main` ook.
  - Zinnen: Shaman vóór het talent "Strength", erna "Strength, then Intellect". Ret vanaf het talent "Strength and
    Intellect count the same". Hunter met Careful Aim "Agility, then Intellect".
- Andere lezers van een `main` met één stat (GEMETEN in de code):
  - Quest-hint en tooltip lopen via MainFor (`ForeverQuestHint.lua` r.295-327). Score (r.338-358) en MainOnly
    (r.361-368) gebruiken `main[i]` met een lus. Ze gaan er niet van uit dat `main[2]` bestaat.
  - Vóór het talent weegt Intellect 0 voor Enhancement (niet in `main`, niet in `minor`). Erna 0,5.
- Paladin en Hunter: dezelfde `later`-vorm als Shaman (r.32, r.38, r.119). Die werken dus net zo, met dezelfde
  TWIJFEL 1 en 3.
- Punt 11 (`ForeverTalentNext.lua` r.43-49): alleen commentaar, "Stormstrike 17364: SETTLED 12 Dec 2026". Geen code
  veranderd (GEMETEN).
