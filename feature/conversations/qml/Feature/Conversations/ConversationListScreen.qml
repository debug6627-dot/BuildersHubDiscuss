import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Core.Ui as CoreUi

Rectangle {
    color: CoreUi.Palette.background

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        Label {
            text: qsTr("Conversations")
            color: CoreUi.Palette.text
            font.pixelSize: 24
            font.weight: Font.DemiBold
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 8
            model: [
                { title: qsTr("BuildersHub / General"), subtitle: qsTr("Project room"), preview: qsTr("The project discussion shell is ready."), unread: 3 },
                { title: qsTr("Riley Builder"), subtitle: qsTr("Direct message"), preview: qsTr("Can you review the room access flow?"), unread: 1 },
                { title: qsTr("Neighbourhood Solar Retrofit"), subtitle: qsTr("Project room"), preview: qsTr("Installer checklist has been updated."), unread: 0 }
            ]

            delegate: Rectangle {
                id: row

                required property var modelData

                width: ListView.view.width
                height: 74
                radius: 8
                color: CoreUi.Palette.panel
                border.color: CoreUi.Palette.border

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 12

                    CoreUi.Avatar {
                        initials: row.modelData.title.substring(0, 2).toUpperCase()
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 3

                        Label {
                            Layout.fillWidth: true
                            text: row.modelData.title
                            color: CoreUi.Palette.text
                            font.weight: Font.DemiBold
                            elide: Text.ElideRight
                        }

                        Label {
                            Layout.fillWidth: true
                            text: row.modelData.subtitle + " - " + row.modelData.preview
                            color: CoreUi.Palette.mutedText
                            elide: Text.ElideRight
                        }
                    }

                    CoreUi.UnreadBadge {
                        count: row.modelData.unread
                    }
                }
            }
        }
    }
}

