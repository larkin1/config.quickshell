import QtQuick
import Quickshell
import Quickshell.Services.Pam
import Quickshell.Wayland
import "../.."

Scope {
  id: root

  function submit(pw) {
    if (!pam.active) {
      pam.start();
    }
    authFailed = false;
    pam.respond(pw);
  }

  property string password: ""
  property bool authFailed: false
  property bool authenticating: false

  WlSessionLock {
    id: sessionLock
    locked: ShellUI.locked

    onLockedChanged: if (locked) {
      pam.start();
      root.password = "";
    }

    WlSessionLockSurface {
      color: Colors.md3.surface_container_lowest

      Rectangle {
        id: inputs

        color: "transparent"
        implicitHeight: 100
        implicitWidth: 200

        anchors.centerIn: parent

        // qmllint disable unqualified
        PasswordField {
          id: passwordField
          anchors.centerIn: parent
          text: root.password
          onTextEdited: text => {
            root.password = text;
          }
          error: root.authFailed
          authenticating: root.authenticating

          onAccepted: text => {
            root.authenticating = true;
            root.submit(text);
          }
          // qmllint enable

          Timer {
            interval: 50
            running: true
            onTriggered: passwordField.forceActiveFocus()
          }
        }
      }
    }
  }

  PamContext {
    id: pam
    config: "login"
    onCompleted: result => {
      if (result === PamResult.Success) {
        ShellUI.unlock();
        root.authenticating = false;
      } else {
        pam.start();
        root.password = "";
        root.authFailed = true;
        root.authenticating = false;
      }
    }
  }
}
