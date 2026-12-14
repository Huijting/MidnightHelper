# Ronde B - Unholy Death Knight (specID 252) - speltips 12.1.7

Onafhankelijke tweede controle (Opus), 14 Dec 2026. Read-only: geen code of locales veranderd.
Gelezen: `Locales/enUS.lua` regels 2173-2189 (PLAYCARD_252_*) en `Modules/PlayCards.lua` regels 190-197.
Het oordeel hieronder is klaar gemaakt VOORDAT ik `RONDE_A_252_UNHOLY_DK.md` las. Ronde A heb ik pas daarna gelezen,
alleen voor de tabel "A vs B" onderaan. Andere bestanden onder `docs/` heb ik niet gelezen.

Labels: **GEMETEN** = gezien in een genoemde, gedateerde bron. **AFGELEID** = mijn eigen redenering.

## Bronnen

| Code | Bron | Datum | URL |
|---|---|---|---|
| IV | Icy Veins, Unholy DK rotation (Taeznak). "Last Updated: Nov 30, 2026", "12.1.7"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | 30 Nov 2026 | https://www.icy-veins.com/wow/unholy-death-knight-pve-dps-rotation-cooldowns-abilities |
| ME | Method, Unholy DK playstyle and rotation (Taeznak). "Patch 12.1.7 Last Updated: 2nd Dec, 2026" | 2 Dec 2026 | https://www.method.gg/guides/unholy-death-knight/playstyle-and-rotation |
| WH | Wowhead, Unholy DK rotation guide (Taeznak). "Updated: 2026/10/13", "Midnight Season 2" | 13 Oct 2026 (ouder dan IV/ME) | https://www.wowhead.com/guide/classes/death-knight/unholy/rotation-cooldowns-pve-dps |
| TT | Live spell-tooltips via nether.wowhead.com/tooltip/spell/<id> | opgehaald 14 Dec 2026 | zie per spell |

Let op: de kaart zelf noemt als bron "Icy Veins 12 Oct - Method 13 Oct - Wowhead 13 Oct 2026", gecontroleerd 2026-11-09,
interface 120105 (PlayCards.lua). IV en ME zijn sindsdien bijgewerkt voor 12.1.7. GEMETEN.

## Kort oordeel per sleutel

| Sleutel | Oordeel | Kern |
|---|---|---|
| IDEA | OK | |
| S1 | **FOUT** | "press that too" zegt niet WANNEER. Alle drie de gidsen: Blightfall vlak voor het einde van Dark Transformation, daarna Putrefy. |
| S2 | OK | |
| S3 | **TWIJFEL** | Alle drie de gidsen zetten Festering Scythe (als het effect bijna weg is) boven Necrotic Coil. "its buff on you": bronnen zeggen buff (IV/WH) of debuff op het doel (ME); tooltip zegt "on targets hit". |
| S4 | OK | |
| S5 | OK | |
| AOE | **TWIJFEL** | "3 or more" klopt buiten Forbidden Knowledge (ME, deel van IV). Tijdens Forbidden Knowledge pas vanaf 4 (ME en IV). IV spreekt zichzelf tegen (3+ en 4+). |
| MISTAKE | OK | |
| HERO1 | OK | |
| HERO2 | OK | |
| W1 | OK | |
| W2 | OK | |
| W3 | OK | |
| W4 | OK | |
| W5 | OK | |
| WAOE | OK (met AOE-kanttekening) | Mechaniek klopt; drempel volgt AOE. |
| TERMS | **TWIJFEL** | "the number on the Scourge Strike button shows how many are left" vond ik in geen enkele bron. |
| (Soul Reaper) | Omissie, geen FOUT | Staat hoog in IV/ME/WH, maar ontbreken laat de beginner niets verkeerds doen. Zie vraag 4. |

## Per sleutel

### IDEA - OK
Kaart: "Build Lesser Ghouls with Festering Strike, use them with Scourge Strike, and spend Runic Power on Death Coil."
- GEMETEN (TT 85948, 14 Dec 2026): Festering Strike "corrupt your weapon with blight, causing your next 2-3 Scourge Strikes to summon a Lesser Ghoul."
- GEMETEN (IV, 30 Nov 2026): "spending Runic Power on Death Coil (Single Target) and Epidemic (AoE)".

