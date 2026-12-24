pragma Singleton

import QtQuick
import Quickshell

// Whether the notch should peek down even though apps are open: the pointer is in the dashboard's
// top-edge zone, or over the notch itself, or just left either of them a moment ago
Singleton {
    id: root

    property bool zone
    property bool pill
    property bool lingering
    // When the pill last opened the dashboard (ms), so the drawers code can give it a moment to slide open
    property real openedAt: 0
    readonly property bool peek: zone || pill || lingering

    function linger(): void {
        lingering = true;
        lingerTimer.restart();
    }

    onZoneChanged: if (!zone)
        linger()
    onPillChanged: if (!pill)
        linger()

    Timer {
        id: lingerTimer

        interval: 700
        onTriggered: root.lingering = false
    }
}
