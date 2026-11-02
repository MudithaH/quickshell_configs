import Quickshell

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: 20
    color: '#71135475'

    ClockWidget {anchors.centerIn: parent}

    BatteryWidget {id: battery; anchors.right: parent.right}

    BluetoothWidget {id: bluetooth; anchors.right: battery.left}

    WifiWidget {anchors.right: bluetooth.left}
    
    Workspaces {id: workspaces; anchors.left: parent.left}

    SoundWidget {anchors.left: workspaces.right}
}