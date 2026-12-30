--[[
	Midnight Helper — Locale resolver (shell uses ns:L from UI/Core).
	Load after Locales/enUS.lua, deDE.lua, frFR.lua, esES.lua, ptBR.lua, and nlNL.lua.

	Phase A: "auto" follows WoW GetLocale() when a matching pack exists; otherwise enUS.
	nlNL is never auto-selected (addon-only); players choose it manually.
]]

local _, ns = ...

ns.MH_LOCALE_AUTO = "auto"
ns.MH_LOCALE_FALLBACK = "enUS"

--- WoW client locales we may map to addon packs (same codes as GetLocale()).
ns.MH_WOW_CLIENT_LOCALES = {
	"deDE",
	"enUS",
	"esES",
	"esMX",
	"frFR",
	"itIT",
	"koKR",
	"ptBR",
	"ruRU",
	"zhCN",
	"zhTW",
}

--- enGB and other aliases → addon pack code.
local WOW_LOCALE_ALIASES = {
	enGB = "enUS",
	enAU = "enUS",
	esMX = "esES",
}

local LOCALE_NAME_KEYS = {
	auto = "LOCALE_NAME_AUTO",
	enUS = "LOCALE_NAME_EN",
	nlNL = "LOCALE_NAME_NL",
	deDE = "LOCALE_NAME_deDE",
	frFR = "LOCALE_NAME_frFR",
	esES = "LOCALE_NAME_esES",
	esMX = "LOCALE_NAME_esMX",
	itIT = "LOCALE_NAME_itIT",
	ptBR = "LOCALE_NAME_ptBR",
	ruRU = "LOCALE_NAME_ruRU",
	koKR = "LOCALE_NAME_koKR",
	zhCN = "LOCALE_NAME_zhCN",
	zhTW = "LOCALE_NAME_zhTW",
}

local SLASH_ALIASES = {
	auto = "auto",
	automatic = "auto",
	wow = "auto",
	client = "auto",
	en = "enUS",
	enus = "enUS",
	english = "enUS",
	nl = "nlNL",
	nlnl = "nlNL",
	nederlands = "nlNL",
	dutch = "nlNL",
	de = "deDE",
	dede = "deDE",
	german = "deDE",
	deutsch = "deDE",
	fr = "frFR",
	frfr = "frFR",
	french = "frFR",
	es = "esES",
	eses = "esES",
	spanish = "esES",
	mx = "esES",
	esmx = "esES",
	it = "itIT",
	itit = "itIT",
	italian = "itIT",
	pt = "ptBR",
	ptbr = "ptBR",
	ru = "ruRU",
	ruru = "ruRU",
	russian = "ruRU",
	ko = "koKR",
	kokr = "koKR",
	korean = "koKR",
	cn = "zhCN",
	zhcn = "zhCN",
	tw = "zhTW",
	zhtw = "zhTW",
}

function ns:HasLocalePack(code)
	if code == ns.MH_LOCALE_AUTO then
		return true
	end
	-- An EMPTY pack table counts as NO pack. A CF-localization shim (Spec 16) creates
	-- ns._mhLocales.<loc> = {} that only fills once the community submits translations;
	-- until then every key falls back to enUS anyway. Treating the empty shell as a real
	-- pack would auto-select it AND suppress the "help translate" nudge for exactly the
	-- users we want to invite. So require at least one key.
	local pack = ns._mhLocales and ns._mhLocales[code]
	return type(code) == "string" and type(pack) == "table" and next(pack) ~= nil
end

function ns:GetWoWClientLocaleCode()
	local wow
	if GetLocale then
		wow = GetLocale()
	end
	if type(wow) ~= "string" or wow == "" then
		return ns.MH_LOCALE_FALLBACK
	end
	wow = WOW_LOCALE_ALIASES[wow] or wow
	if wow == "nlNL" then
		return ns.MH_LOCALE_FALLBACK
	end
	return wow
end

