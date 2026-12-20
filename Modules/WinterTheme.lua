local _, ns = ...

--[[
	WinterTheme.lua — a winter coat and a New Year countdown. Midnight and WoW Forever.

	Rob, 20 Dec 2026 (via Sparring 20-12), letterlijk: "a en b", "graag ook voor de midnight versie :)", and about the
	pictures: "en de kerst sfeer is goed". For 5.21.1.

	A) The winter coat, only from 15 December to 2 January (the PC's date, date("*t"): the same clock the Codex uses for
	   its Winter Veil card, MidnightCodexData.lua InShowWindow):
	   - a Christmas hat over the logo (minimap button, the Midnight title bar, the QuickBar's MH button): the normal
	     logo stays, the hat is its own picture tilted over the top-left edge;
	   - holly in the corners and a thin ribbon on the edge of the main window (Midnight gold, Forever copper);
	   - a line of snow on the top edge of the buttons (Midnight's tab buttons, every button of the Forever kit).
	   READABLE: the corners hang mostly outside the window (only ~13x6 px of holly inside), the ribbon is 6 px on the
	   edge line, the snow sits on top of the button (3 px above, 1 px inside). Mouse goes through all of it.
	   After 2 January everything is gone by itself. Switch: Settings and Quiet helpers ("Winter look"), on by default.
	B) The New Year countdown: on 31 December from 22:00 a small clock until midnight; at 0:00 the level-up fireworks,
	   three times. Time = YOUR computer's clock (date/time), not the realm's: the new year is when it is midnight where
	   you are, and the realm clock of an EU or US realm can be hours off for a player elsewhere.
	   Never in a fight, dungeon, raid, delve or battleground (ns.IsCalm, Calm.lua): the clock hides there, and fireworks
	   due while you are busy wait for calm, but only until 0:15; later they are skipped (said in /mh xmas).
	   Switch: Settings and Quiet helpers ("New Year countdown"), on by default. Right-click the clock: hidden for tonight.

	/mh xmas        what is on and why (both parts), silence rule of CLAUDE.md
	/mh xmas test   pretends it is 31 December 23:59:50: the clock counts the last 10 seconds, then the fireworks, through
	                the same code as the real night (also the same calm rule: in a fight it waits).
	Pictures: E:\ComfyMCP\mh_kerst\00_KLUIS_goedgekeurd (approved by Rob), copied as TGA to Media\Winter.
]]

local MEDIA = "Interface\\AddOns\\MidnightHelper\\Media\\"
local LOGO = MEDIA .. "Addon_Icon"
-- 20 Dec 2026, after Rob's first test: the hat is its OWN picture now (cut by colour from the approved
-- kerstlogo_vol_1024, scratch hat_cut.py), drawn over the NORMAL logo, large and tilted over the edge. The whole hat
-- logo (logo_hat_*) made the shield ~11% smaller and put the hat in a corner, which a round minimap button cuts off.
local HAT = MEDIA .. "Winter\\hat_64"
local SNOW = MEDIA .. "Winter\\snow_button_128x32"
local SNOW_V = 21 / 32 -- rows 0-20 of the 32 hold the snow (GEMETEN 20 Dec, alpha > 20); the rest is empty
local CORNER = { midnight = MEDIA .. "Winter\\corner_midnight_128", forever = MEDIA .. "Winter\\corner_forever_128" }
local RIBBON = { midnight = MEDIA .. "Winter\\ribbon_midnight_128x8", forever = MEDIA .. "Winter\\ribbon_forever_128x8" }
-- The holly cluster fills about the top-left 80x64 of the 128 picture (GEMETEN 20 Dec, opaque pixels per band). At 56 px
-- that is ~35x28; pushed 22 px out of the window, only ~13x6 px of holly lies inside it: clear of the title (Forever:
-- x 22, y -14) and of the close button.
local CORNER_SIZE, CORNER_OUT, RIBBON_H = 56, 22, 6
local COUNT_FROM_HOUR = 22 -- the clock shows on 31 Dec from 22:00
local LATE_LIMIT = 15 * 60 -- fireworks that waited for calm: not after 0:15

