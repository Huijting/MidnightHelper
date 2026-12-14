# Ronde B – speelkaart 264 Restoration Shaman (12.1.7)

Onafhankelijke tweede controle (Opus), 14 dec 2026. Alleen gelezen, niets in code of locales veranderd.

**Let op:** ik heb het verslag van ronde A en het B-voorbeeld (258) NIET gelezen. Mijn vaste regel is: niets
onder `docs/` lezen. De vier punten van A ken ik alleen uit de opdracht.

## Bronnen

- **DB2:** build 12.1.7.71423, direct uit `%LOCALAPPDATA%\MidnightHelper\gamedata_cache\db2\` (laadcategorieën uit 12.1.7.70892).
  Gebruikte tabellen: SpellName, Spell, SpellMisc, SpellDuration, SpellAuraOptions, SpellEffect, SpellPower,
  SpellCategories, SpellCategory, TraitDefinition, TraitNode. `_probe.py` is niet gebruikt.
- **Icy Veins:** rotatiepagina, "Last Updated: Nov 30, 2026". Changelog: "30 Nov. 2026: Reviewed for Patch 12.1.7".
  WebFetch gaf 403, dus gelezen via Exa.
- **Method:** playstyle-and-rotation, "Patch 12.1.7, last updated 10th Dec, 2026".
- **Wowhead (Harreks):** rotatiegids, "Updated: 2026/10/13". Dat is van vóór de 12.1.7-review van Icy Veins (12.1.5-tijd).

## Opdracht 1 – de beweringen van ronde A

### FOUT S1-quiz: `quizAnswer [1] = 5394` – EENS

- GEMETEN (PlayCards.lua): kaart 264 heeft nu geen `quizAnswer`.
- GEMETEN (PlayCards.lua): de quiz neemt het laatste token. In S1 is dat {SPELL:61295} Riptide. De vraag gaat dan niet
  over waar de stap over gaat (Healing Stream Totem).
- GEMETEN: 5394 staat 1x in S1. De naam "Healing Stream Totem" staat niet als gewoon woord in S1.
- GEMETEN: "Stormstream Totem" bevat niet het hele woord "Healing Stream Totem".
- Dus: de override werkt en wordt niet stil vervangen. Dit blijft ook waar met mijn nieuwe S1 (zie onder).

### FOUT W2: Tidal Waves → `{SPELL:51564}` – EENS

- GEMETEN (SpellName): 51564 = "Tidal Waves". Dat is het talent. 53390 is de buff.
- GEMETEN (Spell): 51564 = "Casting Riptide grants $s1 stacks of Tidal Waves... reduces the cast time of your next
  Healing Wave or Chain Heal". Dat klopt met wat W2 zegt.
- GEMETEN (TraitDefinition/TraitNode): 51564 staat als talent in boom 786 (Shaman), node 81044.
- Als token toont elke taal-client zijn eigen naam. Een gewoon Engels woord doet dat niet.

### TWIJFEL W1: de minuut – EENS, het is een fout

- GEMETEN (SpellMisc → SpellDuration): Healing Stream Totem 5394 duurt 15 s. De Stormstream-totem 1267068 duurt ook 15 s.
- GEMETEN: de upgrade-buff 1267089 duurt 60 s. Hij stapelt 2x (SpellAuraOptions CumulativeAura = 2).
- GEMETEN (Icy Veins 30 nov): "The proc stays active for up to 60 seconds and stacks twice".
- GEMETEN (Wowhead 13 okt): "the buff that lets you cast Stormstream Totem lasts 60 seconds... the maximum amount of
  stacks you can have is two".
- Dus: de minuut is hoe lang de upgrade wacht. Het is niet hoe lang de totem duurt. S1 en W1 laten "that lasts a minute"
  op de totem slaan. Dat moet anders.

### TWIJFEL AOE: Healing Tide of Ascendance – deels eens, kleine wijziging

- GEMETEN (Icy Veins 30 nov):
  - Healing Tide Totem "is on a choice node with Ascendance". Je kiest dus één van de twee.
  - Healing Tide is "meant to be used by Totemic players".
  - Ascendance is "meant to be used by Farseer players".
- GEMETEN (Method 10 dec):
  - Totemic: grote cooldowns "where assigned".
  - Farseer: "Ascendance and/or Healing Tide Totem".
- GEMETEN (Wowhead 13 okt, ouder): toont een "Ascendance Sequence" ook bij de Totemic-lijst.
- Oordeel:
  - De huidige zin is niet fout. Er staat "Ascendance (of Healing Tide, als je die koos)".
  - Toch zet hij Ascendance voorop, terwijl Totemic de beste boom is en dan meestal Healing Tide neemt.
  - De bronnen zijn het niet helemaal eens. Daarom stel ik een neutrale zin voor: "{SPELL:108280} or {SPELL:114052},
    whichever you took".
  - HERO2 ("Your big cooldown is {SPELL:114052}" voor Farseer) mag blijven. Icy Veins steunt dat; Method half.

## Opdracht 2 – de hele kaart nagekeken

| Sleutel | Oordeel | Bewijs |
|---|---|---|
| IDEA | goed | AFGELEID uit de gidsen hieronder |
| EASY | goed | GEMETEN: Healing Wave kost 2,38% mana, Chain Heal 4,28% (SpellPower). Flame Shock, Lava Burst en Lightning Bolt: zie S4 |
| S1 | **fout** | De minuut slaat op de totem. "Stormstream Totem" staat er als gewoon woord, naast het token dat dezelfde naam heeft |
| S2 | goed | GEMETEN: Icy Veins "Cast Riptide on cooldown". Wowhead: "put Riptide on people that don't already have it". Method: "prioritizing targets that don't already have it" |
| S3 | goed | GEMETEN: Unleash Life op cooldown (Method, Wowhead). Icy Veins: gebruik het op Chain Heal of Healing Wave |
| S4 | goed | GEMETEN (SpellPower): Lightning Bolt 0,2%, Flame Shock 0,3%, Lava Burst 0,5% van de basismana. "almost no mana" klopt |
| AOE | kleine wijziging | Zie opdracht 1 |
| MISTAKE | goed | GEMETEN: Icy Veins "whenever you hit maximum charges". Method en Wowhead: HST en Riptide op cooldown |
| HERO1 | beter | "best this season" is GEMETEN (Icy Veins 30 nov: Totemic "best choice" voor Raid én Mythic+). Nieuw: Icy Veins zegt "use it on Chain Heal preferably" bij Nature's Swiftness. "Stormstream Totem" staat er dubbel |
| HERO2 | beter | "If you know Nature's Swiftness ... call an Ancestor" is GEMETEN (Spell 443454). "Stormstream Totem" staat er dubbel |
| W1 | **fout** | Dezelfde minuut-fout als S1 |
| W2 | **fout** | Tidal Waves als gewoon woord (A). "light that totem up" heeft geen duidelijk "dat" |
| W3 | goed | GEMETEN (SpellEffect 73685): +25% genezing (effect 1), 30% kortere cast (effect 2) |
| W4 | goed | GEMETEN (Spell 51505): "will always critically strike if the target is affected by Flame Shock". 51505 heeft TraitDefinitions, dus het is een talent |
| WAOE | goed | GEMETEN (SpellEffect 73920, effect 3 = 6): "up to $s4 allies" = 6 |
| TERMS | goed | GEMETEN: alles klopt met 1267016, 1267068 en 1267120 (zie onder) |

### Stormstream-feiten (GEMETEN, DB2 12.1.7.71423)

- 1267016 "Stormstream Totem" (het talent):
  - Riptide geeft 6% kans op de upgrade.
  - De upgrade heelt 10% meer.
  - Hij heelt 1 extra bondgenoot op 100%.
  - Hij heelt direct 2 gewonde bondgenoten.
- 1267093: "Healing Stream and Stormstream Totem healing increased by 30%".
- 1267120: "Casting Ancestral/Nature's Swiftness grants a use of Stormstream Totem and Stormstream Totem no longer
  consumes a charge of Healing Stream Totem".
- "one of your biggest heals" / "much stronger":
  - GEMETEN (Wowhead): "One of your biggest sources of healing".
  - GEMETEN (Icy Veins): "a very powerful version of Healing Stream Totem".
- Tactisch, GEMETEN (Wowhead): "the vast majority of the procs will come from using Ancestral/Nature's Swiftness...
  [Riptide procs] will be somewhat rare". Dat past bij de 6%. Daarom zeg ik in W2 "sometimes".

### Wat ik niet kon meten

- NIET GEMETEN: "At level 90" (HERO1, HERO2, TERMS). Ik heb de niveau-eis van de hoogste rang niet in TraitCond
  opgezocht. De tekst blijft zoals hij was.
- AFGELEID: "the two talents that give it a second charge" (S1).
  - GEMETEN: 392915 en 392916 heten allebei "Healing Stream Totem". Ze geven elk +1 lading op laadcategorie 1569
    (de HST-categorie).
  - GEMETEN: categorie 1569 heeft MaxCharges 0.
  - Dat ze samen de tweede lading geven, is redenering. Ik laat de zin staan.
- NIET GEMETEN: Healing Rain 18 s. Die waarde heb ik maar één keer uit de rij gelezen. Hij staat niet in de tekst.

## Opdracht 3 – "Stormstream Totem" als token?

- GEMETEN: het talent 1267016 heet zelf ook "Stormstream Totem". De totem heet hetzelfde (1267068), en de buff ook (1267089).
- Nu staat er dus: "With the Stormstream Totem talent, Riptide can turn it into Stormstream Totem". In HERO1/HERO2:
  "top rank of Stormstream Totem ... lights up Stormstream Totem". Dat leest dubbel.
- Het gewone woord vervangen door `{SPELL:1267016}` geeft 2x hetzelfde token in één zin.
  - In S1 is dat een quizprobleem. Staat het antwoord 2x in de stap, dan kiest de quiz stil een ander token.
  - Wordt 1267016 het antwoord, dan wordt ook het gewone woord blanco.
- **Advies: geen extra token. Herschrijf zo dat de naam maar 1x voorkomt.** Laat het token `{SPELL:1267016}` staan,
  want dat vertaalt goed per taal. Haal het gewone woord "Stormstream Totem" weg:
  - S1 en W1: "can upgrade it to a much stronger totem" (geen tweede naam).
  - W2, HERO1, HERO2: "it (also) upgrades your next {SPELL:5394}".
- Quizcontrole van de nieuwe S1:
  - Tokens 5394, 1267016 en 61295 staan elk 1x in de stap.
  - Met `[1] = 5394` vraagt de quiz Healing Stream Totem.
  - De naam "Healing Stream Totem" staat niet als gewoon woord in de stap.
- AOE-quiz: het laatste token blijft {SPELL:98008} Spirit Link ("Someone about to die: ___"). Het staat 1x in de stap.
  Dat is een goede vraag, dus geen override nodig.

## Opdracht 5 – definitieve lijst

Alleen de sleutels die veranderen (enUS):

```lua
PLAYCARD_264_S1 = "{SPELL:5394} whenever it is ready. With the two talents that give it a second charge, never let both sit full. With the {SPELL:1267016} talent, {SPELL:61295} can upgrade it to a much stronger totem, one of your biggest heals: the upgrade waits up to a minute and can stack twice."
PLAYCARD_264_AOE = "{SPELL:73920} goes down whenever it is ready, under the group. Group hurt: {SPELL:1064} on top. Big hit coming: {SPELL:108280} or {SPELL:114052}, whichever you took. Someone about to die: {SPELL:98008}."
PLAYCARD_264_HERO1 = "Totemic (best this season): {SPELL:444995} replaces {SPELL:73920}. Keep it down where the group stands. {SPELL:378081} (if you took it) on cooldown, best on {SPELL:1064}: at level 90, with the top rank of the {SPELL:1267016} talent, it also upgrades your next {SPELL:5394}."
PLAYCARD_264_HERO2 = "Farseer: {SPELL:443454} on cooldown: if you also took {SPELL:378081}, an Ancestor comes to heal with you. At level 90, with the top rank of the {SPELL:1267016} talent, it also upgrades your next {SPELL:5394}. Your big cooldown is {SPELL:114052}."
PLAYCARD_264_W1 = "{SPELL:5394} is a totem that keeps healing hurt allies while you do other things. A charge that sits full is healing you never get back. With the {SPELL:1267016} talent, {SPELL:61295} can upgrade your next one to a much stronger version; the upgrade waits up to a minute and can stack twice."
PLAYCARD_264_W2 = "{SPELL:61295} heals at once and then keeps healing for a while; many of your talents work better the more allies have it, so give it to someone new. With the {SPELL:51564} talent, each cast also speeds up your next {SPELL:77472} or {SPELL:1064}, and with the {SPELL:1267016} talent it sometimes upgrades your next {SPELL:5394}."
```

Blijven zoals ze zijn: IDEA, EASY, S2, S3, S4, MISTAKE, W3, W4, WAOE, TERMS.

PlayCards.lua, kaart 264:

```lua
quizAnswer = { [1] = 5394 },
source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
why = { checked = "2026-12-14", interface = 120107 },
```

(Of `stampOnly` blijft staan, beslist de bouwchat. De tekst is nu echt opnieuw gecontroleerd.)

Bij elke wijziging: de andere talen moeten mee. "Tidal Waves" en "Stormstream Totem" zijn nu tokens, dus daar geldt de
clientnaam vanzelf.
