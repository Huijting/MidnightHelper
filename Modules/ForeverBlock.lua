local _, ns = ...

--[[
	ForeverBlock.lua — the key block in WoW Forever: one macro per key, for every class that has an APPROVED table.

	History: built for Rob's Night Elf Druid on 5 Nov 2026 (ForeverDruidBlock.lua, "Macro per toets", table "ja goedzo"),
	made class-independent the same night (Rob: "ga helemaal los" on the overnight plan) so each class only adds a table.
	Plan and rules: docs/PLAN_FOREVER_DRUID_BLOK_2026-11-05.md. The other classes' tables are PROPOSALS in docs/ until
	Rob approves them; only an approved table is registered in ns.FOREVER_BLOCK_CLASSES (ForeverBlock_<Class>.lua).

	A class table:
	  states   = ordered list of { name = "bear", cond = "[bonusbar:3]", guards = true } — a key's spell for that state
	             gets that macro condition. guards = the base spell must not fire in this state (Druid: Wrath in Bear).
	  baseGuard = the condition put before the base spell when a guarding state has a spell on that key.
	  keys     = [blockKey] = { base = spell(s), <state name> = spell(s), all = spell(s), open = true, pair = {...} }
	             A spell may be a list: the first one this character knows wins (Dire Bear Form over Bear Form).
	             all  = one spell in every state (no conditions).
	             open = never guard the base spell on this key (Druid R: Travel Form also from Bear).
	             bang = put "!" before the names, so pressing again never switches the spell off (Hunter Auto Shot).
	             pair = { cond = "[combat]", first = "Rebirth", second = "Revive" }: first when cond, else second.
	             cmd  = { text = "/petattack", needs = spell(s), label, icon }: a plain macro line (pet commands).
	  toBlockD = spells that go on the player's own block D instead.
	  listed   = extra names that count as handled for the "not in MH's list" line (e.g. "Attack").

	Spells by NAME so the game casts the highest rank (MEASURED 5 Nov 2026: C_Spell.GetSpellInfo("Wrath") = 5177, Rank 2).
	A spell this character does not have is left out; a key with nothing gets no macro and stays an empty place.
	Macros are rewritten out of combat when a spell or rank is learned. Macro name: "MH <key>".
	KeyBlock.lua asks ns.ForeverKeyBlockBuild() first; anywhere else it returns nil and nothing changes.
]]

if not ns.IS_FOREVER then
	return
end

ns.FOREVER_BLOCK_CLASSES = ns.FOREVER_BLOCK_CLASSES or {}

local MACRO_PREFIX = "MH "
local MACRO_ICON = "INV_MISC_QUESTIONMARK"

--- 24 Nov 2026: with the "12 x 4" block chosen (KeyBlock.lua, /mh block style 12x4) a class table's keys12 is used
--- instead of its keys; everything else (states, baseGuard, toBlockD, listed) stays the class's own. A class without
--- keys12 keeps its old keys (the switch refuses 12x4 for it, so this is only a safety net).
--- Every spell name a keys table names, in a stable order (fields that are not spells are skipped).
local SKIP_FIELD = { open = true, bang = true, why = true, cmd = true, pair = true, swapNote = true, guardFree = true,
	guard = true, formHeal = true, formDispel = true, formBuff = true } -- formHeal: its spell has its own key (Rejuvenation), C only borrows it in a form
