import QtQuick 2.0

Item {
    id: root
    property alias source: level1.sourceItem
    property variant fgItem: 0
    property real swipeX: 0
    property real absSwipe: Math.abs(swipeX)
    property bool rightSwipe: swipeX < 0
    property real scaling: 0.8 + absSwipe * 0.2

    anchors.right: rightSwipe ? parent.right : fgItem.left
    anchors.left: rightSwipe ? fgItem.right : parent.left

    height: source.height

    ShaderEffectSource {
        id: level1
        width: Math.ceil(source.width / 32) * 32
        height: Math.ceil(source.height / 32) * 32
        sourceRect: Qt.rect(0, 0, source.width, source.height)
        hideSource: true
        //live: false
        visible: false
        smooth: true
    }

    ShaderEffectSource {
        id: level2
        sourceItem: level1
        width: level1.width / 2
        height: level1.height / 2
        live: level1.live
        visible: false
        smooth: true
    }
    ShaderEffectSource {
        id: level3
        sourceItem: level2
        width: level2.width / 2
        height: level2.height / 2
        live: level1.live
        visible: false
        smooth: true
    }
    ShaderEffectSource {
        id: level4
        sourceItem: level3
        width: level3.width / 2
        height: level3.height / 2
        live: level1.live
        visible: false
        smooth: true
    }
    ShaderEffectSource {
        id: level5
        sourceItem: level4
        width: level4.width / 2
        height: level4.height / 2
        live: level1.live
        visible: false
        smooth: true
    }
    ShaderEffectSource {
        id: level6
        sourceItem: level5
        width: level5.width / 2
        height: level5.height / 2
        live: level1.live
        visible: false
        smooth: true
    }

    ShaderEffect {
        id: finalEffect
        property variant source1: level1
        property variant source2: level2
        property variant source3: level3
        property variant source4: level4
        property variant source5: level5
        property variant source6: level6

        property real weight1;
        property real weight2;
        property real weight3;
        property real weight4;
        property real weight5;
        property real weight6;

        property real blurLevel: 1.25 - swipe * 1.25

        property alias swipe: root.absSwipe
        property real texCoordXOffset: rightSwipe ? 1 - swipe * widthRatio : 0

        property real shadowStep1: rightSwipe ? 1 - (1.5 - 0.48 * swipe) : 1.5 - 0.48 * swipe
        property real shadowStep2: rightSwipe ? (100 - 95 * swipe) / width : 1 - (100 - 95 * swipe) / width
        property real widthRatio: (width / height) / (parent.width / parent.height)
        property real grayscale: Math.min(1.0, Math.max(0.0, 1.8 - swipe * 1.9))

        opacity: 0.4 + swipe * 0.6

        height: source.height * scaling
        width: Math.max(0, (source.width * absSwipe) - (source.width - source.width * scaling) / 2)
        anchors.verticalCenter: parent.verticalCenter
        anchors.right: rightSwipe ? undefined : parent.right
        anchors.left: rightSwipe ? parent.left : undefined

        Component.onCompleted: calculateWeights()
        onBlurLevelChanged: calculateWeights()

        function weight(v) {
            if (v <= 0.0) return 1
            if (v >= 0.5) return 0
            return 1.0 - v / 0.5
        }

        function calculateWeights() {
            var w1 = weight(Math.abs(blurLevel - 0.143))
            var w2 = weight(Math.abs(blurLevel - 0.286))
            var w3 = weight(Math.abs(blurLevel - 0.429))
            var w4 = weight(Math.abs(blurLevel - 0.571))
            var w5 = weight(Math.abs(blurLevel - 0.714))
            var w6 = weight(Math.abs(blurLevel - 0.857))
            var sum = w1 + w2 + w3 + w4 + w5 + w6;
            weight1 = w1 / sum;
            weight2 = w2 / sum;
            weight3 = w3 / sum;
            weight4 = w4 / sum;
            weight5 = w5 / sum;
            weight6 = w6 / sum;
        }

        vertexShader: "
        attribute highp vec4 qt_Vertex;
        attribute highp vec2 qt_MultiTexCoord0;
        uniform highp mat4 qt_Matrix; // N9 port: qt_ModelViewProjectionMatrix in pre-alpha Qt 5
        uniform highp float swipe;
        uniform highp float texCoordXOffset;
        uniform highp float widthRatio;
        varying highp vec2 qt_TexCoord0;
        varying highp float visibleArea;

        void main() {
        visibleArea = qt_MultiTexCoord0.x;
        highp vec2 tmp = vec2(texCoordXOffset + qt_MultiTexCoord0.x * swipe * widthRatio, qt_MultiTexCoord0.y);
        qt_TexCoord0 = tmp.xy;
        gl_Position = qt_Matrix * qt_Vertex;
        }
        "

        fragmentShader: "
        varying highp vec2 qt_TexCoord0;
        uniform highp float shadowStep1;
        uniform highp float shadowStep2;
        uniform lowp float grayscale;
        varying highp float visibleArea;
        uniform lowp float qt_Opacity;

        uniform lowp sampler2D source1;
        uniform lowp sampler2D source2;
        uniform lowp sampler2D source3;
        uniform lowp sampler2D source4;
        uniform lowp sampler2D source5;
        uniform lowp sampler2D source6;
        uniform mediump float weight1;
        uniform mediump float weight2;
        uniform mediump float weight3;
        uniform mediump float weight4;
        uniform mediump float weight5;
        uniform mediump float weight6;

        void main() {
        lowp vec4 gridColor = texture2D(source1, qt_TexCoord0) * weight1;
        gridColor += texture2D(source2, qt_TexCoord0) * weight2;
        gridColor += texture2D(source3, qt_TexCoord0) * weight3;
        gridColor += texture2D(source4, qt_TexCoord0) * weight4;
        gridColor += texture2D(source5, qt_TexCoord0) * weight5;
        gridColor += texture2D(source6, qt_TexCoord0) * weight6;

        lowp float grayValue = (gridColor.r + gridColor.g + gridColor.b) / 3.0;
        gridColor = mix(gridColor, vec4(grayValue, grayValue, grayValue, 1.0), grayscale);
        highp float shadow = smoothstep(shadowStep1, shadowStep2, visibleArea);
        gl_FragColor = vec4(gridColor.rgb * shadow, 1.0) * qt_Opacity;
        }
        "
    }
}
