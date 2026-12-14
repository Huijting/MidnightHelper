# Ronde B — speelkaart 255 Survival Hunter (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde B, tweede controle). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.
Ik heb `tools/_probe.py` NIET gebruikt (opdracht). De DB2-cache heb ik zelf gelezen.

Werkwijze: eerst heb ik zelf elke sleutel beoordeeld. Pas daarna heb ik `RONDE_A_255_SV_HUNTER.md` gelezen. Onderaan staat de tabel "A vs B".
Onder `docs/` las ik alleen wat de taak noemde: het vormvoorbeeld `RONDE_B_103_FERAL_DRUID.md` en, ná mijn eigen oordeel, het verslag van ronde A.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

## Uitslag

- **15 sleutels. Definitief: 12 OK, 0 FOUT, 3 TWIJFEL.**
- **TWIJFEL (nieuwe zin nodig):** S3, HERO1, HERO2.
- **OK:** IDEA, S1, S2, S4, AOE, MISTAKE, W1, W2, W3, W4, WAOE, TERMS.
- **Mijn eigen oordeel vóór ronde A** was precies hetzelfde. Na het lezen van A heb ik niets omgezet. Wel heb ik bij S3 en HERO2 een stuk van A's zin overgenomen.
- **Ronde A had 2 FOUT (S4, W4) en 5 TWIJFEL.** A kon Icy Veins en Wowhead niet lezen. Ik wel (via Exa). Daardoor vallen S4, W4, W1 en W3 terug naar OK. Zie de tabel onderaan.
- **quizAnswer:** niet veranderen. `{ [1] = 1250646, AOE = 1261193 }` blijft goed.
- **Bronregel:** `"Icy Veins 30 Nov · Method 5 Dec · Wowhead 13 Oct 2026"`. Na de wijziging: `why = { checked = "2026-12-14", interface = 120107 }` (eens met A).

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Icy Veins, Survival Hunter rotatie (Azortharion), gelezen via Exa | "Last Updated: Nov 30, 2026", 12.1.7 | "Every 2nd Raptor is a Swipe". Raptor Strike "upgrade[s] itself to an AoE version … every second cast, which also does significantly increased single-target damage". "You must have Tip if it is a Raptor Swipe". Kill Command geeft 2 Tip dankzij Primal Surge; "Kill Command > 2 Tipped abilities > repeat". Takedown heeft een speler-deel en een pet-deel (pet 1 sec later): druk hem met 2 Tip; met Twin Fangs: "Cast Takedown with no Tip of the Spear stacks". De bom ontploft in een kegel achter het doel, gezien vanaf jou, en laat 6 sec vuur. "Cast Boomstick on cooldown". Sentinel = "best choice" voor één doel en AoE. Sentinel: "Cast Wildfire Bomb if the target has Sentinel's Mark, or if it is within 4 seconds of reaching 2 charges". Pack Leader: "Cast Wildfire Bomb on cooldown". Moonlight Chakram: "only get one use", niet tot het eind van het burst-venster bewaren. Pack Leader: de eerste Kill Command in Takedown legt een Stampede-lijn van ongeveer 30 yd, van jou naar je doel; die moet je richten. |
| Method, Playstyle and Rotation (Symex) | "Last Updated: 5th Dec, 2026", 12.1.7 | Volgorde één doel: 1 PL: Kill Command als het Howl-beest klaar is. 2 Kill Command voor Tip. 3 Sentinel: Wildfire Bomb bij Sentinel's Mark of bijna volle charges. 4 Takedown. 5 Boomstick. 6 Sentinel: Moonlight Chakram. 7 PL: Wildfire Bomb met Wyvern en Tip. 8 Flamefang Pitch. 9 Raptor Swipe met Tip. 10 Raptor Strike. 11 Kill Command. 12 Wildfire Bomb. Method noemt Takedown "6 seconds" en Boomstick "4 seconds"; DB2 zegt 8 en 3 sec. DB2 wint. |
| Wowhead, Survival rotatie (DoolB) | "Updated: 2026/10/13" (vóór 12.1.7) | "don't want to use Kill Command too aggressively … waste the Focus … and waste Tip of the Spear stacks". "using two abilities between each use of Kill Command". Kegels "from the target and from you respectively". Boomstick "functionally a 45-second cooldown"; in AoE met Lethal Calibration ongeveer 15 sec. Twin Fangs "generates 3 … then consumes one for itself". "Stampede aims in a direction based on your position relative to your target". |
| Wowhead "Apex Talents Overview"; Gamerant; Blizzard | 25 feb 2026; 25 feb 2026; 23 feb 2026 (vóór seizoen 2) | Apex begint op level 81. Punten op 81, 84, 87; de laatste (capstone) op 90. Dit gaat over het systeem, niet over de spec. Er is geen TraitCond in de cache, dus ik kon het niet in DB2 meten. |
| Tooltip nether.wowhead.com, spell 1261193 | opgehaald 14 dec 2026 | Boomstick: 50 Focus, 20 yd, channel van 3 sec, 1 min cd (45 sec met Quick Reload 1272136). |
| DB2 build 12.1.7.71423 (cache: SpellName, SpellEffect, SpellMisc, SpellActivationOverlay, TraitDefinition, TraitNode, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitSubTree, SpecializationSpells) | build 12.1.7.71423 | Clientnamen, cijfers, wat oplicht, de punten van het laatste talent. Zie Spell-ids. |
| `Locales/enUS.lua` regels 2223-2237, `Modules/PlayCards.lua` [255] en `ns.GetPlayCardQuiz` (577-690) | huidige werkmap | De kaartteksten, de kaartinstellingen en hoe de quiz zijn antwoord kiest. |

