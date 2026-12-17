import Quickshell
import Quickshell.Io
import QtQuick

Item {
  id: visualizer

  property int barCount: 6

  property var barLevels: {
     let init = []
     for (let a = 0; a < barCount; a++) {
      init.push(0.0)
     }
     return init
  }

  readonly property string cavaConfig: [
    "[general]",
    "bars = " + visualizer.barCount,
    "framerate = 30",
    "[output]",
    "method = raw",
    "raw_target = /dev/stdout",
    "data_format = ascii",
    "ascii_max_range = 1000",
    "bar_delimiter = 59"
  ].join("\\n")

  Process {
    id: cavaProcess
    running: true
    command: ["bash", "-c", "cava -p <(printf '" + visualizer.cavaConfig + "\\n')"]
    stdout: SplitParser {
      onRead: data => {
        let cleanData = data.trim()
        if (cleanData.length == 0) return
        let tokens = cleanData.split(";")
        let avaliableTokens = Math.min(tokens.length, visualizer.barCount)
        let nextLevels = []

        for (let a = 0; a < visualizer.barCount; a++) {
          let rawAmplitude = a < avaliableTokens ? (parseInt(tokens[a]) || 0): 0
          let normalizedLevel = Math.max(0.0, Math.min(1.0, rawAmplitude / 1000.0))
          nextLevels.push(normalizedLevel)
        }
        visualizer.barLevels = nextLevels
      }
    }

    stderr: SplitParser {
      onRead: data => console.log("error", data)
    }
  }
}