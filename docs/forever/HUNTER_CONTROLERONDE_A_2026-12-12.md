# Hunter, controleronde A (tactiek en feiten), 12 dec 2026

WoW: Forever, build 1.60.1.71346. Class HUNTER, level 1-60. Ronde A, alleen lezen.
Bron "DB2" betekent: Forever DB2 via `tools/gamedata.py`, build 1.60.1.71346, gemeten op 12 dec 2026.
Gestopt op verzoek van de coordinator (limiet). Wat ik niet meer kon nakijken staat onderaan.

## FOUT

Geen harde fout gevonden in wat ik heb nagekeken.

## TWIJFEL

**T1. Locales/enUS.lua:5600 (FWADV_HUN_1): er ontbreken spells**
- Oud: "Your bow, gun or crossbow is your main weapon: <S:75>, <S:3044>, <S:19434> and <S:2643> need one. A thrown weapon does not work for them."
- Waarom (GEMETEN, DB2 SpellEquippedItems): Serpent Sting 1978, Concussive Shot 5116, Scatter Shot 19503 en Sniper Shot 1310687 hebben ook EquippedItemSubclass 262156. Dat masker is boog, geweer en kruisboog, zonder thrown. De zin klopt dus wel, maar hij is onvolledig: een speler kan denken dat Serpent Sting zonder ranged wapen werkt.
- Nieuw: "Your bow, gun or crossbow is your main weapon: <S:75>, <S:3044>, <S:1978>, <S:19434>, <S:2643> and your other shots need one. A thrown weapon does not work for them."

**T2. Locales/enUS.lua:5607 (FWADV_HUN_8): heeft Strider Kick een melee-wapen nodig?**
- Oud: "<S:2973> and <S:1495> hit with it, and so does <S:1317257> (a talent, level 30 at the earliest)."
- Waarom: GEMETEN in DB2 is dat Strider Kick 1317257 geen rij heeft in SpellEquippedItems. Raptor Strike, Mongoose Bite en Disengage hebben die rij wel, met het melee-masker 173555. Maar een lege zoekuitkomst bewijst niets. AFGELEID: misschien werkt hij ook zonder melee-wapen, en dan is het de vraag met welk wapen hij slaat.
- Nieuw: houd de zin zoals hij is, tot een test in het spel. Test: zonder melee-wapen in je main hand Strider Kick op een vijand gebruiken. Werkt hij dan niet, dan klopt de zin. Werkt hij wel, schrijf dan: "<S:2973> and <S:1495> hit with it; <S:1317257> (a talent, level 30 at the earliest) does weapon damage too."

**T3. Modules/ForeverHowToPlay.lua:226-243 ("What comes later"): Volley ontbreekt**
- Oud: in deze lijst staan alle trainer-spells, behalve Volley.
- Waarom: GEMETEN in ForeverTrainerData.lua is dat de trainer Volley leert op level 40. Hij staat ook in toBlockD van ForeverBlock_Hunter.lua:68. In de klassetekst wordt hij nergens genoemd. Dit is een gat, geen foute zin.
- Nieuw (de werking van Volley heb ik NIET gemeten, dus alleen level en plek): "- 40: Volley (block D) from the trainer."

**T4. Modules/ForeverBuffs.lua:62-64 (hunterAspect) met PickChoice (200-213): de knop kan Aspect of the Cheetah aanbieden**
- Oud (code): `choice = { "Aspect of the Hawk", "Aspect of the Monkey", "Aspect of the Cheetah", "Aspect of the Pack", "Aspect of the Wild", "Aspect of the Beast" }`. PickChoice neemt eerst het aspect dat je het laatst gebruikte.
- Waarom (AFGELEID uit de code): stel dat je het laatst Cheetah gebruikte, om te reizen, en daarna heb je geen aspect meer. Dan biedt de buff-knop Cheetah weer aan. Volgens de tekst op ForeverHowToPlay.lua:233 en 241 geeft Cheetah (en Pack) bij elke klap 4 seconden daze. Dat is slecht advies vlak voor een gevecht. Of dit in het spel echt zo uitkomt, is niet getest.
- Nieuw: dit is geen tekstwijziging maar code-advies. Haal Cheetah en Pack uit `choice`, of tel ze nooit als "last".

**T5. Modules/ForeverBlock_Hunter.lua:90 (keys12 E, why): "stop a cast"**
- Oud: "stop a cast: Scatter Shot, or your pet's Intimidation".
- Waarom: GEMETEN zijn de duren (Scatter Shot 4 s confuse, Intimidation 3 s stun). AFGELEID: een vijand die confused of stunned is, stopt met casten. Dat Scatter Shot een cast echt afbreekt, heb ik niet gemeten. Waarschijnlijk is het goed. Lage twijfel.
- Nieuw: alleen nodig als een test laat zien dat het niet werkt: "crowd control: Scatter Shot, or your pet's Intimidation".

## Aanvulling (geen fout)

**ForeverHowToPlay.lua:902 (SV): Strider Kick**
- GEMETEN in DB2: Strider Kick zet de gedeelde categorie 2 op 8 seconden. Na Aimed Shot zelf is dat 6 seconden.
- De zin "it shares a cooldown with Aimed Shot and Multi-Shot" klopt. Je kunt hem uitbreiden:
- Nieuw: "Strider Kick (from 30) every time it is ready; it shares a cooldown with Aimed Shot and Multi-Shot, and after it both wait 8 seconds."

## Goed bevonden

