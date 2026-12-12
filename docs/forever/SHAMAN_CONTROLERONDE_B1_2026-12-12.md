# Shaman-controleronde Forever, ronde B (onafhankelijk), stuk 1

**Wat:** Ik heb de Shaman-tekst in `Modules/ForeverHowToPlay.lua` gecontroleerd. Dat is het classblok (r.379-428) en het rollenblok Elemental, Enhancement en Restoration (r.920-988). Ik heb niets aan de code veranderd.

**Bronnen:**
- Blizzard DB2-tabellen van WoW Forever, build **1.60.1.71346** (wago.tools). Die heb ik opgehaald via `tools/gamedata.py`, met de voordeur `_probe.py`, op 12 dec 2026. Gebruikte tabellen: SpellName, Spell, SpellMisc, SpellCooldowns, SpellCategories, SpellDuration, SpellCastTimes, TraitNode, TraitNodeEntry, TraitDefinition, TraitCond, TraitNodeGroup, TraitDefinitionEffectPoints, CurvePoint en ItemSparse.
- De eigen data van MH: `Modules/ForeverTrainerData.lua` (SHAMAN, r.993-1159), `Modules/ForeverClassQuests.lua`, `Modules/ForeverBlock_Shaman.lua` en `Modules/ForeverTalentNext.lua` (r.40-159).
- Rekenregel voor het talentlevel: TraitCond.SpentAmountRequired + 10.

**Telling: FOUT 2, TWIJFEL 6**

---

## FOUT 1: Elemental, de regel "50:" noemt Earth Shock

- **Waar:** `Modules/ForeverHowToPlay.lua:937`
- **Oude tekst:** `- 50: stronger ranks of Lightning Bolt, Chain Lightning, Earth Shock, Flame Shock, Fire Nova and Searing Totem; nothing new for this role.`
- **Waarom:**
  - GEMETEN (ForeverTrainerData.lua r.995, 998, 1010, 1035, 1074, 1115, 1152): Earth Shock krijgt een nieuwe rank op level 4, 8, 14, 24, 36, 48 en 60. Tussen 50 en 59 komt er dus geen rank.
  - GEMETEN (dezelfde tabel): de andere spells in deze regel krijgen wél een rank tussen 50 en 59. Lightning Bolt op 50 en 56, Chain Lightning op 56, Flame Shock op 52, Fire Nova op 52 en Searing Totem op 50.
  - Dit heb ik niet apart in de DB2-tabel SkillLineAbility nagemeten. De bron is de trainertabel van MH zelf.
- **Voorstel:** `- 50: stronger ranks of Lightning Bolt, Chain Lightning, Flame Shock, Fire Nova and Searing Totem; nothing new for this role.`

## FOUT 2: Enhancement, de regel "50:" noemt Earth Shock

- **Waar:** `Modules/ForeverHowToPlay.lua:960`
- **Oude tekst:** `- 50: stronger ranks of Windfury Weapon, Rockbiter Weapon, Earth Shock, Lightning Bolt and Strength of Earth Totem; nothing new for this role.`
- **Waarom:**
  - GEMETEN: Earth Shock heeft geen rank tussen 50 en 59, zie FOUT 1.
  - GEMETEN (ForeverTrainerData.lua): de rest klopt wel. Windfury Weapon op 50, Rockbiter Weapon op 54, Lightning Bolt op 50 en 56, Strength of Earth Totem op 52.
- **Voorstel:** `- 50: stronger ranks of Windfury Weapon, Rockbiter Weapon, Lightning Bolt and Strength of Earth Totem; nothing new for this role.`

---

## TWIJFEL a: Windfury Weapon en Windfury Totem werken "sinds 12 Nov" samen

- **Waar:** `Modules/ForeverHowToPlay.lua:389`. Dit hangt samen met r.414.
- **Oude tekst:**
  - r.389: `Since 12 Nov, Windfury Weapon and Windfury Totem (32, on the totem bar, needs the Air Totem) work together (Blizzard).`
  - r.414: `... but it does not work together with Windfury Totem (32), which the guides prefer.`
