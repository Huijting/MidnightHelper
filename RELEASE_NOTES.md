# Midnight Helper 5.12.0: a start that grows with your new character, an order panel, and the whole profession route

Found something odd, or does everything just work? Tell us: `/mh report` in game, a comment here on CurseForge, or the
feedback form on midnighthelper.com.

This version adds new files: after updating, restart the game once (a `/reload` is not enough for new files).

## Forever: How you play for a new character

- Under level 10 (or under the level your role starts), How you play begins with a block that grows with you, level by
  level: the keys you can press now, **Order now** with the key for each step, and **Next**: the next new spell, at
  which level and on which key.
- **Learn now at your trainer:** a new spell of your level that you have not learned yet, with its key. Short of money?
  It says how much you still need: kill a few enemies, loot them, and sell grey items to a vendor.
- Spells that are no real step get their own short line: Auto Shot, the up-close emergency (Raptor Strike, Frost Nova),
  "Low on health?", "Low on mana?" (the wand, Life Tap), "Several enemies?" (Thunder Clap) and "Enemy casting a
  spell?" (Earth Shock).
- Every level in How you play now says so: "from lvl 18", "at lvl 12", "(lvl 4)", "- lvl 10:".
- Raptor Strike says it needs a melee weapon in your hand.

## Forever: the order panel

- A small panel on your screen with what to press: your order with its keys, the lines for low health or mana, what you
  can learn now and what comes next. It updates as you learn and level, and stays on screen in a fight.
- Drag it where you like; Shift+scroll makes it bigger or smaller; it stays where you put it. The lock next to the cross
  keeps it in place, and clicks go through it.
- On by itself under level 10. Above that, switch it on yourself: Keys & macros → *Order panel on your screen*, or
  `/mh order`. Then it shows the order of your direction, with only the spells you know.

## Forever: the key block

- **Better spell, better key:** from Hunter's Mark (level 6) key 1 is Hunter's Mark and Auto Shot moves to Shift-Z
  (Serpent Sting and Arcane Shot start Auto Shot by themselves). Mage: Arcane Blast takes 1; a Frost mage gets
  Frostbolt on 1. Rogue: Mutilate or Hemorrhage takes 1. Shaman: Stormstrike takes 1. Midnight Helper tells you once
  when a key changes. Don't want it? Switch off *Swap keys when you learn a better spell*.
- **Druid:** your caster keys do nothing in Bear and Cat Form, so a press never pulls you out of your form (switch:
  *Druid: caster keys do nothing in Bear and Cat Form*). Swipe as a bear is on 4, Ferocious Bite as a cat on C.
- **Rogue:** Evasion, Blade Flurry and Adrenaline Rush do nothing in Stealth, so you do not break it before your opener
  (switch: *Rogue: Evasion, Blade Flurry and Adrenaline Rush do nothing in Stealth*). Death Mark works in Stealth.
- **Warrior:** Sunder Armor is on 4 in Defensive Stance.
- How you play names the key where the spell is now, also on the old key block.

## Forever: professions, reagents and ammo

- **Skill up** has the whole route to 300 for each profession (*Route to 300*): every step from your skill, when to go
  to the trainer, and one shopping list. The route starts with a bar and one line with what to do now. Enchanting now
  has a recipe from skill 1.
- **Class reagents and ammo:** Do this now tells you when you are short of a reagent for a spell you know, or of
  ammo, with the nearest seller. Find has new lists *Reagent*, *Arrow* and *Bullet* with an arrow to the seller.
- A big alert with a sound when your ammo or a reagent runs low (50 ammo, 3 reagents; you can change both). Switch:
  *Alert when ammo or reagents run out*.
- **Bags:** Do this now tells you about a bag you can put on, or one bigger than your smallest bag, with a button:
  *Put it on* or *Swap*.

## Forever: more

- **Gear:** a small gain that costs you Stamina or armor elsewhere reads "about equal" instead of "Upgrade", and the
  gear line names your role.
- **Dual Spec** advice warns that switching can change your action bars.
- **Cenarion Circle:** the tip now sends you to the quests in Silithus; Blizzard switched off the repeat turn-in.
- Lacerate is only offered when you have its talent. The reagent check knows every rank of Prayer of Fortitude, and
  every kind of ammo in your bags counts.

## Both games: one window at a time

- Opening a Midnight Helper window closes the others, so they no longer pile up on top of each other. **Back** and
  **Home** above the window take you to the one before or to the main window. Rather keep several open? Settings →
  *Keep several windows open*.

## Midnight

- **Codex → Ascendant Venomstones:** how many you get from each kind of content (raid bosses, Mythic+, Bountiful
  Coffers, Nightmare Prey).

## Fixed

- Forever: Midnight Helper's key macros are your character's own again; characters no longer overwrite each other's.

## Credits

- Includes data from "Polestar Recorder sessions" by the Polestar authors
  ([github.com/fitzforge/polestar](https://github.com/fitzforge/polestar)),
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), filtered and reduced. The Polestar authors do not
  endorse Midnight Helper.
- Includes data from [AllTheThings](https://github.com/ATTWoWAddon/AllTheThings), MIT licence (the licence text is in
  the addon).
- Quest names and quest order include data from the Spoken addon, partly from
  [Efficient Games](https://efficient.games), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), reduced.
- Uses QuestieDB's quest data if you have QuestieDB installed; none of it is included in Midnight Helper.

Have fun!
