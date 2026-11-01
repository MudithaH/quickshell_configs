import QtQuick
import QtQuick.Controls
import Quickshell.Io

Button {
    id: wifi_button
    property string wifi_state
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
    icon.color: wifi_state === 'enabled'? 'green': 'red'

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
            onStreamFinished: wifi_button.wifi_state = text.trim()
        }
        onExited: {
            if (wifi_button.toggling) {
                wifi_button.toggling = false
                wifiToggle.command[3] = wifi_button.wifi_state === 'enabled'? 'off': 'on'
                wifiToggle.running = true
            }
        }
    }
}