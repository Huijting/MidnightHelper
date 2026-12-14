# Ronde A — Fire Mage (specID 63) — speltips-controle 12.1.7

Gemaakt: 14 dec 2026 (ronde A, alleen lezen). Code en locales zijn niet aangeraakt.
Gelezen: `Locales/enUS.lua` regels 1958-1992 (PLAYCARD_63_*; er is geen EASY-sleutel) en `Modules/PlayCards.lua` regels 103-109.
Huidige quizAnswer: `{ [1] = 190319, [3] = 11366, AOE = 1254851 }`. Zonder override: S2 → 108853, S4 → 11366, S5 → 2948.

## Uitslag

**17 sleutels: 15 OK, 0 FOUT, 2 TWIJFEL (S4, HERO2).** Geen quizAnswer hoeft te veranderen.
Bij AOE zijn de bronnen het onderling oneens over het aantal vijanden (zie AOE). De kaart volgt de nieuwste Icy Veins. Ronde B mag dat wegen.

## Bronnen (alle opgehaald 14 dec 2026)

| Code | Bron | URL | Datum op de pagina |
|---|---|---|---|
| IV-R | Icy Veins, Fire Mage rotatie | https://www.icy-veins.com/wow/fire-mage-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7." |
| IV-T | Icy Veins, Fire Mage talenten/hero | https://www.icy-veins.com/wow/fire-mage-pve-dps-spec-builds-talents | "Last Updated: Nov 30, 2026" |
| ME | Method, Fire Mage playstyle & rotation | https://www.method.gg/guides/fire-mage/playstyle-and-rotation | "Patch 12.1.7 Last Updated: 3rd Dec, 2026" |
| WH-R | Wowhead, Fire Mage rotatie (Preheat) | https://www.wowhead.com/guide/classes/mage/fire/rotation-cooldowns-pve-dps | "Updated: 2026/10/13" (geen nieuwere versie gezien) |
| WH-UI | Wowhead, Fire Mage UI & Macros (Preheat) | https://www.wowhead.com/guide/classes/mage/fire/addons-macro-ui-imports | "Updated: 2026/10/13" |
| WH-A | Wowhead, Fire Mage abilities & talents (Preheat) | https://www.wowhead.com/guide/classes/mage/fire/abilities-talents-pve-dps | "Updated: 2026/10/13" |
| BF-1 | Blizzard-forum, "CDM is not tracking Heating Up and Hot Streak!" | https://us.forums.blizzard.com/en/wow/t/cdm-is-not-tracking-heating-up-and-hot-streak/2233728 | 22 jan 2026 (vóór Season 2) |
| BF-2 | Blizzard-forum, "Frostfire Empowerment Proc Texture" | https://us.forums.blizzard.com/en/wow/t/frostfire-empowerment-proc-texture/2195188 | 4 nov 2025 (vóór Midnight) |
| TT | Wowhead tooltips | https://nether.wowhead.com/tooltip/spell/<id> | geen datum of build op de tooltip; opgehaald 14 dec 2026 |

Let op: Icy Veins-rotatie van 30 nov is inhoudelijk gelijk aan de versie van 12 okt (12.1.5). Wowhead is na 13 okt niet bijgewerkt.

## Spell-id's (GEMETEN via TT, 14 dec 2026)

| id | Naam op tooltip | Bijzonderheid uit de tooltip |
|---|---|---|
| 11366 | Pyroblast | Talent, 4 sec cast |
| 190319 | Combustion | 10 sec, +100% crit chance; "Castable while casting other spells"; 2 min cd (zonder Kindling) |
| 153561 | Meteor | landt na 3 sec; 45 sec cd (30 sec via gelinkte spell 416719) |
| 108853 | Fire Blast | "Blasts the enemy, critically striking for ..." en "Castable while casting other spells." |
| 133 | Fireball | 1.75 sec cast |
| 2948 | Scorch | Talent; "When cast on a target below 30% health, Scorch is a guaranteed critical strike." "Castable while moving." |
| 1254851 | Flamestrike | "on your target", 3.5 sec cast, damage reduced beyond 8 targets |
| 2120 | Flamestrike | "on a selected location" (zelf richten), 3.5 sec cast |
| 431044 | Frostfire Bolt | Talent (hero), 1.75 sec cast |
| 195283 | Hot Streak | "two direct-damage critical strikes in a row" → volgende Pyroblast of Flamestrike instant |
| 269650 | Pyroclasm | Talent; bij het opmaken van Hot Streak 15% kans: volgende niet-instant Pyroblast of Flamestrike +230% damage, 20 sec, 2 stacks |
| 416094 | Fuel the Fire | Flamestrike kan Hot Streak opbouwen; +5% damage per geraakte vijand, max 25% |

