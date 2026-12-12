local addonName, ns = ...

--[[
	ErrorLog.lua — Midnight Helper keeps its OWN last errors, so a player's report can carry them.

	Rob, 8 Dec 2026 (via Sparring 08-12, letterlijk): "Ik volg jouw advies over het verbeteren van ons systeem dus begin
	nou met uitvoeren." Advice point 4: an error log of our own. Until now a player without BugSack saw a red error once
	(or nothing, with errors hidden) and /mh report could not say what went wrong.

	WHAT IS KEPT: the last 20 errors whose message or stack names MidnightHelper, each with file:line, MH version, first
	and last time and a count, in MidnightHelperDB.errorLog (SavedVariables). Errors of other addons are never kept and
	NEVER swallowed: every path below only listens.

	THREE WAYS IN, the first that exists wins (measured in BugGrabber v12.1.3, Interface\AddOns\!BugGrabber\BugGrabber.lua):
	  1. BugGrabber present: it disables seterrorhandler (`function seterrorhandler() end`, line 924) and takes over
	     SCRIPT_ERROR, so we listen to its own EventRegistry event "BugGrabber.BugGrabbed" (tableID) and read the error
	     with BugGrabber:GetErrorByID (lines 302, 507, 930).
	  2. No BugGrabber, client with C_ScriptErrors (BugGrabber's "12.2+" path): a frame of ours registers SCRIPT_ERROR
	     (errorType, errorText, stack, locals) next to Blizzard's own frame. Listening only; Blizzard still shows it.
	  3. Otherwise: seterrorhandler with a wrapper that ALWAYS calls the previous handler first.
	At PLAYER_LOGIN we look again: a BugGrabber that loaded after us wins, and our SCRIPT_ERROR frame stops (no doubles).

	SECRET VALUES: an error text or stack can be a secret in 12.x (BugGrabber checks both). Anything secret is dropped
	before it is compared, cut or concatenated; every step runs inside pcall, so the log itself can never throw.

	Silence rule (CLAUDE.md): /mh errors prints the list, or "no errors", plus which of the three ways is listening.
	/mh errors test throws a real error inside an MH function, through the same door as any other error.
]]

local MAX = 20
local MARK = "MidnightHelper"
local pending = {} -- errors before SavedVariables exist (ADDON_LOADED); moved into the db at PLAYER_LOGIN
local source = "none yet"
local bgHooked = false

local function Secret(v)
	return issecretvalue and issecretvalue(v)
end

local function Version()
	local get = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
	local ok, v = pcall(get, addonName, "Version")
	return ok and v or "?"
end

local function Store()
	local db = ns.db
	if type(db) ~= "table" then
		return pending
	end
	if type(db.errorLog) ~= "table" then
		db.errorLog = {}
	end
	return db.errorLog
end

--- file:line of the first MidnightHelper frame in a text ("MidnightHelper/Modules/X.lua:12" or with backslashes).
local function Where(text)
	if type(text) ~= "string" then
		return nil
	end
	-- Both "…/MidnightHelper/Modules/X.lua:12: …" (error text) and "[…/MidnightHelper/Modules/X.lua]:12" (stack).
	local file, line = text:match(MARK .. "[/\\]([%w_%-/\\%.]+%.lua)%]?:(%d+)")
	if file then
		return (file:gsub("\\", "/")) .. ":" .. line
	end
	return nil
end

--- msgOnly: decide on the message alone (the seterrorhandler path: its debugstack may include our own handler's
--- frame, which would make every addon's error look like ours).
local function Record(msg, stack, msgOnly)
	if Secret(msg) then
		return
	end
	msg = tostring(msg or "")
	if Secret(stack) or type(stack) ~= "string" then
		stack = ""
	end
	if not (msg:find(MARK, 1, true) or (not msgOnly and stack:find(MARK, 1, true))) then
		return -- another addon's error: not ours to keep (and it was not touched)
	end
	local list = Store()
	local now = time and time() or 0
	local key = msg:sub(1, 300)
	for i, e in ipairs(list) do
		if e.msg == key then
			e.count = (e.count or 1) + 1
			e.last = now
			e.ver = Version()
			table.remove(list, i)
			table.insert(list, 1, e)
			return
		end
	end
	table.insert(list, 1, {
		msg = key,
		where = Where(msg) or Where(stack) or "?",
		stack = stack:sub(1, 600),
		ver = Version(),
		first = now,
		last = now,
		count = 1,
	})
	while #list > MAX do
		table.remove(list)
	end
end

local function SafeRecord(msg, stack, msgOnly)
	pcall(Record, msg, stack, msgOnly)
end

--- For an error MH caught itself with pcall (12 dec 2026, checkup M6: settings-page buttons). Same door as every
--- other error, so the same "is it ours" test and double-check apply.
function ns.ErrorLogRecord(msg, stack)
	SafeRecord(msg, stack)
end

-- 1. BugGrabber -------------------------------------------------------------------------------------------------
local function HookBugGrabber()
	if bgHooked then
		return true
	end
	local bg = _G.BugGrabber
	if type(bg) ~= "table" or type(bg.GetErrorByID) ~= "function" or not (EventRegistry and EventRegistry.RegisterCallback) then
		return false
	end
	local owner = {}
	local ok = pcall(EventRegistry.RegisterCallback, EventRegistry, "BugGrabber.BugGrabbed", function(_, tableID)
		pcall(function()
			local err = bg:GetErrorByID(tableID)
			if type(err) == "table" then
				SafeRecord(err.message, err.stack)
			end
		end)
	end, owner)
	if ok then
		bgHooked = true
		source = "BugGrabber (BugGrabber.BugGrabbed)"
	end
	return ok
end

-- 2. SCRIPT_ERROR ------------------------------------------------------------------------------------------------
local seFrame
local function ListenScriptError()
	if not (C_ScriptErrors and CreateFrame) then
		return false
	end
	seFrame = CreateFrame("Frame")
	local ok = pcall(seFrame.RegisterEvent, seFrame, "SCRIPT_ERROR")
	if not ok then
		return false
	end
	seFrame:SetScript("OnEvent", function(_, _, _, errorText, stack)
		SafeRecord(errorText, stack)
	end)
	source = "own SCRIPT_ERROR listener"
	return true
end

-- 3. seterrorhandler ---------------------------------------------------------------------------------------------
local function WrapHandler()
	if not (geterrorhandler and seterrorhandler) then
		return false
	end
	local prev = geterrorhandler()
	local ok = pcall(seterrorhandler, function(msg, ...)
		local stack
		if debugstack then
			local okS, s = pcall(debugstack, 3)
			stack = okS and s or nil
		end
		SafeRecord(msg, stack, true)
		if prev then
			return prev(msg, ...)
		end
	end)
	if ok then
		source = "own error handler (previous handler still called)"
	end
	return ok
end

if not HookBugGrabber() then
	if not ListenScriptError() then
		WrapHandler()
	end
end

local login = CreateFrame and CreateFrame("Frame")
if login then
	login:RegisterEvent("PLAYER_LOGIN")
	login:SetScript("OnEvent", function()
		-- A BugGrabber that loaded after us takes over: stop our own listener so nothing is counted twice.
		if not bgHooked and HookBugGrabber() and seFrame then
			seFrame:UnregisterAllEvents()
		end
		-- Errors from before the SavedVariables existed go into the db now, oldest last.
		-- 12 dec 2026 (checkup M12): through the same double-check as Record — an error already in the db is counted,
		-- not added a second time.
		if #pending > 0 and type(ns.db) == "table" then
			local list = Store()
			for i = #pending, 1, -1 do
				local p = pending[i]
				local merged = false
				for j, e in ipairs(list) do
					if e.msg == p.msg then
						e.count = (e.count or 1) + (p.count or 1)
						e.last = math.max(e.last or 0, p.last or 0)
						if p.first and (not e.first or p.first < e.first) then
							e.first = p.first
						end
						e.ver = p.ver or e.ver
						table.remove(list, j)
						table.insert(list, 1, e)
						merged = true
						break
					end
				end
				if not merged then
					table.insert(list, 1, p)
				end
			end
			while #list > MAX do
				table.remove(list)
			end
			pending = {}
		end
	end)
end

--- The newest `n` MH errors (for /mh report).
function ns.ErrorLogRecent(n)
	local list, out = Store(), {}
	for i = 1, math.min(n or MAX, #list) do
		out[#out + 1] = list[i]
	end
	return out
end

local function Stamp(t)
	return (date and t and t > 0) and date("%d %b %H:%M", t) or "?"
end

--- `/mh errors [test|clear]`
function ns.ErrorLogSlash(arg)
	local p = "|cffffcc00Midnight Helper:|r "
	if arg == "test" then
		print(p .. ns:L("ERRLOG_TEST"))
		-- A real runtime error inside an MH function: the same door as any other error. From a timer, so no pcall
		-- around the slash command can catch it before the game's own error handling does.
		local function Throw()
			local missing = ns.ErrorLogTestTarget -- never set: nil on purpose
			missing.field = 1
		end
		if C_Timer and C_Timer.After then
			C_Timer.After(0, Throw)
		else
			Throw()
		end
		return
	end
	if arg == "clear" then
		if type(ns.db) == "table" then
			ns.db.errorLog = {}
		end
		pending = {}
		print(p .. ns:L("ERRLOG_CLEARED"))
		return
	end
	local list = Store()
	if #list == 0 then
		print(p .. ns:L("ERRLOG_NONE"))
	else
		print(p .. ns:L("ERRLOG_HEAD_FMT"):format(#list))
		for i, e in ipairs(list) do
			print(("  %d. %dx  %s  (v%s, %s)"):format(i, e.count or 1, tostring(e.where), tostring(e.ver), Stamp(e.last)))
			print("     |cff9d9d9d" .. tostring(e.msg):sub(1, 200) .. "|r")
		end
	end
	print(("  |cff9d9d9dlistening via: %s · /mh errors test · /mh errors clear|r"):format(source))
end
