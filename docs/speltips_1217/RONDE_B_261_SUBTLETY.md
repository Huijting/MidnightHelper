# Ronde B: speelkaart 261 Subtlety Rogue (patch 12.1.7)

Onafhankelijke tweede controle, 14 dec 2026. Alleen gelezen en gemeten, niets veranderd.

Bronnen:
- DB2 build 12.1.7.71423: CSV's in `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\12.1.7.71423\`.
- Wowhead Subtlety rotation (fuu1), bijgewerkt 16 okt 2026.
- Icy Veins Subtlety (Eleem), bijgewerkt 30 nov 2026 ("Reviewed for Patch 12.1.7").
- Method Subtlety (Stealthi), bijgewerkt 2 dec 2026 (patch 12.1.7).

## Overzicht

| Sleutel | Ronde A | Ronde B | Kern | Soort |
|---|---|---|---|---|
| AOE | TWIJFEL | **Eens**, kleine toevoeging | Alle 3 de gidsen houden Darkest Night en Coup de Grace op Eviscerate, ook in AoE | GEMETEN (gidsen) |
| HERO1 | TWIJFEL | **Eens** | DB2 zegt 5+, de gidsen 6+. Darkest Night gaat vóór Secret Technique alleen op 1 doel | GEMETEN |
| HERO2 | TWIJFEL | **Eens** | Geen glow-rij. De knop wordt Coup de Grace (aura 332). 4 treffers. Trickster "in all situations" klopt (Wowhead) | GEMETEN (data), betekenis 332 AFGELEID |
| W1 | TWIJFEL | **Eens** | "Biggest finisher, save it" klopt niet. Secret Technique zo snel mogelijk; Dance wacht erop | GEMETEN (gidsen) |
| source | FOUT | **Eens** | "Icy Veins 30 Nov · Method 2 Dec · Wowhead 16 Oct 2026" | GEMETEN |
| knoppen 12.1.5/12.1.7 | geen wijziging | **Eens** | Method: "zero changes" in 12.1.7; 12.1.5 alleen bugfixes en voidcore | GEMETEN |
| IDEA | - | OK | - | AFGELEID |
| S1 | - | OK | Shadow Blades tijdens Dance (Icy, Method) | GEMETEN |
| S2 | - | OK | Shadowstrike = 2 punten (DB2). Uitzondering Deathstalker staat in HERO1 | GEMETEN |
| S3 | - | OK | Goremaw's Bite vlak vóór je andere cooldowns; Vanish met weinig punten | GEMETEN |
| S4 | - | OK | Backstab, Eviscerate op 6+ | GEMETEN |
| MISTAKE | - | OK | Dance alleen als Secret Technique klaar is; uitzonderingen kloppen | GEMETEN |
| W2 | - | OK | 2 punten GEMETEN; "count extra points" (Supercharger) AFGELEID | deels |
| W3 | - | OK | Goremaw 20% herhaald; Premeditation vult je punten | GEMETEN |
| W4 | - | OK | Backstab van achter sterker; Shadow Techniques bewaart punten | GEMETEN |
| WAOE | - | OK | Shuriken Storm: 1 punt per geraakt doel (s2 = 1) | GEMETEN |
| TERMS | - | OK | "5, of 7 met talents" | AFGELEID |
| quiz | - | OK | Elk antwoord staat 1x, ook in de nieuwe AOE-tekst | AFGELEID (code gelezen) |

## Punt 1: AOE

Huidige tekst: "{SPELL:197835} instead of {SPELL:53} and {SPELL:185438}, {SPELL:319175} instead of {SPELL:196819}. {SPELL:280719} stays first."

