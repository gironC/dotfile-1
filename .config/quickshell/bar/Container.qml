import Quickshell
import QtQuick
import QtQuick.Effects

PopupWindow {
  id: container
  required property var panel
  required property string currentModule
  required property var modules

  visible: currentModule !== ""
  implicitWidth: 800
  implicitHeight: currentModule == "" ? 40 : modules.find(x => x.name == currentModule).y + 8
  anchor.window: panel
  anchor.rect.x: (panel.width / 2) - (width / 2)
  anchor.rect.y: 10
  color: "transparent"

  Workspaces {
    currentModule: root.currentModule
    modules: root.modules
  }

  Wallpaper {
    currentModule: root.currentModule
    modules: root.modules
  }
}