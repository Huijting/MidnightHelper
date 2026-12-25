local _, ns = ...

--[[
	ForeverDungeonGuide.lua — WoW Forever: who the bosses are, what they do, one tip, and a few items worth knowing.
	Step 1 (18 Nov 2026), Rob via sparring, letterlijk: "Ja bouw maar" (on the advice "A+ in small steps"), and the same
	day: "Zuinig is goed maar het moet wel foutloos 💪".

	Why: Forever has no Dungeon Journal. GEMETEN: the Journal* DB2 tables are absent in 1.60.1.70959 and
	Blizzard_EncounterJournal.toc line 7 allows only "standard, classic" (docs/forever/DUNGEONGIDS_*.md).
	Rob, 14 Nov: MH explains in its own way, it does NOT rebuild the DungeonJournal addon — so: a few lines per boss,
	2-3 items per dungeon, no drop chances (the guides quote Classic chances; Wowhead Forever differs).

	Data: ForeverDungeonGuideData.lua (generated from the mh-research data, every line with its sources; a line with one
	source says so in the text). Boss names per language from DB2 DungeonEncounter; item names from the client.
	Step 1 = the nine dungeons up to level ~32: six classic ones and three new in Forever (Hall of Thanes, Ruins of
	Lordaeron, Excavation Site; Rob: "Die nieuwe dungeons erbij. En dan later nog een keer controleren." — they carry
	`recheck` and say so on top). A second, independent check (docs/forever/DUNGEONGIDS_CONTROLE3_2026-11-18.md) found 9
	errors; all fixed. Plan: step 2 = dungeons 32-60, step 3 = the raids (open 9 Dec), with fresh sources.
	Step 2a (18 Nov 2026, Rob via sparring: "Ga maar verder met 2"): 11 more dungeons ~28-55 (Gnomeregan, Razorfen
	Kraul, Scarlet Monastery, Razorfen Downs, Uldaman, Zul'Farrak, Maraudon + new: City of Dalaran, The Drowned City,
	Krol'dok Stronghold, Alcaz Prison). New here: the dungeon list scrolls, a dungeon with wings is one page with a
	header per wing (`part`, an FDGP_* key), its level range spans all wings, and extraNpc may be a list. Two
	independent checks (docs/forever/DUNGEONGIDS_CONTROLE2A_*_2026-11-18.md): 0 errors, 23 risks; text repairs done.
	Step 2b (same day): the last 8 dungeons up to 60 (Sunken Temple, Blackrock Depths, Dire Maul, Blackrock Spire,
	Scholomance, Stratholme + new: Blackmaw Hold, The Shaper's Terrace): 28 dungeons, 267 bosses. Boss names per
	language now follow Rob's choice "B" (via sparring, 18 Nov 2026): the NAME PLATE (Wowhead Forever npc name per
	locale), not the DB2 DungeonEncounter name — for every dungeon; see docs/CLIENT_NAMES_2026-10-20.md.

	Open it: the "Bosses" button on a dungeon row (overview → Dungeons & group), or /mh bosses. Inside a dungeon it opens
	on that dungeon; targeting a boss marks him (as Midnight's boss window does).
]]

if not ns.IS_FOREVER then
	return
end

local S = ns.ForeverStyle
local W, H, LEFT_W = 660, 470, 170 -- 660 (was 640): room for the list's scroll bar, the text keeps its width
local win
local selected -- instance map id
local targetNpc -- npc id of your target, when it is a boss of this guide
-- 11 Dec 2026 (Rob: "ik vind dat we ook de bosses ... allemaal moeten kunnen vinden in de zoekbalk"): the boss a search
-- hit opened the guide on (its data table), marked in blue and scrolled into view.
-- 12 dec 2026 (checkup F7 + F13): an item hit does the same for its loot row (focusItem = item id). The focus is held
-- (focusPending) until the scroll range is known AND the late font refill (the Fill at 0.25 s) has run, instead of a
-- blind 1 s;
-- focusDeadline is only a safety stop.
local focusBoss, focusMap, focusItem = nil, nil, nil
local focusPending, focusSince, focusDeadline = false, 0, 0

local function Data()
	return ns.FOREVER_DGUIDE or {}
end

local function Order()
	-- The guide's dungeons in the order of ns.FOREVER_DUNGEONS (level order), each once. A dungeon with wings (Scarlet
	-- Monastery: four rows, one map 189) is one page; its level range spans all its rows (step 2a, 18 Nov 2026).
	local out, seen, range = {}, {}, {}
	for _, d in ipairs(ns.FOREVER_DUNGEONS or {}) do
		if Data()[d.map] then
			if not seen[d.map] then
				seen[d.map] = true
				out[#out + 1] = d
				range[d.map] = { min = d.min or 0, max = d.max or 0 }
			else
				local r = range[d.map]
				r.min = math.min(r.min, d.min or r.min)
				r.max = math.max(r.max, d.max or r.max)
			end
		end
	end
	-- The raids after the dungeons (raid guide step 0, 11 Dec 2026): ns.FOREVER_RAIDS, rows with raid = true; the list
	-- puts a header "Raids" above the first one.
	for _, d in ipairs(ns.FOREVER_RAIDS or {}) do
		if Data()[d.map] and not seen[d.map] then
			seen[d.map] = true
			out[#out + 1] = d
			range[d.map] = { min = d.min or 0, max = d.max or 0 }
		end
	end
	return out, range
end

-- One text line: "KEY", or { "KEY", guess = true } -> "Assumption: ..." (raid guide, 11 Dec 2026; Rob, 10 Dec: unsure
-- may go in, but say it is an assumption).
local GUESS_COLOR = "|cffff9933"
local function LineText(x)
	if type(x) == "table" then
		local t = ns:L(x[1])
		if x.guess then
			return GUESS_COLOR .. ns:L("FDG_ASSUME") .. "|r " .. t
		end
		return t
	end
	return ns:L(x)
end

-- The tip line. A tip that is an assumption gets ONE label "Tip (assumption):" in the assumption colour, not
-- "Tip: Assumption:" (Rob saw both labels at Barrow Deeps boss 8; via Sparring 11-12, letterlijk: "Ja, doe maar.").
local function TipLine(tip)
	if type(tip) == "table" and tip.guess then
		return GUESS_COLOR .. ns:L("FDG_TIP_ASSUME") .. "|r " .. ns:L(tip[1])
	end
	return "|cffeeb055" .. ns:L("FDG_TIP") .. "|r " .. LineText(tip)
end

-- The raid's entrance: zone name from the client (C_Map), the coordinates from ns.FOREVER_RAIDS.
local function RaidRow(map)
	for _, d in ipairs(ns.FOREVER_RAIDS or {}) do
		if d.map == map then
			return d
		end
	end
	return nil
end

local function EntranceLine(d)
	if not (d and d.zone and d.x and d.y) then
		return nil
	end
	local zone = "#" .. tostring(d.zone)
	if C_Map and C_Map.GetMapInfo then
		local ok, info = pcall(C_Map.GetMapInfo, d.zone)
		if ok and info and type(info.name) == "string" and info.name ~= "" then
			zone = info.name
		end
	end
	local line = ns:L("FDG_ENTRANCE_FMT"):format(zone, ("%.1f, %.1f"):format(d.x, d.y))
	if d.guess then
		line = GUESS_COLOR .. ns:L("FDG_ASSUME") .. "|r " .. line
	end
	return line
end

--- How many lines of this guide page carry "Assumption:" (entrance, info, does, tip). For /mh bosses check.
local function CountGuesses(map)
	local g = Data()[map]
	if not g then
		return 0
	end
	local n = 0
	local function one(x)
		if type(x) == "table" and x.guess then
			n = n + 1
		end
	end
	local d = RaidRow(map)
	if d and d.guess then
		n = n + 1
	end
	for _, x in ipairs(g.info or {}) do
		one(x)
	end
	for _, b in ipairs(g.bosses or {}) do
		for _, x in ipairs(b.does or {}) do
			one(x)
		end
		one(b.tip)
	end
	return n
end

local function DungeonName(d)
	if GetRealZoneText then
		local ok, v = pcall(GetRealZoneText, d.map)
		if ok and type(v) == "string" and v ~= "" then
			return v
		end
	end
	return d.name
end

-- Is `id` this boss? extraNpc is one id (Sneed's Shredder) or a list (The Lost Dwarves: three dwarves, step 2a).
local function IsBoss(b, id)
	if not id then
		return false
	end
	if b.npc == id then
		return true
	end
	local x = b.extraNpc
	if type(x) == "table" then
		for _, v in ipairs(x) do
			if v == id then
				return true
			end
		end
		return false
	end
	return x ~= nil and x == id
end

-- A wing's name: a FDGP_* key (step 2a; Maraudon's parts have no name in the client, so they are translated), or
-- plain text.
local function PartName(p)
	if type(p) == "string" and p:find("^FDGP_") then
		return ns:L(p)
	end
	return tostring(p)
end

local function BossName(b)
	local loc = GetLocale and GetLocale()
	return (loc and b.names and b.names[loc]) or b.name
end

-- True while the text built last had an item without its name yet ("#id"); Fill() then retries a few times. Fable
-- check, 18 Nov 2026: waiting for GET_ITEM_INFO_RECEIVED alone stuck on Forever before (ForeverVendors.lua:66, :571;
-- RequestLoadItemDataByID answers with ITEM_DATA_LOAD_RESULT, RaidShoppingList.lua:726) — same cure as ForeverVendors.
local missingItem = false
local waitingItem = {} -- item id -> true while a load callback is registered: one per item, not one per refill. Fable C1

local function ItemName(id)
	if C_Item and C_Item.GetItemNameByID then
		local ok, n = pcall(C_Item.GetItemNameByID, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	local info = (C_Item and C_Item.GetItemInfo) or GetItemInfo
	if info then
		local ok, n = pcall(info, id)
		if ok and type(n) == "string" and n ~= "" then
			return n
		end
	end
	if C_Item and C_Item.RequestLoadItemDataByID then
		pcall(C_Item.RequestLoadItemDataByID, id)
	end
	if Item and Item.CreateFromItemID and not waitingItem[id] then
		waitingItem[id] = true
		pcall(function()
			Item:CreateFromItemID(id):ContinueOnItemLoad(function()
				waitingItem[id] = nil
				if ns.ForeverDungeonGuideRefresh then
					ns.ForeverDungeonGuideRefresh()
				end
				-- 12 dec 2026 (checkup F7): the search index left this item out while its name was missing; forget the
				-- cached index so the next search finds it.
				if ns.ForeverSearchReset then
					ns.ForeverSearchReset()
				end
			end)
		end)
	end
	missingItem = true
	return nil
end

--- 14 Dec 2026 (idea 4): where a token goes, from a loot row's `turnIn` (ForeverRaidGuideData.lua). Names as THIS
--- client shows them: the NPC from `names` (measured per locale), the zone from C_Map, the items and the dungeon from
--- the client (English fallback while an item is not loaded yet).
local function TurnInText(t)
	if type(t) ~= "table" or type(t.at) ~= "table" then
		return nil
	end
	local at = t.at
	local loc = GetLocale and GetLocale()
	local who = (loc and at.names and at.names[loc]) or at.name
	local zone = at.zoneName
	if C_Map and C_Map.GetMapInfo and at.zone then
		local ok, info = pcall(C_Map.GetMapInfo, at.zone)
		if ok and type(info) == "table" and type(info.name) == "string" and info.name ~= "" then
			zone = info.name
		end
	end
	local items = {}
	for _, n in ipairs(t.needs or {}) do
		items[#items + 1] = (n[1] and ItemName(n[1])) or n[2] or "?"
	end
	local place = t.fromName or "?"
	if t.from and GetRealZoneText then
		local ok, v = pcall(GetRealZoneText, t.from)
		if ok and type(v) == "string" and v ~= "" then
			place = v
		end
	end
	if t.fromPart then
		place = place .. " (" .. PartName(t.fromPart) .. ")"
	end
	return ns:L("FDG_TURNIN_FMT"):format(who, zone, at.x or 0, at.y or 0, items[1] or "?", items[2] or "?", place)
end

local function ItemColor(id)
	if C_Item and C_Item.GetItemQualityByID then
		local ok, q = pcall(C_Item.GetItemQualityByID, id)
		if ok and type(q) == "number" and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[q] then
			return ITEM_QUALITY_COLORS[q].hex or "|cffffffff"
		end
	end
	return "|cffffffff"
end

--[[
	Role tips (boss guide v2 b/c, 20 Dec 2026; Rob via Sparring: "en de boss window volg ik je advies"). A boss may carry
	roles = { tank = { key, args... }, dps = {...}, healer = {...} } (ForeverDungeonGuideData.lua). An arg is a spell id
	(its name from the client: every language its own game name) or { npc = id } (that boss's name in this guide).
	YOUR role (from your talents, as the tank alarm and How you play know it) stands on top of the card; the other two are
	folded under "Tips for the other roles". The role words are the client's own (TANK / HEALER / DAMAGER globals).
]]
local function MyRole()
	-- 21 Dec 2026: a role you picked (the guide's role buttons, or What to press) wins; one choice for both screens.
	if ns.ForeverGuidePickedRole then
		local ok, picked, why = pcall(ns.ForeverGuidePickedRole)
		if ok and picked then
			return picked, why
		end
	end
	if UnitGroupRolesAssigned then
		local ok, r = pcall(UnitGroupRolesAssigned, "player")
		if ok and type(r) == "string" and not (issecretvalue and issecretvalue(r)) then
			if r == "TANK" then
				return "tank", "group role"
			elseif r == "HEALER" then
				return "healer", "group role"
			elseif r == "DAMAGER" then
				return "dps", "group role"
			end
		end
	end
	if ns.ForeverIsTank then
		local ok, tank = pcall(ns.ForeverIsTank)
		if ok and tank then
			return "tank", "tank direction"
		end
	end
	local _, token = UnitClass("player")
	if token and ns.IsForeverHealerBand and ns.GetForeverDirection then
		local okD, band = pcall(ns.GetForeverDirection)
		if okD and band and ns.IsForeverHealerBand(token, band) then
			return "healer", "healer direction"
		end
	end
	return "dps", "no tank or healer direction"
end
ns.ForeverGuideMyRole = MyRole

local ROLE_ORDER = { "tank", "healer", "dps" }
local ROLE_WORD = { tank = "TANK", healer = "HEALER", dps = "DAMAGER" } -- client GlobalStrings

local function RoleWord(role)
	local w = _G[ROLE_WORD[role]]
	if type(w) == "string" and w ~= "" then
		return w
	end
	return role == "dps" and "Damage" or (role == "tank" and "Tank" or "Healer")
end

local function SpellNameOf(id)
	local n
	if C_Spell and C_Spell.GetSpellName then
		local ok, v = pcall(C_Spell.GetSpellName, id)
		n = ok and v or nil
	end
	if not n and GetSpellInfo then
		local ok, v = pcall(GetSpellInfo, id)
		n = ok and v or nil
	end
	if type(n) ~= "string" or n == "" or (issecretvalue and issecretvalue(n)) then
		return "#" .. tostring(id)
	end
	return n
end

--- The text of one role entry: the key's sentence with spell and boss names filled in.
local function RoleText(entry, g)
	if type(entry) ~= "table" or type(entry[1]) ~= "string" then
		return nil
	end
	local args = {}
	for i = 2, #entry do
		local a = entry[i]
		if type(a) == "number" then
			args[#args + 1] = SpellNameOf(a)
		elseif type(a) == "table" and a.npc then
			local name = "?"
			for _, b in ipairs(g and g.bosses or {}) do
				if b.npc == a.npc then
					local loc = GetLocale and GetLocale()
					name = (loc and b.names and b.names[loc]) or b.name
				end
			end
			args[#args + 1] = name
		end
	end
	local ok, s = pcall(string.format, ns:L(entry[1]), unpack(args))
	return ok and s or ns:L(entry[1])
end

--- 20 Dec 2026 (Sparring 20-12 point 3): is this "does" line a warning ("Do not kill Whitemane before ...")? Decided on
--- the ENGLISH text of its key, so the same line is a warning in every language without a word list per language.
--- GEMETEN 20 Dec in enUS.lua: of the 681 FDG_*_D* lines one starts with "Do not" (FDG_SM_11_D3).
local function IsWarning(k)
	local key = type(k) == "table" and k[1] or k
	local en = ns._mhLocales and ns._mhLocales.enUS
	local s = en and type(key) == "string" and en[key]
	if type(s) ~= "string" then
		return false
	end
	return s:find("^Do not") ~= nil or s:find("^Don't") ~= nil or s:find("^Never") ~= nil
end

local DROPS_MAX = 8 -- items named in "Dropped in your kills"

--- The whole text for one dungeon (one font string: simple, and it wraps).
--- With `split`, the loot is left out of the text and comes back as a second value: a list of { item = id, text = line }
--- plus the note line as a third. The window draws those as rows of their own, so each item gets the game's tooltip
--- (Rob, 19 Nov 2026: "overal waar een tooltip bestaat in de game wil ik ook in de addon zien"). Links inside a font
--- string do not answer the mouse inside a ScrollFrame (PlayCardWindow.lua:99, DelveTipMarkup.lua:483), so: rows.
function ns.ForeverDungeonGuideText(map, split)
	local g = Data()[map]
	if not g then
		return ns:L("FDG_NONE")
	end
	local parts = {}
	local byNpc = {}
	local recheck = g.recheck
	missingItem = false
	for _, b in ipairs(g.bosses or {}) do
		-- A boss without a known npc id (Ruins of Lordaeron's captain) has no entry here; the offline test found that
		-- `byNpc[nil] = b` broke the whole page (18 Nov 2026).
		if b.npc then
			byNpc[b.npc] = b
		end
		recheck = recheck or b.recheck
	end
	-- A dungeon that is new in Forever: sources are thin, Rob wants it checked again later ("En dan later nog een keer
	-- controleren", 18 Nov 2026) — say so on top instead of sounding surer than we are.
	if recheck then
		parts[#parts + 1] = "|cffeeb055" .. ns:L("FDG_RECHECK") .. "|r"
		parts[#parts + 1] = " "
	end
	-- A raid (11 Dec 2026): where the entrance is, the lines about the raid itself (how to get in), and a note while
	-- MH has no bosses for it yet. 25 Dec 2026: a dungeon with info lines shows them too (City of Dalaran: the key).
	if g.raid or g.info then
		local ent = g.raid and EntranceLine(RaidRow(map))
		if ent then
			parts[#parts + 1] = ent
		end
		-- An info line with side = "Alliance"/"Horde" shows only for that side (both when the side is unknown).
		local mySide = UnitFactionGroup and UnitFactionGroup("player")
		for _, x in ipairs(g.info or {}) do
			local side = type(x) == "table" and x.side
			if not side or not mySide or side == mySide then
				parts[#parts + 1] = LineText(x)
			end
		end
		if g.raid and #(g.bosses or {}) == 0 then
			parts[#parts + 1] = " "
			parts[#parts + 1] = "|cff9d9d9d" .. ns:L("FDG_RAID_SOON") .. "|r"
		end
		parts[#parts + 1] = " "
	end
	-- 1 Dec 2026 (Polestar idea 4, Rob via Sparring 01-12: "4 en 1+2 ja"; the idea only): your quests for this dungeon,
	-- from your quest log, with the objectives and how far you are (the client's own text, so its language). Nothing in
	-- your log for this dungeon = no block. Which boss drops a quest item is step 2 (needs data of our own).
	if ns.ForeverDungeonQuestsInLog then
		local okQ, mine = pcall(ns.ForeverDungeonQuestsInLog, map)
		if okQ and type(mine) == "table" and #mine > 0 then
			parts[#parts + 1] = "|cffdbb56b" .. ns:L("FDG_MYQ_HEAD") .. "|r"
			for _, q in ipairs(mine) do
				parts[#parts + 1] = "   " .. q.title
				for _, o in ipairs(q.objs) do
					parts[#parts + 1] = (o.done and "      |cff66ff66- " or "      |cffcfcfcf- ") .. o.text .. "|r"
				end
			end
			parts[#parts + 1] = " "
		end
	end
	-- 14 Dec 2026 (idea 6): your runs here (time, deaths, XP, money, best time). Nothing run yet = no block.
	if ns.ForeverRunLogLines then
		local okR, runs = pcall(ns.ForeverRunLogLines, map)
		if okR and type(runs) == "table" then
			parts[#parts + 1] = "|cffdbb56b" .. ns:L("FDG_RUNS_HEAD") .. "|r"
			for _, s in ipairs(runs) do
				parts[#parts + 1] = "   |cffcfcfcf" .. s .. "|r"
			end
			parts[#parts + 1] = " "
		end
	end
	-- 14 Dec 2026 (idea 9, option A; Rob via Sparring 14-12 (2), letterlijk: "A"): while a run of this dungeon is open,
	-- a tick before every boss that died in it, and one line on top with the next boss. No open run = no ticks, no line.
	local killed
	if ns.ForeverRunKilled then
		local okK, k = pcall(ns.ForeverRunKilled, map)
		killed = okK and type(k) == "table" and k or nil
	end
	if killed and #(g.bosses or {}) > 0 then
		local okN, ni, nb = pcall(ns.ForeverRunNextBoss, map)
		if okN and nb then
			parts[#parts + 1] = "|cff66ccff" .. ns:L("FDG_NEXT_FMT"):format(("%d. %s"):format(ni, BossName(nb))) .. "|r"
			parts[#parts + 1] = " "
		elseif okN and ni == false then
			parts[#parts + 1] = "|cff66ff66" .. ns:L("FDG_ALL_DOWN") .. "|r"
			parts[#parts + 1] = " "
		end
	end
	-- 20 Dec 2026 (Rob via Sparring 20-12, letterlijk: "toch wil ik een betere layout in deze release voor de boss
	-- guide"): the page is a list of typed blocks, not one long text. Each block has a `kind` the window draws in its own
	-- way (Fill): "text" (the top lines), "wing" (a wing header with a rule), "boss", "line" (what he does, a bullet),
	-- "warn" (a "Do not..." line, a warning colour), "tip", "note", "loothead"/"loot" (the items he drops, UNDER him) and
	-- at the end "section"/"loot" for items without a boss on this page, and "foot" (the loot note). Only the look
	-- changes: every text is the same key as before.
	while #parts > 0 and parts[#parts] == " " do
		parts[#parts] = nil
	end
	local blocks = {}
	-- v2 (20 Dec 2026, Rob via Sparring: "en de boss window volg ik je advies"): every block knows its wing (`part`, for
	-- the wing tabs) and the boss it belongs to (`owner`, for the cards that fold open and shut). Top lines, the loot
	-- section without a boss and the foot have neither: they show on every tab.
	local curPart, curOwner
	local function add(kind, text, extra)
		local blk = extra or {}
		blk.kind, blk.text = kind, text
		blk.part, blk.owner = curPart, (kind ~= "boss" and kind ~= "wing") and curOwner or nil
		blocks[#blocks + 1] = blk
		return blk
	end
	if #parts > 0 then
		add("text", table.concat(parts, "\n"))
	end
	-- The loot, sorted under the boss that drops it (Sparring 20-12 point 4); a row whose boss is not on this page (or has
	-- none) goes to the "Worth knowing" section at the end, as before. A side-bound row (Head of Onyxia, 16 Dec 2026)
	-- shows only for that side (both when the side is unknown).
	local lootSide = UnitFactionGroup and UnitFactionGroup("player")
	local lootByBoss, lootRest, anyLoot = {}, {}, false
	for _, l in ipairs(g.loot or {}) do
		if not (l.side and lootSide and l.side ~= lootSide) then
			anyLoot = true
			local lb = l.boss and byNpc[l.boss]
			if lb then
				lootByBoss[lb] = lootByBoss[lb] or {}
				table.insert(lootByBoss[lb], l)
			else
				lootRest[#lootRest + 1] = l
			end
		end
	end
	local rows = {}
	-- One loot block: line 1 = the item (quality colour) and who it is for; line 2 (smaller, grey) = the stats between
	-- the role text's brackets, and where a token goes (14 Dec 2026, idea 4). A role without brackets stays one line.
	-- (The old "from <boss>" (FDG_FROM_FMT) is no longer needed: the item now stands under its boss.)
	local function LootBlock(l, withPart)
		local name = ItemName(l.item)
		local role = ns:L(l.role)
		local who, stats = role:match("^(.-)%s*%((.+)%)%s*$")
		if not who or who == "" then
			who, stats = role, nil
		end
		local line = ("%s%s%s|r  |cffe6dcc8%s|r"):format(
			(withPart and l.part) and ("|cff9d9d9d" .. PartName(l.part) .. ":|r ") or "",
			ItemColor(l.item), name or ("#" .. l.item), who)
		local sub = {}
		if stats then
			sub[#sub + 1] = stats
		end
		local turnIn = TurnInText(l.turnIn)
		if turnIn then
			sub[#sub + 1] = turnIn
		end
		local subText = #sub > 0 and table.concat(sub, "\n") or nil
		rows[#rows + 1] = { item = l.item, text = line .. (subText and ("\n" .. subText) or "") }
		add("loot", line, { item = l.item, sub = subText })
	end
	local part
	for i, b in ipairs(g.bosses or {}) do
		-- A wing starts: a header of its own (an FDGP_* key, translated; PartName); the window draws a rule under it.
		if b.part and b.part ~= part then
			part = b.part
			curPart = part
			add("wing", PartName(part), { partKey = part })
		end
		curOwner = b
		-- extraNpc: Sneed's Shredder marks Sneed too (second check, 18 Nov 2026).
		local here = IsBoss(b, targetNpc)
		local head = ("%d. %s"):format(i, BossName(b))
		if b.rare then
			head = head .. "  |cff9d9d9d" .. ns:L("FDG_RARE") .. "|r"
		end
		if killed and killed[i] and not here then
			head = "|TInterface\\RaidFrame\\ReadyCheck-Ready:0|t |cff9d9d9d" .. head .. "|r"
		elseif here then
			head = "|cff66ff66> " .. head .. "  " .. ns:L("FDG_TARGET") .. "|r"
		elseif b == focusBoss then
			head = "|cff66ccff> " .. head .. "|r" -- the boss a search hit opened the guide on
		else
			head = "|cffdbb56b" .. head .. "|r"
		end
		add("boss", head, { boss = b })
		for _, k in ipairs(b.does or {}) do
			add(IsWarning(k) and "warn" or "line", LineText(k))
		end
		if b.tip then
			add("tip", TipLine(b.tip))
		end
		if b.one then
			add("note", "|cff9d9d9d" .. ns:L("FDG_ONE_SOURCE") .. "|r")
		end
		-- Role tips: yours on top, the others folded (Fill opens them on a click on "Tips for the other roles").
		if type(b.roles) == "table" then
			local my = MyRole()
			local mine = b.roles[my] and RoleText(b.roles[my], g)
			if mine then
				add("rolemine", "|cffeeb055" .. RoleWord(my) .. ":|r " .. mine)
			end
			local others = {}
			for _, role in ipairs(ROLE_ORDER) do
				if role ~= my and b.roles[role] then
					local t = RoleText(b.roles[role], g)
					if t then
						others[#others + 1] = "|cff9d9d9d" .. RoleWord(role) .. ":|r " .. t
					end
				end
			end
			if #others > 0 then
				add("rolemore", ns:L("FDG_ROLE_OTHERS"), { roleBoss = b })
				for _, t in ipairs(others) do
					add("roleother", t, { roleOf = b })
				end
			end
		end
		local mine = lootByBoss[b]
		if mine then
			add("loothead", ns:L("FDG_LOOT_HEAD"))
			for _, l in ipairs(mine) do
				LootBlock(l, false)
			end
		end
		-- 23 Dec 2026: what your own kills of this boss dropped (ForeverBossLoot.lua). Nothing counted yet = no line.
		local kills, drops = nil, nil
		if ns.ForeverBossLootOf then
			kills, drops = ns.ForeverBossLootOf(b)
		end
		if kills and #drops > 0 then
			local t = {}
			for j = 1, math.min(#drops, DROPS_MAX) do
				local it = drops[j]
				t[j] = ItemColor(it.id) .. (ItemName(it.id) or ("#" .. it.id)) .. "|r" .. (it.n > 1 and (" ×" .. it.n) or "")
			end
			add("note", ns:L("FBL_LINE_FMT"):format(kills, table.concat(t, ", "))
				.. (#drops > DROPS_MAX and (" " .. ns:L("FRANK_HOME_MORE_FMT"):format(#drops - DROPS_MAX)) or ""))
		end
	end
	curPart, curOwner = nil, nil -- what follows belongs to no wing and no boss: it shows on every tab
	if #lootRest > 0 then
		add("section", ns:L("FDG_LOOT_HEAD"))
		for _, l in ipairs(lootRest) do
			LootBlock(l, true)
		end
	end
	local note
	if anyLoot then
		note = "|cff9d9d9d" .. ns:L("FDG_LOOT_NOTE") .. "|r"
		add("foot", note)
	end
	if ns.ForeverBossLootOf and #(g.bosses or {}) > 0 then
		add("foot", "|cff9d9d9d" .. ns:L("FBL_NOTE") .. "|r")
	end
	-- First value: the whole page as plain text (one line per block), for anything that wants the text alone.
	local plain = {}
	for _, blk in ipairs(blocks) do
		plain[#plain + 1] = blk.text
		if blk.sub then
			plain[#plain + 1] = blk.sub
		end
	end
	if split then
		return table.concat(plain, "\n"), rows, note, blocks
	end
	return table.concat(plain, "\n")
end

--------------------------------------------------------------------------------
-- 3D model on hover (19 Nov 2026). Rob via sparring: "wanneer ik bijvoorbeeld op Captain Greenskin ga staan, dat we ook
-- plaatjes krijgen ... dat moet geen apart groot scherm worden ... puur luxe extra"; "Ja, dat klopt uiteindelijk wel."
-- Mouse on a boss name in the guide → a small frame beside the guide with the boss turning (PlayerModel:SetCreature
-- with the boss's npc id, b.npc). Leave the name → gone. Whether SetCreature draws an npc the client has not seen yet
-- is NOT measured in Forever: when no model loaded after 1.5 s the frame hides itself (as the trainer model does,
-- ForeverTrainer.lua ShowModel) — no empty black box.
--------------------------------------------------------------------------------
local modelFrame
local modelToken = 0

local function ModelFrame()
	if modelFrame then
		return modelFrame
	end
	local f = CreateFrame("Frame", nil, UIParent, "BackdropTemplate") -- unnamed: a hover picture, not a window
	f:SetSize(200, 240)
	f:SetFrameStrata("TOOLTIP")
	f:SetClampedToScreen(true)
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	f:SetBackdropColor(0.04, 0.04, 0.06, 0.95)
	f:SetBackdropBorderColor(0.6, 0.5, 0.2, 0.9)
	f.m = CreateFrame("PlayerModel", nil, f)
	f.m:SetPoint("TOPLEFT", 6, -6)
	f.m:SetPoint("BOTTOMRIGHT", -6, 24)
	f.m:SetScript("OnUpdate", function(self, elapsed)
		self._facing = ((self._facing or 0.45) + elapsed * 0.6) % (2 * math.pi)
		if self.SetFacing then
			pcall(self.SetFacing, self, self._facing)
		end
	end)
	f.name = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.name:SetPoint("BOTTOMLEFT", 6, 6)
	f.name:SetPoint("BOTTOMRIGHT", -6, 6)
	f.name:SetJustifyH("CENTER")
	f:Hide()
	modelFrame = f
	return f
end

local function HideModel()
	modelToken = modelToken + 1
	if modelFrame then
		modelFrame:Hide()
	end
end

local function ShowModel(b)
	local npc = b and b.npc
	if not (npc and win and win:IsShown()) then
		HideModel()
		return
	end
	local f = ModelFrame()
	if not f.m.SetCreature then
		return
	end
	modelToken = modelToken + 1
	local token = modelToken
	ns.ForeverStyle.Beside(f, win)
	f.name:SetText(BossName(b))
	local function apply()
		f.m:ClearModel()
		f.m:SetCreature(npc)
		if f.m.SetPortraitZoom then
			f.m:SetPortraitZoom(0) -- the whole figure
		end
		if f.m.SetCamDistanceScale then
			f.m:SetCamDistanceScale(1.0)
		end
		if f.m.SetPosition then
			f.m:SetPosition(0, 0, 0)
		end
	end
	if not pcall(apply) then
		f:Hide()
		return
	end
	f:Show()
	if not (C_Timer and C_Timer.After) then
		return
	end
	-- Models load async: once more, then hide the frame if nothing loaded.
	C_Timer.After(0.2, function()
		if token == modelToken and f:IsShown() then
			pcall(apply)
		end
	end)
	C_Timer.After(1.5, function()
		if token ~= modelToken or not f.m.GetModelFileID then
			return
		end
		local ok, fid = pcall(f.m.GetModelFileID, f.m)
		if ok and (fid == nil or fid == 0) then
			f:Hide()
		end
	end)
end

-- The game's own item tooltip on a loot row; shift-click puts the link in chat, as on any item in the game.
local function LootEnter(self)
	if not (GameTooltip and self.item) then
		return
	end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	pcall(GameTooltip.SetHyperlink, GameTooltip, "item:" .. self.item)
	GameTooltip:Show()
end

local function LootLeave()
	if GameTooltip then
		GameTooltip:Hide()
	end
end

-- The game's own handler, like RaidShoppingList.lua:520 (shift = chat link, ctrl = dressing room); ChatEdit_InsertLink
-- only as a fallback (a deprecation alias in 12.1, same note there).
local function LootClick(self)
	if not (self.item and IsModifierKeyDown and IsModifierKeyDown()) then
		return
	end
	local info = (C_Item and C_Item.GetItemInfo) or GetItemInfo
	local ok, _, link = pcall(info, self.item)
	if not (ok and type(link) == "string") then
		return
	end
	if HandleModifiedItemClick and HandleModifiedItemClick(link) then
		return
	end
	if IsModifiedClick and IsModifiedClick("CHATLINK") and ChatEdit_InsertLink then
		pcall(ChatEdit_InsertLink, link)
	end
end

--- One reusable row per loot line, under the body text (so the mouse finds it inside the ScrollFrame).
local function LootRow(f, i)
	f.lootRows = f.lootRows or {}
	local r = f.lootRows[i]
	if r then
		return r
	end
	r = CreateFrame("Button", nil, f.child)
	f._mhNewFs = true -- Fill skins and measures again (a string made after the window opened has no skin font yet)
	r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	r.text:SetPoint("TOPLEFT", 0, 0)
	r.text:SetJustifyH("LEFT")
	r.text:SetJustifyV("TOP")
	local hl = r:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.08)
	r.hl = hl
	r:SetScript("OnEnter", LootEnter)
	r:SetScript("OnLeave", LootLeave)
	r:SetScript("OnClick", LootClick)
	f.lootRows[i] = r
	return r
end

local Fill

-- 20 Dec 2026 (Sparring 20-12, Rob's screenshot of Scarlet Monastery: "onoverzichtelijk"): how each kind of block of
-- ns.ForeverDungeonGuideText is drawn. x = indent, gap = space above, role/size = the kit's font, color = a theme colour
-- (S.T()); a colour code inside the text still wins (a killed boss is grey, your target green). Rest: a wing gets a
-- rule under it, a tip a thin gold bar beside it, a line a bullet with a hanging indent, a warning an orange "!".
local BLOCK_STYLE = {
	text = { x = 0, gap = 0, role = "text", size = 12, color = "text" },
	wing = { x = 0, gap = 16, role = "head2", size = 16, color = "label", rule = true },
	section = { x = 0, gap = 16, role = "head2", size = 16, color = "label", rule = true },
	boss = { x = 0, gap = 12, role = "head2", size = 14, color = "gold" },
	line = { x = 20, gap = 2, role = "text", size = 12, color = "text", bullet = "•", bulletColor = "dim" },
	warn = { x = 20, gap = 2, role = "textB", size = 12, color = "label", bullet = "!" },
	tip = { x = 20, gap = 5, role = "text", size = 12, color = "text", bar = true },
	note = { x = 20, gap = 2, role = "text", size = 11, color = "dim" },
	-- Role tips (v2): yours bigger with the gold bar; "Tips for the other roles" small and clickable; the others small.
	rolemine = { x = 20, gap = 6, role = "textB", size = 13, color = "text", bar = true },
	rolemore = { x = 20, gap = 4, role = "text", size = 11, color = "dim" },
	roleother = { x = 32, gap = 2, role = "text", size = 11, color = "dim" },
	loothead = { x = 20, gap = 6, role = "head2", size = 12, color = "dim" },
	loot = { x = 30, gap = 2 },
	foot = { x = 0, gap = 12, role = "text", size = 11, color = "dim" },
}

-- 19 Nov 2026 (Rob: "Excavation Site Wetlands, dat die niet helemaal erin past"; after the first fix, 2cc98f6: "staat nog
-- steeds buiten zijn grenzen"). Why that fix did nothing (GEMETEN in the code): it measured at Build, and the Forever
-- skin (ForeverStyle.lua SkinButton) sets its own, larger font on every button AFTER that, on show; a disabled button
-- (the chosen dungeon) swaps fonts too. So: measure every time the list is filled and once more after the skin's late
-- pass, and shrink with S.Font (RefreshFonts then keeps the small size). Still too wide at the smallest size: two lines.
local LABEL_ROOM = LEFT_W - 4 - 12
local LABEL_MIN = 8
local function FitLabel(b)
	local fs = b and b.GetFontString and b:GetFontString()
	if not fs then
		return
	end
	fs:SetWidth(0) -- measure the whole name, not a width set last time
	fs:SetWordWrap(false)
	local file, size, flags = fs:GetFont()
	size = math.floor((size or 12) + 0.5)
	local w = fs:GetStringWidth() or 0
	b._mhLabelW = w
	if w <= LABEL_ROOM then
		return
	end
	while size > LABEL_MIN and (fs:GetStringWidth() or 0) > LABEL_ROOM do
		size = size - 1
		if S and S.Font and file then
			S.Font(fs, file, size, "Fonts\\FRIZQT__.TTF", flags)
		elseif file then
			fs:SetFont(file, size, flags or "")
		end
	end
	b._mhLabelSize = size
	fs:SetWidth(LABEL_ROOM)
	if (fs:GetStringWidth() or 0) > LABEL_ROOM then
		fs:SetWordWrap(true)
		if fs.SetMaxLines then
			fs:SetMaxLines(2)
		end
	end
end

local function FitLabels(f)
	for _, b in ipairs(f and f.btns or {}) do
		FitLabel(b)
	end
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverDungeonGuide", UIParent, "BackdropTemplate")
	f:SetSize(W, H)
	f:SetPoint("CENTER", 0, 40)
	f:SetFrameStrata("DIALOG")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", 20, -16)
	f.title:SetText(ns:L("FDG_TITLE"))
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	-- The dungeon list scrolls: 9 dungeons fitted, step 2 brings ~28 (18 Nov 2026). Room for 13 rows of 28 px.
	f.btns = {}
	local order = Order()
	-- 20 Dec 2026 (Sparring 20-12 point 6: grey squares between the columns and on the right = the up/down buttons of
	-- Blizzard's UIPanelScrollFrameTemplate, which the Forever skin does not draw): both columns are now a card with the
	-- kit's own slim scroll bar (S.Scroll: a thin thumb only while it scrolls, a fade + "scroll for more" at the bottom).
	local listCard = S.Card(f)
	listCard:SetPoint("TOPLEFT", 14, -46)
	listCard:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 14, 36)
	listCard:SetWidth(LEFT_W + 22)
	local list, listChild = S.Scroll(listCard, 6, 6, 28)
	f.list = list
	-- y of each row; the raids (11 Dec 2026) get a header "Raids" of one row above the first one.
	local y = 0
	for i, d in ipairs(order) do
		if d.raid and not f.raidHead then
			f.raidHead = listChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
			f.raidHead:SetPoint("TOPLEFT", 4, -(y + 6))
			f.raidHead:SetText(ns:L("FDG_RAIDS_HEAD"))
			y = y + 28
		end
		local b = CreateFrame("Button", nil, listChild, "UIPanelButtonTemplate")
		b:SetSize(LEFT_W - 4, 24)
		b:SetPoint("TOPLEFT", 0, -y)
		b.top = y
		y = y + 28
		b.map = d.map
		b:SetText(DungeonName(d))
		-- Long names: FitLabel (after the Forever skin, which sets its own larger font on every button), see below.
		b:SetScript("OnClick", function(self)
			selected = self.map
			Fill()
		end)
		f.btns[i] = b
	end
	listChild:SetSize(LEFT_W, math.max(10, y))
	f.listH = y
	list:HookScript("OnShow", list.UpdateThumb)
	-- The page: the dungeon's name above a card; the text scrolls INSIDE the card (point 1: the text slid up behind the
	-- name; now the card's edge is the line it stops at, and a fade at the top shows there is more above).
	local rx = 14 + LEFT_W + 22 + 10
	f.head = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.head:SetPoint("TOPLEFT", rx + 2, -52)
	f.head:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.head:SetJustifyH("LEFT")
	local card = S.Card(f)
	card:SetPoint("TOPLEFT", rx, -74)
	card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -14, 36)
	-- v2: the wing tabs sit between the dungeon's name and the card; Fill moves the card down when there are tabs.
	f.card, f.rx = card, rx
	f.tabBtns = {}
	local scroll, child = S.Scroll(card, 8, 8, 40)
	-- The fade at the top, the mirror of S.Scroll's fade at the bottom: shown while you have scrolled down.
	local topHost = CreateFrame("Frame", nil, card)
	topHost:SetAllPoints(scroll)
	topHost:SetFrameLevel(scroll:GetFrameLevel() + 10)
	local topFade = topHost:CreateTexture(nil, "OVERLAY", nil, 7)
	topFade:SetTexture("Interface\\Buttons\\WHITE8X8")
	topFade:SetPoint("TOPLEFT", scroll, "TOPLEFT", 0, 0)
	topFade:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", 0, 0)
	topFade:SetHeight(18)
	local tc = S.T().card
	if topFade.SetGradient and CreateColor then
		topFade:SetGradient("VERTICAL", CreateColor(tc[1], tc[2], tc[3], 0), CreateColor(tc[1], tc[2], tc[3], 1))
	else
		topFade:SetVertexColor(tc[1], tc[2], tc[3], 0.7)
	end
	topFade:Hide()
	local function UpdateScroll()
		scroll.UpdateThumb()
		topFade:SetShown((scroll:GetVerticalScroll() or 0) > 1)
	end
	f.UpdateScroll = UpdateScroll
	scroll:HookScript("OnMouseWheel", UpdateScroll)
	scroll:HookScript("OnVerticalScroll", UpdateScroll)
	scroll:HookScript("OnScrollRangeChanged", UpdateScroll)
	child:SetSize(W - rx - 36, 10)
	f.body = child:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	f.body:SetPoint("TOPLEFT", 0, 0)
	f.body:SetWidth(W - rx - 40)
	f.body:SetJustifyH("LEFT")
	f.body:SetJustifyV("TOP")
	if f.body.SetSpacing then
		f.body:SetSpacing(3)
	end
	f.scroll, f.child = scroll, child
	f.hint = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.hint:SetPoint("BOTTOMLEFT", 20, 16)
	f.hint:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.hint:SetJustifyH("LEFT")
	f.listCard = listCard
	f:SetScript("OnShow", function()
		Fill()
	end)
	f:HookScript("OnHide", HideModel) -- the boss model never stays behind on its own
	if S and S.SkinOnShow then
		S.SkinOnShow(f)
	end
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	else
		tinsert(UISpecialFrames, f:GetName())
	end
	f:Hide()
	win = f
	return f
end

Fill = function()
	local f = win
	if not (f and f:IsShown()) then
		return
	end
	local order, range = Order()
	if not selected or not Data()[selected] then
		local here = ns.ForeverCurrentDungeonMap and ns.ForeverCurrentDungeonMap()
		selected = (here and Data()[here] and here) or (order[1] and order[1].map)
	end
	if (focusBoss or focusItem) and focusMap ~= selected then
		focusBoss, focusMap, focusItem = nil, nil, nil -- another dungeon was chosen: the search mark is done
		focusPending = false
	end
	local focusY
	for i, b in ipairs(f.btns) do
		-- 20 Dec 2026 (Sparring 20-12 point 5): the chosen dungeon was a DISABLED button, which the skin draws like any
		-- other; now every button stays clickable and the chosen one gets the kit's gold mark (S.SetMarked).
		b:SetEnabled(true)
		if S and S.SetMarked then
			S.SetMarked(b, b.map == selected)
		end
		-- Opened on a dungeon further down (its row's button, or you are inside it): scroll the list so it shows. Only
		-- when the choice changed (Fable C2: every item/target event refills, and would pull the list back while you
		-- scroll); marked done only once the scroll range is known (keeps the second Fill at first opening useful).
		if b.map == selected and f.list and f.scrolledFor ~= selected then
			local top, view = b.top or (i - 1) * 28, f.list:GetHeight() or 0
			local range = f.list:GetVerticalScrollRange() or 0
			if view > 0 and (range > 0 or (f.listH or #f.btns * 28) <= view) then
				local cur = f.list:GetVerticalScroll() or 0
				if top < cur or top + 28 > cur + view then
					f.list:SetVerticalScroll(math.max(0, math.min(top, range)))
				end
				if f.list.UpdateThumb then
					f.list.UpdateThumb()
				end
				f.scrolledFor = selected
			end
		end
	end
	FitLabels(f) -- after SetEnabled above: a disabled button swaps its font
	local d
	for _, x in ipairs(order) do
		if x.map == selected then
			d = x
		end
	end
	local r = d and range[d.map]
	local lo, hi = d and (r and r.min or d.min) or 0, d and (r and r.max or d.max) or 0
	-- One level (the raids: 60) shows once, not "60-60" (11 Dec 2026).
	f.head:SetText(d and ("%s  |cff9d9d9d%s|r"):format(DungeonName(d), lo == hi and tostring(lo) or (lo .. "-" .. hi)) or "")
	-- Another dungeon: its text starts at the top (Fable C3; it kept the old scroll position).
	if f.shownMap ~= selected then
		f.shownMap = selected
		f.scroll:SetVerticalScroll(0)
	end
	local text, blocks = ns:L("FDG_NONE"), nil
	if selected then
		local t, _, _, b = ns.ForeverDungeonGuideText(selected, true)
		text, blocks = t, b
	end
	--------------------------------------------------------------------------------------------------------------------
	-- v2 (20 Dec 2026, Rob via Sparring 20-12: "en de boss window volg ik je advies"): one TAB per wing instead of one
	-- long page, and every boss a CARD that folds open and shut. Open by itself: the boss you target, the boss (or item)
	-- a search opened the guide on; otherwise the first boss of the tab. A click on a boss's name opens or shuts it, and
	-- that choice wins for the rest of the session.
	--------------------------------------------------------------------------------------------------------------------
	f.partFor, f.openSet = f.partFor or {}, f.openSet or {}
	local partsList, autoOpen = {}, {}
	for _, blk in ipairs(blocks or {}) do
		if blk.kind == "wing" then
			partsList[#partsList + 1] = { key = blk.partKey, label = blk.text }
		elseif blk.kind == "boss" and blk.boss and (IsBoss(blk.boss, targetNpc) or blk.boss == focusBoss) then
			autoOpen[blk.boss] = true
		elseif blk.kind == "loot" and focusItem and blk.item == focusItem and blk.owner then
			autoOpen[blk.owner] = true
		end
	end
	local activePart
	if #partsList > 0 then
		-- A new target or search hit in another wing moves the tab there, once (afterwards your own tab choice holds).
		for b in pairs(autoOpen) do
			if b.part then
				local key = tostring(selected) .. ":" .. tostring(b.part) .. ":" .. tostring(b.npc)
				if f.autoTabKey ~= key then
					f.autoTabKey = key
					f.partFor[selected] = b.part
				end
				break
			end
		end
		activePart = f.partFor[selected]
		local known = false
		for _, p in ipairs(partsList) do
			known = known or p.key == activePart
		end
		if not known then
			activePart = partsList[1].key
			f.partFor[selected] = activePart
		end
	end
	-- 23 Dec 2026: with Twinmap loaded and our "Next boss" panel not added yet, the foot also says how to add it. The two
	-- cards make room for the extra line(s).
	local twin = ns.ForeverTwinmapPanelHint and ns.ForeverTwinmapPanelHint()
	f.hint:SetText(ns:L("FDG_HINT") .. (twin and ("\n" .. twin) or ""))
	local foot = twin and math.max(36, 16 + math.ceil(f.hint:GetStringHeight() or 0) + 6) or 36
	f.listCard:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 14, foot)
	-- The tab row (S.Button of the Forever kit), between the dungeon's name and the card.
	local TAB_H = 28
	f.card:ClearAllPoints()
	f.card:SetPoint("TOPLEFT", f, "TOPLEFT", f.rx, -74 - ((#partsList > 0) and TAB_H or 0))
	f.card:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -14, foot)
	if #partsList > 0 then
		local room = (f:GetWidth() or W) - f.rx - 14
		local bw = math.min(130, math.floor((room - (#partsList - 1) * 4) / #partsList))
		for i, p in ipairs(partsList) do
			local b = f.tabBtns[i]
			if not b then
				b = S.Button(f, bw)
				b:SetScript("OnClick", function(self)
					f.partFor[selected] = self.partKey
					f.scroll:SetVerticalScroll(0)
					Fill()
				end)
				f.tabBtns[i] = b
			end
			b:SetWidth(bw)
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", f, "TOPLEFT", f.rx + (i - 1) * (bw + 4), -74)
			b.partKey = p.key
			b:SetLabel(p.label)
			b:SetActive(p.key == activePart)
			b:Show()
		end
	end
	for i = #partsList + 1, #f.tabBtns do
		f.tabBtns[i]:Hide()
	end
	--------------------------------------------------------------------------------------------------------------------
	-- 21 Dec 2026 (Rob, 20 Dec via Sparring: "ik wil het graag ook dynamisch kunnen veranderen van rol, bij what 2 press
	-- kan ik al de rol kiezen."): role buttons on the line of the dungeon's name, right side. Only on a page with role
	-- tips, only for a class with 2+ roles, and only while the role buttons of What to press are on (same switch, same
	-- choice: ns.ForeverGuideRoleClick in ForeverHowToPlay.lua). The role shown now = the active button; picked by you =
	-- also the gold mark (as the chosen dungeon in the list). Text buttons with the client's role words: icons per role
	-- are not measured for every class (What to press has them per spec, and not for the Warrior).
	--------------------------------------------------------------------------------------------------------------------
	f.roleBtns = f.roleBtns or {}
	local nR = 0
	local hasRoleTips = false
	for _, blk in ipairs(blocks or {}) do
		hasRoleTips = hasRoleTips or blk.kind == "rolemine" or blk.kind == "rolemore"
	end
	local classRoles = ns.ForeverGuideClassRoles and ns.ForeverGuideClassRoles() or {}
	local buttonsOn = ns.IsForeverOrderRoleButtonsOn and ns.IsForeverOrderRoleButtonsOn()
	f.roleWhy = (not hasRoleTips and "this page has no role tips") or (#classRoles < 2 and "your class has one role")
		or (not buttonsOn and "role buttons off (Quiet helpers)") or "shown"
	if hasRoleTips and #classRoles >= 2 and buttonsOn then
		local shownRole, why = MyRole()
		local picked = ns.ForeverGuidePickedRole and ns.ForeverGuidePickedRole()
		local bw = 72
		for j = #classRoles, 1, -1 do
			local role = classRoles[j]
			nR = nR + 1
			local b = f.roleBtns[nR]
			if not b then
				b = S.Button(f, bw)
				b:SetHeight(20)
				b:SetScript("OnClick", function(self)
					if ns.ForeverGuideRoleClick then
						ns.ForeverGuideRoleClick(self.role)
					end
				end)
				b:HookScript("OnEnter", function(self)
					if GameTooltip then
						GameTooltip:SetOwner(self, "ANCHOR_TOP")
						GameTooltip:SetText(self.tipTitle or "", 1, 0.82, 0, 1, true)
						GameTooltip:AddLine(self.tipBody or "", 1, 1, 1, true)
						GameTooltip:Show()
					end
				end)
				b:HookScript("OnLeave", function()
					if GameTooltip then
						GameTooltip:Hide()
					end
				end)
				f.roleBtns[nR] = b
			end
			b.role = role
			b:ClearAllPoints()
			b:SetPoint("TOPRIGHT", f, "TOPRIGHT", -14 - (nR - 1) * (bw + 4), -48)
			b:SetLabel(RoleWord(role))
			b:SetActive(role == shownRole)
			if S.SetMarked then
				S.SetMarked(b, role == picked)
			end
			b.tipTitle = RoleWord(role)
			b.tipBody = ns:L(role ~= shownRole and "FDG_ROLE_BTN_PICK" or (picked and "FDG_ROLE_BTN_MINE"
				or "FDG_ROLE_BTN_AUTO")) .. "\n\n" .. ns:L("FDG_ROLE_BTN_SHARED")
			b:Show()
		end
		f.roleWhy = "shown; role " .. tostring(shownRole) .. " — " .. tostring(why)
	end
	for j = nR + 1, #f.roleBtns do
		f.roleBtns[j]:Hide()
	end
	-- the dungeon's name stops before the buttons
	f.head:SetPoint("RIGHT", f, "RIGHT", -24 - (nR > 0 and nR * 76 or 0), 0)
	local function IsOpen(b)
		if f.openSet[b] ~= nil then
			return f.openSet[b]
		end
		return autoOpen[b] and true or false
	end
	-- Nothing open in this tab (no target, no search hit, no choice of yours): the first boss of the tab opens.
	local firstBoss, anyOpen = nil, false
	for _, blk in ipairs(blocks or {}) do
		if blk.kind == "boss" and (not activePart or blk.part == activePart) then
			firstBoss = firstBoss or blk.boss
			anyOpen = anyOpen or IsOpen(blk.boss)
		end
	end
	if firstBoss and not anyOpen and f.openSet[firstBoss] == nil then
		autoOpen[firstBoss] = true
	end
	-- The blocks on screen: this tab only (blocks without a wing show on every tab), no wing headers (the tabs replace
	-- them), and the lines of a shut card left out.
	if blocks then
		local shown = {}
		f.rolesOpen = f.rolesOpen or {}
		for _, blk in ipairs(blocks) do
			local inTab = not (activePart and blk.part and blk.part ~= activePart)
			local folded = (blk.owner and not IsOpen(blk.owner)) or (blk.roleOf and not f.rolesOpen[blk.roleOf])
			if blk.kind == "rolemore" then
				blk.text = (f.rolesOpen[blk.roleBoss] and "|TInterface\\Buttons\\UI-MinusButton-Up:12:12:0:-1|t "
					or "|TInterface\\Buttons\\UI-PlusButton-Up:12:12:0:-1|t ") .. blk.text
			end
			if inTab and not folded and not (activePart and blk.kind == "wing") then
				if blk.kind == "boss" then
					local open = IsOpen(blk.boss)
					blk.text = (open and "|TInterface\\Buttons\\UI-MinusButton-Up:14:14:0:-1|t "
						or "|TInterface\\Buttons\\UI-PlusButton-Up:14:14:0:-1|t ") .. blk.text
					blk.open = open
				end
				shown[#shown + 1] = blk
			end
		end
		blocks = shown
	end
	local cw = f.child:GetWidth() or 0
	local width = (cw > 40) and (cw - 6) or f.body:GetWidth() or (W - 200)
	local y = 0
	-- The card behind each boss (from its name to its last line): a faint panel with a gold edge on the left.
	f.bossBg = f.bossBg or {}
	local nCard, cardTop = 0, nil
	local function CloseCard(bottom)
		if not cardTop then
			return
		end
		nCard = nCard + 1
		local c = f.bossBg[nCard]
		if not c then
			c = { bg = f.child:CreateTexture(nil, "BACKGROUND"), edge = f.child:CreateTexture(nil, "BORDER") }
			f.bossBg[nCard] = c
		end
		local tc = (S and S.T and S.T().gold) or { 0.86, 0.71, 0.42 }
		c.bg:SetColorTexture(1, 1, 1, 0.035)
		c.edge:SetColorTexture(tc[1], tc[2], tc[3], 0.55)
		c.bg:ClearAllPoints()
		c.bg:SetPoint("TOPLEFT", f.child, "TOPLEFT", -2, -(cardTop - 4))
		c.bg:SetSize(width + 4, math.max(10, bottom - cardTop + 8))
		c.edge:ClearAllPoints()
		c.edge:SetPoint("TOPLEFT", c.bg, "TOPLEFT", 0, 0)
		c.edge:SetSize(2, math.max(10, bottom - cardTop + 8))
		c.bg:Show()
		c.edge:Show()
		cardTop = nil
	end
	-- 19 Nov 2026: the text as blocks, one font string each; a boss name is a block of its own with a hover area that
	-- shows his 3D model beside the guide (ShowModel). Without blocks (no guide for this map): the one body text.
	-- 20 Dec 2026 (Sparring 20-12 points 2-4): each block is drawn by its kind (BLOCK_STYLE): indent, space above, font,
	-- a bullet, a rule under a wing, a bar beside a tip; loot rows stand under their boss. Fonts are set here (the
	-- kit's S.Font), so the skin's one-time pass does not freeze a pooled string at the size of its first kind.
	f.blockFs, f.blockHot = f.blockFs or {}, f.blockHot or {}
	f.blockBul, f.blockDeco = f.blockBul or {}, f.blockDeco or {}
	local th = S and S.T and S.T()
	local function SetFont(fs, role, size)
		if th and S.Font then
			S.Font(fs, th.fonts[role] or th.fonts.text, size, th.fallback[role] or th.fallback.text)
			fs._mhSkinned = true
		end
	end
	local function Color(fs, c)
		if th and th[c] then
			fs:SetTextColor(th[c][1], th[c][2], th[c][3])
		else
			fs:SetTextColor(1, 1, 1)
		end
	end
	local nb, n, nDeco, prevKind = 0, 0, 0, nil
	local function Deco(kind)
		nDeco = nDeco + 1
		local t = f.blockDeco[nDeco]
		if not t then
			t = f.child:CreateTexture(nil, "ARTWORK")
			f.blockDeco[nDeco] = t
		end
		t:ClearAllPoints()
		local c = th and (kind == "rule" and th.edge or th.gold) or { 0.8, 0.6, 0.3 }
		t:SetColorTexture(c[1], c[2], c[3], kind == "rule" and 0.9 or 0.7)
		t:Show()
		return t
	end
	if blocks then
		f.body:SetText("")
		for _, blk in ipairs(blocks) do
			local st = BLOCK_STYLE[blk.kind] or BLOCK_STYLE.text
			-- A boss card ends where the next boss starts, or where a line of no boss starts (the foot).
			if blk.kind == "boss" or (blk.kind ~= "boss" and not blk.owner and cardTop) then
				CloseCard(y)
			end
			local gap = st.gap
			if not prevKind then
				gap = 0
			elseif blk.kind == "boss" and prevKind == "wing" then
				gap = 6
			end
			y = y + gap
			if blk.kind == "boss" then
				cardTop = y
			end
			local x = st.x
			if blk.kind == "loot" then
				-- One Button per item, so the game's own item tooltip shows on hover (19 Nov 2026); line 2 smaller, grey.
				n = n + 1
				local r = LootRow(f, n)
				r.item = blk.item
				r:EnableMouse(true)
				r.hl:Show()
				SetFont(r.text, "text", 12)
				Color(r.text, "text")
				r.text:SetWidth(width - x)
				if focusItem and blk.item == focusItem then
					focusY = y
					r.text:SetText("|cff66ccff>|r " .. blk.text) -- the item a search hit opened the guide on
				else
					r.text:SetText(blk.text)
				end
				local h = math.max(14, r.text:GetStringHeight() or 14)
				if not r.sub then
					r.sub = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
					r.sub:SetJustifyH("LEFT")
					r.sub:SetJustifyV("TOP")
				end
				if blk.sub then
					SetFont(r.sub, "text", 11)
					Color(r.sub, "dim")
					r.sub:ClearAllPoints()
					r.sub:SetPoint("TOPLEFT", r.text, "BOTTOMLEFT", 10, -1)
					r.sub:SetWidth(width - x - 10)
					r.sub:SetText(blk.sub)
					r.sub:Show()
					h = h + 1 + math.max(10, r.sub:GetStringHeight() or 10)
				else
					r.sub:SetText("")
					r.sub:Hide()
				end
				r:ClearAllPoints()
				r:SetPoint("TOPLEFT", f.child, "TOPLEFT", x, -y)
				r:SetSize(width - x, h)
				r:Show()
				y = y + h
			else
				nb = nb + 1
				local i = nb
				local fs = f.blockFs[i]
				if not fs then
					fs = f.child:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
					fs:SetJustifyH("LEFT")
					fs:SetJustifyV("TOP")
					f.blockFs[i] = fs
				end
				SetFont(fs, st.role, st.size)
				Color(fs, st.color)
				if fs.SetSpacing then
					fs:SetSpacing(st.spacing or 2)
				end
				fs:SetWidth(width - x)
				fs:ClearAllPoints()
				fs:SetPoint("TOPLEFT", f.child, "TOPLEFT", x, -y)
				fs:SetText(blk.text)
				fs:Show()
				local h = math.max(12, fs:GetStringHeight() or 12)
				-- The bullet in front of a line (a hanging indent: a wrapped line starts under the text, not the bullet).
				local bul = f.blockBul[i]
				if st.bullet then
					if not bul then
						bul = f.child:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
						bul:SetJustifyH("LEFT")
						f.blockBul[i] = bul
					end
					SetFont(bul, "textB", st.size)
					Color(bul, st.bulletColor or st.color)
					bul:ClearAllPoints()
					bul:SetPoint("TOPLEFT", f.child, "TOPLEFT", x - 11, -y)
					bul:SetText(st.bullet)
					bul:Show()
				elseif bul then
					bul:Hide()
				end
				if st.rule then
					local t = Deco("rule")
					t:SetPoint("TOPLEFT", f.child, "TOPLEFT", 0, -(y + h + 3))
					t:SetSize(width, 1)
					h = h + 6
				elseif st.bar then
					local t = Deco("bar")
					t:SetPoint("TOPLEFT", f.child, "TOPLEFT", x - 9, -y + 1)
					t:SetSize(2, h)
				end
				if focusBoss and blk.boss == focusBoss then
					focusY = y
				end
				local hot = f.blockHot[i]
				if blk.boss or blk.roleBoss then
					-- v2: the whole name row is the card's handle: a click opens or shuts the card; the mouse on it still
					-- shows the 3D model beside the guide (when the boss has an npc id).
					if not hot then
						hot = CreateFrame("Button", nil, f.child)
						hot:EnableMouse(true)
						hot:RegisterForClicks("LeftButtonUp")
						hot:SetScript("OnEnter", function(self)
							if self.boss and self.boss.npc then
								ShowModel(self.boss)
							end
						end)
						hot:SetScript("OnLeave", HideModel)
						hot:SetScript("OnClick", function(self)
							if self.roleBoss then
								f.rolesOpen[self.roleBoss] = not f.rolesOpen[self.roleBoss]
								Fill()
							elseif self.boss then
								f.openSet[self.boss] = not self.open
								Fill()
							end
						end)
						local hl = hot:CreateTexture(nil, "HIGHLIGHT")
						hl:SetAllPoints()
						hl:SetColorTexture(1, 1, 1, 0.06)
						f.blockHot[i] = hot
					end
					hot.boss, hot.open, hot.roleBoss = blk.boss, blk.open, blk.roleBoss
					hot:ClearAllPoints()
					hot:SetPoint("TOPLEFT", fs, "TOPLEFT")
					hot:SetSize(math.max(20, width - x), h)
					hot:Show()
				elseif hot then
					hot:Hide()
					hot.boss = nil
				end
				y = y + h
			end
			prevKind = blk.kind
		end
		CloseCard(y)
		y = y + 4
	else
		f.body:SetText(text)
		y = (f.body:GetStringHeight() or 0) + 3
	end
	for i = nCard + 1, #f.bossBg do
		f.bossBg[i].bg:Hide()
		f.bossBg[i].edge:Hide()
	end
	for i = nb + 1, #f.blockFs do
		f.blockFs[i]:Hide()
		if f.blockHot[i] then
			f.blockHot[i]:Hide()
		end
		if f.blockBul[i] then
			f.blockBul[i]:Hide()
		end
	end
	for i = nDeco + 1, #f.blockDeco do
		f.blockDeco[i]:Hide()
	end
	for i = n + 1, #(f.lootRows or {}) do
		f.lootRows[i]:Hide()
	end
	f.child:SetHeight(math.max(10, y + 10))
	-- The slim bar and the fades follow the new height (the range is only known after the next layout pass: again then).
	if f.UpdateScroll then
		f.UpdateScroll()
		if C_Timer and C_Timer.After then
			C_Timer.After(0, f.UpdateScroll)
		end
	end
	local now = GetTime and GetTime() or 0
	if focusPending and now > focusDeadline then
		focusPending = false
	end
	if focusY and focusPending then
		local range = f.scroll:GetVerticalScrollRange() or 0
		local view = f.scroll:GetHeight() or 0
		f.scroll:SetVerticalScroll(math.max(0, math.min(focusY - 6, range)))
		-- Known = there is a range, or everything fits in view (then there is nothing to scroll).
		if (range > 0 or (view > 0 and y + 10 <= view)) and now - focusSince >= 0.2 then
			focusPending = false
		end
	end
	-- New text strings this fill (another dungeon, more blocks or loot rows): give them the Forever skin font now and lay
	-- out once more, so heights are measured in the font that is drawn (Rob's screenshot, 19 Nov 2026: long loot lines on
	-- two rows). The skin skips strings it already did; the flag stops a loop.
	if f._mhNewFs and not f._mhRefill and S and S.SkinWindow and f:IsShown() then
		f._mhNewFs = nil
		f._mhRefill = true
		S.SkinWindow(f, f.title)
		Fill()
		f._mhRefill = nil
		return
	end
	f._mhNewFs = nil
	-- An item name was not loaded yet: try again every 0.5 s, at most 10 times, while the window is open.
	if missingItem and not f.nameTicker and C_Timer and C_Timer.NewTicker then
		local tries, ticker = 0, nil
		ticker = C_Timer.NewTicker(0.5, function()
			tries = tries + 1
			if not f:IsShown() or tries >= 10 then
				ticker:Cancel()
				f.nameTicker = nil
				return
			end
			Fill()
			if not missingItem then
				ticker:Cancel()
				f.nameTicker = nil
			end
		end)
		f.nameTicker = ticker
	end
end

--- Refill an open window (an item's data arrived).
function ns.ForeverDungeonGuideRefresh()
	if win and win:IsShown() then
		Fill()
	end
	-- 21 Dec 2026: the small boss card shows a role line and role buttons too
	if ns.ForeverBossCardRefresh then
		ns.ForeverBossCardRefresh()
	end
end

--- Every boss of the guide (dungeons and raids), for the search bar (ForeverOverview.lua SearchRows).
--- @return { { name, map, place = the dungeon/raid name, raid = true|nil, boss = the data table } }
function ns.ForeverGuideBosses()
	local out = {}
	for _, d in ipairs((Order())) do
		local g = Data()[d.map]
		local place = DungeonName(d)
		for _, b in ipairs(g and g.bosses or {}) do
			local name = BossName(b)
			if type(name) == "string" and name ~= "" then
				out[#out + 1] = { name = name, map = d.map, place = place, raid = g.raid and true or nil, boss = b,
					english = b.name }
			end
		end
	end
	return out
end

--- The items the guide names (its "worth knowing" list), by the client's item name; an item whose name the client has
--- not loaded yet is asked for and left out this time. @return { { name, map, place, item } }
function ns.ForeverGuideLoot()
	local out = {}
	for _, d in ipairs((Order())) do
		local g = Data()[d.map]
		local place = DungeonName(d)
		for _, l in ipairs(g and g.loot or {}) do
			local name = l.item and ItemName(l.item)
			if name then
				out[#out + 1] = { name = name, map = d.map, place = place, item = l.item }
			end
		end
	end
	return out
end

--- Every dungeon and raid that has a guide page: { name, map, raid }.
function ns.ForeverGuidePlaces()
	local out = {}
	for _, d in ipairs((Order())) do
		out[#out + 1] = { name = DungeonName(d), map = d.map, raid = Data()[d.map].raid and true or nil, english = d.name }
	end
	return out
end

--- Open the guide, on `map` when given (a dungeon row's button), else on where you are. `boss` (a table from
--- ns.ForeverGuideBosses) = mark him and scroll to him (a search hit, 11 Dec 2026). `item` (an item id from
--- ns.ForeverGuideLoot) = the same for that loot row (12 Dec 2026).
function ns.ShowForeverDungeonGuide(map, boss, item)
	local f = Build()
	if map and Data()[map] then
		selected = map
		if boss or item then
			local now = GetTime and GetTime() or 0
			focusBoss, focusMap, focusItem = boss, map, item
			focusPending, focusSince, focusDeadline = true, now, now + 5
		end
	end
	if f:IsShown() and not map then
		f:Hide()
		return
	end
	f:Show()
	Fill()
	-- On the very first opening the list has no scroll range yet (AFGELEID: layout comes a frame later); one more Fill
	-- then scrolls a dungeon low in the list into view.
	if C_Timer and C_Timer.After then
		C_Timer.After(0, Fill)
		-- The skin's late pass (ForeverStyle.lua SkinOnShow: 0.1 s) sets fonts again (RefreshFonts); fill once more after
		-- it, so the list names are fitted and the text heights measured in the drawn font.
		C_Timer.After(0.25, function()
			if win and win:IsShown() then
				Fill()
			end
		end)
	end
end

--- Is there a guide for this instance map? (the overview shows the button only then)
function ns.ForeverDungeonHasGuide(map)
	return map ~= nil and Data()[map] ~= nil
end

-- Targeting a boss of this guide marks him; entering a dungeon selects it. Both only refill an open window.
local function NpcOf(unit)
	if not (UnitGUID and UnitExists and UnitExists(unit)) then
		return nil
	end
	local ok, guid = pcall(UnitGUID, unit)
	if not ok or type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then
		return nil
	end
	local kind, _, _, _, _, id = strsplit("-", guid)
	if kind == "Creature" or kind == "Vehicle" then
		return tonumber(id)
	end
	return nil
end

--------------------------------------------------------------------------------
-- Small boss card (19 Nov 2026). Rob via sparring: "als ik zo meteen een baas aanklik in een dungeon, krijg ik dan
-- hetzelfde scherm te zien? Of ... een kleiner, wat makkelijker scherm ... dit vult best wel weer veel beeld"; "Ja, dat
-- klopt uiteindelijk wel." Inside a dungeon, targeting a boss of this guide shows ONE small card: his name, what he
-- does, the tip. Another target (not a boss of the guide) hides it again. Not while the big guide is open (that one
-- already marks him). A switch in Quiet helpers (players choose; on by default): ns.db.foreverBossCard ~= false.
-- Silence rule: /mh bosses check says whether the card is on and why it did (not) show.
--------------------------------------------------------------------------------
local CARD_W = 300
local card
local cardWhy = "no boss targeted yet"

function ns.IsForeverBossCardOn()
	return not (type(ns.db) == "table" and ns.db.foreverBossCard == false)
end

function ns.SetForeverBossCard(on)
	if type(ns.db) ~= "table" then
		return
	end
	-- Not `(not on) and false or nil`: that is always nil in Lua (lint [29]; the Moving portrait trap of 18 Nov).
	if on then
		ns.db.foreverBossCard = nil
	else
		ns.db.foreverBossCard = false
		if card then
			card:Hide()
		end
	end
end

local cardRole = "no card shown yet" -- for /mh bosses check: which role the card's role line used, and why

--- The lines for one boss, the same as on his part of the big guide.
--- 21 Dec 2026 (Rob via Sparring 21-12, after testing the role tips; Sparring's advice): the card also shows the role
--- tip for YOUR role (MyRole: your pick, else group role, else talents), the same line as in the big guide. Only your
--- role, no "Tips for the other roles", so the card stays small. No role tip for this boss = nothing changes.
--- 23 Dec 2026: BossParts is shared with the "Next boss" panel of Twinmap (ns.ForeverGuideNextInfo); only the card
--- writes cardRole, so the panel does not disturb /mh bosses check.
--- @return { does = { line... }, tip, role, one }, why this role line (or why there is none)
local function BossParts(b, g)
	local p = { does = {} }
	for _, k in ipairs(b.does or {}) do
		p.does[#p.does + 1] = LineText(k)
	end
	p.tip = b.tip and TipLine(b.tip) or nil
	p.one = b.one and ns:L("FDG_ONE_SOURCE") or nil
	if type(b.roles) ~= "table" then
		return p, "this boss has no role tips"
	end
	local my, why = MyRole()
	local mine = b.roles[my] and RoleText(b.roles[my], g)
	if not mine then
		return p, "no " .. tostring(my) .. " tip for this boss — " .. tostring(why)
	end
	p.role = "|cffeeb055" .. RoleWord(my) .. ":|r " .. mine
	return p, tostring(my) .. " — " .. tostring(why)
end

local function BossLines(b, g)
	local p, roleWhy = BossParts(b, g)
	cardRole = roleWhy
	local out = p.does
	if p.tip then
		out[#out + 1] = p.tip
	end
	if p.role then
		out[#out + 1] = p.role
	end
	if p.one then
		out[#out + 1] = "|cff9d9d9d" .. p.one .. "|r"
	end
	return out
end

local function BuildCard()
	if card then
		return card
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverBossCard", UIParent, "BackdropTemplate")
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FDG_CARD_SW" }) end -- right-click: switch this off
	f:SetSize(CARD_W, 120)
	f:SetFrameStrata("MEDIUM")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	local pos = type(ns.db) == "table" and ns.db.foreverBossCardPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -260, -180)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		if type(ns.db) == "table" then
			local p, _, rp, x, y = self:GetPoint(1)
			ns.db.foreverBossCardPos = { p, rp, x, y }
		end
	end)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.title:SetPoint("TOPLEFT", 12, -10)
	f.title:SetPoint("RIGHT", f, "RIGHT", -28, 0)
	f.title:SetJustifyH("LEFT")
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScale(0.8)
	f.body = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.body:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -6)
	f.body:SetWidth(CARD_W - 24)
	f.body:SetJustifyH("LEFT")
	f.body:SetJustifyV("TOP")
	if f.body.SetSpacing then
		f.body:SetSpacing(2)
	end
	f.open = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.open:SetSize(120, 20)
	f.open:SetPoint("BOTTOMRIGHT", -10, 8)
	f.open:SetScript("OnClick", function(self)
		f:Hide()
		-- 21 Dec 2026: opened from a search hit, the button opens the big guide ON that boss (self.boss), as the search
		-- hit itself did before; from a target the boss is already marked there (self.boss = nil).
		ns.ShowForeverDungeonGuide(self.map, self.boss)
	end)
	if S and S.SkinOnShow then
		S.SkinOnShow(f)
	end
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f) -- Shift+scroll = size (the rule for every MH window), Escape closes
	end
	f:Hide()
	card = f
	return f
end

--- Title, lines and role buttons of the card for its current boss (f.curMap, f.curBoss). Also called after a role
--- button click, so the role line changes at once without touching the card's strata or button target.
--- 21 Dec 2026 (Rob via Sparring 21-12: "krijg inderdaad het kleine kaartje, maar ik kan daar geen rol in kiezen"):
--- the same role buttons as the big guide, small, on the row of the "Boss guide" button (bottom-left), so the card does
--- not grow. Same rules: only when this boss has role tips, your class has 2+ roles and the role buttons are on; the
--- same shared choice (ns.ForeverGuideRoleClick: What to press + guide + card); clicked again = automatic.
local function FillCard(f)
	local map, b = f.curMap, f.curBoss
	if not b then
		return
	end
	local head = BossName(b)
	if b.rare then
		head = head .. "  |cff9d9d9d" .. ns:L("FDG_RARE") .. "|r"
	end
	f.title:SetText(head)
	f.body:SetText(table.concat(BossLines(b, Data()[map]), "\n"))
	f.roleBtns = f.roleBtns or {}
	local nR = 0
	local classRoles = ns.ForeverGuideClassRoles and ns.ForeverGuideClassRoles() or {}
	local buttonsOn = ns.IsForeverOrderRoleButtonsOn and ns.IsForeverOrderRoleButtonsOn()
	if type(b.roles) == "table" and #classRoles >= 2 and buttonsOn and S and S.Button then
		local shownRole = MyRole()
		local picked = ns.ForeverGuidePickedRole and ns.ForeverGuidePickedRole()
		local bw, gap = 46, 3
		for _, role in ipairs(classRoles) do
			nR = nR + 1
			local rb = f.roleBtns[nR]
			if not rb then
				rb = S.Button(f, bw)
				rb:SetHeight(18)
				rb:SetScript("OnClick", function(self)
					if ns.ForeverGuideRoleClick then
						ns.ForeverGuideRoleClick(self.role)
					end
					FillCard(f)
				end)
				f.roleBtns[nR] = rb
			end
			rb.role = role
			rb:ClearAllPoints()
			rb:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 10 + (nR - 1) * (bw + gap), 9)
			rb:SetLabel(RoleWord(role))
			rb:SetActive(role == shownRole)
			if S.SetMarked then
				S.SetMarked(rb, role == picked)
			end
			rb:Show()
		end
	end
	for j = nR + 1, #f.roleBtns do
		f.roleBtns[j]:Hide()
	end
	f:SetHeight(10 + (f.title:GetStringHeight() or 14) + 6 + (f.body:GetStringHeight() or 14) + 10 + 20 + 10)
end

--- A role picked elsewhere (big guide, What to press) while the card is up: its role line and buttons follow.
function ns.ForeverBossCardRefresh()
	if card and card:IsShown() then
		FillCard(card)
	end
end

--- Show the card for boss `b` of dungeon `map` (nil = hide it).
local function ShowCard(map, b)
	if not b then
		if card then
			card:Hide()
		end
		return
	end
	local f = BuildCard()
	f.curMap, f.curBoss = map, b
	f.open:SetText(ns:L("FDG_TITLE")) -- the guide's own name: this button opens it
	f.open.map = map
	f.open.boss = nil -- a search hit sets it after this (ns.ShowForeverBossCard)
	f:SetFrameStrata("MEDIUM") -- target card: below the MH windows, as before
	FillCard(f)
	f:Show()
end

--- 21 Dec 2026 (Rob via Sparring 21-12, searching "Taragaman": "eigenlijk verwachte ik een los venster met alleen
--- Taragaman"): a search hit on a BOSS opens his small card (with your role tip), not the big guide. Shown anywhere,
--- also outside a dungeon, because you asked for it; the target rule (CardDecision) stays as it is. The card's button
--- opens the big guide on that boss. Raised to DIALOG: the search sits in the Forever window (DIALOG), and the card's
--- own MEDIUM would put it behind that window (AFGELEID from the strata).
function ns.ShowForeverBossCard(map, boss)
	if not (map and boss and Data()[map]) then
		return false
	end
	ShowCard(map, boss)
	if card then
		card.open.boss = boss
		card:SetFrameStrata("DIALOG")
		if card.Raise then
			card:Raise()
		end
	end
	cardWhy = "search hit: " .. tostring(BossName(boss)) .. " (shown anywhere, not only in a dungeon)"
	return true
end

local function CardDecision(map, b)
	if not ns.IsForeverBossCardOn() then
		return false, "switched off (Quiet helpers)"
	end
	if not b then
		return false, "target is not a boss of the guide"
	end
	local inInst = IsInInstance and select(1, IsInInstance())
	if not inInst then
		return false, "not inside a dungeon"
	end
	if win and win:IsShown() then
		return false, "the big guide is open (it marks him there)"
	end
	return true, "boss of the guide targeted inside a dungeon"
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_TARGET_CHANGED")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("GET_ITEM_INFO_RECEIVED")
ev:RegisterEvent("QUEST_LOG_UPDATE") -- 1 Dec 2026: "Your quests here" follows your progress while the guide is open
ev:SetScript("OnEvent", function(_, event)
	if event == "QUEST_LOG_UPDATE" then
		if win and win:IsShown() and C_Timer and C_Timer.After and not ev.qPending then
			ev.qPending = true -- the event comes in bursts: one refill per half second is enough
			C_Timer.After(0.5, function()
				ev.qPending = nil
				if win and win:IsShown() then
					Fill()
				end
			end)
		end
		return
	end
	if event == "PLAYER_TARGET_CHANGED" then
		local id = NpcOf("target")
		local found, boss
		for map, g in pairs(Data()) do
			for _, b in ipairs(g.bosses or {}) do
				if IsBoss(b, id) then
					found, boss = map, b
				end
			end
		end
		targetNpc = found and id or nil
		if found then
			selected = found
		end
		-- The small boss card (19 Nov 2026): shown or hidden, and why (for /mh bosses check).
		local show, why = CardDecision(found, boss)
		cardWhy = why
		ShowCard(found, show and boss or nil)
	elseif event == "PLAYER_ENTERING_WORLD" then
		local here = ns.ForeverCurrentDungeonMap and ns.ForeverCurrentDungeonMap()
		if here and Data()[here] then
			selected = here
		end
	end
	if win and win:IsShown() then
		Fill()
	end
end)

--- /mh bosses: open the guide; /mh bosses check: what MH has (a quiet module needs a way to see why).
function ns.ForeverDungeonGuideSlash(arg)
	arg = (arg or ""):lower()
	if arg == "check" then
		local P = "|cffffcc00Midnight Helper:|r "
		local nB, nL = 0, 0
		for _, g in pairs(Data()) do
			nB = nB + #(g.bosses or {})
			nL = nL + #(g.loot or {})
		end
		print(P .. ("boss guide: %d dungeons, %d bosses, %d items; you are in map %s; target npc %s"):format(#Order(), nB,
			nL, tostring(ns.ForeverCurrentDungeonMap and ns.ForeverCurrentDungeonMap()), tostring(NpcOf("target"))))
		print(("  small boss card: %s; last decision: %s"):format(ns.IsForeverBossCardOn() and "on" or "off", cardWhy))
		print(("  small boss card role line: %s"):format(cardRole))
		-- 21 Dec 2026: which role the role tips follow, and why (your pick, group role, talents); and the role buttons.
		do
			local okR, role, why = pcall(MyRole)
			local classRoles = ns.ForeverGuideClassRoles and ns.ForeverGuideClassRoles() or {}
			print(("  role tips follow: %s — %s; your class can play: %s"):format(tostring(okR and role or "?"),
				tostring(okR and why or role), table.concat(classRoles, ", ")))
			print(("  role buttons in the guide: %s"):format(win and win.roleWhy or "guide not opened yet"))
		end
		-- Raids (11 Dec 2026): bosses per raid and how many lines say "Assumption:" (the review list of ~17 Dec).
		local nG = 0
		for _, d in ipairs(ns.FOREVER_RAIDS or {}) do
			local g = Data()[d.map]
			local c = CountGuesses(d.map)
			nG = nG + c
			print(("  raid %s (map %d): %s, %d boss(es), %d assumption line(s)"):format(d.name, d.map,
				g and "in the guide" or "NOT in the guide", g and #(g.bosses or {}) or 0, c))
		end
		print(("  raids: %d assumption line(s) in total"):format(nG))
		-- List labels (19 Nov 2026): every name wider than its button, what MH measured and the size it chose.
		if win and win.btns then
			local wide = 0
			for _, b in ipairs(win.btns) do
				local fs = b:GetFontString()
				local _, size = fs and fs:GetFont()
				-- _mhLabelSize stays set once a name was shrunk (later fills measure the already small name).
				if (b._mhLabelW or 0) > LABEL_ROOM or b._mhLabelSize then
					wide = wide + 1
					print(("  list: %s — measured %d px, room %d px, font now %s, drawn %d px"):format(tostring(fs and fs:GetText()),
						math.floor(b._mhLabelW + 0.5), LABEL_ROOM, tostring(size and math.floor(size + 0.5)),
						math.floor((fs and fs:GetStringWidth() or 0) + 0.5)))
				end
			end
			print(("  list: %d of %d names needed a smaller font (open the guide first to measure)"):format(wide, #win.btns))
		else
			print("  list: not built yet — open the guide once, then /mh bosses check again")
		end
		if ns.ForeverRoomMeterSummary then
			print("  " .. ns.ForeverRoomMeterSummary() .. " (details: /mh bosses rooms)")
		end
		return
	end
	if arg == "loot" and ns.ForeverBossLootSlash then
		ns.ForeverBossLootSlash() -- 23 Dec 2026: the own drop counter (ForeverBossLoot.lua)
		return
	end
	if arg == "runs" or arg == "runs reset" then
		if ns.ForeverRunLogSlash then
			ns.ForeverRunLogSlash(arg == "runs reset")
		end
		return
	end
	if arg == "rooms" or arg == "rooms reset" then
		if ns.ForeverRoomMeterSlash then
			ns.ForeverRoomMeterSlash(arg == "rooms reset")
		end
		return
	end
	ns.ShowForeverDungeonGuide()
end

--------------------------------------------------------------------------------
-- Silent room meter (5 Dec 2026; Rob via Sparring 05-12, verbatim: "beide ja en bij 2 standaard aan", on the proposal
-- "De Bouwchat maakt een stille meter. Die schrijft op in welke kamer je bent, en welke baas je bevecht in welke kamer.
-- Jij speelt gewoon."). A measurement, nothing a player sees: inside a dungeon or raid it writes to SavedVariables
-- (ns.db.foreverRoomLog) every room name the client gives (GetSubZoneText / GetMinimapZoneText / GetRealZoneText + the
-- instance id), and per boss fight the room you were in. It answers: does Forever give room names inside a dungeon, and
-- which boss stands in which room. The real line "You are in: [room]" comes only after Rob's measurement and his yes.
-- Boss: ENCOUNTER_START's encounter id against this guide's data (encounter = ...), registered with pcall (not checked
-- that Forever fires it); also at the start of a fight a boss npc on target/focus/boss1-5 (guide data npc = ...).
-- ENCOUNTER_END with success = the kill room. Deduplicated (a count per row), at most ROOM_MAX rows each.
-- /mh bosses rooms = what it caught · /mh bosses rooms reset = empty it · /mh bosses check has a one-line summary.
--------------------------------------------------------------------------------
local ROOM_MAX = 300
local roomCur = nil -- the last room read: { i, n, z, s, m }
local roomWhy = "nothing read yet"
local encSeen = "not seen yet"

local function RoomLog()
	if type(ns.db) ~= "table" then
		return nil
	end
	local L = ns.db.foreverRoomLog
	if type(L) ~= "table" then
		L = { rooms = {}, bosses = {}, nRooms = 0, nBosses = 0 }
		ns.db.foreverRoomLog = L
	end
	return L
end

local function Txt(fn)
	if not fn then
		return ""
	end
	local ok, s = pcall(fn)
	if not ok or type(s) ~= "string" or (issecretvalue and issecretvalue(s)) then
		return ""
	end
	return s
end

local function InDungeon()
	if not IsInInstance then
		return false
	end
	local inside, kind = IsInInstance()
	return inside and (kind == "party" or kind == "raid")
end

local function ReadRoom(why)
	if not InDungeon() then
		roomCur = nil
		roomWhy = "not in a dungeon or raid (" .. tostring(why) .. ")"
		return nil
	end
	local n, iid = "", nil
	if GetInstanceInfo then
		-- GetInstanceInfo: name first, the instance id eighth.
		local res = { pcall(GetInstanceInfo) }
		if res[1] then
			n, iid = res[2] or "", res[9]
		end
	end
	roomCur = { i = iid, n = n, z = Txt(GetRealZoneText), s = Txt(GetSubZoneText), m = Txt(GetMinimapZoneText) }
	local L = RoomLog()
	if not L then
		roomWhy = "no SavedVariables yet"
		return roomCur
	end
	local key = table.concat({ tostring(iid), roomCur.s, roomCur.m }, "|")
	local row = L.rooms[key]
	if row then
		row.c = (row.c or 1) + 1
	elseif (L.nRooms or 0) < ROOM_MAX then
		L.rooms[key] = { i = iid, n = n, z = roomCur.z, s = roomCur.s, m = roomCur.m, c = 1, t = time and time() or 0 }
		L.nRooms = (L.nRooms or 0) + 1
	end
	roomWhy = ("read on %s: sub '%s', minimap '%s', zone '%s', instance %s"):format(tostring(why), roomCur.s, roomCur.m,
		roomCur.z, tostring(iid))
	return roomCur
end

local function NoteBoss(npc, name, how, enc)
	local r = ReadRoom(how)
	local L = RoomLog()
	if not (r and L) then
		return
	end
	local key = table.concat({ tostring(npc), tostring(enc), tostring(r.i), r.s, r.m, how }, "|")
	local row = L.bosses[key]
	if row then
		row.c = (row.c or 1) + 1
	elseif (L.nBosses or 0) < ROOM_MAX then
		L.bosses[key] = { npc = npc, enc = enc, name = name, how = how, i = r.i, s = r.s, m = r.m, z = r.z, c = 1,
			t = time and time() or 0 }
		L.nBosses = (L.nBosses or 0) + 1
	end
end

local function BossByEncounter(enc)
	for _, g in pairs(Data()) do
		for _, b in ipairs(g.bosses or {}) do
			if b.encounter == enc then
				return b
			end
		end
	end
	return nil
end

local bossNpc -- npc id -> boss row, built on first use
local function BossByNpc(npc)
	if not npc then
		return nil
	end
	if not bossNpc then
		bossNpc = {}
		for _, g in pairs(Data()) do
			for _, b in ipairs(g.bosses or {}) do
				if b.npc then
					bossNpc[b.npc] = b
				end
			end
		end
	end
	return bossNpc[npc]
end

local roomEv = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA",
	"PLAYER_REGEN_DISABLED", "ENCOUNTER_START", "ENCOUNTER_END" }) do
	pcall(roomEv.RegisterEvent, roomEv, e)
end
roomEv:SetScript("OnEvent", function(_, event, a1, a2, _, _, a5)
	if event == "ENCOUNTER_START" or event == "ENCOUNTER_END" then
		encSeen = ("%s %s (%s)"):format(event, tostring(a1), tostring(a2))
		if not InDungeon() or (event == "ENCOUNTER_END" and a5 ~= 1) then
			return
		end
		local b = BossByEncounter(a1)
		NoteBoss(b and b.npc, (b and b.name) or a2, event == "ENCOUNTER_START" and "encounter start" or "kill", a1)
	elseif event == "PLAYER_REGEN_DISABLED" then
		if not InDungeon() then
			return
		end
		for _, u in ipairs({ "target", "focus", "boss1", "boss2", "boss3", "boss4", "boss5" }) do
			local b = BossByNpc(NpcOf(u))
			if b then
				NoteBoss(b.npc, b.name, "fight start (" .. u .. ")", b.encounter)
				break
			end
		end
	else
		ReadRoom(event)
	end
end)

--- One line for /mh bosses check.
function ns.ForeverRoomMeterSummary()
	local L = RoomLog()
	return ("room meter: %d room(s), %d boss row(s) written; last: %s; encounter events: %s"):format(
		L and L.nRooms or 0, L and L.nBosses or 0, roomWhy, encSeen)
end

--- /mh bosses rooms [reset]
function ns.ForeverRoomMeterSlash(reset)
	local P = "|cffffcc00Midnight Helper:|r "
	if reset then
		if type(ns.db) == "table" then
			ns.db.foreverRoomLog = nil
		end
		print(P .. "room meter: emptied.")
		return
	end
	ReadRoom("/mh bosses rooms")
	print(P .. ns.ForeverRoomMeterSummary())
	if roomCur then
		print(("  now: sub '%s' · minimap '%s' · zone '%s' · instance %s (%s)"):format(roomCur.s, roomCur.m, roomCur.z,
			tostring(roomCur.i), roomCur.n))
	end
	local L = RoomLog()
	if not L then
		return
	end
	local rows = {}
	for _, r in pairs(L.rooms) do
		rows[#rows + 1] = r
	end
	table.sort(rows, function(x, y)
		return (x.t or 0) > (y.t or 0)
	end)
	for k = 1, math.min(15, #rows) do
		local r = rows[k]
		print(("  room: %s · sub '%s' · minimap '%s' (%dx)"):format(tostring(r.n), r.s or "", r.m or "", r.c or 1))
	end
	if #rows > 15 then
		print(("  ... and %d older room row(s) (all of them are in SavedVariables)"):format(#rows - 15))
	end
	for _, b in pairs(L.bosses) do
		print(("  boss: %s (npc %s, encounter %s) · %s · sub '%s' · minimap '%s' (%dx)"):format(tostring(b.name),
			tostring(b.npc), tostring(b.enc), tostring(b.how), b.s or "", b.m or "", b.c or 1))
	end
end

--------------------------------------------------------------------------------
-- Run log per dungeon (14 Dec 2026, idea 6 of the 9 Forever ideas; Rob via Sparring 14-12: "Ehm, alle 9"; the idea
-- only, nothing copied). Per character and per dungeon/raid in the guide: every run with its time, deaths, XP and
-- money, and the best time. Shown in the boss guide under "Your runs here" (no chat line: "niemand kijkt in de chat").
-- - A run starts when you enter; leaving and coming back within RUN_GAP (ghost walk, repairs) is the same run.
--   Away longer, or into another instance = the run is closed and saved.
-- - "Full run" = the LAST boss of the guide (of its wing, for a dungeon with wings; rare bosses do not count) died:
--   ENCOUNTER_END with success (NOT measured that Forever fires it), or that boss seen dead on target/focus/boss1-5.
--   Only full runs count for the best time; the time is entering → that kill.
-- - XP = the sum of PLAYER_XP_UPDATE steps inside (over a level-up: the rest of the old bar + the new XP, as
--   ForeverXPRate.lua). Money = money when you last left minus money when you entered (repairs count, AFGELEID fair).
-- - Diagnosis: /mh bosses runs (what is running, why it is or is not "full"), /mh bosses runs reset.
--------------------------------------------------------------------------------
local RUN_GAP = 30 * 60
local RUN_KEEP = 20 -- runs kept per dungeon
local runWhy = "nothing yet"

local function RunChar()
	return (UnitGUID and UnitGUID("player")) or (UnitName and UnitName("player")) or "?"
end

local function RunStore()
	if type(ns.db) ~= "table" then
		return nil
	end
	ns.db.foreverRuns = type(ns.db.foreverRuns) == "table" and ns.db.foreverRuns or {}
	local me = RunChar()
	ns.db.foreverRuns[me] = type(ns.db.foreverRuns[me]) == "table" and ns.db.foreverRuns[me] or {}
	return ns.db.foreverRuns[me]
end

local function Now()
	return (time and time()) or 0
end

local function XPNow()
	local okX, x = pcall(UnitXP, "player")
	local okM, m = pcall(UnitXPMax, "player")
	local okL, l = pcall(UnitLevel, "player")
	return okX and tonumber(x) or 0, okM and tonumber(m) or 0, okL and tonumber(l) or 0
end

local function MoneyNow()
	local ok, m = pcall(GetMoney)
	return ok and tonumber(m) or 0
end

--- The guide map of the instance you are in (a dungeon or raid the guide knows), or nil.
local function RunMap()
	if not InDungeon() then
		return nil
	end
	local m = ns.ForeverCurrentDungeonMap and ns.ForeverCurrentDungeonMap()
	if m and Data()[m] then
		return m
	end
	if GetInstanceInfo then
		local res = { pcall(GetInstanceInfo) }
		local iid = res[1] and res[9]
		if iid and Data()[iid] then
			return iid
		end
	end
	return nil
end

--- Is this boss row the last non-rare boss of its wing (or of the dungeon)?
local function IsLastBoss(map, b)
	local g = Data()[map]
	if not (g and b) or b.rare then
		return false
	end
	local last
	for _, x in ipairs(g.bosses or {}) do
		if not x.rare and x.part == b.part then
			last = x
		end
	end
	return last == b
end

local function CloseRun(why)
	local S = RunStore()
	if not (S and S.cur) then
		return
	end
	local c = S.cur
	S.cur = nil
	local per = type(S[c.map]) == "table" and S[c.map] or { runs = {} }
	S[c.map] = per
	per.runs = per.runs or {}
	-- Clock time from entering: to the last boss's death, or else to the last time you left (a ghost walk counts).
	local secs = (c.doneAt or c.leftAt or Now()) - c.start
	table.insert(per.runs, 1, { at = c.start, secs = secs, full = c.doneAt and true or nil, deaths = c.deaths or 0,
		xp = c.xp or 0, money = (c.moneyOut or MoneyNow()) - (c.money0 or 0) })
	while #per.runs > RUN_KEEP do
		table.remove(per.runs)
	end
	if c.doneAt and (not per.best or secs < per.best) then
		per.best = secs
	end
	runWhy = ("run in map %s closed (%s): %d s, %s"):format(tostring(c.map), tostring(why), secs,
		c.doneAt and "full run" or "last boss not seen")
	if ns.ForeverDungeonGuideRefresh then
		pcall(ns.ForeverDungeonGuideRefresh)
	end
end

--- Called on every zone change: start, continue or close the run.
local function RunZone(why)
	local S = RunStore()
	if not S then
		return
	end
	local map = RunMap()
	local c = S.cur
	if c and not c.inside and Now() - (c.leftAt or 0) >= RUN_GAP then
		CloseRun("away longer than 30 min")
		c = nil
	end
	if c and map and c.map ~= map then
		CloseRun("entered another instance")
		c = nil
	end
	if map then
		if c then
			if not c.inside then
				c.inside = true
				runWhy = ("run in map %d continued (%s)"):format(map, tostring(why))
			end
		else
			local x, m, l = XPNow()
			S.cur = { map = map, start = Now(), inside = true, deaths = 0, xp = 0, x = x, xmax = m, lvl = l,
				money0 = MoneyNow() }
			runWhy = ("run in map %d started (%s)"):format(map, tostring(why))
		end
	elseif c and c.inside then
		c.inside = false
		c.leftAt = Now()
		c.moneyOut = MoneyNow()
		if c.doneAt then
			CloseRun("left after the last boss")
		else
			runWhy = ("left map %s; the run stays open for 30 min (%s)"):format(tostring(c.map), tostring(why))
		end
	end
end

local function RunXP()
	local S = RunStore()
	local c = S and S.cur
	if not (c and c.inside) then
		return
	end
	local x, m, l = XPNow()
	local gain
	if l > (c.lvl or l) then
		gain = math.max(0, (c.xmax or 0) - (c.x or 0)) + x
	else
		gain = x - (c.x or x)
	end
	if gain > 0 then
		c.xp = (c.xp or 0) + gain
	end
	c.x, c.xmax, c.lvl = x, m, l
end

--- Index of boss row `b` in the guide of `map` (the key of c.killed; SavedVariables cannot key by table), or nil.
local function BossIndex(map, b)
	local g = Data()[map]
	for i, x in ipairs((g and g.bosses) or {}) do
		if x == b then
			return i
		end
	end
	return nil
end

local function RunBossDead(b, how)
	local S = RunStore()
	local c = S and S.cur
	if not (c and c.inside) then
		return
	end
	-- 14 Dec 2026 (idea 9, option A; Rob via Sparring 14-12 (2), letterlijk: "A"): every boss that dies in this run gets
	-- a tick in the boss list, and the list says which boss is next. Same two ways of seeing a death as the full run.
	local idx = BossIndex(c.map, b)
	if idx then
		c.killed = type(c.killed) == "table" and c.killed or {}
		if not c.killed[idx] then
			c.killed[idx] = how
			runWhy = ("boss %s died (%s)"):format(tostring(b.name), how)
			if ns.ForeverDungeonGuideRefresh then
				pcall(ns.ForeverDungeonGuideRefresh)
			end
		end
	end
	if c.doneAt then
		return
	end
	if IsLastBoss(c.map, b) then
		c.doneAt = Now()
		runWhy = ("last boss %s died (%s): full run, %d s"):format(tostring(b.name), how, c.doneAt - c.start)
		if ns.ForeverDungeonGuideRefresh then
			pcall(ns.ForeverDungeonGuideRefresh)
		end
	end
end

local function RunCheckUnits(how)
	for _, u in ipairs({ "target", "focus", "boss1", "boss2", "boss3", "boss4", "boss5" }) do
		local b = BossByNpc(NpcOf(u))
		if b then
			local ok, dead = pcall(UnitIsDead, u)
			if ok and dead == true then
				RunBossDead(b, how .. " (" .. u .. " dead)")
			end
		end
	end
end

local runEv = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA", "PLAYER_XP_UPDATE", "PLAYER_MONEY",
	"PLAYER_DEAD", "PLAYER_TARGET_CHANGED", "UNIT_HEALTH", "ENCOUNTER_END", "PLAYER_REGEN_ENABLED" }) do
	pcall(runEv.RegisterEvent, runEv, e)
end
runEv:SetScript("OnEvent", function(_, event, a1, _, _, _, a5)
	if event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA" then
		pcall(RunZone, event)
		return
	end
	local S = RunStore()
	local c = S and S.cur
	if not (c and c.inside) then
		return
	end
	if event == "PLAYER_XP_UPDATE" then
		pcall(RunXP)
	elseif event == "PLAYER_MONEY" then
		c.moneyOut = MoneyNow()
	elseif event == "PLAYER_DEAD" then
		c.deaths = (c.deaths or 0) + 1
	elseif event == "ENCOUNTER_END" then
		if a5 == 1 then
			local b = BossByEncounter(a1)
			if b then
				RunBossDead(b, "ENCOUNTER_END")
			end
		end
	elseif event == "UNIT_HEALTH" then
		if a1 == "target" or a1 == "focus" or (type(a1) == "string" and a1:find("^boss%d")) then
			pcall(RunCheckUnits, "health")
		end
	else
		pcall(RunCheckUnits, event)
	end
end)

local function Clock(secs)
	secs = math.max(0, math.floor(secs or 0))
	if secs >= 3600 then
		return ("%d:%02d:%02d"):format(math.floor(secs / 3600), math.floor(secs % 3600 / 60), secs % 60)
	end
	return ("%d:%02d"):format(math.floor(secs / 60), secs % 60)
end

local function Num(n)
	if BreakUpLargeNumbers then
		local ok, s = pcall(BreakUpLargeNumbers, n)
		if ok and type(s) == "string" then
			return s
		end
	end
	return tostring(n)
end

local function Coins(copper)
	local sign = copper < 0 and "-" or "+"
	local abs = math.abs(copper)
	local coinText
	if C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString then
		local ok, t = pcall(C_CurrencyInfo.GetCoinTextureString, abs)
		coinText = ok and t or nil
	end
	if not coinText and GetCoinTextureString then
		local ok, t = pcall(GetCoinTextureString, abs)
		coinText = ok and t or nil
	end
	coinText = coinText or (("%dg %ds %dc"):format(math.floor(abs / 10000), math.floor(abs % 10000 / 100), abs % 100))
	return sign .. coinText
end

--- The lines for "Your runs here" in the guide of this map (nil = nothing to show yet).
function ns.ForeverRunLogLines(map)
	local S = RunStore()
	if not S then
		return nil
	end
	local lines = {}
	local c = S.cur
	if c and c.map == map then
		local secs = (c.doneAt or (c.inside and Now()) or c.leftAt or Now()) - c.start
		lines[#lines + 1] = ns:L("FDG_RUNS_NOW_FMT"):format(Clock(secs), c.deaths or 0, Num(c.xp or 0))
	end
	local per = S[map]
	if type(per) == "table" and per.runs and #per.runs > 0 then
		lines[#lines + 1] = ns:L("FDG_RUNS_SUM_FMT"):format(#per.runs,
			per.best and Clock(per.best) or ns:L("FDG_RUNS_NOBEST"))
		local r = per.runs[1]
		lines[#lines + 1] = ns:L("FDG_RUNS_LAST_FMT"):format(Clock(r.secs), r.deaths or 0, Num(r.xp or 0),
			Coins(r.money or 0)) .. (r.full and "" or (" " .. ns:L("FDG_RUNS_NOTFULL")))
	end
	if #lines == 0 then
		return nil
	end
	return lines
end

--- 14 Dec 2026 (idea 9, option A): the bosses that died in the open run of this map ({ [index] = how }), or nil when
--- no run of this map is open. A run stays open for 30 min after you leave (ghost walk), so the ticks do too.
function ns.ForeverRunKilled(map)
	local S = RunStore()
	local c = S and S.cur
	if not (c and c.map == map) then
		return nil
	end
	return type(c.killed) == "table" and c.killed or {}
end

--- The next boss for the open run of this map: index + row, or nil (no open run), or false (every boss down).
--- Order = the guide's list (gidsen; NOT the DB2 OrderIndex, see docs/forever/IDEE9_DUNGEONKAART_B_2026-12-14.md).
--- Rare bosses never count as "next". With wings: first the wing of the last boss you killed, then the rest.
function ns.ForeverRunNextBoss(map)
	local killed = ns.ForeverRunKilled(map)
	local g = Data()[map]
	if not (killed and g) then
		return nil
	end
	local list = g.bosses or {}
	local lastPart, hasPart
	for i, b in ipairs(list) do
		if b.part then
			hasPart = true
		end
		if killed[i] and not b.rare then
			lastPart = b.part
		end
	end
	if hasPart and lastPart then
		for i, b in ipairs(list) do
			if not b.rare and not killed[i] and b.part == lastPart then
				return i, b
			end
		end
	end
	for i, b in ipairs(list) do
		if not b.rare and not killed[i] then
			return i, b
		end
	end
	return false
end

--- 23 Dec 2026 (Rob via Sparring 21-12, "Volgende baas" for Twinmap): the dungeon you are in as plain data for
--- ForeverTwinmap.lua. Same next boss as the guide window (ns.ForeverRunNextBoss), same lines as the small card.
--- roles = the role buttons of the small card for that boss ({ role, label, shown }), nil and rolesWhy when it has none.
--- @return { map, dungeon, open = a run is open, allDown, next = { name, part, does, tip, role, one }, roleWhy, picked,
---   bosses = { { index, name, part, rare, dead, isNext } } }, or nil and why
function ns.ForeverGuideNextInfo()
	local map = RunMap()
	if not map then
		return nil, InDungeon() and "the boss guide does not have this dungeon" or "you are not in a dungeon or raid"
	end
	local g = Data()[map]
	local listed
	for _, d in ipairs((Order())) do
		if d.map == map then
			listed = d
		end
	end
	local killed = ns.ForeverRunKilled(map)
	local nextIndex, b = ns.ForeverRunNextBoss(map)
	local info = { map = map, dungeon = DungeonName(listed or { map = map }), open = killed ~= nil,
		allDown = nextIndex == false, bosses = {} }
	if b then
		info.next, info.roleWhy = BossParts(b, g)
		info.next.name = BossName(b)
		info.next.part = b.part and PartName(b.part) or nil
		local classRoles = ns.ForeverGuideClassRoles and ns.ForeverGuideClassRoles() or {}
		if type(b.roles) ~= "table" then
			info.rolesWhy = "this boss has no role tips"
		elseif #classRoles < 2 then
			info.rolesWhy = "your class has one role"
		elseif not (ns.IsForeverOrderRoleButtonsOn and ns.IsForeverOrderRoleButtonsOn()) then
			info.rolesWhy = "role buttons off (Quiet helpers)"
		else
			local shown = MyRole()
			info.roles, info.picked = {}, (ns.ForeverGuidePickedRole())
			for i, role in ipairs(classRoles) do
				info.roles[i] = { role = role, label = RoleWord(role), shown = role == shown }
			end
		end
	end
	for i, x in ipairs(g.bosses or {}) do
		info.bosses[i] = { index = i, name = BossName(x), part = x.part and PartName(x.part) or nil, rare = x.rare,
			dead = killed and killed[i] and true or nil, isNext = i == nextIndex or nil }
	end
	return info
end

--- One short text that changes when ns.ForeverGuideNextInfo would say something else: place, run, deaths, your role.
function ns.ForeverGuideNextSign()
	local map = RunMap()
	if not map then
		return ""
	end
	local killed = ns.ForeverRunKilled(map)
	local t = { tostring(map), killed and "run" or "no run", (MyRole()),
		tostring((ns.ForeverGuidePickedRole and ns.ForeverGuidePickedRole())),
		tostring(ns.IsForeverOrderRoleButtonsOn and ns.IsForeverOrderRoleButtonsOn()) }
	for i in ipairs(Data()[map].bosses or {}) do
		t[#t + 1] = killed and killed[i] and "x" or "-"
	end
	return table.concat(t, " ")
end

--- /mh bosses runs [reset]
function ns.ForeverRunLogSlash(reset)
	local P = "|cffffcc00Midnight Helper:|r "
	local S = RunStore()
	if not S then
		print(P .. "run log: no SavedVariables yet.")
		return
	end
	if reset then
		ns.db.foreverRuns[RunChar()] = nil
		print(P .. "run log: emptied for this character.")
		return
	end
	pcall(RunZone, "/mh bosses runs")
	print(P .. "run log: " .. runWhy .. "; you are in guide map " .. tostring(RunMap()) .. ".")
	local c = S.cur
	if c then
		print(("  open run: map %s, started %s ago, inside %s, deaths %d, XP %s, last boss %s"):format(tostring(c.map),
			Clock(Now() - c.start), tostring(c.inside), c.deaths or 0, Num(c.xp or 0),
			c.doneAt and ("dead after " .. Clock(c.doneAt - c.start)) or "not seen dead yet"))
		local g = Data()[c.map]
		for i, b in ipairs((g and g.bosses) or {}) do
			local how = type(c.killed) == "table" and c.killed[i]
			print(("    %d. %s%s: %s"):format(i, tostring(b.name), b.rare and " (rare)" or "",
				how and ("ticked (" .. tostring(how) .. ")") or "not seen dead"))
		end
		local ni, nb = ns.ForeverRunNextBoss(c.map)
		print("  next boss line: " .. (nb and (ni .. ". " .. tostring(nb.name))
			or (ni == false and "every boss down" or "none (no open run here)")))
	end
	for map, per in pairs(S) do
		if map ~= "cur" and type(per) == "table" and per.runs then
			local g = Data()[map]
			print(("  map %s (%s): %d run(s), best %s"):format(tostring(map), tostring(g and g.name or "?"), #per.runs,
				per.best and Clock(per.best) or "none"))
		end
	end
end
