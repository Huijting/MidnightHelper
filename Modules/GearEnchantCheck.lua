--[[
	Gear Enchant Check (Rob-wens 15 jun, uitgebreid 15 jun #2). Scant je uitgeruste,
	enchantbare slots, vlagt slots zonder enchant, en stelt per slot een Midnight-
	enchant voor op basis van de top-secundaire-stat van je spec (hergebruikt de
	Vault Advisor-stat-weights, ns.VAULT_ADVISOR_SPEC_WEIGHTS).

	Elke suggestie is een klikbare/hoverbare link (tooltip via spell-/item-link).
	Klik op een suggestie → de naam landt in het kopieerveld onderaan, voorge-
	selecteerd voor Ctrl+C (handig voor een Auction House-zoekopdracht) — net als
	het consumables-paneel.

	Bron-posture (never-lie): enchant-namen/IDs uit Wowhead 12.0.7 (research 15 jun,
	zie SESSION_NOTES). Secundaire-stat-enchants (Haste/Crit/Mastery/Vers) zitten op
	RINGEN + een proc-WAPEN. HEAD en FEET hebben tertiary-keuze-enchants (Speed/
	Leech/Avoidance). CHEST geeft primary. LEGS gebruiken Leatherworking-armor-kits
	(Agi/Str) of Tailoring-spellthreads (Int). SHOULDER heeft dezelfde tertiary-keuze als HEAD/FEET (sinds 25 okt 2026 ook "ontbreekt"; was optionele utility-
	enchants (effect nog te bevestigen, dus geen stat-claim). Het is een stat-
	gematchte suggestie, geen pure BiS — voor min-maxen een class-guide raadplegen.

	Taint-veilig: alleen read-only inventory + spec; geen beschermde calls.
]]

local _, ns = ...

-- Enchantbare uitrustingsslots in 12.0 (slotID → labelglobal). Blizzard-globals
-- zijn al gelokaliseerd, dus geen eigen slotnaam-vertalingen nodig.
local SLOTS = {
	{ id = 16, label = "WEAPONENCHANT_THROWN" }, -- main hand; fallback hieronder
	{ id = 5, label = "CHESTSLOT" },
	{ id = 1, label = "HEADSLOT" },
	{ id = 3, label = "SHOULDERSLOT" },
	{ id = 11, label = "FINGER0SLOT" },
	{ id = 12, label = "FINGER1SLOT" },
	{ id = 8, label = "FEETSLOT" },
	{ id = 7, label = "LEGSSLOT" },
}

-- Enchant-entries. sid = spell-ID (display + tooltip via GetSpellLinkMarkup); ah =
-- exacte item-naam voor de AH-zoekopdracht. Voor LEGS/SHOULDER gebruiken we iid
-- (item-ID) omdat dat fysieke items zijn (kit/spellthread/scroll).
local RING_BY_STAT = {
	haste = { sid = 1236088, ah = "Enchant Ring - Silvermoon's Alacrity" },
	crit = { sid = 1236074, ah = "Enchant Ring - Nature's Fury" },
	mastery = { sid = 1236060, ah = "Enchant Ring - Zul'jin's Mastery" },
	vers = { sid = 1236089, ah = "Enchant Ring - Silvermoon's Tenacity" },
}
--- Not keyed by stat, and that is the point: it raises crit EFFECTIVENESS rather than a
--- secondary stat, so it sits outside the by-stat table that could never have found it.
--- Spell id confirmed against Rob's client, 19 aug (`/mh spell 1236059`).
local RING_EFFECT = { sid = 1236059, ah = "Enchant Ring - Eyes of the Eagle" }

--- ⚠️ THE WEAPON ENCHANT IS A ROLE CHOICE, and our by-secondary table could not express it
--- — the same shape of gap as the ring above. Acuity of the Ren'dorei procs PRIMARY stat,
--- so no "best secondary" lookup will ever reach it.
---
--- Surveyed across nine specs on 20 aug: every tank and healer sampled takes it (Protection
--- Paladin, Brewmaster, Holy Priest, Restoration Druid, Mistweaver) and every damage spec
--- sampled takes a secondary proc instead (Frost Mage, Fury Warrior, Havoc DH). Five for
--- five and three for three is a rule worth acting on; two specs, which is what the audit
--- reported, would not have been.
---
--- ⚠️ Blood Death Knight is outside all of this: its page recommends Rune of Sanguination
--- and Rune of the Fallen Crusader, which are class runes rather than enchants. Not
--- modelled — better to say nothing than to offer a Death Knight an enchant their guide
--- does not mention.
---
--- Rite of the Hash'ey (12.1): absent until 3 Oct 2026, because no spec page had adopted it
--- yet. mh-research found it in the Season 2 guides that day, so it is offered as the LAST
--- option — the per-stat and primary picks above still lead.
local WEAPON_PRIMARY = { sid = 1236095, ah = "Enchant Weapon - Acuity of the Ren'dorei" }
local WEAPON_HASHEY = { sid = 1291694, ah = "Enchant Weapon - Rite of the Hash'ey" }
local WEAPON_BY_STAT = {
	haste = { sid = 1236067, ah = "Enchant Weapon - Berserker's Rage" },
	crit = { sid = 1236066, ah = "Enchant Weapon - Jan'alai's Precision" },
	mastery = { sid = 1236097, ah = "Enchant Weapon - Arcane Mastery" },
	vers = { sid = 1236081, ah = "Enchant Weapon - Worldsoul Tenacity" },
}
local CHEST_PRIMARY = { sid = 1236069, ah = "Enchant Chest - Mark of the Worldsoul" }

-- HEAD + FEET tertiary-keuze: Speed / Leech / Avoidance.
--- ⚠️ THESE COME IN TWO RANKS AND WE WERE RECOMMENDING THE CHEAP ONE. The plain versions
--- are what our own Enchanting guide calls a skill-up craft (`enUS.lua`, the 25-40 line),
--- and all six specs the stale-advice audit checked want the "Empowered" rank instead —
--- Rob's own helm was already wearing Empowered Rune of Avoidance while this table told
--- him to buy the other one.
---
--- Both ids confirmed against his client on 19 aug via `/mh spell`, not taken from the
--- guide pages that suggested them.
---
--- ✅ All three now confirmed. The first two came back named, which put the Empowered ids
--- exactly one above their plain versions (1236083→1236084, 1236070→1236071) and made
--- 1236056 the obvious third. It was still sent to the client before being written down,
--- and it came back "Enchant Helm - Empowered Hex of Leeching". The pattern was right —
--- which is not the same as it having been safe to assume, and is why the audit's own
--- unsourced id was the one thing it refused to hand over.
local HEAD_TERTIARY = {
	{ sid = 1236071, ah = "Enchant Helm - Empowered Blessing of Speed" },
	{ sid = 1236056, ah = "Enchant Helm - Empowered Hex of Leeching" },
	{ sid = 1236084, ah = "Enchant Helm - Empowered Rune of Avoidance" },
}
local FEET_TERTIARY = {
	{ sid = 1236085, ah = "Enchant Boots - Farstrider's Hunt" },
	{ sid = 1236072, ah = "Enchant Boots - Shaladrassil's Roots" },
	{ sid = 1236057, ah = "Enchant Boots - Lynx's Dexterity" },
}
-- LEGS: top-tier kit (Agi/Str) en spellthread (Int).
--- ⚠️ WE OFFERED ONE OF EACH AND THERE ARE TWO OF EACH. The primary-stat split is right —
--- Intellect takes a spellthread, Agility and Strength take a kit — but inside each of
--- those there is a second choice we never showed, and the stale-advice audit found six
--- of six sampled specs picking by it.
---
--- ✅ CONFIRMED FROM THE ITEM TOOLTIPS on 20 aug (`/mh item 244640 244642`), because two
--- addons told different stories and neither is evidence:
---   Forest Hunter's — "increasing its Agility or Strength by 32. Additionally, the item
---                      also gains 70 Stamina."
---   Blood Knight's  — "increasing its Agility or Strength by 32. Additionally, the item
---                      also gains 16 armor."
--- So the axis is not the primary stat at all: both grant "Agility or Strength", and the
--- choice is stamina against armor. SpellPilot 0.11.38 states the opposite (Blood Knight's
--- = Strength, Forest Hunter's = Agility) and is simply wrong — a working addon shipping a
--- confident wrong line, which is the whole reason CLAUDE.md calls them candidates.
--- The threads confirm the same shape, also from the tooltips:
---   Arcanoweave  — "increasing its Intellect by 32 and increasing the wearer's maximum
---                   mana by 3%."
---   Sunfire Silk — "increasing its Intellect by 41 and Stamina by 115."
--- So mana against stamina, as expected.
---
--- ✅ ALL FOUR NOW ON TIER 2, measured 20 aug via `/mh item save` into `ns.db.itemScan`.
--- Each of these exists in two ranks and we were mixing them — three at 32 and one at 41 —
--- so the panel invited a comparison between items that are not comparable, and Sunfire
--- Silk looked stronger than Arcanoweave partly because it simply was a rank above.
---
---   Forest Hunter's  244640 = 32/70 Sta   · 244641 = 41/115 Sta
---   Blood Knight's   244642 = 32/16 armor · 244643 = 41/27 armor
---   Arcanoweave      240154 = 32/3% mana  · 240155 = 41/4% mana
---   Sunfire Silk                            240133 = 41/115 Sta
---
--- The tooltip's own Quality line names the rank (`Tier1` / `Tier2`), which is a cheaper
--- check than comparing stat numbers if this ever needs auditing again.
---
--- ⚠️ AND DO NOT INFER RANK FROM THE ID. The +1 pairing held for all three leg families and
--- then broke on the health potions in the same scan: Silvermoon 241304 is Tier2 while
--- 241305 is Tier1 — the higher id is the LOWER rank there. Three confirmations and one
--- counter-example, which is exactly the shape of a rule worth not trusting.
---
--- ⏳ NO PER-SPEC RULE IS ASSERTED. The obvious one — armor for tanks — does not survive
--- the evidence: Prot Paladin and Fury Warrior both take Blood Knight's, and Fury is not a
--- tank. Six sampled specs is enough to prove the choice exists and nowhere near enough to
--- write the rule, so both are listed the way head and feet already list their trio, and
--- the footer keeps pointing at a class guide for true best-in-slot.
---
--- All four item ids confirmed against Rob's client on 19 aug (`/mh item`). Note 244640
--- and 244641 both come back "Forest Hunter's Armor Kit" — the same adjacent-id pairing
--- the consumables data shows, so our long-standing number was never wrong.
---
--- ⏳ BUT PROBABLY THE LOWER RANK. 244640's tooltip reads 32 / 70 Stamina, while SpellPilot
--- quotes 41 / 115 for the same name — which is what the higher rank of the pair should
--- say, and 244641 is the obvious candidate. Not changed on that reasoning: it is the same
--- pattern-instead-of-measurement that the Empowered enchant ids went through last night,
--- and that one only shipped once the client named it. `/mh item 244641` settles it.
local LEG_AGISTR = {
	{ iid = 244641, ah = "Forest Hunter's Armor Kit" },
	{ iid = 244643, ah = "Blood Knight's Armor Kit" },
}
local LEG_INT = {
	{ iid = 240155, ah = "Arcanoweave Spellthread" },
	{ iid = 240133, ah = "Sunfire Silk Spellthread" },
}
--- SHOULDER: Speed-enchant.
---
--- ⚠️ THE AH STRING SAID "Shoulder" AND THE ITEM IS "Shoulders". One missing letter, and
--- the copy box handed the player a search that matches nothing — so the enchant looked
--- like it did not exist. Found by the stale-advice audit on 19 aug; every other slot's
--- prefix (`Enchant Ring -`, `Enchant Helm -`, `Enchant Boots -`, `Enchant Chest -`,
--- `Enchant Weapon -`) is correct, which is why nobody ever noticed this one.
---
--- A hand-typed name that nothing checks is a standing invitation to this bug. The right
--- repair is to ask the client for the item's own name by id — `C_Item.GetItemInfo` knows
--- it — rather than storing a second copy of a string the game already owns. Left as a
--- typo fix for now because the copy-box path feeds several slots and that is its own
--- change; noted here so it does not get forgotten.
--- SHOULDER: the same Speed / Leech / Avoidance choice head and feet already offer.
---
--- ⚠️ WE SHOWED ONE OF SIX, AND CALLED ITS EFFECT UNKNOWN. Both halves are now measured.
--- Rob scanned the enchant id block on 20 aug (`/mh item save 243900-244090`) and his
--- client named every one, with its rank and its effect:
---
---   Speed      Flight of the Eagle    243960 / 243961
---              Akil'zon's Swiftness   243962 / 243963   ← guides recommend this family
---   Avoidance  Nature's Grace         243988 / 243989
---              Amirdrassil's Grace    243990 / 243991   ← "increasing Avoidance by 111"
---   Leech      Thalassian Recovery    244018 / 244019
---              Silvermoon's Mending   244020 / 244021   ← guides recommend this family
---
--- Two families per tertiary, two ranks each, and we were on the Tier 1 of one of them —
--- the same rank mistake the leg kits had. The trio below is the Tier 2 of the family the
--- nine spec pages surveyed on 20 aug actually name.
---
--- The old entry also carried "confirm the effect in-game", which was honest when nobody
--- had. Somebody has now, so the hedge goes: it is a Speed enchant and the panel may say so.
local SHOULDER_TERTIARY = {
	{ iid = 243963, ah = "Enchant Shoulders - Akil'zon's Swiftness" },
	{ iid = 244021, ah = "Enchant Shoulders - Silvermoon's Mending" },
	{ iid = 243991, ah = "Enchant Shoulders - Amirdrassil's Grace" },
}

-- Midnight-gems (12.0.7, geverifieerd — zie docs/GEMS_12.0.7_DATA.md). Blue/rare,
-- prismatic (passen in elke socket), ilvl 295 "Flawless". Dual-stat: +16 hoofdstat
-- (mineraal) + 7 bijstat (prefix); mono-gem = +17. We raden de gem aan met +16 van
-- je top-secundaire-stat en +7 van je tweede-beste (key = "major|minor"). Item-ID's
-- 1-op-1 van de Wowhead-itempagina's (never-lie).
local GEM_BY_PAIR = {
	-- Amethyst = +16 Mastery
	["mastery|mastery"] = { iid = 240896, ah = "Flawless Masterful Amethyst" },
	["mastery|crit"]    = { iid = 240898, ah = "Flawless Deadly Amethyst" },
	["mastery|haste"]   = { iid = 240900, ah = "Flawless Quick Amethyst" },
	["mastery|vers"]    = { iid = 240902, ah = "Flawless Versatile Amethyst" },
	-- Garnet = +16 Critical Strike
	["crit|crit"]       = { iid = 240904, ah = "Flawless Deadly Garnet" },
	["crit|mastery"]    = { iid = 240908, ah = "Flawless Masterful Garnet" },
	["crit|haste"]      = { iid = 240906, ah = "Flawless Quick Garnet" },
	["crit|vers"]       = { iid = 240910, ah = "Flawless Versatile Garnet" },
	-- Peridot = +16 Haste
	["haste|haste"]     = { iid = 240888, ah = "Flawless Quick Peridot" },
	["haste|mastery"]   = { iid = 240892, ah = "Flawless Masterful Peridot" },
	["haste|crit"]      = { iid = 240890, ah = "Flawless Deadly Peridot" },
	["haste|vers"]      = { iid = 240894, ah = "Flawless Versatile Peridot" },
	-- Lapis = +16 Versatility
	["vers|vers"]       = { iid = 240912, ah = "Flawless Versatile Lapis" },
	["vers|mastery"]    = { iid = 240918, ah = "Flawless Masterful Lapis" },
	["vers|crit"]       = { iid = 240914, ah = "Flawless Deadly Lapis" },
	["vers|haste"]      = { iid = 240916, ah = "Flawless Quick Lapis" },
}

-- Slots die een socket kunnen hebben (we scannen ze allemaal; de echte check is of er
-- een LEGE socket in zit). Blizzard-slotnaam-globals zijn al gelokaliseerd.
local GEM_SLOTS = {
	{ id = 1, label = "HEADSLOT" },
	{ id = 2, label = "NECKSLOT" },
	{ id = 3, label = "SHOULDERSLOT" },
	{ id = 5, label = "CHESTSLOT" },
	{ id = 6, label = "WAISTSLOT" },
	{ id = 7, label = "LEGSSLOT" },
	{ id = 8, label = "FEETSLOT" },
	{ id = 9, label = "WRISTSLOT" },
	{ id = 10, label = "HANDSSLOT" },
	{ id = 11, label = "FINGER0SLOT" },
	{ id = 12, label = "FINGER1SLOT" },
	{ id = 13, label = "TRINKET0SLOT" },
	{ id = 14, label = "TRINKET1SLOT" },
	{ id = 15, label = "BACKSLOT" },
	{ id = 16, label = "WEAPON" },
	{ id = 17, label = "SECONDARYHANDSLOT" },
}

-- Eversong Diamond = epische "Thalassian Diamond"-socket-gem. UNIQUE-EQUIPPED: je kunt
-- er maar ÉÉN dragen over al je sockets. We raden de geverifieerde +32 Primary Stat
-- (Indecipherable, 240983) aan — klasse-agnostisch (jouw hoofdstat) en Class-Codex-pick.
-- De andere varianten (Powerful/Stoic/Telluric) hadden geen betrouwbare stat-regel op
-- Wowhead (één staat als bugged), dus die claimen we niet (never-lie).
local DIAMOND_REC = { iid = 240983, ah = "Indecipherable Eversong Diamond" }
-- Alle bekende Thalassian-Diamond-ID's (ilvl 295 + 278) — alleen voor "heb ik er al
-- een?"-detectie, zodat we niet om een tweede vragen (het is unique).
local DIAMOND_IDS = {
	[240983] = true, [240982] = true, -- Indecipherable
	[240967] = true, [240966] = true, -- Powerful
	[240971] = true, [240970] = true, -- Stoic
	[240969] = true, [240968] = true, -- Telluric
}

--------------------------------------------------------------------------------
-- Spec top-secundaire-stat (uit de Vault Advisor-weights)
--------------------------------------------------------------------------------

local function SpecWeightKey()
	if not (ns.GetSpecialization and ns.GetSpecializationInfo and UnitClass) then
		return nil
	end
	local specIndex = ns.GetSpecialization()
	if not specIndex then
		return nil
	end
	local specID = ns.GetSpecializationInfo(specIndex)
	local classFile = select(2, UnitClass("player"))
	if not (specID and classFile) then
		return nil
	end
	return ("%s_%d"):format(classFile, specID)
end

-- Levert "haste"/"crit"/"mastery"/"vers" of nil.
local function TopStat()
	local key = SpecWeightKey()
	local w = key and ns.VAULT_ADVISOR_SPEC_WEIGHTS and ns.VAULT_ADVISOR_SPEC_WEIGHTS[key]
	if not w then
		return nil
	end
	local best, bestStat
	for _, stat in ipairs({ "haste", "crit", "mastery", "vers" }) do
		local v = w[stat]
		if v and (not best or v > best) then
			best, bestStat = v, stat
		end
	end
	return bestStat
end

--- Every stat tied for the top weight, in a fixed order. TopStat() keeps the FIRST of a tie (haste, crit, mastery,
--- vers), so for Frost Mage (Mastery = Crit, both 1.00) it said crit and the character panel called Rob's mastery
--- rings and weapon "not our advice" (22 Oct 2026, his screenshot). A tie means both are our advice.
local function TopStatsTied()
	local key = SpecWeightKey()
	local w = key and ns.VAULT_ADVISOR_SPEC_WEIGHTS and ns.VAULT_ADVISOR_SPEC_WEIGHTS[key]
	if not w then
		return nil
	end
	local best
	for _, stat in ipairs({ "haste", "crit", "mastery", "vers" }) do
		if w[stat] and (not best or w[stat] > best) then
			best = w[stat]
		end
	end
	local out = {}
	for _, stat in ipairs({ "haste", "crit", "mastery", "vers" }) do
		if best and w[stat] == best then
			out[#out + 1] = stat
		end
	end
	return #out > 0 and out or nil
end

-- Volledige stat-rangschikking (top → laag) voor de gem-aanrader: order[1] = beste
-- secundaire stat, order[2] = tweede-beste. nil = onbekende spec/geen weights.
local function RankedStats()
	local key = SpecWeightKey()
	local w = key and ns.VAULT_ADVISOR_SPEC_WEIGHTS and ns.VAULT_ADVISOR_SPEC_WEIGHTS[key]
	if not w then
		return nil
	end
	local order = { "haste", "crit", "mastery", "vers" }
	table.sort(order, function(a, b)
		return (w[a] or 0) > (w[b] or 0)
	end)
	return order
end

-- Hoofdstat van de speler ("int"/"agi"/"str") = de hoogste van Str/Agi/Int. Bepaalt o.a.
-- de leg-enchant (Int → spellthread, Agi/Str → armor kit). nil = niet te bepalen.
local function PrimaryStat()
	if not UnitStat then
		return nil
	end
	local str = UnitStat("player", 1)
	local agi = UnitStat("player", 2)
	local int = UnitStat("player", 4)
	-- 12.x: in restricted content (follower dungeons, delves, rituals) player stats
	-- come back as SECRET values — comparing them taints execution and errors. Bail
	-- to "unknown"; callers already fall back to showing both leg enchants.
	local function secret(v)
		return issecretvalue ~= nil and v ~= nil and issecretvalue(v) == true
	end
	if secret(str) or secret(agi) or secret(int) then
		return nil
	end
	str, agi, int = str or 0, agi or 0, int or 0
	if int >= str and int >= agi then
		return "int"
	elseif agi >= str then
		return "agi"
	end
	return "str"
end

-- Aantal LEGE sockets op een uitgerust item (0 = geen lege sockets / geen item).
-- LET OP: GetItemStats geeft het TOTAAL aantal sockets van een item (uit de stat-
-- template, óók al gevuld) via de EMPTY_SOCKET_*-keys — niet alleen de lege. Daarom:
-- leeg = totaal − reeds gesockete gems (gem-ID's uit de item-link). (Fix Rob 24 jun:
-- gevulde sockets werden anders toch als EMPTY gevlagd.)
local function EmptySocketCount(slotId)
	local link = GetInventoryItemLink and GetInventoryItemLink("player", slotId)
	if not link then
		return 0
	end
	local stats
	if C_Item and C_Item.GetItemStats then
		stats = C_Item.GetItemStats(link)
	elseif GetItemStats then
		stats = {}
		GetItemStats(link, stats)
	end
	local total = 0
	if stats then
		for k, v in pairs(stats) do
			if type(k) == "string" and k:find("EMPTY_SOCKET") then
				total = total + (tonumber(v) or 0)
			end
		end
	end
	if total == 0 then
		return 0
	end
	-- Reeds gevulde gems tellen: de gem-velden in de link (gem1..gem4; 0 = leeg).
	local filled = 0
	local g1, g2, g3, g4 = link:match("item:%d+:%-?%d*:(%d*):(%d*):(%d*):(%d*)")
	for _, g in ipairs({ g1, g2, g3, g4 }) do
		local id = tonumber(g)
		if id and id ~= 0 then
			filled = filled + 1
		end
	end
	local empty = total - filled
	return empty > 0 and empty or 0
end

--------------------------------------------------------------------------------
-- /mh socket — kunnen we het socket-venster zelf openen?
--------------------------------------------------------------------------------

--[[
	Cisca wist niet hoe je een gem in een socket krijgt. Terecht: wij zeggen WELKE gem
	("socket 1× Eversong Diamond") en DAT er sockets leeg zijn, maar nergens hoe. Dat
	is een werkwoord dat je al moet kennen, en precies het soort gat waar deze addon
	voor bestaat — uitleggen, niet alleen tellen.

	Een knop die het venster gewoon opent is beter dan welke uitleg ook. Of dat mag, is
	geen kwestie van mening: `SocketInventoryItem` bestaat al jaren, maar 12.x heeft veel
	UI-acties beschermd, en dan faalt hij stil of met ADDON_ACTION_BLOCKED.

	⚠️ NIET UIT MIJN HOOFD BEANTWOORDEN. Deze probe vraagt het de client:
	   1. bestaat de functie?
	   2. is onze aanroep secure?
	   3. en — het enige dat echt telt — STAAT HET VENSTER OPEN na de aanroep?

	Stap 3 is er omdat 1 en 2 allebei "ja" kunnen zeggen terwijl er niets gebeurt. Een
	geslaagde pcall bewijst alleen dat er geen fout kwam, niet dat het werkte; dat is
	dezelfde val als een lege uitkomst voor een afwezigheid aanzien. Daarom wordt er een
	halve seconde later gekeken of `ItemSocketingFrame` zichtbaar is.
]]

function ns.ProbeSocketUI()
	local p = "|cffffff78Midnight Helper:|r"
	print(("%s socket-UI probe"):format(p))

	local fn = _G.SocketInventoryItem
	print(("   SocketInventoryItem: %s"):format(
		type(fn) == "function" and "|cff40c040bestaat|r" or "|cffff5040ONTBREEKT|r"))
	if type(fn) ~= "function" then
		print("   |cff8a8f98Then a button is ruled out and it becomes an explanation instead.|r")
		return
	end
	print(("   onze aanroep is secure: %s"):format(
		(issecure and issecure()) and "ja" or "|cffe8c36anee (kan geblokkeerd worden)|r"))

	-- Het eerste uitgeruste slot met een lege socket, via dezelfde telling als het advies.
	local slotId, slotName
	for _, gs in ipairs(GEM_SLOTS) do
		if EmptySocketCount(gs.id) > 0 then
			-- `label` is een Blizzard-global ("HEADSLOT"), dus die geeft de speler zijn
			-- eigen slotnaam in zijn eigen taal; anders het nummer.
			slotId = gs.id
			slotName = (gs.label and _G[gs.label]) or ("slot " .. gs.id)
			break
		end
	end
	if not slotId then
		print("   |cff8a8f98No empty socket equipped — run this with an item that has one,|r")
		print("   |cff8a8f98anders bewijst 'venster bleef dicht' niks.|r")
		return
	end
	print(("   probeert te openen voor: |cffffd100%s|r"):format(tostring(slotName)))

	local ok, err = pcall(fn, slotId)
	print(("   call: %s"):format(ok and "no error" or ("|cffff5040" .. tostring(err) .. "|r")))

	-- ⚠️ Het bewijs. "Geen fout" is geen resultaat.
	if C_Timer and C_Timer.After then
		C_Timer.After(0.5, function()
			local f = _G.ItemSocketingFrame
			local shown = f and f.IsShown and f:IsShown()
			print(("   |cffffff78→|r venster open: %s"):format(
				shown and "|cff40c040JA — de knop kan|r" or "|cffff5040NEE — het wordt een uitleg-tekst|r"))
		end)
	end
end

-- Heeft de speler al ergens een Thalassian Diamond gesocket? (Gem-ID's uit de item-link:
-- item:itemID:enchant:gem1:gem2:gem3:gem4:...). Zo ja: niet om een tweede vragen.
local function HasDiamondEquipped()
	for _, gs in ipairs(GEM_SLOTS) do
		local link = GetInventoryItemLink and GetInventoryItemLink("player", gs.id)
		if link then
			local g1, g2, g3, g4 = link:match("item:%d+:%-?%d*:(%d*):(%d*):(%d*):(%d*)")
			for _, g in ipairs({ g1, g2, g3, g4 }) do
				local id = tonumber(g)
				if id and DIAMOND_IDS[id] then
					return true
				end
			end
		end
	end
	return false
end

--------------------------------------------------------------------------------
-- Inventory-scan
--------------------------------------------------------------------------------

-- true(item aanwezig), enchanted(bool) — uit de enchantID in de item-link.
local function SlotState(slotId)
	local link = GetInventoryItemLink and GetInventoryItemLink("player", slotId)
	if not link then
		return false, false
	end
	local enchantID = link:match("item:%d+:(%d*)")
	local has = enchantID and enchantID ~= "" and enchantID ~= "0"
	return true, has and true or false
end

--------------------------------------------------------------------------------
-- Link-rendering + AH-naam-registratie
--------------------------------------------------------------------------------

-- Gesockete gems van een item als klikbare links (echte item-links via GetItemGem).
-- Lege tabel = geen gems / geen socket.
local function SocketedGemLinks(link)
	local out = {}
	-- C_Item first: 12.1.5 drops the Blizzard_Deprecated item globals (warcraft.wiki.gg "Patch 12.1.5/API changes",
	-- relayed by the site chat 13 Oct 2026). The global was only an alias of this call; it stays as the fallback.
	local getGem = (C_Item and C_Item.GetItemGem) or GetItemGem
	if not (link and getGem) then
		return out
	end
	for i = 1, 4 do
		local name, gemLink = getGem(link, i)
		if gemLink then
			out[#out + 1] = gemLink
		elseif name then
			out[#out + 1] = name
		end
	end
	return out
end

-- De toegepaste enchant-naam van een slot, gelezen uit de échte item-tooltip
-- (never-lie: we tonen wat het spel toont, geen ID-gok). De game zet de enchant op een
-- regel met het "Enchanted:"-voorvoegsel (ENCHANTED_TOOLTIP_LINE, gelokaliseerd) — dat is een
-- veel betrouwbaarder anker dan op kleur gokken (Midnight kleurt item-stats óók groen,
-- en tertiaries als "Indestructible" zijn groene namen). We pakken die regel en strippen
-- het voorvoegsel. nil = niet gevonden (dan tonen we alleen "enchanted").
local function SlotEnchantText(slotId)
	if not (C_TooltipInfo and C_TooltipInfo.GetInventoryItem) then
		return nil
	end
	local data = C_TooltipInfo.GetInventoryItem("player", slotId)
	if not (data and data.lines) then
		return nil
	end
	-- 23 Dec 2026: this read ENCHANTED_TOOLTIP, which is not in the client's GlobalStrings (MEASURED, wago DB2
	-- 12.1.7.71586: only ENCHANTED_TOOLTIP_LINE), so every client looked for the English "Enchanted:".
	local prefix = (rawget(_G, "ENCHANTED_TOOLTIP_LINE") or "Enchanted: %s"):gsub("%%s.*$", ""):gsub("%s+$", "")
	if prefix == "" then
		prefix = "Enchanted:"
	end
	for _, line in ipairs(data.lines) do
		if TooltipUtil and TooltipUtil.SurfaceArgs then
			TooltipUtil.SurfaceArgs(line)
		end
		local t = line.leftText
		if t and t:find(prefix, 1, true) == 1 then
			local name = t:sub(#prefix + 1):gsub("^%s+", "")
			return name ~= "" and name or nil
		end
	end
	return nil
end

--------------------------------------------------------------------------------
-- The name to buy an advice entry under (23 Dec 2026, site chat via Sparring). The `ah` names above are English, and a
-- German or French auction house finds nothing with them. So: the item id, and the name THIS client gives that item.
-- An enchant scroll's ids come from ns.MH_ENCHANT_IDS (recipe spell -> item, both ranks). MEASURED 23 Dec 2026, wago DB2
-- ItemSparse 12.1.7.71586: all 18 scroll entries and all 24 item entries carry exactly our `ah` name in English, and both
-- ranks share one name in all 8 languages. So an English client keeps `ah`: same name, and no wait for the item to load.
--------------------------------------------------------------------------------

local pendingNames = {} -- [itemID] = true: name asked for, not answered yet (the Enchants tab redraws on the answer)

--- @return table item ids of this entry, best rank first (a kit, gem or shoulder scroll: just its own id)
local function EntryItemIds(e)
	if e.iid then
		return { e.iid }
	end
	local found = {}
	for _, row in pairs(ns.MH_ENCHANT_IDS or {}) do
		if e.sid and row[4] == e.sid then
			found[#found + 1] = row
		end
	end
	table.sort(found, function(a, b)
		return a[3] > b[3]
	end)
	local ids = {}
	for i, row in ipairs(found) do
		ids[i] = row[5]
	end
	return ids
end

--- @return string|nil the name this client shows and searches; nil while the client is still loading the item
local function EntryName(e)
	local loc = GetLocale and GetLocale() or "enUS"
	if loc == "enUS" or loc == "enGB" then
		return e.ah
	end
	local id = EntryItemIds(e)[1]
	if not (id and C_Item) then
		return e.ah
	end
	if C_Item.GetItemNameByID then
		local ok, n = pcall(C_Item.GetItemNameByID, id)
		if ok and type(n) == "string" and n ~= "" then
			pendingNames[id] = nil
			return n
		end
	end
	pendingNames[id] = true
	if C_Item.RequestLoadItemDataByID then
		pcall(C_Item.RequestLoadItemDataByID, id)
	end
	return nil
end

-- Rendert een enchant-entry als klikbare link en registreert de AH-naam onder
-- de link-key ("spell:ID" / "item:ID") in `map` zodat een klik 'm kan kopiëren.
local function LinkOf(map, e)
	if not e then
		return "?"
	end
	if e.sid then
		if map then
			map["spell:" .. e.sid] = e
			EntryName(e) -- asks the client for the name now, so a click finds it ready
		end
		if ns.GetSpellLinkMarkup then
			return ns:GetSpellLinkMarkup(e.sid, e.ah)
		end
		return e.ah or ("spell " .. tostring(e.sid))
	elseif e.iid then
		if map then
			map["item:" .. e.iid] = e
			EntryName(e)
		end
		if ns.GetItemLinkMarkup then
			return ns:GetItemLinkMarkup(e.iid, e.ah)
		end
		return e.ah or ("item " .. tostring(e.iid))
	end
	return e.ah or "?"
end

--- The by-stat pick as rendered links, one per stat tied at the top (TopStatsTied), joined with " / ". Falls back to
--- `stat` alone when the weights could not be read. nil = no by-stat pick.
local function ByStatLinks(byStatMap, stat, map)
	local parts = {}
	for _, st in ipairs(TopStatsTied() or { stat }) do
		if byStatMap[st] then
			parts[#parts + 1] = LinkOf(map, byStatMap[st])
		end
	end
	return #parts > 0 and table.concat(parts, " / ") or nil
end

-- Aanbevolen enchant-tekst (gerenderde links) per slot, of nil = geen suggestie.
local function Recommend(slotId, stat, map)
	if slotId == 16 then
		-- Death Knights use class runeforges, not weapon enchants (see the Blood DK note above;
		-- mh-research 3 Oct 2026 found the code offering them Acuity/Berserker's anyway).
		local _, classToken = UnitClass("player")
		if classToken == "DEATHKNIGHT" then
			return nil
		end
		local byStat = ByStatLinks(WEAPON_BY_STAT, stat, map)
		local hashey = " / " .. LinkOf(map, WEAPON_HASHEY)
		-- Tanks and healers lead with the primary-stat proc; damage specs lead with their
		-- secondary. Both are offered either way — one guide's survey is a strong hint and
		-- the footer still points at a class guide for true best-in-slot.
		local role = ns.GetPlayerRoleKey and ns.GetPlayerRoleKey()
		if role == "tank" or role == "heal" then
			local first = LinkOf(map, WEAPON_PRIMARY)
			if byStat then
				return ns:L("ENCHANT_PICK") .. " " .. first .. " / " .. byStat .. hashey
			end
			return ns:L("ENCHANT_PICK") .. " " .. first .. hashey
		end
		if byStat then
			return ns:L("ENCHANT_PICK") .. " " .. byStat .. " / " .. LinkOf(map, WEAPON_PRIMARY) .. hashey
		end
		return ns:L("ENCHANT_PICK") .. " " .. LinkOf(map, WEAPON_PRIMARY) .. hashey
	elseif slotId == 11 or slotId == 12 then
		--- ⚠️ THE WHOLE RING MODEL WAS THE WRONG SHAPE, not merely missing a row. We picked
		--- a ring by your best secondary stat, so a ring enchant that grants no secondary
		--- stat could never be suggested by construction — and Eyes of the Eagle, which
		--- raises critical strike EFFECTIVENESS, is what five of the six specs the audit
		--- checked actually want. Only Prot Paladin took a flat-stat ring.
		---
		--- Confirmed by Rob's client on 19 aug: `/mh spell 1236059` came back "Enchant Ring
		--- - Eyes of the Eagle". The four stat rings stay as the alternative, because a
		--- guide majority is not a rule and the footer already says to check a class guide
		--- for true best-in-slot.
		local first = LinkOf(map, RING_EFFECT)
		local byStat = ByStatLinks(RING_BY_STAT, stat, map)
		if byStat then
			return ns:L("ENCHANT_PICK") .. " " .. first .. " / " .. byStat
		end
		return first
	elseif slotId == 5 then
		return LinkOf(map, CHEST_PRIMARY)
	elseif slotId == 1 then -- head: tertiary keuze
		local parts = {}
		for _, e in ipairs(HEAD_TERTIARY) do
			parts[#parts + 1] = LinkOf(map, e)
		end
		return ns:L("ENCHANT_PICK") .. " " .. table.concat(parts, " / ")
	elseif slotId == 3 then -- shoulders: the same tertiary choice as head and feet (Rob, 25 Oct 2026)
		local parts = {}
		for _, e in ipairs(SHOULDER_TERTIARY) do
			parts[#parts + 1] = LinkOf(map, e)
		end
		return ns:L("ENCHANT_PICK") .. " " .. table.concat(parts, " / ")
	elseif slotId == 8 then -- feet: tertiary keuze
		local parts = {}
		for _, e in ipairs(FEET_TERTIARY) do
			parts[#parts + 1] = LinkOf(map, e)
		end
		return ns:L("ENCHANT_PICK") .. " " .. table.concat(parts, " / ")
	elseif slotId == 7 then -- legs: hoofdstat kiest kit of thread; binnen elk nog een keuze
		local function bothOf(list)
			local parts = {}
			for _, e in ipairs(list) do
				parts[#parts + 1] = LinkOf(map, e)
			end
			return ns:L("ENCHANT_PICK") .. " " .. table.concat(parts, " / ")
		end
		local p = PrimaryStat()
		if p == "int" then
			return bothOf(LEG_INT)
		elseif p == "agi" or p == "str" then
			return bothOf(LEG_AGISTR)
		end
		-- Onbekende hoofdstat: allebei de families met hun label, zoals voorheen.
		return ns:L("ENCHANT_LEGS_AGISTR")
			.. " "
			.. bothOf(LEG_AGISTR)
			.. "   "
			.. ns:L("ENCHANT_LEGS_INT")
			.. " "
			.. bothOf(LEG_INT)
	end
	return nil
end

-- Aanbevolen gem: +16 top-stat (mineraal) + 7 tweede-stat (prefix). Gerenderde link
-- (klikbaar → AH-naam) of nil als de spec/weights onbekend zijn (never-lie: geen gok).
local function RecommendGem(map)
	local r = RankedStats()
	if not r then
		return nil
	end
	local e = GEM_BY_PAIR[r[1] .. "|" .. r[2]]
	return e and LinkOf(map, e) or nil
end

--------------------------------------------------------------------------------
-- Rapport-regels (gedeeld door paneel + /mh enchants)
--------------------------------------------------------------------------------

-- @param map table|nil  ontvangt link-key → advies-entry (alleen nodig voor 't paneel; de naam volgt bij de klik)
-- @return table lines
local function BuildReportLines(map)
	local lines = {}
	local stat = TopStat()
	local statLabel = stat and ns:L("ENCHANT_STAT_" .. string.upper(stat)) or "?"
	-- A tie names both (Frost Mage: "Crit / Mastery"), like the advice below it (ByStatLinks).
	local tied = TopStatsTied()
	if tied and #tied > 1 then
		local parts = {}
		for _, st in ipairs(tied) do
			parts[#parts + 1] = ns:L("ENCHANT_STAT_" .. string.upper(st))
		end
		statLabel = table.concat(parts, " / ")
	end
	lines[#lines + 1] = "|cffe8c36a" .. ns:L("ENCHANT_HEADER_FMT"):format(statLabel) .. "|r"
	for _, s in ipairs(SLOTS) do
		local hasItem, enchanted = SlotState(s.id)
		if hasItem then
			local label = (s.id == 16 and (_G.WEAPON or "Weapon")) or _G[s.label] or s.label
			-- Shoulders used to be "optional" here, in grey. Rob, 25 Oct 2026: "laat schouders zonder enchant net als
			-- helm en voeten als ontbrekend zien" - it is the same Speed / Leech / Avoidance choice as head and feet,
			-- which were always "missing", and both his Prot Paladin and Carola's Shaman carry one.
			if enchanted then
				local ench = SlotEnchantText(s.id)
				local tail = ench and (": " .. ench) or ""
				-- Ook bij een al-geënchant slot de aanbevolen enchant tonen (klikbare
				-- link), zodat je je huidige enchant kunt vergelijken (Rob 24 jun).
				local rec = Recommend(s.id, stat, map)
				local recTail = rec and ("  " .. ns:L("ENCHANT_RECOMMEND") .. " " .. rec) or ""
				lines[#lines + 1] = ("|cff8cd98c%s — %s%s|r%s"):format(label, ns:L("ENCHANT_OK"), tail, recTail)
			else
				local rec = Recommend(s.id, stat, map)
				local tail = rec and ("  " .. ns:L("ENCHANT_RECOMMEND") .. " " .. rec) or ""
				lines[#lines + 1] = ("|cffe66b6b%s — %s|r%s"):format(label, ns:L("ENCHANT_MISSING"), tail)
			end
		end
	end

	-- Witregels tussen de enchant- en gem-sectie voor lucht (Rob 24 jun).
	lines[#lines + 1] = " "
	lines[#lines + 1] = " "

	-- Gem-sectie: 1× unieke Eversong Diamond (+32 primary) + secundaire dual-gems in
	-- de overige sockets. Toont per slot de gesockete gem(s) én eventuele lege sockets.
	local ranked = RankedStats()
	local s1 = ranked and ranked[1]
	local s2 = ranked and ranked[2]
	local s1L = s1 and ns:L("ENCHANT_STAT_" .. string.upper(s1)) or "?"
	local s2L = s2 and ns:L("ENCHANT_STAT_" .. string.upper(s2)) or "?"
	lines[#lines + 1] = "|cffe8c36a" .. ns:L("GEM_HEADER_FMT"):format(s1L, s2L) .. "|r"
	local gemRec = RecommendGem(map)
	local diamondLink = LinkOf(map, DIAMOND_REC)
	-- Best-setup: 1 diamant (uniek) + secundair in de rest.
	if gemRec then
		lines[#lines + 1] = ("|cffc8b88a%s|r"):format(ns:L("GEM_BEST_FMT"):format(diamondLink, gemRec))
	end
	local foundEmpty = false
	for _, gs in ipairs(GEM_SLOTS) do
		local link = GetInventoryItemLink and GetInventoryItemLink("player", gs.id)
		if link then
			local label = (gs.id == 16 and (_G.WEAPON or "Weapon")) or _G[gs.label] or gs.label
			-- Gesockete gem(s) tonen (groen, klikbare gem-links).
			local gems = SocketedGemLinks(link)
			if #gems > 0 then
				lines[#lines + 1] = ("|cff8cd98c%s — %s|r"):format(label, table.concat(gems, ", "))
			end
			-- Lege sockets vlaggen (rood + aanrader).
			local n = EmptySocketCount(gs.id)
			if n > 0 then
				foundEmpty = true
				local cnt = n > 1 and (" ×" .. n) or ""
				local tail = gemRec and ("  " .. ns:L("ENCHANT_RECOMMEND") .. " " .. gemRec) or ""
				lines[#lines + 1] = ("|cffe66b6b%s — %s%s|r%s"):format(label, ns:L("GEM_MISSING"), cnt, tail)
			end
		end
	end
	-- Mis je je unieke diamant nog? Eén keer aanstippen (geen tweede; unique-equipped).
	if not HasDiamondEquipped() then
		lines[#lines + 1] = ("|cffe6c86b%s|r"):format(ns:L("GEM_NO_DIAMOND"):format(diamondLink))
	end
	if not foundEmpty then
		lines[#lines + 1] = ("|cff8cd98c%s|r"):format(ns:L("GEM_OK"))
	end

	lines[#lines + 1] = "|cff9aa0a8" .. ns:L("ENCHANT_FOOTER") .. "|r"
	return lines
end

-- /mh enchants (blijft als handig commando; standaard-route is het paneel).
--- Compact counts for the character side panel: missing enchants, empty sockets.
--- Returns nil, nil when nothing could be read, so a caller can stay silent rather
--- than announce a confident "0 problems" it has no basis for.
---
--- Counts only slots that actually HAVE an item: an empty slot has no missing
--- enchant, it has no item. Reuses SlotState/EmptySocketCount so the panel and the
--- full report can never disagree — one source of truth per fact.
function ns.GetGearEnchantSummary()
	if not GetInventoryItemLink then
		return nil, nil
	end
	local sawItem = false
	local missing, sockets = 0, 0
	for _, s in ipairs(SLOTS) do
		local has, enchanted = SlotState(s.id)
		if has then
			sawItem = true
			if not enchanted then
				missing = missing + 1
			end
		end
	end
	for _, gs in ipairs(GEM_SLOTS) do
		local n = EmptySocketCount(gs.id)
		if n and n > 0 then
			sockets = sockets + n
		end
	end
	if not sawItem then
		return nil, nil -- nothing readable; say nothing
	end
	return missing, sockets
end

--------------------------------------------------------------------------------
-- Per slot: is the enchant on it one we advise? (Rob, 22 Oct 2026, option C: a colour per slot in the character
-- side panel, with a yellow "can't tell". Idea from the CurseForge addon Inspect for EllesmereUI.)
--------------------------------------------------------------------------------

--- The advice entries Recommend() would show for this slot, as a flat list, plus whether the advice could be fully
--- worked out. `complete = false` when it leans on a stat we could not read: then an enchant outside the list is
--- "can't tell", not "not our advice".
local function AdviceFor(slotId, stats)
	local list, complete = {}, true
	local function add(e)
		list[#list + 1] = e
	end
	-- The by-stat enchant for every stat tied at the top (TopStatsTied).
	local function addByStat(map)
		local any = false
		for _, st in ipairs(stats or {}) do
			if map[st] then
				add(map[st])
				any = true
			end
		end
		if not any then
			complete = false
		end
	end
	if slotId == 16 then
		add(WEAPON_PRIMARY)
		add(WEAPON_HASHEY)
		addByStat(WEAPON_BY_STAT)
	elseif slotId == 11 or slotId == 12 then
		add(RING_EFFECT)
		addByStat(RING_BY_STAT)
	elseif slotId == 5 then
		add(CHEST_PRIMARY)
	elseif slotId == 1 then
		for _, e in ipairs(HEAD_TERTIARY) do
			add(e)
		end
	elseif slotId == 8 then
		for _, e in ipairs(FEET_TERTIARY) do
			add(e)
		end
	elseif slotId == 3 then
		for _, e in ipairs(SHOULDER_TERTIARY) do
			add(e)
		end
	elseif slotId == 7 then
		local p = PrimaryStat()
		if p ~= "int" then
			for _, e in ipairs(LEG_AGISTR) do
				add(e)
			end
		end
		if p ~= "agi" and p ~= "str" then
			for _, e in ipairs(LEG_INT) do
				add(e)
			end
		end
		if not p then
			complete = false
		end
	end
	return list, complete
end

--- Names (English, from ns.MH_ENCHANT_IDS) of every rank of the advised enchants. An advice entry names one rank (a
--- recipe spell covers both ranks; a leg kit or a shoulder scroll item is one rank), so match by the measured row
--- and take its name: then rank 1 of an advised enchant still counts as advised.
local function AdvisedNames(list)
	local names = {}
	for _, row in pairs(ns.MH_ENCHANT_IDS or {}) do
		for _, e in ipairs(list) do
			if (e.sid and row[4] == e.sid) or (e.iid and row[5] == e.iid) then
				names[row[2]] = true
			end
		end
	end
	return names
end

--- The enchant line the player's own client writes, without the rank icon. nil when it could not be read.
local function ClientEnchantName(slotId)
	local t = SlotEnchantText(slotId)
	if not t then
		return nil
	end
	t = t:gsub("|A:[^|]*|a", ""):gsub("%s+$", "")
	-- "Enchant Weapon - Arcane Mastery" -> "Arcane Mastery" (Rob's screenshot, 22 Oct 2026: the slot name is already in
	-- front of it). Where the slot stands differs per language: see EnchantName.lua.
	t = ns.EnchantShortName(t)
	return t ~= "" and t or nil
end

--- One row per enchantable slot that holds an item, for the character side panel.
--- state: "ours" (an enchant we advise), "other" (a Midnight enchant we know, not our advice), "missing" (none),
--- "unknown" (we cannot tell: an enchant id we never measured, or advice that needs a stat we could not read),
--- "optional" (no longer used: shoulders count as "missing" since 25 Oct 2026), "noadvice" (a Death Knight's
--- runeforge: MH gives a DK no weapon advice, so no verdict).
--- For the tooltip on the row (24 Dec 2026): itemId = the scroll or kit of this enchant, spellId = a runeforge's spell,
--- unread = true when it is "unknown" only because a stat could not be read.
--- @return table|nil rows { slotId, label, state, name, rank, itemId, spellId, unread } — nil when nothing could be read
function ns.GetGearEnchantSlots()
	if not GetInventoryItemLink then
		return nil
	end
	local stats = TopStatsTied()
	local _, classToken = UnitClass("player")
	local rows = {}
	for _, s in ipairs(SLOTS) do
		local link = GetInventoryItemLink("player", s.id)
		if link then
			local label = (s.id == 16 and (_G.WEAPON or "Weapon")) or _G[s.label] or s.label
			local enchantID = tonumber(link:match("item:%d+:(%d*)") or "") or 0
			local row = { slotId = s.id, label = label }
			if enchantID == 0 then
				row.state = "missing"
			else
				local known = ns.MH_ENCHANT_IDS and ns.MH_ENCHANT_IDS[enchantID]
				row.name = ClientEnchantName(s.id) or (known and known[2])
				row.itemId = known and known[5]
				if s.id == 16 and classToken == "DEATHKNIGHT" then
					row.state = "noadvice"
					row.name = row.name or (ns.MH_DK_RUNEFORGES and ns.MH_DK_RUNEFORGES[enchantID])
					row.spellId = ns.MH_DK_RUNEFORGE_SPELLS and ns.MH_DK_RUNEFORGE_SPELLS[enchantID]
				elseif known and known[1] == "RANGED_WEAPON" then
					-- A scope on a bow or gun: MH has no scope advice, so no verdict either way.
					row.state = "noadvice"
				elseif not known then
					row.state = "unknown"
				else
					row.rank = known[3]
					local list, complete = AdviceFor(s.id, stats)
					if AdvisedNames(list)[known[2]] then
						row.state = "ours"
					elseif complete then
						row.state = "other"
					else
						row.state = "unknown"
						row.unread = true
					end
				end
			end
			rows[#rows + 1] = row
		end
	end
	return #rows > 0 and rows or nil
end

--- What the Enchants tab recommends for this slot, one enchant per line, and whether it is a choice. It is the tab's own
--- text (Recommend), cut into lines, so the two can never say something different. nil = MH has no advice here.
local function AdviceLines(slotId)
	-- A map, so LinkOf asks the client for names that are still loading (the panel draws the tooltip again then).
	local text = Recommend(slotId, TopStat(), {})
	if not text then
		return nil, false
	end
	local pick, choice = ns:L("ENCHANT_PICK") .. " ", false
	while true do
		local a, b = text:find(pick, 1, true)
		if not a then
			break
		end
		text, choice = text:sub(1, a - 1) .. text:sub(b + 1), true
	end
	text = text:gsub("|h|r%s*/%s*", "|h|r\n"):gsub("|h|r%s%s+", "|h|r\n"):gsub("|H.-|h(.-)|h", "%1")
	local lines = {}
	for line in text:gmatch("[^\n]+") do
		lines[#lines + 1] = line
	end
	return lines, choice
end

--- The tooltip of one line in the Gear check beside the character window (Rob, 24 Dec 2026: "in midnight zie ik de
--- enchants namen ... kunnen die ook tooltips krijgen ?"). The game's own tooltip of the enchant that is on it; what MH
--- recommends when it is missing, another one, or one we cannot judge.
--- @param tt table a tooltip that already has its owner; the caller shows it
--- @param row table a row of ns.GetGearEnchantSlots()
function ns.FillGearEnchantTooltip(tt, row)
	local own = false
	if row.itemId and tt.SetItemByID then
		own = pcall(tt.SetItemByID, tt, row.itemId)
	elseif row.spellId and tt.SetSpellByID then
		own = pcall(tt.SetSpellByID, tt, row.spellId)
	end
	if not own or (tt:NumLines() or 0) == 0 then
		if row.state == "missing" then
			tt:AddLine(ns:L("CHARPANEL_SLOT_MISSING_FMT"):format(row.label), 1, 0.42, 0.42)
		else
			tt:AddLine(("%s: %s"):format(row.label, row.name or "?"), 1, 0.9, 0.6)
		end
	else
		tt:AddLine(" ")
	end
	if row.state == "noadvice" then
		tt:AddLine(ns:L("CHARTIP_NOADVICE"), 0.85, 0.83, 0.78, true)
	elseif row.state == "unknown" then
		tt:AddLine(ns:L(row.unread and "CHARTIP_UNREAD" or "CHARTIP_UNKNOWN"), 1, 0.95, 0.3, true)
	end
	if row.state == "missing" or row.state == "other" or row.state == "unknown" then
		local lines, choice = AdviceLines(row.slotId)
		if lines then
			tt:AddLine(ns:L(choice and "CHARTIP_ADVICE_PICK" or "CHARTIP_ADVICE"), 0.35, 1, 0.45, true)
			for _, line in ipairs(lines) do
				tt:AddLine(line, 1, 1, 1, true)
			end
		else
			tt:AddLine(ns:L("CHARTIP_NOADVICE"), 0.85, 0.83, 0.78, true)
		end
	end
	tt:AddLine(ns:L("CHARTIP_CLICK"), 0.6, 0.6, 0.6, true)
end

--- Per socketed slot with an empty socket: { label, count }. Same count as the Enchants tab (EmptySocketCount).
function ns.GetGearEmptySocketSlots()
	local out = {}
	if not GetInventoryItemLink then
		return out
	end
	for _, gs in ipairs(GEM_SLOTS) do
		local n = EmptySocketCount(gs.id)
		if n and n > 0 then
			local label = (gs.id == 16 and (_G.WEAPON or "Weapon")) or _G[gs.label] or gs.label
			out[#out + 1] = { label = label, count = n }
		end
	end
	return out
end

--- The shopping rows for `/mh ready` (Rob, 6 Oct 2026: "kunnen we zo een lijst ook maken voor onze enchants en
--- empty sockets?" -> one list for the whole raid night). One row per thing to BUY, with the FIRST pick of the
--- same advice the Enchants tab gives (Recommend/RecommendGem above), so the two can never disagree about the lead
--- choice. Where the tab offers a choice (head, feet, legs, ring, weapon), `choice` says so: the window shows it
--- and the Enchants tab keeps all options. Shoulders are in since 25 Oct 2026, like head and feet (Rob).
--- `name` is what THIS client calls the item (nil while it is still loading: show "…", ask again); `ids` holds every
--- rank, for counting; `en` is our English name, for the diagnosis only.
--- @param everySlot boolean|nil true = as if nothing were enchanted (only for `/mh enchants names`)
--- @return table rows { label, name|nil, en, ids, iid|nil, sid|nil, need, choice }
function ns.GetGearShoppingRows(everySlot)
	local rows = {}
	if not GetInventoryItemLink then
		return rows
	end
	local stat = TopStat()
	local _, classToken = UnitClass("player")
	local role = ns.GetPlayerRoleKey and ns.GetPlayerRoleKey()
	local function pick(slotId)
		if slotId == 16 then
			if classToken == "DEATHKNIGHT" then
				return nil
			end
			if role == "tank" or role == "heal" then
				return WEAPON_PRIMARY, true
			end
			return (stat and WEAPON_BY_STAT[stat]) or WEAPON_PRIMARY, true
		elseif slotId == 11 or slotId == 12 then
			return RING_EFFECT, true
		elseif slotId == 5 then
			return CHEST_PRIMARY, false
		elseif slotId == 1 then
			return HEAD_TERTIARY[1], true
		elseif slotId == 8 then
			return FEET_TERTIARY[1], true
		elseif slotId == 3 then
			return SHOULDER_TERTIARY[1], true
		elseif slotId == 7 then
			local p = PrimaryStat()
			if p == "int" then
				return LEG_INT[1], true
			elseif p == "agi" or p == "str" then
				return LEG_AGISTR[1], true
			end
		end
		return nil
	end
	local byName = {}
	local function add(label, e, n, choice)
		if not (e and e.ah) then
			return
		end
		local r = byName[e.ah]
		if r then
			r.need = r.need + n
			r.label = r.label .. ", " .. label
			return
		end
		r = { label = label, name = EntryName(e), en = e.ah, ids = EntryItemIds(e), iid = e.iid, sid = e.sid, need = n,
			choice = choice }
		byName[e.ah] = r
		rows[#rows + 1] = r
	end
	for _, s in ipairs(SLOTS) do
		local hasItem, enchanted = SlotState(s.id)
		if hasItem and (everySlot or not enchanted) then
			local e, choice = pick(s.id)
			local label = (s.id == 16 and (_G.WEAPON or "Weapon")) or _G[s.label] or s.label
			add(label, e, 1, choice)
		end
	end
	-- Empty sockets: one gets the unique diamond if none is worn, the rest the dual-stat gem.
	local empty = 0
	for _, gs in ipairs(GEM_SLOTS) do
		empty = empty + EmptySocketCount(gs.id)
	end
	if empty > 0 then
		local label = ns:L("GEM_SOCKETS_LABEL")
		if not HasDiamondEquipped() then
			add(label, DIAMOND_REC, 1, false)
			empty = empty - 1
		end
		local r = RankedStats()
		local gem = r and GEM_BY_PAIR[r[1] .. "|" .. r[2]]
		if empty > 0 and gem then
			add(label, gem, empty, false)
		end
	end
	return rows
end

function ns.PrintGearEnchantCheck()
	print(("|cffffcc00%s|r"):format(ns:L("PRINT_PREFIX")))
	for _, line in ipairs(BuildReportLines(nil)) do
		print("  " .. line)
	end
end

--------------------------------------------------------------------------------
-- Paneel (tab "enchants")
--------------------------------------------------------------------------------

local ui

--- The first equipped slot with an empty socket, or nil.
---
--- Shared by the button and its own enable/disable, so the button can never offer to
--- open a window for a slot the report is not complaining about.
local function FirstEmptySocketSlot()
	for _, gs in ipairs(GEM_SLOTS) do
		if EmptySocketCount(gs.id) > 0 then
			return gs.id, (gs.label and _G[gs.label]) or ("slot " .. gs.id)
		end
	end
	return nil
end

function ns.RefreshGearEnchantPanel()
	if not (ui and ui.body) then
		return
	end
	ui.linkAH = ui.linkAH or {}
	wipe(ui.linkAH)
	ui.body:SetText(table.concat(BuildReportLines(ui.linkAH), "|n"))

	--- ⚠️ THE BUTTON ONLY EXISTS WHEN THERE IS SOMETHING TO SOCKET. Cisca did not know
	--- how to get a gem into a socket, and "socket 1x Eversong Diamond" is a verb you
	--- have to already know. A button that opens the window is the answer, but a button
	--- that is always there and does nothing when you have no empty socket teaches the
	--- opposite lesson — that our buttons are unreliable.
	if ui.socketBtn then
		local slotId, slotName = FirstEmptySocketSlot()
		ui.socketSlot = slotId
		if slotId then
			ui.socketBtn:SetText((ns:L("GEM_OPEN_SOCKET_FMT")):format(slotName))
			ui.socketBtn:SetWidth(ui.socketBtn:GetTextWidth() + 30)
			ui.socketBtn:Show()
		else
			ui.socketBtn:Hide()
		end
	end
end

function ns.BuildGearEnchantPanel(panel)
	if not panel or panel._mhEnchantBuilt then
		return
	end
	panel._mhEnchantBuilt = true
	if panel._body then
		panel._body:Hide()
	end
	if panel._header then
		panel._header:Hide()
	end

	local title = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	title:SetFontObject(ns.MHScalableFont("GameFontHighlightLarge"))
	title:SetPoint("TOPLEFT", panel, "TOPLEFT", 14, -12)
	title:SetText(ns:L("TAB_ENCHANTS"))

	local subtitle = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	subtitle:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
	subtitle:SetPoint("RIGHT", panel, "RIGHT", -14, 0)
	subtitle:SetJustifyH("LEFT")
	subtitle:SetWordWrap(true)
	subtitle:SetTextColor(0.75, 0.78, 0.82)
	subtitle:SetText(ns:L("ENCHANT_SUBTITLE"))

	-- Kopieerbalk onderaan (consumables-patroon): klik een suggestie → naam hier,
	-- voorgeselecteerd voor Ctrl+C (AH-zoekopdracht).
	local copyLabel = panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	copyLabel:SetFontObject(ns.MHScalableFont("GameFontDisableSmall"))
	copyLabel:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 14, 16)
	copyLabel:SetJustifyH("LEFT")
	copyLabel:SetText(ns:L("ENCHANT_COPY_LABEL"))
	copyLabel:SetTextColor(0.62, 0.60, 0.55)

	--- "Open the socket window" — measured on 19 aug before it was written. `/mh socket`
	--- reported the frame actually on screen after the call, not merely that the call did
	--- not error, because 12.x has protected a great many UI actions and a protected one
	--- fails quietly. It opened, so the button is honest.
	---
	--- Sits above the copy bar rather than in the report text: the report is a read-only
	--- EditBox whose links go to the auction-house copy box, and threading an action into
	--- that would make one click mean two things.
	local socketBtn = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
	socketBtn:SetHeight(22)
	socketBtn:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 14, 44)
	socketBtn:Hide() -- Refresh decides; there may be nothing to socket
	socketBtn:SetScript("OnClick", function()
		local slotId = ui and ui.socketSlot
		if not slotId or not SocketInventoryItem then
			return
		end
		-- Guarded: if 12.x ever protects this, the click must do nothing rather than
		-- throw a Lua error at someone who only wanted help with a gem.
		pcall(SocketInventoryItem, slotId)
	end)

	local copyBox = CreateFrame("EditBox", "MidnightHelperEnchantCopyBox", panel, "InputBoxTemplate")
	copyBox:SetHeight(20)
	copyBox:SetPoint("LEFT", copyLabel, "RIGHT", 10, 0)
	copyBox:SetPoint("RIGHT", panel, "RIGHT", -18, 0)
	copyBox:SetAutoFocus(false)
	copyBox:SetScript("OnEscapePressed", function(self)
		self:ClearFocus()
	end)
	copyBox:SetScript("OnEditFocusGained", function(self)
		self:HighlightText()
	end)

	-- Read-only EditBox → klikbare/hoverbare enchant-links.
	-- 🔴 Rob's screenshot, 22 Oct 2026: a long report ran past the bottom, under the socket button and over the copy bar
	-- (Neck/Wrist lines unreadable). The EditBox now sits in a ScrollFrame that ends above the button. An EditBox keeps
	-- its links inside a ScrollFrame (that is why DelveTipMarkup uses one), so the clicks to the copy bar still work.
	local scroll = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", subtitle, "BOTTOMLEFT", 0, -12)
	scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -34, 72)
	local body = CreateFrame("EditBox", nil, scroll)
	body:SetMultiLine(true)
	body:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	body:SetJustifyH("LEFT")
	body:SetAutoFocus(false)
	body:EnableMouse(true)
	body:SetSpacing(6)
	if body.SetMaxLetters then
		body:SetMaxLetters(0)
	end
	-- Width follows the scroll area; the height grows with the text (a multi-line EditBox sizes itself to it).
	body:SetWidth(400)
	scroll:SetScrollChild(body)
	scroll:SetScript("OnSizeChanged", function(_, w)
		if w and w > 0 then
			body:SetWidth(w)
		end
	end)
	body:SetScript("OnEscapePressed", body.ClearFocus)
	if ns.AttachDelveTipHyperlinksToEditBox then
		ns:AttachDelveTipHyperlinksToEditBox(body)
	end

	ui = { panel = panel, title = title, subtitle = subtitle, body = body, copyBox = copyBox, copyLabel = copyLabel, socketBtn = socketBtn, linkAH = {} }

	-- Klik op een enchant-link → AH-naam naar de kopieerbalk (val terug op de
	-- tooltip-handler als we de link niet kennen).
	body:SetScript("OnHyperlinkClick", function(_, linkData)
		local e = ui.linkAH and ui.linkAH[linkData]
		local name = e and EntryName(e)
		if name and name ~= "" then
			copyBox:SetText(name)
			copyBox:SetFocus()
			copyBox:HighlightText()
		end
	end)

	panel:SetScript("OnShow", function()
		ns.RefreshGearEnchantPanel()
	end)

	local ev = CreateFrame("Frame")
	ev:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
	ev:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")
	-- Een enchant op een al-gedragen stuk wisselt het item niet, dus
	-- PLAYER_EQUIPMENT_CHANGED vuurt niet — UNIT_INVENTORY_CHANGED (speler) wél.
	ev:RegisterEvent("UNIT_INVENTORY_CHANGED")
	ev:RegisterEvent("ITEM_DATA_LOAD_RESULT") -- a name we asked for (EntryName) arrived: `unit` is the item id then
	ev:SetScript("OnEvent", function(_, event, unit, loaded)
		if event == "ITEM_DATA_LOAD_RESULT" then
			if not (unit and pendingNames[unit]) then
				return
			end
			pendingNames[unit] = nil
			if loaded == false then
				return -- no answer: redrawing would only ask again, for ever
			end
		end
		if event == "UNIT_INVENTORY_CHANGED" and unit and unit ~= "player" then
			return
		end
		if ui and ui.panel and ui.panel:IsShown() then
			-- Korte vertraging: de item-link toont de nieuwe enchantID soms pas een frame later.
			if C_Timer and C_Timer.After then
				C_Timer.After(0.1, ns.RefreshGearEnchantPanel)
			else
				ns.RefreshGearEnchantPanel()
			end
		end
	end)

	ns.RefreshGearEnchantPanel()
end

-- Titel/subtitel meeverversen bij taalwissel.
do
	local orig = ns.RefreshLocaleUI
	function ns:RefreshLocaleUI()
		if orig then
			orig(self)
		end
		if ui and ui.title then
			ui.title:SetText(ns:L("TAB_ENCHANTS"))
			ui.subtitle:SetText(ns:L("ENCHANT_SUBTITLE"))
			if ui.copyLabel then
				ui.copyLabel:SetText(ns:L("ENCHANT_COPY_LABEL"))
			end
			if ui.panel and ui.panel:IsShown() then
				ns.RefreshGearEnchantPanel()
			end
		end
	end
end