Alle 12 bestaan nog met de naam die de kaart bedoelt.

## Per sleutel

### IDEA — OK
Kaart: "Crit twice in a row to light up Hot Streak, then throw an instant {SPELL:11366}."
- "twee crits op rij → Hot Streak → instant Pyroblast": GEMETEN, TT 195283.
- "light up": GEMETEN, maar zwak. WH-UI (13 okt 2026): "Heating Up is very important to track ... The only way to track it is to open your options and set Spell Alert Opacity." BF-1 (22 jan 2026): "The two semicircular arcs of fire that appear either sides of the character and grow in intensity as you go from Heating Up to Hot Streak". Dus: het licht op via de Spell Alert, als die aan staat.

### S1 — OK
Kaart: "Your big moment, every minute with the Kindling talent: {SPELL:190319} with {SPELL:153561}. Everything crits: chain {SPELL:108853} and {SPELL:11366}."
- "every minute with Kindling": GEMETEN, IV-R: "available every minute when talented into Kindling".
- "with Meteor": GEMETEN, IV-R: "Cast Meteor at any point during Combustion, making sure it will land before Combustion expires." ME: "Try to line up Meteor with Combustion if talented."
- "Everything crits": GEMETEN, TT 190319 (+100% crit chance).
- "chain Fire Blast and Pyroblast": GEMETEN, IV-R in Combustion: "3. Cast Pyroblast when you have Hot Streak." en "6. Cast Fire Blast to convert Heating Up into Hot Streak."
- Gat: Meteor ook buiten Combustion, zodra hij klaar is (IV-R: "Cast Meteor immediately as it becomes available. If you had to delay it more than 10 seconds, skip"). Gat: Combustion aan het eind van een cast (IV-R, WH-R).
- quizAnswer [1] = 190319 blijft goed (AFGELEID).

### S2 — OK
Kaart: "Heating Up lit up? {SPELL:108853} turns it into Hot Streak. It even works during another cast."
- GEMETEN, ME: "convert them into Hot Streak! via Fire Blast - remember that it's off the GCD, so you can convert Heating Up to Hot Streak! mid Fireball cast." TT 108853: "Castable while casting other spells."
- "lit up": GEMETEN via WH-UI/BF-1 (zie IDEA).
- Kanttekening (AFGELEID): IV-R en WH-R zetten buiten Combustion "Pyroclasm opmaken" vóór "Fire Blast". Omdat Fire Blast tijdens een cast kan, doet een beginner hier niets fout.

### S3 — OK
Kaart: "Hot Streak lit up? {SPELL:11366}. Best right as a {SPELL:133} finishes, so both land together."
- GEMETEN, IV-R: "5. Cast Pyroblast when you have Hot Streak. Cast it after a Fireball cast so they both land at the same time." ME: "Fireball > Pyroblast (with Hot Streak! proc) at the end of the Fireball".
- quizAnswer [3] = 11366 blijft goed.

### S4 — TWIJFEL (alleen het woord "lit up")
Kaart: "Pyroclasm lit up (if you took that talent)? Cast a slow {SPELL:11366}: it hits much harder."
- Inhoud GEMETEN: TT 269650 (+230% op een niet-instant Pyroblast); IV-R: "7. Hardcast Pyroblast when Pyroclasm procs."
- "lit up": NIET GEMETEN. Geen bron zegt dat Pyroclasm een Spell Alert of een gloeiende knop geeft. WH-A noemt alleen "a buff". Een beginner die op een gloed wacht, ziet die misschien nooit.
- Gat: in Combustion alleen als je 1 of minder Fire Blast-charges hebt en nog 3 sec over (IV-R); ME: "avoid hard-casting Pyroclasm during Hyperthermia windows."
- Voorstel: **"Got Pyroclasm in your buffs (if you took that talent)? Cast a slow {SPELL:11366}: it hits much harder."**
- quizAnswer: niet aanpassen (blijft 11366, de laatste SPELL).

