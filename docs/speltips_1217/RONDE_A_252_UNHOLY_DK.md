# Ronde A — speelkaart Unholy Death Knight (specID 252) tegen 12.1.7

Gemaakt: 14 dec 2026. Alleen gelezen: `Locales/enUS.lua` regels 2173-2189 en `Modules/PlayCards.lua` regels 190-197.
Geen code of locale veranderd.

## Uitkomst in het kort

- 17 sleutels bekeken. **13 OK, 1 FOUT, 3 TWIJFEL.**
- FOUT: **S1** zegt bij Blightfall "press that too", zonder moment. Alle drie de gidsen zeggen: pas vlak voor het einde van Dark Transformation.
- TWIJFEL: **S3** (volgorde: alle drie de gidsen zetten Festering Scythe vóór Death Coil/Necrotic Coil als de buff bijna op is).
- TWIJFEL: **AOE** en **WAOE** ("3 or more enemies" voor Epidemic): Method zegt 3+, Icy Veins zegt op de ene plek 3+ en op de andere plek 4+.
- quizAnswer hoeft **niet** te veranderen (zie onderaan).

## Bronnen

| Bron | URL | Datum op de pagina | Gelezen |
|---|---|---|---|
| Icy Veins (Taeznak) | https://www.icy-veins.com/wow/unholy-death-knight-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | 14 dec 2026 |
| Method (Taeznak) | https://www.method.gg/guides/unholy-death-knight/playstyle-and-rotation | "Patch 12.1.7 Last Updated: 2nd Dec, 2026" | 14 dec 2026 |
| Wowhead (Taeznak) | https://www.wowhead.com/guide/classes/death-knight/unholy/rotation-cooldowns-pve-dps | "Updated: 2026/10/13" (dus **niet** bijgewerkt voor 12.1.7; dit is dezelfde versie als onze oude bron) | 14 dec 2026, via Exa (geen 403) |
| Wowhead tooltips (live) | https://nether.wowhead.com/tooltip/spell/<id> | live | 14 dec 2026 |
| wago.tools DB2 (cache) | SpellName / SpellEffect, build **12.1.7.70892** | — | 14 dec 2026 |
| wago.tools builds | https://wago.tools/api/builds | live retail = **12.1.7.71423** (created 2026-12-12) | 14 dec 2026 (cache) |

Let op: de DB2-namen komen uit build 12.1.7.70892. Live is 12.1.7.71423. Beide zijn 12.1.7, maar niet dezelfde build.
Let op 2: de Wowhead-tekst kwam via Exa. De pagina heeft een schakelaar Rider/San'layn; de lijsten die ik kreeg mengen
soms beide (bijv. "Vampiric Strike" in de Forbidden Knowledge-lijst).

## Spell-ID's: bestaan ze en kloppen de namen?

Alles GEMETEN op 14 dec 2026, in DB2 SpellName build 12.1.7.70892 én in de live Wowhead-tooltip.

| ID | Naam in DB2 12.1.7.70892 | Tooltip (live) | Wat de tooltip zegt (kort) |
|---|---|---|---|
| 85948 | Festering Strike | Festering Strike | "your next 2-3 Scourge Strikes to summon a Lesser Ghoul" |
| 55090 | Scourge Strike | Scourge Strike | "causing your plagues on the target to erupt ... Applies Virulent Plague or spreads it" |
| 47541 | Death Coil | Death Coil | 30 RP; "Extends the duration of Dread Plague and Virulent Plague by 1.0 sec." |
| 1233448 | Dark Transformation | Dark Transformation | 45 sec cd; 15 sec; "Death Coil and Epidemic extends the duration of this effect by 1.0 sec." |
| 42650 | Army of the Dead | Army of the Dead | 1.5 min cd; "an unholy army of 8 for 30 sec" |
| 1271967 | Blightfall | Blightfall | "Consume 100% of your plagues around you and deal 100% of their remaining damage instantly. Grants 1 charge of Putrefy." |
| 77575 | Outbreak | Outbreak | "Inflicts the target with Dread Plague and Virulent Plague" |
| 1247378 | Putrefy | Putrefy | 30 sec cd; Lesser Ghoul slaat en ontploft |
| 390259 | Commander of the Dead | Commander of the Dead | "Dark Transformation empowers your Gargoyle, Abomination, Magus and Lesser Ghouls for 30 sec, increasing their damage by 25%" |
| 458128 | Festering Scythe | Festering Scythe | "hastening all of your plagues on targets hit to deal damage 35% faster for 25 sec" |
| 43265 | Death and Decay | Death and Decay | — |
| 207317 | Epidemic | Epidemic | "Causes each of your Virulent Plagues to flare up" |
| 433895 | Vampiric Strike | Vampiric Strike | geeft Essence of the Blood Queen, 20 sec |
| 49530 | Sudden Doom | Sudden Doom | "Dread Plague has a 35% chance ... next Death Coil or Epidemic cost 15 less Runic Power and deal 35% increased damage" |
| 1290864 | Cycle of Death | Cycle of Death | "Death and Decay reduces the cooldown of Putrefy by 0.3 sec for each enemy it damages, up to 3.0 sec" |

