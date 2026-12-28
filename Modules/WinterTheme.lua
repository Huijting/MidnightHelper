local _, ns = ...

--[[
	WinterTheme.lua — a winter coat and a New Year countdown. Midnight and WoW Forever.

	Rob, 20 Dec 2026 (via Sparring 20-12), letterlijk: "a en b", "graag ook voor de midnight versie :)", and about the
	pictures: "en de kerst sfeer is goed". For 5.21.1.

	A) The winter coat, only from 15 to 26 December (the PC's date, date("*t"): the same clock the Codex uses for its
	   Winter Veil card, MidnightCodexData.lua InShowWindow). Until 28 Dec 2026 it ran to 2 January; Rob, 28 Dec (via
	   Sparring 28-12): "dat onze kerstversiering verdwijnt met de sneeuw en dergelijke, want kerstmis is voorbij. We
	   laten alleen maar het nieuwjaar, vuurwerk en dergelijke erin staan." The day, 26 December, is Sparring's choice.
	   The game's own feast (Winter Veil guide, Codex card) still runs to 2 January: not this file.
	   - a Christmas hat over the logo (minimap button, the Midnight title bar, the QuickBar's MH button): the normal
	     logo stays, the hat is its own picture tilted over the top-left edge;
	   - holly in the corners and a thin ribbon on the edge of the main window (Midnight gold, Forever copper);
	   - a line of snow on the top edge of the buttons (Midnight's tab buttons, every button of the Forever kit).
	   READABLE: the corners hang mostly outside the window (only ~13x6 px of holly inside), the ribbon is 6 px on the
	   edge line, the snow sits on top of the button (3 px above, 1 px inside). Mouse goes through all of it.
	   After 26 December everything is gone by itself. Switch: Settings and Quiet helpers ("Winter look"), on by default.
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
-- 20 Dec 2026, round 3 (Rob: "verder hoort de hulst in de schermen"; Sparring: about 1.5x bigger, clearly IN the corners,
-- not over text or buttons). The holly cluster fills about the top-left 80x64 of the 128 picture (GEMETEN 20 Dec). At 84 px
-- that is ~52x42; 30 px of it hangs outside the window, ~22x12 px of holly lies inside the corner. Buttons and cards of
-- the window draw ABOVE it (the decoration has the window's own frame level, its children are higher), so a close button
-- or a card in a corner covers the holly, never the other way round.
local CORNER_SIZE, CORNER_OUT = 84, 30
-- The ribbon (a picture strip) read as a dotted line of white dots (Sparring, Rob's screenshot): now a thin plain line
-- in the window's own metal colour, Midnight gold and Forever copper.
local LINE_W = 2
local LINE_COLOR = { midnight = { 0.86, 0.71, 0.42 }, forever = { 0.80, 0.47, 0.25 } }
-- Small windows (a notice, the New Year clock) get no holly: it would cover them.
local MIN_W, MIN_H = 260, 160
local SKIP = { MidnightHelperNewYearClock = true }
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

--- 15 - 26 Dec by the PC's date, both days included. The New Year part (B) does not look at this.
local function InSeason(t)
	t = t or (date and date("*t"))
	if type(t) ~= "table" then
		return false
	end
	local md = t.month * 100 + t.day
	return md >= 1215 and md <= 1226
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

--- A plain line just outside one edge of the window (LINE_W px), in the variant's metal colour.
local function EdgeLine(deco, win, side, c)
	local t = deco:CreateTexture(nil, "BORDER")
	t:SetColorTexture(c[1], c[2], c[3], 0.95)
	if side == "top" or side == "bottom" then
		local edge = side == "top" and "TOP" or "BOTTOM"
		local dy = side == "top" and LINE_W or 0
		t:SetPoint("TOPLEFT", win, edge .. "LEFT", -LINE_W, dy)
		t:SetPoint("TOPRIGHT", win, edge .. "RIGHT", LINE_W, dy)
		t:SetHeight(LINE_W)
	else
		local edge = side == "left" and "LEFT" or "RIGHT"
		local dx = side == "left" and -LINE_W or 0
		t:SetPoint("TOPLEFT", win, "TOP" .. edge, dx, 0)
		t:SetPoint("BOTTOMLEFT", win, "BOTTOM" .. edge, dx, 0)
		t:SetWidth(LINE_W)
	end
	return t
end

local function BigEnough(win)
	local w, h = win:GetWidth() or 0, win:GetHeight() or 0
	return w >= MIN_W and h >= MIN_H
end

--- On in the season; then see-through while the window is too small. Kept SHOWN (not hidden) for the size rule, so its
--- own OnSizeChanged keeps firing: a window built at size 0 and sized later still gets its holly.
local function ShowDeco(d)
	local on = WinterActive()
	if on then
		-- The window's own level: its children (buttons, cards, the close button) draw above the holly.
		d.deco:SetFrameLevel(d.win:GetFrameLevel() or 1)
	end
	d.deco:SetAlpha(BigEnough(d.win) and 1 or 0)
	d.deco:SetShown(on)
end

--- Holly in the four corners and a ribbon ON the edge of `win`. Called once per window by its own build (UI.lua main
--- window, ForeverOverview.lua).
--- 20 Dec 2026, after Rob's first test ("volgens mij mis ik dingen, zoals de kerst hulst"): the first version hung a
--- frame BEHIND the window and showed it from the window's OnShow hook. Nothing showed: AFGELEID from the code, the
--- Forever overview sets its own OnShow script AFTER this call, and SetScript drops an earlier HookScript. Now the
--- decoration is a CHILD of the window: it shows and hides with the window by itself, no hook needed. And it lies ON
--- TOP (mouse goes through), mostly outside the window's edge, so the text stays free.
--- Round 3 (20 Dec 2026): called for EVERY MH window by DialogPopup.lua AttachScaling (the door all named MH windows
--- pass), plus the main window (UI.lua) and the Forever overview. Small windows and the New Year clock are skipped.
function ns.WinterDecorate(win, variant, name)
	if not win or decorated[win] or (name and SKIP[name]) then
		return
	end
	-- A secure window must not get a new child in a fight (and the sweep runs out of combat anyway).
	if InCombatLockdown and InCombatLockdown() and win.IsProtected and win:IsProtected() then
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
	local d = { deco = deco, win = win, variant = variant, name = name or "?" }
	for _, side in ipairs({ "top", "bottom", "left", "right" }) do
		EdgeLine(deco, win, side, LINE_COLOR[variant])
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
	-- A window that grows past (or shrinks under) the minimum size gets (or loses) its holly.
	deco:SetScript("OnSizeChanged", function()
		ShowDeco(d)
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
	-- Round 3 (Rob: "ik vind de muts mooi maar staat net te ver af"): anchored to the logo itself (LibDBIcon's
	-- button.icon, 17-18 px in the middle of the 31 px button, GEMETEN in Libs/LibDBIcon-1.0.lua r.608-614), not to the
	-- button's corner, which lay ~7 px away from the logo.
	local mm = MinimapButton()
	if mm then
		WinterHat("minimap button", mm, mm.icon or mm, 22, 4, -3)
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
			-- The coat goes on or off by itself when the date crosses into 15 Dec or 27 Dec while you play.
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
	-- Every MH window has a decoration now: count them, and name only the ones drawn right now (open windows).
	local nDeco, nClosed, nOff = 0, 0, 0
	local names = {}
	for _, d in pairs(decorated) do
		nDeco = nDeco + 1
		if not d.deco:IsShown() then
			nOff = nOff + 1
		elseif not d.deco:IsVisible() then
			nClosed = nClosed + 1
		elseif (d.deco:GetAlpha() or 1) < 0.5 then
			names[#names + 1] = d.name .. " (too small)"
		else
			names[#names + 1] = d.name .. " (drawn)"
		end
	end
	names[#names + 1] = ("%d closed, %d off"):format(nClosed, nOff)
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
	print(P .. ("Winter look: switch %s; today %d %s by your computer's date, season 15 - 26 Dec: %s -> %s."):format(
		WinterOn() and "on" or "off", t.day, date("%b"), InSeason(t) and "yes" or "no",
		WinterActive() and "ON" or "off"))
	print(P .. ("  hats: %s; holly windows: %d (%s); buttons with snow: %d."):format(
		#hatList > 0 and table.concat(hatList, ", ") or "none yet", nDeco, table.concat(names, ", "), nSnow))
	print(P .. ("New Year countdown: switch %s; clock = your computer (%s); now: %s."):format(
		CountdownOn() and "on" or "off", date("%d %b %H:%M:%S", Now()), state))
	print(P .. ("  fireworks: %s. /mh xmas test = the last 10 seconds and the fireworks, now."):format(lastFire))
	print(P .. "  firework sound: " .. (ns.FireworksSoundReport and ns.FireworksSoundReport() or "not loaded") .. ".")
end
