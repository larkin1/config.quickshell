import QtQuick
import "../.."

Rectangle {
  id: root

  implicitWidth: loader.item ? loader.item.implicitWidth : 0 // qmllint disable missing-property

  clip: true

  color: "transparent"

  signal showAltsig

  property bool showAlt: false
  property real collapseTimeout: Theme.collapseTimeout

  property Component primary
  property Component alternate

  onShowAltsig: {
    _opened = true;
    close.restart();
  }

  Loader {
    id: loader
    anchors.centerIn: parent
    sourceComponent: root._opened ? root.alternate : root.primary
  }

  property bool _opened: false

  onShowAltChanged: {
    if (showAlt) {
      _opened = true;
    } else {
      close.restart();
    }
  }

  HoverHandler {
    id: hover
    onHoveredChanged: {
      if (hover.hovered) {
        root._opened = true;
      } else {
        close.restart();
      }
    }
  }

  Timer {
    id: close
    interval: root.collapseTimeout
    onTriggered: {
      if (!hover.hovered && !root.showAlt)
        root._opened = false;
    }
  }

  Behavior on implicitWidth {
    NumberAnimation {
      duration: Theme.animationDuration
      easing: Theme.animationEasing
    }
  }
}
