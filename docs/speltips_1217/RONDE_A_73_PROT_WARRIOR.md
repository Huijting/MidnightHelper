# Ronde A — speelkaart 73 Protection Warrior (12.1.7)

Gemaakt: 14 dec 2026. Alleen gelezen, niets veranderd.
Gecontroleerde tekst: `Locales/enUS.lua` regels 2061-2075 (PLAYCARD_73_*).
Kaartgegevens: `Modules/PlayCards.lua` regels 150-156 (steps = 4, aoe, hero = 2, quizAnswer = { [4] = 163201 }).

## Uitslag

**13 OK, 0 FOUT, 2 TWIJFEL** (W1 en W4). Eén OK heeft een kanttekening (S4).

Geen enkele quiz-stap hoeft te veranderen. quizAnswer = { [4] = 163201 } blijft.

### W1 — TWIJFEL

Het probleem zit in de laatste zin: "Pressing it while it is still up adds the time on."
- Ik kan dit voor 12.1.7 niet meten. Dit staat in geen enkele gids van Season 2, en ook niet in de tooltip of DB2.
- Alleen oude bronnen zeggen het: Warcraft Wiki (patch 7.2.5 uit 2017: "can only be extended to a maximum of three times its base duration") en een spelersbericht op het Blizzard-forum uit 2025.
- Wat de gidsen van nu wel noemen, is een ander ding: **Heavy Repercussions**. Elke {SPELL:23922} verlengt een lopende Shield Block met 1 seconde (Icy Veins spell list, 30 nov 2026; Wowhead, 13 okt 2026).
- De rest van W1 klopt (zie "Per sleutel").

Voorstel (laatste zin weg):
> "{SPELL:2565} blocks every melee hit for a few seconds, and while it is up your {SPELL:23922} hits harder. It has 2 charges: while both are full, no new one is charging, so that is wasted time."

- quizAnswer: hoeft niet te veranderen. W1 is de uitleg bij S1, en S1 vraagt naar 2565.
- Ronde B beslist: de zin weghalen, of laten staan als iemand het in het spel ziet.

### W4 — TWIJFEL

Het probleem zit in het stuk "on a nearly dead enemy, {SPELL:163201} hits harder".
- De tooltip van Execute (GEMETEN, 14 dec 2026) zegt: 20 tot 40 Rage, "causing up to [2.0 * (242.125% of Attack Power)] Physical damage based on Rage spent".
- De tooltip van Revenge (GEMETEN) zegt: 281.664% of Attack Power, op alle vijanden vóór je.
- Met weinig Rage (20) doet Execute dus waarschijnlijk minder dan Revenge. Dat is AFGELEID: ik neem aan dat de schaal recht oploopt. Dan is het 242% tegen 282%.
- "Hits harder" klopt dus niet altijd. Het advies zelf klopt wel: Icy Veins (30 nov) en Method Mountain Thane (10 dec) zeggen Execute in plaats van Revenge.

Voorstel:
> "{SPELL:6343} hits every enemy around you and gives Rage. {SPELL:385952} rushes in, hits a whole group and turns on {SPELL:2565} for free. Spare Rage goes to {SPELL:6572}, which sometimes lights up for free; on a nearly dead enemy, use {SPELL:163201} instead."

- quizAnswer: hoeft niet te veranderen. W4 is de uitleg bij S4, en S4 vraagt naar 163201.
- Wil ronde B toch zeggen waarom? Dan kan dit (GEMETEN in de tooltip): "on a nearly dead enemy, use {SPELL:163201}: the more Rage you have, the harder it hits."

### S4 — OK, met een kanttekening

De zin "Enemy almost dead? {SPELL:163201} instead of {SPELL:6572}." volgt Icy Veins (30 nov) en de Mountain Thane-lijst van Method (10 dec).

Maar de gidsen zijn het niet helemaal eens:
- De Colossus-lijst van Method (10 dec) zet Revenge (7) **boven** Execute (9).
- Wowhead (13 okt) zet Revenge ook boven Execute.

Voor een beginnerskaart vind ik dit geen fout. De nieuwste gids (Icy Veins) en de Method-lijst voor Mountain Thane steunen de zin. Method kiest Mountain Thane voor de meeste content. Ronde B mag hier zelf naar kijken.

