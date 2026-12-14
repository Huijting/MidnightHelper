# Ronde A — speelkaart 265 Affliction Warlock (12.1.7)

Nagekeken op 14 dec 2026 door een helper (ronde A). Ik heb alleen gelezen. Ik heb geen code en geen locales veranderd.

Ik heb de oude WHY-verslagen onder `docs/` bewust NIET gelezen. Alleen het Elemental-verslag heb ik gelezen, voor de vorm.
Ronde B kan de oude verslagen naast dit verslag leggen.

Woorden in dit verslag:
- **GEMETEN** = ik heb het zelf gezien in een bron met naam en datum (gids, tooltip, DB2-tabel of code).
- **AFGELEID** = ik heb het beredeneerd uit wat ik zag.
- **NIET GEMETEN** = dit kon ik niet meten.

Korte woorden: UA = Unstable Affliction, SoC = Seed of Corruption, DG = Summon Darkglare, DH = Dark Harvest,
SB = Shadow Bolt, DS = Drain Soul, MG = Malefic Grasp, SH = Soul Harvester (hero), HC = Hellcaller (hero),
IV = Icy Veins.

## Uitslag

- **17 sleutels nagekeken: 15 OK, 0 FOUT, 2 TWIJFEL.** Plus 1 quizprobleem in S2 (de tekst zelf klopt).
- **TWIJFEL:**
  - **AOE:** "{SPELL:980} on as many enemies as you can (up to about 10)". De gidsen zeggen niet hetzelfde.
    IV (30 nov): "Maintain Agony on up to 10 targets" (een tweede regel zegt 14). Method (10 dec): "keep Agony on 4-6
    targets". Wowhead (13 okt): "Cast Agony on a handful of targets". Allemaal GEMETEN. De SoC-drempels op de kaart
    (vanaf 6 vijanden, vanaf 3 met Sow the Seeds) staan alleen bij IV. Method en Wowhead geven geen aantal.
  - **HERO1:** "Soul Harvester (best in dungeons)". Dat is waar, maar te smal. IV (30 nov) zet SH op "best choice"
    bij Single Target én AoE. Method talents (13 okt): "it's almost never worth playing Hellcaller", SH doet "more
    damage everywhere". GEMETEN. Een speler leest nu: "in de raid is Hellcaller beter". Dat zegt geen enkele gids.
- **OK:** IDEA, S1, S2 (tekst), S3, S4, S5, MISTAKE, HERO2, W1, W2, W3, W4, W5, WAOE en TERMS.
- **Voorstellen (enUS), alleen als ronde B de twijfel bevestigt:**
  - AOE: `Keep {SPELL:980} on a handful of enemies (4 to 6 is plenty). 3 or more close together: {SPELL:27243} to put {SPELL:172} on all of them; spend Soul Shards on it from 6 enemies (from 3 with the Sow the Seeds talent), otherwise keep using {SPELL:1259790}.`
    (Dit volgt Method 10 dec. Weegt ronde B IV zwaarder, dan kan "up to about 10" blijven.)
  - HERO1: `Soul Harvester (the best pick almost everywhere): spend your Soul Shards first, then {SPELL:1257052}: it gives you 3 back.`
  - S2 (alleen voor de quiz, zie hieronder): `Keep {SPELL:980} (it makes your Soul Shards) and {SPELL:172} on the target all the time.`
