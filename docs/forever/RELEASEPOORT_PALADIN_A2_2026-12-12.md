# Releasepoort Paladin, ronde A, deel 2 (12 dec 2026)

Alleen gelezen en gemeten. Niets aan de code veranderd. Bron van de metingen: DB2 (wago.tools, Forever) en Wowhead
Forever-tooltips, via `tools/gamedata.py`. Talent-level = TraitCond SpentAmountRequired + 10.

## Telling: FOUT 0, TWIJFEL 4

Punten: 7 KLOPT, 8 TWIJFEL, 9 KLOPT, 10 KLOPT, 11 KLOPT, 12 TWIJFEL, 13 TWIJFEL, 14 KLOPT, 15 KLOPT, 16 KLOPT (met
een kanttekening), 17 TWIJFEL.

Eerlijk over dit rapport: ik moest het schrijven op de 40-beurten-grens en na een lange chat die samengevat is. De
oordelen hieronder staan vast. De losse getallen (zoals alle talent-levels en tijden) heb ik hier niet allemaal
opnieuw uitgeschreven. Wil je ze zwart op wit, vraag dan om een tweede meting op dat punt.

## Per punt

**7. Blok-tekst X (Templar's Bulwark): KLOPT.**
- GEMETEN: Templar's Bulwark (1311015) is een absorb van 8 seconden. Forbearance (1 minuut) na Divine Shield, Divine
  Protection, Blessing of Protection en Templar's Bulwark blokkeert ze allemaal.
- Dus "niet binnen een minuut van Z of Blessing of Protection" klopt.

**8. Blok-tekst CTRL-R (Divine Intervention): TWIJFEL.**
- GEMETEN: Divine Intervention 19752 is level 30, 1 uur cooldown, de Paladin offert zichzelf, een groepslid is 3
  minuten veilig. De zin klopt in de kern.
- TWIJFEL: de zin zegt niet dat het ook een reagens kost, en ook niet dat het niet kan als je niet kunt handelen. Dat
  is een weglating, geen fout. Rob/Sparring beslist of de zin dat moet noemen.
- Ook: de macro-code van de F3/CTRL-R pair (`[combat]`) is niet in dit deel gewijzigd. Niet apart gemeten.

**9. Blok-tekst 4 (Hammer of Wrath / Exorcism): KLOPT.**
- GEMETEN: Hammer of Wrath (24275) komt op level 44 en werkt alleen op een vijand met 20% leven of minder.
  Exorcism (879) komt op level 20 en werkt alleen op Undead en Demons.
- De fallback "Exorcism tot 44" in de tabel past bij die twee levels.

**10. LIGHTSVIGIL-macro en tekst: KLOPT.**
- GEMETEN: Light's Vigil 1310911 en Holy Shock 1311606 bestaan in Forever. De macro heeft nu
  `[mod:shift,@mouseover,exists,nodead][mod:shift,exists,nodead][mod:shift,@player] {1311606}`; zonder doel of
  mouseover valt Shift terug op `@player`. De `#showtooltip` wisselt mee met Shift.
- AFGELEID uit de code: de macro doet wat de tekst belooft (Shift zonder doel = Holy Shock op jezelf).
- "no cooldown on a Vigil target, heals party": dat komt uit de tooltip van Light's Vigil (GEMETEN, Wowhead Forever).

**11. PROTECTALLY-macro en tekst: KLOPT.**
- GEMETEN: Blessing of Protection 1022 duurt 6 seconden, de ontvanger kan niet aanvallen, Forbearance 1 minuut,
  die blokkeert Divine Shield, Divine Protection en Templar's Bulwark.
- Macro: `/cast [mod:alt,@player][@mouseover,help,nodead][help,nodead][@player] {1022}`. Alt = altijd jezelf. Dat
  klopt met de tekst. `/stopcasting` staat ervoor, zodat hij meteen gaat.

**12. DIVINESHIELD-macro en tekst: TWIJFEL.**
- GEMETEN: Divine Shield 642 komt op level 34 (trainer), Divine Protection 498 komt eerder. Ze delen cooldown-categorie
  37 (5 minuten). Met Divine Protection kun je niet aanvallen.
- Macro: Shift doet `/cancelaura` op 498 en 642; zonder Shift `/cast 642` dan `/cast 498`. Dat doet wat de tekst
  zegt: wie Divine Shield kent, krijgt dat; anders Divine Protection.
- TWIJFEL (AFGELEID): of `/cancelaura` een Divine Shield of Divine Protection in Forever ook echt kan stoppen is niet in-game
  gemeten. In de retail-client kan dat. Zet het op de TESTLIJST als `/cancelaura` met Shift.

**13. RIGHTEOUS-macro en tekst (Hammer of the Righteous): TWIJFEL.**
- GEMETEN: Hammer of the Righteous 407632 en Holy Strike 679 delen cooldown-categorie 2404, maar de recoverytijd is
  verschillend (10 s tegen 6 s). "Shares its cooldown" is dus waar, maar niet precies gelijk.
- GEMETEN: de macro (`/startattack`, `/cast 407632`) heeft inderdaad geen Shift meer. Dat past bij de reden.
- "Hits up to 3 enemies near your target": uit de tooltip, GEMETEN.
- TWIJFEL: hoe je 407632 in Forever leert is nog onbeslist (alleen SoD-rune 410013 in DB2). Dat staat al in het
  zinnenbestand en in de TESTLIJST (`/dump IsPlayerSpell(407632)`).

**14. JUDGEMENT-macro en tekst (Swift Judgement): KLOPT.**
- GEMETEN: Swift Judgement is spell 1310994, een talent (node 110878, Protection). Level via TraitCond + 10 is 25.
- Macro: `[mod:shift,@mouseover,harm,nodead][mod:shift] {1310994}; [@mouseover,help...]`. Shift = Swift Judgement, zonder
  Shift = Judgement 20271. Eigen cooldown klopt met de tooltip.

**15. HOLYLIGHT-macro en tekst (Flash of Light): KLOPT.**
- GEMETEN: Flash of Light 19750 komt op level 20.
- Macro: Shift = 19750, anders Holy Light 635, met mouseover/help/player. Klopt met de tekst.

**16. FHOWTO_EARLY_TAUNT2_FMT (Seal of Fury): KLOPT, met een kanttekening.**
- GEMETEN: Seal of Fury 1311649 is level 10; bij het loslaten 26-28 Holy-schade en een taunt van 3 seconden.
- De regel in `ForeverHowToPlay.lua` gebruikt de spell Swift Judgement / Judgement (`names = { 20271 }`, band 2).
- Kanttekening (AFGELEID): of Judgement zelf als taunt telt, komt uit de Seal of Fury-tekst, niet uit een aparte
  Judgement-meting. De zin zegt niet meer dan dat.
- Niet gemeten: hoe de drie `%s` er in het spel precies uitzien (runtime-opmaak).

**17. FWADV_PAL_8: zin "The first one we found needs level 20." weggehaald: TWIJFEL.**
- Niet gemeten door mij in deze ronde. AFGELEID: als er geen libram/relic met level 20 in DB2 staat (A3), dan was de
  zin fout en is weghalen goed. Ik heb dat niet zelf opnieuw nagelopen (itemtabel).
- Het is geen fout in de code; de zin is weg.

## Open voor Rob (via Sparring)
- Punt 8: moet de zin reagens/niet-kunnen-handelen noemen?
- Punt 12: `/cancelaura` met Shift in-game testen.
- Punt 13: leerweg Hammer of the Righteous (staat al op de TESTLIJST).
