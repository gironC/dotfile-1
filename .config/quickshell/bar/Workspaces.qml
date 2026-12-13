import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
  id: workspaces

  required property string currentModule
  required property var modules

  property string activeWorkspace: "1"

  implicitWidth: 80
  implicitHeight: 40
  anchors.horizontalCenter: parent.horizontalCenter
  visible: currentModule == "workspaces"

  Timer {
    id: showing
    interval: 1000
    repeat: false
    onTriggered: () => {
      if (currentModule == "workspaces") {
        workspaces.implicitWidth = 80
        root.currentModule = ""
      }
    }
  }

  Connections {
    target: Hyprland

    function onRawEvent(e) {
      if (e.name == "workspacev2" || e.name == "focusedmonv2") {
        const args = e.parse(2)
        activeWorkspace = args[1]
        root.currentModule = "workspaces"
        implicitWidth = modules.find(x => x.name == "workspaces").x
        showing.restart()
      }
    }
  }

  Behavior on implicitWidth {
    NumberAnimation {
      duration: 250
      easing.type: Easing.InOutCubic
    }
  }

  RectangularShadow {
    anchors.centerIn: parent
    implicitWidth: parent.width
    implicitHeight: parent.height - 8
    z: 1
    radius: 16
    color: "#ffffff"
    blur: 8
    spread: 0
  }

  Rectangle {
    anchors.centerIn: parent
    implicitWidth: parent.width
    implicitHeight: parent.height - 8
    z: 2
    radius: 16
    color: "#140e1e"

    Text {
      anchors.centerIn: parent
      text: currentModule == "workspaces" ? "Workspace " + activeWorkspace : ""
      color: "white"
    }
  }
}