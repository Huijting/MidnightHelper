# Ronde B: speelkaart 267 Destruction Warlock (patch 12.1.7)

Gemaakt op 14 dec 2026 door ronde B (Opus). Ik heb alles zelf opnieuw gemeten.
Niets van ronde A is overgenomen zonder eigen meting.

- GEMETEN = zelf gezien, in een bron met naam en datum.
- AFGELEID = beredeneerd uit wat ik zag.
- NIET GEMETEN = kon ik niet zien.

## Bronnen die ik gebruikt heb

| Bron | Datum en patch | Hoe gelezen |
|---|---|---|
| DB2 (wago.tools-cache), build 12.1.7.71423 | 12.1.7 | `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\` (SpellName, SpellEffect, SpellPower, SpellActivationOverlay, TraitDefinition) |
| Method, Playstyle and Rotation | live: "10th Dec, 2026", Patch 12.1.7 | eigen fetch, 14 dec 2026 |
| Method, Playstyle and Rotation (oude kopie) | "5th Dec, 2026", Patch 12.1.7 | Exa-zoekindex, 14 dec 2026 |
| Method, Talents | "5th Dec, 2026", Patch 12.1.7 | Exa-zoekindex, 14 dec 2026 |
| Icy Veins, Spec/Builds/Talents | 30 nov 2026, 12.1.7 | Exa-zoekindex, 14 dec 2026 |
| Icy Veins, Mythic+ Tips | 30 nov 2026, 12.1.7 | Exa-zoekindex, 14 dec 2026 |
| Icy Veins, Easy Mode | 30 nov 2026, 12.1.7 | Exa-zoekindex, 14 dec 2026 |
| Icy Veins, Rotation/Cooldowns | 12 okt 2026, nog 12.1.5 | Exa-fetch, 14 dec 2026 |
| Wowhead, Rotation Guide (Loozy) | 13 okt 2026 | Exa-fetch, 14 dec 2026 |
| Code: `Modules/PlayCards.lua` (regels 366-372, 600-614, 729-759) en `Locales/enUS.lua` (2398-2414) | stand 14 dec 2026 | Read/Grep |

Er is GEEN nieuwere Icy Veins-rotatiepagina dan 12 okt (die zegt nog 12.1.5). Wel zijn drie andere
Icy Veins-pagina's op 30 nov bijgewerkt naar 12.1.7. Wowhead blijft 13 okt. GEMETEN.

---

## Punt 1: 13 van 17 OK, id's en getallen

**EENS.** GEMETEN in DB2 12.1.7.71423.

- Alle {SPELL}-id's op de kaart bestaan en hebben de goede naam.
- 1245633 = Fiendish Cruelty (de talent). 456943 heeft dezelfde naam, maar is de oude. A heeft gelijk.
- Kosten (SpellPower, PowerType 7 = Soul Shards, x10): Chaos Bolt 20 = 2 shards, Rain of Fire 30 = 3,
  Shadowburn 10 = 1. Icy Veins (12 okt) noemt dezelfde getallen en "maximum of 5 Soul Shards/50 Fragments".
- Shadowburn: "Only usable on enemies that have less than $s4% health"; $s4 = 20 (SpellEffect 1162782).

## Punt 2: AOE-drempel voor Rain of Fire

**ONEENS met de huidige kaarttekst** ("3 or more ... 4 or more as Hellcaller"). Die is van voor 12.1.7.

Wat de bronnen zeggen (alles GEMETEN):

| Bron | Hellcaller | Diabolist |
|---|---|---|
| Method rotatie, 10 dec (12.1.7) | Rain of Fire als voorkeur-spender als je anders overcapt (geen getal) | "should not consider casting Rain Of Fire until 8+ targets" |
| Method talents, 5 dec (12.1.7) | "prioritize using Rain Of Fire as your spender when 5+ targets" | "can use Rain Of Fire when there's 5+ targets" |
| Icy Veins Easy Mode, 30 nov (12.1.7) | "main Soul Shard-consuming spell with at least 5 targets stacked together" (voor beide) | idem |
| Icy Veins rotatie, 12 okt (12.1.5) | 4+ en 3+ in de lijst | idem |
| Wowhead, 13 okt | 4+ (bij Malevolence-uitleg); algemeen 3+ zonder Havoc, 5+ met Havoc | - |

Waarom het getal omhoog ging: Method talents (5 dec) zegt dat in 12.1 "Rain Of Fire no longer increases
the stack count of Wither". GEMETEN. Dat Hellcaller daardoor minder Rain of Fire wil, is AFGELEID.

**Mijn keuze: 5 of meer.** Drie 12.1.7-bronnen zeggen 5 (Method talents x2, Icy Veins Easy Mode).
Alleen de Method-rotatie zegt 8+ voor Diabolist. Method spreekt zichzelf daar tegen (zelfde auteur, zelfde week).
Daarom zet ik geen apart Diabolist-getal op de kaart. HERO2 zegt al "cast Chaos Bolt, even on packs".
Dat dekt het Diabolist-advies (meer Chaos Bolt) zonder getal. AFGELEID.

Voorstel AOE (enUS):

> 2 enemies: {SPELL:80240} on the second one (if you have it), so your spells hit both. 5 or more close together: {SPELL:5740} instead of {SPELL:116858}.

Havoc bij een tweede doel: Method (10 dec) en Icy Veins (12 okt) zeggen dat allebei. GEMETEN.

## Punt 3: licht Shadowburn op?

**ONEENS met A's conclusie** ("geen SpellActivationOverlay-rij"). Er IS een rij. GEMETEN.

- SpellActivationOverlay rij 4888: `4888,128,0,0,0,1245664,0,0,0,0,0,1,0,0`.
  Kolommen (kop van het bestand): ID, IconHighlightSpellClassMask_0 = 128, SpellID = 1245664, geen schermplaatje.
  Dus: de buff 1245664 (Fiendish Cruelty) laat een KNOP oplichten via class mask 128. GEMETEN.
- Het bestand heeft 954 datarijen (plus de kopregel); de positieve controle klopt. A zocht op spell-ID 17877; dat staat er nooit in,
  want deze tabel werkt met class masks. Een lege zoektocht bewees dus niets.
- Buff 1245664 heeft twee effecten met mask 128: kosten -100% (aura 108) en "negeer de levens-eis" (aura 262).
  Dat past precies bij de tooltip: Shadowburn wordt gratis en bruikbaar op elk doel. GEMETEN.
- Dat mask 128 = Shadowburn is AFGELEID (SpellClassOptions zat niet in de cache; wago.tools gaf 403).
- Onder 20% leven licht de knop NIET op voor zover ik zie. Hij wordt dan alleen bruikbaar. NIET GEMETEN in-game.

"{SPELL:17877} when it lights up" mag dus blijven.

Gemist door A: in execute (onder 20%) is Shadowburn de betere spender. Method rotatie (10 dec): "Cast Shadowburn
with Fiendish Cruelty or to avoid overcapping Soul Shards in execute". Method talents (5 dec): "used above Chaos Bolt
in execute range or when it's available through Fiendish Cruelty". GEMETEN.

Voorstel S4 (enUS):

> Close to 5 Soul Shards: {SPELL:116858}. {SPELL:17877} when it lights up, and when the enemy is below 20% health.

{SPELL:116858} staat er maar één keer in. De quiz-override [4] = 116858 blijft werken.

## Punt 4: labels HERO1/HERO2 en Ruination

**Half EENS met A.** De richting van A klopt; "big" bij packs is te sterk.

Wat de 12.1.7-bronnen zeggen (GEMETEN):

- Method talents (5 dec): "Hellcaller is the preferred Hero Talent choice in most raid scenarios. Diabolist is
  equal in ST ... For M+ both hero talents are viable." En: "When cleave is introduced into the mix, Diabolist starts
  to pull ahead of Hellcaller and is performing better in AoE scenarios."
- Icy Veins talents (30 nov): Hellcaller beter op single target, 2 doelen en verspreide doelen. Diabolist beter
  "in any situation where stacked-cleave or AoE is involved", "at any key level, particularly lower ones".
- Icy Veins M+ tips (30 nov): "In high keys Hellcaller shines" bij grote pulls en lange gevechten.

Dus: "best in raids" voor Hellcaller klopt (Method). "best in dungeons" voor Diabolist klopt maar half
(Method: beide goed; Icy Veins M+: Hellcaller in hoge keys). "best on big packs" botst met Icy Veins M+
(Hellcaller bij grote pulls). "best on one target" / "best on packs" past bij alle drie. AFGELEID.

Ruination:

- 434635 = "Ruination" in SpellName. GEMETEN. Er zijn nog 8 andere spells met die naam.
- Buff 433885 (ook "Ruination") heeft een override-effect (aura 332, SpellEffect 1123497) met basis 434635.
  Die vervangt een knop via class mask. GEMETEN. Dat die knop Chaos Bolt is: AFGELEID (Method en Wowhead zeggen
  "your next Chaos Bolt becomes Ruination").
- 434635 is de spell die je drukt (een raket naar het doel). AFGELEID uit SpellEffect 1124755.
- SpellActivationOverlay rij 4505: SpellID 433885, TriggerSpell 434635. Er is dus ook een gloed. GEMETEN dat
  de rij bestaat; wat hij precies laat oplichten is AFGELEID.
- Method talents (5 dec): Pit Lord maakt je volgende Chaos Bolt "Ruination, which is free to cast and deals massive
  AoE damage". Wowhead (13 okt): op het doel waar het de meeste vijanden raakt. GEMETEN.
- De HERO-regels zitten NIET in de quiz. De quiz neemt alleen S1-S5 en AOE (PlayCards.lua regels 611-614).
  Een extra {SPELL} in HERO2 kan de quiz dus niet breken. GEMETEN.

Gemist door A: Method (5 dec) en Wowhead (13 okt) zeggen allebei: zet eerst Wither op de doelen, dan pas
Malevolence. GEMETEN.

Voorstel HERO1 (enUS):

> Hellcaller (best on one target): {SPELL:348} becomes {SPELL:445468}. {SPELL:442726} on cooldown, after {SPELL:445468} is on your targets; spend Soul Shards while it lasts.

Voorstel HERO2 (enUS):

> Diabolist (best on packs): when a demon is ready, cast {SPELL:116858}, also on packs: it calls the demon. After a Pit Lord, {SPELL:116858} turns into {SPELL:434635}: press it on the biggest group.

## Punt 5: quizAnswer `{ [4] = 116858, AOE = 5740 }`

**EENS, moet blijven.** GEMETEN in de code en de tekst.

- Zonder override pakt de quiz de LAATSTE {SPELL} van een stap.
- S4: de laatste is 17877 (nu en in mijn voorstel). Dus [4] = 116858 is nodig.
- AOE: de laatste is 116858 (nu en in mijn voorstel). Dus AOE = 5740 is nodig.
- In mijn voorstellen staan 116858 (S4) en 5740 (AOE) maar één keer. De dubbel-regel speelt dus niet.

## Punt 6: krijgt een Hellcaller de S2-vraag (Immolate 348)?

**Waarschijnlijk wel. AFGELEID, NIET GEMETEN in de client.**

- De Wither-talent 445465 heeft effect SpellEffect 1142346: aura 332 (knop-override), basis 445468, misc 348.
  Dus Wither VERVANGT de Immolate-knop; Immolate wordt niet afgeleerd. GEMETEN in DB2.
- TraitDefinition 122449: SpellID 445465, VisibleSpellID 445468, OverridesSpellID 0. GEMETEN.
- `KnowsOne` kijkt naar IsPlayerSpell, IsSpellKnownOrOverridesKnown en C_SpellBook.IsSpellKnown, en valt bij een
  fout terug op "true" (PlayCards.lua 729-759). GEMETEN in de code.
- Daarom geeft 348 voor een Hellcaller vrijwel zeker "bekend", en blijft de vraag. AFGELEID.
- Er is geen 348/445468-paar in CHOICE_TWINS. GEMETEN. Dat is ook niet nodig zolang 348 "bekend" blijft.
- Klein risico: de vraag toont mogelijk het Immolate-icoon, terwijl de knop Wither heet. HERO1 legt dat uit.
  NIET GEMETEN. Gaat het toch mis, dan vervalt alleen de vraag; er komt geen fout antwoord.
- Advies: één keer in-game testen met een Hellcaller. Geen codewijziging nodig op basis van wat ik zag.

## Punt 7: Method-datum

**De juiste datum is 10 dec 2026 (Patch 12.1.7).** GEMETEN: eigen fetch van
method.gg/guides/destruction-warlock/playstyle-and-rotation op 14 dec 2026.

- "5 dec" komt uit een oudere kopie. De Exa-zoekindex toont vandaag nog "5th Dec, 2026". GEMETEN.
- De rotatieregels zijn in beide kopieën gelijk (Diabolist 8+, Hellcaller Rain of Fire tegen overcappen). GEMETEN.
- De Method talents-pagina toont in de index "5th Dec, 2026". Live niet nagekeken. NIET GEMETEN.

---

## Wat A nog miste

1. De bronregel in PlayCards.lua regel 368 is oud: "Icy Veins 31 Aug · Method 15 Aug · Wowhead 12 Aug 2026".
   Voorstel: `"Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026"`. GEMETEN (de datums hierboven).
2. S4: Shadowburn ook in execute (onder 20%). Zie punt 3.
3. HERO1: Wither eerst op de doelen, dan Malevolence. Zie punt 4.
4. Er is een overlay-rij voor Ruination (4505). Zie punt 4.
5. De 12.1-wijziging van Blackened Soul (Rain of Fire geeft geen Wither-stacks meer) verklaart de hogere drempel.

De rest van de kaart klopt met de bronnen (GEMETEN):

- S1 Infernal: Icy Veins (12 okt) "generally best used on cooldown".
- S2 "about 5 seconds": Icy Veins (12 okt) pandemic 5,4 s (6,3 s met Scalding Flames).
- S3 Soul Fire onder 4 shards: Icy Veins (12 okt) en Wowhead (13 okt). Conflagrate niet op 2 charges: Method (10 dec).
- MISTAKE "5 Soul Shards": Icy Veins (12 okt) max 5.

## Alle enUS-voorstellen bij elkaar

- S4: `Close to 5 Soul Shards: {SPELL:116858}. {SPELL:17877} when it lights up, and when the enemy is below 20% health.`
- AOE: `2 enemies: {SPELL:80240} on the second one (if you have it), so your spells hit both. 5 or more close together: {SPELL:5740} instead of {SPELL:116858}.`
- HERO1: `Hellcaller (best on one target): {SPELL:348} becomes {SPELL:445468}. {SPELL:442726} on cooldown, after {SPELL:445468} is on your targets; spend Soul Shards while it lasts.`
- HERO2: `Diabolist (best on packs): when a demon is ready, cast {SPELL:116858}, also on packs: it calls the demon. After a Pit Lord, {SPELL:116858} turns into {SPELL:434635}: press it on the biggest group.`
- quizAnswer: blijft `{ [4] = 116858, AOE = 5740 }`.
- source: `"Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026"`.

Open punt: Method zegt voor Diabolist zowel 5+ (talents) als 8+ (rotatie). Ik koos 5 zonder apart Diabolist-getal.
Wie het strenger wil: voeg "(as Diabolist: 8 or more)" toe aan AOE. Dat is de nieuwste Method-regel (10 dec).
