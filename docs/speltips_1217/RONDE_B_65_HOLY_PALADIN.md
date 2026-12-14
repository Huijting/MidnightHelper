# Ronde B — Holy Paladin (specID 65) — speltips 12.1.7

Gemaakt: 14 dec 2026. Onafhankelijke tweede controle. Ronde A pas gelezen na mijn eigen oordeel (tabel onderaan).
Gecontroleerd: `Locales/enUS.lua` r. 2014-2029 (PLAYCARD_65_*) en `Modules/PlayCards.lua` r. 113-120.

## Bronnen

| # | Bron | URL | Datum |
|---|---|---|---|
| IV-R | Icy Veins, rotatie | https://www.icy-veins.com/wow/holy-paladin-pve-healing-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" |
| IV-T | Icy Veins, talenten | https://www.icy-veins.com/wow/holy-paladin-pve-healing-spec-builds-talents | "Last Updated: Nov 30, 2026" |
| ME-T | Method, talenten (Joki) | https://www.method.gg/guides/holy-paladin/talents | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" |
| ME-R | Method, rotatie (Joki) | https://www.method.gg/guides/holy-paladin/playstyle-and-rotation | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" |
| WH | Wowhead overzicht (HolyClarius) | https://www.wowhead.com/guide/classes/paladin/holy/overview-pve-healer | "Updated: 2026/10/13", Season 2 |
| AR | Archon M+ (spelersdata) | https://www.archon.gg/wow/builds/holy/paladin/mythic-plus/overview/10/all-dungeons/this-week | gelezen 14 dec 2026; "Last updated: 19 hours ago", 47.078 parses, keys +7, laatste 14 dagen |
| DB2 | Blizzard DB2 via `tools/gamedata.py` (wago.tools) | — | build 12.1.7.71423, gelezen 14 dec 2026 |
| TT | Wowhead tooltip-JSON (nether.wowhead.com) via `gamedata spell` | — | gelezen 14 dec 2026, retail |

Alle 16 spell-ID's op de kaart bestaan in DB2 SpellName (build 12.1.7.71423) met de verwachte naam (GEMETEN):
20473 Holy Shock, 85673 Word of Glory, 156322 Eternal Flame, 19750 Flash of Light, 82326 Holy Light,
275773 Judgment, 415091 Shield of the Righteous, 375576 Divine Toll, 31884 Avenging Wrath, 53576 Infusion of Light,
200025 Beacon of Virtue, 85222 Light of Dawn, 431377 Dawnlight, 1289728 Holy Armaments, 432459 Holy Bulwark,
432472 Sacred Weapon.

## De vier vragen

### 1. HERO1 — welke heldenboom in raid en in M+?

- **Raid: Herald of the Sun.** Alle drie de gidsen zeggen dat. GEMETEN.
  - IV-T (30 nov): "Raiding - Herald of the Sun is the go to choice for raiding … Lightsmith is not competitive in raiding."
  - WH (13 okt): "Raid: Herald of the Sun will be the go-to option in raids."
  - ME-T (2 dec): de raid-builds zijn Herald-builds; Lightsmith wordt alleen bij M+ genoemd.
- **M+: de gidsen zeggen óók Herald of the Sun.** GEMETEN.
  - IV-T (30 nov): "Lightsmith offering a bit higher damage but lacking the reliable healing that Herald of the Sun can provide. For that reason, we advise players to play Herald of the Sun builds." en "Herald of the Sun tends to be the stronger choice for both raiding and Mythic+."
  - ME-T (2 dec): "Lightsmith - While Herald of the Sun is recommended for M+, this build is also viable as Lightsmith."
  - WH (13 okt): "Mythic+: Herald of the Sun will be the default Hero Talent in Mythic+".
- **Maar spelers kiezen in M+ vaak Lightsmith.** GEMETEN.
  - AR (14 dec, keys +7, 14 dagen, 47.078 parses): de populairste M+-build is Lightsmith, "Spec & Hero Popularity 52.9%".
- Dus: "in M+ many pick Lightsmith" klopt als feit over spelers. De gidsen raden in M+ wel Herald aan. AFGELEID: de zin is niet fout, wel half.

