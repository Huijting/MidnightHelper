local _, ns = ...

--[[
	ForeverTwinmap.lua — WoW Forever: MH on the second screen of Twinmap (only when the player has that addon).
	Rob via Sparring 21-12, 23 Dec 2026, letterlijk: "Doe de kleine dingen nu. Ik moet de hele dag werken".

	Three things, through Twinmap's own door for other addons (TwinmapAPI.v1, beta; docs/api.md of catubba/twinmap-forever):
	  - a feed "Do this now": the first to-do of ForeverDoNow.lua, the rest when the player opens it;
	  - one mark on Twinmap's map: the place our route arrow points at now (NativeArrow.lua ns.GetActiveArrowLead);
	  - a panel "Next boss" (Rob via Sparring 21-12, 23 Dec 2026: "Ik volg sowieso jouw advies, dus ga voorlopig maar door
	    en toon maar initiatief."): in a dungeon the next boss, what he does, the tip, the line for your role and the list
	    of bosses with what is dead (ForeverDungeonGuide.lua ns.ForeverGuideNextInfo).
	Twinmap is GPL-3.0-only and MH is MIT: only its documented functions are called, no code of it is in here.

	The player chooses all three in Twinmap itself (the feed under Feeds > Choose, the mark under the map's Filters, the
	panel under Edit layout > Add panel > From your addons), so MH has no switch of its own. How to add the panel stands at
	the foot of our boss guide, only while Twinmap is loaded and the panel was never opened (ns.ForeverTwinmapPanelHint). Twinmap sends nothing of other addons in a fight; what changed goes after it.
	Without Twinmap, or with an API that changed, this file does nothing and raises no error: every call is fenced.
	/mh twinmap = is Twinmap there, are we signed up, what goes out now, and why nothing does.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local MAX_LINES = 12 -- a feed's `lines` holds 12 at most (api.md)
local MAX_TEXT = 600 -- signs in a panel's text block (api.md)
local MARK_ICON = "Interface\\Icons\\INV_Misc_Map_01"

local why = "not signed up yet (that happens at login)"
local api, me, feed, marks, panel
local feedWhy, marksWhy, panelWhy = "not made", "not made", "not made"
local lastInfo -- the newest list of ForeverDoNow.lua, handed over by its Update
local lastTarget -- the arrow target Twinmap was last told about
local lastSign -- the state of the dungeon Twinmap was last told about
local builds = 0 -- how often Twinmap asked for the panel this session

--- Plain text. Twinmap takes pictures out of a text, so a price in coins would arrive as bare numbers ("1 20 5"): the
--- coins become the client's own letters first.
local COIN = {
	Gold = { "GOLD_AMOUNT_SYMBOL", "g" },
	Silver = { "SILVER_AMOUNT_SYMBOL", "s" },
	Copper = { "COPPER_AMOUNT_SYMBOL", "c" },
}
local function Clean(s)
	if type(s) ~= "string" or (issecretvalue and issecretvalue(s)) then
		return nil
	end
	s = s:gsub("|T(.-)|t", function(art)
		local c = COIN[art:match("UI%-(%a+)Icon") or ""]
		if not c then
			return ""
		end
		local own = _G[c[1]]
		return type(own) == "string" and own ~= "" and own or c[2]
	end)
	s = s:gsub("|A.-|a", ""):gsub("|H.-|h(.-)|h", "%1"):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|n", " ")
	s = s:gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "")
	return s ~= "" and s or nil
end

--- The to-dos and the tips of the newest list as plain text, or nil and why. The order of the small window: free talent
--- point, upgrades, the rest.
local function Lists()
	if type(lastInfo) ~= "table" then
		return nil, "Do this now has made no list yet (a few seconds after login)"
	end
	local todo, tips = { {}, {}, {} }, {}
	for _, it in ipairs(lastInfo.items or {}) do
		local text = Clean(it.text)
		if text then
			local list = it.tip and tips or todo[(it.kind == "talent" and 1) or (it.kind == "wear" and 2) or 3]
			list[#list + 1] = text
		end
	end
	local all = {}
	for _, list in ipairs(todo) do
		for _, text in ipairs(list) do
			all[#all + 1] = text
		end
	end
	return all, tips
end

--- The first to-do as plain text and how many there are; nil and why when there is none (Broker.lua, the info bar text).
function ns.ForeverDoNowFirst()
	local all, tips = Lists()
	if not all then
		return nil, tips
	end
	if not all[1] then
		return nil, "nothing to do now"
	end
	return all[1], #all
end

--- What the feed says now, or nil and why.
local function FeedData()
	local all, tips = Lists()
	if not all then
		return nil, tips
	end
	local out, lines = {}, {}
	if #all > 0 then
		out.value, out.tone = all[1], "accent"
		out.note = #all > 1 and ("+%d"):format(#all - 1) or nil
	else
		out.value, out.tone = ns:L("FDONOW_HEAD_DONE"), "good"
	end
	local function add(text)
		if text and #lines < MAX_LINES then
			lines[#lines + 1] = text
		end
	end
	for i = 2, #all do
		add(all[i])
	end
	for _, text in ipairs(tips) do
		add(text)
	end
	-- "Coming up" only when its heading and at least one line fit.
	if #lines <= MAX_LINES - 2 and #(lastInfo.soon or {}) > 0 then
		add(ns:L("FDONOW_HEAD_SOON"))
		for _, s in ipairs(lastInfo.soon) do
			add(Clean(s))
		end
	end
	out.lines = lines
	return out
end

--- Where our arrow points now as { map, x, y (0-1), name }, or nil and why.
local function Target()
	local lead = ns.GetActiveArrowLead and ns.GetActiveArrowLead()
	if not lead then
		return nil, "our route arrow has no target now"
	end
	local map, x, y = tonumber(lead.mapID), tonumber(lead.x), tonumber(lead.y)
	if not (map and x and y) or x < 0 or x > 100 or y < 0 or y > 100 then
		return nil, "the arrow's target has no usable place on a map"
	end
	return { map = map, x = x / 100, y = y / 100, name = Clean(lead.name) }
end

local function BuildMarks(map)
	local t = Target()
	if not t or t.map ~= map then
		return {}
	end
	return { { key = "arrow", x = t.x, y = t.y, title = t.name } }
end

--- At most MAX_TEXT signs, cut on a whole UTF-8 sign.
local function Cut(s)
	local n = 0
	for at in s:gmatch("()[\1-\127\194-\244]") do
		n = n + 1
		if n == MAX_TEXT then
			return s:find("[\1-\127\194-\244]", at + 1) and (s:sub(1, at - 1) .. "…") or s
		end
	end
	return s
end

--- The panel "Next boss" as Twinmap blocks: a new list every time, {} = nothing to show (Twinmap then shows `empty`).
--- @return blocks, why they are empty
local function PanelBlocks()
	if not ns.ForeverGuideNextInfo then
		return {}, "the boss guide is not loaded"
	end
	local info, no = ns.ForeverGuideNextInfo()
	if not info then
		return {}, no
	end
	local blocks = {}
	local function text(s, tone)
		s = Clean(s)
		if s then
			blocks[#blocks + 1] = { type = "text", text = Cut(s), tone = tone }
		end
	end
	local name = Clean(info.dungeon)
	if name then
		blocks[1] = { type = "heading", text = name }
	end
	local b = info.next
	if b then
		-- The wing behind the name: before the first kill MH cannot know which wing you came for.
		text(ns:L("FDG_NEXT_FMT"):format(b.name .. (b.part and (" (" .. b.part .. ")") or "")), "accent")
		for _, line in ipairs(b.does) do
			text(line)
		end
		text(b.tip, "good")
		text(b.role, "warn")
		text(b.one, "dim")
	elseif info.allDown then
		text(ns:L("FDG_ALL_DOWN"), "good")
	end
	local rows = {}
	for _, x in ipairs(info.bosses) do
		rows[#rows + 1] = {
			key = "boss" .. x.index,
			what = Clean(x.name) or "?",
			note = x.rare and Clean((ns:L("FDG_RARE"):gsub("^%((.*)%)$", "%1"))) or nil,
			done = x.dead,
			tone = x.isNext and "accent" or nil,
			group = x.part and Clean(x.part) or nil,
		}
	end
	blocks[#blocks + 1] = { type = "list", key = "bosses", rows = rows }
	return blocks
end

--- How to add the panel, for the foot of our boss guide; nil without Twinmap, or once the panel was opened.
function ns.ForeverTwinmapPanelHint()
	if not panel or (type(ns.db) == "table" and ns.db.foreverTwinPanelSeen) then
		return nil
	end
	return ns:L("FTWIN_BOSS_HINT_FMT"):format(ns:L("FTWIN_BOSS_TITLE"))
end

--- Calls a method of something Twinmap gave us. @return ok, result
local function Ask(obj, method)
	local fn = type(obj) == "table" and obj[method]
	if type(fn) ~= "function" then
		return false
	end
	return pcall(fn, obj)
end

--- ForeverDoNow.lua hands over its list at every update: Twinmap then only reads a finished list, no work of ours in it.
function ns.ForeverTwinmapDoNow(info)
	lastInfo = info
	Ask(feed, "Changed")
	if ns.RefreshBrokerText then
		ns.RefreshBrokerText() -- the same first to-do for an info bar (Broker.lua)
	end
end

--- Makes one surface. @return the handle or nil, and what became of it
local function Make(kind, method, key, def)
	local okH, has = pcall(api.Has, kind)
	if not (okH and has) then
		return nil, "this Twinmap has no " .. kind
	end
	if type(me[method]) ~= "function" then
		return nil, "Twinmap gave no " .. method .. " function"
	end
	local ok, made, reason = pcall(me[method], me, key, def)
	if not ok then
		return nil, "error: " .. tostring(made)
	end
	if type(made) ~= "table" then
		return nil, "refused: " .. tostring(reason)
	end
	return made, "made"
end

local function SignUp()
	local root = _G.TwinmapAPI
	api = type(root) == "table" and root.v1
	if type(api) ~= "table" then
		api = nil
		why = root == nil and "Twinmap is not loaded" or "this Twinmap has no TwinmapAPI.v1"
		return
	end
	if type(api.Register) ~= "function" or type(api.Has) ~= "function" then
		why = "TwinmapAPI.v1 changed: Register or Has is gone"
		return
	end
	local ok, got, reason = pcall(api.Register, "MidnightHelper", { title = "Midnight Helper" })
	if not ok or type(got) ~= "table" then
		why = "Twinmap refused us: " .. tostring(ok and reason or got)
		return
	end
	me, why = got, "signed up"
	feed, feedWhy = Make("feed", "Feed", "donow", {
		title = ns:L("FDONOW_TITLE"),
		about = ns:L("FTWIN_FEED_ABOUT"),
		read = function()
			return (FeedData())
		end,
	})
	marks, marksWhy = Make("marks", "Marks", "arrow", {
		title = ns:L("FTWIN_MARKS_TITLE"),
		about = ns:L("FTWIN_MARKS_ABOUT"),
		icon = MARK_ICON,
		build = BuildMarks,
	})
	panel, panelWhy = Make("panel", "Panel", "nextboss", {
		title = ns:L("FTWIN_BOSS_TITLE"),
		about = ns:L("FTWIN_BOSS_ABOUT"),
		empty = ns:L("FTWIN_BOSS_EMPTY"),
		build = function()
			builds = builds + 1
			if type(ns.db) == "table" then
				ns.db.foreverTwinPanelSeen = true -- he found it: the hint in the boss guide goes away
			end
			return (PanelBlocks())
		end,
	})
	if (marks or panel) and C_Timer and C_Timer.NewTicker then
		-- The arrow has no event of its own; its target is a cached table, so a look a second costs next to nothing. The
		-- dungeon goes the same way: one look sees a kill (both ways the guide sees one), a new role and a new place.
		C_Timer.NewTicker(1, function()
			if panel and ns.ForeverGuideNextSign then
				local ok, sign = pcall(ns.ForeverGuideNextSign)
				if ok and sign ~= lastSign then
					lastSign = sign
					Ask(panel, "Changed")
				end
			end
			local t = Target()
			local now = t and ("%d:%.4f:%.4f:%s"):format(t.map, t.x, t.y, tostring(t.name)) or ""
			if now ~= lastTarget then
				lastTarget = now
				Ask(marks, "Changed")
			end
		end)
	end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function(self)
	self:UnregisterAllEvents()
	SignUp()
end)

--- /mh twinmap
function ns.ForeverTwinmapSlash()
	print(PREFIX .. ("Twinmap: loaded %s; signed up %s (%s)."):format(_G.TwinmapAPI ~= nil and "yes" or "no", me and "yes" or "no", why))
	if not me then
		print("  Nothing goes to Twinmap.")
		return
	end
	local okC, connected = pcall(api.IsConnected)
	connected = okC and connected == true
	print(("  Twinmap app listening: %s; in a fight: %s (Twinmap holds everything back until the fight ends)."):format(
		connected and "yes" or "no", InCombatLockdown and InCombatLockdown() and "yes" or "no"))
	local function open(handle, where)
		local ok, shown = Ask(handle, "IsShown")
		if ok and shown then
			return "shown in the app"
		end
		return connected and ("not shown: " .. where) or "not shown: the app is not listening"
	end

	if feed then
		print("  Feed: " .. open(feed, "choose it in the app, Feeds panel > Choose"))
		local d, no = FeedData()
		if d then
			print(("    now: %s %s"):format(d.value, d.note or ""))
			for _, l in ipairs(d.lines) do
				print("    - " .. l)
			end
		else
			print("    nothing: " .. no)
		end
	else
		print("  Feed: " .. feedWhy)
	end

	if marks then
		print("  Mark: " .. open(marks, "switch the layer on in the app, map > Filters"))
		local t, no = Target()
		if t then
			print(("    now: %s (map %d, %.1f, %.1f); only drawn while Twinmap shows that map"):format(
				t.name or "?", t.map, t.x * 100, t.y * 100))
		else
			print("    nothing: " .. no)
		end
	else
		print("  Mark: " .. marksWhy)
	end

	if panel then
		print("  Panel: " .. open(panel, "add it in the app, Edit layout > Add panel > From your addons"))
		print(("    Twinmap asked for it %d time(s) this session"):format(builds))
		local ok, blocks, no = pcall(PanelBlocks)
		if not ok then
			print("    error: " .. tostring(blocks))
		elseif #blocks == 0 then
			print("    nothing: " .. tostring(no))
		else
			local info = ns.ForeverGuideNextInfo()
			print(("    now: map %d; %s; role line: %s"):format(info.map, info.open and "a run is open" or "no open run, so only the list",
				info.roleWhy or "no next boss"))
			for _, bl in ipairs(blocks) do
				if bl.type ~= "list" then
					print("    - " .. bl.text)
				else
					for _, r in ipairs(bl.rows) do
						print(("    %s %s"):format(r.done and "[x]" or "[ ]", r.what))
					end
				end
			end
		end
	else
		print("  Panel: " .. panelWhy)
	end
	print("  What Twinmap itself has of us: /twinmap api")
end
