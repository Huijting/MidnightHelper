# Ronde A — speelkaart 267 Destruction Warlock (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb de oude WHY-verslagen onder `docs/` bewust NIET gelezen. Alleen het Elemental Shaman-verslag heb ik gelezen, voor de vorm.
Ronde B kan de oude verslagen naast dit verslag leggen. `tools/_probe.py` heb ik niet gebruikt (opdracht). Wel de
DB2-bestanden in de cache (`%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`) en de Wowhead-tooltips (JSON).

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

Korte woorden: CB = Chaos Bolt, RoF = Rain of Fire, SB = Shadowburn, Imm = Immolate, Conflag = Conflagrate,
FC = Fiendish Cruelty (talent: soms een gratis Shadowburn), HC = Hellcaller, Diab = Diabolist,
"pandemic" = verversen in de laatste 30% van een DoT zonder tijd te verliezen.

## Uitslag

- **17 sleutels nagekeken: 13 OK, 0 FOUT, 4 TWIJFEL.**
- **TWIJFEL:**
  - **AOE (de belangrijkste):** de aantallen voor {SPELL:5740}. De kaart zegt: 3 of meer, 4 of meer als Hellcaller.
    Dat is precies Wowhead (13 okt). Maar Method (5 dec, de enige gids die 12.1.7 noemt) zegt: Diabolist **geen** RoF
    vóór 8 of meer doelen, en ook dan misschien CB. Hellcaller: RoF in AoE als je anders over de 5 Soul Shards gaat
    (geen aantal). Icy Veins (12 okt, nagekeken voor 12.1.5) zegt RoF bij 4+ en (lager in de lijst) bij 3+.
    De bronnen spreken elkaar dus tegen. De kaart zelf zegt in HERO2 al "even on packs" CB voor Diabolist. GEMETEN (3 gidsen).
  - **S4 (klein):** "{SPELL:17877} when it lights up". Of de knop van SB oplicht (met FC of onder 20%): NIET GEMETEN.
    In DB2 SpellActivationOverlay (12.1.7.71423) vond ik geen rij voor 17877 of 1245633. Een lege zoektocht bewijst niets
    (de knop kan ook oplichten via een andere weg). De gidsen zeggen: SB met FC of in execute tegen overcap (Method),
    "when available" (Icy Veins, Wowhead).
  - **HERO1 (klein):** "Hellcaller (best in raids)". Geen gids van na 18 aug zegt letterlijk "best in raids".
    Icy Veins (12 okt): HC "best for Single Target". Wowhead talent-pagina (13 okt): de naam van de raid-keuze viel weg
    in mijn kopie (NIET GEMETEN). Method: geen hero-advies. De mechaniek van HERO1 klopt wel (GEMETEN, tooltips).
  - **HERO2 (klein):** "Diabolist (best in dungeons)". Icy Veins (12 okt): Diab "best for AoE". Wowhead (13 okt, M+):
    "Both ... offer good attributes for Mythic+"; de ene is sterker op 1 doel en verspreide groepjes, de andere (die met de
    Diabolic Ritual-demonen, dus Diab, AFGELEID) "performs better in stacked cleave and AoE". "Best in dungeons" is dus te
    stellig. De mechaniek van HERO2 klopt wel (GEMETEN, tooltips 428514, 432795, 428522, 434635).
- **OK:** IDEA, S1, S2, S3, S5, MISTAKE, W1, W2, W3, W4, W5, WAOE en TERMS.
- **Voorstellen (enUS), alleen als ronde B de twijfel bevestigt:**
  - AOE (volgt Method voor Diab, Wowhead voor HC; elke spell 1 keer):
    `2 enemies: {SPELL:80240} on the second one (if you have it), so your spells hit both. Big packs close together (4 or more as Hellcaller, 8 or more as Diabolist): {SPELL:5740} instead of {SPELL:116858}.`
    Let op: zonder hero-talent (onder max level) staat er dan geen aantal meer. Wil ronde B dat houden, dan:
    `... 3 or more close together (4 or more as Hellcaller, 8 or more as Diabolist): {SPELL:5740} instead of {SPELL:116858}.`
    (Die "3 or more" komt alleen uit Wowhead 13 okt.)
  - S4: `Close to 5 Soul Shards: {SPELL:116858}. {SPELL:17877} when it is free, or when the enemy is below 20% and you are close to 5.`
    Of: tekst houden en in het spel kijken of de SB-knop oplicht met FC. Is dat zo, dan is S4 OK.
  - HERO1: alleen "(best in raids)" vervangen door "(best on one target)".
  - HERO2: alleen "(best in dungeons)" vervangen door "(best on big packs)". Extra (niet nodig, wel netter):
    "it becomes Ruination" → "it becomes {SPELL:434635}", zodat elke taal de clientnaam krijgt.
