// AMYMSA "Latest Newsletters" widget (homepage).
//
// Shows the 2 most recently published newsletters, via site-data.js's
// fetchNewsletters() -- which reads them straight out of newsletters.html
// (the full archive) so there's a single source of truth, shared with the
// nav's own "Newsletters" dropdown (see header.js). Nothing is duplicated
// here. The date on each entry is only used for sorting, never displayed --
// the link text and URL shown are exactly what's in the archive.
//
// Requires site-data.js to run first (load it in a <script defer> tag
// before this one).
//
// IMPORTANT for future maintainers: add new newsletters to newsletters.html
// as usual, with a data-date attribute on the <li> (see the comment there).
// This file, header.js, and index.html don't need to change when a
// newsletter is added.
(function () {
    "use strict";

    function render(container, items) {
        if (!items.length) {
            container.innerHTML = '<p class="latest-newsletters-empty">No newsletters on file yet.</p>';
            return;
        }
        var html = "";
        items.forEach(function (item) {
            html += '<p class="latest-newsletter-item"><a href="' + item.href + '">' +
                window.AmymsaSiteData.escapeHtml(item.label) + "</a></p>";
        });
        container.innerHTML = html;
    }

    document.addEventListener("DOMContentLoaded", function () {
        var container = document.getElementById("latest-newsletters");
        if (!container) {
            return; // widget markup isn't on this page
        }
        if (!window.AmymsaSiteData) {
            container.innerHTML = '<p class="latest-newsletters-empty">' +
                'Unable to load newsletters right now &mdash; see the ' +
                '<a href="/newsletters.html">full archive</a>.</p>';
            return;
        }

        window.AmymsaSiteData.fetchNewsletters()
            .then(function (items) {
                render(container, items.slice(0, 2));
            })
            .catch(function () {
                container.innerHTML = '<p class="latest-newsletters-empty">' +
                    'Unable to load newsletters right now &mdash; see the ' +
                    '<a href="/newsletters.html">full archive</a>.</p>';
            });
    });
})();
