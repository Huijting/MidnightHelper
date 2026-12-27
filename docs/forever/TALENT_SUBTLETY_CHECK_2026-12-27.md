# Subtlety talent order check (WoW Forever) - 27 Dec 2026

Subject: the reader comment on the Wowhead guide
https://www.wowhead.com/forever/guide/classes/rogue/subtlety/dps-leveling-tips (warstry), and whether the two
placements of Efficient Strikes (ES) and Remorseless Attacks (RA) are legal.

Labels: **MEASURED** = seen in a named source. **SECOND-HAND** = only seen in a search engine's summary of the page, not
on the page itself. **DERIVED** = reasoned.

Not read: `TALENT_ORDER_A2_ROGUE_SHAMAN_2026-12-27.md` (my instructions forbid reading under `docs/`). I checked the raw
page extract it was made from and the order as typed into the helper script. Those two match each other. Whether the
A2 document itself matches them was not checked.

## Short answers

1. The comment very probably exists (SECOND-HAND, never read on the page). Reported writer: bolamigo. The guide's author
   reportedly answered that he would correct it. The version of 24 Dec 2026 has ES at 10-11 and RA at 12-13 in both its
   text and its list, so the mismatch is not in the version we transcribed.
2. Levels 10-20 as transcribed are legal, and so is the whole order to 60. No rule in the data forces another placement.
3. The simple shift is NOT legal: Deflection at 49-51 comes too early. The same end build with RA at 52-53 and ES at 55-56
   IS legal if two points of Lightning Reflexes move ahead of Deflection.

## 1. The comment and the guide

### What could and could not be read (all tried 27 Dec 2026)

- WebFetch of the guide: page header only (warstry, updated 2026/12/24, patch 1.60.1). No table, embed or comments.
- WebFetch of the Subtlety guide index: no guide list, no dates.
- Exa: HTTP 402, no credits.
- WebSearch extended: several summaries of the page describe the comment. These are a model's summaries, not page text.

### The comment (SECOND-HAND)

| Item | Reported | How often seen |
|---|---|---|
| Exists, says the text puts ES and RA first while the embedded build has RA at 52-53 and ES at 55-56 | yes | five summaries; in four of them my query held no level numbers. A sixth reports the mismatch without levels |
| Writer | bolamigo, shown as a sticky comment | first in a summary whose query did not hold the name |
| Asks whether the points should move to the start of the order, or the text should be edited | yes | two summaries |
| Author's answer: "The latter and I will correct this" | yes | two summaries on their own; a third when my query already held these words (may be an echo). One other summary found no reply by him |
| Author also: people do not like to respec while leveling, so he will edit the initial talent order to need no respecs | yes | ONE summary only; a later search that named it did not find it |
| Author also: may add tabs with ideal talents per level | yes | ONE summary only |
| Age | "5 days ago" | ONE summary only; no calendar date |

The exact full wording was not obtained. All summaries come from the same search tool, so they are not fully independent.

### What the guide itself says

Source: the page extract saved on 27 Dec 2026, 19:11 (`a2rs_pages/wh_sub.txt` in the session scratchpad). It is a partial
extract, with gaps marked "...".

- MEASURED: "Published: 2026-12-24", "Updated: 2026/12/24".
- MEASURED: "Your first 4 talent points should always be placed into Efficient Strikes and Remorseless Attacks."
- MEASURED: the block "Rogue 7/ 13/ 31", then "Talent Order", then every level 10-60: ES 10-11, RA 12-13, Opportunity 14-18,
  Dirty Deeds 19-20, and so on.
- DERIVED: that list is probably the embedded build's own order (it follows the build's point split and has the
  "level / talent / rank" form; the Wowhead Elemental extract has the same "Talent Order" block). The embed itself was
  not seen.

### Was it fixed after the comment?

- DERIVED, weak: "5 days ago" on a page read no later than 27 Dec puts the comment on about 22 Dec or earlier, so before the
  24 Dec version. That rests on one summary.
- DERIVED: if so, the build order was changed to match the text. No changelog was seen that confirms this.
- **Open contradiction.** If the choices were in the reported order, "the latter" means: the TEXT was wrong and the late
  placement was intended. The 24 Dec version shows the opposite: the text still says ES and RA first, and the list agrees.
  Either he changed his mind (the respec remark would fit) or the correction is not finished. This cannot be settled
  without opening the page.

## 2. Is the transcribed order legal? Yes

Source: Blizzard DB2 tables, Forever build 1.60.1.71619, Rogue trait tree 1111, via `tools/gamedata.py`.

### The rules in the data

