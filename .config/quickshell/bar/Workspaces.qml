import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

PopupWindow {
  id: compWorkspaces
  required property var panel
  required property bool expanded
  required property int centerSize
  required property string currentModule

  property string activeWorkspace: "1"
  property int state: 0
  property int currentInterval: 1000

  visible: state > 0 && currentModule == "workspaces"
  anchor.window: panel
  anchor.rect.x: panel.width / 2
  anchor.rect.y: 0
  width: panel.width
  height: 32
  color: "transparent"

  Timer {
    id: showing
    interval: currentInterval
    repeat: false
    onTriggered: () => {
      if (state == 1) {
        currentInterval = 1000
        showing.restart()
      } else if (state == 2) {
        currentInterval = 100
        root.expanded = false
        showing.restart()
      } else if (state == 3) {
        root.currentModule = ""
      }
      state < 3 ? state++ : state = 0 
    }
  }

  Rectangle {
    anchors.horizontalCenter: parent.horizontalCenter
    width: compWorkspaces.state == 1 || compWorkspaces.state == 2 ? centerSize : 80
    height: parent.height
    radius: 16
    color: "#140e1e"

    Behavior on width {
      NumberAnimation {
        duration: 100
        easing.type: Easing.InOutCubic
      }
    }

    Connections {
      target: Hyprland

      function onRawEvent(e) {
        if (e.name == "workspacev2" || e.name == "focusedmonv2") {
          const args = e.parse(2)
          activeWorkspace = args[1]
          root.expanded = true
          root.centerSize = 160
          root.currentModule = "workspaces"
          state = 1
          currentInterval = 100
          showing.restart()
        }
      }
    }

    Text {
      anchors.centerIn: parent
      text: compWorkspaces.state == 2 ? "Workspace " + activeWorkspace : ""
      color: "white"
    }
  }
}