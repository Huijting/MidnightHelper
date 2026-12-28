local _, ns = ...

--[[
	ForeverBlock_Druid.lua — the APPROVED key-block table for the Druid in WoW Forever (ForeverBlock.lua is the engine).

	Rob, 5 Nov 2026: "ja goedzo" on docs/PLAN_FOREVER_DRUID_BLOK_2026-11-05.md; placed and seen working on his level 8
	Night Elf Druid the same evening ("whoohoo het werkt"). Spells and levels: docs/FOREVER_DRUID_SPELLS_2026-11-05.md.

	Forms by bar paging, not by form index (which depends on the order forms were learned):
	  bonusbar 1 = Cat, 2 = Cat while prowling, 3 = Bear and Dire Bear. MEASURED 6 Nov 2026 in Blizzard's data
	  (SpellShapeshiftForm.BonusActionBar, wago wowf 1.60.1.70790: Cat 1, Bear 3, Dire Bear 3, Moonkin 0). Moonkin Form
	  does NOT page the bar, so in Moonkin the caster spells fire (the base guard excludes 1-3 only). Prowl on 2 is
	  AFGELEID from Rob's /mh spellbook dump (Attack on slots 73/85/97/109 = pages 7-10). To be tested at 10 and 20.
	Two additions to the approved table: War Stomp on Shift-E for a Tauren (no Shadowmeld), and `open` on R so Bear keeps
	Travel/Aquatic Form ("idem" in the table; the offline test caught the first version guarding it).
]]

if not ns.IS_FOREVER then
	return
end

ns.FOREVER_BLOCK_CLASSES = ns.FOREVER_BLOCK_CLASSES or {}

