import Quickshell.Bluetooth
import QtQuick.Controls
import QtQuick



Button {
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
        Bluetooth.defaultAdapter.enabled = !Bluetooth.defaultAdapter.enabled
    }
}