**GEMETEN (DB2 en ForeverTrainerData.lua, 12 dec)**
- **Levels:** alle trainer-levels in de klassetekst en in de rol-teksten BM/MM/SV (846-916) kloppen met ForeverTrainerData.lua.
- **Getallen:** alle cooldowns, duren, kosten, radii en bereiken in ForeverHowToPlay.lua 204-251 en 846-916 kloppen. Voorbeelden:
  - Arcane Shot 6 s; Aimed Shot 2 s cast en 6 s cooldown; Sniper Shot 4 s cast en 15 s cooldown.
  - Traps: gedeelde categorie 411, 30 s. Frost Trap 30 s / 10 yd / 60%. Flare 30 yd / 30 s / 15 s.
  - Tame Beast 20 s en 60% basismana. Revive Pet 10 s, alle basismana, 15% health.
  - Deterrence 10 s / 5 min. Bestial Wrath 18 s / 2 min. Intimidation 3 s / 1 min. Scatter Shot 4 s / 30 s. Rapid Fire 5 min.
  - Scorpid Sting 2% / 20 s. Viper Sting 15 s cooldown en 8 s. Eagle Eye 1 min. Eyes of the Beast 2 min. Beast Lore 30 s.
  - Aspect of the Wild 45/60. Daze 4 s. Dead zone 8 yd.
- **Hotfixes van 4 dec, allebei verwerkt:**
  - Lone Wolf 415370 geeft +15%.
  - Strider Kick 1317257 zit in categorie 2, samen met Aimed Shot en Multi-Shot.
- **Gedeelde cooldown:** Summon Hawk en Arcane Shot delen categorie 1173. Dat klopt met ForeverBlock_Hunter.lua:100 en met ForeverHowToPlay.lua:856.
- **Raptor Strike:** is "on next swing" (Attributes bit 0x4).
- **Melee-wapen:** Raptor Strike en Disengage hebben het melee-masker 173555.
  - Skinning Knife 7005 (subclass 14) telt niet. Visstok 6256/12225 (subclass 20) telt niet.
  - Dat klopt met ForeverHowToPlay.lua:205 en 246.
- **Ranged:** thrown telt niet als ranged-wapen (masker 262156). Sniper Shot 1310687 heeft ook 262156. Dat klopt met ForeverDirection.lua:249.
- **Ammo:** betere ammo op level 10, 25 en 40, en 200 in een stack (enUS:5603).
- **Wapens en pantser:** geen maces (enUS:5605, ForeverDirection.lua:250-253). Mail vanaf 40 (ForeverDirection.lua:224, ForeverHowToPlay.lua:240).
- **Namen:** Careful Aim 1223984 en Bestial Swiftness 19596 bestaan onder die naam in DB2.

**AFGELEID**
- **Toetsen:** in de teksten staan de oude `cls.keys`. LiveKeys/KeyMap (ForeverHowToPlay.lua 1405-1597) zet die om. Een toets in oude stijl is dus geen fout.
- **Deterrence-macro (enUS FMAC DETERRENCE):** Deterrence heeft geen GCD, dus Deterrence plus Monkey in één druk kan werken. De GCD van Monkey heb ik niet gemeten.
- **Quiver-bonus:** volgens Robs regel alleen met boog of kruisboog. enUS:5603 en enUS:6655 (FWIW_REAGENTS_B) zeggen dat ook.
- **Dode pet (ForeverBuffs.lua 129-198 en 727-739):** de logica klopt met wat Rob meldde. Een dode pet wordt onthouden, dan krijg je Revive Pet in plaats van Call Pet, en een levende pet wist het weer. Of het in het spel werkt, is nog niet getest.

## FOUT 0 / TWIJFEL 5

## NIET nagekeken

**Bestanden en onderdelen**
- **Beste potion op Ctrl-Z:** alleen gezien dat KeyBlock.lua:92/110 hem als vaste potion-plek heeft. De keuze-logica heb ik niet gelezen.
- **Pet-regel:** ForeverPet.lua 62-71 en 369-396, plus de teksten FDONOW_PET_* (enUS ca. 8482-8487) en de plan-logica (teach / trainer / tame).
- **Ras-teksten:** enUS FRACE_*_HUN.
- **ForeverTalentNext.lua HUNTER:** de volgorde en de talent-levels zijn niet gemeten.
- **ForeverMainStats.lua HUNTER (35-36, 88-91):** alleen gelezen. De stat-keuze (Agility/Spirit, Careful Aim geeft Agility/Intellect, SV Agility/Strength) is tactiek uit eerder onderzoek. Die heb ik niet opnieuw gecontroleerd.
- **Volley:** wat Volley doet (DB2) heb ik niet gemeten.

**Spelregels die niet in DB2 staan (serverregels)**
- Een pet krijgt 25% XP, en niets van quests.
- Auto Shot schiet pas na ongeveer 0,5 s stilstaan.
- Welke spells de pet-quests en "Training the Beast" geven.
- Dismiss Pet maakt de pet minder blij.
- Je kunt één Fire-trap en één Frost-trap tegelijk hebben.
- Er kan één Sting per vijand op staan.
- Een hawk blijft 18 s, en er zijn er hooguit 2.
- Bestial Swiftness geeft 30%.
- Talent-levels: Summon Hawk 25, Strider Kick 30, Sniper Shot 40, Lone Wolf 20, Counterattack 25/30, Careful Aim.
- Eagle Eye werkt alleen buiten.
- Zet LiveKeys losse toetsnamen in lopende tekst om (bijvoorbeeld "Mend Pet on F2" op 230 en 248)?
- Hoeveel GCD Aspect of the Monkey 13163 heeft.
