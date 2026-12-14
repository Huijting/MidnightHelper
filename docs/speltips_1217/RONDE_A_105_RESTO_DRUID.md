# Ronde A — speelkaart 105 Restoration Druid (12.1.7)

Gemaakt op 14 dec 2026 door een onderzoeks-agent (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.
Ik heb `docs/WHY_DRUID_2026-10-11.md` niet gelezen. Mijn opdracht verbiedt lezen onder `docs/`.

## Uitslag

16 sleutels nagekeken: **13 OK, 1 FOUT, 2 TWIJFEL.**

- **FOUT:** S1. Alleen de stijl is fout. "Lifetreading" staat er als gewoon woord, terwijl `{SPELL:1217941}` kan. De inhoud klopt wel.
- **TWIJFEL:** S2. De tekst klopt. Maar de quiz vraagt nu naar het talent Power of the Archdruid en niet naar de knop. Oplossing: `quizAnswer[2] = 18562`.
- **TWIJFEL:** WAOE. "heals five friends": met het talent Improved Wild Growth zijn het er 7.
- De hero-zinnen kloppen: Wildstalker is volgens de gidsen de beste keuze. Bij Keeper of the Grove roept Swiftmend soms een Dryad op die een kleine Tranquility cast (talent Sylvan Beckoning).
- Er staan geen zinnen op de kaart die een beginner verkeerd laten wachten. Er staat ook geen oude mechaniek op.
- Advies voor de bouwchat (geen locale-sleutel): zet in `PlayCards.lua` bij [105] de `source` op
  `"Icy Veins 30 Nov · Method 10 Dec · Wowhead 30 Oct 2026"`. Doe dat pas na ronde B.

## Bronnen

| Bron | Datum op de pagina | Patch | Hoe gelezen |
|---|---|---|---|
| Icy Veins, Resto Druid Rotation/Cooldowns (Voulk) | "Last Updated: Nov 30, 2026". Changelog: "30 Nov. 2026: Reviewed for Patch 12.1.7." | 12.1.7 | Exa fetch met `?x=1`, 14 dec 2026 |
| Method, Resto Druid Playstyle and Rotation (BirraGzeeZ) | "Patch 12.1.7 Last Updated: 10th Dec, 2026" | 12.1.7 | Exa fetch met `?x=1`, 14 dec 2026 |
| Wowhead, Restoration Druid Rotation Guide (Voulk) | "Updated: 2026/10/30" | Season 2, **niet bijgewerkt voor 12.1.7** | De fetch gaf een timeout. Ik las alleen de tekst uit Exa-zoekresultaten, 14 dec 2026 |
| Wowhead, Healer Guide overview (hero-keuze) | geen datum zichtbaar | ? | Exa-zoekresultaat |
| Wowhead, Midnight Season 2 Raid Tips | 13 okt 2026 | Season 2 | Exa-zoekresultaat (alleen de eerste baas zichtbaar: Wildstalker) |
| Wowhead tooltips (`nether.wowhead.com/tooltip/spell/<id>`) | live, opgehaald op 14 dec 2026 | live | curl |
| DB2 `SpellName`, `TraitDefinition` | build 12.1.7.71423 | 12.1.7 | cache-csv's in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\` |

Een kanttekening bij Wowhead. Volgens de changelog van Icy Veins kwam 12.1.5 rond 12 okt en 12.1.7 rond 30 nov. Dan is de Wowhead-gids van 30 okt dus van 12.1.5 (AFGELEID). Zijn advies is hetzelfde als dat van de twee nieuwere gidsen.

## Spell-ids

Alle id's hieronder zijn GEMETEN in `SpellName.enUS.csv` (12.1.7.71423). Achter "TD" staat de TraitDefinition-ID: dat bewijst dat het een talent is (GEMETEN in `TraitDefinition.enUS.csv`, 12.1.7.71423).

Op de kaart:

| id | Naam | Opmerking |
|---|---|---|
| 740 | Tranquility | 3 min cd, healt alle bondgenoten binnen 40 yd (tooltip) |
| 774 | Rejuvenation | 5% mana (tooltip) |
| 5176 | Wrath | 0.2% base mana (tooltip) |
| 8936 | Regrowth | 10% mana, 1.5 s cast (tooltip) |
| 18562 | Swiftmend | "Consume a Regrowth, Wild Growth, or Rejuvenation effect" (tooltip) |
| 33763 | Lifebloom | bloeit aan het eind; op 1 doel tegelijk (tooltip) |
| 48438 | Wild Growth | "up to 5 injured allies" (tooltip) |
| 132158 | Nature's Swiftness | TD 108106. Volgende Regrowth is instant, gratis en heelt 60% meer (tooltip) |
| 145205 | Efflorescence | TD 108116. "three injured allies ... every 2 sec" (tooltip) |
| 158478 | Soul of the Forest | TD 108114. Swiftmend: volgende Regrowth of Rejuvenation +60% (tooltip) |
| 207383 | Abundance | TD 133084. Bij 5+ Rejuvenations kost Regrowth 60% minder en heeft het 60% meer crit (tooltip) |
| 289237 | Master Shapeshifter | TD 119816. Wrath geeft mana terug (tooltip) |
| 392302 | Power of the Archdruid | TD 108126. Volgende Rejuv/Regrowth op 2 extra bondgenoten binnen 20 yd (tooltip) |
| 440118 | Implant | TD 122241. Swiftmend of Wild Growth laat een Symbiotic Bloom groeien (tooltip) |
| 1217941 | Lifetreading | TD 133510, OverridesSpellID = 145205. Efflorescence groeit onder je Lifebloom-doel (tooltip) |

Ter onderbouwing (staan niet op de kaart):

| id | Naam | Wat het bewijst |
|---|---|---|
| 1264614 | Sylvan Beckoning | TD 140727. Resto: "Your periodic heals have a chance to empower your next Swiftmend to summon a Dryad to assist you, casting Tranquility at 10% effectiveness and Regrowth ... onto your lowest health ally." (tooltip) |
| 440119 | Vigorous Creepers | TD 122239. "Symbiotic Blooms increase the healing your spells do to affected targets by 20%." (tooltip) |
| 1226140 | Grove Guardians | TD 119732 en 122116. "Casting Swiftmend or Wild Growth summons a Treant ..." Het is een talent, geen knop (tooltip) |
| 428731 | Harmony of the Grove | TD 122215. Elke Grove Guardian: +5% healing done (tooltip) |
| 328025 | Improved Wild Growth | TD 108101. Wild Growth heelt 2 extra doelen (tooltip) |
| 113043 | Omen of Clarity | TD 108148 en 133509. Lifebloom-tick: 4% kans op Clearcasting, en dan is de volgende Regrowth gratis (tooltip) |
| 392410 | Verdant Infusion | TD 108142 en 142268. Swiftmend verbruikt de HoT dan niet meer (tooltip) |
| 77495 | Mastery: Harmony | +10% healing per Resto-HoT op het doel (tooltip) |

Niet nagegaan: of elk talent in de 12.1.7-boom op een plek staat die een speler kan kiezen (TraitNodeEntry-pad).

## Per sleutel

### PLAYCARD_105_IDEA — OK
"Put HoTs on people early, then fill the big holes with {SPELL:8936}."
- GEMETEN, Method 10 dec 2026: "pre-HoTing ahead of major damage is still more effective than reacting".
- GEMETEN, Wowhead 30 okt 2026: "use Regrowth as your primary healing button when people take damage".

### PLAYCARD_105_EASY — OK
- Lifebloom op de tank: GEMETEN. Icy Veins (dungeon) zegt "Keep Lifebloom on a tank or a player taking heavy damage". Method (M+) zegt "ideally on your tank".
- Rejuvenation vooraf: GEMETEN. Icy Veins zegt "casting Rejuvenation on DPS in the party".
- Regrowth bij een groot gat: GEMETEN in alle drie de gidsen.
- Wrath als niemand healing nodig heeft: GEMETEN. Icy Veins: "do cast Wrath at least". Method: "cast some Wraths during downtimes".

### PLAYCARD_105_S1 — FOUT (alleen stijl)
De inhoud klopt:
- Lifebloom altijd op: GEMETEN, Method en Wowhead ("Lifebloom which should be at 100%").
- "on yourself in a raid": GEMETEN. Icy Veins: "Keep Lifebloom on yourself". Method: "ideally on yourself". Wowhead: "Maintain Lifebloom on yourself".
- Efflorescence volgt Lifebloom met Lifetreading: GEMETEN in de tooltip van 1217941 en bij Icy Veins. Wowhead zegt: "the default build does" (Lifetreading nemen).

Fout: "Lifetreading" staat als gewoon woord. `{SPELL:1217941}` bestaat (GEMETEN) en staat al in W1.

Voorstel:
> Keep {SPELL:33763} up all the time: on the tank, or on yourself in a raid. With the {SPELL:1217941} talent your {SPELL:145205} follows it; without it, put it under the group.

quizAnswer: `[1] = 33763` blijft goed. 33763 staat ook in het voorstel 1x.

### PLAYCARD_105_S2 — TWIJFEL (alleen de quiz)
De tekst klopt:
- Swiftmend op cooldown: GEMETEN. Icy Veins: "Cast Swiftmend on cooldown". Method: "use Swiftmend on cooldown". Wowhead: "Cast Swiftmend on cooldown, even if the party is reasonably healthy".
- Het doel moet je Rejuvenation, Regrowth of Wild Growth hebben: GEMETEN (tooltip 18562).
- Daarna Rejuvenation: GEMETEN. Method: "Always spend your Soul of the Forest procs on Rejuvenation". Icy Veins: "follow it with Rejuvenation" (bij zware schade in een dungeon kies je Regrowth, dus "(or Regrowth)" in W2 klopt ook).
- Op twee vrienden extra: GEMETEN in de tooltips van 158478 en 392302 ("2 additional targets within 20 yards").

Quizprobleem (GEMETEN in de code): `PlayCards.lua` regels 33-35 zeggen dat zonder `quizAnswer[step]` de laatste {SPELL} van de stap het antwoord is. Bij [105] staat geen `[2]`. Dan is het antwoord 392302, Power of the Archdruid. Dat is een talent en geen knop die je drukt. 18562 staat 1x in S2, en 774 staat er 3x in.

Voorstel: tekst laten staan. Zet `quizAnswer = { [1] = 33763, [2] = 18562, [3] = 8936, AOE = 48438 }`. "Swiftmend" staat niet als gewoon woord in S2. De quiz kan het antwoord dus netjes blanco maken.

### PLAYCARD_105_S3 — OK
- Regrowth heeft geen cooldown en kost 1.5 s cast: GEMETEN (tooltip). "always allowed" is dus AFGELEID uit "geen cooldown".
- Nature's Swiftness maakt het instant en gratis: GEMETEN (tooltip 132158: "instant, free ... heals for an additional 60%").
- Advies GEMETEN. Icy Veins: "pair the cast with Nature's Swiftness". Method: "Nature's Swiftness + Regrowth". Wowhead: "React to anyone dropping very low with Nature's Swiftness + Regrowth".
- quizAnswer `[3] = 8936` staat 1x in S3. Goed.

### PLAYCARD_105_S4 — OK
- Wrath als er niets te healen is: GEMETEN in alle drie de gidsen.
- Icy Veins zet Starsurge vóór Wrath. Voor een beginner is alleen Wrath genoeg (AFGELEID; Icy Veins zegt zelf "do cast Wrath at least").
- De quiz kiest de laatste {SPELL}: 5176, die 1x voorkomt. Goed.

### PLAYCARD_105_AOE — OK
- 5 Rejuvenations vóór groepsschade: GEMETEN. Icy Veins: "You want five active during all dangerous damage". Wowhead: "putting Rejuvenation on the group".
- Daarna Wild Growth en Regrowth: GEMETEN. Method: "Swiftmend and Wild Growth as the damage hits, followed by regrowths". Wowhead: "Cast Wild Growth as the boss begins its cast", daarna Swiftmend en Regrowth.
- Regrowth goedkoop met Abundance: GEMETEN (tooltip 207383).
- Tranquility bij zware schade: GEMETEN, Method en Icy Veins.
- De gidsen noemen ook Swiftmend vóór Regrowth. De kaart laat dat hier weg, maar S2 zegt het al. Dat is een vereenvoudiging, geen fout (AFGELEID).
- quizAnswer `AOE = 48438` staat 1x. Goed.

### PLAYCARD_105_MISTAKE — OK
- GEMETEN, Icy Veins FAQ: "Make sure you are not casting Regrowth without Abundance active."
- 60% goedkoper: GEMETEN (tooltip 207383) en Wowhead Season 2-overzicht ("its mana cost is reduced by 60%").

### PLAYCARD_105_HERO1 — OK
- "best this season": GEMETEN. Icy Veins zet het label "best choice" bij Wildstalker. Method: "Wildstalker this season is the go-to build for raiding". Wowhead Raid Tips: de eerste baas is Wildstalker (de rest heb ik niet gezien).
- Let op (geen fout): Method zegt dat Keeper of the Grove in M+ iets sterker heelt als je geen Cat-weaving doet. "best this season" geldt dus vooral voor raids. Wil de bouwchat dat preciezer, dan kan het zo: "Wildstalker (best for raids this season)".
- "no new button": AFGELEID. Wowhead: "Both of our trees are fairly passive". De tooltips van Implant en Vigorous Creepers zijn passief.
- Swiftmend laat een bloem achter met Implant: GEMETEN (tooltip 440118). Wowhead: "Swiftmend will also put a Symbiotic Blooms on the target ... via Implant".
- "that target gets more healing": GEMETEN. Tooltip 440119 Vigorous Creepers: +20%. Icy Veins: "increases our healing received by 20%". Method noemt Vigorous Creepers. Dat de gidsbuild Vigorous Creepers neemt, is AFGELEID uit Method.

### PLAYCARD_105_HERO2 — OK
- "Each little tree helper makes your heals stronger": GEMETEN. Tooltip 428731: +5% per Grove Guardian. Method: "Each Grove Guardian summoned grants 5% increased healing done".
- "no new button": GEMETEN. Grove Guardians 1226140 is een talent: "Casting Swiftmend or Wild Growth summons a Treant". Method: "Grove Guardians are tied to Swiftmend and Wild Growth".
- "sometimes Swiftmend also calls a Dryad that casts a small Tranquility": GEMETEN. Dat is het talent Sylvan Beckoning (1264614, Tranquility op 10%). Method zegt hetzelfde.
- Let op: Dryad 1236556 is een ander, oud tierset-effect uit 11.2 (via Incarnation/Convoke). Dat is hier niet bedoeld. De kaart klopt dus met het Midnight-talent.

### PLAYCARD_105_W1 — OK
- Lifebloom heelt de hele tijd en bloeit aan het eind: GEMETEN (tooltip 33763).
- "its ticks can make your next Regrowth free": GEMETEN (tooltip 113043 Omen of Clarity, 4% kans per tick). Dat het talent in de build zit, is AFGELEID uit Method ("Regrowth (especially clearcasts)").
- Efflorescence: 3 gewonde vrienden per tick: GEMETEN (tooltip 145205).
- Volgt Lifebloom met Lifetreading: GEMETEN (tooltip 1217941).

### PLAYCARD_105_W2 — OK
- Instant grote heal, alleen op een vriend met Rejuv/Regrowth/Wild Growth: GEMETEN (tooltip 18562).
- "it normally uses that up": GEMETEN. De tooltip zegt "Consume". Verdant Infusion (392410) kan dat veranderen. Maar Method zegt "Swiftmend ... to consume the Regrowth HoT", dus de gidsbuild verbruikt de HoT (AFGELEID). "normally" klopt.
- Volgende Rejuv/Regrowth heelt meer en raakt nog twee vrienden: GEMETEN (tooltips 158478: +60%, en 392302).
- "Three for one press ... 5 Rejuvenations fast": GEMETEN. Wowhead: "Pressing Swiftmend before Rejuvenation will cause your next cast to spread three HoTs instead of one." Method: "Each time you cast Swiftmend, you spread 3 Rejuvenations".

### PLAYCARD_105_W3 — OK
- Regrowth heeft geen cooldown: GEMETEN (tooltip).
- Heelt meer op iemand met je HoTs: GEMETEN (tooltip 77495 Mastery: Harmony).
- Nature's Swiftness: instant, gratis, sterker: GEMETEN (tooltip 132158).

### PLAYCARD_105_W4 — OK
- Wrath kost bijna geen mana: GEMETEN (tooltip 5176: 0.2% base mana).
- Master Shapeshifter geeft mana terug: GEMETEN (tooltip 289237). Method: "you gain some very valuable mana via Master Shapeshifter". Wowhead: "regenerate mana via the Master Shapeshifter talent".
- "helps your group finish the fight sooner": AFGELEID (meer schade is een korter gevecht). NIET GEMETEN, maar wel vanzelfsprekend.

### PLAYCARD_105_WAOE — TWIJFEL
- Abundance-deel: GEMETEN (tooltip 207383: 60% goedkoper en 60% meer crit).
- Tranquility heelt iedereen om je heen en heeft een lange cooldown: GEMETEN (tooltip 740: binnen 40 yd, 3 min).
- "heals five friends at once": de basis-tooltip zegt "up to 5" (GEMETEN). Improved Wild Growth (328025, een talent) maakt er 2 meer van (GEMETEN). Method schrijft: "While Tree of Life is active, Wild Growth also heals up to 9 targets". Tree of Life geeft +2 (GEMETEN, Wowhead-tooltip 48438: "Tree of Life: Affects 2 additional targets"). Dus de Method-build heelt normaal 7 doelen (AFGELEID). "five" is dan te weinig.

Voorstel:
> With the {SPELL:207383} talent and 5 {SPELL:774}s out, {SPELL:8936} costs much less and crits far more often. {SPELL:48438} heals several friends at once, and {SPELL:740} heals everyone around you, but it has a long cooldown.

quizAnswer: niet veranderen. WAOE is de uitleg bij de AOE-vraag (48438). Die blijft kloppen.

### PLAYCARD_105_TERMS — OK
- Wat een HoT is: OK.
- "Every one of your HoTs on a friend makes your other heals on that friend stronger": GEMETEN (tooltip 77495). Icy Veins legt het ook zo uit.
- 60% goedkoper met Abundance en 5 Rejuvenations: GEMETEN (tooltip 207383).

## Niet gemeten / open voor ronde B
- Of elk genoemd talent in de 12.1.7-boom kiesbaar is (TraitNodeEntry/TraitSubTree niet nagelopen).
- De volledige Wowhead-gidspagina (de fetch gaf een timeout). Ik las alleen de zoek-highlights.
- De hero-keuze van Wowhead per baas (alleen de eerste baas gezien).
- Geen "lights up"-zinnen op deze kaart, dus SpellActivationOverlay was niet nodig.
