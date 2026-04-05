import QtQuick 2.15
import QtQuick.Window 2.15
import "Frontend"

Window {
    width: 1280
    height: 720
    visible: true
    title: qsTr("CryptVault")

    LoginView {
            anchors.fill: parent
    }
}
