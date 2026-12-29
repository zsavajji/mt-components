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
import "../private"        // ActivationGroup

/*!
    Uses a fragment shader to rip open a black (or other colored) hole
    inside a given source Item, between two given Y coordinates, pushing down
    the content below the hole, or pushing up the content above the hole.
    It must be a sibling of the source Item, but since it anchors itself to the
    same dimensions, the source Item must be underneath.  The VerticalExpander
    by default will set itself visible only when the opening is large enough
    to show.  The user is responsible for animating the hole opening/closing
    (if desired) by changing cutStart and cutEnd.
*/
ShaderEffect {
    id: expander

property alias currentActivatedItem: swallowedContent.currentActivatedItem
    // ----------------------------------------------------
    // Public API

    /*!
        The item to be rendered with a hole
    */
    property Item source

    /*!
        The y coordinate where the "cut" should begin, w.r.t. source's coordinate system.
        This should typically be a fixed location.
    */
    property real cutStart: 0

    /*!
        The y coordinate where the "cut" should end, w.r.t. source's
        coordinate system.  If cutEnd is less than cutStart, the hole opens
        upward and appears to push the source content upward;
        if cutEnd is greater than cutStart, the hole opens downward and
        appears to push the source content downward.
    */
    property real cutEnd: 0

    /*!
        Color of the hole
    */
    property color color: "black"

    /*!
        How much to desaturate the color for what is outside the "cut".
        1.0 means desaturate it completely (go to greyscale),
        0.0 (the default) means leave the original color intact.
    */
    property real outerDesaturation: 0.0

    /*!
        Opacity of the portion outside the "cut".  Meaningful values are from 0.0 to 1.0.
    */
    property real outerOpacity: 1.0

    /*!
        Opacity of the portion inside the "cut".  Meaningful values are from 0.0 to 1.0.
    */
    property real innerOpacity: 1.0

    /*!
        Handler for mouse clicks outside the hole.
    */
    signal outerClicked

    // ----------------------------------------------------
    // Implementation

    // Be responsible for rendering the same area as the given Item
    anchors.fill: source

    // Visible by default only when there is a "cut" to be shown
    // (Override this if you want to drive it by state changes instead)
    visible: cutStart - cutEnd > 0.1 || cutEnd - cutStart > 0.1

    // The shader takes the texture for the area outside the cut from
    // a rendering of the given Item, source
    property variant outerSource: ShaderEffectSource {
        sourceItem: source
    }

    // Because the fragment shader's coordinate system is first quadrant
    // with the origin at the lower-left of the QML view (i.e. the entire
    // screen on a phone), we need to know the height of the root window
    // so that the "cut" will be positioned correctly regardless how deep
    // this Expander is nested inside other QML Items.
    property real rootHeight: rootItem.height

    // Y coordinate of cutStart w.r.t. the given Item, source
    property real cutStartWrtContainer: cutStart - source.y

    // Height of the cut (the kerf) between cutStart and cutEnd
    // It will be positive when we are shifting content below the cut downwards
    // and negative when we are shifting content above the cut upwards
    property real offset: cutEnd - cutStart

    // cutStart in first-quadrant pixel coordinates
    property real cutStartGlCoords: source.height +
        rootHeight - source.mapToItem(null, 0, source.height).y -
        (offset < 0 ? cutStartWrtContainer + offset : cutStartWrtContainer)

    // cutEnd in first-quadrant pixel coordinates
    property real cutEndGlCoords: (offset < 0 ? cutStartGlCoords + offset : cutStartGlCoords - offset)

    // cutStart in texture coordinates
    // (between 0 and 1 from texture top to texture bottom)
    property real texCutStart: cutStartWrtContainer / height

    // height of the cut in texture coordinates
    property real texOffset: offset / height

    // TODO the need for this bug workaround is quite odd,
    // maybe will find the real cause eventually.  In qt-5
    // 2b4696230091fd70cd51c07a83c15bd2dbbd21ab
    // this is not necessary, in 830c69803e45daad2115498a8d5a6faeb75fe2a5
    // and newer versions, it is.
    onOffsetChanged: texOffset = offset / height

    Component.onCompleted: {
        var rootItem = parent
        while (rootItem.parent != undefined)
            rootItem = rootItem.parent
        rootHeight = rootItem.height
    }

    // We will have 3 areas to render: the part above, the cut itself, and the
    // part below.  So generate a mesh with 8 vertices (defining 3 horizontal stripes).
    mesh: "1x3"

    // By default the mesh will be evenly spaced, then we have to use the
    // vertex shader to move the inner vertices to define the stripe which
    // currently corresponds to the "cut".  Vertex coords are texture
    // coordinates, they range from 0 to 1.
    vertexShader: "
        // Variables which will be initialized from QML properties
        uniform highp mat4 qt_Matrix;
        uniform highp float cutStartWrtContainer;
        uniform highp float texCutStart;
        uniform highp float offset;
        uniform highp float texOffset;
        attribute highp vec4 qt_Vertex;
        attribute highp vec2 qt_MultiTexCoord0;
        varying highp vec2 qt_TexCoord0;
        varying mediump float itemY; // N9 port: y in the item, for the fragment shader's cut test

        // Function which runs once per vertex
        void main() {

            // Copy the pre-initialized vertex and texture coordinates
            highp vec4 pos = qt_Vertex;
            highp vec2 tex = qt_MultiTexCoord0;

            // Now modify the copies of the coordinates
            if (offset >= 0.0) {    // Shifting content downward
                // Top of the cut
                if (distance(qt_MultiTexCoord0.y, 0.33) < 0.1) {
                    pos.y = cutStartWrtContainer;
                    tex.t = texCutStart;
                // Bottom of the cut
                } else if (distance(qt_MultiTexCoord0.y, 0.66) < 0.1) {
                    pos.y = cutStartWrtContainer + offset;
                    tex.t = texCutStart;
                // Bottom of the whole Item
                } else if (distance(qt_MultiTexCoord0.y, 1.0) < 0.1 && offset > 0.0) {
                    tex.t -= texOffset;
                }
            } else {    // Shifting content upward
                // Top of the whole Item
                if (distance(qt_MultiTexCoord0.y, 0.0) < 0.1) {
                    tex.t = - texOffset;
                // Top of the cut
                } else if (distance(qt_MultiTexCoord0.y, 0.33) < 0.1) {
                    pos.y = cutStartWrtContainer + offset;
                    tex.t = texCutStart;
                // Bottom of the cut
                } else if (distance(qt_MultiTexCoord0.y, 0.66) < 0.1) {
                    pos.y = cutStartWrtContainer;
                    tex.t = texCutStart;
                }
            }

            // Since we replaced the default shader we have to do the
            // model->view transformation as it would have usually done.
            // Emit the modified vertex and texture coordinates.
            gl_Position = qt_Matrix * pos;
            qt_TexCoord0 = tex;
            itemY = pos.y;
        }"

    // N9 port: the cut's bounds in the item, for the fragment shader
    property real cutLo: Math.min(cutStartWrtContainer, cutStartWrtContainer + offset)
    property real cutHi: Math.max(cutStartWrtContainer, cutStartWrtContainer + offset)

    // N9 port: rewritten for the SGX530, same output. The original, all highp with an if/else
    // per pixel (and the cut tested on gl_FragCoord.y, window pixels, wrong in a rotated or
    // scaled window), took ~30 ms a frame full screen: menus opened at ~22 fps.
    fragmentShader: "
        uniform lowp vec4 color;
        uniform lowp float outerDesaturation;
        uniform lowp float outerOpacity;
        uniform lowp float innerOpacity;
        uniform mediump float cutLo;
        uniform mediump float cutHi;
        uniform lowp sampler2D outerSource;
        varying mediump vec2 qt_TexCoord0;
        varying mediump float itemY;

        void main(void) {
            lowp vec4 c = texture2D(outerSource, qt_TexCoord0);
            // luminance, mixed in by outerDesaturation; the outer part's opacity
            lowp float y = dot(vec3(0.299, 0.587, 0.114), c.rgb);
            lowp vec4 outer = mix(c, vec4(y, y, y, 1.0), outerDesaturation) * outerOpacity;
            // inside the cut: just the colour
            lowp float inCut = step(cutLo, itemY) * step(itemY, cutHi);
            gl_FragColor = mix(outer, color * innerOpacity, inCut);
        }"

    // Whenever the expander is visible, if the user clicks on the area outside
    // the "cut", outerClicked will be emitted (and the Header uses this to
    // close any menu that might be open, for example).  So we need a
    // MouseArea to catch clicks at y > cutEnd, and another one to catch
    // clicks at y < cutStart.
    MouseArea {
        id: underExpanderMouseCatcher
        objectName: "underExpanderMouseCatcher"
        y: Math.max(expander.cutEnd, expander.cutStart)
        width: parent.width
        height: parent.height - y
        enabled: expander.visible

        onClicked: {
            expander.outerClicked()
            swallowedContent.deactivateCurrent()
        }
    }

    // MouseArea which covers the area above the "cut"
    MouseArea {
        id: overExpanderMouseCatcher
        objectName: "overExpanderMouseCatcher"
        y: 0
        property int heightOverride: -1
        height: (heightOverride >= 0 ? heightOverride :
            Math.min(expander.cutEnd, expander.cutStart))
        width: parent.width
        enabled: expander.visible

        onClicked: {
            expander.outerClicked()
            swallowedContent.deactivateCurrent()
        }
    }

    function swallow(activatable) {
        activatable.parent = swallowedContent
        swallowedContent.addItem(activatable)
    }

    ActivationGroup {
        id: swallowedContent
        anchors.top: overExpanderMouseCatcher.bottom
        anchors.bottom: underExpanderMouseCatcher.top
        anchors.left: parent.left
        anchors.right: parent.right

        function deactivateCurrent() {
            if (currentActivatedItem)
                currentActivatedItem.state = "";
        }

        onCurrentActivatedItemChanged: {
            if (lastActivatedItem != undefined)
                lastActivatedItem.visible = false;

            // revert the override to its default
            overExpanderMouseCatcher.heightOverride = -1;

            if (currentActivatedItem) {
                currentActivatedItem.visible = true;
                if (currentActivatedItem.hasOwnProperty("__filterMenuType"))
                    overExpanderMouseCatcher.heightOverride = 0;
            } else {
                expander.cutStart = 0
                expander.cutEnd = 0
            }
        }
    }
}
