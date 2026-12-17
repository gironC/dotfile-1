import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import Qt.labs.folderlistmodel

WlSessionLock {
  id: lock

  WlSessionLockSurface {
    FileView {
      id: lastWallpaper
      path: Quickshell.stateDir + "/wallpaper.txt"
      watchChanges: true

      onFileChanged: {
        this.reload()
      }
    }
    Image {
      id: wallpaper
      anchors.fill: parent
      source: lastWallpaper.text()
      fillMode: Image.PreserveAspectCrop
    }

    MultiEffect {
      anchors.fill: parent
      source: wallpaper
      blurEnabled: true
      blur: 0.8
      blurMax: 64
      autoPaddingEnabled: false
    }

    Rectangle {
      anchors.centerIn: parent
      implicitWidth: 400
      implicitHeight: 600
      border.width: 2
      border.color: Colors.borders
      radius: 8
      color: Colors.background

      Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Rectangle {
          implicitWidth: 360
          implicitHeight: 340
          border.width: 2
          border.color: Colors.borders
          radius: 4
          color: Colors.background
        }

        Rectangle {
          implicitWidth: 360
          implicitHeight: 200
          border.width: 2
          border.color: Colors.borders
          radius: 4
          color: Colors.background

          Button {
            anchors.centerIn: parent
            text: "desbloquear"
            onClicked: lock.locked = false
          }
        }
      }
    }
  }
}