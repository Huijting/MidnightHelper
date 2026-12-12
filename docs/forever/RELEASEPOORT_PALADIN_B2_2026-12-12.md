# Releasepoort Paladin, ronde B, deel 2 (punten 7-17), 12 dec 2026

Alleen gelezen en gemeten. Er is niets aan de code veranderd.
Spel: WoW Forever, build 1.60.1.71346.
Bronnen, allebei gemeten op 12-12-2026:
- Tooltips van Wowhead Forever (nether.wowhead.com/forever/tooltip).
- DB2-tabellen van wago, game forever.

Gelezen code: `Modules/ForeverBlock_Paladin.lua`, `Modules/ForeverMacros.lua`, `Modules/ForeverHowToPlay.lua` en
`Locales/enUS.lua`. Ik heb geen andere A- of B-rapporten gelezen.

Talentlevel = TraitCond SpentAmountRequired + 10.

## Telling: FOUT 0, TWIJFEL 4

- TWIJFEL: punt 7, 8, 10 en 11.
- KLOPT: punt 9, 12, 13, 14, 15, 16 en 17. Bij een paar staat een kleine noot.

---

## 7. X (Templar's Bulwark), why-tekst: TWIJFEL

Tekst: "second defensive: absorbs damage for 8 seconds; not within a minute of Z or Blessing of Protection (Forbearance)".

GEMETEN:
- Templar's Bulwark 1311015 absorbeert schade (100% van je max health) en duurt 8 sec.
- Hij legt Forbearance voor 1 minuut. Met Forbearance op je kun je hem niet gebruiken.
- Cooldown: 5 minuten (RecoveryTime 300000).
- Het is een talent: TraitCond 43385 = 10, dus vanaf level 20.
- Divine Shield 642, Divine Protection 498 en Blessing of Protection 1022 leggen alle drie Forbearance voor 1 minuut.

Waarom TWIJFEL:
- Blessing of Protection legt Forbearance op het DOEL. Dat staat zo in de tooltip ("A targeted party member ...
  Applies Forbearance").
- Zet je BoP op een vriend, dan krijgt die vriend Forbearance, niet jij. Je Bulwark blijft dus gewoon bruikbaar
  (AFGELEID uit de tooltip).
- Een beginner leest "not within a minute of Blessing of Protection" als "elke BoP blokkeert mijn Bulwark". Dat klopt
  niet.

Voorstel: "... not within a minute of Z or Blessing of Protection on yourself (Forbearance)".

## 8. CTRL-R (Redemption / Divine Intervention), why-tekst: TWIJFEL

Tekst: "Redemption brings a friend back; in a fight Divine Intervention: YOU die, and one party member is safe for 3
minutes (1-hour cooldown)".

GEMETEN, macro (blok r. 110): `pair = { cond = "[combat]", first = "Divine Intervention", second = "Redemption" }`.
- In een gevecht: Divine Intervention.
- Buiten een gevecht: Redemption.

GEMETEN, Redemption 7328:
- "Cannot be cast when in combat".
- Level 12, 10 sec cast.
- De splitsing op [combat] is dus terecht.

GEMETEN, Divine Intervention 19752:
- "sacrifices himself" en "targeted party member".
- Het doel is "immune to all harmful attacks but cannot take any action for 3 min".
- Cooldown 1 uur (RecoveryTime 3600000), level 30, bereik 40 yd.
- Kost een reagent: Symbol of Divinity.

Wat klopt:
- "YOU die" is AFGELEID uit "sacrifices himself". Dat is een terechte en duidelijke waarschuwing.
- 3 minuten, 1 uur cooldown en "in a fight" kloppen.

Waarom TWIJFEL (belooft te veel en laat iets weg):
- "is safe" zegt niet dat die vriend 3 minuten NIETS kan doen. Hij kan niet aanvallen, niet healen en niet bewegen.
  Een beginner denkt dat de vriend het gevecht kan afmaken.
- De reagent staat er niet bij. Zonder Symbol of Divinity in je tas werkt de toets in een gevecht niet.

Risico voor een beginner (AFGELEID):
- CTRL-R in een gevecht, met een levende groepsgenoot onder je muis of als doel, en je offert jezelf.
- Iemand die alleen Redemption verwacht, schrikt daarvan. De tekst waarschuwt wel met "YOU die". Dat is goed.

## 9. Toets 4 (Hammer of Wrath / Exorcism), why-tekst: KLOPT

Tekst: "execute: Hammer of Wrath (44), only on an enemy at 20% health or less; before 44 Exorcism here (Undead and Demons
only)".

