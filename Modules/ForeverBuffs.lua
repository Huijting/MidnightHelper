local _, ns = ...

--[[
	ForeverBuffs.lua — WoW Forever: the missing-buff button from Midnight, with Forever's own buffs.

	Rob, 8 Nov 2026: "Wat we verder hier ook nog niet hebben is een buffmelding ... In Midnight hebben we een mooie
	knop, die kunnen we indrukken dan. Kan dat bij deze ook?" → proposal → "Ja, bouw alle drie".

	MissingBuff.lua (icon, secure click-to-cast, events) is loaded in Forever too; on Forever its ns.GetMissingBuffs
	asks this file instead of MissingBuffData.lua (retail spell ids, specs, talents: none of that fits Forever).
	Spell ids come from ns.FOREVER_SPELL_IDS (ForeverSpellIds.lua, measured in wago DB2 wowf 1.60.1, all ranks).
	  - A buff counts as present when ANY rank of it, or of a spell that covers it (Prayer of Fortitude, Arcane
	    Brilliance, Gift of the Wild), is on you: another player's buff is fine.
	  - The button casts your HIGHEST known rank.
	  - Where a class has a choice (paladin blessing and aura, mage armor, shaman shield and weapon buff, warlock armor,
	    hunter aspect, warlock demon): the one you cast last wins; before that the first one you know (players choose).
	  - An aura MH cannot read counts as present: a wrong "missing" is worse than none (the ns.Aura rule).
	Left out on purpose: Battle Shout (costs rage, and a warrior has none out of combat), Shadow Protection and other
	situational buffs. Rogue poisons, stones and oils are ITEMS in Forever: since 16 Nov 2026 they have their own block
	(WEAPON_ITEMS), and the button puts the item on the weapon.
	  /mh buffs           per buff: known rank, on you or not, what the button would cast
	  /mh buffs on|off    the same switch as Midnight's setting (ns.db.ui.missingBuff)
]]

if not ns.IS_FOREVER then
	return
end

local IDS = ns.FOREVER_SPELL_IDS or {}

