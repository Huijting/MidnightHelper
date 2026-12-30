--[[
	Home dashboard — the "This Week" landing page (first tab in the THIS WEEK
	sidebar section). It is a read-only overview that reuses existing weekly
	aggregates (account weekly checklist, vault reminder, world boss) and offers
	one-click navigation into the detailed tabs. No new game data is computed
	here; every source call is guarded so the panel degrades gracefully when a
	module is missing.

	Layout: compact sections (Vault, World Boss, Rares, Ritual, Void) render in
	two columns; Weekly chores stays full-width because of the long alt rollup.
]]

local _, ns = ...

-- Shared insets come from ns.UI_METRICS (UI.lua); fallbacks keep the module standalone.
local M = ns.UI_METRICS or {}
local SECTION_GAP = M.sectionGap or 8
local HEADER_H = 18
local LINE_H = 15
local TOP_PAD = M.topPad or 12
local SIDE_PAD = M.sidePad or 14
local COL_GAP = 14
local MAX_NAME_PREVIEW = 2

local BTN_H = 22

-- Shared status palette (UI.lua). The fallbacks keep this module standalone.
local C = ns.UI_COLORS or {}
local COLOR_HEADER = C.header or { 0.91, 0.76, 0.42 }
local COLOR_DIM = C.dim or { 0.75, 0.78, 0.82 }
local COLOR_GOOD = C.good or { 0.45, 0.95, 0.5 }
local COLOR_WARN = C.warn or { 1, 0.84, 0.18 }
local COLOR_SOFT = C.soft or { 0.9, 0.82, 0.45 }
local COLOR_LINK = C.link or { 0.55, 0.78, 1 }
-- "Picked up / in progress" — clearly distinct from WARN yellow (Rob, 10 Jun).
local COLOR_PROG = C.prog or { 0.45, 0.85, 0.95 }

-- Ready-check tick for finished routine steps (plain unicode renders as a box).
local ICON_DONE = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:0|t"

local ui

