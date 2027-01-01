--[[
	Midnight Helper — shared small-dialog chrome (gold frame, like Delve items popup).
]]

local _, ns = ...

local CONTENT_INSET = { L = 16, R = 16, T = 32, B = 16 }

function ns.ApplyMidnightDialogBackdrop(frame)
	if not frame or not frame.SetBackdrop then
		return
	end
	frame:SetBackdrop({
		bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
		tile = true,
		tileSize = 32,
		edgeSize = 32,
		insets = { left = 11, right = 12, top = 12, bottom = 11 },
	})
	frame:SetBackdropColor(0.06, 0.06, 0.1, 0.94)
end

-- MIN 0.7 → 0.5 on 22 Oct 2026 (Rob: "Laat alle MH-vensters met Shift+scroll kleiner kunnen, tot 0,5."): with text
-- size 1.5 the Elemental play card ran off his screen at 0.7 and the window does not scroll.
local MIN_SCALE, MAX_SCALE, SCALE_STEP = 0.5, 1.6, 0.1

--- Shift+scroll to resize, on every dialog rather than one of them.
---
--- The boss window has had this since Rob asked for it, and he has now asked again
--- looking at the setup panel: "dat moet eigenlijk gewoon voor al onze schermen". He is
--- right, and the reason it was not is that it was built into that one window instead of
--- into the thing every window already calls.
---
--- ⚠️ Only with Shift held. Plain scroll belongs to whatever is under the cursor — a
--- scroll frame, a list — and stealing it would break those.
---
--- ⚠️ Hook rather than replace. Some of these dialogs already handle the wheel; setting
--- our own script would silently kill theirs, which is the class of bug this project
--- keeps finding rather than causing.
---
--------------------------------------------------------------------------------
-- Where a window's place and size are kept: one set for the whole account (the default), or one per character
-- (Rob, 30 Oct 2026: "laten we het idd ook character afhankelijk maar met een switch en standaard op alle
-- characters" — place and size both). Per character, a window this character never moved or resized uses the shared
-- one; switching back to shared keeps the per-character sets for later.
--------------------------------------------------------------------------------

local function CharKey()
	local name = UnitName and UnitName("player")
	local realm = GetNormalizedRealmName and GetNormalizedRealmName()
	if type(name) ~= "string" or name == "" or type(realm) ~= "string" or realm == "" then
		return nil
	end
	return name .. "-" .. realm
end

function ns.AreWindowsPerCharacter()
	return ns.db and ns.db.ui and ns.db.ui.windowsPerChar == true or false
end

function ns.SetWindowsPerCharacter(on)
	if not ns.db then
		return
	end
	ns.db.ui = ns.db.ui or {}
	ns.db.ui.windowsPerChar = on and true or nil
end

--- `kind` = "dialogPos" or "dialogScale". The table this character writes to now.
local function WriteStore(kind)
	if not ns.db then
		return nil
	end
	ns.db.ui = ns.db.ui or {}
	local ui = ns.db.ui
	local ck = ns.AreWindowsPerCharacter() and CharKey()
	if ck then
		local all = ui[kind .. "Char"] or {}
		ui[kind .. "Char"] = all
		all[ck] = all[ck] or {}
		return all[ck]
	end
	ui[kind] = ui[kind] or {}
	return ui[kind]
end

--- This character's own value first (when per character is on), else the shared one.
local function ReadStore(kind, name)
	local ui = ns.db and ns.db.ui
	if not ui then
		return nil
	end
	local ck = ns.AreWindowsPerCharacter() and CharKey()
	local own = ck and ui[kind .. "Char"] and ui[kind .. "Char"][ck]
	if own and own[name] ~= nil then
		return own[name]
	end
	return ui[kind] and ui[kind][name]
end

--- Scale is remembered per frame name, so the panel someone made bigger stays bigger.
local function AttachScaling(frame, name)
	if frame._mhScalable then
		return
	end
	frame._mhScalable = true
	-- 20 Dec 2026 (Rob: "verder hoort de hulst in de schermen, toch ?"): every MH window passes here (registered dialogs
	-- and the SCALABLE_WINDOWS sweep), so this is the one door for the winter coat's holly (WinterTheme.lua decides
	-- the season, the switch, small windows and combat).
	if ns.WinterDecorate then
		pcall(ns.WinterDecorate, frame, ns.IS_FOREVER and "forever" or "midnight", name)
	end

	local function RestoreScale(self)
		local remembered = tonumber(ReadStore("dialogScale", name))
		if remembered and not (InCombatLockdown and InCombatLockdown() and self.IsProtected and self:IsProtected()) then
			pcall(self.SetScale, self, remembered)
		end
	end
	RestoreScale(frame)
	-- Again on every show, so switching between shared and per character needs no /reload.
	frame:HookScript("OnShow", RestoreScale)

	local function OnWheel(self, delta)
		if not (IsShiftKeyDown and IsShiftKeyDown()) then
			return
		end
		-- The travel popup parents the secure Hearthstone button: rescaling it in combat is a blocked action, and a
		-- pcall does not stop Blizzard from reporting that. Out of combat only, for every window alike.
		if InCombatLockdown and InCombatLockdown() then
			return
		end
		local cur = (self.GetScale and self:GetScale()) or 1
		local next_ = cur + (delta > 0 and SCALE_STEP or -SCALE_STEP)
		if next_ < MIN_SCALE then
			next_ = MIN_SCALE
		elseif next_ > MAX_SCALE then
			next_ = MAX_SCALE
		end
		if math.abs(next_ - cur) < 0.001 then
			return
		end
		pcall(self.SetScale, self, next_)
		local s = WriteStore("dialogScale")
		if s then
			s[name] = next_
		end
	end

	frame:EnableMouseWheel(true)
	if frame:GetScript("OnMouseWheel") then
		frame:HookScript("OnMouseWheel", OnWheel)
	else
		frame:SetScript("OnMouseWheel", OnWheel)
	end

	--- 🔴 Rob, 7 Oct 2026, on the shopping list: "ik kan deze niet met shift en scroll groter maken". The wheel goes to
	--- the TOPMOST frame under the cursor that takes it — a scroll list inside the window — so the window's own
	--- handler never ran over its content. Wrap those children: Shift = resize the window, otherwise their own scroll.
	--- Children made later (rows, a list built on first show) are picked up again on every show.
	local function WrapChildren(parent, depth)
		if depth > 6 or not parent.GetChildren then
			return
		end
		for _, child in ipairs({ parent:GetChildren() }) do
			if not child._mhScaleWrapped and child.IsMouseWheelEnabled and child:IsMouseWheelEnabled()
				and not (child.IsProtected and child:IsProtected()) then
				child._mhScaleWrapped = true
				local orig = child:GetScript("OnMouseWheel")
				child:SetScript("OnMouseWheel", function(c, delta, ...)
					if IsShiftKeyDown and IsShiftKeyDown() then
						OnWheel(frame, delta)
						return
					end
					if orig then
						return orig(c, delta, ...)
					end
				end)
			end
			WrapChildren(child, depth + 1)
		end
	end
	WrapChildren(frame, 1)
	frame:HookScript("OnShow", function(self)
		WrapChildren(self, 1)
	end)

	ns.RememberMidnightWindowPosition(frame, name)
