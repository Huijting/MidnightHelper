# Ronde A - speelkaart Holy Paladin (specID 65) tegen 12.1.7

Gemaakt: 14 dec 2026, ronde A (mh-research-a). Alleen gelezen: `Locales/enUS.lua` regels 2014-2029 en
`Modules/PlayCards.lua` regels 113-120. Er is geen code of locale veranderd.

## Uitslag in het kort

- **OK: 13** (IDEA, S1, S2, S3, S4, AOE, MISTAKE, W1, W2, W3, W4, WAOE, TERMS)
- **FOUT: 1** (HERO1)
- **TWIJFEL: 1** (HERO2)
- Extra, niet gevraagd: EASY heeft een kleine twijfel over "cheap" en "expensive" (zie onderaan).
- quizAnswer `{ [2] = 19750, [3] = 85673, AOE = 200025 }` hoeft niet te veranderen (AFGELEID, zie S3).

## Bronnen (allemaal op 14 dec 2026 opgehaald)

| Bron | URL | Datum op de pagina | Patch |
|---|---|---|---|
| Icy Veins rotatie | https://www.icy-veins.com/wow/holy-paladin-pve-healing-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | 12.1.7 |
| Icy Veins talenten | https://www.icy-veins.com/wow/holy-paladin-pve-healing-spec-builds-talents | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Added two new Omnium powers for Patch 12.1.7", "12 Oct. 2026: Lightsmith Mythic+ build updated" | 12.1.7 |
| Method rotatie | https://www.method.gg/guides/holy-paladin/playstyle-and-rotation | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" | 12.1.7 |
| Method talenten | https://www.method.gg/guides/holy-paladin/talents | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" | 12.1.7 |
| Wowhead rotatie | https://www.wowhead.com/guide/classes/paladin/holy/rotation-cooldowns-pve-healer | "Updated: 2026/10/24" | vóór 12.1.7 (ouder dan de andere twee) |
| Spell-tooltips | https://nether.wowhead.com/tooltip/spell/&lt;id&gt; | opgehaald 14 dec 2026, live-versie (build niet vermeld) | live |
| Wowhead spellpagina 1289728 | https://www.wowhead.com/spell=1289728/holy-armaments | opgehaald 14 dec 2026 | live |

`tools/_probe.py` is NIET gebruikt (zoals gevraagd).

## Spell-ID's: bestaan ze en kloppen de namen?

Alle ID's opgehaald via nether.wowhead.com tooltip op 14 dec 2026. Status: GEMETEN.

| ID | Naam in tooltip | Wat de tooltip zegt (kort) |
|---|---|---|
| 20473 | Holy Shock | 6 sec cooldown, "Generates 1 Holy Power." |
| 85673 | Word of Glory | kost 3 Holy Power |
| 156322 | Eternal Flame | "Talent", kost 3 Holy Power, grote heal plus heal over 16 sec |
| 19750 | Flash of Light | 1.5 sec cast, 10% van base mana, "[Tower of Radiance: Generates 1 Holy Power.]" |
| 82326 | Holy Light | 2 sec cast, 7% van base mana, "A powerful but expensive spell", "[Tower of Radiance: Generates 1 Holy Power.]" |
| 275773 | Judgment | 11 sec cooldown, "[Judgment: Generates 1 Holy Power.]" |
| 415091 | Shield of the Righteous | kost 3 Holy Power, melee range, "reducing the cooldown of Holy Shock by 2.0 sec and granting 4500 mana" |
| 375576 | Divine Toll | Holy: "Instantly cast Holy Shock ... on up to 5 targets within 30 yds", 1 min cooldown |
| 31884 | Avenging Wrath | Holy: +20% damage, healing en crit, 20 sec, 2 min cooldown |
| 200025 | Beacon of Virtue | "Apply a Beacon of Light to your target and 4 injured allies within 30 yds for 9 sec. All affected allies will be healed for 10% of the amount of your other healing done." 15 sec cooldown |
| 85222 | Light of Dawn | kost 3 Holy Power, heelt "up to 5 injured allies" rond jou |
| 431377 | Dawnlight | "Casting Holy Prism or Divine Toll causes your next 2 Holy Power spending abilities to apply Dawnlight" |
| 1289728 | Holy Armaments | passief talent ("Passive spell", "Aura is hidden"); tooltip toont alleen de Sacred Weapon-tekst met "Becomes Holy Bulwark after use. Generates 3 Holy Power." |
| 432459 | Holy Bulwark | 2 charges, 1 min recharge, "Becomes Sacred Weapon after use. Generates 3 Holy Power." |
| 432472 | Sacred Weapon | 2 charges, "Becomes Holy Bulwark after use. [Holy: Generates 3 Holy Power.]" |
| 53576 | Infusion of Light | Talent: "Your Holy Shocks have a 10% chance to empower your next spell cast: Flash of Light: healing increased by 200% and becomes instant cast. Judgment: ... generates 1 additional Holy Power." |
| 54149 | Infusion of Light (buff) | "15 seconds remaining" (niet in de tekst, wel in het PlayCards-commentaar) |

