# Ronde A - speelkaart 577 Havoc Demon Hunter - patch 12.1.7 (interface 120107)

Gemaakt: 14 dec 2026. Alleen gelezen en gemeten. Geen code of locales veranderd.
Kaarttekst: `Locales/enUS.lua` regels 2464-2481. Instellingen: `Modules/PlayCards.lua` regels 410-417.

## Legenda

- **GEMETEN**: ik heb het zelf gezien in een bron met naam en datum (gids, DB2-tabel of code).
- **AFGELEID**: ik heb het beredeneerd uit gemeten dingen. Niet zelf gezien.
- **NIET GEMETEN**: ik heb het niet kunnen controleren. Een lege zoekactie bewijst niets.

## Uitslag

| Sleutel | Uitslag | Kort |
|---|---|---|
| IDEA | OK | Fury opbouwen, uitgeven, demon worden. Klopt met alle drie de gidsen. |
| S1 | OK | Metamorphosis pas als Eye Beam en Blade Dance op cooldown zijn; The Hunt vlak voor Eye Beam. |
| S2 | OK | Vengeful Retreat vlak voor Eye Beam; Demonic geeft 5 s demon. |
| S3 | OK | Essence Break, dan Blade Dance; Death Sweep als demon. |
| S4 | OK | Chaos Strike als uitgever; Annihilation als demon. |
| S5 | OK | Felblade en Immolation Aura voor extra Fury. |
| AOE | OK | Immolation Aura nooit op 2 charges; Blade Dance boven Chaos Strike. |
| MISTAKE | OK | Klopt met Chaotic Transformation. |
| HERO1 | TWIJFEL | "Delves" staat in geen enkele gids. "Most keys" klopt wel. |
| HERO2 | OK | Reaver's Glaive maakt de volgende Chaos Strike en Blade Dance sterker. |
| W1 | OK | Reset door Chaotic Transformation, The Hunt is een charge, Eternal Hunt +100%. |
| W2 | OK | Initiative en Demonic kloppen. |
| W3 | OK | "In front of you", extra schade, Death Sweep sneller terug: alles gemeten. |
| W4 | OK | Genoeg Fury houden voor Blade Dance en Eye Beam staat letterlijk in Icy Veins. |
| W5 | TWIJFEL | "but slowly" botst met de gidsen: auto attacks zijn de HOOFDbron van Fury. |
| WAOE | OK | 2 charges met A Fire Inside; Blade Dance raakt iedereen dichtbij, Chaos Strike één doel. |
| TERMS | OK | Meta 20 s, Demonic 5 s, Annihilation en Death Sweep. |

Totaal: **15 OK, 0 FOUT, 2 TWIJFEL** (17 sleutels).

### Quiz (GetPlayCardQuiz)

Alle 6 quizstappen zijn **OK** (GEMETEN in de code en de kaarttekst):

| Stap | Antwoord | Waarom OK |
|---|---|---|
| S1 | 191427 Metamorphosis | quizAnswer [1]; staat 1x in de stap; naam niet als los woord. 198013 staat 2x in S1, maar is niet het antwoord. |
| S2 | 198013 Eye Beam | geen override, dus de laatste spell; staat 1x; "the beam" is niet de naam "Eye Beam". |
| S3 | 258860 Essence Break | quizAnswer [3]; 1x; geen losse naam. |
| S4 | 162794 Chaos Strike | quizAnswer [4]; 1x; geen losse naam. |
| S5 | 232893 Felblade | quizAnswer [5]; 1x; geen losse naam. |
| AOE | 258920 Immolation Aura | quizAnswer AOE; 1x; geen losse naam. |

Alle 17 spell-ids op de kaart bestaan in 12.1.7 met de juiste naam (GEMETEN, DB2 SpellName, build 12.1.7.71423).
De twee TWIJFELs (HERO1, W5) zijn geen quizstappen. **quizAnswer hoeft niet te veranderen.**

## Per TWIJFEL