### S1 - FOUT (timing van Blightfall ontbreekt)
Kaart: "Dark Transformation when ready, every second time together with Army of the Dead: your big moment. With the Blightfall talent, its button then turns into Blightfall: press that too."
- Eerste deel OK. GEMETEN (IV, 30 Nov 2026): Dark Transformation "Aligning it with Army of the Dead every second time"; cooldown-tabel AotD + DT samen op 0:00, 1:30, 3:00, alleen DT op 0:45, 2:15, 3:45. GEMETEN (TT 1233448): 45 sec cooldown; TT 42650: 1.5 min cooldown. GEMETEN (WH, 13 Oct 2026): "hit Dark Transformation as soon as possible after it comes off cooldown once between every Army of the Dead cast."
- Knop wordt Blightfall: GEMETEN (IV): "Once you use Dark Transformation, your Dark Transformation turns into Blightfall."
- Timing - hier zit de fout:
  - GEMETEN (IV, 30 Nov 2026), single-target-prioriteit punt 3: "Use Blightfall just before Dark Transformation ends, follow up with Putrefy". Punt 2: "Use Blightfall just before Soul Reaper ends, follow up with Putrefy". Uitleg: "stack up your DoTs to as high of a duration as possible and then consume them... you use Blightfall towards the end of Dark Transformation".
  - GEMETEN (WH, 13 Oct 2026): "Cast Blightfall just before your trinket effect ends or about 15 seconds into Dark Transformation, whichever comes first."
  - GEMETEN (ME, 2 Dec 2026), San'layn-opener: "12. Blightfall just before Soul Reaper's debuff expires". In de ME-prioriteitslijsten staat Blightfall niet.
  - GEMETEN (TT 1271967): "Consume 100% of your plagues around you and deal 100% of their remaining damage instantly. Grants 1 charge of Putrefy."
  - GEMETEN (TT 1233448): Dark Transformation duurt 15 sec; "Death Coil and Epidemic extends the duration of this effect by 1.0 sec."
- AFGELEID: wie "press that too" leest, drukt Blightfall meteen na Dark Transformation. Dan eet hij zijn plagues op terwijl ze nog lang zouden lopen, terwijl Death Coils ze tijdens Dark Transformation juist langer maken. Geen plague = geen Sudden Doom-procs (TT 49530) tot hij opnieuw Outbreak drukt. Dat is precies wat MISTAKE afraadt. Alle drie de gidsen zeggen "aan het eind". Dus een beginner doet het verkeerd.
- AFGELEID, niet gemeten: of de Blightfall-knop terugvalt naar Dark Transformation als die afloopt. IV "just before Dark Transformation ends" wijst erop dat je hem alleen tijdens Dark Transformation hebt.
- Voorstel (EN):
  > "{SPELL:1233448} when ready, every second time together with {SPELL:42650}: your big moment. With the Blightfall talent, its button then turns into {SPELL:1271967}: press that just before {SPELL:1233448} ends, then {SPELL:1247378}."
  "then Putrefy" is GEMETEN (IV "follow up with Putrefy"; TT "Grants 1 charge of Putrefy"). De Soul Reaper-variant ("just before Soul Reaper ends") laat ik voor een beginner weg; IV zet die wel 1 plek hoger.

### S2 - OK
Kaart: "Keep your disease on the target with Outbreak. While Dark Transformation runs, press Putrefy (with the Commander of the Dead talent it hits harder then)."
- GEMETEN (IV): "Outbreak to maintain plagues"; "Use Putrefy if your Dark Transformation buff is active." GEMETEN (ME Rider ST punt 8, WH ST punt 8): "Putrefy if Dark Transformation is active".
- GEMETEN (TT 390259): "Dark Transformation empowers your [...] Lesser Ghouls for 30 sec, increasing their damage by 25%." GEMETEN (TT 1247378): Putrefy "Summon a Lesser Ghoul to strike the enemy... and have them explode". GEMETEN (IV): "large buff to the ability that you get via Commander of the Dead".
- Kanttekening (geen fout): ME laat Putrefy ook buiten Dark Transformation toe bij 2 charges ("Putrefy if 2 charges and Soul Reaper on CD") en wil 1 charge bewaren. IV: "Do not use the charges (even at 3 stacks) in the window after your Dark Transformation ended". De gidsen verschillen; de simpele kaartregel is veilig. ME punt 1 zegt Outbreak alleen "if VP not active and Blightburst not talented"; wat Blightburst doet heb ik niet gemeten. IV zet Outbreak gewoon in de lijst. Kaart blijft OK.

