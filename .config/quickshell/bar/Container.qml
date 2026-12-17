import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Effects
import QtQuick.Layouts

PopupWindow {
  id: container
  required property var panel
  required property string activeWorkspace
  required property string currentModule
  required property var modules

  visible: false
  implicitWidth: 1200
  implicitHeight: 800
  anchor.window: panel
  anchor.rect.x: (panel.width / 2) - (width / 2)
  anchor.rect.y: 18
  color: "transparent"

  HyprlandFocusGrab {
    windows: [container]
    active: currentModule == "launcher" || currentModule == "wallpapers" || currentModule == "power"
    onCleared: {
      root.currentModule = "base"
    }
  }

  mask: Region {
    item: body
  }

  Component.onCompleted: {
    Qt.callLater(() => {
      container.visible = true
    })
  }

  RectangularShadow {
    anchors.horizontalCenter: parent.horizontalCenter
    implicitWidth: modules.find(x => x.name == currentModule).x
    implicitHeight: modules.find(x => x.name == currentModule).y
    y: 4
    z: 1
    radius: 8
    color: Colors.shadow
    blur: 0
    spread: 0
    offset: Qt.vector2d(4, 4)

    Behavior on implicitWidth {
      NumberAnimation {
        duration: 250
        easing.type: Easing.InOutCubic
      }
    }

    Behavior on implicitHeight {
      NumberAnimation {
        duration: 250
        easing.type: Easing.InOutCubic
      }
    }
  }

  Rectangle {
    id: body

    anchors.horizontalCenter: parent.horizontalCenter
    anchors.topMargin: 4
    implicitWidth: modules.find(x => x.name == currentModule).x
    implicitHeight: modules.find(x => x.name == currentModule).y
    y: 4
    z: 2
    radius: 8
    border.width: 2
    border.color: Colors.borders
    color: Colors.background
    clip: true

    Behavior on implicitWidth {
      NumberAnimation {
        duration: 250
        easing.type: Easing.InOutCubic
      }
    }

    Behavior on implicitHeight {
      NumberAnimation {
        duration: 250
        easing.type: Easing.InOutCubic
      }
    }

    // LISTADO DE MODULOS

    Base {
      activeWorkspace: root.activeWorkspace
      currentModule: root.currentModule
      modules: root.modules
    }

    Workspaces {
      currentModule: root.currentModule
      modules: root.modules
    }

    Wallpaper {
      currentModule: root.currentModule
      modules: root.modules
    }

    Launcher {
      currentModule: root.currentModule
      modules: root.modules
    }

    Power {
      currentModule: root.currentModule
      modules: root.modules
    }
  }
}