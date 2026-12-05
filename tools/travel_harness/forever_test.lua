-- Headless checks for the WoW Forever travel planner (Modules/ForeverTravel.lua), 5 Dec 2026.
--   lua tools/travel_harness/forever_test.lua   → prints each check, exits 1 on any failure
-- Like test.lua the world is a FIXTURE: real Forever uiMap ids, invented sizes and places. It proves the LOGIC (when the
-- Hearthstone is a step on your own map), not that a coordinate is right in the game. That is Rob's /reload.
-- Why it exists: Rob 5 Dec 2026 in Durotar (Rogue 10, Hearthstone in Razor Hill): "Ga maar 977 meter lopen". Rob chose
-- "b": the Hearthstone on your own map only when walking is more than 3 minutes longer.
local SCR = arg[0]:match("(.*[/\\])") or "./"
dofile(SCR .. "world.lua")
local REPO = os.getenv("MH_REPO") or (SCR .. "../..")

-- Forever maps (ids GEMETEN in ForeverTravel.lua's MAP table; sizes and places are fixture values).
W.M[1414] = { "Kalimdor", 947, 2, 1, -12000, -12000, 24000, 24000 }
W.M[1411] = { "Durotar", 1414, 3, 1, 0, 0, 8000, 8000 }
W.M[1454] = { "Orgrimmar", 1411, 4, 1, 1500, 200, 2000, 2000 }
W.M[1450] = { "Moonglade", 1414, 3, 1, -3000, -9000, 1500, 1500 }

local Stub
Stub = setmetatable({}, {
	__index = function()
		return Stub
	end,
	__call = function()
		return Stub
	end,
	__newindex = function() end,
})
local loading = true
setmetatable(_G, {
	__index = function()
		if loading then
			return Stub
		end
		return nil
	end,
})

local ns = { db = {}, VERSION = "test", IS_FOREVER = true }
for _, f in ipairs({ "Locales/enUS.lua", "Locales/Locale.lua", "Modules/ForeverTravel.lua" }) do
	local chunk, err = loadfile(REPO .. "/" .. f)
	if not chunk then
		error(err)
	end
	local ok, e = pcall(chunk, "MidnightHelper", ns)
	if not ok then
		io.stderr:write(("load %s: %s\n"):format(f, tostring(e)))
	end
end
loading = false
ns.db = {}
-- Razor Hill's inn, found through its town name (BindDest does the same with ForeverCitySpots).
ns.FOREVER_CITY_SPOTS = { { kind = "inn", map = 1411, x = 52.0, y = 42.0, town = "Razor Hill" } }

-- Client calls the planner makes at run time (flight-node checks): a level-10 Horde Rogue, like Rob that day.
_G.UnitClass = function()
	return "Rogue", "ROGUE", 4
end
_G.UnitLevel = function()
	return 10
end
_G.UnitRace = function()
	return "Orc", "Orc", 2
end

-- A clock that jumps 1000 s per plan: the planner's 1-second cache and its 10-minute pin never carry over.
local clock = 0
_G.GetTime = function()
	return clock
end
_G.C_Item.GetItemCooldown = function()
	if W.P.hearthCD > 0 then
		return clock, W.P.hearthCD, 1
	end
	return 0, 0, 1
end
_G.C_Item.GetItemCount = function(id)
	if id == 6948 then
		return W.P.hearth
	end
	return (id == 17031) and 1 or 0 -- a Rune of Teleportation for the Mage check
end

-- A crash inside the planner would read as "walk" (BuildTravelPlan pcalls it): remember the last error and show it.
local realPcall, lastErr = pcall, nil
_G.pcall = function(f, ...)
	local r = { realPcall(f, ...) }
	if not r[1] then
		lastErr = r[2]
	end
	return unpack(r)
end
_G.unpack = unpack or table.unpack

local fails, passes = 0, 0
local function check(name, ok, detail)
	if ok then
		passes = passes + 1
		print("  ok    " .. name)
	else
		fails = fails + 1
		print("  FAIL  " .. name .. (detail and ("  — " .. detail) or ""))
	end
end

local function plan(p, t)
	clock = clock + 1000
	W.P.map, W.P.x, W.P.y = p.map, p.x, p.y
	W.P.faction = p.faction or "Horde"
	W.P.bind = p.bind or "Razor Hill"
	W.P.spells = p.spells or {}
	W.P.hearthCD = p.hearthCD or 0
	W.P.hearth = p.hearth or 1
	lastErr = nil
	return ns.BuildTravelPlan(t.map, t.x, t.y)
end
local function first(st)
	return st and st[1] and tostring(st[1].link) or ("walk" .. (lastErr and (" [error: " .. tostring(lastErr) .. "]") or ""))
end

-- The Rogue trainer, a little south of the inn (fixture: 1 map-% of Durotar = 80 yd).
local TRAINER = { map = 1411, x = 52.5, y = 43.0 }

print("Forever: the Hearthstone on your own map (Rob 5 Dec 2026, option b: only when walking is 3+ min longer)")
do
	-- Rob's case: 977 m = 1068 yd from the trainer, Hearthstone ready, bound to Razor Hill. Walking ≈ 3.6 min (7 yd/s,
	-- detour 1.4), Hearthstone ≈ 0.5 min + 0.3 min walking from the inn: it saves about 2.8 min, not more than 3.
	local st = plan({ map = 1411, x = 52.5, y = 43.0 + 1068 / 80 }, TRAINER)
	check("Rob's 977 m in Durotar: still walk", st == nil and lastErr == nil, first(st))
	-- 1200 yd: walking ≈ 4.0 min, saves about 3.2 min → the Hearthstone.
	st = plan({ map = 1411, x = 52.5, y = 43.0 + 1200 / 80 }, TRAINER)
	check("1200 yd away (saves just over 3 min): use your Hearthstone", first(st) == "hs", first(st))
	-- Far away on the same map: the Hearthstone, and the shown minutes leave out the 3-minute choosing price.
	st = plan({ map = 1411, x = 52.5, y = 90 }, TRAINER)
	check("Far away on your own map: use your Hearthstone", first(st) == "hs", first(st))
	check("  …the step's minutes are the cast + loading screen, not + 3", st and st[1].min and st[1].min < 1,
		st and tostring(st[1].min))
	check("  …the total stays small too", st and st.totalMin and st.totalMin < 2, st and tostring(st.totalMin))
	st = plan({ map = 1411, x = 52.5, y = 90, hearthCD = 900 }, TRAINER)
	check("…but never while it is on cooldown", first(st) == "walk", first(st))
	st = plan({ map = 1411, x = 52.5, y = 90, hearth = 0 }, TRAINER)
	check("…and never without one", first(st) == "walk", first(st))
end

print("The 30 Nov rule stays for the others")
do
	local st = plan({ map = 1450, x = 5, y = 95, spells = { [18960] = true } }, { map = 1450, x = 95, y = 5 })
	check("Druid in Moonglade, target in Moonglade: never Teleport: Moonglade", first(st) == "walk", first(st))
	st = plan({ map = 1454, x = 5, y = 5, spells = { [3567] = true }, bind = "Somewhere else" }, { map = 1454, x = 95, y = 95 })
	check("Mage in Orgrimmar, target in Orgrimmar: never Teleport: Orgrimmar", first(st) == "walk", first(st))
	-- Control: a teleport to ANOTHER map is still offered (proves the checks above can see a teleport at all).
	st = plan({ map = 1450, x = 50, y = 50 }, TRAINER)
	check("Control: from Moonglade to the Razor Hill trainer: use your Hearthstone", first(st) == "hs", first(st))
end

print(("\n%d passed, %d failed"):format(passes, fails))
os.exit(fails == 0 and 0 or 1)
