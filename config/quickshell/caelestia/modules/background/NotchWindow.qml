pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Wayland
import Caelestia.Config
import qs.components
import qs.components.containers
import qs.services

// Its own small overlay at the top centre of each screen. The window keeps a fixed size so the pill can
// grow and shrink inside it without the compositor resizing a surface every frame, and the mask limits
// input to the pill itself, so the rest of the window is click-through.
Variants {
    model: Screens.screens

    StyledWindow {
        id: win

        required property ShellScreen modelData

        screen: modelData
        name: "notchpill"
        WlrLayershell.exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Top
        color: "transparent"
        surfaceFormat.opaque: false
        mask: Region {
            item: hit
        }

        anchors.top: true
        margins.top: 8
        implicitWidth: 640
        implicitHeight: 60

        // The only part of the window that takes input: the pill's own box while it is showing, nothing otherwise
        Item {
            id: hit

            x: pill.x
            y: pill.y
            width: pill.shouldShow ? pill.width : 0
            height: pill.shouldShow ? pill.height : 0
        }

        NotchPill {
            id: pill

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            screen: win.modelData
        }
    }
}