### 2. HERO2 — begint Holy Armaments als Holy Bulwark of Sacred Weapon?

**Als Holy Bulwark (432459).** GEMETEN in DB2, build 12.1.7.71423:

- Tabel **TraitDefinition**, rij 141558: SpellID 1289728 (Holy Armaments), **VisibleSpellID 432459** (Holy Bulwark).
  Dat rij hoort bij TraitNodeEntry 136795 → TraitNode 110257 → **TraitSubTree 49 = Lightsmith**.
- Tabel **SpellEffect**, aura 332 (= knop vervangen; MiscValue_0 = oude spell, BasePoints = nieuwe spell):
  - 1289890 "Holy Armaments": 375576 Divine Toll → **432459 Holy Bulwark**.
  - 1289892 "Holy Armaments": 114165 Holy Prism → **432459 Holy Bulwark**.
  - 432478 "Holy Armament Override": 432459 Holy Bulwark → 432472 Sacred Weapon.
  - Geen enkele rij vervangt 432472 door iets anders. Dezelfde filter vond 432478 wel, dus de zoekactie werkt.
- TT (14 dec): Holy Bulwark: "1 min recharge, 2 Charges … Becomes Sacred Weapon after use."
  Sacred Weapon: "Becomes Holy Bulwark after use." De knop wisselt dus steeds om. GEMETEN.
- Beide geven 3 Holy Power (SpellEffect: Effect 30 Energize, waarde 3, MiscValue 9 = Holy Power). GEMETEN.

### 3. S3 — vervangt Eternal Flame Word of Glory, en via wat?

**Ja, via de heldenboom Herald of the Sun.** GEMETEN in DB2, build 12.1.7.71423:

- Tabel **TraitDefinition**, rij 122704: SpellID 156322 (Eternal Flame), **OverridesSpellID 85673** (Word of Glory).
- Die hoort bij TraitNodeEntry 117692 → TraitNode 95095 → **TraitSubTree 50 = Herald of the Sun**.
- Ook in de gidsen: IV-R (30 nov) "Spend Holy Power on Light of Dawn or Word of Glory (Eternal Flame when Herald of the Sun)";
  ME-T (2 dec) "Eternal Flame - this ability will replace your Word Of Glory"; WH (13 okt) "Word of Glory is replaced by Eternal Flame".
- Dawnlight (431377) zit ook in Herald: TraitDefinition 122708 → node 95099 → subtree 50. GEMETEN.

### 4. EASY — Holy Light of Flash of Light: welke is duur?

**Holy Light is duur. Flash of Light is goedkoop.** GEMETEN in tabel **SpellPower**, build 12.1.7.71423.
`PowerCostPct` = procent van de basis-mana. `RequiredAuraSpellID` kiest de rij per spec
(137029 = Holy Paladin, 137027 = Retribution, 137028 = Protection, 417383 = Initial Paladin; namen GEMETEN in SpellName).

| Spell | Kosten voor Holy | Andere rijen |
|---|---|---|
| Flash of Light 19750 | **0,6% mana** (rij 305213, eist 137029 Holy) | 10% voor Ret, Prot en Initial Paladin |
| Holy Light 82326 | **7% mana** (rij 3855, geen spec-eis) | — |
| Holy Shock 20473 | 2% | — |
| Judgment 275773 | 1,2% | — |
| Divine Toll 375576 | 3% | — |
| Beacon of Virtue 200025 | 4,5% | — |
| Word of Glory 85673 | 3 Holy Power + 0,6% (Holy) | 15% Ret, 20% Prot |
| Eternal Flame 156322 | 3 Holy Power + 0,6% (Holy) | 10% Ret |
| Light of Dawn 85222 | 3 Holy Power + 0,6% | — |
| Shield of the Righteous 415091 | 3 Holy Power | — |