- **Waarom:**
  - GEMETEN (ForeverTrainerData r.1068): Windfury Totem komt op level 32.
  - NIET GEMETEN: de wijziging van 12 november. Ik heb geen gedateerde Blizzard-bron gezien. In de DB2-teksten kun je niet zien of twee weapon buffs samen werken.
  - AFGELEID: r.414 zegt dat Flametongue Totem niet samenwerkt met Windfury Totem. Als Blizzard de regel voor Windfury heeft veranderd, kan dat ook voor Flametongue Totem gelden. Beide zinnen hangen dus aan dezelfde wijziging, en die is niet gemeten.
- **Voorstel:** De zin houden, maar alleen met een bron erbij (de link naar de hotfixpagina van Blizzard, met datum). Is er geen bron, dan de zin weglaten: `Windfury Totem comes at 32 (on the totem bar, needs the Air Totem).` Laat r.414 daarna opnieuw nameten.

## TWIJFEL b: Call of the Elements "kost de mana van alle totems"

- **Waar:** `Modules/ForeverHowToPlay.lua:387`
- **Oude tekst:** `It has a 3-second cast and costs the mana of all the totems it places.`
- **Waarom:**
  - GEMETEN (DB2 SpellCastTimes en de spelltekst van 66842/66843/66844): een cast van 3 seconden, en "places up to 4 totems".
  - NIET GEMETEN: de mana. Die staat niet in de beschrijving van de spell. Het is aannemelijk, maar niet bewezen.
- **Voorstel:** `It has a 3-second cast.` Of de manaregel houden zodra iemand hem in het spel heeft gezien.

## TWIJFEL c: Lightning Bolt "zet de swing timer terug"

- **Waar:** `Modules/ForeverHowToPlay.lua:963`
- **Oude tekst:** `- Lightning Bolt with fewer than 5 stacks of Maelstrom Weapon. It resets your swing timer.`
- **Waarom:**
  - GEMETEN (Trait-tabellen + spelltekst): Maelstrom Weapon heeft 5 stacks van 20% per stack. Met 5 stacks is Lightning Bolt instant en gratis. Het werkt alleen voor Lightning Bolt, met +15% schade per stack.
  - NIET GEMETEN: dat Lightning Bolt de swing timer terugzet. In DB2 kon ik dat niet vinden. Een **swing timer** is de klok tot je volgende gewone wapenslag.
- **Voorstel:** `- Lightning Bolt with fewer than 5 stacks of Maelstrom Weapon. You stand still to cast it and lose weapon hits. The stacks only work for Lightning Bolt (faster, cheaper and stronger): not heals, not Chain Lightning.` Of de swing-timerzin houden als die in het spel getest is.

## TWIJFEL d: "Een Shaman kan geen curse weghalen"

- **Waar:** `Modules/ForeverHowToPlay.lua:967` en `:987`
- **Oude tekst:**
  - r.967: `A Shaman can remove Poison and Disease, but no curses and no magic.`
  - r.987: `- Trying to remove a curse. A Shaman cannot; only Poison (**Shift-C**) and Disease (**Shift-V**).`
- **Waarom:**
  - GEMETEN (ForeverTrainerData): er zijn Cure Poison (16) en Cure Disease (22). Er is geen trainer-spell tegen curses.
  - GEZIEN in `ForeverBlock_Shaman.lua`: daar staat **Shatter Curse** in block D. Ik heb niet nagemeten wat die spell is. Hij kan van een race komen, of van een perk.
  - AFGELEID: als een Shaman met Shatter Curse een curse kan weghalen, is "A Shaman cannot" te stellig.
- **Voorstel:** Eerst Shatter Curse meten: wat de spell doet, en wie hem krijgt. Is het geen eigen class-spell, dan: `A Shaman's own spells remove Poison and Disease, not curses and not magic.`

## TWIJFEL e: Stormstrike "25 op zijn vroegst"