## Bronnen

| Bron | Schrijver | Datum op de pagina | Gebruikt voor |
|---|---|---|---|
| Icy Veins rotatie: https://www.icy-veins.com/wow/protection-warrior-pve-tank-rotation-cooldowns-abilities | Mwahi | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | prioriteit, Rage, IP off GCD, TC bij nieuw pack, Execute vóór Revenge, Avatar 2 Thunder Blasts, Colossus |
| Icy Veins talents: https://www.icy-veins.com/wow/protection-warrior-pve-tank-spec-builds-talents | Mwahi | "Last Updated: Nov 30, 2026" | Colossus vs Mountain Thane |
| Icy Veins spell list: https://www.icy-veins.com/wow/protection-warrior-pve-tank-spell-summary | Mwahi | "Last Updated: Nov 30, 2026" (gezien in een Exa-zoekresultaat) | Heavy Repercussions (+1 s Shield Block per Shield Slam) |
| Method rotatie: https://www.method.gg/guides/protection-warrior/playstyle-and-rotation | Nate | "Patch 12.1.7 Last Updated: 10th Dec, 2026" | prioriteitslijsten MT en Colossus, "use everything on cooldown", Rage niet opmaken |
| Method talents: https://www.method.gg/guides/protection-warrior/talents | Nate | 10 dec 2026 | Mountain Thane voor de meeste content |
| Method overview: https://www.method.gg/guides/protection-warrior | Nate | "Last Updated: 5th Dec, 2026" (zoekresultaat) | "With Patch 12.1.7, Protection Warrior didn't receive any changes." |
| Wowhead rotatie: https://www.wowhead.com/guide/classes/warrior/protection/rotation-cooldowns-pve-tank | Reholy | "Updated: 2026/10/13" (Season 2, vóór 12.1.7) | Shield Slam = meeste Rage, AoE = zelfde rotatie, Shield Charge geeft Shield Block |
| Wowhead abilities: https://www.wowhead.com/guide/classes/warrior/protection/abilities-talents-pve-tank | Reholy | 13 okt 2026 | Heavy Repercussions |
| Warcraft Wiki Shield Block: https://warcraft.wiki.gg/wiki/Shield_Block | wiki | geen datum op de pagina | oude regel over verlengen (patch 7.2.5, 2017) |
| Blizzard-forum | spelers | 2022 en feb 2025 | "the shield block buff will stack with itself" (oud, geen 12.1.7-bron) |
| Tooltips: `https://nether.wowhead.com/tooltip/spell/<id>` | Wowhead (live) | opgehaald 14 dec 2026 | getallen per spell (zie hieronder) |
| DB2 cache 12.1.7.71423 | Blizzard via wago.tools | build 12.1.7 | SpellName, SpellActivationOverlay |
| DB2 cache 12.1.7.70892 | Blizzard via wago.tools | build 12.1.7 | SpellCooldowns (GCD) |

Wowhead-datum: de rotatiegids is van **13 okt 2026**. Dat is Season 2, maar van vóór 12.1.7. Volgens Method (5 dec) veranderde Protection Warrior niet in 12.1.7. Daarom tel ik Wowhead nog mee.

## Spell-ids

Alle namen zijn GEMETEN in DB2 SpellName, build 12.1.7.71423.

| id | Naam | Op de kaart? |
|---|---|---|
| 2565 | Shield Block | ja |
| 231847 | Shield Block (de 2 charges; tooltip 2565 zegt `charges:231847:2`) | nee |
| 132404 | Shield Block (de buff) | nee |
| 23922 | Shield Slam | ja |
| 190456 | Ignore Pain | ja |
| 107574 | Avatar | ja |
| 1160 | Demoralizing Shout | ja |
| 6343 | Thunder Clap | ja |
| 385952 | Shield Charge | ja |
| 6572 | Revenge | ja |
| 5302 | Revenge! (gratis Revenge) | nee |
| 163201 | Execute | ja |
| 435222 | Thunder Blast | ja |
| 435615 | Thunder Blast (de proc) | nee |
| 437134 | Avatar of the Storm | nee |
| 436358 | Demolish | ja |
| 203177 | Heavy Repercussions | nee |

