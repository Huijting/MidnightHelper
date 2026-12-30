local addonName, ns = ...

local changelogFrame

local CHANGELOG_ENTRIES = {
	{
		version = "6.3.0",
		lines = {
			"CHANGELOG_630_1",
			"CHANGELOG_630_2",
			"CHANGELOG_630_3",
			"CHANGELOG_630_4",
			"CHANGELOG_630_5",
			"CHANGELOG_630_6",
			"CHANGELOG_630_7",
			"CHANGELOG_630_8",
			"CHANGELOG_630_9",
			"CHANGELOG_630_10",
			"CHANGELOG_630_11",
		},
	},
	{
		version = "6.2.0",
		-- 28 Dec 2026 (Rob via Sparring 28-12: "ik heb het geluid al getest en gehoord, mooi, dus bij deze een GO voor een release").
		greet = "CHANGELOG_GREET_2027",
		lines = {
			"CHANGELOG_620_1",
			"CHANGELOG_620_2",
			"CHANGELOG_620_3",
			"CHANGELOG_620_4",
			"CHANGELOG_620_5",
			"CHANGELOG_620_6",
			"CHANGELOG_620_7",
			"CHANGELOG_620_8",
			"CHANGELOG_620_9",
			"CHANGELOG_620_10",
		},
	},
	{
		version = "6.1.0",
		-- 24 Dec 2026 (Rob: "met een kerst groet erin en de beste wensen voor 2027 :)"). The one line of an entry that is
		-- translated: it stands above the list, without a dash.
		greet = "CHANGELOG_GREET_2026",
		lines = {
			"CHANGELOG_610_1",
			"CHANGELOG_610_2",
			"CHANGELOG_610_3",
			"CHANGELOG_610_4",
			"CHANGELOG_610_5",
			"CHANGELOG_610_6",
			"CHANGELOG_610_7",
			"CHANGELOG_610_8",
			"CHANGELOG_610_9",
			"CHANGELOG_610_10",
			"CHANGELOG_610_11",
		},
	},
	{
		version = "6.0.0",
		lines = {
			-- 21 Dec 2026, "Role Call" (Rob via Sparring 21-12: "1 en 2 oke, 3 kan ik nog niet doen ... Daarna go").
			"CHANGELOG_600_1",
			"CHANGELOG_600_2",
			"CHANGELOG_600_3",
			"CHANGELOG_600_4",
			"CHANGELOG_600_5",
			"CHANGELOG_600_6",
			"CHANGELOG_600_7",
		},
	},
	{
		version = "5.21.1",
		lines = {
			-- 20 Dec 2026 (Rob via Sparring 20-12: "a en b"; "de wat is nieuw heeft niets"). Not tagged yet.
			"CHANGELOG_5211_1",
			"CHANGELOG_5211_2",
		},
	},
	{
		version = "5.21.0",
		lines = {
			-- 20 Dec 2026, prepared on Sparring 20-12 (Rob: "ben met je eens dat we klaar zijn voor de release maar toch wil
			-- ik een betere layout in deze release voor de boss guide"); tag only on Rob's go.
			"CHANGELOG_5210_1",
			"CHANGELOG_5210_2",
			"CHANGELOG_5210_3",
			"CHANGELOG_5210_4",
			"CHANGELOG_5210_5",
			"CHANGELOG_5210_6",
		},
	},
	{
		version = "5.20.0",
		lines = {
			-- 16 Dec 2026, prepared on Sparring 16-12 (Rob: "ik wil vanavond een update uitbrengen"); tag only on Rob's go.
			"CHANGELOG_5200_1",
			"CHANGELOG_5200_2",
			"CHANGELOG_5200_3",
			"CHANGELOG_5200_4",
			"CHANGELOG_5200_5",
			"CHANGELOG_5200_6",
		},
	},
	{
		version = "5.19.0",
		lines = {
			-- 12 Dec 2026, release on Rob's "letterlijk go" after his /reload check (via Sparring 12-12).
			"CHANGELOG_5190_1",
			"CHANGELOG_5190_2",
			"CHANGELOG_5190_3",
			"CHANGELOG_5190_4",
			"CHANGELOG_5190_5",
			"CHANGELOG_5190_6",
			"CHANGELOG_5190_7",
			"CHANGELOG_5190_8",
		},
	},
	{
		version = "5.18.5",
		lines = {
			-- 10 Dec 2026, release on Rob's "ok release" after his /reload check (via Sparring 10-12).
			"CHANGELOG_5185_1",
			"CHANGELOG_5185_2",
			"CHANGELOG_5185_3",
			"CHANGELOG_5185_4",
			"CHANGELOG_5185_5",
		},
	},
	{
		version = "5.18.4",
		lines = {
			-- 8 Dec 2026, release on Rob's "Go voor 5.18.4." (via Sparring 08-12).
			"CHANGELOG_5184_1",
			"CHANGELOG_5184_2",
			"CHANGELOG_5184_3",
		},
	},
	{
		version = "5.18.3",
		lines = {
			-- 7 Dec 2026, release on Rob's "Go voor 5.18.3" (via Sparring 07-12).
			"CHANGELOG_5183_1",
			"CHANGELOG_5183_2",
			"CHANGELOG_5183_3",
			"CHANGELOG_5183_4",
			"CHANGELOG_5183_5",
		},
	},
	{
		version = "5.18.2",
		lines = {
			-- 6 Dec 2026, release on Rob's "Je hebt een go voor 5.18.2" (via Sparring 06-12).
			"CHANGELOG_5182_1",
			"CHANGELOG_5182_2",
			"CHANGELOG_5182_3",
			"CHANGELOG_5182_4",
		},
	},
	{
		version = "5.18.1",
		lines = {
			-- 6 Dec 2026, release on Rob's "go voor 5.18.1" (via Sparring 06-12); check round A + B on the 6 Dec delta done.
			"CHANGELOG_5181_1",
			"CHANGELOG_5181_2",
			"CHANGELOG_5181_3",
			"CHANGELOG_5181_4",
			"CHANGELOG_5181_5",
		},
	},
	{
		version = "5.18.0",
		lines = {
			-- 5 Dec 2026, release on Rob's "Go" (via Sparring 05-12); check round A done, round B not finished.
			"CHANGELOG_5180_1",
			"CHANGELOG_5180_2",
			"CHANGELOG_5180_3",
			"CHANGELOG_5180_4",
		},
	},
	{
		version = "5.17.1",
		lines = {
			-- 4 Dec 2026, release on Rob's "Ja, go voor 5.17.1" (via Sparring 04-12), after the mini check round A + B.
			"CHANGELOG_5171_1",
			"CHANGELOG_5171_2",
			"CHANGELOG_5171_3",
			"CHANGELOG_5171_4",
		},
	},
	{
		version = "5.17.0",
		lines = {
			-- 3 Dec 2026, release on Rob's "go" (via Sparring 03-12), text = the proposal he was shown.
			"CHANGELOG_5170_1",
			"CHANGELOG_5170_2",
			"CHANGELOG_5170_3",
			"CHANGELOG_5170_4",
		},
	},
	{
		version = "5.16.0",
		lines = {
			-- 2 Dec 2026, release on Rob's "doe de controle ronde en go voor een release, zeg jij maar welk nr die moet
			-- krijgen" (via Sparring 02-12); text "oke".
			"CHANGELOG_5160_1",
			"CHANGELOG_5160_2",
			"CHANGELOG_5160_3",
			"CHANGELOG_5160_4",
			"CHANGELOG_5160_5",
			"CHANGELOG_5160_6",
		},
	},
	{
		version = "5.15.0",
		lines = {
			-- 2 Dec 2026, release on Rob's "Dan gaan we nu voor een go voor een release." (via Sparring 02-12).
			"CHANGELOG_5150_1",
			"CHANGELOG_5150_2",
			"CHANGELOG_5150_3",
			"CHANGELOG_5150_4",
			"CHANGELOG_5150_5",
			"CHANGELOG_5150_6",
			"CHANGELOG_5150_7",
			"CHANGELOG_5150_8",
		},
	},
	{
		version = "5.14.0",
		lines = {
			-- 30 Nov 2026, release on Rob's "Go" (via Sparring 30-11, after two Fable check rounds).
			"CHANGELOG_5140_1",
			"CHANGELOG_5140_2",
			"CHANGELOG_5140_3",
			"CHANGELOG_5140_4",
			"CHANGELOG_5140_5",
			"CHANGELOG_5140_6",
		},
	},
	{
		version = "5.13.0",
		lines = {
			-- 29 Nov 2026, release on Rob's "Go voor een release." (via Sparring 29-11, after the Fable check).
			"CHANGELOG_5130_1",
			"CHANGELOG_5130_2",
			"CHANGELOG_5130_3",
			"CHANGELOG_5130_4",
			"CHANGELOG_5130_5",
			"CHANGELOG_5130_6",
		},
	},
	{
		version = "5.12.1",
		lines = {
			-- 28 Nov 2026, hotfix on Rob's "En ik volg ook hier uiteraard weer je advies." (via Sparring 28-11).
			"CHANGELOG_5121_1",
			"CHANGELOG_5121_2",
		},
	},
	{
		version = "5.12.0",
		lines = {
			-- 28 Nov 2026, released on Rob's "Go" (via Sparring 28-11).
			"CHANGELOG_5120_1",
			"CHANGELOG_5120_2",
			"CHANGELOG_5120_3",
			"CHANGELOG_5120_4",
			"CHANGELOG_5120_5",
			"CHANGELOG_5120_6",
			"CHANGELOG_5120_7",
		},
	},
	{
		version = "5.11.0",
		lines = {
			-- 26 Nov 2026, prepared on Rob's "Zet maar vast klaar dan test ik midnight vanavond na het diner" (via
			-- Sparring 26-11). Not tagged: the tag waits for his literal "release 5.11.0".
			"CHANGELOG_5110_1",
			"CHANGELOG_5110_2",
			"CHANGELOG_5110_3",
			"CHANGELOG_5110_4",
			"CHANGELOG_5110_5",
			"CHANGELOG_5110_6",
			"CHANGELOG_5110_7",
			"CHANGELOG_5110_8",
		},
	},
	{
		version = "5.10.0",
		lines = {
			-- 25 Nov 2026, released on Rob's "breng 5.10.0 maar uit" (via Sparring 25-11).
			"CHANGELOG_5100_1",
			"CHANGELOG_5100_2",
			"CHANGELOG_5100_3",
			"CHANGELOG_5100_4",
			"CHANGELOG_5100_5",
			"CHANGELOG_5100_6",
			"CHANGELOG_5100_7",
		},
	},
	{
		version = "5.9.1",
		lines = {
			-- 25 Nov 2026, released on Rob's "release 5.9.1" (via Sparring 25-11).
			"CHANGELOG_591_1",
			"CHANGELOG_591_2",
			"CHANGELOG_591_3",
			"CHANGELOG_591_4",
			"CHANGELOG_591_5",
			"CHANGELOG_591_6",
		},
	},
	{
		version = "5.9.0",
		lines = {
			-- 24 Nov 2026, released on Rob's "release 5.9.0" (via Sparring 24-11).
			"CHANGELOG_590_1",
			"CHANGELOG_590_2",
			"CHANGELOG_590_3",
			"CHANGELOG_590_4",
			"CHANGELOG_590_5",
			"CHANGELOG_590_6",
			"CHANGELOG_590_7",
			"CHANGELOG_590_8",
		},
	},
	{
		version = "5.8.0",
		lines = {
			-- Prepared 22 Nov 2026 on Rob's "Zerlt klaar" (= zet klaar, via sparring); no tag until his go.
			"CHANGELOG_580_1",
			"CHANGELOG_580_2",
			"CHANGELOG_580_3",
			"CHANGELOG_580_4",
			"CHANGELOG_580_5",
			"CHANGELOG_580_6",
			"CHANGELOG_580_7",
			"CHANGELOG_580_8",
			"CHANGELOG_580_9",
		},
	},
	{
		version = "5.7.0",
		lines = {
			-- 20 Nov 2026 (written on Rob's "Ja dat mag erna"); released 21 Nov 2026 on "go voor 5.7.0".
			"CHANGELOG_570_1",
			"CHANGELOG_570_2",
			"CHANGELOG_570_3",
			"CHANGELOG_570_4",
			"CHANGELOG_570_5",
			"CHANGELOG_570_6",
			"CHANGELOG_570_7",
			"CHANGELOG_570_8",
			"CHANGELOG_570_9",
			"CHANGELOG_570_10",
			-- 21 Nov 2026: next talent, level and tank, Smart Buff (Rob: release after "De talententip ... en de MI Smart Buff").
			"CHANGELOG_570_11",
			"CHANGELOG_570_12",
			"CHANGELOG_570_13",
		},
	},
	{
		version = "5.6.0",
		lines = {
			-- 19 Nov 2026 (prepared on Rob's "Ja, de bouwchat mag alles klaarzetten"; no tag until his go).
			"CHANGELOG_560_1",
			"CHANGELOG_560_2",
			"CHANGELOG_560_3",
			"CHANGELOG_560_4",
			"CHANGELOG_560_5",
			"CHANGELOG_560_6",
			"CHANGELOG_560_7",
		},
	},
	{
		version = "5.5.0",
		lines = {
			-- 17 Nov 2026 (prepared, waiting for Rob's go): the Forever overview, Find in town, class quests for all classes.
			"CHANGELOG_550_1",
			"CHANGELOG_550_2",
			"CHANGELOG_550_3",
			"CHANGELOG_550_4",
			"CHANGELOG_550_5",
			"CHANGELOG_550_6",
		},
	},
	{
		version = "5.4.0",
		lines = {
			-- 16 Nov 2026 (Rob via sparring: "go"): best stats, weapon items, fireworks, camera, many Forever helpers.
			"CHANGELOG_540_1",
			"CHANGELOG_540_2",
			"CHANGELOG_540_3",
			"CHANGELOG_540_4",
			"CHANGELOG_540_5",
			"CHANGELOG_540_6",
		},
	},
	{
		version = "5.3.0",
		lines = {
			-- 14 Nov 2026 (Rob: "go en dan 5.3.0"): one window at login.
			"CHANGELOG_530_1",
			"CHANGELOG_530_2",
			"CHANGELOG_530_3",
			"CHANGELOG_530_4",
		},
	},
	{
		version = "5.2.0",
		lines = {
			-- 13 Nov 2026 (Rob, via sparring: "je krijgt nu een go voor een release voor alles"): Forever first.
			"CHANGELOG_520_1",
			"CHANGELOG_520_2",
			"CHANGELOG_520_3",
			"CHANGELOG_520_4",
			"CHANGELOG_520_5",
			"CHANGELOG_520_6",
			"CHANGELOG_520_7",
			"CHANGELOG_520_8",
			"CHANGELOG_520_9",
			"CHANGELOG_520_10",
		},
	},
	{
		version = "5.1.0",
		lines = {
			-- 11 Nov 2026 (Rob: "Zorg maar dat het live gaat. Zowel voor forever als voor midnight."): Forever first.
			"CHANGELOG_510_1",
			"CHANGELOG_510_2",
			"CHANGELOG_510_3",
			"CHANGELOG_510_4",
			"CHANGELOG_510_5",
			"CHANGELOG_510_6",
			"CHANGELOG_510_7",
			"CHANGELOG_510_8",
			-- CHANGELOG_510_9 (/mh selftest) taken out after the release: it is our test tool, not something players use
			-- (Rob, 11 Nov 2026: "dingen ... die alleen wij doen, dat is niet handig").
			"CHANGELOG_510_10",
			"CHANGELOG_510_11",
			"CHANGELOG_510_12",
		},
	},
	{
		version = "5.0.2",
		lines = {
			-- 8 Nov 2026 (Rob: "Ja, breng versie 5.0.2 maar uit"): Forever first, then what both games get.
			"CHANGELOG_502_1",
			"CHANGELOG_502_2",
			"CHANGELOG_502_3",
			"CHANGELOG_502_4",
			"CHANGELOG_502_5",
			"CHANGELOG_502_6",
			"CHANGELOG_502_7",
			"CHANGELOG_502_8",
			"CHANGELOG_502_9",
			"CHANGELOG_502_10",
		},
	},
	{
		version = "5.0.1",
		lines = {
			-- 7 Nov 2026 (Rob: "Ja, 5.0.1"): small Forever polish after 5.0.0; nothing changes for Midnight.
			"CHANGELOG_501_1",
			"CHANGELOG_501_2",
			"CHANGELOG_501_3",
		},
	},
	{
		version = "5.0.0",
		lines = {
			-- 7 Nov 2026 (Rob: 5.0.0, "groots adverteren"): Forever first, then what changed for Midnight.
			"CHANGELOG_500_0",
			"CHANGELOG_500_1",
			"CHANGELOG_500_2",
			"CHANGELOG_500_3",
			"CHANGELOG_500_4",
			"CHANGELOG_500_5",
			"CHANGELOG_500_6",
			"CHANGELOG_500_7",
			"CHANGELOG_500_8",
			"CHANGELOG_500_9",
		},
	},
	{
		version = "4.15.0",
		lines = {
			"CHANGELOG_4150_0",
			-- release (3 Nov 2026, Rob: "Ja, go 4.15.0")
			"CHANGELOG_4150_1",
			"CHANGELOG_4150_2",
			"CHANGELOG_4150_3",
			"CHANGELOG_4150_4",
			"CHANGELOG_4150_5",
			"CHANGELOG_4150_6",
			"CHANGELOG_4150_7",
		},
	},
	{
		version = "4.14.0",
		lines = {
			"CHANGELOG_4140_0",
			-- beta1 (27 Oct 2026, Rob: "ja en go")
			"CHANGELOG_4140_1",
			"CHANGELOG_4140_13",
			"CHANGELOG_4140_14",
			"CHANGELOG_4140_15",
			"CHANGELOG_4140_16",
			"CHANGELOG_4140_2",
			"CHANGELOG_4140_3",
			"CHANGELOG_4140_4",
			"CHANGELOG_4140_5",
			"CHANGELOG_4140_6",
			"CHANGELOG_4140_7",
			"CHANGELOG_4140_8",
			"CHANGELOG_4140_9",
			"CHANGELOG_4140_10",
			"CHANGELOG_4140_11",
			"CHANGELOG_4140_12",
		},
	},
	{
		version = "4.13.0",
		lines = {
			-- release (25 Oct 2026, Rob: "Go voor de 4.13.0")
			"CHANGELOG_4130_1",
			"CHANGELOG_4130_2",
			"CHANGELOG_4130_3",
			"CHANGELOG_4130_4",
		},
	},
	{
		version = "4.12.0",
		lines = {
			-- release (24 Oct 2026, Rob: "we gaan nu naar een release")
			"CHANGELOG_4120_1",
			"CHANGELOG_4120_2",
			"CHANGELOG_4120_3",
			"CHANGELOG_4120_4",
		},
	},
	{
		version = "4.11.2",
		lines = {
			"CHANGELOG_4112_0",
			-- release (23 Oct 2026, Rob: "Go voor 4.11.2, met het blok over de website.")
			"CHANGELOG_4112_1",
			"CHANGELOG_4112_2",
			"CHANGELOG_4112_3",
			"CHANGELOG_4112_4",
		},
	},
	{
		version = "4.11.1",
		lines = {
			"CHANGELOG_4111_0",
			-- release (22 Oct 2026, Rob: "Go voor nu")
			"CHANGELOG_4111_1",
			"CHANGELOG_4111_2",
			"CHANGELOG_4111_3",
			"CHANGELOG_4111_4",
		},
	},
	{
		version = "4.11.0",
		lines = {
			"CHANGELOG_4110_0",
			-- beta1 (21 Oct 2026, Rob: "ja je krijgt de GO" — so Carola can try the Labyrinth work tonight)
			"CHANGELOG_4110_1",
			"CHANGELOG_4110_2",
			"CHANGELOG_4110_3",
			"CHANGELOG_4110_4",
			"CHANGELOG_4110_5",
			"CHANGELOG_4110_6",
			-- beta2 (21 Oct 2026, Rob: "maak er 4.11.0-beta2 van, go voor de tag")
			"CHANGELOG_4110_7",
			-- release (22 Oct 2026, Rob: "Maak maar af en doe een 4.11 release")
			"CHANGELOG_4110_8",
			"CHANGELOG_4110_9",
			"CHANGELOG_4110_10",
			"CHANGELOG_4110_11",
		},
	},
	{
		version = "4.10.2",
		lines = {
			"CHANGELOG_4102_0",
			-- release (20 Oct 2026, Rob: "Okay, 4.10.2 versie doen" + "Doe ze alle drie maar")
			"CHANGELOG_4102_1",
			"CHANGELOG_4102_2",
			"CHANGELOG_4102_3",
			"CHANGELOG_4102_4",
		},
	},
	{
		version = "4.10.1",
		lines = {
			"CHANGELOG_4101_0",
			-- release (19 Oct 2026, Rob: "Ja, maak er 4.10.1 van. Go voor de tag")
			"CHANGELOG_4101_1",
			"CHANGELOG_4101_2",
			"CHANGELOG_4101_3",
		},
	},
	{
		version = "4.10.0",
		lines = {
			"CHANGELOG_4100_0",
			-- release (19 Oct 2026, Rob: "maak er maar een complete release van" — straight to release, no beta)
			"CHANGELOG_4100_1",
			"CHANGELOG_4100_2",
			"CHANGELOG_4100_3",
			"CHANGELOG_4100_4",
			"CHANGELOG_4100_5",
			"CHANGELOG_4100_6",
			"CHANGELOG_4100_7",
		},
	},
	{
		version = "4.9.0",
		lines = {
			"CHANGELOG_490_0",
			-- release (19 Oct 2026, Rob: "ja we gaan een release doen nu")
			"CHANGELOG_490_1",
			"CHANGELOG_490_2",
			"CHANGELOG_490_3",
			"CHANGELOG_490_4",
			"CHANGELOG_490_5",
			"CHANGELOG_490_6",
			"CHANGELOG_490_7",
			"CHANGELOG_490_8",
		},
	},
	{
		version = "4.8.0",
		lines = {
			"CHANGELOG_480_0",
			-- release (16 Oct 2026, Rob: straight to release, no beta round)
			"CHANGELOG_480_1",
			"CHANGELOG_480_2",
			"CHANGELOG_480_3",
			"CHANGELOG_480_4",
			"CHANGELOG_480_5",
			"CHANGELOG_480_6",
			"CHANGELOG_480_7",
			"CHANGELOG_480_8",
		},
	},
	{
		version = "4.7.7",
		lines = {
			"CHANGELOG_477_0",
			-- release (15 Oct 2026, after Rob's own Labyrinth runs with the combat log)
			"CHANGELOG_477_8",
			"CHANGELOG_477_9",
			"CHANGELOG_477_10",
			"CHANGELOG_477_11",
			"CHANGELOG_477_12",
			"CHANGELOG_477_13",
			-- beta 1 (14 Oct 2026, EU patch day for 12.1.5)
			"CHANGELOG_477_1",
			"CHANGELOG_477_2",
			"CHANGELOG_477_3",
			"CHANGELOG_477_4",
			"CHANGELOG_477_5",
			"CHANGELOG_477_6",
			"CHANGELOG_477_7",
		},
	},
	{
		version = "4.7.6",
		lines = {
			"CHANGELOG_476_0",
			-- release (after beta 3, 12-13 Oct 2026)
			"CHANGELOG_476_28",
			"CHANGELOG_476_27",
			"CHANGELOG_476_29",
			"CHANGELOG_476_26",
			"CHANGELOG_476_30",
			"CHANGELOG_476_31",
			"CHANGELOG_476_32",
			"CHANGELOG_476_33",
			"CHANGELOG_476_34",
			"CHANGELOG_476_25",
			"CHANGELOG_476_35",
			-- beta 3 (11 Oct 2026)
			"CHANGELOG_476_18",
			"CHANGELOG_476_19",
			"CHANGELOG_476_20",
			"CHANGELOG_476_21",
			"CHANGELOG_476_22",
			"CHANGELOG_476_23",
			"CHANGELOG_476_24",
			-- beta 2 (10 Oct 2026)
			"CHANGELOG_476_16",
			"CHANGELOG_476_8",
			"CHANGELOG_476_9",
			"CHANGELOG_476_17",
			"CHANGELOG_476_10",
			"CHANGELOG_476_11",
			"CHANGELOG_476_12",
			"CHANGELOG_476_13",
			"CHANGELOG_476_15",
			-- beta 1
			"CHANGELOG_476_1",
			"CHANGELOG_476_3",
			"CHANGELOG_476_4",
			"CHANGELOG_476_5",
			"CHANGELOG_476_6",
			"CHANGELOG_476_7",
			"CHANGELOG_476_2",
		},
	},
	{
		version = "4.7.5",
		lines = {
			"CHANGELOG_475_0",
			"CHANGELOG_475_6",
			"CHANGELOG_475_13",
			"CHANGELOG_475_14",
			"CHANGELOG_475_1",
			"CHANGELOG_475_7",
			"CHANGELOG_475_2",
			"CHANGELOG_475_3",
			"CHANGELOG_475_8",
			"CHANGELOG_475_4",
			"CHANGELOG_475_12",
			"CHANGELOG_475_11",
			"CHANGELOG_475_10",
			"CHANGELOG_475_9",
			"CHANGELOG_475_5",
		},
	},
	{
		version = "4.7.4",
		lines = {
			"CHANGELOG_474_0",
			"CHANGELOG_474_1",
			"CHANGELOG_474_2",
			"CHANGELOG_474_3",
			"CHANGELOG_474_8",
			"CHANGELOG_474_6",
			"CHANGELOG_474_7",
			"CHANGELOG_474_5",
			"CHANGELOG_474_9",
			"CHANGELOG_474_10",
			"CHANGELOG_474_11",
			"CHANGELOG_474_12",
			"CHANGELOG_474_4",
		},
	},
	{
		version = "4.7.3",
		lines = {
			"CHANGELOG_473_0",
			"CHANGELOG_473_6",
			"CHANGELOG_473_1",
			"CHANGELOG_473_2",
			"CHANGELOG_473_3",
			"CHANGELOG_473_4",
			"CHANGELOG_473_5",
		},
	},
	{
		version = "4.7.2",
		lines = {
			"CHANGELOG_472_0",
			"CHANGELOG_472_1",
			"CHANGELOG_472_2",
			"CHANGELOG_472_3",
			"CHANGELOG_472_4",
		},
	},
	{
		version = "4.7.1",
		lines = {
			"CHANGELOG_471_1",
			"CHANGELOG_471_2",
			"CHANGELOG_471_3",
		},
	},
	{
		version = "4.7.0",
		lines = {
			"CHANGELOG_470_1",
			"CHANGELOG_470_2",
			"CHANGELOG_470_3",
			"CHANGELOG_470_4",
			"CHANGELOG_470_5",
			"CHANGELOG_470_6",
		},
	},
	{
		version = "4.6.0",
		lines = {
			"CHANGELOG_460_1",
			"CHANGELOG_460_2",
			"CHANGELOG_460_3",
			"CHANGELOG_460_4",
			"CHANGELOG_460_5",
			"CHANGELOG_460_6",
			"CHANGELOG_460_7",
			"CHANGELOG_460_8",
			"CHANGELOG_460_9",
		},
	},
	{
		version = "4.5.0",
		lines = {
			"CHANGELOG_450_1",
			"CHANGELOG_450_2",
			"CHANGELOG_450_3",
			"CHANGELOG_450_4",
			"CHANGELOG_450_5",
		},
	},
	{
		version = "4.4.0",
		lines = {
			"CHANGELOG_440_1",
			"CHANGELOG_440_2",
			"CHANGELOG_440_3",
			"CHANGELOG_440_4",
			"CHANGELOG_440_5",
		},
	},
	{
		version = "4.3.1",
		lines = {
			"CHANGELOG_431_1",
		},
	},
	{
		version = "4.3.0",
		lines = {
			"CHANGELOG_430_1",
			"CHANGELOG_430_2",
			"CHANGELOG_430_3",
			"CHANGELOG_430_4",
			"CHANGELOG_430_5",
			"CHANGELOG_430_6",
		},
	},
	{
		version = "4.2.0",
		lines = {
			"CHANGELOG_420_1",
			"CHANGELOG_420_2",
			"CHANGELOG_420_3",
			"CHANGELOG_420_4",
			"CHANGELOG_420_5",
			"CHANGELOG_420_6",
		},
	},
	{
		version = "4.1.0",
		lines = {
			"CHANGELOG_410_1",
			"CHANGELOG_410_2",
			"CHANGELOG_410_3",
			"CHANGELOG_410_7",
			"CHANGELOG_410_4",
			"CHANGELOG_410_5",
			"CHANGELOG_410_6",
		},
	},
	{
		version = "4.0.2",
		lines = {
			"CHANGELOG_402_1",
			"CHANGELOG_402_2",
			"CHANGELOG_402_3",
			"CHANGELOG_402_4",
			"CHANGELOG_402_5",
			"CHANGELOG_402_6",
			"CHANGELOG_402_7",
		},
	},
	{
		version = "4.0.1",
		lines = {
			"CHANGELOG_401_4",
			"CHANGELOG_401_5",
			"CHANGELOG_401_6",
			"CHANGELOG_401_1",
			"CHANGELOG_401_2",
			"CHANGELOG_401_3",
			"CHANGELOG_401_7",
			"CHANGELOG_401_8",
		},
	},
	{
		version = "4.0.0",
		lines = {
			"CHANGELOG_400_1",
			"CHANGELOG_400_2",
			"CHANGELOG_400_3",
			"CHANGELOG_400_4",
			"CHANGELOG_400_5",
			"CHANGELOG_400_6",
			"CHANGELOG_400_7",
			"CHANGELOG_400_8",
			"CHANGELOG_400_9",
			"CHANGELOG_400_10",
			"CHANGELOG_400_11",
			"CHANGELOG_400_12",
			"CHANGELOG_400_13",
			"CHANGELOG_400_14",
			"CHANGELOG_400_15",
			"CHANGELOG_400_16",
			"CHANGELOG_400_17",
			"CHANGELOG_400_18",
			"CHANGELOG_400_19",
			"CHANGELOG_400_20",
			"CHANGELOG_400_21",
			"CHANGELOG_400_22",
			"CHANGELOG_400_23",
			"CHANGELOG_400_24",
			"CHANGELOG_400_25",
			"CHANGELOG_400_26",
			"CHANGELOG_400_27",
			"CHANGELOG_400_28",
			"CHANGELOG_400_29",
			"CHANGELOG_400_30",
		},
	},
	{
		version = "3.11.1",
		lines = {
			"CHANGELOG_3111_1",
			"CHANGELOG_3111_2",
			"CHANGELOG_3111_3",
			"CHANGELOG_3111_4",
			"CHANGELOG_3111_5",
		},
	},
	{
		version = "3.11.0",
		lines = {
			"CHANGELOG_3110_1",
			"CHANGELOG_3110_2",
			"CHANGELOG_3110_3",
			"CHANGELOG_3110_4",
			"CHANGELOG_3110_5",
			"CHANGELOG_3110_6",
			"CHANGELOG_3110_7",
		},
	},
	{
		version = "3.10.0",
		lines = {
			"CHANGELOG_3100_1",
			"CHANGELOG_3100_2",
			"CHANGELOG_3100_3",
			"CHANGELOG_3100_4",
			"CHANGELOG_3100_5",
			"CHANGELOG_3100_6",
			"CHANGELOG_3100_7",
		},
	},
	{
		version = "3.9.0",
		lines = {
			"CHANGELOG_390_1",
			"CHANGELOG_390_2",
			"CHANGELOG_390_3",
			"CHANGELOG_390_4",
			"CHANGELOG_390_5",
			"CHANGELOG_390_6",
			"CHANGELOG_390_7",
		},
	},
	{
		version = "3.8.0",
		lines = {
			"CHANGELOG_380_1",
			"CHANGELOG_380_2",
			"CHANGELOG_380_3",
			"CHANGELOG_380_4",
			"CHANGELOG_380_5",
			"CHANGELOG_380_6",
			"CHANGELOG_380_7",
		},
	},
	{
		version = "3.7.3",
		lines = {
			"CHANGELOG_373_1",
			"CHANGELOG_373_2",
			"CHANGELOG_373_3",
			"CHANGELOG_373_4",
			"CHANGELOG_373_5",
			"CHANGELOG_373_6",
		},
	},
	{
		version = "3.7.2",
		lines = {
			"CHANGELOG_372_1",
			"CHANGELOG_372_2",
			"CHANGELOG_372_3",
			"CHANGELOG_372_4",
			"CHANGELOG_372_5",
		},
	},
	{
		version = "3.7.0",
		lines = {
			"CHANGELOG_370_1",
			"CHANGELOG_370_2",
			"CHANGELOG_370_3",
			"CHANGELOG_370_4",
			"CHANGELOG_370_5",
		},
	},
	{
		version = "3.6.0",
		lines = {
			"CHANGELOG_360_1",
			"CHANGELOG_360_2",
			"CHANGELOG_360_3",
			"CHANGELOG_360_4",
			"CHANGELOG_360_5",
			"CHANGELOG_360_6",
			"CHANGELOG_360_7",
			"CHANGELOG_360_8",
			"CHANGELOG_360_9",
			"CHANGELOG_360_10",
		},
	},
	{
		version = "3.5.0",
		lines = {
			"CHANGELOG_350_1",
			"CHANGELOG_350_2",
			"CHANGELOG_350_3",
			"CHANGELOG_350_4",
			"CHANGELOG_350_5",
			"CHANGELOG_350_6",
			"CHANGELOG_350_7",
			"CHANGELOG_350_8",
			"CHANGELOG_350_9",
			"CHANGELOG_350_10",
		},
	},
	{
		version = "3.4.0",
		lines = {
			"CHANGELOG_340_1",
			"CHANGELOG_340_2",
			"CHANGELOG_340_3",
			"CHANGELOG_340_4",
			"CHANGELOG_340_5",
			"CHANGELOG_340_6",
			"CHANGELOG_340_7",
			"CHANGELOG_340_8",
		},
	},
	{
		version = "3.3.0",
		lines = {
			"CHANGELOG_330_1",
			"CHANGELOG_330_2",
			"CHANGELOG_330_3",
			"CHANGELOG_330_4",
			"CHANGELOG_330_5",
			"CHANGELOG_330_6",
		},
	},
	{
		version = "3.2.0",
		lines = {
			"CHANGELOG_320_1",
			"CHANGELOG_320_2",
			"CHANGELOG_320_3",
			"CHANGELOG_320_4",
			"CHANGELOG_320_5",
			"CHANGELOG_320_6",
		},
	},
	{
		version = "3.1.0",
		lines = {
			"CHANGELOG_310_1",
			"CHANGELOG_310_2",
			"CHANGELOG_310_3",
			"CHANGELOG_310_4",
			"CHANGELOG_310_5",
			"CHANGELOG_310_6",
		},
	},
	{
		version = "3.0.0",
		lines = {
			"CHANGELOG_300_1",
			"CHANGELOG_300_2",
			"CHANGELOG_300_3",
			"CHANGELOG_300_4",
			"CHANGELOG_300_5",
			"CHANGELOG_300_6",
		},
	},
	{
		version = "2.18.0",
		lines = {
			"CHANGELOG_2180_1",
			"CHANGELOG_2180_2",
			"CHANGELOG_2180_3",
			"CHANGELOG_2180_4",
			"CHANGELOG_2180_5",
			"CHANGELOG_2180_6",
		},
	},
	{
		version = "2.17.0",
		lines = {
			"CHANGELOG_2170_1",
			"CHANGELOG_2170_2",
			"CHANGELOG_2170_3",
			"CHANGELOG_2170_4",
			"CHANGELOG_2170_5",
			"CHANGELOG_2170_6",
		},
	},
	{
		version = "2.16.0",
		lines = {
			"CHANGELOG_2160_1",
			"CHANGELOG_2160_2",
			"CHANGELOG_2160_3",
			"CHANGELOG_2160_4",
			"CHANGELOG_2160_5",
			"CHANGELOG_2160_6",
		},
	},
	{
		version = "2.15.0",
		lines = {
			"CHANGELOG_2150_1",
			"CHANGELOG_2150_2",
			"CHANGELOG_2150_3",
			"CHANGELOG_2150_4",
			"CHANGELOG_2150_5",
			"CHANGELOG_2150_6",
			"CHANGELOG_2150_7",
			"CHANGELOG_2150_8",
		},
	},
	{
		version = "2.14.0",
		lines = {
			"CHANGELOG_2140_1",
			"CHANGELOG_2140_2",
			"CHANGELOG_2140_3",
			"CHANGELOG_2140_4",
			"CHANGELOG_2140_5",
			"CHANGELOG_2140_6",
			"CHANGELOG_2140_7",
			"CHANGELOG_2140_8",
			"CHANGELOG_2140_9",
		},
	},
	{
		version = "2.13.0",
		lines = {
			"CHANGELOG_2130_1",
			"CHANGELOG_2130_2",
			"CHANGELOG_2130_3",
			"CHANGELOG_2130_4",
			"CHANGELOG_2130_5",
			"CHANGELOG_2130_6",
			"CHANGELOG_2130_7",
		},
	},
	{
		version = "2.12.0",
		lines = {
			"CHANGELOG_2120_1",
			"CHANGELOG_2120_2",
			"CHANGELOG_2120_3",
			"CHANGELOG_2120_4",
			"CHANGELOG_2120_5",
		},
	},
	{
		version = "2.11.1",
		lines = {
			"CHANGELOG_2111_1",
		},
	},
	{
		version = "2.11.0",
		lines = {
			"CHANGELOG_2110_1",
			"CHANGELOG_2110_2",
			"CHANGELOG_2110_3",
			"CHANGELOG_2110_4",
			"CHANGELOG_2110_5",
			"CHANGELOG_2110_6",
			"CHANGELOG_2110_7",
		},
	},
	{
		version = "2.10.0",
		lines = {
			"CHANGELOG_2100_1",
			"CHANGELOG_2100_2",
			"CHANGELOG_2100_3",
			"CHANGELOG_2100_4",
			"CHANGELOG_2100_5",
			"CHANGELOG_2100_6",
		},
	},
	{
		version = "2.9.0",
		lines = {
			"CHANGELOG_290_1",
			"CHANGELOG_290_2",
			"CHANGELOG_290_3",
			"CHANGELOG_290_4",
			"CHANGELOG_290_5",
			"CHANGELOG_290_6",
			"CHANGELOG_290_7",
		},
	},
	{
		version = "2.8.4",
		lines = {
			"CHANGELOG_284_1",
			"CHANGELOG_284_2",
			"CHANGELOG_284_3",
			"CHANGELOG_284_4",
			"CHANGELOG_284_5",
		},
	},
	{
		version = "2.8.3",
		lines = {
			"CHANGELOG_283_1",
			"CHANGELOG_283_2",
			"CHANGELOG_283_3",
		},
	},
	{
		version = "2.8.2",
		lines = {
			"CHANGELOG_282_1",
			"CHANGELOG_282_2",
			"CHANGELOG_282_3",
			"CHANGELOG_282_4",
			"CHANGELOG_282_5",
			"CHANGELOG_282_6",
			"CHANGELOG_282_7",
		},
	},
	{
		version = "2.8.1",
		lines = {
			"CHANGELOG_281_1",
			"CHANGELOG_281_2",
			"CHANGELOG_281_3",
			"CHANGELOG_281_4",
			"CHANGELOG_281_5",
			"CHANGELOG_281_6",
		},
	},
	{
		version = "2.8.0",
		lines = {
			"CHANGELOG_280_1",
			"CHANGELOG_280_2",
			"CHANGELOG_280_3",
			"CHANGELOG_280_4",
			"CHANGELOG_280_5",
			"CHANGELOG_280_6",
			"CHANGELOG_280_7",
			"CHANGELOG_280_8",
			"CHANGELOG_280_9",
		},
	},
	{
		version = "2.7.0",
		lines = {
			"CHANGELOG_270_1",
			"CHANGELOG_270_2",
			"CHANGELOG_270_3",
			"CHANGELOG_270_4",
			"CHANGELOG_270_5",
			"CHANGELOG_270_6",
			"CHANGELOG_270_7",
		},
	},
	{
		version = "2.6.0",
		lines = {
			"CHANGELOG_260_1",
			"CHANGELOG_260_2",
			"CHANGELOG_260_3",
			"CHANGELOG_260_4",
			"CHANGELOG_260_5",
			"CHANGELOG_260_6",
			"CHANGELOG_260_7",
		},
	},
	{
		version = "2.5.0",
		lines = {
			"CHANGELOG_250_1",
			"CHANGELOG_250_2",
			"CHANGELOG_250_3",
			"CHANGELOG_250_4",
			"CHANGELOG_250_5",
			"CHANGELOG_250_6",
			"CHANGELOG_250_7",
		},
	},
	{
		version = "2.4.1",
		lines = {
			"CHANGELOG_241_1",
			"CHANGELOG_241_2",
			"CHANGELOG_241_3",
			"CHANGELOG_241_4",
		},
	},
	{
		version = "2.4.0",
		lines = {
			"CHANGELOG_240_1",
			"CHANGELOG_240_2",
			"CHANGELOG_240_3",
		},
	},
	{
		version = "2.3.1",
		lines = {
			"CHANGELOG_231_1",
		},
	},
	{
		version = "2.3.0",
		lines = {
			"CHANGELOG_230_1",
			"CHANGELOG_230_2",
			"CHANGELOG_230_3",
			"CHANGELOG_230_4",
			"CHANGELOG_230_5",
			"CHANGELOG_230_6",
			"CHANGELOG_230_7",
		},
	},
	{
		version = "2.2.0",
		lines = {
			"CHANGELOG_220_1",
			"CHANGELOG_220_2",
			"CHANGELOG_220_3",
			"CHANGELOG_220_4",
		},
	},
	{
		version = "2.1.1",
		lines = {
			"CHANGELOG_211_1",
			"CHANGELOG_211_2",
			"CHANGELOG_211_3",
			"CHANGELOG_211_4",
			"CHANGELOG_211_5",
			"CHANGELOG_211_6",
			"CHANGELOG_211_7",
		},
	},
	{
		version = "2.1.0",
		lines = {
			"CHANGELOG_210_1",
			"CHANGELOG_210_2",
			"CHANGELOG_210_3",
			"CHANGELOG_210_4",
			"CHANGELOG_210_5",
			"CHANGELOG_210_6",
			"CHANGELOG_210_7",
		},
	},
	{
		version = "2.0.0",
		lines = {
			"CHANGELOG_200_1",
			"CHANGELOG_200_2",
			"CHANGELOG_200_3",
			"CHANGELOG_200_4",
			"CHANGELOG_200_5",
			"CHANGELOG_200_6",
			"CHANGELOG_200_7",
			"CHANGELOG_200_8",
			"CHANGELOG_200_9",
			"CHANGELOG_200_10",
		},
	},
	{
		version = "1.8.6",
		lines = {
			"CHANGELOG_186_1",
			"CHANGELOG_186_2",
		},
	},
	{
		version = "1.8.5",
		lines = {
			"CHANGELOG_185_1",
			"CHANGELOG_185_2",
			"CHANGELOG_185_3",
			"CHANGELOG_185_4",
			"CHANGELOG_185_5",
			"CHANGELOG_185_6",
		},
	},
	{
		version = "1.8.4",
		lines = {
			"CHANGELOG_184_1",
			"CHANGELOG_184_2",
			"CHANGELOG_184_3",
			"CHANGELOG_184_4",
			"CHANGELOG_184_5",
			"CHANGELOG_184_6",
			"CHANGELOG_184_7",
		},
	},
	{
		version = "1.8.3",
		lines = {
			"CHANGELOG_183_1",
			"CHANGELOG_183_2",
			"CHANGELOG_183_3",
			"CHANGELOG_183_4",
			"CHANGELOG_183_5",
			"CHANGELOG_183_6",
			"CHANGELOG_183_7",
			"CHANGELOG_183_8",
			"CHANGELOG_183_9",
			"CHANGELOG_183_10",
		},
	},
	{
		version = "1.8.2",
		lines = {
			"CHANGELOG_182_4",
			"CHANGELOG_182_1",
			"CHANGELOG_182_2",
			"CHANGELOG_182_5",
			"CHANGELOG_182_3",
		},
	},
	{
		version = "1.8.1",
		lines = {
			"CHANGELOG_181_1",
			"CHANGELOG_181_2",
			"CHANGELOG_181_3",
			"CHANGELOG_181_4",
			"CHANGELOG_181_5",
			"CHANGELOG_181_6",
		},
	},
	{
		version = "1.8.0",
		lines = {
			"CHANGELOG_180_1",
			"CHANGELOG_180_2",
			"CHANGELOG_180_3",
			"CHANGELOG_180_4",
			"CHANGELOG_180_5",
		},
	},
	{
		version = "1.7.1",
		lines = {
			"CHANGELOG_171_1",
		},
	},
	{
		version = "1.7.0",
		lines = {
			"CHANGELOG_170_1",
			"CHANGELOG_170_2",
			"CHANGELOG_170_3",
		},
	},
	{
		version = "1.6.0",
		lines = {
			"CHANGELOG_160_1",
			"CHANGELOG_160_2",
			"CHANGELOG_160_3",
		},
	},
	{
		version = "1.5.5",
		lines = {
			"CHANGELOG_155_1",
		},
	},
	{
		version = "1.5.4",
		lines = {
			"CHANGELOG_154_1",
		},
	},
	{
		version = "1.5.3",
		lines = {
			"CHANGELOG_153_1",
			"CHANGELOG_153_2",
			"CHANGELOG_153_3",
		},
	},
	{
		version = "1.5.2",
		lines = {
			"CHANGELOG_152_1",
			"CHANGELOG_152_2",
		},
	},
	{
		version = "1.5.1",
		lines = {
			"CHANGELOG_151_1",
			"CHANGELOG_151_2",
			"CHANGELOG_151_3",
			"CHANGELOG_151_4",
			"CHANGELOG_151_5",
			"CHANGELOG_151_6",
		},
	},
	{
		version = "1.5.0",
		lines = {
			"CHANGELOG_150_1",
			"CHANGELOG_150_2",
			"CHANGELOG_150_3",
			"CHANGELOG_150_4",
			"CHANGELOG_150_5",
			"CHANGELOG_150_6",
		},
	},
	{
		version = "1.4.0",
		lines = {
			"CHANGELOG_140_1",
			"CHANGELOG_140_2",
			"CHANGELOG_140_3",
			"CHANGELOG_140_4",
			"CHANGELOG_140_5",
		},
	},
	{
		version = "1.3.0",
		lines = {
			"CHANGELOG_130_1",
			"CHANGELOG_130_2",
			"CHANGELOG_130_3",
			"CHANGELOG_130_4",
			"CHANGELOG_130_5",
			"CHANGELOG_130_6",
		},
	},
	{
		version = "1.2.6",
		lines = {
			"CHANGELOG_126_1",
			"CHANGELOG_126_2",
			"CHANGELOG_126_3",
			"CHANGELOG_126_4",
			"CHANGELOG_126_5",
		},
	},
	{
		version = "1.2.5",
		lines = {
			"CHANGELOG_125_1",
			"CHANGELOG_125_2",
			"CHANGELOG_125_3",
		},
	},
	{
		version = "1.2.4",
		lines = {
			"CHANGELOG_124_1",
			"CHANGELOG_124_2",
			"CHANGELOG_124_3",
			"CHANGELOG_124_4",
		},
	},
	{
		version = "1.2.3",
		lines = {
			"CHANGELOG_123_1",
			"CHANGELOG_123_2",
			"CHANGELOG_123_3",
			"CHANGELOG_123_4",
		},
	},
	{
		version = "1.2.2",
		lines = {
			"CHANGELOG_122_1",
			"CHANGELOG_122_2",
			"CHANGELOG_122_3",
			"CHANGELOG_122_4",
			"CHANGELOG_122_5",
		},
	},
	{
		version = "1.2.1",
		lines = {
			"CHANGELOG_121_1",
			"CHANGELOG_121_2",
			"CHANGELOG_121_3",
		},
	},
	{
		version = "1.2.0",
		lines = {
			"CHANGELOG_120_1",
			"CHANGELOG_120_2",
			"CHANGELOG_120_3",
			"CHANGELOG_120_4",
		},
	},
}

local function GetAddonVersion()
	if ns.GetAddonVersion then
		return ns.GetAddonVersion()
	end
	return "0.0.0"
end

-- Gold section headers + white bullets (Blizzard-style hierarchy).
local COLOR_SECTION = "|cffffcc00"
local COLOR_BULLET = "|cffffffff"

-- 1 Dec 2026 (Rob via Sparring 01-12: "Changelog, jouw advies" -> B): the window shows only the versions that are new
-- since the one this player last saw it for (db.changelog.lastShownVersion; before that existed: lastSeenVersion).
-- Someone who plays every version reads one block, not twelve. The rest sits behind "Older versions".
-- Unknown "since" (first install, or a save from before this) = the newest version only.
local function VersionNewer(a, b)
	local pa, pb = {}, {}
	for n in tostring(a or ""):gmatch("%d+") do
		pa[#pa + 1] = tonumber(n)
	end
	for n in tostring(b or ""):gmatch("%d+") do
		pb[#pb + 1] = tonumber(n)
	end
	for i = 1, math.max(#pa, #pb) do
		local x, y = pa[i] or 0, pb[i] or 0
		if x ~= y then
			return x > y
		end
	end
	return false
end

--- How many of the newest entries are new since `since` (entries are newest first); at least 1.
local function NewCount(since)
	local n = 0
	if since then
		for i = 1, #CHANGELOG_ENTRIES do
			if VersionNewer(CHANGELOG_ENTRIES[i].version, since) then
				n = i
			else
				break
			end
		end
	end
	return math.max(1, n)
end

local showCount -- nil = all entries (the "Older versions" button)

local function BuildChangelogBodyText()
	local blocks = {}
	for i = 1, math.min(showCount or #CHANGELOG_ENTRIES, #CHANGELOG_ENTRIES) do
		local e = CHANGELOG_ENTRIES[i]
		local head = COLOR_SECTION .. ns:L("CHANGELOG_VERSION_FMT"):format(e.version) .. ":|r"
		local lines = { head }
		if e.greet then
			lines[#lines + 1] = COLOR_BULLET .. ns:L(e.greet) .. "|r"
		end
		for j = 1, #(e.lines or {}) do
			local lineKey = e.lines[j]
			local lineText = (ns.SafeL and ns:SafeL(lineKey)) or ns:L(lineKey)
			lines[#lines + 1] = COLOR_BULLET .. "- " .. lineText .. "|r"
		end
		blocks[#blocks + 1] = table.concat(lines, "\n")
	end
	return table.concat(blocks, "\n\n")
end

-- 🔴 THE FOOTER RESERVATION WAS A CONSTANT AND THE FOOTER IS NOT. Rob, 3 Sep 2026, from
-- a screenshot: the changelog body ran past the bottom edge and the last line had two
-- lines drawn on top of each other. The scroll frame reserved a hardcoded 100px --
-- "BOTTOMRIGHT, -44, 100" -- which fitted the two checkboxes exactly, and then Spec 31 B4
-- added a third element ABOVE them. At 480px wide that grey line wraps to two rows, the
-- stack needs about 120px, and the overflow is drawn straight over the changelog text.
--
-- 📌 It is the same mistake as Professions -> Overview, named in the test list the day
-- before as the thing to watch for -- and it still shipped, because the layout was only
-- ever checked with the strings that existed when the constant was written. A reserved
-- height is a promise about content nobody re-measures.
--
-- ⚠️ Measure the row, not the widget. A checkbox is a fixed 32px box, but its LABEL is a
-- wrapped font string beside it and can be taller -- and the labels are longest in exactly
-- the languages nobody here reads (deDE, nlNL). Take whichever is bigger per row.
local FOOTER_BOTTOM_PAD = 12
local FOOTER_GAP = 10

local function LayoutChangelogFooter(f)
	local scroll, cbVersion, cbNever, ask = f._scroll, f._cbVersion, f._cbNever, f._ask
	if not (scroll and cbVersion and cbNever and ask) then
		return
	end
	local function rowH(cb)
		local box = cb:GetHeight() or 0
		local label = (cb.text and cb.text:GetStringHeight()) or 0
		return math.max(box, label)
	end
	local h = FOOTER_BOTTOM_PAD
		+ rowH(cbVersion) + FOOTER_GAP
		+ rowH(cbNever) + 8
		+ (ask:GetStringHeight() or 0)
		+ FOOTER_GAP
	-- The close button shares the bottom row with the first checkbox; if it is ever the
	-- taller of the two, the reservation has to follow it instead.
	local btnH = (f._closeBtn and f._closeBtn:GetHeight()) or 0
	h = math.max(h, FOOTER_BOTTOM_PAD + btnH + FOOTER_GAP)
	f._footerH = h
	scroll:ClearAllPoints()
	scroll:SetPoint("TOPLEFT", f, "TOPLEFT", 20, -52)
	scroll:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -44, h)
end

local function LayoutChangelogScroll(f)
	local scroll = f._scroll
	local content = f._content
	local body = f._body
	if not scroll or not content or not body then
		return
	end
	local scrollW = scroll:GetWidth() or 600
	local textW = math.max(320, scrollW - 24)
	content:SetWidth(textW)
	body:SetWidth(textW - 8)
	body:SetText(BuildChangelogBodyText())
	local bodyH = body:GetStringHeight() or 1
	content:SetHeight(math.max(bodyH + 20, 40))
	if scroll.UpdateScrollChildRect then
		scroll:UpdateScrollChildRect()
	end
	if scroll.SetVerticalScroll then
		scroll:SetVerticalScroll(0)
	end
end

-- Order matters: the footer decides where the scroll frame ends, and the body wraps to
-- the scroll frame's width. Doing it the other way round measures the body against a
-- height that is about to change.
local function LayoutChangelogWindow(f)
	LayoutChangelogFooter(f)
	LayoutChangelogScroll(f)
end

local function EnsureChangelogFrame()
	if changelogFrame then
		return changelogFrame
	end

	local f = CreateFrame("Frame", "MidnightHelperChangelogFrame", UIParent, "BackdropTemplate")
	f:SetSize(680, 500)
	f:SetPoint("CENTER")
	f:SetFrameStrata("DIALOG")
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	-- Blizzard ornate dialog chrome (stone tile + gold frame).
	f:SetBackdrop({
		bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
		edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
		tile = true,
		tileSize = 32,
		edgeSize = 32,
		insets = { left = 11, right = 12, top = 12, bottom = 11 },
	})
	f:SetBackdropColor(1, 1, 1, 0.92)
	f:SetBackdropBorderColor(1, 1, 1, 1)
	f:Hide()
	f:SetClampedToScreen(true)

	local title = f:CreateFontString(nil, "OVERLAY", "QuestFont_Large")
	title:SetPoint("TOP", f, "TOP", 0, -16)
	title:SetTextColor(1, 0.82, 0)
	title:SetText(ns:L("CHANGELOG_TITLE"))
	f._title = title

	local subtitle = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	subtitle:SetPoint("TOPLEFT", f, "TOPLEFT", 24, -18)
	if RED_FONT_COLOR and RED_FONT_COLOR.GetRGB then
		subtitle:SetTextColor(RED_FONT_COLOR:GetRGB())
	else
		subtitle:SetTextColor(1, 0.1, 0.1)
	end
	subtitle:SetText(ns:L("CHANGELOG_SUBTITLE"):format(GetAddonVersion()))
	f._subtitle = subtitle

	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", f, "TOPRIGHT", -6, -6)
	close:SetScript("OnClick", function()
		f:Hide()
	end)

	-- 1 Dec 2026: "Older versions" <-> "Only what is new" (see NewCount above). Hidden when everything is already shown.
	local olderBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	olderBtn:SetHeight(22)
	olderBtn:SetPoint("TOPRIGHT", f, "TOPRIGHT", -40, -14)
	olderBtn:SetScript("OnClick", function()
		if showCount then
			f._newCount = showCount
			showCount = nil
		else
			showCount = f._newCount
		end
		f._updateOlder()
		LayoutChangelogWindow(f)
	end)
	f._olderBtn = olderBtn
	f._updateOlder = function()
		local newN = f._newCount or #CHANGELOG_ENTRIES
		olderBtn:SetText(ns:L(showCount and "CHANGELOG_OLDER" or "CHANGELOG_NEWONLY"))
		if ns.FitButtonToText then
			ns.FitButtonToText(olderBtn, 110, 200)
		else
			olderBtn:SetWidth(150)
		end
		olderBtn:SetShown(newN < #CHANGELOG_ENTRIES)
	end

	-- Footer: stacked checkboxes (NL strings wrap) + close button — generous inset for multi-line labels.
	local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", f, "TOPLEFT", 20, -52)
	scroll:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -44, 100)
	f._scroll = scroll

	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(600, 40)
	scroll:SetScrollChild(content)

	local body = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	body:SetPoint("TOPLEFT", content, "TOPLEFT", 4, -4)
	body:SetJustifyH("LEFT")
	body:SetJustifyV("TOP")
	body:SetWordWrap(true)
	body:SetSpacing(4)
	f._body = body
	f._content = content
	-- Laid out below, once the footer exists — it is what decides where this ends.

	-- Labels wrap within left column so they never draw over the bottom-right close button.
	local FOOTER_TEXT_W = 480

	local cbVersion = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
	cbVersion:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 18, 12)
	cbVersion.text:SetText(ns:L("CHANGELOG_CB_UNTIL_NEXT"))
	cbVersion.text:SetTextColor(1, 0.85, 0.2)
	cbVersion.text:SetWidth(FOOTER_TEXT_W)
	cbVersion.text:SetJustifyH("LEFT")
	f._cbVersion = cbVersion

	--- Spec 31 B4. This window opens by itself on every version change, so everyone who
	--- updates reads it -- and until now it asked for nothing. It is the largest completely
	--- unused surface in the addon.
	---
	--- 📌 Deliberately NOT "join our Discord". The moment is one where the player is looking
	--- at a list of claims we just made, so the honest ask is whether any of it is wrong for
	--- them. That also follows Spec 31 B6's finding: the strongest thing we can ask for is
	--- the information we are missing, at the point where we admit we might be missing it.
	---
	--- ⚠️ It sits ABOVE the two checkboxes, which are already a permanent off switch, so
	--- anyone who does not want to be asked has had a way to stop it since 2.4.0.
	local ask = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	ask:SetWidth(FOOTER_TEXT_W)
	ask:SetJustifyH("LEFT")
	ask:SetText(ns:L("CHANGELOG_ASK"))
	f._ask = ask

	local cbNever = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
	cbNever:SetPoint("BOTTOMLEFT", cbVersion, "TOPLEFT", 0, 10)
	ask:SetPoint("BOTTOMLEFT", cbNever, "TOPLEFT", 4, 8)
	cbNever.text:SetText(ns:L("CHANGELOG_CB_NEVER"))
	cbNever.text:SetTextColor(1, 0.25, 0.21)
	cbNever.text:SetWidth(FOOTER_TEXT_W)
	cbNever.text:SetJustifyH("LEFT")
	f._cbNever = cbNever

	local okBtn
	do
		local ok = pcall(function()
			okBtn = CreateFrame("Button", nil, f, "UIPanelGoldButtonTemplate")
		end)
		if not ok or not okBtn then
			okBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		end
	end
	okBtn:SetSize(140, 28)
	okBtn:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -18, 12)
	okBtn:SetText(ns:L("CHANGELOG_CLOSE"))
	f._closeBtn = okBtn

	-- 12 Nov 2026 (plan 1, NewChoices.lua): "Choices" — the choice window again, only when a card applies.
	local choicesBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	choicesBtn:SetHeight(28)
	choicesBtn:SetPoint("BOTTOMRIGHT", okBtn, "TOPRIGHT", 0, 6)
	choicesBtn:SetText(ns:L("NEWC_CHANGELOG_BTN"))
	ns.FitButtonToText(choicesBtn, 100, 140) -- 140 = the room right of the 480 px checkbox labels
	choicesBtn:SetScript("OnClick", function()
		f:Hide()
		if ns.NewChoicesSlash then
			ns.NewChoicesSlash("")
		end
	end)
	choicesBtn:Hide()
	f._choicesBtn = choicesBtn

	LayoutChangelogWindow(f)

	cbVersion:SetScript("OnClick", function(self)
		if self:GetChecked() then
			cbNever:SetChecked(false)
		end
	end)
	cbNever:SetScript("OnClick", function(self)
		if self:GetChecked() then
			cbVersion:SetChecked(false)
		end
	end)
	f._closeBtn:SetScript("OnClick", function()
		local db = ns.db and ns.db.changelog
		if db then
			if cbNever:GetChecked() then
				db.hideForever = true
			elseif cbVersion:GetChecked() then
				db.lastSeenVersion = GetAddonVersion()
			end
		end
		f:Hide()
	end)

	f:SetScript("OnHide", function()
		cbVersion:SetChecked(false)
		cbNever:SetChecked(false)
	end)
	f:SetScript("OnShow", function()
		LayoutChangelogWindow(f)
		local n = ns.NewChoicesCount and ns.NewChoicesCount() or 0
		choicesBtn:SetShown(n > 0)
	end)

	changelogFrame = f

	-- ESC behavior: add this frame to Blizzard's special-frame stack.
	if type(UISpecialFrames) ~= "table" then
		UISpecialFrames = {}
	end
	local found = false
	for i = 1, #UISpecialFrames do
		if UISpecialFrames[i] == "MidnightHelperChangelogFrame" then
			found = true
			break
		end
	end
	if not found then
		UISpecialFrames[#UISpecialFrames + 1] = "MidnightHelperChangelogFrame"
	end

	return f
end

function ns:ShowChangelogWindow(force)
	local db = self.db and self.db.changelog
	if not db then
		return
	end
	local version = GetAddonVersion()
	if not force then
		if db.hideForever then
			return
		end
		if db.lastSeenVersion == version then
			return
		end
	end

	-- 1 Dec 2026: only what is new since the version this player last saw the window for, then remember this one.
	local since = db.lastShownVersion or db.lastSeenVersion
	showCount = NewCount(since)
	db.lastShownVersion = version

	local f = EnsureChangelogFrame()
	f._newCount = showCount
	f._updateOlder()
	f._title:SetText(ns:L("CHANGELOG_TITLE"))
	f._subtitle:SetText(ns:L("CHANGELOG_SUBTITLE"):format(version))
	LayoutChangelogWindow(f)
	f:Show()
end

-- Dev-zelfcheck: waarschuw als de addon-versie nieuwer is dan het bovenste
-- changelog-blok (= changelog vergeten bij te werken bij een release). STIL voor
-- spelers; zet `MidnightHelperDB.changelogDevCheck = true` op een dev-install om
-- 'm te zien. Zo wordt een stale changelog (zoals 1.8.0 t/m 1.5.5) meteen gevangen.
local function DevChangelogStaleCheck()
	if not (MidnightHelperDB and MidnightHelperDB.changelogDevCheck) then
		return
	end
	local v = GetAddonVersion()
	local top = CHANGELOG_ENTRIES[1] and CHANGELOG_ENTRIES[1].version
	if top and v and v ~= "0.0.0" and top ~= v then
		print(("|cffff5555[MidnightHelper] Changelog achterloopt: addon %s, nieuwste regel %s — werk Modules/Changelog.lua + CHANGELOG_<ver>_* keys bij.|r"):format(tostring(v), tostring(top)))
	end
end

local boot = CreateFrame("Frame")
boot:RegisterEvent("PLAYER_ENTERING_WORLD")
boot:SetScript("OnEvent", function(self)
	self:UnregisterEvent("PLAYER_ENTERING_WORLD")
	DevChangelogStaleCheck()
	local function Open()
		-- Rob, 12 Nov 2026 (via sparring): "Keuzes in plaats van changelog (Recommended)". When there is something new
		-- to choose, NewChoices.lua shows its window instead; its "What else is new?" button opens this one.
		if ns and ns.NewChoicesTakeOver and ns.NewChoicesTakeOver() then
			return
		end
		if ns and ns.ShowChangelogWindow then
			ns:ShowChangelogWindow(false)
		end
	end
	-- 12 Dec 2026 (Discord, Samtat: "addons shouldn't interrupt tanking with popups"; Sparring 12-12, Rob: "Ja"): a
	-- login or /reload inside a dungeon or a fight waits until you are out (ns.WhenCalm, /mh calm).
	if ns and ns.WhenCalm then
		ns.WhenCalm("changelog", Open, "the What's new / New choices window after an update")
	else
		Open()
	end
end)