- **Waar:** `Modules/ForeverHowToPlay.lua:391`, `:419`, `:944`, `:948`, `:950`, `:957`
- **Oude tekst (bijvoorbeeld):** `Stormstrike is a talent, 25 at the earliest`
- **Waarom:**
  - GEMETEN (TraitCond): de rij van Stormstrike in de talentboom gaat open bij 15 gespendeerde punten, dus op level 25.
  - GEZIEN in `ForeverTalentNext.lua`: daar staat de open notitie "Stormstrike 17364 (SpellLevels 40, untouched from Classic Era; guides 25)".
  - Die SpellLevels-waarde van 40 heb ik in deze ronde niet zelf nagemeten.
  - AFGELEID: als SpellLevels echt 40 is, kan een speler het talent op 25 kiezen terwijl de spell pas op 40 werkt. Dan klopt "Stormstrike on 1 from 25" niet.
- **Voorstel:** Eén meting doen: `run gamedata db2 SpellLevels SpellID=17364 --game forever`. Dat liefst samen met een test in het spel op level 25-39. Is het 40, dan overal `40` in plaats van `25`, en Lightning Bolt blijft tot 40 op toets 1.

## TWIJFEL f: "een perk kan ze tot 5 levels eerder brengen"

- **Waar:** `Modules/ForeverHowToPlay.lua:933`, `:956`, `:978`
- **Oude tekst:** `Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.`
- **Waarom:**
  - GEMETEN: de levels in de tekst zijn de vroegste levels volgens de rijpoorten (TraitCond + 10).
  - NIET GEMETEN: dat een perk dit tot 5 levels eerder maakt. Ik heb geen perk gevonden die talentpunten eerder geeft.
  - AFGELEID: als dat niet waar is, gaat een speler zoeken naar iets dat er niet is.
- **Voorstel:** Houden als de perk aantoonbaar bestaat, met de naam erbij. Anders: `Talent levels here are the earliest.`

---

## Nagemeten en goed

Alles hieronder is GEMETEN in DB2 Forever 1.60.1.71346, of in de trainer- en questdata van MH.

- **Levels van spells** (ForeverTrainerData):
  - Rockbiter 1, Earth Shock 4, Earthbind 6, Stoneclaw 8, Lightning Shield 8;
  - Flame Shock, Flametongue Weapon en Strength of Earth 10;
  - Fire Nova, Purge en Ancestral Spirit 12; Cure Poison 16; Tremor 18;
  - Ghost Wolf, Frost Shock, Lesser Healing Wave, Call of the Elements, Frostbrand en Totemic Recall 20;
  - Cure Disease, Totemic Call, Poison Cleansing en Water Breathing 22;
  - Frost Resistance 24; Far Sight, Magma en Mana Spring 26;
  - Fire Resistance, Flametongue Totem en Water Walking 28;
  - Astral Recall, Call of the Ancestors, Grounding, Nature Resistance, Reincarnation en Windfury Weapon 30;
  - Chain Lightning en Windfury Totem 32; Sentry 34; Windwall 36;
  - Disease Cleansing en Mana Tide rank 2 op 38;
  - Chain Heal, Call of the Spirits en Mail 40; Grace of Air 42.
- **Restoration, regel 50 (r.982):** Riptide 50, Chain Heal 54, Healing Wave 56, Lesser Healing Wave 52, Mana Tide 58 en Healing Stream 50. Klopt.
- **Totems uit een quest:** Stoneskin, Searing en Healing Stream komen uit een quest (rank 2 vraagt om de rank uit die quest).
- **Totem-items:** de items voor Earth, Fire, Water en Air (5175-5178) hebben SellPrice 0. "A vendor does not buy it" klopt.
- **Ghost Wolf:** 3 seconden cast, alleen buiten.
- **Calls:** 3 seconden cast, tot 4 totems.
- **Astral Recall:** 10 seconden cast, cooldown 15 minuten, andere categorie dan de Hearthstone (511 tegen 89).
- **Langere effecten:**
  - Far Sight duurt 60 seconden.
  - Water Breathing en Water Walking duren 10 minuten. Schade stopt Water Walking.
  - Cleansing-totems: 5 minuten, elke 5 seconden.
  - Weapon buffs duren 60 minuten.
  - Frostbrand: 25% trager, 8 seconden.
