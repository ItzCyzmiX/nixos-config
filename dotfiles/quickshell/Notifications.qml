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
        console.log(n.body, n.summary)
        n.tracked = true
      }
    }

    PanelWindow {
      anchors {
        top: true;
        right: true 
      }
      margins {
        top: 12
        right: 12
      }

      implicitWidth: 380
      implicitHeight: Math.max(1, columm.implicitHeight)
      color: "transparent"
      exclusionMode: ExclusionMode.Ignore

      ColumnLayout { 
        id: columm
        width: parent.width 
        spacing: 10

        Repeater {
          model: server.trackedNotifications
          
          delegate: Rectangle {
            id: card 
            required property var modelData 

            Layout.fillWidth: true 
            Layout.preferredHeight: 60
            color: "white"
    
          }

        }
      }


    }
 }