end

--------------------------------------------------------------------------------
-- Position memory
--------------------------------------------------------------------------------

--- An Italian player's survey answer, 29 Oct 2026: the popups (the Great Vault one, for instance) should stay where
--- they were put after a logout. GEMETEN that day: every window could be dragged and kept its Shift+scroll size, but
--- not its place; the code set the default point again on every login. Now a window the player has DRAGGED comes back
--- where it was left. One that was never dragged keeps opening at its module's default.
--- ⚠️ Saved on drag-stop (frame or title bar) and once more at logout for windows dragged some other way; IsUserPlaced
--- is the client's own "the player moved this" flag, set by StartMoving. A docked window follows the main window and
--- is never restored over that. Not in combat for a protected frame (the travel popup parents a secure button).
--- /mh windows reset forgets every place and size. Shared or per character: WriteStore/ReadStore above.
local posTracked = {} -- frame -> name

local function CanMove(frame)
	if InCombatLockdown and InCombatLockdown() and frame.IsProtected and frame:IsProtected() then
		return false
	end
	return not (ns.IsMidnightDialogDocked and ns.IsMidnightDialogDocked(frame))
end

local function SavePosition(frame)
	local name = posTracked[frame]
	local store = WriteStore("dialogPos")
	if not (name and store and CanMove(frame)) then
		return
	end
	local p, _, rp, x, y = frame:GetPoint(1)
	if p then
		store[name] = { p, rp or p, x or 0, y or 0 }
	end
