local addonName, ns = ...

local TAB_TEX_ACTIVE = { 0.98, 0.94, 0.82 }
local TAB_TEX_INACTIVE = { 0.78, 0.72, 0.62 }
local SEP_COLOR = { 0.78, 0.62, 0.32, 0.55 }

local TYPE_BTN_W = 96
local TYPE_BTN_H = 24
local TYPE_NAV_H = 34
local PICK_NAV_H = 30
local PICK_BTN_H = 22
local PICK_BTN_PAD = 6
local SCROLL_BOTTOM_PAD = 46

ns.MacroPanelTypes = {
	{
		id = "interrupt",
		labelKey = "MACROS_TYPE_INTERRUPT",
		subtitleKey = "MACROS_INTERRUPT_SUBTITLE",
		getList = function()
			return ns.MH_GetInterruptMacroList()
		end,
		getContext = function(panel)
			return ns.MH_GetInterruptMacroContext(panel)
		end,
	},
	{
		id = "utility",
		labelKey = "MACROS_TYPE_UTILITY",
		subtitleKey = "MACROS_UTILITY_SUBTITLE",
		getList = function()
			return ns.MH_GetUtilityMacroList()
		end,
		getContext = function(panel)
			return ns.MH_GetUtilityMacroContext(panel)
		end,
	},
}

--- Selected entry index in the pick nav, tracked per macro type.
local function GetPickIndex(panel, typeId)
	local m = panel and panel._mhMacrosPickIndex
	return (m and m[typeId]) or 1
end

local function SetPickIndex(panel, typeId, idx)
	if not panel then
		return
	end
	panel._mhMacrosPickIndex = panel._mhMacrosPickIndex or {}
	panel._mhMacrosPickIndex[typeId] = idx
end

local function TintButtonTextures(btn, r, g, b)
	if not btn or not btn.GetRegions then
		return
	end
	for _, region in ipairs({ btn:GetRegions() }) do
		if region.GetObjectType and region:IsObjectType("Texture") and region.SetVertexColor then
			region:SetVertexColor(r, g, b)
		end
	end
end

local function IsNlLocale()
	if ns.IsDutchLocaleActive then
		return ns:IsDutchLocaleActive()
	end
	return false
end

local function GetEntryDescription(entry)
	if not entry then
		return ""
	end
	if entry.desc and entry.desc ~= "" then
		return entry.desc
	end
	if IsNlLocale() then
		return entry.descNl or entry.descEn or ""
	end
	return entry.descEn or entry.descNl or ""
end

local function GetMacroTypeDef(typeId)
	for i = 1, #(ns.MacroPanelTypes or {}) do
		local def = ns.MacroPanelTypes[i]
		if def and def.id == typeId then
			return def
		end
	end
	return nil
end

local function RefreshMacroTypeChrome(panel)
	local active = panel._mhMacrosSelectedType or "interrupt"
	local buttons = panel._mhMacrosTypeButtons
	if not buttons then
		return
	end
	for id, btn in pairs(buttons) do
		if id == active then
			btn:SetAlpha(1)
			TintButtonTextures(btn, TAB_TEX_ACTIVE[1], TAB_TEX_ACTIVE[2], TAB_TEX_ACTIVE[3])
		else
			btn:SetAlpha(0.88)
			TintButtonTextures(btn, TAB_TEX_INACTIVE[1], TAB_TEX_INACTIVE[2], TAB_TEX_INACTIVE[3])
		end
	end
end

local function RefreshPickChrome(panel)
	local active = GetPickIndex(panel, panel._mhMacrosSelectedType or "interrupt")
	local buttons = panel._mhMacrosPickButtons
	if not buttons then
		return
	end
	for idx, btn in pairs(buttons) do
		if idx == active then
			btn:SetAlpha(1)
			TintButtonTextures(btn, TAB_TEX_ACTIVE[1], TAB_TEX_ACTIVE[2], TAB_TEX_ACTIVE[3])
		else
			btn:SetAlpha(0.88)
			TintButtonTextures(btn, TAB_TEX_INACTIVE[1], TAB_TEX_INACTIVE[2], TAB_TEX_INACTIVE[3])
		end
	end
end

