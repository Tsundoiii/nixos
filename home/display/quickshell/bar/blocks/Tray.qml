pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQml
import Quickshell.Services.SystemTray

import "../../utils"

RowLayout {
    id: tray

    required property real blockHeight

    Repeater {
        model: SystemTray.items

        Block {
            id: item

            required property SystemTrayItem modelData

            color: SystemTheme.colors.orange

            RowLayout {
                Image {
                    source: item.modelData.icon
                    fillMode: Image.PreserveAspectFit
                    Layout.preferredWidth: tray.blockHeight - item.margin * 2
                    Layout.preferredHeight: tray.blockHeight - item.margin * 2
                }

                SystemText {
                    text: item.modelData.tooltipDescription
                    visible: text
                }
            }
        }
    }
}
