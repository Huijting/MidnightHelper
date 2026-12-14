# Ronde A - speelkaart 66 Protection Paladin - patch 12.1.7 (interface 120107)

Gemaakt: 14 dec 2026. Alleen gelezen en gemeten. Geen code of locales veranderd.
Kaarttekst: `Locales/enUS.lua` regels 1923-1939. Instellingen: `Modules/PlayCards.lua` regels 76-85.
Huidige instellingen: `steps = 5, aoe = true, hero = 2`, `quizAnswer = { [1] = 375576, AOE = 31935 }`,
`source = "Icy Veins 12 Oct · Method 14 Oct · Wowhead 13 Oct 2026"`,
`why = { checked = "2026-11-09", interface = 120107, stampOnly = "2026-12-14" }`.
Het commentaar in de code zegt: stap 5 = Hand of Reckoning (keuze van Rob, 3 okt 2026).

## Legenda

- **GEMETEN**: ik heb het zelf gezien in een bron met naam en datum (gids, DB2-tabel of code).
- **AFGELEID**: ik heb het beredeneerd uit gemeten dingen. Niet zelf gezien.
- **NIET GEMETEN**: ik heb het niet kunnen controleren. Een lege zoekactie bewijst niets.

## Uitslag

| Sleutel | Uitslag | Kort |
|---|---|---|
| IDEA | OK | Holy Power opbouwen (max 5) en uitgeven aan Shield of the Righteous, dat je armor geeft. |
| S1 | OK | Avenging Wrath en Divine Toll bovenaan; Sentinel vervangt Avenging Wrath op dezelfde knop (DB2). |
| S2 | OK | Shield of the Righteous op 3-5 Holy Power, bijna altijd aan. |
| S3 | TWIJFEL (quiz) | Tekst klopt. Maar het quiz-antwoord is nu Hammer of the Righteous, de "of"-keuze. |
| S4 | TWIJFEL | "Throw Avenger's Shield whenever it is ready" botst met beide gidsen op één vijand. Vanguard en Consecration kloppen. |
| S5 | FOUT (quiz) | Tekst klopt grotendeels. Maar Hand of Reckoning staat 2x in de stap, dus de quiz vraagt Avenger's Shield. Robs keuze wordt nooit gevraagd. |
| AOE | OK | Icy Veins AoE: Avenger's Shield direct na Shield of the Righteous. |
| MISTAKE | OK | "Never cap out at 5 Holy Power"; de buff duurt maar 4,5 s. |
| HERO1 | OK | DB2: Divine Toll wordt na het drukken Hammer of Light. Beide gidsen: meteen drukken. |
| HERO2 | OK | DB2: Holy Bulwark en Sacred Weapon wisselen elkaar af. Method: 2 charges. Icy Veins: buiten Avenging Wrath. |
| W1 | OK | DB2: Hammer of Wrath tijdens Avenging Wrath; Divine Toll gooit Avenger's Shield en geeft Holy Power per geraakt doel. |
| W2 | OK | DB2: armor omhoog, geen GCD. Icy Veins: 4,5 s, "off the global cooldown". |
| W3 | OK | DB2: Blessed Hammer maakt de volgende klap zwakker; Hammer of the Righteous geeft Holy Power. |
| W4 | OK | DB2: Avenger's Shield springt en onderbreekt. Icy Veins: tier set 2pc werkt op vijanden in Consecration. |
| W5 | OK | DB2: Hand of Reckoning dwingt de aanval. Icy Veins: dreiging komt van schade. |
| WAOE | OK | DB2: Avenger's Shield springt naar extra vijanden. |
| TERMS | OK | Max 5, kost 3, Divine Toll 1 per doel. Judgment en Blessed Hammer "1" is niet exact gemeten. |

Totaal: **14 OK, 1 FOUT, 2 TWIJFEL** (17 sleutels).

