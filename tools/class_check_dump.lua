-- tools/class_check_dump.lua — the Forever "What to press" screens for tools/class_check.py.
-- 30 Nov 2026 (Rob via Sparring 30-11: "Ja, jouw advies." on the class-checker plan, step 1). Loads the real modules
-- offline (stubs for the client) and writes, per layout / class / direction / level 1-60, what the order panel says:
--   S<TAB>layout<TAB>class<TAB>band<TAB>level        a screen starts
--   Q<TAB>pos<TAB>en<TAB>code<TAB>label               a step of "Order now" (English spell name, key code, key label)
--   P<TAB>pos<TAB>en<TAB>code<TAB>label               a step of the "N or more enemies" row (30 Nov 2026)
--   T<TAB>en<TAB>text                                  the tooltip note of that spell's icon in the order rows
--   K<TAB>en<TAB>code                                  a "Keep on" spell
--   U<TAB>text<TAB>en,en<TAB>code,code                 a situation line (When needed) with its keys
--   M<TAB>code<TAB>label<TAB>body                      every block key's macro (newlines as " | ")
--   X<TAB>text                                         the whole panel text (newlines as " || ")
--   I<TAB>en<TAB>id,id                                 spell name -> ids (once, at the top)
-- arg[1] = repo path with a trailing slash, arg[2] = output file. Only reads; never part of the addon (not in a .toc).
local R, OUT = arg[1], arg[2]
local any
any = setmetatable({}, { __index = function(_, k)
	if type(k) ~= "string" then return nil end
	if k:match("^Get") or k:match("^Is") or k:match("^Has") or k:match("^Num") then return function() return nil end end
	if k:match("^%u") then return function() return any end end
end })
CreateFrame = function() return any end
UIParent, SlashCmdList, StaticPopupDialogs, UISpecialFrames = any, {}, {}, {}
hooksecurefunc = function() end
tinsert = table.insert
C_Timer = { After = function() end, NewTicker = function() end }
local class, level, band, layout = "WARRIOR", 1, 1, "12x4"
UnitClass = function() return class, class end
UnitRace = function() return "Human", "Human", 1 end
UnitLevel = function() return level end
UnitFactionGroup = function() return "Alliance" end
UnitGUID = function() return "Player-93-0A1B2C3D" end
local clock = 0
GetTime = function() clock = clock + 1; return clock end
GetLocale = function() return "enUS" end
InCombatLockdown = function() return false end
GetMoney = function() return 100000 end
local ns = { IS_FOREVER = true, db = { foreverOrderPanel = true } }
assert(loadfile(R .. "Locales/enUS.lua"))("MidnightHelper", ns)
function ns:L(k) return ns._mhLocales.enUS[k] or ("<" .. k .. ">") end
ns.GetEffectiveLocaleCode = function() return "enUS" end
ns.KeyBlockLayoutName = function() return layout end
ns.GetForeverDirection = function() return band, "x" end
for _, f in ipairs({ "ForeverSpellIds", "ForeverTrainerData" }) do
	assert(loadfile(R .. "Modules/" .. f .. ".lua"))("MidnightHelper", ns)
end
local NAMES = {}
for en, ids in pairs(ns.FOREVER_SPELL_IDS) do for _, id in ipairs(ids) do NAMES[id] = en end end
for _, list in pairs(ns.FOREVER_TRAINER_SPELLS) do for _, e in ipairs(list) do NAMES[e.id] = NAMES[e.id] or e.n end end
local KNOWN = {}
IsPlayerSpell = function(id) return KNOWN[NAMES[id] or ""] == true end
IsSpellKnown = IsPlayerSpell
C_Spell = { GetSpellName = function(id) return NAMES[id] end,
	GetSpellInfo = function(id) return NAMES[id] and { name = NAMES[id], spellID = id } end,
	GetSpellTexture = function() return 136243 end }
