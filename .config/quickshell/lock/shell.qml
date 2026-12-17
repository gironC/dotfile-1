import Quickshell
import Quickshell.Wayland
import QtQuick.Controls

WlSessionLock {
  id: lock


  WlSessionLockSurface {
    Button {
      text: "desbloquear"
      onClicked: lock.locked = false
    }
  }
}