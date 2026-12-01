import QtQuick
import QtQuick.Effects
// import Quickshell.Services.Pipewire
import Quickshell.Widgets
import "../.."

Item {
  id: root
  implicitWidth: micIcon.implicitWidth + Theme.margin
  implicitHeight: Theme.barHeight

  // signal changed

  // readonly property var source: Pipewire.defaultAudioSource
  //
  // PwObjectTracker {
  //   id: obj
  //   objects: root.source ? [root.source] : []
  // }

  IconImage {
    id: micIcon
    implicitSize: Theme.iconSize
    anchors.centerIn: parent
    mipmap: true
    opacity: Audio.source?.audio.muted ? 0.38 : 1.0
    source: Audio.source?.audio.muted ? Qt.resolvedUrl("../../svg/mic-inactive.svg") : Qt.resolvedUrl("../../svg/mic-active.svg")
    layer.enabled: true
    layer.effect: MultiEffect {
      colorization: 1.00
      colorizationColor: Colors.md3.on_surface
    }
    // onSourceChanged: {
    //   root.changed();
    // }
  }

  MouseArea {
    visible: true
    anchors.fill: parent
    onClicked: {
      if (!Audio.source)
        return;
      Audio.source.audio.muted = !Audio.source.audio.muted;
    }
    cursorShape: Qt.PointingHandCursor
  }
}
