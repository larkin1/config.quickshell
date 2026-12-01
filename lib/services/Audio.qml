pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

Singleton {
  id: root

  readonly property PwNode sink: Pipewire.defaultAudioSink
  readonly property PwNode source: Pipewire.defaultAudioSource

  signal adjusted

  PwObjectTracker {
    objects: [root.sink, root.source]
  }

  Connections {
    target: root.sink?.audio ?? null
    function onVolumeChanged() {
      root.adjusted();
    }
    function onMutedChanged() {
      root.adjusted();
    }
  }

  Connections {
    target: root.source?.audio ?? null
    function onVolumeChanged() {
      root.adjusted();
    }
    function onMutedChanged() {
      root.adjusted();
    }
  }
}
