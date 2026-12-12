# Releasepoort Mage, ronde B, deel 2 (zinnen 5-7), 12 dec 2026

Telling: FOUT 0, TWIJFEL 2

Gedaan door een mh-research-helper (ronde B, onafhankelijk). Ik heb geen code veranderd. Ik heb geen andere
RELEASEPOORT_MAGE-, MAGE_CONTROLERONDE- of DERDE_CHECK-rapporten gelezen. Uit `docs/` las ik alleen de lijst
`docs/forever/RELEASEPOORT_MAGE_ZINNEN_2026-12-12.md`, omdat de opdracht daarom vroeg.

Alle DB2-metingen: wago.tools, Forever build 1.60.1.71346, via `tools/gamedata.py` (de voordeur), 12 dec 2026.

---

## Zin 5. `FMAC_S_MAGE_ARCANEPOWER` + `MageArcanePowerTpl`

Tekst (enUS.lua): "Burst: both trinkets and Arcane Power, then Arcane Blast if you have it; it never cuts off a channel."

Oordeel: **TWIJFEL** (alleen het stuk "it never cuts off a channel"). De rest is OK.

### Wat klopt (OK)

- **Arcane Power vraagt alleen Presence of Mind.** GEMETEN in de talentboom (DB2).
  - TraitDefinition: Arcane Power 12042 = 135328, Presence of Mind 12043 = 135331, Arcane Blast 400574 = 135336.
  - Nodes: Arcane Power 105798, Presence of Mind 105801, Arcane Blast 105806.
  - TraitEdge: de enige pijl naar Arcane Power is 124786 (van 105801 naar 105798, Type 2). Er gaat geen pijl van
    Arcane Blast naar Arcane Power. Arcane Blast wijst alleen naar node 113627 (edge 136763).
  - TraitCond: geen enkele voorwaarde noemt Arcane Blast (TraitNodeID is overal 0). Arcane Power vraagt 30 punten in
    groep 11582 (cond 43463). Zonder Arcane Blast en node 113627 kun je in die groep 42 punten kwijt. Dus Arcane Power
    is te halen zonder Arcane Blast.
  - Level 40 voor Arcane Power: AFGELEID (31e punt), past bij `level=40` in de rij.
- **De code doet wat de lijst zegt.** GEMETEN (gelezen in `Modules/ForeverMacros.lua`).
  - Met Arcane Blast bekend: `#showtooltip {400574} /use 13 /use 14 /cast {12042} /cast [nochanneling] {400574}`.
  - Zonder Arcane Blast: `#showtooltip {12042} /use 13 /use 14 /cast {12042}`.
  - `ClassRow` roept `c.tplFn()` aan, daarna vult `FillTpl` de namen in.
- **Is het ergens slechter dan vroeger?** Nee, AFGELEID uit de code. Vroeger kreeg een Mage zonder Arcane Blast ook de
  regel `/cast [nochanneling] Arcane Blast` en het Arcane Blast-icoon. Dat gaf een fout en een verkeerd icoon. Nu staat
  het Arcane Power-icoon erop en is die regel weg.

### Wat twijfelachtig is (TWIJFEL)

- **"it never cuts off a channel"** is te sterk. GEMETEN in de code: alleen de Arcane Blast-regel heeft
  `[nochanneling]`. De regels `/use 13`, `/use 14` en `/cast Arcane Power` hebben geen bescherming. In de versie
  zonder Arcane Blast staat er helemaal geen `[nochanneling]` in.
- Breekt een trinket of Arcane Power een channel (zoals Arcane Missiles)? NIET gemeten in Forever. Wat ik vond:
  - GameFAQs, 17 aug 2017 (retail, Legion, niet Forever): een speler testte het. "channeling stops the moment I click
    the trinket".
  - Vanilla-wiki "Useful Macros for Mages" (oud, geen datum): zet `/use [nochanneling:Arcane Missiles] 13` in een
    macro, juist om de channel te sparen.
  - 60.tools, Mage macros voor Forever (site sinds 4 nov 2026): hun macro "Trinkets and Arcane Power, then Blast" heeft
    ook geen bescherming op de trinkets. Die site zegt niets over channels breken.
  - Dus: het kan zijn dat de knop een channel breekt. Bewezen is het niet. Maar de zin belooft "never".
- **Voorstel** (bouwchat kiest):
  - a) Tekst kleiner maken, bijvoorbeeld: "Burst: both trinkets and Arcane Power, then Arcane Blast if you have it
    (Arcane Blast waits until a channel ends)." Of het stuk over de channel weglaten.
  - b) Of de code laten passen bij de tekst: `[nochanneling]` ook op `/use 13`, `/use 14` en `/cast {12042}`. Nadeel:
    dan kun je tijdens een channel je cooldowns niet meer gebruiken. Optie a is kleiner en veiliger.

### Randgeval (TWIJFEL, niet nieuw, wel het melden waard)

- **Twee keer drukken kan Arcane Power weer weghalen.** GEMETEN in een bron, maar NIET in Forever: Blizzard-forum,
  WoW Classic Bug Report "Macro issue", 22-23 apr 2020. Een speler met `/cast Arcane Power ...` schreef: "If it is hit
  a second time it cancels arcane power". De oplossing daar was `/cast !Arcane Power`.
