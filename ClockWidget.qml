import Quickshell
import QtQuick

Text {
    text: time

    readonly property string time: {
        Qt.formatDateTime(clock.date, 'hh:mm')
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}
