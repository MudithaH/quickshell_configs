import Quickshell.Bluetooth
import QtQuick.Controls
import QtQuick
import Quickshell


Button {
    id: bluetooth_button
    width: parent.height
    height: parent.height
    padding: 0
    topPadding: 2
    bottomPadding: 3
    flat: true

    icon.source: 'icons/bluetooth.svg'
    icon.width: width
    icon.height: height
    icon.color: Bluetooth.defaultAdapter &&
                Bluetooth.defaultAdapter.state === BluetoothAdapterState.Enabled
                ? 'blue' : 'red'

    onClicked: {
        bluetooth_window.visible = !bluetooth_window.visible
    }
    PopupWindow {
        id: bluetooth_window
        color: '#9f8ed0d3'
        implicitWidth: 200

        Column {
            Repeater {
                model: Bluetooth.devices
                Button {
                    required property var modelData
                    width: bluetooth_window.width
                    flat: true

                    property string txt: modelData.connected ? '*' + modelData.deviceName : modelData.deviceName
                    text: txt
                    
                    onClicked: {
                        modelData.connected ? modelData.disconnect() : modelData.connect()
                    }
                }
            }
        }

        anchor {
            item: bluetooth_button
            edges: Edges.Right | Edges.Bottom
            gravity: Edges.Bottom | Edges.Left
        }
    }
}