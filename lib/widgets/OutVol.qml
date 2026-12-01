import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
// import Quickshell.Services.Pipewire
import Quickshell.Widgets
import "../.."

Item {
  id: root
  implicitWidth: vollayout.implicitWidth + Theme.margin
  implicitHeight: Theme.barHeight

  // signal changed

  // readonly property var sink: Pipewire.defaultAudioSink

  function sinkIconType(node) {
    if (!node)
      return "../../svg/vol-max.svg";
    const p = node.properties || {};
    const name = (node.name || "").toLowerCase();
    const factory = (p["factory.name"] || "").toLowerCase();

    if (factory.includes("bluez5") || name.startsWith("bluez_output.")) {
      if (node.audio?.muted) {
        return "../../svg/bt-off.svg";
      } else {
        return "../../svg/bt-on.svg";
      }
    }

    if (node.audio) {
      const volume = node.audio.volume;
      if (node.audio.muted) {
        return "../../svg/vol-off.svg";
      }
      if (volume > 0.75) {
        return "../../svg/vol-max.svg";
      } else if (volume > 0.25) {
        return "../../svg/vol-med.svg";
      } else {
        return "../../svg/vol-min.svg";
      }
    }

    return "../../svg/vol-max.svg";
  }

  // PwObjectTracker {
  //   objects: root.sink ? [root.sink] : []
  // }

  RowLayout {
    id: vollayout
    anchors.centerIn: parent
    implicitHeight: Theme.barHeight
    IconImage {
      id: volicon
      implicitSize: Theme.fontSize
      mipmap: true
      source: Qt.resolvedUrl(root.sinkIconType(Audio.sink))
      // onSourceChanged: {
      //   root.changed();
      // }
      opacity: Audio.sink?.audio.muted ? 0.38 : 1.0
      layer.enabled: true
      layer.effect: MultiEffect {
        colorization: 1.00
        colorizationColor: Colors.md3.on_surface
      }
    }
    StyledText {
      id: vol
      text: (Audio.sink && Audio.sink.audio) ? Math.round(Audio.sink.audio.volume * 100) + "%" : "-%"
      color: Audio.sink?.audio.muted ? Qt.alpha(Colors.md3.on_surface, 0.38) : Colors.md3.on_surface
      // onTextChanged: {
      //   root.changed();
      // }
    }
  }

  MouseArea {
    visible: true
    anchors.fill: parent
    onClicked: {
      if (!Audio.sink)
        return;
      Audio.sink.audio.muted = !Audio.sink.audio.muted;
    }
    cursorShape: Qt.PointingHandCursor
    onWheel: wheel => {
      if (wheel.angleDelta.y < 0) {
        Audio.sink.audio.volume -= 0.01;
      }
      if (wheel.angleDelta.y > 0) {
        if (Audio.sink.audio.volume + 0.01 <= 1)
          Audio.sink.audio.volume += 0.01;
        else
          Audio.sink.audio.volume = 1;
      }
      wheel.accepted = true;
    }
  }
}
