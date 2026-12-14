import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Effects
import Qt.labs.folderlistmodel

Item {
  id: compWallpaper

  required property string currentModule
  required property var modules

  property string activeWorkspace: "1"
  property int currentInterval: 1000
  property bool showImgs: false

  anchors.fill: parent
  visible: currentModule == "wallpapers"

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

  FolderListModel {
    id: imgs
    folder: "file://" + Quickshell.env("HOME") + "/Pictures/wallpapers"
    nameFilters: ["*.png","*.jpg","*.jpeg","*.webp"]
    showDirs: false
    showFiles: true
    caseSensitive: false
  }

  ScrollView {
    anchors.fill: parent
    anchors.margins: 16
    Row {

    }
    RowLayout {
      anchors.fill: parent
      spacing: 16
      Repeater {
        model: imgs
        delegate: Image {
          property int h: filePath == lastWallpaper.text() ? 40 : 120
          Layout.preferredWidth: 120
          Layout.preferredHeight: parent.height - h
          Layout.alignment: Qt.AlignVCenter
          source: fileUrl
          fillMode: Image.PreserveAspectCrop

          MouseArea {
            anchors.fill: parent
            onClicked: () => {
              console.log(filePath)
              console.log(lastWallpaper.text())
              setWp.running = false
              setMatugen.running = false
              lastWallpaper.setText(filePath)
              setWp.command = ["swaybg","-i", filePath, "-m", "fill"]
              setMatugen.command = ["matugen", "image", filePath, "--mode", "dark", "--source-color-index", "0"]
              setWp.running = true
              setMatugen.running = true
              root.currentModule = ""
            }
          }
        }
      }
    }
  }
}