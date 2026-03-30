import Quickshell

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: 20

    ClockWidget {anchors.centerIn: parent}

    BatteryWidget {id: battery; anchors.right: parent.right}

    BluetoothWidget {id: bluetooth; anchors.right: battery.left}

    WifiWidget {anchors.right: bluetooth.left}

}