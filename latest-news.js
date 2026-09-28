// AMYMSA "Latest News" widget (homepage).
//
// Shows the most recent meet that has results posted, read directly from
// the season's Results/S<year>-<year+1>/season.html meet cards -- the same
// single source of truth upcoming-meets.js uses, so nothing is duplicated
// here and index.html doesn't need editing when new results go up.
//
// How it picks the meet:
//   1. Look at the current season's .meet-card[data-start] articles
//      (season decided by site-data.js, shared with the nav).
//   2. Keep cards whose data-start is today or earlier AND whose
//      .meet-card-links contains a link whose text starts with "Results"
//      (tools/Update-SeasonPage.ps1 renders these as "Results" or
//      "Results rN", plus an optional "(Revised ...)" note after it).
//   3. Take the one with the latest data-start.
//   4. If the current season has none yet (e.g. early September before the
//      first meet's results are posted), fall back to the previous season.
//
// Cards without a data-start (the season-long 1650 Mail-In / Marathon /
// IronPerson entry) are skipped, same as in upcoming-meets.js.
//
// Requires site-data.js to run first (load it in a <script defer> tag
// before this one).
(function () {
    "use strict";

    var RESULTS_LINK_TEXT = /^results\b/i;

    function findResultsLink(card) {
        var links = card.querySelectorAll(".meet-card-links a");
        for (var i = 0; i < links.length; i++) {
            if (RESULTS_LINK_TEXT.test(links[i].textContent.trim())) {
                return links[i];
            }
        }
        return null;
    }

    // Text immediately after the Results link, e.g. " (Revised 3/14/26)".
    function trailingNote(link) {
        var node = link.nextSibling;
        if (node && node.nodeType === 3) { // text node
            var text = node.textContent.trim();
            if (text.charAt(0) === "(") {
                return text;
            }
        }
        return "";
    }

    // card-relative href ("2026-09-13_.../results.pdf") -> root-relative
    // path under that season's folder, so it works from the homepage.
    function resolveHref(href, startYear) {
        var base = window.location.origin + window.AmymsaSiteData.seasonUrl(startYear);
        var url = new URL(href, base);
        return url.origin === window.location.origin ? url.pathname : url.href;
    }

    function latestResultsIn(doc, startYear, today) {
        if (!doc) {
            return null;
        }
        var best = null;
        var cards = doc.querySelectorAll(".meet-card[data-start]");
        Array.prototype.forEach.call(cards, function (card) {
            var start = card.getAttribute("data-start");
            if (start > today) {
                return;
            }
            var link = findResultsLink(card);
            if (!link) {
                return;
            }
            if (!best || start > best.start) {
                var locEl = card.querySelector(".meet-card-location");
                var dateEl = card.querySelector(".meet-card-date");
                best = {
                    startYear: startYear,
                    start: start,
                    location: locEl ? locEl.textContent.trim() : "",
                    dateText: dateEl ? dateEl.textContent.trim() : "",
                    linkText: link.textContent.trim(),
                    note: trailingNote(link),
                    href: resolveHref(link.getAttribute("href"), startYear)
                };
            }
        });
        return best;
    }

    function seasonHeading(startYear) {
        return startYear + " / " + (startYear + 1) + " Season";
    }

    function render(container, item) {
        var esc = window.AmymsaSiteData.escapeHtml;
        var seasonHref = window.AmymsaSiteData.seasonUrl(item.startYear);
        var isRevision = /^results\s+r[1-9]/i.test(item.linkText);
        var verb = isRevision ? "have been revised" : "are now available";
        var when = item.dateText ? " (" + esc(item.dateText) + ")" : "";

        container.innerHTML =
            '<p class="latest-news-season">' + esc(seasonHeading(item.startYear)) + "</p>" +
            '<p class="latest-news-item">The results for the ' + esc(item.location) +
            " meet" + when + " " + verb + ".<br />" +
            '<a href="' + esc(item.href) + '">' + esc(item.linkText) + "</a>" +
            (item.note ? " " + esc(item.note) : "") + "</p>" +
            '<p class="latest-news-more"><a href="' + esc(seasonHref) + '">All ' +
            esc(window.AmymsaSiteData.seasonLabel(item.startYear)) + " meets &amp; results &rarr;</a></p>";
    }

    function renderFallback(container, startYear) {
        container.innerHTML = '<p class="latest-news-empty">See the ' +
            '<a href="' + window.AmymsaSiteData.seasonUrl(startYear) + '">' +
            window.AmymsaSiteData.seasonLabel(startYear) + " season page</a> for meet results.</p>";
    }

    document.addEventListener("DOMContentLoaded", function () {
        var container = document.getElementById("latest-news");
        if (!container) {
            return; // widget markup isn't on this page
        }
        if (!window.AmymsaSiteData) {
            container.innerHTML = '<p class="latest-news-empty">See ' +
                '<a href="/results.html">Results</a> for the latest meet results.</p>';
            return;
        }

        var data = window.AmymsaSiteData;
        var today = data.todayISO();
        var current = data.currentSeasonStartYear();

        data.fetchSeasonDoc(current).then(function (doc) {
            var item = latestResultsIn(doc, current, today);
            if (item) {
                render(container, item);
                return;
            }
            return data.fetchSeasonDoc(current - 1).then(function (prevDoc) {
                var prev = latestResultsIn(prevDoc, current - 1, today);
                if (prev) {
                    render(container, prev);
                } else {
                    renderFallback(container, current);
                }
            });
        }).catch(function () {
            renderFallback(container, current);
        });
    });
})();
