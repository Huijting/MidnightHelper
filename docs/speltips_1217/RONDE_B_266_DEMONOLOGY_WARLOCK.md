# Ronde B - speelkaart 266 Demonology Warlock (patch 12.1.7)

Datum: 14 dec 2026. Onafhankelijke tweede controle van ronde A.
Ik heb alleen gelezen. Geen code en geen locales veranderd.

## Bronnen die ik zelf las

- **DB2 12.1.7.71423** (cache `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423`):
  SpellName, Spell (teksten), SpellEffect, SpellMisc, SpellDuration, SpellPower, SpellAuraOptions,
  TraitNode / TraitNodeEntry / TraitDefinition / TraitSubTree.
- **Icy Veins**, Demonology rotatie, "Last Updated 30 Nov 2026", 12.1.7 (via Exa gelezen; gewone fetch gaf 403).
- **Method**, Demonology playstyle, "Last Updated 7 Dec 2026", 12.1.7.
- **Wowhead**, Demonology rotation guide (NotWarlock), "Updated 2026/10/13", Midnight Season 2.
- Kaart zelf: `Locales/enUS.lua` sleutels `PLAYCARD_266_*`, `Modules/PlayCards.lua` regel 33-37, 358-365, 638-650.

## Uitslag per punt van ronde A

### Punt 1 - 15 van 17 regels goed, alle 11 ids bestaan
**EENS.** GEMETEN in SpellName 12.1.7.71423 (controle: 603 Doom en 686 ook gevonden):
265187 Summon Demonic Tyrant, 105174 Hand of Gul'dan, 104316 Call Dreadstalkers, 1276672 Summon Doomguard,
264178 Demonbolt, 264130 Power Siphon, 686 Shadow Bolt, 196277 Implosion, 460551 Doom, 1276163 Dominion of Argus,
267102 Demonic Core.

Extra feiten die ik zelf mat (GEMETEN, DB2 12.1.7.71423):
- Hand of Gul'dan kost altijd 3 Soul Shards (SpellPower 30, type 7, geen extra kosten). W3 klopt.
- Demonbolt "Generates 2 Soul Shards", Shadow Bolt "Generates 1 Soul Shard". W4, W5, TERMS kloppen.
- Demonic Core: max 4 stacks (CumulativeAura 4), maakt cast tijd -100% (dus instant). W4 klopt.
- 104316 Call Dreadstalkers: "Summons $s1 ferocious Dreadstalkers", $s1 = 2, duur 12 s. "two Dreadstalkers" klopt.
- 267102 Demonic Core: imp verdwijnt = $s1 = **10%** kans; Dreadstalkers verdwijnen = $s2 = **100%**.
  Dus W2 "always give you a Demonic Core" klopt, en W3 "can also leave" klopt ook.
- 246985: "While out of combat you regenerate up to 3 Soul Shards". TERMS klopt.
- Tyrant: "+10% per Wild Imp and Dreadstalker active" (1276788 = 10). W1 en W2 kloppen.
- Max 5 Soul Shards: GEMETEN bij Wowhead 13 okt ("cap of 5"). Niet zelf in DB2 gemeten.

### Punt 2 - S4: Power Siphon bij "2 or fewer" Cores
**EENS.** GEMETEN, drie bronnen:
- Icy Veins 30 nov: "Power Siphon with 2 or less Demonic Core and at least 2 Wild Imps out" (plek 5),
  Demonbolt pas plek 9 ("if you have 2+ stacks").
- Method 7 dec: Power Siphon plek 2, "unless you have 3+ core procs or 2+ core procs and dreadstalkers are about to expire".
  Instant Demonbolt met 2+ cores pas plek 6.
- Wowhead 13 okt: Power Siphon/Implosion plek 1, Demonbolt plek 7.

De kaart zegt nu het omgekeerde: eerst Demonbolt bij 2 of meer, Power Siphon alleen bij minder. Dat is fout.
AFGELEID waarom de grens 2 is: Power Siphon geeft 2 cores ($s1 = 2, GEMETEN) en het maximum is 4 (GEMETEN).
Met 2 cores kom je precies op 4; met 3 zou er 1 verloren gaan.

Wat A miste: alle drie de gidsen zetten Power Siphon ook **boven Hand of Gul'dan** (S3). Op de kaart staat het eronder.
Dat verschil is klein in de praktijk (AFGELEID, niet gemeten). Zie hieronder optie B.

### Punt 3 - HERO1 "best this season" is te sterk
**EENS.** GEMETEN:
- Icy Veins 30 nov hero-kiezer: Diabolist = "AoE best choice", Soul Harvester = "Single Target best choice".
- Wowhead 13 okt: de schakelaar staat standaard op Diabolist, maar de pagina noemt geen "beste".
- Method 7 dec: op de gelezen pagina geen hero-keuze gezien (NIET GEMETEN, lege zoektocht bewijst niets).

