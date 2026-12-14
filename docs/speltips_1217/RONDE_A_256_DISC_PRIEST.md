# Ronde A: speelkaart 256 Discipline Priest (12.1.7)

- Datum: 14 dec 2026.
- Spelversie: 12.1.7 (interface 120107).
- DB2-build: 12.1.7.71423, uit de wago-cache op deze pc.
- Nagekeken:
  - kaart `[256]` in `Modules/PlayCards.lua` (regels 268-276);
  - de 16 teksten `PLAYCARD_256_*` in `Locales/enUS.lua` (regels 2238-2254).
- Ik heb alleen gelezen. Ik heb geen code, locale of git aangeraakt.
- De vorm is mijn eigen vorm. Het voorbeeld `RONDE_A_253_BM_HUNTER.md` heb ik niet gelezen, omdat mijn vaste helperregel zegt: niets lezen onder `docs/`.

Wat de woorden betekenen:
- **GEMETEN**: ik heb het zelf gezien, in een bron met een naam en een datum.
- **AFGELEID**: ik heb het beredeneerd uit wat ik heb gemeten.
- **NIET GEMETEN**: ik heb het niet nagekeken.

## Uitslag

- **Teksten (16 sleutels): 16 OK, 0 FOUT, 0 TWIJFEL.**
  - Alle sleutels zijn nagekeken; geen enkele is NIET NAGEKEKEN.
- **Quiz-instelling: 1 TWIJFEL.**
  - Het gaat om stap S2.
  - Het standaardantwoord daar is {SPELL:1253593} Void Shield.
  - Bij max level valt die vraag waarschijnlijk stil weg (zie het stuk Quiz).
- **Geen FOUT gevonden.**

## Bronnen

| Bron | Pagina | Laatste update | Hoe gelezen |
|---|---|---|---|
| Icy Veins (Clandon) | wow/discipline-priest-pve-healing-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026". Changelog: "30 Nov. 2026: Reviewed for Patch 12.1.7" | Exa, 14 dec 2026 |
| Icy Veins (Clandon) | wow/discipline-priest-pve-healing-spec-builds-talents | "Last Updated: Nov 30, 2026" | Exa, 14 dec 2026 |
| Method (Grafe) | guides/discipline-priest/playstyle-and-rotation en /talents | "Patch 12.1.7 Last Updated: 10th Dec, 2026" | Exa, 14 dec 2026 |
| Wowhead (AutomaticJak) | guide/classes/priest/discipline/rotation-cooldowns-pve-healer en /talent-builds-pve-healer | "Updated: 2026/10/13" | Exa, 14 dec 2026 |
| DB2 12.1.7.71423 | SpellName, Spell (tekst), SpellEffect, SpellPower, SpecializationSpells, TraitDefinition, TraitSubTree | build 71423 | cache-csv, 14 dec 2026 |
| Apex-levels | Wowhead "Apex Talents Overview" (iMX3, Updated 2026/02/25); GameRant (25 feb 2026); Blizzard-nieuws (23 feb 2026) | feb 2026 | Exa, 14 dec 2026 |

Twee opmerkingen bij de bronnen:
- **Wowhead:**
  - De pagina is van 13 okt 2026.
  - Of die al over 12.1.7 gaat: NIET GEMETEN.
- **Apex-bronnen:**
  - Ze zijn ouder dan Season 2 (18 aug 2026).
  - Ze gaan over de vaste opbouw van de apex-talenten: rang 1 op level 81, dan 84, dan 87, en rang 4 op level 90.
  - Ik zag geen nieuwere bron die iets anders zegt. Ook dat bewijst niets zeker.
- **SpellActivationOverlay (het gloeien):** NIET GEMETEN. De kaart zegt nergens dat iets gaat gloeien, dus dat was niet nodig.

## Per sleutel