Wat de gidsen zeggen (GEMETEN):
- Wowhead 16 okt, AoE vanaf 2 doelen: Deathstalker "Secret Technique → Eviscerate with Darkest Night → Black Powder". Trickster "Secret Technique → Eviscerate with Coup de Grace → Black Powder".
- Icy Veins 30 nov, AoE-lijst: Secret Technique, dan Eviscerate met Darkest Night op 6+, dan Coup de Grace op 6+, dan Black Powder op 6+, dan Shuriken Storm.
- Method 2 dec: "always consume Coup de Grace (as Trickster) with an Eviscerate whenever its ready." En: "For both Single target and AoE consume Coup de Grace and Darkest Night whenever it's available."

Oordeel: **eens met A.** Zonder toevoeging drukt een beginner Black Powder terwijl Darkest Night of Coup de Grace klaar staat. Eén korte bijzin is genoeg. De details staan al in HERO1 en HERO2.

Quiz: het antwoord is 197835 (Shuriken Storm). Dat staat ook in de nieuwe tekst 1x. 196819 staat 2x, maar dat mag (het is niet het antwoord). De naam "Shuriken Storm" staat nergens als los woord. AFGELEID uit de code (PlayCards.lua r.679-735).

## Punt 2: HERO1 (Deathstalker)

DB2 (GEMETEN):
- 457058 Darkest Night (talent): "your next Eviscerate cast with 5 or more combo points to critically strike ...".
- 457280 (buff): "Your next Eviscerate cast with 5 or more combo points is guaranteed to critically strike ...". Het spel eist dus 5+.
- SpellActivationOverlay rij 4618: SpellID 457280, IconHighlightSpellClassMask 131072,8,0,0, OverlayFileDataID 0. Dat is een knop-oplichting, geen plaatje op het scherm. Dat het om de Eviscerate-knop gaat, is AFGELEID uit het masker en de tekst.

Gidsen (GEMETEN):
- Alle drie finishen op 6 of meer punten met de Stratagem-talents (Method letterlijk: "you will finish at 6 or more combo points").
- Eén doel: Darkest Night vóór Secret Technique. Wowhead: "Darkest Night has a higher priority than Secret Technique". Icy Veins ST-lijst: stap 5 Eviscerate met Darkest Night, stap 6 Secret Technique.
- Meer doelen: Secret Technique eerst (Wowhead en Icy Veins AoE-lijst, zie punt 1).

Oordeel: **eens met A.** "Comes first" klopt alleen op één doel. Gebruik "6 or more Combo Points", net als S2 en S4. "Lights up" mag blijven (rij 4618).

## Punt 3: HERO2 (Trickster)

DB2 (GEMETEN, build 12.1.7.71423):
- 441423 Coup de Grace: "After $441786s1 strikes with Unseen Blade, your next Eviscerate will be performed as a Coup de Grace, functioning as if it had consumed $s3 additional combo points, and granting you $s2 stacks of Flawless Form."
- 441786 Escalating Blade s1 = 4 (SpellEffect rij 1136489). SpellAuraOptions CumulativeAura = 4. Dus **4 treffers** met Unseen Blade.
- 441423 s3 = 5 (rij 1166350): telt alsof hij 5 punten extra uitgeeft.
- 462128 (Subtlety, aura "Able to perform a Coup de Grace."): SpellEffect rij 1171360, EffectAura 332, base points 441776, MiscValue 196819. Dus Eviscerate (196819) wordt op je balk Coup de Grace (441776). De data is GEMETEN; dat 332 "override action bar spell" betekent is AFGELEID (TrinityCore-lijst).
- SpellActivationOverlay: **geen** rij voor 462128, 441776, 441423, 441786 of 469637. Positieve controle: in dezelfde zoekactie werd 457280 (Darkest Night) wél gevonden. "Coup de Grace lights up" is dus niet gemeten. De knop verandert wel.
- 441146 Unseen Blade: "Backstab/Gloomblade and Shadowstrike now also strike with an Unseen Blade". Er is een pauze-aura 459485 ("Unseen Blade is unavailable.") en ProcCategoryRecovery 750. Dus niet elke slag geeft een Unseen Blade. Hoe vaak precies: niet gemeten.