- **quizAnswer** (nu `{ [4] = 116858, AOE = 5740 }`):
  - Let op: de opdracht zei "de eerste {SPELL}". De code pakt de **laatste** {SPELL} van een stap (GEMETEN:
    `Modules/PlayCards.lua` regel 33-35 in de kop, en de lus in regel 642-644 die `answer` steeds overschrijft).
  - S1 geen override: de quiz vraagt 1122 (Summon Infernal). Staat 1 keer. Actieve knop. In orde (AFGELEID uit de code).
  - S2 geen override: de quiz vraagt 348 (Immolate). Staat 1 keer. Actieve knop. In orde.
    Maar: een Hellcaller heeft Wither (445468) in plaats van Immolate ("Replaces Immolate", tooltip 445468, GEMETEN).
    Of `ns.PlayCardKnowsSpell(348)` dan waar is, of dat de quiz S2 voor HC overslaat: NIET GEMETEN (code- of spelvraag voor ronde B).
  - S3 geen override: de quiz vraagt 17962 (Conflagrate), de laatste {SPELL} in S3. Staat 1 keer. Actieve knop.
    Soul Fire staat vóór "If you took it" en is een talent; daarom is Conflagrate als antwoord juist goed (AFGELEID).
  - `[4] = 116858`: staat 1 keer in S4. Nodig, want zonder override zou de quiz 17877 vragen (SB, een talent). In orde.
  - S5 geen override: de quiz vraagt 29722 (Incinerate). Staat 1 keer. In orde.
  - `AOE = 5740`: staat 1 keer in AOE. Nodig, want de laatste {SPELL} van AOE is 116858. In orde.
  - Geen stap noemt dezelfde spell 2 keer. Geen antwoord is een passief talent (alle 6 zijn knoppen; tooltips GEMETEN).
  - De quiz vraagt 6 verschillende spells: Summon Infernal, Immolate, Conflagrate, Chaos Bolt, Incinerate, Rain of Fire.
  - Mijn voorstellen voor AOE en S4 houden 5740 en 116858 elk 1 keer per stap. **Advies: quizAnswer zo laten.**
- **Bronregel van de kaart:** nu "Icy Veins 31 Aug · Method 15 Aug · Wowhead 12 Aug 2026". Die is verouderd.
  Voorstel: `source = "Icy Veins 12 Oct · Method 5 Dec · Wowhead 13 Oct 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` eruit).
- **Notities voor ronde B (geen fout op de kaart):**
  - Method-datum: mijn kopie van vandaag (Exa) zegt "Last Updated: 5th Dec, 2026". Een eerdere ophaling in deze
    sessie las "10th Dec". Kijk de datum even na voor de bronregel.
  - Icy Veins is nog "Reviewed for Patch 12.1.5" (12 okt). Er is geen Icy Veins-versie voor 12.1.7 gevonden.
  - Wowhead-rotatie (13 okt) is ook nog van vóór 12.1.7. Alleen Method noemt 12.1.7.
  - De volgorde S3 (Soul Fire, Conflag) vóór S4 (CB tegen overcap): Method en Wowhead zetten CB-tegen-overcap hoger dan
    Soul Fire. Op de kaart sluiten de voorwaarden elkaar bijna uit (Soul Fire onder 4, CB bij bijna 5). Conflag geeft een
    halve Soul Shard (5 fragments); bij 4 shards ga je dan niet over 5 heen. Geen verlies, AFGELEID.
  - Summon Infernal: tooltip 2 min. Method: 90 sec met het talent Inferno. De kaart zegt "whenever it is ready": klopt allebei.
  - Shadowburn (17877) en Rain of Fire (5740) zijn talenten (tooltip "Talent"). De kaart zegt niet "if you have it" bij
    S4 en AOE. Voor de quiz geen probleem (skipUnknown). Voor de tekst: klein, geen actie nodig.
  - Er zijn twee spells met de naam Fiendish Cruelty: 1245633 (de kaart; het juiste: gratis SB op elk doel) en 456943
    (oud of ander: cooldown-korting als SB niet doodt). De kaart gebruikt de goede (GEMETEN, tooltips).
