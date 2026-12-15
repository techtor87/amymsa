// AMYMSA "Upcoming Meets" widget (homepage).
//
// Populates the #upcoming-meets section with the next two dated meets,
// read directly from the current season's Results/S<year>-<year+1>/season.html
// so there is a single source of truth for the schedule (no data duplicated
// here). It works by:
//   1. Getting which season folder is "current" from today's date, via
//      site-data.js (shared with header.js's nav so the two never disagree
//      about what "this season" means).
//   2. Fetching that season.html and reading data-start/data-end ISO date
//      attributes off each .meet-card article.
//   3. If fewer than two meets remain in that season, also checking next
//      season's folder (covers the summer gap and the tail end of a season).
//   4. Rendering the next two, or an off-season message if none are found.
//
// Requires site-data.js to run first (load it in a <script defer> tag
// before this one).
//
// IMPORTANT for future maintainers: when a new Results/S<year>-<year+1>/
// season.html is created, its .meet-card articles need a data-start="YYYY-MM-DD"
// attribute (and data-end="YYYY-MM-DD" for meets spanning more than one day,
// e.g. the Christmas Virtual meet or the Championship weekend) for this
// widget to find them. Cards without a data-start (e.g. the season-long
// 1650 Mail-In/Marathon/Iron-Person entry window) are intentionally skipped
// since they aren't a single dated meet.
//
// Each card may also carry data-deadline="YYYY-MM-DD" (generated from
// meets.json; defaults to 1 week before the meet start). When present it is
// shown on the homepage card as "All meet updates need to be submitted by ...".
// Virtual meets (location contains "Virtual") don't show that note.
//
// Heat sheets: once a meet's folder holds a Heat_Sheet_* file, the card links
// the newest one (highest _rN revision) and adds "All heat sheet corrections
// need to be submitted by 5:00 p.m. on Thursday, <date>", the Thursday before
// the meet's start (the deadline stated in the season page's footnotes).
// Files come from /season-files.php; the card's folder from its data-folder
// attribute, or failing that the meets.json entry with the same start date.
// If either lookup fails the card simply shows without the heat sheet.
(function () {
    "use strict";

    var esc = function (s) { return window.AmymsaSiteData.escapeHtml(s); };

    function parseMeets(doc, startYear) {
        if (!doc) {
            return [];
        }
        var cards = doc.querySelectorAll(".meet-card[data-start]");
        var meets = [];
        cards.forEach(function (card) {
            var start = card.getAttribute("data-start");
            var end = card.getAttribute("data-end") || start;
            var locationEl = card.querySelector(".meet-card-location");
            var badges = card.querySelectorAll(".badge");
            var schedule = Array.prototype.map
                .call(badges, function (b) { return b.textContent.trim(); })
                .join("; ");
            meets.push({
                start: start,
                end: end,
                deadline: card.getAttribute("data-deadline") || "",
                location: locationEl ? locationEl.textContent.trim() : "TBD",
                schedule: schedule,
                folder: card.getAttribute("data-folder") || "",
                startYear: startYear,
                heatSheet: null // { href, label }, filled in by addHeatSheets
            });
        });
        return meets;
    }

    function fetchSeasonMeets(startYear) {
        // Shared, cached fetch (site-data.js) -- latest-news.js reads the
        // same season page, so the homepage only downloads it once.
        return window.AmymsaSiteData.fetchSeasonDoc(startYear).then(function (doc) {
            return parseMeets(doc, startYear);
        });
    }

    // The Thursday strictly before the meet's start date, as YYYY-MM-DD.
    // A Sunday meet's deadline is 3 days earlier; a Thursday meet's is a week.
    function thursdayBefore(iso) {
        var d = new Date(iso + "T00:00:00");
        do { d.setDate(d.getDate() - 1); } while (d.getDay() !== 4);
        var pad = function (n) { return String(n).padStart(2, "0"); };
        return d.getFullYear() + "-" + pad(d.getMonth() + 1) + "-" + pad(d.getDate());
    }

    function encodePath(path) {
        return path.split("/").map(encodeURIComponent).join("/");
    }

    function folderFor(meet, meta) {
        if (meet.folder) { return meet.folder; }
        var match = ((meta && meta.meets) || []).filter(function (m) {
            return m.start === meet.start && m.folder;
        })[0];
        return match ? match.folder : "";
    }

    // Resolves once every meet that has a heat sheet has meet.heatSheet set.
    function addHeatSheets(meets) {
        var site = window.AmymsaSiteData;
        return Promise.all(meets.map(function (meet) {
            return Promise.all([site.fetchSeasonMeta(meet.startYear), site.fetchSeasonFiles(meet.startYear)])
                .then(function (r) {
                    var folder = folderFor(meet, r[0]);
                    if (!folder) { return; }
                    var sheets = r[1].filter(function (f) {
                        return f.path === folder + "/" + f.name && /^heat[_ -]?sheet/i.test(f.name);
                    });
                    var newest = site.selectNewestFile(sheets);
                    if (!newest) { return; }
                    var rev = site.fileRevision(newest.name);
                    meet.heatSheet = {
                        href: "/Results/S" + site.seasonLabel(meet.startYear) + "/" + encodePath(newest.path),
                        label: rev > 0 ? "Heat Sheet r" + rev : "Heat Sheet"
                    };
                });
        }));
    }

    function futureOnly(meets, today) {
        return meets
            .filter(function (m) { return m.end >= today; })
            .sort(function (a, b) {
                if (a.start < b.start) return -1;
                if (a.start > b.start) return 1;
                return 0;
            });
    }

    function formatDateRange(start, end) {
        var startDate = new Date(start + "T00:00:00");
        var longOpts = { month: "long", day: "numeric", year: "numeric" };
        if (!end || end === start) {
            return startDate.toLocaleDateString("en-US", longOpts);
        }
        var endDate = new Date(end + "T00:00:00");
        var sameMonthYear = startDate.getMonth() === endDate.getMonth() &&
            startDate.getFullYear() === endDate.getFullYear();
        if (sameMonthYear) {
            return startDate.toLocaleDateString("en-US", { month: "long" }) + " " +
                startDate.getDate() + "–" + endDate.getDate() + ", " + endDate.getFullYear();
        }
        return startDate.toLocaleDateString("en-US", longOpts) + " – " +
            endDate.toLocaleDateString("en-US", longOpts);
    }

    function formatDate(iso) {
        return new Date(iso + "T00:00:00").toLocaleDateString("en-US",
            { month: "long", day: "numeric", year: "numeric" });
    }

    function render(body, meets) {
        if (!meets.length) {
            body.innerHTML = '<p class="upcoming-meets-empty">Have a good summer. See you next season!</p>';
            return;
        }
        var html = '<div class="upcoming-meets-grid">';
        meets.forEach(function (m) {
            html += '<article class="upcoming-meet-card">' +
                '<div class="upcoming-meet-date">' + esc(formatDateRange(m.start, m.end)) + '</div>' +
                '<h3 class="upcoming-meet-location">' + esc(m.location) + '</h3>' +
                (m.schedule ? '<p class="upcoming-meet-schedule">' + esc(m.schedule) + '</p>' : '') +
                (m.deadline && !/virtual/i.test(m.location) ? '<p class="upcoming-meet-deadline">All meet updates need to be submitted by ' + esc(formatDate(m.deadline)) + '</p>' : '') +
                (m.heatSheet
                    ? '<p class="upcoming-meet-heatsheet"><a href="' + esc(m.heatSheet.href) + '" target="top">' + esc(m.heatSheet.label) + '</a></p>' +
                      '<p class="upcoming-meet-deadline">All heat sheet corrections need to be submitted by 5:00 p.m. on Thursday, ' +
                      esc(formatDate(thursdayBefore(m.start))) + '</p>'
                    : '') +
                '</article>';
        });
        html += '</div>';
        body.innerHTML = html;
    }

    // Render straight away, then again once any heat sheets are found, so a
    // slow or missing file listing never holds up the schedule itself.
    function show(body, meets) {
        render(body, meets);
        addHeatSheets(meets).then(function () {
            if (meets.some(function (m) { return m.heatSheet; })) { render(body, meets); }
        }).catch(function () { /* keep what's shown */ });
    }

    document.addEventListener("DOMContentLoaded", function () {
        var body = document.querySelector(".upcoming-meets-body");
        if (!body || !window.AmymsaSiteData) {
            return; // widget markup isn't on this page, or site-data.js didn't load
        }

        var today = window.AmymsaSiteData.todayISO();
        var nominalStartYear = window.AmymsaSiteData.currentSeasonStartYear();

        fetchSeasonMeets(nominalStartYear).then(function (currentMeets) {
            var upcoming = futureOnly(currentMeets, today);
            if (upcoming.length >= 2) {
                show(body, upcoming.slice(0, 2));
                return;
            }
            // Fewer than 2 meets left in the nominal season: also check
            // next season (summer off-season, or tail end of this one).
            fetchSeasonMeets(nominalStartYear + 1).then(function (nextMeets) {
                var combined = upcoming.concat(futureOnly(nextMeets, today));
                show(body, combined.slice(0, 2));
            });
        });
    });
})();
