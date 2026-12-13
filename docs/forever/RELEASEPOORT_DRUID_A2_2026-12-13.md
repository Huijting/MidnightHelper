# Releasepoort Druid, ronde A, deel 2 (zinnen 9-16) - 13 dec 2026

Wat: controle van Deel 2 (zinnen 9-16) van `RELEASEPOORT_DRUID_ZINNEN_2026-12-13.md`, WoW Forever, build 1.60.1.71346, 13 dec 2026.
Bronnen: wago.tools DB2 via `tools/gamedata.py` (CharBaseInfo, SkillLineAbility, SkillRaceClassInfo, ItemSparse, SpellName/Spell, SpellShapeshiftForm), Wowhead Forever-tooltips (spell 21849, 21850), Blizzard Class Deep Dive Druid (30 sep 2026), Forever-hotfix-draad us.forums.blizzard.com/en/wow/t/2403040, bindonforever / talentsforever, `Modules/ForeverBlock_Druid.lua`, `Modules/ForeverHowToPlay.lua`, commentaar in `Modules/ForeverWeapons.lua`.
Telling: 8 zinnen. KLOPT 2 (9, 12). FOUT 1 (11). TWIJFEL 2 (10, 13-15 samen als een zin-groep gerekend: zie onder). NIET GEDAAN: 16 en de metingen voor 13-15 (beurtgrens bereikt, geen nieuwe metingen meer).
Netto: zin 9 KLOPT, 10 TWIJFEL, 11 FOUT, 12 KLOPT, 13 TWIJFEL, 14 TWIJFEL, 15 TWIJFEL, 16 NIET GEDAAN.

## Zin 9 (r.110, Shift-E race spell) - KLOPT
- Night Elf = Shadowmeld, Tauren = War Stomp: GEMETEN (CharBaseInfo / SkillLineAbility / SkillRaceClassInfo via gamedata, tooltip; ook in `ForeverBlock_Druid.lua` r.77/111).
- Walk on Air voor Skyborne (race ids 95/96): GEMETEN (SkillRaceClassInfo / Blizzard Deep Dive). Het block-bestand heeft het sinds 26 nov 2026.

## Zin 10 (r.512, 0 Rage / Furor) - TWIJFEL
- 10 Rage uit Furor: GEMETEN (Furor rank 1 geeft 20 procent kans, bedrag 10 Rage).
- "10 Rage with all 5 points": AFGELEID (Classic-patroon 20 procent per rank; ranks 17058-17061 staan niet in de wago-tabellen en geven 404 op Wowhead, dus niet te meten).
- "you start with 0 Rage": NIET GEDAAN.
- Betere zin als het blijkt dat 5 punten 100 procent is: laat staan; anders: "... (10 Rage with all 5 points in Furor; with fewer points it is a chance)." Pas aan zodra rank 5 is gemeten.

## Zin 11 (r.568, Gift of the Wild) - FOUT (laatste zin)
- Level 50, Wild Berries: GEMETEN (Wowhead Forever-tooltip spell 21849; rank 2 = 21850, level 60, Wild Thornroot).
- "Book: Gift of the Wild" bestaat en is niet gebonden: GEMETEN (ItemSparse, build 1.60.1.71346: ID 17682, Bonding 0, RequiredLevel 50; ID 17683 = Gift of the Wild II, Bonding 0, level 60).
- "not from the trainer": NIET GEDAAN (SkillLineAbility-check niet uitgevoerd).
- "A stronger Wild Growth": FOUT, AFGELEID. Wild Growth staat al apart op level 40 (r.567). Gift of the Wild is de groepsversie van Mark of the Wild.
- Betere zin: "- 50: Gift of the Wild (**Shift-X** in a group): from a book (Book: Gift of the Wild; it is not bound, so you can also buy it on the Auction House), not from the trainer; it needs Wild Berries. It is Mark of the Wild for your whole group."

## Zin 12 (r.1166, Blizzard-bron) - KLOPT, laatste bijzin AFGELEID
- Blizzard Class Deep Dive Druid, 30 sep 2026: zegt wat de zin zegt (vorm-autoattack = DPS van het gedragen wapen, de vorm bepaalt de snelheid): GEMETEN, letterlijk gelezen.
- Forum-draad 2403040 bevat dit NIET: GEMETEN (gelezen, niet erin). De zin mag dus "Blizzard" noemen op grond van de Deep Dive, niet van de hotfix-draad.
- Regel zit niet in de clientbestanden (server rekent het uit): bindonforever "not in the files", talentsforever "untested". Dus uit de DB2-tabellen niet te meten.
- Cat 1.0 s en Bear 2.5 s aanvalssnelheid: GEMETEN (SpellShapeshiftForm).
- "Enchants and procs on the weapon work too": niet apart gecontroleerd, AFGELEID.
- "also for tanking": AFGELEID.

## Zin 13-15 (FWEAP_DIR_FORM_FMT, FWADV_TWOHAND_FMT, FDIRB_W_DRUIDFORM, "a quarter less") - TWIJFEL (niet zelf gemeten)
- Eigen metingen: NIET GEDAAN. Ik had de ItemSparse-zoekopdracht voor "Staff of the Deeproar" klaargezet, maar niet kunnen uitlezen (beurtgrens).
- Wat ik wel heb (AFGELEID, geen eigen meting): het code-commentaar in `ForeverWeapons.lua` r.308-329 noemt Ley Staff 5.34 tegen 7.14 (ilvl 10), Icicle Rod 12.5 tegen 16.9, Staff of the Deeproar 33.48 tegen 45.0. Verhoudingen: 0.748, 0.740, 0.744, dus "about a quarter less" past bij die getallen (74 procent). Het commentaar noemt ook dolken op 66 procent en zegt dat "74 Spell Power" uit de hotfix spell power is, geen 74 procent DPS.
- Ook ItemDamageTwoHand is ongeveer 1.3 keer OneHand (AFGELEID uit eerdere meting; niet opnieuw gelezen).
- Open: de vlag "caster" (ItemSparse Flags_4 bit 0x100) bij echte staven en een gewone tweehander met gelijk item level via Wowhead-tooltips. Alle drie de zinnen zeggen "some staves", dat is veilig zolang een deel van de staven 74 procent doet. "Quarter" = 25 procent minder past bij 74 procent.

## Zin 16 (FWADV_DRU_NEWTYPE) - NIET GEDAAN
- "Learn it at a weapon master first": niet gecontroleerd.
- "auto attack does the weapon's damage per second": zie zin 12 (Blizzard Deep Dive, GEMETEN).
- "A small upgrade is not worth a long trip": advies, niet meetbaar.

## Eindstand
Af: 9 (KLOPT), 12 (KLOPT), 11 (FOUT met betere zin). Open: 10 (rank 5 en 0 Rage), 11 (trainer-check), 13-15 (eigen meting), 16 (wapenmeester).
