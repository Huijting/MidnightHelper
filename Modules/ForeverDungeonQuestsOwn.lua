local _, ns = ...

--[[
	ForeverDungeonQuestsOwn.lua — WoW Forever: the dungeon quests the generated list (ForeverDungeonQuestsData.lua) misses.
	Made by hand, NOT by tools/build_dungeon_quests.py; loads right after that file and adds to its tables.

	Rob, 27 Dec 2026 (dictated, via Sparring 27-12, verbatim): "ik wil dan graag wel de ontbrekende Dunsikwest toevoegen"
	(= dungeon quests). Sources: Wowhead Forever (tooltips and pages), warcraft.wiki.gg, outof.games and guides, in two
	separate rounds; nothing from Zygor. Reports: docs/forever/DGQUESTS_*_2026-12-27.md. NPC names and quest titles =
	Wowhead Forever tooltips. Not checked in the game.

	Extra fields: lead = the dungeon quest this one leads to: a quest you do OUTSIDE, so it never counts as "a quest of
	this dungeon in your log" (ForeverDungeonQuests.lua). min = the level it asks for (used when QuestieDB is not there).
	A quest that is already in the generated list is replaced by the row here.
	86797 also needs 86792 (two quests before it; `prev` holds one).
	Left out on purpose: what you only do after the dungeon (95263, 95264, 95483, 96337, 96376, 96377, 96379), the repeatable
	96246, the weekly 96088, and what the rounds could not prove (the list is in the reports).
]]

if not ns.IS_FOREVER then
	return
end

