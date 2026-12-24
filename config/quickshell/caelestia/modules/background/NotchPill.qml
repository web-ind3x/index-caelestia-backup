pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import Caelestia.Components
import Caelestia.Config
import Caelestia.Services
import qs.components
import qs.services

// Dynamic-island style pill: just the time on its own, and while something plays it grows to show
// the cover, the title and live bars. It only hangs down while the workspace has no tiled windows,
// and slides back up out of sight when an app is open (or `suppressed` is set, which is what the
// dashboard hook will use later).
Item {
    id: root

    // The screen this pill is on, used to check whether apps are open on it
    property var screen
    // Set from outside to tuck the pill away, for example while the dashboard is open
    property bool suppressed: false

    readonly property var player: Players.active
    readonly property bool playing: player?.isPlaying === true
    readonly property string title: player?.trackTitle ?? ""
    readonly property string artist: player?.trackArtist ?? ""

    // No tiled windows on this monitor's workspace (floating ones leave the desktop visible)
    readonly property bool emptyWorkspace: Hypr.monitorFor(screen)?.activeWorkspace?.toplevels?.values.every(t => t.lastIpcObject?.floating) ?? true
    // The dashboard of this screen is open: the notch tucks away while it is
    readonly property bool dashboardOpen: ShellState.forScreen(screen)?.dashboard ?? false
    readonly property bool shouldShow: (emptyWorkspace || NotchState.peek) && !suppressed && !dashboardOpen

    // Keep the music section up for a while after pausing, so the play button stays reachable
    property bool holdMedia: false
    readonly property bool showMedia: (playing || holdMedia) && title !== ""

    // Eased 0..1 values so things slide and grow instead of snapping
    property real showProg: shouldShow ? 1 : 0
    property real mediaProg: showMedia ? 1 : 0

    onPlayingChanged: {
        if (playing) {
            holdMedia = false;
            holdTimer.stop();
        } else {
            spectrum = Array(barCount).fill(0.2);
            if (player) {
                holdMedia = true;
                holdTimer.restart();
            }
        }
    }

    readonly property int barCount: 8
    property var spectrum: Array(barCount).fill(0.2)
    property real phase: 0

    // Groups the full spectrum down to the few bars the pill has room for, taking the peak of each
    // group so a quiet band next to a loud one doesn't vanish
    function sampleSpectrum(values: var, count: int): var {
        const bars = [];
        for (let i = 0; i < count; i++)
            bars.push(0);
        if (!values || values.length === 0)
            return bars;

        const step = values.length / count;
        for (let i = 0; i < count; i++) {
            const start = Math.floor(i * step);
            const end = Math.max(start + 1, Math.floor((i + 1) * step));
            let peak = 0;
            for (let j = start; j < end && j < values.length; j++)
                peak = Math.max(peak, values[j]);
            bars[i] = peak;
        }
        return bars;
    }

    // Stands in for the spectrum while the analyser has nothing to report yet (it takes about a second
    // to warm up when it starts cold), so the bars always move while something plays
    function placeholderSpectrum(count: int): var {
        const bars = [];
        for (let i = 0; i < count; i++) {
            const wave = 0.5 + 0.32 * Math.sin(root.phase * (1 + i * 0.19) + i * 1.7) + 0.18 * Math.sin(root.phase * (2.2 + i * 0.11) + i * 0.7);
            bars.push(0.25 + 0.4 * wave);
        }
        return bars;
    }

    // A downward drag that starts on the pill opens the dashboard, which then takes the pill's place
    readonly property var shellState: ShellState.forScreen(screen)
    property real pressY: 0

    HoverHandler {
        onHoveredChanged: NotchState.pill = hovered
    }

    MouseArea {
        anchors.fill: parent
        onPressed: mouse => { console.log("notch: pressed"); root.pressY = mouse.y }
        onPositionChanged: mouse => {
            if (pressed && mouse.y - root.pressY > 16 && root.shellState && !root.shellState.dashboard) {
                console.log("notch: opening dashboard");
                NotchState.openedAt = Date.now();
                root.shellState.dashboard = true;
            }
        }
    }

    implicitWidth: row.implicitWidth + Tokens.padding.large * 2
    implicitHeight: row.implicitHeight + Tokens.padding.small * 2

    visible: showProg > 0
    opacity: showProg
    transform: Translate {
        y: -(root.height + 12) * (1 - root.showProg)
    }

    Behavior on showProg {
        Anim {}
    }

    Behavior on mediaProg {
        Anim {}
    }

    // Capture audio only while something is playing and the pill is actually on screen
    ServiceRef {
        service: root.playing && root.shouldShow ? Audio.cava : null
    }

    Timer {
        id: holdTimer

        interval: 20000
        onTriggered: root.holdMedia = false
    }

    Timer {
        interval: 40
        repeat: true
        running: root.playing && root.shouldShow
        onTriggered: {
            root.phase += 0.16;
            const real = root.sampleSpectrum(Audio.cava.values, root.barCount);
            let peak = 0;
            for (const v of real)
                peak = Math.max(peak, v);
            root.spectrum = peak > 0.03 ? real : root.placeholderSpectrum(root.barCount);
        }
    }

    StyledRect {
        anchors.fill: parent
        radius: Tokens.rounding.full
        color: Qt.alpha(Colours.palette.m3surface, 0.5)
        border.color: Qt.alpha(Colours.palette.m3outlineVariant, 0.5)
	border.width: 0
    }

    RowLayout {
        id: row

        anchors.centerIn: parent
        spacing: Tokens.spacing.large

        StyledText {
            Layout.alignment: Qt.AlignVCenter
            text: `${Time.hourStr}:${Time.minuteStr}`
            color: Colours.palette.m3primary
            font: Tokens.font.clock.size(Tokens.font.title.medium.pointSize).weight(Font.Bold).build()
        }

        // Thin divider between the clock and the music, fading in with it
        Item {
            visible: root.mediaProg > 0
            Layout.alignment: Qt.AlignVCenter
            implicitWidth: 1
            implicitHeight: 18
            opacity: root.mediaProg

            // Written out as a fixed size, so nothing can stretch it
            Rectangle {
                x: 0
                y: 0
                width: 1
                height: 18
                color: Colours.palette.m3outlineVariant
            }
        }

        // The width follows the music section's own, so the pill stretches open as it appears
        Item {
            visible: root.mediaProg > 0
            Layout.alignment: Qt.AlignVCenter
            implicitWidth: media.implicitWidth * root.mediaProg
            implicitHeight: media.implicitHeight
            opacity: root.mediaProg
            clip: true

            RowLayout {
                id: media

                anchors.centerIn: parent
                spacing: Tokens.spacing.large

                ClippingRectangle {
                    Layout.alignment: Qt.AlignVCenter
                    Layout.preferredWidth: 26
                    Layout.preferredHeight: 26
                    radius: 17
                    color: Colours.palette.m3surfaceContainerHigh

                    Image {
                        anchors.fill: parent
                        asynchronous: true
                        fillMode: Image.PreserveAspectCrop
                        source: Players.getArtUrl(root.player)
                    }
                }

                StyledText {
                    Layout.alignment: Qt.AlignVCenter
                    Layout.maximumWidth: 220
                    elide: Text.ElideRight
                    text: root.artist !== "" && root.title !== "" ? `${root.title} - ${root.artist}` : root.title
                    color: Colours.palette.m3onSurface
                    font: Tokens.font.label.medium
                }

                // Plain rectangles rather than the shell's own bar component, so they always draw
                Item {
                    Layout.alignment: Qt.AlignVCenter
                    Layout.preferredWidth: root.barCount * 3 + (root.barCount - 1) * 3
                    Layout.preferredHeight: 30

                    Repeater {
                        model: root.barCount

                        Rectangle {
                            id: bar

                            required property int index

                            readonly property real level: Math.max(0.12, Math.min(1, root.spectrum[bar.index] ?? 0.2))

                            x: bar.index * 6
                            width: 3
                            height: Math.max(3, bar.level * 22)
                            y: (22 - height) / 2
                            radius: 2.0
                            color: Colours.palette.m3primary

                            Behavior on height {
                                NumberAnimation {
                                    duration: 60
                                }
                            }
                        }
                    }
                }

                RowLayout {
                    Layout.alignment: Qt.AlignVCenter
                    spacing: Tokens.spacing.large

                    MaterialIcon {
                        text: "skip_previous"
                        color: Colours.palette.m3onSurface

                        MouseArea {
                            anchors.fill: parent
                            anchors.margins: -4
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.player?.previous()
                        }
                    }

                    MaterialIcon {
                        text: root.playing ? "pause" : "play_arrow"
                        color: Colours.palette.m3primary

                        MouseArea {
                            anchors.fill: parent
                            anchors.margins: -4
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.player?.togglePlaying()
                        }
                    }

                    MaterialIcon {
                        text: "skip_next"
                        color: Colours.palette.m3onSurface

                        MouseArea {
                            anchors.fill: parent
                            anchors.margins: -4
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.player?.next()
                        }
                    }
                }
            }
        }
    }
}
