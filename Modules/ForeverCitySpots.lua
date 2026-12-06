local _, ns = ...

--[[
	ForeverCitySpots.lua — WoW Forever: bankers, auctioneers, mailboxes and innkeepers in the cities, for the Find tab of
	the overview (ForeverVendors.lua, categories bank / auction / mail / inn). Rob, 17 Nov 2026: "Straks zocht ik de bank
	en de AH in grootsteden. … Kunnen we dat nog erin krijgen?", and on mailbox + inn: "ja doe maar".

	Source: docs/forever/FOREVER_CITY_SERVICES_2026-11-17.md (mh-research, 17 Nov 2026): NPC values from Zygor Forever,
	cross-checked against Wowhead Forever spawns; mailboxes only with two or more agreeing sources (one-source boxes stay
	commented out). HandyNotes_MapNotes (All Rights Reserved) was only compared, none of its values is here.
	neutral = true: a Blackwater (neutral) auction house — DB2 AuctionHouse 1.60.1.70938: cut 15 and deposit 25 against 5 and
	5 for the faction houses (GEMETEN; that those columns are the cut and deposit is AFGELEID). Valanaar's auctioneer: which
	house she opens is NOT measured, so no tag.
	Not seen in game yet.
]]

if not ns.IS_FOREVER then
	return
end

