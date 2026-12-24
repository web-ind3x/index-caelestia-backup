pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Caelestia.Components
import Caelestia.Config
import Caelestia.Services
import qs.components
import qs.services

// A glass card with live spectrum bars that fade from one theme colour to another, mirrored around the middle
GlassCard {
    id: root

    readonly property var player: Players.active
    readonly property bool playing: player?.isPlaying === true

    readonly property int barCount: 28
    property var spectrum: Array(barCount).fill(0)
    property real phase: 0

    // Groups the full spectrum down to the bars this card has room for, taking the peak of each group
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

    // Stands in while the analyser reports nothing at all (it needs about a second to warm up, and a silent
    // moment reads as zero). If the bars keep moving in a smooth wave that ignores the music, the analyser
    // is not feeding values.
    function placeholder(count: int): var {
        const bars = [];
        for (let i = 0; i < count; i++) {
            const wave = 0.5 + 0.32 * Math.sin(root.phase * (1 + i * 0.07) + i * 0.9) + 0.18 * Math.sin(root.phase * (2.2 + i * 0.05) + i * 0.4);
            bars.push(0.15 + 0.4 * wave);
        }
        return bars;
    }

    onPlayingChanged: {
        if (!playing)
            spectrum = Array(barCount).fill(0);
    }

    // Capture audio only while something is playing
    ServiceRef {
        service: root.playing && root.visible ? Audio.cava : null
    }

    Timer {
        interval: 33
        repeat: true
        running: root.playing && root.visible
        onTriggered: {
            root.phase += 0.14;
            const real = root.sampleSpectrum(Audio.cava.values, root.barCount);
            let peak = 0;
            for (const v of real)
                peak = Math.max(peak, v);
            const target = peak > 0.03 ? real : root.placeholder(root.barCount);

            // Quick to rise, slower to fall, so the bars bounce instead of flickering
            const next = [];
            for (let i = 0; i < root.barCount; i++)
                next.push(Math.max(target[i], (root.spectrum[i] ?? 0) * 0.85));
            root.spectrum = next;
        }
    }

    Item {
        id: field

        readonly property real gap: 4
        readonly property real barWidth: Math.max(2, (width - gap * (root.barCount - 1)) / root.barCount)

        Layout.fillWidth: true
        Layout.preferredHeight: 64

        Repeater {
            model: root.barCount

            Rectangle {
                id: bar

                required property int index

                readonly property real level: Math.max(0, Math.min(1, root.spectrum[bar.index] ?? 0))

                x: bar.index * (field.barWidth + field.gap)
                width: field.barWidth
                height: Math.max(4, bar.level * field.height)
                y: (field.height - height) / 2
                radius: width / 2
                color: Qt.tint(Colours.palette.m3primary, Qt.alpha(Colours.palette.m3tertiary, bar.index / (root.barCount - 1)))

                Behavior on height {
                    NumberAnimation {
                        duration: 70
                    }
                }
            }
        }
    }
}
