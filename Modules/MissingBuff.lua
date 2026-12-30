--[[
	Missing Buff — engine + doorlopend icoon (Rob-wens 3 jul 2026).

	Toont een versleepbaar icoon zodra jij een onderhoudbare class-buff kunt casten
	maar NIET actief hebt (raid-buff/vorm/shield/imbue/poison/stance/pet). Verdwijnt
	zodra alles op orde is. Klikbaar om de buff te casten (secure; attribuut/positie
	worden alleen buiten combat gewijzigd → geen protected-frame-problemen in combat).

	Detectie hergebruikt dezelfde veilige patronen als ConsumableReadyCheck:
	C_SpellBook.IsSpellKnown (geleerd?), C_UnitAuras.GetPlayerAuraBySpellID (actief?),
	GetWeaponEnchantInfo (imbue?), GetShapeshiftForm (vorm/stance), UnitExists/UnitIsDead
	(pet). Alles read-only + pcall-geguard.
]]

local _, ns = ...

--------------------------------------------------------------------------------
-- Detectie-helpers
--------------------------------------------------------------------------------

local function IsKnown(spellID)
	if not spellID then
		return false
	end
	if C_SpellBook and C_SpellBook.IsSpellKnown then
		local ok, known = pcall(C_SpellBook.IsSpellKnown, spellID)
		if ok and known then
			return true
		end
		-- talenten/pet-spells kunnen via IsSpellKnownOrOverridesKnown zichtbaar zijn
		if C_SpellBook.IsSpellKnownOrOverridesKnown then
			local ok2, k2 = pcall(C_SpellBook.IsSpellKnownOrOverridesKnown, spellID)
			if ok2 and k2 then
				return true
			end
		end
		return false
	end
	if IsSpellKnown then
		local ok, known = pcall(IsSpellKnown, spellID)
		return ok and known or false
	end
	return false
end

-- nil (unreadable) counts as "has it": never nag about a buff we cannot see. The
-- reminder is hidden wholesale by AurasUnreliable() anyway, but this keeps the
-- fail-quiet behaviour if that gate ever moves.
local function HasBuff(spellID)
	return ns.Aura.HasPlayerAura(spellID) ~= false
end

local function CurrentSpecID()
	local idx = ns.GetSpecialization and ns.GetSpecialization()
	if not idx then
		return nil
	end
	local ok, sid = pcall(ns.GetSpecializationInfo, idx)
	return ok and sid or nil
end

local function SpecMatches(specs, sid)
	if type(specs) ~= "table" then
		return true
	end
	if not sid then
		return false
	end
	for i = 1, #specs do
		if specs[i] == sid then
			return true
		end
	end
	return false
end

local function WeaponEnchant()
	if not GetWeaponEnchantInfo then
		return false, false
	end
	local ok, hasMH, _, _, _, hasOH = pcall(GetWeaponEnchantInfo)
	if not ok then
		return false, false
	end
	return hasMH and true or false, hasOH and true or false
end

local function InAnyForm()
	if not GetShapeshiftForm then
		return false
	end
	local ok, idx = pcall(GetShapeshiftForm)
	return ok and type(idx) == "number" and idx > 0
end

local function SpellName(spellID)
	if C_Spell and C_Spell.GetSpellName then
		local ok, n = pcall(C_Spell.GetSpellName, spellID)
		if ok and n then
			return n
		end
	end
	if GetSpellInfo then
		local ok, n = pcall(GetSpellInfo, spellID)
		if ok and n then
			return n
		end
	end
	return nil
end

local function SpellIcon(spellID)
	if C_Spell and C_Spell.GetSpellTexture then
		local ok, t = pcall(C_Spell.GetSpellTexture, spellID)
		if ok and t then
			return t
		end
	end
	return "Interface\\Icons\\INV_Misc_QuestionMark"
end

local function PlayerMounted()
	if IsMounted and IsMounted() then
		return true
	end
	if UnitOnTaxi and UnitOnTaxi("player") then
		return true
	end
	if UnitInVehicle and UnitInVehicle("player") then
		return true
	end
	return false
end