function ns.MH_GetUtilityMacroList()
	local token, specIdx = ns.MH_GetMacroClassSpecContext()
	if not token then
		return nil
	end
	if specIdx < 1 then
		return nil, token, specIdx
	end
	local t = ns.TeamMacrosByClassSpec and ns.TeamMacrosByClassSpec[token]
	local list = t and t[specIdx]
	if not list or #list < 1 then
		return nil, token, specIdx
	end
	return list, token, specIdx
end

--- body, reason, token, specIdx, specName, entryName, entryDesc
function ns.MH_GetUtilityMacroContext(panel)
	local list, token, specIdx = ns.MH_GetUtilityMacroList()
	local _t, _s, _p, _c, specName = ns.MH_GetMacroClassSpecContext()
	if not list then
		if not token then
			return nil, "noclass", nil, 0, nil, nil, nil
		end
		if specIdx < 1 then
			return nil, "nospec", token, specIdx, specName, nil, nil
		end
		return nil, "noutility", token, specIdx, specName, nil, nil
	end
	local idx = GetPickIndex(panel, "utility")
	if idx < 1 or idx > #list then
		idx = 1
	end
	local entry = list[idx]
	if not entry or not entry.macro or entry.macro == "" then
		return nil, "empty", token, specIdx, specName, nil, nil
	end
	return entry.macro, nil, token, specIdx, specName, entry.name, GetEntryDescription(entry)
end

function ns.MH_GetMacroContextForType(typeId, panel)
	local def = GetMacroTypeDef(typeId)
	if not def or not def.getContext then
		return nil, "notype", nil, 0, nil, nil, nil
	end
	local body, a, b, c, d, e, f, g = def.getContext(panel)
	-- 10 Nov 2026: the older kinds hold English spell names; put in this client's names (RetailTopMacros.lua).
	-- "top" is built from spell ids already, so it is left alone.
	if body and typeId ~= "top" and ns.MH_LocalizeMacroBody then
		body = ns.MH_LocalizeMacroBody(body)
	end
	return body, a, b, c, d, e, f, g
end

function ns.MH_GetInterruptMacroList()
	local token, specIdx = ns.MH_GetMacroClassSpecContext()
	if not token then
		return nil
	end
	if specIdx < 1 then
		return nil, token, specIdx
	end
	local list = ns.MH_GetInterruptMacroVariants and ns.MH_GetInterruptMacroVariants(token, specIdx)
	if not list or #list < 1 then
		return nil, token, specIdx
	end
	return list, token, specIdx
end

--- body, reason, token, specIdx, specName, entryName, entryDesc
function ns.MH_GetInterruptMacroContext(panel)
	local list, token, specIdx = ns.MH_GetInterruptMacroList()
	local _t, _s, _p, _c, specName = ns.MH_GetMacroClassSpecContext()
	if not list then
		if not token then
			return nil, "noclass", nil, 0, nil, nil, nil
		end
		if specIdx < 1 then
			return nil, "nospec", token, specIdx, specName, nil, nil
		end
		return nil, "empty", token, specIdx, specName, nil, nil
	end
	local idx = GetPickIndex(panel, "interrupt")
	if idx < 1 or idx > #list then
		idx = 1
	end
	local entry = list[idx]
	if not entry or not entry.macro or entry.macro == "" then
		return nil, "empty", token, specIdx, specName, nil, nil
	end
	return entry.macro, nil, token, specIdx, specName, entry.name, GetEntryDescription(entry)
end

local function MaybeResetPickIndexForSpec(panel)
	local token, specIdx = ns.MH_GetMacroClassSpecContext()
	local key = (token or "") .. ":" .. tostring(specIdx or 0)
	if panel._mhMacrosSpecKey ~= key then
		panel._mhMacrosSpecKey = key
		panel._mhMacrosPickIndex = {}
	end
end