| Sleutel | Oordeel | Waarom (bron) |
|---|---|---|
| IDEA | OK | **GEMETEN** in DB2 81749 Atonement: "Your spell damage heals all targets affected by Atonement for 46%". |
| EASY | OK | **Stap 1:** PW:S geeft Atonement. **GEMETEN** in DB2 81749 (PW:S staat in de lijst). **Stap 2:** de volgorde SW:P, Mind Blast, Penance en daarna Smite. **GEMETEN** bij Method 10 dec ("SW:P at all times … Mind Blast, Penance … Smite") en Icy Veins 30 nov. **Stap 3:** Shadow Mend, anders Flash Heal. **GEMETEN** in DB2 1252217 (talent Shadow Mend maakt Flash Heal beter) en bij Method 10 dec ("passively upgrades your Flash Heal"). |
| S1 | OK | **GEMETEN** bij Method 10 dec ("SW:P at all times"), Wowhead 13 okt ("maintain") en Icy Veins 30 nov (SW:P staat bovenaan de prioriteit). |
| S2 | OK | **GEMETEN** dat PW:S Atonement geeft (DB2 81749). **GEMETEN** dat Master the Darkness hem kan omzetten in Void Shield: DB2 1253590 (Penance, 25% kans) en Icy Veins 30 nov. **AFGELEID:** "use it soon" is een veilig advies. Hoe lang die proc blijft staan: NIET GEMETEN. |
| S3 | OK | **Mind Blast en Penance slaan hard:** **GEMETEN** in de prioriteit van Method 10 dec. **Penance maakt de volgende PW:S sterker:** **GEMETEN** in DB2 390786 Weal and Woe en bij Method 10 dec. **Mind Blast doet dat alleen via apex-rang 4:** **GEMETEN** in DB2 1253827 (Mind Blast maakt van de volgende PW:S een Void Shield). Dat dit "sterker" is, is **AFGELEID**: Void Shield is een grotere schild op 3 vrienden. W3 legt dit precies zo uit. De tierset 4pc (DB2 1296578) doet dat ook, maar dat is geen talent. **SW:D onder 20%:** **GEMETEN** in DB2 32379 (+150% onder 20%), bij Method ("execute") en bij Wowhead ("sub 20%"). |
| S4 | OK | **Smite als opvuller:** **GEMETEN** bij Method 10 dec en Wowhead 13 okt ("spam Smite in downtime"). Shadow Mend en Flash Heal: zie EASY. |
| AOE | OK | **Radiance:** **GEMETEN** in DB2 194509 (doel + 4 = 5 vrienden). **Evangelism:** **GEMETEN** in DB2 472433 en bij Method 10 dec ("applies five on its own and makes your next two Radiances instant"). |
| MISTAKE | OK | **AFGELEID** uit DB2 81749: zonder Atonement geneest je schade niemand. |
| HERO1 | OK | **Voidweaver het best in raids:** **GEMETEN** bij Icy Veins 30 nov ("Voidweaver in Raid and Delve"), Method 10 dec ("Raid Voidweaver Recommended") en Wowhead 13 okt. **Rift:** **GEMETEN** in DB2 447444 Entropic Rift (Mind Blast opent een rift die het doel volgt). **Smite wordt Void Blast:** **GEMETEN** in DB2 450405. **Stilstaan:** **GEMETEN** bij Method ("needs to stand still to cast Void Blast"). **Dark Energy:** **GEMETEN** in DB2 451018 en bij Method ("extra bit of movement"). Bij Wowhead is het een keuzeknoop "No Escape / Dark Energy", dus "with the talent" klopt. |
| HERO2 | OK (let op) | **Oracle het best in dungeons:** **GEMETEN** bij Icy Veins 30 nov ("Oracle in Mythic+") en Method 10 dec ("Mythic+ Oracle Recommended"). Wowhead 13 okt zegt iets anders: "Voidweaver is a stronger overall hero talent for both raiding and mythic+". De twee nieuwste bronnen geven de kaart gelijk. **Tweede lading voor Penance:** **GEMETEN** in DB2 1248423 Guiding Light en bij Icy Veins. **PW:S direct na Penance:** **GEMETEN** bij Method 10 dec ("Thanks to Weal And Woe, weave a PW:S (or Void Shield) in right after your Penance casts"). Let op: die tip komt van Weal and Woe, niet van Oracle. Hij geldt dus voor beide hero-bomen. Dat is niet fout. |
| W1 | OK | **AFGELEID** uit DB2 81749: ook de ticks van SW:P zijn spell damage, dus ze genezen via Atonement. **Power of the Dark Side:** **GEMETEN** in DB2 198068 (SW:P versterkt je volgende Penance). |
| W2 | OK | **Void Shield beschermt meerdere vrienden:** **GEMETEN** in DB2 1253593 (3 vrienden) en bij Icy Veins 30 nov ("splashes to 2 more allies"). **"from level 81":** **GEMETEN** bij Wowhead (apex-overzicht, 25 feb 2026), GameRant (25 feb 2026) en Blizzard (23 feb 2026). Zie de opmerking over de datum bij Bronnen. |
| W3 | OK | **Penance kan tijdens het lopen:** **GEMETEN** in DB2. **Weal and Woe:** **GEMETEN** in DB2 390786. **25% kans via Master the Darkness:** **GEMETEN** in DB2 1253590. **"from level 90 every Mind Blast":** **GEMETEN** in DB2 1253827 (apex-rang 4), bij Icy Veins 30 nov ("Rank 4: Mind Blast force-procs Void Shield"), bij Wowhead (de laatste knoop op 90) en bij GameRant (81/84/87/90). |
| W4 | OK | **Smite kost bijna geen mana:** **GEMETEN** in DB2 SpellPower (0,4% mana voor Disc). **Shadow Mend geneest meer:** **GEMETEN** in DB2 186263 (factor 8,74 tegen 6,82 voor Flash Heal). **Daarna een beetje shadow-schade:** ook **GEMETEN** in DB2 186263. |
| WAOE | OK | **GEMETEN** in DB2 194509 (5 vrienden) en DB2 472433 (meteen een Radiance van 150%, en de volgende 2 Radiances zijn instant). Method 10 dec zegt hetzelfde. |
| TERMS | OK | **Welke spells Atonement geven:** **GEMETEN** in DB2 81749 (PW:S, Flash Heal, Shadow Mend, Plea, Radiance). Plea 200829 staat in DB2 SpecializationSpells bij spec 256 (**GEMETEN**). **Trinkets tellen niet mee:** **GEMETEN** bij Icy Veins 30 nov ("Damage trinkets and Racials do not heal through Atonement") en Wowhead 13 okt ("non-Priest damage does not convert"). **Meer dan 5 vrienden geeft minder per vriend:** **GEMETEN** in DB2 81749 ($s2 = 5) en bij Icy Veins 30 nov. |

