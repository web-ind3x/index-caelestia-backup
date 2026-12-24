pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Caelestia.Config
import qs.components
import qs.services

// Current weather on top, this month's calendar underneath
GlassCard {
    id: root

    readonly property int today: Number(Time.format("d"))
    readonly property var weekdays: ["M", "T", "W", "T", "F", "S", "S"]

    // The month as a flat list of day numbers (Monday first), with 0 for the blanks around it.
    // It reads `today` so it is worked out again when the day changes.
    readonly property var cells: {
        void root.today;
        const now = new Date();
        const first = new Date(now.getFullYear(), now.getMonth(), 1);
        const offset = (first.getDay() + 6) % 7;
        const count = new Date(now.getFullYear(), now.getMonth() + 1, 0).getDate();
        const total = Math.ceil((offset + count) / 7) * 7;
        const list = [];
        for (let i = 0; i < total; i++) {
            const d = i - offset + 1;
            list.push(d >= 1 && d <= count ? d : 0);
        }
        return list;
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: Tokens.spacing.large

        // Sized through the icon component's own fontStyle, so it stays sharp
        Item {
            Layout.alignment: Qt.AlignVCenter
            Layout.preferredWidth: 44
            Layout.preferredHeight: 44

            MaterialIcon {
                anchors.centerIn: parent
                text: Weather.icon
                color: Colours.palette.m3primary
                fontStyle: Tokens.font.icon.size(34).build()
            }
        }

        ColumnLayout {
            Layout.alignment: Qt.AlignVCenter
            spacing: 0

            StyledText {
                text: Weather.temp
                color: Colours.palette.m3onSurface
                font: Tokens.font.title.large
            }

            StyledText {
                Layout.maximumWidth: 130
                elide: Text.ElideRight
                text: Weather.description
                color: Colours.palette.m3onSurfaceVariant
                font: Tokens.font.label.medium
            }
        }

        Item {
            Layout.fillWidth: true
        }

        ColumnLayout {
            Layout.alignment: Qt.AlignVCenter
            spacing: 0

            StyledText {
                Layout.alignment: Qt.AlignRight
                text: `Feels ${Weather.feelsLike}`
                color: Colours.palette.m3onSurfaceVariant
                font: Tokens.font.label.medium
            }

            StyledText {
                Layout.alignment: Qt.AlignRight
                text: `Humidity ${Weather.humidity}%`
                color: Colours.palette.m3onSurfaceVariant
                font: Tokens.font.label.medium
            }
        }
    }

    // Hairline between the weather and the calendar
    StyledRect {
        Layout.fillWidth: true
        Layout.preferredHeight: 1
        color: Colours.palette.m3outlineVariant
        opacity: 0.4
    }

    StyledText {
        Layout.fillWidth: true
        text: Time.format("MMMM yyyy").toUpperCase()
        color: Colours.palette.m3onSurfaceVariant
        font: Tokens.font.label.medium
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 0
        uniformCellSizes: true

        Repeater {
            model: root.weekdays

            StyledText {
                required property var modelData

                Layout.fillWidth: true
                Layout.preferredWidth: 1
                horizontalAlignment: Text.AlignHCenter
                text: modelData
                color: Colours.palette.m3outline
                font: Tokens.font.label.medium
            }
        }
    }

    GridLayout {
        Layout.fillWidth: true
        columns: 7
        columnSpacing: 0
        rowSpacing: 2
        uniformCellWidths: true

        Repeater {
            model: root.cells

            Item {
                id: cell

                required property var modelData

                readonly property bool isToday: modelData === root.today

                Layout.fillWidth: true
                Layout.preferredWidth: 1
                implicitHeight: 26

                StyledRect {
                    anchors.centerIn: parent
                    width: 24
                    height: 24
                    radius: 12
                    color: Colours.palette.m3primary
                    visible: cell.isToday
                }

                StyledText {
                    anchors.centerIn: parent
                    visible: cell.modelData > 0
                    text: cell.modelData
                    color: cell.isToday ? Colours.palette.m3onPrimary : Colours.palette.m3onSurface
                    font: Tokens.font.label.medium
                }
            }
        }
    }
}
