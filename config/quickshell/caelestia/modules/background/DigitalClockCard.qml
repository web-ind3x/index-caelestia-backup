pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Caelestia.Config
import Caelestia.I18n
import qs.components
import qs.services

// Clock in the shell's own desktop-clock layout: big time with a small AM/PM, a divider, and the
// month, day number and weekday stacked beside it. The whole row shrinks to fit the card, so it never
// spills over the edge whatever the digits or the time format.
GlassCard {
    id: root

    // How big the time is, and how big the date column is next to it
    property real timeScale: 1.6
    property real dateScale: 0.75

    Item {
        id: fit

        // 1 when the row fits as it is, smaller when the card is narrower than the row
        readonly property real shrink: width > 0 && clockRow.implicitWidth > 0 ? Math.min(1, width / clockRow.implicitWidth) : 1

        Layout.fillWidth: true
        implicitHeight: clockRow.implicitHeight * shrink

        RowLayout {
            id: clockRow

            anchors.centerIn: parent
            scale: fit.shrink
            spacing: Tokens.spacing.large

            RowLayout {
                spacing: Tokens.spacing.small

                StyledText {
                    text: Time.hourStr
                    font: Tokens.font.clock.size(Tokens.font.headline.medium.pointSize * root.timeScale).weight(Font.Bold).build()
                    color: Colours.palette.m3primary
                }

                StyledText {
                    text: ":"
                    font: Tokens.font.clock.size(Tokens.font.headline.medium.pointSize * root.timeScale).build()
                    color: Colours.palette.m3tertiary
                    opacity: 0.8
                }

                StyledText {
                    text: Time.minuteStr
                    font: Tokens.font.clock.size(Tokens.font.headline.medium.pointSize * root.timeScale).weight(Font.Bold).build()
                    color: Colours.palette.m3secondary
                }

                // Only in 12-hour mode
                StyledText {
                    Layout.alignment: Qt.AlignTop
                    Layout.topMargin: Tokens.padding.large
                    visible: Units.twelveHourClock
                    text: Time.amPmStr
                    font: Tokens.font.clock.size(Tokens.font.title.medium.pointSize * root.dateScale).build()
                    color: Colours.palette.m3secondary
                }
            }

            StyledRect {
                Layout.fillHeight: true
                Layout.preferredWidth: 3
                Layout.topMargin: Tokens.spacing.small
                Layout.bottomMargin: Tokens.spacing.small
                radius: Tokens.rounding.full
                color: Colours.palette.m3primary
                opacity: 0.8
            }

            ColumnLayout {
                spacing: 0

                StyledText {
                    text: Time.format("MMMM").toUpperCase()
                    font: Tokens.font.clock.size(Tokens.font.title.medium.pointSize * root.dateScale).letterSpacing(3).weight(Font.Bold).build()
                    color: Colours.palette.m3onSurface
                }

                StyledText {
                    text: Time.format("dd")
                    font: Tokens.font.clock.size(Tokens.font.headline.medium.pointSize * root.dateScale).letterSpacing(2).weight(Font.Medium).build()
                    color: Colours.palette.m3primary
                }

                StyledText {
                    text: Time.format("dddd")
                    font: Tokens.font.clock.size(Tokens.font.body.large.pointSize * root.dateScale).letterSpacing(2).build()
                    color: Colours.palette.m3onSurface
                }
            }
        }
    }
}
