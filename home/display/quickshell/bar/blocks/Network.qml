import QtQuick
import Quickshell.Networking

import "../../utils"

Block {
    id: network

    property bool status: Networking.connectivity === NetworkConnectivity.Full

    color: SystemTheme.statusColor(SystemTheme.colors.yellow, status)

    SystemText {
        property NetworkDevice device

        text: `${connectionType()} ${connectivity()}`
        color: network.status ? SystemTheme.colors.bg0 : SystemTheme.colors.fg

        function connectionType() {
            for (const device of Networking.devices.values) {
                if (device.connected) {
                    this.device = device;

                    return device.type === DeviceType.Wired ? "󰈁" : "󰖩";
                }
            }

            return "";
        }

        function connectivity() {
            let text = "";

            switch (Networking.connectivity) {
            case NetworkConnectivity.None:
                return "(無網絡)";
            case NetworkConnectivity.Unknown:
                return "(未知)";
            case NetworkConnectivity.Portal:
                text += " (入口網)";
                break;
            case NetworkConnectivity.Limited:
                text += " (有限)";
                break;
            }

            for (const network of device.networks.values) {
                if (network.connected) {
                    return network.name + text;
                }
            }
        }
    }
}