Patch 12.1.7 en hotfixes: geen veranderingen voor Protection Paladin.
- GEMETEN, Method (2 dec 2026): "There are no changes for Protection Paladin in Patch 12.1.7."
- GEMETEN, Icy Veins overzicht (30 nov 2026): "there is no class tuning or balancing happening alongside 12.1.7".
- Blizzard hotfixpagina (2-11 dec 2026, gezien via zoekresultaat 12 dec): in het stuk dat ik zag stond niets over
  Paladin. Dat stuk was niet compleet (er stonden "..." in). Dus NIET volledig GEMETEN.

### Quiz (GetPlayCardQuiz)

| Stap | Antwoord nu | Uitslag | Waarom |
|---|---|---|---|
| S1 | 375576 Divine Toll | OK | quizAnswer [1]; staat 1x in de stap; de naam staat niet als los woord. |
| S2 | 53600 Shield of the Righteous | OK | Geen override, dus de laatste spell; staat 1x. |
| S3 | 53595 Hammer of the Righteous | TWIJFEL | Laatste spell = het "of"-alternatief. Zie hieronder. |
| S4 | 26573 Consecration | OK | Laatste spell; staat 1x. |
| S5 | 31935 Avenger's Shield (bedoeld: 62124) | FOUT | 62124 staat 2x. De code kiest dan de laatste andere spell die 1x staat: 31935. Zie hieronder. |
| AOE | 31935 Avenger's Shield | OK | quizAnswer AOE; staat 1x. |

Alle 12 spell-ids op de kaart bestaan in 12.1.7 met de juiste naam (GEMETEN, DB2 SpellName, build 12.1.7.71423):
53600 Shield of the Righteous, 31884 Avenging Wrath, 375576 Divine Toll, 389539 Sentinel, 275779 Judgment,
204019 Blessed Hammer, 53595 Hammer of the Righteous, 31935 Avenger's Shield, 26573 Consecration,
62124 Hand of Reckoning, 432472 Sacred Weapon, 1241288 Hammer of Wrath.

Gevolg van de FOUT in S5 (AFGELEID uit de code): Avenger's Shield wordt nu 2x gevraagd (S5 en AOE).
Hand of Reckoning wordt nooit gevraagd.

## Per FOUT en TWIJFEL

### S5 - FOUT (quiz)

- **Kaart zegt:** "On one enemy or a boss, you may start with {SPELL:62124}. On a pack, start with your AoE: {SPELL:26573} and {SPELL:31935}. When an enemy hits someone else, taunt it with {SPELL:62124}."
- **Wat de code doet (GEMETEN, `GetPlayCardQuiz`):** zonder quizAnswer is het antwoord de laatste {SPELL}: 62124.
  Maar 62124 staat 2x in de stap. Dan kiest de code de laatste andere spell die precies 1x staat: 31935.
  Het commentaar in `PlayCards.lua` zegt dat stap 5 Hand of Reckoning moet zijn (Robs keuze, 3 okt 2026).
- **De inhoud klopt wel:**
  - GEMETEN, Icy Veins (30 nov 2026), opener: "Pre-place Consecration if you are pulling the enemy to you ... and pull the enemy with Hand of Reckoning."
  - GEMETEN, Icy Veins (30 nov 2026): "Hand of Reckoning is your taunting ability. It only works on a single target and has an 8-second cooldown".
  - GEMETEN, Method (2 dec 2026), opener: "Consecration pre-pull, Blessed Hammers pre-pull, ... Avenging Wrath, Avenger's Shield". Method noemt geen Hand of Reckoning in de opener. "You may start with" past daarbij.
  - GEMETEN, DB2 Spell 62124: "forcing them to attack you and increasing the threat".
- **Voorstel (nieuwe zin):**
  > "On a pack, start with your AoE: {SPELL:26573} and {SPELL:31935}. On one enemy or a boss, you may start with your taunt, {SPELL:62124}. Use it again when an enemy hits someone else."
  - En zet `quizAnswer [5] = 62124` (extra veilig, ook als de volgorde later verandert).
  - Quizcheck (AFGELEID uit de regel): 62124 staat nu 1x en is de laatste spell. "Hand of Reckoning" staat niet als los woord. "taunt" is niet de spellnaam. 26573 en 31935 staan ook in S4 en AOE; dat is nu ook al zo.