- **Wat niet op de kaart staat (geen fout):**
  - Malevolence: zo veel mogelijk spenders tijdens Malevolence (Method). HERO1 zegt "spend Soul Shards while it lasts": klopt.
  - Diab: Ruination niet te lang vasthouden; liefst als er veel adds bij elkaar staan (Method, Wowhead). Niet gebruiken op
    een groepje dat bijna dood is (Wowhead).
  - Havoc of Mayhem: dubbele Soul Shards uit generators (Method, Icy Veins, Wowhead).
  - Cataclysm, Channel Demonfire, Infernal Bolt: staan wel in de lijst van Icy Veins, niet op de kaart. Goed voor een beginnerskaart.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Method, Playstyle — https://www.method.gg/guides/destruction-warlock/playstyle-and-rotation | "Patch 12.1.7 Last Updated: 5th Dec, 2026" (Exa-kopie 14 dec; eerder in deze sessie "10th Dec" gelezen) | HC: Wither verversen in pandemic, nooit laten aflopen > Infernal > Malevolence (zo veel mogelijk spenders) > SB met FC of tegen overcap in execute > CB tegen overcap > Soul Fire (liefst met Backdraft) > Conflag (niet op 2 charges zitten) > Incinerate. "In AoE as Hellcaller you cast Rain Of Fire as your preferred spender when you would otherwise overcap on Soul Shards." Diab: CB om Demonic Art te gebruiken en Diabolic Ritual opnieuw te starten > Imm (pandemic) > Infernal > SB > CB tegen overcap > Soul Fire > Conflag > Incinerate. "In AoE as Diabolist you should not consider casting Rain Of Fire until 8+ targets." Havoc "as soon as a second target spawns". Infernal 90 sec met Inferno. Malevolence "should just be cast on cooldown". Geen hero-advies voor raid of M+. |
| Icy Veins, Destruction rotation — https://www.icy-veins.com/wow/destruction-warlock-pve-dps-rotation-cooldowns-abilities | "Last Updated: Oct 12, 2026"; changelog "12 Oct. 2026: Reviewed for Patch 12.1.5" | Hero: HC best voor Single Target, Diab best voor AoE. Lijst 1 doel: Imm/Wither > Infernal > Malevolence > SB "whenever available" > Soul Fire onder 4 shards > CB bijna vol > Cataclysm > Infernal Bolt onder 4 > Channel Demonfire > Conflag op 2 charges > Conflag > Incinerate. Meer doelen: "Rain of Fire if 4+ targets" hoog, "Rain of Fire if 3+ targets" lager; aantallen hangen af van talenten. Pandemic Imm: 5,4 sec (6,3 sec met Scalding Flames). Havoc: generators geven dubbel. Infernal stunt bij landen en geeft Soul Shards. |
| Wowhead, Rotation — https://www.wowhead.com/guide/classes/warlock/destruction/rotation-cooldowns-pve-dps (Loozy) | "Updated: 2026/10/13" | HC 1 doel: Wither bijhouden > SB als beschikbaar en bijna vol > CB tegen overcap > Soul Fire onder 4 > Conflag onder 2 charges > Conflag > Incinerate. Diab 1 doel: Imm > SB > CB tegen overcap > ... AoE: RoF op 3+ zonder Havoc; met Havoc CB tot 5 doelen. HC-deel: "On 1-3 targets, spend Soul Shards on Chaos Bolt. On 4+ use Rain of Fire." Diab: demonen oproepen met CB; "Demonic Art: Pit Lord ... turns your next Chaos Bolt into Ruination ... cast this on the mob where it's going to hit the most targets". |
| Wowhead, Talent Builds — https://www.wowhead.com/guide/classes/warlock/destruction/talent-builds-pve-dps (Loozy) | "Updated: 2026/10/13" | Raid: "[naam weggevallen] is the best choice for single-target and cleave in raids" (NIET GEMETEN welke hero). M+: "Both ... offer good attributes for Mythic+"; de ene sterker op 1 doel en verspreide groepjes, de andere beter "in stacked cleave and AoE. This is largely because of the Diabolic Ritual rotational demons" (= Diab, AFGELEID). Delves: allebei goed. |
| Wowhead-tooltips (JSON) — https://nether.wowhead.com/tooltip/spell/&lt;id&gt; | opgehaald 14 dec 2026 (live) | Alle spells van de kaart, plus 428514, 432795, 428522, 434635, 456943. Zie de tabel Spell-ids. |
| DB2 SpellName, SpellPower, PowerType, SpellActivationOverlay (wago.tools-cache) | build 12.1.7.71423 | Namen van alle id's; kosten CB 20, RoF 30, SB 10 (= 2, 3 en 1 Soul Shard); Soul Shards: MaxBasePower 50, DisplayModifier 10 (= 5 shards van 10 fragments); overlay-rij alleen voor Ruination (433885 → 434635). |
| Code — `Modules/PlayCards.lua` | huidige werkmap | Regel 366-372 (kaart 267), regel 33-35 en 642-697 (quiz). |

