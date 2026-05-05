import QtQuick
import QtQuick.Controls
import Core.Ui as CoreUi

Rectangle {
    id: root

    property int count: 0

    implicitWidth: Math.max(24, label.implicitWidth + 12)
    implicitHeight: 24
    radius: 12
    color: CoreUi.Palette.accent
    visible: count > 0

    Label {
        id: label
        anchors.centerIn: parent
        text: root.count > 99 ? "99+" : root.count
        color: "#001116"
        font.pixelSize: 12
        font.weight: Font.DemiBold
    }
}