local P = "|cffffcc00Midnight Helper:|r "

--------------------------------------------------------------------------------
-- Switches and the season
--------------------------------------------------------------------------------
local function WinterOn()
	return not (ns.db and ns.db.winterLook == false)
end

local function CountdownOn()
	return not (ns.db and ns.db.newYearCountdown == false)
end

--- 15 Dec - 2 Jan by the PC's date (wraps the year).
local function InSeason(t)
	t = t or (date and date("*t"))
	if type(t) ~= "table" then
		return false
	end
	local md = t.month * 100 + t.day
	return md >= 1215 or md <= 102
end

local function WinterActive()
	return WinterOn() and InSeason()
end

--------------------------------------------------------------------------------
-- A) The winter coat
--------------------------------------------------------------------------------
local decorated = {} -- window -> { deco = frame, variant = "midnight"|"forever", name = "..." }
local snowy = setmetatable({}, { __mode = "k" }) -- button -> snow texture

local hats = {} -- name -> { tex = texture, where = "..." }

--- The logo stays the normal one (kept for the callers of 20 Dec; the hat is a separate overlay, WinterHat).
function ns.MHLogoPath()
	return LOGO
end

--- A hat on a logo: `host` = the frame to draw on, `region` = the logo (a texture or a frame) it sits on. `size` = the
--- hat's size; it hangs over the top-left edge of the logo, tilted. OVERLAY 7: above the logo and its round border.
local function WinterHat(name, host, region, size, dx, dy)
	if not (host and host.CreateTexture and region) then
		return
	end
	local h = hats[name]
	if not h then
		local t = host:CreateTexture(nil, "OVERLAY", nil, 7)
		t:SetTexture(HAT)
		h = { tex = t, where = name }
		hats[name] = h
	end
	h.tex:ClearAllPoints()
	h.tex:SetSize(size, size)
	h.tex:SetPoint("CENTER", region, "TOPLEFT", dx or 0, dy or 0)
	if h.tex.SetRotation then
		h.tex:SetRotation(math.rad(12)) -- a little tilt, as if it sits on the edge
	end
	h.tex:SetShown(WinterActive())
end

--- For a module that owns a logo button (QuickBar.lua): a hat sized to the button.
local hatButtons = {} -- name -> button
function ns.WinterHatOnButton(name, b)
	if not b then
		return
	end
	hatButtons[name] = b
	local size = math.max(14, math.floor(((b.GetWidth and b:GetWidth()) or 24) * 0.8 + 0.5))
	WinterHat(name, b, b, size, size * 0.2, -size * 0.2)
end

--- The snow on one button (made once, shown while the coat is on). 20 Dec 2026, after Rob's test: on low buttons
--- ("What is what", "Camping") 5 px inside the button reached the tops of the letters. Now the snow sits ON the top
--- edge: 4 px high, 3 px of it above the button and 1 px inside, so it never reaches the text.
function ns.WinterSnowButton(b)
	if not b or not b.CreateTexture then
		return
	end
	local t = snowy[b]
	if not t then
		t = b:CreateTexture(nil, "OVERLAY", nil, -1)
		t:SetTexture(SNOW)
		t:SetTexCoord(0, 1, 0, SNOW_V)
		t:SetPoint("BOTTOMLEFT", b, "TOPLEFT", 1, -1)
		t:SetPoint("BOTTOMRIGHT", b, "TOPRIGHT", -1, -1)
		t:SetHeight(4)
		snowy[b] = t
	end
	t:SetShown(WinterActive())
end