"Inflorescence of the Sunwell" staat als losse naam in W2 (geen `{SPELL:}`). Naam en werking GEMETEN in Method
talenten (2 dec 2026): "Inflorescence Of The Sunwell - This is a key talent in caster builds that gives you an extra
stack of Infusion Of Light". Het ID is NIET GEMETEN (niet nodig voor de tekst).

## Per key

### PLAYCARD_65_IDEA - OK
Tekst: "Build Holy Power with {SPELL:20473}, then spend it on big heals. Never sit on 5 Holy Power."
- GEMETEN, Method rotatie (2 dec 2026): "We use Holy Power-generating abilities like Holy Shock, Judgment, and Flash Of
  Light to accumulate Holy Power and then spend it on Light Of Dawn, Word Of Glory, and Shield Of The Righteous."
- GEMETEN, Icy Veins rotatie (30 nov 2026): "Never waste Holy Power — if you are at 5 or about to cap, spend it."
- GEMETEN, Wowhead rotatie (24 okt 2026): "Never cast a Holy Power generator if you are already at 5 Holy Power."
- AFGELEID: klopt met alle drie.

### PLAYCARD_65_S1 - OK
Tekst: "{SPELL:375576} (not with Lightsmith) and {SPELL:31884} whenever they are ready. {SPELL:375576} fills your Holy
Power at once."
- GEMETEN, Icy Veins rotatie (30 nov 2026): "Keep Divine Toll on cooldown as much as possible."; Avenging Wrath: "use
  this cooldown as often as possible".
- GEMETEN, Method rotatie (2 dec 2026): Avenging Wrath "You basically want to use it on cooldown"; Divine Toll
  "generates a full bar of Holy Power. In most situations you want to keep it on cooldown."
- GEMETEN, Icy Veins rotatie: Lightsmith vervangt Divine Toll en Holy Prism door Holy Armaments ("When playing
  Lightsmith, you will have these replaces by Holy Armaments").
- GEMETEN, tooltip 375576: Holy Shock op tot 5 doelen; elke Holy Shock geeft 1 Holy Power (tooltip 20473).
- AFGELEID: "(not with Lightsmith)" en "fills your Holy Power at once" kloppen.
- Kleine nuance (Wowhead 24 okt 2026, GEMETEN): "only be using Divine Toll with 2 or fewer Holy Power". Dat staat al in
  W1 ("use it when the bar is low"). Geen wijziging nodig.

### PLAYCARD_65_S2 - OK
Tekst: Flash of Light met Infusion of Light, 15 seconden, instant en veel sterker, daarna weer Holy Shock.
- GEMETEN, tooltip 53576: 10% kans per Holy Shock; Flash of Light "+200%" en "becomes instant cast".
- GEMETEN, tooltip 54149: "15 seconds remaining" (de 15 s klopt nog).
- GEMETEN, Method rotatie (2 dec 2026) prioriteit: "3. Consume Infusion Of Light proc with Flash Of Light 4. Holy Shock".
- GEMETEN, Wowhead (24 okt 2026): "It is important to spend the procs before casting more Holy Shock which can generate
  new ones."
- Nuance, GEMETEN, Icy Veins rotatie (30 nov 2026): "Consume Infusion of Light with Flash of Light. If no healing is
  needed consume with Judgment." De kaart noemt Judgment hier niet. Dat is geen fout; S2 gaat over healen.
- quizAnswer [2] = 19750 blijft goed (AFGELEID).

### PLAYCARD_65_S3 - OK (het speciale punt)
Tekst: "Spend Holy Power on {SPELL:85673} (with Herald of the Sun: {SPELL:156322}) on the friend lowest on health. At 5
Holy Power, spend it right away."

Vraag: Word of Glory of Eternal Flame? Is Eternal Flame een talent dat Word of Glory vervangt?
- GEMETEN, Method talenten (2 dec 2026), onder Herald of the Sun: "Eternal Flame - this ability will replace your Word
  Of Glory." Dus ja: Eternal Flame is een Herald of the Sun hero-talent en het vervangt Word of Glory.
- GEMETEN, tooltip 156322: het woord "Talent" staat erbij. De tooltip zegt zelf niet dat hij Word of Glory vervangt.
- GEMETEN, Icy Veins rotatie (30 nov 2026): "spending it on Light of Dawn or Word of Glory (Eternal Flame when Herald of
  the Sun)".
