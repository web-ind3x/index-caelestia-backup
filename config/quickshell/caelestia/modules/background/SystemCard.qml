pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import Quickshell.Services.UPower
import Caelestia.Components
import Caelestia.Config
import Caelestia.Services
import qs.components
import qs.services
import qs.utils

// CPU, RAM, disk, battery and phone battery as small rings
GlassCard {
    id: root

    readonly property var battery: UPower.displayDevice
    readonly property bool hasBattery: battery !== null && battery.isPresent === true
    readonly property bool charging: hasBattery && battery.state === UPowerDeviceState.Charging
    readonly property real batteryLevel: hasBattery ? battery.percentage : 0

    // KDE Connect phone battery, filled in by phoneProc below
    property bool phoneConnected: false
    property real phoneLevel: 0
    property bool phoneCharging: false

    // Turns whatever a service reports into 0..1: a 0..100 value is scaled down, and a used/total pair is divided
    function fraction(percent: var, used: var, total: var): var {
        if (percent !== undefined && percent !== null)
            return percent > 1 ? percent / 100 : percent;
        if (used !== undefined && total)
            return used / total;
        return undefined;
    }

    // The RAM and disk property names are tried in turn, since they are not confirmed for this shell version
    readonly property var ram: fraction(Memory.usedPercentage ?? Memory.percentage ?? Memory.percent ?? Memory.usage, Memory.used, Memory.total)
    readonly property var disk: fraction(Storage.usedPercentage ?? Storage.percentage ?? Storage.percent ?? Storage.usage, Storage.used, Storage.total)

    function pct(value: var): string {
        return value === undefined ? "n/a" : `${Math.round(value * 100)}%`;
    }

    // Only sample these while the card exists
    ServiceRef {
        service: Cpu
    }

    ServiceRef {
        service: Memory
    }

    ServiceRef {
        service: Storage
    }

    // Reads the first reachable KDE Connect device's battery over D-Bus.
    // Prints "<charge> <isCharging>" (e.g. "85 false"), or nothing if no phone is connected.
    Process {
        id: phoneProc

        command: ["sh", "-c", `
            id=$(kdeconnect-cli -a --id-only 2>/dev/null | head -n1)
            [ -z "$id" ] && exit 0
            p=/modules/kdeconnect/devices/$id/battery
            i=org.kde.kdeconnect.device.battery
            c=$(busctl --user get-property org.kde.kdeconnect $p $i charge 2>/dev/null | cut -d' ' -f2)
            s=$(busctl --user get-property org.kde.kdeconnect $p $i isCharging 2>/dev/null | cut -d' ' -f2)
            echo "$c $s"
        `]

        stdout: StdioCollector {
            onStreamFinished: {
                const parts = text.trim().split(" ");
                const level = parseInt(parts[0]);
                if (isNaN(level) || level < 0) {
                    root.phoneConnected = false;
                    return;
                }
                root.phoneConnected = true;
                root.phoneLevel = level / 100;
                root.phoneCharging = parts[1] === "true";
            }
        }
    }

    Timer {
        interval: 15000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!phoneProc.running)
                phoneProc.running = true;
        }
    }

    // One ring with an icon in the middle, the value under it and a label under that
    component Ring: ColumnLayout {
        id: ring

        property real value: 0
        property string icon
        property string label
        property string text
        property color fill: Colours.palette.m3primary
        readonly property real shown: Math.max(0, Math.min(1, ring.value))

        Layout.fillWidth: true
        Layout.preferredWidth: 1
        spacing: 2

        Behavior on value {
            Anim {}
        }

        Item {
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: 56
            Layout.preferredHeight: 56

            Canvas {
                id: canvas

                anchors.fill: parent

                onPaint: {
                    const ctx = getContext("2d");
                    ctx.clearRect(0, 0, width, height);

                    const cx = width / 2;
                    const cy = height / 2;
                    const r = Math.min(cx, cy) - 5;
                    ctx.lineWidth = 5;
                    ctx.lineCap = "round";

                    ctx.strokeStyle = Qt.alpha(Colours.palette.m3onSurface, 0.12);
                    ctx.beginPath();
                    ctx.arc(cx, cy, r, 0, Math.PI * 2);
                    ctx.stroke();

                    if (ring.shown > 0.001) {
                        ctx.strokeStyle = ring.fill;
                        ctx.beginPath();
                        ctx.arc(cx, cy, r, -Math.PI / 2, -Math.PI / 2 + Math.PI * 2 * ring.shown);
                        ctx.stroke();
                    }
                }

                Connections {
                    function onShownChanged(): void {
                        canvas.requestPaint();
                    }

                    function onFillChanged(): void {
                        canvas.requestPaint();
                    }

                    target: ring
                }
            }

            MaterialIcon {
                anchors.centerIn: parent
                text: ring.icon
                color: ring.fill
            }
        }

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            text: ring.text
            color: Colours.palette.m3onSurface
            font: Tokens.font.label.medium
        }

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            text: ring.label
            color: Colours.palette.m3onSurfaceVariant
            font: Tokens.font.label.medium
        }
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: Tokens.spacing.small
        uniformCellSizes: true

        Ring {
            icon: "memory"
            label: "CPU"
            value: Cpu.percentage
            text: Strings.percentOne(Cpu.percentage)
            fill: Colours.palette.m3primary
        }

        Ring {
            icon: "developer_board"
            label: "RAM"
            value: root.ram ?? 0
            text: root.pct(root.ram)
            fill: Colours.palette.m3secondary
        }

        Ring {
            icon: "hard_drive"
            label: "Disk"
            value: root.disk ?? 0
            text: root.pct(root.disk)
            fill: Colours.palette.m3tertiary
        }

        Ring {
            visible: root.hasBattery
            icon: root.charging ? "battery_charging_full" : "battery_full"
            label: "Battery"
            value: root.batteryLevel
            text: `${Math.round(root.batteryLevel * 100)}%`
            fill: root.batteryLevel < 0.2 && !root.charging ? Colours.palette.m3error : Colours.palette.m3primary
        }

        Ring {
            visible: root.phoneConnected
            icon: root.phoneCharging ? "battery_charging_full" : "smartphone"
            label: "Phone"
            value: root.phoneLevel
            text: `${Math.round(root.phoneLevel * 100)}%`
            fill: root.phoneLevel < 0.2 && !root.phoneCharging ? Colours.palette.m3error : Colours.palette.m3secondary
        }
    }
}
