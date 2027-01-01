local _, ns = ...

--[[
	ForeverHowToPlay.lua — "How you play" for WoW Forever.

	Rob, 6 Nov 2026: "doe b en dan a" (b = drop the dead "How you play" step from the key-block guide on Forever, a = put
	the How to play draft in the addon). The text is docs/forever/HOW_TO_PLAY_CONCEPT_2026-11-06.md (written by mh-writer,
	checked by mh-research against DB2 1.60.1.70790 and Blizzard's class deep dives), with the notes for Rob left out.
	All nine classes are written. Druid, Paladin, Mage and Hunter came first; Warrior, Rogue, Priest, Shaman and Warlock
	followed the same night (Rob: "Ja, schrijf ze"), written by mh-writer from docs/forever/FOREVER_<CLASS>_2026-11-06.md
	and the key tables, then fact-checked by mh-research (DB2 1.60.1.70790, Blizzard's deep dives). A class without a
	text (none today) gets an honest "not written yet" line. The window shows only this character's class.

	English here; other languages in Locales/ForeverHowToPlay_<code>.lua (7 Nov 2026). The keys named here are the ones the
	ForeverBlock_<Class>.lua tables use on 6 Nov 2026 — change a table, change its line here too.

	It takes the retail names ns.ShowPlayCardWindow / ns.TogglePlayCardWindow, because PlayCardWindow.lua is not loaded on
	Forever: the key block's step 4 and /mh play then open this window.
]]

if not ns.IS_FOREVER then
	return
end

local COMMON = {
	{ "Before you start", [[
- The keys assume MH's key block is placed: /mh block, then steps 1 and 2.
- **Spell ranks.** Most spells come in ranks: Rank 1, Rank 2, and so on. A higher rank is the same spell, only stronger. You buy new ranks from your class trainer as you level up. You do not need to swap anything: MH's keys cast a spell by its name, and the game uses the highest rank you know.
- **A key with nothing on it yet** keeps its place. It fills up when you learn the spell. If a new spell does not show up, open the key block (/mh block) and press **Update (add new spells)**.
- **Talent spells** get a key too. If you never pick that talent, the key stays empty. That is fine.
- **Mana** is the blue bar under your health. Most spells cost mana. When it is empty, you cannot cast. Your mana only comes back by itself when you have not spent mana for about 5 seconds. So when you are low, attack for a while with something that costs no mana: a wand (Mage, Priest, Warlock), Auto Shot and your pet (Hunter), or your weapon.
- **Cooldown** = the wait before you can press a spell again.
- Fixed keys, the same for every class: **T** = potion, **Shift-T** = healthstone, **G** = trinket.
- **Healing potions:** in Forever you can make them with **First Aid**, not only bandages. The First Aid trainer teaches the first recipes; the bigger ones come from manuals (a drop, a quest or a vendor).]] },
	{ "Camping", [[
- **Camping** is not a profession. Every profession can make one **camp feature**. Cooking makes the fire.
- **Start** with the quest **The Great Outdoors**, in every starting zone.
- **1. The fire.** With Cooking, make a **Basic Campfire Kit**: 1 Simple Wood, with **Flint and Tinder** as a tool (you keep it). Use the kit outdoors, not in combat. The fire has room for 3 features (Journeyman Campfire 5, Expert Campfire 10). Cooldown: 5 minutes.
- **2. A feature.** Make it with your profession. You need skill 20 to place it. Place it near the fire. The item is used up.
- **3. Sit down** near the fire. You get **Welcoming Campfire** for 60 seconds. You may craft, but do not walk. Then you get **Camp Benefits** for 1 hour, with one line per feature.
- **Rules:** all features share a cooldown of 1 hour. Each kind of feature only once per camp.
- **Clashes:** while you have the class buff named below, that camp buff gives nothing. It stays on you and works again when the class buff ends. Most camp buffs grow with your level.
- Skinning: **Camp Chair** = critical strike chance. Clashes with Moonkin Aura and Leader of the Pack.
- Blacksmithing: **Sharpening Wheel** = Strength. Clashes with Strength of Earth Totem.
- Herbalism: **Incense Candle** = Intellect. Clashes with Arcane Intellect.
- Alchemy: **Mana Well** = mana every 5 seconds. Clashes with Blessing of Wisdom.
- Mining: **Lodestone** = melee attack power. Clashes with Blessing of Might.
- Fishing: **Fish Bowl** = all stats. Clashes with Blessing of Kings.
- First Aid: **First Aid Kit** = Stamina. Clashes with Power Word: Fortitude.
- Tailoring: **Faction Banner** = Spirit, for your own faction only. Clashes with Divine Spirit.
- Enchanting: **Enchanted Lute** = armor, all stats and resistances. Clashes with Mark of the Wild.
- Leatherworking: **Camp Tent** = rest 30 seconds near it for extra rested XP, once per hour.
- Engineering: **Reagent Bot** = no buff, it sells reagents.
- **/mh camp** shows what MH can read of your camp buffs.]] },
	{ "Legacy Points", [[
- **Legacy Points** are earned by your whole account: 65 challenges, 1 point each. Each character spends its own points, up to 16 for now.
- **How you earn them:** a class reaching 25, 45 and 60 for the first time. Alchemy, Blacksmithing, Enchanting, Engineering, Leatherworking and Tailoring at 150, 225 and 300. A few more for PvP, dungeons, raids and exploring.
- Gathering professions, Cooking, First Aid and Fishing give no points.
- The window opens with your first point. For most players that is at level 25.
- **Spending:** press the **Legacy** button in the menu bar. There are three trees: **Professions**, **Adventure** and **Resourcefulness**. Each rank costs 1 point.
- **Column 2** opens after 5 points in that tree, **column 3** after 10.
- **Undo:** at your class trainer, all perks at once. The trainer shows the price. Do you have Talented? Then unlearn your class talents first.
- **Rewards** at 15, 25, 40 and 55 earned points (earned, not spent). Pick them up from **Innkeeper Wiley** in Ratchet.
- **Example, leveling:** **Well Rested** (rested XP builds up faster), then **Talented** (needs Well Rested): talent points up to 5 levels earlier, never more than 51 in total.
- **Example, professions:** **Working Overtime** (more skill-ups) and **Bountiful Harvest** (Scarce materials more often from Mining, Herbalism and Skinning).
- **Dedicated Study** is a button, not a passive perk: a 25-second cast, then 23 hours wait. It raises your lowest tradeskill by 1.
- **/mh legacy** shows how many points MH can read.]] },
	-- 21 Nov 2026 (Rob: "welke talentpunten ... ook bij andere"; GO "Ja, voeg dat maar toe"). Blizzard: Dual Spec at 40 and
	-- "the price climbs quickly and only decreases once per week". GEMETEN DB2 1.60.1.71037: spells 63624/63644/63645,
	-- GlobalStrings TALENT_SPEC_SECONDARY "Secondary Talents", switch cast 5 s (SpellMisc → SpellCastTimes 6 = 5000 ms).
	-- Players: 50 gold (Wowhead news 11 Nov), respec 1, 5, 10 gold (timesaver.gg 16 Nov, realmfirst.net 17 Nov).
	-- 4 Dec 2026 (A+B in the role-button round: the 5 and 10 steps are contested; Sparring, vaste ja "fout + advies"):
	-- only "starts at 1 gold and gets more expensive each time" in the text.
	-- 27 Nov 2026 (Rob via Sparring 27-11: "Ja en ja"): the bars line. PLAYER REPORTS only (forums 20 + 26 Nov, US and
	-- EU; docs/API_WATCH.md 27 Nov), not measured by us, hence "can". Same warning in Do this now (FDONOW_DUALSPEC_BARS).
	{ "Talents: reset and Dual Spec", [[
- **Reset your talents** at your class trainer: talk to them and pick the talent option. Then spend your points again. It starts at 1 gold and gets more expensive each time. Blizzard says the price climbs quickly and goes down once a week.
- **Dual Spec:** from level 40 your class trainer sells a second set of talents. In the game it is called **Secondary Talents**. Players say it costs 50 gold; Blizzard gave no price.
- **Switching** between your two sets takes 5 seconds and does not work in a fight.
- **Your bars after a switch:** players report that switching can change your action bars: the game can put spells on them, over your own buttons and macros. MH has not seen this in the game itself. Check your bars after your first switch.
- **Why:** level with one set and tank or heal with the other. A Paladin levels as Retribution and tanks as Protection, a Druid levels as a cat and heals as Restoration.]] },
}

-- 1 Dec 2026 (Bouwchat 01-12 (4), Rob's go for the Forever beginner questions via Sparring): gaps filled in the
-- Warlock, Paladin, Mage and Priest blocks and the COMMON mana line, from C:\Users\RobHu\Tools\verhuizing\
-- GATEN_WL_PAL_2026-12-01.md and GATEN_MAGE_PRIEST_2026-12-01.md (DB2 wowf 1.60.1.71139, Wowhead Forever tooltips,
-- Blizzard Forever hotfixes 9/13/25 Nov, Blizzard deep dives). Left out on purpose (sources differ or not measured):
-- Warhorse riding at 40, where the Tome/Codex drop, who teaches Teleport: Dalaran, BoP "not on the tank", frost-immune
-- mob names, rank-1 Frostbolt and Frostbite. Soul bag levels and the reagent slot = guides only, hence "the guides say".
-- Same day, Warrior/Rogue + COMMON First Aid potions, from GATEN_WAR_ROGUE_2026-12-01.md (same folder). Fixed: Stealth
-- "half speed" was only rank 1 (DB2 1784-1787: -50/-40/-35/-30%). Left out: Redirect (in client data, not proven
-- learnable), tank weapon speed (3 guides, 3 answers), "fight yellow/green" (no source). Guides differ = said so.
-- Same day, Shaman/Druid from GATEN_SHAM_DRUID_2026-12-01.md. Left out: Earth Shock rank 1 as interrupt (needs Rob's
-- macro test), Flametongue/Windfury Totem stacking (guides only), Int/Natural Shapeshifter (guides differ), Polymorph
-- in "a form frees you" (the spell text names it, but whether you can shift while sheeped is not measured).
local CLASSES = {
	DRUID = {
		{ "What it does", [[
The Druid can change shape. As a normal caster it throws spells and heals. Later it can turn into a bear or a cat, to fight up close. The bear has a taunt (Growl), so it is the shape for tanking.
A **form** is one of those shapes. In a form, many of your keys do something else. MH's keys switch by themselves: the same key is one spell as a caster and another spell as a bear.]] },
		{ "Levels 1-10: your buttons", [[
- **1** = Wrath (level 1): your main attack spell.
- **2** = Moonfire (4): damage, then more damage over a few seconds.
- **C** = Healing Touch (1): your big heal.
- **F4** = Rejuvenation (4): a heal that heals you a little at a time.
- **Shift-X** = Mark of the Wild (1): a buff. A **buff** is a good effect on you or a friend. Put it on before a fight.
- **Shift-Z** = Thorns (6): another buff.
- **V** = Entangling Roots (8): holds an enemy in place.
- **X** = Nature's Grasp (10).
- **Shift-E** = your race spell (Shadowmeld for a Night Elf, War Stomp for a Tauren, Walk on Air for a Skyborne).
- **Level 10, Bear Form** (from a quest, with Maul and Growl): **Ctrl-1** turns you into a bear. As a bear: **1** = Maul, **F** = Growl. Buy Demoralizing Roar (**Shift-2**) at your trainer.
- **A buff from Bear, Cat or Travel Form**: first switch on "Mouseover on the key block" (Keys & macros → Switches). Then, outside a fight, put your mouse on a friend and press **Shift-X** or **Shift-Z**: you leave the form and your friend gets the buff. Take your mouse off your friend, wait about two seconds and press the key again (within 20 seconds): you are back in your form. That costs mana again: a lot for Bear and Cat Form, less for Travel Form.]] },
		{ "Simple order (caster)", [[
Mark of the Wild (Shift-X) and Thorns (Shift-Z, from 6) on before a fight. Moonfire (2) first, then Wrath (1) until the enemy is dead. Low on health? Rejuvenation (F4) or Healing Touch (C).]] },
		{ "What comes later", [[
- 10: Teleport: Moonglade, from a quest: you learn it the moment you accept the quest Moonglade (on the way to Bear Form; Skyborne: after Child of Nature). It goes on your own Alt keys (block D). It is one way: back with your Hearthstone, or with the druid flight master in Nighthaven.
- 12: Regrowth on F2 (quick heal). Revive on F3: brings a dead friend back, outside a fight only.
- 16: Aquatic Form (from a quest) on R while you swim. 18: Faerie Fire on 5 (works in most forms, but not in Travel or Aquatic Form), Hibernate on Shift-Q.
- 20: Cat Form (from a quest) on Ctrl-2, with Claw, Rip and Prowl; Shred you buy at your trainer. Feral Charge on E (a talent, 20 at the earliest). Starfire on 3. In a fight, F3 becomes Rebirth: it needs a seed (Maple Seed at first) and has a 30-minute cooldown.
- 22: Soothe Animal on Shift-F, as a caster: for 15 seconds a beast only notices you when you come 10 yards closer than normal, so you can slip past it (rank 1 up to level 40, later ranks higher). 32: Track Humanoids (block D): you switch it on in Cat Form, and it shows the humanoids near you on your minimap; only one kind of tracking works at a time.
- Cat Form is not faster by itself. The talent Feral Swiftness (15 at the earliest) makes it 15% or 30% faster. Dash (R in Cat Form, from 26): 50% faster for 15 seconds.
- 30: Travel Form on R (40% faster, outdoors only; the guides say you can pick herbs without leaving it), Tranquility on Q. 40: Dire Bear Form (replaces Bear Form on Ctrl-1), Innervate on F1.
- 44: Barkskin on Z, in every form.]] },
		{ "Beginner mistakes", [[
- Pressing a heal while you are in a form. Your heals only work in your normal shape, not in Bear, Cat, Aquatic or Travel Form. Leave the form first: press the same form key again (Ctrl-1 for the bear, Ctrl-2 for the cat). Or press **C**: in Bear or Cat Form it leaves the form and puts Rejuvenation on you (on the 12 x 4 layout, from level 36 in Bear Form **C** is Frenzied Regeneration: you stay a bear).
- In Moonkin Form (a talent, level 40 at the earliest) your attack spells work, but your heals do not.
- What does work in a form: potions, Barkskin, Faerie Fire and your race spell.
- Stuck in roots or slowed? From level 10 (Bear Form), change into any form: that frees you.]] },
	},
	PALADIN = {
		{ "What it does", [[
The Paladin is a holy fighter. It hits up close, heals itself and others, and protects friends. It has no shapes and no stances, so every key always does the same thing.
A **seal** is a holy power you put on yourself. It lasts 30 seconds, and you can have only one at a time. An **aura** is a power you switch on and leave on; it helps your whole group. You can have one aura on at a time. A **blessing** is a buff you put on yourself or a friend; the long ones (Might, Wisdom, Kings) last 60 minutes, and a player can have only one blessing from you. A **buff** is a good effect.]] },
		{ "Seals and auras", [[
- **Seal of Righteousness** (1): every hit does extra holy damage. A slow weapon does more per hit.
- **Seal of the Crusader** (6, own Alt key): you swing faster, but each hit does less. Its real use is its Judgement: the enemy then takes more holy damage for 40 seconds.
- **Seal of Fury** (10): the tank seal. With a shield, every hit also gives you an absorb shield as big as the seal's Holy damage on that hit.
- **Seal of Command** (talent, level 20 at the earliest): hits sometimes do a big extra holy hit. Once you have it, key 3 casts this one instead of Seal of Righteousness.
- **Seal of Justice** (22), **Seal of Light** (30), **Seal of Wisdom** (38), all on your own Alt keys: hits sometimes stun, heal you, or give you mana.
- **Devotion Aura** (1): more armor for your group. **Retribution Aura** (16): holy damage to anything that hits your group. **Concentration Aura** (22): casters in your group get interrupted less when they are hit.
- Shadow Resistance Aura (28), Frost Resistance Aura (32) and Fire Resistance Aura (36), on your own bar: everyone in your group within 30 yards gets more resistance to that one kind of magic; they replace your other aura, so use one only in a fight that deals that kind of damage.]] },
		{ "Levels 1-10: your buttons", [[
- **3** = Seal of Righteousness (level 1): your seal.
- **C** = Holy Light (1): your big heal. Undead Paladins get it from the level-2 quest "Rediscovering the Light".
- **Ctrl-1** = Devotion Aura (1, from the trainer): turn it on and leave it on.
- **2** = Judgement (4): cooldown 10 seconds. Range only 10 yards, so get close first. It does not use up your seal. It only works while a seal is on: put your seal on first (**3**). Without one the game says "You can't do that yet".
- **Shift-Z** = Blessing of Might (4): put it on yourself.
- **1** = Holy Strike (6): your main hit, up close.
- **Z** = Divine Protection (6): for 6 seconds nothing can hurt you, but you cannot attack either. Cooldown 5 minutes.
- **E** = Hammer of Justice (8): stuns the enemy. A **stun** means the enemy cannot move or cast for a few seconds. The Paladin has no real interrupt, so this is your "stop that spell" key. Range 10 yards, cooldown 1 minute.
- **Shift-C** = Purify (8): removes one poison and one disease from a friend (not magic, not curses).
- **Q** = Lay on Hands (10): your emergency button. It heals a friend (or you) by as much as your own maximum health, but uses up all the mana you have left. Cooldown 20 minutes.
- **Shift-F** = Blessing of Protection (10): saves a friend who is in trouble. For a few seconds physical attacks cannot hurt them, but they cannot attack either. It replaces the blessing you gave them, so put that one back on afterwards.
- **F** = Seal of Fury (10): a seal for tanking. Its Judgement taunts. **Taunt** = make the enemy attack you.]] },
		{ "Simple order", [[
Devotion Aura (Ctrl-1) on, and Blessing of Might (Shift-Z) on yourself. Seal (3) before the fight. Then Judgement (2) as you run in, and Holy Strike (1) whenever it is ready. Put the seal back on when it runs out (it lasts 30 seconds). Low on health? Holy Light (C).]] },
		{ "What comes later", [[
- 12: Redemption (from a quest) on F3 (brings a dead friend back; not in a fight; costs a lot of mana). 14: Blessing of Wisdom on Shift-V.
- 18: Blessing of Freedom on R (nothing can slow you for a while). 20: Consecration on Shift-1 (hits several enemies at once), Exorcism on 5, Flash of Light on F2 (quick heal), Blessing of Kings on Shift-X.
- 30: Divine Intervention: in a fight, **F3** casts this one instead of Redemption. Careful: you die yourself. The friend you pick cannot be hurt for 3 minutes, but cannot do anything either. It costs a Symbol of Divinity; cooldown 1 hour. 34: Divine Shield on Z: 10 seconds where nothing can hurt you, and you can still fight (with half damage).
- 40: Plate Mail: then you can wear plate. Learn it at your class trainer if the game does not teach it to you by itself. Also at 40: Summon Warhorse, your own horse (60% faster), for free, from a class quest that starts at a paladin trainer in a capital city.
- 42: Cleanse replaces Purify on Shift-C. 44: Hammer of Wrath on 4 (only when the enemy is at 20% health or less).
- 52-60: the Greater Blessings, on block D: Greater Blessing of Might (52), Greater Blessing of Wisdom (54) and Greater Blessing of Kings (60). One cast blesses every player in your group or raid of the same class as your target, for 1 hour like the normal blessing, and each costs a Symbol of Kings. You need them in raids, not while levelling; your blessing keys keep the normal one.
- 60: the Charger quest chain (Human, Dwarf and Undead): a faster horse (100% instead of 60%), and since 25 Nov it also teaches Journeyman Riding (Blizzard). Did it before that? Lord Grayson Shadowbreaker in Stormwind or Danitha Morr in Bandarion Keep teaches it for free. The chain is long: three dungeons (Stratholme, Dire Maul, Scholomance; you need a group), materials and 350 gold in total (150 of it is a donation).]] },
		{ "Beginner mistakes", [[
- Pressing Exorcism (5) on a normal enemy. It only works on Undead and Demons. Turn Undead (Shift-Q, 24) works on Undead only.
- Pressing Hammer of Wrath (4) early in the fight. It only works when the enemy is almost dead (20% health or less).
- Divine Shield and Divine Protection share one cooldown, so they sit on one key (Z). These protection spells, Blessing of Protection and Templar's Bulwark give **Forbearance**: for 1 minute you cannot get any of them again. Lay on Hands does not.]] },
	},
	MAGE = {
		{ "What it does", [[
The Mage stands back and casts fire, frost and arcane magic. It keeps enemies away with spells that hold them in place or slow them. The Mage has no shapes and no stances, so every key always does the same thing.]] },
		{ "Levels 1-10: your buttons", [[
- **1** = Fireball (level 1): your main attack spell. With the Arcane Blast talent (20 at the earliest), Arcane Blast takes key 1 and Fireball moves to Ctrl-2 (unless you switched "Swap keys" off or chose the direction Fire or Frost: then Arcane Blast goes to Ctrl-2).
- **Shift-Z** = Frost Armor (1): a buff on yourself. Put it on before a fight. You can only have one armor on.
- **Shift-X** = Arcane Intellect (1): a buff for you or a friend.
- **Ctrl-3** = Shoot: your **wand** (a small magic stick that shoots by itself), once you have one. Handy when your mana is low. When you learn Frostfire Bolt, that takes Ctrl-3; put Shoot on one of your own Alt keys if you still want it.
- **2** = Frostbolt (4): frost damage. With the direction Frost (the direction button at the top of How you play), Frostbolt takes key 1 from level 4, and Fireball moves to 2.
- **5** = Fire Blast (6): instant fire hit. **Instant** = no cast time. Cooldown 8 seconds.
- **3** = Arcane Missiles (8): arcane damage.
- **Shift-Q** = Polymorph (8): takes one enemy out of the fight for a while. That kind of spell is called **CC** (crowd control). It only works on Beasts, Humanoids and Critters, on one enemy at a time. Any damage wakes it up (also your own area spells), and while it is a sheep it heals fast.
- **V** = Frost Nova (10): freezes every enemy within 10 yards around you, for up to 8 seconds. Damage can break it, also your own Blizzard (since 13 Nov). Cooldown 25 seconds.
- Conjure Water (4) and Conjure Food (6) are not on the block. They go on your own Alt keys (block D). Make water and food between fights; what you conjure is gone when you are logged out for more than 15 minutes. Right after you learn a new rank from your trainer it makes only 2 per cast; that grows by about 2 each level, up to 20. (The level-60 ranks make 10: Conjure Food comes from a book, Conjure Water from a class quest.) Conjured food never makes you **Well Fed**: for that, eat cooked food whose tooltip says well fed (not every cooked food does).]] },
		{ "Simple order", [[
Frostbolt (2) or Fireball (1) as the enemy comes in. At level 8 to 11 (Frost: to 13), then Arcane Missiles (3): more damage per second than Frostbolt or Fireball, but it does not slow the enemy and it costs more mana. Fire Blast (5) when it is ready. Enemy close to you? Frost Nova (V), step away, keep casting.]] },
		{ "What comes later", [[
- 12: Slow Fall on Shift-R (costs a Light Feather). 14: Arcane Explosion on Shift-2 (hits several enemies). 16: Flamestrike on Shift-4.
- 12: Dampen Magic, on yourself or someone in your group, for 10 minutes: magic hits (fire, frost, shadow and the like, not weapon hits) do a bit less damage, but heals on that player heal a bit less too. Handy alone against enemies that cast. 18: Amplify Magic does the opposite: more damage from magic, more healing. Both go on your own Alt keys (block D).
- 18: Remove Lesser Curse on Shift-V. 20: Blink on R (your movement spell: 20 yards in the direction you face, not where you walk; it stops at a wall; it costs a lot of mana; it also frees you from a stun or a root), Blizzard on Shift-1, Evocation on F1 (gets mana back; 8 seconds, do not move; cooldown 8 minutes), Mana Shield on Z, Fire Ward on F4. Also the teleports from 20 (Darnassus and Thunder Bluff from 30), and the portals from 40 (Darnassus and Thunder Bluff from 50): travel spells, not on the block. Alliance: Teleport: Stormwind, Teleport: Ironforge, Teleport: Darnassus, Portal: Stormwind, Portal: Ironforge, Portal: Darnassus. Horde: Teleport: Orgrimmar, Teleport: Undercity, Teleport: Thunder Bluff, Portal: Orgrimmar, Portal: Undercity, Portal: Thunder Bluff. A teleport takes only you to that city. A portal opens a gate for 1 minute: people in your group click it to come along (cooldown 1 minute). Both take 10 seconds to cast and do not work in a fight. Each teleport uses a Rune of Teleportation (10 silver), each portal a Rune of Portals (20 silver), from a reagent vendor. You learn them from the Portal Trainer in a capital, not from your class trainer: each one teaches the spells of their own city (Alliance only: Teleport: Dalaran at 50; where you learn it is not known yet). Put them on your own bar, or use them from your spellbook.
- 22: Scorch on Ctrl-1, Frost Ward on F2. 24: Counterspell on E: your **interrupt** (it stops an enemy's spell).
- 26: Cone of Cold on Shift-F. 28: Conjure Mana Agate (block D): a mana gem that gives mana back; use it before Evocation. Better gems: Conjure Mana Jade (38), Conjure Mana Citrine (48), Conjure Mana Ruby (58). You can carry one of each kind, and all your gems share one 2-minute cooldown. Making a gem costs more mana than it gives back, so make them between fights. 30: Ice Armor on Shift-Z, instead of Frost Armor (it also protects you against frost).
- 56: Arcane Brilliance (Arcane Intellect for your whole group): from a book, Tome of Arcane Brilliance, not from the trainer. Other players can sell you the book. It costs Arcane Powder. In a group, your Arcane Intellect key (**Shift-X**) casts it.
- Talents from level 20: Pyroblast on 4, Ice Lance on F, Arcane Blast (see key 1 above), Ice Block on C (25 at the earliest).]] },
		{ "Beginner mistakes", [[
- Expecting both wards at once. Fire Ward (F4) and Frost Ward (F2) share one 30-second cooldown, so only one at a time.
- Wearing Mage Armor and Ice Armor together. Only one armor can be on at a time. Mage Armor (34) is on block D. Which one? Frost or Ice Armor when enemies hit you (questing alone). Mage Armor when your mana runs out before your health (long fights, dungeon bosses): with it, half of your normal mana regeneration keeps going while you cast.
- Expecting Frost Nova to hold during your area spells. Since 13 Nov your Blizzard breaks it too, like any other damage: the enemies can walk again. Step away from them before you cast.
- Your spell says **Immune**. That enemy cannot be hurt by that kind of magic (fire, frost or arcane). Use a spell of another kind: Fireball says Immune? Then Frostbolt or Arcane Missiles. Frostbolt says Immune? Then Fireball, Fire Blast or Arcane Missiles. Or use your wand.]] },
	},
	HUNTER = {
		{ "What it does", [[
The Hunter shoots from a distance with a ranged weapon, and from level 10 has a **pet**: an animal you tame that fights next to you. Up close it has a few melee hits.
**Auto Shot** = your weapon keeps shooting by itself until you stop. **Melee** = fighting up close. The Hunter has no shapes and no stances, so every key always does the same thing.]] },
		{ "Levels 1-10: your buttons", [[
- **1** = Auto Shot (level 1): starts shooting. MH's key is made so a second press does not stop it. From level 6 Hunter's Mark takes key 1, and Auto Shot moves to Shift-Z (unless you switched "Swap keys" off). Serpent Sting and Arcane Shot start Auto Shot by themselves.
- **5** = Raptor Strike (1): your hit when the enemy is next to you. It needs a **melee weapon** (a weapon for up close) in your main hand: the axe or dagger you start with counts, a Skinning Knife does not.
- **2** = Serpent Sting (4): damage over a few seconds.
- Aspect of the Monkey (4) goes on your own Alt keys (block D). An **aspect** is a stance-like buff on yourself. Only one aspect can be on at a time.
- **3** = Arcane Shot (6): instant shot. Cooldown 6 seconds.
- **1** = Hunter's Mark (6): put it on the enemy once, as the first press of a fight. From then on it is on key 1 (see Auto Shot above; with "Swap keys" off it stays on Shift-Z). The guides differ on when: some open every fight with it, others skip it on enemies that will die soon (it costs mana).
- **Shift-Q** = Concussive Shot (8): slows the enemy.
- **Shift-R** = Aspect of the Hawk (10): your main aspect.
- **Level 10, pet quests:** you learn Tame Beast, Call Pet and Dismiss Pet; the quest after them (Training the Beast) gives Revive Pet and Feed Pet. **F4** = Call Pet (brings your pet), **F3** = Revive Pet (brings a dead pet back). Tame Beast has no key; you use it outside a fight.
- From then on your pet has three keys: **Ctrl-1** = attack your target, **Ctrl-2** = follow you, **Ctrl-3** = stay where it is.]] },
		{ "Your pet", [[
Your **pet** is an animal you tame from level 10 (class quests). It fights next to you and keeps the enemy busy while you shoot.
- Which animal? Your choice: the guides differ. A cat or a raptor (both have Claw): the most damage. A boar or a bear: the safest, they take a lot of hits. A wolf (Furious Howl): good in a group.
- Tame an animal close to your own level. One above your level cannot be tamed: the game says "too high level for you to tame". A pet gets 25% of your XP, only from enemies that give you XP (green or higher), and none from quests.
- Taming safely: Tame Beast takes 20 seconds. All that time you have no armor, and it costs 60% of your base mana. If the animal stops paying attention to you (for example because something else hits it), taming fails. Start with full mana and no other enemy near.
- Feed it (Feed Pet, outside a fight) right after taming, because a new pet is very unhappy, and again after it died. A happy pet does more damage. Dismiss Pet makes it a little less happy.
- Pet dead? Revive Pet takes 10 seconds and all your base mana, and the pet comes back with 15% health. Do it after the fight, then feed it.
- Teaching it skills: with Beast Training, in your spellbook on the General tab.
- A second pet: buy a stable slot at a Stable Master. And keep one slot free: to learn a skill from a wild animal, your own pet waits in the stable while you tame that animal.
- In a group with a tank: switch your pet's Growl off (right-click its icon on the pet bar), or it pulls enemies off the tank. Alone, leave Growl on.]] },
		{ "Simple order", [[
Aspect of the Monkey on (from 4, block D) until you have Aspect of the Hawk. Hunter's Mark (1), Serpent Sting (2), then Arcane Shot (3) when it is ready. Serpent Sting and Arcane Shot start Auto Shot by themselves; if it stopped, Auto Shot (Shift-Z). Before level 6 you have no Hunter's Mark yet, and key 1 is Auto Shot. Enemy next to you? Raptor Strike (5), with a melee weapon in your hand. From level 10: Aspect of the Hawk on (Shift-R) first, and send your pet in (Ctrl-1) before you shoot.]] },
		{ "What comes later", [[
- 6: Hunter's Mark takes key 1, and Auto Shot moves to Shift-Z (unless you switched "Swap keys" off). MH tells you once when it happens.
- 10: Feed Pet and Dismiss Pet are not on the block (you use them outside a fight); put them on your own bar. The same for Scare Beast (14).
- 10: your pet (see "Your pet", on the Your keys tab). Want another animal later? Put your pet in the stable at a Stable Master first (Dismiss Pet is not enough).
- 12: Distracting Shot on F (makes the enemy attack you), Mend Pet on F2 (heals your pet), Wing Clip on Shift-F.
- 14: Eagle Eye moves your view to a far spot for up to 1 minute, outdoors only, and Eyes of the Beast lets you steer your pet yourself for up to 2 minutes while your own character stands still; neither is on the block, so put them on your own bar if you want them.
- 16: Immolation Trap on Shift-2, Mongoose Bite on Shift-C (only after you dodge). 18: Multi-Shot on Shift-1.
- 20: Aimed Shot on 4 (your big shot), Aspect of the Cheetah on R (run fast; only for travel: when something hits you, you are dazed for 4 seconds), Disengage on Z, Freezing Trap on V.
- 22: Scorpid Sting (block D) does no damage but lowers the enemy's chance to hit with attacks by 2% for 20 seconds, and Viper Sting (36, block D, 15-second cooldown) drains the enemy's mana over 8 seconds, so use it on enemies that have mana; a Hunter can have only one Sting on an enemy, so for normal fights keep Serpent Sting.
- 24: Beast Lore (not on the block) adds facts about a beast to its tooltip for 30 seconds, for example what it eats, and it does not make the beast attack you. It works on beasts only.
- Tracking shows all creatures of one kind on your minimap, one kind at a time: Track Beasts (1), Track Humanoids (10), Track Undead (18), Track Hidden (24, shows hidden enemies, a stealthed Rogue for example), Track Elementals (26), Track Demons (32), Track Giants (40) and Track Dragonkin (50); none is on the block, so put the ones you use on your own bar.
- 28: Frost Trap (block D) is a trap at your feet, and you can set it in a fight: when the first enemy comes near, it leaves an ice patch for 30 seconds, and every enemy on it (within 10 yards) is 60% slower; the trap waits 1 minute.
- 32: Flare (block D): throw it at a spot up to 30 yards away, and for 30 seconds every hidden or invisible enemy within 10 yards of it shows up, such as a Rogue in Stealth (cooldown 15 seconds).
- 26: Rapid Fire on Q. 30: Feign Death on X (stand up again within 6 minutes, or you really die), Aspect of the Beast (block D; a Survival Hunter gets it on a key). 34: Explosive Trap takes over Shift-2.
- 40: Mail: learn it at your class trainer, then you can wear mail armor.
- 40: Volley (block D), from the trainer: you keep firing at a spot you pick, and every enemy there takes Arcane damage; use it on a group of enemies.
- 40: Aspect of the Pack (block D): you and your group within 30 yards run 30% faster, but whoever gets hit is dazed (much slower) for 4 seconds, so use it only to travel.
- 46: Aspect of the Wild (block D): you and your party and raid members within 30 yards take less damage from Nature spells (Nature resistance 45, and 60 from level 56); it replaces your Aspect of the Hawk, because only one aspect can be on.
- All four traps (Immolation Trap, Freezing Trap, Frost Trap and Explosive Trap) share one 30-second cooldown; you can have one Fire trap and one Frost trap on the ground at a time, so never Freezing Trap and Frost Trap together.]] },
		{ "Beginner mistakes", [[
- Shooting at an enemy right next to you. Your gun or bow does not work within 8 yards (the "dead zone"): use Raptor Strike (5), or step back.
- Raptor Strike, Wing Clip, Mongoose Bite, Counterattack and Disengage with no melee weapon in your main hand. Then the spell's tooltip says in red that it needs one, and the key does nothing. The axe or dagger you start with counts; a Skinning Knife or a fishing pole does not. Lost yours? A weaponsmith sells a cheap one.
- Expecting one key to shoot far away and hit up close. A macro cannot see distance, so melee has its own keys (5, Shift-F, Shift-C).
- Pressing Mend Pet (F2) to heal yourself. It heals your pet only. The Hunter has no self heal.
- Running and expecting Auto Shot to shoot. In Forever it only shoots once you have stood still for about half a second.
- Running out of mana on easy enemies. Auto Shot costs nothing; Arcane Shot and Serpent Sting cost mana. On an enemy that dies in a few shots, let Auto Shot and your pet do the work.
- Fighting in Aspect of the Cheetah or Aspect of the Pack: every hit dazes you for 4 seconds (with the Pack, every group member who gets hit too), so put Aspect of the Hawk back on first.]] },
	},
	WARRIOR = {
		{ "What it does", [[
The Warrior fights up close with a weapon. It has three stances, and from level 10 it can tank. It does not heal itself, except with Victory Rush (level 20). Between fights, eat food and use bandages (learn First Aid).
The Warrior has **Rage** instead of mana. You get Rage when you hit and when you are hit. A swing of yours that misses, or that the enemy dodges or parries, gives no Rage. Outside a fight, your Rage slowly runs down to 0.]] },
		{ "Stances", [[
A **stance** is a way of fighting that you switch on with a key. You are always in one stance. Some spells only work in one or two stances. MH's keys switch by themselves: in another stance, the same key casts another spell. If a key has nothing for your stance, it does nothing (no error).
- **Battle Stance** (1): your stance for normal fighting.
- **Defensive Stance** (10, from a quest): the stance for tanking. Only here you have Taunt.
- **Berserker Stance** (30, from the quest "The Affray"). Here R becomes Intercept, and from 38 E becomes Pummel.
- **Tactical Mastery** (14, passive, you do nothing): you keep up to 10 Rage when you change stance.
- No key changes your stance by itself. You pick the stance; the keys follow.]] },
		{ "Levels 1-10: your buttons", [[
- **1** = Heroic Strike (level 1): for Rage you have left over, in every stance. It costs 15 Rage and replaces your next normal swing, and that swing then gives no Rage. A fight starts with little or no Rage (Charge, from level 4, gives some): your normal swings give it.
- **Ctrl-1** = Battle Stance (1): turn it on and leave it on.
- **Shift-X** = Battle Shout (1): a buff. A **buff** is a good effect on you or a friend. Put it on before a fight if you still have Rage; if not, early in the fight.
- **R** = Charge (4): run to an enemy to start a fight. It works in Battle Stance only, and not once you are already fighting. It works from 8 to 25 yards: closer than 8 yards it does not work, so just attack.
- **Shift-Z** = Rend (4): a **bleed**: damage over a few seconds. Battle and Defensive Stance.
- **Shift-1** = Thunder Clap (6): hits several enemies at once. Battle and Defensive Stance. Cooldown 6 seconds.
- **V** = Hamstring (8): slows the enemy a lot for 15 seconds. Battle and Berserker Stance. Use it when an enemy turns to run away, so it cannot bring friends back.
- **F1** = Bloodrage (10): gives you Rage right away and a bit more over a few seconds. It costs 20% of your base health, so less than a fifth once your gear adds Stamina. Cooldown 1 minute.
- **Level 10, Defensive Stance** (from a quest): **Ctrl-2** turns it on. The same quest gives **5** = Sunder Armor and, in Defensive Stance, **F** = Taunt. **Taunt** = make the enemy attack you. Cooldown 8 seconds. Taunt holds the enemy for only 3 seconds: hit it right away to keep it.
- Shoot Bow, Shoot Gun, Shoot Crossbow and Throw go on your own Alt keys (block D). You get the one that fits your ranged weapon. Use it to **pull**: hit one enemy from far away, so it comes to you.]] },
		{ "Simple order", [[
Battle Stance on (Ctrl-1), Battle Shout (Shift-X). Charge (R) in. Rend (Shift-Z). Rage left over? Heroic Strike (1). Several enemies? Thunder Clap (Shift-1).]] },
		{ "What comes later", [[
- 12: Overpower on 2 (Battle Stance; after the enemy dodges; with the Arms talent **Bloodthrill** (30 at the earliest), also sometimes while your Rend is on the enemy), Shield Bash on E: your **interrupt** (it stops an enemy's spell).
- 14: Revenge on 2 (Defensive Stance), Demoralizing Shout on Shift-2 (enemies near you hit weaker up close, for 45 seconds; guides differ: every fight, or only against enemies that hit hard). 16: Mocking Blow on F (Battle Stance), Shield Block on Z (Defensive Stance). 18: Disarm on V (Defensive Stance).
- 20: Cleave on Shift-4, Slam on Shift-C, Victory Rush on F2 (only in the 20 seconds after you kill an enemy that gives XP; it heals you a bit; cooldown 30 seconds), Retaliation on C (Battle Stance). 22: Intimidating Shout on Shift-Q. 24: Execute on 4 (Battle and Berserker Stance; only when the enemy is at 20% health or less).
- 26: Challenging Shout on Shift-F. 28: Shield Wall on C (Defensive Stance).
- 30: Berserker Stance on Ctrl-3. In it: Intercept on R, Berserker Rage on Shift-V. 36: Whirlwind on 2 (Berserker). 38: Pummel on E (Berserker). 50: Recklessness on Q (Berserker).
- Talents: Last Stand on X and Piercing Howl on Shift-R (an area slow), 20 at the earliest. Spearing Strike on F3 (Battle Stance) and Reckless Swings on Shift-F1, 25. Sweeping Strikes on Q (Battle Stance), Death Wish on Shift-3, Concussion Blow on Shift-V (a stun), 30. Mortal Strike, Bloodthirst or Shield Slam on 3, 40.]] },
		{ "Beginner mistakes", [[
- Pressing a key in the wrong stance. Taunt only works in Defensive Stance, Overpower only in Battle Stance. In the wrong stance the key does nothing. Look at your stance first.
- Charge in Defensive Stance. It only works there with the **Vanguard** talent. Without it, you get a red error.
- Charge in a fight. Charge only starts a fight; once you are fighting, it does not work.
- Thunder Clap (Shift-1) does not work in Berserker Stance.
- Shield Bash, Shield Block, Shield Slam and Shield Wall without a shield. All four need a shield in your off hand.
- Expecting Slam to be quick. In Forever it has a 1.5-second cast and a 15-second cooldown.
- Retaliation and Shield Wall are both on C, each with its own 15-minute cooldown. Keep them for real trouble.]] },
	},
	ROGUE = {
		{ "What it does", [[
The Rogue fights up close with fast hits. It can sneak up on enemies unseen, and it has many ways to stop an enemy for a moment.
The Rogue has **Energy** instead of mana. Energy fills up by itself, fast: an empty bar is full again in about 10 seconds.
The Rogue has no heal spell of its own (some races have one: see F4 below). Between fights, eat food and use bandages (learn First Aid). You need no water.]] },
		{ "Stealth and finishers", [[
**Stealth** (level 1, Shift-R) makes you hard to see. You move slower: at half speed at first, a little less slow from 20, 40 and 60. Some attacks only work from Stealth: they are your **openers**, the first hit of a fight. In Stealth, MH's keys switch by themselves:
- **1** becomes Garrote (14), **2** becomes Ambush (18), **V** becomes Cheap Shot (26), **Shift-Q** becomes Sap (10), **F** becomes Pick Pocket (4).
- Before you know the Stealth spell, the key just keeps its normal spell.
Hits like Sinister Strike give you **combo points** (up to 5). A **finisher** is a hit that uses all your combo points: Eviscerate (**4**), Slice and Dice (**Shift-4**) and Rupture (**5**). More points make it stronger.]] },
		{ "Levels 1-10: your buttons", [[
- **1** = Sinister Strike (level 1): your main hit. With Hemorrhage (Subtlety, 30 at the earliest) or Mutilate (Assassination, 40 at the earliest), both talents, that one takes key 1 and Sinister Strike moves to 3 (unless you switched "Swap keys" off).
- **4** = Eviscerate (1): your main finisher.
- **Shift-R** = Stealth (1): sneak. Press it again to leave Stealth. After you leave Stealth, you cannot go back in for 10 seconds.
- **Shift-2** = Throw (1): a ranged throw. You need a throwing weapon (like throwing knives) in your ranged slot. With a gun, bow or crossbow equipped, the key shoots that instead.
- **2** = Backstab (4): a strong hit. You need a dagger, and you must stand behind the enemy.
- **F** = Pick Pocket (4): in Stealth only. It steals from the enemy: coins, and from enemies of about level 20 on sometimes a locked box to practise Lockpicking on.
- **Shift-Q** = Gouge (6): stops one enemy for 4 seconds. The enemy must face you. Any damage breaks it, also your bleeds and poisons. It gives 1 combo point. That kind of spell is called **CC** (crowd control).
- **Z** = Evasion (8): you dodge many more attacks for 15 seconds. Cooldown 5 minutes.
- **Shift-4** = Slice and Dice (10): your second finisher.
- **R** = Sprint (10): run fast.
- **Shift-Q** = Sap (10): in Stealth only. Takes one humanoid enemy out for a while, before the fight starts. It does not work on beasts or on enemies already fighting. Damage breaks it. Sap does not break your Stealth.
- **F4** = your race's heal over time, if it has one: Cannibalize (Undead; only near a Humanoid or Undead corpse), Rapid Regeneration (Troll; stops when you move, act or take damage), Read Leyline (High Order Skyborne).
- **Shift-E** = your race spell (for example Shadowmeld for a Night Elf, Blood Fury for an Orc).]] },
		{ "Simple order", [[
Stealth (Shift-R) and walk up to the enemy (most guides say: Stealth only for strong enemies; just walk up to weak ones). Sinister Strike (1) a few times (with a dagger and behind the enemy: Backstab (2) instead), then Eviscerate (4). From level 10: keep Slice and Dice (Shift-4) up.]] },
		{ "What comes later", [[
- 12: Kick on E: your **interrupt** (it stops an enemy's spell). 14: Expose Armor on Shift-Z, Garrote on 1 in Stealth.
- 16: Feint on F (outside Stealth). It lowers your **threat**: how much the enemy wants to attack you. Pick Lock (block D): it needs Thieves' Tools in your bags (from your class quest at 16, or bought: Find shows where). Each lock you open raises your Lockpicking skill; the guides say it goes up to 5 times your level.
- 18: Ambush on 2 in Stealth (dagger, from behind). 20: Rupture on 5. Poisons (from a quest; see below).
- The poison quest starts at 20; guides say 22 is safer. It has a locked chest: get Lockpicking to about 75-80 first (guides differ). Careful: opening the chest gives you **Touch of Zanzil**, a poison that lowers your Agility and makes your Stealth much weaker for 7 days. Anything that cures poison removes it. Horde: you learn Poisons only at the end of the chain, from Serge Hinott in Tarren Mill (quest "Hinott's Assistance"). The poison quest also gives Recipe: Thistle Tea (Cooking 60): it gives you 100 Energy at once, cooldown 5 minutes.
- 22: Distract on Shift-F (throw it behind an enemy: it looks there, so you can sneak past or behind it; it does not break Stealth), Vanish on X (your escape; each use costs a Flash Powder, an item in your bags). 24: Shank on Shift-3 (a hit with your off-hand weapon, so you need a weapon in each hand; cooldown 10 seconds; gives 15 Energy back).
- 26: Cheap Shot on V in Stealth: a **stun** (the enemy cannot move or act for a few seconds). 30: Kidney Shot on V outside Stealth. Disarm Trap (block D). 34: Blind on Shift-V (costs a Blinding Powder; you make it yourself with Poisons, from Fadeleaf, 3 at a time). The recipe comes from your class trainer at 34 (some guides say you need Poisons 150 for it). Fadeleaf is a herb: pick it with Herbalism or buy it on the Auction House.
- Talents: Riposte on Shift-F1 and Premeditation on Shift-C, 20 at the earliest. Cold Blood on F1 and Ghostly Strike on Shift-X, 25. Blade Flurry on Shift-1 (hits more enemies), Preparation on F3 (resets the cooldown of your other Rogue spells, like Evasion, Sprint and Vanish), Hemorrhage on 1, 30. Mutilate on 1, Adrenaline Rush or Death Mark on Q, 40. With Hemorrhage or Mutilate on 1, Sinister Strike moves to 3 (unless you switched "Swap keys" off).]] },
		{ "Beginner mistakes", [[
- Pressing an opener outside Stealth. Garrote, Ambush, Cheap Shot, Sap and Pick Pocket need Stealth. Outside Stealth, the same key casts its normal spell.
- Pressing Stealth again by accident. That ends Stealth, and you cannot go back in for 10 seconds.
- Night Elf: Shadowmeld is your race spell, not your class Stealth. For your openers, use Stealth (Shift-R).
- Backstab, Ambush or Garrote from the front, or Backstab and Ambush without a dagger. Backstab and Ambush need a dagger, and all three need you behind the enemy (with both points in the Subtlety talent Dirty Deeds, Garrote works from the front too).
- Hitting an enemy you took out with Gouge or Sap. Any damage wakes it up.
- Sap on a beast or on an enemy that is already fighting. Sap only works on humanoids, before the fight.
- Vanish or Blind with no powder in your bags. Vanish needs a Flash Powder, Blind needs a Blinding Powder.
- Looking for poisons on the block. **Poisons** are items you make (you learn Poisons from a quest at about level 20). You put them on your weapon. Drag them to your own Alt keys (block D) yourself. Crippling Poison slows an enemy that runs away. Which poison on which hand: the guides differ.
- Ghostly Strike (talent): after it, your next Ambush or Garrote works without Stealth, if you use it within 7 seconds. MH's keys cannot see that, so outside Stealth keys 1 and 2 still cast Sinister Strike and Backstab.]] },
	},
	PRIEST = {
		{ "What it does", [[
The Priest heals, and hits with holy and shadow magic from a distance. It protects friends with a shield. Later it can choose **Shadowform** (a talent, level 40 at the earliest): more shadow damage, but no healing.
The Priest has no stances. Shadowform does not change the keys: every key always does the same thing.]] },
		{ "Your race's own spells", [[
Every Priest race has two Priest spells of its own: one at level 10 and one at level 20. You get both from a quest, not from the trainer. MH puts them on **X** and **Shift-R**, so every race uses the same two keys.
- Dwarf: Desperate Prayer (10, X; an instant heal on yourself; cooldown 10 minutes), Chastise (20, Shift-R).
- Human: Divine Grace (10, Shift-R; an instant heal on a friend below half health, not on you; it also removes Weakened Soul, the 15 seconds after a Power Word: Shield in which that friend cannot get a new one, so that friend can get a new shield right away; cooldown 10 minutes), Feedback (20, X).
- Night Elf: Starshards (10, Shift-R; cooldown 30 seconds), Elune's Grace (20, X).
- Undead: Touch of Weakness (10, X; a buff on yourself for 10 minutes, so put it on before a fight: the next enemy that hits you up close takes shadow damage and hits weaker for 2 minutes), Dark Sacrifice (20, Shift-R; trade your own health for mana).
- Troll: Hex of Weakness (10, Shift-R), Shadowguard (20, X).
- Gnome: Confounding Flash (10, Shift-R), Contingency Plan (20, X; a ward on a friend that heals and shields them when their health drops low).]] },
		{ "Levels 1-10: your buttons", [[
- **1** = Smite (level 1): your main attack spell.
- **C** = Lesser Heal (1): your main heal. Later Heal (16) and Greater Heal (40) take over this key.
- **5** = Shoot (1): your **wand** (a small magic stick that shoots by itself). You need a wand in your hands.
- **Shift-X** = Power Word: Fortitude (1): a buff. A **buff** is a good effect on you or a friend. Put it on before a fight.
- **2** = Shadow Word: Pain (4): shadow damage.
- **Z** = Power Word: Shield (6): a shield on you or a friend. Cooldown 4 seconds, but the same person can only get a new shield after 15 seconds. While the shield holds, hits do not slow down your casting. In Forever it does not cost a Warrior any rage (Blizzard), so you can shield your tank.
- **F** = Fade (8): enemies want to attack you less for a while. Cooldown 30 seconds.
- **F4** = Renew (8): a heal that heals a little at a time.
- **3** = Mind Blast (10): shadow damage. Cooldown 8 seconds.
- **F3** = Resurrection (10): brings a dead friend back. Outside a fight only.
- Your race spell of level 10 is on **X** or **Shift-R** (see the list above).
- **Shift-E** = your race skill (for example Stoneform for a Dwarf, Shadowmeld for a Night Elf).]] },
		{ "Simple order", [[
Power Word: Shield (Z) on yourself. Shadow Word: Pain (2), Mind Blast (3), then Smite (1). Low on mana? Use your wand (5). Low on health? Renew (F4) or Lesser Heal (C).]] },
		{ "What comes later", [[
- 12: Inner Fire on Shift-Z (more armor; it is gone after 20 hits or 10 minutes). 14: Cure Disease on Shift-C, Psychic Scream on V (a few enemies around you run away in fear for up to 8 seconds; damage can end it; cooldown 30 seconds). Careful: the fleeing enemies can run into other groups and bring them along. Keep it for an emergency.
- 18: Dispel Magic on Shift-V. 20: Flash Heal on F2 (quick heal), Holy Fire on 4, Shackle Undead on Shift-Q, Devouring Plague on Shift-3, your race spell of level 20, Fear Ward (block D; every race; the next Fear on that friend fails; lasts 3 minutes, cooldown 3 minutes).
- 30: Prayer of Healing on Shift-2 (heals the player you pick and their group), Mind Control on Shift-F (you control a humanoid enemy for up to 1 minute, only one not much above your level; it is a **channel**: it only lasts while you stand still and do nothing else; moving or casting stops it). 32: Shadow Word: Death on Shift-4, Abolish Disease on Shift-C (instead of Cure Disease). 34: Levitate on R (costs a Light Feather). 48: Prayer of Fortitude on Shift-X in a group (from a rare book, Codex: Prayer of Fortitude, not the trainer; other players can sell you the book; costs a Holy Candle).
- Not needed to level, all on block D: 20: Mind Soothe: for 15 seconds a humanoid enemy only notices you when you come 10 yards closer than normal, so you can slip past it (rank 1 up to level 40, later ranks higher). 22: Mind Vision: for up to 1 minute you see through your target's eyes; it is a channel, so moving or casting stops it. 24: Mana Burn: a 3-second cast that takes mana from an enemy that has mana and hurts it for half as much; mostly a PvP spell. 30: Shadow Protection: one friend gets more Shadow resistance for 10 minutes; put it on before a fight with a lot of Shadow damage. 60: Prayer of Spirit: the Spirit buff of Divine Spirit for your whole group, for 1 hour; it costs a Sacred Candle, and you need Divine Spirit rank 4 (also at 60) first.
- Talents: Mind Flay (takes over key 1), Holy Nova on Shift-1 and Inner Focus on F1, 20 at the earliest. Vampiric Embrace on Ctrl-3, 25. Penance on Shift-F1 and Silence on E (your **interrupt**: it stops an enemy's spell), 30. Power Infusion on Q, Shadowform on Ctrl-1, Prayer of Mending on Ctrl-2, 40.]] },
		{ "Beginner mistakes", [[
- Healing in Shadowform. No healing spell works in Shadowform. Leave it first: right-click the Shadowform icon at the top right of your screen.
- Missing Smite after you take Mind Flay. Once you know Mind Flay, key 1 casts Mind Flay, not Smite.
- Pressing Shoot (5) without a wand. Buy or find one first.
- Looking for an interrupt on E early. The Priest only gets one from the Silence talent (30 at the earliest).
- Shackle Undead (Shift-Q) on a normal enemy. It only works on Undead enemies.]] },
	},
	SHAMAN = {
		{ "What it does", [[
The Shaman casts lightning and fire, heals, and places totems. It can fight from a distance or up close with a weapon. Dwarves (Alliance) can be a Shaman too in Forever.
The Shaman has no stances. **Ghost Wolf** (level 20, on R) is a form for running, but it does not change your keys.]] },
		{ "Totems and weapon buffs", [[
A **totem** is a small object you place on the ground. It helps you or your group, or hurts enemies, while it stands. Totems belong to four elements: Earth, Fire, Water and Air. You can have one totem of each element at a time. A new one replaces the old one.
- Each element has a Totem item that you get from a class quest: Earth (level 4, or 3 for the Skyborne), Fire (10), Water (20), Air (30). You need that item in your bags for all totems of that element. Keep it in your bags, not in the bank. A vendor does not buy it.
- Before level 20, your totems each have their own key: Stoneskin (**Z**), Earthbind (**V**), Stoneclaw (**F**), Strength of Earth (**Shift-X**), Searing (**5**), Tremor (**Shift-F**).
- From level 20 the game gives you a **totem bar**. On it you pick one totem per element. Then one key places them all: **Ctrl-1** = Call of the Elements (20), **Ctrl-2** = Call of the Ancestors (30), **Ctrl-3** = Call of the Spirits (40). Each one places up to 4 totems from its own page of the totem bar. It has a 3-second cast and costs the mana of all the totems it places.
- **Shift-R** = Totemic Call (22): moves your totems to you. Totemic Recall (20, block D) takes them back and gives you a quarter of their mana back.
A **weapon buff** puts power on your weapon for 60 minutes. You have one at a time. Rockbiter (1), Flametongue (10), Frostbrand (20) and Windfury (30) go on your own Alt keys (block D). Pick the one that fits how you play. Frostbrand Weapon (20): some hits add Frost damage and slow the enemy by 25% for 8 seconds; one guide calls it weaker than the other weapon buffs, useful mostly against other players. Since 12 Nov, Windfury Weapon and Windfury Totem (32, on the totem bar, needs the Air Totem) work together (Blizzard).]] },
		{ "Levels 1-10: your buttons", [[
- **1** = Lightning Bolt (level 1): your main attack spell. With the Stormstrike talent (25 at the earliest), Stormstrike takes key 1 and Lightning Bolt moves to 3.
- **C** = Healing Wave (1): your big heal.
- Rockbiter Weapon (1) goes on block D (see above).
- **E** = Earth Shock (4): your **interrupt** (it stops an enemy's spell), and damage.
- **Z** = Stoneskin Totem (4, from a quest): you and your group near the totem take less Physical damage, such as melee hits. **Melee** = fighting up close.
- **V** = Earthbind Totem (6): slows enemies near it. Cooldown 15 seconds.
- **F** = Stoneclaw Totem (8): makes enemies around it attack the totem. Cooldown 30 seconds.
- **Shift-Z** = Lightning Shield (8): a shield on yourself. Only one shield at a time.
- **2** = Flame Shock (10): fire damage, then more damage over a few seconds.
- **5** = Searing Totem (10, from a quest): your damage totem.
- **Shift-X** = Strength of Earth Totem (10): a totem that buffs your group. A **buff** is a good effect.
- Flametongue Weapon (10) goes on block D.
- **Shift-E** = your race spell (for example War Stomp for a Tauren, Stoneform for a Dwarf).]] },
		{ "Simple order", [[
Weapon buff on (block D), Lightning Shield on (Shift-Z). Searing Totem (5) down. Flame Shock (2), then Lightning Bolt (1). Keep Earth Shock (E) for when the enemy casts a spell. Low on health? Healing Wave (C).]] },
		{ "What comes later", [[
- 12: Fire Nova on Shift-4, Purge on Shift-Q (removes magic from an enemy), Ancestral Spirit on F3 (brings a dead friend back). 16: Cure Poison on Shift-C. 18: Tremor Totem on Shift-F (removes fear, charm and sleep from your group).
- 20: Ghost Wolf on R (3-second cast, outdoors only), Frost Shock on 4 (slows), Lesser Healing Wave on F2 (quick heal), Healing Stream Totem on F4 (from a quest; heals your group a little at a time; needs the Water Totem), Call of the Elements on Ctrl-1.
- 22: Cure Disease on Shift-V, Totemic Call on Shift-R. 30: Grounding Totem on X (catches one harmful spell aimed at you or a group member nearby; not area spells; needs the Air Totem from the level 30 quest), Call of the Ancestors on Ctrl-2. 32: Chain Lightning on Shift-1 (hits several enemies).
- 22 and 38: Poison Cleansing Totem and Disease Cleansing Totem (Water totems, on the totem bar) remove a poison or a disease from your party near the totem every 5 seconds, for 5 minutes.
- 22 and 28: Water Breathing (from your spellbook) and Water Walking (block D) let you or a friend breathe under water or walk on water for 10 minutes; Water Breathing uses one Shiny Fish Scales, Water Walking one Fish Oil, and any damage ends Water Walking.
- 24, 28 and 30: Frost Resistance Totem, Fire Resistance Totem and Nature Resistance Totem make frost, fire or nature magic hurt everyone near the totem less (your raid too); you rarely need them while levelling.
- 26: Far Sight (from your spellbook) shows you a faraway spot for 1 minute; you must stand outdoors and you cannot move while you use it, so use it only when no enemy is near.
- 28: Flametongue Totem (a Fire totem) adds Fire damage to the main-hand hits of the players near it, but it does not work together with Windfury Totem (32), which the guides prefer.
- 34: Sentry Totem (an Air totem) lets you look through the totem: right-click its buff to switch your view to the totem and back, and it warns you when an enemy attacks it. 36: Windwall Totem (an Air totem) makes your party take less damage from ranged attacks; one guide says it is almost never worth using.
- 30: **Reincarnation**: when you die, a button lets you come back where you fell, with 20% health and mana. It costs an **Ankh** (keep one in your bags; players report you need it even with the Reagent Economy perk). Cooldown 1 hour.
- 30: Astral Recall (block D): takes you to your Hearthstone place (10-second cast, not in a fight). Cooldown 15 minutes, separate from your Hearthstone.
- 40: Chain Heal on Shift-2 (heals several friends), Call of the Spirits on Ctrl-3. Mail: learn it at your class trainer, then you can wear mail armor.
- Talents: Water Shield (takes over Shift-Z), 20 at the earliest. Stormstrike on 1 (Lightning Bolt then moves to 3) and Mana Tide Totem on F1, 25. Nature's Swiftness on Shift-3, 30. Riptide on Shift-F1, and Lightning Mastery or Rage of the Farseer on Q, 40.]] },
		{ "Beginner mistakes", [[
- Using a shock right before you need to interrupt. Earth Shock (E), Flame Shock (2) and Frost Shock (4) share one 6-second cooldown. After Flame Shock, there is no interrupt for up to 6 seconds.
- Pressing Fire Nova (Shift-4) with no Fire totem down. It needs one of your Fire totems (like Searing or Magma). It hits the enemies near that totem, not the ones near you.
- Placing a totem without its Totem item. Each element needs its own Totem item in your bags (not in the bank), from a class quest.
- Thinking a resistance totem uses the element in its name. Frost Resistance Totem is a Fire totem, Fire Resistance Totem a Water totem and Nature Resistance Totem an Air totem: each needs that Totem item and replaces your other totem of that element.
- Casting in Ghost Wolf. Your spells cannot be cast in wolf form: leave it first. Getting back in is another 3-second cast (instant with the Improved Ghost Wolf talent), so cast before you shift.
- Forgetting the weapon buff. It lasts 60 minutes and it is not on the block: it is on your own Alt keys (block D).
- Expecting two shields. Once you have Water Shield, Shift-Z casts that one, not Lightning Shield.]] },
	},
	WARLOCK = {
		{ "What it does", [[
The Warlock stands back and casts shadow and fire magic. Much of its damage comes slowly: spells that hurt the enemy over time, and curses. It almost always has a demon with it.
A **DoT** (damage over time) is a spell that hurts the enemy a little at a time for a while. A **curse** or **bane** is a bad effect you put on an enemy. One curse and one bane can be on the same enemy. The Warlock has no shapes and no stances, so every key always does the same thing.]] },
		{ "Your demon", [[
Your **pet** is a demon you call up. It fights next to you. You learn the demons from class quests.
- **Summon Imp** (1): from your first class quest in your starting area. The name depends on your race: Human "The Stolen Tome", Gnome "Beginnings", Orc and Troll "Vile Familiars", Undead "Piercing the Veil". The Imp costs no Soul Shard.
- **Summon Voidwalker** (10, quest). **Summon Succubus** or **Summon Incubus** (20, quest). **Summon Felhunter** (30, quest). Each of these costs 1 **Soul Shard** (see Drain Soul below).
- Which demon? Alone, from 10: the **Voidwalker**. Enemies attack it, not you. The **Imp** in a group or a dungeon (its Blood Pact, a book from the Demon Trainer from level 4, gives the whole group more health), or when you have no Soul Shard. From 20 the guides differ (Voidwalker, or Succubus/Incubus for more damage): your choice.
- Your demon's own spells: a few come by themselves (the Voidwalker's first Torment, the Imp's first Firebolt). The others are **books** (Grimoire) that you buy from the **Demon Trainer** in a capital or starting area (Horde: Kurgul in Orgrimmar, Kitha in Razor Hill, Gina Lang in Brill, Martha Strain in the Undercity, Greshka in Stonard (Swamp of Sorrows); Alliance: Spackle Thornberry in Stormwind, Cylina Darkheart in Goldshire, Dannie Fizzwizzle in Kharanos, Jubahl Corpseseeker in Ironforge). Summon the demon, then use the book: the demon learns it.
- Voidwalker books: Sacrifice (16), Consume Shadows (18; heals it, only out of combat), Torment rank 2 (20), Suffering (24). Buy Torment rank 2 at 20 straight away: rank 1 stops growing at 15.
- **Inferno** (50) is on **F3**. You learn it from a class quest in Felwood, not from the trainer. Each cast needs an Infernal Stone. Cooldown 1 hour. Only outdoors. The Infernal obeys you for 5 minutes; after that you must take it over with Subjugate Demon (costs a Soul Shard), or it attacks you.
- The summons are not on the block. They go on your own Alt keys (block D).
- From your first demon, your pet has three keys: **Ctrl-1** = attack your target, **Ctrl-2** = follow you, **Ctrl-3** = stay where it is.
- The Voidwalker can taunt (Torment). The Felhunter can stop an enemy's spell (Spell Lock, from 36). These are your demon's own spells, on Blizzard's pet bar.]] },
		{ "Levels 1-10: your buttons", [[
- **1** = Shadow Bolt (level 1): your main attack spell.
- **3** = Immolate (1): fire damage, then more damage over time.
- **Shift-Z** = Demon Skin (1): a buff on yourself (more armor). A **buff** is a good effect. From 20, Demon Armor takes over this key.
- **2** = Corruption (4): a DoT.
- **Shift-V** = Curse of Weakness (4): your curse. From 20, Curse of the Elements takes over this key.
- **F** = Life Tap (6): turns some of your health into mana.
- **5** = Bane of Agony (8): your bane, a DoT.
- **V** = Fear (8): your **CC** key. CC (crowd control) = a spell that takes an enemy out of the fight for a while.
- **4** = Drain Soul (10): use it to finish off an enemy that gives XP, and you get a **Soul Shard**. A Soul Shard is a small item in your bags. You need one to summon most demons (all but the Imp) and to make a Healthstone or Soulstone. Grey (too easy) enemies give no shard. Drain Soul can also give a shard while it is still hurting the enemy. Shards do not stack: each takes its own bag place, so keep 2 or 3. A **soul bag** holds only shards: the guides say you get a Small Soul Pouch (14 places) from the level-20 Succubus/Incubus quest and a Box of Souls (16 places) from the level-30 Felhunter quest, and that a soul bag fits in your reagent bag place.
- Create Healthstone (10, costs a Soul Shard) goes on block D. Your healthstone is then on **Shift-T**, as for every class. You can give healthstones to friends: hand them out before a dungeon. A player can carry only one of each kind.
- **Shift-E** = your race spell (for example Blood Fury for an Orc, Will of the Forsaken for an Undead).]] },
		{ "Simple order", [[
Demon out (block D; all but the Imp need a Soul Shard), then send it in (Ctrl-1). Corruption (2), Bane of Agony (5), Immolate (3), then Shadow Bolt (1). Low on mana? Life Tap (F). Low on health? Drain Life (C, from 14).]] },
		{ "What comes later", [[
- 12: Health Funnel on F2 (heals your demon). 14: Drain Life on C (your own big heal).
- 16: Unending Breath on Shift-R. 18: Searing Pain (block D), and Create Soulstone (costs a Soul Shard; not on the block, put it on your own bar yourself). Use the soulstone on a friend: if they die within 30 minutes, they can come back to life on the spot. You can use one every 30 minutes.
- 20: Ritual of Summoning brings a group member to you: you and 2 helpers click the portal, out of a fight, and it costs 1 Soul Shard. In Forever the meeting stones summon nobody, so in a group you will often be asked for it. Curse of Tongues (from 26) is rarely used. Neither is on the block: put them on your own bar.
- 20: Rain of Fire on Shift-1 (hits several enemies), Demon Armor on Shift-Z, Curse of the Elements on Shift-V.
- 28: Banish on Shift-Q. 30: Hellfire on Shift-2, and Subjugate Demon (not on the block): an enemy demon fights for you for up to 5 minutes; costs a Soul Shard. 32: Shadow Ward on Z (soaks up shadow damage; cooldown 30 seconds).
- 40: Summon Felsteed (class quest): your own horse. Since 9 Nov that quest also teaches you Apprentice Riding (Blizzard). Did it before that? Summon the Felsteed once. Still no riding? Zevrost in Orgrimmar or Ursula Deline in Stormwind gives you Apprentice Riding for free (Blizzard, 18 Dec).
- 40: Howl of Terror on Shift-F (fears several enemies). 42: Death Coil on X (a horror, like fear, and a heal; cooldown 2 minutes).
- 48: Soul Fire on Q (your biggest hit; costs a Soul Shard; 6-second cast; cooldown 1 minute). 50: Inferno on F3. 60: Bane of Doom on F1. 60: the Dreadsteed quest ("Dreadsteed of Xoroth"): a faster horse, and since 25 Nov it also teaches Journeyman Riding (Blizzard). Did it before that? Your warlock trainer in Orgrimmar or Stormwind teaches it for free.
- Not on the block, put them on your own bar yourself: 22: Eye of Kilrogg: after a 5-second cast you see through a fast but fragile eye for 45 seconds, to look ahead. 24: Sense Demons shows the demons near you on your minimap until you turn it off; only one kind of tracking works at a time. 26: Detect Invisibility lets a friend see invisible enemies for 10 minutes (rank 1 only the weakest kind, better ranks at 38 and 50); you will rarely need it. 28: Create Firestone and 36: Create Spellstone each cost a Soul Shard and make a stone that you use on your weapon: the Firestone gives more Fire damage and spell crit, the Spellstone more Shadow damage and faster spells; you can carry one of each, and it is gone if you are logged out for more than 15 minutes. 60: Ritual of Doom (class quest from Daio in the Tainted Scar, Blasted Lands): you and 4 group members click the portal, one of you is sacrificed at random, and a Doomguard appears that you must take over at once with Subjugate Demon or it attacks you; it costs a Demonic Figurine and has a 1-hour cooldown.
- Talents: Shadowburn on Shift-4 (costs a Soul Shard), Amplify Curse on Shift-3, Demonic Sacrifice on Shift-C, 20 at the earliest. Curse of Exhaustion on R (slows the enemy, so you can stay away from it), Fel Domination on Shift-F1 (summon a demon fast), 25. Siphon Life on F4 (a DoT that heals you), Soul Link on Shift-X, 30. Conflagrate (25), Bane of Havoc (30), Wrack (40) and Incinerate (40), all at the earliest, go on block D.]] },
		{ "Beginner mistakes", [[
- Summoning a demon with no Soul Shard. All demons but the Imp cost one. Use Drain Soul (4) to finish off enemies that give XP.
- Looking for an interrupt on E. The Warlock has none of its own, so E stays empty. Only the Felhunter has one.
- Pressing Health Funnel (F2) to heal yourself. It heals your demon. Your own heal is Drain Life (C).
- Banish (Shift-Q) on a normal enemy. It only works on demons and elementals.
- Bane of Doom (F1) on a player. It cannot be cast on players.
- Missing your wand. Shoot is not on the block. Drag it from your spellbook to your own bar yourself.
- Fear (V) on an enemy near another group. A feared enemy runs away, and it can run into more enemies and bring them along. Watch where it runs. (Curse of Recklessness does not help here: an enemy with that curse ignores Fear.)]] },
	},
}
ns.FOREVER_HOWTOPLAY = CLASSES -- the offline check reads it

--[[
	Per role (16 Nov 2026, Rob via Sparring 16-11, letterlijk "ja" op: per rol een eenvoudige volgorde en per 10 levels wat
	er verandert; de rol van de speler bovenaan, de rest inklapbaar). One entry per role: band = the talent tree that
	leads to it (ForeverDirection band 1-3; Feral = both bear and cat), title, body (same "**gold**" markup as above).
	Your direction's role(s) show in full; the others fold behind the "Other roles" button. No direction = all folded.
	Translations: ns.FOREVER_HOWTOPLAY_L[code].ROLES[class], same shape (a missing class falls back to English).
]]
local ROLES = {
	-- Druid: written 16 Nov 2026 by mh-writer from docs/forever/DRUID_ROLES_2026-11-16.md (DB2 1.60.1.70938 + guides).
	DRUID = {
		{ band = 2, title = "Bear: tank", form = "bear", body = [[
From level 10 (Bear Form, from a quest). A **tank** is the one the enemies hit, so the rest of the group stays safe. For levelling the guides call the cat smoother; the bear is handy from 10 to 20, and for tanking in dungeons. The bear uses **Rage**: you get it when you hit and when you are hit.
**Simple order:**
Before the fight, as a caster: Mark of the Wild (**Shift-X**) and Thorns (**Shift-Z**).
1. Enrage (**Q**, from 12) just before the pull: Rage at once and more for 10 seconds, so your Rage attacks can start right away. Cooldown 1 minute.
2. Pull with Faerie Fire (**5**, from 18). **Pull** = hit one enemy from a distance so it comes to you.
3. Demoralizing Roar (**Shift-2**) once.
4. Primal Bite (**3**, from 40, a talent) whenever it is ready.
5. Lacerate (**2**, from 25, a talent): build it to 5 stacks, then keep casting it as your filler so the stacks never run out (they last 15 seconds). MH's talent advice follows the cat: if you tank, pick Lacerate and Primal Bite yourself.
6. Rage left over: Maul (**1**) on one enemy, Swipe (**4**, from 16) on two or more.
7. Growl (**F**) when an enemy hits someone else.
**Per 10 levels:**
- 10: Bear Form (**Ctrl-1**), Maul (**1**) and Growl (**F**) with the quest; Demoralizing Roar (**Shift-2**) at your trainer. Then Enrage (**Q**) at 12, Bash (**V**) at 14, Swipe (**4**) at 16, Faerie Fire (**5**) at 18. Maul gets a stronger rank every 8 levels (18, 26, 34, 42, 50, 58).
- 20: Feral Charge (**E**, a talent): you charge the enemy and it cannot move for 4 seconds. If it was casting, that spell is stopped. Costs 5 Rage. Cooldown 15 seconds. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Leader of the Pack (a talent). Before that: Lacerate (**2**, a talent) at 25, Challenging Roar (**Shift-F**) at 28.
- 40: Dire Bear Form replaces Bear Form on **Ctrl-1**. Primal Bite (**3**, a talent). Before that: Frenzied Regeneration (**X**) at 36: turns Rage into health.
- 50: stronger ranks of Primal Bite, Lacerate and Maul. Barkskin (**Z**) at 44.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Feral Charge when the enemy is closer than 8 yards. It does not work there.
- Enrage (**Q**) while you take heavy hits. It gives Rage, but you get 27% less base armor (16% in Dire Bear Form).
- Switching forms back and forth in a fight. Every switch to Bear or Cat Form costs a good half of your base mana, and you start with 0 Rage (10 Rage with all 5 points in the talent Furor; with fewer points it is a chance). Leave the form and your Rage is gone. Out of a fight your mana does come back while you stay in the form. To see your mana in the form: Esc > Options > Combat > Personal Resource Display. Under your character you then see your Rage with your mana below it; Edit Mode moves it.]] },
		{ band = 2, title = "Cat: damage up close", form = "cat", body = [[
From level 20 (Cat Form, from a quest; Claw, Prowl and Rip come with it, Shred you buy at your trainer). For levelling it is the guides' first choice: they call it the fastest and the smoothest. The cat uses **Energy**, which fills up by itself. Your hits give **combo points** (up to 5); a **finisher** spends them all.
**Simple order:**
Before the fight, as a caster: Mark of the Wild (**Shift-X**) and Thorns (**Shift-Z**).
1. Prowl (**Shift-R**), then open with Shred (**3**) from behind, or Claw (**1**) from the front. From 32: Ravage (**3**, the same key as long as you are in Prowl) from behind instead of Shred. **Prowl** = sneak, so the enemy does not see you.
2. Rake (**2**, from 24), but not when the enemy is almost dead.
3. Claw (**1**) for combo points; Shred (**3**) when you stand behind the enemy.
4. At 4-5 combo points: Rip (**4**) if the enemy will live long, otherwise Ferocious Bite (**X**, from 24).
5. Shifting Power (**Q**, from 40) when your Energy is under 50.
**Per 10 levels:**
- 10: nothing new for this role (the cat comes at 20).
- 20: Cat Form (**Ctrl-2**), Claw (**1**), Rip (**4**), Prowl (**Shift-R**) with the quest; Shred (**3**, from behind) at your trainer. Feral Charge (**E**, a talent): as a cat you leap behind the enemy. That is free, but it does not hold the enemy or stop a spell. Cooldown 30 seconds. Omen of Clarity is passive: no key.
- 30: Leader of the Pack (a talent). Before that: Rake (**2**) and Ferocious Bite (**X**) at 24, Dash (**R**) at 26, Cower (**F**) at 28.
- 40: Shifting Power (**Q**, a talent): costs mana (more than half your base mana) and gives 40 Energy, cooldown 8 seconds, cat only. Before that: Ravage (**3**, while you are in Prowl) at 32, Pounce (**V**, from Prowl and behind the enemy, a stun) at 36. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 50: stronger ranks of Ferocious Bite, Rip and Shred; nothing new for this role.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Shred from the front. It only works from behind; from the front, use Claw.
- Shifting Power too often. Then you have no mana left to heal yourself. To see your mana in the form: Esc > Options > Combat > Personal Resource Display.]] },
		{ band = 1, title = "Balance: damage from a distance", body = [[
From level 1: Wrath is there from the start, Moonfire comes at 4. Moonkin Form is a talent, 40 at the earliest. The guides say levelling as Balance works, but it is slower than the cat. Some guides take Moonkin Form later (Zygor at 53): 40 is not a rule.
**Simple order:**
Before the fight: Mark of the Wild (**Shift-X**) and Thorns (**Shift-Z**, from 6).
1. Wrath (**1**) to pull, or Moonfire (**2**, from 4) where many players are.
2. Moonfire (**2**).
3. Insect Swarm (**4**, from 25).
4. Wrath (**1**) as your filler.
5. Hurricane (**Shift-1**, from 40) on 3 or more.
With Eclipse (3 points, from 32): one Wrath, then two Starfire (**3**, from 20). Before Eclipse, leave Starfire alone.
Low on mana? Keep using Wrath: it is cheap.
**Per 10 levels:**
- 10: Wrath (**1**), Moonfire (**2**), Thorns (**Shift-Z**), Entangling Roots (**V**), Nature's Grasp (**X**).
- 20: Starfire (**3**). Omen of Clarity is passive: no key.
- 30: Eclipse (a talent, 3 points, all 3 at 32 at the earliest): Wrath makes your next 2 Starfires faster. Before that: Insect Swarm (**4**, a talent) at 25. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 40: Moonkin Form (**Ctrl-3**, a talent): costs mana, gives your group +3% crit (**crit** = a lucky, stronger hit), but no heals in it. Hurricane (**Shift-1**), Innervate (**F1**).
- 50: stronger ranks of Hurricane and Starfire. Barkskin (**Z**) at 44.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Healing in Moonkin Form. It cannot be done, and going back into the form costs mana.
- Looking for an Omen of Clarity key. It is passive: it works by itself.]] },
		{ band = 3, title = "Restoration: healer", healer = true, body = [[
From level 1: Healing Touch is there from the start. The guides do not advise healing for solo levelling (enemies die slowly): level with Wrath and Moonfire, and heal in dungeons. A **HoT** is a heal that heals a little at a time.
**Simple order (in a group):**
Before the fight: Mark of the Wild (**Shift-X**; Gift of the Wild in a group) and Thorns (**Shift-Z**, from 6) on the tank.
1. Rejuvenation (**F4**, from 4) on the tank.
2. Regrowth (**F2**, from 12) on someone who is low.
3. Swiftmend (**Shift-F1**, from 25): only on someone who has your Rejuvenation or Regrowth.
4. Wild Growth (**Shift-2**, from 40) when more people take damage.
5. Healing Touch (**C**) for big damage. Emergency: Nature's Swiftness (**Shift-3**, from 30), then Healing Touch.
6. Innervate (**F1**, from 40) when your mana is low.
**Per 10 levels:**
- 10: Healing Touch (**C**), Rejuvenation (**F4**). Then Regrowth (**F2**) and Revive (**F3**, outside a fight) at 12, Cure Poison (**Shift-C**, from a quest) at 14.
- 20: Rebirth (**F3**, in a fight). Then Remove Curse (**Shift-V**) at 24, Abolish Poison (**Shift-C**) at 26.
- 30: Nature's Swiftness (**Shift-3**, a talent), Tranquility (**Q**). Before that: Swiftmend (**Shift-F1**, a talent) at 25. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 40: Wild Growth (**Shift-2**, a talent), Innervate (**F1**).
- 50: Gift of the Wild (**Shift-X** in a group): from a book (Book: Gift of the Wild; it is not bound, so you can also buy it on the Auction House); it needs Wild Berries. It is Mark of the Wild for your whole group.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Healing in a form. Heals only work in your normal shape.
- Casting a HoT on someone who still has it. The new one replaces the old one.]] },
	},
	-- Warrior, Mage, Priest: written 17 Nov 2026 by mh-writer from docs/forever/<CLASS>_ROLES_2026-11-17.md (DB2 1.60.1.70938 + guides).
	WARRIOR = {
		{ band = 3, title = "Protection: tank", form = "defensive", body = [[
From level 10 (Defensive Stance, from a quest; the same quest gives Taunt and Sunder Armor). A **tank** is the one the enemies hit, so the rest of the group stays safe. You carry a one-handed weapon and a shield. **Threat** = how much an enemy wants to attack you; as a tank you need it on every enemy. The guides disagree on which tree levels fastest alone: some call Protection the fastest, others say it is slower alone. It gets going around level 16, once you have Shield Block next to Revenge.
**Simple order:**
1. Defensive Stance (**Ctrl-2**), Battle Shout (**Shift-X**) if you have the Rage. Bloodrage (**F1**) for Rage to start with.
2. Pull. **Pull** = hit one enemy from a distance so it comes to you. Charge (**R**) only works in Battle Stance (**Ctrl-1**); go back to Defensive Stance (**Ctrl-2**) after it. Before 14 (Tactical Mastery) that switch throws away your Rage, so pull with your ranged weapon (block D) then. With Vanguard (a talent, from 25) Charge works in Defensive Stance too.
3. Demoralizing Shout (**Shift-2**, from 14) early in a fight, also on one enemy that hits hard. Several enemies: Thunder Clap (**Shift-1**) whenever it is ready.
4. Rend (**Shift-Z**) if the enemy will live a while.
5. Shield Block (**Z**, from 16), and Revenge (**2**, from 14) as soon as it lights up.
6. Shield Slam (**3**, from 40) whenever it is ready.
7. Sunder Armor (**5**) on your main target; up to 5 stacks on a boss.
8. Taunt (**F**) when an enemy attacks someone else.
9. Rage left over: Heroic Strike (**1**) on one enemy, Cleave (**Shift-4**, from 20) on two or more.
**Per 10 levels:**
- 10: Defensive Stance (**Ctrl-2**), Taunt (**F**), Sunder Armor (**5**), Bloodrage (**F1**). Then Shield Bash (**E**) at 12, Revenge (**2**) and Demoralizing Shout (**Shift-2**) at 14, Shield Block (**Z**) at 16, Disarm (**V**) at 18.
- 20: Last Stand (**X**, a talent): 30% more max health for 20 seconds. Victory Rush (**F2**), Cleave (**Shift-4**). Then Intimidating Shout (**Shift-Q**) at 22, Vanguard (a talent, passive) at 25, Challenging Shout (**Shift-F**) at 26, Shield Wall (**C**) at 28. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Concussion Blow (**Shift-V**, a talent): a 5-second stun. Berserker Stance (**Ctrl-3**, from a quest). Then Bastion (a talent, passive) at 35.
- 40: Shield Slam (**3**, a talent). Plate Mail at the trainer: you can wear plate.
- 50: nothing new for this role. Stronger ranks of Shield Slam, Revenge, Sunder Armor and Thunder Clap.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Thinking Thunder Clap hits the whole pack. It hits 4 enemies; a fifth can run to the healer.
- Leaving enemies behind you. From behind you cannot block, dodge or parry, and Revenge does not light up.
- Taunt on an enemy that already attacks you. It does nothing then.]] },
		{ band = 1, title = "Arms: damage with one big weapon", form = "battle", body = [[
From level 1. You carry one big two-handed weapon and almost always stand in Battle Stance. The big steps are Sweeping Strikes at 30 and Mortal Strike at 40. A new weapon is your biggest gain. You have no heal of your own except Victory Rush (from 20), so food and bandages stay handy. The guides disagree on which tree levels fastest; all three work.
**Simple order:**
1. Battle Stance (**Ctrl-1**), Battle Shout (**Shift-X**) if you have the Rage.
2. Charge (**R**, from 4) to start. Bloodrage (**F1**, from 10) when you are low on Rage.
3. Rend (**Shift-Z**, from 4), if the enemy will live a while.
4. Overpower (**2**, from 12) as soon as it lights up.
5. Mortal Strike (**3**, from 40) whenever it is ready; keep 30 Rage for it.
6. Slam (**Shift-C**, from 20) right after a normal swing.
7. Enemy below 20% health: Execute (**4**, from 24), when you do not need the Rage for the next enemy.
8. Victory Rush (**F2**, from 20) after a kill, when you miss health.
9. Two enemies: Sweeping Strikes (**Q**, from 30), then Cleave (**Shift-4**, from 20). Before 30: Thunder Clap (**Shift-1**, from 6).
10. Rage left over: Heroic Strike (**1**).
**Per 10 levels:**
- 10: Heroic Strike (**1**), Charge (**R**), Rend (**Shift-Z**), Thunder Clap (**Shift-1**), Hamstring (**V**), Battle Shout (**Shift-X**), Bloodrage (**F1**). Then Overpower (**2**) at 12, Demoralizing Shout (**Shift-2**) at 14.
- 20: Victory Rush (**F2**), Cleave (**Shift-4**), Slam (**Shift-C**), Retaliation (**C**). Then Execute (**4**) at 24, Spearing Strike (**F3**, a talent, Battle Stance only) at 25: an extra hard hit on Giants, Dragonkin and mounted enemies, and it knocks riders off their mount. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Sweeping Strikes (**Q**, a talent, Battle Stance only): your next 5 hits also hit an enemy next to your target. Berserker Stance (**Ctrl-3**, from a quest) with Intercept (**R**) and Berserker Rage (**Shift-V**). Then Improved Slam (a talent, passive) at 35, Whirlwind (**2** in Berserker Stance) at 36, Pummel (**E** in Berserker Stance) at 38.
- 40: Mortal Strike (**3**, a talent): the enemy gets 50% less healing for 10 seconds. Plate Mail at the trainer.
- 50: Recklessness (**Q** in Berserker Stance). Stronger ranks of Mortal Strike.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Pressing Heroic Strike (**1**) all the time. That swing gives no Rage, so nothing is left for Mortal Strike or Overpower.
- Slam (**Shift-C**) at a random moment before the Improved Slam talent (35): a 1.5-second cast that delays your normal swing. The guides disagree; Icy Veins uses it right after a normal swing.
- Looking for an interrupt on **E** with a two-handed weapon. Shield Bash needs a shield; your interrupt is Pummel (38, Berserker Stance).]] },
		-- playAs (30 Nov 2026, Warrior check F1): until you know playAsUntil, the panel shows the order of that band
		{ band = 2, title = "Fury: damage with two weapons", form = "berserker", playAs = 1, playAsUntil = "Whirlwind", body = [[
A weapon in each hand, from level 20 (Dual Wield at the trainer). Until then, use your best weapon (a two-handed one is fine) and play as Arms. Fury gets really strong with Whirlwind (36) and Bloodthirst (40). You need two good weapons. Whirlwind, Pummel, Intercept and Berserker Rage only work in Berserker Stance, so you change stance often.
**Simple order (from 36; before that, play as Arms):**
1. Battle Shout (**Shift-X**) if you have the Rage.
2. Charge (**R**) in Battle Stance (**Ctrl-1**), then Bloodrage (**F1**) for Rage.
3. Death Wish (**Shift-3**, from 30) on a strong enemy.
4. Berserker Stance (**Ctrl-3**, from 30): Whirlwind (**2**, from 36) whenever it is ready.
5. Bloodthirst (**3**, from 40) whenever it is ready. The guides differ on which of these two comes first.
6. Enemy below 20% health: Execute (**4**, from 24).
7. Victory Rush (**F2**, from 20) after a kill, when you miss health.
8. Rage left over: Heroic Strike (**1**); on two enemies Cleave (**Shift-4**, from 20).
9. Low on Rage and health to spare: Reckless Swings (**Shift-F1**, from 25; it costs health).
**Per 10 levels:**
- 10: nothing new for this role: you play as Arms, with one weapon.
- 20: Dual Wield at the trainer: now a weapon can go in your other hand. Piercing Howl (**Shift-R**, a talent): slows all enemies near you. Victory Rush (**F2**), Cleave (**Shift-4**). Then Execute (**4**) at 24, Reckless Swings (**Shift-F1**, a talent) at 25. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Death Wish (**Shift-3**, a talent). Berserker Stance (**Ctrl-3**, from a quest) with Intercept (**R**) and Berserker Rage (**Shift-V**). Then Whirlwind (**2** in Berserker Stance) at 36, Pummel (**E** in Berserker Stance) at 38.
- 40: Bloodthirst (**3**, a talent; you need Death Wish first). It does not heal; it makes you run faster. Plate Mail at the trainer.
- 50: Recklessness (**Q** in Berserker Stance). Stronger ranks of Bloodthirst.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Playing Fury with one good weapon and a bad second one.
- Looking for Whirlwind (**2**) in Battle Stance. It only works in Berserker Stance, and there Rend and Thunder Clap do not work.
- Death Wish (**Shift-3**) in a fight you might lose. For 30 seconds you also take 5% more damage.]] },
	},
	MAGE = {
		{ band = 1, title = "Arcane: damage from a distance", body = [[
From level 8 (Arcane Missiles). Arcane Blast is a talent, 20 at the earliest; until then you play like any mage, with Frostbolt, Fireball and Arcane Missiles. The guides differ: some call Arcane strong for levelling, most advise Frost and call Arcane hungry for mana. Its tree has no slows, so it is the weakest at keeping enemies away. A **channel** is a spell that runs while you stand still; moving stops it. Arcane Missiles is one.
**Simple order:**
1. Open with Frostbolt (**2**): the enemy then comes slowly.
2. Arcane Wrath (**Shift-F1**, from 25) whenever it is ready.
3. Arcane Blast (**1**, from 20): one or two, on a boss up to four. Each one makes the next cost more mana.
4. Arcane Missiles (**3**). Missile Barrage (from 15) lights up? Then right away: free and twice as fast.
5. Enemy close to you? Frost Nova (**V**, from 10), step away.
6. Almost dead: your wand (**Ctrl-3**, until 40) or Fire Blast (**5**).
7. Tough enemy or boss: Presence of Mind (**Shift-3**, from 30), then Arcane Wrath for a big instant hit. From 40 also Arcane Power (**Q**).
Several enemies: Frost Nova (**V**), then Arcane Explosion (**Shift-2**, from 14). Low on mana? Evocation (**F1**, from 20).
**Per 10 levels:**
- 10: Frost Nova (**V**). First talent: Improved Channeling (5 points; with all 5, Arcane Missiles is no longer cut short when you are hit, and Arcane Blast and Arcane Wrath have a 70% chance not to lose cast time). Then Arcane Explosion (**Shift-2**) at 14, Missile Barrage (a talent, passive) at 15. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 20: Arcane Blast (**1**, a talent). Blink (**R**), Evocation (**F1**), Mana Shield (**Z**). Then Counterspell (**E**) at 24, Arcane Wrath (**Shift-F1**, a talent; you need Arcane Blast first) at 25.
- 30: Presence of Mind (**Shift-3**, a talent): your next spell with a cast under 10 seconds is instant. Ice Armor (**Shift-Z**). Then Mage Armor (block D) at 34.
- 40: Arcane Power (**Q**, a talent; you need Presence of Mind first): for 15 seconds your spells do 30% more damage, but cost 30% more mana. Frostfire Bolt takes **Ctrl-3**: put your wand (Shoot) on your own Alt key.
- 50: stronger ranks of Arcane Blast and Arcane Missiles; nothing new for this role.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Pressing Arcane Blast again and again. Each one makes the next cost 100% more mana; you run dry fast.
- Moving during Arcane Missiles. It is a channel: moving stops it.
- Arcane Power on a normal enemy. It also makes your spells cost more, and it has a 3-minute cooldown.]] },
		{ band = 2, title = "Fire: damage from a distance", body = [[
From level 1 (Fireball). Pyroblast is a talent, 20 at the earliest. The real Fire play starts with Heating Up (25 at the earliest); before that, Pyroblast is only an opener. The guides say Fire does the most damage on one enemy, and levels fast but with more risk than Frost: it has no freezes of its own. A **crit** is a lucky, stronger hit.
**Simple order:**
1. Open from far away with Pyroblast (**4**, from 20). Before that: Fireball (**1**).
2. Fireball (**1**) as your normal spell. Then Arcane Missiles (**3**, level 8 to 11): more damage per second than Fireball, but it costs more mana.
3. Fire Blast (**5**, from 6) whenever it is ready. From 25 each Fire Blast gives a Heating Up stack.
4. Three Heating Up stacks (from 25)? Pyroblast (**4**).
5. Enemy close: Scorch (**Ctrl-1**, from 22) instead of Fireball, or Frost Nova (**V**, from 10) and step away. From 30: Blast Wave (**F3**) while the enemy is still right next to you (it only hits around you).
6. Almost dead: your wand (**Ctrl-3**, until 40) or Fire Blast.
7. Elite or boss, from 40: Combustion (**Q**).
Several enemies: Frost Nova (**V**), step away, then Flamestrike (**Shift-4**, from 16). Its damage breaks Frost Nova, so step away before you cast. Blast Wave (**F3**, from 30) only hits enemies right around you: use it when they reach you again.
**Per 10 levels:**
- 10: Frost Nova (**V**). First talent: Accelerant (Fireball casts faster). Then Ignite and Impact (talents) at 15, Flamestrike (**Shift-4**) at 16. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 20: Pyroblast (**4**, a talent): a 6-second cast, so only as an opener. Blink (**R**), Evocation (**F1**), Fire Ward (**F4**), Mana Shield (**Z**). Then Scorch (**Ctrl-1**) at 22, Counterspell (**E**) at 24, Heating Up (a talent, passive; you need Pyroblast first) at 25: a crit with Fireball, Frostfire Bolt, Fire Blast or Scorch makes your next Pyroblast 25% faster, up to 3 stacks.
- 30: Blast Wave (**F3**, a talent): instant, around you; enemies are 50% slower for 6 seconds. Critical Mass (a talent). Ice Armor (**Shift-Z**). Then Fire Power (a talent) at 35.
- 40: Combustion (**Q**, a talent; you need Critical Mass first). Frostfire Bolt takes **Ctrl-3**: put your wand (Shoot) on your own Alt key.
- 50: stronger ranks of Fireball, Pyroblast, Blast Wave and Frostfire Bolt; nothing new for this role.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Casting Pyroblast when the enemy is already at you. A 6-second cast is too slow then.
- Thinking three Heating Up stacks make Pyroblast instant. It is still a 1.5-second cast: stand still.
- Looking for an Ice Block. Fire has none. Your way out: Frost Nova (**V**), Blink (**R**), Blast Wave (**F3**).]] },
		{ band = 3, title = "Frost: damage from a distance", body = [[
From level 4 (Frostbolt); Frost Nova comes at 10. Ice Lance is a talent, 20 at the earliest. For levelling it is the first choice of most guides: they call it the safest. It really gets going around 30. **Frozen** = the enemy is frozen in place and cannot move.
**Simple order:**
1. Frostbolt (**2**) from as far away as you can. Every hit slows the enemy. Then Arcane Missiles (**3**, level 8 to 13): more damage per second, but it does not slow the enemy and it costs more mana.
2. Enemy Frozen (by Frost Nova, or by the Frostbite talent)? Ice Lance (**F**, from 20).
3. Enemy close? Frost Nova (**V**, from 10), step away, Frostbolt, then Ice Lance.
4. Fingers of Frost lights up (from 30)? Ice Lance.
5. Ice Lance not ready and the enemy is close: Cone of Cold (**Shift-F**, from 26).
6. Almost dead: your wand (**Ctrl-3**, until 40) or Fire Blast (**5**, from 6).
Several enemies (from 14): Frost Nova (**V**), Cone of Cold (**Shift-F**, from 26), Arcane Explosion (**Shift-2**). Blizzard (**Shift-1**, from 20): step away from the frozen enemies first, because its damage breaks Frost Nova. The damage of Cone of Cold and Arcane Explosion can break it too. In trouble: Ice Block (**C**, from 25), Blink (**R**, from 20).
**Per 10 levels:**
- 10: Frost Nova (**V**). First talent: Improved Frostbolt (a shorter cast). Then Frostbite (a talent) at 15: your slows can freeze the enemy for 5 seconds. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 20: Ice Lance (**F**, a talent): 300% more damage on a Frozen enemy. Blizzard (**Shift-1**), Blink (**R**), Evocation (**F1**), Mana Shield (**Z**). Then Frost Ward (**F2**) at 22, Counterspell (**E**) at 24, Ice Block (**C**, a talent) at 25, Cone of Cold (**Shift-F**) at 26.
- 30: Cold Snap (**Shift-C**, a talent): resets the cooldown of your other Frost spells; its own cooldown is 10 minutes. Fingers of Frost (a talent; you need Ice Lance first): your next 2 spells act as if the enemy is Frozen. Ice Armor (**Shift-Z**). Then Winter's Chill (a talent) at 35.
- 40: Ice Barrier (**X**, a talent; you need Cold Snap first): a shield that soaks up damage. Frostfire Bolt takes **Ctrl-3**: put your wand (Shoot) on your own Alt key.
- 50: stronger ranks of Frostbolt, Cone of Cold, Ice Armor, Ice Barrier and Blizzard; nothing new for this role.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Ice Lance on an enemy that is not Frozen. Then it is a small hit.
- Pressing Fire Blast just before a freeze. Fire Blast and Ice Lance share one 8-second cooldown.
- Using Cold Snap for nothing. It has a 10-minute cooldown: keep it for when things go wrong.]] },
	},
	PRIEST = {
		{ band = 1, title = "Discipline: healer", healer = true, body = [[
From level 1: Lesser Heal is there from the start. Its own spells come later: Soul Warding at 25 and Penance at 30, both at the earliest. In a group it is strongest at healing one person, the tank. Levelling alone works with Smite, Holy Fire and your wand, later Penance; the guides disagree on whether it is faster than Shadow. **Weakened Soul**: after a Power Word: Shield, the same person cannot get a new shield for 15 seconds. Alone: Shield (**Z**), Holy Fire (**4**, from 20), Smite (**1**), Mind Blast (**3**), Shadow Word: Pain (**2**), Penance if you do not need it to heal, then your wand (**5**).
**Simple order (in a group):**
1. Power Word: Shield (**Z**, from 6) on the tank, just before the pull. **Pull** = the first hit that starts a fight.
2. Renew (**F4**, from 8) on the tank.
3. Penance (**Shift-F1**, from 30) on whoever is hurt, every time it is ready.
4. Your big heal (**C**) for normal damage.
5. Flash Heal (**F2**, from 20) when C is too slow.
6. More people hurt: Prayer of Healing (**Shift-2**, from 30).
7. Inner Focus (**F1**, from 20) before an expensive heal. Power Infusion (**Q**, from 40) on a caster: you always get it too.
**Per 10 levels:**
- 10: Lesser Heal (**C**), Power Word: Shield (**Z**), Renew (**F4**), Resurrection (**F3**, outside a fight only), Smite (**1**). Then Inner Fire (**Shift-Z**) at 12, Cure Disease (**Shift-C**) at 14, Heal (**C**) at 16, Dispel Magic (**Shift-V**) at 18.
- 20: Flash Heal (**F2**), Holy Fire (**4**), Fear Ward (block D). Inner Focus (**F1**, a talent): your next spell costs no mana and crits more often; cooldown 3 minutes. Then Soul Warding (a talent, passive) at 25: Shield has no cooldown and costs 60% less mana. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Penance (**Shift-F1**, a talent): heals a friend or hurts an enemy; cooldown 12 seconds. Prayer of Healing (**Shift-2**), Divine Spirit (block D). Then Abolish Disease (**Shift-C**) at 32, Divine Aegis (a talent, passive) at 35.
- 40: Power Infusion (**Q**, a talent; you need Penance first): 20% more spell damage and healing; cooldown 3 minutes. Greater Heal takes over **C**.
- 50: stronger ranks of Penance, Prayer of Healing, Flash Heal and Renew. Prayer of Fortitude (**Shift-X** in a group) at 48, from a rare book, not the trainer.
- 60: stronger ranks again, and Prayer of Spirit (block D): Divine Spirit for your whole group; it costs a Sacred Candle.
**Beginner mistakes:**
- Shielding the same player twice in a row. Weakened Soul stops it. It is per player: someone else can get a shield right away.
- Penance on an enemy to heal your group. It heals or hurts, not both.
- Prayer of Healing on the wrong player. It heals the group of the player you pick.]] },
		{ band = 2, title = "Holy: healer", healer = true, body = [[
From level 1: Lesser Heal is there from the start. Holy is the group healer. Alone it levels slowly: the guides advise questing with Smite and your wand, and healing in dungeons. Its own spells come late: Holy Nova at 20 and Prayer of Mending at 40, both at the earliest.
**Simple order (in a group):**
1. Renew (**F4**, from 8) on the tank as the pull starts. **Pull** = the first hit that starts a fight.
2. Prayer of Mending (**Ctrl-2**, from 40) on the tank before the pull, and again every time it is ready.
3. Your big heal (**C**) for normal damage.
4. Flash Heal (**F2**, from 20) when C would come too late.
5. Whole group hurt: Prayer of Healing (**Shift-2**, from 30). Holy Nova (**Shift-1**, from 20) only when everyone stands right next to you; it costs a lot of mana.
6. Power Word: Shield (**Z**, from 6) to win time.
7. An enemy attacks you: Fade (**F**, from 8).
**Per 10 levels:**
- 10: Lesser Heal (**C**), Power Word: Shield (**Z**), Renew (**F4**), Resurrection (**F3**, outside a fight only). Then Inner Fire (**Shift-Z**) at 12, Cure Disease (**Shift-C**) at 14, Heal (**C**) at 16, Dispel Magic (**Shift-V**) at 18.
- 20: Holy Nova (**Shift-1**, a talent): instant; hurts enemies around you and heals your group, without threat. Flash Heal (**F2**), Holy Fire (**4**), Fear Ward (block D). Then Holy Binding (a talent, passive) at 25: Flash Heal on someone else heals you for half. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Prayer of Healing (**Shift-2**), Divine Spirit (block D). Spirit of Redemption (a talent, passive). Then Abolish Disease (**Shift-C**) at 32, Spiritual Healing (a talent, passive) at 35.
- 40: Prayer of Mending (**Ctrl-2**, a talent; you need Spirit of Redemption first): it heals as soon as the target takes damage, then jumps to another group member, up to 5 times; cooldown 10 seconds. Greater Heal takes over **C**.
- 50: stronger ranks of Prayer of Mending, Holy Nova, Prayer of Healing and Renew. Prayer of Fortitude (**Shift-X** in a group) at 48, from a rare book, not the trainer.
- 60: stronger ranks again, and Prayer of Spirit (block D): Divine Spirit for your whole group; it costs a Sacred Candle.
**Beginner mistakes:**
- Prayer of Healing on the wrong player. It heals the group of the player you pick, not your own.
- Flash Heal for everything. It is fast but expensive; keep it for emergencies.
- Holy Nova on a group that stands far away. It only works right around you, and it costs a lot.]] },
		{ band = 3, title = "Shadow: damage from a distance", body = [[
From level 4 (Shadow Word: Pain); Mind Blast comes at 10. Mind Flay is a talent, 20 at the earliest; Shadowform at 40. Most guides level as Shadow; some play Discipline until 40. Early on, your wand does much of the work. Shadow has no spell that hits many enemies at once. A **DoT** is damage in small bits over a few seconds. A **channel** is a spell that runs while you stand still.
**Simple order:**
1. Power Word: Shield (**Z**, from 6) on yourself, if the enemy will reach you.
2. Mind Blast (**3**, from 10) from far away, to start.
3. Shadow Word: Pain (**2**).
4. Devouring Plague (**Shift-3**, from 20) on an enemy that will live a while.
5. Mind Flay (**1**, from 20), and let it run to the end. Before that: Smite (**1**).
6. Finish with your wand (**5**).
Low on mana? Skip Devouring Plague and Mind Flay, and use your wand sooner. Shadow Word: Death (**Shift-4**, from 32) only when it will kill the enemy: if it lives, you lose 30% of your maximum health. From 40: Shadowform (**Ctrl-1**) on before the first pull, and leave it on.
**Per 10 levels:**
- 10: Mind Blast (**3**), cooldown 8 seconds. You already have Smite (**1**), Shadow Word: Pain (**2**), Power Word: Shield (**Z**), Fade (**F**) and your wand (**5**). Then Inner Fire (**Shift-Z**) at 12, Psychic Scream (**V**) at 14.
- 20: Mind Flay (a talent): takes over key **1** from Smite. Devouring Plague (**Shift-3**): a DoT that also heals you; cooldown 24 seconds. Then Vampiric Embrace (**Ctrl-3**, a talent) at 25: you are healed for 20% of your Shadow damage, and the rest of your group for 10%. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Silence (**E**, a talent): your **interrupt** (it stops an enemy's spell); cooldown 45 seconds. Mind Control (**Shift-F**), Divine Spirit (block D). Then Shadow Word: Death (**Shift-4**) at 32, Levitate (**R**) at 34.
- 40: Shadowform (**Ctrl-1**, a talent; you need Vampiric Embrace first): 10% more Shadow damage, Shadow spells cost half, 15% less physical damage taken, but no healing spells. Before that: Darkness (a talent, passive) at 35.
- 50: stronger ranks of Mind Flay, Mind Blast, Shadow Word: Pain, Devouring Plague and Shadow Word: Death. Prayer of Fortitude (**Shift-X** in a group) at 48, from a rare book, not the trainer.
- 60: stronger ranks of Mind Flay and Devouring Plague, and Prayer of Spirit (block D): Divine Spirit for your whole group; it costs a Sacred Candle.
**Beginner mistakes:**
- Shadow Word: Death on an enemy with lots of health. If it does not die, you lose 30% of your maximum health.
- Stopping Mind Flay early. With the Improved Mind Flay talent the last tick is the strongest.
- Opening with Mind Blast in a group. It causes a lot of threat (how much an enemy wants to attack you): let the tank go first. If an enemy attacks you: Fade (**F**).]] },
	},
	-- Rogue: written 17 Nov 2026 by mh-writer from docs/forever/ROGUE_ROLES_2026-11-17.md (DB2 1.60.1.70938 + guides).
	ROGUE = {
		{ band = 1, title = "Assassination: daggers and poison", body = [[
From level 1 (Sinister Strike and Eviscerate). You fight up close, with daggers and poison. You use **Energy**, which fills up by itself. Your hits give **combo points** (up to 5) on the enemy you hit; a **finisher** spends them all. Mutilate is a talent, 40 at the earliest, and needs a dagger in each hand. Until then you play with Backstab or Sinister Strike. The guides do not call this the easiest start: the big step only comes with Mutilate.
**Simple order:**
1. From 20: poison on both weapons (items, on block D).
2. Wait for full Energy. From 18 (Poised) your first attack then costs 10 Energy less.
3. Stealth (**Shift-R**), walk behind the enemy. **Stealth** = sneak, so the enemy does not see you. Open with Ambush (**2**, from 18, dagger in your main hand). No dagger, or an enemy that will live long: Garrote (**1**, from 14). Strong enemy: Cheap Shot (**V**, from 26), a 4-second stun.
4. Combo points: Backstab (**2**, from 4) when you stand behind the enemy, otherwise Sinister Strike (**1**). Mutilate (**1**, from 40), 2 points each time; then it is your only builder.
5. Shank (**Shift-3**, from 24) whenever it is ready. With Venom (from 30) each Shank makes your poison stronger for 6 seconds.
6. Finisher: Slice and Dice (**Shift-4**, from 10) in a long fight; otherwise Eviscerate (**4**) with 5 combo points. Rupture (**5**, from 20) on an enemy that will live long (an elite, a boss).
7. Cold Blood (**F1**, from 25) whenever it is ready, just before an Eviscerate with 5 combo points.
**Per 10 levels:**
- 10: you already have Sinister Strike (**1**), Eviscerate (**4**), Backstab (**2**), Stealth (**Shift-R**), Gouge (**Shift-Q**) and Evasion (**Z**). New at 10: Slice and Dice (**Shift-4**), Sprint (**R**), Sap (**Shift-Q** in Stealth), and a weapon in each hand (Dual Wield). Then Kick (**E**) at 12, Garrote (**1** in Stealth) and Expose Armor (**Shift-Z**) at 14, Feint (**F**) at 16, Ambush (**2** in Stealth) and Poised (passive) at 18.
- 20: Rupture (**5**). Poisons, from a quest. Then Vanish (**X**) at 22, Shank (**Shift-3**) at 24, Cold Blood (**F1**, a talent) at 25: your next Sinister Strike, Backstab, Ambush, Eviscerate or Mutilate is sure to crit (**crit** = a lucky, stronger hit); cooldown 3 minutes. Cheap Shot (**V** in Stealth) at 26. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Venom (a talent, passive: no key): each Shank gives your poison 30% more damage and 20% more chance to land, for 6 seconds. Kidney Shot (**V**). Then Blind (**Shift-V**) at 34, Seal Fate (a talent, passive) at 35: a crit with an attack that gives combo points can give you an extra point (a 33% chance per talent point, so always with all 3).
- 40: Mutilate (**1**, a talent; you need Venom first): 60 Energy, hits with both daggers, 2 combo points, 50% more damage on a poisoned enemy. Then Slice and Dice rank 2 at 42, Shank rank 2 at 44.
- 50: Mutilate rank 2 and Kidney Shot rank 2; nothing new for this role.
- 60: Mutilate rank 3 and stronger ranks; nothing new for this role.
**Beginner mistakes:**
- Mutilate without daggers. It needs a dagger in each hand: get your second dagger before level 40.
- Forgetting Shank. Venom only works through Shank.
- Switching to another enemy with combo points on the old one. The points do not come along.]] },
		{ band = 2, title = "Combat: steady damage with any weapon", body = [[
From level 1 (Sinister Strike and Eviscerate). You do not need to stand behind the enemy: your main hit is Sinister Strike. It works with any one-handed weapon: a sword, axe, mace, fist weapon or dagger. Several guides call Combat the easiest tree to level alone. They advise a slow weapon in your main hand and a fast one in your other hand. You use **Energy**, which fills up by itself; your hits give **combo points**, and a **finisher** spends them. Blade Flurry (30 at the earliest) is the only thing a Rogue has against two enemies at once.
**Simple order:**
1. Wait for full Energy (Poised, from 18).
2. Open from Stealth (**Shift-R**) with Cheap Shot (**V**, from 26), a 4-second stun; you do not have to stand behind the enemy. Before 26, or when the enemy cannot be stunned: Garrote (**1**, from 14), from behind. Just walking up and attacking is fine too.
3. Sinister Strike (**1**) for combo points.
4. Riposte (**Shift-F1**, from 20) as soon as it lights up: that happens after you parry an attack.
5. Shank (**Shift-3**, from 24) when it is ready.
6. Finisher: Slice and Dice (**Shift-4**, from 10) in a long fight; otherwise Eviscerate (**4**) with 5 combo points. The guides differ on how early to keep Slice and Dice up.
7. Two enemies: Blade Flurry (**Shift-1**, from 30). A hard fight: Adrenaline Rush (**Q**, from 40). Losing? Evasion (**Z**, from 8).
**Per 10 levels:**
- 10: you already have Sinister Strike (**1**), Eviscerate (**4**), Stealth (**Shift-R**), Gouge (**Shift-Q**) and Evasion (**Z**). New at 10: Slice and Dice (**Shift-4**), Sprint (**R**), Sap (**Shift-Q** in Stealth), and a weapon in each hand. Then Kick (**E**) at 12, Garrote (**1** in Stealth) and Expose Armor (**Shift-Z**) at 14, Feint (**F**) at 16, Poised (passive) at 18.
- 20: Riposte (**Shift-F1**, a talent; you need Deflection first): only works right after you parry an attack. 10 Energy, and the enemy is disarmed for 6 seconds. Rupture (**5**), and Poisons from a quest. Then Vanish (**X**) at 22, Shank (**Shift-3**) at 24, Flawless Execution (a talent, passive) at 25: Eviscerate costs 15 Energy less. Cheap Shot (**V** in Stealth) at 26. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Blade Flurry (**Shift-1**, a talent): for 15 seconds you attack 20% faster, and each hit also hits a second enemy nearby; cooldown 2 minutes. Hack and Slash (a talent, passive): a bonus that depends on your weapon. Kidney Shot (**V**). Then Blind (**Shift-V**) at 34, Flash of Steel (a talent, passive) at 35: Shank gives up to 15 Energy extra and is ready up to 2 seconds sooner.
- 40: Adrenaline Rush (**Q**, a talent; you need Blade Flurry first): for 15 seconds your Energy fills twice as fast; cooldown 5 minutes. Then Slice and Dice rank 2 at 42 (30% faster instead of 20%), Shank rank 2 at 44 (25 Energy back instead of 15).
- 50: Kidney Shot rank 2 and stronger ranks; nothing new for this role.
- 60: stronger ranks; nothing new for this role.
**Beginner mistakes:**
- Blade Flurry next to an enemy you took out with Sap, Gouge or Blind. The extra hits wake it up.
- Pressing Riposte when nothing was parried. It only works right after a parry.
- Backstab or Ambush with a sword, axe or mace. Both need a dagger in your main hand.]] },
		{ band = 3, title = "Subtlety: strike from Stealth", body = [[
From level 1 (Sinister Strike and Stealth). This tree fights from Stealth: a strong first hit, and many combo points before the fight really starts. **Stealth** = sneak, so the enemy does not see you. The guides say levelling alone goes slower than with Combat. Hemorrhage is a talent, 30 at the earliest: cheap, from the front, with any weapon, but with a dagger it hits harder. Death Mark is a talent, 40 at the earliest. Ambush and Backstab need a dagger in your main hand; Hemorrhage and Ghostly Strike do not.
**Simple order:**
1. Stealth (**Shift-R**). A second Humanoid nearby? Sap (**Shift-Q**, from 10). Sap does not break Stealth.
2. Premeditation (**Shift-C**, from 20): 2 combo points on the enemy. Then your first hit.
3. First hit: Garrote (**1**, from 14), from behind until you have both points in the Dirty Deeds talent. It needs no dagger. With a dagger, on an enemy that dies fast: Ambush (**2**, from 18), from behind. Strong enemy: Cheap Shot (**V**, from 26), a 4-second stun.
4. Ghostly Strike (**Shift-X**, from 25) and Shank (**Shift-3**, from 24) whenever they are ready. After Ghostly Strike, Garrote works for 7 seconds without Stealth; MH's key 1 does not switch for that, so cast it from your own bar.
5. Combo points: Hemorrhage (**1**, from 30); then it is your only builder. Before that: Backstab (**2**, from 4) when you stand behind the enemy, otherwise Sinister Strike (**1**).
6. Finisher: Death Mark (**Q**, from 40) is your main finisher, best while Rupture or Garrote is running. Before 40, or while it is on cooldown: Eviscerate (**4**) when the enemy is almost dead; Rupture (**5**, from 20) on an enemy that will live long; Slice and Dice (**Shift-4**, from 10) in a long fight.
7. Emergency: Vanish (**X**, from 22). Preparation (**F3**, from 30) makes Vanish and Evasion ready again right away.
**Per 10 levels:**
- 10: you already have Sinister Strike (**1**), Eviscerate (**4**), Backstab (**2**), Stealth (**Shift-R**), Gouge (**Shift-Q**) and Evasion (**Z**). New at 10: Sap (**Shift-Q** in Stealth), Slice and Dice (**Shift-4**), Sprint (**R**), and a weapon in each hand. Then Kick (**E**) at 12, Garrote (**1** in Stealth) at 14, Feint (**F**) at 16, Ambush (**2** in Stealth) and Poised (passive) at 18.
- 20: Premeditation (**Shift-C**, a talent): 2 combo points on your target; use them within 20 seconds, or they are gone; cooldown 2 minutes. Rupture (**5**), and Poisons from a quest. Then Vanish (**X**) at 22, Shank (**Shift-3**) at 24, Ghostly Strike (**Shift-X**, a talent) at 25: 40 Energy, 1 combo point, 15% more dodge for 7 seconds; cooldown 20 seconds. Cheap Shot (**V** in Stealth) at 26. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner.
- 30: Hemorrhage (**1**, a talent; you need Serrated Blades first): 35 Energy, 1 combo point, works from the front; for 15 seconds your Rupture and Garrote do more damage to that enemy. Preparation (**F3**, a talent): makes the cooldown of your other Rogue spells ready right away; its own cooldown is 10 minutes. You get one of these two at 30, the other at 31. Kidney Shot (**V**). Then Blind (**Shift-V**) at 34, Boot Knife (a talent, passive) at 35: Shank can give 2 combo points; when it does, your next finisher costs 10 Energy less.
- 40: Death Mark (**Q**, a talent; you need Preparation first): a finisher, 25 Energy, cooldown 10 seconds. For 6 seconds it saves part of your damage (more per combo point), then deals it in one go, up to a limit. Rupture and Garrote damage counts double. Then Slice and Dice rank 2 and Vanish rank 2 at 42, Shank rank 2 at 44, Death Mark rank 2 at 48.
- 50: Kidney Shot rank 2, Death Mark rank 3 at 56; nothing new for this role.
- 60: Death Mark rank 4 and stronger ranks; nothing new for this role.
**Beginner mistakes:**
- Ambush or Backstab without a dagger in your main hand, or from the front.
- Using Premeditation and then waiting. The 2 points are gone after 20 seconds, and the cooldown is 2 minutes.
- Death Mark without combo points. It is a finisher.]] },
	},
	-- Hunter: written 17 Nov 2026 by mh-writer from docs/forever/HUNTER_ROLES_2026-11-17.md (DB2 1.60.1.70938 + guides).
	HUNTER = {
		{ band = 1, title = "Beast Mastery: damage with your pet", body = [[
From level 10 (your pet, from the class quests). Your pet does most of the work: it keeps the enemy busy while you shoot from a distance. Most guides pick Beast Mastery for levelling: they call it the easiest and the fastest. Wowhead adds that all three trees work. New in Forever: Summon Hawk (a talent, 25 at the earliest) sends extra birds at your target. Weak spot: groups of enemies. Your pet can hold only one.
**Simple order:**
Before you start: Aspect of the Hawk on (**Shift-R**). The Deadly Aspects talent helps your shots only with the Hawk on.
1. Hunter's Mark (**1**).
2. Pet in (**Ctrl-1**), and wait until it has the enemy.
3. Serpent Sting (**2**).
4. Summon Hawk (**Shift-F1**, from 25): keep 2 hawks up all the time.
5. Aimed Shot (**4**, from 20) while you stand still. Two or more enemies: Multi-Shot (**Shift-1**, from 18) instead. They share one cooldown.
6. Auto Shot (**Shift-Z**) keeps going. Arcane Shot (**3**): before 25, just use it. From 25 only when you already have 2 hawks: it shares a cooldown with Summon Hawk.
7. Pet almost dead: Mend Pet (**F2**, from 12). Enemy on you: Intimidation (**Shift-3**, from 30) or Disengage (**Z**, from 20). Disengage is no jump: it makes the enemy want you less, up close, and stops your auto-attack. Real trouble: Feign Death (**X**, from 30).
8. Tough enemy: Bestial Wrath (**F1**, from 40) together with Rapid Fire (**Q**, from 26; cooldown 5 minutes; Rapid Killing makes it shorter).
**Per 10 levels:**
- 10: your pet, from the class quests. Aspect of the Hawk (**Shift-R**). First talents: Deadly Aspects, Endurance Training. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Mend Pet (**F2**) at 12, Multi-Shot (**Shift-1**) at 18.
- 20: Aimed Shot (**4**, from the trainer), Aspect of the Cheetah (**R**), Disengage (**Z**), Freezing Trap (**V**). Talents: Bestial Swiftness (your pet runs 30% faster; you need it for Intimidation), Unleashed Fury, Pathfinding.
- 30: Intimidation (**Shift-3**, a talent): your pet stuns the enemy for 3 seconds with its next hit; cooldown 1 minute. Feign Death (**X**). Before that: Summon Hawk (**Shift-F1**, a talent) at 25: a hawk stays 18 seconds, at most 2 at a time. Rapid Fire (**Q**) at 26.
- 40: Bestial Wrath (**F1**, a talent; all 30 points before it must be in Beast Mastery): your pet does 50% more damage for 18 seconds; cooldown 2 minutes. Volley (block D). Before that: Explosive Trap takes **Shift-2** at 34, Frenzy (a talent, passive) at 35.
- 50: stronger ranks of Summon Hawk, Aimed Shot and Mend Pet; nothing new for this role. After 40 the guides put your points in Marksmanship.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Shooting before your pet has the enemy. Then the enemy comes to you.
- Seeing Summon Hawk and Arcane Shot as two separate buttons. They share one cooldown: hawks first.
- Fighting in Aspect of the Cheetah or the Monkey. Deadly Aspects only helps your shots with the Hawk on.]] },
		{ band = 2, title = "Marksmanship: damage from a distance", body = [[
From level 10 (your pet and Aspect of the Hawk); Auto Shot you have from level 1. Your own shots do the work, from far away. Aimed Shot comes at 20 from the trainer: it is not a talent. Sniper Shot is a talent, 40 at the earliest: a 4-second cast that reaches up to 45 yards. The guides say levelling works, but slower than Beast Mastery: your pet holds the enemy less well, because you do more damage. In groups it is strong: Trueshot Aura helps your whole party or raid. Lone Wolf (a talent, 20 at the earliest) gives 15% more damage while you have no pet; for levelling, the guides keep the pet.
**Simple order:**
Before you start: Aspect of the Hawk (**Shift-R**) and Trueshot Aura (**Shift-X**, from 25) on.
1. Hunter's Mark (**1**). With a pet: pet in (**Ctrl-1**).
2. Serpent Sting (**2**). From 20 (Rapid Killing): the enemy should die with your Sting on it.
3. Enemy still far away: Sniper Shot (**Shift-4**, from 40) to open.
4. Aimed Shot (**4**, from 20) every time it is ready. Stand still.
5. Arcane Shot (**3**) in between, if your mana allows it.
6. Auto Shot (**Shift-Z**) keeps going.
7. Two or more enemies: Multi-Shot (**Shift-1**, from 18) instead of Aimed Shot. A big group: Volley (block D, from 40).
8. Enemy at you: Scatter Shot (**E**, from 30), then step away. Concussive Shot (**Shift-Q**) slows it.
9. Tough enemy: Rapid Fire (**Q**, from 26; cooldown 5 minutes; Rapid Killing makes it shorter) at the start.
**Per 10 levels:**
- 10: your pet, from the class quests. Aspect of the Hawk (**Shift-R**). First talents: Lethal Attacks, Hawk Eye, Improved Concussive Shot; from 15: Careful Aim, Efficiency, Improved Stings. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Multi-Shot (**Shift-1**) at 18.
- 20: Aimed Shot (**4**), from the trainer: a 2-second cast, cooldown 6 seconds, shared with Multi-Shot. Talents: Rapid Killing, Improved Arcane Shot, Lone Wolf. Aspect of the Cheetah (**R**), Disengage (**Z**), Freezing Trap (**V**).
- 30: Scatter Shot (**E**, a talent): the enemy is confused for 4 seconds, and any damage breaks it; cooldown 30 seconds. Feign Death (**X**). Before that: Trueshot Aura (**Shift-X**, a talent) at 25: more Ranged Attack Power for your party or raid within 45 yards, for 30 minutes. Rapid Fire (**Q**) at 26.
- 40: Sniper Shot (**Shift-4**, a talent; you need Trueshot Aura first): cooldown 15 seconds, and your next 3 shots reach 10 yards further. Volley (block D). Before that: Trueshot Aura rank 2 at the trainer at 32, Ranged Weapon Specialization (a talent, passive) at 35.
- 50: stronger ranks: Aimed Shot at 44 and 52, Sniper Shot at 48, Trueshot Aura and Volley at 50. The guides disagree on where your points go after 40.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Moving during Aimed Shot or Sniper Shot. They have a cast of 2 and 4 seconds.
- Multi-Shot on one enemy. Then Aimed Shot is gone for 6 seconds too.
- Sniper Shot when the enemy is already at you. It is a 4-second cast, and it does not work within 8 yards.]] },
		{ band = 3, title = "Survival: damage up close, with traps", body = [[
From level 10 (your pet); Raptor Strike you have from level 1. The real Survival play starts around 30. In Forever this is the melee Hunter: Raptor Strike, Mongoose Bite, Counterattack and Strider Kick, plus traps. You keep your pet and your ranged weapon: open from a distance, then step in. The guides call it the slowest of the three to level; until about 30 you play like any Hunter (pet in, shoot). It costs a lot of mana, and a big hit from you can pull the enemy off your pet. The guides disagree on which melee weapon is best.
**Simple order:**
Before you start: Aspect of the Hawk (**Shift-R**) while you shoot. From 30, Aspect of the Beast for fighting up close; with Survival chosen and "Swap keys" on it has its own key.
1. Hunter's Mark (**1**). Without the Mark, Expose Prey does not work.
2. Pet in (**Ctrl-1**).
3. Serpent Sting (**2**), then Arcane Shot (**3**) while the enemy comes, or while you walk to it.
4. A trap at your feet: Immolation Trap (**Shift-2**, from 16). From 34 that key is Explosive Trap, and Immolation Trap has no key: put it on your own bar if you want it.
5. Up close: Mongoose Bite (**Shift-C**, from 16) as soon as it lights up. Raptor Strike (**5**) every time it is ready. Strider Kick (from 30) every time it is ready; it shares a cooldown with Aimed Shot and Multi-Shot. The guides differ: some step back to shoot after Strider Kick, others stay close.
6. Counterattack (**Shift-V**, from 25 or 30; you need Deterrence first) right after a parry.
7. The enemy runs, or you want distance again: Wing Clip (**Shift-F**, from 12).
8. In trouble: Deterrence (**C**, from 20), Feign Death (**X**, from 30).
**Per 10 levels:**
- 10: your pet, from the class quests. Raptor Strike (**5**) you have from level 1. First talents: Improved Tracking (more damage against the kind of enemy you track: switch on the tracking for that kind, for example Track Beasts against animals), Deflection; from 15: Savage Strikes, Survivalist, Entrapment, Improved Wing Clip. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Wing Clip (**Shift-F**) at 12, Mongoose Bite (**Shift-C**) and Immolation Trap (**Shift-2**) at 16.
- 20: Deterrence (**C**, a talent): 25% more dodge and parry for 10 seconds; cooldown 5 minutes. Freezing Trap (**V**), Aimed Shot (**4**), Dual Wield (passive, trainer). Disengage (**Z**): no jump; it lowers your **threat** (how much an enemy wants to attack you) up close, and stops your auto-attack. Talents: Surefooted, Clever Traps.
- 30: Strider Kick (a talent): 100% weapon damage, then you run 30% faster for 3 seconds. Aspect of the Beast (trainer): more Melee Attack Power. With Survival chosen and "Swap keys" on, both have their own key; otherwise they are on block D. Feign Death (**X**). Before that: Counterattack (**Shift-V**, a talent; you need Deterrence first), from 25 or 30 (the sources differ): it becomes active after you parry, and holds the enemy in place for 5 seconds. Predator's Edge (a talent, passive) from 25. From 30, in the row of Strider Kick: Expose Prey, Resourcefulness, Survivalist's Discipline.
- 40: Lacerating Strikes (a talent, passive; you need Expose Prey first): Mongoose Bite also makes the enemy bleed. Before that: Explosive Trap takes **Shift-2** at 34, Lightning Reflexes (a talent, passive) at 35.
- 50: stronger ranks: Counterattack at 42 and 54, Mongoose Bite at 44, Explosive Trap at 44 and 54, Raptor Strike at 48, Aspect of the Beast at 50. The guides disagree on where your points go after 40.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Running straight in. Open from a distance (Mark, pet, Sting, a shot), then step in.
- Pressing Mongoose Bite or Counterattack when they do not light up. Mongoose Bite only works after a dodge (or through Expose Prey), Counterattack only after a parry.
- Staying in Aspect of the Hawk up close after level 30. The Hawk only helps your shots; the Beast gives Melee Attack Power.]] },
	},
	-- Shaman: written 17 Nov 2026 by mh-writer from docs/forever/SHAMAN_ROLES_2026-11-17.md (DB2 1.60.1.70938 + guides).
	SHAMAN = {
		{ band = 1, title = "Elemental: damage from a distance", body = [[
From level 1: Lightning Bolt is there from the start. Lightning and fire from a distance. Flame Shock comes at 10, Chain Lightning at 32. Lightning Mastery is a talent, 40 at the earliest. The guides level as Enhancement: Elemental works, but it costs a lot of mana (from 30 the talent Call of Thunder halves the cost of Lightning Bolt and Chain Lightning), you have to stand still to cast, and many enemies at once are hard.
**Simple order:**
Before you start: Lightning Shield (**Shift-Z**, from 8) on. Searing Totem (**5**, from 10, from a quest) down before the pull.
1. Open from a distance with Lightning Bolt (**1**).
2. Flame Shock (**2**, from 10) on an enemy that will live long.
3. Lightning Bolt (**1**) as your filler.
4. Three or more enemies: Fire Nova (**Shift-4**, from 12) and Chain Lightning (**Shift-1**, from 32) when they are ready.
5. Lightning Mastery (**Q**, from 40) for an elite or a big group.
6. Keep Earth Shock (**E**, from 4) for when the enemy casts: it interrupts the cast.
Low on health: Healing Wave (**C**). Enemy too close: Earthbind Totem (**V**, from 6) or Frost Shock (**4**, from 20).
**Per 10 levels:**
- 10: Lightning Bolt (**1**), Earth Shock (**E**, from 4), Lightning Shield (**Shift-Z**, from 8). Flame Shock (**2**), Searing Totem (**5**, from a quest). First talents: Convection, Concussion (passive). Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Fire Nova (**Shift-4**) and Purge (**Shift-Q**) at 12, Tremor Totem (**Shift-F**) at 18.
- 20: Frost Shock (**4**), Ghost Wolf (**R**), Call of the Elements (**Ctrl-1**). Elemental Focus (a talent, passive). Then Totemic Call (**Shift-R**) at 22. Earthbound (a talent) at 25: Earthbind Totem (**V**) holds enemies in place for 5 seconds, only at the moment you put it down. Magma Totem (block D) at 26.
- 30: Call of Thunder (a talent, passive). Grounding Totem (**X**), Call of the Ancestors (**Ctrl-2**), Reincarnation (passive). Lightning Overload (a talent, passive). Then Chain Lightning (**Shift-1**) at 32, Elemental Fury (a talent, passive) at 35.
- 40: Lightning Mastery (**Q**, a talent): for 15 seconds Lightning Bolt casts 0.5 seconds faster and Chain Lightning has no cooldown; cooldown 2 minutes. Call of the Spirits (**Ctrl-3**), Chain Heal (**Shift-2**). Mail armor at the trainer.
- 50: stronger ranks of your spells, for example Lightning Bolt, Chain Lightning, Flame Shock, Fire Nova and Searing Totem; nothing new for this role.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Earth Shock for damage in a group. It causes a lot of **threat** (how much an enemy wants to attack you). And it shares its cooldown with Flame Shock: after that you have no interrupt.
- Chain Lightning on one enemy. It costs a lot of mana and has a 6-second cooldown.
- Finishing every enemy with a spell. Mana is your limit: hit an enemy that is almost dead with your weapon.]] },
		{ band = 2, title = "Enhancement: damage up close", body = [[
From level 1: you hit with your weapon, with Rockbiter Weapon on it. The guides level as Enhancement: they call it the comfortable choice. Use a slow two-handed weapon. Stormstrike is a talent, 25 at the earliest; Windfury Weapon comes at 30 from the trainer. Mana is your limit: when it runs low, stop casting and keep hitting. One guide's advice for the weapon buff: Rockbiter Weapon alone, Flametongue Weapon in a group, Windfury Weapon from 30. In a small group Enhancement can tank for a while with Rockbiter Weapon (Spirit Weapons then gives more threat), but there is no taunt and no defensive cooldown.
**Simple order:**
Before you start: weapon buff on (block D), Lightning Shield (**Shift-Z**, from 8), Searing Totem (**5**, from 10, from a quest) or your totems down.
1. Pull with Lightning Bolt (**1**). **Pull** = hit one enemy from a distance so it comes to you.
2. Stormstrike (**1**, from 25) whenever it is ready.
3. Lightning Bolt (**1**) at 5 stacks of Maelstrom Weapon (from 35): then it is instant and free.
4. Flame Shock (**2**, from 10) on an enemy that will live 12 more seconds. Already burning, or the enemy will die sooner: Earth Shock (**E**, from 4). With Stormstrike (from 25), press it right after Stormstrike: then it hits harder. Against an enemy that casts spells, use no shock until it starts one, then Earth Shock (**E**) stops it.
5. Fire Nova (**Shift-4**, from 12) when a Fire totem is down and you have mana to spare; mostly against more enemies.
6. Rage of the Farseer (**Q**, from 40) for an elite or a big pull.
7. Otherwise just keep hitting.
After the fight: Healing Wave (**C**). Emergency during a fight: Lesser Healing Wave (**F2**, from 20).
**Per 10 levels:**
- 10: Rockbiter Weapon (block D), Lightning Bolt (**1**), Earth Shock (**E**, from 4), Lightning Shield (**Shift-Z**, from 8). Flame Shock (**2**), Searing Totem (**5**), Strength of Earth Totem (**Shift-X**), Flametongue Weapon (block D). First talents: Thundering Strikes and others (passive); Mental Dexterity (passive) from 15. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Fire Nova (**Shift-4**) at 12.
- 20: Ghost Wolf (**R**), Frost Shock (**4**), Lesser Healing Wave (**F2**), Call of the Elements (**Ctrl-1**). Shamanistic Focus (a talent, passive): Shocks and Lightning Shield cost 45% less mana. Then Stormstrike (**1**, a talent) at 25. Flurry (a talent, passive) from 25. Improved Ghost Wolf (a talent) from 25: Ghost Wolf casts faster (instant with both points) and works indoors too; the guides take it at very different levels. Magma Totem (block D) at 26.
- 30: Windfury Weapon (block D). Improved Stormstrike and Spirit Weapons (talents). Grounding Totem (**X**), Call of the Ancestors (**Ctrl-2**). Then Windfury Totem at 32 (no key: use the totem bar), Chain Lightning (**Shift-1**) at 32, Maelstrom Weapon (a talent, passive) at 35.
- 40: Rage of the Farseer (**Q**, a talent): you hit 30% faster for 25 seconds; only your weapon hits, not your spells. Cooldown 3 minutes. Not every guide takes it at 40: some first go into Restoration for mana. Call of the Spirits (**Ctrl-3**), mail armor, a stronger Windfury Weapon. Then Grace of Air Totem at 42 (no key: use the totem bar).
- 50: stronger ranks of your spells, for example Windfury Weapon, Rockbiter Weapon, Lightning Bolt and Strength of Earth Totem; nothing new for this role.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Lightning Bolt with fewer than 5 stacks of Maelstrom Weapon. It resets your swing timer. The stacks only work for Lightning Bolt (faster, cheaper and stronger): not heals, not Chain Lightning.
- Rockbiter Weapon in a group while you deal the damage, once you have Spirit Weapons. With Rockbiter you make 30% more threat, without it 30% less. Use Flametongue or Windfury.
- Looking for a taunt. The Shaman has none. Stoneclaw Totem (**F**) makes enemies attack the totem, not you.]] },
		{ band = 3, title = "Restoration: healer", healer = true, body = [[
From level 1: Healing Wave is there from the start, and it is your main heal while levelling. The guides do not advise levelling alone as Restoration (enemies die slowly), but it is good in a group. Between dungeons you quest with Lightning Bolt and Flame Shock. Riptide is a talent, 40 at the earliest. A Shaman can remove Poison and Disease from friends, but no curses and no magic (Purge only takes magic off an enemy).
**Simple order (in a group):**
Before you start: Water Shield (**Shift-Z**, from 20). Totems down: Call of the Elements (**Ctrl-1**, from 20), before the pull.
1. Riptide (**Shift-F1**, from 40) on the tank or on whoever takes damage.
2. Chain Heal (**Shift-2**, from 40) on that same target when more people are hurt.
3. Healing Wave (**C**) for one person or the tank.
4. Lesser Healing Wave (**F2**, from 20) when it has to be fast.
5. Emergency: Nature's Swiftness (**Shift-3**, from 30), then Healing Wave (**C**).
6. Mana Tide Totem (**F1**, from 25) when your mana runs out.
7. Nobody hurt: Lightning Bolt (**1**).
**Per 10 levels:**
- 10: Healing Wave (**C**). First talents: Improved Healing Wave (a faster Healing Wave), Tidal Focus (passive). Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Ancestral Spirit (**F3**, outside a fight) at 12, Cure Poison (**Shift-C**) at 16, Tremor Totem (**Shift-F**) at 18.
- 20: Lesser Healing Wave (**F2**), Healing Stream Totem (**F4**, from a quest), Call of the Elements (**Ctrl-1**), Ghost Wolf (**R**). Water Shield (**Shift-Z**, a talent): 3 water globes; when you are hit or one of your spells crits, you get 2% of your mana back per globe. It lasts 10 minutes. From then on Shift-Z casts Water Shield, not Lightning Shield. Then Cure Disease (**Shift-V**) at 22. Mana Tide Totem (**F1**, a talent) at 25: gives your group mana back; cooldown 5 minutes. Mana Spring Totem at 26 (no key: use the totem bar).
- 30: Nature's Swiftness (**Shift-3**, a talent): your next Nature spell with a cast under 10 seconds is instant; cooldown 3 minutes. Healing Way (a talent, passive). Grounding Totem (**X**), Call of the Ancestors (**Ctrl-2**), Reincarnation (passive). Then Purification (a talent, passive) at 35, a stronger Mana Tide Totem at 38.
- 40: Chain Heal (**Shift-2**). Riptide (**Shift-F1**, a talent; you need Healing Way first): it heals right away and then over 15 seconds, and a Chain Heal you cast directly on that target heals 50% more; cooldown 8 seconds. Call of the Spirits (**Ctrl-3**), mail armor.
- 50: stronger ranks of Riptide, Chain Heal, Healing Wave, Lesser Healing Wave, Mana Tide Totem and Healing Stream Totem; nothing new for this role.
- 60: stronger ranks again; nothing new for this role.
**Beginner mistakes:**
- Chain Heal on someone other than your Riptide target. The bonus only counts when you cast it directly on that target.
- Pressing only Nature's Swiftness. It heals nothing by itself: it makes your next Nature spell instant. Press Healing Wave right after.
- Trying to remove a curse. A Shaman cannot; only Poison (**Shift-C**) and Disease (**Shift-V**).]] },
	},
	-- Warlock: written 17 Nov 2026 by mh-writer from docs/forever/WARLOCK_ROLES_2026-11-17.md (DB2 1.60.1.70938 + guides).
	WARLOCK = {
		{ band = 1, title = "Affliction: damage over time", body = [[
From level 4 (Corruption) and 8 (Bane of Agony). You put DoTs on the enemy and let your demon hold it. Most guides level as Affliction. Siphon Life is a talent, 30 at the earliest. Wrack is a talent, 40 at the earliest: while you channel it, your Siphon Life, Corruption and Bane of Agony on that enemy tick 100% faster. Wrack does not heal you. One guide takes Demonic Sacrifice (**Shift-C**, a talent) at 41 and sacrifices the Felhunter: health back for 2 hours, and you play without a demon. Summoning any demon removes that buff.
**Simple order:**
1. Send your demon in (**Ctrl-1**).
2. Bane of Agony (**5**, from 8) to pull. Its damage starts low, so your demon gets the enemy.
3. Corruption (**2**). With Improved Corruption 5/5 it is instant (14 at the earliest).
4. Siphon Life (**F4**, from 30), only on an enemy that will live long.
5. Immolate (**3**) only on a tough enemy.
6. Tough enemy: add your curse (**Shift-V**). The guides differ on how early.
7. Filler: until about level 30 your wand (Shoot; not on the block, put it on your own bar), then Drain Life (**C**, from 14). The guides differ a little on when to switch.
8. Shadow Trance lights up (Nightfall, from 25)? Shadow Bolt (**1**): it is instant then.
9. From 40: Wrack (block D) instead of Drain Life when your health is fine. Put your DoTs on first.
10. More health than mana? Life Tap (**F**, from 6).
11. Need a Soul Shard? Drain Soul (**4**, from 10) as the last hit.
Two enemies: DoTs on the first, Fear (**V**, from 8) on it, then fight the second. Damage can break Fear, and the guides differ on DoTs before Fear.
**Per 10 levels:**
- 10: Drain Soul (**4**), Create Healthstone (block D), the Voidwalker (quest). You already have Shadow Bolt (**1**), Immolate (**3**), Corruption (**2**, 4), Curse of Weakness (**Shift-V**, 4), Life Tap (**F**, 6), Bane of Agony (**5**, 8) and Fear (**V**, 8). First talent: Improved Corruption or Suppression (the guides differ). Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Health Funnel (**F2**) at 12; Drain Life (**C**) and Corruption rank 2 (15 seconds) at 14; Improved Drains and Soul Harvest (talents, passive) from 15; Searing Pain (block D) and Create Soulstone at 18.
- 20: Amplify Curse (**Shift-3**, a talent): your next Curse of Weakness or Bane of Agony is 50% stronger, or your next Curse of Exhaustion 20%; use it within 30 seconds; cooldown 3 minutes. Curse of the Elements (**Shift-V**), Demon Armor (**Shift-Z**), Rain of Fire (**Shift-1**), the Succubus or Incubus (quest). Then Corruption rank 3 (18 seconds) and Drain Mana at 24. Curse of Exhaustion (**R**, a talent; you need Amplify Curse first) at 25: the enemy is 30% slower for 12 seconds. Nightfall (a talent, passive) at 25: a small chance that your next Shadow Bolt is instant. Banish (**Shift-Q**) at 28.
- 30: Siphon Life (**F4**, a talent): moves health from the enemy to you, for 30 seconds. Soul Siphon (a talent, passive): Drain Life, Drain Soul and Wrack do more for each of your Corruption, Siphon Life and Bane of Agony on the enemy. Drain Life rank 3, Hellfire (**Shift-2**), the Felhunter (quest). Then Shadow Ward (**Z**) at 32, Shadow Mastery (a talent, passive) at 35, Siphon Life rank 2 and Drain Life rank 4 at 38.
- 40: Wrack (block D, a talent; you need Siphon Life first): a 6-second channel that does damage every second and makes your DoTs on that enemy tick 100% faster. Howl of Terror (**Shift-F**), the Felsteed (quest). Then Death Coil (**X**) at 42, Soul Fire (**Q**) and Siphon Life rank 3 at 48.
- 50: Inferno (**F3**). Curse of the Elements rank 4. Otherwise stronger ranks.
- 60: Bane of Doom (**F1**): a big hit after 60 seconds; not on players. Otherwise stronger ranks.
**Beginner mistakes:**
- Putting Bane of Agony back on too early. Its strongest ticks come at the end.
- Using Wrack when you need health. Wrack does not heal; Drain Life does.
- Curse of Recklessness on the enemy you want to Fear. That enemy ignores Fear.]] },
		{ band = 2, title = "Demonology: damage with your demon", body = [[
From level 1 (the Imp), really from 10 (the Voidwalker). Your demon does much of the work, and the talents make it stronger. The guides differ on when to go into this tree: some go in from 10, others level as Affliction first and switch around 26 or 27. Demonic Sacrifice (20 at the earliest) only pays off with Demonic Pact (40 at the earliest). Before that, any demon you summon removes the buff.
**Simple order:**
1. Send your demon in (**Ctrl-1**), and let it hit first.
2. From 30: Soul Link (**Shift-X**) on, and again after every summon.
3. From 25 (Demonic Brand): Searing Pain (block D) on your demon's enemy. Again when the brand is gone (10 seconds). Before Demonic Brand: no Searing Pain.
4. Bane of Agony (**5**, from 8) and Corruption (**2**, from 4) on enemies that live long enough. Corruption has a 2-second cast here.
5. Filler: your wand (not on the block, put it on your own bar) or Shadow Bolt (**1**). Drain Life (**C**, from 14) when you need health.
6. Demon almost dead: Health Funnel (**F2**, from 12). It costs your own health.
7. Life Tap (**F**, from 6). With Demonic Energies your demon gets mana too.
8. From 40 (Demonic Pact): Demonic Sacrifice (**Shift-C**) on one demon, then summon a different one (block D). The buff lasts 2 hours. The guides differ on which demon to sacrifice.
9. From 48, with Decimation: enemy under 35% health? Shadow Bolt or Searing Pain, then Soul Fire (**Q**): faster, and no Soul Shard.
**Per 10 levels:**
- 10: the Voidwalker (quest; costs 1 Soul Shard). Its Torment gives **threat** (how much an enemy wants to attack it). Drain Soul (**4**) for shards. First talents: Unholy Power, Demonic Embrace, Improved Imp, Improved Health Funnel (passive). Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Health Funnel (**F2**) at 12; Demonic Energies, Fel Vitality and Improved Voidwalker (talents, passive) from 15; Sacrifice (Voidwalker, a book from the Demon Trainer) at 16; Consume Shadows (Voidwalker, book) and Searing Pain (block D) at 18.
- 20: Demonic Sacrifice (**Shift-C**, a talent): you sacrifice your demon for a buff of 2 hours. Imp: 15% more Shadow damage. Succubus or Incubus: 15% more Fire damage. Voidwalker: mana back. Felhunter: health back. Master Summoner (a talent, passive): summons are faster and cheaper. The Succubus or Incubus (quest). Demon Armor (**Shift-Z**). Torment rank 2 (Voidwalker, book). Then Suffering (Voidwalker, book) at 24. Fel Domination (**Shift-F1**, a talent; you need Master Summoner first) at 25: your next Imp, Voidwalker, Succubus, Incubus or Felhunter summon is 6 seconds faster and costs 50% less mana (the Soul Shard is still needed); cooldown 5 minutes. Demonic Brand and Decimation (talents, passive) from 25.
- 30: Soul Link (**Shift-X**, a talent; you need Demonic Sacrifice first): 30% of the damage on you goes to your demon, and you both do 3% more damage. It lasts as long as your demon is there. The Felhunter (quest; Spell Lock at 36). Demonic Knowledge (a talent, passive). Then Master Demonologist (a talent, passive) from 35.
- 40: Demonic Pact (a talent, passive; you need Soul Link first): the Demonic Sacrifice buff stays when you summon a different demon. Only now does Demonic Sacrifice pay off. Howl of Terror (**Shift-F**), the Felsteed (quest). Then Death Coil (**X**) at 42, Soul Fire (**Q**) at 48.
- 50: Inferno (**F3**, class quest in Felwood): an Infernal; 1 Infernal Stone each time; cooldown 1 hour; only outdoors. It obeys you for 5 minutes, then take it over with Subjugate Demon (costs a Soul Shard). Otherwise stronger ranks.
- 60: Bane of Doom (**F1**). Otherwise stronger ranks.
**Beginner mistakes:**
- Searing Pain before you have Demonic Brand. It causes a lot of threat and pulls the enemy off your demon.
- Demonic Sacrifice before Demonic Pact (40). Your demon is gone, and summoning any demon removes the buff.
- After Demonic Pact, summoning the same demon you sacrificed. Then the buff is gone.]] },
		{ band = 3, title = "Destruction: damage with big hits", body = [[
From level 1 (Shadow Bolt and Immolate). Big fire and shadow hits, and it costs the most mana. Some guides advise against levelling with it (a lot of mana, little to get it back); others call it playable, and one calls it strong in dungeons. Conflagrate is a talent, 25 at the earliest; Incinerate is a talent, 40 at the earliest. The turning point is Shadow and Flame 5/5 (39 at the earliest): from then on Conflagrate no longer eats your Immolate, and Shadowburn always gives its Soul Shard back.
**Simple order:**
1. Send your demon in (**Ctrl-1**).
2. Immolate (**3**). One guide opens with Shadow Bolt from far away, with Immolate right after.
3. Tough enemy: Bane of Agony (**5**, from 8) and your curse (**Shift-V**).
4. From 25: Conflagrate (block D). Before Shadow and Flame 5/5 it eats your Immolate: use it at the end of Immolate, or as the last hit. After that: every time it is ready.
5. Filler: Shadow Bolt (**1**). From 40 Incinerate (block D), with Immolate on the enemy.
6. From 20: Shadowburn (**Shift-4**) as the last hit. Then you get the Soul Shard back.
7. Life Tap (**F**, from 6) between fights. Low on mana: your wand (not on the block, put it on your own bar).
8. More enemies: from 30 Bane of Havoc (block D) on one tough enemy, then attack the rest. Rain of Fire (**Shift-1**, from 20). Hellfire (**Shift-2**, from 30) only with enough health.
**Per 10 levels:**
- 10: Shadow Bolt (**1**) and Immolate (**3**; rank 2 at 10). First talent: Bane (faster casts) or Improved Shadow Bolt. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Shadow Bolt rank 3 at 12 (2.8-second cast); Aftermath and Cataclysm (talents, passive) from 15; Searing Pain (block D) at 18.
- 20: Shadowburn (**Shift-4**, a talent): an instant Shadow hit; costs 1 Soul Shard; cooldown 15 seconds. If the enemy (one that gives XP) dies within 8 seconds, you get a shard back. Ruin (a talent, passive): your Destruction crits hit harder. Rain of Fire (**Shift-1**). Shadow Bolt rank 4 (3-second cast). Then Shadowburn rank 2 at 24. Conflagrate (block D, a talent) at 25: an instant Fire hit on an enemy with your Immolate; that Immolate is then gone; cooldown 10 seconds. Agonizing Flames and Intensity (talents, passive) from 25.
- 30: Bane of Havoc (block D, a talent): 5 minutes on one enemy; 15% of all your damage on other enemies also hits this one. Only one enemy at a time. Fire and Brimstone (you need Conflagrate first) and Pyroclasm (you need Intensity first), talents, passive. Hellfire (**Shift-2**). Then Conflagrate rank 2 and Shadowburn rank 3 at 32; Shadow and Flame (a talent, passive) from 35, 5/5 at 39 at the earliest.
- 40: Incinerate (block D, a talent; you need Bane of Havoc first): a 2.5-second cast, 25% more damage when the enemy has your Immolate. Conflagrate rank 3, Shadowburn rank 4. Then Soul Fire (**Q**) at 48.
- 50: Incinerate rank 2. Inferno (**F3**).
- 60: Incinerate rank 3, Conflagrate rank 6. Bane of Doom (**F1**).
**Beginner mistakes:**
- Conflagrate right after Immolate. It eats your Immolate (until Shadow and Flame 5/5).
- Shadowburn with no Soul Shard, or on an enemy that will live long. The shard only comes back if the enemy dies within 8 seconds.
- Bane of Havoc and Bane of Agony on the same enemy. Only one bane fits on it.]] },
	},
	-- Paladin: written 17 Nov 2026 by mh-writer from docs/forever/PALADIN_ROLES_2026-11-17.md (DB2 1.60.1.70938 + guides).
	PALADIN = {
		{ band = 1, title = "Holy: healer", healer = true, body = [[
From level 1: Holy Light is there from the start (Undead Paladins get it at 2, from a quest). A **healer** keeps the group alive. The guides disagree on how well Holy levels alone: some say level as Retribution and heal in dungeons, others call Holy a fairly solid levelling tree, best with a friend. The tree's own buttons come at 20 (Divine Favor), 25 (Oath of Light), 30 (Holy Shock) and 40 (Light's Vigil).
**Simple order (in a group):**
Before the pull: Blessing of Wisdom (**Shift-V**, from 14) on yourself, Blessing of Kings (**Shift-X**, from 20) on the others. Aura: Retribution Aura (**Ctrl-2**, from 16) while levelling; before 16 Devotion Aura (**Ctrl-1**). Concentration Aura (**Ctrl-3**, from 22) when casters get hit a lot.
1. Oath of Light (**Shift-R**, from 25) on the tank. It lasts 1 hour, and only one player can have it.
2. Flash of Light (**F2**, from 20) is your normal heal. Before 20: Holy Light (**C**).
3. Holy Light (**C**) for a big hit. From 25 (Infusion of Light) it casts faster right after a crit of Flash of Light (from 20) or of Holy Shock (from 30). **Crit** = a lucky, stronger hit or heal.
4. Holy Shock (**F4**, from 30) when there is no time to cast, or while you move.
5. The whole party hurt: Light's Vigil (**Shift-F1**, from 40) on one player, then Holy Shock (**F4**) on that same player.
6. Divine Favor (**Shift-3**, from 20) before a heal that must be big.
7. Poison or disease on a friend: Purify (**Shift-C**, from 8); later Cleanse (from 42), which also removes magic.
8. Emergency: Lay on Hands (**Q**, from 10). It uses up all the mana you have left.
Nothing to heal: your Seal (**3**), Judgement (**2**, from 4) and Holy Strike (**1**, from 6) up close. Alone: play like a Retribution Paladin; from 30 Holy Shock (**F4**) on the enemy is your one strong damage button.
**Per 10 levels:**
- 10: you already have Holy Light (**C**), Devotion Aura (**Ctrl-1**), Blessing of Might (**Shift-Z**), Divine Protection (**Z**), Hammer of Justice (**E**) and Purify (**Shift-C**). New at 10: Lay on Hands (**Q**), Blessing of Protection (**Shift-F**). First talent: Spiritual Focus (passive). Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Redemption (**F3**, from a quest) at 12, Blessing of Wisdom (**Shift-V**) at 14, Reverence and Healing Light (talents, passive) from 15, Blessing of Freedom (**R**) at 18.
- 20: Flash of Light (**F2**), Blessing of Kings (**Shift-X**). Divine Favor (**Shift-3**, a talent): your next Flash of Light, Holy Light or Holy Shock is a sure crit; cooldown 2 minutes. Illumination (a talent, passive; you need Reverence first). Then Concentration Aura (**Ctrl-3**) at 22. Oath of Light (**Shift-R**, a talent) and Infusion of Light (a talent, passive) at 25.
- 30: Holy Shock (**F4**, a talent): instant, damage on an enemy or a heal on a friend; cooldown 10 seconds. Divine Intervention (**F3** in a fight: you die yourself). Seal of Light (block D). Then Divine Shield (**Z**) at 34, Holy Power (a talent, passive) at 35, Seal of Wisdom (block D) at 38.
- 40: Light's Vigil (**Shift-F1**, a talent; you need Holy Shock first): on a friend for 30 seconds; your next Holy Shock on that friend has no cooldown and heals their party too. Holy Shock rank 2. Plate Mail: you can wear plate. The Warhorse quest. Then Cleanse (**Shift-C**) at 42, Blessing of Sacrifice (block D) at 46, Holy Shock rank 3 at 48.
- 50: Light's Vigil rank 2, Lay on Hands rank 3. Then Greater Blessing of Might at 52 and of Wisdom at 54, Holy Shock rank 4 at 56.
- 60: Greater Blessing of Kings, Light's Vigil rank 3; the Charger quest (Human, Dwarf and Undead; it also teaches Journeyman Riding); nothing new for this role.
**Beginner mistakes:**
- Holy Light for every small hit. Flash of Light (**F2**, from 20) is the cheap normal heal.
- Light's Vigil on one player and Holy Shock on another. The party heal only comes from Holy Shock on the SAME player.
- Pressing **F3** in a fight by accident. Then it casts Divine Intervention, and you die yourself. Outside a fight **F3** is Redemption.]] },
		{ band = 2, title = "Protection: tank", body = [[
From level 10 (Righteous Fury and Seal of Fury at the trainer). A **tank** is the one the enemies hit, so the rest of the group stays safe. **Threat** = how much an enemy wants to attack you. You carry a one-handed weapon and a shield. The guides disagree on how well Protection levels alone. The tree's buttons: Templar's Bulwark at 20, Swift Judgement at 25, Holy Shield at 30.
**Simple order:**
1. Before the pull: Righteous Fury on (no fixed key: it is on block D, or put it on your own bar; it lasts 30 minutes). Seal of Fury (**F**). Blessing of Kings (**Shift-X**, from 20); before 20 Blessing of Might (**Shift-Z**). Aura: Retribution Aura (**Ctrl-2**, from 16); before 16, or when another Paladin already has it up, Devotion Aura (**Ctrl-1**).
2. Holy Shield (**Shift-4**, from 30) just before the enemies reach you. Press it again every time it is ready.
3. Judgement (**2**) on the first enemy. With Seal of Fury on, Judgement is your taunt (3 seconds). **Taunt** = make the enemy attack you.
4. Consecration (**Shift-1**, from 20) under the enemies, also under one enemy while you have the mana. Only the first 4 take the extra damage.
5. Holy Strike (**1**) every time it is ready.
6. An enemy runs to someone else: Judgement (**2**). Not ready? From 25: Swift Judgement (**F1**), a second Judgement with its own 1-minute cooldown.
7. An enemy casts a spell: Hammer of Justice (**E**). The Paladin has no interrupt.
8. Exorcism (**5**, from 20) on Undead and Demons. Hammer of Wrath (**4**, from 44) when the enemy is at 20% health or less.
9. Big damage coming, from 20: Templar's Bulwark (**X**). Last resort: Lay on Hands (**Q**).
Low on mana: drop Consecration first. From 40 (Shieldsworn): Holy Shield first, then Holy Strike. Not the tank (alone, or someone else tanks): use your seal on **3**, not Seal of Fury.
**Per 10 levels:**
- 10: Righteous Fury (block D) and Seal of Fury (**F**). You already have Judgement (**2**), Holy Strike (**1**), Hammer of Justice (**E**), Devotion Aura (**Ctrl-1**) and Divine Protection (**Z**). Also new: Lay on Hands (**Q**), Blessing of Protection (**Shift-F**). First talent: Redoubt (passive). Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Precision, Guardian's Favor or Sacred Duty (talents, passive) from 15, Retribution Aura (**Ctrl-2**) at 16.
- 20: Templar's Bulwark (**X**, a talent): a shield that soaks up damage equal to your max health, for 8 seconds; cooldown 5 minutes. Consecration (**Shift-1**), Blessing of Kings (**Shift-X**), Exorcism (**5**). Shield Specialization (a talent, passive; you need Redoubt first). Then Swift Judgement (**F1**, a talent; you need Templar's Bulwark first) and Improved Righteous Fury (a talent, passive) at 25.
- 30: Holy Shield (**Shift-4**, a talent; you need a shield): 30% more block chance for 10 seconds, 4 charges; cooldown 10 seconds. Reckoning (a talent, passive). Then Divine Shield (**Z**) at 34, Iron Creed (a talent, passive) at 35.
- 40: Shieldsworn (a talent, passive; you need Holy Shield first): Holy Strike every 6 seconds, and it works with Holy Shield. Plate Mail: you can wear plate. Holy Shield rank 2. The Warhorse quest. Then Hammer of Wrath (**4**) at 44, Blessing of Sacrifice (block D) at 46.
- 50: Holy Shield rank 3, Holy Wrath (block D); stronger ranks of Seal of Fury and Consecration.
- 60: Holy Shield rank 4 and stronger ranks; the Charger quest (Human, Dwarf and Undead; it also teaches Journeyman Riding); nothing new for this role.
**Beginner mistakes:**
- Forgetting Righteous Fury. Without it you make far less threat. Check it before every pull; it lasts 30 minutes.
- Seal of Fury on when you are not the tank. Every Judgement then taunts.
- No shield. Holy Shield does not work without one, and Seal of Fury gives no absorb.]] },
		{ band = 3, title = "Retribution: damage up close", body = [[
From level 1 (Seal of Righteousness); Judgement comes at 4, Holy Strike at 6. The guides call Retribution the fastest tree to level alone, with one slow two-handed weapon. The class quest at 20 gives you one. The tree's buttons: Seal of Command at 20, Repentance at 30.
**Simple order:**
1. Before the fight: Blessing of Might (**Shift-Z**, from 4) until 20, then Blessing of Kings (**Shift-X**, from 20).
2. Aura: Retribution Aura (**Ctrl-2**, from 16); before 16 Devotion Aura (**Ctrl-1**). Taking a lot of damage? Devotion Aura instead.
3. Seal on (**3**): Seal of Righteousness, until you know Seal of Command (from 20). Then key 3 casts Seal of Command, and Seal of Righteousness moves to block D.
4. Judgement (**2**, from 4) every time it is ready. It does not use up the seal.
5. Holy Strike (**1**, from 6) every time it is ready.
6. Undead or Demon: Exorcism (**5**, from 20).
7. Three or more enemies: Consecration (**Shift-1**, from 20). Not on one or two: it costs too much mana.
8. Hammer of Wrath (**4**, from 44) when the enemy is at 20% health or less.
9. Strong enemy: Hammer of Justice (**E**, from 8), then Judgement (**2**). With Seal of Command, Judgement does double damage on a stunned enemy.
10. A second Humanoid, from 30: Repentance (**V**), and do not hit it.
11. Put the seal back on when it runs out (30 seconds). Low on health: Holy Light (**C**) between fights.
**Per 10 levels:**
- 10: you already have Seal of Righteousness (**3**), Judgement (**2**), Holy Strike (**1**), Blessing of Might (**Shift-Z**) and Hammer of Justice (**E**). New at 10: Lay on Hands (**Q**). First talent: Benediction (most guides) or Deflection (one guide), both passive. Talent levels here are the earliest; a perk can bring them up to 5 levels sooner. Then Improved Judgement, Conviction or Sanctified Judgement (talents, passive) from 15, Retribution Aura (**Ctrl-2**) at 16.
- 20: Seal of Command (**3**, a talent): your hits sometimes do an extra Holy hit. From then on key 3 casts it instead of Seal of Righteousness. Consecration (**Shift-1**), Exorcism (**5**), Blessing of Kings (**Shift-X**), Flash of Light (**F2**). Pursuit of Justice (a talent, passive: you move 15% faster at 2/2). The class quest for a two-handed weapon. Then Sacred Arbiter and Two-Handed Weapon Specialization (talents, passive) at 25.
- 30: Repentance (**V**, a talent): takes one Humanoid out for up to 6 seconds; any damage wakes it; cooldown 1 minute. Vengeance (a talent, passive; you need Seal of Command first): after a crit you do more damage for 30 seconds; it stacks 5 times. Seal of Command rank 2. Then Divine Shield (**Z**) at 34, Champion of the Light (a talent, passive) at 35.
- 40: Unsealed Wrath (a talent, passive; you need Repentance first): your hits store copies of your seal, and a hit with a different seal uses them. Your second seal for that, Seal of Righteousness, is on block D. Plate Mail: you can wear plate. The Warhorse quest. Then Hammer of Wrath (**4**) at 44.
- 50: Seal of Command rank 4, Holy Wrath (block D), Hammer of Wrath rank 2 at 52; nothing new for this role.
- 60: Seal of Command rank 5 and stronger ranks; the Charger quest (Human, Dwarf and Undead; it also teaches Journeyman Riding); nothing new for this role.
**Beginner mistakes:**
- Putting the seal on again after every Judgement. Judgement does not use it up; a seal lasts 30 seconds.
- Seal of Command with a fast weapon. It wants a slow two-handed weapon.
- Consecration on one or two enemies. It costs too much mana for that.]] },
	},
}
ns.FOREVER_HOWTOPLAY_ROLES = ROLES -- the offline check reads it

--[[
	21 Nov 2026 — "Level as X, tank as Y" (Rob via sparring: "Ik ben nu een paladin aan het levelen ... als tank ... Heb ik
	een two-handed sword nodig? ... een one-handed en een shield? ... welke talentpunten ... ook bij andere ... zoals een
	druid"; GO: "Ja, voeg dat maar toe en laat het maar uitvoeren ook. Ik vind dat wel iets belangrijks eigenlijk.").
	Only for the three classes that can tank (ChrClasses.RolesMask, GEMETEN 16 Nov). Always shown in full, whatever the
	direction: it is the answer to "which one do I level with". Levels of spells and talents = the role texts above
	(GEMETEN in DB2 when those were written); which dungeon at which level and "the guides say" = AFGELEID (guides).
	Translations: ns.FOREVER_HOWTOPLAY_L[code].PLANS[class] = { title, body }; missing = English.
]]
local PLANS = {
	PALADIN = { title = "Level as Retribution, tank as Protection", body = [[
- **Levelling:** the guides call Retribution the fastest way to level alone: one slow **two-handed weapon** and Seal of Righteousness, later Seal of Command (20, a talent). Spend your talent points in Retribution.
- **Tanking a dungeon** works from your first one, without a respec: Ragefire Chasm (Horde) from level 13, the Hall of Thanes (in an Alliance city, open to both) from 13: Righteous Fury and Seal of Fury both come at 10. Keep a **one-handed weapon and a shield in your bags**. Before the dungeon: swap to them, put Righteous Fury on (block D) and Seal of Fury (**F**). After it: back to the two-hander, and Righteous Fury off (right-click it at the top right). With Righteous Fury on you pull the enemies away from your group.
- **When it gets easy:** at 30 with Holy Shield (a Protection talent), and properly at 40 with Shieldsworn. If you want to do that, you need Protection talents: **Dual Spec** (from 40) gives you a second set, so you can level as Retribution and tank as Protection. See "Talents: reset and Dual Spec" below.
- **Stats for tanking:** Stamina first. The guides do not agree on what comes next: wowforeverbuilder says Defense, Stamina, spell power, Intellect (no Strength), another guide puts spell power and Intellect above Strength. Spell power makes Consecration and Holy Shield hold enemies better.
- **Two-handed sword from Wolfsbane** (the Undead class quest at 20): learn Two-Handed Swords first, from Archibald in Undercity. MH tells you in Do this now.]] },
	WARRIOR = { title = "Level and tank as a Warrior", body = [[
- **Levelling:** the guides disagree. Most say Protection levels fastest: a two-handed weapon until Revenge at 14, then a **one-handed weapon and a shield**. One guide finds Protection slower alone. Arms or Fury work too; then keep a one-handed weapon and a shield in your bags for tanking.
- **Tanking a dungeon** works from your first one: Ragefire Chasm (Horde) from level 13, the Hall of Thanes (in an Alliance city, open to both) from 13, Wailing Caverns from 15, the Deadmines from 17. The class quest at 10 gives you Defensive Stance, Taunt and Sunder Armor. In Forever, Defensive Stance raises all your threat by 80%, so enemies stay on you.
- **When it gets easy:** at 14-16 with Revenge and Shield Block, and properly at 40 with Shield Slam (a talent) and Plate Mail.
- **Talents:** with Protection talents you level and tank with one set. Did you level as Arms or Fury? Then **Dual Spec** (from 40) gives you a second set for tanking. See "Talents: reset and Dual Spec" below.
- **Stats for tanking:** Stamina first, then armor, then Agility. Getting Defense to 440 is only about raid bosses at level 60, and the guides disagree on it. For threat: hit and expertise.]] },
	DRUID = { title = "Level and tank as a Druid", body = [[
- **Levelling:** the guides pick Feral: the bear from level 10, the cat from 20. Feral talents work for both, so you level as a cat and tank as a bear with the same talents. You need no shield and no second weapon.
- **Your weapon counts in a form.** Blizzard: in Bear, Cat and Dire Bear Form your auto attack does the damage per second of the weapon you hold; the form sets the speed. Enchants and procs on the weapon work too. So keep the weapon with the most damage per second, also for tanking.
- **Tanking a dungeon** works from your first one: Ragefire Chasm (Horde) from level 13, the Hall of Thanes (in an Alliance city, open to both) from 13. Bear Form comes from the class quest at 10, with Growl and Maul. In Forever, Bear Form makes a lot more threat than in the old game.
- **When it gets easy:** Swipe at 16 (more enemies at once), Lacerate at 25 (a talent), and properly at 40 with Dire Bear Form and Primal Bite (a talent).
- **Healing in a group?** That needs Restoration talents and Intellect gear: **Dual Spec** (from 40) gives you a second set. See "Talents: reset and Dual Spec" below.
- **Stats for tanking:** Stamina first, then armor, then Agility. Getting Defense to 440 is only about raid bosses at level 60, and the guides disagree on it. For threat: weapon damage, then Strength, then Agility.]] },
}
ns.FOREVER_HOWTOPLAY_PLANS = PLANS -- the offline check reads it

local GOLD, HEAD = "|cffffd100", "|cffffcc66"
local GREY_NOTE = "|cffb0b0b0"

--- "**word**" → gold. Everything else is plain text.
local function Format(body)
	return (body:gsub("%*%*(.-)%*%*", GOLD .. "%1|r"))
end

local function ClassName(token)
	local names = LOCALIZED_CLASS_NAMES_MALE
	return (names and names[token]) or (token:sub(1, 1) .. token:sub(2):lower())
end

--- 7 Nov 2026 (Rob: "Alles in 5.0.0"): the translations live in Locales/ForeverHowToPlay_<code>.lua, one file per
--- language, each `ns.FOREVER_HOWTOPLAY_L[code] = { COMMON = {...}, DRUID = {...}, ... }` in the SAME shape as the
--- English tables here (same sections, same order). A class or COMMON missing in a language falls back to English.
local function Translated()
	local all = ns.FOREVER_HOWTOPLAY_L
	local code = ns.GetEffectiveLocaleCode and ns:GetEffectiveLocaleCode()
	if not (all and code) then
		return nil
	end
	-- The esMX client reads the esES pack (Locale.lua maps esMX → esES), but a few Forever names differ there (the Rogue's
	-- powders swap, CLIENT_NAMES_FOREVER section 5): an esMX table, when there is one, wins on that client.
	if code == "esES" and GetLocale and GetLocale() == "esMX" and all.esMX then
		return all.esMX
	end
	return all[code]
end

--------------------------------------------------------------------------------
-- 24 Nov 2026 (Rob, Warlock with 12 x 4: "ik zie een fout in how to play , de oude keyblock staan er nog in"). The texts
-- (8 languages) were written for the old block: "Bane of Agony (**5**)", "Health Funnel (**F2**)". With 12 x 4 chosen,
-- every key named in them is now translated when the text is shown, from the SAME class tables the block uses (old
-- keys -> the spells on it -> where those spells are in keys12), so the two can never drift apart again. A spell with no
-- 12 x 4 key reads "block D". Which forms are read (GEMETEN in the 8 files: keys are written the same in every language,
-- "Shift-"/"Ctrl-", never translated):
--   **K** (bold, everywhere) · (K) in the "Simple order" sections (plain parentheses; elsewhere "(4)" is a LEVEL) ·
--   "<on> K" in the class sections, with the word for "on" of that language ("Regrowth on F2").
-- With the old block the text is left exactly as it is.
--------------------------------------------------------------------------------
local OLD_FIXED = { T = "CTRL-Z", ["SHIFT-T"] = "CTRL-C", G = "CTRL-V" }
local PREP = { enUS = "on", enGB = "on", nlNL = "op", deDE = "auf", frFR = "sur", esES = "en", esMX = "en",
	ptBR = "no", ruRU = "на" }
local BLOCKD = { enUS = "block D", enGB = "block D", nlNL = "blok D", deDE = "Block D", frFR = "bloc D", esES = "bloque D",
	esMX = "bloque D", ptBR = "bloco D", ruRU = "блок D" } -- the words the texts themselves use (GEMETEN, 50-57 times each)

--- "Shift-2" -> "SHIFT-2", "F2" -> "F2", "5" -> "5"; nil when it is no key of the old block.
local function KeyCode(tok)
	local m, k = tok:match("^(%a+)%-(%w+)$")
	if m then
		m = m:upper()
		if m == "SHIFT" or m == "CTRL" or m == "ALT" then
			return m .. "-" .. k:upper()
		end
		return nil
	end
	if tok:match("^[1-5]$") or tok:match("^F[1-4]$") or tok:match("^[QERFTGZXCV]$") then
		return tok
	end
	return nil
end

--- "SHIFT-2" -> "Shift-2" (the way the texts write it).
local function KeyText(code)
	local m, k = code:match("^(%u+)%-(.+)$")
	if m then
		return m:sub(1, 1) .. m:sub(2):lower() .. "-" .. k
	end
	return code
end

--- 1 Dec 2026 (Rob, Warlock 9, What to press: "de knop D is een movement key dus kan nooit demon skin zijn, hij staat
--- op alt 1 !!"). A spell of block D has no fixed key, and its entry carried code = "D" as a marker; the panel printed that
--- marker on the icon as if it were the key D. Now: the key the spell really sits on, read from the player's own bars
--- (LiveKeys.lua, same reader as the Midnight card), else no key on the icon (k.short = "") and "block D" stays text.
--- Armors, aspects, auras and Righteous Fury go through here too (every code = "D" entry).
local liveDFrame
local function LiveD(k)
	if not (k and k.code == "D") then
		return k
	end
	if not liveDFrame and CreateFrame then
		liveDFrame = CreateFrame("Frame")
		liveDFrame:RegisterEvent("ACTIONBAR_SLOT_CHANGED")
		liveDFrame:RegisterEvent("UPDATE_BINDINGS")
		liveDFrame:SetScript("OnEvent", function()
			if ns.LiveKeysInvalidate then
				ns.LiveKeysInvalidate()
			end
		end)
	end
	k.short = ""
	if ns.LiveKeyForSpell and k.show then
		local ok, _, hit = pcall(ns.LiveKeyForSpell, k.show)
		local raw = ok and type(hit) == "table" and hit.key or nil
		if type(raw) == "string" and raw ~= "" then
			k.label = KeyText(raw) -- "Alt-1", the way the texts write a key
			local m, rest = raw:match("^(%u+)%-(.+)$")
			k.short = m and (m:sub(1, 1):lower() .. "-" .. rest) or raw -- "a-1", the icon's short form
		end
	end
	return k
end

--- 1 Dec 2026 (Rob, Warlock, via Sparring 01-12: "A, B, and C"; C = in What to press under "When needed" a line with the
--- REAL key from his bars: "Healthstone: Ctrl-C", or for a Warlock without a stone "make one with Create Healthstone";
--- a potion line too). Every name comes from the client at run time (item and spell names), so each language shows
--- its own game names; the key from LiveKeys.lua (ns.LiveKeyForAction), never from the layout. A Warlock's healthstone
--- key may hold the block's macro (ForeverBlock_Warlock.lua STONE_CMD), found by that macro's name.
--- @return list of { text = line, k = icon entry }
local function StoneLines(token)
	local out = {}
	local C = ns.FOREVER_CONSUMABLES
	if not (C and ns.LiveKeyForAction) then
		return out
	end
	local lvl = (UnitLevel and UnitLevel("player")) or 1
	local countF = (C_Item and C_Item.GetItemCount) or GetItemCount
	local function count(id)
		local ok, n = pcall(countF or function() return 0 end, id)
		return ok and type(n) == "number" and n or 0
	end
	local function best(list)
		-- 12 Dec 2026: same pick as Ctrl-Z (ns.ForeverBestConsumable: biggest heal for potions, list order else).
		for key, l in pairs(C) do
			if l == list and ns.ForeverBestConsumable then
				return ns.ForeverBestConsumable(key, lvl, function(id) return count(id) > 0 end)
			end
		end
		for _, e in ipairs(list or {}) do
			if e.item and lvl >= (e.lvl or 1) and count(e.item) > 0 then
				return e.item
			end
		end
	end
	local function set(list)
		local s = {}
		for _, e in ipairs(list or {}) do
			s[e.item] = true
		end
		return s
	end
	local function itemName(id)
		local f = (C_Item and C_Item.GetItemNameByID) or GetItemInfo
		local ok, n = pcall(f, id)
		return ok and type(n) == "string" and n ~= "" and n or nil
	end
	local function itemIcon(id)
		local f = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
		local ok, t = pcall(f, id)
		return ok and t or nil
	end
	local function line(fmt, k, ...)
		out[#out + 1] = { text = ns:L(fmt):format(...), k = k }
	end
	-- Healthstone: an item of the list on a bar, or (Warlock) the block's healthstone macro.
	local hsSet, macroNames = set(C.hs), {}
	if token == "WARLOCK" and ns.ForeverOwnMacro then
		for _, key in ipairs({ "CTRL-C", "SHIFT-T" }) do
			local _, nm = ns.ForeverOwnMacro(key)
			if nm then
				macroNames[nm] = true
			end
		end
	end
	local short, raw = ns.LiveKeyForAction(function(slot, kind, id)
		if kind == "item" then
			return hsSet[id]
		end
		if kind == "macro" and next(macroNames) and GetActionText then
			local t = GetActionText(slot)
			return t and macroNames[t]
		end
	end)
	local stone = best(C.hs)
	if stone then
		local nm = itemName(stone)
		if nm then
			-- 25 Dec 2026 (Rob's screenshot: Healing Potion on Twinmap had no icon and no key): `item` and `label` are what
			-- ns.ForeverOrderInfo hands on; our own panel draws `tex` and `short`.
			local k = { name = nm, item = stone, tex = itemIcon(stone), short = short or "", code = "",
				label = raw and KeyText(raw) or nil }
			if raw then
				line("FHOWTO_EARLY_ITEM_FMT", k, nm, "**" .. KeyText(raw) .. "**")
			else
				line("FHOWTO_EARLY_ITEM_NOKEY_FMT", k, nm)
			end
		end
	elseif token == "WARLOCK" then
		local makeId
		for _, id in ipairs(ns.ForeverSpellIdsFor and ns.ForeverSpellIdsFor("Create Healthstone") or {}) do
			local f = (C_SpellBook and C_SpellBook.IsSpellKnown) or IsSpellKnown
			local ok, yes = pcall(f, id)
			if ok and yes then
				makeId = id -- the list is in rank order: the last known is the highest
			end
		end
		local mk = makeId and C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(makeId)
		-- 1 Dec 2026 late (controleronde Warlock A F4; Rob via Sparring 01-12: "advies"): only MH's healthstone MACRO
		-- makes a stone when you have none. A plain Healthstone item button on a bar does nothing then, so that key is
		-- never named here; without the macro on a bar the line names no key.
		short, raw = nil, nil
		if next(macroNames) and GetActionText then
			short, raw = ns.LiveKeyForAction(function(slot, kind)
				if kind == "macro" then
					local t = GetActionText(slot)
					return t and macroNames[t]
				end
			end)
		end
		if mk then
			local k = { name = mk, show = makeId, short = (raw and short) or "", code = "", label = raw and KeyText(raw) or nil }
			if raw then
				line("FHOWTO_EARLY_HSMAKE_FMT", k, "**" .. KeyText(raw) .. "**", mk)
			else
				line("FHOWTO_EARLY_HSMAKE_NOKEY_FMT", k, mk)
			end
		end
	end
	-- Healing potion: only when one is in your bags (no "buy one" advice here).
	local pot = best(C.hpot)
	if pot then
		local nm = itemName(pot)
		if nm then
			local potSet = set(C.hpot)
			local pShort, pRaw = ns.LiveKeyForAction(function(_, kind, id)
				return kind == "item" and potSet[id]
			end)
			local k = { name = nm, item = pot, tex = itemIcon(pot), short = pShort or "", code = "",
				label = pRaw and KeyText(pRaw) or nil } -- item, label: see the healthstone above
			if pRaw then
				line("FHOWTO_EARLY_ITEM_FMT", k, nm, "**" .. KeyText(pRaw) .. "**")
			else
				line("FHOWTO_EARLY_ITEM_NOKEY_FMT", k, nm)
			end
		end
	end
	return out
end
ns.ForeverHowToStoneLines = StoneLines -- the offline check calls it

--- Old key -> 12 x 4 key for this class ("D" = block D), built from the class tables; cached per class.
local keyMapCache = {}
local function KeyMap(token)
	local cls = ns.FOREVER_BLOCK_CLASSES and ns.FOREVER_BLOCK_CLASSES[token]
	if not (cls and cls.keys and cls.keys12 and ns.ForeverBlockKeyNames) then
		return nil
	end
	local held = ns.ForeverBlockFallbackHeld and ns.ForeverBlockFallbackHeld() or {}
	-- 28 Nov 2026: the TEXTS are written with the keys of the class table itself (cls.keys: the swapped layout, no
	-- direction), so an old key in a text is read from that; where the spell is NOW comes from the 12 x 4 keys as the
	-- "Swap keys" switch and the direction have them (ForeverBlock.lua KeysFor). So "Frostbolt (2)" reads "(1)" for a
	-- Frost mage, and "Hunter's Mark (1)" reads "(Shift-Z)" with the switch off.
	local KF = ns.ForeverBlockKeysFor
	-- 28 Nov 2026 (Fable check B1): with the OLD block too, the target is where the spell is now in that layout (the
	-- switch off, a Frost mage's direction: ForeverBlock.lua KeysFor(cls, false)); before, only 12 x 4 was translated,
	-- so "Frostbolt (2)" stayed 2 for a Frost mage on the old block, where Frostbolt is on 1.
	local twelve = ns.KeyBlockLayoutName and ns.KeyBlockLayoutName() == "12x4"
	local keysOld = cls.keys
	local keys12 = KF and KF(cls, twelve) or (twelve and cls.keys12 or cls.keys)
	cls = setmetatable({ keys = keysOld, keys12 = keys12 }, { __index = cls })
	local primary, any = {}, {}
	local order12 = {} -- 30 Nov 2026: a fixed order, so a name on two keys always gets the same one
	for k12 in pairs(cls.keys12) do
		order12[#order12 + 1] = k12
	end
	table.sort(order12)
	for _, k12 in ipairs(order12) do
		local def = cls.keys12[k12]
		-- 28 Nov 2026 (offline check of "Until level X"): a command key (the pet's Attack/Follow/Stay) names its `needs`
		-- spell (Call Pet), so pairs() could put "Call Pet" on Ctrl-2 instead of Ctrl-4 — different per run. A command
		-- key holds no spell of its own: it never decides where a spell is.
		for i, n in ipairs(def.cmd and {} or (ns.ForeverBlockKeyNames({ [k12] = def }))) do
			any[n] = any[n] or k12
			local v = def.all or def.base
			local isFallback = type(v) == "table" and v[1] ~= n and (function()
				for j = 2, #v do
					if v[j] == n then
						return true
					end
				end
				return false
			end)()
			if not isFallback then
				primary[n] = primary[n] or k12
			end
		end
	end
	local map, split = {}, {}
	for kOld, def in pairs(cls.keys) do
		-- 27 Nov 2026 (bug found by the form audit): an old key whose spells sit on DIFFERENT 12x4 keys (Druid old X =
		-- Frenzied Regeneration + Nature's Grasp → C and X) had one map entry, picked from the first name pairs() gave —
		-- not a fixed order — so one of the two texts named the wrong key. split[kOld] = { [english] = 12x4 key } lets
		-- LiveKeys pick by the spell name written next to the key in the text.
		if not def.cmd then
			local per, n, first = {}, 0, nil
			for _, en in ipairs((ns.ForeverBlockKeyNames({ [kOld] = def }))) do
				local k12 = held[en] or primary[en] or any[en]
				if k12 then
					per[en] = k12
					if first and first ~= k12 then
						n = n + 1
					end
					first = first or k12
				end
			end
			if n > 0 then
				split[kOld] = per
			end
		end
		if def.cmd then
			for k12, d12 in pairs(cls.keys12) do
				if d12.cmd and d12.cmd.text == def.cmd.text then
					map[kOld] = k12
				end
			end
		else
			local names = ns.ForeverBlockKeyNames({ [kOld] = def })
			local first = names[1]
			-- 30 Nov 2026 (Rogue "**1** becomes Garrote", ronde B N7): when one of this key's spells is still on this
			-- same key, the key did not move (Garrote stays on 1 while Mutilate goes to 3); a name next to the key in the
			-- text still decides through `split`.
			for _, en in ipairs(names) do
				if (held[en] or primary[en] or any[en]) == kOld then
					first = en
					break
				end
			end
			if first then
				-- Right now on a fallback key (Immolate on the Warlock's 3 until Agony)? Then that key.
				map[kOld] = held[first] or primary[first] or any[first] or "D"
			end
		end
	end
	if twelve then
		for k, v in pairs(OLD_FIXED) do
			map[k] = map[k] or v
		end
	end
	return map, split, twelve
end
ns.ForeverHowToKeyMap = KeyMap -- the offline check calls it

--- The client's own name of a spell from its English table name (the texts are written with the client's names).
local function ClientName(en)
	for _, id in ipairs((ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[en]) or {}) do
		local n
		if C_Spell and C_Spell.GetSpellName then
			local ok, v = pcall(C_Spell.GetSpellName, id)
			n = ok and v or nil
		end
		if not n and GetSpellInfo then
			local ok, v = pcall(GetSpellInfo, id)
			n = ok and v or nil
		end
		if type(n) == "string" and n ~= "" and not (issecretvalue and issecretvalue(n)) then
			return n
		end
	end
	return en
end

--- 30 Dec 2026 (controleronde Mage, Rob's standing yes via Sparring 30-12): with Frost (or no direction) the Mage's
--- "Frostbolt (2) or Fireball (1)" became "Frostbolt (1) or Fireball (1)" at level 1-3: Frostbolt gets key 1 at 4, and
--- until then Fireball holds it. Two spells on one key: only Fireball stays, the one you have. Every language: the spell
--- names are the client's, the word between them is not read.
local function OneSpellPerKey(token, text)
	if token ~= "MAGE" then
		return text
	end
	local function esc(s)
		return (s:gsub("%p", "%%%0"))
	end
	for _, p in ipairs({ { ClientName("Frostbolt"), ClientName("Fireball") }, { "Frostbolt", "Fireball" } }) do
		text = text:gsub(esc(p[1]) .. " %(([^()\n]+)%) %S+ (" .. esc(p[2]) .. " %(([^()\n]+)%))", function(a, keep, b)
			return a == b and keep or nil
		end)
	end
	return text
end

--- The text with its block keys in the layout this character uses. With the old block only where a key really moved
--- (the "Swap keys" switch off, a direction such as Frost; Fable check B1, 28 Nov 2026), otherwise unchanged.
local function LiveKeys(token, text, simpleOrder)
	if type(text) ~= "string" then
		return text
	end
	local map, split, twelve = KeyMap(token)
	if not map then
		return text
	end
	if not twelve then
		local moved = next(split) ~= nil
		for k, v in pairs(map) do
			if v ~= k then
				moved = true
				break
			end
		end
		if not moved then
			return text
		end
	end
	local loc = (ns.GetEffectiveLocaleCode and ns:GetEffectiveLocaleCode()) or "enUS"
	-- pos/stop = where the token stands in `src`, so a split key can read the spell name written next to it
	-- ("Frenzied Regeneration (**X**" or "**X** = Frenzied Regeneration").
	local src
	local function new(tok, pos, stop)
		local code = KeyCode(tok)
		local to = code and map[code]
		local per = code and split and split[code]
		if per and src and pos then
			local before = src:sub(math.max(1, pos - 60), pos - 1)
			local after = src:sub(stop or pos, (stop or pos) + 60)
			-- Only a name RIGHT next to the key counts: "Name (**X**" / "Name on X" before it, or "**X** = Name" after it.
			-- A name that merely appears further on ("... (**X**) and Nature's Grasp") must not decide (offline check,
			-- 5 of 5 runs). Before-matches win over after-matches. The client's name first, the English one as fallback.
			local eq = after:match("^%s*=%s*(.*)$")
			local found
			for pass = 1, 2 do
				for en, k12 in pairs(per) do
					for _, n in ipairs({ ClientName(en), en }) do
						local hit
						if pass == 1 then
							hit = before:sub(-(#n + 2)) == n .. " (" or before:sub(-(#n + 1)) == n .. " "
						else
							hit = eq ~= nil and eq:sub(1, #n) == n
						end
						if hit then
							found = k12
							break
						end
					end
					if found then
						break
					end
				end
				if found then
					break
				end
			end
			to = found or to
		end
		if not to then
			return nil
		end
		return to == "D" and (BLOCKD[loc] or BLOCKD.enUS) or KeyText(to)
	end
	src = text
	text = src:gsub("()%*%*([^*\n]+)%*%*()", function(pos, inner, stop)
		local n = new(inner, pos, stop)
		return n and ("**" .. n .. "**") or nil
	end)
	if simpleOrder then
		src = text
		text = src:gsub("()%(([^()\n]+)%)()", function(pos, inner, stop)
			local n = new(inner, pos, stop)
			return n and ("(" .. n .. ")") or nil
		end)
		-- "(C, from 14)": a key first, then more words.
		text = text:gsub("%(([%w%-]+)(, [^()\n]*)%)", function(tok, rest)
			local n = new(tok)
			return n and ("(" .. n .. rest .. ")") or nil
		end)
		text = OneSpellPerKey(token, text)
	end
	local prep = PREP[loc] or PREP.enUS
	src = text
	text = src:gsub("()(%f[%w%z\128-\255]" .. prep .. " )([%w%-]+)()", function(pos, p, tok, after)
		-- A bare digit only when a mark, a bracket or the end follows ("on 5 (works", "on 5."), never "en 5 segundos".
		if tok:match("^%d$") then
			local nxt = src:sub(after, after + 1)
			if not (nxt == "" or nxt:match("^[%.,;:%)\n]") or nxt:match("^ %(")) then
				return nil
			end
		end
		local n = new(tok, pos, after)
		return n and (p .. n) or nil
	end)
	return text
end
-- 28 Nov 2026: the text before LiveKeys changed its keys, so LevelMarks can find the English text of the same section
-- (see LevelEnglish below). Bounded: one entry per text and layout.
local liveSrc = {}
do
	local raw = LiveKeys
	LiveKeys = function(token, text, simpleOrder)
		local out = raw(token, text, simpleOrder)
		if type(out) == "string" and out ~= text then
			liveSrc[out] = text
		end
		return out
	end
end
ns.ForeverHowToLiveKeys = LiveKeys -- the offline check calls it

--------------------------------------------------------------------------------
-- 28 Nov 2026 (Rob via Sparring 28-11, after testing "Until level 10": "er staat alleen bij de eerste keer level 1
-- tussen haakjes. En daarna niet meer ... tussen haakjes 1, wat is dat dan?"; "lvl" in front, Rob: "ja"). A level in
-- brackets is shown as "(lvl 4)", the first "(level 1)" too. Done when the text is shown, so the 8 language files keep
-- their words. Which brackets hold a LEVEL: any number 1-60 in "(N)" or "(N, ...)", EXCEPT in the sections where plain
-- brackets hold KEYS ("Simple order" and "Beginner mistakes", see LiveKeys): there a number that is a block key (1-5)
-- stays as it is. The two places outside those sections that had a key in plain brackets (Paladin "first (3)", Rogue
-- "Eviscerate (4) ... Rupture (5)") are written as **bold** keys since this day, in every language.
-- The short word per language (the texts' own long word in front of the first level, GEMETEN in the 8 files):
--------------------------------------------------------------------------------
local LVL_SHORT = { enUS = "lvl", enGB = "lvl", nlNL = "lvl", deDE = "Stufe", frFR = "niv.", esES = "niv.", esMX = "niv.",
	ptBR = "nív.", ruRU = "ур." }
local LVL_LONG = { enUS = "level", enGB = "level", nlNL = "level", deDE = "Stufe", frFR = "niveau", esES = "nivel",
	esMX = "nivel", ptBR = "nível", ruRU = "уровень" }

--------------------------------------------------------------------------------
-- 28 Nov 2026 (Rob via Sparring 28-11, Druid 18 Bear: "ik zie dat er, ook als je wat hoger komt, dat hier geen LVL staat
-- bij de dingen die we eerder afgesproken hebben" → "Yep."): EVERY level in the texts gets the short word, not only the
-- ones in brackets: "from 18" → "from lvl 18", "at 12" → "at lvl 12", "- 10:" → "- lvl 10:", "20 at the earliest" →
-- "lvl 20 at the earliest". Read from the words around the number, per language (GEMETEN in the 8 files: which word
-- stands in front of a level there). A number counts only when it is 1-60 (Forever's top level; the profession skill
-- numbers 75/150/225/300 never), is a whole number (not "1.5", "F1", "Shift-1", "4-5", "15-second"), and is not followed
-- by a unit (seconds, %, yards, points, Energy ...). The check counts per class and language the same number of marks as
-- English (scratch lvl2_test).
--------------------------------------------------------------------------------
local LVL_BEFORE = {
	enUS = { "at", "from", "until", "before", "after", "about", "around" },
	nlNL = { "vanaf", "vroegst", "voor", "vóór", "na", "ongeveer", "rond" }, -- "op", "tot", "van": LVL_AMBIG
	deDE = { "mit", "ab", "frühestens", "vor", "nach", "etwa", "ungefähr" }, -- "bis", "von": LVL_AMBIG
	frFR = { "au", "dès", "avant", "après", "du", "environ", "vers" }, -- "jusqu'à": LVL_AMBIG
	esES = { "el", "del" },
	ptBR = { "do", "mínimo" }, -- "no": LVL_AMBIG ("no mínimo 20" = at the earliest)
	ruRU = { "с", "С", "примерно", "около" }, -- "на", "до": LVL_AMBIG
}
LVL_BEFORE.enGB, LVL_BEFORE.esMX = LVL_BEFORE.enUS, LVL_BEFORE.esES
-- A level written AFTER its word: "20 at the earliest" (en). The other languages put the word in front (above).
local LVL_AFTER = { enUS = { " at the earliest" } }
LVL_AFTER.enGB = LVL_AFTER.enUS
-- Two levels in a row: "at 44 and 52", "from 10 to 20", "at 25, 45 and 60".
local LVL_CHAIN = {
	enUS = { " and ", " to ", " or ", ", " }, nlNL = { " en ", " tot ", " of ", ", " },
	deDE = { " und ", " bis ", " oder ", ", " }, frFR = { " et ", " à ", " ou ", ", " },
	esES = { " y ", " a ", " o ", ", " }, ptBR = { " e ", " a ", " até ", " ou ", ", " },
	ruRU = { " и ", " до ", " или ", ", " },
}
LVL_CHAIN.enGB, LVL_CHAIN.esMX = LVL_CHAIN.enUS, LVL_CHAIN.esES
-- After a word from LVL_BEFORE these are no level: units, and the level word itself already after the number (ru "6-го").
local LVL_UNIT = {
	enUS = { "second", "minute", "yard", "point", "stack", "energy", "rage", "combo", "mana", "health", "level", "times",
		"enem", "target", "%" },
	nlNL = { "seconde", "minuut", "minuten", "yard", "punt", "stack", "energy", "rage", "combo", "mana", "health",
		"level", "keer", "vijand", "%" },
	deDE = { "sekunde", "minute", "meter", "yard", "punkt", "stapel", "energie", "wut", "combo", "mana", "gesundheit",
		"stufe", "mal", "gegner", "%" },
	frFR = { "seconde", "minute", "mètre", "yard", "point", "cumul", "énergie", "Énergie", "rage", "combo", "mana", "vie",
		"niveau", "fois", "ennemi", "%" },
	esES = { "segundo", "minuto", "metro", "yarda", "punto", "acumulaci", "energía", "ira", "combo", "maná", "salud",
		"nivel", "vez", "veces", "enemigo", "%" },
	ptBR = { "segundo", "minuto", "metro", "jarda", "ponto", "acúmulo", "energia", "raiva", "combo", "mana", "vida",
		"nível", "vez", "vezes", "inimigo", "%" },
	ruRU = { "сек", "мин", "метр", "ярд", "очк", "заряд", "энерг", "Энерг", "ярост", "комбо", "ман", "здоров", "уров",
		"раз", "враг", "-го", "м ", "м.", "м,", "м)", "%" },
}
-- and hours in every language ("a buff of 2 hours": de "von 2 Stunden" read as a level in the first check run)
for loc, w in pairs({ enUS = "hour", nlNL = "uur", deDE = "stunde", frFR = "heure", esES = "hora", ptBR = "hora",
	ruRU = "час" }) do
	table.insert(LVL_UNIT[loc], w)
end
LVL_UNIT.enGB, LVL_UNIT.esMX = LVL_UNIT.enUS, LVL_UNIT.esES

--- A role body cut at its bold sub-head lines ("**Simple order:**" ...): 1 = intro, 2 = order, 3 = per 10 levels,
--- 4 = mistakes. Every role in every language has those three (GEMETEN 25 Nov: 84 = 28 roles x 3 in each file).
local function RoleChunks(body)
	local chunks, cur = {}, {}
	for line in ((body or "") .. "\n"):gmatch("([^\n]*)\n") do
		if line:find("^%*%*[^*]+%*%*%s*$") and #cur > 0 then
			chunks[#chunks + 1] = table.concat(cur, "\n")
			cur = {}
		end
		cur[#cur + 1] = line
	end
	if #cur > 0 then
		chunks[#chunks + 1] = table.concat(cur, "\n")
	end
	return chunks
end

-- In nl "op", pt "no" and ru "на" stand in front of a level AND of a key ("Overpower op 2 (Battle Stance)"). A number
-- of 10 or more is never a key (a key is one sign), so it is a level. For 1-9 the English text of the same section
-- decides: a value is marked only as often as English marks it (English writes "at 4" for a level and "on 2" for a key).
-- 28 Nov 2026 (Fable check B2): "all" = a word that also counts things ("tot 5" combo points, "tot 4 totems", "in
-- plaats van 15" Energy, fr "jusqu'à 15 Énergie", ru "до 45 м"): there EVERY value needs the English text's say-so.
local LVL_AMBIG = {
	nlNL = { op = true, tot = "all", van = "all" },
	deDE = { bis = "all", von = "all" },
	frFR = { ["jusqu'à"] = "all" },
	ptBR = { no = true },
	ruRU = { ["на"] = true, ["до"] = "all", ["До"] = "all" },
}

--- Translated text (as in the language tables, before LiveKeys) -> the English text of the same section; built once
--- per language from the tables, which have the same sections in the same order.
local enOf, enOfLoc = nil, nil
local function LevelEnglish(text)
	local tr = Translated()
	if not tr then
		return nil
	end
	local loc = ns.GetEffectiveLocaleCode and ns:GetEffectiveLocaleCode()
	if enOfLoc ~= loc or not enOf then
		enOf, enOfLoc = {}, loc
		local function add(t, e)
			if type(t) == "string" and type(e) == "string" then
				enOf[t] = e
			end
		end
		for token, list in pairs(CLASSES) do
			for i, sec in ipairs(list) do
				add(tr[token] and tr[token][i] and tr[token][i][2], sec[2])
			end
		end
		for token, list in pairs(ROLES) do
			for i, r in ipairs(list) do
				local t = tr.ROLES and tr.ROLES[token] and tr.ROLES[token][i]
				if t and t.body then
					add(t.body, r.body)
					local tc, ec = RoleChunks(t.body), RoleChunks(r.body)
					for k = 1, math.min(#tc, #ec) do
						add(tc[k], ec[k])
					end
					if #tc == 4 and #ec == 4 then
						add(tc[1] .. "\n" .. tc[2] .. "\n" .. tc[4], ec[1] .. "\n" .. ec[2] .. "\n" .. ec[4])
					end
				end
			end
		end
		for token, p in pairs(PLANS) do
			add(tr.PLANS and tr.PLANS[token] and tr.PLANS[token].body, p.body)
		end
		for i, sec in ipairs(COMMON) do
			add(tr.COMMON and tr.COMMON[i] and tr.COMMON[i][2], sec[2])
		end
	end
	return enOf[liveSrc[text] or text]
end

--- 30 Dec 2026: the texts or keys changed (ForeverHardcore.lua): forget what was worked out from the old ones.
function ns.ForeverHowToForget()
	enOf, enOfLoc = nil, nil
	for k in pairs(keyMapCache) do
		keyMapCache[k] = nil
	end
end

local function StartsWithAny(s, list)
	for _, w in ipairs(list or {}) do
		if s:sub(1, #w) == w then
			return true
		end
	end
	return false
end

--- Put the short level word in front of every level the sentence names by its words (see above). `short` = "lvl" etc.
--- `budget` = { [value] = how often English marks it }, for the words of LVL_AMBIG (nil = none known: 1-9 not marked).
--- Returns the text and the list of marked values.
local function MarkLevelWords(text, loc, short, budget)
	local before, after, chain = {}, LVL_AFTER[loc] or {}, LVL_CHAIN[loc] or LVL_CHAIN.enUS
	for _, w in ipairs(LVL_BEFORE[loc] or LVL_BEFORE.enUS) do
		before[w] = true
	end
	local ambig = LVL_AMBIG[loc] or {}
	local units = LVL_UNIT[loc] or LVL_UNIT.enUS
	local out, pos, lastEnd, values, used = {}, 1, nil, {}, {}
	while true do
		local s, e = text:find("%d+", pos)
		if not s then
			break
		end
		local n = tonumber(text:sub(s, e))
		local from = math.max(1, s - 40)
		local pre = text:sub(from, s - 1)
		local atStart = from == 1
		local prev1 = pre:sub(-1)
		local nxt = text:sub(e + 1, e + 24)
		local mark = false
		-- not part of a key, a decimal, a range or a talent rank ("F1", "1.5", "4-5", "2/2")
		-- and a decimal comma (nl/de/fr/es/pt/ru "1,5 seconde", Fable check B2)
		local whole = not prev1:find("[%w%-%./,]") and not nxt:find("^[%-%.,]%d") and not nxt:find("^%-")
			and not nxt:find("^%w") and not nxt:find("^/")
		if whole and n and n >= 1 and n <= 60 then
			local rest = nxt:gsub("^%s+", ""):lower()
			local unit = StartsWithAny(rest, units) or nxt:find("^%s?%%") ~= nil
			local word = pre:match("([^%s%(%*]+)%s$")
			-- "- 12:" / "- 12 :" at a line start, and a head inside a line after a full stop ("Shift-C. 44: Hammer")
			local head = false
			if nxt:find("^%s?:") and (pre:find("\n%- $") or (atStart and pre:find("^%- $")) or pre:find("%. $")
				or pre:find("\n$") or (atStart and pre == "")) then
				head = true
			end
			-- the text's own level word already in front ("level 40 at the earliest", "nivel 20"): leave it
			local own = word and (word:lower() == short:lower() or word:lower() == (LVL_LONG[loc] or "level"):lower()
				or word:lower() == "level")
			-- "- Talents: ... on Shift-F1, 25. ... on 3, 40." (Fable check B5): a number of 10+ (never a key) right after
			-- ", " that ends the sentence is the level the list of spells comes at, in every language.
			local tail = n >= 10 and pre:sub(-2) == ", " and (nxt == "" or nxt:find("^%.%s") or nxt:find("^%.$")
				or nxt:find("^%.\n") or nxt:find("^%.%]"))
			if own then
				mark = false
			elseif head or tail then
				mark = true
			elseif not unit and word and (before[word] or before[word:lower()]) then
				mark = true
			elseif not unit and word and ambig[word] then
				-- a key or a level: 10+ is a level; 1-9 only as often as the English text marks that value
				-- ("all": every value only as often as English marks it)
				local byEnglish = budget ~= nil and (budget[n] or 0) > (used[n] or 0)
				if ambig[word] == "all" then
					mark = byEnglish
				else
					mark = n >= 10 or byEnglish
				end
			elseif not unit and lastEnd then
				for _, c in ipairs(chain) do
					if text:sub(lastEnd + 1, s - 1) == c then
						mark = true
					end
				end
			end
			if not mark and not own then
				for _, a in ipairs(after) do
					if nxt:sub(1, #a) == a then
						mark = true
					end
				end
			end
		end
		out[#out + 1] = text:sub(pos, s - 1)
		if mark then
			out[#out + 1] = short .. " "
			lastEnd = e
			values[#values + 1] = n
			used[n] = (used[n] or 0) + 1
		else
			lastEnd = nil
		end
		out[#out + 1] = text:sub(s, e)
		pos = e + 1
	end
	out[#out + 1] = text:sub(pos)
	return table.concat(out), values
end

local function LevelMarks(text, keysInParens)
	if type(text) ~= "string" then
		return text
	end
	local loc = (ns.GetEffectiveLocaleCode and ns:GetEffectiveLocaleCode()) or "enUS"
	local short, long = LVL_SHORT[loc] or LVL_SHORT.enUS, LVL_LONG[loc] or LVL_LONG.enUS
	local budget
	if LVL_AMBIG[loc] then
		local en = LevelEnglish(text)
		if en then
			budget = {}
			local _, vals = MarkLevelWords(en, "enUS", "lvl")
			for _, v in ipairs(vals) do
				budget[v] = (budget[v] or 0) + 1
			end
		end
	end
	text = MarkLevelWords(text, loc, short, budget)
	if long ~= short then
		text = text:gsub("%(" .. long .. " (%d)", function(d)
			return "(" .. short .. " " .. d
		end)
	end
	local function mark(n, tail)
		local v = tonumber(n)
		if not v or v < 1 or v > 60 or (keysInParens and KeyCode(n)) then
			return nil
		end
		return "(" .. short .. " " .. n .. tail
	end
	text = text:gsub("%((%d+)(%))", mark)
	-- "(10, from a quest)", and "(8 ; à partir du Rang 2 …)" / "(1; a partir do Grau 2 …)" in fr and pt
	text = text:gsub("%((%d+)(%s?[,;] )", mark)
	return text
end
ns.ForeverHowToLevelMarks = LevelMarks -- the offline check calls it

--- Sections whose plain brackets hold keys, by ENGLISH title.
local function KeySection(enTitle)
	return type(enTitle) == "string" and (enTitle:find("^Simple order") ~= nil or enTitle == "Beginner mistakes")
end

--------------------------------------------------------------------------------
-- 19 Nov 2026 (Rob's screenshot, mage level 9: "Enemy close to you? Frost Nova (V)" — "dat krijg ik pas als ik level 54
-- ben", via sparring). GEMETEN that day: Frost Nova rank 1 = level 10 (Forever DB2 SpellLevels 122 BaseLevel 10, and
-- MH's trainer data ForeverTrainerData.lua; rank 4 is level 54 — AFGELEID that the other addon showed the top rank).
-- The "Simple order" texts are fixed sentences and named spells you may not have yet. Now, for EVERY class (the role
-- texts already say "from N" themselves, see RoleBody):
-- the spells the English text names (matched against ns.FOREVER_SPELL_IDS) that this character does not know yet get
-- one grey line under the section, "Not learned yet: Frost Nova (level 10)", with the client's own spell name and the
-- first level from the trainer data. The translated texts keep the same sections in the same order, so the English
-- text of the same index is read.
--------------------------------------------------------------------------------
local function KnownAny(list)
	for _, id in ipairs(list or {}) do
		if IsPlayerSpell and select(2, pcall(IsPlayerSpell, id)) == true then
			return true
		end
		if IsSpellKnown and select(2, pcall(IsSpellKnown, id)) == true then
			return true
		end
	end
	return false
end

local function FirstLevel(token, name)
	local best
	for _, e in ipairs((ns.FOREVER_TRAINER_SPELLS or {})[token] or {}) do
		if e.n == name and (not best or e.l < best) then
			best = e.l
		end
	end
	return best
end

local notYetCache = {} -- englishText -> sorted list of names in it (the scan is the same every time)

--- 28 Nov 2026 (Fable check via Sparring 28-11): where `name` stands in `text` as a whole name, or nil. A plain find
--- let "Heal" (a Priest spell) match inside "Healing Touch" and "Lesser Heal", so a Druid could read "Not learned yet:
--- Heal". Now a letter right before or after does not count.
local function FindWord(text, name, init)
	local from = init or 1
	while true do
		local s, e = text:find(name, from, true)
		if not s then
			return nil
		end
		local before, after = text:sub(s - 1, s - 1), text:sub(e + 1, e + 1)
		if not before:find("%a") and not after:find("%a") then
			return s
		end
		from = s + 1
	end
end
ns.ForeverHowToFindWord = FindWord -- the offline check calls it

--- The grey "not learned yet" line for an English text, or nil when you know every spell it names.
local function NotYetLine(token, english)
	if type(english) ~= "string" or not ns.FOREVER_SPELL_IDS then
		return nil
	end
	local names = notYetCache[english]
	if not names then
		-- Every whole-name place of every name; then a shorter name that only stands INSIDE a longer one found here
		-- ("Heal" in "Lesser Heal", "Shield" in "Power Word: Shield") is dropped.
		local spots = {} -- { name, s, e }
		-- 30 Nov 2026 (Rob via Sparring: "Ja, voor die kat-volgorde"): from 3 letters, not 4. GEMETEN: 2 of the 487 names
		-- have 3 (Rip, Sap), and both were never found, so Rip never reached the Cat's row (class_check C9). FindWord keeps
		-- a whole-word match ("Rip" is not found inside "Ripple").
		for name in pairs(ns.FOREVER_SPELL_IDS) do
			if #name >= 3 then
				local from = 1
				while true do
					local s = FindWord(english, name, from)
					if not s then
						break
					end
					spots[#spots + 1] = { name, s, s + #name - 1 }
					from = s + #name
				end
			end
		end
		local first = {}
		for _, a in ipairs(spots) do
			local inside = false
			for _, b in ipairs(spots) do
				if #b[1] > #a[1] and b[2] <= a[2] and b[3] >= a[3] then
					inside = true
					break
				end
			end
			if not inside and (not first[a[1]] or a[2] < first[a[1]]) then
				first[a[1]] = a[2]
			end
		end
		names = {}
		for name in pairs(first) do
			names[#names + 1] = name
		end
		-- The order they appear in the sentence.
		table.sort(names, function(a, b)
			return first[a] < first[b]
		end)
		notYetCache[english] = names
	end
	local out = {}
	for _, name in ipairs(names) do
		local list = ns.FOREVER_SPELL_IDS[name]
		if not KnownAny(list) then
			local shown = (C_Spell and C_Spell.GetSpellName and list[1] and C_Spell.GetSpellName(list[1])) or name
			local lv = FirstLevel(token, name)
			out[#out + 1] = lv and ns:L("FHOWTO_NOTYET_LV_FMT"):format(shown, lv) or shown
		end
	end
	if #out == 0 then
		return nil
	end
	return GREY_NOTE .. ns:L("FHOWTO_NOTYET_FMT"):format(table.concat(out, ", ")) .. "|r"
end

--------------------------------------------------------------------------------
-- 5 Dec 2026 (Rob via Sparring 05-12, letterlijk: "Go", on "Tooltips in "Zo speel je" daarna, als nieuwe klus"; the gap in
-- IDEEEN "Tooltips van het spel overal", 19 Nov): every spell name in the How you play text becomes the game's spell
-- link, so hovering it shows the game's own tooltip (the page hooks its links with ns.ForeverHookLinks, shift-click =
-- chat). Names: the client's own (the texts are written with them) plus the English table name, whole words only,
-- longest first ("Lesser Heal" before "Heal"), never inside markup or an existing link. Outside a colour run the name
-- gets the link blue; inside one (a **bold** name, a grey note) only the link, so its colour stays. The id: the highest
-- rank this character knows, else the first. Last result: ns.ForeverHowToLinkLast() (`/mh howtolinks`).
--------------------------------------------------------------------------------
local linkNames, linkNamesFull
local linkLast = { linked = 0, names = 0, distinct = {} }

local function LinkNames()
	if linkNames and linkNamesFull then
		return linkNames
	end
	local english = (GetLocale and GetLocale() or "enUS") == "enUS"
	local seen, list, full = {}, {}, true
	for en, ids in pairs(ns.FOREVER_SPELL_IDS or {}) do
		local client = ClientName(en)
		if client == en and not english then
			full = false -- no client name yet: build again next time
		end
		for _, n in ipairs({ client, en }) do
			if type(n) == "string" and #n >= 3 and not seen[n] then
				seen[n] = true
				list[#list + 1] = { n, ids }
			end
		end
	end
	table.sort(list, function(a, b)
		if #a[1] ~= #b[1] then
			return #a[1] > #b[1]
		end
		return a[1] < b[1]
	end)
	linkNames, linkNamesFull = list, full
	return list
end

--- Is there a letter (Latin, Latin-1/Extended, Greek, Cyrillic) or digit at byte `pos`? `back`: pos is the LAST byte of
--- the character before a name (walk back to its lead byte).
local function LetterAt(text, pos, back)
	local b = text:byte(pos)
	if not b then
		return false
	end
	if b < 0x80 then
		return string.char(b):find("%w") ~= nil
	end
	if back then
		while b and b >= 0x80 and b < 0xC0 and pos > 1 do
			pos = pos - 1
			b = text:byte(pos)
		end
	end
	local cp
	if b >= 0xC0 and b < 0xE0 then
		local b2 = text:byte(pos + 1) or 0x80
		cp = (b - 0xC0) * 64 + (b2 - 0x80)
	else
		return false -- 3- and 4-byte characters here are punctuation (—, “, ”, …, «, nbsp come as 2-byte, checked below)
	end
	if cp == 0xA0 or cp == 0xAB or cp == 0xBB or cp == 0xD7 or cp == 0xF7 then
		return false
	end
	return (cp >= 0xC0 and cp <= 0x24F) or (cp >= 0x370 and cp <= 0x52F)
end

--- The markup in `text`: protected spans { s, e } (colour codes, links, textures, |n, ||) and the colour depth after
--- each colour code { pos, depth }.
local function Markup(text)
	local spans, depthAt, depth = {}, {}, 0
	local i = 1
	while true do
		local p = text:find("|", i, true)
		if not p then
			break
		end
		local c = text:sub(p + 1, p + 1)
		local e = p
		if c == "c" then
			e = p + 9
			depth = depth + 1
			depthAt[#depthAt + 1] = { p, depth }
		elseif c == "r" then
			e = p + 1
			depth = math.max(0, depth - 1)
			depthAt[#depthAt + 1] = { p, depth }
		elseif c == "H" then
			local _, e1 = text:find("|h", p + 2, true)
			local _, e2 = e1 and text:find("|h", e1 + 1, true)
			e = e2 or #text
		elseif c == "T" or c == "A" then
			local _, e1 = text:find("|" .. c:lower(), p + 2, true)
			e = e1 or #text
		elseif c == "n" or c == "|" then
			e = p + 1
		end
		spans[#spans + 1] = { p, e }
		i = e + 1
	end
	return spans, depthAt
end

local function BestId(ids)
	for k = #ids, 1, -1 do
		local id = ids[k]
		if IsPlayerSpell and select(2, pcall(IsPlayerSpell, id)) == true then
			return id
		end
		if IsSpellKnown and select(2, pcall(IsSpellKnown, id)) == true then
			return id
		end
	end
	return ids[1]
end

local function LinkSpells(text)
	if type(text) ~= "string" or text == "" or not ns.FOREVER_SPELL_IDS then
		return text
	end
	local spans, depthAt = Markup(text)
	-- Markup right before or after a name is a border too ("|cffffd100Heroic Strike|r": the 0 is no letter of the name).
	local spanEnd, spanStart = {}, {}
	for _, sp in ipairs(spans) do
		spanEnd[sp[2]], spanStart[sp[1]] = true, true
	end
	local claims = {}
	local function Free(s, e)
		for _, sp in ipairs(spans) do
			if s <= sp[2] and e >= sp[1] then
				return false
			end
		end
		for _, c in ipairs(claims) do
			if s <= c[2] and e >= c[1] then
				return false
			end
		end
		return true
	end
	for _, entry in ipairs(LinkNames()) do
		local name = entry[1]
		local from = 1
		while true do
			local s, e = text:find(name, from, true)
			if not s then
				break
			end
			if (spanEnd[s - 1] or not LetterAt(text, s - 1, true)) and (spanStart[e + 1] or not LetterAt(text, e + 1))
				and Free(s, e) then
				claims[#claims + 1] = { s, e, entry }
			end
			from = e + 1
		end
	end
	linkLast.names = #LinkNames()
	if #claims == 0 then
		return text
	end
	table.sort(claims, function(a, b)
		return a[1] < b[1]
	end)
	local out, pos, d, di = {}, 1, 0, 1
	local idOf = {}
	for _, c in ipairs(claims) do
		while depthAt[di] and depthAt[di][1] < c[1] do
			d = depthAt[di][2]
			di = di + 1
		end
		local name, ids = c[3][1], c[3][2]
		idOf[name] = idOf[name] or BestId(ids)
		local link = ("|Hspell:%d|h%s|h"):format(idOf[name], text:sub(c[1], c[2]))
		out[#out + 1] = text:sub(pos, c[1] - 1)
		out[#out + 1] = d == 0 and ("|cff71d5ff" .. link .. "|r") or link
		pos = c[2] + 1
		linkLast.distinct[name] = true
	end
	out[#out + 1] = text:sub(pos)
	linkLast.linked = linkLast.linked + #claims
	return table.concat(out)
end
ns.ForeverHowToLinkSpells = LinkSpells

--- A page fill starts: count from zero (the page links section by section).
function ns.ForeverHowToLinkBegin()
	linkLast.linked, linkLast.distinct = 0, {}
end

--- For `/mh howtolinks`: how many names the last fill linked, out of how many it looked for, and which.
function ns.ForeverHowToLinkLast()
	local list = {}
	for n in pairs(linkLast.distinct) do
		list[#list + 1] = n
	end
	table.sort(list)
	return linkLast.linked, linkLast.names, list, linkNamesFull
end

--- The English "Simple order" text of a class section, or nil for any other section.
local function OrderPart(title, body)
	if type(title) == "string" and title:find("^Simple order") then
		return body
	end
	return nil
end

--- A role body. The role texts already say "(from 18)" after every spell that comes later (written so on 16 Nov), so
--- they get no extra "not learned yet" line: it would only say the same twice. Kept as one place to change that.
local function RoleBody(token, list, r)
	return r.body
end

--- The whole text for one class, sections first, then the part every class shares.
local function TextFor(token)
	local parts = {}
	local tr = Translated()
	local cls = (tr and tr[token]) or CLASSES[token]
	if cls then
		for i, sec in ipairs(cls) do
			local en = CLASSES[token] and CLASSES[token][i]
			local note = en and NotYetLine(token, OrderPart(en[1], en[2]))
			local keys = en and KeySection(en[1])
			parts[#parts + 1] = HEAD .. sec[1] .. "|r\n" .. Format(LevelMarks(LiveKeys(token, sec[2], keys), keys))
				.. (note and ("\n" .. note) or "")
		end
		-- 17 Nov 2026 (Rob via Sparring 17-11: the Talented gap is a bug): the talent levels in the texts count the first
		-- point at 10. The Legacy perk Talented gives points up to 5 levels sooner; one line says so, with your rank if MH
		-- can read it (ns.ForeverTalentedRank, ForeverMacros.lua; AFGELEID until measured in the client).
		local r = ns.ForeverTalentedRank and ns.ForeverTalentedRank()
		parts[#parts + 1] = GREY_NOTE .. (type(r) == "number" and ns:L("FHOWTO_TALENTED_RANK_FMT"):format(r)
			or ns:L("FHOWTO_TALENTED_NOTE")) .. "|r"
	else
		parts[#parts + 1] = ns:L("FHOWTO_NOT_WRITTEN_FMT"):format(ClassName(token))
	end
	-- Per section, English when a language does not have it yet (21 Nov 2026: "Talents: reset and Dual Spec" is new).
	for i, en in ipairs(COMMON) do
		local sec = (tr and tr.COMMON and tr.COMMON[i]) or en
		parts[#parts + 1] = HEAD .. sec[1] .. "|r\n" .. Format(LiveKeys(token, sec[2]))
	end
	return table.concat(parts, "\n\n")
end
ns.ForeverHowToPlayText = TextFor

--- 25 Nov 2026: "Which weapon?" title + raw body, or nil (only the Druid so far; ns.ForeverWeaponAdvice).
local function WeaponAdvice()
	if not ns.ForeverWeaponAdvice then
		return nil
	end
	local ok, t, b = pcall(ns.ForeverWeaponAdvice)
	if ok and t then
		return t, b
	end
	return nil
end

--- 21 Nov 2026: the "level as X, tank as Y" block for this class in this client's language, or nil (classes that cannot
--- tank). Returns title, body (raw).
local function PlanFor(token)
	local tr = Translated()
	local p = (tr and tr.PLANS and tr.PLANS[token]) or PLANS[token]
	if not p then
		return nil
	end
	return p.title, p.body
end

--- 17 Nov 2026 (overview pages Camping and Legacy, ForeverOverview.lua): one shared section in this client's language,
--- by its English title ("Camping", "Legacy Points"). Returns title, body (raw: **bold** marks, "- " lines) or nil.
--- The translated COMMON tables have the same sections in the same order, so the index of the English title is used.
function ns.ForeverHowToCommon(englishTitle)
	local idx
	for i, sec in ipairs(COMMON) do
		if sec[1] == englishTitle then
			idx = i
		end
	end
	if not idx then
		return nil
	end
	local tr = Translated()
	local sec = (tr and tr.COMMON and tr.COMMON[idx]) or COMMON[idx]
	return sec[1], sec[2]
end

local win, shown
local showAllRoles = false

--- The role blocks for this class: yours in full, the rest folded (titles only) unless "Other roles" is open.
--- Returns the text (or nil when the class has no roles written) and whether there is anything folded.
local function RolesText(token)
	local tr = Translated()
	local list = (tr and tr.ROLES and tr.ROLES[token]) or ROLES[token]
	if not list or #list == 0 then
		return nil, false
	end
	local band = ns.GetForeverDirection and ns.GetForeverDirection()
	local mine, others = {}, {}
	for _, r in ipairs(list) do
		if band and r.band == band then
			mine[#mine + 1] = r
		else
			others[#others + 1] = r
		end
	end
	local parts = {}
	for _, r in ipairs(mine) do
		parts[#parts + 1] = HEAD .. r.title .. "|r\n" .. Format(LevelMarks(LiveKeys(token, RoleBody(token, list, r))))
	end
	if #others > 0 then
		if showAllRoles then
			for _, r in ipairs(others) do
				parts[#parts + 1] = HEAD .. r.title .. "|r\n" .. Format(LevelMarks(LiveKeys(token, RoleBody(token, list, r))))
			end
		else
			local names = {}
			for _, r in ipairs(others) do
				names[#names + 1] = r.title
			end
			parts[#parts + 1] = HEAD .. ns:L(#mine > 0 and "FHOWTO_ROLES_OTHER" or "FHOWTO_ROLES_ALL") .. "|r\n"
				.. ns:L("FHOWTO_ROLES_FOLDED_FMT"):format(table.concat(names, ", "))
		end
	end
	return table.concat(parts, "\n\n"), #others > 0
end

--- 17 Nov 2026 (the overview's How you play page, ForeverOverview.lua): the same content as this window, as separate
--- sections so the page can show headings and a table of contents. Class quests, Camping and Legacy Points are left
--- out: they have their own tabs there. Bodies are raw (**bold**, "- " lines, colour codes from the direction block).
--[[
	25 Nov 2026 — tabs (Rob via Sparring 25-11: "zo'n lange lap tekst. Kunnen we dat venster niet beter indelen? Met
	tabbladen van mijn part"; GO "Ja, je mag het zo sturen"). Start = your direction's role (intro, simple order,
	mistakes) and the class basics; Your keys; Weapon & stats; Group (tank plan, Dual Spec); Levels. The text itself is
	not changed, only divided. Class sections go by their ENGLISH title (the translations keep the same order).
]]
local TAB_INDEX = { start = 1, keys = 2, gear = 3, group = 4, levels = 5 }
local COMMON_TAB = { ["Before you start"] = "keys", ["Talents: reset and Dual Spec"] = "group" }

local function ClassTab(en)
	if type(en) ~= "string" then
		return "keys"
	end
	if en == "What it does" or en == "Beginner mistakes" or en:find("^Simple order") then
		return "start"
	end
	if en == "What comes later" then
		return "levels"
	end
	return "keys" -- "Levels 1-10: your buttons" and the class's own (Stances, Seals and auras, Your demon ...)
end

-- RoleChunks: defined above LevelMarks since 28 Nov 2026 (the English lookup there uses it).

--[[
	26 Nov 2026 — "Your race: <race>" in the Start tab (Rob via Sparring: "misschien is dat een goed idee om dat uit te
	leggen. Niet alleen bij de Druid natuurlijk, maar bij alle Taurens … ook andere specs … als extra info vermelden bij
	de klas"; on the proposal: "ja , ik zag bv ook dat deze druid ook Cultivation heeft :)"). Only your own race, and under
	it only the lines for your own class. Facts: mh-research + an independent second check (Sparring, 25 Nov; DB2
	1.60.1.71091/71139, Wowhead Forever tooltips, Kaivax dev notes 2360696 24 Sep - 2 Nov, hotfix thread 2403040 to 23
	Nov); register: docs/forever/RAS_FEITEN.md. Every spell id GEMETEN in DB2 SpellName 71091 (26 Nov), race ids in
	ChrRaces (95 High Order Skyborne = Alliance, 96 Windshaper Skyborne = Horde). Spell names through <S:id> tokens, so
	every client says its own name. <S:EUREKA> = the Gnome's Eureka! of this class (a different id per class).
	"Charged" (Windshaper) has three ids with different German names (Geladen / Aufgeladen), so its line describes it
	instead of naming it.
]]
local RACE_INFO = {
	[1] = { base = { "FRACE_HUM_1", "FRACE_HUM_2", "FRACE_HUM_3", "FRACE_HUM_4" }, cls = {
		{ "FRACE_HUM_C_STUN", WARRIOR = true, ROGUE = true, HUNTER = true, PALADIN = true },
		{ "FRACE_HUM_C_SPIRIT", PRIEST = true, MAGE = true, WARLOCK = true, PALADIN = true },
		{ "FRACE_HUM_C_PERC", ROGUE = true, HUNTER = true } } },
	[3] = { base = { "FRACE_DWA_1", "FRACE_DWA_2", "FRACE_DWA_3", "FRACE_DWA_4" }, cls = {
		{ "FRACE_DWA_C_TANK", WARRIOR = true, PALADIN = true },
		{ "FRACE_DWA_C_ROG", ROGUE = true },
		{ "FRACE_DWA_C_HUN", HUNTER = true } } },
	[4] = { base = { "FRACE_NE_1", "FRACE_NE_2", "FRACE_NE_3", "FRACE_NE_4" }, cls = {
		{ "FRACE_NE_C_MELD", HUNTER = true, PRIEST = true },
		{ "FRACE_NE_C_ROG", ROGUE = true },
		{ "FRACE_NE_C_DRU", DRUID = true },
		{ "FRACE_NE_C_DRU2", DRUID = true } } },
	[7] = { base = { "FRACE_GNO_1", "FRACE_GNO_2", "FRACE_GNO_3", "FRACE_GNO_4" }, cls = {
		{ "FRACE_GNO_C_ROG", ROGUE = true },
		{ "FRACE_GNO_C_PRI", PRIEST = true },
		{ "FRACE_GNO_C_WLK", WARLOCK = true } } },
	[2] = { base = { "FRACE_ORC_1", "FRACE_ORC_2", "FRACE_ORC_3" }, cls = {
		{ "FRACE_ORC_C_CMD_HUN", HUNTER = true },
		{ "FRACE_ORC_C_CMD_WLK", WARLOCK = true },
		{ "FRACE_ORC_C_CURSE", WARRIOR = true, ROGUE = true, HUNTER = true, SHAMAN = true, WARLOCK = true } } },
	[5] = { base = { "FRACE_UND_1", "FRACE_UND_2", "FRACE_UND_3", "FRACE_UND_4", "FRACE_UND_5" }, cls = {
		{ "FRACE_UND_C_CAST", PRIEST = true, MAGE = true, WARLOCK = true } } },
	[6] = { base = { "FRACE_TAU_1", "FRACE_TAU_2", "FRACE_TAU_3", "FRACE_TAU_4" }, cls = {
		{ "FRACE_TAU_C_DRU", DRUID = true },
		{ "FRACE_TAU_C_HUN", HUNTER = true },
		{ "FRACE_TAU_C_SHA", SHAMAN = true } } },
	[8] = { base = { "FRACE_TRO_1", "FRACE_TRO_2", "FRACE_TRO_3", "FRACE_TRO_4", "FRACE_TRO_5" }, cls = {
		{ "FRACE_TRO_C_HUN", HUNTER = true } } },
	[95] = { base = { "FRACE_SKY_1", "FRACE_SKY_2", "FRACE_SKY_3", "FRACE_SKY_HO" } },
	[96] = { base = { "FRACE_SKY_1", "FRACE_SKY_2", "FRACE_SKY_3", "FRACE_SKY_WS" }, cls = {
		{ "FRACE_SKY_C_SHA", SHAMAN = true },
		{ "FRACE_SKY_C_DRU", DRUID = true },
		{ "FRACE_SKY_C_HUN", HUNTER = true } } },
}
-- 26 Nov 2026, Fable check (Sparring, DB2 71139 + Wowhead + dev notes; bouwchat measured what it could, RAS_FEITEN.md):
-- Rogue Eureka! 1259812 keeps Stealth (Attributes_1 0x20, like Vanish/Sprint) -> "Not in Stealth" gone; Skysight can be
-- cast while moving (SpellInterrupts 14), Read Leyline not (15); Purification Potion needs level 47; Ghost Wolf and
-- Travel Form +40%, Cheetah +30% (SpellEffect aura 31); Gnome Rage/Energy lines merged into GNO_3; Undead Paladin line out.
ns.FOREVER_RACE_INFO = RACE_INFO -- the offline check reads it
local EUREKA = { WARRIOR = 1259813, ROGUE = 1259812, MAGE = 1259817, WARLOCK = 1259821, PRIEST = 1259823 }

--- The "Your race" block for this character's race and the class `token`: title, raw body; or nil (race not written).
local function RaceSection(token)
	if not UnitRace then
		return nil
	end
	local ok, name, _, rid = pcall(UnitRace, "player")
	local r = ok and RACE_INFO[rid]
	if not r then
		return nil
	end
	local lines = { ns:L("FRACE_INTRO") }
	for _, k in ipairs(r.base) do
		lines[#lines + 1] = "- " .. ns:L(k)
	end
	local mine = {}
	for _, c in ipairs(r.cls or {}) do
		if c[token] then
			mine[#mine + 1] = "- " .. ns:L(c[1])
		end
	end
	if token == "PRIEST" then
		mine[#mine + 1] = "- " .. ns:L("FRACE_PRI_OWN")
	end
	if #mine > 0 then
		lines[#lines + 1] = "**" .. ns:L("FRACE_FORCLASS_FMT"):format(ClassName(token)) .. "**"
		for _, l in ipairs(mine) do
			lines[#lines + 1] = l
		end
	end
	local body = table.concat(lines, "\n"):gsub("<S:EUREKA>", "<S:" .. (EUREKA[token] or EUREKA.WARRIOR) .. ">")
	if ns.ForeverWeaponAdviceTokens then
		body = ns.ForeverWeaponAdviceTokens(body)
	end
	return ns:L("FRACE_TITLE_FMT"):format(name or "?"), LiveKeys(token, body)
end

--[[
	28 Nov 2026 — "Until level X" (Rob via Sparring 28-11, with his Hunter: "bij how to play er eigenlijk vanuit gegaan
	word dat je al level 10 bent en er niet verteld word wat je tot die tijd moet doen ... en kijken of dat bij andere
	classes dat ook zo is"; on the proposal: "ja voor untill level 10"). Below the level your role starts at, the top of
	Start shows the class's own "Levels 1-10: your buttons" and "Simple order" (texts written for level 1 on), with one
	line saying when your role starts. It goes away by itself at that level. The start level is the role's own "From
	level N" in its English text. Marksmanship and Survival say "From level 1", but their order needs Aspect of the Hawk
	and the pet (both level 10), so they count as 10. No direction chosen: the lowest start level of the class's roles
	(so a Warrior or a Druid without a direction gets no block: Arms and Balance start at 1).
]]
-- 30 Nov 2026 (Warrior check F1): Fury (3rd Warrior role) counts from 10 like every class block; until Whirlwind it
-- shows the Arms order (playAs in ROLES), so 10-19 no longer keep the bare class order (no Overpower, no Bloodrage).
local ROLE_FROM_OVERRIDE = { HUNTER = { [2] = 10, [3] = 10 }, WARRIOR = { [3] = 10 } }

-- 28 Nov 2026: spells of a class's Simple order that are no step of the row in the living block (English names).
-- auto = starts by itself when you press one of `by` (Hunter: GEMETEN by Rob in the game, 28 Nov); close = only for an
-- enemy up close, melee = needs a melee weapon (Hunter: DB2 71139 SpellEquippedItems, see the 28 Nov melee check).
-- heal = the "Low on health?" spells of that class's Simple order (28 Nov, Rob: "en ja voor low on health").
-- 28 Nov 2026 (Rob via Sparring, "ja", on the advice to set Mend Pet and Concussive Shot apart like "Low on health"; then
-- every role order read for buttons that only belong to one situation, each with its own line): Hunter Mend Pet +
-- Concussive Shot, Warrior Taunt + Victory Rush, Druid Growl + Innervate + Hurricane, Mage Ice Block, Priest Fade,
-- Rogue Evasion, Shaman Mana Tide Totem, Warlock Health Funnel, Paladin Hammer of Justice + Exorcism. NOT moved: buttons
-- that are a step when they light up (Mongoose Bite, Counterattack, Riposte, Revenge, Overpower) and Cleave / Swipe /
-- Multi-Shot, which the texts mix into a normal step.
-- 30 Nov 2026: attacks that replace your next swing (GEMETEN DB2 71139 SpellMisc Attributes_0 bit 0x4; the class checker
-- found Heroic Strike and Cleave without a line, Rob: "a en be ja").
local NEXT_SWING = { ["Maul"] = true, ["Heroic Strike"] = true, ["Cleave"] = true, ["Raptor Strike"] = true }
-- Same day: a "Keep on" spell that costs Rage (out of a fight you have 0, so it cannot go on before the pull).
-- GEMETEN: SpellPower PowerType 1 (tools/class_check.py C1). Rob: "a en be ja".
local KEEP_NOTE = { ["Battle Shout"] = "FHOWTO_EARLY_KEEP_RAGE",
	-- 30 Nov 2026 (Druid check T1): the Druid's buffs work only as a caster, so before Bear/Cat Form
	["Mark of the Wild"] = "FHOWTO_EARLY_KEEP_CASTER", ["Gift of the Wild"] = "FHOWTO_EARLY_KEEP_CASTER",
	["Thorns"] = "FHOWTO_EARLY_KEEP_CASTER",
	-- 30 Nov 2026 (Shaman F7): Icy Veins Enh "Rockbiter Weapon when solo, Flametongue Weapon in groups" (8024, client name)
	["Rockbiter Weapon"] = { "FHOWTO_EARLY_KEEP_FLAME_FMT", 8024 },
	-- 1 Dec 2026 late (controleronde Mage A T2 + B T4; Rob via Sparring 01-12: "advies"): one line in text and panel: Ice /
	-- Frost Armor while levelling, Mage Armor (6117, 34) when mana is the problem. Only once you know Mage Armor (known).
	["Ice Armor"] = { "FHOWTO_EARLY_KEEP_ARMOR_FMT", 6117, known = true },
	["Frost Armor"] = { "FHOWTO_EARLY_KEEP_ARMOR_FMT", 6117, known = true },
	-- 2 Dec 2026 (stack b A+B): no heals in Moonkin (DB2 SpellShapeshift); Prayer of Spirit (27681, 60) for a group via
	-- the generic "(in a group: %s)" key; Instant Poison on both weapons (every Forever guide while levelling)
	["Moonkin Form"] = "FHOWTO_EARLY_KEEP_MOONKIN",
	["Divine Spirit"] = { "FHOWTO_EARLY_KEEP_FLAME_FMT", 27681, known = true },
	["Instant Poison"] = "FHOWTO_EARLY_KEEP_POISON" }
--- The note of a Keep on spell for this role (" (…)" or ""): the caster note only for a role in Bear/Cat Form.
local function KeepNoteText(en, form)
	local key = KEEP_NOTE[en]
	if type(key) == "table" and key.known then
		local f = (C_SpellBook and C_SpellBook.IsSpellKnown) or IsSpellKnown
		local ok, yes = pcall(f or function() end, key[2])
		if not (ok and yes) then
			return ""
		end
	end
	if type(key) == "table" then
		local nm = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(key[2])) or "?"
		return " " .. ns:L(key[1]):format(nm)
	end
	if not key or (key == "FHOWTO_EARLY_KEEP_CASTER" and not form) then
		return ""
	end
	return " " .. ns:L(key)
end
-- 30 Nov 2026, klus 7 (Rob via Sparring 30-11: "is het niet handiger om dan 2 soorten lijnen te maken met een volgorde bij
-- 1 vijand en een volgorde bij meerdere vijanden?" → "doe maar klus 7"): a second row "N or more enemies" under the
-- normal order, only when `need` (the role's AoE spell) is known. min = from how many enemies (source per entry). The
-- `need` spells leave their "Several enemies?" line when the row shows. English names; one step per key, like row 1.
local AOE_ORDER = {
	DRUID = {
		-- Bear (Rob: "Enrage → Demoralizing Roar → Swipe → Maul"; Swipe from 2, Rob "Ja" 30 Nov). GEMETEN DB2 71139
		-- SpellEffect: Swipe 779 EffectChainTargets 3, Demoralizing Roar 99 ImplicitTarget 22/15 (area round you), Faerie
		-- Fire 770 ImplicitTarget 6 and no chain = one target, so it stays out of this row.
		-- 30 Nov 2026 (T5, Icy Veins Feral 15 Nov: Swipe fills when Primal Bite is on cooldown): Primal Bite (40) first
		{ form = "bear", min = 2, need = { "Swipe" },
			order = { "Enrage", "Demoralizing Roar", "Primal Bite", "Swipe", "Maul" } },
		-- Cat: no row. Every Cat Form spell hits one target (mh-research 30 Nov, DB2: Swipe needs Bear Form; Icy Veins).
		-- Balance: Hurricane (40); 3+ while levelling (Icy Veins).
		{ band = 1, min = 3, need = { "Hurricane" }, order = { "Moonfire", "Insect Swarm", "Hurricane", "Wrath" } },
	},
	-- The rest: mh-research 30 Nov 2026 (C:\Users\RobHu\Tools\verhuizing\aoe-per-class-30-11.md): spell levels GEMETEN in
	-- ForeverTrainerData, thresholds and order from the guides named per line (O). Healers (Holy/Disc/Resto) and
	-- Assassination, Subtlety, Shadow get no row: no AoE of their own (Shadow: no Mind Sear in Forever, GEMETEN).
	WARRIOR = {
		-- 2+ (warcraftmaps, Mobalytics, Icy Veins)
		-- drop1 = leaves the "1 enemy" row when this row shows (on one enemy it is just a weaker hit; AFGELEID)
		{ form = "defensive", min = 2, need = { "Thunder Clap", "Cleave" }, drop1 = { "Cleave" },
			order = { "Demoralizing Shout", "Thunder Clap", "Revenge", "Shield Slam", "Cleave" } },
		-- 2 for Sweeping Strikes / Cleave (Icy Veins); Whirlwind 3+ in a group only, so not in this row
		-- 30 Nov 2026 (Warrior check N2): Sweeping Strikes (30 Rage) leaves the 1-enemy row too
		{ form = "battle", min = 2, need = { "Thunder Clap", "Cleave", "Sweeping Strikes" },
			drop1 = { "Cleave", "Sweeping Strikes" },
			order = { "Demoralizing Shout", "Sweeping Strikes", "Thunder Clap", "Rend", "Mortal Strike", "Cleave" } },
		-- 2 for Cleave; Whirlwind always from 36 (Icy Veins)
		{ form = "berserker", min = 2, need = { "Cleave", "Whirlwind" }, drop1 = { "Cleave" },
			order = { "Demoralizing Shout", "Whirlwind", "Bloodthirst", "Cleave" } },
	},
	PALADIN = {
		-- Protection 2+ (Mobalytics, road-to.pro); Consecration full effect on 4 (Blizzard, 15 Oct)
		{ band = 2, min = 2, need = { "Consecration" }, order = { "Holy Shield", "Consecration", "Judgement", "Holy Strike" } },
		-- Retribution: sources differ (road-to.pro 2+, Mobalytics 3+); 3+ because Consecration costs a lot of mana
		-- 30 Nov 2026 (Paladin check F5, Rob's choice 2a via Sparring: "jouw advies"): out of the 1-enemy row (mana = your heal)
		{ band = 3, min = 3, need = { "Consecration" }, drop1 = { "Consecration" },
			order = { "Consecration", "Judgement", "Holy Strike" } },
	},
	-- Hunter. 30 Nov 2026 (Hunter check F3/T3, Rob's choices 4 and 7 via Sparring: "jouw advies"): BM and MM from 2
	-- enemies, and Multi-Shot leaves the 1-enemy row (it shares its cooldown with Aimed Shot, Wowhead 2643; Icy Veins
	-- BM/MM: "never used in single-target combat … against 2 or more targets, this should always be used"). Survival:
	-- Explosive Trap leaves the 1-enemy row (Icy Veins SV uses no trap on one enemy; Warcraft Tavern Immolation).
	-- 12 Dec 2026 (controleronde A2Y, MEASURED SpellCategories/SpellCooldowns 71346): Multi-Shot, Aimed Shot AND Strider
	-- Kick (1317257) share Category 2: Multi-Shot and Aimed Shot lock the other two for 6 s, Strider Kick for 8 s. So a
	-- Survival from 30 who uses Multi-Shot on one enemy puts his Strider Kick on hold.
	HUNTER = {
		{ band = 1, min = 2, need = { "Multi-Shot" }, drop1 = { "Multi-Shot" },
			order = { "Multi-Shot", "Explosive Trap", "Volley" } },
		{ band = 2, min = 2, need = { "Multi-Shot" }, drop1 = { "Multi-Shot" },
			order = { "Multi-Shot", "Explosive Trap", "Volley" } },
		{ band = 3, min = 3, need = { "Multi-Shot" }, drop1 = { "Explosive Trap" },
			order = { "Multi-Shot", "Explosive Trap", "Volley" } },
	},
	-- Combat: Blade Flurry (talent 30), 2+ (Icy Veins)
	ROGUE = {
		-- 30 Nov 2026 (Rogue check F6/F2, Rob's choice 2: "jouw advies"): Blade Flurry leaves the 1-enemy row (Icy Veins
		-- Combat: "to kill two mobs at once"); Adrenaline Rush is a line now ("A strong enemy?"), not in this row too.
		{ band = 2, min = 2, need = { "Blade Flurry" }, drop1 = { "Blade Flurry" },
			order = { "Blade Flurry", "Slice and Dice", "Sinister Strike", "Eviscerate" } },
	},
	-- Shaman 3+ (Mobalytics, stillsixty). Fire Nova (12) bursts from your Fire totem, so a Fire totem goes first. Magma
	-- Totem has no key of its own (block D), so the row names Searing Totem, which has one.
	-- 30 Nov 2026 (Shaman check F3/N2, Rob's standing yes via Sparring): Fire Nova and Chain Lightning leave Elemental's
	-- 1-enemy row (Icy Veins Ele: "on cooldown when fighting 3+ enemies"); Enhancement's Lightning Bolt only with the talent
	-- Maelstrom Weapon (408498, as in ForeverTalentNext; Icy Veins Enh / Mobalytics: "at 5 stacks"), else a hard cast that
	-- resets your swing. ifKnown = { [name] = spell id }: that step only once the id is known.
	SHAMAN = {
		{ band = 1, min = 3, need = { "Fire Nova", "Chain Lightning" }, drop1 = { "Fire Nova", "Chain Lightning" },
			order = { "Searing Totem", "Fire Nova", "Chain Lightning" } },
		{ band = 2, min = 3, need = { "Fire Nova" }, ifKnown = { ["Lightning Bolt"] = 408498 },
			order = { "Searing Totem", "Fire Nova", "Flame Shock", "Stormstrike", "Lightning Bolt" } },
	},
	-- Mage 3+ (Icy Veins Fire/Frost, conquestcapped)
	-- 30 Nov 2026 (Mage check T2/T6, ronde B): Arcane from 4 enemies, without Flamestrike (Icy Veins Arcane: "3 or fewer
	-- mobs, it's usually not worth it"; solo Frost Nova, Cone of Cold, Arcane Explosion); Fire's Blast Wave only here.
	MAGE = {
		{ band = 1, min = 4, need = { "Arcane Explosion", "Flamestrike", "Blizzard" },
			drop1 = { "Arcane Explosion", "Flamestrike", "Blizzard" },
			order = { "Frost Nova", "Cone of Cold", "Arcane Explosion" } },
		{ band = 2, min = 3, need = { "Arcane Explosion", "Flamestrike", "Blizzard" },
			drop1 = { "Arcane Explosion", "Flamestrike", "Blizzard", "Blast Wave" },
			order = { "Frost Nova", "Flamestrike", "Blast Wave", "Cone of Cold", "Arcane Explosion" } },
		{ band = 3, min = 3, need = { "Arcane Explosion", "Flamestrike", "Blizzard" },
			drop1 = { "Arcane Explosion", "Flamestrike", "Blizzard" },
			order = { "Frost Nova", "Cone of Cold", "Blizzard", "Arcane Explosion" } },
	},
	-- Warlock 3+ (ForeverDB, Mobalytics); on 2 enemies: your DoTs on both, no AoE (Warcraft Tavern). Forever calls the
	-- curse Bane of Agony.
	WARLOCK = {
		{ band = 1, min = 3, need = { "Rain of Fire" }, drop1 = { "Rain of Fire", "Hellfire" },
			order = { "Corruption", "Bane of Agony", "Rain of Fire" } },
		{ band = 2, min = 3, need = { "Rain of Fire" }, drop1 = { "Rain of Fire", "Hellfire" },
			order = { "Corruption", "Bane of Agony", "Rain of Fire" } },
		{ band = 3, min = 3, need = { "Rain of Fire" }, drop1 = { "Rain of Fire", "Hellfire" },
			order = { "Immolate", "Rain of Fire" } },
	},
}

-- 4 Dec 2026 (Rob via Sparring, Rogue: "zou 2 niet voor 1 moeten zitten ???"; ronde A + B agree): a "from behind" hit
-- and its "from the front" fallback are not two steps but one choice. You open from behind (Stealth/Prowl), the enemy
-- turns to you, then the front one. So the behind one stands right before the front one in the row, with a line under
-- it; dagger = only with a dagger in the main hand (DB2 Forever 71139: Backstab 53 Daggers only), else it leaves the row.
-- The class text said "Sinister Strike (1) ... Backstab (2) instead", which the row read as 1 → 2.
local ORDER_BEHIND = {
	ROGUE = { { "Backstab", "Sinister Strike", dagger = true } },
	DRUID = { { "Shred", "Claw" } },
}

-- 28 Dec 2026 (Rob via Sparring: Ravage stood in the line under the row, "Nee, ook bij Order Now bij ons zie ik het niet"):
-- an opener that shares its key with a later step. The row takes one step per key, so it never got its own button. It goes
-- right before that step, only when the key's own macro casts it in that state (now.state) and you know it.
-- after = right after that step instead, whatever key comes next (the Rogue's Garrote: Rob via Sparring, "ja"); only in a
-- direction's own row, where its line stands under the row.
local ORDER_OPENER = {
	DRUID = { { "Ravage", before = "Shred", form = "cat", state = "prowl" } },
	-- 30 Dec 2026 (Rob via Sparring: "Ik neem  B", per direction the best one; DRUID_ROGUE_RONDE_A/B_2026-12-30.md): only
	-- the first one you can use goes in. Assassination: Ambush with a dagger; Combat: Cheap Shot; else Garrote.
	ROGUE = { { "Ambush", after = "Stealth", state = "stealth", band = 1, dagger = true },
		{ "Cheap Shot", after = "Stealth", state = "stealth", band = 2 },
		{ "Garrote", after = "Stealth", state = "stealth" } },
}

-- 30 Dec 2026 (controleronde, two blind Opus rounds agree; Method, games.gg, Warcraft Tavern, and MH's own steps 2 and 3):
-- Rake comes before Claw. The row read Shred and Claw from the opener sentence, so Rake ended up behind them. Rake goes
-- right after Ravage (then Shred is no opener any more), else right before Claw (Shred stays the opener).
local ORDER_FIRST = {
	DRUID = { { "Rake", after = "Ravage", before = "Claw" } },
}

-- 30 Dec 2026 (Sparring 30-12, two rounds A + B; tooltips and DB2 71619 GEMETEN, the kill times AFGELEID): Arcane Missiles
-- rank 1 (8) does 27 a second, Frostbolt rank 2 16, Fireball rank 2 18 + its DoT. So it is step 2 at 8-9 (the class text's
-- row), for Frost up to 13 and for Fire up to 11 (the texts name those levels). ORDER_UNTIL = above `to` that step
-- leaves that direction's row again.
local ORDER_UNTIL = {
	MAGE = { { "Arcane Missiles", band = 2, to = 11 }, { "Arcane Missiles", band = 3, to = 13 } },
}

--- true/false = the main hand is / is not a dagger; nil = unreadable (then nothing leaves the row)
local function MainHandDagger()
	local id = GetInventoryItemID and GetInventoryItemID("player", 16)
	if not id then
		return false
	end
	local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if not info then
		return nil
	end
	local _, _, _, _, _, classID, subID = info(id)
	if classID == nil then
		return nil
	end
	return classID == 2 and subID == 15
end

local ORDER_EXTRA = {
	-- 30 Nov 2026 (Hunter check A+B, Rob via Sparring: "Ik volg uiteraard weer jouw advies" + choices 1-12 "jouw
	-- advies"): emergency and situation buttons were steps of the row (F1: Feign Death in 248 rows). Lines now: Feign
	-- Death / Deterrence (trouble), Disengage / Scatter Shot / Intimidation (an enemy on you; Icy Veins: Disengage
	-- "useful anytime you are in melee"), Bestial Wrath / Rapid Fire (a strong enemy: Rapid Fire has a 5 min cooldown,
	-- Wowhead 3045), Wing Clip for Survival. closeBand (K6/F5): for Survival, Raptor Strike stays a STEP of the row.
	HUNTER = { auto = "Auto Shot", by = { "Serpent Sting", "Arcane Shot" }, close = "Raptor Strike", melee = true,
		closeBand = 3,
		situ = { { "Mend Pet", "FHOWTO_EARLY_PETHEAL_FMT" }, { "Concussive Shot", "FHOWTO_EARLY_SLOW_FMT" },
			{ "Feign Death", "FHOWTO_EARLY_TROUBLE_FMT" }, { "Deterrence", "FHOWTO_EARLY_TROUBLE_FMT" },
			{ "Disengage", "FHOWTO_EARLY_AGGRO_FMT" }, { "Scatter Shot", "FHOWTO_EARLY_AGGRO_FMT" },
			{ "Intimidation", "FHOWTO_EARLY_AGGRO_FMT" },
			-- 2 Dec 2026 (stack a rest, Opus A + Opus B, B over A; Rob: "Ik volg jouw advies"): all traps share 30 s (DB2
			-- Category 411); placed at your feet, also in a fight (DB2)
			{ "Freezing Trap", "FHOWTO_EARLY_FTRAP_FMT" },
			-- 3 Dec 2026 (stack d, Sonnet-A + Opus-B agreed; Sparring: "we kunnen gewoon alles gaan doen"): Frost Trap,
			-- all directions, also in a fight (Forever); block D, so liveD
			{ "Frost Trap", "FHOWTO_EARLY_FROSTTRAP_FMT", liveD = true },
			{ "Bestial Wrath", "FHOWTO_EARLY_STRONG_FMT" }, { "Rapid Fire", "FHOWTO_EARLY_STRONG_FMT" },
			{ "Wing Clip", "FHOWTO_EARLY_RUNAWAY_FMT", band = 3 } } },
	-- 30 Nov 2026 (Mage check A+B, Rob's standing yes via Sparring; ronde B's set D): Counterspell the interrupt (F2),
	-- Evocation for mana (F3; 8 min, Icy Veins "Important Abilities"), Presence of Mind + Arcane Power on ONE line and
	-- Combustion (3 min cooldowns; Icy Veins Arcane/Fire: not in the rotation; F5), Ice Block + Blink on one line, only
	-- for Frost (F6; Icy Veins Arcane/Fire: "don't waste Mana Blinking away"). The wand line says "finish it" (F4).
	-- Ice Lance replaces Fire Blast in the row (shared 8 s cooldown, F7); its tooltip names Fire Blast as the finisher.
	MAGE = { close = "Frost Nova", wand = "Shoot", wandKey = "FHOWTO_EARLY_WAND_PRI_FMT",
		situ = { { "Ice Block", "FHOWTO_EARLY_TROUBLE_FMT", band = 3, pair = { "Blink", "FHOWTO_EARLY_TROUBLE2_FMT" } },
			{ "Counterspell", "FHOWTO_EARLY_INTERRUPT_FMT" },
			{ "Polymorph", "FHOWTO_EARLY_SHEEP_FMT" }, -- 2 Dec 2026 (stack a rest A+B): Beast/Humanoid/Critter (DB2 193)
			{ "Evocation", "FHOWTO_EARLY_MANA_FMT" },
			{ "Presence of Mind", "FHOWTO_EARLY_STRONG_FMT", pair = { "Arcane Power", "FHOWTO_EARLY_STRONG2_FMT" } },
			{ "Combustion", "FHOWTO_EARLY_STRONG_FMT" },
			-- 2 Dec 2026 (emergency buttons A+B): the wards share one 30 s cooldown (DB2 Category 56), two lines
			{ "Remove Lesser Curse", "FHOWTO_EARLY_CURSE_FMT" },
			{ "Fire Ward", "FHOWTO_EARLY_WARD_FIRE_FMT" }, { "Frost Ward", "FHOWTO_EARLY_WARD_FROST_FMT" },
			-- 3 Dec 2026 (stack d A+B agreed): Mana Shield (Z) all directions; Dampen Magic an optional line, only alone
			-- (it weakens heals on you too; block D, so liveD)
			{ "Mana Shield", "FHOWTO_EARLY_MSHIELD_FMT" },
			{ "Dampen Magic", "FHOWTO_EARLY_DAMPEN_FMT", alone = true, liveD = true },
			-- 3 Dec 2026 (stack d twijfel 3; Rob via Sparring: "Uiteraard volg ik je advies"): Cold Snap (Frost talent,
			-- Shift-C), only the part both rounds back: it makes your Frost spells ready again
			{ "Cold Snap", "FHOWTO_EARLY_COLDSNAP_FMT", band = 3 },
			-- 4 Dec 2026 (Rob via Sparring: "zijn er meer van die "fouten" zoals backstab op de verkeerde plek ?"; ronde A
			-- + B agree, DB2 71139 Scorch 22, Cone of Cold 26 / 210 mana): Scorch is Fireball's swap when the enemy is close
			-- (Fire text :675 "instead of Fireball"), Cone of Cold only when the enemy is close and Ice Lance not ready
			-- (Frost text :697). Lines, not steps.
			{ "Scorch", "FHOWTO_EARLY_SCORCH_FMT", band = 2, after = { 133 } }, -- Fireball
			-- 4 Dec 2026 late (controleronde 5.17.1, ronde B; GEMETEN: Ice Lance 1312002 is a talent, ForeverMacros
			-- talent=true, ForeverTalentNext): the line names Ice Lance, so it waits for that talent; without it Cone of
			-- Cold stays a step of the row, as before b17bb7b (skipNeeds).
			{ "Cone of Cold", "FHOWTO_EARLY_CONECOLD_FMT", band = 3, names = { 1312002 }, needs = 1312002,
				skipNeeds = true }, -- Ice Lance
			-- 4 Dec 2026 (choice K1, Rob via Sparring: "ik volg je advies"): the class text says "Frostbolt (2) or Fireball
			-- (1)": one choice. Once Frostbolt is known (4) it is the step and Fireball a line; before 4 Fireball stays the step.
			{ "Fireball", "FHOWTO_EARLY_ORFIREBALL_FMT", classText = true, needs = 116, skipNeeds = true,
				after = { 116 } }, -- Frostbolt
			-- 4 Dec 2026 (choice K4, Rob via Sparring: "ik volg je advies"; ronde A + B agree): Ice Lance is a line, not a
			-- step. Unfrozen it does 1/2 to 1/4 of Fire Blast (Forever tooltips, DB2 71139) and they share one 8 s cooldown
			-- (SpellCategories 19); the guides: Ice Lance only on a Frozen enemy or with Fingers of Frost, Fire Blast to
			-- finish or while moving. So the 30 Nov `replaces` (Ice Lance took Fire Blast's place) is gone: Fire Blast is
			-- the last step again.
			{ "Ice Lance", "FHOWTO_EARLY_ICELANCE_FMT", band = 3, names = { 122 }, after = { 2136 } } } }, -- Frost Nova; Fire Blast
	-- 30 Nov 2026 (Priest check A+B, Rob via Sparring: "Ik volg uiteraard weer jouw advies"; ronde B's tested form):
	-- heal = also Greater Heal / Heal (C fell out of the line from 16); wandKey = the Priest's own wand sentence ("finish
	-- with your wand", Icy Veins); solo = a healer's "Alone, nobody to heal?" line with these attack icons (Icy Veins
	-- Disc/Holy 16 Nov); Fade only helps in a group (Icy Veins Holy); Silence = the interrupt; Inner Focus / Power
	-- Infusion (3 min cooldowns) and Shadow Word: Death (30% of your own health if the enemy lives, Wowhead) are lines.
	PRIEST = { heal = { "Renew", "Greater Heal", "Heal", "Lesser Heal" }, wand = "Shoot",
		wandKey = "FHOWTO_EARLY_WAND_PRI_FMT",
		solo = { "Holy Fire", "Smite", "Penance", "Mind Blast", "Shadow Word: Pain" },
		-- 2 Dec 2026 (review round B T3, Rob's standing "advies"): alone, the ROW has no Penance (a heal you keep for
		-- yourself). Evening (mini round A F2 + B F3, both): the row follows the healer's OWN text, Discipline r.694 "Alone:
		-- Shield, Holy Fire, Smite, Mind Blast, Shadow Word: Pain, Penance …", the same order as `solo` (the group line).
		soloRow = { "Holy Fire", "Smite", "Mind Blast", "Shadow Word: Pain" },
		-- 4 Dec 2026 (order check, Rob via Sparring: "ik volg je advies"): Holy's OWN text (r.735) says alone "questing
		-- with Smite and your wand"; the wand has its own line, so Holy's row alone is Smite (not Discipline's row)
		soloRowBand = { [2] = { "Smite" } },
		groupHeal = { "Power Word: Shield", "Renew", "Prayer of Mending", "Penance", "Greater Heal", "Heal", "Lesser Heal",
			"Flash Heal", "Prayer of Healing", "Holy Nova" },
		situ = { { "Fade", "FHOWTO_EARLY_AGGRO_PRI_FMT" }, { "Silence", "FHOWTO_EARLY_INTERRUPT_FMT" },
			{ "Inner Focus", "FHOWTO_EARLY_IFOCUS_FMT" }, { "Power Infusion", "FHOWTO_EARLY_PINF_FMT" },
			{ "Shadow Word: Death", "FHOWTO_EARLY_SWDB_FMT", band = 3 },
			-- 2 Dec 2026 (stack a rest A+B): a talent, so the line only shows once you have it; 30 s on the enemy
			{ "Vampiric Embrace", "FHOWTO_EARLY_VEMBRACE_FMT" },
			-- 2 Dec 2026 (emergency buttons A+B): every direction; DB2 lets the dispels work in Shadowform (mask 28).
			-- Abolish/Cure Disease share key Shift-C: two items, the key's picture decides.
			{ "Psychic Scream", "FHOWTO_EARLY_PANIC_FMT" },
			{ "Abolish Disease", "FHOWTO_EARLY_DISEASE_FMT" }, { "Cure Disease", "FHOWTO_EARLY_DISEASE_FMT" },
			{ "Dispel Magic", "FHOWTO_EARLY_DISPELM_FMT" },
			-- 3 Dec 2026 (stack d A+B agreed): Fear Ward every race in Forever (block D, so liveD); Shackle Undead
			{ "Fear Ward", "FHOWTO_EARLY_FEARWARD_FMT", liveD = true },
			{ "Shackle Undead", "FHOWTO_EARLY_SHACKLE_FMT" } } },
	-- 30 Nov 2026 (Paladin check A+B, Rob via Sparring: "Ik volg uiteraard weer jouw advies"): emergency and situation
	-- buttons were steps of the row (F3, N4, F4, N1). Lay on Hands (20 min, all your mana: Wowhead 633), Templar's
	-- Bulwark (5 min) for the tank, Purify/Cleanse and Divine Favor for the healer, Repentance (Humanoids only; Icy Veins
	-- Ret: also Repentance then Judgement), Swift Judgement (a spare taunt, 1 min), Hammer of Wrath (20% health or less:
	-- Wowhead 24275), Light's Vigil (then Holy Shock on the same player: Wowhead 1310911). names/after = client names.
	-- soloRow (1 Dec 2026, Rob's Priest fix, Sparring 01-12): a Holy Paladin alone plays like Retribution (its own text:
	-- "Nothing to heal: your Seal (3), Judgement (2) and Holy Strike (1) ... from 30 Holy Shock"). "^" = a pattern.
	-- groupHeal (1 Dec 2026) = the heals of the role's own "Simple order (in a group)", for the "In a group you heal:"
	-- line of a healer alone (no buffs, totems or attacks); same for the other three healer classes.
	PALADIN = { heal = { "Holy Light" }, soloRow = { "^Seal of ", "Judgement", "Holy Strike", "Holy Shock" },
		groupHeal = { "Flash of Light", "Holy Light", "Holy Shock" },
		situ = { { "Hammer of Justice", "FHOWTO_EARLY_INTERRUPT_FMT" },
		{ "Exorcism", "FHOWTO_EARLY_UNDEAD_FMT" },
		{ "Hammer of Wrath", "FHOWTO_EARLY_HOW_FMT" },
		-- 2 Dec 2026 (emergency buttons A+B): Divine Shield / Divine Protection share key Z and a 5 min cooldown (DB2
		-- Category 37); two items, the key's picture decides which one shows. Divine Shield first (Warcraft Tavern Prot:
		-- "make Divine Shield your priority"), then Lay on Hands. Blessing of Protection: on a friend, not the tank
		-- (pacify; Icy Veins Ret 15 Nov), so only in a group. Blessing of Freedom: root and slow immune (DB2).
		{ "Divine Shield", "FHOWTO_EARLY_TROUBLE_FMT" },
		{ "Divine Protection", "FHOWTO_EARLY_TROUBLE_FMT" },
		{ "Lay on Hands", "FHOWTO_EARLY_TROUBLE_FMT" },
		{ "Blessing of Protection", "FHOWTO_EARLY_BOP_FMT", group = true },
		{ "Blessing of Freedom", "FHOWTO_RACE_ROOT_FMT" },
		{ "Templar's Bulwark", "FHOWTO_EARLY_BIGHIT_FMT", band = 2 },
		{ "Swift Judgement", "FHOWTO_EARLY_TAUNT2_FMT", band = 2, names = { 20271 } }, -- Judgement
		{ "Purify", "FHOWTO_EARLY_DISPEL_FMT", healer = true },
		{ "Cleanse", "FHOWTO_EARLY_DISPEL_FMT", healer = true },
		{ "Divine Favor", "FHOWTO_EARLY_BIGHEAL_FMT", healer = true },
		{ "Light's Vigil", "FHOWTO_EARLY_VIGIL_FMT", healer = true, after = { 20473 } }, -- Holy Shock
		{ "Repentance", "FHOWTO_EARLY_REPENT_FMT", band = 3, after = { 20271 } }, -- Judgement
		-- 3 Dec 2026 (stack d A+B agreed; Forever: Judgement no longer uses up your seal): Seal of the Crusader for Ret
		-- only (Prot: B found no source), Seal of Justice and Turn Undead every direction, Holy Wrath Holy + Prot (A has a
		-- Wowhead quote against it for Ret; its 2 s stun is new in Forever). Seals and Holy Wrath are on own Alt keys or
		-- block D, so liveD. The seal lines name Judgement after the key (s.after = client name).
		{ "Seal of the Crusader", "FHOWTO_EARLY_CRUSADER_FMT", band = 3, liveD = true, after = { 20271 } },
		{ "Seal of Justice", "FHOWTO_EARLY_SJUSTICE_FMT", liveD = true, after = { 20271 } },
		-- twijfel 6 (Rob: "Uiteraard volg ik je advies"): one Seal of Wisdom line for every direction
		{ "Seal of Wisdom", "FHOWTO_EARLY_SWISDOM_FMT", liveD = true, after = { 20271 } },
		{ "Turn Undead", "FHOWTO_EARLY_TURNUNDEAD_FMT" },
		{ "Holy Wrath", "FHOWTO_EARLY_HOLYWRATH_FMT", band = 1, liveD = true },
		{ "Holy Wrath", "FHOWTO_EARLY_HOLYWRATH_FMT", band = 2, liveD = true } } },
	-- 30 Nov 2026 (Druid check A+B, Rob: "ik volg uiteraard je advies"): Growl only for the Bear (F6: on the old layout F
	-- is Cower as a cat); Innervate and Hurricane only as a caster (F5: DB2 SpellShapeshift, not in Bear/Cat Form);
	-- Starfire a Balance line with Eclipse, not its opener (F4, Icy Veins Balance 4 Nov, Warcraft Tavern); Feral Charge a
	-- bear line for a far enemy, not a second pull step (T11); a Resto Druid alone levels with Wrath and Moonfire (F3).
	-- soloRow (1 Dec 2026): alone the Resto Druid's row is Moonfire, then Wrath (its own text r.111/531); the "Level as a
	-- caster" line (soloOff) is then not needed.
	DRUID = { heal = { "Rejuvenation", "Healing Touch" }, soloRow = { "Moonfire", "Wrath" },
		groupHeal = { "Rejuvenation", "Regrowth", "Swiftmend", "Wild Growth", "Healing Touch" },
		situ = { { "Growl", "FHOWTO_EARLY_TAUNT_FMT", form = "bear" },
		{ "Innervate", "FHOWTO_EARLY_MANA_FMT", caster = true }, { "Hurricane", "FHOWTO_EARLY_AOE_FMT", caster = true },
		{ "Starfire", "FHOWTO_EARLY_ECLIPSE_FMT", band = 1, names = { 408248, 5176 }, needs = 408248 }, -- Eclipse (talent), Wrath
		{ "Feral Charge", "FHOWTO_EARLY_FAR_FMT", form = "bear" },
		{ "Wrath", "FHOWTO_EARLY_SOLO_FMT", healer = true, soloOff = true, names = { 8921 } }, -- Moonfire
		-- 2 Dec 2026 (stack a rest A+B): Roots only as a caster (in Bear Form V is Bash); no "one enemy at a time"
		-- (Overgrowth makes it three, Wowhead 339)
		{ "Entangling Roots", "FHOWTO_EARLY_ROOTS_FMT", caster = true },
		-- 29 Nov 2026 (Rob: "swipe doen we eigenlijk alleen maar met 3 of meer"; GEMETEN Forever 779: "Swipe 3 nearby
		-- enemies"): out of the Bear's row, its own line, only for the Bear role.
		-- 30 Nov 2026 (Rob via Sparring: "Ja", replacing "3 of meer"): Swipe from TWO enemies, instead of Maul. Two research
		-- rounds: Maul 15 Rage on one target (next swing), Swipe 20 Rage on up to 3, so on 2 it is about twice as much per
		-- Rage (AFGELEID from those numbers). The threshold lives only in this text key (FHOWTO_EARLY_AOE3_FMT is gone).
		{ "Swipe", "FHOWTO_EARLY_AOE2_FMT", form = "bear" },
		-- 30 Nov 2026 (Rob via Sparring 30-11: "ja op je advies"; Bash 2 s stun from 14, GEMETEN DB2 71139 in ronde B):
		-- only for the Bear role, like Swipe. That a stun stops a cast is AFGELEID (as for the Paladin's Hammer of Justice).
		{ "Bash", "FHOWTO_EARLY_INTERRUPT_FMT", form = "bear" },
		-- 30 Nov 2026 (Rob via Sparring: "Ja, voor die kat-volgorde"; Rob GEMETEN: Prowl → Faerie Fire breaks Prowl): for
		-- the cat Faerie Fire is no step of the row (it stood right after Prowl when Shred was not bought yet) but a line:
		-- after your opener. The bear keeps it as its pull (this skip is per form, see `skip` in EarlyBlock).
		{ "Faerie Fire", "FHOWTO_EARLY_FF_CAT_FMT", form = "cat" },
		-- 28 Dec 2026 (Rob: "die komt ook niet bij 'met wat Press voor'"): Ravage has its own line, right under the row
		-- (order), because key 3's picture is Shred. GEMETEN: DB2 71619 Attributes_0 0x20000 (only from stealth) on Ravage
		-- and Pounce, not on Shred; Wowhead Forever 6785 435% + 42 against 6800 200% + 32 (both 60 Energy).
		{ "Ravage", "FHOWTO_EARLY_RAVAGE_FMT", form = "cat", after = { 5221, 5221 }, order = true }, -- Shred, Shred
		-- a table in `after` = the first of these you know, else the last: Ravage took Shred's place on 3 in Prowl
		{ "Pounce", "FHOWTO_EARLY_POUNCE_FMT", form = "cat", after = { { "Ravage", "Shred" } } }, -- (stack a rest A+B)
		-- 2 Dec 2026 (emergency buttons A+B): Barkskin in every form (physical damage only); Tranquility for the healer
		-- in a group; Rebirth in a group (30 min, a seed); poison/curse (until 15 Dec 2026 caster only; now also in a form,
		-- see below). Frenzied Regeneration already has the Bear's "Low on health?" line.
		{ "Barkskin", "FHOWTO_EARLY_BARK_FMT" },
		{ "Tranquility", "FHOWTO_EARLY_TRANQ_FMT", healer = true, soloOff = true },
		{ "Rebirth", "FHOWTO_EARLY_REBIRTH_FMT", group = true },
		-- 15 Dec 2026 (Rob via Sparring 15-12, dispel from Cat Form): the dispel keys got formDispel (ForeverBlock_Druid.lua),
		-- so in a form one press leaves it and dispels. Own Druid texts that say so, now also in a form. Poison not in Bear
		-- Form: in 12 x 4 its key (Shift-Q) is Challenging Roar there. That Forever leaves the form for a dispel is AFGELEID.
		{ "Abolish Poison", "FHOWTO_EARLY_POISON_DRUID_FMT", noform = "bear" },
		{ "Cure Poison", "FHOWTO_EARLY_POISON_DRUID_FMT", noform = "bear" },
		{ "Remove Curse", "FHOWTO_EARLY_CURSE_DRUID_FMT" },
		-- 3 Dec 2026 (stack d A+B agreed): Nature's Grasp works in forms, but its key X is a different spell in Bear/Cat
		-- Form, so a caster line; Hibernate Balance + Resto (advice: not Feral); Dash and Cower for the cat, Challenging
		-- Roar for the bear. Cower and Challenging Roar only in a group (they share the Rogue's / Warrior's text).
		{ "Nature's Grasp", "FHOWTO_EARLY_NGRASP_FMT", caster = true },
		{ "Hibernate", "FHOWTO_EARLY_HIBERNATE_FMT", caster = true },
		{ "Dash", "FHOWTO_EARLY_DASH_FMT", form = "cat" },
		-- 15 Dec 2026 (Rob via Sparring 15-12: "vanaf wanneer kan je in katvorm eigenlijk een beetje goed damage doen aan
		-- meerdere vijanden?"; rounds A + B agree, Tools\verhuizing\kat_aoe_{A,B}_2026-12-15.md): never, every Cat Form
		-- spell hits one target, Swipe is Bear only (mask 144, DB2 71427). So for the cat a line that points to the Bear's
		-- Swipe, only once Swipe is learned (16). Its key comes from KeyOfMap (Swipe = 4, the bear key; AFGELEID).
		{ "Swipe", "FHOWTO_EARLY_CAT_AOE_FMT", form = "cat" },
		-- 4 Dec 2026 (order check, ronde A + B agree; DB2 71139 Ferocious Bite 1328618 from 24): one finisher moment,
		-- Rip (the step) on an enemy that lives long, Ferocious Bite on one that dies soon (:517)
		{ "Ferocious Bite", "FHOWTO_EARLY_FBITE_FMT", form = "cat", after = { 1079 } }, -- Rip
		{ "Cower", "FHOWTO_EARLY_THREAT_FMT", form = "cat", group = true },
		{ "Challenging Roar", "FHOWTO_EARLY_GROUPTAUNT_FMT", form = "bear", group = true } } },
	-- 30 Nov 2026 (Rogue check A+B, Rob via Sparring: "Ik volg uiteraard weer jouw advies" + choices 1-13 "jouw advies",
	-- in ronde B's form): the Stealth openers never showed (their keys show the normal spell; they live in now.alt and
	-- need the role text to name them). Lines: Garrote (from behind; Sub: until both points in
	-- Dirty Deeds), Ambush (Assa), Cheap Shot (from Stealth, not "A strong enemy?" alone: outside Stealth V is Kidney Shot),
	-- Sap; Kick (interrupt, none before); Vanish (trouble, Warcraft Tavern all builds), Adrenaline Rush (strong),
	-- Preparation, Cold Blood (Icy Veins Assa: keep it on cooldown, just before an Eviscerate). replaces = a builder
	-- that takes over from the old ones (Icy Veins Assa/Sub: Mutilate / Hemorrhage are then your only builder).
	ROGUE = { situ = { { "Evasion", "FHOWTO_EARLY_TROUBLE_FMT" },
		-- 28 Dec 2026: Garrote is a button in the row now (ORDER_OPENER), so its line stands under the row; back = one more
		-- sentence with what the key casts out of Stealth
		-- 30 Dec 2026: opener = only while that spell is the opener button; notOpener = only while it is not
		{ "Garrote", "FHOWTO_EARLY_GARROTE_FMT", band = 1, opener = "Garrote", order = true, back = "FHOWTO_EARLY_OPENER_BACK_FMT" },
		{ "Garrote", "FHOWTO_EARLY_GARROTE_FMT", band = 2, opener = "Garrote", order = true, back = "FHOWTO_EARLY_OPENER_BACK_FMT" },
		{ "Ambush", "FHOWTO_EARLY_GARROTE_FMT", band = 1, opener = "Ambush", order = true, back = "FHOWTO_EARLY_OPENER_BACK_FMT" },
		{ "Garrote", "FHOWTO_EARLY_GARROTE_LONG_FMT", band = 1, opener = "Ambush", order = true },
		{ "Cheap Shot", "FHOWTO_EARLY_CHEAPSHOT_OPEN_FMT", band = 2, opener = "Cheap Shot", order = true,
			back = "FHOWTO_EARLY_OPENER_BACK_FMT" },
		{ "Garrote", "FHOWTO_EARLY_GARROTE_NOSTUN_FMT", band = 2, opener = "Cheap Shot", order = true },
		{ "Garrote", "FHOWTO_EARLY_GARROTE_SUB_FMT", band = 3, after = { 14082 }, order = true, -- Dirty Deeds (esMX differs: client name)
			known = { 14082 }, points = { 105745, 2 }, knownKey = "FHOWTO_EARLY_GARROTE_FRONT_FMT", back = "FHOWTO_EARLY_OPENER_BACK_FMT" },
		{ "Ambush", "FHOWTO_EARLY_AMBUSH_FAST_FMT", band = 3, dagger = true, order = true },
		{ "Ambush", "FHOWTO_EARLY_AMBUSH_FMT", band = 1, notOpener = "Ambush" },
		{ "Cheap Shot", "FHOWTO_EARLY_CHEAPSHOT_FMT", notOpener = "Cheap Shot" },
		-- 2 Dec 2026 (stack a rest A+B): Kidney Shot, Gouge, Blind as their own lines; no pair with Cheap Shot (a Rogue
		-- whose text does not name Cheap Shot would get the Cheap Shot sentence with Kidney Shot in it)
		{ "Kidney Shot", "FHOWTO_EARLY_KIDNEY_FMT" },
		{ "Sap", "FHOWTO_EARLY_SAP_FMT" },
		{ "Kick", "FHOWTO_EARLY_INTERRUPT_FMT" }, { "Gouge", "FHOWTO_EARLY_GOUGE_FMT" },
		{ "Vanish", "FHOWTO_EARLY_TROUBLE_FMT" }, { "Blind", "FHOWTO_EARLY_BLIND_FMT" },
		{ "Adrenaline Rush", "FHOWTO_EARLY_STRONG_FMT" },
		{ "Preparation", "FHOWTO_EARLY_PREP_FMT", names = { 1856, 5277 } }, -- Vanish, Evasion
		{ "Cold Blood", "FHOWTO_EARLY_COLDBLOOD_FMT", after = { 2098 } }, -- Eviscerate
		{ "Sprint", "FHOWTO_EARLY_SPRINT_FMT" }, -- 2 Dec 2026 (emergency buttons A+B): off the GCD, keeps Stealth
		{ "Feint", "FHOWTO_EARLY_THREAT_FMT", group = true }, -- 3 Dec 2026 (stack d A+B): threat, so a group line
		-- 4 Dec 2026 (order check, ronde A + B agree): Rupture only on an enemy that will live long (Assa :787, Sub :829;
		-- Combat's text does not name it); Subtlety's Slice and Dice only in a long fight (:829). Eviscerate stays the step.
		{ "Rupture", "FHOWTO_EARLY_RUPTURE_FMT", band = 1, after = { 2098 } }, -- Eviscerate
		{ "Rupture", "FHOWTO_EARLY_RUPTURE_FMT", band = 3, after = { 2098 } },
		{ "Slice and Dice", "FHOWTO_EARLY_SND_FMT", band = 3, after = { 2098 } } },
		replaces = { ["Mutilate"] = { "Backstab", "Sinister Strike" }, ["Hemorrhage"] = { "Backstab", "Sinister Strike" } } },
	-- situ = other "only in this situation" buttons of the Simple order, each with its own line (Rob's Warlock, 28 Nov:
	-- "life tap staat ook in de volgorde, en eigenlijk moet je die gebruiken als je low op mana bent toch?"); the
	-- Warrior's Thunder Clap ("Several enemies?") and the Shaman's Earth Shock ("for when the enemy casts") the same way.
	-- 30 Nov 2026 (Shaman check A+B, Rob's standing yes via Sparring, ronde B's tested form): step = also a STEP of the
	-- row for that direction (was: Earth Shock for Enhancement, Icy Veins Enh "Cast Earth Shock on cooldown"; see SH below);
	-- pair = a second spell on the SAME line (two icons, one label: Earthbind/Frost Shock, Cure Poison/Cure Disease).
	-- 6 Dec 2026 (point SH, Rob via Sparring: "ja"; two Opus rounds, shaman_shocks_A/B_2026-12-06.md): Earth Shock is no
	-- step any more, also not for Enhancement. Flame Shock is Enhancement's step on an enemy that lives 12+ s (Mobalytics
	-- 4 Dec, Method 24 Nov, ForeverDB, Icy Veins Rotation; FS r2 ~99 dmg / 95 mana vs ES r3 ~70 / 85, DB2 71309), Earth
	-- Shock instead on one that dies sooner, and for every direction one line right under the row (s.order): no shock
	-- against a caster until it starts a spell (only Earth Shock interrupts, Effect 68; the shocks share one 6 s cooldown,
	-- DB2 Category 19). The old "In a group? take turns" line (Icy Veins Leveling alone) is gone. Lightning Mastery (2 min since 7 Dec) / Rage of the Farseer (3 min) and Nature's
	-- Swiftness are lines, not steps (T1/T2). Lesser Healing Wave is a heal (F6). A Resto Shaman alone: Flame Shock,
	-- then Lightning Bolt (T3; no wand).
	SHAMAN = { heal = { "Healing Wave", "Lesser Healing Wave" }, solo = { "Flame Shock", "Lightning Bolt" },
		groupHeal = { "Riptide", "Chain Heal", "Healing Wave", "Lesser Healing Wave" },
		soloKey = "FHOWTO_EARLY_SOLOSH_FMT",
		-- needs = the Flame Shock ranks (ForeverSpellIds): no "instead of Flame Shock" before you know it
		situ = { { "Earth Shock", "FHOWTO_EARLY_ESHOCK_SOON_FMT", band = 2, order = true, after = { 8050 }, -- Flame Shock
				needs = { 8050, 8052, 8053, 10447, 10448, 29228 } },
			{ "Earth Shock", "FHOWTO_EARLY_ESHOCK_CAST_FMT", order = true },
			{ "Earthbind Totem", "FHOWTO_EARLY_SLOW_FMT", band = 1, pair = { "Frost Shock", "FHOWTO_EARLY_SLOW2_FMT" } },
			{ "Lightning Mastery", "FHOWTO_EARLY_STRONG_FMT" }, { "Rage of the Farseer", "FHOWTO_EARLY_STRONG_FMT" },
			{ "Nature's Swiftness", "FHOWTO_EARLY_NSWIFT_FMT", healer = true, after = { 331 } }, -- Healing Wave
			{ "Cure Poison", "FHOWTO_EARLY_DISPEL_FMT", healer = true, pair = { "Cure Disease", "FHOWTO_EARLY_DISPEL2_FMT" } },
			{ "Mana Tide Totem", "FHOWTO_EARLY_MANA_FMT" },
			-- 2 Dec 2026 (emergency buttons A+B): Tremor pulses every 4 s (DB2), Grounding one spell per 10 s; both need
			-- their Totem item (K). Purge has no key on 12 x 4 (keys12), so liveD.
			{ "Stoneclaw Totem", "FHOWTO_EARLY_STONECLAW_FMT" }, -- stack a rest A+B: same Earth slot as Stoneskin (DB2)
			{ "Tremor Totem", "FHOWTO_EARLY_TREMOR_FMT" }, { "Grounding Totem", "FHOWTO_EARLY_GROUND_FMT" },
			{ "Purge", "FHOWTO_EARLY_PURGE_FMT", liveD = true },
			-- 3 Dec 2026 (stack d A+B agreed): the cleansing totems (Water, on the totem bar; need the Water Totem item)
			-- reuse the dispel lines; the disease one only in a group (A+B)
			-- check round 3 Dec (A+B): own totem lines, 1 per 5 s near the totem + the Water slot
			{ "Poison Cleansing Totem", "FHOWTO_EARLY_TPOISON_FMT", liveD = true },
			{ "Disease Cleansing Totem", "FHOWTO_EARLY_TDISEASE_FMT", group = true, liveD = true },
			-- 4 Dec 2026 (order check, ronde A + B agree; Forever tooltip "Tools: Fire Totem"): Enhancement's Fire Nova is
			-- for two or more enemies near your Fire totem (:948), not a step of the one-enemy row
			{ "Fire Nova", "FHOWTO_EARLY_FIRENOVA_FMT", band = 2 } } },
	-- 30 Nov 2026 (Warrior check A+B, Rob via Sparring: "Ik volg uiteraard weer jouw advies"): noform = not for a role in
	-- that stance. Thunder Clap not in Berserker Stance (F6, DB2 6343 Battle+Defensive); Taunt only for the tank (N1: on F
	-- in Battle Stance it does nothing); Execute a line, not a step (F4, Icy Veins Arms: "not into a weak mob"), not in
	-- Defensive Stance (key 4 is Sunder there); Shield Bash / Pummel the interrupt (T5, DB2 72 Battle+Defensive, 6552
	-- Berserker only); Death Wish and Reckless Swings situations, not steps (F1, N3); Spearing Strike a line (T4).
	WARRIOR = { situ = { { "Thunder Clap", "FHOWTO_EARLY_AOE_FMT", noform = "berserker" },
		{ "Taunt", "FHOWTO_EARLY_TAUNT_FMT", form = "defensive" },
		-- 2 Dec 2026 (stack a rest A+B): Mocking Blow only works in Battle Stance; the tank's back-up taunt, in a group
		{ "Mocking Blow", "FHOWTO_EARLY_MOCK_FMT", form = "defensive", group = true, names = { 355 }, after = { 2457, 71 } }, -- Taunt; Battle, Defensive Stance
		{ "Victory Rush", "FHOWTO_EARLY_AFTERKILL_FMT" },
		{ "Execute", "FHOWTO_EARLY_EXECUTE_FMT", noform = "defensive" },
		{ "Hamstring", "FHOWTO_EARLY_RUNAWAY_FMT", noform = "defensive" }, -- stack a rest A+B (Prot: V is Disarm)
		{ "Shield Bash", "FHOWTO_EARLY_INTERRUPT_FMT", form = "defensive" },
		{ "Pummel", "FHOWTO_EARLY_INTERRUPT_FMT", form = "berserker" },
		{ "Intercept", "FHOWTO_EARLY_INTERCEPT_FMT", form = "berserker" }, -- stack a rest A+B: 3 s stun, also in a fight
		{ "Death Wish", "FHOWTO_EARLY_STRONG_FMT" },
		{ "Recklessness", "FHOWTO_EARLY_RECK_FMT", form = "berserker" }, -- stack a rest A+B: 30 min, +20% damage taken
		{ "Reckless Swings", "FHOWTO_EARLY_RAGEHEALTH_FMT" },
		{ "Spearing Strike", "FHOWTO_EARLY_GIANT_FMT", form = "battle" },
		-- 2 Dec 2026 (emergency buttons, Sonnet-A + Opus-B, B over A; Rob: "Ja begin met de nood knoppen"): DB2 71139
		-- Retaliation Battle Stance only, Shield Wall Defensive Stance only (and a shield), Berserker Rage Berserker
		-- Stance (fear, sap, incapacitate immune), Intimidating Shout every stance; no shared cooldown (Blizzard 30 Sep).
		{ "Retaliation", "FHOWTO_EARLY_RETAL_FMT", form = "battle" },
		{ "Shield Wall", "FHOWTO_EARLY_BIGHIT_FMT", form = "defensive" },
		{ "Berserker Rage", "FHOWTO_EARLY_BRAGE_FMT", form = "berserker" },
		{ "Intimidating Shout", "FHOWTO_EARLY_PANIC_FMT" },
		-- 3 Dec 2026 (stack d A+B agreed): Disarm (V in Defensive Stance) and Challenging Shout, both for the tank
		{ "Disarm", "FHOWTO_EARLY_DISARM_FMT", form = "defensive" },
		{ "Challenging Shout", "FHOWTO_EARLY_GROUPTAUNT_FMT", form = "defensive", group = true } } },
	-- The Warlock's Shoot is not on the block (its own Beginner mistakes say so), so its wand line never shows: no guess.
	-- 30 Nov 2026 (Warlock check A+B, Rob's standing yes via Sparring, ronde B's tested form): situation buttons were steps
	-- of the row. Fear (Affliction: a second enemy, WH 5782 "Damage caused may interrupt"), Shadowburn (Destro: an enemy
	-- that dies within 8 s, IV-Destro), Demonic Sacrifice (Demo with Demonic Pact; IV-Demo), Soul Fire (Demo with
	-- Decimation), Drain Soul (a Soul Shard, all three IV guides), Shadow Bolt only on Shadow Trance once Nightfall is
	-- known (IV-Aff; skipNeeds = stays a step until then). Health Funnel only with a demon. blockD = main spells without a
	-- key (block D) that ARE a step: Conflagrate (tooltip), Incinerate (replaces Shadow Bolt), Wrack, Searing Pain (with
	-- Demonic Brand). Hellfire left the AoE rows (it burns you, 645 mana; IV: "dungeon pulls").
	WARLOCK = { heal = { "Drain Life" }, wand = "Shoot",
		blockD = { { "Conflagrate", tip = "FHOWTO_EARLY_CONFLAG_TIP_FMT", tipNames = { 426316, 348, 348 } }, -- Shadow and Flame, Immolate
			{ "Incinerate" }, { "Wrack" },
			{ "Searing Pain", needs = 1293695 } },
		replaces = { ["Incinerate"] = { "Shadow Bolt" } },
		situ = { { "Life Tap", "FHOWTO_EARLY_LIFETAP_FMT" },
		{ "Health Funnel", "FHOWTO_EARLY_DEMONHEAL_FMT", needs = { 688, 697, 712, 713, 691 } },
		{ "Drain Soul", "FHOWTO_EARLY_SHARD_FMT" },
		{ "Fear", "FHOWTO_EARLY_FEAR2_FMT", band = 1 },
		{ "Shadow Bolt", "FHOWTO_EARLY_TRANCE_FMT", band = 1, names = { 17941 }, needs = 18094, skipNeeds = true },
		{ "Shadowburn", "FHOWTO_EARLY_SBURN_FMT", band = 3, after = { 426316 } },
		{ "Demonic Sacrifice", "FHOWTO_EARLY_DSAC_FMT", band = 2, needs = 425464, after = { 425464 } },
		{ "Soul Fire", "FHOWTO_EARLY_DECIM_FMT", band = 2, needs = 440870, after = { 686, 5676, 440870 } },
		-- 2 Dec 2026 (emergency buttons A+B): Shadow Ward 30 s cooldown, Howl of Terror 2 s cast, Death Coil also heals
		{ "Shadow Ward", "FHOWTO_EARLY_WARD_SHADOW_FMT" }, { "Howl of Terror", "FHOWTO_EARLY_PANIC_FMT" },
		{ "Death Coil", "FHOWTO_EARLY_COIL_FMT" },
		-- 3 Dec 2026 (stack d A+B agreed; Forever: one Curse + one Bane per warlock per target): Banish (Shift-Q), the
		-- two curses from block D (liveD)
		{ "Banish", "FHOWTO_EARLY_BANISH_FMT" },
		{ "Curse of Recklessness", "FHOWTO_EARLY_RECKCURSE_FMT", liveD = true },
		{ "Curse of Tongues", "FHOWTO_EARLY_TONGUES_FMT", liveD = true },
		-- twijfel 9 (Rob: "Uiteraard volg ik je advies"): Curse of the Elements (Shift-V, shares the key with Curse of
		-- Weakness) as "a tough enemy" line; under 20 Curse of Weakness stays where it was
		{ "Curse of the Elements", "FHOWTO_EARLY_ELEMENTS_FMT" },
		-- 4 Dec 2026 (order check, ronde A + B agree): Affliction's Immolate "only on a tough enemy" (:995) and
		-- Destruction's Bane of Agony "Tough enemy" (:1042) are lines, not steps
		{ "Immolate", "FHOWTO_EARLY_STRONG_FMT", band = 1 },
		{ "Bane of Agony", "FHOWTO_EARLY_STRONG_FMT", band = 3 } } },
}

-- 28 Nov 2026 (Rob via Sparring, Hunter 10: "Aspect of the hawk is niet wat je elke keer moet gebruiken eerst. Maar dat
-- is gewoon een buff die je aan moet hebben staan ... Kijk ook of dat bij anderen het geval is."): things you switch on
-- and leave on (aspects, stances, shouts, self-buffs) leave the Order now row and get one "Keep on:" line above it.
-- English names; only those a Simple order names AND a block key casts now ever show. Measured in the order texts that
-- day: Hunter Aspect of the Hawk + Trueshot Aura, Warrior Battle/Defensive Stance + Battle Shout, Shaman Lightning/Water
-- Shield. The rest is here so a later text cannot put a buff back in the row. NOT on this list, because they are a
-- step of the fight: the Paladin's Seal (before Judgement), Stealth/Prowl (the opener), Slice and Dice, Searing Totem,
-- Power Word: Shield. Always shown (no aura reading: a line that hides on a misread buff is worse than one too many).
--[[
	2 Dec 2026 — RACE spells in "What to press" (Rob via Sparring 02-12, verbatim: "Waarom maak ik niet nou die andere
	ras-spellen ook gelijk regelen?"; the cause: a Troll Warrior had Berserking on Shift-E and MH said nowhere WHEN).
	Facts: only what two independent rounds agreed on (C:\Users\RobHu\Tools\verhuizing\rasspells-A-02-12.md and -B.md;
	DB2 wowf 71139 + Wowhead Forever tooltips): Berserking, Blood Fury, Elune's Light and Eureka! are off the global
	cooldown (press them with your strongest spells); Will to Survive breaks a stun, Will of the Forsaken fear/charm/
	sleep, Escape Artist roots/slows, Shatter Curse a curse, Stoneform poison/disease/bleeding (and a big hit as a tank);
	War Stomp several enemies; Shadowmeld drops your threat (only useful with a pet or a group); Cannibalize and Rapid
	Regeneration right after a fight. NOT lines (no fight button): Find Treasure, Cultivation, Walk on Air, Skysight, Read
	Leyline, Perception. Race ids = ChrRaces (95/96 Skyborne: none of theirs is a fight button).
	A spell that is not on a block key still gets its line, with its real key from your bars or "block D" (LiveD).
]]
local RACE_SITU = {
	[1] = { { "Will to Survive", "FHOWTO_RACE_STUN_FMT" } },
	[2] = { { "Blood Fury", "FHOWTO_EARLY_STRONG_FMT" }, { "Shatter Curse", "FHOWTO_RACE_CURSE_FMT" } },
	[3] = { { "Stoneform", "FHOWTO_RACE_STONE_FMT" } },
	-- notank (mini-round A+B 2 Dec, both): Shadowmeld throws away a tank's threat, so not for the bear/defensive role.
	[4] = { { "Elune's Light", "FHOWTO_EARLY_STRONG_FMT" }, { "Shadowmeld", "FHOWTO_RACE_MELD_FMT", notank = true } },
	[5] = { { "Will of the Forsaken", "FHOWTO_RACE_FEAR_FMT" }, { "Cannibalize", "FHOWTO_RACE_CANNI_FMT" } },
	[6] = { { "War Stomp", "FHOWTO_EARLY_AOE_FMT" } },
	[7] = { { "Eureka!", "FHOWTO_EARLY_STRONG_FMT" }, { "Escape Artist", "FHOWTO_RACE_ROOT_FMT" } },
	[8] = { { "Berserking", "FHOWTO_EARLY_STRONG_FMT" }, { "Rapid Regeneration", "FHOWTO_EARLY_AFTERKILL_FMT" } },
}
ns.FOREVER_RACE_SITU = RACE_SITU -- the offline check

local KEEP_ON = {}
for _, n in ipairs({ "Aspect of the Hawk", "Aspect of the Monkey", "Trueshot Aura", "Battle Stance", "Defensive Stance",
	"Berserker Stance", "Battle Shout", "Lightning Shield", "Water Shield", "Rockbiter Weapon", "Flametongue Weapon",
	"Frostbrand Weapon", "Windfury Weapon", "Mark of the Wild", "Thorns", "Arcane Intellect", "Frost Armor", "Ice Armor",
	"Mage Armor", "Power Word: Fortitude", "Inner Fire", "Demon Skin", "Demon Armor", "Devotion Aura",
	"Retribution Aura", "Blessing of Might", "Blessing of Wisdom",
	-- 30 Nov 2026 (Paladin check F1/F2: 1-hour buffs and an aura, not steps of a fight)
	"Blessing of Kings", "Oath of Light", "Concentration Aura",
	-- 30 Nov 2026 (Hunter K5: Survival has a key for it now; Priest F4: Shadowform was the last step of the row)
	"Aspect of the Beast", "Shadowform", "Soul Link", "Ice Barrier",
	-- 2 Dec 2026 (stack b A+B, Rob: "Begin maar met b"): forms/buffs you keep on, never a step of the row
	"Moonkin Form", "Divine Spirit" }) do
	KEEP_ON[n] = true
end
-- 30 Nov 2026 (Paladin check F1/F2, Rob's choice 1 via Sparring: "jouw advies"): groups of which only ONE stays in Keep
-- on, the first named and known in this order. { name, line key } = that one gets a line when another won. Retribution
-- Aura first (Icy Veins Prot and Holy, Warcraft Tavern for all three while levelling); Kings over Might (Icy Veins Ret:
-- "Blessing of Might being your go-to until Blessing of Kings is unlocked at Level 20"). Wisdom (Holy: on yourself)
-- is no member: Holy puts Wisdom on itself and Kings on the others.
local KEEP_ONE = {
	PALADIN = {
		{ "Retribution Aura", { "Devotion Aura", "FHOWTO_EARLY_DEVOTION_FMT" }, { "Concentration Aura", "FHOWTO_EARLY_CONC_FMT" } },
		{ "Blessing of Kings", "Blessing of Might" },
	},
	-- Hunter K5 (F4): one aspect at a time (Wowhead 13161). Only the Survival text names the Beast; up close it is the
	-- Beast, the Hawk gets a line for shooting.
	HUNTER = {
		{ "Aspect of the Beast", { "Aspect of the Hawk", "FHOWTO_EARLY_HAWK_FMT" } },
	},
}

-- 28 Nov 2026 (Fable check B3): a word in a Simple order that is no spell name but stands for the spell a block key casts
-- now: the Paladin's "Seal (3)" = the "Seal of ..." on the block (English name pattern).
-- 30 Nov 2026 (Priest F1): "Your big heal (C)" = whichever "... Heal" key C casts (Lesser Heal, Heal, Greater Heal).
-- 30 Nov 2026 (Shaman F8): Water Shield takes over Shift-Z from Lightning Shield (a talent; DB2 408510 "Only one
-- Elemental Shield can be active"), so a text that names one stands for whichever the key casts now.
local ORDER_ALIAS = { PALADIN = { Seal = "^Seal of " }, PRIEST = { ["big heal"] = "Heal$" },
	SHAMAN = { ["Lightning Shield"] = "^Water Shield$", ["Water Shield"] = "^Lightning Shield$" } }
-- 30 Nov 2026 (Priest F3, ronde B's tested form): buffs to keep on that no Simple order names, per class; per group the
-- first one a key casts (or the other state's spell), else known → "(block D)". Icy Veins (all three Priest guides):
-- Fortitude and Inner Fire before every fight.
-- Shaman F7/N9 (30 Nov 2026): the weapon buff the texts call "weapon buff" (no name, so it never showed). word = only
-- when the role's order text says that word; notBand = not for those directions (Rockbiter only adds melee power and
-- threat, DB2 8017: nothing for Elemental or Restoration; Icy Veins Ele/Resto name no weapon buff). Windfury from 30,
-- before that Rockbiter (Mobalytics; Icy Veins Enh: "Rockbiter Weapon when solo, Flametongue Weapon in groups").
-- 2 Dec 2026 (stack b A+B): Divine Spirit (a trainer spell at 30 in Forever, 1 hour; five dated guides "keep it on");
-- Moonkin Form, a form you keep on like Shadowform (Icy Veins Balance "our core form"), not for Feral or Resto. No
-- `form` on the Balance role: that would break its caster lines.
local KEEP_ALWAYS = { PRIEST = { { "Power Word: Fortitude", "Prayer of Fortitude" }, { "Inner Fire" }, { "Divine Spirit" } },
	DRUID = { { "Moonkin Form", notBand = { [2] = true, [3] = true } } },
	SHAMAN = { { "Windfury Weapon", "Rockbiter Weapon", word = "weapon buff", notBand = { [1] = true, [3] = true } } },
	WARLOCK = { { "Demon Armor", "Demon Skin" } },
	-- Mage F1/F8 (30 Nov 2026): one armor (DB2 168/7302/6117 "Only one type of Armor"), Arcane Intellect (Brilliance only
	-- in a group, Shift-X pair) and, for Frost 40+, Ice Barrier (Icy Veins Frost: "Keep this bonus active while you grind")
	MAGE = { { "Ice Armor", "Frost Armor" }, { "Arcane Intellect", "Arcane Brilliance" }, { "Ice Barrier" } } }

--- The spell names (English, as in ns.FOREVER_SPELL_IDS) an English text names, in the order it names them (the same
--- whole-name rules as the grey "Not learned yet" line).
local function SpellsIn(token, english)
	if type(english) ~= "string" then
		return {}
	end
	if not notYetCache[english] then
		NotYetLine(token, english)
	end
	return notYetCache[english] or {}
end

local ID2EN
local function EnglishOf(id)
	if not ID2EN then
		ID2EN = {}
		for en, ids in pairs(ns.FOREVER_SPELL_IDS or {}) do
			for _, i in ipairs(ids) do
				ID2EN[i] = ID2EN[i] or en
			end
		end
	end
	return ID2EN[id]
end

--- The block keys in the order a player reads them: no modifier, Shift, Ctrl, Alt; then 1-0, Q E R F T G Z X C V, F1-F4.
local KEY_ORDER = {}
for i, k in ipairs({ "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "Q", "E", "R", "F", "T", "G", "Z", "X", "C", "V",
	"F1", "F2", "F3", "F4" }) do
	KEY_ORDER[k] = i
end
local MOD_ORDER = { [""] = 0, SHIFT = 1, CTRL = 2, ALT = 3 }
local function KeySortValue(code)
	local m, k = code:match("^(%u+)%-(.+)$")
	if not m then
		m, k = "", code
	end
	return (MOD_ORDER[m] or 4) * 100 + (KEY_ORDER[k] or 99)
end

--- What MH's key block does right now for this character: { list = { { code, label, name, en } ... } in key order,
--- byEn = { [english] = entry } }, or nil when the block has no table for this class.
local function LiveNow(token)
	local cls = ns.ForeverBlockClassTable and select(2, pcall(ns.ForeverBlockClassTable))
	if type(cls) ~= "table" or not cls.keys or not ns.ForeverMacroBody then
		return nil
	end
	local out = { list = {}, byEn = {} }
	local others = {} -- code -> the other spells that key casts (another stance/form), for the second pass below
	for code, def in pairs(cls.keys) do
		if not def.cmd then -- the pet's Attack/Follow/Stay keys are commands, not spells
			local ok, body, ids, show = pcall(ns.ForeverMacroBody, code)
			if ok and body and type(ids) == "table" then
				others[code] = ids
				-- 29 Nov 2026 (Rob, option A: "Ja, ik volg je advies."): the Druid's heal key (def.formHeal, C) leaves a form
				-- and casts Rejuvenation on you. out.formHeal = that key, its heal, and the forms it leaves (read from the
				-- macro itself, so the text says what the key really does). 30 Nov 2026: no /cancelform line any more (it broke
				-- the key, ForeverBlock.lua BodyRaw); the forms are the "[<form>,@player]" clauses of the /cast line.
				if def.formHeal and not out.formHeal then
					for _, id in ipairs(ids) do
						if EnglishOf(id) == def.formHeal then
							local leaves, any = {}, false
							for _, st in ipairs(cls.states or {}) do
								local inner = st.guards and st.cond:match("^%[(.-)%]$")
								-- release check A3 (30 Nov 2026): the forms may share ONE clause, "[bonusbar:1/2/3,@player]"
								local hit = inner and body:find(inner .. ",@player]", 1, true) -- also "[nocombat,…" (30 Nov)
								local mine = inner and inner:match("^bonusbar:([%d/]+)$")
								if inner and not hit and mine then
									for list in body:gmatch("bonusbar:([%d/]+),@player%]") do
										local set, all = {}, true
										for n in list:gmatch("%d+") do
											set[n] = true
										end
										for n in mine:gmatch("%d+") do
											all = all and set[n] or false
										end
										hit = hit or all
									end
								end
								if hit then
									leaves[st.name] = true
									any = true
								end
							end
							if not any then
								break
							end
							local name = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)) or def.formHeal
							-- back = in a fight the same key takes you back into the form (the castsequence, 30 Nov 2026)
							out.formHeal = { code = code, label = KeyText(code), name = name, en = def.formHeal, show = id,
								leaves = leaves, back = body:find("/castsequence", 1, true) ~= nil }
							break
						end
					end
				end
			end
			if ok and body and show then
				local en = EnglishOf(show)
				local name = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(show)) or en
				if name then
					-- show = the spell on the button's picture (an id; the order panel's icons use it, 29 Nov 2026)
					local e = { code = code, label = KeyText(code), name = name, en = en, show = show }
					out.list[#out.list + 1] = e
					if en and not out.byEn[en] then
						out.byEn[en] = e
					end
				end
			end
		end
	end
	table.sort(out.list, function(a, b)
		return KeySortValue(a.code) < KeySortValue(b.code)
	end)
	-- 29 Nov 2026 (open test point "Prot Warrior Taunt comes nowhere"; Rob via Sparring, his pre-approved yes of 28 Nov):
	-- a key casts a different spell per stance or form (the Warrior's F: Mocking Blow in Battle, Taunt in Defensive), but
	-- only its PICTURE spell was known here, so from level 16 (Mocking Blow) Taunt vanished from every line. Second pass:
	-- the other spells of each key go into out.alt (NOT byEn: measured the same day, byEn made the Rogue's Ambush/Garrote
	-- push Backstab/Sinister Strike out of the row, one step per key). EarlyBlock uses alt only for a situation line whose
	-- spell your role's own text names (Prot names Taunt; Balance does not name Growl). Sorted codes: same key every time.
	out.alt = {}
	local codes = {}
	for code in pairs(others) do
		codes[#codes + 1] = code
	end
	table.sort(codes, function(a, b)
		return KeySortValue(a) < KeySortValue(b)
	end)
	-- 29 Nov 2026 (Rob's Druid 18, Bear tank: "moest ik nou eerst in beervorm?"): out.state[<state>][en] = what a key
	-- casts IN that stance/form (cls.states: bear, cat, battle, defensive, berserker …). A role that plays in one form
	-- (ROLES[].form) looks there first, so the Bear order reads Maul (1), not the caster picture Wrath (1).
	out.state = {}
	local function wants(w, en)
		if type(w) == "string" then
			return w == en
		elseif type(w) == "table" then
			for _, n in ipairs(w) do
				if n == en then
					return true
				end
			end
		end
		return false
	end
	for _, code in ipairs(codes) do
		local def = cls.keys[code] or {}
		for _, id in ipairs(others[code]) do
			local en = EnglishOf(id)
			if en then
				local name = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)) or en
				local e = { code = code, label = KeyText(code), name = name, en = en, show = id }
				if not out.byEn[en] and not out.alt[en] then
					out.alt[en] = e
				end
				for _, st in ipairs(cls.states or {}) do
					if wants(def[st.name], en) or wants(def.all, en) then
						out.state[st.name] = out.state[st.name] or {}
						out.state[st.name][en] = out.state[st.name][en] or e
					end
				end
			end
		end
	end
	return out
end

--- English spell name -> { code } of the block key that holds it (its first, real place before a fallback place).
local function KeyOfMap()
	local cls = ns.ForeverBlockClassTable and select(2, pcall(ns.ForeverBlockClassTable))
	local keyOf = {}
	if type(cls) == "table" and cls.keys and ns.ForeverBlockKeyNames then
		for code, def in pairs(cls.keys) do
			if not def.cmd then
				for i, n in ipairs((ns.ForeverBlockKeyNames({ [code] = def }))) do
					-- the first name of a key's list is its real place; a fallback place only when nothing better
					if not keyOf[n] or (i == 1 and not keyOf[n].first) then
						keyOf[n] = { code = code, first = i == 1 }
					end
				end
			end
		end
	end
	return keyOf
end

-- 30 Nov 2026 (Shaman check F2/N6, Rob's standing yes via Sparring; ronde B's tested table): a totem needs its element's
-- Totem item in your bags. GEMETEN DB2 Forever 71139 SpellTotems/TotemCategory + ItemSparse 5175-5178 (Earth, Fire,
-- Water, Air). Fire Nova bursts from your Fire totem (AFGELEID from its tooltip). A key whose totem cannot be placed is
-- no step and no line; "Learn now" / "Next" say which item it needs.
local TOTEM_ITEM = { ["Earthbind Totem"] = 5175, ["Stoneskin Totem"] = 5175, ["Stoneclaw Totem"] = 5175,
	["Strength of Earth Totem"] = 5175, ["Tremor Totem"] = 5175, ["Searing Totem"] = 5176, ["Magma Totem"] = 5176,
	["Fire Nova"] = 5176, ["Healing Stream Totem"] = 5177, ["Mana Tide Totem"] = 5177, ["Mana Spring Totem"] = 5177,
	["Grounding Totem"] = 5178, ["Windfury Totem"] = 5178,
	-- 2 Dec 2026 (coverage round, A+B both measured SpellTotems + SummonProperties; item ↔ element in ItemSparse). The
	-- names mislead: Frost Resistance is a FIRE totem, Fire Resistance a WATER totem, Nature Resistance an AIR totem.
	["Frost Resistance Totem"] = 5176, ["Flametongue Totem"] = 5176,
	["Fire Resistance Totem"] = 5177, ["Poison Cleansing Totem"] = 5177, ["Disease Cleansing Totem"] = 5177,
	["Nature Resistance Totem"] = 5178, ["Sentry Totem"] = 5178, ["Windwall Totem"] = 5178, ["Grace of Air Totem"] = 5178 }
if C_Item and C_Item.RequestLoadItemDataByID then
	for _, it in ipairs({ 5175, 5176, 5177, 5178, 17031, 17032 }) do -- + the Mage's runes (N7)
		pcall(C_Item.RequestLoadItemDataByID, it)
	end
end
local function HasTotemItem(it)
	local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
	if not fn then
		return true -- cannot tell: say nothing rather than claim it is missing
	end
	local ok, n = pcall(fn, it)
	return not ok or (tonumber(n) or 0) > 0
end
local function TotemItemName(it)
	local ok, n = pcall(function()
		return (C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(it)) or (GetItemInfo and GetItemInfo(it))
	end)
	return ok and type(n) == "string" and n ~= "" and n or nil
end
--- " (needs the Earth Totem)" for a Shaman totem spell whose item is not in your bags, else "".
local function TotemNeeds(token, en)
	local it = token == "SHAMAN" and TOTEM_ITEM[en]
	if not it or HasTotemItem(it) then
		return ""
	end
	local n = TotemItemName(it)
	return n and ns:L("FHOWTO_EARLY_NEEDS_ITEM_FMT"):format(n) or ""
end

-- 30 Nov 2026 (Rob via Sparring: "Ja, voor die kat-volgorde"): `req` means two things in the trainer data. A higher
-- rank needs its previous rank (same name): not new, skip as before. A NEW spell can need ANOTHER spell (Shred, Rake,
-- Ferocious Bite need Cat Form 768): new, shown once you know that spell (before, they never showed in Learn now / Next).
local function NewSpell(e, now)
	if KnownAny({ e.id }) or (now and now.byEn[e.n]) then
		return false
	end
	if e.req and #e.req > 0 then
		local ranks = {}
		for _, id in ipairs(ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[e.n] or {}) do
			ranks[id] = true
		end
		for _, r in ipairs(e.req) do
			if ranks[r] then
				return false -- a higher rank
			end
		end
		return KnownAny(e.req) -- another spell first (Cat Form): only once you know it
	end
	return true
end

-- Last "Learn now" sum and whether the purse was short, so PLAYER_MONEY only refreshes the page when it matters.
local learnNeed, learnShort = nil, false

-- 30 Nov 2026 (Rob via Sparring: "als je Cat Form geleerd hebt ... dat je op een gegeven moment ook Shred nog apart moest
-- gaan leren. Dan melden wij dat ook in onze addon"; vaste ja): when you learn a spell that NEW trainer spells need
-- (Cat Form → Shred; the same for any class, from the trainer data's `req`), one chat line names them at once. "Learn
-- now" on the panel already lists them; this is for a player who does not have the panel open.
local reqSeen -- [spell id] = true: the `req` spells you knew at the last look (nil until the first look after login)
local function NewTrainerSpellsByReq(lvl)
	if not ns.ForeverTrainerCompute then
		return {}
	end
	local ok, out = pcall(ns.ForeverTrainerCompute, lvl)
	local by = {}
	for _, e in ipairs(ok and type(out) == "table" and out.now or {}) do
		if e.req and #e.req > 0 and NewSpell(e) then
			for _, r in ipairs(e.req) do
				if KnownAny({ r }) then
					by[r] = by[r] or {}
					local list = by[r]
					list[#list + 1] = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(e.id)) or e.n
				end
			end
		end
	end
	return by
end
-- Release check 2 N1: every `req` spell of the class's trainer data (all levels), so a level-up that opens a spell
-- behind a req you knew long ago (Whirlwind behind Berserker Stance) says nothing: only a req you just LEARNED counts.
local allReq
local function AllReq()
	if allReq then
		return allReq
	end
	local ok, out = pcall(ns.ForeverTrainerCompute or function() end, 60)
	if not (ok and type(out) == "table") then
		return {}
	end
	allReq = {}
	for _, e in ipairs(out.now or {}) do
		for _, r in ipairs(e.req or {}) do
			allReq[r] = true
		end
	end
	return allReq
end
local function CheckReqLearned()
	local lvl = UnitLevel and UnitLevel("player")
	if type(lvl) ~= "number" or lvl < 1 then
		return
	end
	local by = NewTrainerSpellsByReq(lvl)
	local first = reqSeen == nil
	reqSeen = reqSeen or {}
	local learned = {}
	for r in pairs(AllReq()) do
		local known = KnownAny({ r }) and true or false
		if known and reqSeen[r] == false then
			learned[#learned + 1] = r
		end
		reqSeen[r] = known
	end
	table.sort(learned)
	for _, r in ipairs(learned) do
		local names = by[r]
		if names and not first then
			local rn = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(r)) or EnglishOf(r) or "?"
			table.sort(names)
			print("|cff4fc3f7Midnight Helper|r: " .. ns:L("FHOWTO_REQ_LEARNED_FMT"):format(rn, table.concat(names, ", ")))
		end
	end
end
if ns.IS_FOREVER and CreateFrame then
	local reqEv = CreateFrame("Frame")
	reqEv:RegisterEvent("PLAYER_ENTERING_WORLD")
	reqEv:RegisterEvent("SPELLS_CHANGED")
	reqEv:RegisterEvent("PLAYER_LEVEL_UP")
	reqEv:SetScript("OnEvent", function()
		C_Timer.After(1, function()
			pcall(CheckReqLearned)
		end)
	end)
end

--- 28 Nov 2026 (Rob's new Troll Warrior, level 1, 0 copper, via Sparring 28-11: "Ja, dat is een goed idee. Maar dan moet
--- je wel vertellen dat ze eerst ... even 10 koper moeten verzamelen door wat te killen."). Battle Shout (level 1, 10c)
--- was nowhere: "Next" only looks above your level. So: "Learn now at your trainer: <spell> (key Y)." for every NEW
--- trainer spell (no higher ranks; the trainer window and Do this now list those) of your level or lower that you do
--- not know yet, and, when GetMoney() is below their summed price (the trainer data's own `c`, in copper), how much
--- you still need and how to get it. Enough money: no money sentence. Returns the lines, or nil.
--- The client's name of the city whose Portal Trainer teaches this teleport or portal, or nil.
local PORTAL_AREA = { Orgrimmar = 1637, Stormwind = 1519, Ironforge = 1537, Darnassus = 1657, Undercity = 1497,
	["Thunder Bluff"] = 1638 }
local function PortalCity(en)
	local city = en:match("^Teleport: (.+)$") or en:match("^Portal: (.+)$")
	local id = city and PORTAL_AREA[city]
	if not id then
		return nil
	end
	local nm = C_Map and C_Map.GetAreaInfo and C_Map.GetAreaInfo(id)
	return (type(nm) == "string" and nm ~= "") and nm or city
end

local function LearnNow(lvl, now)
	learnNeed, learnShort = nil, false
	if not ns.ForeverTrainerCompute then
		return nil
	end
	local ok, out = pcall(ns.ForeverTrainerCompute, lvl)
	if not ok or type(out) ~= "table" then
		return nil
	end
	local keyOf = KeyOfMap()
	local items, cost = {}, 0
	local token = UnitClass and select(2, UnitClass("player"))
	-- out.portal (1 Dec 2026 late): the Mage's teleports and portals, no longer in out.now; named here with their trainer.
	local list = {}
	for _, e in ipairs(out.now or {}) do
		list[#list + 1] = e
	end
	for _, e in ipairs(out.portal or {}) do
		list[#list + 1] = e
	end
	for _, e in ipairs(list) do
		if NewSpell(e, now) then
			local name = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(e.id)) or e.n
			local k = keyOf[e.n]
			-- Mage N7 (30 Nov 2026): a teleport or portal needs its rune (DB2 SpellReagents: 17031 Rune of Teleportation,
			-- 17032 Rune of Portals) and is a travel spell, not for the fight: named with its rune, left out of the money
			local rune = (e.n:find("^Teleport: ") and 17031) or (e.n:find("^Portal: ") and 17032) or nil
			local runeName = rune and TotemItemName(rune)
			-- 1 Dec 2026 (Sparring F3): Wowhead Forever lists only the city's Portal Trainer for Teleport: Orgrimmar 3567
			-- (Thuul) and Teleport: Stormwind 3561 (Larimaine Purdue), GEMETEN; that class trainers do NOT teach it is
			-- AFGELEID (their pages showed no list). City name from the client (C_Map.GetAreaInfo, AreaTable ids GEMETEN).
			local where = rune and PortalCity(e.n)
			items[#items + 1] = (k and ns:L("FHOWTO_EARLY_NEXT_KEY_FMT"):format(name, KeyText(k.code)) or name)
				.. TotemNeeds(token, e.n) -- Shaman N6
				.. (runeName and ns:L("FHOWTO_EARLY_NEEDS_ITEM_FMT"):format(runeName) or "")
				.. (where and ns:L("FHOWTO_EARLY_PORTAL_FMT"):format(where) or "")
			if not rune then
				cost = cost + (tonumber(e.c) or 0)
			end
		end
	end
	if #items == 0 then
		return nil
	end
	local line = "**" .. ns:L("FHOWTO_EARLY_LEARN_HEAD") .. "** " .. table.concat(items, ", ") .. "."
	local have = GetMoney and GetMoney()
	learnNeed = cost
	if type(have) == "number" and cost > have then
		learnShort = true
		local S = ns.ForeverStyle
		local short = (S and S.Money) and S.Money(cost - have) or (tostring(cost - have) .. "c")
		line = line .. "\n" .. ns:L("FHOWTO_EARLY_MONEY_FMT"):format(short)
	end
	return line
end

-- 30 Nov 2026: the spell(s) of each role form (ROLES[].form), for RoleFormKnown and QuestNow.
local ROLE_FORM_SPELLS = { bear = { "Dire Bear Form", "Bear Form" }, cat = { "Cat Form" },
	defensive = { "Defensive Stance" }, battle = { "Battle Stance" }, berserker = { "Berserker Stance" } }

--- 30 Nov 2026 (Rob, Druid 20 without the Cat class quest: the panel said nothing about Cat Form): a class quest you can
--- do now whose spell is the form of a role of your direction you have reached by level (Cat Form, Bear Form, Defensive
--- Stance …) and that you do not know yet. One line, plus the quest list entry (its `go` sets the arrow). nil when none.
--- want = { [English spell name] = true }, built by EarlyBlock from ROLE_FORM_SPELLS and the roles you reached.
local function QuestNow(lvl, want)
	if not ns.ForeverClassQuestList then
		return nil
	end
	local okQ, list = pcall(ns.ForeverClassQuestList)
	for _, e in ipairs(okQ and type(list) == "table" and list or {}) do
		local en = e.spell and EnglishOf(e.spell)
		local known = en and ns.ForeverKnownSpell and select(2, pcall(ns.ForeverKnownSpell, en))
		-- 30 Nov 2026 (Shaman check N8): a chain without a spell (the Air Totem) through want[{ item id }] by its key:
		-- want["chain:air"] = 5178, named after that item
		local item = e.key and want["chain:" .. e.key]
		if ((en and want[en] and not known) or item) and e.level and e.level <= lvl and e.state ~= "done"
			and not e.parked and not e.off then -- 1 Jan 2027: put away with Not now / Skip all
			local name = (e.spell and C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(e.spell)) or en
				or (type(item) == "number" and TotemItemName(item)) or e.chain
			local line = ns:L("FHOWTO_EARLY_CQ_FMT"):format(name)
			if e.npc and e.zone then
				line = line .. " " .. ns:L("FHOWTO_EARLY_CQ_AT_FMT"):format(e.npc, e.zone)
			end
			return line, e
		end
	end
	return nil
end

--- "Next: at level X you get <spell> (key Y)." — the next NEW trainer spells (no higher ranks of a spell you have),
--- from the trainer data and its own rules (race, faction, talent: ns.ForeverTrainerCompute). nil when none is known.
local function LiveNext(token, lvl, now)
	if not ns.ForeverTrainerCompute then
		return nil
	end
	local keyOf = KeyOfMap()
	-- 30 Nov 2026 (Rob's screenshot, Druid 19: "Next: at level 20 … Omen of Clarity, Rebirth, Starfire", no Cat Form):
	-- a spell from a class quest (Cat Form 768 at 20, GEMETEN "Requires level 20", ForeverClassQuests.lua) is no trainer
	-- spell, so it never showed here. Now the next level is the lower of the trainer's and the class quests'.
	local quest = {}
	if ns.ForeverClassQuestList then
		local okQ, list = pcall(ns.ForeverClassQuestList)
		for _, e in ipairs(okQ and type(list) == "table" and list or {}) do
			-- Mage F9 (30 Nov 2026): a chain marked `low` (a small side quest, the Mage's Study) does not take one of the
			-- three places before a real spell (Fire Blast at 6)
			if e.spell and e.level and e.level > lvl and e.state ~= "done" and not e.low and not e.off then
				quest[#quest + 1] = e
			end
		end
	end
	local at = lvl
	for _ = 1, 6 do
		local ok, out = pcall(ns.ForeverTrainerCompute, at)
		if not ok or type(out) ~= "table" then
			return nil
		end
		local qNext
		for _, e in ipairs(quest) do
			if e.level > at and (not qNext or e.level < qNext) then
				qNext = e.level
			end
		end
		local target = out.nextLevel
		if qNext and (not target or qNext < target) then
			target = qNext
		end
		if not target then
			return nil
		end
		local items = {}
		for _, e in ipairs(quest) do
			if e.level == target and #items < 3 then
				local name = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(e.spell)) or e.chain
				local k = keyOf[EnglishOf(e.spell) or ""]
				items[#items + 1] = k and ns:L("FHOWTO_EARLY_NEXT_KEY_FMT"):format(name, KeyText(k.code)) or name
			end
		end
		if target == out.nextLevel then
			-- 30 Nov 2026 (Druid check, round B N1): since a spell that needs a FORM shows once you know that form, a
			-- Balance/Resto Druid saw bear and cat spells here and lost Innervate from the 3 places. Spells of a form your
			-- role does not play in go last (Bear Form 5487, Dire Bear Form 9634, Cat Form 768).
			local FORM_OF = { [5487] = "bear", [9634] = "bear", [768] = "cat" }
			local mine = ns.ForeverRoleForm and ns.ForeverRoleForm()
			local main, other = {}, {}
			for _, e in ipairs(out.next or {}) do
				if NewSpell(e, now) then
					local f
					for _, r in ipairs(e.req or {}) do
						f = f or FORM_OF[r]
					end
					table.insert((f and f ~= mine) and other or main, e)
				end
			end
			for _, list in ipairs({ main, other }) do
				for _, e in ipairs(list) do
					if #items < 3 then
						local name = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(e.id)) or e.n
						local k = keyOf[e.n]
						items[#items + 1] = (k and ns:L("FHOWTO_EARLY_NEXT_KEY_FMT"):format(name, KeyText(k.code)) or name)
							.. TotemNeeds(token, e.n) -- Shaman N6
					end
				end
			end
		end
		if #items > 0 then
			return "**" .. ns:L("FHOWTO_EARLY_NEXT_HEAD") .. "** "
				.. ns:L("FHOWTO_EARLY_NEXT_FMT"):format(target, table.concat(items, ", "))
		end
		at = target
	end
	return nil
end

local function RoleFrom(token, i)
	local o = ROLE_FROM_OVERRIDE[token]
	if o and o[i] then
		return o[i]
	end
	local en = ROLES[token] and ROLES[token][i]
	return (en and tonumber((en.body or ""):match("[Ff]rom level (%d+)"))) or 1
end
ns.ForeverHowToRoleFrom = RoleFrom -- the offline check reads it
ns.FOREVER_HOWTO_ROLES = ROLES -- read only, for tools/class_check (C7, 30 Nov 2026)

--- Title and raw body of the "Until level X" block, or nil (at or above the start level, or nothing to show).
local function EarlyBlock(token, opt)
	local lvl = UnitLevel and UnitLevel("player")
	if type(lvl) ~= "number" or lvl < 1 then
		return nil
	end
	local tr = Translated()
	local list = (tr and tr.ROLES and tr.ROLES[token]) or ROLES[token]
	local cls, en = (tr and tr[token]) or CLASSES[token], CLASSES[token]
	if not (list and #list > 0 and cls and en) then
		return nil
	end
	local band = ns.GetForeverDirection and ns.GetForeverDirection()
	local from, name
	for i, r in ipairs(list) do
		if not band or r.band == band then
			local f = RoleFrom(token, i)
			if not from or f < from then
				from, name = f, r.title
			end
		end
	end
	-- 28 Nov 2026 (Rob's Undead Priest, Holy, level 6, via Sparring 28-11: "Oh, ik dacht dat we inmiddels bij iedereen tot
	-- en met 10 hadden, maar blijkbaar nog niet." → "ja"): EVERY character under 10 gets the block, every class and
	-- direction, also without one; a role that starts later than 10 (Cat 20, Fury 20) keeps it until that level. The
	-- "your role starts at level X" line only where that is true (the role is not playable yet).
	from = from or 1
	local untilLv = math.max(from, 10)
	-- 28 Nov 2026: opt = the order panel (OrderPanel below): `compact` leaves out the intro and the "Now" line;
	-- `secs` = other Simple order texts ({ title, English text }), for a character above the block's level.
	if lvl >= untilLv and not (opt and opt.secs) then
		return nil
	end
	local parts = {}
	if opt and opt.compact then
		-- no intro: the panel's title says the level
	elseif from > lvl then
		parts[1] = band and name and ns:L("FHOWTO_EARLY_ROLE_FMT"):format(name, from)
			or ns:L("FHOWTO_EARLY_CLASS_FMT"):format(from)
	else
		parts[1] = ns:L("FHOWTO_EARLY_BASICS")
	end
	-- 28 Nov 2026, the LIVING block (Rob via Sparring 28-11: "level 1, je kan dit drukken, level 2, je kan dat drukken";
	-- on the advice to make it live instead of a list per level: "Ja, dat is een goed idee van jou."). Three parts, all
	-- read from what this character has right now, so it grows with every level and never shows empty lines:
	--   Now (level N): the keys of MH's block that do something now, with the spell they cast (the block's own macro body).
	--   Order now: the spells of the class's Simple order that you already know, in that order, each with its key.
	--   Next: the next NEW trainer spell (not a higher rank), with the key the block puts it on.
	local now = LiveNow(token)
	-- 29 Nov 2026 (Rob: What to press is "te druk, eentonig" → option B, "Volg even je advies"): opt.data, when given, gets
	-- the same content as parts, but as keys ({ code, label, name, en, show }), so the order panel can draw icons. The text
	-- (How you play, and the panel's fallback) is built exactly as before.
	local data = opt and opt.data
	if now and #now.list > 0 then
		if data then
			data.keep, data.seq, data.situ = {}, {}, {}
			data.orderNotes = nil
			data.seq2, data.seq2min, data.tips = nil, nil, nil
			data.cq, data.cqGo = nil, nil
			data.form = opt and opt.form -- 30 Nov 2026: the Keep on note in the panel's tooltips (KeepNoteText)
		end
		-- 29 Nov 2026: a role that plays in one stance/form (opt.form) reads that form's spell of a key first (the Bear's
		-- Maul on 1, not the caster picture Wrath); everything else exactly as before.
		local form = opt and opt.form
		local formBy = form and now.state and now.state[form]
		local function K(en)
			local kk = (formBy and formBy[en]) or now.byEn[en]
			-- Shaman F2 (30 Nov 2026): a totem without its Totem item in your bags is no step and no line
			if kk and token == "SHAMAN" and TOTEM_ITEM[en] and not HasTotemItem(TOTEM_ITEM[en]) then
				return nil
			end
			return kk
		end
		if not (opt and opt.compact) then
			local items = {}
			for _, k in ipairs(now.list) do
				items[#items + 1] = "**" .. k.label .. "** = " .. k.name
			end
			parts[#parts + 1] = "**" .. ns:L("FHOWTO_EARLY_NOW_FMT"):format(lvl) .. "** " .. table.concat(items, " · ")
		end
		-- 28 Nov 2026 (Rob's screenshot of the block, via Sparring 28-11; "Ja, dat mag."): a spell that is no real STEP
		-- leaves the row and gets its own short line: Auto Shot (Serpent Sting and Arcane Shot start it, Rob measured)
		-- and the up-close emergency (Raptor Strike, with a melee weapon; the Mage's Frost Nova).
		local extra = ORDER_EXTRA[token] or {}
		local skip = {}
		-- 30 Nov 2026 (Druid check, Rob: "ik volg uiteraard je advies"): F3 a healer role keeps its heals in the row and
		-- gets no "Low on health?" line (healer); F4/F5 a situation line can be for one direction only (s.band, no form)
		-- or for a caster only (s.caster: not in Bear/Cat Form, where that key does nothing), or for a healer (s.healer).
		local healer = opt and opt.healer
		local roleBand = opt and opt.band
		-- 1 Dec 2026 (Rob, Priest healer 10 alone: "Er staat nu volgorde ... alleen niemand om te healen ... Maar wat moet
		-- ik nou precies doen?"; Sparring 01-12, vaste ja): a healer NOT in a group gets its attack order as the row
		-- (extra.soloRow or extra.solo) and its heals as one "In a group:" line; in a group it stays the other way round.
		local soloMode = healer and (extra.soloRow or extra.solo) and not form
			and not (IsInGroup and IsInGroup()) and true or false
		local soloSwap = false -- set below, once the solo row really has a known spell
		local groupKs = {} -- the healer's own (group) row, for the "In a group:" line
		local function SituActive(s)
			return (not s.form or s.form == form) and (not s.noform or s.noform ~= form) and (not s.caster or not form)
				and (not s.band or (s.band == roleBand and not form)) and (not s.healer or healer)
				and not (s.soloOff and soloMode)
				-- 2 Dec 2026 (emergency buttons A+B, Rob: "Ja begin met de nood knoppen"): s.group = only in a group (a
				-- line for a friend: Rebirth, Blessing of Protection); the panel redraws on GROUP_ROSTER_UPDATE
				and (not s.group or (IsInGroup and IsInGroup()) or false)
				-- 3 Dec 2026 (stack d, Dampen Magic A+B): s.alone = only when NOT in a group (it weakens heals on you)
				and (not s.alone or not (IsInGroup and IsInGroup()))
				-- 4 Dec 2026 (Mage choice K1, Rob via Sparring: "ik volg je advies"): s.classText = only while the row is
				-- read from the CLASS's Simple order (no role band: under 10), not from a role's own text
				and (not s.classText or not roleBand)
		end
		-- s.needs = a spell id (a talent: Eclipse) the line only makes sense with; the row skip above does not wait for it
		local function SituShown(s)
			if ns.ForeverHardcoreOff and ns.ForeverHardcoreOff(s[1]) then
				return false -- 30 Dec 2026, Hardcore: it brings nobody back (SituActive stays true, so it is no step either)
			end
			return SituActive(s) and (not s.needs or KnownAny(type(s.needs) == "table" and s.needs or { s.needs }))
		end
		-- 28 Nov 2026 (Fable check B4): only when a spell that starts it is known; a Hunter under 4 (no Serpent Sting,
		-- no Arcane Shot) keeps Auto Shot as the step it is.
		local autoBy = false
		for _, s in ipairs(extra.by or {}) do
			if now.byEn[s] then
				autoBy = true
			end
		end
		if extra.auto and autoBy then
			skip[extra.auto] = true
		end
		-- closeBand (30 Nov 2026, Hunter K6): for that direction the up-close spell is a step (Survival's Raptor Strike)
		local closeIsStep = extra.closeBand and roleBand == extra.closeBand
		if extra.close and not closeIsStep then
			skip[extra.close] = true
		end
		if not healer then
			for _, h in ipairs(extra.heal or {}) do
				skip[h] = true
			end
		end
		if extra.wand then
			skip[extra.wand] = true
		end
		for _, s in ipairs(extra.situ or {}) do
			-- 30 Nov 2026: a line for one form only takes the spell out of THAT form's row (Faerie Fire: a line for the
			-- cat, a step of the bear's pull); the same for a line of one direction, a caster or a healer
			-- s.step (Shaman F5): for that direction the spell stays a step too; s.pair: its second spell leaves the row too
			if SituActive(s) and not (s.step and s.step == roleBand)
				and (not s.skipNeeds or KnownAny({ s.needs })) then
				skip[s[1]] = true
			end
			if SituActive(s) and s.pair then
				skip[s.pair[1]] = true
			end
		end
		for _, u in ipairs(ORDER_UNTIL[token] or {}) do
			if roleBand == u.band and lvl > u.to then
				skip[u[1]] = true
			end
		end
		-- 30 Nov 2026 (Warrior check F5/N4, Rob: "Ik volg uiteraard weer jouw advies"): Charge works in Battle Stance only
		-- (DB2 SpellShapeshift 100 = 65536); the Vanguard talent (1310317) makes it work in Defensive Stance too. A role
		-- in Defensive Stance without Vanguard, or in Berserker Stance (R is Intercept there), gets a pull line instead.
		local pullCharge = token == "WARRIOR" and ((form == "defensive" and not KnownAny({ 1310317 }))
			or form == "berserker")
		if pullCharge then
			skip["Charge"] = true
		end
		-- F2: a stance in the text that is not your role's own (a side remark: "Charge only works in Battle Stance") gets
		-- no place in the row and none in Keep on: you are always in exactly one stance. No role: Battle Stance.
		local STANCE_OF = { ["Battle Stance"] = "battle", ["Defensive Stance"] = "defensive",
			["Berserker Stance"] = "berserker" }
		for st, f in pairs(STANCE_OF) do
			if token == "WARRIOR" and f ~= (form or "battle") then
				skip[st] = true
			end
		end
		local seq, keep = {}, {}
		local keepC = {} -- Keep on candidates { k, en }, filtered by KEEP_ONE below (30 Nov 2026)
		local keepAlt = {} -- dropped alternatives that have their own line (KEEP_ONE)
		local seqK = {} -- the key entries of the row, for the next-swing lines below (30 Nov 2026)
		local function BlockDKey(en)
			for _, e in ipairs(extra.blockD or {}) do
				if e[1] == en and (not e.needs or KnownAny({ e.needs })) then
					local ids = ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[en]
					if ids and KnownAny(ids) then
						local nm = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(ids[1])) or en
						if data and e.tip then
							data.tips = data.tips or {}
							local args = {}
							for _, id in ipairs(e.tipNames or {}) do -- client names (the client-name rule)
								args[#args + 1] = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id))
									or EnglishOf(id) or "?"
							end
							data.tips[en] = ns:L(e.tip):format((unpack or table.unpack)(args))
						end
						return LiveD({ name = nm, en = en, show = ids[1], code = "D", label = ns:L("FTRAIN_BLOCK_D") })
					end
				end
			end
		end
		local named = {} -- spells your role's own order text names (29 Nov 2026: the alt lookup for situation lines)
		for _, sec in ipairs((opt and opt.secs) or en) do
			if OrderPart(sec[1], sec[2]) then
				for _, enName in ipairs(SpellsIn(token, sec[2])) do
					named[enName] = true
				end
				-- the spells where the text names them, plus a word that stands for "whichever one the block casts"
				-- (ORDER_ALIAS: the Paladin's "Seal (3)", Fable check B3), sorted by their place in the text
				local spots = {}
				for _, enName in ipairs(SpellsIn(token, sec[2])) do
					spots[#spots + 1] = { pos = FindWord(sec[2], enName) or 0, en = enName }
				end
				for word, pat in pairs(ORDER_ALIAS[token] or {}) do
					local p = FindWord(sec[2], word)
					while p and sec[2]:sub(p + #word, p + #word + 2) == " of" do -- "Seal of ..." is a name, not the word
						p = FindWord(sec[2], word, p + 1)
					end
					if p then
						for _, k in ipairs(now.list) do
							if k.en and k.en:find(pat) then
								spots[#spots + 1] = { pos = p, en = k.en }
								break
							end
						end
					end
				end
				table.sort(spots, function(a, b)
					return a.pos < b.pos
				end)
				local seen = {}
				for _, s in ipairs(spots) do
					local k = K(s.en) or BlockDKey(s.en)
					local sk = k and (k.code == "D" and ("D:" .. s.en) or k.code)
					if k and not skip[s.en] and not seen[sk] then
						seen[sk] = true
						if KEEP_ON[s.en] then
							keepC[#keepC + 1] = { k = k, en = s.en }
						else
							seq[#seq + 1] = k.name .. " (**" .. k.label .. "**)"
							seqK[#seqK + 1] = k
							if data then
								data.seq[#data.seq + 1] = k
							end
						end
					end
				end
			end
		end
		-- 30 Nov 2026 (Rogue check F5, tested by ronde B in a patched copy): extra.replaces = { [winner] = { losers } }:
		-- once the winner is a step of the row, the losers leave it (Mutilate / Hemorrhage take over from Backstab and
		-- Sinister Strike). seq, seqK and data.seq are built side by side.
		for winner, losers in pairs(extra.replaces or {}) do
			local has = false
			for _, k in ipairs(seqK) do
				if k.en == winner then
					has = true
				end
			end
			if has then
				local drop = {}
				for _, n in ipairs(losers) do
					drop[n] = true
				end
				for i = #seqK, 1, -1 do
					if drop[seqK[i].en] then
						table.remove(seq, i)
						table.remove(seqK, i)
						if data then
							table.remove(data.seq, i)
						end
					end
				end
			end
		end
		-- 4 Dec 2026 (ORDER_BEHIND): the behind hit right before its front fallback, or out of the row without a dagger
		local behindNotes = {}
		for _, p in ipairs(ORDER_BEHIND[token] or {}) do
			local ib, ifr
			for i, k in ipairs(seqK) do
				if k.en == p[1] then
					ib = ib or i
				elseif k.en == p[2] then
					ifr = ifr or i
				end
			end
			if ib and ifr then
				if p.dagger and MainHandDagger() == false then
					table.remove(seq, ib)
					table.remove(seqK, ib)
					if data then
						table.remove(data.seq, ib)
					end
				else
					if ib > ifr then
						table.insert(seq, ifr, table.remove(seq, ib))
						table.insert(seqK, ifr, table.remove(seqK, ib))
						if data then
							table.insert(data.seq, ifr, table.remove(data.seq, ib))
						end
					end
					local kb, kf
					for _, k in ipairs(seqK) do
						if k.en == p[1] then
							kb = kb or k
						elseif k.en == p[2] then
							kf = kf or k
						end
					end
					behindNotes[#behindNotes + 1] = { kb, kf }
				end
			end
		end
		-- 28 Dec 2026 (ORDER_OPENER): two steps on one key on purpose, so this goes around the one-step-per-key rule above
		local opened -- the opener that got its button
		for _, o in ipairs(ORDER_OPENER[token] or {}) do
			local st = now.state and now.state[o.state]
			local k = o.form == form and (o.form or roleBand) and st and st[o[1]]
			if o.after then
				-- the key's normal spell not learned yet (Cheap Shot at 26-29, Kidney Shot comes at 30): then it is the
				-- key's picture spell, so it stands in byEn
				k = not opened and roleBand and (k or now.byEn[o[1]]) or nil
				if (o.band and o.band ~= roleBand) or (o.dagger and MainHandDagger() ~= true) then
					k = nil
				end
			end
			local at
			for i, x in ipairs(seqK) do
				if x.en == o[1] then
					k = nil -- already a step
				elseif x.en == o.before then
					at = at or (x.code == (k and k.code) and i or nil)
				elseif x.en == o.after then
					at = at or i + 1
				end
			end
			if k and at then
				opened = o[1]
				table.insert(seq, at, k.name .. " (**" .. k.label .. "**)")
				table.insert(seqK, at, k)
				if data then
					table.insert(data.seq, at, k)
				end
			end
		end
		-- 30 Dec 2026 (ORDER_FIRST): the bleed before the builder; after the opener, so the opener keeps its place
		for _, m in ipairs(ORDER_FIRST[token] or {}) do
			local from, opener, builder
			for i, k in ipairs(seqK) do
				if k.en == m[1] then
					from = from or i
				elseif k.en == m.after then
					opener = opener or i
				elseif k.en == m.before then
					builder = builder or i
				end
			end
			local to = opener and opener + 1 or builder
			if from and to and from > to then
				table.insert(seq, to, table.remove(seq, from))
				table.insert(seqK, to, table.remove(seqK, from))
				if data then
					table.insert(data.seq, to, table.remove(data.seq, from))
				end
			end
		end
		-- 1 Dec 2026 (soloMode above): alone, the row becomes the known attacks in soloRow/solo order; the group row is kept
		-- for the "In a group:" line further down. "^..." = the first known spell whose English name matches (a Seal).
		if soloMode then
			local sKs, used = {}, {}
			-- soloRowBand (4 Dec 2026): one direction's own solo row (Priest Holy: Smite)
			for _, n in ipairs((extra.soloRowBand and extra.soloRowBand[roleBand]) or extra.soloRow or extra.solo) do
				local k
				if n:sub(1, 1) == "^" then
					for _, kk in ipairs(now.list) do
						if kk.en and kk.en:find(n) then
							k = kk
							break
						end
					end
				else
					k = K(n)
				end
				if k and k.code and not used[k.code] then
					used[k.code] = true
					sKs[#sKs + 1] = k
				end
			end
			if #sKs > 0 then
				soloSwap = true
				for _, k in ipairs(seqK) do
					groupKs[#groupKs + 1] = k
				end
				for i = #seq, 1, -1 do
					seq[i] = nil
				end
				for i = #seqK, 1, -1 do
					seqK[i] = nil
				end
				if data then
					for i = #data.seq, 1, -1 do
						data.seq[i] = nil
					end
				end
				for _, k in ipairs(sKs) do
					seq[#seq + 1] = k.name .. " (**" .. k.label .. "**)"
					seqK[#seqK + 1] = k
					if data then
						data.seq[#data.seq + 1] = k
					end
				end
			end
		end
		-- 30 Nov 2026 (Paladin check F1/F2, Rob via Sparring: "Ik volg uiteraard weer jouw advies"): one aura and one
		-- blessing per Paladin on a player (Wowhead 465/7294/19746 and 19740/20217: "only one Aura/Blessing on them per
		-- Paladin"). Of each KEEP_ONE group only the first one named AND known stays in Keep on; an alternative with a
		-- line key gets that line instead ("Taking a lot of damage? Devotion Aura").
		do
			local dropped = {}
			for _, grp in ipairs(KEEP_ONE[token] or {}) do
				local winner
				for _, m in ipairs(grp) do
					local en = type(m) == "table" and m[1] or m
					for _, c in ipairs(keepC) do
						if c.en == en then
							if not winner then
								winner = en
							else
								dropped[en] = true
								if type(m) == "table" and m[2] then
									keepAlt[#keepAlt + 1] = { k = c.k, key = m[2] }
								end
							end
						end
					end
				end
			end
			for _, c in ipairs(keepC) do
				if not dropped[c.en] then
					keep[#keep + 1] = c.k.name .. " (**" .. c.k.label .. "**)" .. KeepNoteText(c.en, form)
					if data then
						data.keep[#data.keep + 1] = c.k
					end
				end
			end
		end
		-- F6: Righteous Fury (block D, no fixed key) for the tank, when known: MH's own text calls forgetting it beginner
		-- mistake 1, and the panel never showed it (it read only the block's keys).
		if token == "PALADIN" and roleBand == 2 then
			for _, id in ipairs({ 25780, 407627 }) do
				if KnownAny({ id }) then
					local nm = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)) or "Righteous Fury"
					local k = LiveD({ name = nm, en = "Righteous Fury", show = id, code = "D", label = ns:L("FTRAIN_BLOCK_D") })
					keep[#keep + 1] = k.name .. " (**" .. k.label .. "**)"
					if data then
						data.keep[#data.keep + 1] = k
					end
					break
				end
			end
		end
		-- Hunter K8 (30 Nov 2026): Aspect of the Monkey (block D, 4) in Keep on until you know Aspect of the Hawk (10)
		-- (Warcraft Tavern: "Maintain Aspect of the Monkey on yourself as soon as you learn it"; +8% dodge, Wowhead 13163).
		if token == "HUNTER" and KnownAny({ 13163 }) and not KnownAny({ 13165 }) then
			local nm = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(13163)) or "Aspect of the Monkey"
			local k = LiveD({ name = nm, en = "Aspect of the Monkey", show = 13163, code = "D", label = ns:L("FTRAIN_BLOCK_D") })
			keep[#keep + 1] = k.name .. " (**" .. k.label .. "**)"
			if data then
				data.keep[#data.keep + 1] = k
			end
		end
		-- Rogue (stack b A+B, 2 Dec 2026): Instant Poison on both weapons, an ITEM (every Forever guide while levelling; Icy
		-- Veins Combat 30 Nov / Assassination 18 Nov: "a poison active on both of your weapons"). Only with one in your
		-- bags that your level allows (ItemSparse 71139 RequiredLevel); the key = any rank on your bars, else "block D".
		if token == "ROGUE" then
			local INSTANT = { { 8928, 60 }, { 8927, 52 }, { 8926, 44 }, { 6950, 36 }, { 6949, 28 }, { 6947, 20 } }
			local anyRank = {}
			for _, e in ipairs(INSTANT) do
				anyRank[e[1]] = true
			end
			local lvlP = (UnitLevel and UnitLevel("player")) or 1
			local cnt = (C_Item and C_Item.GetItemCount) or GetItemCount
			for _, e in ipairs(INSTANT) do
				local okC, n = pcall(cnt or function() return 0 end, e[1])
				if lvlP >= e[2] and okC and (tonumber(n) or 0) > 0 then
					local okN, nm = pcall((C_Item and C_Item.GetItemNameByID) or GetItemInfo, e[1])
					local okT, tex = pcall((C_Item and C_Item.GetItemIconByID) or GetItemIcon, e[1])
					local ipShort, ipRaw
					if ns.LiveKeyForAction then
						ipShort, ipRaw = ns.LiveKeyForAction(function(_, kind, id)
							return kind == "item" and anyRank[id]
						end)
					end
					if okN and type(nm) == "string" and nm ~= "" then
						local k = { name = nm, en = "Instant Poison", item = e[1], tex = okT and tex or nil, short = ipShort or "",
							code = "D", label = ipRaw and KeyText(ipRaw) or ns:L("FTRAIN_BLOCK_D") }
						keep[#keep + 1] = k.name .. " (**" .. k.label .. "**)" .. KeepNoteText(k.en, form)
						if data then
							data.keep[#data.keep + 1] = k
						end
					end
					break
				end
			end
		end
		-- Priest F3 (30 Nov 2026, ronde B's tested code): KEEP_ALWAYS, also when no order text names them
		for _, grp in ipairs(KEEP_ALWAYS[token] or {}) do
			local k
			-- Shaman F7/N9: grp.word = only when the order text says it; grp.notBand = not for those directions
			-- (roleBand or band): under 10 the class block has no role yet, but your chosen direction counts too
			local use = not (grp.notBand and (roleBand or band) and grp.notBand[roleBand or band])
			if use and grp.word then
				use = false
				for _, sec in ipairs((opt and opt.secs) or en) do
					if OrderPart(sec[1], sec[2]) and sec[2]:lower():find(grp.word, 1, true) then
						use = true
					end
				end
			end
			for _, n in ipairs(use and grp or {}) do
				k = k or K(n) or (now.alt and now.alt[n])
			end
			if not k then
				for _, n in ipairs(use and grp or {}) do
					local ids = ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[n]
					if not k and ids and KnownAny(ids) then
						local nm = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(ids[1])) or n
						k = LiveD({ name = nm, en = n, show = ids[1], code = "D", label = ns:L("FTRAIN_BLOCK_D") })
					end
				end
			end
			if k then
				local txt = k.name .. " (**" .. k.label .. "**)"
				local dup = false
				for _, x in ipairs(keep) do
					if x:sub(1, #txt) == txt then
						dup = true
					end
				end
				if not dup then
					keep[#keep + 1] = txt .. KeepNoteText(k.en, form)
					if data then
						data.keep[#data.keep + 1] = k
					end
				end
			end
		end
		-- 29 Nov 2026 (Rob, Druid 18 Bear: "moest ik nou eerst in beervorm?"): a role that plays in one form/stance gets
		-- that form first in "Keep on" (Bear Form, Cat Form, Defensive Stance …), when a key of the block casts it.
		local FORM_SPELL = { bear = { "Dire Bear Form", "Bear Form" }, cat = { "Cat Form" }, defensive = { "Defensive Stance" },
			battle = { "Battle Stance" }, berserker = { "Berserker Stance" } }
		if form and FORM_SPELL[form] then
			for _, fs in ipairs(FORM_SPELL[form]) do
				local k = now.byEn[fs] or (now.alt and now.alt[fs])
				if k then
					local txt = k.name .. " (**" .. k.label .. "**)"
					local dup = false
					for _, x in ipairs(keep) do
						if x == txt then
							dup = true
						end
					end
					if not dup then
						table.insert(keep, 1, txt)
						if data then
							table.insert(data.keep, 1, k)
						end
					end
					break
				end
			end
		end
		if #keep > 0 then
			parts[#parts + 1] = ns:L("FHOWTO_EARLY_KEEP_FMT"):format(table.concat(keep, ", "))
		end
		-- 30 Nov 2026, klus 7: the "N or more enemies" row (AOE_ORDER), only when its AoE spell is known now.
		local aoeRow, aoeSkip = nil, {}
		for _, a in ipairs(AOE_ORDER[token] or {}) do
			-- roleBand (30 Nov 2026): the band RoleOrderSecs picked, also without a direction (Paladin → Ret, choice 6)
			local formOk = (a.form == nil and a.band == nil) or (a.form and a.form == form)
				or (a.band and a.band == (roleBand or band) and not form)
			local has = false
			for _, n in ipairs(a.need) do
				if K(n) then
					has = true
				end
			end
			if formOk and has and not aoeRow then
				local row, rowK, seen = {}, {}, {}
				for _, n in ipairs(a.order) do
					local k = K(n)
					local gate = a.ifKnown and a.ifKnown[n]
					if gate and not KnownAny({ gate }) then
						k = nil
					end
					if k and not seen[k.code] then
						seen[k.code] = true
						row[#row + 1] = k.name .. " (**" .. k.label .. "**)"
						rowK[#rowK + 1] = k
					end
				end
				if #row > 0 then
					aoeRow = { text = row, ks = rowK, min = a.min }
					for _, n in ipairs(a.need) do
						aoeSkip[n] = true
					end
					-- drop1: AoE-only spells leave the "1 enemy" row (seq, seqK and data.seq are built side by side)
					local drop = {}
					for _, n in ipairs(a.drop1 or {}) do
						drop[n] = true
					end
					for i = #seqK, 1, -1 do
						if drop[seqK[i].en] then
							table.remove(seq, i)
							table.remove(seqK, i)
							if data then
								table.remove(data.seq, i)
							end
						end
					end
				end
			end
		end
		if #seq > 0 then
			parts[#parts + 1] = "**" .. ns:L(aoeRow and "FHOWTO_EARLY_ORDER1" or "FHOWTO_EARLY_ORDER") .. "** "
				.. table.concat(seq, " → ")
		end
		if aoeRow then
			parts[#parts + 1] = "**" .. ns:L("FHOWTO_EARLY_ORDER_AOE_FMT"):format(aoeRow.min) .. "** "
				.. table.concat(aoeRow.text, " → ")
			if data then
				data.seq2, data.seq2min = aoeRow.ks, aoeRow.min
			end
		end
		local auto = extra.auto and now.byEn[extra.auto]
		if auto then
			local by = {}
			for _, s in ipairs(extra.by or {}) do
				local k = now.byEn[s]
				if k then
					by[#by + 1] = "**" .. k.label .. "**"
				end
			end
			if #by > 0 then
				parts[#parts + 1] = ns:L("FHOWTO_EARLY_AUTO_FMT"):format(auto.name, table.concat(by, ", "),
					"**" .. auto.label .. "**")
				if data then
					data.auto = parts[#parts]
				end
			end
		end
		-- One situation line: the text as before; for the panel also its key(s) and the sentence it belongs to.
		-- place "order" (1 Dec 2026, Rob via Sparring: "ja goed zo"): on the panel the sentence stands in full under
		-- "Order now", not as a "When needed" line. For the 0-Rage start: a row that shows only Heroic Strike read as
		-- "press 1 first", while you start by just hitting. The text (How you play) is unchanged.
		local function Situ(text, ks, tip, place)
			parts[#parts + 1] = text
			if data then
				if place == "order" then
					data.orderNotes = data.orderNotes or {}
					data.orderNotes[#data.orderNotes + 1] = text
					return
				end
				-- tip (29 Nov 2026): more for the icon's tooltip only, not for the line itself
				data.situ[#data.situ + 1] = { ks = ks, text = text, tip = tip }
			end
		end
		-- 4 Dec 2026 (ORDER_BEHIND): under the row, when to press which ("Backstab (2) only from behind ...")
		for _, bn in ipairs(behindNotes) do
			local kb, kf = bn[1], bn[2]
			if kb and kf then
				Situ(ns:L("FHOWTO_EARLY_BEHIND_FMT"):format(kb.name .. " (**" .. kb.label .. "**)",
					kf.name .. " (**" .. kf.label .. "**)"), { kb, kf }, nil, "order")
			end
		end
		-- 30 Nov 2026 (Rob via Sparring 30-11: "ja op je advies", the Bear at 10-17; facts in ronde A + B, both agree:
		-- Bear Form gives no Rage, Demoralizing Roar costs 10 and Maul 15, Enrage comes at 12, Faerie Fire at 18): until
		-- Faerie Fire, pull as a caster (Wrath) and go bear when the enemy is there; until Enrage, hit first (0 Rage).
		-- Lines, not steps: Wrath and Maul share key 1, so Wrath in the row would push Maul out (one step per key).
		if form == "bear" and formBy then
			local ff = now.byEn["Faerie Fire"] or formBy["Faerie Fire"]
			local wr = now.byEn["Wrath"]
			local bf = now.byEn["Dire Bear Form"] or now.byEn["Bear Form"] or (now.alt and (now.alt["Dire Bear Form"]
				or now.alt["Bear Form"]))
			if not ff and wr and bf then
				Situ(ns:L("FHOWTO_EARLY_BEAR_PULL_FMT"):format(wr.name, "**" .. wr.label .. "**", bf.name,
					"**" .. bf.label .. "**"), { wr, bf })
			end
			if not (formBy["Enrage"] or now.byEn["Enrage"]) and formBy["Maul"] then
				Situ(ns:L("FHOWTO_EARLY_BEAR_RAGE"), { formBy["Maul"] }, nil, "order")
			end
		end
		-- 30 Nov 2026 (Rob via Sparring: "Ja" for Maul, then "a en be ja" from the class checker): every next-swing attack
		-- in the row gets one line saying it lands on your next swing (GEMETEN DB2 71139 SpellMisc Attributes_0 bit 0x4: Maul,
		-- Heroic Strike, Cleave, Raptor Strike; tools/class_check.py C2 looks for this line). NOT "pressing it again cancels
		-- it": not tested in the game yet.
		-- 30 Nov 2026, klus 9 (Rob via Sparring 30-11: "Uiteraard volg ik je advies weer.", option C): it is an
		-- explanation, not a situation, so on the panel it goes into the tooltip of that icon in the order row(s)
		-- (data.tips, by English name), not into "When needed". The text (How you play) keeps the sentence.
		-- Klus 7: a next-swing attack only in the AoE row (Cleave) gets it too.
		-- 30 Nov 2026 (Warrior check F3 + class checker C1): Heroic Strike costs 15 Rage (DB2 SpellPower 78) and a fight
		-- starts with 0; every guide says "only with Rage left over" (Icy Veins, foreverwow, Wowhead). One line when it is
		-- in the row.
		for _, k in ipairs(seqK) do
			if k.en == "Heroic Strike" then
				Situ(ns:L("FHOWTO_EARLY_HS_RAGE_FMT"):format(k.name, "**" .. k.label .. "**"), { k }, nil, "order")
				break
			end
		end
		-- 30 Nov 2026 (Paladin check F1): the alternatives KEEP_ONE took out of Keep on, each with its own line
		for _, a in ipairs(keepAlt) do
			Situ(ns:L(a.key):format(a.k.name, "**" .. a.k.label .. "**"), { a.k })
		end
		-- Hunter F2/K3 (30 Nov 2026; Rob via Sparring: the line, NOT /petattack in key 1): the pet-attack key is a
		-- command key (LiveNow skips those), so the "send your pet in first" step never showed. Icy Veins BM/MM: "Always
		-- start out fights by sending your pet in first". One line once Call Pet (883) is known; no "Name (key)" pattern
		-- in the sentence (the class checker's C6 would read "Pet in first" as a spell).
		if token == "WARLOCK" and KnownAny({ 688, 697, 712, 713, 691 }) then
			local lab = (ns.KeyBlockKeyLabel and ns.KeyBlockKeyLabel("CTRL-1")) or KeyText("CTRL-1")
			local show
			for _, id in ipairs({ 697, 688, 712, 713, 691 }) do
				show = show or (KnownAny({ id }) and id) or nil
			end
			Situ(ns:L("FHOWTO_EARLY_PETFIRST_WL_FMT"):format("**" .. lab .. "**"),
				{ { name = ns:L("FHOWTO_EARLY_PETATTACK_NAME"), en = "Pet: Attack", show = show, code = "CTRL-1", label = lab } })
		end
		if token == "HUNTER" and KnownAny({ 883 }) then
			local lab = (ns.KeyBlockKeyLabel and ns.KeyBlockKeyLabel("CTRL-1")) or KeyText("CTRL-1")
			Situ(ns:L("FHOWTO_EARLY_PETFIRST_FMT"):format("**" .. lab .. "**"),
				{ { name = ns:L("FHOWTO_EARLY_PETATTACK_NAME"), en = "Pet: Attack", show = 883, code = "CTRL-1", label = lab } })
		end
		-- F5/N4: the pull line (see pullCharge above). Before Tactical Mastery (1310185, trainer 14) the stance switch
		-- back throws your Rage away (Icy Veins Prot), so a tank pulls with the ranged weapon then.
		if pullCharge then
			local ch = now.byEn["Charge"] or (now.alt and now.alt["Charge"])
			local bs = now.byEn["Battle Stance"] or (now.alt and now.alt["Battle Stance"])
			local own = form == "defensive" and "Defensive Stance" or "Berserker Stance"
			local ost = now.byEn[own] or (now.alt and now.alt[own])
			if ch and bs and ost then
				local text = ns:L("FHOWTO_EARLY_PULL_STANCE_FMT"):format(ch.name, "**" .. ch.label .. "**", bs.name,
					"**" .. bs.label .. "**", ost.name, "**" .. ost.label .. "**")
				if form == "defensive" and not KnownAny({ 1310185 }) then
					local tm = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(1310185)) or "Tactical Mastery"
					text = text .. " " .. ns:L("FHOWTO_EARLY_PULL_RAGE_FMT"):format(tm)
				end
				Situ(text, { ch, bs, ost })
			end
		end
		local swingDone = {}
		for _, list in ipairs({ seqK, aoeRow and aoeRow.ks or {} }) do
			for _, k in ipairs(list) do
				if NEXT_SWING[k.en] and not swingDone[k.en] then
					swingDone[k.en] = true
					local line = ns:L("FHOWTO_EARLY_MAUL_FMT"):format(k.name, "**" .. k.label .. "**")
					parts[#parts + 1] = line
					if data then
						data.tips = data.tips or {}
						data.tips[k.en] = line
					end
				end
			end
		end
		-- 30 Nov 2026 (Rogue K5, Rob via Sparring: "jouw advies"): a finisher icon in a row gets "build combo points
		-- first" in its tooltip (tooltip only, like the next-swing line; Icy Veins: "Eviscerate upon reaching 5 Combo Points").
		local FINISHER = { ["Eviscerate"] = true, ["Rupture"] = true, ["Slice and Dice"] = true, ["Kidney Shot"] = true,
			["Death Mark"] = true }
		if data then
			for _, list in ipairs({ seqK, aoeRow and aoeRow.ks or {} }) do
				for _, k in ipairs(list) do
					if FINISHER[k.en] then
						data.tips = data.tips or {}
						local tip = ns:L("FHOWTO_EARLY_FINISHER_TIP")
						if not (data.tips[k.en] or ""):find(tip, 1, true) then
							data.tips[k.en] = data.tips[k.en] and (data.tips[k.en] .. " " .. tip) or tip
						end
					end
				end
			end
		end
		-- Priest K5 (30 Nov 2026): Weakened Soul in the Shield icon's tooltip
		if data and token == "PRIEST" then
			for _, k in ipairs(seqK) do
				if k.en == "Power Word: Shield" then
					data.tips = data.tips or {}
					data.tips[k.en] = ns:L("FHOWTO_EARLY_WSOUL_TIP")
				end
			end
		end
		-- Shaman T6/T8/T12 (30 Nov 2026, ronde B: tooltips, not lines): Enhancement's Lightning Bolt is the pull (Icy
		-- Veins Enh: "to pull enemies out of range", then "Auto-attack until the enemy dies"); the shocks share one 6 s
		-- cooldown (DB2 Category 19); Magma Totem (block D) against several enemies (Icy Veins, Mobalytics). Client names.
		if data and token == "SHAMAN" then
			local function SN(id)
				return (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)) or EnglishOf(id) or "?"
			end
			local magma = ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS["Magma Totem"]
			local TIPS = {
				{ en = "Lightning Bolt", ok = roleBand == 2 and not healer,
					text = function() return ns:L("FHOWTO_EARLY_LBOLT_ENH_TIP_FMT"):format(SN(408498)) end },
				{ en = "Flame Shock", ok = true,
					text = function() return ns:L("FHOWTO_EARLY_SHOCKCD_TIP_FMT"):format(SN(8042), SN(8056), SN(8042)) end },
				-- 6 Dec 2026 (point SH, item 4): with a row for more enemies, the one with the most health first (Mobalytics
				-- 4 Dec). No "2 enemies at most": Call of Flame (16038) makes it last longer (check round B), so no numbers.
				{ en = "Flame Shock", ok = aoeRow ~= nil,
					text = function() return ns:L("FHOWTO_EARLY_FSHOCK_AOE_TIP") end },
				-- check round B (6 Dec 2026): Stormstrike makes the next Earth Shock hit harder (DB2 17364); from 25 the
				-- guides press Earth Shock right after it (Icy Veins, Method, ForeverDB, Mobalytics)
				{ en = "Stormstrike", ok = roleBand == 2 and not healer,
					text = function() return ns:L("FHOWTO_EARLY_SSTRIKE_TIP_FMT"):format(SN(17364), SN(8042)) end },
				{ en = "Searing Totem", ok = aoeRow ~= nil and magma and KnownAny(magma) and HasTotemItem(5176),
					text = function() return ns:L("FHOWTO_EARLY_MAGMA_TIP_FMT"):format(SN(8190)) end },
			}
			for _, t in ipairs(TIPS) do
				local inRow = false
				for _, list in ipairs({ seqK, aoeRow and aoeRow.ks or {} }) do
					for _, k in ipairs(list) do
						if k.en == t.en then
							inRow = true
						end
					end
				end
				if t.ok and inRow then
					local tip = t.text()
					data.tips = data.tips or {}
					if not (data.tips[t.en] or ""):find(tip, 1, true) then
						data.tips[t.en] = data.tips[t.en] and (data.tips[t.en] .. " " .. tip) or tip
					end
				end
			end
		end
		-- Mage F7/T5 (30 Nov 2026, ronde B): Ice Lance took Fire Blast's place in the row (shared 8 s cooldown); Fire Blast
		-- stays the finisher on an enemy that is not Frozen (Icy Veins Frost, Warcraft Tavern). Cone of Cold: up close,
		-- when Frost Nova is not ready (Warcraft Tavern Frost). Tooltips only; client names.
		if data and token == "MAGE" then
			local fb, fn = now.byEn["Fire Blast"], now.byEn["Frost Nova"]
			for _, k in ipairs(seqK) do
				local tip
				if k.en == "Ice Lance" and fb then
					tip = ns:L("FHOWTO_EARLY_ICELANCE_TIP_FMT"):format(fb.name, fb.label)
				elseif k.en == "Cone of Cold" and fn then
					tip = ns:L("FHOWTO_EARLY_COC_TIP_FMT"):format(fn.name)
				end
				if tip then
					data.tips = data.tips or {}
					if not (data.tips[k.en] or ""):find(tip, 1, true) then
						data.tips[k.en] = data.tips[k.en] and (data.tips[k.en] .. " " .. tip) or tip
					end
				end
			end
		end
		local close = extra.close and not closeIsStep and now.byEn[extra.close]
		if close then
			Situ(ns:L(extra.melee and "FHOWTO_EARLY_MELEE_FMT" or "FHOWTO_EARLY_NEAR_FMT")
				:format(close.name, "**" .. close.label .. "**"), { close })
		end
		local heals, healKs = {}, {}
		for _, h in ipairs(extra.heal or {}) do
			local k = now.byEn[h]
			if k then
				heals[#heals + 1] = k.name .. " (**" .. k.label .. "**)"
				healKs[#healKs + 1] = k
			end
		end
		-- 29 Nov 2026 (Rob via Sparring 29-11, option A: "Ja, ik volg je advies."): a Bear or Cat role with the heal key
		-- (C: out of the form + Rejuvenation on you) gets that key: "C: leaves Bear Form and puts Rejuvenation on you. C
		-- again: Healing Touch. Back in Bear Form with Ctrl-1." A Bear that has Frenzied Regeneration gets that instead
		-- (it heals without leaving the form). The icon's tooltip adds: in a group the healer heals you; out of Bear Form
		-- you are weak; from 36 Frenzied Regeneration.
		local fh = now.formHeal
		local FORM_SPELLS = { bear = { "Dire Bear Form", "Bear Form" }, cat = { "Cat Form" } }
		local healDone = false
		if fh and FORM_SPELLS[form] then
			local fr = form == "bear" and formBy and formBy["Frenzied Regeneration"]
			local fk, ht = nil, now.byEn["Healing Touch"]
			-- release check B1 (30 Nov 2026): name the form the key really goes back to (the last one you were in)
			-- Release check 2 N3: fk = the form of this row (what C leaves, the "weak" tip); fb = where C goes back.
			local back = fh.back and ns.ForeverHealBackForm and ns.ForeverHealBackForm()
			local fb
			for _, n in ipairs(FORM_SPELLS[form]) do
				fk = fk or now.byEn[n] or (now.alt and now.alt[n])
			end
			for _, n in ipairs((back and FORM_SPELLS[back]) or {}) do
				fb = fb or now.byEn[n] or (now.alt and now.alt[n])
			end
			fb = fb or fk
			if fr then
				Situ(ns:L("FHOWTO_EARLY_HEAL_FMT"):format(fr.name .. " (**" .. fr.label .. "**)"), { fr },
					ns:L("FHOWTO_EARLY_HEAL_GROUP"))
				healDone = true
			elseif fh.leaves[form] and fk and ht then
				local key = "**" .. fh.label .. "**"
				local tip = ns:L("FHOWTO_EARLY_HEAL_GROUP")
				if form == "bear" then
					tip = tip .. " " .. ns:L("FHOWTO_EARLY_HEAL_WEAK_FMT"):format(fk.name)
					local frKey = KeyOfMap()["Frenzied Regeneration"]
					if frKey then
						tip = tip .. " " .. ns:L("FHOWTO_EARLY_HEAL_FR_FMT"):format(ClientName("Frenzied Regeneration"),
							KeyText(frKey.code))
					end
				end
				if fh.back then
					-- 30 Nov 2026 (Rob's option B): in a fight C again = back into the form; if not, Ctrl-1/Ctrl-2.
					Situ(ns:L("FHOWTO_EARLY_HEAL_BACK_FMT"):format(key, fk.name, fh.name, key, fb.name,
						"**" .. fb.label .. "**", key, ht.name), { fh }, tip)
				else
					Situ(ns:L("FHOWTO_EARLY_HEAL_FORM_FMT"):format(key, fk.name, fh.name, key, ht.name, fk.name,
						"**" .. fk.label .. "**"), { fh }, tip)
				end
				healDone = true
			end
		end
		-- 29 Nov 2026 (Rob via Sparring: "weglaten"): no caster heal line for a Bear tank (casting it ends Bear Form).
		-- 30 Nov 2026 (F3): nor for a healer: its heals are its order.
		-- 1 Dec 2026: but a healer alone (soloSwap: its row is attacks now) gets the line back.
		if #heals > 0 and form ~= "bear" and not healDone and not (healer and not soloSwap) then
			local list = table.concat(heals, ns:L("FHOWTO_EARLY_OR"))
			local text = ns:L("FHOWTO_EARLY_HEAL_FMT"):format(list)
			-- 29 Nov 2026 (Rob: "keuze b"): a Cat keeps the heal line, with "leave Cat Form first" (casting it ends the form).
			local fk = form == "cat" and (now.byEn["Cat Form"] or (now.alt and now.alt["Cat Form"]))
			if fk then
				text = ns:L("FHOWTO_EARLY_HEAL_LEAVE_FMT"):format(list, fk.name)
			end
			-- Priest F5 (30 Nov 2026, ronde B's form): with Shadowform known, its icon first and "leave it first" in the
			-- label (DB2: no heal works in Shadowform; refused or taken out of the form: not measured in the game).
			local sf = token == "PRIEST" and now.byEn["Shadowform"]
			if sf then
				local ks = { sf }
				for _, h in ipairs(healKs) do
					ks[#ks + 1] = h
				end
				Situ(ns:L("FHOWTO_EARLY_HEAL_SFB_FMT"):format(sf.name, "**" .. sf.label .. "**", list), ks)
			else
				Situ(text, healKs)
			end
		end
		-- 1 Dec 2026 (Rob: "A, B, and C"): healthstone and healing potion, with the key they really sit on (StoneLines).
		for _, s in ipairs(StoneLines(token)) do
			Situ(s.text, { s.k })
		end
		-- 1 Dec 2026 (Rob, Warlock 10, via Sparring: "moet ik die nu standaard gebruiken ?"; two mh-research rounds agree:
		-- every guide has the Voidwalker as the solo demon from 10, the Imp in a group or without a Soul Shard). Client
		-- names (697 Summon Voidwalker, 688 Summon Imp); the key from the player's own bars (block D, LiveD).
		if token == "WARLOCK" and KnownAny({ 697 }) then
			local vw = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(697)) or "Summon Voidwalker"
			local imp = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(688)) or "Summon Imp"
			local k = LiveD({ name = vw, en = "Summon Voidwalker", show = 697, code = "D", label = ns:L("FTRAIN_BLOCK_D") })
			Situ(ns:L("FHOWTO_EARLY_VWSOLO_FMT"):format(vw, "**" .. k.label .. "**", imp), { k })
		end
		-- 28 Nov 2026 (Rob: "ja"): the wand, only when a key of the block casts Shoot right now.
		-- 30 Nov 2026 (Mage check F4 via Sparring, also Priest): Shoot is known from 1, a wand is not. Only with a wand in
		-- the ranged slot (18): weapon class 2, subclass Wand (the same check as ForeverMacros.lua AttackKind; not seen
		-- in the game yet). Cannot tell (no API) → show it, as before.
		local function HasWand()
			-- Mage N2: the old global as a fallback, as ForeverMacros AttackKind and 15 other modules do
			local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
			if not (GetInventoryItemID and info) then
				return true
			end
			local okI, id = pcall(GetInventoryItemID, "player", 18)
			if not okI then
				return true
			end
			if not id then
				return false
			end
			local okC, _, _, _, _, _, classID, subID = pcall(info, id)
			if not okC or classID == nil then
				return true
			end
			return classID == 2 and subID == ((Enum and Enum.ItemWeaponSubclass and Enum.ItemWeaponSubclass.Wand) or 19)
		end
		local wand = extra.wand and now.byEn[extra.wand] and HasWand() and now.byEn[extra.wand]
		if wand then
			Situ(ns:L(extra.wandKey or "FHOWTO_EARLY_WAND_FMT"):format(wand.name, "**" .. wand.label .. "**"), { wand })
		end
		for _, s in ipairs(extra.situ or {}) do
			-- the key's picture spell (or your role's form's spell), or (29 Nov 2026) the same key's other-stance spell when
			-- your role's text names it. s.form = only for a role in that form (the Bear's Swipe).
			-- s.opener / s.notOpener / s.dagger (30 Dec 2026): see the Rogue; no opener in the row = the Garrote lines
			local openOk = (not s.opener or s.opener == (opened or "Garrote")) and not (s.notOpener and s.notOpener == opened)
				and not (s.dagger and MainHandDagger() == false)
			local k = openOk and SituShown(s) and not aoeSkip[s[1]]
				and (K(s[1]) or (named[s[1]] and now.alt and now.alt[s[1]]))
			-- s.pair = { spell, key } (Shaman N3/N4): both known → one line, two icons, the pair's key; only the second
			-- known (Earthbind without its Earth Totem) → that one with the line's own key
			-- s.liveD (2 Dec 2026, emergency buttons A+B): a spell with no key on every block style (the Shaman's Purge
			-- on 12 x 4) falls back like RACE_SITU does: your bars, or "block D". Only on single-name items (a two-name
			-- key would give its other, older rank a second line).
			-- (the same Totem-item rule as K: a totem without its item is no line, also not via block D)
			if not k and s.liveD and SituShown(s) and not aoeSkip[s[1]] and ns.ForeverKnownSpell
				and not (token == "SHAMAN" and TOTEM_ITEM[s[1]] and not HasTotemItem(TOTEM_ITEM[s[1]])) then
				local okK, id = pcall(ns.ForeverKnownSpell, s[1])
				if okK and id then
					local okN, nm = pcall(C_Spell.GetSpellName, id)
					k = LiveD({ name = (okN and type(nm) == "string" and nm ~= "") and nm or s[1], en = s[1], show = id,
						code = "D", label = ns:L("FTRAIN_BLOCK_D") })
				end
			end
			local k2 = s.pair and SituShown(s) and K(s.pair[1])
			if k and k2 then
				Situ(ns:L(s.pair[2]):format(k.name, "**" .. k.label .. "**", k2.name, "**" .. k2.label .. "**"), { k, k2 })
				k = nil
			elseif k2 then
				Situ(ns:L(s[2]):format(k2.name, "**" .. k2.label .. "**"), { k2 })
			end
			if k then
				-- 30 Nov 2026: s.names = spell ids whose CLIENT name goes first in the sentence (Eclipse, Wrath, Moonfire),
				-- so no language pack hard-codes a spell name (the client-name rule)
				local args = {}
				for _, id in ipairs(s.names or {}) do
					args[#args + 1] = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)) or EnglishOf(id) or "?"
				end
				args[#args + 1] = k.name
				args[#args + 1] = "**" .. k.label .. "**"
				-- s.after (30 Nov 2026): client names that come AFTER the spell and its key (Holy Shock, Judgement)
				for _, id in ipairs(s.after or {}) do
					if type(id) == "table" then -- 28 Dec 2026: English names, the first one you know (any rank), else the last
						local pick
						for _, n in ipairs(id) do
							local ids = ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[n] or {}
							pick = pick or (KnownAny(ids) and ids[1])
						end
						id = pick or (ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[id[#id]] or {})[1] or 0
					end
					args[#args + 1] = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)) or EnglishOf(id) or "?"
				end
				-- s.order (6 Dec 2026, point SH: "waar de speler het ziet"): the line stands right under the 1-enemy row
				-- (data.orderNotes, like ORDER_BEHIND), not folded away among the situation lines; only when that row is there
				local place = s.order and data and data.seq and #data.seq > 0 and "order" or nil
				-- s.known (28 Dec 2026): once you have that talent, the line reads s.knownKey (same names in the same order)
				-- s.points = { talent node, points } (30 Dec 2026): only with that many points in it; not readable = the s[2] line
				local has = s.known and KnownAny(s.known)
				if has and s.points then
					local okP, pts = pcall(ns.ForeverTalentPoints, s.points[1])
					has = okP and type(pts) == "number" and pts >= s.points[2]
				end
				local text = ns:L(has and s.knownKey or s[2]):format((unpack or table.unpack)(args))
				for _, b in ipairs(s.back and now.list or {}) do -- the key's normal spell
					if b.code == k.code and b.en ~= k.en then
						text = text .. " " .. ns:L(s.back):format(b.name)
						break
					end
				end
				Situ(text, { k }, nil, place)
			end
		end
		-- 2 Dec 2026: your RACE's fight buttons (RACE_SITU above). On a block key (Shift-E, the Rogue's F4 …) that key;
		-- otherwise the real key from your bars, or "block D" (LiveD), so the line is never missing for lack of a key.
		do
			local okR, _, _, raceId = pcall(UnitRace, "player")
			for _, s in ipairs((okR and RACE_SITU[raceId]) or {}) do
				local k = not (s.notank and (form == "bear" or form == "defensive")) and K(s[1]) or nil
				if not k and ns.ForeverKnownSpell and not (s.notank and (form == "bear" or form == "defensive")) then
					local okK, id = pcall(ns.ForeverKnownSpell, s[1])
					if okK and id then
						local okN, nm = pcall(C_Spell.GetSpellName, id)
						k = LiveD({ name = (okN and type(nm) == "string" and nm ~= "") and nm or s[1], en = s[1], show = id,
							code = "D", label = ns:L("FTRAIN_BLOCK_D") })
					end
				end
				if k then
					Situ(ns:L(s[2]):format(k.name, "**" .. k.label .. "**"), { k })
				end
			end
		end
		-- 30 Nov 2026 (Rob, Druid 20 without the Cat quest): the class quest that gives a form of your direction you
		-- reached by level but do not know yet, with "Show the way" on the panel.
		local want = {}
		for i, r in ipairs(ROLES[token] or {}) do
			if r.band == band and r.form and ROLE_FORM_SPELLS[r.form] and RoleFrom(token, i) <= lvl then
				for _, n in ipairs(ROLE_FORM_SPELLS[r.form]) do
					want[n] = true
				end
			end
		end
		-- Hunter K12/T5 (30 Nov 2026): the pet quest (Tame Beast) from 10, for every direction. Not through `form`: a
		-- role with a form loses its band lines and AoE row (ronde B).
		-- Rogue K4: the Poisons quest (20); Priest K4: the race quests (ronde B's list, all 12 race spells)
		local QUEST_WANT = { HUNTER = { "Tame Beast" }, ROGUE = { "Poisons" },
			WARLOCK = { "Summon Imp", "Summon Voidwalker" },
			PRIEST = { "Desperate Prayer", "Chastise", "Divine Grace", "Feedback", "Starshards", "Elune's Grace",
				"Hex of Weakness", "Shadowguard", "Touch of Weakness", "Dark Sacrifice", "Confounding Flash",
				"Contingency Plan" },
			-- Shaman F1 (30 Nov 2026, ronde B): the totem quests (Earth 4, or 3 for the Skyborne; Fire 10; Water 20). Icy
			-- Veins Enh: "Call of Fire. Complete ASAP for your Fire Totem." The Earth quest comes before 10, so no gate.
			SHAMAN = { "Stoneskin Totem", "Searing Totem", "Healing Stream Totem" } }
		if lvl >= 10 or token == "SHAMAN" or token == "WARLOCK" then
			for _, n in ipairs(QUEST_WANT[token] or {}) do
				want[n] = true
			end
		end
		-- N8: the Air quest (30) gives no spell, only the Air Totem: wanted while that item is not in your bags
		if token == "SHAMAN" and not HasTotemItem(5178) then
			want["chain:air"] = 5178
		end
		local cqLine, cqE = QuestNow(lvl, want)
		-- Priest F2/K1 (30 Nov 2026): a healer alone gets one line with its attacks. Sparring: at most 3 icons (MEASURED in
		-- this layout: 5 icons leave the label ~118 of 280 px, too narrow in de/fr); the first 3 known in extra.solo order.
		-- 1 Dec 2026 (soloMode): alone, the other way round: the row is the attacks, this line names the group heals.
		if soloSwap then
			local ks, nm, inRow, isHeal = {}, {}, {}, {}
			for _, k in ipairs(seqK) do
				inRow[k.code] = true -- an attack of the solo row is no group heal (Shaman step 7: Lightning Bolt)
			end
			-- only the heals of the group row (Sparring 01-12 saw "Call of the Elements" here: a totem, not a heal)
			for _, n in ipairs(extra.groupHeal or extra.heal or {}) do
				isHeal[n] = true
			end
			for _, k in ipairs(groupKs) do
				if #ks < 3 and not inRow[k.code] and isHeal[k.en] then
					ks[#ks + 1] = k
					nm[#nm + 1] = k.name .. " (**" .. k.label .. "**)"
				end
			end
			if #ks > 0 then
				Situ(ns:L("FHOWTO_EARLY_GROUPHEAL_FMT"):format(table.concat(nm, " → ")), ks)
			end
		elseif healer and extra.solo then
			local ks, nm = {}, {}
			for _, n in ipairs(extra.solo) do
				local k = now.byEn[n]
				if k and #ks < 3 then
					ks[#ks + 1] = k
					nm[#nm + 1] = k.name .. " (**" .. k.label .. "**)"
				end
			end
			if #ks > 0 then
				-- 1 Dec 2026 (Rob, Priest 10 without a wand: "maak af met je wand ... Behalve dat ik mijn wand er niet heb"):
				-- "then finish with your wand" only with a wand in the ranged slot (HasWand above); else the plain sentence.
				local key = extra.soloKey or ((extra.wand and HasWand()) and "FHOWTO_EARLY_SOLOB_FMT" or "FHOWTO_EARLY_SOLOSH_FMT")
				Situ(ns:L(key):format(table.concat(nm, " → ")), ks)
			end
		end
		if cqLine then
			parts[#parts + 1] = cqLine
			if data then
				data.cq, data.cqGo = cqLine, cqE and cqE.go
			end
		end
		local learn = LearnNow(lvl, now)
		if learn then
			parts[#parts + 1] = learn
			if data then
				data.learn = learn
			end
		end
		local nxt = LiveNext(token, lvl, now)
		if nxt then
			parts[#parts + 1] = nxt
			if data then
				data.next = nxt
			end
		end
	else
		-- Nothing readable yet (a login moment, or no block table): the class's own Simple order, as before.
		for i, sec in ipairs(cls) do
			if en[i] and OrderPart(en[i][1], en[i][2]) then
				parts[#parts + 1] = "**" .. sec[1] .. "**\n" .. LevelMarks(LiveKeys(token, sec[2], true), true)
			end
		end
	end
	return ns:L("FHOWTO_EARLY_TITLE_FMT"):format(untilLv), table.concat(parts, "\n")
end
ns.ForeverHowToEarlyBlock = EarlyBlock -- the offline check calls it

--- 25 Nov 2026: every section also has `tab` (see FOREVER_HOWTO_TABS below). Role texts come in two parts: "start"
--- (intro, simple order, beginner mistakes) and "levels" (per 10 levels), cut at their bold sub-heads.
--- @return list of { title, body, kind = "dir"|"role"|"folded"|"class"|"note"|"common"|"stats", tab }, hasFolded, hasMine
function ns.ForeverHowToSections(token, allRoles)
	local out = {}
	local block = ns.ForeverDirectionBlock and ns.ForeverDirectionBlock()
	if block then
		local first, rest = block:match("^([^\n]*)\n?(.*)$")
		out[#out + 1] = { title = (first:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")), body = rest, kind = "dir", tab = "gear" }
	end
	-- 25 Nov 2026: "Which weapon?" (ForeverWeapons.lua), in every language through the locale keys.
	local wt, wb = WeaponAdvice()
	if wt then
		out[#out + 1] = { title = wt, body = wb, kind = "weapon", tab = "gear" }
	end
	-- 25 Nov 2026 (tabs): which stats count, the same sentences as "Do this now" (ForeverDoNow.lua).
	if ns.ForeverStatLines then
		local ok, lines = pcall(ns.ForeverStatLines)
		if ok and type(lines) == "table" and #lines > 0 then
			out[#out + 1] = { title = ns:L("FHOWTO_STATS_HEAD"), body = "- " .. table.concat(lines, "\n- "), kind = "stats",
				tab = "gear" }
		end
	end
	local planTitle, planBody = PlanFor(token)
	if planTitle then
		out[#out + 1] = { title = planTitle, body = LevelMarks(LiveKeys(token, planBody)), kind = "plan", tab = "group" }
	end
	-- 28 Nov 2026: "Until level X", first in Start, only below your role's start level.
	local okE, et, eb = pcall(EarlyBlock, token)
	if okE and et then
		out[#out + 1] = { title = et, body = eb, kind = "early", tab = "start" }
	end
	local function AddRole(r, list)
		local chunks = RoleChunks(RoleBody(token, list, r))
		if #chunks == 4 then
			out[#out + 1] = { title = r.title, body = LevelMarks(LiveKeys(token, chunks[1] .. "\n" .. chunks[2] .. "\n" .. chunks[4])),
				kind = "role", tab = "start" }
			out[#out + 1] = { title = r.title, body = LevelMarks(LiveKeys(token, chunks[3])), kind = "role", tab = "levels" }
		else -- not the usual three sub-heads: keep it whole (/mh howtotabs reports it)
			out[#out + 1] = { title = r.title, body = LevelMarks(LiveKeys(token, RoleBody(token, list, r))), kind = "role", tab = "start",
				uncut = #chunks }
		end
	end
	local tr = Translated()
	local list = (tr and tr.ROLES and tr.ROLES[token]) or ROLES[token] or {}
	local band = ns.GetForeverDirection and ns.GetForeverDirection()
	local mine, others = {}, {}
	for _, r in ipairs(list) do
		if band and r.band == band then
			mine[#mine + 1] = r
		else
			others[#others + 1] = r
		end
	end
	for _, r in ipairs(mine) do
		AddRole(r, list)
	end
	if #others > 0 then
		if allRoles then
			for _, r in ipairs(others) do
				AddRole(r, list)
			end
		else
			local names = {}
			for _, r in ipairs(others) do
				names[#names + 1] = r.title
			end
			out[#out + 1] = { title = ns:L(#mine > 0 and "FHOWTO_ROLES_OTHER" or "FHOWTO_ROLES_ALL"),
				body = ns:L("FHOWTO_ROLES_FOLDED_FMT"):format(table.concat(names, ", ")), kind = "folded", tab = "start" }
		end
	end
	local cls = (tr and tr[token]) or CLASSES[token]
	if cls then
		for i, sec in ipairs(cls) do
			local en = CLASSES[token] and CLASSES[token][i]
			local note = en and NotYetLine(token, OrderPart(en[1], en[2]))
			local keys = en and KeySection(en[1])
			out[#out + 1] = { title = sec[1], body = LevelMarks(LiveKeys(token, sec[2], keys), keys) .. (note and ("\n" .. note) or ""),
				kind = "class", tab = ClassTab(en and en[1]) }
		end
		local r = ns.ForeverTalentedRank and ns.ForeverTalentedRank()
		out[#out + 1] = { body = type(r) == "number" and ns:L("FHOWTO_TALENTED_RANK_FMT"):format(r)
			or ns:L("FHOWTO_TALENTED_NOTE"), kind = "note", tab = "levels" }
	else
		out[#out + 1] = { title = ClassName(token), body = ns:L("FHOWTO_NOT_WRITTEN_FMT"):format(ClassName(token)), kind = "class",
			tab = "start" }
	end
	-- 26 Nov 2026: your race, at the end of Start (after the class basics).
	local okR, rt, rb = pcall(RaceSection, token)
	if okR and rt then
		out[#out + 1] = { title = rt, body = rb, kind = "race", tab = "start" }
	end
	for i, enSec in ipairs(COMMON) do
		local sec = (tr and tr.COMMON and tr.COMMON[i]) or enSec
		local en = enSec[1]
		if en ~= "Camping" and en ~= "Legacy Points" then
			out[#out + 1] = { title = sec[1], body = LiveKeys(token, sec[2]), kind = "common", tab = COMMON_TAB[en] or "keys" }
		end
	end
	-- Fixed order inside every tab: the order of HOWTO_ORDER, then the order above (stable).
	for i, s in ipairs(out) do
		s.n = i
	end
	table.sort(out, function(a, b)
		local ta, tb = TAB_INDEX[a.tab] or 9, TAB_INDEX[b.tab] or 9
		if ta ~= tb then
			return ta < tb
		end
		return a.n < b.n
	end)
	return out, #others > 0, #mine > 0
end

--- 25 Nov 2026: the tabs of the How you play page, in order, with their label keys.
ns.FOREVER_HOWTO_TABS = {
	{ id = "start", key = "FHOWTO_TAB_START" },
	{ id = "keys", key = "FHOWTO_TAB_KEYS" },
	{ id = "gear", key = "FHOWTO_TAB_GEAR" },
	{ id = "group", key = "FHOWTO_TAB_GROUP" },
	{ id = "levels", key = "FHOWTO_TAB_LEVELS" },
}

--- Non-empty lines of a text, colour codes and **marks** left out (for the /mh howtotabs count).
local function Lines(text)
	local n = 0
	for line in ((text or "") .. "\n"):gmatch("([^\n]*)\n") do
		if line:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):find("%S") then
			n = n + 1
		end
	end
	return n
end

--- /mh howtotabs [all]: for every class (or only yours), which block lands in which tab, and the line count of the
--- old text (all sections whole) against the tabs. Nothing may go missing: "before" must equal "after".
function ns.ForeverHowToTabsReport(onlyMine)
	local _, mine = UnitClass("player")
	local tokens = onlyMine and { mine } or { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }
	local out, bad = {}, 0
	for _, token in ipairs(tokens) do
		local secs = ns.ForeverHowToSections(token, true)
		-- Before: the same content uncut (every role body whole, as the page showed it until today).
		local before = 0
		local tr = Translated()
		local list = (tr and tr.ROLES and tr.ROLES[token]) or ROLES[token] or {}
		for _, r in ipairs(list) do
			before = before + Lines(r.body)
		end
		local after, roleLines, perTab, uncut = 0, 0, {}, 0
		local seen, dupes = {}, {}
		for _, s in ipairs(secs) do
			local n = Lines(s.body)
			after = after + n
			if s.kind == "role" then
				roleLines = roleLines + n
			end
			-- The same long line in two blocks = a double (reported, not removed: the text is not ours to cut here).
			for line in ((s.body or "") .. "\n"):gmatch("([^\n]*)\n") do
				local key = line:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("^%s*%-?%s*", "")
				if #key >= 30 then
					-- two different roles may share a line ("60: stronger ranks again"): you only see your own. The
					-- "Until level X" block repeats two class sections on purpose (28 Nov 2026), so it does not count.
					if seen[key] and seen[key] ~= s and not (seen[key].kind == "role" and s.kind == "role")
						and s.kind ~= "early" and seen[key].kind ~= "early" then
						dupes[#dupes + 1] = key:sub(1, 50)
					end
					seen[key] = seen[key] or s
				end
			end
			if s.uncut then
				uncut = uncut + 1
			end
			local t = perTab[s.tab] or {}
			t[#t + 1] = (s.title or "(note)") .. " " .. n
			perTab[s.tab] = t
		end
		local ok = roleLines == before and uncut == 0
		if not ok then
			bad = bad + 1
		end
		out[#out + 1] = ("%s: %s, role lines %d/%d, total %d lines, %d double%s"):format(token, ok and "OK" or "MISMATCH",
			roleLines, before, after, #dupes, uncut > 0 and (", " .. uncut .. " role(s) not cut") or "")
		for _, d in ipairs(dupes) do
			out[#out + 1] = "  double: " .. d
		end
		for _, tab in ipairs(ns.FOREVER_HOWTO_TABS) do
			if perTab[tab.id] then
				out[#out + 1] = "  " .. ns:L(tab.key) .. ": " .. table.concat(perTab[tab.id], " · ")
			end
		end
	end
	return out, bad
end
ns.ForeverClassName = ClassName

local function RefreshDirection()
	if not (win and win.dir) then
		return
	end
	local band, name = nil, nil
	if ns.GetForeverDirection then
		band, name = ns.GetForeverDirection()
	end
	win.dir:SetText(band and ns:L("FDIR_HOWTO_BTN_FMT"):format(name) or ns:L("FDIR_HOWTO_BTN_NONE"))
	win.dir:SetShown(ns.ShowForeverDirection ~= nil)
end

--- The class text, with the block for your chosen direction on top (12 Nov 2026, ForeverDirection.lua; Rob via sparring:
--- "1 en 2"). No direction chosen = no block, the window as before.
local function Body(token)
	local block = ns.ForeverDirectionBlock and ns.ForeverDirectionBlock()
	-- 16 Nov 2026: your class quests and where you stand in each (ForeverClassQuests.lua), under the direction block.
	local cq
	if ns.ForeverClassQuestOverview then
		local ok, text = pcall(ns.ForeverClassQuestOverview)
		if ok and text then
			cq = HEAD .. ns:L("FCQ_HOWTO_HEAD") .. "|r\n" .. Format(text)
		end
	end
	local roles, folded = RolesText(token)
	-- 28 Nov 2026: "Until level X" above the roles, only below your role's start level (EarlyBlock).
	local okE, et, eb = pcall(EarlyBlock, token)
	if okE and et then
		roles = HEAD .. et .. "|r\n" .. Format(eb) .. (roles and ("\n\n" .. roles) or "")
	end
	if win and win.roles then
		win.roles:SetShown(folded)
		local hasDir = ns.GetForeverDirection and ns.GetForeverDirection()
		win.roles:SetText(ns:L(not showAllRoles and "FHOWTO_ROLES_SHOW" or (hasDir and "FHOWTO_ROLES_HIDE" or "FHOWTO_ROLES_FOLD")))
	end
	local planTitle, planBody = PlanFor(token)
	local plan = planTitle and (HEAD .. planTitle .. "|r\n" .. Format(LevelMarks(LiveKeys(token, planBody)))) or nil
	local wt, wb = WeaponAdvice()
	if wt then
		plan = (plan and (plan .. "\n\n") or "") .. HEAD .. wt .. "|r\n" .. Format(wb)
	end
	local text = (block and (block .. "\n\n") or "") .. (plan and (plan .. "\n\n") or "") .. (roles and (roles .. "\n\n") or "")
		.. (cq and (cq .. "\n\n") or "") .. TextFor(token)
	-- 5 Dec 2026: spell names as the game's spell links (LinkSpells); the window hooks them in Build.
	linkLast.linked, linkLast.distinct = 0, {}
	local okL, linked = pcall(LinkSpells, text)
	return okL and linked or text
end

local function Show(token)
	shown = token
	RefreshDirection()
	win.title:SetText(ns:L("PLAYCARD_HEAD_FMT"):format(ClassName(token)))
	win.body:SetText(Body(token))
	win.child:SetHeight(win.body:GetStringHeight() + 20)
	win.scroll:SetVerticalScroll(0)
end

--- After a new direction: the button and, when the window is open, the block.
ns.ForeverHowToPlayRefreshDirection = function()
	RefreshDirection()
	if ns.ForeverOverviewRefresh then
		ns.ForeverOverviewRefresh()
	end
	if win and win:IsShown() and shown then
		win.body:SetText(Body(shown))
		win.child:SetHeight(win.body:GetStringHeight() + 20)
	end
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverHowToPlay", UIParent, "BackdropTemplate")
	f:SetSize(620, 560)
	f:SetPoint("CENTER")
	f:SetFrameStrata("DIALOG")
	f:SetBackdrop({
		bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
		tile = true, tileSize = 32, edgeSize = 32,
		insets = { left = 11, right = 12, top = 12, bottom = 11 },
	})
	f:SetBackdropColor(0.05, 0.05, 0.08, 0.97)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)

	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
	f.title:SetPoint("TOPLEFT", 22, -18)

	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -6, -6)

	-- 12 Nov 2026: your chosen direction (ForeverDirection.lua), and the way back to the question.
	local dir = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	dir:SetSize(200, 22)
	dir:SetPoint("TOPRIGHT", -36, -18)
	dir:SetScript("OnClick", function()
		if ns.ShowForeverDirection then
			ns.ShowForeverDirection()
		end
	end)
	f.dir = dir

	-- 16 Nov 2026: unfold / fold the roles that are not your direction's (shown only when there are any).
	local roles = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	roles:SetSize(110, 22)
	roles:SetPoint("RIGHT", dir, "LEFT", -6, 0)
	roles:SetScript("OnClick", function()
		showAllRoles = not showAllRoles
		if shown then
			f.body:SetText(Body(shown))
			f.child:SetHeight(f.body:GetStringHeight() + 20)
		end
	end)
	roles:Hide()
	f.roles = roles

	-- Only this character's class (Rob, 6 Nov 2026: "ik wil ze per character zien, dus alleen voor de geldige class").
	-- The first version had a button per written class; they are gone.

	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 22, -54)
	scroll:SetPoint("BOTTOMRIGHT", -38, 20)
	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(550, 10)
	scroll:SetScrollChild(child)
	local body = child:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	body:SetPoint("TOPLEFT", 4, -4)
	body:SetWidth(540)
	body:SetJustifyH("LEFT")
	body:SetSpacing(3)
	f.scroll, f.child, f.body = scroll, child, body
	if ns.ForeverHookLinks then -- 5 Dec 2026: hover a spell name = the game's tooltip
		ns.ForeverHookLinks(child)
	end

	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	else
		tinsert(UISpecialFrames, f:GetName())
	end
	if ns.ForeverStyle and ns.ForeverStyle.SkinPanel then -- style A, opaque (Rob, 22 Nov 2026: "Doe maar vensters A")
		ns.ForeverStyle.SkinPanel(f, function()
			f.child:SetHeight(f.body:GetStringHeight() + 20)
		end)
	end
	f:Hide()
	win = f
	return f
end

--- Open on this character's class. (Retail passes a spec id; Forever has none, so it is ignored.)
--- 25 Nov 2026 (tabs): every way in (key block step 4, /mh play, the dashboards) opens the overview's How you play page,
--- which has the tabs; this old one-page window stays only as the fallback when the overview is not there.
function ns.ShowPlayCardWindow()
	if ns.ShowForeverOverviewPage then
		ns.ShowForeverOverviewPage("play")
		return
	end
	local f = Build()
	local _, token = UnitClass("player")
	Show(token or shown or "WARRIOR")
	f:Show()
end

function ns.TogglePlayCardWindow()
	if ns.ShowForeverOverviewPage then
		ns.ShowForeverOverviewPage("play", true)
		return
	end
	if win and win:IsShown() then
		win:Hide()
	else
		ns.ShowPlayCardWindow()
	end
end

-- 28 Nov 2026: the "Until level X" block goes away by itself at that level, also while the page is open. One second
-- later, because UnitLevel can still give the old level inside PLAYER_LEVEL_UP.
-- Since the living block (28 Nov) also on SPELLS_CHANGED: a new spell shows up in "Now" at once. It comes in bursts,
-- so one refresh a second after the first one.
local lvlEv = CreateFrame("Frame")
pcall(lvlEv.RegisterEvent, lvlEv, "PLAYER_LEVEL_UP")
pcall(lvlEv.RegisterEvent, lvlEv, "SPELLS_CHANGED")
-- 28 Nov 2026: and on money, but only while the "Learn now" line has a price and the purse is (or was) short of it.
pcall(lvlEv.RegisterEvent, lvlEv, "PLAYER_MONEY")
local lvlQueued = false
lvlEv:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_MONEY" then
		local have = GetMoney and GetMoney() or 0
		if not learnNeed or not (learnShort or have < learnNeed) then
			return
		end
	end
	if lvlQueued then
		return
	end
	lvlQueued = true
	C_Timer.After(1, function()
		lvlQueued = false
		if ns.ForeverHowToPlayRefreshLive then
			pcall(ns.ForeverHowToPlayRefreshLive)
		end
	end)
end)

--- 28 Nov 2026 (Fable check A1): after a new spell, a level or money, only the How you play page is filled again, and
--- with refresh = true so it keeps its scroll place. It used to call the whole overview's fill without it, which reset
--- the scroll of whatever page was open (Professions, Trainer ...) on every SPELLS_CHANGED.
function ns.ForeverHowToPlayRefreshLive()
	RefreshDirection()
	if ns.ForeverOverviewRefreshPage then
		ns.ForeverOverviewRefreshPage("play")
	end
	if win and win:IsShown() and shown then
		win.body:SetText(Body(shown))
		win.child:SetHeight(win.body:GetStringHeight() + 20)
	end
	if ns.ForeverOrderPanelRefresh then
		ns.ForeverOrderPanelRefresh()
	end
end

--------------------------------------------------------------------------------
-- 28 Nov 2026: the ORDER PANEL. Rob via Sparring 28-11, letterlijk: "Kan er een klein schermpje komen wat links in de
-- hoek komt of zo, wat we zelf kunnen slepen, wat het te adviseren volgorde is? En dan vooral voor de lagere levels
-- natuurlijk." On the proposal: "Ja, tegen het schermpje en eerst het schermpje."
-- A small text panel, left on the screen by default, that you drag; place and Shift+scroll size are remembered
-- (DialogPopup.lua, by its name). Content = the living block without its intro and "Now" line (EarlyBlock compact):
-- Order now with keys, the situation lines, Learn now (+ money) and Next. Same refresh as the block.
-- Default ON while the "Until level X" block is there (under 10, or under the role's start level); OFF after that. A
-- player's own choice (the switch on the Keys tab, /mh order) wins both ways; switched on above the block's level it shows
-- the Simple order of your direction (the role text), with only the spells you know, each with its key.
-- Text only, no secure buttons: it stays visible in combat and can never taint. Lock = no dragging, clicks go through.
-- /mh order why says why it is or is not there (silence rule).
--------------------------------------------------------------------------------
local op, opWhy = nil, "not looked yet"
local opOffSaid = false -- the "it switches off now" chat line, once per session
local opRoleWhy = "not looked yet" -- 4 Dec 2026: the role buttons' state, for /mh order why

--- "Order panel off. Back on: tab <Keys & macros> -> <the switch>, or /mh order." with the names the player sees.
local function OffHint()
	return ns:L("FORDER_OFF_HINT_FMT"):format(ns:L("FOV_TAB_KEYS"), ns:L("FORDER_SW"))
end

--- nil = automatic (on while the early block is there), true = always, false = never.
local function OrderPanelMode()
	local v = type(ns.db) == "table" and ns.db.foreverOrderPanel
	if v == true or v == false then
		return v
	end
	return nil
end

local function PlayerToken()
	local _, token = UnitClass("player")
	return token
end

local function IsEarly(token)
	local ok, t = pcall(EarlyBlock, token)
	return ok and t ~= nil
end

--- Is the panel on for this character right now (the switch shows this).
function ns.IsForeverOrderPanelOn()
	local mode = OrderPanelMode()
	if mode ~= nil then
		return mode
	end
	local token = PlayerToken()
	return token ~= nil and IsEarly(token)
end

function ns.IsForeverOrderPanelLocked()
	return type(ns.db) == "table" and ns.db.foreverOrderPanelLocked == true
end

--- The Simple order of the role you play now, as { { title, English text } }, or nil. A direction with two roles (the
--- Druid's Bear and Cat) uses the one with the highest start level you have reached (AFGELEID: Bear 10-19, Cat from 20).
-- 30 Nov 2026 (Rob, Druid just 20, no Cat class quest yet: "ik ding net 20 en krijg gelijk dit"): a role whose form you
-- do not know yet (Cat Form comes from a class quest, GEMETEN 768 "Requires level 20") is not reached, so the direction
-- keeps the role before it (the Bear) instead of an empty Cat order.
local function RoleFormKnown(r)
	local need = r and r.form and ROLE_FORM_SPELLS[r.form]
	if not need or not ns.ForeverKnownSpell then
		return true
	end
	for _, n in ipairs(need) do
		local ok, id = pcall(ns.ForeverKnownSpell, n)
		if ok and id then
			return true
		end
	end
	return false
end

--------------------------------------------------------------------------------
-- 4 Dec 2026, role buttons (Rob via Sparring 04-12, Carola's Druid: "Daar wil ik graag dan die knopjes hebben, zodat ze
-- heel snel kan schakelen daartussen ... Het is inderdaad ook normaal voor de Priest, Paladin en voor de Shaman.
-- Eventueel met de opties om ze te kunnen verbergen"; on the summary: "Ja, het klopt."). A row of buttons at the top of
-- the order panel picks which role's order it shows. ONLY the panel: never the direction, talents or the block's keys
-- (ns.ForeverRoleForm, the Druid's heal key, keeps following the direction). Kept per character; the shown button again
-- = automatic. Balance got its own button after Rob's test (4 dec, via Sparring: "zouden we ook niet een knop moeten
-- hebben voor Moonkin, of als we niet in een van deze drie vormen zitten?"): the existing Balance row (Wrath/Moonfire),
-- from level 10 like the rest. Monk later. Forever has no spec choice
-- (A+B, GEMETEN: ChrSpecialization 1 row per class), so every role's spells are yours: no "not in Cat Form" warning.
-- The panel has no secure frames (GEMETEN, see the aura redraw below), so a click works in a fight too.
--------------------------------------------------------------------------------
local ROLE_BUTTONS = { DRUID = { 1, 2, 3, 4 }, PRIEST = { 1, 2, 3 }, PALADIN = { 1, 2, 3 }, SHAMAN = { 1, 2, 3 } }
-- 4 Dec 2026 (Rob via Sparring, screenshot with "Restoration" shrunk to tiny letters: "we kunnen ook de iconen gebruiken
-- ipv tekst :)"): the buttons are icons, the role's name moves to the tooltip. One rule: a role played in a form gets
-- that form's icon, every other role its talent tree's icon. GEMETEN with gamedata, Forever 1.60.1.71139: SpellMisc
-- 5487 Bear Form = 132276, 768 Cat Form = 132115 (control: 5185 Healing Touch = 136041, the Restoration tree's icon);
-- TalentTab.SpellIconID per tree (Balance 283, Restoration 282, Discipline 201, Holy 202, Shadow 203, Paladin Holy 382,
-- Protection 383, Retribution 381, Elemental 261, Enhancement 263, Restoration 262). Same index order as ROLES[token].
local ROLE_ICONS = {
	DRUID = { 132276, 132115, 136096, 136041 },
	PRIEST = { 135987, 237542, 136207 },
	PALADIN = { 135920, 135893, 135873 },
	SHAMAN = { 136048, 136051, 136052 },
}

local function ViewKey()
	return (UnitGUID and UnitGUID("player")) or (UnitName and UnitName("player")) or "?"
end

function ns.IsForeverOrderRoleButtonsOn()
	return not (type(ns.db) == "table" and ns.db.foreverOrderRoleBtns == false)
end

--- A role of the buttons that you can play now (its level reached, its form known).
local function RoleViewPlayable(token, i, lvl)
	local r = ROLES[token] and ROLES[token][i]
	return r ~= nil and RoleFrom(token, i) <= lvl and RoleFormKnown(r)
end

local RoleButtonList -- below

--- The role index you picked with a button, or nil = automatic (also when the buttons are off, or that role is not
--- playable now), plus the reason for /mh order why.
local function RoleView(token, lvl)
	if not ns.IsForeverOrderRoleButtonsOn() then
		return nil, "role buttons off"
	end
	local all = type(ns.db) == "table" and ns.db.foreverOrderView
	local i = all and tonumber(all[ViewKey()])
	if not i then
		return nil, "automatic (no button picked)"
	end
	local mine = false
	for _, j in ipairs(ROLE_BUTTONS[token] or {}) do
		mine = mine or j == i
	end
	if not (mine and RoleViewPlayable(token, i, lvl)) then
		return nil, "automatic (the picked role is not playable now)"
	end
	if not RoleButtonList(token, lvl) then
		return nil, "automatic (no buttons now: under level 10 or fewer than 2 roles playable)"
	end
	return i, "your button"
end

--- A role's short name in the player's language ("Bear"), as its button's tooltip says it.
local function RoleLabel(token, i)
	local tr = Translated()
	local trList = tr and tr.ROLES and tr.ROLES[token]
	local r = ROLES[token] and ROLES[token][i]
	local title = (trList and trList[i] and trList[i].title) or (r and r.title) or "?"
	-- 23 Dec 2026: the wide colon first made plain, not in a set: a set works per byte, and one byte of it is also in the
	-- Russian "К", so the Cat was cut to half a letter (found by the offline test of the stats line).
	return (title:gsub("：", ":")):match("^(.-)%s*:") or title
end

--- The buttons to draw: { { i = role index, label = short title, icon = file id } }, or nil under 2 playable roles.
RoleButtonList = function(token, lvl)
	-- under 10 every character gets the class's own early block (28 Nov 2026, Rob), so no buttons there; GEMETEN in the
	-- offline check: Paladin Holy and Retribution both "start" at 1, which gave buttons from level 1 without this line.
	if not ns.IsForeverOrderRoleButtonsOn() or not ROLE_BUTTONS[token] or (tonumber(lvl) or 0) < 10 then
		return nil
	end
	local out = {}
	for _, i in ipairs(ROLE_BUTTONS[token]) do
		if RoleViewPlayable(token, i, lvl) then
			out[#out + 1] = { i = i, label = RoleLabel(token, i),
				icon = ROLE_ICONS[token] and ROLE_ICONS[token][i] or 134400 }
		end
	end
	return #out >= 2 and out or nil
end

local function SetRoleView(i)
	if type(ns.db) ~= "table" then
		return
	end
	ns.db.foreverOrderView = ns.db.foreverOrderView or {}
	ns.db.foreverOrderView[ViewKey()] = i
end

local function RoleOrderSecs(token, lvl, view)
	local band = ns.GetForeverDirection and ns.GetForeverDirection()
	local list = ROLES[token]
	-- 4 Dec 2026: a role picked with a role button (RoleView) wins, for the panel only (no form follow, no direction)
	if view and list and list[view] then
		local r = list[view]
		local text = type(r.body) == "string" and r.body:match("%*%*Simple order[^\n]-%*%*\n(.-)\n%*%*")
		if text then
			return { { "Simple order", text } }, r.form, r.healer, r.band, r
		end
	end
	-- 30 Nov 2026 (Druid check T10, Rob: "ik volg uiteraard je advies"): no direction chosen, but you ARE in Bear or Cat
	-- Form: the role of that form (before: always the caster order, also as a bear).
	if list and not band then
		local okF, of = pcall(GetBonusBarOffset or function() return 0 end)
		local inForm = okF and type(of) == "number" and not (issecretvalue and issecretvalue(of))
			and ((of == 3 and "bear") or ((of == 1 or of == 2) and "cat")) or nil
		for i, r in ipairs(inForm and list or {}) do
			if r.form == inForm and RoleFrom(token, i) <= lvl then
				band = r.band
			end
		end
	end
	-- 30 Nov 2026 (Warrior check T14, Rob via Sparring: "Ik volg uiteraard weer jouw advies"): a Warrior without a
	-- direction gets the Arms order (band 1), not the bare class order (Charge, Rend, Heroic Strike and nothing else).
	-- Same day (Paladin check N6, Rob's choice 6 via Sparring: "jouw advies"): a Paladin without a direction gets Ret;
	-- a Hunter BM (Hunter K9, as ForeverTalentNext already does).
	-- Shaman T5 (30 Nov 2026): Enhancement (the guides level as Enhancement; MH's own texts say so)
	local DEFAULT_BAND = { WARRIOR = 1, PALADIN = 3, HUNTER = 1, ROGUE = 2, PRIEST = 3, SHAMAN = 2, WARLOCK = 1,
		MAGE = 3 } -- Rogue Combat, Priest Shadow; Mage Frost (T1: most guides level as Frost, MH's own text too)
	if list and not band and DEFAULT_BAND[token] then
		band = DEFAULT_BAND[token]
	end
	if not (band and list) then
		return nil
	end
	local pick, pickFrom, low, lowFrom
	for i, r in ipairs(list) do
		if r.band == band then
			local f = RoleFrom(token, i)
			if f <= lvl and (not pickFrom or f > pickFrom) and RoleFormKnown(r) then
				pick, pickFrom = r, f
			end
			if not lowFrom or f < lowFrom then
				low, lowFrom = r, f
			end
		end
	end
	-- 1 Dec 2026 late (Rob + Cisca via Sparring 01-12, vaste ja: "level 10, een druid ... zie ik alleen maar staan dat ze
	-- de buffs moet aanzetten. En ik zie niet welke knop ze moet drukken"): no role of this direction is reached AND the
	-- first one needs a form you do not know yet (Bear Form comes from the level-10 class quest). Before, `low` gave the
	-- Bear order without Bear Form: only Demoralizing Roar, a Bear Form spell (panel_dump, GEMETEN). Now nil, so the
	-- class's own Simple order shows (the caster order: Wrath, Moonfire), with the class quest line under it.
	-- 2 Dec 2026 (review round B F1, re-measured in this code by the build chat): NOT for a role that plays as another
	-- band first (playAs: Fury plays as Arms before Whirlwind). Fury starts at 10 (ROLE_FROM_OVERRIDE) while Berserker
	-- Stance comes later, so this line gave Fury 10-29 the bare class order again, undoing the 30 Nov Warrior F1 fix.
	if not pick and low and not RoleFormKnown(low) and not low.playAs then
		return nil
	end
	pick = pick or low
	-- 30 Nov 2026 (Warrior check F1): Fury before Whirlwind (36) plays as Arms (its own text says so; Icy Veins Fury:
	-- "Before Level 36, fight in Battle Stance"). Death Wish and Reckless Swings keep their own lines (ORDER_EXTRA).
	if pick and pick.playAs and pick.playAsUntil then
		local okK, kn = pcall(ns.ForeverKnownSpell or function() return nil end, pick.playAsUntil)
		if not (okK and kn) then
			for _, r in ipairs(list) do
				if r.band == pick.playAs then
					pick, band = r, r.band
					break
				end
			end
		end
	end
	-- 30 Nov 2026 (Rob: "Ik wil als kat gaan levelen, maar als ik een dungeon ga, wil ik als beer gaan tanken" → "Ja"): a
	-- direction with two forms shows the role of the form you are IN now (Bear Form → Bear, Cat Form → Cat), when you have
	-- reached that role's level; as a caster it stays as above. Bonus bar 3 = Bear, 1/2 = Cat (ForeverBlock_Druid.lua).
	local okO, o = pcall(GetBonusBarOffset or function() return 0 end)
	local now = okO and type(o) == "number" and not (issecretvalue and issecretvalue(o))
		and ((o == 3 and "bear") or ((o == 1 or o == 2) and "cat")) or nil
	if now then
		for i, r in ipairs(list) do
			if r.band == band and r.form == now and RoleFrom(token, i) <= lvl then
				pick = r
			end
		end
	end
	local text = pick and type(pick.body) == "string" and pick.body:match("%*%*Simple order[^\n]-%*%*\n(.-)\n%*%*")
	if not text then
		return nil
	end
	-- 29 Nov 2026: and the shape/stance that role plays in (ROLES[].form), for the order panel's lookups.
	-- 30 Nov 2026 (F3): and whether that role is a healer (its heals are its order, not a "Low on health?" line)
	return { { "Simple order", text } }, pick.form, pick.healer, band, pick -- pick: the role buttons mark it
end

--- 30 Nov 2026: the form your role plays in now ("bear" / "cat" / nil), for the Druid's heal key (ForeverBlock.lua BodyRaw).
function ns.ForeverRoleForm()
	local _, token = UnitClass("player")
	local lvl = UnitLevel and UnitLevel("player")
	if type(token) ~= "string" or type(lvl) ~= "number" then
		return nil
	end
	local ok, _, form = pcall(RoleOrderSecs, token, lvl)
	return ok and form or nil
end

local function ClassOrderSecs(token)
	local out = {}
	for _, sec in ipairs(CLASSES[token] or {}) do
		if OrderPart(sec[1], sec[2]) then
			out[#out + 1] = sec
		end
	end
	return #out > 0 and out or nil
end

--- The panel's lines for this character, or nil with the reason.
local function OrderPanelLines(token, early, data, view)
	local lvl = UnitLevel and UnitLevel("player") or 1
	local body
	if early == nil then
		early = IsEarly(token)
	end
	if early and not view then
		local _, b = EarlyBlock(token, { compact = true, data = data })
		body = b
	else
		local secs, form, healer, roleBand, pick = RoleOrderSecs(token, lvl, view)
		if data and pick and ROLES[token] then
			for i, r in ipairs(ROLES[token]) do
				if r == pick then
					data.roleShown = i -- the role button that is lit
				end
			end
		end
		secs = secs or ClassOrderSecs(token)
		if not secs then
			return nil, "no Simple order for this class"
		end
		local _, b = EarlyBlock(token, { compact = true, secs = secs, data = data, form = form, healer = healer,
			band = roleBand })
		body = b
	end
	if type(body) ~= "string" or body == "" then
		return nil, "nothing readable yet (no spell of the order known, or the key block has no table)"
	end
	return body
end
ns.ForeverOrderPanelLines = OrderPanelLines -- the offline check calls it

local OP_W = 300
-- seconds after the panel first shows in a session at which font and text are set again (see OrderPanelUpdate)
local REFONT_AT = { 0.5, 1, 2, 4, 8, 15, 30, 60, 120 }

local function BuildOrderPanel()
	if op then
		return op
	end
	local Style = ns.ForeverStyle
	local f = CreateFrame("Frame", "MidnightHelperForeverOrderPanel", UIParent, "BackdropTemplate")
	f:SetSize(OP_W, 60)
	f:SetFrameStrata("MEDIUM")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	f:SetBackdropColor(0.05, 0.05, 0.08, 0.85)
	f:SetBackdropBorderColor(0.3, 0.3, 0.35, 1)
	f:SetPoint("LEFT", UIParent, "LEFT", 30, 80)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function(self)
		if not ns.IsForeverOrderPanelLocked() then
			self:StartMoving()
		end
	end)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
	end)
	local t = Style and Style.T and Style.T() or { gold = { 1, 0.82, 0 }, text = { 1, 1, 1 } }
	-- 28 Nov 2026 (Rob's screenshot, hunter 7, via Sparring 28-11): with the game's GameFontHighlightSmall the "→" of
	-- Order now drew as empty squares. The overview's own font (ForeverStyle "text", AlegreyaSans) has it, and also
	-- "·", "—" and Cyrillic (GEMETEN in the TTF cmap, scratch glyphs.py; a Chinese sign as counter-check: not in it).
	local function fs(role, size, color, fallbackTemplate)
		if Style and Style.Text then
			return Style.Text(f, role, size, color)
		end
		local s = f:CreateFontString(nil, "OVERLAY", fallbackTemplate)
		s:SetTextColor(color[1], color[2], color[3])
		return s
	end
	f.head = fs("head2", 14, t.gold, "GameFontNormal")
	f.head:SetPoint("TOPLEFT", 10, -8)
	f.head:SetWidth(OP_W - 40)
	f.head:SetJustifyH("LEFT")
	f.body = fs("text", 13, t.text, "GameFontHighlightSmall")
	f.body:SetPoint("TOPLEFT", f.head, "BOTTOMLEFT", 0, -5)
	f.body:SetWidth(OP_W - 20)
	f.body:SetJustifyH("LEFT")
	f.body:SetSpacing(2)
	f.body:SetWordWrap(true)
	-- The cross switches the panel off (your choice, kept); the way back is said in chat and on the Keys tab.
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScale(0.7)
	close:SetScript("OnClick", function()
		ns.SetForeverOrderPanel(false)
		print("|cffffcc00Midnight Helper:|r " .. OffHint())
	end)
	-- 28 Nov 2026 (Rob: "Ik weet niet hoe ik hem vast moet zetten" → "Ja, goed idee, dat slotje erbij."): a lock next to
	-- the cross, the same setting as the Keys & macros switch and /mh order lock. Its own button, so it can still be
	-- clicked while the locked panel lets clicks through (the panel's EnableMouse goes off, the buttons' stays on).
	-- Textures GEMETEN in Forever's ManifestInterfaceData 1.60.1.71139: Interface\BUTTONS\LockButton-Locked-Up and
	-- LockButton-Unlocked-Up.
	local lock = CreateFrame("Button", nil, f)
	lock:SetSize(18, 18)
	lock:SetPoint("RIGHT", close, "LEFT", 4, 0)
	lock:EnableMouse(true)
	lock:SetScript("OnClick", function()
		local on = not ns.IsForeverOrderPanelLocked()
		ns.SetForeverOrderPanelLocked(on)
		print("|cffffcc00Midnight Helper:|r " .. ns:L(on and "FORDER_LOCKED" or "FORDER_UNLOCKED"))
	end)
	lock:SetScript("OnEnter", function(self)
		if GameTooltip then
			GameTooltip:SetOwner(self, "ANCHOR_TOP")
			GameTooltip:SetText(ns:L(ns.IsForeverOrderPanelLocked() and "FORDER_LOCK_TIP_ON" or "FORDER_LOCK_TIP_OFF"),
				1, 1, 1, 1, true)
			GameTooltip:Show()
		end
	end)
	lock:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	f.lock = lock
	if ns.MakeMidnightWindowScalable then
		ns.MakeMidnightWindowScalable(f, "MidnightHelperForeverOrderPanel") -- Shift+scroll = size; place remembered
	end
	f:Hide()
	op = f
	return f
end

--------------------------------------------------------------------------------
-- 29 Nov 2026, option B (Rob, Hunter 10 screenshot: "het is te druk, eentonig" → "Volg even je advies. Dus begin daar
-- maar mee."): the panel as an action bar instead of one block of text. Small gold headers (Keep on / Order now / When
-- needed), each spell as its icon with the key on it (the name and the sentence in the tooltip), the order as icons with
-- arrows, a situation as icon + its short question ("Enemy next to you?"), Learn and Next small and grey at the bottom.
-- The data is EarlyBlock's own (opt.data), so it says exactly what the text says. Nothing readable as keys yet → the
-- old text. Icons take the mouse only while unlocked (locked = clicks go through, as the lock promises).
--------------------------------------------------------------------------------
local OP_ICON, OP_PAD = 28, 10

local function OpTheme()
	local Style = ns.ForeverStyle
	return Style and Style.T and Style.T()
		or { gold = { 1, 0.82, 0 }, text = { 1, 1, 1 }, dim = { 0.7, 0.7, 0.7 }, fonts = {}, fallback = {} }
end

--- "Shift-R" on a 28 px icon is too wide: the action bar's own short form, "s-R".
local function ShortKey(code)
	local m, k = tostring(code or ""):match("^(%u+)%-(.+)$")
	if m then
		return m:sub(1, 1):lower() .. "-" .. k
	end
	return tostring(code or "")
end

--- Something you switch on once and that stays (stance, aura, form, aspect, tracking), by its English name.
local function KeepIsToggle(en)
	if type(en) ~= "string" then
		return false
	end
	-- Trueshot Aura is the exception: it lasts 30 minutes (DB2 SpellMisc DurationIndex 30 = 1800000 ms for 19506,
	-- 1299346, 1299348; GEMETEN, controleronde Hunter A 1 Dec 2026), so it gets "put back on when it runs out".
	return (en:find(" Stance$") or (en:find(" Aura$") and en ~= "Trueshot Aura") or en:find(" Form$") or en:find("^Aspect of ")
		or en:find("^Track ") or en == "Shadowform" or en == "Tree of Life") and true or false
end

--- A sentence without its ** gold marks (for tooltips).
local function Clean(text)
	return (tostring(text or ""):gsub("%*%*", ""))
end

--- The short question of a situation sentence ("Enemy next to you?"); the whole sentence when it has no question.
-- 1 Dec 2026 (Rob via Sparring 01-12, Warrior level 3: "No Rage yet?" alone read as "no Rage? press 1", the opposite;
-- Rob: "ja goed zo" on the fix): the question alone only when the rest of the sentence is just the spell(s) on the icons
-- and a short verb ("Enemy casting a spell? Kick (E) stops it."). When the rest says more ("one time, ... the next: take
-- turns"), the whole sentence; the label wraps, the panel grows. ks = the icons' keys (their names are taken out first).
local SITU_REST_WORDS = 4
local function ShortSitu(text, ks)
	-- 29 Nov 2026 (Fable check): no fullwidth "？" in the set. A Lua set works per byte, so its bytes BC/9F also matched
	-- the second byte of Cyrillic м and П and cut 9 of 19 ruRU labels ("Мало маны?" showed "Мало м"). No pack uses "？".
	local q = text:match("^(.-%?)")
	if not q then
		return text
	end
	local rest = text:sub(#q + 1):gsub("%b()", " ")
	for _, k in ipairs(ks or {}) do
		if type(k.name) == "string" and k.name ~= "" then
			rest = rest:gsub(k.name:gsub("%p", "%%%0"), " ")
		end
	end
	local words = 0
	for _ in rest:gmatch("[^%s%p]+") do
		words = words + 1
	end
	return words > SITU_REST_WORDS and text or q
end

--- The panel's headers for this data: Keep on, the order row, the "N or more enemies" row (nil without one). The panel
--- itself and ns.ForeverOrderInfo (the second screen) both read them here.
local function OrderHeads(data)
	-- 1 Dec 2026 (Rob via Sparring: Battle Shout under "Keep on" read as "switch on and leave on"; "ja goed zo"):
	-- stances, auras, forms, aspects and tracking stay on; any buff with a duration (Battle Shout 3 min, GEMETEN DB2
	-- 71139 SpellMisc 6673 DurationIndex 25 = 180000 ms) gets "put back on when it runs out" in the header.
	local renew = false
	for _, k in ipairs(data.keep) do
		if not KeepIsToggle(k.en) then
			renew = true
		end
	end
	local function noColon(s)
		return (Clean(s):gsub("%s*:%s*$", ""))
	end
	-- 30 Nov 2026, klus 7: with a second row the first one says "1 enemy"
	return ns:L(renew and "FORDER_H_KEEP_RENEW" or "FORDER_H_KEEP"),
		noColon(ns:L(data.seq2 and "FHOWTO_EARLY_ORDER1" or "FHOWTO_EARLY_ORDER")),
		data.seq2 and #data.seq2 > 0 and noColon(ns:L("FHOWTO_EARLY_ORDER_AOE_FMT"):format(data.seq2min or 2)) or nil
end

local function PoolFS(f, i, role, size, color)
	f.pfs = f.pfs or {}
	local s = f.pfs[i]
	if not s then
		local Style = ns.ForeverStyle
		if Style and Style.Text then
			s = Style.Text(f, role, size, color)
		else
			s = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		end
		f.pfs[i] = s
	end
	local th = OpTheme()
	if f._mhGameFont then
		if s.SetFontObject and GameFontHighlightSmall then
			s:SetFontObject(GameFontHighlightSmall)
		end
	elseif s._role ~= role or s._size ~= size then
		if ns.ForeverStyle and ns.ForeverStyle.Font and th.fonts[role] then
			ns.ForeverStyle.Font(s, th.fonts[role], size, th.fallback[role] or th.fallback.text)
		end
	end
	s._role, s._size = role, size
	s:SetTextColor(color[1], color[2], color[3])
	s:ClearAllPoints()
	s:SetJustifyH("LEFT")
	s:SetWordWrap(true)
	s:Show()
	return s
end

local function PoolIcon(f, i)
	f.pic = f.pic or {}
	local b = f.pic[i]
	if not b then
		local Style = ns.ForeverStyle
		b = Style.SpellButton(f, OP_ICON)
		-- the key, as on an action button: the game's own font with an outline (always loaded, unlike MH's own fonts)
		b.key = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		local file = b.key:GetFont()
		if file then
			b.key:SetFont(file, 10, "OUTLINE")
		end
		b.key:SetPoint("BOTTOMRIGHT", -1, 2)
		b.key:SetJustifyH("RIGHT")
		f.pic[i] = b
	end
	b:ClearAllPoints()
	b:Show()
	return b
end

local function SetIcon(b, k, body, locked)
	local Style = ns.ForeverStyle
	b.tex:SetTexture(k.tex or Style.SpellIcon(k.show or k.name)) -- k.tex: the texture of an item, see StoneLines (1 Dec 2026)
	b.tipSpell = type(k.show) == "number" and k.show or nil
	b.tipTitle = k.name
	b.tipBody = body
	b.key:SetText(k.short or ShortKey(k.code)) -- k.short: a block-D spell (LiveD), "" when it is on no key of yours
	-- 29 Nov 2026 (Rob: "wanneer ik met mijn muis op zo'n spel gaat staan, dat er een tooltip komt" — his panel was
	-- locked): locked = hover still shows the tooltip, but clicks go through (the lock's promise), where the client has
	-- SetMouseClickEnabled. Without it: no mouse when locked, as before (the lock's tooltip says so).
	if b.SetMouseClickEnabled and b.SetMouseMotionEnabled then
		b:EnableMouse(true)
		b:SetMouseMotionEnabled(true)
		b:SetMouseClickEnabled(not locked)
	else
		b:EnableMouse(not locked)
	end
end

local function HidePool(f)
	for _, b in ipairs(f.pic or {}) do
		b:Hide()
	end
	for _, s in ipairs(f.pfs or {}) do
		s:Hide()
	end
	if f.cqBtn then
		f.cqBtn:Hide()
	end
	for _, b in pairs(f.foldBtn or {}) do
		b:Hide()
	end
	for _, b in ipairs(f.roleBtn or {}) do
		b:Hide() -- 4 Dec 2026: the role buttons only in the icon look
	end
end

-- 2 Dec 2026 (Rob via Sparring 02-12: "Misschien moeten we de buffs inklapbaar maken of zoiets" → on the two options:
-- "Allebei"): (1) the "Keep on" and "When needed" headers fold (click; per character; folded shows a count), (2) Keep on
-- shows only what is NOT on you now; all on = one line. Only visual: the panel has no secure frames.
--- This character's fold state: { keep = true/nil, situ = true/nil } (ns.db.foreverOrderFold[player GUID]).
local function FoldState()
	if type(ns.db) ~= "table" then
		return {}
	end
	ns.db.foreverOrderFold = type(ns.db.foreverOrderFold) == "table" and ns.db.foreverOrderFold or {}
	local t = ns.db.foreverOrderFold
	local okN, nm = pcall(UnitName, "player")
	local legacy = (okN and type(nm) == "string" and not (issecretvalue and issecretvalue(nm)) and nm) or "?"
	local key = ns.ForeverCharKey and ns.ForeverCharKey("order panel folds", legacy, t, { copy = false }) or legacy
	t[key] = type(t[key]) == "table" and t[key] or {}
	return t[key]
end

-- 2 Dec 2026 (release check 5.16.0, A F1 + B F1, both ERNSTIG): "any temporary enchant" also counted a sharpening stone
-- or an oil, so a Rogue with only a stone saw no Instant Poison and maybe "Everything is on.". Now only the right kind.
-- Every Rogue poison's enchant id (DB2 1.60.1.71139 SpellEffect effect 360 MiscValue_0, measured by round B).
local POISON_ENCHANT = { [323] = true, [324] = true, [325] = true, [623] = true, [624] = true, [625] = true, -- Instant
	[7] = true, [8] = true, [626] = true, [627] = true, [2630] = true, [22] = true, [603] = true, -- Deadly, Crippling
	[35] = true, [23] = true, [643] = true, [703] = true, [704] = true, [705] = true, [706] = true } -- Mind-numbing, Wound

--- Weapon slot 0 (main hand) / 1 (off hand), kind "poison" or "imbue" (a Shaman weapon buff, enchantType 3): true = that
--- kind is on; false = readable and not on; nil = cannot tell (the line stays shown). Only C_Item.GetWeaponEnchantInfo
--- (Forever UI source 1.60.1.70938, see ForeverBuffs.lua): the old global cannot tell a stone from a poison.
--- That the entries carry `enchantID` is AFGELEID (another Forever addon); without it: nil, the line stays.
local function KeepWeaponHas(slotIdx, kind)
	if not (C_Item and C_Item.GetWeaponEnchantInfo) then
		return nil
	end
	local ok, r = pcall(C_Item.GetWeaponEnchantInfo, slotIdx)
	if not ok or type(r) ~= "table" then
		return nil
	end
	local list = (r.hasEnchant ~= nil or r.enchantType ~= nil) and { r } or r
	local unknown = false
	for _, e in ipairs(list) do
		if type(e) == "table" and e.hasEnchant then
			local v = (kind == "imbue") and e.enchantType or e.enchantID
			if type(v) ~= "number" or (issecretvalue and issecretvalue(v)) then
				unknown = true
			elseif (kind == "imbue" and v == 3) or (kind == "poison" and POISON_ENCHANT[v]) then
				return true
			end
		end
	end
	if unknown then
		return nil
	end
	return false
end

-- a bigger version that counts too (another player's buff is fine): the same covers as ForeverBuffs.lua DEFS
local KEEP_COVERS = { ["Power Word: Fortitude"] = { "Prayer of Fortitude" }, ["Arcane Intellect"] = { "Arcane Brilliance" },
	["Mark of the Wild"] = { "Gift of the Wild" }, ["Divine Spirit"] = { "Prayer of Spirit" },
	["Blessing of Might"] = { "Greater Blessing of Might" }, ["Blessing of Wisdom"] = { "Greater Blessing of Wisdom" },
	["Blessing of Kings"] = { "Greater Blessing of Kings" } }

--- Is this Keep on item on you now? true = yes (seen); false = not seen; nil = cannot read. Only true hides it
--- (nil = unreadable, never "absent": the ns.Aura rule, the other way round from the buff button: here showing is safe).
local function KeepIsOn(k)
	local en = k and k.en
	if type(en) ~= "string" then
		return nil
	end
	if en == "Instant Poison" then
		local mh = KeepWeaponHas(0, "poison")
		if mh ~= true then
			return mh
		end
		local okO, oh = pcall(GetInventoryItemID, "player", 17)
		if okO and oh then
			return KeepWeaponHas(1, "poison") -- "on both weapons": the off hand too (any poison counts), when you hold one
		end
		return true
	end
	if en:find(" Weapon$") then
		return KeepWeaponHas(0, "imbue")
	end
	-- a stance or form: the stance bar says which one is active
	if GetNumShapeshiftForms and GetShapeshiftFormInfo then
		local okN, n = pcall(GetNumShapeshiftForms)
		for i = 1, (okN and tonumber(n)) or 0 do
			local ok, _, active, _, sid = pcall(GetShapeshiftFormInfo, i)
			if ok and active and sid and EnglishOf(sid) == en then
				return true
			end
		end
	end
	if not (ns.Aura and ns.Aura.HasPlayerAura) then
		return nil
	end
	local unreadable = false
	local names = { en }
	for _, c in ipairs(KEEP_COVERS[en] or {}) do
		names[#names + 1] = c
	end
	for _, n in ipairs(names) do
		for _, id in ipairs((ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[n]) or {}) do
			local okA, has = pcall(ns.Aura.HasPlayerAura, id)
			if okA and has == true then
				return true
			elseif not okA or has == nil then
				unreadable = true
			end
		end
	end
	if unreadable then
		return nil
	end
	return false
end

-- 2 Dec 2026 (Rob's fight test: Battle Shout pressed in a fight, the icon stayed). On 12.x your own buffs often read as
-- nothing in a fight (Auras.lua, measured on Midnight 12 Aug / 31 Aug; AFGELEID for Forever), so KeepIsOn says "cannot
-- read" there and the line stays. Two positive sources fill that gap, never a guess about absence:
--   keepKnown[en] = the last READABLE answer (out of a fight): a buff seen on before the fight stays hidden in it, as the
--                   panel looked before (without this, the in-fight redraw brought every buff back).
--   keepCast[en]  = GetTime() of your OWN cast of that spell seen in this fight (UNIT_SPELLCAST_SUCCEEDED, readable id
--                   only): on for up to KEEP_CAST_FOR seconds. Cleared when the fight ends; then the real read decides.
local keepKnown, keepCast = {}, {}
local KEEP_CAST_FOR = 120
local keepDiag = { runs = 0, last = nil, lastWhy = "no fight redraw yet", cast = "no own cast seen in a fight yet" }

local function KeepIsOnLive(k)
	local en = k and k.en
	local r = KeepIsOn(k)
	if r ~= nil then
		if en then
			keepKnown[en] = r
		end
		return r, "read"
	end
	local now = GetTime and GetTime() or 0
	if en and keepCast[en] and now - keepCast[en] < KEEP_CAST_FOR then
		return true, "your cast in this fight"
	end
	if en and keepKnown[en] == true and InCombatLockdown and InCombatLockdown() then
		return true, "seen on before the fight"
	end
	return nil, "cannot read"
end

--- Draws data under the title; returns the panel height.
local function LayoutIcons(f, data)
	local th = OpTheme()
	local locked = ns.IsForeverOrderPanelLocked()
	local nI, nF = 0, 0
	local W = OP_W - 2 * OP_PAD
	local y = -(8 + math.max(12, f.head:GetStringHeight() or 12) + 7)
	local function fs(role, size, color)
		nF = nF + 1
		return PoolFS(f, nF, role, size, color)
	end
	local function icon()
		nI = nI + 1
		return PoolIcon(f, nI)
	end
	local function header(text)
		local s = fs("head2", 12, th.gold)
		s:SetPoint("TOPLEFT", OP_PAD, y)
		s:SetWidth(W)
		s:SetText(text)
		y = y - (math.max(12, s:GetStringHeight() or 12) + 3)
		return s
	end
	-- 2 Dec 2026 ("Allebei"): a header you can click to fold its part; folded = "+" and the count, open = "-".
	local fold = FoldState()
	f.foldBtn = f.foldBtn or {}
	local foldUsed = {}
	local function foldHeader(sec, text, shortText, n)
		local folded = fold[sec] and true or false
		local tex = folded and "|TInterface\\Buttons\\UI-PlusButton-Up:12:12|t " or "|TInterface\\Buttons\\UI-MinusButton-Up:12:12|t "
		local s = header(tex .. (folded and (shortText .. " (" .. n .. ")") or text))
		local b = f.foldBtn[sec]
		if not b then
			b = CreateFrame("Button", nil, f)
			b:SetScript("OnClick", function(self)
				local st = FoldState()
				st[self.sec] = (not st[self.sec]) and true or nil
				ns.ForeverOrderPanelRefresh()
			end)
			b:SetScript("OnEnter", function(self)
				if GameTooltip then
					GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
					GameTooltip:SetText(ns:L("FORDER_FOLD_TIP"), 1, 1, 1, 1, true)
					GameTooltip:Show()
				end
			end)
			b:SetScript("OnLeave", function()
				if GameTooltip then
					GameTooltip:Hide()
				end
			end)
			f.foldBtn[sec] = b
		end
		b.sec = sec
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", s, "TOPLEFT", 0, 0)
		b:SetPoint("BOTTOMLEFT", s, "BOTTOMLEFT", 0, 0)
		b:SetWidth(math.min(W, (s:GetStringWidth() or 60) + 4))
		-- 2 Dec 2026 (Rob, panel locked: "daar kan ik helemaal niks mee doen"): the header text stays clickable when the
		-- panel is locked too; only that narrow strip (the width of the words) catches the click, the rest of the
		-- locked panel still lets clicks through.
		b:EnableMouse(true)
		b:Show()
		foldUsed[sec] = true
		return folded
	end
	local function para(text, size, color)
		local s = fs("text", size, color)
		s:SetPoint("TOPLEFT", OP_PAD, y)
		s:SetWidth(W)
		s:SetText(text)
		y = y - (math.max(size, s:GetStringHeight() or size) + 3)
	end
	-- 4 Dec 2026: the role buttons, at the top (RoleButtonList; see ROLE_BUTTONS). Clickable when locked too, as the lock.
	f.roleBtn = f.roleBtn or {}
	local nR = 0
	if data.roleBtns then
		-- 4 Dec 2026 (Rob: "we kunnen ook de iconen gebruiken ipv tekst :)"): square icons of the panel's own icon size.
		-- Picked by you = gold edge + glow; shown automatically = white edge and the word "automatic" after the row; the
		-- others dimmed and grey. The role's name is the tooltip's first line.
		local gap = 6
		for j, rb in ipairs(data.roleBtns) do
			local b = f.roleBtn[j]
			if not b then
				b = CreateFrame("Button", nil, f, "BackdropTemplate")
				b:SetSize(OP_ICON, OP_ICON)
				b:SetBackdrop({ edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 2 })
				b.tex = b:CreateTexture(nil, "ARTWORK")
				b.tex:SetPoint("TOPLEFT", 2, -2)
				b.tex:SetPoint("BOTTOMRIGHT", -2, 2)
				b.tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
				b.glow = b:CreateTexture(nil, "OVERLAY")
				b.glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
				b.glow:SetBlendMode("ADD")
				b.glow:SetPoint("CENTER")
				b.glow:SetSize(OP_ICON * 1.9, OP_ICON * 1.9)
				b:SetScript("OnClick", function(self)
					ns.ForeverOrderRoleClick(self.roleIdx)
				end)
				b:SetScript("OnEnter", function(self)
					if GameTooltip then
						GameTooltip:SetOwner(self, "ANCHOR_TOP")
						GameTooltip:SetText(self.tipTitle or "", 1, 0.82, 0, 1, true)
						GameTooltip:AddLine(self.tipBody or "", 1, 1, 1, true)
						GameTooltip:Show()
					end
				end)
				b:SetScript("OnLeave", function()
					if GameTooltip then
						GameTooltip:Hide()
					end
				end)
				f.roleBtn[j] = b
			end
			local shown = rb.i == data.roleShown
			local mine = shown and data.roleView ~= nil
			b.roleIdx = rb.i
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", OP_PAD + (j - 1) * (OP_ICON + gap), y)
			b.tex:SetTexture(rb.icon)
			b.tex:SetDesaturated(not shown)
			b.tex:SetAlpha(shown and 1 or 0.55)
			if mine then
				b:SetBackdropBorderColor(th.gold[1], th.gold[2], th.gold[3], 1)
			elseif shown then
				b:SetBackdropBorderColor(1, 1, 1, 0.85)
			else
				b:SetBackdropBorderColor(0, 0, 0, 0.8)
			end
			b.glow:SetVertexColor(th.gold[1], th.gold[2], th.gold[3])
			b.glow:SetShown(mine)
			b.tipTitle = rb.label
			b.tipBody = ns:L(shown and (data.roleView and "FORDER_ROLE_TIP_MINE" or "FORDER_ROLE_TIP_AUTO")
				or "FORDER_ROLE_TIP_PICK") .. "\n\n" .. ns:L(data.roleToken == "DRUID" and "FORDER_ROLE_TIP_DRUID"
				or "FORDER_ROLE_TIP")
			b:EnableMouse(true)
			b:Show()
			nR = j
		end
		-- "automatic" after the row while no button is picked, so you can see that nothing is chosen
		if not data.roleView then
			local s = fs("text", 11, th.dim)
			s:SetPoint("LEFT", f.roleBtn[nR], "RIGHT", 8, 0)
			s:SetWidth(W - nR * (OP_ICON + gap))
			s:SetText(ns:L("FORDER_ROLE_AUTO_WORD"))
		end
		y = y - (OP_ICON + 6)
	end
	for j = nR + 1, #f.roleBtn do
		f.roleBtn[j]:Hide()
	end
	local keyFmt = ns:L("FHOWTO_EARLY_NEXT_KEY_FMT")
	local headKeep, headOrder, headOrder2 = OrderHeads(data)
	if #data.keep > 0 then
		-- only what is not on you now (true = seen on you; false or unreadable = shown)
		local miss = {}
		for _, k in ipairs(data.keep) do
			if KeepIsOnLive(k) ~= true then
				miss[#miss + 1] = k
			end
		end
		data.keepMissing = #miss -- for /mh order why
		local folded = foldHeader("keep", headKeep, ns:L("FORDER_H_KEEP"), #miss)
		if not folded then
			if #miss == 0 then
				para("|TInterface\\RaidFrame\\ReadyCheck-Ready:14:14|t " .. ns:L("FORDER_KEEP_ALLON"), 12, th.text)
				y = y - 3
			else
				local x = OP_PAD
				for _, k in ipairs(miss) do
					if x + OP_ICON > OP_PAD + W then
						x, y = OP_PAD, y - (OP_ICON + 4)
					end
					local b = icon()
					b:SetPoint("TOPLEFT", x, y)
					SetIcon(b, k, Clean(ns:L("FHOWTO_EARLY_KEEP_FMT"):format(keyFmt:format(k.name, k.label)
					.. KeepNoteText(k.en, data.form))), locked)
					x = x + OP_ICON + 6
				end
				y = y - (OP_ICON + 7)
			end
		else
			y = y - 3
		end
	end
	local arrow = f._mhGameFont and "->" or "→"
	local function iconRow(list)
		local x = OP_PAD
		for i, k in ipairs(list) do
			if x + OP_ICON > OP_PAD + W then
				x, y = OP_PAD, y - (OP_ICON + 4)
			end
			local b = icon()
			b:SetPoint("TOPLEFT", x, y)
			-- klus 9: the next-swing explanation lives in this icon's tooltip
			local note = data.tips and data.tips[k.en]
			SetIcon(b, k, keyFmt:format(k.name, k.label) .. (note and ("\n\n" .. Clean(note)) or ""), locked)
			x = x + OP_ICON
			if i < #list then
				local a = fs("text", 15, th.dim)
				a:SetWidth(18)
				a:SetJustifyH("CENTER")
				a:SetPoint("LEFT", b, "RIGHT", 0, 0)
				a:SetText(arrow)
				x = x + 18
			end
		end
		y = y - (OP_ICON + 4)
	end
	if #data.seq > 0 then
		header(headOrder)
		iconRow(data.seq)
		if data.auto then
			para(Clean(data.auto), 11, th.dim)
		end
		for _, n in ipairs(data.orderNotes or {}) do
			para(Clean(n), 12, th.text)
		end
		y = y - 3
	end
	if headOrder2 then
		header(headOrder2)
		iconRow(data.seq2)
		y = y - 3
	end
	if data.stats then -- 23 Dec 2026: the best stats of the shown role (OrderData)
		para(Clean(data.stats), 11, th.dim)
		y = y - 3
	end
	if #data.situ > 0 and foldHeader("situ", ns:L("FORDER_H_SITU"), ns:L("FORDER_H_SITU"), #data.situ) then
		y = y - 3
	elseif #data.situ > 0 then
		for _, s in ipairs(data.situ) do
			local clean = Clean(s.text)
			local x, last = OP_PAD, nil
			for _, k in ipairs(s.ks) do
				local b = icon()
				b:SetPoint("TOPLEFT", x, y)
				SetIcon(b, k, s.tip and (clean .. "\n\n" .. Clean(s.tip)) or clean, locked)
				x, last = x + OP_ICON + 4, b
			end
			-- 1 Dec 2026 (Rob's Priest screenshot, fix 3): the label hung centred on the icon ("LEFT" to "RIGHT"), so a
			-- label taller than the icon (3 icons + a long text = 3 lines) stuck out ABOVE the row, over the line above.
			-- Now: top-aligned with the row when taller than the icon, centred on it when shorter (as before).
			local lab = fs("text", 13, th.text)
			lab:SetWidth(OP_PAD + W - x - 2)
			lab:SetText(ShortSitu(clean, s.ks))
			local h = lab:GetStringHeight() or 0
			local dy = h < OP_ICON and math.floor((OP_ICON - h) / 2) or 0
			lab:SetPoint("TOPLEFT", (last and x + 2) or OP_PAD, y - dy)
			y = y - (math.max(OP_ICON, h) + 4)
		end
		y = y - 3
	end
	-- 30 Nov 2026: the class quest for a form you do not have yet, with its own "Show the way" (never in combat)
	if data.cq then
		para(Format(data.cq), 12, th.text)
		if data.cqGo then
			if not f.cqBtn then
				f.cqBtn = ns.ForeverStyle.Button(f, 120)
				f.cqBtn:SetScript("OnClick", function(self)
					if not InCombatLockdown() and self.go then
						pcall(self.go)
					end
				end)
			end
			f.cqBtn.go = data.cqGo
			f.cqBtn:ClearAllPoints()
			f.cqBtn:SetPoint("TOPLEFT", OP_PAD, y)
			f.cqBtn:SetLabel(ns:L("FCQ_BTN"))
			f.cqBtn:Show()
			y = y - 28
		end
	end
	if f.cqBtn and not (data.cq and data.cqGo) then
		f.cqBtn:Hide()
	end
	if data.learn then
		para(Format(data.learn), 11, th.dim)
	end
	if data.next then
		para(Format(data.next), 11, th.dim)
	end
	for i = nI + 1, #(f.pic or {}) do
		f.pic[i]:Hide()
	end
	for i = nF + 1, #(f.pfs or {}) do
		f.pfs[i]:Hide()
	end
	for sec, b in pairs(f.foldBtn or {}) do
		if not foldUsed[sec] then
			b:Hide()
		end
	end
	return math.max(40, -y + 6)
end

--- Does the panel's text really draw (the first-start font fault, see below)? In icon mode: the title and the first line.
local function PanelDrawn(f)
	if (f.head:GetStringWidth() or 0) <= 0 then
		return false
	end
	if f._mhIconMode then
		local s = f.pfs and f.pfs[1]
		return s ~= nil and (s:GetStringWidth() or 0) > 0
	end
	return (f.body:GetStringWidth() or 0) > 0
end

--- Set MH's font again on every line of the icon layout (the same cure as for title and body).
local function RefontPool(f)
	local Style, th = ns.ForeverStyle, OpTheme()
	if f._mhGameFont or not (Style and Style.Font) then
		return
	end
	for _, s in ipairs(f.pfs or {}) do
		if s._role and th.fonts[s._role] then
			Style.Font(s, th.fonts[s._role], s._size, th.fallback[s._role] or th.fallback.text)
			local t = s:GetText() or ""
			s:SetText("")
			s:SetText(t)
		end
	end
end

--- The panel's height; in icon mode this lays the icons out again (string heights can change after a refont).
local function PanelHeight(f)
	if f._mhIconMode and f._mhData then
		return LayoutIcons(f, f._mhData)
	end
	return math.max(40, (f.head:GetStringHeight() or 12) + (f.body:GetStringHeight() or 12) + 22)
end

--- What the panel says for this character now, worked out once for whoever shows it: our own panel and the second screen.
--- @return data (EarlyBlock's keys plus the role), body text or nil, why there is none, why this role
local function OrderData(token, early)
	local data = {}
	-- 4 Dec 2026: the role buttons (RoleView / RoleButtonList)
	local lvl = UnitLevel and UnitLevel("player") or 1
	local view, viewWhy = RoleView(token, lvl)
	data.roleView, data.roleToken = view, token
	local body, why = OrderPanelLines(token, early, data, view)
	-- 23 Dec 2026 (Rob via Sparring 21-12: "ja doe maar"): one line with the best stats of the role that is SHOWN, so it
	-- moves with the role buttons. No role shown (the early block, the bare class order) = no sure row = no line. Without
	-- the Stamina tie sentence: that one stays in "Do this now", this is one line.
	local r = data.roleShown and ROLES[token] and ROLES[token][data.roleShown]
	if not r then
		data.statsWhy = "no line: no role is shown (the early block or the bare class order)"
	elseif not (ns.ForeverRoleStatDef and ns.ForeverStatOrder) then
		data.statsWhy = "no line: the stat tables are not loaded"
	else
		local ok, def, from = pcall(ns.ForeverRoleStatDef, token, r.band, r.form)
		local okO, order = pcall(ns.ForeverStatOrder, ok and def or nil)
		if ok and okO and order then
			data.stats = ns:L("FORDER_STATS_FMT"):format(RoleLabel(token, data.roleShown), order)
			data.statsWhy = tostring(from)
		else
			data.statsWhy = "no line: " .. tostring((not ok and def) or (not okO and order) or "this role has no row")
		end
	end
	return data, body, why, viewWhy
end

--- 23 Dec 2026 (Rob via Sparring 21-12: "ik zou graag what to press erbij willen :)"): the same content for Twinmap's
--- second screen (ForeverTwinmap.lua), as plain rows; also when our own panel is off. Keep on is the WHOLE list here, not
--- "what you miss now": that screen stands still in a fight, and a buff that runs out there would stay hidden.
--- @return { level, title, role, auto, keepTitle, keep, orders, notes, stats, situTitle, situ, foot, text, roles, picked }
---   or nil and why. stats = the line with the best stats of the shown role, or nil. roles = the role buttons our panel has now ({ i, label, shown }, empty = none); picked = the one you chose.
---   A row = { name, spell = id, item = id, key, note }; a situ = { text, rows }; `text` only when nothing reads as keys.
function ns.ForeverOrderInfo()
	local token = PlayerToken()
	if not token then
		return nil, "no class yet"
	end
	local data, body, why, viewWhy = OrderData(token)
	if not body then
		return nil, why
	end
	local lvl = UnitLevel and UnitLevel("player") or 1
	local out = { level = lvl, title = ns:L("FORDER_TITLE_FMT"):format(lvl), roleWhy = viewWhy, auto = not data.roleView,
		role = data.roleShown and RoleLabel(token, data.roleShown) or nil, keep = {}, orders = {}, notes = {}, situ = {},
		foot = {}, roles = {}, picked = data.roleView, stats = data.stats and Clean(data.stats) or nil }
	for i, rb in ipairs(RoleButtonList(token, lvl) or {}) do
		out.roles[i] = { i = rb.i, label = rb.label, shown = rb.i == data.roleShown }
	end
	if not data.seq or #data.seq + #data.keep + #data.situ == 0 then
		out.text = Clean(body)
		return out
	end
	local function rows(list)
		local r = {}
		for i, k in ipairs(list or {}) do
			r[i] = { name = k.name, spell = type(k.show) == "number" and k.show or nil, item = k.item, key = k.label }
		end
		return r
	end
	local h1, h2
	out.keepTitle, h1, h2 = OrderHeads(data)
	out.keep = rows(data.keep)
	for i, k in ipairs(data.keep) do
		local note = Clean(KeepNoteText(k.en, data.form)):gsub("^%s+", "")
		out.keep[i].note = note ~= "" and note or nil
	end
	if #data.seq > 0 then
		out.orders[1] = { title = h1, rows = rows(data.seq) }
	end
	if h2 then
		out.orders[#out.orders + 1] = { title = h2, rows = rows(data.seq2) }
	end
	if data.auto then
		out.notes[1] = Clean(data.auto)
	end
	for _, n in ipairs(data.orderNotes or {}) do
		out.notes[#out.notes + 1] = Clean(n)
	end
	out.situTitle = ns:L("FORDER_H_SITU")
	for i, s in ipairs(data.situ) do
		out.situ[i] = { text = Clean(s.text), rows = rows(s.ks) }
	end
	for _, key in ipairs({ "cq", "learn", "next" }) do
		if data[key] then
			out.foot[#out.foot + 1] = Clean(data[key])
		end
	end
	return out
end

local function OrderPanelUpdate()
	if not ns.IS_FOREVER then
		opWhy = "Forever only"
		return
	end
	local token = PlayerToken()
	if not token then
		opWhy = "no class yet"
		return
	end
	-- 28 Nov 2026 (Fable check A2): the early block once per update (it was worked out three times).
	local mode = OrderPanelMode()
	local early = IsEarly(token)
	local on = mode
	if on == nil then
		on = early
	end
	if not on then
		opWhy = mode == false and "switched off (your choice)"
			or "automatic: off above the 'Until level' block (switch it on yourself on the Keys tab or with /mh order)"
		-- 29 Nov 2026 (Rob: "Hoe zet ik hem aan? ... ze ziet hem niet"): when the AUTOMATIC panel goes away (you passed
		-- the early levels while it was up), say once how to keep it, in chat. Not when you closed it yourself.
		if mode == nil and op and op:IsShown() and not opOffSaid then
			opOffSaid = true
			print("|cffffcc00Midnight Helper:|r " .. ns:L("FORDER_AUTO_OFF_FMT"):format(ns:L("FOV_TAB_PLAY"),
				ns:L("FORDER_BTN")))
		end
		if op then
			op:Hide()
		end
		return
	end
	local data, body, why, viewWhy = OrderData(token, early)
	data.roleBtns = RoleButtonList(token, UnitLevel and UnitLevel("player") or 1)
	opRoleWhy = ("role buttons: %s; shown role: %s (%s)"):format(
		not ns.IsForeverOrderRoleButtonsOn() and "off (your choice)"
			or (data.roleBtns and (#data.roleBtns .. " drawn") or "none (under level 10, fewer than 2 roles playable now, or not this class)"),
		tostring(data.roleShown and ROLES[token] and ROLES[token][data.roleShown] and ROLES[token][data.roleShown].title
			or "the class order (no role yet)"), viewWhy)
	if not body then
		opWhy = "on, but " .. tostring(why)
		if op then
			op:Hide()
		end
		return
	end
	local f = BuildOrderPanel()
	local locked = ns.IsForeverOrderPanelLocked()
	f:EnableMouse(not locked)
	-- 28 Nov 2026 (Fable check A3): locked = the wheel goes through too (camera zoom); Shift+scroll only when unlocked.
	if f.EnableMouseWheel then
		f:EnableMouseWheel(not locked)
	end
	if f.lock then
		f.lock:SetNormalTexture(locked and "Interface\\Buttons\\LockButton-Locked-Up"
			or "Interface\\Buttons\\LockButton-Unlocked-Up")
	end
	local lvl = UnitLevel and UnitLevel("player") or 1
	local head, text = ns:L("FORDER_TITLE_FMT"):format(lvl), Format(body) .. (data.stats and ("\n" .. Format(data.stats)) or "")
	if f._mhGameFont then
		text = text:gsub("→", "->") -- the game's font has no arrow (Rob's empty squares, 28 Nov)
	end
	if f._mhHead ~= head or f._mhText ~= text then -- only when it changed
		f._mhHead, f._mhText = head, text
		f.head:SetText(head)
		f.body:SetText(text)
	end
	-- 29 Nov 2026, option B: icons when the content is readable as keys; the text body only as the fallback.
	local iconMode = data.seq ~= nil and (#data.seq + #data.keep + #data.situ) > 0
	f._mhIconMode, f._mhData = iconMode, iconMode and data or nil
	f.body:SetShown(not iconMode)
	if iconMode then
		f._mhIconH = LayoutIcons(f, data)
	else
		HidePool(f)
	end
	f:Show()
	-- 28 Nov 2026 (5.12.0 bug, Rob: "Toen ik net inlogde op mijn karakter, kreeg ik dit scherm. Ik moet eerst reload doen
	-- voor ik het weer zie." — title and lock, an EMPTY body): the first time after a full restart, a string in MH's own
	-- font can draw nothing until its font and text are set again (ForeverStyle.lua, fontOf / RefreshFonts, 17 Nov). Since
	-- 974fcd3 the panel only set its text when it changed, so it never got that second set. Now: measure that the body
	-- really draws; if not, set font and text again and look again every second; after 5 tries use the game's own font.
	local drawn = PanelDrawn(f)
	if not drawn then
		f._mhTries = (f._mhTries or 0) + 1
		local Style = ns.ForeverStyle
		local th = Style and Style.T and Style.T()
		if f._mhTries >= 5 and not f._mhGameFont then
			f._mhGameFont = true
			if GameFontHighlightSmall and f.body.SetFontObject then
				f.body:SetFontObject(GameFontHighlightSmall)
			end
			if GameFontNormal and f.head.SetFontObject then
				f.head:SetFontObject(GameFontNormal)
			end
		elseif th and Style.Font then
			Style.Font(f.body, th.fonts.text, 13, th.fallback.text)
			Style.Font(f.head, th.fonts.head2, 14, th.fallback.head2)
		end
		f._mhHead, f._mhText = nil, nil -- the next update sets both again
		f.head:SetText("")
		f.head:SetText(head)
		f.body:SetText("")
		f.body:SetText(f._mhGameFont and text:gsub("→", "->") or text)
		RefontPool(f)
		if f._mhIconMode then
			PanelHeight(f) -- lays the icons out again (game font: PoolFS switches every line over)
		end
		drawn = PanelDrawn(f)
		if not drawn and f._mhTries < 15 and C_Timer and C_Timer.After then
			C_Timer.After(1, ns.ForeverOrderPanelRefresh)
		end
	end
	-- 28 Nov 2026, second round (Rob after a full restart with b3ae7d3: "WEER BLANCO SCHERM, NA OPNIEUW OPSTARTEN"; /mh
	-- order why said "shown": the width check saw a width while nothing was drawn). So do not trust a measurement: the
	-- first time the panel shows in a session, set font and text again BLINDLY at 0.5, 1, 2, 4, 8 and 15 s, the way the
	-- overview cures the same first-start fault (ForeverStyle.lua S.RefreshFonts) and the old 5 s look did by accident.
	if not f._mhRefontPlan and C_Timer and C_Timer.After then
		f._mhRefontPlan, f._mhRefonts = true, 0
		local Style2 = ns.ForeverStyle
		-- 30/60/120 too: Rob, with b3ae7d3, saw the empty panel fill by itself after "a while" (he looked away; seconds to
		-- minutes), AFGELEID when a later change of the text set it again.
		for _, sec in ipairs(REFONT_AT) do
			C_Timer.After(sec, function()
				local th = Style2 and Style2.T and Style2.T()
				if not f._mhGameFont and th and Style2.Font then
					Style2.Font(f.body, th.fonts.text, 13, th.fallback.text)
					Style2.Font(f.head, th.fonts.head2, 14, th.fallback.head2)
				end
				local h, b = f.head:GetText() or "", f.body:GetText() or ""
				f.head:SetText("")
				f.head:SetText(h)
				f.body:SetText("")
				f.body:SetText(b)
				RefontPool(f)
				f:SetHeight(PanelHeight(f))
				f._mhRefonts = (f._mhRefonts or 0) + 1
			end)
		end
	end
	f:SetHeight(f._mhIconMode and (f._mhIconH or 40)
		or math.max(40, (f.head:GetStringHeight() or 12) + (f.body:GetStringHeight() or 12) + 22))
	if drawn then
		f._mhTries = 0
		opWhy = ("shown (%s, %s%s)"):format(OrderPanelMode() == nil and "automatic" or "your choice",
			ns.IsForeverOrderPanelLocked() and "locked" or "can be dragged",
			f._mhGameFont and ", game font: MH's own font never drew" or "")
	else
		opWhy = ("shown, but the text draws nothing yet (MH's font not loaded after a fresh login): try %d, again in 1 s")
			:format(f._mhTries or 0)
	end
	opWhy = opWhy .. ("; font and text set again %d of %d times since login%s; body %d characters"):format(
		f._mhRefonts or 0, #REFONT_AT, f._mhGameFont and ", now the game font" or "", #(f.body:GetText() or ""))
	-- 29 Nov 2026: say which look it has (silence rule: icons vs the text fallback must be tellable apart).
	opWhy = opWhy .. (f._mhIconMode and ("; icons: %d keep, %d order, %d situations"):format(#data.keep, #data.seq,
		#data.situ) or "; text (no keys readable as icons)")
	-- 2 Dec 2026 (fold + missing only): say what the panel hid and why (silence rule)
	if f._mhIconMode then
		local fs = FoldState()
		opWhy = opWhy .. ("; keep on: %s of %d not on you (shown); folded: keep %s, when needed %s"):format(
			tostring(data.keepMissing or #data.keep), #data.keep, fs.keep and "yes" or "no", fs.situ and "yes" or "no")
		local parts = {}
		for _, k in ipairs(data.keep) do
			local on, src = KeepIsOnLive(k)
			parts[#parts + 1] = tostring(k.en) .. "=" .. (on == true and "on" or (on == false and "missing" or "unreadable"))
				.. " (" .. tostring(src) .. ")"
		end
		if #parts > 0 then
			opWhy = opWhy .. " [" .. table.concat(parts, ", ") .. "]"
		end
		-- the fight redraw (2 Dec 2026): did it run, and what did it see of your own casts
		local ago = keepDiag.last and GetTime and math.floor(GetTime() - keepDiag.last) or nil
		opWhy = opWhy .. ("; in combat now: %s; fight redraws: %d (last %s, %s); %s"):format(
			tostring(InCombatLockdown and InCombatLockdown() or false), keepDiag.runs,
			ago and (ago .. " s ago") or "never", keepDiag.lastWhy, keepDiag.cast)
	end
	local ic = f.pic and f.pic[1]
	opWhy = opWhy .. ("; tooltips while locked: %s"):format((ic and ic.SetMouseClickEnabled) and "yes"
		or "no (this client has no SetMouseClickEnabled)")
end

function ns.SetForeverOrderPanel(on)
	if type(ns.db) ~= "table" then
		return
	end
	ns.db.foreverOrderPanel = on and true or false
	pcall(OrderPanelUpdate)
end

function ns.SetForeverOrderPanelLocked(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverOrderPanelLocked = true
	else
		ns.db.foreverOrderPanelLocked = nil
	end
	pcall(OrderPanelUpdate)
end

function ns.ForeverOrderPanelRefresh()
	local ok, err = pcall(OrderPanelUpdate)
	if not ok then
		opWhy = "error: " .. tostring(err)
	end
	if ns.ForeverTwinmapOrderChanged then
		ns.ForeverTwinmapOrderChanged() -- only a flag: the second screen looks again when it is free
	end
end

--- 4 Dec 2026: a role button. The role shown by your own click, clicked again = automatic; any other = show that role.
function ns.ForeverOrderRoleClick(i)
	local token = PlayerToken()
	local lvl = UnitLevel and UnitLevel("player") or 1
	if not (token and i) then
		return
	end
	local view = RoleView(token, lvl)
	if view == i then
		SetRoleView(nil) -- (not "view == i and nil or i": that always gives i)
	else
		SetRoleView(i)
	end
	-- 21 Dec 2026: the boss guide shares this choice; the newest click wins, so a guide-only pick goes away.
	if type(ns.db) == "table" and type(ns.db.foreverGuideRole) == "table" then
		ns.db.foreverGuideRole[ViewKey()] = nil
	end
	ns.ForeverOrderPanelRefresh()
	if ns.ForeverDungeonGuideRefresh then
		pcall(ns.ForeverDungeonGuideRefresh)
	end
end

--[[
	21 Dec 2026 (Rob, 20 Dec via Sparring: "ik wil het graag ook dynamisch kunnen veranderen van rol, bij what 2 press kan
	ik al de rol kiezen."): the boss guide (ForeverDungeonGuide.lua) gets role buttons too, and BOTH screens use ONE
	choice. What to press picks a role of ROLES[token] (Bear, Cat, Holy, ...); the guide knows three roles (tank, healer,
	dps). A role of ROLES is a tank when its title says "tank", a healer when it carries healer = true, else dps.
	Store: the What to press pick (ns.db.foreverOrderView) when the class has those buttons and a matching role is
	playable now; otherwise (Warrior, or under level 10) a guide-only pick in ns.db.foreverGuideRole. Per character.
]]
local function GuideRoleOf(token, i)
	local r = ROLES[token] and ROLES[token][i]
	if not r then
		return nil
	end
	if r.healer then
		return "healer"
	end
	if type(r.title) == "string" and r.title:lower():find("tank", 1, true) then
		return "tank"
	end
	return "dps"
end

--- The guide roles your class can play, in the guide's order: { "tank", "healer", "dps" } minus what it cannot.
function ns.ForeverGuideClassRoles()
	local token = PlayerToken()
	local has = {}
	for i in ipairs(ROLES[token] or {}) do
		local g = GuideRoleOf(token, i)
		if g then
			has[g] = true
		end
	end
	local out = {}
	for _, g in ipairs({ "tank", "healer", "dps" }) do
		if has[g] then
			out[#out + 1] = g
		end
	end
	return out, token
end

--- The role you picked for the guide, or nil = automatic; plus the reason (for /mh bosses check).
function ns.ForeverGuidePickedRole()
	if not ns.IsForeverOrderRoleButtonsOn() then
		return nil, "role buttons off (Quiet helpers)"
	end
	local token = PlayerToken()
	local key = ViewKey()
	local own = type(ns.db) == "table" and type(ns.db.foreverGuideRole) == "table" and ns.db.foreverGuideRole[key]
	if own == "tank" or own == "healer" or own == "dps" then
		return own, "your button in the boss guide"
	end
	local lvl = UnitLevel and UnitLevel("player") or 1
	local view, why = RoleView(token, lvl)
	if view then
		return GuideRoleOf(token, view), "your button in What to press"
	end
	return nil, "no button picked (What to press: " .. tostring(why) .. ")"
end

--- A click on a guide role button: the role you picked, clicked again = automatic; any other = that role.
function ns.ForeverGuideRoleClick(role)
	if type(ns.db) ~= "table" or not role then
		return
	end
	local token = PlayerToken()
	local key = ViewKey()
	local lvl = UnitLevel and UnitLevel("player") or 1
	ns.db.foreverGuideRole = ns.db.foreverGuideRole or {}
	local picked = ns.ForeverGuidePickedRole()
	if picked == role then
		ns.db.foreverGuideRole[key] = nil
		SetRoleView(nil)
	else
		-- A What to press role of this kind that you can play now: the one the panel shows already when it matches,
		-- else the one of your talent direction (band), else the first. None = a guide-only pick.
		local view = RoleView(token, lvl)
		local band = ns.GetForeverDirection and ns.GetForeverDirection()
		local pick, firstJ
		if RoleButtonList(token, lvl) then
			for _, j in ipairs(ROLE_BUTTONS[token] or {}) do
				if GuideRoleOf(token, j) == role and RoleViewPlayable(token, j, lvl) then
					firstJ = firstJ or j
					if j == view or (not pick and ROLES[token][j].band == band) then
						pick = j
					end
				end
			end
		end
		pick = pick or firstJ
		if pick then
			SetRoleView(pick)
			ns.db.foreverGuideRole[key] = nil
		else
			ns.db.foreverGuideRole[key] = role
		end
	end
	ns.ForeverOrderPanelRefresh()
	if ns.ForeverDungeonGuideRefresh then
		pcall(ns.ForeverDungeonGuideRefresh)
	end
end

function ns.SetForeverOrderRoleButtons(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverOrderRoleBtns = nil
	else
		ns.db.foreverOrderRoleBtns = false
	end
	ns.ForeverOrderPanelRefresh()
end

--- /mh order [why|lock|unlock|auto]
function ns.ForeverOrderSlash(arg)
	arg = (arg or ""):lower()
	local P = "|cffffcc00Midnight Helper:|r "
	if not ns.IS_FOREVER then
		print(P .. "/mh order is for WoW: Forever.")
		return
	end
	if arg == "why" then
		ns.ForeverOrderPanelRefresh()
		local mode = OrderPanelMode()
		print(P .. ("order panel: %s (setting: %s); %s"):format(ns.IsForeverOrderPanelOn() and "on" or "off",
			mode == nil and "automatic" or (mode and "always on" or "off"), opWhy))
		print(P .. opRoleWhy)
		-- asked afresh, so it also answers when our own panel is off (Twinmap shows the same line)
		local token = PlayerToken()
		local data = token and OrderData(token)
		print(P .. ("stats line: %s [%s]"):format(data and data.stats or "none", data and data.statsWhy or "no class yet"))
		return
	elseif arg == "roles on" or arg == "roles off" then
		-- 4 Dec 2026: the role buttons, the same setting as the Keys & macros switch
		ns.SetForeverOrderRoleButtons(arg == "roles on")
		print(P .. ns:L(arg == "roles on" and "FORDER_ROLEBTN_ON" or "FORDER_ROLEBTN_OFF"))
		return
	elseif arg == "lock" or arg == "unlock" then
		ns.SetForeverOrderPanelLocked(arg == "lock")
		print(P .. ns:L(arg == "lock" and "FORDER_LOCKED" or "FORDER_UNLOCKED"))
		return
	elseif arg == "auto" then
		if type(ns.db) == "table" then
			ns.db.foreverOrderPanel = nil
		end
		ns.ForeverOrderPanelRefresh()
		print(P .. ns:L("FORDER_AUTO"))
		return
	elseif arg == "hp" then
		-- 29 Nov 2026 (Sparring, step 2 of the low-health line: "Meet eerst ... of de Forever-client UnitHealth("player")
		-- in combat gewoon laat lezen"): one reading, said in chat and kept in SavedVariables (ns.db.foreverHpProbe,
		-- newest 10) so the build chat can read it after a /reload. Run it once in a fight and once outside.
		local okH, hp = pcall(UnitHealth, "player")
		local okM, hpMax = pcall(UnitHealthMax, "player")
		local sec = issecretvalue and ((okH and issecretvalue(hp)) or (okM and issecretvalue(hpMax))) or false
		local combat = InCombatLockdown and InCombatLockdown() or false
		local pct
		if okH and okM and not sec and type(hp) == "number" and type(hpMax) == "number" and hpMax > 0 then
			pct = math.floor(hp / hpMax * 100 + 0.5)
		end
		local line = ("hp probe: in combat %s, UnitHealth %s, UnitHealthMax %s, secret %s, readable %s%s"):format(
			tostring(combat), okH and (sec and "(secret)" or tostring(hp)) or "error",
			okM and (sec and "(secret)" or tostring(hpMax)) or "error", tostring(sec), tostring(pct ~= nil),
			pct and (" = " .. pct .. "%") or "")
		print(P .. line)
		if type(ns.db) == "table" then
			ns.db.foreverHpProbe = ns.db.foreverHpProbe or {}
			table.insert(ns.db.foreverHpProbe, 1, { t = time and time() or 0, combat = combat, readable = pct ~= nil,
				secret = sec and true or false, pct = pct })
			while #ns.db.foreverHpProbe > 10 do
				table.remove(ns.db.foreverHpProbe)
			end
		end
		return
	end
	local on = not ns.IsForeverOrderPanelOn()
	ns.SetForeverOrderPanel(on)
	print(P .. (on and ns:L("FORDER_ON") or OffHint()))
end

do
	-- Every refresh of the block also refreshes the panel; plus the moment you log in (spells and keys are readable a
	-- few seconds later) and a slow 5-second look while it is shown (a key swap, a new direction, the layout).
	local prev = ns.ForeverHowToPlayRefreshDirection
	ns.ForeverHowToPlayRefreshDirection = function(...)
		if prev then
			prev(...)
		end
		ns.ForeverOrderPanelRefresh()
	end
	local pe = CreateFrame("Frame")
	pcall(pe.RegisterEvent, pe, "PLAYER_ENTERING_WORLD")
	-- 30 Nov 2026: the row follows the form you are in (RoleOrderSecs) — redraw right after a form change, out of a fight.
	pcall(pe.RegisterEvent, pe, "UPDATE_SHAPESHIFT_FORM")
	-- 1 Dec 2026: a healer's row follows alone/in a group (soloMode in EarlyBlock) — redraw when the group changes.
	pcall(pe.RegisterEvent, pe, "GROUP_ROSTER_UPDATE")
	-- 2 Dec 2026 (Keep on shows only what is missing): redraw soon after your buffs change, out of a fight (once per 0.5 s)
	local auraFrame = CreateFrame("Frame")
	if auraFrame.RegisterUnitEvent then
		pcall(auraFrame.RegisterUnitEvent, auraFrame, "UNIT_AURA", "player")
		-- your own casts (KeepIsOnLive keepCast): the positive sighting when the aura itself cannot be read in a fight
		pcall(auraFrame.RegisterUnitEvent, auraFrame, "UNIT_SPELLCAST_SUCCEEDED", "player")
	end
	pcall(auraFrame.RegisterEvent, auraFrame, "PLAYER_REGEN_ENABLED")
	local auraPending = false
	-- 2 Dec 2026 (Rob: "Battle Shout ... verdwijnt pas op het moment dat ik klaar ben met vechten. Kan dat ook dynamisch?";
	-- mee in 5.16.0): in a fight, no rebuild (no OrderPanelLines): only lay the SAME data out again, so Keep on looks at
	-- your buffs anew (KeepIsOn; unreadable = stays). Only visual: the panel has no secure frames (SpellButton = Frame).
	auraFrame:SetScript("OnEvent", function(_, event, _, _, spellID)
		if event == "PLAYER_REGEN_ENABLED" then
			wipe(keepCast) -- the fight is over: the real read decides again
			if op and op:IsShown() and C_Timer and C_Timer.After then
				C_Timer.After(0.3, ns.ForeverOrderPanelRefresh)
			end
			return
		end
		if event == "UNIT_SPELLCAST_SUCCEEDED" then
			if not (InCombatLockdown and InCombatLockdown()) then
				return -- out of a fight the aura read works (and UNIT_AURA redraws)
			end
			if spellID == nil or (issecretvalue and issecretvalue(spellID)) then
				keepDiag.cast = "own cast in a fight: spell id unreadable (secret), not used"
				return
			end
			local en = EnglishOf(spellID)
			keepDiag.cast = ("own cast in a fight: %s (%s)"):format(tostring(spellID), tostring(en))
			if not en or not KEEP_ON[en] then
				return
			end
			keepCast[en] = GetTime and GetTime() or 0
		end
		if auraPending or not (op and op:IsShown()) then
			return
		end
		if C_Timer and C_Timer.After then
			auraPending = true
			C_Timer.After(0.5, function()
				auraPending = false
				if not (op and op:IsShown()) then
					keepDiag.lastWhy = "skipped: panel not shown"
					return
				end
				if InCombatLockdown and InCombatLockdown() then
					if op._mhIconMode and op._mhData then
						local okL, h = pcall(LayoutIcons, op, op._mhData)
						if okL and type(h) == "number" then
							op._mhIconH = h
							op:SetHeight(h)
						end
						keepDiag.runs = keepDiag.runs + 1
						keepDiag.last = GetTime and GetTime() or 0
						keepDiag.lastWhy = okL and ("ran (" .. tostring(event) .. ")") or ("error: " .. tostring(h))
					else
						keepDiag.lastWhy = "skipped: panel shows text, not icons"
					end
				else
					ns.ForeverOrderPanelRefresh()
				end
			end)
		end
	end)
	pe:SetScript("OnEvent", function(_, event)
		if event == "UPDATE_SHAPESHIFT_FORM" or event == "GROUP_ROSTER_UPDATE" then
			if not (InCombatLockdown and InCombatLockdown()) and C_Timer and C_Timer.After then
				C_Timer.After(0.2, ns.ForeverOrderPanelRefresh)
			end
			return
		end
		if C_Timer and C_Timer.After then
			C_Timer.After(3, ns.ForeverOrderPanelRefresh)
		end
	end)
	if C_Timer and C_Timer.NewTicker then
		C_Timer.NewTicker(5, function()
			-- not in combat: nothing on the panel changes in a fight, and the events refresh it right after
			if op and op:IsShown() and not (InCombatLockdown and InCombatLockdown()) then
				ns.ForeverOrderPanelRefresh()
			end
		end)
	end
end
