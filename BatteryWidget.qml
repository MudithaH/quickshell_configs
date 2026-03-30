import Quickshell.Services.UPower
import QtQuick

Text {
    text: UPower.displayDevice.ready
        ? UPower.displayDevice.percentage * 100 + '%'
        : ''
}