### S3 - TWIJFEL (volgorde Scythe/Necrotic Coil en "buff on you")
Kaart: "Death Coil when it lights up. During Forbidden Knowledge it turns into Necrotic Coil: after Putrefy, that is your best button. Festering Scythe (it follows Festering Strike) when its buff on you (your plagues tick faster) is almost gone."
- Volgorde in de gidsen (GEMETEN):
  - IV ST (30 Nov): 5 Festering Scythe "if its buff is close to, or has fallen off" > 6 Soul Reaper > 7 Putrefy tijdens DT > 8 "Death Coil when you have a Sudden Doom proc or Forbidden Knowledge is active..." > 11 Death Coil.
  - ME Rider ST (2 Dec): 5 Festering Scythe "if any target is missing the debuff or it is about to expire" > 6 Necrotic Coil > 7 Death Coil bij Sudden Doom > 8 Putrefy tijdens DT > 11 Death Coil.
  - WH ST (13 Oct), tijdens Forbidden Knowledge: 4 Putrefy on cooldown > 5 Festering Scythe "if its buff is about to expire" > 6 Necrotic Coil. Buiten FK: 8 Putrefy tijdens DT > 9 Scythe > 10 Death Coil bij Sudden Doom.
- "after Putrefy, Necrotic Coil is your best button": klopt met IV en WH (Putrefy boven Necrotic Coil). ME zet Necrotic Coil boven Putrefy. Kleine afwijking.
- Maar: alle drie zetten Festering Scythe-als-het-bijna-weg-is BOVEN Necrotic Coil en Death Coil. De kaart noemt Scythe als laatste en noemt Necrotic Coil "your best button". AFGELEID: als beide klaar zijn, drukt de beginner Necrotic Coil en laat Scythe even vallen. IV: Scythe is "absolutely vital" omdat snellere ticks meer Sudden Doom- en Forbidden Knowledge-procs geven. Klein verlies, daarom TWIJFEL en geen FOUT.
- "its buff on you": GEMETEN (TT 458128): "hastening all of your plagues on targets hit to deal damage 35% faster for 25 sec". Dat is een effect op de getroffen doelen. IV zegt "buff on yourself", WH "its buff", ME "debuff" op het doel. Waar het in beeld staat (eigen buffbalk of debuff op het doel), heb ik niet gemeten. AFGELEID: als het een debuff op de vijand is, zoekt de beginner vergeefs op zijn eigen buffbalk.
- "it follows Festering Strike": GEMETEN (IV): "Manage your Festering Scythe buff by using Festering Strike -> Festering Scythe." WH-opener: Festering Strike, dan Festering Scythe. Het precieze mechanisme (hoe Scythe beschikbaar komt) heb ik niet gemeten.
- Voorstel (EN), Scythe eerst en neutraal over waar het effect zit:
  > "{SPELL:458128} (it follows {SPELL:85948}) when its effect (your plagues tick faster) is almost gone. Then {SPELL:47541} when it lights up. During Forbidden Knowledge it turns into Necrotic Coil: after {SPELL:1247378}, that is your best button."
  AFGELEID: dit past ook beter bij `quizAnswer [3] = 458128` in PlayCards.lua.
  Als iemand in het spel ziet dat het een debuff op de vijand is: "its effect on the enemy".

