//@ pragma NativeTextRendering
//@ pragma UseQApplication

import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import Quickshell.Services.SystemTray
import Quickshell.Services.UPower
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

ShellRoot {
    id: root

    Notifications {}
    Osd {}

    // Vague colors
    readonly property color bgSurface: "#1f1f1f"
    readonly property color bgVoid: "#1f1f1f"
    readonly property color borderSubtle: "#474138"
    readonly property color fgPrimary: "#cfc8ba"
    readonly property color fgMuted: "#e6e0d3"
    readonly property string fontFamily: "IoskeleyMono Nerd Mono"

    // Keeps the default sink's volume/mute properties live
    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    // Wakes only when the displayed minute changes
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    PanelWindow {
        id: bar
        anchors {
            top: true
            left: true
            right: true
        }
        margins {
            top: 6
            left: 10
            right: 10
        }
        implicitHeight: 34
        color: "transparent"

        Item {
            anchors.fill: parent
            anchors.leftMargin: 10
            anchors.rightMargin: 10

            // LEFT: Hyprland workspaces
            RowLayout {

                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                spacing: 6

                Repeater {
                    model: Hyprland.workspaces

                    delegate: Rectangle {
                        id: wsDelegate
                        required property var modelData
                        readonly property bool isFocused: modelData.focused ?? modelData.active ?? false

                        implicitWidth: Math.max(24, wsLabel.implicitWidth + 20)
                        implicitHeight: 30
                        color: isFocused ? root.fgPrimary : root.bgSurface
                        border.width: 2
                        border.color: isFocused ? root.fgPrimary : root.borderSubtle

                        Text {
                            id: wsLabel
                            anchors.centerIn: parent
                            text: wsDelegate.modelData.name || wsDelegate.modelData.id
                            color: wsDelegate.isFocused ? root.bgVoid : root.fgMuted
                            font.family: root.fontFamily
                            font.pixelSize: 18
                            font.bold: wsDelegate.isFocused
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                const ws = wsDelegate.modelData;
                                if (!ws)
                                    return;
                                if (ws.id > 0) {
                                    Hyprland.dispatch(`hl.dsp.focus({ workspace = ${ws.id} })`);
                                } else if (ws.name) {
                                    Hyprland.dispatch(`hl.dsp.focus({ workspace = "name:${ws.name}" })`);
                                }
                            }
                        }
                    }
                }
            }

            // CENTER: Clock
            Rectangle {
                anchors.centerIn: parent
                color: root.bgSurface
                implicitWidth: clockText.implicitWidth + 26
                implicitHeight: clockText.implicitHeight + 14
                border.color: root.borderSubtle
                border.width: 4


                Text {
                    id: clockText
                    anchors.centerIn: parent
                    text: Qt.formatDateTime(clock.date, "HH:mm")
                    color: root.fgPrimary
                    font.family: root.fontFamily
                    font.pixelSize: 19
                    font.bold: true
                }
            }

            // RIGHT: Audio, battery, tray
            RowLayout {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                spacing: 8

                Rectangle {
                    id: vol
                    readonly property var sink: Pipewire.defaultAudioSink
                    readonly property bool ready: !!(sink && sink.ready && sink.audio)
                    readonly property bool muted: ready && sink.audio.muted
                    readonly property int pct: ready ? Math.round(sink.audio.volume * 100) : 0

                    visible: ready
                    implicitWidth: volLabel.implicitWidth + 28
                    implicitHeight: volLabel.implicitHeight + 16
                    color: root.bgSurface
                    border.width: 2
                    border.color: root.borderSubtle

                    Text {
                        id: volLabel
                        anchors.centerIn: parent
                        readonly property string icon: {
                            if (vol.muted)
                                return "󰝟";
                            if (vol.pct < 34)
                                return "󰕿";
                            if (vol.pct < 67)
                                return "󰖀";
                            return "󰕾";
                        }
                        text: icon + " " + vol.pct + "%"
                        color: vol.muted ? root.fgMuted : root.fgPrimary
                        font.family: root.fontFamily
                        font.pixelSize: 15
                        font.bold: true
                    }
                }

                Rectangle {
                    id: batt
                    readonly property var bat: UPower.displayDevice
                    readonly property bool ready: !!(bat && bat.ready)
                    readonly property int pct: ready ? Math.round(bat.percentage * 100) : 0
                    readonly property bool pluggedIn: !UPower.onBattery

                    visible: ready
                    implicitWidth: batLabel.implicitWidth + 28
                    implicitHeight: batLabel.implicitHeight + 16
                    color: root.bgSurface
                    border.width: 2
                    border.color: root.borderSubtle

                    Text {
                        id: batLabel
                        anchors.centerIn: parent
                        readonly property string icon: {
                            if (batt.pluggedIn)
                                return "󰂄";
                            if (batt.pct <= 15)
                                return "󰂃";
                            if (batt.pct <= 45)
                                return "󰂀";
                            return "󰁹";
                        }
                        text: icon + " " + batt.pct + "%"
                        color: batt.pluggedIn ? root.fgPrimary : (batt.pct <= 20 ? "#e0829d" : root.fgMuted)
                        font.family: root.fontFamily
                        font.pixelSize: 15
                        font.bold: true
                    }
                }

                Rectangle {
                    id: trayChip
                    visible: trayRepeater.count > 0
                    implicitWidth: trayRow.implicitWidth + 34
                    implicitHeight: 34
                    color: root.bgSurface
                    border.width: 2
                    border.color: root.borderSubtle

                    RowLayout {
                        id: trayRow
                        anchors.centerIn: parent
                        spacing: 14

                        Repeater {
                            id: trayRepeater
                            model: SystemTray.items

                            delegate: Item {
                                id: trayDelegate
                                required property var modelData
                                implicitWidth: 17
                                implicitHeight: 17

                                QsMenuAnchor {
                                    id: menuAnchor
                                    menu: trayDelegate.modelData.menu
                                    anchor.window: bar
                                    anchor.edges: Edges.Bottom | Edges.Right
                                    anchor.gravity: Edges.Bottom | Edges.Left

                                    anchor.onAnchoring: {
                                        const pos = bar.contentItem.mapFromItem(trayDelegate, 0, trayDelegate.height);
                                        anchor.rect = Qt.rect(pos.x, pos.y, trayDelegate.width, trayDelegate.height);
                                    }
                                }

                                IconImage {
                                    anchors.fill: parent
                                    source: trayDelegate.modelData.icon
                                    implicitSize: 19
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    acceptedButtons: Qt.LeftButton | Qt.RightButton
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: mouse => {
                                        const item = trayDelegate.modelData;
                                        if (mouse.button === Qt.LeftButton) {
                                            if (!item.onlyMenu)
                                                item.activate();
                                            else if (item.hasMenu)
                                                menuAnchor.open();
                                        } else if (item.hasMenu) {
                                            menuAnchor.open();
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
