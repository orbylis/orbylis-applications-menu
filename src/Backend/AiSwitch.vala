/*
 * SPDX-License-Identifier: GPL-3.0-or-later
 * SPDX-FileCopyrightText: 2026 Orbylis Desktop
 */

/**
 * The global per-user AI switch (AI Settings). While it is off, launchers whose desktop file says
 * X-Orbylis-RequiresAI=true are left out, so the menu shows no trace of them. A missing schema counts as on.
 */
namespace AiSwitch {
    private GLib.Settings? settings = null;
    private bool looked = false;

    public bool enabled () {
        if (!looked) {
            looked = true;
            var source = SettingsSchemaSource.get_default ();
            if (source != null && source.lookup ("org.orbylis.ai", true) != null) {
                settings = new GLib.Settings ("org.orbylis.ai");
            }
        }
        return settings == null || settings.get_boolean ("enabled");
    }

    public bool hides (GLib.DesktopAppInfo app) {
        return app.has_key ("X-Orbylis-RequiresAI") && app.get_boolean ("X-Orbylis-RequiresAI") && !enabled ();
    }
}
