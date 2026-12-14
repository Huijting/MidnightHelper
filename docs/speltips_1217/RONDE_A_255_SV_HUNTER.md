# Ronde A — speelkaart 255 Survival Hunter (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb niets anders onder `docs/` gelezen dan het voorbeeld `RONDE_A_103_FERAL_DRUID.md`, alleen voor de vorm.
Ik heb `tools/_probe.py` NIET gebruikt (opdracht: er lopen andere helpers). Ik las de DB2-cache zelf.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

## Uitslag

- **15 sleutels nagekeken: 8 OK, 2 FOUT, 5 TWIJFEL.**
- **FOUT:** S4 en W4. "At level 90 every second one becomes Raptor Swipe" staat in geen enkele bron. Het talent werkt met een kans: 25% met het eerste punt, 100% met alle 4 punten (GEMETEN, tooltips en DB2).
- **TWIJFEL:** S3, W1, W3, HERO1 en HERO2.
- **OK:** IDEA, S1, S2, AOE, MISTAKE, W2, WAOE en TERMS.
- **Hero-keuze:** "Sentinel (best this season)" klopt nog. Method (5 dec 2026, 12.1.7): "Sentinel now outperforms Packleader in all PVE content for DPS performance" (GEMETEN).
- **quizAnswer:** `{ [1] = 1250646, AOE = 1261193 }` mag blijven. 1250646 staat één keer in S1 en 1261193 één keer in AOE (GEMETEN, tekst). Bij S2 en S4 zie de opmerking onder die sleutels.
- **Bronregel van de kaart:** die is verouderd ("Wowhead 23 Sep · Method 3 Sep · Icy Veins 30 Aug 2026").
  Voorstel: `source = "Method 5 Dec 2026 (12.1.7) · tooltips 14 Dec 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }`.
  Icy Veins en Wowhead kon ik niet lezen (zie Bronnen). Ronde B moet die erbij zetten als hij ze wel kan lezen.
- **Wat niet op de kaart staat (geen fout):**
  - Flamefang Pitch. Die staat in de volgorde van Method (plek 8), maar niet op de kaart. De naam bestaat in 12.1.7 (SpellName 1251592, 1251595, 1251610, 1251614, GEMETEN). Of hij er voor een beginner bij moet: aan ronde B en Rob.
  - Mongoose Bite. Die zit niet meer in de boom van 12.1.7 (AFGELEID: TraitDefinition 105568 heeft geen rij in TraitNodeXTraitNodeEntry; in dezelfde zoekactie kwamen andere rijen wel boven). Goed dat hij niet op de kaart staat.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Method, Playstyle — https://www.method.gg/guides/survival-hunter/playstyle-and-rotation | "Patch 12.1.7", "Last Updated: 5th Dec, 2026" | Volgorde één doel: 1 PL: Kill Command als het Howl-beest klaar is. 2 Kill Command voor Tip of the Spear. 3 Sentinel: Wildfire Bomb als Sentinel's Mark er is of als de charges bijna vol zijn. 4 Takedown. 5 Boomstick. 6 Sentinel: Moonlight Chakram. 7 PL: Wildfire Bomb met Wyvern en Tip. 8 Flamefang Pitch. 9 Raptor Swipe met Tip of the Spear. 10 Raptor Strike. 11 Kill Command. 12 Wildfire Bomb. AoE: Boomstick hoger (plek 3). Boomstick: "cone in front of you". Method noemt Takedown "6 seconds"; de tooltip zegt 8 sec, de tooltip wint. |
| Method, Talents — https://www.method.gg/guides/survival-hunter/talents | "Patch 12.1.7", "Last Updated: 5th Dec, 2026" | "Sentinel now outperforms Packleader in all PVE content for DPS performance." Laatste talent: "invest all four points", "Causing your Raptor Strike to turn into Raptor Swipe". Geen level genoemd. De builds staan als code; die kon ik niet lezen. |
| Icy Veins, Survival-gidsen | NIET GEMETEN | De site gaf 403 (WebFetch, met en zonder www). Een andere manier is door het systeem geweigerd; die heb ik niet omzeild. Een zoek-samenvatting zegt dat Icy Veins voor 12.1.7 "Sentinel for all content" zegt. Dat is alleen een zoekregel, niet gelezen. |
| Wowhead, Survival-gidsen | NIET GEMETEN | Niet gelezen. Alleen een /cn/-link kwam boven in een zoekactie. |
| Tooltips nether.wowhead.com (`/tooltip/spell/<id>`) | opgehaald 14 dec 2026 | Kosten, cooldowns, charges, kansen (zie Spell-ids). |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpellActivationOverlay, TraitDefinition, TraitNode, TraitNodeEntry, TraitNodeXTraitNodeEntry, TraitSubTree) | build 12.1.7.71423 | Clientnamen, wat oplicht, de punten van het laatste talent, enkel- of keuze-knoop. Er is geen TraitCond-bestand in de cache, dus op welk level elk punt komt kon ik NIET meten. |
| `Locales/enUS.lua` regels 2223-2237, `Modules/PlayCards.lua` regels 253-259 en `ns.GetPlayCardQuiz` (577-690) | huidige werkmap | De kaartteksten, de kaartinstellingen en hoe de quiz zijn antwoord kiest. |

