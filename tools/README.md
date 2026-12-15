# How the site's pages are built

Every page that lists meets, results or newsletters is built by PHP **when it
is requested**, straight from the files on the server. There is no generate
step: upload a file and it shows on the next page load.

| URL | Built by | From |
|---|---|---|
| `/` | `index.php` | meets.json + meet folders (Upcoming Meets, Latest News), `/newsletters`, `announcements.json` |
| `/Results/S2026-2027/season` | `season.php` | that season's folder (see below) |
| `/results` | `results.php` | every `Results/S*` folder |
| `/newsletters` | `newsletters.php` | the `newsletters/` folder |
| `/check` | `check.php` | everything -- lists misnamed files and meets.json mistakes |

All of the rules live in one file, `lib/amymsa.php`. `.htaccess` maps the
URLs above onto these scripts, so every old URL still works.

The nav menu (`header.html` + `header.js`) works out the current season from
the date and gets the newest newsletters from `/newsletters.php?format=json`.

## Everyday tasks

**Post a heat sheet, results, announcement or Team Rep file.** Upload it into
the meet's folder, `Results/<Season>/<YYYY-MM-DD>_<Place>/`, named the usual
way:

- `Heat_Sheet_<Place>_<YYYY>_<MM>_<DD>_r<N>.pdf`
- `Results_<Place>_<YYYY>_<MM>_<DD>_r<N>.pdf`
- `Meet_Events-<anything>.zip`
- anything with `Announcement` in its name

That's all. A revision (`_r1` next to `_r0`) replaces the link on the card
and relabels it "Results r1". The card shows the heat sheet until results are
posted. The homepage announces it automatically (see Latest News below).

**Post a newsletter.** Upload it into `newsletters/` named
`YYYY_MM_Newsletter.pdf` (or `YYYY_Championship_Newsletter.pdf`, with
`_Part_2` for a second part). The title and its place in the list come from
the name. For any other name, add its title and date to
`newsletters/titles.json`; `/check` lists the files that need one.

**Update High Point standings.** Replace `Results/<Season>/HiPoint.html` with
the new export from the meet software.

**Add or change a meet** (date, location, director, schedule badge). Edit the
season's `meets.json` -- the only thing about a meet that can't be read from
its files. Field reference below.

**Post a note on the homepage** (positive check-in, entry deadline...). Add
it to `announcements.json`. It shows from its `posted` date and drops off by
itself 14 days later, or on its `expires` date.

**Start a new season.** Create `Results/S2027-2028/` with a `meets.json` and
the meet folders. The nav, homepage and results archive pick it up from the
date; nothing else needs editing. Copy the previous season's `_notes.html`
and update the footnotes (the "age as of December 31" year).

## Latest News

Made of, newest first:

1. live entries from `announcements.json`;
2. "The results for the X meet are now available / have been revised" for
   each meet that ended in the last 14 days and has results;
3. "The heat sheet for the X meet is now available" for each meet in the
   next 14 days that has a heat sheet and no results yet.

Items 2 and 3 are dated by the **meet**, not by when the file was uploaded,
because a git deploy resets every file's modified time. If there's nothing
to show, the box falls back to the most recent meet with results.

## A season folder

| File | What it is | Who writes it |
|---|---|---|
| `meets.json` | One entry per meet card | you |
| `<YYYY-MM-DD>_<Place>/` | That meet's files | uploads |
| `HiPoint.html` | High Point export | meet software |
| `TeamTopTimes/` | One file per team, named by team code | uploads |
| `_notes.html` | Text under the meet cards: footnotes, event table | you (rarely) |
| `_hipoint.html` | Archived High Point tab for seasons with no `HiPoint.html` | archive only |

Files starting with `_` are the site's own and never appear in Downloads.
Seasons before 2004-2005 have no `meets.json`; their schedule tab is just
their `_notes.html`.

Team codes in `TeamTopTimes/` are turned into names by `team-codes.json`
(site root). `/check` lists recent codes that aren't in it.

### meets.json fields

Per meet:

| Field | What it does |
|---|---|
| `folder` | The meet's subfolder, or omit/`null` for a meet with no files yet. |
| `start`, `end` | `YYYY-MM-DD`. Needed for the homepage (Upcoming Meets, Latest News). |
| `deadline` | `YYYY-MM-DD` cut-off for meet updates. Default: 7 days before `start`. |
| `dateText`, `location`, `director`, `schedule` | Shown on the card as written (HTML allowed). |
| `sublines` | Extra lines under the location (maps, directions), HTML. |
| `resultsFile` | Which file the Results link uses, when "highest `_rN` wins" can't decide (e.g. results + team scores in one folder). |
| `resultsLabel`, `meetEventsLabel` | Override the generated link text. |
| `resultsNote` | Text after the Results link, e.g. `" (Revised 10/15/25)"`. |
| `cardLinks` | Narrow which kinds of file this card links. |
| `linkTarget` | Override the season's `defaultLinkTarget`; `""` means no target. |
| `extraLinks` | Hand-written links: `href`, `label`, optional `note`, `target`, and `at` (0-based slot). |

Season level: `cardLinks` (default `["announcement", "results", "meetEvents"]`)
and `defaultLinkTarget` (default `"top"`).

From 2021-2022 on, only `Results_*` files count as results. In older seasons
a meet folder with no `Results_*` file treats its other files as the results,
because results then had one-off names (`SewySept04.html`).

## Deploying

`.cpanel.yml` copies the repo into the web root when you press **Deploy HEAD
Commit** in cPanel > Git Version Control. Check `DEPLOYPATH` in it before the
first deploy. It never deletes files on the server.

## Other scripts here

- `build_top_times_data.py` -- builds `top-times-data.js` for the Top Times page.
- `Remove-RetiredFiles.ps1` -- one-time cleanup of the old generated pages.
