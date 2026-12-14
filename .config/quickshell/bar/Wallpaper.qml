import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import Qt.labs.folderlistmodel

// 640 x 360

Item {
  id: compWallpaper

  required property string currentModule
  required property var modules

  property int ant: 0
  property int sig: 0

  anchors.fill: parent
  visible: currentModule == "wallpapers"

  function getFilePos() {
    for (let a = 0; a < listImgs.count; a++) {
      if(listImgs.get(a, "filePath") == lastWallpaper.text()) {
        return a
      }
    }
  }

  FileView {
    id: lastWallpaper
    path: Quickshell.stateDir + "/wallpaper.txt"
    watchChanges: true

    onLoaded: () => {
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
    onFileChanged: {
      this.reload()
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
    id: listImgs
    sortField: FolderListModel.Name
    folder: "file://" + Quickshell.env("HOME") + "/Pictures/wallpapers"
    nameFilters: ["*.png","*.jpg","*.jpeg","*.webp"]
    showDirs: false
    showFiles: true
    caseSensitive: false

    onStatusChanged: {
      if (status == FolderListModel.Ready) {
        console.log("redi")
      }
    }
  }

  Rectangle {
    x: 20
    anchors.verticalCenter: parent.verticalCenter
    width: 160
    height: 90
    color: "#ffffff"
    radius: 16

    Image {
      anchors.fill: parent
      fillMode: Image.PreserveAspectCrop
      source: listImgs.get(getFilePos() > 0 ? getFilePos() - 1 : listImgs.count - 1, "filePath") || ""
    }

    MouseArea {
      anchors.fill: parent
      onClicked: {
        let pos = getFilePos()
        pos--;
        if (pos < 0) pos = listImgs.count - 1
        let select = listImgs.get(pos, "filePath")
        setWp.running = false
        setMatugen.running = false
        setWp.command = ["swaybg","-i", select, "-m", "fill"]
        setMatugen.command = ["matugen", "image", select, "--mode", "dark", "--source-color-index", "0"]
        setWp.running = true
        setMatugen.running = true
        lastWallpaper.setText(select)
        //root.currentModule = ""
      }
    }
  }

  Image {
    z: 2
    anchors.centerIn: parent
    width: 640
    height: 360
    source: lastWallpaper.text()
  }

  Rectangle {
    x: parent.width - 180
    anchors.verticalCenter: parent.verticalCenter
    width: 160
    height: 90
    color: "#ffffff"
    radius: 16

    Image {
      anchors.fill: parent
      fillMode: Image.PreserveAspectCrop
      source: listImgs.get(getFilePos() < listImgs.count - 1 ? getFilePos() + 1 : 0, "filePath") || ""
    }

    MouseArea {
      anchors.fill: parent
      onClicked: {
        let pos = getFilePos()
        pos++;
        if (pos >= listImgs.count) pos = 0
        let select = listImgs.get(pos, "filePath")
        setWp.running = false
        setMatugen.running = false
        setWp.command = ["swaybg","-i", select, "-m", "fill"]
        setMatugen.command = ["matugen", "image", select, "--mode", "dark", "--source-color-index", "0"]
        setWp.running = true
        setMatugen.running = true
        lastWallpaper.setText(select)
        //root.currentModule = ""
      }
    }
  }
}