- GEMETEN, Method rotatie (2 dec 2026): "Holy Power should mostly be spent on Eternal Flame (both in Raid and M+),
  unless you don't have any good targets and it would significantly overheal, in which case you can spend it on Light
  Of Dawn."
- GEMETEN, Wowhead (24 okt 2026): "In both Mythic+ and Raids, Word of Glory Eternal Flame is the best Holy Power
  spender." (De pagina toont Word of Glory of Eternal Flame, afhankelijk van je talenten.)
- AFGELEID: de zin klopt. Word of Glory is het gewone knopje; met Herald of the Sun wordt dat Eternal Flame.

**Advies voor de zin:** laten staan, het is juist. Beide 12.1.7-gidsen raden nu Herald of the Sun aan voor raid én M+
(zie HERO1). De meeste spelers op max level zien dus Eternal Flame. Wil de bouwchat dat beter laten aansluiten, dan
kan de volgorde om (optioneel, geen fout):

> "Spend Holy Power on {SPELL:156322} (with Lightsmith: {SPELL:85673}) on the friend lowest on health. At 5 Holy Power,
> spend it right away."

- quizAnswer [3] = 85673 hoeft niet te veranderen: Word of Glory is het basisknopje en blijft juist (AFGELEID).
  Of de quiz ook 156322 moet goedrekenen voor Herald-spelers kan ik niet zeggen: ik heb niet gelezen hoe de quiz werkt
  (alleen regels 113-120). Dat is een vraag voor de bouwchat.

### PLAYCARD_65_S4 - OK
Tekst: "Nobody needs healing? {SPELL:275773} on the enemy for Holy Power, then {SPELL:415091} up close: damage and some
Mana back."
- GEMETEN, Method rotatie (2 dec 2026): "If you don't need healing at all, spend Holy Power on Shield Of The Righteous
  to deal damage. This will also restore 1.5% of your mana".
- GEMETEN, Icy Veins rotatie (30 nov 2026): "When no healing is needed, you can consume Holy Power on Shield of the
  Righteous to regen small amounts of mana."
- GEMETEN, tooltip 415091: melee range, "granting 4500 mana". Tooltip 275773: "Generates 1 Holy Power."
- Nuance, GEMETEN, Icy Veins rotatie: "it can often be wise as a beginner player to only cast Shield of the Righteous
  when you have 4-5 Holy Power" (in M+). Optioneel, geen fout.

### PLAYCARD_65_AOE - OK
Tekst: Beacon of Virtue als de schade valt, dan Divine Toll (niet met Lightsmith); Light of Dawn als Word of Glory
zou overhealen.
- GEMETEN, Icy Veins rotatie (30 nov 2026): "Cast Beacon of Virtue right as damage hits."
- GEMETEN, Method rotatie (2 dec 2026): "Use Beacon Of Virtue as close to on cooldown as possible, while still trying
  to line it up with incoming damage."; "Use Divine Toll while Beacon of Virtue is active... It also fills your Holy
  Power bar".
