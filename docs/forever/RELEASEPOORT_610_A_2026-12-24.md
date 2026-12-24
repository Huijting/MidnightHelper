# Releasepoort 6.1.0, ronde A (24 dec 2026)

WoW Forever, client 1.60.1. Alleen gelezen; geen code of tekst veranderd.
DB2 = build 1.60.1.71619, zelf opgezocht op 24 dec 2026 met `tools/gamedata.py`.
Niets is in het spel zelf getest. "GEMETEN (code)" = gelezen in de module, niet gezien in het spel.

**Uitslag: 3 FOUT, 2 TWIJFEL.** De drie FOUT zitten alle drie in de Druid-teksten van punt 1.

---

## 1. Druid: `KEYGUIDE_FORMS` en `FBLOCK_FG_SW_DESC`

### FOUT

**FOUT 1. `FBLOCK_FG_SW_DESC` (enUS.lua L6965): "Only a buff for the friend under your mouse still works there", en het voorbeeld "(Moonfire, a heal …) does nothing".**
GEMETEN (code), en voor C ook door Rob in het spel (30 nov en 4 dec, `docs/TESTLIJST.md` L2896-2918).
Met de schakelaar AAN werken deze toetsen ook in Bear en Cat, en ze halen je uit de vorm:
- **C** = Rejuvenation op jezelf (`ForeverBlock.lua` L1081-1129). Op het 12x4-blok is C in Bear Frenzied Regeneration zodra je die kent.
- **De twee dispel-toetsen** (`formDispel`, L1130-1161): Shift-V en Shift-C op het oude blok, Shift-Q en Ctrl-E op 12x4. Dat ze in het spel zo werken is AFGELEID.
- **Rebirth/Revive** (`open = true`, L1067 en L1171): F3 op het oude blok, Ctrl-R op 12x4. DB2: 20484 kan niet in een diervorm, dus de toets haalt je eruit.

Gevolg voor de speler: hij denkt dat hij zich in Bear niet kan healen of dispellen. Of hij drukt C en is onverwacht uit zijn vorm, terwijl de tekst zegt dat dat niet gebeurt.

**FOUT 2. `FBLOCK_FG_SW_DESC`: "Its button shows a question mark there."**
GEMETEN (code): sinds 2 dec houdt zo'n knop het plaatje van zijn gewone spell (`TipLine`, `ForeverBlock.lua` L962-978, gebruikt op L1051-1053 en L1181-1184; offline nagemeten volgens `docs/NEXT_SESSION_ARCHIVE.md` L4428-4440).
Hoe het er in het spel uitziet (dof of niet) is niet gemeten.
Gevolg: de speler ziet een gewoon plaatje, drukt, en er gebeurt niets. De tekst waarschuwt juist voor iets anders.

**FOUT 3. `KEYGUIDE_FORMS_HEAD` (L6973) en de eerste zin van `KEYGUIDE_FORMS` (L6974): "a ? in Bear or Cat Form", "A key with a question mark …".**
Zelfde oorzaak als FOUT 2. GEMETEN (code).
Extra: de enige bekende plek waar nog een "?" kan staan is C (level 36+, muis-over aan, in een gevecht; `docs/TESTLIJST.md` L2931). Die toets **werkt** daar wel. De tekst zegt dus precies het omgekeerde over de enige "?" die er nog is.

### GOED

