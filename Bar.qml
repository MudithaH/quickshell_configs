import Quickshell

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: 20

    ClockWidget {anchors.centerIn: parent}

    BluetoothWidget {anchors.right: parent.right}
}