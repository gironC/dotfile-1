import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Mpris
import QtQuick
import QtQuick.Layouts

// componente principal, instancia el resto

ShellRoot {
  id: root

  property string activeWorkspace: "1"
  property string currentModule: "base"
  property var modules: [
    { name: "base", x: 160, y: 32 },
    { name: "workspaces", x: 240, y: 32 },
    { name: "wallpapers", x: 600, y: 400 },
    { name: "launcher", x: 480, y: 400 },
    { name: "power", x: 420, y: 120 },
    { name: "player", x: 600, y: 40 }
  ]

  readonly property var players: Mpris.players.values
  readonly property var activePlayer: {
    let act = players.find(x => x.isPlaying)
    act ? root.currentModule = "player" : root.currentModule = "base"
    return act
  }
  readonly property bool playerIsActive: {
    return players.some(x => x.isPlaying)
  }
  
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

  GlobalShortcut {
    name: "launcher"
    onPressed: {
      if (currentModule == "launcher") {
        currentModule = "base"
      } else {
        currentModule = "launcher"
      }
    }
  }

  LockScreen {
    id: lock
  }

  Visualizer {
    id: visualizer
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
    activeWorkspace: root.activeWorkspace
    currentModule: root.currentModule
    modules: root.modules
    players: root.players
    activePlayer: root.activePlayer
    playerIsActive: root.playerIsActive
  }
}