- Holy Light kost dus ongeveer 11,7 keer zoveel als Flash of Light. AFGELEID (7 / 0,6).
- Let op: de Wowhead-tooltip toont 10% voor Flash of Light. Dat is de rij van een andere spec. De tooltip kijkt niet naar je spec. AFGELEID uit de rijen hierboven.
- De 4-set van het tier-pak maakt Holy Light nog duurder. IV-R (30 nov): "Holy Light mana cost is also increased." ME-R (2 dec): "it also has a very high mana cost, especially with the new 4 set tier bonus." GEMETEN.
- Speeltijd: Flash of Light 1,5 s (SpellMisc CastingTimeIndex 16 = 1500 ms), Holy Light 2 s (index 5 = 2000 ms). GEMETEN.

## Oordeel per sleutel

### IDEA — OK
"Build Holy Power with Holy Shock, then spend it on big heals. Never sit on 5 Holy Power."
- IV-R (30 nov): "Never waste Holy Power — if you are at 5 or about to cap, spend it." GEMETEN.
- WH (13 okt): "Never cast a Holy Power generator if you are on 5 Holy Power already." GEMETEN.
- Holy Shock: TT "Generates 1 Holy Power." GEMETEN.

### EASY — OK
- Stap 1 (Holy Shock heelt en geeft Holy Power): TT 20473 "Generates 1 Holy Power." GEMETEN.
- Stap 2 (3+ Holy Power op WoG / Eternal Flame, bij 5 meteen): kosten 3 Holy Power (SpellPower) GEMETEN; IV-R "if you are at 5 … spend it" GEMETEN.
- Stap 3 (Flash of Light 1,5 s goedkoop; Holy Light 2 s duur, heel groot, alleen bij veel gemis en genoeg mana): zie vraag 4. GEMETEN.
  ME-R (2 dec): "Holy Light - … one of the biggest single target healing spells in the game, but it also has a very high mana cost … Use it only when you absolutely need to do healing but have no Holy Power and no Infusion Of Light." GEMETEN.
- Stap 4 (Judgment voor Holy Power, dan SotR dichtbij, 3 Holy Power, schade en wat mana terug): TT 275773 "Generates 1 Holy Power"; TT 415091 "granting 4500 mana", 3 Holy Power, melee; ME-R "This will also restore 1.5% of your mana". GEMETEN.
- Kleine opmerking (geen fout): Flash of Light geeft óók 1 Holy Power. Zie TERMS.

### S1 — OK
"Divine Toll (not with Lightsmith) and Avenging Wrath whenever they are ready. Divine Toll fills your Holy Power at once."
- ME-R (2 dec): Divine Toll "In most situations you want to keep it on cooldown." Avenging Wrath: "You basically want to use it on cooldown". GEMETEN.
- IV-R (30 nov): "Keep Divine Toll on cooldown"; "Avenging Wrath … use this cooldown as often as possible." GEMETEN.
- "Fills your Holy Power at once": TraitDefinition 107470 subtekst "Grants 5 Holy Power"; TT "Instantly cast Holy Shock … on up to 5 targets". GEMETEN.
- "Not with Lightsmith": SpellEffect 1289890 vervangt Divine Toll door Holy Bulwark (zie vraag 2). GEMETEN.
- Divine Toll en Holy Prism zitten in één keuze-knoop: TraitNode 81496 (Type 2) heeft entry 102465 (Divine Toll) en 133480 (Holy Prism). GEMETEN. ME-T (2 dec): "Holy Prism - This is now a choice node shared with Divine Toll. In its current state Divine Toll is clearly the better choice." GEMETEN. Dus de kaart mag uitgaan van Divine Toll.

### S2 — OK
"Flash of Light, the strong version: after Holy Shock you sometimes get Infusion of Light … for 15 seconds … instant and much stronger. Then Holy Shock again: it gives Holy Power."
- TT 53576: "Your Holy Shocks have a 10% chance to empower your next spell cast: Flash of Light: healing increased by 200% and becomes instant cast." GEMETEN.
- 15 seconden: SpellMisc 54149 DurationIndex 8 → SpellDuration ID 8 = 15000 ms. GEMETEN.
- ME-R (2 dec): "These procs should be spent on Flash Of Light". IV-R (30 nov): "Consume Infusion of Light with Flash of Light." GEMETEN.
- Quiz-antwoord [2]=19750 past hierbij. AFGELEID.

