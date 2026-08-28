// AMYMSA site header: dropdown menu + mobile toggle.
// Shared by every page that includes the .site-header markup.
(function () {
    "use strict";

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
    });
})();
