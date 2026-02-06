import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: mainWindow
    width: 1100
    height: 750
    visible: true
    title: qsTr("StellarControl")

    // Цветовая схема
    readonly property color bgColor: "#0a0e1a"
    readonly property color accentColor: "#00d4ff"
    readonly property color warningColor: "#ff6b35"
    readonly property color successColor: "#4ecca3"

    // Состояния систем
    property bool engineStatus: false
    property bool shieldStatus: true
    property bool communicationStatus: true

    background: Rectangle {
        color: bgColor

        // Анимированный фон со звездами
        Repeater {
            model: 50
            Rectangle {
                x: Math.random() * parent.width
                y: Math.random() * parent.height
                width: Math.random() * 2 + 1
                height: width
                color: "white"
                opacity: Math.random() * 0.5 + 0.3

                SequentialAnimation on opacity {
                    loops: Animation.Infinite
                    NumberAnimation {
                        to: Math.random() * 0.3
                        duration: Math.random() * 2000 + 1000
                    }
                    NumberAnimation {
                        to: Math.random() * 0.8 + 0.2
                        duration: Math.random() * 2000 + 1000
                    }
                }
            }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 15
        spacing: 12

        // Заголовок
        Text {
            text: "СИСТЕМА УПРАВЛЕНИЯ СТАНЦИЕЙ"
            font.pixelSize: 24
            font.bold: true
            font.family: "Courier"
            color: accentColor
            Layout.alignment: Qt.AlignHCenter

            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation { to: 0.6; duration: 1500 }
                NumberAnimation { to: 1.0; duration: 1500 }
            }
        }

        // Основная панель
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 15

            // Левая колонка - индикаторы
            ColumnLayout {
                Layout.preferredWidth: 220
                Layout.maximumWidth: 220
                Layout.fillHeight: true
                spacing: 10

                // Индикатор энергии
                CircularIndicator {
                    id: energyIndicator
                    title: "ЭНЕРГИЯ"
                    indicatorValue: 85
                    maxValue: 100
                    indicatorColor: indicatorValue > 30 ? successColor : warningColor
                }

                // Индикатор кислорода
                CircularIndicator {
                    id: oxygenIndicator
                    title: "КИСЛОРОД"
                    indicatorValue: 92
                    maxValue: 100
                    indicatorColor: indicatorValue > 50 ? successColor : warningColor
                }

                // Индикатор топлива
                CircularIndicator {
                    id: fuelIndicator
                    title: "ТОПЛИВО"
                    indicatorValue: 67
                    maxValue: 100
                    indicatorColor: indicatorValue > 40 ? accentColor : warningColor
                }
            }

            // Центральная колонка - радар и управление
            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.minimumWidth: 300
                spacing: 15

                // Радар
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 420
                    color: "#0f1520"
                    border.color: accentColor
                    border.width: 2
                    radius: 10

                    Canvas {
                        id: radarCanvas
                        anchors.fill: parent
                        anchors.margins: 35
                        anchors.topMargin: 40

                        property real angle: 0

                        onPaint: {
                            var ctx = getContext("2d")
                            var centerX = width / 2
                            var centerY = height / 2
                            var radius = Math.min(width, height) / 2 - 10

                            ctx.clearRect(0, 0, width, height)

                            // Круги радара
                            ctx.strokeStyle = "#1a3a52"
                            ctx.lineWidth = 1
                            for (var i = 1; i <= 3; i++) {
                                ctx.beginPath()
                                ctx.arc(centerX, centerY, radius * i / 3, 0, 2 * Math.PI)
                                ctx.stroke()
                            }

                            // Перекрестие
                            ctx.beginPath()
                            ctx.moveTo(centerX, centerY - radius)
                            ctx.lineTo(centerX, centerY + radius)
                            ctx.moveTo(centerX - radius, centerY)
                            ctx.lineTo(centerX + radius, centerY)
                            ctx.stroke()

                            // Луч радара
                            ctx.strokeStyle = accentColor
                            ctx.lineWidth = 2
                            ctx.beginPath()
                            ctx.moveTo(centerX, centerY)
                            var endX = centerX + radius * Math.cos(angle)
                            var endY = centerY + radius * Math.sin(angle)
                            ctx.lineTo(endX, endY)
                            ctx.stroke()

                            // Градиент луча
                            var gradient = ctx.createRadialGradient(centerX, centerY, 0, centerX, centerY, radius)
                            gradient.addColorStop(0, "rgba(0, 212, 255, 0.3)")
                            gradient.addColorStop(1, "rgba(0, 212, 255, 0)")
                            ctx.fillStyle = gradient
                            ctx.beginPath()
                            ctx.moveTo(centerX, centerY)
                            ctx.arc(centerX, centerY, radius, angle - 0.3, angle)
                            ctx.closePath()
                            ctx.fill()

                            // Случайные точки объектов
                            ctx.fillStyle = warningColor
                            for (var j = 0; j < 3; j++) {
                                var objAngle = Math.random() * 2 * Math.PI
                                var objDist = Math.random() * radius * 0.8
                                var objX = centerX + objDist * Math.cos(objAngle)
                                var objY = centerY + objDist * Math.sin(objAngle)
                                ctx.beginPath()
                                ctx.arc(objX, objY, 3, 0, 2 * Math.PI)
                                ctx.fill()
                            }
                        }

                        Timer {
                            interval: 50
                            running: true
                            repeat: true
                            onTriggered: {
                                radarCanvas.angle += 0.05
                                radarCanvas.requestPaint()
                            }
                        }
                    }

                    Text {
                        text: "СКАНИРОВАНИЕ"
                        anchors.top: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.topMargin: 8
                        font.pixelSize: 14
                        font.family: "Courier"
                        color: accentColor
                    }
                }

                // Панель управления системами
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredHeight: 180
                    Layout.maximumHeight: 200
                    color: "#0f1520"
                    border.color: accentColor
                    border.width: 2
                    radius: 10

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10

                        Text {
                            text: "УПРАВЛЕНИЕ СИСТЕМАМИ"
                            font.pixelSize: 14
                            font.bold: true
                            font.family: "Courier"
                            color: accentColor
                            Layout.alignment: Qt.AlignHCenter
                        }

                        // Переключатели систем
                        SystemSwitch {
                            title: "ДВИГАТЕЛИ"
                            checked: engineStatus
                            onToggled: engineStatus = !engineStatus
                        }

                        SystemSwitch {
                            title: "ЗАЩИТНОЕ ПОЛЕ"
                            checked: shieldStatus
                            onToggled: shieldStatus = !shieldStatus
                        }

                        SystemSwitch {
                            title: "СВЯЗЬ"
                            checked: communicationStatus
                            onToggled: communicationStatus = !communicationStatus
                        }
                    }
                }
            }

            // Правая колонка - параметры
            ColumnLayout {
                Layout.preferredWidth: 240
                Layout.maximumWidth: 240
                Layout.fillHeight: true
                spacing: 10

                Text {
                    text: "ПАРАМЕТРЫ"
                    font.pixelSize: 16
                    font.bold: true
                    font.family: "Courier"
                    color: accentColor
                    Layout.alignment: Qt.AlignHCenter
                }

                // Ползунки параметров
                ParameterSlider {
                    id: powerSlider
                    title: "Мощность"
                    onSliderMoved: function(val) {
                        energyIndicator.indicatorValue = Math.round(val)
                    }
                    Component.onCompleted: sliderValue = energyIndicator.indicatorValue
                }

                ParameterSlider {
                    id: oxygenSlider
                    title: "Циркуляция О₂"
                    onSliderMoved: function(val) {
                        oxygenIndicator.indicatorValue = Math.round(val)
                    }
                    Component.onCompleted: sliderValue = oxygenIndicator.indicatorValue
                }

                ParameterSlider {
                    id: fuelSlider
                    title: "Подача топлива"
                    onSliderMoved: function(val) {
                        fuelIndicator.indicatorValue = Math.round(val)
                    }
                    Component.onCompleted: sliderValue = fuelIndicator.indicatorValue
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: "#0f1520"
                    border.color: accentColor
                    border.width: 2
                    radius: 10

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10

                        Text {
                            text: "СТАТУС СИСТЕМ"
                            font.pixelSize: 14
                            font.bold: true
                            font.family: "Courier"
                            color: accentColor
                            Layout.alignment: Qt.AlignHCenter
                        }

                        StatusIndicator {
                            label: "Двигатели:"
                            status: engineStatus ? "АКТИВНЫ" : "ОТКЛЮЧЕНЫ"
                            statusColor: engineStatus ? successColor : warningColor
                        }

                        StatusIndicator {
                            label: "Защита:"
                            status: shieldStatus ? "АКТИВНА" : "ОТКЛЮЧЕНА"
                            statusColor: shieldStatus ? successColor : warningColor
                        }

                        StatusIndicator {
                            label: "Связь:"
                            status: communicationStatus ? "АКТИВНА" : "НЕТ СИГНАЛА"
                            statusColor: communicationStatus ? successColor : warningColor
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            height: 1
                            color: accentColor
                            opacity: 0.3
                        }

                        Text {
                            text: "Общий статус:"
                            font.pixelSize: 11
                            font.family: "Courier"
                            color: "#7a8a99"
                        }

                        Text {
                            text: (engineStatus && shieldStatus && communicationStatus) ?
                                  "ВСЕ СИСТЕМЫ\nФУНКЦИОНИРУЮТ" : "ТРЕБУЕТСЯ\nВНИМАНИЕ"
                            font.pixelSize: 12
                            font.bold: true
                            font.family: "Courier"
                            color: (engineStatus && shieldStatus && communicationStatus) ?
                                   successColor : warningColor
                            horizontalAlignment: Text.AlignHCenter
                            Layout.fillWidth: true
                        }
                    }
                }
            }
        }
    }

    // Компонент: Круговой индикатор
    component CircularIndicator: Rectangle {
        property string title: ""
        property int indicatorValue: 0
        property int maxValue: 100
        property color indicatorColor: accentColor

        Layout.fillWidth: true
        Layout.preferredHeight: 130
        color: "#0f1520"
        border.color: accentColor
        border.width: 2
        radius: 10

        ColumnLayout {
            anchors.centerIn: parent
            anchors.margins: 10
            spacing: 5

            Canvas {
                id: indicatorCanvas
                width: 60
                height: 60

                onPaint: {
                    var ctx = getContext("2d")
                    var centerX = width / 2
                    var centerY = height / 2
                    var radius = width / 2 - 4
                    var percentage = indicatorValue / maxValue

                    ctx.clearRect(0, 0, width, height)

                    // Фон круга
                    ctx.strokeStyle = "#1a3a52"
                    ctx.lineWidth = 6
                    ctx.beginPath()
                    ctx.arc(centerX, centerY, radius, 0, 2 * Math.PI)
                    ctx.stroke()

                    // Прогресс
                    ctx.strokeStyle = indicatorColor
                    ctx.lineWidth = 6
                    ctx.beginPath()
                    ctx.arc(centerX, centerY, radius, -Math.PI / 2,
                           -Math.PI / 2 + 2 * Math.PI * percentage)
                    ctx.stroke()
                }

                Component.onCompleted: requestPaint()

                Timer {
                    interval: 100
                    running: true
                    repeat: true
                    onTriggered: indicatorCanvas.requestPaint()
                }
            }

            Text {
                text: indicatorValue + "%"
                font.pixelSize: 16
                font.bold: true
                font.family: "Courier"
                color: indicatorColor
                Layout.alignment: Qt.AlignHCenter
            }

            Text {
                text: title
                font.pixelSize: 10
                font.family: "Courier"
                color: "#7a8a99"
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }

    // Компонент: Переключатель системы
    component SystemSwitch: RowLayout {
        property string title: ""
        property bool checked: false
        signal toggled()

        Layout.fillWidth: true
        spacing: 10

        Text {
            text: title
            font.pixelSize: 12
            font.family: "Courier"
            color: "#7a8a99"
            Layout.fillWidth: true
        }

        Rectangle {
            width: 50
            height: 24
            radius: 12
            color: checked ? successColor : "#2a3a4a"
            border.color: checked ? successColor : "#4a5a6a"
            border.width: 2

            Behavior on color {
                ColorAnimation { duration: 200 }
            }

            Rectangle {
                x: checked ? parent.width - width - 3 : 3
                y: 3
                width: 18
                height: 18
                radius: 9
                color: "white"

                Behavior on x {
                    NumberAnimation { duration: 200 }
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: toggled()
                cursorShape: Qt.PointingHandCursor
            }
        }
    }

    // Компонент: Ползунок параметра
    component ParameterSlider: ColumnLayout {
        id: paramSlider
        property string title: ""
        property real sliderValue: 50
        signal sliderMoved(real val)

        Layout.fillWidth: true
        spacing: 5

        RowLayout {
            Layout.fillWidth: true

            Text {
                text: title
                font.pixelSize: 11
                font.family: "Courier"
                color: "#7a8a99"
                Layout.fillWidth: true
            }

            Text {
                text: Math.round(slider.value) + "%"
                font.pixelSize: 11
                font.bold: true
                font.family: "Courier"
                color: accentColor
            }
        }

        Slider {
            id: slider
            Layout.fillWidth: true
            from: 0
            to: 100
            value: paramSlider.sliderValue

            onMoved: {
                paramSlider.sliderMoved(value)
            }

            background: Rectangle {
                x: slider.leftPadding
                y: slider.topPadding + slider.availableHeight / 2 - height / 2
                implicitWidth: 200
                implicitHeight: 4
                width: slider.availableWidth
                height: implicitHeight
                radius: 2
                color: "#2a3a4a"

                Rectangle {
                    width: slider.visualPosition * parent.width
                    height: parent.height
                    color: accentColor
                    radius: 2
                }
            }

            handle: Rectangle {
                x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
                y: slider.topPadding + slider.availableHeight / 2 - height / 2
                implicitWidth: 16
                implicitHeight: 16
                radius: 8
                color: slider.pressed ? "#ffffff" : accentColor
                border.color: accentColor
                border.width: 2
            }
        }
    }

    // Компонент: Индикатор статуса
    component StatusIndicator: RowLayout {
        property string label: ""
        property string status: ""
        property color statusColor: successColor

        Layout.fillWidth: true
        spacing: 8

        Rectangle {
            width: 8
            height: 8
            radius: 4
            color: statusColor

            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation { to: 0.3; duration: 800 }
                NumberAnimation { to: 1.0; duration: 800 }
            }
        }

        Text {
            text: label
            font.pixelSize: 10
            font.family: "Courier"
            color: "#7a8a99"
        }

        Text {
            text: status
            font.pixelSize: 10
            font.bold: true
            font.family: "Courier"
            color: statusColor
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignRight
        }
    }
}
