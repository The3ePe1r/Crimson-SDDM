import QtQuick 2.15
import QtMultimedia 5.15
import SddmComponents 2.0

Rectangle {
    id: root

    width: Screen.width
    height: Screen.height
    color: "#080b12"

    property color gold: "#c4ad7e"
    property color white: "#f1eee7"
    property color muted: "#a7a39b"

    property string username: userModel.lastUser
    property int selectedSession: sessionModel.lastIndex

    function login() {
        if (password.text.length === 0) {
            status.text = "Enter your password"
            password.forceActiveFocus()
            return
        }

        status.text = "Authenticating..."
        sddm.login(username, password.text, selectedSession)
    }

    MediaPlayer {
        id: player
        source: Qt.resolvedUrl("Assets/Backgrounds/space-background.mp4")
        loops: MediaPlayer.Infinite
        muted: true

        Component.onCompleted: play()
    }

    VideoOutput {
        id: video
        source: player
        anchors.fill: parent
        fillMode: VideoOutput.PreserveAspectCrop
    }

    // Background shading
    Rectangle {
        anchors.fill: parent
        color: "#070a12"
        opacity: 0.22
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop {
                position: 0
                color: "#080b1255"
            }
            GradientStop {
                position: 0.55
                color: "#080b1200"
            }
            GradientStop {
                position: 1
                color: "#080b1288"
            }
        }
    }

    // Login card
    Rectangle {
        id: card

        width: 360
        height: 420

        anchors.right: parent.right
        anchors.rightMargin: Math.max(35, root.width * 0.075)
        anchors.verticalCenter: parent.verticalCenter

        radius: 5
        color: "#111722ed"
        border.width: 1
        border.color: "#c4ad7e55"

        // Top accent
        Rectangle {
            width: 38
            height: 2
            color: root.gold
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.leftMargin: 30
            anchors.topMargin: 30
        }

        Text {
            x: 30
            y: 48
            text: "CELESTIAL ACCESS"
            color: root.gold
            font.family: "Crimson"
            font.pixelSize: 12
            font.weight: Font.Medium
            font.letterSpacing: 2
        }

        Text {
            x: 30
            y: 77
            text: "Welcome back"
            color: root.white
            font.family: "EB Garamond"
            font.pixelSize: 38
            font.italic: true
            font.weight: Font.Normal
        }

        Text {
            x: 30
            y: 116
            text: "Sign in to continue"
            color: root.muted
            font.family: "Crimson"
            font.pixelSize: 13
        }

        Rectangle {
            x: 30
            y: 151
            width: parent.width - 60
            height: 1
            color: "#ffffff24"
        }

        Text {
            x: 30
            y: 175
            text: root.username.length > 0
                  ? root.username
                  : "LOCAL USER"
            color: root.white
            font.family: "Crimson"
            font.pixelSize: 14
            font.weight: Font.Medium
        }

        Text {
            x: 30
            y: 211
            text: "PASSWORD"
            color: root.muted
            font.family: "Crimson"
            font.pixelSize: 12
            font.letterSpacing: 1.3
        }

        Rectangle {
            id: passwordBox
            x: 30
            y: 235
            width: parent.width - 60
            height: 48

            radius: 3
            color: "#080c13"
            border.width: 1
            border.color: password.activeFocus
                          ? root.gold
                          : "#ffffff35"

            TextInput {
                id: password

                anchors.fill: parent
                anchors.leftMargin: 14
                anchors.rightMargin: 14

                color: root.white
                font.family: "Crimson"
                font.pixelSize: 16
                echoMode: TextInput.Password
                passwordCharacter: "●"

                verticalAlignment: TextInput.AlignVCenter
                clip: true
                focus: true

                onAccepted: root.login()
            }
        }

        Text {
            id: status
            x: 30
            y: 294
            width: parent.width - 60

            text: "PRESS ENTER TO CONTINUE"
            color: root.muted
            font.family: "Crimson"
            font.pixelSize: 12
            elide: Text.ElideRight
        }

        Rectangle {
            id: loginButton

            x: 30
            y: 324
            width: parent.width - 60
            height: 44

            radius: 3
            color: loginMouse.containsMouse
                   ? "#d5c092"
                   : root.gold

            Behavior on color {
                ColorAnimation { duration: 150 }
            }

            Text {
                anchors.centerIn: parent
                text: "UNLOCK"
                color: "#111722"
                font.family: "Crimson"
                font.pixelSize: 12
                font.weight: Font.DemiBold
                font.letterSpacing: 2
            }

            MouseArea {
                id: loginMouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.login()
            }
        }

        Row {
            x: 30
            y: 387
            spacing: 25

            Text {
                text: "SHUT DOWN"
                color: shutdownMouse.containsMouse
                       ? root.white
                       : root.muted
                font.family: "Crimson"
                font.pixelSize: 12

                MouseArea {
                    id: shutdownMouse
                    anchors.fill: parent
                    anchors.margins: -8
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: sddm.powerOff()
                }
            }

            Text {
                text: "RESTART"
                color: restartMouse.containsMouse
                       ? root.white
                       : root.muted
                font.family: "Crimson"
                font.pixelSize: 12

                MouseArea {
                    id: restartMouse
                    anchors.fill: parent
                    anchors.margins: -8
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: sddm.reboot()
                }
            }
        }
    }

    Connections {
        target: sddm

        function onLoginSucceeded() {
            status.text = "ACCESS GRANTED"
        }

        function onLoginFailed() {
            status.text = "Incorrect password"
            password.text = ""
            password.forceActiveFocus()
        }

        function onInformationMessage(message) {
            status.text = message
        }
    }

    Component.onCompleted: {
        password.forceActiveFocus()
    }
}
