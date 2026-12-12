import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Qt.labs.folderlistmodel

PopupWindow {
  id: compWallpaper
  required property var panel
  required property bool expanded
  required property int centerSize
  required property string currentModule

  property string activeWorkspace: "1"
  property int currentInterval: 1000
  property bool showImgs: false

  visible: currentModule == "wallpapers"
  anchor.window: panel
  anchor.rect.x: panel.width / 2
  anchor.rect.y: 0
  width: panel.width
  height: 240
  color: "transparent"

  FileView {
    id: lastWallpaper
    path: Quickshell.stateDir + "/wallpaper.txt"
    blockLoading: true

    onLoaded: () => {
      console.log("texto: " + text())
      if (text().trim() == "") {
        console.log("no hay un wallpaper definido")
        lastWallpaper.setText(Quickshell.env("HOME") + "/Pictures/wallpapers/anime-coffee-girl.jpg")
        setWp.running = false
        setWp.command = ["swaybg","-i", Quickshell.env("HOME") + "/Pictures/wallpapers/anime-coffee-girl.jpg", "-m", "fill"]
        setWp.running = true
      }
    }
    onLoadFailed: () => {
      lastWallpaper.setText(Quickshell.env("HOME") + "/Pictures/wallpapers/anime-coffee-girl.jpg")
      setWp.running = false
      setWp.command = ["swaybg","-i", Quickshell.env("HOME") + "/Pictures/wallpapers/anime-coffee-girl.jpg", "-m", "fill"]
      setWp.running = true
    }
  }

  Process {
    id: setWp
    command: ["swaybg","-i", lastWallpaper.text(), "-m", "fill"]
    running: true
  }

  Process {
    id: setMatugen
    command: ["matugen", "image", lastWallpaper.text(), "--mode", "dark", "--source-color-index", "0"]
    running: true
  }

  Timer {
    id: closing
    interval: 100
    repeat: false
    onTriggered: () => {
      root.currentModule = ""
    }
  }

  Rectangle {
    anchors.horizontalCenter: parent.horizontalCenter
    width: expanded ? centerSize : 80
    height: expanded ? parent.height : 32
    radius: 16
    color: "#140e1e"
    
    // quitar al terminar
    MouseArea {
      anchors.fill: parent
      onClicked: () => {
        root.expanded = false
        closing.restart()
      }
    }

    FolderListModel {
      id: imgs
      folder: "file://" + Quickshell.env("HOME") + "/Pictures/wallpapers"
      nameFilters: ["*.png","*.jpg","*.jpeg","*.webp"]
      showDirs: false
      showFiles: true
      caseSensitive: false
    }

    Behavior on width {
      NumberAnimation {
        duration: 100
        easing.type: Easing.InOutCubic
      }
    }

    Behavior on height {
      NumberAnimation {
        duration: 100
        easing.type: Easing.InOutCubic
      }
    }

    ScrollView {
      anchors.fill: parent
      RowLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 16
        Repeater {
          model: imgs
          delegate: Image {
            Layout.preferredWidth: 120
            Layout.preferredHeight: 208
            source: fileUrl
            fillMode: Image.PreserveAspectCrop

            MouseArea {
              anchors.fill: parent
              onClicked: () => {
                setWp.running = false
                setMatugen.running = false
                lastWallpaper.setText(filePath)
                setWp.command = ["swaybg","-i", filePath, "-m", "fill"]
                setMatugen.command = ["matugen", "image", filePath, "--mode", "dark", "--source-color-index", "0"]
                setWp.running = true
                setMatugen.running = true
                root.expanded = false
                closing.restart()
              }
            }
          }
        }
      }
    }
  }
}