// AMYMSA season hub pages: tab switcher for Schedule / High Point / Downloads.
(function () {
    "use strict";

    document.addEventListener("DOMContentLoaded", function () {
        var tabList = document.querySelector(".season-tabs");
        if (!tabList) {
            return;
        }

        var buttons = tabList.querySelectorAll(".tab-button");

        function activate(button) {
            var panelId = button.getAttribute("aria-controls");
            var panel = document.getElementById(panelId);
            if (!panel) {
                return;
            }
            for (var i = 0; i < buttons.length; i++) {
                buttons[i].setAttribute("aria-selected", "false");
                var otherPanel = document.getElementById(buttons[i].getAttribute("aria-controls"));
                if (otherPanel) {
                    otherPanel.classList.remove("is-active");
                }
            }
            button.setAttribute("aria-selected", "true");
            panel.classList.add("is-active");
        }

        for (var i = 0; i < buttons.length; i++) {
            buttons[i].addEventListener("click", function () {
                activate(this);
            });
        }
    });
})();
