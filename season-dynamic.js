// AMYMSA season page: builds the "Downloads (All Files)" and "High Point
// Standings" panels in the browser, so a new file dropped into a meet folder
// (or a new HiPoint.html) shows up with no regeneration step.
//
// Downloads: asks season-files.php (site root) for the season's files, falling
// back to the web server's directory listings (Apache autoindex) if that is
// unavailable. Files are bucketed by name using the same rules as
// tools/SeasonFiles.ps1.
// High Point: fetches HiPoint.html (the meet software's export) from the season
// folder and renders its age-group tables.
//
// Both panels ship with server-rendered markup (tools/Update-SeasonPage.ps1)
// inside #downloads-dynamic / #hipoint-dynamic. That markup is the fallback:
// it is only replaced when the fetch succeeds and yields something, so if
// directory listing is disabled on the host the page still shows the last
// generated lists.
(function () {
    "use strict";

    var base = new URL(".", window.location.href); // the season folder

    var CATEGORIES = [
        { name: "Announcements", kind: "announcement" },
        { name: "Heat Sheets", kind: "heatSheet" },
        { name: "Meet Event Files (Team Rep)", kind: "meetEvents" },
        { name: "Meet Results", kind: "results" },
        { name: "Top Ten Times", kind: "topTen" },
        { name: "Team Top Times", kind: "teamTopTimes" },
        { name: "High Point", kind: "hiPoint" },
        { name: "Other Files", kind: "other" }
    ];

    function esc(s) {
        return String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;")
            .replace(/>/g, "&gt;").replace(/"/g, "&quot;");
    }

    function plural(n, word) {
        return n + " " + word + (n === 1 ? "" : "s");
    }

    function fetchText(url) {
        return fetch(url, { cache: "no-store" }).then(function (r) {
            if (!r.ok) { throw new Error(url + " -> " + r.status); }
            return r.text();
        });
    }

    // ------------------------------------------------------------------
    // Downloads
    // ------------------------------------------------------------------

    // Same buckets as Get-FileKind in tools/SeasonFiles.ps1 (case-insensitive).
    function fileKind(name) {
        if (/^heat[_ -]?sheet/i.test(name)) { return "heatSheet"; }
        if (/^meet[_ -]?events/i.test(name) || /^team[_ ]?lite[_ ]?meet/i.test(name)) { return "meetEvents"; }
        if (/announcement/i.test(name)) { return "announcement"; }
        if (/^top[_ ]?(times|10swims|tentimes)/i.test(name) || /^TT-/i.test(name)) { return "topTen"; }
        if (/^teamtoptimes/i.test(name)) { return "teamTopTimes"; }
        if (/^hipoint/i.test(name)) { return "hiPoint"; }
        if (/^results?[_ -]/i.test(name)) { return "results"; }
        return "other";
    }

    function isIgnored(name) {
        return /^\./.test(name) || /^(season\.html|meets\.json)$/i.test(name);
    }

    function label(name) {
        return name.replace(/\.[^.]*$/, "").replace(/_/g, " ");
    }

    // Parse an Apache autoindex page into {files: [...], dirs: [...]} of
    // decoded names. Sort links (?C=N;O=D), the parent link and absolute links
    // are skipped.
    function parseListing(html) {
        var doc = new DOMParser().parseFromString(html, "text/html");
        var files = [], dirs = [];
        doc.querySelectorAll("a[href]").forEach(function (a) {
            var href = a.getAttribute("href");
            if (!href || href.charAt(0) === "?" || href.charAt(0) === "/" ||
                href.charAt(0) === "#" || /^[a-z][a-z0-9+.-]*:/i.test(href) ||
                href.indexOf("../") === 0) {
                return;
            }
            var decoded;
            try { decoded = decodeURIComponent(href); } catch (e) { decoded = href; }
            if (decoded.slice(-1) === "/") { dirs.push(decoded.slice(0, -1)); }
            else { files.push(decoded); }
        });
        return { files: files, dirs: dirs };
    }

    function encodePath(path) {
        return path.split("/").map(encodeURIComponent).join("/");
    }

    function loadListing(relDir) {
        var url = new URL(relDir ? encodePath(relDir) + "/" : ".", base).href;
        return fetchText(url).then(parseListing);
    }

    // Preferred source: season-files.php (works whether or not the host serves
    // directory listings). Returns [{name, path}] or throws.
    function collectFromPhp() {
        var m = /\/(S\d{4}-\d{4})\//.exec(window.location.pathname);
        if (!m) { throw new Error("season not in URL"); }
        var url = new URL("../../season-files.php?season=" + m[1], base).href;
        return fetchText(url).then(function (text) {
            var list = JSON.parse(text).files;
            return list.map(function (p) {
                return { name: p.split("/").pop(), path: p };
            });
        });
    }

    // Fallback source: Apache directory listings, if the host has them on.
    function collectFromListings() {
        return loadListing("").then(function (root) {
            var all = [];
            root.files.forEach(function (n) {
                if (!isIgnored(n)) { all.push({ name: n, path: n }); }
            });
            var meetDirs = root.dirs.filter(function (d) { return /^\d{4}-\d{2}-\d{2}_/.test(d); });
            return Promise.all(meetDirs.map(function (d) {
                return loadListing(d).then(function (l) {
                    l.files.forEach(function (n) {
                        if (!isIgnored(n)) { all.push({ name: n, path: d + "/" + n }); }
                    });
                }).catch(function () { /* an unreadable folder just contributes nothing */ });
            })).then(function () { return all; });
        });
    }

    function collectFiles() {
        return Promise.resolve().then(collectFromPhp).catch(collectFromListings)
            .then(function (all) {
                return all.filter(function (f) { return !isIgnored(f.name); });
            });
    }

    // Plain ordinal ordering, matching Sort-Ordinal in the generator.
    function byName(a, b) {
        return a.name < b.name ? -1 : (a.name > b.name ? 1 : 0);
    }

    function renderDownloads(files) {
        var html = "";
        CATEGORIES.forEach(function (cat) {
            var list = files.filter(function (f) { return fileKind(f.name) === cat.kind; }).sort(byName);
            if (!list.length) { return; }
            html += '<details class="dl-category" open>' +
                "<summary>" + esc(cat.name) + " (" + list.length + ")</summary>" +
                '<ul class="downloads-list">' +
                list.map(function (f) {
                    return '<li><a href="' + esc(encodePath(f.path)) + '">' + esc(label(f.name)) + "</a></li>";
                }).join("") +
                "</ul></details>";
        });
        return html;
    }

    function loadDownloads() {
        var target = document.getElementById("downloads-dynamic");
        if (!target) { return; }
        collectFiles().then(function (files) {
            if (!files.length) { return; } // listing unavailable: keep fallback
            target.innerHTML = renderDownloads(files);
        }).catch(function () { /* keep fallback */ });
    }

    // ------------------------------------------------------------------
    // High Point
    // ------------------------------------------------------------------

    // HiPoint.html is the meet software's export: free text, then for each
    // group a "Female Age Group = 18-19" line followed by a <table>.
    function parseHighPoint(text) {
        var upd = /UPDATED\s+([A-Za-z]+\s+\d{1,2},\s+\d{4})/i.exec(text);
        var groups = [];
        var rx = /(Female|Male)\s+Age\s+Group\s*=\s*([^\r\n<]+?)\s*(<table[\s\S]*?<\/table>)/gi;
        var m;
        while ((m = rx.exec(text)) !== null) {
            var doc = new DOMParser().parseFromString(m[3], "text/html");
            var headers = Array.prototype.map.call(doc.querySelectorAll("th"),
                function (th) { return th.textContent.trim(); });
            var rows = Array.prototype.map.call(doc.querySelectorAll("tbody tr"), function (tr) {
                return Array.prototype.map.call(tr.querySelectorAll("td"),
                    function (td) { return td.textContent.trim(); });
            });
            var g = m[1].toLowerCase();
            groups.push({
                gender: g.charAt(0).toUpperCase() + g.slice(1),
                age: m[2].trim(),
                headers: headers,
                rows: rows
            });
        }
        return { updated: upd ? upd[1] : null, groups: groups };
    }

    function countSwimmers(groups) {
        return groups.reduce(function (n, g) { return n + g.rows.length; }, 0);
    }

    function renderHighPoint(hp) {
        var html = hp.updated ? "<p>Updated: " + esc(hp.updated) + "</p>" : "";
        var genders = [];
        hp.groups.forEach(function (g) { if (genders.indexOf(g.gender) < 0) { genders.push(g.gender); } });
        genders.forEach(function (gender) {
            var groups = hp.groups.filter(function (g) { return g.gender === gender; });
            html += '<details class="hp-gender-group" open>' +
                "<summary>" + esc(gender) + " Age Groups (" + plural(groups.length, "group") + ", " +
                plural(countSwimmers(groups), "swimmer") + ")</summary>" +
                '<div class="hp-gender-body">';
            groups.forEach(function (g) {
                html += '<details class="hp-age-group">' +
                    "<summary>Ages " + esc(g.age) + " (" + plural(g.rows.length, "swimmer") + ")</summary>" +
                    '<table class="season-table"><thead><tr>' +
                    g.headers.map(function (h) { return "<th>" + esc(h) + "</th>"; }).join("") +
                    "</tr></thead><tbody>" +
                    g.rows.map(function (r) {
                        return "<tr>" + r.map(function (c) { return "<td>" + esc(c) + "</td>"; }).join("") + "</tr>";
                    }).join("") +
                    "</tbody></table></details>";
            });
            html += "</div></details>";
        });
        return html;
    }

    function setStatPills(hp) {
        var pills = document.querySelectorAll(".stats-strip .stat-pill");
        for (var i = 0; i < pills.length; i++) {
            if (/High Point/i.test(pills[i].textContent)) {
                pills[i].innerHTML = esc(plural(hp.groups.length, "High Point age group")) +
                    " &middot; " + esc(plural(countSwimmers(hp.groups), "swimmer"));
            }
        }
    }

    function loadHighPoint() {
        var target = document.getElementById("hipoint-dynamic");
        if (!target) { return; }
        fetchText(new URL("HiPoint.html", base).href).then(function (text) {
            var hp = parseHighPoint(text);
            if (!hp.groups.length) { return; } // not the expected format: keep fallback
            target.innerHTML = renderHighPoint(hp);
            setStatPills(hp);
        }).catch(function () { /* keep fallback */ });
    }

    // ------------------------------------------------------------------
    // Meet count pill
    // ------------------------------------------------------------------
    function loadMeetCount() {
        fetchText(new URL("meets.json", base).href).then(function (text) {
            var n = JSON.parse(text).meets.length;
            var pills = document.querySelectorAll(".stats-strip .stat-pill");
            for (var i = 0; i < pills.length; i++) {
                if (/scheduled/i.test(pills[i].textContent)) {
                    pills[i].textContent = plural(n, "meet") + " scheduled";
                }
            }
        }).catch(function () { /* keep fallback */ });
    }

    window.AmymsaSeasonDynamic = { fileKind: fileKind, parseListing: parseListing, parseHighPoint: parseHighPoint, renderDownloads: renderDownloads, renderHighPoint: renderHighPoint };

    document.addEventListener("DOMContentLoaded", function () {
        loadDownloads();
        loadHighPoint();
        loadMeetCount();
    });
})();
