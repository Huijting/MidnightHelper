local _, ns = ...

--[[
	Midnight Helper — party targets panel (`/mh partytargets`).

	Four lines: each party member and what they are on. Nothing else, and that is
	not modesty — it is the ceiling.

	WHAT 12.x ALLOWS, measured 31 jul (docs/RESEARCH_12_1.md). An enemy target's
	name comes back SECRET through every route: UnitName, UnitFullName, GetUnitName,
	even UnitGUID. UnitIsUnit returns a secret BOOLEAN, so we cannot ask "is this the
	same thing I am on" either. But a secret may be handed to a display widget and
	rendered — proven not by probing but by Rob watching Danders Frames with
	SimplePartyTargets print the very names this addon measures as secret.

	So this panel SHOWS names it cannot READ. There is no sorting by target, no
	"three of four are on yours", no highlighting the row that matches you. Every one
	of those needs to look at the value, and looking is what is refused. If a future
	idea here needs to inspect a name, it cannot be built — that is the design, not
	an omission.

	WHY IT EXISTS AT ALL when SimplePartyTargets does this. That addon anchors to
	Blizzard's compact party frames, and EllesmereUI does not skin those — it
	unregisters, hides and reparents them, with a hooksecurefunc that puts them back
	if anything moves them. So it has nothing to attach to and never draws. This
	panel anchors to nobody, which also means it survives Rob changing UI suite.

	SAFETY RULE FOR THIS FILE. Never let an expression ask what a value is. `x = ok
	and v or nil` throws on a secret boolean because and/or evaluate truthiness, and
	that crashed the probe on 31 jul. Everything goes through Ask() and Secret().
]]

-- Wider than it first was: "Daggerspine Myrmidon" is an ordinary trash mob and it
-- did not fit. Since the text cannot be measured — it is a secret — the only lever
-- is giving it room.
-- Widened from 260 on 2 Aug: with the role icon in front of it, an 84px name
-- column cut "Captain Garrick" down to "Captain Gar...". Both columns gain here
-- rather than one being robbed for the other — the target column was made
-- deliberately roomy in July after "Daggerspine Myrmidon" ran past the edge, and
-- narrowing it again to pay for the names would walk straight back into that.
local PANEL_W, ROW_H, PAD = 320, 22, 8
--- Four party members plus YOU, on the bottom row.
---
--- 🔴 ROB ASKED FOR HIS OWN ROW ON 28 aug, and the note that had been sitting here since
--- the 27th said not to build it: a yellow alert bar naming the debuff is better for
--- yourself than a row. That was my reasoning against his experience -- HexBreak lists him
--- and we did not, and he noticed within a day of using both.
---
--- 🔴 HE ALSO ASKED WHETHER THE ROW COULD APPEAR ONLY WHEN HE HAS SOMETHING TO DISPEL, and
--- the answer is worth keeping because half of it is possible. DETECTING it: yes -- your
--- own auras stay readable where other players' are secret, which is how DispelHelper
--- already raises the yellow bar. SHOWING it: no -- the row carries a secure button, and a
--- secure frame cannot be shown or hidden in combat. The row would arrive after the fight,
--- which is exactly when it is useless. What IS allowed mid-combat is changing how it
--- looks, and that is already built: the row sits quiet and turns red with DISPEL in it the
--- moment something lands. So the answer to "only when there is something" is the glow, not
--- a hidden row.
---
--- ⚠️ `PARTY_ROWS` is what the role sort walks; `MAX_ROWS` is what everything else walks.
--- Your row is never sorted -- it stays on the bottom so the four above it keep the
--- positions your fingers already know.
local MAX_ROWS = 5
local PARTY_ROWS = 4
--- 🔴 YOUR ROW IS THE FIRST FREE ONE, NOT ALWAYS THE FIFTH. Rob, 28 aug, in a party of two:
--- the panel drew Rouky in row 1 and "Anna" floating BELOW the panel entirely.
---
--- The panel is exactly as tall as it has visible rows (`ROW_H * shown`), and that works
--- because RecomputeOrder sinks absent members to the bottom, so the visible rows are always
--- packed against the top. Pinning the player to index 5 broke that promise: with one party
--- member, rows 2-4 are empty and row 5 lands past the end of a two-row panel.
---
--- So this is a live value, recomputed with the order. `PARTY_ROWS + 1` is only its starting
--- point and its maximum.
local PLAYER_ROW = 5
local playerRowIndex = PLAYER_ROW
local ROLE_W = 14
local MEMBER_W = 112

-- Height of the title bar. Rows start below it, so every row offset carries it and
-- the panel's height adds it once.
local HEAD_H = 18

-- House style, from ns.UI_COLORS (UI.lua:175). Read defensively: this module loads
-- before UI.lua in the .toc, so the table may not exist yet at file scope.
local function HeaderRGB()
	local c = ns.UI_COLORS and ns.UI_COLORS.header
	if type(c) == "table" and c[1] then
		return c[1], c[2], c[3]
	end
	return 0.91, 0.76, 0.42
end

--- Where a row's top edge sits inside the panel.
local function RowTop(i)
	return -PAD - HEAD_H - (i - 1) * ROW_H
end

--- Vertical nudge to centre a ROLE_W icon in a taller row.
local function IconInset()
	return math.floor((ROW_H - ROLE_W) / 2)
end

local panel, rows
local clicks = {}   -- left half: the group member
local tclicks = {}  -- right half: whatever that member is looking at
local glows = {}    -- per row: Blizzard's aura container, drawing "you can remove this"

--- 🔴 WE NEVER READ THE AURA. BLIZZARD DECIDES; WE ONLY DECORATE.
---
--- The obvious build — scan an ally's debuffs, compare against what this spec can
--- remove, colour the row — cannot work on 12.1. Another unit's aura data is secret in
--- combat inside an instance, which is exactly when it matters. Our own API watch wrote
--- that off on 24 aug as "you can show group dispels but not read them".
---
--- HexBreak 0.6.12 does it anyway, and their comment says how (Core.lua:1842): they
--- never read the payload either. They ask Blizzard for an aura container filtered to
--- HARMFUL|RAID — the game's own idea of "dispellable by me" — and hang static artwork
--- on the slot. Blizzard shows the slot or does not; the red wash comes with it. The
--- addon never learns what the aura is, and does not need to.
---
--- ⚠️ STATIC ARTWORK ONLY, NO SCRIPTS. 12.1 puts UntrustedScriptExecution on
--- AuraButtons, so an OnShow handler here is not a reliable trigger. That rules out a
--- sound, a count, a priority, or any Lua reacting to it. Textures parented to the slot
--- are shown and hidden by the engine along with it, and that is the whole mechanism.
---
--- ⚠️ AND IT MUST NOT EAT CLICKS. The row underneath is a secure button; a container
--- swallowing the mouse would break the dispel it is advertising.
local DISPEL_FILTER = "HARMFUL|RAID"
local glowUnavailable  -- a reason string, so a silent nothing is never the answer

--- Which of our row containers a slot belongs to.
---
--- 🔴 THE SLOT IS ICON-SIZED, THE ROW IS NOT. The first build painted the wash with
--- `wash:SetAllPoints()`, which fills the AuraButton — a small square — and then drew a
--- 2px edge around that. Rob's screenshot from Maisara Caverns, 26 aug: HexBreak filled
--- Shuja Grimaxe's whole tile red and wrote DISPEL on it; ours showed a thin red line and
--- he could not tell who needed him. The glow was working perfectly and saying nothing.
--- So the artwork anchors to the ROW and only its PARENT stays the slot — the engine
--- shows and hides children with the parent, which is the whole mechanism we rely on.
local glowLookup = setmetatable({}, { __mode = "k" })
local paintLog = {}

--- ⚠️ DECLARED HERE, FILLED FURTHER DOWN. `/mh glow` reads this around line 400 and the
--- watcher that writes it lives near 500. Declaring it beside the watcher made the read
--- a global lookup — nil — and the command threw the moment Rob ran it.
---
--- Lint check [6] catches exactly this for local FUNCTIONS and had just caught one in the
--- same edit. It does not look at local tables, so this one went straight past it.
local castLog = {}

