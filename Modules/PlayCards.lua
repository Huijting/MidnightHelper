--[[
	Midnight Helper — "How you play" cards, one per spec.

	Rob, 19 Sep 2026: "Ik wil dat mh dat soort uitleg ook gaat geven, en ja voor alle specs, maar
	wel in eli10 formaat". Two player-made cheat sheets (Ret, Arcane) had just been checked by four
	research agents: the Arcane one was mostly 11.2 advice, the Ret one skipped the top of its own
	priority list. MH itself had no rotation text for any spec. This file started as the pilot: Ret (70),
	Arcane (62), Prot Paladin (66) and Elemental (262), chosen by Rob. He approved the form on 24 Sep
	("Ziet er goed uit"); the other 36 specs followed on 25 Sep, researched per class by six agents
	against 12.1 guides, every {SPELL:id} checked against Wowhead's live tooltip. Not seen in the game yet.

	The shape is fixed on purpose, because the whole point is that it stays short:
	  IDEA     one sentence: what the spec is about.
	  S1..S5   the buttons, most important first. One line each.
	  AOE      optional: what changes with more enemies.
	  MISTAKE  the one thing beginners get wrong.
	  HERO1/2  optional: one line per hero talent tree, only when it changes the steps.

	Text lives in the locale packs as PLAYCARD_<specID>_<PART>. Spell names are written as
	{SPELL:id} and resolved by the client, so every language gets the name its own spellbook uses.
	A spell without a confirmed 12.1 id is written as plain English text instead of a guessed id.

	Every card names its sources with a date. A rotation changes with a patch; the date is how a
	player (and we) can tell a card might be stale.

	WHY AND QUIZ (Rob, 10 Oct 2026: "uiteindelijk wordt het doel, voor iedereen, om zonder hulpmiddelen
	te spelen en gewoon te weten wat je doet en waarom"). A card can carry two optional extras:
	  W1..W5, WAOE  one "why" line per step: the mechanic behind the button, in the same plain words.
	                Only with `why = { checked, interface }`. A why line is more fragile than a step:
	                a talent change can make the explanation false while the button stays the same.
	                So they hide by themselves once the client is newer than the patch they were
	                checked on (`interface`), instead of explaining a mechanic that may be gone.
	  quiz = true   a quiz tab built FROM THE CARD ITSELF, no text of its own: each step with a spell
	                becomes a question with that spell blanked out (the step's LAST {SPELL}, or
	                `quizAnswer[step]`), the other spells on the card are the wrong choices, and the
	                why line is the explanation. One place per fact: a patch check of the card is
	                a check of the quiz.
	Frost Mage (64) was the pilot, Elemental Shaman (262) the second; since 11 Oct 2026 every card has them
	(Rob: "ik wil sowieso voor alles de waarom versie"). Research per class: docs/WHY_<CLASS>_2026-10-11.md.
	`quizAnswer` takes step numbers and `AOE`; a value may be a list of the entries of one choice node (the quiz asks
the one the player has).

	`stampOnly = "<date>"` in `why` (Rob via Sparring 14-12: "1c"): the interface was raised WITHOUT rereading the
	guides, so the why lines show again on 12.1.7. Such a card still has to be rechecked (A + B, docs/speltips_1217/);
	remove `stampOnly` when it is. `/mh playcards check` counts and lists them.
]]

local _, ns = ...

--- The 35 cards the playcard-audit workflow checked sentence by sentence on 21 Oct 2026 (route A guides and tooltips,
--- route B wago DB2; reports in the side-session notes, playcard_audit\<spec>.md, one per spec below). Rob, 22 Oct
--- 2026, looking at Frost: the card still only named the August guide dates, "volgens mij hebben we pas alles bekeken".
--- 22 Oct 2026 the playcard-finish workflow audited the five healer cards the same way (two routes + reconcile) and
--- settled the 71 "unsure" points with a third, deciding route (side-session notes, playcard_finish\). Eight points can
--- only be settled in the client; they are on docs/TESTLIJST.md. So every card now carries the line, healers with 22 Oct.
local AUDITED_HEALERS = { [65] = true, [105] = true, [256] = true, [257] = true, [264] = true }
local AUDITED = { date = "21 Oct 2026", specs = {
	[62] = true, [63] = true, [64] = true, [66] = true, [70] = true, [71] = true, [72] = true, [73] = true,
	[102] = true, [103] = true, [104] = true, [250] = true, [251] = true, [252] = true, [253] = true, [254] = true,
	[255] = true, [258] = true, [259] = true, [260] = true, [261] = true, [262] = true, [263] = true, [265] = true,
	[266] = true, [267] = true, [268] = true, [269] = true, [270] = true, [577] = true, [581] = true, [1467] = true,
	[1468] = true, [1473] = true, [1480] = true,
} }

-- source = shown under the card; checked = the day the guides were read.
local CARDS = {
	[70] = { -- Retribution Paladin
		steps = 4, aoe = false, hero = 2,
		source = "Icy Veins 30 Nov · Method 13 Oct · Wowhead 13 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- Why lines 11 Oct 2026, docs/WHY_PALADIN_2026-10-11.md.
		-- 14 Dec 2026 (12.1.7, portie 11; docs/speltips_1217/RONDE_{A,B}_70_*): S1 named Avenging Wrath twice and had no
		-- override, so the quiz asked Wake of Ashes from the Radiant Glory clause -> [1] = Execution Sentence (in all
		-- three default builds; ES and Radiant Glory are separate nodes, DB2). Radiant Glory players get no S1 question.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 343527, [2] = 383328, [4] = 184575 },
	},
	[66] = { -- Protection Paladin
		-- 3 Oct 2026: fifth step = Hand of Reckoning (Rob's choice; Icy Veins' opener pulls with it,
		-- and it was on none of the four tabs). HERO2 now says Lightsmith is ONE button.
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- 14 Dec 2026 (12.1.7, portie 11; docs/speltips_1217/RONDE_{A,B}_66_*): S5 named Hand of Reckoning twice, so the
		-- quiz asked Avenger's Shield (= the AOE question) -> once + [5] = 62124 (Rob's choice of 3 Oct now asked).
		-- S3 asked the "or" hammer (53595; Blessed Hammer players got none) -> [3] = Judgment. S4: Avenger's Shield
		-- after Judgment (4 of 5 guide lists), not "whenever it is ready".
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 375576, [3] = 275779, [5] = 62124, AOE = 31935 },
	},
	[62] = { -- Arcane Mage
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 5 Dec · Wowhead 6 Dec 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- Why lines 11 Oct 2026, docs/WHY_SHAMAN_MAGE_2026-10-11.md.
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S2 Missiles only under 12 Salvo (15 Spellslinger).
		-- "lit up" GEMETEN: SpellActivationOverlay row 3685 (Clearcasting -> Missiles).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 365350, [3] = 1295924, AOE = 153626 },
	},
	[262] = { -- Elemental Shaman
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
		-- Second why + quiz card (Rob, 11 Oct 2026). The last spell of S3/S4/AOE is not the step's point
		-- (Flame Shock repeats S2, Earth Shock is the side option, AOE ends on what you stop using).
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S2 asks Flame Shock 470411 (the talent Voltaic Blaze was
		-- skipped by whoever did not take it); HERO2 "button turns into Tempest" (no overlay row, GEMETEN); W2 ~0.6 s lost
		-- at 6 s (pandemic 30% of 18 s); W3 Lava Burst 8 Maelstrom vs Lightning Bolt 6, not "a lot".
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [2] = 470411, [3] = 51505, [4] = 117014, AOE = 61882 },
	},
	[63] = { -- Fire Mage
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 3 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): MISTAKE saves charges only right before Combustion
		-- (Method). "lit up" GEMETEN: SpellActivationOverlay rows for Heating Up, Hot Streak, Pyroclasm (screen) and
		-- Frostfire Empowerment (button mask). [5] = Fireball: Scorch is a choice talent, so at max level without it
		-- the step's point (Fireball is the filler) was never asked.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 190319, [3] = 11366, [5] = 133, AOE = 1254851 }, -- 23 Oct 2026: the target Flamestrike, the guides' pick
	},
	[64] = { -- Frost Mage
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 5 Dec · Wowhead 13 Oct 2026",
		-- Pilot for "why" lines + quiz (Rob, 10 Oct 2026, for Carola). See WHY AND QUIZ below.
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): AOE hard-cast Blizzard is weak; MISTAKE true for both
		-- hero trees (beam +8, cap 20, DB2). "lit up" GEMETEN: SpellActivationOverlay (Brain Freeze, Fingers, Freezing Rain).
		why = { checked = "2026-12-14", interface = 120107 }, -- 11 Oct: Freezing numbers from wago DB2 + TERMS line
		quiz = true,
	},
	[65] = { -- Holy Paladin
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
		-- 11 Oct 2026: Infusion of Light lasts 15 s, not 10 (wago DB2 SpellMisc 54149, both builds).
		-- 14 Dec 2026: 12.1.7 recheck (rounds A+B, docs/speltips_1217/): HERO1 guides pick Herald for M+ too,
		-- TERMS names all 1-point generators (Tower of Radiance, DB2). Holy Armaments starts as Holy Bulwark (DB2).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [2] = 19750, [3] = 85673, AOE = 200025 },
	},
	[71] = { -- Arms Warrior
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
		-- Why lines 11 Oct 2026, docs/WHY_WARRIOR_2026-10-11.md. Overrides: the step's point, not its last spell.
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S1 Colossus Smash on cooldown, not held for Avatar
		-- (45 s vs 1.5 min; Icy Veins + Method "on cooldown"). WAOE no "few": 12 hits/30 s, 18 with Improved Sweeping
		-- Strikes (DB2), so no number on the card.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 167105, [2] = 772, [3] = 12294, [4] = 163201, AOE = 845 },
	},
	[72] = { -- Fury Warrior
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): HERO1 Bladestorm on cooldown, early in Recklessness
		-- is best (all 3 guides), not "wait for it". "lights up" GEMETEN: SpellActivationOverlay rows 3853 (Execute),
		-- 4471 (Thunder Blast): button glow, no screen art. Not "Bladestorm when it lights up" (Imminent Demise glow).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 1719, [3] = 23881, [4] = 5308, AOE = 190411 },
	},
	[73] = { -- Protection Warrior
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): W1 lost "pressing it again adds the time on" (only
		-- 7.2.5-era sources, not measured for 12.1.7); W4 "Execute hits harder" not always true at 20 Rage, now
		-- "use Execute instead". S4 Execute over Revenge = Icy Veins + Method Mountain Thane (Colossus list differs, small).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [4] = 163201 },
	},
	[102] = { -- Balance Druid
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- Why lines 11 Oct 2026, docs/WHY_DRUID_2026-10-11.md.
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): 1233346 is "Solar Eclipse" (DB2), wrong as plain
		-- "Eclipse" (Elune's Chosen only gets Lunar). IDEA/S3/W3/TERMS/HERO2 now 1239669 "Eclipse", W1/TERMS name both
		-- 1233346 + 1233272. S2: renew just before Eclipse, inside only if one fell off (all 3 guides).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 194223, AOE = 191034 },
	},
	[103] = { -- Feral Druid
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S1 Incarnation is a choice vs Convoke (TraitNode 82114)
		-- and takes over Berserk's button (TraitDefinition 108183); Berserk now named once, so [1] works again. S2/W2
		-- Feral Frenzy on cooldown (Method), inside Tiger's Fury when both are ready. HERO1 Ravage = 441591, glow not measured.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 106951, AOE = 285381 },
	},
	[104] = { -- Guardian Druid
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 19 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): HERO1 "Ravage lights up" not measured (no
		-- SpellActivationOverlay row); Maul or Raze turns into Ravage 441605 for 20 s, guides press it high (Method >60 Rage).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [2] = 33917, [3] = 61336, [4] = 6807 },
	},
	[105] = { -- Restoration Druid
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 30 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S1 Lifetreading as {SPELL} (client name); [2] =
		-- Swiftmend (the last spell, Power of the Archdruid, is a talent, not a button); WAOE Wild Growth "several"
		-- (up to 5, +2 with Improved Wild Growth).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 33763, [2] = 18562, [3] = 8936, AOE = 48438 },
	},
	[250] = { -- Blood Death Knight
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026",
		-- Why lines 11 Oct 2026, docs/WHY_DEATHKNIGHT_2026-10-11.md. S2: Ossuary needs 5+ charges, so refresh at 5.
		-- 14 Dec 2026 (12.1.7, portie 11; docs/speltips_1217/RONDE_{A,B}_250_*): S3 + "or right away when it is free"
		-- (Crimson Scourge 81141); hero labels: San'layn raids + M+, Deathbringer easier + Delves (Wowhead, Icy Veins).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { AOE = 50842 },
	},
	[251] = { -- Frost Death Knight
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026 (12.1.7, portie 11; docs/speltips_1217/RONDE_{A,B}_251_*): S1 + "keep 60 Runic Power" for Breath
		-- (DB2 SpellPower); HERO2 Rider: Frostwyrm's Fury (a talent) calls all 4 horsemen (Apocalypse Now 444040), right
		-- after Pillar. Icy Veins and Method share one writer (Taeznak).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 51271, [3] = 49143, AOE = 207230 },
	},
	[252] = { -- Unholy Death Knight
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (rounds A+B, docs/speltips_1217/): S1 Blightfall timing, S3 Scythe first,
		-- AOE Forbidden Knowledge 4+, TERMS lost the unmeasured "number on the button" clause.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		-- [2] = Putrefy (W2 explains it): since S2 ends on Soul Reaper/Reaping (Rob via Sparring 14-12: "2 ja") its
		-- last spell is no longer the step's point.
		quizAnswer = { [1] = 1233448, [2] = 1247378, [3] = 458128, AOE = 207317 },
	},
	[253] = { -- Beast Mastery Hunter
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 3 Dec · Wowhead 13 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- Why lines 11 Oct 2026, docs/WHY_HUNTER_2026-10-11.md.
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S1 "about every 30 seconds" holds (The Beast Within
		-- 231548, -60 s, 50/50 M+ players). WAOE Wild Thrash hits around the PET (10 yd). W1 extra Barbed Shot only with
		-- Scent of Blood 193532. HERO2: don't cap Kill Command charges (Method). W4 Killer Cobra kept (true, rarely taken).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 19574, [4] = 193455, AOE = 1264359 },
	},
	[254] = { -- Marksmanship Hunter
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 3 Dec · Wowhead 14 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- 12.1.5 removes Unload; S4/W4/TERMS are worded to hold in both builds.
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): AOE named 257620 twice, so the quiz asked Rapid Fire;
		-- now once. W1 Volley: only Aimed Shot + Rapid Fire bounce (Trick Shots 257621). HERO1 Moonlight Chakram = 1264949.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 212431, [4] = 185358, AOE = 257620 },
	},
	[255] = { -- Survival Hunter
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 5 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S3 Wildfire Bomb before 2 charges, not "whenever ready"
		-- (all 3 guides; the quiz now asks it). HERO1 Sentinel's Mark has no overlay row (not "lit up"); Chakram while the
		-- Takedown boost lasts. HERO2 Stampede = the next Kill Command after Takedown. S4/W4 "every 2nd Raptor" = Icy.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 1250646, AOE = 1261193 },
	},
	[256] = { -- Discipline Priest
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- Why lines 11 Oct 2026, docs/WHY_PRIEST_2026-10-11.md. S4's last spell is the fallback, AOE's the add-on.
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): every text holds. S2 asked Void Shield 1253593 (a
		-- 30 s button swap of 17, not a known spell -> silently skipped, AFGELEID): now [2] = 17, so S3 asks Penance.
		-- HERO2 Oracle for dungeons: Icy 30 Nov + Method 10 Dec against Wowhead 13 Oct.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [2] = 17, [3] = 47540, [4] = 585, AOE = 194509 },
	},
	[257] = { -- Holy Priest
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): HERO1 Surge of Light on Prayer of Healing only with
		-- Spiritwell 1247178 (choice node vs Realized Potential 1272326; Method 10 Dec: Spiritwell for raid). Quiz [3] =
		-- Flash Heal: without it S3 asked the passive talent 109186.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [2] = 2050, [3] = 2061, AOE = 64843 },
	},
	[258] = { -- Shadow Priest
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026",
		-- S1 names Vampiric Touch twice (asked in AOE instead); S2 is about Voidform.
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S3 named 335467 twice, so the quiz silently asked Voidform
		-- (S2's question); now once. HERO1: Mind Flay: Insanity only while Shadow Word: Madness is on the target (Icy
		-- 30 Nov + Method 7 Dec). TERMS kept (PowerType INSANITY RegenCombat 0, GEMETEN; no drain in combat AFGELEID).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 589, [2] = 228260, [3] = 335467 },
	},
	[259] = { -- Assassination Rogue
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 18 Oct · Wowhead 8 Dec 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- Why lines 11 Oct 2026, docs/WHY_ROGUE_2026-10-11.md. S1/S2 named the answer once as plain text: now {SPELL}.
		-- 14 Dec 2026: 12.1.7 recheck (rounds A+B, docs/speltips_1217/): S2 named Rupture twice, so the quiz asked
		-- Garrote; now each once. HERO1 "is active" (glow not measured); TERMS "up to 7" (6 with one Stratagem).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 360194, AOE = 1247227 },
	},
	[260] = { -- Outlaw Rogue
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 5 Dec · Wowhead 19 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (rounds A+B, docs/speltips_1217/): all true; S4/W4 name the Opportunity buff
		-- instead of an unmeasured "lit up" glow. 12.2 removes Keep It Rolling: S2's last sentence must go then.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 51690, [2] = 1214909, [3] = 315341 },
	},
	[261] = { -- Subtlety Rogue
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 16 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (rounds A+B, docs/speltips_1217/): W1 had it backwards (Dance waits for Secret
		-- Technique, not the other way round); HERO1 6+ points and only on one enemy before ST; HERO2 = 4 Unseen Blade
		-- hits turn Eviscerate into Coup de Grace (no overlay row: no "lights up"); AOE keeps DN/CdG on Eviscerate.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 185313, [2] = 185438, [3] = 426591, AOE = 197835 },
	},
	[263] = { -- Enhancement Shaman
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): no errors. HERO2: Hot Hand lights the Lava Lash BUTTON
		-- (SpellActivationOverlay, GEMETEN); Hot Hand, Primordial Storm, Windstrike now tokens. Open (B): Surging Totem
		-- "every minute" = the guides, DB2 says 25 s cooldown (TESTLIJST).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 114051, AOE = 188443 },
	},
	[264] = { -- Restoration Shaman
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): the upgraded totem lasts 15 s, the UPGRADE (buff 1267089)
		-- waits a minute and stacks twice (S1/W1); Tidal Waves = {SPELL:51564}; quiz [1] asked Riptide twice (S1+S2).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 5394 },
	},
	[265] = { -- Affliction Warlock
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 10 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): no errors. S2 named Agony twice (the quiz then asked
		-- Corruption) → Agony once, last; HERO1 "best in dungeons" → almost everywhere, spend down to 2 first; TERMS
		-- shards go BACK to 3 out of combat (PowerType: centre 3). AOE "up to about 10" kept (Icy Veins 30 Nov, B).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 205180, [5] = 686, AOE = 27243 }, -- 23 Oct 2026: Shadow Bolt first, Drain Soul is the other pick
	},
	[266] = { -- Demonology Warlock
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): S4 Power Siphon at 2 or FEWER Cores (all three guides),
		-- before Demonbolt; HERO1 "best this season" → best on groups, HERO2 best on one enemy (Icy Veins 30 Nov);
		-- TERMS shards go BACK to 3. Later the same day (Sparring 14-12 (2)): B option B, Power Siphon moved from S4 to
		-- the front of S3, above Hand of Gul'dan (all three guides agree); quiz still asks 105174 (S3) and 264178 (S4).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 265187, [2] = 104316, [4] = 264178, AOE = 196277 },
	},
	[267] = { -- Destruction Warlock
		steps = 5, aoe = true, hero = 2,
		source = "Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): AOE Rain of Fire from 5 targets (Method talents 5 Dec +
		-- Icy Veins 30 Nov; Method's rotation page says 8+ for Diabolist, not added); S4 Shadowburn also below 20% (SpellEffect);
		-- HERO labels by target count, Ruination = {SPELL:434635}. Shadowburn glow: overlay row 4888 (mask = Shadowburn AFGELEID).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [4] = 116858, AOE = 5740 },
	},
	[268] = { -- Brewmaster Monk
		steps = 4, aoe = true, hero = 2,
		source = "Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/; Method 10 Dec: no Brewmaster changes in 12.1.7): AOE Spinning
		-- Crane Kick only while gathering (Icy Veins Easy Mode 30 Nov), quiz AOE = Exploding Keg (asked SCK before); W2 softer;
		-- quiz S2 asks Celestial Brew OR Celestial Infusion, whichever you took (choice node 101067, no override, GEMETEN).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [2] = { 322507, 1241059 }, [3] = 121253, [4] = 132578, AOE = 325153 },
	},
	[269] = { -- Windwalker Monk
		steps = 4, aoe = true, hero = 2,
		source = "Method 2 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026",
		-- 11 Oct: S2 dropped Strike of the Windlord (one choice node with Whirling Dragon Punch, which the guides take).
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): still one choice node (101207), the guides still take WDP.
		-- S1 named Zenith twice (the quiz asked Tigereye Brew) → "the buff"; W4 Blackout Kick costs 3 Chi, not "little".
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 1249625, [2] = 113656, AOE = 101546 },
	},
	[270] = { -- Mistweaver Monk
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 7 Dec · Wowhead 13 Oct 2026",
		-- 14 Dec 2026: 12.1.7 recheck (A+B, docs/speltips_1217/): MISTAKE Mana Tea at 20 stacks (max 20, DB2); S5 + Spinning
		-- Crane Kick at 5+ in dungeons (Icy Veins, Wowhead), quiz [5] keeps Blackout Kick; HERO1 other casts stop Conduit.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [2] = 107428, [3] = 116680, [5] = 100784, AOE = 115310 },
	},
	[577] = { -- Havoc Demon Hunter
		steps = 5, aoe = true, hero = 2,
		source = "Method 10 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026",
		-- Why lines 11 Oct 2026, docs/WHY_DEMONHUNTER_2026-10-11.md. S1: The Hunt waits for Eye Beam (Eternal Hunt apex).
		-- 14 Dec 2026 (12.1.7, docs/speltips_1217/RONDE_{A,B}_577_*): W5 auto attacks are the MAIN Fury source (Demon Blades
		-- baseline since 12.0, SpecializationSpells 203555); HERO1 "Delves" kept (Wowhead "Delves (Best)", Icy Veins Delve build).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 191427, [3] = 258860, [4] = 162794, [5] = 232893, AOE = 258920 },
	},
	[581] = { -- Vengeance Demon Hunter
		steps = 5, aoe = true, hero = 2,
		source = "Method 2 Dec · Icy Veins 30 Nov · Wowhead 24 Nov 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- 14 Dec 2026 (12.1.7, docs/speltips_1217/RONDE_{A,B}_581_*): "about a third" -> "a big part" (32.5% bare, ~42% with
		-- the guide talents, AFGELEID); Untethered Rage 1270448: 6 / 3 souls. Quiz S2 asked Demon Spikes like S1 -> Fiery
		-- Brand (a talent: a max-level player without it gets no S2 question, B).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [2] = 204021, [3] = 263642 },
	},
	[1467] = { -- Devastation Evoker
		steps = 4, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 16 Oct · Wowhead 18 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- Why lines 11 Oct 2026, docs/WHY_EVOKER_2026-10-11.md. S4 adds Azure Sweep, AOE holds Eternity Surge longer.
		-- 14 Dec 2026 (12.1.7, portie 10; docs/speltips_1217/RONDE_{A,B}_1467_*): AOE Pyre about 5+ (Scalecommander) /
		-- about 3+ (Flameshaper, Icy Veins 30 Nov; Method 4+); WAOE Azure Strike 3 with Protracted Talons; HERO1
		-- Mass Disintegrate first, even on a pack (all three guides). No 12.1.7 tuning for Devastation.
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [1] = 375087, [2] = 357208, [4] = 361469, AOE = 357211 },
	},
	[1468] = { -- Preservation Evoker
		steps = 5, aoe = true, hero = 2,
		source = "Icy Veins 30 Nov · Method 2 Dec · Wowhead 13 Oct 2026",
		-- 9 Nov 2026 card audit (Rob: begin maar met 1)
		-- S4 had no spell (Merithra's Blessing as plain text): now the Reversion button, so the quiz can ask it.
		-- 14 Dec 2026 (12.1.7, portie 10; docs/speltips_1217/RONDE_{A,B}_1468_*): AOE Stasis stores 3 heals (DB2 + all
		-- three guides; wording fits both hero trees); TERMS said "{Echo} gives a full {Echo}" -> "the mark".
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [3] = 364343, [4] = 1256577, [5] = 360995, AOE = 363534 },
	},
	[1473] = { -- Augmentation Evoker
		steps = 5, aoe = true, hero = 2,
		source = "Method 7 Dec · Icy Veins 30 Nov · Wowhead 13 Oct 2026",
		-- 11 Oct: Fire Breath to the top level unless Upheaval is ready (Icy Veins, Wowhead, APL; Method is stale).
		-- 14 Dec 2026 (12.1.7, portie 10; docs/speltips_1217/RONDE_{A,B}_1473_*): S4 named Fire Breath twice, so the quiz
		-- skipped [4] and asked Ebon Might -> once now (the last "2x genoemd" override). HERO1 "best this season" ->
		-- "best for raids and high keys" (Icy Veins 30 Nov, Method 7 Dec: Scalecommander for weekly keys).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [3] = 403631, [4] = 357208, [5] = 395160 },
	},
	[1480] = { -- Devourer Demon Hunter
		steps = 5, aoe = true, hero = 2,
		source = "Method 2 Dec · Icy Veins 30 Nov · Wowhead 26 Nov 2026",
		-- 14 Dec 2026 (12.1.7, docs/speltips_1217/RONDE_{A,B}_1480_*): AOE had "Eradicate" as a loose word (2 quiz gaps) and
		-- "skip plain Reap" (guides: Reap at 4+ souls); hero labels per content (Void-Scarred Delves, Annihilator M+);
		-- Eradicate grabs 4 souls, 10 with Moment of Craving 1238488 (DB2 1227619 s2 + 1238495 s1, GEMETEN); S4/W4 Soul
		-- Immolation also as the form ends.
		-- 9 Nov 2026 (Rob: "los ook de foute demon hunter zo speel je kaarten op"): HERO1 rewritten for 12.1.5, measured in
		-- DB2 12.1.5.70783 (452409 resets Voidblade + Soul Immolation, 452415: Collapsing Star resets The Hunt) and the
		-- three guides (The Hunt still right before Meta; Pierce the Veil + Predator's Wake before every Star).
		why = { checked = "2026-12-14", interface = 120107 },
		quiz = true,
		quizAnswer = { [2] = 1226019, [5] = 473662 },
	},
}