local function RebuildPickNav(panel)
	local pickScroll = panel._mhMacrosPickScroll
	local pickChild = panel._mhMacrosPickChild
	if not pickScroll or not pickChild then
		return
	end
	MaybeResetPickIndexForSpec(panel)
	panel._mhMacrosPickButtons = panel._mhMacrosPickButtons or {}
	for _, btn in pairs(panel._mhMacrosPickButtons) do
		if btn and btn.Hide then
			btn:Hide()
		end
	end

	local typeId = panel._mhMacrosSelectedType or "interrupt"
	local def = GetMacroTypeDef(typeId)
	local list = def and def.getList and def.getList(panel)
	if not list or #list < 1 then
		pickScroll:Hide()
		return
	end

	if GetPickIndex(panel, typeId) > #list then
		SetPickIndex(panel, typeId, 1)
	end

	pickScroll:Show()
	local x = 0
	for i = 1, #list do
		local entry = list[i]
		local btn = panel._mhMacrosPickButtons[i]
		if not btn then
			btn = CreateFrame("Button", "MidnightHelperMacroPick_" .. i, pickChild, "UIPanelButtonTemplate")
			panel._mhMacrosPickButtons[i] = btn
			btn:SetHeight(PICK_BTN_H)
			btn:SetScript("OnClick", function()
				SetPickIndex(panel, panel._mhMacrosSelectedType or "interrupt", i)
				RefreshPickChrome(panel)
				if panel._mhRefreshMacros then
					panel._mhRefreshMacros()
				end
			end)
		end
		local label = entry.name or ("Macro " .. i)
		btn:SetText(label)
		local fs = btn.GetFontString and btn:GetFontString()
		local tw = (fs and fs.GetStringWidth and fs:GetStringWidth()) or 60
		local w = math.max(72, tw + 24)
		btn:SetWidth(w)
		btn:ClearAllPoints()
		btn:SetPoint("TOPLEFT", pickChild, "TOPLEFT", x, 0)
		btn:Show()
		x = x + w + PICK_BTN_PAD
	end
	pickChild:SetSize(math.max(1, x), PICK_BTN_H + 4)
	if pickScroll.UpdateScrollChildRect then
		pickScroll:UpdateScrollChildRect()
	end
	if pickScroll.SetHorizontalScroll then
		pickScroll:SetHorizontalScroll(0)
	end
	RefreshPickChrome(panel)
end

local function SelectMacroType(panel, typeId)
	if not panel or not typeId then
		return
	end
	if not GetMacroTypeDef(typeId) then
		typeId = (ns.MacroPanelTypes[1] and ns.MacroPanelTypes[1].id) or "interrupt"
	end
	panel._mhMacrosSelectedType = typeId
	RebuildPickNav(panel)
	if panel._mhMacrosMacroName then
		panel._mhMacrosMacroName:Hide()
	end
	RefreshMacroTypeChrome(panel)
	if panel._mhRefreshMacros then
		panel._mhRefreshMacros()
	end
end

--- Ask the Macros panel to open on a given kind.
---
--- 🔴 EXISTS BECAUSE A BUTTON THAT ALMOST GETS YOU THERE IS THE BUG. The Delves tab's
--- Dundun block first opened the Macros tab and told the player, in a tooltip, to click
--- "World" themselves. Rob, 4 Sep: "als ik naar de macro klik in de delve scherm doet ie
--- de interupts open ipv gelijk naar de juiste te gaan." He is right, and it is the same
--- rule as the SMC banner from the day before: the answer belongs where the click is,
--- not one step past it.
---
--- Deferred by a frame because the panel may not be built yet at the moment the caller
--- switches tabs; the retry is cheap and one attempt is enough in practice.
--- @param typeId string
function ns.MH_OpenMacroType(typeId)
	local function Apply()
		local panel = ns.MH_MacrosPanel
		if not panel then
			return false
		end
		SelectMacroType(panel, typeId)
		return true
	end
	if Apply() then
		return
	end
	if C_Timer and C_Timer.After then
		C_Timer.After(0.05, function()
			pcall(Apply)
		end)
	end
end

--- Open the Macros panel on one particular macro: kind AND position in its list.
---
--- ADDED 10 Sep 2026 for the search box (Spec 33 §2a), which now lists every macro of your
--- class and spec as a hit of its own. A hit that lands on the first macro of the right kind is
--- the same "almost there" as the Dundun button above.
---
--- ⚠️ ORDER MATTERS. SelectMacroType -> RebuildPickNav -> MaybeResetPickIndexForSpec wipes the
--- pick indices whenever class/spec differs from the last build, which includes the very first
--- build. Setting the index before that call would be undone by it, so it is set after, and
--- the pick row is rebuilt once more to show it.
--- @param typeId string "interrupt" | "utility" | "world"
--- @param idx number position in that kind's list
function ns.MH_OpenMacro(typeId, idx)
	local function Apply()
		local panel = ns.MH_MacrosPanel
		if not panel then
			return false
		end
		SelectMacroType(panel, typeId)
		SetPickIndex(panel, typeId, idx)
		RebuildPickNav(panel)
		if panel._mhRefreshMacros then
			panel._mhRefreshMacros()
		end
		return true
	end
	if Apply() then
		return
	end
	if C_Timer and C_Timer.After then
		C_Timer.After(0.05, function()
			pcall(Apply)
		end)
	end