Gidsen (GEMETEN):
- Wowhead 16 okt: "The currently recommended Hero talent is Trickster in all situations ... Trickster is also easier to play." Ook: "Coup de Grace is still buggy and causes an 1.2 second global cooldown."
- Method 2 dec: "Prioritising Secret Technique over Coup de Grace over Eviscerate."
- Icy Veins 30 nov: Secret Technique (stap 6) boven "Cast Coup de Grace with 6 or more combo points" (stap 7). Trickster: "Make sure to have 7 combo points ... before you enter Shadow Dance."
- Icy Veins en Method beschrijven nog steeds allebei de hero talents.

Oordeel: **eens met A.** Schrijf "your Eviscerate button turns into Coup de Grace" (zoals bij een andere kaart al "button turns into Tempest" staat). Het label "(recommended)" bij Trickster is een keuze voor de schrijver en Rob. Alleen Wowhead zegt "in all situations"; Icy Veins en Method kiezen niet zo hard.

## Punt 4: W1

Huidige zin: "{SPELL:280719} is your biggest finisher, so you save it for that window."

Gidsen (GEMETEN):
- Wowhead: "The optimal use of Secret Technique is as soon as possible. Ideally during Shadow Dance, but you want to use it on cooldown ... You ideally hold your Shadow Dance casts for it."
- Method: Secret Technique heeft een "somewhat short cooldown". Dance op 6+ als Secret Technique klaar is.
- Icy Veins: Secret Technique 25 s cooldown; Shadow Dance 20 s oplaadtijd.
- "Biggest" klopt niet altijd: voor Deathstalker gaat Darkest Night er op één doel boven (punt 2).

Oordeel: **eens met A.** Het is andersom: je spaart niet Secret Technique voor Dance, je wacht met Dance tot Secret Technique klaar is.

## Punt 5: bronregel

GEMETEN: Icy Veins "Last updated Nov 30, 2026", changelog "30 Nov. 2026: Reviewed for Patch 12.1.7". Method "Last Updated: 2nd Dec, 2026", patch 12.1.7. Wowhead "updated 2026/10/16".

Oordeel: **eens met A.** Nieuwe regel: `Icy Veins 30 Nov · Method 2 Dec · Wowhead 16 Oct 2026`.

## Punt 6: geen knopwijziging in 12.1.5 en 12.1.7

GEMETEN:
- Method 2 dec: "There are zero changes to Subtlety rogue with the 12.1.7 patch." Voor 12.1.5: "The only real changes ... is a boatload of bug fixes which has changed what is recommended to play plus the addition of the voidcore system."
- Icy Veins changelog: 12 okt 2026 "Reviewed for Patch 12.1.5", 30 nov 2026 "Reviewed for Patch 12.1.7". Geen nieuwe knoppen genoemd.
- Alle 15 spell-id's op de kaart bestaan in SpellName van build 12.1.7.71423 met de verwachte naam.

Oordeel: **eens met A.**

## Overige sleutels (eigen controle)