| Bewering | Bron | Soort |
|---|---|---|
| Moonfire en andere gewone spells doen niets in Bear/Cat met de schakelaar aan | `baseGuard`, `ForeverBlock.lua` L1060-1067 | GEMETEN (code) |
| "Off: the game takes you out of the form, as before" | zonder guard gewone `/cast`; autoUnshift staat standaard aan | AFGELEID |
| Shift-X en Shift-Z zijn de buff-toetsen, in beide indelingen | `ForeverBlock_Druid.lua` (Mark/Gift of the Wild en Thorns) | GEMETEN (code) |
| Alleen met muis-over aan, alleen buiten een gevecht | `FormBuffBody` L864-921, regel L843 (`nocombat`, `@mouseover,help,nodead`) | GEMETEN (code) |
| Eén druk: uit de vorm én de buff | `/cancelform` en daarna `/cast` in dezelfde macro. DB2: 1126, 467 en 21849 kunnen niet in Bear, Cat, Travel of Aquatic, wel in Moonkin en Tree | GEMETEN (code + DB2) |
| "Travel Form too" (Aquatic Form ook) | `ANIMAL`-lijst: 768, 5487, 9634, 783, 1066 | GEMETEN (code) |
| De volgende druk zonder iemand onder je muis zet je terug in die vorm | regel L843, "back" | GEMETEN (code) |
| Binnen 20 seconden | `BUFF_KEEP = 20`, L762 | GEMETEN (code) |
| "press the same form key again" haalt je uit de vorm | gewoon vormgedrag | AFGELEID |
| `autoUnshift`: bestaat, standaard aan, geldt voor je hele account, alleen buiten een gevecht te wijzigen, kan vorm wisselen lastig maken | Warcraft Wiki "Console variables" (2 dec 2026, retail); Blizzard-forum feb 2024 | AFGELEID voor Forever (bron is retail) |
| "MH never changes it" | geen enkele `SetCVar` hiervoor in `Modules/`, alleen twee comments | GEMETEN (code) |

**Gedeelde cooldown.** DB2: de buffs en alle vormen delen één global cooldown van 1,5 s (`StartRecoveryTime` 1500, categorie 133). GEMETEN. Druk je binnen die 1,5 s, dan gebeurt er niets, maar MH onthoudt de vorm en de volgende druk werkt wel. De tekst is dus niet fout. Handig om erbij te zetten: "after about 1.5 seconds". Niet verplicht.

**Randgeval, geen tekstfout.** Een macro mag 255 bytes zijn. In het Russisch komt Shift-X uit op 254 (AFGELEID, met de hand geteld). Kent die Druid ook Moonkin of Tree Form, dan wordt het 262 en valt alleen de weg terug weg. De buff zelf blijft werken. Alleen een bouwnotitie.

---

## 2. `FDG_RFK_4_T` (Overlord Ramtusk)

> "Crowd-control or kill the two Spearhides first: their spin reaches 30 yards, so standing out of melee does not avoid it."

**GOED.**

| Bewering | Bron | Soort |
|---|---|---|
| De spin raakt tot 30 yards | DB2 8259 Whirling Barrage: radius-index 10 = 30 yd, rondom de caster, geen limiet op het aantal doelen | GEMETEN |
| De spin komt van de Spearhides | comment in `ForeverDungeonGuideData.lua` L648-655 (30 kills, maxdps.com/forever); `ROLTIPS_P4_B_2026-12-21.md` L121-133; Warcraft Tavern Forever-gids | GEMETEN in die bronnen |
| Er zijn er twee | zelfde kill-logs; Wowhead Classic-gids (20 nov 2024) en Warcraft Wiki | GEMETEN in die bronnen |
| Uit melee staan helpt niet | volgt uit de 30 yards | AFGELEID |
| Crowd control of eerst doden | WoW-Pro (27 nov 2026), Warcraft Wiki, azeroth.wiki/forever, Hearthproof (16 nov 2026) zeggen hetzelfde | GEMETEN in gidsen |
| Crowd control kan op ze | npc 4438 is een Humanoid, level 29-30 Elite; Hearthproof noemt Polymorph, Sap, Seduction en Freezing Trap | Type GEMETEN; dat ze niet immuun zijn is alleen uit de gids |

Geen tegenspraak met `FDG_RFK_4_D1` ("everyone within 30 yards").

---

## 3. "Best stats as <rol>: ..." (`FORDER_STATS_FMT`)

### Koppeling: GOED, GEMETEN (code)

`OrderData` (`ForeverHowToPlay.lua` L6212-6238) geeft `band` en `form` van de getoonde rol door aan `ns.ForeverRoleStatDef` (`ForeverMainStats.lua` L334-346). Elke rol nagelopen:

