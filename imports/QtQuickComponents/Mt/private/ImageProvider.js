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

/*
  This script is written to ease the usage of images by avoiding the need for
  compiling a true declarative c++ image provider. Using e.g. 'toImageUrl'
  as a proxy for getting the real URL will make it easy to implement a
  declarative provider at later stage, e.g. when packaging components for
  a concrete phone release.
  */

// The next line will make the script global, so e.g. setting
// 'useImageProvider = true' from one place will affect all components:
.pragma library

var useImageProvider = false
var imageRootPath = "../images"
var iconRootPath = "../icons"
var imageProviderPrefix = "image://savvy/"
var fileSuffix = ".png"

function toImageUrl(id, filePath)
{
    // Providing 'filePath' is only meant as a work-around for now for the
    // cases where the the image is placed outdside 'imageRootPath'.
    if (useImageProvider)
        return imageProviderPrefix + id;
    if (filePath == null)
        filePath = Qt.resolvedUrl(imageRootPath);
    return filePath + "/" + id + fileSuffix
}

function toIconUrl(id, filePath)
{
    // Providing 'filePath' is only meant as a work-around for now for the
    // cases where the the icon is placed outdside 'imageRootPath'.
    if (useImageProvider)
        return imageProviderPrefix + id;
    if (filePath == null)
        filePath = Qt.resolvedUrl(iconRootPath);
    return filePath + "/" + id + fileSuffix
}

function toImageUrl_debug(id, filePath)
{
    var url = toImageUrl(id, filePath)
    console.debug("image url: " + url)
    return url
}

function toIconUrl_debug(id, filePath)
{
    var url = toIconUrl(id, filePath)
    console.debug("icon url: " + url)
    return url
}