### S3 — OK
Zie vraag 3. Eternal Flame vervangt Word of Glory via Herald of the Sun. GEMETEN.
"At 5 Holy Power, spend it right away": IV-R en WH. GEMETEN.

### S4 — OK
Zelfde feiten als EASY stap 4. GEMETEN (TT 275773, TT 415091, ME-R 1,5% mana).

### AOE — OK
"Whole group hurt: if you took Beacon of Virtue, use it as the damage lands, then Divine Toll. Light of Dawn when Word of Glory would overheal."
- IV-R (30 nov): "Cast Beacon of Virtue right as damage hits." GEMETEN.
- ME-R (2 dec): "Use Divine Toll while Beacon of Virtue is active. This is your biggest burst of healing". GEMETEN.
- ME-R: "Holy Power should mostly be spent on Eternal Flame … unless … it would significantly overheal, in which case you can spend it on Light Of Dawn." IV-R: "If the ability is going to overheal a lot, you should instead … Light of Dawn." GEMETEN.
- "If you took" klopt: ME-T raid-standaard = Beacon of Virtue, M+-standaard = Beacon of Faith. GEMETEN.

### MISTAKE — OK
"Divine Toll with an enemy targeted: it hits enemies instead of healing your friends."
- IV-R (30 nov): "If you are targetting an enemy, then it will prioritize casting the 5 Holy Shocks on enemies." GEMETEN.

### HERO1 — TWIJFEL (klein)
"Herald of the Sun (best in raid; in M+ many pick Lightsmith): Word of Glory becomes Eternal Flame. Press Divine Toll on cooldown: it gives Dawnlight."
- "Best in raid": GEMETEN (IV-T, WH, ME-T).
- "In M+ many pick Lightsmith": klopt voor spelers (AR, 52,9%, GEMETEN). Maar alle drie de gidsen raden óók in M+ Herald aan (GEMETEN). Een beginner leest nu dat Herald in M+ niet de beste is. AFGELEID.
- "Word of Glory becomes Eternal Flame": GEMETEN (vraag 3).
- "Press Divine Toll on cooldown: it gives Dawnlight": niet precies. TT 431377: "Casting Holy Prism or Divine Toll causes your next 2 Holy Power spending abilities to apply Dawnlight on your target." Divine Toll geeft het dus niet zelf; je volgende 2 spenders zetten het neer. GEMETEN.
- Voorstel:
  > Herald of the Sun (the guides pick it for raid and M+; in M+ many players still pick Lightsmith): {SPELL:85673} becomes {SPELL:156322}. Press {SPELL:375576} on cooldown: your next 2 Holy Power spends then also put {SPELL:431377} on the target.

### HERO2 — OK
"Lightsmith: no Divine Toll. Holy Armaments starts as Holy Bulwark; after you use it, the same button becomes Sacred Weapon. Keep using the charges."
- Zie vraag 2. Start = Holy Bulwark, daarna Sacred Weapon, en weer terug. 2 charges. GEMETEN.
- IV-R (30 nov): "Keep Holy Armaments on cooldown". GEMETEN.
- Kleine aanvulling (geen fout): IV-R zegt Holy Bulwark op een kwetsbare speler, Sacred Weapon op jezelf. GEMETEN. Hoeft niet op de kaart.

### W1 — OK
- Divine Toll = Holy Shock op tot 5 doelen, elk 1 Holy Power: TT 375576 en TT 20473. GEMETEN.
- "Use it when the bar is low": klopt met "Never waste Holy Power" (IV-R). AFGELEID.
- Avenging Wrath: TT 31884 (Holy) "increasing your damage, healing, and critical strike chance by 20% for 20 sec." GEMETEN.

