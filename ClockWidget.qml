import Quickshell
import QtQuick

Text {
    text: time
    color: "white"

    readonly property string time: {
        Qt.formatDateTime(clock.date, 'hh:mm')
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}
