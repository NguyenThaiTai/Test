import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    width: 1280
    height: 720
    color: "#080B12"

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // ==========================================
        // LEFT AREA
        // ==========================================
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredWidth: 60
            color: "#0D1321"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 60
                spacing: 20

                // Logo
                Text {
                    text: "CryptVault"
                    color: "white"
                    font.pixelSize: 22
                    font.bold: true
                    Layout.alignment: Qt.AlignTop | Qt.AlignLeft
                }

                Item { Layout.fillHeight: true }

                // Main Title
                Text {
                    text: "Enter the <font color='#4EA8FE'>Vault</font>"
                    color: "white"
                    font.pixelSize: 54
                    font.bold: true
                    textFormat: Text.RichText
                }

                // Vault Image
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 500
                    radius: 12
                    color: "#1A2535"
                    clip: true

                    Image {
                        anchors.fill: parent
                        source: "qrc:/Assets/vault_image.jpg" // File Path
                        fillMode: Image.PreserveAspectCrop
                    }
                }

                Item { Layout.fillHeight: true }
            }
        }

        // ==========================================
        // RIGHT AREA
        // ==========================================
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredWidth: 40
            color: "#080B12"

            ColumnLayout {
                anchors.centerIn: parent
                width: 360
                spacing: 20

                Text {
                    text: "Welcome Back"
                    color: "white"
                    font.pixelSize: 32
                    font.bold: true
                }

                Text {
                    text: "Logn in to manage your account."
                    color: "#8E9AAB"
                    font.pixelSize: 15
                    lineHeight: 1.4
                    Layout.bottomMargin: 15
                }

                // --- Input: Username ---
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6
                    Text { text: "USERNAME"; color: "#8E9AAB"; font.pixelSize: 11; font.bold: true; font.letterSpacing: 1 }

                    TextField {
                        id: usernameField
                        Layout.fillWidth: true
                        Layout.preferredHeight: 48
                        placeholderText: "Enter your username"
                        color: "#000000"
                        font.pixelSize: 14
                        leftPadding: 45
                        background: Rectangle {
                            color: "white"
                            radius: 6
                        }

                        Text {
                            text: "👤"
                            anchors.left: parent.left
                            anchors.leftMargin: 15
                            anchors.verticalCenter: parent.verticalCenter
                            color: "#8E9AAB"
                        }
                    }
                }

                // --- Input: Password ---
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "PASSWORD"; color: "#8E9AAB"; font.pixelSize: 11; font.bold: true; font.letterSpacing: 1; Layout.fillWidth: true }
                    }

                    TextField {
                        id: passwordField
                        Layout.fillWidth: true
                        Layout.preferredHeight: 48
                        placeholderText: "Enter your password"
                        echoMode: TextInput.Password
                        color: "#000000"
                        font.pixelSize: 14
                        leftPadding: 45
                        rightPadding: 45

                        background: Rectangle {
                            color: "white"
                            radius: 6
                        }

                        Text { text: "🔒"; anchors.left: parent.left; anchors.leftMargin: 15; anchors.verticalCenter: parent.verticalCenter; color: "#8E9AAB" }
                        Text {
                            id: togglePasswordIcon
                            text: passwordField.echoMode === TextInput.Password ? "👁️" : "🙈"
                            anchors.right: parent.right
                            anchors.rightMargin: 15
                            anchors.verticalCenter: parent.verticalCenter
                            color: "#8E9AAB"

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    if (passwordField.echoMode === TextInput.Password) {
                                        passwordField.echoMode = TextInput.Normal
                                    } else {
                                        passwordField.echoMode = TextInput.Password
                                    }
                                }
                            }
                        }                    }
                }

                // --- Toggle Switch ---
                Rectangle {
//                    Layout.fillWidth: true
//                    Layout.preferredHeight: 60
//                    Layout.topMargin: 5
//                    color: "#111724"
//                    radius: 8

//                    RowLayout {
//                        anchors.fill: parent
//                        anchors.margins: 15
//                        ColumnLayout {
//                            Layout.fillWidth: true
//                            spacing: 2
//                            Text { text: "Trust this terminal"; color: "white"; font.pixelSize: 14; font.bold: true }
//                            Text { text: "Stay authenticated for 30 days"; color: "#8E9AAB"; font.pixelSize: 12 }
//                        }

//                        // Custom Switch
//                        Switch {
//                            id: trustSwitch
//                            indicator: Rectangle {
//                                implicitWidth: 42
//                                implicitHeight: 22
//                                radius: 11
//                                color: trustSwitch.checked ? "#4EA8FE" : "#1A2535"
//                                Rectangle {
//                                    x: trustSwitch.checked ? parent.width - width - 3 : 3
//                                    anchors.verticalCenter: parent.verticalCenter
//                                    width: 16
//                                    height: 16
//                                    radius: 8
//                                    color: "white"
//                                    Behavior on x { NumberAnimation { duration: 150 } }
//                                }
//                            }
//                        }
//                    }
                }

                // --- Login button ---
                Button {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 48
                    Layout.topMargin: 10

                    contentItem: Text {
                        text: "Login to Vault →"
                        color: "#000000"
                        font.bold: true
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    background: Rectangle {
                        color: parent.down ? "#3A80C9" : "#4EA8FE"
                        radius: 6
                    }

                    onClicked: {
                        console.log("Attempting login with:", usernameField.text)
                    }
                }

                Item { Layout.preferredHeight: 15 }

                Text {
                    text: "New to Vault? <font color='#4EA8FE'><b>Sign up</b></font>"
                    color: "#8E9AAB"
                    font.pixelSize: 13
                    Layout.alignment: Qt.AlignHCenter
                    textFormat: Text.RichText
                }
            }

            // --- Footer ---
            ColumnLayout {
//                anchors.bottom: parent.bottom
//                anchors.horizontalCenter: parent.horizontalCenter
//                anchors.bottomMargin: 30
//                spacing: 15

//                Text {
//                    text: "© 2024 CRYPTVAULT KINETIC SECURITY.\nALL ASSETS PROTECTED BY MULTI-LAYER\nENCRYPTION."
//                    color: "#5E6A7A"
//                    font.pixelSize: 9
//                    horizontalAlignment: Text.AlignHCenter
//                    lineHeight: 1.5
//                    font.bold: true
//                    font.letterSpacing: 0.5
//                }

//                RowLayout {
//                    Layout.alignment: Qt.AlignHCenter
//                    spacing: 30
//                    Text { text: "PRIVACY POLICY"; color: "#5E6A7A"; font.pixelSize: 9; font.bold: true }
//                    Text { text: "TERMS OF SERVICE"; color: "#5E6A7A"; font.pixelSize: 9; font.bold: true }
//                    Text { text: "VAULT STATUS"; color: "#5E6A7A"; font.pixelSize: 9; font.bold: true }
//                }
            }
        }
    }
}
