local _, ns = ...

--[[
	Midnight Helper — spare copy of your keys and macros (`/mh backup`). Midnight only. 29 Dec 2026.

	STEP 1 OF 2: ONLY THE MEASUREMENT. This file changes nothing in the game and asks the player nothing.

	Rob said yes (29 Dec 2026) to: MH keeps a copy of your key bindings and macros, and asks whether you want them back
	when a lot of them are suddenly gone. The danger is a check that runs before the game has loaded them: then "0 macros"
	is not a loss but simply too early, and the question would be a false alarm — or worse, the empty state would be
	saved over the good copy.

	Known on 29 Dec: 8 seconds after a login the 48 block keys were there (KeyBlock.lua, one login in Rob's file). Nothing
	was measured about macros, nor about earlier moments. So this writes a time line per login: at every event that could
	be the loading moment, and at fixed seconds after entering the world, how many macros and bound keys the game gives.
	Counts and a checksum only; never the text of a macro. `/mh backup` prints the verdict and why.
]]

local MAX_LOGINS = 12
local MAX_ROWS = 60
local FIXED = { 0, 1, 2, 3, 5, 8, 12, 20, 30, 45, 60, 90 } -- seconds after entering the world

local function Now()
	return GetTime and GetTime() or 0
end

local t0 = Now()
local rec = { rows = {} }
local worldAt, stored, dropped = nil, false, 0

--- Order-independent checksum: default keys and your own keys can be equally many, so a count alone is not enough.
local function Sum(acc, s)
	local h = 5381
	for i = 1, #s do
		h = (h * 33 + s:byte(i)) % 4294967296
	end
	return (acc + h) % 4294967296
end

--- Character macros start after this many account places.
local function AccountMax()
	local c = Constants and Constants.MacroConsts
	return (c and c.MAX_ACCOUNT_MACROS) or MAX_ACCOUNT_MACROS or 120
end

--- GetMacroInfo gives the icon shown NOW; a macro put back with that icon would lose its question mark. Blizzard's own
--- macro window reads the CHOSEN icon with C_Macro.GetSelectedMacroIcon. Does that answer for every macro, also when the
--- macro window was never opened? Counts only.
local function ReadIcons()
	local out = { total = 0, answered = 0, differs = 0, question = 0 }
	if not (GetNumMacros and GetMacroInfo and C_Macro and C_Macro.GetSelectedMacroIcon) then
		out.missing = true
		return out
	end
	local ok, account, char = pcall(GetNumMacros)
	if not ok then
		out.missing = true
		return out
	end
	local base = AccountMax()
	local function one(i)
		local okM, name, shown = pcall(GetMacroInfo, i)
		if okM and name then
			out.total = out.total + 1
			local okI, chosen = pcall(C_Macro.GetSelectedMacroIcon, i)
			if okI and chosen then
				out.answered = out.answered + 1
				if chosen ~= shown then
					out.differs = out.differs + 1
				end
				if chosen == 134400 then
					out.question = out.question + 1
				end
			end
		end
	end
	for i = 1, account or 0 do
		one(i)
	end
	for i = base + 1, base + (char or 0) do
		one(i)
	end
	return out
end

local function ReadMacros()
	if not (GetNumMacros and GetMacroInfo) then
		return nil
	end
	local ok, account, char = pcall(GetNumMacros)
	if not ok then
		return nil
	end
	account, char = account or 0, char or 0
	local base = AccountMax()
	local sum, bodies = 0, 0
	local function one(i)
		local okM, name, _, body = pcall(GetMacroInfo, i)
		if okM and type(name) == "string" then
			sum = Sum(sum, name .. "\n" .. (type(body) == "string" and body or ""))
			if type(body) == "string" and body ~= "" then
				bodies = bodies + 1
			end
		end
	end
	for i = 1, account do
		one(i)
	end
	for i = base + 1, base + char do
		one(i)
	end
	return account, char, bodies, sum
end

local function ReadKeys()
	if not (GetNumBindings and GetBinding) then
		return nil
	end
	local n, sum = 0, 0
	for i = 1, (GetNumBindings() or 0) do
		local r = { pcall(GetBinding, i) }
		-- ok, command, category, key1, key2, ...
		if r[1] and type(r[2]) == "string" then
			for k = 4, 8 do
				local key = r[k]
				if type(key) == "string" and key ~= "" then
					n = n + 1
					sum = Sum(sum, key .. "=" .. r[2])
				end
			end
		end
	end
	local okS, set = false, nil
	if GetCurrentBindingSet then
		okS, set = pcall(GetCurrentBindingSet)
	end
	return n, sum, okS and set or nil
end

local function Same(a, b)
	return a.account == b.account and a.char == b.char and a.bodies == b.bodies and a.macroSum == b.macroSum
		and a.keys == b.keys and a.keySum == b.keySum
end

local function Sample(why)
	if #rec.rows >= MAX_ROWS then
		dropped = dropped + 1
		rec.dropped = dropped
		return nil
	end
	local row = { why = why, t = math.floor((Now() - t0) * 100 + 0.5) / 100 }
	if worldAt then
		row.world = math.floor((Now() - worldAt) * 100 + 0.5) / 100
	end
	row.account, row.char, row.bodies, row.macroSum = ReadMacros()
	row.keys, row.keySum, row.set = ReadKeys()
	rec.rows[#rec.rows + 1] = row
	return row
end

--- ns.db exists only after Core has loaded the saved variables, so the first rows wait in `rec`.
local function Store()
	if stored or not ns.db then
		return
	end
	stored = true
	ns.db.backupProbe = type(ns.db.backupProbe) == "table" and ns.db.backupProbe or {}
	local list = ns.db.backupProbe
	table.insert(list, 1, rec)
	while #list > MAX_LOGINS do
		table.remove(list)
	end
end

--- First row from which macros and keys no longer changed up to the end of this record.
local function SettledRow(r)
	local rows = r.rows or {}
	local last = rows[#rows]
	if not last then
		return nil
	end
	local first = last
	for i = #rows - 1, 1, -1 do
		if not Same(rows[i], last) then
			break
		end
		first = rows[i]
	end
	return first, last
end
ns.BackupProbeSettledRow = SettledRow -- the offline test calls it

local function RowText(row)
	return ("%s%s: macros %s account + %s character (%s with text), keys %s, set %s"):format(row.why,
		row.world and (" (+%.1fs)"):format(row.world) or "", tostring(row.account), tostring(row.char),
		tostring(row.bodies), tostring(row.keys), tostring(row.set))
end

--- `/mh backup` — what was measured this login, the verdict and why; "all" prints every row.
function ns.BackupProbeSlash(arg)
	local p = "|cffffcc00Midnight Helper:|r "
	print(p .. "keys and macros copy: only measuring for now. Nothing is copied or put back yet.")
	Store()
	local first, last = SettledRow(rec)
	if not last then
		print("  nothing measured this login: no event came in. That is a fault, please report it.")
		return
	end
	if last.account == nil or last.keys == nil then
		print("  this client does not answer: macros or keys cannot be read, so nothing is proven.")
	elseif first == rec.rows[1] then
		print("  the same from the first look on: " .. RowText(first))
	else
		print("  last change seen, final from here: " .. RowText(first))
	end
	print(("  now: %s"):format(RowText(last)))
	print(("  %d looks this login, %d logins kept%s."):format(#rec.rows,
		ns.db and ns.db.backupProbe and #ns.db.backupProbe or 0,
		rec.done and "" or "; still measuring until 90 seconds after you enter the world"))
	local ic = rec.icons
	if ic then
		print(ic.missing and "  macro icons: this client cannot say which icon was chosen."
			or ("  macro icons: %d of %d known, %d show another icon than the chosen one, %d question marks."):format(
				ic.answered, ic.total, ic.differs, ic.question))
	end
	if arg == "all" then
		for _, row in ipairs(rec.rows) do
			print("   " .. RowText(row))
		end
	else
		print("  |cff9d9d9d/mh backup all prints every look.|r")
	end
end

local ev = CreateFrame("Frame")
-- BINDINGS_LOADED: Blizzard's own code waits for it, with VARIABLES_LOADED and PLAYER_ENTERING_WORLD, before it touches
-- bindings (Blizzard_RPE_TurnStrafe.lua, 12.1.7).
for _, e in ipairs({ "ADDON_LOADED", "VARIABLES_LOADED", "BINDINGS_LOADED", "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD",
	"UPDATE_BINDINGS", "UPDATE_MACROS", "PLAYER_LOGOUT" }) do
	pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(self, event, arg1, arg2)
	if event == "ADDON_LOADED" then
		if arg1 ~= "MidnightHelper" then
			return
		end
		self:UnregisterEvent("ADDON_LOADED")
	elseif event == "PLAYER_LOGOUT" then
		-- The state you leave with: the next login on this character should come back to exactly this.
		if #rec.rows >= MAX_ROWS then
			table.remove(rec.rows)
		end
		Sample("logout")
		Store()
		return
	elseif event == "PLAYER_ENTERING_WORLD" then
		self:UnregisterEvent("PLAYER_ENTERING_WORLD") -- only the login or reload itself, not every loading screen
		worldAt = Now()
		rec.kind = arg1 and "login" or arg2 and "reload" or "other"
		rec.at = time and time() or 0
		rec.who = (UnitName and UnitName("player") or "?") .. "-" .. (GetRealmName and GetRealmName() or "?")
		rec.build = GetBuildInfo and select(2, GetBuildInfo()) or nil
		if C_Timer and C_Timer.After then
			for i, s in ipairs(FIXED) do
				if s > 0 then
					C_Timer.After(s, function()
						Sample("timer")
						if i == #FIXED then
							rec.icons = ReadIcons()
							rec.done = true
						end
					end)
				end
			end
		end
	end
	-- After the 90 seconds only the logout row is added; otherwise every macro you select would add one.
	if rec.done then
		return
	end
	Sample(event)
	if event ~= "ADDON_LOADED" then
		Store()
	end
end)