### S3 - TWIJFEL (quiz)

- **Kaart zegt:** "{SPELL:275779} and {SPELL:204019} (or {SPELL:53595}, if you took that talent instead) on cooldown: they give Holy Power."
- **Tekst: klopt.**
  - GEMETEN, DB2 TraitNode 81469 (Type 2 = keuzeknoop): Blessed Hammer (entry 102430) en Hammer of the Righteous (entry 102431) zitten samen in één keuzeknoop.
  - GEMETEN, Method (2 dec 2026): "This resource can be generated by multiple short cooldown abilities like Judgment and Blessed Hammer".
  - GEMETEN, DB2 Spell 53595: "Generates $s2 Holy Power".
- **Quiz: zwak.** Zonder quizAnswer is het antwoord de laatste spell: 53595 Hammer of the Righteous, het "of"-alternatief.
  - Speler met Blessed Hammer op max level: kent 53595 niet, dus de stap wordt overgeslagen (skipUnknown). AFGELEID uit de code.
  - Speler onder max level: de vraag gaat over de knop die hij misschien niet gekozen heeft. AFGELEID.
- **Voorstel:** tekst laten staan. Zet `quizAnswer [3] = 275779` (Judgment).
  - Judgment staat 1x als {SPELL} in S3 en niet als los woord (GEMETEN in de kaarttekst).
  - 275779 staat in SpecializationSpells van spec 66, dus elke Prot Paladin kent hem (GEMETEN, DB2).
  - Andere optie: een lijst `{204019, 53595}`. Die wordt gelezen als de hamer die dit karakter kent. Mijn advies is Judgment, want die is er altijd.

### S4 - TWIJFEL

- **Kaart zegt:** "Throw {SPELL:31935} whenever it is ready. Vanguard lit up? Throw it right away, even before your Holy Power makers. Stand in your {SPELL:26573}; recast it when nothing else is ready."
- **Wat botst:** "whenever it is ready" zegt dat Avenger's Shield bovenaan staat. Op één vijand staat hij in beide gidsen lager.
  - GEMETEN, Icy Veins (30 nov 2026), Single Target: "7. Shield of the Righteous ... 8. Hammer of Wrath / Judgment 9. Blessed Hammer 10. Hammer of the Righteous 11. Avenger's Shield".
  - GEMETEN, Method (2 dec 2026), Templar: "5. Judgment/ Hammer Of Wrath ... 7. Avenger's Shield ... 9. Blessed Hammers". Lightsmith: "8. Judgment ... 10. Avenger's Shield 11. Hammer Of The Righteous/ Blessed Hammers".
  - De kaart zegt zelf bij AOE dat Avenger's Shield bij meer vijanden "moves up". Dat past niet bij "whenever it is ready" in S4. AFGELEID.
- **Wat klopt:**
  - Vanguard: GEMETEN, Icy Veins (30 nov 2026): "6. Avenger's Shield if Vanguard is active", boven Shield of the Righteous en Judgment. Method (2 dec 2026): "Avenger's Shield ... with a Glory Of The Vanguard proc" op plek 4.
  - Vanguard bestaat: GEMETEN, DB2 1267203 Glory of the Vanguard ("Judgment has a chance to grant you Vanguard") en buff 1268810 Vanguard. SpellActivationOverlay rij 4976 geeft een knop-gloed (geen schermplaatje). Dat het de Avenger's Shield-knop is: AFGELEID.
  - Consecration: GEMETEN, Icy Veins (30 nov 2026): "5. Consecration if you are not standing in it" en "15. Consecration if everything else is on cooldown to refresh the duration".
- **Voorstel (nieuwe zin):**
  > "Throw {SPELL:31935} when your Holy Power makers are on cooldown. Vanguard lit up? Throw it right away, even before them. Stand in your {SPELL:26573}; recast it when nothing else is ready."
  - Quizcheck (AFGELEID): antwoord blijft 26573 (laatste spell, 1x). 31935 staat 1x. Geen losse spellnamen.
  - Let op: dit volgt Icy Veins. Method zet Avenger's Shield boven de hamers, maar onder Judgment. Ronde B mag kiezen.

