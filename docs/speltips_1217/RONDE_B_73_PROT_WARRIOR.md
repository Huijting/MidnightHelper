# Ronde B — speelkaart 73 Protection Warrior (12.1.7)

Gemaakt: 14 dec 2026. Onafhankelijke tweede controle. Alleen gelezen, niets veranderd.
Gecontroleerd: `Locales/enUS.lua` regels 2061-2075 (alle `PLAYCARD_73_*`) en `Modules/PlayCards.lua` regels 150-156.
Werkwijze: eerst mijn eigen oordeel per sleutel. Pas daarna `RONDE_A_73_PROT_WARRIOR.md` gelezen.

## Uitslag

**13 OK, 0 FOUT, 2 TWIJFEL** (W1 en W4).

- quizAnswer = { [4] = 163201 } blijft. Geen enkele quiz-stap hoeft te veranderen.
- HERO1 en HERO2 zitten niet in de quiz. `PlayCards.lua` regel 40 zegt: "`quizAnswer` takes step numbers and `AOE`." (GEMETEN)
- Ik ben het op alle punten met A eens. Ik voeg een paar kanttekeningen toe die A niet noemde (zie "Wat A miste").

## Mijn besluiten over A's drie punten

### W1 — "Pressing it while it is still up adds the time on."

**Besluit: TWIJFEL. Zin weghalen (A's voorstel).** Rob mag hem terugzetten als hij het in het spel ziet.

- Waarschijnlijk is het waar. Dat is AFGELEID, uit drie dingen:
  - Method (10 dec 2026) zegt: "Shield Block if it's not up or you are about to cap charges." Icy Veins Easy Mode zegt: "spend a charge if you are about to be at 2 charges". Allebei laten je drukken terwijl hij nog aan staat. Dat is alleen slim als de tijd niet verloren gaat. (citaten GEMETEN, conclusie AFGELEID)
  - Warcraft Wiki "Shield Block" (geen datum op de pagina): "Patch 7.2.5 (2017-06-13): Shield Block can only be extended to a maximum of three times its base duration." Er staat geen latere patch die dit weghaalt. (GEMETEN, maar oud. Dat er geen latere regel staat, bewijst niets.)
  - Blizzard-forum 16 juli 2022: "it'll add 6 seconds up to 3 stacks total". (GEMETEN, oud, spelersbericht)
- Niet GEMETEN voor 12.1.7:
  - De tooltip van 2565 (nether, 14 dec 2026) zegt niets over optellen.
  - Icy Veins rotatie en spell summary (30 nov 2026) noemen alleen talenten die de tijd verlengen: Enduring Defenses (+2 s) en Heavy Repercussions (+1 s per {SPELL:23922}). Niet opnieuw drukken.
  - In de DB2-cache staat geen tabel waarin ik dit betrouwbaar kan lezen.
- Snelle test voor Rob (10 seconden): druk twee keer achter elkaar op Shield Block. Toont de buff dan ongeveer 12 seconden? Dan klopt de zin en mag hij blijven.
- quizAnswer: verandert niet. W1 is de uitleg bij S1.

Voorstel (zelfde als A, laatste zin weg):
> "{SPELL:2565} blocks every melee hit for a few seconds, and while it is up your {SPELL:23922} hits harder. It has 2 charges: while both are full, no new one is charging, so that is wasted time."

### W4 — "on a nearly dead enemy, {SPELL:163201} hits harder"

**Besluit: TWIJFEL. "hits harder" vervangen (A's voorstel).**

- Tooltip 163201 Execute (nether, 14 dec 2026, GEMETEN): "20 to 40 Rage", "causing up to [2.0 * (242.125% of Attack Power)] Physical damage based on Rage spent".
- Tooltip 6572 Revenge (nether, 14 dec 2026, GEMETEN): "20 Rage", "(281.664% of Attack Power) Physical damage to all enemies in front of you".
- AFGELEID: met 20 Rage doet Execute ongeveer 242%. Revenge doet 282%. Execute wint pas boven ongeveer 24 Rage. En Revenge raakt alle vijanden vóór je, Execute maar één. Dus "hits harder" klopt niet altijd. (Ik neem aan dat de schaal recht oploopt met Rage. Spec-aura's ken ik niet.)
- Het advies zelf klopt wel. Icy Veins (30 nov 2026, GEMETEN): "Execute should be used over Revenge as soon as the targets hits the health threshold."
- quizAnswer: verandert niet. W4 is de uitleg bij S4.

Voorstel (zelfde als A):
> "{SPELL:6343} hits every enemy around you and gives Rage. {SPELL:385952} rushes in, hits a whole group and turns on {SPELL:2565} for free. Spare Rage goes to {SPELL:6572}, which sometimes lights up for free; on a nearly dead enemy, use {SPELL:163201} instead."

### S4 — Execute boven Revenge, voor beide hero-bomen?

**Besluit: OK. S4 laten staan. quizAnswer [4] = 163201 blijft.**

- Voor Execute boven Revenge (GEMETEN):
  - Icy Veins rotatie (30 nov 2026). Deze lijst noemt Demolish én Thunder Blast, dus hij geldt voor beide bomen.
  - Method Mountain Thane-lijst (10 dec 2026): "... Thunder Clap, Execute, Revenge".
- Andersom (GEMETEN):
  - Method Colossus-lijst (10 dec 2026): "... Shield Slam, Revenge, Thunder Clap, Execute".
  - Wowhead rotatie (13 okt 2026, nog van vóór 12.1.7): Revenge vóór "Execute targets at or below 20%", voor beide bomen.
- De gidsen zijn het dus oneens over Colossus. De nieuwste Icy Veins steunt de kaart. Method overview (5 dec 2026): "With Patch 12.1.7, Protection Warrior didn't receive any changes." Het verschil is klein en gaat over wat meer schade. Een beginner gaat er niet dood aan.
- Daarom geen tekst per boom. HERO2 zegt al: "Spare Rage goes to {SPELL:6572}." Dat dekt het Colossus-advies genoeg.

## Wat A miste (niets hiervan is een fout)

1. **Colossus en Thunder Clap.** Method (10 dec 2026, GEMETEN): "Colossus only presses Thunderclap to refresh Rend or as a filler, and otherwise prioritizes Revenge." Icy Veins (30 nov 2026, GEMETEN) bij Colossus: "Revenge hits harder than Thunder Clap, this means that for maximum damage output, your extra Rage should go into Revenge instead of Ignore Pain". S4 zegt "{SPELL:6343} ... on cooldown". Voor Colossus is dat volgens Method niet het beste. Maar de algemene lijst van Icy Veins zet Thunder Clap wél boven betaalde Revenge. De gidsen zijn het oneens, dus ik laat het weg. Geen voorstel.
2. **Gratis Revenge snel drukken.** Icy Veins (30 nov 2026, GEMETEN): "Our current Tier Set puts heavy emphasis on the free Revenge procs. If you fail to hit Revenge in the 5 second buff window, you will miss out on the 4 piece bonus". In de prioriteitslijst staat "Revenge if free" boven de gewone Thunder Clap. De kaart zegt in S4 "Nothing else ready? {SPELL:6572}". Dat is goed genoeg voor een beginner. Het hangt van de tier set af. Geen voorstel.
3. **Shield Wall (871) staat niet op de kaart.** Method (10 dec 2026, GEMETEN) zegt dat je hem vaak moet gebruiken. Dit is een rotatiekaart, geen kaart voor noodknoppen. Geen voorstel.
4. **Hero-tips zijn nog gidsadvies.**
   - HERO1: Icy Veins (GEMETEN): Thunder Blast "can stack up to 2 times", "Avatar grants you 2 stacks of Thunder Blast", "try to use all your remaining Thunder Blasts before pressing Avatar". "Press it right away" past daarbij. OK.
   - HERO2: Icy Veins (GEMETEN): "Demolish should be used on cooldown", het liefst met Avatar. OK.
5. **Volgorde S1-S4 is nog die van de gidsen.** Method Mountain Thane (GEMETEN): Shield Block, Ignore Pain, Demo Shout, Shield Charge, Thunder Blast, Shield Slam, Thunder Clap, Execute, Revenge. De kaart: S1 Shield Block, S2 Ignore Pain, S3 Avatar/Demo/Shield Slam, S4 Thunder Clap/Shield Charge/Revenge/Execute. Dat klopt in grote lijnen. Shield Charge staat in de kaart iets later. Hij staat wel in "on cooldown", dus dat is goed. (AFGELEID)
6. **Bouwchat, niet voor mij:** de `source`-regel in `PlayCards.lua` regel 152 noemt nog "Icy Veins 18 Aug · Method 11 Aug 2026". De pagina's zijn nu van 30 nov en 10 dec 2026. En `stampOnly` mag weg na A+B.

## Per sleutel (mijn oordeel, gevormd vóór ik A las)

| Sleutel | Oordeel | Belangrijkste bewijs |
|---|---|---|
| IDEA | OK | Shield Slam 15 Rage: GEMETEN (DB2 SpellEffect, energize; tooltip). Rage naar Shield Block en Ignore Pain: GEMETEN (Icy Veins 30 nov). |
| S1 | OK | 2 charges, 16 s: GEMETEN (tooltip 2565; Icy Veins). Niet op 2 charges blijven: GEMETEN (Method 10 dec; Icy Veins Easy Mode). Quiz → 2565. |
| S2 | OK | IP om Rage niet te verspillen: GEMETEN (Method; Icy Veins). "Off the global cooldown": GEMETEN (Icy Veins 30 nov: "use Ignore Pain to dump any excessive Rage, as it is off the global cooldown"). Quiz → 190456. |
| S3 | OK | Avatar en Demo Shout bovenaan: GEMETEN (Icy Veins lijst stap 1 en 2). Shield Slam grootste Rage-bron: GEMETEN (15 Rage tegen 5 voor Thunder Clap, Icy Veins). Quiz → 23922. |
| S4 | OK | Zie besluit hierboven. Quiz → 163201 (quizAnswer). |
| AOE | OK | Icy Veins (GEMETEN): "worth casting Thunder Clap ... over Shield Slam in order to pick up those enemies". Quiz → 6343. |
| MISTAKE | OK | Revenge 20 Rage: GEMETEN (tooltip). Rage nodig voor overleven: GEMETEN (Icy Veins). |
| HERO1 | OK | Zie "Wat A miste" punt 4. 435222 = Thunder Blast: GEMETEN (DB2 SpellName). |
| HERO2 | OK | Demolish 30 s cd: GEMETEN (tooltip 436358). Op cooldown met Avatar, extra Rage naar Revenge: GEMETEN (Icy Veins; Method). |
| W1 | TWIJFEL | Eerste twee zinnen GEMETEN (tooltip 2565: 6 s, +30% Shield Slam, 2 charges). Laatste zin niet gemeten. Zie besluit. |
| W2 | OK | Tooltip 190456 (GEMETEN): 50%, telt op tot 30% van je HP. Icy Veins: "the absorb does stack, just not very much". Max 100 Rage: GEMETEN (Icy Veins). |
| W3 | OK | Shield Slam reset uit Devastate/Thunder Clap/Revenge/Execute: GEMETEN (tooltip 23922). Avatar +20% schade en 3% minder schade: GEMETEN (tooltip 107574). Demo Shout 20% minder: GEMETEN (tooltip 1160). |
| W4 | TWIJFEL | Thunder Clap 5 Rage: GEMETEN (Icy Veins). Shield Charge geeft Shield Block: GEMETEN (tooltip 385952). Gratis Revenge: GEMETEN (tooltip 6572; DB2 SpellActivationOverlay rij 1488 = 5302 met schermeffect). "Hits harder": zie besluit. |
| WAOE | OK | Thunder Clap raakt alles om je heen: GEMETEN (tooltip). Pakt het pack op: GEMETEN (Icy Veins). "Enemies go after whoever bothers them most": AFGELEID (zo werkt threat). |
| TERMS | OK | Begint leeg, max 100, Rage als vijanden je raken: GEMETEN (Icy Veins 30 nov). "Boven een volle balk verloren": AFGELEID uit max 100. |

## Bronnen

| Bron | Datum op de pagina | Gebruikt voor |
|---|---|---|
| Icy Veins rotatie (Mwahi): https://www.icy-veins.com/wow/protection-warrior-pve-tank-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | prioriteit, Execute boven Revenge, IP off GCD, AoE, Mountain Thane, Colossus, tier set, Rage |
| Icy Veins spell summary (Mwahi) | 30 nov 2026 | Enduring Defenses, Heavy Repercussions, Thunder Clap 5 Rage, Execute 20-40 Rage |
| Icy Veins Easy Mode | gelezen 14 dec 2026 | "spend a charge if you are about to be at 2 charges" |
| Method playstyle-and-rotation (Nate): https://www.method.gg/guides/protection-warrior/playstyle-and-rotation | "Patch 12.1.7 Last Updated: 10th Dec, 2026" | lijsten Mountain Thane en Colossus, Shield Wall |
| Method overview | "Last Updated: 5th Dec, 2026" | "didn't receive any changes" in 12.1.7 |
| Wowhead rotatie (in mijn Exa-resultaat: Pumps; A noemt Reholy) | "Updated: 2026/10/13" | Revenge boven Execute (oud, vóór 12.1.7) |
| Wowhead abilities en talents (Reholy) | "Updated: 2026/10/13" | Heavy Repercussions, Enduring Defenses |
| Warcraft Wiki Shield Block | geen datum | patch 7.2.5: verlengen tot 3x de basistijd |
| Blizzard-forum "Shield block question" | 16 juli 2022 | spelersbericht: telt 6 s op, tot 3 stacks |
| Tooltips `https://nether.wowhead.com/tooltip/spell/<id>` | opgehaald 14 dec 2026 | 2565, 190456, 6572, 23922, 385952, 107574, 1160, 436358, 435222, 163201 |
| DB2 cache build 12.1.7.71423 | build 12.1.7 | SpellName, SpellEffect (Rage), SpellActivationOverlay |

Spell-ids die ik gebruik (alle namen GEMETEN in DB2 SpellName 12.1.7.71423): 2565 Shield Block, 190456 Ignore Pain, 23922 Shield Slam, 6343 Thunder Clap, 385952 Shield Charge, 6572 Revenge, 5302 Revenge!, 163201 Execute, 107574 Avatar, 1160 Demoralizing Shout, 435222 Thunder Blast, 436358 Demolish, 871 Shield Wall.

## A vs B

| Sleutel | A | B | Eens? | Opmerking |
|---|---|---|---|---|
| IDEA | OK | OK | ja | |
| S1 | OK | OK | ja | |
| S2 | OK | OK | ja | A mat de GCD ook in DB2 SpellCooldowns (build 70892). Ik had die tabel niet; ik gebruik het Icy Veins-citaat. |
| S3 | OK | OK | ja | |
| S4 | OK (kanttekening) | OK | ja | Beide: laten staan, quizAnswer [4] = 163201 blijft. Geen tekst per hero-boom. |
| AOE | OK | OK | ja | |
| MISTAKE | OK | OK | ja | |
| HERO1 | OK | OK | ja | |
| HERO2 | OK | OK | ja | B noemt ook Method "Colossus only presses Thunderclap ... as a filler". Geen wijziging. |
| W1 | TWIJFEL | TWIJFEL | ja | B beslist: laatste zin weg (A's voorstel), tenzij Rob in het spel ziet dat de tijd optelt. |
| W2 | OK | OK | ja | |
| W3 | OK | OK | ja | |
| W4 | TWIJFEL | TWIJFEL | ja | Zelfde voorstel: "on a nearly dead enemy, use {SPELL:163201} instead." |
| WAOE | OK | OK | ja | |
| TERMS | OK | OK | ja | |
| quizAnswer | blijft | blijft | ja | { [4] = 163201 } |
