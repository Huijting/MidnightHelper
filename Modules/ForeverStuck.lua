local _, ns = ...

--[[
	ForeverStuck.lua — WoW Forever: "I'm stuck on a quest". A window with every quest in your log: its goals (the client's
	own objective text, with your progress), and the nearest place to go, with "Show the way".

	Day plan of Sparring 11-12 (11 Dec 2026), job 3; Rob gave a free hand ("ik ga nu werken en ben vanavond pas weer
	terug, dus we kunnen voorlopig alleen maar dingen bouwen :)"). The plan: per quest in your log on request: goal,
	place (through the QuestieDB runtime link), drop chance only when MH has it itself (it has none: none shown). Offering
	it by itself (~20 min without progress, at most once per quest, never in a fight / dead / an instance) is OFF by
	default.
	Places, in this order:
	  1. QuestieDB, read live when the player has it (ns.ForeverQuestieQuestSpot, ForeverQuestieDB.lua): the nearest spawn
	     of what the quest asks for, or whoever takes it when it is complete. MH ships none of its data.
	  2. The game's own quest marker on the map you stand on (C_QuestLog.GetQuestsOnMap; GEMETEN 6 Dec 2026 in Forever:
	     it gives x/y; GetNextWaypoint gives nil there, so it is not used).
	  3. Nothing: the row says MH knows no place.
	Rob said NO to "the next quest step" on 6 Dec ("we zijn geen levelingsguide"): this only answers when you ask, or, with
	the switch on, offers once when a quest has not moved for a long time.
	Open: the Tools list of the overview, the offer's button, or /mh stuck. /mh stuck check = per quest what MH decides
	and why; /mh stuck offer on|off = the switch (also in Quiet helpers).
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local S = ns.ForeverStyle
local W, H = 600, 520
local STUCK_AFTER = 20 * 60 -- seconds without progress on a quest before the offer (switch on)
local OFFER_FOR = 10 * 60 -- how long the offer stays in "Do this now"

--------------------------------------------------------------------------------
-- Reading the log
--------------------------------------------------------------------------------
local function Readable(v)
	return v ~= nil and not (issecretvalue and issecretvalue(v))
end

local function ZoneName(id)
	local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(id)
	return info and info.name or ("#" .. tostring(id))
end

--- The game's own marker for this quest on the map you are on: m, x, y (0-100) or nil.
local function GameMarker(q)
	if not (C_QuestLog and C_QuestLog.GetQuestsOnMap and C_Map and C_Map.GetBestMapForUnit) then
		return nil
	end
	local okM, map = pcall(C_Map.GetBestMapForUnit, "player")
	if not (okM and map) then
		return nil
	end
	local ok, list = pcall(C_QuestLog.GetQuestsOnMap, map)
	for _, e in ipairs(ok and type(list) == "table" and list or {}) do
		if e.questID == q and type(e.x) == "number" and type(e.y) == "number" and e.x > 0 and e.y > 0 then
			return map, e.x * 100, e.y * 100
		end
	end
	return nil
end

--- Where to go for quest q: m, x, y, source ("QuestieDB" / "game"), kind ("target" / "turnin") — or nil.
local function Place(q)
	if ns.ForeverQuestieQuestSpot then
		local ok, s = pcall(ns.ForeverQuestieQuestSpot, q)
		if ok and type(s) == "table" then
			return s.m, s.x, s.y, "QuestieDB", s.kind
		end
	end
	local m, x, y = GameMarker(q)
	if m then
		return m, x, y, "game", nil
	end
	-- 11 Dec 2026 (Rob: "Dat zijn toevallig Dungeon Quest"): one of MH's own dungeon quests -> the dungeon's entrance.
	local d = ns.ForeverDungeonForQuest and ns.ForeverDungeonForQuest(q)
	if d and d.map and d.x and d.y then
		return d.map, d.x, d.y, "dungeon", nil, d
	end
	return nil
end

--- 11 Dec 2026 (day plan job 5, quest XP): the XP this quest gives, from the client itself, or nil.
--- Research A (mh-research-a) + B (mh-research), both 11 Dec: GetQuestLogRewardXP is in Forever's Wow.exe (GEMETEN), its
--- shape is `totalXp, baseXp = GetQuestLogRewardXP(questID)` (warcraft.wiki.gg, Forever column 1.60.1), and Forever
--- loads the Mainline QuestInfo.lua, whose quest log shows the FIRST return (r.636/925; the Vanilla file that sets xp =
--- 0 loads only for vanilla/tbc). Safety nets from Blizzard's own code: 0 or less = unknown (HaveQuestRewardData false
--- means "not loaded yet": ask once, the next QUEST_DATA_LOAD_RESULT refills), never "+0 XP", nothing at max level.
--- That it gives a real number in client 71346 is NOT seen in game yet (TESTLIJST has Rob's /run line).
local asked = {}
local function QuestXP(q)
	if type(GetQuestLogRewardXP) ~= "function" then
		return nil
	end
	local level, maxXP = UnitLevel and UnitLevel("player"), UnitXPMax and UnitXPMax("player")
	-- Forever's top level is 60 (the raids are level 60, ForeverRaidGuideData.lua). Not GetMaxLevelForPlayerExpansion:
	-- what it returns in Forever is not measured.
	local cap = 60
	if not (Readable(level) and Readable(maxXP)) or (type(level) == "number" and type(cap) == "number" and level >= cap) then
		return nil
	end
	local ok, xp = pcall(GetQuestLogRewardXP, q)
	if ok and type(xp) == "number" and not (issecretvalue and issecretvalue(xp)) and xp > 0 then
		local pct = (type(maxXP) == "number" and maxXP > 0) and math.floor(xp / maxXP * 100 + 0.5) or nil
		return xp, pct
	end
	if not asked[q] and C_QuestLog and C_QuestLog.RequestLoadQuestByID then
		asked[q] = true
		pcall(C_QuestLog.RequestLoadQuestByID, q)
	end
	return nil
end

local function XPText(xp, pct)
	local n = (BreakUpLargeNumbers and BreakUpLargeNumbers(xp)) or tostring(xp)
	return ns:L("FSTUCK_XP_FMT"):format(n, pct or 0)
end

--- 11 Dec 2026 (Rob via Sparring 11-12, letterlijk: "1, 2 en 7." — 7 = a "low XP" word behind "+X XP"). Sparring's
--- advice he chose: low = less than a QUARTER of what an ordinary quest at your level gives. "Ordinary" is measured from
--- the client only, never from someone else's data: the MEDIAN XP of the OTHER quests in your log whose quest level is
--- within 2 of yours, and only when at least 3 such quests have an XP number. Fewer = no measure = no label (honest
--- silence; /mh stuck check says why). The median, not the mean: one big elite quest does not make the rest look low.
--- No label at the top level (QuestXP already gives nil there).
local LOW_PART, NEAR_LEVELS, MIN_PEERS = 0.25, 2, 3
local function XPNorm(list, exceptQ)
	local me = UnitLevel and UnitLevel("player")
	if not (Readable(me) and type(me) == "number") then
		return nil, 0
	end
	local vals = {}
	for _, e in ipairs(list) do
		if e.q ~= exceptQ and type(e.level) == "number" and math.abs(e.level - me) <= NEAR_LEVELS and e.xp then
			vals[#vals + 1] = e.xp
		end
	end
	if #vals < MIN_PEERS then
		return nil, #vals
	end
	table.sort(vals)
	local n = #vals
	local mid = (n % 2 == 1) and vals[(n + 1) / 2] or (vals[n / 2] + vals[n / 2 + 1]) / 2
	return mid, n
end

local function IsLowXP(e, list)
	if not e.xp then
		return false
	end
	local norm = XPNorm(list, e.q)
	return norm ~= nil and e.xp < norm * LOW_PART
end

--- Every quest in your log: { q, title, done (complete), goals = { text, finished }, progress (number) }.
local function Quests()
	local out = {}
	if not (C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo) then
		return out
	end
	local okN, n = pcall(C_QuestLog.GetNumQuestLogEntries)
	for i = 1, (okN and tonumber(n)) or 0 do
		local okI, info = pcall(C_QuestLog.GetInfo, i)
		if okI and type(info) == "table" and not info.isHeader and info.questID and info.questID > 0 then
			local q = info.questID
			local okC, done = pcall(C_QuestLog.IsComplete or function() return false end, q)
			local e = { q = q, title = info.title or ("#" .. q), done = okC and done == true, goals = {}, progress = 0,
				level = (Readable(info.level) and type(info.level) == "number") and info.level or nil }
			e.xp, e.pct = QuestXP(q)
			if C_QuestLog.GetQuestObjectives then
				local okO, objs = pcall(C_QuestLog.GetQuestObjectives, q)
				for _, o in ipairs(okO and type(objs) == "table" and objs or {}) do
					if Readable(o.text) and type(o.text) == "string" and o.text ~= "" then
						e.goals[#e.goals + 1] = { text = o.text, finished = o.finished and true or false }
					end
					e.progress = e.progress + (tonumber(o.numFulfilled) or 0) + (o.finished and 1000 or 0)
				end
			end
			out[#out + 1] = e
		end
	end
	return out
end

--------------------------------------------------------------------------------
-- The arrow
--------------------------------------------------------------------------------
local function GoTo(e)
	local m, x, y, src, _, d = Place(e.q)
	if not m then
		print(P .. ns:L("FSTUCK_NO_PLACE"))
		return false
	end
	if src == "dungeon" and d and d.go then
		-- The dungeon window's own way to the entrance (also across seas), not a bare waypoint.
		return d.go()
	end
	if not (ns.SetBlizzardUserWaypoint and ns.SetBlizzardUserWaypoint(m, x, y)) then
		if not ns._mhWaypointYielded then -- the Forever Leveling Guide steers: Core already said why
			print(P .. ns:L("FVEND_NO_WAYPOINT"))
		end
		return false
	end
	ns.lastTarget = { mapID = m, x = x, y = y, name = e.title, via = "/mh stuck", arriveYards = 30 }
	ns._mhRouteOwner = "waypoint"
	print(P .. ns:L("FSTUCK_ARROW_FMT"):format(e.title, ZoneName(m)) .. (src == "QuestieDB" and " (QuestieDB)" or ""))
	return true
end

--------------------------------------------------------------------------------
-- Window (Shift+scroll and Escape via RegisterMidnightDialogPopup)
--------------------------------------------------------------------------------
local win, Fill
local focusQ -- the quest the offer named: shown first
local ROW_GAP = 8

local function Row(f, i)
	f.rows = f.rows or {}
	local r = f.rows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, f.child)
	f._mhNewFs = true
	r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	r.text:SetPoint("TOPLEFT", 0, 0)
	r.text:SetJustifyH("LEFT")
	r.text:SetJustifyV("TOP")
	r.goals = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.goals:SetPoint("TOPLEFT", r.text, "BOTTOMLEFT", 8, -2)
	r.goals:SetJustifyH("LEFT")
	r.goals:SetJustifyV("TOP")
	r.sub = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	r.sub:SetPoint("TOPLEFT", r.goals, "BOTTOMLEFT", 0, -2)
	r.sub:SetJustifyH("LEFT")
	r.sub:SetJustifyV("TOP")
	r.go = CreateFrame("Button", nil, r, "UIPanelButtonTemplate")
	r.go:SetSize(80, 20)
	r.go:SetPoint("TOPRIGHT", 0, 0)
	r.go:SetScript("OnClick", function(self)
		if self.e then
			GoTo(self.e)
		end
	end)
	f.rows[i] = r
	return r
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperForeverStuck", UIParent, "BackdropTemplate")
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FSTUCK_SW" }) end -- right-click: switch this off
	f:SetSize(W, H)
	f:SetPoint("CENTER", 20, 30)
	f:SetFrameStrata("DIALOG")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", 20, -16)
	f.title:SetPoint("RIGHT", f, "RIGHT", -36, 0)
	f.title:SetJustifyH("LEFT")
	f.title:SetWordWrap(false)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	f.head = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.head:SetPoint("TOPLEFT", 20, -42)
	f.head:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.head:SetJustifyH("LEFT")
	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 20, -96) -- room for the head + the low-XP measure (up to 3 lines)
	scroll:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -36, 44)
	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(W - 60, 10)
	scroll:SetScrollChild(child)
	f.scroll, f.child = scroll, child
	f.note = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.note:SetPoint("BOTTOMLEFT", 20, 12)
	f.note:SetPoint("RIGHT", f, "RIGHT", -24, 0)
	f.note:SetJustifyH("LEFT")
	f:SetScript("OnShow", function()
		Fill()
	end)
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

local function SubLine(m, src, kind, d)
	if not m then
		return ns:L("FSTUCK_NO_PLACE")
	end
	if src == "dungeon" and d then
		return ns:L("FSTUCK_DUNGEON_FMT"):format(d.name, d.zone)
	end
	local key = (kind == "turnin") and "FSTUCK_TURNIN_FMT" or "FSTUCK_WHERE_FMT"
	return ns:L(key):format(ZoneName(m)) .. ((src == "QuestieDB") and " (QuestieDB)" or (" " .. ns:L("FSTUCK_GAME_MARK")))
end

Fill = function()
	local f = win
	if not (f and f:IsShown()) then
		return
	end
	f.title:SetText(ns:L("FSTUCK_TITLE"))
	local list = Quests()
	if focusQ then
		table.sort(list, function(a, b)
			return (a.q == focusQ) and not (b.q == focusQ)
		end)
	end
	-- 11 Dec 2026 (Rob: "hij bepaalt nog niet of dat veel of niet veel is. Geen idee waar het op gebaseerd is."): one line
	-- under the head with the measure itself, so the verdict is visible also when no quest gets the label.
	local head = #list == 0 and ns:L("FSTUCK_EMPTY") or ns:L("FSTUCK_HEAD")
	local anyXP = false
	for _, e in ipairs(list) do
		anyXP = anyXP or (e.xp ~= nil)
	end
	if anyXP then
		local norm, peers = XPNorm(list, nil)
		if norm then
			local n = math.floor(norm + 0.5)
			head = head .. "\n|cff9d9d9d" .. ns:L("FSTUCK_NORM_FMT"):format((BreakUpLargeNumbers and BreakUpLargeNumbers(n))
				or tostring(n), peers) .. "|r"
		else
			head = head .. "\n|cff9d9d9d" .. ns:L("FSTUCK_NORM_NONE_FMT"):format(peers, MIN_PEERS) .. "|r"
		end
	end
	f.head:SetText(head)
	f.note:SetText(ns:L("FSTUCK_NOTE"))
	local width = W - 60
	local textW = width - 90
	local y = 0
	for i, e in ipairs(list) do
		local r = Row(f, i)
		r.text:SetWidth(textW)
		r.goals:SetWidth(textW - 8)
		r.sub:SetWidth(textW - 8)
		local color = e.done and "|cff7fff7f" or "|cffffd100"
		local xp, pct = e.xp, e.pct
		r.text:SetText(color .. e.title .. "|r" .. (e.done and (" |cff7fff7f(" .. ns:L("FSTUCK_DONE") .. ")|r") or "")
			.. (xp and (" |cff9d9d9d" .. XPText(xp, pct) .. "|r") or "")
			.. (IsLowXP(e, list) and (" |cffff9933" .. ns:L("FSTUCK_LOW_XP") .. "|r") or ""))
		local lines = {}
		for _, g in ipairs(e.goals) do
			lines[#lines + 1] = (g.finished and "|cff9d9d9d" or "|cffffffff") .. "- " .. g.text .. "|r"
		end
		r.goals:SetText(table.concat(lines, "\n"))
		local m, _, _, src, kind, d = Place(e.q)
		local sub = SubLine(m, src, kind, d)
		-- A dungeon quest with a place from QuestieDB or the game still says which dungeon it belongs to.
		local dq = src ~= "dungeon" and not e.done and ns.ForeverDungeonForQuest and ns.ForeverDungeonForQuest(e.q)
		if dq then
			sub = sub .. "\n" .. ns:L("FSTUCK_DUNGEON_FMT"):format(dq.name, dq.zone)
		end
		r.sub:SetText(sub)
		if m then
			r.go.e = e
			r.go:SetText(ns:L("FOV_GO_SHORT"))
			r.go:Show()
		else
			r.go.e = nil
			r.go:Hide()
		end
		local rh = (r.text:GetStringHeight() or 14) + 2 + ((#lines > 0) and (r.goals:GetStringHeight() or 12) or 0) + 2
			+ (r.sub:GetStringHeight() or 12)
		rh = math.max(rh, 22)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", f.child, "TOPLEFT", 0, -y)
		r:SetSize(width, rh)
		r:Show()
		y = y + rh + ROW_GAP
	end
	for k = #list + 1, #(f.rows or {}) do
		f.rows[k]:Hide()
	end
	f.child:SetHeight(math.max(10, y))
	if f._mhNewFs and not f._mhRefill and S and S.SkinWindow then
		f._mhNewFs = nil
		f._mhRefill = true
		S.SkinWindow(f, f.title)
		Fill()
		f._mhRefill = nil
		return
	end
	f._mhNewFs = nil
end

--- Open (or close) the window. q = a quest to show first (the offer's), optional.
function ns.ShowForeverStuck(q)
	local f = Build()
	if f:IsShown() and not q then
		f:Hide()
		return
	end
	focusQ = q
	f.scroll:SetVerticalScroll(0)
	f:Show()
	Fill()
	if C_Timer and C_Timer.After then
		-- The skin's late pass (ForeverStyle.lua SkinOnShow: 0.1 s) sets fonts again; measure once more after it.
		C_Timer.After(0.25, function()
			if win and win:IsShown() then
				Fill()
			end
		end)
	end
end

--------------------------------------------------------------------------------
-- The offer (OFF by default): a quest that has not moved for STUCK_AFTER seconds of play.
--------------------------------------------------------------------------------
local seenProgress = {} -- q -> { p = progress, t = GetTime() of the last change }
local offered = {} -- q -> true: offered once this session
local offer -- { q, title, untilT }
local offerWhy = "not looked yet"

local function OfferOn()
	return type(ns.db) == "table" and ns.db.foreverStuckOffer == true
end

function ns.IsForeverStuckOfferOn()
	return OfferOn()
end

function ns.SetForeverStuckOffer(on)
	if type(ns.db) ~= "table" then
		return
	end
	ns.db.foreverStuckOffer = on and true or nil
	if not on then
		offer = nil
	end
end

local function Track()
	local now = GetTime and GetTime() or 0
	local live = {}
	for _, e in ipairs(Quests()) do
		live[e.q] = true
		local s = seenProgress[e.q]
		if not s or s.p ~= e.progress then
			seenProgress[e.q] = { p = e.progress, t = now }
		end
	end
	for q in pairs(seenProgress) do
		if not live[q] then
			seenProgress[q] = nil
		end
	end
end

local function LookForStuck()
	local now = GetTime and GetTime() or 0
	if offer and now >= offer.untilT then
		offer = nil
	end
	if not OfferOn() then
		offerWhy = "the offer is off (Quiet helpers; off by default)"
		return
	end
	local calm, why = true, nil
	if ns.IsCalm then
		calm, why = ns.IsCalm()
	end
	if not calm then
		offerWhy = "not now: " .. tostring(why)
		return
	end
	if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then
		offerWhy = "not now: dead or a ghost"
		return
	end
	if offer then
		offerWhy = ("offering quest %d until it runs out"):format(offer.q)
		return
	end
	for _, e in ipairs(Quests()) do
		local s = seenProgress[e.q]
		if s and not e.done and not offered[e.q] and now - s.t >= STUCK_AFTER and Place(e.q) then
			offered[e.q] = true
			offer = { q = e.q, title = e.title, untilT = now + OFFER_FOR }
			offerWhy = ("offered quest %d: no progress for %d s"):format(e.q, math.floor(now - s.t))
			if ns.ForeverDoNowUpdate then
				pcall(ns.ForeverDoNowUpdate)
			end
			return
		end
	end
	offerWhy = ("no quest without progress for %d s (or each one was offered already)"):format(STUCK_AFTER)
end

--- The offer's tip for "Do this now", or nil.
function ns.ForeverStuckTip()
	if offer and OfferOn() and (GetTime and GetTime() or 0) < offer.untilT then
		return ns:L("FSTUCK_OFFER_FMT"):format(offer.title), offer.q
	end
	return nil
end

--- The offer's button.
function ns.ForeverStuckOpenOffer()
	local q = offer and offer.q
	offer = nil
	ns.ShowForeverStuck(q)
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN", "PLAYER_ENTERING_WORLD",
	"QUEST_DATA_LOAD_RESULT" }) do -- QUEST_DATA_LOAD_RESULT: a quest's XP arrived (11 Dec 2026)
	pcall(ev.RegisterEvent, ev, e)
end
local pending = false
ev:SetScript("OnEvent", function()
	if pending then
		return
	end
	pending = true
	C_Timer.After(0.5, function()
		pending = false
		pcall(Track)
		if win and win:IsShown() then
			Fill()
		end
	end)
end)
local acc = 0
ev:SetScript("OnUpdate", function(_, el)
	acc = acc + el
	if acc < 60 then
		return
	end
	acc = 0
	pcall(LookForStuck)
end)
ns._ForeverStuckTrack, ns._ForeverStuckLook = Track, LookForStuck -- the offline test drives them
ns._ForeverStuckXP = QuestXP

--------------------------------------------------------------------------------
-- /mh stuck [check | offer on | offer off]
--------------------------------------------------------------------------------
function ns.ForeverStuckSlash(arg)
	arg = (arg or ""):lower()
	if arg == "offer on" or arg == "offer off" then
		ns.SetForeverStuckOffer(arg == "offer on")
		print(P .. ns:L(arg == "offer on" and "FSTUCK_OFFER_ON" or "FSTUCK_OFFER_OFF"))
		return
	end
	if arg == "check" then
		local list = Quests()
		print(P .. ("stuck help: %d quest(s) in your log; QuestieDB use: %s; offer: %s — %s"):format(#list,
			ns.IsForeverQuestieDBOn and (ns.IsForeverQuestieDBOn() and "on" or "off") or "?",
			OfferOn() and "on" or "off", offerWhy))
		local now = GetTime and GetTime() or 0
		for _, e in ipairs(list) do
			local m, x, y, src, kind = Place(e.q)
			local s = seenProgress[e.q]
			local okX, tx, bx = false, nil, nil
			if type(GetQuestLogRewardXP) == "function" then
				okX, tx, bx = pcall(GetQuestLogRewardXP, e.q)
			end
			local okH, have = pcall(HaveQuestRewardData or function() return "?" end, e.q)
			print(("  %d xp: GetQuestLogRewardXP = %s, %s (ok %s); HaveQuestRewardData = %s"):format(e.q, tostring(tx),
				tostring(bx), tostring(okX), tostring(okH and have)))
			local norm, peers = XPNorm(list, e.q)
			print(("  %d low-XP: quest level %s; ordinary = median of %d other quest(s) within %d levels = %s; %s"):format(
				e.q, tostring(e.level), peers, NEAR_LEVELS, tostring(norm and math.floor(norm) or "none"),
				not e.xp and "no XP number, no label"
					or not norm and ("fewer than %d to compare, no label"):format(MIN_PEERS)
					or (e.xp < norm * LOW_PART) and ("LOW: %d < a quarter of %d"):format(e.xp, math.floor(norm))
					or "not low"))
			print(("  %d %s%s: %s; no progress for %s s"):format(e.q, e.title, e.done and " (complete)" or "",
				m and ("%s %s, map %d %.1f, %.1f"):format(tostring(src), tostring(kind or "marker"), m, x, y) or "no place",
				s and tostring(math.floor(now - s.t)) or "?"))
		end
		print("  /mh stuck = the window · /mh stuck offer on|off = offer it by itself (off by default)")
		return
	end
	ns.ShowForeverStuck()
end