end

local function RestorePosition(frame)
	local name = posTracked[frame]
	local pos = name and ReadStore("dialogPos", name)
	if type(pos) ~= "table" or not pos[1] or not CanMove(frame) then
		return
	end
	frame:ClearAllPoints()
	frame:SetPoint(pos[1], UIParent, pos[2] or pos[1], tonumber(pos[3]) or 0, tonumber(pos[4]) or 0)
end

function ns.RememberMidnightWindowPosition(frame, name)
	if not (frame and name) or posTracked[frame] then
		return
	end
	-- 30 Dec 2026 (Rob: "waarom is mijn enchant window los van mijn character scherm"): a panel that belongs to another
	-- window places itself next to it on every show. Restoring a place on UIParent here pulled it loose. Such a panel sets
	-- frame._mhOwnPlace = true before it is registered: no place saved or restored; Shift+scroll size still is.
	if frame._mhOwnPlace then
		return
	end
	posTracked[frame] = name
	if frame:GetScript("OnDragStop") then
		frame:HookScript("OnDragStop", SavePosition)
	end
	-- After the module's own SetPoint, which runs before Show.
	frame:HookScript("OnShow", RestorePosition)
	if frame:IsShown() then
		RestorePosition(frame)
	end
end

local posEv = CreateFrame("Frame")
posEv:RegisterEvent("PLAYER_LOGOUT")
posEv:SetScript("OnEvent", function()
	for frame in pairs(posTracked) do
		if frame:IsShown() and frame.IsUserPlaced and frame:IsUserPlaced() then
			SavePosition(frame)
		end
	end
end)

--- For a panel with _mhOwnPlace that may be dragged: its distance to the window it belongs to ({ x, y } in the panel's
--- own units), shared or per character like every place. nil = never dragged. `x` nil forgets it.
function ns.SaveMidnightWindowOffset(name, x, y)
	local s = name and WriteStore("dialogOffset")
	if s then
		s[name] = x and { x, y } or nil
	end
end

function ns.GetMidnightWindowOffset(name)
	local o = ReadStore("dialogOffset", name)
	if type(o) == "table" and type(o[1]) == "number" and type(o[2]) == "number" then
		return o[1], o[2]
	end
	return nil
end

--- /mh windows reset: every window back to its default place and size (after a /reload).
function ns.ResetMidnightWindowMemory()
	if ns.db and ns.db.ui then
		ns.db.ui.dialogPos = nil
		ns.db.ui.dialogScale = nil
		ns.db.ui.dialogPosChar = nil
		ns.db.ui.dialogScaleChar = nil
		ns.db.ui.dialogOffset = nil
		ns.db.ui.dialogOffsetChar = nil
	end
end

--- Shift+scroll for a window that does not go through RegisterMidnightDialogPopup (no dock button, no Escape).
ns.MakeMidnightWindowScalable = AttachScaling