- GEMETEN, Icy Veins FAQ: Eternal Flame is de beste spender, "The exception to this is when Eternal Flame will overheal
  and in those situations you can instead cast Light of Dawn."
- GEMETEN, Method talenten (2 dec 2026): raid-build "Beacon of Virtue Recommended"; de M+-build gebruikt standaard
  Beacon of Faith ("I've opted for Beacon Of Faith as the default choice"). De kaart zegt "if you took", dus dat klopt.
- quizAnswer AOE = 200025 blijft goed (AFGELEID).

### PLAYCARD_65_MISTAKE - OK
Tekst: "{SPELL:375576} (not with Lightsmith) with an enemy targeted: it hits enemies instead of healing your friends."
- GEMETEN, Icy Veins rotatie (30 nov 2026): Divine Toll "casts 5 Holy Shocks... If you are targetting an enemy, then it
  will prioritize casting the 5 Holy Shocks on enemies... you need to make sure that you are casting the ability at an
  ally".
- GEMETEN, Wowhead (24 okt 2026): "Divine Toll should be used on an ally when you want it to heal, and on an enemy
  when you want to deal damage".

### PLAYCARD_65_HERO1 - FOUT
Tekst nu: "Herald of the Sun (best in raid; in M+ many pick Lightsmith): {SPELL:85673} becomes {SPELL:156322}. Press
{SPELL:375576} on cooldown: it gives {SPELL:431377}."

Wat niet meer klopt: het stukje "in M+ many pick Lightsmith". Beide 12.1.7-gidsen raden Herald of the Sun nu ook in M+
aan.
- GEMETEN, Icy Veins talenten (30 nov 2026): "Mythic+ - In Mythic+ you have a much more competitive choice with
  Lightsmith offering a bit higher damage but lacking the reliable healing that Herald of the Sun can provide. For that
  reason, we advise players to play Herald of the Sun builds."
- GEMETEN, Icy Veins talenten (30 nov 2026), Hero Talents: "Herald of the Sun tends to be the stronger choice for both
  raiding and Mythic+."
- GEMETEN, Method talenten (2 dec 2026): "While Herald of the Sun is recommended for M+, this build is also viable as
  Lightsmith."
- Let op: "many pick" gaat over hoeveel spelers iets kiezen. Dat is NIET GEMETEN (geen logs of Archon bekeken). Maar
  de zin wekt de indruk dat Lightsmith de gangbare M+-keuze is, en dat botst met het advies van beide gidsen.
- De rest van de zin klopt:
  - GEMETEN, Method talenten: Eternal Flame "will replace your Word Of Glory".
  - GEMETEN, tooltip 431377: "Casting Holy Prism or Divine Toll causes your next 2 Holy Power spending abilities to
    apply Dawnlight".
  - GEMETEN, Icy Veins rotatie: "When playing Herald of the Sun, pressing these abilities is what gives you access to
    Dawnlight".

**Voorstel nieuwe zin (Engels):**

> "Herald of the Sun (the advised choice in raid and in M+): {SPELL:85673} becomes {SPELL:156322}. Press {SPELL:375576}
> on cooldown: it gives {SPELL:431377}."