**ONEENS met A's woorden "the usual pick".** Dat staat in geen enkele bron die ik las (NIET GEMETEN).
Beter: alleen zeggen waar het het beste is. Ruination-tekst zelf klopt (428522: "Summoning a Pit Lord causes your next
Hand of Gul'dan to become Ruination", GEMETEN; buff 433885 duurt 20 s, GEMETEN).

### Punt 4 - HERO2 klopt
**EENS.** GEMETEN 449638 Shadow of Death: "Summon Demonic Tyrant spell ... grant ${$449858s1/10} Soul Shards",
449858 $s1 = 30, dus 3 Soul Shards. Knoop 94857 zit onderaan de Soul Harvester-boom (PosY 3649, laagste):
capstone is AFGELEID uit de positie.
"Bij 2 of minder" is AFGELEID: 2 + 3 = 5 = het maximum. Wowhead's Soul Harvester-opener (13 okt) drukt Tyrant ook
bij 2 shards (AFGELEID door de stappen na te rekenen met de gemeten kosten).
Let op: Method 7 dec zegt voor een Tyrant midden in het gevecht "4-5 shards sparen". Dat botst met HERO2.
Ik weet niet voor welke hero Method dat schrijft (NIET GEMETEN). Geen wijziging, wel een vraag voor later.

### Punt 5 - TERMS en W3 kloppen
**EENS.** Zie punt 1 (GEMETEN: 3 shards vaste prijs, 2 en 1 shard erbij, terugvullen tot 3, max 5 bij Wowhead).

### Punt 6 - quizAnswer is goed, Implosion/Power Siphon is één keuze
**EENS.** GEMETEN in tree 720 (de live Warlock-boom): keuzeknoop 101893 (Type 2) met 125836 Implosion en
136731 Power Siphon. Quiz: [1]=265187, [2]=104316, [4]=264178, AOE=196277 passen bij de teksten.
Met mijn nieuwe S4 staat Demonbolt al als laatste {SPELL}; [4]=264178 mag blijven (doet geen kwaad).

### Punt 7 - open vragen
- **Soulbound Tyrant 334585**: alleen in boom 877 (knoop 93540), **niet** in de live boom 720.
  AFGELEID: niet te kiezen. Staat ook niet op de kaart. Niets doen.
- **Tyrant duur**: DB2 265187 = 15 s (GEMETEN). Icy Veins 30 nov zegt "lasts 20 seconds" (GEMETEN).
  Waarom het verschil (talent?) weet ik niet (NIET GEMETEN). De kaart noemt geen duur. Niets doen.
- **Dominion of Argus**: DB2 portaal 15 s, demon 10 s (GEMETEN). Method 25/14 s gemeld door A, niet zelf gezien.
  De kaart noemt geen duur. Niets doen.
- W1 "counted the whole time he fights": GEMETEN bij Icy Veins 30 nov ("no snapshot ... calculated dynamically")
  en Wowhead 13 okt ("dynamically updated per demon summoned").

## Wat A verder miste

1. **Power Siphon boven Hand of Gul'dan** (zie punt 2). Klein. Optie B hieronder.
2. **S3 "3 or more"**: Method 7 dec zegt "3+", Icy Veins 30 nov zegt "4-5 Soul Shards". Kaart volgt Method. Goed genoeg.
3. **Implosion cooldown** (WAOE "then has a cooldown"): GEMETEN bij Wowhead 13 okt: "a 15s cooldown". $s1 = 6 (GEMETEN).
4. **W5 "no cooldown"** voor Shadow Bolt: NIET GEMETEN (SpellCooldowns zit niet in de cache). Alle gidsen gebruiken hem
   als vuller, dus waarschijnlijk goed (AFGELEID).
5. **Dreadstalkers vóór Tyrant**: Wowhead 13 okt zegt "make sure you have your Call Dreadstalkers out ... before going into
   your cooldown cycle". Icy Veins 30 nov zet Tyrant (3) juist boven Dreadstalkers (7). Bronnen zijn het oneens.
   W2 zegt al dat Dreadstalkers de Tyrant sterker maken. Niets doen.
6. **Bronregel** in `PlayCards.lua` regel 360 zegt nog "Icy Veins 12 Oct · Method 13 Oct · Wowhead 13 Oct 2026".
   Voorstel voor de bouwchat: "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026" (Wowhead is echt nog 13 okt).

## Mijn eind-voorstel (enUS)

**S4 (moet):**
`2 or more Wild Imps out and 2 or fewer Demonic Cores? {SPELL:264130} first, if you took it. 2 or more Demonic Cores? {SPELL:264178}: it is instant then.`

**HERO1 (moet):**
`Diabolist (best on groups): after a Pit Lord shows up, {SPELL:105174} becomes Ruination. Press it before it fades.`

**HERO2 (kan, voor de balans met HERO1; één bron: Icy Veins 30 nov):**
`Soul Harvester (best on one enemy): press {SPELL:265187} at 2 Soul Shards or less: it gives you 3 back.`

**Optie B (strenger, zet Power Siphon boven Hand of Gul'dan zoals alle drie de gidsen):**
- S3: `{SPELL:264130} first, if you took it: when 2 or more Wild Imps are out and you have 2 or fewer Demonic Cores. Then 3 or more Soul Shards: {SPELL:105174}.`
- S4: `2 or more Demonic Cores? {SPELL:264178}: it is instant then.`
- Quiz blijft werken: S3 eindigt op 105174, S4 op 264178; elk spell maar één keer per stap.
Mijn advies: eerst de kleine S4-fix. Optie B alleen als Rob de volgorde precies wil hebben.

Alle andere regels (IDEA, S1, S2, S3, S5, AOE, MISTAKE, W1-W5, WAOE, TERMS): laten staan.
