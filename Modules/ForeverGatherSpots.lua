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

-- 1 Dec 2026 (Rob: "Ik gebruik OpenMap, daarom zie ik het niet, denk ik. ... ook op de minimap zetten. Allebei"):
-- OpenMap (Forever addon, MIT code) replaces the world map with one stitched map on WorldMapFrame's own canvas. Its
-- public API (OpenMap/API.lua, OpenMapAPI major 1; we only CALL it, nothing copied): IsStitched(),
-- WorldFromMap(uiMap, x, y) -> u, v on the stitched world, MapFromWorld(uiMap, u, v) -> x, y on a uiMap (past 0..1
-- outside it), ArtTopLevel() (the level a frame on the canvas must beat), and the callbacks OpenMap_StitchedChanged
-- and OpenMap_ViewChanged. The canvas shows the rectangle of the map the stitched view sits on, which is
-- WorldMapFrame:GetMapID() (API.lua: "the map underneath follows the view") -- AFGELEID that this host map is the one
-- CanvasFromWorldPos uses internally; that function wants yards in an order OpenMap itself tries both ways
-- (Dungeons.lua), so MH goes through u, v instead. A spot of ANY map is drawn when stitched; the canvas clips.
local VIEW = { mode = "none", why = "the map was not opened yet", drawn = 0 }
local DRAW_CAP = 1500

local function OM()
	local api = _G.OpenMapAPI
	if type(api) == "table" and type(api.IsStitched) == "function" then
		local ok, on = pcall(api.IsStitched)
		return api, ok and on == true
	end
	return nil, false
end

-- 1 Dec 2026 (Rob: "kunnen we van die vierkantjes rondjes maken?"): a round dot with a thin dark rim, made from the
-- game's own round mask (Interface\CharacterFrame\TempPortraitAlphaMask, the one ForeverStyle.lua already uses on
-- Forever) over a white square: no image of our own. The rim keeps it visible on the light parts of the map.
local MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local WHITE = "Interface\\Buttons\\WHITE8x8"

local function NewDot(parent)
	local f = CreateFrame("Frame", nil, parent)
	local function Round(t)
		pcall(function()
			local m = f:CreateMaskTexture()
			m:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
			m:SetAllPoints(t)
			t:AddMaskTexture(m)
		end)
	end
	local rim = f:CreateTexture(nil, "ARTWORK", nil, 1)
	rim:SetTexture(WHITE)
	rim:SetVertexColor(0.05, 0.04, 0.03, 0.9)
	rim:SetAllPoints(f)
	Round(rim)
	local fill = f:CreateTexture(nil, "ARTWORK", nil, 2)
	fill:SetTexture(WHITE)
	Round(fill)
	f.fill, f.rim = fill, rim
	return f
end

--- Size (and the rim: about a fifth of the dot, at least one unit) and colour of a dot.
local function Style(d, size, c, a)
	d:SetSize(size, size)
	local inset = math.max(1, size * 0.2)
	d.fill:ClearAllPoints()
	d.fill:SetPoint("TOPLEFT", d, "TOPLEFT", inset, -inset)
	d.fill:SetPoint("BOTTOMRIGHT", d, "BOTTOMRIGHT", -inset, inset)
	d.fill:SetVertexColor(c[1], c[2], c[3], a)
end

local function Dot(i)
	local d = dots[i]
	if not d then
		d = NewDot(overlay)
		dots[i] = d
	end
	return d
end