end

--- `/mh macrocheck` - Spec 33 §7, measured in the client instead of against our own data.
---
--- ADDED 10 Sep 2026. A static pass over TeamMacrosData.lua found eight spell names that our
--- KeybindRoles data does not know (Spear of Bastion, Final Reckoning, Shadow Crash, ...). That
--- is a list to check, not a verdict: KeybindRoles only carries the key buttons. The client
--- decides, and it can only decide about spells THIS character knows.
---
--- ⚠️ So "not found" means "not in this character's spellbook right now": another spec, a
--- talent not taken, a pet ability, an item - or a spell that no longer exists. The positive
--- control is the spec's own interrupt: if that one also reads "not found", the lookup itself
--- is broken on this client and every other line means nothing.
local function MacroSpellNames(body)
	local names = {}
	for line in ((body or "") .. "\n"):gmatch("([^\n]*)\n") do
		local rest = line:match("^/[Cc][Aa][Ss][Tt]%s+(.*)$") or line:match("^/[Uu][Ss][Ee]%s+(.*)$")
		if rest then
			local name = rest:gsub("^.*%]", "")
			name = name:gsub("^%s+", "")
			name = name:gsub("%s+$", "")
			if name ~= "" and not name:match("^%d+$") then
				names[#names + 1] = name
			end
		end
	end
	return names
end

--- @return boolean|nil true known, false not found, nil when the client cannot be asked
local function ClientKnowsSpell(name)
	if not (C_Spell and C_Spell.GetSpellInfo) then
		return nil
	end
	local ok, info = pcall(C_Spell.GetSpellInfo, name)
	if not ok then
		return nil
	end
	return type(info) == "table"
end

function ns.MH_MacroCheck()
	local prefix = ("|cffffcc00%s|r"):format(ns.L and ns:L("PRINT_PREFIX") or "MH")
	local token, specIdx, _p, _c, specName = ns.MH_GetMacroClassSpecContext()
	if not token or not specIdx or specIdx < 1 then
		print(prefix .. " macrocheck: no class and spec to check yet.")
		return
	end
	local function mark(v)
		if v == nil then
			return "|cffffaa00cannot ask the client|r"
		end
		return v and "|cff40c040known|r" or "|cffff6060not found|r"
	end
	print(("%s macrocheck - %s, spec %d (%s). Only spells this character knows can read 'known'.")
		:format(prefix, token, specIdx, tostring(specName or "?")))
	local kicks = ns.InterruptSpellsByClassSpec and ns.InterruptSpellsByClassSpec[token]
	local control = kicks and kicks[specIdx]
	if type(control) == "string" then
		print(("   control - your interrupt %s: %s"):format(control, mark(ClientKnowsSpell(control))))
	else
		print("   control: this spec has no interrupt, so judge by the lines below.")
	end
	local byClass = ns.TeamMacrosByClassSpec and ns.TeamMacrosByClassSpec[token]
	local list = byClass and byClass[specIdx]
	for _, e in ipairs(type(list) == "table" and list or {}) do
		local body = ns.MH_LocalizeMacroBody and ns.MH_LocalizeMacroBody(e.macro) or e.macro -- client's names
		for _, name in ipairs(MacroSpellNames(body)) do
			print(("   %-34s %-26s %s"):format(tostring(e.name), name, mark(ClientKnowsSpell(name))))
		end
	end
	--- "or cannot take yet": Rob's Ret paladin was level 80 when Execution Sentence read not found
	--- (10 Sep 2026). Below max level a talent can be out of reach rather than skipped.
	print("   |cff8a8f98'not found' = not in your spellbook right now: another spec, a talent you did"
		.. " not take (or cannot take yet at your level), a pet ability, or a spell that is gone."
		.. " Switch spec to check the others.|r")
end

local function LayoutSubtitleAnchor(panel, typeId)
	local subtitle = panel._mhMacrosSubtitle
	if not subtitle then
		return
	end
	subtitle:ClearAllPoints()
	subtitle:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -12, -8)
	if panel._mhMacrosPickScroll and panel._mhMacrosPickScroll:IsShown() then
		if panel._mhMacrosMacroName and panel._mhMacrosMacroName:IsShown() then
			subtitle:SetPoint("TOPLEFT", panel._mhMacrosMacroName, "BOTTOMLEFT", 0, -6)
		else
			subtitle:SetPoint("TOPLEFT", panel._mhMacrosPickScroll, "BOTTOMLEFT", 0, -6)
		end
	else
		subtitle:SetPoint("TOPLEFT", panel._mhMacrosSep, "BOTTOMLEFT", 0, -8)
	end
