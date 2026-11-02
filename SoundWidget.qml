import QtQuick.Controls
import QtQuick
import Quickshell.Services.Pipewire 

Button {
    icon.source: 'icons/sound.svg' 
    width: parent.height
    flat: true

    PwObjectTracker {
        id: pw_objects
        objects: [Pipewire.defaultAudioSink]
    }

    MouseArea {
        id: mouse_area
        hoverEnabled: true
        anchors.fill: parent
        onClicked: {
            Pipewire.defaultAudioSink.audio.muted = !Pipewire.defaultAudioSink.audio.muted 
        }
        onWheel: {
            Pipewire.defaultAudioSink.audio.volume += (wheel.angleDelta.y / 12000)
        }
    }
}