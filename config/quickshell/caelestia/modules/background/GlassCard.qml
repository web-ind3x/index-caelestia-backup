pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import Caelestia.Config
import qs.components
import qs.services

// Translucent card with optional wallpaper blur, ported from the cykler fork's DesktopCard.
// Anything placed inside it lands in a padded column.
Item {
    id: root

    // The item to blur behind the card. Leave null for a plain translucent card.
    property Item wallpaper: null
    property string title
    property real plateOpacity: WidgetSettings.opacity
    property real blurAmount: WidgetSettings.blur
    property bool blur: wallpaper !== null && !GameMode.enabled
    property real radius: Tokens.rounding.extraLarge
    property real padding: Tokens.padding.large
    default property alias content: col.data

    property point origin: Qt.point(0, 0)

    function updateOrigin(): void {
        if (wallpaper)
            origin = mapToItem(wallpaper, 0, 0);
    }

    implicitWidth: 300
    implicitHeight: col.implicitHeight + padding * 2

    onXChanged: updateOrigin()
    onYChanged: updateOrigin()
    onWidthChanged: updateOrigin()
    onHeightChanged: updateOrigin()
    onParentChanged: updateOrigin()
    Component.onCompleted: updateOrigin()

    // The layout can shift after startup without this card's own x/y changing
    Timer {
        interval: 1000
        repeat: true
        running: root.blur
        onTriggered: root.updateOrigin()
    }

    layer.enabled: true
    layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: Colours.palette.m3shadow
        shadowOpacity: 0.35
        shadowBlur: 1.0
        shadowVerticalOffset: 4
    }

    Loader {
        anchors.fill: parent
        active: root.blur && root.blurAmount > 0.01

        sourceComponent: MultiEffect {
            source: ShaderEffectSource {
                sourceItem: root.wallpaper
                sourceRect: Qt.rect(root.origin.x, root.origin.y, root.width, root.height)
            }
            maskSource: plate
            maskEnabled: true
            blurEnabled: true
            blur: root.blurAmount
            blurMax: 64
            autoPaddingEnabled: false
        }
    }

    StyledRect {
        id: plate

        anchors.fill: parent
        radius: root.radius
        color: Colours.palette.m3surface
        opacity: root.plateOpacity
        layer.enabled: root.blur
    }

    // Soft tint and hairline so cards read against any wallpaper
    StyledRect {
        anchors.fill: parent
        radius: root.radius
        color: Qt.alpha(Colours.palette.m3primary, 0.04)
        border.width: 1
        border.color: Qt.alpha(Colours.palette.m3outlineVariant, 0.15)
    }

    ColumnLayout {
        id: col

        anchors.fill: parent
        anchors.margins: root.padding
        spacing: Tokens.spacing.small

        StyledText {
            visible: root.title !== ""
            Layout.fillWidth: true
            elide: Text.ElideRight
            text: root.title.toUpperCase()
            color: Colours.palette.m3onSurfaceVariant
            font: Tokens.font.label.medium
        }
    }
}
