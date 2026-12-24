# Releasepoort 6.1.0, ronde B (24 dec 2026)

WoW Forever, client 1.60.1. DB2-build in de cache: 1.60.1.71619.
Onafhankelijke ronde. Het rapport van de andere ronde is niet gelezen. Er is geen code of tekst veranderd.

GEMETEN = gezien in een genoemde bron. AFGELEID = beredeneerd.

## Uitslag in het kort

| Punt | Tekst | Oordeel |
|---|---|---|
| 1a | "Best stats as <rol>": juiste rij per rol | GOED |
| 1b | Warrior Protection naast "Do this now" | TWIJFEL |
| 1c | Druid Bear naast de regel in "How you play" | TWIJFEL |
| 2 | `FDG_RFK_4_T` (Overlord Ramtusk) | GOED |
| 3a | `FBLOCK_FG_SW_DESC` | **FOUT** |
| 3b | `KEYGUIDE_FORMS` en `KEYGUIDE_FORMS_HEAD` | **FOUT** |

**FOUT: 2. TWIJFEL: 2.**

---

## 1. "Best stats as <rol>: ..."

### 1a. Krijgt elke rol de juiste rij? GOED

GEMETEN in `Modules/ForeverMainStats.lua` (`ns.ForeverRoleStatDef`, regel 334) en ROLES in `Modules/ForeverHowToPlay.lua`:

| Class | Rol -> rij |
|---|---|
| Druid | Bear -> tankrij (Stamina, Armor, Agility). Cat -> weapon DPS, dan Agility en Strength even zwaar. Balance -> spell bonus, Intellect, Spirit. Restoration -> healing bonus, Intellect, Spirit |
| Warrior | Protection -> tankrij (Stamina, Armor, Agility). Arms en Fury -> weapon DPS, Strength, Agility |
| Paladin | Holy -> healing bonus, Intellect, Spirit. Protection -> Stamina, dan spell damage. Retribution -> weapon DPS en spell damage, Strength, Intellect |
| Priest | Discipline en Holy -> healing bonus, dan Intellect en Spirit even zwaar. Shadow -> spell bonus, Intellect, Spirit |
| Shaman | Elemental -> spell bonus. Enhancement -> weapon DPS, Strength (later ook Intellect). Restoration -> healing bonus |
| Hunter | Beast Mastery en Marksmanship -> ranged weapon DPS, Agility, Spirit (na Careful Aim: Intellect). Survival -> Agility, Strength |
| Mage, Warlock, Rogue | alle drie de bomen -> de eigen class-rij |

- Geen enkele rol staat op de rij van een andere boom. Er ontbreekt geen rol. Geen caster staat op een melee-rij. (GEMETEN, code)
- Fury heet nog "Arms" zolang de speler Whirlwind niet heeft. De rij is dezelfde, dus dat doet geen kwaad. (GEMETEN, code)
- Geen tegenspraak met de teksten "Which weapon?" van Priest, Rogue, Hunter, Shaman en Warrior (`FWADV_*`). (GEMETEN, `enUS.lua`)
- Geen tegenspraak met de tankregels van Paladin (regel 1156) en Warrior (regel 1163) in `ForeverHowToPlay.lua`. (GEMETEN)

### 1b. Warrior Protection: TWIJFEL (GEMETEN in de code)

- Het paneel zegt: "Best stats as Protection: Stamina, then Armor, then Agility."
- "Do this now" zegt bij dezelfde richting als eerste regel: weapon DPS, dan Strength, dan Agility. Pas de tweede regel zegt "When you tank: Stamina, ...".
- De groene regel in de tooltip en de hint bij quest-beloningen rekenen voor alle drie de Warrior-bomen met de Strength-rij. Dat staat ook zo in het commentaar (`ForeverMainStats.lua` 51-53: de tankrij is alleen tekst).
- **Gevolg:** een Protection-warrior leest "Stamina eerst", en de tooltip prijst daarna een Strength-item aan.
- De regel zelf klopt voor tanken. Het is dus geen foute zin, maar twee antwoorden naast elkaar.
- **Advies:** laat richting 3 in `ForeverStatDef` de tankrij gebruiken, net als bij de beer. Of zet in de paneelregel "for tanking" erbij.

### 1c. Druid Bear: TWIJFEL (GEMETEN in de teksten)

- Het paneel zegt: "Best stats as Bear: Stamina, then Armor, then Agility."
- De Druid-regel in "How you play" (`ForeverHowToPlay.lua` 1170) zegt: "the guides disagree. For surviving: armor, then Defense up to 440, then Stamina, then Agility. For threat: weapon damage, then Agility, then Strength."
- **Gevolg:** de speler leest twee volgordes voor dezelfde beer. Armor en Stamina zijn omgedraaid. De ene tekst klinkt zeker, de andere zegt dat de gidsen het niet eens zijn.
- **Advies:** kies één volgorde en pas regel 1170 of de rij daarop aan.

