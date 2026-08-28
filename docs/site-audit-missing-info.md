# AMYMSA site audit — live vs. local repo

Checked 2026-08-28. Compared `https://amymsa.org` against this repo (`AMYMSA`), using the browser to render live pages (not just fetch raw HTML, since the live site is frame-based) and reading the corresponding local files directly.

## Headline finding: the live site is a stale, partially-migrated frameset — not the site in this repo

The homepage this repo builds (`index.html` — single-page, `style.css` + `header.js`, dropdown nav, Teams menu, modern season cards) is **not what visitors see**. `https://amymsa.org` still serves the old three-frame layout from `index.html`'s old version:

```html
<frameset cols="160,605" rows="*">
  <frame src="./AMYMSA-menu.html" name="toc">
  <frameset rows="150,400" cols="*">
    <frame src="./AMYMSA-logo.html" name="masthead">
    <frame src="./AMYMSA-info.html" name="body">
  </frameset>
</frameset>
```

In this repo, `AMYMSA-menu.html`, `AMYMSA-logo.html`, and `AMYMSA-info.html` are now just 1-line redirect stubs pointing to the new `index.html` (per their own comments, this was intentional — `AMYMSA-info.html`'s "Latest News" content was folded into `index.html`). None of that has reached the server. The frame files live are still the full old menu/logo/news content.

I checked which new-template assets actually exist on the server:

| URL | Live result |
|---|---|
| `/index.html` | Old frameset (unchanged) |
| `/style.css` | **404** |
| `/header.js` | **404** |
| `/newsletters.html` | **404** |
| `/results.html` | **404** |
| `/teams/corry.html` (and presumably the other 15 team pages) | **404** |
| `/AMYMSA-Const.html` | Old template (no `.site-header`, different from local file) |
| `/AMYMSA-Officers_and_Directors.html` | **New template markup is live** — but broken, because... |

`AMYMSA-Officers_and_Directors.html` is the one page where the new HTML has been uploaded, but since `/style.css` and `/header.js` 404, that page currently renders unstyled with a dead dropdown menu. It's effectively broken for visitors right now, not just "old-looking."

**Net effect:** every page built in this redesign — the new home page, the Teams directory, `newsletters.html`, `results.html`, the "modern" season-card layout, the site-wide CSS/nav — is sitting in this repo and has not been deployed. Whoever normally publishes this site (FTP/cPanel upload, going by the mix of what's live) needs to push the whole current repo state, not just individual files.

**Plan:**
1. Confirm how deployment actually happens for this site (FTP, cPanel file manager, git deploy hook — there's no CI config in this repo, so it's presumably manual).
2. Do a full upload of the repo's current state to the server root, overwriting the old frame files, `AMYMSA-Const.html`, and adding the missing `style.css`, `header.js`, `newsletters.html`, `results.html`, and `teams/`.
3. After upload, spot check `/`, `/AMYMSA-Officers_and_Directors.html`, `/teams/corry.html`, `/results.html` to confirm they render styled and the dropdown menu works.
4. Decide whether `AMYMSA-menu.html` / `AMYMSA-logo.html` / `AMYMSA-info.html` should stay as redirect stubs post-launch, or be deleted outright now that nothing should still be requesting them as frames.

## Second finding: some live content is newer than this repo

Separately from the deployment gap, a few files have clearly been updated directly on the live server (or via whatever the real publishing process is) more recently than this repo's copies:

- **`newsletters/2026_08_Newsletter.png`** — linked live as "26-27 Pre-Season Newsletter." Not present anywhere in the local `newsletters/` folder, and not listed in `newsletters.html`. (Note it's a `.png`, not a `.pdf` like every other newsletter — worth confirming that's intentional before adding it.)
- **`forms/S26-27_MarathonEntryForm.pdf`, `forms/S26-27_MarathonTrackingForm.pdf`, `forms/S26-27_MarathonTrackingForm.xlsx`, `forms/S26-27_IronPersonEntryForm.pdf`** — all linked live from the old menu for the 2026-2027 season. None of these exist in the local `forms/` folder (which currently tops out at `S25-26_*`).
- **`Results/S2026-2027/swimmeet26.html` has correct/updated data live that this repo's copy doesn't**, specifically:
  - Every meet's **Meet Director** is filled in live (Mark Barnhart, Jen McClellan, Carol Ide, etc. — matches `AMYMSA-Officers_and_Directors.html`). The local copy has "TBD" for every single meet.
  - **Oct. 4 and Nov. 15 are swapped.** Live: Oct. 4 = Allegheny College, Nov. 15 = Edinboro University. Local: Oct. 4 = Edinboro University, Nov. 15 = Allegheny College. This is a real scheduling error in the repo, not just a wording difference — teams will show up on the wrong date if this isn't fixed.
  - **Mar. 7's venue is missing locally.** Live lists Mar. 7 as Corry YMCA; the local file just has "TBD" for that row and never mentions Corry YMCA as a venue at all.
  - Minor naming differences worth reconciling: "Youngstown Central YMCA" (live) vs. "Youngstown YMCA" (local); "Rose E. Schneider Family YMCA (Cranberry)" (live) vs. "Cranberry YMCA" (local); "The Bridge Sports Complex" (live) vs. "Harrison County YMCA @ Bridge Sports Complex" (local); Christmas Virtual end date Dec. 19 (live) vs. Dec. 20 (local).

Because `Results/S2026-2027/season.html` (the new tabbed page) was auto-generated from the local `swimmeet26.html`, it inherited all of these same errors — the TBD directors and the Oct. 4/Nov. 15 swap are baked into both files.

**Plan:**
1. Pull the current live `swimmeet26.html` content (director names, corrected venue order, Mar. 7 = Corry YMCA) into the local file — treat the live version as the source of truth for this season, since it's clearly the one being actively maintained by the meet director.
2. Regenerate `Results/S2026-2027/season.html` from the corrected `swimmeet26.html` so the two stay consistent.
3. Download `newsletters/2026_08_Newsletter.png` and the four `S26-27_*` form files from the live server into the matching local folders, and add the newsletter to `newsletters.html`'s 2026 section and the homepage's Newsletters submenu.
4. Given this gap exists for the current season, it's worth asking whoever maintains meet-day content whether they're used to editing directly on the server. If so, this repo needs a "pull live content back into the repo" step built into the workflow (even just periodically), or the repo will keep drifting out of date every season.

## Smaller gap: "Member Teams" nav item is a dead end

The "About AMYMSA" menu's "Member Teams" link points to `AMYMSA-Under_Construction.html`, which just says "This page is currently under construction." But the site already has a full **Teams** dropdown with 16 built-out team pages (`teams/beaver-county.html` through `teams/youngstown.html`, e.g. `teams/corry.html` has contact info and a YMCA link). There's also an old, unlinked `AMYMSA-teamlist.html` (11.9 KB) that predates the new `teams/` pages and isn't referenced from the new nav at all.

**Plan:** Point "Member Teams" at something real — either a new directory/index page that lists all 16 teams with links (nicer than making people use the Teams dropdown to browse), or just drop the "Member Teams" entry from "About AMYMSA" since the Teams dropdown already covers it. Either way, retire or clearly archive `AMYMSA-teamlist.html` so it's not confused with the current team pages.

## What I did not check

This repo has 27+ seasons of results going back to 1999-2000 (`Results/S1999-2000` through `S2026-2027`), plus a large newsletter archive back to 2015. I did not diff every historical season page against the live equivalents — per this repo's own project notes, that content was deliberately ported from the old `swimmeetNN.html` pages in a recent pass, with some known, accepted gaps already documented there (e.g. a copy-paste year bug in `swimmeet24.html`'s footnote, and some pre-existing malformed `<table>` tags in several season pages). I focused on the pages most likely to actually matter right now: the homepage, the current and near-current season, officers/directors, newsletters, and the teams directory. If you want the older seasons diffed too, that's a bigger, more mechanical pass I can do next.
