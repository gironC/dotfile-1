import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
  Layout.preferredWidth: 32
  Layout.preferredHeight: 32

  RectangularShadow { 
    anchors.centerIn: parent
    implicitWidth: 32
    implicitHeight: 32
    z: 1
    radius: 16
    color: "white"
    blur: 8
    spread: 0
  }

  Rectangle {
    implicitWidth: 32
    implicitHeight: 32
    z:2
    radius: 16
    color: "#140e1e"

    Text {
      anchors.centerIn: parent
      text: "\uf0f3"
      color: "white"
    }
  }
}
