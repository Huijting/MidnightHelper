local _, ns = ...

--[[
	Midnight Helper — right-click a card or notice on your screen: "Switch this off".

	13 Dec 2026, Sparring 13-12, Rob literally: "Uitzetten vanaf de melding zelf: uitzetten kan al via Settings, de
	zoekbalk en de FAQ, maar niet vanaf een melding of kaart op je scherm. Het voorstel is daarom rechtsklik -> "zet dit
	uit". Bron: CurseForge-reactie, 11 dec. Is een goed idee om te bouwen". The CurseForge comment: "can you just give us
	a way to turn off what we don't want or need?" The switches existed; the way to them did not start where the player
	was looking.

	ONE function for every card, so they all say the same and do the same:
	  - the switch is the SAME entry as in Settings (Modules/SettingsDefs.lua, by its `var`), never a second flag. Off
	    from here = off in Settings, and Settings turns it back on. A card without a Settings entry passes its own
	    `set`/`name`/`where` (the Forever overview's switches, for example).
	  - after switching off, a short line on the screen (BriefNotice), not only chat: what is off, and where it comes
	    back (CLAUDE.md: "zet je iets uit, zet de uitleg in dezelfde kamer als de knop").
	  - secure frames: hiding a protected frame in combat is blocked, so then the switch flips and the frame stays until
	    the fight ends (the module hides it on its own next show).

	Diagnosis: /mh switchoff lists every card that got the menu, with its switch and whether that switch was found.
]]

local L = function(key)
	return ns:L(key)
end

local attached = {} -- label -> spec (for /mh switchoff)

--- The Settings entry with this var, and the header of its section (nil when Forever dropped it, or it does not exist).
local function FindDef(var)
	if not (var and ns.GetSettingsDefs) then
		return nil
	end
	local ok, defs = pcall(ns.GetSettingsDefs)
	if not ok or type(defs) ~= "table" then
		return nil
	end
	for _, section in ipairs(defs) do
		for _, d in ipairs(section.items or {}) do
			if d.var == var then
				return d, section.header
			end
		end
	end
end

--- The Forever overview's Quiet helpers row with this title key (ForeverOverview.lua QUIET), or nil.
local function FindQuiet(key)
	if key and ns.FindForeverQuiet then
		return (ns.FindForeverQuiet(key))
	end
end

--- 27 Dec 2026: a spec with both `var` and `quiet` switches off through the Settings entry (it knows `offValue`), but names
--- and opens the Quiet helpers row: that page is one click away in MH's own window (Rob did not find the other one).
--- spec: a var string, or { var= (Settings entry), quiet= (Forever Quiet helpers title key), offValue=,
--- set=function(), name=key, where=key|text, hide=function(frame), label=text for /mh switchoff }.
local function Normalize(spec)
	if type(spec) == "string" then
		return { var = spec }
	end
	return spec or {}
end

--- The name the menu and the notice show, in the player's language.
local function NameOf(spec)
	local d = FindDef(spec.var)
	if d then
		return L(d.name), d
	end
	if FindQuiet(spec.quiet) then
		return L(spec.quiet), nil
	end
	if spec.name then
		return L(spec.name), nil
	end
	return spec.label or "?", nil
end

--- "/mh settings -> Section -> Name" for a Settings entry; the spec's own `where` otherwise.
local function WhereOf(spec)
	local d, header = FindDef(spec.var)
	if d and not FindQuiet(spec.quiet) then
		return L("SWITCHOFF_WHERE_SETTINGS_FMT"):format(L(header), L(d.name))
	end
	if FindQuiet(spec.quiet) then
		return L("SWITCHOFF_WHERE_QUIET_FMT"):format(L("FOV_SUB_QUIET"), L(spec.quiet))
	end
	if spec.where then
		return L(spec.where)
	end
	return L("SWITCHOFF_WHERE_SEARCH")
end

local function RefreshSettingsViews()
	for _, fn in ipairs({ ns.RefreshAllSettingsPanel, ns.RefreshSettingsPanel }) do
		if type(fn) == "function" then
			pcall(fn)
		end
	end
end

--- Flip the switch off. Returns true when something was switched.
local function SwitchOff(spec)
	local d = FindDef(spec.var)
	if d and type(d.set) == "function" then
		local off = false
		if d.kind == "dropdown" then
			off = spec.offValue or "off"
		end
		local ok = pcall(d.set, off)
		-- 14 Dec 2026 (Rob's test via Sparring 14-12: after "Switch this off" Blizzard's panel still said "always"): mirror
		-- the new value into Blizzard's panel, like MH's own settings page does (SettingsPage.lua AllWrite). The setter
		-- wrote ns.db, but the panel reads its own proxy table, which still had the old value.
		if ok and ns.SyncNativeSetting then
			ns.SyncNativeSetting(d.var, off)
		end
		RefreshSettingsViews()
		return ok
	end
	local q = FindQuiet(spec.quiet)
	if q then
		local ok = pcall(q.set, false)
		-- 23 Dec 2026: many of these are in Settings too, under the same name; both windows and Blizzard's panel follow.
		if ok and ns.SettingChangedByName then
			ns.SettingChangedByName(spec.quiet)
		end
		return ok
	end
	if type(spec.set) == "function" then
		local ok = pcall(spec.set, false)
		RefreshSettingsViews()
		return ok
	end
	return false
end

local function HideFrame(frame, spec)
	if type(spec.hide) == "function" then
		pcall(spec.hide, frame)
		return
	end
	if not frame or not frame.Hide then
		return
	end
	if InCombatLockdown() and frame.IsProtected and frame:IsProtected() then
		return -- the module hides it itself next time; a blocked Hide would be a Lua error
	end
	frame:Hide()
end

--- Open the menu for `spec` on `owner`. Public so a card with its own right-click menu can add the same line.
function ns.OpenSwitchOffMenu(owner, spec, frameToHide)
	spec = Normalize(spec)
	local name = NameOf(spec)
	local function doOff()
		if not SwitchOff(spec) then
			if ns.ShowBriefNotice then
				ns.ShowBriefNotice(L("SWITCHOFF_FAILED"), 6)
			end
			return
		end
		HideFrame(frameToHide or owner, spec)
		if ns.ShowBriefNotice then
			ns.ShowBriefNotice(L("SWITCHOFF_DONE_FMT"):format(name, WhereOf(spec)), 8)
		end
	end
	if not (MenuUtil and MenuUtil.CreateContextMenu) then
		doOff() -- no menu API: do the one thing the right-click is for, rather than nothing
		return
	end
	MenuUtil.CreateContextMenu(owner, function(_, root)
		root:CreateTitle(name)
		root:CreateButton(L("SWITCHOFF_BTN"), doOff)
		if spec.var and ns.FocusSetting and FindDef(spec.var) and not FindQuiet(spec.quiet) then
			root:CreateButton(L("SWITCHOFF_SHOW_SETTING"), function()
				-- 14 Dec 2026 (Rob: "even zoeken waar precies"): land ON the row. Since 23 Dec 2026 in Forever too, in MH's
				-- own settings window (it was Blizzard's panel there).
				if not ns.FocusSetting(spec.var) and ns.SelectTab then
					ns.SelectTab("allsettings")
				end
			end)
		elseif FindQuiet(spec.quiet) and ns.FocusForeverQuiet then
			root:CreateButton(L("SWITCHOFF_SHOW_SETTING"), function()
				ns.FocusForeverQuiet(spec.quiet)
			end)
		end
	end)
end

--- Give `frame` the right-click menu. `spec` = Settings var or table (see Normalize). opts.enableMouse turns the mouse
--- on for a frame that had it off (only where a click-through frame is not on purpose).
function ns.AttachSwitchOff(frame, spec, opts)
	if not (frame and frame.HookScript) then
		return
	end
	spec = Normalize(spec)
	if frame._mhSwitchOff then
		frame._mhSwitchOff = spec
		return
	end
	frame._mhSwitchOff = spec
	attached[spec.label or spec.var or spec.quiet or tostring(frame)] = spec
	if opts and opts.enableMouse and frame.EnableMouse then
		frame:EnableMouse(true)
	end
	frame:HookScript("OnMouseUp", function(self, button)
		if button == "RightButton" then
			ns.OpenSwitchOffMenu(self, self._mhSwitchOff, opts and opts.hideFrame)
		end
	end)
end

--- One line for a card's tooltip: "Right-click: switch this off".
function ns.AddSwitchOffHint(tooltip)
	if tooltip and tooltip.AddLine then
		tooltip:AddLine(L("SWITCHOFF_HINT"), 0.6, 0.6, 0.6, true)
	end
end

--- /mh switchoff — every card that got the menu, its switch, and whether that switch is found in Settings.
function ns.PrintSwitchOffStatus()
	local n = 0
	local labels = {}
	for label in pairs(attached) do
		labels[#labels + 1] = label
	end
	table.sort(labels)
	print("|cff33ff99MH|r switch-off menu:")
	for _, label in ipairs(labels) do
		local spec = attached[label]
		local d = FindDef(spec.var)
		local how = (d and ("setting " .. spec.var)) or (FindQuiet(spec.quiet) and ("quiet " .. spec.quiet))
			or (spec.set and "own switch") or "|cffff5555NO SWITCH|r"
		print(("  %s -> %s; back: %s"):format(label, how, WhereOf(spec)))
		-- 14 Dec 2026 (Rob's test): what MH saved next to what Blizzard's panel shows; they must be the same.
		if d and type(d.get) == "function" then
			local okG, saved = pcall(d.get)
			local panel = ns.NativeSettingValue and ns.NativeSettingValue(spec.var)
			print(("      saved %s, Blizzard panel %s%s"):format(okG and tostring(saved) or "?", tostring(panel),
				(okG and panel ~= nil and tostring(saved) ~= tostring(panel)) and "  |cffff5555DIFFERENT|r" or ""))
		end
		n = n + 1
	end
	if n == 0 then
		print("  (none yet: a card gets the menu the first time it is built)")
	end
	print("  last \"Show this setting\" scroll: " .. tostring(ns._lastNativeScrollTo or "none this session"))
end
