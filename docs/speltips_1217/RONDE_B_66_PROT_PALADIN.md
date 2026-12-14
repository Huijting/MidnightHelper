# Ronde B - kaart 66 Protection Paladin (12.1.7)

Datum: 14 dec 2026. Onafhankelijke controle van ronde A.
Alleen gelezen en gemeten. Geen code of locales veranderd.

Woorden:
- GEMETEN = ik zag het zelf, in een bron met naam en datum.
- AFGELEID = ik heb het beredeneerd.
- NIET GEMETEN = ik heb het niet kunnen zien.

## Bronnen die ik zelf las

- **Icy Veins** (Panthea). "Last Updated: Nov 30, 2026". "Reviewed for Patch 12.1.7". Gelezen via Exa (WebFetch gaf 403).
- **Method** (Tactyks). "Patch 12.1.7, Last Updated: 2nd Dec, 2026". Citaat: "There are no changes for Protection Paladin in Patch 12.1.7."
- **Wowhead** (Pumps). "Updated: 2026/10/13". Dus ouder dan 12.1.7.
- **Blizzard "Hotfixes: December 11, 2026"** (dekt 2 t/m 11 dec). Geen paladin-regels. Alleen op 2 dec: "Fixed an issue where players were not gaining Parry or Dodge from their stats." (GEMETEN). 12 t/m 14 dec: NIET GEMETEN.
- **DB2 12.1.7.71423** (cache van gamedata, direct gelezen).
- **Code**: `Modules/PlayCards.lua` (quiz-logica r.632-761, kaart 66 r.76-85) en `Locales/enUS.lua` r.1923-1939.

## Hoe de quiz kiest (GEMETEN in PlayCards.lua)

- Is er een override in `quizAnswer`? Dan is dat het antwoord. Een lijst: de eerste die de speler kent.
- Geen override? Dan is het antwoord de LAATSTE {SPELL} van de stap.
- Kent de speler het antwoord niet (eigen spec, max level)? Dan valt de stap weg.
- Staat het antwoord 2 keer of vaker in de stap? Dan kiest de code de laatste ANDERE spell die maar 1 keer staat.
- De naam van het antwoord als los woord wordt ook weggelakt.
- Foute keuzes: de pool (S1-S5 en AOE) min de spells van deze stap. 3 keuzes.
- Pool van kaart 66: 31884, 375576, 389539, 53600, 275779, 204019, 53595, 31935, 26573, 62124.

---

## Punt 1 - S5 (quiz): BEVESTIGD, met een kleine wijziging

