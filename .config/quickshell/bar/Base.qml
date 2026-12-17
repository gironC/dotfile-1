import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
  id: base

  required property string activeWorkspace
  required property var modules
  required property string currentModule
  required property var players
  required property var activePlayer
  required property var playerIsActive
  
  anchors.fill: parent
  visible: currentModule == "base" || currentModule == "player"

  Component.onCompleted: {
    console.log(visualizer.barLevels)
  }

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  RowLayout {
    anchors.fill: parent
    spacing: 8

    Rectangle {
      Layout.preferredWidth: 40
      Layout.preferredHeight: 32
      color: "transparent"

      Text {
        anchors.centerIn: parent
        text: activeWorkspace
        font.pointSize: 10
        color: Colors.text
      }
    }

    Rectangle {
      visible: !base.playerIsActive
      Layout.fillWidth: true
      Layout.preferredHeight: 32
      color: "transparent"

      Text {
        font.weight: 700
        anchors.centerIn: parent
        text: Qt.formatDateTime(clock.date, "hh:mm")
        color: Colors.text
      }
    }

    Rectangle {
      visible: base.playerIsActive
      Layout.fillWidth: true
      Layout.preferredHeight: 32
      color: "transparent"
      clip: true

      RowLayout {
        Rectangle {
          Layout.preferredHeight: 24
          Layout.preferredWidth: 24
          color: "transparent"
          radius: 4
          border.width: 2
          border.color: Colors.borders

          Text {
            anchors.centerIn: parent
            font.pointSize: 12
            text: "\uf100"
            color: Colors.text
          }

          MouseArea {
            anchors.fill: parent
            onClicked: base.activePlayer.previous()
          }
        }

        Rectangle {
          Layout.preferredHeight: 24
          Layout.preferredWidth: 24
          color: "transparent"
          radius: 4
          border.width: 2
          border.color: Colors.borders

          Text {
            anchors.centerIn: parent
            font.pointSize: 12
            text: "\uf04b"
            color: Colors.text
          }

          MouseArea {
            anchors.fill: parent
            onClicked: base.activePlayer.togglePlaying()
          }
        }

        Rectangle {
          Layout.preferredHeight: 24
          Layout.preferredWidth: 24
          color: "transparent"
          radius: 4
          border.width: 2
          border.color: Colors.borders

          Text {
            anchors.centerIn: parent
            font.pointSize: 12
            text: "\uf101"
            color: Colors.text
          }

          MouseArea {
            anchors.fill: parent
            onClicked: base.activePlayer.next()
          }
        }

        Rectangle {
          Layout.preferredWidth: 84
          Layout.preferredHeight: 24
          border.width: 2
          border.color: Colors.borders
          radius: 4
          color: "transparent"

          Row {
            anchors.fill: parent
            anchors.margins: 8
            spacing: 4

            Repeater {
              model: visualizer.barLevels

              Item {
                width: 8
                height: parent.height

                Rectangle {
                  anchors.centerIn: parent
                  width: parent.width
                  height: Math.max(1, parent.height * modelData)
                  color: Colors.borders

                  Behavior on height {
                    NumberAnimation {
                      duration: 50
                      easing.type: Easing.OutQuad
                    }
                  }
                }
              }
            }
          } 
        }

        Image {
          Layout.preferredWidth: 24
          Layout.preferredHeight: 24
          source: base.playerIsActive ? base.activePlayer?.trackArtUrl : ""
          fillMode: Image.PreserveAspectCrop
        }

        Column {
          Layout.fillWidth: true
          Layout.preferredHeight: 32
          clip: true
          Text {
            color: Colors.text
            font.pointSize: 8
            font.weight: 800
            text: base.playerIsActive ? base.activePlayer?.trackTitle : ""
          }

          Text {
            color: Colors.secondaryText
            font.pointSize: 6
            text: base.playerIsActive ? base.activePlayer?.trackArtist : ""
          }
        }
      }
    }

    Rectangle {
      Layout.preferredWidth: 40
      Layout.preferredHeight: 32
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
}