GEMETEN:
- Hammer of Wrath 24275: vanaf level 44, alleen op een vijand met 20% health of minder.
- Exorcism 879: vanaf level 20, alleen op Undead of Demon.
- Blok r. 80: `base = { "Hammer of Wrath", "Exorcism" }`.

Kleine noot (AFGELEID): onder level 20 doet toets 4 niets. "before 44" zegt niet dat Exorcism pas op 20 komt. Dat is
geen fout, alleen een gat.

## 10. LIGHTSVIGIL (Light's Vigil + Shift = Holy Shock): TWIJFEL

Tekst (enUS r. 6024): "Light's Vigil on mouseover, else target, else you; Shift = Holy Shock (no cooldown on a Vigil
target, heals party)."

GEMETEN, macro (ForeverMacros r. 732):
`[mod:shift,@mouseover,exists,nodead][mod:shift,exists,nodead][mod:shift,@player] {1311606}; [@mouseover,help,nodead][help,nodead][@player] {1310911}`.
Shift zonder doel en zonder mouseover = Holy Shock op jezelf. Dat werkt zoals de taak zegt.

GEMETEN, Light's Vigil 1310911:
- Talent: TraitCond 43327 = 30, dus vanaf level 40.
- Duurt 30 sec, 1.5 sec cast, 6 sec cooldown.
- Tooltip: "The caster's next Holy Shock on the target incurs no cooldown and heals the target and their party."
- Eén Vigil per Paladin per groep.

GEMETEN, helper-spells van Light's Vigil:
- 1310909: "The caster's next Holy Shock on this target will activate Light's Vigil".
- 1310912: "Activated by Holy Shock. Heals the target and their party ... within 40 yds of the target."
- De rank voor level 50 (1311590) heeft dezelfde zin: "next Holy Shock ... incurs no cooldown".

GEMETEN, Holy Shock 1311606:
- Talent: TraitCond 43328 = 20, dus vanaf level 30.
- 10 sec cooldown. Schade op een vijand, heal op een vriend.

Waarom TWIJFEL:
- "no cooldown on a Vigil target" klinkt alsof Holy Shock op die speler ALTIJD zonder cooldown is, 30 seconden lang.
- De tooltip zegt: alleen de VOLGENDE Holy Shock. Die ene Shock zet het aura in werking (AFGELEID: daarna is het op).
- "incurs no cooldown" betekent: deze Shock start geen cooldown. Het betekent waarschijnlijk niet dat je hem kunt
  gebruiken terwijl Holy Shock al op cooldown staat (AFGELEID, niet in het spel getest).

Voorstel: "Shift = Holy Shock (your next one on the Vigil target has no cooldown and heals their party)".

Kleinere noot (GEMETEN in de macro):
- "else target" betekent hier alleen een VRIENDELIJK doel (`help`).
- Heb je een vijand als doel, dan gaat Vigil op jou. De tekst zegt "else you", dus dat klopt.

## 11. PROTECTALLY (Blessing of Protection): TWIJFEL

Tekst (enUS r. 6113): "Blessing of Protection on the friend under your mouse, else your target, else you; Alt = always
you. On you: 6 seconds without attacking, and for a minute no Divine Shield, Divine Protection or Templar's Bulwark
(Forbearance)."

GEMETEN, macro (ForeverMacros r. 465): `/cast [mod:alt,@player][@mouseover,help,nodead][help,nodead][@player] {1022}`.