--- Locale pack to use when preference is "auto" (never nlNL).
function ns:ResolveAutoLocaleCode()
	local wow = self:GetWoWClientLocaleCode()
	if self:HasLocalePack(wow) then
		return wow
	end
	return ns.MH_LOCALE_FALLBACK
end

function ns:IsKnownLocalePreference(pref)
	if type(pref) ~= "string" or pref == "" then
		return false
	end
	if pref == ns.MH_LOCALE_AUTO or pref == "enUS" or pref == "nlNL" then
		return true
	end
	for _, code in ipairs(ns.MH_WOW_CLIENT_LOCALES) do
		if pref == code then
			return true
		end
	end
	return false
end

function ns:GetLocalePreferenceCode()
	local db = rawget(ns, "db")
	local pref = db and db.locale
	if not self:IsKnownLocalePreference(pref) then
		return ns.MH_LOCALE_AUTO
	end
	return pref
end

-- After SavedVariables load: if the player forced a client-locale pack that was
-- gated out (their WoW client isn't that language, so Spec 11 locale-gating skipped
-- building it), tell them once. It falls back to English to save memory and loads
-- automatically when their client matches. enUS/nlNL/auto are never gated.
function ns:ReconcileGatedLocale()
	local pref = self:GetLocalePreferenceCode()
	if pref == ns.MH_LOCALE_AUTO or pref == "enUS" or pref == "nlNL" then
		return
	end
	if self:HasLocalePack(pref) then
		return
	end
	if self.PrintChatKey then
		self:PrintChatKey("LANG_GATED_NOTICE", self:GetLocaleDisplayName(pref) or pref)
	end
end

function ns:GetEffectiveLocaleCode()
	local pref = self:GetLocalePreferenceCode()
	if pref == ns.MH_LOCALE_AUTO then
		return self:ResolveAutoLocaleCode()
	end
	if pref == "nlNL" and self:HasLocalePack("nlNL") then
		return "nlNL"
	end
	if self:HasLocalePack(pref) then
		return pref
	end
	return ns.MH_LOCALE_FALLBACK
end

function ns:GetLocaleDisplayName(code)
	if not code then
		return "?"
	end
	if code == ns.MH_LOCALE_AUTO then
		return self:L("LOCALE_NAME_AUTO")
	end
	local key = LOCALE_NAME_KEYS[code]
	if key then
		local s = self:L(key)
		if s ~= key then
			return s
		end
	end
	return code
end

--- Player-facing label for settings / minimap (includes auto + WoW client hint).
function ns:GetLanguageStatusLabel()
	local pref = self:GetLocalePreferenceCode()
	if pref == ns.MH_LOCALE_AUTO then
		local wow = self:GetWoWClientLocaleCode()
		local effective = self:GetEffectiveLocaleCode()
		local wowName = self:GetLocaleDisplayName(wow)
		local effName = self:GetLocaleDisplayName(effective)
		if wow == effective then
			return self:L("LOCALE_STATUS_AUTO_FMT"):format(wowName)
		end
		return self:L("LOCALE_STATUS_AUTO_FALLBACK_FMT"):format(wowName, effName)
	end
	return self:GetLocaleDisplayName(pref)
end

function ns:MigrateLocalePreference()
	local db = rawget(ns, "db")
	if not db then
		return
	end
	local pref = db.locale
	if type(pref) ~= "string" or pref == "" then
		db.locale = ns.MH_LOCALE_AUTO
		return
	end
	if self:IsKnownLocalePreference(pref) then
		return
	end
	db.locale = ns.MH_LOCALE_AUTO
end

--- Locales that need matching WoW client fonts in chat (Cyrillic/CJK).
local CHAT_SCRIPT_LOCALES = {
	koKR = true,
	zhCN = true,
	zhTW = true,
	ruRU = true, -- Cyrillic: same chat-render risk as CJK
}

--- Locale pack for party/chat strings (falls back when client cannot render the script).
function ns:GetChatLocaleCode()
	local effective = self:GetEffectiveLocaleCode()
	if not CHAT_SCRIPT_LOCALES[effective] then
		return effective
	end
	local wow = self:GetWoWClientLocaleCode()
	if wow == effective then
		return effective
	end
	if self:HasLocalePack(wow) and not CHAT_SCRIPT_LOCALES[wow] then
		return wow
	end
	return ns.MH_LOCALE_FALLBACK