ns.FOREVER_BLOCK_CLASSES.DRUID = {
	-- 28 Dec 2026 (Rob, level 32, a photo of Ravage's tooltip: "Die komt niet op mijn balk voor"; via Sparring 28-12):
	-- prowl = the cat while prowling, BEFORE cat (the first clause that fits wins). Not "[bonusbar:2]": that Prowl is bar 2
	-- is AFGELEID and Rob's test of it was dropped. "[stealth]" does not depend on a bar number, and with 1/2 next to it a
	-- night elf's Shadowmeld out of Cat Form never counts. AFGELEID that Forever's [stealth] is true in Prowl; if it is
	-- not, the key is simply Shred, as before. MH writes what it sees in ns.db.foreverProwlSeen (ForeverBlock.lua). No
	-- `guards`: the cat state has that already, and the heal key reads only plain bonusbar states with it.
	states = {
		{ name = "bear", cond = "[bonusbar:3]", guards = true },
		{ name = "prowl", cond = "[stealth,bonusbar:1/2]" },
		{ name = "cat", cond = "[bonusbar:1/2]", guards = true },
		{ name = "swim", cond = "[swimming]" },
	},
	baseGuard = "[nobonusbar:1/2/3]",
	-- 27 Nov 2026 (Rob: in Bear Form "veel te snel geneigd om op 2 te drukken ... en dan ga ik uit beervorm" → "akkoord"):
	-- every caster spell gets the guard, also before the key's bear or cat spell is known (ForeverBlock.lua BodyRaw), so
	-- in a form it does nothing. Not guarded (open): the form keys, Travel/Aquatic Form, Nature's Grasp; `all` keys
	-- (Barkskin, Faerie Fire, the race spell) never were. Only the Druid has it; the Rogue's table is unchanged.
	formGuard = true,
	keys = {
		["1"] = { bear = "Maul", cat = "Claw", base = "Wrath" },
		["2"] = { bear = "Lacerate", cat = "Rake", base = "Moonfire" },
		["3"] = { bear = "Primal Bite", prowl = "Ravage", cat = "Shred", base = "Starfire" }, -- no Ravage yet: Shred
		-- 27 Nov 2026 (Rob via Sparring 27-11: "Ja, ik gebruik 12 keer 4 en swipe mag inderdaad op 4."; as a tank Shift-1
		-- needed two fingers): Swipe moved from Shift-1 to 4, where the bear had nothing. Here too, so the texts (How you
		-- play) say one key for every layout.
		["4"] = { bear = "Swipe", cat = "Rip", base = "Insect Swarm" },
		-- 27 Nov 2026 (Rob via Sparring 27-11: "ja ja" on "Ferocious Bite als kat van Shift-4 naar C?"): see C below.
		["5"] = { all = "Faerie Fire" },
		["SHIFT-1"] = { base = "Hurricane" },
		["SHIFT-2"] = { bear = "Demoralizing Roar", base = "Wild Growth" },
		["Q"] = { bear = "Enrage", cat = "Shifting Power", base = "Tranquility" },
		["F1"] = { base = "Innervate" },
		["SHIFT-3"] = { base = "Nature's Swiftness" },
		["SHIFT-F1"] = { base = "Swiftmend" },
		-- 2 Dec 2026 (Rob via Sparring 02-12: "We volgen even jouw advies", option A): the rez keys are open (no form
		-- guard): in Cat Form the key showed only "MH CTRL-R …" and did nothing; now one press leaves the form and rezzes.
		["F3"] = { pair = { cond = "[combat]", first = "Rebirth", second = "Revive" }, open = true },
		["E"] = { bear = "Feral Charge", cat = "Feral Charge" },
		["V"] = { bear = "Bash", cat = "Pounce", base = "Entangling Roots" },
		["SHIFT-Q"] = { base = "Hibernate" },
		["SHIFT-F"] = { bear = "Challenging Roar", base = "Soothe Animal" },
		-- 15 Dec 2026 (Rob via Sparring 15-12: dispel in Cat Form without first leaving it by hand): formDispel = in Bear or
		-- Cat Form one press leaves the form and dispels a friend under the mouse, your friendly target, or you
		-- (ForeverBlock.lua BodyRaw). Back into the form: its own key.
		["SHIFT-V"] = { base = "Remove Curse", formDispel = true },
		["SHIFT-C"] = { base = { "Abolish Poison", "Cure Poison" }, formDispel = true },
		["R"] = { cat = "Dash", swim = "Aquatic Form", base = "Travel Form", open = true },
		["SHIFT-R"] = { cat = "Prowl" },
		["F"] = { bear = "Growl", cat = "Cower" },
		["Z"] = { all = "Barkskin" },
		-- 29 Nov 2026 (Rob via Sparring 29-11, option B: "En inderdaad, de healgroep op C, optie B."): C is the heal key in
		-- every class, so the cat's Ferocious Bite moved to X (next to C, no Shift; the cat loses only Nature's Grasp there)
		-- and C in Bear and Cat Form leaves the form and casts Rejuvenation on you (formHeal, ForeverBlock.lua BodyRaw).
		["X"] = { bear = "Frenzied Regeneration", cat = "Ferocious Bite", base = "Nature's Grasp", open = true },
		["C"] = { base = "Healing Touch", formHeal = "Rejuvenation" },
		["F2"] = { base = "Regrowth" },
		["F4"] = { base = "Rejuvenation" },
		-- 23 Dec 2026 (Rob via Sparring 21-12: buffing people who walk by "werkt natuurlijk niet als ik in beer vorm ben, of
		-- in kat vorm ben, of in travel vorm ben. Kunnen we dat wel zo maken"): formBuff = with mouseover on, one press leaves
		-- the animal form and buffs the friend under the mouse; the next press with nobody there goes back into that form.
		-- Nobody under the mouse in Bear or Cat Form: nothing, as before. The value = the mouse button the macro clicks
		-- "MHBuff" with, one per key (ForeverBlock.lua FormBuffBody).
		["SHIFT-Z"] = { base = "Thorns", formBuff = "RightButton" },
		-- 30 Nov 2026 (Druid check T8, Rob: "ik volg uiteraard je advies"): Gift of the Wild (a book, Wild Berries) only
		-- in a group; alone Mark of the Wild. Before, Shift-X cast Gift of the Wild always once you had read the book.
		["SHIFT-X"] = { pair = { cond = "[group]", first = "Gift of the Wild", second = "Mark of the Wild" },
			formBuff = "LeftButton" },
		-- 26 Nov 2026 (Fable check): + Walk on Air, so a Skyborne Druid gets a race spell here too.
		["SHIFT-E"] = { all = { "Shadowmeld", "War Stomp", "Walk on Air" } },
		["CTRL-1"] = { open = true, base = { "Dire Bear Form", "Bear Form" } },
		["CTRL-2"] = { open = true, base = "Cat Form" },
		["CTRL-3"] = { open = true, base = "Moonkin Form" },
	},
	toBlockD = { "Teleport: Moonglade", "Track Humanoids", "Elune's Light" },
	-- 12 x 4 (Forever, 24 Nov 2026; /mh block style 12x4). From docs/forever/KEYBLOCK12_DRUID.md (mh-research,
	-- checked by a second helper). Rob via Sparring 24-11: "laat een agent uitzoeken welke spells logisch zijn per class".
	keys12 = {
		["1"] = { bear = "Maul", cat = "Claw", base = "Wrath", why = "main attack in every shape: Wrath, Maul as bear, Claw as cat" },
		["2"] = { bear = "Lacerate", cat = "Rake", base = "Moonfire", why = "rotation: Moonfire, Lacerate as bear, Rake as cat" },
		["3"] = { bear = "Primal Bite", prowl = "Ravage", cat = "Shred", base = "Starfire", why = "rotation: Starfire, Primal Bite as bear, Shred from behind (Ravage while you are in Prowl)" },
		["4"] = { bear = "Swipe", cat = "Rip", base = "Insect Swarm", why = "Swipe hits up to 3 nearby enemies as bear; Rip finishes as cat; Insect Swarm as caster" },
		["Q"] = { bear = "Enrage", cat = "Shifting Power", base = "Tranquility", why = "big cooldown: Tranquility, Enrage as bear, Shifting Power as cat" },
		["E"] = { bear = "Feral Charge", cat = "Feral Charge", why = "kick key: in Bear Form Feral Charge stops a cast (in Cat Form it only leaps behind the enemy); a caster druid has none" },
		["R"] = { cat = "Dash", swim = "Aquatic Form", base = "Travel Form", open = true, why = "move: Travel Form, Aquatic Form in water, Dash as cat" },
		["F"] = { bear = "Growl", cat = "Cower", base = "Rejuvenation", why = "Growl taunts as bear; as caster your instant heal Rejuvenation" },
		["Z"] = { all = "Barkskin", why = "small defensive, works in every form" },
		-- 27 Nov 2026 (Rob via Sparring 27-11: "Ik volg uiteraard je advies."): the bear's pull button without Shift
		-- (Demoralizing Roar was on Shift-2); cat and caster keep Nature's Grasp (open: it works in a form).
		-- 29 Nov 2026 (option B, see the old block's C): the cat's Ferocious Bite from C to X.
		["X"] = { bear = "Demoralizing Roar", cat = "Ferocious Bite", base = "Nature's Grasp", open = true,
			why = "Demoralizing Roar as bear (pull), Ferocious Bite finishes as cat; otherwise Nature's Grasp, roots what hits you" },
		-- 27 Nov 2026 (Rob: "ja ja" on "Ferocious Bite als kat van Shift-4 naar C?"): the cat's finisher without Shift.
		-- 29 Nov 2026 (Rob, option B): C is the heal key again; in Cat Form, and in Bear Form until Frenzied Regeneration
		-- (36), it leaves the form and casts Rejuvenation on you (formHeal).
		["C"] = { bear = "Frenzied Regeneration", base = "Healing Touch", formHeal = "Rejuvenation",
			why = "heal: Healing Touch; in Bear or Cat Form it leaves the form for Rejuvenation on you; Frenzied Regeneration as bear from 36" },
		["V"] = { bear = "Bash", cat = "Pounce", base = "Entangling Roots", why = "crowd control: Roots, Bash as bear, Pounce from Prowl" },
		["SHIFT-1"] = { base = "Hurricane", why = "AoE as caster: Hurricane (the bear's Swipe is on 4)" },
		["SHIFT-2"] = { base = "Wild Growth", why = "group heal: Wild Growth (the bear's Demoralizing Roar is on X)" },
		["SHIFT-3"] = { base = "Nature's Swiftness", why = "cooldown: next nature spell is instant, then Healing Touch (C)" },
		["SHIFT-4"] = { base = "Swiftmend", why = "Swiftmend: an instant heal on someone who has your Rejuvenation or Regrowth (the cat's Ferocious Bite is on X)" },
		-- 15 Dec 2026: formDispel (see SHIFT-V in the old block): in Cat Form one press leaves it and removes poison; the bear
		-- keeps Challenging Roar.
		["SHIFT-Q"] = { bear = "Challenging Roar", base = { "Abolish Poison", "Cure Poison" }, formDispel = true,
			why = "bear: group taunt cooldown; caster: remove poison (in Cat Form one press leaves the form for it)" },
		["SHIFT-E"] = { all = { "Shadowmeld", "War Stomp", "Walk on Air" }, why = "your race spell" },
		["SHIFT-R"] = { cat = "Prowl", base = "Soothe Animal", why = "get past enemies: Prowl as cat, Soothe Animal on a beast" },
		["SHIFT-F"] = { all = "Faerie Fire", why = "pull and weaken, next to Growl; works in almost every form" },
		["SHIFT-Z"] = { base = "Thorns", formBuff = "RightButton", -- 23 Dec 2026: see SHIFT-Z in the old block
			why = "buff that hurts what hits you: second small defensive (with mouseover on also from an animal form, on a friend under your mouse)" },
		["SHIFT-X"] = { pair = { cond = "[group]", first = "Gift of the Wild", second = "Mark of the Wild" },
			formBuff = "LeftButton",
			why = "armor and stats buff, before a fight: Gift of the Wild in a group, Mark of the Wild alone (with mouseover on also from an animal form, on a friend under your mouse)" },
		["SHIFT-C"] = { base = "Regrowth", why = "quick heal, next to Healing Touch on C" },
		["SHIFT-V"] = { base = "Hibernate", why = "second crowd control: puts a beast or dragonkin to sleep" },
		["CTRL-1"] = { open = true, base = { "Dire Bear Form", "Bear Form" }, why = "Bear Form: the same key in and out" },
		["CTRL-2"] = { open = true, base = "Cat Form", why = "Cat Form: the same key in and out" },
		["CTRL-3"] = { open = true, base = "Moonkin Form", why = "Moonkin Form: the same key in and out" },
		["CTRL-Q"] = { base = "Innervate", why = "mana cooldown, for you or another healer" },
		["CTRL-E"] = { base = "Remove Curse", formDispel = true,
			why = "remove a curse from a friend (in Bear or Cat Form one press leaves the form for it)" },
		["CTRL-R"] = { pair = { cond = "[combat]", first = "Rebirth", second = "Revive" }, open = true, -- open: see F3 above
			why = "bring a friend back: Revive, in a fight Rebirth" },
	},
}
