local _, ns = ...

--[[
	ForeverSmartBuff.lua — WoW Forever: one macro "MH Smart Buff" that puts your class buff on the player under your
	mouse, else on your target. The same idea as the Paladin's Smart Bless (ForeverBlessTip.lua), for the other classes.

	Rob, 21 Nov 2026 (via sparring): "Kunnen wij ook een soort mouse-over macro maken voor de andere buffs, voor alle andere
	classes. Zodat ik die standaard op eenzelfde plek kan zetten, terwijl als mensen langslopen, dat ik gauw op hun een
	buff kan geven." On the proposal, literally: "Ja, wou het maar."

	Which classes (GEMETEN in ns.FOREVER_SPELL_IDS, wago DB2 wowf 1.60.1.70862, ForeverSpellIds.lua): the long buff a class
	puts on someone else — Mage Arcane Intellect, Priest Power Word: Fortitude, Druid Mark of the Wild. Paladin = Smart
	Bless (not twice). Warlock (Unending Breath) and Shaman (Water Breathing / Water Walking) only have short spells for
	water, Warrior/Rogue/Hunter none: no macro for them (the switch says so).
	How: unlike blessings there is one buff per class, so the macro line is fixed and the game picks at the press:
	  /cast [@mouseover,help,nodead][@target,help,nodead] <client name>
	plus a /run line that prints a hint when nobody friendly is under the mouse or targeted. MH writes it with EditMacro
	(the road that works in Forever, GEMETEN by Rob on Smart Bless, 21 Nov), out of combat, when the spell or the language
	changes. Cast by name = the highest rank you know (the client's rule, as the How you play text says).
	Overlap: the key block's mouseover mode (ForeverBlock.lua MO_HELP, /mh mouseover on) already puts these buffs on the
	mouse on their block keys. This is one macro to put anywhere, also without the key block.
	Off by default (players choose). Switch in Quiet helpers, diagnosis /mh smartbuff.
	28 Dec 2026 (Rob via Sparring 28-12, on "target is too low" with rank 4 of Mark of the Wild; on the proposal: "ja graag"):
	the macro now names the highest rank that works on the friend under your mouse, else on your target. The highest rank
	stays the plain name (as before); a lower one is Name(Rank N) in the client's own words ("Mal der Wildnis(Rang 2)").
	  - One rank is enough: the mouse goes before the target, so only one of the two can get the buff. A light check (ten
	    times a second, out of a fight) puts the rank back when the mouse leaves someone; no event does that for sure.
	  - At the start of a fight the macro goes back to the highest rank: it cannot change after that, and an error is better
	    than a weak buff that lands without a word on a high player.
	  - The limit "spell level - 10" is the old Classic rule: AFGELEID, no source for Forever (mh-research, 28 Dec). So MH
	    keeps what really happens in ns.db.foreverRankLimit (rank, their level, worked or "too low"); /mh smartbuff shows it.
	    Rob's third log (28 Dec, 16 casts, every receiver sure by name) FITS it: rank 3 (learned at 20) worked on level 15,
	    rank 4 (learned at 30) on 23, 25, 29 and higher. The edge itself (10 and 20) is not measured. Three older "too low"
	    lines (rank 3 on 19, 17 and 15, receiver only guessed) stay unexplained; the sure 15 contradicts one of them.
	  - So MH also learns, until the next /reload: "too low" for rank R on a friend of level L = a lower rank than R for
	    level L and below. Only when the name with the cast says for sure who it was for. The next press then works.
	  - The key block's buff keys (Druid Shift-X and Shift-Z, Priest and Mage Shift-X, with mouseover on) use the same choice
	    for the friend under the mouse (ns.ForeverBuffLow, read by ForeverBlock.lua). So Thorns is heard and learned here
	    too: Rob's "too low" on a level 11 that evening came from Shift-Z, and MH wrote it down as Mark of the Wild rank 3.
	  - A Druid goes back into the form (28 Dec, Rob: "mijn buff die ik gebruikte met mijn druid brengt me niet meer terug in
	    de vorm"): /click MHBuff MiddleButton, the secure button of the block's Shift-X (ForeverBlock.lua), remembers the
	    animal form for 20 seconds; the next press with no friend under the mouse goes back, out of a fight, also with a
	    friend still targeted. In that last case the same press also reaches the /cast on the target; AFGELEID that the game
	    refuses it, because the form just started the global cooldown. The hint then comes from MH, not from a /run line.
	  - Spell levels: GEMETEN, DB2 wowf 1.60.1.71619 SpellLevels = the learn levels in ForeverTrainerData.lua (all 18 ranks).
	  - Player posts say a loose spell on the bar takes the right rank by itself and a macro does not (us 2423628): not
	    measured; the same log settles it, because it hears every road (UNIT_SPELLCAST_SUCCEEDED names the rank).
	NOT measured: the [help,nodead] chain with two units in one clause list in Forever (Smart Bless uses two clauses with
	a spell each; this uses one spell after two conditions — the same macro syntax, AFGELEID).
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local MACRO = "MH Smart Buff"
local BUFF = { MAGE = "Arcane Intellect", PRIEST = "Power Word: Fortitude", DRUID = "Mark of the Wild" }

local written, writtenIcon, why = nil, nil, "not written yet"
local TRACKED = { MAGE = { "Arcane Intellect" }, PRIEST = { "Power Word: Fortitude" }, DRUID = { "Mark of the Wild", "Thorns" } }
local LEVEL_GAP = 10 -- a rank works from its own level minus this (fits Rob's log; the edge is not measured, see the header)
local LOG_MAX = 40
local topId -- the highest rank you know (read again on every event, not on every tick)
local learned = {} -- this session only: spell -> rank -> { level = the highest level the game called "too low", at }
local learnCount = 0 -- goes up with every change of `learned` (the block's keys then choose again)
local learnNote -- why the last "too low" taught nothing, for /mh smartbuff

local function On()
	return type(ns.db) == "table" and ns.db.foreverSmartBuff == true
end

local function ClassBuff()
	local _, cls = UnitClass("player")
	return BUFF[cls], cls
end

local function ClientName(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and type(n) == "string" and n ~= "" and not (issecretvalue and issecretvalue(n)) then
			return n
		end
	end
	return nil
end

--- 28 Dec 2026 (Rob: "blijft een vraagteken geven, ook al pas ik me aan"): the macro's own picture = your buff. MH wrote the
--- question mark with every new text; #showtooltip then shows a spell only while a clause fits (a friend is there).
--- The question mark is only left when the client gives no picture.
local function BuffIcon(id)
	local english = ClassBuff()
	local ids = english and ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[english]
	id = id or (ids and ids[1])
	local fn = (C_Spell and C_Spell.GetSpellTexture) or GetSpellTexture
	local ok, tex = pcall(fn or error, id)
	if ok and tex and not (issecretvalue and issecretvalue(tex)) then
		return tex
	end
	return 134400
end

--- After every press of the macro on a Druid (from the button, ForeverBlock.lua): the hint, when there was nobody to buff
--- and no form to go back to. It replaces the /run line, for which the macro has no room.
function ns.ForeverSmartBuffClicked(last)
	local function assist(u)
		local ok, v = pcall(UnitCanAssist, "player", u)
		if ok and issecretvalue and issecretvalue(v) then
			return true -- not readable: no hint
		end
		return ok and v and true or false
	end
	if last ~= "back into the form" and not (assist("mouseover") or assist("target")) then
		print(ns:L("FSBUFF_NONE"))
	end
end

local function Quoteless(s)
	return (tostring(s or ""):gsub("[\"\\|]", ""))
end

local function Clean(v)
	if v == nil or (issecretvalue and issecretvalue(v)) then
		return nil
	end
	return v
end

--- The client's own word for the rank of a spell id ("Rank 2", "Rang 2"), or nil while it is not loaded.
local function RankText(id)
	local fn = (C_Spell and C_Spell.GetSpellSubtext) or GetSpellSubtext
	local ok, s = pcall(fn or error, id)
	s = ok and Clean(s) or nil
	return type(s) == "string" and s ~= "" and s or nil
end

local rankLevel
--- The level of a rank (its learn level = its spell level, see the header).
local function RankLevel(id)
	if not rankLevel then
		rankLevel = {}
		for _, list in pairs(ns.FOREVER_TRAINER_SPELLS or {}) do
			for _, e in ipairs(list) do
				if type(e.id) == "number" then
					rankLevel[e.id] = e.l
				end
			end
		end
	end
	return rankLevel[id]
end

--- Which rank of which buff is this id: number, all ids of that buff, its English name. nil = not a buff MH follows.
local function RankIndex(id)
	local _, cls = ClassBuff()
	for _, english in ipairs(TRACKED[cls] or {}) do
		local ids = ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[english]
		for i, v in ipairs(ids or {}) do
			if v == id then
				return i, ids, english
			end
		end
	end
	return nil
end

--- A friend who can get the buff: what [help,nodead] asks. An unreadable "dead" counts as alive.
local function IsFriend(unit)
	local ok, v = pcall(UnitCanAssist, "player", unit)
	if not (ok and Clean(v)) then
		return false
	end
	local okD, dead = pcall(UnitIsDeadOrGhost, unit)
	return not (okD and Clean(dead))
end

--- Who gets the buff when you press now: "mouseover", "target" or nil. The same order as the macro.
local function Receiver()
	return (IsFriend("mouseover") and "mouseover") or (IsFriend("target") and "target") or nil
end

local function LevelOf(unit)
	local ok, l = pcall(UnitLevel, unit)
	l = ok and Clean(l) or nil
	return type(l) == "number" and l > 0 and l or nil
end

--- The learned rank that rules out rank i for this level, or nil. A rank that is too high rules out every higher one too.
local function TooHigh(english, i, level)
	local known = learned[english] or {}
	for r = 1, i do
		if known[r] and level <= known[r].level then
			return r
		end
	end
	return nil
end

--- The rank of a buff for a friend of this level: spell id, reason. `top` = the highest rank you know.
local function ChooseRank(top, level)
	local n, ids, english = RankIndex(top)
	for i = n or 0, 1, -1 do
		local need = RankLevel(ids[i])
		if not need then
			break
		elseif i == 1 or (need - LEVEL_GAP <= level and not TooHigh(english, i, level)) then
			local r = i < n and RankLevel(ids[i + 1]) - LEVEL_GAP <= level and TooHigh(english, i + 1, level)
			if r then
				return ids[i], ("learned: the game said \"too low\" for rank %d at level %d (%s)")
					:format(r, learned[english][r].level, learned[english][r].at)
			elseif i == n then
				return top, ("your highest rank (%d) works from level %d"):format(i, math.max(1, need - LEVEL_GAP))
			end
			return ids[i], ("rank %d works from level %d, rank %d only from level %d (learn level - %d)")
				:format(i, math.max(1, need - LEVEL_GAP), i + 1, RankLevel(ids[i + 1]) - LEVEL_GAP, LEVEL_GAP)
		end
	end
	return top, "rank levels unknown: your highest rank"
end

--- For the key block (ForeverBlock.lua): the buffs of this class it may lower.
function ns.ForeverRankBuffs()
	local _, cls = ClassBuff()
	return TRACKED[cls]
end

--- A friend under the mouse, his level (nil = not readable), and a number that changes when MH learned something.
function ns.ForeverMouseFriend()
	local friend = IsFriend("mouseover")
	return friend, friend and LevelOf("mouseover") or nil, learnCount
end

--- The name for /cast of a LOWER rank than your highest for this level ("Thorns(Rank 2)"), and why. nil = your highest.
function ns.ForeverBuffLow(english, level)
	local top = ns.ForeverKnownSpell and ns.ForeverKnownSpell(english)
	if not top then
		return nil, "not learned yet"
	elseif not level then
		return nil, "level not readable: your highest rank"
	end
	local id, reason = ChooseRank(top, level)
	if id == top then
		return nil, reason
	end
	local name, sub = ClientName(id), RankText(id)
	if name and sub then
		return name .. "(" .. sub .. ")", reason
	end
	if C_Spell and C_Spell.RequestLoadSpellData then
		pcall(C_Spell.RequestLoadSpellData, id) -- SPELL_TEXT_UPDATE then lets the block choose again
	end
	return nil, "the client has no rank text yet for " .. id .. ": the highest rank"
end

--- The rank for the one who gets it now: spell id, unit, level, reason. The highest rank when there is no reason to go lower.
local function PickRank()
	local unit = Receiver()
	if not topId then
		return nil, unit, nil, "not learned yet"
	elseif not unit then
		return topId, nil, nil, "no friend under the mouse or targeted: your highest rank"
	end
	local level = LevelOf(unit)
	if not level then
		return topId, unit, nil, "level not readable: your highest rank"
	end
	local id, reason = ChooseRank(topId, level)
	return id, unit, level, reason
end

--- The macro body for now: body, spell id (nil when not learned), reason. `pick` = the rank to cast (nil = the highest).
local function Body(pick)
	local english = ClassBuff()
	if not english then
		return nil, nil, "this class has no buff for others"
	end
	local id = ns.ForeverKnownSpell and ns.ForeverKnownSpell(english)
	if not id then
		-- The client's name from rank 1 (a name can be read for a spell you do not know).
		local ids = ns.FOREVER_SPELL_IDS and ns.FOREVER_SPELL_IDS[english]
		local shown = (ids and ids[1] and ClientName(ids[1])) or english
		return "#showtooltip\n/run print(\"" .. Quoteless(ns:L("FSBUFF_NOTYET_FMT"):format(shown)) .. "\")", nil,
			english .. " not learned yet"
	end
	local name, rankWhy = ClientName(id) or english, ""
	if pick and pick ~= id then
		-- The name of that rank itself: on ptBR rank 1 of Arcane Intellect has another name than the later ranks.
		local low, sub = ClientName(pick), RankText(pick)
		if low and sub then
			name, id = low .. "(" .. sub .. ")", pick
		else
			rankWhy = ", the client has no rank text yet for " .. pick .. ": the highest rank"
			if C_Spell and C_Spell.RequestLoadSpellData then
				pcall(C_Spell.RequestLoadSpellData, pick) -- SPELL_TEXT_UPDATE then writes again
			end
		end
	end
	-- #showtooltip without a name: the game shows the first /cast spell (saves room for the hint).
	-- 23 Dec 2026 (Rob via Sparring 21-12, buffs from every form): a Druid leaves an animal form first, out of a fight and
	-- only for a friend under the mouse or targeted (ForeverBlock.lua AnimalForms; other classes have no such form).
	local form = english == "Mark of the Wild" and ns.ForeverAnimalForms and ns.ForeverAnimalForms()
	local cancel = form and ("/cancelform [nocombat,@mouseover,help,nodead,%s][nocombat,help,nodead,%s]\n"):format(form, form) or ""
	local cast = "#showtooltip\n" .. cancel .. "/cast [@mouseover,help,nodead][@target,help,nodead] " .. name
	-- 28 Dec 2026: the way back into the form; the button also prints the hint, so no /run line here.
	local btn = form and ns.ForeverSmartBuffButton and ns.ForeverSmartBuffButton()
	if btn then
		local back = cast:gsub("^#showtooltip\n", "#showtooltip\n/click " .. btn .. "\n")
		if #back <= 255 then
			return back, id, "known: " .. name .. " (" .. id .. "), and back into the form" .. rankWhy
		end
		rankWhy = rankWhy .. ", no way back into the form (too long)"
	end
	local body = cast .. "\n/run if not(UnitCanAssist(\"player\",\"mouseover\")or UnitCanAssist(\"player\",\"target\"))then print(\""
		.. Quoteless(ns:L("FSBUFF_NONE")) .. "\")end"
	-- A macro holds 255 characters; a long name or a long hint (Cyrillic counts double) can pass it: then no hint line.
	if #body > 255 then
		return cast, id, "known: " .. name .. " (" .. id .. "), without the hint line (too long)" .. rankWhy
	end
	return body, id, "known: " .. name .. " (" .. id .. ")" .. rankWhy
end

--- `pick` = the rank for whoever gets it now (nil = the highest).
local function Write(pick)
	if not On() then
		why = "switched off"
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		why = "in combat: the last text stays"
		return
	end
	if not (GetMacroIndexByName and EditMacro) then
		why = "no macro API"
		return
	end
	local body, id, r = Body(pick)
	local icon = BuffIcon(id)
	if not body then
		why = r
		return
	end
	if #body > 255 then
		why = ("too long for a macro (%d characters)"):format(#body)
		return
	end
	if body == written and icon == writtenIcon then
		return
	end
	local ok, idx = pcall(GetMacroIndexByName, MACRO)
	if not (ok and type(idx) == "number" and idx > 0) then
		why = "the macro \"" .. MACRO .. "\" does not exist (switch it on again to make it)"
		return
	end
	local okE, err = pcall(EditMacro, idx, MACRO, icon, body)
	if okE then
		written, writtenIcon = body, icon
		why = "written " .. (date and date("%H:%M:%S") or "") .. " — " .. r
	else
		why = "EditMacro error: " .. tostring(err)
	end
end

local function Make()
	if not (GetMacroIndexByName and CreateMacro) or (InCombatLockdown and InCombatLockdown()) then
		return false
	end
	local ok, idx = pcall(GetMacroIndexByName, MACRO)
	if ok and type(idx) == "number" and idx > 0 then
		return true
	end
	pcall(CreateMacro, MACRO, BuffIcon(), "#showtooltip\n/run print(\"MH\")", true)
	-- 28 Dec 2026: "no error" is not "it exists". Look, so MH never says it made a macro that is not there.
	ok, idx = pcall(GetMacroIndexByName, MACRO)
	if not (ok and type(idx) == "number" and idx > 0) then
		return false
	end
	written = nil
	return true
end

local tick = CreateFrame("Frame")
tick:Hide()
local lastPick, sinceTick = nil, 0
local fighting = false -- from PLAYER_REGEN_DISABLED: no lower rank in the last frames before the lock
local lowered -- the last time a lower rank was chosen, for /mh smartbuff (typing takes the mouse off the player)

--- Choose and write. force = also when the choice is the same (a spell learned, a rank text loaded). top = the highest rank.
local function Refresh(force, top)
	if not On() then
		tick:Hide()
		return
	end
	tick:Show()
	if InCombatLockdown and InCombatLockdown() then
		lastPick = nil
		why = "in combat: the last text stays"
		return
	end
	if fighting and not force then
		return
	end
	if force then
		local english = ClassBuff()
		topId = english and ns.ForeverKnownSpell and ns.ForeverKnownSpell(english) or nil
	end
	local id, unit, level, reason = PickRank()
	if top or fighting then
		id = topId
	end
	if id == lastPick and not force then
		return
	end
	lastPick = id
	if id and id ~= topId then
		lowered = ("%s, level %d: rank %d (%s) %s"):format(unit, level, RankIndex(id) or 0, date and date("%H:%M:%S") or "", reason)
	end
	Write(id)
end

tick:SetScript("OnUpdate", function(_, elapsed)
	sinceTick = sinceTick + elapsed
	if sinceTick >= 0.1 then
		sinceTick = 0
		Refresh()
	end
end)

--------------------------------------------------------------------------------
-- The measurement of the level limit (see the header). Hears your class buff on every road: this macro, a loose spell, a
-- key of the block. Keeps numbers only: rank, their level, what happened. No names of players.
-- 28 Dec 2026, second version: in Rob's first log every "worked" had no level and no unit, so it proved nothing. The name
-- the game gives with the cast matched nobody, and MH did not keep why. Now:
-- Third version, same day: again no level, six times "someone else". The likely reason (AFGELEID): in Forever UnitName's
-- second value is the SURNAME (GEMETEN, foreverNameProbe), joined with a space; MH joined it with a dash, like a realm.
-- Confirmed by Rob's next log: 16 of 16 "name", with a level.
--   spell = which buff (Thorns since 28 Dec, evening); no spell and no rank = only an error was heard, from another button
--   by    = how MH knows who it went to: "name" (the whole name, sure), "first name only" / "name without realm" (less
--           sure), or why not and that it is a guess (who the macro would pick)
--   shape = what the name looked like and who was there, never the name itself
--   heard = the event the rank came from; road = the button on your bar you pressed (an MH macro by its name)
--   macroRank = the rank in the macro at that moment: another one than `rank` = the press came from somewhere else
--------------------------------------------------------------------------------
local sent -- the last try: { id, level, unit, by, heard, road, macroRank, guid, t }
local tries = {} -- the same tries by cast id, so two quick presses are not mixed up
local pressed -- { slot, t }: the last button used on a bar

--- Which button was that? A macro of MH by name, anything else only by kind.
local function Road()
	if not (pressed and GetTime() - pressed.t < 1) then
		return "no bar button seen"
	end
	local ok, kind = pcall(GetActionInfo or error, pressed.slot)
	kind = ok and Clean(kind) or nil
	if kind == "macro" then
		local okT, name = pcall(GetActionText or error, pressed.slot)
		name = okT and Clean(name) or nil
		return type(name) == "string" and name:find("^MH ") and name or "another macro"
	end
	return kind == "spell" and "a loose spell" or ("a button: " .. tostring(kind))
end

local function Log(id, result, try)
	if type(ns.db) ~= "table" then
		return
	end
	local rank, _, english = nil, nil, nil
	if id then
		rank, _, english = RankIndex(id)
	end
	local top = english and ns.ForeverKnownSpell and ns.ForeverKnownSpell(english)
	local log = type(ns.db.foreverRankLimit) == "table" and ns.db.foreverRankLimit or {}
	ns.db.foreverRankLimit = log
	log[#log + 1] = { at = time and time() or 0, id = id, spell = english, rank = rank, spellLevel = id and RankLevel(id),
		level = try.level, result = result, unit = try.unit, by = try.by, heard = try.heard, road = try.road,
		macroRank = try.macroRank, shape = try.shape, top = top and RankIndex(top) or nil, macro = On() }
	while #log > LOG_MAX do
		table.remove(log, 1)
	end
end

--- A unit's name in the forms the game may use: first name, the second value (Forever: surname, else a realm), whole names.
local function NamesOf(unit)
	local ok, first, second = pcall(UnitName, unit)
	first, second = ok and Clean(first) or nil, ok and Clean(second) or nil
	if type(first) ~= "string" or first == "" then
		return nil
	end
	local whole = {}
	if type(second) == "string" and second ~= "" then
		local sep = Constants and Constants.CharacterNameSeparatorConsts
			and Constants.CharacterNameSeparatorConsts.CHARACTERNAME_SURNAME_SEPARATOR
		whole[first .. " " .. second] = true
		whole[first .. "-" .. second] = true
		if type(sep) == "string" then
			whole[first .. sep .. second] = true
		end
	else
		second = nil
		whole[first] = true
	end
	return first, second, whole
end

--- Who a cast went to, by the name the game gives with it: unit, how. Only "name" is sure. unit is nil when the name
--- cannot be read or is someone else.
local function UnitNamed(name)
	if name == nil then
		return nil, "no name"
	elseif Clean(name) == nil then
		return nil, "secret name"
	elseif type(name) ~= "string" or name == "" then
		return nil, "empty name"
	end
	local units = { "mouseover", "target", "player" }
	for _, u in ipairs(units) do
		local first, _, whole = NamesOf(u)
		if first and whole[name] then
			return u, "name"
		end
	end
	for _, u in ipairs(units) do
		if NamesOf(u) == name then
			return u, "first name only"
		end
	end
	local base = name:match("^(.+)%-[^%-]+$")
	for _, u in ipairs(base and units or {}) do
		local first, _, whole = NamesOf(u)
		if first and (whole[base] or first == base) then
			return u, "name without realm"
		end
	end
	return nil, "someone else"
end

--- What the name looked like and who was there: yes/no only, never (a part of) the name.
local function Shape(name)
	local function There(u)
		local ok, there = pcall(UnitExists or error, u)
		return IsFriend(u) and "friend" or (ok and Clean(there) and "not a friend") or "nobody"
	end
	local s = "mouse " .. There("mouseover") .. ", target " .. There("target")
	if Clean(name) == nil or type(name) ~= "string" or name == "" then
		return s
	end
	local starts = "nobody"
	for _, u in ipairs({ "mouseover", "target", "player" }) do
		local first = NamesOf(u)
		if first and name:sub(1, #first) == first then
			starts = u
			break
		end
	end
	return ("dash %s, space %s, starts like %s, %s"):format(name:find("-", 1, true) and "yes" or "no",
		name:find(" ", 1, true) and "yes" or "no", starts, s)
end

--- One try of a cast, with everything the log needs. `name` only at UNIT_SPELLCAST_SENT.
local function Try(heard, id, guid, name)
	local unit, by, shape = nil, "no name with this event", nil
	if heard == "sent" then
		unit, by = UnitNamed(name)
		shape = Shape(name)
	end
	if not unit then
		unit = Receiver()
		if by == "someone else" then
			by = by .. (unit and ": guess" or ", nobody under the mouse or targeted") -- it was not you: no guess then
		else
			by = by .. (unit and ": guess" or ": guess, nobody there = yourself")
			unit = unit or "player"
		end
	end
	return { id = id, unit = unit, level = unit and LevelOf(unit), by = by, heard = heard, road = Road(), shape = shape,
		macroRank = On() and lastPick and select(3, RankIndex(lastPick)) == select(3, RankIndex(id)) and RankIndex(lastPick) or nil,
		guid = guid, t = GetTime() }
end

--- The game said "too low" to this try. Remember it only when it is certain who it was for.
local function Learn(try)
	local rank, _, english = RankIndex(try.id)
	local at = date and date("%H:%M:%S") or ""
	if try.by ~= "name" then
		learnNote = ("%s: not sure who it was for (%s)"):format(at, tostring(try.by))
	elseif not (rank and try.level) then
		learnNote = at .. ": their level could not be read"
	elseif try.mixed then
		learnNote = at .. ": two casts at once, not sure which one it was"
	elseif rank == 1 then
		learnNote = at .. ": it was rank 1, there is nothing lower"
	else
		local known = learned[english] or {}
		learned[english] = known
		if not known[rank] or known[rank].level < try.level then
			known[rank] = { level = try.level, at = at }
			learnCount = learnCount + 1
		end
		learnNote = nil
		Refresh() -- out of a fight the macro changes now; in a fight it stays, and PLAYER_REGEN_ENABLED writes it
	end
end

--- A sure "worked" is stronger than what was learned: this rank (and lower ones) does work from this level.
local function Unlearn(id, try)
	local rank, _, english = RankIndex(id)
	local known = english and learned[english]
	if try.by ~= "name" or not (known and try.level) then
		return
	end
	for r = 1, rank do
		if known[r] and known[r].level >= try.level then
			known[r] = nil
			learnCount = learnCount + 1
		end
	end
end

local function Keep(try)
	-- An error has no cast id. Another cast still open, for someone of another level: it could belong to either.
	if sent and not sent.low and GetTime() - sent.t < 1 and (sent.level ~= try.level or sent.by ~= try.by or sent.id ~= try.id) then
		try.mixed = true
	end
	sent = try
	for g, x in pairs(tries) do
		if GetTime() - x.t > 5 then
			tries[g] = nil
		end
	end
	if try.guid then
		tries[try.guid] = try
	end
end

local function OnCast(event, ...)
	if event == "UI_ERROR_MESSAGE" then
		local _, msg = ...
		msg = Clean(msg)
		if msg == nil or msg ~= SPELL_FAILED_LOWLEVEL then
			return
		end
		-- The rank: from the cast that was just sent or failed. Else the one in the Smart Buff macro, but only when THAT was
		-- the button (then "?" is in the result). Any other button: MH does not know which spell it was, and says so.
		if sent and GetTime() - sent.t < 1 then
			if not sent.low then
				sent.low = true
				Log(sent.id, "too low", sent)
				Learn(sent)
			end
		elseif Road() ~= MACRO then
			learnNote = (date and date("%H:%M:%S") or "") .. ": another button than " .. MACRO .. ", MH heard no spell with it"
			Log(nil, "too low (which spell is not known)", { heard = "error only", road = Road(), by = "not known" })
		elseif On() and lastPick then
			local try = Try("error only", lastPick)
			Log(lastPick, "too low? (rank taken from the macro)", try)
			Learn(try) -- never sure: only notes why nothing was learned
		end
		return
	end
	if event == "UNIT_SPELLCAST_SENT" then
		local _, name, guid, id = ...
		id = Clean(id)
		if id and RankIndex(id) then
			Keep(Try("sent", id, Clean(guid), name))
		elseif sent then
			sent.mixed = true -- another spell right after it: an error now could belong to that one
		end
		return
	end
	local _, guid, id = ...
	id, guid = Clean(id), Clean(guid)
	if not (id and RankIndex(id)) then
		return
	end
	if event == "UNIT_SPELLCAST_FAILED" then
		if not (guid and tries[guid]) and not (sent and sent.id == id and GetTime() - sent.t < 1) then
			Keep(Try("failed", id, guid))
		end
	else
		local mine = (guid and tries[guid]) or (sent and GetTime() - sent.t < 3 and sent) or Try("succeeded only", id, guid)
		Log(id, "worked" .. (mine.id ~= id and (" (asked for " .. mine.id .. ")") or ""), mine)
		Unlearn(id, mine)
		if guid then
			tries[guid] = nil
		end
		if sent == mine then
			sent = nil
		end
	end
end

local castEv = CreateFrame("Frame")
if ClassBuff() then
	pcall(castEv.RegisterEvent, castEv, "UI_ERROR_MESSAGE")
	for _, e in ipairs({ "UNIT_SPELLCAST_SENT", "UNIT_SPELLCAST_SUCCEEDED", "UNIT_SPELLCAST_FAILED" }) do
		pcall(castEv.RegisterUnitEvent, castEv, e, "player")
	end
end
castEv:SetScript("OnEvent", function(_, event, ...)
	OnCast(event, ...)
end)
if ClassBuff() and hooksecurefunc and type(UseAction) == "function" then
	-- only looks: which slot was used and when (AFGELEID that every bar press in Forever goes through UseAction; when it
	-- does not, the log says "no bar button seen")
	hooksecurefunc("UseAction", function(slot)
		pressed = { slot = slot, t = GetTime() }
	end)
end

ns.ForeverNamesOf = NamesOf -- also ForeverShield.lua: was the cast for you?

function ns.IsForeverSmartBuffOn()
	return On()
end

function ns.SetForeverSmartBuff(on)
	ns.db = ns.db or {}
	local english = ClassBuff()
	if on and not english then
		ns.db.foreverSmartBuff = nil
		print(PREFIX .. ns:L("FSBUFF_NOCLASS"))
		return
	end
	if on then
		ns.db.foreverSmartBuff = true
		if Make() then
			Refresh(true)
			local id = ns.ForeverKnownSpell and ns.ForeverKnownSpell(english)
			print(PREFIX .. ns:L("FSBUFF_ON_FMT"):format(MACRO, (id and ClientName(id)) or english))
			if ns.ForeverShowMacro then
				ns.ForeverShowMacro(MACRO) -- on the second tab, with this macro selected (ForeverMacros.lua)
			end
		else
			print(PREFIX .. ns:L("FSBUFF_NOMACRO"))
		end
	else
		ns.db.foreverSmartBuff = nil
		tick:Hide()
		print(PREFIX .. ns:L("FSBUFF_OFF"))
	end
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED", "SPELLS_CHANGED", "UPDATE_SHAPESHIFT_FORMS",
	"PLAYER_REGEN_DISABLED", "UPDATE_MOUSEOVER_UNIT", "PLAYER_TARGET_CHANGED", "SPELL_TEXT_UPDATE" }) do
	pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(_, event, id)
	if event == "PLAYER_REGEN_DISABLED" then
		fighting = true
	elseif event == "PLAYER_REGEN_ENABLED" then
		fighting = false
	elseif event == "PLAYER_ENTERING_WORLD" then
		fighting = (InCombatLockdown and InCombatLockdown()) and true or false
	end
	if not On() then
		return
	end
	if event == "UPDATE_MOUSEOVER_UNIT" or event == "PLAYER_TARGET_CHANGED" then
		Refresh()
	elseif event == "SPELL_TEXT_UPDATE" then
		if Clean(id) and id == lastPick then
			Refresh(true)
		end
	else
		-- PLAYER_REGEN_DISABLED comes just before the lock: the last moment to put the highest rank back.
		Refresh(true, event == "PLAYER_REGEN_DISABLED")
	end
end)

--- /mh smartbuff [on|off]: the switch, and what the macro says now and why.
function ns.ForeverSmartBuffSlash(arg)
	arg = (arg or ""):lower()
	if arg == "on" or arg == "off" then
		ns.SetForeverSmartBuff(arg == "on")
		return
	end
	local english, cls = ClassBuff()
	topId = english and ns.ForeverKnownSpell and ns.ForeverKnownSpell(english) or nil
	local pick, unit, level, rankWhy = PickRank()
	local body, id, r = Body(pick)
	print(PREFIX .. ("smart buff: %s, class %s, buff %s"):format(On() and "ON" or "off", tostring(cls),
		english or "none (no macro for this class)"))
	print("  now: " .. tostring(r) .. (id and (" · client name: " .. tostring(ClientName(id))) or ""))
	if english then
		local okN, who = pcall(UnitName, unit or "none")
		print(("  gets it now: %s%s, level %s → rank %s: %s"):format(unit or "nobody",
			(unit and okN and Clean(who)) and (" (" .. who .. ")") or "", tostring(level or "?"),
			tostring(pick and RankIndex(pick) or "?"), rankWhy))
		print("  last lower rank this session: " .. (lowered or "none"))
		if cls == "DRUID" and ns.ForeverSmartBuffBackReport then
			print("  back into the form: " .. ns.ForeverSmartBuffBackReport())
		end
		local any = false
		for _, en in ipairs(TRACKED[cls] or {}) do
			for r = 1, #(ns.FOREVER_SPELL_IDS[en] or {}) do
				local k = learned[en] and learned[en][r]
				if k then
					any = true
					print(("  learned until /reload: %s, no rank %d or higher for level %d and lower (the game said \"too low\", %s)")
						:format(en, r, k.level, k.at))
				end
			end
		end
		if not any then
			print("  learned until /reload: nothing")
		end
		if learnNote then
			print("  last \"too low\" taught nothing, " .. learnNote)
		end
		local log = type(ns.db) == "table" and type(ns.db.foreverRankLimit) == "table" and ns.db.foreverRankLimit or {}
		print(("  casts seen: %d (their level · rank · what happened)"):format(#log))
		for i = math.max(1, #log - 5), #log do
			local e = log[i]
			print(("    level %s (%s, by %s) · %srank %s (learned at %s; the macro had %s) · %s · %s"):format(tostring(e.level or "?"),
				tostring(e.unit or "?"), tostring(e.by or "?"), e.spell and e.spell .. " " or "", tostring(e.rank or "?"), tostring(e.spellLevel or "?"),
				tostring(e.macroRank or "?"), tostring(e.road or "?"), tostring(e.result)))
			if e.shape then
				print("      the name with the cast: " .. e.shape)
			end
		end
	end
	for _, l in ipairs(ns.ForeverBlockRankReport and ns.ForeverBlockRankReport() or {}) do
		print("  " .. l)
	end
	local okB, mBody = false, nil
	if GetMacroIndexByName and GetMacroBody then
		local okI, idx = pcall(GetMacroIndexByName, MACRO)
		if okI and type(idx) == "number" and idx > 0 then
			okB, mBody = pcall(GetMacroBody, idx)
		end
	end
	print("  macro \"" .. MACRO .. "\": " .. ((okB and type(mBody) == "string") and mBody:gsub("\n", " | ") or "missing"))
	print("  last write: " .. why .. ((InCombatLockdown and InCombatLockdown()) and " (in combat now)" or ""))
	print("  MH would write: " .. (body and body:gsub("\n", " | ") or "nothing"))
	if type(ns.db) == "table" then
		ns.db.foreverSmartBuffProbe = { at = time and time() or 0, on = On(), class = cls, id = id, why = why,
			macro = okB and mBody or nil }
	end
end
