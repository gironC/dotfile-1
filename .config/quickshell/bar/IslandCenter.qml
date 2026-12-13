import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
  required property var modules
  required property string currentModule

  Layout.alignment: Qt.AlignVCenter | Qt.AlignHCenter
  Layout.preferredWidth: 88
  Layout.preferredHeight: 40

  onCurrentModuleChanged: {
    console.log("currentModule", currentModule)
    if (currentModule == "") {
      Layout.preferredWidth = 88
    } else {
      Layout.preferredWidth = modules.find(x => x.name == currentModule).x
    }
  }

  Behavior on Layout.preferredWidth {
    NumberAnimation {
      duration: 250
      easing.type: Easing.InOutCubic
    }
  }

  RectangularShadow {
    anchors.centerIn: parent
    implicitWidth: parent.width - 8
    implicitHeight: parent.height - 8
    z: 1
    radius: 16
    color: "#ffffff"
    blur: 8
    spread: 0
  }

  Rectangle {
    anchors.centerIn: parent
    implicitHeight: parent.height - 8
    implicitWidth: parent.width - 8
    z: 2
    radius: 16
    
    color: "#140e1e"

    SystemClock {
      id: clock
      precision: SystemClock.Minutes
    }
    
    Text {
      anchors.centerIn: parent
      text: Qt.formatDateTime(clock.date, "hh:mm")
      color: "white"
    }

    /*MouseArea {
      anchors.fill: parent
      onClicked: {
        if (currentModule == "") {
          currentModule = "workspaces"
        } else {
          currentModule = ""
        }
      }
    }*/
  }
}
