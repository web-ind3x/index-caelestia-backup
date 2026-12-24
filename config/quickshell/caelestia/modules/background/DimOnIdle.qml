pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Wayland

// Dims the backlight after a short idle time and puts it back on the first input. It runs on its own
// IdleMonitor, so it does not touch the shell's idle settings (the lock and screen-off timeouts keep
// working as they are). Video playback and anything else that inhibits idle also stops the dimming.
// The saving and restoring is done by ~/.local/bin/backlight-dim, which the lid binds use too, so the two
// share one saved brightness.
Scope {
    id: root

    // Seconds without input before dimming, and how dim it gets (percent of full brightness)
    readonly property int timeout: 120
    readonly property int level: 15

    readonly property string helper: `${Quickshell.env("HOME")}/.local/bin/backlight-dim`

    IdleMonitor {
        timeout: root.timeout
        respectInhibitors: true

        onIsIdleChanged: {
            if (isIdle)
                Quickshell.execDetached([root.helper, "save", String(root.level)]);
            else
                Quickshell.execDetached([root.helper, "restore"]);
        }
    }

    // If the shell restarts while the screen is dimmed, bring the brightness back
    Component.onCompleted: Quickshell.execDetached([helper, "restore"])
}
