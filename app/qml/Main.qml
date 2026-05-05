import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Core.Ui as CoreUi
import Feature.Auth as AuthFeature
import Feature.Conversations as ConversationsFeature
import Feature.ProjectDiscussion as ProjectDiscussionFeature
import Feature.DirectMessage as DirectMessageFeature
import Feature.Settings as SettingsFeature

ApplicationWindow {
    id: window

    width: 1180
    height: 760
    minimumWidth: 980
    minimumHeight: 640
    visible: true
    title: qsTr("BuildersDiscuss")
    color: CoreUi.Palette.background

    property bool authenticated: false
    property int currentSection: 0

    AuthFeature.AuthScreen {
        anchors.fill: parent
        visible: !window.authenticated
        onSignedIn: window.authenticated = true
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0
        visible: window.authenticated

        Rectangle {
            Layout.fillHeight: true
            Layout.preferredWidth: 276
            color: CoreUi.Palette.sidebar

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 18
                spacing: 14

                Label {
                    Layout.fillWidth: true
                    text: qsTr("BuildersDiscuss")
                    color: CoreUi.Palette.sidebarText
                    font.pixelSize: 22
                    font.weight: Font.DemiBold
                    elide: Text.ElideRight
                }

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Project rooms and direct messages")
                    color: CoreUi.Palette.sidebarMuted
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    CoreUi.NavItem {
                        Layout.fillWidth: true
                        text: qsTr("Conversations")
                        selected: window.currentSection === 0
                        onClicked: window.currentSection = 0
                    }

                    CoreUi.NavItem {
                        Layout.fillWidth: true
                        text: qsTr("Project Rooms")
                        selected: window.currentSection === 1
                        onClicked: window.currentSection = 1
                    }

                    CoreUi.NavItem {
                        Layout.fillWidth: true
                        text: qsTr("Direct Messages")
                        selected: window.currentSection === 2
                        onClicked: window.currentSection = 2
                    }

                    CoreUi.NavItem {
                        Layout.fillWidth: true
                        text: qsTr("Settings")
                        selected: window.currentSection === 3
                        onClicked: window.currentSection = 3
                    }
                }

                Item { Layout.fillHeight: true }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 70
                    radius: 8
                    color: CoreUi.Palette.sidebarRaised

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 10

                        CoreUi.Avatar {
                            initials: "BH"
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2

                            Label {
                                Layout.fillWidth: true
                                text: qsTr("Builder")
                                color: CoreUi.Palette.sidebarText
                                font.weight: Font.DemiBold
                                elide: Text.ElideRight
                            }

                            Label {
                                Layout.fillWidth: true
                                text: qsTr("Connected")
                                color: CoreUi.Palette.sidebarMuted
                                font.pixelSize: 12
                                elide: Text.ElideRight
                            }
                        }
                    }
                }
            }
        }

        StackLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: window.currentSection

            ConversationsFeature.ConversationListScreen {}
            ProjectDiscussionFeature.ProjectDiscussionScreen {}
            DirectMessageFeature.DirectMessageScreen {}
            SettingsFeature.SettingsScreen {
                onSignOut: window.authenticated = false
            }
        }
    }
}