### S5 — OK
Kaart: "Nothing else? {SPELL:133}. On the move: {SPELL:2948}, if you took it."
- GEMETEN, IV-R: "12. Fireball as your filler" en "13. Cast Scorch as filler when on the move". TT 2948: Talent, "Castable while moving."
- Gat: Scorch als filler onder 30% health (IV-R punt 10). Bij Frostfire is Frostfire Bolt de filler (IV-R punt 11; HERO2 zegt dat al).
- quizAnswer (2948) blijft goed.

### AOE — OK (bronnen oneens over het getal)
Kaart: "4 or more enemies: {SPELL:1254851} instead of {SPELL:11366} when Hot Streak lights up (or {SPELL:2120}, the one you aim yourself, if you took that)."
- "4 or more": GEMETEN, IV-R (30 nov): "Both during and outside of Combustion: 4 or more targets" (Frostfire en Sunfury). "You cast Flamestrike instead of Pyroblast." "Only replace Pyroblast, never replace a Fireball cast with Flamestrike!"
- Afwijkend: ME (3 dec) zegt in de tekst twee keer "Flamestrike should be used on 5 or more targets.", maar het Combustion-voorbeeld zegt "Flamestrike on 4 Targets or more". WH-R (13 okt): "Sunfury replaces Pyroblast with Flamestrike at 3 or more targets." / "Frostfire replaces Pyroblast with Flamestrike at 4 or more targets."
- 1254851 = Flamestrike "on your target", 2120 = Flamestrike "on a selected location": GEMETEN (TT). IV-R FAQ: "For most players, the auto-targeted option will be the best choice". quizAnswer AOE = 1254851 blijft goed.
- Gat: IV-R: "you should always be specced into Fuel the Fire to make casting Flamestrike worth it" en "When the target is above 90% health with Firestarter specced: Never use Flamestrike".

### MISTAKE — OK
Kaart: "{SPELL:108853} sitting at full charges. Keep it recharging, but save your charges for {SPELL:190319}."
- GEMETEN, ME: "Don't cap on Fire Blast Charges, let it always be on recharge, but always have a charge available" en "Try to hold at least 2 Fire Blast charges when going inside a Combustion window". WH-R: "Sitting on capped Fire Blast charges, or using them when you already have Hot Streak! up is wasteful."

### HERO1 — OK
Kaart: "Sunfury (best this season): when {SPELL:190319} ends, {SPELL:11366} is instant and always crits for a short while. Keep pressing it."
- "best this season": GEMETEN, IV-T: "For Season 2, Sunfury is looking to be the strongest Hero Talent tree in both AoE and single-target scenarios."
- Rest GEMETEN, IV-T: "Memory of Al'ar, which grants you Hyperthermia when Combustion ends. While Hyperthermia is active, you can spam instant-cast Pyroblasts or Flamestrikes". IV-R: "Even though Hyperthermia guarantees critical strikes". WH-R: "These casts are free, guaranteed to Crit, and ramp in damage."
- Gat: bij Sunfury geeft Meteor Pyroclasm (WH-A: "Sunfury Execution (SE) - Meteor grants Pyroclasm").

### HERO2 — TWIJFEL (alleen "When it lights up")
Kaart: "Frostfire: {SPELL:431044} replaces {SPELL:133}. When it lights up, it is instant and hits hard: cast it."
- Inhoud GEMETEN, IV-T: "replaces your Fireball for Frostfire Bolt ... Frostfire Empowerment, which makes your next Frostfire Bolt a very hard hitting instant-cast spell that also deals AoE damage."
- "lights up": NIET GEMETEN. BF-2 (4 nov 2025) vraagt Blizzard juist om een proc-plaatje voor Frostfire Empowerment ("Being able to see frostfire empowerment in the HUD is a very nice QoL"). Dat wijst erop dat er toen geen Spell Alert was. Of de knop nu gloeit: niet gevonden.
- Kanttekening: WH-R zet "Spend Frostfire Empowerment" onderaan de lijst. "cast it" is dus geen "eerst", maar dat zegt de kaart ook niet.
- Voorstel: **"Frostfire: {SPELL:431044} replaces {SPELL:133}. Sometimes your next one is instant and hits hard (Frostfire Empowerment, in your buffs): cast it then."**
- quizAnswer: HERO heeft geen quiz-override; niets aanpassen.