end

---@param key string
---@return string
--- 15 Nov 2026 (docs/PATCH_12_1_7_DRAAIBOEK.md §2b): a text that is true only from patch 12.1.7 on lives under
--- "<KEY>_1217". On a 12.1.7+ retail client (interface >= 120107) ns:L(KEY) returns that one when it exists, so the new
--- text is ready before launch day and 12.1.5 keeps the old one. Forever is never affected (its interface is lower).
local IS_1217 = false
do
	if GetBuildInfo then
		local _, _, _, n = GetBuildInfo()
		IS_1217 = (tonumber(n) or 0) >= 120107
	end
end
ns.IS_1217 = IS_1217
local key1217 = setmetatable({}, { __index = function(t, k)
	local v = k .. "_1217"
	t[k] = v
	return v
end })

--- 30 Dec 2026: the same for a WoW Forever Hardcore realm: "<KEY>_HC" (ns._hcOn is set by ns.IsHardcore, Core.lua).
--- "<KEY>_HCNOTE" is for a long text that mostly stays true there: the note stands above the normal text.
local keyHC = setmetatable({}, { __index = function(t, k)
	local v = k .. "_HC"
	t[k] = v
	return v
end })
local keyHCNote = setmetatable({}, { __index = function(t, k)
	local v = k .. "_HCNOTE"
	t[k] = v
	return v
end })

--- "<KEY>_SF": the same for a Self-Found character (ns._sfOn is set by ns.IsSelfFound, Core.lua): no auction house there.
local keySF = setmetatable({}, { __index = function(t, k)
	local v = k .. "_SF"
	t[k] = v
	return v
end })

function ns:L(key)
	local loc = self:GetEffectiveLocaleCode()
	local pack = ns._mhLocales and ns._mhLocales[loc]
	local fb = ns._mhLocales and ns._mhLocales.enUS
	if IS_1217 and type(key) == "string" then
		local k2 = key1217[key]
		local s2 = pack and pack[k2] or fb and fb[k2]
		if s2 then
			return s2
		end
	end
	if ns._sfOn and type(key) == "string" then
		local k5 = keySF[key]
		local s5 = pack and pack[k5] or fb and fb[k5]
		if s5 then
			return s5
		end
	end
	if ns._hcOn and type(key) == "string" then
		local k3 = keyHC[key]
		local s3 = pack and pack[k3] or fb and fb[k3]
		if s3 then
			return s3
		end
		local k4 = keyHCNote[key]
		local note = pack and pack[k4] or fb and fb[k4]
		if note then
			return note .. "|n|n" .. (pack and pack[key] or fb and fb[key] or key)
		end
	end
	local s = pack and pack[key] or fb and fb[key] or key
	return s
end

