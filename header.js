// AMYMSA site header: dropdown menu + mobile toggle, plus populating the
// date-driven nav sections (Current Season / Past Results / Newsletters).
// Shared by every page that includes the .site-header markup (via SSI:
// <!--#include virtual="/header.html" -->).
//
// Requires site-data.js to run first (load it in a <script defer> tag
// before this one -- with defer, execution order follows tag order).
(function () {
    "use strict";

    var PAST_SEASONS_SHOWN = 5;
    var NEWSLETTERS_SHOWN = 4;

    function closeAllSubmenus() {
        var openItems = document.querySelectorAll(".menu-item.is-open");
        for (var i = 0; i < openItems.length; i++) {
            openItems[i].classList.remove("is-open");
            var btn = openItems[i].querySelector(".menu-item-toggle");
            if (btn) {
                btn.setAttribute("aria-expanded", "false");
            }
        }
    }

    // Fills in the three nav sections whose targets depend on today's date
    // rather than being hand-maintained links. Each one degrades to the
    // static fallback already present in header.html if site-data.js
    // didn't load, or (for newsletters) if the fetch fails.
    function initDynamicNav() {
        var data = window.AmymsaSiteData;
        if (!data) {
            return; // site-data.js missing/blocked; static fallback links stay as-is
        }

        var currentYear = data.currentSeasonStartYear();

        var currentSeasonLink = document.getElementById("nav-current-season-link");
        if (currentSeasonLink) {
            currentSeasonLink.href = data.seasonUrl(currentYear);
            currentSeasonLink.textContent = data.seasonLabel(currentYear) + " Swim Meet Schedule & Results";
        }

        var pastResultsMenu = document.getElementById("nav-past-results-menu");
        if (pastResultsMenu) {
            var pastHtml = "";
            for (var i = 1; i <= PAST_SEASONS_SHOWN; i++) {
                var pastYear = currentYear - i;
                if (pastYear < data.EARLIEST_SEASON_START_YEAR) {
                    break;
                }
                pastHtml += '<li><a href="' + data.seasonUrl(pastYear) + '">' +
                    data.escapeHtml(data.seasonLabel(pastYear)) + " Season</a></li>";
            }
            if (pastHtml) {
                pastResultsMenu.insertAdjacentHTML("afterbegin", pastHtml);
            }
        }

        var newslettersMenu = document.getElementById("nav-newsletters-menu");
        if (newslettersMenu) {
            data.fetchNewsletters().then(function (items) {
                var newsHtml = "";
                items.slice(0, NEWSLETTERS_SHOWN).forEach(function (item) {
                    newsHtml += '<li><a href="' + item.href + '">' + data.escapeHtml(item.label) + "</a></li>";
                });
                if (newsHtml) {
                    newslettersMenu.insertAdjacentHTML("afterbegin", newsHtml);
                }
            }).catch(function () {
                // static "All Newsletters" fallback link already in the markup
            });
        }
    }

    document.addEventListener("DOMContentLoaded", function () {
        var menuToggle = document.querySelector(".menu-toggle");
        var siteMenu = document.getElementById("site-menu");

        if (menuToggle && siteMenu) {
            menuToggle.addEventListener("click", function () {
                var isOpen = siteMenu.classList.toggle("is-open");
                menuToggle.setAttribute("aria-expanded", isOpen ? "true" : "false");
                if (!isOpen) {
                    closeAllSubmenus();
                }
            });
        }

        var itemToggles = document.querySelectorAll(".menu-item-toggle");
        for (var i = 0; i < itemToggles.length; i++) {
            itemToggles[i].addEventListener("click", function (event) {
                event.stopPropagation();
                var item = this.closest(".menu-item");
                if (!item) {
                    return;
                }
                var wasOpen = item.classList.contains("is-open");
                closeAllSubmenus();
                if (!wasOpen) {
                    item.classList.add("is-open");
                    this.setAttribute("aria-expanded", "true");
                }
            });
        }

        // Clicking anywhere outside the menu closes any open dropdown.
        document.addEventListener("click", function (event) {
            if (!siteMenu || !siteMenu.contains(event.target)) {
                closeAllSubmenus();
            }
        });

        // Escape closes dropdowns and the mobile menu.
        document.addEventListener("keydown", function (event) {
            if (event.key === "Escape") {
                closeAllSubmenus();
                if (siteMenu) {
                    siteMenu.classList.remove("is-open");
                }
                if (menuToggle) {
                    menuToggle.setAttribute("aria-expanded", "false");
                }
            }
        });

        initDynamicNav();
    });
})();
