import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import "profileVisuals.js" as Visuals

Item {
    id: root

    property var model: []
    property var sortedModel: {
        var all = root.model;
        var effects = [], statics = [], off = [];
        for (var i = 0; i < all.length; i++) {
            var name = all[i];
            if (name === "off")
                off.push(name);
            else if (name.indexOf("static-") === 0)
                statics.push(name);
            else
                effects.push(name);
        }
        return effects.concat(statics).concat(off);
    }
    property string activeProfile
    signal profileClicked(string name)

    implicitHeight: grid.implicitHeight + Kirigami.Units.smallSpacing

    function _roundRect(ctx, x, y, w, h, r) {
        ctx.beginPath()
        ctx.moveTo(x + r, y)
        ctx.lineTo(x + w - r, y)
        ctx.arcTo(x + w, y, x + w, y + r, r)
        ctx.lineTo(x + w, y + h - r)
        ctx.arcTo(x + w, y + h, x + w - r, y + h, r)
        ctx.lineTo(x + r, y + h)
        ctx.arcTo(x, y + h, x, y + h - r, r)
        ctx.lineTo(x, y + r)
        ctx.arcTo(x, y, x + r, y, r)
        ctx.closePath()
    }

    GridLayout {
        id: grid
        width: parent.width
        columns: 3
        rowSpacing: Kirigami.Units.smallSpacing
        columnSpacing: Kirigami.Units.smallSpacing

        Repeater {
            model: root.sortedModel

            Rectangle {
                id: tile
                Layout.fillWidth: true
                height: 62
                radius: Kirigami.Units.cornerRadius
                color: Kirigami.Theme.backgroundColor

                readonly property var vis: Visuals.getVisuals(modelData)

                border.width: root.activeProfile === modelData ? 2 : 1
                border.color: root.activeProfile === modelData
                    ? Kirigami.Theme.highlightColor
                    : Qt.rgba(1, 1, 1, 0.1)

                Behavior on border.width { NumberAnimation { duration: 100 } }

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 5
                    spacing: 2

                    Canvas {
                        Layout.fillWidth: true
                        height: 18
                        Layout.topMargin: 1
                        enabled: false

                        property var stops: tile.vis.stripStops

                        onPaint: {
                            var ctx = getContext("2d")
                            var gd = ctx.createLinearGradient(0, 0, width, 0)
                            for (var i = 0; i < stops.length; i++)
                                gd.addColorStop(stops[i].pos, stops[i].c)
                            ctx.fillStyle = gd
                            root._roundRect(ctx, 0, 0, width, height, 3)
                            ctx.fill()
                        }

                        Component.onCompleted: requestPaint()
                    }

                    Text {
                        Layout.fillWidth: true
                        text: modelData
                        font.pixelSize: 10
                        font.weight: Font.Medium
                        color: Kirigami.Theme.textColor
                        elide: Text.ElideRight
                    }

                    Text {
                        text: tile.vis.type
                        font.pixelSize: 8
                        font.letterSpacing: 0.4
                        color: Kirigami.Theme.disabledTextColor
                        font.capitalization: Font.AllUppercase
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.profileClicked(modelData)
                }
            }
        }
    }
}