Extra gemeten (niet op de kaart, wel gebruikt als bewijs): 275430 Lesser Ghoul ("for 8 sec"), 1240996 Dread Plague,
51462 Runic Corruption, 434152 Gift of the San'layn, 444005 Rider's Champion, 343294 Soul Reaper, 1241077 Festering Scythe (aura).

## Per sleutel

### IDEA — OK
Kaart: "Build Lesser Ghouls with Festering Strike, use them with Scourge Strike, and spend Runic Power on Death Coil."
- GEMETEN, Icy Veins 30 nov: "Manage stacks of Lesser Ghoul that we build and consume via Festering Strike and Scourge Strike."
- GEMETEN, Wowhead 13 okt: "making sure that you always have stacks of Lesser Ghoul from Festering Strike to allow Scourge Strike to summon them is vital."
- GEMETEN, Method 2 dec: Death Coil is de Runic Power-spender "for single target / two target cleave".

### S1 — FOUT (moment van Blightfall ontbreekt)
Kaart: "... With the Blightfall talent, its button then turns into Blightfall: press that too."
- Dark Transformation op cd, elke tweede keer met Army: OK. GEMETEN, Icy Veins 30 nov: "Send Dark Transformation every 45 seconds and Army of the Dead every 90 seconds, always aligning them." en "Aligning it with Army of the Dead every second time."
- Knop wordt Blightfall: OK. GEMETEN, Icy Veins 30 nov: "Once you use Dark Transformation, your Dark Transformation turns into Blightfall."
- **Het moment klopt niet.** "press that too" leest als: meteen erna. Alle drie de gidsen zeggen: laat, vlak voor het einde.
  - GEMETEN, Icy Veins 30 nov: "in single-target this generally means that you use Blightfall towards the end of Dark Transformation"; prioriteit: Blightfall "just before Dark Transformation ends" en dan Putrefy.
  - GEMETEN, Wowhead 13 okt: "Cast Blightfall just before your trinket effect ends or about 15 seconds into Dark Transformation, whichever comes first."
  - GEMETEN, Method 2 dec (San'layn opener): "Blightfall just before Soul Reaper's debuff expires".
  - GEMETEN, tooltip 1271967: Blightfall verbruikt je plagues en geeft "1 charge of Putrefy".
  - AFGELEID: wie Blightfall meteen drukt, haalt zijn plagues weg terwijl ze nog lang zouden tikken.
- Voorstel (Engels):
  `{SPELL:1233448} when ready, every second time together with {SPELL:42650}: your big moment. With the Blightfall talent, its button then turns into {SPELL:1271967}: press that just before {SPELL:1233448} ends, then {SPELL:1247378}.`
- quizAnswer [1] = 1233448 blijft goed.

### S2 — OK
Kaart: "Keep your disease on the target with Outbreak. While Dark Transformation runs, press Putrefy (with the Commander of the Dead talent it hits harder then)."
- GEMETEN, Icy Veins 30 nov: Outbreak staat in de lijst; "Your plagues ... are also the source of your important Sudden Doom and Forbidden Knowledge procs so keeping them up is crucial."
- GEMETEN, Wowhead 13 okt: "Cast Outbreak if Virulent Plague is not active." en "Cast Putrefy if Dark Transformation is active."
- GEMETEN, Method 2 dec: "Putrefy if Dark Transformation is active" (Rider).
- GEMETEN, tooltip 390259: Commander of the Dead maakt Lesser Ghouls 25% sterker; Putrefy roept een Lesser Ghoul op.
- Kanttekening (geen fout): Method zegt bij Rider "Outbreak if Virulent Plague is not active and Blightburst is not talented". Met dat talent is Outbreak dus minder nodig. Voor een beginnerskaart mag dit weg blijven (AFGELEID).

### S3 — TWIJFEL (volgorde binnen de stap)
Kaart: "Death Coil when it lights up. During Forbidden Knowledge it turns into Necrotic Coil: after Putrefy, that is your best button. Festering Scythe (it follows Festering Strike) when its buff on you (your plagues tick faster) is almost gone."
- Necrotic Coil na Putrefy: Icy Veins en Wowhead zetten Putrefy vóór Necrotic Coil (GEMETEN: Wowhead FK-lijst "4. Cast Putrefy on cooldown ... 6. Cast Necrotic Coil."). Method (Rider) zet Necrotic Coil juist vóór Putrefy (GEMETEN: "6 Necrotic Coil ... 8 Putrefy if Dark Transformation active"). De kaart volgt 2 van de 3: OK.
- "it follows Festering Strike": GEMETEN, Icy Veins 30 nov: "Manage your Festering Scythe buff by using Festering Strike -> Festering Scythe."
- "its buff on you": GEMETEN, Icy Veins 30 nov: "Use Festering Scythe to maintain the buff on yourself." Wowhead: "if its buff is about to expire". Method noemt het wel "debuff". GEMETEN in DB2 12.1.7.70892: aura 1241077 "Festering Scythe" heeft doel-code 1 en -35 op de tik-tijd. AFGELEID: doel-code 1 = de speler zelf, dus een buff op jou. Dit deel is OK.
- **Twijfelpunt:** alle drie de gidsen zetten "Festering Scythe als de buff bijna op is" **boven** Death Coil met Sudden Doom én boven Necrotic Coil.
  - GEMETEN, Wowhead 13 okt (FK): "5. Cast Festering Scythe if its buff is about to expire. 6. Cast Necrotic Coil."
  - GEMETEN, Icy Veins 30 nov: Festering Scythe staat op plek 5, Death Coil met Sudden Doom / Forbidden Knowledge op plek 8.
  - GEMETEN, Method 2 dec (Rider): Festering Scythe plek 5, Necrotic Coil plek 6, Death Coil met Sudden Doom plek 7.
  - De kaart noemt Necrotic Coil "your best button" en Festering Scythe pas daarna. Klein verschil, geen grote fout.
- Voorstel (Engels):
  `{SPELL:458128} (it follows {SPELL:85948}) when its buff on you (your plagues tick faster) is almost gone. Then {SPELL:47541} when it lights up. During Forbidden Knowledge it turns into Necrotic Coil: after {SPELL:1247378}, that is your best button.`
- quizAnswer [3] = 458128 blijft goed (past zelfs beter als Festering Scythe vooraan staat).

### S4 — OK
Kaart: "No Lesser Ghouls? Festering Strike. Got some? Scourge Strike."
- GEMETEN, Wowhead 13 okt: "Cast Festering Strike if you have no Lesser Ghoul stacks." / "Cast Scourge Strike if you have Lesser Ghoul stacks."
- GEMETEN, Icy Veins 30 nov en Method 2 dec: dezelfde twee regels (plek 9 en 10).

### S5 — OK
Kaart: "Nothing else ready? Death Coil."
- GEMETEN, alle drie: laatste regel is "Death Coil" (Wowhead "13. Cast Death Coil.", Icy Veins plek 11, Method plek 11).

### AOE — TWIJFEL (grens 3 of 4 vijanden)
Kaart: "Put Death and Decay under the pack (with the Cycle of Death talent). 3 or more enemies: Epidemic instead of Death Coil."
- Death and Decay met Cycle of Death: OK.
  - GEMETEN, Icy Veins 30 nov: "Cycle of Death does create a strong feedback loop ... worthwhile to use Death and Decay in AoE scenarios (3+ targets)".
  - GEMETEN, Method 2 dec: "Death and Decay if there are 2 or more targets, and it is not already active".
  - GEMETEN, Wowhead 13 okt: "Cast Death and Decay if you expect your targets to stay inside of it."
- Epidemic bij 3+: de bronnen zijn het niet eens.
  - GEMETEN, Method 2 dec: "Epidemic if there are 3 or more targets".
  - GEMETEN, Icy Veins 30 nov, op één plek: "you swap to Epidemic at 3+ targets (4+ targets during Forbidden Knowledge)".
  - GEMETEN, Icy Veins 30 nov, op een andere plek: "we use Epidemic instead of Death Coil when we fight 4+ targets (6+ during Forbidden Knowledge)" en "Use Death Coil when fighting less than 4 targets (6 targets during Forbidden Knowledge)".
  - Wowhead 13 okt geeft geen getal.
- Advies: tekst laten staan. "3 or more" heeft steun van Method en van één Icy Veins-zin. Ronde B mag kiezen.

### MISTAKE — OK
Kaart: "Letting your disease fall off the target: no disease means fewer cheap, strong Death Coils."
- GEMETEN, tooltip 49530: "Dread Plague has a 35% chance to exhilarate you, making your next Death Coil or Epidemic cost 15 less Runic Power and deal 35% increased damage."
- GEMETEN, Icy Veins 30 nov: Dread Plague "is also the source of our Sudden Doom and Forbidden Knowledge procs."

### HERO1 — OK
Kaart: "Rider of the Apocalypse: no extra button. The horsemen come by themselves; just play the steps above."
- GEMETEN, tooltip 444005 Rider's Champion: "Spending Runes has a chance to call forth the aid of a Horsemen for 10 sec."
- GEMETEN, Method 2 dec: de Rider-lijst heeft geen eigen hero-knop.
- Kanttekening: Icy Veins 30 nov noemt San'layn "best choice" voor raid en M+. Rider blijft wel in Method staan.

### HERO2 — OK
Kaart: "San'layn: during Dark Transformation, Scourge Strike turns into Vampiric Strike. Press it a lot to keep its buff going."
- GEMETEN, tooltip 434152 Gift of the San'layn (Unholy): "While Dark Transformation is active you gain Gift of the San'layn ... and Vampiric Strike replaces your Scourge Strike for the duration."
- GEMETEN, Icy Veins 30 nov: "We quickly stack this buff 7 times during our Dark Transformation windows (due to unlimited Vampiric Strikes)".
- GEMETEN, Method 2 dec: "Vampiric Strike if you have less than 7 stacks of Essence of the Blood Queen".
- AFGELEID: "keep its buff going" is iets anders dan "stapel tot 7", maar voor een beginner komt het op hetzelfde neer: vaak drukken.

### W1 — OK
- GEMETEN, tooltips: Dark Transformation 45 sec, Army of the Dead 1.5 min. Dus "twice as fast" klopt.
- GEMETEN, tooltip 390259: ook Gargoyle, Abomination, Magus en Lesser Ghouls slaan harder.
- GEMETEN, Icy Veins 30 nov: "Dark Transformation significantly buffs your minions via the Commander of the Dead talent!"
- GEMETEN, Wowhead 13 okt: "it's vital to ensure that Army of the Dead and Dark Transformation stay in sync".

### W2 — OK
- GEMETEN, tooltip 77575: Outbreak geeft Dread Plague. Tooltip 49530: Dread Plague geeft Sudden Doom.
- GEMETEN, tooltip 1247378: Putrefy roept een Lesser Ghoul op die ontploft. Tooltip 390259: Lesser Ghouls +25%.
- GEMETEN, Icy Veins 30 nov: "Do not use the charges (even at 3 stacks) in the window after your Dark Transformation ended".

### W3 — OK
- GEMETEN, tooltip 49530: goedkoper (15 minder) en 35% meer schade.
- GEMETEN, Wowhead 13 okt: "Spend your Sudden Doom procs ASAP".
- GEMETEN, Icy Veins 30 nov: "The increased tick rate this provides increases the proc chance of both Sudden Doom and Forbidden Knowledge."
- NIET GEMETEN: hoe lang Sudden Doom blijft staan ("before the light fades").

### W4 — OK
- GEMETEN, tooltip 85948: "your next 2-3 Scourge Strikes to summon a Lesser Ghoul".
- GEMETEN, tooltip 55090: "causing your plagues on the target to erupt, dealing their damage an additional time at 35% effectiveness."

### W5 — OK
- GEMETEN, tooltip 47541: verlengt Dread Plague en Virulent Plague met 1.0 sec.
- GEMETEN, tooltip 1233448: Death Coil verlengt Dark Transformation met 1.0 sec.
- GEMETEN, tooltip 51462: "Each Runic Power you spend has a 2.0% chance to increase your Rune regeneration rate by 100% for 3 sec."
- GEMETEN, Icy Veins 30 nov: "avoid overcapping Runic Power (going above 100) in AoE". Kanttekening: in single-target zegt Icy Veins vooral "avoid overcapping on Runes". "would otherwise overflow" blijft waar.

### WAOE — TWIJFEL (zelfde grens als AOE)
- Epidemic-uitleg: GEMETEN, tooltip 207317: "Causes each of your Virulent Plagues to flare up". OK.
- Cycle of Death: GEMETEN, tooltip 1290864: "Death and Decay reduces the cooldown of Putrefy by 0.3 sec for each enemy it damages, up to 3.0 sec." OK.
- GEMETEN, Method 2 dec: Death and Decay met Cycle of Death is "entirely used for its cooldown reduction provided to Putrefy".
- Twijfel: "with 3 or more enemies it does more than Death Coil" — zie AOE (Method 3+, Icy Veins 3+ én 4+). Advies: laten staan, of ronde B laat beide teksten samen veranderen.

### TERMS — OK (met één niet gemeten deel)
- GEMETEN, tooltip 275430: Lesser Ghoul "for 8 sec" = kort.
- GEMETEN, tooltip 85948: 2-3 ladingen; elke Scourge Strike roept er één op.
- NIET GEMETEN: "the number on the Scourge Strike button shows how many are left". Dat staat in geen gids. Alleen in-game te zien.

## Gat op de kaart (geen fout, wel melden)

**Soul Reaper (343294) staat niet op de kaart.** Alle drie de gidsen gebruiken hem.
- GEMETEN, Wowhead 13 okt: "Cast Soul Reaper if your target has less than 35% health." en "Cast Soul Reaper about 7 seconds after Dark Transformation."
- GEMETEN, Icy Veins 30 nov: Soul Reaper bij <35% of ~6 sec na Dark Transformation met Reaping; in de standaard-talenten sinds 25 sep 2026.
- GEMETEN, Method 2 dec: opener "Soul Reaper about 7 seconds after Dark Transformation"; San'layn: Soul Reaper op cooldown.
- GEMETEN, tooltip 343294: "Only usable on enemies below 35% maximum health." en "Consumes up to 3 Lesser Ghoul stacks to summon them instantly."
- AFGELEID: de kaart heeft maar 5 stappen. Of Soul Reaper erbij moet, is een keuze voor Rob/ronde B. Geen verplichte wijziging.

## quizAnswer

`quizAnswer = { [1] = 1233448, [3] = 458128, AOE = 207317 }`
- [1] Dark Transformation: S1 begint nog steeds met Dark Transformation, ook in het voorstel. Blijft.
- [3] Festering Scythe: staat nog in S3; in het voorstel zelfs vooraan. Blijft.
- AOE Epidemic: blijft de AoE-spender in alle drie de gidsen. Blijft.
- Conclusie: **quizAnswer hoeft niet te veranderen** (AFGELEID uit de teksten hierboven).

## Wat ik niet kon meten

- Of build 12.1.7.71423 (live) iets anders zegt dan 12.1.7.70892 (DB2-cache). De live tooltips kwamen wel overeen met alles hierboven.
- Het getal op de Scourge Strike-knop (TERMS).
- Hoe lang Sudden Doom blijft staan (W3).
- De betekenis van de DB2-codes bij Festering Scythe (doel-code 1 = jijzelf) is AFGELEID, niet gemeten.
