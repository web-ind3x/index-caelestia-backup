pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Settings for the desktop widgets, kept in ~/.config/caelestia/widgets.json (created with these defaults
// the first time the shell loads). Everything on the desktop reads from here, and the settings page writes here.
Singleton {
    id: root

    // Which cards are shown
    property alias clock: adapter.clock
    property alias calendarWeather: adapter.calendarWeather
    property alias system: adapter.system
    property alias media: adapter.media
    property alias visualiser: adapter.visualiser

    // 0..1: how strong the blur behind the cards is, and how solid the card background is
    property alias blur: adapter.blur
    property alias opacity: adapter.opacity

    FileView {
        id: file

        path: `${Quickshell.env("HOME")}/.config/caelestia/widgets.json`
        watchChanges: true

        onFileChanged: reload()
        onAdapterUpdated: writeAdapter()
        onLoadFailed: error => {
            if (error === FileViewError.FileNotFound)
                writeAdapter();
        }

        adapter: JsonAdapter {
            id: adapter

            property bool clock: true
            property bool calendarWeather: true
            property bool system: true
            property bool media: true
            property bool visualiser: true
            property real blur: 0.5
            property real opacity: 0.4
        }
    }
}
