# Releasepoort Shaman — de nieuwe zinnen en code (12 dec 2026)

Bron van elke wijziging: `SHAMAN_CONTROLERONDE_{A,B}{1,2,3}_2026-12-12.md`, `SHAMAN_DERDE_CHECK_2026-12-12.md` (deel 1) en
`SHAMAN_DERDE_CHECK_DEEL2_2026-12-12.md`. Tellingen controleronde: A1 0F/8T, B1 2F/6T, A2 0F/2T, B2 0F/5T, A3 0F/2T, B3 0F/2T.

## Deel 1 — teksten (Engels; alle talen gelijk)

`Modules/ForeverHowToPlay.lua` (SHAMAN class-blok r.379-428, rol-blok r.920-989):
1. Stoneskin (class-blok): "- **Z** = Stoneskin Totem (4, from a quest): you and your group take less Physical damage,
   such as melee hits. **Melee** = fighting up close." (derde check deel 1 punt 4: buff 8072 aura 14 school Physical,
   party-aura)
2. Ghost Wolf (Beginner mistakes, class-blok): "- Casting in Ghost Wolf. Your spells do not work in wolf form, and getting
   back in is another 3-second cast. Cast before you shift, or once you have stopped." (deel 1 punt 6: vlag "Cannot be used
   while shapeshifted"; wat er precies gebeurt is ONBESLIST, daarom een zin die beide gevallen dekt)
3. Elemental "- 50:": Earth Shock eruit (B1 FOUT 1; Earth Shock-rangen 48 en 60, ForeverTrainerData GEMETEN).
4. Enhancement "- 50:": Earth Shock eruit (B1 FOUT 2).
5. Restoration, eerste alinea: "A Shaman can remove Poison and Disease from friends, but no curses and no magic (Purge only
   takes magic off an enemy)." (A1 T7 + B1 Td, deel 1 punt 3)

`Locales/enUS.lua` macroteksten:
6. FMAC_S_SHAMAN_RIPTIDE: "Riptide on the friend under your mouse, else your target, else you; while it lasts, your Chain
   Heal on them heals more." (A2 T1 + B2 T3: 408521 effect 2 = +25% Chain Heal op dat doel zolang Riptide loopt)
7. FMAC_C_SHAMAN_FIRENOVA: "Fire Nova around your Fire totem; Shift = drop a Searing Totem, then press again without
   Shift." (A2 T2; macro `[mod:shift] {3599}; {408341}` zelf GEMETEN)
8. FMAC_S_SHAMAN_EARTHBIND en FMAC_S_SHAMAN_SHOCKSWING: "+ (all shocks share one 6-second cooldown)" (B2 T1; Category
   19, 6000 ms, A2 en B2 GEMETEN)

## Deel 2 — code

9. `Modules/ForeverMainStats.lua` SHAMAN class-rij en BY_TREE.SHAMAN[2] (Enhancement): `main = { "STRENGTH" }`,
   `later = { talent = "Mental Dexterity", main = { "STRENGTH", "INTELLECT" } }` (was Strength > Intellect vanaf level 1;
   A3 T2 + B3 opmerking, deel 2 punt 4: 8 bronnen, Mental Dexterity 415140 tier 2 = level 15).
10. `Modules/ForeverDoNow.lua` StatSentence (~r.313): leest nu ook `later` (als het talent bekend is), net als de tooltip
    en de quest-hint (ForeverQuestHint MainFor). Raakt Shaman (Enhancement), Ret Paladin (vanaf 35 "the same") en Hunter
    (Careful Aim).
11. `Modules/ForeverTalentNext.lua` r.45: commentaar "Stormstrike open" → SETTLED (alleen commentaar).

## Uitslag releasepoort

`RELEASEPOORT_SHAMAN_{A,B}{1,2}_2026-12-12.md`: A1 0F/2T, B1 0F/4T, A2 0F/3T, B2 0F/3T — **0 FOUT in alle 4, poort dicht**.
Daarna nog gebouwd:
- Ghost Wolf-zin (A1 + B1): "Your spells cannot be cast in wolf form: leave it first. Getting back in is another 3-second
  cast (instant with the Improved Ghost Wolf talent), so cast before you shift." (16262 haalt 3000 ms af, B1 GEMETEN)
- Stoneskin "near the totem" (B1: party-aura 30 yd); "- 50:" → "stronger ranks of your spells, for example …" (A1 + B1:
  lijst leek compleet, is het niet).
- `later` (A2 T1/T3, B2 T1/T2): `ns.ForeverLaterKnown(later)` in ForeverMainStats.lua: op naam (ForeverKnownSpell) én op
  `talentId` (IsSpellKnown/IsPlayerSpell, zonder spellboek-eis: een passief talent staat er misschien niet in). Alle 5
  `later`-rijen hebben `talentId`. De drie ids staan NIET in FOREVER_SPELL_IDS (A2 T2: dat voedt de "Not learned yet"-
  regel). QuestHint MainFor en DoNow StatSentence gebruiken het; `/mh donow check` print "later: … ON/off, reden".
Niet gebouwd: Reverberation maakt de shock-cooldown iets korter (B1, één helper, rangen niet gemeten); `later` gaat al aan
bij rang 1 (B2 T3, oud gedrag).

## Niet gebouwd (bewust)

- Windfury "Since 12 Nov" blijft (al eerder uitgezocht: Kaivax-forumpost, live 12 nov; NEXT_SESSION_ARCHIVE r.1301).
- Calls kosten mana van alle totems, swing timer-reset, Flametongue Totem vs Windfury Totem, slijpsteen + imbue, geen Dual
  Wield, Stormstrike 25, Searing Totem uit een quest: KLOPT (derde check).
- Perk "up to 5 levels sooner": zin staat in alle classes, eerder door de poort.
- Elemental heeft geen talentvolgorde (B3 T2): een gat, keuze voor Rob.
- B2 T2 (Bolt-macro breekt cast af als Chain Lightning op cooldown staat) en B2 T4 (cooldown-macro's geven een gewone cast
  als de cooldown loopt): een macro kan dat niet oplossen; tekst niet aangepast.