## Spell-ids (namen GEMETEN in DB2 SpellName 12.1.7.71423)

| id | Naam | Wat ik verder mat |
|---|---|---|
| 1250646 | Takedown | +20% schade voor jou en je pet, 8 sec (GEMETEN, DB2). |
| 259489 | Kill Command | Geeft Tip of the Spear. |
| 260285 | Tip of the Spear | Max 3 stacks, buff 10 sec (GEMETEN, DB2). |
| 1272154 | Primal Surge | +1 stack per Kill Command (GEMETEN, DB2). |
| 1272139 | Twin Fangs | Takedown geeft 3 stacks (GEMETEN, DB2). |
| 259495 | Wildfire Bomb | Kegel en vuur (GEMETEN, DB2). 2 charges met Guerrilla Tactics 264332 (GEMETEN, DB2). |
| 1261193 | Boomstick | 4 schoten over 3 sec, 20 yd voor je (GEMETEN, DB2 en tooltip). |
| 1262409 | Lethal Calibration | 2 sec van Boomstick per geraakte vijand, max 5 vijanden (GEMETEN, DB2). |
| 186270 | Raptor Strike | 3,9325 x Attack Power (GEMETEN, DB2). |
| 1262293 | Raptor Swipe | 2,8 x Attack Power, raakt alles 15 yd voor je (GEMETEN, DB2). |
| 1259003 / 1259017 / 1259019 | Raptor Swipe (talent) | Eén knoop 110429 in boom 774. 1259003 (1 punt): 25% kans, effect-rij 1267890 BasePoints 25. 1259017 (2 punten): effect-rij 1267910 BasePoints 35 (+35% op het hoofddoel) en 1267909 BasePoints 10. 1259019 (1 punt): effect-rij 1267912 BasePoints 100 (GEMETEN, SpellEffect). |
| 1253601 | Sentinel's Mark | Debuff op het doel, 16 sec. GEEN rij in SpellActivationOverlay (GEMETEN). |
| 1264902 / 1264946 / 1264949 | Moonlight Chakram | Alle drie heten "Moonlight Chakram" (GEMETEN, SpellName). Takedown wordt 15 sec lang vervangen. Overlay-rij 4961: SpellID 1264946, TriggerSpell 1264949 (GEMETEN). Welke van de drie de knop is: NIET GEMETEN. |
| 471876 / 471878 | Howl of the Pack Leader | Overlay-rij 715 voor 471878, met knop-masker 2048/256 (GEMETEN). Telt elke 30 sec (GEMETEN). |
| 1258338 / 472741 | Stampede! | Naam GEMETEN. |

## Hoe de quiz werkt (GEMETEN in de code)

- Het antwoord is `quizAnswer[stap]` of `quizAnswer.AOE`. Is die er niet, dan de laatste {SPELL} in de zin.
- Staat het antwoord twee keer in de stap? Dan pakt de code een id die maar één keer voorkomt. Is die er niet, dan worden alle plekken van het antwoord leeg.
- Foute keuzes komen uit de andere stappen. Alleen S1-S4 en AOE worden gevraagd.
- Nu: S1 vraagt 1250646. S2 vraagt 259489 met twee lege plekken. S3 vraagt 1261193 (want 259495 staat twee keer). S4 vraagt 186270. AOE vraagt 1261193.

