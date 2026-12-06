# Midnight Helper 5.18.1

An update for WoW Forever, plus a fix for everyone. WoW Forever: restart the game after updating (a `/reload` is not enough). Midnight: a `/reload` is enough.

## WoW Forever

- **Flight timer.** During a flight, a small panel counts down to the landing, with a bar that empties. On a route you have not flown yet it shows an estimate (~); after one flight it knows the real time. A `/reload` in the air does not reset it, and you can drag the panel where you like. If you use FlightGames, Midnight Helper leaves the timer to FlightGames. Switch: "Flight timer and flight times" in Quiet helpers.
- **Flight times on the flight map.** Hover a flight point: the tooltip shows the flight time ("about" while it is still an estimate).
- **Time for a new zone.** When your zone gets too low for your level, "Do this now" names the next zone with its levels. The "Next zone" button sets the arrow there. It stays quiet while a quest guide (Polestar, Zygor) runs.
- **Better gear advice for Shaman and Paladin.** Agility, Stamina and Armor now count a little, so an item with slightly less Strength but more of the rest can be an upgrade. Protection Paladins weigh Armor more. Hunters: when two items have the same Agility, more Stamina wins.
- **Spell tooltips in How you play.** Hover a spell name to see the game's own tooltip; shift-click puts it in chat.
- **Rare window.** The Target button no longer gives an error. When the rare is too far away to target, it says "Target: come closer".
- **Hearthstone on your own map.** The route arrow can now suggest your Hearthstone when it is ready and walking would take more than 3 minutes longer.

## For everyone

- **No more error in a fight** when you hover a spell in Blizzard's damage meter. Midnight Helper's other tooltip lines got the same check. Thanks to Samtat for reporting this on our Discord!
