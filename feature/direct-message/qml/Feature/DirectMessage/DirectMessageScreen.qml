import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Core.Ui as CoreUi

Rectangle {
    color: CoreUi.Palette.background

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 14

        Label {
            text: qsTr("Direct Messages")
            color: CoreUi.Palette.text
            font.pixelSize: 24
            font.weight: Font.DemiBold
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 8
            color: CoreUi.Palette.panel
            border.color: CoreUi.Palette.border

            Label {
                anchors.centerIn: parent
                text: qsTr("One-to-one conversations will appear here after connection-backed messaging is wired.")
                color: CoreUi.Palette.mutedText
                wrapMode: Text.WordWrap
                width: parent.width * 0.6
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
}