### W1 — OK
Kaart: Combustion laat alles critten; Meteor landt even later, zorg dat hij landt terwijl Combustion nog loopt.
- GEMETEN: TT 190319 (10 sec, +100% crit); TT 153561 ("lands ... after 3 seconds"); IV-R "making sure it will land before Combustion expires".
- "every hit builds Hot Streak / Pyroblast after Pyroblast": AFGELEID uit TT 195283 + 100% crit.

### W2 — OK
Kaart: "... {SPELL:108853} always crits and you can cast it while casting something else ..."
- GEMETEN, TT 108853: "Blasts the enemy, critically striking for ..." en "Castable while casting other spells."

### W3 — OK
Kaart: Pyroblast gooien als Fireball klaar is; beide crit = nieuwe Hot Streak; één crit = je houdt Heating Up.
- GEMETEN, IV-R: "If only one of the spells critically strikes, Heating Up will proc" en "0.2-second grace period where Heating Up will not be canceled if two spells impact simultaneously and only one critically strikes". WH-R: "If two spells Crit at the same time, you skip Heating Up, straight to Hot Streak!"

### W4 — OK
Kaart: "Spending {SPELL:195283} sometimes gives {SPELL:269650} (a talent) ... With this season's tier set it also always crits ..."
- GEMETEN, TT 269650: "Each time you consume Hot Streak, there is a 15% chance ..." (+230%).
- Tier set GEMETEN, IV-R: "2pc: Pyroclasm causes Pyroblast and Flamestrike to always critically strike."

### W5 — OK
Kaart: Fireball is je filler; Scorch-talent kan in beweging en crit altijd bij lage health.
- GEMETEN, TT 2948: "When cast on a target below 30% health, Scorch is a guaranteed critical strike." "Castable while moving." WH-R: "Scorch ... is guaranteed to Crit in execute."
- "low health" zonder getal (30%) is vaag maar niet fout.

### WAOE — OK
Kaart: "{SPELL:195283} makes {SPELL:2120} instant too, and it burns every enemy in the circle. With {SPELL:416094} it hits harder for every enemy it hits, so in a group it beats {SPELL:11366}."
- GEMETEN: TT 195283 (Pyroblast of Flamestrike instant); TT 2120 ("all enemies in the area", minder boven 8 doelen); TT 416094 (+5% per vijand, max 25%).
- "in a group it beats Pyroblast": AFGELEID uit IV-R "4 or more targets".
- Klein punt (AFGELEID): hier staat 2120 (zelf richten), terwijl de kaart bij AOE 1254851 aanraadt. Zelfde naam, dus geen fout.

### TERMS — OK
- GEMETEN: TT 195283; WH-A: "Heating Up (HU) - When a direct-damage spell Critically strikes, you gain this buff."; IV-R: "normally, if only one of them crits, and the other does not, you will lose the Heating Up."

## Gaten (geen fout, alleen weggelaten)
1. Meteor ook buiten Combustion, meteen als hij klaar is (IV-R punt 3).
2. Combustion aan het eind van een cast starten (IV-R, WH-R: "try to always activate it at the end of a cast").
3. Pyroclasm in Combustion alleen bij weinig Fire Blast-charges; niet tijdens Hyperthermia (IV-R, ME).
4. Hot Streak vasthouden als Combustion binnen 3-4 sec klaar is (ME).
5. Scorch als filler onder 30% health (IV-R punt 10).
6. AoE: Fuel the Fire altijd nemen; geen Flamestrike boven 90% met Firestarter (IV-R).
7. Sunfury: Meteor geeft Pyroclasm (WH-A).
8. Spell Alerts moeten aan staan om Heating Up te zien (WH-UI: "I recommend setting Spell Alert Opacity to 50% or higher").