## Wat per OK gemeten

- **IDEA:** Icy Veins (30 nov 2026): "generate Holy Power that you can spend on Shield of the Righteous", "never cap out at 5 Holy Power", "increases your Armor". GEMETEN.
- **S1:** Icy Veins ST: "1. Avenging Wrath ... 3. Divine Toll". Method: Avenging Wrath "as close to on cooldown as possible". DB2 TraitDefinition 107471: 389539 Sentinel met OverridesSpellID 31884. Icy Veins: "Sentinel replaces Avenging Wrath". Alles GEMETEN.
- **S2:** Icy Veins: "Shield of the Righteous when you are between 3 and 5 Holy Power", "active nearly all of the time". Method: "Shield of the Righteous to prevent capping holy power". GEMETEN.
- **AOE:** Icy Veins AoE: "7. Shield of the Righteous ... 8. Avenger's Shield 9. Hammer of Wrath / Judgment". Method Lightsmith: "Avenger's Shield if there are 2 or more targets". GEMETEN.
- **MISTAKE:** Icy Veins: "never cap out at 5 Holy Power", "4.5-second buff". GEMETEN. "The big hits land" is AFGELEID (geen buff = minder armor).
- **HERO1:** DB2 Spell 427445 Light's Guidance: "$?a137028[Divine Toll][Wake of Ashes] is replaced with $@spellname427453 for $427441d after it is cast." GEMETEN. Icy Veins ST: "3. Divine Toll 4. Hammer of Light". Method Templar: "1. Hammer Of Light", "make sure you use procs within 20s". GEMETEN. Of de knop echt "oplicht" (gloed): NIET GEMETEN. Hij verandert wel van knop.
- **HERO2:** DB2 432459 Holy Bulwark "Becomes Sacred Weapon after use", 432472 "Becomes Holy Bulwark after use". GEMETEN. Method: "Holy Bulwark if you have 2 charges of Holy Armaments and are outside Avenging Wrath". Icy Veins: "Sacred Weapon if you do not have Avenging Wrath active". GEMETEN. De 2 charges zelf in DB2: NIET GEMETEN.
- **W1:** DB2 1241288: "During Avenging Wrath, Judgment is empowered into Hammer of Wrath". DB2 31884: damage omhoog. DB2 375576: Avenger's Shield "on up to $s1 targets", "$?c2[Generates $s5 Holy Power per target hit.]". GEMETEN. "Press it when Holy Power is low": AFGELEID; Method-opener zet Shield of the Righteous vlak voor Divine Toll.
- **W2:** DB2 53600: armor omhoog; SpellCooldowns StartRecoveryTime 0 (geen GCD). Icy Veins: "off the global cooldown". GEMETEN.
- **W3:** DB2 204019: "reducing the next damage they deal to you". DB2 53595: "Generates $s2 Holy Power". Method: Judgment en Blessed Hammer maken Holy Power. GEMETEN.
- **W4:** DB2 31935: "interrupting and silencing the non-Player target ... jumping to ${$x1-1} additional nearby enemies". Icy Veins: "2pc increases your chance to crit enemies inside your Consecration by 5%". GEMETEN.
- **W5:** DB2 62124: "forcing them to attack you". Icy Veins: "This is achieved through a function of damaging enemies". GEMETEN.
- **WAOE:** DB2 31935 springt naar extra vijanden. GEMETEN.
- **TERMS:** Icy Veins: SotR "costs 3 Holy Power". Max 5 en verlies erboven: Icy Veins "prevent wasted Holy Power". GEMETEN. Divine Toll 1 per geraakt doel: DB2 tekst GEMETEN; de waarde 1 staat in SpellEffect rij 1033601 (EffectIndex 4) in dezelfde kolom als de 5 doelen van rij 1002104. Die kolom-uitleg is AFGELEID. Judgment en Blessed Hammer "geven 1": de precieze waarde NIET GEMETEN.

