import Quickshell.Io
import Quickshell // for PanelWindow
import QtQuick // for Text

// this is a test file to see if quickshell works
PanelWindow {
  anchors {
    top: true
  }
  id: root
  implicitWidth: 1885
  implicitHeight: 35

  Rectangle {
    width: 100
    border.width: 2
    color: "yellow"
  }
}