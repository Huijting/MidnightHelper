local _, ns = ...

--[[
	ForeverFoodXP.lua — WoW Forever: "eat something, then kills give more XP", a tip in "Do this now".

	Rob, 30 Dec 2026 (via Sparring 30-12): "Ja, de twee en daarna één." The idea was seen in MageKit; nothing taken from it.

	GEMETEN 30 Dec 2026, Forever DB2 1.60.1.71619:
	  - 108 of the 126 foods in ns.FOREVER_CONSUMABLES.food (and 4 that were missing there) say "Additionally, experience
	    gained from kills is increased by 5%" ($@spelldesc1243969). The 18 others do not: `xp = false` in the data.
	  - every Well Fed aura of those foods lasts 900000 ms = 15 minutes; you must eat for 10 seconds while seated.
	  - conjured mage food (aura 433 "Food") has no such text: it is not in the list, so it never counts.
	  - 1243969 "Well Fed XP Boost" itself carries the hidden-aura flag, so the client most likely never shows it to an
	    addon (AFGELEID). The decision therefore looks at the visible Well Fed buffs; 1243969 is only printed by /mh food.
	Every other food buff also keeps this silent, with or without the XP text: eating again would replace it.

	A tip, not a to-do: it never opens the window by itself (the buff is gone every 15 minutes).

	30 Dec 2026, later (Rob via Sparring 30-12, after seeing the tip: "maar eigenlijk ... staat dat er best wel klein op.
	Is het niet handiger om dan een knop te maken met de mogelijkheid om die knop ook uit te schakelen, net zoals we
	eigenlijk met alle andere dingen doen?"): the same food also on the big missing-buff icon (MissingBuff.lua), as the
	LAST entry, one click = eat it. One decision (Decide) for the tip and the button. Its own switch, on by default
	(Sparring's advice, not Rob's words); the tip stays either way.
	Unreadable is not "absent": one buff we may not read = silent. /mh food prints every reading, the decision and why.
]]

if not ns.IS_FOREVER then
	return
end

local PREFIX = "|cffffcc00Midnight Helper:|r "
local XP_AURA = 1243969
local WELL_FED = 1248406
-- What you have on you WHILE eating or drinking: 433 Food, 430 Drink, 1248380 Nutritious Food, 1249914 Nutritious Drink.
-- Every rank has its own id, so they are matched by the client's own name.
local BUSY = { 433, 430, 1248380, 1249914 }
-- Buffs a class has nothing to gain from; that food is only named when there is no other. Mixed classes: no preference.
local CASTER = { [1248421] = true, [1249520] = true, [1249926] = true, [1249927] = true } -- Int, spell damage, Spi, healing
local PHYSICAL = { [1248420] = true, [1248422] = true, [1249519] = true } -- Agi, Str, attack power
local USELESS = { WARRIOR = CASTER, ROGUE = CASTER, MAGE = PHYSICAL, PRIEST = PHYSICAL, WARLOCK = PHYSICAL }

local function Secret(v)
	return issecretvalue and issecretvalue(v) or false
end

local function SpellName(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and type(n) == "string" and not Secret(n) and n ~= "" then
			return n
		end
	end
	return nil
end

local function ItemName(id)
	if C_Item and C_Item.GetItemNameByID then
		local ok, n = pcall(C_Item.GetItemNameByID, id)
		if ok and type(n) == "string" and not Secret(n) and n ~= "" then
			return n
		end
	end
	return nil
end

local function Count(id)
	local get = (C_Item and C_Item.GetItemCount) or GetItemCount
	if not get then
		return 0
	end
	local ok, n = pcall(get, id)
	return ok and type(n) == "number" and not Secret(n) and n or 0
end

local function MaxLevel()
	local ok, m = pcall(function()
		return GetMaxPlayerLevel and GetMaxPlayerLevel()
	end)
	return ok and type(m) == "number" and m > 0 and m or 60
end

local foodIDs -- every food buff id of the data, built once
local function FoodIDs()
	if not foodIDs then
		foodIDs = {}
		local food = ns.FOREVER_CONSUMABLES and ns.FOREVER_CONSUMABLES.food or {}
		for _, k in ipairs({ "auras", "auras_util", "auras_other" }) do
			for _, id in ipairs(food[k] or {}) do
				foodIDs[id] = true
			end
		end
	end
	return foodIDs
end

--- One look at your buffs. @return "fed" | "busy" | "none" | nil (nil = not readable), detail
local function ReadBuffs()
	local A = ns.Aura
	if not (A and A.ForEachPlayerBuff and A.Trusted) then
		return nil, "no aura reading"
	end
	local ids, fedName, busy = FoodIDs(), SpellName(WELL_FED), {}
	if not fedName then
		return nil, "the client gives no name for Well Fed"
	end
	for _, id in ipairs(BUSY) do
		local n = SpellName(id)
		if n then
			busy[n] = true
		end
	end
	local state, detail, hidden = nil, nil, 0
	local ran = A.ForEachPlayerBuff(function(aura)
		local id, name = aura.spellId, aura.name
		if Secret(id) or Secret(name) then
			hidden = hidden + 1
			return false
		end
		if ids[id] or name == fedName then
			state, detail = "fed", ("%s (%s)"):format(tostring(name), tostring(id))
			return true
		end
		if busy[name] then
			state, detail = "busy", ("%s (%s)"):format(tostring(name), tostring(id))
		end
		return false
	end)
	if state then
		return state, detail -- seeing it is proof
	end
	if not ran then
		return nil, "the client refused the look at your buffs"
	end
	if hidden > 0 then
		return nil, ("%d of your buffs hidden by the client"):format(hidden)
	end
	if not A.Trusted() then
		return nil, "buffs are secret right now"
	end
	return "none", "no food buff"
end

--- The food to name. @return entry or nil, how many kinds of XP food you carry that your level can eat, how many too high
local function PickFood(level)
	local food = ns.FOREVER_CONSUMABLES and ns.FOREVER_CONSUMABLES.food
	local class = UnitClass and select(2, UnitClass("player"))
	local useless = USELESS[class or ""] or {}
	local best, bestRank, kinds, tooHigh = nil, nil, 0, 0
	for _, e in ipairs(food and food.items or {}) do
		if e.xp ~= false and Count(e.item) > 0 then
			if level < (e.lvl or 1) then
				tooHigh = tooHigh + 1
			else
				kinds = kinds + 1
				local rank = (e.util and 2) or (useless[e.aura] and 1) or 0
				if not best or rank < bestRank then -- equal rank: the list order, best first
					best, bestRank = e, rank
				end
			end
		end
	end
	return best, kinds, tooHigh
end

--- THE decision, for the tip and for the button. @return the food (entry with .item) and its name, or nil; then why
local function Decide()
	if ns.IsCalm then
		local calm, why = ns.IsCalm()
		if not calm then
			return nil, nil, tostring(why)
		end
	elseif InCombatLockdown and InCombatLockdown() then
		return nil, nil, "in a fight"
	end
	if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then
		return nil, nil, "you are dead"
	end
	local level = UnitLevel and UnitLevel("player")
	if type(level) ~= "number" or Secret(level) or level < 1 then
		return nil, nil, "level unreadable (silent on purpose)"
	end
	if level >= MaxLevel() then
		return nil, nil, "max level, XP buffs do nothing"
	end
	if IsXPUserDisabled then
		local ok, off = pcall(IsXPUserDisabled)
		if ok and off then
			return nil, nil, "you switched XP off"
		end
	end
	local pick, _, tooHigh = PickFood(level)
	if not pick then
		return nil, nil, tooHigh > 0 and "the XP food in your bags needs a higher level" or "no XP food in your bags"
	end
	local state, detail = ReadBuffs()
	if state == nil then
		return nil, nil, tostring(detail) .. " (silent on purpose)"
	elseif state == "fed" then
		return nil, nil, "you already have " .. tostring(detail)
	elseif state == "busy" then
		return nil, nil, "you are eating or drinking: " .. tostring(detail)
	end
	local name = ItemName(pick.item)
	if not name then
		return nil, nil, ("the client does not know the name of item %d yet"):format(pick.item)
	end
	return pick, name, ("no food buff, %s (%d) in your bags"):format(name, pick.item)
end

--- The tip in Do this now, or nil plus the reason it stays silent.
function ns.ForeverFoodXPLine()
	local pick, name, why = Decide()
	if not pick then
		return nil, why
	end
	return ns:L("FFOOD_XP_FMT"):format(SpellName(WELL_FED), name), why
end

--- The switch of the button only (Quiet helpers "Food for extra XP" and right-click on the icon). On unless switched off.
function ns.IsForeverFoodButtonOn()
	return not (type(ns.db) == "table" and ns.db.foreverFoodButton == false)
end

function ns.SetForeverFoodButton(on)
	if type(ns.db) == "table" then
		ns.db.foreverFoodButton = on and true or false
	end
	if ns.UpdateMissingBuff then
		ns.UpdateMissingBuff()
	end
end

local function ItemIcon(id)
	local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if info then
		local ok, _, _, _, _, icon = pcall(info, id)
		if ok and icon then
			return icon
		end
	end
	return "Interface\\Icons\\INV_Misc_QuestionMark"
end

--- The entry for the missing-buff icon (same shape as ForeverBuffs.lua's), or nil. Second value: why (not).
function ns.ForeverFoodButtonEntry()
	if not ns.IsForeverFoodButtonOn() then
		return nil, "you switched the food button off"
	end
	-- As with the weapon stones and the pet: on a mount or a flight you would not stop for it.
	if (IsMounted and IsMounted()) or (UnitOnTaxi and UnitOnTaxi("player")) then
		return nil, "you are on a mount or a flight"
	end
	local pick, name, why = Decide()
	if not pick then
		return nil, why
	end
	return { food = true, item = pick.item, name = name, icon = ItemIcon(pick.item), showCombat = false }, why
end

--- /mh food: every reading, the decision and why; stored for Rob's test.
function ns.ForeverFoodXPSlash()
	local level = UnitLevel and UnitLevel("player") or 0
	local line, why = ns.ForeverFoodXPLine()
	local state, detail = ReadBuffs()
	local pick, kinds, tooHigh = PickFood(level)
	local boost = ns.Aura and ns.Aura.HasPlayerAura and ns.Aura.HasPlayerAura(XP_AURA)
	local desc
	if C_Spell and C_Spell.GetSpellDescription then
		local ok, d = pcall(C_Spell.GetSpellDescription, XP_AURA)
		desc = ok and type(d) == "string" and not Secret(d) and d ~= "" and d or nil
	end
	print(PREFIX .. "food and XP — what the client lets us read:")
	print(("  level %s of %d; food buff: %s — %s"):format(tostring(level), MaxLevel(), tostring(state or "? (unreadable)"),
		tostring(detail)))
	print(("  XP food in your bags: %d kind(s) for your level, %d for later; would name: %s"):format(kinds, tooHigh,
		pick and ("%s (%d)"):format(ItemName(pick.item) or "?", pick.item) or "nothing"))
	-- "no" here proves nothing: the game most likely hides this one from addons.
	print(("  hidden XP buff %d: %s; its text: %s"):format(XP_AURA, boost and "|cff40c040seen|r" or "not seen (says nothing)",
		desc or "none"))
	print(("  \"Do this now\": %s — %s"):format(line and "|cff40c040shows a tip|r" or "silent", tostring(why)))
	if line then
		print("  " .. line)
	end
	-- The button: what the icon really shows, not only what it should show.
	local entry, whyB = ns.ForeverFoodButtonEntry()
	local iconOn = ns.IsMissingBuffEnabled and ns.IsMissingBuffEnabled()
	if ns.UpdateMissingBuff then
		pcall(ns.UpdateMissingBuff)
	end
	local place = ns.MissingBuffFoodPlace and ns.MissingBuffFoodPlace()
	local button
	if place == "big" then
		button = "|cff40c040on the big icon|r — " .. tostring(whyB)
	elseif place then
		button = "|cff40c040small, next to the big icon|r — first: " .. tostring(place)
	elseif not iconOn then
		button = "not shown — the missing-buff icon itself is off"
	else
		button = "not shown — " .. (entry and "wanted, but the icon does not show it (please report)" or tostring(whyB))
	end
	print("  food button: " .. button)
	if type(ns.db) == "table" then
		ns.db.foreverFoodProbe = { button = place or "none", buttonWhy = whyB, buttonOn = ns.IsForeverFoodButtonOn(), at = time and time() or 0, level = level, state = state or "unreadable", detail = detail,
			kinds = kinds, tooHigh = tooHigh, item = pick and pick.item, boost = boost and true or "not seen", desc = desc,
			decision = line and "line" or "silent", why = why }
		print("  saved in SavedVariables (foreverFoodProbe) — /reload writes it to disk.")
	end
end
