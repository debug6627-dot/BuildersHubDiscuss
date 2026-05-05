import QtQuick
import QtQuick.Controls
import Core.Ui as CoreUi

Rectangle {
    id: root

    property string initials: "BH"

    implicitWidth: 42
    implicitHeight: 42
    radius: width / 2
    color: CoreUi.Palette.accentSoft
    border.color: CoreUi.Palette.border

    Label {
        anchors.centerIn: parent
        text: root.initials
        color: CoreUi.Palette.text
        font.pixelSize: 14
        font.weight: Font.DemiBold
    }
}

