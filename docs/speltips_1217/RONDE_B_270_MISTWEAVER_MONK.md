# Ronde B - speelkaart 270 Mistweaver Monk (12.1.7)

Gedaan op 14 dec 2026. Tweede, losse controle van ronde A. Alleen gelezen. Geen code en geen locales veranderd.

## Uitslag

- Punt 1 (Mana Tea, MISTAKE): **BEVESTIGD.** Neem de tekst van A over.
- Punt 2 (Spinning Crane Kick in S5): **BEVESTIGD.** Voeg hem toe. Zet `quizAnswer[5] = 100784`.
- Punt 3 (Thunder Focus Tea in S3): **ANDERS (alleen nuance).** S3 blijft zoals hij is. De nieuwste gidsen zeggen Renewing Mist. Wowhead (13 okt) zegt in dungeons Rising Sun Kick. Dat is een ouder advies.
- Punt 4 (Celestial Conduit stopt): **BEVESTIGD.** Dit ontbrak echt. HERO1 krijgt een halve zin erbij.
- Punt 5 (3e lading Renewing Mist, Way of the Crane): **BEVESTIGD, met correctie.** De 3e lading komt van het talent Pool of Mists (173841). Way of the Crane is 388779. Geen tekst verandert.
- Punt 6 (bronregel): **BEVESTIGD.** Alle drie de datums heb ik zelf op de pagina gezien.
- Overige sleutels: geen fouten gevonden. Drie kleine stukjes heb ik niet kunnen meten (zie onderaan). Ze zijn niet fout, alleen niet gemeten.
- Er veranderen **3 sleutels**: MISTAKE, S5 en HERO1. Daarnaast verandert `quizAnswer` in PlayCards.lua.

Gebruikte bronnen:
- **DB2**: Blizzard-speldata, build 12.1.7.71423 (retail, 12 dec 2026). Gelezen via `tools/gamedata.py`.
- **IV**: Icy Veins, Mistweaver-gids. Bijgewerkt 30 nov 2026, voor 12.1.7. Gelezen via Exa.
- **Method**: Method-gids Mistweaver. Bijgewerkt 7 dec 2026.
- **WH**: Wowhead "Mistweaver Monk Rotation Guide", door Swirl. "Updated: 2026/10/13", Midnight Season 2. Gelezen via Exa op 14 dec.

---

## Punt 1 - MISTAKE: "drink it before you reach 20 stacks"

**Oordeel: BEVESTIGD.** Het voorstel van A klopt.

Wat er gemeten is:
- **GEMETEN (DB2):** De Mana Tea-stapels (spell 115867) hebben `CumulativeAura = 20`. Je kunt er dus niet meer dan 20 hebben.
- **GEMETEN (DB2):** Mana Tea (115294) zegt: "Consumes 1 stack of Mana Tea per $t1 sec to restore $s1 Mana."
- **GEMETEN (IV, 30 nov 2026):** In de raid-lijst en de M+-lijst staat allebei "Mana Tea if at 20 stacks".
- **GEMETEN (WH, 13 okt 2026):** In de raid-lijst staat "Mana Tea if at 20 stacks". In de tekst staat: "we must never overcap Mana Tea stacks".
- **GEMETEN (Method, 7 dec 2026):** "Make sure to use Mana Tea whenever there's time for it".

**AFGELEID:** De oude tekst "before you reach 20" zegt het niet goed. De echte fout is dat je op 20 blijft staan, want dan gaan nieuwe stapels verloren. De tekst van A zegt dat wel goed.

Nieuwe tekst:

`PLAYCARD_270_MISTAKE = "Forgetting {SPELL:115294}: drink it once it has 20 stacks. It cannot hold more, and you run out of Mana later."`

---

## Punt 2 - S5 mist Spinning Crane Kick bij 5+ vijanden

**Oordeel: BEVESTIGD.**

Wat er gemeten is:
- **GEMETEN (IV, 30 nov 2026):**
  - De M+-lijst heeft als stap 8: "Spinning Crane Kick if there are 5 or more enemies". Daarna komen Blackout Kick en Tiger Palm.
  - IV zegt ook: "The bulk of your healing is going to be done through Spinning Crane Kick via Way of the Crane".
- **GEMETEN (WH, 13 okt 2026):**
  - Zowel de M+-lijst als de raid-lijst met Chi-Ji heeft "Spinning Crane Kick at 5+ targets".
  - Er staat ook: "Five or more targets: Rising Sun Kick on cooldown > Spinning Crane Kick".