-- Per-section collapse state for the This Week dashboard, remembered in the DB.
-- Sections default to expanded except the two longest / most optional ones, so the
-- page is short out of the box (Rob's "lange lel") while everything stays one click
-- away. A section is identified by a stable string key on its header.
-- Only the three "act now" sections that carry data found nowhere else stay open:
-- the reset routine, the Great Vault and the World Boss. Everything else starts
-- collapsed so the page opens calm instead of as a nine-section wall; one click
-- restores any of them, and the choice is remembered.
local DEFAULT_COLLAPSED = {
	extras = true, -- "Also handy" (21 Oct 2026): reference blocks, folded until asked for
	chores = true,
	collectibles = true,
	rares = true,
	ritual = true,
	void = true,
}

-- The default-collapsed set widened (Rob, 10 jul). Anyone who already toggled a Home
-- section has an explicit choice stored, and an explicit choice beats a default — so
-- without this, existing installs would silently keep the old nine-section wall and
-- see no change at all. Clear the stored map exactly once; every toggle after this is
-- remembered again as before.
local function MigrateCollapseDefaults()
	ns.db = ns.db or {}
	if ns.db.homeCollapsedDefaultsV2 then
		return
	end
	ns.db.homeCollapsedDefaultsV2 = true
	ns.db.homeCollapsed = nil
end

local function IsSectionCollapsed(key)
	if not key then
		return false
	end
	ns.db = ns.db or {}
	local map = ns.db.homeCollapsed
	if map and map[key] ~= nil then
		return map[key] == true
	end
	-- Solo mode puts the delve block up front and OPEN (Rob, 21 Oct 2026); an explicit fold still wins.
	if key == "chores" and ns.IsHomeSoloMode and ns.IsHomeSoloMode() then
		return false
	end
	return DEFAULT_COLLAPSED[key] == true
end

local function ToggleSectionCollapsed(key)
	if not key then
		return
	end
	ns.db = ns.db or {}
	ns.db.homeCollapsed = ns.db.homeCollapsed or {}
	ns.db.homeCollapsed[key] = not IsSectionCollapsed(key)
	if ns.RefreshHomePanel then
		ns.RefreshHomePanel()
	end
end

--- Apply collapse state to a flat rows list: prefix each collapsible header with
--- the +/− glyph and a toggle onClick, and drop the body rows of a collapsed
--- section. Non-collapsible headers (no sectionKey) pass through unchanged, as do
--- the body rows of expanded sections. Returns a new list; the input is untouched.
local function ApplyCollapse(rows)
	if type(rows) ~= "table" then
		return rows
	end
	local out = {}
	local hiding = false
	for i = 1, #rows do
		local spec = rows[i]
		if spec.header then
			if spec.sectionKey then
				local collapsed = IsSectionCollapsed(spec.sectionKey)
				hiding = collapsed
				local key = spec.sectionKey
				out[#out + 1] = {
					header = true,
					text = (collapsed and "+ " or "− ") .. (spec.text or ""),
					color = spec.color,
					onClick = function()
						ToggleSectionCollapsed(key)
					end,
				}
			else
				hiding = false
				out[#out + 1] = spec
			end
		elseif not hiding then
			out[#out + 1] = spec
		end
	end
	return out
end

local function FormatNamePreview(labels)
	if type(labels) ~= "table" or #labels == 0 then
		return ""
	end
	if #labels <= MAX_NAME_PREVIEW then
		return table.concat(labels, ", ")
	end
	local out = {}
	for i = 1, MAX_NAME_PREVIEW do
		out[#out + 1] = labels[i]
	end
	return table.concat(out, ", ") .. (" (+%d)"):format(#labels - MAX_NAME_PREVIEW)
end

local function FormatResetDuration(seconds)
	seconds = tonumber(seconds)
	if not seconds or seconds <= 0 then
		return nil
	end
	local days = math.floor(seconds / 86400)
	local hours = math.floor((seconds % 86400) / 3600)
	local mins = math.floor((seconds % 3600) / 60)
	if days > 0 then
		return ("%dd %dh"):format(days, hours)
	end
	if hours > 0 then
		return ("%dh %dm"):format(hours, mins)
	end
	return ("%dm"):format(mins)
end

local function GetWeeklyResetText()
	if C_DateAndTime and C_DateAndTime.GetSecondsUntilWeeklyReset then
		local ok, secs = pcall(C_DateAndTime.GetSecondsUntilWeeklyReset)
		if ok then
			local dur = FormatResetDuration(secs)
			if dur then
				return ns:L("HOME_RESET_FMT"):format(dur)
			end
		end
	end
	return nil
end

--- Row spec: { header=bool, text=string, color={r,g,b}, onClick=fn|nil }
--- Layout block: { type="full", rows={...} } or { type="columns", left={...}, right={...} }
local function BuildLayout()
	MigrateCollapseDefaults() -- runs once; SavedVariables are loaded well before this
	local blocks = {}

	local function header(rows, text, key)
		rows[#rows + 1] = { header = true, text = text, color = COLOR_HEADER, sectionKey = key }
	end
	local function line(rows, text, color, onClick)
		rows[#rows + 1] = { text = text, color = color or COLOR_DIM, onClick = onClick }
	end
	local function navLine(rows, tabId, labelKey)
		line(rows, ns:L("HOME_OPEN_FMT"):format(ns:L(labelKey)), COLOR_LINK, function()
			if ns.SelectTab then
				ns.SelectTab(tabId)
			end
		end)
	end
	local function addFull(buildFn)
		local rows = {}
		buildFn(rows)
		blocks[#blocks + 1] = { type = "full", rows = rows }
	end
	local function addColumns(buildLeft, buildRight)
		local left, right = {}, {}
		buildLeft(left)
		buildRight(right)
		blocks[#blocks + 1] = { type = "columns", left = left, right = right }
	end

	-- Pack sections into two columns, always appending the next one to the shorter
	-- side. A collapsed section is a single header row, so an even number of them
	-- lands as a neat grid rather than a ragged L.
	local function addBalancedSections(sections)
		local left, right, lh, rh = {}, {}, 0, 0
		for _, s in ipairs(sections) do
			local rows = {}
			s.build(rows)
			if #rows > 0 then
				local weight = IsSectionCollapsed(s.key) and 1 or #rows
				if lh <= rh then
					for _, r in ipairs(rows) do
						left[#left + 1] = r
					end
					lh = lh + weight
				else
					for _, r in ipairs(rows) do
						right[#right + 1] = r
					end
					rh = rh + weight
				end
			end
		end
		if #left > 0 or #right > 0 then
			blocks[#blocks + 1] = { type = "columns", left = left, right = right }
		end
	end

	-- 🧩 WoW Forever (5 Nov 2026, Rob: "Ja, opruimen"): every block below is about Midnight (Great Vault, world boss,
	-- ritual sites, Void Assaults, delves, the solo switch …). His first Forever screenshot showed them all, empty or
	-- wrong. On Forever the page says honestly what this early version is, with a door to what works.
	-- 7 Nov 2026 (Rob: "dit scherm … visueel … dat mensen duidelijk kunnen zien, hey, deze is speciaal voor Forever", and
	-- /mh play "vind ik nergens terug") → a Forever start page: your trainer (what to learn now or next, with the trainer
	-- window and the arrow), the play tools (How you play, key block, your keys), then the early-test note.
	if ns.IS_FOREVER then
		local function button(rows, text, fn)
			if fn then
				rows[#rows + 1] = { button = true, text = text, onClick = fn }
			end
		end
		addFull(function(rows)
			header(rows, ns:L("HOME_FOREVER_TRAINER_HEADER"))
			local r = ns.ForeverTrainerCompute and ns.ForeverTrainerCompute(UnitLevel and UnitLevel("player") or 1)
			local function money(c)
				if C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString then
					local ok, s = pcall(C_CurrencyInfo.GetCoinTextureString, c)
					if ok and s then
						return s
					end
				end
				return tostring(c)
			end
			if r and #r.now > 0 then
				line(rows, ns:L("HOME_FOREVER_TRAINER_NOW_FMT"):format(#r.now, money(r.total)), COLOR_SOFT)
			elseif r and r.nextLevel then
				line(rows, ns:L("HOME_FOREVER_TRAINER_NEXT_FMT"):format(r.nextLevel, #r.next), COLOR_SOFT)
			elseif r then
				line(rows, ns:L("HOME_FOREVER_TRAINER_NONE"), COLOR_SOFT)
			end
			-- Rob, 7 Nov 2026: see your money here too, without opening your bags.
			if GetMoney then
				line(rows, ns:L("FTRAIN_MONEY") .. " " .. money(GetMoney()), COLOR_SOFT)
			end
			button(rows, ns:L("HOME_FOREVER_BTN_TRAINER"), ns.ShowForeverTrainer and function() ns.ShowForeverTrainer() end)
			if ns.ForeverTrainerNearestText then
				line(rows, ns.ForeverTrainerNearestText(), COLOR_DIM)
			end
			button(rows, ns:L("HOME_FOREVER_BTN_GO"), ns.ForeverTrainerGo and function() ns.ForeverTrainerGo() end)
			-- Rob, 8 Nov 2026: "maak een pagina in de MH om ze te vinden" (ForeverProfTrainers.lua).
			button(rows, ns:L("FPROF_TITLE"), ns.ShowForeverProfTrainers and function() ns.ShowForeverProfTrainers() end)
			-- 10 Nov 2026: weapons you could learn now (ForeverWeapons.lua). Said only when there is one.
			-- 12 Dec 2026 (Rob via Sparring 12-12, weapon skills for all classes): the same decision as "Do this now"
			-- (ns.ForeverWeaponsAdvice). Here it is also said when nothing fits your direction: this is the trainer block.
			local adv = ns.ForeverWeaponsAdvice and ns.ForeverWeaponsAdvice()
			if adv then
				line(rows, adv.head, adv.now and COLOR_SOFT or COLOR_DIM)
				if adv.sub then
					line(rows, adv.sub, COLOR_DIM)
				end
				button(rows, ns:L("FWEAP_TITLE"), ns.ShowForeverWeapons)
			end
			-- 9 Nov 2026: buttons that still cast an old rank (ForeverRanks.lua). Explained here, where the button is.
			local nRank = ns.ForeverRankCount and ns.ForeverRankCount() or 0
			if nRank > 0 then
				line(rows, (ns.ForeverRankSentence and ns.ForeverRankSentence()) or ns:LN("FRANK_HOME_FMT", nRank, nRank), COLOR_WARN)
				button(rows, ns:L("FRANK_HOME_BTN"), ns.ForeverRankFixAll)
			end
		end)
		-- 9 Nov 2026 (Rob: "ook de Forever versie heeft deze week ... Zoek dat maar uit" → "Ja, ik volg jouw adviezen"):
		-- resets, today's calendar, raid lockouts (ForeverWeek.lua).
		if ns.ForeverWeekRows then
			local okW, wRows = pcall(ns.ForeverWeekRows)
			if okW and type(wRows) == "table" and #wRows > 0 then
				local tone = { soft = COLOR_SOFT, dim = COLOR_DIM, warn = COLOR_WARN, good = COLOR_GOOD }
				addFull(function(rows)
					header(rows, ns:L("FWEEK_HEADER"), "fweek")
					for _, r in ipairs(wRows) do
						-- 19 Dec 2026: a row with onClick (Winter Veil) is a link here, like navLine.
						line(rows, r.text, r.onClick and COLOR_LINK or (tone[r.tone] or COLOR_SOFT), r.onClick)
					end
				end)
			end
		end
		addFull(function(rows)
			header(rows, ns:L("HOME_FOREVER_PLAY_HEADER"))
			button(rows, ns:L("HOME_FOREVER_BTN_HOWTO"), ns.ShowPlayCardWindow and function() ns.ShowPlayCardWindow() end)
			button(rows, ns:L("KEYBLOCK_TITLE"), ns.ShowKeyBlock and function() ns.ShowKeyBlock() end)
			button(rows, ns:L("KEYSHUB_TITLE"), ns.ShowKeysHub)
			-- 8 Nov 2026 (Rob: "Ik wil de kleurkaart"): only when MF Nameplates is loaded (NameplateColors.lua).
			if ns.NameplateColorsAvailable and ns.NameplateColorsAvailable() then
				button(rows, ns:L("NPCOL_BTN"), ns.ShowNameplateColors)
			end
		end)
		addFull(function(rows)
			header(rows, ns:L("HOME_FOREVER_HEADER"))
			line(rows, ns:L("HOME_FOREVER_BODY"), COLOR_SOFT)
		end)
		return blocks
	end

	local data = ns.ComputeAccountWeeklyChecklist and ns.ComputeAccountWeeklyChecklist() or nil

	-- 🔴 3 Oct 2026, Rob: "nog steeds een hele lange lijst, onoverzichtelijk" → option C of the
	-- review (scratchpad week\player.json + code.json): ~68 rows, about 1 in 6 a to-do. Reference
	-- blocks (mount wishlist, collectible mounts, raids, the daily tip) are built where they always
	-- were but PLACED at the bottom, in this fixed order, so the week's work comes first.
	local reference = {}
	local REFERENCE_ORDER = { "raids" }
	-- 21 Oct 2026 (Rob, looking at everything under the Great Vault: "hoort het eigenlijk wel allemaal bij deze week?" →
	-- option A). Only Ritual Sites and Void Assaults rotate weekly; the story campaign (once), rares (always), the mount
	-- wishlist, collectible mounts and the daily tip are reference. They sit together in ONE section at the bottom,
	-- "Also handy", folded by default: nothing is gone, the page is short.
	local EXTRAS_ORDER = { "campaign", "rares", "wishlist", "collectibles", "tip" }

	-- "I mostly play solo" (Rob, 21 Oct 2026: "solo-stand sterker en delves naar voren"). Hides group content (Mythic+,
	-- raids, world boss, group buffs, the dungeon weekly) and puts the delve block up front, open, with keys and Valeera.
	local solo = ns.IsHomeSoloMode()

	------------------------------------------------------------------ In the game now (GameNews.lua, 20 Oct 2026)
	-- FIRST on the page and drawn as a banner (Rob: "het moet er juist uit knallen"). Each note ends by itself;
	-- nothing current = no block at all (/mh news says why). No section key, so it cannot be collapsed away.
	if ns.GetGameNewsSteps then
		local okN, nSteps = pcall(ns.GetGameNewsSteps)
		if okN and type(nSteps) == "table" and #nSteps > 0 then
			addFull(function(rows)
				rows[#rows + 1] = { header = true, banner = true, text = ns:L("NEWS_HEADER"), color = { 1, 0.6, 0.15 } }
				for _, st in ipairs(nSteps) do
					local text = ns.GameNewsLineText and ns.GameNewsLineText(st) or st.text or ""
					rows[#rows + 1] = { banner = true, text = "  - " .. text, color = { 1, 1, 1 }, onClick = st.onClick }
					if st.more and st.open then
						rows[#rows + 1] = { banner = true, text = "     " .. st.more, color = { 0.85, 0.85, 0.85 } }
					end
				end
			end)
		end
	end

	------------------------------------------------------------------ MH 5.0: we are in WoW Forever too (7 Nov 2026)
	-- Rob: "zowel in de changelogs als op de website en de midnight versie duidelijk maken dat we dit hebben, kortom
	-- groots adverteren" → a banner card, until the player clicks it away (once per account).
	if not (ns.db and ns.db.foreverAnnounceSeen) then
		addFull(function(rows)
			rows[#rows + 1] = { header = true, banner = true, text = ns:L("HOME_FOREVER_AD_HEADER"), color = { 1, 0.82, 0 } }
			rows[#rows + 1] = { banner = true, text = ns:L("HOME_FOREVER_AD_BODY"), color = { 1, 1, 1 } }
			rows[#rows + 1] = { button = true, text = ns:L("HOME_FOREVER_AD_HIDE"), onClick = function()
				if ns.db then
					ns.db.foreverAnnounceSeen = true
				end
				if ns.RefreshHomePanel then
					ns.RefreshHomePanel()
				end
			end }
		end)
	end

	------------------------------------------------------------------ Solo switch (21 Oct 2026)
	-- The switch used to live only in Settings → Window, where nobody found it. Now it sits at the top of the page it
	-- changes, one click either way (players choose, never us).
	addFull(function(rows)
		line(rows, ns:L(solo and "HOME_SOLO_TOGGLE_ON" or "HOME_SOLO_TOGGLE_OFF"), solo and COLOR_PROG or COLOR_LINK,
			function()
				ns.SetHomeSoloMode(not solo)
			end)
	end)

	--- Solo headline: a Restored Coffer Key in the bag means the best thing to do is a Bountiful delve (the gear
	--- baby-steps card says the same). Never over a Great Vault that is ready: claiming rewards still comes first.
	local function SoloDelveHero()
		if not (C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo) then
			return nil
		end
		local okK, info = pcall(C_CurrencyInfo.GetCurrencyInfo, 3028) -- Restored Coffer Key (DelveHistory.lua)
		local keys = okK and type(info) == "table" and tonumber(info.quantity) or 0
		if keys < 1 then
			return nil
		end
		return {
			text = ns:L("HOME_SOLO_HERO_KEYS_FMT"):format(keys),
			btn = ns:L("HOME_SOLO_HERO_BTN"),
			onClick = function()
				if ns.SelectTab then
					ns.SelectTab("delves")
				end
			end,
		}
	end

	------------------------------------------------------------------ Next action (headline; never collapsible)
	-- The single question this addon exists to answer: "what should I do right now?"
	-- The reset routine already computes a priority-ordered, live, per-character list
	-- where every open step carries a route, so the headline is just its first entry
	-- this character may act on. No section key => it can never be collapsed away.
	if ns.GetNextWeeklyAction then
		addFull(function(rows)
			local ok, step, done, total, later = pcall(ns.GetNextWeeklyAction)
			if not ok then
				return
			end
			header(rows, ns:L("HOME_HERO_HEADER"))
			local vaultFirst = step and type(step.pin) == "table" and step.pin[4] == "HOME_ROUTINE_PIN_VAULT"
			local delveHero = solo and not vaultFirst and SoloDelveHero() or nil
			if delveHero then
				line(rows, delveHero.text, COLOR_WARN)
				rows[#rows + 1] = { button = true, text = delveHero.btn, onClick = delveHero.onClick }
			elseif step then
				line(rows, step.text or "", COLOR_WARN)
				if step.onClick then
					rows[#rows + 1] = {
						button = true,
						text = ns:L("HOME_HERO_GO_BTN"),
						onClick = step.onClick,
					}
				end
			elseif (later or 0) > 0 and (done or 0) >= (total or 0) then
				-- 🔴 "All done" would be a lie here, and it is the exact failure the
				-- gating change risks: nothing is actionable, so the headline falls
				-- through to the congratulation. Rob's level 69 has every stop in
				-- Silvermoon out of reach -- that is not an empty week, it is a week that
				-- has not started. Say which, and name the level, or the player is left
				-- reading "you're finished" over a list of things they have never done.
				line(rows, ns:L("HOME_HERO_NONE_YET_FMT"):format(ns.MidnightFloorLevel or 80),
					COLOR_SOFT)
			elseif (done or 0) >= (total or 0) then
				line(rows, ns:L("HOME_HERO_ALL_DONE"), COLOR_GOOD)
			else
				--- 🔴 "ALL CAUGHT UP" OVER AN UNFINISHED WEEK — caught on Rob's own screen,
				--- 9 Sep 2026. The headline read "You're all caught up this week. Nice." with
				--- "8 of 13 weekly things done" on the very next line, and five numbered open
				--- items under that.
				---
				--- 📌 THE CAUSE IS A MISSING TEST, NOT A WRONG NUMBER. `GetNextWeeklyAction`
				--- only nominates a hero step that is `open` — meaning there is somewhere to GO
				--- and pick something up. Five weeklies already sat in his quest log, so nothing
				--- was open, no hero was found, and the chain fell through to the congratulation
				--- without ever asking whether the week was actually finished. The function
				--- returned done=8 and total=13 the whole time; this branch just never looked.
				---
				--- ⚠️ THE NOTE ON THE BRANCH ABOVE ALREADY FOUND THIS SHAPE and closed it for one
				--- case: a levelling character whose stops are all out of reach. The same
				--- fall-through had a second door — everything picked up, nothing handed in —
				--- and that one stayed open. A guard written for the case you hit is worth
				--- re-reading whenever a new way to reach it turns up.
				---
				--- 📌 No hero step and no route here, because there is genuinely nowhere to walk
				--- to. The line says what is true and points at the list already underneath it.
				line(rows, ns:L("HOME_HERO_NOTHING_TO_FETCH_FMT"):format((total or 0) - (done or 0)),
					COLOR_WARN)
			end
			if (total or 0) > 0 then
				line(rows, ns:L("HOME_HERO_PROGRESS_FMT"):format(done or 0, total), COLOR_DIM)
			end
			-- ⚠️ Say the number out loud rather than letting the denominator quietly shrink.
			-- The tally now counts only what this character can do, which is right -- but a
			-- number that silently changed meaning is its own small lie, and a levelling
			-- player deserves to know the rest of the week exists and is waiting.
			if (later or 0) > 0 then
				line(rows, ns:L("HOME_HERO_PROGRESS_LATER_FMT"):format(later), COLOR_DIM)
			end
		end)
	end

	------------------------------------------------------------------ Onboarding (Phase 5; new players, dismissable)
	ns.db = ns.db or {}
	-- Two ways this block goes away: the player dismissed it, or we can PROVE they
	-- do not need it. The second is the whole of what ns.IsSeasonNewcomer supports
	-- -- it can establish "played endgame", never "is new" -- so a beginner roadmap
	-- stops being pushed at someone with a real Mythic+ score, and nobody is ever
	-- labelled a newcomer on a guess. See HasProvenSeasonExperience for why the
	-- observation is remembered rather than re-read each season.
	local proven = ns.HasProvenSeasonExperience and ns.HasProvenSeasonExperience()
	if not ns.db.onboardingDismissed and not proven then
		addFull(function(rows)
			header(rows, ns:L("HOME_ONBOARD_HEADER"))
			-- Point new players at the Start Here roadmap. The four "how to operate the
			-- addon" tips used to sit here; a newcomer needs a destination, not a manual,
			-- so they moved into the window walkthrough inside Start Here (F4.4).
			navLine(rows, "starthere", "TAB_START_HERE")
			if ns.StartUITour then
				rows[#rows + 1] = {
					button = true,
					text = ns:L("HOME_ONBOARD_TOUR_BTN"),
					onClick = function()
						ns.StartUITour()
					end,
				}
			end
			rows[#rows + 1] = {
				button = true,
				text = ns:L("HOME_ONBOARD_DISMISS"),
				onClick = function()
					ns.db = ns.db or {}
					ns.db.onboardingDismissed = true
					if ns.RefreshHomePanel then
						ns.RefreshHomePanel()
					end
				end,
			}
		end)
	end

	------------------------------------------------------------------ Nudges (Spec 15): dismissable cards
	if ns.GetActiveNudges then
		for _, def in ipairs(ns.GetActiveNudges()) do
			addFull(function(rows)
				header(rows, ns.NudgeTitle(def))
				line(rows, ns.NudgeBody(def), COLOR_SOFT)
				if def.action then
					rows[#rows + 1] = { button = true, text = ns:L(def.actionLabel), onClick = def.action }
				end
				rows[#rows + 1] = { button = true, text = ns:L("NUDGE_HIDE"), onClick = function()
					ns.DismissNudge(def.id)
				end }
			end)
		end
	end

	------------------------------------------------------------------ Season transition (S1 → S2, leads in Phase A)
	local seasonDismissed = ns.IsSeasonCardDismissed and ns.IsSeasonCardDismissed()
	if ns.GetSeasonTransitionSteps and not seasonDismissed then
		local okS, sSteps = pcall(ns.GetSeasonTransitionSteps)
		-- 3 Oct 2026: a card with every row ticked is not a to-do; it stays away until the
		-- phase gate brings a new item or phase (SeasonTransition.lua phaseGate).
		local allDone = okS and type(sSteps) == "table" and #sSteps > 0
		if allDone then
			for _, st in ipairs(sSteps) do
				if st.color ~= "good" then
					allDone = false
					break
				end
			end
		end
		if okS and type(sSteps) == "table" and #sSteps > 0 and not allDone then
			local colorMap = { good = COLOR_GOOD, warn = COLOR_WARN, soft = COLOR_SOFT, dim = COLOR_DIM, prog = COLOR_PROG }
			local phase = ns.GetSeasonPhase and ns.GetSeasonPhase() or "closing"
			local headerKey = (phase == "closing") and "ST_CLOSE_HEADER" or (phase == "season") and "ST_SEASON_HEADER"
				or "ST_PREP_HEADER"
			addFull(function(rows)
				header(rows, ns:L(headerKey))
				-- 🔴 THE SAME NUMBERING BUG AS THE ROUTINE LIST BELOW, in the block
					-- right next to it, and it survived the 3 Sep fix because only one of the
					-- two was ever looked at. Numbering by raw array index while finished rows
					-- render a tick makes the list count what it never numbers: Rob's level-68
					-- screen read "1. / ✓ / ✓ / 4." on 4 Sep. Number only what is still open.
				local shown = 0
					for _, st in ipairs(sSteps) do
					local prefix
					if st.color == "good" then
						prefix = ICON_DONE .. " "
					else
						shown = shown + 1
						prefix = ("%d. "):format(shown)
					end
					line(rows, prefix .. (st.text or ""), colorMap[st.color] or COLOR_DIM, st.onClick)
				end
				if ns.DismissSeasonCard then
					rows[#rows + 1] = {
						button = true,
						text = ns:L("ST_DISMISS"),
						onClick = function()
							ns.DismissSeasonCard()
						end,
					}
				end
			end)
		end
	end

	------------------------------------------------------------------ Mount wishlist (only what you starred)
	if ns.GetMountWishlistSteps then
		local okW, wSteps = pcall(ns.GetMountWishlistSteps)
		if okW and type(wSteps) == "table" and #wSteps > 0 then
			local colorMap = { good = COLOR_GOOD, warn = COLOR_WARN, soft = COLOR_SOFT, dim = COLOR_DIM, prog = COLOR_PROG }
			reference.wishlist = function()
				addFull(function(rows)
					header(rows, ns:L("MOUNTWISH_HEADER"))
					for _, st in ipairs(wSteps) do
						line(rows, st.text or "", colorMap[st.color] or COLOR_DIM, st.onClick)
					end
				end)
			end
		end
	end

	------------------------------------------------------------------ Group buffs (only when there's a real gap)
	-- Silent when solo, when the group is fully buffed, and when the game hides other
	-- players' auras (inside instances) — GetGroupBuffSteps returns nothing in all three,
	-- so this block simply doesn't draw rather than claiming anything.
	if ns.GetGroupBuffSteps and not solo then
		local okG, gSteps = pcall(ns.GetGroupBuffSteps)
		if okG and type(gSteps) == "table" and #gSteps > 0 then
			local colorMap = { good = COLOR_GOOD, warn = COLOR_WARN, soft = COLOR_SOFT, dim = COLOR_DIM, prog = COLOR_PROG }
			addFull(function(rows)
				header(rows, ns:L("GROUPBUFF_HEADER"))
				for _, st in ipairs(gSteps) do
					line(rows, st.text or "", colorMap[st.color] or COLOR_WARN)
				end
			end)
		end
	end

	------------------------------------------------------------------ Reset routine (ordered, current character)
	if ns.GetResetRoutineSteps then
		local okSteps, steps = pcall(ns.GetResetRoutineSteps)
		if okSteps and type(steps) == "table" and #steps > 0 then
			local colorMap = { good = COLOR_GOOD, warn = COLOR_WARN, soft = COLOR_SOFT, dim = COLOR_DIM, prog = COLOR_PROG }
			addFull(function(rows)
				header(rows, ns:L("HOME_ROUTINE_HEADER"))
				-- 🔴 TWO GROUPS, 3 Sep 2026. Rob's level-68 Paladin saw eleven numbered
				-- lines of which six were endgame, and the numbering ran 1,2,3,4,5,6,7,10,11
				-- because it used the raw array index while ticked rows showed a tick. So
				-- the list looked both unreachable AND miscounted.
				--
				-- 📌 Demoted, NOT hidden -- this is the line the whole design turns on. A
				-- levelling player who opens This Week to a near-empty panel concludes the
				-- addon is broken, not that it filtered correctly; and a hidden row is
				-- indistinguishable from a bug that nobody at max level can ever reproduce
				-- (CLAUDE.md: standing down on purpose and being broken look identical from
				-- outside). Seeing the endgame week laid out is also the thing this addon is
				-- actually for. So: still there, still readable, just no longer pretending
				-- to be your queue.
				local now, later = {}, {}
				for _, st in ipairs(steps) do
					if st.color == "dim" or st.heroEligible == false then
						later[#later + 1] = st
					else
						now[#now + 1] = st
					end
				end
				-- 3 Oct 2026 (Rob, option A): finished stops fold into ONE clickable line,
				-- "Done this week: N (click to show)". Folded, never silently hidden: the count
				-- stays on screen and one click brings the ticks back (remembered per account in
				-- ns.db.ui.homeShowDone). The headline tally "N of M" is untouched.
				local doneCount = 0
				for _, st in ipairs(now) do
					if st.color == "good" then
						doneCount = doneCount + 1
					end
				end
				local showDone = ns.db and ns.db.ui and ns.db.ui.homeShowDone == true
				local shown = 0
				for _, st in ipairs(now) do
					-- A tick for what is finished, the running number for what is not, so
					-- done-vs-todo is scannable and the list visibly shrinks as the week
					-- fills up. (Unicode ticks render as boxes in the WoW fonts.)
					if st.color == "good" then
						if showDone then
							line(rows, ICON_DONE .. " " .. (st.text or ""), colorMap.good, st.onClick)
						end
					else
						shown = shown + 1
						line(rows, ("%d. "):format(shown) .. (st.text or ""), colorMap[st.color] or COLOR_DIM, st.onClick)
					end
				end
				if doneCount > 0 then
					local key = showDone and "HOME_ROUTINE_DONE_SHOWN_FMT" or "HOME_ROUTINE_DONE_FOLDED_FMT"
					line(rows, ICON_DONE .. " " .. ns:L(key):format(doneCount), COLOR_GOOD, function()
						ns.db.ui = ns.db.ui or {}
						ns.db.ui.homeShowDone = (not showDone) or nil
						if ns.RefreshHomePanel then
							ns.RefreshHomePanel()
						end
					end)
				end
				if #later > 0 then
					-- 21 Oct 2026 (Rob on a level 24: twelve "available from level 90" lines filled half the page →
					-- option A): folded into one clickable line, like "Done this week". Still not hidden (see the note
					-- above): the count stays, one click shows them, remembered per account in ns.db.ui.homeShowLater.
					local showLater = ns.db and ns.db.ui and ns.db.ui.homeShowLater == true
					line(rows, ns:L(showLater and "HOME_ROUTINE_LATER_SHOWN_FMT" or "HOME_ROUTINE_LATER_FOLDED_FMT"):format(#later),
						COLOR_DIM, function()
							ns.db.ui = ns.db.ui or {}
							ns.db.ui.homeShowLater = (not showLater) or nil
							if ns.RefreshHomePanel then
								ns.RefreshHomePanel()
							end
						end)
					if showLater then
						for _, st in ipairs(later) do
							-- Deliberately unnumbered: a number reads as a queue position, and
							-- these are not in the queue. The click still works -- someone who
							-- wants to go look at what is coming should not be told no.
							line(rows, "- " .. (st.text or ""), COLOR_DIM, st.onClick)
						end
					end
				end
			-- ⚠️ Only offer the route when there is somewhere to route to. The button's own
				-- label names "vault, hub, station" -- all three in Silvermoon -- so on a
				-- character below 80 it advertised exactly the stops that had just been moved
				-- into "Later, as you level". Filtering the pins without filtering the button
				-- left the promise standing over an empty route.
				local openStops = ns.CountOpenResetPins and ns.CountOpenResetPins() or 1
				if ns.StartResetRoute and openStops > 0 then
					rows[#rows + 1] = {
						button = true,
						text = ns:L("HOME_ROUTINE_ROUTE_BTN"),
						onClick = function()
							ns.StartResetRoute()
						end,
					}
				end
				-- 5 Nov 2026 (idea B): "I have 20 minutes: what fits?" (TimePlan.lua). Always offered: with no runs yet the
				-- window says so itself, in the same place as the answer would be.
				if ns.ShowTimePlan then
					rows[#rows + 1] = {
						button = true,
						text = ns:L("TIMEPLAN_HOME_BTN"),
						onClick = function()
							ns.ShowTimePlan()
						end,
					}
				end

				--- 🔴 "Your week — do these in order" READS AS ALL OF IT, AND IT IS ABOUT HALF.
				--- MEASURED 9 Sep 2026 across ResetRoutine.lua and AccountWeeklyChecklist.lua:
				--- seven subjects live only here (Liadrin, Halduron, Aethas, Maella, the trainer
				--- weekly, Void Assaults, the world boss), seven only on the Account snapshot
				--- (Delver's Call, Catalyst charges, coffer keys, shards, the Omnium Folio,
				--- Manaflux), and three on both. Work this list to the bottom and you have done
				--- half a week while the screen says you are finished — which is exactly what
				--- Rob ran into.
				---
				--- 📌 The header is left alone. It is true about ORDER, which is the thing it
				--- was written for, and it is translated in seven packs; the falsehood is the
				--- implied scope, so the scope is what gets a sentence.
				line(rows, ns:L("HOME_ROUTINE_SCOPE_NOTE"), COLOR_DIM, function()
					if ns.SelectTab then
						ns.SelectTab("account")
					end
				end)
			end)
		end
	end

	------------------------------------------------------------------ Before Season 3 starts (30 Dec 2026)
	-- After the week's own work: nothing on it has a date (Blizzard gave none). Folds, and can be hidden for good.
	-- Which rows and why: SeasonTransition.lua GetSeason3Card, /mh season.
	if ns.GetSeason3Card then
		local ok3, s3 = pcall(ns.GetSeason3Card)
		if ok3 and s3.show then
			local function achRow(rows, r)
				local text = r.name
				if type(r.reward) == "string" and r.reward ~= "" then
					text = text .. " - " .. r.reward
				end
				line(rows, (r.done and (ICON_DONE .. " ") or "- ") .. text, r.done and COLOR_GOOD or COLOR_SOFT, function()
					if ns.OpenAchievementWindow then
						ns.OpenAchievementWindow(r.id)
					end
				end)
			end
			addFull(function(rows)
				header(rows, ns:L("S3CARD_HEADER_FMT"):format(s3.open), "season3")
				line(rows, ns:L("S3CARD_INTRO"), COLOR_DIM)
				for _, r in ipairs(s3.gone) do
					achRow(rows, r)
				end
				if #s3.rare > 0 then
					line(rows, ns:L("S3CARD_RARE"), COLOR_DIM)
					for _, r in ipairs(s3.rare) do
						achRow(rows, r)
					end
				end
				line(rows, ns:L("S3CARD_PREY"), COLOR_DIM)
				if not solo then
					line(rows, ns:L("S3CARD_TELEPORT"), COLOR_DIM)
				end
				rows[#rows + 1] = { button = true, text = ns:L("ST_DISMISS"), onClick = ns.DismissSeason3Card }
			end)
		end
	end

	-- Solo: the delve block comes right after "Your week". Its builder is defined further down, so keep the slot now
	-- and fill it there.
	local choresSlot
	if solo then
		blocks[#blocks + 1] = { type = "full", rows = {} }
		choresSlot = #blocks
	end

	------------------------------------------------------------------ Professions — what is waiting
	if ns.GetProfessionNextSteps then
		local okPr, prSteps = pcall(ns.GetProfessionNextSteps)
		if okPr and type(prSteps) == "table" and #prSteps > 0 then
			local colorMap = { good = COLOR_GOOD, warn = COLOR_WARN, soft = COLOR_SOFT, dim = COLOR_DIM, prog = COLOR_PROG }
			-- 3 Oct 2026: the trainer weekly is already a numbered stop in "Your week" (same
			-- quests, ResetRoutine.lua), so here only what lives nowhere else: unspent
			-- Knowledge. The profession side panel still shows the weekly (kind is only a tag).
			local own = {}
			for _, st in ipairs(prSteps) do
				if st.kind ~= "weekly" then
					own[#own + 1] = st
				end
			end
			if #own > 0 then
				addFull(function(rows)
					header(rows, ns:L("PROFNEXT_PANEL_TITLE"))
					for _, st in ipairs(own) do
						line(rows, st.text or "", colorMap[st.color] or COLOR_DIM, st.onClick)
					end
				end)
			end
		end
	end

	------------------------------------------------------------------ Codex tip of the day
	-- Deliberately headerless and LAST (3 Oct 2026: placed via `reference`): it is a nudge
	-- toward reading, not a chore, and it must never push the week's work down the page.
	if ns.GetDailyTipSteps then
		local okT, tSteps = pcall(ns.GetDailyTipSteps)
		if okT and type(tSteps) == "table" and #tSteps > 0 then
			local colorMap = { good = COLOR_GOOD, warn = COLOR_WARN, soft = COLOR_SOFT, dim = COLOR_DIM, prog = COLOR_PROG }
			reference.tip = function()
				addFull(function(rows)
					for _, st in ipairs(tSteps) do
						line(rows, st.text or "", colorMap[st.color] or COLOR_DIM, st.onClick)
					end
				end)
			end
		end
	end

	------------------------------------------------------------------ Great Vault — Mythic+ gain (Spec 20)
	-- Solo mode hides the group blocks (Mythic+ here, Raids below) and says so in their place,
	-- so a hidden block never looks like a missing one.
	if solo then
		addFull(function(rows)
			line(rows, ns:L("HOME_SOLO_HIDDEN_NOTE"), COLOR_DIM)
		end)
	end
	if ns.GetMythicGainSteps and not solo then
		local okM, mSteps = pcall(ns.GetMythicGainSteps)
		if okM and type(mSteps) == "table" and #mSteps > 0 then
			local colorMap = { good = COLOR_GOOD, warn = COLOR_WARN, soft = COLOR_SOFT, dim = COLOR_DIM, prog = COLOR_PROG }
			addFull(function(rows)
				header(rows, ns:L("HOME_MPLUS_HEADER"))
				for _, st in ipairs(mSteps) do
					line(rows, st.text or "", colorMap[st.color] or COLOR_DIM, st.onClick)
				end
			end)
		end
	end

	------------------------------------------------------------------ Vault | World Boss (solo: Vault alone)
	-- A world boss is group content: in solo mode the Vault gets the full width and the second builder is unused.
	local placeVaultRow = addColumns
	if solo then
		placeVaultRow = function(buildVault)
			addFull(buildVault)
		end
	end
	placeVaultRow(
		function(rows)
			header(rows, ns:L("HOME_SECTION_VAULT"), "vault")
			if data and data.charCount and data.charCount > 0 then
				if #data.vaultReady > 0 then
					line(
						rows,
						ns:L("ACCOUNT_WEEKLY_VAULT_READY_FMT"):format(#data.vaultReady, FormatNamePreview(data.vaultReady)),
						COLOR_WARN
					)
				else
					line(rows, ns:L("ACCOUNT_WEEKLY_VAULT_NONE"), COLOR_GOOD)
				end
				if #data.vaultLikely > 0 then
					line(
						rows,
						ns:L("ACCOUNT_WEEKLY_VAULT_LIKELY_FMT"):format(#data.vaultLikely, FormatNamePreview(data.vaultLikely)),
						COLOR_SOFT
					)
				end
			else
				line(rows, ns:L("ACCOUNT_WEEKLY_NO_SNAPSHOTS"), COLOR_DIM)
			end
			navLine(rows, "delves", "TAB_DELVES")
		end,
		function(rows)
			header(rows, ns:L("HOME_SECTION_WORLDBOSS"), "worldboss")
			if ns.GetActiveWorldBoss then
				local boss = ns.GetActiveWorldBoss()
				if boss then
					local name = boss.labelKey and ns:L(boss.labelKey) or boss.name or "?"
					line(rows, ns:L("HOME_WB_ACTIVE_FMT"):format(name), COLOR_DIM)
					local warbandDone = ns.IsWorldBossKilled and ns.IsWorldBossKilled(boss)
					if warbandDone then
						local who = ns.GetWorldBossWarbandCompleter and ns.GetWorldBossWarbandCompleter()
						if type(who) == "string" and who ~= "" then
							line(rows, ns:L("HOME_WB_WARBAND_DONE_BY_FMT"):format(who), COLOR_GOOD)
						else
							line(rows, ns:L("HOME_WB_WARBAND_DONE"), COLOR_GOOD)
						end
					else
						line(rows, ns:L("HOME_WB_WARBAND_TODO"), COLOR_WARN)
					end
					if ns.IsWorldBossDoneOnThisCharacter and ns.IsWorldBossDoneOnThisCharacter(boss) then
						line(rows, ns:L("HOME_WB_CHAR_DONE"), COLOR_GOOD)
					else
						line(rows, ns:L("HOME_WB_CHAR_TODO"), COLOR_SOFT)
					end
					-- Red route button — only when the boss entry has verified
					-- coordinates (RouteToWorldBoss refuses without them).
					if ns.RouteToWorldBoss and boss.mapID and boss.x and boss.y then
						rows[#rows + 1] = {
							button = true,
							text = ns:L("HOME_WB_ROUTE_BTN_FMT"):format(name),
							onClick = function()
								ns.RouteToWorldBoss(boss)
							end,
						}
					end
				else
					line(rows, ns:L("HOME_WB_UNKNOWN"), COLOR_DIM)
				end
			else
				line(rows, ns:L("HOME_WB_UNKNOWN"), COLOR_DIM)
			end
		end
	)

	------------------------------------------------------------------ Raids (Raid Coach discovery)
	-- The Raid Coach has existed since 15 jun but only lived behind /mh bosswin, the
	-- Tools launchpad and NavSearch — nobody found it (Rob had forgotten it himself).
	-- Surface it here, where the weekly content already lives.
	if ns.GetRaidCoachSummary and not solo then
		reference.raids = function()
			addFull(function(rows)
				local okSummary, names, bossCount = pcall(ns.GetRaidCoachSummary)
				if okSummary and type(names) == "table" and #names > 0 then
					header(rows, ns:L("HOME_SECTION_RAIDS"), "raids")
					line(rows, ns:L("HOME_RAIDS_LIST_FMT"):format(#names, bossCount or 0, table.concat(names, ", ")), COLOR_DIM)
					line(rows, ns:L("HOME_RAIDS_AUTOOPEN"), COLOR_SOFT)
					navLine(rows, "raids", "TAB_RAIDS")
				end
			end)
		end
	end

	------------------------------------------------------------------ Quest-chain lead-ins (Ula'tek, Vaults of Atal'Utek)
	-- Each appears only while the live quest API confirms that chain is real and
	-- unfinished (Modules/CampaignLeadIn.lua) — a wrong quest ID shows nothing rather
	-- than a phantom. Every campaign brings its own heading and wording, because "New:
	-- Curse of Ula'tek" is not a heading the Vaults can borrow.
	-- 2 Dec 2026 (Rob via Sparring: "doe die tijdelijke campagne maar naar boven toe"): the campaign of the live patch
	-- (CampaignLeadIn `current`) is built ABOVE "Also handy" by reference.campaignNow; the others stay inside it.
	local function buildCampaigns(wantCurrent) return function() addFull(function(rows)
		if not ns.GetCampaignLeadInStates then
			return
		end
		for _, c in ipairs(ns.GetCampaignLeadInStates()) do
			if (c.current and true or false) == wantCurrent then
			-- Own collapse key per chain, so folding one away does not fold the other.
			-- Ula'tek keeps the historical "campaign" key so nobody's saved collapse
			-- state silently flips back to expanded.
			local sectionKey = (c.key == "ulatek_leadin") and "campaign" or ("campaign_" .. tostring(c.key))
			header(rows, ns:L(c.headerKey or "HOME_SECTION_CAMPAIGN"), sectionKey)
			local msgKey = (c.status == "inprogress")
				and (c.inprogressKey or "HOME_CAMPAIGN_INPROGRESS")
				or (c.availableKey or "HOME_CAMPAIGN_AVAILABLE")
			line(rows, ns:L(msgKey), COLOR_SOFT)
			-- 2 Dec 2026 (Rob: "zet hem aan de teller bij"): only for the live patch's campaign, whose chain is the whole
			-- questline (COREWAY: QuestLine 6210, 14 quests). The older chains list milestones, so a count would mislead.
			if c.current and c.total and c.total > 0 then
				line(rows, ns:L("HOME_CAMPAIGN_PROGRESS_FMT"):format(c.doneCount or 0, c.total), COLOR_DIM)
			end
			-- What you need before this is even startable. Only set while the chain is
			-- untouched; see CampaignLeadIn for why the block can reach someone who is
			-- nowhere near eligible.
			if c.gateKey then
				line(rows, ns:L(c.gateKey), COLOR_DIM)
			end
			for _, r in ipairs(c.rewards or {}) do
				if r.nameKey then
					line(rows, ns:L("HOME_CAMPAIGN_REWARD_FMT"):format(ns:L(r.nameKey)), COLOR_DIM)
				end
			end
			-- No button when the chain has no measured start and you are not on it yet:
			-- a route to a guessed entrance is worse than no route. See CampaignLeadIn.
			if ns.RouteCampaignLeadIn and c.canRoute then
				local key = c.key
				rows[#rows + 1] = {
					button = true,
					text = ns:L(c.routeBtnKey or "HOME_CAMPAIGN_ROUTE_BTN"),
					onClick = function()
						ns.RouteCampaignLeadIn(key)
					end,
				}
			end
			end
		end
	end) end end
	reference.campaign = buildCampaigns(false)
	reference.campaignNow = buildCampaigns(true)

	------------------------------------------------------------------ Collectible mounts (summary → own tab)
	-- The full list lives on its own "Collectible mounts" tab (Modules/MountsPanel.lua);
	-- Home only shows how many are in progress plus a link, so it never grows long again.
	reference.collectibles = function()
		addFull(function(rows)
			if ns.GetWeeklyMountProgress then
				local mounts = ns.GetWeeklyMountProgress()
				if mounts and #mounts > 0 then
					header(rows, ns:L("HOME_SECTION_COLLECTIBLES"), "collectibles")
					line(rows, ns:L("HOME_COLLECTIBLES_SUMMARY_FMT"):format(#mounts), COLOR_SOFT)
					navLine(rows, "mounts", "TAB_MOUNTS")
				end
			end
		end)
	end

	------------------------------------------------------------------ Weekly chores (full width)
	local function buildChores(rows)
		header(rows, ns:L("HOME_SECTION_CHORES"), "chores")
		if data and data.charCount and data.charCount > 0 then
			local any = false
			-- 3 Oct 2026: no "SMC weekly checklist" line here any more. Those are the quest
			-- givers, and "Your week" already lists each one by name with its state.
			local dc = data.delverCurrent
			if dc and (tonumber(dc.total) or 0) > 0 then
				any = true
				local completed = tonumber(dc.completed) or 0
				local total = tonumber(dc.total) or 0
				local banked = tonumber(dc.banked) or 0
				local text = ns:L("ACCOUNT_WEEKLY_DELVER_FMT"):format(completed, total)
				if banked > 0 then
					text = text .. ns:L("ACCOUNT_WEEKLY_DELVER_BANKED_SUFFIX"):format(banked)
				end
				local dcColor = COLOR_SOFT
				if completed >= total then
					dcColor = COLOR_GOOD
				elseif banked > 0 then
					dcColor = COLOR_WARN
				end
				line(rows, text, dcColor, function()
					if ns.SelectTab then
						ns.SelectTab("account")
					end
				end)
			end
			-- 🔴 3 Oct 2026 (Rob: "alt-regels mogen weg"): This Week is THIS character's week. Every
			-- alt and account-wide line (Delver's Call banked on alts, Gilded/Trove/Special
			-- Assignment alts, coffer keys, shards, Dundun, stale snapshots) lives on the Account
			-- snapshot, which already showed all of them (AccountWeeklyChecklist.lua). One link
			-- below the block leads there, and HOME_ROUTINE_SCOPE_NOTE ("your other characters'
			-- … are in the Account snapshot") is finally true.
			local gs = data.gildedCurrent
			if gs and (tonumber(gs.max) or 0) > 0 then
				any = true
				local progress = tonumber(gs.progress) or 0
				local max = tonumber(gs.max) or 4
				local gsColor = COLOR_SOFT
				local gsText = ns:L("ACCOUNT_WEEKLY_GILDED_FMT"):format(progress, max)
				if ns.ShouldShowDelveWeeklyUnderlevel and ns.ShouldShowDelveWeeklyUnderlevel("gilded", gs) then
					gsText = ns:L("ACCOUNT_WEEKLY_GILDED_UNDERLEVEL_FMT"):format(ns.GetDelveCapLevel())
					gsColor = COLOR_DIM
				elseif progress >= max then
					gsColor = COLOR_GOOD
				end
				line(rows, gsText, gsColor, function()
					if ns.SelectTab then
						ns.SelectTab("account")
					end
				end)
			end
			local trove = data.troveCurrent
			if trove then
				any = true
				local text = ns:L("ACCOUNT_WEEKLY_TROVE_AVAILABLE")
				local troveColor = COLOR_SOFT
				if ns.ShouldShowDelveWeeklyUnderlevel and ns.ShouldShowDelveWeeklyUnderlevel("trove", trove) then
					text = ns:L("ACCOUNT_WEEKLY_TROVE_UNDERLEVEL_FMT"):format(ns.GetDelveCapLevel())
					troveColor = COLOR_DIM
				elseif trove.status == "done" or trove.status == "active" then
					text = trove.status == "active" and ns:L("ACCOUNT_WEEKLY_TROVE_ACTIVE") or ns:L("ACCOUNT_WEEKLY_TROVE_DONE")
					troveColor = COLOR_GOOD
				elseif trove.status == "looted" then
					text = ns:L("ACCOUNT_WEEKLY_TROVE_LOOTED")
					troveColor = COLOR_WARN
				end
				line(rows, text, troveColor, function()
					if ns.SelectTab then
						ns.SelectTab("account")
					end
				end)
			end
			local sa = data.saCurrent
			if sa and (tonumber(sa.max) or 0) > 0 then
				any = true
				local completed = tonumber(sa.completed) or 0
				local max = tonumber(sa.max) or 3
				local active = tonumber(sa.active) or 0
				local text = ns:L("ACCOUNT_WEEKLY_SA_FMT"):format(completed, max)
				if active > 0 then
					text = text .. ns:L("ACCOUNT_WEEKLY_SA_ACTIVE_SUFFIX"):format(active)
				end
				local saColor = COLOR_SOFT
				if ns.ShouldShowDelveWeeklyUnderlevel and ns.ShouldShowDelveWeeklyUnderlevel("sa", sa) then
					text = ns:L("ACCOUNT_WEEKLY_SA_UNDERLEVEL_FMT"):format(ns.GetDelveCapLevel())
					saColor = COLOR_DIM
				elseif completed >= max or active > 0 then
					saColor = COLOR_GOOD
				end
				line(rows, text, saColor, function()
					if ns.SelectTab then
						ns.SelectTab("account")
					end
				end)
			end
			-- (No "all characters up to date" fallback any more: that line was about alts.
			-- With no current-character line the block is just its link to the snapshot.)
		else
			line(rows, ns:L("ACCOUNT_WEEKLY_NO_SNAPSHOTS"), COLOR_DIM)
		end
		-- Solo (21 Oct 2026): what a delver needs every week, on the page itself — keys + shards, and Valeera.
		if solo then
			if C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo then
				local okK, k = pcall(C_CurrencyInfo.GetCurrencyInfo, 3028) -- Restored Coffer Key
				local okS, s = pcall(C_CurrencyInfo.GetCurrencyInfo, 3310) -- Coffer Key Shards
				local keys = okK and type(k) == "table" and tonumber(k.quantity) or nil
				local shards = okS and type(s) == "table" and tonumber(s.quantity) or nil
				if keys or shards then
					line(rows, ns:L("HOME_SOLO_KEYS_FMT"):format(keys or 0, shards or 0),
						(keys or 0) > 0 and COLOR_WARN or COLOR_SOFT)
				end
			end
			local v = ns.GetValeeraStanding and ns.GetValeeraStanding()
			if v then
				line(rows, ns:L("HOME_SOLO_VALEERA_FMT"):format(tostring(v.level or "?")), COLOR_SOFT, function()
					if ns.ToggleValeeraPopup then
						ns.ToggleValeeraPopup()
					end
				end)
			end
			navLine(rows, "delves", "TAB_DELVES")
		end
		navLine(rows, "account", "TAB_ACCOUNT_SNAPSHOT")
	end

	------------------------------------------------------------------ Browse sections (balanced grid)
	local function buildRares(rows)
		header(rows, ns:L("HOME_SECTION_RARES"), "rares")
		line(rows, ns:L("HOME_RARES_HINT"), COLOR_DIM)
		navLine(rows, "rares", "TAB_RARES")
	end

	local function buildRitual(rows)
		header(rows, ns:L("HOME_SECTION_RITUAL"), "ritual")
		local activeSite = ns.GetActiveRitualSite and ns.GetActiveRitualSite() or nil
		if activeSite then
			local zone = ns.RitualSiteZoneName and ns.RitualSiteZoneName(activeSite) or nil
			local label = zone and (activeSite.name .. " — " .. zone) or activeSite.name
			line(rows, ns:L("HOME_RITUAL_ACTIVE_FMT"):format(label), COLOR_SOFT)
			-- Route straight to the active site's obelisk (verified coords), so
			-- the arrow starts without opening the World tab (Rob, 9 jul).
			if ns.RouteRitualSite and activeSite.mapID and activeSite.x and activeSite.y then
				rows[#rows + 1] = {
					button = true,
					text = ns:L("HOME_RITUAL_ROUTE_BTN_FMT"):format(activeSite.name),
					onClick = function()
						ns.RouteRitualSite(activeSite)
					end,
				}
			end
		else
			line(rows, ns:L("HOME_RITUAL_UNKNOWN"), COLOR_DIM)
		end
		-- 3 Oct 2026: the "Weekly: done / not yet" line is gone — the Ritual weekly is a stop in
		-- "Your week" with the better answer (e.g. "finish the intro first"). Same for Void.
		local renownText = ns.GetRitualRenownText and ns.GetRitualRenownText() or nil
		if renownText and renownText ~= "" then
			line(rows, ns:L("HOME_RITUAL_RENOWN_FMT"):format(renownText), COLOR_DIM)
		end
		navLine(rows, "world", "TAB_WORLD")
	end

	local function buildVoid(rows)
		header(rows, ns:L("HOME_SECTION_VOID"), "void")
		local voidZone = ns.GetActiveVoidAssaultZoneName and ns.GetActiveVoidAssaultZoneName() or nil
		if voidZone then
			line(rows, ns:L("HOME_VOID_ACTIVE_FMT"):format(voidZone), COLOR_SOFT)
			-- The assault has no single waypoint (strikes are marked one by one),
			-- so we route to the shared staging hub — honest about the target.
			if ns.RouteVoidHub then
				rows[#rows + 1] = {
					button = true,
					text = ns:L("HOME_VOID_HUB_BTN"),
					onClick = function()
						ns.RouteVoidHub()
					end,
				}
			end
		else
			line(rows, ns:L("HOME_VOID_UNKNOWN"), COLOR_DIM)
		end
		navLine(rows, "world", "TAB_WORLD")
	end

	-- Collapsed, each of these is one header row, so packing them into two balanced
	-- columns gives a tidy grid instead of a ragged L (Rob, 10 jul). Weekly chores
	-- keeps a full-width row when EXPANDED.
	local browse = {}
	if choresSlot then
		-- Solo: up front, in the slot kept after "Your week".
		local rows = {}
		buildChores(rows)
		blocks[choresSlot].rows = rows
	elseif IsSectionCollapsed("chores") then
		browse[#browse + 1] = { key = "chores", build = buildChores }
	else
		addFull(buildChores)
	end
	browse[#browse + 1] = { key = "ritual", build = buildRitual }
	browse[#browse + 1] = { key = "void", build = buildVoid }
	addBalancedSections(browse)
	reference.rares = function()
		addFull(buildRares)
	end

	-- Reference last, in a fixed order (see `reference` at the top): raids, then "Also handy".
	for _, key in ipairs(REFERENCE_ORDER) do
		local build = reference[key]
		if build then
			build()
		end
	end
	-- The live patch's campaign, open, just above "Also handy" (gone by itself once the chain is done).
	reference.campaignNow()
	-- "Also handy": one header that folds the whole group. Folded, the blocks are not built at all — a header in its
	-- own block can only hide rows of that block (ApplyCollapse), not the blocks after it.
	addFull(function(rows)
		header(rows, ns:L("HOME_SECTION_EXTRAS"), "extras")
	end)
	if not IsSectionCollapsed("extras") then
		for _, key in ipairs(EXTRAS_ORDER) do
			local build = reference[key]
			if build then
				build()
			end
		end
	end

	-- 8 Nov 2026 (Rob: "zien we in midnight helper ook duidelijk dat we een andere versie ook hebben?" → "Ja, bouw
	-- maar"): once the 5.0 banner is clicked away, nothing in Midnight said Forever existed any more. One small grey
	-- line at the very bottom, always there; a click brings the banner (with the install steps) back.
	if ns.db and ns.db.foreverAnnounceSeen then
		addFull(function(rows)
			line(rows, ns:L("HOME_FOREVER_ALSO"), COLOR_DIM, function()
				ns.db.foreverAnnounceSeen = nil
				if ns.RefreshHomePanel then
					ns.RefreshHomePanel()
				end
			end)
		end)
	end

	return blocks
end

local function AcquireRow(index)
	local rows = ui.rows
	local row = rows[index]
	if row then
		return row
	end

	row = CreateFrame("Button", nil, ui.child)
	row:SetHeight(LINE_H)

	local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	fs:SetPoint("LEFT", row, "LEFT", 0, 0)
	fs:SetPoint("RIGHT", row, "RIGHT", 0, 0)
	fs:SetJustifyH("LEFT")
	fs:SetWordWrap(true)
	row.fs = fs

	-- Banner look for "In the game now" (Rob, 20 Oct 2026: "dat valt helemaal niet op, het moet er juist uit
	-- knallen"): a tinted background and an accent bar, hidden on every other row.
	local bg = row:CreateTexture(nil, "BACKGROUND")
	bg:SetPoint("TOPLEFT", row, "TOPLEFT", -6, 1)
	bg:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", 0, -1)
	bg:SetColorTexture(0.95, 0.45, 0.05, 0.28)
	bg:Hide()
	row.bannerBg = bg
	local bar = row:CreateTexture(nil, "ARTWORK")
	bar:SetPoint("TOPLEFT", row, "TOPLEFT", -6, 1)
	bar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", -6, -1)
	bar:SetWidth(4)
	bar:SetColorTexture(1, 0.55, 0.1, 1)
	bar:Hide()
	row.bannerBar = bar

	rows[index] = row
	return row
end

-- Real (red) UIPanel buttons get their own pool — the text rows are plain
-- Buttons without a template, and templates can't be added after creation.
local function AcquireButton(index)
	local btns = ui.btns
	local btn = btns[index]
	if btn then
		return btn
	end
	btn = CreateFrame("Button", nil, ui.child, "UIPanelButtonTemplate")
	btn:SetHeight(BTN_H)
	btns[index] = btn
	return btn
end

local function ApplyRowSpec(row, spec)
	local s = (ns.GetContentFontScale and ns.GetContentFontScale()) or 1
	local c = spec.color or COLOR_DIM
	if spec.header and spec.banner then
		row.fs:SetFontObject(ns.MHScalableFont("GameFontNormalLarge"))
	elseif spec.header then
		row.fs:SetFontObject(ns.MHScalableFont("GameFontNormal"))
	elseif spec.banner then
		row.fs:SetFontObject(ns.MHScalableFont("GameFontHighlight"))
	else
		row.fs:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	end
	if row.bannerBg then
		row.bannerBg:SetShown(spec.banner == true)
		row.bannerBar:SetShown(spec.banner == true)
	end
	row.fs:SetText(spec.text or "")
	row.fs:SetTextColor(c[1], c[2], c[3])
	-- Rijhoogte volgt de (geschaalde, mogelijk afgebroken) tekst; de vaste vloer
	-- houdt de look bij 100% identiek aan voorheen.
	local base = (spec.header and HEADER_H or LINE_H) * s
	local textH = (row.fs.GetStringHeight and row.fs:GetStringHeight()) or 0
	row:SetHeight(math.max(base, textH + 2))

	row._mhClick = spec.onClick
	if spec.onClick then
		row:EnableMouse(true)
		row:SetScript("OnClick", function(self)
			if self._mhClick then
				self._mhClick()
			end
		end)
		row:SetScript("OnEnter", function(self)
			self.fs:SetTextColor(1, 1, 1)
		end)
		row:SetScript("OnLeave", function(self)
			local cc = self._mhColor or COLOR_DIM
			self.fs:SetTextColor(cc[1], cc[2], cc[3])
		end)
		row._mhColor = c
	else
		row:EnableMouse(false)
		row:SetScript("OnClick", nil)
		row:SetScript("OnEnter", nil)
		row:SetScript("OnLeave", nil)
	end
end

local function RowStep(spec)
	return spec.header and HEADER_H or LINE_H
end

local function LayoutColumnRow(row, spec, blockY, colY, column, colWidth)
	local xOff = (column == "right") and (colWidth + COL_GAP) or 0
	local indent = spec.header and 0 or 0
	row:ClearAllPoints()
	row:SetPoint("TOPLEFT", ui.child, "TOPLEFT", xOff + indent, -(blockY + colY))
	row:SetWidth(colWidth - indent)
	ApplyRowSpec(row, spec)
end

local function LayoutFullRow(row, spec, y)
	row:ClearAllPoints()
	local indent = spec.header and 0 or 0
	row:SetPoint("TOPLEFT", ui.child, "TOPLEFT", indent, -y)
	-- Vaste breedte (geen TOPRIGHT-anker) zodat GetStringHeight in ApplyRowSpec
	-- meteen de afgebroken hoogte kent.
	row:SetWidth(math.max((ui.child:GetWidth() or 400) - indent, 1))
	ApplyRowSpec(row, spec)
end

local function LayoutColumnSpecs(specs, blockY, column, colWidth)
	local colY = 0
	local rowIndex = ui._layoutRowIndex
	for i = 1, #specs do
		local spec = specs[i]
		if spec.header and colY > 0 then
			colY = colY + SECTION_GAP
		end
		if spec.button then
			local btn = AcquireButton(ui._layoutBtnIndex)
			ui._layoutBtnIndex = ui._layoutBtnIndex + 1
			local xOff = (column == "right") and (colWidth + COL_GAP) or 0
			colY = colY + 4
			btn:ClearAllPoints()
			btn:SetPoint("TOPLEFT", ui.child, "TOPLEFT", xOff, -(blockY + colY))
			btn:SetText(spec.text or "")
			local tw = (btn.GetTextWidth and btn:GetTextWidth() or 160) + 28
			btn:SetWidth(math.min(math.max(tw, 110), colWidth))
			btn:SetScript("OnClick", spec.onClick)
			btn:Show()
			colY = colY + BTN_H
		else
			local row = AcquireRow(rowIndex)
			LayoutColumnRow(row, spec, blockY, colY, column, colWidth)
			row:Show()
			colY = colY + row:GetHeight()
			rowIndex = rowIndex + 1
		end
	end
	ui._layoutRowIndex = rowIndex
	return colY
end

-- "I mostly play solo" (Settings → Window). Off by default; stored per account in ns.db.ui.
function ns.IsHomeSoloMode()
	return ns.db and ns.db.ui and ns.db.ui.homeSolo == true or false
end

function ns.SetHomeSoloMode(v)
	ns.db = ns.db or {}
	ns.db.ui = ns.db.ui or {} -- the This Week switch can be the first thing to write here (21 Oct 2026)
	ns.db.ui.homeSolo = v and true or nil
	ns.RefreshHomePanel()
end

function ns.RefreshHomePanel()
	if not ui or not ui.child then
		return
	end

	local resetText = GetWeeklyResetText()
	if ui.subtitle then
		if ns.IS_FOREVER then
			-- Forever: the weekly reset means nothing here; the character does (7 Nov 2026).
			local cls = UnitClass and UnitClass("player") or ""
			ui.subtitle:SetText(ns:L("HOME_FOREVER_CHAR_FMT"):format(UnitLevel and UnitLevel("player") or 1, cls or ""))
		else
			ui.subtitle:SetText(resetText or ns:L("HOME_RESET_UNKNOWN"))
		end
	end

	local childW = ui.child:GetWidth() or 400
	local colWidth = math.max(80, math.floor((childW - COL_GAP) / 2))
	local blocks = BuildLayout()
	local y = 0
	local rowIndex = 1
	ui._layoutBtnIndex = 1

	for b = 1, #blocks do
		local block = blocks[b]
		if b > 1 then
			y = y + SECTION_GAP
		end

		if block.type == "full" then
			local rows = ApplyCollapse(block.rows)
			for i = 1, #rows do
				local spec = rows[i]
				if spec.header and i > 1 then
					y = y + SECTION_GAP
				end
				if spec.button then
					y = y + 4
					local btn = AcquireButton(ui._layoutBtnIndex)
					ui._layoutBtnIndex = ui._layoutBtnIndex + 1
					btn:ClearAllPoints()
					btn:SetPoint("TOPLEFT", ui.child, "TOPLEFT", 0, -y)
					btn:SetText(spec.text or "")
					local tw = (btn.GetTextWidth and btn:GetTextWidth() or 200) + 28
					btn:SetWidth(math.min(math.max(tw, 120), childW))
					btn:SetScript("OnClick", spec.onClick)
					btn:Show()
					y = y + BTN_H
				else
					local row = AcquireRow(rowIndex)
					LayoutFullRow(row, spec, y)
					row:Show()
					y = y + row:GetHeight()
					rowIndex = rowIndex + 1
				end
			end
		elseif block.type == "columns" then
			ui._layoutRowIndex = rowIndex
			local leftH = LayoutColumnSpecs(ApplyCollapse(block.left or {}), y, "left", colWidth)
			local rightH = LayoutColumnSpecs(ApplyCollapse(block.right or {}), y, "right", colWidth)
			rowIndex = ui._layoutRowIndex
			y = y + math.max(leftH, rightH)
		end
	end

	for i = rowIndex, #ui.rows do
		ui.rows[i]:Hide()
	end
	for i = ui._layoutBtnIndex, #ui.btns do
		ui.btns[i]:Hide()
	end

	ui.child:SetHeight(math.max(y + 8, 1))
end

function ns.BuildHomePanel(panel)
	if not panel or panel._mhHomeBuilt then
		return
	end
	panel._mhHomeBuilt = true

	if panel._body then
		panel._body:Hide()
	end
	if panel._header then
		panel._header:Hide()
	end

	local title = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	title:SetFontObject(ns.MHScalableFont("GameFontHighlightLarge"))
	title:SetPoint("TOPLEFT", panel, "TOPLEFT", SIDE_PAD, -TOP_PAD)
	title:SetText(ns:L(ns.IS_FOREVER and "HOME_FOREVER_TITLE" or "HOME_TITLE"))
	if ns.IS_FOREVER then
		title:SetTextColor(1, 0.82, 0) -- Forever's gold accent (Blizzard's gold, as the window title)
	end

	local subtitle = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	subtitle:SetFontObject(ns.MHScalableFont("GameFontHighlightSmall"))
	subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
	subtitle:SetPoint("RIGHT", panel, "RIGHT", -SIDE_PAD, 0)
	subtitle:SetJustifyH("LEFT")
	subtitle:SetTextColor(COLOR_DIM[1], COLOR_DIM[2], COLOR_DIM[3])

	local scroll = CreateFrame("ScrollFrame", "MidnightHelperHomeScroll", panel, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", subtitle, "BOTTOMLEFT", 0, -12)
	scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -30, 14)

	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(1, 1)
	scroll:SetScrollChild(child)

	ui = {
		panel = panel,
		title = title,
		subtitle = subtitle,
		scroll = scroll,
		child = child,
		rows = {},
		btns = {},
	}

	local function syncWidth()
		local w = scroll:GetWidth()
		if w and w > 0 then
			child:SetWidth(w)
		end
		if panel:IsShown() then
			ns.RefreshHomePanel()
		end
	end
	scroll:SetScript("OnSizeChanged", syncWidth)
	syncWidth()

	panel:SetScript("OnShow", function()
		syncWidth()
		ns.RefreshHomePanel()
	end)

	ns.HomePanel = panel
end

do
	local orig = ns.RefreshLocaleUI
	function ns:RefreshLocaleUI()
		if orig then
			orig(self)
		end
		if ui and ui.title then
			ui.title:SetText(ns:L(ns.IS_FOREVER and "HOME_FOREVER_TITLE" or "HOME_TITLE"))
		end
		if ui and ui.panel and ui.panel:IsShown() then
			ns.RefreshHomePanel()
		end
	end
end

-- MH 5.0 (7 Nov 2026, Rob: "groots adverteren"): once per account, a chat line on retail that MH now works in WoW
-- Forever too. A few seconds after the first loading screen, so it is not buried under the login spam.
if not ns.IS_FOREVER then
	local announce = CreateFrame("Frame")
	announce:RegisterEvent("PLAYER_ENTERING_WORLD")
	announce:SetScript("OnEvent", function(self)
		self:UnregisterEvent("PLAYER_ENTERING_WORLD")
		if not (C_Timer and C_Timer.After) then
			return
		end
		C_Timer.After(8, function()
			if ns.db and not ns.db.foreverChatSeen then
				ns.db.foreverChatSeen = true
				print("|cffffcc00Midnight Helper:|r " .. ns:L("FOREVER_AD_CHAT"))
			end
		end)
	end)
end

local ev = CreateFrame("Frame")
ns.SafeRegisterEvent(ev, "WEEKLY_REWARDS_UPDATE") -- 5 Dec 2026 (code review A8)
ev:RegisterEvent("QUEST_LOG_UPDATE")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
-- 5 Dec 2026 (code review B6): QUEST_LOG_UPDATE comes in bursts; redraw at most once per 0.2 s, and only while the
-- panel is really on screen (IsVisible, so a hidden main window does not count). Same pattern as Profession.lua.
local homePending
ev:SetScript("OnEvent", function()
	if homePending or not (ui and ui.panel and ui.panel:IsVisible()) then
		return
	end
	homePending = true
	C_Timer.After(0.2, function()
		homePending = nil
		if ui and ui.panel and ui.panel:IsVisible() then
			ns.RefreshHomePanel()
		end
	end)
end)
