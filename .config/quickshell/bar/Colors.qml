pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: colors

  property alias text: json.text
  property alias secondaryText: json.secondaryText
  property alias borders: json.borders
  property alias shadow: json.shadow
  property alias background: json.background

  FileView {
    path: Qt.resolvedUrl("./colors.json")
    watchChanges: true
    onFileChanged: reload()

    JsonAdapter {
      id: json

      property string text: "#140e1e"
      property string secondaryText: "140e1e"
      property string borders: "#140e1e"
      property string shadow: "#140e1e"
      property string background: "#ffffff"
    }

    onLoaded: {
      colors.text = json.text
      colors.secondaryText = json.secondaryText
      colors.borders = json.borders
      colors.shadow = json.shadow
      colors.background = json.background
    }
  }
}