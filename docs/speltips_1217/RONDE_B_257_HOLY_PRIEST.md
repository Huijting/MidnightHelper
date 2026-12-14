# Ronde B — speelkaart 257 Holy Priest (12.1.7, interface 120107)

Datum: 14 dec 2026. Onafhankelijke controle. Alleen gelezen, niets veranderd.

**Let op:** ik heb het bestand van ronde A NIET gelezen. Mijn vaste regel zegt: niets lezen onder `docs/`.
Wat ik over A weet, komt uit de opdracht van de bouwchat. Mijn HERO1-zin is dus mijn eigen voorstel.

Gelezen: `Modules/PlayCards.lua` regels 277-284, `Locales/enUS.lua` regels 2255-2270 (PLAYCARD_257_*),
`ns.GetPlayCardQuiz` (vanaf regel 585).

## Bronnen

| Bron | Datum | Hoe |
|---|---|---|
| DB2-tabellen (Spell, SpellName, SpellEffect, SpellPower, SpellAuraOptions, TraitNode, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitDefinition, TraitSubTree) | build 12.1.7.71423 | cache `%LOCALAPPDATA%\MidnightHelper\gamedata_cache`, direct gelezen |
| SpellCooldowns, SpellCategories | build 12.1.7.71138 | idem |
| Method.gg Holy Priest (talents + playstyle) | laatst bijgewerkt 10 dec 2026, patch 12.1.7 | WebFetch |
| Icy Veins Holy Priest rotation | "Last Updated Nov 30, 2026", changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | Exa fetch (WebFetch gaf 403) |
| Wowhead | — | NIET gelezen (CAPTCHA-risico, budget) |

## Per sleutel

### S1 — Prayer of Mending altijd als hij klaar is — OK
- Method 10 dec: "use Prayer of Mending on cooldown". GEMETEN.
- Icy Veins 30 nov: "Prayer of Mending on cooldown". GEMETEN.

### S2 — Serenity, en daarna Benediction — OK
- Serenity vóór Flash Heal: Method 10 dec en Icy Veins 30 nov. GEMETEN.
- Benediction hoogste rang 1262760: effect 1 = 100, dus na Serenity wordt de volgende Flash Heal altijd Benediction. GEMETEN (DB2).
- Benediction-aura 1262766: CumulativeAura = 2, dus "je kunt er 2 hebben". GEMETEN (DB2).
- Icy Veins 30 nov: "After casting Holy Word: Serenity, your next Flash Heal is upgraded to Benediction." GEMETEN.
- "At level 90": NIET GEMETEN door mij. Niet aangeraakt.

### S3 — Flash Heal, best als hij oplicht — OK
- Surge of Light 109186 maakt de volgende Flash Heal direct en goedkoper. GEMETEN (DB2-tekst).
- Surge of Light (knoop 82716) is géén keuzeknoop. GEMETEN (DB2).

### S4 — Chastise, Holy Fire, Smite — OK
- Method 10 dec: volgorde Chastise > Holy Fire > Smite. GEMETEN.

### AOE — OK
- Prayer of Healing 596 en Sanctify 34861 zijn talenten (TraitDefinition 108772 en 108771). GEMETEN (DB2).
- Icy Veins 30 nov: Sanctify bij een groep gewonden, Divine Hymn en Apotheosis als grote knoppen. GEMETEN.

### MISTAKE — Flash Heal terwijl Serenity klaar is — OK
- Serenity heelt meer: coëfficiënt 21.449 tegen Flash Heal 6.82. GEMETEN (SpellEffect).
- Flash Heal kost meer Mana voor Holy: 2.61% tegen 2.375%. GEMETEN (SpellPower, RequiredAura 137031).
- Icy Veins 30 nov noemt precies deze fout: "casting Flash Heal instead of Holy Word: Serenity". GEMETEN.

### HERO2 — Oracle: Prayer of Mending krijgt een tweede lading — OK
- Guiding Light 1248423: "Prayer of Mending gains an additional charge". Knoop 94683, Oracle (subtree 20), geen keuzeknoop. GEMETEN (DB2).
- Method 10 dec: "Never let this sit on 2 charges." GEMETEN.

### HERO1 — Archon — FOUT, moet anders
Wat er nu staat: "Surge of Light lit up? Spend it on Prayer of Healing, not on Flash Heal."

- Surge of Light-tekst: "...next Flash Heal$?a1247178[ or Prayer of Healing][]...". Dus Prayer of Healing kan de
  proc alleen gebruiken mét Spiritwell 1247178. GEMETEN (DB2).
- Spiritwell zit in keuzeknoop 109775 (Type 2, Archon). De andere keuze is Realized Potential 1272326. GEMETEN (DB2).
- Method 10 dec: "Spiritwell is the default choice for Raid; in M+ you should take Realized Potential." GEMETEN.
- Gevolg: een M+-speler met Realized Potential kan Prayer of Healing de proc niet eens laten gebruiken.
  De zin klopt dus alleen voor wie Spiritwell koos. AFGELEID uit de drie punten hierboven.
- Halo "ongeveer eens per minuut": cooldown 60 s (SpellCooldowns 12.1.7.71138). GEMETEN.
- Halo "net vóór Apotheosis of Divine Hymn": Icy Veins 30 nov zegt dit letterlijk voor Archon, en ook "do not hold
  Halo for longer than 30-seconds". GEMETEN. Method 10 dec zegt alleen "on cooldown, unless a large damage event is
  incoming". Geen echte tegenspraak; ik laat dit deel staan en maak het iets zachter ("best").

**Voorstel (eigen tekst):**
`Archon: {SPELL:120517} about once a minute, best just before {SPELL:200183} or {SPELL:64843}. Took {SPELL:1247178}? Then spend {SPELL:109186} on {SPELL:596}, not on {SPELL:2061}.`

Waarom zo: één woord erbij voor de timing, en de proc-regel geldt nu alleen voor wie Spiritwell koos.
Wie Spiritwell niet koos, volgt gewoon S3 (Flash Heal als hij oplicht). Even lang als de oude zin. AFGELEID.

## Quiz

- Zonder quizAnswer kiest `ns.GetPlayCardQuiz` de LAATSTE {SPELL:id} van de stap. In S3 is dat 109186 (Surge of Light,
  een passief talent). GEMETEN (code + enUS regel 2259).
- Met skipUnknown vervalt die vraag voor wie het talent niet heeft. AFGELEID uit de code.
- 2061 staat precies 1 keer in S3, en "Flash Heal" staat er niet als los woord. GEMETEN (enUS regel 2259).
- 2061 is een basis-spell, dus de vraag blijft ook bij skipUnknown bestaan. AFGELEID.
- Conclusie: `[3] = 2061` is goed.

`quizAnswer = { [2] = 2050, [3] = 2061, AOE = 64843 },`

## Bronregel

`Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026`
- Icy Veins 30 Nov: GEMETEN. Method 10 Dec: GEMETEN. Wowhead 13 Oct: NIET GEMETEN door mij (niet geopend).
