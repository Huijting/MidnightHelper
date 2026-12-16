--[[
	Midnight Helper — interactive UI tour (coach-marks). The "wow" upgrade of the
	Start Here "How it works" walkthrough: a guided overlay that highlights real UI
	frames one step at a time with a gold box and a callout bubble (title/body +
	Back / Next / Skip + "Step N of M" + a progress bar).

	Robust by design: highlight + bubble anchor RELATIVE to the live target frame
	(no manual coordinate maths, so it survives any UI scale), and a step whose
	target frame isn't available is skipped, so the tour never points at nothing.

	16 Dec 2026 (Rob via Sparring 16-12, letterlijk: "hij geeft een soort rondleiding met Next en hij elke keer alles
	keurig aangeeft. Dat wil ik ook." — after a screenshot of DropCounter's guided tour; "forever"): ONE engine, several
	tours. ns.RegisterUITour(id, def) adds one; ns.StartTour(id) runs it. The Midnight tour (below) is "midnight" and
	ns.StartUITour() still starts it. A step may now:
	  open      = function() … end   run first (open a tab / page), then the target is looked up;
	  frameFn   = returns the target frame, or TWO frames: the gold box then spans from the first's top-left to the
	              second's bottom-right (a whole row of tabs);
	  title / body = functions returning the text (a tab's own label), or titleKey / bodyKey as before;
	  anchor    = "BELOW" / "ABOVE" / "RIGHT" / "LEFT", or a function returning one.
	A step whose target is missing or not visible after `open` is dropped from this run (the count shrinks with it).
	def = { steps = {…}, prepare = fn (show the window), host = fn (the window; hiding it ends the tour),
	        onEnd = fn(finished) }. ns.UITourCheck(id) prints per step whether its target was found (/mh tour check).
]]

local _, ns = ...

-- Steps of the Midnight tour. frameFn resolves the live target frame (nil/hidden = skipped).
local STEPS = {
	{
		frameFn = function() return ns._mhLayoutRefs and ns._mhLayoutRefs.sidebar end,
		titleKey = "TOUR_CM_ROOMS_TITLE", bodyKey = "TOUR_CM_ROOMS_BODY", anchor = "RIGHT",
		-- 4.0 look: no tab list under the rooms any more, a room opens its cards.
		lookTitleKey = "TOUR_CM_ROOMS_TITLE_LOOK", lookBodyKey = "TOUR_CM_ROOMS_BODY_LOOK",
	},
	{
		frameFn = function() return ns.mhSearchBar end,
		titleKey = "TOUR_CM_SEARCH_TITLE", bodyKey = "TOUR_CM_SEARCH_BODY", anchor = "BELOW",
	},
	{
		frameFn = function() return ns.mhFavRow end,
		titleKey = "TOUR_CM_FAV_TITLE", bodyKey = "TOUR_CM_FAV_BODY", anchor = "BELOW",
	},
	{
		frameFn = function() return _G.MidnightHelperInfoToggleBtn end,
		titleKey = "TOUR_CM_INFO_TITLE", bodyKey = "TOUR_CM_INFO_BODY", anchor = "BELOW",
	},
	{
		frameFn = function() return ns._mhLayoutRefs and ns._mhLayoutRefs.content end,
		titleKey = "TOUR_CM_CONTENT_TITLE", bodyKey = "TOUR_CM_CONTENT_BODY", anchor = "ABOVE",
	},
}

local TOURS = {}
local current -- the def of the running tour
local overlay
local active = {} -- the steps of this run (a step without a target is dropped when reached)
local idx = 0
local hooked = {} -- host frames whose OnHide already ends a tour
local shownStep -- the step on screen now (its `leave` runs when the tour moves on or ends)

--- A step may have `leave` (16 Dec 2026): undo what its `open` did (the Forever tour opens the group panel for a step).
local function Leave(step)
	if step and step.leave then
		pcall(step.leave)
	end
end

function ns.RegisterUITour(id, def)
	if type(id) == "string" and type(def) == "table" and type(def.steps) == "table" then
		TOURS[id] = def
	end
end

ns.RegisterUITour("midnight", {
	steps = STEPS,
	-- The main window must be open so frames have a position.
	prepare = function()
		if ns.ShowMainUI then
			ns:ShowMainUI()
		end
	end,
	host = function() return ns.mainUI end,
})

local BUBBLE_W, BUBBLE_H = 340, 156

local function EnsureOverlay()
	if overlay then
		return overlay
	end
	local o = CreateFrame("Frame", "MidnightHelperTourOverlay", UIParent)
	o:SetFrameStrata("FULLSCREEN_DIALOG")
	o:SetAllPoints(UIParent)
	o:EnableMouse(true) -- swallow background clicks during the guided tour
	o:Hide()

	-- ESC ends the tour instead of closing the main window underneath it (F4.2).
	-- The overlay captures keyboard while shown; ESCAPE is consumed (not propagated)
	-- so the game menu / main window don't also react, other keys pass through so
	-- movement still works. On hide (ESC, Skip, or EndUITour) the step index resets.
	o:EnableKeyboard(true)
	o:SetPropagateKeyboardInput(true)
	o:SetScript("OnKeyDown", function(self, key)
		if key == "ESCAPE" then
			self:SetPropagateKeyboardInput(false)
			ns.EndUITour()
		else
			self:SetPropagateKeyboardInput(true)
		end
	end)
	o:SetScript("OnHide", function()
		idx = 0
	end)

	-- Gold highlight box: a frame anchored to the target's corners, with 4 edge lines.
	local hl = CreateFrame("Frame", nil, o)
	hl:SetFrameLevel(o:GetFrameLevel() + 2)
	local function edge()
		local t = hl:CreateTexture(nil, "OVERLAY")
		t:SetColorTexture(1, 0.82, 0.2, 0.95)
		return t
	end
	local top, bottom, left, right = edge(), edge(), edge(), edge()
	top:SetPoint("TOPLEFT", hl, "TOPLEFT", 0, 0)
	top:SetPoint("TOPRIGHT", hl, "TOPRIGHT", 0, 0)
	top:SetHeight(2)
	bottom:SetPoint("BOTTOMLEFT", hl, "BOTTOMLEFT", 0, 0)
	bottom:SetPoint("BOTTOMRIGHT", hl, "BOTTOMRIGHT", 0, 0)
	bottom:SetHeight(2)
	left:SetPoint("TOPLEFT", hl, "TOPLEFT", 0, 0)
	left:SetPoint("BOTTOMLEFT", hl, "BOTTOMLEFT", 0, 0)
	left:SetWidth(2)
	right:SetPoint("TOPRIGHT", hl, "TOPRIGHT", 0, 0)
	right:SetPoint("BOTTOMRIGHT", hl, "BOTTOMRIGHT", 0, 0)
	right:SetWidth(2)
	o.hl = hl

	-- Callout bubble.
	local bubble = CreateFrame("Frame", nil, o, "BackdropTemplate")
	bubble:SetSize(BUBBLE_W, BUBBLE_H)
	bubble:SetFrameLevel(o:GetFrameLevel() + 6)
	bubble:SetClampedToScreen(true)
	if bubble.SetBackdrop then
		bubble:SetBackdrop({
			bgFile = "Interface\\Buttons\\WHITE8X8",
			edgeFile = "Interface\\Buttons\\WHITE8X8",
			tile = true, tileSize = 8, edgeSize = ns.EdgeSize(),
			insets = { left = 1, right = 1, top = 1, bottom = 1 },
		})
		bubble:SetBackdropColor(0.10, 0.09, 0.12, 0.98)
		bubble:SetBackdropBorderColor(0.85, 0.7, 0.35, 1)
	end
	o.bubble = bubble

	local title = bubble:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	title:SetFontObject(ns.MHScalableFont and ns.MHScalableFont("GameFontHighlightLarge") or "GameFontHighlightLarge") -- volg de tekstschaal (F4.6)
	title:SetPoint("TOPLEFT", bubble, "TOPLEFT", 12, -10)
	title:SetPoint("RIGHT", bubble, "RIGHT", -12, 0)
	title:SetJustifyH("LEFT")
	bubble.title = title

	local body = bubble:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	body:SetFontObject(ns.MHScalableFont and ns.MHScalableFont("GameFontHighlightSmall") or "GameFontHighlightSmall") -- volg de tekstschaal (F4.6)
	body:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -6)
	body:SetPoint("RIGHT", bubble, "RIGHT", -12, 0)
	body:SetJustifyH("LEFT")
	body:SetWordWrap(true)
	body:SetTextColor(0.88, 0.86, 0.8)
	bubble.body = body

	-- Progress (16 Dec 2026): a thin gold bar above the buttons, and "Step N of M".
	local track = bubble:CreateTexture(nil, "ARTWORK")
	track:SetColorTexture(1, 1, 1, 0.12)
	track:SetPoint("BOTTOMLEFT", bubble, "BOTTOMLEFT", 12, 34)
	track:SetPoint("BOTTOMRIGHT", bubble, "BOTTOMRIGHT", -12, 34)
	track:SetHeight(3)
	local fill = bubble:CreateTexture(nil, "OVERLAY")
	fill:SetColorTexture(1, 0.82, 0.2, 0.95)
	fill:SetPoint("TOPLEFT", track, "TOPLEFT", 0, 0)
	fill:SetPoint("BOTTOMLEFT", track, "BOTTOMLEFT", 0, 0)
	fill:SetWidth(1)
	bubble.progress = fill

	local counter = bubble:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	counter:SetPoint("BOTTOMLEFT", bubble, "BOTTOMLEFT", 12, 11)
	bubble.counter = counter

	local function mkBtn(w, onClick)
		local b = CreateFrame("Button", nil, bubble, "UIPanelButtonTemplate")
		b:SetSize(w, 20)
		b:SetScript("OnClick", onClick)
		return b
	end
	bubble.skip = mkBtn(64, function() ns.EndUITour() end)
	bubble.skip:SetPoint("BOTTOMRIGHT", bubble, "BOTTOMRIGHT", -12, 8)
	bubble.next = mkBtn(72, function() ns._mhTourStep(1) end)
	bubble.next:SetPoint("RIGHT", bubble.skip, "LEFT", -6, 0)
	bubble.back = mkBtn(60, function() ns._mhTourStep(-1) end)
	bubble.back:SetPoint("RIGHT", bubble.next, "LEFT", -6, 0)

	overlay = o
	return o
end

--- A step's target: run its `open`, then look it up. @return frame, secondFrame or nil, whyNot
local function Resolve(step)
	if step.open then
		local ok, err = pcall(step.open)
		if not ok then
			return nil, nil, "opening failed: " .. tostring(err)
		end
	end
	if not step.frameFn then
		return nil, nil, "no frameFn"
	end
	local ok, f, f2 = pcall(step.frameFn)
	if not ok then
		return nil, nil, "lookup failed: " .. tostring(f)
	end
	if type(f) ~= "table" or not f.IsVisible then
		return nil, nil, "target not found"
	end
	if not f:IsVisible() then
		return nil, nil, "target found but not visible"
	end
	if f2 ~= nil and (type(f2) ~= "table" or not f2.IsVisible or not f2:IsVisible()) then
		f2 = nil
	end
	return f, f2
end

local function Text(fnOrKey, key)
	if type(fnOrKey) == "function" then
		local ok, t = pcall(fnOrKey)
		if ok and type(t) == "string" then
			return t
		end
	end
	return key and ns:L(key) or ""
end

-- Position the highlight + bubble onto the current step's target. dir = the way we were going (a step without a
-- target is dropped and the next one in that direction is tried).
local function ApplyStep(dir)
	local o = overlay
	local f, f2
	if shownStep then
		Leave(shownStep)
		shownStep = nil
	end
	while true do
		local step = active[idx]
		if not step then
			ns.EndUITour(idx > #active)
			return
		end
		f, f2 = Resolve(step)
		if f then
			shownStep = step
			break
		end
		Leave(step)
		table.remove(active, idx)
		if (dir or 1) < 0 then
			idx = idx - 1
			if idx < 1 then
				idx = 1
				dir = 1
			end
		end
	end
	local step = active[idx]

	o.hl:ClearAllPoints()
	o.hl:SetPoint("TOPLEFT", f, "TOPLEFT", -3, 3)
	o.hl:SetPoint("BOTTOMRIGHT", f2 or f, "BOTTOMRIGHT", 3, -3)
	o.hl:Show()

	local b = o.bubble
	b:ClearAllPoints()
	local a = step.anchor or "BELOW"
	if type(a) == "function" then
		local ok, v = pcall(a)
		a = ok and v or "BELOW"
	end
	if a == "RIGHT" then
		b:SetPoint("LEFT", o.hl, "RIGHT", 12, 0)
	elseif a == "LEFT" then
		b:SetPoint("RIGHT", o.hl, "LEFT", -12, 0)
	elseif a == "ABOVE" then
		b:SetPoint("BOTTOM", o.hl, "TOP", 0, 12)
	else
		b:SetPoint("TOP", o.hl, "BOTTOM", 0, -12)
	end

	local look = not (ns.IsClassicLookEnabled and ns:IsClassicLookEnabled())
	b.title:SetText(Text(step.title, (look and step.lookTitleKey) or step.titleKey))
	b.body:SetText(Text(step.body, (look and step.lookBodyKey) or step.bodyKey))
	-- Room for a long text: the bubble grows with its body (never smaller than before).
	local need = 10 + (b.title:GetStringHeight() or 16) + 6 + (b.body:GetStringHeight() or 40) + 50
	b:SetHeight(math.max(BUBBLE_H, need))
	b.counter:SetText(ns:L("TOUR_STEP_FMT"):format(idx, #active))
	b.progress:SetWidth(math.max(1, (BUBBLE_W - 24) * idx / math.max(1, #active)))

	if idx <= 1 then
		b.back:Disable()
	else
		b.back:Enable()
	end
	b.back:SetText(ns:L("TOUR_CM_BACK"))
	b.next:SetText(ns:L(idx >= #active and "TOUR_CM_DONE" or "TOUR_CM_NEXT"))
	b.skip:SetText(ns:L("TOUR_CM_SKIP"))
end

-- Advance (1) / go back (-1); finishing past the last step ends the tour.
function ns._mhTourStep(delta)
	if #active == 0 then
		return
	end
	delta = delta or 1
	idx = idx + delta
	if idx > #active then
		ns.EndUITour(true)
		return
	end
	if idx < 1 then
		idx = 1
	end
	ApplyStep(delta)
end

--- End the running tour. finished = true when the last step's Next/Done was pressed.
function ns.EndUITour(finished)
	local was = current
	current = nil
	if shownStep then
		Leave(shownStep)
		shownStep = nil
	end
	if overlay then
		overlay:Hide()
	end
	idx = 0
	if was and was.onEnd then
		pcall(was.onEnd, finished and true or false)
	end
end

function ns.IsUITourRunning(id)
	return overlay ~= nil and overlay:IsShown() and current ~= nil and (id == nil or current == TOURS[id])
end

function ns.StartTour(id)
	local def = TOURS[id or "midnight"]
	if not def then
		return false
	end
	if current then
		ns.EndUITour()
	end
	if def.prepare then
		pcall(def.prepare)
	end
	EnsureOverlay()
	-- Safety net: if the host window hides while the tour runs (closed by other means), end the tour too, so the
	-- click-blocking overlay can't outlive it (F4.2).
	local host = def.host and def.host()
	if type(host) == "table" and host.HookScript and not hooked[host] then
		hooked[host] = true
		host:HookScript("OnHide", function()
			if overlay and overlay:IsShown() and current and current.host and current.host() == host then
				ns.EndUITour()
			end
		end)
	end
	wipe(active)
	for _, s in ipairs(def.steps) do
		if not s.avail or s.avail() then
			active[#active + 1] = s
		end
	end
	if #active == 0 then
		return false
	end
	current = def
	idx = 1
	overlay:Show()
	ApplyStep(1)
	return true
end

function ns.StartUITour()
	return ns.StartTour("midnight")
end

--- /mh tour check: per step, does its target show up? (Opens each step's page on the way, like the tour does.)
function ns.UITourCheck(id)
	local def = TOURS[id or "midnight"]
	local P = "|cffffcc00Midnight Helper:|r "
	if not def then
		print(P .. "tour check: no tour \"" .. tostring(id) .. "\"")
		return
	end
	if current then
		ns.EndUITour()
	end
	if def.prepare then
		pcall(def.prepare)
	end
	local found, n = 0, 0
	print(P .. ("tour \"%s\": %d steps"):format(tostring(id), #def.steps))
	for i, s in ipairs(def.steps) do
		n = n + 1
		local title = Text(s.title, s.titleKey)
		if s.avail and not s.avail() then
			print(("  %2d %s: left out (not for you: %s)"):format(i, title, tostring(s.availWhy or "avail = false")))
		else
			local f, f2, why = Resolve(s)
			Leave(s)
			if f then
				found = found + 1
				print(("  %2d %s: found%s"):format(i, title, f2 and " (box over two frames)" or ""))
			else
				print(("  %2d %s: SKIPPED — %s"):format(i, title, tostring(why)))
			end
		end
	end
	print(("  %d of %d steps would show now. /mh tour = start it."):format(found, n))
	if def.afterCheck then
		pcall(def.afterCheck)
	end
end