---

## 2. `FDG_RFK_4_T`: GOED

Tekst: "Crowd-control or kill the two Spearhides first: their spin reaches 30 yards, so standing out of melee does not avoid it."

**De draai reikt 30 yards. GOED, GEMETEN.**
- DB2 1.60.1.71619: spell 8259 "Whirling Barrage", wapenschade +50, straal-index 10 = 30 yards. Dat de straal rond de Spearhide zelf ligt, is AFGELEID uit de doelcodes 22/15.
- Bevestigd door database.ravencraft.io (spell 8259: "radius 30 yd", 1,5 sec cast, gebruikt door Razorfen Spearhide), database.emberveil.org (zelfde) en de journaltekst op de MoP Classic-pagina van Wowhead ("all players within 30 yards"). Dit zijn Classic-bronnen zonder datum.

**Er staan twee Spearhides bij hem. GOED, GEMETEN.**
- Wowhead Forever, gids Razorfen Kraul (bijgewerkt 9 nov 2026), Method Forever (19 nov 2026), Icy Veins Forever (bijgewerkt 18 okt 2026), Warcraft Tavern Forever.
- Wowhead Forever-tooltips (24 dec 2026): npc 4438 Razorfen Spearhide (level 29-30, Humanoid, Elite) en npc 4420 Overlord Ramtusk (level 32, Humanoid, Elite).

**Eerst crowd control of doden. GOED, GEMETEN.**
- Icy Veins: de twee moeten "either CC'd or killed" worden. Wowhead: "make sure to CC both". De wiki noemt sheep, sap en seduce.
- Nuance: staan beide stil, dan doden de gidsen Ramtusk eerst. Zonder crowd control gaan de twee Spearhides eerst. De zin past bij beide.

**Poging tot weerlegging: mislukt.**
- Warcraft Tavern Forever en azeroth.wiki zeggen dat melee "away" moet lopen tijdens de draai. Dat klinkt als een korte afstand. Zij geven geen getal. DB2 en drie databases zeggen 30.

---

## 3a. `FBLOCK_FG_SW_DESC`: FOUT

Tekst: "On: a key-block key whose spell only works in your normal shape (Moonfire, a heal …) does nothing while you are a bear or a cat, so you do not leave the form by accident. Its button shows a question mark there. Off: ... Only a buff for the friend under your mouse still works there (Shift-X and Shift-Z, ...)."

**Fout 1: "a heal ... does nothing" en "Only a buff ... still works". GEMETEN in de code.** Met de schakelaar aan doen deze toetsen in een vorm wel iets:
- **C** haalt je uit Cat Form en zet Rejuvenation op jou. In Bear Form ook, tot Frenzied Regeneration op die toets staat (12x4). In het oude blok altijd. Het werkt ook in een gevecht. (`ForeverBlock.lua` 1081-1129; `ForeverBlock_Druid.lua` 72 en 112. Rob mat het zelf op 30 nov 2026, volgens het commentaar daar.)
- **De toetsen die een vloek of gif weghalen** halen je ook uit de vorm: Shift-V en Shift-C (oud blok), Ctrl-E, en Shift-Q als kat (12x4). (`ForeverBlock.lua` 1130-1162)
- **Travel Form, Aquatic Form, Nature's Grasp en de revive-toets** zijn nooit geblokkeerd (`open = true`).
- **Wat de speler fout doet:** een berentank drukt op C en denkt dat er niets gebeurt, en staat midden in het gevecht zonder beervorm. Of een kat weet niet dat C de noodheal is.

**Fout 2: "Its button shows a question mark there". Code GEMETEN, plaatje in het spel AFGELEID.**
- Sinds 2 dec 2026 zet `TipLine` (`ForeverBlock.lua` 962-978) een reserveplaatje op de geblokkeerde toetsen. De knop toont dan de spell.
- Het vraagteken blijft alleen als de macro langer dan 255 tekens zou worden.
- Het commentaar in de code zegt zelf: "not measured in Forever". Eén blik in het spel beslist dit: in Bear Form kijken naar een toets zonder berenspell, bijvoorbeeld Shift-1 (Hurricane).
- **Wat de speler fout doet:** hij wacht op een vraagteken. Hij ziet een gewone spell en denkt dat de toets werkt.

**Klein punt:** de laatste zin staat direct achter "Off:". Zo lijkt hij bij "uit" te horen, terwijl hij bij "aan" hoort.

**Voorstel:**

