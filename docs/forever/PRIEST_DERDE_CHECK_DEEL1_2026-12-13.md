# Priest-controleronde Forever: beslissende derde check, deel 1 (13 dec 2026)

Opdracht: vijf punten beslissen waar eerdere rondes het oneens waren. Ik heb niets in de code veranderd.
Spel: WoW Forever, build 1.60.1.71346. DB2-data via de voordeur (`run gamedata ... --game forever`, wago.tools), gemeten op 13 dec 2026.
Let op: ik heb de A2- en A3-verslagen onder `docs/` NIET gelezen. Mijn opdracht verbiedt het lezen van `MidnightHelper/docs/`.
Wat A2 en A3 zeiden, ken ik alleen uit de samenvatting in de opdracht.
Power Infusion heb ik niet beoordeeld (tuning op 16 dec).

GEMETEN = gezien in een genoemde bron met datum. AFGELEID = mijn redenering.

---

## Punt 1: Shadow Word: Death, de terugslag

**Waar:** `Modules/ForeverHowToPlay.lua` r.767 en r.776 (en de commentaarregel r.2754).

**Oud:**
- r.767: "... if it lives, you lose 30% of your own health."
- r.776: "If it does not die, you lose 30% of your own health."

**Besluit:** KLOPT in de kern (30% is juist). Wel scherper maken: het is 30% van je MAXIMALE health, niet van je huidige health.

**Waarom:**
- GEMETEN (DB2 Spell, Forever 1.60.1.71346, 13 dec 2026): de vier trainer-ranks 1309595, 1309633, 1309635 en 1309636 hebben allemaal deze tekst:
  "If your target is not killed by Shadow Word: Death, you take backlash damage equal to $s3% of your maximum health".
- GEMETEN (DB2 SpellEffect): effect 3 ($s3) heeft basiswaarde 30. Dus: 30% van je maximale health.
- GEMETEN (Wowhead Forever tooltip-JSON, nether.wowhead.com/forever, 13 dec 2026): "30% of your maximum health".
- GEMETEN (DB2 Spell): id 401955 heeft een andere tekst: "$m2% of the damage attempted", met m2 = 50.
  Dat is de Season of Discovery-rune-kopie (SpellLevel 1, 12 sec cooldown; rune 402833 "Gain the Shadow Word: Death ability").
- AFGELEID: A2 mat de trainer-ranks; A3 mat de rune-kopie 401955. Een speler leert de spell van de trainer, dus 30% van maximale health telt.
- AFGELEID: de commentaarregel r.2754 ("30% of your own health if the enemy lives") is alleen commentaar. Spelers zien die niet.

**Nieuwe Engelse tekst:**
- r.767: "... Shadow Word: Death (**Shift-4**, from 32) only when it will kill the enemy: if it lives, you lose 30% of your maximum health. ..."
- r.776: "- Shadow Word: Death on an enemy with lots of health. If it does not die, you lose 30% of your maximum health."

---

## Punt 2: Shadow Word: Death, "stronger ranks"

**Waar:** `Modules/ForeverHowToPlay.lua` r.773.

**Oud:** "- 50: stronger ranks of Mind Flay, Mind Blast, Shadow Word: Pain, Devouring Plague and Shadow Word: Death. ..."

**Besluit:** KLOPT. De spell heeft echte ranks. Hij groeit niet vanzelf mee met je level.

**Waarom:**
- GEMETEN (DB2 Spell NameSubtext + SpellLevels, Forever 1.60.1.71346, 13 dec 2026): 4 ranks.
  Rank 1 = 1309595 (level 32), Rank 2 = 1309633 (40), Rank 3 = 1309635 (48), Rank 4 = 1309636 (56).
