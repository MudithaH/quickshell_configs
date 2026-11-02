import QtQuick.Controls
import QtQuick
import Quickshell
import Quickshell.Networking 

Button {
    id: wifi_button
    width: parent.height
    flat: true
    icon.source: 'icons/wifi.svg'
    icon.width: parent.height
    padding: 0
    bottomPadding: 4

    onClicked: {
        wifi_window.visible = !wifi_window.visible
    }

    PopupWindow {
        id: wifi_window
        color: '#9f8ed0d3'
        implicitWidth: 200

        property string output: Networking.devices.values[0].networks.values[0].name
        Column {
            Repeater {
                model: Networking.devices.values[0].networks
                Button {
                    required property var modelData
                    width: wifi_window.width
                    flat: true

                    property string txt: modelData.connected ? '*' + modelData.name : modelData.name
                    text: txt
                    
                    onClicked: {
                        modelData.connected ? modelData.disconnect() : modelData.connect()
                    }
                }
            }
        }

        anchor {
            item: wifi_button
            edges: Edges.Right | Edges.Bottom
            gravity: Edges.Bottom | Edges.Left
        }
    }
}