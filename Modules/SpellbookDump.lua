local _, ns = ...

--[[
	SpellbookDump.lua — /mh spellbook: write this character's spellbook, action bars and what the key block would
	pick up to ns.db.spellbookDump, so it can be read from SavedVariables after a /reload.

	Why (5 Nov 2026, Rob: "Ja, toetsenblok" for his Night Elf Druid in WoW Forever): the key block's spell lists are
	Midnight's. Forever has vanilla spells with ranks and one spec per class (docs/PLAN_FOREVER_2026-11-05.md). The
	lists for Forever must come from the client, not from a guess or a website (CLAUDE.md "ask the client instead").

	Reads only. Every call is guarded: a missing API or a secret value leaves a field empty, it never breaks the dump.
	Works on retail too (same APIs), which gives a comparison.
]]

local function Plain(v)
	if v == nil then
		return nil
	end
	if issecretvalue and issecretvalue(v) then
		return nil
	end
	return v
end

local function Call(fn, ...)
	if type(fn) ~= "function" then
		return nil
	end
	local ok, a, b, c, d = pcall(fn, ...)
	if not ok then
		return nil
	end
	return a, b, c, d
end

local function ReadSpellbook()
	local lines = {}
	local SB = C_SpellBook
	if not (SB and SB.GetNumSpellBookSkillLines and SB.GetSpellBookSkillLineInfo and SB.GetSpellBookItemInfo) then
		return lines, "no C_SpellBook"
	end
	local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player
	local n = Call(SB.GetNumSpellBookSkillLines) or 0
	for i = 1, n do
		local info = Call(SB.GetSpellBookSkillLineInfo, i)
		if type(info) == "table" then
			local line = {
				name = Plain(info.name),
				offSpecID = Plain(info.offSpecID),
				shouldHide = Plain(info.shouldHide) and true or nil,
				spells = {},
			}
			local first = (tonumber(Plain(info.itemIndexOffset)) or 0) + 1
			local count = tonumber(Plain(info.numSpellBookItems)) or 0
			for slot = first, first + count - 1 do
				local it = Call(SB.GetSpellBookItemInfo, slot, bank)
				if type(it) == "table" then
					local low = SB.IsSpellBookItemLowRank and Call(SB.IsSpellBookItemLowRank, slot, bank)
					line.spells[#line.spells + 1] = {
						name = Plain(it.name),
						id = Plain(it.spellID) or Plain(it.actionID),
						rank = Plain(it.subName),
						passive = Plain(it.isPassive) and true or nil,
						lowRank = Plain(low) and true or nil,
						type = Plain(it.itemType),
					}
				end
			end
			lines[#lines + 1] = line
		end
	end
	return lines
end

local function ReadActions()
	local out = {}
	if not GetActionInfo then
		return out
	end
	for slot = 1, 180 do
		local kind, id, sub = Call(GetActionInfo, slot)
		kind, id = Plain(kind), Plain(id)
		if kind then
			local name
			if kind == "spell" and id and C_Spell and C_Spell.GetSpellName then
				name = Plain(Call(C_Spell.GetSpellName, id))
			end
			out[#out + 1] = { slot = slot, kind = kind, id = id, sub = Plain(sub), name = name }
		end
	end
	return out
end

--- What the key block would build from MH's own lists right now (KeybindAutoMap.lua). Tells whether the Midnight
--- lists recognise anything on this character.
local function ReadAutoMap()
	if not ns.MH_AutoMapBuild then
		return { note = "no MH_AutoMapBuild" }
	end
	local ok, _map, _m, _u, class, _cc, _up, _ids, spells, specID = pcall(ns.MH_AutoMapBuild)
	if not ok then
		return { note = "MH_AutoMapBuild failed: " .. tostring(_map) }
	end
	-- Entries are { id, role, category, priority, … } (KeybindAutoMap.lua ~372).
	local names = {}
	for _, s in ipairs(type(spells) == "table" and spells or {}) do
		if type(s) == "table" then
			local nm = s.id and C_Spell and C_Spell.GetSpellName and Plain(Call(C_Spell.GetSpellName, s.id))
			names[#names + 1] = { id = s.id, name = nm, role = s.role, category = s.category }
		end
	end
	return { class = class, specID = specID, count = #names, spells = names }
end

--[[
	30 Nov 2026 (Rob via Sparring 30-11: "We maken trouwens nu heel veel van dit soort kleine foutjes … Dit moeten we voor
	zijn" → "Doen we 1, 2 en 3 tot level 60"): step 1 needs the GROUND TRUTH of which spells a character really has at a
	level (Claw, Prowl and Rip rank 1 are in no trainer list). Forever only: every login (and when your spells change),
	5 s later, this character's spellbook goes compactly into ns.db.foreverSpellbooks["Name-Realm"] = { class, race,
	faction, level, at, spells = { "id|name|rank", … } } (one entry per character, overwritten each time). Rob logs into
	each alt for ~10 s; tools/forever_spellsource.py reads the SavedVariables file afterwards. Reads only; no chat.
]]
local function CaptureForever()
	if not ns.IS_FOREVER or type(ns.db) ~= "table" then
		return
	end
	local name = UnitName and Plain(UnitName("player"))
	local realm = GetRealmName and Plain(GetRealmName())
	if not name or name == "" or name == UNKNOWNOBJECT then
		return
	end
	-- 30 Nov 2026 (GEMETEN by Sparring in Rob's SavedVariables): Forever names can have a space ("Ann Example") and the
	-- key "Name-Realm" became "Ann-" for all of them, each login overwriting the last. The key is now the character's
	-- GUID (unique per character); name and realm are fields.
	local guid = UnitGUID and Plain(UnitGUID("player"))
	if not guid or guid == "" then
		return
	end
	local fullName = GetUnitName and Plain(GetUnitName("player", true)) or name
	local _, classFile = UnitClass("player")
	local _, race = UnitRace("player")
	local lines = ReadSpellbook()
	local spells, seen = {}, {}
	-- only learned spells: Enum.SpellBookItemType.Spell (a FutureSpell is shown greyed but not known; flyouts are no spell)
	local SPELL = Enum and Enum.SpellBookItemType and Enum.SpellBookItemType.Spell or 1
	for _, l in ipairs(lines) do
		for _, s in ipairs(l.spells) do
			if s.id and not seen[s.id] and s.type == SPELL then
				seen[s.id] = true
				spells[#spells + 1] = ("%s|%s|%s"):format(tostring(s.id), tostring(s.name or ""), tostring(s.rank or ""))
			end
		end
	end
	if #spells == 0 then
		return -- the spellbook is not there yet: the next event tries again
	end
	table.sort(spells)
	ns.db.foreverSpellbooks = ns.db.foreverSpellbooks or {}
	-- the old "Name-Realm" keys (wrong, see above) go: they hold one random character each
	for k, v in pairs(ns.db.foreverSpellbooks) do
		if type(v) == "table" and not v.guid then
			ns.db.foreverSpellbooks[k] = nil
		end
	end
	ns.db.foreverSpellbooks[guid] = {
		guid = guid, name = fullName, realm = realm,
		class = classFile, race = race, faction = UnitFactionGroup and UnitFactionGroup("player"),
		level = UnitLevel and UnitLevel("player"), at = time and time() or 0,
		build = select(4, GetBuildInfo()), spells = spells,
	}
end
ns.ForeverCaptureSpellbook = CaptureForever

if ns.IS_FOREVER and CreateFrame and C_Timer and C_Timer.After then
	local pending = false
	local ev = CreateFrame("Frame")
	for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "SPELLS_CHANGED", "PLAYER_LEVEL_UP" }) do
		pcall(ev.RegisterEvent, ev, e)
	end
	ev:SetScript("OnEvent", function()
		if pending then
			return
		end
		pending = true
		C_Timer.After(5, function()
			pending = false
			pcall(CaptureForever)
		end)
	end)
end

function ns.DumpSpellbook()
	ns.db = ns.db or {}
	pcall(CaptureForever) -- 30 Nov 2026: /mh spellbook also stores this character for step 1
	local _, classFile, classID = UnitClass("player")
	local specIndex = ns.GetSpecialization and ns.GetSpecialization()
	local specID, specName
	if specIndex and ns.GetSpecializationInfo then
		specID, specName = Call(ns.GetSpecializationInfo, specIndex)
	end
	local lines, note = ReadSpellbook()
	local actions = ReadActions()
	local dump = {
		at = time and time() or 0,
		forever = ns.IS_FOREVER and true or false,
		build = select(4, GetBuildInfo()),
		class = classFile,
		classID = classID,
		level = UnitLevel and UnitLevel("player"),
		specIndex = specIndex,
		specID = Plain(specID),
		specName = Plain(specName),
		note = note,
		lines = lines,
		actions = actions,
		automap = ReadAutoMap(),
	}
	ns.db.spellbookDump = dump
	local spellCount = 0
	for _, l in ipairs(lines) do
		spellCount = spellCount + #l.spells
	end
	print(("|cffe8c36aMidnight Helper|r — %s"):format(ns:L("SPELLBOOK_DUMP_DONE_FMT"):format(spellCount, #lines,
		#actions, dump.automap.count or 0)))
	-- 30 Nov 2026: which characters are stored for the class check (one per GUID), so a wrong key shows at once
	if ns.IS_FOREVER and type(ns.db.foreverSpellbooks) == "table" then
		local list = {}
		for _, v in pairs(ns.db.foreverSpellbooks) do
			if type(v) == "table" then
				list[#list + 1] = ("%s (%s %s, %d spells)"):format(tostring(v.name), tostring(v.class), tostring(v.level),
					#(v.spells or {}))
			end
		end
		table.sort(list)
		print(("|cffe8c36aMidnight Helper|r — stored characters: %d: %s"):format(#list, table.concat(list, "; ")))
	end
end