--- 🔬 DISPEL-ATTEMPT LOG (O27 option A, 12 Nov 2026, Rob: "Optie A, dispel-pogingen"). Rob tanks and cannot take
--- screenshots or type /mh glow mid-fight; his complaint is "dispelling does not work". So MH writes down, also in a
--- fight, every attempt with YOUR dispel: the cast (or its failure), and every error the game gives while the mouse is
--- on a row's dispel half ("Nothing to dispel", out of range, not ready), with the row, time, zone, combat yes/no and
--- character/spec. To ns.db.dispelTryLog, max 40, read after a /reload. MEASURING ONLY, nothing visible.
--- What it CANNOT record: whether the row was red at that moment, or which debuff it was.
---
--- 🔴 WHY NOT "WHEN THE ROW TURNS RED" (the first build, same day): OnShow/OnHide on our red canvas fired 10 times, all
--- 5 rows at once while the panel was built, never in a fight and never "off" (Rob's run, SV 12:46). The engine does not
--- show/hide that slot for the red; it was the wrong signal. Removed; its log (dispelRowLog) is cleared on load.
---
--- The row comes from the MOUSE, not from the secure button: GetMouseFoci() is a read, while a script on a secure
--- button taints it (that broke click-to-target on 3 Aug).
local RowUnitFn -- set to UnitForRow once that local exists (declared far below)
local TRYLOG_MAX = 40

--- Which row's DISPEL (left) half is under the mouse right now, or nil. A read only (see above).
local function DispelRowUnderMouse()
	local foci
	if GetMouseFoci then
		local ok, t = pcall(GetMouseFoci)
		foci = ok and type(t) == "table" and t or nil
	elseif GetMouseFocus then
		local ok, f = pcall(GetMouseFocus)
		foci = ok and f and { f } or nil
	end
	if not foci then
		return nil
	end
	for _, f in ipairs(foci) do
		for i, b in pairs(clicks) do
			if f == b then
				return i
			end
		end
	end
	return nil
end

--- Is this spell this character's dispel (what the left half carries)? By ID, and by name for an override.
local function IsMyDispel(spellID)
	if not (spellID and ns.GetPlayerDispelIcon) then
		return false
	end
	local _, mine = ns.GetPlayerDispelIcon()
	if not mine then
		return false
	end
	if spellID == mine then
		return true
	end
	if C_Spell and C_Spell.GetSpellName then
		local ok1, a = pcall(C_Spell.GetSpellName, spellID)
		local ok2, b = pcall(C_Spell.GetSpellName, mine)
		return ok1 and ok2 and type(a) == "string" and a ~= "" and a == b
	end
	return false
end

--- One attempt: kind = "cast" | "failed" | "error". Rob, 12 Nov: no screenshots needed, we read it after a /reload.
local function LogDispelTry(kind, spellID, text, row)
	if not ns.db then
		return
	end
	local L = ns.db.dispelTryLog
	if type(L) ~= "table" then
		L = {}
		ns.db.dispelTryLog = L
	end
	local who, classToken, specID
	if UnitName then
		local okN, nm = pcall(UnitName, "player")
		who = okN and type(nm) == "string" and nm or nil
	end
	if UnitClass then
		local okC, _, tok = pcall(UnitClass, "player")
		classToken = okC and tok or nil
	end
	if ns.GetSpecialization and ns.GetSpecializationInfo then
		local okI, si = pcall(ns.GetSpecialization)
		if okI and si then
			local okS, sid = pcall(ns.GetSpecializationInfo, si)
			specID = okS and sid or nil
		end
	end
	local unit
	if row and RowUnitFn then
		local okU, u = pcall(RowUnitFn, row)
		unit = okU and u or nil
	end
	L[#L + 1] = {
		at = date and date("%Y-%m-%d %H:%M:%S") or "?",
		kind = kind, spellID = spellID, text = text,
		row = row, unit = unit,
		zone = GetRealZoneText and GetRealZoneText() or nil,
		inCombat = (InCombatLockdown and InCombatLockdown()) and true or false,
		char = who, class = classToken, spec = specID,
	}
	while #L > TRYLOG_MAX do
		table.remove(L, 1)
	end
	return L[#L]
end

--- 12 Nov 2026 (Rob, via sparring: "Ja, bouw dat"): did the dispel's own cooldown START after a cast? DB2 12.1.5.70783:
--- Cleanse Toxins 213644 = ChargeCategory 1512, MaxCharges 1, 8000 ms; the GCD is 1500 ms. Rob's run had casts 2 s
--- apart, which an 8 s cooldown that really starts does not allow. AFGELEID: a dispel that removes nothing gets no
--- cooldown. So 0.3 s after each cast this writes `cd` on that log line: "started" (duration > 2 s), "not started"
--- (0, or only the GCD), or "unreadable" (secret in combat / no API), with the raw duration. Measurement only.
local function NoteDispelCooldown(entry, spellID)
	if not (entry and spellID and C_Timer and C_Timer.After) then
		return
	end
	C_Timer.After(0.3, function()
		local dur, charges
		if C_Spell and C_Spell.GetSpellCooldown then
			local ok, info = pcall(C_Spell.GetSpellCooldown, spellID)
			if ok and type(info) == "table" then
				dur = info.duration
			end
		end
		if C_Spell and C_Spell.GetSpellCharges then
			local ok, ch = pcall(C_Spell.GetSpellCharges, spellID)
			if ok and type(ch) == "table" then
				charges = ch.currentCharges
			end
		end
		local secret = issecretvalue and ((dur ~= nil and issecretvalue(dur)) or (charges ~= nil and issecretvalue(charges)))
		if secret or type(dur) ~= "number" then
			entry.cd = "unreadable"
			entry.cdWhy = secret and "secret" or "no duration"
		else
			entry.cd = (dur > 2) and "started" or "not started"
			entry.cdDur = dur
			entry.cdCharges = type(charges) == "number" and charges or nil
		end
	end)
end
ns._PartyDispelTry = { IsMyDispel = function(id) return IsMyDispel(id) end, Log = LogDispelTry,
	RowUnderMouse = function() return DispelRowUnderMouse() end } -- offline test only

local function OwningRow(slot)
	local f = slot
	for _ = 1, 6 do
		f = f and f.GetParent and f:GetParent()
		if not f then
			return nil
		end
		if glowLookup[f] then
			return f
		end
	end
	return nil
end

--- Put the DISPEL word at the end of the row's name column; the far right until the
--- rows exist. `canvas` is the fallback anchor.
local function AnchorDispelTag(tag, idx, canvas)
	local nameText = idx and rows and rows[idx] and rows[idx].member
	tag:ClearAllPoints()
	if nameText then
		tag:SetPoint("RIGHT", nameText, "RIGHT", -2, 0)
	else
		tag:SetPoint("RIGHT", canvas, "RIGHT", -6, 0)
	end
end

local function PaintDispelSlot(slot)
	if slot.SetMouseClickEnabled then
		pcall(slot.SetMouseClickEnabled, slot, false)
	end
	if slot.SetMouseMotionEnabled then
		pcall(slot.SetMouseMotionEnabled, slot, false)
	end

	local row = OwningRow(slot)

	-- 🔴 MEASURE AFTER, NOT BEFORE. This block used to sit above the sizing call and
	-- reported `slot 0x0` every time — which is simply what the engine hands us, before
	-- our own code has done anything. Rob ran it on 27 aug and I was about to build a
	-- theory on that zero. A diagnostic that reports the input while labelling it the
	-- result is worse than no diagnostic: it is confidently wrong, and it wastes the run
	-- it was added to explain.
	local entry = {
		row = row and true or false,
		rw = row and row.GetWidth and row:GetWidth() or -1,
		rh = row and row.GetHeight and row:GetHeight() or -1,
		beforeW = slot.GetWidth and slot:GetWidth() or -1,
		beforeH = slot.GetHeight and slot:GetHeight() or -1,
		depth = (function()
			local f, n = slot, 0
			while f and n < 8 do
				if glowLookup[f] then return n end
				f = f.GetParent and f:GetParent()
				n = n + 1
			end
			return -1
		end)(),
	}
	paintLog[#paintLog + 1] = entry

	-- 🔴 FILL THE PARENT, THEN RISE ABOVE THE PANEL. Both lines are HexBreak's
	-- (Core.lua:1856-1859), and the second is the one we never had.
	--
	-- `SetAllPoints()` with NO argument anchors to the parent — here the row container.
	-- Our first build had exactly this and I deleted it on 26 aug, reading it as a frame
	-- anchored to itself. It was correct.
	--
	-- The real fault was the missing frame level. Without it the slot draws BEHIND the
	-- panel's own row artwork, so all that ever showed was the 2px the old edge texture
	-- stuck out past it. Three screenshots of "a thin red line" were never a broken glow:
	-- they were the glow, underneath. I changed the artwork three times to fix a stacking
	-- order — while a working implementation sat installed and readable, which is what Rob
	-- asked about before any of it.
	-- 🔴 TAKE THE SIZE FROM THE PANEL, NOT FROM THE CONTAINER.
	--
	-- Measured 27 aug, and it settles three days of guessing: at paint time everything is
	-- already right — the slot goes 0x0 -> 362x22, frame level 9 against the panel's 1,
	-- no swallowed error. And the row still draws as a thin line. So the geometry is
	-- correct when we set it and wrong when it is drawn: the container shrinks afterwards,
	-- and `SetAllPoints()` faithfully follows it down. Everything hanging off it collapses
	-- to about two pixels, which is exactly what a 2px-tall row looks like — top and
	-- bottom rim on the same line, DISPEL sitting on it.
	--
	-- Why it shrinks is Blizzard's business: the container is their template and it lays
	-- itself out around aura slots we never fill. Rather than find out and depend on the
	-- answer, the artwork now takes its rectangle from OUR panel, whose row geometry we
	-- own. The container stays the parent — that is what makes the game show and hide our
	-- red along with the aura — but it no longer decides how big it is.
	--
	-- Three earlier fixes each moved the artwork somewhere else while leaving it anchored
	-- to something Blizzard controls. This is the first one that removes the dependency.
	--- 🔴 LEAVE THE SLOT ALONE. PAINT ON A CANVAS INSTEAD.
	---
	--- Rob, 27 aug, Maisara Caverns: two rows blazing red with DISPEL, and right-click
	--- did nothing at all. Same symptom as this morning, same cause, and I walked into it
	--- twice. Resizing the slot to cover the row makes it cover the SECURE BUTTON, and
	--- `SetMouseClickEnabled(false)` at init does not survive the engine showing it. An
	--- advertisement that swallows the thing it advertises.
	---
	--- Both requirements are real and they looked contradictory: the art must fill the row
	--- (or you cannot see it), and it must not lie over the button (or you cannot click).
	--- They are only contradictory while the art lives ON the slot.
	---
	--- So: a plain Frame, PARENTED to the slot — which is what makes the engine show and
	--- hide it along with the aura, the whole mechanism — but ANCHORED to our panel's row
	--- rectangle, which we own and which does not shrink. It takes no mouse. The slot keeps
	--- whatever size Blizzard gave it and never reaches the button.
	local idx = row and row._mhRowIndex
	local canvas = CreateFrame("Frame", nil, slot)
	local okSize, sizeErr = pcall(function()
		-- Belt and braces on the slot itself, since it is the thing that could still
		-- intercept a click if the engine hands it a size of its own.
		if slot.EnableMouse then
			slot:EnableMouse(false)
		end
		if idx and panel then
			canvas:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD - 2, RowTop(idx))
			canvas:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -PAD + 2, RowTop(idx))
			canvas:SetHeight(ROW_H)
		else
			canvas:SetAllPoints(slot)
		end
		canvas:EnableMouse(false)
		if canvas.SetMouseClickEnabled then
			canvas:SetMouseClickEnabled(false)
		end
		-- Above the panel's own row artwork, below nothing that matters.
		canvas:SetFrameLevel(math.max(canvas:GetFrameLevel(), panel:GetFrameLevel() + 8))
	end)
	-- ⚠️ A swallowed error here looks exactly like a working call. Recorded, not hidden.
	entry.sized = okSize
	entry.sizeErr = (not okSize) and tostring(sizeErr) or nil
	entry.afterW = canvas.GetWidth and canvas:GetWidth() or -1
	entry.afterH = canvas.GetHeight and canvas:GetHeight() or -1
	entry.level = canvas.GetFrameLevel and canvas:GetFrameLevel() or -1
	entry.panelLevel = (panel and panel.GetFrameLevel) and panel:GetFrameLevel() or -1

	local wash = canvas:CreateTexture(nil, "OVERLAY", nil, 1)
	wash:SetAllPoints()
	wash:SetColorTexture(0.62, 0.010, 0.006, 0.55)

	-- A bright rim, because a wash alone reads as "this row is selected" rather than
	-- "act on this row". Four thin textures, not a border texture, so nothing scales oddly
	-- when Rob drags the panel wider.
	for _, side in ipairs({ "TOP", "BOTTOM", "LEFT", "RIGHT" }) do
		local bar = canvas:CreateTexture(nil, "OVERLAY", nil, 2)
		bar:SetColorTexture(1, 0.12, 0.025, 1)
		if side == "TOP" or side == "BOTTOM" then
			bar:SetHeight(2)
			bar:SetPoint(side .. "LEFT", canvas, side .. "LEFT", 0, 0)
			bar:SetPoint(side .. "RIGHT", canvas, side .. "RIGHT", 0, 0)
		else
			bar:SetWidth(2)
			bar:SetPoint("TOP" .. side, canvas, "TOP" .. side, 0, 0)
			bar:SetPoint("BOTTOM" .. side, canvas, "BOTTOM" .. side, 0, 0)
		end
	end

	-- HexBreak writes the word on the tile and that is why Rob could read theirs at a
	-- glance. Static artwork, so it is allowed here; a FontString is not a script.
	--
	-- 🔴 ON THE NAME HALF, NOT AT THE FAR RIGHT. Rob, 26 sep, Prot Paladin: the word sat
	-- at the right edge, so that is where he right-clicked -- the PURGE half, and a Prot
	-- Paladin has no purge. Nothing happened. The word now ends where the name column
	-- ends, which is where the dispel click lives; PositionClicks keeps that column and
	-- the click split on one number, so anchoring to the name follows every resize.
	--
	-- ⚠️ AND NOT ONLY HERE. The first build anchored at paint time and the word stayed at
	-- the far right (Rob, 26 sep, same evening): EnsureDispelGlow runs before `rows[i]`
	-- exists, and `initializeFrame` can fire inside AddAuraSlot, so the name was nil and
	-- the fallback won. The tag is remembered on the container and PositionClicks, which
	-- runs once the rows exist, anchors it again.
	local tag = canvas:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	if row then
		row._mhTags = row._mhTags or {}
		row._mhTags[#row._mhTags + 1] = tag
	end
	AnchorDispelTag(tag, idx, canvas)
	tag:SetText((ns.L and ns:L("PARTY_DISPEL_TAG")) or "DISPEL")
	tag:SetTextColor(1, 0.92, 0.55)
end

--- One container per row. Created once, then rebound as the roster moves.
local function EnsureDispelGlow(i)
	if glows[i] or glowUnavailable or not panel then
		return
	end
	if not (C_AddOns and C_AddOns.LoadAddOn) then
		glowUnavailable = "C_AddOns.LoadAddOn missing"
		return
	end
	pcall(C_AddOns.LoadAddOn, "Blizzard_AuraContainer")
	-- Validate the filter rather than assume it: a wrong string would give a container
	-- that quietly never fires, which looks exactly like "nothing to dispel".
	if not (AuraUtil and AuraUtil.IsValidFilterString) then
		glowUnavailable = "AuraUtil.IsValidFilterString missing"
		return
	end
	local okF, valid = pcall(AuraUtil.IsValidFilterString, DISPEL_FILTER)
	if not okF or valid ~= true then
		glowUnavailable = "filter rejected: " .. DISPEL_FILTER
		return
	end
	local okC, c = pcall(CreateFrame, "AuraContainer", nil, panel, "CustomAuraContainerTemplate")
	if not okC or not c then
		glowUnavailable = "CustomAuraContainerTemplate: " .. tostring(c)
		return
	end
	-- ⚠️ REGISTER BEFORE AddAuraSlot. `initializeFrame` can fire during that call, and a
	-- slot that initialises before its row is known falls back to painting itself — which
	-- is exactly the thin-line bug this replaced.
	glowLookup[c] = true
	-- Which row this container belongs to, so the artwork can take its rectangle from the
	-- panel instead of from a frame whose height Blizzard changes underneath us.
	c._mhRowIndex = i

	-- ⚠️ NOT disabling the mouse on the container itself. I added that on 26 aug on a
	-- hunch about the dead clicks, and it went in together with a slot resize — so when
	-- every click died, two changes shared the blame and neither was proven. HexBreak
	-- does not touch the container's mouse, and a plain Frame does not take one. Matching
	-- their build exactly leaves one difference to test instead of three.
	pcall(c.SetPoint, c, "TOPLEFT", panel, "TOPLEFT", PAD - 2, RowTop(i))
	pcall(c.SetPoint, c, "TOPRIGHT", panel, "TOPRIGHT", -PAD + 2, RowTop(i))
	pcall(c.SetHeight, c, ROW_H)
	if not (c.SetUnit and c.AddAuraSlot and c.SetEnabled) then
		glowUnavailable = "AuraContainer is missing SetUnit/AddAuraSlot/SetEnabled"
		return
	end
	-- ⚠️ ORDER IS LOAD-BEARING, and it is HexBreak's, tested on live 12.1:
	-- SetUnit -> AddAuraSlot -> Show -> SetEnabled -> UpdateAllAuras.
	pcall(c.SetUnit, c, "none")
	local okS = pcall(c.AddAuraSlot, c, "mhPartyDispel", DISPEL_FILTER, {
		initializeFrame = PaintDispelSlot,
	})
	if not okS then
		glowUnavailable = "AddAuraSlot failed"
		return
	end
	glows[i] = c
end

--- Why is there no red wash? Answer it out loud instead of leaving a blank screen.
---
--- ⚠️ "No glow" has four causes that look identical: the container never built, the
--- filter was rejected, this character has no dispel, or there is genuinely nothing to
--- remove. Only the last is good news, and without this they are indistinguishable —
--- the exact trap that cost most of this afternoon.
function ns.PrintPartyDispelGlowStatus()
	local prefix = ("|cffffcc00%s|r"):format((ns.L and ns:L("PRINT_PREFIX")) or "MH")
	print(prefix .. " party dispel glow:")
	if glowUnavailable then
		print("   |cffff5555not available:|r " .. tostring(glowUnavailable))
	else
		local n = 0
		for i = 1, MAX_ROWS do
			if glows[i] then
				n = n + 1
			end
		end
		-- ⚠️ `|` is an escape character in WoW's text, so printing the filter raw ate it:
		-- Rob's first run read "filter=HARMFULAID". The filter was fine -- it had been
		-- validated and four containers were built on it -- but the line reporting it
		-- was wrong, in a diagnostic whose entire job is to not mislead. Doubling the
		-- pipe prints one.
		print(("   containers built: %d of %d   filter=%s")
			:format(n, MAX_ROWS, (DISPEL_FILTER:gsub("|", "||"))))
		if n == 0 then
			print("   |cff8a8f98None yet -- they are built with the panel, so open it in a group first.|r")
		end
	end
	local icon, id = nil, nil
	if ns.GetPlayerDispelIcon then
		icon, id = ns.GetPlayerDispelIcon()
	end
	if id then
		print(("   your dispel: spell %d  (right-click the left half of a row)"):format(id))
	else
		print("   |cff8a8f98This character has no dispel, so no row will ever glow.|r")
	end
	local pid, pkind
	if ns.PartyTargetsTargetHalfSpell then
		pid, pkind = ns.PartyTargetsTargetHalfSpell()
	end
	if pkind == "purge" then
		print(("   your purge : spell %d  (right-click the right half)"):format(pid))
	elseif pkind == "stop" then
		print(("   no purge, so your stop-spell: spell %d  (right-click the right half)"):format(pid))
	else
		print("   |cff8a8f98This character has no purge and no stop-spell we know: the right half stays empty.|r")
	end
	local tarmed = 0
	for i = 1, MAX_ROWS do
		local t = tclicks[i]
		if t and t:GetAttribute("spell2") then
			tarmed = tarmed + 1
		end
	end
	print(("   target halves armed: %d"):format(tarmed))

	-- ⚠️ WHAT THE SPELL LOOKUP FOUND IS NOT WHAT THE BUTTON CARRIES. The lines above read
	-- GetPlayerDispelIcon again, live; the button was armed by ApplyDispelAttributes,
	-- which refuses to run in combat. Those two can disagree -- and if they do, that is
	-- precisely why a right-click does nothing while this diagnostic looks healthy.
	local armed, blank = 0, 0
	for i = 1, MAX_ROWS do
		local b = clicks[i]
		if b then
			if b:GetAttribute("spell2") then armed = armed + 1 else blank = blank + 1 end
		end
	end
	print(("   rows armed to dispel: %d   without a spell: %d%s")
		:format(armed, blank,
			(InCombatLockdown and InCombatLockdown()) and "   |cffff5555(in combat — arming is blocked)|r" or ""))

	--- 🔴 COUNTING `spell2` IS NOT THE SAME AS BEING ARMED. Rob, 27 aug: four rows armed,
	--- spell 527 found, left-click targets fine — and right-click produced no cast, no
	--- failure and no error. The game was not even trying.
	---
	--- `spell2` says WHAT to cast. `*type2` says THAT there is an action at all. The count
	--- above only ever read the first one, so a button with the spell and no action type
	--- reported as healthy. Print what the button actually carries instead of what we
	--- believe we wrote to it.
	local b1 = clicks[1]
	if b1 then
		local function A(k)
			local ok, v = pcall(b1.GetAttribute, b1, k)
			return (ok and v ~= nil) and tostring(v) or "nil"
		end
		print(("   row 1 attributes: *type1=%s  *type2=%s  type2=%s  spell2=%s  unit=%s")
			:format(A("*type1"), A("*type2"), A("type2"), A("spell2"), A("unit")))
	end

	--- 🔴 WHERE THE TWO HALVES ACTUALLY ARE. Rob, 27 aug, on Murojin: every right-click
	--- logged Dispel Magic (528) — the PURGE, which belongs to the right half — while the
	--- left button demonstrably carries Purify (527) and party1. So the click is landing
	--- on the wrong button, and the only thing that can do that is geometry.
	---
	--- ⚠️ PositionClicks REFUSES IN COMBAT, so a button created or a panel resized during
	--- a fight keeps its creation-time size: nearly the full row width, for BOTH halves.
	--- Two full-width buttons stacked means the one drawn last wins every click, and the
	--- one drawn last is the right half. That is a hypothesis; these numbers settle it.
	local function Rect(b)
		if not (b and b.GetLeft and b:GetLeft()) then
			return "not placed"
		end
		return ("x=%.0f w=%.0f h=%.0f shown=%s")
			:format(b:GetLeft(), b:GetWidth() or -1, b:GetHeight() or -1,
				tostring(b:IsShown()))
	end
	print("   row 1 left half : " .. Rect(clicks[1]))
	print("   row 1 right half: " .. Rect(tclicks[1]))
	if panel and panel.GetLeft and panel:GetLeft() then
		print(("   panel x=%.0f w=%.0f  strata=%s level=%d")
			:format(panel:GetLeft(), panel:GetWidth() or -1,
				tostring(panel:GetFrameStrata()), panel:GetFrameLevel() or -1))
	end
	if clicks[1] and clicks[1].GetFrameStrata then
		print(("   buttons strata=%s level=%d")
			:format(tostring(clicks[1]:GetFrameStrata()), clicks[1]:GetFrameLevel() or -1))
	end

	--- 🔴 THE GLOW CONTAINER IS THE ONLY THING THAT APPEARS WHEN RED APPEARS. Out of
	--- combat, with nothing dispellable, every measurement above is provably correct: the
	--- halves sit side by side and the left one carries Purify. In combat, with rows lit,
	--- every right-click logged the PURGE instead. The difference between those two runs
	--- is combat and the container being visible — so print what the container is doing.
	---
	--- A frame at a higher strata than DIALOG would sit above the secure buttons no matter
	--- what our own levels say, and it is Blizzard's template that chooses.
	for i = 1, MAX_ROWS do
		local c = glows[i]
		if c and c.GetFrameStrata then
			local okM, mouse = pcall(c.IsMouseEnabled, c)
			local m = "?"
			if okM and not (issecretvalue and issecretvalue(mouse)) then
				m = tostring(mouse)
			end
			print(("   glow %d: strata=%s level=%d shown=%s mouse=%s")
				:format(i, tostring(c:GetFrameStrata()), c:GetFrameLevel() or -1,
					tostring(c:IsShown()), m))
			break
		end
	end
	if armed == 0 and id then
		print("   |cffff5555Your spec HAS a dispel but no row carries it.|r "
			.. "Leave combat and reopen the panel.")
	end

	-- Does anything above the row still take the mouse? If a right-click does nothing
	-- while the rows are armed, this is where it is going.
	for i = 1, MAX_ROWS do
		local c = glows[i]
		if c and c.IsMouseEnabled then
			local ok, on = pcall(c.IsMouseEnabled, c)
			-- ⚠️ `on` IS A SECRET BOOLEAN in 12.1 once our own execution is tainted, and
			-- testing it directly throws. Rob, 26 aug: this diagnostic — whose entire job
			-- is to explain a failure — became the failure. CLAUDE.md has said "guard with
			-- issecretvalue() before comparing" since 12.0; I wrote the check without one.
			if ok and not (issecretvalue and issecretvalue(on)) and on == true then
				print(("   |cffff5555row %d: the glow container still takes the mouse|r"):format(i))
			end
		end
	end

	--- 🔴 WHAT MADE YOUR OWN ROW RED? Rob, 27 sep, Prot Paladin in Nexus-Point Xenas: his row
	--- was red, right-click cast Cleanse Toxins (logged below), and the red did NOT go away. The
	--- debuff he hovered, Blistering Smite, has no dispel type at all. The glow follows the
	--- game's HARMFUL|RAID filter ("the player can dispel"); the suspicion is that it answers
	--- for the CLASS (a Holy Paladin cleanses Magic) and not for the spec. Other players'
	--- dispel types are hidden, but your OWN are readable -- so this row is where it can be
	--- measured: run /mh glow while your own row is red.
	if ns.Aura and ns.Aura.ForEachPlayerDebuff then
		local own = {}
		pcall(ns.Aura.ForEachPlayerDebuff, function(aura)
			local nm, dn = aura and aura.name, aura and aura.dispelName
			if issecretvalue and (issecretvalue(nm) or issecretvalue(dn)) then
				own[#own + 1] = "(secret)"
			else
				own[#own + 1] = ("%s [%s]"):format(tostring(nm or "?"), tostring(dn or "no type"))
			end
		end)
		print("   your own debuffs now: " .. (#own > 0 and table.concat(own, ", ") or "none"))
	end

	-- What your own client did with the last few clicks. This is the half the panel
	-- cannot see about itself.
	if #castLog == 0 then
		print("   |cff8a8f98no casts or errors recorded yet — right-click a row, then run "
			.. "this again.|r")
	else
		print("   recent casts and errors (newest last):")
		for _, c in ipairs(castLog) do
			if c.kind == "error" then
				print(("      |cffff9040error|r  %s"):format(tostring(c.extra)))
			else
				local nm
				if c.spellID and C_Spell and C_Spell.GetSpellInfo then
					local okI, info = pcall(C_Spell.GetSpellInfo, c.spellID)
					nm = okI and type(info) == "table" and info.name or nil
				end
				print(("      %-7s %s (%s)"):format(c.kind, nm or "?", tostring(c.spellID)))
			end
		end
	end

	-- Geometry, because the artwork landed in the wrong place twice and both times the
	-- explanation was an assumed size.
	if #paintLog == 0 then
		print("   |cff8a8f98No slot has been painted yet — nothing dispellable has appeared.|r")
	else
		for n, p in ipairs(paintLog) do
			print(("   paint %d: row=%s(d%d) %.0fx%.0f | slot %.0fx%.0f -> %.0fx%.0f | level %d (panel %d)%s")
				:format(n, tostring(p.row), p.depth or -1, p.rw or -1, p.rh or -1,
					p.beforeW or -1, p.beforeH or -1, p.afterW or -1, p.afterH or -1,
					p.level or -1, p.panelLevel or -1,
					p.sizeErr and ("  |cffff5555" .. p.sizeErr .. "|r") or ""))
			if n >= 4 then
				print(("   ... and %d more"):format(#paintLog - n))
				break
			end
		end
	end
end

--------------------------------------------------------------------------------
-- Did the right-click actually cast anything?
--------------------------------------------------------------------------------

--- 🔴 THE ONE QUESTION THE PANEL CANNOT ANSWER BY LOOKING AT ITSELF. Rob, 27 aug, in a
--- follower dungeon: left-click targets the follower, `/mh glow` reports the button armed
--- with Purify (527), and right-click produces nothing at all — no cast, no error.
---
--- Three explanations fit that silence and they are indistinguishable from outside: the
--- click never becomes a spell, the spell fires and fails quietly, or the spell fires and
--- there is simply nothing on the target to remove.
---
--- Your OWN casts are readable — the kick probe proved that this evening, where every
--- `unit = "player"` row came back with a real spell name while every enemy was secret.
--- So we ask the game rather than reason about it. (`castLog` itself is declared at the
--- top of the file — see the note there for why.)
local function LogCast(kind, spellID, extra)
	castLog[#castLog + 1] = {
		at = (GetTime and GetTime()) or 0,
		kind = kind,
		spellID = spellID,
		extra = extra,
	}
	while #castLog > 12 do
		table.remove(castLog, 1)
	end
end

local castWatch = CreateFrame("Frame")
castWatch:RegisterUnitEvent("UNIT_SPELLCAST_SUCCEEDED", "player")
castWatch:RegisterUnitEvent("UNIT_SPELLCAST_FAILED", "player")
castWatch:RegisterEvent("UI_ERROR_MESSAGE")
castWatch:SetScript("OnEvent", function(_, event, a, _b, c)
	if event == "UI_ERROR_MESSAGE" then
		-- The error text is the thing that says "there is nothing to dispel", which is a
		-- SUCCESSFUL click with nothing to do — the outcome hardest to tell from failure.
		local text = tostring(_b or a or "")
		LogCast("error", nil, text)
		-- O27 A: an error while the mouse is on a row's dispel half is a dispel attempt that the game refused.
		local row = DispelRowUnderMouse()
		if row then
			pcall(LogDispelTry, "error", nil, text, row)
		end
		return
	end
	-- ⚠️ Not the file's Secret() helper: that is declared 170 lines below this, so it
	-- would be nil here and throw on the first cast. Lint check [6] caught it — the
	-- check exists because this exact shape has bitten the file before.
	local id = c
	if id ~= nil and not (issecretvalue and issecretvalue(id)) then
		local kind = event == "UNIT_SPELLCAST_FAILED" and "failed" or "cast"
		LogCast(kind, tonumber(id))
		-- O27 A: your dispel, cast or failed, from the panel or from your own key (row = nil then).
		if IsMyDispel(tonumber(id)) then
			local okL, entry = pcall(LogDispelTry, kind, tonumber(id), nil, DispelRowUnderMouse())
			if okL and kind == "cast" then
				NoteDispelCooldown(entry, tonumber(id)) -- 12 Nov 2026: did the cooldown start?
			end
		end
	end
end)

--- ============================================================================
--- CAN I ACTUALLY REACH THIS PERSON? — fade the row when the dispel cannot land.
---
--- Rob, 28 aug: *"ik kan niet zien of ik in range van die persoon ben en dat lijkt me best
--- belangrijk"*. He is right, and it is the same failure mode as the dead right-click: you
--- press, nothing happens, and nothing tells you whether it was the button or the distance.
---
--- 🔴 THE METHOD IS DandersFrames' (`Features/Range.lua`), WHICH IS Grid2'S. Read whole,
--- not skimmed -- the week this was built cost four hours to a line in a working addon that
--- had been read three times in fragments. Two facts settled the design outright:
---   * `C_Spell.IsSpellInRange` returns NORMAL booleans, not secret values, so it can be
---     compared directly. Their header says so and credits Grid2 for the same conclusion.
---   * `UnitInRange` MAY return a secret boolean in Midnight+, so it stays guarded.
--- That is why there is no `/mh range` probe here any more: it was written to discover this
--- and the answer was already on disk, twice over.
---
--- 📌 WE HAVE IT EASIER THAN THEY DO. DandersFrames must pick a plausible friendly spell per
--- spec to measure with. Our question is not "how far away is he" but "can I dispel him from
--- here" -- so we measure with the dispel itself and inherit its real range, including
--- whatever a talent does to it.
---
--- 🔴 WHEN IN DOUBT, DO NOT FADE. A row wrongly greyed says "do not bother" about someone you
--- could have saved; a row wrongly bright costs one wasted click. Those are not equal, so
--- every unknown resolves to full brightness. Same reasoning as `ns.Aura`'s nil.
local RANGE_ALPHA = 0.4
local rangeReason = {}

--- Returns true when the dispel can land on `unit`, plus a short reason for `/mh glow`.
local function DispelReaches(unit, spell)
	if not unit or not spell then
		return true, "no dispel to measure with"
	end
	-- ⚠️ The guards are written out here instead of using Ask()/Secret(): those helpers
	-- live further down this file, so at this point they are not yet in scope. Same
	-- meaning, three lines longer.
	local okE, exists = pcall(UnitExists, unit)
	if not (okE and not (issecretvalue and issecretvalue(exists)) and exists == true) then
		return true, "unit does not read"
	end
	-- Phased players are unreachable no matter the distance (Grid2 does this first too).
	if UnitPhaseReason then
		local okP, phased = pcall(UnitPhaseReason, unit)
		if okP and not (issecretvalue and issecretvalue(phased)) and phased then
			return false, "phased"
		end
	end
	if C_Spell and C_Spell.IsSpellInRange then
		local ok, inRange = pcall(C_Spell.IsSpellInRange, spell, unit)
		if ok and inRange == true then
			return true, "spell says yes"
		elseif ok and inRange == false then
			-- Out of combat, be lenient: a spec or talent edge case can say "no" for a
			-- player standing right next to you. Both Grid2 and LibRangeCheck gate this
			-- leniency behind "not in combat", and so do we.
			if not (InCombatLockdown and InCombatLockdown())
				and CheckInteractDistance and CheckInteractDistance(unit, 4) then
				return true, "spell said no, but he is within interact distance"
			end
			return false, "spell says no"
		end
		-- nil: the spell cannot target this unit at all (dead, offline, disconnected).
	end
	if not (InCombatLockdown and InCombatLockdown()) and CheckInteractDistance then
		local okC, near = pcall(CheckInteractDistance, unit, 4)
		if okC and near ~= nil then
			return near and true or false, "interact distance (no spell answer)"
		end
	end
	return true, "no answer — not fading on a guess"
end

--- Repaint the fade. Cheap enough to run on a timer: a handful of rows and one API call
--- each, and it only runs while the panel is on screen.
---
--- ⚠️ ALPHA, NOT COLOUR. The member name carries the class colour, which is information;
--- overwriting it with grey would trade one fact for another. Fading keeps both.
local function UpdateRangeFade()
	if not (panel and panel:IsShown()) then
		return
	end
	local spell
	if ns.GetPlayerDispelIcon then
		local _, id = ns.GetPlayerDispelIcon()
		if id and C_Spell and C_Spell.GetSpellName then
			local okN, n = pcall(C_Spell.GetSpellName, id)
			if okN and type(n) == "string" and n ~= "" then
				spell = n
			else
				spell = id
			end
		end
	end
	for i = 1, MAX_ROWS do
		local row = rows and rows[i]
		if row and row._mhUnit and row.member and row.member:IsShown() then
			local reaches, why = DispelReaches(row._mhUnit, spell)
			rangeReason[i] = why
			row.member:SetAlpha(reaches and 1 or RANGE_ALPHA)
			if row.role then row.role:SetAlpha(reaches and 1 or RANGE_ALPHA) end
			if row.roleLetter then row.roleLetter:SetAlpha(reaches and 1 or RANGE_ALPHA) end
		elseif row then
			rangeReason[i] = nil
			if row.member then row.member:SetAlpha(1) end
			if row.role then row.role:SetAlpha(1) end
			if row.roleLetter then row.roleLetter:SetAlpha(1) end
		end
	end
end

do
	local elapsed = 0
	local ticker = CreateFrame("Frame")
	ticker:SetScript("OnUpdate", function(_, dt)
		elapsed = elapsed + dt
		if elapsed < 0.25 then
			return
		end
		elapsed = 0
		local ok, err = pcall(UpdateRangeFade)
		if not ok then
			-- A range read that throws must not take the panel with it, and it must not
			-- spam: say it once and stand down until the next reload.
			ticker:SetScript("OnUpdate", nil)
			print(("|cffffcc00MH|r |cffff5555range fade stopped:|r %s"):format(tostring(err)))
		end
	end)
end

--- `/mh range` — what the fade decided, and why.
---
--- Required by the rule this repo added the same week: a feature whose normal outcome is
--- "nothing visible" needs a way to see that it stayed silent on purpose. A row at full
--- brightness can mean "he is in range" or "we could not tell and refused to guess", and
--- from the outside those look identical.
function ns.PrintPartyRangeProbe()
	local prefix = ("|cffffcc00%s|r"):format((ns.L and ns:L("PRINT_PREFIX")) or "MH")
	print(prefix .. " range fade:")
	local id
	if ns.GetPlayerDispelIcon then
		local _, spellID = ns.GetPlayerDispelIcon()
		id = spellID
	end
	if not id then
		print("   |cff8a8f98you have no dispel, so nothing is measured and nothing fades.|r")
		return
	end
	local name
	if C_Spell and C_Spell.GetSpellName then
		local okN, n = pcall(C_Spell.GetSpellName, id)
		if okN then name = n end
	end
	print(("   measuring with: %s (%s)"):format(tostring(name or "?"), tostring(id)))
	local any = false
	for i = 1, MAX_ROWS do
		local row = rows and rows[i]
		if row and row._mhUnit then
			any = true
			local reaches, why = DispelReaches(row._mhUnit, name or id)
			print(("   row %d (%s): %s — %s"):format(i, row._mhUnit,
				reaches and "|cff40ff40in reach|r" or "|cff8a8f98faded|r", tostring(why)))
		end
	end
	if not any then
		print("   |cff8a8f98no rows on screen — this says nothing either way.|r")
	end
end

--- `/mh glow test` — paint the rows now, without waiting for a debuff.
---
--- 🔴 WHAT THIS PROVES, AND WHAT IT CANNOT. Three builds in a row got this feature
--- wrong on 26 aug and all three failures were the SAME kind: the artwork drew in the
--- wrong place — icon-sized, then anchored to a zero-sized slot, then underneath the
--- panel's own background. None of them were about whether Blizzard shows the slot.
--- Each attempt cost Rob a `/reload` and a boss that might not even cast anything.
---
--- So this runs the real painter, `PaintDispelSlot`, on a stand-in frame parented to the
--- real row container, at the real frame level. If the red does not fill the row here, it
--- will not fill it in a dungeon either, and you know that standing in Silvermoon.
---
--- ⚠️ IT DOES NOT TEST THE TRIGGER. Whether the aura slot ever appears is Blizzard's
--- decision on a filter we never read — that is the whole mechanism, and faking it would
--- be faking the only part we do not control. A clean test here plus a silent dungeon
--- still means "nothing dispellable came past", exactly as before.
---
--- Follows the rule this repo added the same week: build something that can stay silent,
--- build a way to see that it stayed silent.
local testArt = {}

function ns.ShowPartyDispelGlowTest()
	local prefix = ("|cffffcc00%s|r"):format((ns.L and ns:L("PRINT_PREFIX")) or "MH")
	if glowUnavailable then
		print(prefix .. " |cffff5555glow not available:|r " .. tostring(glowUnavailable))
		return
	end
	-- 🔴 SOLO, THE PANEL HIDES ITSELF, AND THAT IS CORRECT. Refresh ends with
	-- `if shown == 0 then panel:Hide()` because party1-4 do not exist when you are alone
	-- and an empty panel is noise. I read that path, concluded "works solo", and told Rob
	-- so — he typed the command and nothing appeared. So the test borrows the panel for
	-- six seconds instead of assuming it is already there.
	--
	-- Borrowed, not bypassed: the artwork still hangs on the real row containers at the
	-- real frame level, which is the whole thing under test. ns.RefreshPartyTargets puts
	-- reality back afterwards rather than this function guessing what it was.
	if panel and not panel:IsShown() then
		panel:SetHeight(PAD * 2 + HEAD_H + ROW_H * MAX_ROWS)
		for i = 1, MAX_ROWS do
			local row = rows and rows[i]
			if row and row.member then
				row.member:SetText(("(%s %d)"):format((ns.L and ns:L("PARTY_DISPEL_TAG")) or "DISPEL", i))
				row.member:SetTextColor(HeaderRGB())
				row.member:Show()
			end
			if row and row.stripe and i % 2 == 0 then
				row.stripe:Show()
			end
		end
		panel:Show()
	end

	local n = 0
	for i = 1, MAX_ROWS do
		local c = glows[i]
		if c then
			-- 🔴 THE CONTAINER IS PARKED WHEN NO ONE IS ON THE ROW. BindDispelGlow ends
			-- with `SetShown(c, unit ~= nil)`, so alone every container is hidden — and a
			-- child of a hidden frame is hidden with it. First attempt showed the panel
			-- and four labels and not one pixel of red, because the artwork was correct
			-- and its parent was switched off.
			--
			-- ⚠️ Show only. NOT SetEnabled — that is Blizzard's own machinery, and
			-- toggling it is what wipes the AuraButtons and our artwork with them
			-- (HexBreak learned that one the hard way). We are drawing our own textures
			-- here, so we never need to ask the game for anything.
			pcall(c.SetShown, c, true)

			local art = testArt[i]
			if not art then
				art = CreateFrame("Frame", nil, c)
				art:SetFrameLevel(c:GetFrameLevel() + 1)
				-- Same starting point the engine gives us: no size of its own. If the
				-- painter needs one, that is a fault worth reproducing here.
				PaintDispelSlot(art)
				testArt[i] = art
			end
			art:Show()
			n = n + 1
		end
	end
	if n == 0 then
		-- The panel is built on first show, so an off switch means there is nothing to
		-- paint on. Name the switch rather than leaving the player to work that out.
		print(prefix .. " |cff8a8f98nothing to paint yet — turn the panel on with "
			.. "|r|cffffcc00/mh partytargets|r|cff8a8f98 and run this again.|r")
		return
	end
	print(prefix .. (" painting %d row(s) for 6 seconds."):format(n))
	print("   " .. "|cff8a8f98This is the artwork only. Whether the game ever SHOWS the slot "
		.. "is its own decision and is not tested here.|r")
	if C_Timer and C_Timer.After then
		C_Timer.After(6, function()
			for _, art in pairs(testArt) do
				art:Hide()
			end
			-- Reality, recomputed — not a guess at what the panel looked like before.
			if ns.RefreshPartyTargets then
				pcall(ns.RefreshPartyTargets)
			end
			print(prefix .. " glow test over.")
		end)
	end
end

--- Point a row's container at a unit, or park it.
---
--- ⚠️ NEVER SetEnabled(false) TO REBIND. On 12.1 that clears the container's own
--- AuraButtons, taking our artwork with it (HexBreak Core.lua:2093). SetUnit on a
--- configured container is legal; Show and SetEnabled(true) then re-arm it.
local function BindDispelGlow(i, unit)
	local c = glows[i]
	if not c then
		return
	end
	pcall(c.SetUnit, c, unit or "none")
	pcall(c.SetShown, c, unit ~= nil)
	if unit then
		pcall(c.SetEnabled, c, true)
		if c.UpdateAllAuras then
			pcall(c.UpdateAllAuras, c)
		end
	end
end

--- Put this spec's dispel on the member half and its purge on the target half.
---
--- ⚠️ OUT OF COMBAT ONLY. Secure attributes cannot be changed in a fight, so the
--- assignment happens when the buttons are built and again on every spec or talent
--- change; DispelHelper already fires on both.
---
--- ⚠️ And a spec with no dispel gets `type2 = nil`, not a button that swallows the
--- click and does nothing. A warrior right-clicking should get their own UI's
--- behaviour back, not our silence.
---
--- Casting by spell ID, never by name: a renamed pet or spell hands back a name that
--- cannot be cast (MissingBuff.lua:700 paid for that one).
---
--- ✅ TESTED AND RULED OUT 28 aug 2026: the star-only form is NOT why the click is dead.
--- HexBreak writes the plain `type1`/`spell1` with no star anywhere
--- (`HexBreak/Core.lua:1730`), so we briefly set BOTH `type2` and `*type2`. Rob reloaded
--- and `/mh glow` confirmed the change had landed -- `type2=spell` where it had said
--- `type2=nil` -- and the right click still did nothing. Reverted rather than left in
--- "just in case": a change that explains nothing is a change the next reader has to
--- explain. The attribute side is now clean and can be crossed off.
---
--- 📌 There is a cheaper way to see this, and it costs no reload. Left-click carries
--- `*type1` and NO plain `type1` (see MakeClickButton). So if left-clicking a row still
--- selects that player, the star form resolves fine and "the star is only a fallback"
--- was never a real problem. ⚠️ NOT YET CONFIRMED -- ask Rob before repeating it as fact.
--- The same question separates the two remaining explanations: if left-click works on a
--- RED row the click reaches the button and the aura art is innocent; if left-click dies
--- on a red row but works on a plain one, the glow is eating the click after all.
--- 🔴 CAST BY NAME, and this is a deliberate exception to the file's own rule.
---
--- Rob measured on 28 aug, in a trash pull, that left-click selects a player from EVERY
--- row -- red or not, in combat or not -- while right-click does nothing anywhere. So the
--- click reaches the button, the glow does not eat it, and combat is not the cause. Button
--- 1 acts, button 2 does not, and the only remaining difference from HexBreak (whose left
--- click dispels on his Priest, measured) is that they pass the spell NAME and we pass an
--- ID (`HexBreak/Core.lua:1731`).
---
--- ⚠️ The ID rule elsewhere in this addon stays. A renamed pet hands back a name that
--- cannot be cast (MissingBuff.lua:700 paid for that), and that is still true. But an
--- override spell is the mirror image: Purify on a Holy Priest is exactly the kind of
--- spell a spec can replace, and a base ID that no longer resolves fails silently -- which
--- is the symptom we have. Both rules can be right for different failure modes.
---
--- Falls back to the ID when the name cannot be resolved: a nil name must not disarm a
--- button that had a working ID in it.
local function CastableForm(spellID)
	if not spellID then
		return nil
	end
	if C_Spell and C_Spell.GetSpellName then
		local ok, name = pcall(C_Spell.GetSpellName, spellID)
		if ok and type(name) == "string" and name ~= "" then
			return name
		end
	end
	return spellID
end

--- Fails closed, like GetPlayerPurgeIcon: "the API is missing" is not "you know it".
local function PlayerKnows(id)
	if IsPlayerSpell then
		local ok, v = pcall(IsPlayerSpell, id)
		if ok and v == true then
			return true
		end
	end
	if C_SpellBook and C_SpellBook.IsSpellKnown then
		local ok, v = pcall(C_SpellBook.IsSpellKnown, id)
		if ok and v == true then
			return true
		end
	end
	return false
end

--- 🆕 12 Nov 2026 — THE STOP-SPELL ON THE TARGET HALF, for whoever has no purge.
--- Rob chose "Optie 1, jouw advies" (sparring chat): "Purge blijft, en wie geen purge heeft krijgt zijn stop-spell.
--- Niemand verliest iets, en de lege klik is weg." The empty click is the one from 26 Sep above (:312): a Prot
--- Paladin right-clicked the target half and nothing happened.
---
--- The interrupt comes from the KeybindRoleClassifier tables (role = "interrupt", with an id and the specs that
--- have it), which are already the measured source for the E key. Only an entry with an id counts: Spell Lock and
--- Axe Toss are pet spells without one, and IsPlayerSpell does not answer for pets (DispelHelper.lua:429), so a
--- Warlock keeps the empty click rather than a guess. And only a spell this character KNOWS right now.
---
--- ⚠️ What this cannot do (Rob heard it before choosing): it cannot see whether the enemy is casting (secret;
--- castBarID is measured for "target" only, not for partyNtarget), and it cannot see whether you are close enough
--- (Rebuke, Pummel, Kick are melee). The click casts; the game says "out of range" or "nothing to interrupt".
--- @return number|nil spellID
local function GetPlayerStopSpell()
	if not (UnitClass and ns.KeybindRoleClassifier) then
		return nil
	end
	local _, token = UnitClass("player")
	local roles = token and ns.KeybindRoleClassifier[token]
	if type(roles) ~= "table" then
		return nil
	end
	local specID
	if ns.GetSpecialization and ns.GetSpecializationInfo then
		local idx = ns.GetSpecialization()
		if idx then
			specID = ns.GetSpecializationInfo(idx)
		end
	end
	local best, bestPri
	for _, e in pairs(roles) do
		if type(e) == "table" and e.role == "interrupt" and type(e.id) == "number" then
			local forSpec = true
			if type(e.specs) == "table" then
				forSpec = false
				for _, s in ipairs(e.specs) do
					if s == specID then
						forSpec = true
						break
					end
				end
			end
			local pri = e.priority or 9
			if forSpec and (not bestPri or pri < bestPri) and PlayerKnows(e.id) then
				best, bestPri = e.id, pri
			end
		end
	end
	return best
end

--- For /mh glow: what the target half casts, and why. Returns spellID|nil, "purge"|"stop"|nil.
function ns.PartyTargetsTargetHalfSpell()
	local purge
	if ns.GetPlayerPurgeIcon then
		local _, id = ns.GetPlayerPurgeIcon()
		purge = id
	end
	if purge then
		return purge, "purge"
	end
	local stop = GetPlayerStopSpell()
	if stop then
		return stop, "stop"
	end
	return nil, nil
end

local function ApplyDispelAttributes()
	if InCombatLockdown and InCombatLockdown() then
		return
	end
	-- ⚠️ Two lines, not `f and f()`: that guard returns a single value, so the second
	-- return would always be nil. Exactly the bug lint check [12] exists for, and the
	-- one that kept GetPlayerDispelIcon returning nil for months (DispelHelper.lua:501).
	local dispelSpell
	if ns.GetPlayerDispelIcon then
		local _, id = ns.GetPlayerDispelIcon()
		dispelSpell = id
	end
	-- The target half: the purge if you have one, else your stop-spell (12 Nov 2026, see above).
	local purgeSpell = ns.PartyTargetsTargetHalfSpell()
	local dispelCast = CastableForm(dispelSpell)
	local purgeCast = CastableForm(purgeSpell)
	for i = 1, MAX_ROWS do
		local b = clicks[i]
		if b then
			b:SetAttribute("*type2", dispelCast and "spell" or nil)
			b:SetAttribute("spell2", dispelCast or nil)
		end
		local t = tclicks[i]
		if t then
			t:SetAttribute("*type2", purgeCast and "spell" or nil)
			t:SetAttribute("spell2", purgeCast or nil)
		end
	end
end
-- Forward-declared: the panel's own drag handler is written before this exists,
-- and dragging the panel has to drag the buttons with it.
local PositionClicks

local function Secret(v)
	return issecretvalue and v ~= nil and issecretvalue(v) == true
end

--- Call an API and hand back what it returned, without testing the value.
local function Ask(fn, ...)
	if type(fn) ~= "function" then
		return nil
	end
	local ok, v = pcall(fn, ...)
	if ok then
		return v
	end
	return nil
end

--- true only when the value is readable AND true. A secret answers "unknown", which
--- here has to mean "do not claim it" — the same three-state rule the aura facade
--- uses, for the same reason.
local function ReadsTrue(v)
	if v == nil or Secret(v) then
		return false
	end
	return v == true
end

local function L(key, fallback)
	local s = ns.L and ns:L(key)
	if not s or s == key then
		return fallback
	end
	return s
end

local function SavePos()
	if not panel then
		return
	end
	local p, _, rp, x, y = panel:GetPoint()
	if ns.db and ns.db.ui then
		ns.db.ui.partyTargetsPos = { p, rp, x, y }
	end
end

local function EnsurePanel()
	if panel then
		return panel
	end
	panel = CreateFrame("Frame", "MidnightHelperPartyTargets", UIParent, "BackdropTemplate")
	-- Remembered width (Rob can drag the right edge); height still follows the
	-- number of members, so only the width is ever restored.
	local savedW = ns.db and ns.db.ui and tonumber(ns.db.ui.partyTargetsWidth)
	if savedW and savedW >= 240 then
		PANEL_W = savedW
	end
	panel:SetSize(PANEL_W, PAD * 2 + HEAD_H + ROW_H * MAX_ROWS)
	panel:SetFrameStrata("MEDIUM")
	panel:SetClampedToScreen(true)
	panel:SetMovable(true)
	panel:EnableMouse(true)
	panel:RegisterForDrag("LeftButton")
	panel:SetScript("OnDragStart", function(self)
		self:StartMoving()
	end)
	panel:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		SavePos()
		if PositionClicks then
			PositionClicks()
		end
	end)

	local pos = ns.db and ns.db.ui and ns.db.ui.partyTargetsPos
	if type(pos) == "table" and pos[1] then
		panel:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		panel:SetPoint("CENTER", UIParent, "CENTER", -320, 60)
	end

	-- House style. This panel was built in a hurry and kept a warm brown of its own
	-- (0.06, 0.05, 0.04) with a hard gold border, which sat next to every other MH
	-- window looking like a different addon.
	if panel.SetBackdrop then
		panel:SetBackdrop({
			bgFile = "Interface\\Buttons\\WHITE8X8",
			edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
			edgeSize = 14,
			insets = { left = 4, right = 4, top = 4, bottom = 4 },
		})
		panel:SetBackdropColor(0.05, 0.05, 0.09, 0.95)
		panel:SetBackdropBorderColor(HeaderRGB())
	end

	-- Title. Also the honest drag handle: the click buttons cover the rows, so
	-- without this the only bare panel left to grab was a 14px strip.
	panel.title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	if ns.MHScalableFont then
		panel.title:SetFontObject(ns.MHScalableFont("GameFontNormal"))
	end
	panel.title:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD, -PAD + 2)
	panel.title:SetTextColor(HeaderRGB())
	panel.title:SetText(L("PARTYTARGETS_TITLE", "Party targets"))

	-- Width grip, bottom right. WIDTH ONLY — the height follows the number of party
	-- members and is rewritten on every refresh, so letting it be dragged would look
	-- like the panel fighting you.
	--
	-- Not secure and parented to the panel, so it may carry scripts freely; the
	-- click buttons that must stay script-free live on UIParent.
	panel:SetResizable(true)
	if panel.SetResizeBounds then
		panel:SetResizeBounds(240, 1, 900, 4000)
	end
	local grip = CreateFrame("Frame", nil, panel)
	grip:SetSize(14, 14)
	grip:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -2, 2)
	grip:EnableMouse(true)
	grip:RegisterForDrag("LeftButton")
	local gripTex = grip:CreateTexture(nil, "OVERLAY")
	gripTex:SetAllPoints(grip)
	gripTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
	gripTex:SetVertexColor(HeaderRGB())
	gripTex:SetAlpha(0.6)
	grip:SetScript("OnDragStart", function()
		panel:StartSizing("BOTTOMRIGHT")
	end)
	grip:SetScript("OnDragStop", function()
		panel:StopMovingOrSizing()
		PANEL_W = math.max(240, math.floor(panel:GetWidth() + 0.5))
		if ns.db and ns.db.ui then
			ns.db.ui.partyTargetsWidth = PANEL_W
		end
		-- Height back under our control immediately, and the secure buttons back
		-- under the rows. PositionClicks already refuses in combat, which is the
		-- same deal dragging has.
		if ns.RefreshPartyTargets then
			ns.RefreshPartyTargets()
		end
		if PositionClicks then
			PositionClicks()
		end
	end)

	rows = {}
	for i = 1, MAX_ROWS do
		local row = {}
		-- A red wash over this row when the game says there is something here you can
		-- remove. Built after the row's artwork so it draws on top of the stripe.
		EnsureDispelGlow(i)

		-- Faint stripe on every second row. The hover highlight tells you which row
		-- you are ON; this tells you where one row ends and the next begins, which
		-- is the half of "stop counting rows" that works before you touch the mouse.
		if i % 2 == 0 then
			row.stripe = panel:CreateTexture(nil, "BACKGROUND")
			row.stripe:SetColorTexture(1, 1, 1, 0.04)
			row.stripe:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD - 2, RowTop(i))
			row.stripe:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -PAD + 2, RowTop(i))
			row.stripe:SetHeight(ROW_H)
		end

		-- Role marker. Rob asked for it while levelling in Timewalking dungeons,
		-- where the group changes every few minutes and "who is the tank" is the
		-- thing you want at a glance.
		--
		-- Two renderings, because only one of them is verified. The atlases
		-- `roleicon-tiny-tank/healer/dps` appear in four addons installed here, so
		-- they exist -- but SetAtlas is asked under pcall and a plain coloured
		-- letter takes over if it ever fails. No texcoords are invented: guessing
		-- numbers into UI-LFG-ICON-ROLES would show the wrong corner of a texture
		-- and look deliberate.
		row.role = panel:CreateTexture(nil, "OVERLAY")
		row.role:SetSize(ROLE_W, ROLE_W)
		row.role:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD, RowTop(i) - IconInset())
		row.roleLetter = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
		if ns.MHScalableFont then
			row.roleLetter:SetFontObject(ns.MHScalableFont("GameFontNormalSmall"))
		end
		row.roleLetter:SetPoint("CENTER", row.role, "CENTER", 0, 0)
		row.roleLetter:Hide()

		-- Dispel indicator: this ally is carrying something removable.
		--
		-- On the LEFT, next to their name, because it is about them. The raid
		-- marker on the right is about their target; keeping the two sides
		-- meaning different things is what stops the row becoming a row of icons.
		--
		-- The icon is the player's OWN dispel spell, so it answers "what do I
		-- press" in the same glance, and it is absent entirely for a character
		-- with no dispel.
		row.dispel = panel:CreateTexture(nil, "OVERLAY")
		row.dispel:SetSize(ROLE_W, ROLE_W)
		row.dispel:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD + ROLE_W + 3, RowTop(i) - IconInset())
		row.dispel:Hide()

		row.member = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
		if ns.MHScalableFont then
			row.member:SetFontObject(ns.MHScalableFont("GameFontNormalSmall"))
		end
		row.member:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD + (ROLE_W + 3) * 2, RowTop(i) - 3)
		row.member:SetWidth(MEMBER_W)
		row.member:SetJustifyH("LEFT")
		row.member:SetTextColor(1, 0.82, 0.2)

		row.target = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		if ns.MHScalableFont then
			row.target:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
		end
		-- Raid marker on the member's target.
		--
		-- The index is SECRET for a hostile unit — measured 2 Aug, on our own
		-- target as much as on theirs — so it can never be read, compared or
		-- branched on. It can be handed straight to Blizzard's own drawing helper,
		-- which resolves it internally, exactly as the enemy name is handed to
		-- SetText without being looked at.
		--
		-- Not invented: SimplePartyTargets (installed here) ships this route, and
		-- its own comment says the helper "can handle secrets internally"
		-- (SimplePartyTargets.lua:3861-3875). The base texture is set once here;
		-- SetRaidTargetIconTexture only moves the coordinates within it.
		-- At the END of the row, not in front of the name (Rob, 3 Aug).
		--
		-- "After the name" is done as "at the right edge" on purpose. Following the
		-- text itself would mean measuring the string to know where it ends, and the
		-- string is an enemy name — a secret we are allowed to draw and not to
		-- inspect. The right edge needs no measuring and reads the same.
		row.marker = panel:CreateTexture(nil, "OVERLAY")
		row.marker:SetSize(ROLE_W, ROLE_W)
		row.marker:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcons")
		row.marker:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -PAD, RowTop(i) - IconInset())
		row.marker:Hide()

		row.target:SetPoint("TOPLEFT", row.member, "TOPRIGHT", 6, 0)
		-- Stop short of the marker column so a long name never runs under the icon.
		row.target:SetPoint("RIGHT", panel, "RIGHT", -PAD - ROLE_W - 4, 0)
		row.target:SetJustifyH("LEFT")
		-- One line per member, always. "Daggerspine Myrmidon" wrapped onto a second
		-- line and spilled past the panel, because the rows are a fixed height (Rob,
		-- 31 jul). Growing the row instead would make the panel jump about as targets
		-- change mid-fight, which is worse in a thing you glance at.
		--
		-- It clips rather than truncating with an ellipsis, and that is on purpose:
		-- adding "..." means measuring the string, and the string is a secret we are
		-- not allowed to look at.
		row.target:SetWordWrap(false)
		if row.target.SetMaxLines then
			row.target:SetMaxLines(1)
		end
		row.member:SetWordWrap(false)
		if row.member.SetMaxLines then
			row.member:SetMaxLines(1)
		end
		rows[i] = row
	end
	panel:Hide()
	return panel
