import QtQuick
import Quickshell.Hyprland

Text {
    text: curr_workspace
    color: 'white'

    leftPadding: 5

    readonly property string curr_workspace: {
        Hyprland.focusedWorkspace.name
        //Hyprland.workspaces.values[2].name
    }
}