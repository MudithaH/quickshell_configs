import QtQuick.Controls
import QtQuick
import Quickshell
import Quickshell.Io

Button {
    id: wifi_button

    width: parent.height
    flat: true
    icon.source: 'icons/wifi.svg'
    icon.height: parent.height
    icon.width: parent.height
    padding: 0
    bottomPadding: 4

    onClicked: {
        wifi_window.visible = !wifi_window.visible
        wifi_command.running = true
    }
    PopupWindow {
        id: wifi_window

        property string output
        Text {
            text: wifi_window.output
        }

        anchor {
            item: wifi_button
            edges: Edges.Right | Edges.Bottom
            gravity: Edges.Bottom | Edges.Left
        }
        implicitHeight: 200
        implicitWidth: 200
    }
    
    Process {
        id: wifi_command
        command: ['nmcli', 'device', 'wifi']
        stdout: StdioCollector {
            onStreamFinished: {wifi_window.output = text.trim()
            console.log(wifi_window.output) }
        }
    }
}