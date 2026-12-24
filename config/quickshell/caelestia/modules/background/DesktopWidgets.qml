pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Caelestia.Config
import qs.components
import qs.services

// A fixed column of glass cards on the desktop. Add new cards below the media card.
ColumnLayout {
    id: root

    // The item the cards blur behind them (Background.qml passes `behindClock`)
    required property Item wallpaper

    spacing: Tokens.spacing.large

    DigitalClockCard {
        visible: WidgetSettings.clock
        Layout.fillWidth: true
        wallpaper: root.wallpaper
    }

    CalendarWeatherCard {
        visible: WidgetSettings.calendarWeather
        Layout.fillWidth: true
        wallpaper: root.wallpaper
    }

    SystemCard {
        visible: WidgetSettings.system
        Layout.fillWidth: true
        wallpaper: root.wallpaper
    }

    MediaCard {
        visible: WidgetSettings.media
        Layout.fillWidth: true
        wallpaper: root.wallpaper
    }

    VisualiserCard {
        visible: WidgetSettings.visualiser
        Layout.fillWidth: true
        wallpaper: root.wallpaper
    }
}
