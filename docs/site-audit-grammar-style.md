# AMYMSA site — grammar and style review (local copy)

Reviewed the pages most people actually land on: `index.html` / `welcome.html` (the "About" copy that's now embedded in the homepage), `AMYMSA-Officers_and_Directors.html`, `newsletters.html`, `results.html`, `AMYMSA-Under_Construction.html`, and a sample team page (`teams/corry.html`). I did not proofread all 16 team pages or the historical season archive individually — those are short, templated, and low-risk; happy to pass over them too if you want full coverage.

## Grammar errors (actual mistakes, not style preference)

All of these are in the "AMYMSA General Information" paragraph block that now lives in `index.html` (originally from `welcome.html` / `AMYMSA-info.html`):

- **"runs throught March"** — typo, should be "runs through March."
- **"other available municiple pools"** — typo, should be "municipal."
- **"The regular swim meets also includes relays."** — subject-verb disagreement. "Meets" is plural; should be "include," not "includes."
- **"Historical records of the fastest swims ... is also maintained"** — subject-verb disagreement. "Records" is plural; should be "are maintained," not "is maintained."
- **"The association has had participants in the 85-89 age group category and hope to expand it beyond that."** — subject-verb disagreement. "The association" is singular and takes "hopes," not "hope." (This sentence also has a dangling "it" — "expand it beyond that" is a little unclear about whether "it" is the age group or the roster of participants; worth a light rewrite, e.g. "...and hopes to add older age groups in the future.")

These are longstanding — they're also on the live site as-is, so they didn't get introduced by the redesign. But since you asked for a grammar pass on the local copy, they're worth fixing now while the content is already being touched.

## Auto-generated text with a pluralization bug

`results.html`'s season list generates headers like:

```
2026-2027 Season (1 files)
```

"1 files" is wrong — needs singular/plural handling ("1 file" vs. "N files"). Whatever script/template generates these `<summary>` headers should branch on the count. Worth checking whether the same generator produces similar text elsewhere (e.g. newsletter counts) since it'll have the same bug anywhere a count can be 1.

## Outdated style / content hygiene

- **`welcome.html` carries roughly 250 lines of HTML-commented-out news history**, going back to 2008-era Championship meets, virtual-meet COVID-era announcements, and one-off meet logistics. It's harmless to render (browsers ignore comments) but makes the file hard to work in — anyone editing "Latest News" has to scroll past over a decade of dead announcements first. Since the project's own convention (per the file's header comment) is to keep old entries wrapped in comments rather than deleting them for history, consider moving that history into a separate `archive/news-history.html` (or similar) that isn't loaded on every homepage edit, rather than leaving it inline.
- **Inconsistent quote/apostrophe encoding.** The homepage text uses `&#39;` for apostrophes (`&#39;more-mature&#39; ages`) while other pages use plain `'` or `&amp;#39;`-style entities inconsistently. Not wrong, just inconsistent — pick one and use it site-wide, or better, just use plain `'` characters throughout since the page is already UTF-8 (`<meta charset="utf-8">`).
- **`AMYMSA-Under_Construction.html`'s only content is "This page is currently under construction."** That phrasing has been sitting there long enough that the actual content (16 team pages under a working Teams menu) now exists elsewhere on the site — see the missing-info report for the fix. As copy, "under construction" also reads dated for a page a visitor might land on in 2026; if it's kept at all even briefly, something like "This directory page isn't built yet — browse individual teams from the Teams menu above" would at least point people somewhere useful instead of a dead end.
- **All-caps legacy HTML tags in `AMYMSA-Officers_and_Directors.html`** (`<CENTER>`, `<H1>`, `<HR>`, `<B>`, `<BODY>`, `<HTML>`) — functionally fine, but inconsistent with every other rebuilt page in the repo, which uses lowercase tags and semantic classes instead of `<CENTER>`/`<B>`. Same file also still uses `<center>`-based layout rather than the `.page-content` / CSS approach the rest of the redesign uses. Worth bringing in line the next time this page is touched, partly for consistency and partly because `<center>` and `<font>`-era tags are deprecated in HTML5.
- **The Officers page's "Updated 2/2/2025" changelog note is over a year stale** relative to the 2026-2027 meet director assignments that are already active (per the live schedule — see the missing-info report). Not a grammar issue, but if that changelog line is meant to track roster changes, it needs a 2025-2026 / 2026-2027 entry.

## What reads fine

The team page I sampled (`teams/corry.html`) is short, clean, and has no grammar issues — contact info in a simple list, nothing to fix. The new nav markup (`header.js`, the dropdown menus repeated across every page) is consistent and grammatically unremarkable — it's just links and labels. If the rest of the 16 team pages follow the same template as Corry's, they're likely fine too, but I'd confirm rather than assume since I only opened one.
