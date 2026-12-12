import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

ShellRoot {
  id: root
  
  property bool expanded: false
  property int centerSize: 300
  property int clockState: 0
  property string currentModule: ""

  GlobalShortcut {
    name: "wallpaper"
    onPressed: {
      if (currentModule == "wallpapers") {
        expanded = false
        currentModule = ""
      } else {
        centerSize = 480
        expanded = true
        currentModule = "wallpapers"
      }
    }
  }

  PanelWindow {
    id: panel

    anchors.left: true
    anchors.right: true
    anchors.top: true
    implicitHeight: 40
    color: "transparent"

    RowLayout {
      anchors.centerIn: parent
      spacing: 8

      Volume {}

      Main {
        expanded: root.expanded
        centerSize: root.centerSize
        currentModule: root.currentModule
      }

      Notif {}
    }

    Workspaces {
      panel: panel
      expanded: root.expanded
      centerSize: root.centerSize
      currentModule: root.currentModule
    }

    Wallpaper {
      panel: panel
      expanded: root.expanded
      centerSize: root.centerSize
      currentModule: root.currentModule
    }
  }
}
