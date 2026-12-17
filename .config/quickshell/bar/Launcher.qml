import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.LocalStorage
import QtQuick.Effects
import Qt.labs.folderlistmodel

Item {
  id: launcher

  required property string currentModule
  required property var modules
  required property var players
  required property var activePlayer
  required property var playerIsActive

  property string filter: ""

  anchors.fill: parent
  visible: currentModule == "launcher"
  focus: true

  onVisibleChanged: {
    if (!visible) {
      list.currentIndex = -1
      filter = ""
      searcher.text = ""
    }
  }

  Keys.onEscapePressed: launcher.playerIsActive ? root.currentModule = "player" : root.currentModule = "base"

  Keys.onReturnPressed: {
    if(list.currentIndex >= 0) {
      list.currentItem.modelData.execute()
      launcher.playerIsActive ? root.currentModule = "player" : root.currentModule = "base"
    }
  }

  Keys.onPressed: (e) => {
    if (e.key == Qt.Key_Up && list.currentIndex > 0) {
      list.currentIndex--
    }
    if (e.key == Qt.Key_Down && list.currentIndex < list.count - 1) {
      list.currentIndex++
    }
  }

  Column {
    anchors.fill: parent
    anchors.margins: 16
    spacing: 16

    TextField {
      id: searcher
      placeholderText: "Buscar..."
      width: parent.width
      height: 48
      font.pointSize: 16
      focus: true

      onTextChanged: {
        launcher.filter = text
        list.currentIndex = -1
      }

      Keys.onEscapePressed: launcher.playerIsActive ? root.currentModule = "player" : root.currentModule = "base"
    }

    ScriptModel {
      id: listFilter
      values: {
        let apps = [...DesktopEntries.applications.values]
        let query = launcher.filter.toLowerCase()

        if (query == "") {
          return apps
        } else {
          return apps.filter(x => x.name.toLowerCase().includes(query) || (x.keywords || []).join(" ").toLowerCase().includes(query))
        }
      }

      
    }

    ListView {
      id: list
      width: parent.width
      height: 300
      clip: true
      model: listFilter.values
      delegate: Rectangle {
        id: item
        required property var modelData
        required property int index
        width: parent.width
        height: 48
        anchors.horizontalCenter: parent.horizontalCenter
        color: "transparent"
        border.width: index == list.currentIndex ? 2 : 0
        border.color: Colors.borders
        radius: 4
        Row {
          anchors.fill: parent
          anchors.centerIn: parent
          anchors.margins: 8
          spacing: 8

          IconImage {
            source: Quickshell.iconPath(modelData.icon, true)
            width: 32
            height: 32
          }

          Text {
            color: "#140e1e"
            text: modelData.name
            font.pointSize: 18
            verticalAlignment: Text.AlignVCenter
          }
        }

        MouseArea {
          anchors.fill: parent
          hoverEnabled: true
          onEntered: {
            list.currentIndex = index
          }
          onClicked: {
            item.modelData.execute()
            launcher.playerIsActive ? root.currentModule = "player" : root.currentModule = "base"
          }
        }
      }

      Keys.onEscapePressed: console.log('xd')
    }
  }

}