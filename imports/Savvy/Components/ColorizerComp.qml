import QtQuick 2.0

Item {
    id: effectItem
    width: theItem ? theItem.width : 0
    height: theItem ? theItem.height : 0
//    color: "black"
    clip: true
    property Item theItem // was testItem, an id in Savvy's own page
    property real decolorize: 0
    property bool constantlyRefresh: true
    property bool hideParent:  false
    // N9 port: sizes from the item, were 320x480
    transform: Rotation { id: rotateShader; origin.x: effectItem.width / 2; origin.y: effectItem.height / 2; axis { x: 0; y: 1; z: 0 } angle: 0 }

    ShaderEffectSource {
        id: theSource
        sourceItem: theItem
        smooth: true
        live: constantlyRefresh
        hideSource: hideParent
    }

    ShaderEffect {
        id: shaderTest
        width: effectItem.width
        height: effectItem.height
        property variant source: theSource
        property real fade: decolorize
        fragmentShader: "
        uniform sampler2D source;
        uniform lowp float qt_Opacity;
        uniform highp float fade;
        varying highp vec2 qt_TexCoord0;
        void main() {
        lowp vec4 c = texture2D(source, qt_TexCoord0);
        lowp float v = 0.3 * c.r + 0.11 * c.b + 0.59 * c.g;
        lowp vec4 gray = vec4(v, v, v, c.a);
        gl_FragColor = (fade * gray + (1.0 - fade) * c)*qt_Opacity;
        }"
    }

    Rectangle {
        id: shadowLeft
        width : effectItem.height
        height : 50
        x: -width / 2
        y: (effectItem.height - height) / 2
        rotation : 90
        opacity : 0
        gradient : Gradient {
            GradientStop { position : 1; color : 'black' }
            GradientStop { position : 0; color : 'transparent' }
        }
    }

    Rectangle {
        id: shadowRight
        width : effectItem.height
        height : 50
        x: effectItem.width - width / 2
        y: (effectItem.height - height) / 2
        rotation : -90
        opacity : 0
        gradient : Gradient {
            GradientStop { position : 1; color : 'black' }
            GradientStop { position : 0; color : 'transparent' }
        }
    }

    states: [
        State {
            name: "bendRight"
            PropertyChanges {
                target: rotateShader
                angle: 2
                origin.x: 0
            }
            PropertyChanges {
                target: shadowRight
                opacity: 0.3
            }
        },
        State {
            name: "bendLeft"
            PropertyChanges {
                target: rotateShader
                angle: -2
                origin.x: effectItem.width
            }
            PropertyChanges {
                target: shadowLeft
                opacity: 0.3
            }
        }
    ]

    transitions: [
        Transition {
            NumberAnimation { properties: "angle, opacity";  duration: 200; easing.type: Easing.OutBounce }

        }
    ]

}
