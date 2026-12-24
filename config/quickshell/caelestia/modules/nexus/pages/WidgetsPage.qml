pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Caelestia.Config
import qs.services
import qs.modules.nexus.common

// Settings page for the desktop widgets. It reads and writes WidgetSettings, which keeps its values in
// ~/.config/caelestia/widgets.json, so the cards on the desktop follow every change straight away.
PageBase {
    id: root

    title: "Widgets"

    ColumnLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        width: root.cappedWidth
        spacing: Tokens.spacing.extraSmall / 2

        SectionHeader {
            first: true
            text: "Cards"
        }

        ToggleRow {
            first: true
            text: "Clock"
            subtext: "Digital clock with the date"
            checked: WidgetSettings.clock
            onToggled: WidgetSettings.clock = checked
        }

        ToggleRow {
            text: "Weather and calendar"
            subtext: "Current weather above this month's calendar"
            checked: WidgetSettings.calendarWeather
            onToggled: WidgetSettings.calendarWeather = checked
        }

        ToggleRow {
            text: "System"
            subtext: "CPU, RAM, disk and battery rings"
            checked: WidgetSettings.system
            onToggled: WidgetSettings.system = checked
        }

        ToggleRow {
            text: "Media"
            subtext: "Cover, title and playback buttons"
            checked: WidgetSettings.media
            onToggled: WidgetSettings.media = checked
        }

        ToggleRow {
            last: true
            text: "Visualiser"
            subtext: "Live audio bars"
            checked: WidgetSettings.visualiser
            onToggled: WidgetSettings.visualiser = checked
        }

        SectionHeader {
            text: "Look"
        }

        SliderRow {
            first: true
            icon: "blur_on"
            label: "Blur strength"
            valueLabel: `${Math.round(WidgetSettings.blur * 100)}%`
            value: WidgetSettings.blur
            onMoved: v => WidgetSettings.blur = v
        }

        // Shown as transparency, so a higher value means more see-through. It is stored as opacity.
        SliderRow {
            last: true
            icon: "opacity"
            label: "Transparency"
            valueLabel: `${Math.round((1 - WidgetSettings.opacity) * 100)}%`
            value: 1 - WidgetSettings.opacity
            onMoved: v => WidgetSettings.opacity = Math.max(0.05, 1 - v)
        }
    }
}