### HERO1 - TWIJFEL

- **Kaart zegt:** "Fel-Scarred (the guides' pick for Delves and most keys): in {SPELL:191427}, use Abyssal Gaze and Consuming Fire when they light up."
- **Wat klopt:**
  - "Most keys" klopt. GEMETEN:
    - Wowhead (13 okt 2026, Season 2): "The current recommendation in Mythic+ is Fel-Scarred, and in raid Aldrachi Reaver."
    - Method (10 dec 2026, 12.1.7): "Fel-Scarred is currently slightly stronger than Aldrachi Reaver in almost all situations." Hun Mythic+-build is Fel-Scarred.
    - Icy Veins (30 nov 2026, 12.1.7): in M+ "Fel-Scarred excels at raw overall throughput, while Aldrachi Reaver exists as a priority target specialist for higher key levels".
  - "Delves" staat in **geen** van de drie gidsen. NIET GEMETEN. Dat Fel-Scarred ook in Delves goed is, is alleen AFGELEID (veel vijanden, ruwe schade).
  - Tweede deel klopt. GEMETEN, Method (10 dec 2026): de Fel-Scarred-opener zet Consuming Fire en Abyssal Gaze direct na Metamorphosis.
    - Abyssal Gaze (452497) en Consuming Fire (452487) bestaan in DB2 12.1.7. GEMETEN.
- **Voorstel enUS** (alleen "Delves and" weg):
  `"Fel-Scarred (the guides' pick for most keys): in {SPELL:191427}, use Abyssal Gaze and Consuming Fire when they light up."`
  - Als ronde B wel een gedateerde Delve-bron vindt, mag de oude zin blijven.
- **quizAnswer:** verandert niet. HERO1 is geen quizstap.

### W5 - TWIJFEL

- **Kaart zegt:** "Your auto attacks fill Fury by themselves, but slowly. {SPELL:232893} and {SPELL:258920} give a quick extra scoop when you run dry, so your blades keep going."
- **Wat klopt:**
  - Auto attacks maken wél Fury. Demon Blades (203555) zit vast in de spec. GEMETEN, DB2 SpecializationSpells 577, 12.1.7.71423.
  - Maar alle drie de gidsen noemen dit de **hoofdbron**. GEMETEN:
    - Icy Veins (30 nov 2026): "Season 2 increased the passive generation through Demon Blades" en "Due to Demon Blades being the primary generation method".
    - Method (10 dec 2026): "Fury generation for Havoc is mainly coming from Demon Blades".
    - Wowhead (13 okt 2026): "maintain Melee uptime to continue generating fury through Demon Blades".
  - "But slowly" laat het klinken als een kleine bijzaak. Dat klopt niet met de gidsen. AFGELEID uit die drie citaten.
  - Felblade en Immolation Aura als extra Fury: klopt. GEMETEN:
    - Icy Veins: Felblade is "active generation", Immolation Aura is "backup generation".
    - Method: "Felblade and Immolation Aura also generate Fury".
- **Voorstel enUS:**
  `"Your auto attacks are your main source of Fury: they fill it by themselves. {SPELL:232893} and {SPELL:258920} give a quick extra scoop when you run dry, so your blades keep going."`
- **quizAnswer:** verandert niet. W5 is geen quizstap. S5 (de quizstap) blijft goed.

## Wat per OK-regel gemeten is (kort)

- **S1 / MISTAKE / W1:**
  - Metamorphosis pas als Eye Beam en Blade Dance op cooldown zijn. GEMETEN:
    - Icy Veins (30 nov 2026): "if Eye Beam and Death Sweep are both on cooldown" en "make absolutely sure that both Blade Dance and Eye Beam are on cooldown before pressing it".
    - Wowhead (13 okt 2026): "Cast Metamorphosis Once you have spent all reset abilities".
  - Chaotic Transformation (388112): "When you activate Metamorphosis, the cooldowns of Blade Dance and Eye Beam are immediately reset." GEMETEN, DB2.
