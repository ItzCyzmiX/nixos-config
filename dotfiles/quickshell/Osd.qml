import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Layouts

Scope {
    id: osdScope

    // Vague theme
    readonly property color bgSurface: "#1a1726"
    readonly property color bgVoid: "#13111c"
    readonly property color borderSubtle: "#2c2740"
    readonly property color fgPrimary: "#c7bfe6"
    readonly property color fgMuted: "#7a7296"
    readonly property color accentAlert: "#d8647e"
    readonly property string fontFamily: "IoskeleyMono Nerd Mono"

    // OSD state
    property string mode: "volume" // "volume" | "brightness"
    property int valuePct: 0
    property bool muted: false
    property bool active: false
    property bool initialized: false
    property int lastBrightness: -1

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink, Pipewire.defaultAudioSource]
    }

    // Track PipeWire default sink volume and mute changes
    readonly property var sink: Pipewire.defaultAudioSink
    readonly property bool audioReady: !!(sink && sink.ready && sink.audio)
    readonly property int liveVolumePct: audioReady ? Math.round(sink.audio.volume * 100) : 0
    readonly property bool liveMuted: audioReady ? !!sink.audio.muted : false

    onLiveVolumePctChanged: {
        if (!audioReady)
            return;
        if (!osdScope.initialized) {
            osdScope.valuePct = liveVolumePct;
            osdScope.muted = liveMuted;
            return;
        }
        osdScope.showVolume(liveVolumePct, liveMuted);
    }

    onLiveMutedChanged: {
        if (!audioReady)
            return;
        if (!osdScope.initialized) {
            osdScope.valuePct = liveVolumePct;
            osdScope.muted = liveMuted;
            return;
        }
        osdScope.showVolume(liveVolumePct, liveMuted);
    }

    // Track PipeWire default source (microphone) volume and mute changes
    readonly property var mic: Pipewire.defaultAudioSource
    readonly property bool micReady: !!(mic && mic.ready && mic.audio)
    readonly property int liveMicPct: micReady ? Math.round(mic.audio.volume * 100) : 0
    readonly property bool liveMicMuted: micReady ? !!mic.audio.muted : false

    onLiveMicPctChanged: {
        if (!micReady || !osdScope.initialized)
            return;
        osdScope.showMic(liveMicPct, liveMicMuted);
    }

    onLiveMicMutedChanged: {
        if (!micReady || !osdScope.initialized)
            return;
        osdScope.showMic(liveMicPct, liveMicMuted);
    }

    // Poll backlight brightness lightly so external brightness keys trigger the OSD
    Process {
        id: brightnessPoller
        command: ["sh", "-c", "brightnessctl -m 2>/dev/null | awk -F, '{gsub(/%/,\"\",$4); print $4}'"]
        running: false

        stdout: SplitParser {
            onRead: line => {
                const parsed = parseInt(line.trim(), 10);
                if (isNaN(parsed))
                    return;

                const clamped = Math.max(0, Math.min(100, parsed));

                // First reading just records the baseline
                if (osdScope.lastBrightness < 0) {
                    osdScope.lastBrightness = clamped;
                    return;
                }

                // Only react to real brightness changes
                if (clamped !== osdScope.lastBrightness) {
                    osdScope.lastBrightness = clamped;
                    if (osdScope.initialized)
                        osdScope.showBrightness(clamped);
                }
            }
        }
    }

    Timer {
        id: brightnessPollTimer
        interval: 250
        repeat: true
        running: true
        triggeredOnStart: true
        onTriggered: {
            if (!brightnessPoller.running)
                brightnessPoller.running = true;
        }
    }

    // Mark initialized after initial state settles so startup doesn't pop up
    Timer {
        id: startupGraceTimer
        interval: 600
        repeat: false
        running: true
        onTriggered: {
            osdScope.initialized = true;
            if (osdScope.audioReady) {
                osdScope.valuePct = osdScope.liveVolumePct;
                osdScope.muted = osdScope.liveMuted;
            }
        }
    }

    // Auto-hide delay after the last change
    Timer {
        id: hideTimer
        interval: 1400
        repeat: false
        onTriggered: osdScope.active = false
    }

    function showVolume(pct, isMuted) {
        osdScope.mode = "volume";
        osdScope.valuePct = Math.max(0, Math.min(100, pct));
        osdScope.muted = !!isMuted;
        osdScope.active = true;
        hideTimer.restart();
    }

    function showMic(pct, isMuted) {
        osdScope.mode = "mic";
        osdScope.valuePct = Math.max(0, Math.min(100, pct));
        osdScope.muted = !!isMuted;
        osdScope.active = true;
        hideTimer.restart();
    }

    function showBrightness(pct) {
        osdScope.mode = "brightness";
        osdScope.muted = false;
        osdScope.valuePct = Math.max(0, Math.min(100, pct));
        osdScope.active = true;
        hideTimer.restart();
    }

    // Optional IPC / command interface if you want to trigger from scripts or Hyprland binds
    IpcHandler {
        target: "osd"

        function volume(pct: int, isMuted: bool): void {
            osdScope.showVolume(pct, isMuted);
        }

        function mic(pct: int, isMuted: bool): void {
            osdScope.showMic(pct, isMuted);
        }

        function brightness(pct: int): void {
            osdScope.showBrightness(pct);
        }
    }

    WlrLayershell {
        id: osdWindow
        // Stay visible until the fade-out finishes
        visible: osdScope.active || osdCard.opacity > 0

        anchors {
            top: true
        }
        margins {
            // Sits just below your 28px bar + 6px top margin
            top: 44
        }

        implicitWidth: 270
        implicitHeight: 44
        color: "transparent"

        // Avoid grabbing keyboard/pointer focus or reserving screen space
        exclusionMode: ExclusionMode.Ignore
        layer: WlrLayer.Overlay
        keyboardFocus: WlrKeyboardFocus.None
        namespace: "osd"

        Rectangle {
            id: osdCard
            anchors.fill: parent
            color: osdScope.bgSurface
            border.width: 2
            border.color: osdScope.muted ? osdScope.accentAlert : osdScope.borderSubtle
            radius: 0

            opacity: osdScope.active ? 1.0 : 0.0
            transform: Translate {
                y: osdScope.active ? 0 : -8
                Behavior on y {
                    NumberAnimation {
                        duration: 140
                        easing.type: Easing.OutCubic
                    }
                }
            }

            Behavior on opacity {
                NumberAnimation {
                    duration: 140
                    easing.type: Easing.OutCubic
                }
            }

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12
                spacing: 10

                Text {
                    id: osdIcon
                    Layout.alignment: Qt.AlignVCenter
                    text: {
                        if (osdScope.mode === "mic")
                            return osdScope.muted ? "󰍭" : "󰍬";
                        if (osdScope.mode === "volume") {
                            if (osdScope.muted || osdScope.valuePct === 0)
                                return "󰝟";
                            if (osdScope.valuePct < 34)
                                return "󰕿";
                            if (osdScope.valuePct < 67)
                                return "󰖀";
                            return "󰕾";
                        }
                        if (osdScope.valuePct < 34)
                            return "󰃞";
                        if (osdScope.valuePct < 67)
                            return "󰃟";
                        return "󰃠";
                    }
                    color: osdScope.muted ? osdScope.accentAlert : osdScope.fgPrimary
                    font.family: osdScope.fontFamily
                    font.pixelSize: 16
                    font.bold: true
                }

                // Progress bar track
                Rectangle {
                    id: track
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignVCenter
                    implicitHeight: 8
                    color: osdScope.bgVoid
                    border.width: 1
                    border.color: osdScope.borderSubtle
                    radius: 0

                    Rectangle {
                        id: fill
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.bottom: parent.bottom
                        anchors.margins: 1
                        readonly property int innerMaxWidth: Math.max(0, track.width - 2)
                        readonly property real ratio: osdScope.muted ? 0 : (osdScope.valuePct / 100.0)
                        width: Math.round(innerMaxWidth * Math.max(0, Math.min(1, ratio)))
                        color: osdScope.muted ? osdScope.accentAlert : osdScope.fgPrimary
                        radius: 0

                        Behavior on width {
                            NumberAnimation {
                                duration: 90
                                easing.type: Easing.OutQuad
                            }
                        }
                    }
                }

                Text {
                    id: osdValue
                    Layout.alignment: Qt.AlignVCenter
                    Layout.preferredWidth: 44
                    horizontalAlignment: Text.AlignRight
                    text: osdScope.muted ? "MUTE" : (osdScope.valuePct + "%")
                    color: osdScope.muted ? osdScope.accentAlert : osdScope.fgPrimary
                    font.family: osdScope.fontFamily
                    font.pixelSize: 14
                    font.bold: true
                }
            }
        }
    }
}
