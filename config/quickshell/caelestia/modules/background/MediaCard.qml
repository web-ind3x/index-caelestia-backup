pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import Caelestia.Config
import qs.components
import qs.services

// Mini media card: cover, title, artist and previous / play-pause / next for whatever is playing
GlassCard {
    id: root

    readonly property var player: Players.active
    readonly property bool hasPlayer: player !== null

    RowLayout {
        Layout.fillWidth: true
        spacing: Tokens.spacing.large

        ClippingRectangle {
            Layout.alignment: Qt.AlignVCenter
            Layout.preferredWidth: 64
            Layout.preferredHeight: 64
            radius: Tokens.rounding.large
            color: Colours.palette.m3surfaceContainerHigh

            Image {
                anchors.fill: parent
                asynchronous: true
                fillMode: Image.PreserveAspectCrop
                source: Players.getArtUrl(root.player)
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignVCenter
            spacing: 0

            StyledText {
                Layout.fillWidth: true
                elide: Text.ElideRight
                text: root.hasPlayer ? (root.player.trackTitle || "Unknown title") : "Nothing playing"
                color: Colours.palette.m3onSurface
                font: Tokens.font.title.medium
            }

            StyledText {
                Layout.fillWidth: true
                elide: Text.ElideRight
                visible: root.hasPlayer
                text: root.player?.trackArtist ?? ""
                color: Colours.palette.m3onSurfaceVariant
                font: Tokens.font.label.medium
            }
        }
    }

    RowLayout {
        Layout.alignment: Qt.AlignHCenter
        spacing: Tokens.spacing.large * 2

        MaterialIcon {
            text: "skip_previous"
            color: Colours.palette.m3onSurface

            MouseArea {
                anchors.fill: parent
                anchors.margins: -6
                cursorShape: Qt.PointingHandCursor
                onClicked: root.player?.previous()
            }
        }

        MaterialIcon {
            text: root.player?.isPlaying ? "pause" : "play_arrow"
            color: Colours.palette.m3primary

            MouseArea {
                anchors.fill: parent
                anchors.margins: -6
                cursorShape: Qt.PointingHandCursor
                onClicked: root.player?.togglePlaying()
            }
        }

        MaterialIcon {
            text: "skip_next"
            color: Colours.palette.m3onSurface

            MouseArea {
                anchors.fill: parent
                anchors.margins: -6
                cursorShape: Qt.PointingHandCursor
                onClicked: root.player?.next()
            }
        }
    }
}
