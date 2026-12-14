# Ronde B: Frost Mage (specID 64), speltips 12.1.7

Gemaakt: 14 dec 2026. Onafhankelijke tweede controle. Ronde A pas gelezen nadat dit oordeel klaar was.
Alleen gelezen: `Locales/enUS.lua` (PLAYCARD_64_*) en `Modules/PlayCards.lua` regel 110-116. Geen code of locale veranderd.
`tools/_probe.py` NIET gebruikt (opdracht). Spelcijfers uit de gamedata-cache (wago.tools DB2) en uit nether.wowhead.com.

## Bronnen

| Bron | Datum | URL |
|---|---|---|
| Icy Veins rotatie (Kuni) | "Last Updated: Nov 30, 2026" | https://www.icy-veins.com/wow/frost-mage-pve-dps-rotation-cooldowns-abilities |
| Icy Veins talenten (Kuni) | "Last Updated: Nov 30, 2026" | https://www.icy-veins.com/wow/frost-mage-pve-dps-spec-builds-talents |
| Method (Khaelt) | "Last Updated: 5th Dec, 2026" | https://www.method.gg/guides/frost-mage/playstyle-and-rotation |
| Wowhead (Dorovon) | "Updated: 2026/10/13" | https://www.wowhead.com/guide/classes/mage/frost/rotation-cooldowns-pve-dps |
| Wowhead tooltips | gelezen 14 dec 2026 | https://nether.wowhead.com/tooltip/spell/&lt;id&gt; |
| Blizzard DB2 (wago.tools) | build 12.1.7.71087 en 12.1.7.71423 (nieuwste live, wago 12 dec 2026) | cache `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\` |

Let op: `PlayCards.lua` noemt nog "Icy Veins 10 Aug · Method 11 Aug · Wowhead 29 Aug 2026". Die stempel is oud.

## Gemeten spelcijfers (Freezing)

Alles GEMETEN in DB2 12.1.7.71087 en 12.1.7.71423 (beide builds gelijk).
De spelteksten wijzen naar de waarden van Shatter 1246769. Shatter heeft s1=1, s2=1, s3=3, s4=4, s5=1.

| Spell | Tekst in DB2 | Freezing |
|---|---|---|
| Frostbolt 116 | "Applies $1246769s1" | +1 |
| Frostfire Bolt 431044 | "$1246769s1" | +1 |
| Flurry 44614 | "${$1246769s2*$s1}", s1 = 3 schoten | +3 (met talent Improved Flurry 1247769: 1 schot extra, dus +4) |
| Glacial Spike 199786 | "$1246769s3" | +3 |
| Ray of Frost 205021 | "${$d/$t1}", 4 s / 0,5 s | +8 |
| Ice Lance 30455 | "Shatters $1246769s4" | breekt 4 |
| Freezing 1221389 (debuff) | SpellAuraOptions CumulativeAura | max 20 |

Niet gemeten: of Improved Flurry in de aanbevolen builds zit. De Icy Veins-talentpagina geeft alleen importcodes, geen talentnamen in tekst.

## Oordeel per regel

Legenda: OK / FOUT / TWIJFEL. G = GEMETEN, A = AFGELEID.

| Key | Oordeel | Waarom (bron, datum) |
|---|---|---|
| IDEA | OK | Frostbolt +1 Freezing, Ice Lance breekt 4 (G, DB2 71423). Kern van alle drie de gidsen. |
| S1 | OK | Glacial Spike en Frozen Orb staan hoog in alle lijsten (G, IV 30 nov, Method 5 dec, Wowhead 13 okt). Icicles: "at 5, Frostbolt upgrades to Glacial Spike" (G, tooltip 14 dec). Comet Storm 153595 hoort bij Frostfire (HERO2). Bij Spellslinger is het betwist: IV-lijst #1, maar IV talenten 30 nov "not really being able to spec for Comet Storm", en Method/Wowhead Spellslinger noemen hem niet. Geen gat. |
| S2 | OK | Brain Freeze-aura 190446 laat Flurry 44614 oplichten (G, overlay-kruising, zie onder). Alle drie de gidsen: Flurry met Brain Freeze hoog. |
| S3 | OK | Fingers of Frost-aura 44544 laat Ice Lance 30455 oplichten (G). "Lots of Freezing" is vaag, maar HERO1/HERO2 geven de drempels (6 / 12). |
| S4 | TWIJFEL (alleen Frostfire) | Spellslinger: Ray laag in alle drie (IV #7, Method #7, Wowhead #7 "only if 3 or fewer Icicles") = OK. Frostfire: IV 30 nov en Wowhead 13 okt zetten Ray (#5) BOVEN "Ice Lance at 12+ Freezing" (#8). Method 5 dec heeft Ray niet in de Frostfire-ST-lijst. Zelfde oorzaak als MISTAKE. |
| S5 | OK | Frostbolt is de vuller in alle lijsten (G). Gat: "Flurry" zonder Brain Freeze staat in alle lijsten vóór de vuller. |
| AOE | TWIJFEL | Drempel 3+ klopt (G, IV: AoE-rotatie vanaf 3). Maar een beginner leest "then Blizzard" als "altijd Blizzard". IV talenten 30 nov: "Frost's AoE is unique in that it does not cast our primary AoE skill Blizzard until very high target counts. It instead relies on ambient cleave while focusing a primary target." IV rotatie: "Non-instant Blizzard is fairly weak", Blizzard alleen als instant of vanaf 5 vijanden (Spellslinger). Wowhead 13 okt: Blizzard als Freezing Rain actief is, anders vanaf 8 (Frostfire). |
| MISTAKE | OK voor Spellslinger, TWIJFEL voor Frostfire | Zie vraag 1. |
| HERO1 | OK | 6+ Freezing in alle drie (G, IV 30 nov "6+ on Spellslinger", Method 5 dec "Spellslinger only presses Ice Lance if 6 or more Freezing Stacks or FoF", Wowhead 13 okt 6+). "Best on one target": IV talenten 30 nov "Spellslinger is the go-to for lower target counts" (G). |
| HERO2 | OK | 12+ in de ST-lijsten van alle drie (G). Frostfire Bolt vervangt Frostbolt (G, tooltip). "A bit better in dungeons": IV talenten 30 nov "Frostfire pulls slightly ahead in dungeon-style content" (G). FoF-regel: "Ice Lance at 2 FoF" en "Ice Lance with FoF + Thermal Void" (G, IV, Method, Wowhead). Thermal Void: de kaart toont talent 1247729, de buff die oplicht is 1247730 (G). Gat: Frostfire Empowerment (zie aura-lijst). Zie ook vraag 3. |
| W1 | OK | Icicles 1 per 6 s, bij 5 wordt Frostbolt Glacial Spike (G, tooltip 14 dec). "One of your strongest spells" = A (Frozen Orb staat hoog in alle lijsten). |
| W2 | OK | Brain Freeze: "resets Flurry", "+50% damage" (G, tooltip 14 dec). Flurry +3 (G, DB2). Met Improved Flurry +4. Optioneel: "(more with talents)" toevoegen. |
| W3 | OK | Ice Lance breekt 4 (G, DB2). Thermal Void "+4 stacks shattered" = "more with talents" (G). Fingers of Frost: "4 stacks' worth of damage without consuming Freezing" (G, tooltip 14 dec). |
| W4 | OK | +8 en max 20 (G, DB2). Advies "spend the old Freezing first" klopt mechanisch (12 + 8 = 20). Bij Frostfire betwist in de lijsten, zie vraag 1. |
| TERMS | OK | 1 / 3 / 8 / 20 / 4 (G, DB2 71087 en 71423). Optioneel bij Flurry "(more with talents)". |
| W5 | OK (extra) | Brain Freeze 25% kans, Fingers of Frost 15% kans (G, tooltip 14 dec). |
| WAOE | OK (extra) | Frozen Orb raakt alle vijanden op zijn pad (G, tooltip). Freezing Rain 270233: Orb maakt Blizzard instant, +20% (G). Aura 270232 laat Blizzard oplichten (G, overlay). |

## Voorstellen voor FOUT/TWIJFEL

**MISTAKE** (TWIJFEL, Frostfire)
- Nu: "Pressing {SPELL:205021} first because it is your big button. Spend Freezing with {SPELL:30455} first, then the beam."
- Voorstel: "Pressing {SPELL:205021} while the enemy already has lots of Freezing. The beam adds 8, and the enemy holds at most 20: spend Freezing with {SPELL:30455} first."
- Waarom: de nieuwe zin steunt op gemeten cijfers (8 en 20). Hij is waar voor beide bomen. Hij zegt niet meer dat Ray "altijd na" Ice Lance moet.
- Quiz: MISTAKE heeft geen quiz. Laatste {SPELL} blijft Ice Lance 30455.

**S4** (TWIJFEL, Frostfire, zwak)
- Voorstel: zin laten staan. De twijfel is dezelfde als bij MISTAKE en wordt daar opgelost.
- Als de bouwchat het toch wil: "{SPELL:205021} after those: it is your big beam. Stand still while you channel it."
  (gelijk aan nu). Quiz-antwoord blijft Ray of Frost 205021.

**AOE** (TWIJFEL)
- Nu: "3 or more enemies: aim {SPELL:84714} at the pack, then {SPELL:190356} (with the Freezing Rain talent it lights up and is instant)."
- Voorstel: "3 or more enemies: aim {SPELL:84714} at the pack. Press {SPELL:190356} when Freezing Rain makes it light up and it is instant; a slow, hard-cast one is weak."
- Quiz: laatste {SPELL} blijft Blizzard 190356. Geen wijziging.

## Antwoorden op de drie vragen

**1. Klopt MISTAKE voor beide hero trees?**
- Spellslinger: ja. IV 30 nov (Ray #7, na "Ice Lance at 6+"), Method 5 dec (Ray #7, "Ray Of Frost, is at the bottom of the priority and only serves as a Freezing builder"), Wowhead 13 okt (Ray #7). GEMETEN.
- Frostfire: gemengd, dus TWIJFEL.
  - Voor de kaart: IV FAQ 30 nov "Since Ray of Frost generates so many Freezing stacks, it is better to consume as many as required for your Hero Talent before casting it." Method 5 dec: Ray niet in de Frostfire-ST-lijst; in de AoE-lijst pas na "Ice Lance 12+". GEMETEN.
  - Tegen de kaart: IV-lijst 30 nov en Wowhead-lijst 13 okt zetten Ray (#5) boven "Ice Lance at 12+ Freezing" (#8). GEMETEN.
  - IV spreekt zichzelf dus tegen (lijst tegen FAQ). AFGELEID.

**2. Hoeveel Freezing geeft Frostbolt (116) in 12.1.7?**
- 1. GEMETEN: Spell 116 "Applies $1246769s1", en Shatter 1246769 effect 0 = 1, in DB2 12.1.7.71087 en 12.1.7.71423.

**3. HERO2: 12 of 10 Freezing?**
- 12+ staat in de ST-lijsten van IV (30 nov), Method (5 dec, ST én AoE) en Wowhead (13 okt, ST én AoE). GEMETEN.
- 10+ staat in de IV-AoE-lijst ("Ice Lance if FoF active or you have 10 or more Freezing"), de IV FAQ ("6+ on Spellslinger, 10+ on Frostfire") en de Method-tekst ("Frostfire if your enemy has 10 or more"). GEMETEN.
- Oordeel: 12 op de kaart is goed voor één doel. 10 is de AoE-waarde bij IV. Kaart hoeft niet te veranderen. AFGELEID.

## Aura -> knop ("lit up")

GEMETEN: SpellActivationOverlay (build 12.1.7.71423) gekruist met SpellClassOptions (build 12.1.7.71087, SpellClassSet 3 = Mage).
Methode: IconHighlightSpellClassMask_0..3 bitwise AND met SpellClassMask_0..3 van de knop.

| Kaart | Aura (naam + id) | Knop die oplicht (id) | Extra |
|---|---|---|---|
| S2, W2, W5 | Brain Freeze 190446 (talent 190447) | Flurry 44614 | ook schermplaatje (file 450930, plek 4) |
| S3, W3, W5, HERO2 | Fingers of Frost 44544 (talent 112965) | Ice Lance 30455 | ook schermplaatje (file 449489, plek 3) |
| AOE, WAOE | Freezing Rain 270232 (talent 270233) | Blizzard 190356 | alleen knop-gloed |
| S1, W1 | Glacial Spike! 1222865 | Glacial Spike 199786 | knop-gloed; Frostbolt / Frostfire Bolt wordt Glacial Spike |
| HERO2 | Thermal Void 1247730 (kaart toont talent 1247729) | Ice Lance 30455 | knop-gloed |
| niet op kaart (gat) | Frostfire Empowerment 431177 | Frostfire Bolt 431044 | knop-gloed; instant + extra schade |

HERO2 "{SPELL:153595} when it shows": in mijn kruising zat geen overlay voor Comet Storm. Dat is dus geen "lit up". Method 5 dec zegt dat Comet Storm na het Ray-kanaal Ray of Frost vervangt. "When it shows" past daarbij. AFGELEID.

## Gaten (niet fout, wel missend)

- Flurry met Brain Freeze: alle drie de gidsen zeggen "alleen als Thermal Void niet actief is".
- Flurry zonder Brain Freeze komt in alle lijsten vóór de vuller.
- Frostfire Empowerment 431177 laat Frostfire Bolt oplichten; niet op de kaart.
- Apex-talent Hand of Frost geeft Ray of Frost een tweede lading (IV talenten 30 nov). Niet nodig voor een beginnerskaart. AFGELEID.

## A vs B

Ronde A gelezen ná mijn oordeel: `RONDE_A_64_FROST_MAGE.md` (14 dec 2026).

| Key | A | B | Eens? | Wat telt |
|---|---|---|---|---|
| IDEA | OK | OK | ja | |
| S1 | OK | OK | ja | |
| S2 | TWIJFEL ("lit up" niet gemeten) | OK | nee | B heeft het GEMETEN: Brain Freeze 190446 laat Flurry 44614 oplichten (overlay 71423). A's voorstel "active" is niet nodig. "Lit up" mag blijven. |
| S3 | TWIJFEL ("lit up" niet gemeten) | OK | nee | GEMETEN: Fingers of Frost 44544 laat Ice Lance 30455 oplichten. "Lit up" mag blijven. |
| S4 | OK (noot Frostfire) | TWIJFEL zwak (Frostfire) | bijna | Zelfde feiten. Allebei: zin laten staan; oplossen via MISTAKE. |
| S5 | OK | OK | ja | Zelfde gat (Flurry zonder Brain Freeze). |
| AOE | TWIJFEL ("lights up" niet gemeten) | TWIJFEL (hard-cast Blizzard is zwak) | oordeel ja, reden nee | "Lights up" is GEMETEN (Freezing Rain 270232 -> Blizzard 190356), dus A's voorstel hoeft "lights up" niet weg te halen. Het echte punt is A's eigen gat 7: zonder Freezing Rain geen Blizzard bij 3-4 vijanden. Neem B's zin. |
| MISTAKE | TWIJFEL, keuze (a) laten of (b) alleen Spellslinger | TWIJFEL, zin met 8 en 20 | oordeel ja, voorstel nee | B's zin is waar voor beide bomen (8 en 20 GEMETEN) en noemt geen boom. A's (b) laat Frostfire-spelers zonder regel. |
| HERO1 | OK | OK | ja | |
| HERO2 | OK (noot 10 vs 12) | OK (noot 10 vs 12) | ja | Allebei: 12 voor één doel, 10 bij IV-AoE. Comet Storm vervangt Ray na het kanaal (A: IV-R + Method talenten). |
| W1 | OK | OK | ja | |
| W2 | OK | OK | ja | Allebei: Improved Flurry (+1) niet nagekeken in de builds. |
| W3 | OK | OK | ja | |
| W4 | OK (noot) | OK (noot) | ja | |
| TERMS | TWIJFEL (Frostbolt 1 niet gemeten) | OK | nee, opgelost | B heeft 1 GEMETEN in DB2 12.1.7.71087 en 71423 (Spell 116 "Applies $1246769s1", Shatter s1 = 1). A zegt zelf: "Laten staan als ronde B 1 meet". Dus laten staan. |
| W5 | niet nagekeken ("bestaat niet") | OK | nee | W5 en WAOE BESTAAN: `enUS.lua` regel 2012 en 2013 (GEMETEN met grep, 14 dec). Ze vielen net buiten de regels 1993-2011 uit de opdracht. |
| WAOE | niet nagekeken ("bestaat niet") | OK | nee | Zie W5. Freezing Rain -> Blizzard-gloed GEMETEN. |

Correctie van mezelf na A: ik schreef eerst dat Comet Storm in beide bomen hoog staat. A wijst op IV talenten "not really being able to spec for Comet Storm" voor Spellslinger. Dat had ik zelf ook gelezen. Ik heb het bij S1 en de gaten aangepast.