| Class | Rol → rij | Oordeel |
|---|---|---|
| Druid | Bear → beer-rij; Cat → Feral; Balance → 1; Restoration → 3 | GOED |
| Warrior | Protection → tank-rij; Arms → 1; Fury → 2 | GOED |
| Paladin | Holy → 1 (heal eerst); Protection → 2 (Stamina eerst); Retribution → 3 | GOED |
| Priest | Discipline en Holy → heal-rij; Shadow → spell-rij | GOED |
| Shaman | Elemental → 1; Enhancement → 2; Restoration → 3 | GOED |
| Hunter | 1 en 2 → Agility met ranged dps; Survival → 3 | GOED |
| Rogue, Mage, Warlock | alle drie de richtingen dezelfde rij | GOED |

Bear en Cat delen richting 2, maar worden goed uit elkaar gehaald door `form`. Is er geen rol gekozen, dan komt er geen regel. Ook goed.

### Volgorde: GOED (AFGELEID uit gidsen)

Verdedigbaar volgens `STATS_PER_ROL_2026-11-16.md`, `DRUID_BEER_STATS_A/B_2026-12-14.md` en `PROT_PALADIN_STATS_RONDE_B_2026-12-06.md`. De "Which weapon?"-teksten (enUS L5731-5772) zeggen overal hetzelfde als de nieuwe regel.

### TWIJFEL

**TWIJFEL 1. Warrior Protection: twee antwoorden in de addon.** GEMETEN (code).
De nieuwe regel zegt Stamina, Armor, Agility. Bij "Do this now" staat voor dezelfde Protection Warrior eerst "Best stats for you now: Strength, Agility". `ns.ForeverStatDef` heeft namelijk geen eigen rij voor Warrior-richting 3; ook de groene tooltip en de quest-hint volgen die Strength-rij. Eronder staat wel "When you tank: Stamina …". Een tank kan daardoor toch Strength-spullen kiezen. Protection Paladin en Bear hebben dit niet.
Advies: laten nakijken of dit zo bedoeld is. De nieuwe regel zelf hoeft niet anders.

**TWIJFEL 2. Druid Bear: een oudere tekst in hetzelfde venster zegt iets anders.** GEMETEN (tekst).
De nieuwe regel zegt Stamina, Armor, Agility. "Level and tank" (`ForeverHowToPlay.lua` L1170) zegt: "For surviving: armor, then Defense up to 440, then Stamina, then Agility."
De nieuwere bronnen (Wowhead Forever 6 dec, ConquestCapped en Method 11 dec) steunen de nieuwe regel. De oude volgorde komt van Icy Veins (4 nov), van vóór de Stamina-hotfix.
Advies: niet de nieuwe regel aanpassen, maar de oude tekst op L1170.

---

## Niet gemeten

- Hoe een geblokkeerde knop er in Forever echt uitziet (dof of niet).
- `autoUnshift` in Forever zelf (alleen een retail-bron).
- De dispel-toetsen vanuit Bear/Cat in het spel.
- Of de Spearhides immuun zijn voor een bepaalde crowd control.
- Hoe het venster de Ramtusk-tip laat zien (naast welke rol).

---

## Einde

**Aantal FOUT: 3**
**Aantal TWIJFEL: 2**

### Voorgestelde Engelse zinnen

**FOUT 1** (`FBLOCK_FG_SW_DESC`)
- Voorbeeld: "(Moonfire, a heal …)" wordt "(Moonfire, Regrowth …)".
- Laatste zin wordt: "These keys still work there and take you out of the form: your heal key C (Rejuvenation on yourself), your two dispel keys, Rebirth/Revive, and, with mouseover on and outside a fight, Shift-X and Shift-Z on the friend under your mouse."

**FOUT 2** (`FBLOCK_FG_SW_DESC`)
- "Its button keeps the picture of its normal spell, but pressing it does nothing there."

**FOUT 3** (`KEYGUIDE_FORMS_HEAD` en begin van `KEYGUIDE_FORMS`)
- Kop: "Druid: keys that do nothing in Bear or Cat Form"
- Eerste twee zinnen: "Some keys hold a spell that only works in your normal shape. In Bear or Cat Form such a key keeps its picture, but pressing it does nothing, so you stay in the form."

Let op: dezelfde zinnen staan ook in de vertalingen; die moeten dan mee.