end

local ROLE_ATLAS = {
	TANK = "roleicon-tiny-tank",
	HEALER = "roleicon-tiny-healer",
	DAMAGER = "roleicon-tiny-dps",
}
local ROLE_LETTER = {
	TANK = { "T", 0.42, 0.62, 1.00 },
	HEALER = { "H", 0.40, 0.95, 0.45 },
	DAMAGER = { "D", 1.00, 0.50, 0.40 },
}

--- Draw a role, preferring the atlas and falling back to a letter.
---
--- SetAtlas can succeed on a name that does not exist and leave the texture blank,
--- so the result is checked rather than trusted — the same guard `Modules/Delves.lua`
--- already uses for its bountiful icon.
local function SetRole(row, role)
	local atlas = ROLE_ATLAS[role]
	local ok = false
	if atlas and row.role.SetAtlas then
		ok = select(1, pcall(row.role.SetAtlas, row.role, atlas))
		if ok then
			local tid = row.role.GetTexture and row.role:GetTexture()
			ok = tid ~= nil and tid ~= 0 and tid ~= ""
		end
	end
	if ok then
		row.role:Show()
		row.roleLetter:Hide()
		return
	end
	row.role:Hide()
	local letter = ROLE_LETTER[role]
	if letter then
		row.roleLetter:SetText(letter[1])
		row.roleLetter:SetTextColor(letter[2], letter[3], letter[4])
		row.roleLetter:Show()
	else
		row.roleLetter:Hide()
	end
