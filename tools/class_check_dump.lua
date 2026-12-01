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
--   W<TAB>removed<TAB>form<TAB>known<TAB>cq<TAB>alt    the same screen without one class-quest form (C7, 30 Nov):
--                                                      the form of the role MH picks, 1 = you know it, 1 = the
--                                                      panel names the class quest, 1 = you know the form of
--                                                      another role of this direction that you reached,
--                                                      1 = that form can be had at this level at all
--   I<TAB>en<TAB>id,id                                 spell name -> ids (once, at the top)
--   R<TAB>class<TAB>band<TAB>from<TAB>title<TAB>body   a role text (once per role; step 2 C10, 30 Nov 2026)
--   N<TAB>name,name,…                                  the spells known on this screen (step 2 C9)
--   F<TAB>n, then FQ/FP/FK/FU/FN                       the same screen just after levelling, before the trainer (n new
--                                                      trainer spells of this level not known yet); same fields as
--                                                      Q/P/K/U/N (30 Nov 2026, C1/C8/C9 "fresh")
-- arg[1] = repo path with a trailing slash, arg[2] = output file. Only reads; never part of the addon (not in a .toc).
-- arg[3] = "panel" (1 Dec 2026, tools/panel_dump.py; Rob's Priest healer fix via Sparring 01-12): layout 12x4, level
-- 1-20, every screen twice (S line gets a 6th field: solo / group, through IsInGroup), no wand in the ranged slot, and
-- without the F/W/M extras.
local R, OUT, MODE = arg[1], arg[2], arg[3]
local PANEL = MODE == "panel"
local GROUP = false
IsInGroup = function() return GROUP end
if PANEL then
	-- no wand in the ranged slot (HasWand in ForeverHowToPlay: an empty slot 18 = no wand)
	GetInventoryItemID = function() return nil end
	GetItemInfoInstant = function() return nil end
end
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
-- 30 Nov 2026 (C7, Rob's Druid at 20 without the Cat quest): the other classes' class-quest spells too, by spell id and
-- level as in ForeverClassQuests.lua's CHAINS (names from the spell table; an id without a name is skipped).
local QUEST_IDS = {
	DRUID = { [14] = { 8946 }, [16] = { 1066 } },
	WARRIOR = { [10] = { 71 }, [30] = { 2458 } },
	WARLOCK = { [1] = { 688 }, [10] = { 697 }, [20] = { 712 }, [30] = { 691 } },
	HUNTER = { [10] = { 1515, 5149 } },
	SHAMAN = { [4] = { 8071 }, [10] = { 3599 }, [20] = { 5394 } },
	PALADIN = { [12] = { 7328 } },
	ROGUE = { [20] = { 2842 } },
}
QUEST_IDS.DRUID[10], QUEST_IDS.DRUID[20] = { 5487 }, { 768 }
for c, byLv in pairs(QUEST_IDS) do
	QUEST[c] = QUEST[c] or {}
	for lv, list in pairs(byLv) do
		QUEST[c][lv] = QUEST[c][lv] or {}
		for _, id in ipairs(list) do
			if NAMES[id] then
				local dup = false
				for _, n in ipairs(QUEST[c][lv]) do dup = dup or n == NAMES[id] end
				if not dup then table.insert(QUEST[c][lv], NAMES[id]) end
			end
		end
	end
end
-- The class-quest list the panel reads (ForeverClassQuests.lua is not loaded here): done when you know the spell.
ns.ForeverClassQuestList = function()
	local out = {}
	for lv, list in pairs(QUEST_IDS[class] or {}) do
		for _, id in ipairs(list) do
			if NAMES[id] then
				out[#out + 1] = { spell = id, level = lv, chain = NAMES[id],
					state = (KNOWN[NAMES[id]] and "done") or (lv <= level and "now") or "later" }
			end
		end
	end
	return out
end
-- The spell(s) of a role form, as in ForeverHowToPlay.lua ROLE_FORM_SPELLS.
local FORM_SPELLS = { bear = { "Dire Bear Form", "Bear Form" }, cat = { "Cat Form" }, defensive = { "Defensive Stance" },
	battle = { "Battle Stance" }, berserker = { "Berserker Stance" } }
-- Class-quest spells that are a role form (C7 takes them away one at a time).
local QFORMS = {}
for c, byLv in pairs(QUEST) do
	for _, list in pairs(byLv) do
		for _, n in ipairs(list) do
			for _, fsList in pairs(FORM_SPELLS) do
				for _, fsn in ipairs(fsList) do
					if fsn == n then
						QFORMS[c] = QFORMS[c] or {}
						table.insert(QFORMS[c], n)
					end
				end
			end
		end
	end
end
-- Spells a character starts with that the trainer list does not hold (Battle Stance 2457: the Warrior's first stance).
local START = { WARRIOR = { "Battle Stance" } }
-- 30 Nov 2026 (step 1, Rob: "Doen we 1, 2 en 3 tot level 60"): the one source of spells you get WITHOUT the trainer
-- list, from DB2 (tools/forever_spellsource.py → forever_spellsource_data.lua): quest/learned spells (Claw, Prowl, Rip
-- with Cat Form; Taunt and Sunder Armor with Defensive Stance …) join QUEST at their level; auto spells (by themselves,
-- level 1 mostly) join START_LV. Missing file = the hand lists above only (said in the output).
local SRC_OK, SRC = pcall(dofile, R .. "tools/forever_spellsource_data.lua")
local START_LV = {}
if SRC_OK and type(SRC) == "table" then
	for c, t in pairs(SRC) do
		QUEST[c] = QUEST[c] or {}
		for id, lv in pairs(t.quest or {}) do
			if NAMES[id] then
				QUEST[c][lv] = QUEST[c][lv] or {}
				local dup = false
				for _, n in ipairs(QUEST[c][lv]) do dup = dup or n == NAMES[id] end
				if not dup then table.insert(QUEST[c][lv], NAMES[id]) end
			end
		end
		START_LV[c] = {}
		for id, lv in pairs(t.auto or {}) do
			if NAMES[id] then
				START_LV[c][#START_LV[c] + 1] = { n = NAMES[id], l = lv }
			end
		end
	end
end
local function esc(s) return (tostring(s or ""):gsub("\t", " "):gsub("\n", " || ")) end
local f = assert(io.open(OUT, "w"))
for en, ids in pairs(ns.FOREVER_SPELL_IDS) do
	local t = {}
	for _, id in ipairs(ids) do t[#t + 1] = tostring(id) end
	f:write("I\t" .. en .. "\t" .. table.concat(t, ",") .. "\n")
end
-- 30 Nov 2026 (step 2, C10): every role's text once, with its band and start level.
for _, c in ipairs(CLASSES) do
	for i, r in ipairs((ns.FOREVER_HOWTO_ROLES or {})[c] or {}) do
		local from = ns.ForeverHowToRoleFrom and ns.ForeverHowToRoleFrom(c, i) or 1
		f:write(("R\t%s\t%d\t%d\t%s\t%s\n"):format(c, r.band or 0, from, esc(r.title), esc(r.body)))
	end
end
local screens, errors = 0, 0
for _, lay in ipairs(PANEL and { "12x4" } or { "12x4", "old" }) do
	for _, c in ipairs(CLASSES) do
		local cls = ns.FOREVER_BLOCK_CLASSES and ns.FOREVER_BLOCK_CLASSES[c]
		for _, bb in ipairs({ 1, 2, 3 }) do
			for step = 1, PANEL and 40 or 60 do
				local lv = PANEL and (step - 1) % 20 + 1 or step
				GROUP = PANEL and step > 20
				layout, class, level, band = lay, c, lv, bb
				KNOWN = {}
				for ql, list in pairs(QUEST[c] or {}) do if lv >= ql then for _, n in ipairs(list) do KNOWN[n] = true end end end
				for _, n in ipairs(START[c] or {}) do KNOWN[n] = true end
				for _, s in ipairs(START_LV[c] or {}) do if s.l <= lv then KNOWN[s.n] = true end end
				-- 30 Nov 2026 (Warrior check round B, N6): a trainer spell with a `req` is known only when its req is:
				-- rank 2 of a TALENT (req = the talent's rank 1, which no trainer teaches) is not, Shred is once you have
				-- Cat Form. Before, every trainer name up to your level counted, so the 48-60 screens had talents you
				-- never picked. Trainer data is in level order; two passes catch a req taught at the same level.
				for _ = 1, 2 do
					for _, e in ipairs(ns.FOREVER_TRAINER_SPELLS[c] or {}) do
						if e.l <= lv and not KNOWN[e.n] then
							local ok = not e.req or #e.req == 0
							for _, r in ipairs(e.req or {}) do
								ok = ok or (NAMES[r] and KNOWN[NAMES[r]]) or false
							end
							if ok then KNOWN[e.n] = true end
						end
					end
				end
				local data = {}
				local ok, text = pcall(ns.ForeverOrderPanelLines, c, nil, data)
				screens = screens + 1
				f:write(("S\t%s\t%s\t%d\t%d%s\n"):format(lay, c, bb, lv, PANEL and ("\t" .. (GROUP and "group" or "solo")) or ""))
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
					-- 1 Dec 2026: the 0-Rage lines stand under "Order now" on the panel (data.orderNotes); same check
					for _, n in ipairs(data.orderNotes or {}) do
						f:write(("U\t%s\t\t\n"):format(esc(n)))
					end
					f:write("X\t" .. esc(text) .. "\n")
					-- 30 Nov 2026 (step 2, C9): every spell this character knows on this screen
					local kn = {}
					for n in pairs(KNOWN) do kn[#kn + 1] = n end
					table.sort(kn)
					f:write("N\t" .. esc(table.concat(kn, ",")) .. "\n")
					-- 1 Dec 2026 late (Sparring 01-12, Rob + Cisca: Druid 10 without Bear Form saw only "Keep on" and the
					-- class quest, no order): in panel mode, alone, the same screen once per class-quest level you reached
					-- but whose quest you have NOT done (all spells of that quest level unknown). panel_dump.py flags an
					-- empty order there (LEEG).
					if PANEL and not GROUP then
						local fullP = KNOWN
						local qls = {}
						for ql in pairs(QUEST[c] or {}) do if ql <= lv then qls[#qls + 1] = ql end end
						table.sort(qls)
						for _, ql in ipairs(qls) do
							local drop, names = {}, {}
							for _, n in ipairs(QUEST[c][ql]) do
								if fullP[n] then drop[n] = true; names[#names + 1] = n end
							end
							if #names > 0 then
								KNOWN = {}
								for n in pairs(fullP) do if not drop[n] then KNOWN[n] = true end end
								local dq = {}
								local okq, tq = pcall(ns.ForeverOrderPanelLines, c, nil, dq)
								screens = screens + 1
								f:write(("S\t%s\t%s\t%d\t%d\t%s\n"):format(lay, c, bb, lv,
									"solo, zonder quest " .. ql .. " (" .. table.concat(names, ", ") .. ")"))
								if not okq then
									errors = errors + 1
									f:write("E\t" .. esc(tq) .. "\n")
								else
									for i, k in ipairs(dq.seq or {}) do
										f:write(("Q\t%d\t%s\t%s\t%s\n"):format(i, esc(k.en), esc(k.code), esc(k.label)))
									end
									for _, k in ipairs(dq.keep or {}) do
										f:write(("K\t%s\t%s\n"):format(esc(k.en), esc(k.code)))
									end
									for _, s in ipairs(dq.situ or {}) do
										local ens = {}
										for _, k in ipairs(s.ks or {}) do ens[#ens + 1] = esc(k.en) end
										f:write(("U\t%s\t%s\t\n"):format(esc(s.text), table.concat(ens, ",")))
									end
									for _, n in ipairs(dq.orderNotes or {}) do
										f:write(("U\t%s\t\t\n"):format(esc(n)))
									end
									f:write("X\t" .. esc(tq) .. "\n")
									local knq = {}
									for n in pairs(KNOWN) do knq[#knq + 1] = n end
									table.sort(knq)
									f:write("N\t" .. esc(table.concat(knq, ",")) .. "\n")
								end
							end
						end
						KNOWN = fullP
					end
					-- 30 Nov 2026 (Sparring 30-11 for Rob: "Ja op de extra variant zonder trainerbezoek"): the same screen
					-- just after levelling, before the trainer: every NEW spell of the trainer at exactly this level is not
					-- known yet (a name that you already had from a lower rank, a quest or by itself stays). Rob's Druid at
					-- 20: Claw, Prowl, Rip (quest) yes, Shred (trainer 20) no.
					local full = KNOWN
					if not PANEL then -- (panel mode: no F/W extras)
					local older = {}
					for _, e in ipairs(ns.FOREVER_TRAINER_SPELLS[c] or {}) do
						if e.l < lv then older[e.n] = true end
					end
					for ql, list in pairs(QUEST[c] or {}) do
						if lv >= ql then for _, n in ipairs(list) do older[n] = true end end
					end
					for _, n in ipairs(START[c] or {}) do older[n] = true end
					for _, s in ipairs(START_LV[c] or {}) do if s.l <= lv then older[s.n] = true end end
					KNOWN = {}
					for n in pairs(full) do KNOWN[n] = full[n] end
					local dropped = 0
					for _, e in ipairs(ns.FOREVER_TRAINER_SPELLS[c] or {}) do
						if e.l == lv and not older[e.n] and KNOWN[e.n] then
							KNOWN[e.n] = nil
							dropped = dropped + 1
						end
					end
					if dropped > 0 then
						local d3 = {}
						local ok3 = pcall(ns.ForeverOrderPanelLines, c, nil, d3)
						if ok3 then
							f:write("F\t" .. dropped .. "\n")
							for i, k in ipairs(d3.seq or {}) do
								f:write(("FQ\t%d\t%s\t%s\t%s\n"):format(i, esc(k.en), esc(k.code), esc(k.label)))
							end
							for i, k in ipairs(d3.seq2 or {}) do
								f:write(("FP\t%d\t%s\t%s\t%s\n"):format(i, esc(k.en), esc(k.code), esc(k.label)))
							end
							for _, k in ipairs(d3.keep or {}) do
								f:write(("FK\t%s\t%s\n"):format(esc(k.en), esc(k.code)))
							end
							for _, s2 in ipairs(d3.situ or {}) do
								f:write(("FU\t%s\n"):format(esc(s2.text)))
							end
							for _, n in ipairs(d3.orderNotes or {}) do
								f:write(("FU\t%s\n"):format(esc(n)))
							end
							local kn2 = {}
							for n in pairs(KNOWN) do kn2[#kn2 + 1] = n end
							table.sort(kn2)
							f:write("FN\t" .. esc(table.concat(kn2, ",")) .. "\n")
						end
					end
					KNOWN = full
					-- C7: the same screen once per class-quest FORM you could have by now, for a player who has not done
					-- that one quest (Rob had Bear Form, not Cat Form). Which role does MH pick, do you know its form, does
					-- the panel name the quest, and do you know the form of another role of this direction you reached?
					local full = KNOWN
					for _, qn in ipairs(QFORMS[c] or {}) do
						if full[qn] then
							KNOWN = {}
							for n in pairs(full) do KNOWN[n] = n ~= qn or nil end
							local d2 = {}
							local ok2 = pcall(ns.ForeverOrderPanelLines, c, nil, d2)
							local okF, form = pcall(ns.ForeverRoleForm)
							form = okF and form or nil
							local fk = form == nil or FORM_SPELLS[form] == nil
							for _, n in ipairs(form and FORM_SPELLS[form] or {}) do fk = fk or KNOWN[n] == true end
							local alt = false
							for i, r in ipairs((ns.FOREVER_HOWTO_ROLES or {})[c] or {}) do
								if r.band == bb and r.form and r.form ~= form and FORM_SPELLS[r.form]
									and ns.ForeverHowToRoleFrom(c, i) <= lv then
									for _, n in ipairs(FORM_SPELLS[r.form]) do alt = alt or KNOWN[n] == true end
								end
							end
							-- can you have that form at this level at all (quest or trainer level reached)?
							local avail = false
							for _, n in ipairs(form and FORM_SPELLS[form] or {}) do
								for ql, list in pairs(QUEST[c] or {}) do
									for _, qn2 in ipairs(list) do avail = avail or (qn2 == n and ql <= lv) end
								end
								for _, e in ipairs(ns.FOREVER_TRAINER_SPELLS[c] or {}) do
									avail = avail or (e.n == n and e.l <= lv)
								end
								for _, sn in ipairs(START[c] or {}) do avail = avail or sn == n end
							end
							f:write(("W\t%s\t%s\t%d\t%d\t%d\t%d\n"):format(qn, form or "-", fk and 1 or 0,
								(ok2 and d2.cq) and 1 or 0, alt and 1 or 0, avail and 1 or 0))
						end
					end
					KNOWN = full
					end -- not PANEL
				end
				for code in pairs((not PANEL and cls and cls.keys) or {}) do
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
print(("screens %d, errors %d; spell source (forever_spellsource_data.lua): %s"):format(screens, errors,
	SRC_OK and "used" or ("MISSING: " .. tostring(SRC))))