local function Ribbon(deco, path, side)
	local t = deco:CreateTexture(nil, "ARTWORK")
	-- REPEAT along the length: the strip is seamless (made so by ComfyUI's script).
	t:SetTexture(path, "REPEAT", "REPEAT")
	t.side = side
	return t
end

local function LayoutRibbons(d)
	local w, h = d.win:GetWidth() or 0, d.win:GetHeight() or 0
	local horiz, vert = math.max(1, w / 128), math.max(1, h / 128)
	for _, t in ipairs(d.ribbons) do
		t:ClearAllPoints()
		-- ON the edge: centred on the window's border line, half outside and half (3 px) inside.
		local half = RIBBON_H / 2
		if t.side == "top" or t.side == "bottom" then
			local edge = t.side == "top" and "TOP" or "BOTTOM"
			-- The strip's top edge sits `half` above the window's line: it then covers line +3 .. line -3.
			t:SetPoint("TOPLEFT", d.win, edge .. "LEFT", 0, half)
			t:SetPoint("TOPRIGHT", d.win, edge .. "RIGHT", 0, half)
			t:SetHeight(RIBBON_H)
			t:SetTexCoord(0, horiz, 0, 1)
		else
			local edge = t.side == "left" and "LEFT" or "RIGHT"
			local dx = t.side == "left" and -half or half
			t:SetPoint("TOPLEFT", d.win, "TOP" .. edge, dx, 0)
			t:SetPoint("BOTTOMLEFT", d.win, "BOTTOM" .. edge, dx, 0)
			t:SetWidth(RIBBON_H)
			-- Turned 90 degrees: the strip's length runs down (UL, LL, UR, LR).
			t:SetTexCoord(0, 0, vert, 0, 0, 1, vert, 1)
		end
	end
end

local function ShowDeco(d)
	local on = WinterActive()
	if on then
		-- Above everything in the window (its cards and buttons are children at level +1..+20): mouse goes through.
		d.deco:SetFrameLevel((d.win:GetFrameLevel() or 1) + 60)
		LayoutRibbons(d)
	end
	d.deco:SetShown(on)
end

--- Holly in the four corners and a ribbon ON the edge of `win`. Called once per window by its own build (UI.lua main
--- window, ForeverOverview.lua).
--- 20 Dec 2026, after Rob's first test ("volgens mij mis ik dingen, zoals de kerst hulst"): the first version hung a
--- frame BEHIND the window and showed it from the window's OnShow hook. Nothing showed: AFGELEID from the code, the
--- Forever overview sets its own OnShow script AFTER this call, and SetScript drops an earlier HookScript. Now the
--- decoration is a CHILD of the window: it shows and hides with the window by itself, no hook needed. And it lies ON
--- TOP (mouse goes through), mostly outside the window's edge, so the text stays free.
function ns.WinterDecorate(win, variant, name)
	if not win or decorated[win] then
		return
	end
	variant = (variant == "forever") and "forever" or "midnight"
	local deco = CreateFrame("Frame", nil, win)
	deco:EnableMouse(false)
	if deco.SetMouseClickEnabled then
		deco:SetMouseClickEnabled(false)
	end
	deco:SetPoint("TOPLEFT", win, "TOPLEFT", -CORNER_OUT, CORNER_OUT)
	deco:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", CORNER_OUT, -CORNER_OUT)
	local d = { deco = deco, win = win, variant = variant, name = name or "?", ribbons = {} }
	for _, side in ipairs({ "top", "bottom", "left", "right" }) do
		d.ribbons[#d.ribbons + 1] = Ribbon(deco, RIBBON[variant], side)
	end
	-- The picture is the top-left corner; the others are mirrored with the texture coordinates.
	local CORNERS = {
		{ "TOPLEFT", 0, 1, 0, 1 },
		{ "TOPRIGHT", 1, 0, 0, 1 },
		{ "BOTTOMLEFT", 0, 1, 1, 0 },
		{ "BOTTOMRIGHT", 1, 0, 1, 0 },
	}
	for _, c in ipairs(CORNERS) do
		local t = deco:CreateTexture(nil, "ARTWORK")
		t:SetTexture(CORNER[variant])
		t:SetSize(CORNER_SIZE, CORNER_SIZE)
		t:SetPoint(c[1], deco, c[1], 0, 0)
		t:SetTexCoord(c[2], c[3], c[4], c[5])
	end
	decorated[win] = d
	-- The ribbon is tiled by the window's size: lay it out again when the window is resized (Shift+scroll, drag).
	-- OnSizeChanged of the decoration itself: it is anchored to the window, so it changes size with it.
	deco:SetScript("OnSizeChanged", function()
		LayoutRibbons(d)
	end)
	ShowDeco(d)
	-- The Midnight window sets its title logo just before this call: give it its hat now too.
	if ns.ApplyWinterLook then
		ns.ApplyWinterLook()
	end
end

--- The minimap button of LibDBIcon (made at Register in Broker.lua), or nil.
local function MinimapButton()
	local lib = LibStub and LibStub:GetLibrary("LibDBIcon-1.0", true)
	if lib and lib.GetMinimapButton then
		local ok, b = pcall(lib.GetMinimapButton, lib, "MidnightHelper")
		if ok then
			return b
		end
	end
	return nil
end

--- Put the whole coat on or off (hats, decorations, snow), e.g. after the switch or at the season's edge.
local function ApplyWinter()
	-- The hats: on the minimap button (big, over its round edge, like a hat on a ball) and on the Midnight title logo.
	local mm = MinimapButton()
	if mm then
		WinterHat("minimap button", mm, mm, 26, 5, -5)
	end
	if ns.MHTitleIcon and ns.MHTitleIcon.GetParent then
		WinterHat("Midnight title logo", ns.MHTitleIcon:GetParent(), ns.MHTitleIcon, 20, 5, -4)
	end
	for name, b in pairs(hatButtons) do
		ns.WinterHatOnButton(name, b)
	end
	for _, d in pairs(decorated) do
		ShowDeco(d)
	end
	for _, b in pairs(ns.tabButtons or {}) do
		ns.WinterSnowButton(b)
	end
	for b, t in pairs(snowy) do
		if b then
			t:SetShown(WinterActive())
		end
	end
end
ns.ApplyWinterLook = ApplyWinter

function ns.IsWinterLookOn()
	return WinterOn()
end

function ns.SetWinterLook(on)
	if ns.db then
		ns.db.winterLook = on and true or false
	end
	ApplyWinter()
end

--------------------------------------------------------------------------------
-- B) The New Year countdown
--------------------------------------------------------------------------------
local testOffset, testMode = 0, false
local lastFire = "none yet this session"
local state = "not started"
local clock -- the little frame
local happyUntil = 0

local function Now()
	return (time and time() or 0) + testOffset
end

local function ClockText(secs)
	secs = math.max(0, math.floor(secs))
	local h, m, s = math.floor(secs / 3600), math.floor(secs / 60) % 60, secs % 60
	if h > 0 then
		return ("%d:%02d:%02d"):format(h, m, s)
	end
	return ("%d:%02d"):format(m, s)
end

local function Clock()
	if clock then
		return clock
	end
	local f = CreateFrame("Frame", "MidnightHelperNewYearClock", UIParent, "BackdropTemplate")
	f:SetSize(220, 40)
	f:SetFrameStrata("MEDIUM")
	local pos = ns.db and ns.db.newYearPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("TOP", UIParent, "TOP", 0, -140)
	end
	if f.SetBackdrop then
		f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8",
			edgeSize = ns.EdgeSize and ns.EdgeSize(f) or 1 })
		f:SetBackdropColor(0.08, 0.06, 0.12, 0.85)
		f:SetBackdropBorderColor(0.86, 0.71, 0.42, 1)
	end
	f.text = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.text:SetPoint("CENTER")
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local a, _, ra, x, y = self:GetPoint(1)
		if ns.db then
			ns.db.newYearPos = { a, ra, x, y }
		end
	end)
	-- Right-click: gone for tonight (not in a test).
	f:SetScript("OnMouseUp", function(self, button)
		if button == "RightButton" then
			if not testMode and ns.db then
				ns.db.newYearHiddenFor = date("%Y", Now())
			end
			self:Hide()
		end
	end)
	f:SetScript("OnEnter", function(self)
		if GameTooltip then
			GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
			GameTooltip:SetText(ns:L("NEWYEAR_SW"), 1, 0.82, 0)
			GameTooltip:AddLine(ns:L("NEWYEAR_CLOCK_TT"), 1, 1, 1, true)
			GameTooltip:Show()
		end
	end)
	f:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	f:Hide()
	clock = f
	return f