- **S1 / W1, The Hunt:**
  - The Hunt vlak voor Eye Beam. GEMETEN:
    - Method (10 dec 2026): de buff van Eternal Hunt duurt 12 s, "try to only cast The Hunt if Eye Beam's remaining cooldown is less than 12 seconds".
    - Wowhead (Fel-Scarred): "Cast The Hunt when Eye Beam cooldown is less than 10 seconds".
  - Eternal Hunt (1270898): +100% op de volgende Eye Beam (s1 = 100). GEMETEN, DB2.
  - The Hunt: "Charge to your target". GEMETEN, DB2.
- **S2 / W2:**
  - Vengeful Retreat vlak voor Eye Beam. GEMETEN, Wowhead: "Cast Vengeful Retreat within 1 GCD before Eye Beam"; Method: "Vengeful Retreat paired with Eye Beam".
  - Demonic (213410): 5 s demon na Eye Beam. GEMETEN, DB2 (5000 ms) en Icy Veins.
  - Initiative (388108): meer crit, Vengeful Retreat zet het opnieuw klaar. GEMETEN, DB2. De exacte duur heb ik niet gemeten.
- **S3 / W3:**
  - Essence Break (258860): "Slash all enemies in front of you ..., causing Chaos Strike and Blade Dance to deal ... Chaos damage to them". GEMETEN, DB2 Spell.
  - Duur 4 s (6 s met tier). GEMETEN, Icy Veins.
  - Death Sweep: cooldown 9 s tegen 15 s voor Blade Dance. GEMETEN, DB2.
  - Death Sweep "dealing significantly more damage". GEMETEN, Icy Veins.
- **S4 / W4:**
  - Chaos Strike: "chance to refund ... Fury". GEMETEN, DB2.
  - "Always have enough Fury available to cast Blade Dance / Death Sweep and Eye Beam". GEMETEN, Icy Veins.
- **AOE / WAOE:**
  - Immolation Aura heeft 1 charge van 30 s; A Fire Inside (427775) geeft +1 charge. GEMETEN, DB2.
  - "With A Fire Inside, you should avoid sitting at 2 charges". GEMETEN, Icy Veins; Wowhead zegt hetzelfde.
  - Blade Dance: "nearby enemies ... Deals reduced damage beyond ... targets". Chaos Strike: "Slice your target". GEMETEN, DB2 Spell.
  - "Geen nieuwe charge laden als beide vol zijn" is de gewone regel voor charges. AFGELEID.
- **HERO2:**
  - Na Reaver's Glaive is de eerste van Chaos Strike/Blade Dance +10% en de tweede +20%. GEMETEN, Method.
  - In AoE eerst Chaos Strike, dan Blade Dance. GEMETEN, Wowhead. De volgorde op de kaart past daarbij.
- **TERMS:**
  - Metamorphosis geeft 20 s demon. GEMETEN, Icy Veins.
  - Chaos Strike wordt Annihilation en Blade Dance wordt Death Sweep. GEMETEN, Icy Veins en Method.

## Nieuwe bronregel en why-stempel (voorstel)

- source: `"Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026"`
- why: `why = { checked = "2026-12-14", interface = 120107 }` (zonder stampOnly: deze kaart is nu echt nagekeken)

## Notities voor ronde B

1. **HERO1 "Delves":** zoek een gedateerde bron (na 18 aug 2026) die een hero tree voor Delves noemt. Geen enkele gids noemt Delves.
2. **Raid-keuze verschilt per gids.** Dit staat niet op de kaart, maar let op als iemand een raid-zin toevoegt:
   - Wowhead: raid = Aldrachi Reaver.
   - Icy Veins: Aldrachi Reaver "leapfrog above" in raid.
   - Method: raid cleave = Fel-Scarred.
3. **Eternal Hunt-rangen verschillen per gids.** Ook niet op de kaart:
   - Icy Veins: 4 punten; punt 2 en 3 elk -15 s op The Hunt.
   - Method: 3 rangen; rang 2 is -30 s.
   - Het eerste punt (+100% op Eye Beam) is in beide gelijk.