Tooltips (GEMETEN, nether, 14 dec 2026):
- **2565 Shield Block**: 30 Rage, 16 s, 2 charges.
- **132404 Shield Block-buff**: "blocking all melee attacks against you for 6 sec". "Increases Shield Slam damage by 30% while active". Er staat niets in over verlengen.
- **23922 Shield Slam**: 9 s cooldown, "Generates 15 Rage". Ook: "Devastate, Thunder Clap, Revenge, and Execute have a 30% chance to reset the cooldown of Shield Slam".
- **190456 Ignore Pain**: 35 Rage. Vangt 50% van elke treffer op. De schild telt op tot maximaal 30% van je HP.
- **6343 Thunder Clap**: raakt alle vijanden binnen 8 yd.
- **385952 Shield Charge**: 20 Rage. Raakt alle vijanden binnen 10 yd. "granting you Shield Block".
- **107574 Avatar**: +20% schade, 3% minder schade, 20 s.
- **1160 Demoralizing Shout**: vijanden doen 20% minder schade aan jou, 8 s.
- **6572 Revenge**: 20 Rage, 281.664% AP op alle vijanden vóór je. "Your successful dodges, parries, and auto-attacks have a chance to make your next Revenge cost no Rage."
- **163201 Execute**: 20 tot 40 Rage, 6 s cooldown. "up to [2.0 * (242.125% of Attack Power)] ... based on Rage spent". Alleen als het doel onder 20% HP zit.
- **435615 Thunder Blast**: 35% kans uit Shield Slam, stapelt tot 2. "Your next Thunder Clap becomes a Thunder Blast".
- **437134 Avatar of the Storm**: "Casting Avatar grants you 2 charges of Thunder Blast and resets the cooldown of Thunder Clap."
- **436358 Demolish**: channel van 2 s, 30 s cooldown.

DB2 SpellCooldowns 12.1.7.70892 (GEMETEN). Kolom StartRecoveryTime is de GCD:
- `22491,0,0,1000,0,0,2565`: Shield Block heeft GCD 0.
- `58843,0,0,1000,0,0,190456`: Ignore Pain heeft GCD 0.
- `477,0,0,0,1500,0,6572`: Revenge heeft GCD 1.5 s.
- `18562,0,0,6000,1500,0,163201`: Execute heeft 6 s cooldown en GCD 1.5 s.

DB2 SpellActivationOverlay 12.1.7.71423 (GEMETEN):
- Rij 1488: SpellID 5302 (Revenge!), OverlayFileDataID 603339, ScreenLocationType 8. Als je een gratis Revenge krijgt, komt er dus een effect op het scherm.
- Rij 4471: SpellID 435615 (Thunder Blast), OverlayFileDataID 0.

## Per sleutel

### IDEA — OK
"Build Rage with {SPELL:23922} and spend it on {SPELL:2565} and {SPELL:190456}: that is your armor."
- Shield Slam maakt Rage: GEMETEN (tooltip, 15 Rage).
- Rage uitgeven aan Shield Block en Ignore Pain om te overleven: GEMETEN (Icy Veins 30 nov; Method 10 dec: "If you have no rage, you can't Shield Block or Ignore Pain").

### S1 — OK
"{SPELL:2565} up almost all the time while enemies hit you. Never sit on 2 charges."
- 2 charges: GEMETEN (tooltip, `charges:231847:2`).
- Bijna altijd aan, en niet op 2 charges blijven zitten: GEMETEN (Method 10 dec, stap 1: "if it's not up or you are about to cap charges").
- Quiz S1 → 2565: klopt.

### S2 — OK
"Rage almost full? {SPELL:190456}. It does not block your other buttons, so press it in between."
- Ignore Pain om te voorkomen dat je Rage verspilt: GEMETEN (Method 10 dec, stap 2: "to avoid overcapping rage"; Icy Veins 30 nov).
- "Does not block your other buttons" (geen GCD): GEMETEN, op twee plekken. DB2 SpellCooldowns 190456 heeft StartRecoveryTime 0. Icy Veins zegt "off the global cooldown".
- Quiz S2 → 190456: klopt.