end

--- The fireworks of the night (the level-up fireworks, three rounds), through the calm door.
local function Celebrate(targetTime, why)
	local function Go()
		local late = Now() - targetTime
		if late > LATE_LIMIT then
			lastFire = ("%s: skipped, calm came %d min after midnight"):format(why, math.floor(late / 60))
			return
		end
		lastFire = why .. ": shown"
		if ns.PlayFireworksShow then
			ns.PlayFireworksShow(3)
		end
		happyUntil = Now() + 15
	end
	if ns.WhenCalm then
		if not ns.WhenCalm("newyear", Go, why) then
			local _, reason = ns.IsCalm()
			lastFire = ("%s: waiting (%s), until 0:15 at the latest"):format(why, tostring(reason))
		end
	else
		Go()
	end
end

local function Tick()
	local now = Now()
	local t = date("*t", now)
	if not CountdownOn() then
		state = "off (switch)"
		if clock then
			clock:Hide()
		end
		return
	end
	local year = t.year
	-- Midnight passed: 1 January 0:00-0:14, once per year (a test does not count).
	if t.month == 1 and t.day == 1 and t.hour == 0 and t.min < 15 then
		local key = tostring(year)
		local done
		if testMode then
			done = ns._mhTestFired
		else
			done = ns.db and ns.db.newYearFiredFor == key
		end
		if not done then
			if testMode then
				ns._mhTestFired = true
			elseif ns.db then
				ns.db.newYearFiredFor = key
			end
			Celebrate(time({ year = year, month = 1, day = 1, hour = 0, min = 0, sec = 0 }),
				testMode and "test" or ("new year " .. key))
		end
	end
	local calm, why = true, ""
	if ns.IsCalm then
		calm, why = ns.IsCalm()
	end
	local hidden = not testMode and ns.db and ns.db.newYearHiddenFor == tostring(year)
	if now < happyUntil then
		if calm and not hidden then
			Clock().text:SetText(ns:L("NEWYEAR_HAPPY"))
			clock:Show()
		elseif clock then
			clock:Hide()
		end
		state = "Happy New Year shown"
		return
	end
	-- A test also ends when its fireworks were skipped (it waited past 0:15 for calm).
	if testMode and t.month == 1 and t.day == 1 and (t.hour > 0 or t.min >= 15) then
		testMode, testOffset, happyUntil = false, 0, 0
		state = "test finished (the fireworks waited too long for calm)"
		return
	end
	if testMode and happyUntil > 0 and now >= happyUntil then
		testMode, testOffset, happyUntil = false, 0, 0 -- the test is over: back to the real clock
		state = "test finished"
		if clock then
			clock:Hide()
		end
		return
	end
	if t.month == 12 and t.day == 31 and t.hour >= COUNT_FROM_HOUR then
		local target = time({ year = year + 1, month = 1, day = 1, hour = 0, min = 0, sec = 0 })
		if hidden then
			state = "31 Dec: hidden for tonight (right-click)"
			if clock then
				clock:Hide()
			end
		elseif not calm then
			state = "31 Dec: hidden while " .. tostring(why)
			if clock then
				clock:Hide()
			end
		else
			Clock().text:SetText(ns:L("NEWYEAR_LEFT_FMT"):format(ClockText(target - now)))
			clock:Show()
			state = "31 Dec: counting down"
		end
		return
	end
	state = ("waiting for 31 December %d:00 (your computer's clock)"):format(COUNT_FROM_HOUR)
	if clock then
		clock:Hide()
	end