4. **Aldrachi Reaver en The Hunt:** Method en Wowhead zeggen voor Aldrachi Reaver: "The Hunt if you do not have Reaver's Glaive". De S1-zin (The Hunt vlak voor Eye Beam) blijft in de kern waar (Method, algemeen bij Eternal Hunt). Kijk of je dat genoeg vindt.
5. **HERO1 gebruikt losse namen.** "Abyssal Gaze" en "Consuming Fire" staan zonder {SPELL:}-tag. Ids 452497 en 452487 bestaan, maar ik heb niet gemeten of dat de knoppen zijn die de speler indrukt.
   - Regel "clientnaam wint altijd": met een tag toont elke taal de clientnaam. Alleen doen als B die ids als knop bevestigt.
6. **Niet gemeten:**
   - De Wowhead-talentpagina, en het deel van de Wowhead-rotatiepagina na teken 15.000.
   - Of Chaotic Transformation, Demonic en A Fire Inside in elke aanbevolen build zitten. De talent-strings heb ik niet ontleed.
   - Method en Icy Veins beschrijven alle drie als gangbaar. De kaart zegt overal netjes "with the ... talent".
7. **Kleine opmerking bij MISTAKE.** Die zin zegt niet "with the Chaotic Transformation talent". Zonder dat talent is er geen reset. W1 zegt het wel. Volgens mij is dat genoeg, want Method noemt het een kern-talent. AFGELEID.
8. **Spec-lijst DB2.** Er staat ook een spell 320645 "Metamorphosis Rank 4" met dezelfde reset-tekst. Die staat NIET in SpecializationSpells 577. De kaart gebruikt terecht 388112. GEMETEN.

## Brontabel

| Bron | Datum / build | Wat ik eruit haalde | Status |
|---|---|---|---|
| Icy Veins, Havoc rotation (Wordup), icy-veins.com/wow/havoc-demon-hunter-pve-dps-rotation-cooldowns-abilities | "12.1.7", changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | prioriteit, Meta-regel, The Hunt/Eternal Hunt, A Fire Inside, Fury-regels, hero-keuze, Essence Break 4 s | GEMETEN, hele pagina gelezen |
| Method, Havoc Playstyle and Rotation (Seqq), method.gg/guides/havoc-demon-hunter/playstyle-and-rotation | 12.1.7, "Last Updated: 10th Dec, 2026" | prioriteitslijsten per hero, Fury vooral uit Demon Blades, Vengeful Retreat bij Eye Beam | GEMETEN |
| Method, Havoc Talents (Seqq), method.gg/guides/havoc-demon-hunter/talents | 12.1.7, "Last Updated: 10th Dec, 2026" | Eternal Hunt 12 s-regel, hero-keuze, Reaver's Glaive +10%/+20%, Chaotic Transformation, Demonic | GEMETEN |
| Wowhead, Havoc Rotation (Shadarek), wowhead.com/guide/classes/demon-hunter/havoc/rotation-cooldowns-pve-dps | "Updated: 2026/10/13", Midnight Season 2 | M+ = Fel-Scarred, raid = Aldrachi Reaver; The Hunt < 10 s voor Eye Beam; Vengeful Retreat 1 GCD voor Eye Beam | GEMETEN, eerste 15.000 tekens (via Exa) |
| Wowhead, Havoc Talents | - | - | NIET GEMETEN |
| DB2 via gamedata.py (wago.tools), retail | build 12.1.7.71423 (wago, 12 dec 2026) | SpellName, Spell (teksten), cooldowns, charges, TraitDefinition/TraitNode (boom 854), SpecializationSpells 577 | GEMETEN |
| Code `Modules/PlayCards.lua`, GetPlayCardQuiz | huidige werkmap, 14 dec 2026 | quizregels; quizAnswer van 577 | GEMETEN |