local ROWS = {
	ALCAZ = { -- docs/forever/DGQUESTS_{A1,B1}_ALCAZ_BLACKMAW_2026-12-27.md
		{ q = 95194, en = "Our Man in Theramore", side = "Alliance", npc = 332, m = 1453, x = 78.40, y = 70.60, lead = 95262, min = 48 },
		{ q = 95196, en = "Watch Yer Back", side = "Alliance", npc = 260146, m = 1445, x = 66.20, y = 45.00, prev = 95194, lead = 95262, min = 48 },
		{ q = 95198, en = "The Return of the King?", side = "Alliance", npc = 260271, m = 1445, x = 63.40, y = 42.40, prev = 95196, lead = 95262, min = 48 },
		{ q = 95262, en = "The Secret Prison", side = "Alliance", npc = 260271, m = 1445, x = 63.40, y = 42.40, prev = 95198, min = 48 },
		{ q = 96381, en = "A Bit of Wet Work", side = "Alliance", npc = 260271, m = 1445, x = 63.40, y = 42.40, prev = 95198, min = 48 },
		{ q = 96772, en = "The Dragon's Journal", side = "Alliance", npc = 20735, m = 1416, x = 15.40, y = 73.80, min = 46 },
		{ q = 95283, en = "The Missing Kor'kron", side = "Horde", npc = 3144, m = 1454, x = 34.20, y = 39.00, lead = 95309, min = 48 },
		{ q = 95284, en = "The Elite of the Elite", side = "Horde", npc = 4791, m = 1445, x = 35.20, y = 30.60, prev = 95283, lead = 95309, min = 48 },
		{ q = 95285, en = "Right Place, Wrong Time", side = "Horde", npc = 260383, m = 1445, x = 70.20, y = 19.00, prev = 95284, lead = 95309, min = 48 },
		{ q = 95309, en = "No Orc Left Behind", side = "Horde", npc = 260383, m = 1445, x = 70.20, y = 19.00, prev = 95285, min = 48 },
		{ q = 96332, en = "A Little Payback", side = "Horde", npc = 260383, m = 1445, x = 70.20, y = 19.00, prev = 95285, min = 48 },
		{ q = 96334, en = "Blood Red Bandanas", side = "Horde", npc = 260383, m = 1445, x = 70.20, y = 19.00, prev = 95285, min = 48 },
		{ q = 95454, en = "The Honor of the Kor'kron", side = "Horde", npc = 260386, inside = true, prev = 95309, min = 48 },
		{ q = 96369, en = "Bad News for Folkar", side = "Horde", object = true, inside = true, prev = 95454, min = 48 },
		{ q = 96335, en = "The Man in the Iron Chains", npc = 264770, inside = true, min = 48 },
	},
	BLACKMAW = { -- docs/forever/DGQUESTS_{A1,B1}_ALCAZ_BLACKMAW_2026-12-27.md
		{ q = 92066, en = "The Twin Bears", npc = 249853, m = 1447, x = 41.40, y = 20.00, min = 47 },
		{ q = 92069, en = "Claws That Rend, Tusks that Gore", npc = 8405, m = 1447, x = 42.40, y = 42.60, min = 45 },
		{ q = 97327, en = "Blackmaw Pouches", npc = 235903, m = 1447, x = 42.00, y = 38.80, min = 55 },
		{ q = 97173, en = "Blackmaw Magic", side = "Alliance", npc = 31439, m = 1416, x = 15.40, y = 73.80, min = 52 },
		{ q = 97198, en = "Blackmaw Magic", side = "Horde", npc = 259118, m = 1412, x = 33.40, y = 22.40, min = 52 },
		{ q = 92345, en = "Beneath Nordrassil", side = "Alliance", npc = 239822, m = 1447, x = 11.80, y = 78.20, lead = 92344, min = 45 },
		{ q = 92344, en = "Get to the Roots of It", side = "Alliance", npc = 4217, m = 1457, x = 35.20, y = 8.00, prev = 92345, min = 45 },
		{ q = 92346, en = "Beneath Nordrassil", side = "Horde", npc = 8587, m = 1447, x = 22.40, y = 51.40, lead = 92343, min = 45 },
		{ q = 92343, en = "Get to the Roots of It", side = "Horde", npc = 5770, m = 1456, x = 75.60, y = 31.20, prev = 92346, min = 45 },
		{ q = 93030, en = "The Knight of Mourning", side = "Horde", npc = 276110, m = 1420, x = 17.40, y = 67.40, classes = { "PALADIN" }, lead = 99187, min = 50 },
		{ q = 99187, en = "The Reliquary of Tyr", side = "Horde", npc = 276110, m = 1420, x = 17.40, y = 67.40, classes = { "PALADIN" }, prev = 93030, min = 50 },
		{ q = 86746, en = "The Legashi Threat", npc = 235903, m = 1447, x = 42.00, y = 38.80, lead = 92065, min = 47 },
		{ q = 86752, en = "Report to Rageroar", npc = 235903, m = 1447, x = 42.00, y = 38.80, prev = 86746, lead = 92065, min = 47 },
		{ q = 86791, en = "Missing Blackmaw Scouts", npc = 236573, m = 1447, x = 42.20, y = 20.20, prev = 86752, lead = 92065, min = 47 },
		{ q = 86777, en = "Master Feardred", npc = 236770, m = 1447, x = 63.00, y = 21.40, prev = 86791, lead = 92065, min = 47 },
		{ q = 86792, en = "Thinning Their Forces", npc = 236770, m = 1447, x = 63.00, y = 21.40, prev = 86791, lead = 92065, min = 47 },
		{ q = 86796, en = "Later, Satyr", npc = 237007, m = 1447, x = 66.60, y = 14.60, prev = 86791, lead = 92065, min = 47 },
		{ q = 86797, en = "Return to Rageroar", npc = 236770, m = 1447, x = 63.00, y = 21.40, prev = 86777, lead = 92065, min = 47 },
		{ q = 86798, en = "Timbermaw Reinforcements", npc = 236573, m = 1447, x = 42.20, y = 20.20, prev = 86797, lead = 92065, min = 47 },
		{ q = 87346, en = "Chieftain Bloodmaw", npc = 11555, m = 1448, x = 65.20, y = 2.60, prev = 86798, lead = 92065, min = 47 },
		{ q = 86814, en = "Blackmaw Counter-Offensive", npc = 11555, m = 1448, x = 65.20, y = 2.60, prev = 87346, lead = 92065, min = 47 },
		{ q = 92065, en = "Blackmaw Reclamation", npc = 236573, m = 1447, x = 42.20, y = 20.20, prev = 86814, min = 47 },
		{ q = 92070, en = "A Lost Memento", item = 249698, inside = true, min = 47 },
		{ q = 92067, en = "Feeding Time!", npc = 249717, inside = true, min = 45 },
	},
	SHAPERS = { -- docs/forever/DGQUESTS_{A2,B2}_SHAPERS_LOS_2026-12-27.md
		{ q = 95925, en = "Mapping the Way Forward", side = "Alliance", npc = 8256, m = 1455, x = 71.40, y = 16.40, min = 55 },
		{ q = 95924, en = "Panic at the Digsite", side = "Alliance", npc = 8256, m = 1455, x = 71.40, y = 16.40, min = 55 },
		{ q = 95928, en = "Crystalline Elements", side = "Horde", npc = 263445, m = 1412, x = 34.90, y = 22.00, min = 55 },
		{ q = 97049, en = "Essence of Seeping Slimes", side = "Horde", npc = 10136, m = 1458, x = 47.50, y = 73.00, min = 55 },
		{ q = 95926, en = "The Dark Crystal", side = "Horde", npc = 2055, m = 1458, x = 48.50, y = 69.60, min = 55 },
		{ q = 95790, en = "Digestible Research", side = "Alliance", object = true, inside = true, min = 55 },
	},
	RFD = { -- same reports
		{ q = 96773, en = "The Coldbringer's Eye", side = "Alliance", npc = 20735, m = 1416, x = 15.40, y = 73.80, min = 34 },
		{ q = 97196, en = "The Coldbringer's Eye", side = "Horde", npc = 264078, m = 1412, x = 34.50, y = 22.90, min = 34 },
	},
	ULDA = { -- same reports; 1956's prev and class also in Spoken
		{ q = 1360, en = "Reclaimed Treasures", side = "Alliance", npc = 6294, m = 1455, x = 74.50, y = 9.40, min = 33 },
		{ q = 1956, en = "Power in Uldaman", npc = 6546, m = 1445, x = 46.10, y = 57.10, classes = { "MAGE" }, prev = 1955, min = 35 },
	},
	MARA = { -- same reports; 2652 = Shen'dralas, its own zone map
		{ q = 93594, en = "Word of the Woods", npc = 254578, m = 2652, x = 53.20, y = 75.80, lead = 93404, min = 35 },
		{ q = 93404, en = "Rot and Regret", npc = 254674, m = 2652, x = 69.40, y = 71.80, prev = 93594, min = 35 },
		{ q = 96776, en = "An'she's Radiance", side = "Horde", npc = 268557, m = 1412, x = 32.60, y = 24.10, min = 43 },
	},
	KROLDOK = { -- same reports: Demar Brant stands outside; the generated row said inside and had no giver
		{ q = 94982, en = "Eye of Mugg", side = "Alliance", npc = 257558, m = 2548, x = 66.60, y = 81.00 },
	},
}