### W2 — OK
"Infusion of Light makes your next Flash of Light instant and much stronger … You can hold one, or two with the Inflorescence of the Sunwell talent, so spend it before you press Holy Shock again."
- Instant en +200%: TT 53576. GEMETEN.
- Twee met Inflorescence: TT 392907 (14 dec): "Infusion of Light has 1 additional charge." GEMETEN. Talent bestaat in 12.1.7: TraitDefinition 107582 → node 81591 in boom 790 (geen heldenboom). GEMETEN. ME-T (2 dec): "Inflorescence Of The Sunwell - … gives you an extra stack of Infusion Of Light". GEMETEN.
- "Spend it before Holy Shock again": logisch, anders kan een nieuwe proc verloren gaan. AFGELEID.

### W3 — OK
- Word of Glory kost 3 Holy Power: SpellPower rij 4098. GEMETEN.
- Overheal is verspild, bij 5 meteen uitgeven: IV-R en WH. GEMETEN.

### W4 — OK
- Judgment geeft Holy Power: TT 275773. GEMETEN.
- SotR: TT 415091 "reducing the cooldown of Holy Shock by 2.0 sec and granting 4500 mana". GEMETEN.

### WAOE — OK
- Beacon of Virtue: TT 200025 "Apply a Beacon of Light to your target and 4 injured allies within 30 yds for 9 sec. All affected allies will be healed for 10% of the amount of your other healing done." GEMETEN.
  "A few hurt friends for a short time … a part of most of your other heals" klopt. AFGELEID uit die tekst.
- Divine Toll erna: ME-R "Use Divine Toll while Beacon of Virtue is active." GEMETEN.
- Light of Dawn: TT 85222 "healing up to 5 injured allies within a 40 yd radius around you". ME-T (2 dec) zegt "15 yard radius". De straal verschilt per bron; de kaart noemt geen getal ("near you"), dus geen probleem. GEMETEN (beide citaten), oordeel AFGELEID.

### TERMS — TWIJFEL (onvolledig)
"Holy Power is your paladin points. You can hold up to 5; Holy Shock gives 1, Divine Toll can fill the whole bar, and every spender (Word of Glory, Light of Dawn, Shield of the Righteous) costs 3. Anything above 5 is lost."
- Alles wat er staat klopt (SpellPower: alle drie de spenders 3 Holy Power, GEMETEN).
- Maar de lijst met bronnen van Holy Power mist de vaakste: Flash of Light (en Holy Light) geven ook 1.
  - Tower of Radiance 231642 is een basis-spell van Holy: SpecializationSpells rij 7223, SpecID 65. GEMETEN.
  - TT 231642: "Casting Flash of Light or Holy Light grants 1 Holy Power." GEMETEN.
  - Judgment geeft ook 1 (TT 275773). GEMETEN.
  - ME-R (2 dec): "Holy Power-generating abilities like Holy Shock, Judgment, and Flash Of Light". IV-T (30 nov): "Because Flash of Light also generates a Holy Power and does not have a cooldown, you will often find yourself using it heavily." GEMETEN.
- Een beginner denkt nu dat alleen Holy Shock en Divine Toll punten geven. AFGELEID.
- Voorstel:
  > Holy Power is your paladin points. You can hold up to 5. {SPELL:20473}, {SPELL:275773}, {SPELL:19750} and {SPELL:82326} each give 1; {SPELL:375576} (not with Lightsmith) can fill the whole bar. Every spender ({SPELL:85673}, {SPELL:85222}, {SPELL:415091}) costs 3. Anything above 5 is lost.

## Overig (geen sleutel)