> On: a key-block key whose spell only works in your normal shape (Moonfire, Wrath …) does nothing while you are a bear or a cat, so you do not leave the form by accident. The button still shows the spell. Some keys leave the form on purpose: C (Rejuvenation on you; not in Bear Form once Frenzied Regeneration is on that key), the keys that remove a curse or poison, Travel Form, the revive key and, with mouseover on and outside a fight, Shift-X and Shift-Z for the friend under your mouse. Off: the game takes you out of the form for every spell, as before.

---

## 3b. `KEYGUIDE_FORMS_HEAD` en `KEYGUIDE_FORMS`: FOUT

**Wat fout is:**
- De kop en de eerste zin draaien om het vraagteken: "A key with a question mark in Bear or Cat Form ...". Zelfde reden als bij 3a: de code zet er sinds 2 dec een spell-plaatje op. (Code GEMETEN, plaatje AFGELEID)
- De tekst noemt alleen Shift-X en Shift-Z als toetsen die je uit de vorm halen. C en de vloek- en giftoetsen ontbreken. (GEMETEN, code)

**Wat klopt:**

| Bewering | Oordeel | Bron |
|---|---|---|
| Zelfde vormtoets nog eens = uit de vorm | GOED, GEMETEN | `ForeverBlock_Druid.lua` CTRL-1/2/3 |
| Eigen knoppen halen je uit de vorm, door `autoUnshift` | GOED, GEMETEN | restokins.com, "druid console variables" (bijgewerkt 8 nov 2026, Forever-build 1.60.1.70532: standaard 1); wowlazymacros.com, Forever-draad (11-12 nov 2026) |
| `/run SetCVar("autoUnshift",0)` alleen buiten een gevecht | GOED, GEMETEN | restokins.com: de instelling is "secure" |
| Geldt voor het hele account | GOED, GEMETEN | restokins.com ("Saved: Account"); warcraft.wiki.gg, cvar-gegevens |
| "it can make changing forms awkward" | niet gevonden in een bron met datum: AFGELEID, onschuldig | - |
| "MH never changes it" | GOED, GEMETEN | grep op `autoUnshift` in alle .lua: alleen teksten en commentaar |
| Shift-X en Shift-Z: één druk uit de vorm (ook Travel Form) en de buff, buiten een gevecht, met mouseover aan | GOED, GEMETEN | `ForeverBlock.lua` `FormBuffBody` (864-921) |
| Volgende druk zonder iemand onder de muis, binnen 20 seconden = terug in de vorm | GOED, GEMETEN | `BUFF_KEEP = 20` en de regel `[nocombat,noform] back` |

**Voorstel kop:**

> Druid: keys that do nothing in Bear or Cat Form

**Voorstel tekst** (vervangt alles tot en met "Leave the form first (press the same form key again)."; de rest kan blijven staan):

> In Bear or Cat Form, a block key whose spell only works in your normal shape does nothing, so you stay in the form. Its button can still show that spell. Leave the form first (press the same form key again). Some keys do leave the form for you: C puts Rejuvenation on you (not in Bear Form once Frenzied Regeneration is on that key), and the keys that remove a curse or poison.

**Los hiervan (geen oordeel):** Forever heeft een bug waarbij de actiebalk na een snelle vormwissel op de gewone balk blijft staan, terwijl je wel beer of kat bent. Hij wordt nog gemeld op het Blizzard-forum op 18 en 22 dec 2026 (GEMETEN). Onze blokkade kijkt naar die balk (`nobonusbar`). In dat geval kan een geblokkeerde toets je toch uit de vorm halen (AFGELEID, niet getest).

---

## Niet gecontroleerd

- Het plaatje op de knop is niet in het spel bekeken.
- De lange regels `enUS.lua` 5733 en 5764 (wapenadvies Druid en Paladin) en `ForeverHowToPlay.lua` 324, 370, 944, 1008 en 1031 zijn niet gelezen. Een tegenspraak daar is dus niet uitgesloten.
- Of de Spearhides immuun zijn voor een soort crowd control staat niet in DB2. De gidsen zeggen dat het werkt.
- De getallen in de stat-tabellen zelf zijn niet opnieuw nagerekend (dat was al twee keer gedaan).
- De vertalingen zijn niet beoordeeld. Na een aanpassing moeten ze mee: nlNL, ruRU, `ForeverClassQuests_*` en `Translations2026.lua`.

## Einde

- **Aantal FOUT: 2** (`FBLOCK_FG_SW_DESC`; `KEYGUIDE_FORMS` met zijn kop)
- **Aantal TWIJFEL: 2** (Warrior Protection naast "Do this now"; Druid Bear naast de regel in "How you play")
- De voorgestelde Engelse zinnen staan bij 3a en 3b.
