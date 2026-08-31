// AMYMSA "Latest Newsletters" widget (homepage).
//
// Shows the 2 most recently published newsletters. Reads them straight out
// of newsletters.html (the full archive) so there's a single source of
// truth -- nothing is duplicated here. Each <li> in newsletters.html's
// archive carries a data-date="YYYY-MM-DD" attribute; this widget sorts by
// that and takes the top 2. The date is only used for sorting, never
// displayed -- the link text and URL shown are exactly what's in the
// archive.
//
// IMPORTANT for future maintainers: add new newsletters to newsletters.html
// as usual, with a data-date attribute on the <li> (see the comment there).
// This file and index.html don't need to change when a newsletter is added.
(function () {
    "use strict";

    function escapeHtml(str) {
        var div = document.createElement("div");
        div.textContent = str;
        return div.innerHTML;
    }

    function render(container, items) {
        if (!items.length) {
            container.innerHTML = '<p class="latest-newsletters-empty">No newsletters on file yet.</p>';
            return;
        }
        var html = "";
        items.forEach(function (item) {
            html += '<p class="latest-newsletter-item"><a href="' + item.href + '">' +
                escapeHtml(item.label) + "</a></p>";
        });
        container.innerHTML = html;
    }

    document.addEventListener("DOMContentLoaded", function () {
        var container = document.getElementById("latest-newsletters");
        if (!container) {
            return; // widget markup isn't on this page
        }

        fetch("newsletters.html")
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
                        href: a.getAttribute("href"),
                        label: a.textContent.trim()
                    };
                });
                items.sort(function (a, b) {
                    if (a.date > b.date) return -1;
                    if (a.date < b.date) return 1;
                    return 0;
                });
                render(container, items.slice(0, 2));
            })
            .catch(function () {
                container.innerHTML = '<p class="latest-newsletters-empty">' +
                    'Unable to load newsletters right now &mdash; see the ' +
                    '<a href="./newsletters.html">full archive</a>.</p>';
            });
    });
})();
