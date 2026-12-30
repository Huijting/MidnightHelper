local _, ns = ...

--[[
	ForeverProfGuide.lua — WoW Forever: a short card per profession, on top of the "Profession trainers" window, and
	"room for a main profession" for "Do this now".

	Rob, 12 Nov 2026 (O26; via sparring, verbatim): "A, eerst klein". Source for every line:
	docs/forever/BEROEPEN_2026-11-12.md (mh-research, Forever 1.60.1.70888). Rules from sparring, kept here:
	  - GEMETEN, said plainly: what the profession does (Wowhead Forever tooltips), main or secondary (DB2 SkillLine),
	    the tool where it was measured, the rank caps 75/150/225/300 and the skill for the next rank (50/125/200).
	  - Player guides (Warcraft Tavern), always said as such: "pairs with", the character level per rank, and for the
	    secondary professions what comes after skill 150 (book, then quest). That trainers teach them to 150 is ALSO in
	    MH's own trainer data (ForeverProfTrainerSpots.lua, max = 150), so that part is said plainly.
	  - Left out because the research marks it AFGELEID or not measured: costs (3 of 12), Fishing's caps (no maximum in its
	    tooltip), a tool line for Leatherworking ("none in the recipes measured") and First Aid, the tool NAMES for
	    Enchanting and Engineering (their localized names were not measured), and Cooking's campfire (that is Camping,
	    version B).
	  - Not in this version: Camping, which profession fits a direction, Poisons, recipes. (Comprehension: since 19 Nov
	    2026, CompCard below, mages only.)
	The trainer-title note (a "Journeyman" trainer teaches up to 75) is GEMETEN in ForeverProfTrainerSpots.lua's own
	notes (Wowhead, 8 Nov) and the research (Kylanna Windwhisper).
	Names the player sees: professions through ns.ForeverProfName (the client's own), tools through the vendor list
	(item names from the client).
]]

if not ns.IS_FOREVER then
	return
end

local PRIMARY = { ALCHEMY = true, BLACKSMITHING = true, ENCHANTING = true, ENGINEERING = true, HERBALISM = true,
	LEATHERWORKING = true, MINING = true, SKINNING = true, TAILORING = true }

-- tool = ForeverVendors.lua category key (button "Where to buy" + the client's item name); toolText = a sentence key
-- instead of a named tool; pairs = profession keys the guides pair it with.
local INFO = {
	ALCHEMY = { pairs = { "HERBALISM" }, toolText = "FPROFG_TOOL_NONE_FIXED" },
	BLACKSMITHING = { pairs = { "MINING" }, tool = "hammer" },
	-- 30 Nov 2026 (Rob via Sparring: "Ja, jouw advies."): camp features and what comes at 150/225/300 (extra lines below).
	ENCHANTING = { pairs = { "TAILORING" }, toolText = "FPROFG_TOOL_SOME", extra = { "FPROFG_CAMP_ENCHANTING",
		"FPROFG_LATER_ENCHANTING" } },
	ENGINEERING = { pairs = { "MINING" }, toolText = "FPROFG_TOOL_SOME" },
	HERBALISM = { pairs = { "ALCHEMY" }, toolText = "FPROFG_TOOL_NONE" },
	LEATHERWORKING = { pairs = { "SKINNING" } },
	MINING = { pairs = { "BLACKSMITHING", "ENGINEERING" }, tool = "mining" },
	SKINNING = { pairs = { "LEATHERWORKING" }, tool = "skinning" },
	TAILORING = { pairs = { "ENCHANTING" }, toolText = "FPROFG_TOOL_NONE" },
	COOKING = { pairs = { "FISHING" }, secondary = true },
	FIRSTAID = { secondary = true },
	FISHING = { pairs = { "COOKING" }, tool = "fishing", secondary = true, noCaps = true },
}

local HEAD, GREY = "|cffffcc66", "|cff9d9d9d"

--- How many main professions this character has, read two ways; nil when they disagree (then we say nothing).
--- (1) GetProfessions' first two slots (the client's own main-profession slots; that Forever keeps that order is
--- AFGELEID), (2) the main professions MH recognises by skill line (ns.ForeverMyProfessions).
function ns.ForeverPrimaryCount()
	local mine = ns.ForeverMyProfessions and ns.ForeverMyProfessions() or {}
	local byKey = 0
	for k in pairs(mine) do
		if PRIMARY[k] then
			byKey = byKey + 1
		end
	end
	local bySlot
	if GetProfessions then
		local ok, p1, p2 = pcall(GetProfessions)
		if ok then
			bySlot = (p1 and 1 or 0) + (p2 and 1 or 0)
		end
	end
	if bySlot == nil then
		return nil, ("GetProfessions unreadable; by skill line %d"):format(byKey)
	end
	if bySlot ~= byKey then
		return nil, ("the two readings disagree (slots %d, skill lines %d)"):format(bySlot, byKey)
	end
	return byKey, ("slots %d = skill lines %d"):format(bySlot, byKey)