- **GEMETEN (Method, 7 dec 2026):** Method noemt SCK niet. Method zegt alleen: "Fill in any remaining time with Blackout Kick and Tiger Palm". Dat is geen tegenspraak, maar Method gaat er niet op in.
- **GEMETEN (DB2):** 101546 = Spinning Crane Kick.

Nieuwe tekst:

`PLAYCARD_270_S5 = "Nobody needs healing? {SPELL:100780} and {SPELL:100784} on the enemy: your hits heal friends a bit. 5 or more enemies in a dungeon? {SPELL:101546}."`

**Quiz (AFGELEID uit PlayCards.lua, regels 33-35 en 610-674):**
- Zonder override wordt het quizantwoord van S5 de laatste spell. Dat is dan 101546.
- Met `[5] = 100784` blijft de vraag hetzelfde als nu. 100784 staat maar één keer in S5, dus dat werkt.
- 101546 komt erbij in de pot met foute antwoorden. Dat is prima.

**Kanttekening (AFGELEID):** WH zet SCK op 5+ ook in de raid-lijst met Chi-Ji. De zin "in a dungeon" is dus iets te smal. Het blijft wel waar. Ik laat hem staan, want de kaart zegt overal "raid" of "dungeon" en IV noemt het in de M+-lijst.

---

## Punt 3 - S3: Thunder Focus Tea op Renewing Mist of op Rising Sun Kick?

**Oordeel: ANDERS (nuance). S3 blijft ongewijzigd.**

Wat de bronnen zeggen:
- **GEMETEN (IV, 30 nov 2026):**
  - "Most of your Thunder Focus Tea casts should be used on Renewing Mist".
  - De raid-lijst zegt "Thunder Focus Tea - (spent on Renewing Mist)".
  - Met Secret Infusion: meestal Renewing Mist (Haste). Rising Sun Kick (Versatility) gebruik je in momenten dat je jezelf moet verdedigen.
- **GEMETEN (Method, 7 dec 2026):**
  - Bij Conduit of the Celestials: "Use your Thunder Focus Tea whenever possible on Renewing Mist".
  - In de M+-opener met Chi-Ji: "Use Thunder Focus Tea with Enveloping Mist for the extra versatility from Secret Infusion".
- **GEMETEN (WH, 13 okt 2026):**
  - Raid met Yu'lon: "Thunder Focus Tea (empowering Renewing Mist)".
  - Raid met Chi-Ji en ook de M+-lijst: "Thunder Focus Tea (empowering Rising Sun Kick)".
  - Op Renewing Mist: "Increases the resulting Renewing Mist's duration by 10 seconds". Op Rising Sun Kick: "Reduces Rising Sun Kick's cooldown by 9 seconds".

**AFGELEID:**
- De twee nieuwste bronnen (IV 30 nov en Method 7 dec) zeggen allebei Renewing Mist.
- Wowhead is ouder (13 okt) en kiest in dungeons voor Rising Sun Kick.
- S3 is dus juist voor de meeste spelers. Voor een beginnerskaart is één simpele regel beter.
- Wil de bouwer toch iets toevoegen? Dan kan dit: `(dungeons: some guides use it on {SPELL:107428})`. Mijn advies is: niet doen. Het maakt de kaart drukker, en het is niet de consensus van de nieuwste bronnen.

---

## Punt 4 - HERO1 zegt niet dat Celestial Conduit stopt

**Oordeel: BEVESTIGD. Dit ontbrak echt.**

Wat er gemeten is:
- **GEMETEN (DB2):** Celestial Conduit (443028) zegt: "You may move while channeling, but casting other healing or damaging spells cancels this effect."
- **GEMETEN (DB2):** Unity Within (443591): "Celestial Conduit can be recast once during its duration to call upon all of the August Celestials at once".
- **GEMETEN (WH, 13 okt 2026):** "Activating Unity Within manually should only be done if your group is majorly injured during the channel of Celestial Conduit". Ook: "Hold healing procs (like Spiritfont, Strength of the Black Ox) for heavier incoming damage". Dat steunt "use it when damage comes".
- **GEMETEN (IV, 30 nov 2026):** Conduit of the Celestials heet daar "best choice" voor Raid en M+. Dat steunt "(best this season)".
- **GEMETEN (DB2):** Strength of the Black Ox:
  - 443112, effect 0 = -50. Dat is -50% cast time, dus "twice as fast" klopt.
  - 443113, effect 2 = 5. Dat zijn 5 bondgenoten met een schild, dus "shields 5 friends" klopt.
  - De beschrijving van 443110 noemt beide waarden: "cast time is reduced by $443112s1%" en "absorb shield to $443113s3 nearby allies".

