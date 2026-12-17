import Quickshell
import Quickshell.Io
import QtQuick

Item {
  required property string currentModule
  required property var modules
  required property var players
  required property var activePlayer
  required property var playerIsActive

  anchors.fill: parent
  visible: currentModule == "power"
  focus: true

  Keys.onEscapePressed: playerIsActive ? root.currentModule = "player" : root.currentModule = "base"

  Process {
    id: cmdOff
    command: ["systemctl", "poweroff"]
  }

  Process {
    id: cmdReboot
    command: ["systemctl", "reboot"]
  }

  Process {
    id: cmdLogoff
    command: ["hyprctl", "dispatch", "hl.dsp.exit()"]
  }

  Rectangle {
    x: 20
    y: 20
    implicitWidth: 80
    implicitHeight: 80
    radius: 8
    border.width: 2
    border.color: Colors.borders
    color: "transparent"

    Text {
      anchors.centerIn: parent
      font.pointSize: 40
      text: "\uf011"
      color: Colors.text
    }

    MouseArea {
      anchors.fill: parent
      onClicked: {
        cmdOff.running = true
      }
    }
  }

  Rectangle {
    x: 120
    y: 20
    implicitWidth: 80
    implicitHeight: 80
    radius: 8
    border.width: 2
    border.color: "#140e1e"
    color: "transparent"

    Text {
      anchors.centerIn: parent
      font.pointSize: 40
      text: "\uead2"
      color: Colors.text
    }

    MouseArea {
      anchors.fill: parent
      onClicked: {
        cmdReboot.running = true
      }
    }
  }

  Rectangle {
    x: 220
    y: 20
    implicitWidth: 80
    implicitHeight: 80
    radius: 8
    border.width: 2
    border.color: "#140e1e"
    color: "transparent"

    Text {
      anchors.centerIn: parent
      font.pointSize: 40
      text: "\uf456"
      color: Colors.text
    }

    MouseArea {
      anchors.fill: parent
      onClicked: {
        lock.locked = true
      }
    }
  }

  Rectangle {
    x: 320
    y: 20
    implicitWidth: 80
    implicitHeight: 80
    radius: 8
    border.width: 2
    border.color: "#140e1e"
    color: "transparent"

    Text {
      anchors.centerIn: parent
      font.pointSize: 40
      text: "\uf090"
      color: Colors.text
    }

    MouseArea {
      anchors.fill: parent
      onClicked: {
        cmdLogoff.running = true
      }
    }
  }
}