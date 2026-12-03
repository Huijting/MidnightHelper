local _, ns = ...

--[[
	GameNews.lua — "In the game now": short notes about things Blizzard changed or broke this week,
	shown at the top of This Week (HomeDashboard). Rob, 20 Oct 2026: "Begin met C: het spelnieuws-blokje
	in het spel, met einddatum per melding" — the in-game twin of the site's #now block.

	Every note carries its own end time (server epoch, UTC) and disappears by itself after it. That is
	the point: until now a temporary sentence (Fabled, the Voidcore bug) had to be removed by hand, and a
	forgotten one keeps telling players something that stopped being true.

	⚠️ An end time is either a measured deadline (Fabled: Blizzard's blue post) or a RE-CHECK date for
	"until Blizzard fixes it" notes. A re-check date is not knowledge: when it passes the note goes quiet,
	and the handoff says to look again. Better silent than stale.

	/mh news prints every note with its decision and the reason (CLAUDE.md: a module that can stay silent
	gets a way to see that it did).

	Public:
	  ns.GetGameNewsSteps() -> array of { text, color } (empty when off or nothing is current)
	  ns.PrintGameNews()
	  ns.IsGameNewsEnabled() / ns.SetGameNewsEnabled(on)
]]

-- UTC epochs. 2026-01-01 00:00 UTC = 1767225600.
local US_TUE_27_OCT = 1793109600 -- Tue 27 Oct 2026 14:00 UTC (US weekly maintenance, 07:00 PDT)
local EU_WED_28_OCT = 1793156400 -- Wed 28 Oct 2026 03:00 UTC (EU weekly maintenance, 04:00 CET)
local RECHECK_4_NOV = 1793750400 -- Wed 4 Nov 2026 00:00 UTC: re-check date, not a known fix date

--- @class GameNewsItem
--- id: short name for /mh news
--- key: locale key; a %d in it is filled with the days left
--- ends: { default = epoch, [regionID] = epoch } (GetCurrentRegion: 1 US, 2 KR, 3 EU, 4 TW, 5 CN)
--- minLevel: hide below this level (nil = everyone)
ns.GAME_NEWS = {
	--- Fabled Kindo'jan (64039), extended to the maintenance of the week of 27 Oct (blue post, data watcher
	--- 20 Oct 2026). EU end without an hour from Blizzard -> the Wednesday maintenance (Icy Veins: "28th for EU").
	--- id "fabled2" since 20 Oct 2026: the note now also names the mount (63715, Season 2 only; 2 mh-research rounds),
	--- a real news change, so the button lights up again for anyone who clicked "fabled" away.
	{ id = "fabled2", key = "NEWS_FABLED_KINDOJAN_FMT", minLevel = 90,
		ends = { default = US_TUE_27_OCT, [3] = EU_WED_28_OCT } },
	--- Nebulous Voidcore "Current Season Maximum" jumps (Drahtz, 15 Oct 2026: fix in the works).
	{ id = "voidcore", key = "NEWS_VOIDCORE_BUG", minLevel = 90, ends = { default = RECHECK_4_NOV } },
	--- Valeera takes more damage than intended (12.1.5 Known Issues, topic 2381312, 16 Oct 2026).
	{ id = "valeera", key = "NEWS_VALEERA_DAMAGE", ends = { default = RECHECK_4_NOV } },

	--- 3 Dec 2026, December events (Rob via sparring: "Doe alle vijf stappen maar"; IDEEEN "Midnight-spelers tevreden
	--- houden" point 3). MEASURED that day in the LIVE client data (wago Holidays, build 12.1.7.71263):
	---   Delves Bonus Event (HolidayNames 442): row 1559 (region 961 = Americas) 2026-12-15 07:00, row 1560 (region 4 =
	---     Europe) 2026-12-16 05:00, 167 hours. Description 467: delves and The Labyrinth of Kindo'jan give more rewards.
	---   Midnight Dungeon Event (459): row 1802 2026-12-22 07:00, row 1803 2026-12-23 05:00, 167 hours. Description 510:
	---     the final boss of each Midnight dungeon gives an extra item.
	---   Feast of Winter Veil (14): row 141, every year 15 Dec 10:00 realm time, 432 hours (= 2 Jan 10:00).
	--- AFGELEID: the hours as UTC (Americas 07:00 Pacific = 15:00 UTC, Europe 05:00 CET = 04:00 UTC, the holiday
	--- 10:00 realm time). Only the shown dates matter to the player; a few hours off at the edges is harmless.
	--- starts + lead: the note appears `lead` seconds before the start ("from … to …"), and goes at the end.
	{ id = "ev_delves_dec26", key = "NEWS_EV_DELVES_FMT", lead = 7 * 86400,
		starts = { default = 1797393600, [1] = 1797346800 }, ends = { default = 1797994800, [1] = 1797948000 },
		days = { default = { 16, 12, 23, 12 }, [1] = { 15, 12, 22, 12 } } },
	{ id = "ev_middungeon_dec26", key = "NEWS_EV_MIDDUNGEON_FMT", lead = 7 * 86400,
		starts = { default = 1797998400, [1] = 1797951600 }, ends = { default = 1798599600, [1] = 1798552800 },
		days = { default = { 23, 12, 30, 12 }, [1] = { 22, 12, 29, 12 } } },
	{ id = "ev_winterveil_26", key = "NEWS_EV_WINTERVEIL_FMT", lead = 7 * 86400,
		starts = { default = 1797325200, [1] = 1797357600 }, ends = { default = 1798880400, [1] = 1798912800 },
		days = { default = { 15, 12, 2, 1 } } },

	--- 3 Dec 2026, Talebound (Rob via Sparring 03-12: "Hé jongens, er is dus ook Tailbound, en dit is wat de bedoeling is
	--- van Tailbound, en dat kan je doen." + "de waarschuwing over de reservekopie mag er ook in"). Explanation only, no
	--- Talebound feature. Facts: two research rounds (A Sonnet, B Opus; B's text used). Sources B: Blizzard News 24316569
	--- (17 Nov), content update notes 30 Nov, DB2 GlobalStrings 60414/60416/60417 (12.1.7.71263), Wowhead Talebound guide
	--- (2 Dec), Blizzard Known Issues 2435304 (2 Dec), Wowhead 384049, forum 2437365 (3 Dec). One short line each; a
	--- click opens the rest (moreKey). Two notes on purpose: the warning goes when Blizzard fixes the bug, the
	--- explanation stays.
	--- ⚠️ Both end times are RE-CHECK dates, not known dates: no end date for Talebound was announced, and the layout/
	--- keybind/macro loss was not fixed on 3 Dec. When the warning's date passes, look again (fixed → leave it ended;
	--- not fixed → new date, same id).
	{ id = "talebound", key = "NEWS_TALEBOUND", moreKey = "NEWS_TALEBOUND_MORE",
		ends = { default = 1799798400 } }, -- Wed 13 Jan 2027 00:00 UTC, re-check
	{ id = "talebound_backup", key = "NEWS_TALEBOUND_BACKUP", moreKey = "NEWS_TALEBOUND_BACKUP_MORE",
		ends = { default = 1797379200 } }, -- Wed 16 Dec 2026 00:00 UTC, re-check
}

local function DB()
	ns.db = ns.db or {}
	ns.db.gameNews = ns.db.gameNews or {}
	return ns.db.gameNews
end

function ns.IsGameNewsEnabled()
	return DB().off ~= true
end

function ns.SetGameNewsEnabled(on)
	DB().off = (not on) and true or nil
	if ns.RefreshHomePanel then
		pcall(ns.RefreshHomePanel)
	end
	if ns._mhRefreshNewsBtn then
		pcall(ns._mhRefreshNewsBtn)
	end
end

local function Now()
	return (GetServerTime and GetServerTime()) or time()
end

local function Region()
	return GetCurrentRegion and GetCurrentRegion() or 0
end

local function EndFor(item)
	local e = item.ends or {}
	return e[Region()] or e.default
end

local function StartFor(item)
	local s = item.starts
	return s and (s[Region()] or s.default) or nil
end

--- @return boolean show, string reason, number|nil daysLeft
local function Decide(item)
	local now, ends = Now(), EndFor(item)
	if not ends then
		return false, "no end time", nil
	end
	if now >= ends then
		return false, "ended " .. date("!%Y-%m-%d %H:%M UTC", ends), nil
	end
	local starts = StartFor(item)
	if starts and now < starts - (item.lead or 0) then
		return false, "shows from " .. date("!%Y-%m-%d %H:%M UTC", starts - (item.lead or 0)), nil
	end
	local level = UnitLevel and UnitLevel("player") or 0
	if item.minLevel and level < item.minLevel then
		return false, ("level %d < %d"):format(level, item.minLevel), nil
	end
	return true, "until " .. date("!%Y-%m-%d %H:%M UTC", ends), math.ceil((ends - now) / 86400)
end

--- "16 Dec" in the player's language: NEWS_DATE_FMT holds {d} and {m}, so each pack picks its own order.
local function DayText(d, m)
	return (ns:L("NEWS_DATE_FMT"):gsub("{d}", tostring(d)):gsub("{m}", ns:L("NEWS_MON_" .. m)))
end

local function TextFor(item, days)
	local text = ns:L(item.key)
	if item.days then
		local dd = item.days[Region()] or item.days.default
		-- {lab}: the Labyrinth's client name from the delve list (DELVE_NAME_LABYRINTH, measured per pack).
		return (text:format(DayText(dd[1], dd[2]), DayText(dd[3], dd[4])):gsub("{lab}", ns:L("DELVE_NAME_LABYRINTH")))
	end
	if text:find("%%d") then
		text = text:format(days or 1)
	end
	return text
end

function ns.GetGameNewsSteps()
	local steps = {}
	if not ns.IsGameNewsEnabled() then
		return steps
	end
	for _, item in ipairs(ns.GAME_NEWS) do
		local ok, show, _, days = pcall(Decide, item)
		if ok and show then
			local st = { id = item.id, text = TextFor(item, days), color = "warn" }
			if item.moreKey then
				-- A short line the player can click open (Talebound, 3 Dec 2026): `more` is the rest, `open` whether
				-- this player has it open right now. HomeDashboard and the Overview card draw both the same way.
				st.more = ns:L(item.moreKey)
				st.open = DB().open and DB().open[item.id] or false
				st.onClick = function()
					ns.ToggleGameNewsMore(item.id)
				end
			end
			steps[#steps + 1] = st
		end
	end
	return steps
end

--- Opens or closes the rest of a note with a moreKey, then redraws the pages that show the notes.
function ns.ToggleGameNewsMore(id)
	local d = DB()
	d.open = d.open or {}
	d.open[id] = (not d.open[id]) and true or nil
	if ns.RefreshHomePanel then
		pcall(ns.RefreshHomePanel)
	end
	if ns.RefreshOverviewPanel then
		pcall(ns.RefreshOverviewPanel)
	end
end

--- The line as shown: the note plus a [+] or [-] when it has more to read.
function ns.GameNewsLineText(st)
	if not st.more then
		return st.text or ""
	end
	return (st.text or "") .. (st.open and "  [-]" or "  [+]")
end

--- "Seen" (Rob, 20 Oct 2026: "op het moment dat ik hem aangeklikt heb, dat hij dan vervaagt … tot de volgende echte
--- nieuwsupdate"). Per account: a click on the News button marks every note shown right now as seen; the button goes
--- quiet until a note with an id it has not seen appears. 📌 So a note whose MEANING changes needs a new id (e.g.
--- "voidcore2"); fixing a typo can keep the old one.
local function Seen()
	local d = DB()
	d.seen = d.seen or {}
	return d.seen
end

--- @return number unseen  current notes the player has not clicked away yet
function ns.GetGameNewsUnseenCount()
	local seen, n = Seen(), 0
	for _, st in ipairs(ns.GetGameNewsSteps()) do
		if st.id and not seen[st.id] then
			n = n + 1
		end
	end
	return n
end

function ns.MarkGameNewsSeen()
	local seen = Seen()
	for _, st in ipairs(ns.GetGameNewsSteps()) do
		if st.id then
			seen[st.id] = true
		end
	end
	if ns._mhRefreshNewsBtn then
		pcall(ns._mhRefreshNewsBtn)
	end
end

function ns.ResetGameNewsSeen()
	DB().seen = nil
	if ns._mhRefreshNewsBtn then
		pcall(ns._mhRefreshNewsBtn)
	end
	print("|cff8fd3ffMidnight Helper|r — news: every note is unseen again.")
end

function ns.PrintGameNews()
	print(("|cff8fd3ffMidnight Helper — In the game now|r (%s, region %s, now %s)"):format(
		ns.IsGameNewsEnabled() and "on" or "|cffff5040off in settings|r", tostring(Region()),
		date("!%Y-%m-%d %H:%M UTC", Now())))
	for _, item in ipairs(ns.GAME_NEWS) do
		local ok, show, reason = pcall(Decide, item)
		local state = not ok and "|cffff5040error|r" or (show and "|cff40c040shown|r" or "|cff9d9d9dhidden|r")
		local seenTxt = Seen()[item.id] and " |cff9d9d9d(seen)|r" or ""
		print(("   %-9s %s%s — %s"):format(item.id, state, seenTxt, ok and reason or tostring(show)))
	end
	print("   |cff9d9d9d/mh news reset = mark every note unseen again (the button turns orange)|r")
end