Let op: de Method-pagina's las ik via WebFetch. Dat geeft een samenvatting van de pagina, geen letterlijke kopie.
De zinnen tussen aanhalingstekens kwamen zo uit die samenvatting. Ronde B moet ze het best zelf nalezen.

## Spell-ids

Alle namen hieronder zijn GEMETEN in DB2 SpellName 12.1.7.71423, tenzij er iets anders staat.

| id | Clientnaam | Op de kaart in | Wat ik verder mat (tooltip 14 dec 2026, tenzij anders) |
|---|---|---|---|
| 1250646 | Takedown | S1, HERO1, HERO2, W1 | Jij en je pet springen naar het doel en slaan samen. 8 sec +20% schade voor jou en je pet. 50 Focus erbij. 1,5 min cd (1,3 min met talent 1251790). Buff 10 sec met talent 1253830. Zegt NIETS over Tip of the Spear opmaken. |
| 259489 | Kill Command | IDEA, S1, S2, MISTAKE, HERO2, W1, W2, TERMS | 2 charges, 5 sec oplaad. "Generates 15 Focus". Survival: "Increases the damage of your next non-Kill Command ability". 3 charges met 269737. |
| 1261193 | Boomstick | S3, AOE, W3, WAOE | 50 Focus, 20 yd. Channel van 3 sec. 4 schoten "20 yds in front of you". 1 min cd, 45 sec met talent 1272136. |
| 259495 | Wildfire Bomb | S3, AOE, HERO1, W3, WAOE | 10 Focus, 40 yd, 18 sec cd, 1 charge. Ontploft "in a cone", vuur over 6 sec, minder na 8 doelen, +50% op het hoofddoel. Zegt NIET "behind the enemy". |
| 264332 | Guerrilla Tactics | niet op de kaart | "Wildfire Bomb now has 2 charges". "Requires level 25". Enkele knoop (TraitNode 102285, type 0). |
| 186270 | Raptor Strike | S4, W4 | 30 Focus, melee. 393,25% van Attack Power. |
| 1262293 | Raptor Swipe | W4 (en als gewoon woord in S4) | 30 Focus, 15 yd. Raakt alles voor je, 280% van Attack Power, minder na 5 doelen. |
| 1259003 / 1259017 / 1259019 | Raptor Swipe (talent) | niet als id op de kaart | Eén knoop: TraitNode 110429, type 1, 3 delen = 4 punten. Deel 1 (1 punt): "25% chance to upgrade itself to a Raptor Swipe". Deel 2 (2 punten): +10% schade, Raptor Swipe +35% op het hoofddoel. Deel 3 (1 punt): "100% chance", en Raptor Swipe met Tip of the Spear geeft een extra Strike as One. |
| 260285 | Tip of the Spear | W1, W2, W4, TERMS | "Kill Command increases the direct damage of your other abilities by 15%, stacking up to 3 times." Requires level 45. |
| 1272154 | Primal Surge | W2, TERMS | "Kill Command grants 1 additional stack of Tip of the Spear." Bonus +5%. Enkele knoop (TraitNode 110159, type 0). |
| 1272139 | Twin Fangs | W1 | "Takedown grants 3 stacks of Tip of the Spear." Enkele knoop (TraitNode 109470, type 0). |
| 1262409 | Lethal Calibration | WAOE | "Wildfire Bomb reduces the cooldown of Boomstick by 2.0 sec for each enemy hit, up to 10 sec." |
| 1264902 | Moonlight Chakram | HERO1 (als gewoon woord) | "For 15 sec after casting Takedown, Takedown is replaced with Moonlight Chakram." De worp (1264949) raakt 7 keer. Knoop 109807 in de Sentinel-boom (TraitSubTree 42). |
| 1253601 / 1266960 | Sentinel's Mark | HERO1 (als gewoon woord) | Kans van 10% bij het opmaken van Tip of the Spear: een uil zet Sentinel's Mark op je doel. Volgende Wildfire Bomb +40% op dat doel. 16 sec. GEEN rij in SpellActivationOverlay (GEMETEN; dezelfde zoekactie vond wel de Howl-rijen). |
| 471876 | Howl of the Pack Leader | HERO2 (als gewoon woord) | "every 30 sec your next Kill Command summons the aid of a Beast" (Wyvern, Boar of Bear). Oplicht-rijen voor 472324, 472325 en 471878, mask_1 = 2048: knop-gloed (GEMETEN, SpellActivationOverlay). |
| 1258338 / 472741 | Stampede! | HERO2 (als gewoon woord "Stampede") | "Casting Takedown grants Howl of the Pack Leader and causes your next Kill Command to rouse the nearby wildlife into a Stampede, charging your target ... over 7 sec." Niets over richten. |
| — | Sentinel / Pack Leader | HERO1 / HERO2 | Namen van de hero-bomen: TraitSubTree 42 "Sentinel" en 43 "Pack Leader", boom 774 (GEMETEN). |

