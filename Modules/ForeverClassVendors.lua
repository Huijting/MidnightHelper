local _, ns = ...

--[[
	ForeverClassVendors.lua — WoW Forever: class reagents and ammunition — what you need, how many you have, and the
	nearest seller with the arrow.
	Rob, 27 Nov 2026, via Sparring 27-11, verbatim: "nr 4 ja" (idea 4 in docs/IDEEEN.md; Pathfinder Forever is All
	Rights Reserved: only the idea, own code; MMOBoom is not a source).

	Data: ForeverClassVendorData.lua (tools/forever_classvendors.py): which reagent each class spell uses and from which
	level (Blizzard DB2, GEMETEN; 0 of 23 spells off), the ammo per level (DB2), and the vendors (Zygor's lists).
	  Reagents: only for a spell you KNOW (IsPlayerSpell); for ranked spells (Rebirth, Gift of the Wild) the highest
	    rank you know decides the item. 0 in your bags = a to-do in Do this now; fewer than LOW = a tip.
	  Ammo: only with a bow or crossbow (arrows) or a gun (bullets) in your ranged slot. The best ammo for your level
	    (ItemSparse RequiredLevel). Fewer than one stack (200, ItemSparse VendorStackCount) = a tip, none = a to-do.
	    Whether Forever really uses up ammo: Zygor's own guide says so (GEMETEN in Zygor), in the game NOT measured.
	  Sellers: Find / /mh vendor reagent | arrows | bullets (a rogue's Flash Powder: /mh vendor thief, the same vendors,
	    GEMETEN by mh-research in QuestieDB: 18 of 18).
	LOW = 5 is MH's own choice (AFGELEID), not a game number.
	Switch: Quiet helpers "Class reagents and ammo in Do this now" / /mh vendor reagents on|off (default on).
	/mh vendor check prints the decision and the reason (a module that can stay quiet needs that, CLAUDE.md).
]]

if not ns.IS_FOREVER then
	return
end

local LOW = 5
local STACK = 200
local lastWhy = "not checked yet"

function ns.IsForeverClassVendLineOn()
	return not (type(ns.db) == "table" and ns.db.foreverClassVendLine == false)
end

function ns.SetForeverClassVendLine(on)
	ns.db = ns.db or {}
	if on then
		ns.db.foreverClassVendLine = nil -- on = the default
	else
		ns.db.foreverClassVendLine = false
	end
	if ns.ForeverDoNowUpdate then
		pcall(ns.ForeverDoNowUpdate)
	end
end

local function Readable(v)
	return v ~= nil and not (issecretvalue and issecretvalue(v))
end

local function Count(id)
	local f = (C_Item and C_Item.GetItemCount) or GetItemCount
	if not f then
		return 0
	end
	local ok, n = pcall(f, id)
	return (ok and Readable(n) and tonumber(n)) or 0
end

local function Knows(spell)
	if IsPlayerSpell then
		local ok, k = pcall(IsPlayerSpell, spell)
		if ok and Readable(k) and k then
			return true
		end
	end
	if IsSpellKnown then
		local ok, k = pcall(IsSpellKnown, spell)
		return ok and Readable(k) and k == true
	end
	return false
end

local function ItemName(id)
	if C_Item and C_Item.GetItemNameByID then
		local ok, n = pcall(C_Item.GetItemNameByID, id)
		if ok and type(n) == "string" and n ~= "" and Readable(n) then
			return n
		end
	end
	if C_Item and C_Item.RequestLoadItemDataByID then
		pcall(C_Item.RequestLoadItemDataByID, id)
	end
	return nil
end

local function SpellName(id)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, id)
		if ok and type(n) == "string" and n ~= "" and Readable(n) then
			return n
		end
	end
	if GetSpellInfo then
		local ok, n = pcall(GetSpellInfo, id)
		if ok and type(n) == "string" and n ~= "" and Readable(n) then
			return n
		end
	end
	return "#" .. tostring(id)
end

