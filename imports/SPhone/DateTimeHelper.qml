import QtQuick 2.0
import SPhone 1.0

Item {
    id: dateTimeHelper

    property bool initialized : false
    property bool useTwentyFourHourTime : false
    property string dateFormat : "MMM dd yyyy"
    property string timeFormat : "h:mm:ss" + (useTwentyFourHourTime ? "" : " AP")
    property string dateTimeFormat : dateFormat + " " + timeFormat

    signal initializationFailed()

    // N9 port: the defaults above. It read the locale and date settings from Meltemi's JsonDb
    // (DateTimeHelper.js, kept as it was).
    Component.onCompleted: initialized = true

    function updateSettings(record)
    {
        useTwentyFourHourTime = record.settings.useTwentyFourHourTime;
        dateFormat = record.settings.dateFormat;
        initialized = true;
    }
}