--- 6 Dec 2026 (Rob, Forever Shaman as a ghost: "Je shield is weg, lightning shield. Klik op het icoon om te casten.
--- Maar dat kan pas als ik weer in leven ben … weghalen totdat ik weer tot leven ben"): dead or a ghost = no reminder
--- that asks you to cast or use something. Shared, so every such reminder asks the same question (ns.PlayerDeadOrGhost).
local function PlayerDeadOrGhost()
	if not UnitIsDeadOrGhost then
		return false
	end
	local ok, v = pcall(UnitIsDeadOrGhost, "player")
	if not ok or (issecretvalue and issecretvalue(v)) then
		return false
	end
	return v and true or false
end
ns.PlayerDeadOrGhost = PlayerDeadOrGhost

--------------------------------------------------------------------------------
-- Missende-buff-berekening
--------------------------------------------------------------------------------

local function AddEntry(out, castSpell, textKey, showCombat, macroTarget)
	out[#out + 1] = {
		spell = castSpell,
		name = SpellName(castSpell) or ("#" .. tostring(castSpell)),
		icon = SpellIcon(castSpell),
		textKey = textKey,
		showCombat = showCombat and true or false,
		macroTarget = macroTarget and true or false,
	}
end

-- Groep-helpers voor ally-buffs. Whitelisted buffs (Beacon/Symbiotic/Source of Magic)
-- zijn op andere units leesbaar; secret-values guarden we weg.
local function GroupUnits()
	local t = { "player" }
	local n = (GetNumGroupMembers and GetNumGroupMembers()) or 0
	if IsInRaid and IsInRaid() then
		for i = 1, n do
			t[#t + 1] = "raid" .. i
		end
	else
		for i = 1, math.max(0, n - 1) do
			t[#t + 1] = "party" .. i
		end
	end
	return t
end

-- Reading a party member's auras is exactly what 12.1 restricts, so this is the first
-- read expected to go dark. An unreadable unit (nil) counts as "already buffed": the
-- reminder must never claim the raid is missing a buff it simply cannot see.
local function GroupHasBuff(spellID)
	for _, u in ipairs(GroupUnits()) do
		if ns.Aura.HasUnitBuff(u, spellID) ~= false then
			return true
		end
	end
	return false
end

--- 🔴 NOT `IsInGroup()`. MEASURED 27 aug: Rob stood ALONE in a ritual site and `/mh mbuff`
--- printed `inGroup=true`, so BUFF ALLY was on his screen with nobody to cast it on. A
--- ritual puts you in an instance group; the game answers "yes, a group" quite correctly,
--- and the question was wrong.
---
--- What an ally-buff needs to know is whether there is somebody to buff. That is a
--- different question from whether a group exists, and only one of them can be answered by
--- counting party slots that actually hold a unit.
local function InGroup()
	if not UnitExists then
		return false
	end
	if IsInRaid and IsInRaid() then
		for i = 1, 40 do
			local u = "raid" .. i
			if UnitExists(u) and not (UnitIsUnit and UnitIsUnit(u, "player")) then
				return true
			end
		end
		return false
	end
	for i = 1, 4 do
		if UnitExists("party" .. i) then
			return true
		end
	end
	return false
end

--- ⚠️ GUARDED 19 aug, and the reason is a warning rather than a crash anyone has seen.
---
--- The 12.1 API notes say more `Unit*` calls return a SECRET when the unit's identity is
--- secret, `UnitGroupRolesAssigned` among them. This used to compare its result to
--- "HEALER" inside a bare `if`, and comparing a secret in a conditional throws.
---
--- DelveCuriosAdvisor.lua:52 already guards the same call and says why: "player is the
--- least likely unit to be secret, which is exactly why this would sit here for months
--- and then fire once, in restricted content, in front of somebody." That argument is
--- STRONGER here — this asks about other group members, not about the player.
---
--- ⚠️ Nobody has confirmed that party roles ever go secret, so this is consistency with
--- a sister module rather than a fix for a measured break. That is also why the
--- behaviour is unchanged: an unreadable role is skipped, exactly as a non-healer is.
---
--- ⚠️ AND THAT LEAVES A REAL BLIND SPOT, named here rather than hidden: "every role was
--- unreadable" and "there is no healer" come out of this function identically, and the
--- caller turns both into "do not suggest Source of Magic". A missing suggestion is the
--- cheaper failure than one naming a healer who is not there, but it IS a failure, and
--- if 12.2 makes party roles secret in earnest this function needs a third state.
local function HealerInGroup()
	for _, u in ipairs(GroupUnits()) do
		if u ~= "player" and UnitGroupRolesAssigned then
			local ok, role = pcall(UnitGroupRolesAssigned, u)
			if ok and not (ns.IsSecretValue and ns.IsSecretValue(role)) and role == "HEALER" then
				return true
			end
		end
	end
	return false
end

-- @return geordende lijst { {spell, name, icon, textKey, showCombat}, ... }
function ns.GetMissingBuffs()
	-- WoW Forever: its own list, ranks and choices (ForeverBuffs.lua; Rob, 8 Nov 2026). The icon and click-to-cast
	-- below are the same for both games.
	if ns.IS_FOREVER and ns.GetForeverMissingBuffs then
		local list = ns.GetForeverMissingBuffs()
		-- 30 Dec 2026: food that gives more XP comes LAST (ForeverFoodXP.lua). Added here and not in GetForeverMissingBuffs:
		-- Do this now reads that one and already has its own line for it.
		if ns.ForeverFoodButtonEntry then
			local ok, food = pcall(ns.ForeverFoodButtonEntry)
			if ok and food then
				list[#list + 1] = food
			end
		end
		-- 30 Dec 2026: and after the food, a mage's untranslated scrolls (ForeverProfGuide.lua, "The scroll button").
		if ns.ForeverScrollButtonEntry then
			local ok, scroll = pcall(ns.ForeverScrollButtonEntry)
			if ok and scroll then
				list[#list + 1] = scroll
			end
		end
		return list
	end
	local out = {}
	local classToken = select(2, UnitClass("player"))
	if not classToken then
		return out
	end
	local sid = CurrentSpecID()

	-- 1) Reguliere defs (raid/self/form/imbue).
	local defs = ns.MISSING_BUFF_DEFS and ns.MISSING_BUFF_DEFS[classToken]
	if type(defs) == "table" then
		for _, d in ipairs(defs) do
			-- unlessSpell (10 Oct 2026): skip this def when a replacing talent is known (Beacon of Virtue).
			if SpecMatches(d.specs, sid) and IsKnown(d.spell) and (not d.reqSpell or IsKnown(d.reqSpell))
				and not (d.unlessSpell and IsPlayerSpell and IsPlayerSpell(d.unlessSpell)) then
				local active, macroTarget
				if d.kind == "imbue_mh" then
					active = (select(1, WeaponEnchant()))
				elseif d.kind == "imbue_oh" then
					active = (select(2, WeaponEnchant()))
				elseif d.kind == "ally" then
					-- Ally-buff: alleen relevant in een groep (je buft een ally). Actief =
					-- iemand in de groep heeft 'm. Source of Magic alleen als er een healer is.
					-- In combat NIET de groep-aura's scannen: ally-buffs tonen daar toch niet
					-- (showCombat=false) en de scan kan 12.x-secret-value-fouten geven.
					macroTarget = true
					if not InGroup() or (InCombatLockdown and InCombatLockdown()) then
						active = true
					elseif d.needHealer and not HealerInGroup() then
						active = true
					else
						active = GroupHasBuff(d.buff or d.spell)
					end
				else
					-- raid / self / form: buff/aura staat op de speler
					active = HasBuff(d.buff or d.spell)
				end
				if not active then
					AddEntry(out, d.spell, d.textKey, d.showCombat, macroTarget)
				end
			end
		end
	end

	-- 2) Warrior-stances (groep): geleerd maar geen stance actief.
	if classToken == "WARRIOR" and type(ns.MISSING_STANCES) == "table" then
		local knowsAny, castSpell, specSpell = false, nil, nil
		for _, s in ipairs(ns.MISSING_STANCES) do
			if IsKnown(s.spell) then
				knowsAny = true
				castSpell = castSpell or s.spell -- eerste (Defensive default)
				-- 10 Oct 2026: zelfde fout als de Imp bij Demonology — Arms en Fury kregen
				-- Defensive Stance. De stance van je spec wint, als je die kent.
				if s.specs and SpecMatches(s.specs, sid) then
					specSpell = specSpell or s.spell
				end
			end
		end
		castSpell = specSpell or castSpell
		if knowsAny and not InAnyForm() then
			AddEntry(out, castSpell, "MBUFF_TXT_STANCE", true)
			out[#out].formApi = true -- read through GetShapeshiftForm, not auras (see UpdateMissingBuff)
		end
	end

	-- 3) Rogue-poisons (groep): 1 lethal + 1 non-lethal.
	if classToken == "ROGUE" and type(ns.MISSING_POISONS) == "table" then
		local function groupMissing(group)
			local knowsAny, castSpell, anyActive, specSpell = false, nil, false, nil
			for _, p in ipairs(group) do
				if IsKnown(p.spell) then
					knowsAny = true
					castSpell = castSpell or p.spell
					-- 10 Oct 2026: Assassination kreeg Instant Poison; Deadly wint voor die spec.
					if p.specs and SpecMatches(p.specs, sid) then
						specSpell = specSpell or p.spell
					end
					if HasBuff(p.spell) then
						anyActive = true
					end
				end
			end
			return knowsAny and not anyActive, specSpell or castSpell
		end
		local mL, cL = groupMissing(ns.MISSING_POISONS.lethal)
		if mL then
			AddEntry(out, cL, "MBUFF_TXT_LETHAL", false)
		end
		local mN, cN = groupMissing(ns.MISSING_POISONS.nonlethal)
		if mN then
			AddEntry(out, cN, "MBUFF_TXT_NONLETHAL", false)
		end
	end

	-- 4) Pets (Hunter/Warlock/Unholy DK): hoort een pet te hebben en heeft er geen (of dood).
	if not PlayerMounted() then
		local petDef = ns.MISSING_PET and ns.MISSING_PET[classToken]
		if petDef then
			local shouldHavePet, castSpell, textKey = false, nil, "MBUFF_TXT_PET"
			if classToken == "HUNTER" then
				if sid == petDef.mmSpec then
					shouldHavePet = IsKnown(petDef.mmPetTalent) -- MM alleen met Unbreakable Bond
				else
					shouldHavePet = true
				end
				castSpell = petDef.call
			elseif classToken == "WARLOCK" then
				shouldHavePet = not HasBuff(petDef.sacrificeBuff) -- Grimoire of Sacrifice = geen pet nodig
				castSpell = petDef.summon
				-- 10 Oct 2026 (Rob, Demonology): the knop zei Imp terwijl Blizzard Felguard aanraadt.
				-- Demonology krijgt Summon Felguard, maar alleen als die spell bekend is.
				if sid == petDef.demoSpec and petDef.demoSummon and IsKnown(petDef.demoSummon) then
					castSpell = petDef.demoSummon
				elseif petDef.felhunter and IsKnown(petDef.felhunter) then
					-- Affliction/Destruction: MH's interrupt for them is Spell Lock, which only the
					-- Felhunter has (spec audit 10 Oct 2026), so it beats the Imp as the default.
					castSpell = petDef.felhunter
				end
				-- The demon you summoned last on this spec wins over both defaults.
				local last = sid and ns.db and ns.db.lastDemonBySpec and ns.db.lastDemonBySpec[sid]
				if last and IsKnown(last) then
					castSpell = last
				end
			elseif classToken == "DEATHKNIGHT" then
				shouldHavePet = SpecMatches(petDef.specs, sid) and IsKnown(petDef.summon)
				castSpell = petDef.summon
			end
			if shouldHavePet then
				local hasPet = UnitExists and UnitExists("pet")
				local petDead = hasPet and UnitIsDead and UnitIsDead("pet")
				if not hasPet then
					AddEntry(out, castSpell, "MBUFF_TXT_PET", true)
				elseif petDead then
					local revive = (classToken == "HUNTER" and petDef.revive) or castSpell
					AddEntry(out, revive, "MBUFF_TXT_PET_DEAD", true)
				end
			end
		end
	end

	-- 5) Paladin-auras: er hoort altijd één aura actief te zijn. Detectie via de
	-- shapeshift-form-API (aura's zijn "forms" voor Paladins) → nooit vals-positief.
	if classToken == "PALADIN" and IsKnown(465) and not InAnyForm() then
		AddEntry(out, 465, "MBUFF_TXT_AURA", true) -- Devotion Aura (default)
		out[#out].formApi = true -- read through GetShapeshiftForm, not auras (see UpdateMissingBuff)
	end

	return out
end

--- Another addon reminds about missing buffs too — say so, once, and keep drawing.
---
--- ⚠️ EllesmereUI's buff reminders do the same job: `EllesmereUIAuraBuffReminders` maps
--- "Arcane Intellect" to the label "Intellect" and draws its own icon. Rob and Carola
--- both run it and saw the same missing buff announced twice.
---
--- WE DO NOT STAND DOWN, and that is deliberate. Going quiet when theirs is loaded would make ours vanish without
--- anybody knowing why — the WaypointUI mistake exactly, where a feature this addon advertised silently never appeared
--- for months. So it tells the player instead, once per session, and lets them decide which to keep (players choose).
--- ⚠️ Corrected 11 Nov 2026: this comment and MBUFF_EUI_OVERLAP_HINT used to say ours "can be clicked in combat". It
--- cannot: the secure click layer is hidden in combat ("[combat] hide", EnsureSecure). The icon stays VISIBLE in combat.
---
--- 📌 Fixed 11 Nov 2026: ns.PrintMissingBuffDebug used to be written INSIDE this function (between its first `if` and
--- the rest), so /mh mbuff only existed after this had run once, and never when C_AddOns was missing.
local function EuiReminderLoaded()
	if not (C_AddOns and C_AddOns.IsAddOnLoaded) then
		return false
	end
	local ok, loaded = pcall(C_AddOns.IsAddOnLoaded, "EllesmereUIAuraBuffReminders")
	return (ok and loaded) and true or false
end

-- Debug: /mh mbuff — toon per buff of hij geleerd/spec-ok/actief is + de missende lijst.
function ns.PrintMissingBuffDebug()
	local classToken = select(2, UnitClass("player"))
	local sid = CurrentSpecID()
	-- Both numbers, because they disagreed and that disagreement WAS the bug: a ritual
	-- site answers IsInGroup() with yes while no party slot holds anyone.
	print(("|cffffcc00MH MissingBuff|r class=%s spec=%s allyPresent=%s (IsInGroup=%s)"):format(
		tostring(classToken), tostring(sid), tostring(InGroup()),
		tostring(IsInGroup and IsInGroup() or false)))
	local mh, oh = WeaponEnchant()
	print(("  wapen-enchant: mainhand=%s offhand=%s"):format(tostring(mh), tostring(oh)))
	local defs = ns.MISSING_BUFF_DEFS and ns.MISSING_BUFF_DEFS[classToken]
	if type(defs) == "table" then
		for _, d in ipairs(defs) do
			local pass = SpecMatches(d.specs, sid) and IsKnown(d.spell)
				and ((not d.reqSpell) or IsKnown(d.reqSpell))
			local active
			if d.kind == "imbue_mh" then
				active = (select(1, WeaponEnchant()))
			elseif d.kind == "imbue_oh" then
				active = (select(2, WeaponEnchant()))
			elseif d.kind == "ally" then
				if not InGroup() then
					active = true
				elseif d.needHealer and not HealerInGroup() then
					active = true
				else
					active = GroupHasBuff(d.buff or d.spell)
				end
			else
				active = HasBuff(d.buff or d.spell)
			end
			print(("  %s [%s]: pass=%s active=%s → ADD=%s"):format(
				SpellName(d.spell) or ("#" .. tostring(d.spell)), tostring(d.kind),
				tostring(pass), tostring(active), tostring(pass and not active)))
			-- Per group member what the read said: true = seen, false = searched and absent, nil = could
			-- not tell (refused or a secret id). Rob, 5 Oct 2026: Beacon on his companion read false.
			if d.kind == "ally" and pass then
				local parts = {}
				for _, u in ipairs(GroupUnits()) do
					local okN, uname = pcall(UnitName, u)
					local nm = (okN and type(uname) == "string" and not (ns.IsSecretValue and ns.IsSecretValue(uname)))
						and uname or u
					parts[#parts + 1] = ("%s=%s"):format(nm, tostring(ns.Aura.HasUnitBuff(u, d.buff or d.spell)))
				end
				print("      per unit: " .. table.concat(parts, "  "))
			end
		end
	end
	local missing = ns.GetMissingBuffs()
	print(("  → missende buffs: %d"):format(#missing))
	for _, m in ipairs(missing) do
		print("     • " .. (m.name or "?"))
	end
	-- Waaróm het icoon wel/niet toont: de twee poortjes (Enabled + restricted-content).
	local enabled = ns.IsMissingBuffEnabled and ns.IsMissingBuffEnabled()
	local secretAuras = "n/a"
	if C_Secrets and C_Secrets.ShouldAurasBeSecret then
		local ok, v = pcall(C_Secrets.ShouldAurasBeSecret)
		secretAuras = ok and tostring(v) or "err"
	end
	local secretHP = "n/a"
	if issecretvalue and UnitHealth then
		local ok, hp = pcall(UnitHealth, "player")
		if ok then
			secretHP = tostring((issecretvalue(hp)) and true or false)
		end
	end
	--- ⚠️ VRAAG HET AAN DEZELFDE FUNCTIE ALS DE ECHTE CODE. Deze regel leidde zijn eigen
	--- antwoord af met `secretAuras == "true" or secretHP == "true"`, en die `or` is
	--- precies wat Aura.Trusted() NIET doet: health telt daar alleen mee als het spel
	--- geen aura-vlag heeft, omdat health in de open wereld van Midnight altijd geheim
	--- is. Rob kreeg daardoor te horen dat het icoon "bewust verborgen" was terwijl
	--- ShouldAurasBeSecret=false stond en het dus had moeten staan. Twee plekken die
	--- hetzelfde berekenen met andere logica; nu nog één.
	local trusted = ns.Aura and ns.Aura.Trusted and ns.Aura.Trusted()
	print(("  → icoon: enabled=%s  ShouldAurasBeSecret=%s  health-secret=%s  auras-trusted=%s"):format(
		tostring(enabled), secretAuras, secretHP, tostring(trusted)))
	-- 12 Nov 2026 (Rob: "Eerst meten"): forms, stances and the Paladin aura are read through GetShapeshiftForm, not
	-- through auras. Is THAT readable in a fight where auras are secret? If yes, they can stay visible there.
	if GetShapeshiftForm then
		local okF, idx = pcall(GetShapeshiftForm)
		local isSecret = okF and issecretvalue and issecretvalue(idx) and true or false
		print(("  → form: GetShapeshiftForm=%s  secret=%s  inCombat=%s"):format(
			okF and (isSecret and "?" or tostring(idx)) or "err", tostring(isSecret),
			tostring(InCombatLockdown and InCombatLockdown() and true or false)))
	end
	if PlayerDeadOrGhost() then
		print("     |cffff6060(verborgen: dead/ghost — komt terug als je weer leeft)|r")
	end
	if enabled == false then
		print("     |cffff6060(UIT → aanzetten in Settings → missende buff)|r")
	elseif trusted == false then
		-- 12 Nov 2026: aura-based reminders stay hidden; the Paladin aura and Warrior stances (GetShapeshiftForm) do not.
		local formTop
		for _, m in ipairs(missing) do
			if m.formApi then
				formTop = m
				break
			end
		end
		if formTop then
			print("     |cffffcc00(auras unreadable here → only aura/stance reminders show; they do not read auras)|r")
			print("     line under the icon: " .. ns.MissingBuffSentence(formTop, InCombatLockdown and InCombatLockdown()))
		else
			print("     |cffffcc00(auras unreadable here → icon hidden on purpose)|r")
		end
	elseif #missing > 0 then
		print("     |cff66dd66(should be visible now — if not: positioned off screen?)|r")
		print("     line under the icon: " .. ns.MissingBuffSentence(missing[1], InCombatLockdown and InCombatLockdown()))
		-- Hier hoort de overlap-melding ook thuis. Rob, 7 aug: "ik kijk zelden in de
		-- chat bij het opstarten" -- een eenmalig regeltje bij het inloggen ziet dus
		-- niemand. Wie DIT commando typt is juist op zoek naar waarom hij ziet wat hij
		-- ziet, en dat is het moment om te zeggen dat er een tweede addon meepraat.
		if EuiReminderLoaded and EuiReminderLoaded() then
			print("     |cff9d9d9dEllesmereUI reminds you of this too, so you may see two at once.|r")
			print("     |cff9d9d9dOurs can be clicked out of combat and stays visible in combat.|r")
		end
	else
		print("     (no missing buff → nothing to show)")
	end
end

--------------------------------------------------------------------------------
-- Aan/uit + saved settings
--------------------------------------------------------------------------------

local announcedOverlap = false

local function AnnounceOverlapOnce()
	if announcedOverlap or not EuiReminderLoaded() then
		return
	end
	announcedOverlap = true
	local p = ("|cffffcc00%s|r"):format((ns.L and ns:L("PRINT_PREFIX")) or "Midnight Helper:")
	print(("%s %s"):format(p, (ns.L and ns:L("MBUFF_EUI_OVERLAP"))
		or "EllesmereUI reminds you about buffs as well, so you will see two icons."))
	print("   |cff9d9d9d" .. ((ns.L and ns:L("MBUFF_EUI_OVERLAP_HINT"))
		or "Ours names the buff and can be clicked to cast it (out of combat). Keep the one you like and switch the other off.") .. "|r")
end

local function Enabled()
	local uiDb = ns.db and ns.db.ui
	if type(uiDb) == "table" and uiDb.missingBuff == false then
		return false
	end
	AnnounceOverlapOnce()
	return true
end

function ns.IsMissingBuffEnabled()
	return Enabled()
end

function ns.SetMissingBuffEnabled(v)
	local uiDb = ns.db and ns.db.ui
	if type(uiDb) == "table" then
		uiDb.missingBuff = v and true or false
	end
	if ns.UpdateMissingBuff then
		ns.UpdateMissingBuff()
	end
end

--------------------------------------------------------------------------------
-- Doorlopend icoon (versleepbaar, schaalbaar, klikbaar casten)
--------------------------------------------------------------------------------

local frame

--- 12 Nov 2026 (Rob, 11 Nov, IDEEEN "Alle ontbrekende buffs tonen, en uitleggen welke MH kiest"; bouw-ja via sparring
--- 12 Nov: "Alle ontbrekende buffs"): the icon's tooltip says WHY this buff (for a choice: the one you cast last, or the
--- first one you know) and lists what else is missing. The extra entries come from UpdateMissingBuff (frame._rest).
local function AddTooltipExtras(tip, f)
	local top = f and f._top
	if top and top.pickWhy and top.pickOthers and #top.pickOthers > 0 then
		tip:AddLine(" ")
		if top.pickWhy == "rule" then -- the Forever demon advice (1 Dec 2026): the reason is already in the sentence
			tip:AddLine(ns:L("MBUFF_TIP_PICK_RULE_FMT"):format(table.concat(top.pickOthers, " / ")), 1, 0.82, 0.1, true)
		else
			local key = (top.pickWhy == "last" and "MBUFF_TIP_PICK_LAST_FMT")
				or (top.pickWhy == "lastfight" and "MBUFF_TIP_PICK_LASTFIGHT_FMT") or "MBUFF_TIP_PICK_FIRST_FMT"
			tip:AddLine(ns:L(key):format(top.name or "?", table.concat(top.pickOthers, " / ")), 1, 0.82, 0.1, true)
		end
	end
	local rest = f and f._rest
	if rest and #rest > 0 then
		tip:AddLine(" ")
		tip:AddLine(ns:L("MBUFF_TIP_ALSO"), 1, 0.82, 0.1, true)
		for _, m in ipairs(rest) do
			tip:AddLine("- " .. (m.name or ("#" .. tostring(m.spell))), 1, 1, 1, true)
		end
	end
end

--- What a click does, and for food and scrolls how to switch it off (the right-click menu, see EnsureSecure).
local function AddTooltipHint(tip, f)
	if f._top and (f._top.food or f._top.scroll) then
		tip:AddLine(ns:L(f._top.food and "FFOOD_BTN_TIP" or "FSCROLL_BTN_TIP"), 0.7, 0.7, 0.7, true)
		if ns.AddSwitchOffHint then
			ns.AddSwitchOffHint(tip)
		end
	else
		tip:AddLine(ns:L("MBUFF_TIP_HINT"), 0.7, 0.7, 0.7, true)
	end
end

local MAX_EXTRA = 5

--- The small icons to the right of the big one: what is missing after this one (display only; the big icon casts).
local function ShowExtras(f, rest)
	f._extras = f._extras or {}
	for i = 1, MAX_EXTRA do
		local m = rest[i]
		local x = f._extras[i]
		if m and not x then
			x = CreateFrame("Frame", nil, f)
			x:SetSize(24, 24)
			x:SetPoint("LEFT", f, "RIGHT", 8 + (i - 1) * 28, 0)
			x.tex = x:CreateTexture(nil, "ARTWORK")
			x.tex:SetAllPoints(x)
			x.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
			x:EnableMouse(true)
			x:SetScript("OnEnter", function(self)
				if (self._spell or self._item) and GameTooltip then
					GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
					ns._mhSetEntryTooltip(GameTooltip, self._spell, self._item)
					GameTooltip:AddLine(ns:L("MBUFF_TIP_EXTRA"), 0.7, 0.7, 0.7, true)
					GameTooltip:Show()
				end
			end)
			x:SetScript("OnLeave", function()
				if GameTooltip then
					GameTooltip:Hide()
				end
			end)
			f._extras[i] = x
		end
		if x then
			if m then
				x.tex:SetTexture(m.icon)
				x._spell = m.spell
				x._item = m.item
				x:Show()
			else
				x:Hide()
			end
		end
	end
end

local function EnsureFrame()
	if frame then
		return frame
	end
	-- Niet-secure reminder-frame: mag altijd getoond/verborgen/verplaatst worden, óók
	-- in combat (secure knoppen mogen dat niet — en juist vorm/stance/pet-reminders
	-- moeten in combat kunnen verschijnen). Klik-om-te-casten kan later als losse
	-- out-of-combat-extra bovenop.
	local f = CreateFrame("Button", "MidnightHelperMissingBuff", UIParent)
	f:SetSize(56, 56)
	f:SetFrameStrata("HIGH")
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetMovable(true)
	f:EnableMouse(true)
	-- Positie herstellen.
	local pos = ns.db and ns.db.ui and ns.db.ui.missingBuffPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("CENTER", UIParent, "CENTER", 0, 160)
	end
	if ns.db and ns.db.ui and ns.db.ui.missingBuffScale then
		f:SetScale(ns.db.ui.missingBuffScale)
	end

	local icon = f:CreateTexture(nil, "ARTWORK")
	icon:SetAllPoints(f)
	icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	f._icon = icon

	-- Gouden rand rond het icoon (beveled edge, goud getint, met zachte gloed-puls).
	local border = CreateFrame("Frame", nil, f, "BackdropTemplate")
	border:SetPoint("TOPLEFT", f, "TOPLEFT", -4, 4)
	border:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 4, -4)
	if border.SetBackdrop then
		border:SetBackdrop({
			edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
			edgeSize = 13,
		})
		border:SetBackdropBorderColor(1, 0.82, 0.2, 1) -- goud
	end
	f._border = border

	-- A sentence in calm gold, the colour of Forever's "Low mana: drink first" (Rob, 11 Nov 2026, after seeing another
	-- addon's "<buff> is missing" line: big red "MISSING" did not say WHICH buff or what to do). See ns.MissingBuffSentence.
	local label = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	label:SetPoint("TOP", f, "BOTTOM", 0, -4)
	label:SetTextColor(1, 0.82, 0.1)
	label:SetShadowOffset(1, -1)
	f._label = label

	f:SetScript("OnDragStart", function(self)
		if InCombatLockdown and InCombatLockdown() then
			return
		end
		self:StartMoving()
	end)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local p, _, rp, x, y = self:GetPoint()
		if p and ns.db and ns.db.ui then
			ns.db.ui.missingBuffPos = { p, rp, x, y }
		end
		if ns._mhSyncMissingSecure then
			ns._mhSyncMissingSecure()
		end
	end)
	f:EnableMouseWheel(true)
	f:SetScript("OnMouseWheel", function(self, delta)
		if not IsShiftKeyDown() then
			return
		end
		local s = math.max(0.5, math.min(2.5, (self:GetScale() or 1) + (delta > 0 and 0.1 or -0.1)))
		self:SetScale(s)
		if ns.db and ns.db.ui then
			ns.db.ui.missingBuffScale = s
		end
		if ns._mhSyncMissingSecure then
			ns._mhSyncMissingSecure()
		end
	end)
	f:SetScript("OnEnter", function(self)
		if (self._spellId or self._itemId) and GameTooltip then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			ns._mhSetEntryTooltip(GameTooltip, self._spellId, self._itemId)
			AddTooltipHint(GameTooltip, self)
			AddTooltipExtras(GameTooltip, self)
			GameTooltip:Show()
		end
	end)
	f:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	-- Zachte rode puls op de rand via OnUpdate (robuust op alle client-versies).
	f:SetScript("OnUpdate", function(self, elapsed)
		self._t = (self._t or 0) + elapsed
		local aVal = 0.55 + 0.45 * (0.5 + 0.5 * math.sin(self._t * 2.5))
		self._border:SetAlpha(aVal)
	end)
	f:Hide()
	frame = f
	return f
end

--------------------------------------------------------------------------------
-- Secure klik-laag (klik = buff casten). De truc (zoals MissingClassBuff): een
-- aparte SecureActionButton bovenop het reminder-frame, met een secure STATE-DRIVER
-- die 'm in combat verbergt. Een state-driver mag protected frames in combat
-- tonen/verbergen — iets wat we zélf niet mogen. Zo werkt klikken buiten combat,
-- terwijl het (niet-secure) reminder-frame in combat gewoon zichtbaar blijft.
--------------------------------------------------------------------------------

local secureBtn
local lastCastSpell

-- Positioneer de secure klik-knop ONAFHANKELIJK op UIParent en sync 'm (alleen buiten
-- combat) met het reminder-frame. Cruciaal: we verankeren b NIET met SetAllPoints(f),
-- want een secure frame dat aan f hangt maakt f "protected" → f:Hide()/Show() wordt in
-- combat geblokkeerd (ADDON_ACTION_BLOCKED op MidnightHelperMissingBuff:Hide()).
local function SyncSecurePos(b)
	b = b or secureBtn
	if not b or not frame then
		return
	end
	if InCombatLockdown and InCombatLockdown() then
		return
	end
	b:ClearAllPoints()
	local p, _, rp, x, y = frame:GetPoint()
	if p then
		b:SetPoint(p, UIParent, rp, x, y)
	else
		b:SetPoint("CENTER", UIParent, "CENTER", 0, 160)
	end
	b:SetSize(frame:GetWidth() or 56, frame:GetHeight() or 56)
	b:SetScale(frame:GetScale() or 1)
end
ns._mhSyncMissingSecure = function()
	SyncSecurePos()
end

local function EnsureSecure()
	if secureBtn then
		return secureBtn
	end
	if InCombatLockdown and InCombatLockdown() then
		return nil -- secure frame + anchor alleen buiten combat opzetten
	end
	local f = EnsureFrame()
	local b = CreateFrame("Button", "MidnightHelperMissingBuffCast", UIParent, "SecureActionButtonTemplate")
	-- Onafhankelijk positioneren (zie SyncSecurePos): NIET aan f verankeren, anders wordt f
	-- protected en breekt f:Hide()/Show() in combat.
	-- Klik-knop moet BOVENOP het reminder-frame liggen, anders vangt het frame (strata
	-- HIGH) de klik af en gebeurt er niets. DIALOG-strata ligt boven HIGH.
	b:SetFrameStrata("DIALOG")
	b:SetFrameLevel(f:GetFrameLevel() + 5)
	-- Beide (up én down): een secure knop cast op down óf up afhankelijk van de
	-- ActionButtonUseKeyDown-cvar. Met alleen "AnyUp" gebeurt er niks als de speler
	-- op "down" staat. Zelfde aanpak als MissingClassBuff.
	b:RegisterForClicks("AnyUp", "AnyDown")
	b:RegisterForDrag("LeftButton")
	b:EnableMouse(true)
	RegisterStateDriver(b, "visibility", "[combat] hide; nil")
	b:SetScript("OnDragStart", function()
		if InCombatLockdown and InCombatLockdown() then
			return
		end
		f:StartMoving()
	end)
	b:SetScript("OnDragStop", function()
		f:StopMovingOrSizing()
		local p, _, rp, x, y = f:GetPoint()
		if p and ns.db and ns.db.ui then
			ns.db.ui.missingBuffPos = { p, rp, x, y }
		end
		SyncSecurePos(b)
	end)
	b:SetScript("OnEnter", function(self)
		if (f._spellId or f._itemId) and GameTooltip then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			ns._mhSetEntryTooltip(GameTooltip, f._spellId, f._itemId)
			AddTooltipHint(GameTooltip, f)
			AddTooltipExtras(GameTooltip, f)
			GameTooltip:Show()
		end
	end)
	b:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	-- 30 Dec 2026: right-click on the FOOD entry = "Switch this off" for the food only. ApplySecureCast gives that entry
	-- an empty type2, so the right button does nothing secure there; every other entry keeps its old right-click.
	b:SetScript("PostClick", function(self, button, down)
		local top = f._top
		if not down and self._mhVoid then
			self._mhVoid = nil
			ns.UpdateMissingBuff() -- fills the button again for the next click
			return
		end
		if down or not top then
			return
		end
		if button == "RightButton" and (top.food or top.scroll) and ns.OpenSwitchOffMenu then
			ns.OpenSwitchOffMenu(self, { quiet = top.food and "FFOOD_BTN_SW" or "FSCROLL_BTN_SW", hide = function()
				ns.UpdateMissingBuff()
			end })
		elseif button == "LeftButton" and top.scroll then
			if self._mhScroll and ns.ForeverScrollClicked then
				ns.ForeverScrollClicked(self._mhScroll)
			end
			self._mhScroll = nil
			ns.UpdateMissingBuff()
		end
	end)
	-- 30 Dec 2026: right before a click on a SCROLL, look in the bags again. The icon follows the bags with a small delay,
	-- so the slot could hold something else by now: point the button at the scroll that is there now, or at nothing.
	-- Controleronde 30 Dec 2026: a class buff may cast on the way DOWN (ActionButtonUseKeyDown). Does the icon move on to the
	-- food or a scroll while the button is still held, then letting go must not use that too: one click = one action.
	local function Kind(e)
		return e and ((e.food and "food") or (e.scroll and "scroll") or ns.MissingBuffKey(e)) or nil
	end
	b:SetScript("PreClick", function(self, button, down)
		if down then
			self._mhDown, self._mhVoid = Kind(f._top), nil
			return
		end
		local was, now = self._mhDown, Kind(f._top)
		self._mhDown = nil
		if was and was ~= now and f._top and (f._top.food or f._top.scroll)
			and not (InCombatLockdown and InCombatLockdown()) then
			ns._mhApplyMissingCast(nil)
			self._mhVoid, self._mhScroll = true, nil
			return
		end
		if button ~= "LeftButton" or not (f._top and f._top.scroll) or (InCombatLockdown and InCombatLockdown()) then
			return
		end
		local ok, entry = pcall(ns.ForeverScrollButtonEntry)
		entry = ok and entry or nil
		ns._mhApplyMissingCast(entry)
		-- Already casting: this click cannot start anything, so it does not count as a failed try.
		local okC, cast = pcall(UnitCastingInfo or type, "player")
		local casting = UnitCastingInfo and okC and type(cast) ~= "nil"
		self._mhScroll = entry and not casting and entry.item or nil
	end)
	SyncSecurePos(b)
	b:Hide()
	secureBtn = b
	return b
end

--- What makes two entries "the same click": the spell, or for a weapon item the item AND the slot (16 Nov 2026; with
--- only the spell compared, an item entry has none and the button would never refresh).
function ns.MissingBuffKey(entry)
	if not entry then
		return nil
	end
	if entry.scroll then -- the bag slot counts too: the same scroll in another slot is another click
		return ("scroll:%s:%s:%s"):format(tostring(entry.item), tostring(entry.bag), tostring(entry.slot))
	end
	if entry.item then
		return "item:" .. tostring(entry.item) .. ":" .. tostring(entry.slot)
	end
	return entry.spell
end

--- Tooltip for an entry: the item's own tooltip for a weapon item, else the spell's.
local function SetEntryTooltip(tip, spell, item)
	if item and tip.SetItemByID then
		tip:SetItemByID(item)
	elseif spell then
		tip:SetSpellByID(spell)
	end
end
ns._mhSetEntryTooltip = SetEntryTooltip

-- Zet het cast-attribuut (alleen buiten combat toegestaan op een secure frame).
local function ApplySecureCast(entry)
	local b = secureBtn
	if not b or (InCombatLockdown and InCombatLockdown()) then
		return
	end
	-- Item attributes are cleared on every path; only the item branch sets them (16 Nov 2026).
	b:SetAttribute("item", nil)
	b:SetAttribute("target-bag", nil)
	b:SetAttribute("target-slot", nil)
	b:SetAttribute("unit", nil)
	b:SetAttribute("type2", nil)
	b:SetAttribute("*type2", nil)
	b:SetAttribute("useOnKeyDown", nil)
	if entry and entry.food then
		-- Food (30 Dec 2026): just use the item. No target-slot (that is for a stone or oil on a weapon). type2 = "" is
		-- Blizzard's own "no action" (SecureTemplates.lua ATTRIBUTE_NOOP): the right-click opens the menu instead.
		b:SetAttribute("type", "item")
		b:SetAttribute("type2", "")
		-- Controleronde 30 Dec 2026: "*type2" = the same with Shift, Ctrl or Alt held. useOnKeyDown false = eat when the
		-- mouse button comes UP, whatever ActionButtonUseKeyDown says: else dragging the icon away would eat the food.
		b:SetAttribute("*type2", "")
		b:SetAttribute("useOnKeyDown", false)
		b:SetAttribute("item", "item:" .. tostring(entry.item))
		b:SetAttribute("spell", nil)
		b:SetAttribute("macrotext", nil)
	elseif entry and entry.scroll then
		-- Untranslated scroll (30 Dec 2026): Comprehend Scroll, aimed at that bag slot. Same attributes as MH's own
		-- "Disenchant next" (ForeverDisenchant.lua). SecureTemplates.lua (forever, GEMETEN): the slot is only touched when
		-- the spell is waiting for an item, so the slot alone never uses anything. Right-click and dragging: as with food.
		b:SetAttribute("type", "spell")
		b:SetAttribute("type2", "")
		b:SetAttribute("*type2", "")
		b:SetAttribute("useOnKeyDown", false)
		b:SetAttribute("spell", entry.spell)
		b:SetAttribute("target-bag", entry.bag)
		b:SetAttribute("target-slot", entry.slot)
		b:SetAttribute("macrotext", nil)
	elseif entry and entry.item then
		-- Forever weapon item (stone/oil/poison, ForeverBuffs.lua): use the item and target the weapon slot in one
		-- secure click. SecureTemplates.lua (forever branch, GEMETEN by mh-research): after the action, when the
		-- cursor wants an item target, "target-slot" is used. That it works in the game: AFGELEID until Rob clicks it.
		b:SetAttribute("type", "item")
		b:SetAttribute("item", "item:" .. tostring(entry.item))
		b:SetAttribute("target-slot", entry.slot or 16)
		b:SetAttribute("spell", nil)
		b:SetAttribute("macrotext", nil)
	elseif entry and entry.macroTarget then
		-- Ally-buff: cast op mouseover → target → focus (helpful, niet dood).
		b:SetAttribute("type", "macro")
		b:SetAttribute("macrotext",
			"/cast [@mouseover,help,nodead][@target,help,nodead][@focus,help,nodead] " .. (entry.name or ""))
		b:SetAttribute("spell", nil)
	elseif entry and entry.spell then
		-- Spell-ID direct (niet de naam): hernoemde pets/spells geven een niet-castbare
		-- naam (bv. "Call Balou" i.p.v. "Call Pet 1"). Het ID werkt altijd.
		b:SetAttribute("type", "spell")
		b:SetAttribute("spell", entry.spell)
		b:SetAttribute("macrotext", nil)
		-- 24 Nov 2026 (Forever, Rob's Druid with Thorns): without a unit the game casts a helpful spell on your target,
		-- or waits for you to click someone when that target is an enemy. A buff of yours (entry.self) goes on you.
		if entry.self then
			b:SetAttribute("unit", "player")
		end
	else
		b:SetAttribute("type", nil)
		b:SetAttribute("spell", nil)
		b:SetAttribute("macrotext", nil)
	end
	lastCastSpell = ns.MissingBuffKey(entry)
end
ns._mhApplyMissingCast = ApplySecureCast -- for PreClick in EnsureSecure, which is defined above this

local function HideSecure()
	-- Buiten combat verbergen we de klikknop zelf; in combat doet de state-driver dat.
	if secureBtn and not (InCombatLockdown and InCombatLockdown()) then
		secureBtn:Hide()
	end
end

-- 12.x restricted content (delves/rituals/M+): auras kunnen "secret" zijn → een aanwezige
-- buff/shield leest dan als "mist" (Cisca's shaman-shield-spam, 5 jul). Verberg de
-- reminder dan volledig. De redenering zelf staat in Modules/Auras.lua (ns.Aura.Trusted).
local function AurasUnreliable()
	return not ns.Aura.Trusted()
end

--- Only the first part of the sentence under the icon ("Arcane Intellect is not on you."): the short Do this now (30 Dec 2026).
function ns.MissingBuffShort(entry)
	local key = (entry.textKey or "MBUFF_TXT_MISSING") .. "_SAY"
	local lead = ns:L(key)
	if lead == key then
		lead = ns:L("MBUFF_TXT_MISSING_SAY")
	end
	local name = entry.name or ("#" .. tostring(entry.spell))
	local ok, s = pcall(string.format, lead, name)
	return ok and s or name
end

--- The line under the icon: what is missing (by name, as this client spells it) and what to do. Out of combat the icon
--- casts it, so the sentence says "click the icon"; in combat the click layer is hidden (state driver), so it does not.
--- Each MBUFF_TXT_<kind> has a sentence twin MBUFF_TXT_<kind>_SAY ("%s" = the spell name). Rob, 11 Nov 2026: "Ja, met
--- jouw advies" (both games, icon stays where the player put it).
function ns.MissingBuffSentence(entry, inCombat)
	if not entry then
		return ""
	end
	if entry.food then -- what it is, what you get, what to do (two lines)
		return (ns:L("FFOOD_BTN_SAY_FMT"):format(entry.name or "?"))
	end
	if entry.scroll then
		return (ns:L("FSCROLL_BTN_SAY_FMT"):format(entry.name or "?", entry.left or 1))
	end
	local key = (entry.textKey or "MBUFF_TXT_MISSING") .. "_SAY"
	local lead = ns:L(key)
	if lead == key then
		lead = ns:L("MBUFF_TXT_MISSING_SAY")
	end
	local name = entry.name or ("#" .. tostring(entry.spell))
	local ok, s = pcall(string.format, lead, name)
	s = ok and s or name
	if entry.whyKey then -- Forever warlock demon (1 Dec 2026): why this demon ("Alone: ..." / "No Soul Shard: ...")
		s = s .. " " .. ns:L(entry.whyKey)
	end
	local click = (entry.item and not inCombat) and "MBUFF_SAY_CLICK_ITEM" or (inCombat and "MBUFF_SAY_IN_COMBAT" or "MBUFF_SAY_CLICK")
	return s .. " " .. ns:L(click)
end

--- For /mh food and /mh scrolls: where that entry ("food" / "scroll") is on screen right now. "big", the name of the
--- entry on the big icon (this one is small), or nil.
function ns.MissingBuffPlace(flag)
	if not (frame and frame:IsShown() and frame._top) then
		return nil
	end
	if frame._top[flag] then
		return "big"
	end
	for i, m in ipairs(frame._rest or {}) do
		if m[flag] and i <= MAX_EXTRA then
			return frame._top.name or "?"
		end
	end
	return nil
end

function ns.MissingBuffFoodPlace()
	return ns.MissingBuffPlace("food")
end

function ns.UpdateMissingBuff()
	if not Enabled() then
		if frame then
			frame:Hide()
		end
		HideSecure()
		return
	end
	-- 6 Dec 2026: dead or a ghost = nothing to cast; it comes back on PLAYER_ALIVE / PLAYER_UNGHOST (events below).
	if PlayerDeadOrGhost() then
		if frame and not (ns.IsMoveModeOn and ns.IsMoveModeOn()) then
			frame:Hide()
		end
		HideSecure()
		return
	end
	-- 🔑 12 Nov 2026 (Rob: "Eerst meten" → measured): when auras are secret (a dungeon fight) an aura-based "missing"
	-- cannot be believed, so those stay silent as before (Cisca's shield spam, 5 Jul). But the Paladin aura and the
	-- Warrior stances are read through GetShapeshiftForm, not auras. GEMETEN on Rob's Prot Paladin in a follower-dungeon
	-- fight: ShouldAurasBeSecret=true, auras-trusted=false, and GetShapeshiftForm=0 secret=false. So those (formApi)
	-- keep their line there, ending "Cast it from your bars."
	local onlyFormApi = AurasUnreliable()
	-- Afgeschermd: een fout in de detectie (bv. secret-values op groepsleden) mag de
	-- reminder nooit laten vastlopen op een oude stand.
	local ok, missing = pcall(ns.GetMissingBuffs)
	if not ok or type(missing) ~= "table" then
		missing = {}
	end
	local inCombat = InCombatLockdown and InCombatLockdown()
	-- Filter op combat: buiten combat alles; in combat alleen showCombat-items.
	local top
	local rest = {} -- 12 Nov 2026: everything else that passes the same filter (small icons + tooltip list)
	for _, m in ipairs(missing) do
		if ((not inCombat) or m.showCombat) and (not onlyFormApi or m.formApi) then
			if not top then
				top = m
			elseif ns.MissingBuffKey(m) ~= ns.MissingBuffKey(top) then
				rest[#rest + 1] = m
			end
		end
	end
	if not top then
		-- 12 Nov 2026: while "Move" is on (MoveMode.lua) the empty icon stays, so it can be placed.
		if frame and not (ns.IsMoveModeOn and ns.IsMoveModeOn()) then
			frame:Hide()
		end
		HideSecure()
		return
	end
	local f = EnsureFrame()
	f._icon:SetTexture(top.icon)
	f._spellId = top.spell
	f._itemId = top.item
	f._top, f._rest = top, rest
	ShowExtras(f, rest)
	f._label:SetText(ns.MissingBuffSentence(top, inCombat))
	f:Show()
	-- Klikbaar casten: buiten combat de secure knop bijwerken + tonen. In combat laten
	-- we 'm met rust (state-driver houdt 'm verborgen); de reminder blijft wél zichtbaar.
	if not inCombat then
		local b = EnsureSecure()
		if b then
			if lastCastSpell ~= ns.MissingBuffKey(top) then
				ApplySecureCast(top)
			end
			SyncSecurePos(b)
			b:Show()
		end
	end
end

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------

local throttle = 0
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("PLAYER_LOGIN")
-- UNIT_AURA: see SyncAuraEvents below (5 Dec 2026, code review B4).
ev:RegisterEvent("SPELLS_CHANGED")
-- pcall: this file also loads in WoW Forever (8 Nov 2026), and an event that client does not know throws
-- "Attempt to register unknown event" (the 8 Aug 2026 LEARNED_SPELL_IN_TAB lesson). Not measured which ones it lacks.
pcall(ev.RegisterEvent, ev, "PLAYER_SPECIALIZATION_CHANGED")
pcall(ev.RegisterEvent, ev, "ACTIVE_TALENT_GROUP_CHANGED")
ev:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
ev:RegisterEvent("UNIT_PET")
ev:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
ev:RegisterEvent("UNIT_INVENTORY_CHANGED")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:RegisterEvent("PLAYER_REGEN_DISABLED")
pcall(ev.RegisterEvent, ev, "PLAYER_MOUNT_DISPLAY_CHANGED")
ev:RegisterEvent("GROUP_ROSTER_UPDATE") -- ally-buffs: groep verandert
-- 6 Dec 2026: dying hides the reminder, living again brings it back (ALIVE also fires when you become a ghost).
pcall(ev.RegisterEvent, ev, "PLAYER_DEAD")
pcall(ev.RegisterEvent, ev, "PLAYER_ALIVE")
pcall(ev.RegisterEvent, ev, "PLAYER_UNGHOST")
pcall(ev.RegisterEvent, ev, "PLAYER_ROLES_ASSIGNED") -- healer-in-groep-detectie
--- 🔴 WHERE YOU ARE IS PART OF THE ANSWER, SO ARRIVING HAS TO RECOUNT. Fourteen events
--- were registered and not one of them was a zone change. Ally-buffs depend on whether
--- anybody is standing next to you, and that changes the moment you walk into an instance
--- — which is exactly where Rob met BUFF ALLY alone in a ritual on 27 aug.
---
--- GROUP_ROSTER_UPDATE covers a roster that changes under you; it does not cover you
--- moving to where the roster means something different. Reloading inside the ritual left
--- the same gap: nothing here fires on login either.
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("ZONE_CHANGED_NEW_AREA")
-- Forever weapon items (16 Nov 2026): a stone/oil/poison coming into your bags, and a temporary enchant running out.
-- pcall for the same reason as above; WEAPON_ENCHANT_CHANGED is in the Forever docs (GEMETEN by mh-research).
if ns.IS_FOREVER then
	pcall(ev.RegisterEvent, ev, "BAG_UPDATE_DELAYED")
	pcall(ev.RegisterEvent, ev, "WEAPON_ENCHANT_CHANGED")
	pcall(ev.RegisterEvent, ev, "SKILL_LINES_CHANGED") -- 30 Dec 2026: Comprehension went up, a harder scroll may be next
end

local function ScheduleUpdate()
	if throttle > 0 then
		return
	end
	throttle = 1
	if C_Timer and C_Timer.After then
		C_Timer.After(0.25, function()
			throttle = 0
			ns.UpdateMissingBuff()
		end)
	else
		throttle = 0
		ns.UpdateMissingBuff()
	end
end

-- 10 Oct 2026 (spec audit, cloth C5): remember which demon this warlock summoned last, per spec,
-- so the missing-pet button brings THAT one back (players choose, not us).
local DEMON_SUMMONS = { [688] = true, [697] = true, [691] = true, [366222] = true, [30146] = true }
local demonEv = CreateFrame("Frame")
demonEv:RegisterUnitEvent("UNIT_SPELLCAST_SUCCEEDED", "player")
demonEv:SetScript("OnEvent", function(_, _, _, _, spellID)
	if ns.IsSecretValue and ns.IsSecretValue(spellID) then
		return
	end
	if DEMON_SUMMONS[spellID] and ns.db then
		local sid = CurrentSpecID()
		if sid then
			ns.db.lastDemonBySpec = ns.db.lastDemonBySpec or {}
			ns.db.lastDemonBySpec[sid] = spellID
		end
	end
end)

--- 5 Dec 2026 (code review B4): UNIT_AURA for EVERY unit (each nameplate, each pet) woke this file up all fight
--- long, only to throw most of it away below. Solo and in a 5-man it now listens to exactly player + party1-4
--- (RegisterUnitEvent takes two units per call, so three small frames, as in PartyTargets). In a raid the 40 raid
--- units do not fit that way, so there it keeps the old all-units event with the filter below.
local auraUnitFrames = {}
for i, units in ipairs({ { "player" }, { "party1", "party2" }, { "party3", "party4" } }) do
	local af = CreateFrame("Frame")
	af:RegisterUnitEvent("UNIT_AURA", units[1], units[2])
	af:SetScript("OnEvent", function()
		ScheduleUpdate()
	end)
	auraUnitFrames[i] = af
end
local auraAllUnits = false
local function SyncAuraEvents()
	local raid = IsInRaid and IsInRaid() or false
	if raid == auraAllUnits then
		return
	end
	auraAllUnits = raid
	if raid then
		ev:RegisterEvent("UNIT_AURA")
	else
		ev:UnregisterEvent("UNIT_AURA")
	end
end
SyncAuraEvents()

ev:SetScript("OnEvent", function(_, event, unit)
	if event == "GROUP_ROSTER_UPDATE" or event == "PLAYER_ENTERING_WORLD" then
		SyncAuraEvents()
	end
	if event == "UNIT_PET" then
		if unit and unit ~= "player" then
			return
		end
	elseif event == "UNIT_AURA" then
		-- speler + groepsleden (ally-buffs); overige units negeren.
		if unit and unit ~= "player" and not (unit:find("^party") or unit:find("^raid")) then
			return
		end
	end
	if event == "PLAYER_LOGIN" or event == "PLAYER_ENTERING_WORLD" then
		-- Frame + secure klik-laag buiten combat opzetten (anchor/state-driver mogen
		-- niet in combat). Daarna pas de eerste zichtbaarheids-update.
		EnsureFrame()
		EnsureSecure()
	end
	ScheduleUpdate()
end)