GetSpellInfo = function(x) if type(x) == "number" then return NAMES[x], nil, nil, nil, nil, nil, x end end
local CLASSES = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }
local files = { "ForeverStyle" }
for _, c in ipairs(CLASSES) do
	files[#files + 1] = "ForeverBlock_" .. c:sub(1, 1) .. c:sub(2):lower()
end
for _, f in ipairs({ "ForeverBlock", "ForeverHowToPlay", "ForeverTrainer" }) do files[#files + 1] = f end
for _, f in ipairs(files) do
	assert(loadfile(R .. "Modules/" .. f .. ".lua"))("MidnightHelper", ns)
end
ns.ForeverKnownSpell = ns.ForeverKnownSpell or function(n) return KNOWN[n] == true end
-- Spells a class gets from a quest, not a trainer (the same list the other offline checks use).
local QUEST = { DRUID = { [10] = { "Bear Form", "Growl", "Maul" }, [20] = { "Cat Form" } } }
local function esc(s) return (tostring(s or ""):gsub("\t", " "):gsub("\n", " || ")) end
local f = assert(io.open(OUT, "w"))
for en, ids in pairs(ns.FOREVER_SPELL_IDS) do
	local t = {}
	for _, id in ipairs(ids) do t[#t + 1] = tostring(id) end
	f:write("I\t" .. en .. "\t" .. table.concat(t, ",") .. "\n")
end
local screens, errors = 0, 0
for _, lay in ipairs({ "12x4", "old" }) do
	for _, c in ipairs(CLASSES) do
		local cls = ns.FOREVER_BLOCK_CLASSES and ns.FOREVER_BLOCK_CLASSES[c]
		for _, bb in ipairs({ 1, 2, 3 }) do
			for lv = 1, 60 do
				layout, class, level, band = lay, c, lv, bb
				KNOWN = {}
				for _, e in ipairs(ns.FOREVER_TRAINER_SPELLS[c] or {}) do if e.l <= lv then KNOWN[e.n] = true end end
				for ql, list in pairs(QUEST[c] or {}) do if lv >= ql then for _, n in ipairs(list) do KNOWN[n] = true end end end
				local data = {}
				local ok, text = pcall(ns.ForeverOrderPanelLines, c, nil, data)
				screens = screens + 1
				f:write(("S\t%s\t%s\t%d\t%d\n"):format(lay, c, bb, lv))
				if not ok then
					errors = errors + 1
					f:write("E\t" .. esc(text) .. "\n")
				else
					for i, k in ipairs(data.seq or {}) do
						f:write(("Q\t%d\t%s\t%s\t%s\n"):format(i, esc(k.en), esc(k.code), esc(k.label)))
					end
					-- 30 Nov 2026 (klus 7 + 9): the "N or more enemies" row, and icon tooltips (next-swing explanation)
					for i, k in ipairs(data.seq2 or {}) do
						f:write(("P\t%d\t%s\t%s\t%s\n"):format(i, esc(k.en), esc(k.code), esc(k.label)))
					end
					for en, tip in pairs(data.tips or {}) do
						f:write(("T\t%s\t%s\n"):format(esc(en), esc(tip)))
					end
					for _, k in ipairs(data.keep or {}) do
						f:write(("K\t%s\t%s\n"):format(esc(k.en), esc(k.code)))
					end
					for _, s in ipairs(data.situ or {}) do
						local ens, codes = {}, {}
						for _, k in ipairs(s.ks or {}) do ens[#ens + 1] = esc(k.en); codes[#codes + 1] = esc(k.code) end
						f:write(("U\t%s\t%s\t%s\n"):format(esc(s.text), table.concat(ens, ","), table.concat(codes, ",")))
					end
					f:write("X\t" .. esc(text) .. "\n")
				end
				for code in pairs((cls and cls.keys) or {}) do
					local okb, body = pcall(ns.ForeverMacroBody, code)
					if okb and body then
						f:write(("M\t%s\t%s\n"):format(code, esc(body):gsub(" || ", " | ")))
					end
				end
			end
		end
	end
end
f:close()
print(("screens %d, errors %d"):format(screens, errors))
