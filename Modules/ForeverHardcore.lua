local _, ns = ...

--[[
	ForeverHardcore.lua — what MH does differently on a WoW Forever Hardcore realm (30 Dec 2026; the maintainer's yes via
	Sparring 30-12). Hardcore goes live on 5 Feb 2027 (NL time). On a normal realm this file changes NOTHING.

	Who decides: ns.IsHardcore() in Core.lua (the client's own C_GameRules.IsHardcoreActive). The rules come from
	Blizzard's post of 16 Dec 2026: death is final and no spell or ability brings you back.
	Step 1 (this file): spells that are useless or deadly there get no key and no training advice, the class texts say so
	(ForeverHardcoreTexts.lua), and the after-death window stays away (ForeverTravel.lua).
	Step 2 (30 Dec 2026): every spell that brings someone back (Druid, Priest, Shaman, Warlock), also in the ready-made
	macros, the click heals and Train all; and a key MH filled BEFORE this version is cleaned (Sweep below).
	Step 3 (30 Dec 2026): a Self-Found character (no trade, no mail with other players, no auction house, no guild bank;
	GlobalStrings SELF_FOUND_TOOLTIP_INFO and ERR_GUILD_BANK_SELF_FOUND, Forever 1.60.1.71619): texts without the auction
	house ("<KEY>_SF" and the class texts), no auction price in Skill up, nothing about your other characters on items.
	Not measured in the game yet: whether the client already gives the right answer while the addons load. So it is asked
	at load, at PLAYER_LOGIN and at every PLAYER_ENTERING_WORLD; a yes is remembered, a no never.

	/mh hardcore        what the client says, what MH decided and why, what was changed
	/mh hardcore test   pretend this is a Hardcore realm until /reload. Your own key block and macros are NOT touched.
	/mh hardcore test self   the same, and this character is Self-Found
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "

-- English spell names (the class tables use those) and their class. Divine Intervention kills you; the others cannot
-- bring anyone back. Exact names, so the Hunter's Revive Pet is not touched (nothing is known about pets there).
-- Blizzard names Reincarnation and Soulstone; the rest is DERIVED from "no spell or ability".
local BANNED = {
	["Divine Intervention"] = "PALADIN", ["Redemption"] = "PALADIN",
	["Rebirth"] = "DRUID", ["Revive"] = "DRUID",
	["Resurrection"] = "PRIEST",
	["Ancestral Spirit"] = "SHAMAN", ["Reincarnation"] = "SHAMAN",
	["Create Soulstone"] = "WARLOCK",
}
local EXTRA_IDS = { ["Reincarnation"] = { 20608 } } -- not in ForeverSpellIds.lua; GEMETEN in ForeverTrainerData.lua

local function IdsOf(name)
	return (ns.FOREVER_SPELL_IDS or {})[name] or EXTRA_IDS[name] or {}
end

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
				for _, id in ipairs(IdsOf(name)) do
					bannedIds[id] = true
				end
			end
		end
		return bannedIds[spell] == true
	end
	return BANNED[spell] ~= nil
end

--- My class's banned spells as this client names them: set of names, set of ids, how many ids gave no name (yet).
local function Mine()
	local names, ids, unread = {}, {}, 0
	local _, token = UnitClass("player")
	for en, class in pairs(BANNED) do
		if class == token then
			for _, id in ipairs(IdsOf(en)) do
				ids[id] = true
				local ok, n = pcall(C_Spell.GetSpellName, id)
				if ok and type(n) == "string" and n ~= "" then
					names[n] = true
				else
					unread = unread + 1
				end
			end
		end
	end
	return names, ids, unread
end

--- For Train all: the client names of my class's spells that are of no use here. nil on a normal realm.
function ns.ForeverHardcoreClientNames()
	if not (ns.IsHardcore and ns.IsHardcore()) then
		return nil
	end
	return (Mine())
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
local hadKeys = {} -- [class][key] = true: MH's own list had a banned spell on this key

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
			local token = where:match("^%u+")
			hadKeys[token] = hadKeys[token] or {}
			hadKeys[token][key] = true
			keyLog[#keyLog + 1] = where .. " " .. key .. (left and " (other spell stays)" or " (empty)")
		end
	end
end

local function StripAll()
	if keysDone then
		return
	end
	keysDone = true
	if ns.ForeverAllBlockKeys then
		ns.ForeverAllBlockKeys() -- remembers the full key list now; Sweep needs the keys that become empty
	end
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

local sfDone, sfHits = false, 0

--- @param all ns.FOREVER_HARDCORE_TEXTS or ns.FOREVER_SELFFOUND_TEXTS
--- @return how many texts changed
local function SwapAll(all, what)
	local total = 0
	local function one(code, tables)
		for i, pair in ipairs((all or {})[code] or {}) do
			local n = 0
			for _, t in ipairs(tables) do
				n = n + ReplaceIn(t, pair[1], pair[2])
			end
			total = total + n
			if n ~= 1 then
				missed[#missed + 1] = ("%s%s %d (%dx)"):format(what, code, i, n)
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
	return total
end

local function SwapTexts()
	if not textsDone then
		textsDone = true
		hits = SwapAll(ns.FOREVER_HARDCORE_TEXTS, "")
	end
end

--- Self-Found: the class texts without the auction house. Switched off in the game later? Back to normal after /reload.
local function SwapSelfFound()
	if not sfDone then
		sfDone = true
		sfHits = SwapAll(ns.FOREVER_SELFFOUND_TEXTS, "Self-Found ")
	end
end

--------------------------------------------------------------------------------
-- Sweep: what MH put on the bars BEFORE this version (30 Dec 2026, Sparring's question; confirmed in the code). A key
-- that leaves the list is not rewritten by ForeverBlock.lua, so an old "MH F3" macro kept Divine Intervention, and a
-- button with the plain spell stayed as well. Only MH's own things: macros with MH's block names (always), and once per
-- character the plain spell on a place of the placed key block where MH's own list had it. Never in combat, never in
-- /mh hardcore test.
--------------------------------------------------------------------------------
local swept = { last = "not looked yet", log = {}, tries = 0 }
local pending = false
local Sweep

local function SweepSoon(delay)
	if pending or not ns._hcReal then
		return
	end
	pending = true
	C_Timer.After(delay or 2, function()
		pending = false
		Sweep()
	end)
end

--- The first of these names in this text (plain find), or nil.
local function Holds(body, names)
	for n in pairs(names) do
		if type(body) == "string" and body:find(n, 1, true) then
			return n
		end
	end
end

local function MacroText(key)
	local idx, name = ns.ForeverOwnMacro(key)
	if not idx then
		return nil
	end
	local _, _, body = GetMacroInfo(idx)
	return body, idx, name
end

local function SweepMacros(names, gone)
	for key in pairs(ns.ForeverAllBlockKeys()) do
		local hit = Holds(MacroText(key), names)
		if hit then
			pcall(ns.ForeverEnsureMacro, key) -- the key's new text, when another spell stays on it
			local body, idx, name = MacroText(key)
			if idx and Holds(body, names) then
				pcall(EditMacro, idx, name, "INV_MISC_QUESTIONMARK", "#showtooltip")
			end
			local ok = not Holds(MacroText(key), names)
			swept.log[#swept.log + 1] = ("macro %s (%s) %s"):format(key, hit, ok and "cleaned" or "NOT cleaned")
			if ok then
				gone[hit] = true
			end
		end
	end
end

--- @return true when it could look (so it need not look again on this character)
local function SweepButtons(ids, gone)
	local _, token = UnitClass("player")
	local had = hadKeys[token] or {}
	if not (ns.KeyBlockIsPlaced and ns.KeyBlockIsPlaced() and ns.KeyBlockPlanRows) then
		return false
	end
	if GetCursorInfo and GetCursorInfo() then
		return false -- you are dragging something: next time
	end
	local ok, rows = pcall(ns.KeyBlockPlanRows)
	if not ok or type(rows) ~= "table" then
		return false
	end
	for _, r in ipairs(rows) do
		if r.bar ~= "D" and had[r.key] and r.slot then
			local kind, id = GetActionInfo(r.slot)
			if kind == "spell" and ids[id] then
				pcall(function()
					ClearCursor()
					PickupAction(r.slot)
				end)
				pcall(ClearCursor)
				local kind2, id2 = GetActionInfo(r.slot)
				local off = not (kind2 == "spell" and ids[id2])
				local n = C_Spell.GetSpellName(id) or tostring(id)
				swept.log[#swept.log + 1] = ("button %s (%s) %s"):format(r.key, n, off and "emptied" or "NOT emptied")
				if not off then
					return false
				end
				gone[n] = true
			end
		end
	end
	return true
end

function Sweep()
	if not ns._hcReal then
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		swept.last = "waiting: in combat" -- PLAYER_REGEN_ENABLED looks again
		return
	end
	local names, ids, unread = Mine()
	if next(ids) == nil then
		swept.last = "nothing to clean for this class"
		return
	end
	local gone = {}
	if ns.ForeverOwnMacro and ns.ForeverEnsureMacro and ns.ForeverAllBlockKeys then
		SweepMacros(names, gone)
	end
	ns.db = ns.db or {}
	ns.db.foreverHcButtons = ns.db.foreverHcButtons or {}
	local me = UnitGUID and UnitGUID("player")
	local buttons = me and ns.db.foreverHcButtons[me] and "buttons looked at before"
	if not buttons then
		local done = SweepButtons(ids, gone)
		if done and me then
			ns.db.foreverHcButtons[me] = true
		end
		buttons = done and "buttons looked at now" or "buttons not looked at (no key block placed, or not readable yet)"
	end
	swept.last = ("looked; %d spell names not readable; %s"):format(unread, buttons)
	local list = {}
	for n in pairs(gone) do
		list[#list + 1] = n
	end
	if #list > 0 then
		table.sort(list)
		print(P .. ns:L("FHC_CLEARED_FMT"):format(table.concat(list, ", ")))
	end
	if unread > 0 and swept.tries < 5 then
		swept.tries = swept.tries + 1
		SweepSoon(5)
	end
end

--------------------------------------------------------------------------------
local function Apply()
	if ns.IsSelfFound and ns.IsSelfFound() then
		SwapSelfFound()
	end
	if not (ns.IsHardcore and ns.IsHardcore()) then
		return
	end
	SwapTexts()
	if not ns._hcSim then
		StripAll() -- a real Hardcore realm only: the test must not rewrite your own macros
		SweepSoon()
	end
end

Apply()
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("UPDATE_MACROS") -- the macro list can arrive after login
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function(_, event)
	if event == "UPDATE_MACROS" or event == "PLAYER_REGEN_ENABLED" then
		SweepSoon(1) -- does nothing on a normal realm
	else
		Apply()
	end
end)

local function Ask(tbl, name, ...)
	local fn = type(tbl) == "table" and tbl[name]
	if type(fn) ~= "function" then
		return "API missing"
	end
	local ok, v = pcall(fn, ...)
	return ok and tostring(v) or ("error: " .. tostring(v))
end

--- /mh hardcore [test [self]]
function ns.ForeverHardcoreSlash(arg)
	arg = (arg or ""):lower():gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "")
	if arg == "test self" then
		if ns.IsSelfFound() and not ns._sfSim then
			print(P .. "this character IS Self-Found, nothing to pretend. /mh hardcore says what was changed.")
			return
		end
		ns._sfSim = true
		ns._hcSim = not ns._hcReal and true or nil
		Apply()
		print(P .. "test: MH now acts as for a Self-Found character on a Hardcore realm, until /reload. Look at: the first wand "
			.. "tip, What is what (Bags, Waylaid Crates, writs), Find (Auction House), a class quest item, Skill up (no auction "
			.. "price), and item tooltips (nothing about your other characters). Your own key block and macros are not touched.")
		return
	end
	if arg == "test" then
		if ns._hcReal then
			print(P .. "this IS a Hardcore realm, nothing to pretend. /mh hardcore says what was changed.")
			return
		end
		ns._hcSim = true
		Apply()
		print(P .. "test: MH now acts as on a Hardcore realm, until /reload. Look at How do I play (Paladin, Druid, Priest, "
			.. "Shaman, Warlock), What is what (Dying on Hardcore), New at your trainer, Train all and Quiet helpers. Your own "
			.. "key block and macros are not touched, so they still show the normal keys.")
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
	local sf = ns.IsSelfFound and ns.IsSelfFound()
	print("  Self-Found: " .. (sf and ("YES" .. (ns._sfSim and " (pretending, until /reload)" or "")
		.. (": no auction house in the texts (class texts changed: %d), no auction price, nothing about your other characters")
			:format(sfHits)) or "no, nothing changed for that"))
	if sf and not hc and #missed > 0 then
		print("  NOT found once: " .. table.concat(missed, ", "))
	end
	if not hc then
		print(sf and "  nothing changed for Hardcore" or "  nothing changed: MH is the same as always")
		return
	end
	print("  spells without a key or training advice: " .. table.concat(ns.ForeverHardcoreOffList(), ", "))
	print("  keys: " .. (keysDone and (#keyLog > 0 and table.concat(keyLog, "; ") or "none had to change")
		or "not touched (test)"))
	print("  old macros and buttons of MH: " .. (ns._hcReal and swept.last or "not touched (test)")
		.. (#swept.log > 0 and ("; " .. table.concat(swept.log, "; ")) or "; nothing had to go"))
	print(("  class texts changed: %d%s"):format(hits, #missed > 0 and ("; NOT found once: " .. table.concat(missed, ", ")) or ""))
end