## Per sleutel

Hoe de quiz werkt (GEMETEN, code `ns.GetPlayCardQuiz`, regels 577-690):
- Het antwoord is `quizAnswer[stap]` (of `quizAnswer.AOE`). Is die er niet, dan is het de laatste {SPELL} in de zin.
- Staat het antwoord twee keer in de stap? Dan loopt de code de ids van achter naar voor. Hij pakt de eerste die maar één keer voorkomt.
- De foute keuzes komen uit de andere stappen.
- Alleen S1-S4 en AOE worden gevraagd.

### IDEA — OK
"Fight up close with your pet: each {SPELL:259489} makes your next 2 attacks stronger."
- Klopt het? Ja, met het talent Primal Surge.
  - Kill Command geeft Tip of the Spear (GEMETEN, tooltip 260285).
  - Met Primal Surge geeft hij 1 extra, dus 2 (GEMETEN, tooltip 1272154). Zonder is het 1 (AFGELEID).
  - Elke aanval maakt er één op. Dat staat bij Sentinel's Mark: "Consuming Tip of the Spear" (GEMETEN). Eén per aanval is AFGELEID.
- Is het nog het advies? Ja. Method: "Kill Command to generate Tip of the Spear stacks" (GEMETEN).
- Kleine noot: of iedere build Primal Surge neemt, kon ik NIET meten (de builds staan als code). TERMS legt het talent wel uit.
- Niet in de quiz.

### S1 — OK
"{SPELL:1250646} when ready: your big moment. Press {SPELL:259489} just before it."
- Klopt het? Ja.
  - Takedown: 8 sec +20% schade voor jou en je pet, 1,5 min cd (GEMETEN, tooltip). Dat is een "big moment".
  - Method zet Kill Command (plek 2) boven Takedown (plek 4) (GEMETEN).
- Let op (voor ronde B): met Twin Fangs geeft Takedown zelf 3 Tip of the Spear (GEMETEN). Of je dan beter géén Kill Command vlak ervoor drukt, hangt af van W1. Zie W1.
- **Quiz:** `quizAnswer[1] = 1250646` staat één keer in S1. Werkt (GEMETEN, tekst; AFGELEID uit de code).

### S2 — OK
"The loop: {SPELL:259489}, then two other attacks, then {SPELL:259489} again."
- Klopt het? Ja.
  - Kill Command geeft 2 Tip of the Spear met Primal Surge. Je houdt er maximaal 3 (GEMETEN).
  - Twee andere aanvallen maken die 2 op. Daarna weer Kill Command (AFGELEID).
- Is het nog het advies? Ja. Method: Kill Command hoog in de lijst, om Tip of the Spear te maken (GEMETEN).
- **Quiz (opmerking, geen fout):** S2 heeft maar één id, en die staat er twee keer. De code vindt dus geen id die één keer voorkomt. Volgens mijn lezing van de code wordt dan toch 259489 gevraagd, met twee lege plekken (AFGELEID). Dat werkt, maar ronde B kan dit in het spel nakijken.

