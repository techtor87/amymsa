# tools/

Maintenance scripts for the AMYMSA site. Unlike `Claude outputs/` (one-off
migration artifacts), these are meant to be run again and again.

Every season page from `S2004-2005` to `S2026-2027` is now generated from one
card template plus a per-season `meets.json`. The five oldest seasons
(`S1999-2000`–`S2003-2004`) are not: they have no meet-schedule data at all, so
there is nothing to generate.

## Update-SeasonPage.ps1

Regenerates the **meet cards**, the **Downloads (All Files)** panel, the
**High Point Standings** panel and the **stats pills** on a season page from the
files that are actually sitting in the season's folders.

The deploy workflow (`.github/workflows/deploy.yml`) runs this script before the
FTP upload, so pushing a new file is enough: the deployed page picks it up
without anyone running the script. Running it locally is still worthwhile to
preview, and so the committed `season.html` matches what gets deployed.

```bash
pwsh -File tools/Update-SeasonPage.ps1
```

```bash
pwsh -File tools/Update-SeasonPage.ps1 -Season S2026-2027 -DryRun
```

With no `-Season`, it does every season under `Results/` that has a
`meets.json`. `-DryRun` reports what would change without writing.

### The everyday workflow

1. Drop the new file into the meet's folder, named the way the existing files
   are named — `Results_<Place>_<YYYY>_<MM>_<DD>_r<N>.pdf`,
   `Heat_Sheet_<Place>_<YYYY>_<MM>_<DD>_r<N>.pdf`, `Meet_Events-*.zip`, or
   anything with `Announcement` in the name.
2. Run the script.
3. Commit `season.html`.

A revised results PDF (`..._r1.pdf` next to `..._r0.pdf`) is all it takes: the
card automatically links the highest revision and relabels itself "Results r1",
and the Downloads panel lists both. Nothing on the page is hand-edited.

### Where each piece of the card comes from

| Card part | Source |
|---|---|
| Overall structure | `tools/templates/meet-card.template.html` |
| Results / Team Rep / Announcement links | scan of the meet folder |
| Downloads panel + its `(N)` counts | scan of the whole season folder |
| High Point Standings panel, its "Updated" date and group/swimmer counts | the season's `HiPoint.html` (the meet software's export) |
| Stats pills ("N meets scheduled", "N High Point age groups · N swimmers") | `meets.json` entry count and `HiPoint.html` |
| Date text, location, meet director, schedule badge, sublines, "(Revised …)" notes | `meets.json` |
| `data-start` / `data-end` / `data-deadline` | `meets.json` — current and next season only (`data-deadline` defaults to `start` − 7 days) |

