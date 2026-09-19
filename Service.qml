import QtQuick
import Quickshell
import Quickshell.Wayland

// Mac-style hot corners: an invisible 2x2 px hotspot in each configured corner
// of every monitor. Resting the pointer there briefly runs that corner's
// command. Each fires once per visit, and not over a fullscreen window, so
// games and videos are left alone.
Item {
  id: root

  // Injected by omarchy-shell (the service loader).
  property var shell: null

  // What each corner runs. An empty string leaves that corner off.
  readonly property var actions: ({
    topLeft: "omarchy-menu toggle",             // Omarchy menu, like Super+Space
    topRight: "omarchy-menu toggle system",     // System menu, like Super+Escape
    bottomLeft: "",
    bottomRight: ""
  })

  // How long the pointer must rest in a corner, so flicking past doesn't fire.
  readonly property int dwellMs: 150

  function run(command) {
    // Hyprland's fullscreen is 2 for true fullscreen (1 is just maximized).
    Quickshell.execDetached(["bash", "-c",
      "[[ $(hyprctl activewindow -j | jq -r '.fullscreen // 0') == 2 ]] || " + command])
  }

  component Corner: PanelWindow {
    id: corner
    property bool atTop: true
    property bool atLeft: true
    property string command: ""

    visible: command !== ""
    anchors { top: atTop; bottom: !atTop; left: atLeft; right: !atLeft }
    implicitWidth: 2
    implicitHeight: 2
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.namespace: "amorey-hotcorner"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      onEntered: dwell.restart()
      onExited: dwell.stop()
    }

    Timer {
      id: dwell
      interval: root.dwellMs
      onTriggered: root.run(corner.command)
    }
  }

  Variants {
    model: Quickshell.screens

    Scope {
      required property var modelData

      Corner { screen: modelData; atTop: true; atLeft: true; command: root.actions.topLeft }
      Corner { screen: modelData; atTop: true; atLeft: false; command: root.actions.topRight }
      Corner { screen: modelData; atTop: false; atLeft: true; command: root.actions.bottomLeft }
      Corner { screen: modelData; atTop: false; atLeft: false; command: root.actions.bottomRight }
    }
  }
}