### S3 — OK
"{SPELL:107574} and {SPELL:1160} when ready. {SPELL:23922} every time it is ready: it is your main source of Rage."
- Avatar en Demoralizing Shout op cooldown: GEMETEN (Method 10 dec: "simply use everything on cooldown"; Wowhead 13 okt). Method zegt er wel bij: Demo soms even bewaren voor een harde klap van de baas. Voor een beginner is "when ready" goed.
- Shield Slam meteen als hij klaar is: GEMETEN (Method: "The second it comes off cooldown"; Wowhead: "should always be used if it's ready").
- Grootste bron van Rage: GEMETEN (Wowhead: "generate the most rage"; tooltip 15 Rage, Thunder Clap maar 5 volgens Icy Veins).
- Quiz S3 → 23922 (laatste {SPELL}): klopt.

### S4 — OK (kanttekening, zie Uitslag)
"{SPELL:6343} and {SPELL:385952} on cooldown. Nothing else ready? {SPELL:6572}. Enemy almost dead? {SPELL:163201} instead of {SPELL:6572}."
- Thunder Clap en Shield Charge op cooldown: GEMETEN (Method lijsten; Wowhead).
- Revenge als opvuller: GEMETEN (Method MT stap 10, laatste plek; Wowhead).
- Execute in plaats van Revenge: GEMETEN in Icy Veins (30 nov: "Execute should be used over Revenge as soon as the targets hits the health threshold") en Method MT (Execute 9, Revenge 10). Method Colossus en Wowhead zeggen het andersom.
- Quiz S4 → quizAnswer 163201: klopt. Revenge staat ook in de zin, dus de vraag blijft duidelijk.

### AOE — OK
"Same buttons. On a new pack, {SPELL:6343} first so every enemy attacks you, not your friends."
- Dezelfde knoppen: GEMETEN (Wowhead: "Nothing changes significantly rotationally ... from ST to AoE").
- Thunder Clap eerst bij een nieuw pack: GEMETEN (Icy Veins 30 nov: in dungeons Thunder Clap vóór Shield Slam, om packs op te pakken).
- Quiz AOE → 6343 (laatste {SPELL}): klopt.

### MISTAKE — OK
"Spending all your Rage on {SPELL:6572}: then none is left for {SPELL:2565} and {SPELL:190456}."
- GEMETEN (Method 10 dec: "Don't starve yourself of rage ... If you have no rage, you can't Shield Block or Ignore Pain").
- Revenge kost 20 Rage: GEMETEN (tooltip).

### HERO1 — OK
"Mountain Thane: {SPELL:6343} sometimes turns into {SPELL:435222}. Press it right away; {SPELL:107574} gives you two."
- Thunder Clap wordt soms Thunder Blast: GEMETEN (tooltip 435615: 35% kans uit Shield Slam, "Your next Thunder Clap becomes a Thunder Blast").
- Avatar geeft er twee: GEMETEN (tooltip 437134 "grants you 2 charges of Thunder Blast"; Icy Veins "Avatar grants you 2 stacks of Thunder Blast").
- "Press it right away": AFGELEID, maar het klopt. In de lijst van Method staat Thunder Blast met 2 stacks op 5 en Thunder Blast op 7. Alleen Shield Slam (6) staat ertussen. Die heeft net gedraaid, want de proc komt uit Shield Slam. Icy Veins geeft het ook een hoge plek (7 en 9).

### HERO2 — OK
"Colossus: {SPELL:436358} on cooldown, best with {SPELL:107574}. Spare Rage goes to {SPELL:6572}."
- Demolish op cooldown, het liefst met Avatar: GEMETEN (Icy Veins 30 nov).
- Extra Rage naar Revenge bij Colossus: GEMETEN (Icy Veins 30 nov: met Colossus gaat extra Rage naar Revenge in plaats van IP; Method Colossus-lijst zet Revenge op 7).

### W1 — TWIJFEL (zie Uitslag)
"{SPELL:2565} blocks every melee hit for a few seconds, and while it is up your {SPELL:23922} hits harder. It has 2 charges: while both are full, no new one is charging, so that is wasted time. Pressing it while it is still up adds the time on."
- Blokt elke melee-klap een paar seconden: GEMETEN (buff 132404: "blocking all melee attacks against you for 6 sec").
- Shield Slam slaat harder: GEMETEN (buff 132404: +30%).
- 2 charges: GEMETEN (tooltip).
- "while both are full, no new one is charging": AFGELEID. Zo werken charges altijd. Method steunt het advies ("about to cap charges").
- "Pressing it while it is still up adds the time on": NIET GEMETEN voor 12.1.7. Alleen bronnen uit 2017 en 2025.
- W1 is de uitleg bij S1. Quiz verandert niet.

