local _, ns = ...

--[[
	GoldRate.lua — gold per hour: a stopwatch for your gold, in both games.

	Rob, 31 Dec 2026 (via Sparring 31-12, verbatim): "en geef dat goud per uur maar door (ook voor midnight ?)". The idea
	came from another addon; no code or data of it was used or read.

	  - Nothing runs and nothing is on screen until the player opens the window (/mh gold, the Tools card, or a click on the
	    gold in the info bar) and presses Start.
	  - EARNED = money that comes in while no mail, trade, auction or bank window is open: loot and quest money. Plus what a
	    vendor pays you. Buying something back, or returning it, takes that off again.
	  - NOT earned: everything that comes in through mail (so auction money too), a trade, the auction house, your bank, the
	    warband bank or the guild bank. That is your own money moving, or a sale of something earned earlier. The client
	    says only "your money changed", never why, so the open window is what tells them apart. Money often lands just
	    AFTER the window closed, so a window still counts for GRACE seconds.
	  - SPENT (repairs, shopping, trainers, flights) is shown apart and does not lower the number per hour.
	  - An item in your bags has no value here; it counts when a vendor pays for it.
	  - The clock = time logged in on THIS character while measuring (like ForeverXPRate.lua). A /reload or a logout keeps
	    the measurement. A number per hour appears from MIN_SPAN seconds on.
	  - Away (AFK, as the game itself says): the clock stands still and money does not count, the same as after Stop; it
	    goes on by itself. The minutes before the game says so still count. UnitIsAFK is secret while the game locks chat
	    messaging (Blizzard's API documentation, live and forever): not readable = the clock runs on.
	/mh gold why prints the sums per kind, the last changes with the reason, and why there is or is no number.
]]

local PREFIX = "|cffffcc00Midnight Helper:|r "
local MIN_SPAN, GRACE, HOOK_WAIT, MAX_LOG = 300, 2, 3, 12
local WIDTH, PAD, ROW = 236, 12, 18

local frame
local rec -- this character: { running, open, played, loot, vendor, spent, movedIn, movedOut, money, log }
local sessionStart -- GetTime() when the clock last started here; nil = the clock stands still
local lastMoney -- the amount seen last; nil = not known yet
local away = false -- measuring, but the game says you are AFK: the clock stands still
local Draw

--------------------------------------------------------------------------------
-- The record and the clock
--------------------------------------------------------------------------------
local function Num(v)
	if v == nil or (issecretvalue ~= nil and issecretvalue(v)) or type(v) ~= "number" then
		return nil
	end
	return v
end

local function Empty(r)
	r.played, r.loot, r.vendor, r.spent, r.movedIn, r.movedOut = 0, 0, 0, 0, 0, 0
	r.log = {}
end

local function Record()
	if rec then
		return rec
	end
	if type(ns.db) ~= "table" then
		return nil
	end
	ns.db.goldRateChars = type(ns.db.goldRateChars) == "table" and ns.db.goldRateChars or {}
	local t = ns.db.goldRateChars
	local key = ns.ForeverCharKey and ns.ForeverCharKey("goldrate", nil, t, { copy = false })
		or (UnitGUID and UnitGUID("player"))
	if not key then
		return nil
	end
	if type(t[key]) ~= "table" then
		t[key] = {}
		Empty(t[key])
	end
	rec = t[key]
	return rec
end

local function Played()
	if not rec then
		return 0
	end
	return rec.played + (sessionStart and (GetTime() - sessionStart) or 0)
end

--- Put the running seconds in the record and go on from now.
local function Bank()
	if rec and sessionStart then
		rec.played = Played()
		sessionStart = GetTime()
	end
end

--- Does the game say you are AFK? true, false, or nil = it does not tell now.
local function ReadAway()
	if not UnitIsAFK then
		return nil
	end
	local v = UnitIsAFK("player")
	if issecretvalue ~= nil and issecretvalue(v) then
		return nil
	end
	return v and true or false
end

--- Pause or go on. Only a measurement that runs can pause; one the player stopped stays stopped.
local function CheckAway()
	local now = rec ~= nil and rec.running == true and ReadAway() == true
	if now == away then
		return
	end
	away = now
	if now then
		Bank()
		sessionStart = nil
	elseif rec and rec.running then
		sessionStart = GetTime()
	end
	Draw()
end

local function Earned()
	return rec and (rec.loot + rec.vendor) or 0
end

--- Copper per hour, or nil + the seconds still to measure.
local function Rate()
	local p = Played()
	if p < MIN_SPAN then
		return nil, MIN_SPAN - p
	end
	return Earned() / p * 3600
end

--------------------------------------------------------------------------------
-- Which window is open: that is all there is to tell loot from mail
--------------------------------------------------------------------------------
local open = {} -- kind -> true
local closedAt = {} -- kind -> GetTime()

local OPENS = { MAIL_SHOW = "mail", TRADE_SHOW = "trade", BANKFRAME_OPENED = "bank", GUILDBANKFRAME_OPENED = "guild bank",
	AUCTION_HOUSE_SHOW = "auction house", MERCHANT_SHOW = "vendor" }
local CLOSES = { MAIL_CLOSED = "mail", TRADE_CLOSED = "trade", BANKFRAME_CLOSED = "bank",
	GUILDBANKFRAME_CLOSED = "guild bank", AUCTION_HOUSE_CLOSED = "auction house", MERCHANT_CLOSED = "vendor" }
-- The same windows by the game's newer event. The warband bank opened from afar (AccountBanker) may only have this one.
local TYPES = {}
do
	local e = Enum and Enum.PlayerInteractionType or {}
	for name, kind in pairs({ MailInfo = "mail", TradePartner = "trade", Banker = "bank", CharacterBanker = "bank",
		AccountBanker = "bank", GuildBanker = "guild bank", Auctioneer = "auction house", Merchant = "vendor" }) do
		if e[name] ~= nil then
			TYPES[e[name]] = kind
		end
	end
end

local function Near(kind)
	return open[kind] or (closedAt[kind] ~= nil and GetTime() - closedAt[kind] <= GRACE)
end

local hooks = {} -- name -> hooked?
local called = {} -- name -> GetTime() of a call that still waits for its money

--- True once per call: did our hook see `name` a moment ago?
local function TakeCall(name)
	local at = called[name]
	called[name] = nil
	return at ~= nil and GetTime() - at <= HOOK_WAIT
end

local function Hook(tbl, name)
	local owner = tbl or _G
	if hooks[name] or type(owner) ~= "table" or type(owner[name]) ~= "function" or not hooksecurefunc then
		return
	end
	local function Seen()
		called[name] = GetTime()
	end
	if tbl then
		hooksecurefunc(tbl, name, Seen)
	else
		hooksecurefunc(name, Seen)
	end
	hooks[name] = true
end

--- Which of the "own money" windows applies now, or nil. The warband bank also by its own two functions.
local function MovedThrough(delta)
	if TakeCall(delta > 0 and "WithdrawMoney" or "DepositMoney") then
		return "bank"
	end
	for _, kind in ipairs({ "mail", "trade", "bank", "guild bank" }) do
		if Near(kind) then
			return kind
		end
	end
	-- In the auction house only money coming back (a bid) is a move; what you pay there is spending.
	if delta > 0 and Near("auction house") then
		return "auction house"
	end
	return nil
end

--------------------------------------------------------------------------------
-- A change of your money
--------------------------------------------------------------------------------
local function Log(delta, what)
	local l = rec.log
	l[#l + 1] = { math.floor(Played()), delta, what }
	while #l > MAX_LOG do
		table.remove(l, 1)
	end
end

local function Count(delta)
	-- A vendor window that is really open wins over a mailbox that closed a second ago.
	local through = away and "you were away" or not open.vendor and MovedThrough(delta) or nil
	if through then
		if delta > 0 then
			rec.movedIn = rec.movedIn + delta
		else
			rec.movedOut = rec.movedOut - delta
		end
		Log(delta, "not counted: " .. through)
	elseif delta > 0 then
		if Near("vendor") then
			if TakeCall("ContainerRefundItemPurchase") then
				rec.spent = math.max(0, rec.spent - delta)
				Log(delta, "returned a purchase: taken off spent")
				return
			end
			rec.vendor = rec.vendor + delta
			Log(delta, "earned: vendor")
		else
			rec.loot = rec.loot + delta
			Log(delta, "earned: loot, quest or other")
		end
	else
		local cost = -delta
		if TakeCall("BuybackItem") then
			-- Bought back: that sale never happened. Something sold before this measurement is simply spending.
			local back = math.min(cost, rec.vendor)
			rec.vendor = rec.vendor - back
			rec.spent = rec.spent + cost - back
			Log(delta, "bought back: taken off the vendor money")
			return
		end
		rec.spent = rec.spent + cost
		Log(delta, "spent")
	end
end

local function OnMoney()
	local now = GetMoney and Num(GetMoney())
	if not now or not Record() then
		return
	end
	local before = lastMoney
	lastMoney = now
	rec.money = now
	if before and rec.running and now ~= before then
		CheckAway()
		Count(now - before)
		if Draw then
			Draw()
		end
	end
end

--- Entering the world: what you have now is the start. Changes made while you were away are not earned here.
local function Baseline()
	local now = GetMoney and Num(GetMoney())
	-- 0 while you had money before = the client has not sent the amount yet; the next PLAYER_MONEY then sets the start.
	if now and not (now == 0 and (rec.money or 0) > 0) then
		lastMoney = now
		rec.money = now
	end
end

--------------------------------------------------------------------------------
-- Start, stop, new
--------------------------------------------------------------------------------
local function SetRunning(on)
	if not Record() then
		return
	end
	if on and not rec.running then
		rec.running = true
		sessionStart = GetTime()
		wipe(called)
		if not lastMoney then
			Baseline()
		end
		CheckAway()
	elseif not on and rec.running then
		Bank()
		rec.running = false
		sessionStart = nil
		away = false
	end
	Draw()
end

local function Restart()
	if Record() and not rec.running then
		Empty(rec)
		Draw()
	end
end

--------------------------------------------------------------------------------
-- The window
--------------------------------------------------------------------------------
local function Money(copper)
	copper = math.floor(copper + 0.5)
	if ns.MHMoneyText then
		return ns.MHMoneyText(copper)
	end
	return GetCoinTextureString and GetCoinTextureString(copper) or tostring(copper)
end

local function Clock(secs)
	secs = math.floor(secs)
	return ("%d:%02d:%02d"):format(math.floor(secs / 3600), math.floor(secs / 60) % 60, secs % 60)
end

local function Explain(owner)
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	GameTooltip:SetText(ns:L("GOLDRATE_TITLE"), 1, 0.9, 0.6)
	GameTooltip:AddLine(ns:L("GOLDRATE_TIP_COUNTS"), 0.5, 1, 0.5, true)
	GameTooltip:AddLine(ns:L("GOLDRATE_TIP_NOT"), 1, 0.65, 0.24, true)
	GameTooltip:AddLine(ns:L("GOLDRATE_TIP_ITEMS"), 0.85, 0.85, 0.85, true)
	GameTooltip:AddLine(ns:L("GOLDRATE_TIP_SPENT"), 0.85, 0.85, 0.85, true)
	GameTooltip:AddLine(ns:L("GOLDRATE_TIP_CLOCK"), 0.85, 0.85, 0.85, true)
	GameTooltip:AddLine(ns:L("GOLDRATE_TIP_AWAY"), 0.85, 0.85, 0.85, true)
	if rec and (rec.movedIn > 0 or rec.movedOut > 0) then
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine(ns:L("GOLDRATE_TIP_MOVED_FMT"):format(Money(rec.movedIn), Money(rec.movedOut)), 1, 1, 1, true)
	end
	GameTooltip:Show()
end

local function ButtonTip(b, key)
	b:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(ns:L(key), 0.9, 0.9, 0.9, 1, true)
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", GameTooltip_Hide)
end

local function Build()
	if frame then
		return frame
	end
	local f = CreateFrame("Frame", "MidnightHelperGoldRate", UIParent)
	f:SetSize(WIDTH, 146)
	f:SetPoint("CENTER", UIParent, "CENTER", 260, 120)
	f:SetFrameStrata("MEDIUM")
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function(self)
		GameTooltip:Hide()
		self:StartMoving()
	end)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	f:SetScript("OnEnter", Explain)
	f:SetScript("OnLeave", GameTooltip_Hide)
	f:Hide()
	-- Shift+scroll and a remembered place, but no Escape: a stopwatch stays while you play.
	if ns.MakeMidnightWindowScalable then
		ns.MakeMidnightWindowScalable(f, "MidnightHelperGoldRate")
	end
	f.box = ns.RoundBox and ns.RoundBox(f, 10)

	f.title = f:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	f.title:SetPoint("TOPLEFT", PAD, -10)
	f.title:SetPoint("RIGHT", f, "RIGHT", -30, 0)
	f.title:SetJustifyH("LEFT")
	f.title:SetWordWrap(false)

	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetSize(22, 22)
	close:SetPoint("TOPRIGHT", -4, -5)
	close:SetScript("OnClick", function()
		ns.HideGoldRate()
	end)
	ButtonTip(close, "GOLDRATE_CLOSE_TIP")

	f.rows = {}
	for i, key in ipairs({ "GOLDRATE_PERHOUR", "GOLDRATE_EARNED", "GOLDRATE_SPENT", "GOLDRATE_TIME" }) do
		local label = f:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
		label:SetPoint("TOPLEFT", PAD, -14 - i * ROW)
		label:SetJustifyH("LEFT")
		local value = f:CreateFontString(nil, "ARTWORK", i == 1 and "GameFontHighlight" or "GameFontHighlightSmall")
		value:SetPoint("RIGHT", f, "TOPRIGHT", -PAD, -20 - i * ROW)
		value:SetJustifyH("RIGHT")
		f.rows[i] = { key = key, label = label, value = value }
	end

	f.main = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.main:SetSize((WIDTH - 2 * PAD - 6) / 2, 24)
	f.main:SetPoint("BOTTOMLEFT", PAD, 10)
	f.main:SetScript("OnClick", function()
		SetRunning(not (rec and rec.running))
	end)
	f.new = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.new:SetSize((WIDTH - 2 * PAD - 6) / 2, 24)
	f.new:SetPoint("BOTTOMRIGHT", -PAD, 10)
	f.new:SetScript("OnClick", Restart)
	ButtonTip(f.new, "GOLDRATE_NEW_TIP")

	f:SetScript("OnUpdate", function(self, passed)
		self.wait = (self.wait or 0) + passed
		if self.wait >= 0.5 then
			self.wait = 0
			if rec and rec.running then
				CheckAway()
				Draw()
			end
		end
	end)
	frame = f
	return f
end

function Draw()
	local f = frame
	if not (f and f:IsShown() and rec) then
		return
	end
	local c = ns.InfoBarPalette and ns.InfoBarPalette()
	if f.box and c then
		f.box:Paint(c.fill, c.line)
		f.title:SetTextColor(c.icon[1], c.icon[2], c.icon[3])
	end
	f.title:SetText(ns:L("GOLDRATE_TITLE"))
	local played = Played()
	local rate, left = Rate()
	local perHour
	if rate then
		perHour = Money(rate)
	elseif played <= 0 and not rec.running then
		perHour = "-"
	else
		perHour = ns:L("GOLDRATE_WAIT_FMT"):format(math.ceil(left / 60))
	end
	local values = { perHour, Money(Earned()), Money(rec.spent), Clock(played) }
	for i, row in ipairs(f.rows) do
		row.label:SetText(ns:L(i == 4 and away and "GOLDRATE_AWAY" or row.key))
		row.value:SetText(values[i])
		local ink = c and c.text or { 1, 1, 1 }
		row.value:SetTextColor(ink[1], ink[2], ink[3], i == 4 and (away or not rec.running) and 0.5 or 1)
	end
	f.main:SetText(ns:L(rec.running and "GOLDRATE_STOP" or played > 0 and "GOLDRATE_CONTINUE" or "GOLDRATE_START"))
	f.new:SetText(ns:L("GOLDRATE_NEW"))
	-- Only while it stands still, so one wrong click never throws a running measurement away.
	f.new:SetShown(played > 0 and not rec.running)
end

function ns.ShowGoldRate()
	if not Record() then
		return
	end
	rec.open = true
	Build():Show()
	Draw()
end

function ns.HideGoldRate()
	if rec then
		rec.open = nil
	end
	if frame then
		frame:Hide()
	end
end

function ns.ToggleGoldRate()
	if frame and frame:IsShown() then
		ns.HideGoldRate()
	else
		ns.ShowGoldRate()
	end
end

--------------------------------------------------------------------------------
-- /mh gold [why]
--------------------------------------------------------------------------------
local function Signed(copper)
	return (copper < 0 and "-" or "+") .. Money(math.abs(copper))
end

local function Report()
	if not Record() then
		print(PREFIX .. "gold per hour: no record for this character yet.")
		return
	end
	CheckAway()
	local rate, left = Rate()
	print(PREFIX .. ("gold per hour: %s, clock %s; %s"):format(
		away and "paused, you are away" or rec.running and "measuring" or "stopped", Clock(Played()),
		rate and (Money(rate) .. " per hour") or ("no number yet: %d s more to measure (it needs %d)"):format(
			math.ceil(left), MIN_SPAN)))
	print(("  earned: loot and quests %s, vendor %s; spent %s; not counted: in %s, out %s"):format(Money(rec.loot),
		Money(rec.vendor), Money(rec.spent), Money(rec.movedIn), Money(rec.movedOut)))
	local names = {}
	for kind in pairs(open) do
		names[#names + 1] = kind
	end
	print(("  windows open now: %s; amount last seen: %s"):format(#names > 0 and table.concat(names, ", ") or "none",
		lastMoney and Money(lastMoney) or "not known yet"))
	local afk = ReadAway()
	print("  away (AFK) says the game: " .. (afk == nil and "not readable now, so the clock runs on" or afk and "yes" or "no"))
	names = {}
	for _, name in ipairs({ "BuybackItem", "ContainerRefundItemPurchase", "DepositMoney", "WithdrawMoney" }) do
		names[#names + 1] = name .. (hooks[name] and " yes" or " |cffff5555no|r")
	end
	print("  watching: " .. table.concat(names, ", "))
	if #rec.log == 0 then
		print("  no change of your money seen while measuring.")
	end
	for _, x in ipairs(rec.log) do
		print(("  %s  %s  %s"):format(Clock(x[1]), Signed(x[2]), x[3]))
	end
end

function ns.GoldRateSlash(arg)
	arg = (arg or ""):lower()
	if arg == "why" or arg == "check" then
		Report()
	else
		ns.ToggleGoldRate()
	end
end

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------
local entered = false
local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "PLAYER_LOGOUT", "PLAYER_MONEY", "PLAYER_INTERACTION_MANAGER_FRAME_SHOW",
	"PLAYER_INTERACTION_MANAGER_FRAME_HIDE", "PLAYER_FLAGS_CHANGED" }) do
	ev:RegisterEvent(e)
end
for _, list in ipairs({ OPENS, CLOSES }) do
	for e in pairs(list) do
		pcall(ev.RegisterEvent, ev, e)
	end
end
ev:SetScript("OnEvent", function(_, event, arg1)
	if event == "PLAYER_MONEY" then
		OnMoney()
	elseif event == "PLAYER_FLAGS_CHANGED" then
		CheckAway()
	elseif event == "PLAYER_LOGOUT" then
		Bank()
	elseif event == "PLAYER_ENTERING_WORLD" then
		wipe(open) -- no window survives a loading screen
		if entered or not Record() then
			CheckAway()
			return
		end
		entered = true
		Hook(nil, "BuybackItem")
		Hook(C_Container, "ContainerRefundItemPurchase")
		Hook(C_Bank, "DepositMoney")
		Hook(C_Bank, "WithdrawMoney")
		Baseline()
		if rec.running then
			sessionStart = GetTime()
			CheckAway()
		end
		if rec.open then
			ns.ShowGoldRate()
		end
	else
		local kind = OPENS[event] or (event == "PLAYER_INTERACTION_MANAGER_FRAME_SHOW" and TYPES[arg1])
		if kind then
			open[kind], closedAt[kind] = true, nil
			return
		end
		kind = CLOSES[event] or (event == "PLAYER_INTERACTION_MANAGER_FRAME_HIDE" and TYPES[arg1])
		-- Close events come in pairs, and also for a window that never opened: only a real close starts the grace.
		if kind and open[kind] then
			open[kind], closedAt[kind] = nil, GetTime()
		end
	end
end)

do
	local orig = ns.RefreshLocaleUI
	function ns:RefreshLocaleUI()
		if orig then
			orig(self)
		end
		Draw()
	end
end
