# Rogue: derde check (12 dec 2026)

Beslissende derde check op drie twijfels. Alleen gelezen, niets veranderd.
Forever-build van de DB2-metingen: 1.60.1.71346 (via `tools/gamedata.py`, voordeur `_probe.py`).
Bij elke run heb ik gecontroleerd dat de regel `job:` van mij was.

## Uitkomst in het kort

| Punt | Uitkomst |
|---|---|
| 1. Crippling Poison ontbreekt in FWIW_POISONS_B | BEVESTIGD |
| 2. Blind en Preparation noemen geen poeder | BEVESTIGD |
| 3. Aggression in Combat (ForeverTalentNext r.347) | VERWORPEN |

---

## Punt 1: Crippling Poison in FWIW_POISONS_B — BEVESTIGD

**Wat er staat (GEMETEN, `Locales/enUS.lua` r.6720):**
de tekst noemt Instant, Deadly, Mind-numbing en Wound. Crippling Poison staat er niet in.
De zoekwoorden (FWIW_POISONS_K, r.6721) missen ook "crippling poison".

**Metingen:**
- GEMETEN (DB2 SpellName, Forever, 12 dec): 3408, 3409 en 3420 heten "Crippling Poison". 3421 = "Crippling Poison II".
- GEMETEN (DB2 SpellEffect): 3409 = aura 33 (vertraging), waarde -50. Dus 50% trager lopen.
- GEMETEN (DB2 SpellEffect): 3408 = wapen-enchant, 1800 s (30 minuten), enchant 22.
- GEMETEN (DB2 SpellItemEnchantment 22): duur 1800, proc-kans 30, proc-spell 3409, **Charges 0**.
  Ter controle in dezelfde tabel: enchant 323 (Instant) = Charges 60, kans 20. Dat klopt met de tekst.
- GEMETEN (Wowhead Forever-tooltip item 3775, 12 dec): "Requires Level 20 … lasts for 30 minutes.
  Each strike has a 30% chance of poisoning the enemy, slowing their movement speed by 50% for 12 sec."
  In de tooltip staan geen charges. Bij Instant Poison (6947) staan wel "60 charges".
- GEMETEN (`Modules/ForeverTrainerData.lua` r.902): Crippling Poison id 3420 op level 20.
- AFGELEID: Crippling Poison heeft geen charge-grens (Charges 0 en geen charges in de tooltip).
  Dit is niet hard bewezen. Zet het dus NIET als feit in de tekst.

**Waarom het een gat is (AFGELEID):** de tekst noemt alle andere gifsoorten met level en cijfers.
Crippling Poison is het gif van level 20, het eerste dat je krijgt. Het ontbreekt dus echt.

**Nieuwe zin (invoegen na de Deadly-zin, vóór "Mind-numbing Poison (24)"):**

> Crippling Poison (20) makes the enemy move 50% slower for 12 seconds (30% chance).

Daarmee wordt FWIW_POISONS_B:

> Rogues learn Poisons with a class quest from level 20 (Alliance: Klaven's Tower, in Westfall; Horde: Hinott's Assistance). You make them yourself, with their own skill Poisons and ingredients from poison vendors. A poison on your weapon lasts 30 minutes and has charges, and each hit has a chance to work: Instant Poison 20% with 60 charges, Deadly Poison 30% with 90 charges (it stacks 5 times). Crippling Poison (20) makes the enemy move 50% slower for 12 seconds (30% chance). Mind-numbing Poison (24) makes the enemy cast 40% slower for 10 seconds (20% chance, 75 charges), and Wound Poison (32) lowers the healing the enemy gets (30% chance, 90 charges, stacks 5 times); both are mostly for PvP. One poison per weapon. New in Forever: more charges than in Classic, and a poison can be on the same weapon as a Sharpening Stone.

**Bijzaak:** voeg "crippling poison" toe aan FWIW_POISONS_K.

**Kanttekening (AFGELEID):** de zin "A poison on your weapon lasts 30 minutes and has charges" klopt
waarschijnlijk niet voor Crippling (Charges 0). Daarom geef ik bij Crippling bewust geen charges.
Herschrijf die zin pas als iemand in het spel ziet dat Crippling geen charges toont.

---

## Punt 2: poeder bij Blind en Preparation — BEVESTIGD

**Wat er staat (GEMETEN, `Locales/enUS.lua`):**
- r.6103 FMAC_C_ROGUE_BLIND: "Blinds the enemy under your mouse, else your focus, else your target, without changing target." Geen poeder.
- r.6014 FMAC_S_ROGUE_PREPARATION: "Emergency: Evasion (Shift: Vanish) and Sprint, then Preparation resets them, all in one press." Geen poeder.

**Metingen:**
- GEMETEN (DB2 SpellReagents, Forever, 12 dec):
  - 2094 (Blind) → reagens 5530, 1 stuk.
  - 1856 en 1857 (Vanish rang 1 en 2) → reagens 5140, 1 stuk.
  - Positieve controle in dezelfde run: 1725 (Distract) en 2983 (Sprint) gaven geen rij. Lege rij betekent hier dus echt "geen reagens".