- GEMETEN (DB2 SpellEffect): de basisschade stijgt per rank: 295 / 370 / 403 / 448.
- GEMETEN (Wowhead Forever tooltip, 13 dec 2026): rank 1 doet 294-311, rank 4 doet 447-474.
- GEMETEN (`Modules/ForeverTrainerData.lua`, uit What's Training? van Fusionpit, commit 0654674ef735): trainer-rijen op level 32, 40, 48 en 56.
- AFGELEID: rank 4 op 56 valt in het blok "50". Dus r.773 klopt.
- AFGELEID, kleine aanvulling (mag, hoeft niet): rank 2 (40) en rank 3 (48) vallen in het blok "40". Regel r.772 noemt ze niet.

**Nieuwe Engelse tekst:** r.773 mag blijven zoals hij is.
Optioneel, achteraan r.772 toevoegen: " A stronger rank of Shadow Word: Death at 40 and 48."

---

## Punt 3: Shadow Word: Death "from 32", hoe krijg je hem?

**Waar:** `Modules/ForeverHowToPlay.lua` r.767 ("from 32") en r.771 ("Then Shadow Word: Death (**Shift-4**) at 32").

**Besluit:** KLOPT. Je koopt hem bij de Priest-trainer op level 32. Geen talent, geen quest, geen boek.

**Waarom:**
- GEMETEN (`Modules/ForeverTrainerData.lua` r.751, bron What's Training?): `{ l = 32, id = 1309595, c = 8000 }`.
  AFGELEID: c is in koper, dus 80 zilver.
- GEMETEN (DB2 SpellLevels, Forever 1.60.1.71346, 13 dec 2026): BaseLevel 32 voor 1309595.
- GEMETEN (DB2 SkillLineAbility): AcquireMethod 0 op SkillLine 78 (Shadow Magic). AFGELEID: 0 betekent "leer je zelf", dus via de trainer.
- GEMETEN (Wowhead Forever tooltip, 13 dec 2026): "Requires level 32".
- GEMETEN (DB2 Talent, SpellRank_0): geen enkele Shadow Word: Death-id in de talenttabel. Positieve controle: dezelfde zoekvraag vond wel Shadowform 15473.
  Dus het is geen talent.

**Nieuwe Engelse tekst:** geen. r.767 en r.771 blijven zoals ze zijn.

---

## Punt 4: FRACE_PRI_OWN, "stronger ranks from your trainer"

**Waar:** `Locales/enUS.lua` r.5590.

**Oud:** "Every race also has two Priest spells of its own. You get the first rank of each from a quest (level 10 and 20), stronger ranks from your trainer: see \"Your race's own spells\" in Your keys."

**Besluit:** FOUT. Niet elk ras krijgt voor beide spells sterkere ranks.
Elune's Grace (Night Elf) en Confounding Flash (Gnome) hebben maar één rank.

**Waarom:**
- GEMETEN (DB2 Spell, Forever 1.60.1.71346, 13 dec 2026): Elune's Grace bestaat als 2651, zonder rank-tekst.
  19357 heet "Rank 1" maar heeft geen beschrijving. 459706 is de SoD-rune. 1272794 en 1272804 zijn zegeningen van een NPC.
- GEMETEN (DB2 Spell): Confounding Flash bestaat alleen als 1277455. 1277662 heet "Rank 1" maar heeft geen beschrijving.
- GEMETEN (`Modules/ForeverTrainerData.lua`, What's Training?): geen enkele trainer-rij voor Elune's Grace of Confounding Flash.
  Wel trainer-ranks (level 18 tot 60) voor alle andere race-spells: Desperate Prayer, Divine Grace, Starshards, Hex of Weakness,
  Touch of Weakness, Shadowguard, Chastise, Contingency Plan, Dark Sacrifice en Feedback.
- GEMETEN (DB2 SkillLineAbility): 2651 heeft RaceMasks 8; 1277455 heeft RaceMasks 64.
- GEMETEN (DB2 ChrRaces): Night Elf heeft PlayableRaceBit 3 (= masker 8), Gnome heeft PlayableRaceBit 6 (= masker 64).
  Dus Elune's Grace = Night Elf, Confounding Flash = Gnome.
- AFGELEID: een lege zoekvraag in de trainerdata bewijst op zich niets. Maar de DB2 laat ook geen tweede rank met een eigen beschrijving zien.
  Twee bronnen zeggen hetzelfde. Daarom noem ik dit FOUT en niet "onzeker".
- NIET GEMETEN: dat de eerste rank uit een quest komt op level 10 en 20. Daar vroeg punt 4 niet naar. Ik heb het laten staan.

**Nieuwe Engelse tekst:**
"Every race also has two Priest spells of its own. You get the first rank of each from a quest (level 10 and 20). Your trainer sells stronger ranks of most of them, but not of Elune's Grace (Night Elf) or Confounding Flash (Gnome): see \"Your race's own spells\" in Your keys."

---

## Punt 5: Shadowform, "press again to leave it"

**Waar:**
- `Modules/ForeverBlock_Priest.lua` r.94: `why = "your form: press again to leave it, so you can heal"` (r.54 en r.94: Ctrl-1 = de kale spell Shadowform).
- `Modules/ForeverHowToPlay.lua` r.373: "Leave it first: press Ctrl-1 again."
- `Locales/enUS.lua` r.9160 `FHOWTO_EARLY_HEAL_SFB_FMT`: "Low on health, in %s? Press %s again to leave it: no heal works in it. Then %s."
- `Locales/enUS.lua` r.6083 `FMAC_S_PRIEST_SHADOWFORM`: "Enters Shadowform; pressing again keeps it. Hold Shift to leave Shadowform, for example to heal."

**Besluit:**
- Teksten over de kale spell (r.94, r.373, `FHOWTO_EARLY_HEAL_SFB_FMT`): NIET TE MAKEN zonder test in het spel. Kies de veilige tekst hieronder.
- `FMAC_S_PRIEST_SHADOWFORM`: KLOPT voor de MH-macro.

**Waarom:**
- GEMETEN (`Modules/ForeverMacros.lua` r.865-866): de MH-macro is
  `/cancelaura [mod:shift] {15473}` en `/cast [nomod,noform:1] {15473}`.
  AFGELEID: in Shadowform doet de tweede regel niets. Dus nog eens drukken houdt de vorm aan, en Shift haalt hem weg. De FMAC-tekst klopt dus.
- GEMETEN (`Modules/ForeverBlock_Priest.lua` r.54 en r.94): de blok-toets Ctrl-1 is de kale spell, niet die macro.
- GEMETEN (Blizzard-forum, draad "Shadowform", 2 en 3 maart 2025, us.forums.blizzard.com/en/wow/t/shadowform/2068853):
  "hitting the Shadowform ability no longer toggles it off", en: klik met rechts op het buff-icoon om hem weg te halen.
  AFGELEID: die draad gaat over retail (Void Form en specs komen erin voor). Het zegt dus niets zeker over Forever.
- GEMETEN (Rankedboost, "Shadow Priest Macros in WoW Forever", gepubliceerd 1 okt 2026, bijgewerkt 8 dec 2026):
  hun "Leave Shadowform and Flash Heal"-macro gebruikt `/cancelform`. De pagina zegt NIET of nog eens drukken Shadowform uitzet.
- AFGELEID: in de oude Classic-client zet een vorm-spell zichzelf uit als je hem nog eens drukt. Daarom gebruiken macro's "!" of [noform].
  Een Wowhead Classic-forumpost zegt dat ook ("forms are a toggle"), maar dan over druïde-vormen, niet over Shadowform op Forever.
- Conclusie: of de kale Shadowform op Forever uitgaat bij een tweede druk, is niet gemeten. Retail zegt nee, oude Classic zegt ja.
  Alleen een test in het spel beslist het.
- Veilig in elke client: met rechts klikken op het Shadowform-icoon (rechtsboven, bij je buffs) haalt de vorm weg.
  AFGELEID: dat werkt voor elke buff die je zelf mag weghalen; het forum hierboven noemt het voor Shadowform (retail).
- Extra fout (AFGELEID): wie de MH-macro op Ctrl-1 heeft gezet in plaats van de kale spell, krijgt met "press Ctrl-1 again" precies het omgekeerde.
  De macro houdt de vorm dan aan. Ook daarom is de icoon-tekst veiliger.
- Buiten deze opdracht, niet gecontroleerd: "no healing spell works in Shadowform".

**Nieuwe Engelse tekst (veilig):**
- r.94 `why`: "your form: right-click its icon at the top right to leave it, so you can heal"
- r.373: "- Healing in Shadowform. No healing spell works in Shadowform. Leave it first: right-click the Shadowform icon at the top right of your screen."
- `FHOWTO_EARLY_HEAL_SFB_FMT`: "Low on health, in %s? Right-click its icon at the top right to leave it: no heal works in it. Then %s."
  Let op voor de bouwchat: deze tekst heeft 2 keer %s, de oude 3 keer. De code bij r.2769 / r.4488-4490 moet dan de toets weglaten.
- `FMAC_S_PRIEST_SHADOWFORM`: blijft zoals hij is.
- Liever de oude tekst houden? Dan eerst in het spel testen: Shadowform aan, Ctrl-1 nog eens drukken, kijken of de vorm weggaat.

---

## Bronnen
- DB2 via `tools/gamedata.py` (wago.tools, Forever build 1.60.1.71346), 13 dec 2026: Spell, SpellEffect, SpellLevels, SkillLineAbility, Talent, SpellName, ChrRaces.
- Wowhead Forever tooltip-JSON (nether.wowhead.com/forever), 13 dec 2026.
- `Modules/ForeverTrainerData.lua` (What's Training? van Fusionpit, commit 0654674ef735).
- [Blizzard-forum, "Shadowform"](https://us.forums.blizzard.com/en/wow/t/shadowform/2068853), maart 2025 (retail).
- [Rankedboost, Shadow Priest Macros in WoW Forever](https://rankedboost.com/world-of-warcraft/forever/macros/priest/shadow/), bijgewerkt 8 dec 2026.
- [Wowhead Classic-forum, powershifting macro](https://www.wowhead.com/forums&topic=130822/powershifting-macro&fromClassic) (alleen vorm-toggle algemeen).
