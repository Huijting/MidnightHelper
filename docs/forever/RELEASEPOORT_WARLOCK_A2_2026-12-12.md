# Releasepoort Warlock, ronde A, deel 2 (punten 7-14), 12 dec 2026

Telling: FOUT 0, TWIJFEL 4 (punten 8, 12, 13, 14)

Build: WoW Forever 1.60.1.71346. Bronnen: wago DB2 (SpellName, SpellCooldowns, TraitDefinition, TraitNodeEntry,
TraitNodeXTraitNodeEntry, TraitNodeGroupXTraitNode, TraitNodeGroupXTraitCond, TraitCond, ItemSparse) en Wowhead
Forever-tooltips (gamedata, 12 dec 2026). Code gelezen: ForeverMacros.lua, ForeverBlock_Warlock.lua, enUS.lua.
Ik heb niets in de code veranderd. Op last van de coordinator gestopt na ongeveer 30 metingen: wat niet gemeten is, staat erbij.

## Spell-id's en namen (GEMETEN, SpellName, Forever)
18788 Demonic Sacrifice, 425464 Demonic Pact, 688 Summon Imp, 697 Summon Voidwalker, 712 Summon Succubus,
691 Summon Felhunter, 7812 Sacrifice, 1120 Drain Soul, 172 Corruption, 348 Immolate, 689 Drain Life,
1316697 Wrack, 18708 Fel Domination, 693 Create Soulstone. Alle kloppen met de tekst en de macro.
20746 en 20750 zijn GEEN spells (20746 heet als spell "Summon Karang's Banner Aura"). Het zijn ITEM-id's:
ItemSparse 20746 = Lesser Wizard Oil, 20750 = Wizard Oil. FWADV_WLK_7 gebruikt ze als `<I:...>`, dus dat is goed.
Niet gemeten: 710 (Banish), 5782 (Fear), 19244, 6358, 2947, 6366, 2362, 1454, Eureka.

## Punt 7: FMAC_S_WARLOCK_DEMONSAC en WarlockDemonSacTpl: KLOPT
- "2-hour buff": GEMETEN, tooltip 18788: effect "lasts 2 hrs", "canceled if any Demon is summoned".
- "Pick a different demon ... or the buff is gone": GEMETEN, tooltip 425464 Demonic Pact: effect niet meer
  geannuleerd door een ANDERE demon; dezelfde demon terugroepen annuleert hem nog wel.
- "Imp; Shift = Voidwalker, Ctrl = Succubus, Alt = Felhunter (same keys as Summon)": GEMETEN in de code. De
  Summon-macro (r.507) heeft dezelfde volgorde: `[mod:shift] 697; [mod:ctrl] 712; [mod:alt] 691; 688`. De Sac-macro (r.404) ook.
- Macro zonder Demonic Pact geeft geen macro (`KnownSpell(425464)`, r.399): GEMETEN in de code.
- "from level 40": AFGELEID uit GEMETEN data. Demonic Pact = TraitDefinition 135421 -> NodeEntry 130620 -> Node 105890
  -> groep 11630 -> TraitCond 43503: SpentAmountRequired 30 (currency 3820, tree 1116). 30 + 10 = 40.
  AFGELEID: dat die 30 punten "in de hele Demonology-boom" tellen (groep 11636 bevat beide nodes, maar ik heb niet
  alle leden van de groep geteld). Meting ligt op 30, dus 40 klopt met de regel van Rob.
  Controle op dezelfde manier: Demonic Sacrifice (node 105900) heeft TraitCond 43507 = 10 punten, dus level 20;
  de code zegt `level = 20` (r.810). Klopt.
- Sacrifice en Summon in een druk: AFGELEID dat het werkt. Er is GEEN SpellCooldowns-rij voor 18788 (de rijen voor
  688/697/691/712 hebben wel StartRecoveryTime 1500), dus waarschijnlijk geen GCD op Demonic Sacrifice. Niet in het spel geprobeerd.
- Let op (geen fout): zonder modifier roept de macro een Imp. Heb je al een Imp uit, dan is de buff weg. De tekst
  waarschuwt hier al voor ("Pick a different demon").

## Punt 8: FMAC_C_WARLOCK_FEAR: TWIJFEL (klein)
- Code (r.499): `/petfollow [nomod,@mouseover,noexists]` en `/cast [mod:ctrl,@mouseover,harm,nodead][mod:ctrl] {710};
  [@mouseover,harm,nodead][] {5782}`. GEMETEN in de code: dit doet wat de tekst zegt (mouseover-vijand, anders target;
  demon komt eerst terug alleen als er geen mouseover is; Ctrl = Banish, dan komt de demon niet terug).
