import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
  required property string activeWorkspace
  required property string currentModule
  required property var modules

  anchors.fill: parent
  visible: currentModule == "workspaces"

  Timer {
    id: showing
    interval: 1000
    repeat: false
    onTriggered: () => {
      if (currentModule == "workspaces") {
        root.currentModule = "base"
      }
    }
  }

  Connections {
    target: Hyprland

    function onRawEvent(e) {
      if (e.name == "workspacev2" || e.name == "focusedmonv2") {
        const args = e.parse(2)
        root.activeWorkspace = args[1]
        root.currentModule = "workspaces"
        showing.restart()
      }
    }
  }

  Text {
    anchors.centerIn: parent
    text: "Workspace " + root.activeWorkspace
    color: "#140e1e"
  }
}