**Wat er nu mis is (GEMETEN in de code):**
- Nu staat {SPELL:62124} 2 keer in S5.
- Er is geen override voor [5]. De laatste {SPELL} is 62124, maar die staat 2 keer.
- Dan kiest de code de laatste andere spell die 1 keer staat: 31935 (Avenger's Shield).
- Dat is hetzelfde antwoord als de AOE-vraag. De kern van S5 (de taunt) wordt nooit gevraagd.

**Wat de gidsen zeggen:**
- Icy Veins (30 nov): "Pre-place Consecration ..., cast Blessed Hammer to generate 1 Holy Power and pull the enemy with Hand of Reckoning." (GEMETEN)
- Icy Veins: "Hand of Reckoning is your taunting ability ... 8-second cooldown ... 3 seconds". (GEMETEN)
- Wowhead (13 okt): "3. Hand of Reckoning on pull so no DPS/Healers get punched ... 5. Avenger's Shield". (GEMETEN)
- Method (2 dec): de opener noemt Hand of Reckoning NIET. (GEMETEN)
- Twee van de drie gidsen openen dus met de taunt. Daarom blijft "you may" goed. (AFGELEID)

**DB2 (GEMETEN):**
- 62124 heeft Effect 114 (taunt). Tekst: "forcing them to attack you".
- SkillLineAbility: ",,35967,800,62124,1,2,0,2,..." (ClassMask 2 = paladin, AcquireMethod 2). Dat het voor elke paladin is: AFGELEID.
- 62124 staat niet in SpecializationSpells. Hij hoort dus bij de class, niet bij één spec (AFGELEID).

**Kleine wijziging op A:**
- A schreef "Use it again when ...". Maar op een pack heb je nog niet getaunt. Dan klopt "again" niet. Ik haal "again" weg. (AFGELEID)

**Nieuwe zin S5:**

```
On a pack, start with your AoE: {SPELL:26573} and {SPELL:31935}. On one enemy or a boss, you may start with your taunt, {SPELL:62124}. Use it when an enemy hits someone else.
```

**Quiz-controle (AFGELEID uit de code):**
- 62124 staat 1 keer. Het woord "Hand of Reckoning" staat er niet los in.
- Override [5] = 62124. Antwoord = de taunt.
- Foute keuzes = pool min {26573, 31935, 62124}. Er blijven 7 over. Genoeg voor 3.

---

## Punt 2 - S4: ANDERS dan A

**Wat A voorstelde:** "Throw {SPELL:31935} when your Holy Power makers are on cooldown."

**Waarom dat niet goed past:**
De gidsen zetten Avenger's Shield ná Judgment, maar vaak vóór de hamers.
- Icy Veins ST: "6. Avenger's Shield if Vanguard is active ... 8. Hammer of Wrath / Judgment 9. Blessed Hammer 10. Hammer of the Righteous 11. Avenger's Shield". (GEMETEN). Hier staat AS na de hamers.
- Method Templar: "4. Avenger's Shield ... with a Glory Of The Vanguard proc 5. Judgment/Hammer Of Wrath 6. Blessed Hammer if Shake The Heavens is active 7. Avenger's Shield ... 9. Blessed Hammers". (GEMETEN). Hier staat AS VÓÓR de gewone Blessed Hammers.
- Method Lightsmith: "8. Judgment ... 10. Avenger's Shield 11. Hammer Of The Righteous/Blessed Hammers". (GEMETEN). Ook hier AS vóór de hamers.
- Wowhead Templar: "3. Judgment on cooldown ... 6. Cast Avenger's Shield on cooldown ... 8. Blessed Hammer/HotR". (GEMETEN). Ook AS vóór de hamers.
- Wowhead Lightsmith: "5. Avenger's Shield on cooldown 6. Judgment on cooldown". (GEMETEN). De enige lijst met AS vóór Judgment. Maar die is van 13 okt, ouder dan 12.1.7.

**Conclusie (AFGELEID):**
- "Na Judgment" klopt in 4 van de 5 lijsten.
- "Na alle Holy Power makers" klopt alleen in Icy Veins. Method en Wowhead zeggen het tegendeel.
- De oude tekst "whenever it is ready" botst met de tweede zin ("even before your Holy Power makers"). Die zin zegt juist dat AS normaal NA de makers komt.
- Icy Veins changelog 4 aug 2025: "Lowered the Rotational Priority of Avenger's Shield." (GEMETEN). Dus "whenever it is ready" is te sterk.

**De Vanguard-zin klopt (GEMETEN):**
- Icy Veins: #6 "Avenger's Shield if Vanguard is active" staat vóór #8 en #9.
- Method: #4 "with a Glory Of The Vanguard proc" staat vóór #5 Judgment.
- DB2: Vanguard 1268810 heeft een overlay-rij 4976 (de knop of het scherm licht op), duur 20 s.

**Nieuwe zin S4:**

```
Throw {SPELL:31935} when {SPELL:275779} is on cooldown. Vanguard lit up? Throw it right away, even before your Holy Power makers. Stand in your {SPELL:26573}; recast it when nothing else is ready.
```

**Quiz-controle (AFGELEID uit de code):**
- Geen override nodig. Antwoord = laatste {SPELL} = 26573. Die staat 1 keer. Dat is hetzelfde als nu.
- Foute keuzes = pool min {31935, 275779, 26573}. Er blijven 7 over.
- 275779 zit al in de pool (via S3). De pool verandert dus niet.

---

## Punt 3 - S3: [3] = 275779 BEVESTIGD

**DB2 (GEMETEN):**
- SpecializationSpells: ",5938,66,275779,20271,7". Judgment hoort bij spec 66.
- Spell 275779: "$?a315867[Generates $220637s1 Holy Power.]". Spell 220637 "Judgment": energize, base 1, misc 9 (rij 329035). Misc 9 = Holy Power (PowerType HOLY_POWER, enum 9). Dus Judgment geeft 1 Holy Power.
- SpecializationSpells: ",6515,66,315867,0,13". De passieve spell die dat aanzet hoort ook bij spec 66.

**Waarom 275779 en niet de lijst {204019, 53595} (AFGELEID uit de code):**
- Met 275779: Judgment staat 1 keer in S3. Het woord "Judgment" staat er niet los in. Elke Prot Paladin kent het. De stap valt nooit weg.
- Met de lijst {204019, 53595}: de code lakt alleen de eerste bekende hamer weg. De andere hamer blijft zichtbaar in de zin. Dat is een hint.
- Zonder override (nu): het antwoord is de laatste {SPELL} = 53595 (Hammer of the Righteous). Wie Blessed Hammer heeft gekozen, kent 53595 niet. Voor die speler valt S3 weg.

**Quizregel:** [3] = 275779.

---

## Punt 4 - Open punten

### S2 ("3 or more Holy Power: {SPELL:53600}. Keep it up almost all the time.") - OK
- Icy Veins lijst: "7. Shield of the Righteous when you are between 3 and 5 Holy Power". (GEMETEN)
- Wowhead: "4. SotR when you have 3-5 Holy Power ... Try not to cap". (GEMETEN)
- Icy Veins tekst: "aim to have it active nearly all of the time". (GEMETEN). Past bij "almost all the time".
- Icy Veins tekst zegt ook: "never cap out at 5 Holy Power ... avoid using Shield of the Righteous when at 3 Holy Power". (GEMETEN). Dat is een fijnere tip. Method zegt: "Shield of the Righteous to prevent capping holy power". (GEMETEN)
- Twee lijsten zeggen 3-5. De kaart hoeft niet te veranderen. Het "niet over 5" staat al in TERMS ("Anything above 5 is lost"). (AFGELEID)

### HERO1 ("after {SPELL:375576}, Hammer of Light lights up") - waarschijnlijk OK, deels AFGELEID
- Spell 427445 "Light's Guidance": "$?a137028[Divine Toll][Wake of Ashes] is replaced with $@spellname427453 for $427441d after it is cast. ... Costs 5 Holy Power." (GEMETEN)
- 427441 (de buff) heeft SpellMisc DurationIndex 18. SpellDuration 18 = 20000 ms = **20 seconden**. (GEMETEN)
- 427441 heeft aura 332 met base 427453 (knop wordt vervangen). (GEMETEN)
- SpellActivationOverlay rij 4398: SpellID 427441, IconHighlightSpellClassMask_0 536870912, OverlayFileDataID 0. Dat is een knop-gloed zonder plaatje op het scherm. (GEMETEN)
- WELKE knop gloeit: NIET GEMETEN. SpellClassOptions zit niet in de cache. Dat het de Divine Toll-knop is: AFGELEID.
- Of Light's Guidance voor elke Templar vast is (de eerste knoop): NIET GEMETEN door mij. Ronde A zegt OK.
- Method: "use procs within 20s". (GEMETEN). Past bij "Press it right away".

**Optioneel, alleen als je wilt dat alles GEMETEN is:**

```
Templar: after {SPELL:375576}, its button turns into Hammer of Light for 20 seconds. Press it right away.
```

Mijn advies: mag blijven zoals het is. Kies de nieuwe zin alleen als je "lights up" niet wilt laten staan zonder meting.

### HERO2 (Lightsmith, "Press it when {SPELL:31884} (or {SPELL:389539}) is not running") - OK, met kanttekening
- Icy Veins: "2. Sacred Weapon if you do not have Avenging Wrath active". (GEMETEN)
- Wowhead: "2. Sacred Weapon if you aren't inside Avenging Wrath". (GEMETEN)
- Method lijst: "9. Holy Bulwark if you have 2 charges of Holy Armaments and are outside Avenging Wrath". (GEMETEN)
- Method, bij Blessing of the Forge: je eigen Sacred Weapon samen met Avenging Wrath, "particularly during bloodlust". (GEMETEN)
- Dat is een uitzondering voor gevorderden. De kaart is voor de gewone speler. Niet veranderen. (AFGELEID)
- DB2: 432472 en 432459 hebben energize base 3. Onder welke voorwaarde: NIET GEMETEN.

### TERMS - OK
- Judgment geeft 1 Holy Power: GEMETEN (zie punt 3).
- Blessed Hammer 204019: "Generates $s2 Holy Power". Rij 818577: index 1, base 1, misc 9. GEMETEN = 1.
- Hammer of the Righteous 53595: rij 171314: index 1, base 1, misc 9. GEMETEN = 1.
- PowerType HOLY_POWER: MaxBasePower 3. (GEMETEN). Dat 5 het maximum is komt uit talenten. Icy Veins: "never cap out at 5 Holy Power". (GEMETEN)
- Divine Toll 375576 "1 for every enemy it hits": de energize-rij 1032593 heeft base 0. (GEMETEN). Ronde A leest het uit rij 1033601. Dat die kolom "1 per doel" betekent blijft AFGELEID.
- Avenger's Shield 31935: energize base 0 (rij 737804), ChainTargets 3 (rij 21607). (GEMETEN)
- De apex (Glory of the Vanguard) ontbreekt. Icy Veins: "Judgment has a chance to grant you Vanguard" en "Avenger's Shield generate up to 3 Holy Power". (GEMETEN). Dat maakt TERMS onvolledig, niet fout. Niet veranderen. (AFGELEID)

### Wowhead
- Gelezen (13 okt). Ouder dan 12.1.7. Method zegt dat 12.1.7 niets veranderde voor Prot. Dus Wowhead is waarschijnlijk nog bruikbaar. (AFGELEID)

### Hotfixes december
- 2 t/m 11 dec: geen paladin-regels. (GEMETEN)
- 12 t/m 14 dec: NIET GEMETEN.

---

## Eindadvies

### Sleutels die veranderen (enUS)

**PLAYCARD_66_S4**
```
Throw {SPELL:31935} when {SPELL:275779} is on cooldown. Vanguard lit up? Throw it right away, even before your Holy Power makers. Stand in your {SPELL:26573}; recast it when nothing else is ready.
```

**PLAYCARD_66_S5**
```
On a pack, start with your AoE: {SPELL:26573} and {SPELL:31935}. On one enemy or a boss, you may start with your taunt, {SPELL:62124}. Use it when an enemy hits someone else.
```

**PLAYCARD_66_HERO1** (optioneel)
```
Templar: after {SPELL:375576}, its button turns into Hammer of Light for 20 seconds. Press it right away.
```

De andere talen moeten S4 en S5 (en HERO1 als die verandert) ook bijwerken. Dat is werk voor de vertaler.

### quizAnswer

```lua
quizAnswer = { [1] = 375576, [3] = 275779, [5] = 62124, AOE = 31935 },
```

### Stempel

```lua
source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },
```

- Omdat de tekst verandert, gaat `stampOnly` weg. Dat dit de afspraak is: AFGELEID.

### Wat nog open is
1. Welke knop gloeit bij Hammer of Light (SpellClassOptions zit niet in de cache).
2. Hotfixes van 12 t/m 14 dec.
3. Wowhead is van 13 okt.
4. De voorwaarde voor energize 3 van Holy Armaments (432472, 432459).
5. Divine Toll "1 per doel" blijft AFGELEID (DB2 base 0).