### S3 — TWIJFEL
"{SPELL:1261193} and {SPELL:259495} whenever ready. Never let {SPELL:259495} sit at 2 charges."
- **Wat klopt:**
  - Boomstick whenever ready: Method zet hem op plek 5, boven de vullers (GEMETEN).
  - Wildfire Bomb niet op 2 charges laten staan: Method zegt "about to cap charges" (GEMETEN).
- **Probleem 1:** Wildfire Bomb "whenever ready" is niet wat Method zegt. Bij één doel staat Wildfire Bomb op plek 12, de laatste, ONDER Raptor Strike. Alleen bij Sentinel's Mark of bijna volle charges gaat hij omhoog (GEMETEN, Method 5 dec).
- **Probleem 2:** 2 charges krijg je pas met Guerrilla Tactics (264332, "Requires level 25"). Zonder dat talent is het 1 charge (GEMETEN, tooltips). Dat is een enkele knoop (type 0), maar of hij vanzelf meekomt kon ik NIET meten.
- **Voorstel (Engels):**
  `{SPELL:1261193} whenever ready. Use {SPELL:259495} before it sits at 2 charges, so no charge is wasted.`
- **quizAnswer:** nu pakt de quiz 1261193 (259495 staat twee keer). Met het voorstel staat 259495 één keer en is het de laatste id. Dan vraagt de quiz Wildfire Bomb (AFGELEID uit de code). Wil je Boomstick blijven vragen: zet `quizAnswer[3] = 1261193`. Die staat één keer in de nieuwe zin.

### S4 — FOUT
"Spend the rest of your Focus on {SPELL:186270}. At level 90 every second one becomes Raptor Swipe."
- **Wat klopt:** Raptor Strike is de knop voor je Focus. Method: Raptor Strike op plek 10, Raptor Swipe met Tip of the Spear op plek 9 (GEMETEN).
- **Wat fout is:**
  - "Every second one" staat nergens. Het talent is een kans: 25% met het eerste punt, 100% met alle 4 punten (GEMETEN, tooltips 1259003 en 1259019; DB2 TraitNode 110429).
  - Method: "invest all four points" (GEMETEN). Met alle 4 punten wordt dus ELKE Raptor Strike een Raptor Swipe (AFGELEID uit "100% chance").
  - "At level 90": op welk level welk punt komt kon ik NIET meten (geen TraitCond in de cache, Method noemt geen level).
- **Voorstel (Engels):**
  `Spend the rest of your Focus on {SPELL:186270}. A late Survival talent turns it into Raptor Swipe, which hits everyone in front of you.`
- **Quiz:** 186270 blijft de enige id, dus de vraag blijft "Spend the rest of your Focus on ______" (AFGELEID uit de code). "Raptor Swipe" is een ander woord dan "Raptor Strike", dus het verraadt het antwoord niet.

### AOE — OK
"Same buttons. Stand so the cones of {SPELL:1261193} and {SPELL:259495} hit the whole group."
- Klopt het? Ja.
  - Method gebruikt bij AoE dezelfde knoppen, met Boomstick hoger (plek 3) (GEMETEN).
  - Boomstick: "cone in front of you" (GEMETEN, Method). Wildfire Bomb: "in a cone" (GEMETEN, tooltip).
- Noot: welke kant de kegel van Wildfire Bomb op gaat, kon ik NIET meten. Zie W3.
- **Quiz:** `quizAnswer.AOE = 1261193` staat één keer. Werkt.

### MISTAKE — OK
"Pressing {SPELL:259489} too often: the extra Focus and power-ups overflow. Put two other attacks in between."
- Klopt het? Ja (AFGELEID).
  - Tip of the Spear stopt bij 3. Twee keer Kill Command achter elkaar geeft 4 of meer, dus er gaat er één verloren (AFGELEID uit GEMETEN cijfers).
  - Kill Command geeft 15 Focus (GEMETEN). Te veel Focus gaat verloren als je vol zit (AFGELEID).
- Is het nog het advies? Method zegt het niet zo letterlijk. Het past wel bij "Kill Command to generate Tip of the Spear stacks" (GEMETEN).
- Niet in de quiz.

### HERO1 — TWIJFEL
"Sentinel (best this season): {SPELL:1250646} turns into Moonlight Chakram once; throw it before Takedown ends. Sentinel's Mark lit up on the target? {SPELL:259495} it right away."
- **Wat klopt:**
  - "Best this season": Method 5 dec: "Sentinel now outperforms Packleader in all PVE content" (GEMETEN).
  - Takedown wordt Moonlight Chakram (GEMETEN, tooltip 1264902).
  - Wildfire Bomb meteen bij Sentinel's Mark: Method plek 3 (GEMETEN). De bom doet +40% op dat doel (GEMETEN).