## Per sleutel

### IDEA — OK
- Kill Command geeft Tip of the Spear; met Primal Surge 2 (GEMETEN, DB2). Icy 30 nov rekent met 2 per Kill Command dankzij Primal Surge (GEMETEN). Dus de gids neemt dat talent.

### S1 — OK
- Takedown is het grote moment: +20% voor jou en je pet, 8 sec (GEMETEN, DB2).
- Kill Command vlak ervoor: Icy 30 nov wil 2 Tip bij Takedown, zonder Twin Fangs (GEMETEN). Method zet Kill Command (plek 2) boven Takedown (plek 4) (GEMETEN).
- Met Twin Fangs is het anders. W1 legt dat uit. Voor een korte stap is dit goed (AFGELEID).
- Quiz: 1250646 staat één keer. Werkt.

### S2 — OK
- "Kill Command > 2 Tipped abilities > repeat" (GEMETEN, Icy 30 nov). "two abilities between each use of Kill Command" (GEMETEN, Wowhead 13 okt).
- Quiz: 259489 met twee lege plekken (AFGELEID uit de code). Werkt.

### S3 — TWIJFEL
Nu: "{SPELL:1261193} and {SPELL:259495} whenever ready. Never let {SPELL:259495} sit at 2 charges."
- Boomstick op cooldown: klopt (GEMETEN, Icy 30 nov "Cast Boomstick on cooldown"; Method plek 5).
- Wildfire Bomb "whenever ready" klopt NIET voor Sentinel (de aanbevolen keuze) op één doel:
  - Icy 30 nov: alleen bij Sentinel's Mark, of binnen 4 sec van 2 charges (GEMETEN).
  - Method 5 dec: plek 3 alleen bij Mark of bijna volle charges, anders plek 12, de laatste (GEMETEN).
  - Wowhead 13 okt: bij Mark, of 4-6 sec voor hij vol is (GEMETEN).
  - Voor Pack Leader zegt Icy wel "on cooldown" (GEMETEN). De nieuwe zin hieronder klopt voor allebei.
- **Definitief voorstel (Engels):**
  `{SPELL:1261193} whenever ready. Throw {SPELL:259495} before it reaches 2 charges, so no charge is wasted.`
  - Dit is mijn zin, met het slot van A ("so no charge is wasted").
- **Quiz:** 259495 staat dan één keer en is de laatste id. De quiz vraagt dan Wildfire Bomb: "Throw ______ before it reaches 2 charges" (AFGELEID uit de code). Dat is een goede vraag. `quizAnswer` hoeft niet te veranderen.
  - Wil Rob Boomstick blijven vragen, dan kan `quizAnswer[3] = 1261193`. Mijn advies: niet nodig.

### S4 — OK
Nu: "Spend the rest of your Focus on {SPELL:186270}. At level 90 every second one becomes Raptor Swipe."
- "Every second one": Icy 30 nov, 12.1.7: "Every 2nd Raptor is a Swipe" en "every second cast" (GEMETEN).
- "At level 90": het laatste punt van de Apex-knoop (1259019, "100%") komt op level 90 (GEMETEN, Wowhead Apex-overzicht en Gamerant, 25 feb 2026). Van 81 tot 89 is het een kans van 25% (GEMETEN, DB2 1259003).
- Waarom 100% toch "om de andere" is: een Raptor Strike "upgrades itself", de Swipe daarna doet dat niet weer. Dat is AFGELEID uit de DB2-tekst. Het GEMETEN deel is de zin van Icy.
- Geen verandering nodig.

### AOE — OK
- Zelfde knoppen; Boomstick en Wildfire Bomb raken in een kegel (GEMETEN, DB2, Icy, Wowhead).
- Quiz: 1261193 staat één keer. Werkt.

### MISTAKE — OK
- Wowhead 13 okt: Kill Command niet te vaak, anders verspil je Focus en Tip of the Spear (GEMETEN). Twee aanvallen ertussen (GEMETEN, Icy en Wowhead).

### HERO1 — TWIJFEL
Nu: "Sentinel (best this season): {SPELL:1250646} turns into Moonlight Chakram once; throw it before Takedown ends. Sentinel's Mark lit up on the target? {SPELL:259495} it right away."
- **Wat klopt:**
  - "Best this season": Icy 30 nov "best choice" (GEMETEN). Method 5 dec: Sentinel wint overal (GEMETEN door A).
  - Takedown wordt Moonlight Chakram, één keer: "only get one use" (GEMETEN, Icy). 15 sec (GEMETEN, DB2/tooltip).
  - Bom meteen bij Sentinel's Mark (GEMETEN, Icy en Method).