--- The same card on midnighthelper.com (Rob, 4 Oct 2026). Slugs GEMETEN from the live sitemap that day:
--- 40 pages, English slug in every language; English at /play/<slug>/, the other six at /<xx>/play/<slug>/.
--- Written out rather than built from a spec name, so a translated or renamed spec never breaks a link.
local SITE_SLUGS = {
	[62] = "arcane-mage", [63] = "fire-mage", [64] = "frost-mage",
	[65] = "holy-paladin", [66] = "protection-paladin", [70] = "retribution-paladin",
	[71] = "arms-warrior", [72] = "fury-warrior", [73] = "protection-warrior",
	[102] = "balance-druid", [103] = "feral-druid", [104] = "guardian-druid", [105] = "restoration-druid",
	[250] = "blood-death-knight", [251] = "frost-death-knight", [252] = "unholy-death-knight",
	[253] = "beast-mastery-hunter", [254] = "marksmanship-hunter", [255] = "survival-hunter",
	[256] = "discipline-priest", [257] = "holy-priest", [258] = "shadow-priest",
	[259] = "assassination-rogue", [260] = "outlaw-rogue", [261] = "subtlety-rogue",
	[262] = "elemental-shaman", [263] = "enhancement-shaman", [264] = "restoration-shaman",
	[265] = "affliction-warlock", [266] = "demonology-warlock", [267] = "destruction-warlock",
	[268] = "brewmaster-monk", [269] = "windwalker-monk", [270] = "mistweaver-monk",
	[577] = "havoc-demon-hunter", [581] = "vengeance-demon-hunter", [1480] = "devourer-demon-hunter",
	[1467] = "devastation-evoker", [1468] = "preservation-evoker", [1473] = "augmentation-evoker",
}
-- ruRU added 12 Oct 2026: the site has /ru/ (site chat, all 8 variants answer 200), and Russian players got the
-- English page.
local SITE_LANG = { nlNL = "nl/", deDE = "de/", frFR = "fr/", esES = "es/", esMX = "es/", ptBR = "pt/", itIT = "it/",
	ruRU = "ru/" }