## Spell-ids

Alle namen GEMETEN in DB2 SpellName 12.1.7.71423. Tooltip-tekst GEMETEN in Wowhead-JSON (14 dec 2026).

| id | Clientnaam | Op de kaart in | Wat ik verder mat |
|---|---|---|---|
| 1122 | Summon Infernal | S1, W1 | Talent, 2 min cd. Stunt alle vijanden bij landen 2 sec. Infernal blijft 30 sec, schaadt vijanden dichtbij elke 2 sec, geeft 1 Soul Shard Fragment per sec. |
| 348 | Immolate | S2, W2, W3, TERMS, HERO1 | 1,5 sec cast, DoT 18 sec. Elke tick geeft 1 fragment; bij crit 50% kans op 1 extra. Pandemic 30% = 5,4 sec (AFGELEID; Icy Veins zegt ook 5,4). |
| 6353 | Soul Fire | S3, W3 | Talent, 3 sec cast, 45 sec cd. "Generates 1 Soul Shard." Zet Immolate op (Wither voor HC). |
| 17962 | Conflagrate | S3, W3, TERMS | Talent, instant, 2 charges, 12,96 sec recharge. Geeft 5 fragments en Backdraft. |
| 196406 | Backdraft | W3 | Volgende Incinerate, Chaos Bolt of Soul Fire 30% kortere cast. Max 2 charges (4 met Flashover). |
| 116858 | Chaos Bolt | IDEA, S4, W4, AOE, TERMS, HERO2 | Talent, kost 2 Soul Shards (SpellPower 20), 3 sec cast, altijd een crit ("dealing a critical strike"). |
| 17877 | Shadowburn | S4, W4 | Talent, kost 1 Soul Shard (SpellPower 10), instant. Alleen op vijanden onder 20%. Geeft de shard terug als het doel binnen 5 sec sterft. |
| 1245633 | Fiendish Cruelty | W4 | Talent. Crits van CB, Conflag of Incinerate: 10% kans dat de volgende SB (binnen 30 sec) geen shard kost en op elk doel mag. |
| 29722 | Incinerate | S5, W5, TERMS | 2 sec cast, geen cooldown. 2 fragments, plus 1 bij crit. |
| 80240 | Havoc | AOE, WAOE | Talent, 30 sec cd, 15 sec. Spells op 1 doel raken het Havoc-doel ook, voor 50% (57 of 60% met talenten). |
| 5740 | Rain of Fire | AOE, WAOE, TERMS | Talent, kost 3 Soul Shards (SpellPower 30), instant, 8 sec, alle vijanden in het gebied. |
| 445468 | Wither | HERO1 | Talent (HC). Voor Destruction: "Replaces Immolate". 18 sec. Fragments zoals Immolate. |
| 442726 | Malevolence | HERO1 | Talent (HC), 1 min cd, 20 sec. +8% haste; elke shard-spender geeft Wither 1 stack extra. |
| 434635 | Ruination | (niet als {SPELL}; HERO2 noemt het in gewone tekst) | De cast: 1,5 sec, 40 yd, meteoor op alle vijanden binnen 8 yd, roept 1 Diabolic Imp op. Talent 428522: "Summoning a Pit Lord causes your next Chaos Bolt to become Ruination." |
| 428514 | Diabolic Ritual | (niet op de kaart) | CB, RoF of SB geeft Diabolic Ritual (20 sec). Daarna Demonic Art: de volgende CB, RoF of SB roept een Overlord, Mother of Chaos of Pit Lord op. |
| 432795 | Demonic Art: Pit Lord | (niet op de kaart) | "Your next Soul Shard spent summons a Pit Lord"; buff 1 minuut. |

Soul Shards in DB2 PowerType 12.1.7.71423: `SOUL_SHARDS`, MaxBasePower 50, DisplayModifier 10 (GEMETEN). Dat is 5 shards
van elk 10 fragments (AFGELEID).

