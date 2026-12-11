import QtQuick
import Qt.labs.folderlistmodel
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

ShellRoot {
    id: root

    // ───────────── THEME — swap these to match your bar ─────────────
    readonly property color cBg: "#0b0a0f"   // backdrop / bar background
    readonly property color cPanel: "#15131c"   // card + label surface
    readonly property color cText: "#e8e2d4"   // main text
    readonly property color cDim: "#6d6878"   // secondary text
    readonly property color cAccent: "#b3123f"   // selection border / highlights
    readonly property color cGhost: "#00e5ff"   // glitch offset layer
    readonly property int radius: 0           // 0 = sharp; raise for a softer bar
    // ────────────────────────────────────────────────────────────────

    readonly property string wallDir: Quickshell.env("QS_WALLPAPER_DIR") || (Quickshell.workingDirectory + "/nixos-config/assets/wallpapers")

    FolderListModel {
        id: walls
        folder: "file://" + root.wallDir
        nameFilters: ["*.jpg", "*.jpeg", "*.png", "*.webp", "*.bmp", "*.gif", "*.JPG", "*.PNG", "*.JPEG", "*.WEBP"]
        showDirs: false
        sortField: FolderListModel.Name
    }

    PanelWindow {
        id: win
        anchors {
            top: true
            bottom: true
            left: true
            right: true
        }
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
        WlrLayershell.namespace: "wallpaper-picker"

        // backdrop — click outside cards to close
        Rectangle {
            anchors.fill: parent
            color: Qt.rgba(root.cBg.r, root.cBg.g, root.cBg.b, 0.67)
            opacity: 0
            Component.onCompleted: opacity = 1
            Behavior on opacity {
                NumberAnimation {
                    duration: 180
                }
            }
            MouseArea {
                anchors.fill: parent
                onClicked: Qt.quit()
            }
        }

        FocusScope {
            anchors.fill: parent
            focus: true

            Keys.onPressed: e => {
                if (e.key === Qt.Key_Escape)
                    Qt.quit();
                else if (e.key === Qt.Key_Left || e.key === Qt.Key_H)
                    carousel.decrementCurrentIndex();
                else if (e.key === Qt.Key_Right || e.key === Qt.Key_L)
                    carousel.incrementCurrentIndex();
                else if (e.key === Qt.Key_Return || e.key === Qt.Key_Enter) {
                    if (walls.count > 0) {
                        Quickshell.execDetached(["awww", "img", "--transition-type", "center", "--transition-duration", "2", "--transition-fps", "60", walls.get(carousel.currentIndex, "filePath")]);
                        Qt.quit();
                    }
                }
            }

            // ── carousel ──
            PathView {
                id: carousel
                anchors.centerIn: parent
                width: parent.width
                height: 420
                model: walls
                pathItemCount: walls.count
                preferredHighlightBegin: 0.5
                preferredHighlightEnd: 0.5
                highlightRangeMode: PathView.StrictlyEnforceRange
                highlightMoveDuration: 320
                snapMode: PathView.SnapOneItem
                focus: false

                // horizontal distance between card centers (card is 350 wide)
                readonly property real cardSpacing: 290
                // path grows with the wallpaper count, but never exceeds the screen
                readonly property real pathLen: Math.min(width, Math.max(1, walls.count) * cardSpacing)
                // keep the (possibly shorter) path centered
                readonly property real pathStart: (width - pathLen) / 2

                path: Path {
                    startX: carousel.pathStart
                    startY: carousel.height / 2
                    PathAttribute {
                        name: "z"
                        value: 0

                    }
                    PathAttribute {
                        name: "sc"
                        value: 0.58
                    }
                    PathAttribute {
                        name: "op"
                        value: 0.35
                    }
                    PathLine {
                        x: carousel.pathStart + carousel.pathLen / 2
                        y: carousel.height / 2
                    }
                    PathAttribute {
                        name: "z"
                        value: 10
                    }
                    PathAttribute {
                        name: "sc"
                        value: 1.0
                    }
                    PathAttribute {
                        name: "op"
                        value: 1.0
                    }
                    PathLine {
                        x: carousel.pathStart + carousel.pathLen
                        y: carousel.height / 2
                    }
                    PathAttribute {
                        name: "z"
                        value: 0
                    }
                    PathAttribute {
                        name: "sc"
                        value: 0.58
                    }
                    PathAttribute {
                        name: "op"
                        value: 0.35
                    }
                }

                delegate: Item {
                    id: card
                    required property int index
                    required property url fileUrl
                    required property string filePath
                    required property string fileName

                    readonly property bool current: PathView.isCurrentItem
                    width: 350
                    height: 500
                    z: PathView.z
                    scale: PathView.sc
                    opacity: PathView.op

                    // shear → parallelogram cards
                    transform: Matrix4x4 {
                        matrix: Qt.matrix4x4(1, -0.18, 0, 0.18 * card.height / 2, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1)
                    }

                    Rectangle {
                        anchors.fill: parent
                        radius: root.radius
                        color: root.cPanel

                        clip: true

                        Image {
                            anchors.fill: parent
                            anchors.margins: 4
                            source: card.fileUrl
                            fillMode: Image.PreserveAspectCrop
                            asynchronous: true
                            cache: true
                            sourceSize.width: 640
                            sourceSize.height: 860
                            opacity: status === Image.Ready ? 1 : 0
                            Behavior on opacity {
                                NumberAnimation {
                                    duration: 200
                                }
                            }
                        }

                        // darken non-selected cards
                        Rectangle {
                            anchors.fill: parent
                            color: root.cBg
                            opacity: card.current ? 0 : 0.35
                            Behavior on opacity {
                                NumberAnimation {
                                    duration: 200
                                }
                            }
                        }
                    }
                }

                // wheel scrolling
                WheelHandler {
                    onWheel: e => e.angleDelta.y > 0 || e.angleDelta.x > 0 ? carousel.decrementCurrentIndex() : carousel.incrementCurrentIndex()
                }
            }
        }
    }
}