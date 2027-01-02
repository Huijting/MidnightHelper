local _, ns = ...

--[[
	ForeverDoNow.lua — WoW Forever: the small window "Do this now / All caught up / Coming up".

	Rob, 11 Nov 2026 (after PaladinPlan; GPL-3.0, so only the idea): "Doe dit nu / Alles bij / Komt eraan". Design talked
	through on 12 Nov (his choices, IDEEEN.md): only Forever; shown "only when there is something to do" by default, a
	setting puts it on "always", and one turns it off; works without a chosen direction. Build-yes 12 Nov via sparring,
	verbatim: "Venster 'Doe dit nu'".

	Every line rests on something MH already has (no new measurement):
	  Do this now
	    - spells ready at your class trainer ............ ns.ForeverTrainerCompute(level).now (ForeverTrainer.lua) + arrow
	    - buttons that still cast an old rank ........... ns.ForeverRankCount / ns.ForeverRankFixAll (ForeverRanks.lua)
	    - weapon skills you can learn now ............... ns.ForeverWeaponsLearnableCount (ForeverWeapons.lua)
	    - a missing buff ................................ ns.GetForeverMissingBuffs + ns.MissingBuffSentence (ForeverBuffs/MissingBuff)
	    - a profession without its tool ................. ns.ForeverMissingTools (ForeverVendors.lua)
	  All caught up — when none of the above and no tip left; "Nothing urgent" when only tips are left (ns.ForeverDoNowHead).
	  Coming up
	    - trainer spells of the next 3 levels, by name . ns.ForeverTrainerCompute(level + 3), spells above your level
	    - with a chosen direction: the next talent spell of that tree and its earliest level
	      (ns.ForeverDirectionTalents, ForeverMacros.lua SPEC_MACROS; levels AFGELEID from "first point at 10, one per level",
	      minus the rank of the Legacy perk Talented when readable: ns.ForeverTalentedRank, 17 Nov 2026)
	Not here on purpose (sparring's limits): stats, "best weapon", "switch weapons now", professions advice, the tooltip /
	upgrade notice (step 3).
	In a fight: stays up since 5 Dec 2026 (setting, on by default; [Wear it] grey); off = hidden, back afterwards.
	/mh donow combat on|off switches that.
	/mh donow = show/hide now · /mh donow auto|always|off · /mh donow check = what it would say and why it is (not) shown.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local HEAD, GREY, GOOD = "|cffffcc66", "|cff9d9d9d", "|cff7fff7f"
-- 23 Nov 2026: true = an upgrade in your bags counts as something to do (the window opens by itself in "auto"); false =
-- a tip (it shows when the window is up anyway). Rob via sparring, verbatim: "Opvallen A." = true.
-- Closing the window without choosing keeps it closed (as the cross always did) until a NEW upgrade comes into your
-- bags: closedWear holds the upgrades that were there when you closed it. Never in combat (Decision), back after it.
local WEAR_TODO = true
local closedWear
local GOLD, STAR = "|cffffd100", "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:14:14|t"
local W = 300

--- Gold around a line, but not over what has a colour of its own (the spell link stays blue). Every colour is closed
--- again, so nothing runs on into the next line.
local function Golden(s)
	return GOLD .. s:gsub("(|c.-|r)", "|r%1" .. GOLD) .. "|r"
end

local win
local forced = nil -- /mh donow shows (true) or hides (false) it for this session, whatever the mode says

local function Mode()
	local m = ns.db and ns.db.foreverDoNowMode
	return (m == "always" or m == "off") and m or "auto"
end

local function SetMode(m)
	if ns.db then
		ns.db.foreverDoNowMode = (m == "always" or m == "off") and m or nil
	end
	forced = nil
	if ns.ForeverDoNowUpdate then
		ns.ForeverDoNowUpdate()
	end
end
ns.ForeverDoNowMode = Mode
ns.SetForeverDoNowMode = SetMode

-- 5 Dec 2026 (Rob via Sparring 05-12, verbatim: "beide ja en bij 2 standaard aan"): the window stays up in a fight.
-- On by default (nil); false = the old behaviour (hidden in a fight, back afterwards). In a fight the window is drawn
-- once at the start (so [Wear it] turns grey, ForeverWear.lua) and then left alone until the fight is over.
-- Nothing in this window is secure (no SecureActionButton, no SetAttribute); every button only opens an MH window or
-- does its own combat check (ForeverRanks Replace, ForeverWearGo).
local function KeepInCombat()
	return not (type(ns.db) == "table" and ns.db.foreverDoNowKeepCombat == false)
end

local function SetKeepInCombat(v)
	if type(ns.db) ~= "table" then
		return
	end
	if v then
		ns.db.foreverDoNowKeepCombat = nil -- on = the default
	else
		ns.db.foreverDoNowKeepCombat = false
	end
	if ns.ForeverDoNowUpdate then
		pcall(ns.ForeverDoNowUpdate)
	end
end
ns.IsForeverDoNowKeepCombatOn = KeepInCombat
ns.SetForeverDoNowKeepCombat = SetKeepInCombat

-- 30 Dec 2026 (Rob via Sparring 30-12, verbatim: "er staat best wel veel informatie op. Ja, ik hou het groot te zetten,
-- maar dat neemt dan heel veel ruimte in beslag"; on the proposal: "Ik volg jouw advies even op, jouw voorstel"): the
-- short version. The 3 most important to-dos in a few words, in bigger letters; the mouse gives the whole sentence, a
-- click does what that line's button does. "+ N more" opens everything (the window as it was), another click folds it in
-- again. Money always; bags, durability, mail and supplies only when something is up. Off by default.
local function ShortOn()
	return type(ns.db) == "table" and ns.db.foreverDoNowShort == true
end

local openAll = false -- "+ N more" was clicked; folded in again when the window goes away

local function SetShort(v)
	if type(ns.db) ~= "table" then
		return
	end
	ns.db.foreverDoNowShort = v and true or nil -- off = the default
	openAll = false
	if ns.ForeverDoNowUpdate then
		pcall(ns.ForeverDoNowUpdate)
	end
end
ns.IsForeverDoNowShortOn = ShortOn
ns.SetForeverDoNowShort = SetShort

--- Changed here (the gear, /mh donow): Blizzard's panel, MH's settings window and Quiet helpers show the new value.
local function TellSettings(var, v)
	if ns.SyncNativeSetting then
		ns.SyncNativeSetting(var, v)
	end
	if ns.RefreshAllSettingsPanel then
		pcall(ns.RefreshAllSettingsPanel)
	end
end

local function SpellName(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	return "#" .. tostring(id)
end

local function Money(c)
	-- 18 Nov 2026 (Rob: "ja laat alle 3 zien"): gold, silver and copper with coins, also when 0 (ForeverStyle.lua).
	if ns.ForeverStyle and ns.ForeverStyle.Money then
		return ns.ForeverStyle.Money(c)
	end
	if C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString then
		local ok, s = pcall(C_CurrencyInfo.GetCoinTextureString, c)
		if ok and s then
			return s
		end
	end
	return tostring(c)
end

--------------------------------------------------------------------------------
-- New spell on no bar (16 Nov 2026; Rob via sparring: "allemaal", the idea box proposal of 15 Nov).
-- GEMETEN by Rob on a Forever mage: LEARNED_SPELL_IN_SKILL_LINE fires at the trainer with the spell id ("1459 Arcane
-- Intellect false"). Passive spells and auto-attack are skipped (C_Spell.IsSpellPassive / IsAutoAttackSpell, as
-- Blizzard's own spellbook highlight does in Forever). "On a bar" = ANY rank of the same spell name in any action slot,
-- as a spell or inside a macro: a lower rank on a button is ForeverRanks' line, not this one. Silent while the key
-- block is placed: it asks about new spells itself (KeyBlock.lua). Remembered per character until it is on a bar.
--------------------------------------------------------------------------------
local function NewSpells()
	if type(ns.db) ~= "table" or not UnitGUID then
		return {}
	end
	ns.db.foreverNewSpells = ns.db.foreverNewSpells or {}
	local g = UnitGUID("player") or "?"
	ns.db.foreverNewSpells[g] = ns.db.foreverNewSpells[g] or {}
	return ns.db.foreverNewSpells[g]
end

local function SpellNameOf(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	return nil
end

--- Is any rank of this spell (same name) in an action slot 1-180, as a spell or as the spell a macro casts?
local function OnAnyBar(name)
	if not (name and GetActionInfo) then
		return nil
	end
	for slot = 1, 180 do
		local ok, kind, id = pcall(GetActionInfo, slot)
		if ok and (kind == "spell" or kind == "macro") and type(id) == "number" and id > 0 then
			if SpellNameOf(id) == name then
				return slot
			end
		end
	end
	return nil
end

local function KeyBlockOn()
	return ns.KeyBlockActive and ns.KeyBlockActive() and true or false
end

--- A spell name the window's hover can answer: |Hspell:id|h…|h shows nothing extra on screen, and the window's
--- OnHyperlinkEnter gives the game's own spell tooltip (19 Nov 2026, Rob: "overal waar een tooltip bestaat in de game").
--- The overview shows the same sentences; there the link is plain text (no hover), which reads the same.
local function SpellLink(id, name)
	if not (id and name) or name:sub(1, 1) == "#" then
		return name
	end
	-- 19 Nov 2026 (Rob: "een ander kleurtje krijgt als het een tooltip bevat. Want nu zie ik dat niet"): the light blue
	-- the game uses for its own spell links (|cff71d5ff), so a name with a tooltip looks like a link.
	return ("|cff71d5ff|Hspell:%d|h%s|h|r"):format(id, name)
end

--- 19 Nov 2026 (the learn list, ForeverRanks.lua; Rob: "volg het maar en doe het maar"): spell names the player said
--- "never" to in that list. Per character, by name, so the next rank of the same spell is not asked about either.
local function NeverNames()
	if type(ns.db) ~= "table" or not UnitGUID then
		return {}
	end
	ns.db.foreverNewSpellsNever = ns.db.foreverNewSpellsNever or {}
	local g = UnitGUID("player") or "?"
	ns.db.foreverNewSpellsNever[g] = ns.db.foreverNewSpellsNever[g] or {}
	return ns.db.foreverNewSpellsNever[g]
end

--- The new spells still on no bar (names), after dropping the ones that are on a bar now. Also used by /mh donow check.
--- Second value: the same names as spell links, in the same order (for the window).
local function NoBarSpells()
	local list, found = NewSpells(), {}
	local never = NeverNames()
	for id in pairs(list) do
		local name = SpellNameOf(id)
		if not name then
			list[id] = nil
		elseif never[name] or OnAnyBar(name) then
			list[id] = nil
		else
			found[#found + 1] = { id = id, name = name }
		end
	end
	table.sort(found, function(a, b)
		return a.name < b.name
	end)
	local out, links, ids = {}, {}, {}
	for i, e in ipairs(found) do
		out[i] = e.name
		links[i] = SpellLink(e.id, e.name)
		ids[i] = e.id
	end
	return out, links, ids
end

--- 9 Dec 2026 (Rob via Sparring 09-12, letterlijk: "we gaan voor b"; his Hunter learned Eagle Eye, Eyes of the Beast and
--- Scare Beast and MH said nothing): the spell ids of this class's key-block `listed` names (ForeverBlock_<CLASS>.lua:
--- "not on the block, place them yourself"), all ranks. By id, not by name: the table is English, the client may not be.
local function BlockListedIds()
	local out = {}
	if not UnitClass then
		return out
	end
	local _, token = UnitClass("player")
	local cls = token and ns.FOREVER_BLOCK_CLASSES and ns.FOREVER_BLOCK_CLASSES[token]
	if not (cls and type(cls.listed) == "table" and ns.ForeverSpellIdsFor) then
		return out
	end
	for _, n in ipairs(cls.listed) do
		local name = type(n) == "table" and n[1] or n
		for _, id in ipairs(ns.ForeverSpellIdsFor(name) or {}) do
			out[id] = true
		end
	end
	return out
end

--- For the learn list (ForeverRanks.lua): the new spells on no bar, { { id, name }, … }, and a way to forget one
--- ("never" = never ask about that name again). While the key block is placed it asks about the block's own spells
--- itself (KeyBlock.lua), so this list then holds only the block's `listed` spells (the ones nobody else asks about).
function ns.ForeverNoBarList()
	local onlyIds = KeyBlockOn() and BlockListedIds() or nil
	local names, _, ids = NoBarSpells()
	local out = {}
	for i, n in ipairs(names) do
		if not onlyIds or onlyIds[ids[i]] then
			out[#out + 1] = { id = ids[i], name = n }
		end
	end
	return out
end

function ns.ForeverNoBarForget(id, never)
	local name = SpellNameOf(id)
	NewSpells()[id] = nil
	if never and name then
		NeverNames()[name] = true
	end
end

local learnEv = CreateFrame("Frame")
pcall(learnEv.RegisterEvent, learnEv, "LEARNED_SPELL_IN_SKILL_LINE")
learnEv:SetScript("OnEvent", function(_, _, spellID)
	if type(spellID) ~= "number" or (issecretvalue and issecretvalue(spellID)) then
		return
	end
	if C_Spell and C_Spell.IsSpellPassive then
		local ok, p = pcall(C_Spell.IsSpellPassive, spellID)
		if ok and p then
			return
		end
	end
	if C_Spell and C_Spell.IsAutoAttackSpell then
		local ok, a = pcall(C_Spell.IsAutoAttackSpell, spellID)
		if ok and a then
			return
		end
	end
	local list = NewSpells()
	list[spellID] = true
	-- Keep it small: a character that never drags anything should not grow this forever.
	local n = 0
	for _ in pairs(list) do
		n = n + 1
	end
	if n > 20 then
		list[next(list)] = nil
	end
end)

--------------------------------------------------------------------------------
-- Best stats for you now (16 Nov 2026; Rob via sparring: "b , maar hou ook dps en heling in je achterhoofd", then
-- "alle 4 ja"). The same table as the green tooltip line and the quest-reward hint (ns.ForeverStatDef,
-- ForeverMainStats.lua), so the three never disagree. A tip, not a to-do: it must not open the window by itself.
-- Stat names = the client's own (SPELL_STAT1_NAME .. 5: Strength, Agility, Stamina, Intellect, Spirit).
--------------------------------------------------------------------------------
local STAT_GLOBAL = { STRENGTH = "SPELL_STAT1_NAME", AGILITY = "SPELL_STAT2_NAME", STAMINA = "SPELL_STAT3_NAME",
	INTELLECT = "SPELL_STAT4_NAME", SPIRIT = "SPELL_STAT5_NAME" }

local function StatName(k)
	local g = STAT_GLOBAL[k] and _G[STAT_GLOBAL[k]]
	if type(g) == "string" and g ~= "" then
		return g
	end
	return k and (k:sub(1, 1) .. k:sub(2):lower()) or "?"
end

--- The order of a stat def: "A, then B" or "A and B count the same", with what comes before the stats.
local function StatOrder(def)
	local main = def and def.main
	if not (main and main[1]) then
		return nil
	end
	-- 12 Dec 2026: the `later` order once its talent is known, like the tooltip and the quest hint (ForeverQuestHint
	-- MainFor). Before, Ret said "Strength, then Intellect" after 35 and Enhancement only "Strength" after Mental Dexterity.
	local equal = def.equal
	if def.later and def.later.main and ns.ForeverLaterKnown and ns.ForeverLaterKnown(def.later) then
		main = def.later.main
		equal = main.equal
	end
	local order
	if def.spell and not main[2] then
		-- Paladin tank (25 Nov 2026): "Stamina, then spell damage"
		order = ns:L("FDONOW_STATS_THEN_FMT"):format(StatName(main[1]), ns:L("FDONOW_STAT_SPELLDMG"))
	elseif main[2] and def.armor then
		-- Bear (25 Nov 2026): "Stamina, then Armor, then Agility"
		local armor = (type(_G.ARMOR) == "string" and _G.ARMOR ~= "") and _G.ARMOR or "Armor"
		order = ns:L("FDONOW_STATS_THEN_FMT"):format(StatName(main[1]),
			ns:L("FDONOW_STATS_THEN_FMT"):format(armor, StatName(main[2])))
	elseif main[2] then
		order = (equal and ns:L("FDONOW_STATS_EQUAL_FMT") or ns:L("FDONOW_STATS_THEN_FMT")):format(StatName(main[1]),
			StatName(main[2]))
	else
		order = StatName(main[1])
	end
	-- 25 Nov 2026 (Druid, ForeverMainStats.lua `lead`): what counts before the stats.
	if def.lead then
		local lead
		local leadKind = def.lead
		if leadKind == "survival" then
			-- Survival Hunter: the ranged weapon until 30, the melee weapon from 30 (Strider Kick)
			leadKind = ((UnitLevel and UnitLevel("player")) or 1) < 30 and "rdps" or "dps"
		end
		if leadKind == "dps" or leadKind == "dpsspell" or leadKind == "rdps" or leadKind == "mhdps" then
			local d = _G.ITEM_MOD_DAMAGE_PER_SECOND_SHORT
			-- ruRU's client word is a tooltip fragment ("к урону в секунду"): a pack can give its own (FWADV_DPS_WORD)
			local own = ns:L("FWADV_DPS_WORD")
			if type(own) == "string" and own ~= "" and own ~= "FWADV_DPS_WORD" then
				d = own
			end
			d = (type(d) == "string" and d ~= "") and d or "damage per second"
			local key = ({ dpsspell = "FDONOW_STAT_DPSSPELL_FMT", rdps = "FDONOW_STAT_RDPS_FMT",
				mhdps = "FDONOW_STAT_MHDPS_FMT" })[leadKind] or "FDONOW_STAT_DPS_FMT"
			lead = ns:L(key):format(d)
		else
			lead = ns:L(def.lead == "heal" and "FDONOW_STAT_HEAL" or "FDONOW_STAT_SPELL")
		end
		order = ns:L("FDONOW_STATS_LEAD_FMT"):format(lead, order)
	end
	return order
end
ns.ForeverStatOrder = StatOrder -- 23 Dec 2026: also the stats line in "What to press" (ForeverHowToPlay.lua)

--- One sentence for a stat def, plus the Stamina tie when it applies.
local function StatSentence(def, fmtKey)
	local order = StatOrder(def)
	if not order then
		return nil
	end
	local s = ns:L(fmtKey):format(order)
	if def.stamTie then
		s = s .. " " .. ns:L("FDONOW_STATS_STAM_TIE")
	end
	return s
end

local function StatLines()
	local token = select(2, UnitClass("player"))
	if not (token and ns.ForeverStatDef) then
		return {}
	end
	local out = {}
	local def = ns.ForeverStatDef(token)
	local s = StatSentence(def, "FDONOW_STATS_FMT")
	if s then
		out[#out + 1] = s
	end
	local tank = ns.ForeverTankStatDef and ns.ForeverTankStatDef(token)
	if tank and not (def and def.role == "tank") then
		local t = StatSentence(tank, "FDONOW_STATS_TANK_FMT")
		if t then
			out[#out + 1] = t
		end
	end
	return out
end
ns.ForeverStatLines = StatLines -- 25 Nov 2026: also the How you play tab "Weapon & stats" (ForeverHowToPlay.lua)

--- What the window would say. @return { now = {lines}, actions = {kind = true}, soon = {lines} }
--- One action per kind of line, shared by this window's buttons and the overview (ForeverOverview.lua). 17 Nov 2026,
--- docs/forever/OVERZICHT_PRODUCT_PLAN_2026-11-17.md step 2 (Rob: "ja doe maar"): the overview shows THIS list, so the
--- card and this small window always say the same. `page` = a page of the overview instead of a function.
local ACTS = {
	trainer = { fn = function() if ns.ForeverTrainerGo then ns.ForeverTrainerGo() end end, label = "HOME_FOREVER_BTN_GO", page = "trainer" },
	ranks = { fn = function() if ns.ForeverRankFixAll then ns.ForeverRankFixAll() end end, label = "FRANK_HOME_BTN" },
	classquest = { fn = function() if ns.ForeverClassQuestGo then ns.ForeverClassQuestGo() end end, label = "FCQ_BTN" },
	weapons = { fn = function() if ns.ShowForeverWeapons then ns.ShowForeverWeapons() end end, label = "FWEAP_TITLE" },
	-- "Room for a main profession": the overview's Professions tab (product plan step 6), else the trainer list.
	profs = { fn = function()
		if ns.ShowForeverOverviewPage then
			ns.ShowForeverOverviewPage("profs")
		elseif ns.ShowForeverProfTrainers then
			ns.ShowForeverProfTrainers()
		end
	end, label = "FPROF_TITLE" },
	dungeons = { fn = function() if ns.ShowForeverDungeons then ns.ShowForeverDungeons() end end, label = "FDUNG_BTN" },
	zonetip = { fn = function() if ns.ForeverZoneTipGo then ns.ForeverZoneTipGo() end end, label = "FZONE_BTN" },
	-- 31 Dec 2026 (Rob via Sparring 31-12: "1 en 3 ja"): the page "Level 60, now what?" (ForeverLevel60.lua).
	level60 = { fn = function() if ns.ShowForeverOverviewPage then ns.ShowForeverOverviewPage("l60") end end, label = "FL60_BTN" },
	legacy = { page = "legacy", label = "FOV_TAB_LEGACY" },
	-- 21 Nov 2026 (Wolfsbane): Find on Two-Handed Swords (spell 202) with the arrow to the nearest weapon master.
	twohand = { fn = function()
		if ns.ShowForeverFind then
			ns.ShowForeverFind("weapon", 202)
		end
		local rows = ns.ForeverWeaponFindRows and ns.ForeverWeaponFindRows(202)
		if type(rows) == "table" and rows[1] and rows[1].go then
			rows[1].go()
		end
	end, label = "FCQ_BTN" },
	camp = { page = "camp", label = "FOV_TAB_CAMP" },
	-- 1 Dec 2026 (riding at 40): Find on the riding trainers, with the arrow to your own race's trainer.
	riding = { fn = function()
		if ns.ShowForeverFind then
			ns.ShowForeverFind("shop", "riding")
		end
		local rows = ns.ForeverVendorFindRows and ns.ForeverVendorFindRows("riding")
		for _, r in ipairs(type(rows) == "table" and rows or {}) do
			if r.yours and r.go then
				r.go()
				break
			end
		end
	end, label = "FCQ_BTN" },
	-- No "talent" action, on purpose (Rob, 22 Nov 2026: "knop weg"): an addon that opens the talent window taints the
	-- action bars (docs/forever/TALENTKNOP_TAINT_2026-11-22.md). The line names the player's own key instead.
	-- 21 Nov 2026: Dual Spec is bought from your class trainer.
	dualspec = { fn = function() if ns.ForeverTrainerGo then ns.ForeverTrainerGo() end end, label = "HOME_FOREVER_BTN_GO" },
	-- 23 Nov 2026 (Rob via sparring: "Ik volg jullie advies weer."): the arrow to whoever takes a finished quest, read
	-- live from QuestieDB when the player has it (ForeverQuestieDB.lua).
	turnin = { fn = function() if ns.ForeverQuestieGoTurnIn then ns.ForeverQuestieGoTurnIn() end end, label = "FQDB_BTN_TURNIN" },
	-- 11 Dec 2026 (day plan of Sparring 11-12, job 3): the "stuck on a quest" offer opens that window (ForeverStuck.lua).
	stuck = { fn = function() if ns.ForeverStuckOpenOffer then ns.ForeverStuckOpenOffer() end end, label = "FSTUCK_BTN" },
	-- No "enchant" action, on purpose (25 Nov 2026, Rob's BugSack: "TextStatusBar.lua:110: attempt to compare a secret
	-- number value (execution tainted by 'MidnightHelper')" after ToggleCharacter from this button): opening the
	-- character window from addon code taints the PlayerFrame bars, even inside a pcall. The line names the player's
	-- own key instead (ForeverEnchantCheck.lua), like the talent line.
}
ns.FOREVER_DONOW_ACTS = ACTS

--- What the button of one line does, and its label key; nil = that line has no button. `key`: the vendor key of a "tool"
--- line, the number of a "wear" line. 30 Dec 2026: moved here from ForeverOverview.lua, so the short version's lines and
--- the overview's cards do the same.
function ns.ForeverDoNowAct(kind, key)
	-- 23 Nov 2026: an upgrade in your bags (ForeverWear.lua): the card's button is "Wear it" for that line.
	if kind == "wear" and key then
		return function()
			if ns.ForeverWearGo then
				ns.ForeverWearGo(key)
			end
		end, (ns.ForeverWearLabel and ns.ForeverWearLabel(key)) or "FWEAR_BTN" -- 27 Nov 2026: a bag says Put it on / Swap
	end
	-- 30 Dec 2026: "cast Summon Felsteed once" needs no trainer, so no button; "learn Summon Felsteed / Warhorse" goes to
	-- that quest, not to an older class quest that is still open.
	-- 1 Jan 2027: "free" = riding comes free from Grayson / Danitha; the riding button goes to your race's paid trainer.
	if kind == "riding" and (key == "cast" or key == "free") then
		return nil
	end
	if kind == "classquest" and key then
		return function()
			if ns.ForeverClassQuestGo then
				ns.ForeverClassQuestGo(key)
			end
		end, "FCQ_BTN"
	end
	if kind == "tool" and key then
		return function()
			if SlashCmdList and SlashCmdList["MIDNIGHTHELPER"] then
				SlashCmdList["MIDNIGHTHELPER"]("vendor " .. key)
			end
		end, "FOV_GO_SHORT"
	end
	local a = ACTS[kind]
	if not a then
		return nil
	end
	if a.page and not a.fn then
		return function()
			if ns.ShowForeverOverviewPage then
				ns.ShowForeverOverviewPage(a.page)
			end
		end, a.label
	end
	return a.fn, a.label
end

-- 2 Jan 2027 (Rob via Sparring 02-01: "sowieso in dothisnow moeten er klikbare knoppen kunnen komen ook in onze addon").
-- The long version has its buttons at the bottom, one per kind below; a line whose action has none there (riding, Dual
-- Spec, Legacy, camping, a tool) gets it as a link behind its sentence, like [Wear it].
local BOTTOM = { level60 = true, classquest = true, trainer = true, ranks = true, weapons = true, profs = true,
	dungeons = true, turnin = true, zonetip = true, stuck = true }

--- " [Show the way]" for such a line of the long version, or nil.
function ns.ForeverDoNowLink(it, actions)
	if it.kind == "wear" or (BOTTOM[it.kind] and not it.key and actions and actions[it.kind]) then
		return nil -- an upgrade has its own links; the others have their button at the bottom
	end
	local fn, label = ns.ForeverDoNowAct(it.kind, it.key)
	if not (fn and label) then
		return nil
	end
	return ("  |Hmhdonow:%s:%s|h%s[%s]|r|h"):format(it.kind, tostring(it.key or ""), GOOD, ns:L(label))
end

--- A click on such a link. true = it was ours.
function ns.ForeverDoNowLinkClick(link)
	local kind, key = tostring(link):match("^mhdonow:(%w+):(.*)$")
	if not kind then
		return false
	end
	local fn = ns.ForeverDoNowAct(kind, key ~= "" and key or nil)
	if fn then
		fn()
	end
	return true
end

-- 14 Dec 2026 (Rob via Sparring 14-12, on "Mogen ze in de addon?": "ja dat mag"): Rob's own icons (ComfyUI; trainer 1,
-- beroep 1, dungeon 3) in front of the trainer, profession and dungeon lines, here and on the overview's Now card.
-- Rob's test (Sparring 14-12, Rob: "2 iets groter"): at text height the dungeon icon was a green blur. Now about 1.5x
-- the text: `px` per place (this window 16 on ~10 px text; the overview passes its own). The weapon-trainer line
-- ("You can learn 1 weapon skill …") gets the trainer book too (Sparring's choice, can go back).
local ICON_DIR = "Interface\\AddOns\\MidnightHelper\\Media\\Icons\\"
local KIND_ICON = {
	trainer = ICON_DIR .. "dodn_trainer_64.png",
	weapons = ICON_DIR .. "dodn_trainer_64.png",
	profs = ICON_DIR .. "dodn_beroep_64.png",
	dungeons = ICON_DIR .. "dodn_dungeon_64.png",
}
ns.FOREVER_DONOW_KIND_ICON = KIND_ICON
local ICON_PX = 16
--- "|T…|t " for a line kind with its own icon, else "". px = size in pixels (default: this window's 16).
function ns.ForeverDoNowIcon(kind, px)
	local p = kind and KIND_ICON[kind]
	px = tonumber(px) or ICON_PX
	return p and ("|T" .. p .. ":" .. px .. ":" .. px .. "|t ") or ""
end

local function ItemIcon(id)
	local f = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
	if f and id then
		local ok, t = pcall(f, id)
		if ok and t then
			return t
		end
	end
	return "Interface\\Icons\\INV_Misc_QuestionMark"
end

local function SpellTex(id)
	if id and C_Spell and C_Spell.GetSpellTexture then
		local ok, t = pcall(C_Spell.GetSpellTexture, id)
		if ok and t then
			return t
		end
	end
	return nil
end

-- 30 Dec 2026, the short version: which 3 to-dos come first (1 = first). MH's own choice (reported to Rob): a talent point
-- stays on top (22 Nov, "talent b"), then what makes you stronger or stops you from playing, then what can wait. The
-- order inside one number is the window's own.
local KIND_PRIO = { talent = 1, trainer = 2, riding = 4, ranks = 5, nobar = 6, pet = 7, classquest = 8, weapons = 9,
	twohand = 10, buff = 11, legacy = 12, camp = 13, comp = 14, tool = 15 }
local SHORT_MAX = 3
-- For a to-do without its own icon, spell or item.
local SHORT_ICON = { talent = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_1", ranks = "Interface\\Icons\\INV_Misc_Book_09",
	classquest = "Interface\\GossipFrame\\AvailableQuestIcon", turnin = "Interface\\GossipFrame\\ActiveQuestIcon", legacy = "Interface\\Icons\\INV_Misc_Note_01" }

--- The to-dos of the short version: the first SHORT_MAX, how many lines are left ("+ N more": the other to-dos and every
--- tip), and all to-dos in order (/mh donow check). Upgrades in your bags have their own lines and do not count.
--- 30 Dec 2026 (Sparring, on Rob's "All caught up" with 2 quests to turn in where Rob stood): a tip with `near` takes a place the
--- to-dos leave free. It stays a tip: it never opens the window by itself (Decision looks at info.now).
local function ShortPick(info)
	local all, mount, near = {}, {}, {}
	for _, it in ipairs(info.items or {}) do
		if it.tip and it.near then
			near[#near + 1] = it
		end
		if not it.tip and it.kind == "classquest" and it.key then
			mount[it.key] = true
		end
	end
	for i, it in ipairs(info.items or {}) do
		if not it.tip and it.kind ~= "wear" then
			-- The class quest line of the same quest as a "Learn: Summon Felsteed" line: one of the two is enough.
			all[#all + 1] = { it = it, i = i, p = it.chain and mount[it.chain] and 50 or it.prio or KIND_PRIO[it.kind] or 50 }
		end
	end
	table.sort(all, function(a, b)
		if a.p ~= b.p then
			return a.p < b.p
		end
		return a.i < b.i
	end)
	local top = {}
	for i = 1, math.min(SHORT_MAX, #all) do
		top[i] = all[i].it
	end
	local todo = #top
	for _, it in ipairs(near) do
		if #top < SHORT_MAX then
			top[#top + 1] = it
		end
	end
	return top, #all + #(info.tips or {}) - #top, all, todo
end
ns.ForeverDoNowShortPick = ShortPick -- offline test

local Collect -- defined below; ns.ForeverDoNowCollect needs the local
--- The same lists the window shows, for the overview (pcall'd there).
function ns.ForeverDoNowCollect()
	return Collect()
end

--- 2 Jan 2027 (Sparring 02-01, on Rob's screenshot: "All caught up" right above "2 quests ready to turn in"): the heading
--- when there is no to-do, for the window (long and short) and for Twinmap. Tips left = "Nothing urgent". The best stats
--- are nearly always there and nothing you can finish, so they do not count.
--- @return the text, how many tips count
function ns.ForeverDoNowHead(info)
	local n = 0
	for _, it in ipairs(type(info) == "table" and info.items or {}) do
		if it.tip and it.kind ~= "stats" then
			n = n + 1
		end
	end
	return ns:L(n > 0 and "FDONOW_HEAD_TIPS" or "FDONOW_HEAD_DONE"), n
end

--- 12 Dec 2026 (Rob via Sparring 12-12: "ik heb de tas gewisseld maar dt blijft in het scherm staan, kan dat dynamisch
--- worden geupdate ??"): a fingerprint of the lines, so the overview's Now page can tell that the list changed.
function ns.ForeverDoNowSig(info)
	local parts = {}
	for _, it in ipairs(type(info) == "table" and info.items or {}) do
		parts[#parts + 1] = tostring(it.kind) .. ":" .. tostring(it.text)
	end
	return table.concat(parts, "\n")
end

--- 1 Jan 2027 (Sparring): the riding lines were one white block in the tooltip, like the class quest was. Their texts carry
--- "|n" where the tooltip starts a new line; the to-do itself stays one sentence. What each line is, per text: the head
--- (gold), what to do (white), a price or a condition (orange), what is free (green), where (grey).
local RideText
do
	local COLOR = { head = { 1, 0.82, 0 }, todo = { 1, 1, 1 }, cond = { 1, 0.69, 0.38 }, free = { 0.5, 1, 0.5 }, where = { 0.75, 0.75, 0.75 } }
	local ROLES = {
		FDONOW_RIDE_SAVE_FMT = { "head", "cond" },
		FDONOW_RIDE_FREEMOUNT = { "head", "free" },
		FDONOW_RIDE_FMT = { "head", "todo", "cond", "free" },
		FDONOW_RIDE_ANY_FMT = { "head", "todo", "cond", "free" },
		FDONOW_RIDE_SAVE_WARLOCK_FMT = { "head", "free" },
		FDONOW_RIDE_WARLOCK_ONLY_FMT = { "head", "todo", "where", "free" },
		FDONOW_RIDE_PALADIN_FMT = { "head", "todo", "where" },
		FDONOW_RIDE_SAVE_PALADIN_FMT = { "head", "where", "cond", "where" },
		FDONOW_RIDE_PALADIN_ONLY_FMT = { "head", "todo", "where" },
		FDONOW_RIDE_PALADIN_CHARGER_FMT = { "head", "cond", "where" },
		FDONOW_RIDE_FELSTEED_FMT = { "head", "todo", "where" },
	}
	--- @param into table: into[sentence] = its tooltip lines { { text, r, g, b }, … }
	--- @return the whole sentence on one line
	function RideText(into, key, ...)
		local raw = ns:L(key):format(...)
		local flat = raw:gsub("|n", " ")
		local lines = {}
		for s in (raw .. "|n"):gmatch("(.-)|n") do
			local c = COLOR[(ROLES[key] or {})[#lines + 1] or "todo"]
			if #lines == 0 then
				s = s:gsub("[%s\194\160]*:$", "") -- "Learn to ride:" is a head here
			end
			lines[#lines + 1] = { ns.ForeverCQCap and ns.ForeverCQCap(s) or s, c[1], c[2], c[3] }
		end
		into[flat] = lines
		return flat
	end
end

function Collect()
	local level = UnitLevel and UnitLevel("player") or 1
	-- items: every now- and tip-line in order, { text, kind, tip = true for a tip, key = vendor key for a tool }.
	local out = { now = {}, actions = {}, soon = {}, tips = {}, items = {} }
	-- spells: the spell ids the line names (19 Nov 2026): the overview's Now card shows them as icons with the game's
	-- tooltip (its list scrolls, so links in the text could not answer the mouse there).
	-- wiw (29 Nov 2026, Fable check): the What is what topic of this line when its kind's topic does not fit (the writ and
	-- reagent lines are kind "tool", which would link "Profession tools").
	local function item(text, kind, tip, key, spells, wiw)
		out.items[#out.items + 1] = { text = text, kind = kind, tip = tip, key = key, spells = spells, wiw = wiw }
	end
	-- 30 Dec 2026: the short version's words for the to-do just added; prio and icon only when its kind's own do not fit.
	local function short(text, prio, icon)
		local it = out.items[#out.items]
		it.short, it.prio, it.icon = text, prio, icon
	end
	-- 11 Dec 2026 (day plan of Sparring 11-12, job 2): after 2+ hours away, the look back (ForeverWelcomeBack.lua) for 15
	-- minutes. A tip, first in the list: it never opens the window by itself (no pop-ups, Discord 6 Dec).
	if ns.ForeverWelcomeBackTip then
		local okB, wb = pcall(ns.ForeverWelcomeBackTip)
		if okB and type(wb) == "string" then
			out.tips[#out.tips + 1] = wb
			item(wb, "welcome", true)
		end
	end
	-- 31 Dec 2026: at level 60, until this character opened the page once (ForeverLevel60.lua). A tip: no pop-up.
	if ns.ForeverLevel60Tip then
		local okL, lt = pcall(ns.ForeverLevel60Tip)
		if okL and type(lt) == "string" then
			out.tips[#out.tips + 1] = lt
			item(lt, "level60", true)
			out.actions.level60 = true
		end
	end
	-- 12 Nov 2026 (O26, Rob via sparring: "A, eerst klein"): room for a main profession. Only when both readings of
	-- ns.ForeverPrimaryCount agree. A tip, not a to-do: it does NOT make the window appear by itself (most new
	-- characters have room, and a window that never goes away is noise); it shows when the window is up anyway.
	if ns.ForeverPrimaryCount then
		local okP, n = pcall(ns.ForeverPrimaryCount)
		if okP and type(n) == "number" and n < 2 then
			out.tips[#out.tips + 1] = (n == 1) and ns:L("FDONOW_PROF_ONE") or ns:L("FDONOW_PROF_TWO")
			item(out.tips[#out.tips], "profs", true)
			out.actions.profs = true
		end
	end
	-- 14 Nov 2026 (Rob via sparring: "Voor A, beginnen we met stap 1"): dungeons that fit your level. A tip, like the
	-- profession one: it fits at almost every level, so it must not make the window appear by itself.
	if ns.ForeverDungeonTip then
		local okD, tip = pcall(ns.ForeverDungeonTip)
		if okD and tip then
			out.tips[#out.tips + 1] = tip
			item(tip, "dungeons", true)
			out.actions.dungeons = true
		end
	end
	-- 6 Dec 2026 (Rob via Sparring 06-12: "alles ja"): your zone is getting too low → the next zone (ForeverZoneTip.lua).
	-- A tip: it does not make the window appear by itself.
	if ns.ForeverZoneTipLine then
		local okZ, zt = pcall(ns.ForeverZoneTipLine)
		if okZ and type(zt) == "string" then
			out.tips[#out.tips + 1] = zt
			item(zt, "zonetip", true)
			out.actions.zonetip = true
		end
	end
	-- Best stats for you now (tips: they never open the window by themselves).
	for _, s in ipairs(StatLines()) do
		out.tips[#out.tips + 1] = s
		item(s, "stats", true)
	end
	-- Do this now
	local r = ns.ForeverTrainerCompute and ns.ForeverTrainerCompute(level)
	if r and #r.now > 0 then
		out.now[#out.now + 1] = ns:L("HOME_FOREVER_TRAINER_NOW_FMT"):format(#r.now, Money(r.total))
		item(out.now[#out.now], "trainer")
		short(ns:LN("FDNS_TRAINER_FMT", #r.now, #r.now))
		out.actions.trainer = true
	end
	local nRank = ns.ForeverRankCount and ns.ForeverRankCount() or 0
	if nRank > 0 then
		out.now[#out.now + 1] = (ns.ForeverRankSentence and ns.ForeverRankSentence()) or ns:LN("FRANK_HOME_FMT", nRank, nRank)
		item(out.now[#out.now], "ranks")
		short(ns:L("FDNS_RANKS_FMT"):format(nRank))
		out.actions.ranks = true
	end
	-- 10 Dec 2026 (Rob: "Het ontwerp voor Pussy hier wil ik ook graag in 5.18.5 hebben"): your hunter pet has free training
	-- points → spend them with Beast Training (ForeverPet.lua, step 1). A to-do: free points are something to do now.
	-- Step 2 (same day, Rob: "Er staat nu bij 'Doe dit nu' dat ik ze moet besteden met Beast Training, terwijl er niks
	-- te trainen valt"): a to-do only when something can be taught now (or the pet trainer has a new rank); "nothing
	-- now, the next step is …" is a tip and does not open the window by itself.
	if ns.ForeverPetLine then
		local okP, petLine, _, petLow, petWhat = pcall(ns.ForeverPetLine)
		if okP and type(petLine) == "string" then
			if petLow then
				out.tips[#out.tips + 1] = petLine
				item(petLine, "pet", true)
			else
				out.now[#out.now + 1] = petLine
				item(petLine, "pet", nil, nil, { 5149 })
				short(ns:L(petWhat == "trainer" and "FDNS_PET_TRAINER" or "FDNS_PET"))
			end
		end
	end
	-- Class quest that unlocks something (16 Nov 2026, ForeverClassQuests.lua): a to-do, with the arrow button.
	-- A low-priority one (mage Study, 18 Nov 2026, Rob: "lager zetten") is a tip instead: after every to-do, and it does
	-- not open the window by itself.
	if ns.ForeverClassQuestNow then
		local okC, cq, _, low = pcall(ns.ForeverClassQuestNow)
		if okC and cq then
			local okQ, p = pcall(ns.ForeverClassQuestNowParts or type, nil)
			p = okQ and type(p) == "table" and p or nil
			if low then
				out.tips[#out.tips + 1] = cq
				item(cq, "classquest", true)
			else
				out.now[#out.now + 1] = cq
				item(cq, "classquest")
				if p and p.chain then
					short(ns:L(p.general and "FCQ_GEN_TITLE_FMT" or "FOV_CQ_TITLE_FMT"):format(p.chain))
					out.items[#out.items].chain = p.key
				end
			end
			out.items[#out.items].lines = p and p.lines or nil -- the tooltip: one line per thing (RowEnter)
			out.actions.classquest = true
		end
	end
	if not KeyBlockOn() then
		local noBar, noBarLinks, noBarIds = NoBarSpells()
		if #noBar > 0 then
			out.now[#out.now + 1] = ns:L("FDONOW_NOBAR_FMT"):format(table.concat(noBarLinks, ", "))
			item(out.now[#out.now], "nobar", nil, nil, noBarIds)
			short(ns:L("FDNS_NOBAR_FMT"):format(noBar[1] .. (#noBar > 1 and (" +" .. (#noBar - 1)) or "")))
		end
	end
	-- 19 Nov 2026 (Rob: he found Comprehend Scroll himself, "Maar dit verrast mij"): an untranslated scroll in your bags
	-- (the 17 of ForeverProfGuide.lua, GEMETEN ItemSparse RequiredSkill 3012) → use Comprehend Scroll from the General tab
	-- (where Rob found it), or, without the spell and level 6+, learn it at your class trainer. Mages only.
	if select(2, UnitClass("player")) == "MAGE" and ns.ForeverCompScrollsCarried then
		local nScroll = ns.ForeverCompScrollsCarried()
		if nScroll > 0 then
			local spell = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(1296017)) or "Comprehend Scroll"
			if ns.ForeverKnowsComprehend and ns.ForeverKnowsComprehend() then
				-- 30 Dec 2026: the missing-buff icon offers them one by one; then the line points at the icon.
				local offers, nReady = false, 0
				if ns.ForeverScrollIconOffers then
					offers, nReady = ns.ForeverScrollIconOffers()
				end
				if offers then
					out.now[#out.now + 1] = ns:L("FDONOW_COMP_ICON_FMT"):format(nReady, SpellLink(1296017, spell))
				else
					local tab = ns.ForeverSpellbookGeneralTab and ns.ForeverSpellbookGeneralTab() or "General"
					out.now[#out.now + 1] = ns:L("FDONOW_COMP_USE_FMT"):format(nScroll, SpellLink(1296017, spell), tab)
				end
				item(out.now[#out.now], "comp", nil, nil, { 1296017 })
				short(ns:L("FDNS_COMP_FMT"):format(offers and nReady or nScroll))
			elseif level >= 6 then
				out.now[#out.now + 1] = ns:L("FDONOW_COMP_LEARN_FMT"):format(nScroll, SpellLink(1296017, spell))
				-- Its own kind: the overview folds every "trainer" line into its one rich trainer row (ForeverOverview
				-- NowItems), which would drop this sentence.
				item(out.now[#out.now], "comp", nil, nil, { 1296017 })
				short(ns:L("FDNS_LEARN_FMT"):format(spell))
			end
		end
	end
	-- 21 Nov 2026 (Rob: "Ja, graag"): Study known and off cooldown → a tip with the library and your feathers. A tip, not a
	-- to-do (Study is low priority, Rob 18 Nov: "lager zetten"). Cooldown from C_Spell.GetSpellCooldown (1 h, DB2).
	if select(2, UnitClass("player")) == "MAGE" and ns.ForeverStudyLibraryLine and IsPlayerSpell
		and select(2, pcall(IsPlayerSpell, 1302508)) == true then
		local ready = true
		if C_Spell and C_Spell.GetSpellCooldown then
			local okC, cd = pcall(C_Spell.GetSpellCooldown, 1302508)
			if okC and type(cd) == "table" and type(cd.duration) == "number" and not (issecretvalue and issecretvalue(cd.duration))
				and cd.duration > 2 then
				ready = false
			end
		end
		local lib = ns.ForeverStudyLibraryLine()
		if ready and lib then
			local feather = ns.ForeverStudyFeatherLine()
			out.tips[#out.tips + 1] = ns:L("FDONOW_STUDY_READY_FMT"):format(SpellLink(1302508,
				(C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(1302508)) or "Study"), lib, feather)
			item(out.tips[#out.tips], "study", true, nil, { 1302508 })
		end
	end
	-- 12 Dec 2026 (Rob via Sparring 12-12: "Het is natuurlijk onzin dat we dat op deze manier doen"): only the weapon
	-- skills that fit your direction are a to-do; the rest is a small grey line under it. No direction = a tip; nothing
	-- fits = no line here (the start page's trainer block says it). The decision lives in ns.ForeverWeaponsAdvice
	-- (ForeverWeapons.lua); /mh weapons check prints it with the reason.
	local adv = ns.ForeverWeaponsAdvice and ns.ForeverWeaponsAdvice()
	if adv and adv.now then
		-- The small line stays OUT of the now-text: the look back (ForeverWelcomeBack.lua) puts the first now-line in a
		-- sentence. The window (Render) and the overview's Now card draw it under the line.
		out.now[#out.now + 1] = adv.head
		item(adv.head, "weapons")
		out.items[#out.items].sub = adv.sub
		if adv.n then
			short(ns:L("FDNS_WEAP_FMT"):format(adv.n))
		end
		if adv.sub then
			out.nowSub = out.nowSub or {}
			out.nowSub[adv.head] = adv.sub
		end
		out.actions.weapons = true
	elseif adv and adv.tip then
		out.tips[#out.tips + 1] = adv.head
		item(adv.head, "weapons", true)
		out.actions.weapons = true
	end
	-- 21 Nov 2026 (Rob via sparring: "Ja, doe dat maar"): an unused talent point → the next talent of your order
	-- (ForeverTalentNext.lua). A to-do: a free point is something to do now.
	if ns.ForeverTalentNextLine then
		local okT, line, spell = pcall(ns.ForeverTalentNextLine)
		if okT and line then
			out.now[#out.now + 1] = line
			item(line, "talent", nil, nil, spell and { spell } or nil)
			short(spell and ns:L("FDNS_TALENT_FMT"):format(SpellName(spell)) or ns:L("FDNS_TALENT_ANY"))
			-- 22 Nov 2026 (Rob via sparring: "kunnen we de talent point meer laten opvallen", then "talent b"): the window
			-- shows this line on top, in gold (Render). Its button went the same day (Rob: "knop weg", see ACTS).
			out.talent = line
		end
	end
	-- 21 Nov 2026 (Rob via sparring: "Heb ik een two-handed sword nodig?"; GO "Ja, voeg dat maar toe"): the Wolfsbane class
	-- quest (Undead Paladin, item 267369 = a two-handed sword, GEMETEN by sparring's research) is no use without the skill.
	-- From 18 (its first quest can be taken then) a tip, from 20 a to-do: learn Two-Handed Swords (spell 202) first.
	-- Known = C_SpellBook.IsSpellKnown, then IsPlayerSpell / IsSpellKnown (IsPlayerSpell is only a deprecation fallback
	-- in Forever, GEMETEN in ForeverBlock.lua KnownId, 18 Nov 2026).
	local function Knows(id)
		for _, fn in ipairs({ C_SpellBook and C_SpellBook.IsSpellKnown or false, IsPlayerSpell or false,
			IsSpellKnown or false }) do
			if fn then
				local okK, v = pcall(fn, id)
				if okK and v == true then
					return true
				end
			end
		end
		return false
	end
	if select(2, UnitClass("player")) == "PALADIN" and level >= 18 and ns.ForeverClassQuestList and not Knows(202) then
		local okW, list = pcall(ns.ForeverClassQuestList)
		local wolfName = ns:L("FCQ_CHAIN_PA_WOLFSBANE")
		for _, e in ipairs(okW and type(list) == "table" and list or {}) do
			if e.chain == wolfName and e.state ~= "done" and not e.parked and not e.off then -- put away with Not now / Skip all
				-- Archibald (npc 11870) teaches it in Undercity (map 1458, ForeverWeapons.lua); the client names the city.
				local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(1458)
				-- His client name: "Archibald" except ptBR and ruRU (Wowhead Forever npc 11870 per locale, mh-writer 21 Nov).
				local loc = GetLocale and GetLocale() or "enUS"
				local npc = (loc == "ptBR" and "Arquibaldo") or (loc == "ruRU" and "Арчибальд") or "Archibald"
				local s = ns:L("FDONOW_WOLFSBANE_FMT"):format(e.chain, npc, info and info.name or "Undercity")
				if level >= 20 then
					out.now[#out.now + 1] = s
					item(s, "twohand")
					short(ns:L("FDNS_LEARN_FMT"):format(SpellName(202)))
				else
					out.tips[#out.tips + 1] = s
					item(s, "twohand", true)
				end
			end
		end
	end
	-- 21 Nov 2026 (same GO): Dual Spec from level 40 (Blizzard). Known = the switch spell 63644 (Activate Secondary Spec;
	-- the id is GEMETEN in DB2 by sparring's research, that the client reports it as known after learning = AFGELEID; /mh
	-- donow check prints it). A tip: it never opens the window by itself.
	if level >= 40 and not Knows(63644) then
		-- Paladin (sparring 21 Nov: "vanaf 40 tip: tweede spec = Prot"): the second set as Protection; MH follows the
		-- Protection order when the direction is Protection (ForeverTalentNext.lua).
		-- 27 Nov 2026 (Rob: "Ja en ja"): players report that a switch can overwrite bar slots; said right with the advice.
		local ds = ns:L("FDONOW_DUALSPEC") .. " " .. ns:L("FDONOW_DUALSPEC_BARS")
		if select(2, UnitClass("player")) == "PALADIN" then
			ds = ds .. " " .. ns:L("FTALENT_PROT_SECOND")
		end
		out.tips[#out.tips + 1] = ds
		-- Its own kind: the overview folds every "trainer" line into its one trainer row, which would drop this one.
		item(out.tips[#out.tips], "dualspec", true)
	end
	-- 1 Dec 2026 (Sparring 01-12, beginners' questions general 1+2; Rob's go for the queue). Riding at 40. Research:
	-- C:\Users\RobHu\Tools\verhuizing\RIDING40_2026-12-01.md. GEMETEN: Apprentice Riding = 33388 (DB2 71139), Journeyman
	-- 33391; "Learning to Ride" requires level 40 (QuestieDB), one per race, at that race's trainer (ForeverCitySpots
	-- "riding"); the first mount is free (Wowhead guide 21 Nov); Blizzard 9 Nov: the Warlock's Felsteed quest teaches
	-- riding, and summoning the Felsteed once teaches it to who finished before. 100 gold / 90 at Honored: NOT posted by
	-- Blizzard (interview + guides + one player's 90 g), so the text says "about". Paladin at 40: no Blizzard line and
	-- players report both, so the text says it is not certain (Sparring: an honest line). From 30 a tip to save up.
	local riding = Knows(33388) or Knows(33391)
	local rideLines = {} -- sentence -> its tooltip lines (RideText)
	if level >= 30 and not riding then
		local ride = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(33388)) or "Apprentice Riding"
		local cls = select(2, UnitClass("player"))
		-- 1 Dec 2026 (controleronde Warlock A F1/F3 + B F3): a Warlock's Felsteed quest teaches riding for free (Blizzard
		-- 9 Nov), so no "save 100 gold" and no riding trainer: his own lines, and the button goes to the class quest.
		local fel = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(5784)) or "Summon Felsteed"
		local function SpellN(id, en)
			return (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)) or en
		end
		local race
		if UnitRace then
			local _, r, id = UnitRace("player")
			race = (id == 95 or id == 96) and "Skyborne" or r
		end
		-- 1 Dec 2026 (controleronde Paladin A F1/T1 + B F2/T1-T3): the Paladin's horse at 40 is free and needs no riding
		-- skill (DB2 MountCapability 555/556 ReqRidingSkill 0, GEMETEN); whether the quest teaches Apprentice Riding is not
		-- certain. The Charger (60) teaches Journeyman since 25 Nov; who did it before learns it free at Grayson / Danitha.
		-- Class mount names from the client: Warhorse 13819 (Alliance) / 1279399 (Undead), Charger 23214 / 1296534.
		local horseId = (race == "Scourge") and 1279399 or 13819
		local horse = SpellN(horseId, "Summon Warhorse")
		local hasHorse = Knows(13819) or Knows(1279399)
		local hasCharger = Knows(23214) or Knows(1296534)
		-- 1 Jan 2027: class quests switched off: nothing about the free mount that only a class quest gives
		local mountOff = ns.ForeverCQAllOff and ns.ForeverCQAllOff()
			and ((cls == "PALADIN" and not hasHorse and not hasCharger) or (cls == "WARLOCK" and not Knows(5784)))
		if mountOff then
			out.parkedMount = "all"
		elseif level < 40 and cls == "PALADIN" then
			out.tips[#out.tips + 1] = RideText(rideLines, "FDONOW_RIDE_SAVE_PALADIN_FMT", horse, ride)
			item(out.tips[#out.tips], "classquest", true)
		elseif cls == "PALADIN" and hasCharger then
			local charger = SpellN((race == "Scourge") and 1296534 or 23214, "Summon Charger")
			out.tips[#out.tips + 1] = RideText(rideLines, "FDONOW_RIDE_PALADIN_CHARGER_FMT", charger)
			item(out.tips[#out.tips], "riding", true, "free", { 33391 }) -- 1 Jan 2027: was missing, so the list never showed it
		elseif cls == "PALADIN" and hasHorse then
			out.tips[#out.tips + 1] = RideText(rideLines, "FDONOW_RIDE_PALADIN_FMT", horse, ride)
			item(out.tips[#out.tips], "riding", true, "free", { 33388 }) -- no button: it goes to the paid trainer
		elseif cls == "PALADIN" and ns.ForeverCQParked and ns.ForeverCQParked("warhorse") then
			out.parkedMount = "warhorse" -- put away with Not now on its card: no line here (/mh donow check)
		elseif cls == "PALADIN" then
			out.now[#out.now + 1] = RideText(rideLines, "FDONOW_RIDE_PALADIN_ONLY_FMT", horse)
			item(out.now[#out.now], "classquest", nil, "warhorse")
			short(ns:L("FDNS_LEARN_FMT"):format(horse), 4, SpellTex(horseId))
		elseif level < 40 and cls == "WARLOCK" then
			out.tips[#out.tips + 1] = RideText(rideLines, "FDONOW_RIDE_SAVE_WARLOCK_FMT", fel)
			item(out.tips[#out.tips], "classquest", true)
		elseif level < 40 then
			out.tips[#out.tips + 1] = RideText(rideLines, "FDONOW_RIDE_SAVE_FMT", ride)
			item(out.tips[#out.tips], "riding", true)
		elseif cls == "WARLOCK" and not Knows(5784) and ns.ForeverCQParked and ns.ForeverCQParked("felsteed") then
			out.parkedMount = "felsteed"
		elseif cls == "WARLOCK" and not Knows(5784) then
			out.now[#out.now + 1] = RideText(rideLines, "FDONOW_RIDE_WARLOCK_ONLY_FMT", fel, ride)
			item(out.now[#out.now], "classquest", nil, "felsteed")
			short(ns:L("FDNS_LEARN_FMT"):format(fel), 4, SpellTex(5784))
		elseif cls == "WARLOCK" and Knows(5784) then
			-- Felsteed known, riding not: Blizzard's own fix (9 Nov) is to summon it once.
			out.now[#out.now + 1] = RideText(rideLines, "FDONOW_RIDE_FELSTEED_FMT", fel, ride)
			item(out.now[#out.now], "riding", nil, "cast", { 5784 })
			short(ns:L("FDNS_CAST_FMT"):format(fel))
		else
			local t = ns.ForeverRidingTrainerOf and race and ns.ForeverRidingTrainerOf(race)
			local zone = t and C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(t.map)
			-- No NPC name in the sentence: the data holds Wowhead's English names, the client name wins (CLAUDE.md). The
			-- zone comes from the client; the button sets the arrow to him.
			local s = t and RideText(rideLines, "FDONOW_RIDE_FMT", ride, zone and zone.name or "?")
				or RideText(rideLines, "FDONOW_RIDE_ANY_FMT", ride)
			out.now[#out.now + 1] = s
			item(s, "riding", nil, nil, { 33388 })
			short(ns:L("FDNS_LEARN_FMT"):format(ride))
			out.actions.riding = true
		end
	elseif riding and level >= 40 and level <= 41 then
		-- 1 Dec 2026 late (controleronde Priest A T5; Rob via Sparring 01-12: "advies"): the "first mount is free" line used
		-- to vanish the moment you learned riding, which is exactly when you can fetch it (the mount seller's quest comes
		-- after Apprentice Riding: Wowhead quests 97045/97017/97046/95511/96997/96989, GEMETEN by A). Whether you already
		-- took the mount cannot be read for every race, so: a tip for levels 40-41 only. Not for a Warlock or a Paladin
		-- (their own class mount).
		local cls = select(2, UnitClass("player"))
		if cls ~= "WARLOCK" and cls ~= "PALADIN" then
			out.tips[#out.tips + 1] = RideText(rideLines, "FDONOW_RIDE_FREEMOUNT")
			item(out.tips[#out.tips], "riding", true)
		end
	end
	do
		local it = out.items[#out.items]
		if it and rideLines[it.text] then
			it.lines = rideLines[it.text]
		end
	end
	if ns.GetForeverMissingBuffs and ns.MissingBuffSentence then
		local ok, list = pcall(ns.GetForeverMissingBuffs)
		if ok and type(list) == "table" then
			for _, e in ipairs(list) do
				-- A buff that only runs out soon (19 Nov 2026) is the buff icon's job, not a to-do that opens this window.
				if not e.expiring then
					out.now[#out.now + 1] = ns.MissingBuffSentence(e, false)
					item(out.now[#out.now], "buff")
					-- The icon already asks for it; with the icon off this line is the only one, so then it goes up.
					local iconOn = ns.IsMissingBuffEnabled and ns.IsMissingBuffEnabled()
					short(ns.MissingBuffShort and ns.MissingBuffShort(e) or e.name, not iconOn and 3 or nil, e.icon)
				end
			end
		end
	end
	-- 17 Nov 2026 (Legacy step 1, ForeverLegacy.lua): unused Legacy Points, only when the client lets us read them.
	if ns.ForeverLegacyNow then
		local okL, leg = pcall(ns.ForeverLegacyNow)
		if okL and leg then
			out.now[#out.now + 1] = leg
			item(leg, "legacy")
			local okS, st = pcall(ns.ForeverLegacyState or type, nil)
			local word = rawget(_G, "LEGACY_REWARD_TRACK_POINTS")
			if okS and type(st) == "table" and st.available then
				short(((type(word) == "string" and word ~= "") and word or "Legacy Points") .. ": " .. st.available)
			end
			out.actions.legacy = true
		end
	end
	-- 17 Nov 2026 (camping step 1, ForeverCamp.lua): near a fire without a camp buff → "sit down". Silent when unreadable.
	if ns.ForeverCampNow then
		local okF, camp, _, campKind = pcall(ns.ForeverCampNow)
		if okF and camp then
			out.now[#out.now + 1] = camp
			item(camp, "camp")
			if campKind then
				short(ns:L("FDNS_CAMP_" .. campKind), nil, campKind ~= "FIRE" and ItemIcon(211527) or SpellTex(1229739))
			end
			out.actions.camp = true
		end
	end
	-- 30 Dec 2026 (Rob via Sparring 30-12: "Ja, de twee en daarna één", ForeverFoodXP.lua): XP food in your bags and no
	-- food buff. A tip: it is gone every 15 minutes, so it may never open this window by itself.
	if ns.ForeverFoodXPLine then
		local okE, eat = pcall(ns.ForeverFoodXPLine)
		if okE and eat then
			out.tips[#out.tips + 1] = eat
			item(eat, "food", true, nil, nil, "FIRSTAID")
		end
	end
	if ns.ForeverMissingTools then
		local ok, tools = pcall(ns.ForeverMissingTools)
		if ok and type(tools) == "table" then
			for _, t in ipairs(tools) do
				out.now[#out.now + 1] = ns:L("FDONOW_TOOL_FMT"):format(t.prof, t.tool, "/mh vendor " .. t.key)
				item(out.now[#out.now], "tool", false, t.key)
				short(ns:L("FDNS_BUY_FMT"):format(t.tool), nil, t.item and ItemIcon(t.item))
				out.actions.tool = out.actions.tool or t.key
			end
		end
	end
	-- 27 Nov 2026 (Rob via Sparring 27-11: "nr 4 ja"): class reagents and ammo running out, with the nearest seller
	-- (ForeverClassVendors.lua). None left = a to-do, a few left = a tip; the card's button opens that vendor list.
	if ns.ForeverClassVendorLines then
		local okC, rows = pcall(ns.ForeverClassVendorLines)
		if okC and type(rows) == "table" then
			for _, r in ipairs(rows) do
				local list = r.now and out.now or out.tips
				list[#list + 1] = r.text
				item(r.text, "tool", not r.now, r.key, nil, "REAGENTS")
				if r.now and r.name then
					short(ns:L("FDNS_OUT_FMT"):format(r.name), 3, ItemIcon(r.item))
				end
				if r.now then
					out.actions.tool = out.actions.tool or r.key
				end
			end
		end
	end
	-- 28 Nov 2026 (Rob: "Ja, op A en B."): Craftsman's Writs in your bags (ForeverWrits.lua). Holding the item = a to-do
	-- ("bring it to …"), still to make = a tip; the card's button opens "Writ customers" with the arrow (/mh vendor writs).
	if ns.ForeverWritLines then
		local okW2, rows = pcall(ns.ForeverWritLines)
		if okW2 and type(rows) == "table" then
			for _, r in ipairs(rows) do
				local list = r.now and out.now or out.tips
				list[#list + 1] = r.text
				item(r.text, "tool", not r.now, r.key, nil, "WRITS")
				if r.now and r.name then
					short(ns:L("FDNS_BRING_FMT"):format(r.name), nil, ItemIcon(r.item))
				end
				if r.now then
					out.actions.tool = out.actions.tool or r.key
				end
			end
		end
	end
	-- 23 Nov 2026 (Rob via sparring: "Ja, doe maar OR-B. Maar dan moet je wel opvallen dat hij erin staat. En als er
	-- meerdere zijn in je tas, dan moet het ook blijven staan."): every upgrade in your bags, one line each, shown at the
	-- top (Render), green with an arrow, with [Wear it] and [Not this one] (ForeverWear.lua). out.wear = those lines.
	-- WEAR_TODO decides whether they open the window by themselves (Rob's choice A/B, see Decision).
	out.wear = {}
	if ns.ForeverWearLines then
		local okW, lines = pcall(ns.ForeverWearLines)
		if okW and type(lines) == "table" then
			out.wearLinks = {}
			for _, w in ipairs(lines) do
				out.wear[#out.wear + 1] = w.text
				out.wearLinks[#out.wearLinks + 1] = w.link
				item(w.plain, "wear", not WEAR_TODO, w.n)
			end
		end
	end
	-- 25 Nov 2026 (Rob via sparring: "het is goed zo met 1, 2 en 3"): slots that can carry an enchant but have none
	-- (ForeverEnchantCheck.lua). A tip: it does not make the window appear by itself. No button (see ACTS): the line
	-- names the key that opens the character window.
	if ns.ForeverEnchantMissingCount then
		local okE, nE = pcall(ns.ForeverEnchantMissingCount)
		if okE and type(nE) == "number" and nE > 0 then
			local s = (nE == 1) and ns:L("FENCH_DONOW_ONE") or ns:L("FENCH_DONOW_FMT"):format(nE)
			local key = ns.ForeverCharacterKeyText and ns.ForeverCharacterKeyText()
			if key then
				s = s .. " " .. ns:L("FENCH_KEY_FMT"):format(key)
			end
			out.tips[#out.tips + 1] = s
			item(s, "enchant", true)
		end
	end
	-- 11 Dec 2026 (day plan of Sparring 11-12, job 3): a quest without progress for a long time, when the player switched
	-- the offer on (off by default; ForeverStuck.lua). A tip: it does not open the window by itself.
	if ns.ForeverStuckTip then
		local okS, st = pcall(ns.ForeverStuckTip)
		if okS and type(st) == "string" then
			out.tips[#out.tips + 1] = st
			item(st, "stuck", true)
			out.actions.stuck = true
		end
	end
	-- 23 Nov 2026: a finished quest and who takes it (QuestieDB, only when the player has it). A tip, not a to-do: it
	-- does not make the window appear by itself.
	if ns.ForeverQuestieTurnInLine then
		local okT, line, count, near = pcall(ns.ForeverQuestieTurnInLine)
		if okT and type(line) == "string" then
			out.tips[#out.tips + 1] = line
			item(line, "turnin", true)
			if near and type(count) == "number" then
				short(ns:LN("FDNS_TURNIN_FMT", count, count))
				out.items[#out.items].near = true
			end
			out.actions.turnin = true
		end
	end
	-- Coming up: trainer spells above your level, up to 3 levels on
	local r3 = ns.ForeverTrainerCompute and ns.ForeverTrainerCompute(level + 3)
	local byLevel, levels = {}, {}
	for _, e in ipairs(r3 and r3.now or {}) do
		if e.l > level then
			if not byLevel[e.l] then
				byLevel[e.l] = {}
				levels[#levels + 1] = e.l
			end
			local nm = SpellName(e.id)
			-- 12 Nov 2026 (Rob via sparring: "Ja, alle drie"): a spell you already know comes as a stronger rank, so say
			-- which one ("Rank 2", the client's own subtext, as the trainer window shows it). A new spell gets no rank.
			if ns.ForeverKnownSpell and e.n and ns.ForeverKnownSpell(e.n) and C_Spell and C_Spell.GetSpellSubtext then
				local okR, rank = pcall(C_Spell.GetSpellSubtext, e.id)
				if okR and type(rank) == "string" and rank ~= "" and not (issecretvalue and issecretvalue(rank)) then
					nm = nm .. " (" .. rank .. ")"
				end
			end
			-- Compare on the plain text (two ids with one name would differ as links); show the first one as a link.
			byLevel[e.l].seen = byLevel[e.l].seen or {}
			if not byLevel[e.l].seen[nm] then
				byLevel[e.l].seen[nm] = true -- two ranks/variants with one name: once is enough
				byLevel[e.l][#byLevel[e.l] + 1] = SpellLink(e.id, nm)
			end
		end
	end
	table.sort(levels)
	for _, l in ipairs(levels) do
		out.soon[#out.soon + 1] = ns:L("FDONOW_SOON_LEVEL_FMT"):format(l, table.concat(byLevel[l], ", "))
	end
	if #out.soon == 0 then
		out.soon[#out.soon + 1] = GREY .. ns:L("FDONOW_SOON_NONE") .. "|r"
	end
	-- With a direction: its next talent spell (only facts the research holds: which spell belongs to which tree).
	local band, tree = nil, nil
	if ns.GetForeverDirection then
		band, tree = ns.GetForeverDirection()
	end
	if band and ns.ForeverDirectionTalents then
		local _, cls = UnitClass("player")
		for _, t in ipairs(ns.ForeverDirectionTalents(cls, band)) do
			-- 14 Dec 2026 (Rob via Sparring 14-12, on "only within 3 levels?": "a:"): the same window as the heading "next 3
			-- levels" and the trainer spells above (level + 3). Before, a Druid of 22 read Primal Bite (40) under that heading.
			-- The list is sorted by level, so the first talent above your level decides: beyond the window = no line.
			if t.level > level + 3 then
				break
			elseif t.level > level then
				-- t.level already counts the Legacy perk Talented when its rank is readable; otherwise say it can be sooner.
				out.soon[#out.soon + 1] = ns:L("FDONOW_TALENT_FMT"):format(tree, SpellLink(t.id, SpellName(t.id)), t.level)
					.. (t.known and "" or ns:L("FDONOW_TALENTED_HINT"))
				break
			end
		end
	end
	return out
end

--- Shown or not, and why (for /mh donow check and Update).
-- 6 Dec 2026 (Samtat on Discord: "When in combat or in dungeons get lvl, i hope, that midnight helper do not make any pop
-- up on screen"; Rob via Sparring: "doe maar A"): a level-up in a fight or an instance does not OPEN this window; it
-- opens once you are out of both (Calm.lua). A window that is already up stays as it is.
local levelHold = false

local function Decision(info)
	if levelHold and not (win and win:IsShown()) and forced == nil then
		return false, "a level-up came in a fight or an instance: it opens once you are out of both (/mh calm)"
	end
	if InCombatLockdown and InCombatLockdown() then
		if not KeepInCombat() then
			return false, "in combat (back after the fight); setting 'keep it up in a fight' is off"
		end
		-- Keep it as it was when the fight began: never pops up in a fight, never closes by itself either.
		if win and win:IsShown() then
			return true, "in combat: stays up (setting 'keep it up in a fight'); [Wear it] is grey until the fight ends"
		end
		return false, "in combat: was not up when the fight began (setting 'keep it up in a fight' keeps it as it was)"
	end
	if forced ~= nil then
		return forced, forced and "shown by /mh donow" or "hidden by /mh donow (this session)"
	end
	-- 6 Dec 2026 (Rob as a ghost: "weghalen totdat ik weer tot leven ben"): nothing here can be done while dead or a
	-- ghost ([Wear it], casting, training). Back on PLAYER_ALIVE / PLAYER_UNGHOST. The "you died" window stays.
	if ns.PlayerDeadOrGhost and ns.PlayerDeadOrGhost() then
		return false, "you are dead or a ghost (back when you live again)"
	end
	local m = Mode()
	if m == "off" then
		return false, "switched off (Settings, or /mh donow auto|always)"
	end
	if m == "always" then
		return true, "mode: always"
	end
	if #info.now > 0 then
		return true, ("mode: only when there is something to do; %d thing(s) to do"):format(#info.now)
	end
	if WEAR_TODO and #(info.wear or {}) > 0 then
		return true, ("mode: only when there is something to do; %d upgrade(s) in your bags"):format(#info.wear)
	end
	return false, "mode: only when there is something to do; nothing to do now"
end

local function Btn(f, x, onClick)
	local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	b:SetSize(90, 20)
	b:SetPoint("BOTTOMLEFT", x, 10)
	b:SetScript("OnClick", onClick)
	b:Hide()
	return b
end

local function SavePos()
	if not (win and ns.db) then
		return
	end
	local p, _, rp, x, y = win:GetPoint()
	ns.db.foreverDoNowPos = { p, rp, x, y, win:GetScale() }
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverDoNow", UIParent, "BackdropTemplate")
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { var = "mh_foreverDoNowMode", offValue = "off",
		quiet = "SET_FOREVER_DONOW_TITLE" }) end -- right-click
	f:SetSize(W, 120)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:SetBackdrop({
		bgFile = "Interface\\Buttons\\WHITE8x8",
		edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
		tile = false, edgeSize = 12,
		insets = { left = 3, right = 3, top = 3, bottom = 3 },
	})
	f:SetBackdropColor(0.04, 0.04, 0.06, 0.85)
	f:SetBackdropBorderColor(0.6, 0.5, 0.2, 0.9)
	local pos = ns.db and ns.db.foreverDoNowPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
		if pos[5] then
			f:SetScale(pos[5])
		end
	else
		f:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -40, -240)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		SavePos()
	end)
	-- Shift+scroll = size (the rule for every MH window).
	f:EnableMouseWheel(true)
	f:SetScript("OnMouseWheel", function(self, delta)
		if not IsShiftKeyDown() then
			return
		end
		local s = math.max(0.6, math.min(2, (self:GetScale() or 1) + (delta > 0 and 0.1 or -0.1)))
		self:SetScale(s)
		SavePos()
	end)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.title:SetPoint("TOPLEFT", 10, -8)
	f.title:SetPoint("RIGHT", f, "RIGHT", -46, 0) -- leave room for the gear and the cross
	f.title:SetJustifyH("LEFT")
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScale(0.8)
	close:SetScript("OnClick", function()
		forced = false
		closedWear = {}
		local okC, info = pcall(Collect)
		for _, l in ipairs(okC and info.wearLinks or {}) do
			closedWear[l] = true
		end
		f:Hide()
		print(PREFIX .. ns:L("FDONOW_CLOSED"))
	end)
	-- 12 Nov 2026 (Rob via sparring: "Tandwieltje (Recommended)"): a small gear next to the cross. A click opens a menu
	-- with the same three modes as the setting (one source: SetMode); the cross keeps hiding until the next login.
	local gear = CreateFrame("Button", nil, f)
	gear:SetSize(14, 14)
	gear:SetPoint("TOPRIGHT", -26, -7)
	gear:SetNormalTexture("Interface\\Buttons\\UI-OptionsButton")
	gear:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
	gear:SetScript("OnEnter", function(self)
		if GameTooltip then
			GameTooltip:SetOwner(self, "ANCHOR_LEFT")
			GameTooltip:SetText(ns:L("SET_FOREVER_DONOW_TITLE"))
			GameTooltip:AddLine(ns:L("FDONOW_GEAR_TIP"), 1, 1, 1, true)
			GameTooltip:Show()
		end
	end)
	gear:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	local menu = CreateFrame("Frame", nil, f, "BackdropTemplate")
	menu:SetPoint("TOPRIGHT", gear, "BOTTOMRIGHT", 4, -2)
	menu:SetFrameStrata("DIALOG")
	menu:SetBackdrop({
		bgFile = "Interface\\Buttons\\WHITE8x8",
		edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
		tile = false, edgeSize = 12,
		insets = { left = 3, right = 3, top = 3, bottom = 3 },
	})
	menu:SetBackdropColor(0.06, 0.06, 0.09, 0.97)
	menu:SetBackdropBorderColor(0.6, 0.5, 0.2, 0.9)
	menu.items = {}
	for i, m in ipairs({ "auto", "always", "off" }) do
		local it = CreateFrame("Button", nil, menu)
		it:SetHeight(18)
		it:SetPoint("TOPLEFT", 6, -6 - (i - 1) * 18)
		it:SetPoint("RIGHT", menu, "RIGHT", -6, 0)
		it.text = it:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		it.text:SetPoint("LEFT", 2, 0)
		it:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
		it.mode = m
		it:SetScript("OnClick", function(self)
			menu:Hide()
			SetMode(self.mode)
			TellSettings("mh_foreverDoNowMode", Mode())
			if self.mode == "off" then
				print(PREFIX .. ns:L("FDONOW_OFF_HOW"))
			else
				print(PREFIX .. ns:L("FDONOW_MODE_CHAT_FMT"):format(ns:L("FDONOW_MODE_" .. self.mode:upper())))
			end
		end)
		menu.items[i] = it
	end
	-- 5 Dec 2026: a fourth line, an on/off switch: keep the window up in a fight (KeepInCombat, Settings has it too).
	do
		local it = CreateFrame("Button", nil, menu)
		it:SetHeight(18)
		it:SetPoint("TOPLEFT", 6, -6 - 3 * 18 - 4)
		it:SetPoint("RIGHT", menu, "RIGHT", -6, 0)
		it.text = it:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		it.text:SetPoint("LEFT", 2, 0)
		it:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
		it.isToggle, it.labelKey = KeepInCombat, "FDONOW_KEEP_COMBAT"
		it:SetScript("OnClick", function()
			menu:Hide()
			local v = not KeepInCombat()
			SetKeepInCombat(v)
			TellSettings("mh_foreverDoNowKeepCombat", v)
			print(PREFIX .. ns:L(v and "FDONOW_KEEP_COMBAT_ON" or "FDONOW_KEEP_COMBAT_OFF"))
		end)
		menu.items[#menu.items + 1] = it
	end
	-- 30 Dec 2026: a fifth line, the short version.
	do
		local it = CreateFrame("Button", nil, menu)
		it:SetHeight(18)
		it:SetPoint("TOPLEFT", 6, -6 - 4 * 18 - 4)
		it:SetPoint("RIGHT", menu, "RIGHT", -6, 0)
		it.text = it:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		it.text:SetPoint("LEFT", 2, 0)
		it:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
		it.isToggle, it.labelKey = ShortOn, "FDONOW_SHORT"
		it:SetScript("OnClick", function()
			menu:Hide()
			local v = not ShortOn()
			SetShort(v)
			TellSettings("mh_foreverDoNowShort", v)
			print(PREFIX .. ns:L(v and "FDONOW_SHORT_ON" or "FDONOW_SHORT_OFF"))
		end)
		menu.items[#menu.items + 1] = it
	end
	menu:Hide()
	gear:SetScript("OnClick", function()
		if menu:IsShown() then
			menu:Hide()
			return
		end
		local wMax = 0
		for _, it in ipairs(menu.items) do
			if it.isToggle then
				it.text:SetText((it.isToggle() and "|cff7fff7f[x]|r " or "[  ] ") .. ns:L(it.labelKey))
			else
				local mark = (Mode() == it.mode) and "|cff7fff7f> |r" or "   "
				it.text:SetText(mark .. ns:L("FDONOW_MODE_" .. it.mode:upper()))
			end
			wMax = math.max(wMax, it.text:GetStringWidth() or 0)
		end
		-- As wide as its longest line (lint [28]'s lesson: no text wider than its box). +4: the gap above the switch.
		menu:SetSize(math.ceil(wMax) + 20, #menu.items * 18 + 12 + 4)
		menu:Show()
	end)
	f.gear, f.menu = gear, menu

	f.body = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.body:SetPoint("TOPLEFT", 10, -26)
	f.body:SetWidth(W - 20)
	f.body:SetJustifyH("LEFT")
	f.body:SetSpacing(2)
	-- Spell names in the body are |Hspell links (SpellLink): hover = the game's own spell tooltip (19 Nov 2026). The body
	-- sits on the window itself, not in a ScrollFrame, so the window's hyperlink events reach it (PlayCardWindow.lua:97).
	-- Shift-click puts the spell in chat, as in the spellbook. Guarded: a client without it simply has no hover.
	if f.SetHyperlinksEnabled then
		f:SetHyperlinksEnabled(true)
		f:SetScript("OnHyperlinkEnter", function(self, link)
			if not (GameTooltip and link) then
				return
			end
			-- 23 Nov 2026: our own [Wear it] / [Not this one] links (ForeverWear.lua).
			if ns.ForeverWearLinkEnter and ns.ForeverWearLinkEnter(self, link) then
				return
			end
			-- 29 Nov 2026: the "[?]" link to What is what (ForeverOverview.lua ns.ForeverWiwLink).
			if ns.ForeverWiwLinkEnter and ns.ForeverWiwLinkEnter(self, link) then
				return
			end
			if tostring(link):find("^mhdonow:") then -- our own button link says what it does; the game does not know it
				GameTooltip:Hide()
				return
			end
			GameTooltip:SetOwner(self, "ANCHOR_CURSOR")
			pcall(GameTooltip.SetHyperlink, GameTooltip, link)
			GameTooltip:Show()
		end)
		f:SetScript("OnHyperlinkLeave", function()
			if GameTooltip then
				GameTooltip:Hide()
			end
		end)
		f:SetScript("OnHyperlinkClick", function(_, link)
			if ns.ForeverWearLinkClick and ns.ForeverWearLinkClick(link) then
				return
			end
			if ns.ForeverWiwLinkClick and ns.ForeverWiwLinkClick(link) then
				return
			end
			if ns.ForeverDoNowLinkClick(link) then
				return
			end
			local id = type(link) == "string" and tonumber(link:match("^spell:(%d+)"))
			if not (id and IsModifiedClick and IsModifiedClick("CHATLINK")) then
				return
			end
			local okL, sl = false, nil
			if C_Spell and C_Spell.GetSpellLink then
				okL, sl = pcall(C_Spell.GetSpellLink, id)
			end
			if okL and type(sl) == "string" and ChatEdit_InsertLink then
				pcall(ChatEdit_InsertLink, sl)
			end
		end)
	end
	f.btnTrainer = Btn(f, 10, function()
		if ns.ForeverTrainerGo then
			ns.ForeverTrainerGo()
		end
	end)
	f.btnRanks = Btn(f, 104, function()
		if ns.ForeverRankFixAll then
			ns.ForeverRankFixAll()
		end
	end)
	f.btnWeapons = Btn(f, 198, function()
		if ns.ShowForeverWeapons then
			ns.ShowForeverWeapons()
		end
	end)
	f.btnProfs = Btn(f, 10, function()
		ACTS.profs.fn()
	end)
	f.btnClassQuest = Btn(f, 10, function()
		if ns.ForeverClassQuestGo then
			ns.ForeverClassQuestGo()
		end
	end)
	f.btnDungeons = Btn(f, 10, function()
		if ns.ShowForeverDungeons then
			ns.ShowForeverDungeons()
		end
	end)
	f.btnTurnIn = Btn(f, 10, function()
		ACTS.turnin.fn()
	end)
	-- 11 Dec 2026: the "stuck on a quest" offer (ForeverStuck.lua; only when the player switched it on).
	f.btnStuck = Btn(f, 10, function()
		ACTS.stuck.fn()
	end)
	f.btnZone = Btn(f, 10, function()
		ACTS.zonetip.fn()
	end)
	-- 31 Dec 2026: the page "Level 60, now what?" (ForeverLevel60.lua).
	f.btnL60 = Btn(f, 10, function()
		ACTS.level60.fn()
	end)
	-- 17 Nov 2026 (product plan step 2): the same list, bigger, with a button per line.
	f.btnOverview = Btn(f, 10, function()
		if ns.ShowForeverOverviewPage then
			ns.ShowForeverOverviewPage("now")
		end
	end)
	-- 24 Nov 2026 (Rob: "kunnen we hier onder ook een knop how to play toevoegen"): this character's play card.
	f.btnPlay = Btn(f, 10, function()
		if ns.ShowPlayCardWindow then
			ns.ShowPlayCardWindow()
		end
	end)
	-- Gone = folded in again the next time. IsShown stays true when only the whole screen is hidden (Alt-Z).
	f:HookScript("OnHide", function(self)
		if not self:IsShown() then
			openAll = false
		end
	end)
	f:Hide()
	-- 17 Nov 2026: style A, like the overview (ForeverStyle.lua S.SkinWindow; Rob: "alle andere vensters ... in
	-- dezelfde stijl").
	if ns.ForeverStyle and ns.ForeverStyle.SkinOnShow then
		ns.ForeverStyle.SkinOnShow(f)
	end
	win = f
	return f
end

-- 24 Nov 2026 (Rob: "in het rijtje van gold aan de linkerzijde het aantal open tas plaatsen"): free bag slots left of
-- your money. Only normal bags count (ForeverWarnings FreeSlots: bag family 0, so no quiver, ammo pouch or soul bag:
-- those hold one kind of thing, and a free arrow slot is no room for loot). Orange from 5 free (or your own bag-warning
-- limit when that is higher), red at 0. Nothing is shown when the bags cannot be read.
local BAG_ICON = "|TInterface\\Buttons\\Button-Backpack-Up:14:14|t "
local BAG_LOW = 5

local function BagText(f)
	if not (f and f.money) then
		return
	end
	if not f.bags then
		f.bags = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		f.bags:SetPoint("RIGHT", f.money, "LEFT", -12, 0)
		f.bags:SetJustifyH("RIGHT")
	end
	local free = ns.ForeverFreeBagSlots and ns.ForeverFreeBagSlots()
	if type(free) ~= "number" then
		f.bags:SetText("")
		return
	end
	local low = math.max(BAG_LOW, (ns.ForeverBagWarnAt and ns.ForeverBagWarnAt()) or 0)
	if f._folded and free > low then
		f.bags:SetText("") -- the short version: only when they are nearly full
		return
	end
	local color = (free == 0 and "|cffff4040") or (free <= low and "|cffff9933") or "|cffffffff"
	f.bags:SetText(BAG_ICON .. color .. ns:L("FDONOW_BAGS_FREE_FMT"):format(free) .. "|r")
end

-- 26 Nov 2026 (Rob: "dat daar standaard altijd komt hoeveel onze gear is. Zodat ik in één ogenblik kan zien of ik wil
-- repairen, ja of nee."): left of the free bag slots, always, your gear's durability: the MOST WORN item (the same
-- number and source as the durability warning, ForeverDurability.lua). Green from 50%, yellow down to the warning's
-- limit (25%), red under it. Mouse: the three most worn items and the nearest vendor who repairs; click = the arrow there.
local DUR_ICON = "|TInterface\\Minimap\\Tracking\\Repair:14:14|t "

local function DurEnter(self)
	if not (GameTooltip and ns.ForeverDurabilityParts) then
		return
	end
	local low, _, list = ns.ForeverDurabilityParts()
	if not low then
		return
	end
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText(ns:L("FDONOW_DUR_TIP_HEAD"), 1, 0.82, 0)
	for _, e in ipairs(list or {}) do
		local ok, link = pcall(GetInventoryItemLink, "player", e.slot)
		GameTooltip:AddDoubleLine((ok and link) or ("slot " .. e.slot), ("%d%%"):format(math.floor(e.pct + 0.5)), 1, 1, 1,
			1, 1, 1)
	end
	local near
	if ns.ForeverRepairNearest then
		local okN, r = pcall(ns.ForeverRepairNearest)
		near = okN and r or nil
	end
	GameTooltip:AddLine(" ")
	if near then
		local dist = near.dist and ((ns.ForeverTrainerDistance and ns.ForeverTrainerDistance(math.floor(near.dist + 0.5)))
			or ("%d yd"):format(math.floor(near.dist + 0.5))) or ""
		GameTooltip:AddLine(ns:L("FBAG_REPAIR_NEAR_FMT"):format(tostring(near.name), tostring(near.zone), dist), 0.6, 0.8, 1, true)
		GameTooltip:AddLine(ns:L("FDONOW_DUR_TIP_CLICK"), 0.5, 1, 0.5, true)
	else
		GameTooltip:AddLine(ns:L("FCITY_REPAIR_NONE"), 0.7, 0.7, 0.7, true)
	end
	GameTooltip:Show()
end

local function DurText(f)
	if not (f and f.bags) then
		return
	end
	if not f.dur then
		f.durBtn = CreateFrame("Button", nil, f)
		f.dur = f.durBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		f.dur:SetPoint("RIGHT", f.bags, "LEFT", -12, 0)
		f.dur:SetJustifyH("RIGHT")
		f.durBtn:SetAllPoints(f.dur)
		f.durBtn:SetScript("OnEnter", DurEnter)
		f.durBtn:SetScript("OnLeave", function()
			if GameTooltip then
				GameTooltip:Hide()
			end
		end)
		f.durBtn:SetScript("OnClick", function()
			if ns.ForeverRepairGoNearest then
				ns.ForeverRepairGoNearest()
			end
		end)
	end
	local low, at = nil, 25
	if ns.ForeverDurabilityParts then
		local ok, l, a = pcall(ns.ForeverDurabilityParts)
		if ok then
			low, at = l, a or 25
		end
	end
	if type(low) ~= "number" or (f._folded and low >= at) then -- the short version: only under the warning's limit
		f.dur:SetText("") -- nothing with durability on (or not readable): no number rather than a wrong one
		f.durBtn:Hide()
		return
	end
	local color = (low < at and "|cffff4040") or (low < 50 and "|cffffd100") or "|cff7fff7f"
	f.dur:SetText(DUR_ICON .. color .. ns:L("FDONOW_DUR_FMT"):format(math.floor(low + 0.5)) .. "|r")
	f.durBtn:Show()
end
ns.ForeverDoNowDurText = DurText -- offline test

-- 6 Dec 2026 (Rob via Sparring 06-12, letterlijk: "Kunnen wij in (doe ik nu in het fancy onderin links naast de gear)
-- een envelopje krijgen? En als ik die aanklik, de link naar de dichtstbijzijnde brievenbus"): left of the durability,
-- an envelope while mail waits (ns.ForeverMailWaiting, ForeverVendors.lua). Mouse: the nearest mailbox; click = the arrow
-- there. Not in combat, not dead or a ghost, not in an instance (no mailbox there anyway).
local MAIL_ICON = "|TInterface\\Minimap\\Tracking\\Mailbox:16:16|t"

local function MailEnter(self)
	if not GameTooltip then
		return
	end
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText(ns:L("FMAIL_TIP_HEAD"), 1, 0.82, 0)
	local near
	if ns.ForeverMailNearest then
		local okN, r = pcall(ns.ForeverMailNearest)
		near = okN and r or nil
	end
	if near then
		local dist = near.dist and ((ns.ForeverTrainerDistance and ns.ForeverTrainerDistance(math.floor(near.dist + 0.5)))
			or ("%d yd"):format(math.floor(near.dist + 0.5))) or ""
		GameTooltip:AddLine(ns:L("FMAIL_NEAR_FMT"):format(tostring(near.zone or near.name), dist), 0.6, 0.8, 1, true)
		GameTooltip:AddLine(ns:L("FMAIL_CLICK"), 0.5, 1, 0.5, true)
	else
		GameTooltip:AddLine(ns:L("FMAIL_NONE"), 0.7, 0.7, 0.7, true)
	end
	GameTooltip:Show()
end

local function MailText(f)
	if not (f and f.bags) then
		return
	end
	if not f.mailBtn then
		f.mailBtn = CreateFrame("Button", nil, f)
		f.mail = f.mailBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		f.mailBtn:SetScript("OnEnter", MailEnter)
		f.mailBtn:SetScript("OnLeave", function()
			if GameTooltip then
				GameTooltip:Hide()
			end
		end)
		f.mailBtn:SetScript("OnClick", function()
			if ns.ForeverMailGoNearest then
				ns.ForeverMailGoNearest()
			end
		end)
	end
	local has = ns.ForeverMailWaiting and ns.ForeverMailWaiting()
	local inInst = IsInInstance and select(1, IsInInstance())
	if not has or (InCombatLockdown and InCombatLockdown()) or (ns.PlayerDeadOrGhost and ns.PlayerDeadOrGhost())
		or inInst then
		f.mail:SetText("")
		f.mailBtn:Hide()
		return
	end
	f.mail:ClearAllPoints()
	local anchor = (f.durBtn and f.durBtn:IsShown()) and f.dur or f.bags
	f.mail:SetPoint("RIGHT", anchor, "LEFT", -12, 0)
	f.mail:SetText(MAIL_ICON) -- just the envelope (Rob: "een envelopje"); the row is full (W 300)
	f.mailBtn:ClearAllPoints()
	f.mailBtn:SetAllPoints(f.mail)
	f.mailBtn:Show()
end

--- /mh mail test|stop: redraw the envelope now (ForeverVendors.lua).
function ns.ForeverDoNowRefresh()
	if win then
		MailText(win)
	end
end

-- 1 Dec 2026 (Rob via Sparring 01-12: Soul Shards, arrows or bullets "of eigenlijk voor alle soorten classes die iets
-- belangrijks hebben" at the bottom, by gear, bag slots and money; "En ja op je vraag over die region-regel onderin"):
-- one line above the money row, right-aligned, only what this character uses (ns.ForeverClassSupplies). Icon + count;
-- red = none, orange = under 5 (Hunter ammo: under one stack, since 1 Dec late; Warrior/Rogue: under 20). Mouse: name and count each, and how to get more; click = the
-- nearest seller in Find (the first red/orange one that has a seller). Own line: on the money row it does not fit (W 300).
local SUP_COLOR = { red = "|cffff4040", low = "|cffff9933", ok = "|cffffffff" }

-- 1 Dec 2026 (controleronde Shaman A T2 + B T1; Sparring for Rob: "optie a"): the click only goes to sellers of a row
-- that is red or orange AND has a shop. Before, a red Fish Oil (no seller) next to an ok Ankh sent you to Ankh sellers.
local function SupClickKey(list)
	for _, e in ipairs(list or {}) do
		if e.key and e.state ~= "ok" then
			return e.key
		end
	end
	return nil
end

local function SupEnter(self)
	local list = self._list
	if not (GameTooltip and list and #list > 0) then
		return
	end
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText(ns:L("FDONOW_SUP_TIP_HEAD"), 1, 0.82, 0)
	for _, e in ipairs(list) do
		local c = (e.state == "red" and { 1, 0.25, 0.25 }) or (e.state == "low" and { 1, 0.6, 0.2 }) or { 1, 1, 1 }
		GameTooltip:AddDoubleLine(tostring(e.name), tostring(e.have), 1, 1, 1, c[1], c[2], c[3])
		if e.kind == "shard" then
			GameTooltip:AddLine(ns:L("FDONOW_SUP_SHARD_HINT"), 0.7, 0.7, 0.7, true)
		elseif e.hint and e.state ~= "ok" then
			GameTooltip:AddLine(ns:L(e.hint), 0.7, 0.7, 0.7, true)
		elseif e.kind == "ammo" and e.state ~= "ok" and not e.puller then
			GameTooltip:AddLine(ns:L("FDONOW_SUP_AMMO_LOW"), 0.7, 0.7, 0.7, true)
		end
	end
	if SupClickKey(list) then
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine(ns:L("FDONOW_SUP_TIP_CLICK"), 0.5, 1, 0.5, true)
	end
	GameTooltip:Show()
end

--- Fills the supplies line; returns true when it shows something (Render then makes room for it).
local function SupText(f)
	if not f then
		return false
	end
	if not f.sup then
		f.supBtn = CreateFrame("Button", nil, f)
		f.sup = f.supBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		f.sup:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -10, 8 + 16)
		f.sup:SetJustifyH("RIGHT")
		f.supBtn:SetAllPoints(f.sup)
		f.supBtn:SetScript("OnEnter", SupEnter)
		f.supBtn:SetScript("OnLeave", function()
			if GameTooltip then
				GameTooltip:Hide()
			end
		end)
		f.supBtn:SetScript("OnClick", function(self)
			local key = SupClickKey(self._list)
			if key and ns.ShowForeverFind then
				ns.ShowForeverFind("shop", key)
			end
		end)
	end
	local list = {}
	if ns.ForeverClassSupplies then
		local ok, l = pcall(ns.ForeverClassSupplies)
		list = ok and type(l) == "table" and l or {}
	end
	if f._folded then -- the short version: only what is (nearly) out
		local few = {}
		for _, x in ipairs(list) do
			if x.state ~= "ok" then
				few[#few + 1] = x
			end
		end
		list = few
	end
	f.supBtn._list = list
	if #list == 0 then
		f.sup:SetText("")
		f.supBtn:Hide()
		return false
	end
	local parts = {}
	for _, e in ipairs(list) do
		parts[#parts + 1] = ("|T%s:14:14|t %s%d|r"):format(tostring(ItemIcon(e.item)), SUP_COLOR[e.state] or "", e.have)
	end
	f.sup:SetText(table.concat(parts, "   "))
	f.supBtn:Show()
	return true
end
ns.ForeverDoNowSupText = SupText -- offline test

-- 29 Nov 2026 (Rob via Sparring: "ik wil alles :)"): the kind of a line → its What is what topic; such a line gets a small
-- "[?]" link at the end (hover = one sentence, click = What is what on that topic). Only kinds whose topic matches the
-- line's subject; the rest stays as it was.
local WIW_FOR_KIND = { weapons = "WEAPONSKILL", stats = "STATS", comp = "COMP", dualspec = "DUALSPEC", legacy = "LEGACY",
	camp = "CAMP", tool = "TOOLS", ranks = "RANKS", classquest = "CQ" }

--- Your money at the bottom right, with the bags, the durability and the envelope left of it.
local function MoneyRow(f)
	if not f.money then
		f.money = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		f.money:SetPoint("BOTTOMRIGHT", -10, 8)
		f.money:SetJustifyH("RIGHT")
	end
	f.money:SetText(Money(GetMoney and GetMoney() or 0))
	BagText(f)
	DurText(f)
	MailText(f)
end

local MONEY_H = 16
local lastInfo
local Render

--- Text in the theme's font at `size` (the short version's letters are bigger than the 10 of the full window).
local function BigText(parent, size)
	if ns.ForeverStyle and ns.ForeverStyle.Text then
		local fs = ns.ForeverStyle.Text(parent, "text", size)
		fs._mhSkinned = true -- it has the theme's font already
		return fs
	end
	local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	fs:SetJustifyH("LEFT")
	return fs
end

--- A line you can click. It must not get in the way of the window: dragging and the right-click menu still work on it.
local function LineButton(f)
	local b = CreateFrame("Button", nil, f)
	b:SetWidth(W - 16)
	b:RegisterForClicks("LeftButtonUp")
	b:RegisterForDrag("LeftButton")
	b:SetScript("OnDragStart", function()
		f:StartMoving()
	end)
	b:SetScript("OnDragStop", function()
		f:StopMovingOrSizing()
		SavePos()
	end)
	b:SetScript("OnMouseUp", function(_, button)
		if button == "RightButton" and ns.OpenSwitchOffMenu and f._mhSwitchOff then
			ns.OpenSwitchOffMenu(f, f._mhSwitchOff)
		end
	end)
	b.hl = b:CreateTexture(nil, "HIGHLIGHT")
	b.hl:SetAllPoints()
	b.hl:SetColorTexture(1, 0.82, 0, 0.12)
	return b
end

local function RowEnter(self)
	local it = self.it
	if not (GameTooltip and it) then
		return
	end
	GameTooltip:SetOwner(self, "ANCHOR_LEFT")
	if it.lines then -- 1 Jan 2027: a class quest as separate lines (ns.ForeverCQTipLines), not one white block
		for i, l in ipairs(it.lines) do
			if i == 1 then
				GameTooltip:SetText(l[1], l[2], l[3], l[4], 1, true)
			else
				GameTooltip:AddLine(l[1], l[2], l[3], l[4], true)
			end
		end
	else
		GameTooltip:SetText(tostring(it.text), 1, 1, 1, 1, true)
	end
	if it.sub then
		GameTooltip:AddLine(it.sub, 0.6, 0.6, 0.6, true)
	end
	local fn, label = ns.ForeverDoNowAct(it.kind, it.key)
	if fn and label then
		GameTooltip:AddLine(ns:L("FDNS_CLICK_FMT"):format(ns:L(label)), 0.5, 1, 0.5, true)
	end
	GameTooltip:Show()
end

local function RowLeave(self)
	if GameTooltip and (not GameTooltip.IsOwned or GameTooltip:IsOwned(self)) then
		GameTooltip:Hide()
	end
end

--- Only when the button went down on the line it goes up on: the list can change in between, and then the click was meant
--- for another line.
local function RowClick(row)
	local it = row.it
	if not it or row._down ~= it.text then
		return
	end
	local fn = ns.ForeverDoNowAct(it.kind, it.key)
	if fn then
		RowLeave(row)
		fn()
	end
end

local ROW_W, ROW_TEXT_X, ROW_GO_MAX = W - 16, 28, 100

--- 2 Jan 2027: the button you see on a line, with the words of its action (before, only the glow under the mouse told).
--- Short words: right of the sentence. Long ones (most translations of "Take me to my trainer"): under it. Sets the height.
local function RowLayout(b)
	local it = b.it
	local fn, label = ns.ForeverDoNowAct(it.kind, it.key)
	local has = fn ~= nil and label ~= nil
	local goW, under = 0, false
	if has then
		b.go:SetText(ns:L(label))
		local fs = b.go:GetFontString()
		goW = math.min(ROW_W - ROW_TEXT_X, math.max(44, math.ceil((fs and fs:GetStringWidth()) or 70) + 16))
		under = goW > ROW_GO_MAX
	end
	b.go:SetShown(has)
	b.text:SetWidth(ROW_W - ROW_TEXT_X - 2 - ((has and not under) and (goW + 6) or 0))
	local textH = math.ceil(b.text:GetStringHeight())
	b:SetHeight(under and (math.max(20, textH) + 6 + 22) or math.max(24, textH + 6))
	local up = under and 11 or 0 -- half of what the button takes under the sentence
	b.icon:ClearAllPoints()
	b.icon:SetPoint("LEFT", 2, up)
	b.text:ClearAllPoints()
	b.text:SetPoint("LEFT", ROW_TEXT_X, up)
	if has then
		b.go:SetWidth(goW)
		b.go:ClearAllPoints()
		if under then
			b.go:SetPoint("BOTTOMLEFT", ROW_TEXT_X, 2)
		else
			b.go:SetPoint("RIGHT", -2, 0)
		end
	end
	b.hl:SetAlpha(has and 1 or 0) -- only what you can click lights up
end

local function Row(f, i)
	f.rows = f.rows or {}
	local b = f.rows[i]
	if b then
		return b
	end
	b = LineButton(f)
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetSize(20, 20)
	b.text = BigText(b, 14)
	if b.text.SetMaxLines then
		b.text:SetMaxLines(2)
	end
	b:SetScript("OnEnter", RowEnter)
	b:SetScript("OnLeave", RowLeave)
	b:SetScript("OnMouseDown", function(self)
		self._down = self.it and self.it.text
	end)
	b:SetScript("OnClick", RowClick)
	-- The button does what the line does, and shows the line's tooltip.
	b.go = Btn(b, 0, function()
		RowClick(b)
	end)
	b.go:SetScript("OnMouseDown", function()
		b._down = b.it and b.it.text
	end)
	b.go:SetScript("OnEnter", function()
		RowEnter(b)
	end)
	b.go:SetScript("OnLeave", function()
		RowLeave(b)
	end)
	f.rows[i] = b
	-- Made while the window is up: the window's look comes on the next showing, and this button is there now.
	if f:IsShown() and ns.ForeverStyle and ns.ForeverStyle.SkinWindow then
		ns.ForeverStyle.SkinWindow(f, f.title)
	end
	return b
end

--- "+ N more" / "Show less", `y` under the top of the window. Returns its height.
local function MoreRow(f, y, text)
	if not f.more then
		f.more = LineButton(f)
		f.more:SetHeight(20)
		f.more.text = BigText(f.more, 13)
		f.more.text:SetPoint("LEFT", 4, 0)
		f.more:SetScript("OnClick", function()
			openAll = f._folded == true
			if lastInfo then
				Render(lastInfo)
			end
		end)
	end
	f.more:ClearAllPoints()
	f.more:SetPoint("TOPLEFT", 8, -y)
	f.more.text:SetText(GOLD .. text .. "|r")
	f.more:Show()
	return 20
end

local function HideShortParts(f)
	for _, b in ipairs(f.rows or {}) do
		RowLeave(b)
		b.it = nil
		b:Hide()
	end
	if f.big then
		f.big:Hide()
	end
	if f.more then
		f.more:Hide()
	end
end

--- The short version, folded in.
local function RenderShort(f, info)
	f.body:SetText("")
	for _, b in ipairs({ f.btnTrainer, f.btnRanks, f.btnWeapons, f.btnProfs, f.btnClassQuest, f.btnDungeons, f.btnTurnIn,
		f.btnStuck, f.btnZone, f.btnOverview, f.btnPlay }) do
		b:Hide()
	end
	local top, rest = ShortPick(info)
	local wear = info.wear or {}
	local y = 28
	-- The upgrades keep their own line with [Wear it] and [Not this one]; the window's own link handlers answer it.
	if not f.big then
		f.big = BigText(f, 13)
		f.big:SetPoint("TOPLEFT", 10, -y)
		f.big:SetWidth(W - 20)
		f.big:SetSpacing(3)
	end
	local lines = {}
	for _, s in ipairs(wear) do
		lines[#lines + 1] = s
	end
	if #lines == 0 and #top == 0 then
		lines[1] = GOOD .. ns.ForeverDoNowHead(info) .. "|r"
	end
	f.big:SetText(table.concat(lines, "\n"))
	f.big:SetShown(#lines > 0)
	if #lines > 0 then
		y = y + math.ceil(f.big:GetStringHeight()) + 6
	end
	for i, it in ipairs(top) do
		local b = Row(f, i)
		local same = b.it and b.it.text == it.text
		b.it = it
		b.icon:SetTexture(it.icon or KIND_ICON[it.kind] or (it.spells and SpellTex(it.spells[1])) or SHORT_ICON[it.kind]
			or "Interface\\Icons\\INV_Misc_Gear_01")
		b.text:SetText(it.short or it.text)
		RowLayout(b)
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", 8, -y)
		b:Show()
		y = y + b:GetHeight() + 1
		if not same and GameTooltip and GameTooltip.IsOwned and GameTooltip:IsOwned(b) then
			RowEnter(b) -- another line under the mouse: its own sentence
		end
	end
	for i = #top + 1, #(f.rows or {}) do
		RowLeave(f.rows[i])
		f.rows[i].it = nil
		f.rows[i]:Hide()
	end
	y = y + MoreRow(f, y + 2, rest > 0 and ns:L("FDNS_MORE_FMT"):format(rest) or ns:L("FDNS_ALL")) + 2
	local supH = SupText(f) and 16 or 0
	f._supShown = supH > 0
	MoneyRow(f)
	f:SetHeight(y + 10 + MONEY_H + supH)
end

function Render(info)
	local f = Build()
	lastInfo = info
	f.title:SetText(ns:L("FDONOW_TITLE"))
	f._folded = ShortOn() and not openAll
	if f._folded then
		RenderShort(f, info)
		return
	end
	HideShortParts(f)
	-- line text → " [?]" for the lines whose kind has a topic (the window's own lists hold the same strings as items)
	local wiw, ico = {}, {}
	for _, it in ipairs(info.items or {}) do
		if type(it.text) == "string" and KIND_ICON[it.kind] then
			ico[it.text] = ns.ForeverDoNowIcon(it.kind)
		end
	end
	if ns.ForeverWiwLink then
		for _, it in ipairs(info.items or {}) do
			local id = it.wiw or WIW_FOR_KIND[it.kind]
			local link = id and ns.ForeverWiwLink(id)
			if link and type(it.text) == "string" then
				wiw[it.text] = " " .. link
			end
		end
	end
	local act = {}
	for _, it in ipairs(info.items or {}) do
		if type(it.text) == "string" then
			act[it.text] = ns.ForeverDoNowLink(it, info.actions)
		end
	end
	local function Q(s)
		return (ico[s] or "") .. s .. (wiw[s] or "") .. (act[s] or "")
	end
	local lines = {}
	local wear = info.wear or {}
	if #info.now > 0 or #wear > 0 then
		-- 22 Nov 2026 (Rob: "talent b"): the talent line first, gold with a star and an empty line under it. No glow.
		if info.talent then
			lines[1] = STAR .. " " .. Golden(info.talent)
			if #info.now > 1 or #(info.tips or {}) > 0 or #wear > 0 then -- else the empty line above "Coming up" does it
				lines[2] = " "
			end
		end
		-- 23 Nov 2026 (Rob: "opvallen"): the upgrades right under the talent line, above everything else.
		for _, s in ipairs(wear) do
			lines[#lines + 1] = s
		end
		if #wear > 0 and #info.now > (info.talent and 1 or 0) then
			lines[#lines + 1] = " "
		end
		-- No "Do this now" heading under the "Do this now" title (Rob via sparring: "Ja, alle drie").
		for _, s in ipairs(info.now) do
			if s ~= info.talent then
				lines[#lines + 1] = "- " .. Q(s)
				-- 12 Dec 2026: a small grey line under a to-do (the weapon skills you may skip).
				if info.nowSub and info.nowSub[s] then
					lines[#lines + 1] = "   |cff999999" .. info.nowSub[s] .. "|r"
				end
			end
		end
	else
		lines[#lines + 1] = GOOD .. ns.ForeverDoNowHead(info) .. "|r"
	end
	for _, s in ipairs(info.tips or {}) do
		lines[#lines + 1] = "- " .. Q(s)
	end
	lines[#lines + 1] = " "
	lines[#lines + 1] = HEAD .. ns:L("FDONOW_HEAD_SOON") .. "|r"
	for _, s in ipairs(info.soon) do
		lines[#lines + 1] = "- " .. s
	end
	f.body:SetText(table.concat(lines, "\n"))
	f.btnTrainer:SetText(ns:L("HOME_FOREVER_BTN_GO"))
	f.btnRanks:SetText(ns:L("FRANK_HOME_BTN"))
	f.btnWeapons:SetText(ns:L("FWEAP_TITLE"))
	f.btnProfs:SetText(ns:L("FPROF_TITLE"))
	f.btnDungeons:SetText(ns:L("FDUNG_BTN"))
	f.btnClassQuest:SetText(ns:L("FCQ_BTN"))
	f.btnTurnIn:SetText(ns:L("FQDB_BTN_TURNIN"))
	f.btnZone:SetText(ns:L("FZONE_BTN"))
	f.btnL60:SetText(ns:L("FL60_BTN"))
	f.btnStuck:SetText(ns:L("FSTUCK_BTN"))
	f.btnOverview:SetText(ns:L("FDONOW_OPEN_OVERVIEW"))
	f.btnPlay:SetText(ns:L("FOV_TAB_PLAY"))
	-- Buttons only for what is on the list; they close up from the left. Each as wide as its own text (Rob's 21.png,
	-- 12 Nov 2026: "Weapon trainers" stuck out of a fixed 90 px button), and a new row when the next one does not fit.
	local shown = {}
	for _, pair in ipairs({ { f.btnL60, info.actions.level60 }, { f.btnClassQuest, info.actions.classquest },
		{ f.btnTrainer, info.actions.trainer }, { f.btnRanks, info.actions.ranks },
		{ f.btnWeapons, info.actions.weapons }, { f.btnProfs, info.actions.profs },
		{ f.btnDungeons, info.actions.dungeons }, { f.btnTurnIn, info.actions.turnin }, { f.btnZone, info.actions.zonetip },
		{ f.btnStuck, info.actions.stuck }, { f.btnOverview, ns.ShowForeverOverviewPage ~= nil }, { f.btnPlay, ns.ShowPlayCardWindow ~= nil } }) do
		local b, on = pair[1], pair[2]
		if on then
			local fs = b:GetFontString()
			b:SetWidth(math.min(W - 20, math.max(80, math.ceil(((fs and fs:GetStringWidth()) or 70) + 24))))
			shown[#shown + 1] = b
		else
			b:Hide()
		end
	end
	local rows, x = {}, 10
	for _, b in ipairs(shown) do
		if #rows == 0 or x + b:GetWidth() > W - 10 then
			rows[#rows + 1] = {}
			x = 10
		end
		local r = rows[#rows]
		r[#r + 1] = { b = b, x = x }
		x = x + b:GetWidth() + 4
	end
	-- 19 Nov 2026 (Rob: "dat ik in dat overzichtje rechts onderin mijn goudvoorraadje krijg ... ik doe nu heel vaak mijn
	-- tas open om te kijken hoeveel geld ik heb"): your money on its own line at the bottom right (gold, silver and copper
	-- with coins, ForeverStyle.Money); the buttons sit above it. Refreshed on PLAYER_MONEY (moneyEv below).
	local supH = SupText(f) and 16 or 0 -- 1 Dec 2026: the supplies line sits between the buttons and the money
	f._supShown = supH > 0
	for i, r in ipairs(rows) do
		local y = 10 + MONEY_H + supH + (#rows - i) * 24
		for _, e in ipairs(r) do
			e.b:ClearAllPoints()
			e.b:SetPoint("BOTTOMLEFT", e.x, y)
			e.b:Show()
		end
	end
	MoneyRow(f)
	local btnH = (#rows > 0) and (#rows * 24 + 6) or 0
	-- The short version, opened: the same window with the way back between the text and the buttons.
	local lessH = ShortOn() and (MoreRow(f, 26 + f.body:GetStringHeight() + 6, ns:L("FDNS_LESS")) + 6) or 0
	f:SetHeight(26 + f.body:GetStringHeight() + 12 + lessH + btnH + MONEY_H + supH)
end

-- Your money in the corner follows every change (looting, buying, the trainer), without refilling the whole list.
local moneyEv = CreateFrame("Frame")
moneyEv:RegisterEvent("PLAYER_MONEY")
moneyEv:RegisterEvent("BAG_UPDATE_DELAYED")
pcall(moneyEv.RegisterEvent, moneyEv, "UPDATE_INVENTORY_DURABILITY")
-- 6 Dec 2026: the envelope comes with new mail and goes once you have read it.
for _, e in ipairs({ "UPDATE_PENDING_MAIL", "MAIL_INBOX_UPDATE", "MAIL_CLOSED", "PLAYER_REGEN_ENABLED",
	"PLAYER_REGEN_DISABLED", "ZONE_CHANGED_NEW_AREA" }) do
	pcall(moneyEv.RegisterEvent, moneyEv, e)
end
moneyEv:SetScript("OnEvent", function(_, event)
	if event == "UPDATE_PENDING_MAIL" or event == "MAIL_INBOX_UPDATE" or event == "MAIL_CLOSED"
		or event == "PLAYER_REGEN_ENABLED" or event == "PLAYER_REGEN_DISABLED" or event == "ZONE_CHANGED_NEW_AREA" then
		if win then
			DurText(win)
			MailText(win) -- after DurText: the envelope sits left of the durability when that shows
		end
		return
	end
	if event == "UPDATE_INVENTORY_DURABILITY" then
		if win then
			DurText(win)
			MailText(win)
		end
	elseif event == "BAG_UPDATE_DELAYED" then
		if win then
			BagText(win)
			DurText(win)
			MailText(win)
			-- The supplies line: only the numbers here; when it appears or goes, the window needs a new height.
			if SupText(win) ~= (win._supShown == true) and ns.ForeverDoNowUpdate then
				pcall(ns.ForeverDoNowUpdate)
			end
		end
	elseif win and win.money then
		win.money:SetText(Money(GetMoney and GetMoney() or 0))
	end
end)

local lastWhy = "not checked yet"

local function Update()
	local okC, info = pcall(Collect)
	if not okC then
		lastWhy = "error while collecting: " .. tostring(info)
		if win then
			win:Hide()
		end
		return
	end
	-- 12 Dec 2026: the overview's Now page shows the same lines; it only refilled when opened or clicked, so a swapped bag,
	-- a worn upgrade or a learned weapon skill stayed on it. Now every update here tells it (it redraws only on a change).
	if ns.ForeverOverviewNowChanged then
		pcall(ns.ForeverOverviewNowChanged, ns.ForeverDoNowSig(info))
	end
	-- 23 Dec 2026: the same list on Twinmap's second screen, when the player has that addon (ForeverTwinmap.lua).
	if ns.ForeverTwinmapDoNow then
		pcall(ns.ForeverTwinmapDoNow, info)
	end
	-- A new upgrade after you closed the window: it may open again (WEAR_TODO, see closedWear at the top).
	if WEAR_TODO and forced == false and closedWear then
		for _, l in ipairs(info.wearLinks or {}) do
			if not closedWear[l] then
				forced, closedWear = nil, nil
				break
			end
		end
	end
	local show, why = Decision(info)
	lastWhy = why
	if show then
		local was = win and win:IsShown()
		Render(info)
		win:Show()
		-- The theme's font may only be ready a moment after the first showing (ForeverStyle RefreshFonts): measure again.
		if not was and ShortOn() then
			C_Timer.After(0.3, function()
				if win:IsShown() and lastInfo then
					Render(lastInfo)
				end
			end)
		end
	elseif win then
		win:Hide()
	end
end
ns.ForeverDoNowUpdate = Update

function ns.ForeverDoNowSlash(arg)
	arg = (arg or ""):lower()
	if arg == "auto" or arg == "always" or arg == "off" then
		SetMode(arg)
		TellSettings("mh_foreverDoNowMode", Mode())
		print(PREFIX .. ns:L("FDONOW_MODE_CHAT_FMT"):format(ns:L("FDONOW_MODE_" .. arg:upper())))
	elseif arg == "combat on" or arg == "combat off" then
		local v = (arg == "combat on")
		SetKeepInCombat(v)
		TellSettings("mh_foreverDoNowKeepCombat", v)
		print(PREFIX .. ns:L(v and "FDONOW_KEEP_COMBAT_ON" or "FDONOW_KEEP_COMBAT_OFF"))
	elseif arg == "short on" or arg == "short off" then
		local v = (arg == "short on")
		SetShort(v)
		TellSettings("mh_foreverDoNowShort", v)
		print(PREFIX .. ns:L(v and "FDONOW_SHORT_ON" or "FDONOW_SHORT_OFF"))
	elseif arg == "check" or arg == "why" then
		local ok, info = pcall(Collect)
		if not ok then
			print(PREFIX .. "do this now: error - " .. tostring(info))
			return
		end
		local show, why = Decision(info)
		print(PREFIX .. ("do this now: mode %s; %s - %s"):format(Mode(), show and "shown" or "not shown", why))
		print(("  to do now: %d; coming up: %d line(s); last update: %s"):format(#info.now, #info.soon, lastWhy))
		local head, left = ns.ForeverDoNowHead(info)
		print(("  heading when there is no to-do: %s (%d tip(s) left, best stats not counted)"):format(head, left))
		print("  text in an info bar: " .. tostring(ns.ForeverBrokerTextWhy and ns.ForeverBrokerTextWhy() or "not loaded"))
		print("  Now page (overview): " .. tostring(ns.ForeverOverviewNowWhy and ns.ForeverOverviewNowWhy() or "not loaded"))
		print(("  keep it up in a fight: %s (in combat now: %s; [Wear it] is grey in a fight)"):format(
			KeepInCombat() and "on" or "off", tostring(InCombatLockdown and InCombatLockdown() or false)))
		-- 30 Dec 2026: the short version, and why these three.
		print(("  short version: %s%s"):format(ShortOn() and "on" or "off (gear on the window, or /mh donow short on)",
			ShortOn() and (openAll and ", opened now" or ", folded in") or ""))
		local top, rest, all, todo = ShortPick(info)
		local function button(it)
			local fn, label = ns.ForeverDoNowAct(it.kind, it.key)
			return fn and label and (" -- button [" .. ns:L(label) .. "]") or " -- no button (this line has no action)"
		end
		for i, x in ipairs(all) do
			print(("    %d. [order %d, %s] %s%s%s"):format(i, x.p, tostring(x.it.kind), tostring(x.it.short or x.it.text),
				i > todo and " -- behind '+ N more'" or "", button(x.it)))
		end
		for _, it in ipairs(info.items) do
			if ns.ForeverDoNowLink(it, info.actions) then
				print(("    long version, button behind the line (none at the bottom): [%s]%s"):format(it.kind, button(it)))
			end
		end
		local turn = "no finished quest with a known place (/mh questiedb why)"
		for _, it in ipairs(info.items) do
			if it.kind == "turnin" then
				turn = not it.near and "not a line here: the nearest place is on another map"
					or (#top > todo and "shown: " .. it.short or "no free place, behind '+ N more'")
			end
		end
		print("    quests to turn in: " .. turn)
		if ns.ForeverCQAllOffLine then
			print("    " .. ns.ForeverCQAllOffLine())
		end
		if info.parkedMount == "all" then
			print("    your class mount's line is away: you switched all class quests off (overview, Class quests)")
		elseif info.parkedMount then
			print("    your class mount's line is away: you put that quest away with Not now (overview, Class quests, Put back)")
		end
		print(("    '+ N more' says %d: %d to-do(s) and %d tip(s); %d upgrade(s) have their own line"):format(rest,
			#all - todo, #info.tips - (#top - todo), #(info.wear or {})))
		-- Legacy perk Talented (17 Nov 2026): what MH read, so a wrong talent level can be traced (silence rule).
		if ns.ForeverTalentedRank then
			local r, how = ns.ForeverTalentedRank()
			print(("  Legacy perk Talented: rank %s (%s); talent levels are %s"):format(tostring(r), tostring(how),
				r and ("moved " .. r .. " level(s) sooner") or "the plain ones, with the hint 'sooner with Talented'"))
		end
		for _, s in ipairs(info.now) do
			print("  - " .. s)
		end
		-- Best stats (16 Nov 2026): role, where it came from, and the order used by this line, the tooltip and the hint.
		local token = select(2, UnitClass("player"))
		if ns.ForeverStatDef then
			local def, role, src = ns.ForeverStatDef(token)
			local tree
			if ns.GetForeverDirection then
				local _, t = ns.GetForeverDirection()
				tree = t
			end
			print(("  stats: class %s, role %s, from %s%s; order %s%s"):format(tostring(token), tostring(role), tostring(src),
				tree and (" (" .. tostring(tree) .. ")") or "", def and def.main and table.concat(def.main, " > ") or "none",
				def and def.equal and " (counted the same)" or ""))
			-- 12 Dec 2026 (Shaman releasepoort A2 T3): the `later` switch and why (silence rule).
			if def and def.later and ns.ForeverLaterKnown then
				local known, how = ns.ForeverLaterKnown(def.later)
				print(("  later: %s -> %s; %s"):format(tostring(def.later.talent),
					table.concat(def.later.main or {}, " > "), known and ("ON, " .. how) or ("off, " .. how)))
			end
			local tank = ns.ForeverTankStatDef and ns.ForeverTankStatDef(token)
			print("  tank line: " .. (tank and table.concat(tank.main, " > ") or "none (this class cannot tank)"))
		end
		-- 21 Nov 2026: the two spells the Wolfsbane and Dual Spec lines look at.
		local function knows(id)
			local parts = {}
			for _, p in ipairs({ { "SpellBook", C_SpellBook and C_SpellBook.IsSpellKnown }, { "IsPlayerSpell", IsPlayerSpell },
				{ "IsSpellKnown", IsSpellKnown } }) do
				parts[#parts + 1] = p[1] .. "=" .. (p[2] and tostring(select(2, pcall(p[2], id))) or "none")
			end
			return table.concat(parts, " ")
		end
		print(("  Two-Handed Swords (202) known: %s · Dual Spec switch (63644) known: %s"):format(knows(202), knows(63644)))
		-- New spell on no bar (16 Nov 2026): the decision and why.
		local noBar = NoBarSpells()
		print(("  new spells on no bar: %s; key block placed: %s (then MH stays silent: the block asks itself)"):format(
			#noBar > 0 and table.concat(noBar, ", ") or "none", tostring(KeyBlockOn())))
	else
		forced = not (win and win:IsShown())
		Update()
	end
end

-- Events: anything that can change a line. Throttled to one update per half second.
local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "PLAYER_LEVEL_UP", "SPELLS_CHANGED", "PLAYER_REGEN_ENABLED",
	"PLAYER_REGEN_DISABLED", "BAG_UPDATE_DELAYED", "ACTIONBAR_SLOT_CHANGED", "SKILL_LINES_CHANGED", "PLAYER_MONEY",
	"UNIT_PET", "UPDATE_BINDINGS", "QUEST_LOG_UPDATE", -- QUEST_LOG_UPDATE: class-quest steps (16 Nov 2026; exists in Forever, snapshot)
	"ZONE_CHANGED_NEW_AREA", -- 30 Dec 2026: the turn-in line depends on the map you are on
	"PLAYER_DEAD", "PLAYER_ALIVE", "PLAYER_UNGHOST" }) do -- 6 Dec 2026: away while dead or a ghost, back when alive
	pcall(ev.RegisterEvent, ev, e)
end
-- 12 Dec 2026: a bag put on or swapped, gear put on, a spell learned. pcall: not every client has every event (a missing
-- one is skipped; BAG_UPDATE_DELAYED above still comes after a bag swap).
for _, e in ipairs({ "PLAYERBAGS_CHANGED", "BAG_CONTAINER_UPDATE", "PLAYER_EQUIPMENT_CHANGED", "LEARNED_SPELL_IN_TAB" }) do
	pcall(ev.RegisterEvent, ev, e)
end
pcall(ev.RegisterUnitEvent, ev, "UNIT_AURA", "player")
-- Legacy Points (17 Nov 2026): the events Blizzard's own Legacy button and tree use (GEMETEN in its UI code, 70938).
for _, e in ipairs({ "TRAIT_TREE_CURRENCY_INFO_UPDATED", "TRAIT_CONFIG_UPDATED", "MAJOR_FACTION_RENOWN_LEVEL_CHANGED" }) do
	pcall(ev.RegisterEvent, ev, e)
end
local queued = false
ev:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_LEVEL_UP" and ns.IsCalm and ns.WhenCalm and not ns.IsCalm() then
		levelHold = true
		ns.WhenCalm("donow", function()
			levelHold = false
			Update()
		end, "Do this now window")
	end
	if event == "PLAYER_REGEN_DISABLED" then
		if not KeepInCombat() then
			if win then
				win:Hide()
			end
			lastWhy = "in combat (back after the fight); setting 'keep it up in a fight' is off"
			return
		end
		-- Draw once, so [Wear it] turns grey; Decision keeps the window as it was. A moment later on purpose: inside
		-- PLAYER_REGEN_DISABLED itself InCombatLockdown() still says false (Blizzard's order: the event comes first).
		C_Timer.After(0.1, Update)
		return
	end
	-- In a fight with the window kept up: no redraws (UNIT_AURA fires a lot); PLAYER_REGEN_ENABLED brings it up to date.
	if InCombatLockdown and InCombatLockdown() and KeepInCombat() then
		return
	end
	if queued then
		return
	end
	queued = true
	C_Timer.After(event == "PLAYER_ENTERING_WORLD" and 4 or 0.5, function()
		queued = false
		Update()
	end)
end)
