import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Core.Ui as CoreUi

Item {
    id: root

    property alias text: label.text
    property bool selected: false
    signal clicked()

    implicitHeight: 42

    Rectangle {
        anchors.fill: parent
        radius: 8
        color: root.selected ? CoreUi.Palette.sidebarRaised : mouseArea.containsMouse ? "#0E1A1E" : "transparent"
        border.color: root.selected ? CoreUi.Palette.border : "transparent"
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        spacing: 10

        Rectangle {
            Layout.preferredWidth: 6
            Layout.preferredHeight: 22
            radius: 3
            color: root.selected ? CoreUi.Palette.accent : "transparent"
        }

        Label {
            id: label
            Layout.fillWidth: true
            color: root.selected ? CoreUi.Palette.sidebarText : CoreUi.Palette.sidebarMuted
            font.pixelSize: 14
            font.weight: root.selected ? Font.DemiBold : Font.Normal
            elide: Text.ElideRight
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}