--- 🔴 "IK WIL DAT GEWOON ALLE SCHERMEN DIT MOETEN KUNNEN" — Rob, 7 Oct 2026, after the second time. Only the windows
--- that call RegisterMidnightDialogPopup had it (17 of them); the shopping lists, the course, the changelog and the
--- travel popup did not. Most windows are built lazily on first open, so a single pass at login finds almost none:
--- a light sweep picks each one up the moment it exists. Name lookups only, every 2 seconds.
--- ⚠️ NOT in this list, on purpose: windows with their OWN Shift+scroll (main window, boss window, delve coach,
--- consumable board, party targets, toasts, missing-buff/openables icons), alerts and bars that do not take the mouse,
--- secure bars, dropdown menus, and the tooltip-strata hover previews (mounts, rares, trading post).
local SCALABLE_WINDOWS = {
	"MidnightHelperNewYearClock", -- 20 Dec 2026: the New Year countdown clock (WinterTheme.lua)
	"MidnightHelperBriefNotice","MidnightHelperBarPlanCard", "MidnightHelperAltBoardCard",
	"MidnightHelperAltBoardWindow", "MidnightHelperChangelogFrame", "MidnightHelperCurioAdvicePanel",
	"MidnightHelperCraftShoppingList", "MidnightHelperRaidShoppingList", "MidnightHelperDelveCoachPicker",
	"MidnightHelperDelveCuriosPopup", "MidnightHelperDelveShareCopy", "MidnightHelperDelveItemsPopup",
	"MH_TravelPopup", "MidnightHelperDiscordCopyBox", "MidnightHelperFpsPanel", "MidnightHelperEditModeBox",
	"MidnightHelperRezLust", "MidnightHelperKeyBlock", "MidnightHelperModelPreview", "MidnightHelperMidnightAchList",
	"MidnightHelperLayoutWizard", "MidnightHelperGrowthPrompt", "MidnightHelperProfGuideUrlCopy",
	"MidnightHelperProfGuide", "MidnightHelperCourseWindow", "MidnightHelperPawnCopyBox",
	"MidnightHelperVaultReminderPopup", "MidnightHelperVaultAdvisorBanner", "MidnightHelperValeeraPopup",
	"MidnightHelperMapProbe", "MidnightHelperCombatLogLamp", "MidnightHelperCodexAdvicePanel", "MidnightHelperGearLadder",
	"MidnightHelperShoppingGuide",
	-- 11 Nov 2026: found by the new window check (tools/window_check.py, C5): the interrupt/dispel prompt can be
	-- dragged (EnableMouse + SetMovable) but had no way to resize. A display frame, not secure, so the sweep may scale it.
	"MidnightHelperActionPrompt",
	-- 24 Nov 2026: the key block's "Why these keys?" sheet (KeyBlock.lua ns.ShowKeyBlockWhy); text only, not secure.
	"MidnightHelperKeyBlockWhy",
}

--- @return boolean allDone every listed window exists and has its scaling
local function SweepScalableWindows()
	local allDone = true
	for _, name in ipairs(SCALABLE_WINDOWS) do
		local f = _G[name]
		if f and not f._mhScalable and f.EnableMouseWheel then
			AttachScaling(f, name)
		end
		if not (f and f._mhScalable) then
			allDone = false
		end
	end
	return allDone
end

if C_Timer and C_Timer.NewTicker then
	C_Timer.NewTicker(2, function(self)
		-- Attaching restores a remembered scale, and the travel popup is protected in combat.
		-- 5 Dec 2026 (code review B7): once every listed window has its scaling there is nothing left to do, so the
		-- ticker stops (a named frame stays in _G for the session). Windows never opened keep it going, as before.
		if ns.db and not (InCombatLockdown and InCombatLockdown()) then
			if SweepScalableWindows() then
				self:Cancel()
			end
		end
	end)
end

--------------------------------------------------------------------------------
-- Docking: stick a dialog to the right edge of the main window
--------------------------------------------------------------------------------

--- Rob, 27 aug 2026: he searched MH for "stats", found the entry, and expected the
--- window to appear stuck to the right of the main frame instead of floating in the
--- middle. Offered three options and he picked the widest: every dialog can dock, with
--- a button to let go again.
---
--- ⚠️ DOCKED MEANS ATTACHED, INCLUDING WHEN THE MAIN WINDOW GOES AWAY. A dialog left
--- hanging in empty space after its anchor closed is worse than one that closes with
--- it. Reopening the main window does NOT bring it back — that would be a window
--- appearing unbidden, which this addon spent 27 aug removing from two other features.
---
--- ⚠️ NOT IN COMBAT. Some of these dialogs sit near action-bar work (BarPlanCard,
--- LayoutWizard), and re-anchoring a frame that parents a secure button is blocked in
--- combat. The move is deferred rather than attempted and lost.
local DOCK_GAP = 6
local docked = {}          -- frame -> saved key, for the ones currently attached
local pendingDock = {}     -- frame -> true, a move that combat postponed

local function MainWindow()
    local f = _G.MidnightHelperMainUI
    return (f and f.GetName) and f or nil
end

local function DockStore()
    if not ns.db then
        return nil
    end
    ns.db.ui = ns.db.ui or {}
    ns.db.ui.dialogDock = ns.db.ui.dialogDock or {}
    return ns.db.ui.dialogDock
end

