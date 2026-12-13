import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts

 Scope {
   id: root
   NotificationServer {
      id: server
      actionsSupported: true
      bodySupported: true
      imageSupported: true

      onNotification: n => {
        n.tracked = true
      }
    }

    PanelWindow {
      anchors {
        top: true;
        right: true
      }
      margins {
        top: 48
        right: 18
      }

      implicitWidth: 380
      implicitHeight: Math.max(1, columm.implicitHeight)
      color: "transparent"

      WlrLayershell.layer: WlrLayer.Overlay
      exclusionMode: ExclusionMode.Ignore

      ColumnLayout {
        id: columm
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: 10

        Repeater {
          model: server.trackedNotifications

          delegate: Rectangle {
            id: card
            required property var modelData

            property real shrink: 1
            readonly property real fullHeight: Math.max(70, layout.implicitHeight + layout.anchors.margins * 2)

            clip: true
            Layout.fillWidth: true
            Layout.preferredHeight: fullHeight * shrink
            color: "#141415"
            border.width: 1
            border.color: "#bb9dbd"

            NumberAnimation {
                id: closeAnim
                target: card
                property: "opacity"
                to: 0
                duration: 150
                easing.type: Easing.OutQuad
                onFinished: card.modelData.dismiss()
            }

            Timer {
              id: dismissTimer
              running: true
              interval: 5000
              onTriggered: closeAnim.start()
            }

            RowLayout {
              id: layout
              anchors.fill: parent
              anchors.margins: 20
              spacing: 10

              Image {
                Layout.preferredHeight: 36
                Layout.preferredWidth: 36
                Layout.alignment: Qt.AlignTop
                fillMode: Image.PreserveAspectFit
                visible: source.toString() !== ""
                source: card.modelData.image || card.modelData.appIcon || ""
              }

              ColumnLayout {
                Layout.fillWidth: true
                spacing: 5

                Text {
                  visible: text !== ""
                  Layout.fillWidth: true
                  text: card.modelData.summary
                  color: "#cdcdcd"
                  font.pixelSize: 18
                  font.bold: true
                  elide: Text.ElideRight
                  maximumLineCount: 1
                }

                Text {
                  visible: text !== ""
                  Layout.fillWidth: true
                  text: card.modelData.body
                  color: "#878787"
                  font.pixelSize: 16
                  font.bold: true
                  wrapMode: Text.WordWrap
                  maximumLineCount: 5
                }
              }
            }

            MouseArea {
              hoverEnabled: true
              anchors.fill: parent
              onClicked: card.modelData.actions.length > 0 && card.modelData.actions[0].invoke()
              onEntered: dismissTimer.running = false
              onExited: dismissTimer.running = true
            }

          }

        }
      }

    }
 }