**AFGELEID:** "You can walk while it runs" nodigt uit om intussen andere heals te drukken. Dat breekt het kanaal af. Daarom hoort de waarschuwing erbij.

Nieuwe tekst:

`PLAYCARD_270_HERO1 = "Conduit of the Celestials (best this season): {SPELL:443028} when the group takes damage. You can walk while it runs, but casting another heal or attack stops it. Got {SPELL:443112}? Your next {SPELL:124682} casts twice as fast and shields 5 friends: use it when damage comes."`

---

## Punt 5 - Waar komt de 3e lading Renewing Mist vandaan? Welk id heeft Way of the Crane?

**Oordeel: BEVESTIGD, met correctie van het id.**

Over de ladingen:
- **GEMETEN (DB2):** SpellCategory 1517 "Monk - Renewing Mist" heeft `MaxCharges = 2` en `ChargeRecoveryTime = 9000` (9 sec). Zonder talent heb je dus 2 ladingen.
- **GEMETEN (DB2):** Pool of Mists (173841) geeft +1 lading op categorie 1517 (aura 411).
  - Het is een talent. De keten is TraitDefinition 130763, dan TraitNodeEntry 125932, dan TraitNode 101127, in TraitTree 1000. Dat is dezelfde boom als Thunder Focus Tea en Rapid Diffusion.
  - Tekst: "Renewing Mist now has … charges and reduces the remaining cooldown of Rising Sun Kick…; Rising Sun Kick now reduces the remaining cooldown of Renewing Mist".
- **GEMETEN (DB2):** Mastery of Mist (281231) geeft ook +1. Maar het is geen TraitDefinition en geen SpecializationSpell, dus het is NIET GEMETEN waar die vandaan komt. Hij hoort waarschijnlijk niet bij het gewone spel. Dat is AFGELEID, niet bewezen.
- **GEMETEN (IV, 30 nov 2026):** IV noemt Pool of Mists bij het healen met Rising Sun Kick. De M+-lijst zegt "Renewing Mist if at 3 stacks".
- **GEMETEN (WH, 13 okt 2026):** "Every Enveloping Mist generates a Renewing Mist, which reduces Rising Sun Kick's cooldown through Pool of Mists."

Over Way of the Crane:
- **GEMETEN (DB2):** Way of the Crane = **388779**. Het is een TraitDefinition (106385 en 138787).
  - Tekst: Tiger Palm slaat twee keer, Blackout Kick raakt extra doelen, en Spinning Crane Kick healt bondgenoten in de buurt voor een % van de schade.
- 389325 en 389328 hebben dezelfde naam. Het zijn hulp-spells, gebruik ze NIET op de kaart.

Gevolg voor de kaart:
- S1 zegt "Don't let its charges sit full". Dat klopt met 2 en met 3 ladingen.
- Geen enkele tekst noemt een getal voor de ladingen. Er hoeft dus niets te veranderen.
- Way of the Crane staat nu niet op de kaart. Toevoegen hoeft niet.

---

## Punt 6 - Bronregel

**Oordeel: BEVESTIGD.** Zelf op de pagina gezien:
- IV: 30 nov 2026.
- Method: 7 dec 2026.
- WH: "Updated: 2026/10/13".

Nieuwe regel in PlayCards.lua:

`source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026",`

**AFGELEID:** Het veld `why.checked` (nu "2026-11-09") mag de bouwer op 2026-12-14 zetten. De W-teksten zijn in deze ronde opnieuw tegen de bronnen gelegd. Dit is de keuze van de bouwer.

---

## Overige sleutels (wat A misschien miste)

Geen fouten gevonden. Per sleutel:

- **IDEA, EASY, TERMS en W1:**
  - Renewing Mist springt door naar een andere gewonde, en Vivify healt iedereen met een mist.
  - Dat is in ronde A en in de vorige ronde nagekeken. Ik heb niets gezien dat het tegenspreekt.
  - WH 13 okt noemt "Invigorating Mists" en "Mistline" als de Vivify-koppeling. Dat is AFGELEID akkoord.
- **S2 en W2:**
  - Rising Mist (274909) zit in de keuze-node 101117 samen met 387991. Daarom past "with the talent" (GEMETEN, DB2).
  - Rushing Wind Kick (467307) als raid-build klopt. Method zegt RWK meer in raid, RSK meer in M+ (GEMETEN, Method 7 dec).
  - Wat ik niet heb gemeten, staat bij "Niet gemeten" hieronder.
