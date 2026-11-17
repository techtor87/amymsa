// AMYMSA shared client-side data helpers.
//
// One implementation of "what season are we in right now", "what are
// the newest newsletters", and "fetch a season's page", used by header.js
// (nav dropdowns), by upcoming-meets.js (homepage meet widget), by
// latest-news.js (homepage latest-results widget), and by
// latest-newsletters.js (homepage newsletter widget). Nothing about a season or a newsletter
// list is duplicated between those files -- they all call in here, so
// there's exactly one place that can go stale or drift out of sync.
//
// Load this file (via a <script defer> tag) BEFORE header.js,
// upcoming-meets.js, or latest-newsletters.js on any page that uses them.
window.AmymsaSiteData = (function () {
    "use strict";

    // Swim seasons run September through the following spring and are
    // named "S<startYear>-<startYear+1>". From September on, the current
    // season started this calendar year; before that (Jan-Aug), it
    // started last calendar year.
    var SEASON_START_MONTH_INDEX = 8; // 0-based: 8 = September

    // Earliest season the site has results for. Used as a floor so
    // "past results" never generates a link to a season before this.
    var EARLIEST_SEASON_START_YEAR = 1999;

    function currentSeasonStartYear(referenceDate) {
        var d = referenceDate || new Date();
        return d.getMonth() >= SEASON_START_MONTH_INDEX ? d.getFullYear() : d.getFullYear() - 1;
    }

    function seasonLabel(startYear) {
        return startYear + "-" + (startYear + 1);
    }

    // Root-relative so the same URL is correct regardless of how deep in
    // the site the current page lives (e.g. /teams/grove-city.html).
    function seasonUrl(startYear) {
        return "/Results/" + "S" + seasonLabel(startYear) + "/season";
    }

    function escapeHtml(str) {
        var div = document.createElement("div");
        div.textContent = str;
        return div.innerHTML;
    }

    // A leading "./" or a bare relative path is only correct from the
    // page that had it hardcoded (originally always the site root). Once
    // a link sourced from newsletters.html can end up rendered on a page
    // at any depth (e.g. a teams/ page's nav), it has to be root-relative.
    function toRootRelative(href) {
        if (/^https?:\/\//i.test(href) || href.charAt(0) === "/") {
            return href;
        }
        return "/" + href.replace(/^\.\//, "");
    }

    var newslettersPromise = null; // in-memory only; one fetch per page load, shared by every caller

    // Resolves to an array of { date: "YYYY-MM-DD", href, label }, newest
    // first. Reads directly out of /newsletters.html (the full archive)
    // so there is a single source of truth -- nothing about which
    // newsletters exist is duplicated here. See the comment on the
    // archive's <li data-date="..."> markup in newsletters.html.
    function fetchNewsletters() {
        if (newslettersPromise) {
            return newslettersPromise;
        }
        // Explicit .html: "/newsletters" collides with the newsletters/ folder and
        // some hosts redirect it to "/newsletters/" (403, no index) when the
        // extensionless rewrite in .htaccess isn't honored.
        newslettersPromise = fetch("/newsletters.html")
            .then(function (resp) {
                if (!resp.ok) {
                    throw new Error("newsletters.html not found");
                }
                return resp.text();
            })
            .then(function (html) {
                var doc = new DOMParser().parseFromString(html, "text/html");
                var links = doc.querySelectorAll("li[data-date] > a");
                var items = Array.prototype.map.call(links, function (a) {
                    return {
                        date: a.parentElement.getAttribute("data-date"),
                        href: toRootRelative(a.getAttribute("href")),
                        label: a.textContent.trim()
                    };
                });
                items.sort(function (a, b) {
                    if (a.date > b.date) return -1;
                    if (a.date < b.date) return 1;
                    return 0;
                });
                return items;
            });
        return newslettersPromise;
    }

    var seasonDocPromises = {}; // in-memory only; keyed by start year, one fetch per season per page load

    // Resolves to the parsed Document of Results/S<year>-<year+1>/season.html,
    // or null if that season page doesn't exist / can't be fetched. Shared
    // by upcoming-meets.js and latest-news.js so the homepage only
    // downloads the current season page once.
    function fetchSeasonDoc(startYear) {
        if (seasonDocPromises[startYear]) {
            return seasonDocPromises[startYear];
        }
        seasonDocPromises[startYear] = fetch(seasonUrl(startYear))
            .then(function (resp) {
                if (!resp.ok) {
                    throw new Error("season page not found: " + startYear);
                }
                return resp.text();
            })
            .then(function (html) {
                return new DOMParser().parseFromString(html, "text/html");
            })
            .catch(function () {
                return null;
            });
        return seasonDocPromises[startYear];
    }

    var seasonFilesPromises = {}; // keyed by start year, one fetch per season per page load
    var seasonMetaPromises = {};

    // Resolves to [{ name, path }] for every file in a season's folders, from
    // /season-files.php (paths are relative to Results/S<year>-<year+1>/).
    // Resolves to [] if the listing can't be fetched -- callers just show less.
    function fetchSeasonFiles(startYear) {
        if (!seasonFilesPromises[startYear]) {
            seasonFilesPromises[startYear] = fetch("/season-files.php?season=S" + seasonLabel(startYear), { cache: "no-store" })
                .then(function (resp) {
                    if (!resp.ok) { throw new Error("no file list: " + startYear); }
                    return resp.json();
                })
                .then(function (data) {
                    return (data.files || []).map(function (p) {
                        return { name: p.split("/").pop(), path: p };
                    });
                })
                .catch(function () { return []; });
        }
        return seasonFilesPromises[startYear];
    }

    // Resolves to the parsed Results/S<year>-<year+1>/meets.json, or null.
    function fetchSeasonMeta(startYear) {
        if (!seasonMetaPromises[startYear]) {
            seasonMetaPromises[startYear] = fetch("/Results/S" + seasonLabel(startYear) + "/meets.json", { cache: "no-store" })
                .then(function (resp) {
                    if (!resp.ok) { throw new Error("no meets.json: " + startYear); }
                    return resp.json();
                })
                .catch(function () { return null; });
        }
        return seasonMetaPromises[startYear];
    }

    // Revision from a trailing _rN (Heat_Sheet_X_2026_10_18_r1.pdf -> 1), or
    // null. Same rule as Get-Revision in tools/SeasonFiles.ps1.
    function fileRevision(name) {
        var m = /_r(\d+)$/.exec(name.replace(/\.[^.]*$/, ""));
        return m ? parseInt(m[1], 10) : null;
    }

    // Which of several files is "newest": highest revision, then shorter
    // name, then alphabetical. Same rule as Select-NewestFile.
    function selectNewestFile(files) {
        return files.slice().sort(function (a, b) {
            var ra = fileRevision(a.name), rb = fileRevision(b.name);
            ra = ra === null ? -1 : ra;
            rb = rb === null ? -1 : rb;
            if (ra !== rb) { return rb - ra; }
            if (a.name.length !== b.name.length) { return a.name.length - b.name.length; }
            return a.name.toLowerCase() < b.name.toLowerCase() ? -1 : 1;
        })[0] || null;
    }

    function todayISO() {
        var d = new Date();
        var pad = function (n) { return String(n).padStart(2, "0"); };
        return d.getFullYear() + "-" + pad(d.getMonth() + 1) + "-" + pad(d.getDate());
    }

    return {
        EARLIEST_SEASON_START_YEAR: EARLIEST_SEASON_START_YEAR,
        currentSeasonStartYear: currentSeasonStartYear,
        seasonLabel: seasonLabel,
        seasonUrl: seasonUrl,
        escapeHtml: escapeHtml,
        toRootRelative: toRootRelative,
        todayISO: todayISO,
        fetchNewsletters: fetchNewsletters,
        fetchSeasonDoc: fetchSeasonDoc,
        fetchSeasonFiles: fetchSeasonFiles,
        fetchSeasonMeta: fetchSeasonMeta,
        fileRevision: fileRevision,
        selectNewestFile: selectNewestFile
    };
})();