--- A "%d <plural>" text with a singular (10 Dec 2026; Rob, Forever nlNL: "Je hebt één grijze spullen ... Dat loopt
--- niet."): with n == 1 the key `<key>_ONE` is used (same placeholders, same arguments) when this pack or enUS has
--- it, otherwise the plural key. ns:LN("FRANK_DONE_FMT", done, done) == ns:L(...):format(done) with "1 button".
--- Keys with a _ONE now: FBAGUP_EMPTY_FMT FBAGUP_TIP_MORE_FMT FBAG_SELL_DONE_FMT FBLOCK_MCLEAN_DONE_FMT
--- FCHARS_TOTAL_COUNT_FMT FDNS_TRAINER_FMT FDNS_TURNIN_FMT FCLICK_DONE_FMT FGATHER_ROUTE_START_FMT FGATHER_ROUTE_FEW_FMT FPROF_COUNT_FMT FRANK_DONE_FMT
--- FRANK_HOME_FMT FRANK_OFFER_FMT FTRAIN_ALL_CONFIRM_FMT FTRAIN_METERS_FMT FTRAIN_YARDS_FMT FVEND_COUNT_FMT
--- FWARN_BAGS_AT_FMT (the _ONE keys are built here at runtime, so this list is where the lint can see them).
function ns:LN(key, n, ...)
	if n == 1 then
		local one = key .. "_ONE"
		local s = self:L(one)
		if s ~= one then
			return s:format(...)
		end
	end
	return self:L(key):format(...)
end

--- Esc → Keybindings → AddOns → Midnight Helper (uses BINDING_* globals).
function ns:ApplyBindingLabels()
	_G.BINDING_HEADER_MIDNIGHTHELPER = self:L("BINDING_HEADER_MIDNIGHTHELPER")
	-- Global must match the (namespaced) Binding name in Bindings.xml; the
	-- locale-table key is unchanged to keep the language packs untouched.
	_G.BINDING_NAME_MIDNIGHTHELPER_TOGGLEMAIN = self:L("BINDING_NAME_TOGGLEMAIN")
	_G.BINDING_NAME_MIDNIGHTHELPER_SKIPNODE = self:L("BINDING_NAME_SKIPNODE")
	_G.BINDING_NAME_MIDNIGHTHELPER_CLEARROUTE = self:L("BINDING_NAME_CLEARROUTE")
	-- 12 Nov 2026: "Your characters" (WoW Forever), the window's own title so the key is named what the window is.
	_G.BINDING_NAME_MIDNIGHTHELPER_ALTS = self:L("FCHARS_TITLE")
	-- 12 Nov 2026 (Rob, via sparring: "Ja, geef ze een gewone naam"): in Forever the two potion keys showed their raw
	-- command ("CLICK MidnightHelperHea…", his 32.png), because PotionButton.lua, which names them in Midnight, is not
	-- loaded there (not in MidnightHelper_Camelot.toc). The buttons do not exist in Forever, so the name says so.
	if ns.IS_FOREVER then
		_G["BINDING_NAME_CLICK MidnightHelperHealPotion:LeftButton"] = self:L("POTIONKEY_HEAL") .. " (Midnight)"
		_G["BINDING_NAME_CLICK MidnightHelperCombatPotion:LeftButton"] = self:L("POTIONKEY_COMBAT") .. " (Midnight)"
	end

	--- 🔑 The straight-to-a-screen keys (Bindings.xml). Their labels are BUILT from the tabs'
	--- own names rather than written out, and that is the point of doing it here:
	---   * eight bindings × seven languages would have been 56 new strings to keep correct;
	---     this way there are zero, because every TAB_* label already exists in every pack;
	---   * a binding can never end up called something the tab is not. Rename the tab and the
	---     key renames itself — which is the failure this repo keeps repairing elsewhere
	---     (the search entry that said "Course (101)" for the advisor, the giver line that
	---     named three of four givers by hand).
	--- ⚠️ The suffix here must match the `name=` in Bindings.xml exactly, or the screen shows
	--- the raw global instead of a label.
	local TAB_KEYS = {
		HOME = "TAB_HOME",
		RARES = "TAB_RARES",
		DELVES = "TAB_DELVES",
		CODEX = "TAB_CODEX",
		PROFESSIONS = "TAB_PROFESSIONS",
		ACHIEVEMENTS = "TAB_ACHIEVEMENTS",
		MOUNTS = "TAB_MOUNTS",
		ACCOUNT = "TAB_ACCOUNT_SNAPSHOT",
	}
	local fmt = self:L("BINDING_NAME_OPEN_TAB_FMT")
	for suffix, labelKey in pairs(TAB_KEYS) do
		_G["BINDING_NAME_MIDNIGHTHELPER_TAB_" .. suffix] = fmt:format(self:L(labelKey))
	end
	-- 12 Nov 2026: in Forever the Home tab is the Forever start page, not "This Week" (the breadcrumb says "Forever"
	-- there too, UI.lua). Rob's 32.png showed "Open: This Week" in Forever.
	if ns.IS_FOREVER then
		_G.BINDING_NAME_MIDNIGHTHELPER_TAB_HOME = fmt:format("Forever")
	end
end

--- Like L() but uses GetChatLocaleCode (Latin fallback when client cannot render CJK chat).
function ns:LChat(key)
	local loc = self:GetChatLocaleCode()
	local pack = ns._mhLocales and ns._mhLocales[loc]
	local fb = ns._mhLocales and ns._mhLocales.enUS
	local s = pack and pack[key] or fb and fb[key] or key
	return s
end

--- Latin chat label for script locales when the WoW client cannot render Cyrillic/CJK.
local CHAT_LOCALE_ROMAN_NAMES = {
	koKR = "Korean",
	zhCN = "Chinese (Simplified)",
	zhTW = "Chinese (Traditional)",
}

function ns:GetLocaleDisplayNameForChat(code)
	if code == ns.MH_LOCALE_AUTO then
		local wow = self:GetWoWClientLocaleCode()
		local eff = self:GetEffectiveLocaleCode()
		if wow == eff then
			return self:GetLocaleDisplayName(ns.MH_LOCALE_AUTO)
		end
		return ("%s -> %s"):format(
			CHAT_LOCALE_ROMAN_NAMES[wow] or wow,
			CHAT_LOCALE_ROMAN_NAMES[eff] or eff
		)
	end
	if CHAT_LOCALE_ROMAN_NAMES[code] and self:GetChatLocaleCode() ~= code then
		return CHAT_LOCALE_ROMAN_NAMES[code]
	end
	return self:GetLocaleDisplayName(code)
end

function ns:PrintChat(message)
	if type(message) ~= "string" or message == "" then
		return
	end
	if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
		local prefix = self:LChat("PRINT_PREFIX")
		DEFAULT_CHAT_FRAME:AddMessage(("|cffffcc00%s|r %s"):format(prefix, message))
	end
end

function ns:PrintChatKey(key, ...)
	local fmt = self:LChat(key)
	local msg = fmt
	if select("#", ...) > 0 then
		msg = fmt:format(...)
	end
	self:PrintChat(msg)
end

--- Game fonts often miss Unicode arrows/dashes; use for player-visible strings in UI.
function ns.SanitizeUIFontText(s)
	if type(s) ~= "string" then
		return s
	end
	return s
		:gsub("\226\128\148", "-")
		:gsub("\226\128\147", "-")
		:gsub("\226\134\146", "->")
		:gsub("→", "->")
		:gsub("—", "-")
		:gsub("–", "-")
end

function ns:SafeL(key)
	local s = self:L(key)
	if type(s) ~= "string" then
		return s
	end
	return ns.SanitizeUIFontText(s)
end

function ns:NormalizeLocaleInput(arg)
	if type(arg) ~= "string" then
		return nil
	end
	local a = arg:lower():gsub("^%s+", ""):gsub("%s+$", "")
	if a == "" then
		return nil
	end
	local mapped = SLASH_ALIASES[a]
	if mapped then
		return mapped
	end
	local upper = arg:upper():gsub("^%s+", ""):gsub("%s+$", "")
	if upper == ns.MH_LOCALE_AUTO then
		return ns.MH_LOCALE_AUTO
	end
	if upper == "NLNL" then
		return "nlNL"
	end
	if self:IsKnownLocalePreference(upper) then
		return upper
	end
	return nil
end

function ns:IsDutchLocaleActive()
	return self:GetEffectiveLocaleCode() == "nlNL"
end

--- WoW buttons treat & as a keyboard accelerator; that breaks many Cyrillic/CJK labels.
local BUTTON_AMPERSAND_ESCAPE_LOCALES = {
	koKR = true,
	zhCN = true,
	zhTW = true,
}

function ns:EscapeButtonAmpersand(text)
	if type(text) ~= "string" then
		return text
	end
	local loc = self.GetEffectiveLocaleCode and self:GetEffectiveLocaleCode()
	if not BUTTON_AMPERSAND_ESCAPE_LOCALES[loc] then
		return text
	end
	return text:gsub("&", "&&")
end
