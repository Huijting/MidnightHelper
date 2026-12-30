local _, ns = ...

--[[
	ForeverHardcore.lua — what MH does differently on a WoW Forever Hardcore realm (30 Dec 2026; the maintainer's yes via
	Sparring 30-12). Hardcore goes live on 5 Feb 2027 (NL time). On a normal realm this file changes NOTHING.

	Who decides: ns.IsHardcore() in Core.lua (the client's own C_GameRules.IsHardcoreActive). The rules come from
	Blizzard's post of 16 Dec 2026: death is final and no spell or ability brings you back.
	Step 1 (this file): spells that are useless or deadly there get no key and no training advice, the class texts say so
	(ForeverHardcoreTexts.lua), and the after-death window stays away (ForeverTravel.lua).
	Not measured in the game yet: whether the client already gives the right answer while the addons load. So it is asked
	at load, at PLAYER_LOGIN and at every PLAYER_ENTERING_WORLD; a yes is remembered, a no never.

	/mh hardcore        what the client says, what MH decided and why, what was changed
	/mh hardcore test   pretend this is a Hardcore realm until /reload. Your own key block and macros are NOT touched.
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "

-- English spell names (the class tables use those). Divine Intervention kills you; Redemption cannot bring anyone back.
local BANNED = { ["Divine Intervention"] = true, ["Redemption"] = true }

local bannedIds
--- Is this spell (English name or spell id) off the table for this character? Always false on a normal realm.
function ns.ForeverHardcoreOff(spell)
	if not (ns.IsHardcore and ns.IsHardcore()) then
		return false
	end
	if type(spell) == "number" then
		if not bannedIds then
			bannedIds = {}
			for name in pairs(BANNED) do
				for _, id in ipairs((ns.FOREVER_SPELL_IDS or {})[name] or {}) do
					bannedIds[id] = true
				end
			end
		end
		return bannedIds[spell] == true
	end
	return BANNED[spell] == true
end

--- The banned names, for the key block's "not in MH's list" line. Empty on a normal realm.
function ns.ForeverHardcoreOffList()
	local out = {}
	if ns.IsHardcore and ns.IsHardcore() then
		for name in pairs(BANNED) do
			out[#out + 1] = name
		end
		table.sort(out)
	end
	return out
end

--------------------------------------------------------------------------------
-- The key block: a banned spell leaves its key. The other half of a pair, or the next spell of a list, stays.
--------------------------------------------------------------------------------
local keysDone, keyLog = false, {}

-- Fields of a key that are not spells (same list as ForeverBlockUnlisted).
local NOT_SPELL = { why = true, open = true, bang = true, formBuff = true, formHeal = true, formDispel = true, swapNote = true }

local function NameOf(n)
	return type(n) == "table" and n[1] or n
end

--- @return value without banned spells (nil = nothing left), changed
local function Filter(v)
	if type(v) == "string" then
		if BANNED[v] then
			return nil, true
		end
	elseif type(v) == "table" and v[1] ~= nil then
		local out, changed = {}, false
		for _, n in ipairs(v) do
			if BANNED[NameOf(n)] then
				changed = true
			else
				out[#out + 1] = n
			end
		end
		if changed then
			return out[1] ~= nil and out or nil, true
		end
	end
	return v, false
end

local function StripKeys(keys, where)
	for key, def in pairs(keys or {}) do
		local new, changed, left = {}, false, false
		for field, v in pairs(def) do
			if field == "pair" then
				local a, ca = Filter(v.first)
				local b, cb = Filter(v.second)
				if not (ca or cb) then
					new.pair, left = v, true
				else
					changed = true
					if a or b then
						new.base, left = a or b, true
					end
				end
			elseif NOT_SPELL[field] then
				new[field] = v
			else
				local nv, c = Filter(v)
				new[field] = nv
				changed = changed or c
				left = left or nv ~= nil
			end
		end
		if changed then
			keys[key] = left and new or nil -- an existing field may be cleared during pairs()
			keyLog[#keyLog + 1] = where .. " " .. key .. (left and " (other spell stays)" or " (empty)")
		end
	end
end

local function StripAll()
	if keysDone then
		return
	end
	keysDone = true
	for token, cls in pairs(ns.FOREVER_BLOCK_CLASSES or {}) do
		StripKeys(cls.keys, token)
		StripKeys(cls.keys12, token .. " 12x4")
		if cls.noSwap then
			StripKeys(cls.noSwap.keys, token .. " no swap")
			StripKeys(cls.noSwap.keys12, token .. " no swap 12x4")
		end
		for band, d in pairs(cls.dirKeys or {}) do
			StripKeys(d.keys, token .. " direction " .. band)
			StripKeys(d.keys12, token .. " direction " .. band .. " 12x4")
		end
		local toD, changed = Filter(cls.toBlockD)
		if changed then
			cls.toBlockD = toD or {}
			keyLog[#keyLog + 1] = token .. " block D"
		end
	end
	table.sort(keyLog)
	if ns.ForeverBlockForgetViews then
		ns.ForeverBlockForgetViews()
	end
end

--------------------------------------------------------------------------------
-- The class texts
--------------------------------------------------------------------------------
local textsDone, hits, missed = false, 0, {}

--- Plain text, no patterns: replace `find` once in every string under t. @return how many strings changed
local function ReplaceIn(t, find, repl)
	local n = 0
	for k, v in pairs(t) do
		if type(v) == "string" then
			local a, b = v:find(find, 1, true)
			if a then
				t[k] = v:sub(1, a - 1) .. repl .. v:sub(b + 1)
				n = n + 1
			end
		elseif type(v) == "table" then
			n = n + ReplaceIn(v, find, repl)
		end
	end
	return n
end

local function SwapTexts()
	if textsDone then
		return
	end
	textsDone = true
	local function one(code, tables)
		for i, pair in ipairs((ns.FOREVER_HARDCORE_TEXTS or {})[code] or {}) do
			local n = 0
			for _, t in ipairs(tables) do
				n = n + ReplaceIn(t, pair[1], pair[2])
			end
			hits = hits + n
			if n ~= 1 then
				missed[#missed + 1] = ("%s %d (%dx)"):format(code, i, n)
			end
		end
	end
	one("enUS", { ns.FOREVER_HOWTOPLAY or {}, ns.FOREVER_HOWTOPLAY_ROLES or {}, ns.FOREVER_HOWTOPLAY_PLANS or {} })
	for code, t in pairs(ns.FOREVER_HOWTOPLAY_L or {}) do -- only the language files this client loaded
		one(code, { t })
	end
	if ns.ForeverHowToForget then
		ns.ForeverHowToForget()
	end
end

--------------------------------------------------------------------------------
local function Apply()
	if not (ns.IsHardcore and ns.IsHardcore()) then
		return
	end
	SwapTexts()
	if not ns._hcSim then
		StripAll() -- a real Hardcore realm only: the test must not rewrite your own macros
	end
end

Apply()
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:SetScript("OnEvent", Apply)

local function Ask(tbl, name, ...)
	local fn = type(tbl) == "table" and tbl[name]
	if type(fn) ~= "function" then
		return "API missing"
	end
	local ok, v = pcall(fn, ...)
	return ok and tostring(v) or ("error: " .. tostring(v))
end

--- /mh hardcore [test]
function ns.ForeverHardcoreSlash(arg)
	if (arg or ""):lower() == "test" then
		if ns._hcReal then
			print(P .. "this IS a Hardcore realm, nothing to pretend. /mh hardcore says what was changed.")
			return
		end
		ns._hcSim = true
		Apply()
		print(P .. "test: MH now acts as on a Hardcore realm, until /reload. Look at How do I play (Paladin), New at your "
			.. "trainer and Quiet helpers. Your own key block and macros are not touched, so they still show the normal keys.")
		if ns.ForeverGhostSlash then
			ns.ForeverGhostSlash("test") -- the after-death window through its own door: it must stay away and say why
		end
		return
	end
	local hc = ns.IsHardcore and ns.IsHardcore()
	local why = ns._hcSim and "pretending, /mh hardcore test (until /reload)"
		or (hc and "the client says so" or "the client does not say so")
	print(P .. ("Hardcore: %s (%s)"):format(hc and "YES" or "no", why))
	print(("  client: IsHardcoreActive %s; IsSelfFoundAllowed %s; IsSelfFoundActive %s"):format(
		Ask(C_GameRules, "IsHardcoreActive"), Ask(C_GameRules, "IsSelfFoundAllowed"), Ask(C_PlayerInfo, "IsSelfFoundActive")))
	print("  Self-Found: " .. ((ns.IsSelfFound and ns.IsSelfFound()) and "YES" or "no"))
	if not hc then
		print("  nothing changed: MH is the same as always")
		return
	end
	print("  spells without a key or training advice: " .. table.concat(ns.ForeverHardcoreOffList(), ", "))
	print("  keys: " .. (keysDone and (#keyLog > 0 and table.concat(keyLog, "; ") or "none had to change")
		or "not touched (test)"))
	print(("  class texts changed: %d%s"):format(hits, #missed > 0 and ("; NOT found once: " .. table.concat(missed, ", ")) or ""))
end