- **Cooldowns:**
  - Earthbind 15 seconden, Stoneclaw 30 seconden.
  - De shocks delen 6 seconden (categorie 19).
  - Chain Lightning 6 seconden.
- **Reincarnation:** cooldown 1 uur, 20% health en mana.
- **Totems die iets speciaals doen:**
  - Grounding vangt één spell, geen gebiedsspells.
  - Fire Nova raakt vijanden bij je Fire-totem.
  - Totemic Call haalt je totems naar je toe. Totemic Recall geeft een kwart van de mana terug.
  - Tremor werkt tegen Fear, Charm en Sleep.
  - Frost Resistance Totem werkt voor "party and raid members".
  - Flametongue Totem werkt op de main hand.
  - Sentry: rechtsklik op de buff, en hij waarschuwt bij een aanval.
  - Windwall werkt tegen schade van afstand.
- **Talentlevels** (TraitCond + 10):
  - Enhancement: Mental Dexterity 15, Shamanistic Focus 20, Stormstrike / Flurry / Improved Ghost Wolf 25, Improved Stormstrike / Spirit Weapons 30, Maelstrom 35, Rage of the Farseer 40.
  - Elemental: Convection / Concussion 10, Elemental Focus 20, Earthbound 25, Call of Thunder / Lightning Overload 30, Elemental Fury 35, Lightning Mastery 40.
  - Restoration: Improved Healing Wave / Tidal Focus 10, Water Shield 20, Mana Tide 25, Nature's Swiftness / Healing Way 30, Purification 35, Riptide 40.
- **Waarden van talents:**
  - Spirit Weapons: 30% minder threat, of 30% meer met Rockbiter.
  - Shamanistic Focus: 45% goedkoper.
  - Improved Ghost Wolf: -1 seconde en -3 seconden, dus instant met 2 punten, en ook binnen.
  - Rage of the Farseer: 30% sneller, 25 seconden, cooldown 3 minuten.
  - Stormstrike: cooldown 8 seconden; maakt de volgende Lightning Bolt, Chain Lightning of Earth Shock sterker.
  - Call of Thunder: 50% minder mana.
  - Lightning Mastery: 0,5 seconde sneller, Chain Lightning zonder cooldown, 15 seconden, cooldown 2 minuten.
  - Earthbound: 5 seconden vast, alleen bij het neerzetten.
  - Riptide: alleen heal over time, 15 seconden, Chain Heal +25%, cooldown 12 seconden.
  - Water Shield: 2% per bol, 10 minuten, één elementshield tegelijk.
  - Mana Tide: cooldown 5 minuten.
  - Nature's Swiftness: cooldown 3 minuten, voor spells met minder dan 10 seconden cast.
- **Toetsen** (ForeverBlock_Shaman) en **class quests** (ForeverClassQuests): kloppen met de tekst.

## Niet nagemeten (open)

- Water Shield heeft 3 bollen, en geeft mana terug "bij een treffer of een crit van je spell". De 2% en 10 minuten zijn wél gemeten.
- De reagents: Shiny Fish Scales voor Water Breathing, Fish Oil voor Water Walking, en een Ankh voor Reincarnation. Ook niet de bewering dat je de Ankh ook nodig hebt met de perk Reagent Economy (spelersbericht).
- Far Sight: "je kunt niet bewegen".
- "Eén weapon buff tegelijk" (r.389).
- Fire Resistance Totem en Nature Resistance Totem ook voor de raid. Dat is AFGELEID van Frost Resistance Totem.
- Flame Shock duurt 12 seconden (r.950, "will live 12 more seconds").
- Riptide "you need Healing Way first" (r.981): de pijl in de talentboom heb ik niet gemeten.
- Dwarves kunnen Shaman zijn in Forever (r.381).
- Shatter Curse (zie TWIJFEL d) en de SpellLevels van Stormstrike (zie TWIJFEL e).
- De meningen uit guides ("one guide calls it weaker", "almost never worth using", "slow two-handed weapon", "the guides level as Enhancement"). Dit zijn meningen, geen speldata.