end

--- Which party unit each display row shows: tank first, then healer, then damage.
---
--- Rob asked for the tank on top (3 Aug). The catch is that the click buttons are
--- bound to a unit by attribute, and changing an attribute is refused in combat —
--- so a row that re-sorts mid-fight would keep showing one person while clicking
--- through to another. Silently targeting the wrong mob is far worse than an
--- unsorted list.
---
--- Hence: the order is only ever recomputed OUT of combat, so what a row shows and
--- what it clicks always change together. Roles and group composition do not shift
--- mid-pull anyway; if they somehow do, the panel keeps the order it entered
--- combat with, which is at least honest.
local ROLE_RANK = { TANK = 1, HEALER = 2, DAMAGER = 3 }
local rowOrder = { 1, 2, 3, 4 }

--- Which unit a row shows. Row 5 is always you and is never re-sorted; rows 1-4 follow
--- the role order, so this is the ONE place that turns a row number into a unit token.
--- Every earlier bug in this area came from a second place doing the same sum.
local function UnitForRow(i)
	if i == playerRowIndex then
		return "player"
	end
	return "party" .. (rowOrder[i] or i)
end
RowUnitFn = UnitForRow -- for the O27 red-row log, declared near the top of the file

local function RecomputeOrder()
	if InCombatLockdown and InCombatLockdown() then
		return false
	end
	local list = {}
	-- PARTY_ROWS, not MAX_ROWS: your own row is not part of the role sort.
	for i = 1, PARTY_ROWS do
		local unit = "party" .. i
		local rank = 4
		if ReadsTrue(Ask(UnitExists, unit)) then
			local role = Ask(UnitGroupRolesAssigned, unit)
			rank = ROLE_RANK[role] or 3
		else
			rank = 9 -- absent members sink to the bottom
		end
		list[#list + 1] = { index = i, rank = rank }
	end
	-- Stable within a rank: party order breaks ties, so three damage dealers keep
	-- the same row from pull to pull instead of shuffling.
	table.sort(list, function(a, b)
		if a.rank ~= b.rank then
			return a.rank < b.rank
		end
		return a.index < b.index
	end)

	local changed = false
	for i = 1, PARTY_ROWS do
		if rowOrder[i] ~= list[i].index then
			changed = true
		end
		rowOrder[i] = list[i].index
	end

	-- Your own row sits directly under the last party member who is actually there, so the
	-- visible rows stay packed and the panel's height still matches what it draws.
	--
	-- ⚠️ This counts AFTER the sort, walking rowOrder rather than party1-4 in raw order: the
	-- sort is what guarantees the present ones come first, and counting the raw tokens would
	-- give the same number by luck and the wrong one as soon as somebody leaves mid-list.
	local present = 0
	for i = 1, PARTY_ROWS do
		if ReadsTrue(Ask(UnitExists, "party" .. rowOrder[i])) then
			present = present + 1
		end
	end
	local wanted = math.min(present + 1, PLAYER_ROW)
	if wanted ~= playerRowIndex then
		playerRowIndex = wanted
		-- Counts as a change so the secure buttons are re-bound with it. They may only move
		-- out of combat, and this whole function already refuses to run in combat.
		changed = true
	end
	return changed
end

--- Draw the raid marker on a unit's target, without ever reading it.
---
--- `idx == nil` is safe on a secret: the probe compared secret values to nil
--- across four units without erroring on 2 Aug. Anything more — a range check, a
--- table lookup, arithmetic — is not, and none is done here.
---
--- Failure hides the icon rather than falling back to hand-written texcoords.
--- Those need the index as a plain number, which is exactly what we do not have,
--- and a fallback that can only run when the value is readable would be dead code
--- dressed up as robustness.
local function SetMarker(row, tUnit)
	local idx = Ask(GetRaidTargetIndex, tUnit)
	if idx == nil or type(SetRaidTargetIconTexture) ~= "function" then
		row.marker:Hide()
		return
	end
	if select(1, pcall(SetRaidTargetIconTexture, row.marker, idx)) then
		row.marker:Show()
	else
		row.marker:Hide()
	end
end

--- Move the click buttons over the rows. Out of combat only.
---
--- They are parented to UIParent rather than to the panel, and never anchored to
--- it, because a frame that parents or is anchored-to by a secure button becomes
--- protected itself. Keeping the panel unprotected is what lets it still be
--- dragged and hidden mid-fight — which matters to Rob, who asked for this while
--- running Timewalking dungeons where combat barely stops.
---
--- The cost of that choice is here: absolute placement has to be recomputed, and
--- in combat it cannot be. So a drag during a fight leaves the buttons behind
--- until PLAYER_REGEN_ENABLED catches up.
function PositionClicks()
	if not panel or (InCombatLockdown and InCombatLockdown()) then
		return
	end
	local left, top = panel:GetLeft(), panel:GetTop()
	if not (left and top) then
		return
	end
	-- Start after the role icon: that column stays bare panel, and it is the only
	-- thing left to grab once the buttons cover the rest of every row.
	local inset = PAD + ROLE_W + 4
	local w = math.max(1, panel:GetWidth() - inset - PAD)

	--- 🔴 ONE NUMBER FOR THE COLUMN AND THE CLICK SPLIT.
	---
	--- This used to split at a fixed 45% while the name column was a fixed 112 pixels.
	--- At the default width those land on the same pixel — which is why it looked right
	--- and why nobody noticed. Rob widened the panel on 27 aug, as I had just suggested,
	--- and got a strange picture: the names stayed in their narrow column, a gap opened
	--- beside them, and the divider sat a hundred pixels into the TARGET text. Clicking a
	--- target's name was still a dispel.
	---
	--- The old comment defended the fixed fraction by saying that following the name
	--- would drift as people target things with longer names. True of the name TEXT, and
	--- irrelevant to the name COLUMN, which is a constant we choose. So the column now
	--- grows with the panel and the split is read off it.
	local nameW = math.max(MEMBER_W, math.floor(w * 0.42))
	local wLeft = math.max(1, (PAD + (ROLE_W + 3) * 2 + nameW + 3) - inset)
	if wLeft >= w then
		wLeft = math.max(1, math.floor(w * 0.45))
	end
	local wRight = math.max(1, w - wLeft)

	-- Keep the drawn column and the clickable half in step. Out of combat only, same as
	-- everything else here — but this is text, so a stale width is ugly, not dangerous.
	if rows then
		for i = 1, MAX_ROWS do
			local r = rows[i]
			if r and r.member and r.member.SetWidth then
				r.member:SetWidth(nameW)
			end
			local g = glows[i]
			if g and g._mhTags then
				for _, tag in ipairs(g._mhTags) do
					AnchorDispelTag(tag, i, tag:GetParent())
				end
			end
		end
	end
	for i = 1, MAX_ROWS do
		local b = clicks[i]
		if b then
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left + inset, top + RowTop(i))
			b:SetSize(wLeft, ROW_H)
		end
		local t = tclicks[i]
		if t then
			t:ClearAllPoints()
			t:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left + inset + wLeft, top + RowTop(i))
			t:SetSize(wRight, ROW_H)
		end

		--- 🔴 SHOW WHERE THE HALVES MEET. Rob, 27 aug, in Maisara Caverns: rows were
		--- lighting up, he right-clicked, a cooldown started — and the row stayed red. He
		--- had crossed the invisible 45% line, so the click cast his PURGE at that
		--- member's target instead of his dispel on the member. A different spell, its own
		--- cooldown, and nothing to see on the ally.
		---
		--- Both halves were doing exactly what they promise. Nothing told him where one
		--- ended, and the hover highlight only shows it once the mouse is already there —
		--- which is no use mid-fight, when you are aiming rather than exploring.
		---
		--- A texture on the PANEL, not on the secure buttons: art on those taints them,
		--- and that is what broke targeting on 25 aug.
		local row = rows and rows[i]
		if row then
			if not row.split then
				row.split = panel:CreateTexture(nil, "ARTWORK")
				row.split:SetColorTexture(1, 1, 1, 0.10)
				row.split:SetWidth(1)
			end
			row.split:ClearAllPoints()
			row.split:SetPoint("TOPLEFT", panel, "TOPLEFT", inset + wLeft, RowTop(i) - 3)
			row.split:SetHeight(ROW_H - 6)
			-- Only on a row in use. This runs AFTER the refresh hid the empty rows' split, and used to show all
			-- five again: in a 2-player group the divider hung below the panel for the three missing members
			-- (Rob and Carola, 14 Oct 2026, "losse streepjes … en die blijven getekend").
			row.split:SetShown(row.member and row.member:IsShown() and true or false)
		end
	end