- Dit raakt vooral de versie mét Arcane Blast. Die druk je vaak meerdere keren, om Arcane Blast te casten. Het oude
  sjabloon had dit risico ook. Het is dus niet slechter geworden.
- **Voorstel**: Rob test het in Forever. Zet Arcane Power aan met de macro en druk nog een keer. Verdwijnt de buff?
  Dan in beide versies `/cast !{12042}` gebruiken (AFGELEID: `FillTpl` vervangt alleen `{12042}`, dus het `!` blijft
  staan).

### Kleine opmerkingen (geen fout)

- `MageArcanePowerTpl` kijkt met `KnownSpell(400574)` (rang 1). De rij `arcaneblast` gebruikt `TopKnown`. In DB2
  vervangen hogere rangen van Arcane Blast rang 1 niet (SkillLineAbility.SupercedesSpell = 0, GEMETEN; bij Stealth
  wel). Rang 1 blijft dus waarschijnlijk bekend (AFGELEID). `TopKnown(400574)` zou wel netter zijn.
- `RefreshAuto` herschrijft een gemaakte macro met `tplFn` bij onder andere `SPELLS_CHANGED` en
  `TRAIT_CONFIG_UPDATED` (GEMETEN in de code). Leer je later Arcane Blast, dan past de macro zich vanzelf aan. Wel gaan
  eigen wijzigingen in die macro dan verloren. Dat is bij de andere `tplFn`-rijen hetzelfde.

---

## Zin 6. `FWADV_MAG_7` (de scrolls)

Tekst: "a scroll that imbues a weapon (like Scroll of Imbue Lesser Flame, level 5) gives it a bonus for 1 hour. Most
need a staff, a few a dagger, and one (Scroll of Imbue Spark) a sword. So for a Mage a staff has one extra plus."

Oordeel: **OK**. Alles GEMETEN.

- Er zijn 16 "Scroll of Imbue"-items in Forever, allemaal alleen voor de Mage (ItemSparse, AllowableClass 128).
- Ik volgde elke scroll: item, dan ItemXItemEffect, dan ItemEffect.SpellID, dan SpellEquippedItems.EquippedItemSubclass.
  De wapensoort-nummers controleerde ik in ItemSubClass (ClassID 2): 7 = Sword, 10 = Staff, 15 = Dagger.
  - **Staf (12)**: Lesser Flame, Frost, Striking, Baleflame, Accuracy, Quickening, Balefrost, Flame, Greater Flame,
    Greater Frost, Precision, Spellbreak.
  - **Dolk (3)**: Chillknife, Iceknife, Manablade.
  - **Zwaard (1)**: Spark (277489, spell 1302227, subclass-masker 128 = soort 7, het eenhandige zwaard).
- Scroll of Imbue Lesser Flame (274947): "Requires Level 5" en "Imbue a staff with magic for 1 hour". GEMETEN in
  ItemSparse (RequiredLevel 5) en in de Wowhead Forever-tooltip, 12 dec 2026.
- Scroll of Imbue Spark: "Imbue a sword with magic for 1 hour". GEMETEN in de Wowhead Forever-tooltip, 12 dec 2026.
- "So for a Mage a staff has one extra plus": AFGELEID. 12 van de 16 scrolls vragen een staf. Dat is een redelijke
  conclusie.
- Bijzonderheid (geen fout in de tekst): Scroll of Imbue Spellbreak (277503) wijst in ItemEffect naar spell 1295720.
  Dat is dezelfde spell als Lesser Flame. Dat lijkt een foutje in Blizzards data. Voor de tekst maakt het niet uit,
  want het blijft een staf.

---

## Zin 7. `Modules/ForeverMainStats.lua`, MAGE class-rij

Bewering: zonder gekozen richting `equal = true`, dus Intellect en Spirit tellen even zwaar, net als in alle drie de
Mage-richtingen.

Oordeel: **OK**. GEMETEN in de code.

- Class-rij (regel 51): `MAGE = { main = { "INTELLECT", "SPIRIT" }, stamTie = true, equal = true, lead = "spell", spellW = 1 }`.
- BY_TREE.MAGE [1], [2] en [3] (regels 132-137): alle drie `equal = true`, met dezelfde `main`, `stamTie`, `lead` en
  `spellW`. Ze verschillen alleen in `schools` (Arcane, Fire, Frost). De class-rij heeft expres geen `schools`
  (commentaar regel 73: een Mage zonder richting cast alle drie).
- Hoe `equal` werkt (GEMETEN in de code):
  - `ForeverDoNow.lua` r328: de tekst wordt "Intellect and Spirit count the same" (`FDONOW_STATS_EQUAL_FMT`) in plaats
    van "Intellect, then Spirit".
  - `ForeverQuestHint.lua` r323-324 en r341/r364: bij `equal` weegt de tweede stat 1 in plaats van 0,5. Dat geldt voor
    het tooltip-oordeel en voor de questbeloning-hint.
  - `/mh donow check` toont "(counted the same)".
- Randgeval: r324 zet `def.main.equal = true` op de tabel zelf. Elke rij heeft zijn eigen `main`-tabel. Het kan dus
  niet naar een andere class of richting lekken (AFGELEID).
- Niet nagekeken in deze ronde: of de gidsen het echt oneens zijn (commentaar r131: Icy Veins Frost Spirit boven
  Intellect, Mobalytics andersom). De bewering in de lijst gaat over gelijkheid met de richtingen. Die klopt.