GEMETEN, Blessing of Protection 1022:
- Beschermt alleen tegen fysieke schade, 6 sec.
- Het doel kan niet aanvallen en geen fysieke abilities gebruiken.
- Legt Forbearance voor 1 min. Level 10, cooldown 5 min.
- "Players may only have one Blessing on them per Paladin".

GEMETEN: Divine Shield, Divine Protection en Templar's Bulwark kun je allemaal niet gebruiken met Forbearance op je.
Het "On you"-deel klopt dus.

Waarom TWIJFEL:
- "else your target" geldt in de macro alleen voor een vriendelijk, levend doel (`help,nodead`).
- Speel je alleen en heb je een VIJAND als doel (het normale geval), dan gaat BoP op JOU. Je kunt dan 6 seconden niet
  aanvallen en hebt 1 minuut geen Divine Shield, Divine Protection of Bulwark.
- Dat is precies de valkuil van een beginner. De tekst zegt "else you", maar niet dat dit ook gebeurt als je een
  vijand als doel hebt.

Voorstel: "... else your friendly target, else you (also when your target is an enemy)".

Weggelaten (AFGELEID uit "one Blessing ... per Paladin"): BoP vervangt jouw andere Blessing op die vriend, bijvoorbeeld
Might of Kings. Niet zwaar, wel handig om te weten.

## 12. DIVINESHIELD (Divine Shield / Divine Protection): KLOPT

Tekst (enUS r. 6111): "Divine Shield, or Divine Protection until you learn Divine Shield at 34 (with Divine Protection you
cannot attack); Shift = cancel it early."

GEMETEN:
- Divine Shield 642: level 34.
- Divine Protection 498: level 6, "cannot attack or use physical abilities".
- DS 642, DP 498 en DP rank 2 (5573) zitten in dezelfde Category 37, met CategoryRecoveryTime 300000.
- Ze delen dus 5 minuten cooldown. Na level 34 valt de macro niet stiekem terug op DP.

GEMETEN, macro (ForeverMacros r. 461):
- Shift = `/cancelaura` van 498 en 642.
- Zonder Shift = `/cast` eerst 642, dan 498.
- Met Shift cast hij niets. "Shift = cancel it early" klopt.

Niet gemeten: of `/cancelaura` in een gevecht werkt in Forever. AFGELEID: ja, het is een gewoon macrocommando.

Kleine noot (GEMETEN, niet genoemd): Divine Shield halveert je schade.

## 13. RIGHTEOUS (Hammer of the Righteous): KLOPT

Tekst (enUS r. 6028): "Hammer of the Righteous (also hits up to 3 enemies near your target) with auto-attack. It shares
its cooldown with Holy Strike."

GEMETEN, macro (ForeverMacros r. 742): `#showtooltip {407632}` / `/startattack` / `/cast {407632}`. Er is geen
Shift-deel meer.

GEMETEN, Hammer of the Righteous 407632:
- "current target and up to 3 additional nearby targets".
- Level 40, 6 sec cooldown.
- Category 2404, CategoryRecoveryTime 6000.

GEMETEN, Holy Strike 679: ook Category 2404 (10000). Ze delen dus echt de cooldown.

Let op:
- De tooltip van 407632 zegt "Cooldown shared with Crusader Strike". De DB2 laat zien dat het in Forever Holy Strike
  is. De tekst volgt de DB2, en dat is goed.
- "near your target" tegenover "nearby" is AFGELEID. Dat lijkt me goed.
- Open (niet mijn meting): hoe je 407632 in Forever leert. Het is geen TraitDefinition (GEMETEN: geen rij). Dit staat
  al op de TESTLIJST.

## 14. JUDGEMENT (Shift = Swift Judgement): KLOPT

Tekst (enUS r. 6027): "Judgement on mouseover, else target (taunts with Seal of Fury); Shift = Swift Judgement (talent,
from 25), own cooldown."

GEMETEN:
- Swift Judgement 1310994 is een talent: TraitCond 43384, SpentAmountRequired 15, dus vanaf level 25.
- Hij heeft een eigen cooldown van 60 sec (RecoveryTime 60000, Category 0).
- Tooltip: "Does not share a cooldown with your Judgement".
- Judgement 20271 heeft een cooldown van 10 sec.
- Seal of Fury (1311649 level 10, 1311656 level 18, 20163 level 26): Judgement "taunts the target to attack you for
  3 sec".

