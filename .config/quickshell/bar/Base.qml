import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
  required property var modules
  required property string currentModule
  
  anchors.fill: parent
  visible: root.currentModule == "base"

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }
  
  RowLayout {
    anchors.fill: parent
    spacing: 4

    Rectangle {
      Layout.preferredWidth: 40
      Layout.preferredHeight: 32
      color: "transparent"

      Text {
        anchors.centerIn: parent
        text: "\uf0f3"
        color: "#140e1e"
      }
    }

    Rectangle {
      Layout.fillWidth: true
      Layout.preferredHeight: 32
      color: "transparent"
      Text {
        anchors.centerIn: parent
        text: Qt.formatDateTime(clock.date, "hh:mm")
        color: "#140e1e"
      }
    }

    Rectangle {
      Layout.preferredWidth: 40
      Layout.preferredHeight: 32
      color: "transparent"

      Text {
        anchors.centerIn: parent
        text: "\uf014"
        color: "#140e1e"
      }
    }
  }
}
