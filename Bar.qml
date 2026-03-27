import Quickshell

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: 20

    ClockWidget {anchors.centerIn: parent}

    BluetoothWidget {id: bluetooth; anchors.right: parent.right}

    WifiWidget {anchors.right: bluetooth.left}
}