### S4 - OK
"No Lesser Ghouls? Festering Strike. Got some? Scourge Strike."
GEMETEN: IV 9/10, ME Rider 9/10, WH 11/12 - "Festering Strike if no stacks", "Scourge Strike if stacks". (San'layn: tijdens DT wordt Scourge Strike Vampiric Strike, zie HERO2.)

### S5 - OK
"Nothing else ready? Death Coil." GEMETEN: IV 11, ME Rider 11, ME San'layn 13, WH 13: Death Coil als laatste.

### AOE - TWIJFEL (Forbidden Knowledge-uitzondering ontbreekt; IV is niet eenduidig)
Kaart: "Put Death and Decay under the pack (with the Cycle of Death talent). 3 or more enemies: Epidemic instead of Death Coil."
- Death and Decay: GEMETEN (IV): "Cycle of Death ... worthwhile to use Death and Decay in AoE scenarios (3+ targets) for the Putrefy cooldown reduction". ME: "rotationally if there are 2 or more targets active currently, and have Cycle Of Death talented". WH: "if you expect your targets to stay inside of it". Kaart OK.
- Epidemic-drempel: zie vraag 3. "3 or more" klopt buiten Forbidden Knowledge volgens ME en volgens IV's single-target-alinea. Tijdens Forbidden Knowledge zeggen ME en dezelfde IV-alinea "4+". AFGELEID: met 3 vijanden tijdens Forbidden Knowledge drukt de beginner Graveyard in plaats van Necrotic Coil; volgens alle bronnen is Necrotic Coil dan beter. Klein en kort (30 sec venster), dus TWIJFEL.
- Voorstel (EN):
  > "Put {SPELL:43265} under the pack (with the Cycle of Death talent). 3 or more enemies: {SPELL:207317} instead of {SPELL:47541}. During Forbidden Knowledge, wait until 4 enemies."

### MISTAKE - OK
"Letting your disease fall off the target: no disease means fewer cheap, strong Death Coils."
GEMETEN (TT 49530): "Dread Plague has a 35% chance to exhilarate you, making your next Death Coil or Epidemic cost 15 less Runic Power and deal 35% increased damage." GEMETEN (IV): plagues "are also the source of your important Sudden Doom and Forbidden Knowledge procs so keeping them up is crucial."

### HERO1 - OK
"Rider of the Apocalypse: no extra button. The horsemen come by themselves; just play the steps above."
- GEMETEN (TT 444005 Rider's Champion, 14 Dec 2026): "Spending Runes has a chance to call forth the aid of a Horsemen for 10 sec." Passief.
- GEMETEN (ME Rider ST/MT, 2 Dec): geen Rider-knop in de prioriteit. Andere Rider-talenten heb ik niet allemaal nagelopen; een actieve Rider-knop zag ik nergens. "Geen knop" is dus GEMETEN voor de keystone en voor de ME-lijst, niet voor elk Rider-talent.

### HERO2 - OK
"San'layn: during Dark Transformation, Scourge Strike turns into Vampiric Strike. Press it a lot to keep its buff going."
- GEMETEN (TT 434152): "While Dark Transformation is active you gain Gift of the San'layn... and Vampiric Strike replaces your Scourge Strike for the duration."
- GEMETEN (TT 433895): Vampiric Strike "grants you Essence of the Blood Queen for 20 sec". IV: "We quickly stack this buff 7 times during our Dark Transformation windows (due to unlimited Vampiric Strikes)". ME San'layn 10: "Vampiric Strike if you have less than 7 stacks of Essence of the Blood Queen".
- Kanttekening: San'layn drukt Death Coil ook bij veel Runic Power (ME "80 or more", IV "more than 50"). Valt onder S5/W5; geen fout.

### W1 - OK
GEMETEN (TT 1233448): "Corrupt and evolve your Ghoul into a Monstrosity"; 45 sec. TT 42650: 1.5 min. TT 390259: Commander of the Dead empowers "[Dark Arbiter/Gargoyle], Abomination, Magus and Lesser Ghouls ... by 25%". 45 sec tegen 90 sec = twee keer zo snel (AFGELEID, rekensom).

### W2 - OK
GEMETEN (TT 49530): Sudden Doom komt van Dread Plague. TT 77575: "Inflicts the target with Dread Plague and Virulent Plague." TT 1247378: "Summon a Lesser Ghoul to strike the enemy... and have them explode". "throws a ghoul" is een vrije beschrijving; geen probleem voor een beginner.

### W3 - OK
GEMETEN (TT 49530): 15 RP goedkoper, 35% meer schade. TT 458128: plagues 35% sneller voor 25 sec. IV: "The increased tick rate this provides increases the proc chance of both Sudden Doom and Forbidden Knowledge". Kanttekening: Scythe raakt alleen vijanden "within 14 yds in front of you".

### W4 - OK
GEMETEN (TT 85948): "next 2-3 Scourge Strikes to summon a Lesser Ghoul". TT 55090: "causing your plagues on the target to erupt, dealing their damage an additional time at 35% effectiveness."

### W5 - OK
GEMETEN (TT 47541): "Extends the duration of Dread Plague and Virulent Plague by 1.0 sec." TT 1233448: "Death Coil and Epidemic extends the duration of this effect by 1.0 sec." IV: Runic Corruption "has a chance of proccing whenever we spend Runic Power". Het rune-effect van Runic Corruption zelf heb ik niet in een tooltip gemeten.

### WAOE - OK (drempel: zie AOE)
GEMETEN (TT 207317): "Causes each of your Virulent Plagues to flare up, dealing ... to the infected enemy and ... to foes nearby." TT 1290864 Cycle of Death: "Death and Decay reduces the cooldown of Putrefy by 0.3 sec for each enemy it damages, up to 3.0 sec." Klopt. Als AOE wordt aangepast, kan WAOE blijven ("with 3 or more enemies" is buiten Forbidden Knowledge juist).

### TERMS - TWIJFEL (laatste bijzin niet gemeten)
"A Lesser Ghoul is a small helper that fights for a short time. Festering Strike gives you charges for them, and each Scourge Strike spends one charge to call a ghoul; the number on the Scourge Strike button shows how many are left."
- GEMETEN (TT 275430): Lesser Ghoul "for 8 sec". TT 85948: 2-3 Scourge Strikes.
- NIET GEMETEN: "the number on the Scourge Strike button". De gidsen spreken van "stacks of Lesser Ghoul", maar zeggen niet waar je dat getal ziet. Een lege zoektocht bewijst niets; dit moet Rob in het spel bekijken.
- Kanttekening: tijdens Army of the Dead roept een Lesser Ghoul-summon "Orders" op in plaats van een nieuwe ghoul (TT 42650: "While active, summoning a Lesser Ghoul will instead execute Orders"). Voor een beginner niet nodig.
- Voorstel (EN), als het getal in het spel niet op de knop staat:
  > "A Lesser Ghoul is a small helper that fights for a short time. {SPELL:85948} gives you charges for them, and each {SPELL:55090} spends one charge to call a ghoul."

## De vier vragen

### 1. S1: wanneer druk je Blightfall (1271967)?
Vlak voor het einde van Dark Transformation, en daarna meteen Putrefy.
- GEMETEN (IV, 30 Nov 2026): "Use Blightfall just before Dark Transformation ends, follow up with Putrefy." Ook: "Use Blightfall just before Soul Reaper ends, follow up with Putrefy" (1 plek hoger; dit hoort bij Soul Reaper ongeveer 6 sec na Dark Transformation).
- GEMETEN (WH, 13 Oct 2026): "just before your trinket effect ends or about 15 seconds into Dark Transformation, whichever comes first."
- GEMETEN (ME, 2 Dec 2026): alleen in de San'layn-opener, "Blightfall just before Soul Reaper's debuff expires".
- GEMETEN (TT 1271967): eet alle plagues op voor 100% van de resterende schade, en "Grants 1 charge of Putrefy".
- Beginnersversie: "press that just before Dark Transformation ends, then Putrefy". AFGELEID.

### 2. S3: volgorde Festering Scythe, Death Coil, Necrotic Coil
- IV (30 Nov): Festering Scythe (bijna weg) > Soul Reaper > Putrefy tijdens DT > Death Coil/Necrotic Coil bij Sudden Doom of Forbidden Knowledge > Festering Strike / Scourge Strike > Death Coil.
- ME Rider (2 Dec): Festering Scythe > Necrotic Coil > Death Coil bij Sudden Doom > Putrefy tijdens DT > Festering Strike / Scourge Strike > Death Coil.
- WH (13 Oct, tijdens FK): Putrefy > Festering Scythe > Necrotic Coil.
- Overeenstemming in alle drie: **Festering Scythe (als het effect bijna weg is) komt vóór Necrotic Coil en vóór Death Coil.** Over Putrefy tegen Necrotic Coil zijn ze het oneens (IV en WH: Putrefy eerst; ME: Necrotic Coil eerst). Alles GEMETEN.

### 3. AOE/WAOE: vanaf hoeveel vijanden Epidemic (207317)?
- ME (2 Dec): "Epidemic if there are 3 or more targets"; "Death Coil if there are 2 or fewer targets"; tijdens FK "Necrotic Coil if there are 3 or fewer targets" en "Graveyard if 4 or more". GEMETEN.
- IV (30 Nov) spreekt zichzelf tegen. GEMETEN:
  - single-target-build: "you swap to Epidemic at 3+ targets (4+ targets during Forbidden Knowledge)";
  - multi-target-intro en -lijst: "4+ targets (6+ during Forbidden Knowledge)";
  - multi-target-uitleg: "less than 3 targets (4 targets during Forbidden Knowledge)";
  - Apex-sectie: "Necrotic Coil is used at up to 5 targets in AoE (Death Coil is only used at up to 3)".
- WH (13 Oct): AoE-lijst gebruikt Epidemic, maar noemt geen aantal.
- Oordeel: **3 of meer** buiten Forbidden Knowledge (ME + 2 van de 4 IV-plekken). Tijdens Forbidden Knowledge **4 of meer** (ME + IV single-target-alinea). AFGELEID: de kaart mag "3 or more" houden, met een korte FK-uitzondering.

### 4. Soul Reaper (343294): staat hij in de prioriteit, hoe hoog, en is ontbreken een probleem?
- Ja, hoog:
  - IV ST (30 Nov) punt 6, onder Festering Scythe en boven Putrefy en Death Coil: "Use Soul Reaper if the enemy is below 35% health. If you have triggered the Reaping, cast this about 6 seconds after Dark Transformation." Samenvatting: "Use your Soul Reaper when you get free procs via Dark Transformation or your target is below 35% health." Standaardtalenten bevatten Soul Reaper sinds "25 Sep. 2026: Update default talent selections to include Soul Reaper."
  - ME (2 Dec): San'layn ST punt 6 "Soul Reaper on cooldown"; Rider/San'layn MT punt 6; Rider-opener "Soul Reaper about 7 seconds after Dark Transformation". Niet in de Rider-ST-prioriteitslijst.
  - WH (13 Oct): ST punt 3 "if your target has less than 35% health" en punt 7 "about 7 seconds after Dark Transformation".
  - TT 343294: Talent, 1 Rune, 15 sec cooldown, "causing the foe to take 20% increased damage from your diseases and minions for 8 sec. Only usable on enemies below 35% maximum health. Consumes up to 3 Lesser Ghoul stacks". TT 377514 Reaping: "Dark Transformation resets Soul Reaper's cooldown and allows it to be used on any target."
  - Alles GEMETEN.
- Probleem voor een beginner? AFGELEID: nee, hij doet niets verkeerd; hij mist schade (execute en +20% voor diseases en minions). Het is een talent, dus niet iedereen heeft het. Geen FOUT, wel een omissie.
- Optionele zin (EN), aan het eind van S2 (Rob of de bouwchat kiest):
  > "Enemy below 35% health? {SPELL:343294}. With the Reaping talent, also use it a few seconds after {SPELL:1233448}."
  "a few seconds" omdat IV 6 sec zegt en ME/WH 7 sec.

## Voorgestelde zinnen samen (EN)

- **S1** (FOUT): "{SPELL:1233448} when ready, every second time together with {SPELL:42650}: your big moment. With the Blightfall talent, its button then turns into {SPELL:1271967}: press that just before {SPELL:1233448} ends, then {SPELL:1247378}."
- **S3** (TWIJFEL): "{SPELL:458128} (it follows {SPELL:85948}) when its effect (your plagues tick faster) is almost gone. Then {SPELL:47541} when it lights up. During Forbidden Knowledge it turns into Necrotic Coil: after {SPELL:1247378}, that is your best button."
- **AOE** (TWIJFEL): "Put {SPELL:43265} under the pack (with the Cycle of Death talent). 3 or more enemies: {SPELL:207317} instead of {SPELL:47541}. During Forbidden Knowledge, wait until 4 enemies."
- **TERMS** (TWIJFEL, alleen als het getal niet op de knop staat): "A Lesser Ghoul is a small helper that fights for a short time. {SPELL:85948} gives you charges for them, and each {SPELL:55090} spends one charge to call a ghoul."
- **Soul Reaper** (optioneel, achter S2): "Enemy below 35% health? {SPELL:343294}. With the Reaping talent, also use it a few seconds after {SPELL:1233448}."

Bij een tekstwijziging: de bronregel in PlayCards.lua (12/13 Oct, interface 120105) is dan verouderd. Nieuwe bronnen: IV 30 Nov 2026, ME 2 Dec 2026, WH 13 Oct 2026. AFGELEID.

## A vs B

Ronde A gelezen NA het schrijven van alles hierboven. Mijn oordelen hierboven zijn niet aangepast.

| Sleutel | A | B | Eens/oneens | Toelichting |
|---|---|---|---|---|
| IDEA | OK | OK | eens | |
| S1 | FOUT | FOUT | eens | Zelfde reden. A en B stellen woordelijk dezelfde zin voor. |
| S2 | OK | OK | eens | Beide noemen de Blightburst-kanttekening van Method. |
| S3 | TWIJFEL | TWIJFEL | eens (oordeel), klein verschil in de zin | Beide: Scythe vooraan. Verschil: A houdt "its buff on you" en steunt dat op DB2 build 12.1.7.70892 (aura 1241077, doel-code 1 = speler, door A zelf AFGELEID). Ik heb die DB2-rij niet gemeten en schreef neutraal "its effect". A's bewijs maakt "buff on you" aannemelijk. Beide zinnen zijn bruikbaar; als iemand in het spel ziet dat het effect op de eigen buffbalk staat, is A's zin beter. |
| S4 | OK | OK | eens | |
| S5 | OK | OK | eens | |
| AOE | TWIJFEL | TWIJFEL | eens (oordeel), oneens (advies) | A: tekst laten staan. B: "3 or more" laten staan, plus "During Forbidden Knowledge, wait until 4 enemies." Steun voor 4+ tijdens FK: Method ("Necrotic Coil if there are 3 or fewer targets", "Graveyard if 4 or more") en dezelfde IV-zin die A ook citeert ("3+ targets (4+ targets during Forbidden Knowledge)"). |
| MISTAKE | OK | OK | eens | |
| HERO1 | OK | OK | eens | Beide op tooltip 444005 en de Method-lijst. |
| HERO2 | OK | OK | eens | |
| W1 | OK | OK | eens | |
| W2 | OK | OK | eens | |
| W3 | OK | OK | eens | A merkt terecht op: hoe lang Sudden Doom blijft staan is niet gemeten. |
| W4 | OK | OK | eens | |
| W5 | OK | OK | eens | A heeft Runic Corruption (51462) wel in een tooltip gemeten; ik alleen via IV. |
| WAOE | TWIJFEL | OK | oneens (label) | Zelfde inhoud. "with 3 or more enemies" klopt buiten Forbidden Knowledge; de FK-uitzondering hoort volgens mij in AOE, dus WAOE kan blijven. |
| TERMS | OK (één deel niet gemeten) | TWIJFEL | oneens (label) | Beide: "the number on the Scourge Strike button" staat in geen bron. Ik noem dat TWIJFEL en geef een kortere zin zonder die bijzin, voor als Rob het getal in het spel niet ziet. |
| Soul Reaper | gat, geen fout | omissie, geen fout | eens | B stelt een optionele zin voor achter S2; A laat de keuze open. |
| quizAnswer | blijft | blijft (AFGELEID) | eens | Ook met B's voorstellen blijven [1] 1233448, [3] 458128 en AOE 207317 kloppen. |
