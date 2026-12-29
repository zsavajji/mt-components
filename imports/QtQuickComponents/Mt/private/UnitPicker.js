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

var currentUnit = ""

function saveUnit(unit) {
    currentUnit = unit
}

function restoreUnit() {
    return currentUnit;
}

function clamp(value, minValue, maxValue) {
    return Math.max(minValue, Math.min(maxValue, value));
}

function splitDigits(value) {
    var digits = [];
    var tmpValue = Math.floor(value / 100);
    digits.push(tmpValue);


    tmpValue = Math.floor((value - digits[0] * 100) / 10);
    digits.push(tmpValue);

    tmpValue = value - digits[0] * 100 - digits[1] * 10;
    digits.push(tmpValue);

    return digits;
}

function valueIndex(model, value) {
    if (model.count === 10)
        return value

    for (var i = 0; i < model.count; ++i) {
        // String vs int comparison but there ain't need to do parseInt
        if (model.get(i).text == value)
            return i;
    }
    return -1;
}

function currentIndex(model, value, minimumValue, maximumValue) {
    var newIndex = (minimumValue < value) ? valueIndex(model, value) : valueIndex(model, minimumValue);
    return newIndex;
}

function updateModel(model, minimumValue, maximumValue) {
    // No changes in model
    if (model.count === (maximumValue - minimumValue + 1))
        return false;

    model.clear();
    for (var i = minimumValue; i < maximumValue + 1; i++)
        model.append({"text": "" + i})

    return true;
}

function updateModels(value, minimumValue, maximumValue) {

    var minDigits = splitDigits(minimumValue);
    var maxDigits = splitDigits(maximumValue);
    var valueDigits = splitDigits(value);

    // Third digit
    var updated = updateModel(thirdDigitModel, minDigits[0], maxDigits[0]);
    if (updated)
        thirdDigit.currentIndex = currentIndex(thirdDigitModel, valueDigits[0], minDigits[0], maxDigits[0]);

    // Second digit
    var minTmp = valueDigits[0] > minDigits[0] ? 0 : minDigits[1];
    var maxTmp = valueDigits[0] < maxDigits[0] ? 9 : maxDigits[1];
    updated = updateModel(secondDigitModel,  minTmp, maxTmp)
    if (updated)
        secondDigit.currentIndex = currentIndex(secondDigitModel, valueDigits[1], minDigits[1], maxDigits[1])

    // First digit
    minTmp = (valueDigits[1] > minDigits[1] || valueDigits[0] > minDigits[0]) ? 0 : minDigits[2];
    maxTmp = (valueDigits[1] < maxDigits[1] || valueDigits[0] < maxDigits[0]) ? 9 : maxDigits[2];
    updated = updateModel(firstDigitModel, minTmp, maxTmp)
    if (updated)
        firstDigit.currentIndex = currentIndex(firstDigitModel, valueDigits[2], minDigits[2], maxDigits[2])
}

function unitPickerValue(thirdDigitModel, thirdIndex, secondDigitModel, secondIndex, firstDigitModel, firstIndex) {
    var tmp3 = parseInt(thirdDigitModel.get(thirdIndex).text) * 100;
    var tmp2 = parseInt(secondDigitModel.get(secondIndex).text) * 10;
    var tmp1 = parseInt(firstDigitModel.get(firstIndex).text);
    return tmp3 + tmp2 + tmp1;
}
