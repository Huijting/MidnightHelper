--[[
	Midnight Helper — every setting in one list (4.0 follow-up, "nummer 3").

	Rob, 13 Sep 2026: "moet zo een settings screen niet gewoon in MH??" -> "doe maar nummer 2, en
	later nummer 3"; 14 Sep: "Go voor 1" (build it on its own branch, merge after 4.0.0).

	Until now these definitions lived inline in Modules/NativeSettings.lua, as calls that built
	Blizzard's panel directly. They are data here so two views can draw the same list: Blizzard's
	Settings panel (NativeSettings.lua) and MH's own page (SettingsPage.lua). One list means the two
	can never offer different settings, and ns.db stays the only truth: every entry reads through
	`get` and writes through `set`, the same functions as before the move.

	Built on first use, not at load: some entries read values another module provides (the route
	arrow's size bounds), and NativeSettings asks at PLAYER_LOGIN, when every module is loaded.

	The Screens and Achievements lists are not in here. They are generated from other data (the
	hideable screens, ns.ACHIEVEMENT_TREASURES) and already have their own pages.

	Entry fields:
	  kind      "toggle" | "slider" | "dropdown"
	  var       the Blizzard setting variable, unchanged from 3.x
	  name/tip  locale keys (tip may be nil)
	  rec       the Recommended value; nil = not part of the Recommended preset (also what Ctrl+click goes back to)
  parent    var of the switch this one depends on (set at the end of Build); nil = stands on its own
  preview   function that shows the real effect now (set at the end of Build); autoPreview = also when switched on
	  get/set   the existing ns getters and setters
	  slider:   min, max, step, fmt(value) -> text
	  dropdown: default, options = { { value = ..., labelKey = ... }, ... }
]]

local _, ns = ...

local defs

--- For a switch whose module only offers a toggle (it also prints or redraws): flip only when the wanted state differs.
local function FlipTo(isOn, toggle, want)
	if type(isOn) ~= "function" or type(toggle) ~= "function" then
		return
	end
	local ok, cur = pcall(isOn)
	if ok and ((cur and true or false) ~= (want and true or false)) then
		pcall(toggle)
	end
end

local function Build()
	local list = {}
	local section

	local function Header(key)
		section = { header = key, items = {} }
		list[#list + 1] = section
	end

	local function Toggle(var, name, tip, get, set, rec)
		section.items[#section.items + 1] = { kind = "toggle", var = var, name = name, tip = tip, get = get, set = set, rec = rec }
	end

	local function Slider(var, name, tip, min, max, step, get, set, fmt, rec)
		section.items[#section.items + 1] = {
			kind = "slider", var = var, name = name, tip = tip,
			min = min, max = max, step = step, get = get, set = set, fmt = fmt, rec = rec,
		}
	end

	local function Dropdown(var, name, tip, default, options, get, set, rec)
		section.items[#section.items + 1] = {
			kind = "dropdown", var = var, name = name, tip = tip,
			default = default, options = options, get = get, set = set, rec = rec,
		}
	end

	----------------------------------------------------------------
	-- Taal / Language (bovenaan: Rob speelt Engels, zijn zus Nederlands —
	-- de taalkeuze moet meteen zichtbaar zijn). De rode "Defaults"-knop van
	-- Blizzard zet alles op de aanbevolen stand (we registreren de aanbevolen
	-- waarden immers als default).
	----------------------------------------------------------------
	Header("SETTINGS_LANGUAGE_LABEL")
	Dropdown("mh_locale", "SETTINGS_LANGUAGE_LABEL", "SET_LANG_RELOAD_TT", "auto", {
		{ value = "auto", labelKey = "LANG_LABEL_AUTO" },
		{ value = "enUS", labelKey = "LANG_LABEL_EN" },
		{ value = "nlNL", labelKey = "LANG_LABEL_NL" },
		{ value = "deDE", labelKey = "LANG_LABEL_DE" },
		{ value = "frFR", labelKey = "LANG_LABEL_FR" },
		{ value = "esES", labelKey = "LANG_LABEL_ES" },
		{ value = "ptBR", labelKey = "LANG_LABEL_PT" },
		{ value = "itIT", labelKey = "LANG_LABEL_IT" },
		{ value = "ruRU", labelKey = "LANG_LABEL_RU" },
	}, function()
		return (ns.db and ns.db.locale) or ns.MH_LOCALE_AUTO or "auto"
	end, function(v)
		if ns.SetLocale then ns:SetLocale(v) end
		if ns.RefreshGuideTabVisibility then ns:RefreshGuideTabVisibility() end
	end)

	----------------------------------------------------------------
	-- Waarschuwingen in gevecht
	----------------------------------------------------------------
	Header("SET_SEC_COMBAT")
	Toggle("mh_combatSafety", "SET_CS_TOGGLE_TITLE", "SET_CS_TOGGLE_DESC", function()
		return ns.IsCombatSafetyEnabled and ns.IsCombatSafetyEnabled()
	end, function(v)
		if ns.SetCombatSafetyEnabled then ns.SetCombatSafetyEnabled(v) end
	end, true)
	-- Party targets sits under Combat because that is when it earns its place --
	-- and because the same combat edge is what limits it. Recommended OFF: it is
	-- another frame on screen, and MH does not decide that for you.
	Toggle("mh_partyTargets", "SET_PARTYTARGETS_TITLE", "SET_PARTYTARGETS_DESC", function()
		return ns.IsPartyTargetsEnabled and ns.IsPartyTargetsEnabled()
	end, function(v)
		if ns.SetPartyTargetsEnabled then ns.SetPartyTargetsEnabled(v) end
	end, false)
	-- 9 Oct 2026 (Rob): count your own presses per spell; /mh presses shows them with their key.
	-- On by default since 21 Oct 2026 (Rob: "het tellen moet standaard aan"; KeyPresses.lua header).
	Toggle("mh_keyPresses", "SET_PRESSES_TITLE", "SET_PRESSES_DESC", function()
		return ns.IsKeyPressesEnabled and ns.IsKeyPressesEnabled()
	end, function(v)
		if ns.SetKeyPressesEnabled then ns.SetKeyPressesEnabled(v) end
	end, true)
	-- ⚠️ Hier stonden 18 aug twee brace-prompt-schakelaars. Ze zijn dezelfde dag weer
	-- weggehaald: 12.1 geeft geen enkel leesbaar kenmerk van een vijandelijke cast
	-- meer (spell-id, npc-id, icoon en begin-/eindtijd allemaal secret), dus de
	-- prompt kon niet zeggen WELKE cast hij bedoelde. Zie de uitleg bij /mh brace in
	-- Core.lua. De inhoud staat nu in de Delve Coach bij The Ring of Glory.
	Toggle("mh_csSpeak", "SET_CS_SPEAK_TITLE", "SET_CS_SPEAK_DESC", function()
		return ns.IsCombatSafetySpeakEnabled and ns.IsCombatSafetySpeakEnabled()
	end, function(v)
		if ns.SetCombatSafetySpeakEnabled then ns.SetCombatSafetySpeakEnabled(v) end
	end, false)
	Toggle("mh_csBars", "SET_CS_BARS_TITLE", "SET_CS_BARS_DESC", function()
		return ns.IsCombatSafetyBarsEnabled and ns.IsCombatSafetyBarsEnabled()
	end, function(v)
		if ns.SetCombatSafetyBarsEnabled then ns.SetCombatSafetyBarsEnabled(v) end
	end, false)
	Toggle("mh_csImportant", "SET_CS_IMPORTANT_TITLE", "SET_CS_IMPORTANT_DESC", function()
		return ns.IsCombatSafetyImportantOnly and ns.IsCombatSafetyImportantOnly()
	end, function(v)
		if ns.SetCombatSafetyImportantOnly then ns.SetCombatSafetyImportantOnly(v) end
	end, false)
	-- Death Recap auto-open (restricted content only). Recommended ON: it exists for
	-- beginners who die in a delve/ritual and have no other way to learn the cause.
	Toggle("mh_deathAutoOpen", "SET_DEATH_AUTOOPEN_TITLE", "SET_DEATH_AUTOOPEN_DESC", function()
		return ns.IsDeathRecapAutoOpenEnabled and ns.IsDeathRecapAutoOpenEnabled()
	end, function(v)
		if ns.SetDeathRecapAutoOpenEnabled then ns.SetDeathRecapAutoOpenEnabled(v) end
	end, true)
	-- 10 Oct 2026 (Rob: "kan dit langer blijven staan, of een setting met de duratie instellen"): how long the death
	-- card stays. Default 20 s (was a fixed 10 s); players choose 5-60.
	Slider("mh_deathCardSec", "SET_DEATHCARD_SEC_TITLE", "SET_DEATHCARD_SEC_DESC", 5, 60, 5, function()
		return ns.GetDeathCardSeconds and ns.GetDeathCardSeconds() or 20
	end, function(v)
		ns.db = ns.db or {}
		ns.db.deathCardSec = math.max(5, math.min(60, math.floor((tonumber(v) or 20) + 0.5)))
	end, function(v)
		return ("%d s"):format(math.floor((tonumber(v) or 20) + 0.5))
	end)
	Toggle("mh_missingBuff", "SET_MBUFF_TOGGLE_TITLE", "SET_MBUFF_TOGGLE_DESC", function()
		return ns.IsMissingBuffEnabled and ns.IsMissingBuffEnabled()
	end, function(v)
		if ns.SetMissingBuffEnabled then ns.SetMissingBuffEnabled(v) end
	end, true)
	-- 6 Oct 2026 (Rob: "dit soort dingen ook als handige knop in de MH", command audit): switches that were
	-- slash-only. Not in the Recommended preset (rec nil): the player's own choice stays as it is.
	Toggle("mh_actionPrompt", "SET_PROMPT_TITLE", "SET_PROMPT_DESC", function()
		return ns.IsActionPromptEnabled and ns.IsActionPromptEnabled()
	end, function(v)
		FlipTo(ns.IsActionPromptEnabled, ns.ToggleActionPrompt, v)
	end)
	Dropdown("mh_actionPromptSound", "SET_PROMPT_SOUND_TITLE", "SET_PROMPT_SOUND_DESC", "off", {
		{ value = "off", labelKey = "SET_PROMPT_SOUND_OFF" },
		{ value = "speak", labelKey = "SET_PROMPT_SOUND_SPEAK" },
		{ value = "chime", labelKey = "SET_PROMPT_SOUND_CHIME" },
	}, function()
		return (ns.db and ns.db.actionPromptSound) or "off"
	end, function(v)
		ns.db = ns.db or {}
		ns.db.actionPromptSound = (v ~= "off") and v or nil
		if v ~= "off" and ns.PreviewActionPromptSound then pcall(ns.PreviewActionPromptSound) end -- choosing is the test
	end)
	Toggle("mh_dispelAlert", "SET_DISPELALERT_TITLE", "SET_DISPELALERT_DESC", function()
		return ns.DispelAlertEnabled and ns.DispelAlertEnabled()
	end, function(v)
		FlipTo(ns.DispelAlertEnabled, ns.ToggleDispelAlert, v)
	end)

	----------------------------------------------------------------
	-- Uitrusting (6 Oct 2026: two slash-only switches)
	----------------------------------------------------------------
	Header("SET_SEC_GEAR")
	-- WoW Forever (16 Nov 2026, Rob via sparring: "a en ja"): the upgrade notice when gear lands in your bags
	-- (PickupUpgrade.lua) had only /mh pickup. It takes the place of "Upgrade line in item tooltips", which does nothing
	-- there (see FOREVER_HIDDEN below). Retail unchanged.
	-- 10 Dec 2026 (Rob: "doe er nu maar in"): three modes instead of on/off — a window until you choose (default), the
	-- short notice as before, or off (PickupUpgrade.lua, ns.SetPickupMode). New setting id, so no old boolean is read
	-- as a dropdown value; the old pickupUpgrade flag still decides "off".
	if ns.IS_FOREVER then
		Dropdown("mh_pickupMode", "SET_PICKUP_TITLE", "SET_PICKUP_MODE_DESC", "window", {
			{ value = "window", labelKey = "SET_PICKUP_MODE_WINDOW" },
			{ value = "notice", labelKey = "SET_PICKUP_MODE_NOTICE" },
			{ value = "off", labelKey = "SET_PICKUP_MODE_OFF" },
		}, function()
			return ns.GetPickupMode and ns.GetPickupMode() or "window"
		end, function(v)
			if ns.SetPickupMode then
				ns.SetPickupMode(v)
			end
		end)
	end
	Toggle("mh_lootTips", "SET_LOOTTIPS_TITLE", "SET_LOOTTIPS_DESC", function()
		return not (ns.db and ns.db.lootUpgradeTips == false)
	end, function(v)
		ns.db = ns.db or {}
		ns.db.lootUpgradeTips = v and true or false
	end)
	-- 25 Nov 2026 (Rob via Sparring): your other characters in recipe and ingredient tooltips (AltProfTip.lua). Midnight
	-- only here: Forever has it in the overview's Quiet helpers.
	if not ns.IS_FOREVER then
		Toggle("mh_altProfTip", "FALT_SW", "FALT_SW_DESC", function()
			return ns.IsAltProfTipOn and ns.IsAltProfTipOn()
		end, function(v)
			if ns.SetAltProfTip then
				ns.SetAltProfTip(v)
			end
		end)
	end
	Toggle("mh_bagArrows", "SET_BAGARROWS_TITLE", "SET_BAGARROWS_DESC", function()
		return not (ns.db and ns.db.bagUpgradeArrows == false)
	end, function(v)
		-- through the toggle: it also redraws the open bags
		FlipTo(function() return not (ns.db and ns.db.bagUpgradeArrows == false) end, ns.ToggleBagUpgradeArrows, v)
	end)

	----------------------------------------------------------------
	-- Meldingen & popups
	----------------------------------------------------------------
	Header("SET_CAT_ALERTS")
	Toggle("mh_accessAlert", "SET_ACCESSALERT_TITLE", "SET_ACCESSALERT_DESC", function()
		return ns.AccessibleAlertsEnabled and ns.AccessibleAlertsEnabled()
	end, function(v)
		if ns.SetAccessibleAlertsEnabled then ns.SetAccessibleAlertsEnabled(v) end
	end, false)
	Toggle("mh_rareAlert", "SETTINGS_RARE_ALERT", "SETTINGS_RARE_ALERT_TT", function()
		local s = ns.GetRareAlertSettings and ns.GetRareAlertSettings()
		return not s or s.enabled ~= false
	end, function(v)
		if ns.SetRareAlertEnabled then ns.SetRareAlertEnabled(v) end
	end, true)
	Toggle("mh_rareSound", "SET_RARE_SOUND", "SET_RARE_SOUND_DESC", function()
		local s = ns.GetRareAlertSettings and ns.GetRareAlertSettings()
		return not s or s.sound ~= false
	end, function(v)
		local s = ns.GetRareAlertSettings and ns.GetRareAlertSettings()
		if s then s.sound = v end
	end, true)
	Toggle("mh_rareOnlyRoute", "SETTINGS_RARE_ALERT_ONLYROUTE", "SETTINGS_RARE_ALERT_ONLYROUTE_TT", function()
		local s = ns.GetRareAlertSettings and ns.GetRareAlertSettings()
		return s and s.onlyWhileRouting == true
	end, function(v)
		if ns.SetRareAlertOnlyWhileRouting then ns.SetRareAlertOnlyWhileRouting(v) end
	end, false)
	Toggle("mh_shardCap", "SET_SHARDCAP_TOGGLE_TITLE", "SET_SHARDCAP_TOGGLE_DESC", function()
		return ns.IsShardCapAlertEnabled and ns.IsShardCapAlertEnabled()
	end, function(v)
		if ns.SetShardCapAlertEnabled then ns.SetShardCapAlertEnabled(v) end
	end, true)
	Toggle("mh_apConsumables", "SET_AP_CONSUMABLES_TITLE", "SET_AP_CONSUMABLES_DESC", function()
		return ns.IsAutoPopupEnabled and ns.IsAutoPopupEnabled("consumables")
	end, function(v)
		if ns.SetAutoPopupEnabled then ns.SetAutoPopupEnabled("consumables", v) end
	end, true)
	--- ⚠️ These two existed only as `/mh tips`, a command listed nowhere. Rob met the
	--- popup mid-session and asked whether it was even ours; it was, and there was no
	--- way to look it up or refuse it. Anything that takes the screen has to be
	--- findable and refusable before it may be on by default -- so it is now both, and
	--- it defaults to off.
	Toggle("mh_growthTips", "SET_GROWTH_TIPS_TITLE", "SET_GROWTH_TIPS_DESC", function()
		return ns.IsGrowthTipsEnabled and ns.IsGrowthTipsEnabled()
	end, function(v)
		if ns.SetGrowthTipsEnabled then ns.SetGrowthTipsEnabled(v) end
	end, false)
	Toggle("mh_growthPopup", "SET_GROWTH_POPUP_TITLE", "SET_GROWTH_POPUP_DESC", function()
		return ns.IsGrowthPopupEnabled and ns.IsGrowthPopupEnabled()
	end, function(v)
		if ns.SetGrowthPopupEnabled then ns.SetGrowthPopupEnabled(v) end
	end, false)
	-- 10 Oct 2026 (idea B4, Rob put it in the 4.7.6 beta): four switches that had no command and no button, so the
	-- only way to turn them off was editing SavedVariables (mh-sweep, checked in the code that day). Each reads and
	-- writes the same field its module already reads; the defaults stay what they were (all on).
	Toggle("mh_toasts", "SET_TOASTS_TITLE", "SET_TOASTS_DESC", function()
		local t = ns.db and ns.db.ui and ns.db.ui.toast
		return not (type(t) == "table" and t.enabled == false)
	end, function(v)
		ns.db = ns.db or {}
		ns.db.ui = ns.db.ui or {}
		ns.db.ui.toast = type(ns.db.ui.toast) == "table" and ns.db.ui.toast or { delveBounty = true }
		ns.db.ui.toast.enabled = v and true or false
	end, true)
	Toggle("mh_toastBounty", "SET_TOAST_BOUNTY_TITLE", "SET_TOAST_BOUNTY_DESC", function()
		local t = ns.db and ns.db.ui and ns.db.ui.toast
		return not (type(t) == "table" and t.delveBounty == false)
	end, function(v)
		ns.db = ns.db or {}
		ns.db.ui = ns.db.ui or {}
		ns.db.ui.toast = type(ns.db.ui.toast) == "table" and ns.db.ui.toast or { enabled = true }
		ns.db.ui.toast.delveBounty = v and true or false
	end, true)
	Toggle("mh_openablesSound", "SET_OPENABLES_SOUND_TITLE", "SET_OPENABLES_SOUND_DESC", function()
		return not (ns.db and ns.db.ui and ns.db.ui.openablesSound == false)
	end, function(v)
		ns.db = ns.db or {}
		ns.db.ui = ns.db.ui or {}
		ns.db.ui.openablesSound = v and true or false
	end, true)
	Toggle("mh_delvePopupAuto", "SET_DELVEPOPUP_AUTO_TITLE", "SET_DELVEPOPUP_AUTO_DESC", function()
		local s = ns.db and ns.db.ui and ns.db.ui.delveItemsPopup
		return not (type(s) == "table" and s.autoShowInDelve == false)
	end, function(v)
		ns.db = ns.db or {}
		ns.db.ui = ns.db.ui or {}
		ns.db.ui.delveItemsPopup = type(ns.db.ui.delveItemsPopup) == "table" and ns.db.ui.delveItemsPopup or {}
		ns.db.ui.delveItemsPopup.autoShowInDelve = v and true or false
	end, true)
	Toggle("mh_runScorecard", "SET_SCORECARD_TITLE", "SET_SCORECARD_DESC", function()
		return not (ns.db and ns.db.runScorecard == false)
	end, function(v)
		ns.db = ns.db or {}
		ns.db.runScorecard = v and true or false
	end)
	Toggle("mh_scorecardDetail", "SET_SCORECARD_DETAIL_TITLE", "SET_SCORECARD_DETAIL_DESC", function()
		return ns.db and ns.db.scorecardDetail == true
	end, function(v)
		ns.db = ns.db or {}
		ns.db.scorecardDetail = v and true or false
	end)
	-- Rob, 29 Oct 2026 (design D): the notice on screen after a delve, record per Tier (RunScorecard.lua). On by default.
	Toggle("mh_delveRecordNotice", "SET_DELVENOTICE_TITLE", "SET_DELVENOTICE_DESC", function()
		return ns.IsDelveRecordNoticeEnabled and ns.IsDelveRecordNoticeEnabled()
	end, function(v)
		if ns.SetDelveRecordNoticeEnabled then ns.SetDelveRecordNoticeEnabled(v) end
	end, true)

	----------------------------------------------------------------
	-- Dungeon-hulp
	----------------------------------------------------------------
	Header("SET_SEC_DUNGEON")
	-- Tank pull summary: three slash-only switches until 6 Oct 2026 (command audit).
	Toggle("mh_pullSummary", "SET_PULLSUM_TITLE", "SET_PULLSUM_DESC", function()
		return ns.db and ns.db.tankPullSummary == true
	end, function(v)
		ns.db = ns.db or {}
		ns.db.tankPullSummary = v and true or false
	end)
	Toggle("mh_pullSummaryBoss", "SET_PULLSUM_BOSS_TITLE", "SET_PULLSUM_BOSS_DESC", function()
		return ns.db and ns.db.tankPullSummaryBossOnly == true
	end, function(v)
		ns.db = ns.db or {}
		ns.db.tankPullSummaryBossOnly = v and true or false
	end)
	Toggle("mh_pullSummaryPopup", "SET_PULLSUM_POPUP_TITLE", "SET_PULLSUM_POPUP_DESC", function()
		return ns.db and ns.db.tankPullSummaryPopup == true
	end, function(v)
		ns.db = ns.db or {}
		ns.db.tankPullSummaryPopup = v and true or false
	end)
	Toggle("mh_liveTips", "SET_LIVETIPS_TITLE", "SET_LIVETIPS_DESC", function()
		return ns.IsDungeonLiveTipsEnabled and ns.IsDungeonLiveTipsEnabled()
	end, function(v)
		if ns.SetDungeonLiveTipsEnabled then ns.SetDungeonLiveTipsEnabled(v) end
	end, true)
	Toggle("mh_bossAuto", "SET_BOSSWIN_AUTO_TITLE", "SET_BOSSWIN_AUTO_DESC", function()
		return ns.IsBossWindowAutoOpenEnabledFor and ns.IsBossWindowAutoOpenEnabledFor("dungeon")
	end, function(v)
		if ns.SetBossWindowAutoOpenEnabledFor then ns.SetBossWindowAutoOpenEnabledFor("dungeon", v) end
	end, true)
	Toggle("mh_bossAutoRitual", "SET_BOSSWIN_AUTO_RITUAL_TITLE", "SET_BOSSWIN_AUTO_RITUAL_DESC", function()
		return ns.IsBossWindowAutoOpenEnabledFor and ns.IsBossWindowAutoOpenEnabledFor("ritual")
	end, function(v)
		if ns.SetBossWindowAutoOpenEnabledFor then ns.SetBossWindowAutoOpenEnabledFor("ritual", v) end
	end, true)
	Toggle("mh_bossAutoRaid", "SET_BOSSWIN_AUTO_RAID_TITLE", "SET_BOSSWIN_AUTO_RAID_DESC", function()
		return ns.IsBossWindowAutoOpenEnabledFor and ns.IsBossWindowAutoOpenEnabledFor("raid")
	end, function(v)
		if ns.SetBossWindowAutoOpenEnabledFor then ns.SetBossWindowAutoOpenEnabledFor("raid", v) end
	end, true)
	-- Rob, 4 Oct 2026: the Delve Coach opened by itself with no way to turn that off.
	Toggle("mh_delveCoachAuto", "SET_DELVECOACH_AUTO_TITLE", "SET_DELVECOACH_AUTO_DESC", function()
		return ns.IsDelveCoachAutoShow and ns.IsDelveCoachAutoShow()
	end, function(v)
		if ns.SetDelveCoachAutoShow then ns.SetDelveCoachAutoShow(v) end
	end, true)
	-- Rob, 14 Oct 2026: "doe B maar, met C als schakelaar". Off = a button per room boss (B); on = the coach opens (C).
	-- Rob, 19 Oct 2026: advice beside the Corrosive Codex, "net zoals we bij valeera hebben" (CodexAdvicePanel.lua).
	Toggle("mh_codexAdvice", "SET_CODEXADV_TITLE", "SET_CODEXADV_DESC", function()
		return ns.IsCodexAdviceEnabled and ns.IsCodexAdviceEnabled()
	end, function(v)
		if ns.SetCodexAdviceEnabled then ns.SetCodexAdviceEnabled(v) end
	end, true)
	-- Rob, 20 Oct 2026: "het spelnieuws-blokje in het spel, met einddatum per melding" (GameNews.lua).
	Toggle("mh_gameNews", "SET_GAMENEWS_TITLE", "SET_GAMENEWS_DESC", function()
		return ns.IsGameNewsEnabled and ns.IsGameNewsEnabled()
	end, function(v)
		if ns.SetGameNewsEnabled then ns.SetGameNewsEnabled(v) end
	end, true)
	-- Rob, 19 Oct 2026: "ik kwam te laat achter dat ik dat moest gaan zoeken" (LabyrinthHexmask.lua).
	Toggle("mh_labHexmaskHint", "SET_LABHEXMASK_TITLE", "SET_LABHEXMASK_DESC", function()
		return ns.IsLabHexmaskHintEnabled and ns.IsLabHexmaskHintEnabled()
	end, function(v)
		if ns.SetLabHexmaskHintEnabled then ns.SetLabHexmaskHintEnabled(v) end
	end, true)
	-- Rob, 26 Oct 2026: "begin maar met nummer 1" (LabyrinthSplits.lua). On by default.
	Toggle("mh_labSplits", "SET_LABSPLITS_TITLE", "SET_LABSPLITS_DESC", function()
		return ns.IsLabSplitsEnabled and ns.IsLabSplitsEnabled()
	end, function(v)
		if ns.SetLabSplitsEnabled then ns.SetLabSplitsEnabled(v) end
	end, true)
	-- Rob, 20 Oct 2026: "maak er sowieso maar een venster per baas van" (DelveBossCard.lua). Off = the old button.
	Toggle("mh_delveBossCard", "SET_DELVEBOSSCARD_TITLE", "SET_DELVEBOSSCARD_DESC", function()
		return ns.IsDelveBossCardEnabled and ns.IsDelveBossCardEnabled()
	end, function(v)
		if ns.SetDelveBossCardEnabled then ns.SetDelveBossCardEnabled(v) end
	end, true)
	Toggle("mh_delveRoomBossAuto", "SET_DELVE_ROOMBOSS_AUTO_TITLE", "SET_DELVE_ROOMBOSS_AUTO_DESC", function()
		return ns.IsDelveRoomBossAutoOpen and ns.IsDelveRoomBossAutoOpen()
	end, function(v)
		if ns.SetDelveRoomBossAutoOpen then ns.SetDelveRoomBossAutoOpen(v) end
	end, false)
	-- Rob, 15 Oct 2026: "doe dat lampje maar" - a lamp while /combatlog is on (CombatLogLamp.lua).
	Toggle("mh_combatLogLamp", "SET_COMBATLOG_LAMP_TITLE", "SET_COMBATLOG_LAMP_DESC", function()
		return ns.IsCombatLogLampEnabled and ns.IsCombatLogLampEnabled()
	end, function(v)
		if ns.SetCombatLogLampEnabled then ns.SetCombatLogLampEnabled(v) end
	end, true)
	-- Recommended OFF since 14 Sep 2026: the module's own default is off
	-- (IsBossWindowModelEnabled reads showModel == true), and Recommended used to switch it back on.
	Toggle("mh_bossModel", "SET_BOSSWIN_MODEL_TITLE", "SET_BOSSWIN_MODEL_DESC", function()
		return ns.IsBossWindowModelEnabled and ns.IsBossWindowModelEnabled()
	end, function(v)
		if ns.SetBossWindowModelEnabled then ns.SetBossWindowModelEnabled(v) end
	end, false)
	Toggle("mh_bossSpotlight", "SET_BOSSWIN_SPOTLIGHT_TITLE", "SET_BOSSWIN_SPOTLIGHT_DESC", function()
		return ns.IsBossWindowThumbEnabled and ns.IsBossWindowThumbEnabled()
	end, function(v)
		if ns.SetBossWindowThumbEnabled then ns.SetBossWindowThumbEnabled(v) end
	end, true)
	-- Carried in on the merge of 16 Sep 2026: both were added to NativeSettings.lua on main after
	-- this branch had emptied it, so they would have vanished from both panels without this.
	-- Rob, 15 Sep 2026: "eli10 versie?" Short tips in the boss window, on by default.
	Toggle("mh_bossShortTips", "SET_BOSSWIN_SHORT_TITLE", "SET_BOSSWIN_SHORT_DESC", function()
		return ns.IsBossWindowShortTipsEnabled and ns.IsBossWindowShortTipsEnabled()
	end, function(v)
		if ns.SetBossWindowShortTipsEnabled then ns.SetBossWindowShortTipsEnabled(v) end
	end, true)
	-- Rob, 15 Sep 2026: tips for your own difficulty ("manier B"), on by default. Since 16 Sep the
	-- boss window's Difficulty button writes this same value ("All" = off), so the two agree.
	Toggle("mh_bossDiffFilter", "SET_BOSSWIN_DIFF_TITLE", "SET_BOSSWIN_DIFF_DESC", function()
		return ns.IsBossWindowDiffFilterEnabled and ns.IsBossWindowDiffFilterEnabled()
	end, function(v)
		if ns.SetBossWindowDiffFilterEnabled then ns.SetBossWindowDiffFilterEnabled(v) end
	end, true)
	Slider("mh_bossScale", "SET_BOSSWIN_SCALE", "SET_BOSSWIN_SCALE_DESC", 0.7, 1.8, 0.1, function()
		return ns.GetBossWindowScale and ns.GetBossWindowScale()
	end, function(v)
		if ns.SetBossWindowScale then ns.SetBossWindowScale(v) end
	end, function(v)
		return ("%.1f"):format(v)
	end, 1.0)
	Toggle("mh_consReady", "SET_CONSREADY_TOGGLE_TITLE", "SET_CONSREADY_TOGGLE_DESC", function()
		return ns.IsConsumableReadyCheckEnabled and ns.IsConsumableReadyCheckEnabled()
	end, function(v)
		if ns.SetConsumableReadyCheckEnabled then ns.SetConsumableReadyCheckEnabled(v) end
	end, true)
	Toggle("mh_durabilityWarn", "SET_DURA_TOGGLE_TITLE", "SET_DURA_TOGGLE_DESC", function()
		return ns.IsDurabilityWarnEnabled and ns.IsDurabilityWarnEnabled()
	end, function(v)
		if ns.SetDurabilityWarnEnabled then ns.SetDurabilityWarnEnabled(v) end
	end, true)
	local dB = ns.DurabilityThresholdBounds or { min = 5, max = 80, default = 30 }
	Slider("mh_durabilityLimit", "SET_DURA_LIMIT_TITLE", "SET_DURA_LIMIT_DESC", dB.min, dB.max, 5, function()
		return ns.GetDurabilityThreshold and ns.GetDurabilityThreshold()
	end, function(v)
		if ns.SetDurabilityThreshold then ns.SetDurabilityThreshold(v) end
	end, function(v)
		return ("%d%%"):format(math.floor(v + 0.5))
	end, dB.default)
	-- Rob, 30 Sep 2026: battle res charges + Bloodlust, with who in the group can.
	Toggle("mh_rezLust", "SET_REZLUST_TOGGLE_TITLE", "SET_REZLUST_TOGGLE_DESC", function()
		return ns.IsRezLustEnabled and ns.IsRezLustEnabled()
	end, function(v)
		if ns.SetRezLustEnabled then ns.SetRezLustEnabled(v) end
	end, true)
	-- Rob, 30 Sep 2026: every group instance by default (delves too); this narrows it back.
	Toggle("mh_rezLustKeyRaid", "SET_REZLUST_ONLYKEY_TITLE", "SET_REZLUST_ONLYKEY_DESC", function()
		return ns.IsRezLustKeyRaidOnly and ns.IsRezLustKeyRaidOnly()
	end, function(v)
		if ns.SetRezLustKeyRaidOnly then ns.SetRezLustKeyRaidOnly(v) end
	end, false)

	----------------------------------------------------------------
	-- Schermknoppen
	----------------------------------------------------------------
	Header("SET_SEC_SCREEN")
	-- 12 Nov 2026 (Rob, via sparring: "Knop 'Verplaatsen'"): every MH element with a "drag me" box (MoveMode.lua).
	-- Not saved: it switches itself off again (and in combat). Same as /mh move.
	Toggle("mh_moveMode", "SET_MOVE_TITLE", "SET_MOVE_DESC", function()
		return ns.IsMoveModeOn and ns.IsMoveModeOn()
	end, function(v)
		if ns.SetMoveMode then ns.SetMoveMode(v) end
	end, false)
	Toggle("mh_openables", "SET_OPEN_TOGGLE_TITLE", "SET_OPEN_TOGGLE_DESC", function()
		return ns.IsOpenablesEnabled and ns.IsOpenablesEnabled()
	end, function(v)
		if ns.SetOpenablesEnabled then ns.SetOpenablesEnabled(v) end
	end, true)
	Toggle("mh_fastMark", "SET_MARK_TOGGLE_TITLE", "SET_MARK_TOGGLE_DESC", function()
		return ns.IsFastMarkEnabled and ns.IsFastMarkEnabled()
	end, function(v)
		if ns.SetFastMarkEnabled then ns.SetFastMarkEnabled(v) end
	end, true)
	-- Side panels appear beside Blizzard's own windows uninvited, which is pushier
	-- than a tab the player chose to open. Off means off: the setter hides them on
	-- the spot rather than waiting for the next window.
	Toggle("mh_sidePanels", "SET_SIDEPANELS_TITLE", "SET_SIDEPANELS_DESC", function()
		return ns.AreSidePanelsEnabled and ns.AreSidePanelsEnabled()
	end, function(v)
		if ns.SetSidePanelsEnabled then ns.SetSidePanelsEnabled(v) end
	end, true)
	-- Without this the daily tip can only be waved away one day at a time, which
	-- is a nag rather than a choice.
	Toggle("mh_dailyTip", "SET_DAILYTIP_TITLE", "SET_DAILYTIP_DESC", function()
		return not (ns.db and ns.db.dailyTip and ns.db.dailyTip.enabled == false)
	end, function(v)
		ns.db = ns.db or {}
		ns.db.dailyTip = ns.db.dailyTip or {}
		ns.db.dailyTip.enabled = v and true or false
		if ns.RefreshHomePanel then pcall(ns.RefreshHomePanel) end
	end, true)
	-- Rob, 3 Nov 2026, levelling an Evoker: Return stayed off his key block because this stood on "never ask", and the
	-- switch lived only top right in the key block window, so search could not find it. Same db field as that button.
	-- Not in the Recommended preset: how a player wants new spells handled is theirs to choose.
	Dropdown("mh_keyBlockNewMode", "SET_KEYBLOCK_NEW_TITLE", "SET_KEYBLOCK_NEW_DESC", "ask", {
		{ value = "ask", labelKey = "KEYBLOCK_MODE_ASK" },
		{ value = "auto", labelKey = "KEYBLOCK_MODE_AUTO" },
		{ value = "never", labelKey = "KEYBLOCK_MODE_NEVER" },
	}, function()
		return ns.KeyBlockNewMode and ns.KeyBlockNewMode() or "ask"
	end, function(v)
		ns.db = ns.db or {}
		ns.db.keyBlockNewMode = (v == "auto" or v == "never") and v or nil
	end)
	-- 16 Nov 2026 (Rob, via sparring: "ja dat wil ik, dat vuurwerk, evt met geluid"): level-up fireworks
	-- (LevelUpFireworks.lua), both games, on by default; not in the Recommended preset (taste). The sound switch is gone
	-- again the same night (Rob: "het geluid is een tik … geluid is niet nodig en mag weg").
	Toggle("mh_levelUpFireworks", "SET_FIREWORKS_TITLE", "SET_FIREWORKS_DESC", function()
		return ns.IsLevelUpFireworksOn and ns.IsLevelUpFireworksOn()
	end, function(v)
		if ns.SetLevelUpFireworks then ns.SetLevelUpFireworks(v) end
	end)
	-- 20 Dec 2026 (Rob via Sparring 20-12: "a en b", "graag ook voor de midnight versie :)"): the winter coat and the
	-- New Year countdown (WinterTheme.lua), both games, on by default, only in their own dates.
	Toggle("mh_winterLook", "WINTER_SW", "WINTER_SW_DESC", function()
		return ns.IsWinterLookOn and ns.IsWinterLookOn()
	end, function(v)
		if ns.SetWinterLook then ns.SetWinterLook(v) end
	end)
	Toggle("mh_newYearCountdown", "NEWYEAR_SW", "NEWYEAR_SW_DESC", function()
		return ns.IsNewYearCountdownOn and ns.IsNewYearCountdownOn()
	end, function(v)
		if ns.SetNewYearCountdown then ns.SetNewYearCountdown(v) end
	end)
	-- 19 Nov 2026 (Rob, via sparring: "de vaste dingen die de andere addon ook heeft, niet in de whisper"): thank a
	-- stranger for a buff with the game's THANK emote (ThanksBuff.lua), both games. Off by default.
	Toggle("mh_thanksBuff", "SET_THANKS_TITLE", "SET_THANKS_DESC", function()
		return ns.IsThanksBuffOn and ns.IsThanksBuffOn()
	end, function(v)
		if ns.SetThanksBuff then ns.SetThanksBuff(v) end
	end, false)
	-- 20 Dec 2026 (Rob via Sparring 20-12: "kunnen we dat als een knop in de settings zetten"): the game's own damage
	-- numbers over enemies (CameraZoom.lua). Shows the game's real setting; changes it only on a click.
	Toggle("mh_damageNumbers", "SET_DMGNUM_TITLE", "SET_DMGNUM_DESC", function()
		return not (ns.IsDamageNumbersOn and ns.IsDamageNumbersOn() == false)
	end, function(v)
		if ns.SetDamageNumbers then ns.SetDamageNumbers(v) end
	end)
	-- The answer for players whose minimap button disappeared into a button collector, which is how Rob lost reach of the
	-- shift-click reload. 23 Dec 2026: moved here from Window & display; Rob looked for it under "Buttons & bars".
	Toggle("mh_quickBar", "SETTINGS_QUICKBAR", "SETTINGS_QUICKBAR_TT", function()
		return ns.IsQuickBarShown and ns.IsQuickBarShown()
	end, function(v)
		if ns.SetQuickBarShown then ns.SetQuickBarShown(v) end
	end, false)
	-- 23 Dec 2026 (Rob via Sparring 21-12, design B): the info bar (InfoBar.lua), both games, off by default. Coordinates,
	-- fps and ping start off too: the game can show those itself. Not touched by "everything to recommended" (layout).
	Toggle("mh_infoBar", "SET_INFOBAR_TITLE", "SET_INFOBAR_DESC", function()
		return ns.IsInfoBarOn and ns.IsInfoBarOn()
	end, function(v)
		if ns.SetInfoBar then ns.SetInfoBar(v) end
	end, false)
	for _, part in ipairs({
		{ "mh_infoBarLevel", "level", "INFOBAR_P_LEVEL", true },
		{ "mh_infoBarQuests", "quests", "INFOBAR_P_QUESTS", true }, { "mh_infoBarRested", "rested", "INFOBAR_P_RESTED", true },
		{ "mh_infoBarGear", "gear", "INFOBAR_P_GEAR", true },
		{ "mh_infoBarBags", "bags", "INFOBAR_P_BAGS", true }, { "mh_infoBarGold", "gold", "INFOBAR_P_GOLD", true },
		{ "mh_infoBarCoords", "coords", "INFOBAR_P_COORDS", false }, { "mh_infoBarFps", "fps", "INFOBAR_P_FPS", false },
		{ "mh_infoBarPing", "ping", "INFOBAR_P_PING", false },
	}) do
		-- In Midnight the level leaves the bar at the highest level (InfoBar.lua, 24 Dec 2026); its text says so.
		local desc = part[2] == "level" and not ns.IS_FOREVER and "INFOBAR_P_LEVEL_DESC_MAX" or part[3] .. "_DESC"
		Toggle(part[1], part[3], desc, function()
			return ns.IsInfoBarPartOn and ns.IsInfoBarPartOn(part[2])
		end, function(v)
			if ns.SetInfoBarPart then ns.SetInfoBarPart(part[2], v) end
		end, part[4])
	end
	Dropdown("mh_infoBarFight", "SET_INFOBAR_FIGHT_TITLE", "SET_INFOBAR_FIGHT_DESC", "fade", {
		{ value = "fade", labelKey = "INFOBAR_FIGHT_FADE" },
		{ value = "hide", labelKey = "INFOBAR_FIGHT_HIDE" },
		{ value = "stay", labelKey = "INFOBAR_FIGHT_STAY" },
	}, function()
		return ns.InfoBarFightMode and ns.InfoBarFightMode() or "fade"
	end, function(v)
		if ns.SetInfoBarFightMode then ns.SetInfoBarFightMode(v) end
	end, "fade")
	local iB = ns.InfoBarSizeBounds or { min = 0.7, max = 2, default = 1 }
	Slider("mh_infoBarSize", "SET_INFOBAR_SIZE_TITLE", "SET_INFOBAR_SIZE_DESC", iB.min, iB.max, 0.05, function()
		return ns.InfoBarSize and ns.InfoBarSize()
	end, function(v)
		if ns.SetInfoBarSize then ns.SetInfoBarSize(v) end
	end, function(v)
		return ("%d%%"):format(math.floor(v * 100 + 0.5))
	end, iB.default)
	-- 16 Nov 2026 (Rob, via sparring: "beide ja"): "Camera further away" (CameraZoom.lua), retail and Forever.
	-- Not in the Recommended preset: it changes a game setting, and that is the player's choice.
	Toggle("mh_cameraFar", "SET_CAMERAFAR_TITLE", "SET_CAMERAFAR_DESC", function()
		return ns.IsCameraFarOn and ns.IsCameraFarOn()
	end, function(v)
		if ns.SetCameraFar then ns.SetCameraFar(v, true) end
	end)
	-- WoW Forever only (Rob, 7 Nov 2026: "Doe voorlopig alleen maar forever"): offer the MH bar layout on a new character
	-- (ForeverLayoutCarry.lua). On by default; its "Never ask again" button turns this off, and here it comes back.
	if ns.IS_FOREVER then
		Toggle("mh_foreverAskBarLayout", "SET_FOREVER_BARLAYOUT_TITLE", "SET_FOREVER_BARLAYOUT_DESC", function()
			return ns.IsForeverBarLayoutAskOn and ns.IsForeverBarLayoutAskOn()
		end, function(v)
			if ns.SetForeverBarLayoutAsk then ns.SetForeverBarLayoutAsk(v) end
		end, true)
		-- 12 Nov 2026 (Rob, via sparring: "Venster 'Doe dit nu'"): when the "Do this now" window shows (ForeverDoNow.lua).
		-- Rob's design choice: "Alleen als er iets is" by default; "always" and "off" as switches.
		Dropdown("mh_foreverDoNowMode", "SET_FOREVER_DONOW_TITLE", "SET_FOREVER_DONOW_DESC", "auto", {
			{ value = "auto", labelKey = "FDONOW_MODE_AUTO" },
			{ value = "always", labelKey = "FDONOW_MODE_ALWAYS" },
			{ value = "off", labelKey = "FDONOW_MODE_OFF" },
		}, function()
			return ns.ForeverDoNowMode and ns.ForeverDoNowMode() or "auto"
		end, function(v)
			if ns.SetForeverDoNowMode then ns.SetForeverDoNowMode(v) end
		end)
		-- 5 Dec 2026 (Rob via Sparring 05-12: "beide ja en bij 2 standaard aan"): the window stays up in a fight. On by
		-- default; same as /mh donow combat on|off and the gear on the window.
		Toggle("mh_foreverDoNowKeepCombat", "SET_FOREVER_DONOW_COMBAT_TITLE", "SET_FOREVER_DONOW_COMBAT_DESC", function()
			return ns.IsForeverDoNowKeepCombatOn and ns.IsForeverDoNowKeepCombatOn()
		end, function(v)
			if ns.SetForeverDoNowKeepCombat then ns.SetForeverDoNowKeepCombat(v) end
		end, true)
		-- 30 Dec 2026 (Rob via Sparring 30-12: "Ik volg jouw advies even op, jouw voorstel"): the short version. Off by
		-- default; same as /mh donow short on|off and the gear on the window.
		Toggle("mh_foreverDoNowShort", "SET_FOREVER_DONOW_SHORT_TITLE", "SET_FOREVER_DONOW_SHORT_DESC", function()
			return ns.IsForeverDoNowShortOn and ns.IsForeverDoNowShortOn()
		end, function(v)
			if ns.SetForeverDoNowShort then ns.SetForeverDoNowShort(v) end
		end, false)
		-- 23 Dec 2026 (Rob via Sparring 21-12: "Ik volg weer je advies"): the first to-do as text in an info bar (Broker.lua).
		Toggle("mh_foreverBrokerText", "SET_FOREVER_BARTEXT_TITLE", "SET_FOREVER_BARTEXT_DESC", function()
			return ns.IsForeverBrokerTextOn and ns.IsForeverBrokerTextOn()
		end, function(v)
			if ns.SetForeverBrokerText then ns.SetForeverBrokerText(v) end
		end, true)
		-- 12 Nov 2026 (Rob, via sparring: "A, eerst klein"): the small Forever group panel (ForeverPartyPanel.lua). Off by
		-- default; same as /mh partytargets.
		Toggle("mh_foreverPartyPanel", "SET_FOREVER_PARTY_TITLE", "SET_FOREVER_PARTY_DESC", function()
			return ns.IsForeverPartyPanelOn and ns.IsForeverPartyPanelOn()
		end, function(v)
			if ns.SetForeverPartyPanel then ns.SetForeverPartyPanel(v) end
		end, false)
		-- 15 Dec 2026 (Rob via Sparring 15-12): the group panel also when alone (only your row). Off by default.
		Toggle("mh_foreverPartyPanelSolo", "SET_FOREVER_PARTY_SOLO_TITLE", "SET_FOREVER_PARTY_SOLO_DESC", function()
			return ns.IsForeverPartyPanelSoloOn and ns.IsForeverPartyPanelSoloOn()
		end, function(v)
			if ns.SetForeverPartyPanelSolo then ns.SetForeverPartyPanelSolo(v) end
		end, false)
		-- 12 Nov 2026 (Rob, via sparring: "Ja, laat hem dat uitzoeken en bouwen"): the game says a tool is missing →
		-- the nearest seller with "Show the way" (ForeverVendors.lua). On by default; /mh vendor tip on|off.
		-- 23 Nov 2026 (Rob, via sparring: "Ja, doe maar OR-B."): upgrades in your bags in Do this now, with Wear it
		-- (ForeverWear.lua). On by default.
		Toggle("mh_foreverWear", "SET_FOREVER_WEAR_TITLE", "SET_FOREVER_WEAR_DESC", function()
			return ns.IsForeverWearOn and ns.IsForeverWearOn()
		end, function(v)
			if ns.SetForeverWear then ns.SetForeverWear(v) end
		end, true)
		-- 23 Nov 2026 (Rob, via sparring: "Ik volg jullie advies weer."): read QuestieDB live, only where MH has no place
		-- (ForeverQuestieDB.lua). On by default: without QuestieDB it does nothing.
		Toggle("mh_foreverQuestieDb", "SET_FOREVER_QDB_TITLE", "SET_FOREVER_QDB_DESC", function()
			return ns.IsForeverQuestieDBOn and ns.IsForeverQuestieDBOn()
		end, function(v)
			if ns.SetForeverQuestieDB then ns.SetForeverQuestieDB(v) end
		end, true)
		Toggle("mh_foreverToolNeedTip", "SET_FOREVER_TOOLNEED_TITLE", "SET_FOREVER_TOOLNEED_DESC", function()
			return ns.IsForeverToolNeedTipOn and ns.IsForeverToolNeedTipOn()
		end, function(v)
			if ns.SetForeverToolNeedTipOn then ns.SetForeverToolNeedTipOn(v) end
		end, true)
		-- 12 Nov 2026 (Rob, via sparring: "ja bouw oude reank"): an orange edge on Blizzard's buttons that still hold a lower
		-- rank (ForeverRanks.lua). On by default ("Aan (Recommended)"); /mh ranks glow on|off.
		Toggle("mh_foreverRankGlow", "SET_FOREVER_RANKGLOW_TITLE", "SET_FOREVER_RANKGLOW_DESC", function()
			return ns.IsForeverRankGlowOn and ns.IsForeverRankGlowOn()
		end, function(v)
			if ns.SetForeverRankGlow then ns.SetForeverRankGlow(v) end
		end, true)
		-- 12 Nov 2026 (Rob, via sparring): "Which way do you want to go?" at login (ForeverDirection.lua). On by default;
		-- its "Never ask again" button turns this off. /mh direction opens the question any time.
		Toggle("mh_foreverAskDirection", "SET_FOREVER_DIRECTION_TITLE", "SET_FOREVER_DIRECTION_DESC", function()
			return ns.IsForeverDirectionAskOn and ns.IsForeverDirectionAskOn()
		end, function(v)
			if ns.SetForeverDirectionAsk then ns.SetForeverDirectionAsk(v) end
		end, true)
	end

	----------------------------------------------------------------
	-- Route-pijl
	----------------------------------------------------------------
	Header("SET_SEC_ARROW")
	local aB = ns.NativeArrowSizeBounds or { min = 28, max = 160, default = 64 }
	Slider("mh_arrowSize", "SET_ARROWSIZE_TITLE", "SET_ARROWSIZE_DESC", aB.min, aB.max, 4, function()
		return ns.GetNativeArrowSize and ns.GetNativeArrowSize()
	end, function(v)
		if ns.SetNativeArrowSize then ns.SetNativeArrowSize(v) end
		if ns.PreviewNativeArrow then ns.PreviewNativeArrow(3) end
	end, function(v)
		return tostring(math.floor(v + 0.5))
	end, aB.default)
	Toggle("mh_arrowMeters", "SET_ARROWUNIT_TITLE", "SET_ARROWUNIT_DESC", function()
		return ns.GetNativeArrowMeters and ns.GetNativeArrowMeters()
	end, function(v)
		if ns.SetNativeArrowMeters then ns.SetNativeArrowMeters(v) end
		if ns.PreviewNativeArrow then ns.PreviewNativeArrow(3) end
	end, false) -- expliciete default (yards); niet de toevallige login-waarde (F4.6)
	--- Rob, 5 sep: "zet hem standaard op uit zodat mensen bewust kiezen om hem wel te
	--- krijgen." Uit = wat iedereen nu al heeft (waarschuwen én toch de route zetten),
	--- dus een update verandert niets onder iemands handen; aan = de addon houdt je
	--- tegen. De waarschuwing zelf staat er los van en is niet uit te zetten — die is
	--- er juist gekomen omdat hij ontbrak.
	Toggle("mh_zoneGateBlock", "SET_ZONEGATE_BLOCK_TITLE", "SET_ZONEGATE_BLOCK_DESC", function()
		return ns.IsZoneGateBlockEnabled and ns.IsZoneGateBlockEnabled()
	end, function(v)
		if ns.SetZoneGateBlockEnabled then ns.SetZoneGateBlockEnabled(v) end
	end, false) -- expliciete default (uit); niet de toevallige login-waarde (F4.6)
	-- `/mh arrow yield` (command audit, 6 Oct 2026). Only means something with WaypointUI; the tip says so.
	Toggle("mh_arrowYield", "SET_ARROWYIELD_TITLE", "SET_ARROWYIELD_DESC", function()
		return ns.db and ns.db.arrowYieldWaypointUI == true
	end, function(v)
		ns.db = ns.db or {}
		ns.db.arrowYieldWaypointUI = v and true or nil
	end)
	-- Rob, 17 Nov 2026: "Doe inderdaad maar C met als standaard A" — a switch, ON by default: while the Forever Leveling
	-- Guide runs a travel route, MH sets no pin and draws no arrow (Core.lua ns.ArrowYieldsToForeverGuide). Same as
	-- /mh arrow guide. Only means something with that guide loaded; the tip says so.
	Toggle("mh_arrowYieldFGuide", "SET_ARROWGUIDE_TITLE", "SET_ARROWGUIDE_DESC", function()
		return not (ns.db and ns.db.arrowYieldForeverGuide == false)
	end, function(v)
		ns.db = ns.db or {}
		-- 18 Nov 2026: was `(not v) and false or nil` = always nil in Lua, so this switch could not be turned off.
		if v then
			ns.db.arrowYieldForeverGuide = nil
		else
			ns.db.arrowYieldForeverGuide = false
		end
	end, true)
	-- Rob, 17 Oct 2026: "een schakelaar 'geen vluchtmeesters in routes'". Off = what everyone has now (a flight master
	-- only when it clearly saves time, TravelRoute.lua FlightLeg), so an update changes nothing under anyone's hands.
	Toggle("mh_routeNoFlightMasters", "SET_ROUTE_NOFP_TITLE", "SET_ROUTE_NOFP_DESC", function()
		return ns.db and ns.db.routeNoFlightMasters == true
	end, function(v)
		ns.db = ns.db or {}
		ns.db.routeNoFlightMasters = v and true or nil
	end, false)
	-- 6 Dec 2026, punt V (Rob: "Ja."): the flight countdown + learned flight times on the flight map, now in Midnight
	-- too (ForeverFlightTimer.lua + FlightTripsMidnight.lua). On by default. Forever has its own switch in Quiet helpers.
	if not ns.IS_FOREVER then
		Toggle("mh_flightTimer", "FFLY_SW", "FFLY_SW_DESC_MN", function()
			return ns.IsForeverFlightTimerOn and ns.IsForeverFlightTimerOn()
		end, function(v)
			if ns.SetForeverFlightTimer then ns.SetForeverFlightTimer(v) end
		end, true)
	end

	----------------------------------------------------------------
	-- Venster & weergave
	----------------------------------------------------------------
	Header("SET_SEC_WINDOW")
	Toggle("mh_openLogin", "SETTINGS_OPEN_ON_LOGIN", "SET_OPENLOGIN_DESC", function()
		return ns.db and ns.db.ui and ns.db.ui.openOnLogin
	end, function(v)
		if ns.db and ns.db.ui then ns.db.ui.openOnLogin = v end
	end, false) -- expliciete default (uit); niet de toevallige login-waarde (F4.6)
	if ns.IS_FOREVER then
		-- 17 Nov 2026 (Rob: "Allebei", the blessing tip first): a paladin sees which blessing fits the player under the
		-- mouse, in the tooltip. Off by default. Same as /mh blesstip on|off.
		Toggle("mh_foreverBlessTip", "SET_BLESSTIP_TITLE", "SET_BLESSTIP_DESC", function()
			return ns.db and ns.db.foreverBlessTip == true
		end, function(v)
			ns.db = ns.db or {}
			ns.db.foreverBlessTip = v and true or nil
		end, false)
	end
	-- 9 Oct 2026 (Rob at the AH): a button on the auction house window that opens the shopping lists. On by default.
	Toggle("mh_ahShopButton", "SET_AHSHOP_TITLE", "SET_AHSHOP_DESC", function()
		return ns.IsAhShopButtonEnabled and ns.IsAhShopButtonEnabled()
	end, function(v)
		if ns.SetAhShopButtonEnabled then ns.SetAhShopButtonEnabled(v) end
	end, true)
	-- 26 Oct 2026 (Rob: "Alles"): a shopping-list row click fills the amount into Blizzard's buy screen
	-- (RaidShoppingList.lua, PresetQuantity). On by default; nil = on, false = off.
	Toggle("mh_ahPresetQty", "SET_AHQTY_TITLE", "SET_AHQTY_DESC", function()
		return not (ns.db and ns.db.ahPresetQuantity == false)
	end, function(v)
		-- 18 Nov 2026: was `(not v) and false or nil` = always nil in Lua, so this switch could not be turned off.
		if ns.db then
			if v then
				ns.db.ahPresetQuantity = nil
			else
				ns.db.ahPresetQuantity = false
			end
		end
	end, true)
	-- 2 Oct 2026, from the survey: "make the weekly plan … tailored … i like to play solo mostly".
	-- Hides the Mythic+ and Raids blocks on Home; a grey line says they are hidden and where.
	Toggle("mh_homeSolo", "SET_HOMESOLO_TITLE", "SET_HOMESOLO_DESC", function()
		return ns.IsHomeSoloMode and ns.IsHomeSoloMode()
	end, function(v)
		if ns.SetHomeSoloMode then ns.SetHomeSoloMode(v) end
	end, false)
	-- 27 Nov 2026 (Rob: one window at a time, choice B): off = opening a window closes the others (WindowStack.lua).
	Toggle("mh_windowsSeveral", "SET_WINSEVERAL_TITLE", "SET_WINSEVERAL_DESC", function()
		return ns.AreSeveralWindowsKept and ns.AreSeveralWindowsKept()
	end, function(v)
		if ns.SetSeveralWindowsKept then ns.SetSeveralWindowsKept(v) end
	end, false)
	-- 30 Oct 2026 (Rob): window place and size per character; off = shared by every character (DialogPopup.lua).
	Toggle("mh_windowsPerChar", "SET_WINPERCHAR_TITLE", "SET_WINPERCHAR_DESC", function()
		return ns.AreWindowsPerCharacter and ns.AreWindowsPerCharacter()
	end, function(v)
		if ns.SetWindowsPerCharacter then ns.SetWindowsPerCharacter(v) end
	end, false)
	Toggle("mh_compact", "SETTINGS_COMPACT_MODE", "SET_COMPACT_DESC", function()
		return ns.IsCompactModeEnabled and ns:IsCompactModeEnabled()
	end, function(v)
		if ns.SetCompactModeEnabled then ns:SetCompactModeEnabled(v, true) end
	end, false) -- expliciete default (uit); niet de toevallige login-waarde (F4.6)
	-- 4.0: de weg terug naar de 3.x-look (Spec 37 §6a). "Aanbevolen" zet hem uit = nieuwe look.
	Toggle("mh_classicLook", "SETTINGS_CLASSIC_LOOK", "SETTINGS_CLASSIC_LOOK_TT", function()
		return ns.IsClassicLookEnabled and ns:IsClassicLookEnabled()
	end, function(v)
		if ns.SetClassicLookEnabled then ns:SetClassicLookEnabled(v) end
	end, false)
	Toggle("mh_minimapIcon", "SETTINGS_MINIMAP_ICON", "SETTINGS_MINIMAP_ICON_TT", function()
		return ns.IsMinimapIconShown and ns.IsMinimapIconShown()
	end, function(v)
		if ns.SetMinimapIconShown then ns.SetMinimapIconShown(v) end
	end, true)
	Slider("mh_fontScale", "SETTINGS_TEXT_SIZE_LABEL", "SETTINGS_TEXT_SIZE_DESC", 0.8, 1.6, 0.1, function()
		return ns.GetContentFontScale and ns.GetContentFontScale()
	end, function(v)
		if ns.ApplyContentFontScale then ns.ApplyContentFontScale(v) end
	end, function(v)
		return ("%d%%"):format(math.floor(v * 100 + 0.5))
	end, 1.0)
	-- 12 dec 2026 (checkup M3): the window size Shift+scroll sets (UI.lua, ns.db.ui.scale, 50-300%) gets a slider too.
	-- Back to 100% = Ctrl+click the row (the page's own "back to recommended"); Recommended-for-all leaves it alone.
	Slider("mh_windowScale", "SET_WINSCALE_TITLE", "SET_WINSCALE_DESC", 0.5, 3.0, 0.05, function()
		return ns.db and ns.db.ui and ns.db.ui.scale or 1
	end, function(v)
		if ns.SetMainWindowScale then ns.SetMainWindowScale(v, true) end
	end, function(v)
		return ("%d%%"):format(math.floor(v * 100 + 0.5))
	end, 1.0)
	Dropdown("mh_guideMode", "SETTINGS_GUIDE_LABEL", "SETTINGS_HINT", "auto", {
		{ value = "auto", labelKey = "SETTINGS_GUIDE_MODE_AUTO" },
		{ value = "always", labelKey = "SETTINGS_GUIDE_MODE_ALWAYS" },
		{ value = "hidden", labelKey = "SETTINGS_GUIDE_MODE_HIDDEN" },
	}, function()
		return ns.GetGuideVisibilityMode and ns:GetGuideVisibilityMode()
	end, function(v)
		if ns.SetGuideVisibilityMode then ns:SetGuideVisibilityMode(v) end
	end, "auto")
	-- (4.0: de beta-tab-vinkjes — master + Codex/Basics/Guide/Macros/Academy — zijn opgegaan in
	-- de subcategorie "Screens": één schakelaar per scherm. Core.lua-migratie v2 zet wie er een
	-- uit had staan over naar ui.hiddenScreens.)

	----------------------------------------------------------------
	-- Great Vault
	----------------------------------------------------------------
	Header("SET_CAT_VAULT")
	local vaultSubs = {
		{ var = "mh_vaultEnabled", key = "enabled", name = "SETTINGS_VAULT_REMINDER_ENABLED" },
		-- K4 (12 dec 2026, Rob: "Alleen popup + icoon (Aanbevolen)"): chat and pulse recommended off.
		{ var = "mh_vaultChat", key = "chat", name = "SETTINGS_VAULT_REMINDER_CHAT", rec = false },
		{ var = "mh_vaultMinimap", key = "minimap", name = "SETTINGS_VAULT_REMINDER_MINIMAP" },
		{ var = "mh_vaultPing", key = "ping", name = "SETTINGS_VAULT_REMINDER_PING", rec = false },
		{ var = "mh_vaultPopup", key = "popup", name = "SETTINGS_VAULT_REMINDER_POPUP" },
	}
	for _, sub in ipairs(vaultSubs) do
		local vKey = sub.key
		local rec = sub.rec ~= false
		Toggle(sub.var, sub.name, sub.name .. "_TT", function()
			local vs = ns.GetVaultReminderSettings and ns.GetVaultReminderSettings() or {}
			-- A missing key reads as its start value (chat and pulse off since K4).
			if vs[vKey] == nil then
				return rec
			end
			return vs[vKey] ~= false
		end, function(v)
			if ns.SetVaultReminderOption then ns.SetVaultReminderOption(vKey, v) end
		end, rec)
	end
	Toggle("mh_vaultBlizzard", "SETTINGS_VAULT_ADVISOR_SHOW_BLIZZARD", "SETTINGS_VAULT_ADVISOR_SHOW_BLIZZARD_TT", function()
		local vas = ns.GetVaultAdvisorSettings and ns.GetVaultAdvisorSettings() or {}
		return vas.showBlizzardPanel ~= false
	end, function(v)
		if ns.SetVaultAdvisorOption then ns.SetVaultAdvisorOption("showBlizzardPanel", v) end
		if ns.RefreshBlizzardVaultBanner then ns.RefreshBlizzardVaultBanner() end
	end, true)
	Toggle("mh_vaultPawn", "SETTINGS_VAULT_ADVISOR_USE_PAWN", "SETTINGS_VAULT_ADVISOR_USE_PAWN_TT", function()
		local vas = ns.GetVaultAdvisorSettings and ns.GetVaultAdvisorSettings() or {}
		return vas.usePawn ~= false
	end, function(v)
		if ns.SetVaultAdvisorOption then ns.SetVaultAdvisorOption("usePawn", v) end
	end, true)
	Dropdown("mh_vaultProfile", "SETTINGS_VAULT_ADVISOR_PROFILE_LABEL", "SET_VAULTPROFILE_DESC", "auto", {
		{ value = "auto", labelKey = "SETTINGS_VAULT_ADVISOR_PROFILE_AUTO" },
		{ value = "raid", labelKey = "SETTINGS_VAULT_ADVISOR_PROFILE_RAID" },
		{ value = "mplus", labelKey = "SETTINGS_VAULT_ADVISOR_PROFILE_MPLUS_BTN" },
	}, function()
		local vas = ns.GetVaultAdvisorSettings and ns.GetVaultAdvisorSettings() or {}
		return vas.profileMode or "auto"
	end, function(v)
		if ns.SetVaultAdvisorOption then ns.SetVaultAdvisorOption("profileMode", v) end
		if ns.RefreshBlizzardVaultBanner then ns.RefreshBlizzardVaultBanner() end
	end, "auto")

	----------------------------------------------------------------
	-- Geavanceerd
	----------------------------------------------------------------
	Header("SET_CAT_ADVANCED")
	-- 9 Oct 2026 (idea B4): the two keybind-layout switches that only had a slash command (/mh sba, /mh mouse fill;
	-- sweep of SettingsDefs vs Core.lua). Same fields as the commands; both take effect after /reload + /mh apply.
	-- /mh kicks alert stays slash-only on purpose: on 12.1 it shows nothing (InterruptScore.lua:30-33).
	Toggle("mh_sbaForce", "SET_SBA_TITLE", "SET_SBA_DESC", function()
		return ns.db and ns.db.sbaForce == true
	end, function(v)
		ns.db = ns.db or {}
		ns.db.sbaForce = v and true or false
		ns.db.sbaOff = not ns.db.sbaForce
	end, false)
	Toggle("mh_mouseOverflow", "SET_MOUSEFILL_TITLE", "SET_MOUSEFILL_DESC", function()
		return ns.db and ns.db.mouseOverflow == true
	end, function(v)
		ns.db = ns.db or {}
		ns.db.mouseOverflow = v and true or false
	end, false)
	-- 10 Oct 2026 (idea B4): /mh mouse 0-6 had no button. Only used with the switch above on and no measured mouse
	-- (KeybindSchema.lua: Keybind_MouseKeysInPlay); empty means none, so the slider shows 0 then.
	Slider("mh_mouseButtons", "SET_MOUSECOUNT_TITLE", "SET_MOUSECOUNT_DESC", 0, 6, 1, function()
		return tonumber(ns.db and ns.db.mouseButtonCount) or 0
	end, function(v)
		ns.db = ns.db or {}
		ns.db.mouseButtonCount = math.max(0, math.min(6, math.floor((tonumber(v) or 0) + 0.5)))
	end, function(v)
		return tostring(math.floor((tonumber(v) or 0) + 0.5))
	end)
	Toggle("mh_debug", "SET_ADV_DEBUG", "SET_ADV_DEBUG_DESC", function()
		return ns.db and ns.db.ui and ns.db.ui.debug
	end, function(v)
		if ns.db and ns.db.ui then ns.db.ui.debug = v and true or nil end
	end, false)

	-- 3 Nov 2026 (search plan step 6, Rob: "doe alle drie"): which setting only does something while another is on.
	-- MH's own page dims such a row and says why in its tooltip, instead of hiding it. Each pair is MEASURED in the
	-- module, not guessed from the names: the child is read only after the parent's own check returned.
	--   CombatSafety.lua:653 + :817 · ActionPrompt.lua:465 (UpdateDispel runs only from Update) · Rares.lua:3164
	--   · DelveItemsPopup.lua:465 · RunScorecard.lua:132 · TankPullSummary.lua:208 · DurabilityWarn.lua:160
	--   · GroupRezLust.lua:721 · VaultReminder.lua:208/240/262/343.
	-- Left out on purpose: the mouse-button count (KeybindSchema.lua:656 reads it without the overflow switch).
	local PARENT = {
		mh_csSpeak = "mh_combatSafety", mh_csBars = "mh_combatSafety", mh_csImportant = "mh_combatSafety",
		mh_actionPromptSound = "mh_actionPrompt",
		mh_rareSound = "mh_rareAlert", mh_rareOnlyRoute = "mh_rareAlert",
		mh_toastBounty = "mh_toasts",
		mh_scorecardDetail = "mh_runScorecard",
		mh_pullSummaryBoss = "mh_pullSummary", mh_pullSummaryPopup = "mh_pullSummary",
		mh_durabilityLimit = "mh_durabilityWarn",
		mh_rezLustKeyRaid = "mh_rezLust",
		mh_vaultChat = "mh_vaultEnabled", mh_vaultMinimap = "mh_vaultEnabled",
		mh_vaultPing = "mh_vaultEnabled", mh_vaultPopup = "mh_vaultEnabled",
		mh_infoBarQuests = "mh_infoBar", mh_infoBarRested = "mh_infoBar",
		mh_infoBarLevel = "mh_infoBar", mh_infoBarGear = "mh_infoBar", mh_infoBarBags = "mh_infoBar",
		mh_infoBarGold = "mh_infoBar", mh_infoBarCoords = "mh_infoBar", mh_infoBarFps = "mh_infoBar",
		mh_infoBarPing = "mh_infoBar", mh_infoBarFight = "mh_infoBar", mh_infoBarSize = "mh_infoBar",
	}
	-- 3 Nov 2026 (preview plan steps 1-2, Rob: "Stap 1 en 2"): settings whose effect MH can show on demand. Each
	-- calls a test that already exists and goes through the real path, so what you see is what the game shows (and
	-- nothing is saved or awarded). Read in the code before wiring: NativeArrow.lua:875, CombatSafety.lua:709 (a
	-- toggle, also speaks the sample when speech is on), ActionPrompt.lua:364, AccessibleAlerts.lua:117,
	-- Rares.lua:3279, ShardCapAlert.lua:114, RunScorecard.lua:186, DurabilityWarn.lua:221, GroupRezLust.lua:880.
	-- Left out: ConsumableReadyTest (really sends an addon whisper), RunDispelTest and TestZoneLevelToast (developer
	-- output in chat). `auto` = shown by itself the moment the switch is turned ON (step 2); never on turning off.
	local function arrow() if ns.PreviewNativeArrow then ns.PreviewNativeArrow(3) end end
	local function cast() if ns.TestCombatSafety then ns.TestCombatSafety() end end
	local function promptSound() if ns.PreviewActionPromptSound then ns.PreviewActionPromptSound() end end
	local function bigAlert() if ns.ShowAccessibleAlertTest then ns.ShowAccessibleAlertTest() end end
	-- Step 3 (3 Nov 2026, Rob: "verder met stap 3"): two previews step through their own situations, one per click.
	-- Only where the situations are MH's own (a delve result, our rare card), never a faked client state (CLAUDE.md:
	-- "verzin geen toestand die de client zelf maakt"). Rare: nearby (zone default) / arrived, with a hint (Szarith,
	-- whose card carries RARE_SZARITH_HINT). Delve notice: record / slower / first time / equal (RunScorecard.lua).
	local rareStep, cardStep = 0, 0
	local function rare()
		rareStep = rareStep % 2 + 1
		if ns.TestRareAlert then ns.TestRareAlert(rareStep == 2 and "szarith" or nil) end
	end
	local function shard() if ns.TestShardCapAlert then ns.TestShardCapAlert() end end
	local CARD_KINDS = { "record", "slower", "first", "equal" }
	local function scorecard()
		cardStep = cardStep % #CARD_KINDS + 1
		if ns.TestRunScorecard then ns.TestRunScorecard(CARD_KINDS[cardStep]) end
	end
	local function durability() if ns.DurabilityCommand then ns.DurabilityCommand("test") end end
	local function rezLust() if ns.RezLustCommand then ns.RezLustCommand("test") end end
	local PREVIEW = {
		mh_arrowSize = { arrow }, mh_arrowMeters = { arrow },
		mh_combatSafety = { cast }, mh_csBars = { cast }, mh_csSpeak = { cast },
		mh_actionPromptSound = { promptSound },
		mh_accessAlert = { bigAlert, auto = true },
		mh_rareAlert = { rare, auto = true }, mh_rareSound = { rare },
		mh_shardCap = { shard, auto = true },
		mh_runScorecard = { scorecard }, mh_scorecardDetail = { scorecard }, mh_delveRecordNotice = { scorecard, auto = true },
		mh_durabilityWarn = { durability }, mh_durabilityLimit = { durability },
		mh_rezLust = { rezLust, auto = true }, mh_rezLustKeyRaid = { rezLust },
	}
	for _, sec in ipairs(list) do
		for _, d in ipairs(sec.items) do
			d.parent = PARENT[d.var]
			local p = PREVIEW[d.var]
			if p then
				d.preview, d.autoPreview = p[1], p.auto or nil
				d.previewCycle = (p[1] == rare or p[1] == scorecard) or nil
			end
		end
	end

	return list
end

--- 🧩 WoW Forever (16 Nov 2026, Rob via sparring: "a en ja"): settings that do NOTHING there are left out, and a
--- section left empty goes with them. Measured that day (mh-research, spot-checked in the toc): the file behind each
--- of these is not in MidnightHelper_Camelot.toc, or the code never reaches it on Forever (sidePanels: nothing attaches
--- a panel; homeSolo: the Forever start page returns before it; guideMode: no guide tab; toasts: nothing but the test
--- button makes one; accessAlert: its only spell is a retail M+ debuff). The 11 "weet niet" stay until Rob tests them
--- (TESTLIJST 16 nov). Retail unchanged.
local FOREVER_HIDDEN = {
	-- Combat warnings
	mh_partyTargets = true, mh_deathAutoOpen = true, mh_deathCardSec = true, mh_actionPrompt = true,
	mh_actionPromptSound = true, mh_dispelAlert = true,
	-- Gear
	mh_lootTips = true, mh_bagArrows = true,
	-- Alerts & popups
	mh_accessAlert = true, mh_rareAlert = true, mh_rareSound = true, mh_rareOnlyRoute = true, mh_shardCap = true,
	mh_apConsumables = true, mh_toasts = true, mh_toastBounty = true, mh_openablesSound = true, mh_delvePopupAuto = true,
	mh_runScorecard = true, mh_scorecardDetail = true, mh_delveRecordNotice = true,
	-- Dungeon help
	mh_pullSummary = true, mh_pullSummaryBoss = true, mh_pullSummaryPopup = true, mh_liveTips = true, mh_bossAuto = true,
	mh_bossAutoRitual = true, mh_bossAutoRaid = true, mh_delveCoachAuto = true, mh_codexAdvice = true, mh_gameNews = true,
	mh_labHexmaskHint = true, mh_labSplits = true, mh_delveBossCard = true, mh_delveRoomBossAuto = true,
	mh_combatLogLamp = true, mh_bossModel = true, mh_bossSpotlight = true, mh_bossShortTips = true,
	mh_bossDiffFilter = true, mh_bossScale = true, mh_consReady = true, mh_durabilityWarn = true,
	mh_durabilityLimit = true, mh_rezLust = true, mh_rezLustKeyRaid = true,
	-- On-screen buttons
	mh_openables = true, mh_dailyTip = true, mh_sidePanels = true,
	-- Route arrow
	mh_zoneGateBlock = true, mh_routeNoFlightMasters = true,
	-- Window & display
	mh_ahShopButton = true, mh_ahPresetQty = true, mh_homeSolo = true, mh_guideMode = true,
	-- Vault
	mh_vaultEnabled = true, mh_vaultChat = true, mh_vaultMinimap = true, mh_vaultPing = true, mh_vaultPopup = true,
	mh_vaultBlizzard = true, mh_vaultPawn = true, mh_vaultProfile = true,
}
ns._mhForeverHiddenSettings = FOREVER_HIDDEN -- 63 entries

local function DropForForever(list)
	local out = {}
	for _, sec in ipairs(list) do
		local items = {}
		for _, d in ipairs(sec.items) do
			if not FOREVER_HIDDEN[d.var] then
				items[#items + 1] = d
			end
		end
		if #items > 0 then
			sec.items = items
			out[#out + 1] = sec
		end
	end
	return out
end

--- The sections of Blizzard's main Midnight Helper category, in order. Built once, on first call.
function ns.GetSettingsDefs()
	if not defs then
		defs = Build()
		if ns.IS_FOREVER then
			defs = DropForForever(defs)
		end
	end
	return defs
end
