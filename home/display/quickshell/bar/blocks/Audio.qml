import QtQuick
import Quickshell.Services.Pipewire

import "../../utils"

Block {
    id: audio

    property PwNode sink: Pipewire.defaultAudioSink

    color: SystemTheme.statusColor(SystemTheme.colors.aqua, !sink?.audio?.muted)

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
    }
}
