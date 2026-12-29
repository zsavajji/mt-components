/*******************************************************************************
**
** Copyright © 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
** Contact:  Nokia Corporation (qt-info@nokia.com)
**
** This file is part of Qt Quick components
**
** This software, including documentation, is protected by copyright controlled
** by Nokia Corporation.  All rights reserved.  Copying, including reproducing,
** storing, adapting or translating, any or all of this material requires prior
** written consent of Nokia Corporation.  This material also contains
** confidential information which may not be disclosed to others without the
** prior written consent of Nokia.
**
*******************************************************************************/

import QtQuick 2.0
import QtQuickComponents.Mt 1.0      // DateTime enum
import QtQuickComponents.Mt.Theme 1.0
import "../Style"                    // Style
import "DateTime.js" as DateTimeUtils
import "CalendarView.js" as CalendarViewUtils
import "ImageProvider.js" as ImageProvider

Item {
    id: monthGridDelegate

    property int __flickLength: 100
    property Style __style: Style {}
    property date thisMonth: modelData

    Loader {
        id: weeksLoader

        y: 1
        width: __eightColumnWidth
        visible:  showWeekNumbers
        sourceComponent: showWeekNumbers ? weekNumbersColumn : undefined
    }

    Loader {
        id: dateGridLoader

        y: -9
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.horizontalCenterOffset: showWeekNumbers ? __eightColumnWidth / 2 : 0
        sourceComponent: dateGridComponent
    }

    Component {
        id: weekNumbersColumn

        Column {
            id: weekNumbers

            Repeater {
                id: weekLabelsGridRepeater
                model: 6

                Text {
                    width: weekNumbers.width
                    height: __rowHeight
                    color: Theme.accentColor
                    font.pixelSize: Theme.fontSizeSmall
                    font.family: Theme.fontFamilyBold
                    font.bold: true
                    text: CalendarViewUtils.getWeekNumber(monthGridDelegate.thisMonth, firstDayOfWeek == DateTime.Sunday, index)
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }
        }
    }

    Component {
        id: dateGridComponent

        Grid {
            id: dateGrid

            columns: 7
            rows: 6

            Repeater {
                model: 42

                Item {
                    id: dateGridItem

                    width: showWeekNumbers ? __eightColumnWidth : __sevenColumnWidth
                    height: __rowHeight

                    property date date: CalendarViewUtils.getDay(monthGridDelegate.thisMonth, firstDayOfWeek == DateTime.Sunday, index)
                    property bool selected: DateTimeUtils.isSameDate(selectedDate, date)
                    property bool hasItems: !!organizer && !!organizer.items && organizer.containsItems(date, new Date(date.getFullYear(), date.getMonth(), date.getDate() + 1))

                    Text {
                        id: dateText

                        function dateColor() {
                            if (selected)
                                return "white";
                            else if (DateTimeUtils.isSameDate(__currentDate, date))
                                return Theme.accentColor;
                            else if (DateTimeUtils.monthDiffer(date, monthGridDelegate.thisMonth) === 0) // of same the month
                                return Theme.foregroundColor;
                            else
                                return "#808080"
                        }

                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom
                        horizontalAlignment: Text.AlignHCenter
                        font.bold: true
                        color: dateColor()
                        font.pixelSize: Theme.fontSizeSmall
                        font.family: Theme.fontFamilyBold
                        text: date.getDate()
                    }

                    Loader {
                        z: -1
                        anchors.centerIn: dateText
                        sourceComponent: selected ? selectDateImage : undefined
                    }

                    Loader {
                        z: -1
                        anchors.centerIn: dateText
                        sourceComponent: DateTimeUtils.isSameDate(__currentDate, date) ? currentDateImage : undefined
                    }

                    // Event indicator
                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: dateText.bottom

                        color: Theme.accentColor
                        visible: hasItems
                        height: 2
                        width: 15
                    }

                    MouseArea {
                        anchors.fill: parent

                        property int initialY
                        property bool draging: false

                        enabled: monthGridPathView.offset % 1 === 0

                        onPressed: {
                            initialY = mouseY;
                            draging = true;
                        }

                        onPositionChanged: {
                            if (draging) {
                                if (mouseY - initialY > __flickLength) {
                                    monthGridPathView.decrementCurrentIndex()
                                    draging = false;
                                } else if (mouseY - initialY < -__flickLength) {
                                    monthGridPathView.incrementCurrentIndex()
                                    draging = false;
                                }
                            }
                        }

                        onClicked: {
                            if (DateTimeUtils.isSameDate(selectedDate, date))
                                selectedDateClicked()
                            else
                                selectedDate = date;
                        }
                    }
                }
            }
        }
    }

    Component {
        id: selectDateImage
        ColorizedImage {
            source: ImageProvider.toImageUrl("qgm_datepicker_background_selected_" + __style.themeString)
        }
    }

    Component {
        id: currentDateImage
        ColorizedImage {
            source: ImageProvider.toImageUrl("qgm_datepicker_background_highlighted_" + __style.themeString)
        }
    }
}