local function ApplyDock(frame)
    local main = MainWindow()
    if not (frame and main) then
        return false
    end
    if InCombatLockdown and InCombatLockdown() then
        pendingDock[frame] = true
        return false
    end
    pendingDock[frame] = nil
    -- Scale differs per dialog, so the offset has to be expressed in the dialog's own
    -- units or a scaled-up window lands short of the edge it is supposed to touch.
    local s = (frame.GetScale and frame:GetScale()) or 1
    if s <= 0 then
        s = 1
    end
    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", main, "TOPRIGHT", DOCK_GAP / s, 0)
    return true
end

--- Follow the main window, and leave with it.
local function EnsureDockWatcher()
    if ns._mhDockWatcher then
        return
    end
    local main = MainWindow()
    if not main then
        return
    end
    ns._mhDockWatcher = true

    main:HookScript("OnHide", function()
        for frame in pairs(docked) do
            if frame.IsShown and frame:IsShown() then
                frame:Hide()
            end
        end
    end)

    -- The main window is movable, and SetPoint alone does not follow a drag on some
    -- frames once they have been re-anchored, so re-apply when it stops moving.
    if main.HookScript and main:GetScript("OnDragStop") then
        main:HookScript("OnDragStop", function()
            for frame in pairs(docked) do
                ApplyDock(frame)
            end
        end)
    end

    local combat = CreateFrame("Frame")
    combat:RegisterEvent("PLAYER_REGEN_ENABLED")
    combat:SetScript("OnEvent", function()
        for frame in pairs(pendingDock) do
            ApplyDock(frame)
        end
    end)
end

--- @return boolean docked
function ns.IsMidnightDialogDocked(frame)
    return docked[frame] and true or false
end

--- The dock button as wide as its text (+ a little air), so a long or translated label never reaches the close button.
local function FitDockButton(b)
    local fs = b and b.GetFontString and b:GetFontString()
    local w = fs and fs.GetStringWidth and fs:GetStringWidth()
    if w and w > 0 then
        b:SetWidth(math.ceil(w) + 6)
    end
end

--- Attach or release. Returns the new state.
function ns.SetMidnightDialogDocked(frame, want, name)
    if not frame then
        return false
    end
    name = name or (frame.GetName and frame:GetName())
    local store = DockStore()
    if want then
        if not MainWindow() then
            -- No anchor, no dock. Saying so beats a button that does nothing.
            return false
        end
        EnsureDockWatcher()
        docked[frame] = name or true
        if name and store then
            store[name] = true
        end
        ApplyDock(frame)
    else
        docked[frame] = nil
        pendingDock[frame] = nil
        if name and store then
            store[name] = nil
        end
        -- Released where it stands, not teleported home: the player just looked at it
        -- there.
        if not (InCombatLockdown and InCombatLockdown()) then
            local p, _rel, rp, x, y = frame:GetPoint(1)
            if p then
                frame:ClearAllPoints()
                frame:SetPoint(p, UIParent, rp or p, x or 0, y or 0)
            end
        end
    end
    if frame._mhDockBtn then
        frame._mhDockBtn:SetText(ns:L(want and "DIALOG_UNDOCK" or "DIALOG_DOCK"))
        FitDockButton(frame._mhDockBtn)
    end
    return want and true or false
end