local Draw
Draw = function()
	local canvas, wm = Canvas()
	if not canvas then
		VIEW.mode, VIEW.why = "none", "no WorldMapFrame canvas on this client"
		return
	end
	if not overlay then
		overlay = CreateFrame("Frame", nil, canvas)
		overlay:SetAllPoints(canvas)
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
	local api, stitched = OM()
	-- 1 Dec 2026 (Rob: dots on the minimap, none on Blizzard's world map, also without OpenMap): Blizzard's map canvas
	-- holds its own frames (detail layers, pins) at levels well above the canvas; a fixed +20 can sit under the map art
	-- (AFGELEID: the cause; /mh gather prints the numbers). So: above the highest frame on the canvas, measured each draw.
	local level = (canvas:GetFrameLevel() or 1) + 20
	if canvas.GetChildren then
		local kids = { canvas:GetChildren() }
		local top = 0
		for _, k in ipairs(kids) do
			if k ~= overlay and k.GetFrameLevel then
				local l = k:GetFrameLevel() or 0
				if l > top then
					top = l
				end
			end
		end
		VIEW.top = top
		level = math.max(level, top + 10)
	end
	level = math.min(level, 9000)
	if stitched and api.ArtTopLevel then
		local ok, top = pcall(api.ArtTopLevel)
		if ok and type(top) == "number" then
			level = math.max(level, top + 5)
		end
	end
	overlay:SetFrameLevel(level)
	for _, d in ipairs(dots) do
		d:Hide()
	end
	VIEW.drawn = 0
	local map = wm.GetMapID and wm:GetMapID()
	shownMap = map
	if not On() then
		VIEW.mode, VIEW.why = "none", "the switch is off"
		return
	end
	if GatherMate() then
		VIEW.mode, VIEW.why = "none", "GatherMate2 is loaded: MH stands down"
		return
	end
	if not map then
		VIEW.mode, VIEW.why = "none", "the world map shows no map id"
		return
	end
	local kinds = Kinds()
	local maps = (ns.db.foreverGather and ns.db.foreverGather.maps) or {}
	local w, h = canvas:GetWidth() or 0, canvas:GetHeight() or 0
	if w <= 0 or h <= 0 then
		VIEW.why = "the canvas has no size yet (tried again in a moment)"
		shownMap = nil -- the OnUpdate check draws again a quarter second later instead of never
		return
	end
	VIEW.level, VIEW.w, VIEW.h = overlay:GetFrameLevel(), w, h
	local size = math.max(8, w / 110)
	local i = 0
	local function Put(k, x, y)
		i = i + 1
		local d = Dot(i)
		Style(d, size, COLOR[k], 0.95)
		d:ClearAllPoints()
		d:SetPoint("CENTER", overlay, "TOPLEFT", x * w, -y * h)
		d:Show()
	end
	if stitched then
		VIEW.mode = "OpenMap"
		VIEW.why = ("OpenMap shows its stitched map (OpenMapAPI.IsStitched); spots placed via WorldFromMap/MapFromWorld on map %d"):format(map)
		for spotMap, list in pairs(maps) do
			for _, str in ipairs(list) do
				local k, _, x, y = Unpack(str)
				if k and kinds[k] and i < DRAW_CAP then
					local okU, u, v = pcall(api.WorldFromMap, spotMap, x, y)
					if okU and u then
						local okC, cx, cy = pcall(api.MapFromWorld, map, u, v)
						if okC and cx and cx > -0.1 and cx < 1.1 and cy > -0.1 and cy < 1.1 then
							Put(k, cx, cy)
						end
					end
				end
			end
		end
	else
		VIEW.mode = "Blizzard"
		VIEW.why = api and "OpenMap is loaded but shows Blizzard's own map now" or "Blizzard's world map (no OpenMap)"
		for _, str in ipairs(maps[map] or {}) do
			local k, _, x, y = Unpack(str)
			if k and kinds[k] and i < DRAW_CAP then
				Put(k, x, y)
			end
		end
	end
	VIEW.drawn = i
end

function ns.ForeverGatherRedraw()
	shownMap = nil
	local _, wm = Canvas()
	if wm and wm.IsShown and wm:IsShown() then
		pcall(Draw)
	end
	if ns.ForeverGatherMiniRedraw then
		ns.ForeverGatherMiniRedraw()
	end
end

local cbOwner = {}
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
	-- OpenMap tells us when the stitched view moves (a few times a second at most) or switches on/off.
	local api = _G.OpenMapAPI
	if type(api) == "table" and type(api.RegisterCallback) == "function" then
		local function again()
			if wm and wm.IsShown and wm:IsShown() then
				shownMap = nil
				pcall(Draw)
			end
		end
		pcall(api.RegisterCallback, cbOwner, "OpenMap_ViewChanged", again)
		pcall(api.RegisterCallback, cbOwner, "OpenMap_StitchedChanged", again)
	end
end)

--------------------------------------------------------------------------------
-- Minimap (1 Dec 2026, Rob: "ook op de minimap zetten"). Spots of the map you are on, within the minimap's circle,
-- same colours. Distance in yards: the map's size from C_Map.GetWorldPosFromMapPos at two points (a distance does not
-- care which of the two numbers is x). The minimap's diameter per zoom step: the classic values outdoors 466.7, 400,
-- 333.3, 266.7, 200, 133.3 and indoors 300, 240, 180, 120, 80, 50 yards (AFGELEID: the values map addons use; not
-- measured in Forever -> /mh gather prints them, Rob compares with a dot he can see). Rotating minimap: CVar
-- rotateMinimap + GetPlayerFacing. Updated 5 times a second, only while the switch is on and this map has spots.
--------------------------------------------------------------------------------
local MINI_OUT = { [0] = 466 + 2 / 3, 400, 333 + 1 / 3, 266 + 2 / 3, 200, 133 + 1 / 3 }
local MINI_IN = { [0] = 300, 240, 180, 120, 80, 50 }
local mini, miniDots, MINI = nil, {}, { why = "not started", drawn = 0 }
local sizeCache = {}

--- The map's width and height in yards, or nil (cached per map).
local function MapYards(map)
	if sizeCache[map] ~= nil then
		return sizeCache[map] or nil, sizeCache[map] and sizeCache[map .. "h"]
	end
	sizeCache[map] = false
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then
		return nil
	end
	local function W(x, y)
		local ok, _, p = pcall(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(x, y))
		if ok and p and p.GetXY then
			return p:GetXY()
		end
	end
	local ax, ay = W(0.25, 0.25)
	local bx, by = W(0.75, 0.25)
	local cx, cy = W(0.25, 0.75)
	if not (ax and bx and cx) then
		return nil
	end
	local wide = math.sqrt((bx - ax) ^ 2 + (by - ay) ^ 2) * 2
	local high = math.sqrt((cx - ax) ^ 2 + (cy - ay) ^ 2) * 2
	if wide <= 0 or high <= 0 then
		return nil
	end
	sizeCache[map], sizeCache[map .. "h"] = wide, high
	return wide, high