end

--- One secure button per row, permanently bound to that row's unit.
---
--- Each row carries both bindings at once — left the member, right their target —
--- rather than one attribute that gets rewritten as the situation changes. That is
--- the whole trick: SimplePartyTargets reassigns its attribute as slots move and
--- therefore guards it with InCombatLockdown (`SimplePartyTargets.lua:3503`), which
--- means a click can go stale mid-fight. Two fixed bindings cannot.
---
--- ⚠️ The rows DO re-sort by role, and both attributes are rewritten together there
--- (see the RecomputeOrder block). This comment used to claim `unit` "is set once and
--- never changes", which was already untrue when it was written and would have sent
--- the next reader looking for a guarantee that does not exist.
---
--- Drag is forwarded to the panel so the rows stay draggable even though the
--- buttons now cover them. Clicking still works: a button registered for both
--- fires the click only when no drag happened, exactly like Blizzard's own.
--- One secure button, bound to one unit, carrying both mouse buttons.
--- Called twice per row: once for the member, once for whatever they are looking at.
local function MakeClickButton(name, unitToken)
	do
		do
			local b = CreateFrame("Button", name, UIParent,
				"SecureActionButtonTemplate")
			b:SetFrameStrata("DIALOG")
			b:RegisterForClicks("AnyUp", "AnyDown")
			--- LEFT targets the GROUP MEMBER, RIGHT targets what they are looking at.
			---
			--- Rob asked for member-clicking on 24 aug ("ik kan hun zelf niet aanklikken")
			--- and the first build put it on right-click, to avoid moving a click people
			--- already had in their fingers. He tried it in a delve within the hour:
			--- "rechts klik is inderdaad raar, dus die moet andersom".
			---
			--- He is right for a better reason than habit. Everywhere else in this game,
			--- left-clicking a unit frame selects that unit — so a row showing a person
			--- that does NOT select them on left-click is fighting the platform, and no
			--- amount of internal logic about "the panel's purpose" wins that argument.
			---
			--- ⚠️ `unit2` and not a second button: SecureActionButton resolves the unit per
			--- mouse button, falling back to `unit` when the numbered one is absent. So one
			--- button carries both bindings and neither needs a script — which is the rule
			--- this file paid for once already (see the note below about TargetUnit()).
			--- ⚠️ SPLIT INTO TWO BUTTONS, 25 AUG 2026 — ROB'S OBSERVATION, NOT MINE.
			---
			--- The row is already drawn in two halves: their name on the left, what they
			--- are looking at on the right. One button covered both, so left and right
			--- mouse had to share the work and the right button was spent on targeting.
			---
			--- His point: "als ik links hem met de linker muis knop aantik dan selecteer
			--- ik hem, zo ook met zijn target. Dan hebben we toch de rechter knop over
			--- voor de dispels?" Correct, and it costs nothing — both left-clicks keep
			--- exactly what they did, and the right button comes free on both halves.
			---
			--- So `unit2` is gone. Each button now owns ONE unit and both mouse buttons:
			---   left half  -> unit = partyN         left: target   right: dispel HIM
			---   right half -> unit = partyN target  left: target   right: purge IT
			---
			--- The spells are filled in by ApplyDispelAttributes, out of combat only,
			--- from whatever this spec actually has. A spec with no dispel gets no
			--- right-click rather than a button that does nothing.
			b:SetAttribute("*type1", "target")
			b:SetAttribute("unit", unitToken)
			-- NO SCRIPTS ON THIS BUTTON. Not OnDragStart, not OnClick, nothing.
			--
			-- The first two builds hung drag handlers here so the rows would stay
			-- draggable, and Rob got:
			--   ADDON_ACTION_FORBIDDEN — MidnightHelper tried to call TargetUnit()
			-- Our own code running in a secure button's context taints it, and a
			-- tainted button may no longer perform a protected action. The drag
			-- convenience destroyed the targeting it was wrapped around.
			--
			-- Dragging goes back to the panel, which is not secure and may carry
			-- whatever scripts it likes. The buttons leave the role-icon column
			-- uncovered so there is always a strip of panel left to grab.
			-- A default size, because SetSize only happens in PositionClicks and that
			-- refuses to run in combat. A button created mid-fight would otherwise
			-- sit at zero by zero: shown, bound correctly, and impossible to hit.
			b:SetSize(PANEL_W - PAD * 2 - ROLE_W - 4, ROW_H)

			-- Hover highlight, so you can see which row you are about to click
			-- instead of counting down from the top (Rob, 3 Aug).
			--
			-- A TEXTURE, not an OnEnter script. Scripts on a secure button taint it,
			-- and that is what broke targeting yesterday; the engine draws a
			-- highlight texture on hover with no Lua of ours running at all.
			local hl = b:CreateTexture(nil, "HIGHLIGHT")
			hl:SetAllPoints(b)
			hl:SetColorTexture(1, 0.82, 0.2, 0.18)
			b:SetHighlightTexture(hl)
			b:Hide()
			return b
		end
	end
