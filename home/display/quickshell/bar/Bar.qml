import QtQuick
import QtQuick.Layouts
import Quickshell

import "blocks"
import "../utils"

PanelWindow {
    id: bar

    property real margin: height / 8
    property real blockHeight: height * 0.75

    color: SystemTheme.colors.bg0

    anchors {
        top: true
        left: true
        right: true
    }

    RowLayout {
        spacing: bar.height / 8

        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: bar.margin

        Network {
            implicitHeight: bar.blockHeight
        }

        Tray {
            spacing: bar.height / 8
            blockHeight: bar.blockHeight
        }
    }

    Time {
        anchors.centerIn: parent
    }

    RowLayout {
        spacing: bar.height / 8

        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.rightMargin: bar.margin

        Hardware {
            implicitHeight: bar.blockHeight
        }

        Audio {
            implicitHeight: bar.blockHeight
        }

        Battery {
            implicitHeight: bar.blockHeight
        }
    }
}