- `PlayCards.lua` [65] `source` = "Method 27 Aug · Wowhead 20 Sep · Icy Veins 10 Aug 2026". De bronnen zijn nu nieuwer: Icy Veins 30 nov, Method 2 dec, Wowhead 13 okt 2026. GEMETEN (datums op de pagina's).
- Commentaar "Infusion of Light lasts 15 s (SpellMisc 54149)": klopt, SpellDuration 8 = 15000 ms. GEMETEN.
- quizAnswer { [2]=19750, [3]=85673, AOE=200025 } past bij S2, S3 en AOE. AFGELEID.
- Niet gemeten: welke spell de aura 432478 (Holy Armament Override) zet. Een lege zoekactie (SpellEffect EffectTriggerSpell=432478) bewijst niets. De tooltips bevestigen het wisselen wel.

## Samenvatting ronde B

- OK: IDEA, EASY, S1, S2, S3, S4, AOE, MISTAKE, HERO2, W1, W2, W3, W4, WAOE.
- TWIJFEL: HERO1 (M+-advies half; "gives Dawnlight" onnauwkeurig), TERMS (Flash of Light, Holy Light en Judgment ontbreken als bron van Holy Power).
- FOUT: geen.

## A vs B

Ronde A gelezen ná mijn eigen oordeel (`RONDE_A_65_HOLY_PALADIN.md`, 14 dec 2026).

| Sleutel | A | B | Eens? | Waarom |
|---|---|---|---|---|
| IDEA | OK | OK | eens | — |
| EASY | OK (kleine twijfel: tooltip FoL 10% vs HL 7%) | OK | eens | B heeft A's twijfel opgelost: in DB2 SpellPower kost Flash of Light voor Holy **0,6%** (rij 305213, eist 137029). De 10% in de tooltip is de rij van andere specs. Holy Light 7%. GEMETEN. |
| S1 | OK | OK | eens | — |
| S2 | OK | OK | eens | — |
| S3 | OK (optioneel: volgorde omdraaien, "de meeste spelers zien Eternal Flame") | OK | eens over OK; oneens over de reden voor omdraaien | Archon (14 dec, M+ +7, 14 dagen): Lightsmith 52,9%. In M+ ziet dus ongeveer de helft Word of Glory. Omdraaien is niet duidelijk beter. Laten staan. |
| S4 | OK | OK | eens | — |
| AOE | OK | OK | eens | — |
| MISTAKE | OK | OK | eens | — |
| HERO1 | FOUT | TWIJFEL | eens over het probleem, oneens over de zwaarte | Beide: de gidsen raden in M+ óók Herald aan. A had "many pick" niet gemeten. B wel: Archon 52,9% Lightsmith in M+. "Many pick" is dus waar als feit; alleen het advies ontbreekt. A vindt "it gives Dawnlight" goed (Icy Veins: "pressing these abilities is what gives you access to Dawnlight"). B vindt het iets te kort (tooltip: je volgende 2 spenders zetten het neer). Dat punt is klein; A's citaat maakt de korte zin verdedigbaar. Beide voorstellen zijn bruikbaar. B houdt het spelersfeit erin. |
| HERO2 | TWIJFEL (startknop niet gemeten) | OK | oneens | B heeft het gemeten in DB2: TraitDefinition 141558 VisibleSpellID = 432459 Holy Bulwark, en SpellEffect aura 332 vervangt Divine Toll en Holy Prism door 432459. Start = Holy Bulwark. De zin klopt; A's reservezin is niet nodig. |
| W1 | OK | OK | eens | A noemt Avenging Wrath 20 s (tooltip) vs 30 s (Icy Veins). Kaart noemt geen getal. B heeft dat niet in DB2 gemeten. |
| W2 | OK | OK | eens | B heeft ook het ID gemeten: Inflorescence of the Sunwell 392907, "Infusion of Light has 1 additional charge", in boom 790. |
| W3 | OK | OK | eens | — |
| W4 | OK | OK | eens | — |
| WAOE | OK | OK | eens | Beide zien de straal-verschillen bij Light of Dawn (tooltip 40 yd / "up to 5" vs Method 15 yd). Kaart noemt geen getal. |
| TERMS | OK (voetnoot) | TWIJFEL | oneens over de zwaarte | Zelfde feiten: Flash of Light, Holy Light en Judgment geven ook 1 Holy Power. A: de zin zegt niet "alleen". B: een beginner leest de lijst als de volledige lijst, en Flash of Light is juist de generator die je het vaakst drukt (Icy Veins: "using it heavily"). Lage prioriteit. |

Open punt van A dat B niet heeft bekeken: moet de quiz ook 156322 (Eternal Flame) goedrekenen bij S3? Ik heb de quiz-code niet gelezen. Vraag voor de bouwchat.