- quizAnswer hoeft niet te veranderen: er is geen hero-sleutel in quizAnswer (GEMETEN, PlayCards.lua regel 119).
- De vertalingen van deze key moeten mee (AFGELEID).
- Optioneel voor HERO2 (zie hieronder): "Lightsmith gives a bit more damage in M+" past bij Icy Veins ("Lightsmith
  offering a bit higher damage").

### PLAYCARD_65_HERO2 - TWIJFEL
Tekst: "Lightsmith: no {SPELL:375576}. {SPELL:1289728} starts as {SPELL:432459}; after you use it, the same button
becomes {SPELL:432472}. Keep using the charges."
- GEMETEN, Icy Veins rotatie (30 nov 2026): Lightsmith vervangt Divine Toll en Holy Prism door Holy Armaments.
- GEMETEN, Wowhead (24 okt 2026): "As Lightsmith, they are replaced by Holy Bulwark and Sacred Weapon."
- GEMETEN, tooltips 432459 en 432472: 2 charges; Holy Bulwark "Becomes Sacred Weapon after use", Sacred Weapon "Becomes
  Holy Bulwark after use". Het wisselen klopt dus.
- GEMETEN, Icy Veins rotatie (M+): "Lightsmith will be using Holy Armaments on cooldown."
- **De twijfel:** "starts as Holy Bulwark" is NIET GEMETEN. De tooltip van 1289728 (passief talent) toont alleen de
  Sacred Weapon-tekst ("Sacred Weapon: ... Becomes Holy Bulwark after use. Generates 3 Holy Power.") en niet de Holy
  Bulwark-tekst. Dat kan betekenen dat het knopje nu als Sacred Weapon begint. Het kan ook gewoon hoe de tooltip
  getoond wordt zijn. AFGELEID, niet beslist.
- Voor ronde B: in-game kijken met een Lightsmith-Holy Paladin welk knopje na het leren van het talent op de balk staat.
  Of meten in DB2 (SpellReplacement / OverrideSpell) welk spell 1289728 als eerste toont.
- Als het Sacred Weapon blijkt te zijn, dan een veilige zin (AFGELEID, nog niet nodig):
  > "Lightsmith: no {SPELL:375576}. {SPELL:1289728} switches between {SPELL:432459} and {SPELL:432472} each time you use
  > it. Keep using the charges."
  Deze zin klopt in beide gevallen, want hij noemt geen startstand.

### PLAYCARD_65_W1 - OK
Tekst: Divine Toll werpt Holy Shock op meerdere vrienden, elk geeft Holy Power, gebruik het als de balk laag is;
Avenging Wrath maakt alle healing sterker.
- GEMETEN, tooltip 375576 en 20473 (zie S1).
- GEMETEN, Wowhead (24 okt 2026): "only be using Divine Toll with 2 or fewer Holy Power".
- GEMETEN, tooltip 31884: Holy +20% healing.
- Kleine tegenstrijdigheid, niet in de tekst: de tooltip zegt 20 sec, Icy Veins zegt "lasting 30 seconds by default".
  De kaart noemt geen getal ("for a while"), dus geen fout.

### PLAYCARD_65_W2 - OK
Tekst: Infusion of Light maakt de volgende Flash of Light instant en veel sterker; je houdt er één, of twee met
Inflorescence of the Sunwell; gebruik hem voor je weer Holy Shock drukt.
- GEMETEN, tooltip 53576: "+200%" en "becomes instant cast".
- GEMETEN, Method talenten (2 dec 2026): Inflorescence of the Sunwell "gives you an extra stack of Infusion Of Light".
- GEMETEN, Wowhead (24 okt 2026): "Flash of Light with Infusion of Light is one of our strongest spells. It is important
  to spend the procs before casting more Holy Shock".
- Het ID van Inflorescence of the Sunwell is NIET GEMETEN, maar de tekst gebruikt alleen de naam.

### PLAYCARD_65_W3 - OK
Tekst: Word of Glory is één grote heal voor 3 Holy Power; geef hem aan wie het meest nodig heeft; boven 5 gaat het
verloren.
- GEMETEN, tooltip 85673: kost 3 Holy Power.
- GEMETEN, Method rotatie: spenders vooral op Eternal Flame "unless ... it would significantly overheal".
- GEMETEN, Icy Veins rotatie: "Never waste Holy Power — if you are at 5 or about to cap, spend it."
- AFGELEID: met Herald heet het knopje Eternal Flame; dat staat al in S3 en HERO1. Geen fout.

### PLAYCARD_65_W4 - OK
Tekst: Judgment doet schade en geeft Holy Power; Shield of the Righteous geeft schade, wat Mana terug, en maakt Holy
Shock eerder klaar.
- GEMETEN, tooltip 275773: "Generates 1 Holy Power."
- GEMETEN, tooltip 415091: "reducing the cooldown of Holy Shock by 2.0 sec and granting 4500 mana".
- GEMETEN, Method rotatie: "restore 1.5% of your mana".

### PLAYCARD_65_WAOE - OK
Tekst: Beacon of Virtue markeert een paar gewonde vrienden kort, ze krijgen een deel van je andere heals, daarom direct
daarna Divine Toll; Light of Dawn heelt meerdere vrienden rond jou.
- GEMETEN, tooltip 200025: target plus 4 gewonde allies, 9 sec, "10% of the amount of your other healing done".
- GEMETEN, Method rotatie: "Use Divine Toll while Beacon of Virtue is active".
- GEMETEN, tooltip 85222: heelt "up to 5 injured allies" rond jou.
- Kleine tegenstrijdigheid, niet in de tekst: Method talenten (2 dec 2026) zegt Light of Dawn is herwerkt naar "a 15
  yard radius around the paladin and reduces its healing beyond 5 targets (was capped at 5)". De tooltip noemt nog "up
  to 5". De kaart noemt geen getal of afstand ("several friends near you"), dus geen fout.

### PLAYCARD_65_TERMS - OK
Tekst: Holy Power tot 5; Holy Shock geeft 1; Divine Toll kan de hele balk vullen; elke spender (Word of Glory, Light of
Dawn, Shield of the Righteous) kost 3; boven 5 gaat verloren.
- GEMETEN, tooltips 20473 (1 Holy Power), 85673, 85222, 415091 (elk 3 Holy Power), 375576 (5 Holy Shocks).
- GEMETEN, Method rotatie: Divine Toll "generates a full bar of Holy Power".
- Voetnoot (geen fout): ook Flash of Light, Holy Light en Judgment geven 1 Holy Power (tooltips 19750, 82326, 275773;
  Icy Veins: "Holy Shock, Flash of Light (or Judgment), and Holy Light"). De zin zegt niet dat alleen Holy Shock het
  geeft. Eternal Flame kost ook 3 (tooltip 156322).

## Extra (niet gevraagd): PLAYCARD_65_EASY

Stap 3 zegt: Flash of Light "(1.5 sec, cheap)" en Holy Light "(2 sec, expensive, very big)".
- GEMETEN, Method rotatie (2 dec 2026): Holy Light "very high mana cost ... Use it only when you absolutely need to do
  healing but have no Holy Power and no Infusion Of Light."
- GEMETEN, Icy Veins rotatie (30 nov 2026): Holy Light "extremely heavy mana cost"; tier 4-set: "Holy Light mana cost
  is also increased."
- GEMETEN, tooltips: Holy Light 7% van base mana, Flash of Light 10% van base mana. Dat lijkt het omgekeerde.
- AFGELEID: de tooltip toont waarschijnlijk de basiskosten zonder spec- of tier-aanpassingen. Beide gidsen zeggen dat
  Holy Light heel duur is. Ik laat de zin staan, maar markeer het als kleine TWIJFEL voor ronde B (meet de echte kosten
  in-game of in DB2 SpellPower met spec-aura's).
- GEMETEN, Method talenten: "Rather than spending excess mana on Holy Light as we did last season, this time Beacon Of
  Virtue will be our biggest mana sink." Dat past bij "only when someone is missing a lot of health".

## Open punten voor ronde B

1. HERO2: met welk knopje begint Holy Armaments (1289728) nu, Holy Bulwark of Sacred Weapon?
2. HERO1: is de nieuwe zin goed genoeg? Eventueel populariteit (Archon/logs) meten als de bouwchat "many pick" wil
   houden.
3. S3: moet de quiz ook 156322 (Eternal Flame) goedrekenen? Hangt af van hoe de quiz werkt (niet gelezen).
4. EASY: echte manakosten van Flash of Light en Holy Light voor een Holy Paladin.
5. Kleine verschillen die de tekst niet raken: Avenging Wrath 20 sec (tooltip) tegen 30 sec (Icy Veins); Light of Dawn
   "up to 5" (tooltip) tegen 15 yards zonder harde grens (Method).
6. Wowhead (24 okt 2026) is ouder dan 12.1.7. Icy Veins en Method zijn wel van na 30 nov 2026.