### W2 — OK
"{SPELL:190456} soaks up half of every hit until its shield is used up, and pressing it again tops the shield up, up to a limit. Rage above a full bar is lost, so a bit of extra shield always beats wasted Rage."
- De helft van elke klap: GEMETEN (tooltip, 50%).
- Opnieuw drukken vult het schild aan, tot een grens: GEMETEN (tooltip: telt op tot 30% van je HP).
- Rage boven een volle balk gaat verloren: GEMETEN (Icy Veins: max 100 Rage).
- Liever extra schild dan Rage verspillen: GEMETEN (Wowhead: "Avoid Rage Waste ... You can always dump more into Ignore Pain"; Method stap 2).

### W3 — OK
"{SPELL:23922} is your main Rage maker, and your other attacks can make it ready again early, so keep an eye on it. {SPELL:107574} makes you hit harder and take less damage; {SPELL:1160} makes the enemies around you hit you softer."
- Grootste bron van Rage: GEMETEN (Wowhead; tooltip 15 Rage).
- Andere aanvallen maken hem soms eerder klaar: GEMETEN (tooltip 23922: 30% kans uit Devastate, Thunder Clap, Revenge en Execute).
- Avatar: meer schade en minder schade krijgen: GEMETEN (tooltip: +20% en 3% minder).
- Demoralizing Shout: vijanden om je heen slaan zachter: GEMETEN (tooltip: 20% minder, 8 s).

### W4 — TWIJFEL (zie Uitslag)
"{SPELL:6343} hits every enemy around you and gives Rage. {SPELL:385952} rushes in, hits a whole group and turns on {SPELL:2565} for free. Spare Rage goes to {SPELL:6572}, which sometimes lights up for free; on a nearly dead enemy, {SPELL:163201} hits harder."
- Thunder Clap raakt alles om je heen: GEMETEN (tooltip, 8 yd). Geeft Rage: GEMETEN (Icy Veins: 5 Rage).
- Shield Charge stormt erin, raakt een groep en geeft gratis Shield Block: GEMETEN (tooltip: 10 yd, "granting you Shield Block"; Wowhead "Shield Charges grants you Shield Block").
- Extra Rage naar Revenge: GEMETEN (Wowhead; Method).
- "sometimes lights up for free": het gratis deel is GEMETEN (tooltip 6572). Het oplichten is GEMETEN in DB2: SpellActivationOverlay heeft een rij voor 5302 (Revenge!) met een plaatje op het scherm. Ik heb het niet in het spel gezien.
- "on a nearly dead enemy, {SPELL:163201} hits harder": TWIJFEL. Met weinig Rage doet Execute minder dan Revenge (AFGELEID uit de tooltips). Het advies om Execute te nemen is wel GEMETEN (Icy Veins, Method MT).
- W4 is de uitleg bij S4. Quiz verandert niet.

### WAOE — OK
"Enemies go after whoever bothers them most. {SPELL:6343} hits every enemy around you at once, so the whole pack turns to you instead of your friends."
- "Enemies go after whoever bothers them most": AFGELEID. Dit is hoe threat werkt. Ik heb er geen gemeten bron voor 12.1.7 bij gezocht.
- Thunder Clap raakt alles tegelijk: GEMETEN (tooltip, 8 yd).
- Daarom pakt het het pack op: GEMETEN (Icy Veins: Thunder Clap om packs op te pakken).

### TERMS — OK
"Rage is your fuel. It starts empty; you get it from your attacks ({SPELL:23922} above all) and when enemies hit you. You spend it on {SPELL:2565} and {SPELL:190456} to stay alive, and Rage above a full bar is lost."
- Begint leeg: GEMETEN (Icy Veins: "empty by default").
- Rage uit aanvallen en uit klappen die je krijgt: GEMETEN (Icy Veins).
- Shield Slam het meest: GEMETEN (Wowhead; tooltip 15 Rage).
- Uitgeven aan Shield Block en Ignore Pain: GEMETEN (Method).
- Boven een volle balk verloren: GEMETEN (Icy Veins: max 100).
