pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import Caelestia.Config
import qs.components
import qs.components.containers
import qs.services

// A small window for browsing Wallhaven: type a search and press Enter, scroll the thumbnails, click one to
// download it and set it as the wallpaper. The searching and downloading is done by ~/.local/bin/wallhaven-browse,
// which reads the same ~/.config/caelestia/wallhaven.jsonc as wallhaven-fetch.
// Open or close it with:  qs -c caelestia ipc call wallhaven toggle
Scope {
    id: root

    property bool open: false
    property string status: ""
    property var results: []
    property string query: ""
    property int page: 1
    property int lastPage: 1
    property bool busy: false

    readonly property string helper: `${Quickshell.env("HOME")}/.local/bin/wallhaven-browse`

    function search(text: string, pageNumber: int): void {
        if (searcher.running)
            return;
        query = text;
        page = pageNumber;
        busy = true;
        status = pageNumber === 1 ? "Searching..." : status;
        searcher.command = [helper, "search", text, String(pageNumber)];
        searcher.running = true;
    }

    function pick(item: var): void {
        if (downloader.running)
            return;
        status = "Downloading " + item.id + "...";
        downloader.command = [helper, "get", item.id, item.path];
        downloader.running = true;
    }

    // The first time it opens, show what is popular right now
    onOpenChanged: {
        if (open && results.length === 0)
            search("", 1);
    }

    IpcHandler {
        function toggle(): void {
            root.open = !root.open;
        }

        target: "wallhaven"
    }

    Process {
        id: searcher

        stdout: StdioCollector {
            onStreamFinished: {
                root.busy = false;
                try {
                    const r = JSON.parse(text);
                    if (r.error) {
                        root.status = r.error;
                        return;
                    }
                    root.results = root.page === 1 ? r.results : root.results.concat(r.results);
                    root.lastPage = r.last_page;
                    root.status = root.results.length === 0 ? "No results" : "";
                } catch (e) {
                    root.status = "Could not read the results";
                }
            }
        }
    }

    Process {
        id: downloader

        stdout: StdioCollector {
            onStreamFinished: {
                const path = text.trim();
                if (path) {
                    Quickshell.execDetached(["caelestia", "wallpaper", "-f", path]);
                    root.status = "Wallpaper set";
                    root.open = false;
                } else {
                    root.status = "Download failed";
                }
            }
        }
    }

    LazyLoader {
        active: root.open

        StyledWindow {
            id: win

            screen: Quickshell.screens[0]
            name: "wallhaven"
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.exclusionMode: ExclusionMode.Ignore
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
            color: "transparent"
            surfaceFormat.opaque: false

            implicitWidth: 1000
            implicitHeight: 640

            Item {
                anchors.fill: parent
                focus: true

                Keys.onEscapePressed: root.open = false

                StyledRect {
                    anchors.fill: parent
                    radius: Tokens.rounding.extraLarge
                    color: Qt.alpha(Colours.palette.m3surface, 0.96)
                    border.width: 1
                    border.color: Qt.alpha(Colours.palette.m3outlineVariant, 0.3)
                }

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 14

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12

                        StyledRect {
                            Layout.fillWidth: true
                            implicitHeight: 46
                            radius: Tokens.rounding.full
                            color: Colours.palette.m3surfaceContainerHigh

                            TextInput {
                                id: input

                                anchors.fill: parent
                                anchors.leftMargin: 20
                                anchors.rightMargin: 20
                                verticalAlignment: TextInput.AlignVCenter
                                color: Colours.palette.m3onSurface
                                font.pointSize: 12
                                selectByMouse: true
                                clip: true

                                onAccepted: root.search(text, 1)
                                Component.onCompleted: forceActiveFocus()
                                Keys.onEscapePressed: root.open = false

                                Text {
                                    visible: input.text === ""
                                    anchors.verticalCenter: parent.verticalCenter
                                    text: "Search Wallhaven and press Enter"
                                    color: Colours.palette.m3outline
                                    font.pointSize: 12
                                }
                            }
                        }

                        StyledRect {
                            implicitWidth: 46
                            implicitHeight: 46
                            radius: Tokens.rounding.full
                            color: Colours.palette.m3surfaceContainerHigh

                            MaterialIcon {
                                anchors.centerIn: parent
                                text: "close"
                                color: Colours.palette.m3onSurface
                            }

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: root.open = false
                            }
                        }
                    }

                    StyledText {
                        Layout.fillWidth: true
                        visible: root.status !== ""
                        text: root.status
                        color: Colours.palette.m3onSurfaceVariant
                        font: Tokens.font.label.medium
                    }

                    GridView {
                        id: grid

                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        clip: true
                        cellWidth: width / 4
                        cellHeight: cellWidth * 0.62
                        model: root.results

                        // Loads the next page when you reach the bottom
                        onAtYEndChanged: {
                            if (atYEnd && root.results.length > 0 && root.page < root.lastPage && !root.busy)
                                root.search(root.query, root.page + 1);
                        }

                        delegate: Item {
                            id: cell

                            required property var modelData

                            width: grid.cellWidth
                            height: grid.cellHeight

                            ClippingRectangle {
                                anchors.fill: parent
                                anchors.margins: 6
                                radius: 14
                                color: Colours.palette.m3surfaceContainerHigh
                                scale: mouse.containsMouse ? 1.03 : 1

                                Behavior on scale {
                                    NumberAnimation {
                                        duration: 120
                                    }
                                }

                                Image {
                                    anchors.fill: parent
                                    asynchronous: true
                                    fillMode: Image.PreserveAspectCrop
                                    source: cell.modelData.thumb
                                }

                                StyledText {
                                    anchors.right: parent.right
                                    anchors.bottom: parent.bottom
                                    anchors.margins: 8
                                    text: cell.modelData.res
                                    color: "white"
                                    font: Tokens.font.label.small
                                    style: Text.Outline
                                    styleColor: "#99000000"
                                }
                            }

                            MouseArea {
                                id: mouse

                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: root.pick(cell.modelData)
                            }
                        }
                    }
                }
            }
        }
    }
}