- **Probleem 1, "lit up":** Sentinel's Mark heeft geen rij in SpellActivationOverlay (GEMETEN). Dezelfde zoekactie vond wel Howl (471878) en Moonlight Chakram (1264946). Het zoeken werkt dus. Het is een debuff op het doel, geen gloeiende knop. Een lege zoektocht bewijst niet dat er niets te zien is. Daarom TWIJFEL, geen FOUT.
- **Probleem 2, "before Takedown ends":** vaag (de buff van 8 sec of de knop van 15 sec?). Icy: niet tot het eind van het venster bewaren (GEMETEN).
- **Definitief voorstel (Engels):**
  `Sentinel (best this season): after {SPELL:1250646} that button becomes Moonlight Chakram once; throw it soon, while the {SPELL:1250646} boost lasts. Target has Sentinel's Mark? {SPELL:259495} it right away.`
  - Bijna gelijk aan A. "once" blijft staan (Icy GEMETEN). "Moonlight Chakram" blijft een los woord: er zijn drie ids met die naam en ik weet niet welke de knop is.
- Niet in de quiz.

### HERO2 — TWIJFEL
Nu: "Pack Leader: when Howl of the Pack Leader lights up, {SPELL:259489} calls a beast. In {SPELL:1250646}, aim the Stampede line."
- **Wat klopt:**
  - "lights up": overlay-rij 715 voor 471878 (GEMETEN). Op welke knop de gloed zit, kon ik niet meten (SpellClassOptions staat niet in de cache). Dat het Kill Command is, is AFGELEID.
  - Kill Command roept het beest (GEMETEN, Method plek 1).
  - Richten: Icy 30 nov zegt dat de Stampede-lijn van jou naar je doel loopt en dat je die moet richten (GEMETEN). Wowhead 13 okt zegt hetzelfde (GEMETEN). A kon dit niet meten.
- **Probleem:** "aim the Stampede line" zegt niet hoe. Een beginner weet niet wat hij moet doen. En de Stampede komt van de volgende Kill Command na Takedown (A, tooltip; Icy: "de eerste Kill Command in Takedown").
- **Definitief voorstel (Engels):**
  `Pack Leader: when Howl of the Pack Leader lights up, {SPELL:259489} calls a beast. After {SPELL:1250646}, your next {SPELL:259489} sends a Stampede from you toward the target: stand so it runs through the enemies.`
  - Het begin ("After Takedown, your next Kill Command") komt van A. Het richten blijft erin, want dat is GEMETEN.
- Niet in de quiz.

### W1 — OK
- Sprong; jij en je pet slaan harder (GEMETEN, DB2).
- "You and your pet each use up one Tip": Icy 30 nov zegt dat Takedown een speler-deel en een pet-deel heeft en dat je 2 Tip wilt (GEMETEN). Dat elk deel er één opeet, is AFGELEID daaruit.
- Twin Fangs "then press it with none": Icy "Cast Takedown with no Tip of the Spear stacks" (GEMETEN). Wowhead: "generates 3 … then consumes one for itself" (GEMETEN).
- A vroeg dit aan ronde B en zei: is het antwoord ja, dan mag de oude zin blijven. Het antwoord is ja.

### W2 — OK
- 2 per Kill Command met Primal Surge, max 3 (GEMETEN, DB2). Twee keer achter elkaar verspilt er één (AFGELEID).

### W3 — OK
- "behind the enemy": Icy 30 nov, kegel achter het doel, gezien vanaf jou (GEMETEN). Wowhead: kegels "from the target and from you respectively" (GEMETEN). A kon dit niet meten.
- "holds 2 charges": met Guerrilla Tactics (GEMETEN, DB2). Icy rekent in 12.1.7 met 2 charges ("within 4 seconds of reaching 2 charges", GEMETEN). Of elke speler dat talent heeft: NIET GEMETEN. A wil het talent in de zin zetten. Dat mag, maar het maakt de zin langer. Mijn advies: zo laten.
- Boomstick: 4 schoten over 3 sec (GEMETEN, DB2 en tooltip). "long cooldown": 1 min (GEMETEN, tooltip); 45 sec met talent.

