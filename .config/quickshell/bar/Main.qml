import Quickshell
import QtQuick
import QtQuick.Layouts

Rectangle {
  required property bool expanded
  required property int centerSize
  required property string currentModule

  Layout.preferredWidth : expanded && currentModule != "" ? centerSize : 80
  Layout.preferredHeight: 32
  radius: 16
  
  color: expanded ? "transparent" : "#140e1e"

  Behavior on Layout.preferredWidth {
    NumberAnimation {
      duration: 100
      easing.type: Easing.InOutCubic
    }
  }

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }
  
  Text {
    anchors.centerIn: parent
    text: Qt.formatDateTime(clock.date, "hh:mm")
    color: expanded ? "transparent" : "white"
  }
}