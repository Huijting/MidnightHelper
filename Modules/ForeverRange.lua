local _, ns = ...

--[[
	ForeverRange.lua — WoW Forever: how far your enemy target is, under the target frame ("≤ 30 yd", "too close",
	"out of range"; the words are the client's own, see G() below). For every class: a Hunter's dead zone, a caster's reach, a Rogue walking back to melee.
	Rob via Sparring 16-12 (16 Dec 2026), letterlijk: "ja doe maar" (idea from MageKit, Sparring's job 1).
	Only the IDEA comes from MageKit (aydinfurkan, All Rights Reserved): no code, no data. MageKit's item list of known
	ranges is NOT used; MH only asks the client about YOUR OWN spells.

	How (all from the client, nothing typed in):
	  - Your spellbook (C_SpellBook, Player bank): every active, harmful spell with a range (C_Spell.GetSpellInfo
	    minRange / maxRange, C_Spell.IsSpellHarmful). One spell per distinct range is kept.
	  - Each of those: C_Spell.IsSpellInRange(spell, "target"), plus CheckInteractDistance ~10 and ~28 yd. Since option A
	    (16 Dec 2026, Rob: "a") the band shows the BOX between the nearest "no" and the nearest "yes": "within 10 yd",
	    "10-28 yd", "28-30 yd". Inside no edge at all = "out of range" (beyond your longest spell).
	  - Dead zone: a spell with a minimum range (Hunter's shots, 8 yd) says "not in range" while a spell with a smaller
	    reach (or CheckInteractDistance index 3, ~10 yd) says "close": then "too close for <spell>".
	Secret values (12.x): never compared. A secret or failing answer counts as "no answer" and /mh distance says so.

	NOT MEASURED in the Forever client (16 Dec 2026, AFGELEID from the retail/classic API): whether IsSpellInRange and
	CheckInteractDistance give a plain answer on a hostile target IN A FIGHT, and whether the spellbook walk sees every
	rank. /mh distance prints, per call, what came back (true / false / no answer / secret) and keeps the last reading
	in and out of a fight in MidnightHelperDB.foreverRangeProbe, so one /reload settles it.

	When it shows (decision + reason: /mh distance):
	  - switch on (Quiet helpers, ns.db.foreverRange == true; OFF by default until Rob has tested it),
	  - a living enemy target you can attack,
	  - at least one of your spells (or CheckInteractDistance) gave an answer.
	/mh distance test = show it now for 20 s on your real target, also with the switch off (the same Update as in play).
	/mh distance on|off = the switch.
]]

if not ns.IS_FOREVER then
	return
end

local P = "|cffffcc00Midnight Helper:|r "
local GREEN, ORANGE, RED = { 0.3, 0.9, 0.35 }, { 1, 0.6, 0.1 }, { 1, 0.25, 0.2 }

local band
local why = "not checked yet"
local forceUntil = 0
local ticker
local spells -- { { id, name, minR, maxR } ... } sorted by maxR
local scanWhy = "not scanned yet"
local lastRows = {}

function ns.IsForeverRangeOn()
	return type(ns.db) == "table" and ns.db.foreverRange == true
end

local function Secret(v)
	return issecretvalue and issecretvalue(v)
end

--- A call that may fail or return a secret. @return value, state ("ok" / "secret" / "error" / "missing")
local function Ask(fn, ...)
	if type(fn) ~= "function" then
		return nil, "missing"
	end
	local ok, v = pcall(fn, ...)
	if not ok then
		return nil, "error"
	end
	if Secret(v) then
		return nil, "secret"
	end
	return v, "ok"
end

local function Safe(fn, ...)
	return (Ask(fn, ...))
end

--- The words on the band come from the client itself, so they are in the player's language without our translation
--- (GlobalStrings GEMETEN 16 Dec 2026, Forever 71427: SPELL_RANGE "%s yd range" (deDE "%s m Reichweite"), MELEE_RANGE
--- "Melee Range", ERR_OUT_OF_RANGE "Out of range.", SPELL_FAILED_TOO_CLOSE "Target too close"). English if missing.
local function G(key, fallback)
	local v = rawget(_G, key)
	return (type(v) == "string" and v ~= "") and v or fallback
end

--- 16 Dec 2026 (Rob via Sparring 16-12, letterlijk: "Kunnen we hier ook meters kiezen in plaats van yards?"): the same
--- unit as the route arrow (setting "Show route distance in meters", ns.GetNativeArrowMeters, as ForeverTrainer.lua
--- Distance does). Meters: MH converts the number itself (1 yd = 0.9144 m, rounded).
--- The YARD label is the one the client itself uses (GEMETEN 16 Dec 2026, GlobalStrings SPELL_RANGE, Forever 71427:
--- enUS "%s yd range", deDE "%s m Reichweite", frFR "portée de %s m.", esES/ptBR "Alcance de %s m", ruRU
--- "Радиус действия: %s м."): so FRANGE_YD_FMT is "%d yd" in English and "%d m" / "%d м" where the client says so.
local function Meters()
	return ns.GetNativeArrowMeters and ns.GetNativeArrowMeters() and true or false
end

local function Num(yd)
	if Meters() then
		return math.floor(yd * 0.9144 + 0.5)
	end
	return yd
end

--- "within 10 yd" / "10-28 yd" (option A, 16 Dec 2026).
local function BoxText(lo, hi)
	local unit = ns:L(Meters() and "FRANGE_M_FMT" or "FRANGE_YD_FMT")
	local top = unit:format(Num(hi))
	if lo <= 0 then
		return ns:L("FRANGE_WITHIN_FMT"):format(top)
	end
	return ("%d-%s"):format(Num(lo), top)
end

local function InFight()
	return (Safe(UnitAffectingCombat, "player") or (InCombatLockdown and InCombatLockdown())) and true or false
end

--- Your harmful spells with a range, one per distinct range, from the spellbook.
local function Scan()
	spells = {}
	if not (C_SpellBook and C_SpellBook.GetSpellBookItemInfo and C_SpellBook.GetNumSpellBookSkillLines
		and C_SpellBook.GetSpellBookSkillLineInfo and Enum and Enum.SpellBookSpellBank and C_Spell
		and C_Spell.GetSpellInfo) then
		scanWhy = "the client has no spellbook or spell-info API"
		return
	end
	local bank = Enum.SpellBookSpellBank.Player
	local spellType = Enum.SpellBookItemType and Enum.SpellBookItemType.Spell
	local n = Safe(C_SpellBook.GetNumSpellBookSkillLines) or 0
	local seen, items, kept = {}, 0, 0
	for li = 1, n do
		local line = Safe(C_SpellBook.GetSpellBookSkillLineInfo, li)
		if type(line) == "table" and line.itemIndexOffset and line.numSpellBookItems and not line.shouldHide then
			for i = line.itemIndexOffset + 1, line.itemIndexOffset + line.numSpellBookItems do
				items = items + 1
				local info = Safe(C_SpellBook.GetSpellBookItemInfo, i, bank)
				local id = type(info) == "table" and (info.spellID or info.actionID)
				if id and not info.isPassive and (not spellType or info.itemType == spellType) then
					local si = Safe(C_Spell.GetSpellInfo, id)
					local maxR = type(si) == "table" and tonumber(si.maxRange)
					local minR = type(si) == "table" and tonumber(si.minRange) or 0
					local harmful = C_Spell.IsSpellHarmful and Safe(C_Spell.IsSpellHarmful, id)
					-- maxRange 0 = melee (or a spell without a target, which answers nothing): keep up to 6 of those,
					-- one per distinct range for the rest.
					if maxR and maxR >= 0 and harmful then
						local key = ("%d:%d"):format(math.floor(minR + 0.5), math.floor(maxR + 0.5))
						if maxR <= 0 then
							seen.melee = (seen.melee or 0) + 1
							key = seen.melee <= 6 and ("melee" .. seen.melee) or "melee"
						end
						if not seen[key] then
							seen[key] = true
							kept = kept + 1
							spells[#spells + 1] = { id = id, name = si.name or info.name or tostring(id), minR = minR,
								maxR = maxR }
						end
					end
				end
			end
		end
	end
	table.sort(spells, function(a, b)
		if a.maxR ~= b.maxR then
			return a.maxR < b.maxR
		end
		return a.minR < b.minR
	end)
	scanWhy = ("%d skill lines, %d spellbook items, %d harmful spells with a distinct range"):format(n, items, kept)
end

--- The reading on your target. @return text, colour or nil, whyNot
local function Judge()
	if not spells then
		Scan()
	end
	lastRows = {}
	local smallestIn, deadFor
	local answered = false
	local close10, c10state = Ask(CheckInteractDistance, "target", 3)
	lastRows[#lastRows + 1] = ("CheckInteractDistance(target, 3) ~10 yd: %s"):format(c10state == "ok"
		and tostring(close10 and true or false) or c10state)
	local close28, c28state = Ask(CheckInteractDistance, "target", 4)
	lastRows[#lastRows + 1] = ("CheckInteractDistance(target, 4) ~28 yd: %s"):format(c28state == "ok"
		and tostring(close28 and true or false) or c28state)
	if c10state == "ok" or c28state == "ok" then
		answered = true
	end
	local melee = false
	-- 16 Dec 2026, option A (Rob via Sparring 16-12, letterlijk: "a"): a box between two edges instead of only the
	-- smallest range. Every answer narrows it: "yes" to an edge = closer than it (hi), "no" = farther (lo). A "no" from a
	-- spell with a minimum range says nothing (you may be too close), so it never raises lo.
	local lo, hi = 0, nil
	local function Yes(yd)
		if not hi or yd < hi then
			hi = yd
		end
	end
	local function No(yd)
		if yd > lo then
			lo = yd
		end
	end
	if c10state == "ok" then
		if close10 then Yes(10) else No(10) end
	end
	if c28state == "ok" then
		if close28 then Yes(28) else No(28) end
	end
	for _, s in ipairs(spells) do
		local v, st = Ask(C_Spell and C_Spell.IsSpellInRange, s.id, "target")
		local shown = st ~= "ok" and st or (v == nil and "no answer" or tostring(v))
		lastRows[#lastRows + 1] = ("%s (%s, %d-%d yd): %s"):format(s.name, tostring(s.id), math.floor(s.minR + 0.5),
			math.floor(s.maxR + 0.5), shown)
		if st == "ok" and v ~= nil then
			answered = true
			local maxY, minY = math.floor(s.maxR + 0.5), math.floor(s.minR + 0.5)
			if v == true then
				if s.maxR <= 0 then
					melee = true
				else
					if not smallestIn then
						smallestIn = s
					end
					Yes(maxY)
					if minY > 0 then
						No(minY)
					end
				end
			elseif s.minR > 0 then
				if not deadFor then
					deadFor = s
				end
			elseif s.maxR > 0 then
				No(maxY)
			end
		end
	end
	-- Two checks that disagree (rounding near an edge): trust the upper edge only.
	if hi and lo >= hi then
		lo = 0
	end
	lastRows[#lastRows + 1] = ("box: %d to %s yd"):format(lo, hi and tostring(hi) or "beyond every edge")
	if not answered then
		return nil, nil, "none of your spells and no distance check gave an answer (in a fight, or secret)"
	end
	-- 1) A melee spell reaches: melee.
	if melee then
		return G("MELEE_RANGE", "Melee Range"), GREEN
	end
	-- 2) Dead zone: a spell with a minimum range says no while the ~10 yd check says close, and nothing ranged reaches.
	if deadFor and c10state == "ok" and close10 and not smallestIn then
		return ("%s (%s)"):format(G("SPELL_FAILED_TOO_CLOSE", "Target too close"), deadFor.name), ORANGE
	end
	-- 3) The box: "within 10 yd", "10-28 yd", "28-30 yd". Green when one of your spells reaches, orange when only the
	-- game's distance checks say close.
	if hi then
		return BoxText(lo, hi), smallestIn and GREEN or ORANGE
	end
	return (G("ERR_OUT_OF_RANGE", "Out of range."):gsub("[%.。]$", "")), RED
end

local function Decide()
	local forced = GetTime() < forceUntil
	if not ns.IsForeverRangeOn() and not forced then
		return false, "switched off (Quiet helpers or /mh distance off)"
	end
	if not Safe(UnitExists, "target") then
		return false, "no target"
	end
	if Safe(UnitIsDead, "target") then
		return false, "your target is dead"
	end
	if not Safe(UnitCanAttack, "player", "target") then
		return false, "your target is not something you can attack"
	end
	return true, forced and "test (/mh distance test)" or "an enemy target"
end

local function Build()
	if band then
		return band
	end
	-- Parent UIParent, only ANCHORED to TargetFrame: stays unprotected (like ForeverPull's light).
	local f = CreateFrame("Frame", "MidnightHelperForeverRange", UIParent)
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { quiet = "FRANGE_SW" }) end -- right-click: switch this off
	f:SetSize(110, 16)
	f:SetFrameStrata("MEDIUM")
	f:SetFrameLevel(20)
	local bg = f:CreateTexture(nil, "BACKGROUND")
	bg:SetColorTexture(0, 0, 0, 0.55)
	bg:SetAllPoints(f)
	f.text = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.text:SetPoint("CENTER", f, "CENTER", 0, 0)
	f:EnableMouse(true)
	f:Hide()
	band = f
	return f
end

local placedAt = "not placed"

local function Place(f)
	f:ClearAllPoints()
	local tf = rawget(_G, "TargetFrame")
	if type(tf) == "table" and tf.IsVisible and tf:IsVisible() then
		f:SetPoint("TOP", tf, "BOTTOM", -20, 18)
		return "under the target frame"
	end
	f:SetPoint("CENTER", UIParent, "CENTER", 0, -140)
	return "fixed spot under the middle of the screen (the game's target frame is hidden, probably by another addon)"
end

local function Probe(text)
	if type(ns.db) ~= "table" then
		return
	end
	local p = ns.db.foreverRangeProbe
	if type(p) ~= "table" then
		p = {}
		ns.db.foreverRangeProbe = p
	end
	p[InFight() and "inFight" or "outOfFight"] = {
		at = date and date("%Y-%m-%d %H:%M:%S") or "?",
		target = Safe(UnitName, "target"),
		shown = text,
		rows = lastRows,
		scan = scanWhy,
	}
end

local function Update()
	local show, reason = Decide()
	why = reason
	if not show then
		if band then
			band:Hide()
		end
		return
	end
	local text, colour, whyNot = Judge()
	Probe(text or ("nothing: " .. tostring(whyNot)))
	if not text then
		why = whyNot
		if band then
			band:Hide()
		end
		return
	end
	local f = Build()
	placedAt = Place(f)
	f.text:SetText(text)
	f.text:SetTextColor(colour[1], colour[2], colour[3])
	f:SetWidth(math.max(60, (f.text:GetStringWidth() or 60) + 14))
	f:Show()
end

local function StartTicker()
	if ticker or not (C_Timer and C_Timer.NewTicker) then
		return
	end
	ticker = C_Timer.NewTicker(0.25, function()
		Update()
		if not Safe(UnitExists, "target") then
			ticker:Cancel()
			ticker = nil
		end
	end)
end

local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_TARGET_CHANGED", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD",
	"SPELLS_CHANGED", "LEARNED_SPELL_IN_SKILL_LINE" }) do
	pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(_, e)
	if e == "SPELLS_CHANGED" or e == "LEARNED_SPELL_IN_SKILL_LINE" then
		spells = nil
	end
	if not ns.IsForeverRangeOn() and GetTime() >= forceUntil then
		if band then
			band:Hide()
		end
		return
	end
	Update()
	if Safe(UnitExists, "target") then
		StartTicker()
	end
