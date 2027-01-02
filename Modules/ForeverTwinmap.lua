local _, ns = ...

--[[
	ForeverTwinmap.lua — WoW Forever: MH on the second screen of Twinmap (only when the player has that addon).
	Rob via Sparring 21-12, 23 Dec 2026, letterlijk: "Doe de kleine dingen nu. Ik moet de hele dag werken".

	Six things, through Twinmap's own door for other addons (TwinmapAPI.v1, beta; docs/api.md of catubba/twinmap-forever):
	  - a feed "Do this now": the first to-do of ForeverDoNow.lua, the rest when the player opens it;
	  - one mark on Twinmap's map: the place our route arrow points at now (NativeArrow.lua ns.GetActiveArrowLead);
	  - a panel "Next boss" (Rob via Sparring 21-12, 23 Dec 2026: "Ik volg sowieso jouw advies, dus ga voorlopig maar door
	    en toon maar initiatief."): in a dungeon the next boss, what he does, the tip, the line for your role and the list
	    of bosses with what is dead (ForeverDungeonGuide.lua ns.ForeverGuideNextInfo);
	  - a panel "What to press" (Rob via Sparring 21-12, 23 Dec 2026: "ja, Do this now staat er nu bij zie screen, ik zou
	    graag what to press erbij willen :)"): our own panel's content (ForeverHowToPlay.lua ns.ForeverOrderInfo), as a
	    cheat sheet: it stands still in a fight, so Keep on is the whole list there, and the role's name is on it;
	  - a panel "Do this now": the same list as the feed, with whole sentences. It is there for the tab below: a tab can only
	    hold panels, and which feed the Feeds panel shows is the player's pick (Api.lua, read 2 Jan 2027);
	  - a ready-made tab (a "workspace") with the map and our three panels, added with one click (Rob via Sparring 02-01,
	    2 Jan 2027: "Ja, begin maar met plan één."). TAB_COLUMNS below.
	Next boss and What to press have buttons (Rob via Sparring 21-12, 23 Dec 2026: with our own panel off "dan kan ik niet meer kiezen
	tussen beer, kat, healer en die andere vorm ... Kunnen wij dat ook?"): your role, through the same doors as our own
	buttons (ns.ForeverOrderRoleClick, ns.ForeverGuideRoleClick; no second store), and "to my trainer" when he can teach you
	something now. Same rule as our own buttons: the switch "Role buttons" off = none here either (then a pick does nothing).
	A click comes from the app, not from the game: nothing protected may be called, and Twinmap holds it until a fight ends.
	What the app does with a text (its Ext.svelte, 23 Dec 2026): a row's name and note stay on ONE line and are cut off, a
	text block wraps. So a sentence never goes in a note here. A button has no pressed look: the shown role gets a tick.
	Twinmap is GPL-3.0-only and MH is MIT: only its documented functions are called, no code of it is in here.

	The player chooses all of it in Twinmap itself (the feed under Feeds > Choose, the mark under the map's Filters, the
	panels under Edit layout > Add panel > From your addons, the tab under Edit layout > + > From your addons), so MH has no switch of its own. How to add the panel stands at
	the foot of our boss guide, only while Twinmap is loaded and the panel was never opened (ns.ForeverTwinmapPanelHint). Twinmap sends nothing of other addons in a fight; what changed goes after it.
	Without Twinmap, or with an API that changed, this file does nothing and raises no error: every call is fenced.
	/mh twinmap = is Twinmap there, are we signed up, what goes out now, and why nothing does.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
-- Our name inside Twinmap (Rob, 2 Jan 2027): Twinmap is for Forever only, so there we carry the name of the Forever addon.
local TWIN_TITLE = "Midnight Helper Forever"
local MAX_LINES = 12 -- a feed's `lines` holds 12 at most (api.md)
local MAX_TEXT = 600 -- signs in a panel's text block (api.md)
local MARK_ICON = "Interface\\Icons\\INV_Misc_Map_01"

local why = "not signed up yet (that happens at login)"
local MAX_SAY = 200 -- signs in what act gives back when it did not go (as a row's note)
local MAX_BLOCKS = 30 -- how many blocks a panel may have, says api.md
local TICK = "\226\156\147 " -- in front of the role that is shown now
--- The ready-made tab. Once the player added it, it is theirs and a later version changes nothing in it: get it right here.
--- Two columns, for a third gets too narrow in a small app window (it does not stack them). Next boss is a tab behind What
--- to press: it is empty outside a dungeon, and What to press is long.
local TAB_COLUMNS = {
	{ width = 65, "map" },
	{ width = 35, { height = 35, "my:donow" }, { height = 65, "my:press", "my:nextboss" } },
}
local PRESS_EVERY = 5-- seconds: keys on your bars have no signal of ours, so then we look again (as our own panel does)
local api, me, feed, marks, panel, press, todo, tab
local feedWhy, marksWhy, panelWhy, pressWhy = "not made", "not made", "not made", "not made"
local todoWhy, tabWhy = "not made", "not made"
local todoBuilds = 0 -- how often Twinmap asked for the panel Do this now
local lastInfo -- the newest list of ForeverDoNow.lua, handed over by its Update
local lastTarget -- the arrow target Twinmap was last told about
local lastSign -- the state of the dungeon Twinmap was last told about
local builds = 0 -- how often Twinmap asked for the panel this session
local pressBuilds = 0 -- the same for What to press
local pressInfo, pressNo = nil, "not looked yet" -- the last answer of ns.ForeverOrderInfo
local pressAt, pressSign -- when that was, and what Twinmap was last told about
local pressDirty = true -- something of it may have changed (ns.ForeverTwinmapOrderChanged)
local canAct = false -- does this Twinmap know buttons? (api.Has("actions"))
local clicks, lastClick = 0, nil -- the clicks that came from the app this session, and what became of the last one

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

--- At most `most` signs (MAX_TEXT), cut on a whole UTF-8 sign.
local function Cut(s, most)
	local n = 0
	for at in s:gmatch("()[\1-\127\194-\244]") do
		n = n + 1
		if n == (most or MAX_TEXT) then
			return s:find("[\1-\127\194-\244]", at + 1) and (s:sub(1, at - 1) .. "…") or s
		end
	end
	return s
end

--- The to-dos and the tips of the newest list as plain text, or nil and why. The order of the small window: free talent
--- point, upgrades, the rest.
--- @param noStats leave the best stats out of the tips
local function Lists(noStats)
	if type(lastInfo) ~= "table" then
		return nil, "Do this now has made no list yet (a few seconds after login)"
	end
	local byKind, tips = { {}, {}, {} }, {}
	for _, it in ipairs(lastInfo.items or {}) do
		local text = Clean(it.text)
		if text and not (noStats and it.kind == "stats") then
			local list = it.tip and tips or byKind[(it.kind == "talent" and 1) or (it.kind == "wear" and 2) or 3]
			list[#list + 1] = text
		end
	end
	local all = {}
	for _, list in ipairs(byKind) do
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
		out.value, out.tone = ns.ForeverDoNowHead(lastInfo), "good"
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

--- The panel "Do this now" as Twinmap blocks: the same list as the feed, but every line whole (a text block wraps), and
--- without the best stats: What to press has them, right under it in our tab (Sparring 02-01, Rob's screenshot).
--- @return blocks, why they are empty
local function DoNowBlocks()
	local all, tips = Lists(true)
	if not all then
		return {}, tips
	end
	local blocks = {}
	local function add(text, tone, room)
		if text and #blocks < MAX_BLOCKS - (room or 0) then
			blocks[#blocks + 1] = { type = "text", text = Cut(text), tone = tone }
		end
	end
	if #all == 0 then
		add((ns.ForeverDoNowHead(lastInfo)), "good")
	end
	for i, text in ipairs(all) do
		add(text, i == 1 and "accent" or nil)
	end
	for _, text in ipairs(tips) do
		add(text, "dim")
	end
	-- "Coming up" only when its heading and at least one line fit, as in the feed.
	if #blocks <= MAX_BLOCKS - 2 and #(lastInfo.soon or {}) > 0 then
		blocks[#blocks + 1] = { type = "heading", text = Clean(ns:L("FDONOW_HEAD_SOON")) }
		for _, s in ipairs(lastInfo.soon) do
			add(Clean(s))
		end
	end
	return blocks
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

--- Buttons as one block. No block at all when there are none, or when this Twinmap does not know buttons.
local function AddButtons(blocks, items)
	if canAct and #items > 0 then
		blocks[#blocks + 1] = { type = "actions", items = items }
	end
end

--- The role buttons: `id` is the field with what our own button hands over. "Automatic" only while you picked one.
local function RoleItems(roles, id, picked)
	local items = {}
	for i, r in ipairs(roles or {}) do
		items[i] = { key = "role:" .. r[id], label = (r.shown and TICK or "") .. (Clean(r.label) or "?") }
	end
	if picked and #items > 0 then
		items[#items + 1] = { key = "auto", label = ns:L("FTWIN_BTN_AUTO") }
	end
	return items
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
		AddButtons(blocks, RoleItems(info.roles, "role", info.picked))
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

--- The panel "What to press" as Twinmap blocks: a new list every time, {} = nothing to show.
local function PressBlocks(info)
	local blocks = {}
	if not info then
		return blocks
	end
	local function text(s, tone)
		s = Clean(s)
		if s then
			blocks[#blocks + 1] = { type = "text", text = Cut(s), tone = tone }
		end
	end
	-- The name goes along with the id: Twinmap shows it when it does not know the spell itself.
	local function what(r)
		local name = Clean(r.name) or "?"
		return (r.item and { item = r.item, text = name }) or (r.spell and { spell = r.spell, text = name }) or name
	end
	local function list(key, title, rows)
		if #rows > 0 then
			blocks[#blocks + 1] = { type = "list", key = key, title = Clean(title), rows = rows }
		end
	end
	local function spells(key, title, from)
		local rows, notes = {}, {}
		for i, r in ipairs(from) do
			rows[i] = { key = key .. i, what = what(r), value = Clean(r.key) }
			local note = Clean(r.note)
			if note then
				notes[#notes + 1] = (Clean(r.name) or "?") .. ": " .. note
			end
		end
		list(key, title, rows)
		for _, n in ipairs(notes) do
			text(n, "dim")
		end
	end
	blocks[1] = { type = "heading", text = Clean(info.title) or "?" }
	if info.role then
		text(info.role .. (info.auto and (" (" .. ns:L("FORDER_ROLE_AUTO_WORD") .. ")") or ""), "accent")
	end
	AddButtons(blocks, RoleItems(info.roles, "i", info.picked))
	local function trainer()
		if info.train then
			AddButtons(blocks, { { key = "trainer", label = ns:L("HOME_FOREVER_BTN_GO") } })
		end
	end
	if info.text then
		text(info.text)
		text(info.stats, "dim")
		trainer()
		return blocks
	end
	spells("keep", info.keepTitle, info.keep)
	for i, o in ipairs(info.orders) do
		spells("order" .. i, o.title, o.rows)
	end
	for _, n in ipairs(info.notes) do
		text(n)
	end
	text(info.stats, "dim") -- the best stats of the shown role, under its order
	-- A situation: its spells with their keys, and under them the whole sentence as a text that wraps. A key that stands
	-- in the row is not said again in the sentence ("Kick (E) stops it" -> "Kick stops it").
	if #info.situ > 0 then
		blocks[#blocks + 1] = { type = "heading", text = Clean(info.situTitle) or "?" }
	end
	local room = MAX_BLOCKS - #info.foot - 1 -- 1: the trainer's button
	for i, s in ipairs(info.situ) do
		local line, rows, seen = Clean(s.text), {}, {}
		-- Two blocks each; when they would not all fit, the last ones go without their row (then the keys stay in the text).
		if #blocks + 2 + (#info.situ - i) <= room then
			for j, r in ipairs(s.rows) do
				local key = Clean(r.key)
				local id = tostring(r.name) .. tostring(key)
				if not seen[id] then
					seen[id] = true
					rows[#rows + 1] = { key = "situ" .. i .. "-" .. j, what = what(r), value = key }
					if key and line then
						line = line:gsub("%s*%(" .. key:gsub("%p", "%%%0") .. "%)", "")
					end
				end
			end
		end
		list("situ" .. i, nil, rows)
		text(line)
	end
	for _, s in ipairs(info.foot) do
		text(s, "dim")
	end
	trainer()
	return blocks
end

--- One text that differs when anything on the panel differs.
local function PressSign(info, no)
	if not info then
		return "nothing: " .. tostring(no)
	end
	local out = { info.title, tostring(info.role), tostring(info.auto), tostring(info.text), tostring(info.keepTitle),
		tostring(info.picked), tostring(info.train), tostring(info.stats) }
	for _, r in ipairs(info.roles) do
		out[#out + 1] = r.i .. "=" .. r.label
	end
	local function add(rows)
		for _, r in ipairs(rows) do
			out[#out + 1] = ("%s=%s=%s=%s"):format(tostring(r.name), tostring(r.item or r.spell), tostring(r.key), tostring(r.note))
		end
	end
	add(info.keep)
	for _, o in ipairs(info.orders) do
		out[#out + 1] = o.title
		add(o.rows)
	end
	for _, n in ipairs(info.notes) do
		out[#out + 1] = n
	end
	for _, s in ipairs(info.situ) do
		out[#out + 1] = s.text
		add(s.rows)
	end
	for _, s in ipairs(info.foot) do
		out[#out + 1] = s
	end
	return table.concat(out, "\n")
end

--- Can the class trainer teach you something now, and do we know where he stands? @return true or false, and why
local function TrainerNow()
	if not (ns.ForeverTrainerCompute and ns.ForeverTrainerGo and ns.ForeverProfTrainerNearest) then
		return false, "the trainer list is not loaded"
	end
	local ok, out = pcall(ns.ForeverTrainerCompute, UnitLevel and UnitLevel("player") or 1)
	local n = ok and type(out) == "table" and #(out.now or {}) or 0
	if n == 0 then
		return false, ok and "nothing to learn now" or ("error: " .. tostring(out))
	end
	local okN, best = pcall(ns.ForeverProfTrainerNearest) -- no profession = the class trainer, the one ForeverTrainerGo takes
	if not (okN and best) then
		return false, n .. " to learn, but Midnight Helper knows no trainer to send you to"
	end
	return true, n .. " to learn"
end

--- Asks What to press again.
local function PressRead()
	pressDirty, pressAt = false, GetTime()
	if not ns.ForeverOrderInfo then
		pressInfo, pressNo = nil, "How you play is not loaded"
		return
	end
	local ok, info, no = pcall(ns.ForeverOrderInfo)
	pressInfo, pressNo = ok and info or nil, ok and no or ("error: " .. tostring(info))
	if pressInfo then
		pressInfo.train, pressInfo.trainWhy = TrainerNow()
	end
end

--- Old enough to look again? Never in a fight: Twinmap sends nothing then, and what we have is what you went in with.
local function PressStale()
	if pressAt and InCombatLockdown and InCombatLockdown() then
		return false
	end
	return pressDirty or not pressAt or GetTime() - pressAt >= PRESS_EVERY
end

--- ForeverHowToPlay.lua says that our own panel was drawn again: a level, a spell, a form, a role, your group.
function ns.ForeverTwinmapOrderChanged()
	pressDirty = true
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
	Ask(todo, "Changed")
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

--- One click from the app, for both panels. Twinmap only hands over a key that the panel shows now, never in a fight.
--- @return nothing when it went, or false and a sentence for the player (what api.md asks of `act`)
local function Act(where, key, role, auto)
	clicks = clicks + 1
	lastClick = { at = GetTime(), where = where, key = tostring(key), what = "?" }
	local function done(what, ok, say)
		lastClick.what = what
		if ok == false then
			return false, say
		end
	end
	local id = type(key) == "string" and key:match("^role:(.+)$")
	local ok, a, b, c = pcall(function()
		if id then
			return role(id)
		elseif key == "auto" then
			return auto()
		elseif key == "trainer" and where == "press" then
			if ns.ForeverTrainerGo() then
				return "the arrow points at your trainer"
			end
			return "no arrow was set (chat says why)", false,
				ns._mhWaypointYielded and Cut(Clean(ns:L("ARROW_FGUIDE_YIELD")) or "", MAX_SAY) or nil
		end
		return "a button we do not have", false
	end)
	if not ok then
		lastClick.what = "error: " .. tostring(a)
		error(a, 0) -- Twinmap keeps it and tells the player that it did not go
	end
	return done(a, b, c)
end

local function ActPress(key)
	return Act("press", key, function(id)
		ns.ForeverOrderRoleClick(tonumber(id))
		PressRead()
		return "role now: " .. tostring(pressInfo and pressInfo.role) .. (pressInfo and pressInfo.auto and " (automatic)" or " (your pick)")
	end, function()
		PressRead()
		local picked = pressInfo and pressInfo.picked
		if picked then
			ns.ForeverOrderRoleClick(picked) -- the picked one again = automatic, as on our own panel
			PressRead()
		end
		return "role now: " .. tostring(pressInfo and pressInfo.role) .. " (automatic)"
	end)
end

local function ActBoss(key)
	local function now()
		local picked = ns.ForeverGuidePickedRole()
		return "role now: " .. tostring((ns.ForeverGuideMyRole())) .. (picked and " (your pick)" or " (automatic)")
	end
	return Act("nextboss", key, function(id)
		ns.ForeverGuideRoleClick(id)
		return now()
	end, function()
		local picked = ns.ForeverGuidePickedRole()
		if picked then
			ns.ForeverGuideRoleClick(picked)
		end
		return now()
	end)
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
	-- The id stays "MidnightHelper": Twinmap builds the ids of the panels a player added from it. Only the title may change.
	local ok, got, reason = pcall(api.Register, "MidnightHelper", { title = TWIN_TITLE })
	if not ok or type(got) ~= "table" then
		why = "Twinmap refused us: " .. tostring(ok and reason or got)
		return
	end
	me, why = got, "signed up"
	local okA, has = pcall(api.Has, "actions")
	canAct = okA and has == true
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
		act = canAct and ActBoss or nil,
	})
	press, pressWhy = Make("panel", "Panel", "press", {
		title = ns:L("FORDER_BTN"),
		about = ns:L("FTWIN_PRESS_ABOUT"),
		empty = ns:L("FTWIN_PRESS_EMPTY"),
		build = function()
			pressBuilds = pressBuilds + 1
			if PressStale() then
				PressRead()
			end
			pressSign = PressSign(pressInfo, pressNo)
			return PressBlocks(pressInfo)
		end,
		act = canAct and ActPress or nil,
	})
	todo, todoWhy = Make("panel", "Panel", "donow", {
		title = ns:L("FDONOW_TITLE"),
		about = ns:L("FTWIN_FEED_ABOUT"),
		build = function()
			todoBuilds = todoBuilds + 1
			return (DoNowBlocks())
		end,
	})
	-- Last: Twinmap leaves out a panel that is not there.
	tab, tabWhy = Make("workspace", "Workspace", "main", {
		title = TWIN_TITLE,
		about = ns:L("FTWIN_TAB_ABOUT"),
		columns = TAB_COLUMNS,
	})
	if (marks or panel or press) and C_Timer and C_Timer.NewTicker then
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
			-- What to press: only while the app shows it, at most once a second and only when something may have changed.
			if press and PressStale() then
				local ok, shown = Ask(press, "IsShown")
				if not ok or shown then
					PressRead()
					if PressSign(pressInfo, pressNo) ~= pressSign then
						Ask(press, "Changed")
					end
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
	print(("  Buttons: %s; clicks from the app this session: %d"):format(canAct and "yes" or "this Twinmap has none", clicks))
	if lastClick then
		print(("    last click: [%s] on %s, %d s ago: %s"):format(lastClick.key, lastClick.where,
			math.floor(GetTime() - lastClick.at), lastClick.what))
	end
	local function buttons(bl)
		local out = {}
		for i, it in ipairs(bl.items) do
			out[i] = "[" .. it.label .. "]"
		end
		print("    buttons: " .. table.concat(out, " "))
	end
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
			if not info.roles then
				print("    no role buttons: " .. tostring(info.rolesWhy or "no next boss"))
			end
			for _, bl in ipairs(blocks) do
				if bl.type == "actions" then
					buttons(bl)
				elseif bl.type ~= "list" then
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

	if press then
		print("  Panel What to press: " .. open(press, "add it in the app, Edit layout > Add panel > From your addons"))
		print(("    Twinmap asked for it %d time(s) this session"):format(pressBuilds))
		if PressStale() then
			PressRead()
		end
		local ok, blocks = pcall(PressBlocks, pressInfo)
		if not ok then
			print("    error: " .. tostring(blocks))
		elseif #blocks == 0 then
			print("    nothing: " .. tostring(pressNo))
		else
			print(("    read %d s ago; role: %s (%s)"):format(math.floor(GetTime() - pressAt), tostring(pressInfo.role), tostring(pressInfo.roleWhy)))
			if #pressInfo.roles == 0 then
				print("    no role buttons: " .. (ns.IsForeverOrderRoleButtonsOn() and "under level 10, fewer than 2 roles playable now, or not this class"
					or "switched off (Role buttons, /mh order roles on)"))
			end
			print(("    trainer button: %s (%s)"):format(pressInfo.train and "yes" or "no", tostring(pressInfo.trainWhy)))
			for _, bl in ipairs(blocks) do
				if bl.type == "actions" then
					buttons(bl)
				elseif bl.type ~= "list" then
					print("    - " .. bl.text)
				else
					if bl.title then
						print("    " .. bl.title .. ":")
					end
					for _, r in ipairs(bl.rows) do
						print(("      %s  [%s]"):format(type(r.what) == "table" and r.what.text or r.what, r.value or ""))
					end
				end
			end
		end
	else
		print("  Panel What to press: " .. pressWhy)
	end
	if todo then
		print("  Panel Do this now: " .. open(todo, "add it in the app, Edit layout > Add panel > From your addons"))
		print(("    Twinmap asked for it %d time(s) this session"):format(todoBuilds))
		local ok, blocks, no = pcall(DoNowBlocks)
		if not ok then
			print("    error: " .. tostring(blocks))
		elseif #blocks == 0 then
			print("    nothing: " .. tostring(no))
		else
			print(("    now: %d block(s): the list of the feed above, without the best stats (those are in What to press)"):format(#blocks))
		end
	else
		print("  Panel Do this now: " .. todoWhy)
	end

	-- Twinmap tells no addon whether the player added the tab, so neither can we.
	if tab then
		print("  Ready-made tab: offered. Add it in the app on your PC: Edit layout > the + next to the tabs > From your addons > " .. TWIN_TITLE)
		print("    Twinmap does not tell us whether you added it. It holds 6 tabs at most; a tablet or phone does not get the offer.")
		for _, p in ipairs({ { todo, "Do this now" }, { press, "What to press" }, { panel, "Next boss" } }) do
			if not p[1] then
				print("    missing in it: " .. p[2])
			end
		end
	else
		print("  Ready-made tab: not offered: " .. tabWhy)
	end
	print("  What Twinmap itself has of us: /twinmap api")
end