end

local function RefreshMacrosPanel(panel)
	if not panel or not panel._mhMacrosEdit then
		return
	end
	ns._mhMacrosActivePanel = panel
	local typeId = panel._mhMacrosSelectedType or "interrupt"
	local def = GetMacroTypeDef(typeId)
	local body, reason, _token, _specIdx, specName, entryName, entryDesc =
		ns.MH_GetMacroContextForType(typeId, panel)
	local _tokenCtx, _specCtx, isPreview, classLocalized, specNameCtx = ns.MH_GetMacroClassSpecContext()
	if specNameCtx and specNameCtx ~= "" then
		specName = specNameCtx
	end
	local eb = panel._mhMacrosEdit
	local specLine = panel._mhMacrosSpecLine
	local hint = panel._mhMacrosHint
	local subtitle = panel._mhMacrosSubtitle
	local macroName = panel._mhMacrosMacroName

	if panel._header and panel._header.SetText then
		panel._header:SetText(ns:L("TAB_MACROS"))
	end
	if panel._mhMacrosCopyBtn and panel._mhMacrosCopyBtn.SetText then
		panel._mhMacrosCopyBtn:SetText(ns:L("MACROS_COPY_BUTTON"))
	end

	local typeButtons = panel._mhMacrosTypeButtons
	if typeButtons then
		for id, btn in pairs(typeButtons) do
			local tdef = GetMacroTypeDef(id)
			if tdef and tdef.labelKey and btn.SetText then
				btn:SetText(ns:L(tdef.labelKey))
			end
		end
	end
	RefreshMacroTypeChrome(panel)

	RebuildPickNav(panel)
	if macroName then
		if entryName and entryName ~= "" then
			macroName:SetText(ns:L("MACROS_MACRO_NAME_FMT"):format(entryName))
			macroName:Show()
		else
			macroName:Hide()
		end
	end
	LayoutSubtitleAnchor(panel, typeId)

	if subtitle then
		if entryDesc and entryDesc ~= "" then
			subtitle:SetText(entryDesc .. "\n\n" .. ns:L("MACROS_COPY_SUFFIX"))
		elseif reason == "noutility" then
			subtitle:SetText(ns:L("MACROS_ERR_NO_UTILITY"))
		elseif def and def.subtitleKey then
			subtitle:SetText(ns:L(def.subtitleKey))
		else
			subtitle:SetText(ns:L("MACROS_UTILITY_SUBTITLE"))
		end
	end

	if specLine then
		local previewMark = isPreview and ns:L("GUIDE_PREVIEW_MARK") or ""
		-- ⚠️ Some kinds of macro are not class-bound at all. The World list is the same
		-- two or three lines for everyone, so heading it "Mage - Frost" says something
		-- untrue about who it is for — spotted by Rob on the very first screenshot of it.
		-- The class line is a property of the KIND, not of the panel.
		local def = GetMacroTypeDef(typeId)
		if def and def.classless then
			specLine:Hide()
		elseif classLocalized and specName and specName ~= "" then
			specLine:SetText(ns:L("MACROS_SPEC_LINE_FMT"):format(classLocalized, specName) .. previewMark)
			specLine:Show()
		elseif classLocalized then
			specLine:SetText(classLocalized .. previewMark)
			specLine:Show()
		else
			specLine:Hide()
		end
	end

	if body then
		eb:SetText(body)
		eb:SetTextColor(0.92, 0.90, 0.82)
		if hint then
			hint:SetText(ns:L("MACROS_COPY_HINT"))
			hint:Show()
		end
		if panel._mhMacrosCopyBtn and panel._mhMacrosCopyBtn.Enable then
			panel._mhMacrosCopyBtn:Enable()
		end
		if panel._mhMacrosMakeBtn then
			if isPreview then
				panel._mhMacrosMakeBtn:Disable() -- another class/spec in the guide preview: not yours to make
			else
				panel._mhMacrosMakeBtn:Enable()
			end
		end
	else
		if panel._mhMacrosMakeBtn then
			panel._mhMacrosMakeBtn:Disable()
		end
		eb:SetText("")
		local msgKey = "MACROS_ERR_GENERIC"
		if reason == "nospec" then
			msgKey = "MACROS_ERR_NO_SPEC"
		elseif reason == "empty" then
			msgKey = "MACROS_ERR_EMPTY_SPEC"
		elseif reason == "noutility" then
			msgKey = "MACROS_ERR_NO_UTILITY"
		elseif reason == "noclassdata" or reason == "nospecdata" then
			msgKey = "MACROS_ERR_NO_DATA"
		elseif reason == "notype" then
			msgKey = "MACROS_ERR_NO_TYPE"
		elseif reason == "train" then
			msgKey = "MACROS_ERR_TRAIN"
		end
		eb:SetText(ns:L(msgKey))
		eb:SetTextColor(0.75, 0.72, 0.65)
		if hint then
			hint:Hide()
		end
		if panel._mhMacrosCopyBtn and panel._mhMacrosCopyBtn.Disable then
			panel._mhMacrosCopyBtn:Disable()
		end
	end

	if eb.SetHeight and panel._mhMacrosScroll then
		local sw = panel._mhMacrosScroll:GetWidth() or 600
		local w = math.max(160, sw - 36)
		eb:SetWidth(w)
		local n = 1
		if eb.GetNumLines then
			n = eb:GetNumLines() or 1
		else
			local text = eb.GetText and eb:GetText() or ""
			for _ in string.gmatch(text, "\n") do
				n = n + 1
			end
		end
		local _, fontH = eb:GetFont()
		fontH = fontH or 12
		eb:SetHeight(math.max(120, n * (fontH + 2) + 16))
	end
	if panel._mhMacrosScroll and panel._mhMacrosScroll.UpdateScrollChildRect then
		panel._mhMacrosScroll:UpdateScrollChildRect()
	end
	if panel._mhMacrosScroll and panel._mhMacrosScroll.SetVerticalScroll then
		panel._mhMacrosScroll:SetVerticalScroll(0)
	end