end

--- Two buttons per row: the member on the left half, their target on the right.
local function EnsureClickButtons()
	for i = 1, MAX_ROWS do
		if not clicks[i] then
			clicks[i] = MakeClickButton("MidnightHelperPartyTargetClick" .. i, UnitForRow(i))
		end
		if not tclicks[i] then
			tclicks[i] = MakeClickButton("MidnightHelperPartyTargetTClick" .. i,
				UnitForRow(i) .. "target")
		end
	end
	ApplyDispelAttributes()
end

--- 🔴 NOT IN A RAID. Rob, in LFR of The Venomous Abyss, 25 aug 2026: "de party target
--- frame hoort hier niet."
---
--- Nothing was broken -- and that is the point. `party1` through `party4` still resolve
--- inside a raid, where they mean your own subgroup, so the panel quietly turned into
--- "four of the twenty-four people here" and kept working. A panel called Party targets,
--- built to let you see and click what a five-man group is fighting, is answering a
--- question nobody asked in a raid, while sitting on screen next to real raid frames.
---
--- Silently repurposing itself is worse than failing: there is nothing to notice.
local function InRaidGroup()
	if not IsInRaid then
		return false
	end
	local ok, v = pcall(IsInRaid)
	return ok and v == true
end

--- Solo test stand (Rob, 27 Sep 2026: "kunnen we de party targets ook niet single target maken om
--- te testen?"). Shows only your own row without a group, so a dispel can be tried on a rare's poison
--- instead of waiting for the right dungeon boss. Session only: a /reload turns it off, so it can never
--- stay behind as a panel following you through the open world.
local soloTest = false

local function Refresh()
	if InRaidGroup() then
		if panel then
			panel:Hide()
		end
		-- Same reason as below: the click buttons live on UIParent and a hidden panel
		-- does not take them with it, so an invisible catcher would stay behind.
		if not (InCombatLockdown and InCombatLockdown()) then
			for i = 1, MAX_ROWS do
				if clicks[i] then
					clicks[i]:Hide()
				end
				if tclicks[i] then
					tclicks[i]:Hide()
				end
			end
		end
		return
	end
	if not (ns.db and ns.db.partyTargets) then
		if panel then
			panel:Hide()
		end
		-- The buttons live on UIParent, so hiding the panel does not take them
		-- with it. Left behind they would be an invisible click-catcher over the
		-- middle of the screen.
		if not (InCombatLockdown and InCombatLockdown()) then
			for i = 1, MAX_ROWS do
				if clicks[i] then
					clicks[i]:Hide()
				end
				if tclicks[i] then
					tclicks[i]:Hide()
				end
			end
		end
		return
	end
	EnsurePanel()
	EnsureClickButtons()

	-- Re-sort and re-bind together, out of combat only (see RecomputeOrder).
	if RecomputeOrder() and not (InCombatLockdown and InCombatLockdown()) then
		for i = 1, MAX_ROWS do
			-- Both halves move together. Rebinding only one would leave the other
			-- pointing at whoever used to be on this row -- a stale click that looks
			-- like it worked, which is the failure this file exists to avoid. That was
			-- true when they were two attributes on one button and it is just as true
			-- now that they are two buttons.
			if clicks[i] then
				clicks[i]:SetAttribute("unit", UnitForRow(i))
			end
			if tclicks[i] then
				tclicks[i]:SetAttribute("unit", UnitForRow(i) .. "target")
			end
		end
	end

	local shown = 0
	local visible = {}
	for i = 1, MAX_ROWS do
		local unit = UnitForRow(i)
		local row = rows[i]
		-- ⚠️ YOUR OWN ROW NEEDS A GROUP CHECK, because `UnitExists("player")` is always
		-- true. Without this the panel would count one visible row while you are questing
		-- alone, and the `shown == 0 -> hide` rule below would never fire again: a party
		-- panel following you around the open world.
		--
		-- 🔴 AND IT ONLY EXISTS IF YOU CAN DISPEL. Rob, 28 aug: *"kan ik dispellen dan 5e
		-- rij, zo niet dan geen rij... toch?"* Yes, and I had argued against it by
		-- answering a different question. Two things were being confused:
		--   "is something on me RIGHT NOW"  -> changes mid-fight, so it may not drive a
		--                                      secure frame's visibility. That is the glow.
		--   "do I have a dispel AT ALL"     -> changes only on a spec or loadout swap, and
		--                                      neither can happen in combat. Perfectly safe.
		-- He spotted it from our own output: `/mh glow` on his Shadow Priest printed "this
		-- character has no dispel, so nothing will ever glow" and the panel drew the row
		-- anyway. We already knew; we just were not acting on it.
		--
		-- The four rows above are different and stay unconditional: they tell you who is
		-- attacking what, which is worth seeing whether or not you can clean anyone. Your
		-- own row has no such job -- you know your own target -- so without a dispel it is
		-- only a row that does nothing when clicked.
		local present
		if i == playerRowIndex then
			local canDispel = ns.GetPlayerDispelIcon and ns.GetPlayerDispelIcon() and true or false
			present = canDispel and ((IsInGroup and IsInGroup()
				and not (IsInRaid and IsInRaid())) or soloTest)
		else
			present = ReadsTrue(Ask(UnitExists, unit))
		end
		if present then
			shown = shown + 1
			visible[i] = true
			-- UnitGroupRolesAssigned reads for a party member — they are friendly,
			-- and only a hostile target is secret. Ask() guards it anyway; an
			-- unreadable role simply draws nothing rather than guessing "DAMAGER".
			SetRole(row, Ask(UnitGroupRolesAssigned, unit))

			-- Only for a character that owns a dispel, and only on a definite yes.
			-- AllyHasRemovableAura returns nil when it could not read, and nil is
			-- not false: an unreadable answer must not draw "nothing to do here".
			local dispelIcon = ns.GetPlayerDispelIcon and ns.GetPlayerDispelIcon()
			if dispelIcon and ns.AllyHasRemovableAura and ns.AllyHasRemovableAura(unit) == true then
				row.dispel:SetTexture(dispelIcon)
				row.dispel:Show()
			else
				row.dispel:Hide()
			end
			-- The red wash, bound to this row's current occupant. Only for a character
			-- that HAS a dispel: the container would otherwise light up rows for
			-- somebody who can do nothing about them.
			BindDispelGlow(i, dispelIcon and unit or nil)
			-- A party member's own name reads normally; only their enemy target is
			-- protected. Both are passed straight to SetText regardless — the widget
			-- accepts a secret, we simply never look at one.
			-- Class colour on the MEMBER only. A party member is friendly, so their
			-- class reads — it is only a hostile identity that is secret. Still asked
			-- through Ask()/Secret(), and an unreadable class falls back to house gold
			-- rather than to a guess.
			--
			-- row.target stays uncoloured on purpose: that name is a secret we draw
			-- and may not classify. Colouring it would mean asking what it is.
			local classToken = Ask(function()
				return select(2, UnitClass(unit))
			end)
			local col = (not Secret(classToken)) and classToken
				and RAID_CLASS_COLORS and RAID_CLASS_COLORS[classToken] or nil
			if col then
				row.member:SetTextColor(col.r, col.g, col.b)
			else
				row.member:SetTextColor(HeaderRGB())
			end
			row.member:SetText(Ask(UnitName, unit))
			local tUnit = unit .. "target"
			if ReadsTrue(Ask(UnitExists, tUnit)) then
				-- UnitExists is the gate BECAUSE it reads where the name does not.
				-- Branching on the name itself would mean inspecting a secret.
				row.target:SetText(Ask(UnitName, tUnit))
				SetMarker(row, tUnit)
			else
				row.target:SetText(L("PARTYTARGETS_NONE", "|cff9d9d9d— no target —|r"))
				row.marker:Hide()
			end
			-- Who this row is about, so the range fade knows what to measure. The
			-- refresh already has the unit in hand; the fade runs on a timer and would
			-- otherwise have to guess the row order, which re-sorts by role.
			row._mhUnit = unit
			row.member:Show()
			row.target:Show()
			if row.stripe then
				row.stripe:Show()
			end
		else
			row._mhUnit = nil
			row.member:Hide()
			row.target:Hide()
			row.role:Hide()
			row.roleLetter:Hide()
			row.marker:Hide()
			row.dispel:Hide()
			-- Park the container too: same reason as the stripe below. An unbound
			-- aura container left on a shrunken panel would keep watching whoever
			-- used to sit here.
			BindDispelGlow(i, nil)
			-- The panel shrinks to fit the rows it uses, and a texture is not
			-- clipped by its parent: a stripe left showing would hang below the
			-- border as a floating grey bar.
			if row.stripe then
				row.stripe:Hide()
			end
			-- Same reason: the divider would otherwise hang below the shrunken border.
			if row.split then
				row.split:Hide()
			end
		end
	end

	-- Showing or hiding a secure button is blocked in combat. Party size does not
	-- change mid-fight in practice, so deferring to PLAYER_REGEN_ENABLED loses
	-- nothing — and attempting it anyway would throw an action-blocked error at
	-- the worst moment.
	if not (InCombatLockdown and InCombatLockdown()) then
		for i = 1, MAX_ROWS do
			local on = visible[i] and shown > 0 or false
			if clicks[i] then
				clicks[i]:SetShown(on)
			end
			if tclicks[i] then
				tclicks[i]:SetShown(on)
			end
		end
	end

	if shown == 0 then
		panel:Hide()
		return
	end
	panel:SetHeight(PAD * 2 + HEAD_H + ROW_H * shown)
	panel:Show()
	PositionClicks()
end

--- Refresh is cheap but UNIT_TARGET fires a lot in combat, so coalesce into the
--- next frame rather than redrawing per event.
local pending = false
local function ScheduleRefresh()
	if pending or not (C_Timer and C_Timer.After) then
		return
	end
	pending = true
	C_Timer.After(0.1, function()
		pending = false
		pcall(Refresh)
	end)
end

--- `/mh partytest`: the solo test stand on or off (see soloTest above).
function ns.TogglePartyTargetsSoloTest()
	local prefix = ("|cffffcc00%s|r"):format((ns.L and ns:L("PRINT_PREFIX")) or "MH")
	-- Showing the row means showing a secure button, which combat forbids.
	if InCombatLockdown and InCombatLockdown() then
		print(prefix .. " partytest: leave combat first.")
		return
	end
	if not (ns.db and ns.db.partyTargets) then
		print(prefix .. " partytest: the Party targets panel is turned off in the settings.")
		return
	end
	if not (ns.GetPlayerDispelIcon and ns.GetPlayerDispelIcon()) then
		print(prefix .. " partytest: this character has no dispel, so there is no row to test.")
		return
	end
	soloTest = not soloTest
	print(prefix .. (soloTest
		and " partytest ON: your own row shows without a group. Right-click your name to dispel yourself. /reload or /mh partytest turns it off."
		or " partytest OFF."))
	pcall(Refresh)
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("GROUP_ROSTER_UPDATE")
-- Roles change without a roster change: someone re-queues as tank, or the group
-- finder assigns them on entering a dungeon.
f:RegisterEvent("PLAYER_ROLES_ASSIGNED")
-- Leaving combat is when the secure buttons can finally be shown and repositioned.
f:RegisterEvent("PLAYER_REGEN_ENABLED")
--- The right-click spells belong to a SPEC, and a spec is not a fixed thing. Both of
--- these change which dispel and purge this character has, and neither one moves a
--- unit, so without them the buttons would keep casting the previous build's spell.
--- DispelHelper watches the same pair for the same reason -- every one of these
--- spells is a talent, so a loadout swap changes them without the spec ever changing.
f:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")
f:RegisterEvent("TRAIT_CONFIG_UPDATED")
-- Placing a skull on the mob everyone is already fighting changes no target, so
-- UNIT_TARGET stays silent and the icon would only appear on the next swap.
f:RegisterEvent("RAID_TARGET_UPDATE")
f:RegisterUnitEvent("UNIT_TARGET", "party1", "party2")
f:SetScript("OnEvent", ScheduleRefresh)
-- UNIT_TARGET only takes two units per registration, so party3/4 need their own.
local f2 = CreateFrame("Frame")
f2:RegisterUnitEvent("UNIT_TARGET", "party3", "party4")
f2:SetScript("OnEvent", ScheduleRefresh)

-- A debuff landing on an ally changes nobody's target, so without these the dispel
-- indicator would only appear the next time someone switched targets — which in a
-- fight is exactly when it is already too late to matter.
--
-- UNIT_AURA is noisy, and that is what the 0.1s coalescing above is for: the
-- refresh already runs at most ten times a second however many events arrive.
local f3 = CreateFrame("Frame")
f3:RegisterUnitEvent("UNIT_AURA", "party1", "party2")
f3:SetScript("OnEvent", ScheduleRefresh)
local f4 = CreateFrame("Frame")
f4:RegisterUnitEvent("UNIT_AURA", "party3", "party4")
f4:SetScript("OnEvent", ScheduleRefresh)
-- And your own row, added 28 aug with it. Registering party1-4 and forgetting "player"
-- would have given your own row a dispel indicator that only updated when somebody ELSE
-- gained an aura -- the exact "it works, except when it matters" bug the party rows had
-- before f3/f4 existed.
local f5 = CreateFrame("Frame")
f5:RegisterUnitEvent("UNIT_AURA", "player")
f5:SetScript("OnEvent", ScheduleRefresh)

--- 🔬 AFTER-COMBAT CHECK: does the red glow ask for something you cannot remove?
---
--- Rob, 27 sep, Prot Paladin: his row stayed red after Cleanse Toxins went out; the debuff he
--- could hover had no dispel type. Measuring by hand means typing /mh glow while tanking --
--- "ik ben tank en dat maakt het lastig". And in combat the game refuses aura scans anyway
--- (MEASURED 12 aug). So this asks once the fight is over, which is exactly the moment the
--- red was seen to linger: which of YOUR debuffs does HARMFUL|RAID -- the glow's filter, "the
--- player can dispel" -- still match, and with what dispel type? Your own auras are readable.
---
--- Everything goes to ns.db.dispelSelfLog (newest last, 60 kept since the three-filter version of 7 Oct 2026). A match whose type your spec
--- cannot remove prints ONE chat line per debuff name per session: that is the suspected
--- false alarm, stated as a measurement, not yet acted on.
local suspectSaid = {}
local function AfterCombatDispelCheck()
	if not (ns.db and ns.db.partyTargets and ns.Aura and ns.Aura.ForEachPlayerAuraFiltered) then
		return
	end
	local inParty = IsInGroup and IsInGroup() and not InRaidGroup()
	if not (inParty or soloTest) then
		return
	end
	local schools = ns.GetDispellableSchools and ns.GetDispellableSchools() or {}
	if not next(schools) then
		return
	end
	-- 7 Oct 2026 (docs/DISPEL_RECHECK_2026-10-07.md, option B, Rob chose it): the same debuffs through THREE filters side
	-- by side, so we learn which one really means "you can remove this". 27-30 Sep, 4 of 7 HARMFUL|RAID matches were
	-- Magic on a spec that cannot remove Magic. Wiki (API_types/AuraFilters): RAID = "the player can dispel",
	-- RAID_PLAYER_DISPELLABLE = "someone in your group can", DISPELLABLE = "has any dispel type".
	-- Per entry: raid / rpd / any = matched by that filter; filterRan records which filters the client accepted.
	local FILTERS = { { "raid", DISPEL_FILTER }, { "rpd", "HARMFUL|RAID_PLAYER_DISPELLABLE" }, { "any", "HARMFUL|DISPELLABLE" } }
	local byKey, found, filterRan = {}, {}, {}
	for _, fdef in ipairs(FILTERS) do
		local fk, filter = fdef[1], fdef[2]
		filterRan[fk] = ns.Aura.ForEachPlayerAuraFiltered(filter, function(aura)
			local nm, dn, sid = aura.name, aura.dispelName, aura.spellId
			if issecretvalue and (issecretvalue(nm) or issecretvalue(dn) or issecretvalue(sid)) then
				found[#found + 1] = { secret = true, [fk] = true }
				return
			end
			local key = sid or nm
			local e = byKey[key]
			if not e then
				local t = (type(dn) == "string" and dn ~= "") and dn:lower() or nil
				e = { name = nm, type = t or "none", spellId = sid, youCan = t and schools[t] or false }
				byKey[key] = e
				found[#found + 1] = e
			end
			e[fk] = true
		end) and true or false
	end
	if #found == 0 then
		return found
	end
	ns.db.dispelSelfLog = ns.db.dispelSelfLog or {}
	local log = ns.db.dispelSelfLog
	-- 12 Nov 2026 (Rob: "Ja, bouw dat"): WHO and WHICH spec. ns.db is account-wide, so without this a "youCan=false" on a
	-- disease could not be told apart from a Prot Paladin (who can remove disease) and another character (who cannot).
	local who, classToken, specID
	if UnitName then
		local okN, n = pcall(UnitName, "player")
		who = okN and type(n) == "string" and n or nil
	end
	if UnitClass then
		local okC, _, tok = pcall(UnitClass, "player")
		classToken = okC and tok or nil
	end
	if ns.GetSpecialization and ns.GetSpecializationInfo then
		local okI, idx = pcall(ns.GetSpecialization)
		if okI and idx then
			local okS, sid = pcall(ns.GetSpecializationInfo, idx)
			specID = okS and sid or nil
		end
	end
	for _, e in ipairs(found) do
		e.at = date and date("%Y-%m-%d %H:%M:%S") or "?"
		e.zone = GetRealZoneText and GetRealZoneText() or nil
		e.char, e.class, e.spec = who, classToken, specID
		e.filterRan = filterRan
		log[#log + 1] = e
		while #log > 60 do
			table.remove(log, 1)
		end
		-- The chat line is still about the row's own filter (HARMFUL|RAID): that is what turns the row red.
		if e.raid and not e.secret and not e.youCan and e.name and not suspectSaid[e.name] then
			suspectSaid[e.name] = true
			print(("|cffffcc00%s|r dispel check: your row is red for |cffff8080%s|r (type: %s), which your spec cannot remove."):format(
				(ns.L and ns:L("PRINT_PREFIX")) or "MH", tostring(e.name), e.type))
		end
	end
	return found
end

-- O27 A (12 Nov 2026, Rob: "Optie A, dispel-pogingen"): the first build's red-row log measured the panel being built,
-- not the red (10 false moments). Cleared once at login; dispelSelfLog (after combat) stays.
local fClear = CreateFrame("Frame")
fClear:RegisterEvent("PLAYER_LOGIN")
fClear:SetScript("OnEvent", function(self)
	if ns.db then
		ns.db.dispelRowLog = nil
	end
	self:UnregisterAllEvents()
end)

local fAfter = CreateFrame("Frame")
fAfter:RegisterEvent("PLAYER_REGEN_ENABLED")
fAfter:SetScript("OnEvent", function()
	-- A moment after the fight: combat-only auras have dropped, what lingers is what Rob saw.
	if C_Timer and C_Timer.After then
		C_Timer.After(1, AfterCombatDispelCheck)
	else
		AfterCombatDispelCheck()
	end
end)

--- Read/write pair for the settings panel. A slash command alone is not a feature
--- anyone finds: MH's own July review called that out as its heaviest UX fault, and
--- shipping this behind `/mh partytargets` only would have repeated it.
function ns.IsPartyTargetsEnabled()
	return (ns.db and ns.db.partyTargets) and true or false
end

function ns.SetPartyTargetsEnabled(v)
	ns.db = ns.db or {}
	ns.db.partyTargets = v and true or false
	Refresh()
end

--- `/mh partytargets` — toggle. Off by default: MH does not put frames on someone's
--- screen uninvited.
function ns.TogglePartyTargets()
	ns.db = ns.db or {}
	ns.db.partyTargets = not ns.db.partyTargets
	local p = ("|cffffcc00%s|r"):format((ns.L and ns:L("PRINT_PREFIX")) or "Midnight Helper:")
	if ns.db.partyTargets then
		print(("%s %s"):format(p, L("PARTYTARGETS_ON",
			"Party targets ON — drag the panel where you want it. Shows in a party only.")))
	else
		print(("%s %s"):format(p, L("PARTYTARGETS_OFF", "Party targets OFF.")))
	end
	Refresh()
end

ns.RefreshPartyTargets = Refresh
