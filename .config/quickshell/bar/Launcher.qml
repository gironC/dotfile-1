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
  required property string currentModule
  required property var modules

  anchors.fill: parent
  visible: currentModule == "launcher"

  ListView {
    anchors.fill: parent
    clip: true
    model: DesktopEntries.applications.values
    delegate: Item {
      required property var modelData

      width: parent.width
      height: 40
      anchors.horizontalCenter: parent.horizontalCenter
      Row {
        anchors.fill: parent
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
          elide: Text.elideRight
          verticalAlignment: Text.AlignVCenter
        }
      }

      MouseArea {
        anchors.fill: parent
        onClicked: {
          root.currentModule = "base"
          modelData.execute()
        }
      }
    }
  }
}