## Per sleutel

### PLAYCARD_267_IDEA — OK
"Build Soul Shards with fire spells, then spend them on a huge {SPELL:116858}."
- Immolate, Conflagrate, Incinerate en Soul Fire maken shards (tooltips, GEMETEN). CB kost 2 en crit altijd (GEMETEN).
- Bouwen en uitgeven is de kern bij alle drie de gidsen (GEMETEN).

### PLAYCARD_267_S1 — OK
"Your big moment: {SPELL:1122} whenever it is ready."
- Infernal staat hoog bij alle drie de gidsen (GEMETEN). Cooldown 2 min, 90 sec met Inferno (tooltip en Method, GEMETEN).

### PLAYCARD_267_S2 — OK
"Keep {SPELL:348} on the target. Renew it when about 5 seconds are left."
- DoT 18 sec (tooltip, GEMETEN). Pandemic 5,4 sec (Icy Veins, GEMETEN). "About 5" past daarbij (AFGELEID).
- Method en Wowhead: verversen in het pandemic-venster (GEMETEN). Voor HC is het Wither; dat zegt HERO1.

### PLAYCARD_267_S3 — OK
"If you took it: {SPELL:6353} whenever it is ready, below 4 Soul Shards. {SPELL:17962} before its charges are full."
- Soul Fire onder 4 shards: Icy Veins en Wowhead (GEMETEN). Soul Fire geeft 1 hele shard (tooltip, GEMETEN).
- Conflag niet op 2 charges laten zitten: Method, Icy Veins, Wowhead (GEMETEN). 2 charges (tooltip, GEMETEN).

### PLAYCARD_267_S4 — TWIJFEL (klein)
"Close to 5 Soul Shards: {SPELL:116858}. {SPELL:17877} when it lights up."
- CB tegen overcap: alle drie de gidsen (GEMETEN).
- SB: Method "with Fiendish Cruelty or to avoid overcapping Soul Shards in execute"; Wowhead "when available and about to
  cap"; Icy Veins "whenever available" (GEMETEN).
- "When it lights up": of de knop oplicht bij FC of onder 20%: NIET GEMETEN. Geen rij in SpellActivationOverlay voor
  17877 of 1245633 (GEMETEN), maar dat bewijst niets.
- Voorstel staat in de Uitslag.

### PLAYCARD_267_S5 — OK
"Nothing else? {SPELL:29722}: it makes Soul Shards."
- Incinerate is de laatste in elke lijst (GEMETEN). Geeft 2 fragments, 3 bij crit (tooltip, GEMETEN).

### PLAYCARD_267_AOE — TWIJFEL
"2 enemies: {SPELL:80240} on the second one (if you have it), so your spells hit both. 3 or more close together (4 or more as Hellcaller): {SPELL:5740} instead of {SPELL:116858}."
- Havoc bij 2 doelen: Method "as soon as a second target spawns" (GEMETEN). Tooltip: spells raken ook het Havoc-doel (GEMETEN).
- 3+ en HC 4+: Wowhead 13 okt (GEMETEN). Icy Veins 12 okt: 4+ en 3+ (GEMETEN).
- Method 5 dec (12.1.7): Diab RoF pas bij 8+; HC RoF als je anders overcapt (GEMETEN). Dat botst met "3 or more" voor Diab.
- Voorstel staat in de Uitslag. Ronde B kiest welke bron wint.

### PLAYCARD_267_MISTAKE — OK
"Sitting on 5 Soul Shards: every new one you make is lost."
- Max 5 shards (PowerType 50 / 10, GEMETEN en AFGELEID). Method: "we should aim to never overcap on resources" (GEMETEN).

### PLAYCARD_267_HERO1 — TWIJFEL (klein, alleen het label)
"Hellcaller (best in raids): {SPELL:348} becomes {SPELL:445468}. {SPELL:442726} on cooldown; spend Soul Shards while it lasts."
- Wither "Replaces Immolate" (tooltip 445468, GEMETEN). Malevolence 1 min cd, elke spender +1 Wither-stack (tooltip, GEMETEN).
- Method: Malevolence "on cooldown", "as many Soul Shard spenders during Malevolence as possible" (GEMETEN).
- "Best in raids": geen bron zegt dit letterlijk. Icy Veins: HC best op 1 doel (GEMETEN). Wowhead raid-keuze: naam viel weg (NIET GEMETEN).