local function KeyNames(keys)
	local list, seen = {}, {}
	local function add(v)
		if type(v) == "table" then
			for _, n in ipairs(v) do
				add(n)
			end
		elseif type(v) == "string" and not seen[v] then
			seen[v] = true
			list[#list + 1] = v
		end
	end
	local order = {}
	for k in pairs(keys or {}) do
		order[#order + 1] = k
	end
	table.sort(order)
	for _, k in ipairs(order) do
		local def = keys[k]
		-- 30 Nov 2026 (Warlock ronde B, N7): the FIELDS too in a fixed order. pairs(def) gave "stealth" or "base" first
		-- per run, so the Rogue's "**1** becomes Garrote" read "**3**" in 1 of 4 runs (HowToPlay KeyMap uses names[1]).
		local fields = {}
		for field in pairs(def) do
			fields[#fields + 1] = field
		end
		table.sort(fields)
		for _, field in ipairs(fields) do
			local v = def[field]
			if field == "pair" then
				add(v.first)
				add(v.second)
			elseif field == "cmd" then
				add(v.needs)
			elseif not SKIP_FIELD[field] then
				add(v)
			end
		end
	end
	return list, seen
end
ns.ForeverBlockKeyNames = KeyNames -- the offline check calls it

--[[
	28 Nov 2026 — keys that SWAP when you learn a better spell (Rob via Sparring 28-11, his Hunter at level 6: "Eigenlijk
	ga ik 1 nu bijna nooit meer gebruiken ... We moeten dat breder trekken"; on the plan, step (a), Hunter only: "Doe maar
	stap AI inderdaad voor het toetsenplan. Alleen de hunten eerst"). The class table holds the swapped keys (Hunter:
	1 = { Hunter's Mark, Auto Shot }, Shift-Z = Auto Shot): the existing fallback rule (FallbackHeld) keeps Auto Shot on 1
	until Hunter's Mark is learned, and Shift-Z stays empty until then. cls.noSwap = { keys = {...}, keys12 = {...} } is
	the old layout of those keys, used when the player switches "Swap keys" off (Keys tab; ns.db.foreverKeySwap = false).
]]
local function SwapOn()
	return not (ns.db and ns.db.foreverKeySwap == false)
end
function ns.IsForeverKeySwapOn()
	return SwapOn()
end

--- The keys of `cls` for this layout with the swap switch applied (also read by ForeverHowToPlay's KeyMap).
--- 28 Nov 2026 (Mage Frost, the last step of the key plan; Rob: "daarna gaan we door voor de rest"): cls.dirKeys =
--- { [band] = { keys = {...}, keys12 = {...} } } swaps keys only for the direction the player chose (ForeverDirection;
--- Frost = band 3), because every Mage knows Frostbolt: the talent trick of the other swaps does not work there.
local function DirBand()
	return ns.GetForeverDirection and ns.GetForeverDirection() or nil
end

local swapViews = {}
local function KeysFor(cls, twelve)
	local keys = twelve and cls.keys12 or cls.keys
	local o
	if SwapOn() then
		local band = DirBand()
		local d = band and cls.dirKeys and cls.dirKeys[band]
		o = d and (twelve and d.keys12 or d.keys)
	else
		o = cls.noSwap and (twelve and cls.noSwap.keys12 or cls.noSwap.keys)
	end
	if not o then
		return keys
	end
	swapViews[keys] = swapViews[keys] or {}
	local c = swapViews[keys][o]
	if not c then
		c = {}
		for k, d in pairs(keys) do
			c[k] = o[k] or d
		end
		swapViews[keys][o] = c
	end
	return c
end
ns.ForeverBlockKeysFor = KeysFor

local views = {}
local ClassTableRaw
local function ClassTable()
	local t, token = ClassTableRaw()
	if t and (t.noSwap or t.dirKeys) then
		local k = KeysFor(t, t.twelve)
		if k ~= t.keys then
			return setmetatable({ keys = k, _swapOff = not SwapOn() }, { __index = t }), token
		end
	end
	return t, token
end
function ClassTableRaw()
	local _, token = UnitClass("player")
	local cls = token and ns.FOREVER_BLOCK_CLASSES[token]
	if cls and cls.keys12 and ns.KeyBlockLayoutName and ns.KeyBlockLayoutName() == "12x4" then
		local v = views[token]
		if not v or v._src ~= cls then
			-- A spell of the old block that has no place in 12 x 4 (31 places instead of 33-36) goes to block D, so
			-- it is never lost and never in the red "not in MH's list" line (helper reports, 24 Nov 2026).
			-- These come FIRST, before the class's own toBlockD (ranged attacks, racials, professions): the second check
			-- counted ~14 for 12 places on a level-60 Mage/Warlock, and then the armor buffs were the ones left off.
			local _, in12 = KeyNames(cls.keys12)
			local toD, seenD = {}, {}
			local inOrigD = {}
			-- an entry can be { name, ifKnown = ... } (30 Nov 2026): compare by its name, keep the entry itself
			local function DName(e)
				return type(e) == "table" and e[1] or e
			end
			for _, n in ipairs(cls.toBlockD or {}) do
				inOrigD[DName(n)] = true
			end
			for _, n in ipairs((KeyNames(cls.keys))) do
				if not in12[n] and not seenD[n] and not inOrigD[n] then
					toD[#toD + 1] = n
					seenD[n] = true
				end
			end
			for _, n in ipairs(cls.toBlockD or {}) do
				if not seenD[DName(n)] then
					toD[#toD + 1] = n
					seenD[DName(n)] = true
				end
			end
			v = setmetatable({ keys = cls.keys12, toBlockD = toD, _src = cls, twelve = true }, { __index = cls })
			views[token] = v
		end
		return v, token
	end
	return cls, token
end
ns.ForeverBlockClassTable = ClassTable

--- 30 Dec 2026: the class tables changed (ForeverHardcore.lua): build the views again.
function ns.ForeverBlockForgetViews()
	views, swapViews = {}, {}
end

local function InSpellBook(id)
	-- Name lookups should only find spells you have; the spellbook check makes sure (AFGELEID that it is needed).
	if C_SpellBook and C_SpellBook.FindSpellBookSlotForSpell then
		local okS, slot = pcall(C_SpellBook.FindSpellBookSlotForSpell, id)
		if okS and not slot then
			return false
		end
	end
	return true
end

--- 🌍 7 Nov 2026 (Rob: "ja op spell nummers"). The class tables name spells in ENGLISH. On a deDE/frFR/esES/esMX/ptBR/
--- ruRU Forever client a lookup by that name finds nothing (and "/cast Smite" does nothing there), so the block stayed
--- empty for every non-English player. Every English name now also has its spell ids: ForeverSpellIds.lua (measured on
--- wago wowf 1.60.1.70862) plus every rank in ForeverTrainerData.lua. The macro then uses the CLIENT's name for the id
--- the character has (some spells change name per rank in one client: deDE Smite rank 1 "Heilige Pein", later ranks
--- "Göttliche Pein", docs/forever/CLIENT_NAMES_FOREVER_2026-11-07.md section 5).
--- 🔴 The lists are in RANK order, low to high — NOT id order: Slam rank 1 is 1240193 while ranks 2+ are 1464…, and
--- Create Healthstone rank 1 is 6201 while 5699 is rank 3 (mh-research, Spell.NameSubtext "Rank N", 70862). Never
--- sort them; the last id the character knows is its highest rank. Trainer ids are only appended for a name the
--- measured file does not have (in rank order too: the trainer list goes by level).
local idCache
local function IdsFor(name)
	if not idCache then
		idCache = {}
		for n, ids in pairs(ns.FOREVER_SPELL_IDS or {}) do
			local copy = {}
			for i, id in ipairs(ids) do
				copy[i] = id
			end
			idCache[n] = copy
		end
		local extra = {}
		for _, list in pairs(ns.FOREVER_TRAINER_SPELLS or {}) do
			for _, e in ipairs(list) do
				if type(e.n) == "string" and type(e.id) == "number" and not (ns.FOREVER_SPELL_IDS or {})[e.n] then
					extra[e.n] = extra[e.n] or {}
					table.insert(extra[e.n], e)
				end
			end
		end
		for n, es in pairs(extra) do
			table.sort(es, function(a, b)
				return (a.l or 0) < (b.l or 0)
			end)
			idCache[n] = {}
			for _, e in ipairs(es) do
				table.insert(idCache[n], e.id)
			end
		end
	end
	return idCache[name]
end
ns.ForeverSpellIdsFor = IdsFor -- the offline check calls it

local function KnownId(id)
	-- 18 Nov 2026 (second check of option A): `ipairs({ IsPlayerSpell, IsSpellKnown })` stops at the first nil, so on a
	-- client without IsPlayerSpell (in Forever only a deprecation fallback, GEMETEN in Blizzard's 1.60.1.70959 source) the
	-- others were never asked. Fixed slots + C_SpellBook.IsSpellKnown (documented in Forever) first.
	local fns = { C_SpellBook and C_SpellBook.IsSpellKnown, IsPlayerSpell, IsSpellKnown }
	for i = 1, 3 do
		local fn = fns[i]
		if fn then
			local ok, v = pcall(fn, id)
			if ok and v == true then
				return true
			end
		end
	end
	return false
end

--- 🔧 24 Nov 2026 (API watcher [MOET GEFIKST], Sparring 24-11: "Fix Forever Warrior toets 3"). Blizzard's Forever hotfix of
--- 23 Nov 2026, Warrior: "Fixed an issue where players could have and use Mortal Strike from their spellbook, even
--- without the Mortal Strike talent. This does not remove it from their spellbook but prevents it from being used
--- without the talent point spent." The spellbook test below then still says "known", and key 3 became a dead
--- "/cast Mortal Strike" instead of Bloodthirst or Shield Slam. Spells listed here also need their talent node bought.
--- Node 105941 / tree 1117 = ForeverTalentNext.lua's S(105941, 12294, "Mortal Strike") (DB2, re-checked there).
--- When the talent cannot be read (no C_Traits, no config, an error) the old spellbook answer stands: never a worse
--- key than before. AFGELEID, not measured on a client that had the bug.
local TALENT_GATED = {
	["Mortal Strike"] = { tree = 1117, node = 105941 },
}
local lastGate = {} -- name -> "bought" / "not bought: skipped" / why unreadable; /mh block why prints it

--- false only when the client SAYS the talent is not bought; true or nil (unreadable) otherwise.
local function TalentBought(gate)
	if not (C_Traits and C_Traits.GetNodeInfo) then
		return nil, "no C_Traits"
	end
	local ok, ranks = pcall(function()
		local cfg = C_ClassTalents and C_ClassTalents.GetActiveConfigID and C_ClassTalents.GetActiveConfigID()
		local info = cfg and C_Traits.GetConfigInfo and C_Traits.GetConfigInfo(cfg)
		local has = false
		for _, t in ipairs(type(info) == "table" and info.treeIDs or {}) do
			if t == gate.tree then
				has = true
			end
		end
		if not has and C_Traits.GetConfigIDByTreeID then
			cfg = C_Traits.GetConfigIDByTreeID(gate.tree)
		end
		if not cfg then
			return nil
		end
		local n = C_Traits.GetNodeInfo(cfg, gate.node)
		if type(n) ~= "table" then
			return nil
		end
		local r = n.ranksPurchased
		if type(r) ~= "number" or (issecretvalue and issecretvalue(r)) then
			return nil
		end
		return r
	end)
	if not ok then
		return nil, "error: " .. tostring(ranks)
	end
	if ranks == nil then
		return nil, "talent not readable"
	end
	return ranks > 0, nil
end

--- The spell id this character has under this English name (highest rank), or nil when it does not have it.
local KnownRaw
local function Known(name)
	local id = KnownRaw(name)
	local gate = id and TALENT_GATED[name]
	if gate then
		local bought, why = TalentBought(gate)
		lastGate[name] = (bought == true and "bought") or (bought == false and "not bought: skipped") or why
		if bought == false then
			return nil
		end
	end
	return id
end
ns.ForeverBlockTalentGate = lastGate

--- 29 Dec 2026: a spell the game swaps for another one with ANOTHER name while you are in a form. Asked by its own name it
--- answers with the swapped one, and the key macro then named that: in Rob's macros-cache.txt E said "[bonusbar:3] Feral
--- Charge (Cat); [bonusbar:1/2] Feral Charge (Cat)" (GEMETEN), rewritten while he was a cat. DB2 1.60.1.71619: 1238122
--- "Feral Charge" (Cat, Bear) is swapped by 414924 "Feral Charge (Cat)" (Cat only) or 16979 "Feral Charge (Bear)" (Bear
--- only). So: the spell's own name and id for the picture and MH's windows; the /cast line stays as it was (see use()).
--- Same rule as SurvivalPlan.lua measured in Midnight (Ice Block / Ice Cold): a name lookup jumps to the replacement,
--- only the base counts as known.
local renamed = {} -- English name -> the name the game shows for it now; /mh block why prints it
KnownRaw = function(name)
	if not (C_Spell and C_Spell.GetSpellInfo) then
		return nil
	end
	-- 1. By name: works on an English client, as before.
	local ok, info = pcall(C_Spell.GetSpellInfo, name)
	renamed[name] = nil
	if ok and type(info) == "table" and info.spellID and not (issecretvalue and issecretvalue(info.spellID)) then
		if InSpellBook(info.spellID) then
			local now = info.name
			if type(now) == "string" and not (issecretvalue and issecretvalue(now)) and now ~= "" and now ~= name then
				renamed[name] = now
				local own = IdsFor(name)
				for i = own and #own or 0, 1, -1 do
					if KnownId(own[i]) then
						return own[i]
					end
				end
			end
			return info.spellID
		end
	end
	-- 2. By id: every other client. Highest rank the character knows.
	local ids = IdsFor(name)
	if ids then
		for i = #ids, 1, -1 do
			local id = ids[i]
			if KnownId(id) and InSpellBook(id) then
				return id
			end
		end
	end
	return nil
end
-- The other modules (trainer, Do this now, quest hints, smart buff) keep the plain spellbook answer: the talent gate above
-- is only for which spell a key casts (24 Nov 2026), so nothing else changes behaviour.
ns.ForeverKnownSpell = KnownRaw
ns.ForeverBlockRenamed = renamed

--- The name THIS client uses for a spell id (falls back to the English table name).
local function ClientName(id, english)
	if renamed[english] then
		return english -- this client found the spell by this very name (KnownRaw above)
	end
	if C_Spell and C_Spell.GetSpellName then
		local ok, nm = pcall(C_Spell.GetSpellName, id)
		if ok and type(nm) == "string" and nm ~= "" and not (issecretvalue and issecretvalue(nm)) then
			return nm
		end
	end
	return english
end

--- The first spell of a name (or list of names) this character has: the CLIENT's name for it (what /cast needs), its id.
local function First(v)
	if type(v) == "table" then
		for i, name in ipairs(v) do
			local id = Known(name)
			if id then
				-- 4th value (24 Nov 2026): the place in the list; > 1 = a fallback (e.g. Immolate on the Warlock's 3).
				return ClientName(id, name), id, name, i
			end
		end
		return nil
	end
	if v then
		local id = Known(v)
		if id then
			return ClientName(id, v), id, v
		end
	end
	return nil
end

--------------------------------------------------------------------------------
-- Mouseover (Rob, 9 Nov 2026: the macro plan, step 4 — "Gaan we door zolang je kan"). OFF by default; players choose
-- (/mh mouseover on|off). On: a spell from these lists gets "[@mouseover,help,nodead]" (friendly spells) or
-- "[@mouseover,harm,nodead]" (spells on an enemy) in front of its normal clause, so it lands on the unit under the mouse
-- and otherwise works as before. GEMETEN that Forever has [@mouseover] in macros: forum macros 2-5 Nov 2026
-- (docs/forever/FOREVER_MACROS_2026-11-09_A.md §1). English names, as in the class tables.
--------------------------------------------------------------------------------
local MO_HELP = {}
for _, n in ipairs({
	-- Druid
	"Healing Touch", "Regrowth", "Rejuvenation", "Swiftmend", "Innervate", "Remove Curse", "Abolish Poison",
	"Cure Poison", "Thorns", "Mark of the Wild", "Gift of the Wild",
	-- Priest
	"Lesser Heal", "Heal", "Greater Heal", "Flash Heal", "Renew", "Power Word: Shield", "Cure Disease",
	"Abolish Disease", "Power Word: Fortitude", "Prayer of Fortitude",
	-- Paladin
	"Holy Light", "Flash of Light", "Lay on Hands", "Cleanse", "Purify", "Blessing of Protection",
	"Blessing of Freedom",
	-- 16 Nov 2026 (Rob via sparring: "zet de andere ook maar op de lijst"; he buffs passers-by): the blessings for
	-- someone else, as far as they are in ns.FOREVER_SPELL_IDS (GEMETEN: Might, Kings, Wisdom, Sacrifice + the three
	-- Greater ones; Salvation/Light/Sanctuary are not in that list, so not here).
	"Blessing of Might", "Blessing of Kings", "Blessing of Wisdom", "Blessing of Sacrifice",
	"Greater Blessing of Might", "Greater Blessing of Kings", "Greater Blessing of Wisdom",
	-- Shaman
	"Healing Wave", "Lesser Healing Wave", "Chain Heal",
	-- Mage (Arcane Brilliance: same day, same reason)
	"Arcane Intellect", "Arcane Brilliance", "Remove Lesser Curse",
}) do
	MO_HELP[n] = true
end
local MO_HARM = {}
for _, n in ipairs({
	"Entangling Roots", "Hibernate", "Faerie Fire", "Polymorph", "Counterspell", "Fear", "Banish",
	"Shackle Undead", "Hunter's Mark", "Earth Shock", "Purge",
	-- 25 Nov 2026 (Rob via Sparring: "We hebben dingen als Taunt en Growl. Ik zou graag ook een macro van willen hebben
	-- voor een mouse over." -> on the proposal "ja graag"): the single-target taunts of the nine block tables (Druid F,
	-- Warrior F, Hunter F / Ctrl-E "taunt: Distracting Shot"). Not the group taunts (Challenging Roar/Shout).
	"Growl", "Taunt", "Mocking Blow", "Distracting Shot",
}) do
	MO_HARM[n] = true
end

local moSuppressed = false -- set while a key that grew past the 255-character limit is rebuilt without mouseover
local function MouseoverOn()
	return not moSuppressed and ns.db and ns.db.foreverMouseover == true
end

--- 27 Nov 2026: the form guard (see BodyRaw), on unless the player switched it off.
local function FormGuardOn()
	return not (ns.db and ns.db.foreverFormGuard == false)
end
function ns.IsForeverFormGuardOn()
	return FormGuardOn()
end

--- 27 Nov 2026: the Rogue's Stealth guard (keys with def.guard), on unless switched off.
local function StealthGuardOn()
	return not (ns.db and ns.db.foreverStealthGuard == false)
end
function ns.IsForeverStealthGuardOn()
	return StealthGuardOn()
end

--- Put the mouseover part in front of a clause's condition ("" or "[x] "). english = the table name of the spell.
local function WithMouseover(cond, english)
	if not (english and MouseoverOn()) then
		return cond
	end
	local kind = (MO_HELP[english] and "help") or (MO_HARM[english] and "harm") or nil
	if not kind then
		return cond
	end
	local inner = cond:match("^%[(.-)%]%s*$")
	if inner and inner ~= "" then
		return ("[@mouseover,%s,nodead,%s][%s] "):format(kind, inner, inner)
	end
	return ("[@mouseover,%s,nodead][] "):format(kind)
end

--- 28 Dec 2026 (Rob on Mark of the Wild: "automatisch de goede rank"; on these keys: Sparring 28-12's advice after his
--- "too low" with Shift-Z): the buffs of ns.ForeverRankBuffs() name a LOWER rank for the friend under the mouse when your
--- highest is too high for him ("[@mouseover,help,nodead] Thorns(Rank 2); Thorns"). Only that clause: your target and you
--- keep the highest rank. Written by RankRefresh below, out of a fight. rankOn: only while a macro is really written, so
--- the other readers of a key's text (How you play, the key list) never see a rank.
local rankLow = {} -- English name -> "Thorns(Rank 2)" for the friend under the mouse now; empty = your highest
local rankOn, rankSuppressed = false, false
local rankNoRoom = {} -- key -> true: the lower rank did not fit in 255
local function LowRank(english)
	return rankOn and not rankSuppressed and english and MO_HELP[english] and MouseoverOn() and rankLow[english] or nil
end

--- One /cast clause: condition + spell, with the mouseover part, and the lower rank in that part when there is one.
local function MouseClause(cond, english, spell)
	local low = LowRank(english)
	if not low then
		return WithMouseover(cond, english) .. spell
	end
	local inner = cond:match("^%[(.-)%]%s*$")
	if inner and inner ~= "" then
		return ("[@mouseover,help,nodead,%s] %s; [%s] %s"):format(inner, low, inner, spell)
	end
	return ("[@mouseover,help,nodead] %s; %s"):format(low, spell)
end

--- 24 Nov 2026 (Rob's Warlock: Immolate on 3 as the fallback, and still "New for your key block: Immolate -> Shift 2";
--- Rob: "Waarom krijg ik deze, terwijl die ook al op 3 gezet wordt?"). A spell that a key holds as a FALLBACK (a later
--- entry of its list, because the first is not learned yet) is not put on its own key too. Once the real one is learned
--- (Agony), the fallback key takes that and the spell goes back to its own key. Which spells are held this way, per key.
local heldCache = { stamp = nil, cls = nil, map = nil }
local FALLBACK_FIELDS = { "all", "base" }
local function FallbackHeld(cls)
	local now = GetTime and GetTime() or nil
	if now and heldCache.stamp == now and heldCache.cls == cls then
		return heldCache.map
	end
	local held = {}
	for key, def in pairs(cls and cls.keys or {}) do
		local fields = {}
		for _, f in ipairs(FALLBACK_FIELDS) do
			fields[#fields + 1] = f
		end
		for _, st in ipairs(cls.states or {}) do
			fields[#fields + 1] = st.name
		end
		for _, f in ipairs(fields) do
			local v = def[f]
			if type(v) == "table" then
				local _, _, en, idx = First(v)
				if en and idx and idx > 1 then
					held[en] = key
				end
			end
		end
	end
	-- 28 Nov 2026 (the key swap, step b): a key whose first known spell is held by ANOTHER key takes the next known one
	-- of its list (FirstFor below), and that one is then held by this key too, so it does not show up twice. The
	-- Rogue's 3 = { Sinister Strike, Shank }: without Mutilate/Hemorrhage, Sinister Strike stays on 1, so 3 is Shank
	-- (and Shift-3 stays empty, as before); with the talent, 3 is Sinister Strike and Shank is back on Shift-3.
	for key, def in pairs(cls and cls.keys or {}) do
		for _, f in ipairs(FALLBACK_FIELDS) do
			local v = def[f]
			if type(v) == "table" then
				local skipped = false
				for i, n in ipairs(v) do
					if Known(n) then
						if held[n] and held[n] ~= key then
							skipped = true
						else
							if skipped and i > 1 and not held[n] then
								held[n] = key
							end
							break
						end
					end
				end
			end
		end
	end
	heldCache.stamp, heldCache.cls, heldCache.map = now, cls, held
	return held
end
ns.ForeverBlockFallbackHeld = function()
	return FallbackHeld((ClassTable()))
end

--- First() for one key: skips a spell another key holds as its fallback (unless it is this key's own fallback).
local function FirstFor(cls, key, v)
	-- 28 Nov 2026: a list skips a spell that another key holds, and goes on with the next known one (see FallbackHeld).
	if type(v) == "table" then
		local held = FallbackHeld(cls)
		for i, n in ipairs(v) do
			local id = Known(n)
			if id and not (held[n] and held[n] ~= key) then
				return ClientName(id, n), id, n, i
			end
		end
		return nil
	end
	local name, id, en, idx = First(v)
	if en and not (idx and idx > 1) then
		local holder = FallbackHeld(cls)[en]
		if holder and holder ~= key then
			return nil
		end
	end
	return name, id, en, idx
end

--------------------------------------------------------------------------------
-- 4 Dec 2026 (Rob via Sparring 04-12: "Net was ik in B-form en ik was aan het vechten. Ik drukte op C en gelijk weer op C
-- en ik kwam terug in cat-form." → option "A": C goes back to the form you stood in before the first C, also after a
-- form change IN a fight; "En de veilige knop bouwen"). The fight part of the Druid's C now lives in a hidden secure
-- button "MHDruidHeal"; the macro says "/click [combat,…] MHDruidHeal". A secure state header watches the form
-- ("[bonusbar:3] bear; [bonusbar:1/2] cat; none") and, IN a fight too, puts the castsequence of THAT form in the
-- button's macrotext (a secure snippet may set attributes in combat; EditMacro may not). "none" (you left the form for
-- the Rejuvenation) keeps the last line, so the second C goes back to the form you left.
-- 🔑 useOnKeyDown = false. GEMETEN in Blizzard's Forever SecureTemplates.lua (Gethe/wow-ui-source, branch forever,
-- read 4 Dec 2026): SecureActionButton_OnClick acts on a DOWN-click when useOnKeyDown (the attribute; nil = the CVar
-- ActionButtonUseKeyDown) is true, on an UP-click when it is false. Rob's /mh blesstip (21 Nov) showed the /click
-- arrive as "up" with that CVar on 1 and nothing cast — AFGELEID: that is why the Smart Bless /click road did nothing.
-- With the attribute false the up-click acts.
-- NOT measured in Forever: that /click takes [conditions] (retail's does), and that a castsequence in a button's
-- macrotext keeps its place between presses. Rob's fight test settles both; /mh healbtn shows what the button holds.
-- Edge (AFGELEID): a castsequence keeps its place per line until the fight ends. C in Bear (Rejuvenation), then Cat by
-- hand, then Bear by hand in the same fight: the Bear line is still on its 2nd step, so one C casts Bear Form ("!":
-- you stay in it) instead of Rejuvenation.
-- No button (no state driver in the client, or a first fight before it was built) = the castsequence stays in the macro.
-- 🔴 Same day, Rob's test of e8960db (via Sparring 04-12): "in beide gevallen kreeg ik geen rejuvenation of wat dan
-- ook". GEMETEN in his /mh healbtn: the driver saw Bear, the click arrived ("clicks 2 … LeftButton up", line
-- "/castsequence [@player] reset=combat Rejuvenation, !Bear Form"), also out of a fight through a plain
-- "/click MHDruidHeal" macro — and nothing was cast. So a type="macro" button's macrotext does nothing in Forever
-- (WHY is not known; AFGELEID that the Smart Bless button failed for this reason too). Now the button is type="spell",
-- the kind that does work in Forever (GEMETEN: the Ctrl+Shift Disenchant overlay, ForeverDisenchant.lua, Rob ✅).
-- The header sets its spell, in a fight too: in Bear or Cat Form → Rejuvenation (unit player; Forever leaves the form
-- for you, Rob GEMETEN 30 Nov with /cast). No castsequence any more, so the edge above is gone.
-- Same evening, Rob (via Sparring 04-12) said no to "out of a form → C puts you in your form": "Hoe weet hij nou of ik
-- nou in beer vorm wil of dat ik wil in kat vorm? En wie weet wil ik C gewoon gebruiken om mezelf te healen." His rule:
-- C in Bear/Cat = Rejuvenation (out of the form); the C right after = back into THAT form; out of a form otherwise =
-- just Rejuvenation. Built with a click wrap (SecureHandlerWrapScript, below) that notes the form a C was pressed in.
-- Rob tested 9ca48cb: "Ja, alles is goed." One change (his "Ja, dat klopt." to Sparring's summary): out of a form C stays
-- the key's own spell, Healing Touch, in a fight too ("anders hebben we de C niet als we tussendoor willen";
-- Rejuvenation has its own key, F4). Header attribute "mhbase".
--------------------------------------------------------------------------------
local HEAL_BTN = "MHDruidHeal"
local HEAL_FORMS = { bear = { "Dire Bear Form", "Bear Form" }, cat = { "Cat Form" } }
local healBtn, healHdr, healBtnWhy = nil, nil, "not built yet (only for a Druid whose C goes back into a form)"
local healClicks, healLastClick = 0, "never this session"

--- The client's name of the form spell you know for "bear" / "cat", or nil.
local function HealForm(form)
	return HEAL_FORMS[form] and First(HEAL_FORMS[form]) or nil
end

--- Build the button once and give it its lines (out of combat). Its name when /click can use it, else nil.
local function HealButton(hName, baseName)
	if not (CreateFrame and RegisterStateDriver and SecureHandlerWrapScript and UIParent) then
		healBtnWhy = "no secure state driver in this client: the castsequence stays in the macro"
		return nil
	end
	if InCombatLockdown and InCombatLockdown() then
		healBtnWhy = healBtn and "in combat: the button keeps its lines" or "in combat before it was built"
		return healBtn and HEAL_BTN or nil
	end
	if not healBtn then
		local okB, b = pcall(CreateFrame, "Button", HEAL_BTN, UIParent, "SecureActionButtonTemplate")
		local okH, h = pcall(CreateFrame, "Frame", nil, UIParent, "SecureHandlerStateTemplate")
		if not (okB and b and okH and h) then
			healBtnWhy = "CreateFrame failed: " .. tostring(okB and h or b)
			return nil
		end
		b:SetSize(1, 1)
		b:SetPoint("TOPLEFT", UIParent, "TOPLEFT", -50, 50) -- off screen: only the macro clicks it
		b:RegisterForClicks("AnyUp", "AnyDown")
		b:SetAttribute("type", "spell")
		b:SetAttribute("unit", "player")
		b:SetAttribute("useOnKeyDown", false) -- see above: /click sends an up-click
		-- a click counter for /mh healbtn (a post-hook; it changes nothing about the secure click itself)
		b:HookScript("OnClick", function(self, button, down)
			healClicks = healClicks + 1
			local ok, sp = pcall(self.GetAttribute, self, "spell")
			healLastClick = ("%s, %s %s, spell: %s"):format(date and date("%H:%M:%S") or "?", tostring(button),
				down and "down" or "up", (ok and tostring(sp)) or "none")
		end)
		h:SetFrameRef("btn", b)
		-- in a form: the heal. Out of one: back into the form ONLY when the last C was pressed in that form (the
		-- button's "mhpending", set by the click wrap below); else the heal again.
		h:SetAttribute("_onstate-mhform", [[
			local b = self:GetFrameRef("btn")
			b:SetAttribute("mhstate", newstate)
			local want = self:GetAttribute("mhheal")
			if newstate == "bear" or newstate == "cat" then
				b:SetAttribute("mhpending", nil)
			else
				local back = b:GetAttribute("mhpending")
				want = back and self:GetAttribute("mhform-" .. back) or self:GetAttribute("mhbase") or want
			end
			if want and b:GetAttribute("spell") ~= want then
				b:SetAttribute("spell", want)
			end
		]])
		-- before every click (GEMETEN in Forever's SecureHandlers.lua: SecureHandlerWrapScript runs the pre-snippet in
		-- the header's restricted environment, in combat too for a protected frame, before the button acts): a C
		-- pressed IN Bear or Cat Form remembers that form; a C pressed out of a form forgets it.
		local okW, errW = pcall(SecureHandlerWrapScript, b, "OnClick", h, [[
			local st = self:GetAttribute("mhstate")
			if st == "bear" or st == "cat" then
				self:SetAttribute("mhpending", st)
			else
				self:SetAttribute("mhpending", nil)
			end
		]])
		if not okW then
			healBtnWhy = "SecureHandlerWrapScript failed: " .. tostring(errW)
			return nil
		end
		healBtn, healHdr = b, h -- the driver is registered below, once the header holds its spells
	end
	local forms = { bear = HealForm("bear"), cat = HealForm("cat") }
	healHdr:SetAttribute("mhheal", hName)
	healHdr:SetAttribute("mhbase", baseName or hName) -- out of a form: the key's own spell (Healing Touch)
	healHdr:SetAttribute("mhform-bear", forms.bear)
	healHdr:SetAttribute("mhform-cat", forms.cat)
	if not healHdr.mhDriven then
		RegisterStateDriver(healHdr, "mhform", "[bonusbar:3] bear; [bonusbar:1/2] cat; none")
		healHdr.mhDriven = true
	end
	if not (forms.bear or forms.cat) then
		healBtnWhy = "no form spell (you know neither Bear Form nor Cat Form)"
		return nil
	end
	-- out of a fight: a fight starts as the key's own spell (Healing Touch), or the heal in a form, unless the last C
	-- was pressed in a form and you are out of it now
	local st = healHdr:GetAttribute("state-mhform")
	healBtn:SetAttribute("mhstate", st)
	local pend = healBtn:GetAttribute("mhpending")
	if st == "bear" or st == "cat" or not (pend and forms[pend]) then
		healBtn:SetAttribute("mhpending", nil)
		pend = nil
	end
	local want = pend and forms[pend] or ((st == "bear" or st == "cat") and hName) or baseName or hName
	if healBtn:GetAttribute("spell") ~= want then
		healBtn:SetAttribute("spell", want)
	end
	healBtnWhy = "ready (set out of combat " .. (date and date("%H:%M:%S") or "") .. ")"
	return HEAL_BTN
end

--- /mh healbtn: what the Druid's C button holds (CLAUDE.md: a module that can be silent needs a way to see it).
function ns.ForeverHealButtonReport()
	local out = {}
	local function A(f, k)
		if not f then
			return "-"
		end
		local ok, v = pcall(f.GetAttribute, f, k)
		return ok and tostring(v) or "?"
	end
	out[#out + 1] = "C button " .. HEAL_BTN .. ": " .. (healBtn and "built" or "not built") .. " — " .. healBtnWhy
	out[#out + 1] = "form now (driver): " .. A(healHdr, "state-mhform") .. "; last C was pressed in: "
		.. A(healBtn, "mhpending") .. "; useOnKeyDown: " .. A(healBtn, "useOnKeyDown")
	out[#out + 1] = "next press casts: " .. A(healBtn, "spell") .. " (type " .. A(healBtn, "type") .. ", unit "
		.. A(healBtn, "unit") .. ")"
	out[#out + 1] = "in a form: " .. A(healHdr, "mhheal") .. " | out of one: " .. A(healHdr, "mhbase") .. " | bear: " .. A(healHdr, "mhform-bear") .. " | cat: "
		.. A(healHdr, "mhform-cat")
	out[#out + 1] = ("clicks this session: %d; last: %s"):format(healClicks, healLastClick)
	return out
end

--------------------------------------------------------------------------------
-- 23 Dec 2026 (Rob via Sparring 21-12: "daar hebben we Mark of the Wild en Thorns, die wij op mensen kunnen geven als ze
-- langslopen ... Maar dat werkt natuurlijk niet als ik in beer vorm ben, of in kat vorm ben, of in travel vorm ben ... En
-- het liefst ook weer terug in de vorm waar ik uitkom."): the buff keys (def.formBuff), only with mouseover on.
--   /click MHBuff                       remembers the form, or goes back into it, or casts the key's own spell
--   /cancelform [<friend under mouse>]  out of the animal form, not in a fight
--   /stopmacro [bonusbar:1/2/3]         still a bear or cat (a fight): nothing, the form guard of 27 Nov
--   /cast [@mouseover,help,nodead] ...  the buff
-- GEMETEN: buffs and forms all have a 1.5 s global cooldown (DB2 71619 StartRecoveryTime of 1126, 467, 21849, 5487, 9634,
-- 768, 783, 1066), so one press cannot do both; the NEXT press without a friend under the mouse goes back. After
-- /cancelform the same press sees no form any more and its /cast works (Rob, 30 Nov). /cancelform, /stopmacro and /click
-- take [conditions], and the pre-click snippet runs before the button acts (Blizzard's Forever SlashCommands.lua and
-- SecureHandlers.lua, read 23 Dec 2026). Why the buff did not leave Travel Form by itself is not known (its form flags
-- are the same as the bear's, DB2); the /cancelform makes that question moot. Moonkin and Tree Form may cast these buffs
-- (DB2 SpellShapeshift), so only animal forms are left; their numbers on the form bar come from the client.
-- The button casts by type="spell" (macrotext does nothing in Forever, see MHDruidHeal). One button for both keys, so
-- Shift-X on someone, Shift-Z on them, then either key goes back. Memory: gone when any form is on, or after 20 s.
-- 28 Dec 2026 (Rob: "mijn buff die ik gebruikte met mijn druid brengt me niet meer terug in de vorm"): MH Smart Buff uses
-- the same button and the same memory, as MiddleButton, with a rule of its own ("mhrule-MiddleButton"): a targeted friend
-- counts too, but going back wins from him (Sparring's advice); and it has no own spell, so it never buffs yourself.
--------------------------------------------------------------------------------
local BUFF_BTN = "MHBuff"
local BUFF_KEEP = 20 -- seconds the form stays remembered (out of a fight; after a fight it goes at once when too old)
local ANIMAL = { [768] = true, [5487] = true, [9634] = true, [783] = true, [1066] = true } -- Cat, Bear, Dire Bear, Travel, Aquatic
local buffBtn, buffHdr, buffBtnWhy = nil, nil, "not built yet (only for a Druid with an animal form and mouseover on)"
local buffClicks, buffLastClick, buffAt = 0, "never this session", nil

--- The animal forms on your form bar. @return a short macro condition for "in one of them", the exact one ("form:1/3"),
--- { [number] = client name }; nil when there is none (or the client cannot say).
local function AnimalForms()
	if not (GetNumShapeshiftForms and GetShapeshiftFormInfo) then
		return nil
	end
	local okN, n = pcall(GetNumShapeshiftForms)
	local list, names, other = {}, {}, false
	for i = 1, (okN and tonumber(n)) or 0 do
		local ok, _, _, _, sid = pcall(GetShapeshiftFormInfo, i)
		if ok and sid and ANIMAL[sid] then
			list[#list + 1] = i
			names[i] = ClientName(sid)
		else
			other = true
		end
	end
	if #list == 0 then
		return nil
	end
	local exact = "form:" .. table.concat(list, "/")
	return other and exact or "form", exact, names
end
ns.ForeverAnimalForms = AnimalForms -- also ForeverMacros.lua (Wild Buffs) and ForeverSmartBuff.lua

local function BuffForget()
	if buffBtn and buffAt and not (InCombatLockdown and InCombatLockdown()) and GetTime() - buffAt >= BUFF_KEEP - 0.5 then
		buffAt = nil
		buffBtn:SetAttribute("mhpending", nil)
	end
end

--- Build the button once and give this key its own spell (out of a fight). Its name when /click can use it, else nil.
--- ownRule = a rule for this mouse button only (MH Smart Buff); nil = the rule of the block's keys.
local function BuffButton(mouse, base, exact, names, ownRule)
	if not (CreateFrame and RegisterStateDriver and SecureHandlerWrapScript and UIParent) then
		buffBtnWhy = "no secure state driver in this client: no way back into the form"
		return nil
	end
	if InCombatLockdown and InCombatLockdown() then
		return buffBtn and BUFF_BTN or nil -- it keeps what it holds
	end
	if not buffBtn then
		local okB, b = pcall(CreateFrame, "Button", BUFF_BTN, UIParent, "SecureActionButtonTemplate")
		local okH, h = pcall(CreateFrame, "Frame", nil, UIParent, "SecureHandlerStateTemplate")
		if not (okB and b and okH and h) then
			buffBtnWhy = "CreateFrame failed: " .. tostring(okB and h or b)
			return nil
		end
		b:SetSize(1, 1)
		b:SetPoint("TOPLEFT", UIParent, "TOPLEFT", -50, 50) -- off screen: only the macro clicks it
		b:RegisterForClicks("AnyUp", "AnyDown")
		b:SetAttribute("type", "spell") -- no unit: your target, else you, as a plain /cast
		b:SetAttribute("useOnKeyDown", false) -- /click sends an up-click (see MHDruidHeal)
		b:HookScript("OnClick", function(self, button)
			buffClicks = buffClicks + 1
			local function A(k)
				local ok, v = pcall(self.GetAttribute, self, k)
				return ok and v or nil
			end
			buffLastClick = ("%s, %s: %s, the button cast: %s"):format(date and date("%H:%M:%S") or "?",
				button == "RightButton" and "Shift-Z" or button == "MiddleButton" and "MH Smart Buff" or "Shift-X", tostring(A("mhlast")), tostring(A("spell") or "nothing"))
			if A("mhlast") == "out" then
				buffAt = GetTime()
				if C_Timer and C_Timer.After then
					C_Timer.After(BUFF_KEEP, BuffForget)
				end
			end
			if button == "MiddleButton" and ns.ForeverSmartBuffClicked then
				ns.ForeverSmartBuffClicked(A("mhlast"))
			end
		end)
		h:SetFrameRef("btn", b)
		-- any form is on (your own key, or the way back worked): forget
		h:SetAttribute("_onstate-mhform", [[
			if newstate == "in" then
				self:GetFrameRef("btn"):SetAttribute("mhpending", nil)
			end
		]])
		-- out = a friend under the mouse, in an animal form: remember it, cast nothing (the macro leaves it and buffs)
		-- keep = a friend, no animal form (or a fight): cast nothing here, the macro buffs
		-- back = nobody, no form, no fight: into the remembered form; none remembered = the key's own spell
		local okW, errW = pcall(SecureHandlerWrapScript, b, "OnClick", h, [[
			local s = SecureCmdOptionParse(self:GetAttribute("mhrule-" .. button) or self:GetAttribute("mhrule") or "")
			local want
			if s == "out" then
				self:SetAttribute("mhpending", GetShapeshiftForm())
			elseif s ~= "keep" then
				local p = s == "back" and self:GetAttribute("mhpending")
				want = p and self:GetAttribute("mhform-" .. p)
				if want then
					s = "back into the form"
				else
					s = "own spell"
					want = SecureCmdOptionParse(self:GetAttribute("mhbase-" .. button) or "")
				end
			end
			if want == "" then
				want = nil
			end
			self:SetAttribute("mhlast", s)
			self:SetAttribute("spell", want)
		]])
		if not okW then
			buffBtnWhy = "SecureHandlerWrapScript failed: " .. tostring(errW)
			return nil
		end
		RegisterStateDriver(h, "mhform", "[form] in; out")
		buffBtn, buffHdr = b, h
	end
	local rule = ownRule or "[nocombat,@mouseover,help,nodead," .. exact .. "] out; [@mouseover,help,nodead] keep; [nocombat,noform] back; none"
	local ruleAt = ownRule and "mhrule-" .. mouse or "mhrule"
	if buffBtn:GetAttribute(ruleAt) ~= rule then
		if buffBtn:GetAttribute("mhexact") ~= exact then
			buffBtn:SetAttribute("mhpending", nil) -- a new form moved the numbers
		end
		buffBtn:SetAttribute(ruleAt, rule)
	end
	buffBtn:SetAttribute("mhexact", exact)
	for i = 1, 10 do
		buffBtn:SetAttribute("mhform-" .. i, names[i])
	end
	buffBtn:SetAttribute("mhbase-" .. mouse, base)
	buffBtnWhy = "ready"
	return BUFF_BTN
end

--- For MH Smart Buff (Druid): "MHBuff MiddleButton" when /click can use it, else nil. Works without the key block and with
--- mouseover off. First a friend under the mouse, then the way back, then a targeted friend (28 Dec 2026).
function ns.ForeverSmartBuffButton()
	local _, exact, names = AnimalForms()
	if not exact then
		return nil
	end
	local mo, tg = "@mouseover,help,nodead", "help,nodead"
	local btn = BuffButton("MiddleButton", nil, exact, names, ("[nocombat,%s,%s] out; [%s] keep; [nocombat,noform] back; "
		.. "[nocombat,%s,%s] out; none"):format(mo, exact, mo, tg, exact))
	return btn and btn .. " MiddleButton" or nil
end

--- For /mh smartbuff: the state of the way back.
function ns.ForeverSmartBuffBackReport()
	local ok, p = pcall(function()
		return buffBtn and buffBtn:GetAttribute("mhpending")
	end)
	local _, _, names = AnimalForms()
	return ("%s; remembered form: %s; clicks this session: %d; last: %s"):format(buffBtnWhy,
		ok and p and (tostring(names and names[p]) .. " (" .. p .. ")") or "none", buffClicks, buffLastClick)
end

local ev20 = CreateFrame("Frame")
ev20:RegisterEvent("PLAYER_REGEN_ENABLED")
ev20:SetScript("OnEvent", BuffForget)

local MACRO_MAX = 255
local formBuffWhy = {} -- key -> why its macro is what it is (/mh formbuff)

--- The macro of a buff key that works from an animal form, or nil = the key's normal macro.
local function FormBuffBody(cls, key, def)
	if not MouseoverOn() then
		formBuffWhy[key] = "mouseover is off: the normal macro"
		return nil
	end
	local short, exact, names = AnimalForms()
	if not short then
		formBuffWhy[key] = "no animal form on your form bar: the normal macro"
		return nil
	end
	local a, aId, b, bId, bEn, cond
	if def.pair then
		a, aId = First(def.pair.first)
		b, bId, bEn = First(def.pair.second)
		cond = def.pair.cond:match("^%[(.-)%]")
	else
		b, bId, bEn = FirstFor(cls, key, def.base)
	end
	if not (a or b) then
		return nil
	end
	if not b then
		b, bId, bEn, a, aId = a, aId, nil, nil, nil
	end
	local low = LowRank(bEn) -- 28 Dec 2026: a lower rank for the friend under the mouse; the button keeps the highest
	local guard = cls.formGuard and not def.open and FormGuardOn() and cls.baseGuard and cls.baseGuard:match("^%[no(.-)%]$")
	local function lines(btn, lowName)
		local mo = "@mouseover,help,nodead"
		local rest = btn and "" or "[]"
		local t = {}
		if a then
			t[1] = "[" .. mo .. "," .. cond .. "]" .. (btn and "" or "[" .. cond .. "]") .. " " .. a
		end
		if lowName then
			t[#t + 1] = "[" .. mo .. "] " .. lowName .. (btn and "" or "; " .. b)
		else
			t[#t + 1] = "[" .. mo .. "]" .. rest .. " " .. b
		end
		return (btn and "\n/click " .. btn .. (def.formBuff ~= "LeftButton" and " " .. def.formBuff or "") or "")
			.. "\n/cancelform [nocombat," .. mo .. "," .. short .. "]"
			.. (guard and "\n/stopmacro [" .. guard .. "]" or "") .. "\n/cast " .. table.concat(t, "; ")
	end
	local ng = guard and "no" .. guard or nil
	local base = (a and "[" .. (ng and ng .. "," or "") .. cond .. "] " .. a .. "; " or "") .. (ng and "[" .. ng .. "] " or "") .. b
	local ids = a and { aId, bId } or { bId }
	local btn = BuffButton(def.formBuff, base, exact, names)
	-- The lower rank may cost the [group] picture, never the way back into the form: no room = the highest rank, as before.
	for try = low and 1 or 2, btn and 2 or 0 do
		local cast = lines(btn, try == 1 and low or nil)
		for _, tip in ipairs({ a and "#showtooltip [" .. cond .. "] " .. a .. "; " .. b or "#showtooltip " .. b, "#showtooltip " .. b }) do
			if #tip + #cast <= MACRO_MAX then
				formBuffWhy[key] = "from an animal form, and back"
				rankNoRoom[key] = rankNoRoom[key] or (low and try == 2) or nil
				return tip .. cast, ids, ids[1]
			end
		end
	end
	local cast = "#showtooltip" .. lines(nil, low)
	if low and #cast > MACRO_MAX then
		cast = "#showtooltip" .. lines(nil)
		rankNoRoom[key] = true
	end
	if #cast <= MACRO_MAX then
		formBuffWhy[key] = "from an animal form, not back: " .. (btn and "too long for a macro (255)" or buffBtnWhy)
		return cast, ids, ids[1]
	end
	formBuffWhy[key] = "too long for a macro (255): the normal macro"
	return nil
end

local BodyRaw
--- The macro body for one key, the spell ids it uses, and the spell to show on the picture. nil when nothing is known.
--- A macro may hold 255 characters (GEMETEN: client string MACROFRAME_CHAR_LIMIT "%d/255", Forever 70862). When the
--- mouseover parts make a key longer than that, that key is built without them. (MACRO_MAX: above FormBuffBody)
-- 30 Nov 2026 (release check C1, Sparring: "behandel de grens als 255 BYTES"): #body in Lua counts BYTES, so a Russian
-- name (2 bytes a letter) counts double: safe whichever way the client counts. Still too long without mouseover (the
-- Druid's C with its castsequence: 295 bytes in ruRU, GEMETEN by the release check)? Then without the castsequence:
-- C then heals as before and you go back into your form with Ctrl-1/Ctrl-2. One chat line per key and session.
local seqSuppressed = false
-- 2 Dec 2026: the fallback picture (TipLine below) is the first thing to go when a macro would pass 255 bytes: it is
-- only a picture; mouseover and the castsequence do something.
local tipSuppressed = false
local shortSaid, lastDropped = {}, {}
local function Body(cls, key)
	local body, ids, show = BodyRaw(cls, key)
	local dropped
	if body and #body > MACRO_MAX and rankOn and next(rankLow) then
		-- 28 Dec 2026: first without the picture; still too long = without the lower rank, and then as always
		tipSuppressed = true
		body, ids, show = BodyRaw(cls, key)
		tipSuppressed = false
		if body and #body > MACRO_MAX then
			rankSuppressed = true
			body, ids, show = BodyRaw(cls, key)
			rankNoRoom[key] = true
		end
	end
	if body and #body > MACRO_MAX then
		tipSuppressed = true
		body, ids, show = BodyRaw(cls, key)
	end
	if body and #body > MACRO_MAX and MouseoverOn() then
		moSuppressed = true
		body, ids, show = BodyRaw(cls, key)
		moSuppressed = false
		dropped = "mouseover"
	end
	if body and #body > MACRO_MAX then
		seqSuppressed = true
		body, ids, show = BodyRaw(cls, key)
		seqSuppressed = false
		dropped = "sequence"
	end
	tipSuppressed, rankSuppressed = false, false
	-- release check 2 N4/N5: remembered here, said by ForeverEnsureMacro (only when a macro is really written), once per
	-- key AND kind
	lastDropped[key] = dropped
	return body, ids, show
end

--- 2 Dec 2026 (Rob via Sparring 02-12: "Ja, de Bouwchat mag de vraagtekens zo oplossen."): the first line of a block
--- macro. A bare "#showtooltip" shows the spell the /cast line would cast NOW; when no clause fits (a Druid key with no
--- Cat spell yet in Cat Form, a guarded caster spell in a form or in Stealth, a Warrior stance spell in another stance)
--- the button showed the macro's own "?" icon. With `tips` ("[cond] Spell" per clause, without mouseover or guard) and a
--- `fallback` (the key's everyday spell) the picture is that spell instead; pressing still does what the /cast says
--- (nothing, where the guard says so). AFGELEID: standard #showtooltip syntax with conditions; not measured in Forever.
local function TipLine(tips, fallback)
	if tipSuppressed or not fallback then
		return "#showtooltip"
	end
	local t = {}
	for _, x in ipairs(tips or {}) do
		t[#t + 1] = x
	end
	t[#t + 1] = fallback
	return "#showtooltip " .. table.concat(t, "; ")
end
local function SayShortened(key)
	local dropped = lastDropped[key]
	if dropped and not shortSaid[key .. ":" .. dropped] then
		shortSaid[key .. ":" .. dropped] = true
		print("|cff4fc3f7Midnight Helper|r: " .. ns:L(dropped == "sequence" and "FBLOCK_MACRO_SHORT_SEQ_FMT"
			or "FBLOCK_MACRO_SHORT_MO_FMT"):format((ns.KeyBlockKeyLabel and ns.KeyBlockKeyLabel(key)) or key))
	end
end

BodyRaw = function(cls, key)
	local def = cls and cls.keys and cls.keys[key]
	if not def then
		return nil
	end
	local ids, show = {}, nil
	-- cmd = { text = "/petattack", needs = spell(s), label = "Pet: Attack", icon = "..." }: a plain macro line instead of
	-- a /cast, only when the character knows a `needs` spell (Rob, 6 Nov 2026: "Doe maar" on keeping Ctrl-1/2/3 for the
	-- pet). Standard slash commands; AFGELEID that Forever keeps them.
	if def.cmd then
		local need, needId = First(def.cmd.needs)
		if not need then
			return nil
		end
		ids[1] = needId
		-- textFn (1 Dec 2026, the Warlock's healthstone key): a text built NOW from the client's name of the spell and
		-- your bags; rewritten when your bags change (ns.ForeverRefreshDynamicMacros).
		local text = def.cmd.textFn and def.cmd.textFn(need, needId) or def.cmd.text
		return text, ids, needId
	end
	-- bang = true: "/cast !Auto Shot" — a second press does not switch the spell off again (Hunter research,
	-- 6 Nov 2026: plain /cast toggles Auto Shot off). Standard macro syntax; AFGELEID that Forever keeps it.
	-- 28 Nov 2026: bang may also be a set of English names ({ ["Auto Shot"] = true }), for a key that holds Auto Shot
	-- only as its fallback (the Hunter's swap): "/cast Hunter's Mark", but "/cast !Auto Shot".
	local function use(name, id, en)
		ids[#ids + 1] = id
		show = show or id
		local bang = (def.bang == true or (type(def.bang) == "table" and en and def.bang[en])) and "!" or ""
		-- 29 Dec 2026: the /cast line keeps the name the game gave (Rob tested E in Bear Form with "Feral Charge (Cat)" in
		-- it: it works, "ik had het na de reload geprobeerd"). Only the picture line and MH's windows use the plain name.
		return bang .. (en and renamed[en] or name)
	end
	if def.formBuff then
		local body, bIds, bShow = FormBuffBody(cls, key, def)
		if body then
			return body, bIds, bShow
		end
	end
	if def.pair then
		-- 16 Nov 2026: the pair keys (paladin blessings: "[group] Greater …; normal …") get mouseover too; before, this
		-- branch never asked WithMouseover. "[@mouseover,help,nodead,group][group] Greater X; [@mouseover,help,nodead][] X".
		-- Body() still drops mouseover for a key that would pass 255 characters.
		local a, aId, aEn = First(def.pair.first)
		local b, bId, bEn = First(def.pair.second)
		local parts = {}
		-- 27 Nov 2026: the form guard reaches the pair keys too (Druid Ctrl-R Rebirth/Revive), merged into the condition.
		local g = cls.formGuard and not def.open and FormGuardOn() and cls.baseGuard and cls.baseGuard:match("^%[(.-)%]$")
		local function G(cond)
			if not g then
				return cond
			end
			local inner = cond:match("^%[(.-)%]%s*$")
			return inner and inner ~= "" and ("[" .. g .. "," .. inner .. "] ") or ("[" .. g .. "] ")
		end
		if a then
			parts[#parts + 1] = WithMouseover(G(b and (def.pair.cond .. " ") or ""), aEn) .. use(a, aId, aEn)
		end
		if b then
			parts[#parts + 1] = MouseClause(G(""), bEn, use(b, bId, bEn))
		end
		if #parts == 0 then
			return nil
		end
		-- 2 Dec 2026: guarded (a form) -> the picture still shows the pair's spell (TipLine)
		local tip = "#showtooltip"
		if g then
			tip = TipLine((a and b) and { def.pair.cond .. " " .. a } or nil, b or a)
		end
		return tip .. "\n/cast " .. table.concat(parts, "; "), ids, show
	end
	local allName, allId, allEn = FirstFor(cls, key, def.all)
	if allName then
		return "#showtooltip\n/cast " .. MouseClause("", allEn, use(allName, allId, allEn)), ids, show
	end
	-- 27 Nov 2026 (Rob: "als ik in beervorm ben, [ben ik] veel te snel geneigd om op 2 te drukken ... en dan ga ik uit
	-- beervorm" → "akkoord"): with cls.formGuard (the Druid), a caster spell gets the base guard ALWAYS, also before a
	-- form spell on that key is known, so in Bear or Cat the key does nothing instead of taking you out of the form
	-- (Forever's autoUnshift). GEMETEN that day: /cast without a matching condition does nothing (Blizzard Forever
	-- SlashCommands.lua). def.open keys (forms, Travel Form, Nature's Grasp) stay unguarded. Switch: the Keys tab.
	-- 27 Nov 2026 (Rob: "Ik volg uiteraard je advies."): def.guard = this one key gets the guard too (the Rogue's Evasion,
	-- Blade Flurry and Adrenaline Rush do nothing in Stealth instead of breaking it), with its own switch.
	local always = not def.open and ((cls.formGuard and FormGuardOn()) or (def.guard and StealthGuardOn()))
	local clauses, guarded = {}, always and true or false
	local tips, firstState = {}, nil -- 2 Dec 2026: the picture line (TipLine)
	for _, st in ipairs(cls.states or {}) do
		local name, id, en = FirstFor(cls, key, def[st.name])
		if name then
			tips[#tips + 1] = st.cond .. " " .. name
			firstState = firstState or name
			clauses[#clauses + 1] = WithMouseover(st.cond .. " ", en) .. use(name, id, en)
			if st.guards then
				guarded = true
			end
		end
	end
	-- 29 Nov 2026 (Rob via Sparring 29-11, option B: "En inderdaad, de healgroep op C, optie B."): def.formHeal = the
	-- Druid's heal key. In a form that has no spell of its own on this key (Cat; Bear until Frenzied Regeneration at 36 in
	-- 12 x 4), the key leaves the form and casts the heal on yourself.
	-- 🔴 30 Nov 2026, FIXED (in 5.13.0): this first put "/cancelform [bonusbar:…]" before the /cast, assuming the next line
	-- still saw the form. Rob's test: it did not — C cast Healing Touch ("dat duurt te lang midden in een gevecht"); MEASURED
	-- by him: "/cancelform" then "/run print(GetBonusBarOffset(), GetShapeshiftForm())" in one press prints "0 0". His
	-- second test (via Sparring, "ja dat werkt"): a plain "/cast [@player] Rejuvenation" in Bear Form leaves the form AND
	-- casts it in one press (Forever unshifts for you). So now only "[bonusbar:3,@player] Rejuvenation", no /cancelform.
	local hName, left, own = nil, {}, {}
	if def.formHeal then
		local hId, hEn
		hName, hId, hEn = First(def.formHeal)
		if hName then
			-- 30 Nov 2026 (release check A3): the forms the heal leaves go into ONE clause when they are all bonus bars
			-- ("[bonusbar:1/2/3,@player] Rejuvenation"), not one per form: with the castsequence and mouseover the macro was
			-- 269 characters (limit 255) and Body dropped mouseover for the whole key.
			local inners, bars, allBars = {}, {}, true
			for _, st in ipairs(cls.states or {}) do
				local inner = st.guards and st.cond:match("^%[(.-)%]$")
				if inner and not FirstFor(cls, key, def[st.name]) then
					inners[#inners + 1] = inner
					local b = inner:match("^bonusbar:([%d/]+)$")
					if b then
						for n in b:gmatch("%d+") do
							bars[#bars + 1] = tonumber(n)
						end
					else
						allBars = false
					end
					left[st.name] = true
					guarded = true
				elseif inner then
					own[#own + 1] = st
				end
			end
			if #inners > 1 and allBars then
				table.sort(bars)
				local s = {}
				for _, n in ipairs(bars) do
					s[#s + 1] = tostring(n)
				end
				clauses[#clauses + 1] = "[bonusbar:" .. table.concat(s, "/") .. ",@player] " .. use(hName, hId, hEn)
			else
				for _, inner in ipairs(inners) do
					clauses[#clauses + 1] = "[" .. inner .. ",@player] " .. use(hName, hId, hEn)
				end
			end
		end
	end
	-- 15 Dec 2026 (Rob via Sparring 15-12: "als ik in katvorm ben en ik wil mezelf even snel dispellen, dan moet ik eerst
	-- uit katvorm gaan ... kunnen we dat beter maken ?"): def.formDispel = true -> in a guarded form that has no spell of
	-- its own on this key, the key casts the base dispel (Remove Curse, Abolish/Cure Poison) on a friend under the mouse,
	-- else your friendly target, else yourself. Forever leaves the form for you (Rob GEMETEN 30 Nov for Rejuvenation,
	-- see formHeal above; for dispels AFGELEID). One clause per target with all bars in it ("bonusbar:1/2/3"), the
	-- length rule of formHeal. No way back into the form here: that stays one press on the form key (GCD).
	if def.formDispel then
		local dName, dId, dEn = FirstFor(cls, key, def.base)
		if dName then
			local bars = {}
			for _, st in ipairs(cls.states or {}) do
				local inner = st.guards and st.cond:match("^%[(.-)%]$")
				local b = inner and inner:match("^bonusbar:([%d/]+)$")
				if b and not FirstFor(cls, key, def[st.name]) then
					for n in b:gmatch("%d+") do
						bars[#bars + 1] = tonumber(n)
					end
					guarded = true
				end
			end
			if #bars > 0 then
				table.sort(bars)
				local s = {}
				for _, n in ipairs(bars) do
					s[#s + 1] = tostring(n)
				end
				local bb = "bonusbar:" .. table.concat(s, "/")
				clauses[#clauses + 1] = "[" .. bb .. ",@mouseover,help,nodead] " .. use(dName, dId, dEn)
				clauses[#clauses + 1] = "[" .. bb .. ",help,nodead] " .. use(dName, dId, dEn)
				clauses[#clauses + 1] = "[" .. bb .. ",@player] " .. use(dName, dId, dEn)
			end
		end
	end
	local base, baseId, baseEn = FirstFor(cls, key, def.base)
	local baseOpen = false -- 2 Dec 2026: true = the base clause has no guard, so some clause always fits
	if base then
		-- 28 Nov 2026 (Fable check via Sparring 28-11): def.guardFree = spells on a guarded key that do NOT break Stealth,
		-- so they keep working in it. GEMETEN DB2 wowf 71139 SpellMisc Attributes_1 bit 0x20: Death Mark 1316709 has it,
		-- like Sprint 2983, Vanish 1856 and Cold Blood 14177; Adrenaline Rush 13750, Evasion and Blade Flurry do not.
		-- That 0x20 means "does not break Stealth" is AFGELEID (the server's flag names), matching those four.
		local free = def.guardFree and baseEn and def.guardFree[baseEn]
		local guard = (guarded and not def.open and not free and cls.baseGuard) and (cls.baseGuard .. " ") or ""
		clauses[#clauses + 1] = MouseClause(guard, baseEn, use(base, baseId, baseEn))
		baseOpen = (guard == "")
	end
	if #clauses == 0 then
		return nil
	end
	-- 2 Dec 2026: no clause that always fits (a guarded base, or only stance/form spells) -> a fallback picture: the
	-- everyday spell (base), else the first stance/form spell. Not on the Druid's heal key (formHeal: its picture would
	-- name Healing Touch where the press casts Rejuvenation).
	local tipLine = "#showtooltip"
	if not baseOpen and not def.formHeal then
		tipLine = TipLine(tips, base or firstState)
	end
	-- The base spell first on the picture: that is the button's everyday meaning.
	show = baseId or show
	-- 30 Nov 2026 (Rob via Sparring 30-11: "eerst B proberen" → his test of "/castsequence reset=combat Rejuvenation, Bear
	-- Form", 2 presses in Bear Form: "ja dit werkt :)"): for a Bear or Cat role, IN A FIGHT the heal key alternates —
	-- first press Rejuvenation (leaves the form), next press back into your role's form. Out of a fight, as before.
	-- "!" before the form: a press while already in it does not switch it off (AFGELEID, not measured in a castsequence).
	-- A form with its own spell on this key (the Bear's Frenzied Regeneration from 36 in 12 x 4) keeps that spell.
	-- Same day, later (Rob: "er moet eigenlijk niet één vaste regel zijn" → "Ja"): back into the animal form you were in
	-- last, out of a fight (ns.ForeverHealBackForm below); never in one yet since login = your role's form by level.
	local roleForm = hName and ns.ForeverHealBackForm and ns.ForeverHealBackForm()
	local FORM_OF = { bear = { "Dire Bear Form", "Bear Form" }, cat = { "Cat Form" } }
	local fName = not seqSuppressed and roleForm and left[roleForm] and FORM_OF[roleForm] and First(FORM_OF[roleForm])
	if fName then
		local cond, skipOwn = "combat", {}
		for _, st in ipairs(own) do
			local inner = st.cond:match("^%[(.-)%]$")
			cond = cond .. ",no" .. inner
			skipOwn[st.cond] = true
		end
		for i, c in ipairs(clauses) do
			local isOwn = false
			for sc in pairs(skipOwn) do
				if c:sub(1, #sc) == sc then
					isOwn = true
				end
			end
			if not isOwn then
				clauses[i] = c:gsub("%[", "[nocombat,")
			end
		end
		-- 4 Dec 2026 (option A, see HealButton above): the fight part through the secure button, which follows a form
		-- change in the fight too. No button = the castsequence in the macro, as before.
		local btn = HealButton(hName, base)
		if btn then
			-- 4 Dec 2026 evening (Rob via Sparring 04-12: "Maak hem eerst maar korter"): from 36 (Frenzied Regeneration)
			-- the macro with its picture line was 262 bytes (GEMETEN offline, enUS) and lost the picture line ("?" in a
			-- fight). The last clause "[nocombat,nobonusbar:1/2/3] <base>" drops its guard when the clauses before it
			-- already catch every guarded bar out of a fight: /cast takes the first clause that fits, so the guard can
			-- never matter there. Only clauses with nothing but nocombat, @player and bonusbar count as catching.
			local guardBars = {}
			for n in (cls.baseGuard or ""):gmatch("nobonusbar:([%d/]+)") do
				for d in n:gmatch("%d+") do
					guardBars[d] = true
				end
			end
			local caught = {}
			for i = 1, #clauses - 1 do
				local inner = clauses[i]:match("^%[(.-)%]")
				local plain = inner ~= nil
				local bars = {}
				for part in (inner or ""):gmatch("[^,]+") do
					local n = part:match("^bonusbar:([%d/]+)$")
					if n then
						for d in n:gmatch("%d+") do
							bars[#bars + 1] = d
						end
					elseif part ~= "nocombat" and part ~= "@player" then
						plain = false
					end
				end
				if plain then
					for _, d in ipairs(bars) do
						caught[d] = true
					end
				end
			end
			local all = next(guardBars) ~= nil
			for d in pairs(guardBars) do
				all = all and caught[d] == true
			end
			local last = clauses[#clauses]
			local guardInner = (cls.baseGuard or ""):match("^%[(.-)%]$")
			-- 4 Dec 2026 late (Rob, Druid 21, mouseover on: "nog steeds een vraagteken na de reload"; his
			-- macros-cache.txt GEMETEN: the macro had a bare "#showtooltip" and a last clause
			-- "[nocombat,@mouseover,help,nodead,nobonusbar:1/2/3][nocombat,nobonusbar:1/2/3] Healing Touch"): drop the
			-- guard from EVERY bracket of the last clause, not only from a plain "[nocombat,<guard>]".
			if all and guardInner and last:sub(1, 10) == "[nocombat," then
				local head, spell = last:match("^(%b[].-)%s+([^%[%]]+)$")
				if head then
					local cut = head:gsub("," .. guardInner:gsub("%p", "%%%0") .. "%]", "]")
					clauses[#clauses] = cut .. " " .. spell
				end
			end
			-- the picture (Rob's test of e8960db: "mijn C-knop [wordt] in één keer een vraagteken" in a fight: a /click
			-- has no spell): the form's own spell, then the heal in the forms it leaves, else the base (Healing Touch;
			-- Rob 4 Dec evening: out of a form C stays Healing Touch, in a fight too)
			local tt = {}
			for _, x in ipairs(tips) do
				tt[#tt + 1] = x
			end
			-- 4 Dec 2026 late: one "[bonusbar:…] <heal>" for all forms it leaves (was one clause per form), and only the
			-- bars no earlier tip catches; saves ~27 bytes so the picture line stays (see the mouseover note above)
			local tipBars = {}
			for _, x in ipairs(tips) do
				local n = x:match("^%[bonusbar:([%d/]+)%]")
				for d in (n or ""):gmatch("%d+") do
					tipBars[d] = true
				end
			end
			local healBars, other = {}, {}
			for _, st in ipairs(cls.states or {}) do
				if left[st.name] then
					local n = st.cond:match("^%[bonusbar:([%d/]+)%]$")
					if n then
						for d in n:gmatch("%d+") do
							if not tipBars[d] then
								healBars[#healBars + 1] = d
								tipBars[d] = true
							end
						end
					else
						other[#other + 1] = st.cond .. " " .. hName
					end
				end
			end
			if #healBars > 0 then
				table.sort(healBars)
				tt[#tt + 1] = "[bonusbar:" .. table.concat(healBars, "/") .. "] " .. hName
			end
			for _, x in ipairs(other) do
				tt[#tt + 1] = x
			end
			return TipLine(tt, base or hName) .. "\n/click [" .. cond .. "] " .. btn
				.. "\n/cast " .. table.concat(clauses, "; "), ids, show
		end
		return "#showtooltip\n/castsequence [" .. cond .. ",@player] reset=combat " .. hName .. ", !" .. fName
			.. "\n/cast " .. table.concat(clauses, "; "), ids, show
	end
	return tipLine .. "\n/cast " .. table.concat(clauses, "; "), ids, show
end
ns.ForeverMacroBody = function(key)
	return Body(ClassTable(), key)
end

--- The text as it is written into the macro: with a lower rank for the friend under the mouse (rankLow).
local function WrittenBody(cls, key)
	rankOn, rankNoRoom[key] = true, nil
	local ok, body, ids, show = pcall(Body, cls, key)
	rankOn, rankSuppressed = false, false
	if not ok then
		tipSuppressed, moSuppressed, seqSuppressed = false, false, false
		return Body(cls, key)
	end
	return body, ids, show
end

--- /mh formbuff: what the buff keys do from an animal form, and why (CLAUDE.md: a module that can be silent needs this).
function ns.ForeverFormBuffReport()
	local out = {}
	local cls = ClassTable()
	local short, exact, names = AnimalForms()
	local function A(k)
		if not buffBtn then
			return nil
		end
		local ok, v = pcall(buffBtn.GetAttribute, buffBtn, k)
		return ok and v or nil
	end
	local f = {}
	for i = 1, 10 do
		if names and names[i] then
			f[#f + 1] = i .. " " .. names[i]
		end
	end
	out[1] = ("mouseover: %s; form guard: %s; animal forms on your bar: %s (%s)"):format(MouseoverOn() and "on" or "OFF",
		FormGuardOn() and "on" or "off", #f > 0 and table.concat(f, ", ") or "none", tostring(short))
	local now = GetShapeshiftForm and GetShapeshiftForm() or 0
	out[2] = ("form now: %s; in a fight: %s; friend under the mouse: %s"):format(tostring(now),
		InCombatLockdown and InCombatLockdown() and "yes" or "no",
		SecureCmdOptionParse and SecureCmdOptionParse("[@mouseover,help,nodead] yes; no") or "?")
	local p = A("mhpending")
	out[3] = ("button %s: %s; remembered form: %s"):format(BUFF_BTN, buffBtnWhy, p and (tostring(names and names[p]) .. " (" .. p .. ")") or "none")
	out[4] = ("clicks this session: %d; last: %s"):format(buffClicks, buffLastClick)
	local n = 0
	for key, def in pairs(cls and cls.keys or {}) do
		if def.formBuff then
			n = n + 1
			local body = WrittenBody(cls, key)
			local idx = ns.ForeverOwnMacro and ns.ForeverOwnMacro(key)
			local has = idx and GetMacroBody and GetMacroBody(idx)
			out[#out + 1] = key .. ": " .. tostring(formBuffWhy[key] or "spell not learned") .. "; the macro in the game: "
				.. (not has and "none" or has == body and "up to date" or "OLD, /reload out of a fight")
			out[#out + 1] = "  " .. (body and body:gsub("\n", " | ") or "-")
			if A("mhbase-" .. def.formBuff) then
				out[#out + 1] = "  nobody under the mouse: " .. A("mhbase-" .. def.formBuff)
			end
		end
	end
	if n == 0 then
		out[#out + 1] = "your class has no buff key like this (Druid only)"
	end
	if type(ns.db) == "table" then
		ns.db.foreverFormBuffProbe = { at = time and time() or 0, exact = exact, lines = out } -- for the build chat after a /reload
	end
	return out
end

--------------------------------------------------------------------------------
-- 🔴 27 Nov 2026, BUG: shared account macros. GEMETEN in Rob's macros-cache.txt: the druid's 18 character macros were
-- full, so new "MH <key>" macros went to the ACCOUNT list, where "MH 4" held the mage's "/cast Fire Blast", "MH CTRL-Q"
-- a paladin blessing and "MH R" the druid's Aquatic Form. GetMacroIndexByName finds the account list first, so every
-- character rewrote the SAME macro with its own spells. Now a character only ever touches its own macro:
--   its character macro "MH <key>" (looked up in the character range, never by a name that also matches the account
--   list), else an account macro "MH <key> <tag>" with a tag of its own (the last 3 characters of its GUID). A plain
--   "MH <key>" in the account list is never edited again; placing the block once more puts the own macro on the bar.
--------------------------------------------------------------------------------
local function Tag()
	local g = UnitGUID and UnitGUID("player")
	if type(g) ~= "string" or (issecretvalue and issecretvalue(g)) or #g < 3 then
		return nil
	end
	return g:sub(-3)
end

local function AcctName(key)
	local t = Tag()
	return t and (MACRO_PREFIX .. key .. " " .. t) or nil
end

-- 🔴 2 Dec 2026, BUG (Rob via Sparring 02-12: "We volgen even jouw advies", 3+4): MH used "MAX_CHARACTER_MACROS or 18".
-- Forever has no such global: its macro window reads Constants.MacroConsts (GEMETEN, wow-ui-source branch forever,
-- MacroConstantsDocumentation.lua: MAX_CHARACTER_MACROS = 30, MAX_ACCOUNT_MACROS = 120; Blizzard_MacroUI.lua 166-174).
-- So MH thought 18 character macros were full and put the rest in the shared account list ("MH CTRL-R 28B"). Rob's own
-- Paladin had 21 (GEMETEN in his macros-cache.txt), so the game allows more than 18.
local function MaxChar()
	local c = Constants and Constants.MacroConsts
	return (c and c.MAX_CHARACTER_MACROS) or MAX_CHARACTER_MACROS or 18
end
local function MaxAcct()
	local c = Constants and Constants.MacroConsts
	return (c and c.MAX_ACCOUNT_MACROS) or MAX_ACCOUNT_MACROS or 120
end
ns.ForeverMacroMaxChar, ns.ForeverMacroMaxAcct = MaxChar, MaxAcct

local function NumMacros()
	if not GetNumMacros then
		return 0, 0
	end
	local g, c = GetNumMacros()
	return g or 0, c or 0
end

local function CharRange()
	local first = MaxAcct() + 1
	local _, perChar = NumMacros()
	return first, first + math.max(perChar, MaxChar()) - 1
end

--- This character's own macro for a key: index and name, or nil.
local function OwnMacro(key)
	local plain = MACRO_PREFIX .. key
	if GetMacroInfo then
		local a, b = CharRange()
		for i = a, b do
			local ok, n = pcall(GetMacroInfo, i)
			if ok and n == plain then
				return i, plain
			end
		end
	end
	local an = AcctName(key)
	local idx = an and GetMacroIndexByName and GetMacroIndexByName(an) or 0
	if idx and idx > 0 then
		return idx, an
	end
	return nil
end
ns.ForeverOwnMacro = OwnMacro -- for the offline check

--- The name this character's macro for a key has, or will get when it is made now.
local function MacroName(key)
	local _, n = OwnMacro(key)
	if n then
		return n
	end
	local _, perChar = NumMacros()
	if perChar >= MaxChar() then
		return AcctName(key) or (MACRO_PREFIX .. key)
	end
	return MACRO_PREFIX .. key
end

--- Create or rewrite the macro for this key. @return macro index or nil, reason
function ns.ForeverEnsureMacro(key)
	if InCombatLockdown and InCombatLockdown() then
		return nil, "in combat"
	end
	local body = WrittenBody(ClassTable(), key)
	if not body then
		return nil, "nothing known for " .. tostring(key)
	end
	SayShortened(key)
	local idx, name = OwnMacro(key)
	name = name or MacroName(key)
	idx = idx or 0
	-- 🔴 24 Nov 2026 (Rob's Druid in Bear Form: "de icoontjes zijn hetzelfde als die van niet in beer vorm"): rewrite with
	-- the icon we WANT, never the one GetMacroInfo returns. For a question-mark macro that is the icon shown at that
	-- moment (MEASURED in his macros-cache.txt: every rewritten "MH" macro had a fixed file id such as 136006 = Wrath,
	-- the never-rewritten ones still INV_MISC_QUESTIONMARK), and passing it back froze the icon: #showtooltip then no
	-- longer followed the form. The question mark lets the game show the spell the key casts NOW.
	local cls0 = ClassTable()
	local def0 = cls0 and cls0.keys and cls0.keys[key]
	local wantIcon = (def0 and def0.cmd and def0.cmd.icon) or MACRO_ICON
	if idx and idx > 0 then
		local _, _, old = GetMacroInfo(idx)
		if old ~= body or ns.ForeverMacroIconFix then
			pcall(EditMacro, idx, name, wantIcon, body)
		end
		-- Found again by OUR lookup: a plain name could also match a shared account macro, which is listed first.
		return (OwnMacro(key))
	end
	-- A character macro first (this character's own spells): 30 in Forever (MaxChar above, 2 Dec 2026); when they are
	-- full, an account macro with this character's own tag (27 Nov 2026; never a shared name, see above).
	local numGlobal, perChar = GetNumMacros()
	local maxChar = MaxChar()
	local maxGlobal = MaxAcct()
	local perCharacter = true
	if (perChar or 0) >= maxChar then
		if (numGlobal or 0) >= maxGlobal then
			return nil, ("no free macro place (character %d of %d, account %d of %d)"):format(perChar or 0, maxChar,
				numGlobal or 0, maxGlobal)
		end
		perCharacter = false
		name = AcctName(key)
		if not name then
			return nil, "your character macros are full and MH cannot read your character id for an own account macro"
		end
	else
		name = MACRO_PREFIX .. key
	end
	local cls = ClassTable()
	local def = cls and cls.keys and cls.keys[key]
	local icon = (def and def.cmd and def.cmd.icon) or MACRO_ICON
	local ok, newIdx = pcall(CreateMacro, name, icon, body, perCharacter)
	if (not ok or not newIdx) and icon ~= MACRO_ICON then
		ok, newIdx = pcall(CreateMacro, name, MACRO_ICON, body, perCharacter)
	end
	if ok and newIdx then
		return newIdx
	end
	return nil, "CreateMacro failed: " .. tostring(newIdx)
end

--- 1 Dec 2026 (Rob: "A, B, and C", option B): rewrite the block macros whose text follows your bags (cmd.textFn, the
--- Warlock's healthstone key) after your bags changed. Only macros that exist; never in combat. @return how many.
function ns.ForeverRefreshDynamicMacros()
	local cls = ClassTable()
	if not cls or (InCombatLockdown and InCombatLockdown()) then
		return 0
	end
	local n = 0
	for key, def in pairs(cls.keys) do
		if def.cmd and def.cmd.textFn and OwnMacro(key) then
			if ns.ForeverEnsureMacro(key) then
				n = n + 1
			end
		end
	end
	return n
end

--- Rewrite every block macro that exists (new spell or rank learned). Never creates one: a key that gets its first
--- spell is offered by the key block's own "new for your block" question / Update.
local function RefreshExisting()
	local cls = ClassTable()
	if not cls or (InCombatLockdown and InCombatLockdown()) then
		return
	end
	-- Once per character (24 Nov 2026): rewrite every block macro with the question-mark icon, also when its text did
	-- not change, so icons frozen by the old rewrite (see ForeverEnsureMacro) follow the form again.
	local me = UnitGUID and UnitGUID("player")
	ns.db = ns.db or {}
	ns.db.foreverMacroIconFixed = ns.db.foreverMacroIconFixed or {}
	local fix = me and not ns.db.foreverMacroIconFixed[me]
	ns.ForeverMacroIconFix = fix and true or nil
	-- 27 Nov 2026: only this character's own macros (OwnMacro). And a key that knows nothing any more (Swipe moved from
	-- Shift-1 to 4 while Hurricane is not learned yet) is emptied to "#showtooltip", so an old spell does not linger on it
	-- — but only when other keys DO have a text, so a login moment where no spell is readable yet empties nothing.
	local stale, anyBody = {}, false
	for key in pairs(cls.keys) do
		local idx = OwnMacro(key)
		if idx and idx > 0 then
			local got = ns.ForeverEnsureMacro(key)
			if got then
				anyBody = true
			elseif not Body(cls, key) then
				stale[#stale + 1] = key
			end
		end
	end
	if anyBody then
		for _, key in ipairs(stale) do
			local idx, name = OwnMacro(key)
			if idx and name then
				local _, _, old = GetMacroInfo(idx)
				if old and old ~= "#showtooltip" then
					pcall(EditMacro, idx, name, MACRO_ICON, "#showtooltip")
				end
			end
		end
	end
	ns.ForeverMacroIconFix = nil
	if fix then
		ns.db.foreverMacroIconFixed[me] = true
	end
	if ns.ForeverBlockSwapInPlace then
		pcall(ns.ForeverBlockSwapInPlace)
	end
end

--------------------------------------------------------------------------------
-- 28 Dec 2026: the right rank on the buff keys (see rankLow above; the choice itself is ForeverSmartBuff.lua).
-- Often enough and not more: a look ten times a second, a write only when a friend under the mouse needs another rank
-- than the macro holds, and only in the macros of those keys. Two seconds with nobody there = back to your highest rank.
-- The start of a fight does that at once (the last moment EditMacro is allowed). Not while the macro window is open.
--------------------------------------------------------------------------------
local RANK_KEEP = 2
local rankSeen, rankLeft, rankFight, rankWrites, rankLast = nil, nil, false, 0, "none this session"

--- The buff on this key that can have a lower rank (English name), or nil.
local function RankSpell(cls, key, def)
	local _, en
	if def.pair then
		_, _, en = First(def.pair.second)
	else
		_, _, en = FirstFor(cls, key, def.all or def.base)
	end
	for _, b in ipairs(ns.ForeverRankBuffs and ns.ForeverRankBuffs() or {}) do
		if b == en then
			return en
		end
	end
	return nil
end

local function RankWrite(low)
	local changed, any = {}, false
	for _, en in ipairs(ns.ForeverRankBuffs() or {}) do
		if rankLow[en] ~= low[en] then
			changed[en], any = true, true
		end
		rankLow[en] = low[en]
	end
	local cls = any and ClassTable()
	for key, def in pairs(cls and cls.keys or {}) do
		local en = RankSpell(cls, key, def)
		if en and changed[en] and OwnMacro(key) then
			ns.ForeverEnsureMacro(key)
			rankWrites = rankWrites + 1
		end
	end
end

local function RankRefresh()
	if not (ns.ForeverRankBuffs and ns.ForeverRankBuffs() and ns.ForeverMouseFriend) then
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		rankSeen = nil
		return
	end
	if rankFight or not MouseoverOn() then
		rankSeen = nil
		if next(rankLow) then
			RankWrite({})
		end
		return
	end
	if MacroFrame and MacroFrame.IsShown and MacroFrame:IsShown() then
		return
	end
	local friend, level, count = ns.ForeverMouseFriend()
	if not friend then
		rankSeen = nil
		rankLeft = rankLeft or GetTime()
		if next(rankLow) and GetTime() - rankLeft >= RANK_KEEP then
			RankWrite({})
		end
		return
	end
	rankLeft = nil
	local seen = tostring(level) .. "|" .. tostring(count)
	if seen == rankSeen then
		return
	end
	rankSeen = seen
	local low = {}
	for _, en in ipairs(ns.ForeverRankBuffs()) do
		local name, reason = ns.ForeverBuffLow(en, level)
		low[en] = name
		if name then
			rankLast = ("level %s: %s (%s) %s"):format(tostring(level), en, date and date("%H:%M:%S") or "", reason)
		end
	end
	RankWrite(low)
end

local rankEv, rankWait = CreateFrame("Frame"), 0
for _, e in ipairs({ "UPDATE_MOUSEOVER_UNIT", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD",
	"SPELLS_CHANGED", "SPELL_TEXT_UPDATE" }) do
	pcall(rankEv.RegisterEvent, rankEv, e)
end
rankEv:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_REGEN_DISABLED" then
		rankFight = true
	elseif event == "PLAYER_REGEN_ENABLED" then
		rankFight = false
	elseif event == "PLAYER_ENTERING_WORLD" then
		rankFight = (InCombatLockdown and InCombatLockdown()) and true or false
	end
	if event ~= "UPDATE_MOUSEOVER_UNIT" then
		rankSeen = nil -- a new rank, or the client's rank words are there: choose again
	end
	RankRefresh()
end)
rankEv:SetScript("OnUpdate", function(_, elapsed)
	rankWait = rankWait + (tonumber(elapsed) or 0)
	if rankWait >= 0.1 then
		rankWait = 0
		RankRefresh()
	end
end)

--- For /mh smartbuff: which key names which rank now, and why.
function ns.ForeverBlockRankReport()
	local out = {}
	local cls = ClassTable()
	for key, def in pairs(cls and cls.keys or {}) do
		local en = RankSpell(cls, key, def)
		if en then
			out[#out + 1] = ("block key %s (%s): %s%s"):format(key, en, not OwnMacro(key) and "no macro on this character"
				or not MouseoverOn() and "mouseover is off: always your highest rank"
				or rankLow[en] and "for the friend under the mouse " .. rankLow[en] or "your highest rank",
				rankNoRoom[key] and " (the lower rank did not fit in the macro: your highest)" or "")
		end
	end
	table.sort(out)
	if #out > 0 then
		out[#out + 1] = ("block keys, last lower rank: %s; %d macro checks this session"):format(rankLast, rankWrites)
	end
	return out
end

--- 2 Dec 2026 (macro plan step 4): put the right thing on every block place that holds the same key in another form
--- (KeyBlock PlacePlan row.foreverSwap): a new rank of a plain spell, the plain spell instead of this character's old
--- "MH <key>" macro, or the macro instead of the plain spell. Out of combat, with an empty cursor, only when the block
--- is placed. The old macro itself is NOT deleted (Rob's own go). Last result in ns.db.foreverSwapLast (/mh block why).
function ns.ForeverBlockSwapInPlace()
	if (InCombatLockdown and InCombatLockdown()) or not ns.KeyBlockPlanRows then
		return 0
	end
	if ns.KeyBlockIsPlaced and not ns.KeyBlockIsPlaced() then
		return 0
	end
	if GetCursorInfo and GetCursorInfo() then
		return 0
	end
	local ok, rows = pcall(ns.KeyBlockPlanRows)
	if not ok or type(rows) ~= "table" then
		return 0
	end
	local done, log = 0, {}
	for _, r in ipairs(rows) do
		if r.foreverSwap and r.want and r.slot then
			local want = r.want
			pcall(function()
				ClearCursor()
				if want.kind == "macro" then
					local idx = ns.ForeverEnsureMacro and ns.ForeverEnsureMacro(want.key)
					if idx then
						PickupMacro(idx)
					end
				elseif want.kind == "spell" then
					if C_Spell and C_Spell.PickupSpell then
						C_Spell.PickupSpell(want.id)
					else
						PickupSpell(want.id)
					end
				end
				if GetCursorInfo and GetCursorInfo() then
					PlaceAction(r.slot)
				end
				ClearCursor()
			end)
			pcall(ClearCursor)
			local okA, kind = pcall(GetActionInfo, r.slot)
			local landed = okA and kind == want.kind
			if landed then
				done = done + 1
			end
			log[#log + 1] = ("%s: %s %s -> %s"):format(r.key, want.kind, tostring(want.id), landed and "ok" or "failed")
		end
	end
	if #log > 0 and type(ns.db) == "table" then
		ns.db.foreverSwapLast = { at = time and time() or 0, done = done, items = log }
	end
	return done
end

--- 27 Nov 2026: the form-guard switch (the overview's Keys tab): store it and rewrite the placed macros (out of combat;
--- in a fight right after it).
function ns.SetForeverFormGuard(on)
	ns.db = ns.db or {}
	if on then
		ns.db.foreverFormGuard = nil -- on = the default
	else
		ns.db.foreverFormGuard = false
	end
	if InCombatLockdown and InCombatLockdown() then
		local once = CreateFrame("Frame")
		once:RegisterEvent("PLAYER_REGEN_ENABLED")
		once:SetScript("OnEvent", function(self)
			self:UnregisterAllEvents()
			RefreshExisting()
		end)
	else
		RefreshExisting()
	end
end
--- 27 Nov 2026: the Rogue's Stealth-guard switch (Keys tab), the same way.
function ns.SetForeverStealthGuard(on)
	ns.db = ns.db or {}
	if on then
		ns.db.foreverStealthGuard = nil
	else
		ns.db.foreverStealthGuard = false
	end
	if InCombatLockdown and InCombatLockdown() then
		local once = CreateFrame("Frame")
		once:RegisterEvent("PLAYER_REGEN_ENABLED")
		once:SetScript("OnEvent", function(self)
			self:UnregisterAllEvents()
			RefreshExisting()
		end)
	else
		RefreshExisting()
	end
end
ns._ForeverBlockRefresh = function() -- for the offline check: the same function login and new spells call
	return RefreshExisting()
end

--- The player's mouseover switch (not the short "too long, rebuilt without" state). The overview's Keys tab shows it.
function ns.IsForeverMouseoverOn()
	return ns.db and ns.db.foreverMouseover == true or false
end

--- /mh mouseover [on|off]: switch the mouseover part on or off and rewrite the placed macros at once (out of combat).
function ns.ForeverMouseoverSlash(arg)
	arg = (arg or ""):lower()
	local P = "|cffffcc00Midnight Helper:|r "
	if arg == "on" or arg == "off" then
		if ns.db then
			ns.db.foreverMouseover = (arg == "on")
		end
		if InCombatLockdown and InCombatLockdown() then
			print(P .. ns:L("FBLOCK_MO_COMBAT"))
			local once = CreateFrame("Frame")
			once:RegisterEvent("PLAYER_REGEN_ENABLED")
			once:SetScript("OnEvent", function(self)
				self:UnregisterAllEvents()
				RefreshExisting()
			end)
		else
			RefreshExisting()
		end
		print(P .. ns:L(MouseoverOn() and "FBLOCK_MO_ON" or "FBLOCK_MO_OFF"))
		return
	end
	print(P .. ("key block mouseover: %s (/mh mouseover on||off)"):format(MouseoverOn() and "on" or "off"))
	local cls = ClassTable()
	if not cls then
		print("  no key-block table for this class")
		return
	end
	local n = 0
	for key in pairs(cls.keys) do
		local body = Body(cls, key)
		if body and body:find("@mouseover", 1, true) then
			n = n + 1
			print(("  %s: %s"):format(key, (body:gsub("\n", " | "))))
		end
	end
	if n == 0 then
		print("  no key uses mouseover now" .. (MouseoverOn() and " (none of your spells is on the list yet)" or ""))
	end
end

--[[
	2 Dec 2026 (Rob via Sparring 02-12: "We volgen even jouw advies", step 4; Rob: "moeten we ... niet van het idee van die
	macro's vanaf ... Het wordt er niet allemaal duidelijker op"): a macro only where a key CHOOSES something (a form, a
	guard, [combat]/[group], mouseover, "!", a castsequence, a pet or item command). Every other key gets the spell itself:
	the real icon and cooldown, no macro name on the button, and no macro place used. The spell is placed by id = the
	highest rank you know (KnownRaw); a new rank is put on the same place by itself, out of combat (ForeverBlockSwapInPlace
	below). GEMETEN counts (keys12, mh-research 2 Dec): Mage and Priest about 31 macros -> 1, Druid 30 -> 24.
]]
local function PlainBody(def, body)
	if not body or def.cmd then
		return false
	end
	local rest = body:match("^#showtooltip\n/cast ([^\n]+)$")
	return rest ~= nil and not rest:find("[%[%];!]") and true or false
end
ns.ForeverBlockPlainBody = PlainBody -- the offline check

--- Two spell ids are ranks of the same spell (same client name).
local function SameSpell(a, b)
	if not (a and b and C_Spell and C_Spell.GetSpellName) then
		return false
	end
	if a == b then
		return true
	end
	local okA, na = pcall(C_Spell.GetSpellName, a)
	local okB, nb = pcall(C_Spell.GetSpellName, b)
	return okA and okB and type(na) == "string" and na ~= "" and na == nb or false
end

--- KeyBlock.lua PlacePlan asks this for a place whose content is not exactly what is wanted: is it the same KEY in
--- another form (an older rank; this character's own "MH <key>" macro while the key now wants the plain spell; the plain
--- spell while the key now wants its macro)? Then the place is kept and switched in place (ForeverBlockSwapInPlace),
--- never moved aside to block D.
function ns.ForeverBlockSameKey(key, want, kind, id, text)
	if not (want and kind) then
		return false
	end
	if want.kind == "spell" and kind == "spell" then
		return SameSpell(id, want.id)
	end
	if want.kind == "spell" and kind == "macro" then
		local _, own = OwnMacro(key)
		return own ~= nil and text == own
	end
	if want.kind == "macro" and kind == "spell" then
		for _, sid in ipairs(want.spellIds or {}) do
			if SameSpell(id, sid) then
				return true
			end
		end
	end
	return false
end

--- The key block's Build() result for this character, or nil (no approved Forever table for this class). Same shape as
--- KeyBlock.lua Build: occ[key] = { spell = { id, name, macroName, macroKey, spellIds }, why }.
function ns.ForeverKeyBlockBuild()
	local cls, token = ClassTable()
	if not cls then
		return nil
	end
	local occ, trace = {}, {}
	for key in pairs(cls.keys) do
		local body, ids, show = Body(cls, key)
		-- fallbackFixed (1 Dec 2026, Rob: "A, B, and C"): a key that is also a fixed item place (the healthstone) takes
		-- the macro only when there is room for it; with every macro place full, the place keeps the plain item.
		local def = cls.keys[key]
		if body and def.cmd and def.cmd.fallbackFixed and not OwnMacro(key) then
			local numGlobal, perChar = GetNumMacros()
			if (perChar or 0) >= MaxChar() and (numGlobal or 0) >= MaxAcct() then
				trace[#trace + 1] = { key = key, id = show, why = "macro places full: the plain item stays on this key" }
				body = nil
			end
		end
		if body then
			local okN, nm = pcall(C_Spell.GetSpellName, show)
			if def.cmd and def.cmd.label then
				okN, nm = true, def.cmd.label
			end
			local plain = PlainBody(def, body)
			occ[key] = {
				-- label/iconTex (24 Nov 2026, Rob's Warlock): a pet command shows "Pet: Attack" with its own icon on the
				-- picture, not the summon spell it needs (that made Summon Imp appear on Ctrl-1, Ctrl-2 and Ctrl-3).
				-- 2 Dec 2026: a plain key has no macroName, so KeyBlock places the spell itself (want.kind "spell").
				spell = { id = show, name = okN and nm or nil, macroName = (not plain) and MacroName(key) or nil,
					macroKey = key, spellIds = ids, label = def.cmd and def.cmd.label or nil,
					iconTex = def.cmd and def.cmd.icon and ("Interface\\Icons\\" .. def.cmd.icon) or nil },
				-- 12 x 4 (24 Nov 2026): the research's own reason per key, shown by /mh block why.
				why = (cls.twelve and type(def.why) == "string") and ("12x4: " .. def.why) or "Forever macro",
			}
			trace[#trace + 1] = { key = key, id = show, why = (plain and "Forever spell (no choice, no macro): "
				or "Forever macro: ") .. body:gsub("\n", " ") }
		end
	end
	-- /mh block why: what the talent gate decided this build (24 Nov 2026), so a skipped Mortal Strike is visible.
	for name, said in pairs(lastGate) do
		trace[#trace + 1] = { key = "talent", why = ("%s: talent %s"):format(name, tostring(said)) }
	end
	-- 29 Dec 2026: which spells the game shows under another name in this form (KnownRaw), and what the macro says.
	for name, now in pairs(renamed) do
		trace[#trace + 1] = { key = "form", why = ("%s: the game calls it \"%s\" now, so the cast line does too; the picture keeps \"%s\""):format(name, now, name) }
	end
	local unplaced = {}
	-- 30 Nov 2026 (Paladin check N2, Rob via Sparring: "Ik volg uiteraard weer jouw advies"): an entry can be
	-- { name, ifKnown = other }: on block D only once you know `other` (Seal of Righteousness once Seal of Command took
	-- key 3 from it).
	-- 30 Nov 2026 (Hunter K5): a spell that a key of the chosen direction's dirKeys casts is not on block D too. Only
	-- dirKeys: a fallback name in a key's list (Seal of Righteousness behind Seal of Command) must stay possible on D.
	local onKey
	do
		local band = DirBand()
		local d = SwapOn() and band and cls.dirKeys and cls.dirKeys[band]
		if d then
			local _, s = KeyNames((cls.twelve and d.keys12) or d.keys or {})
			onKey = s
		end
	end
	for _, e in ipairs(cls.toBlockD or {}) do
		local name, need = e, nil
		if type(e) == "table" then
			name, need = e[1], e.ifKnown
		end
		local id = Known(name)
		if id and need and not Known(need) then
			id = nil
		end
		if id and onKey and onKey[name] then
			id = nil
		end
		if id then
			unplaced[#unplaced + 1] = { id = id, name = ClientName(id, name) }
		end
	end
	local specID
	if ns.GetSpecialization and ns.GetSpecializationInfo then
		local okS, id = pcall(ns.GetSpecializationInfo, ns.GetSpecialization())
		specID = okS and id or nil
	end
	return { occ = occ, unplaced = unplaced, trace = trace, specID = specID, class = token, unknown = 0, forever = true,
		layout = cls.twelve and "12x4" or "old" }
end

--- Active spells in this character's spellbook that the class table does not name. The key block window's red "not in
--- MH's list yet" line uses this on Forever instead of KeybindUnclassified, which only knows the Midnight lists (on
--- 5 Nov 2026 it named Healing Touch, Moonfire, Rejuvenation and Thorns while all four sat in their macros).
function ns.ForeverBlockUnlisted()
	local cls = ClassTable()
	if not cls then
		return nil
	end
	local listed = { ["Attack"] = true }
	local function add(v)
		if type(v) == "table" then
			for _, n in ipairs(v) do
				listed[type(n) == "table" and n[1] or n] = true -- a toBlockD entry can be { name, ifKnown = ... }
			end
		elseif type(v) == "string" then
			listed[v] = true
		end
	end
	for _, def in pairs(cls.keys) do
		for field, v in pairs(def) do
			if field == "pair" then
				add(v.first)
				add(v.second)
			elseif field == "cmd" then
				add(v.needs)
			elseif field ~= "open" and field ~= "bang" and field ~= "why" and field ~= "formBuff" then -- why = the 12x4 reason text, no spell
				add(v)
			end
		end
	end
	add(cls.toBlockD)
	add(cls.listed)
	add(ns.ForeverHardcoreOffList and ns.ForeverHardcoreOffList()) -- 30 Dec 2026: left off on purpose on Hardcore
	-- 7 Nov 2026: the spellbook gives names in the CLIENT's language; the table's are English. Compare by id too, or a
	-- German player would see every spell as "not in MH's list".
	local listedIds = {}
	for n in pairs(listed) do
		for _, id in ipairs(IdsFor(n) or {}) do
			listedIds[id] = true
		end
	end
	local out, seen = {}, {}
	local SB = C_SpellBook
	if not (SB and SB.GetNumSpellBookSkillLines and SB.GetSpellBookSkillLineInfo and SB.GetSpellBookItemInfo) then
		return out
	end
	local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player
	-- 19 Nov 2026 (Rob via sparring: "Ja, die mogen door"; the idea from looking at another addon, not its code): a spellbook
	-- item of type FutureSpell is a spell you do NOT know yet (shown greyed for a later level). It must not count as a
	-- known spell here. Whether Forever's spellbook shows future spells is not measured; without the enum this is a no-op.
	local FUTURE = Enum and Enum.SpellBookItemType and Enum.SpellBookItemType.FutureSpell
	local FLYOUT = Enum and Enum.SpellBookItemType and Enum.SpellBookItemType.Flyout
	local okN, n = pcall(SB.GetNumSpellBookSkillLines)
	for i = 1, (okN and tonumber(n) or 0) do
		local okL, line = pcall(SB.GetSpellBookSkillLineInfo, i)
		if okL and type(line) == "table" and not line.shouldHide then
			local first = (tonumber(line.itemIndexOffset) or 0) + 1
			for slot = first, first + (tonumber(line.numSpellBookItems) or 0) - 1 do
				local okI, it = pcall(SB.GetSpellBookItemInfo, slot, bank)
				if okI and type(it) == "table" and FUTURE and it.itemType == FUTURE then
					it = nil -- a spell for later: not yours yet
				end
				-- 24 Nov 2026 (Rob's Warlock: "Not in MH's list: Summon Demon"): a flyout is a folder of spells, not a spell;
				-- the spells in it are what the block places (the summons go to block D). AFGELEID that "Summon Demon" is a
				-- flyout in Forever; its English name is in the Warlock's `listed` as well, in case it is not.
				if okI and type(it) == "table" and FLYOUT and it.itemType == FLYOUT then
					it = nil
				end
				local name = okI and type(it) == "table" and it.name
				local sid = it and it.spellID
				local byId = type(sid) == "number" and not (issecretvalue and issecretvalue(sid)) and listedIds[sid]
				if name and not (issecretvalue and issecretvalue(name)) and not it.isPassive
					and not listed[name] and not byId and not seen[name] then
					seen[name] = true
					out[#out + 1] = name
				end
			end
		end
	end
	table.sort(out)
	return out
end
-- The name the first version used (KeyBlock.lua and the offline test call it).
ns.ForeverDruidUnlisted = ns.ForeverBlockUnlisted

--------------------------------------------------------------------------------
-- 28 Nov 2026 — the swap ALERT (Rob, step (a): "Doe maar stap AI inderdaad voor het toetsenplan"). When a key with
-- def.swapNote starts casting its real spell (Hunter: key 1 = Hunter's Mark), ONE big message in the middle of the
-- screen through ns.FireAccessibleAlert (the same door and cooldown as every MH alert) and a chat line, once per
-- character per key (ns.db.foreverSwapTold[GUID][key]). Only when the block is placed (this key has its own macro) and
-- the switch is on. In a fight it waits; a refused alert (another one just showed) is tried again. If the key the
-- moved spell goes to has no macro yet, the message says to press Update once.
--------------------------------------------------------------------------------
local P = "|cffffcc00Midnight Helper:|r "
local swapWhy, swapWait = "not checked yet", false
--- "SHIFT-Z" -> "Shift-Z" (the way the texts write a key).
local function KeyLabel(code)
	local m, k = tostring(code):match("^(%u+)%-(.+)$")
	return m and (m:sub(1, 1) .. m:sub(2):lower() .. "-" .. k) or tostring(code)
end
local SwapNotice
SwapNotice = function()
	local cls = ClassTable()
	if not cls or not SwapOn() then
		swapWhy = not cls and "no key table for this class" or "switched off"
		return
	end
	local me = UnitGUID and UnitGUID("player")
	if type(me) ~= "string" or (issecretvalue and issecretvalue(me)) then
		swapWhy = "no character id yet"
		return
	end
	ns.db = ns.db or {}
	ns.db.foreverSwapTold = ns.db.foreverSwapTold or {}
	local told = ns.db.foreverSwapTold[me] or {}
	local keys = {}
	for key, def in pairs(cls.keys) do
		if def.swapNote then
			keys[#keys + 1] = key
		end
	end
	table.sort(keys)
	swapWhy = #keys == 0 and "no key that swaps for this class" or "nothing swapped yet"
	for _, key in ipairs(keys) do
		local def, n = cls.keys[key], cls.keys[key].swapNote
		local _, _, en, idx = First(def.base)
		local own = OwnMacro(key)
		if told[key] then
			swapWhy = ("%s: already told"):format(key)
		elseif not (own and own > 0) then
			swapWhy = ("%s: block not placed on this character"):format(key)
		elseif en and en ~= n.moved then -- the key now casts its real spell (Mark; Mutilate OR Hemorrhage; ...)
			if InCombatLockdown and InCombatLockdown() then
				swapWait = true -- PLAYER_REGEN_ENABLED tries again
				swapWhy = ("%s: in a fight, waits"):format(key)
				return
			end
			local moved = OwnMacro(n.movedKey)
			local toId, movedId = Known(en), Known(n.moved)
			local text = ns:L("FBLOCK_SWAP_FMT"):format(KeyLabel(key), ClientName(toId, en),
				ClientName(movedId, n.moved), KeyLabel(n.movedKey))
			if not (moved and moved > 0) then
				text = text .. " " .. ns:L("FBLOCK_SWAP_UPDATE"):format(ns:L("KEYBLOCK_BTN_UPDATE"))
			end
			local fired, wait = true, nil
			if ns.FireAccessibleAlert then
				fired, wait = ns.FireAccessibleAlert(text, true, 6)
			end
			if not fired then
				swapWhy = ("%s: another MH alert just showed, tries again in %.0f s"):format(key, wait or 2)
				if C_Timer and C_Timer.After then
					C_Timer.After((wait or 2) + 0.2, function()
						pcall(SwapNotice)
					end)
				end
				return
			end
			told[key] = true
			ns.db.foreverSwapTold[me] = told
			print(P .. text .. " |cff888888" .. ns:L("FBLOCK_SWAP_OFF_HINT") .. "|r")
			swapWhy = ("%s: told you"):format(key)
		end
	end
	swapWait = false
end
ns.ForeverSwapNotice = SwapNotice -- the offline check calls it
function ns.ForeverSwapWhy()
	return swapWhy
end

--- 28 Nov 2026: a new direction (ForeverDirection.lua) can change the keys (cls.dirKeys): rewrite and tell, out of combat.
function ns.ForeverBlockDirectionChanged()
	if InCombatLockdown and InCombatLockdown() then
		local once = CreateFrame("Frame")
		once:RegisterEvent("PLAYER_REGEN_ENABLED")
		once:SetScript("OnEvent", function(self)
			self:UnregisterAllEvents()
			RefreshExisting()
			pcall(SwapNotice)
		end)
	else
		RefreshExisting()
		pcall(SwapNotice)
	end
end

--- The "Swap keys" switch (Keys tab): store it, rewrite the placed macros (out of combat; in a fight right after it).
function ns.SetForeverKeySwap(on)
	ns.db = ns.db or {}
	if on then
		ns.db.foreverKeySwap = nil -- on = the default
	else
		ns.db.foreverKeySwap = false
	end
	if InCombatLockdown and InCombatLockdown() then
		local once = CreateFrame("Frame")
		once:RegisterEvent("PLAYER_REGEN_ENABLED")
		once:SetScript("OnEvent", function(self)
			self:UnregisterAllEvents()
			RefreshExisting()
		end)
	else
		RefreshExisting()
	end
end

--------------------------------------------------------------------------------
-- 30 Nov 2026 (Rob via Sparring 30-11: "Ik wil als kat gaan levelen, maar als ik een dungeon ga, wil ik als beer gaan
-- tanken … Dus er moet eigenlijk niet één vaste regel zijn." → on "MH follows what you do": "Ja"). The Druid's heal key
-- C goes back, in a fight, into the animal form you were in LAST before it: every form change out of a fight rewrites
-- "MH C" at once (EditMacro, out of combat only, as RefreshExisting does since 24 Nov). A change IN a fight cannot
-- (EditMacro is not allowed then): C keeps the form you started in; the tip says Ctrl-1/Ctrl-2.
-- GEMETEN: UPDATE_SHAPESHIFT_FORM is in Blizzard's Forever event list (tools/blizzard_events_snapshot.json); Rob's T1
-- (30 Nov) read GetBonusBarOffset/GetShapeshiftForm as plain numbers. Bonus bar 3 = Bear, 1/2 = Cat (ForeverBlock_Druid).
--------------------------------------------------------------------------------
local lastForm -- "bear" / "cat": the last animal form seen out of a fight (not saved: a login starts from the role)

local function AnimalForm()
	if not GetBonusBarOffset then
		return nil
	end
	local ok, o = pcall(GetBonusBarOffset)
	if not ok or type(o) ~= "number" or (issecretvalue and issecretvalue(o)) then
		return nil
	end
	return (o == 3 and "bear") or ((o == 1 or o == 2) and "cat") or nil
end

function ns.ForeverHealBackForm()
	-- 30 Nov 2026 (release check A1, GEMETEN in the code): only for a role that plays in a form. Before, one look at Cat
	-- Form out of a fight set lastForm for EVERY Druid, so a Restoration or Balance Druid's C never cast Healing Touch in
	-- a fight again (Rejuvenation, then Cat Form).
	local role = ns.ForeverRoleForm and ns.ForeverRoleForm()
	if not role then
		return nil
	end
	return lastForm or role
end

local function RewriteHealKeys(why)
	local cls = ClassTable()
	if not cls or (InCombatLockdown and InCombatLockdown()) then
		return
	end
	local f = AnimalForm()
	if f then
		lastForm = f
	end
	local done = {}
	for key, def in pairs(cls.keys or {}) do
		if def.formHeal and OwnMacro(key) then
			pcall(ns.ForeverEnsureMacro, key)
			done[#done + 1] = key
		end
	end
	if #done > 0 and type(ns.db) == "table" then
		-- for the build chat after a /reload (a module whose result is silence needs a way to see it, CLAUDE.md)
		ns.db.foreverHealBack = { back = ns.ForeverHealBackForm(), seen = lastForm, why = why, at = time and time() or 0,
			keys = table.concat(done, ","), btn = healBtnWhy }
	end
end

local hb = CreateFrame("Frame")
pcall(hb.RegisterEvent, hb, "UPDATE_SHAPESHIFT_FORM")
hb:RegisterEvent("PLAYER_REGEN_ENABLED")
hb:RegisterEvent("PLAYER_ENTERING_WORLD")
hb:SetScript("OnEvent", function(_, event)
	local _, token = UnitClass("player")
	if token ~= "DRUID" then
		return
	end
	-- at once, not after a timer: a form change right before a pull should still make it in before the fight starts
	RewriteHealKeys(event)
end)

-- New spell or rank → rewrite the macros, out of combat, once things settle.
local pending = false
local ev = CreateFrame("Frame")
ev:RegisterEvent("LEARNED_SPELL_IN_SKILL_LINE")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
-- 24 Nov 2026: a talent point (Mortal Strike) changes what key 3 casts. pcall, as in ForeverMacros.lua: an event the
-- client does not know would throw.
pcall(ev.RegisterEvent, ev, "TRAIT_CONFIG_UPDATED")
-- 24 Nov 2026 (Rob's Druid got Bear Form from its class quest: "ik heb net mijn beer vorm gehaald maar krijg deze spells
-- niet op mijn keys"): also on SPELLS_CHANGED, the event the key block's own "new for your block" question uses. Whether
-- LEARNED_SPELL_IN_SKILL_LINE fires for a spell a QUEST teaches is not measured; SPELLS_CHANGED fires for every change.
-- It comes in bursts, so one rewrite a second after the burst (EditMacro only runs when a body really changed).
ev:RegisterEvent("SPELLS_CHANGED")
-- 23 Dec 2026: the buff keys name your forms by their number on the form bar (AnimalForms); a new form moves them
pcall(ev.RegisterEvent, ev, "UPDATE_SHAPESHIFT_FORMS")
local queued = false
ev:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_REGEN_ENABLED" and swapWait then
		pcall(SwapNotice)
	end
	if event == "PLAYER_REGEN_ENABLED" and not pending then
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		pending = true
		return
	end
	pending = false
	if queued then
		return
	end
	if C_Timer and C_Timer.After then
		queued = true
		C_Timer.After(1, function()
			queued = false
			if InCombatLockdown and InCombatLockdown() then
				pending = true -- a fight began in that second: PLAYER_REGEN_ENABLED does it after
				return
			end
			RefreshExisting()
			pcall(SwapNotice)
		end)
	else
		RefreshExisting()
		pcall(SwapNotice)
	end
end)

--------------------------------------------------------------------------------
-- 2 Dec 2026 — old MH key block macros, cleaned up (Rob via Sparring 02-12, verbatim: "Ja, die mogen weggehaald worden.
-- En dit kan je nu bij mij doen. Maar hoe doen we dat zo meteen met de users die dit ook al hebben staan en een zooitje
-- hebben?"). For every player: a card in "New in this version" when there are any, and /mh macros clean.
-- ONLY a macro named exactly "MH <key>" or "MH <key> <tag>" where <key> is a key of a key block table (never "MH Mount",
-- "MH Smart Buff", "MH Smart Bless", "MH+ ..." or a player's own macro), and NEVER one that:
--   - stands on ANY action slot 1-180 of this character, by name (Rob's mouse keys 7/9 on bar 8 hold "MH SHIFT-X" and
--     "MH SHIFT-Z": GEMETEN in his macros-cache.txt, 2 Dec);
--   - this character's key block uses now (its own macro for a key that still needs one);
--   - carries ANOTHER character's tag (that character may still have it on its bars; we cannot see them from here).
-- ⚠️ An untagged account "MH <key>" (the old shared ones from before 27 Nov) that is on no bar HERE may still sit on an
-- alt's bars; that alt's key block then shows the place as missing and fills it again (KeyBlock "new for your block").
--------------------------------------------------------------------------------
local allKeys
local function AllBlockKeys()
	if allKeys then
		return allKeys
	end
	allKeys = {}
	local function add(t)
		for k in pairs(t or {}) do
			allKeys[k] = true
		end
	end
	for _, cls in pairs(ns.FOREVER_BLOCK_CLASSES or {}) do
		add(cls.keys)
		add(cls.keys12)
		if cls.noSwap then
			add(cls.noSwap.keys)
			add(cls.noSwap.keys12)
		end
		for _, d in pairs(cls.dirKeys or {}) do
			add(d.keys)
			add(d.keys12)
		end
	end
	return allKeys
end
ns.ForeverAllBlockKeys = AllBlockKeys -- 30 Dec 2026: ForeverHardcore.lua asks it BEFORE it takes spells off their keys

--- "MH SHIFT-X" -> "SHIFT-X", nil; "MH CTRL-R 28B" -> "CTRL-R", "28B"; anything else -> nil.
local function ParseBlockName(name)
	if type(name) ~= "string" or name:sub(1, 3) ~= "MH " then
		return nil
	end
	local rest = name:sub(4)
	local key, tag = rest:match("^(%S+) (%x%x%x)$")
	if not key then
		key = rest:match("^(%S+)$")
	end
	if key and AllBlockKeys()[key] then
		return key, tag
	end
	return nil
end
ns.ForeverParseBlockMacroName = ParseBlockName -- the offline check

local MAX_SLOT = 180

--- The old MH block macros this character may delete: { { idx, name } } (highest index first).
--- 🔴 2 Dec 2026, same day (Rob's Warrior said yes to the card and lost 10 SHARED account macros "MH 4", "MH CTRL-Q" …;
--- Sparring: another character may still have them on its bars): `shared` = also the untagged account macros from
--- before 27 Nov. Only on /mh macros clean shared, with a warning; the card and /mh macros clean never touch them.
--- What happens on that other character (AFGELEID, KeyBlock.lua r.1967): a button whose macro is gone reads as empty, so
--- the key block asks "New for your key block" (or fills it, in auto mode) and puts that character's OWN macro there.
local function OldMacros(shared)
	local out = {}
	if not (GetMacroInfo and GetNumMacros) then
		return out
	end
	local onBar = {}
	if GetActionInfo then
		for slot = 1, MAX_SLOT do
			local ok, kind = pcall(GetActionInfo, slot)
			if ok and kind == "macro" then
				local t = GetActionText and GetActionText(slot)
				if type(t) == "string" then
					onBar[t] = true
				end
			end
		end
	end
	local keep = {}
	local cls = ClassTable()
	if cls then
		for key, def in pairs(cls.keys or {}) do
			local body = Body(cls, key)
			if body and not PlainBody(def, body) then
				local idx = OwnMacro(key)
				if idx then
					keep[idx] = true
				end
			end
		end
	end
	local me = Tag()
	for i = MaxAcct() + MaxChar(), 1, -1 do
		local ok, name = pcall(GetMacroInfo, i)
		if ok and type(name) == "string" then
			local key, tag = ParseBlockName(name)
			local sharedOne = (i <= MaxAcct()) and not tag
			if key and not onBar[name] and not keep[i] and not (tag and tag ~= me) and (shared or not sharedOne) then
				out[#out + 1] = { idx = i, name = name }
			end
		end
	end
	return out
end

function ns.ForeverOldMacroCount()
	if not ns.IS_FOREVER then
		return 0
	end
	local ok, list = pcall(OldMacros)
	return ok and #list or 0
end

--- Delete them (out of combat). `say` = print the result; `shared` = also the old shared ones (see OldMacros).
--- @return how many were deleted.
function ns.ForeverMacroClean(say, shared)
	local p = "|cffffcc00Midnight Helper:|r "
	if InCombatLockdown and InCombatLockdown() then
		if say then
			print(p .. ns:L("FBLOCK_MCLEAN_COMBAT"))
		end
		return 0
	end
	if shared and say then
		print(p .. ns:L("FBLOCK_MCLEAN_SHARED_WARN"))
	end
	local list = OldMacros(shared)
	if #list == 0 then
		if say then
			print(p .. ns:L("FBLOCK_MCLEAN_NONE"))
		end
		return 0
	end
	local g0, c0 = GetNumMacros()
	local names = {}
	for _, m in ipairs(list) do -- highest index first, so the lower ones keep their number
		local ok, n = pcall(GetMacroInfo, m.idx)
		if ok and n == m.name then
			pcall(DeleteMacro, m.idx)
			names[#names + 1] = m.name
		end
	end
	local g1, c1 = GetNumMacros()
	local gone = ((g0 or 0) + (c0 or 0)) - ((g1 or 0) + (c1 or 0))
	if type(ns.db) == "table" then
		ns.db.foreverMacroCleanLast = { at = time and time() or 0, before = (g0 or 0) + (c0 or 0),
			after = (g1 or 0) + (c1 or 0), names = names }
	end
	if say then
		print(p .. ns:LN("FBLOCK_MCLEAN_DONE_FMT", gone, gone, table.concat(names, ", ")))
	end
	return gone
end

--------------------------------------------------------------------------------
-- 2 Dec 2026 (Rob via Sparring 02-12: "Ja, de Bouwchat mag de vraagtekens zo oplossen."; his words before: "dan zie ik
-- al die vraagtekens met MH erbij. Ik vind dat verwarrend"): no "MH …" label under MH's own key block buttons. GEMETEN
-- in Blizzard's Forever ActionButton.lua (ActionBarActionButtonMixin:Update, r.622): a macro button always shows its
-- macro name. A hook on each Blizzard button's Update empties that label for MH block macros only; every other macro
-- keeps its name. Cosmetic (a font string), never in the secure path.
--------------------------------------------------------------------------------
local BAR_BUTTONS = { "ActionButton", "MultiBarBottomLeftButton", "MultiBarBottomRightButton", "MultiBarRightButton",
	"MultiBarLeftButton", "MultiBar5Button", "MultiBar6Button", "MultiBar7Button" }
local function HideBlockName(btn)
	local a = btn and btn.action
	if not (a and btn.Name and GetActionInfo) then
		return
	end
	local ok, kind = pcall(GetActionInfo, a)
	if ok and kind == "macro" then
		local t = GetActionText and GetActionText(a)
		if ParseBlockName(t) then
			btn.Name:SetText("")
		end
	end
end
--------------------------------------------------------------------------------
-- 4 Dec 2026 (Rob via Sparring 04-12, first: "waarom zie ik spells die ik niet kan gebruiken in beer vorm ??"; on the
-- options: "Maar dit is inderdaad wat ik wil: dat als we in bear vorm gaan, die tijdelijk weg is."; after his fight
-- test: "Nee, dit gaat ook goed. Dat vakje wordt leeg, dus ik denk dat we de oplossing gevonden hebben."): an MH block
-- key that does NOTHING in your current form, stance or Stealth shows an empty square (icon alpha 0); back as soon as
-- it would do something again. Cosmetic like HideBlockName: the macro, the binding and the press stay the same.
-- GEMETEN by Rob that day: icon:SetAlpha(0) works in a fight too, no "Interface action blocked". GEMETEN in Blizzard's
-- Forever ActionButton.lua: Update() calls icon:Show() (so Hide would be undone) and never sets the icon's alpha.
-- The decision reads the macro itself, not the class table: every /cast, /castsequence, /use or /click line; a clause
-- counts as "can fire" unless each of its brackets has a bonusbar/nobonusbar part that is false NOW. Only that part is
-- judged (target, mouseover, combat … count as "could be true"), so the square only empties on form/stance/Stealth,
-- which the events below follow. Any other line (/petattack, /run …) = the key does something. Not on Bartender/ElvUI
-- buttons (BAR_BUTTONS only). /mh blockicons prints the decision per button.
--------------------------------------------------------------------------------
local function BonusPartTrue(part, offset)
	local neg, rest = part:match("^(n?o?)bonusbar(.*)$")
	if not neg or (neg ~= "" and neg ~= "no") then
		return nil -- not a bonusbar condition
	end
	local hit
	if rest == "" then
		hit = offset > 0
	else
		local list = rest:match("^:([%d/]+)$")
		if not list then
			return nil
		end
		hit = false
		for n in list:gmatch("%d+") do
			if tonumber(n) == offset then
				hit = true
			end
		end
	end
	if neg == "no" then
		hit = not hit
	end
	return hit
end

local function BracketCanFire(inner, offset)
	for part in (inner .. ","):gmatch("%s*([^,]*),") do
		if BonusPartTrue(part, offset) == false then
			return false
		end
	end
	return true
end

--- Can this macro line's argument fire in the current bonus bar? (only bonusbar parts are judged)
local function ArgCanFire(arg, offset)
	for clause in (arg .. ";"):gmatch("([^;]*);") do
		clause = clause:match("^%s*(.-)%s*$")
		if clause ~= "" then
			if clause:sub(1, 1) ~= "[" then
				return true -- no condition: always
			end
			local pos, anyTrue = 1, false
			while true do
				local s, e, inner = clause:find("^%[([^%]]*)%]", pos)
				if not s then
					break
				end
				if BracketCanFire(inner, offset) then
					anyTrue = true
				end
				pos = e + 1
			end
			local spell = clause:sub(pos):match("^%s*(.-)%s*$")
			if anyTrue and spell ~= "" then
				return true
			end
		end
	end
	return false
end

local ACTION_CMD = { ["/cast"] = true, ["/castsequence"] = true, ["/use"] = true, ["/click"] = true }

--- Does the macro body do nothing in this bonus bar? Returns true + a reason, or false + a reason.
local function BodyIdle(body, offset)
	if type(body) ~= "string" or body == "" then
		return false, "no macro text"
	end
	local seen = 0
	for line in (body .. "\n"):gmatch("([^\n]*)\n") do
		line = line:match("^%s*(.-)%s*$")
		if line ~= "" and line:sub(1, 1) ~= "#" then
			local cmd, arg = line:match("^(/%S+)%s*(.*)$")
			cmd = cmd and cmd:lower()
			if not (cmd and ACTION_CMD[cmd]) then
				return false, "other line: " .. line
			end
			seen = seen + 1
			if ArgCanFire(arg, offset) then
				return false, "can fire: " .. line
			end
		end
	end
	if seen == 0 then
		return false, "no action line"
	end
	return true, "nothing fits bonusbar " .. offset
end
ns.ForeverBlockBodyIdle = BodyIdle -- the offline check

local dimmed = {} -- buttons whose icon WE set to alpha 0 (we only ever undo our own change)
local lastIcon = {} -- btn -> { key, idle, why } for /mh blockicons

local function IconRule(btn)
	local a = btn and btn.action
	local icon = btn and btn.icon
	if not (a and icon and GetActionInfo) then
		return
	end
	local idle, key, why = false, nil, "not an MH block macro"
	local ok, kind = pcall(GetActionInfo, a)
	if ok and kind == "macro" then
		-- the macro by NAME: GetActionInfo's id for a macro may be the spell it shows, not the macro index (AFGELEID from
		-- newer clients; not measured on Forever), so it is not used
		local mname = GetActionText and GetActionText(a)
		key = ParseBlockName(mname)
		if key then
			local idx = GetMacroIndexByName and GetMacroIndexByName(mname)
			local body = GetMacroBody and idx and idx > 0 and GetMacroBody(idx)
			local offset = (GetBonusBarOffset and GetBonusBarOffset()) or 0
			idle, why = BodyIdle(body, offset)
		end
	end
	if idle then
		icon:SetAlpha(0)
		dimmed[btn] = true
	elseif dimmed[btn] then
		icon:SetAlpha(1)
		dimmed[btn] = nil
	end
	if key then
		lastIcon[btn] = { key = key, idle = idle, why = why }
	else
		lastIcon[btn] = nil
	end
end

local function OnButtonUpdate(btn)
	pcall(HideBlockName, btn)
	pcall(IconRule, btn)
end

local hooked = {}
local function HookButtons()
	for _, prefix in ipairs(BAR_BUTTONS) do
		for i = 1, 12 do
			local b = _G[prefix .. i]
			if b and not hooked[b] and type(b.Update) == "function" then
				hooksecurefunc(b, "Update", OnButtonUpdate)
				hooked[b] = true
				OnButtonUpdate(b)
			end
		end
	end
end

local function RecheckIcons()
	for b in pairs(hooked) do
		pcall(IconRule, b)
	end
end

--- 28 Dec 2026 (Ravage on 3 while you prowl): what the game says about "[stealth,bonusbar:1/2]" now, and which spell the
--- key's own macro picks. SecureCmdOptionParse is the game's own reading of the /cast line, so this is a measurement.
--- nil for a class without a prowl state.
local function ProwlLook()
	local cls = ClassTable()
	local cond
	for _, st in ipairs(cls and cls.states or {}) do
		cond = st.name == "prowl" and st.cond or cond
	end
	if not (cond and SecureCmdOptionParse) then
		return nil
	end
	local r = { at = time and time() or 0, bar = GetBonusBarOffset and GetBonusBarOffset() or nil,
		stealth = SecureCmdOptionParse("[stealth] yes; no"), state = SecureCmdOptionParse(cond .. " yes; no") }
	for key, def in pairs(cls.keys) do
		if def.prowl then
			local idx = OwnMacro(key)
			local body = idx and idx > 0 and GetMacroBody and GetMacroBody(idx)
			local line = body and body:match("\n/cast ([^\n]+)")
			r.key, r.casts = key, line and (SecureCmdOptionParse(line) or "nothing") or "no macro for this key"
			r.current = body and body == Body(cls, key) or false
		end
	end
	return r
end

--- Kept by itself on every change of Prowl or form, the last look with and without Prowl.
local prowlEv = CreateFrame("Frame")
pcall(prowlEv.RegisterEvent, prowlEv, "UPDATE_STEALTH")
pcall(prowlEv.RegisterEvent, prowlEv, "UPDATE_SHAPESHIFT_FORM")
prowlEv:SetScript("OnEvent", function()
	local ok, r = pcall(ProwlLook)
	if ok and r and type(ns.db) == "table" and (r.stealth == "yes" or r.bar == 1 or r.bar == 2) then
		ns.db.foreverProwlSeen = ns.db.foreverProwlSeen or {}
		ns.db.foreverProwlSeen[r.stealth == "yes" and "prowl" or "cat"] = r
	end
end)

--- /mh blockicons: per MH block button, empty or not, and why.
function ns.ForeverBlockIconReport()
	local out = { ("bonus bar now: %s; %d buttons hooked"):format(tostring(GetBonusBarOffset and GetBonusBarOffset()),
		(function()
			local n = 0
			for _ in pairs(hooked) do
				n = n + 1
			end
			return n
		end)()) }
	local okP, p = pcall(ProwlLook)
	if okP and p then
		out[#out + 1] = ("Prowl: [stealth] %s, in Cat Form with it: %s; key %s casts now: %s%s"):format(tostring(p.stealth),
			tostring(p.state), tostring(p.key), tostring(p.casts), p.current and "" or " (OLD macro, /reload out of a fight)")
	end
	RecheckIcons()
	local rows = {}
	for b, r in pairs(lastIcon) do
		rows[#rows + 1] = ("%s (%s): %s — %s"):format(r.key, b:GetName() or "?", r.idle and "EMPTY" or "shown", r.why)
	end
	table.sort(rows)
	for _, r in ipairs(rows) do
		out[#out + 1] = r
	end
	if #rows == 0 then
		out[#out + 1] = "no MH block macros on Blizzard's bars"
	end
	return out
end

local hk = CreateFrame("Frame")
hk:RegisterEvent("PLAYER_ENTERING_WORLD")
hk:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
hk:RegisterEvent("UPDATE_BONUS_ACTIONBAR")
hk:RegisterEvent("UPDATE_MACROS")
hk:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_ENTERING_WORLD" then
		pcall(HookButtons)
	end
	RecheckIcons()
end)

--------------------------------------------------------------------------------
-- 8 Dec 2026 (Rob, Shaman 20, mouse on Ctrl-3: "waarom heet dit nog mh ctrl-3 ??"). A block macro the game cannot name
-- shows only its macro name in the tooltip: a key whose spell is not learned yet (the macro is a bare "#showtooltip";
-- Shaman Ctrl-3 = Call of the Spirits, level 40, GEMETEN SpellLevels 1.60.1.71309) or a pet command (/petstay has no
-- spell). One MH line then says what the key is for. Only when the macro resolves no spell or item (GetMacroSpell /
-- GetMacroItem nil), so a normal block key keeps the game's own tooltip untouched.
--------------------------------------------------------------------------------
local function TrainerLevel(name, id)
	local best
	for _, list in pairs(ns.FOREVER_TRAINER_SPELLS or {}) do
		for _, e in ipairs(list) do
			if ((id and e.id == id) or e.n == name) and type(e.l) == "number" and (not best or e.l < best) then
				best = e.l
			end
		end
	end
	return best
end

-- A pet command in the client's own words (GEMETEN GlobalStrings 1.60.1.71309 deDE: PET "Begleiter", PET_ACTION_WAIT
-- "Bleiben", PET_ACTION_FOLLOW "Folgen", PET_ACTION_ATTACK "Angreifen"); the class table's English label is the fallback.
local PET_WORD = { ["/petstay"] = "PET_ACTION_WAIT", ["/petfollow"] = "PET_ACTION_FOLLOW", ["/petattack"] = "PET_ACTION_ATTACK" }

--- The tooltip line for a block key, or nil.
local function KeyHint(key)
	local cls = ClassTable()
	local def = cls and cls.keys and cls.keys[key]
	if type(def) ~= "table" then
		return nil
	end
	if def.cmd then
		local g = PET_WORD[def.cmd.text or ""]
		local word = g and _G[g]
		local label = (type(word) == "string" and type(_G.PET) == "string") and (_G.PET .. ": " .. word) or def.cmd.label
		return label and ns:L("FBLOCK_TIP_CMD_FMT"):format(label) or nil
	end
	local names = def.base or def.all or def.open
	local name = type(names) == "table" and names[1] or names
	if type(name) ~= "string" then
		return nil
	end
	local ids = IdsFor(name)
	local id = ids and ids[1]
	local shown = id and ClientName(id, name) or name
	if Known(name) then
		return ns:L("FBLOCK_TIP_KEY_FMT"):format(shown)
	end
	local lvl = TrainerLevel(name, id)
	if lvl then
		return ns:L("FBLOCK_TIP_SOON_FMT"):format(shown, lvl)
	end
	return ns:L("FBLOCK_TIP_SOON_NOLVL_FMT"):format(shown)
end
ns.ForeverBlockKeyHint = KeyHint -- for the scratch test

--- The key of an MH block macro name ("MH CTRL-3", or an account macro "MH CTRL-3 <tag>"), or nil.
local function KeyOfMacroName(name)
	if type(name) ~= "string" or (issecretvalue and issecretvalue(name)) then
		return nil
	end
	if name:sub(1, #MACRO_PREFIX) ~= MACRO_PREFIX then
		return nil
	end
	return name:sub(#MACRO_PREFIX + 1):match("^(%S+)")
end

local function ActionHint(slot)
	if not (GetActionInfo and GetActionText) then
		return nil
	end
	local kind = GetActionInfo(slot)
	if kind ~= "macro" then
		return nil
	end
	local name = GetActionText(slot)
	local key = KeyOfMacroName(name)
	if not key then
		return nil
	end
	local idx = GetMacroIndexByName and GetMacroIndexByName(name)
	if idx and idx > 0 and ((GetMacroSpell and GetMacroSpell(idx)) or (GetMacroItem and GetMacroItem(idx))) then
		return nil -- the game names it itself
	end
	return KeyHint(key)
end
ns.ForeverBlockActionHint = ActionHint -- for the scratch test

if GameTooltip and hooksecurefunc then
	hooksecurefunc(GameTooltip, "SetAction", function(tt, slot)
		local ok, hint = pcall(ActionHint, slot)
		if ok and hint then
			tt:AddLine(hint, 0.31, 0.76, 0.97, true)
			tt:Show()
		end
	end)
end
