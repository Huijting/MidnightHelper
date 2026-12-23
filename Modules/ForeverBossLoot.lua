local _, ns = ...

--[[
	ForeverBossLoot.lua — WoW Forever: how often an item dropped from YOUR OWN boss kills, shown under that boss in the boss
	guide ("Dropped in your kills (4): ..."). Part of idea 3 of 28 Nov 2026 (see ForeverDungeonEntrance.lua for Rob's words);
	the sister of "Your loot" at the rares (ForeverRares.lua). Only the idea is Gulli_by's (GPLv3), no code or data.

	On LOOT_OPENED: every slot's source GUID (GetLootSourceInfo) that is a boss of the guide counts, each corpse once, each
	item once per corpse. A corpse with only coins counts as a kill too, or the numbers would flatter. Never a drop chance.
	Limits, also said in the guide: from now on, and only what your loot window shows. So not: a boss somebody else
	looted, and loot from a chest (its source is an object, not the boss).
	ns.db.foreverBossLoot[boss npc] = { kills = { [npc] = n }, last = { [npc] = guid }, items = { [itemID] = n } }.
	Kills are kept per creature: a boss of several creatures (The Lost Dwarves) is one kill, not three.
	GetLootSourceInfo is an old global that Forever's generated API documentation does not list; when it is missing, the
	dead boss you target is used.

	/mh bosses loot = what was counted, and what the last loot window did and why. It also names ordinary creatures, so any
	mob shows whether the reading works.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local why = "no loot window opened yet this session"

local index -- npc id -> the boss row of the guide
local function BossOf(npc)
	if not index then
		index = {}
		for _, g in pairs(ns.FOREVER_DGUIDE or {}) do
			for _, b in ipairs(g.bosses or {}) do
				if b.npc then
					index[b.npc] = b
					for _, x in ipairs(type(b.extraNpc) == "table" and b.extraNpc or { b.extraNpc }) do
						index[x] = index[x] or b
					end
				end
			end
		end
	end
	return index[npc]
end

local function GuidNpc(guid)
	if type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then
		return nil
	end
	local kind, id = guid:match("^(%a+)%-%d+%-%d+%-%d+%-%d+%-(%d+)")
	return (kind == "Creature" or kind == "Vehicle") and tonumber(id) or nil
end

local function Sources(slot)
	if GetLootSourceInfo then
		local res, out = { pcall(GetLootSourceInfo, slot) }, {}
		if res[1] then
			for i = 2, #res, 2 do
				out[#out + 1] = res[i]
			end
		end
		return out
	end
	local okD, dead = pcall(UnitIsDead, "target")
	local okG, guid = pcall(UnitGUID, "target")
	if okD and okG and not (issecretvalue and issecretvalue(dead)) and dead then
		return { guid }
	end
	return {}
end

local function OnLootOpened()
	local okN, n = pcall(GetNumLootItems)
	if type(ns.db) ~= "table" or not okN or type(n) ~= "number" or n < 1 then
		why = "the loot window was empty"
		return
	end
	local fresh, seen, other, again = {}, {}, nil, false
	local items = 0
	for slot = 1, n do
		local okL, link = pcall(GetLootSlotLink, slot)
		local item = okL and type(link) == "string" and tonumber(link:match("item:(%d+)")) or nil
		for _, guid in ipairs(Sources(slot)) do
			local npc = GuidNpc(guid)
			local b = npc and BossOf(npc)
			if not b then
				other = npc or other
			else
				ns.db.foreverBossLoot = ns.db.foreverBossLoot or {}
				local rec = ns.db.foreverBossLoot[b.npc] or { kills = {}, last = {}, items = {} }
				ns.db.foreverBossLoot[b.npc] = rec
				if not fresh[guid] and rec.last[npc] ~= guid then
					fresh[guid] = b.name
					rec.last[npc] = guid
					rec.kills[npc] = (rec.kills[npc] or 0) + 1
				end
				if not fresh[guid] then
					again = true
				elseif item and not seen[guid .. item] then
					seen[guid .. item] = true
					rec.items[item] = (rec.items[item] or 0) + 1
					items = items + 1
				end
			end
		end
	end
	local names = {}
	for _, name in pairs(fresh) do
		names[#names + 1] = tostring(name)
	end
	local how = GetLootSourceInfo and "GetLootSourceInfo" or "GetLootSourceInfo is missing: your dead target"
	if #names > 0 then
		why = ("counted %d item(s) from %s (%s)"):format(items, table.concat(names, ", "), how)
		if ns.ForeverDungeonGuideRefresh then
			ns.ForeverDungeonGuideRefresh()
		end
	elseif again then
		why = "this boss was counted already (the same corpse)"
	else
		why = other and ("creature %d is not a boss of the guide (%s)"):format(other, how)
			or ("no creature behind this loot, for example a chest (%s)"):format(how)
	end
end

local ev = CreateFrame("Frame")
pcall(ev.RegisterEvent, ev, "LOOT_OPENED")
ev:SetScript("OnEvent", function()
	local ok, err = pcall(OnLootOpened)
	if not ok then
		why = "error: " .. tostring(err)
	end
end)

--- What dropped from boss b (a row of the guide): kills, { { id, n } } (best quality first, then most often), or nil.
function ns.ForeverBossLootOf(b)
	local all = type(ns.db) == "table" and ns.db.foreverBossLoot
	local rec = all and b and b.npc and all[b.npc]
	if not rec then
		return nil
	end
	local kills, list = 0, {}
	for _, k in pairs(rec.kills) do
		kills = math.max(kills, k)
	end
	for id, k in pairs(rec.items) do
		local q
		if C_Item and C_Item.GetItemQualityByID then
			local ok, v = pcall(C_Item.GetItemQualityByID, id)
			q = ok and v or nil
		end
		list[#list + 1] = { id = id, n = k, q = q or 1 }
	end
	table.sort(list, function(x, y)
		if x.q ~= y.q then
			return x.q > y.q
		end
		if x.n ~= y.n then
			return x.n > y.n
		end
		return x.id < y.id
	end)
	return kills, list
end

--- /mh bosses loot
function ns.ForeverBossLootSlash()
	print(PREFIX .. "own drop counter for bosses. Last loot window: " .. why)
	local n = 0
	for npc in pairs(type(ns.db) == "table" and ns.db.foreverBossLoot or {}) do
		local b = BossOf(npc)
		local kills, list = ns.ForeverBossLootOf({ npc = npc })
		local parts = {}
		for _, it in ipairs(list) do
			parts[#parts + 1] = ("%d x%d"):format(it.id, it.n)
		end
		n = n + 1
		print(("  %s (%d): %d kill(s); items: %s"):format(b and b.name or "?", npc, kills,
			#parts > 0 and table.concat(parts, ", ") or "none"))
	end
	if n == 0 then
		print("  no boss counted yet. Loot any creature and type this again: it says what MH saw.")
	end
end