- TWIJFEL: `noexists` kijkt alleen of er een mouseover IS, niet of het een vijand is. Staat je muis op een
  vriend of een dode, dan gaat Fear naar je target, maar de demon komt niet terug. Dat is AFGELEID, niet getest.
  Ook niet gemeten: dat 710 Banish is en 5782 Fear.

## Punt 9: FMAC_C_WARLOCK_DEMONBUTTON: KLOPT
- GEMETEN, tooltip 7812 Sacrifice: "Sacrifices the Voidwalker, giving its owner a shield that will absorb 319 damage for 30 sec".
- GEMETEN, tooltip 697: Summon Voidwalker heeft Reagents: Soul Shard. Dus "a new one costs a Soul Shard" klopt.
- De macro (r.503) drukt 19244, 6358, 7812, 2947 achter elkaar; met een Voidwalker uit werkt alleen 7812. AFGELEID uit de code.

## Punt 10: FMAC_C_WARLOCK_SUMMON: KLOPT
- Code r.507: `/cast [combat] {18708}` voor de summon. Klopt met "In combat it uses Fel Domination too".
- "a talent, from level 25": GEMETEN, Fel Domination TraitDefinition 135426 -> Entry 130625 -> Node 105895 -> groep 11633
  -> TraitCond 43506: SpentAmountRequired 15. 15 + 10 = 25 (zelfde afleiding als punt 7).

## Punt 11: FHOWTO_EARLY_SHARD_FMT: KLOPT
- GEMETEN, tooltip 1120 Drain Soul: "Non-trivial targets killed by Drain Soul will always grant you a Soul shard."
  Dus "a kill with it always gives one" klopt. "not from grey, too-easy enemies" is AFGELEID uit "Non-trivial"
  (niet gemeten wat precies "trivial" is in Forever; grijs is de gangbare lezing).
- Ook GEMETEN: Drain Soul is een 15 sec channel. "As the last hit" = de kill moet door de Drain Soul komen: klopt met de tekst.

## Punt 12: ForeverBlock_Warlock.lua SHIFT-Q why: TWIJFEL (niet door mij gemeten)
- Code r.127: `base = "Amplify Curse", why = "second cooldown: next Curse of Weakness or Bane of Agony 50% stronger,
  Curse of Exhaustion 20% (talent)"`. GEMETEN in de code.
- Het doc zegt zelf dat 18288 Amplify Curse (50%/20%, 30 s) door de bouwchat op 12 dec is gemeten. Ik heb 18288
  NIET opnieuw gemeten, dus ik kan het niet bevestigen. Ook niet gemeten: of Amplify Curse een talent is en op welk level.

## Punt 13: FWADV_WLK_7: TWIJFEL
- GEMETEN, ItemSparse: Lesser Wizard Oil (20746) RequiredLevel 30; Wizard Oil (20750) RequiredLevel 40. Klopt met "from level 30 / 40".
- Niet gemeten: Create Firestone 6366 level 28 en Create Spellstone 2362 level 36 (ik heb de ids en levels niet opgezocht).
- TWIJFEL "a wizard oil works on top": niet gemeten. AFGELEID uit hoe Classic werkt: een wapen heeft een
  tijdelijke-enchantslot, en een nieuwe olie of steen vervangt de vorige. Dan werkt "on top" niet op HETZELFDE wapen.
  Dat geldt dan alleen voor een tweede wapen in de andere hand. Advies: zoek een bron of laat Rob het in het spel testen
  (steen op, dan olie op: blijven beide?). Zo niet, herschrijf de zin.

## Punt 14: FRACE_GNO_C_WLK: TWIJFEL (niet gemeten)
- De spell-id's kloppen met de namen (172 Corruption, 348 Immolate, 689 Drain Life, 1120 Drain Soul, 1316697 Wrack): GEMETEN.
- NIET gemeten: de bewering dat Eureka niets doet voor pure DoT's en dat Immolate een lagere kost en grotere eerste
  klap krijgt, maar niet in de brandtik; en dat Drain Life, Drain Soul en Wrack op elke tik het volle bonus krijgen.
  Het doc zegt zelf: "Eureka/Immolate: TESTLIJST" en "FRACE_GNO_2 misschien te stellig". Nog open. Eureka's spell-id is niet opgezocht.

## Samenvatting
- KLOPT: 7, 9, 10, 11.
- TWIJFEL: 8 (muis op vriend), 12 (niet opnieuw gemeten), 13 (oil "on top" en stenenlevels niet gemeten), 14 (Eureka niet gemeten).
- FOUT: geen.
- Niet gedaan door tijdgebrek: Eureka-meting, Firestone/Spellstone, Amplify Curse, 710/5782, wapen-enchantslot.
