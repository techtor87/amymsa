// AMYMSA season page: builds the meet cards' file links, the "Downloads (All
// Files)" panel and the "High Point Standings" panel in the browser, so a new
// file dropped into a meet folder (or a new HiPoint.html) shows up with no
// regeneration step.
//
// Meet cards: see the "Meet cards" section below. Heat sheets show on a card
// until that meet's results are posted.
//
// Downloads: asks season-files.php (site root) for the season's files, falling
// back to the web server's directory listings (Apache autoindex) if that is
// unavailable. Files are bucketed by name using the same rules as
// tools/SeasonFiles.ps1 -- except the season's TeamTopTimes/ folder, whose
// per-team files are bucketed by their folder (their names are bare team
// codes). That folder is listed file by file rather than linked, because a
// link to the folder itself is a 403 on this host; each file is labelled with
// its team's name from team-codes.json (site root), the same map the generator
// reads -- if that fetch fails the labels fall back to the bare codes.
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
        // "<CODE>-TT.TXT": the per-team top-times naming, for the few that sit
        // loose at a season root instead of in the TeamTopTimes/ folder.
        if (/-TT$/i.test(name.replace(/\.[^.]*$/, ""))) { return "teamTopTimes"; }
        if (/^hipoint/i.test(name)) { return "hiPoint"; }
        if (/^results?[_ -]/i.test(name)) { return "results"; }
        return "other";
    }

    // The season's per-team top-times exports live one level down in
    // TeamTopTimes/. Their names are just a team code (BCY.pdf, AACM-TT.TXT),
    // so nothing in the name says what they are: they are classified by the
    // folder they sit in. Mirrors Test-TeamTopTimesFolder in
    // tools/SeasonFiles.ps1.
    function isTeamTopTimesPath(path) {
        return /^teamtoptimes\//i.test(path);
    }

    // The bucket a collected file belongs in: folder first, then the name
    // rules. Every file collected below carries the result as .kind.
    function pathKind(path, name) {
        return isTeamTopTimesPath(path) ? "teamTopTimes" : fileKind(name);
    }

    // TeamTopTimes.html is the hand-maintained index of the TeamTopTimes
    // folder. It is left out of Downloads because the panel now lists that
    // folder's files one by one, and because its extensionless URL collides
    // with the folder of the same name (the host then serves the folder, which
    // has listings off -- a 403).
    function isIgnored(name) {
        return /^\./.test(name) ||
            /^(season\.html|meets\.json|teamtoptimes\.html)$/i.test(name) ||
            /^thumbs\.db$/i.test(name);
    }

    function label(name) {
        return name.replace(/\.[^.]*$/, "").replace(/_/g, " ");
    }

    // The team code a TeamTopTimes/ file is named after: the name without its
    // extension and without a trailing "-TT" (SEWY-TT.TXT -> SEWY), upper-cased
    // for the lookup. Mirrors Get-TeamCode in tools/SeasonFiles.ps1.
    function teamCode(name) {
        return name.replace(/\.[^.]*$/, "").replace(/-TT$/i, "").toUpperCase();
    }

    // A Team Top Times file is named after the team's code, which on its own
    // says nothing to a reader, so team-codes.json turns it into a name. An
    // unmapped code keeps the label it would otherwise have.
    function fileLabel(f, names) {
        if ((f.kind || pathKind(f.path, f.name)) === "teamTopTimes" && names) {
            var name = names[teamCode(f.name)];
            if (name) { return name + " (" + teamCode(f.name) + ")"; }
        }
        return label(f.name);
    }

    // Team code -> team name. Shared with tools/Update-SeasonPage.ps1, which
    // reads the same file when it regenerates the fallback markup. Resolved
    // from the site root, like season-files.php above.
    var namesPromise = null;
    function loadTeamNames() {
        if (!namesPromise) {
            namesPromise = fetchText(new URL("../../team-codes.json", base).href)
                .then(function (text) { return JSON.parse(text).teams || {}; })
                .catch(function () { return {}; }); // no map: bare codes, as before
        }
        return namesPromise;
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
            // Dated meet folders, plus TeamTopTimes. Each folder is loaded with
            // its own catch below, so one unreadable folder (TeamTopTimes
            // usually is: listings are off) never fails the whole fallback.
            var subDirs = root.dirs.filter(function (d) {
                return /^\d{4}-\d{2}-\d{2}_/.test(d) || /^teamtoptimes$/i.test(d);
            });
            return Promise.all(subDirs.map(function (d) {
                return loadListing(d).then(function (l) {
                    l.files.forEach(function (n) {
                        if (!isIgnored(n)) { all.push({ name: n, path: d + "/" + n }); }
                    });
                }).catch(function () { /* an unreadable folder just contributes nothing */ });
            })).then(function () { return all; });
        });
    }

    // Fetched once and shared by the Downloads panel and the meet cards.
    var filesPromise = null;
    function collectFiles() {
        if (!filesPromise) {
            filesPromise = Promise.resolve().then(collectFromPhp).catch(collectFromListings)
                .then(function (all) {
                    return all.filter(function (f) { return !isIgnored(f.name); })
                        .map(function (f) {
                            f.kind = pathKind(f.path, f.name);
                            return f;
                        });
                });
        }
        return filesPromise;
    }

    var metaPromise = null;
    function loadMeta() {
        if (!metaPromise) {
            metaPromise = fetchText(new URL("meets.json", base).href).then(JSON.parse);
        }
        return metaPromise;
    }

    // Plain ordinal ordering, matching Sort-Ordinal in the generator. Path
    // breaks a tie on the name, which happens when the same filename exists in
    // two places in one season (a season root and its TeamTopTimes/ folder both
    // holding JOHN-TT.TXT); the generator's sort is unstable, so leaving that
    // tie open would order the two differently on each side.
    function byName(a, b) {
        if (a.name !== b.name) { return a.name < b.name ? -1 : 1; }
        return a.path < b.path ? -1 : (a.path > b.path ? 1 : 0);
    }

    function renderDownloads(files, names) {
        var html = "";
        CATEGORIES.forEach(function (cat) {
            var list = files.filter(function (f) {
                return (f.kind || pathKind(f.path, f.name)) === cat.kind;
            }).sort(byName);
            if (!list.length) { return; }
            html += '<details class="dl-category" open>' +
                "<summary>" + esc(cat.name) + " (" + list.length + ")</summary>" +
                '<ul class="downloads-list">' +
                list.map(function (f) {
                    return '<li><a href="' + esc(encodePath(f.path.replace(/\.html$/, ""))) + '">' + esc(fileLabel(f, names)) + "</a></li>";
                }).join("") +
                "</ul></details>";
        });
        return html;
    }

    function loadDownloads() {
        var target = document.getElementById("downloads-dynamic");
        if (!target) { return; }
        Promise.all([collectFiles(), loadTeamNames()]).then(function (r) {
            var files = r[0], names = r[1];
            if (!files.length) { return; } // listing unavailable: keep fallback
            target.innerHTML = renderDownloads(files, names);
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
    // Meet cards
    // ------------------------------------------------------------------
    // Rebuilds each card's .meet-card-links from the files in its meet folder,
    // following New-MeetCard in tools/Update-SeasonPage.ps1 (link kinds from
    // meets.json "cardLinks", newest revision wins, resultsFile / resultsLabel /
    // resultsNote / meetEventsLabel / extraLinks / linkTarget overrides), plus:
    //
    //   Heat sheets show until results are posted. A meet with no results file
    //   gets its newest heat sheet in the Results slot; once a results file
    //   lands, the heat sheet drops off the card (it stays in Downloads).
    //
    // Cards are matched to meets.json entries by position -- the generator
    // writes them in meets.json order. If the counts disagree (meets.json and
    // season.html out of step on the server), the cards are left as rendered.

    function revision(name) {
        var m = /_r(\d+)$/.exec(name.replace(/\.[^.]*$/, ""));
        return m ? parseInt(m[1], 10) : null;
    }

    function ordinal(a, b) { return a < b ? -1 : (a > b ? 1 : 0); }

    // Select-NewestFile: highest revision, then shorter name, then name.
    function selectNewest(list) {
        return list.slice().sort(function (a, b) {
            var ra = revision(a.name), rb = revision(b.name);
            ra = ra === null ? -1 : ra;
            rb = rb === null ? -1 : rb;
            if (ra !== rb) { return rb - ra; }
            if (a.name.length !== b.name.length) { return a.name.length - b.name.length; }
            return ordinal(a.name.toLowerCase(), b.name.toLowerCase());
        })[0];
    }

    function revLabel(baseLabel, name) {
        var r = revision(name);
        return r > 0 ? baseLabel + " r" + r : baseLabel;
    }

    function prop(obj, key) {
        return obj && Object.prototype.hasOwnProperty.call(obj, key) ? obj[key] : null;
    }

    function list(v) {
        return (Array.isArray(v) ? v : [v]).filter(function (x) { return x; });
    }

    function targetAttr(t) { return t ? ' target="' + esc(t) + '"' : ""; }

    // Extensionless URLs: .htaccess serves /x from x.html and 301s /x.html to /x.
    function hrefFor(path) { return esc(path.replace(/\.html$/, "").replace(/ /g, "%20")); }

    function groupByFolder(files) {
        var map = {};
        files.forEach(function (f) {
            var i = f.path.indexOf("/");
            if (i < 0) { return; } // season-root file, not a meet's
            if (isTeamTopTimesPath(f.path)) { return; } // not a meet folder
            var folder = f.path.slice(0, i);
            var kind = f.kind || pathKind(f.path, f.name);
            map[folder] = map[folder] || {};
            (map[folder][kind] = map[folder][kind] || []).push(f);
        });
        return map;
    }

    // Returns [{href, label, target, note}] -- note and extraLinks fields are
    // raw HTML authored in meets.json, exactly as the generator emits them.
    function buildLinks(meet, byKind, seasonKinds, defaultTarget) {
        var target = Object.prototype.hasOwnProperty.call(meet, "linkTarget") ? meet.linkTarget : defaultTarget;
        var kinds = list(prop(meet, "cardLinks"));
        if (!kinds.length) { kinds = seasonKinds; }

        var of = function (k) { return byKind[k] || []; };
        // Before 2021 results had one-off names that land in "other".
        var resultsCandidates = of("results").length ? of("results") : of("other");
        var resultsPosted = resultsCandidates.length > 0;
        var heatSheets = of("heatSheet");
        var heatSheetListed = kinds.indexOf("heatSheet") >= 0;

        function fileLink(f, label, note) {
            return { href: hrefFor(f.path), label: esc(label), target: target, note: note || "" };
        }
        function heatSheetLink() {
            var f = selectNewest(heatSheets);
            return fileLink(f, revLabel("Heat Sheet", f.name));
        }

        var links = [];
        kinds.forEach(function (kind) {
            switch (kind) {
                case "results":
                    if (resultsPosted) {
                        var pinned = prop(meet, "resultsFile");
                        var f = pinned ? resultsCandidates.filter(function (c) { return c.name === pinned; })[0] : null;
                        if (!f) { f = selectNewest(resultsCandidates); }
                        links.push({
                            href: hrefFor(f.path),
                            label: prop(meet, "resultsLabel") || esc(revLabel("Results", f.name)),
                            target: target,
                            note: prop(meet, "resultsNote") || ""
                        });
                    } else if (heatSheets.length && !heatSheetListed) {
                        links.push(heatSheetLink());
                    }
                    break;
                case "heatSheet":
                    if (!resultsPosted && heatSheets.length) { links.push(heatSheetLink()); }
                    break;
                case "meetEvents":
                    var events = of("meetEvents").slice().sort(byName);
                    var override = prop(meet, "meetEventsLabel");
                    events.forEach(function (e) {
                        var lbl = override || (events.length > 1
                            ? esc("Team Rep Meet File (" + e.name.replace(/\.[^.]*$/, "") + ")")
                            : "Team Rep Meet File");
                        links.push({ href: hrefFor(e.path), label: lbl, target: target, note: "" });
                    });
                    break;
                case "announcement":
                    of("announcement").slice().sort(byName).forEach(function (a) {
                        links.push(fileLink(a, "Meet Announcement"));
                    });
                    break;
            }
        });

        list(prop(meet, "extraLinks")).forEach(function (x) {
            var rendered = {
                href: prop(x, "href") || "",
                label: prop(x, "label") || "",
                target: Object.prototype.hasOwnProperty.call(x, "target") ? x.target : target,
                note: prop(x, "note") || ""
            };
            var at = prop(x, "at");
            if (typeof at === "number" && at >= 0 && at < links.length) { links.splice(at, 0, rendered); }
            else { links.push(rendered); }
        });

        return links;
    }

    function renderCardLinks(card, links) {
        var box = card.querySelector(".meet-card-links");
        if (!links.length) {
            if (box) { box.parentNode.removeChild(box); }
            return;
        }
        if (!box) {
            box = document.createElement("div");
            box.className = "meet-card-links";
            card.appendChild(box);
        }
        box.innerHTML = links.map(function (l) {
            return '<a href="' + l.href + '"' + targetAttr(l.target) + ">" + l.label + "</a>" + l.note;
        }).join("\n");
    }

    function loadMeetCards() {
        var cards = document.querySelectorAll(".meet-grid > .meet-card");
        if (!cards.length) { return; }
        Promise.all([loadMeta(), collectFiles()]).then(function (r) {
            var meta = r[0], files = r[1];
            if (!files.length) { return; } // listing unavailable: keep fallback
            var meets = meta.meets || [];
            if (meets.length !== cards.length) { return; } // out of step: keep fallback

            var seasonKinds = list(meta.cardLinks);
            if (!seasonKinds.length) { seasonKinds = ["announcement", "results", "meetEvents"]; }
            var defaultTarget = Object.prototype.hasOwnProperty.call(meta, "defaultLinkTarget") ? meta.defaultLinkTarget : "top";
            var byFolder = groupByFolder(files);

            meets.forEach(function (meet, i) {
                var card = cards[i];
                var folder = prop(meet, "folder");
                // No folder, or one not on the server: nothing to derive.
                if (!folder || !byFolder[folder]) { return; }
                // Generated cards carry data-folder; a mismatch means the page and
                // meets.json disagree about this card, so leave it alone.
                var cardFolder = card.getAttribute("data-folder");
                if (cardFolder && cardFolder !== folder) { return; }
                renderCardLinks(card, buildLinks(meet, byFolder[folder], seasonKinds, defaultTarget));
            });
        }).catch(function () { /* keep fallback */ });
    }

    // ------------------------------------------------------------------
    // Meet count pill
    // ------------------------------------------------------------------
    function loadMeetCount() {
        loadMeta().then(function (meta) {
            var n = meta.meets.length;
            var pills = document.querySelectorAll(".stats-strip .stat-pill");
            for (var i = 0; i < pills.length; i++) {
                if (/scheduled/i.test(pills[i].textContent)) {
                    pills[i].textContent = plural(n, "meet") + " scheduled";
                }
            }
        }).catch(function () { /* keep fallback */ });
    }

    window.AmymsaSeasonDynamic = { fileKind: fileKind, pathKind: pathKind, teamCode: teamCode, parseListing: parseListing, parseHighPoint: parseHighPoint, renderDownloads: renderDownloads, renderHighPoint: renderHighPoint, buildLinks: buildLinks, groupByFolder: groupByFolder };

    document.addEventListener("DOMContentLoaded", function () {
        loadMeetCards();
        loadDownloads();
        loadHighPoint();
        loadMeetCount();
    });
})();