- **S4 en W4:**
  - Life Cocoon gaat buiten de global cooldown om, en heals over time doen 50% meer (GEMETEN, IV 30 nov).
  - Sheilun's Gift in dungeons: WH zet het bovenaan de M+-lijst, "to keep someone alive" (GEMETEN, WH 13 okt).
- **W3:**
  - Thunder Focus Tea staat niet op de global cooldown (GEMETEN, IV 30 nov).
  - Renewing Mist +10 sec (GEMETEN, WH 13 okt en IV 30 nov).
- **W5:**
  - De kicks healen gewonde bondgenoten voor een deel van de schade. Dat staat in Ancient Teachings 388023: "heal up to $s2 injured allies … for $s1% of the damage done" (GEMETEN, DB2). WH: "Ancient Teachings ... splits its total healing evenly between (up to 5) injured allies".
  - Wat ik niet heb gemeten, staat bij "Niet gemeten" hieronder.
- **AOE en WAOE:**
  - Yu'lon in raid, Chi-Ji in M+ (GEMETEN, Method 7 dec).
  - Revival haalt Magic, Disease en Poison weg. Neem Restoral als die dispel een wipe zou geven (GEMETEN, IV 30 nov).
  - Chi-Ji healt via Gust of Mists als je Blackout Kick, Rising Sun Kick of Spinning Crane Kick gebruikt (GEMETEN, WH 13 okt). Dat steunt "only heals while you keep kicking".
- **HERO2:**
  - Master of Harmony: "press Thunder Focus Tea to proc Aspect Of Harmony" (GEMETEN, Method 7 dec).
  - WH 13 okt: in de vitality-periode activeert Tiger Palm de heal via Harmonic Surge. Ook: "Sheilun's Gift Vivify or other abilities during Aspect of Harmony withdraw" (GEMETEN).
  - "Press Tiger Palm or Vivify right after" past daarbij (AFGELEID). Letterlijk staat dit niet in één zin in een bron (NIET GEMETEN als exacte zin).

**Niet gemeten (niet fout, alleen niet bewezen in deze ronde):**
- W2: "up to twice their normal length".
- W5: "the first two cost no Mana".
- W5: "Tiger Palm makes your next Blackout Kick strike extra times".
- W5: "Blackout Kick can make Rising Sun Kick ready again".
- HERO2: de exacte zin "right after it".

---

## Definitieve enUS-teksten (alleen wat verandert)

```lua
PLAYCARD_270_S5 = "Nobody needs healing? {SPELL:100780} and {SPELL:100784} on the enemy: your hits heal friends a bit. 5 or more enemies in a dungeon? {SPELL:101546}.",
PLAYCARD_270_MISTAKE = "Forgetting {SPELL:115294}: drink it once it has 20 stacks. It cannot hold more, and you run out of Mana later.",
PLAYCARD_270_HERO1 = "Conduit of the Celestials (best this season): {SPELL:443028} when the group takes damage. You can walk while it runs, but casting another heal or attack stops it. Got {SPELL:443112}? Your next {SPELL:124682} casts twice as fast and shields 5 friends: use it when damage comes.",
```

Ongewijzigd:
- IDEA, EASY, S1, S2, S3, S4, AOE, HERO2.
- W1 t/m W5, WAOE en TERMS.

## quizAnswer (PlayCards.lua, [270])

```lua
quizAnswer = { [2] = 107428, [3] = 116680, [5] = 100784, AOE = 115310 },
source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026",
```

Waarom (AFGELEID uit de quizregel in PlayCards.lua):
- **S1:** maar één spell (115151). Geen override nodig.
- **S2:** de laatste spell is 274909 (een talent). Daarom blijft `[2] = 107428`.
- **S3:** de laatste spell is 115151. Daarom blijft `[3] = 116680`, zodat de vraag over Thunder Focus Tea gaat.
- **S4:** de laatste is 116849, en die staat er maar één keer in. Geen override nodig.
- **S5:** nieuw `[5] = 100784`. Anders wordt het antwoord 101546.
- **AOE:** blijft 115310.

## Voor de bouwer

- Na de enUS-wijziging moeten de 3 sleutels in alle andere talen opnieuw vertaald worden:
  - Voor de spellnamen geldt de clientnaam. In nl schrijf je "spells".
  - De `{SPELL:id}`-tokens moeten gelijk blijven.
- Draai daarna `check_drift.py`.
- Class-teksten gaan pas naar spelers na een schone class_check en een controleronde.