end

local function MiniDraw()
	for _, d in ipairs(miniDots) do
		d:Hide()
	end
	MINI.drawn = 0
	if not On() then
		MINI.why = "the switch is off"
		return
	end
	if GatherMate() then
		MINI.why = "GatherMate2 is loaded: MH stands down"
		return
	end
	local map, px, py = PlayerSpot()
	if not map then
		MINI.why = "no position here (instance?)"
		return
	end
	local list = ns.db.foreverGather and ns.db.foreverGather.maps and ns.db.foreverGather.maps[map]
	if not (list and #list > 0) then
		MINI.why = ("no spots remembered on map %d"):format(map)
		return
	end
	local wide, high = MapYards(map)
	if not wide then
		MINI.why = ("map %d: no size in yards (GetWorldPosFromMapPos)"):format(map)
		return
	end
	local zoom = Minimap.GetZoom and Minimap:GetZoom() or 0
	local indoors = IsIndoors and IsIndoors() and true or false
	local diameter = (indoors and MINI_IN or MINI_OUT)[zoom] or 300
	local radiusPx = (Minimap:GetWidth() or 140) / 2
	local scale = radiusPx / (diameter / 2) -- pixels per yard
	local rotate = GetCVar and GetCVar("rotateMinimap") == "1"
	local facing = rotate and GetPlayerFacing and GetPlayerFacing() or nil
	if rotate and (type(facing) ~= "number" or (issecretvalue and issecretvalue(facing))) then
		MINI.why = "rotating minimap, but the game gives no facing here"
		return
	end
	local cosF, sinF = 1, 0
	if facing then
		cosF, sinF = math.cos(facing), math.sin(facing)
	end
	local kinds = Kinds()
	local i = 0
	for _, str in ipairs(list) do
		local k, _, x, y = Unpack(str)
		if k and kinds[k] then
			local east = (x - px) * wide
			local north = -(y - py) * high
			local sx = east * cosF + north * sinF
			local sy = -east * sinF + north * cosF
			local dx, dy = sx * scale, sy * scale
			if dx * dx + dy * dy <= (radiusPx - 4) ^ 2 then
				i = i + 1
				local d = miniDots[i]
				if not d then
					d = NewDot(mini)
					miniDots[i] = d
				end
				Style(d, 8, COLOR[k], 0.95)
				d:ClearAllPoints()
				d:SetPoint("CENTER", Minimap, "CENTER", dx, dy)
				d:Show()
			end
		end
	end
	MINI.drawn = i
	MINI.why = ("map %d, zoom %d %s (%.0f yd across), %s; %d of %d spots in range"):format(map, zoom,
		indoors and "indoors" or "outdoors", diameter, rotate and "rotating" or "north up", i, #list)
end

function ns.ForeverGatherMiniRedraw()
	if mini then
		pcall(MiniDraw)
	end
end

local miniBoot = CreateFrame("Frame")
miniBoot:RegisterEvent("PLAYER_ENTERING_WORLD")
miniBoot:SetScript("OnEvent", function()
	if mini or not _G.Minimap then
		return
	end
	mini = CreateFrame("Frame", nil, Minimap)
	mini:SetAllPoints(Minimap)
	mini:SetFrameLevel((Minimap:GetFrameLevel() or 1) + 5)
	mini:SetScript("OnUpdate", function(self, el)
		self.t = (self.t or 0) + el
		if self.t < 0.2 then
			return
		end
		self.t = 0
		if On() or MINI.drawn > 0 then
			pcall(MiniDraw)
		end
	end)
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
	local api, stitched = OM()
	print(("  OpenMap: %s%s"):format(api and "loaded" or "not loaded",
		api and (stitched and ", showing its stitched map" or ", showing Blizzard's map") or ""))
	print(("  world map: draws on |cffffff78%s|r, %d dots last time (%s)"):format(VIEW.mode, VIEW.drawn, VIEW.why))
	print(("  world map layer: canvas %s x %s, canvas level %s, highest frame on it %s, our layer %s, shown %s"):format(
		tostring(VIEW.w), tostring(VIEW.h), tostring(canvas and canvas.GetFrameLevel and canvas:GetFrameLevel()),
		tostring(VIEW.top), tostring(VIEW.level), tostring(overlay and overlay:IsShown())))
	local d1 = dots[1]
	if d1 and d1.IsShown and d1:IsShown() and d1.GetPoint and d1.GetWidth then
		local _, _, _, ox, oy = d1:GetPoint(1)
		print(("  first dot at %.0f, %.0f on the canvas, size %.0f"):format(ox or -1, oy or -1, d1:GetWidth() or -1))
	end
	if mini then
		pcall(MiniDraw)
	end
	print(("  minimap: %d dots (%s)"):format(MINI.drawn, MINI.why))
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
