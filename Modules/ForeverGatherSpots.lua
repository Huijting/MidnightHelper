local _, ns = ...

--[[
	ForeverGatherSpots.lua — WoW Forever: remember where YOU picked a herb or mined a vein, and show those spots on the
	world map, only for your own gathering professions.

	Rob, 1 Dec 2026, via Sparring 01-12, verbatim: "ja bouwen maar" — on the proposal: a switch, OFF by default; MH
	remembers every spot where the player himself gathers (UNIT_SPELLCAST_SUCCEEDED + LOOT_OPENED / GetLootSourceInfo
	node id + player position); dots on the world map, only for his own professions; `/mh gather` as the diagnosis; stand
	down when GatherMate2 is loaded; no fishing. IDEEEN.md "Forever beroepen (3)".
	Only the IDEA comes from elsewhere (Polestar 0.4.4, GPLv3). No code, data or positions from Polestar, GatherLite,
	Forever Nodes or GatherMate2: every spot here is one the player gathered himself.

	GEMETEN by Rob, 1 Dec 2026 (one herb, Durotar/Barrens): UNIT_SPELLCAST_SUCCEEDED gave spell 2366 "Herbalism", and
	LOOT_OPENED + GetLootSourceInfo(1) gave "GameObject-0-24038-1-5592856-1617-1356070672" (field 6 = node 1617 =
	Silverleaf in ForeverNodeSkillData.lua) and count 1.
	The cast ids: DB2 SpellName wowf 1.60.1.71139 (GEMETEN 1 Dec): 2366/2368/3570/11993 = "Herbalism",
	2575/2576/3564/10248 = "Mining". That a VEIN gives a Mining cast and a GameObject GUID the same way is AFGELEID, not
	measured: TESTLIJST asks Rob to mine one vein with /mh gather. A node id MH's node table knows also counts as proof.

	Storage: ns.db.foreverGather (account-wide: a spot is the same for every character). Per map a list of packed
	strings "kind:node:x:y:n" (x, y in 1/1000 of the map). A new spot of the same node within MERGE of an old one
	only raises its count. At most CAP spots per map (the least-used goes). Rob's SV is 30 MB: this stays small.
	Map: our own textures on the world map's canvas (a plain frame we parent there, nothing secure, no Blizzard pin
	pools touched). Redrawn only when the map shown changes or a spot is added.
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local HERB = { [2366] = true, [2368] = true, [3570] = true, [11993] = true }
local ORE = { [2575] = true, [2576] = true, [3564] = true, [10248] = true }
local MERGE = 0.012 -- 1.2% of the map: closer than that = the same spot (a node respawns near where it was)
local CAP = 400 -- spots per map
local LOOT_WINDOW = 5 -- seconds between the gather cast and the loot window

local lastCast -- { kind = "H"/"M", t = GetTime(), spell = id }
local why = "nothing gathered yet this session"
local added = 0

local function On()
	return type(ns.db) == "table" and ns.db.foreverGatherOn == true
end

function ns.IsForeverGatherOn()
	return On()
end

function ns.SetForeverGather(on)
	if type(ns.db) ~= "table" then
		return
	end
	if on then
		ns.db.foreverGatherOn = true
	else
		ns.db.foreverGatherOn = nil
	end
	if ns.ForeverGatherRedraw then
		ns.ForeverGatherRedraw()
	end
end

local function Store()
	ns.db.foreverGather = ns.db.foreverGather or {}
	local s = ns.db.foreverGather
	s.maps = s.maps or {}
	return s.maps
end

local function Unpack(str)
	local kind, node, x, y, n = str:match("^(%a):(%d+):(%d+):(%d+):(%d+)$")
	if not kind then
		return nil
	end
	return kind, tonumber(node), tonumber(x) / 1000, tonumber(y) / 1000, tonumber(n)
end

local function Pack(kind, node, x, y, n)
	return ("%s:%d:%d:%d:%d"):format(kind, node, math.floor(x * 1000 + 0.5), math.floor(y * 1000 + 0.5), n)
end

--- The node id out of a GameObject GUID (field 6), or nil.
local function NodeOf(guid)
	if type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then
		return nil
	end
	local kind, id = guid:match("^(%a+)%-%d+%-%d+%-%d+%-%d+%-(%d+)%-")
	if kind ~= "GameObject" then
		return nil
	end
	return tonumber(id)
end

local function PlayerSpot()
	if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then
		return nil
	end
	local okM, map = pcall(C_Map.GetBestMapForUnit, "player")
	if not okM or not map then
		return nil
	end
	local okP, pos = pcall(C_Map.GetPlayerMapPosition, map, "player")
	if not (okP and pos and pos.GetXY) then
		return nil
	end
	local x, y = pos:GetXY()
	if not (x and y) or (x == 0 and y == 0) then
		return nil
	end
	return map, x, y
end

local function Remember(kind, node, map, x, y)
	local list = Store()[map] or {}
	Store()[map] = list
	for i, str in ipairs(list) do
		local k, nd, ox, oy, n = Unpack(str)
		if k == kind and nd == node then
			local dx, dy = ox - x, oy - y
			if dx * dx + dy * dy <= MERGE * MERGE then
				list[i] = Pack(k, nd, ox, oy, math.min(n + 1, 9999))
				return "merged with a spot you already had"
			end
		end
	end
	if #list >= CAP then
		local low, lowN = 1, math.huge
		for i, str in ipairs(list) do
			local _, _, _, _, n = Unpack(str)
			if n and n < lowN then
				low, lowN = i, n
			end
		end
		table.remove(list, low)
	end
	list[#list + 1] = Pack(kind, node, x, y, 1)
	added = added + 1
	return "new spot"
end

local ev = CreateFrame("Frame")
ev:RegisterUnitEvent("UNIT_SPELLCAST_SUCCEEDED", "player")
ev:RegisterEvent("LOOT_OPENED")
ev:SetScript("OnEvent", function(_, event, a1, a2, a3)
	if event == "UNIT_SPELLCAST_SUCCEEDED" then
		local spell = a3
		if type(spell) == "number" and not (issecretvalue and issecretvalue(spell)) then
			if HERB[spell] then
				lastCast = { kind = "H", t = GetTime(), spell = spell }
			elseif ORE[spell] then
				lastCast = { kind = "M", t = GetTime(), spell = spell }
			end
		end
		return
	end
	-- LOOT_OPENED
	if not On() then
		why = "loot window seen, but the switch is off (Quiet helpers)"
		return
	end
	if not (lastCast and GetTime() - lastCast.t <= LOOT_WINDOW) then
		why = "loot window, but no Herbalism/Mining cast in the 5 s before it"
		return
	end
	local kind = lastCast.kind
	lastCast = nil
	local guid
	if GetLootSourceInfo then
		local ok, g = pcall(GetLootSourceInfo, 1)
		guid = ok and g or nil
	end
	local node = NodeOf(guid)
	if not node then
		why = ("gather cast, but the loot source is not a GameObject (%s)"):format(tostring(guid))
		return
	end
	local map, x, y = PlayerSpot()
	if not map then
		why = ("node %d, but this map gives no position (instance?)"):format(node)
		return
	end
	local r = Remember(kind, node, map, x, y)
	why = ("%s: node %d (%s) on map %d at %.1f, %.1f"):format(r, node, kind == "H" and "herb" or "ore", map, x * 100, y * 100)
	if ns.ForeverGatherRedraw then
		ns.ForeverGatherRedraw()
	end
end)

--------------------------------------------------------------------------------
-- World map
--------------------------------------------------------------------------------
local overlay, dots, shownMap = nil, {}, nil
local COLOR = { H = { 0.35, 0.95, 0.35 }, M = { 0.95, 0.75, 0.30 } }

local function GatherMate()
	return C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded("GatherMate2") and true or false
end

--- Which kinds this character may see: only its own gathering professions.
local function Kinds()
	local mine = ns.ForeverMyProfessions and ns.ForeverMyProfessions() or {}
	return { H = mine.HERBALISM ~= nil, M = mine.MINING ~= nil }
end

local function Canvas()
	local wm = _G.WorldMapFrame
	if wm and wm.GetCanvas then
		local ok, c = pcall(wm.GetCanvas, wm)
		if ok and c then
			return c, wm
		end
	end
	return nil, wm
end

local function Draw()
	local canvas, wm = Canvas()
	if not canvas then
		return
	end
	if not overlay then
		overlay = CreateFrame("Frame", nil, canvas)
		overlay:SetAllPoints(canvas)
		overlay:SetFrameLevel((canvas:GetFrameLevel() or 1) + 20)
		overlay:SetScript("OnUpdate", function(self, el)
			self.t = (self.t or 0) + el
			if self.t < 0.25 then
				return
			end
			self.t = 0
			local m = wm.GetMapID and wm:GetMapID()
			if m ~= shownMap then
				Draw()
			end
		end)
	end
	for _, d in ipairs(dots) do
		d:Hide()
	end
	local map = wm.GetMapID and wm:GetMapID()
	shownMap = map
	if not (On() and map) or GatherMate() then
		return
	end
	local kinds = Kinds()
	local list = (ns.db.foreverGather and ns.db.foreverGather.maps and ns.db.foreverGather.maps[map]) or {}
	local w, h = canvas:GetWidth() or 0, canvas:GetHeight() or 0
	if w <= 0 or h <= 0 then
		return
	end
	local size = math.max(6, w / 140)
	local i = 0
	for _, str in ipairs(list) do
		local k, _, x, y = Unpack(str)
		if k and kinds[k] then
			i = i + 1
			local d = dots[i]
			if not d then
				d = overlay:CreateTexture(nil, "OVERLAY")
				d:SetTexture("Interface\\Buttons\\WHITE8x8")
				dots[i] = d
			end
			local c = COLOR[k]
			d:SetVertexColor(c[1], c[2], c[3], 0.9)
			d:SetSize(size, size)
			d:ClearAllPoints()
			d:SetPoint("CENTER", overlay, "TOPLEFT", x * w, -y * h)
			d:Show()
		end
	end
end

function ns.ForeverGatherRedraw()
	shownMap = nil
	local _, wm = Canvas()
	if wm and wm.IsShown and wm:IsShown() then
		pcall(Draw)
	end
end

local mapHook = CreateFrame("Frame")
mapHook:RegisterEvent("PLAYER_ENTERING_WORLD")
mapHook:SetScript("OnEvent", function(self)
	self:UnregisterEvent("PLAYER_ENTERING_WORLD")
	local _, wm = Canvas()
	if wm and wm.HookScript then
		wm:HookScript("OnShow", function()
			shownMap = nil
			pcall(Draw)
		end)
	end
end)

--------------------------------------------------------------------------------
-- /mh gather [on | off | clear]
--------------------------------------------------------------------------------
function ns.ForeverGatherSlash(arg)
	arg = (arg or ""):lower()
	if arg == "on" or arg == "off" then
		ns.SetForeverGather(arg == "on")
		print(P .. "gather spots: " .. arg)
		return
	end
	if arg == "clear" then
		if type(ns.db) == "table" then
			ns.db.foreverGather = nil
		end
		ns.ForeverGatherRedraw()
		print(P .. "gather spots: all remembered spots removed")
		return
	end
	local kinds = Kinds()
	local canvas, wm = Canvas()
	print(P .. "gather spots")
	print(("  switch: %s (Quiet helpers, or /mh gather on|off)"):format(On() and "|cff40c040on|r" or "|cffff5040off|r"))
	print(("  your professions shown: herbs %s, ore %s"):format(kinds.H and "yes" or "no", kinds.M and "yes" or "no"))
	print(("  GatherMate2 loaded: %s%s"):format(GatherMate() and "yes" or "no",
		GatherMate() and " -> MH draws no dots (it stands down)" or ""))
	print(("  world map canvas: %s; map shown now: %s"):format(canvas and "found" or "|cffff5040not found|r",
		tostring(wm and wm.GetMapID and wm:GetMapID())))
	local maps = (ns.db and ns.db.foreverGather and ns.db.foreverGather.maps) or {}
	local total, nMaps = 0, 0
	for m, list in pairs(maps) do
		nMaps = nMaps + 1
		total = total + #list
		local h, o = 0, 0
		for _, str in ipairs(list) do
			local k = Unpack(str)
			if k == "H" then
				h = h + 1
			elseif k == "M" then
				o = o + 1
			end
		end
		local name = C_Map and C_Map.GetMapInfo and (C_Map.GetMapInfo(m) or {}).name or tostring(m)
		print(("  %s (%d): %d herb, %d ore"):format(tostring(name), m, h, o))
	end
	print(("  remembered: %d spots on %d maps (%d new this session)"):format(total, nMaps, added))
	print("  last decision: " .. why)
	if lastCast then
		print(("  last gather cast: spell %d, %.1f s ago"):format(lastCast.spell, GetTime() - lastCast.t))
	end
end