- **IDEA**: klopt. AFGELEID.
- **S1**: klopt. Icy Veins en Method: Shadow Blades tijdens Dance. Kleine extra uit Icy Veins: "do not cast it [Dance] when Shadow Blades has less than 10 seconds left of its cooldown". Te veel voor beginners; niet nodig.
- **S2**: klopt. 185438 Shadowstrike geeft 2 punten (SpellEffect rij 269260: Effect 30, base 2, MiscValue 4 = Combo Points). GEMETEN. "Secret Technique first" geldt niet voor Deathstalker met Darkest Night op één doel; dat staat in HERO1.
- **S3**: klopt. Icy Veins: "Goremaw's Bite whenever ready, right before your other cooldowns". Wowhead: "Use Vanish on cooldown with low Combo Points". Icy Veins: "Make sure to follow it up with a Shadowstrike." GEMETEN.
- **S4**: klopt (Wowhead: buiten Dance Eviscerate op 6+, Backstab). GEMETEN.
- **MISTAKE**: klopt. Wowhead (Deathstalker): "Use Shadow Dance with low Combo Points when Darkest Night is up or Secret Technique is ready." Wowhead: "The second Shadow Dance during Shadow Blades will be without Secret Technique unless you have Bloodlust." GEMETEN.
- **W2**: 2 punten GEMETEN. 470347 Supercharger: "Shadow Dance supercharges $m1 combo points." Dat die punten bij een finisher "extra tellen" is AFGELEID. Tekst mag blijven.
- **W3**: klopt. 426591 Goremaw's Bite: "$1309274s2% of all damage from Finishing Moves is repeated as Shadow"; 1309274 waarde 20. 343160 Premeditation: "your next combo point generating ability generates full combo points." GEMETEN.
- **W4**: klopt. 53 Backstab: "Damage increased by $s4% when you are behind your target". 196912 Shadow Techniques: auto attacks "store combo points". GEMETEN.
- **WAOE**: klopt. 197835 Shuriken Storm: "Awards $s2 combo point(s) per target hit." SpellEffect rij 290721 (effect 1): base 1. Dus 1 punt per vijand. GEMETEN. 280719 Secret Technique raakt "all enemies near your target"; 319175 Black Powder "all nearby enemies". GEMETEN.
- **TERMS**: "You hold 5, or 7 with talents." 193531 Deeper Stratagem en 394320 Secret Stratagem bestaan (GEMETEN). Dat het samen 7 wordt is AFGELEID (Icy Veins noemt "7 combo points" voor Trickster, dat past).

## Quiz (AFGELEID, code r.679-735 gelezen)

quizAnswer = { [1] = 185313, [2] = 185438, [3] = 426591, AOE = 197835 }. S4 heeft geen vast antwoord; de laatste spell is 196819.
- S1: 185313 1x. OK.
- S2: 185438 1x. OK.
- S3: 426591 1x. OK.
- S4: 196819 1x. OK.
- AOE (nieuw): 197835 1x. OK. 196819 staat 2x; dat mag.
- HERO- en W-regels worden niet gequizd (alleen S1-S4 en AOE, r.652 en 655).

## Definitieve Engelse zinnen

**PLAYCARD_261_AOE**
> {SPELL:197835} instead of {SPELL:53} and {SPELL:185438}. {SPELL:319175} instead of {SPELL:196819}, but Darkest Night and Coup de Grace still go on {SPELL:196819}. {SPELL:280719} stays first.

**PLAYCARD_261_HERO1**
> Deathstalker: open with {SPELL:185438} to put your mark on, and enter {SPELL:185313} with few Combo Points. When Darkest Night lights up, use {SPELL:196819} at 6 or more Combo Points. On one enemy that even goes before {SPELL:280719}; with more enemies {SPELL:280719} stays first.

**PLAYCARD_261_HERO2**
> Trickster: enter {SPELL:185313} with full Combo Points. After 4 Unseen Blade hits (they come with {SPELL:53} and {SPELL:185438}), your {SPELL:196819} button turns into Coup de Grace. Use it at 6 or more Combo Points; only {SPELL:280719} goes before it.

**PLAYCARD_261_W1**
> {SPELL:185313} is a short window in which you can use your stealth attacks and your hits do more damage. {SPELL:280719} is a strong finisher with a short cooldown, so you start the window when it is ready. {SPELL:121471} doubles the Combo Points you build and adds Shadow damage to every hit, so it makes the window even stronger.

**PlayCards.lua [261] source**
> `source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 16 Oct 2026",`

**Optioneel (keuze schrijver en Rob):** "Trickster (recommended):" in HERO2. Alleen Wowhead zegt "in all situations".
