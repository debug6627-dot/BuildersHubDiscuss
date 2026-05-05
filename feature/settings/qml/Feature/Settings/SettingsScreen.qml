import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Core.Ui as CoreUi

Rectangle {
    id: root

    signal signOut()

    color: CoreUi.Palette.background

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 14

        Label {
            text: qsTr("Settings")
            color: CoreUi.Palette.text
            font.pixelSize: 24
            font.weight: Font.DemiBold
        }

        Repeater {
            model: [qsTr("Account"), qsTr("Notifications"), qsTr("Storage"), qsTr("About")]

            delegate: Rectangle {
                required property string modelData

                Layout.fillWidth: true
                Layout.preferredHeight: 54
                radius: 8
                color: CoreUi.Palette.panel
                border.color: CoreUi.Palette.border

                Label {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 16
                    text: modelData
                    color: CoreUi.Palette.text
                }
            }
        }

        Item { Layout.fillHeight: true }

        Button {
            Layout.preferredWidth: 160
            text: qsTr("Sign out")
            onClicked: root.signOut()
        }
    }
}