--- A small text button, top-right of the dialog, next to the close button.
local function AttachDockButton(frame, name)
    if frame._mhDockBtn or not frame.CreateFontString then
        return
    end
    local b = CreateFrame("Button", nil, frame)
    b:SetSize(88, 16)
    -- Rob, 7 Nov 2026 (screenshot, How you play): "schoonheidsfoutje, de dock to window knop". The fixed 88 px box was
    -- narrower than "Dock to window", so the centred text ran right, under the close button. The button now takes the
    -- width of its text (FitDockButton) and its right edge stays clear of a 32 px close button at -6.
    b:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -38, -10)
    b:SetNormalFontObject("GameFontNormalSmall")
    b:SetHighlightFontObject("GameFontHighlightSmall")
    b:SetText(ns:L("DIALOG_DOCK"))
    FitDockButton(b)
    b:SetScript("OnClick", function()
        ns.SetMidnightDialogDocked(frame, not ns.IsMidnightDialogDocked(frame), name)
    end)
    frame._mhDockBtn = b
    -- Rob, 7 Nov 2026 (two screenshots, Dutch then Automatic): the label was set once, so after a language switch it
    -- kept the old language. Ask again every time the window opens.
    if frame.HookScript then
        frame:HookScript("OnShow", function(self)
            if self._mhDockBtn then
                self._mhDockBtn:SetText(ns:L(docked[self] and "DIALOG_UNDOCK" or "DIALOG_DOCK"))
                FitDockButton(self._mhDockBtn)
            end
        end)
    end

    -- 🔴 DRAGGING A DOCKED WINDOW LETS GO OF IT. Without this the frame moves under the
    -- cursor while still counting as docked, and snaps back the next time the main
    -- window moves — the player would have to undo something they never knowingly did.
    -- Pulling a window off its anchor IS the gesture for undocking.
    if frame.GetScript and frame:GetScript("OnDragStart") then
        frame:HookScript("OnDragStart", function(self)
            if docked[self] then
                ns.SetMidnightDialogDocked(self, false, name)
            end
        end)
    end

    -- Restore what this window was last set to.
    local store = DockStore()
    if name and store and store[name] then
        ns.SetMidnightDialogDocked(frame, true, name)
    end
end

