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

        RowLayout {
            Layout.fillWidth: true

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2

                Label {
                    text: qsTr("BuildersHub / General")
                    color: CoreUi.Palette.text
                    font.pixelSize: 24
                    font.weight: Font.DemiBold
                }

                Label {
                    text: qsTr("Project room - server-authorized members only")
                    color: CoreUi.Palette.mutedText
                }
            }

            Button {
                text: qsTr("Project")
            }
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 10
            model: [
                { author: qsTr("Riley Builder"), body: qsTr("I created the first project room and linked it to BuildersHub collaboration state."), outgoing: false },
                { author: qsTr("You"), body: qsTr("Good. Keep discussion membership server-authorized."), outgoing: true },
                { author: qsTr("Riley Builder"), body: qsTr("Next step is the message repository and websocket client."), outgoing: false }
            ]

            delegate: CoreUi.MessageBubble {
                required property var modelData

                width: ListView.view.width
                author: modelData.author
                body: modelData.body
                outgoing: modelData.outgoing
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 10

            TextField {
                Layout.fillWidth: true
                placeholderText: qsTr("Message this project room")
            }

            Button {
                text: qsTr("Send")
            }
        }
    }
}