- **Probleem 1, "lit up":** Sentinel's Mark heeft geen oplicht-rij (GEMETEN, SpellActivationOverlay; positieve controle: de Howl-rijen kwamen wel boven). Het is een teken op je doel, gezet door een uil (GEMETEN, tooltip). Je knop gaat er niet van gloeien (AFGELEID). "Lit up" laat een beginner naar de verkeerde plek kijken.
- **Probleem 2, "before Takedown ends":** de Chakram blijft 15 sec staan (GEMETEN). De Takedown-buff duurt 8 sec (GEMETEN). Gooien tijdens de buff is wel slim, want de buff geeft +20% schade (AFGELEID). Maar "ends" is vaag: de buff, of de knop?
- **Voorstel (Engels):**
  `Sentinel (best this season): after {SPELL:1250646} that button becomes Moonlight Chakram for 15 sec; throw it soon, best while the {SPELL:1250646} boost lasts. Sentinel's Mark on your target? {SPELL:259495} it right away.`
- Niet in de quiz.

### HERO2 — TWIJFEL
"Pack Leader: when Howl of the Pack Leader lights up, {SPELL:259489} calls a beast. In {SPELL:1250646}, aim the Stampede line."
- **Wat klopt:**
  - Howl of the Pack Leader licht op: er zijn knop-gloed-rijen (GEMETEN, SpellActivationOverlay 472324, 472325, 471878).
  - Kill Command roept dan een beest (GEMETEN, tooltip 471876). Method plek 1 (GEMETEN).
  - "Pack Leader" en "Howl of the Pack Leader" zijn clientnamen (GEMETEN).
- **Probleem, "aim the Stampede line":**
  - De tooltip van Stampede! (1258338) zegt: na Takedown roept je VOLGENDE Kill Command een Stampede op, die naar je doel stormt (GEMETEN).
  - De Stampede komt dus niet "in Takedown" maar uit de Kill Command erna.
  - Over richten staat niets in de tooltip of bij Method (NIET GEMETEN; niets vinden bewijst niets).
- **Voorstel (Engels):**
  `Pack Leader: when Howl of the Pack Leader lights up, {SPELL:259489} calls a beast. After {SPELL:1250646}, your next {SPELL:259489} also sends a Stampede at your target.`
- Niet in de quiz.

### W1 — TWIJFEL
"{SPELL:1250646} is a big leap hit, and for a short time you and your pet hit harder. You and your pet each use up one {SPELL:260285} on it, so press {SPELL:259489} just before (with the {SPELL:1272139} talent {SPELL:1250646} brings its own: then press it with none)."
- **Wat klopt:**
  - Sprong, en 8 sec +20% voor jou en je pet (GEMETEN, tooltip).
  - Twin Fangs: "Takedown grants 3 stacks of Tip of the Spear" (GEMETEN).
- **Wat ik niet kon meten:**
  - "You and your pet each use up one Tip of the Spear on it." Dat staat niet in de tooltip van Takedown en niet bij Method (NIET GEMETEN).
  - "Then press it with none" hangt daarvan af. Eet Takedown eerst stacks op en geeft hij er daarna 3? Of komen de 3 erbovenop en gaat de rest verloren? Dat weet ik niet (NIET GEMETEN).
  - Of de builds Twin Fangs nemen kon ik NIET meten.
- **Voorstel (Engels), alleen wat gemeten is:**
  `{SPELL:1250646} is a big leap hit, and for a short time you and your pet hit harder. Press {SPELL:259489} just before it. With the {SPELL:1272139} talent, {SPELL:1250646} gives you 3 {SPELL:260285} by itself.`
- Vraag voor ronde B: maakt Takedown Tip of the Spear op? Een gids of een test in het spel moet dat zeggen. Is het antwoord ja, dan mag de oude zin terug.
- Niet in de quiz.

### W2 — OK
"Each {SPELL:259489} gives you 2 {SPELL:260285} ({SPELL:1272154} talent), and your next 2 attacks use them up to hit harder. You can hold only 3, so using {SPELL:259489} twice in a row wastes one."
- Klopt het? Ja.
  - 2 per Kill Command met Primal Surge (AFGELEID uit GEMETEN tooltip 1272154: "1 additional stack").
  - Maximaal 3: "stacking up to 3 times" (GEMETEN).
  - Twee keer Kill Command vanaf 0 geeft 4, dus 1 verloren (AFGELEID).