function ns.RegisterMidnightDialogPopup(frame)
	if not frame then
		return
	end
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:SetClampedToScreen(true)
	local name = frame.GetName and frame:GetName()
	-- Scaling needs a name to remember it by; an anonymous dialog simply does not get it.
	if name then
		AttachScaling(frame, name)
		-- No dock button in WoW Forever. Rob, 20 Nov 2026 (via sparring, verbatim): "ja haal ze maar uit alle forerver
		-- vensters" (after 17 Nov: "het knopje dock en undock is eigenlijk nergens meer nodig"). The overview IS the main
		-- window there. Retail keeps it. Windows that anchor their title to frame._mhDockBtn fall back when it is nil.
		-- 26 Nov 2026 (Rob's Midnight screenshots): a window that is not a page of the main window says so with
		-- frame._mhNoDock (the Move bar, where the button lay across Done; the click card). A dock saved for it before
		-- is dropped, so it does not stay glued to the main window.
		if frame._mhNoDock then
			local store = DockStore()
			if store and store[name] then
				store[name] = nil
			end
		elseif not ns.IS_FOREVER then
			AttachDockButton(frame, name)
		end
	end
	-- 27 Nov 2026 (Rob: one window at a time, choice B): a page window joins the stack (WindowStack.lua; others ignore it).
	if ns.MidnightPageAttach then
		pcall(ns.MidnightPageAttach, frame)
	end
	-- 1 Jan 2027: frame._mhNoEscape = stays out of the Escape list. Blizzard closes that whole list for other reasons too
	-- than the Escape key, so a panel that must stay up during a flight does not belong in it (ForeverFlightTimer.lua).
	if not name or frame._mhNoEscape or type(UISpecialFrames) ~= "table" then
		return
	end
	for i = 1, #UISpecialFrames do
		if UISpecialFrames[i] == name then
			return
		end
	end
	UISpecialFrames[#UISpecialFrames + 1] = name
end

--------------------------------------------------------------------------------
-- 🔴 LOGIN QUESTIONS: REST BETWEEN THEM, AND NO CLICK-THROUGH (13 Nov 2026). Rob, new Forever character: "ik klikte
-- alleen in de keuze voor welke richting ga ik uit", and yet the bar layout was set and the reload popup came. The
-- bar layout question opened (since 2ef8724, "Eén voor één") 0-2 s after the direction question closed, at the same
-- place under the mouse; its Yes lies inside the second direction band (sparring's sum, AFGELEID). A second click
-- landed on Yes. So, for the whole chain (direction → bar layout → choice window):
--   - the next question waits until ~1.5 s after the previous one closed (ns.LoginQuestionRestLeft), and
--   - a question's buttons ignore clicks for its first 0.7 s on screen (ns.GuardFreshClicks).
--------------------------------------------------------------------------------
local LOGIN_REST, FRESH_GUARD = 1.5, 0.7
local questionClosedAt

--- A login question closed just now (call from its OnHide).
function ns.LoginQuestionClosed()
	questionClosedAt = GetTime and GetTime() or nil
end

--- Seconds since the last login question closed, or nil if none closed this session.
function ns.LoginQuestionClosedAgo()
	if not (questionClosedAt and GetTime) then
		return nil
	end
	return GetTime() - questionClosedAt
end

--- Seconds of rest still to wait before the next login question may appear (0 = may appear now).
function ns.LoginQuestionRestLeft()
	local ago = ns.LoginQuestionClosedAgo()
	if not ago then
		return 0
	end
	local left = LOGIN_REST - ago
	return left > 0 and left or 0
end

--- On every show, disable the buttons getButtons(frame) returns for the first 0.7 s, then enable them again. Also
--- stamps frame._mhShownAt (GetTime) so a click handler can say how long the question had been on screen.
function ns.GuardFreshClicks(frame, getButtons)
	if not (frame and frame.HookScript and getButtons) then
		return
	end
	local function each(fn)
		local ok, list = pcall(getButtons, frame)
		if ok and type(list) == "table" then
			for _, b in pairs(list) do
				if b and b[fn] then
					pcall(b[fn], b)
				end
			end
		end
	end
	frame:HookScript("OnShow", function(self)
		self._mhShownAt = GetTime and GetTime() or nil
		each("Disable")
		if C_Timer and C_Timer.After then
			C_Timer.After(FRESH_GUARD, function()
				each("Enable")
			end)
		else
			each("Enable")
		end
	end)
end

--- Center of screen, slightly above the character (same idea as Delve items popup).
function ns.PositionMidnightPopupAboveCharacter(frame, offsetY)
	if not frame then
		return
	end
	frame:ClearAllPoints()
	frame:SetPoint("CENTER", UIParent, "CENTER", 0, tonumber(offsetY) or 120)
end

function ns.EnsureMidnightDialogTitleBar(frame)
	if frame._mhTitleBar and frame._mhContent then
		return frame._mhTitleBar, frame._mhContent
	end
	local content = CreateFrame("Frame", nil, frame)
	content:SetPoint("TOPLEFT", frame, "TOPLEFT", CONTENT_INSET.L, -CONTENT_INSET.T)
	content:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -CONTENT_INSET.R, CONTENT_INSET.B)
	frame._mhContent = content

	local titleBar = CreateFrame("Frame", nil, content)
	titleBar:SetHeight(22)
	titleBar:SetPoint("TOPLEFT", content, "TOPLEFT", 0, 0)
	titleBar:SetPoint("TOPRIGHT", content, "TOPRIGHT", -28, 0)
	titleBar:EnableMouse(true)
	titleBar:RegisterForDrag("LeftButton")
	titleBar:SetScript("OnDragStart", function()
		frame:StartMoving()
	end)
	titleBar:SetScript("OnDragStop", function()
		frame:StopMovingOrSizing()
		SavePosition(frame)
	end)
	frame._mhTitleBar = titleBar
	return titleBar, content
end

function ns.AttachMidnightDialogCloseButton(frame, onClose)
	local close = frame._mhCloseBtn
	if not close then
		close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
		frame._mhCloseBtn = close
	end
	close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -6, -6)
	close:SetFrameLevel((frame:GetFrameLevel() or 100) + 50)
	close:EnableMouse(true)
	close:RegisterForClicks("AnyUp")
	close:SetScript("OnClick", function()
		if onClose then
			onClose()
		end
		frame:Hide()
	end)
	return close
end

function ns.StyleMidnightEditBoxHost(editBox, parent)
	if not editBox or not parent then
		return nil
	end
	local bg = CreateFrame("Frame", nil, parent, "BackdropTemplate")
	bg:SetPoint("TOPLEFT", editBox, "TOPLEFT", -8, 6)
	bg:SetPoint("BOTTOMRIGHT", editBox, "BOTTOMRIGHT", 8, -6)
	if bg.SetBackdrop then
		bg:SetBackdrop({
			bgFile = "Interface\\Buttons\\WHITE8X8",
			edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
			tile = true,
			tileSize = 8,
			edgeSize = 10,
			insets = { left = 2, right = 2, top = 2, bottom = 2 },
		})
		bg:SetBackdropColor(0.05, 0.05, 0.08, 0.92)
		bg:SetBackdropBorderColor(0.55, 0.45, 0.28, 0.9)
	end
	editBox:SetFrameLevel(bg:GetFrameLevel() + 2)
	return bg
end
