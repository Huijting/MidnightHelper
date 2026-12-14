local _, ns = ...

--[[
	Midnight Helper — the fixed key block (4 Oct 2026, Rob's idea; plan in docs/KEYBLOCK_PLAN.md).

	One block of 36 places, three bars of 3 x 4. Every place has the same TASK and the same KEY for
	every class and spec, so muscle memory carries over between characters: 1 is always your main
	button, E always your interrupt, Z always the small defensive.

	THIS FILE ONLY DRAWS THE PICTURE (`/mh block`). Nothing here touches a bar or a binding. Placing
	it for you ("zet neer") is step two, after Rob's Edit Mode import test (KEYBLOCK_PLAN, Techniek).

	The rules are the ones the dry run of 4 Oct measured as variant C (fcdcd4fe scratchpad
	`keyblock/sim2.lua`: 39 of 40 specs fit everything but utility), plus the bar C keys Rob chose on
	4 Oct ("ik ga helemaal op jouw expertise af"): Shift is the second of the same kind.

	The spells come from KeybindAutoMap's own classification of the LIVE spellbook (8th return of
	ns.MH_AutoMapBuild), so the block shows what this character has, under the name it has now.
]]

-- WoW binding notation, so step two can hand these straight to SetBinding.
-- 24 Nov 2026: two layouts. BLOCK_OLD is the block below (5/T/G/F1-F4). BLOCK_12 is "12 x 4" for WoW Forever only
-- (Rob via Sparring 24-11, after Bellular's Forever keybind video: "wil onze versie ook zo hebben van keybinds qua
-- knoppen"; choice 1a + 2b = Forever only, a switch, the old block stays the default). BLOCK is the live table: the
-- rest of this file reads it, and SyncLayout() refills it in place from the chosen one.
local BLOCK_OLD = {
	-- Block D (5 Oct 2026, Rob: "extra blok D, aan, links van A, vaste toetsen bedenken"): the player's OWN
	-- place on action bar 4 — toys, hearthstone, macros, whatever the block pushed aside. MH binds the keys
	-- and never fills or clears it. Alt + the same pattern as A, except Alt-Z: Blizzard's default for
	-- hiding the whole interface, so the last place is Alt-G.
	{ id = "D", own = true, slots = {
		{ key = "ALT-1", task = "KEYBLOCK_T_OWN" }, { key = "ALT-2", task = "KEYBLOCK_T_OWN" },
		{ key = "ALT-3", task = "KEYBLOCK_T_OWN" }, { key = "ALT-4", task = "KEYBLOCK_T_OWN" },
		{ key = "ALT-Q", task = "KEYBLOCK_T_OWN" }, { key = "ALT-E", task = "KEYBLOCK_T_OWN" },
		{ key = "ALT-R", task = "KEYBLOCK_T_OWN" }, { key = "ALT-F", task = "KEYBLOCK_T_OWN" },
		{ key = "ALT-X", task = "KEYBLOCK_T_OWN" }, { key = "ALT-C", task = "KEYBLOCK_T_OWN" },
		{ key = "ALT-V", task = "KEYBLOCK_T_OWN" }, { key = "ALT-G", task = "KEYBLOCK_T_OWN" },
	} },
	{ id = "A", slots = {
		{ key = "1", task = "KEYBLOCK_T_MAIN" }, { key = "2", task = "KEYBLOCK_T_ROT" },
		{ key = "3", task = "KEYBLOCK_T_ROT" }, { key = "4", task = "KEYBLOCK_T_SPENDER" },
		{ key = "SHIFT-1", task = "KEYBLOCK_T_AOE" }, { key = "SHIFT-2", task = "KEYBLOCK_T_AOE" },
		{ key = "SHIFT-3", task = "KEYBLOCK_T_CD3" }, { key = "F1", task = "KEYBLOCK_T_CD2" },
		{ key = "Z", task = "KEYBLOCK_T_DEF_SMALL" }, { key = "X", task = "KEYBLOCK_T_DEF2" },
		{ key = "C", task = "KEYBLOCK_T_DEF_BIG" }, { key = "V", task = "KEYBLOCK_T_CC" },
	} },
	{ id = "B", slots = {
		{ key = "5", task = "KEYBLOCK_T_ROT" }, { key = "Q", task = "KEYBLOCK_T_BIGCD" },
		{ key = "E", task = "KEYBLOCK_T_KICK" }, { key = "R", task = "KEYBLOCK_T_MOVE" },
		{ key = "F", task = "KEYBLOCK_T_TAUNT" }, { key = "T", task = "KEYBLOCK_T_POTION", fixed = "potion" },
		{ key = "F2", task = "KEYBLOCK_T_QHEAL" }, { key = "F4", task = "KEYBLOCK_T_RECUP" },
		{ key = "SHIFT-Q", task = "KEYBLOCK_T_CC" }, { key = "SHIFT-F", task = "KEYBLOCK_T_CC" },
		{ key = "SHIFT-R", task = "KEYBLOCK_T_MOVE2" }, { key = "SHIFT-T", task = "KEYBLOCK_T_STONE", fixed = "healthstone" },
	} },
	{ id = "C", slots = {
		{ key = "G", task = "KEYBLOCK_T_TRINKET", fixed = "trinket" }, { key = "CTRL-1", task = "KEYBLOCK_T_FORM1" },
		{ key = "CTRL-2", task = "KEYBLOCK_T_FORM2" }, { key = "CTRL-3", task = "KEYBLOCK_T_FORM3" },
		{ key = "F3", task = "KEYBLOCK_T_CD4" }, { key = "SHIFT-E", task = "KEYBLOCK_T_RACIAL" },
		{ key = "SHIFT-4", task = "KEYBLOCK_T_AOESPEND" }, { key = "SHIFT-F1", task = "KEYBLOCK_T_CD2B" },
		{ key = "SHIFT-Z", task = "KEYBLOCK_T_DEF_SMALL2" }, { key = "SHIFT-X", task = "KEYBLOCK_T_DEF2B" },
		{ key = "SHIFT-C", task = "KEYBLOCK_T_DEF_BIG2" }, { key = "SHIFT-V", task = "KEYBLOCK_T_CC" },
	} },
}

-- "12 x 4" (Forever only): the same 12 keys 1 2 3 4 / Q E R F / Z X C V on every bar; A = no modifier, B = Shift,
-- C = Ctrl, D = Alt (the player's own bar, identical to block D above, Alt-G instead of Alt-Z; Sparring 24-11:
-- "akkoord"). The tasks follow the old block (E kick, Z/X/C defensives, V crowd control, R movement); Ctrl holds forms
-- and the fixed items. Which spell goes where comes from the class tables' keys12 (docs/forever/KEYBLOCK12_*.md).
local BLOCK_12 = {
	BLOCK_OLD[1], -- block D, unchanged
	{ id = "A", slots = {
		{ key = "1", task = "KEYBLOCK_T_MAIN" }, { key = "2", task = "KEYBLOCK_T_ROT" },
		{ key = "3", task = "KEYBLOCK_T_ROT" }, { key = "4", task = "KEYBLOCK_T_SPENDER" },
		{ key = "Q", task = "KEYBLOCK_T_BIGCD" }, { key = "E", task = "KEYBLOCK_T_KICK" },
		{ key = "R", task = "KEYBLOCK_T_MOVE" }, { key = "F", task = "KEYBLOCK_T_TAUNT" },
		{ key = "Z", task = "KEYBLOCK_T_DEF_SMALL" }, { key = "X", task = "KEYBLOCK_T_DEF2" },
		{ key = "C", task = "KEYBLOCK_T_DEF_BIG" }, { key = "V", task = "KEYBLOCK_T_CC" },
	} },
	{ id = "B", slots = {
		{ key = "SHIFT-1", task = "KEYBLOCK_T_AOE" }, { key = "SHIFT-2", task = "KEYBLOCK_T_AOE" },
		{ key = "SHIFT-3", task = "KEYBLOCK_T_CD3" }, { key = "SHIFT-4", task = "KEYBLOCK_T_AOESPEND" },
		{ key = "SHIFT-Q", task = "KEYBLOCK_T_CD2" }, { key = "SHIFT-E", task = "KEYBLOCK_T_RACIAL" },
		{ key = "SHIFT-R", task = "KEYBLOCK_T_MOVE2" }, { key = "SHIFT-F", task = "KEYBLOCK_T_CC" },
		{ key = "SHIFT-Z", task = "KEYBLOCK_T_DEF_SMALL2" }, { key = "SHIFT-X", task = "KEYBLOCK_T_DEF2B" },
		{ key = "SHIFT-C", task = "KEYBLOCK_T_DEF_BIG2" }, { key = "SHIFT-V", task = "KEYBLOCK_T_CC" },
	} },
	{ id = "C", slots = {
		{ key = "CTRL-1", task = "KEYBLOCK_T_FORM1" }, { key = "CTRL-2", task = "KEYBLOCK_T_FORM2" },
		{ key = "CTRL-3", task = "KEYBLOCK_T_FORM3" }, { key = "CTRL-4", task = "KEYBLOCK_T_FORM4" },
		{ key = "CTRL-Q", task = "KEYBLOCK_T_CD2B" }, { key = "CTRL-E", task = "KEYBLOCK_T_CD4" },
		{ key = "CTRL-R", task = "KEYBLOCK_T_RECUP" }, { key = "CTRL-F", task = "KEYBLOCK_T_BANDAGE", fixed = "bandage" },
		{ key = "CTRL-Z", task = "KEYBLOCK_T_POTION", fixed = "potion" },
		{ key = "CTRL-X", task = "KEYBLOCK_T_MANAPOT", fixed = "manapotion" },
		{ key = "CTRL-C", task = "KEYBLOCK_T_STONE", fixed = "healthstone" },
		{ key = "CTRL-V", task = "KEYBLOCK_T_TRINKET", fixed = "trinket" },
	} },
}

-- 12 x 4 in MIDNIGHT (24 Nov 2026, Rob "A A A" = 2a): A, B and D as above; the Ctrl row's fixed items are the ones
-- Midnight players use: Ctrl-F combat potion, Ctrl-Z health potion, Ctrl-X second trinket, Ctrl-C healthstone,
-- Ctrl-V first trinket (bandages and mana potions are hardly used there).
local BLOCK_12R = {
	BLOCK_12[1], BLOCK_12[2], BLOCK_12[3],
	{ id = "C", slots = {
		{ key = "CTRL-1", task = "KEYBLOCK_T_FORM1" }, { key = "CTRL-2", task = "KEYBLOCK_T_FORM2" },
		{ key = "CTRL-3", task = "KEYBLOCK_T_FORM3" }, { key = "CTRL-4", task = "KEYBLOCK_T_FORM4" },
		{ key = "CTRL-Q", task = "KEYBLOCK_T_CD2B" }, { key = "CTRL-E", task = "KEYBLOCK_T_CD4" },
		{ key = "CTRL-R", task = "KEYBLOCK_T_RECUP" },
		{ key = "CTRL-F", task = "KEYBLOCK_T_COMBATPOT", fixed = "combatpotion" },
		{ key = "CTRL-Z", task = "KEYBLOCK_T_POTION", fixed = "potion" },
		{ key = "CTRL-X", task = "KEYBLOCK_T_TRINKET2", fixed = "trinket2" },
		{ key = "CTRL-C", task = "KEYBLOCK_T_STONE", fixed = "healthstone" },
		{ key = "CTRL-V", task = "KEYBLOCK_T_TRINKET", fixed = "trinket" },
	} },
}

local BLOCK = {}

--- "12x4" only in WoW Forever and only when the player chose it; everything else gets the old block.
local function LayoutName()
	local kb = ns.db and ns.db.keyBlock
	-- 24 Nov 2026: Midnight too (Rob: "En ja, ik zou dit ook graag in Midnight willen."). Before: Forever only.
	if type(kb) == "table" and kb.style == "12x4" then
		return "12x4"
	end
	return "old"
end
ns.KeyBlockLayoutName = LayoutName

local syncedTo
--- Fill BLOCK in place with the chosen layout (cheap; called before every read that matters).
local function SyncLayout()
	local name = LayoutName()
	if syncedTo == name then
		return
	end
	local src = (name == "12x4" and (ns.IS_FOREVER and BLOCK_12 or BLOCK_12R)) or BLOCK_OLD
	for i = #BLOCK, 1, -1 do
		BLOCK[i] = nil
	end
	for i, bar in ipairs(src) do
		BLOCK[i] = bar
	end
	syncedTo = name
end
SyncLayout()
ns.KEYBLOCK_LAYOUT = BLOCK

--- Which action bar each block bar goes on. Default 5, 6, 7 (4 Oct 2026, Rob: "geen idee welke
--- balknummers, kies maar"): bar 1 pages with forms and stealth, 2-4 are where most players already
--- keep their own spells, and 8 holds Rob's mouse keys (MULTIACTIONBAR7). Shown on the picture only;
--- nothing is placed yet.
local DEFAULT_BARS = { A = 5, B = 6, C = 7, D = 4 }

function ns.KeyBlockBars()
	local saved = ns.db and ns.db.keyBlock and ns.db.keyBlock.bars
	return {
		A = (saved and saved.A) or DEFAULT_BARS.A,
		B = (saved and saved.B) or DEFAULT_BARS.B,
		C = (saved and saved.C) or DEFAULT_BARS.C,
		D = (saved and saved.D) or DEFAULT_BARS.D,
	}
end

-- Where each kind of spell may go, first free place wins. Ported from sim2.lua variant C.
local ANCHOR = {
	interrupt = { "E" },
	cooldown_bar = { "Q", "F1", "SHIFT-3", "F3", "SHIFT-F1" },
	defensive_1 = { "Z", "X", "C", "SHIFT-Z", "SHIFT-X", "SHIFT-C" },
	defensive_2 = { "X", "Z", "C", "SHIFT-X", "SHIFT-Z", "SHIFT-C" },
	defensive_3 = { "C", "Z", "X", "SHIFT-C", "SHIFT-Z", "SHIFT-X" },
	defensive_4 = { "C", "Z", "X", "SHIFT-C", "SHIFT-Z", "SHIFT-X" },
	heal_quick = { "F2" },
	heal_sustain = { "F4", "F2" },
	heal_ooc = { "F2", "F3" },
	mobility = { "R", "SHIFT-R" },
	utility_primary = { "R", "SHIFT-R" },
	utility_secondary = { "F", "SHIFT-R" },
}
local ANCHOR_ORDER = { "interrupt", "taunt", "cooldown_bar", "defensive_1", "defensive_2", "defensive_3",
	"defensive_4", "heal_quick", "heal_sustain", "heal_ooc", "mobility", "utility_primary", "utility_secondary" }

local CATEGORY = {
	main_rotation = { "1", "2", "3", "5", "SHIFT-1", "SHIFT-2" },
	raid_heal = { "1", "2", "3", "5", "SHIFT-1", "SHIFT-2" },
	spender = { "4", "5", "SHIFT-4" },
	defensive = { "Z", "X", "C", "SHIFT-Z", "SHIFT-X", "SHIFT-C" },
	cooldown = { "Q", "F1", "SHIFT-3", "F3", "SHIFT-F1" },
	dispel_cc = { "V", "SHIFT-Q", "SHIFT-F", "SHIFT-V" },
	utility = { "F", "SHIFT-R" },
	racial = { "SHIFT-E" },
	taunt = { "F" },
}
local CATEGORY_ORDER = { "main_rotation", "spender", "raid_heal", "defensive", "cooldown", "dispel_cc", "racial", "utility" }

local AOE_KEYS = { "SHIFT-1", "SHIFT-2", "SHIFT-4" }
local AOE_CATS = { main_rotation = true, spender = true, raid_heal = true }

-- What did not fit goes to bar C in this order (sim2.lua FAMILY_ORDER).
local FAMILY_ORDER = { rotation = 1, interrupt = 2, defensive = 3, heal = 4, cooldown = 5, taunt = 6,
	cc = 7, movement = 8, utility = 9, other = 10 }
local OVERFLOW = { "CTRL-1", "CTRL-2", "CTRL-3", "SHIFT-V", "SHIFT-C", "SHIFT-X", "SHIFT-Z", "SHIFT-F1",
	"SHIFT-4", "F3", "SHIFT-E" }

-- 24 Nov 2026: "12 x 4" in MIDNIGHT (Rob via Sparring 24-11: "A A A" = 1a: the same roles, a second role-to-key table).
-- The same job per key as the "Why these keys?" sheet: 1-3 rotation, 4 spender, Q big cooldown, E interrupt, R
-- movement, F a helper/taunt, Z X C defensives (C the big one, or the big heal for a healer), V crowd control; Shift the
-- second of the same kind (Shift-C the quick heal); Ctrl forms, helpers and the fixed items. Only the old block's own
-- keys (5, T, G, F1-F4, Shift-T, Shift-F1) needed a new home. Forever has its own per-class tables (ForeverBlock_*.lua).
local ANCHOR12 = {
	interrupt = { "E" },
	cooldown_bar = { "Q", "SHIFT-Q", "SHIFT-3", "CTRL-Q", "CTRL-E", "CTRL-4" },
	defensive_1 = { "Z", "X", "SHIFT-Z", "SHIFT-X", "C", "SHIFT-C" },
	defensive_2 = { "X", "Z", "SHIFT-X", "SHIFT-Z", "C", "SHIFT-C" },
	defensive_3 = { "C", "Z", "X", "SHIFT-Z", "SHIFT-X", "SHIFT-C" },
	defensive_4 = { "C", "Z", "X", "SHIFT-Z", "SHIFT-X", "SHIFT-C" },
	heal_quick = { "SHIFT-C", "CTRL-R" },
	heal_sustain = { "C", "SHIFT-C" },
	heal_ooc = { "CTRL-R", "SHIFT-C" },
	mobility = { "R", "SHIFT-R" },
	utility_primary = { "R", "SHIFT-R" },
	utility_secondary = { "F", "SHIFT-R", "CTRL-4" },
}
-- A healer's heals come before the defensives, so C is the big heal and Shift-C the quick one (the sheet's rule).
local ANCHOR_ORDER12_HEAL = { "interrupt", "taunt", "cooldown_bar", "heal_sustain", "heal_quick", "defensive_1",
	"defensive_2", "defensive_3", "defensive_4", "heal_ooc", "mobility", "utility_primary", "utility_secondary" }
local CATEGORY12 = {
	main_rotation = { "1", "2", "3", "SHIFT-1", "SHIFT-2", "SHIFT-3" },
	raid_heal = { "1", "2", "3", "SHIFT-1", "SHIFT-2", "SHIFT-3" },
	spender = { "4", "SHIFT-4", "SHIFT-3" },
	defensive = { "Z", "X", "C", "SHIFT-Z", "SHIFT-X", "SHIFT-C" },
	cooldown = { "Q", "SHIFT-Q", "SHIFT-3", "CTRL-Q", "CTRL-E", "CTRL-4" },
	dispel_cc = { "V", "SHIFT-F", "SHIFT-V", "CTRL-E" },
	utility = { "F", "SHIFT-R", "CTRL-4" },
	racial = { "SHIFT-E" },
	taunt = { "F" },
}
-- No SHIFT-E (the race spell's key) and no CTRL-R (recovery / resurrect): leftovers never land on a key whose job they
-- are not (all four reviewers of 24 Nov 2026 saw overflow there); what does not fit goes to block D.
local OVERFLOW12 = { "CTRL-1", "CTRL-2", "CTRL-3", "CTRL-4", "CTRL-Q", "CTRL-E", "SHIFT-V", "SHIFT-Z",
	"SHIFT-X", "SHIFT-C", "SHIFT-3" }
-- The seven healer specs (Holy Paladin, Resto Druid, Disc, Holy Priest, Resto Shaman, Mistweaver, Preservation).
local HEALER_SPECS = { [65] = true, [105] = true, [256] = true, [257] = true, [264] = true, [270] = true, [1468] = true }

local function Family(s)
	if s.role == "interrupt" then return "interrupt" end
	if s.category == "taunt" then return "taunt" end
	if s.role == "cooldown_bar" or s.category == "cooldown" then return "cooldown" end
	if (s.role and s.role:find("^defensive")) or s.category == "defensive" then return "defensive" end
	if s.role == "heal_quick" or s.role == "heal_sustain" or s.role == "heal_ooc" then return "heal" end
	if s.role == "mobility" or s.role == "utility_primary" then return "movement" end
	if s.role == "utility_secondary" or s.category == "utility" then return "utility" end
	if s.category == "dispel_cc" then return "cc" end
	if AOE_CATS[s.category or ""] then return "rotation" end
	return "other"
end

--- "Shift+4" -> "SHIFT-4", the binding notation BLOCK uses.
local function BlockKey(bindKey)
	if type(bindKey) ~= "string" then
		return nil
	end
	local mod, base = bindKey:match("^(%a+)[%+%-](.+)$")
	if mod then
		return mod:upper() .. "-" .. base:upper()
	end
	return bindKey:upper()
end

local function IsBlockQ(s, specID)
	local q = s.blockQ
	if type(q) == "table" then
		return specID and q[specID] and true or false
	end
	return q == true
end

local function ByPriority(a, b)
	local pa, pb = tonumber(a.priority) or 99, tonumber(b.priority) or 99
	if pa ~= pb then
		return pa < pb
	end
	return (a.id or 0) < (b.id or 0)
end

--- Lay the classified spells over the block.
--- @return table occ   [blockKey] = { spell = s, why = "..." } for every filled spell place
--- @return table left  spells with no place, in family order
--- @return table trace one line per decision, for /mh block why
function ns.KeyBlockAllocate(spells, specID)
	-- 12 x 4 in Midnight: the same steps, the 12 x 4 tables (these locals shadow the old block's for this call only).
	local ANCHOR, CATEGORY, ANCHOR_ORDER, OVERFLOW = ANCHOR, CATEGORY, ANCHOR_ORDER, OVERFLOW
	if LayoutName() == "12x4" and not ns.IS_FOREVER then
		ANCHOR, CATEGORY, OVERFLOW = ANCHOR12, CATEGORY12, OVERFLOW12
		if specID and HEALER_SPECS[specID] then
			ANCHOR_ORDER = ANCHOR_ORDER12_HEAL
		end
	end
	local occ, trace, fixed, exists = {}, {}, {}, {}
	for _, bar in ipairs(BLOCK) do
		for _, slot in ipairs(bar.slots) do
			exists[slot.key] = true
			if slot.fixed then
				fixed[slot.key] = true
			end
		end
	end
	-- A key the data asks for must exist in THIS layout (24 Nov 2026: with 12 x 4 in Midnight, bindKey "5" or
	-- "Shift+F1" put a spell on a key the 12 x 4 block does not have; the old block always had them).
	local function free(k)
		return exists[k] and not occ[k] and not fixed[k]
	end
	local function try(s, keys, why)
		for _, k in ipairs(keys) do
			if free(k) then
				occ[k] = { spell = s, why = why }
				s._done = true
				trace[#trace + 1] = { key = k, id = s.id, why = why }
				return true
			end
		end
		return false
	end

	local left = {}
	local list = {}
	-- blockAs[spec].onlyD (5 Oct 2026, Rob's Resto Druid): useful but off-role on this spec (Heart of the Wild,
	-- Stampeding Roar). It never competes for A/B/C; it goes straight to the "no place" list, which Place puts
	-- on a free Alt key of block D.
	local onlyD = {}
	for _, s in ipairs(spells or {}) do
		-- blockAs (healer round, 5 Oct 2026): one classifier entry that means something else on THIS spec's
		-- block (Word of Glory: Holy's spender on 4, Prot's self-heal on F2). Only the block reads it; the
		-- v7 allocator keeps the entry's own role. A copy, so the caller's table is never changed.
		local as = type(s.blockAs) == "table" and specID and s.blockAs[specID]
		if type(as) == "table" and as.onlyD then
			onlyD[#onlyD + 1] = { id = s.id, name = s.name, role = s.role, category = s.category, priority = s.priority }
		else
			if type(as) == "table" then
				s = { id = s.id, name = s.name, role = as.role, category = as.category,
					priority = as.priority or s.priority, bindKey = as.bindKey, blockForm = s.blockForm, blockQ = s.blockQ }
			end
			list[#list + 1] = s
			s._done = nil
		end
	end
	table.sort(list, ByPriority)

	-- 0. 12 x 4 in Midnight: the reviewed exceptions per spec (KeyBlock12Exceptions.lua, ns.KEYBLOCK12_MN_EXCEPT):
	-- [specID][spell id] = a key, or "D" for block D; the English name is only a fallback, because in the game s.name is
	-- the client's LOCALISED spellbook name (KeybindAutoMap.lua). Before every other step, so the table never loses.
	local except = (LayoutName() == "12x4" and not ns.IS_FOREVER and specID and ns.KEYBLOCK12_MN_EXCEPT)
		and ns.KEYBLOCK12_MN_EXCEPT[specID]
	if except then
		for _, s in ipairs(list) do
			local want = (s.id and except[s.id]) or (s.name and except[s.name])
			if want == "D" then
				s._done = true
				onlyD[#onlyD + 1] = { id = s.id, name = s.name, role = s.role, category = s.category, priority = s.priority }
				trace[#trace + 1] = { id = s.id, why = "12x4 exception: block D" }
			elseif want and not s._done then
				try(s, { want }, "12x4 exception")
			end
		end
	end

	-- 1. Druid forms: their own three places, Ctrl-1/2/3 (KeybindRoles_Druid.lua blockForm).
	for _, s in ipairs(list) do
		if type(s.blockForm) == "number" and not s._done then
			if not try(s, { "CTRL-" .. s.blockForm }, "form " .. s.blockForm) then
				left[#left + 1] = s
				s._done = true
			end
		end
	end
	-- 2. Q: the big cooldown this spec names (blockQ), before any other cooldown can take it.
	for _, s in ipairs(list) do
		if not s._done and IsBlockQ(s, specID) then
			try(s, { "Q" }, "big cooldown (blockQ)")
		end
	end
	-- 3. Fixed roles, in the order sim2 measured.
	for _, kind in ipairs(ANCHOR_ORDER) do
		for _, s in ipairs(list) do
			local hit = (kind == "taunt") and (s.category == "taunt") or (s.role == kind)
			if hit and not s._done then
				local keys = (kind == "taunt") and CATEGORY.taunt or ANCHOR[kind]
				if not try(s, keys, "role " .. kind) then
					left[#left + 1] = s
					s._done = true
				end
			end
		end
	end
	-- 4. A spell that asks for an AoE Shift key gets it, else another AoE key.
	for _, s in ipairs(list) do
		if not s._done and AOE_CATS[s.category or ""] then
			local want = BlockKey(s.bindKey)
			local isAoe = false
			for _, k in ipairs(AOE_KEYS) do
				if k == want then
					isAoe = true
				end
			end
			if isAoe then
				local keys = { want }
				for _, k in ipairs(AOE_KEYS) do
					if k ~= want then
						keys[#keys + 1] = k
					end
				end
				if not try(s, keys, "AoE twin (" .. tostring(s.bindKey) .. ")") then
					left[#left + 1] = s
					s._done = true
				end
			end
		end
	end
	-- 5. Any other key the data asks for, if it exists in the block and is free (Shift-C, Shift-V,
	-- Shift-F1 ...). A wish for a key outside the block (Ctrl-Q) simply falls through to step 6.
	for _, s in ipairs(list) do
		if not s._done and s.bindKey and not s.blockForm then
			local want = BlockKey(s.bindKey)
			if want and free(want) then
				try(s, { want }, "asked for " .. tostring(s.bindKey))
			end
		end
	end
	-- 6. Categories.
	for _, cat in ipairs(CATEGORY_ORDER) do
		for _, s in ipairs(list) do
			if not s._done and s.category == cat then
				if not try(s, CATEGORY[cat], "category " .. cat) then
					left[#left + 1] = s
					s._done = true
				end
			end
		end
	end
	for _, s in ipairs(list) do
		if not s._done then
			left[#left + 1] = s
			s._done = true
		end
	end
	-- 7. Overflow onto the free places of bar C, most-needed family first.
	table.sort(left, function(a, b)
		local fa, fb = FAMILY_ORDER[Family(a)] or 99, FAMILY_ORDER[Family(b)] or 99
		if fa ~= fb then
			return fa < fb
		end
		return ByPriority(a, b)
	end)
	-- A class with forms keeps Ctrl-1/2/3 for its forms, also the one it does not know. Rob, 5 Oct
	-- 2026, Guardian without Moonkin Form: Ctrl 3 got Remove Corruption, so "Ctrl 3 = form 3" stopped
	-- being true. An empty form key is better than a key that means something else on this druid.
	local overflow = OVERFLOW
	local hasForms = false
	for _, s in ipairs(list) do
		if type(s.blockForm) == "number" then
			hasForms = true
		end
	end
	if hasForms then
		overflow = {}
		for _, k in ipairs(OVERFLOW) do
			if not k:find("^CTRL%-") then
				overflow[#overflow + 1] = k
			end
		end
	end
	local unplaced = {}
	for _, s in ipairs(left) do
		if not try(s, overflow, "overflow (" .. Family(s) .. ")") then
			unplaced[#unplaced + 1] = s
			trace[#trace + 1] = { id = s.id, why = "no room (" .. Family(s) .. ")" }
		end
	end
	for _, s in ipairs(onlyD) do
		unplaced[#unplaced + 1] = s
		trace[#trace + 1] = { id = s.id, why = "block D only on this spec (blockAs onlyD)" }
	end
	return occ, unplaced, trace
end

--- Name + icon as the player sees them now (follow a talent's replacement, as NameForId does).
local function SpellView(id)
	if not id then
		return "?", nil
	end
	local show = id
	if C_SpellBook and C_SpellBook.FindSpellOverrideByID then
		local ok, over = pcall(C_SpellBook.FindSpellOverrideByID, id)
		if ok and type(over) == "number" and over ~= 0 then
			show = over
		end
	end
	local name, icon
	if C_Spell and C_Spell.GetSpellInfo then
		local ok, info = pcall(C_Spell.GetSpellInfo, show)
		if ok and type(info) == "table" then
			name, icon = info.name, info.iconID
		end
		if not name and show ~= id then
			ok, info = pcall(C_Spell.GetSpellInfo, id)
			if ok and type(info) == "table" then
				name, icon = info.name, info.iconID
			end
		end
	end
	return name or tostring(id), icon, show
end

--- Readable key: "SHIFT-1" -> "Shift 1".
local function KeyLabel(k)
	local mod, base = k:match("^(%u+)%-(.+)$")
	if mod then
		return (mod == "SHIFT" and "Shift" or mod == "CTRL" and "Ctrl" or mod == "ALT" and "Alt" or mod) .. " " .. base
	end
	return k
end
ns.KeyBlockKeyLabel = KeyLabel

--- Game functions that sit on the block's keys and lose them on "Place it" (C = Character Info by default).
--- Rob, 8 Nov 2026: "moeten we mensen vertellen dat wij de C toets hebben ingepikt" → "Ja, bouw maar". Until then the
--- old binding was only remembered for Undo; the player was never told, and found out when C stopped opening his
--- character window. Read live from the client, so the name is the one his own game shows, in his language.
local function IsBarCommand(cmd)
	return cmd:match("^ACTIONBUTTON%d+$") or cmd:match("^MULTIACTIONBAR%dBUTTON%d+$")
		or cmd:match("^BONUSACTIONBUTTON%d+$") or cmd:match("^SHAPESHIFTBUTTON%d+$")
		or cmd:match("^CLICK ") -- another bar addon's button: a bar, not a game function
end

local function GameKeysTaken(rows)
	local out = {}
	if not GetBindingAction then
		return out
	end
	for _, r in ipairs(rows or {}) do
		local okB, cmd = pcall(GetBindingAction, r.key)
		if okB and type(cmd) == "string" and cmd ~= "" and cmd ~= r.command and not IsBarCommand(cmd) then
			out[#out + 1] = { key = r.key, cmd = cmd }
		end
	end
	return out
end

local function GameKeysText(list)
	local parts = {}
	for _, g in ipairs(list or {}) do
		local name = _G["BINDING_NAME_" .. g.cmd]
		parts[#parts + 1] = ("%s (%s)"):format(KeyLabel(g.key), type(name) == "string" and name or g.cmd)
	end
	return table.concat(parts, ", ")
end

--- The whole line: which keys, plus where to give one a new key. The menu words are the client's own (GlobalStrings
--- GAMEMENU_OPTIONS / SETTINGS_KEYBINDINGS_LABEL, measured 12.1.0.69933 in docs/ROLE_SWITCH_FACTS_2026-10-07.md), so
--- the path reads as the player's own menu in every language.
local function GameKeysLine(localeKey, list)
	local opt = type(_G.GAMEMENU_OPTIONS) == "string" and _G.GAMEMENU_OPTIONS or "Options"
	local kb = type(_G.SETTINGS_KEYBINDINGS_LABEL) == "string" and _G.SETTINGS_KEYBINDINGS_LABEL or "Keybindings"
	return ns:L(localeKey):format(GameKeysText(list), opt, kb)
end

local function Build()
	SyncLayout() -- 24 Nov 2026: old block or 12 x 4 (Forever), before anything reads BLOCK
	-- WoW Forever: one macro per key from the class's approved table (ForeverBlock.lua, 5 Nov 2026). nil anywhere else.
	if ns.ForeverKeyBlockBuild then
		local okF, fr = pcall(ns.ForeverKeyBlockBuild)
		if okF and fr then
			return fr
		end
	end
	if not ns.MH_AutoMapBuild then
		return nil
	end
	local ok, _map, _m, _u, class, _cc, _up, _ids, spells, specID = pcall(ns.MH_AutoMapBuild)
	if not ok or type(spells) ~= "table" or #spells == 0 then
		return nil, class
	end
	local occ, unplaced, trace = ns.KeyBlockAllocate(spells, specID)
	-- Spells this character knows that are in none of our lists also get a key: a free Alt place on block D
	-- (Rob, 5 Oct 2026, after testing three Druid specs: "moeten we dit voor elke spec gaan doen?" — no: what MH
	-- does not know goes to D by itself, and never pushes anything off A/B/C). Noise and the spells left keyless
	-- on purpose are filtered out by KeybindUnclassified first.
	local unknown = 0
	if ns.KeybindUnclassified then
		local okU, names, _, ids = pcall(ns.KeybindUnclassified)
		if okU and type(names) == "table" and type(ids) == "table" then
			for i, n in ipairs(names) do
				if ids[i] then
					unplaced[#unplaced + 1] = { id = ids[i], name = n, unknown = true }
					unknown = unknown + 1
				end
			end
		end
	end
	-- Flyouts whose spells MH does not classify (Mage Portals, Teleports): the flyout itself goes on a free Alt key of
	-- block D, not its spells one by one (Rob, 6 Oct 2026). A flyout with a classified member (Hunter Mend Pet in Pet
	-- Utility) is left alone: those spells get their own keys.
	local classified = {}
	for _, s in ipairs(spells) do
		if s.name then
			classified[s.name] = true
		end
	end
	for _, fly in ipairs(ns._mhFlyouts or {}) do
		local own = false
		local noKey = ns.KeybindNoKeyOnPurpose or {}
		for name in pairs(fly.members or {}) do
			if classified[name] or noKey[name] then
				own = true
			end
		end
		if not own and fly.flyoutID and fly.index then
			unplaced[#unplaced + 1] = { kind = "flyout", id = fly.flyoutID, book = fly.index, name = fly.name,
				members = fly.members }
		end
	end
	return { occ = occ, unplaced = unplaced, trace = trace, specID = specID, class = class, unknown = unknown }
end

--------------------------------------------------------------------------------
-- Step 2: put it on the bars (5 Oct 2026, Rob: "A1 B1 C1")
--
-- A1: extra spells keep filling free places of bar C (what the picture shows is what gets placed).
-- B1: what stands on action bars 5/6/7 may be overwritten; a dry run says what first, and undo puts
--     every slot and every key back exactly.
-- C1: MH places the trinket you wear, and a healing potion / Healthstone from your bags.
--
-- Built on what /mh apply proved on Rob's characters (ApplyLayout.lua): PickupSpell/PlaceAction for
-- spells, PickupItem for items, a per-key binding snapshot, and NEVER a macro slot — on 7 Aug 2026 a
-- macro could not be restored by its id and was lost. A slot holding anything but a spell or an item
-- is refused and reported, never overwritten.
--------------------------------------------------------------------------------

-- Rob, 5 Oct 2026: "Blok C is absoluut anders dan wat wij voorgesteld hebben … die macro's moeten dan
-- maar ergens anders komen." So a macro is no longer refused: whatever a block place holds is first MOVED
-- to a free button on another bar (PickupAction + PlaceAction, a plain drag, so a macro travels as itself
-- and its id never needs looking up), and the undo swaps it straight back. The 7 Aug loss was a macro put
-- back BY ID after its index had shifted; the swap never uses the id. Taking a macro off a bar does not
-- delete it from the macro list either.
local RESTORABLE = { spell = true, item = true, macro = true }
--- 🔴 5 Oct 2026, Carola's Balance Druid: her bar 7 was full of MOUNTS. A mount is not RESTORABLE (Undo
--- cannot re-create it by id), so every block C place holding one was refused and kept the mount: Revive,
--- Prowl, Dash, Starfall, Ursol's Vortex and Remove Corruption never landed, while the picture showed them.
--- Moving aside is a plain drag (PickupAction + PlaceAction) and works for any action -- mount, pet, toy,
--- flyout, equipment set -- and Undo swaps it back the same way. So anything moves when it gets a free
--- button; only the by-id fallback in Undo (the moved thing is no longer where we put it) needs RESTORABLE.
local function Movable(kind)
	return kind ~= nil
end
local AUTOPUSH_CVAR = "AutoPushSpellToActionBar"
-- Bars that may receive what the block pushes aside, in this order. Never bar 1 (it pages with forms and
-- stealth), never bar 8 (Rob's mouse keys), never a block bar.
local MOVE_BARS = { 4, 2, 3 } -- bar 4 is block D (own stuff) since 5 Oct 2026, so it fills first
local HEALTHSTONE_ITEM = 5512 -- "Healthstone" (Wowhead item 5512, per language read 4 Oct 2026)

--- Bar number (1-8) -> binding prefix and first action slot (shared table from ApplyLayout.lua).
local function BarInfo(n)
	local t = ns.KEYBIND_BAR_COMMANDS
	return t and t[n] or nil
end

local function Occupant(slot)
	local ok, kind, id = pcall(GetActionInfo, slot)
	if not ok then
		return "?", nil
	end
	return kind, id
end

--- Is this button Blizzard's Single-Button Assistant? It reports as the spell it suggests, so only this
--- call can tell (same check as ApplyLayout.lua SlotIsAssistant).
local function IsAssist(slot)
	if not (slot and C_ActionBar and C_ActionBar.IsAssistedCombatAction) then
		return false
	end
	local ok, v = pcall(C_ActionBar.IsAssistedCombatAction, slot)
	return (ok and v) and true or false
end

local function OccupantName(kind, id)
	if kind == "spell" then
		return (SpellView(id))
	elseif kind == "item" and C_Item and C_Item.GetItemNameByID then
		return C_Item.GetItemNameByID(id) or ("item " .. tostring(id))
	elseif kind == "macro" and GetMacroInfo then
		local ok, n = pcall(GetMacroInfo, id)
		return (ok and n) or "macro"
	elseif kind == "flyout" and GetFlyoutInfo then
		local ok, n = pcall(GetFlyoutInfo, id)
		return (ok and type(n) == "string" and n) or "flyout"
	elseif kind == "summonmount" and C_MountJournal and C_MountJournal.GetMountInfoByID then
		local ok, n = pcall(C_MountJournal.GetMountInfoByID, id)
		return (ok and type(n) == "string" and n) or "mount"
	end
	return tostring(kind)
end

local function InBags(itemID)
	local count = (C_Item and C_Item.GetItemCount) or GetItemCount
	local ok, n = pcall(count, itemID)
	return ok and type(n) == "number" and n > 0
end

--- The healing potion (or another category: combatPotion) this spec's consumables data names, first one you carry.
local function PotionInBags(category)
	local _, token = UnitClass("player")
	local idx = ns.GetSpecialization and ns.GetSpecialization()
	local spec = token and idx and ns.ConsumablesWowheadByClassSpec and ns.ConsumablesWowheadByClassSpec[token]
	local cat = spec and spec[idx] and spec[idx][category or "healingPotion"]
	if not cat then
		return nil
	end
	for _, list in ipairs({ cat.best or {}, cat.alternates or {} }) do
		for _, id in ipairs(list) do
			if InBags(id) then
				return id
			end
		end
	end
	return nil
end

--- The trinkets you can PRESS, in slot order (13, then 14). Rob, 5 Oct 2026, on TwelveInchy: G held a
--- passive trinket, which does nothing on a button, and the second trinket slot was never looked at.
--- An item with a Use: effect reports its spell via GetItemSpell; a passive one reports none. If the
--- client offers no way to ask, every equipped trinket counts (the old behaviour, both slots).
local function UsableTrinkets()
	local out = {}
	local ask = (C_Item and C_Item.GetItemSpell) or GetItemSpell
	for _, invSlot in ipairs({ 13, 14 }) do
		local id = GetInventoryItemID and GetInventoryItemID("player", invSlot)
		if id then
			local usable = true
			if ask then
				local ok, spellName, spellID = pcall(ask, id)
				usable = ok and (spellName ~= nil or spellID ~= nil)
			end
			if usable then
				out[#out + 1] = id
			end
		end
	end
	return out
end

--- What each fixed place should hold: { kind = "item", id = n } or nil plus a reason.
local function FixedWant(fixed)
	if fixed == "trinket" then
		local id = UsableTrinkets()[1]
		if id then
			return { kind = "item", id = id }
		end
		return nil, "no trinket with a Use: effect equipped"
	end
	-- 24 Nov 2026 (Midnight 12 x 4, Ctrl-X): the second trinket you can press.
	if fixed == "trinket2" then
		local id = UsableTrinkets()[2]
		if id then
			return { kind = "item", id = id }
		end
		return nil, "no second trinket with a Use: effect equipped"
	end
	if fixed == "combatpotion" then
		local id = PotionInBags("combatPotion")
		if id then
			return { kind = "item", id = id }
		end
		return nil, "no combat potion for this spec in your bags"
	end
	-- WoW Forever (24 Nov 2026): its own measured item lists (ForeverReadyBoardData.lua, wowf 71037), best first,
	-- only what your level can use. Mana potion and bandage exist only in the 12 x 4 block.
	if ns.IS_FOREVER and ns.FOREVER_CONSUMABLES then
		local listKey = ({ potion = "hpot", manapotion = "mpot", healthstone = "hs", bandage = "bandage" })[fixed]
		local list = listKey and ns.FOREVER_CONSUMABLES[listKey]
		if listKey then
			local lvl = (UnitLevel and UnitLevel("player")) or 1
			-- 12 Dec 2026: the healing potion is the biggest heal you carry, not the first of the list.
			local best = ns.ForeverBestConsumable and ns.ForeverBestConsumable(listKey, lvl, InBags)
			if best then
				return { kind = "item", id = best }
			end
			if not list or #list == 0 then
				return nil, "no measured " .. fixed .. " ids for Forever yet"
			end
			return nil, "no " .. fixed .. " in your bags that your level can use"
		end
	end
	if fixed == "potion" then
		local id = PotionInBags()
		if id then
			return { kind = "item", id = id }
		end
		return nil, "no healing potion in your bags"
	elseif fixed == "healthstone" then
		if InBags(HEALTHSTONE_ITEM) then
			return { kind = "item", id = HEALTHSTONE_ITEM }
		end
		return nil, "no Healthstone in your bags"
	end
	return nil
end

--- Which button of the bar a block place uses. MEASURED 5 Oct 2026 on Rob's bars 5/6/7 as 3 x 4
--- (Edit Mode via step 2b): the game fills a multi-row bar from the BOTTOM — buttons 1-4 are the bottom
--- row, 9-12 the top. The picture Rob approved has 1 2 3 4 on top and Z X C V at the bottom, like the
--- keyboard, so picture row 1 goes on buttons 9-12 and picture row 3 on buttons 1-4.
local function ButtonFor(i)
	local r, c = math.floor((i - 1) / 4), (i - 1) % 4
	return (2 - r) * 4 + c + 1
end

--- Spells that sit inside a flyout the block places (or that already sits on D): loose copies of them leave bar 1
--- and block D like doubles do. Filled by PlacePlan, read by WantedSpells. (Rob, 6 Oct 2026, Mage portals.)
local flyoutMemberIds = {}

--- The spells the block will hold after placing (placed or already there), with their talent overrides.
local function WantedSpells(rows)
	local wanted = {}
	for id in pairs(flyoutMemberIds) do
		wanted[id] = true
	end
	for _, r in ipairs(rows) do
		-- A Forever macro place counts the spells inside it: their loose copies leave bar 1 like any double.
		if r.want and r.want.kind == "macro" and (r.action == "place" or r.action == "keep") then
			for _, sid in ipairs(r.want.spellIds or {}) do
				wanted[sid] = true
			end
		end
		if r.want and r.want.kind == "spell" and (r.action == "place" or r.action == "keep") then
			wanted[r.want.id] = true
			if C_SpellBook and C_SpellBook.FindSpellOverrideByID then
				local okO, over = pcall(C_SpellBook.FindSpellOverrideByID, r.want.id)
				if okO and over then
					wanted[over] = true
				end
			end
		end
	end
	return wanted
end

--- The full plan: one row per block place.
--- row = { key, slot, command, want = {kind,id}|nil, action = "place"|"keep"|"refuse"|"skip", why, replaces }
local function PlacePlan()
	local res, class = Build()
	if not res then
		return nil, "no classified spells for " .. tostring(class)
	end
	local bars = ns.KeyBlockBars()
	local rows = {}
	for _, bar in ipairs(BLOCK) do
		local info = BarInfo(bars[bar.id])
		if not info then
			return nil, ("action bar %s has no binding command"):format(tostring(bars[bar.id]))
		end
		for i, slotDef in ipairs(bar.slots) do
			local btnNo = ButtonFor(i)
			local row = {
				key = slotDef.key, bar = bar.id, barNo = bars[bar.id],
				slot = info.first + btnNo - 1, command = info.prefix .. btnNo, fixed = slotDef.fixed,
			}
			local hit = res.occ[slotDef.key]
			local want, why
			if hit and hit.spell.macroName then
				-- Forever Druid: the place holds a macro, known by NAME (its index shifts when macros are added).
				-- label = the spell's client name. The macro does not exist yet when "New for your key block" asks, so
				-- GetMacroInfo found nothing and the popup said "macro -> 2" (Rob, 7 Nov 2026: "geen idee wat er geplaatst wordt").
				want = { kind = "macro", id = hit.spell.macroName, key = hit.spell.macroKey, spellIds = hit.spell.spellIds,
					label = hit.spell.name, show = hit.spell.id }
			elseif hit then
				want = { kind = "spell", id = hit.spell.id }
			elseif slotDef.fixed then
				want, why = FixedWant(slotDef.fixed)
			end
			row.want = want
			if bar.own then
				-- Block D: the player's own place. MH binds the key and leaves the button alone.
				row.want = nil
				row.action = "own"
			elseif IsAssist(row.slot) then
				-- Never move or cover the Single-Button Assistant: an addon cannot put it back
				-- (ApplyLayout.lua, 10 Aug 2026; red team 5 Oct 2026).
				row.action = "refuse"
				row.why = "holds the Single-Button Assistant"
				row.whyKey = "KEYBLOCK_REFUSE_ASSIST"
			elseif not want then
				row.action, row.why = "skip", why or "nothing for this place on this character"
				-- Rob, 5 Oct 2026 ("1 ja"): an empty place on the picture is empty on the bar too. What
				-- stands there now moves aside like anything else the block replaces.
				local kind, id = Occupant(row.slot)
				if kind and Movable(kind) then
					row.action = "clear"
					row.replaces = { kind = kind, id = id, name = (kind == "macro" and GetActionText(row.slot))
						or OccupantName(kind, id) }
				end
			else
				local kind, id = Occupant(row.slot)
				if want.kind == "macro" and kind == "macro" and GetActionText(row.slot) == want.id then
					row.action = "keep"
				elseif kind == want.kind and id == want.id then
					row.action = "keep"
				elseif kind == "spell" and want.kind == "spell" and C_SpellBook and C_SpellBook.FindSpellOverrideByID
					and id == select(2, pcall(C_SpellBook.FindSpellOverrideByID, want.id)) then
					row.action = "keep" -- the talent replacement of the same button
				elseif ns.IS_FOREVER and ns.ForeverBlockSameKey
					and ns.ForeverBlockSameKey(row.key, want, kind, id, kind == "macro" and GetActionText(row.slot) or nil) then
					-- 2 Dec 2026 (Forever, macro plan step 4): the same key in another form (an older rank, or the old
					-- "MH <key>" macro of a key that now gets the plain spell, or the other way round). Kept here and switched
					-- on the spot by ForeverBlock.lua (ns.ForeverBlockSwapInPlace), never moved aside to block D.
					row.action = "keep"
					row.foreverSwap = true
				elseif kind == nil then
					row.action = "place"
				elseif Movable(kind) then
					row.action = "place"
					row.replaces = { kind = kind, id = id, name = (kind == "macro" and GetActionText(row.slot))
						or OccupantName(kind, id) }
				else
					row.action = "refuse"
					row.why = ("holds a %s (%s) that could not be put back"):format(tostring(kind), OccupantName(kind, id))
					row.whyKey, row.whyArg = "KEYBLOCK_REFUSE_KIND_FMT", OccupantName(kind, id)
				end
			end
			rows[#rows + 1] = row
		end
	end
	-- A second trinket you can press: the first free place of bar C, in overflow order (Rob, 5 Oct 2026:
	-- "normaal hebben we twee trinkets, worden die ook allebei neergezet?"). Classes with forms keep Ctrl.
	local trinkets = UsableTrinkets()
	-- Midnight 12 x 4 has its own fixed place for the second trinket (Ctrl-X): no second copy on an overflow place.
	local fixedTrinket2 = false
	for _, bar in ipairs(BLOCK) do
		for _, s in ipairs(bar.slots) do
			if s.fixed == "trinket2" then
				fixedTrinket2 = true
			end
		end
	end
	if trinkets[2] and not fixedTrinket2 then
		local hasForms = false
		for _, o in pairs(res.occ) do
			if type(o.why) == "string" and o.why:find("^form") then
				hasForms = true
			end
		end
		local byKey = {}
		for _, r in ipairs(rows) do
			byKey[r.key] = r
		end
		for _, k in ipairs(OVERFLOW) do
			local r = byKey[k]
			if r and not r.want and not (hasForms and k:find("^CTRL%-"))
				and (r.action == "clear" or (r.action == "skip" and Occupant(r.slot) == nil)) then
				r.want = { kind = "item", id = trinkets[2] }
				r.action, r.why = "place", nil
				break
			end
		end
	end

	-- Give everything that gets replaced a free button elsewhere, so nothing leaves the bars. Block D (bar 4,
	-- the player's own) is the first place to park: what is moved aside is exactly "your own stuff".
	local isBlockBar = { [bars.A] = true, [bars.B] = true, [bars.C] = true }
	local free = {}
	for _, n in ipairs(MOVE_BARS) do
		local info = BarInfo(n)
		if info and not isBlockBar[n] then
			for b = 1, 12 do
				local slot = info.first + b - 1
				if not HasAction(slot) then
					free[#free + 1] = { slot = slot, bar = n, button = b }
				end
			end
		end
	end
	-- A spell the block itself places is not parked: it would only be a second copy on block D with a
	-- second key (Rob, 5 Oct 2026, Discipline: Flash Heal on 3 and on Alt C — "die dubbele kopieën gelijk
	-- opruimen"). It is lifted off instead; the snapshot keeps it, so Undo puts it back by id.
	local wanted = WantedSpells(rows)
	for _, r in ipairs(rows) do
		if (r.action == "place" or r.action == "clear") and r.replaces and r.replaces.kind == "spell"
			and wanted[r.replaces.id] then
			r.double = true
		end
	end
	for _, r in ipairs(rows) do
		if (r.action == "place" or r.action == "clear") and r.replaces and not r.double then
			local spot = table.remove(free, 1)
			if spot then
				r.moveTo = spot
			else
				-- No free button left: leave it alone rather than drop it (red team, 5 Oct 2026).
				r.action = "refuse"
				r.why = ("holds %s and there is no free button left on bars 2-4 to move it to"):format(
					tostring(r.replaces.name))
				r.whyKey, r.whyArg = "KEYBLOCK_REFUSE_NOROOM_FMT", tostring(r.replaces.name)
				r.replaces = nil
			end
		end
	end

	-- What found no place on A, B or C goes on a FREE Alt key of block D (Rob, 5 Oct 2026, on his Guardian:
	-- "ja, bouw het zo met blok D"). Mark of the Wild and Revive had "no room" while A/B/C still had empty
	-- places; putting them there would break "same job, same key" (5 is always a rotation button). D is the
	-- player's own bar, so only places that are empty AFTER parking are used, and a spell that already sits
	-- somewhere on D is not added again. Undo lifts it off like any placed button.
	local dInfo = BarInfo(bars.D)
	-- Probe (5 Oct 2026, Rob's Guardian: Revive did NOT land on D and the code reads fine): what this step saw
	-- and decided, in SavedVariables and as one chat line at Place. Silence must be tellable from broken.
	local probe = { dBar = bars.D, hasInfo = dInfo and true or false, unplaced = {}, freeD = {}, dRows = {},
		assigned = {}, skipped = {} }
	ns.db = ns.db or {}
	ns.db.keyBlockLeftoverProbe = probe
	for _, s in ipairs(res.unplaced or {}) do
		probe.unplaced[#probe.unplaced + 1] = tostring(s.name) .. ":" .. tostring(s.id)
	end
	res.leftoverProbe = probe
	flyoutMemberIds = {}
	for _, s in ipairs(res.unplaced or {}) do
		if s.kind == "flyout" then
			for _, mid in pairs(s.members or {}) do
				flyoutMemberIds[mid] = true
			end
		end
	end
	if dInfo and res.unplaced and #res.unplaced > 0 then
		local onD, onDFly = {}, {}
		for b = 1, 12 do
			local kind, id = Occupant(dInfo.first + b - 1)
			if kind == "spell" and id then
				onD[id] = true
			elseif kind == "flyout" and id then
				onDFly[id] = true
			end
		end
		-- A spell that is being moved aside onto D already lands there: MEASURED 5 Oct 2026 on Rob's Guardian,
		-- Mark of the Wild stood on bar 6, was parked on Alt X AND placed again as a leftover on Alt Q.
		for _, r in ipairs(rows) do
			if r.moveTo and r.moveTo.bar == bars.D and r.replaces and r.replaces.kind == "spell" and r.replaces.id then
				onD[r.replaces.id] = true
			end
		end
		local freeD = {}
		for _, spot in ipairs(free) do
			if spot.bar == bars.D then
				freeD[spot.slot] = true
			end
		end
		-- A D place holding a copy of a block spell is emptied by Place (the doubles step runs before the
		-- buttons are placed), so it counts as free too. MEASURED 5 Oct 2026 on Rob's Guardian: "free on D: 0"
		-- at planning time, and after placing D had 14 doubles removed and many empty places.
		for b = 1, 12 do
			local slot = dInfo.first + b - 1
			local kind, id = Occupant(slot)
			if kind == "spell" and id and (wanted[id] or flyoutMemberIds[id]) and not IsAssist(slot) then
				freeD[slot] = true
				onD[id] = nil -- that copy leaves; it is no reason to skip a spell
			end
		end
		for slot in pairs(freeD) do
			probe.freeD[#probe.freeD + 1] = slot
		end
		table.sort(probe.freeD)
		local dRows = {}
		for _, r in ipairs(rows) do
			if r.bar == "D" then
				probe.dRows[#probe.dRows + 1] = ("%s slot %d action %s free %s"):format(r.key, r.slot, tostring(r.action),
					tostring(freeD[r.slot] and true or false))
			end
			if r.bar == "D" and r.action == "own" and freeD[r.slot] then
				dRows[#dRows + 1] = r
			end
		end
		local n = 0
		for _, s in ipairs(res.unplaced) do
			if s.kind == "flyout" then
				if onDFly[s.id] then
					probe.skipped[#probe.skipped + 1] = tostring(s.name) .. ": flyout already on D"
				else
					n = n + 1
					local r = dRows[n]
					if not r then
						probe.skipped[#probe.skipped + 1] = tostring(s.name) .. ": no free place left on D"
						break
					end
					r.want = { kind = "flyout", id = s.id, book = s.book }
					r.action, r.leftover = "place", true
					onDFly[s.id] = true
					probe.assigned[#probe.assigned + 1] = tostring(s.name) .. " (flyout) -> " .. r.key
				end
			elseif not s.id then
				probe.skipped[#probe.skipped + 1] = tostring(s.name) .. ": no id"
			elseif onD[s.id] then
				probe.skipped[#probe.skipped + 1] = tostring(s.name) .. ": already on D"
			else
				n = n + 1
				local r = dRows[n]
				if not r then
					probe.skipped[#probe.skipped + 1] = tostring(s.name) .. ": no free place left on D"
					break
				end
				r.want = { kind = "spell", id = s.id }
				r.action, r.leftover = "place", true
				onD[s.id] = true
				probe.assigned[#probe.assigned + 1] = tostring(s.name) .. " -> " .. r.key
			end
		end
	end
	return rows, res
end
ns.KeyBlockPlanRows = PlacePlan -- 2 Dec 2026: ForeverBlock.lua switches "same key" places in place (row.foreverSwap)

local function WantName(want)
	if not want then
		return "-"
	end
	return OccupantName(want.kind, want.id)
end

--- Is the Blizzard frame of this action bar on screen? (Bars 6/7 are off for most players.)
local BAR_FRAME = { [2] = "MultiBarBottomLeft", [3] = "MultiBarBottomRight", [4] = "MultiBarRight",
	[5] = "MultiBarLeft", [6] = "MultiBar5", [7] = "MultiBar6", [8] = "MultiBar7" }
local function BarShown(n)
	local f = BAR_FRAME[n] and _G[BAR_FRAME[n]]
	if not f then
		return nil
	end
	return f:IsShown() and true or false
end

--- @return string summary for the window, and prints the detail in chat
function ns.KeyBlockPreview(quiet)
	local rows, res = PlacePlan()
	local p = "|cffffcc00Midnight Helper:|r "
	if not rows then
		if not quiet then
			print(p .. "key block: " .. tostring(res))
		end
		return ns:L("KEYBLOCK_PLACE_NOTHING")
	end
	local n = { place = 0, keep = 0, refuse = 0, skip = 0, replace = 0, clear = 0, own = 0 }
	for _, r in ipairs(rows) do
		n[r.action] = n[r.action] + 1
		if r.replaces then
			n.replace = n.replace + 1
		end
	end
	if not quiet then
		print(p .. "key block, dry run — nothing changed yet:")
		for _, r in ipairs(rows) do
			local where = ("bar %d button %d"):format(r.barNo, r.slot - BarInfo(r.barNo).first + 1)
			local line
			if r.action == "place" then
				line = ("|cff40ff40place|r %s on %s%s"):format(WantName(r.want), where,
					r.replaces and (" |cffffcc00(replaces " .. r.replaces.name .. (r.double and ", a double" or "") .. ")|r") or "")
			elseif r.action == "keep" then
				line = ("|cff9d9d9dalready there|r %s"):format(WantName(r.want))
			elseif r.action == "clear" then
				line = ("|cffffcc00made empty|r %s: %s %s"):format(where, r.replaces.name or "?",
				r.double and "is a double and goes off" or "moves aside")
			elseif r.action == "refuse" then
				line = ("|cffff8080left alone|r %s: %s"):format(where, r.why)
			else
				line = ("|cff9d9d9dfree|r (%s)"):format(r.why or "")
			end
			print(("  %-8s %s"):format(KeyLabel(r.key), line))
		end
		local bars = ns.KeyBlockBars()
		for _, id in ipairs({ "A", "B", "C" }) do
			if BarShown(bars[id]) == false then
				print(("  |cffff8080action bar %d is hidden|r — turn it on in Options > Action Bars, or the keys work on an invisible bar."):format(bars[id]))
			end
		end
	end
	local summary = ns:L("KEYBLOCK_PLACE_SUMMARY_FMT"):format(n.place, n.replace, n.keep, n.refuse, n.skip)
	-- Say which game functions lose their key, before the click (a key that silently stops opening a window
	-- looks broken from outside).
	local taken = GameKeysTaken(rows)
	if #taken > 0 then
		local line = GameKeysLine("KEYBLOCK_GAMEKEYS_FMT", taken)
		if not quiet then
			print("  |cffffaa33" .. line .. "|r")
		end
		summary = summary .. "|n|cffffaa33" .. line .. "|r"
	end
	return summary
end

--- 🔴 ONE SNAPSHOT PER CHARACTER. MidnightHelperDB is account-wide, and until 5 Oct 2026 so was the
--- snapshot: Rob logged a low-level alt with his Paladin's block placed, where "Undo" would have put the
--- Paladin's buttons back onto the alt's bars and "Place it" refused because "already placed".
--- The one snapshot from before this fix has no owner; it is claimed by the character whose bars prove
--- it: a macro the snapshot moved aside still sits, by name, on the button it was moved to.
--- 🔴 PER CHARACTER AND SPEC (5 Oct 2026). Action bars belong to a spec: MEASURED on Rob's Paladin the
--- same evening — Prot had the block on its bars while Holy's bars were still his old ones. Keyed on the
--- character alone, Prot's window said "Update" with Holy's snapshot, and Undo there would have put
--- Holy's old buttons onto Prot's bars.
local function MyGUID()
	return UnitGUID and UnitGUID("player") or "?"
end

local function MyKey()
	local spec = "?"
	if ns.GetSpecialization and ns.GetSpecializationInfo then
		local ok, id = pcall(ns.GetSpecializationInfo, ns.GetSpecialization())
		if ok and id then
			spec = tostring(id)
		end
	end
	return MyGUID() .. ":" .. spec
end

--- Do this character's bars prove the snapshot is theirs? EVERY thing it moved aside must still sit on the
--- button it was moved to: a spell by id, an item by id, a macro by name.
--- ⚠️ MEASURED 5 Oct 2026: the first version accepted ONE matching macro name, and Rob's level-11 Hunter
--- claimed his Paladin's snapshot (a macro of the same name on the same button, account-wide macros).
local function ProvesMine(snap)
	local checked = 0
	for _, s in ipairs(snap.slots or {}) do
		if s.movedTo then
			local kind, id = Occupant(s.movedTo)
			if kind ~= s.kind then
				return false
			end
			if kind == "macro" then
				if GetActionText(s.movedTo) ~= s.name then
					return false
				end
			elseif id ~= s.id then
				return false
			end
			checked = checked + 1
		end
	end
	return checked > 0
end

local function GetSnap()
	local db = ns.db
	if not db then
		return nil
	end
	db.keyBlockSnapshots = db.keyBlockSnapshots or {}
	local mine = db.keyBlockSnapshots[MyKey()]
	-- Made on this character (owner stamped): trust it. Claimed from the old shared slot: prove it again,
	-- and hand it back unowned if this character's bars do not.
	if mine and mine.owner == MyKey() then
		return mine
	end
	if mine then
		if ProvesMine(mine) then
			mine.owner = MyKey()
			return mine
		end
		db.keyBlockSnapshots[MyKey()] = nil
		db.keyBlockSnapshot = db.keyBlockSnapshot or mine
	end
	-- A snapshot keyed by the character alone (before the spec was part of the key): it belongs to the
	-- spec whose bars prove it, and moves under that spec's key.
	local byChar = db.keyBlockSnapshots[MyGUID()]
	if byChar and ProvesMine(byChar) then
		byChar.owner = MyKey()
		db.keyBlockSnapshots[MyKey()] = byChar
		db.keyBlockSnapshots[MyGUID()] = nil
		return byChar
	end
	local old = db.keyBlockSnapshot
	if old and ProvesMine(old) then
		old.owner = MyKey()
		db.keyBlockSnapshots[MyKey()] = old
		db.keyBlockSnapshot = nil
		return old
	end
	return nil
end

local function SetSnap(v)
	ns.db = ns.db or {}
	ns.db.keyBlockSnapshots = ns.db.keyBlockSnapshots or {}
	if v then
		v.owner = MyKey()
	end
	ns.db.keyBlockSnapshots[MyKey()] = v
end

--- True when the block is placed on this character + spec's bars (there is an undo snapshot).
function ns.KeyBlockIsPlaced()
	return GetSnap() ~= nil
end

--- Keys of the OTHER layout that still press a block bar's button. 24 Nov 2026, Rob's Warlock after "/mh block style
--- 12x4" + place: the block bars still showed 5, T, G, F1-F4, Shift-T and Shift-F1 (Sparring 24-11, two screenshots).
--- Placing only bound the chosen layout's keys; the old block's keys (account-wide bindings, set by an earlier place,
--- maybe on another character, so this character's undo never had them) kept pointing at the same buttons, and a
--- button shows the first key bound to it. Place now frees these (and records them, so undo puts them back).
--- @return list of { key, was }
local function StaleBlockKeys()
	SyncLayout()
	local mine = {}
	for _, bar in ipairs(BLOCK) do
		for _, s in ipairs(bar.slots) do
			mine[s.key] = true
		end
	end
	local prefixes = {}
	local bars = ns.KeyBlockBars()
	for _, id in ipairs({ "A", "B", "C", "D" }) do
		local info = BarInfo(bars[id])
		if info and info.prefix then
			prefixes[#prefixes + 1] = info.prefix
		end
	end
	local out, seen = {}, {}
	for _, layout in ipairs({ BLOCK_OLD, BLOCK_12 }) do
		for _, bar in ipairs(layout) do
			for _, s in ipairs(bar.slots) do
				local k = s.key
				if not mine[k] and not seen[k] then
					seen[k] = true
					local cmd = GetBindingAction and GetBindingAction(k)
					if type(cmd) == "string" and cmd ~= "" then
						for _, pre in ipairs(prefixes) do
							if cmd:sub(1, #pre) == pre then
								out[#out + 1] = { key = k, was = cmd }
								break
							end
						end
					end
				end
			end
		end
	end
	return out
end
ns.KeyBlockStaleKeys = StaleBlockKeys -- /mh block why and the offline check

--- Do it. Snapshot first; one undo puts back every slot and key we touched.
function ns.KeyBlockPlace()
	local p = "|cffffcc00Midnight Helper:|r "
	if InCombatLockdown and InCombatLockdown() then
		print(p .. "not in combat.")
		return false
	end
	local rows, res = PlacePlan()
	if not rows then
		print(p .. "key block: " .. tostring(res))
		return false
	end
	ns.db = ns.db or {}
	if GetSnap() then
		print(p .. "the key block is already placed. |cffffffff/mh block undo|r first, then place again.")
		return false
	end
	local snap = { slots = {}, binds = {}, at = time and time() or nil }
	-- Snapshot everything we are about to touch, before touching anything.
	for _, r in ipairs(rows) do
		if r.action == "place" or r.action == "clear" then
			local kind, id = Occupant(r.slot)
			snap.slots[#snap.slots + 1] = { slot = r.slot, kind = kind, id = id,
				name = r.replaces and r.replaces.name, movedTo = r.moveTo and r.moveTo.slot }
		end
		-- EVERY block key goes to its own place, also an empty one (Rob's Hunter, 5 Oct 2026: Shift Z/X/C/V
		-- still pressed old buttons on bars 3 and 4, because only filled places were bound). An empty
		-- place's key now does nothing until something lands there — the same key, the same place.
		-- set = what MH puts on the key (8 Dec 2026): undo only puts `was` back while the key still holds `set`.
		snap.binds[#snap.binds + 1] = { key = r.key, was = GetBindingAction and GetBindingAction(r.key) or "", set = r.command }
	end
	-- Which game functions lose their key (shown in the window while placed, and once in chat below).
	snap.gameKeys = GameKeysTaken(rows)
	-- 24 Nov 2026: keys of the other layout that still press a block button are freed, and recorded like every other
	-- key, so undo binds them back exactly as they were.
	local stale = StaleBlockKeys()
	for _, s in ipairs(stale) do
		snap.binds[#snap.binds + 1] = { key = s.key, was = s.was, set = "" }
	end
	snap.staleFreed = #stale
	-- 24 Nov 2026 (Rob: "advies a"): which layout this character's bars now hold. Keys are account-wide, bars are not;
	-- a character placed with the other layout gets a warning at login. A snapshot without this field is the old block.
	snap.layout = LayoutName()
	SetSnap(snap)

	-- Rob, 5 Oct 2026 ("ik volg het advies"): with the block placed, Blizzard stops pushing new spells onto
	-- bar 1 — MH's own question puts them on the block. The old value is kept and Undo puts it back.
	-- CVar name MEASURED by mh-research (Blizzard forums: "/console AutoPushSpellToActionBar 0").
	if C_CVar and C_CVar.GetCVar then
		local okV, v = pcall(C_CVar.GetCVar, AUTOPUSH_CVAR)
		if okV and v ~= nil then
			snap.autoPush = v
			pcall(C_CVar.SetCVar, AUTOPUSH_CVAR, "0")
		end
	end

	-- And the doubles leave bar 1 (buttons 1-12 only — never the form/stealth pages, never the Single-
	-- Button Assistant, spells only; red team 5 Oct 2026). Each is recorded, so Undo puts it back.
	-- 5 Oct 2026 (Rob: "die dubbele kopieën gelijk opruimen"): the same for block D's bar, the player's own
	-- bar 4, so a block spell has one key. Spells only; items and macros stay.
	local wanted = WantedSpells(rows)
	local doubleSlots = {}
	for slot = 1, 12 do
		doubleSlots[#doubleSlots + 1] = slot
	end
	local dInfo = BarInfo(ns.KeyBlockBars().D)
	if dInfo then
		for b = 1, 12 do
			doubleSlots[#doubleSlots + 1] = dInfo.first + b - 1
		end
	end
	local doubles = 0
	for _, slot in ipairs(doubleSlots) do
		local kind, id = Occupant(slot)
		if kind == "spell" and wanted[id] and not IsAssist(slot) then
			pcall(function()
				ClearCursor()
				PickupAction(slot)
				ClearCursor()
			end)
			pcall(ClearCursor)
			if Occupant(slot) == nil then
				snap.slots[#snap.slots + 1] = { slot = slot, kind = "spell", id = id, name = OccupantName("spell", id) }
				doubles = doubles + 1
			end
		end
	end
	snap.bar1Doubles = doubles

	local placed, bound, failed, moved = 0, 0, {}, 0
	-- A Forever macro that is already on its place still gets today's text (new spells, new ranks).
	for _, r in ipairs(rows) do
		if r.action == "keep" and r.want and r.want.kind == "macro" and ns.ForeverEnsureMacro then
			pcall(ns.ForeverEnsureMacro, r.want.key)
		end
	end
	for _, r in ipairs(rows) do
		-- An empty place: move what is there aside (or, with no free button left, just lift it off;
		-- the undo then puts it back by kind).
		if r.action == "clear" then
			pcall(function()
				ClearCursor()
				PickupAction(r.slot)
				if r.moveTo then
					PlaceAction(r.moveTo.slot)
				end
				ClearCursor()
			end)
			pcall(ClearCursor)
			if r.moveTo and HasAction(r.moveTo.slot) then
				moved = moved + 1
			end
		end
		if r.action == "place" then
			-- Move what is there now to its free button first: a plain drag, so a macro stays itself.
			if r.moveTo then
				pcall(function()
					ClearCursor()
					PickupAction(r.slot)
					PlaceAction(r.moveTo.slot)
					ClearCursor()
				end)
				pcall(ClearCursor)
				if HasAction(r.moveTo.slot) then
					moved = moved + 1
				end
			end
			local ok = pcall(function()
				ClearCursor()
				if r.want.kind == "macro" then
					-- Forever Druid: make or rewrite the macro first, then pick it up by its current index.
					local idx = ns.ForeverEnsureMacro and ns.ForeverEnsureMacro(r.want.key)
					if idx then
						PickupMacro(idx)
					end
				elseif r.want.kind == "spell" then
					if C_Spell and C_Spell.PickupSpell then
						C_Spell.PickupSpell(r.want.id)
					else
						PickupSpell(r.want.id)
					end
				elseif r.want.kind == "flyout" then
					-- A flyout is picked up from its spellbook slot (the index the scan saw this same moment).
					C_SpellBook.PickupSpellBookItem(r.want.book, Enum.SpellBookSpellBank.Player)
				elseif C_Item and C_Item.PickupItem then
					C_Item.PickupItem(r.want.id)
				else
					PickupItem(r.want.id)
				end
				PlaceAction(r.slot)
				ClearCursor()
			end)
			pcall(ClearCursor)
			-- Verify by reading the slot back: the Single-Button Assistant taught us that a pickup
			-- can silently do nothing (ApplyLayout.lua, 10 Aug 2026).
			local kind = Occupant(r.slot)
			if ok and kind == r.want.kind then
				placed = placed + 1
			else
				failed[#failed + 1] = WantName(r.want)
			end
		end
		do
			if SetBinding(r.key, r.command) then
				bound = bound + 1
			end
		end
	end
	-- 26 Nov 2026 (Rob, Forever Druid: food and drink gone from the free part of the block after "Fix"/undo + place):
	-- remember what MH itself left on every recorded slot, so undo only lifts OUR thing off and never something the
	-- player put there later. false = MH left the slot empty.
	for _, s in ipairs(snap.slots) do
		local k, i = Occupant(s.slot)
		s.ours = k and { kind = k, id = i } or false
	end
	-- The other layout's keys that pressed a block button: now free (recorded in snap.binds above).
	local freed = 0
	for _, s in ipairs(stale) do
		if SetBinding(s.key) then
			freed = freed + 1
		end
	end
	if SaveBindings and GetCurrentBindingSet then
		pcall(SaveBindings, GetCurrentBindingSet())
	end
	print(p .. ("key block placed: %d buttons, %d keys, %d moved aside (block D first), %d doubles off bar 1 and block D. |cffffffff/mh block undo|r puts everything back."):format(placed, bound, moved, doubles))
	if freed > 0 then
		local names = {}
		for _, s in ipairs(stale) do
			names[#names + 1] = KeyLabel(s.key)
		end
		print("   " .. ns:L("KEYBLOCK_STALE_FREED_FMT"):format(freed, table.concat(names, ", ")))
	end
	if #failed > 0 then
		print("   |cffff8080did not land:|r " .. table.concat(failed, ", "))
	end
	if snap.gameKeys and #snap.gameKeys > 0 then
		print("   |cffffaa33" .. GameKeysLine("KEYBLOCK_GAMEKEYS_PLACED_FMT", snap.gameKeys) .. "|r")
	end
	-- What went to block D, or why not (probe, 5 Oct 2026). Full detail: ns.db.keyBlockLeftoverProbe.
	local lp = res and res.leftoverProbe
	if lp and (#lp.assigned > 0 or #lp.skipped > 0 or #lp.unplaced > 0) then
		print(("   block D: %s%s  |cff9d9d9d(free on D: %d, no place on A/B/C: %d)|r"):format(
			#lp.assigned > 0 and table.concat(lp.assigned, ", ") or "nothing placed",
			#lp.skipped > 0 and (" |cffffcc00— " .. table.concat(lp.skipped, ", ") .. "|r") or "",
			#lp.freeD, #lp.unplaced))
	end
	if ns.KeyBlockArmBar1 then
		ns.KeyBlockArmBar1()
	end
	return true
end

-- 26 Nov 2026 (Rob: "op een gegeven moment ben ik spells kwijt op het vrije gedeelte … het drinken van mana, het
-- eten van food"): undo used to lift off WHATEVER stood on a recorded slot, so food or drink the player had put
-- there after placing was dropped without a trace. Now a slot is only lifted when it still holds what MH left
-- there (s.ours, recorded since that day); an older snapshot without that never lifts an item off (the block
-- places spells and macros; an item there is almost always the player's own). One rule for undo, /mh block slots,
-- the preview before undo and /mh block restore.
local function MayLift(s)
	local k, i = Occupant(s.slot)
	if k == nil then
		return true
	end
	if s.ours == false then
		return false -- MH left it empty: the player put this here
	end
	if type(s.ours) == "table" then
		if k ~= s.ours.kind then
			return false
		end
		-- Spells change id with a new rank (ForeverRanks), macros keep their kind; an item must be the same item.
		return k ~= "item" or i == s.ours.id
	end
	return k ~= "item"
end

--- A slot in the player's words: "Action Bar 2, button 9 (key Shift-E)" — nobody knows slot numbers (Rob, 26 Nov 2026:
--- "Nou weet ik niet zo precies wat vakje 9 is"). Bar numbers as in Blizzard's own settings: ACTIONBUTTON = bar 1,
--- MULTIACTIONBAR1..7 = bars 2..8 (ApplyLayout.lua BAR_COMMANDS, GEMETEN against KeyUI); the key is the player's own
--- binding of that button (GetBindingKey). Slots 13-24 and 73-120 are bar 1's other pages (forms, stealth).
local function SlotLabel(slot)
	for n, b in ipairs(ns.KEYBIND_BAR_COMMANDS or {}) do
		if slot >= b.first and slot < b.first + 12 then
			local btn = slot - b.first + 1
			local key = GetBindingKey and GetBindingKey(b.prefix .. btn)
			local bar = (HUD_EDIT_MODE_ACTION_BAR_LABEL and HUD_EDIT_MODE_ACTION_BAR_LABEL:format(n))
				or ns:L("KEYBLOCK_SLOT_BAR_FMT"):format(n)
			local s = ns:L("KEYBLOCK_SLOT_FMT"):format(bar, btn)
			if type(key) == "string" and key ~= "" then
				s = s .. " (" .. ns:L("KEYBLOCK_SLOT_KEY_FMT"):format(KeyLabel(key)) .. ")"
			end
			return s
		end
	end
	return ns:L("KEYBLOCK_SLOT_PAGE_FMT"):format(slot)
end
ns.KeyBlockSlotLabel = SlotLabel

--- Before an undo (the login "Fix", the layout button): what it will take off and what it leaves, one line.
local function UndoPreviewLine()
	local snap = GetSnap()
	if not snap then
		return nil
	end
	local lift, keep = 0, {}
	for _, s in ipairs(snap.slots or {}) do
		local k, i = Occupant(s.slot)
		if k ~= nil then
			if MayLift(s) then
				lift = lift + 1
			else
				keep[#keep + 1] = OccupantName(k, i) or tostring(k)
			end
		end
	end
	return ns:L("KEYBLOCK_UNDO_PREVIEW_FMT"):format(lift, #keep, #keep > 0 and table.concat(keep, ", ") or "-")
end
ns.KeyBlockUndoPreviewLine = UndoPreviewLine

--- /mh block restore: put back what the snapshot had on a slot that is EMPTY now. Never lifts or overwrites anything.
--- Spells only when this character knows them, macros by name, items only when they are in your bags.
function ns.KeyBlockRestore(quiet)
	local p = "|cffffcc00Midnight Helper:|r "
	if InCombatLockdown and InCombatLockdown() then
		if not quiet then
			print(p .. "not in combat.")
		end
		return false
	end
	local snap = GetSnap()
	if not snap then
		if not quiet then
			print(p .. ns:L("KEYBLOCK_RESTORE_NONE"))
		end
		return false
	end
	local back, skipped = {}, {}
	for _, s in ipairs(snap.slots or {}) do
		-- Not when it was moved aside and still sits there (that would make a second copy).
		local stillMoved = s.movedTo and Occupant(s.movedTo) == s.kind
		if s.kind and s.id ~= nil and Occupant(s.slot) == nil and not stillMoved then
			local can = true
			if s.kind == "spell" then
				can = IsPlayerSpell and IsPlayerSpell(s.id) or false
			elseif s.kind == "item" then
				can = InBags(s.id)
			elseif s.kind == "macro" then
				can = s.name and GetMacroIndexByName and (GetMacroIndexByName(s.name) or 0) > 0 or false
			end
			local name = s.name or OccupantName(s.kind, s.id) or tostring(s.kind)
			if can then
				pcall(function()
					ClearCursor()
					if s.kind == "spell" then
						if C_Spell and C_Spell.PickupSpell then
							C_Spell.PickupSpell(s.id)
						else
							PickupSpell(s.id)
						end
					elseif s.kind == "item" then
						if C_Item and C_Item.PickupItem then
							C_Item.PickupItem(s.id)
						else
							PickupItem(s.id)
						end
					elseif s.kind == "macro" then
						PickupMacro(GetMacroIndexByName(s.name))
					end
					PlaceAction(s.slot)
					ClearCursor()
				end)
				pcall(ClearCursor)
				if Occupant(s.slot) == s.kind then
					back[#back + 1] = name .. " → " .. SlotLabel(s.slot)
				else
					skipped[#skipped + 1] = name
				end
			else
				skipped[#skipped + 1] = name
			end
		end
	end
	if #back == 0 and #skipped == 0 then
		if not quiet then
			print(p .. ns:L("KEYBLOCK_RESTORE_NOTHING"))
			print("   " .. ns:L("KEYBLOCK_RESTORE_NOTE"))
		end
		return true, 0
	elseif quiet and #back == 0 then
		return true, 0
	else
		print(p .. ns:L("KEYBLOCK_RESTORE_FMT"):format(#back))
		for _, b in ipairs(back) do
			print("   " .. b)
		end
		if #skipped > 0 then
			print("   " .. ns:L("KEYBLOCK_RESTORE_SKIP_FMT"):format(table.concat(skipped, ", ")))
		end
	end
	print("   " .. ns:L("KEYBLOCK_RESTORE_NOTE"))
	return true, #back
end

--- /mh block look (26 Nov 2026): Rob's food and drink looked gone, and after a full restart they were back on their
--- buttons — so the server never lost them and something showed them wrong (NOT MEASURED what). This tells the two
--- apart: per button of bars 1-8, what the client says the slot holds (GetActionInfo) and whether the button frame
--- that should show it is visible, has an icon, and points at that slot (a paged bar points elsewhere). Problems are
--- printed; everything goes to ns.db.keyBlockLook so the SavedVariables show it after a /reload.
local BAR_FRAMES = { "ActionButton", "MultiBarBottomLeftButton", "MultiBarBottomRightButton", "MultiBarRightButton",
	"MultiBarLeftButton", "MultiBar5Button", "MultiBar6Button", "MultiBar7Button" } -- same order as KEYBIND_BAR_COMMANDS
function ns.KeyBlockLookSlash()
	local p = "|cffffcc00Midnight Helper:|r "
	local function Plain(v)
		if v == nil or (issecretvalue and issecretvalue(v)) then
			return nil
		end
		return v
	end
	local look = { t = time and time() or 0, rows = {} }
	local filled, problems = 0, {}
	for n, b in ipairs(ns.KEYBIND_BAR_COMMANDS or {}) do
		for btn = 1, 12 do
			local slot = b.first + btn - 1
			local k, i = Occupant(slot)
			if k ~= nil then
				filled = filled + 1
				local fr = BAR_FRAMES[n] and _G[BAR_FRAMES[n] .. btn]
				local vis, alpha, tex, shows
				if fr then
					local okV, v = pcall(fr.IsVisible, fr)
					vis = okV and Plain(v) or nil
					local okA, a = pcall(fr.GetEffectiveAlpha, fr)
					alpha = okA and Plain(a) or nil
					local icon = fr.icon or fr.Icon or _G[BAR_FRAMES[n] .. btn .. "Icon"]
					if icon and icon.GetTexture then
						local okT, t = pcall(icon.GetTexture, icon)
						tex = okT and Plain(t) or nil
					end
					local okS, a2 = pcall(fr.GetAttribute, fr, "action")
					shows = Plain(fr.action) or (okS and Plain(a2)) or nil
				end
				local why = {}
				if not fr then
					why[#why + 1] = "no button frame"
				else
					if vis == false then
						why[#why + 1] = "button hidden"
					end
					if type(alpha) == "number" and alpha < 0.05 then
						why[#why + 1] = "see-through"
					end
					if tex == nil then
						why[#why + 1] = "no icon"
					end
					if type(shows) == "number" and shows ~= slot then
						why[#why + 1] = "shows slot " .. shows
					end
				end
				local name = OccupantName(k, i) or tostring(k)
				look.rows[#look.rows + 1] = { slot = slot, where = SlotLabel(slot), kind = k, id = i, name = name,
					visible = vis, alpha = alpha, icon = tex and true or false, shows = shows, why = table.concat(why, ", ") }
				if #why > 0 then
					problems[#problems + 1] = ("%s: %s — %s"):format(SlotLabel(slot), name, table.concat(why, ", "))
				end
			end
		end
	end
	look.filled, look.problems = filled, #problems
	ns.db.keyBlockLook = look
	print(p .. ns:L("KEYBLOCK_LOOK_FMT"):format(filled, #problems))
	for idx, line in ipairs(problems) do
		if idx > 20 then
			print("   …")
			break
		end
		print("   " .. line)
	end
	print("   " .. ns:L("KEYBLOCK_LOOK_NOTE"))
end

--- /mh block slots: every slot the undo snapshot holds, what MH left there, what is there now, and lift/keep.
function ns.KeyBlockSlotsSlash()
	local p = "|cffffcc00Midnight Helper:|r "
	local snap = GetSnap()
	if not snap then
		print(p .. "the key block is not placed on this character: undo would touch nothing.")
		return
	end
	local function Name(k, i)
		if k == nil then
			return "empty"
		end
		return (OccupantName(k, i) or "?") .. " (" .. tostring(k) .. ")"
	end
	local lift, keep = 0, 0
	print(p .. ("key block placed %s; %d slots recorded:"):format(snap.at and date and date("%d %b %H:%M", snap.at) or "?",
		#(snap.slots or {})))
	for _, s in ipairs(snap.slots or {}) do
		local k, i = Occupant(s.slot)
		local ours = (s.ours == false and "empty") or (type(s.ours) == "table" and Name(s.ours.kind, s.ours.id))
			or "not recorded (older placing)"
		local would
		if k == nil then
			would = s.kind and ("put back " .. Name(s.kind, s.id)) or "nothing"
		elseif (s.ours == false) or (type(s.ours) == "table" and (k ~= s.ours.kind or (k == "item" and i ~= s.ours.id)))
			or (s.ours == nil and k == "item") then
			would = "KEEP (yours)"
			keep = keep + 1
		else
			would = "lift off" .. (s.kind and (", put back " .. Name(s.kind, s.id)) or "")
			lift = lift + 1
		end
		print(("  %s: MH left %s · now %s · undo: %s"):format(SlotLabel(s.slot), ours, Name(k, i), would))
	end
	print(("  undo would lift %d and keep %d."):format(lift, keep))
	print("  " .. ns:L("KEYBLOCK_RESTORE_HINT"):format(ns:L("KEYBLOCK_BTN_UPDATE")))
	local u = ns.db and ns.db.keyBlockLastUndo
	if type(u) == "table" then
		print(("  last undo: %s, %d back, kept: %s"):format(date and date("%d %b %H:%M", u.t or 0) or "?", u.restored or 0,
			(u.kept and #u.kept > 0) and table.concat(u.kept, ", ") or "nothing"))
	end
end

--------------------------------------------------------------------------------
-- 8 Dec 2026 (Rob via Sparring 08-12, letterlijk: "B"): Blizzard puts every player's key bindings, macros, CVars and
-- Edit Mode back to an older backup on 9 Dec (EU 10 Dec; blue post by Linxy, docs/API_WATCH.md [2026-12-08]). MH's
-- snapshot lives in SavedVariables and does not go back with it. Two things followed from that, both measured in this
-- file: the block could stand on the bars while its keys pressed something else, and nothing said so (the login check
-- only compared layouts); and undo wrote its old keys over whatever stood there now. Since today:
--   - KeyMap/LostKeys: which command MH gives each block key, and which of the keys MH bound no longer press it;
--   - CheckKeys: at login (and /mh block check) a question "put the block keys back?" — only the keys, plus AutoPush
--     off again; the buttons stay. "Not now" is remembered for exactly that set of keys;
--   - undo only puts a key back while it still does what MH set on it (b.set, written since today; older snapshots
--     fall back to the block's own command, or "" for a key MH freed, or any block-bar command).
-- The test goes through the same door: /mh block check test really unbinds one block key, as the reset would.
--------------------------------------------------------------------------------

--- key -> binding command MH gives that block key, for a layout ("old" or "12x4") on the bars chosen now.
local function KeyMap(layoutName)
	local src = (layoutName == "12x4" and (ns.IS_FOREVER and BLOCK_12 or BLOCK_12R)) or BLOCK_OLD
	local bars = ns.KeyBlockBars()
	local map = {}
	for _, bar in ipairs(src) do
		local info = BarInfo(bars[bar.id])
		if info then
			for i, slotDef in ipairs(bar.slots) do
				map[slotDef.key] = info.prefix .. ButtonFor(i)
			end
		end
	end
	return map
end

local function BlockPrefixes()
	local out = {}
	local bars = ns.KeyBlockBars()
	for _, id in ipairs({ "A", "B", "C", "D" }) do
		local info = BarInfo(bars[id])
		if info and info.prefix then
			out[#out + 1] = info.prefix
		end
	end
	return out
end

local function BindingNow(key)
	local cmd = GetBindingAction and GetBindingAction(key)
	return type(cmd) == "string" and cmd or ""
end

--- Does this recorded key still do what MH set on it?
local function StillOurs(b, now, map, prefixes)
	if b.set ~= nil then
		return now == b.set
	end
	local want = map[b.key]
	if want then
		if now == want then
			return true
		end
	elseif now == "" then
		return true -- a key MH freed (the other layout's), still free
	end
	for _, pre in ipairs(prefixes) do
		if now:sub(1, #pre) == pre then
			return true
		end
	end
	return false
end

--- The block keys MH bound (snap.binds) that no longer press their block button.
--- @return lost list of { key, command, now }, total number of block keys checked
local function LostKeys(snap)
	local map = KeyMap(snap.layout or "old")
	local lost, total, seen = {}, 0, {}
	for _, b in ipairs(snap.binds or {}) do
		local want = map[b.key]
		if want and not seen[b.key] then
			seen[b.key] = true
			total = total + 1
			local now = BindingNow(b.key)
			if now ~= want then
				lost[#lost + 1] = { key = b.key, command = want, now = now }
			end
		end
	end
	table.sort(lost, function(a, b)
		return a.key < b.key
	end)
	return lost, total
end

local function LostSig(lost)
	local keys = {}
	for _, l in ipairs(lost) do
		keys[#keys + 1] = l.key
	end
	return table.concat(keys, ",")
end

local function AutoPushNow()
	if not (C_CVar and C_CVar.GetCVar) then
		return nil
	end
	local ok, v = pcall(C_CVar.GetCVar, AUTOPUSH_CVAR)
	return ok and v or nil
end

--- Put the lost block keys back (only those) and AutoPush off again if MH had turned it off. Never in combat.
local function RestoreLostKeys()
	local p = "|cffffcc00Midnight Helper:|r "
	if InCombatLockdown and InCombatLockdown() then
		print(p .. "not in combat.")
		return 0
	end
	local snap = GetSnap()
	if not snap then
		return 0
	end
	local lost = LostKeys(snap)
	local n = 0
	for _, l in ipairs(lost) do
		if SetBinding(l.key, l.command) then
			n = n + 1
		end
	end
	if snap.autoPush ~= nil and AutoPushNow() ~= "0" and C_CVar and C_CVar.SetCVar then
		pcall(C_CVar.SetCVar, AUTOPUSH_CVAR, "0")
	end
	if SaveBindings and GetCurrentBindingSet and not pcall(SaveBindings, GetCurrentBindingSet()) then
		print(p .. "the game did not save the keys; they work until you log out.")
	end
	print(p .. ns:L("KEYBLOCK_KEYS_BACK_FMT"):format(n))
	if ns.db then
		ns.db.keyBlockKeysDeclined = ns.db.keyBlockKeysDeclined or {}
		ns.db.keyBlockKeysDeclined[MyKey()] = nil
	end
	if ns.KeyBlockArmBar1 then
		ns.KeyBlockArmBar1()
	end
	return n
end

if StaticPopupDialogs then
	StaticPopupDialogs["MH_KEYBLOCK_KEYS_LOST"] = {
		text = "%s",
		button1 = OKAY,
		button2 = CANCEL,
		OnAccept = function()
			RestoreLostKeys()
		end,
		OnCancel = function(_, data)
			if ns.db and type(data) == "string" then
				ns.db.keyBlockKeysDeclined = ns.db.keyBlockKeysDeclined or {}
				ns.db.keyBlockKeysDeclined[MyKey()] = data
			end
		end,
		timeout = 0,
		whileDead = true,
		hideOnEscape = true,
		preferredIndex = 3,
	}
end

local lastKeyCheck = "not checked yet"
--- mode "login": ask unless the player said "Not now" to exactly these keys. mode "check": always ask when keys are lost.
--- @return lost list (or nil when there is no block to check), total
local function CheckKeys(mode)
	local snap = GetSnap()
	if not snap then
		lastKeyCheck = "no key block placed on this character and spec: nothing to check"
		return nil
	end
	if (snap.layout or "old") ~= LayoutName() then
		lastKeyCheck = "the block was placed with the other layout: the layout question handles that, not this one"
		return nil
	end
	local lost, total = LostKeys(snap)
	local sig = LostSig(lost)
	local declined = ns.db and ns.db.keyBlockKeysDeclined and ns.db.keyBlockKeysDeclined[MyKey()]
	if #lost == 0 then
		lastKeyCheck = ("all %d block keys still press the block: nothing to ask"):format(total)
	elseif mode == "login" and declined == sig then
		lastKeyCheck = ("%d of %d block keys press something else, but you said Not now to these same keys: not asking again"):format(#lost, total)
	elseif InCombatLockdown and InCombatLockdown() then
		lastKeyCheck = ("%d of %d block keys press something else: not asking in combat"):format(#lost, total)
	else
		lastKeyCheck = ("%d of %d block keys press something else: asked"):format(#lost, total)
		local names = {}
		for i, l in ipairs(lost) do
			if i > 8 then
				names[#names + 1] = "…"
				break
			end
			names[#names + 1] = KeyLabel(l.key)
		end
		local dlg = StaticPopupDialogs and StaticPopupDialogs["MH_KEYBLOCK_KEYS_LOST"]
		if dlg then
			dlg.button1 = ns:L("KEYBLOCK_KEYS_YES")
			dlg.button2 = ns:L("KEYBLOCK_KEYS_NO")
		end
		if StaticPopup_Show then
			StaticPopup_Show("MH_KEYBLOCK_KEYS_LOST",
				ns:L("KEYBLOCK_KEYS_ASK_FMT"):format(#lost, total, table.concat(names, ", ")), nil, sig)
		end
	end
	if ns.db then
		ns.db.keyBlockKeyCheck = { t = time and time() or 0, mode = mode, decision = lastKeyCheck, lost = sig }
	end
	return lost, total
end
ns.KeyBlockCheckKeysAtLogin = function()
	return CheckKeys("login")
end

--- `/mh block check [test]` — the key check's decision and reason; "test" really unbinds one block key first.
function ns.KeyBlockCheckSlash(arg)
	local p = "|cffffcc00Midnight Helper:|r "
	local snap = GetSnap()
	if arg == "test" then
		if not snap then
			print(p .. "test: no key block placed on this character and spec, so there is nothing to take a key off.")
			return
		end
		if InCombatLockdown and InCombatLockdown() then
			print(p .. "not in combat.")
			return
		end
		local map = KeyMap(snap.layout or "old")
		local pick
		for _, b in ipairs(snap.binds or {}) do
			if map[b.key] and BindingNow(b.key) == map[b.key] then
				pick = b.key
				break
			end
		end
		if not pick then
			print(p .. "test: no block key presses the block right now; the check below says why.")
		else
			SetBinding(pick)
			if SaveBindings and GetCurrentBindingSet then
				pcall(SaveBindings, GetCurrentBindingSet())
			end
			print(p .. ("test: %s no longer presses the block (unbound, as Blizzard's reset does). Answer the question to put it back."):format(KeyLabel(pick)))
		end
	end
	local lost, total = CheckKeys("check")
	print(p .. "key check: " .. lastKeyCheck)
	if snap then
		print(("  placed as %s, layout now %s; AutoPushSpellToActionBar now %s (MH keeps it %s)"):format(
			tostring(snap.layout or "old"), LayoutName(), tostring(AutoPushNow() or "?"),
			snap.autoPush ~= nil and "0" or "untouched"))
		for _, l in ipairs(lost or {}) do
			print(("  %s: now %s · block: %s"):format(KeyLabel(l.key), l.now ~= "" and l.now or "nothing", l.command))
		end
		local d = ns.db and ns.db.keyBlockKeysDeclined and ns.db.keyBlockKeysDeclined[MyKey()]
		if d then
			print("  you said Not now to: " .. d)
		end
	end
	if total and #(lost or {}) == 0 then
		print("  |cff9d9d9d/mh block check test takes one block key off, to see the question.|r")
	end
end

function ns.KeyBlockUndo()
	local p = "|cffffcc00Midnight Helper:|r "
	local snap = GetSnap()
	if not snap then
		print(p .. "nothing to undo — the key block was not placed.")
		return false
	end
	if InCombatLockdown and InCombatLockdown() then
		print(p .. "not in combat.")
		return false
	end
	-- 8 Dec 2026: a key goes back only while it still does what MH set on it (see CheckKeys above).
	local map, prefixes = KeyMap(snap.layout or "old"), BlockPrefixes()
	local keysBack, keysKept = 0, {}
	for _, b in ipairs(snap.binds or {}) do
		local now, was = BindingNow(b.key), b.was or ""
		if now == was then
			keysBack = keysBack + 1
		elseif StillOurs(b, now, map, prefixes) then
			if was ~= "" then
				SetBinding(b.key, was)
			else
				SetBinding(b.key)
			end
			keysBack = keysBack + 1
		else
			keysKept[#keysKept + 1] = KeyLabel(b.key)
		end
	end
	local restored = 0
	local kept = {}
	for _, s in ipairs(snap.slots or {}) do
		-- Moved aside: pick it up from where it went and drop it on its own button. That swap puts ours
		-- on the cursor, which is then dropped. No id lookup, so a macro comes back as itself.
		local movedKind = s.movedTo and Occupant(s.movedTo)
		local mayLift = MayLift(s)
		if not mayLift and not (s.movedTo and movedKind == s.kind) then
			local k, i = Occupant(s.slot)
			kept[#kept + 1] = OccupantName(k, i) or tostring(k)
		end
		local ok = mayLift or (s.movedTo and movedKind == s.kind)
		ok = ok and pcall(function()
			ClearCursor()
			if s.movedTo and movedKind == s.kind then
				PickupAction(s.movedTo)
				PlaceAction(s.slot)
				ClearCursor()
				return
			end
			PickupAction(s.slot) -- lift ours off
			ClearCursor()
			if s.kind == "macro" and s.name and GetMacroIndexByName then
				local idx = GetMacroIndexByName(s.name)
				if idx and idx > 0 then
					PickupMacro(idx)
					PlaceAction(s.slot)
				end
			elseif s.kind == "spell" and s.id then
				if C_Spell and C_Spell.PickupSpell then
					C_Spell.PickupSpell(s.id)
				else
					PickupSpell(s.id)
				end
				PlaceAction(s.slot)
			elseif s.kind == "item" and s.id then
				if C_Item and C_Item.PickupItem then
					C_Item.PickupItem(s.id)
				else
					PickupItem(s.id)
				end
				PlaceAction(s.slot)
			end
			ClearCursor()
		end)
		pcall(ClearCursor)
		if ok then
			restored = restored + 1
		end
	end
	if SaveBindings and GetCurrentBindingSet then
		pcall(SaveBindings, GetCurrentBindingSet())
	end
	-- AutoPush back to the player's old value only while it is still MH's "0" (8 Dec 2026, same rule as the keys).
	local pushNow = AutoPushNow()
	if snap.autoPush ~= nil and (pushNow == nil or pushNow == "0") and C_CVar and C_CVar.SetCVar then
		pcall(C_CVar.SetCVar, AUTOPUSH_CVAR, snap.autoPush)
	end
	SetSnap(nil)
	if ns.db and ns.db.keyBlockKeysDeclined then
		ns.db.keyBlockKeysDeclined[MyKey()] = nil
	end
	print(p .. ("key block undone: %d slots and %d keys back as they were."):format(restored, keysBack))
	if #kept > 0 then
		print("   " .. ns:L("KEYBLOCK_UNDO_KEPT_FMT"):format(#kept, table.concat(kept, ", ")))
	end
	if #keysKept > 0 then
		print("   " .. ns:L("KEYBLOCK_UNDO_KEYS_KEPT_FMT"):format(#keysKept, table.concat(keysKept, ", ")))
	end
	ns.db.keyBlockLastUndo = { t = time and time() or 0, restored = restored, kept = kept, keysKept = keysKept }
	if ns.KeyBlockArmBar1 then
		ns.KeyBlockArmBar1()
	end
	return true
end

--------------------------------------------------------------------------------
-- New spells after placing (5 Oct 2026, Rob levelled his Hunter 11 -> 12: "hoe gaan we daarmee om?").
-- Agreed: a "Bijwerken" button, a question when a new spell is learned (never in combat), and a switch
-- ask / automatic / never (default ask). Update only ADDS: what stands on the block keeps its place, so a
-- key never changes meaning. A new spell goes to its own place if that is empty, else to the first empty
-- place of bar C.
--------------------------------------------------------------------------------

local win -- the picture window (built further down)
local Refresh -- forward: the window's buttons redraw after placing, undoing or updating

--- What the plan wants that is on no block button yet, with where it would go.
--- @return table list of { row = planRow, target = planRow } (target = the place it lands on)
local function MissingRows()
	local rows, res = PlacePlan()
	if not rows then
		return {}
	end
	-- Overflow keeps the same reserved keys as placing does (24 Nov 2026, found with Rob's Druid error): a class with
	-- forms keeps Ctrl-1/2/3 for its forms, also the one it does not know yet (PlacePlan step 7 and the second trinket).
	-- In Forever the class table names what each key is for (Druid Ctrl-1/2/3 = Bear/Cat/Moonkin, Warlock = pet
	-- commands): a key it defines is never lent to another spell, so an unknown form's key stays empty, not wrong.
	local reserved = {}
	local hasForms = false
	for _, o in pairs((type(res) == "table" and res.occ) or {}) do
		if type(o) == "table" and type(o.why) == "string" and o.why:find("^form") then
			hasForms = true
		end
	end
	if ns.IS_FOREVER and ns.ForeverBlockClassTable then
		local okC, cls = pcall(ns.ForeverBlockClassTable)
		if okC and type(cls) == "table" and type(cls.keys) == "table" then
			for k in pairs(cls.keys) do
				reserved[k] = true
			end
		end
	end
	local present, empty, byKey = {}, {}, {}
	for _, r in ipairs(rows) do
		byKey[r.key] = r
		local kind, id = Occupant(r.slot)
		-- 1 Dec 2026 (the Warlock's healthstone key): a fixed item place that now wants a MACRO counts as free when it
		-- holds a plain item (the healthstone placed before), so Update swaps the macro in THERE, not on another key.
		if r.fixed and kind == "item" and r.want and r.want.kind == "macro" then
			kind, id = nil, nil
		end
		if kind == "macro" and (id == 0 or id == nil) then
			-- An orphan macro button (its macro is gone: no name, id 0) holds nothing usable: count it as empty, so
			-- the right thing goes back on it (PlaceAction swaps it off).
			local okT, txt = pcall(GetActionText, r.slot)
			if not (okT and type(txt) == "string" and txt ~= "") then
				kind, id = nil, nil
			end
		end
		if kind and id then
			present[kind .. ":" .. tostring(id)] = true
			-- A macro is known by name (the Forever Druid block's wants), its index shifts.
			-- 🔴 24 Nov 2026 (Rob's Forever Druid at login, after a hard power-off): a macro button whose macro is gone
			-- reads ("macro", 0) and GetActionText returns NOTHING, not nil, so tostring() itself raised "value expected".
			-- An orphan macro counts as no name: the want is then simply missing and Update/the question offers it again.
			if kind == "macro" then
				local okT, txt = pcall(GetActionText, r.slot)
				if okT and type(txt) == "string" and txt ~= "" then
					present["macro:" .. txt] = true
				end
			end
			-- What this button turns into counts as present too. Rob, 6 Oct 2026 (Hunter): every pet swap asked
			-- "New for your key block: Primal Rage -> F1". The button holds Command Pet 272651; with a Ferocity pet
			-- the game overrides it to Primal Rage 272678 (MEASURED in his client by the site chat), and the scan
			-- sees 272678. Place it put 272651 down again, so the question came back on every SPELLS_CHANGED.
			-- C_Spell.GetOverrideSpell is the call measured in his client; the other is the one this file already uses.
			if kind == "spell" then
				for _, fn in pairs({ C_Spell and C_Spell.GetOverrideSpell, C_SpellBook and C_SpellBook.FindSpellOverrideByID }) do
					local ok, over = pcall(fn, id)
					if ok and type(over) == "number" and over ~= id then
						present["spell:" .. tostring(over)] = true
					end
				end
			end
		else
			empty[r.key] = true
		end
	end
	local function isPresent(want)
		if present[want.kind .. ":" .. tostring(want.id)] then
			return true
		end
		if want.kind == "spell" and C_SpellBook and C_SpellBook.FindSpellOverrideByID then
			local ok, over = pcall(C_SpellBook.FindSpellOverrideByID, want.id)
			if ok and over and present["spell:" .. tostring(over)] then
				return true
			end
		end
		return false
	end
	local out = {}
	for _, r in ipairs(rows) do
		if r.want and not isPresent(r.want) then
			local target
			if empty[r.key] then
				target = r
			elseif r.leftover then
				-- A block D thing (leftover, flyout, onlyD) never borrows a place on A/B/C. Rob, 6 Oct 2026: the
				-- popup offered Cone of Cold -> Ctrl 2, Portal -> Ctrl 3, Teleport -> Shift C. Its D place is only
				-- "free" because Place lifts loose copies off D first; Update does not, so it waits for Place.
				target = nil
			else
				local overflow = (LayoutName() == "12x4" and not ns.IS_FOREVER) and OVERFLOW12 or OVERFLOW
				for _, k in ipairs(overflow) do
					if empty[k] and byKey[k] and not reserved[k] and not (hasForms and k:find("^CTRL%-")) then
						target = byKey[k]
						break
					end
				end
			end
			if target then
				empty[target.key] = nil
			end
			out[#out + 1] = { row = r, target = target }
		end
	end
	return out
end
ns.KeyBlockMissing = MissingRows

local function MissingName(m)
	local want = m.row.want
	if want.kind == "macro" and type(want.label) == "string" and want.label ~= "" then
		return want.label
	end
	return OccupantName(want.kind, want.id)
end

--- `Bijwerken`: add what is new, nothing else. Recorded in the same snapshot, so Undo takes it off too.
function ns.KeyBlockUpdate()
	local p = "|cffffcc00Midnight Helper:|r "
	if InCombatLockdown and InCombatLockdown() then
		print(p .. "not in combat.")
		return false
	end
	local snap = GetSnap()
	if not snap then
		print(p .. "the key block is not placed on this character yet — use \"Place it\" first.")
		return false
	end
	local added, names, rebound = 0, {}, false
	-- What this update aimed at and where it landed, for /mh block why (12 Oct 2026, Rob's DH: "-> 4" showed up far
	-- left). Overwritten every time: only the last update is ever the question.
	local log = { t = time and time() or 0, items = {}, bar1Before = {} }
	ns.db.keyBlockLastUpdate = log
	for i = 1, 12 do
		local kind, id = Occupant(i)
		log.bar1Before[i] = kind and (tostring(kind) .. ":" .. tostring(id)) or "empty"
	end
	for _, m in ipairs(MissingRows()) do
		local t = m.target
		local entry = { name = MissingName(m), want = m.row.want and m.row.want.id, ownKey = m.row.key,
			target = t and t.key, slot = t and t.slot, command = t and t.command,
			boundBefore = t and GetBindingAction and GetBindingAction(t.key) or nil }
		log.items[#log.items + 1] = entry
		if t then
			local want = m.row.want
			pcall(function()
				ClearCursor()
				if want.kind == "macro" then
					local idx = ns.ForeverEnsureMacro and ns.ForeverEnsureMacro(want.key)
					if idx then
						PickupMacro(idx)
					end
				elseif want.kind == "spell" then
					if C_Spell and C_Spell.PickupSpell then
						C_Spell.PickupSpell(want.id)
					else
						PickupSpell(want.id)
					end
				elseif want.kind == "flyout" and want.book then
					C_SpellBook.PickupSpellBookItem(want.book, Enum.SpellBookSpellBank.Player)
				elseif C_Item and C_Item.PickupItem then
					C_Item.PickupItem(want.id)
				else
					PickupItem(want.id)
				end
				PlaceAction(t.slot)
				ClearCursor()
			end)
			pcall(ClearCursor)
			entry.landedKind, entry.landedId = Occupant(t.slot)
			if Occupant(t.slot) == want.kind then
				-- First in the list: the undo must lift this off BEFORE it puts back what stood here before.
				table.insert(snap.slots, 1, { slot = t.slot, ours = { kind = entry.landedKind, id = entry.landedId } })
				added = added + 1
				-- And the key goes with it. Rob, 5 Oct 2026: Rapid Fire landed on block A place 3, but "3"
				-- still pressed bar 1 (placed before every key was bound). Remember the old binding once.
				if GetBindingAction(t.key) ~= t.command then
					local known = false
					for _, b in ipairs(snap.binds or {}) do
						if b.key == t.key then
							known = true
						end
					end
					if not known then
						snap.binds = snap.binds or {}
						snap.binds[#snap.binds + 1] = { key = t.key, was = GetBindingAction(t.key) or "", set = t.command }
					end
					SetBinding(t.key, t.command)
					rebound = true
				end
				names[#names + 1] = ("%s (%s)"):format(MissingName(m), KeyLabel(t.key))
			end
		end
	end
	-- Every block key on its own place, also on a block placed before 5 Oct evening (when empty places
	-- were not bound yet): bind any block key that still points elsewhere.
	local rows = PlacePlan()
	for _, r in ipairs(rows or {}) do
		if r.action ~= "refuse" and GetBindingAction(r.key) ~= r.command then
			local known = false
			for _, b in ipairs(snap.binds or {}) do
				if b.key == r.key then
					known = true
				end
			end
			if not known then
				snap.binds[#snap.binds + 1] = { key = r.key, was = GetBindingAction(r.key) or "", set = r.command }
				local g = GameKeysTaken({ r })[1]
				if g then
					snap.gameKeys = snap.gameKeys or {}
					snap.gameKeys[#snap.gameKeys + 1] = g
					print("|cffffaa33Midnight Helper:|r " .. GameKeysLine("KEYBLOCK_GAMEKEYS_PLACED_FMT", { g }))
				end
			end
			SetBinding(r.key, r.command)
			rebound = true
		end
	end
	if rebound and SaveBindings and GetCurrentBindingSet then
		pcall(SaveBindings, GetCurrentBindingSet())
	end
	ns.db.keyBlockAsked = ns.db.keyBlockAsked or {}
	ns.db.keyBlockAsked[MyKey()] = nil
	-- An explicit Update (the button, or "Place it" in the question) also forgets the "Later" pairs (24 Nov 2026).
	if ns.db.keyBlockDeclined then
		ns.db.keyBlockDeclined[MyKey()] = nil
	end
	if added == 0 then
		print(p .. "key block: nothing new to add.")
	else
		print(p .. ("key block updated: %s."):format(table.concat(names, ", ")))
	end
	if win and win:IsShown() and Refresh then
		Refresh(win)
	end
	return true, added, names
end

--- Ask / automatic / never. Per account: it is how this player wants to be treated, not a character fact.
local NEW_MODES = { "ask", "auto", "never" }
function ns.KeyBlockNewMode()
	local m = ns.db and ns.db.keyBlockNewMode
	return (m == "auto" or m == "never") and m or "ask"
end

local function NextMode()
	local cur = ns.KeyBlockNewMode()
	for i, m in ipairs(NEW_MODES) do
		if m == cur then
			ns.db = ns.db or {}
			ns.db.keyBlockNewMode = NEW_MODES[i % #NEW_MODES + 1]
			return ns.db.keyBlockNewMode
		end
	end
end

local function AskKey(list)
	local ids = {}
	for _, m in ipairs(list) do
		ids[#ids + 1] = m.row.want.kind .. ":" .. tostring(m.row.want.id)
	end
	table.sort(ids)
	return table.concat(ids, ",")
end

--- 24 Nov 2026 (Rob: "En als ik hem daar weghaal, even later krijg ik weer terug dat hij weer daarheen moet."): "Later"
--- now remembers each pair (key + spell) per character, not only the whole set. A set that changes (a key emptied by hand,
--- a new rank) used to ask again for everything; now only a pair that was never asked about comes back. The Update
--- button still adds everything (an explicit press), and clears this memory.
local lastAsked = {}
local function PairKey(m)
	local w = m.row.want
	-- A Forever macro keeps its name ("MH 3") when its spell changes (Immolate -> Agony): the spell NAME is part of the
	-- pair, so a new spell on the same key asks again; a new rank (same name, new id) does not.
	local what = w.kind .. ":" .. tostring(w.id)
	if w.kind == "macro" and w.label then
		what = what .. ":" .. tostring(w.label)
	end
	return tostring(m.target and m.target.key) .. "=" .. what
end
local function Declined()
	ns.db = ns.db or {}
	ns.db.keyBlockDeclined = ns.db.keyBlockDeclined or {}
	local mine = ns.db.keyBlockDeclined[MyKey()]
	if not mine then
		mine = {}
		ns.db.keyBlockDeclined[MyKey()] = mine
	end
	return mine
end
ns.KeyBlockDeclined = Declined -- /mh block why and the offline check

if StaticPopupDialogs then
	StaticPopupDialogs["MH_KEYBLOCK_NEW"] = {
		text = "%s",
		button1 = OKAY,
		button2 = CANCEL,
		OnAccept = function()
			ns.KeyBlockUpdate()
		end,
		OnCancel = function(_, _, reason)
			-- "Later" (and Escape): these pairs are not asked again on this character.
			local d = Declined()
			for _, k in ipairs(lastAsked) do
				d[k] = true
			end
		end,
		timeout = 0,
		whileDead = true,
		hideOnEscape = true,
		preferredIndex = 3,
	}
end

local pending = false
local bagsChanged = false -- set by the watcher below on BAG_UPDATE_DELAYED (1 Dec 2026)
local watcher = CreateFrame("Frame")

--- 10 Dec 2026 (Rob, Forever Hunter 15, 12 x 4 block: "Ik wil dat automatisch hebben: dat op het moment dat er een betere
--- is, die erin komt. Als die op is, dat we dan één stap lager doen"). Update only ADDS, and a fixed place that already held
--- an item never counted as free, so Ctrl-Z kept the Minor Healing Potion it got first. Now, out of combat and after a bag
--- change, a fixed consumable place (healing potion, mana potion, healthstone, bandage) that holds an item of ITS OWN list
--- (ForeverReadyBoardData.lua, ns.FOREVER_CONSUMABLES) gets FixedWant's pick: the best one you carry that your level can
--- use. One that ran out (count 0) gives way to the next one down. The rule is the LIST, not who put it there: a potion from
--- the same list that the player put there by hand is swapped too (Rob tested that on 10 Dec and wants it so); only an
--- item outside the list (food, a trinket, another kind of consumable) or a macro is left alone,
--- and with none of the list in the bags the place keeps what it has. Not with a macro: no macro places used, and bandages
--- (a channel) would not fall through several /use lines (AFGELEID). In combat nothing changes until the fight ends.
--- Forever only: Midnight's potions follow the spec's consumables data and were not part of the wish.
--- @param dry boolean only report, change nothing (/mh block potion)
--- @return table lines { key, fixed, have, want, did }
local FIXED_LISTS = { potion = "hpot", manapotion = "mpot", healthstone = "hs", bandage = "bandage" }
function ns.KeyBlockSwapConsumables(dry)
	local out = {}
	if not (ns.IS_FOREVER and ns.FOREVER_CONSUMABLES) then
		return out
	end
	local snap = GetSnap()
	if not snap then
		return out
	end
	local rows = PlacePlan()
	for _, r in ipairs(rows or {}) do
		local listKey = r.fixed and FIXED_LISTS[r.fixed]
		if listKey then
			local inList = {}
			for _, e in ipairs(ns.FOREVER_CONSUMABLES[listKey] or {}) do
				if e.item then
					inList[e.item] = true
				end
			end
			local kind, id = Occupant(r.slot)
			local line = { key = r.key, fixed = r.fixed, have = kind and (kind .. ":" .. tostring(id)) or "empty",
				want = r.want and (r.want.kind .. ":" .. tostring(r.want.id)) or "nothing" }
			if kind ~= "item" then
				line.did = kind and "left alone: not an item (yours, or the Warlock's healthstone macro)"
					or "empty: the normal \"new for your block\" fills it"
			elseif not inList[id] then
				line.did = "left alone: not one of MH's " .. r.fixed .. " items (yours)"
			elseif not (r.want and r.want.kind == "item") then
				line.did = "kept: none of the list in your bags that your level can use"
			elseif r.want.id == id then
				line.did = "kept: already the best you carry"
			elseif dry then
				line.did = "WOULD SWAP to the best you carry"
			elseif InCombatLockdown and InCombatLockdown() then
				line.did = "waits: in combat"
			else
				pcall(function()
					ClearCursor()
					if C_Item and C_Item.PickupItem then
						C_Item.PickupItem(r.want.id)
					else
						PickupItem(r.want.id)
					end
					PlaceAction(r.slot)
					ClearCursor() -- the old potion: an item button only, nothing leaves your bags
				end)
				pcall(ClearCursor)
				local k2, i2 = Occupant(r.slot)
				if k2 == "item" and i2 == r.want.id then
					line.did = "SWAPPED"
					-- Undo lifts only what MH left (MayLift): the new item is MH's now, as the old one was.
					for _, s in ipairs(snap.slots or {}) do
						if s.slot == r.slot and type(s.ours) == "table" and s.ours.kind == "item" and s.ours.id == id then
							s.ours = { kind = "item", id = i2 }
						end
					end
				else
					line.did = "FAILED: the place holds " .. tostring(k2) .. ":" .. tostring(i2) .. " afterwards"
				end
			end
			out[#out + 1] = line
		end
	end
	if not dry then
		ns.db.keyBlockLastSwap = { t = time and time() or 0, lines = out }
	end
	return out
end

--- /mh block potion: per fixed consumable place what stands there, what MH would put there, and why.
function ns.KeyBlockSwapSlash()
	local p = "|cffffcc00Midnight Helper:|r "
	if not ns.IS_FOREVER then
		print(p .. "the best-potion swap is for WoW Forever only.")
		return
	end
	if not GetSnap() then
		print(p .. "the key block is not placed on this character yet.")
		return
	end
	local lines = ns.KeyBlockSwapConsumables(true)
	if #lines == 0 then
		print(p .. "this block has no potion, mana potion, healthstone or bandage place.")
	end
	for _, l in ipairs(lines) do
		print(("%s%s (%s): holds %s, best now %s -> %s"):format(p, KeyLabel(l.key), l.fixed, l.have, l.want, l.did))
	end
	local last = ns.db and ns.db.keyBlockLastSwap
	if last and last.lines then
		for _, l in ipairs(last.lines) do
			if l.did == "SWAPPED" or (l.did or ""):find("^FAILED") then
				print(("%slast change%s: %s %s -> %s"):format(p, last.t and date and date(" %H:%M", last.t) or "",
					KeyLabel(l.key), l.did, l.want))
			end
		end
	end
end

--- Look for new spells. Never acts in combat: it waits for the fight to end.
local function CheckNew()
	pending = false
	if not GetSnap() then
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		watcher:RegisterEvent("PLAYER_REGEN_ENABLED")
		return
	end
	-- After a bag change: macros whose text follows your bags first (they exist already; any "new" mode).
	if bagsChanged then
		bagsChanged = false
		if ns.ForeverRefreshDynamicMacros then
			pcall(ns.ForeverRefreshDynamicMacros)
		end
	end
	-- 10 Dec 2026: the best potion/bandage/healthstone on its own fixed place, on every look (a bag change, and a level-up
	-- that makes a better one usable), BEFORE the "new for your block" list, so a better potion is not offered on another key.
	pcall(ns.KeyBlockSwapConsumables)
	local mode = ns.KeyBlockNewMode()
	if mode == "never" then
		return
	end
	local list = {}
	local declined = Declined()
	for _, m in ipairs(MissingRows()) do
		if m.target and not declined[PairKey(m)] then
			list[#list + 1] = m
		end
	end
	if #list == 0 then
		return
	end
	lastAsked = {}
	for _, m in ipairs(list) do
		lastAsked[#lastAsked + 1] = PairKey(m)
	end
	if mode == "auto" then
		ns.KeyBlockUpdate()
		return
	end
	-- "Later" means: not again for this same set. Something newer asks again; the button always works.
	ns.db.keyBlockAsked = ns.db.keyBlockAsked or {}
	local key = AskKey(list)
	if ns.db.keyBlockAsked[MyKey()] == key then
		return
	end
	ns.db.keyBlockAsked[MyKey()] = key
	local parts, anyMacro = {}, false
	for _, m in ipairs(list) do
		-- "->", not an arrow glyph: the popup font has no "→" (Rob's screenshot showed a box).
		parts[#parts + 1] = ("%s -> %s"):format(MissingName(m), KeyLabel(m.target.key))
		if m.row.want.kind == "macro" then
			anyMacro = true
		end
	end
	-- Why a macro at all (Forever): it casts by name, so the key always uses the highest rank you know.
	if anyMacro then
		parts[#parts + 1] = "|cffaaaaaa" .. ns:L("KEYBLOCK_NEW_MACRO_NOTE") .. "|r"
	end
	-- Labels set on the dialog itself before showing: renaming the buttons in OnShow did not take on
	-- 12.1 (Rob saw Okay/Cancel).
	local dlg = StaticPopupDialogs and StaticPopupDialogs["MH_KEYBLOCK_NEW"]
	if dlg then
		dlg.button1 = ns:L("KEYBLOCK_NEW_PLACE")
		dlg.button2 = ns:L("KEYBLOCK_NEW_LATER")
	end
	if StaticPopup_Show then
		StaticPopup_Show("MH_KEYBLOCK_NEW", ns:L("KEYBLOCK_NEW_POPUP_FMT"):format(table.concat(parts, "\n")))
	end
end

watcher:RegisterEvent("SPELLS_CHANGED")
-- 1 Dec 2026 (Rob, Warlock, via Sparring 01-12: "A, B, and C"; B = "het blok vult de vaste vakken ... ook bij als er
-- zo'n item in de tas komt, niet alleen bij SPELLS_CHANGED"): a healthstone you just made, a potion you bought. Bags
-- change often, so the same two-second wait folds a burst into one look, and CheckNew waits for the end of a fight.
-- Also rewrites the block macros whose text follows your bags (the Warlock's healthstone key, ForeverBlock.lua).
-- BAG_UPDATE_DELAYED: one event after a batch of bag changes (AFGELEID that Forever fires it like retail; lint [23]).
pcall(watcher.RegisterEvent, watcher, "BAG_UPDATE_DELAYED")
watcher:SetScript("OnEvent", function(self, event)
	if event == "PLAYER_REGEN_ENABLED" then
		self:UnregisterEvent("PLAYER_REGEN_ENABLED")
	end
	if event == "BAG_UPDATE_DELAYED" then
		bagsChanged = true
	end
	-- SPELLS_CHANGED comes in bursts (login, level-up, talents): one look, two seconds after the last.
	if pending then
		return
	end
	pending = true
	if C_Timer and C_Timer.After then
		C_Timer.After(2, CheckNew)
	else
		CheckNew()
	end
end)

--------------------------------------------------------------------------------
-- The picture
--------------------------------------------------------------------------------

-- Rob, 5 Oct 2026 (screenshot): "Shift F1" ran through the icon and long names were cut. So the key
-- gets its own strip at the top, the icon sits under it, the name under that, and the place is wider.
-- 76 since block D made it four blocks wide; the window also shrinks to fit the screen (ShowKeyBlock).
local SLOT_W, SLOT_H, GAP = 76, 80, 6
local KEY_STRIP = 16

-- What "Place it" will do to each place, shown ON the picture (Rob, 5 Oct 2026: the dry run in chat was
-- "een lange lijst … geen idee wat ik daar op zou moeten letten"). Border colour per action.
local PLAN_BORDER = {
	place = { 0.25, 0.85, 0.35 },   -- green: goes here
	replace = { 1.0, 0.55, 0.1 },   -- orange: replaces what is there now
	refuse = { 0.95, 0.25, 0.25 },  -- red: left alone, MH cannot put it back
}

local function SlotTooltip(btn)
	local d = btn.data
	if not d then
		return
	end
	GameTooltip:SetOwner(btn, "ANCHOR_RIGHT")
	if d.spellID then
		GameTooltip:SetSpellByID(d.spellID)
		GameTooltip:AddLine(" ")
	elseif d.cmdLabel then
		GameTooltip:AddLine(d.cmdLabel, 1, 1, 1) -- a Forever pet command (24 Nov 2026)
	end
	GameTooltip:AddLine(KeyLabel(d.key) .. " · " .. ns:L(d.task), 1, 0.82, 0)
	if d.fixed then
		GameTooltip:AddLine(ns:L("KEYBLOCK_FIXED_HINT"), 0.8, 0.8, 0.8, true)
		if d.fixedWhy and (d.fixed == "trinket" or d.fixed == "trinket2") then
			-- 24 Nov 2026: why this place stays empty, with the trinket you wear in that slot (if any).
			local link = GetInventoryItemLink and GetInventoryItemLink("player", d.fixed == "trinket2" and 14 or 13)
			GameTooltip:AddLine(link and ns:L("KEYBLOCK_TRINKET_PASSIVE_FMT"):format(link) or ns:L("KEYBLOCK_TRINKET_NONE"),
				1, 0.6, 0.2, true)
		end
	elseif not d.spellID and not d.cmdLabel then
		GameTooltip:AddLine(ns:L("KEYBLOCK_FREE_HINT"), 0.8, 0.8, 0.8, true)
	end
	local r = d.plan
	if r then
		GameTooltip:AddLine(" ")
		if (r.action == "place" or r.action == "clear") and r.replaces and r.moveTo then
			GameTooltip:AddLine(ns:L("KEYBLOCK_TIP_MOVES_FMT"):format(r.replaces.name or "?", r.moveTo.bar, r.moveTo.button),
				1, 0.6, 0.2, true)
		elseif r.action == "place" and r.replaces then
			GameTooltip:AddLine(ns:L("KEYBLOCK_TIP_REPLACES_FMT"):format(r.replaces.name or "?"), 1, 0.6, 0.2, true)
		elseif r.action == "place" then
			GameTooltip:AddLine(ns:L("KEYBLOCK_TIP_PLACE"), 0.4, 0.9, 0.45, true)
		elseif r.action == "refuse" then
			-- The player's language; `why` stays English for /mh block why and the chat dry run.
			local why = r.why or ""
			if r.whyKey then
				why = ns:L(r.whyKey):format(r.whyArg or "?")
			end
			GameTooltip:AddLine(ns:L("KEYBLOCK_TIP_REFUSE_FMT"):format(why), 1, 0.35, 0.35, true)
		elseif r.action == "keep" then
			GameTooltip:AddLine(ns:L("KEYBLOCK_TIP_KEEP"), 0.7, 0.7, 0.7, true)
		end
	end
	GameTooltip:Show()
end

local function MakeSlot(parent)
	local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
	b:SetSize(SLOT_W, SLOT_H)
	b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = ns.EdgeSize() })
	b:SetBackdropColor(0.10, 0.11, 0.14, 0.95)
	b:SetBackdropBorderColor(0.30, 0.32, 0.38, 1)
	-- The key on its own strip, so nothing is ever drawn over it.
	b.keyBg = b:CreateTexture(nil, "BACKGROUND", nil, 1)
	b.keyBg:SetPoint("TOPLEFT", 1, -1)
	b.keyBg:SetPoint("TOPRIGHT", -1, -1)
	b.keyBg:SetHeight(KEY_STRIP)
	b.keyBg:SetColorTexture(0, 0, 0, 0.45)
	b.key = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	b.key:SetPoint("TOPLEFT", 4, -3)
	b.key:SetPoint("TOPRIGHT", -4, -3)
	b.key:SetJustifyH("LEFT")
	b.key:SetWordWrap(false)
	b.key:SetTextColor(1, 0.82, 0)
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetSize(36, 36)
	b.icon:SetPoint("TOP", 0, -(KEY_STRIP + 5))
	b.task = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	b.task:SetPoint("BOTTOMLEFT", 3, 5)
	b.task:SetPoint("BOTTOMRIGHT", -3, 5)
	b.task:SetJustifyH("CENTER")
	b.task:SetWordWrap(false)
	b:SetScript("OnEnter", SlotTooltip)
	b:SetScript("OnLeave", GameTooltip_Hide)
	return b
end

local function Ensure()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperKeyBlock", UIParent, "BackdropTemplate")
	f:SetFrameStrata("DIALOG")
	f:SetBackdrop({
		bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
		tile = true, tileSize = 32, edgeSize = 32,
		insets = { left = 11, right = 12, top = 12, bottom = 11 },
	})
	f:SetBackdropColor(0.05, 0.05, 0.08, 0.97)
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", 22, -18)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	f.intro = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	f.intro:SetPoint("TOPLEFT", 22, -42)
	f.intro:SetPoint("RIGHT", -470, 0) -- room for the layout switch on the right (styleBtn, -150 / 300 wide)
	f.intro:SetJustifyH("LEFT")

	local barW = 4 * SLOT_W + 3 * GAP
	SyncLayout()
	f.bars, f.slots = {}, {}
	for i, bar in ipairs(BLOCK) do
		local col = CreateFrame("Frame", nil, f)
		col:SetSize(barW, 3 * SLOT_H + 2 * GAP + 18)
		col:SetPoint("TOPLEFT", 22 + (i - 1) * (barW + 22), -86)
		col.head = col:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		col.head:SetPoint("TOPLEFT", 0, 0)
		f.bars[bar.id] = col
		for n, slot in ipairs(bar.slots) do
			local b = MakeSlot(col)
			local r, c = math.floor((n - 1) / 4), (n - 1) % 4
			b:SetPoint("TOPLEFT", c * (SLOT_W + GAP), -18 - r * (SLOT_H + GAP))
			f.slots[slot.key] = b
			-- 24 Nov 2026: also by place, so the same buttons show the old block or 12 x 4 (other key names).
			f.slotAt = f.slotAt or {}
			f.slotAt[bar.id] = f.slotAt[bar.id] or {}
			f.slotAt[bar.id][n] = b
		end
	end
	f:SetSize(22 * 2 + #BLOCK * barW + (#BLOCK - 1) * 22, 86 + 3 * SLOT_H + 2 * GAP + 18 + 170)

	f.unplaced = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.unplaced:SetPoint("BOTTOMLEFT", 22, 124)
	f.unplaced:SetPoint("RIGHT", -22, 0)
	f.unplaced:SetJustifyH("LEFT")
	f.foot = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.foot:SetPoint("BOTTOMLEFT", 22, 48)
	f.foot:SetPoint("RIGHT", -22, 0)
	f.foot:SetJustifyH("LEFT")

	-- Step 2 (5 Oct 2026): the dry run, the real thing, and the way back — in the window, where the
	-- player decides, with the outcome said here too (chat is a record, not an answer in place).
	-- The text fits its button (Rob, 22 Oct 2026: "Cheat sheet (code for the website)" ran past the button's edge). The
	-- buttons stay 200 wide in their row; a text that is wider gets smaller letters, down to 0.65. Hooked on SetText,
	-- because some of these change their text later (the layout name in "Put … back").
	local function FitText(b)
		local fs = b.GetFontString and b:GetFontString()
		if not (fs and fs.SetTextScale) then
			return
		end
		fs:SetTextScale(1)
		local room = (b:GetWidth() or 200) - 14
		local w = fs:GetStringWidth() or 0
		if w > room and w > 0 then
			fs:SetTextScale(math.max(0.65, room / w))
		end
	end
	local function Btn(key, x, onClick)
		local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		b:SetSize(200, 22)
		b:SetPoint("BOTTOMLEFT", x, 18)
		hooksecurefunc(b, "SetText", FitText)
		b:SetText(ns:L(key))
		b:SetScript("OnClick", onClick)
		return b
	end
	-- Once placed, the same button adds what is new ("Bijwerken"): one place to look, never both at once.
	f.placeBtn = Btn("KEYBLOCK_BTN_PLACE", 22, function()
		if GetSnap() then
			-- 26 Nov 2026: Update also puts back what the snapshot had on a slot that is empty now (Rob's War Stomp:
			-- "Ik kan wel hem terugslepen … maar dat is niet doen"). Never lifts anything.
			local _, back = ns.KeyBlockRestore(true)
			local ok, added, names = ns.KeyBlockUpdate()
			if ok then
				Refresh(f)
				f.foot:SetText(added and added > 0
					and ns:L("KEYBLOCK_UPDATE_DONE_FMT"):format(table.concat(names, ", "))
					or ((back or 0) > 0 and ns:L("KEYBLOCK_RESTORE_FMT"):format(back))
					or ns:L("KEYBLOCK_UPDATE_NOTHING"))
			end
		elseif ns.KeyBlockPlace() then
			Refresh(f)
			f.foot:SetText(ns:L("KEYBLOCK_PLACED_DONE"))
		end
	end)
	-- New spells: ask / automatic / never. Click to switch.
	f.modeBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.modeBtn:SetSize(300, 20)
	-- -150 (was -120), 16 Nov 2026 (Rob via sparring: "allemaal"; his 21.webp of 14 Nov): "Dock to window" (DialogPopup.lua,
	-- TOPRIGHT -38, as wide as its text, ~90 px in English) touched this button's right edge. AFGELEID from the anchors: the
	-- dock's left edge sits near -130; a German/French label is wider, so 20 px spare. Room on the left: with 4 blocks the
	-- window is ~1398 px, the guide button ends at 460, the old-bars button now starts near 698.
	f.modeBtn:SetPoint("TOPRIGHT", -150, -16)
	f.modeBtn:SetScript("OnClick", function()
		NextMode()
		Refresh(f)
	end)
	-- 24 Nov 2026 (Rob via Sparring 24-11: "Ja, er moet een knop komen, want dit was wel lastig. En anderen weten
	-- inderdaad de commando's ook niet zo"): the layout switch, one click after a question. Under the New spells button:
	-- the top row is full (guide 260-460, Why these keys? 475-675, old bars from ~698), and the intro makes room on the
	-- right (see f.intro). Shown only where 12 x 4 exists for this character (Refresh).
	f.styleBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.styleBtn:SetSize(300, 20)
	f.styleBtn:SetPoint("TOPRIGHT", -150, -40)
	f.styleBtn:SetScript("OnClick", function()
		ns.KeyBlockAskSwitchStyle()
	end)
	f.styleBtn:Hide()
	-- Bars 2 and 3 back on screen, or hidden again (only while the block layout is on).
	f.oldBarsBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.oldBarsBtn:SetSize(240, 20)
	f.oldBarsBtn:SetPoint("RIGHT", f.modeBtn, "LEFT", -10, 0)
	f.oldBarsBtn:SetScript("OnClick", function()
		if not ns.MH_EditModeOldBars then
			return
		end
		local _, _, hidden = ns.MH_EditModeKeyBlockState()
		local ok, msg = ns.MH_EditModeOldBars(hidden)
		Refresh(f)
		f.foot:SetText(msg or "")
		if ok then
			f.reloadBtn:Show()
		end
	end)
	f.undoBtn = Btn("KEYBLOCK_BTN_UNDO", 22 + 210, function()
		if ns.KeyBlockUndo() then
			Refresh(f)
			f.foot:SetText(ns:L("KEYBLOCK_UNDO_DONE"))
		end
	end)
	-- Step 2b: the bars themselves, through Edit Mode. Both ways need a /reload, so after either
	-- the button turns into one: a change that only settles after a reload must say so where you click.
	local function NeedReload(ok, msg)
		f.foot:SetText(msg or "")
		if ok then
			f.reloadBtn:Show()
			-- The next step in the middle of the screen, not only in small print under the picture and in
			-- chat. Rob, 5 Oct 2026, on his Prot: "iemand anders is absoluut een noob … chat leest bijna
			-- niemand … ik weet niet wat ik moet doen nu".
			if StaticPopupDialogs and StaticPopup_Show then
				local d = StaticPopupDialogs["MH_KEYBLOCK_RELOAD"] or {
					text = "%s",
					OnAccept = function()
						ns.KeyBlockReloadAndReopen()
					end,
					timeout = 0,
					whileDead = true,
					hideOnEscape = true,
					preferredIndex = 3,
				}
				d.button1 = ns:L("KEYBLOCK_BTN_RELOAD")
				d.button2 = ns:L("KEYBLOCK_NEW_LATER")
				StaticPopupDialogs["MH_KEYBLOCK_RELOAD"] = d
				local pop = StaticPopup_Show("MH_KEYBLOCK_RELOAD", ns:L("KEYBLOCK_RELOAD_POPUP"))
				-- Above the key block window (both are DIALOG strata otherwise).
				if pop and pop.SetFrameStrata then
					pop:SetFrameStrata("FULLSCREEN_DIALOG")
				end
			end
		end
		if f.UpdateLayoutUndo then
			f.UpdateLayoutUndo()
		end
	end
	-- The way back NAMES the layout it puts back. Rob, 5 Oct 2026, pressing it on his Hunter: "waarom zegt
	-- hij iets over twelve retro?" — the block layout he undid was his Paladin's account layout, and a
	-- button called "my bars back" gave no hint of that. Grey when there is nothing to put back.
	-- Per layout since 5 Oct evening: it names THIS character's active layout, and is grey unless MH
	-- arranged that one (Rob's Paladin was offered "Put Oak back", his Hunter's layout).
	function f.UpdateLayoutUndo()
		local name, on, _, shared = ns.MH_EditModeKeyBlockState()
		if on then
			-- A shared (account) layout arranged by another character: Rob, 5 Oct 2026 on his Warlock on
			-- "twelve retro" ("ik zal iets verkeerd hebben, maar ik snap het niet"). Nothing was wrong, but the
			-- button never said that putting it back changes every character on that layout.
			local key = shared and "KEYBLOCK_BTN_LAYOUT_UNDO_SHARED_FMT" or "KEYBLOCK_BTN_LAYOUT_UNDO_FMT"
			f.layoutUndoBtn:SetText(ns:L(key):format(tostring(name)))
			f.layoutUndoBtn:Enable()
		else
			f.layoutUndoBtn:SetText(ns:L("KEYBLOCK_BTN_LAYOUT_UNDO"))
			f.layoutUndoBtn:Disable()
		end
	end
	-- On a preset (Modern/Classic) the same button first makes this spec a layout of its own.
	f.layoutBtn = Btn("KEYBLOCK_BTN_LAYOUT", 22 + 2 * 210, function()
		local _, _, _, onPreset = ns.MH_EditModeKeyBlockState()
		if onPreset and ns.MH_EditModeMakeOwnLayout then
			NeedReload(ns.MH_EditModeMakeOwnLayout())
		else
			NeedReload(ns.MH_EditModeApplyKeyBlock())
		end
	end)
	f.layoutUndoBtn = Btn("KEYBLOCK_BTN_LAYOUT_UNDO", 22 + 3 * 210, function()
		NeedReload(ns.MH_EditModeRestoreKeyBlock())
	end)
	-- Cheat sheet: a code for midnighthelper.com, to print or keep on a phone (route 1, 5 Oct 2026).
	f.exportBtn = Btn("KEYBLOCK_BTN_EXPORT", 22 + 4 * 210, function()
		ns.ShowKeyBlockExport()
	end)
	f.reloadBtn = Btn("KEYBLOCK_BTN_RELOAD", 22 + 5 * 210, function()
		ns.KeyBlockReloadAndReopen()
	end)
	f.reloadBtn:SetWidth(120)
	f.reloadBtn:Hide()

	-- Step-by-step guide (Rob, 5 Oct 2026, first look on his level-90 Hunter: "hele kleine letters … ik
	-- weet eigenlijk niet zo goed waar ik moet beginnen. Kan er een scherm komen die we aan of uit kunnen
	-- zetten met de stappen?"). A panel above the window in large type: each step, a tick once it is done,
	-- and a button that does exactly what the window's own button does.
	-- 24 Nov 2026: "Why these keys?" (12 x 4, Forever). Between the guide button (ends at 460) and the old-bars button
	-- (starts near 698 when shown): 200 px fits. Shown only with the 12 x 4 layout (Refresh).
	f.whyBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.whyBtn:SetSize(200, 20)
	f.whyBtn:SetPoint("TOPLEFT", 475, -16)
	f.whyBtn:SetText(ns:L("KEYGUIDE_BTN"))
	f.whyBtn:SetScript("OnClick", function()
		if ns.ShowKeyBlockWhy then
			ns.ShowKeyBlockWhy()
		end
	end)
	f.whyBtn:Hide()
	f.guideBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.guideBtn:SetSize(200, 20)
	f.guideBtn:SetPoint("TOPLEFT", 260, -16)
	f.guideBtn:SetScript("OnClick", function()
		ns.db = ns.db or {}
		ns.db.keyBlockGuideHidden = not ns.db.keyBlockGuideHidden
		Refresh(f)
	end)

	local g = CreateFrame("Frame", "MidnightHelperKeyBlockGuide", f, "BackdropTemplate")
	g:SetSize(760, 60)
	g:SetPoint("BOTTOM", f, "TOP", 0, 6)
	g:SetBackdrop({
		bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
		tile = true, tileSize = 32, edgeSize = 32,
		insets = { left = 11, right = 12, top = 12, bottom = 11 },
	})
	g:SetBackdropColor(0.05, 0.05, 0.08, 0.97)
	-- 16 Nov 2026 (Rob via sparring: "allemaal"; his 21.webp of 14 Nov): the missing-buff line ("Frost Armor is not on
	-- you …") showed through step 5. Both frames are DIALOG strata over that HIGH icon, so it is not the layer: the
	-- dialog background texture itself lets light through (AFGELEID). A solid colour under it, inside the gold border.
	g.solid = g:CreateTexture(nil, "BACKGROUND", nil, -8)
	g.solid:SetPoint("TOPLEFT", 11, -12)
	g.solid:SetPoint("BOTTOMRIGHT", -12, 11)
	g.solid:SetColorTexture(0.05, 0.05, 0.08, 1)
	g.title = g:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
	g.title:SetPoint("TOPLEFT", 22, -18)
	g.rows = {}
	local function DoStep(which)
		if which == "place" then
			f.placeBtn:Click()
		elseif which == "layout" then
			f.layoutBtn:Click()
		elseif which == "pad" and ns.MH_PadKeysApply then
			ns.MH_PadKeysApply(true)
			Refresh(f)
		elseif which == "card" and ns.ShowPlayCardWindow then
			ns.ShowPlayCardWindow()
		elseif which == "sheet" then
			ns.ShowKeyBlockExport()
		end
	end
	for i = 1, 6 do
		local r = CreateFrame("Frame", nil, g)
		r:SetSize(716, 40)
		r:SetPoint("TOPLEFT", 22, -54 - (i - 1) * 44)
		r.mark = r:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
		r.mark:SetPoint("LEFT", 0, 0)
		r.mark:SetWidth(34)
		-- The tick as a real texture: a |T…|t escape in a 34-px font string was cut off and showed as
		-- "|TI…" on Rob's screen (5 Oct 2026).
		r.check = r:CreateTexture(nil, "OVERLAY")
		r.check:SetSize(26, 26)
		r.check:SetPoint("LEFT", 4, 0)
		r.check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
		r.check:Hide()
		r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
		r.text:SetPoint("LEFT", 40, 0)
		r.text:SetPoint("RIGHT", -150, 0)
		r.text:SetJustifyH("LEFT")
		r.btn = CreateFrame("Button", nil, r, "UIPanelButtonTemplate")
		r.btn:SetSize(140, 26)
		r.btn:SetPoint("RIGHT", 0, 0)
		r.btn:SetScript("OnClick", function(self)
			DoStep(self.which)
		end)
		g.rows[i] = r
	end
	g:SetHeight(54 + 6 * 44 + 16)
	f.guide = g

	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	else
		tinsert(UISpecialFrames, f:GetName())
	end
	-- 17 Nov 2026, WoW Forever only: style A, like the overview (ForeverStyle.lua S.SkinWindow). Retail unchanged.
	if ns.IS_FOREVER and ns.ForeverStyle and ns.ForeverStyle.SkinOnShow then
		ns.ForeverStyle.SkinOnShow(f)
	end
	win = f
	return f
end

--- Fill the guide: what is done, what is next. The first step not done is the one to do now (gold).
local function UpdateGuide(f)
	local g = f.guide
	if not g then
		return
	end
	local hide = ns.db and ns.db.keyBlockGuideHidden
	f.guideBtn:SetText(ns:L(hide and "KEYBLOCK_GUIDE_SHOW" or "KEYBLOCK_GUIDE_HIDE"))
	g:SetShown(not hide)
	if hide then
		return
	end
	local placed = GetSnap() ~= nil
	-- Not `a and a()`: the `and` would keep only the first of the four results (lint [12]).
	local layoutOn, onPreset = false, false
	if ns.MH_EditModeKeyBlockState then
		local _, on, _, preset = ns.MH_EditModeKeyBlockState()
		layoutOn, onPreset = on, preset
	end
	local steps = {
		{ text = "KEYBLOCK_GUIDE_1", done = placed, which = "place", btn = "KEYBLOCK_GUIDE_DO" },
		-- Not done on a preset or a SHARED account layout, even when that layout is a block (Rob, 5 Oct 2026,
		-- on Anna and Anna, both on his Paladin's "twelve retro": "als we vaker twelve retro tegen komen
		-- op een andere character dan moeten we dat zien te voorkomen!"). The step then offers a layout of this
		-- character's own, so nothing it changes reaches the others.
		{ text = onPreset and "KEYBLOCK_GUIDE_2_PRESET" or "KEYBLOCK_GUIDE_2", done = layoutOn and not onPreset, which = "layout",
			btn = "KEYBLOCK_GUIDE_DO" },
		{ text = "KEYBLOCK_GUIDE_3", which = "pad", btn = "KEYBLOCK_GUIDE_DO", optional = true },
		{ text = "KEYBLOCK_GUIDE_4", which = "card", btn = "KEYBLOCK_GUIDE_OPEN" },
		{ text = "KEYBLOCK_GUIDE_5", which = "sheet", btn = "KEYBLOCK_GUIDE_OPEN", optional = true },
		{ text = "KEYBLOCK_GUIDE_6" },
	}
	-- A step whose window is not loaded is left out, so no button sits there doing nothing on click (WoW Forever
	-- had no "How you play" window; Rob, 6 Nov 2026: "doe b"). The steps after it move up one number.
	for i = #steps, 1, -1 do
		if steps[i].which == "card" and not ns.ShowPlayCardWindow then
			table.remove(steps, i)
		end
	end
	for i = #steps + 1, #g.rows do
		g.rows[i]:Hide()
	end
	g:SetHeight(54 + #steps * 44 + 16)
	g.title:SetText(ns:L("KEYBLOCK_GUIDE_TITLE"))
	local current
	for i, s in ipairs(steps) do
		local r = g.rows[i]
		r:Show()
		local isNext = not current and not s.done and not s.optional and s.which ~= nil
		if isNext then
			current = i
		end
		r.check:SetShown(s.done and true or false)
		if s.done then
			r.mark:SetText("")
		else
			r.mark:SetText(isNext and ("|cffffd100" .. i .. "|r") or ("|cff9d9d9d" .. i .. "|r"))
		end
		local col = s.done and "|cff9d9d9d" or (isNext and "|cffffffff" or "|cffd0d0d0")
		r.text:SetText(col .. ns:L(s.text) .. "|r")
		if s.which then
			r.btn.which = s.which
			r.btn:SetText(ns:L(s.btn))
			r.btn:Show()
			r.btn:SetEnabled(not s.done)
		else
			r.btn:Hide()
		end
	end
end

Refresh = function(f)
	local res, class = Build()
	local bars = ns.KeyBlockBars()
	-- Before placing: what "Place it" would do, per place. After placing, the picture is just the block.
	local placed = GetSnap()
	local planBy = {}
	if not placed then
		local rows = PlacePlan()
		for _, r in ipairs(rows or {}) do
			planBy[r.key] = r
		end
	end
	f.title:SetText(ns:L("KEYBLOCK_TITLE"))
	f.placeBtn:SetText(ns:L(GetSnap() and "KEYBLOCK_BTN_UPDATE" or "KEYBLOCK_BTN_PLACE"))
	f.modeBtn:SetText(ns:L("KEYBLOCK_MODE_FMT"):format(ns:L("KEYBLOCK_MODE_" .. ns.KeyBlockNewMode():upper())))
	local _, layoutOn, oldHidden, onPreset = ns.MH_EditModeKeyBlockState()
	f.layoutBtn:SetText(ns:L(onPreset and "KEYBLOCK_BTN_OWN_LAYOUT" or "KEYBLOCK_BTN_LAYOUT"))
	if f.whyBtn then
		f.whyBtn:SetShown(LayoutName() == "12x4")
	end
	if f.styleBtn then
		local can = ns.KeyBlockCanUse12 and ns.KeyBlockCanUse12()
		f.styleBtn:SetShown(can or LayoutName() == "12x4")
		f.styleBtn:SetText(ns:L("KEYBLOCK_STYLE_BTN_FMT"):format(ns:L(LayoutName() == "12x4" and "KEYBLOCK_STYLE_12_SHORT"
			or "KEYBLOCK_STYLE_OLD_SHORT")))
	end
	if layoutOn then
		f.oldBarsBtn:SetText(ns:L(oldHidden and "KEYBLOCK_BTN_OLDBARS_SHOW" or "KEYBLOCK_BTN_OLDBARS_HIDE"))
		f.oldBarsBtn:Show()
	else
		f.oldBarsBtn:Hide()
	end
	-- 25 Nov 2026 (Rob's screenshot: "This is a picture … Nothing on your bars changes" above "The key block is on your
	-- bars"; Rob via Sparring: "ja dat mag de bouwchat"): once the block is placed, the intro says so.
	f.intro:SetText(res and ns:L(placed and "KEYBLOCK_INTRO_PLACED" or "KEYBLOCK_INTRO") or ns:L("KEYBLOCK_NO_DATA"))
	for _, bar in ipairs(BLOCK) do
		f.bars[bar.id].head:SetText(ns:L("KEYBLOCK_BAR_FMT"):format(bar.id, bars[bar.id]))
		for n, slot in ipairs(bar.slots) do
			local b = (f.slotAt and f.slotAt[bar.id] and f.slotAt[bar.id][n]) or f.slots[slot.key]
			local hit = res and res.occ[slot.key]
			local data = { key = slot.key, task = slot.task, fixed = slot.fixed }
			b.key:SetText(KeyLabel(slot.key))
			b.icon:SetTexture(nil)
			b.icon:SetDesaturated(false)
			b.icon:SetAlpha(1)
			local info = bar.own and BarInfo(bars[bar.id])
			if info then
				-- Block D shows what really stands on that button of your bar 4: it is yours, MH only binds.
				local actSlot = info.first + ButtonFor(n) - 1
				local tex = GetActionTexture and GetActionTexture(actSlot)
				local kind, id = Occupant(actSlot)
				b.icon:SetTexture(tex)
				b.task:SetText(kind and ((kind == "macro" and GetActionText(actSlot)) or OccupantName(kind, id))
					or ns:L(slot.task))
				b.task:SetTextColor(kind and 0.9 or 0.5, kind and 0.9 or 0.5, kind and 0.9 or 0.5)
				if kind == "spell" and ns.IsHealerSoloSpell and ns.IsHealerSoloSpell(id) then
					b:SetBackdropBorderColor(0.85, 0.25, 0.2, 1) -- a healer's "fight alone" spell (HealerSolo.lua)
				else
					b:SetBackdropBorderColor(0.45, 0.35, 0.6, 1)
				end
			elseif hit then
				local name, icon, shown = SpellView(hit.spell.id)
				data.spellID = shown
				-- A Forever pet command: its own label and icon, not the summon spell it needs (24 Nov 2026).
				if hit.spell.label then
					name, icon = hit.spell.label, hit.spell.iconTex or icon
					data.spellID, data.cmdLabel = nil, hit.spell.label
				end
				b.icon:SetTexture(icon or 134400)
				b.task:SetText(name)
				b.task:SetTextColor(1, 1, 1)
				-- Rob, 6 Oct 2026 (Resto Druid): "welke knop als ik alleen moet vechten?" A healer's damage spells get a red
				-- border, from the same list as the play card's "How you fight alone" (HealerSolo.lua).
				if ns.IsHealerSoloSpell and (ns.IsHealerSoloSpell(hit.spell.id) or ns.IsHealerSoloSpell(shown)) then
					b:SetBackdropBorderColor(0.85, 0.25, 0.2, 1)
				else
					b:SetBackdropBorderColor(0.55, 0.45, 0.15, 1)
				end
			elseif slot.fixed == "trinket" or slot.fixed == "trinket2" then
				-- 24 Nov 2026 (Rob's Prot Paladin, Midnight 12 x 4: Ctrl-X and Ctrl-V empty on the bars while the picture
				-- showed a trinket): the picture showed whatever trinket you WEAR (slot 13/14), but placing only puts one
				-- you can PRESS (UsableTrinkets: a Use: effect, 5 Oct 2026). Same rule here, so the picture does not
				-- promise a button that "Place it" will not make. A passive trinket: no icon, the reason in the tooltip.
				local want, why = FixedWant(slot.fixed)
				local tex = want and want.id and ((C_Item and C_Item.GetItemIconByID and C_Item.GetItemIconByID(want.id))
					or (GetItemIcon and GetItemIcon(want.id)))
				b.icon:SetTexture(tex)
				data.fixedWhy = (not want) and why or nil
				b.task:SetText(ns:L(slot.task))
				b.task:SetTextColor(0.85, 0.85, 0.85)
				b:SetBackdropBorderColor(0.35, 0.55, 0.45, 1)
			elseif slot.fixed then
				b.task:SetText(ns:L(slot.task))
				b.task:SetTextColor(0.85, 0.85, 0.85)
				b:SetBackdropBorderColor(0.35, 0.55, 0.45, 1)
			else
				b.task:SetText(ns:L(slot.task))
				b.task:SetTextColor(0.5, 0.5, 0.5)
				b:SetBackdropBorderColor(0.25, 0.27, 0.32, 1)
			end
			local r = planBy[slot.key]
			data.plan = r
			local col = r and (((r.action == "place" or r.action == "clear") and r.replaces and PLAN_BORDER.replace)
				or PLAN_BORDER[r.action])
			if col then
				b:SetBackdropBorderColor(col[1], col[2], col[3], 1)
			elseif r and (r.action == "keep" or r.action == "skip") then
				b:SetBackdropBorderColor(0.4, 0.4, 0.42, 1)
			end
			b.data = data
		end
	end
	-- Spells this character knows that MH has no role for. 5 Oct 2026, Carola's Balance Druid: Fury of
	-- Elune (in the Single-Button Assistant) had no place, and the window said "every spell MH knows has a
	-- place" -- true and useless, because MH did not know it. Same list as /mh binds (Spec 32 §1e).
	local unknownTxt = ""
	-- A Forever block asks its own class table (ForeverBlock.lua); the Midnight lists do not know its spells.
	local unclassified = (res and res.forever and ns.ForeverBlockUnlisted) or ns.KeybindUnclassified
	if res and unclassified then
		local okU, unknown = pcall(unclassified)
		if okU and type(unknown) == "table" and #unknown > 0 then
			unknownTxt = "  " .. ns:L("KEYBLOCK_UNKNOWN_FMT"):format(#unknown, table.concat(unknown, ", "))
		end
	end
	-- The unknown ones are in res.unplaced too (they go to block D), but the red line already names them.
	local names = {}
	for _, s in ipairs(res and res.unplaced or {}) do
		if not s.unknown then
			names[#names + 1] = (SpellView(s.id))
		end
	end
	if res and #names > 0 then
		f.unplaced:SetText(ns:L("KEYBLOCK_UNPLACED_FMT"):format(#names, table.concat(names, ", ")) .. unknownTxt)
	elseif res then
		f.unplaced:SetText((unknownTxt ~= "" and "" or ns:L("KEYBLOCK_UNPLACED_NONE")) .. unknownTxt)
	else
		f.unplaced:SetText("")
	end
	-- Say up front what "Place it" would do, so the button is never a surprise.
	local foot
	if placed then
		foot = ns:L("KEYBLOCK_PLACED_STATE")
		local s = GetSnap()
		if s and s.gameKeys and #s.gameKeys > 0 then
			foot = foot .. "|n|cffffaa33" .. GameKeysLine("KEYBLOCK_GAMEKEYS_PLACED_FMT", s.gameKeys) .. "|r"
		end
	else
		foot = ns.KeyBlockPreview(true) .. "|n" .. ns:L("KEYBLOCK_LEGEND")
	end
	-- A healer: what the red border means (HealerSolo.lua). In the legend, where the other border colours are explained.
	if res and ns.IsHealerSoloSpec and ns.IsHealerSoloSpec() then
		foot = foot .. "|n|cffff7766" .. ns:L("KEYBLOCK_SOLO_LEGEND") .. "|r"
	end
	-- A hidden block bar means keys that press buttons nobody can see (Rob's Hunter, 5 Oct 2026). That
	-- warning was chat-only; it belongs where the player is looking.
	local hidden = {}
	for _, id in ipairs({ "D", "A", "B", "C" }) do
		if BarShown(bars[id]) == false then
			hidden[#hidden + 1] = tostring(bars[id])
		end
	end
	if #hidden > 0 then
		foot = "|cffff6060" .. ns:L("KEYBLOCK_BARS_HIDDEN_FMT"):format(table.concat(hidden, ", ")) .. "|r|n" .. foot
	end
	f.foot:SetText(foot)
	if f.UpdateLayoutUndo then
		f.UpdateLayoutUndo()
	end
	UpdateGuide(f)
end

function ns.ShowKeyBlock()
	local f = Ensure()
	-- Four blocks are wide: never wider than the screen.
	local w = f:GetWidth()
	local room = UIParent:GetWidth() * 0.96
	f:SetScale((w > room) and (room / w) or 1)
	f:ClearAllPoints()
	-- With the guide shown above it, the window sits low so both fit on the screen.
	if ns.db and ns.db.keyBlockGuideHidden then
		f:SetPoint("CENTER")
	else
		f:SetPoint("BOTTOM", UIParent, "BOTTOM", 0, 30)
	end
	Refresh(f)
	f:Show()
end

--- /mh block style [old|12x4] (24 Nov 2026, Forever only): the switch between the old block and "12 x 4". Never while
--- the block is placed (its keys and buttons are the old layout's: undo first, so nothing is left bound to a key that
--- no longer exists), never in combat, and 12x4 only for a class whose table has keys12.
function ns.KeyBlockSetStyle(arg)
	local p = "|cffffcc00Midnight Helper:|r "
	arg = (arg or ""):lower():gsub("%s", "")
	if arg == "12" or arg == "12*4" or arg == "new" then
		arg = "12x4"
	end
	if arg == "" then
		print(p .. ns:L("KEYBLOCK_STYLE_NOW_FMT"):format(ns:L(LayoutName() == "12x4" and "KEYBLOCK_STYLE_12" or "KEYBLOCK_STYLE_OLD")))
		return
	end
	-- 24 Nov 2026: Midnight has 12 x 4 too (its own role-to-key table, ANCHOR12/CATEGORY12 above).
	if arg ~= "old" and arg ~= "12x4" then
		print(p .. ns:L("KEYBLOCK_STYLE_USAGE"))
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		print(p .. ns:L("KEYBLOCK_LAYOUT_COMBAT"))
		return
	end
	if GetSnap() then
		print(p .. ns:L("KEYBLOCK_STYLE_UNDO_FIRST"))
		return
	end
	if arg == "12x4" and ns.IS_FOREVER then
		local _, token = UnitClass("player")
		local cls = token and ns.FOREVER_BLOCK_CLASSES and ns.FOREVER_BLOCK_CLASSES[token]
		if not (cls and cls.keys12) then
			print(p .. ns:L("KEYBLOCK_STYLE_NO_TABLE"))
			return
		end
	end
	ns.db = ns.db or {}
	ns.db.keyBlock = ns.db.keyBlock or {}
	ns.db.keyBlock.style = (arg == "12x4") and "12x4" or nil
	SyncLayout()
	pcall(ns.KeyBlockArmBar1)
	local f = _G.MidnightHelperKeyBlock
	if f and f:IsShown() then
		Refresh(f)
	end
	print(p .. ns:L(arg == "12x4" and "KEYBLOCK_STYLE_SET_12" or "KEYBLOCK_STYLE_SET_OLD"))
	-- 24 Nov 2026 (Rob: "advies a"): keys are account-wide (GEMETEN: one bindings-cache.wtf for the Forever account),
	-- bars are per character. Say so here, and the login check below catches the characters that still hold the other.
	print("   " .. ns:L("KEYBLOCK_STYLE_ALLCHARS"))
end

--- Can this character use 12 x 4? Forever: its class table has keys12. Midnight: always (one table for all specs).
function ns.KeyBlockCanUse12()
	if not ns.IS_FOREVER then
		return true
	end
	local _, token = UnitClass("player")
	local cls = token and ns.FOREVER_BLOCK_CLASSES and ns.FOREVER_BLOCK_CLASSES[token]
	return (cls and cls.keys12) and true or false
end

--- The layout button (24 Nov 2026, Rob: "Ja, er moet een knop komen"): undo if placed, switch, place again if it was
--- placed. Nothing on the bars changes for a block that was not placed: only the picture follows. Never in combat.
--- @return boolean done
function ns.KeyBlockSwitchStyle(target)
	local p = "|cffffcc00Midnight Helper:|r "
	if InCombatLockdown and InCombatLockdown() then
		print(p .. ns:L("KEYBLOCK_LAYOUT_COMBAT"))
		return false
	end
	target = target or (LayoutName() == "12x4" and "old" or "12x4")
	if target == LayoutName() then
		return true
	end
	local wasPlaced = GetSnap() ~= nil
	if wasPlaced and not ns.KeyBlockUndo() then
		return false
	end
	ns.KeyBlockSetStyle(target)
	if LayoutName() ~= target then
		return false -- SetStyle said why (no table for this class, ...)
	end
	if wasPlaced then
		ns.KeyBlockPlace()
	end
	local f = _G.MidnightHelperKeyBlock
	if f and f:IsShown() then
		Refresh(f)
	end
	return true
end

--- The question first ("are you sure?"), with what will happen; texts set at show time (the player's language).
function ns.KeyBlockAskSwitchStyle()
	local target = LayoutName() == "12x4" and "old" or "12x4"
	local word = ns:L(target == "12x4" and "KEYBLOCK_STYLE_12_SHORT" or "KEYBLOCK_STYLE_OLD_SHORT")
	local msg = ns:L(GetSnap() and "KEYBLOCK_SWITCH_ASK_PLACED_FMT" or "KEYBLOCK_SWITCH_ASK_FMT"):format(word)
	local preview = GetSnap() and UndoPreviewLine()
	if preview then
		msg = msg .. "\n\n" .. preview
	end
	if not (StaticPopupDialogs and StaticPopup_Show) then
		ns.KeyBlockSwitchStyle(target)
		return
	end
	StaticPopupDialogs["MH_KEYBLOCK_SWITCH"] = StaticPopupDialogs["MH_KEYBLOCK_SWITCH"] or {
		text = "%s",
		timeout = 0,
		whileDead = true,
		hideOnEscape = true,
		preferredIndex = 3,
	}
	local d = StaticPopupDialogs["MH_KEYBLOCK_SWITCH"]
	d.button1 = ns:L("KEYBLOCK_SWITCH_YES")
	d.button2 = CANCEL or ns:L("KEYEXTRA_NO")
	d.OnAccept = function()
		ns.KeyBlockSwitchStyle(target)
	end
	local pop = StaticPopup_Show("MH_KEYBLOCK_SWITCH", msg)
	if pop and pop.SetFrameStrata then
		pop:SetFrameStrata("FULLSCREEN_DIALOG") -- above the key block window
	end
end

--- "Why these keys?" (24 Nov 2026; Rob via Sparring 24-11: "Dat gewoon voor iedereen weet dat een heal altijd op die knop
--- staat. Of een belangrijke attack altijd op die staat. … dat is altijd hetzelfde op welke class je ook speelt.").
--- The job per key of 12 x 4, no spell names; the facts per key are measured in docs/forever/KEYBLOCK12_TAKEN.md.
--- Heal = C (big) / Shift-C (quick): Rob "a". Its own window; Shift+scroll via DialogPopup.lua SCALABLE_WINDOWS.
local whyWin
function ns.ShowKeyBlockWhy()
	if whyWin then
		whyWin:SetShown(not whyWin:IsShown())
		return
	end
	local f = CreateFrame("Frame", "MidnightHelperKeyBlockWhy", UIParent, "BackdropTemplate")
	f:SetSize(600, 560)
	f:SetPoint("CENTER")
	f:SetFrameStrata("DIALOG")
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	if f.SetBackdrop then
		f:SetBackdrop({ bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
			edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border", tile = true, tileSize = 32, edgeSize = 24,
			insets = { left = 8, right = 8, top = 8, bottom = 8 } })
	end
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", 20, -18)
	f.title:SetText(ns:L("KEYGUIDE_TITLE"))
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	local sf = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	sf:SetPoint("TOPLEFT", 20, -48)
	sf:SetPoint("BOTTOMRIGHT", -36, 18)
	local child = CreateFrame("Frame", nil, sf)
	child:SetSize(540, 10)
	sf:SetScrollChild(child)
	local parts = {}
	local function add(text, font, gap, r, g, b)
		local fs = child:CreateFontString(nil, "OVERLAY", font)
		fs:SetWidth(540)
		fs:SetJustifyH("LEFT")
		fs:SetSpacing(3)
		fs:SetText(text)
		if r then
			fs:SetTextColor(r, g, b)
		end
		parts[#parts + 1] = { fs = fs, gap = gap }
	end
	-- Midnight: its own healer rule (C = emergency heal, heals stay on 1-3; Rob "a ja", 24 Nov 2026).
	add(ns:L(ns.IS_FOREVER and "KEYGUIDE_INTRO" or "KEYGUIDE_INTRO_MN"), "GameFontHighlight", 16)
	-- 24 Nov 2026: EXTRA = 5 interact + Shift-Space mount (ForeverKeyExtras.lua; Rob: "Je trekt op 5 en dat punt blijft").
	for _, part in ipairs({ "A", "SHIFT", "CTRL", "ALT", "EXTRA" }) do
		add(ns:L("KEYGUIDE_HEAD_" .. part), "GameFontNormal", 6, 1, 0.82, 0.2)
		-- Midnight's Ctrl row holds other things, and its mount is a random favourite (24 Nov 2026, Rob "A A A").
		local suffix = (not ns.IS_FOREVER and part ~= "ALT") and "_MN" or ""
		add(ns:L("KEYGUIDE_BAR_" .. part .. suffix), "GameFontHighlightSmall", 16, 0.9, 0.9, 0.9)
	end
	-- 27 Nov 2026 (Rob: "... en dan ga ik uit beervorm" → "akkoord"): a Druid's caster keys do nothing in a form now
	-- (ForeverBlock.lua form guard); what the "?" means, and the game's own autoUnshift setting as a tip (MH never sets it).
	local _, token = UnitClass("player")
	if ns.IS_FOREVER and token == "DRUID" then
		add(ns:L("KEYGUIDE_FORMS_HEAD"), "GameFontNormal", 6, 1, 0.82, 0.2)
		add(ns:L("KEYGUIDE_FORMS"), "GameFontHighlightSmall", 16, 0.9, 0.9, 0.9)
	end
	-- Positions from the measured heights, again after the Forever style changed the font (it does that on show).
	local function Layout()
		local y = 0
		for _, p in ipairs(parts) do
			p.fs:ClearAllPoints()
			p.fs:SetPoint("TOPLEFT", 0, -y)
			y = y + math.max(14, p.fs:GetStringHeight() or 14) + p.gap
		end
		child:SetHeight(y + 10)
	end
	Layout()
	f:HookScript("OnShow", function()
		Layout()
		if C_Timer and C_Timer.After then
			C_Timer.After(0.3, function()
				if f:IsShown() then
					Layout()
				end
			end)
		end
	end)
	if ns.IS_FOREVER and ns.ForeverStyle and ns.ForeverStyle.SkinOnShow then
		ns.ForeverStyle.SkinOnShow(f)
	end
	whyWin = f
	f:Show()
end

--- Which layout THIS character's bars were placed with (nil = not placed here). Old snapshots = the old block.
local function PlacedLayout()
	local snap = GetSnap()
	if not snap then
		return nil
	end
	return snap.layout or "old"
end
ns.KeyBlockPlacedLayout = PlacedLayout

--- Undo this character's block and place it again with the chosen layout (one click from the login warning).
local function FixLayout()
	local p = "|cffffcc00Midnight Helper:|r "
	if InCombatLockdown and InCombatLockdown() then
		print(p .. ns:L("KEYBLOCK_LAYOUT_COMBAT"))
		return false
	end
	if ns.KeyBlockUndo() and ns.KeyBlockPlace() then
		local f = _G.MidnightHelperKeyBlock
		if f and f:IsShown() then
			Refresh(f)
		end
		return true
	end
	return false
end
ns.KeyBlockFixLayout = FixLayout

if StaticPopupDialogs then
	StaticPopupDialogs["MH_KEYBLOCK_LAYOUT_MISMATCH"] = {
		text = "%s",
		button1 = ns:L("KEYBLOCK_MISMATCH_FIX"),
		button2 = ns:L("KEYBLOCK_MISMATCH_LATER"),
		OnAccept = function()
			FixLayout()
		end,
		timeout = 0,
		whileDead = true,
		hideOnEscape = true,
		preferredIndex = 3,
	}
end

--- Login check: this character's bars hold the other layout than the account's keys follow. Forever since 24 Nov;
--- Midnight too since Midnight got 12 x 4 the same day (its keys are account-wide as well: Rob's account
--- bindings-cache.wtf is from 14 Nov, every per-character file from 5-11 Oct; AFGELEID from those dates).
local function LayoutWord(name)
	return ns:L(name == "12x4" and "KEYBLOCK_STYLE_12_SHORT" or "KEYBLOCK_STYLE_OLD_SHORT")
end
local function CheckLayoutAtLogin()
	local placed = PlacedLayout()
	if not placed or placed == LayoutName() then
		return
	end
	local msg = ns:L("KEYBLOCK_MISMATCH_FMT"):format(LayoutWord(placed), LayoutWord(LayoutName()))
	print("|cffffcc00Midnight Helper:|r |cffff8080" .. msg .. "|r " .. ns:L("KEYBLOCK_MISMATCH_CMD"))
	-- 26 Nov 2026 (Sparring after Rob's lost food and drink): say BEFORE "Fix" what the undo takes off and what stays.
	local preview = UndoPreviewLine()
	if preview then
		msg = msg .. "\n\n" .. preview
	end
	-- Button texts at show time (the chosen language is not active yet when this file loads; Rob saw English buttons
	-- under Dutch text on the extras question, 24 Nov 2026 -- same build-time lookup here).
	local dlg = StaticPopupDialogs and StaticPopupDialogs["MH_KEYBLOCK_LAYOUT_MISMATCH"]
	if dlg then
		dlg.button1 = ns:L("KEYBLOCK_MISMATCH_FIX")
		dlg.button2 = ns:L("KEYBLOCK_MISMATCH_LATER")
	end
	if StaticPopup_Show then
		StaticPopup_Show("MH_KEYBLOCK_LAYOUT_MISMATCH", msg)
	end
end
ns.KeyBlockCheckLayoutAtLogin = CheckLayoutAtLogin -- the offline check calls it

do
	local loginEv = CreateFrame("Frame")
	local done = false
	loginEv:RegisterEvent("PLAYER_ENTERING_WORLD")
	loginEv:SetScript("OnEvent", function(self, event)
		if done then
			return
		end
		if event == "PLAYER_REGEN_ENABLED" then
			self:UnregisterEvent("PLAYER_REGEN_ENABLED")
		end
		if InCombatLockdown and InCombatLockdown() then
			self:RegisterEvent("PLAYER_REGEN_ENABLED")
			return
		end
		done = true
		if C_Timer and C_Timer.After then
			C_Timer.After(8, function()
				if not (InCombatLockdown and InCombatLockdown()) then
					CheckLayoutAtLogin()
					CheckKeys("login") -- 8 Dec 2026: keys that no longer press the block (Blizzard's reset)
				end
			end)
		else
			CheckLayoutAtLogin()
			CheckKeys("login")
		end
	end)
end

--- `/mh block why` — every place and why, in chat and in SavedVariables (Spec 30: a picture that
--- leaves a place empty must be able to say why).
--------------------------------------------------------------------------------
-- Cheat sheet for the website (5 Oct 2026, Rob: "iets wat ze kunnen uitprinten of op een ander scherm
-- zetten, zodat ze het kunnen leren" → route 1: a code to paste on midnighthelper.com).
--
-- 🔴 THE FORMAT IS A CONTRACT WITH THE WEBSITE, like MH-EXPORT (GearExport.lua):
--
--     MH-KEYBLOCK 1
--     char=<name>;class=<CLASSFILE>;specid=<id>;spec=<spec name>;bars=<D>,<A>,<B>,<C>;layout=<old|12x4>;game=<midnight|forever>
--     # block|key|task|kind|id|name
--     A|1|KEYBLOCK_T_MAIN|spell|19434|Aimed Shot
--
--   layout, game  added 25 Nov 2026 (Rob via Sparring: "ja op mijn advies bij 1 tot en met 4"; contract proposed to the
--                 site chat the same day). A code without `layout=` (every code from before) is the old block. With
--                 12x4: A = no modifier, B = Shift, C = Ctrl (each 1 2 3 4 Q E R F Z X C V), D = Alt (own bar). The
--                 Ctrl row differs per game (Forever bandage / mana potion, Midnight combat potion / trinket 2): the
--                 task field says which. The first line stays "MH-KEYBLOCK 1" on purpose, so an older site still reads it.
--                 ⚠️ Codes of 5.9.0 and 5.9.1 can already be 12x4 WITHOUT `layout=` (the site chat measured it in Rob's
--                 SV). A reader may infer the layout from the rows then: an A row with key Q, E, R or F, or any CTRL- key
--                 other than CTRL-1/2/3 (CTRL-4, -Q, -E, -R, -F, -Z, -X, -C, -V) = 12x4; a key 5, T, G or F1-F4 = old.
--                 NOT Z X C V on A: the old block has those on A too (BLOCK_OLD bar A above).
--   char   since 26 Nov 2026 in Forever the whole name, first name + surname ("Anna Example"; ShownName below). A
--          player whose characters share one first name could not tell them apart. Still free text, no new field.
--   block  D A B C (picture order; D = the player's own, bar 4)
--   key    WoW binding notation: 1, SHIFT-1, CTRL-1, ALT-Q, F1 ...
--   task   the place's task as a locale KEY (KEYBLOCK_T_*), so the site can label it in any language
--   kind   spell | item | macro | empty
--   id     spell or item id (empty for an empty place, or a macro that is not MH's own). Since 26 Nov 2026 an MH
--          Forever macro ("MH 1", "MH SHIFT-E" …) carries the id and client name of the spell it casts; kind stays macro.
--   name   as the client shows it; "|" becomes "/"
--
-- What a place holds: once the block is placed, what really stands on that button; before that, what
-- "Place it" would put there.
--
--   clicks  added 26 Nov 2026 (Rob via Sparring: "een printout … welke healknop op welke gedeelte … die ik naast me kan
--           leggen" → "liever geen aparte tweede code"): the click heals on your group frames, the same rows as the
--           click card (ClickCard.lua: the active DandersFrames profile, else MH's own layout). Header field
--           `clicks=<df|mh|none>`; after the key rows:
--     # click|mouse|source|kind|id|name|extra
--     K|MOUSE-ALT-L|mh|spell|774|Rejuvenation|Rank 3
--           mouse  MOUSE-[ALT-|CTRL-|SHIFT-]L|R|M (never starts with CTRL-, so the site's 12x4 guess is not fooled)
--           kind   spell | target | menu | macro | notyet (in the layout, not learned yet) | other DandersFrames actions
--           extra  spell: the client's rank text ("Rank 3"; empty in Midnight) · notyet: "level 20" | talent | quest | notyet
--           An older site reads a K row as a place under the key MOUSE-…, which no block slot has: nothing changes there.
--           First line stays "MH-KEYBLOCK 1" (as with layout=).
--------------------------------------------------------------------------------

--- The name a person reads: in Forever first name + surname ("Anna Example"), elsewhere the name.
--- 26 Nov 2026, Rob on the printed sheet: all his characters share one first name, so it named none of them ("Dus dan
--- moet hier ook wel de achternaam bij komen."). GEMETEN in a Forever SV (foreverNameProbe): UnitName gives the first
--- name and, as its 2nd value, the surname (unitFullNameRealm); retail's 2nd value is the realm, so only Forever.
--- Same way as ForeverChars.lua (the alt list already shows first + last name): Blizzard's separator, else a space.
local function ShownName()
	local first, second = nil, nil
	if UnitName then
		first, second = UnitName("player")
	end
	if type(first) ~= "string" or (issecretvalue and issecretvalue(first)) or first == "" then
		return "?"
	end
	if ns.IS_FOREVER and type(second) == "string" and not (issecretvalue and issecretvalue(second)) and second ~= "" then
		local sep = Constants and Constants.CharacterNameSeparatorConsts
			and Constants.CharacterNameSeparatorConsts.CHARACTERNAME_SURNAME_SEPARATOR
		return first .. (type(sep) == "string" and sep or " ") .. second
	end
	return first
end
ns.KeyBlockShownName = ShownName

local MOUSE_MOD = { [""] = "", ["alt-"] = "ALT-", ["ctrl-"] = "CTRL-", ["shift-"] = "SHIFT-" }
local MOUSE_BTN = { LeftButton = "L", RightButton = "R", MiddleButton = "M" }
local MOUSE_ORDER = { [""] = 1, ["alt-"] = 2, ["ctrl-"] = 3, ["shift-"] = 4 }

--- The K rows (and the header value) for the cheat sheet; also /mh clicks export.
local function ClickExportLines(esc)
	if not ns.ClickCardExportRows then
		return {}, "none"
	end
	local rows, source = ns.ClickCardExportRows()
	if not rows or #rows == 0 then
		return {}, "none"
	end
	table.sort(rows, function(a, b)
		local ma, mb = MOUSE_ORDER[a.mod] or 9, MOUSE_ORDER[b.mod] or 9
		if ma ~= mb then
			return ma < mb
		end
		return (MOUSE_BTN[a.button] or "Z") < (MOUSE_BTN[b.button] or "Z")
	end)
	local out = {}
	for _, r in ipairs(rows) do
		local m, b = MOUSE_MOD[r.mod], MOUSE_BTN[r.button]
		if m and b then
			local kind = r.action
			if kind ~= "spell" and kind ~= "target" and kind ~= "menu" and kind ~= "macro" and kind ~= "notyet" then
				kind = esc(kind or "other")
			end
			local extra = ""
			if kind == "spell" then
				extra = r.rank or ""
			elseif kind == "notyet" then
				extra = (r.how == "level" and r.level and ("level " .. r.level)) or r.how or "notyet"
			end
			out[#out + 1] = ("K|MOUSE-%s%s|%s|%s|%s|%s|%s"):format(m, b, source or "none", kind,
				r.spellId and tostring(r.spellId) or "", esc(r.name), esc(extra))
		end
	end
	return out, (#out > 0) and (source or "none") or "none"
end
ns.KeyBlockClickExportLines = ClickExportLines -- offline test

function ns.BuildKeyBlockExport()
	SyncLayout() -- the rows and their tasks must come from the layout the header names
	local rows, res = PlacePlan()
	if not rows then
		return nil
	end
	local placed = GetSnap() ~= nil
	local taskBy = {}
	for _, bar in ipairs(BLOCK) do
		for _, slot in ipairs(bar.slots) do
			taskBy[slot.key] = slot.task
		end
	end
	local function clean(s)
		return (tostring(s or ""):gsub("[|\n]", "/"))
	end
	local specName = "?"
	if ns.GetSpecialization and ns.GetSpecializationInfo then
		local idx = ns.GetSpecialization()
		local ok, _, sname = pcall(ns.GetSpecializationInfo, idx)
		if ok and sname and (not ns.CanAccessText or ns.CanAccessText(sname)) then
			specName = sname
		end
	end
	local bars = ns.KeyBlockBars()
	local clickLines, clickSource = ClickExportLines(clean)
	local lines = {
		"MH-KEYBLOCK 1",
		("char=%s;class=%s;specid=%s;spec=%s;bars=%d,%d,%d,%d;layout=%s;game=%s;clicks=%s"):format(
			(ShownName():gsub("[;|=]", "")),
			tostring(res and res.class or (UnitClass and select(2, UnitClass("player"))) or "?"),
			tostring(res and res.specID or "?"), (specName:gsub("[;|=]", "")),
			bars.D, bars.A, bars.B, bars.C, LayoutName(), ns.IS_FOREVER and "forever" or "midnight", clickSource),
		"# block|key|task|kind|id|name",
	}
	for _, r in ipairs(rows) do
		local kind, id, name
		if placed or r.action == "own" then
			kind, id = Occupant(r.slot)
			if kind == "macro" then
				name, id = GetActionText(r.slot), nil
			elseif kind then
				name = OccupantName(kind, id)
			end
		elseif r.want then
			kind, id = r.want.kind, r.want.id
			name = OccupantName(kind, id)
		end
		if kind ~= "spell" and kind ~= "item" and kind ~= "macro" then
			kind, id, name = "empty", nil, nil
		end
		-- 26 Nov 2026 (the site chat on Rob's real Forever code: "bijna leeg, maar 3 plaatsen gevuld"): 15 of his 18 places
		-- were MH's own Forever macros, sent as "macro||MH 1" with no id, which a sheet cannot show. When the place holds
		-- MH's macro for this key (same name), send the spell it casts: id = that spell, name = its client name. kind stays
		-- "macro", so a reader knows it is a macro.
		if kind == "macro" and r.want and r.want.kind == "macro" and r.want.show
			and (name == r.want.id or not (placed or r.action == "own")) then
			id = r.want.show
			name = r.want.label or OccupantName("spell", r.want.show) or name
		end
		lines[#lines + 1] = ("%s|%s|%s|%s|%s|%s"):format(r.bar, r.key, taskBy[r.key] or "", kind,
			id and tostring(id) or "", clean(name))
	end
	if #clickLines > 0 then
		lines[#lines + 1] = "# click|mouse|source|kind|id|name|extra"
		for _, l in ipairs(clickLines) do
			lines[#lines + 1] = l
		end
	end
	return table.concat(lines, "\n")
end

--- `/mh block export` and the window's button: the code in the copy box everyone already knows.
function ns.ShowKeyBlockExport()
	local text = ns.BuildKeyBlockExport()
	if not text then
		print("|cffffcc00Midnight Helper:|r key block: no classified spells for this character.")
		return
	end
	if not ns.ShowShareCopyDialog then
		print(text)
		return
	end
	ns.ShowShareCopyDialog({
		id = "keyblockexport:" .. tostring(time and time() or 0),
		-- "|" is WoW's escape character in an edit box (GearExport.lua, 28 Sep 2026): written as "||".
		text = (text:gsub("|", "||")),
		titleKey = "KEYBLOCK_EXPORT_TITLE",
		hintKey = "KEYBLOCK_EXPORT_HINT",
		closeKey = "DELVE_SHARE_COPY_CLOSE",
		width = 560,
		height = 380,
		extra = { labelKey = "KEYBLOCK_BTN_EXPORT_ALL", onClick = function()
			ns.ShowKeyBlockExportAll()
		end },
	})
end

--------------------------------------------------------------------------------
-- All characters at once (10 Oct 2026, site chat on Rob's request: "al je karakters in één keer naar de site" - Rob
-- has 12 characters and had to log in on each one for its cheat sheet). Every character + spec keeps its latest
-- MH-KEYBLOCK 1 code account-wide in ns.db.keyBlockCodes, refreshed at login, on a spec change and after Place /
-- Update / Undo / New, but only while the block is placed there (undo removes it). "All characters" puts them in one
-- copy box, this character first, each under a "# <char> - <spec> - updated <date>" line: the site skips lines that
-- start with "#" and splits on every "MH-KEYBLOCK 1". The code itself is unchanged (contract above).
--------------------------------------------------------------------------------

local function CharKey()
	local name = UnitName and UnitName("player")
	if not name or (issecretvalue and issecretvalue(name)) then
		return nil, nil
	end
	local legacy = name .. "-" .. ((GetRealmName and GetRealmName()) or "?")
	-- 21 Nov 2026 (Rob: "A"): in Forever the player GUID (ForeverCharKey.lua, Forever toc only). No copy on purpose: the
	-- codes are rebuilt from your bars at every login, and an old code under a shared first name describes another character's bars.
	if ns.ForeverCharKey then
		return ns.ForeverCharKey("key block codes (keyBlockCodes)", legacy, nil, { copy = false }), name
	end
	return legacy, name
end

local function CodeStore()
	ns.db = ns.db or {}
	ns.db.keyBlockCodes = ns.db.keyBlockCodes or {}
	return ns.db.keyBlockCodes
end

local function SaveOwnCode()
	if not ns.db or (InCombatLockdown and InCombatLockdown()) then
		return
	end
	local ck, name = CharKey()
	if not ck then
		return
	end
	local store = CodeStore()
	local text = ns.KeyBlockIsPlaced() and ns.BuildKeyBlockExport() or nil
	local specid = text and text:match("specid=(%d+)")
	if text and specid then
		store[ck .. ":" .. specid] = { text = text, t = time and time() or 0, char = ShownName() or name, ck = ck,
			spec = text:match("spec=([^;\n]*)") or "?" }
	elseif ns.GetSpecialization and ns.GetSpecializationInfo then
		-- Not placed (any more) on this spec: its old code would describe bars that are no longer so.
		local ok, id = pcall(ns.GetSpecializationInfo, ns.GetSpecialization())
		if ok and id then
			store[ck .. ":" .. tostring(id)] = nil
		end
	end
end

local pendingSave = false
local function SaveSoon(delay)
	if pendingSave or not (C_Timer and C_Timer.After) then
		return
	end
	pendingSave = true
	C_Timer.After(delay or 1, function()
		pendingSave = false
		pcall(SaveOwnCode)
	end)
end

for _, fn in ipairs({ "KeyBlockPlace", "KeyBlockUndo", "KeyBlockUpdate", "KeyBlockNewMode" }) do
	if type(ns[fn]) == "function" and hooksecurefunc then
		hooksecurefunc(ns, fn, function()
			SaveSoon(1)
		end)
	end
end

do
	local ev = CreateFrame("Frame")
	ev:RegisterEvent("PLAYER_ENTERING_WORLD")
	ev:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")
	ev:SetScript("OnEvent", function(_, event, arg1)
		if event == "PLAYER_SPECIALIZATION_CHANGED" and arg1 ~= "player" then
			return
		end
		-- Bars and spells settle a few seconds after login; a spec change swaps the bars too.
		SaveSoon(event == "PLAYER_ENTERING_WORLD" and 5 or 2)
	end)
end

--- The copy box with every saved code, this character first.
function ns.ShowKeyBlockExportAll()
	pcall(SaveOwnCode)
	local ck = CharKey()
	local list = {}
	for _, e in pairs(CodeStore()) do
		if type(e) == "table" and e.text then
			list[#list + 1] = e
		end
	end
	if #list == 0 then
		print("|cffffcc00Midnight Helper:|r " .. ns:L("KEYBLOCK_EXPORT_ALL_NONE"))
		return
	end
	table.sort(list, function(a, b)
		if (a.ck == ck) ~= (b.ck == ck) then
			return a.ck == ck
		end
		if a.char ~= b.char then
			return tostring(a.char) < tostring(b.char)
		end
		return tostring(a.spec) < tostring(b.spec)
	end)
	local out = {}
	for _, e in ipairs(list) do
		out[#out + 1] = ("# %s - %s - updated %s"):format(tostring(e.char), tostring(e.spec),
			date and date("%Y-%m-%d", e.t or 0) or "?")
		out[#out + 1] = e.text
		out[#out + 1] = ""
	end
	-- Guarded like ShowKeyBlockExport above: the copy window lives in DelvePartyShare.lua (5 Nov 2026, found while
	-- building the WoW Forever TOC, where a left-out file would have made this an error).
	if not ns.ShowShareCopyDialog then
		return
	end
	ns.ShowShareCopyDialog({
		id = "keyblockexportall:" .. tostring(time and time() or 0),
		text = (table.concat(out, "\n"):gsub("|", "||")),
		titleKey = "KEYBLOCK_EXPORT_ALL_TITLE",
		hintText = ns:L("KEYBLOCK_EXPORT_ALL_HINT_FMT"):format(#list),
		closeKey = "DELVE_SHARE_COPY_CLOSE",
		width = 560,
		height = 420,
	})
end

function ns.PrintKeyBlockTrace()
	local res, class = Build()
	local p = "|cffffcc00Midnight Helper:|r "
	if not res then
		print(p .. "key block: no classified spells for " .. tostring(class) .. ".")
		return
	end
	print(p .. ("key block, spec %s:"):format(tostring(res.specID)))
	-- 24 Nov 2026: which layout, and for 12 x 4 whether this class has its own table (else the old keys stand).
	print(("  layout: %s%s (/mh block style old||12x4)"):format(LayoutName(),
		(LayoutName() == "12x4" and res.layout ~= "12x4") and " — but this class has no 12x4 table: old keys" or ""))
	-- Which layout this character's bars were placed with (keys account-wide, bars per character; Rob: "advies a").
	local placedL = ns.KeyBlockPlacedLayout and ns.KeyBlockPlacedLayout()
	print(("  placed on this character: %s%s"):format(tostring(placedL or "not placed"),
		(placedL and placedL ~= LayoutName()) and " |cffff8080— the other layout: /mh block fix|r" or ""))
	-- Keys of the other layout still pressing a block button (Rob's Warlock, 24 Nov 2026). Place frees them.
	local stale = StaleBlockKeys()
	if #stale > 0 then
		local t = {}
		for _, s in ipairs(stale) do
			t[#t + 1] = KeyLabel(s.key) .. " -> " .. s.was
		end
		print("  |cffff8080keys of the other layout still bound to block buttons:|r " .. table.concat(t, ", ")
			.. " — /mh block undo, then place again, frees them")
	else
		print("  keys of the other layout on block buttons: none")
	end
	local dump = { specID = res.specID, places = {}, unplaced = {} }
	for _, bar in ipairs(BLOCK) do
		for _, slot in ipairs(bar.slots) do
			local hit = res.occ[slot.key]
			local line
			if hit then
				line = ("%s %s = %s (%s) |cff9d9d9d[%s]|r"):format(bar.id, KeyLabel(slot.key), (SpellView(hit.spell.id)),
					tostring(hit.spell.id), hit.why)
			else
				line = ("%s %s = |cff9d9d9d%s|r"):format(bar.id, KeyLabel(slot.key), slot.fixed and ("fixed: " .. slot.fixed) or "free")
			end
			print("  " .. line)
			dump.places[#dump.places + 1] = { key = slot.key, id = hit and hit.spell.id, why = hit and hit.why or (slot.fixed or "free") }
		end
	end
	for _, s in ipairs(res.unplaced) do
		print(("  |cffff8080no room|r %s (%s) %s/%s"):format((SpellView(s.id)), tostring(s.id), tostring(s.role), tostring(s.category)))
		dump.unplaced[#dump.unplaced + 1] = { id = s.id, role = s.role, category = s.category }
	end
	-- Forever, 24 Nov 2026: a spell that is in the spellbook but needs its talent (Mortal Strike, hotfix 23 Nov).
	for _, t in ipairs(res.trace or {}) do
		if t.key == "talent" then
			print("  |cff9d9d9d" .. tostring(t.why) .. "|r")
		end
	end
	-- The live bars too (12 Oct 2026, Rob levelling a Demon Hunter: a new spell offered "-> 4" showed up on a
	-- button far left, and on his screenshot keys 1, 4, Q, E, R, F and F4 had no label on their block button).
	-- The picture above is the PLAN; this is what each key really presses and what stands there, plus bar 1,
	-- which is where the game itself drops a newly learned spell.
	dump.live, dump.bar1 = {}, {}
	for _, r in ipairs(PlacePlan() or {}) do
		local kind, id = Occupant(r.slot)
		dump.live[#dump.live + 1] = { key = r.key, slot = r.slot, command = r.command, action = r.action,
			boundTo = GetBindingAction and GetBindingAction(r.key) or "?", kind = kind, id = id }
	end
	for i = 1, 12 do
		local kind, id = Occupant(i)
		local keys = GetBindingKey and { GetBindingKey("ACTIONBUTTON" .. i) } or {}
		dump.bar1[i] = { kind = kind, id = id, keys = table.concat(keys, ",") }
	end
	if C_CVar and C_CVar.GetCVar then
		local okC, v = pcall(C_CVar.GetCVar, AUTOPUSH_CVAR)
		dump.autoPush = okC and v or "?"
	end
	if GetCurrentBindingSet then
		dump.bindingSet = GetCurrentBindingSet() -- 1 = account-wide, 2 = this character only
	end
	dump.lastUpdate = ns.db and ns.db.keyBlockLastUpdate
	if ns.db then
		ns.db.keyBlockProbe = dump
	end
	print("  (live keys, bar 1 and the last update are in SavedVariables: keyBlockProbe — /reload to write)")
	if ns.KeyBlockBar1Status then
		print("  " .. ns.KeyBlockBar1Status())
	end
	-- The new-spells switch and what waits for it (Rob, 3 Nov 2026, levelling an Evoker: Return stayed off the block
	-- for two levels and he thought it was broken; SV said keyBlockNewMode = "never"). "Never" and broken look the same.
	local waiting = {}
	if GetSnap() then
		for _, m in ipairs(MissingRows()) do
			waiting[#waiting + 1] = m.target and ("%s -> %s"):format(MissingName(m), KeyLabel(m.target.key))
				or ("%s (no free place)"):format(MissingName(m))
		end
	end
	local mode = ns.KeyBlockNewMode()
	print(("  new spells: |cffffcc00%s|r — waiting: %s"):format(mode == "auto" and "place automatically"
		or mode == "never" and "never ask (nothing happens on its own; the switch is top right in the key block window)"
		or "ask me", GetSnap() and (#waiting > 0 and table.concat(waiting, ", ") or "none") or "block not placed on this character"))
	dump.newMode, dump.waiting = mode, waiting
	dump.layout, dump.staleKeys = LayoutName(), stale -- 24 Nov 2026: read from SavedVariables after Rob's /reload
end

--------------------------------------------------------------------------------
-- Bar 1 keys while the game swaps bar 1 (5 Oct 2026, Rob on a flying mount: the skyriding buttons on
-- bar 1 had no keys, because 1-5 now press the block). Checked by mh-research against Blizzard's 12.1.0
-- source: ActionButtonDown(id) presses whatever bar 1 shows (skyriding, vehicle, override, possess,
-- temporary shapeshift) and handles pet battles; a secure state handler may set override bindings in
-- combat (RestrictedFrames.lua: SetBinding -> SetOverrideBinding). [bonusbar:5] is skyriding; plain
-- [bonusbar] would also catch Cat Form and stealth, which must keep the block.
-- While one of those states is on, the digit keys of the block (1-5) press bar 1 buttons 1-5 in order;
-- afterwards the block is back. Override bindings are never saved, so nothing here touches the
-- player's binding file.
--------------------------------------------------------------------------------

local BAR1_DRIVER = "[petbattle][vehicleui][overridebar][possessbar][shapeshift][bonusbar:5] on; off"
local bar1 = CreateFrame("Frame", "MidnightHelperKeyBlockBar1", UIParent, "SecureHandlerStateTemplate")
bar1:SetAttribute("_onstate-mhbar1", [[
	self:ClearBindings()
	if newstate ~= "on" then return end
	for i = 1, (self:GetAttribute("n") or 0) do
		local k, c = self:GetAttribute("k" .. i), self:GetAttribute("c" .. i)
		if k and c then
			self:SetBinding(true, k, c)
		end
	end
]])
local bar1Armed, bar1Count, bar1Source = false, 0, "none"

--- Do the live bindings point a block key at a block bar? Also true on an alt that shares the account
--- binding set but never placed the block itself (red team / mh-research: arm on the bindings, not on
--- the snapshot).
local function BlockKeysLive()
	local bars = ns.KeyBlockBars()
	local info = BarInfo(bars.A)
	local cmd = GetBindingAction and GetBindingAction("1")
	return info and type(cmd) == "string" and cmd:find("^" .. info.prefix) ~= nil
end

--- Is the key block in charge of this character's keys? Placed here, or the account's keys point at it. The old
--- layout (/mh apply, and its learned-spell popup in LayoutGrowth.lua) stands down while this is true: on 12 Oct 2026
--- its popup re-bound 11 block keys on Rob's Demon Hunter (see ns.MH_ApplyLayout).
function ns.KeyBlockActive()
	return GetSnap() ~= nil or BlockKeysLive()
end

function ns.KeyBlockArmBar1()
	if InCombatLockdown and InCombatLockdown() then
		return false -- attributes and drivers cannot change in combat; PLAYER_REGEN_ENABLED retries
	end
	SyncLayout()
	local pairs_ = {}
	-- Always Blizzard's order: digit n presses bar 1 button n. Rob, 5 Oct 2026, skyriding on his Hunter:
	-- the buttons came out of order, because the first version gave each key back what it did BEFORE the
	-- block — and on his hunter that was an old layout where 2 pressed button 3 and 3 pressed button 4.
	-- Skyriding and vehicle buttons are numbered for 1, 2, 3 ..., so that is what the keys must do.
	if GetSnap() or BlockKeysLive() then
		bar1Source = "1-to-1"
		for _, bar in ipairs(BLOCK) do
			for _, slot in ipairs(bar.slots) do
				local d = tonumber(slot.key)
				if d and d >= 1 and d <= 9 then
					pairs_[#pairs_ + 1] = { slot.key, "ACTIONBUTTON" .. d }
				end
			end
		end
	else
		bar1Source = "none"
	end
	if #pairs_ == 0 then
		UnregisterStateDriver(bar1, "mhbar1")
		ClearOverrideBindings(bar1)
		bar1Armed, bar1Count = false, 0
		return true
	end
	for i, p in ipairs(pairs_) do
		bar1:SetAttribute("k" .. i, p[1])
		bar1:SetAttribute("c" .. i, p[2])
	end
	bar1:SetAttribute("n", #pairs_)
	RegisterStateDriver(bar1, "mhbar1", BAR1_DRIVER)
	bar1Armed, bar1Count = true, #pairs_
	return true
end

--- For /mh block why: armed or not, how many keys, from where, and the state right now.
function ns.KeyBlockBar1Status()
	local state = bar1:GetAttribute("state-mhbar1") or "?"
	if ns.db then
		ns.db.keyBlockBar1Probe = { armed = bar1Armed, keys = bar1Count, source = bar1Source, state = state }
	end
	return ("bar 1 keys during skyriding/vehicle/pet battle: %s, %d key(s) (%s), now %s"):format(
		bar1Armed and "armed" or "off", bar1Count, bar1Source, tostring(state))
end

--- "Reload now" from the key block: reload, and open the window again afterwards so the player can go on
--- with the next step. Rob, 5 Oct 2026, on Anna: after step 2 he had to find the window again himself
--- ("met het tandwieltje rechtsboven") — "kunnen we hem automatisch opnieuw open laten doen?"
function ns.KeyBlockReloadAndReopen()
	ns.db = ns.db or {}
	ns.db.keyBlockReopen = true
	ReloadUI()
end

local bar1Events = CreateFrame("Frame")
bar1Events:RegisterEvent("PLAYER_ENTERING_WORLD")
bar1Events:RegisterEvent("PLAYER_REGEN_ENABLED")
bar1Events:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_ENTERING_WORLD" and C_Timer and C_Timer.After then
		C_Timer.After(1, ns.KeyBlockArmBar1)
		if ns.db and ns.db.keyBlockReopen then
			ns.db.keyBlockReopen = nil
			C_Timer.After(2, function()
				if not (InCombatLockdown and InCombatLockdown()) and ns.ShowKeyBlock then
					ns.ShowKeyBlock()
				end
			end)
		end
	elseif event == "PLAYER_REGEN_ENABLED" and not bar1Armed then
		ns.KeyBlockArmBar1()
	end
end)
