import Quickshell.Services.SystemTray
import QtQuick
Text {
    Component.onCompleted: {
        console.log("Hello World")
        console.log(SystemTray.items[0])
        Qt.quit()
    }
}