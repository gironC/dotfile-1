import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
  required property string activeWorkspace
  required property var modules
  required property string currentModule
  
  anchors.fill: parent
  visible: root.currentModule == "base"

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  Rectangle {
    implicitWidth: 40
    implicitHeight: 32
    color: "transparent"

    Text {
      anchors.centerIn: parent
      text: activeWorkspace
      font.pointSize: 10
      color: Colors.text
    }
  }

  Rectangle {
    anchors.centerIn: parent
    implicitWidth: 80
    implicitHeight: 32
    color: "transparent"
    Text {
      font.weight: 700
      anchors.centerIn: parent
      text: Qt.formatDateTime(clock.date, "hh:mm")
      color: Colors.text
    }
  }

  Rectangle {
    x: 120
    implicitWidth: 40
    implicitHeight: 32
    color: "transparent"

    Text {
      anchors.centerIn: parent
      text: "\uf011"
      font.pointSize: 12
      color: Colors.text
    }

    MouseArea {
      anchors.fill: parent
      onClicked: {
        root.currentModule = "power"
      }
    }
  }
}
