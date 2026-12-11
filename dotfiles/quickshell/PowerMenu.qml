//@ pragma NativeTextRendering

import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

ShellRoot {
    id: root

    // Palette matching the bar
    readonly property color bgSurface: "#1a1726"
    readonly property color bgVoid: "#13111c"
    readonly property color borderSubtle: "#2c2740"
    readonly property color fgPrimary: "#c7bfe6"
    readonly property color fgMuted: "#7a7296"
    readonly property string fontFamily: "IoskeleyMono Nerd Mono"

    readonly property var actions: [
        {
            label: "Sleep",
            icon: "󰤄",
            key: "s",
            cmd: ["sh", "-c", "hyperlock & systemctl suspend"]
        },
        {
            label: "Reboot",
            icon: "󰜉",
            key: "r",
            cmd:["sh", "-c", "hyprshutdown && systemctl reboot"]
        },
        {
            label: "Shut down",
            icon: "󰐥",
            key: "p",
            cmd: ["sh", "-c", "hyprshutdown && systemctl poweroff"]
        }
    ]

    property int selected: 0

    function run(i) {
        Quickshell.execDetached(actions[i].cmd);
        Qt.quit();
    }

    Variants {
        model: Quickshell.screens

        delegate: PanelWindow {
            id: win
            required property var modelData
            screen: modelData

            anchors {
                top: true
                bottom: true
                left: true
                right: true
            }
            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.namespace: "powermenu"
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

            // Semi-transparent tint; Hyprland blurs what's behind it
            color: Qt.rgba(0.075, 0.067, 0.11, 0.55)

            // Click on empty space closes the menu
            MouseArea {
                anchors.fill: parent
                onClicked: Qt.quit()
            }

            Item {
                id: keyScope
                anchors.fill: parent
                focus: true
                Component.onCompleted: forceActiveFocus()

                Keys.onPressed: event => {
                    const n = root.actions.length;
                    if (event.key === Qt.Key_Escape || event.key === Qt.Key_Q) {
                        Qt.quit();
                    } else if (event.key === Qt.Key_Left || event.key === Qt.Key_H) {
                        root.selected = (root.selected + n - 1) % n;
                    } else if (event.key === Qt.Key_Right) {
                        root.selected = (root.selected + 1) % n;
                    } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                        root.run(root.selected);
                    } else {
                        for (let i = 0; i < n; i++) {
                            if (event.text === root.actions[i].key)
                                root.run(i);
                        }
                    }
                }

                RowLayout {
                    id: menuRow
                    anchors.centerIn: parent
                    spacing: 16

                    property real intro: 0
                    opacity: intro
                    transform: Translate {
                        y: (1 - menuRow.intro) * 18
                    }

                    NumberAnimation on intro {
                        from: 0
                        to: 1
                        duration: 220
                        easing.type: Easing.OutCubic
                    }

                    Repeater {
                        model: root.actions

                        delegate: Rectangle {
                            id: btn
                            required property var modelData
                            required property int index
                            readonly property bool isSelected: root.selected === index

                            implicitWidth: 150
                            implicitHeight: 150
                            color: isSelected ? root.fgPrimary : root.bgSurface
                            border.width: 2
                            border.color: isSelected ? root.fgPrimary : root.borderSubtle

                            scale: isSelected ? 1.07 : 1.0
                            z: isSelected ? 1 : 0

                            Behavior on scale {
                                NumberAnimation {
                                    duration: 120
                                    easing.type: Easing.OutCubic
                                }
                            }

                            Behavior on color {
                                ColorAnimation {
                                    duration: 120
                                }
                            }

                            ColumnLayout {
                                anchors.centerIn: parent
                                spacing: 10

                                Text {
                                    Layout.alignment: Qt.AlignHCenter
                                    text: btn.modelData.icon
                                    color: btn.isSelected ? root.bgVoid : root.fgPrimary
                                    font.family: root.fontFamily
                                    font.pixelSize: 44
                                }

                                Text {
                                    Layout.alignment: Qt.AlignHCenter
                                    text: btn.modelData.label
                                    color: btn.isSelected ? root.bgVoid : root.fgMuted
                                    font.family: root.fontFamily
                                    font.pixelSize: 15
                                    font.bold: btn.isSelected
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onEntered: root.selected = btn.index
                                onClicked: root.run(btn.index)
                            }
                        }
                    }
                }
            }
        }
    }
}
