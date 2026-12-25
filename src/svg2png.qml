// SPDX-License-Identifier: CC-BY-SA-3.0
// Usage: qml6 svg2png.qml -- IN.svg OUT.png WIDTH HEIGHT [BACKGROUND]
import QtQuick
import QtQuick.Window

Window {
    id: root
    readonly property var args: Qt.application.arguments.slice(Qt.application.arguments.indexOf("--") + 1)
    width: Number(args[2])
    height: Number(args[3])
    visible: true
    color: "transparent"

    Rectangle {
        id: canvas
        anchors.fill: parent
        color: root.args.length > 4 ? root.args[4] : "transparent"

        Image {
            id: picture
            anchors.fill: parent
            source: "file://" + root.args[0]
            sourceSize: Qt.size(root.width, root.height)
            fillMode: Image.PreserveAspectFit
        }
    }

    Timer {
        interval: 300
        running: true
        onTriggered: {
            if (picture.status !== Image.Ready) {
                console.log("cannot load", root.args[0])
                Qt.exit(1)
            }
            canvas.grabToImage(function (result) {
                result.saveToFile(root.args[1])
                Qt.quit()
            })
        }
    }
}
