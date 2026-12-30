local _, ns = ...

--[[
	Midnight Helper — spare copy of your keys and macros (`/mh backup`). Midnight only. 30 Dec 2026.

	Rob said yes (29 Dec 2026, "Ja doe maar") to: MH keeps a copy of your key bindings and macros, and asks whether you
	want them back when a lot of them are suddenly gone (Blizzard, hotfixes 4 Dec 2026: "an issue that could cause the
	loss of macros, UI settings, or keybinds"). His condition: a look that comes too early may never give a false alarm
	or overwrite the good copy.

	MEASURED 30 Dec (3 logins + 1 reload on 3 characters, one of them the cold start): keys are filled at BINDINGS_LOADED
	and macros at UPDATE_MACROS, but both still changed once more in the same second as PLAYER_ENTERING_WORLD, while the
	COUNT was sometimes right already. From the first look after that (2-3 s in the world) nothing changed up to 90 s, and
	the reload came back to exactly the state of the logout before it. So MH judges only when:
	BINDINGS_LOADED was seen + UPDATE_MACROS was seen (or 60 s passed: someone without macros) + at least 10 s in the
	world + two looks 5 s apart are the same.

	YOUR OWN CHANGE IS NOT A LOSS. MEASURED in Blizzard's UI code (12.1.7.71586): the keybinding page, Quick Keybind and
	MH itself change a key with SetBinding and then SaveBindings; "reset to default" and switching sets go through
	LoadBindings. So keys touched by SetBinding go into the copy as they are now; everything else that differs is
	suspect. Macros the same: a macro that went through DeleteMacro was thrown away on purpose.

	Put back only after a click, out of combat, not while the macro window is open (it re-selects by number and could
	write its text into the wrong macro), and only what is missing.
]]

local MIN_KEYS, MIN_MACROS = 10, 3 -- "a lot": below this MH takes the new state as yours
local LOOK, MIN_WORLD, NO_MACRO_EVENT = 5, 10, 60 -- seconds
local QUESTION = 134400

local bindingsLoaded, macrosSeen, settled = false, false, false
local worldAt, lastSig
local touched, resetSeen, deleted, restoring = {}, false, 0, false
local last = "nothing looked at yet"
local win, waitCombat

local function L(key)
	return ns:L(key)
end

local function InCombat()
	return InCombatLockdown and InCombatLockdown() or false
end

--------------------------------------------------------------------------------
-- Reading
--------------------------------------------------------------------------------

--- "KEY COMMAND" -> true for every bound key, plus every command the game knows now, plus the count.
--- A pair and not key -> command: since 12.x one key can hold two commands in different contexts.
local function ReadKeys()
	if not (GetNumBindings and GetBinding) then
		return nil
	end
	local pairsNow, known, n = {}, {}, 0
	for i = 1, (GetNumBindings() or 0) do
		local r = { pcall(GetBinding, i) } -- ok, command, category, key1, key2, ...
		if r[1] and type(r[2]) == "string" then
			known[r[2]] = true
			for k = 4, 8 do
				local key = r[k]
				if type(key) == "string" and key ~= "" then
					pairsNow[key .. " " .. r[2]] = true
					n = n + 1
				end
			end
		end
	end
	if n == 0 then
		return nil -- no client has zero bound keys: this is "no answer", never "all gone"
	end
	return pairsNow, known, n
end

local function Split(pair)
	return pair:match("^(%S+) (.+)$")
end

local function AccountMax()
	local c = Constants and Constants.MacroConsts
	return (c and c.MAX_ACCOUNT_MACROS) or MAX_ACCOUNT_MACROS or 120
end

local function CharacterMax()
	local c = Constants and Constants.MacroConsts
	return (c and c.MAX_CHARACTER_MACROS) or MAX_CHARACTER_MACROS or 30
end

--- Two lists of { n = name, i = chosen icon, b = text }. GetMacroInfo gives the icon shown NOW, so the chosen one is
--- asked first (MEASURED 30 Dec: it answers for every macro, 3 to 4 per character differ from the shown icon).
local function ReadMacros()
	if not (GetNumMacros and GetMacroInfo) then
		return nil
	end
	local ok, account, char = pcall(GetNumMacros)
	if not ok then
		return nil
	end
	local base = AccountMax()
	local function list(from, to)
		local out = {}
		for i = from, to do
			local okM, name, shown, body = pcall(GetMacroInfo, i)
			if okM and type(name) == "string" then
				local okI, chosen
				if C_Macro and C_Macro.GetSelectedMacroIcon then
					okI, chosen = pcall(C_Macro.GetSelectedMacroIcon, i)
				end
				out[#out + 1] = { n = name, i = okI and chosen or shown, b = type(body) == "string" and body or "" }
			end
		end
		return out
	end
	return list(1, account or 0), list(base + 1, base + (char or 0))
end

--- Order-independent checksum of everything: a count alone was right too early.
local function Signature()
	local keys, _, n = ReadKeys()
	local a, c = ReadMacros()
	if not (keys and a) then
		return nil
	end
	local sum = 0
	local function add(s)
		local h = 5381
		for i = 1, #s do
			h = (h * 33 + s:byte(i)) % 4294967296
		end
		sum = (sum + h) % 4294967296
	end
	for pair in pairs(keys) do
		add(pair)
	end
	for _, m in ipairs(a) do
		add("a" .. m.n .. "\n" .. m.b)
	end
	for _, m in ipairs(c) do
		add("c" .. m.n .. "\n" .. m.b)
	end
	return ("%d:%d:%d:%.0f"):format(n, #a, #c, sum)
end

--------------------------------------------------------------------------------
-- The copy: ns.db.backup.keys / .macros, each with "account" and one bucket per character (GUID)
--------------------------------------------------------------------------------

local function Bucket(kind, who)
	local db = ns.db
	if not (db and who) then
		return nil
	end
	db.backup = type(db.backup) == "table" and db.backup or {}
	db.backup[kind] = type(db.backup[kind]) == "table" and db.backup[kind] or {}
	local b = db.backup[kind]
	b[who] = type(b[who]) == "table" and b[who] or {}
	return b[who]
end

local function Me()
	local guid = UnitGUID and UnitGUID("player")
	return type(guid) == "string" and guid or nil
end

--- 1 = the keys of the whole account, 2 = only this character (Enum.BindingSet).
local function KeyBucket()
	local ok, set = false, nil
	if GetCurrentBindingSet then
		ok, set = pcall(GetCurrentBindingSet)
	end
	if ok and set == 1 then
		return Bucket("keys", "account")
	elseif ok and set == 2 then
		return Bucket("keys", Me())
	end
	return nil
end

local function KeyFree(pairsNow, key)
	for pair in pairs(pairsNow) do
		if Split(pair) == key then
			return false
		end
	end
	return true
end

local function SaveKeys(b, now, known)
	local new, n = {}, 0
	for pair in pairs(now) do
		new[pair] = true
	end
	-- A command the game does not know now belongs to an addon that is switched off: keep it, it is not lost.
	for pair in pairs(b.set or {}) do
		local key, cmd = Split(pair)
		if cmd and not known[cmd] and KeyFree(now, key) then
			new[pair] = true
		end
	end
	for _ in pairs(new) do
		n = n + 1
	end
	b.set, b.n, b.at, b.held = new, n, time(), nil
end

local function LostKeys(b, now, known)
	local out = {}
	for pair in pairs(b.set or {}) do
		local key, cmd = Split(pair)
		if cmd and not now[pair] and known[cmd] then
			out[#out + 1] = { key = key, cmd = cmd }
		end
	end
	table.sort(out, function(x, y)
		if x.key ~= y.key then
			return x.key < y.key
		end
		return x.cmd < y.cmd
	end)
	return out
end

--- Saved macros with no partner now. Partner: same name and text, else same name (edited), else same text (renamed).
local function LostMacros(saved, now)
	local left, free = {}, {}
	for i, m in ipairs(saved or {}) do
		left[i] = m
	end
	for i, m in ipairs(now) do
		free[i] = m
	end
	local function pass(match)
		for i = #left, 1, -1 do
			for j = #free, 1, -1 do
				if match(left[i], free[j]) then
					table.remove(left, i)
					table.remove(free, j)
					break
				end
			end
		end
	end
	pass(function(x, y) return x.n == y.n and x.b == y.b end)
	pass(function(x, y) return x.n == y.n end)
	pass(function(x, y) return x.b ~= "" and x.b == y.b end)
	return left
end

local function SaveMacros(b, list)
	b.list, b.at, b.held = list, time(), nil
end

--- Keys changed with SetBinding and then saved: yours (or MH's, after your click). Read back from the game, so the copy
--- holds what it really does now.
local function Adopt()
	if restoring or not bindingsLoaded or next(touched) == nil then
		return
	end
	local b = KeyBucket()
	local now, known = ReadKeys()
	local mine = touched
	touched = {}
	if not (b and b.set and now) then
		return
	end
	for pair in pairs(b.set) do
		local key, cmd = Split(pair)
		if mine[key] and (known[cmd] or not KeyFree(now, key)) then
			b.set[pair] = nil
		end
	end
	for pair in pairs(now) do
		if mine[(Split(pair))] then
			b.set[pair] = true
		end
	end
	local n = 0
	for _ in pairs(b.set) do
		n = n + 1
	end
	b.n = n
end

--------------------------------------------------------------------------------
-- Judging
--------------------------------------------------------------------------------

--- What is missing right now against the copy: { keys = {...}, macros = {...}, savedKeys = n, savedMacros = n, at = t }.
local function Diff()
	local d = { keys = {}, macros = {}, savedKeys = 0, savedMacros = 0 }
	local kb = KeyBucket()
	local now, known = ReadKeys()
	if kb and kb.set and now then
		d.keys, d.savedKeys, d.at = LostKeys(kb, now, known), kb.n or 0, kb.at
	end
	local a, c = ReadMacros()
	local ab, cb = Bucket("macros", "account"), Bucket("macros", Me())
	if a and ab and cb then
		d.nowMacros = #a + #c
		for _, part in ipairs({ { ab, a, false }, { cb, c, true } }) do
			local b, list, perChar = part[1], part[2], part[3]
			if b.list then
				d.savedMacros = d.savedMacros + #b.list
				d.at = d.at or b.at
				for _, m in ipairs(LostMacros(b.list, list)) do
					d.macros[#d.macros + 1] = { n = m.n, i = m.i, b = m.b, char = perChar }
				end
			end
		end
	end
	return d
end

--- Save what is fine, hold what looks like a loss. `why` = login (may open the window) | change | logout.
local function Judge(why)
	if not settled or restoring then
		return
	end
	local d = Diff()
	local kb = KeyBucket()
	local now, known = ReadKeys()
	local a, c = ReadMacros()
	local ab, cb = Bucket("macros", "account"), Bucket("macros", Me())
	local ask = false
	local said = {}

	if not (kb and now) then
		said[#said + 1] = "keys: this client gives no answer, copy left alone"
	else
		local n = #d.keys
		if n > 0 and (kb.held or resetSeen or n >= MIN_KEYS) then
			kb.held = true
			ask = true
			said[#said + 1] = ("keys: %d of %d differ%s, copy kept, not overwritten"):format(n, d.savedKeys,
				resetSeen and " after a reset to default" or "")
		else
			SaveKeys(kb, now, known)
			resetSeen = false
			said[#said + 1] = ("keys: %d saved (%d differed, under %d or your own)"):format(kb.n, n, MIN_KEYS)
		end
	end

	if not (a and ab and cb) then
		said[#said + 1] = "macros: this client gives no answer, copy left alone"
	else
		local n = #d.macros
		local held = ab.held or cb.held
		local many = n >= MIN_MACROS or d.nowMacros == 0
		if n > 0 and (held or (many and n > deleted)) then
			ab.held, cb.held = true, true
			ask = true
			said[#said + 1] = ("macros: %d of %d gone (%d deleted by hand), copy kept, not overwritten"):format(n,
				d.savedMacros, deleted)
		else
			SaveMacros(ab, a)
			SaveMacros(cb, c)
			deleted = 0
			said[#said + 1] = ("macros: %d account + %d character saved (%d were gone)"):format(#a, #c, n)
		end
	end

	last = why .. ": " .. table.concat(said, "; ")
	if ask and why == "login" then
		ns.BackupShow(d)
	elseif not ask and win and win:IsShown() and win.auto and not win.done then
		win:Hide() -- the game brought them back by itself
	end
end

--------------------------------------------------------------------------------
-- Putting back
--------------------------------------------------------------------------------

--- Returns keys back, macros back; or nil and the text key of the reason nothing was tried.
local function PutBack(d)
	if InCombat() then
		return nil, "BACKUP_COMBAT"
	end
	if MacroFrame and MacroFrame.IsShown and MacroFrame:IsShown() then
		return nil, "BACKUP_MACROWIN"
	end
	restoring = true
	for _, k in ipairs(d.keys) do
		local ctx
		if C_KeyBindings and C_KeyBindings.GetBindingContextForAction then
			local ok, v = pcall(C_KeyBindings.GetBindingContextForAction, k.cmd)
			ctx = ok and v or nil
		end
		if ctx ~= nil then
			pcall(SetBinding, k.key, k.cmd, ctx)
		else
			pcall(SetBinding, k.key, k.cmd)
		end
	end
	if #d.keys > 0 and SaveBindings and GetCurrentBindingSet then
		pcall(SaveBindings, GetCurrentBindingSet())
	end
	local made = 0
	for _, m in ipairs(d.macros) do
		local account, char = GetNumMacros()
		local room = m.char and (char or 0) < CharacterMax() or not m.char and (account or 0) < AccountMax()
		if room and CreateMacro then
			-- The question mark goes back as its name, like MH's own macros: it then follows #showtooltip.
			local icon = (m.i == QUESTION or m.i == nil) and "INV_MISC_QUESTIONMARK" or m.i
			local ok, idx = pcall(CreateMacro, m.n, icon, m.b, m.char or false)
			if ok and idx then
				made = made + 1
			end
		end
	end
	restoring = false
	touched = {}
	-- Count what the game holds now, not what was tried.
	local back = 0
	local now = ReadKeys() or {}
	for _, k in ipairs(d.keys) do
		if now[k.key .. " " .. k.cmd] then
			back = back + 1
		end
	end
	return back, made
end

--------------------------------------------------------------------------------
-- The window
--------------------------------------------------------------------------------

local function Names(d)
	local lines = {}
	local function line(list, max, name)
		if #list == 0 then
			return
		end
		local out = {}
		for i = 1, math.min(#list, max) do
			out[i] = name(list[i])
		end
		lines[#lines + 1] = table.concat(out, ", ") .. (#list > max and ", ..." or "")
	end
	line(d.keys, 14, function(k)
		local ok, text = false, nil
		if GetBindingText then
			ok, text = pcall(GetBindingText, k.key)
		end
		return ok and type(text) == "string" and text ~= "" and text or k.key
	end)
	line(d.macros, 10, function(m)
		return (m.n:gsub("|", "||"))
	end)
	return table.concat(lines, "\n")
end

local function Layout(f)
	local h = 50
	for _, fs in ipairs({ f.head, f.list, f.info }) do
		local text = fs:GetText()
		if text and text ~= "" then
			fs:ClearAllPoints()
			fs:SetPoint("TOPLEFT", 24, -h)
			h = h + math.max(12, fs:GetStringHeight() or 12) + 12
		end
	end
	f:SetHeight(h + 48)
end

local function Build()
	if win then
		return win
	end
	local f = CreateFrame("Frame", "MidnightHelperBackup", UIParent, "BackdropTemplate")
	f:SetSize(500, 260)
	f:SetPoint("CENTER", 0, -20) -- under the "Fix it now" question of the key block, which can come at the same login
	f:SetFrameStrata("DIALOG")
	f:SetBackdrop({ bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border", tile = true, tileSize = 32, edgeSize = 24,
		insets = { left = 8, right = 8, top = 8, bottom = 8 } })
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	f.title:SetPoint("TOPLEFT", 24, -20)
	local function text(font)
		local fs = f:CreateFontString(nil, "OVERLAY", font)
		fs:SetWidth(452)
		fs:SetJustifyH("LEFT")
		fs:SetSpacing(2)
		return fs
	end
	f.head = text("GameFontHighlight")
	f.list = text("GameFontDisableSmall")
	f.info = text("GameFontHighlightSmall")
	local function button(click)
		local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		b:SetSize(146, 24)
		b:SetScript("OnClick", click)
		return b
	end
	f.put = button(function()
		local d = f.diff
		local back, made = PutBack(d)
		if not back then
			f.info:SetText("|cffff8080" .. L(made) .. "|r")
			Layout(f)
			return
		end
		local text2 = L("BACKUP_DONE_FMT"):format(back, made)
		local leftK, leftM = #d.keys - back, #d.macros - made
		if leftK + leftM > 0 then
			text2 = text2 .. "\n|cffff8080" .. L("BACKUP_LEFT_FMT"):format(leftK, leftM) .. "|r"
		end
		if made > 0 then
			text2 = text2 .. "\n\n" .. L("BACKUP_BARS")
		end
		f.done = true
		f.head:SetText(text2)
		f.list:SetText("")
		f.info:SetText("")
		f.put:Hide()
		f.keep:Hide()
		f.later:SetText(CLOSE or "Close")
		Layout(f)
		if not d.test then
			-- Everything back: the copy follows the game again. Something not back: it stays held, so it is not forgotten.
			Judge("put back")
		end
	end)
	f.put:SetPoint("BOTTOMLEFT", 24, 18)
	f.keep = button(function()
		if not f.diff.test then
			for _, b in ipairs({ KeyBucket() or {}, Bucket("macros", "account") or {}, Bucket("macros", Me()) or {} }) do
				b.held = nil
			end
			local kb, now, known = KeyBucket(), ReadKeys()
			if kb and now then
				SaveKeys(kb, now, known)
			end
			local a, c = ReadMacros()
			if a and Me() then
				SaveMacros(Bucket("macros", "account"), a)
				SaveMacros(Bucket("macros", Me()), c)
			end
			resetSeen, deleted = false, 0
			last = "you chose \"This is right\": saved as it is now"
		end
		f:Hide()
	end)
	f.keep:SetPoint("BOTTOM", 0, 18)
	f.later = button(function()
		f:Hide()
	end)
	f.later:SetPoint("BOTTOMRIGHT", -24, 18)
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f)
	end
	f:Hide()
	win = f
	return f
end

--- Open the window for what is missing; without `d` (from /mh backup) for what is missing now, or "nothing".
function ns.BackupShow(d)
	local auto = d ~= nil and not d.test
	if auto and InCombat() then
		waitCombat = d
		return
	end
	d = d or Diff()
	local f = Build()
	f.diff, f.auto, f.done = d, auto, false
	f.title:SetText(L("BACKUP_TITLE") .. (d.test and " (test)" or ""))
	local when = d.at and date("%d-%m-%Y %H:%M", d.at) or "?"
	local missing = #d.keys + #d.macros > 0
	local head = {}
	if #d.keys > 0 then
		head[#head + 1] = L("BACKUP_LOST_KEYS_FMT"):format(#d.keys, d.savedKeys)
	end
	if #d.macros > 0 then
		head[#head + 1] = L("BACKUP_LOST_MACROS_FMT"):format(#d.macros, d.savedMacros)
	end
	if missing then
		f.head:SetText(table.concat(head, "\n"))
		f.list:SetText(Names(d))
		f.info:SetText(L("BACKUP_WHY") .. (#d.macros > 0 and ("\n\n" .. L("BACKUP_BARS")) or ""))
	elseif d.at then
		f.head:SetText(L("BACKUP_HAVE_FMT"):format(when, d.savedKeys, d.savedMacros) .. "\n" .. L("BACKUP_NONE"))
		f.list:SetText("")
		f.info:SetText("")
	else
		f.head:SetText(L("BACKUP_NOCOPY"))
		f.list:SetText("")
		f.info:SetText("")
	end
	f.put:SetText(L("BACKUP_PUT"))
	f.keep:SetText(L("BACKUP_KEEP"))
	f.later:SetText(missing and L("KEYBLOCK_MISMATCH_LATER") or CLOSE or "Close")
	f.put:SetShown(missing)
	f.keep:SetShown(missing)
	f:Show()
	Layout(f)
end

--- `/mh backup` — the window, and in chat the last decision with its reason. `/mh backup test` — the same window and the
--- same button with one made-up macro ("MH test"), so putting back can be seen without losing anything.
function ns.BackupSlash(arg)
	print("|cffffcc00Midnight Helper:|r keys and macros copy. Last decision: " .. last)
	print(("  loaded: keys %s, macros %s; %s"):format(tostring(bindingsLoaded), tostring(macrosSeen),
		settled and "state is steady, MH is watching" or "still waiting for a steady state, nothing is judged or saved yet"))
	if arg == "test" then
		ns.BackupShow({ test = true, keys = {}, savedKeys = 0, savedMacros = 1, at = time(),
			macros = { { n = "MH test", i = QUESTION, b = "#showtooltip item:6948\n/use item:6948", char = false } } })
	else
		ns.BackupShow()
	end
end

--------------------------------------------------------------------------------
-- Events and hooks
--------------------------------------------------------------------------------

--- The game writes modifiers as ALT-CTRL-SHIFT-; callers may not.
local function Canon(key)
	key = key:upper()
	local mods, rest = "", key
	local has = {}
	while true do
		local m, r = rest:match("^(%u+)%-(.+)$")
		if not (m == "ALT" or m == "CTRL" or m == "SHIFT" or m == "META") then
			break
		end
		has[m], rest = true, r
	end
	for _, m in ipairs({ "ALT", "CTRL", "SHIFT", "META" }) do
		if has[m] then
			mods = mods .. m .. "-"
		end
	end
	return mods .. rest
end

local function Touch(key)
	if type(key) == "string" and key ~= "" then
		touched[Canon(key)] = true
	end
end

if hooksecurefunc then
	for _, name in ipairs({ "SetBinding", "SetBindingClick", "SetBindingSpell", "SetBindingItem", "SetBindingMacro" }) do
		if type(_G[name]) == "function" then
			hooksecurefunc(name, Touch)
		end
	end
	if type(SaveBindings) == "function" then
		hooksecurefunc("SaveBindings", Adopt)
	end
	if type(LoadBindings) == "function" then
		hooksecurefunc("LoadBindings", function(set)
			touched = {} -- what was changed but not saved is gone again
			resetSeen = set == 0 -- Enum.BindingSet.Default
		end)
	end
	if type(DeleteMacro) == "function" then
		hooksecurefunc("DeleteMacro", function()
			deleted = deleted + 1
		end)
	end
end

local function Look()
	if settled then
		return
	end
	local sig = Signature()
	local inWorld = GetTime() - worldAt
	if sig and sig == lastSig and bindingsLoaded and inWorld >= MIN_WORLD and (macrosSeen or inWorld >= NO_MACRO_EVENT) then
		settled = true
		Judge("login")
		return
	end
	lastSig = sig
	C_Timer.After(LOOK, Look)
end

local queued = false
local ev = CreateFrame("Frame")
for _, e in ipairs({ "BINDINGS_LOADED", "PLAYER_ENTERING_WORLD", "UPDATE_BINDINGS", "UPDATE_MACROS", "PLAYER_LOGOUT",
	"PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED" }) do
	pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(_, event)
	if event == "BINDINGS_LOADED" then
		bindingsLoaded = true
		touched = {}
	elseif event == "PLAYER_ENTERING_WORLD" then
		if not worldAt then
			worldAt = GetTime()
			C_Timer.After(LOOK, Look)
		end
	elseif event == "PLAYER_LOGOUT" then
		Judge("logout") -- MEASURED: keys and macros still read right here (4 of 4)
	elseif event == "PLAYER_REGEN_DISABLED" then
		if win and win:IsShown() and win.auto and not win.done then
			waitCombat = win.diff
			win:Hide()
		end
	elseif event == "PLAYER_REGEN_ENABLED" then
		if waitCombat then
			waitCombat = nil
			local d = Diff()
			if #d.keys + #d.macros > 0 then
				ns.BackupShow(d)
			end
		end
	else
		if event == "UPDATE_MACROS" then
			macrosSeen = true
		end
		if settled and not queued then
			queued = true
			C_Timer.After(3, function()
				queued = false
				Judge("change")
			end)
		end
	end
end)