--- "arrows", "bullets" or nil: what your ranged weapon shoots (slot 18; bow 2 / crossbow 18 = arrows, gun 3 = bullets).
function ns.ForeverAmmoKind()
	if not GetInventoryItemID then
		return nil
	end
	local ok, id = pcall(GetInventoryItemID, "player", 18)
	if not (ok and type(id) == "number" and Readable(id)) then
		return nil
	end
	local f = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if not f then
		return nil
	end
	local okI, _, _, _, _, _, class, sub = pcall(f, id)
	if not okI or class ~= 2 then
		return nil
	end
	if sub == 2 or sub == 18 then
		return "arrows"
	elseif sub == 3 then
		return "bullets"
	end
	return nil
end

--- 28 Nov 2026 (Fable check via Sparring 28-11): ALL ammo of your kind, not only the four shop sorts. Before, a hunter
--- with Thorium Shells, Crafted Light Shot or Forever's own Swiftfeather Arrow read "Out of ammo (0 left)" and got the
--- big alert. Every item in your bags (and the ammo slot) with item class 6 (Projectile), subclass 2 (Arrow) or 3
--- (Bullet), GEMETEN in DB2 Item 71139 (46 ammo items); the shop list is added too, for a bag that is not readable yet.
local AMMO_SUB = { arrows = 2, bullets = 3 }
function ns.ForeverAmmoHave(kind)
	local want = AMMO_SUB[kind or ""]
	if not want then
		return 0
	end
	local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	-- 2nd return (1 Dec 2026, controleronde Hunter A T5 + B T6, Sparring for Rob: option a): the ammo you actually use, for
	-- the supplies line's name and icon: what sits in the ammo slot, else the kind you carry most of. nil = none at all.
	local seen, have, slotId, mostId, mostN = {}, 0, nil, nil, 0
	local function add(id)
		if type(id) ~= "number" or seen[id] then
			return
		end
		seen[id] = true
		local n = Count(id)
		have = have + n
		if n > mostN then
			mostId, mostN = id, n
		end
	end
	local numSlots = (C_Container and C_Container.GetContainerNumSlots) or GetContainerNumSlots
	local itemId = (C_Container and C_Container.GetContainerItemID) or GetContainerItemID
	if numSlots and itemId and info then
		for bag = 0, (NUM_BAG_SLOTS or 4) do
			local okN, n = pcall(numSlots, bag)
			for slot = 1, (okN and tonumber(n)) or 0 do
				local okI, id = pcall(itemId, bag, slot)
				if okI and type(id) == "number" and Readable(id) and not seen[id] then
					local okX, _, _, _, _, _, class, sub = pcall(info, id)
					if okX and class == 6 and sub == want then
						add(id)
					end
				end
			end
		end
	end
	if GetInventoryItemID and info then -- the ammo slot (0)
		local okA, id = pcall(GetInventoryItemID, "player", 0)
		if okA and type(id) == "number" and Readable(id) then
			local okX, _, _, _, _, _, class, sub = pcall(info, id)
			if okX and class == 6 and sub == want then
				slotId = id
				add(id)
			end
		end
	end
	for _, row in ipairs((ns.FOREVER_AMMO or {})[kind] or {}) do
		add(row[1])
	end
	if slotId and Count(slotId) == 0 then
		slotId = nil -- the slot keeps showing a stack you used up
	end
	return have, slotId or mostId
end

--- The tier (1-4) of the best ammo your level can use, and that item.
function ns.ForeverAmmoTier(kind)
	local list = ns.FOREVER_AMMO and ns.FOREVER_AMMO[kind or ns.ForeverAmmoKind() or "arrows"] or {}
	local level = (UnitLevel and UnitLevel("player")) or 1
	-- Two lines on purpose (30 Nov 2026): `local tier, item = 1, …` read as "item id 1" to the C2 check (data_check.py).
	local tier = 1
	local item = list[1] and list[1][1]
	for i, row in ipairs(list) do
		if level >= row[2] then
			tier, item = i, row[1]
		end
	end
	return tier, item
end

--- The nearest seller of a Find category ("reagent", "arrows", "bullets", "thief"): its Find row, or nil.
local function Nearest(key)
	if not ns.ForeverVendorFindRows then
		return nil
	end
	local ok, rows = pcall(ns.ForeverVendorFindRows, key)
	return ok and type(rows) == "table" and rows[1] or nil
end