end)

function ns.SetForeverRange(on)
	if type(ns.db) ~= "table" then
		return
	end
	ns.db.foreverRange = on and true or false
	Update()
	if on and Safe(UnitExists, "target") then
		StartTicker()
	end
end

--------------------------------------------------------------------------------
-- /mh distance items — DIAGNOSIS ONLY (option B, Rob via Sparring 16-12, letterlijk: "ik wil b proberen"). Does
-- C_Item.IsItemInRange answer on an ENEMY target, out of AND in a fight? Nothing on the band changes.
-- UITSLAG (Rob in het spel, 16 Dec 2026 09:11, SV foreverRangeItemProbe): all 4 "no answer" with none in the bags,
-- out of AND in a fight -> B dropped (Rob: "a"). Kept as a diagnosis: with an item in the bags is still NOT MEASURED.
-- Our own list (MageKit's list is All Rights Reserved), GEMETEN 16 Dec 2026 in Forever DB2 build 1.60.1.71427:
-- ItemSparse name -> ItemXItemEffect -> ItemEffect.SpellID -> SpellMisc.RangeIndex -> SpellRange.RangeMax_0.
--   4370 Large Copper Bomb  -> spell 4065, range index 11 = 15 yd
--   4360 Rough Copper Bomb  -> spell 4064, range index 3  = 20 yd
--   4358 Rough Dynamite     -> spell 4054, range index 4  = 30 yd
--   1251 Linen Bandage      -> spell 746,  range index 11 = 15 yd (a friendly-target item: the control, expected
--                              "no answer" on an enemy)
-- NOT MEASURED: whether the item must be in your bags (MH asks the client to load the item data and also notes
-- GetItemCount), and whether a bomb (thrown at a spot) answers for a unit at all.
--------------------------------------------------------------------------------
local PROBE_ITEMS = {
	{ id = 4370, yd = 15, name = "Large Copper Bomb" },
	{ id = 4360, yd = 20, name = "Rough Copper Bomb" },
	{ id = 4358, yd = 30, name = "Rough Dynamite" },
	{ id = 1251, yd = 15, name = "Linen Bandage (control: friendly item)" },
}

local function ItemProbe()
	local inFight = InFight()
	local rows = {}
	for _, it in ipairs(PROBE_ITEMS) do
		if C_Item and C_Item.RequestLoadItemDataByID then
			pcall(C_Item.RequestLoadItemDataByID, it.id)
		end
		local cached = C_Item and C_Item.IsItemDataCachedByID and Safe(C_Item.IsItemDataCachedByID, it.id)
		local count = (C_Item and C_Item.GetItemCount and Safe(C_Item.GetItemCount, it.id))
			or (GetItemCount and Safe(GetItemCount, it.id))
		local v, st = Ask(C_Item and C_Item.IsItemInRange, it.id, "target")
		local shown = st ~= "ok" and st or (v == nil and "no answer" or tostring(v))
		rows[#rows + 1] = ("%s (%d, %d yd): %s · in bags %s · data loaded %s"):format(it.name, it.id, it.yd, shown,
			tostring(count), tostring(cached))
	end
	local c10, s10 = Ask(CheckInteractDistance, "target", 3)
	local c28, s28 = Ask(CheckInteractDistance, "target", 4)
	rows[#rows + 1] = ("compare: CheckInteractDistance ~10 yd %s, ~28 yd %s"):format(
		s10 == "ok" and tostring(c10 and true or false) or s10, s28 == "ok" and tostring(c28 and true or false) or s28)
	if type(ns.db) == "table" then
		local p = ns.db.foreverRangeItemProbe
		if type(p) ~= "table" then
			p = {}
			ns.db.foreverRangeItemProbe = p
		end
		p[inFight and "inFight" or "outOfFight"] = {
			at = date and date("%Y-%m-%d %H:%M:%S") or "?",
			target = Safe(UnitName, "target"),
			enemy = Safe(UnitCanAttack, "player", "target") and true or false,
			rows = rows,
		}
	end
	print(P .. ("distance items probe (%s), target: %s"):format(inFight and "IN A FIGHT" or "out of a fight",
		tostring(Safe(UnitName, "target") or "none")))
	for _, r in ipairs(rows) do
		print("  " .. r)
	end
	print("  saved in foreverRangeItemProbe; do it once out of and once in a fight, then /reload.")
end

--- /mh distance [test | on | off | reset | items]
function ns.ForeverRangeSlash(arg)
	arg = (arg or ""):lower()
	if arg == "items" then
		ItemProbe()
		return
	end
	if arg == "on" or arg == "off" then
		ns.SetForeverRange(arg == "on")
		print(P .. ns:L(arg == "on" and "FRANGE_ON" or "FRANGE_OFF"))
		return
	end
	-- 16 Dec 2026: back to "not chosen yet" (off), so the New choices card applies again (/mh new shows it). For testing.
	if arg == "reset" then
		if type(ns.db) == "table" then
			ns.db.foreverRange = nil
		end
		Update()
		print(P .. "distance band: back to \"not chosen yet\" (off). /mh new shows the question card again.")
		return
	end
	spells = nil
	if arg == "test" then
		forceUntil = GetTime() + 20
		Update()
		StartTicker()
		if C_Timer and C_Timer.After then
			C_Timer.After(20.5, Update)
		end
	else
		Update()
	end
	local shown = band and band:IsShown()
	print(P .. ("distance band: %s — %s"):format(shown and ("showing \"" .. tostring(band.text:GetText()) .. "\"")
		or "hidden", why))
	print(("  switch %s; in a fight: %s; target: %s; spellbook: %s"):format(ns.IsForeverRangeOn() and "on" or "off",
		tostring(InFight()), tostring(Safe(UnitName, "target") or "none"), scanWhy))
	if shown then
		print("  place: " .. placedAt)
	end
	for _, r in ipairs(lastRows) do
		print("  " .. r)
	end
	print("  saved in foreverRangeProbe (" .. (InFight() and "in a fight" or "out of a fight") .. "); /reload writes it.")
	print("  /mh distance test = show it now for 20 s on your target · /mh distance on|off")
end
