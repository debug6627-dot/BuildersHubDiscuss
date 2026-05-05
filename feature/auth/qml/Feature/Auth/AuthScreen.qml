import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Core.Ui as CoreUi

Rectangle {
    id: root

    signal signedIn()

    color: CoreUi.Palette.background

    ColumnLayout {
        width: 420
        anchors.centerIn: parent
        spacing: 16

        Label {
            Layout.fillWidth: true
            text: qsTr("BuildersDiscuss")
            color: CoreUi.Palette.text
            font.pixelSize: 30
            font.weight: Font.DemiBold
        }

        Label {
            Layout.fillWidth: true
            text: qsTr("Sign in with your BuildersHub account to access project rooms and direct messages.")
            color: CoreUi.Palette.mutedText
            wrapMode: Text.WordWrap
        }

        TextField {
            Layout.fillWidth: true
            placeholderText: qsTr("Email")
            inputMethodHints: Qt.ImhEmailCharactersOnly
        }

        TextField {
            Layout.fillWidth: true
            placeholderText: qsTr("Password")
            echoMode: TextInput.Password
        }

        Button {
            Layout.fillWidth: true
            Layout.preferredHeight: 44
            text: qsTr("Sign in")
            onClicked: root.signedIn()
        }
    }
}