### W4 — OK
- "every second one" en "level 90": zie S4 (GEMETEN, Icy en Apex-bronnen).
- "hits much harder": Icy 30 nov "significantly increased single-target damage" (GEMETEN).
  - Kanttekening: A rekende 2,8 x 1,35 tegen 3,9325 en vond "ongeveer gelijk". Maar 1259017 heeft 2 punten en BasePoints 35 (GEMETEN). Als dat per punt telt, is het +70%: 2,8 x 1,7 = 4,76, dus ruim boven 3,93 (AFGELEID; dat het per punt telt is niet bewezen). Hoe dan ook wint de gids als GEMETEN bron.
- "give that one a Tip": "You must have Tip if it is a Raptor Swipe" (GEMETEN, Icy); Method plek 9 (GEMETEN).

### WAOE — OK
- Beide kegels (GEMETEN). 2 sec per vijand, max 5 (GEMETEN, DB2 1262409). Wowhead: in AoE ongeveer 15 sec cooldown (GEMETEN).

### TERMS — OK
- 1 per Kill Command, 2 met Primal Surge, max 3 (GEMETEN, DB2). "any more are lost" is AFGELEID.

## Wat ik NIET kon meten

- Op welke knop de gloed van Howl of the Pack Leader zit (SpellClassOptions ontbreekt in de cache). AFGELEID: Kill Command.
- Of elke build Guerrilla Tactics en Twin Fangs neemt (de builds staan als code).
- De echte schade van Raptor Swipe tegen Raptor Strike op één doel (alleen de cijfers uit DB2, en of de +35% per punt telt).
- Of Sentinel's Mark iets zichtbaars op het doel zet.
- De Apex-levels in DB2 (geen TraitCond in de cache). Ik heb ze uit drie webbronnen van feb 2026.

## A vs B

| Sleutel | A | B eigen (vóór A) | B definitief | Wie heeft gelijk? |
|---|---|---|---|---|
| IDEA | OK | OK | OK | Eens. |
| S1 | OK | OK | OK | Eens. |
| S2 | OK | OK | OK | Eens. Quiz: twee lege plekken, eens. |
| S3 | TWIJFEL | TWIJFEL | TWIJFEL | Eens. Zin = mijn zin + het slot van A. |
| S4 | FOUT | OK | OK | **B.** Icy 30 nov (12.1.7) zegt letterlijk "Every 2nd Raptor is a Swipe" (GEMETEN). Level 90 is GEMETEN in de Apex-bronnen. A kon Icy niet lezen. A's "elke Raptor wordt Swipe" was AFGELEID uit "100% chance". |
| AOE | OK | OK | OK | Eens. |
| MISTAKE | OK | OK | OK | Eens. B heeft het nu ook GEMETEN (Wowhead). |
| HERO1 | TWIJFEL | TWIJFEL | TWIJFEL | Eens. Bijna dezelfde zin; ik houd "once" (Icy). |
| HERO2 | TWIJFEL | TWIJFEL | TWIJFEL | Allebei een beetje. A heeft gelijk: de Stampede komt van de volgende Kill Command na Takedown. B heeft gelijk: je moet hem richten (Icy en Wowhead, GEMETEN). De zin heeft beide. |
| W1 | TWIJFEL | OK | OK | **B.** Icy: speler- en pet-deel, 2 Tip, met Twin Fangs zonder Tip (GEMETEN). Wowhead: "consumes one for itself". A zei zelf: dan mag de oude zin blijven. |
| W2 | OK | OK | OK | Eens. |
| W3 | TWIJFEL | OK | OK | **B** voor "behind the enemy" (Icy en Wowhead, GEMETEN). A heeft gelijk dat de basis 1 charge is, maar de 12.1.7-gids rekent met 2. Het talent noemen hoeft niet. |
| W4 | FOUT | OK | OK | **B.** Zie S4. "much harder" staat in Icy (GEMETEN). A's som ging uit van +35% in totaal; het talent heeft 2 punten. |
| WAOE | OK | OK | OK | Eens. |
| TERMS | OK | OK | OK | Eens. |
| quizAnswer | niet veranderen (optie `[3]`) | niet veranderen | niet veranderen | Eens. |
| Bronregel | "Method 5 Dec 2026 (12.1.7) · tooltips 14 Dec 2026" | — | "Icy Veins 30 Nov · Method 5 Dec · Wowhead 13 Oct 2026" | **B.** Ik heb Icy en Wowhead wel gelezen; A vroeg ronde B die erbij te zetten. |
| why | checked 2026-12-14 | — | checked 2026-12-14, interface 120107 | Eens. |
