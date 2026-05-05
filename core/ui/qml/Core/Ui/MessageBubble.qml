import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Core.Ui as CoreUi

Item {
    id: root

    property string author: ""
    property string body: ""
    property bool outgoing: false

    implicitHeight: bubble.implicitHeight

    RowLayout {
        anchors.fill: parent
        spacing: 10
        layoutDirection: root.outgoing ? Qt.RightToLeft : Qt.LeftToRight

        Rectangle {
            id: bubble

            Layout.maximumWidth: root.width * 0.72
            Layout.preferredWidth: Math.min(content.implicitWidth + 28, root.width * 0.72)
            implicitHeight: content.implicitHeight + 24
            radius: 8
            color: root.outgoing ? CoreUi.Palette.accentSoft : CoreUi.Palette.panelRaised
            border.color: CoreUi.Palette.border

            ColumnLayout {
                id: content
                anchors.margins: 12
                anchors.fill: parent
                spacing: 4

                Label {
                    Layout.fillWidth: true
                    text: root.author
                    color: root.outgoing ? CoreUi.Palette.accent : CoreUi.Palette.mutedText
                    font.pixelSize: 12
                    font.weight: Font.DemiBold
                    elide: Text.ElideRight
                    visible: text.length > 0
                }

                Label {
                    Layout.fillWidth: true
                    text: root.body
                    color: CoreUi.Palette.text
                    wrapMode: Text.WordWrap
                    font.pixelSize: 14
                }
            }
        }
    }
}