end

--------------------------------------------------------------------------------
-- Comprehension, the mage's own scroll skill (19 Nov 2026; Rob via sparring: "En dat comprehensive kaartje. Ik heb
-- inmiddels inderdaad de knop gevonden. Maar dit verrast mij. En ik heb het ook nergens bij ons in onze add-on gezien.").
-- Only what is MEASURED (GEMETEN Forever DB2 1.60.1.70959 unless said): SkillLine 3012, mage only, from level 6
-- (SkillRaceClassInfo 2551); Comprehend Scroll 1296017 at the mage trainer, level 6 (MH's trainer data); 17 untranslated
-- scrolls with RequiredSkill 3012 at skill 1 / 15 / 50 / 175 (ItemSparse, list below); Study 1302508: a library, a
-- Light Feather, 1 hour (Wowhead tooltip, docs/forever/BEROEPEN_2026-11-12.md). The General tab of the spellbook: where
-- Rob found it (his report, 19 Nov). Left out: what each scroll does, the decipher time (sources disagree; DB2 cast
-- index 1), how fast the skill rises, and which city has a library (one guide only).
--------------------------------------------------------------------------------
ns.FOREVER_COMP_SCROLLS = { 211780, 211785, 211786, 211787, 211784, 211853, 211854, 211855, 213543, 213544, 213545,
	213546, 213547, 281015, 281016, 281017, 281018 }
ns.FOREVER_COMP_SPELLS = { 1296017, 1309965, 1309973, 1310029, 1310030 } -- Comprehend Scroll, every id (ForeverSpellIds)

-- 21 Nov 2026 (Rob via sparring: "Ja, graag" — show WHERE a suitable library is for Study, and where Light Feathers are).
-- mh-research, GEMETEN: Study 1302508 needs spell focus 2309 "Library" (SpellCastingRequirements; no area, no faction
-- rule), 1 Light Feather (17056), 1 h cooldown (SpellCooldowns 3600000). The focus objects are server-side, so not in
-- DB2. Places with player reports: Stormwind Mage Tower at Garion Wendell (npc 211033) and Undercity Magic Quarter inner
-- ring at Owen Thadd (npc 211022) — Wowhead Forever comments + 4 guides (Nov 2026). Coordinates = the librarians'
-- Wowhead Forever spawns (no HandyNotes/Zygor entry, grep with a positive control). Names per client: Wowhead tooltips.
-- Left out (one source only): the Royal Library in Stormwind Keep, Dalaran. Light Feather: NO vendor found (two guides
-- say so; Wowhead's "Sold by" could not be read): it drops from birds and harpies.
local LIB_NAMES = {
	[211033] = { en = "Garion Wendell", ruRU = "Гэрион Уэнделл" },
	[211022] = { en = "Owen Thadd", ptBR = "Adélio Tadeu", ruRU = "Оуэн Тадд" },
}
do
	local loc = GetLocale and GetLocale() or "enUS"
	local function N(id)
		return LIB_NAMES[id][loc] or LIB_NAMES[id].en
	end
	ns.FOREVER_LIBRARY_SPOTS = {
		{ kind = "library", npc = 211033, name = N(211033), side = "A", map = 1453, x = 48.9, y = 86.5 },
		{ kind = "library", npc = 211022, name = N(211022), side = "H", map = 1458, x = 73.6, y = 33.0 },
	}
end
ns.FOREVER_STUDY_SPELL, ns.FOREVER_LIGHT_FEATHER = 1302508, 17056

--- The library line for the card, Do this now and the Study tooltip: "Library: Garion Wendell, Stormwind City, 340 yd".
function ns.ForeverStudyLibraryLine()
	local rows = ns.ForeverVendorFindRows and ns.ForeverVendorFindRows("library") or {}
	local r = rows[1]
	if not r then
		return nil
	end
	local dist = r.dist and ((ns.ForeverTrainerDistance and ns.ForeverTrainerDistance(math.floor(r.dist + 0.5)))
		or ("%d yd"):format(math.floor(r.dist + 0.5))) or ns:L("FVEND_OTHER_CONT")
	return ns:L("FPROFG_STUDY_LIB_FMT"):format(tostring(r.name), tostring(r.zone), dist), r
end

--- "Light Feather: you have N. Not sold by vendors: it drops from birds and harpies."
function ns.ForeverStudyFeatherLine()
	local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
	local n = 0
	if fn then
		local ok, c = pcall(fn, 17056, true)
		n = ok and tonumber(c) or 0
	end
	local name = (ns.ForeverItemLinkText and ns.ForeverItemLinkText(17056))
		or (C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(17056)) or "Light Feather"
	return ns:L("FPROFG_STUDY_FEATHER_FMT"):format(name, n), n
end

-- The Study spell's own tooltip gets the same two lines (TooltipDataProcessor, like the other Forever item lines).
if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType
	and Enum.TooltipDataType.Spell then
	TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Spell, function(tooltip, data)
		-- 6 Dec 2026 (player via Discord): Forever's damage meter shows spell tooltips with a SECRET id in combat;
		-- comparing it errored ("attempt to compare field 'id' (a secret number value)"). Check first, compare after.
		if tooltip ~= GameTooltip or type(data) ~= "table" then
			return
		end
		local id = data.id
		if type(id) ~= "number" or (issecretvalue and issecretvalue(id)) or id ~= 1302508 then
			return
		end
		pcall(function()
			local lib = ns.ForeverStudyLibraryLine()
			if lib then
				tooltip:AddLine(lib, 1, 0.82, 0, true)
			end
			tooltip:AddLine((ns.ForeverStudyFeatherLine()), 0.8, 0.8, 0.8, true)
			tooltip:Show()
		end)
	end)
end

function ns.ForeverKnowsComprehend()
	for _, id in ipairs(ns.FOREVER_COMP_SPELLS) do
		if IsPlayerSpell and select(2, pcall(IsPlayerSpell, id)) == true then
			return true
		end
		if IsSpellKnown and select(2, pcall(IsSpellKnown, id)) == true then
			return true
		end
	end
	return false
end

--- How many untranslated scrolls are in your bags, and the first one's id.
function ns.ForeverCompScrollsCarried()
	local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
	if not fn then
		return 0
	end
	local n, first = 0, nil
	for _, id in ipairs(ns.FOREVER_COMP_SCROLLS) do
		local ok, c = pcall(fn, id)
		c = ok and tonumber(c) or 0
		if c > 0 then
			n = n + c
			first = first or id
		end
	end
	return n, first
end

--------------------------------------------------------------------------------
-- The scroll button (30 Dec 2026, Rob via Sparring 30-12: "Kan een mage ook een knop krijgen waarmee hij ze automatisch
-- kan aanklikken, net zoals food buffs en andere buffs die we hebben?"). The missing-buff icon (MissingBuff.lua) offers
-- the next untranslated scroll from your bags, after your class buffs and the food. One click = Comprehend Scroll on one
-- scroll; the player clicks every time. This block only decides WHICH scroll and why (not); /mh scrolls prints it.
-- GEMETEN Forever DB2 1.60.1.71619: the skill each scroll needs (ItemSparse RequiredSkillRank, table below), 1296017 is
-- instant and targets an item (SpellTargetRestrictions 16, like Disenchant 13262); the four other ids take 5 s. That
-- 1296017 starts one of those four on the scroll: AFGELEID. C_SkillInfo.GetSkillLineInfoByID is in the Forever API docs;
-- that it answers for this class skill: not measured, /mh scrolls says so.
--------------------------------------------------------------------------------
ns.FOREVER_COMP_NEED = { [211780] = 1, [211785] = 1, [211786] = 1, [211787] = 1,
	[211784] = 15, [211853] = 15, [211854] = 15, [211855] = 15,
	[213543] = 50, [213544] = 50, [213545] = 50, [213546] = 50, [213547] = 50,
	[281015] = 175, [281016] = 175, [281017] = 175, [281018] = 175 }
local COMP_SPELL, COMP_LINE = 1296017, 3012
local MAX_TRIES, REST_SEC, TRY_SEC = 3, 300, 8

local function CompSecret(v)
	return issecretvalue and issecretvalue(v) or false
end

--- Your Comprehension skill with its temporary bonus (Scroll of Comprehension: +15, spell 435563), or nil; then why (not),
--- and the bonus on its own. `rank` is without the bonus: Blizzard's own skills window adds `modifier` to it (GEMETEN,
--- Camelot/SkillsFrame.lua). That the server counts the bonus for a scroll: not measured; if not, the 3 failed clicks
--- below let that scroll rest.
function ns.ForeverCompRank()
	local S = C_SkillInfo
	if not S then
		return nil, "this client has no C_SkillInfo"
	end
	local function Rank(info)
		local r = type(info) == "table" and info.rank
		if type(r) ~= "number" or CompSecret(r) or r <= 0 then
			return nil
		end
		local m = info.modifier
		m = type(m) == "number" and not CompSecret(m) and m or 0
		return r + m, m
	end
	if S.GetSkillLineInfoByID then
		local ok, info = pcall(S.GetSkillLineInfoByID, COMP_LINE)
		local r, m = Rank(ok and info)
		if r then
			return r, "by skill id", m
		end
	end
	if S.GetNumSkillLines and S.GetSkillLineInfo then
		local okN, n = pcall(S.GetNumSkillLines)
		for i = 1, (okN and type(n) == "number" and not CompSecret(n) and n or 0) do
			local ok, info = pcall(S.GetSkillLineInfo, i)
			if ok and type(info) == "table" and not CompSecret(info.skillID) and info.skillID == COMP_LINE then
				local r, m = Rank(info)
				if r then
					return r, "from the skill list", m
				end
			end
		end
	end
	return nil, "the client gives no number for skill " .. COMP_LINE
end

local tries, resting, pendingTry = {}, {}, {} -- per item id: failed clicks, rest until (GetTime), a click being watched

local function CompName(item, link)
	local nm = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(item)
	if type(nm) ~= "string" or nm == "" or CompSecret(nm) then
		nm = type(link) == "string" and not CompSecret(link) and link:match("%[(.-)%]") or nil
	end
	return nm ~= "" and nm or nil
end

--- Look through your own bags. @return the scroll to do now (or nil), and what was seen.
--- Skill unreadable = only the scrolls that need skill 1: whoever knows the spell can do those.
local function PickScroll()
	local seen = { total = 0, ready = 0, hard = 0, locked = 0, resting = 0, lowest = nil }
	seen.rank, seen.rankWhy, seen.bonus = ns.ForeverCompRank()
	if not (C_Container and C_Container.GetContainerNumSlots and C_Container.GetContainerItemInfo) then
		return nil, seen
	end
	local now = GetTime and GetTime() or 0
	local best, bestTries
	for bag = 0, (NUM_BAG_SLOTS or 4) do
		local okN, n = pcall(C_Container.GetContainerNumSlots, bag)
		for slot = 1, (okN and tonumber(n) or 0) do
			local okI, info = pcall(C_Container.GetContainerItemInfo, bag, slot)
			local id = okI and type(info) == "table" and info.itemID
			local need = id and not CompSecret(id) and ns.FOREVER_COMP_NEED[id]
			if need then
				seen.total = seen.total + 1
				if need > (seen.rank or 1) then
					seen.hard = seen.hard + 1
					seen.lowest = math.min(seen.lowest or need, need)
				elseif (resting[id] or 0) > now then
					seen.resting = seen.resting + 1
				else
					seen.ready = seen.ready + 1
					local t = tries[id] or 0
					if info.isLocked then
						seen.locked = seen.locked + 1
					-- Fewest failed clicks first, so one stubborn scroll never blocks the rest; then the easiest; then bag order.
					elseif not best or t < bestTries or (t == bestTries and need < best.need) then
						best = { item = id, bag = bag, slot = slot, need = need, icon = info.iconFileID,
							name = CompName(id, info.hyperlink) or ("item " .. id) }
						bestTries = t
					end
				end
			end
		end
	end
	return best, seen
end

--- The switch of the scrolls only (Quiet helpers, and right-click on the icon). On unless switched off (Sparring's advice).
function ns.IsForeverScrollButtonOn()
	return not (type(ns.db) == "table" and ns.db.foreverScrollButton == false)
end

function ns.SetForeverScrollButton(on)
	if type(ns.db) == "table" then
		ns.db.foreverScrollButton = on and true or false
	end
	if ns.UpdateMissingBuff then
		ns.UpdateMissingBuff()
	end
end

local function CanScroll()
	if select(2, UnitClass("player")) ~= "MAGE" then
		return false, "only mages have Comprehend Scroll"
	end
	if not ns.IsForeverScrollButtonOn() then
		return false, "you switched the scroll button off"
	end
	if not ns.ForeverKnowsComprehend() then
		return false, "you do not know Comprehend Scroll yet"
	end
	return true
end

local function WhyNone(seen)
	if seen.total == 0 then
		return "no untranslated scroll in your bags"
	elseif seen.locked > 0 then
		return "the scroll is in use right now"
	elseif seen.resting > 0 then
		return ("%d scroll(s) failed %d times: they rest for 5 minutes"):format(seen.resting, MAX_TRIES)
	elseif not seen.rank then
		return ("your skill cannot be read, and these scrolls need more than 1 (lowest: %d)"):format(seen.lowest or 0)
	end
	return ("too hard: your skill is %d, the easiest needs %d"):format(seen.rank, seen.lowest or 0)
end

--- The entry for the missing-buff icon (same shape as the food's), or nil. Second value: why (not).
function ns.ForeverScrollButtonEntry()
	local can, whyNot = CanScroll()
	if not can then
		return nil, whyNot
	end
	if ns.IsCalm then
		local calm, why = ns.IsCalm()
		if not calm then
			return nil, tostring(why)
		end
	elseif InCombatLockdown and InCombatLockdown() then
		return nil, "in a fight"
	end
	if (IsMounted and IsMounted()) or (UnitOnTaxi and UnitOnTaxi("player")) then
		return nil, "you are on a mount or a flight"
	end
	local pick, seen = PickScroll()
	if not pick then
		return nil, WhyNone(seen)
	end
	return { scroll = true, spell = COMP_SPELL, item = pick.item, bag = pick.bag, slot = pick.slot, name = pick.name,
		left = seen.ready, icon = pick.icon or "Interface\\Icons\\INV_Misc_QuestionMark", showCombat = false },
		("bag %d slot %d, needs %d, your skill %s"):format(pick.bag, pick.slot, pick.need, tostring(seen.rank or "unreadable"))
end

--- For Do this now: does the icon offer a scroll (now, or as soon as the fight or the ride is over), and how many?
function ns.ForeverScrollIconOffers()
	if not (CanScroll() and ns.IsMissingBuffEnabled and ns.IsMissingBuffEnabled()) then
		return false, 0
	end
	local pick, seen = PickScroll()
	return pick ~= nil, seen.ready
end

local function CountOf(item)
	local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
	local ok, c = pcall(fn, item)
	return ok and tonumber(c) or 0
end

-- A cast that began is not a failed click, also when the scroll is still there afterwards: you walked away, or it
-- backfired (warcraft.wiki.gg 24 Nov 2026: you turn into a sheep and keep the scroll). An interrupted cast lets go of the
-- scroll without a bag change, so the icon looks again.
local lastStart = -1000
if select(2, UnitClass("player")) == "MAGE" then
	local castEv = CreateFrame("Frame")
	pcall(castEv.RegisterUnitEvent, castEv, "UNIT_SPELLCAST_START", "player")
	pcall(castEv.RegisterUnitEvent, castEv, "UNIT_SPELLCAST_INTERRUPTED", "player")
	castEv:SetScript("OnEvent", function(_, event)
		if event == "UNIT_SPELLCAST_START" then
			lastStart = GetTime and GetTime() or 0
		elseif C_Timer and C_Timer.After then
			C_Timer.After(0.3, function()
				if ns.UpdateMissingBuff then
					ns.UpdateMissingBuff()
				end
			end)
		end
	end)
	ns._mhScrollCastFrame = castEv -- offline test
end

--- MissingBuff.lua calls this after a click on a scroll. No cast began and still as many of them 8 seconds later = that
--- click failed: the next scroll goes first, and after 3 failures this one rests for 5 minutes.
function ns.ForeverScrollClicked(item)
	if pendingTry[item] or not (C_Timer and C_Timer.After) then
		return
	end
	local before = CountOf(item)
	local at = GetTime and GetTime() or 0
	pendingTry[item] = true
	C_Timer.After(TRY_SEC, function()
		pendingTry[item] = nil
		if CountOf(item) < before or (lastStart >= at - 0.5 and lastStart <= at + 2) then
			tries[item] = nil
		else
			tries[item] = (tries[item] or 0) + 1
			if tries[item] >= MAX_TRIES then
				tries[item] = nil
				resting[item] = (GetTime and GetTime() or 0) + REST_SEC
				C_Timer.After(REST_SEC + 1, function()
					ns.UpdateMissingBuff()
				end)
			end
		end
		ns.UpdateMissingBuff()
	end)
end

--- /mh scrolls: every reading, which scroll the icon picks, else why not. Stored for Rob's test.
function ns.ForeverScrollSlash()
	local P = "|cffffcc00Midnight Helper:|r "
	local pick, seen = PickScroll()
	local entry, why = ns.ForeverScrollButtonEntry()
	if ns.UpdateMissingBuff then
		pcall(ns.UpdateMissingBuff)
	end
	local place = ns.MissingBuffPlace and ns.MissingBuffPlace("scroll")
	print(P .. "untranslated scrolls and Comprehend Scroll:")
	print(("  you know the spell: %s; Comprehension: %s (%s)"):format(ns.ForeverKnowsComprehend() and "yes" or "no",
		seen.rank and (tostring(seen.rank) .. ((seen.bonus or 0) ~= 0 and (" (with a bonus of %d)"):format(seen.bonus) or ""))
			or "|cffff8040unreadable, only scrolls that need 1|r", tostring(seen.rankWhy)))
	print(("  in your bags: %d; you can read now: %d; too hard: %d; resting after 3 failed clicks: %d"):format(seen.total,
		seen.ready, seen.hard, seen.resting))
	print("  next: " .. (pick and ("%s (%d), needs %d, bag %d slot %d, failed clicks %d"):format(pick.name, pick.item,
		pick.need, pick.bag, pick.slot, tries[pick.item] or 0) or "none"))
	local shown
	if place == "big" then
		shown = "|cff40c040on the big icon|r — " .. tostring(why)
	elseif place then
		shown = "|cff40c040small, next to the big icon|r — first: " .. tostring(place)
	elseif not (ns.IsMissingBuffEnabled and ns.IsMissingBuffEnabled()) then
		shown = "not shown — the missing-buff icon itself is off"
	else
		shown = "not shown — " .. (entry and "wanted, but the icon does not show it (please report)" or tostring(why))
	end
	print("  scroll button: " .. shown)
	if type(ns.db) == "table" then
		ns.db.foreverScrollProbe = { at = time and time() or 0, rank = seen.rank or "unreadable", bonus = seen.bonus, rankWhy = seen.rankWhy,
			total = seen.total, ready = seen.ready, hard = seen.hard, resting = seen.resting, item = pick and pick.item,
			place = place or "none", why = why, on = ns.IsForeverScrollButtonOn() }
		print("  saved in SavedVariables (foreverScrollProbe) — /reload writes it to disk.")
	end
end

--- The skill's name as this client shows it (C_TradeSkillUI, like ForeverProfName), English when it does not say.
function ns.ForeverCompName()
	if C_TradeSkillUI and C_TradeSkillUI.GetTradeSkillDisplayName then
		local ok, nm = pcall(C_TradeSkillUI.GetTradeSkillDisplayName, 3012)
		if ok and type(nm) == "string" and nm ~= "" and not (issecretvalue and issecretvalue(nm)) then
			return nm
		end
	end
	return "Comprehension"
end

--- The name of the spellbook's first tab as this client shows it (Rob found the spell in "General"), else GENERAL.
function ns.ForeverSpellbookGeneralTab()
	if C_SpellBook and C_SpellBook.GetSpellBookSkillLineInfo then
		local ok, line = pcall(C_SpellBook.GetSpellBookSkillLineInfo, 1)
		local nm = ok and type(line) == "table" and line.name
		if type(nm) == "string" and nm ~= "" and not (issecretvalue and issecretvalue(nm)) then
			return nm
		end
	end
	return (type(GENERAL) == "string" and GENERAL ~= "" and GENERAL) or "General"
end

local function CompCard()
	local spell = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(1296017)) or "Comprehend Scroll"
	-- The example scroll by its client name (item 211780, GEMETEN ItemSparse: "Scroll: KWYJIBO" in English).
	local example = (C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(211780)) or "Scroll: KWYJIBO"
	local L = { ns:L("FPROFG_COMP_DOES_FMT"):format(example) }
	if ns.ForeverKnowsComprehend() then
		L[#L + 1] = ns:L("FPROFG_COMP_KNOWN_FMT"):format(spell)
	else
		L[#L + 1] = ns:L("FPROFG_COMP_LEARN_FMT"):format(spell)
	end
	L[#L + 1] = ns:L("FPROFG_COMP_USE_FMT"):format(spell, ns.ForeverSpellbookGeneralTab())
	L[#L + 1] = ns:L("FPROFG_COMP_TIERS")
	local study = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(1302508)) or "Study"
	-- Light Feather = item 17056 (GEMETEN ItemSparse); its name from the client, English until it is cached.
	local feather = (C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(17056)) or "Light Feather"
	L[#L + 1] = ns:L("FPROFG_COMP_STUDY_FMT"):format(study, feather)
	-- 21 Nov 2026: where the library is and how you get feathers (Find → In town → Library sets the arrow).
	local lib = ns.ForeverStudyLibraryLine()
	if lib then
		L[#L + 1] = lib
	end
	L[#L + 1] = (ns.ForeverStudyFeatherLine())
	local n = ns.ForeverCompScrollsCarried()
	if n > 0 then
		L[#L + 1] = "|cff8fd47a" .. ns:L("FPROFG_COMP_CARRY_FMT"):format(n) .. "|r"
	end
	local out = {}
	for i, s in ipairs(L) do
		out[#out + 1] = (i == 1) and (HEAD .. s .. "|r") or ("- " .. s)
	end
	return table.concat(out, "\n")
end

--- The card text for one profession, and the vendor key for its tool (or nil).
function ns.ForeverProfCard(key)
	if key == "COMPREHENSION" then
		return CompCard(), nil
	end
	local info = INFO[key]
	if not info then
		return nil
	end
	local mine = ns.ForeverMyProfessions and ns.ForeverMyProfessions() or {}
	local L = {}
	L[#L + 1] = ns:L("FPROFG_DOES_" .. key)
	if PRIMARY[key] then
		local s = ns:L("FPROFG_KIND_MAIN")
		local n = ns.ForeverPrimaryCount()
		if n then
			s = s .. " " .. ns:L("FPROFG_MAIN_HAVE_FMT"):format(n)
		end
		L[#L + 1] = s
	else
		L[#L + 1] = ns:L("FPROFG_KIND_SECONDARY")
	end
	if info.tool then
		local toolName = ns.ForeverVendorItemName and ns.ForeverVendorItemName(info.tool)
		if toolName then
			L[#L + 1] = ns:L("FPROFG_TOOL_FMT"):format(toolName)
		end
	elseif info.toolText then
		L[#L + 1] = ns:L(info.toolText)
	end
	if info.pairs then
		local names = {}
		for _, p in ipairs(info.pairs) do
			names[#names + 1] = ns.ForeverProfName and ns.ForeverProfName(p, mine) or p
		end
		L[#L + 1] = ns:L("FPROFG_PAIRS_FMT"):format(table.concat(names, " / "))
	end
	for _, k in ipairs(info.extra or {}) do
		L[#L + 1] = ns:L(k)
	end
	if not info.noCaps then
		L[#L + 1] = ns:L("FPROFG_CAPS")
	end
	local m = mine[key]
	if m and m.rank and m.maxRank and not info.noCaps then
		if m.maxRank < 300 and m.rank >= m.maxRank - 25 then
			L[#L + 1] = ns:L("FPROFG_YOU_READY_FMT"):format(m.rank, m.maxRank)
		elseif m.maxRank < 300 then
			L[#L + 1] = ns:L("FPROFG_YOU_NEXT_FMT"):format(m.rank, m.maxRank, m.maxRank - 25)
		else
			L[#L + 1] = ns:L("FPROFG_YOU_FMT"):format(m.rank, m.maxRank)
		end
	end
	if info.secondary then
		L[#L + 1] = ns:L("FPROFG_SECONDARY_150")
	elseif not info.noCaps then
		L[#L + 1] = ns:L("FPROFG_LEVELS")
	end
	local out = {}
	for i, s in ipairs(L) do
		out[#out + 1] = (i == 1) and (HEAD .. s .. "|r") or ("- " .. s)
	end
	out[#out + 1] = GREY .. ns:L("FPROFG_TITLE_NOTE") .. "|r"
	return table.concat(out, "\n"), info.tool
end