- Niet in de quiz.

### W3 — TWIJFEL
"{SPELL:259495} explodes in a cone behind the enemy and sets them burning; it holds 2 charges, and while both are full no new one is loading. {SPELL:1261193} fires 4 shotgun blasts in front of you over 3 seconds and has a long cooldown, so never let it wait."
- **Wat klopt:**
  - Kegel en vuur over 6 sec (GEMETEN, tooltip 259495).
  - Boomstick: 4 schoten over 3 sec, voor je, 1 min cd (GEMETEN, tooltip 1261193).
  - Vol = geen nieuwe charge laden: zo werken charges (AFGELEID).
- **Probleem 1:** "behind the enemy" staat niet in de tooltip en niet bij Method (NIET GEMETEN). Misschien klopt het, maar ik kan het niet bewijzen.
- **Probleem 2:** "holds 2 charges" geldt alleen met Guerrilla Tactics (GEMETEN: basis 1 charge, talent 2).
- **Voorstel (Engels):**
  `{SPELL:259495} explodes in a cone at the enemy and sets them burning; with the {SPELL:264332} talent it holds 2 charges, and while both are full no new one is loading. {SPELL:1261193} fires 4 shotgun blasts in front of you over 3 seconds and has a long cooldown, so never let it wait.`
- Kan ronde B "behind the enemy" wel meten (bijvoorbeeld in een gids), dan mag dat terug.
- Niet in de quiz.

### W4 — FOUT
"{SPELL:186270} is where your Focus goes. At level 90 every second one turns into {SPELL:1262293}, which hits everyone in front of you and hits much harder, so give that one a {SPELL:260285}."
- **Wat klopt:**
  - Raptor Swipe raakt alles voor je, binnen 15 yd (GEMETEN, tooltip 1262293).
  - Raptor Swipe met Tip of the Spear: Method plek 9 (GEMETEN). Het laatste punt geeft dan ook nog een extra Strike as One (GEMETEN, tooltip 1259019).
- **Wat fout is:**
  - "Every second one": fout, zie S4. 25% met het eerste punt, 100% met alle 4 (GEMETEN).
  - "At level 90": NIET GEMETEN.
  - "Hits much harder": op één doel is Raptor Swipe 280% Attack Power, Raptor Strike 393,25% (GEMETEN, tooltips). Met de punten in het midden krijgt Raptor Swipe +35% op het hoofddoel (GEMETEN). Dan zit hij ongeveer gelijk (AFGELEID). "Much harder" is op één doel dus niet waar. Hij wint wel omdat hij meer vijanden raakt.
- **Voorstel (Engels):**
  `{SPELL:186270} is where your Focus goes. Its last Survival talent has 4 points: with the first point it sometimes turns into {SPELL:1262293}, with all 4 it always does. {SPELL:1262293} hits everyone in front of you, so give it a {SPELL:260285}.`
- Niet in de quiz.

### WAOE — OK
"{SPELL:1261193} and {SPELL:259495} both hit in a cone, so stand where the cones cover the whole group. Each enemy a {SPELL:259495} hits, up to 5, takes 2 sec off {SPELL:1261193} ({SPELL:1262409} talent), so in a big group {SPELL:1261193} is ready much sooner."
- Klopt het? Ja.
  - Beide in een kegel (GEMETEN: Method voor Boomstick, tooltip voor Wildfire Bomb).
  - "2.0 sec for each enemy hit, up to 10 sec" (GEMETEN, tooltip 1262409). Dus tot 5 vijanden (AFGELEID).
- Noot: of de builds Lethal Calibration nemen kon ik NIET meten. De zin noemt het talent, dus dat is eerlijk.
- Niet in de quiz.

### TERMS — OK
"{SPELL:260285}: each {SPELL:259489} gives you 2 of these (1 without the {SPELL:1272154} talent). Your next attack uses one up and hits harder. You can hold 3 at most; any more are lost."
- Klopt het? Ja.
  - 1 per Kill Command, 1 extra met Primal Surge (GEMETEN, tooltip 1272154).
  - Maximaal 3 (GEMETEN, tooltip 260285). "Any more are lost" is AFGELEID.
  - Tip of the Spear heeft "Requires level 45" (GEMETEN). Onder level 45 heb je het dus niet. Voor een kaart op max level is dat geen probleem (AFGELEID).
- Niet in de quiz.