--- Any page on midnighthelper.com in the player's language (12 Oct 2026, Rob: "alle zes doen" -- the About panel,
--- the Codex, the Role Academy and the 12.1.5 cards point to the site). `path` without a leading slash, e.g.
--- "codex/#great_vault" or "academy/". Paths MEASURED by the site chat on 12 Oct: English without a prefix,
--- nl/de/fr/es/pt/it/ru with one, and they stay stable.
function ns.MHSiteURL(path)
	local code = ns.GetEffectiveLocaleCode and ns:GetEffectiveLocaleCode() or "enUS"
	return ("https://midnighthelper.com/%s%s"):format(SITE_LANG[code] or "", path or "")
end

--- An addon cannot open a browser: the link opens a copy box, the same one the play card uses.
function ns.ShowSiteLink(url, titleKey)
	if not (url and ns.ShowShareCopyDialog) then
		return
	end
	ns.ShowShareCopyDialog({
		id = "site-link",
		text = url,
		titleKey = titleKey or "SITE_LINK_TITLE",
		hintKey = "PLAYCARD_SITE_HINT",
		closeKey = "DELVE_SHARE_COPY_CLOSE",
		width = 460, height = 170,
	})
end

function ns.PlayCardSiteURL(specID)
	local slug = specID and SITE_SLUGS[specID]
	if not slug then
		return nil
	end
	return ns.MHSiteURL(("play/%s/"):format(slug))