ns.FOREVER_CITY_SPOTS = {
	-- Stormwind
	{ kind = "auction", npc = 8670, name = "Auctioneer Chilton", side = "A", map = 1453, x = 60.84, y = 71.51 }, -- Stormwind; Zygor Forever NPCData.lua + Wowhead Forever npc=8670; GEMETEN 2026-11-17; Wowhead agrees (medoid 60.8,71.2 of 1 pts); 2 Wowhead pts of the Classic map frame dropped (53.2,60.4 53.2,60.6); wowfdb agrees (60.9,71.5)
	{ kind = "auction", npc = 8719, name = "Auctioneer Fitch", side = "A", map = 1453, x = 61.18, y = 71.28 }, -- Stormwind; Zygor Forever NPCData.lua + Wowhead Forever npc=8719; GEMETEN 2026-11-17; Wowhead agrees (medoid 61.0,71.0 of 1 pts); 3 Wowhead pts of the Classic map frame dropped (53.4,59.4 53.4,60.4 53.6,60.4); wowfdb agrees (61.2,71.3)
	{ kind = "auction", npc = 15659, name = "Auctioneer Jaxon", side = "A", map = 1453, x = 61.15, y = 70.68 }, -- Stormwind; Zygor Forever NPCData.lua + Wowhead Forever npc=15659; GEMETEN 2026-11-17; Wowhead agrees (medoid 61.0,70.4 of 2 pts); 4 Wowhead pts of the Classic map frame dropped (53.4,59.4 53.4,59.6 53.6,59.4 53.6,59.6); wowfdb agrees (61.2,70.7)
	{ kind = "bank", npc = 2455, name = "Olivia Burnside", side = "A", map = 1453, x = 64.29, y = 80.75 }, -- Stormwind; Zygor Forever NPCData.lua + Wowhead Forever npc=2455; GEMETEN 2026-11-17; Wowhead agrees (medoid 64.2,80.4 of 1 pts); 2 Wowhead pts of the Classic map frame dropped (57.4,72.4 57.6,72.4); wowfdb agrees (64.3,80.8)
	{ kind = "bank", npc = 2456, name = "Newton Burnside", side = "A", map = 1453, x = 63.87, y = 81.10 }, -- Stormwind; Zygor Forever NPCData.lua + Wowhead Forever npc=2456; GEMETEN 2026-11-17; Wowhead agrees (medoid 63.8,80.8 of 1 pts); 2 Wowhead pts of the Classic map frame dropped (56.8,72.2 57.0,72.8); wowfdb agrees (63.9,81.1)
	{ kind = "bank", npc = 2457, name = "John Burnside", side = "A", map = 1453, x = 63.44, y = 81.44 }, -- Stormwind; Zygor Forever NPCData.lua + Wowhead Forever npc=2457; GEMETEN 2026-11-17; Wowhead agrees (medoid 63.4,81.0 of 1 pts); 1 Wowhead pts of the Classic map frame dropped (56.4,73.2); wowfdb agrees (63.5,81.5)
	{ kind = "inn", npc = 6740, name = "Innkeeper Allison", side = "A", map = 1453, x = 60.38, y = 75.27 }, -- Stormwind; Zygor Forever NPCData.lua + Wowhead Forever npc=6740; GEMETEN 2026-11-17; Wowhead agrees (medoid 60.4,75.2 of 2 pts); 3 Wowhead pts of the Classic map frame dropped (52.4,65.6 52.6,65.6 52.8,65.4); wowfdb agrees (60.4,75.3)
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 30.20, y = 49.20 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.13 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 36.80, y = 69.16 }, -- Stormwind; Zygor Forever _MailboxData (value) + wowfdb.com agrees (36.8,69.2); GEMETEN 2026-11-17; 2 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 41.00, y = 62.20 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.26 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 45.50, y = 54.10 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.20 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 49.70, y = 86.90 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.07 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 50.58, y = 89.74 }, -- Stormwind; Zygor Forever _MailboxData (value) + wowfdb.com agrees (50.6,89.7); GEMETEN 2026-11-17; 2 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 51.00, y = 70.60 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.14 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 54.50, y = 63.00 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.13 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 54.70, y = 57.40 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.13 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 57.30, y = 71.80 }, -- Stormwind; wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 60.90, y = 50.90 }, -- Stormwind; wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 61.40, y = 43.50 }, -- Stormwind; wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 61.70, y = 70.70 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.12 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 61.63, y = 76.06 }, -- Stormwind; Zygor Forever _MailboxData (value) + wowfdb.com agrees (61.7,76.0) + HandyNotes_MapNotes Forever pin agrees (0.10 off, compared only); GEMETEN 2026-11-17; 3 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 62.40, y = 74.90 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.16 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 64.70, y = 37.20 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.16 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 66.70, y = 65.10 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.20 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 67.60, y = 49.90 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.23 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 72.70, y = 48.60 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.11 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 74.54, y = 55.39 }, -- Stormwind; Zygor Forever _MailboxData (value) + wowfdb.com agrees (74.6,55.5) + HandyNotes_MapNotes Forever pin agrees (0.07 off, compared only); GEMETEN 2026-11-17; 3 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1453, x = 75.80, y = 64.40 }, -- Stormwind; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.20 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	-- Ironforge
	{ kind = "auction", npc = 8671, name = "Auctioneer Buckler", side = "A", map = 1455, x = 23.77, y = 71.78 }, -- Ironforge; Zygor Forever NPCData.lua + Wowhead Forever npc=8671; GEMETEN 2026-11-17; Wowhead medoid DIFFERS by 1.2 (medoid 24.8,72.4 of 4 pts; nearest Wowhead pt is 0.3 off)
	{ kind = "auction", npc = 8720, name = "Auctioneer Redmuse", side = "A", map = 1455, x = 24.16, y = 74.66 }, -- Ironforge; Zygor Forever NPCData.lua + Wowhead Forever npc=8720; GEMETEN 2026-11-17; Wowhead agrees (medoid 24.2,74.4 of 5 pts)
	{ kind = "auction", npc = 9859, name = "Auctioneer Lympkin", side = "A", map = 1455, x = 25.80, y = 75.55 }, -- Ironforge; Zygor Forever NPCData.lua + Wowhead Forever npc=9859; GEMETEN 2026-11-17; Wowhead agrees (medoid 25.4,75.4 of 6 pts)
	{ kind = "bank", npc = 2460, name = "Barnum Stonemantle", side = "A", map = 1455, x = 34.96, y = 58.41 }, -- Ironforge; Zygor Forever NPCData.lua + Wowhead Forever npc=2460; GEMETEN 2026-11-17; Wowhead agrees (medoid 34.6,59.0 of 5 pts)
	{ kind = "bank", npc = 2461, name = "Bailey Stonemantle", side = "A", map = 1455, x = 35.92, y = 60.14 }, -- Ironforge; Zygor Forever NPCData.lua + Wowhead Forever npc=2461; GEMETEN 2026-11-17; Wowhead agrees (medoid 35.4,60.4 of 4 pts)
	{ kind = "bank", npc = 5099, name = "Soleil Stonemantle", side = "A", map = 1455, x = 36.81, y = 61.86 }, -- Ironforge; Zygor Forever NPCData.lua + Wowhead Forever npc=5099; GEMETEN 2026-11-17; Wowhead agrees (medoid 36.6,62.2 of 4 pts)
	{ kind = "inn", npc = 5111, name = "Innkeeper Firebrew", side = "A", map = 1455, x = 18.15, y = 51.44 }, -- Ironforge; Zygor Forever NPCData.lua + Wowhead Forever npc=5111; GEMETEN 2026-11-17; Wowhead agrees (medoid 18.4,51.4 of 4 pts)
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1455, x = 20.95, y = 52.41 }, -- Ironforge; Zygor Forever _MailboxData (value) + HandyNotes_MapNotes Forever pin agrees (0.62 off, compared only) + Wowhead Forever object=32349: 4 pts within 2.0, centre 21.3,52.5; GEMETEN 2026-11-17; 3 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1455, x = 71.30, y = 72.13 }, -- Ironforge; Zygor Forever _MailboxData (value) + HandyNotes_MapNotes Forever pin agrees (0.74 off, compared only) + Wowhead Forever object=32349: 3 pts within 2.0, centre 71.0,72.1; GEMETEN 2026-11-17; 3 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1455, x = 33.21, y = 64.65 }, -- Ironforge; Zygor Forever _MailboxData (value) + HandyNotes_MapNotes Forever pin agrees (0.90 off, compared only) + Wowhead Forever object=32349: 6 pts within 2.0, centre 33.3,65.0; GEMETEN 2026-11-17; 3 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1455, x = 72.27, y = 49.09 }, -- Ironforge; Zygor Forever _MailboxData (value) + HandyNotes_MapNotes Forever pin agrees (0.56 off, compared only) + Wowhead Forever object=32349: 6 pts within 2.0, centre 72.3,49.1; GEMETEN 2026-11-17; 3 sources agree
	-- Darnassus
	{ kind = "auction", npc = 8669, name = "Auctioneer Tolon", side = "A", map = 1457, x = 56.37, y = 51.82 }, -- Darnassus; Zygor Forever NPCData.lua + Wowhead Forever npc=8669; GEMETEN 2026-11-17; Wowhead agrees (medoid 56.4,52.0 of 4 pts)
	{ kind = "auction", npc = 8723, name = "Auctioneer Golothas", side = "A", map = 1457, x = 56.24, y = 54.03 }, -- Darnassus; Zygor Forever NPCData.lua + Wowhead Forever npc=8723; GEMETEN 2026-11-17; Wowhead agrees (medoid 56.4,53.8 of 3 pts)
	{ kind = "auction", npc = 15678, name = "Auctioneer Silva'las", side = "A", map = 1457, x = 57.30, y = 53.56 }, -- Darnassus; Zygor Forever NPCData.lua + Wowhead Forever npc=15678; GEMETEN 2026-11-17; Wowhead agrees (medoid 57.0,53.4 of 5 pts)
	{ kind = "auction", npc = 15679, name = "Auctioneer Cazarez", side = "A", map = 1457, x = 55.58, y = 52.44 }, -- Darnassus; Zygor Forever NPCData.lua + Wowhead Forever npc=15679; GEMETEN 2026-11-17; Wowhead agrees (medoid 55.6,52.6 of 5 pts)
	{ kind = "bank", npc = 4155, name = "Idriana", side = "A", map = 1457, x = 39.38, y = 42.43 }, -- Darnassus; Zygor Forever NPCData.lua + Wowhead Forever npc=4155; GEMETEN 2026-11-17; Wowhead agrees (medoid 39.8,42.4 of 2 pts)
	{ kind = "bank", npc = 4208, name = "Lairn", side = "A", map = 1457, x = 39.68, y = 41.53 }, -- Darnassus; Zygor Forever NPCData.lua + Wowhead Forever npc=4208; GEMETEN 2026-11-17; Wowhead agrees (medoid 40.0,41.8 of 2 pts)
	{ kind = "bank", npc = 4209, name = "Garryeth", side = "A", map = 1457, x = 39.60, y = 41.98 }, -- Darnassus; Zygor Forever NPCData.lua + Wowhead Forever npc=4209; GEMETEN 2026-11-17; Wowhead agrees (medoid 40.0,42.2 of 1 pts)
	{ kind = "inn", npc = 6735, name = "Innkeeper Saelienne", side = "A", map = 1457, x = 67.42, y = 15.64 }, -- Darnassus; Zygor Forever NPCData.lua + Wowhead Forever npc=6735; GEMETEN 2026-11-17; Wowhead agrees (medoid 67.2,15.8 of 4 pts)
	{ kind = "mail", npc = nil, name = nil, side = "A", map = 1457, x = 41.63, y = 41.84 }, -- Darnassus; Zygor Forever _MailboxData (value) + HandyNotes_MapNotes Forever pin agrees (0.52 off, compared only) + Wowhead Forever object=142110: 7 pts within 2.0, centre 41.6,42.2; GEMETEN 2026-11-17; 3 sources agree
	-- Orgrimmar
	{ kind = "auction", npc = 8673, name = "Auctioneer Thathung", side = "H", map = 1454, x = 55.90, y = 62.71 }, -- Orgrimmar; Zygor Forever NPCData.lua + Wowhead Forever npc=8673; GEMETEN 2026-11-17; Wowhead agrees (medoid 55.4,62.8 of 2 pts); wowfdb agrees (55.9,62.7)
	{ kind = "auction", npc = 8724, name = "Auctioneer Wabang", side = "H", map = 1454, x = 55.83, y = 64.81 }, -- Orgrimmar; Zygor Forever NPCData.lua + Wowhead Forever npc=8724; GEMETEN 2026-11-17; Wowhead agrees (medoid 55.4,64.8 of 2 pts); wowfdb agrees (55.8,64.8)
	{ kind = "auction", npc = 9856, name = "Auctioneer Grimful", side = "H", map = 1454, x = 55.25, y = 61.78 }, -- Orgrimmar; Zygor Forever NPCData.lua + Wowhead Forever npc=9856; GEMETEN 2026-11-17; Wowhead agrees (medoid 54.8,62.6 of 2 pts); wowfdb agrees (55.2,61.8)
	{ kind = "bank", npc = 3309, name = "Karus", side = "H", map = 1454, x = 49.58, y = 69.11 }, -- Orgrimmar; Zygor Forever NPCData.lua + Wowhead Forever npc=3309; GEMETEN 2026-11-17; Wowhead agrees (medoid 49.6,69.4 of 3 pts); wowfdb agrees (49.6,69.1)
	{ kind = "bank", npc = 3318, name = "Koma", side = "H", map = 1454, x = 50.00, y = 68.57 }, -- Orgrimmar; Zygor Forever NPCData.lua + Wowhead Forever npc=3318; GEMETEN 2026-11-17; Wowhead agrees (medoid 50.0,68.8 of 3 pts); wowfdb agrees (50.0,68.6)
	{ kind = "bank", npc = 3320, name = "Soran", side = "H", map = 1454, x = 49.08, y = 69.59 }, -- Orgrimmar; Zygor Forever NPCData.lua + Wowhead Forever npc=3320; GEMETEN 2026-11-17; Wowhead agrees (medoid 49.2,69.6 of 3 pts); wowfdb agrees (49.1,69.6)
	{ kind = "inn", npc = 6929, name = "Innkeeper Gryshka", side = "H", map = 1454, x = 54.09, y = 68.40 }, -- Orgrimmar; Zygor Forever NPCData.lua + Wowhead Forever npc=6929; GEMETEN 2026-11-17; Wowhead agrees (medoid 54.0,68.6 of 2 pts); wowfdb agrees (54.1,68.4)
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 38.20, y = 74.80 }, -- Orgrimmar; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.08 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 45.40, y = 54.00 }, -- Orgrimmar; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.26 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 48.30, y = 37.80 }, -- Orgrimmar; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.15 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 49.40, y = 71.40 }, -- Orgrimmar; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.17 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 50.69, y = 70.37 }, -- Orgrimmar; Zygor Forever _MailboxData (value) + wowfdb.com agrees (50.8,70.5) + HandyNotes_MapNotes Forever pin agrees (0.01 off, compared only); GEMETEN 2026-11-17; 3 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 51.60, y = 59.10 }, -- Orgrimmar; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.21 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 51.70, y = 46.80 }, -- Orgrimmar; wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 53.40, y = 66.00 }, -- Orgrimmar; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.28 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 60.70, y = 55.50 }, -- Orgrimmar; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.15 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 62.26, y = 40.50 }, -- Orgrimmar; Zygor Forever _MailboxData (value) + wowfdb.com agrees (62.2,40.5) + HandyNotes_MapNotes Forever pin agrees (0.38 off, compared only); GEMETEN 2026-11-17; 3 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1454, x = 81.30, y = 21.20 }, -- Orgrimmar; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.25 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	-- Thunder Bluff
	{ kind = "auction", npc = 8674, name = "Auctioneer Stampi", side = "H", map = 1456, x = 40.41, y = 51.76 }, -- Thunder Bluff; Zygor Forever NPCData.lua + Wowhead Forever npc=8674; GEMETEN 2026-11-17; Wowhead agrees (medoid 40.4,52.2 of 4 pts)
	{ kind = "auction", npc = 8722, name = "Auctioneer Gullem", side = "H", map = 1456, x = 38.89, y = 50.19 }, -- Thunder Bluff; Zygor Forever NPCData.lua + Wowhead Forever npc=8722; GEMETEN 2026-11-17; Wowhead agrees (medoid 38.8,50.4 of 4 pts)
	{ kind = "bank", npc = 2996, name = "Torn", side = "H", map = 1456, x = 47.62, y = 58.58 }, -- Thunder Bluff; Zygor Forever NPCData.lua + Wowhead Forever npc=2996; GEMETEN 2026-11-17; Wowhead agrees (medoid 47.4,58.4 of 4 pts)
	{ kind = "bank", npc = 8356, name = "Chesmu", side = "H", map = 1456, x = 47.13, y = 57.89 }, -- Thunder Bluff; Zygor Forever NPCData.lua + Wowhead Forever npc=8356; GEMETEN 2026-11-17; Wowhead agrees (medoid 46.4,58.4 of 3 pts)
	{ kind = "bank", npc = 8357, name = "Atepa", side = "H", map = 1456, x = 47.20, y = 59.32 }, -- Thunder Bluff; Zygor Forever NPCData.lua + Wowhead Forever npc=8357; GEMETEN 2026-11-17; Wowhead agrees (medoid 46.4,58.8 of 2 pts)
	{ kind = "inn", npc = 6746, name = "Innkeeper Pala", side = "H", map = 1456, x = 45.81, y = 64.71 }, -- Thunder Bluff; Zygor Forever NPCData.lua + Wowhead Forever npc=6746; GEMETEN 2026-11-17; Wowhead medoid DIFFERS by 1.2 (medoid 45.4,63.6 of 5 pts; nearest Wowhead pt is 0.1 off)
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1456, x = 45.23, y = 59.39 }, -- Thunder Bluff; Zygor Forever _MailboxData (value) + HandyNotes_MapNotes Forever pin agrees (0.49 off, compared only) + Wowhead Forever object=143985: 11 pts within 2.0, centre 44.9,59.3; GEMETEN 2026-11-17; 3 sources agree
	-- Undercity
	{ kind = "auction", npc = 8672, name = "Auctioneer Leeka", side = "H", map = 1458, x = 67.54, y = 52.41 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=8672; GEMETEN 2026-11-17; Wowhead agrees (medoid 67.4,52.2 of 3 pts); wowfdb agrees (67.5,52.4)
	{ kind = "auction", npc = 8721, name = "Auctioneer Epitwee", side = "H", map = 1458, x = 64.41, y = 52.41 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=8721; GEMETEN 2026-11-17; Wowhead agrees (medoid 64.0,52.2 of 3 pts); wowfdb agrees (64.4,52.4)
	{ kind = "auction", npc = 15675, name = "Auctioneer Stockton", side = "H", map = 1458, x = 71.42, y = 46.68 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=15675; GEMETEN 2026-11-17; Wowhead agrees (medoid 71.2,47.0 of 4 pts); wowfdb agrees (71.4,46.7)
	{ kind = "auction", npc = 15676, name = "Auctioneer Yarly", side = "H", map = 1458, x = 71.50, y = 41.90 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=15676; GEMETEN 2026-11-17; Wowhead agrees (medoid 71.4,41.4 of 5 pts); wowfdb agrees (71.5,41.9)
	{ kind = "auction", npc = 15682, name = "Auctioneer Cain", side = "H", map = 1458, x = 67.65, y = 35.89 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=15682; GEMETEN 2026-11-17; Wowhead medoid DIFFERS by 1.0 (medoid 68.4,36.6 of 5 pts; nearest Wowhead pt is 0.2 off); wowfdb agrees (67.7,35.9)
	{ kind = "auction", npc = 15683, name = "Auctioneer Naxxremis", side = "H", map = 1458, x = 64.39, y = 35.80 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=15683; GEMETEN 2026-11-17; Wowhead agrees (medoid 64.0,36.0 of 4 pts); wowfdb agrees (64.4,35.8)
	{ kind = "auction", npc = 15684, name = "Auctioneer Tricket", side = "H", map = 1458, x = 60.49, y = 41.75 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=15684; GEMETEN 2026-11-17; Wowhead agrees (medoid 60.4,41.4 of 5 pts); wowfdb agrees (60.5,41.8)
	{ kind = "auction", npc = 15686, name = "Auctioneer Rhyker", side = "H", map = 1458, x = 60.46, y = 46.44 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=15686; GEMETEN 2026-11-17; Wowhead agrees (medoid 60.6,46.8 of 5 pts); wowfdb agrees (60.5,46.4)
	{ kind = "bank", npc = 2458, name = "Randolph Montague", side = "H", map = 1458, x = 65.93, y = 43.42 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=2458; GEMETEN 2026-11-17; Wowhead agrees (medoid 66.0,43.0 of 4 pts); wowfdb agrees (65.9,43.4)
	{ kind = "bank", npc = 2459, name = "Mortimer Montague", side = "H", map = 1458, x = 66.41, y = 44.06 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=2459; GEMETEN 2026-11-17; Wowhead medoid DIFFERS by 1.5 (medoid 66.6,42.6 of 4 pts; nearest Wowhead pt is 0.4 off); wowfdb agrees (66.4,44.1)
	{ kind = "bank", npc = 4549, name = "William Montague", side = "H", map = 1458, x = 65.96, y = 44.75 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=4549; GEMETEN 2026-11-17; Wowhead agrees (medoid 66.0,44.2 of 5 pts); wowfdb agrees (66.0,44.8)
	{ kind = "bank", npc = 4550, name = "Ophelia Montague", side = "H", map = 1458, x = 65.55, y = 44.07 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=4550; GEMETEN 2026-11-17; Wowhead agrees (medoid 65.8,44.0 of 4 pts); wowfdb agrees (65.6,44.1)
	{ kind = "inn", npc = 6741, name = "Innkeeper Norman", side = "H", map = 1458, x = 67.73, y = 37.89 }, -- Undercity; Zygor Forever NPCData.lua + Wowhead Forever npc=6741; GEMETEN 2026-11-17; Wowhead agrees (medoid 67.4,38.2 of 4 pts); wowfdb agrees (67.7,37.9)
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1458, x = 62.00, y = 51.50 }, -- Undercity; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.17 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1458, x = 62.10, y = 36.50 }, -- Undercity; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.21 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "H", map = 1458, x = 66.50, y = 50.00 }, -- Undercity; wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1458, x = 68.16, y = 38.26 }, -- Undercity; Zygor Forever _MailboxData (value) + wowfdb.com agrees (68.0,38.3) + HandyNotes_MapNotes Forever pin agrees (0.35 off, compared only); GEMETEN 2026-11-17; 3 sources agree
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1458, x = 69.80, y = 36.60 }, -- Undercity; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.13 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1458, x = 69.80, y = 51.60 }, -- Undercity; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.23 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	{ kind = "mail", npc = nil, name = nil, side = "H", map = 1458, x = 71.70, y = 61.50 }, -- Undercity; wowfdb.com (value) + HandyNotes_MapNotes Forever pin agrees (0.20 off, compared only); GEMETEN 2026-11-17; 2 sources agree; side AFGELEID from the city
	-- Gadgetzan (Tanaris)
	{ kind = "auction", npc = 8661, name = "Auctioneer Beardo", side = "both", neutral = true, map = 1446, x = 51.95, y = 29.65 }, -- Gadgetzan (Tanaris); Zygor Forever NPCData.lua + Wowhead Forever npc=8661; GEMETEN 2026-11-17; Wowhead agrees (medoid 52.0,29.4 of 2 pts); neutral Blackwater house
	{ kind = "bank", npc = 7799, name = "Gimblethorn", side = "both", map = 1446, x = 52.29, y = 28.91 }, -- Gadgetzan (Tanaris); Zygor Forever NPCData.lua + Wowhead Forever npc=7799; GEMETEN 2026-11-17; Wowhead agrees (medoid 52.2,28.8 of 1 pts)
	{ kind = "bank", npc = 8124, name = "Qizzik", side = "both", map = 1446, x = 52.37, y = 28.94 }, -- Gadgetzan (Tanaris); Zygor Forever NPCData.lua + Wowhead Forever npc=8124; GEMETEN 2026-11-17; Wowhead agrees (medoid 52.4,28.8 of 1 pts)
	{ kind = "inn", npc = 7733, name = "Innkeeper Fizzgrimble", side = "both", map = 1446, x = 52.50, y = 27.91, area = 976, town = "Gadgetzan" }, -- Gadgetzan (Tanaris); Zygor Forever NPCData.lua + Wowhead Forever npc=7733; GEMETEN 2026-11-17; Wowhead agrees (medoid 52.4,27.8 of 2 pts)
	{ kind = "mail", npc = nil, name = nil, side = "both", map = 1446, x = 52.33, y = 27.81 }, -- Gadgetzan (Tanaris); Zygor Forever _MailboxData (value) + Wowhead Forever object=144112: 2 pts within 2.0, centre 52.5,27.9; GEMETEN 2026-11-17; 2 sources agree
	-- Everlook (Winterspring)
	{ kind = "auction", npc = 9857, name = "Auctioneer Grizzlin", side = "both", neutral = true, map = 1452, x = 61.44, y = 37.20 }, -- Everlook (Winterspring); Zygor Forever NPCData.lua + Wowhead Forever npc=9857; GEMETEN 2026-11-17; Wowhead agrees (medoid 61.4,37.2 of 1 pts); neutral Blackwater house
	{ kind = "bank", npc = 13917, name = "Izzy Coppergrab", side = "both", map = 1452, x = 61.45, y = 36.97 }, -- Everlook (Winterspring); Zygor Forever NPCData.lua + Wowhead Forever npc=13917; GEMETEN 2026-11-17; Wowhead agrees (medoid 61.4,37.0 of 1 pts)
	{ kind = "inn", npc = 11118, name = "Innkeeper Vizzie", side = "both", map = 1452, x = 61.35, y = 38.83, area = 2255, town = "Everlook" }, -- Everlook (Winterspring); Zygor Forever NPCData.lua + Wowhead Forever npc=11118; GEMETEN 2026-11-17; Wowhead agrees (medoid 61.2,38.8 of 1 pts)
	{ kind = "mail", npc = nil, name = nil, side = "both", map = 1452, x = 61.27, y = 38.62 }, -- Everlook (Winterspring); Zygor Forever _MailboxData (value) + Wowhead Forever object=176404: 2 pts within 2.0, centre 61.2,38.5; GEMETEN 2026-11-17; 2 sources agree
	-- Booty Bay (Stranglethorn Vale)
	{ kind = "auction", npc = 9858, name = "Auctioneer Kresky", side = "both", neutral = true, map = 1434, x = 27.77, y = 77.04 }, -- Booty Bay (Stranglethorn Vale); Zygor Forever NPCData.lua + Wowhead Forever npc=9858; GEMETEN 2026-11-17; Wowhead agrees (medoid 27.8,77.0 of 1 pts); neutral Blackwater house
	{ kind = "auction", npc = 15677, name = "Auctioneer Graves", side = "both", neutral = true, map = 1434, x = 28.42, y = 75.91 }, -- Booty Bay (Stranglethorn Vale); Zygor Forever NPCData.lua + Wowhead Forever npc=15677; GEMETEN 2026-11-17; Wowhead agrees (medoid 28.4,75.8 of 1 pts); neutral Blackwater house
	{ kind = "auction", npc = 15681, name = "Auctioneer O'reely", side = "both", neutral = true, map = 1434, x = 26.58, y = 76.34 }, -- Booty Bay (Stranglethorn Vale); Zygor Forever NPCData.lua + Wowhead Forever npc=15681; GEMETEN 2026-11-17; Wowhead agrees (medoid 26.6,76.4 of 1 pts); neutral Blackwater house
	{ kind = "bank", npc = 2625, name = "Viznik Goldgrubber", side = "both", map = 1434, x = 26.53, y = 76.57 }, -- Booty Bay (Stranglethorn Vale); Zygor Forever NPCData.lua + Wowhead Forever npc=2625; GEMETEN 2026-11-17; Wowhead agrees (medoid 26.6,76.4 of 2 pts)
	{ kind = "bank", npc = 8123, name = "Rickle Goldgrubber", side = "both", map = 1434, x = 26.51, y = 76.46 }, -- Booty Bay (Stranglethorn Vale); Zygor Forever NPCData.lua + Wowhead Forever npc=8123; GEMETEN 2026-11-17; Wowhead agrees (medoid 26.4,76.4 of 2 pts)
	{ kind = "inn", npc = 6807, name = "Innkeeper Skindle", side = "both", map = 1434, x = 27.03, y = 77.31, area = 35, town = "Booty Bay" }, -- Booty Bay (Stranglethorn Vale); Zygor Forever NPCData.lua + Wowhead Forever npc=6807; GEMETEN 2026-11-17; Wowhead agrees (medoid 27.0,77.2 of 1 pts)
	{ kind = "mail", npc = nil, name = nil, side = "both", map = 1434, x = 26.70, y = 76.36 }, -- Booty Bay (Stranglethorn Vale); Zygor Forever _MailboxData (value) + wowfdb 26.7,76.4 agrees; GEMETEN 2026-12-06 (DORPSBUSSEN_RONDE_B); 2 sources agree
	-- Valanaar (Zephras Isle)
	{ kind = "auction", npc = 257037, name = "Zelena Favorbreeze", side = "both", map = 2521, x = 57.80, y = 77.00 }, -- Valanaar (Zephras Isle); Zygor Forever NPCData.lua + Wowhead Forever npc=257037; GEMETEN 2026-11-17; Wowhead agrees (medoid 57.8,77.0 of 1 pts); wowfdb agrees (57.9,77.0); which auction house she opens (faction or neutral) is NOT measured
	{ kind = "bank", npc = 257036, name = "Baelann Favorbreeze", side = "both", map = 2521, x = 57.60, y = 77.00 }, -- Valanaar (Zephras Isle); Zygor Forever NPCData.lua + Wowhead Forever npc=257036; GEMETEN 2026-11-17; Wowhead agrees (medoid 57.6,77.0 of 1 pts); wowfdb agrees (57.7,77.1)
	{ kind = "inn", npc = 255940, name = "Donaal Downbreeze", side = "both", map = 2521, x = 62.20, y = 72.60, area = 16638, town = "Valanaar" }, -- Valanaar (Zephras Isle); Zygor Forever NPCData.lua + Wowhead Forever npc=255940; GEMETEN 2026-11-17; Wowhead agrees (medoid 62.2,72.6 of 1 pts); wowfdb agrees (61.6,73.3)
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "both", map = 2521, x = 58.20, y = 76.50 }, -- Valanaar (Zephras Isle); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "both", map = 2521, x = 62.30, y = 73.80 }, -- Valanaar (Zephras Isle); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- Dalaran (Alterac Mountains)
	{ kind = "bank", npc = 275210, name = "Teller Rames", side = "A", map = 1416, x = 22.80, y = 64.40 }, -- Dalaran (Alterac Mountains), east bank; Zygor Forever NPCData.lua + Wowhead Forever npc=275210; GEMETEN 2026-11-17; Wowhead agrees (medoid 22.8,64.4 of 2 pts); wowfdb agrees (22.9,64.5)
	{ kind = "bank", npc = 275212, name = "Teller Hanners", side = "A", map = 1416, x = 23.00, y = 65.00 }, -- Dalaran (Alterac Mountains), east bank; Zygor Forever NPCData.lua + Wowhead Forever npc=275212; GEMETEN 2026-11-17; Wowhead agrees (medoid 23.0,65.0 of 1 pts); wowfdb agrees (23.0,65.1)
	{ kind = "bank", npc = 275214, name = "Teller Althiellis", side = "A", map = 1416, x = 22.29, y = 65.50 }, -- Dalaran (Alterac Mountains), east bank; Zygor Forever NPCData.lua + Wowhead Forever npc=275214; GEMETEN 2026-11-17; Zygor has no side for this row (s??); the Zygor line is commented out in its own file; Wowhead agrees (medoid 22.2,65.4 of 2 pts); side A per urgametips.com Dalaran Bankers page (28 Oct 2026)
	{ kind = "bank", npc = 275243, name = "Teller Gee", side = "A", map = 1416, x = 10.55, y = 68.52 }, -- Dalaran (Alterac Mountains), west bank; Zygor Forever NPCData.lua + Wowhead Forever npc=275243; GEMETEN 2026-11-17; Wowhead agrees (medoid 10.4,68.4 of 4 pts); wowfdb agrees (10.4,68.6)
	{ kind = "bank", npc = 275253, name = "Teller Plushner", side = "A", map = 1416, x = 10.40, y = 69.20 }, -- Dalaran (Alterac Mountains), west bank; Zygor Forever NPCData.lua + Wowhead Forever npc=275253; GEMETEN 2026-11-17; Zygor has no side for this row (s??); the Zygor line is commented out in its own file; Wowhead agrees (medoid 10.4,69.2 of 2 pts); side A per urgametips.com Dalaran Bankers page (28 Oct 2026)
	{ kind = "bank", npc = 275240, name = "Teller Almeida", side = "A", map = 1416, x = 11.00, y = 68.80 }, -- Dalaran (Alterac Mountains), west bank; Zygor Forever NPCData.lua + Wowhead Forever npc=275240; GEMETEN 2026-11-17; Zygor has no side for this row (s??); the Zygor line is commented out in its own file; Wowhead agrees (medoid 11.0,68.8 of 1 pts); side A per urgametips.com Dalaran Bankers page (28 Oct 2026)
	{ kind = "bank", npc = 275252, name = "Paymaster Amadi", side = "A", map = 1416, x = 10.20, y = 68.40 }, -- Dalaran (Alterac Mountains), west bank; Zygor Forever NPCData.lua + Wowhead Forever npc=275252; GEMETEN 2026-11-17; Zygor has no side for this row (s??); the Zygor line is commented out in its own file; Wowhead agrees (medoid 10.2,68.4 of 2 pts); side AFGELEID: stands in the same bank as the tellers, no source names a side
	{ kind = "bank", npc = 275251, name = "Paymaster Chang", side = "A", map = 1416, x = 10.80, y = 68.00 }, -- Dalaran (Alterac Mountains), west bank; Zygor Forever NPCData.lua + Wowhead Forever npc=275251; GEMETEN 2026-11-17; Zygor has no side for this row (s??); the Zygor line is commented out in its own file; Wowhead agrees (medoid 10.8,68.0 of 1 pts); side AFGELEID: stands in the same bank as the tellers, no source names a side
	{ kind = "inn", npc = 32413, name = "Isirami Fairwind", side = "A", map = 1416, x = 12.20, y = 66.50, area = 279, town = "Dalaran" }, -- Dalaran (Alterac Mountains); Zygor Forever NPCData.lua + Wowhead Forever npc=32413; GEMETEN 2026-11-17; Wowhead agrees (medoid 12.2,66.2 of 2 pts); wowfdb agrees (12.2,66.3)
	{ kind = "inn", npc = 28687, name = "Amisi Azuregaze", side = "A", map = 1416, x = 18.20, y = 66.40, area = 279, town = "Dalaran" }, -- Dalaran (Alterac Mountains); Wowhead Forever npc=28687 (medoid of 2 pts); GEMETEN 2026-11-17; not in Zygor's lists; wowfdb agrees (18.2,66.5); side A per wowfdb.com (Alliance); npc id confirmed by the Wowhead Forever tooltip (name, Innkeeper, Kirin Tor)
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 12.40, y = 68.30 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 12.70, y = 52.70 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 13.20, y = 64.10 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 14.30, y = 66.90 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 15.10, y = 69.50 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 15.30, y = 63.20 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 17.90, y = 71.40 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 18.10, y = 64.50 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 18.50, y = 61.50 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 19.00, y = 66.50 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 19.20, y = 73.70 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 20.70, y = 64.50 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- ONE SOURCE: { kind = "mail", npc = nil, name = nil, side = "A", map = 1416, x = 20.70, y = 65.70 }, -- Dalaran (Alterac Mountains); wowfdb.com (value); GEMETEN 2026-11-17; one source only, not taken as a live row; side AFGELEID from the city
	-- Village mailboxes (kind "mail"), 6 Dec 2026. Rob via Sparring 06-12, letterlijk: "ik kies ook B, ook dorpen, want
	-- we willen natuurlijk wel dat we wat dichterbij kunnen." Research: docs/forever/DORPSBUSSEN_RONDE_A_2026-12-06.md
	-- (mh-research-a) + DORPSBUSSEN_RONDE_B_2026-12-06.md (mh-research, chapter 8 = this list). Same rule as the city
	-- mailboxes: live only when 2+ sources agree. Z = Zygor Forever ZGV._MailboxData (the value), F = wowfdb.com zone map,
	-- W = Wowhead Forever mailbox object; all GEMETEN 6 Dec 2026. uiMap ids GEMETEN in the Forever DB2 UiMap (71309).
	-- side: Zygor's flag, checked against the faction tags of the NPCs around each box on wowfdb (tags GEMETEN, side
	-- AFGELEID). The 24 one-source boxes (Hyjal 2482, Zephras Isle 2521, Riverglades 2548, Alterac/Dalaran 1416, Felwood,
	-- Mulgore 33.8,21.9 …) are NOT here. Gadgetzan and Everlook are in the block above. 37 rows here + Booty Bay above.
	-- The town names in the comments are labels (AFGELEID from the research tables); map, x, y and side are the data.
	{ kind = "mail", side = "H", map = 1417, x = 73.85, y = 33.10 }, -- Arathi Highlands (Hammerfall); Z+F+W agree
	{ kind = "mail", side = "H", map = 1418, x = 3.82, y = 47.29 }, -- Badlands (Kargath); Z+F+W agree
	{ kind = "mail", side = "A", map = 1419, x = 64.05, y = 19.21 }, -- Blasted Lands (Nethergarde Keep); Z+F+W agree
	{ kind = "mail", side = "A", map = 1426, x = 47.02, y = 52.58 }, -- Dun Morogh (Kharanos); Z+F+W agree
	{ kind = "mail", side = "A", map = 1431, x = 73.72, y = 46.10 }, -- Duskwood (Darkshire); Z+F+W agree
	{ kind = "mail", side = "A", map = 1429, x = 42.91, y = 65.51 }, -- Elwynn Forest (Goldshire); Z+F+W agree
	{ kind = "mail", side = "both", map = 1423, x = 71.2, y = 48.9 }, -- Eastern Plaguelands (Light's Hope); F + W 181236 agree (no Zygor row; EPL has a different map frame in Forever, wowfdb is in it)
	{ kind = "mail", side = "A", map = 1424, x = 50.41, y = 58.69 }, -- Hillsbrad Foothills (Southshore); Z+F+W agree; Zygor flag A
	{ kind = "mail", side = "H", map = 1424, x = 62.37, y = 19.70 }, -- Hillsbrad Foothills (Tarren Mill); Z+F+W agree; Zygor flag H
	{ kind = "mail", side = "A", map = 1432, x = 34.81, y = 47.73 }, -- Loch Modan (Thelsamar); Z+F+W agree
	{ kind = "mail", side = "A", map = 1433, x = 21.3, y = 46.5 }, -- Redridge Mountains (Lakeshire); F + W 21.4-21.6 agree; Zygor 26.41 is the Classic map frame (Redridge moved 5.086 in Forever, GEMETEN by round B) = not used
	{ kind = "mail", side = "H", map = 1421, x = 43.40, y = 41.52 }, -- Silverpine Forest (The Sepulcher); Z+F+W agree
	{ kind = "mail", side = "H", map = 1434, x = 32.51, y = 28.65 }, -- Stranglethorn Vale (Grom'gol); Z+F+W agree
	{ kind = "mail", side = "H", map = 1435, x = 45.44, y = 55.13 }, -- Swamp of Sorrows (Stonard); Z+F+W agree
	{ kind = "mail", side = "A", map = 1425, x = 14.04, y = 45.70 }, -- The Hinterlands (Aerie Peak); Z+F+W agree; Zygor flag A
	{ kind = "mail", side = "H", map = 1425, x = 78.84, y = 80.50 }, -- The Hinterlands (Revantusk Village); Z+F+W agree; Zygor flag H
	{ kind = "mail", side = "H", map = 1420, x = 61.49, y = 53.07 }, -- Tirisfal Glades (Brill); Z+F+W agree
	{ kind = "mail", side = "A", map = 1436, x = 53.10, y = 53.33 }, -- Westfall (Sentinel Hill); Z+F+W agree
	{ kind = "mail", side = "A", map = 1437, x = 10.85, y = 59.72 }, -- Wetlands (Menethil Harbor); Z+F+W agree
	{ kind = "mail", side = "A", map = 1440, x = 36.33, y = 50.22 }, -- Ashenvale (Astranaar); Z+F+W agree; Zygor flag A
	{ kind = "mail", side = "H", map = 1440, x = 73.62, y = 60.88 }, -- Ashenvale (Splintertree Post); Z+F+W agree; Zygor flag H
	{ kind = "mail", side = "A", map = 1439, x = 37.32, y = 43.73 }, -- Darkshore (Auberdine); Z+F+W agree
	{ kind = "mail", side = "H", map = 1443, x = 24.78, y = 68.75 }, -- Desolace (Shadowprey Village); Z+F+W agree; Zygor flag H
	{ kind = "mail", side = "A", map = 1443, x = 65.43, y = 6.80 }, -- Desolace (Nijel's Point); Z+F+W agree; Zygor flag A
	{ kind = "mail", side = "H", map = 1411, x = 51.90, y = 42.15 }, -- Durotar (Razor Hill); Z+F+W agree
	{ kind = "mail", side = "A", map = 1445, x = 65.96, y = 45.28 }, -- Dustwallow Marsh (Theramore); Z+F+W agree
	{ kind = "mail", side = "A", map = 1444, x = 31.26, y = 43.80 }, -- Feralas (Feathermoon Stronghold); Z+F+W agree; Zygor flag A
	{ kind = "mail", side = "H", map = 1444, x = 74.87, y = 44.00 }, -- Feralas (Camp Mojache); Z+F+W agree; Zygor flag H
	{ kind = "mail", side = "H", map = 1412, x = 46.24, y = 63.50 }, -- Mulgore (Bloodhoof Village); Z+F+W agree (Zygor already in the Forever map frame)
	{ kind = "mail", side = "both", map = 1451, x = 51.74, y = 37.96 }, -- Silithus (Cenarion Hold); Z+F+W agree
	{ kind = "mail", side = "A", map = 1442, x = 36.01, y = 7.20 }, -- Stonetalon Mountains (Stonetalon Peak); Z+F+W agree; Zygor flag A
	{ kind = "mail", side = "H", map = 1442, x = 48.00, y = 61.13 }, -- Stonetalon Mountains (Sun Rock Retreat); Z+F+W agree; Zygor flag H
	{ kind = "mail", side = "A", map = 1438, x = 56.11, y = 58.42 }, -- Teldrassil (Dolanaar); Z+F+W agree
	{ kind = "mail", side = "H", map = 1413, x = 52.02, y = 30.43 }, -- The Barrens (Crossroads); Z+F+W agree; Zygor flag H
	{ kind = "mail", side = "both", map = 1413, x = 62.16, y = 39.18 }, -- The Barrens (Ratchet); Z+F+W agree
	{ kind = "mail", side = "H", map = 1413, x = 45.07, y = 58.67 }, -- The Barrens (Camp Taurajo); Z+F+W agree; Zygor flag H
	{ kind = "mail", side = "H", map = 1441, x = 45.85, y = 51.05 }, -- Thousand Needles (Freewind Post); Z+F+W agree

	-- Every other inn (kind "inn"), 20 Nov 2026. Rob via sparring: "Zoek online uit waar dan overal herbergen zijn, onder
	-- andere ook voor Richard." (= Ratchet). Two sources for EVERY row, GEMETEN 20 Nov 2026: Zygor Forever
	-- Libs-Forever/LibRover-1.0/data_inns.lua (the value, per the coordinate rule: HandyNotes_WoWForever has no inns,
	-- 0 hits against 417 other NPC lines) + the Wowhead Forever npc tooltip (name, subtitle "Innkeeper", spawns; all
	-- within 0.4 of Zygor except Aerie Peak, 0.35 to the nearest of 2 spawns). side = Zygor's faction (B = both).
	-- area = AreaTable id (Forever DB2 1.60.1.70959) for the town's name in the client's language; town = English
	-- fallback. map = UiMap id (same DB2). Starter-area hearth points without an innkeeper are left out.
	{ kind = "inn", npc = 6736, name = "Innkeeper Keldamyr", side = "A", map = 1438, x = 55.62, y = 59.79, area = 186, town = "Dolanaar" }, -- Teldrassil; Wowhead 55.6,59.8
	{ kind = "inn", npc = 1247, name = "Innkeeper Belm", side = "A", map = 1426, x = 47.38, y = 52.52, area = 131, town = "Kharanos" }, -- Dun Morogh (Thunderbrew Distillery); Wowhead 47.4,52.4 + 47.4,52.6
	{ kind = "inn", npc = 295, name = "Innkeeper Farley", side = "A", map = 1429, x = 43.77, y = 65.80, area = 87, town = "Goldshire" }, -- Elwynn Forest; Wowhead 43.8,65.8
	{ kind = "inn", npc = 6737, name = "Innkeeper Shaussiy", side = "A", map = 1439, x = 37.04, y = 44.13, area = 442, town = "Auberdine" }, -- Darkshore; Wowhead 37,44
	{ kind = "inn", npc = 6734, name = "Innkeeper Hearthstove", side = "A", map = 1432, x = 35.53, y = 48.40, area = 144, town = "Thelsamar" }, -- Loch Modan (Stoutlager Inn); Wowhead 35.4,48.4
	{ kind = "inn", npc = 8931, name = "Innkeeper Heather", side = "A", map = 1436, x = 52.86, y = 53.72, area = 108, town = "Sentinel Hill" }, -- Westfall; Wowhead 52.8,53.6
	{ kind = "inn", npc = 6727, name = "Innkeeper Brianna", side = "A", map = 1433, x = 21.8, y = 44.8, area = 69, town = "Lakeshire" }, -- Redridge Mountains; Wowhead spawn 21.8,44.8 = Forever frame. Zygor 27.01,44.82 and Wowhead 26.8,44.x are the Classic frame: Redridge's Forever map is shifted 5.1 (the Lakeshire flight master row below, DB2 25.34 vs Classic 30.5). Fixed 20 Nov 2026
	{ kind = "inn", npc = 1464, name = "Innkeeper Helbrek", side = "A", map = 1437, x = 10.70, y = 60.95, area = 150, town = "Menethil Harbor" }, -- Wetlands (Deepwater Tavern); Wowhead 10.6,60.8
	{ kind = "inn", npc = 6790, name = "Innkeeper Trelayne", side = "A", map = 1431, x = 73.87, y = 44.41, area = 42, town = "Darkshire" }, -- Duskwood; Wowhead 73.8,44.4
	{ kind = "inn", npc = 6738, name = "Innkeeper Kimlya", side = "A", map = 1440, x = 36.99, y = 49.22, area = 415, town = "Astranaar" }, -- Ashenvale; Wowhead 37,49.2
	{ kind = "inn", npc = 12196, name = "Innkeeper Kaylisk", side = "H", map = 1440, x = 73.99, y = 60.65, area = 431, town = "Splintertree Post" }, -- Ashenvale; Wowhead 74,60.6
	{ kind = "inn", npc = 16458, name = "Innkeeper Faralia", side = "A", map = 1442, x = 35.79, y = 5.74, area = 467, town = "Stonetalon Peak" }, -- Stonetalon Mountains; Wowhead 35.6,5.8
	{ kind = "inn", npc = 7731, name = "Innkeeper Jayka", side = "H", map = 1442, x = 47.47, y = 62.13, area = 460, town = "Sun Rock Retreat" }, -- Stonetalon Mountains; Wowhead 47.4,62 + 47.6,62
	{ kind = "inn", npc = 11103, name = "Innkeeper Lyshaerya", side = "A", map = 1443, x = 66.27, y = 6.55, area = 608, town = "Nijel's Point" }, -- Desolace; Wowhead 66.2,6.6
	{ kind = "inn", npc = 11106, name = "Innkeeper Sikewa", side = "H", map = 1443, x = 24.09, y = 68.21, area = 2408, town = "Shadowprey Village" }, -- Desolace; Wowhead 24,68.2
	{ kind = "inn", npc = 6272, name = "Innkeeper Janene", side = "A", map = 1445, x = 66.59, y = 45.22, area = 513, town = "Theramore Isle" }, -- Dustwallow Marsh; Wowhead 66.6,45.2
	{ kind = "inn", npc = 6928, name = "Innkeeper Grosk", side = "H", map = 1411, x = 51.51, y = 41.64, area = 362, town = "Razor Hill" }, -- Durotar; Wowhead 51.4,41.6 + 51.6,41.6
	{ kind = "inn", npc = 6747, name = "Innkeeper Kauth", side = "H", map = 1412, x = 45.93, y = 64.16, area = 222, town = "Bloodhoof Village" }, -- Mulgore; Wowhead 46,64
	{ kind = "inn", npc = 5688, name = "Innkeeper Renee", side = "H", map = 1420, x = 61.71, y = 52.05, area = 159, town = "Brill" }, -- Tirisfal Glades (Gallows' End Tavern); Wowhead 61.6,52
	{ kind = "inn", npc = 6739, name = "Innkeeper Bates", side = "H", map = 1421, x = 43.18, y = 41.28, area = 228, town = "The Sepulcher" }, -- Silverpine Forest; Wowhead 43.2,41.2
	{ kind = "inn", npc = 3934, name = "Innkeeper Boorand Plainswind", side = "H", map = 1413, x = 51.99, y = 29.89, area = 380, town = "The Crossroads" }, -- The Barrens; Wowhead 52,29.8
	{ kind = "inn", npc = 6791, name = "Innkeeper Wiley", side = "both", map = 1413, x = 62.05, y = 39.41, area = 392, town = "Ratchet" }, -- The Barrens; Wowhead 62,39.4 (tooltip says Ratchet)
	{ kind = "inn", npc = 7714, name = "Innkeeper Byula", side = "H", map = 1413, x = 45.58, y = 59.04, area = 378, town = "Camp Taurajo" }, -- The Barrens; Wowhead 45.4,59 + 45.6,59
	{ kind = "inn", npc = 2388, name = "Innkeeper Shay", side = "H", map = 1424, x = 62.78, y = 19.03, area = 272, town = "Tarren Mill" }, -- Hillsbrad Foothills; Wowhead 62.6,19
	{ kind = "inn", npc = 2352, name = "Innkeeper Anderson", side = "A", map = 1424, x = 51.17, y = 58.93, area = 271, town = "Southshore" }, -- Hillsbrad Foothills; Wowhead 51,58.8
	{ kind = "inn", npc = 11116, name = "Innkeeper Abeqwa", side = "H", map = 1441, x = 46.07, y = 51.52, area = 484, town = "Freewind Post" }, -- Thousand Needles; Wowhead 46,51.4 + 46,51.6
	{ kind = "inn", npc = 9501, name = "Innkeeper Adegwa", side = "H", map = 1417, x = 73.84, y = 32.46, area = 321, town = "Hammerfall" }, -- Arathi Highlands; Wowhead 73.8,32.4 + 73.8,32.6; Zygor's row has npcid 7731 (Jayka of Sun Rock): a typo there, 9501 is the name in its own NPC list
	{ kind = "inn", npc = 5814, name = "Innkeeper Thulbek", side = "H", map = 1434, x = 31.49, y = 29.75, area = 117, town = "Grom'gol Base Camp" }, -- Stranglethorn Vale; Wowhead 31.4,29.6
	{ kind = "inn", npc = 6930, name = "Innkeeper Karakul", side = "H", map = 1435, x = 45.16, y = 56.66, area = 75, town = "Stonard" }, -- Swamp of Sorrows; Wowhead 45,56.6
	{ kind = "inn", npc = 9356, name = "Innkeeper Shul'kar", side = "H", map = 1418, x = 2.81, y = 45.85, area = 340, town = "Kargath" }, -- Badlands; Wowhead 2.8,45.8
	{ kind = "inn", npc = 7736, name = "Innkeeper Shyria", side = "A", map = 1444, x = 30.97, y = 43.49, area = 1116, town = "Feathermoon Stronghold" }, -- Feralas; Wowhead 31,43.4
	{ kind = "inn", npc = 7737, name = "Innkeeper Greul", side = "H", map = 1444, x = 74.80, y = 45.18, area = 1099, town = "Camp Mojache" }, -- Feralas; Wowhead 74.8,45
	{ kind = "inn", npc = 7744, name = "Innkeeper Thulfram", side = "A", map = 1425, x = 14.15, y = 41.57, area = 348, town = "Aerie Peak" }, -- The Hinterlands (Wildhammer Keep); Wowhead 13.4,41.8 + 13.8,41.6 (0.35 off)
	{ kind = "inn", npc = 14731, name = "Lard", side = "H", map = 1425, x = 78.14, y = 81.38, area = 3317, town = "Revantusk Village" }, -- The Hinterlands; Wowhead 78.2,81.2
	{ kind = "inn", npc = 15174, name = "Calandrath", side = "both", map = 1451, x = 51.89, y = 39.16, area = 3425, town = "Cenarion Hold" }, -- Silithus; Wowhead 51.8,39
	{ kind = "inn", npc = 16256, name = "Jessica Chambers", side = "both", map = 1423, x = 71.8, y = 48.5, area = 2268, town = "Light's Hope Chapel" }, -- Eastern Plaguelands; Zygor 81.62,58.07 and Wowhead 81.6,58 are the Classic frame (as for both Light's Hope flight masters below, DB2 node in the Forever frame ~10 lower). Converted with those two points: 71.79,48.51 (AFGELEID); wowfdb 71.8,48.5 (GEMETEN by mh-research). Fixed 20 Nov 2026; check in game
	{ kind = "inn", npc = 254089, name = "Coriella Calmbreeze", side = "both", map = 2521, x = 43.02, y = 43.24, area = 16624, town = "Shen'dar Village" }, -- Zephras Isle; Wowhead 43,43.2
	{ kind = "inn", npc = 257595, name = "Barracks Master Harlan", side = "A", map = 2548, x = 64.59, y = 84.18, area = 16724, town = "Farholde Keep" }, -- Riverglades; Wowhead 64.6,84
	-- Zygor marks the next two "GET MORE ACCURATE COORDS LATER"; Wowhead gives the same round values (one spawn each).
	-- Rog'Mar: no AreaTable row under that name (GEMETEN, 0 hits), so the English name is shown.
	{ kind = "inn", npc = 256675, name = "Innkeeper Toka", side = "H", map = 2548, x = 58.0, y = 45.0, town = "Rog'Mar" }, -- Riverglades; Wowhead 58,45
	{ kind = "inn", npc = 255894, name = "Innkeeper Zizplink", side = "both", map = 2548, x = 78.8, y = 54.0, area = 16727, town = "Powderfuse Port" }, -- Riverglades; Wowhead 78.8,54
	-- Five more that Zygor's data_inns.lua lacks (mh-research 20 Nov 2026: bindonforever.com per zone, foreverquestlog.com
	-- innkeeper list, Zygor NPCData.lua; each re-checked here in the Wowhead Forever tooltip: subtitle Innkeeper + spawns,
	-- GEMETEN). New Forever NPCs → Forever frame (AFGELEID). No area: the town has no measured subzone, the zone name shows.
	{ kind = "inn", npc = 243815, name = "Sebelia", side = "A", map = 2482, x = 70.8, y = 51.4, area = 16849, town = "Summit of Eternity" }, -- Mount Hyjal; Wowhead 70.8,51.4 + 70.8,51.6, Zygor NPCData 70.8,51.4 sA, wowfdb "Alliance"; Horde use NOT measured
	{ kind = "inn", npc = 258380, name = "Caitir Flinthew", side = "A", map = 2482, x = 15.6, y = 50.4 }, -- Mount Hyjal (west); Wowhead 15.6,50.4 + 15.6,50.6, Zygor 15.6,50.4 sA; faction line Ironforge
	{ kind = "inn", npc = 244512, name = "Ortak Lomgok", side = "H", map = 2482, x = 13.0, y = 52.8 }, -- Mount Hyjal (west); Wowhead 13,52.8, Zygor 12.9,52.59 (commented out there); faction line Orgrimmar → H AFGELEID
	{ kind = "inn", npc = 252691, name = "Adarien", side = "both", map = 2652, x = 42.4, y = 69.8 }, -- Shen'dralas; Wowhead 42.4,69.8 + 42.6,70; faction line Shen'dralar; "both" AFGELEID (one secondary source)
	{ kind = "inn", npc = 240482, name = "Berdun Cliffbrew", side = "A", map = 1447, x = 12.4, y = 77.2, area = 3137, town = "Talrendis Point" }, -- Azshara; Wowhead 12.4,77.2 + 12.6,77.2, Zygor guide 12.61,77.37; faction line Ironforge
	-- NOT taken: 241659 Markus Hearthfire (New Avalon, Eastern Plaguelands): whether he binds a Hearthstone in Forever is unknown.
	-- Flight masters (kind "flight"), Rob 18 Nov 2026: "net zoals flight masters.... kortom ... HELP !!!" -> "ja".
	-- Source: scratchpad forever_travel_data.lua (mh-research 18 Nov 2026), summary in docs/forever/REIZEN_2026-11-18.md.
	-- side GEMETEN in DB2 TaxiNodes 1.60.1.70959 (mount columns); x,y = mean of the Wowhead Forever spawns near the DB2
	-- node (frame conversion AFGELEID, hit within 0.4 on 63 points). Zygor/HandyNotes only compared (ARR).
	-- Light's Hope Chapel (Khaelyn, Georgia): DB2 node only, AFGELEID - check in game.
	{ kind = "flight", npc = 3310, name = "Doras", side = "H", map = 1454, x = 45.4, y = 63.9 }, -- Orgrimmar, Durotar; taxi node 23; WH-F 2 pts; DB2 45.28,63.75; zyg 0.28 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2995, name = "Tal", side = "H", map = 1456, x = 46.8, y = 49.7 }, -- Thunder Bluff, Mulgore; taxi node 22; WH-F 2 pts; DB2 46.65,49.90; zyg 0.23 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 3615, name = "Devrak", side = "H", map = 1413, x = 51.5, y = 30.3 }, -- Crossroads, The Barrens; taxi node 25; WH-F 2 pts; DB2 51.50,30.41; zyg 0.06 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 10378, name = "Omusa Thunderhorn", side = "H", map = 1413, x = 44.4, y = 59.0 }, -- Camp Taurajo, The Barrens; taxi node 77; WH-F 1 pt; DB2 44.46,59.10; zyg 0.16 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 16227, name = "Bragok", side = "both", map = 1413, x = 63.0, y = 37.2 }, -- Ratchet, The Barrens; taxi node 80; WH-F 1 pt, subtitle Flight Master, faction Ratchet; DB2 63.12,37.11, both mounts; zyg 0.09 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 4312, name = "Tharm", side = "H", map = 1442, x = 45.2, y = 59.8 }, -- Sun Rock Retreat, Stonetalon Mountains; taxi node 29; WH-F 1 pt; DB2 45.16,59.89; zyg 0.09 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 4407, name = "Teloren", side = "A", map = 1442, x = 36.5, y = 7.2 }, -- Stonetalon Peak, Stonetalon Mountains; taxi node 33; WH-F 2 pts; DB2 36.54,7.23; zyg 0.06 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 4317, name = "Nyse", side = "H", map = 1441, x = 45.0, y = 49.2 }, -- Freewind Post, Thousand Needles; taxi node 30; WH-F 1 pt; DB2 45.02,49.13; zyg 0.17 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 4319, name = "Thyssiana", side = "A", map = 1444, x = 89.5, y = 45.8 }, -- Thalanaar, Feralas; taxi node 31; WH-F 2 pts; DB2 89.46,45.87; zyg 0.05 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 8019, name = "Fyldren Moonfeather", side = "A", map = 1444, x = 30.2, y = 43.2 }, -- Feathermoon, Feralas; taxi node 41; WH-F 1 pt; DB2 30.26,43.32; zyg 0.06 agree; on Sardor Isle (ferry); mh-research 2026-11-18
	{ kind = "flight", npc = 8020, name = "Shyn", side = "H", map = 1444, x = 75.4, y = 44.2 }, -- Camp Mojache, Feralas; taxi node 42; WH-F 1 pt; DB2 75.43,44.31; zyg 0.17 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 4321, name = "Baldruc", side = "A", map = 1445, x = 67.5, y = 51.3 }, -- Theramore, Dustwallow Marsh; taxi node 32; WH-F 2 pts (no faction line); DB2 67.46,51.20, Alliance mount; zyg 0.02 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 11899, name = "Shardi", side = "H", map = 1445, x = 35.5, y = 31.8 }, -- Brackenwall Village, Dustwallow Marsh; taxi node 55; WH-F 2 pts; DB2 35.57,31.83; zyg 0.10 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 6706, name = "Baritanas Skyriver", side = "A", map = 1443, x = 64.6, y = 10.5 }, -- Nijel's Point, Desolace; taxi node 37; WH-F 2 pts; DB2 64.67,10.44; zyg 0.07 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 6726, name = "Thalon", side = "H", map = 1443, x = 21.5, y = 74.0 }, -- Shadowprey Village, Desolace; taxi node 38; WH-F 2 pts; DB2 21.56,74.04; zyg 0.16 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 7823, name = "Bera Stonehammer", side = "A", map = 1446, x = 51.0, y = 29.2 }, -- Gadgetzan, Tanaris; taxi node 39; WH-F 1 pt; DB2 50.95,29.33; zyg 0.15 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 7824, name = "Bulkrek Ragefist", side = "H", map = 1446, x = 51.6, y = 25.5 }, -- Gadgetzan, Tanaris; taxi node 40; WH-F 2 pts; DB2 51.62,25.52; zyg 0.06 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 3841, name = "Caylais Moonfeather", side = "A", map = 1439, x = 36.4, y = 45.5 }, -- Auberdine, Darkshore; taxi node 26; WH-F 2 pts; DB2 36.40,45.62; zyg 0.10 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 3838, name = "Vesprystus", side = "A", map = 1438, x = 58.4, y = 94.0 }, -- Rut'theran Village, Teldrassil; taxi node 27; WH-F 1 pt; DB2 58.40,93.93; zyg 0.02 agree; Rut'theran (y >= 86); mh-research 2026-11-18
	{ kind = "flight", npc = 4267, name = "Daelyshia", side = "A", map = 1440, x = 34.4, y = 48.0 }, -- Astranaar, Ashenvale; taxi node 28; WH-F 1 pt; DB2 34.50,48.01; zyg 0.01 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 11901, name = "Andruk", side = "H", map = 1440, x = 12.2, y = 33.8 }, -- Zoram'gar Outpost, Ashenvale; taxi node 58; WH-F 1 pt; DB2 12.19,33.77; zyg 0.04 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 12616, name = "Vhulgra", side = "H", map = 1440, x = 73.2, y = 61.5 }, -- Splintertree Post, Ashenvale; taxi node 61; WH-F 2 pts; DB2 73.26,61.67; zyg 0.09 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 8610, name = "Kroum", side = "H", map = 1447, x = 22.0, y = 49.6 }, -- Valormok, Azshara; taxi node 44; WH-F 1 pt; DB2 21.95,49.69; zyg 0.04 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 12577, name = "Jarrodenus", side = "A", map = 1447, x = 11.8, y = 77.5 }, -- Talrendis Point, Azshara; taxi node 64; WH-F 2 pts; DB2 11.90,77.48; zyg 0.13 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 11900, name = "Brakkar", side = "H", map = 1448, x = 34.4, y = 53.8 }, -- Bloodvenom Post, Felwood; taxi node 48; WH-F 1 pt; DB2 34.42,53.87; zyg 0.16 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 12578, name = "Mishellena", side = "A", map = 1448, x = 62.5, y = 24.1 }, -- Talonbranch Glade, Felwood; taxi node 65; WH-F 2 pts; DB2 62.46,24.19; zyg 0.14 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 10897, name = "Sindrayl", side = "A", map = 1450, x = 48.0, y = 67.2 }, -- Moonglade; taxi node 49; WH-F 1 pt; DB2 47.91,67.11; zyg 0.17 agree; UiMap 1450 = Moonglade (DB2 UiMap); mh-research 2026-11-18
	{ kind = "flight", npc = 12740, name = "Faustron", side = "H", map = 1450, x = 32.2, y = 66.5 }, -- Moonglade; taxi node 69; WH-F 2 pts; DB2 32.15,66.33; zyg 0.16 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 11138, name = "Maethrya", side = "A", map = 1452, x = 62.2, y = 36.5 }, -- Everlook, Winterspring; taxi node 52; WH-F 2 pts; DB2 62.33,36.64; zyg 0.17 agree; also flies to Mount Hyjal (TaxiPath 11530); mh-research 2026-11-18
	{ kind = "flight", npc = 11139, name = "Yugrek", side = "H", map = 1452, x = 60.4, y = 36.4 }, -- Everlook, Winterspring; taxi node 53; WH-F 1 pt; DB2 60.49,36.34; zyg 0.12 agree; also flies to Mount Hyjal (TaxiPath 11525); mh-research 2026-11-18
	{ kind = "flight", npc = 15177, name = "Cloud Skydancer", side = "A", map = 1451, x = 50.6, y = 34.5 }, -- Cenarion Hold, Silithus; taxi node 73; WH-F 2 pts; DB2 50.68,34.59; zyg 0.05 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 15178, name = "Runk Windtamer", side = "H", map = 1451, x = 48.8, y = 36.6 }, -- Cenarion Hold, Silithus; taxi node 72; WH-F 1 pt; DB2 48.83,36.72; zyg 0.14 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 10583, name = "Gryfe", side = "both", map = 1449, x = 45.2, y = 5.8 }, -- Marshal's Refuge, Un'Goro Crater; taxi node 79; WH-F 1 pt, subtitle Flight Master, faction Gadgetzan; DB2 45.30,5.97, both mounts; zyg 0.04 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 41861, name = "Fayran Elthas", side = "both", map = 2482, x = 68.6, y = 44.2 }, -- Summit of Eternity, Mount Hyjal; taxi node 559; WH-F 1 pt, subtitle Flight Master; DB2 68.64,44.11, both mounts; zyg 0.20 agree; reached only from Tainted Foothills (TaxiPath 11524/11528); mh-research 2026-11-18
	{ kind = "flight", npc = 260626, name = "Bluebell", side = "both", map = 2482, x = 55.0, y = 82.6 }, -- Tainted Foothills, Mount Hyjal; taxi node 3242; WH-F 2 pts, subtitle Flight Mistress, faction Cenarion Circle; DB2 55.10,82.55, both mounts; zyg 0.20 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 352, name = "Dungar Longdrink", side = "A", map = 1453, x = 71.1, y = 72.5 }, -- Stormwind, Elwynn; taxi node 2; WH-F 2 of 4 pts (66.0,62.6 + 66.2,62.4 = Classic frame, dropped); DB2 71.61,72.25; zyg 0.34 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 1573, name = "Gryth Thurden", side = "A", map = 1455, x = 55.7, y = 48.0 }, -- Ironforge, Dun Morogh; taxi node 6; WH-F 5 pts; DB2 55.89,47.87; zyg 0.31 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 523, name = "Thor", side = "A", map = 1436, x = 56.5, y = 52.5 }, -- Sentinel Hill, Westfall; taxi node 4; WH-F 4 pts; DB2 56.57,52.67; zyg 0.15 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 931, name = "Ariena Stormfeather", side = "A", map = 1433, x = 25.5, y = 59.5 }, -- Lakeshire, Redridge; taxi node 5; WH-F 4 of 7 pts (30.4-30.6,59.2-59.6 = Classic frame, dropped); DB2 25.34,58.99; zyg LibTaxi 0.04 agree, zyg NPCData 5.1 off (old frame); mh-research 2026-11-18
	{ kind = "flight", npc = 2409, name = "Felicia Maline", side = "A", map = 1431, x = 77.5, y = 44.5 }, -- Darkshire, Duskwood; taxi node 12; WH-F 3 pts; DB2 77.59,44.38; zyg 0.18 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 1571, name = "Shellei Brondir", side = "A", map = 1437, x = 9.5, y = 59.5 }, -- Menethil Harbor, Wetlands; taxi node 7; WH-F 3 pts; DB2 9.52,59.66; zyg 0.16 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 1572, name = "Thorgrum Borrelson", side = "A", map = 1432, x = 33.8, y = 50.6 }, -- Thelsamar, Loch Modan; taxi node 8; WH-F 2 pts; DB2 33.94,50.79; zyg 0.38 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2432, name = "Darla Harris", side = "A", map = 1424, x = 49.4, y = 52.4 }, -- Southshore, Hillsbrad; taxi node 14; WH-F 2 pts; DB2 49.44,52.10; zyg 0.14 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2389, name = "Zarise", side = "H", map = 1424, x = 60.2, y = 18.5 }, -- Tarren Mill, Hillsbrad; taxi node 13; WH-F 2 pts, Bat Handler; DB2 60.21,18.75; zyg 0.13 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2226, name = "Karos Razok", side = "H", map = 1421, x = 45.5, y = 42.5 }, -- The Sepulcher, Silverpine Forest; taxi node 10; WH-F 4 pts, Bat Handler; DB2 45.56,42.42; zyg 0.16 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 4551, name = "Michael Garrett", side = "H", map = 1458, x = 63.4, y = 48.2 }, -- Undercity, Tirisfal; taxi node 11; WH-F 5 pts, Bat Handler; DB2 63.09,48.32; zyg 0.34 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2835, name = "Cedrik Prose", side = "A", map = 1417, x = 45.6, y = 46.2 }, -- Refuge Pointe, Arathi; taxi node 16; WH-F 1 pt; DB2 45.79,46.13; zyg 0.18 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2851, name = "Urda", side = "H", map = 1417, x = 73.0, y = 32.6 }, -- Hammerfall, Arathi; taxi node 17; WH-F 1 pt; DB2 73.06,32.62; zyg 0.10 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 1387, name = "Thysta", side = "H", map = 1434, x = 32.5, y = 29.2 }, -- Grom'gol, Stranglethorn; taxi node 20; WH-F 2 pts; DB2 32.51,29.28; zyg 0.16 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2858, name = "Gringer", side = "H", map = 1434, x = 26.8, y = 77.0 }, -- Booty Bay, Stranglethorn; taxi node 18; WH-F 1 pt; DB2 26.82,77.00; zyg 0.12 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2859, name = "Gyll", side = "A", map = 1434, x = 27.5, y = 77.7 }, -- Booty Bay, Stranglethorn; taxi node 19; WH-F 2 pts; DB2 27.53,77.67; zyg 0.09 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2861, name = "Gorrik", side = "H", map = 1418, x = 4.0, y = 44.8 }, -- Kargath, Badlands; taxi node 21; WH-F 1 pt; DB2 4.06,44.89; zyg 0.02 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 8609, name = "Alexandra Constantine", side = "A", map = 1419, x = 65.5, y = 24.4 }, -- Nethergarde Keep, Blasted Lands; taxi node 45; WH-F 2 pts; DB2 65.49,24.43; zyg 0.07 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 13177, name = "Vahgruk", side = "H", map = 1428, x = 65.5, y = 24.3 }, -- Flame Crest, Burning Steppes; taxi node 70; WH-F 3 pts; DB2 65.58,24.22; zyg 0.23 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 2299, name = "Borgus Stoutarm", side = "A", map = 1428, x = 84.4, y = 68.2 }, -- Morgan's Vigil, Burning Steppes; taxi node 71; WH-F 1 pt; DB2 84.38,68.30; zyg 0.15 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 12617, name = "Khaelyn Steelwing", side = "A", map = 1423, x = 71.7, y = 49.6 }, -- Light's Hope Chapel, Eastern Plaguelands; taxi node 67; DB2 node 71.70,49.56 (Forever frame). WH-F 81.4-81.6,59.2 and zyg LibTaxi agree with EACH OTHER but both fit the Classic Era frame (81.52,59.23); zyg NPCData 0.11 from ours. CHECK IN GAME; mh-research 2026-11-18
	{ kind = "flight", npc = 12636, name = "Georgia", side = "H", map = 1423, x = 70.5, y = 47.6 }, -- Light's Hope Chapel, Eastern Plaguelands; taxi node 68; DB2 node 70.45,47.59 (Forever frame). WH-F 80.2,57.0 and zyg LibTaxi = Classic Era frame (80.12,57.05); zyg NPCData 0.09 from ours. Bat Handler. CHECK IN GAME; mh-research 2026-11-18
	{ kind = "flight", npc = 2941, name = "Lanie Reed", side = "A", map = 1427, x = 37.8, y = 30.5 }, -- Thorium Point, Searing Gorge; taxi node 74; WH-F 2 pts; DB2 37.89,30.43; zyg 0.39 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 3305, name = "Grisha", side = "H", map = 1427, x = 34.8, y = 30.5 }, -- Thorium Point, Searing Gorge; taxi node 75; WH-F 2 pts; DB2 34.83,30.58; zyg 0.37 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 6026, name = "Breyk", side = "H", map = 1435, x = 46.0, y = 54.5 }, -- Stonard, Swamp of Sorrows; taxi node 56; WH-F 2 pts; DB2 46.05,54.68; zyg 0.34 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 4314, name = "Gorkas", side = "H", map = 1425, x = 81.6, y = 81.8 }, -- Revantusk Village, The Hinterlands; taxi node 76; WH-F 1 pt; DB2 81.70,81.89; zyg 0.11 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 8018, name = "Guthrum Thunderfist", side = "A", map = 1425, x = 11.0, y = 46.0 }, -- Aerie Peak, The Hinterlands; taxi node 43; WH-F 1 pt, faction Wildhammer Clan; DB2 11.11,46.09, Alliance mount only (zyg NPCData says both: DB2 wins); zyg 0.17 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 12596, name = "Bibilfaz Featherwhistle", side = "A", map = 1422, x = 42.8, y = 85.0 }, -- Chillwind Camp, Western Plaguelands; taxi node 66; WH-F 1 pt; DB2 42.95,84.95; zyg 0.13 agree; mh-research 2026-11-18
	{ kind = "flight", npc = 257087, name = "Gretchen Mayberry", side = "A", map = 2548, x = 60.6, y = 81.5 }, -- Farholde Keep, Riverglades; taxi node 3276; WH-F 2 pts, faction Brotherhood of the Horse; DB2 60.59,81.57; zyg 0.07 agree; routes to Lakeshire/Morgan's Vigil/Thelsamar; mh-research 2026-11-18
	{ kind = "flight", npc = 255993, name = "Grakna", side = "H", map = 2548, x = 59.5, y = 45.0 }, -- Rog'mar, Riverglades; taxi node 3203; WH-F 2 pts; DB2 59.61,45.06; zyg 0.10 agree; routes to Hammerfall/Kargath/Stonard/Flame Crest; mh-research 2026-11-18
	-- Riding trainers (kind "riding"), 1 Dec 2026 (Sparring 01-12, beginners' questions, general 1; Rob's go for the
	-- queue). Research: C:\Users\RobHu\Tools\verhuizing\RIDING40_2026-12-01.md (mh-research). Each gives his race's
	-- "Learning to Ride" (level 40; QuestieDB race masks + Zygor + Spoken agree on the ids). x,y = Zygor Forever leveling
	-- guides (30 Nov; the coordinate rule: HandyNotes has no riding trainers), each within 0.2 of a Wowhead Forever spawn
	-- (GEMETEN 1 Dec). tag = Wowhead's English subtitle (no shared "Riding Trainer" title exists). race = UnitRace token.
	-- Tauren: Wowhead also lists 47.4-47.6,58.4-58.6; Zygor and Wowhead's guide use 46.8,61.8 (that is the one, AFGELEID).
	-- Whether ANOTHER race's trainer also sells Apprentice Riding: not measured.
	{ kind = "riding", npc = 4732, name = "Randal Hunter", tag = "Horse Riding Instructor", race = "Human", side = "A", map = 1429, x = 84.32, y = 64.87 }, -- Eastvale Logging Camp, Elwynn; quest 97170
	{ kind = "riding", npc = 4772, name = "Ultham Ironhorn", tag = "Ram Riding Instructor", race = "Dwarf", side = "A", map = 1426, x = 63.94, y = 50.10 }, -- Amberstill Ranch, Dun Morogh; quest 97018
	{ kind = "riding", npc = 7954, name = "Binjy Featherwhistle", tag = "Mechanostrider Pilot", race = "Gnome", side = "A", map = 1426, x = 49.15, y = 48.13 }, -- Steelgrill's Depot, Dun Morogh; quest 97188
	{ kind = "riding", npc = 4753, name = "Jartsam", tag = "Nightsaber Riding Instructor", race = "NightElf", side = "A", map = 1457, x = 38.42, y = 15.82 }, -- Darnassus; quest 97074
	{ kind = "riding", npc = 4752, name = "Kildar", tag = "Wolf Riding Instructor", race = "Orc", side = "H", map = 1454, x = 69.39, y = 13.11 }, -- Valley of Honor, Orgrimmar; quest 97194
	{ kind = "riding", npc = 7953, name = "Xar'Ti", tag = "Raptor Riding Trainer", race = "Troll", side = "H", map = 1411, x = 55.25, y = 75.57 }, -- Sen'jin Village, Durotar; quest 97200
	{ kind = "riding", npc = 4773, name = "Velma Warnam", tag = "Undead Horse Riding Instructor", race = "Scourge", side = "H", map = 1420, x = 60.09, y = 52.56 }, -- Brill, Tirisfal Glades; quest 97203
	{ kind = "riding", npc = 3690, name = "Kar Stormsinger", tag = "Kodo Riding Instructor", race = "Tauren", side = "H", map = 1412, x = 46.77, y = 61.98 }, -- Bloodhoof Village, Mulgore; quest 97204
	{ kind = "riding", npc = 265756, name = "Genn Fairweather", tag = "Stablemaster and Riding Trainer", race = "Skyborne", side = "both", map = 2521, x = 53.83, y = 81.33 }, -- Zephras Isle; both Skyborne races; quest 97205
	-- Pet / demon / portal trainers and stable masters (kinds "pettrainer", "demontrainer", "portaltrainer", "stable"),
	-- 1 Dec 2026 (Sparring 01-12 list 7 point 1, Hunter 10; Rob's go for the queue). mh-research 1 Dec: name, subtitle,
	-- zone and every spawn from the Wowhead Forever tooltip (tools/gamedata.py), x,y = the middle of the spawns, uiMap from
	-- DB2 UiMapAssignment 1.60.1.71139; each checked against Zygor Forever NPCData (all within 0.85 unless noted). side =
	-- Wowhead's faction line (AFGELEID: Stormwind/Ironforge/Darnassus/Gnomeregan = A, Orgrimmar/Undercity/Thunder Bluff/
	-- Darkspear = H, Booty Bay/Gadgetzan/Ratchet/Everlook/Cenarion Circle = both; else Zygor's side). HandyNotes_ClassTrainers
	-- (All Rights Reserved) was only compared: it has the same 6 + 17 + 12 trainers, no stable masters. Nothing copied.
	-- Portal trainers: which city's spells each teaches is not in DB2 or the tooltip (AFGELEID: his own city).
	{ kind = "portaltrainer", npc = 2485, name = "Larimaine Purdue", tag = "Portal Trainer", side = "A", map = 1453, x = 50.20, y = 86.00 },
	{ kind = "portaltrainer", npc = 2489, name = "Milstaff Stormeye", tag = "Portal Trainer", side = "A", map = 1455, x = 25.56, y = 7.72 },
	{ kind = "portaltrainer", npc = 4165, name = "Elissa Dumas", tag = "Portal Trainer", side = "A", map = 1457, x = 40.40, y = 82.08 },
	{ kind = "portaltrainer", npc = 5958, name = "Thuul", tag = "Portal Trainer", side = "H", map = 1454, x = 38.50, y = 85.55 },
	{ kind = "portaltrainer", npc = 2492, name = "Lexington Mortaim", tag = "Portal Trainer", side = "H", map = 1458, x = 84.13, y = 16.07 },
	{ kind = "portaltrainer", npc = 5957, name = "Birgitte Cranston", tag = "Portal Trainer", side = "H", map = 1456, x = 22.25, y = 17.25 }, -- faction line says Undercity; she stands in Thunder Bluff
	-- Pet trainers (none found in the Undercity: AFGELEID, an empty search proves nothing).
	{ kind = "pettrainer", npc = 2879, name = "Karrina Mekenda", tag = "Pet Trainer", side = "A", map = 1453, x = 67.47, y = 36.60 },
	{ kind = "pettrainer", npc = 10090, name = "Belia Thundergranite", tag = "Pet Trainer", side = "A", map = 1455, x = 70.50, y = 85.10 },
	{ kind = "pettrainer", npc = 10089, name = "Silvaria", tag = "Pet Trainer", side = "A", map = 1457, x = 42.20, y = 8.60 },
	{ kind = "pettrainer", npc = 258930, name = "Isaac Chan", tag = "Pet Trainer", side = "A", map = 1429, x = 41.67, y = 66.47 }, -- Goldshire; Zygor guide 0.16
	{ kind = "pettrainer", npc = 2878, name = "Peria Lamenur", tag = "Pet Trainer", side = "A", map = 1426, x = 46.60, y = 54.00 },
	{ kind = "pettrainer", npc = 3306, name = "Keldas", tag = "Pet Trainer", side = "A", map = 1438, x = 56.70, y = 59.50 },
	{ kind = "pettrainer", npc = 3545, name = "Claude Erksine", tag = "Pet Trainer", side = "A", map = 1432, x = 82.20, y = 62.60 },
	{ kind = "pettrainer", npc = 3698, name = "Bolyun", tag = "Pet Trainer", side = "A", map = 1440, x = 18.00, y = 60.00 },
	{ kind = "pettrainer", npc = 4320, name = "Caelyb", tag = "Pet Trainer", side = "A", map = 1440, x = 49.80, y = 67.00 },
	{ kind = "pettrainer", npc = 543, name = "Nalesette Wildbringer", tag = "Pet Trainer", side = "A", map = 1448, x = 62.20, y = 24.20 },
	{ kind = "pettrainer", npc = 3688, name = "Reban Freerunner", tag = "Pet Trainer", side = "H", map = 1412, x = 46.80, y = 59.50 }, -- 2nd Wowhead group 47.6,55.5 (Classic map size, AFGELEID); Zygor 0.18 from this one
	{ kind = "pettrainer", npc = 10086, name = "Hesuwa Thunderhorn", tag = "Pet Trainer", side = "H", map = 1456, x = 54.40, y = 83.33 },
	{ kind = "pettrainer", npc = 10088, name = "Xao'tsu", tag = "Pet Trainer", side = "H", map = 1454, x = 66.47, y = 15.20 },
	{ kind = "pettrainer", npc = 3620, name = "Harruk", tag = "Pet Trainer", side = "H", map = 1411, x = 52.00, y = 43.50 },
	{ kind = "pettrainer", npc = 3622, name = "Grokor", tag = "Pet Trainer", side = "H", map = 1435, x = 47.10, y = 52.70 },
	{ kind = "pettrainer", npc = 3624, name = "Zudd", tag = "Pet Trainer", side = "H", map = 1434, x = 31.20, y = 28.80 },
	{ kind = "pettrainer", npc = 254411, name = "Quel'dora Quickgale", tag = "Pet Trainer", side = "both", map = 2521, x = 59.60, y = 72.50 }, -- Zephras Isle; no faction line (both = AFGELEID); Zygor guide 0.03
	-- Demon trainers (they sell the Grimoires). One per warlock trainer town; Stonard has Greshka ("Demon Master").
	{ kind = "demontrainer", npc = 5815, name = "Kurgul", tag = "Demon Trainer", side = "H", map = 1454, x = 47.50, y = 47.20 },
	{ kind = "demontrainer", npc = 6027, name = "Kitha", tag = "Demon Trainer", side = "H", map = 1411, x = 54.53, y = 41.47 },
	{ kind = "demontrainer", npc = 12776, name = "Hraug", tag = "Demon Trainer", side = "H", map = 1411, x = 40.60, y = 68.40 },
	{ kind = "demontrainer", npc = 5750, name = "Gina Lang", tag = "Demon Trainer", side = "H", map = 1420, x = 61.60, y = 52.50 },
	{ kind = "demontrainer", npc = 5749, name = "Kayla Smithe", tag = "Demon Trainer", side = "H", map = 1420, x = 30.80, y = 66.40 },
	{ kind = "demontrainer", npc = 5753, name = "Martha Strain", tag = "Demon Trainer", side = "H", map = 1458, x = 85.60, y = 15.55 },
	-- Stonard (1 Dec 2026, controleronde Warlock B F1; Sparring: "vaste ja"): his subtitle is "Demon Master", he sells every
	-- Grimoire. GEMETEN Wowhead Forever tooltip 12807 (faction Orgrimmar), spawn middle; guides 48.5-48.6, 55.3-55.4.
	{ kind = "demontrainer", npc = 12807, name = "Greshka", tag = "Demon Master", side = "H", map = 1435, x = 48.47, y = 55.47 },
	{ kind = "demontrainer", npc = 5520, name = "Spackle Thornberry", tag = "Demon Trainer", side = "A", map = 1453, x = 39.53, y = 84.53 },
	{ kind = "demontrainer", npc = 6374, name = "Cylina Darkheart", tag = "Demon Trainer", side = "A", map = 1429, x = 44.40, y = 66.00 },
	{ kind = "demontrainer", npc = 6373, name = "Dane Winslow", tag = "Demon Trainer", side = "A", map = 1429, x = 50.00, y = 42.60 },
	{ kind = "demontrainer", npc = 6328, name = "Dannie Fizzwizzle", tag = "Demon Trainer", side = "A", map = 1426, x = 47.20, y = 53.50 },
	{ kind = "demontrainer", npc = 6376, name = "Wren Darkspring", tag = "Demon Trainer", side = "A", map = 1426, x = 28.80, y = 66.20 },
	{ kind = "demontrainer", npc = 6382, name = "Jubahl Corpseseeker", tag = "Demon Trainer", side = "A", map = 1455, x = 53.13, y = 6.80 }, -- Zygor NPCData 0.85; Zygor's guide says 50.35,5.66 (3.0 off, the outlier)
	-- Stable masters (Zygor's "Stable Master" list, each measured on Wowhead). Left out: 13616/13617 (Alterac Valley) and
	-- 228176 Banteazo (Moonglade: Wowhead shows no subtitle). Not found yet at Stonetalon Peak, Light's Hope Chapel,
	-- Valanaar/Shen'dar Village, the Riverglades, Mount Hyjal and Azshara's new towns. Genn Fairweather (Zephras Isle) is
	-- "Stablemaster and Riding Trainer": a riding row above, and a stable row here.
	{ kind = "stable", npc = 6749, name = "Erma", tag = "Stable Master", side = "A", map = 1429, x = 43.17, y = 65.73 },
	{ kind = "stable", npc = 9977, name = "Sylista", tag = "Stable Master", side = "A", map = 1453, x = 42.47, y = 64.03 },
	{ kind = "stable", npc = 11069, name = "Jenova Stoneshield", tag = "Stable Master", side = "A", map = 1453, x = 67.00, y = 37.50 },
	{ kind = "stable", npc = 9978, name = "Wesley", tag = "Stable Master", side = "A", map = 1424, x = 50.40, y = 58.53 },
	{ kind = "stable", npc = 9980, name = "Shelby Stoneflint", tag = "Stable Master", side = "A", map = 1426, x = 46.90, y = 52.50 },
	{ kind = "stable", npc = 9982, name = "Penny", tag = "Stable Master", side = "A", map = 1433, x = 21.53, y = 46.53 }, -- two Wowhead groups (21.5 / 26.6); Zygor 26.80 fits the Classic map size, like the Redridge shift of 5.1 above: 21.53 = Forever size (AFGELEID)
	{ kind = "stable", npc = 9984, name = "Ulbrek Firehand", tag = "Stable Master", side = "A", map = 1455, x = 69.50, y = 83.65 },
	{ kind = "stable", npc = 9989, name = "Lina Hearthstove", tag = "Stable Master", side = "A", map = 1432, x = 34.37, y = 47.80 },
	{ kind = "stable", npc = 10045, name = "Kirk Maxwell", tag = "Stable Master", side = "A", map = 1436, x = 53.00, y = 53.00 },
	{ kind = "stable", npc = 10046, name = "Bethaine Flinthammer", tag = "Stable Master", side = "A", map = 1437, x = 10.50, y = 59.50 },
	{ kind = "stable", npc = 10047, name = "Michael", tag = "Stable Master", side = "A", map = 1445, x = 66.00, y = 45.50 }, -- Theramore; side from Zygor
	{ kind = "stable", npc = 10051, name = "Seriadne", tag = "Stable Master", side = "A", map = 1438, x = 56.60, y = 59.50 },
	{ kind = "stable", npc = 10052, name = "Maluressian", tag = "Stable Master", side = "A", map = 1440, x = 36.50, y = 50.50 },
	{ kind = "stable", npc = 10056, name = "Alassin", tag = "Stable Master", side = "A", map = 1457, x = 39.56, y = 9.96 },
	{ kind = "stable", npc = 10059, name = "Antarius", tag = "Stable Master", side = "A", map = 1444, x = 31.50, y = 43.20 },
	{ kind = "stable", npc = 10061, name = "Killium Bouldertoe", tag = "Stable Master", side = "A", map = 1425, x = 14.40, y = 45.40 }, -- Aerie Peak; faction Wildhammer Clan, Zygor says both: A = AFGELEID (Aerie Peak's flight master is Alliance only, DB2)
	{ kind = "stable", npc = 10062, name = "Steven Black", tag = "Stable Master", side = "A", map = 1431, x = 74.00, y = 46.40 },
	{ kind = "stable", npc = 10085, name = "Jaelysia", tag = "Stable Master", side = "A", map = 1439, x = 37.40, y = 44.20 },
	{ kind = "stable", npc = 11104, name = "Shelgrayn", tag = "Stable Master", side = "A", map = 1443, x = 65.50, y = 7.80 },
	{ kind = "stable", npc = 251953, name = "Talia Softglen", tag = "Stable Master", side = "A", map = 1416, x = 19.60, y = 70.09 }, -- Dalaran; Wowhead has no spawn: place from Zygor only
	{ kind = "stable", npc = 9976, name = "Tharlidun", tag = "Stable Master", side = "H", map = 1417, x = 73.80, y = 33.20 },
	{ kind = "stable", npc = 9979, name = "Sarah Goode", tag = "Stable Master", side = "H", map = 1421, x = 43.50, y = 41.20 },
	{ kind = "stable", npc = 9981, name = "Sikwa", tag = "Stable Master", side = "H", map = 1413, x = 51.60, y = 29.60 },
	{ kind = "stable", npc = 9983, name = "Kelsuwa", tag = "Stable Master", side = "H", map = 1413, x = 45.20, y = 58.50 },
	{ kind = "stable", npc = 9986, name = "Shyrka Wolfrunner", tag = "Stable Master", side = "H", map = 1444, x = 74.50, y = 43.30 },
	{ kind = "stable", npc = 9987, name = "Shoja'my", tag = "Stable Master", side = "H", map = 1411, x = 52.00, y = 41.80 },
	{ kind = "stable", npc = 9988, name = "Xon'cha", tag = "Stable Master", side = "H", map = 1454, x = 70.00, y = 15.00 },
	{ kind = "stable", npc = 10048, name = "Gereck", tag = "Stable Master", side = "H", map = 1442, x = 47.80, y = 61.20 },
	{ kind = "stable", npc = 10049, name = "Hekkru", tag = "Stable Master", side = "H", map = 1435, x = 45.50, y = 54.65 },
	{ kind = "stable", npc = 10050, name = "Seikwa", tag = "Stable Master", side = "H", map = 1412, x = 46.00, y = 63.50 }, -- 2nd Wowhead group 46.8,60.4 (Classic size?, AFGELEID)
	{ kind = "stable", npc = 10053, name = "Anya Maulray", tag = "Stable Master", side = "H", map = 1458, x = 67.40, y = 38.30 },
	{ kind = "stable", npc = 10054, name = "Bulrug", tag = "Stable Master", side = "H", map = 1456, x = 44.60, y = 59.90 },
	{ kind = "stable", npc = 10055, name = "Morganus", tag = "Stable Master", side = "H", map = 1420, x = 60.00, y = 52.20 },
	{ kind = "stable", npc = 10057, name = "Theodore Mont Claire", tag = "Stable Master", side = "H", map = 1424, x = 62.20, y = 19.80 },
	{ kind = "stable", npc = 10058, name = "Greth", tag = "Stable Master", side = "H", map = 1418, x = 3.67, y = 47.60 },
	{ kind = "stable", npc = 11105, name = "Aboda", tag = "Stable Master", side = "H", map = 1443, x = 24.80, y = 68.60 },
	{ kind = "stable", npc = 11117, name = "Awenasa", tag = "Stable Master", side = "H", map = 1441, x = 45.80, y = 51.00 },
	{ kind = "stable", npc = 14741, name = "Huntsman Markhor", tag = "Stable Master", side = "H", map = 1425, x = 79.00, y = 79.50 }, -- Revantusk; side from Zygor
	{ kind = "stable", npc = 15131, name = "Qeeju", tag = "Stable Master", side = "H", map = 1440, x = 73.40, y = 61.00 },
	{ kind = "stable", npc = 16094, name = "Durik", tag = "Stable Master", side = "H", map = 1434, x = 31.80, y = 29.40 },
	{ kind = "stable", npc = 9985, name = "Laziphus", tag = "Stable Master", side = "both", map = 1446, x = 52.20, y = 28.00 }, -- Gadgetzan
	{ kind = "stable", npc = 10060, name = "Grimestack", tag = "Stable Master", side = "both", map = 1434, x = 27.20, y = 77.20 }, -- Booty Bay
	{ kind = "stable", npc = 10063, name = "Reggifuz", tag = "Stable Master", side = "both", map = 1413, x = 62.20, y = 39.20 }, -- Ratchet
	{ kind = "stable", npc = 11119, name = "Azzleby", tag = "Stable Master", side = "both", map = 1452, x = 60.40, y = 38.00 }, -- Everlook
	{ kind = "stable", npc = 15722, name = "Squire Leoren Mal'derath", tag = "Stable Master", side = "both", map = 1451, x = 49.20, y = 36.50 }, -- Cenarion Hold
	{ kind = "stable", npc = 265756, name = "Genn Fairweather", tag = "Stablemaster and Riding Trainer", side = "both", map = 2521, x = 53.80, y = 81.20 }, -- Zephras Isle
}

-- The riding trainer of a race token (UnitRace; "Skyborne" for both Skyborne races), or nil. For Do this now.
function ns.ForeverRidingTrainerOf(race)
	for _, v in ipairs(ns.FOREVER_CITY_SPOTS) do
		if v.kind == "riding" and v.race == race then
			return v
		end
	end
	return nil
end
