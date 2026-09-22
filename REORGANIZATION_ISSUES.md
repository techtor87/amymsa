# Swim Meet Folder Reorganization — Issues Log

This documents everything found while reorganizing `Results/S2004-2005` through
`Results/S2026-2027` into per-meet subfolders (`YYYY-MM-DD_Location_Name/`).
Every item below is a **pre-existing** site issue — content that was already
broken, mismatched, or incomplete before this reorganization. Nothing here was
introduced by the file moves; the moves and link rewrites were verified
afterward by resolving every local `href` in every touched file against the
filesystem, and no link that worked before the reorg stopped working after it.

## Scope

- Reorganized: `S2004-2005` through `S2026-2027` (23 seasons).
- Skipped entirely: `S1999-2000`, `S2000-2001`, `S2001-2002`, `S2002-2003`,
  `S2003-2004`. These seasons' `season.html` pages carry no meet-schedule data
  (the page text says the old CGI-based schedule "can't be reliably
  converted"), and their files sit in a flat "Other Files" downloads list with
  abbreviated names (e.g. `AvyJan04.html`, `GrbgNov03.html`) that have no
  day-level date and would require guessing the full location name. Left
  untouched at the user's direction.

## Dead links (file referenced but does not exist on disk)

These were broken before the reorg and remain exactly as broken — the rewrite
only touches references to files that actually exist, so a reference to a
nonexistent file is left untouched rather than silently "fixed" into pointing
at the wrong thing.

| Season | Broken reference | Note |
|---|---|---|
| `S2011-2012` | `./Mail-In-1650-2012.html` | No 1650 Mail-In file exists in this season's folder at all. |
| `S2015-2016` | `./CranberryFeb16.html` | Referenced by the Feb. meet card; file not present. |
| `S2020-2021` | `./Virtual-6-20.html` | The real file is `Virtual-6-20.pdf` (wrong extension in the source card). |

All four of the above are links a card points at by hand; they survive into
`meets.json` as `extraLinks` and are still broken. Fixing them means either
adding the missing file or correcting the reference in that season's
`meets.json`.
| ~~`S2026-2027`~~ | ~~`results_sewickley_2026_09_13_r1.pdf`~~ | **Resolved.** The Sept. 13 card is now generated from the files in its folder (`tools/Update-SeasonPage.ps1`), so the link to the nonexistent r1 is simply no longer emitted. |

## Broken links unrelated to file moves

| Location | Broken reference | Note |
|---|---|---|
| `S2021-2022`, `S2022-2023`, `S2023-2024`, `S2025-2026`, `S2026-2027` `season.html` | `../../directions/*.pdf` (e.g. `sewickley.pdf`, `Oil_City_YMCA_Directions_Maps.pdf`, `Allegheny_College.pdf`, etc.) | A `directions/` folder does not exist anywhere in this repository. Every link into it across every season is broken. |
| `S2005-2006/season.html` | `../AMYMSA-info.html` | Wrong relative depth — from `Results/S2005-2006/`, `../` resolves to `Results/`, not the site root, so this can never resolve correctly as written. |

## Wrong link / mislinked file (points at the wrong meet's file)

| Season | Card | Issue |
|---|---|---|
| ~~`S2026-2027`~~ | ~~"Oct. 18 — St. Vincent College"~~ | **Resolved.** The card used to link `Meet_Events-Allegheny_College-04Oct2026-001.zip` (the Allegheny College meet's file). Card links are now generated from the contents of the card's own meet folder, so it links `2026-10-18_St_Vincent_College/Meet_Events-St_Vincent_College-18Oct2026-001.zip` -- which was in that folder all along. |

## Location/file-name mismatches (same meet card, inconsistent naming)

These are cases where a single meet card's own linked files disagree with
each other or with the card's displayed location. The folder name was chosen
from the more specific/consistent signal (usually the file names, since they
agree with each other across Results/Heat Sheet/Meet Events), and the
mismatch itself was left alone rather than "corrected" on the page.

| Season | Card date/location as shown | Mismatch |
|---|---|---|
| `S2025-2026` | Dec. 7, "Sewickley Valley YMCA" | All three linked files (`Results_Cranberry_*`, `Heat_Sheet_Cranberry_*`, `Meet_Events-Cranberry_Meet_*`) say "Cranberry." Folder named `2025-12-07_Cranberry_YMCA`. |
| `S2024-2025` | Feb. 2, "Grove City YMCA" | Results file says "Grove_City" but the Team Rep zip is `Meet_Events-Lawrence_County_YMCA-02Feb2025-001.zip`. Folder named `2025-02-02_Grove_City_YMCA` (matches the results file and card text; the zip stays mismatched). |

## Content errors in the meet-card date text itself

| Season | Card | Issue |
|---|---|---|
| `S2012-2013` | "1650 Mail-In" | Card text reads "Sep 4, **2011**-Mar 3, 2012" — the year is a leftover copy-paste from the prior season page (S2012-2013 runs Sep 2012–Mar 2013). Folder was named `2012-09-04_1650_Mail_In` using the correct season year rather than the erroneous 2011 in the source text; the on-page text itself was not edited. |
| `S2013-2014` | "1650 Mail-In" | Same issue: card text reads "Sep 3, **2011**-Mar 9, 2013". Folder named `2013-09-03_1650_Mail_In`. |

## Meet-card entries that could not be auto-dated (files left at season root)

The parser derives each folder's date from the meet card's own date text. A
handful of cards have no usable date text, so their linked files were left in
place at the season root rather than guessed into a folder:

| Season | Card | Date text | File(s) left in place |
|---|---|---|---|
| `S2004-2005` | "1650 Mail-In" | "All Season" | `MailIn...` file for that season (no specific date given on the page) |
| `S2005-2006` | "1650 Mail-In" | "N/A" | same |
| `S2024-2025` | "Hollidaysburg, PA Hollidaysburg High School" (×2, "Reverse B" and "1650" schedule) | "Postponed" | `Meet_Events-Hollidaysburg-19Jan2025-001.zip`, `Meet_Events-1650_Freestyle_Meet_in_Hollidaysburg-19Jan2025-001.zip` — this meet was postponed from Jan. 19 and rescheduled; the actual Feb. 9 results already live in `2025-02-09_Hollidaysburg_PA_Hollidaysburg_High_School/`. These two Team Rep zip files plausibly belong in that same folder but were left at the root since the page gives no explicit link between the "Postponed" cards and the rescheduled one. |

## Orphaned files (not referenced by any meet card or downloads list at all)

Every season's `TeamTopTimes/` subfolder (per-team PDF/TXT files) and, in a
few seasons, a `Save/`, `SAVE/`, or `Archive/` subfolder of old backups
(`.doc`, `.rtf`, old `swimmeet##.html` files, superseded HiPoint images) are
not linked from `season.html` at all — they predate this reorg and were
already unreachable from the season page (team-level top-times are surfaced
separately via each season's `TeamTopTimes.html` index, which this task did
not touch). These were left exactly where they were; nothing was moved into
or out of them.

Affected `Save`/`SAVE`/`Archive` folders: `S2004-2005/Save`,
`S2005-2006/SAVE`, `S2006-2007/Save`, `S2007-2008/SAVE`, `S2021-2022/Archive`.

## Files intentionally left at each season's root (not meet-specific)

Not issues — noted for completeness. These never had a single associated
meet card, so they stay at the season root: `HiPoint.html`,
`TeamTopTimes.html` (+ its `TeamTopTimes/` folder), and each season's
`TopTenTimes_NewestSeasonAdditions_*.pdf` / `TopTenTimes_Individual_*.pdf`
cumulative files.

## Addendum: season pages are now generated (2026-09-22)

Every season from `S2004-2005` to `S2026-2027` now has its meet cards and its
Downloads panel generated by `tools/Update-SeasonPage.ps1` from one shared card
template plus a per-season `Results/S<season>/meets.json`. See `tools/README.md`.

This was verified not to lose anything: for all 23 seasons, each card's link set
(href, label, trailing note, `target`) and the Downloads panel's category-by-
category file order were captured before the change and compared afterwards, and
every page reconstructs to its original bytes when the generated regions are
swapped back for the originals. 1,103 local links were re-resolved against the
filesystem; the only broken ones are the pre-existing breaks listed above.

Three things did change on purpose:

| Change | Why |
|---|---|
| `S2021-2022`: eight heat sheets moved from "Other Files" to "Heat Sheets" in the Downloads panel. | They are heat sheets. They only sat in "Other Files" because their names use spaces and dots (`Heat Sheet Cranberry 10.17.21.pdf`) rather than the `Heat_Sheet_*` convention. |
| `S2025-2026`: the Championships card gained a "Meet Announcement" link. | `AMYMSA_2026_Championships_Announcement.pdf` was in the meet folder but reachable only through the Downloads panel. |
| Every card's stray `</td>` / `</tr>` fragments are gone. | Left over from the original table-to-card conversion. No visible text changed. |

The ambiguities this log records are now recorded in the data rather than left
implicit. Where a Championships folder holds both a results file and a separate
team-scores file, the season's `meets.json` names the one the card links
(`resultsFile`) instead of leaving it to a tie-break; where two cards share one
folder (`S2024-2025`'s Hollidaysburg 1650), the card that should not carry the
Team Rep file says so (`cardLinks`). The mismatches themselves — a card headed
"Sewickley Valley YMCA" whose files all say "Cranberry", a zip named for the
wrong YMCA — are still there, unchanged, and still listed above.