end

function ns.BuildInterruptMacrosPanel(panel)
	if not panel or panel._mhMacrosBuilt then
		return
	end
	panel._mhMacrosBuilt = true
	-- First kind = "top" since 10 Nov 2026 (RetailTopMacros.lua puts it in front); older data: "interrupt".
	panel._mhMacrosSelectedType = (ns.MacroPanelTypes and ns.MacroPanelTypes[1] and ns.MacroPanelTypes[1].id) or "interrupt"
	panel._mhMacrosPickIndex = {}
	-- Published so another tab can open this panel on a specific kind; see
	-- ns.MH_OpenMacroType. There is only ever one Macros panel.
	ns.MH_MacrosPanel = panel
	if panel._body then
		panel._body:Hide()
	end

	local typeNav = CreateFrame("Frame", nil, panel)
	typeNav:SetHeight(TYPE_NAV_H)
	typeNav:SetPoint("TOPLEFT", panel._header, "BOTTOMLEFT", 0, -4)
	typeNav:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -12, -4)
	panel._mhMacrosTypeNav = typeNav

	panel._mhMacrosTypeButtons = {}
	local navX = 0
	for i = 1, #(ns.MacroPanelTypes or {}) do
		local mdef = ns.MacroPanelTypes[i]
		if mdef and mdef.id and mdef.labelKey then
			local btn = CreateFrame("Button", "MidnightHelperMacroType_" .. mdef.id, typeNav, "UIPanelButtonTemplate")
			btn:SetSize(TYPE_BTN_W, TYPE_BTN_H)
			btn:SetPoint("TOPLEFT", typeNav, "TOPLEFT", navX, -4)
			btn:SetText(ns:L(mdef.labelKey))
			btn:SetScript("OnClick", function()
				SelectMacroType(panel, mdef.id)
			end)
			panel._mhMacrosTypeButtons[mdef.id] = btn
			navX = navX + TYPE_BTN_W + 6
		end
	end

	local sep = panel:CreateTexture(nil, "ARTWORK")
	sep:SetHeight(1)
	sep:SetPoint("TOPLEFT", typeNav, "BOTTOMLEFT", 0, -2)
	sep:SetPoint("TOPRIGHT", typeNav, "BOTTOMRIGHT", 0, -2)
	sep:SetColorTexture(SEP_COLOR[1], SEP_COLOR[2], SEP_COLOR[3], SEP_COLOR[4])
	panel._mhMacrosSep = sep

	local pickScroll = CreateFrame("ScrollFrame", "MidnightHelperMacrosPickScroll", panel, "UIPanelScrollFrameTemplate")
	pickScroll:SetHeight(PICK_NAV_H)
	pickScroll:SetPoint("TOPLEFT", sep, "BOTTOMLEFT", 0, -6)
	pickScroll:SetPoint("TOPRIGHT", sep, "BOTTOMRIGHT", 0, -6)
	pickScroll:Hide()
	panel._mhMacrosPickScroll = pickScroll

	local pickChild = CreateFrame("Frame", nil, pickScroll)
	pickChild:SetSize(1, PICK_BTN_H + 4)
	pickScroll:SetScrollChild(pickChild)
	panel._mhMacrosPickChild = pickChild
	panel._mhMacrosPickButtons = {}

	local macroName = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	macroName:SetFontObject(ns.MHScalableFont("GameFontNormal"))
	macroName:SetPoint("TOPLEFT", pickScroll, "BOTTOMLEFT", 0, -4)
	macroName:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -12, -4)
	macroName:SetJustifyH("LEFT")
	macroName:SetTextColor(1, 0.88, 0.42)
	macroName:Hide()
	panel._mhMacrosMacroName = macroName

	local subtitle = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	subtitle:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	subtitle:SetPoint("TOPLEFT", sep, "BOTTOMLEFT", 0, -8)
	subtitle:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -12, -8)
	subtitle:SetJustifyH("LEFT")
	subtitle:SetWordWrap(true)
	subtitle:SetSpacing(2)
	subtitle:SetTextColor(0.78, 0.74, 0.68)
	panel._mhMacrosSubtitle = subtitle

	local specLine = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	specLine:SetFontObject(ns.MHScalableFont("GameFontNormal"))
	specLine:SetPoint("TOPLEFT", subtitle, "BOTTOMLEFT", 0, -8)
	specLine:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -12, -8)
	specLine:SetJustifyH("LEFT")
	specLine:SetTextColor(1, 0.88, 0.55)
	panel._mhMacrosSpecLine = specLine

	local copyBtn = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
	copyBtn:SetSize(120, 24)
	copyBtn:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 12, 14)
	copyBtn:SetText(ns:L("MACROS_COPY_BUTTON"))
	ns.FitButtonToText(copyBtn, 120, 200) -- 12 Nov 2026 (lint [28])
	copyBtn:SetScript("OnClick", function()
		local eb = panel._mhMacrosEdit
		if not eb or not eb.GetText then
			return
		end
		local macroBody = ns.MH_GetMacroContextForType(panel._mhMacrosSelectedType or "interrupt", panel)
		if not macroBody then
			return
		end
		eb:SetFocus(true)
		local t = eb:GetText() or ""
		eb:HighlightText(0, string.len(t))
	end)
	panel._mhMacrosCopyBtn = copyBtn

	-- 10 Nov 2026 (Rob: "net zoals we nu voor Forever hebben"): Make puts the shown macro straight into this
	-- character's macro list as "MH+ <name>", like the Forever window; copy and paste still works next to it.
	local makeBtn = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
	makeBtn:SetSize(120, 24)
	makeBtn:SetPoint("LEFT", copyBtn, "RIGHT", 8, 0)
	makeBtn:SetText(ns:L("MACROS_MAKE_BUTTON"))
	makeBtn:SetScript("OnClick", function()
		local prefix = "|cffffcc00Midnight Helper:|r "
		if InCombatLockdown and InCombatLockdown() then
			print(prefix .. ns:L("MACROS_MAKE_COMBAT"))
			return
		end
		local body, _r, _t, _s, _sn, entryName, _d, makeName =
			ns.MH_GetMacroContextForType(panel._mhMacrosSelectedType or "interrupt", panel)
		if not body then
			return
		end
		if #body > 255 then
			print(prefix .. ns:L("MACROS_MAKE_LONG"))
			return
		end
		local name = ("MH+ " .. tostring(makeName or entryName or "Macro")):sub(1, 16)
		local idx = GetMacroIndexByName and GetMacroIndexByName(name) or 0
		if idx and idx > 0 then
			-- The question mark, never GetMacroInfo's icon (the icon shown now; passing it back freezes #showtooltip;
			-- measured 24 Nov 2026 on Rob's Forever Druid, same code pattern).
			-- 5 Dec 2026 (code review A7): only say "made" when EditMacro really worked.
			if not pcall(EditMacro, idx, name, "INV_MISC_QUESTIONMARK", body) then
				print(prefix .. ns:L("MACROS_MAKE_FAILED"))
				return
			end
		else
			local _, perChar = GetNumMacros()
			-- 2 Dec 2026: the client's real limit first (Forever: Constants.MacroConsts = 30; see ForeverBlock.lua MaxChar).
			local cc = Constants and Constants.MacroConsts
			if (perChar or 0) >= ((cc and cc.MAX_CHARACTER_MACROS) or MAX_CHARACTER_MACROS or 18) then
				print(prefix .. ns:L("MACROS_MAKE_FULL"))
				return
			end
			if not pcall(CreateMacro, name, "INV_MISC_QUESTIONMARK", body, true) then
				print(prefix .. ns:L("MACROS_MAKE_FAILED"))
				return
			end
		end
		print(prefix .. ns:L("MACROS_MAKE_DONE_FMT"):format(name))
		if ShowMacroFrame then
			pcall(ShowMacroFrame)
		end
	end)
	panel._mhMacrosMakeBtn = makeBtn

	local hint = panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	hint:SetFontObject(ns.MHScalableFont("GameFontDisableSmall"))
	hint:SetPoint("LEFT", makeBtn, "RIGHT", 10, 0)
	hint:SetPoint("RIGHT", panel, "RIGHT", -12, 14)
	hint:SetJustifyH("LEFT")
	hint:SetText(ns:L("MACROS_COPY_HINT"))
	hint:SetTextColor(0.55, 0.53, 0.48)
	panel._mhMacrosHint = hint

	local scroll = CreateFrame("ScrollFrame", "MidnightHelperMacrosScroll", panel, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", specLine, "BOTTOMLEFT", 0, -10)
	scroll:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 12, SCROLL_BOTTOM_PAD)
	scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -12, SCROLL_BOTTOM_PAD)

	local eb = CreateFrame("EditBox", "MidnightHelperMacrosEdit", scroll)
	eb:SetMultiLine(true)
	eb:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	eb:SetAutoFocus(false)
	eb:EnableMouse(true)
	eb:SetScript("OnEscapePressed", function(self)
		self:ClearFocus()
	end)
	eb:SetTextInsets(8, 8, 8, 8)
	local bg = eb:CreateTexture(nil, "BACKGROUND")
	bg:SetPoint("TOPLEFT", eb, "TOPLEFT", -2, 2)
	bg:SetPoint("BOTTOMRIGHT", eb, "BOTTOMRIGHT", 2, -2)
	bg:SetColorTexture(0.06, 0.06, 0.08, 0.92)
	eb:SetTextColor(0.92, 0.90, 0.82)
	scroll:SetScrollChild(eb)
	panel._mhMacrosScroll = scroll
	panel._mhMacrosEdit = eb

	panel._mhRefreshMacros = function()
		RefreshMacrosPanel(panel)
	end

	panel:SetScript("OnShow", function()
		ns._mhMacrosActivePanel = panel
		if panel._mhRefreshMacros then
			panel._mhRefreshMacros()
		end
	end)

	local ev = CreateFrame("Frame", nil, panel)
	ev:SetFrameStrata("LOW")
	ev:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")
	ev:RegisterEvent("PLAYER_ENTERING_WORLD")
	ev:SetScript("OnEvent", function()
		if panel:IsShown() and panel._mhRefreshMacros then
			panel._mhMacrosSpecKey = nil
			panel._mhRefreshMacros()
		end
	end)

	panel:HookScript("OnSizeChanged", function()
		if panel:IsShown() and panel._mhRefreshMacros then
			panel._mhRefreshMacros()
		end
	end)

	SelectMacroType(panel, panel._mhMacrosSelectedType)
end