end

function ns.IsNewYearCountdownOn()
	return CountdownOn()
end

function ns.SetNewYearCountdown(on)
	if ns.db then
		ns.db.newYearCountdown = on and true or false
	end
	Tick()
end

--------------------------------------------------------------------------------
-- Start, the season edge, /mh xmas
--------------------------------------------------------------------------------
local wasActive
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function()
	ApplyWinter()
	wasActive = WinterActive()
	if C_Timer and C_Timer.NewTicker then
		C_Timer.NewTicker(1, function()
			Tick()
			-- The coat goes on or off by itself when the date crosses 15 Dec or 2 Jan while you play.
			local active = WinterActive()
			if active ~= wasActive then
				wasActive = active
				ApplyWinter()
			elseif active and not hats["minimap button"] and MinimapButton() then
				ApplyWinter() -- the minimap button was made after login (Broker.lua): give it its hat now
			end
		end)
	end
end)

function ns.HandleXmasCommand(arg)
	arg = (arg or ""):lower()
	if arg == "test" then
		local y = tonumber(date("%Y")) or 2026
		testOffset = time({ year = y, month = 12, day = 31, hour = 23, min = 59, sec = 50 }) - time()
		testMode, happyUntil, ns._mhTestFired = true, 0, false
		print(P .. "New Year test: the clock pretends it is 31 December 23:59:50. Fireworks in 10 seconds (in a fight or an instance they wait, as on the real night).")
		Tick()
		return
	end
	local t = date("*t")
	-- What is really DRAWN (IsVisible: the thing and its window are shown), not what the switch says (20 Dec 2026: the
	-- first version said "logo: with the hat" while nothing was on screen).
	local nDeco = 0
	local names = {}
	for _, d in pairs(decorated) do
		nDeco = nDeco + 1
		local state2 = d.deco:IsVisible() and "drawn" or (d.deco:IsShown() and "on, window closed" or "off")
		names[#names + 1] = d.name .. " (" .. state2 .. ")"
	end
	local hatList = {}
	if not MinimapButton() then
		hatList[#hatList + 1] = "minimap button: not found (hidden in Settings, or LibDBIcon missing)"
	end
	for name, h in pairs(hats) do
		hatList[#hatList + 1] = name .. (h.tex:IsVisible() and " (drawn)" or (h.tex:IsShown() and " (on, not on screen)" or " (off)"))
	end
	local nSnow = 0
	for _ in pairs(snowy) do
		nSnow = nSnow + 1
	end
	print(P .. ("Winter look: switch %s; today %d %s by your computer's date, season 15 Dec - 2 Jan: %s -> %s."):format(
		WinterOn() and "on" or "off", t.day, date("%b"), InSeason(t) and "yes" or "no",
		WinterActive() and "ON" or "off"))
	print(P .. ("  hats: %s; holly windows: %d (%s); buttons with snow: %d."):format(
		#hatList > 0 and table.concat(hatList, ", ") or "none yet", nDeco,
		#names > 0 and table.concat(names, ", ") or "none opened yet", nSnow))
	print(P .. ("New Year countdown: switch %s; clock = your computer (%s); now: %s."):format(
		CountdownOn() and "on" or "off", date("%d %b %H:%M:%S", Now()), state))
	print(P .. ("  fireworks: %s. /mh xmas test = the last 10 seconds and the fireworks, now."):format(lastFire))
end
