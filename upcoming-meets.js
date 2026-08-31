// AMYMSA "Upcoming Meets" widget (homepage).
//
// Populates the #upcoming-meets section with the next two dated meets,
// read directly from the current season's Results/S<year>-<year+1>/season.html
// so there is a single source of truth for the schedule (no data duplicated
// here). It works by:
//   1. Computing which season folder is "current" from today's date
//      (swim seasons run September through April).
//   2. Fetching that season.html and reading data-start/data-end ISO date
//      attributes off each .meet-card article.
//   3. If fewer than two meets remain in that season, also checking next
//      season's folder (covers the summer gap and the tail end of a season).
//   4. Rendering the next two, or an off-season message if none are found.
//
// IMPORTANT for future maintainers: when a new Results/S<year>-<year+1>/
// season.html is created, its .meet-card articles need a data-start="YYYY-MM-DD"
// attribute (and data-end="YYYY-MM-DD" for meets spanning more than one day,
// e.g. the Christmas Virtual meet or the Championship weekend) for this
// widget to find them. Cards without a data-start (e.g. the season-long
// 1650 Mail-In/Marathon/Iron-Person entry window) are intentionally skipped
// since they aren't a single dated meet.
(function () {
    "use strict";

    function pad(n) {
        return String(n).padStart(2, "0");
    }

    function todayISO() {
        var d = new Date();
        return d.getFullYear() + "-" + pad(d.getMonth() + 1) + "-" + pad(d.getDate());
    }

    function seasonUrl(startYear) {
        return "Results/S" + startYear + "-" + (startYear + 1) + "/season.html";
    }

    function parseMeets(html) {
        var doc = new DOMParser().parseFromString(html, "text/html");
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
                location: locationEl ? locationEl.textContent.trim() : "TBD",
                schedule: schedule
            });
        });
        return meets;
    }

    function fetchSeasonMeets(startYear) {
        return fetch(seasonUrl(startYear))
            .then(function (resp) {
                if (!resp.ok) {
                    throw new Error("season page not found: " + startYear);
                }
                return resp.text();
            })
            .then(parseMeets)
            .catch(function () {
                return [];
            });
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

    function escapeHtml(str) {
        var div = document.createElement("div");
        div.textContent = str;
        return div.innerHTML;
    }

    function render(body, meets) {
        if (!meets.length) {
            body.innerHTML = '<p class="upcoming-meets-empty">Have a good summer. See you next season!</p>';
            return;
        }
        var html = '<div class="upcoming-meets-grid">';
        meets.forEach(function (m) {
            html += '<article class="upcoming-meet-card">' +
                '<div class="upcoming-meet-date">' + escapeHtml(formatDateRange(m.start, m.end)) + '</div>' +
                '<h3 class="upcoming-meet-location">' + escapeHtml(m.location) + '</h3>' +
                (m.schedule ? '<p class="upcoming-meet-schedule">' + escapeHtml(m.schedule) + '</p>' : '') +
                '</article>';
        });
        html += '</div>';
        body.innerHTML = html;
    }

    document.addEventListener("DOMContentLoaded", function () {
        var body = document.querySelector(".upcoming-meets-body");
        if (!body) {
            return; // widget markup isn't on this page
        }

        var today = todayISO();
        var now = new Date();
        // Swim seasons run September - April and are named
        // "S<startYear>-<startYear+1>". From September on, the current
        // season started this calendar year; before that, it started
        // last calendar year.
        var nominalStartYear = now.getMonth() >= 8 ? now.getFullYear() : now.getFullYear() - 1;

        fetchSeasonMeets(nominalStartYear).then(function (currentMeets) {
            var upcoming = futureOnly(currentMeets, today);
            if (upcoming.length >= 2) {
                render(body, upcoming.slice(0, 2));
                return;
            }
            // Fewer than 2 meets left in the nominal season: also check
            // next season (summer off-season, or tail end of this one).
            fetchSeasonMeets(nominalStartYear + 1).then(function (nextMeets) {
                var combined = upcoming.concat(futureOnly(nextMeets, today));
                render(body, combined.slice(0, 2));
            });
        });
    });
})();
