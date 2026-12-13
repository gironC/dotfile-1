import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

// componente principal, instancia el resto

ShellRoot {
  id: root

  property string currentModule: ""
  property var modules: [
    { name: "workspaces", x: 160, y: 40 },
    { name: "wallpapers", x: 780, y: 480 }
  ]
  
  property int clockState: 0

  GlobalShortcut {
    name: "wallpaper"
    onPressed: {
      if (currentModule == "wallpapers") {
        currentModule = ""
      } else {
        currentModule = "wallpapers"
      }
    }
  }

  PanelWindow {
    id: panel

    anchors.left: true
    anchors.right: true
    anchors.top: true
    implicitHeight: 60
    color: "transparent"

    RowLayout {
      anchors.centerIn: parent
      spacing: 16

      IslandLeft {}

      IslandCenter {
        currentModule: root.currentModule
        modules: root.modules
      }

      IslandRight {}
    }

  }

  Container {
    panel: panel
    currentModule: root.currentModule
    modules: root.modules
  }
}
