import Quickshell
import QtQuick
import QtQuick.Controls
import Quickshell.Io

Button {
    property string state
    property bool toggling: false

    width: parent.height
    height: parent.height
    padding: 0
    topPadding: 1
    bottomPadding: 3

    flat: true
    icon.source: 'icons/wifi.svg'
    icon.width: width
    icon.height: height
    icon.color: state === 'enabled'? 'green': 'red'

    onClicked: {
        toggling = true
        wifiCheck.running = true
    }

    Process {
        id: wifiToggle
        command: ['nmcli', 'radio', 'wifi', '']
        running: false

        onExited: wifiCheck.running = true
    }
    Process {
        id: wifiCheck
        command: ['nmcli', 'radio', 'wifi']
        running: true
        stdout: StdioCollector {
            onStreamFinished: state = text.trim()
        }
        onExited: {
            if (toggling) {
                toggling = false
                wifiToggle.command[3] = state === 'enabled'? 'off': 'on'
                wifiToggle.running = true
            }
        }
    }
}