The split matters: anything a human typed lives in `meets.json`, and anything
derived from files is regenerated. The location shown on a card is *not* always
the folder name (e.g. `2025-12-07_Cranberry_YMCA` displays as "Sewickley Valley
YMCA"), which is exactly why the display name is authored rather than inferred.

`data-start` is only on the two newest seasons on purpose. `upcoming-meets.js`
fetches the current and next season and nothing else, so dates on older pages
would be dead weight — and several old cards have date text that disagrees with
their folder date (see `REORGANIZATION_ISSUES.md`).

### meets.json fields

Per meet, beyond the obvious `dateText` / `location` / `director` / `schedule`:

| Field | What it does |
|---|---|
| `folder` | The meet's subfolder, or `null` for a meet with no files of its own. |
| `sublines` | Raw HTML fragments, one per `.meet-card-subline` (maps, directions, venue names). |
| `resultsFile` | Which file the Results link points at, when "newest revision wins" cannot decide — e.g. a Championships folder holding both results and a team-scores file. |
| `resultsLabel` / `meetEventsLabel` | Keeps a hand-written label that differs from the generated one. |
| `resultsNote` | Trailing text after the Results link, e.g. `(Revised 10/15/25)`. |
| `cardLinks` | Narrows the season's list for this meet. Needed where two cards share one folder and only one should carry the Team Rep file. |
| `linkTarget` | Overrides the season's `defaultLinkTarget`. `""` means no `target` attribute at all — some older cards deliberately have none, and `target="top"` is a *named window*, not `_top`. |
| `deadline` | `YYYY-MM-DD` cut-off for meet updates, written to the card as `data-deadline` and shown on the homepage card. Optional: when absent the generator uses 7 days before `start`. Meets with no `start` get none. |
| `extraLinks` | Hand-authored links. `at` is the 0-based slot to put the link back into, so a "Team Scores" link that sat between Results and the Team Rep file stays there. |

### Choosing which links go on the cards

Each `meets.json` has a season-level `cardLinks` list controlling which kinds of
file get a link on the card itself. Every season currently uses:

```json
"cardLinks": ["announcement", "results", "meetEvents"]
```

**Heat sheets show until results are posted.** While a meet folder holds no
results file, the card links its newest heat sheet ("Heat Sheet r1") in the
Results slot. As soon as a results file is there, the heat sheet drops off the
card and Results takes its place. Heat sheets always stay in the Downloads
panel. Listing `"heatSheet"` explicitly in `cardLinks` gives it its own slot
instead, under the same rule.

Note the pre-2021 fallback: a folder with no `Results_*` file treats its
"other" files as the results. A stray file in a current meet folder (an `.mdb`
backup, say) therefore counts as "results posted" and hides the heat sheet.

### Live updates in the browser

`season-dynamic.js` rebuilds the card links, the Downloads panel and the High
Point panel in the browser from `season-files.php` (falling back to Apache
directory listings). Uploading a file into a meet folder is enough for the live
page to pick it up; no regeneration step is needed. The generated markup is only
the fallback for when that lookup fails. The card logic mirrors `New-MeetCard`,
so a change to the link rules has to go into both files.

### Adding a meet

Add an entry to the season's `meets.json`. `folder` may be `null` for a meet
with no files yet — the card still renders, just without links. The "N meets
scheduled" pill follows automatically on pages that have the `stats` markers
(S2026-2027); on older pages bump it by hand — the script warns when that
number and the meet count disagree.

### High Point standings

Replace `Results/<Season>/HiPoint.html` with the new export and run the script
(or just push). The parser looks for `Female Age Group = 18-19` / `Male Age
Group = ...` lines each followed by a `<table>`, and an `UPDATED <Month D, YYYY>`
line for the "Updated" date. Group order is the file's order. If the file has no
such tables, the existing panel is left alone and a warning is raised.

Only seasons whose `season.html` has the optional `hipoint` / `stats` markers
are touched; add them around the panel body and the `<div class="stats-strip">`
to opt another season in.

### What the script will not touch

It only rewrites the text between these markers:

```html
<!-- BEGIN generated: meet-grid -->  …  <!-- END generated: meet-grid -->
<!-- BEGIN generated: downloads -->  …  <!-- END generated: downloads -->
<!-- BEGIN generated: hipoint -->    …  <!-- END generated: hipoint -->   (optional)
<!-- BEGIN generated: stats -->      …  <!-- END generated: stats -->     (optional)
```

Everything else — the High Point tables, the Event Schedule table, the
footnotes, the `<!--#include virtual="/header.html" -->` SSI line, the
stats-strip — is left byte-for-byte alone. A season page without those markers
is refused with a message telling you where to add them.

### Warnings it raises

- Two results files tie for "newest" with no revision to separate them.
- A meet folder on disk has no entry in `meets.json`.
- `meets.json` names a folder that does not exist, or a `resultsFile` that is not in it.
- The "N meets scheduled" pill disagrees with the number of meets (pages without the `stats` markers).
- `HiPoint.html` has no age-group tables, or no `UPDATED` date.

## Import-SeasonMeets.ps1

Bootstraps a season that does not have a `meets.json` yet, by reading the meet
cards already on its `season.html`:

```bash
pwsh -File tools/Import-SeasonMeets.ps1 -Season S2012-2013
```

It lifts out everything hand-authored, works out which of the card's links
`Update-SeasonPage.ps1` would rebuild by itself (dropping only those), records
an override for anything it would get wrong, and installs the generated-region
markers. An existing `meets.json` is never overwritten without `-Force`, though
the markers are still installed.

This has already been run for every season that needed it. It is kept because
it is the documented way to hand a page over to the generator, and because it
is the only safe way to install the markers — it anchors on the container tags
and refuses to replace a meet-grid that does not hold the expected number of
cards.

## SeasonFiles.ps1

Not run directly. It holds the rules both scripts share: which bucket a file
name falls into, how a revision is read off a name, which file a card links, and
what each generated link is labelled. Keeping them in one place is what stops
the importer and the generator from disagreeing about what a file is.

## Templates

`tools/templates/` holds the two HTML templates. They use a minimal
mustache-style syntax: `{{VAR}}` for substitution and `{{#NAME}}…{{/NAME}}` for
a section that either repeats over a list or is omitted when empty. Editing a
template and re-running changes every card on every season page at once — which
is the point of having one.