- MEASURED: row gates per tab are 5, 10, 15, 20, 25 and 30 points for rows 2 to 7 (TraitCond).
- MEASURED: for all 18 gates, the condition names a group with nodes of ONE tab only. For rows 2-6 that is every node above
  the row in that tab; for row 7 it is the whole tab.
- MEASURED: the gate text is "Spend %d more points in %s Talents" (SharedString 911, plural code simplified here).
- DERIVED from those two: points must be spent in the same tab, and for rows 2-6 in the rows above. Not tested in the game.
- MEASURED: one point costs 1, and the total is 51. DERIVED: levels 10-60, one point per level.
- MEASURED: no row 1 talent in the tree has a gate or a prerequisite.
- DERIVED: a prerequisite must be at maximum rank. This strict reading does not change any result below.

### Levels 10-20

| Level | Talent | Max rank (MEASURED) | Tab, row | Needs | Has | Result |
|---|---|---|---|---|---|---|
| 10-11 | Efficient Strikes 1-2 | 2 | Combat 1 | nothing | - | legal |
| 12-13 | Remorseless Attacks 1-2 | 2 | Assassination 1 | nothing | - | legal |
| 14-18 | Opportunity 1-5 | 5 | Subtlety 1 | nothing | - | legal |
| 19-20 | Dirty Deeds 1-2 | 2 | Subtlety 2 | 5 in Subtlety row 1 | 5 | legal, exactly enough |

- The full order 10-60 is legal too, split 7/13/31, also when gates are counted over the whole tab or the whole tree.
- DERIVED: ES and RA do not count toward any Subtlety gate, so placing them first delays every Subtlety talent by 4 levels.
- With everything else in the guide's order, the latest legal places are ES at 51-52 (Deflection needs it) and RA at 59-60.

## 3. Is the alternative legal?

The reported comment gives only the four levels. Everything else below is my assumption: same end build, other talents in
the guide's order.

### 3a. Simple shift: ILLEGAL

10-14 Opportunity, 15-16 Dirty Deeds, 17-19 Camouflage, 20-22 Serrated Blades, 23 Premeditation, 24 Initiative,
25 Ghostly Strike, 26-27 Initiative, 28-29 Elusiveness, 30 Hemorrhage, 31 Preparation, 32-33 Dirty Tricks,
34 Quick Getaway, 35-39 Boot Knife, 40 Death Mark, 41-43 Coup de Grace, 44-48 Malice, **49-51 Deflection**,
52-53 RA, 54 Lightning Reflexes, 55-56 ES, 57 Lightning Reflexes, 58 Riposte, 59-60 Endurance.

- Levels 10-48 are legal at every step.
- Levels 49, 50 and 51 are illegal: Deflection (Combat row 2) needs 5 points in Combat row 1 and only the 3 of Coup de Grace
  are there. Counted over the whole tab, 49 and 50 are still illegal.

### 3b. Small rearrangement: LEGAL

Levels 10-48 as in 3a, then: **49-50 Lightning Reflexes, 51 Deflection, 52-53 RA, 54 Deflection, 55-56 ES, 57 Deflection,
58 Riposte, 59-60 Endurance.**

- All 1680 arrangements of the eight other points in 49-60 were tested. Exactly 3 are legal: this one and the two where
  Riposte is at 59 or at 60.
- Other legal orders may exist if levels 10-48 change as well. Not searched.
- So the levels in the comment are possible in the game. The old embed's real order remains unknown.

## Controls for the checker (all wrong on purpose, all caught)

| Wrong order | Result |
|---|---|
| Dirty Deeds at 18, before the 5th Opportunity | illegal: needs 5, has 4 |
| Hemorrhage swapped with the first Serrated Blades | illegal: gate and prerequisite |
| Third rank of Efficient Strikes | illegal: maximum is 2 |
| Dirty Deeds at 15 after 5 points in other tabs only | illegal: needs 5, has 0 |
| Death Mark swapped with Preparation | illegal |

The first and fourth are the ones that depend on "same tab": counted over the whole tree they would pass their gate.

## Doubts

- The gate rule is read from data and interface text, not tried in the live game. A quick test: put 5 points outside
  Subtlety and see whether Subtlety row 2 opens.
- No dated source that I could read says which placement is better, so this file gives no opinion. The author's reported
  answer may point to the late placement.
- What would settle question 1: open the page in a browser and read the comment, the reply, their dates and the embed.
  Until then the comment should not be quoted as fact.

Scripts (session scratchpad, not in the repo): `subt_dump.py` (tree dump), `subt_check.py` (legality checker and controls).