local function SellerText(row)
	if not row then
		return ns:L("FCVEND_NO_SELLER")
	end
	return ns:L("FCVEND_SELLER_FMT"):format(row.name or "?", row.zone or "?",
		row.dist and (ns.ForeverTrainerDistance and ns.ForeverTrainerDistance(row.dist) or ("%d yd"):format(row.dist))
		or ns:L("FVEND_OTHER_CONT"))
end

-- 1 Dec 2026 late (controleronde Paladin A T4; Rob via Sparring 01-12: "advies"): reagents you do not need while
-- levelling. Symbol of Divinity 17033 (Divine Intervention) and Symbol of Kings 21177 (Greater Blessings) never turn red
-- or orange, get no "buy more" line and no run-out alert. The supplies line still shows how many you have.
-- 2 Dec 2026 (review round B T7): the Paladin text calls only the Symbol of Kings raid-only; Divine Intervention is
-- optional by the controleronde's choice ("advies"), not by that text.
local OPTIONAL_REAGENT = { [17033] = true, [21177] = true }

--- The reagents your known spells need: { item, spell, have } per item (one per item, the first spell that needs it).
local function Needs()
	local _, token = UnitClass("player")
	local out, seen = {}, {}
	for _, g in ipairs((ns.FOREVER_CLASS_REAGENTS or {})[token or ""] or {}) do
		local pick
		for _, row in ipairs(g) do
			if Knows(row[1]) and not (ns.ForeverHardcoreOff and ns.ForeverHardcoreOff(row[1])) then
				pick = row
				if g.mode ~= "rank" then
					break
				end
			end
		end
		if pick and not seen[pick[2]] then
			seen[pick[2]] = true
			out[#out + 1] = { item = pick[2], spell = pick[1], have = Count(pick[2]) }
		end
	end
	return out, token
end

--- For Do this now: { text, key, now = true for a to-do } per line. key = the Find category of the seller.
function ns.ForeverClassVendorLines()
	if not ns.IsForeverClassVendLineOn() then
		lastWhy = "switched off (/mh vendor reagents on)"
		return {}
	end
	local out, why = {}, {}
	local needs, token = Needs()
	local key = (token == "ROGUE") and "thief" or "reagent"
	local seller
	for _, n in ipairs(needs) do
		local name = ItemName(n.item) or ("#" .. n.item)
		if OPTIONAL_REAGENT[n.item] then
			-- no line: not needed while levelling (see OPTIONAL_REAGENT)
		elseif n.have == 0 then
			seller = seller or Nearest(key)
			out[#out + 1] = { text = ns:L("FCVEND_NONE_FMT"):format(name, SpellName(n.spell), SellerText(seller),
				"/mh vendor " .. key), key = key, now = true, name = name, item = n.item }
		elseif n.have < LOW then
			seller = seller or Nearest(key)
			out[#out + 1] = { text = ns:L("FCVEND_LOW_FMT"):format(n.have, name, SellerText(seller), "/mh vendor " .. key),
				key = key }
		end
		why[#why + 1] = ("%s %d"):format(name, n.have)
	end
	local kind = ns.ForeverAmmoKind()
	if kind then
		local have = ns.ForeverAmmoHave(kind)
		local _, best = ns.ForeverAmmoTier(kind)
		local name = best and (ItemName(best) or ("#" .. best)) or "?"
		-- Warrior / Rogue: a tip only under 20 (same choice as the supplies line below, 1 Dec 2026).
		local _, cls = UnitClass("player")
		local limit = (cls == "WARRIOR" or cls == "ROGUE") and 20 or STACK
		if have < limit then
			local row = Nearest(kind)
			out[#out + 1] = { text = ns:L(have == 0 and "FCVEND_AMMO_NONE_FMT" or "FCVEND_AMMO_LOW_FMT"):format(have, name,
				SellerText(row), "/mh vendor " .. kind), key = kind, now = have == 0,
				name = name, item = best }
		end
		why[#why + 1] = ("%s: %d (best for your level: %s)"):format(kind, have, name)
	else
		why[#why + 1] = "no bow, crossbow or gun in your ranged slot"
	end
	lastWhy = (#needs == 0 and "no class reagent for a spell you know; " or "") .. table.concat(why, ", ")
		.. ("; %d line(s)"):format(#out)
	return out
end

--- 1 Dec 2026 (Rob via Sparring 01-12, verbatim: "... onderin, waar ook de gear en hoeveel plaatsen vrij we hebben en
--- het geld staat, aangeven hoeveel soul charts [Soul Shards] we hebben ... of hoeveel pijlen of kogels ... Of eigenlijk
--- voor alle soorten classes die iets belangrijks hebben"; "En ja op je vraag over die region-regel onderin"):
--- what your class uses NOW and how many you have, for the bottom of Do this now. Only what this character uses: the
--- reagents of spells you know (Needs above), ammo with a bow, crossbow or gun, and a warlock's Soul Shards from level
--- 10 (Drain Soul, the first shard spell, comes at 10: SpellLevels, see ForeverHowToPlay.lua). Same switch as the lines.
--- { item, name, have, state = "red" | "low" | "ok", key = Find category or nil, kind = "shard" | "reagent" | "ammo" }
--- red = none; low = under LOW (5; Hunter ammo: under one stack, 200; Warrior/Rogue ammo: under 20). AFGELEID limits, MH's own choice.
local SOUL_SHARD = 6265 -- ItemSparse wowf 70862, docs/forever/CLIENT_NAMES_FOREVER_2026-11-07.md
-- { spell, item }. 1 Dec 2026 (Sparring 01-12 for Rob, vaste ja): also Shaman Water Breathing 131 -> Shiny Fish Scales
-- 17057 and Water Walking 546 -> Fish Oil 17058 (SpellReagents wowf 71139, GEMETEN by mh-research 1 Dec): no vendor sells
-- them (drops, skinning, fishing; GATEN_SHAM_DRUID_2026-12-01.md), so no seller click either.
-- MAGE (1 Dec 2026, controleronde Mage A T6 + B T7; Sparring for Rob: "ja"): Slow Fall 130 -> Light Feather 17056
-- (SpellReagents, GEMETEN by B), shown once you know Slow Fall; no seller click.
-- PRIEST (same day, controleronde Priest A T1 + B F1): Levitate 1706 -> Light Feather 17056 (SpellReagents, level 34).
-- 3rd field = a hint key for the tooltip when the row is red/orange (Shaman: controleronde A T2 + B T1, "optie a").
-- ROGUE (1 Dec 2026 late, controleronde Rogue B T7; Rob via Sparring 01-12: "advies"): Blinding Powder gets a hint that
-- you make it yourself (Poisons, from Fadeleaf); before, a red powder showed only "Click: the nearest sellers" (Thieves'
-- Tools sellers, who do not sell it).
local MADE_SUPPLIES = { ROGUE = { { 2094, 5530, "FDONOW_SUP_MAKE_BLIND" } },
	SHAMAN = { { 131, 17057, "FDONOW_SUP_LOOT_HINT" }, { 546, 17058, "FDONOW_SUP_LOOT_HINT" } }, MAGE = { { 130, 17056 } },
	PRIEST = { { 1706, 17056 } } }
function ns.ForeverClassSupplies()
	if not ns.IsForeverClassVendLineOn() then
		return {}
	end
	local out = {}
	local _, token = UnitClass("player")
	local level = (UnitLevel and UnitLevel("player")) or 1
	if token == "WARLOCK" and level >= 10 then
		local n = Count(SOUL_SHARD)
		out[#out + 1] = { item = SOUL_SHARD, name = ItemName(SOUL_SHARD) or "Soul Shard", have = n,
			state = (n == 0) and "red" or "ok", kind = "shard" }
	end
	local key = (token == "ROGUE") and "thief" or "reagent"
	for _, n in ipairs((Needs())) do
		-- Ankh 17030 (1 Dec 2026, controleronde Shaman A T3; Sparring for Rob): Reincarnation has a 1-hour cooldown, so
		-- orange only at 1, red at 0 (under 5 was too strict).
		local low = (n.item == 17030) and 2 or LOW
		-- 1 Dec 2026 late (controleronde Druid B T4; Sparring for Rob: "advies"): a red or orange seed says what it is for.
		local hint = (n.item >= 17034 and n.item <= 17038) and "FDONOW_SUP_REBIRTH_HINT" or nil
		out[#out + 1] = { item = n.item, name = ItemName(n.item) or ("#" .. n.item), have = n.have,
			state = (OPTIONAL_REAGENT[n.item] and "ok") or (n.have == 0 and "red") or (n.have < low and "low") or "ok",
			key = key, kind = "reagent", hint = hint }
	end
	-- Reagents you make or find yourself (no seller, so not in FOREVER_CLASS_REAGENTS, whose lines name the nearest seller):
	-- only on this line, without a click. Blind 2094 -> Blinding Powder 5530 (SpellReagents wowf 71139, GEMETEN 1 Dec).
	for _, x in ipairs(MADE_SUPPLIES[token or ""] or {}) do
		if Knows(x[1]) then
			local n = Count(x[2])
			out[#out + 1] = { item = x[2], name = ItemName(x[2]) or ("#" .. x[2]), have = n,
				state = (n == 0 and "red") or (n < LOW and "low") or "ok", kind = "reagent", hint = x[3] }
		end
	end
	local kind = ns.ForeverAmmoKind()
	if kind then
		local have, using = ns.ForeverAmmoHave(kind)
		local _, best = ns.ForeverAmmoTier(kind)
		-- The ammo you use (ammo slot, else the kind you carry most of); only with none at all the best for your level.
		best = using or best
		out[#out + 1] = { item = best, name = best and (ItemName(best) or ("#" .. best)) or kind, have = have,
			-- Hunter (1 Dec 2026 late, controleronde Hunter B T6; Rob via Sparring 01-12: "advies"): red only at 0, orange
			-- under one stack (200). Before, red under 200 turned red after the first shot of a fresh stack.
			state = (have == 0 and "red") or (have < STACK and "low") or "ok", key = kind, kind = "ammo" }
		-- 1 Dec 2026 (controleronde Warrior A T2 + B; Sparring for Rob: "ja"): a Warrior or Rogue only shoots to pull, so
		-- one stack (200) is a Hunter number. For them: red at 0, orange under 20 (MH's own limit, AFGELEID), no stack hint.
		if token == "WARRIOR" or token == "ROGUE" then
			local e = out[#out]
			e.state = (have == 0 and "red") or (have < 20 and "low") or "ok"
			e.puller = true
		end
	end
	return out
end

function ns.ForeverClassVendorWhy()
	pcall(ns.ForeverClassVendorLines)
	return lastWhy
end

--------------------------------------------------------------------------------
-- 27 Nov 2026, the alert (Rob via Sparring 27-11: "… dat je een melding krijgt als je de laatste 50 aan gaat beginnen
-- of iets" → on the plan: "ja"): when your ammo drops to the limit (50) or a reagent for a spell you know to its limit
-- (3), ONE big message in the middle of the screen with a sound — ns.FireAccessibleAlert, the same door as every MH
-- alert (its own cooldown included; a refused alert is tried again when that cooldown is over). Not again for that
-- thing until you were above the limit once more. In a fight it waits until the fight is over. Limits adjustable and
-- the alert has its own switch (players choose): Quiet helpers "Alert when ammo or reagents run out",
-- /mh vendor alert on|off, /mh vendor alert ammo <0-1000>, /mh vendor alert reagent <0-20>.
--------------------------------------------------------------------------------
local PREFIX = "|cffffcc00Midnight Helper:|r "
local alertWhy = "not checked yet"
local warned, pending = {}, false

local function AlertSettings()
	ns.db = ns.db or {}
	local s = type(ns.db.foreverRunOut) == "table" and ns.db.foreverRunOut or {}
	ns.db.foreverRunOut = s
	if s.on == nil then s.on = true end
	if s.ammoAt == nil then s.ammoAt = 50 end
	if s.reagentAt == nil then s.reagentAt = 3 end
	return s
end

local function InFight()
	return (InCombatLockdown and InCombatLockdown()) or (UnitAffectingCombat and UnitAffectingCombat("player") == true)
end

local CheckRunOut
--- Everything at or under its limit that was not announced yet: { key, text, seller key }.
local function Due(s)
	local out = {}
	local kind = ns.ForeverAmmoKind()
	if kind then
		local have = ns.ForeverAmmoHave(kind)
		if have > s.ammoAt then
			warned.ammo = nil
		elseif not warned.ammo then
			out[#out + 1] = { key = "ammo", text = ns:L("FCVEND_ALERT_AMMO_FMT"):format(have), vend = kind }
		end
	end
	local needs, token = Needs()
	for _, n in ipairs(needs) do
		if n.have > s.reagentAt or OPTIONAL_REAGENT[n.item] then
			warned[n.item] = nil
		elseif not warned[n.item] then
			out[#out + 1] = { key = n.item, text = ns:L("FCVEND_ALERT_REAGENT_FMT"):format(ItemName(n.item) or ("#" .. n.item),
				n.have), vend = (token == "ROGUE") and "thief" or "reagent" }
		end
	end
	return out
end

CheckRunOut = function()
	local s = AlertSettings()
	if not s.on then
		alertWhy = "switched off (/mh vendor alert on)"
		return
	end
	local due = Due(s)
	if #due == 0 then
		pending = false
		alertWhy = ("nothing at or under the limits (ammo %d, reagent %d)"):format(s.ammoAt, s.reagentAt)
		return
	end
	if InFight() then
		pending = true -- PLAYER_REGEN_ENABLED tries again
		alertWhy = ("%d to tell, in a fight: waits until it is over"):format(#due)
		return
	end
	local parts = {}
	for _, d in ipairs(due) do
		parts[#parts + 1] = d.text
	end
	local big = table.concat(parts, "  ·  ")
	local fired, wait = false, nil
	if ns.FireAccessibleAlert then
		fired, wait = ns.FireAccessibleAlert(big, true, 6)
	end
	if not fired then
		pending = true
		alertWhy = ("another MH alert just showed: tries again in %.0f s"):format(wait or 2)
		if C_Timer and C_Timer.After then
			C_Timer.After((wait or 2) + 0.2, function()
				pcall(CheckRunOut)
			end)
		end
		return
	end
	pending = false
	for _, d in ipairs(due) do
		warned[d.key] = true
	end
	print(PREFIX .. big .. "; " .. SellerText(Nearest(due[1].vend)) .. ". |cff888888" .. ns:L("FCVEND_ALERT_OFF_HINT") .. "|r")
	alertWhy = ("told you: %s"):format(big)
end

function ns.IsForeverRunOutAlertOn()
	return AlertSettings().on
end

function ns.SetForeverRunOutAlert(on)
	AlertSettings().on = on and true or false
	warned = {}
end

--- /mh vendor alert [on | off | ammo <n> | reagent <n>]; true = it was an alert command.
function ns.ForeverRunOutSlash(arg)
	local s = AlertSettings()
	if arg == "alert on" or arg == "alert off" then
		ns.SetForeverRunOutAlert(arg == "alert on")
		print(PREFIX .. ns:L(arg == "alert on" and "FCVEND_ALERT_ON" or "FCVEND_ALERT_OFF"))
		return true
	end
	local what, n = (arg or ""):match("^alert (%a+) (%d+)$")
	if what == "ammo" or what == "reagent" then
		n = tonumber(n)
		if what == "ammo" then
			s.ammoAt = math.max(0, math.min(1000, n))
		else
			s.reagentAt = math.max(0, math.min(20, n))
		end
		warned = {}
		print(PREFIX .. ns:L("FCVEND_ALERT_AT_FMT"):format(s.ammoAt, s.reagentAt))
		return true
	end
	if arg == "alert" then
		print(PREFIX .. ("run-out alert: %s, ammo at %d, reagent at %d (/mh vendor alert on||off, /mh vendor alert ammo <n>, /mh vendor alert reagent <n>)")
			:format(s.on and "on" or "off", s.ammoAt, s.reagentAt))
		print("  last decision: " .. alertWhy .. (pending and " (waiting)" or ""))
		return true
	end
	return false
end

function ns.ForeverRunOutWhy()
	return alertWhy
end
ns.ForeverRunOutCheck = function() -- for the offline check: the same function the events call
	return CheckRunOut()
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "BAG_UPDATE_DELAYED", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD", "PLAYER_EQUIPMENT_CHANGED",
	"SPELLS_CHANGED" }) do
	pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(self, event)
	if event == "PLAYER_REGEN_ENABLED" and not pending then
		return
	end
	if self._busy then
		return
	end
	self._busy = true
	-- At login a few seconds later (bags and spells are read by then); otherwise half a second, to fold a burst of events.
	C_Timer.After(event == "PLAYER_ENTERING_WORLD" and 8 or 0.5, function()
		self._busy = nil
		pcall(CheckRunOut)
	end)
end)
