import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

// componente principal, instancia el resto

ShellRoot {
  id: root

  property string currentModule: "base"
  property var modules: [
    { name: "base", x: 160, y: 32 },
    { name: "workspaces", x: 240, y: 32 },
    { name: "wallpapers", x: 1040, y: 400 }
  ]
  
  property int clockState: 0

  GlobalShortcut {
    name: "wallpaper"
    onPressed: {
      if (currentModule == "wallpapers") {
        currentModule = "base"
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
    implicitHeight: 48
    color: "transparent"
  }

  Container {
    panel: panel
    currentModule: root.currentModule
    modules: root.modules
  }
}