## Quiz (code: `ns.GetPlayCardQuiz`, PlayCards.lua regels 585-694)

De stapel antwoordknoppen bevat 12 verschillende spells. Dat is genoeg: er zijn er minstens 3 nodig. OK.

| Stap | Antwoord | Hoe gekozen | Aantal keer in de stap | Oordeel |
|---|---|---|---|---|
| S1 | 589 SW:P | de laatste spell in de stap | 1 | OK |
| S2 | 1253593 Void Shield | de laatste spell in de stap (geen quizAnswer) | 1 | **TWIJFEL** |
| S3 | 17 PW:S | quizAnswer | 1 | OK (zie opmerking) |
| S4 | 585 Smite | quizAnswer | 1 | OK |
| AOE | 194509 Radiance | quizAnswer | 1 | OK |

**Waarom S2 een TWIJFEL is (AFGELEID; in het spel NIET GEMETEN):**
- Void Shield is geen eigen knop. Het is een proc: de knop van PW:S verandert er even in.
- `KnowsOne` vraagt `IsPlayerSpell` of `IsSpellKnownOrOverridesKnown`.
- Buiten de proc geven die waarschijnlijk allebei "nee".
- Dan zet regel 628-630 het antwoord op nil. Er wordt geen andere spell gekozen.
- Gevolg: op max level, voor je eigen spec, valt vraag S2 waarschijnlijk stil weg.

**Opmerking bij S3 (AFGELEID):**
- Void Shield (1253593) kan als fout antwoord verschijnen.
- Maar met Weal and Woe wordt ook Void Shield sterker na Penance. Method 10 dec schrijft: "PW:S (or Void Shield)".
- Void Shield is daar dus half goed.

**Voorstel voor de bouwchat (laten wegen, niet zeker):**
- `quizAnswer = { [2] = 17, [3] = 47540, [4] = 585, AOE = 194509 }`
- 17 staat 1 keer in S2. 47540 staat 1 keer in S3.
- Penance 47540 staat in DB2 SpecializationSpells bij spec 256 (**GEMETEN**). PW:S is een basisspell van elke priest (**AFGELEID**).
- Als gewone tekst komen de namen "Power Word: Shield" en "Penance" niet voor in S2 en S3. Het wegpoetsen van de naam raakt dus niets anders.
- Daarmee vraagt S3 niet nog een keer naar PW:S.

## Voorstel bronregel en why-regel

```lua
source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },   -- stampOnly weg na deze controle
```

## Kleine notities (niet belangrijk voor beginners, niets FOUT)

- **SW:D (S3):**
  - Als het doel niet doodgaat, krijg je zelf terugslag-schade. **GEMETEN** in DB2 32379.
  - De kaart zegt dat niet. Voor beginners is dat prima.
- **TERMS:**
  - "trinkets and other items" is iets breder dan wat de gidsen zeggen.
  - Wowhead zegt wel "non-Priest damage", en dat sluit items in. Ik houd het op OK.
- **Method en DB2 verschillen over de reflect van apex-rang 4:**
  - Method zegt 15%. DB2 zegt 10%.
  - De kaart noemt dit getal niet, dus het maakt hier niets uit.