- **quizAnswer:**
  - `[1] = 205180`: staat 1 keer in S1. In orde.
  - `[5] = 686`: staat 1 keer in S5. In orde.
  - `AOE = 27243`: staat 1 keer in AOE. In orde.
  - S3 heeft geen override. De quiz vraagt de laatste {SPELL}: 1257052 (Dark Harvest). Staat 1 keer. In orde
    (AFGELEID uit de code). DH is een spec-talent (Wowhead, Method: GEMETEN). Wie het niet nam, krijgt S3 op max level
    niet als vraag (AFGELEID uit `ns.GetPlayCardQuiz`, skipUnknown). Bijna elke build neemt het (Method: SH "revolves
    around selecting the spec talent Dark Harvest"). Geen actie.
  - S4 heeft geen override. De quiz vraagt 1259790 (UA). Staat 1 keer. In orde (AFGELEID uit de code).
  - **S2 heeft geen override. De quiz vraagt dan 980 (Agony), want dat is de laatste {SPELL} in S2. Maar 980 staat
    twee keer in S2.** Dat is precies het probleem uit de opdracht.
    **Voorstel A (mijn keus):** de S2-tekst hierboven (980 nog maar 1 keer) **plus `[2] = 980`**. Na de nieuwe tekst is
    172 de laatste {SPELL}; zonder override zou de quiz dan Corruption vragen.
    **Voorstel B (zonder tekstwijziging):** alleen `[2] = 172`. Corruption staat 1 keer in S2.
    Waarom A: Agony is de kern ("by far your most important spell", IV 30 nov, GEMETEN). En bij Hellcaller wordt
    Corruption {SPELL:445468} Wither (Method, GEMETEN). Of `ns.PlayCardKnowsSpell(172)` dan nog waar is: NIET GEMETEN.
    Met B kan S2 voor een Hellcaller dus wegvallen (AFGELEID).
  - Na voorstel A vraagt de quiz 6 verschillende spells: Darkglare, Agony, Dark Harvest, UA, Shadow Bolt, Seed of
    Corruption (AFGELEID).
- **Bronregel van de kaart:** nu "Wowhead 7 Sep · Icy Veins 31 Aug · Method 12 Aug 2026". Die is verouderd.
  Voorstel: `source = "Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026"`.
  Na ronde B: `why = { checked = "2026-12-14", interface = 120107 }` (dus `stampOnly` eruit).
- **Notities voor ronde B (geen fout op de kaart):**
  - `[5] = 686`: DS "Replaces Shadow Bolt" (tooltip 198590, GEMETEN). Method talents: DS is beter op 1 doel, SB op
    meer doelen. Of `ns.PlayCardKnowsSpell(686)` waar is voor een speler met DS: NIET GEMETEN. Zo niet, dan valt S5
    voor die speler weg. Het commentaar op de kaart (23 okt) zegt dat dit een bewuste keus was.
  - IV heeft in de AoE-lijst dubbele regels (Agony 10 of 14 doelen; SoC bij 3 of bij 6 doelen). Dat zijn varianten
    van de talentkiezer op de pagina. Dat "3" bij Sow the Seeds hoort, is AFGELEID: de kiezer noemt Sow the Seeds, en
    de tooltip van 196226 zegt: 2 extra zaadjes op 50%. Method talents: "each seed cast send out 3 seeds".
  - IV zegt: SoC "if already at 5 Soul Shards". Method en Wowhead: zoveel mogelijk SoC. De kaart zegt "spend Soul
    Shards on it". Voor een beginner goed genoeg (AFGELEID).
  - W5 en het knopje: de tooltip van 1261149 noemt alleen "your Shadow Bolt becomes Malefic Grasp". Method talents
    (13 okt): "Malefic Grasp turns your Shadow Bolt or Drain Soul into a powerful channel spell". Dus "the same
    button" klopt (GEMETEN, Method). Method talents is van patch 12.1.5; voor 12.1.7 is dat niet opnieuw gezegd.
  - Malefic Rapture (316107) heeft nog een naamrij in DB2 SpellName 71423. Hij staat niet op de kaart. Of hij nog in
    het spel zit: NIET GEMETEN. De gidsen noemen hem niet meer; UA (1259790) is de spender.
  - Er zijn veel UA-id's in DB2. 1259790 is de nieuwe spender (tooltip: 1 Soul Shard). De oude id's 30108 en 316099
    staan NIET op de kaart. Goed zo.
- **Wat niet op de kaart staat (geen fout):**
  - Soul Shards sparen vóór Darkglare (Method, IV, Wowhead). W1 zegt alleen "call it first, then as many UA".
  - Agony vóór Darkglare nog even verversen, zodat je tijdens DG geen GCD kwijt bent (IV).
  - Darkglare raakt maar 1 doel, tenzij je Nether Plating hebt (IV, Method).
  - DH vlak vóór of in het Darkglare-venster (Wowhead, IV).
  - Het pandemic-venster (IV: Agony 5,4 sec en Corruption 4,2 sec; met Creeping Death 4,5 en 3,5 sec).
  - Dat is goed voor een beginnerskaart.

## Bronnen

| Bron | Datum | Wat ik eruit haalde |
|---|---|---|
| Method, Playstyle — https://www.method.gg/guides/affliction-warlock/playstyle-and-rotation | "Last Updated: 10th Dec, 2026", patch 12.1.7 | Opener: Haunt vooraf, Agony, Corruption, DG met trinkets, Malevolence (HC), alle shards in UA, DH, alle shards in UA, MG. Tijdens DG: DoTs verversen, shards in UA, zoveel mogelijk MG. Easy mode: Haunt op cooldown, Corruption/Wither en Agony erop, shards naar 0 en dan DH, shards sparen voor burst, DS of SB. SH: shards naar 0 of 1, dan DH (+3 shards, "grants 3 shards during the channel"). HC: "Wither replaces Corruption"; "Save a few shards going into the window and spend them after pressing it". AoE: Agony op zoveel mogelijk, Haunt, DG, SoC, Malevolence, alle shards in SoC, DH, "keep Agony on 4-6 targets". Geen SoC-aantal, geen Sow the Seeds. |
| Method, Talents — https://www.method.gg/guides/affliction-warlock/talents | "Last Updated: 13th Oct, 2026", patch 12.1.5 | Builds: 1 doel SH, M+ SH (Recommended, met Sow the Seeds), HC alleen als "spread" build. MG: "turns your Shadow Bolt or Drain Soul into a powerful channel spell for the duration of your Summon Darkglare". DS beter op 1 doel, SB op meer. Sow the Seeds: "each seed cast send out 3 seeds". Hero: "it's almost never worth playing Hellcaller", SH doet "more damage everywhere". DH is een spec-talent; SH geeft 3 shards tijdens de channel. |
| Icy Veins, Affliction rotation — https://www.icy-veins.com/wow/affliction-warlock-pve-dps-rotation-cooldowns-abilities | "Last Updated: Nov 30, 2026"; changelog "30 Nov. 2026: Reviewed for Patch 12.1.7" | Hero: SH "best choice" bij Single Target en AoE. 1 doel: Agony en Corruption (of Wither) altijd, UA bij max shards, Haunt "whenever available", Malevolence op cooldown, "2 or less Soul Shards before casting Dark Harvest", DH "whenever available", gratis UA van Shard Instability, UA tegen overcap, DS of SB als vuller. AoE: Agony "on up to 10 targets" (tweede regel: 14), SoC voor Corruption/Wither bij "3+ targets stacked", SoC bij 5 shards en 3 doelen, of bij "at least 6 targets". Agony: "by far your most important spell", "sole source of Soul Shard generation in the regular rotation", "ramp-up period". Pandemic, DG-advies, Nether Plating voor 5 doelen. |
| Wowhead, Affliction rotation (Kalamazi) — https://www.wowhead.com/guide/classes/warlock/affliction/rotation-cooldowns-pve-dps | "Updated: 2026/10/13" (Midnight Season 2) | Soul Shards "limited to a max of 5". Shard Instability en Nightfall "proc often". SH 1 doel: Haunt, Agony, Corruption, DG, UA, DH, UA, MG. HC 1 doel: Haunt, Agony, Wither, DH, DG, Malevolence, zoveel mogelijk UA, MG. AoE: zoveel mogelijk SoC, "Agony on a handful of targets", DH op cooldown. DG: +20% op je DoTs, "cast Darkglare BEFORE you begin to chain cast Unstable Affliction". DH: "spec tree talent"; als SH "grants you 3 Soul Shards"; "only generates Soul Shards as Soul Harvester, not Hellcaller"; DH "essentially on CD, as long as you are not going to overcap". |
| Wowhead spellpagina Soul Shards 246985 — https://www.wowhead.com/spell=246985/soul-shards (via Exa-zoekresultaat) | opgehaald 14 dec 2026; geen datum op de pagina | "Affliction: Soul Shards are generated by your Agony's damage over time". "While out of combat you regenerate up to 3 Soul Shards." |
| Tooltips nether.wowhead.com (`/tooltip/spell/<id>`) | opgehaald 14 dec 2026 | Kosten, cooldowns en wat elk talent doet (zie Spell-ids). |
| DB2 build 12.1.7.71423 (wago-cache: SpellName, SpellActivationOverlay) | build 12.1.7.71423 | Clientnamen; welke buff oplicht. |
| `Locales/enUS.lua` regels 2363-2380, `Modules/PlayCards.lua` regels 350-357 en `ns.GetPlayCardQuiz` (rond regel 603) | huidige werkmap | De kaartteksten, de kaartinstellingen en hoe de quiz zijn antwoord kiest. |

## Spell-ids

Alle namen hieronder zijn GEMETEN in DB2 SpellName 12.1.7.71423. "Tooltip" = nether.wowhead.com, 14 dec 2026.
Alle id's op de kaart bestaan nog in 12.1.7 en hebben de goede naam.

| id | Clientnaam | Op de kaart in | Wat ik verder mat |
|---|---|---|---|
| 1259790 | Unstable Affliction | IDEA, S1, S4, AOE, W1, W4, W5, TERMS | Tooltip: 1 Soul Shard, 1,5 sec cast, geen cd, DoT van 8 sec. "Multiple uses of this ability may overlap". 1 shard terug als het doel sterft. |
| 205180 | Summon Darkglare | S1, W1, W5 | Tooltip: 2 min cd, instant, 20 sec. Agony, Corruption en UA +20% zolang hij er is. |
| 980 | Agony | S2, AOE, MISTAKE, W1, W2, WAOE, TERMS | Tooltip: instant, 18 sec. "Damage starts low and increases over the duration. Refreshing Agony maintains its current damage level. Agony damage sometimes generates 1 Soul Shard." |
| 172 | Corruption | S2, AOE, HERO2, W1, W2, WAOE | Tooltip: instant, directe klap plus DoT van 14 sec. |
| 48181 | Haunt | S3, W3 | Tooltip: 1,5 sec cast, 15 sec cd. Doel krijgt 16% meer schade van jou, 18 sec; cd terug als het doel sterft. |
| 1257052 | Dark Harvest | S3, HERO1, W3 | Tooltip: 1 min cd, channel van 3 sec. Raakt elk doel met jouw schade-DoTs; geneest 50%. Geen shard-tekst in de basis-tooltip. |
| 449638 | Shadow of Death | (niet op de kaart) | Tooltip (Affliction-deel): DH geeft "1 Soul Shard ... every 1 sec while channeled". 3 sec channel = 3 shards (AFGELEID; Method en Wowhead zeggen 3: GEMETEN). |
| 686 | Shadow Bolt | S5, W5 | (Vuller; DS vervangt hem.) |
| 198590 | Drain Soul | S5, W5 | Tooltip: "Replaces Shadow Bolt", channel van 5 sec, +100% onder 20% leven, 1 shard als het doel sterft. |
| 27243 | Seed of Corruption | AOE, WAOE, TERMS | Tooltip: 1 Soul Shard, 2 sec cast, zaad van 12 sec. Ontploft in 10 yd, minder boven 8 doelen, zet Corruption op iedereen die geraakt wordt. |
| 196226 | Sow the Seeds | (naam in AOE, geen {SPELL}) | Tooltip: "embeds demon seeds into 2 additional nearby enemies at 50% effectiveness". |
| 445468 | Wither | HERO2 | Naam GEMETEN. Tooltip niet opgehaald. Method: "Wither replaces Corruption". |
| 442726 | Malevolence | HERO2 | Tooltip: 1 min cd, 20 sec, +6 Wither-stacks, +8% haste. Shards uitgeven op schade-spells geeft +1 Wither-stack. |
| 108558 | Nightfall | W2 | Tooltip: Corruption-schade kan je volgende SB of MG +25% geven; SB wordt instant, MG channelt 50% sneller. |
| 264571 / 1260279 | Nightfall (buff) | (niet op de kaart) | DB2 SpellActivationOverlay rij 3693 en 4927: knop-oplichten en een schermplaatje (449492). Dus "lights up" in W2 is GEMETEN. |
| 1260264 | Shard Instability | W5 | Tooltip: schade van DS (10%) of SB (20%) kan je volgende UA of SoC gratis en instant maken. |
| 1260269 | Shard Instability (buff) | (niet op de kaart) | DB2 SpellActivationOverlay rij 4926: knop-oplichten, geen schermplaatje. Dus "lights up" in W5 is GEMETEN. |
| 1261149 | Malefic Grasp | W5 | Tooltip: "While Darkglare is active, your Shadow Bolt becomes Malefic Grasp". Channel van 4 sec; elke tik laat je andere Affliction-DoTs direct 30% van hun tik doen. |
| 1261153 / 1279659 | Malefic Grasp | (niet op de kaart) | 1261153: tooltip van de channel zelf (zelfde 30%). 1279659: SpellActivationOverlay rij 5019 (knop-oplichten). |
| 316107 | Malefic Rapture | (niet op de kaart) | Naamrij bestaat nog. Of hij nog in het spel zit: NIET GEMETEN. |

## Per sleutel

### IDEA — OK
"Put spells on the enemy that keep hurting it, and spend Soul Shards on {SPELL:1259790}."
- Klopt het? Ja. DoTs erop houden en shards uitgeven is de kern bij alle drie de gidsen. UA kost 1 shard (tooltip).
  Wowhead: "generator ➜ spender rotation". GEMETEN.

### S1 — OK
"Your big moment: {SPELL:205180}, then spend all your Soul Shards on {SPELL:1259790}."
- Klopt het? Ja. IV-opener: DG, dan "Spend all shards on Unstable Affliction". Method: DG, dan alle shards in UA.
  Wowhead SH: DG, dan UA, DH, UA. Wowhead: "cast Darkglare BEFORE you begin to chain cast Unstable Affliction". GEMETEN.
- quizAnswer `[1] = 205180`: staat 1 keer. In orde.

### S2 — OK (quiz: voorstel)
"Keep {SPELL:980} and {SPELL:172} on the target all the time. {SPELL:980} makes your Soul Shards."
- Klopt het? Ja. IV: "Maintain your Agony, and Corruption effects at all times". Agony "sometimes generates 1 Soul
  Shard" (tooltip 980); IV: "sole source of Soul Shard generation in the regular rotation". GEMETEN.
- Quiz: geen override, dus de quiz vraagt 980, en 980 staat twee keer in S2. Voorstel A: tekst
  `Keep {SPELL:980} (it makes your Soul Shards) and {SPELL:172} on the target all the time.` plus `[2] = 980`.
  Voorstel B: alleen `[2] = 172`. Zie de Uitslag.

### S3 — OK
"{SPELL:48181} and {SPELL:1257052} whenever they are ready."
- Haunt: IV "Cast Haunt whenever available"; Method: Haunt op cooldown. GEMETEN.
- DH: IV "Cast Dark Harvest whenever available"; Wowhead "essentially on CD, as long as you are not going to overcap".
  GEMETEN. De shard-voorwaarde (eerst uitgeven) staat in HERO1. Dat is genoeg voor een beginner (AFGELEID).
- Quiz: geen override; vraagt 1257052, staat 1 keer. In orde (AFGELEID uit de code). DH is een talent, zie Uitslag.

### S4 — OK
"Close to 5 Soul Shards? {SPELL:1259790}, so none go to waste."
- Klopt het? Ja. IV: "Cast Unstable Affliction if you are at maximum Soul Shards" en "to avoid capping shards".
  Wowhead: max 5, "Overcapping on them is a DPS loss". GEMETEN.
- Quiz: geen override; vraagt 1259790, staat 1 keer. In orde (AFGELEID uit de code).

### S5 — OK
"Nothing else? {SPELL:686} (or {SPELL:198590}, if you took it instead)."
- Klopt het? Ja. IV: DS of SB als vuller. Tooltip 198590: "Replaces Shadow Bolt". Method talents: keuze tussen DS en
  Improved Shadow Bolt. GEMETEN.
- quizAnswer `[5] = 686`: staat 1 keer. In orde. Zie de notitie over DS-spelers.

### AOE — TWIJFEL
"{SPELL:980} on as many enemies as you can (up to about 10). 3 or more close together: {SPELL:27243} to put {SPELL:172} on all of them; spend Soul Shards on it from 6 enemies (from 3 with the Sow the Seeds talent), otherwise keep using {SPELL:1259790}."
- "up to about 10": IV "Maintain Agony on up to 10 targets" (tweede regel: 14). Method 10 dec: "keep Agony on 4-6
  targets". Wowhead: "a handful of targets". GEMETEN. De gidsen zijn het niet eens; Method is de nieuwste.
- "3 or more close together: SoC to put Corruption on all": IV "If there are 3+ targets stacked together, use Seed of
  Corruption to apply and maintain Corruption". Tooltip 27243: zet Corruption op iedereen die geraakt wordt. GEMETEN.
- "from 6 enemies (from 3 with Sow the Seeds)": IV "at least 6 targets" en "3 targets" (twee varianten). Dat 3 bij
  Sow the Seeds hoort: AFGELEID (talentkiezer + tooltip 196226). Method en Wowhead geven geen aantal.
- Voorstel: `Keep {SPELL:980} on a handful of enemies (4 to 6 is plenty). 3 or more close together: {SPELL:27243} to put {SPELL:172} on all of them; spend Soul Shards on it from 6 enemies (from 3 with the Sow the Seeds talent), otherwise keep using {SPELL:1259790}.`
- quizAnswer `AOE = 27243`: staat 1 keer (ook na het voorstel). In orde.

### MISTAKE — OK
"Letting {SPELL:980} run out. It makes your Soul Shards and needs time to grow strong again."
- Klopt het? Ja. Tooltip 980: "Damage starts low and increases over the duration. Refreshing Agony maintains its
  current damage level." IV: "ramp-up period", laten vallen is "the most punishing failure". GEMETEN.

### HERO1 — TWIJFEL
"Soul Harvester (best in dungeons): spend your Soul Shards first, then {SPELL:1257052}: it gives you 3 back."
- "gives you 3 back": Method "grants 3 shards during the channel"; Wowhead "grants you 3 Soul Shards every time you
  cast Dark Harvest"; tooltip 449638: 1 shard per sec, 3 sec channel. GEMETEN.
- "spend first": Method: naar 0 of 1; IV: "2 or less Soul Shards before casting Dark Harvest". GEMETEN.
- "(best in dungeons)": te smal. IV: SH "best choice" voor Single Target en AoE. Method talents: Hellcaller "almost
  never worth playing", SH "more damage everywhere". GEMETEN.
- Voorstel: `Soul Harvester (the best pick almost everywhere): spend your Soul Shards first, then {SPELL:1257052}: it gives you 3 back.`

### HERO2 — OK
"Hellcaller: {SPELL:172} becomes {SPELL:445468}. Save a few Soul Shards, press {SPELL:442726}, then spend them."
- Wither in plaats van Corruption: Method "Wither replaces Corruption". GEMETEN.
- Sparen, Malevolence, dan uitgeven: Method "Save a few shards going into the window and spend them after pressing it";
  Method talents "save up your shards and dump them after casting Malevolence". Tooltip 442726: shards uitgeven geeft
  +1 Wither-stack. GEMETEN.

### W1 — OK
"While {SPELL:205180} is out, your {SPELL:980}, {SPELL:172} and {SPELL:1259790} hit harder. So call it first, then put on as many {SPELL:1259790} as you can while it lasts."
- Harder: tooltip 205180, +20% op Agony, Corruption en UA. Wowhead: "increases the damage of your active DOT effects
  by 20%". GEMETEN.
- Eerst DG, dan zoveel mogelijk UA: Wowhead "cast Darkglare BEFORE you begin to chain cast Unstable Affliction";
  Method "spend shards on UA" tijdens DG. GEMETEN.

### W2 — OK
"{SPELL:980} sometimes gives you a Soul Shard while it hurts: that is where your Soul Shards come from. {SPELL:172} keeps hurting too, and sometimes lights up {SPELL:108558}: your next filler spell is then quicker and hits harder."
- Agony geeft soms een shard: tooltip 980. Wowhead spellpagina 246985: "Affliction: Soul Shards are generated by your
  Agony's damage over time". GEMETEN.
- Nightfall: tooltip 108558, Corruption-schade, volgende SB of MG +25% en sneller. Licht op: SpellActivationOverlay
  rij 3693 en 4927. GEMETEN. Dat Nightfall ook op DS werkt: IV-opener noemt "Cast Nightfall Drain Soul" (GEMETEN).

### W3 — OK
"{SPELL:48181} makes the enemy take more damage from you for a while. {SPELL:1257052} hurts every enemy that has your spells on it, and as Soul Harvester it also hands you Soul Shards."
- Haunt: tooltip 48181, 16% meer schade van jou, 18 sec. GEMETEN.
- DH: tooltip 1257052 "each target" met jouw DoTs. GEMETEN.
- Shards alleen als SH: Wowhead "only generates Soul Shards as Soul Harvester, not Hellcaller". GEMETEN.

### W4 — OK
"You can hold at most 5 Soul Shards: any you make after that are lost. Each {SPELL:1259790} costs 1 and is its own spell on the enemy, so several can hurt it at the same time."
- Max 5 en verlies: Wowhead "limited to a max of 5. Overcapping on them is a DPS loss". GEMETEN.
- Kost 1 en stapelt: tooltip 1259790, 1 Soul Shard, "Multiple uses of this ability may overlap". GEMETEN.

### W5 — OK
"{SPELL:686} or {SPELL:198590} fills the gaps and can light up {SPELL:1260264}: your next {SPELL:1259790} is then free and instant. If you took the Malefic Grasp talent, the same button becomes {SPELL:1261149} while {SPELL:205180} is out: it makes all your other spells on the enemy deal an extra bit of damage right away."
- Shard Instability: tooltip 1260264, DS (10%) of SB (20%), volgende UA of SoC gratis en instant. Licht op:
  SpellActivationOverlay rij 4926 (knop). GEMETEN.
- "the same button": tooltip 1261149 noemt alleen SB. Method talents (13 okt, 12.1.5): "turns your Shadow Bolt or
  Drain Soul into" MG. GEMETEN.
- "extra bit of damage right away": tooltip 1261149, andere DoTs doen direct 30% van hun tik. GEMETEN.
- Kleine opmerking: SoC kan ook gratis worden (tooltip). De kaart noemt alleen UA. Geen fout.

### WAOE — OK
"Every {SPELL:980} can give Soul Shards, so more enemies with it means more Soul Shards. {SPELL:27243} bursts on the group and puts {SPELL:172} on every enemy near it."
- Agony geeft shards: tooltip 980. Meer Agony = meer shards: AFGELEID (elke Agony tikt los). IV zet Agony op veel
  doelen om die reden. GEMETEN dat IV Agony op tot 10 doelen wil.
- SoC: tooltip 27243, ontploft in 10 yd, zet Corruption op iedereen die geraakt wordt. GEMETEN.

### TERMS — OK
"Soul Shards are your Warlock power: you can hold at most 5. As Affliction, {SPELL:980} makes them while it hurts; {SPELL:1259790} and {SPELL:27243} each spend 1. Out of combat they slowly fill back up to 3."
- Max 5: Wowhead (13 okt). GEMETEN.
- Agony maakt ze: tooltip 980 en Wowhead spellpagina 246985. GEMETEN.
- UA en SoC kosten 1: tooltips 1259790 en 27243. GEMETEN.
- Terug naar 3 buiten gevecht: Wowhead spellpagina 246985 "While out of combat you regenerate up to 3 Soul Shards".
  GEMETEN (pagina zonder datum, opgehaald 14 dec 2026). "slowly": NIET GEMETEN in een officiële bron (alleen een
  spelerscommentaar op die pagina). Geen actie.
