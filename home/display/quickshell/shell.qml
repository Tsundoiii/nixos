import Quickshell

import "bar"

ShellRoot {
    Variants {
        model: Quickshell.screens

        Scope {
            id: display

            required property ShellScreen modelData

            Background {
                monitor: display.modelData
            }

            Bar {
                screen: display.modelData
                implicitHeight: display.modelData.height * 0.04
            }
        }
    }
}