## Nieuwe bronregel en stempel

- `source = "Icy Veins 30 Nov · Method 2 Dec 2026"`
  (Wowhead heb ik deze ronde niet gelezen. Ronde B mag hem toevoegen als hij hem leest.)
- `why = { checked = "2026-12-14", interface = 120107 }` (zonder `stampOnly`).
- Quiz: `quizAnswer = { [1] = 375576, [3] = 275779, [5] = 62124, AOE = 31935 }`.

## Notities voor ronde B

1. **S5 (FOUT):** controleer de nieuwe volgorde van de zinnen. Klopt de toon? En klopt de quiz na de wijziging (62124 1x)?
2. **S4 (TWIJFEL):** Icy Veins zet Avenger's Shield onder de hamers. Method zet hem erboven, maar onder Judgment. Kies welke gids leidt.
3. **S3 (quiz):** Judgment of een lijst `{204019, 53595}`?
4. **HERO1:** "lights up" is niet gemeten. DB2 zegt dat Divine Toll de knop Hammer of Light wordt. Misschien beter: "that button turns into Hammer of Light". De duur ($427441d) heb ik niet gemeten. Method zegt "within 20s".
5. **HERO2:** Method zegt ook: leg je eigen Sacred Weapon samen met Avenging Wrath, zeker tijdens Bloodlust (Blessing of the Forge). Dat botst een beetje met "press it when Avenging Wrath is not running". Icy Veins zegt precies wat de kaart zegt.
6. **DB2-raadsel:** SpellEffect heeft effect 332 op spell 1289890 "Holy Armaments" (met 432459 en 375576) en 1289922 "Holy Armament Override" (met 432472 en 375576). Hetzelfde patroon staat bij 1246643 "Hammer of Light" (427453 en 375576). Misschien kan Divine Toll ook in Holy Bulwark of Sacred Weapon veranderen. Ik weet niet wat het betekent. Beide gidsen noemen ze als losse knoppen. NIET GEMETEN.
7. **S2:** Icy Veins zegt in de tekst ook "avoid using Shield of the Righteous when at 3 Holy Power". De lijst zegt "between 3 and 5". De kaart volgt de lijst. Kleine nuance.
8. **TERMS:** de apex Glory of the Vanguard laat Avenger's Shield met Vanguard tot 3 Holy Power geven (Icy Veins). TERMS noemt dat niet. Niet fout, wel onvolledig.
9. **Hotfixes:** de Blizzard-hotfixpagina heb ik alleen als zoekresultaat gezien, niet helemaal.

## Bronnen

| Bron | Datum | Wat |
|---|---|---|
| Icy Veins, Protection Paladin Rotation (Panthea) | 30 nov 2026, "Reviewed for Patch 12.1.7" | Prioriteit ST en AoE, opener, SotR, taunt, tier set, apex, Avenging Wrath, Sentinel |
| Icy Veins, Protection Paladin Overview | 30 nov 2026 | Geen class-tuning in 12.1.7; Templar hangt aan Divine Toll; Eye of Tyr weg |
| Method, Protection Paladin Playstyle and Rotation (Tactyks) | 2 dec 2026, patch 12.1.7 | Templar- en Lightsmith-prioriteit, opener, 2 charges Holy Armaments |
| Method, Protection Paladin overview | 2 dec 2026 | "There are no changes for Protection Paladin in Patch 12.1.7" |
| Blizzard Hotfixes (2-11 dec 2026) | gezien via zoekresultaat, 12 dec 2026 | Geen Paladin-regel in het deel dat ik zag (niet compleet) |
| DB2 build 12.1.7.71423 | cache | SpellName, Spell, SpellEffect, SpellCooldowns, SpellActivationOverlay, SpecializationSpells, TraitDefinition, TraitNodeEntry, TraitNode |
| Code | 14 dec 2026 | `Locales/enUS.lua` r.1923-1939, `Modules/PlayCards.lua` r.76-85 en `GetPlayCardQuiz` |
| Wowhead | - | Niet gelezen deze ronde |