- GEMETEN (DB2 ItemSparse): 5140 = Flash Powder (BuyPrice 25). 5530 = Blinding Powder (BuyPrice 500).
- GEMETEN (`Modules/ForeverMacros.lua` r.413-414): de Blind-macro cast 2094.
- GEMETEN (`Modules/ForeverMacros.lua` r.678-679): de Preparation-macro cast met Shift 1856 (Vanish).
- GEMETEN: andere macroteksten noemen hun reagens wel:
  - r.6165 ROGUE_VANISH: "Vanish costs a Flash Powder."
  - r.6150 MAGE_INTELLECT: "needs Arcane Powder".
  - r.6151 en r.6152 PRIEST: Holy Candle / Sacred Candle.
  - r.6153 en r.6154 WARLOCK: "costs a Soul Shard".

**Nieuwe zinnen (zelfde stijl als ROGUE_VANISH):**

> FMAC_C_ROGUE_BLIND = "Blinds the enemy under your mouse, else your focus, else your target, without changing target. Blind costs a Blinding Powder."

> FMAC_S_ROGUE_PREPARATION = "Emergency: Evasion (Shift: Vanish) and Sprint, then Preparation resets them, all in one press. Vanish costs a Flash Powder."

**Kanttekening (GEMETEN in r.6655 FWIW_REAGENTS_B):** met het Legacy-perk Reagent Economy heb je geen reagens nodig.
De bestaande Vanish-tekst noemt dat ook niet. De nieuwe zinnen volgen die lijn.

---

## Punt 3: Aggression in Combat — VERWORPEN

**Wat er staat (GEMETEN, `Modules/ForeverTalentNext.lua` r.329-362):**
Combat-volgorde uit "Mobalytics, Rogue levelling guide by Djexde (12 Nov 2026)".
Aggression 3/3 (`S(105730, 18427, "Aggression", 3)`, r.347) komt na Weapon Expertise 2.
Dat zijn talentpunten 20-22, dus level 29-31.

**Wat er veranderde:**
- GEMETEN (Kaivax, forum 2438971, 4 dec 2026): "Aggression now increases Eviscerate and Sinister Strike damage by 10/20/30% (was 5/10/15%)."
- GEMETEN (Blizzard "WoW: Forever Hotfixes", forum 2403040 #20 en blizzard.com news 24315281): live gegaan op 7 december 2026.
- GEMETEN (wowforever.news/changes/rogue.html, bijgewerkt 11 dec): in build 1.60.1.71346 staat 30%.
  De verhuizing naar een andere rij en de rework kwamen al met de beta-notities van 3 nov.

**Wat dat betekent (AFGELEID):** de hotfix verandert alleen het percentage.
Het aantal rangen (3) en de plek in de boom blijven gelijk. Een sterker talent maakt de volgorde niet fout.

**Controle met de huidige gidsen (GEMETEN, Mobalytics via Exa, 12 dec):**
- Djexde, "Rogue Leveling Guide", bijgewerkt 4 dec 2026: Aggression op level 29, 30 en 31.
  Daarvoor en daarna exact dezelfde volgorde als in MH.
- Rogue's Diary, "Complete Combat Leveling 1-60", bijgewerkt **9 dec 2026** (na de hotfix): Aggression ook op level 29, 30 en 31.
- Ter info: foreverbase (5 nov, vóór de hotfix) neemt Aggression later (level 38, 39 en 41). Dat is een andere build.

**Conclusie:** er is geen concreet probleem. Twee gidsen, één van ná de hotfix, zetten Aggression op precies dezelfde plek als MH.
Niets aanpassen.

**Open meting (geen bewijs, alleen ter info):** DB2 SpellEffect 18427 = aura 108, waarde 2. Voor 18428 en 18429 kwam geen rij terug.
Die waarde past niet bij 10/20/30%. Waarschijnlijk gebruikt de Forever-trait een andere spell, of rekent hij anders.
Niet uitgezocht. Dit raakt de volgorde niet. De rij-eis van node 105730 heb ik niet gemeten.

---

## Bronnen

- DB2 via `tools/gamedata.py`, `--game forever`, build 1.60.1.71346, gemeten 12 dec 2026:
  SpellName, SpellEffect, SpellItemEnchantment, SpellReagents, ItemSparse.
- Wowhead Forever-tooltips (gamedata `item`): 3775 Crippling Poison, 6947 Instant Poison. 12 dec 2026.
- Kaivax, Blizzard-forum topic 2438971, 4 dec 2026.
- Blizzard "WoW: Forever Hotfixes", forum topic 2403040 (#20) en blizzard.com news 24315281, hotfix 7 dec 2026.
- wowforever.news/changes/rogue.html, bijgewerkt 11 dec 2026.
- mobalytics.gg/wow-forever/classes/rogue-leveling-guide (Djexde, 4 dec 2026).
- mobalytics.gg/wow-forever/classes/combat-rogue-leveling-guide (Rogue's Diary, 9 dec 2026).
- foreverbase.org/en/classes/rogue-leveling/ (5 nov 2026).