end

local function SpellName(id)
	if ns.HealerCooldownSpellName then
		return ns.HealerCooldownSpellName(id)
	end
	local n = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)
	return (n and n ~= "") and n or ("spell " .. tostring(id))
end

--- {SPELL:id} -> the client's own name for it, in gold, as a spell hyperlink. Returns the text and
--- the first id it saw (the window shows that spell's icon in front of the step).
--- The link is why every name has its own tooltip: Rob, 25 Sep 2026, on his Shadow Priest, "wat ik wel
--- mis is dat de andere spells niet een tooltip geven, bv vampire touch". The window's frames turn
--- hyperlinks on (PlayCardWindow.lua); no brackets, so the text reads the same as before.
--- `known` (optional): function(id) -> bool. A spell it says you do not have yet is grey instead of gold
--- (Rob, 25 Sep 2026, on a level 26 Druid: the card advised spells that character did not have yet).
local function Expand(text, known)
	local first
	text = tostring(text or ""):gsub("{SPELL:(%d+)}", function(id)
		id = tonumber(id)
		first = first or id
		local colour = (known and not known(id)) and "8a8a8a" or "ffd100"
		return ("|cff%s|Hspell:%d|h%s|h|r"):format(colour, id, SpellName(id))
	end)
	return text, first
end
ns.ExpandPlayCardText = Expand

--- The card for a spec, as plain data for the renderer, or nil when there is none yet.
--- { idea, steps = { {text, spellID}, ... }, aoe, mistake, hero = { {text, spellID}, ... }, source }
--- `known` (optional) greys out spells the character does not have yet; see Expand.
function ns.GetPlayCard(specID, known)
	local c = specID and CARDS[specID]
	if not c then
		return nil
	end
	-- Keys are built at runtime (PLAYCARD_<spec>_<part>), so the linter's "defined but unused"
	-- check lists them as a family; that is expected.
	local function Part(p)
		return ns:L(("PLAYCARD_%d_%s"):format(specID, p))
	end
	local checked = (AUDITED_HEALERS[specID] and "22 Oct 2026") or (AUDITED.specs[specID] and AUDITED.date) or nil
	local out = { steps = {}, hero = {}, source = c.source, checked = checked }
	local showWhy = ns.PlayCardWhyState(specID)
	out.idea = Expand(Part("IDEA"), known)
	for i = 1, c.steps do
		local t, id = Expand(Part("S" .. i), known)
		out.steps[#out.steps + 1] = { text = t, spellID = id, why = showWhy and (Expand(Part("W" .. i), known)) or nil }
	end
	if c.aoe then
		out.aoe = Expand(Part("AOE"), known)
		out.aoeWhy = showWhy and (Expand(Part("WAOE"), known)) or nil
	end
	out.mistake = Expand(Part("MISTAKE"), known)
	-- "In 3 steps", plain words, for healer cards (Rob, 7 Oct 2026 evening: the Holy card assumed you already knew
	-- Holy Power, Beacon, Dawnlight …). Only where the key exists in enUS, so other specs stay as they were.
	local easyKey = ("PLAYCARD_%d_EASY"):format(specID)
	if ns._mhLocales and ns._mhLocales.enUS and ns._mhLocales.enUS[easyKey] then
		out.easy = Expand(ns:L(easyKey), known)
	end
	-- "Good to know": the word the card leans on, explained (Rob, 11 Oct 2026: "wat is freezing eigenlijk?!").
	-- It explains a mechanic, so it hides with the why lines on a newer patch. Only where enUS has the key.
	local termsKey = ("PLAYCARD_%d_TERMS"):format(specID)
	if showWhy and ns._mhLocales and ns._mhLocales.enUS and ns._mhLocales.enUS[termsKey] then
		out.terms = Expand(ns:L(termsKey), known)
	end
	for i = 1, c.hero or 0 do
		local t, id = Expand(Part("HERO" .. i), known)
		out.hero[#out.hero + 1] = { text = t, spellID = id }
	end
	return out
end

--- Are this card's why lines shown? @return shown (bool), reason (English, for /mh playcards check)
--- Hidden when the card has none, or when the client is newer than the patch they were checked on:
--- an explanation of a mechanic that may have changed is worse than none (see WHY AND QUIZ above).
function ns.PlayCardWhyState(specID)
	local c = specID and CARDS[specID]
	local w = c and c.why
	if not w then
		return false, "this card has no why lines yet"
	end
	local client = GetBuildInfo and select(4, GetBuildInfo())
	if type(client) == "number" and client > w.interface then
		return false, ("checked on %s for interface %d, client is %d: hidden until rechecked")
			:format(w.checked, w.interface, client)
	end
	if w.stampOnly then
		return true, ("checked on %s; stamped for interface %d on %s WITHOUT a recheck, client is %s")
			:format(w.checked, w.interface, w.stampOnly, tostring(client))
	end
	return true, ("checked on %s for interface %d, client is %s"):format(w.checked, w.interface, tostring(client))
end

--- The quiz for a spec, built from its card (see WHY AND QUIZ above), or nil when the card has none.
--- { { question = text with the answer blanked, answer = spellID, choices = { 3 spellIDs, shuffled },
---     why = text or nil, step = "S1".."S5" or "AOE" }, ... } in card order.
function ns.GetPlayCardQuiz(specID)
	local c = specID and CARDS[specID]
	if not (c and c.quiz) then
		return nil
	end
	local showWhy = ns.PlayCardWhyState(specID)
	local parts = {}
	for i = 1, c.steps do
		parts[#parts + 1] = { key = "S" .. i, why = "W" .. i, override = c.quizAnswer and c.quizAnswer[i] }
	end
	if c.aoe then
		parts[#parts + 1] = { key = "AOE", why = "WAOE", override = c.quizAnswer and c.quizAnswer.AOE }
	end
	-- Every spell on the card is a possible wrong choice.
	local raw, pool, seen = {}, {}, {}
	for _, p in ipairs(parts) do
		raw[p.key] = tostring(ns:L(("PLAYCARD_%d_%s"):format(specID, p.key)) or "")
		for id in raw[p.key]:gmatch("{SPELL:(%d+)}") do
			id = tonumber(id)
			if not seen[id] then
				seen[id] = true
				pool[#pool + 1] = id
			end
		end
	end
	-- Choice talents (spec audit 21 Oct 2026: Frostscythe 251, Drain Soul 265, Implosion 266): at max level a spell
	-- you do not have is a talent you did not pick, so a question with it as the answer teaches a button you lack.
	-- Only for your own spec (IsPlayerSpell knows nothing about the others) and only at max level: below it the
	-- card shows what is coming, and the quiz may too.
	local skipUnknown = false
	local cur = ns.GetSpecialization and ns.GetSpecializationInfo and ns.GetSpecialization()
	local curID = cur and ns.GetSpecializationInfo(cur)
	if curID == specID and UnitLevel and (UnitLevel("player") or 0) >= ns.PlayCardMaxLevel() then
		skipUnknown = true
	end
	local out = {}
	for _, p in ipairs(parts) do
		local text, answer = raw[p.key], p.override
		-- 14 Dec 2026 (Brewmaster S2, ronde B): a list = the entries of one choice node with DIFFERENT names (Celestial Brew
		-- 322507 / Celestial Infusion 1241059, node 101067, no override: GEMETEN). Ask the one this character has; at max
		-- level with neither, nothing; below max level (or another spec) the first.
		if type(answer) == "table" then
			local pick = answer[1]
			if skipUnknown then
				pick = nil
				for _, id in ipairs(answer) do
					if ns.PlayCardKnowsSpell(id) then
						pick = id
						break
					end
				end
			end
			answer = pick
		end
		if not answer then
			for id in text:gmatch("{SPELL:(%d+)}") do
				answer = tonumber(id)
			end
		end
		if answer and skipUnknown and not ns.PlayCardKnowsSpell(answer) then
			answer = nil
		end
		-- 🔴 Rob, 22 Oct 2026 (Holy Paladin quiz): "______ (not with Lightsmith) and Avenging Wrath … ______ fills your Holy
		-- Power" — the answer named twice in the step left two gaps (14 such steps, counted that day). Ask another spell
		-- of the same step that is named only once, the LAST one as usual; only if there is none do both gaps stay.
		if answer then
			local count = select(2, text:gsub("{SPELL:" .. answer .. "}", ""))
			if count > 1 then
				local ids = {}
				for id in text:gmatch("{SPELL:(%d+)}") do
					ids[#ids + 1] = tonumber(id)
				end
				for i = #ids, 1, -1 do
					local id = ids[i]
					local n = select(2, text:gsub("{SPELL:" .. id .. "}", ""))
					if n == 1 and not (skipUnknown and not ns.PlayCardKnowsSpell(id)) then
						answer = id
						break
					end
				end
			end
		end
		-- A step without a spell (plain text) cannot be asked; nor can a card with too few spells.
		if answer and #pool >= 3 then
			-- Every mention, not just the first: a step that names the answer twice would give it away.
			local blanked = text:gsub("{SPELL:" .. answer .. "}", "{BLANK}")
			-- 14 Dec 2026 (Arms AOE, Sparring 14-12): the answer's name as a plain word gives it away too ("With the
			-- Cleave talent, ______ becomes your main button"). Blank it as well, as a whole word, before the other
			-- names are filled in (so it can never cut into another spell's name). Uses the client's own name, so it
			-- works in every language whose text uses that name.
			local name = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(answer)
			if type(name) == "string" and name ~= "" then
				-- Word edges only where the name itself starts/ends with a letter or digit (a frontier after ")" never fits).
				local pat = (name:find("^%w") and "%f[%w]" or "") .. name:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
					.. (name:find("%w$") and "%f[^%w]" or "")
				blanked = blanked:gsub(pat, "{BLANK}")
			end
			local q = Expand(blanked):gsub("{BLANK}", "|cffffffff______|r")
			-- 14 Dec 2026 (Holy Paladin S3, Sparring 14-12): a spell still visible in the question is no wrong choice.
			-- "Spend on ______ (with Herald of the Sun: Eternal Flame)" offered Eternal Flame as a wrong answer, while
			-- for a Herald player it IS the button. Only spells of other steps are the wrong choices.
			local inStep = {}
			for id in text:gmatch("{SPELL:(%d+)}") do
				inStep[tonumber(id)] = true
			end
			local wrong = {}
			for _, id in ipairs(pool) do
				if id ~= answer and not inStep[id] then
					wrong[#wrong + 1] = id
				end
			end
			local choices = { answer }
			while #choices < 3 and #wrong > 0 do
				choices[#choices + 1] = table.remove(wrong, math.random(#wrong))
			end
			for i = #choices, 2, -1 do
				local j = math.random(i)
				choices[i], choices[j] = choices[j], choices[i]
			end
			out[#out + 1] = {
				question = q,
				answer = answer,
				choices = choices,
				why = showWhy and (Expand(ns:L(("PLAYCARD_%d_%s"):format(specID, p.why)))) or nil,
				step = p.key,
			}
		end
	end
	return #out > 0 and out or nil
end

--- The level the cards are written for: the expansion's max level (90 in Midnight).
function ns.PlayCardMaxLevel()
	if GetMaxLevelForPlayerExpansion then
		local ok, lv = pcall(GetMaxLevelForPlayerExpansion)
		if ok and type(lv) == "number" and lv > 0 then
			return lv
		end
	end
	return 90
end

--- Does this character have the spell (talents and replaced buttons included)? Fails open: an
--- API hiccup shows gold, because grey on a spell you DO have would be the worse lie.
-- Two versions of the same button from one choice node, with the same name: knowing one counts as knowing the other,
-- or the card greys the word the player sees on his own bar. MEASURED 23 Oct 2026 (wago 12.1.5.70529): Flamestrike
-- 2120 (at a location) and 1254851 (at your target) are the two entries of one Fire choice node.
-- 14 Dec 2026 (Elemental ronde B, DB2 12.1.7.71423): Earthquake 61882 (at a location) and 462620 (at your target) are
-- the two entries of choice node 80985 (GEMETEN), so the Elemental AOE quiz works for both picks.
local CHOICE_TWINS = { [2120] = 1254851, [1254851] = 2120, [61882] = 462620, [462620] = 61882 }

local function KnowsOne(id)
	local ok, yes = pcall(function()
		return (IsPlayerSpell and IsPlayerSpell(id))
			or (IsSpellKnownOrOverridesKnown and IsSpellKnownOrOverridesKnown(id))
			or (C_SpellBook and C_SpellBook.IsSpellKnown and C_SpellBook.IsSpellKnown(id))
	end)
	if not ok then
		return true
	end
	return yes and true or false
end

function ns.PlayCardKnowsSpell(id)
	if not id then
		return true
	end
	if KnowsOne(id) then
		return true
	end
	local twin = CHOICE_TWINS[id]
	return twin and KnowsOne(twin) or false
end

--- `/mh playcards check`: the switch, the spec the Academy would ask for, and what the Academy
--- decided the last time it drew. Rob, 24 Sep 2026: switch on, /reload, no error, no card.
function ns.PrintPlayCardCheck()
	local function say(s)
		print("|cffffd100MH|r " .. s)
	end
	local ui = ns.db and ns.db.ui
	say("Play card check:")
	-- The preview switch (ns.db.ui.playCards) is gone since 4.1.0; the cards show for everyone.
	say(("  ns.db present: %s · last tab: %s")
		:format(tostring(ns.db ~= nil), tostring(ui and ui.playCardTab or "play")))
	local tank = ns.GetPlayerTankSpecID and ns.GetPlayerTankSpecID()
	local classTank = ns.GetClassTankSpecID and ns.GetClassTankSpecID()
	local dps = ns.GetPlayerDpsSpecID and ns.GetPlayerDpsSpecID()
	say(("  tank spec now: %s (class tank spec: %s) · dps spec now: %s")
		:format(tostring(tank), tostring(classTank), tostring(dps)))
	local want = tank or classTank
	say(("  card for tank spec %s: %s"):format(tostring(want), (want and CARDS[want]) and "yes" or "NO"))
	-- Why lines and quiz can be silently absent on purpose (stale patch): say which, and why.
	-- ns.* wrappers (Core.lua): the bare globals are deprecated aliases in 12.1.
	local cur = ns.GetSpecialization and ns.GetSpecializationInfo and ns.GetSpecialization()
	local curID = cur and ns.GetSpecializationInfo(cur)
	if curID then
		local shown, reason = ns.PlayCardWhyState(curID)
		local quiz = ns.GetPlayCardQuiz(curID)
		say(("  spec %s: why lines %s (%s) · quiz: %s"):format(tostring(curID), shown and "SHOWN" or "hidden",
			reason, quiz and (#quiz .. " questions") or "none"))
	end
	-- Cards whose patch stamp was raised without rereading the guides (`stampOnly`): still to recheck.
	local stamped, rechecked = {}, 0
	for id, c in pairs(CARDS) do
		if c.why and c.why.stampOnly then
			stamped[#stamped + 1] = id
		elseif c.why then
			rechecked = rechecked + 1
		end
	end
	table.sort(stamped)
	say(("  cards rechecked: %d · stamp only, still to recheck: %d"):format(rechecked, #stamped))
	if #stamped > 0 then
		say("    " .. table.concat(stamped, " "))
	end
	local last = ns._playCardLast
	if last then
		say(("  last Academy draw: spec %s · switch %s · card %s · %d s ago")
			:format(tostring(last.spec), tostring(last.on), tostring(last.card),
				math.floor((GetTime and GetTime() or 0) - (last.at or 0))))
	else
		say("  last Academy draw: NONE since the /reload - the card slot was never reached")
	end
end

--- Which specs have a card. For /mh playcard and for the linter.
function ns.GetPlayCardSpecs()
	local ids = {}
	for id in pairs(CARDS) do
		ids[#ids + 1] = id
	end
	table.sort(ids)
	return ids
end
