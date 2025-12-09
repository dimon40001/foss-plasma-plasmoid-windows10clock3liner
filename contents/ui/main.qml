import QtQml
import QtQuick 2.15
import QtQuick.Layouts 1.3
import org.kde.plasma.plasmoid 2.0
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.components 3.0 as PlasmaComponents

PlasmoidItem {

    id: root
    height: parent ? parent.height : 67
    width: parent ? parent.width : 120

    property real fontSize: 0.25
    property color textColor: "white"
    // property color textColor: theme ? theme.textColor : "white"

    ColumnLayout {
        id: column

        anchors.fill: parent
        anchors.margins: 2
        spacing: 0
        Layout.alignment: Qt.AlignHCenter

        Text {
            id: timeText
            font.pixelSize: Math.max(9, root.height * fontSize)
            color: textColor
            width: parent.width
            anchors.horizontalCenter: parent.horizontalCenter
            elide: Text.ElideRight
        }

        Text {
            id: weekdayText
            font.pixelSize: Math.max(9, root.height * fontSize)
            color: textColor
            width: parent.width
            anchors.horizontalCenter: parent.horizontalCenter
            elide: Text.ElideRight
        }

        Text {
            id: dateText
            font.pixelSize: Math.max(9, root.height * fontSize)
            color: textColor
            width: parent.width
            anchors.horizontalCenter: parent.horizontalCenter
            elide: Text.ElideRight

        }
    }

    Timer {
        id: updateTimer
        interval: 1000
        repeat: true
        running: true
        onTriggered: {
            updateClock()
            var now = new Date()
            if (now.getSeconds() !== 0) {
                interval = (60 - now.getSeconds()) * 1000
            } else {
                interval = 60000
            }
        }
    }

    function updateClock() {
        var now = new Date()

        timeText.text = now.toLocaleTimeString(undefined, { hour: '2-digit', minute: '2-digit' })

        var weekdays = ["воскресенье", "понедельник", "вторник", "среда", "четверг", "пятница", "суббота"];
        weekdayText.text = weekdays[now.getDay()];

        dateText.text = now.toLocaleDateString("ru-RU")
    }

    Component.onCompleted: {
        updateClock()
        updateTimer.start()
    }
}