local NPCS = {
	enUS = {
		[332] = "Master Mathias Shaw",
		[2055] = "Master Apothecary Faranell",
		[3144] = "Eitrigg",
		[4217] = "Mathrengyl Bearwalker",
		[4791] = "Nazeer Bloodpike",
		[5770] = "Nara Wildmane",
		[6294] = "Krom Stoutarm",
		[6546] = "Tabetha",
		[8256] = "Curator Thorius",
		[8405] = "Ogtinc",
		[8587] = "Jediga",
		[10136] = "Chemist Fuely",
		[11555] = "Gorn One Eye",
		[20735] = "Archmage Lan'dalock",
		[31439] = "Archmage Timear",
		[235903] = "Ekkal",
		[236573] = "Gatekeeper Rageroar",
		[236770] = "Korsa",
		[237007] = "Graal",
		[239822] = "Commander Truesong",
		[249717] = "Flesh-Eating Lasher",
		[249853] = "Lorekeeper Nok",
		[254578] = "Mithera",
		[254674] = "Woodwyrd",
		[257558] = "Demar Brant",
		[259118] = "Muln Earthfury",
		[260146] = "Sully McCleary",
		[260271] = "Sully McCleary",
		[260383] = "Sergeant Ulka",
		[260386] = "Commander Folkar",
		[263445] = "Mayena Earthseeker",
		[264078] = "Sutara Plainstalker",
		[264770] = "Mason Connery",
		[268557] = "Olana Brighthoof",
		[276110] = "Knight of Mourning",
	},
	deDE = {
		[332] = "Meister Mathias Shaw",
		[2055] = "Apothekermeister Faranell",
		[3144] = "Etrigg",
		[8256] = "Kurator Thorius",
		[10136] = "Chemiker Fuely",
		[11555] = "Gorn Einauge",
		[20735] = "Erzmagier Lan'dalock",
		[31439] = "Erzmagier Timear",
		[236573] = "Torhüter Donnerschrei",
		[239822] = "Kommandantin Truesong",
		[249717] = "Fleischfressender Peitscher",
		[249853] = "Hüter des Wissens Nok",
		[254674] = "Waldemar",
		[260386] = "Kommandant Folkar",
		[276110] = "Ritter der Trauer",
	},
	frFR = {
		[332] = "Maître Mathias Shaw",
		[2055] = "Maître apothicaire Faranell",
		[8256] = "Conservateur en chef Thorius",
		[10136] = "Chimiste Fuely",
		[11555] = "Gorn le Borgne",
		[20735] = "Archimage Lan'dalock",
		[31439] = "Archimage Timear",
		[236573] = "Portier Hurlerage",
		[239822] = "Commandante Chantevrai",
		[249717] = "Flagellant mangeur de chair",
		[249853] = "Gardien du savoir Nok",
		[254578] = "Mithéra",
		[254674] = "Astrebois",
		[259118] = "Muln Rageterre",
		[260146] = "Sully McLeary",
		[260271] = "Sully McLeary",
		[260383] = "Sergente Ulka",
		[260386] = "Commandant Folkar",
		[263445] = "Mayena Chercheterre",
		[264078] = "Sutara Marche-plaines",
		[268557] = "Olana Sabot-Brillant",
		[276110] = "Chevalier du deuil",
	},
	esES = {
		[332] = "Maestro Mathias Shaw",
		[2055] = "Maestro boticario Faranell",
		[4217] = "Mathrengyl Garroso",
		[4791] = "Nazeer Picasangre",
		[5770] = "Nara Bravacrín",
		[6294] = "Krom Brazorrecio",
		[8256] = "Comisario Torio",
		[10136] = "Químico Fuely",
		[11555] = "Gorn Monóculo",
		[20735] = "Archimago Lan'dalock",
		[31439] = "Archimago Tiemporeja",
		[236573] = "Portero Gruñefuria",
		[239822] = "Comandante Cantocertero",
		[249717] = "[Flesh-Eating Lasher]",
		[249853] = "Tradicionalista Nok",
		[254674] = "Ánima del bosque",
		[259118] = "Muln Furiatierra",
		[260383] = "Sargento Ulka",
		[260386] = "Comandante Folkar",
		[263445] = "Mayena Abretierra",
		[264078] = "Sutara Acechaprados",
		[268557] = "Olana Pezuña Reluciente",
		[276110] = "Caballero Doliente",
	},
	ptBR = {
		[332] = "Mestre Mathias Shaw",
		[2055] = "Mestre-boticário Faranello",
		[4217] = "Mathrengyl Ursivagus",
		[4791] = "Nazir Piquessangue",
		[5770] = "Nara Juba Agreste",
		[6294] = "Krom Braçoforte",
		[8256] = "Curador Tórius",
		[10136] = "Químico Sérgio",
		[11555] = "Gorn Caolho",
		[20735] = "Arquimago Lan'dalock",
		[31439] = "Arquimago Tempor",
		[235903] = "[Ekkal]",
		[236573] = "[Gatekeeper Rageroar]",
		[236770] = "[Korsa]",
		[237007] = "[Graal]",
		[239822] = "Comandante Verocanto",
		[249717] = "[Flesh-Eating Lasher]",
		[249853] = "[Lorekeeper Nok]",
		[254578] = "[Mithera]",
		[254674] = "Selwyrd",
		[259118] = "Muln Terrafúria",
		[260146] = "Saulo Maclério",
		[260271] = "Saulo Maclério",
		[260383] = "Sargento Ulka",
		[260386] = "Comandante Folkar",
		[263445] = "Mayena Buscaterra",
		[264078] = "Sutara Espreitaprados",
		[268557] = "Olana Casco Luminoso",
		[276110] = "Cavaleiro do Luto",
	},
	ruRU = {
		[332] = "Мастер Матиас Шоу",
		[2055] = "Мастер аптекарь Фаранелл",
		[3144] = "Эйтригг",
		[4217] = "Матренгил Медвежья Лапа",
		[4791] = "Назир Кровавое Копье",
		[5770] = "Нара Буйногривая",
		[6294] = "Кром Крепкорук",
		[6546] = "Табета",
		[8256] = "Куратор Ториус",
		[8405] = "Огтинк",
		[8587] = "Джедига",
		[10136] = "Химик Барабос",
		[11555] = "Горн Одноглаз",
		[20735] = "Верховный маг Лан'далок",
		[31439] = "Верховный маг Времиар",
		[235903] = "Эккаль",
		[236573] = "Привратник Грознорев",
		[236770] = "Корса",
		[237007] = "Граал",
		[239822] = "Командир Песня Истины",
		[249717] = "Плотоядный плеточник",
		[249853] = "Сказитель Нок",
		[254578] = "Митера",
		[254674] = "Вещедрев",
		[257558] = "Демар Брант",
		[259118] = "Мулн Гнев Земли",
		[260146] = "Салли Маклири",
		[260271] = "Салли Маклири",
		[260383] = "Сержант Улка",
		[260386] = "Командир Фолкар",
		[263445] = "Майена Паломница Земли",
		[264078] = "Сутара Вольная Ловчая",
		[264770] = "Каменщик Коннери",
		[268557] = "Олана Светлое Копыто",
		[276110] = "Скорбящий рыцарь",
	},
}

local all = ns.FOREVER_DUNGEON_QUESTS or {}
ns.FOREVER_DUNGEON_QUESTS = all
for key, rows in pairs(ROWS) do
	local list = all[key] or {}
	all[key] = list
	local at = {}
	for i, e in ipairs(list) do
		at[e.q] = i
	end
	for _, e in ipairs(rows) do
		list[at[e.q] or #list + 1] = e
	end
end

local names = ns.FOREVER_DUNGEON_QUEST_NPCS or {}
ns.FOREVER_DUNGEON_QUEST_NPCS = names
for loc, t in pairs(NPCS) do
	names[loc] = names[loc] or {}
	for id, name in pairs(t) do
		names[loc][id] = names[loc][id] or name
	end
end