-- One entry per thing to keep up. `buff` = one spell; `choice` = any one of these counts, cast the last one used;
-- `covers` = bigger versions that count too; `imbue` = a main-hand weapon buff (GetWeaponEnchantInfo).
local DEFS = {
	PRIEST = {
		{ buff = "Power Word: Fortitude", covers = { "Prayer of Fortitude" } },
		{ buff = "Inner Fire" },
	},
	MAGE = {
		{ buff = "Arcane Intellect", covers = { "Arcane Brilliance" } },
		{ choice = { "Ice Armor", "Frost Armor", "Mage Armor" }, key = "mageArmor" },
	},
	DRUID = {
		{ buff = "Mark of the Wild", covers = { "Gift of the Wild" } },
		{ buff = "Thorns" },
	},
	WARLOCK = {
		{ choice = { "Demon Armor", "Demon Skin" }, key = "warlockArmor" },
	},
	PALADIN = {
		-- covers (11 Nov 2026): a Greater Blessing (your own or another paladin's) counts as present. Without it a
		-- Greater Blessing of Might on you read as "missing" (found by reading the code, not seen in game).
		{ choice = { "Blessing of Might", "Blessing of Wisdom", "Blessing of Kings" }, key = "paladinBlessing",
			covers = { "Greater Blessing of Might", "Greater Blessing of Wisdom", "Greater Blessing of Kings" } },
		{ choice = { "Devotion Aura", "Retribution Aura", "Concentration Aura" }, key = "paladinAura",
			textKey = "MBUFF_TXT_AURA" },
	},
	SHAMAN = {
		{ choice = { "Lightning Shield", "Water Shield" }, key = "shamanShield", textKey = "MBUFF_TXT_SHIELD" },
		{ imbue = { "Rockbiter Weapon", "Flametongue Weapon", "Frostbrand Weapon", "Windfury Weapon" },
			key = "shamanImbue", textKey = "MBUFF_TXT_IMBUE" },
	},
	HUNTER = {
		-- 12 Dec 2026 (Hunter controleronde A T4 + A2X; Rob via Sparring, letterlijk: "Altijd vecht-aspect (Aanbevolen)"):
		-- Cheetah and Pack daze you for 4 s on every hit (DB2 5118), so the button never offers them: a cast of one is
		-- not remembered as your pick, and an old remembered one is skipped. With one of them ON the aspect still counts
		-- as present (travelling is fine; it is only the offer that is always a fighting aspect).
		{ choice = { "Aspect of the Hawk", "Aspect of the Monkey", "Aspect of the Cheetah", "Aspect of the Pack",
			"Aspect of the Wild", "Aspect of the Beast" }, key = "hunterAspect",
			neverPick = { ["Aspect of the Cheetah"] = true, ["Aspect of the Pack"] = true } },
	},
}

-- Summon Incubus added 1 Dec 2026 (controleronde Warlock A F5 + B F5): DB2 713, level 20, 1 Soul Shard; without it an
-- Incubus summon was never remembered as your pick.
local DEMONS = { "Summon Imp", "Summon Voidwalker", "Summon Succubus", "Summon Incubus", "Summon Felhunter" }

local function Known(id)
	if IsPlayerSpell then
		local ok, k = pcall(IsPlayerSpell, id)
		if ok and k then
			return true
		end
	end
	if IsSpellKnown then
		local ok, k = pcall(IsSpellKnown, id)
		if ok and k then
			return true
		end
	end
	return false
end

--- The highest rank of `name` the player knows (ids are listed low to high), or nil.
local function BestRank(name)
	local ids = IDS[name]
	if not ids then
		return nil
	end
	for i = #ids, 1, -1 do
		if Known(ids[i]) then
			return ids[i]
		end
	end
	return nil
end

--- Is any rank of any of these names on the player? true / false / nil (could not read one: treat as present).
local function HasAny(names)
	local unreadable = false
	for _, name in ipairs(names) do
		for _, id in ipairs(IDS[name] or {}) do
			local has = ns.Aura.HasPlayerAura(id)
			if has == true then
				return true
			elseif has == nil then
				unreadable = true
			end
		end
	end
	if unreadable then
		return nil
	end
	return false
end

local function Last()
	if not ns.db then
		return {}
	end
	ns.db.foreverBuffLast = ns.db.foreverBuffLast or {}
	return ns.db.foreverBuffLast
end

--- 10 Dec 2026 (Rob, Hunter 15: "geen pet bij je, call pet, maar die is hartstikke dood ... Het enige wat hij doet, is
--- fluiten"). In Forever a dead hunter pet stops being a unit (UnitExists("pet") false, AFGELEID from his screenshot), so
--- "no pet" looked like "pet dismissed" and the button offered Call Pet. The death is remembered per character (it lasts
--- through a logout too) from two signs: the pet seen dead (UNIT_PET / UNIT_HEALTH / login), or the game's red error
--- after Call Pet (PETTAME_DEAD "Your pet is dead. Use Revive Pet" / ERR_PET_SPELL_DEAD "Your pet is dead.", GEMETEN in
--- GlobalStrings of Forever build 71346). A living pet clears it. @return the reason, or nil when not dead.
--- 🔴 10 Dec 2026: NO combat log here. The first version also registered COMBAT_LOG_EVENT_UNFILTERED (the pet's GUID
--- dying); Rob's BugSack after a /reload, verbatim: "9x [ADDON_ACTION_FORBIDDEN] AddOn 'MidnightHelper' tried to call the
--- protected function 'UNKNOWN()'. ... [MidnightHelper/Modules/ForeverBuffs.lua]:180". This client refuses that event to
--- addons, and pcall does NOT catch a forbidden action. Same rule as Midnight (InterruptScore.lua, docs/parked/
--- GroundSafety.lua); only Retrospective.lua registers it, in Midnight dungeons/raids, and it is not in the Forever toc.
local PET_DEAD_ERRORS = { "PETTAME_DEAD", "ERR_PET_SPELL_DEAD", "SPELL_FAILED_CUSTOM_ERROR_63" }
local function PetDeadStore()
	if not ns.db then
		return nil
	end
	local me = UnitGUID and UnitGUID("player")
	if not me then
		return nil
	end
	ns.db.foreverPetDead = ns.db.foreverPetDead or {}
	return ns.db.foreverPetDead, me
end
function ns.ForeverPetDeadWhy()
	local store, me = PetDeadStore()
	return store and store[me] or nil
end
local function SetPetDead(why)
	local store, me = PetDeadStore()
	if not store or store[me] == why then
		return
	end
	store[me] = why
	if ns.UpdateMissingBuff then
		pcall(ns.UpdateMissingBuff)
	end
end
local function LookAtPet()
	if not (UnitExists and UnitExists("pet")) then
		return
	end
	if UnitIsDead and UnitIsDead("pet") then
		SetPetDead("seen dead")
	else
		SetPetDead(nil) -- alive again (Revive Pet worked, or a new pet)
	end
end
local petEv = CreateFrame("Frame")
pcall(petEv.RegisterUnitEvent, petEv, "UNIT_PET", "player")
pcall(petEv.RegisterUnitEvent, petEv, "UNIT_HEALTH", "pet")
pcall(petEv.RegisterEvent, petEv, "UI_ERROR_MESSAGE")
pcall(petEv.RegisterEvent, petEv, "PLAYER_ENTERING_WORLD")
petEv:SetScript("OnEvent", function(_, event, a1, a2)
	if select(2, UnitClass("player")) ~= "HUNTER" then
		return
	end
	if event == "UI_ERROR_MESSAGE" then
		if type(a2) ~= "string" or (issecretvalue and issecretvalue(a2)) then
			return
		end
		for _, k in ipairs(PET_DEAD_ERRORS) do
			if _G[k] and a2 == _G[k] then
				SetPetDead("game said: " .. a2)
				return
			end
		end
		return
	end
	LookAtPet()
end)

--- The name to cast from a choice: the last one cast (if still known), else the first one known.
--- Second value (12 Nov 2026, for the tooltip that explains the pick): "last" or "first".
--- neverPick (12 Dec 2026, Hunter aspects): names that are never offered, not as "last" and not as "first".
local function PickChoice(list, key, neverPick)
	neverPick = neverPick or {}
	local last = Last()[key]
	if last and not neverPick[last] and BestRank(last) then
		-- 12 Dec 2026 (Sparring 12-12, Rob tested: after Cheetah the tooltip said Hawk "is the one you cast last"): with a
		-- neverPick list the last cast may be one MH skips, so the tooltip says "the last fighting aspect you cast".
		return last, next(neverPick) and "lastfight" or "last"
	end
	for _, name in ipairs(list) do
		if not neverPick[name] and BestRank(name) then
			return name, "first"
		end
	end
	return nil
end

--- The other names of a choice this player knows (for "cast one of these once and MH offers that one").
--- 12 Dec 2026: a name in any def's neverPick (Cheetah, Pack) is not named either: MH would never offer it.
local NEVER_PICK = {}
for _, defs in pairs(DEFS) do
	for _, d in ipairs(defs) do
		for n in pairs(d.neverPick or {}) do
			NEVER_PICK[n] = true
		end
	end
end
local function OthersKnown(list, picked)
	local out = {}
	for _, name in ipairs(list or {}) do
		if name ~= picked and not NEVER_PICK[name] and BestRank(name) then
			out[#out + 1] = name
		end
	end
	return out
end

local function SpellName(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and n then
			return n
		end
	end
	return "#" .. tostring(id)
end

local function SpellIcon(id)
	if C_Spell and C_Spell.GetSpellTexture then
		local ok, t = pcall(C_Spell.GetSpellTexture, id)
		if ok and t then
			return t
		end
	end
	return "Interface\\Icons\\INV_Misc_QuestionMark"
end

--- `pick`/`list` (12 Nov 2026): for a choice, why this one ("last"/"first") and the choice's names, so MissingBuff.lua's
--- tooltip can explain the pick (Rob, 11 Nov: "uitleggen welke MH kiest").
local function Entry(out, id, textKey, showCombat, pick, list, picked)
	local e = { spell = id, name = SpellName(id), icon = SpellIcon(id), textKey = textKey or "MBUFF_TXT_MISSING",
		showCombat = showCombat and true or false, macroTarget = false }
	if pick and list then
		local others = {}
		for _, n in ipairs(OthersKnown(list, picked)) do
			others[#others + 1] = SpellName(BestRank(n))
		end
		if #others > 0 then
			e.pickWhy, e.pickOthers = pick, others
		end
	end
	out[#out + 1] = e
end

local function Mounted()
	return (IsMounted and IsMounted()) or (UnitOnTaxi and UnitOnTaxi("player")) or false
end

--- What is in the main hand: "none", "fishing" (a fishing pole: no weapon buff fits on it) or "weapon".
--- Rob, 9 Nov 2026: with a Fishing Pole in his hands the Shaman kept seeing "WEAPON BUFF", and the game will not put
--- one on a pole. Item class 2 (weapon), subclass 20 = fishing pole (Enum.ItemWeaponSubclass.Fishingpole; AFGELEID
--- that Forever keeps the retail numbers, so the Enum is read when the client has it).
local FISHING_SUBCLASS = (Enum and Enum.ItemWeaponSubclass and Enum.ItemWeaponSubclass.Fishingpole) or 20
local function MainHand()
	local id = GetInventoryItemID and GetInventoryItemID("player", 16)
	if not id then
		return "none"
	end
	local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if info then
		local ok, _, _, _, _, _, classID, subclassID = pcall(info, id)
		if ok and classID == 2 and subclassID == FISHING_SUBCLASS then
			return "fishing"
		end
	end
	return "weapon"
end

--- Is there a TEMPORARY enchant (stone, oil, poison, shaman imbue) on this weapon slot? true / false / nil (cannot read).
--- 16 Nov 2026 (mh-research, Forever UI source 1.60.1.70938): C_Item.GetWeaponEnchantInfo(slot 0 = MH, 1 = OH) returns
--- entries {hasEnchant, enchantType (0 none, 1 permanent, 2 temporary, 3 imbue), …}; the global GetWeaponEnchantInfo is
--- only a deprecation shim behind the loadDeprecationFallbacks CVar. So the new one first, the old one as fallback, and
--- nil when neither answers: nil never makes a "missing" (the ns.Aura rule).
local function TempEnchant(slotIdx)
	if C_Item and C_Item.GetWeaponEnchantInfo then
		local ok, r = pcall(C_Item.GetWeaponEnchantInfo, slotIdx)
		if ok and type(r) == "table" then
			local list = (r.hasEnchant ~= nil or r.enchantType ~= nil) and { r } or r
			for _, e in ipairs(list) do
				if type(e) == "table" and e.hasEnchant and e.enchantType ~= 1 then
					return true
				end
			end
			return false
		end
	end
	if GetWeaponEnchantInfo then
		local ok, hasMH, _, _, _, hasOH = pcall(GetWeaponEnchantInfo)
		if ok then
			if slotIdx == 0 then
				return hasMH and true or false
			end
			return hasOH and true or false
		end
	end
	return nil
end
ns.ForeverTempEnchant = TempEnchant

--- Evaluate one def: name to cast (or nil when nothing is needed), and a short reason for /mh buffs.
local function Evaluate(d)
	if d.imbue then
		local name, pick = PickChoice(d.imbue, d.key)
		if not name then
			return nil, "none known"
		end
		local hand = MainHand()
		if hand == "fishing" then
			return nil, "fishing pole in hand"
		elseif hand == "none" then
			return nil, "no weapon in main hand"
		end
		local has = TempEnchant(0)
		if has == nil then
			return nil, "cannot read the weapon buff (counted as present)"
		elseif has then
			return nil, "weapon buff on"
		end
		return name, "no weapon buff", pick
	end
	local list = d.choice or { d.buff }
	local name, pick
	if d.choice then
		name, pick = PickChoice(d.choice, d.key, d.neverPick)
	else
		name = BestRank(d.buff) and d.buff or nil
	end
	if not name then
		return nil, "not learned"
	end
	local look = {}
	for _, n in ipairs(list) do
		look[#look + 1] = n
	end
	for _, n in ipairs(d.covers or {}) do
		look[#look + 1] = n
	end
	local has = HasAny(look)
	if has == nil then
		return nil, "cannot read your buffs here (counted as present)"
	elseif has then
		return nil, "on you"
	end
	return name, "missing", pick
end

--------------------------------------------------------------------------------
-- Weapon ITEMS: sharpening stones, weightstones, oils, rogue poisons (16 Nov 2026).
-- Rob (via sparring), at a Rough Sharpening Stone in his bags: "kunnen we daar ook een waarschuwing voor krijgen als we
-- deze hebben en een juiste wapen hebben equiped om het te gebruiken en het er nog niet op zit ?" → stones only or also
-- oils and poisons: "alles :)".
-- Shown when: the item is in your bags, your level is high enough (poisons: rogue only), the weapon in that hand fits
-- it, and that hand has NO temporary enchant yet (Rob: "het er nog niet op zit"). Click = the item on that weapon
-- (type=item + target-slot, SecureTemplates.lua forever branch; out of combat only, like every click here).
-- All ids, levels and weapon masks GEMETEN by mh-research in wago DB2 wowf 1.60.1.70938 (ItemSparse, ItemXItemEffect,
-- SpellEquippedItems): sharp mask 33219, blunt 9264, Elemental 42483, poisons + Shadow/Frost Oil 173555, wizard/mana
-- oils by inventory type (any one-hand/2H/MH/OH weapon). Left out: Blackfathom Sharpening Stone (works only in BFD),
-- Oil of Immolation (a shield on you, not a weapon buff), warlock firestone/spellstone and mage imbue scrolls (class
-- items; not asked). Situational ones (Consecrated stone, Blessed Wizard Oil: vs undead) come last.
-- Order inside a kind = best first, so the button offers your best one.
--------------------------------------------------------------------------------
local W_SHARP = { [0] = true, [1] = true, [6] = true, [7] = true, [8] = true, [15] = true }
local W_BLUNT = { [4] = true, [5] = true, [10] = true, [13] = true }
local W_MELEE = { [0] = true, [1] = true, [4] = true, [5] = true, [6] = true, [7] = true, [8] = true, [10] = true,
	[13] = true, [15] = true }
local W_MELEE_SPEAR = { [17] = true }
for k in pairs(W_MELEE) do
	W_MELEE_SPEAR[k] = true
end
-- Wizard/mana oils: any weapon in a hand slot except ranged ones and the fishing pole (AFGELEID from the inventory-type
-- mask: no subclass limit; the pole is left out on purpose, as for the shaman imbue).
local W_OIL = { [11] = true, [12] = true }
for k in pairs(W_MELEE_SPEAR) do
	W_OIL[k] = true
end

local WEAPON_ITEMS = {
	-- rogue poisons (class ROGUE, AllowableClass 8)
	{ id = 8928, lvl = 60, fit = W_MELEE_SPEAR, rogue = true }, { id = 20844, lvl = 60, fit = W_MELEE_SPEAR, rogue = true },
	{ id = 8927, lvl = 52, fit = W_MELEE_SPEAR, rogue = true }, { id = 10922, lvl = 56, fit = W_MELEE_SPEAR, rogue = true },
	{ id = 8985, lvl = 54, fit = W_MELEE_SPEAR, rogue = true }, { id = 9186, lvl = 52, fit = W_MELEE_SPEAR, rogue = true },
	{ id = 3776, lvl = 50, fit = W_MELEE_SPEAR, rogue = true }, { id = 10921, lvl = 48, fit = W_MELEE_SPEAR, rogue = true },
	{ id = 8984, lvl = 46, fit = W_MELEE_SPEAR, rogue = true }, { id = 8926, lvl = 44, fit = W_MELEE_SPEAR, rogue = true },
	{ id = 10920, lvl = 40, fit = W_MELEE_SPEAR, rogue = true }, { id = 2893, lvl = 38, fit = W_MELEE_SPEAR, rogue = true },
	{ id = 6951, lvl = 38, fit = W_MELEE_SPEAR, rogue = true }, { id = 6950, lvl = 36, fit = W_MELEE_SPEAR, rogue = true },
	{ id = 10918, lvl = 32, fit = W_MELEE_SPEAR, rogue = true }, { id = 2892, lvl = 30, fit = W_MELEE_SPEAR, rogue = true },
	{ id = 6949, lvl = 28, fit = W_MELEE_SPEAR, rogue = true }, { id = 5237, lvl = 24, fit = W_MELEE_SPEAR, rogue = true },
	{ id = 6947, lvl = 20, fit = W_MELEE_SPEAR, rogue = true }, { id = 3775, lvl = 20, fit = W_MELEE_SPEAR, rogue = true },
	-- sharpening stones (sharp weapons; Elemental fits every melee weapon)
	{ id = 18262, lvl = 50, fit = W_MELEE }, { id = 287980, lvl = 1, fit = W_MELEE },
	{ id = 12404, lvl = 35, fit = W_SHARP }, { id = 7964, lvl = 25, fit = W_SHARP }, { id = 2871, lvl = 15, fit = W_SHARP },
	{ id = 2863, lvl = 5, fit = W_SHARP }, { id = 2862, lvl = 1, fit = W_SHARP }, { id = 287978, lvl = 1, fit = W_SHARP },
	-- weightstones (blunt weapons)
	{ id = 12643, lvl = 35, fit = W_BLUNT }, { id = 7965, lvl = 25, fit = W_BLUNT }, { id = 3241, lvl = 15, fit = W_BLUNT },
	{ id = 3240, lvl = 5, fit = W_BLUNT }, { id = 3239, lvl = 1, fit = W_BLUNT },
	-- oils
	{ id = 20749, lvl = 45, fit = W_OIL }, { id = 20748, lvl = 45, fit = W_OIL }, { id = 20750, lvl = 40, fit = W_OIL },
	{ id = 20747, lvl = 40, fit = W_OIL }, { id = 20746, lvl = 30, fit = W_OIL }, { id = 287979, lvl = 1, fit = W_OIL },
	{ id = 20745, lvl = 20, fit = W_OIL }, { id = 20744, lvl = 5, fit = W_OIL },
	{ id = 3829, lvl = 30, fit = W_MELEE_SPEAR }, { id = 3824, lvl = 24, fit = W_MELEE_SPEAR },
	-- situational (vs undead): only when nothing else fits
	{ id = 23122, lvl = 50, fit = W_OIL }, { id = 23123, lvl = 50, fit = W_OIL },
}

ns.FOREVER_WEAPON_ITEMS = WEAPON_ITEMS -- the group board (ForeverReadyBoard.lua) asks "a stone/oil in your bags?" too

-- 12 Dec 2026 (Rogue controleronde B2 T2, third check in the code by the bouwchat): the list above is by level, so a
-- Crippling Poison II (50), Mind-numbing III (52) or Wound III (48) beat an Instant Poison IV (44) you also carry, while
-- "How you play" says Instant Poison on both weapons. The pick now goes Instant, then Deadly, then the rest (Wound,
-- Crippling, Mind-numbing: mostly PvP, FWIW_POISONS_B), each by level as before; stones and oils keep their order.
local POISON_PRIO = { [8928] = 1, [8927] = 1, [8926] = 1, [6950] = 1, [6949] = 1, [6947] = 1, -- Instant I-VI
	[20844] = 2, [8985] = 2, [8984] = 2, [2893] = 2, [2892] = 2 } -- Deadly I-V
local PICK_ORDER = {}
for i, d in ipairs(WEAPON_ITEMS) do
	PICK_ORDER[i] = { d = d, i = i, p = d.rogue and (POISON_PRIO[d.id] or 3) or 4 }
end
table.sort(PICK_ORDER, function(a, b)
	if a.p ~= b.p then
		return a.p < b.p
	end
	return a.i < b.i
end)
for i, e in ipairs(PICK_ORDER) do
	PICK_ORDER[i] = e.d
end

local function ItemCount(id)
	local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
	if not fn then
		return 0
	end
	local ok, n = pcall(fn, id)
	return (ok and tonumber(n)) or 0
end

-- Which demon to summon. 1 Dec 2026, Rob via Sparring: "als je lane [alleen] bent, dat je het beste van deze Voidwalk
-- kan summonen" (his screenshot said "Summon Imp"); the How to play text (a9fefa2) gives the same advice.
-- Without a pick of the player's own: alone + Voidwalker known + a Soul Shard in the bags = the Voidwalker; in a group,
-- or no shard = the Imp (Blood Pact; costs no shard). Before 10 (no Voidwalker) simply the first demon known.
-- The pick moved to a new key, warlockDemon2: the old key also stored the Imp summoned at levels 1-9, when there was
-- nothing to choose, and that silenced the advice for good. A summon only counts as a pick when it is NOT what MH
-- advised at that moment; summoning the advised demon clears the pick again (see the cast handler below).
local SOUL_SHARD = 6265 -- item "Soul Shard"; ItemSparse wowf 71139 (see the commit)
local function DemonAdvice(ignoreShard)
	if BestRank("Summon Voidwalker") then
		local imp = BestRank("Summon Imp")
		if IsInGroup and IsInGroup() then
			if imp then
				return "Summon Imp", "MBUFF_PET_WHY_GROUP"
			end
		elseif ignoreShard or ItemCount(SOUL_SHARD) > 0 then
			-- 1 Dec 2026 late (controleronde Warlock A T8; Rob via Sparring 01-12: "advies"): from 20 the guides also let
			-- the Succubus or Incubus tank alone, so the line says so once you have one.
			if BestRank("Summon Succubus") or BestRank("Summon Incubus") then
				return "Summon Voidwalker", "MBUFF_PET_WHY_SOLO_SUCC"
			end
			return "Summon Voidwalker", "MBUFF_PET_WHY_SOLO"
		elseif imp then
			return "Summon Imp", "MBUFF_PET_WHY_NOSHARD"
		end
	end
	for _, name in ipairs(DEMONS) do
		if BestRank(name) then
			return name, nil
		end
	end
	return nil
end

--- demon name, pick ("last"/"rule"/"first"), why-key for the sentence under the icon (or nil).
local function PickDemon()
	local last = Last().warlockDemon2
	if last and BestRank(last) then
		return last, "last", nil
	end
	local name, why = DemonAdvice(false)
	if not name then
		return nil
	end
	return name, why and "rule" or "first", why
end
ns.ForeverPickDemon = PickDemon -- /mh buffs and the offline check

local function ItemName(id)
	local fn = (C_Item and C_Item.GetItemNameByID) or nil
	if fn then
		local ok, n = pcall(fn, id)
		if ok and n then
			return n
		end
	end
	if GetItemInfo then
		local ok, n = pcall(GetItemInfo, id)
		if ok and n then
			return n
		end
	end
	return "item #" .. tostring(id)
end

local function ItemIcon(id)
	local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if info then
		local ok, _, _, _, _, icon = pcall(info, id)
		if ok and icon then
			return icon
		end
	end
	return "Interface\\Icons\\INV_Misc_QuestionMark"
end

--- The weapon subclass in this inventory slot (16/17), or nil plus a reason.
local function WeaponSubclass(invSlot)
	local id = GetInventoryItemID and GetInventoryItemID("player", invSlot)
	if not id then
		return nil, "no weapon"
	end
	local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if not info then
		return nil, "cannot read the weapon"
	end
	local ok, _, _, _, _, _, classID, subclassID = pcall(info, id)
	if not ok then
		return nil, "cannot read the weapon"
	end
	if classID ~= 2 then
		return nil, "not a weapon (shield or off-hand item)"
	end
	if subclassID == FISHING_SUBCLASS then
		return nil, "fishing pole"
	end
	return subclassID
end

--- For one hand: the item to put on it (def), or nil; plus a reason for /mh buffs.
local function PickWeaponItem(invSlot, isRogue, level)
	local sub, why = WeaponSubclass(invSlot)
	if not sub then
		return nil, why
	end
	local has = TempEnchant(invSlot == 16 and 0 or 1)
	if has == nil then
		return nil, "cannot read what is on the weapon (counted as present)"
	elseif has then
		return nil, "something is on it already"
	end
	local carried, fitsNot = 0, 0
	for _, d in ipairs(PICK_ORDER) do
		if ItemCount(d.id) > 0 and (isRogue or not d.rogue) then
			carried = carried + 1
			if level < (d.lvl or 1) then
				fitsNot = fitsNot + 1
			elseif not d.fit[sub] then
				fitsNot = fitsNot + 1
			else
				return d, "nothing on it, you carry " .. ItemName(d.id)
			end
		end
	end
	if carried == 0 then
		return nil, "nothing on it, but you carry no stone/oil" .. (isRogue and "/poison" or "")
	end
	return nil, ("nothing on it; %d item(s) in your bags, none fits this weapon or your level"):format(fitsNot)
end

local function WeaponItemEntry(out, d, invSlot)
	out[#out + 1] = { item = d.id, slot = invSlot, name = ItemName(d.id), icon = ItemIcon(d.id),
		textKey = invSlot == 16 and "MBUFF_TXT_WEAPONITEM" or "MBUFF_TXT_WEAPONITEM_OH", showCombat = false,
		macroTarget = false }
end

--------------------------------------------------------------------------------
-- "A buff almost over, with the time" (IDEEEN, Rob 11 Nov: "ja (later)"; built 19 Nov 2026 after Rob's measurement).
-- GEMETEN by Rob (Forever mage, /mh buffs time, 19 Nov): out of combat every buff gives duration and expirationTime
-- (GetTime scale), e.g. Arcane Intellect 3600 / 647 s left; IN combat the scan is refused (0 buffs, auras not trusted).
-- So only out of combat, and only when ns.Aura is trusted: a buff of your own list that is on you but runs out soon
-- comes after the missing ones, with the minutes left in its name. Never in combat (no snapshot from before the fight:
-- a buff refreshed in the fight would show a wrong time, and unreadable is not "running out").
-- Soon = under 5 minutes for buffs of 20 minutes or more, under 1 minute for buffs of 5-20 minutes; shorter ones never.
--------------------------------------------------------------------------------
local function SoonFor(duration)
	if duration >= 1200 then
		return 300
	elseif duration >= 300 then
		return 60
	end
	return 0
end

--- Position of `id` in IDS[name] (ranks low to high), or nil.
local function RankIndex(name, id)
	for i, v in ipairs(IDS[name] or {}) do
		if v == id then
			return i
		end
	end
	return nil
end

--- A group buff (covers) and the single rank it is exactly as strong as. GEMETEN 25 Nov 2026 in wago DB2 SpellEffect,
--- Forever 1.60.1.71091 (EffectBasePointsF of the stat aura, every effect row equal): Arcane Brilliance 23028 = 31 Int =
--- Arcane Intellect rank 5 (10157); Prayer of Fortitude 21562 / 21564 = 56 / 70 Stamina = Power Word: Fortitude rank 5 /
--- 6 (10937 / 10938); Gift of the Wild 21849 / 21850 = Mark of the Wild rank 6 / 7 (9884 / 9885: armor, stats and the
--- five resistances all the same). A group buff not in this table keeps the old behaviour (not measured = not guessed).
local COVER_EQUIV = {
	[23028] = 10157,
	[21562] = 10937, [21564] = 10938,
	[21849] = 9884, [21850] = 9885,
}

--- For a def that is ON you: the seconds left of the one that runs out first, if that is "soon"; else nil.
--- Third value when it stays quiet on purpose: a reason for /mh buffs.
--- 25 Nov 2026 (Rob, Forever Mage: "ik had van een andere mage al een hogere rank gekregen die dus nog 2 minuten actief
--- is, en dan blijft dit irritant in beeld, dat moet natuurlijk niet"; on the proposal "ja"): when the buff on you is a
--- HIGHER rank than the best one you know, your own cast cannot replace it (the game refuses a weaker version while a
--- stronger one is active; AFGELEID, the classic rule, not measured in Forever). So no "runs out soon" then; once it is
--- gone, the normal "missing" line comes and your own rank works. Same for a group buff of someone else (covers, Rob
--- via sparring 25 Nov: "Ik volg uiteraard jouw advies" on (a)): quiet when your best single rank is weaker than the
--- group buff (COVER_EQUIV); as strong or stronger = offered as before.
local function ExpiringLeft(d)
	if d.imbue or (InCombatLockdown and InCombatLockdown()) then
		return nil
	end
	if not (ns.Aura and ns.Aura.Trusted and ns.Aura.Trusted() and ns.Aura.GetPlayerAura) then
		return nil
	end
	local now = GetTime and GetTime() or 0
	local best
	local names = {}
	for _, n in ipairs(d.choice or { d.buff }) do
		names[#names + 1] = n
	end
	for _, n in ipairs(d.covers or {}) do
		names[#names + 1] = n
	end
	for _, name in ipairs(names) do
		for idx, id in ipairs(IDS[name] or {}) do
			local a = ns.Aura.GetPlayerAura(id)
			local exp, dur = a and a.expirationTime, a and a.duration
			if type(exp) == "number" and type(dur) == "number" and exp > 0 and dur > 0
				and not (issecretvalue and (issecretvalue(exp) or issecretvalue(dur))) then
				local left = exp - now
				-- A bigger version (covers) on you lasts long: the one that holds longest decides.
				if left > 0 and (not best or left > best.left) then
					best = { left = left, dur = dur, name = name, idx = idx, id = id }
				end
			end
		end
	end
	if best and best.left < SoonFor(best.dur) then
		-- Second value: what to cast again. The one that is on you; for a bigger version (covers, e.g. a group buff from
		-- someone else) your own single buff.
		local cover = false
		for _, n in ipairs(d.covers or {}) do
			if n == best.name then
				cover = true
			end
		end
		if not cover then
			local mine = BestRank(best.name)
			local myIdx = mine and RankIndex(best.name, mine)
			if myIdx and best.idx > myIdx then
				return nil, nil, ("a higher rank from someone else is on you (rank %d, you know rank %d), %d s left: "
					.. "wait until it is gone"):format(best.idx, myIdx, math.floor(best.left))
			end
		elseif d.buff then
			local eq = COVER_EQUIV[best.id]
			local eqIdx = eq and RankIndex(d.buff, eq)
			local mine = BestRank(d.buff)
			local myIdx = mine and RankIndex(d.buff, mine)
			if eqIdx and myIdx and myIdx < eqIdx then
				return nil, nil, ("a group buff from someone else is on you (%s, as strong as rank %d; you know rank %d), "
					.. "%d s left: wait until it is gone"):format(best.name, eqIdx, myIdx, math.floor(best.left))
			end
		end
		return best.left, cover and d.buff or best.name
	end
	return nil
end

--- Called by MissingBuff.lua's ns.GetMissingBuffs on Forever. Same entry shape as there.
function ns.GetForeverMissingBuffs()
	local out = {}
	local token = select(2, UnitClass("player"))
	local shamanImbueOffered = false
	for _, d in ipairs(DEFS[token] or {}) do
		local name, _, pick = Evaluate(d)
		if name then
			Entry(out, BestRank(name), d.textKey, nil, pick, d.choice or d.imbue, name)
			-- 24 Nov 2026 (Rob's Druid, Thorns: "Elke keer … moet ik eerst mezelf aanklikken en dan pas kan ik op het
			-- knopje drukken"): a buff of yours is cast on YOU, whatever you target (MissingBuff.lua sets unit=player).
			out[#out].self = true
			if d.imbue then
				shamanImbueOffered = true
			end
		end
	end
	-- Weapon items (stones, oils, poisons). A shaman whose imbue is offered for the main hand gets no item there: the
	-- spell costs nothing (bouwchat's choice, 16 Nov 2026). Not while mounted (you would not stop for it).
	if not Mounted() then
		local level = UnitLevel and UnitLevel("player") or 1
		local isRogue = token == "ROGUE"
		if not shamanImbueOffered then
			local d = PickWeaponItem(16, isRogue, level)
			if d then
				WeaponItemEntry(out, d, 16)
			end
		end
		local d2 = PickWeaponItem(17, isRogue, level)
		if d2 then
			WeaponItemEntry(out, d2, 17)
		end
	end
	-- Buffs that run out soon (19 Nov 2026): after the missing ones, out of combat only, with the minutes left.
	for _, d in ipairs(DEFS[token] or {}) do
		local name, why, pick = Evaluate(d)
		if not name and why == "on you" then
			local left, cast = ExpiringLeft(d)
			local id = cast and BestRank(cast)
			if id then
				Entry(out, id, "MBUFF_TXT_EXPIRING", nil, pick, d.choice, cast)
				local e = out[#out]
				e.self = true -- on you, also with an enemy or a friend targeted (see above)
				e.expiring = math.floor(left)
				e.name = e.name .. " (" .. ns:L("MBUFF_LEFT_FMT"):format(math.max(1, math.ceil(left / 60))) .. ")"
			end
		end
	end
	-- Pets: a hunter or warlock who can call one and has none (not while mounted: the pet is gone then anyway).
	if not Mounted() then
		local hasPet = UnitExists("pet")
		local dead = hasPet and UnitIsDead("pet")
		if token == "HUNTER" and BestRank("Call Pet") then
			-- 10 Dec 2026 (Rob, Hunter 15): a dead pet VANISHES as a unit in Forever, so "no pet" offered Call Pet, which
			-- only whistles. MH remembers the death (ns.ForeverPetDeadWhy) and offers Revive Pet until the pet lives again.
			if not hasPet and ns.ForeverPetDeadWhy() and BestRank("Revive Pet") then
				Entry(out, BestRank("Revive Pet"), "MBUFF_TXT_PET_DEAD", true)
			elseif not hasPet then
				Entry(out, BestRank("Call Pet"), "MBUFF_TXT_PET", true)
			elseif dead and BestRank("Revive Pet") then
				Entry(out, BestRank("Revive Pet"), "MBUFF_TXT_PET_DEAD", true)
			end
		elseif token == "WARLOCK" and not hasPet then
			local demon, pick, why = PickDemon()
			if demon then
				Entry(out, BestRank(demon), "MBUFF_TXT_PET", true, pick, DEMONS, demon)
				out[#out].whyKey = why
			end
		end
	end
	return out
end

-- A buff ticking down crosses "soon" without any event: refresh the buff icon every 15 s, out of combat only.
if C_Timer and C_Timer.NewTicker then
	C_Timer.NewTicker(15, function()
		if InCombatLockdown and InCombatLockdown() then
			return
		end
		if ns.UpdateMissingBuff then
			pcall(ns.UpdateMissingBuff)
		end
	end)
end

-- Remember the choice the player made: any rank of a choice spell cast by you becomes that choice's default.
local CHOICE_OF = {}
do
	local function add(list, key, neverPick)
		for _, name in ipairs(list) do
			if not (neverPick and neverPick[name]) then
				for _, id in ipairs(IDS[name] or {}) do
					CHOICE_OF[id] = { key = key, name = name }
				end
			end
		end
	end
	for _, defs in pairs(DEFS) do
		for _, d in ipairs(defs) do
			if d.choice or d.imbue then
				add(d.choice or d.imbue, d.key, d.neverPick)
			end
		end
	end
	add(DEMONS, "warlockDemon2")
end

local castEv = CreateFrame("Frame")
castEv:RegisterUnitEvent("UNIT_SPELLCAST_SUCCEEDED", "player")
castEv:SetScript("OnEvent", function(_, _, _, _, spellID)
	if issecretvalue and issecretvalue(spellID) then
		return
	end
	local c = CHOICE_OF[spellID]
	if c and ns.db then
		if c.key == "warlockDemon2" then
			-- A pick only when there was a choice and the player did not follow MH's advice (see DemonAdvice).
			-- A summon that costs a shard has just spent it, so for those the advice is asked without the shard test. The Imp
			-- costs none (DB2 SpellReagents: no row for 688), so following "No Soul Shard: the Imp" is not your own pick
			-- (1 Dec 2026, controleronde Warlock A F2 + B F4: it was stored as one and the Voidwalker advice never came back).
			if BestRank("Summon Voidwalker") then
				Last()[c.key] = (c.name ~= DemonAdvice(c.name ~= "Summon Imp")) and c.name or nil
			end
		else
			-- 12 Dec 2026 (Sparring 12-12, Rob: after a fight the button offered Monkey, "Nee, niets aangezet"): remember
			-- WHICH cast changed the pick (name, id, time, in a fight or not), the last 5 per key, so /mh buffs can show
			-- what did it. Kept apart from Last(): ForeverReadyBoard reads that table by key.
			if Last()[c.key] ~= c.name then
				ns.db.foreverBuffLastSrc = ns.db.foreverBuffLastSrc or {}
				local log = ns.db.foreverBuffLastSrc[c.key] or {}
				table.insert(log, 1, ("%s (id %d) at %s%s, before: %s"):format(c.name, spellID, date("%Y-%m-%d %H:%M:%S"),
					(InCombatLockdown and InCombatLockdown()) and " IN A FIGHT" or "", tostring(Last()[c.key])))
				log[6] = nil
				ns.db.foreverBuffLastSrc[c.key] = log
			end
			Last()[c.key] = c.name
		end
	end
end)

--- /mh buffs: per buff what MH decided and why; on|off is the Midnight setting's switch.
function ns.ForeverBuffsSlash(arg)
	arg = (arg or ""):lower()
	local P = "|cffffcc00Midnight Helper:|r "
	if arg == "on" or arg == "off" then
		if ns.SetMissingBuffEnabled then
			ns.SetMissingBuffEnabled(arg == "on")
		end
		print(P .. ns:L(arg == "on" and "FBUFF_ON" or "FBUFF_OFF"))
		return
	end
	-- 19 Nov 2026: a MEASUREMENT for two ideas with Rob's yes ("buff almost over, with the time" and "before a fight you
	-- miss something, e.g. no seal"; Rob via sparring: "eerst meten"). Prints every buff on you as the client gives it:
	-- name, id, duration, expirationTime and seconds left, and whether a value is secret; then the temporary weapon
	-- enchants with their time. Run it once out of combat and once in a fight (a seal / aspect / armor on, a poison or
	-- oil on the weapon), and screenshot both. Nothing is decided from it yet.
	if arg == "time" then
		local now = GetTime and GetTime() or 0
		local inCombat = InCombatLockdown and InCombatLockdown()
		print(P .. ("buffs time: %s, GetTime %.1f, auras trusted %s"):format(inCombat and "IN COMBAT" or "out of combat", now,
			tostring(ns.Aura and ns.Aura.Trusted and ns.Aura.Trusted())))
		local n = 0
		local scanned = ns.Aura and ns.Aura.ForEachPlayerBuff and ns.Aura.ForEachPlayerBuff(function(a)
			n = n + 1
			local function S(v)
				if issecretvalue and issecretvalue(v) then
					return "SECRET"
				end
				return tostring(v)
			end
			local left = "?"
			local exp = a.expirationTime
			if type(exp) == "number" and not (issecretvalue and issecretvalue(exp)) then
				left = exp == 0 and "no end" or ("%.0f s"):format(exp - now)
			end
			print(("  %d. %s (id %s): duration %s, expirationTime %s, left %s, from %s"):format(n, S(a.name), S(a.spellId),
				S(a.duration), S(exp), left, S(a.sourceUnit)))
		end)
		print(("  %d buff(s); scan %s"):format(n, scanned and "done" or "REFUSED or not possible"))
		if C_Item and C_Item.GetWeaponEnchantInfo then
			for _, slotIdx in ipairs({ 0, 1 }) do
				local ok, r = pcall(C_Item.GetWeaponEnchantInfo, slotIdx)
				local list = ok and type(r) == "table" and ((r.hasEnchant ~= nil or r.enchantType ~= nil) and { r } or r) or {}
				for _, e in ipairs(list) do
					if type(e) == "table" then
						local parts = {}
						for k, v in pairs(e) do
							parts[#parts + 1] = k .. "=" .. tostring(v)
						end
						table.sort(parts)
						print(("  weapon %s: %s"):format(slotIdx == 0 and "main hand" or "off hand", table.concat(parts, ", ")))
					end
				end
				if not ok or #list == 0 then
					print(("  weapon %s: nothing read (%s)"):format(slotIdx == 0 and "main hand" or "off hand",
						ok and "empty answer" or tostring(r)))
				end
			end
		elseif GetWeaponEnchantInfo then
			local ok, hasMH, mhMs, mhCh, mhId, hasOH, ohMs, ohCh, ohId = pcall(GetWeaponEnchantInfo)
			print(("  weapons (old API): ok %s, main %s %s ms id %s, off %s %s ms id %s"):format(tostring(ok), tostring(hasMH),
				tostring(mhMs), tostring(mhId), tostring(hasOH), tostring(ohMs), tostring(ohId)))
		end
		return
	end
	local token = select(2, UnitClass("player"))
	local on = not (ns.IsMissingBuffEnabled and ns.IsMissingBuffEnabled() == false)
	print(P .. ("buffs: %s, class %s, auras readable %s (/mh buffs on||off)"):format(on and "on" or "off",
		tostring(token), tostring(ns.Aura and ns.Aura.Trusted and ns.Aura.Trusted())))
	if ns.PlayerDeadOrGhost and ns.PlayerDeadOrGhost() then
		print("  icon hidden: you are dead or a ghost (it comes back when you live again)")
	end
	local defs = DEFS[token] or {}
	if #defs == 0 then
		print("  no buffs on the list for this class (on purpose: see ForeverBuffs.lua)")
	end
	for _, d in ipairs(defs) do
		local name, why, pick = Evaluate(d)
		if not name and why == "on you" then
			-- 19 Nov 2026: and whether it runs out soon (out of combat only; see ExpiringLeft).
			local left, cast, quiet = ExpiringLeft(d)
			why = why .. (left and ("; runs out in %d s -> offers %s"):format(math.floor(left), tostring(cast))
				or quiet and ("; runs out soon, but " .. quiet)
				or "; not running out soon (or unreadable / in combat)")
		end
		local label = d.buff or table.concat(d.choice or d.imbue, " / ")
		print(("  %s: %s%s%s"):format(label, why, name and (" -> button casts " .. name .. " (" .. SpellName(BestRank(name)) ..
			", id " .. tostring(BestRank(name)) .. ")") or "",
			pick and ((pick == "last" and " [cast last]") or (pick == "lastfight" and " [last fighting aspect you cast]")
				or " [none cast yet: first one known]") or ""))
		-- 12 Dec 2026: which casts changed the remembered pick (newest first), see castEv.
		local src = d.key and ns.db and ns.db.foreverBuffLastSrc and ns.db.foreverBuffLastSrc[d.key]
		if d.key then
			print(("    remembered: %s; changed by: %s"):format(tostring(Last()[d.key]),
				(src and src[1]) and table.concat(src, " | ") or "no change seen since 12 Dec"))
		end
	end
	-- 10 Dec 2026: and whether MH remembers a dead pet (then the button offers Revive Pet, not Call Pet), and why.
	local deadWhy = ns.ForeverPetDeadWhy()
	print(("  pet: %s; remembered dead: %s -> button %s"):format(
		UnitExists("pet") and (UnitIsDead("pet") and "dead" or "out") or "none", tostring(deadWhy or "no"),
		(UnitExists("pet") and not UnitIsDead("pet")) and "none (pet is out)"
			or ((deadWhy or UnitExists("pet")) and "Revive Pet" or "Call Pet")))
	-- Weapon items (16 Nov 2026): per hand the weapon type, whether something is on it, and the decision.
	local level = UnitLevel and UnitLevel("player") or 1
	local api = (C_Item and C_Item.GetWeaponEnchantInfo) and "C_Item.GetWeaponEnchantInfo"
		or (GetWeaponEnchantInfo and "GetWeaponEnchantInfo (old)") or "none (cannot read: silent)"
	print("  weapon items (stones/oils/poisons), read via " .. api .. ":")
	for _, slot in ipairs({ 16, 17 }) do
		local sub = WeaponSubclass(slot)
		local d, why = PickWeaponItem(slot, token == "ROGUE", level)
		print(("    %s: weapon type %s; %s%s"):format(slot == 16 and "main hand" or "off hand", tostring(sub), why,
			d and (" -> button puts item " .. d.id .. " on slot " .. slot) or ""))
	end
	if token == "WARLOCK" then
		local demon, pick, why = PickDemon()
		print(("  demon: %s (why: %s%s); your own pick: %s; in a group: %s; Soul Shards (item %d): %d"):format(
			tostring(demon), tostring(pick), why and (", " .. why) or "", tostring(Last().warlockDemon2),
			tostring(IsInGroup and IsInGroup() or false), SOUL_SHARD, ItemCount(SOUL_SHARD)))
	end
	local now = ns.GetForeverMissingBuffs()
	print(("  missing now: %d (the big icon casts the first; the small ones beside it are next)"):format(#now))
	if now[1] and ns.MissingBuffSentence then
		local inCombat = InCombatLockdown and InCombatLockdown()
		print("  line under the icon: " .. ns.MissingBuffSentence(now[1], inCombat))
	end
end