GEMETEN, macro (ForeverMacros r. 740): `[mod:shift,@mouseover,harm,nodead][mod:shift] {1310994}; [@mouseover,harm,nodead][] {20271}`.
De macro doet wat de tekst zegt.

## 15. HOLYLIGHT (Shift = Flash of Light): KLOPT

GEMETEN:
- Flash of Light 19750: vanaf level 20.
- Holy Light 635: vanaf level 1.

GEMETEN, macro (ForeverMacros r. 457): Shift = 19750 op mouseover, dan vriendelijk doel, dan jij. Zonder Shift
hetzelfde met 635. Dat klopt met de tekst.

## 16. FHOWTO_EARLY_TAUNT2_FMT: KLOPT

Tekst: "Enemy runs to someone else and %s is not ready? %s (%s), with Seal of Fury on."

GEMETEN, ForeverHowToPlay r. 2804: `{ "Swift Judgement", "FHOWTO_EARLY_TAUNT2_FMT", band = 2, names = { 20271 } }`.
De zin wordt: "... and Judgement is not ready? Swift Judgement (toets), with Seal of Fury on."

GEMETEN:
- Swift Judgement heeft een eigen cooldown.
- Met Seal of Fury aan taunt het oordeel 3 sec.
- Dus klopt het advies.

Kleine noot (GEMETEN): Judgement en Swift Judgement hebben maar 10 yd bereik. Rent de vijand ver weg naar een healer,
dan moet je eerst dichterbij komen.

Buiten de scope: "Seal of Fury" staat vast in de Engelse zin. In andere talen moet dat de clientnaam zijn.

## 17. FWADV_PAL_8 ("The first one we found needs level 20." weggehaald): KLOPT

Nieuwe tekst (enUS r. 5624): "**Relic slot:** it holds a <S:27762>, a small Paladin-only book with a small bonus."

GEMETEN:
- Spell 27762 = "Libram", "Requires Paladin".

GEMETEN, ItemSparse, relic-libram's (InventoryType 28) en hun RequiredLevel:

| Item | Naam | Level |
|---|---|---|
| 205420 | Libram of Judgement | 1 |
| 208849 | Libram of Blessings | 1 |
| 208851 | Libram of Justice | 1 |
| 211472 | Libram of Banishment | 1 |
| 205218 | Libram of Discovery | 5 |
| 213513 | Libram of Deliverance | 18 |
| 249442 | Libram of Invocation | 40 |
| 228175 | Libram of Holy Alacrity | 55 |
| 22402, 23006, 23203, 272434-272436, 279247-279248 | diverse | 60 |

Er is geen libram met level 20. De zin weghalen was dus terecht.

Noot bij "Paladin-only":
- GEMETEN: de SoD-libram's hebben AllowableClass 2 (alleen Paladin).
- GEMETEN: 22402, 23006, 23203, 228175, 249442, 272434-6 en 279247-8 hebben AllowableClass 32767 (alle klassen).
- "Paladin-only" is dus AFGELEID via de Libram-vaardigheid 27762 ("Requires Paladin"), niet via het item zelf.
  Waarschijnlijk klopt het, want alleen een Paladin kan een libram dragen.
- Niet gemeten: of de SoD-items (205xxx-213xxx) in Forever echt te krijgen zijn.

---

## Niet gemeten (eerlijk gezegd)

- Of `/cancelaura` van Divine Shield of Divine Protection in een gevecht werkt in Forever (punt 12).
- Of het Vigil-aura echt weg is na de eerste Holy Shock, en wat er gebeurt als Holy Shock al op cooldown staat
  (punt 10).
- Of de libram's met level 1 tot 18 in Forever te krijgen zijn (punt 17).
- Hoe Hammer of the Righteous 407632 in Forever geleerd wordt (punt 13, staat al op de TESTLIJST).