### PLAYCARD_267_HERO2 — TWIJFEL (klein, alleen het label)
"Diabolist (best in dungeons): when a demon is ready to come out, cast {SPELL:116858}, even on packs: it calls the demon. After a Pit Lord it becomes Ruination: press it."
- Demonic Art: de volgende CB, RoF of SB roept de demon op (tooltip 428514 en 432795, GEMETEN). CB is wat Method en
  Wowhead aanraden (GEMETEN). "Even on packs" past bij Method (geen RoF vóór 8+, GEMETEN).
- Na een Pit Lord wordt de volgende CB Ruination (tooltip 428522, GEMETEN). Ruination raakt alle vijanden binnen 8 yd (434635, GEMETEN).
- "Best in dungeons": Wowhead zegt allebei goed in M+, Diab beter bij opeengepakte groepen (GEMETEN). Icy Veins: Diab best
  bij AoE (GEMETEN). "Best in dungeons" is te stellig (AFGELEID).

### PLAYCARD_267_W1 — OK
"{SPELL:1122} drops a big fire demon that stuns the enemies where it lands. While it stays, it burns everything near it and slowly gives you Soul Shards."
- Tooltip 1122: stun 2 sec bij landen, schade aan vijanden dichtbij elke 2 sec, 1 fragment per sec (GEMETEN).

### PLAYCARD_267_W2 — OK
"{SPELL:348} keeps burning, and every burn tick gives you a piece of a Soul Shard. Renewing it in the last few seconds is safe: the time that was left is added on."
- Tooltip 348: elke tick 1 fragment (GEMETEN). Pandemic 5,4 sec (Icy Veins, GEMETEN). "Last few seconds" valt daarbinnen (AFGELEID).

### PLAYCARD_267_W3 — OK
"If you took {SPELL:6353}, it gives you a whole Soul Shard at once and puts {SPELL:348} on too. {SPELL:17962} gives a piece and gives you {SPELL:196406}: your next slow spell casts faster. When its charges are full it stops filling, so do not let it wait."
- Soul Fire: "Generates 1 Soul Shard", zet Immolate op (tooltip, GEMETEN). Conflag: 5 fragments en Backdraft (GEMETEN).
- Backdraft: volgende Incinerate, CB of Soul Fire 30% sneller (tooltip 196406, GEMETEN). 2 charges (GEMETEN).

### PLAYCARD_267_W4 — OK
"{SPELL:116858} costs 2 Soul Shards and always crits, so spend on it before you hit the cap of 5. {SPELL:17877} normally only works on enemies below 20% health, but {SPELL:1245633} sometimes makes it free and usable on any enemy: then you can press it."
- CB: kost 20 = 2 shards (SpellPower, GEMETEN), altijd crit (tooltip, GEMETEN). Cap 5 (PowerType, GEMETEN/AFGELEID).
- SB onder 20% (tooltip 17877, GEMETEN). FC 1245633: 10% kans, gratis en op elk doel (tooltip, GEMETEN).

### PLAYCARD_267_W5 — OK
"{SPELL:29722} has no cooldown and gives you a piece of a Soul Shard every cast, a bit more when it crits."
- Tooltip 29722: geen cooldown, 2 fragments plus 1 bij crit (GEMETEN).

### PLAYCARD_267_WAOE — OK
"{SPELL:80240} makes your single-target spells also hit a second enemy, and those extra hits make Soul Shards too. {SPELL:5740} costs 3 Soul Shards but hurts every enemy standing in it."
- Havoc-tooltip: spells op 1 doel raken ook het Havoc-doel (GEMETEN). Dubbele shards met Havoc: Icy Veins, Method, Wowhead (GEMETEN).
- RoF kost 30 = 3 shards (SpellPower en tooltip, GEMETEN), raakt alle vijanden in het gebied (GEMETEN).

### PLAYCARD_267_TERMS — OK
"Soul Shards are your Warlock power: you can hold at most 5. As Destruction you build them in pieces called Soul Shard Fragments (10 make one Soul Shard): {SPELL:29722}, {SPELL:17962} and {SPELL:348} add them. {SPELL:116858} spends 2, {SPELL:5740} spends 3."
- PowerType SOUL_SHARDS: MaxBasePower 50, DisplayModifier 10 (GEMETEN) = 5 shards van 10 fragments (AFGELEID).
- Incinerate, Conflag en Immolate geven fragments (tooltips, GEMETEN). CB 2, RoF 3 (SpellPower, GEMETEN).
