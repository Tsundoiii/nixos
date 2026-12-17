import QtQuick
import Quickshell.Services.Pipewire

import "../../utils"

Block {
    id: audio

    property PwNode sink: Pipewire.defaultAudioSink
    property bool enable: !sink?.audio?.muted

    color: SystemTheme.statusColor(SystemTheme.colors.aqua, enable)

    PwObjectTracker {
        objects: [audio.sink]
    }

    SystemText {
        function symbol(sink: PwNode): string {
            if (sink?.audio?.muted) {
                return "";
            } else if (sink?.audio?.volume === 0) {
                return "";
            } else if (sink?.audio?.volume < 0.5) {
                return "";
            } else {
                return "";
            }
        }

        text: `${symbol(parent.sink)} ${Math.round(parent.sink?.audio?.volume * 100)}%`
        color: !audio.enable ? SystemTheme.colors.fg : SystemTheme.colors.bg0
    }
}
