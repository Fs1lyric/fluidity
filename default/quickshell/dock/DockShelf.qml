import QtQuick

// Shared by the live dock and the offscreen visual check.
//
// Tahoe Liquid Glass, matched to the relationship measured off the spec refs
// (archy-cleanup/tahoe/refs/dock-02.png): wallpaper 6D7757 reads as 849280
// through the real dock, i.e. out = bg*(1-a) + tint*a with a ~= 0.21 and a
// cool near-white tint. That relationship is what to reproduce — not a colour.
// Over a light desktop it gives a milky slab; over a dark one, lifted grey.
// Both are correct, and both are what macOS does.
//
// Three separate knobs, and it is easy to turn the wrong one:
//   film alpha here  -> how glassy vs how clear
//   blur vibrancy    -> how bright
//   blur size/passes -> how frosted
// Apple's dock is a light touch on all three: you can still make out shapes
// through it. Heavy size/passes gives frosted bathroom glass, which is wrong.
Rectangle {
    id: shelf
    radius: 26
    color: Qt.rgba(0.93, 0.96, 1.0, 0.15)
    border.width: 1
    border.color: Qt.rgba(1, 1, 1, 0.30)

    // Lit top edge — the brightest line in the whole dock, as in the refs.
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 1
        color: Qt.rgba(1, 1, 1, 0.5)
    }

    // The slab's far face: a soft darker edge along the bottom.
    Rectangle {
        anchors { left: parent.left; right: parent.right; bottom: parent.bottom; margins: 1 }
        height: parent.height * 0.14
        radius: parent.radius - 1
        gradient: Gradient {
            GradientStop { position: 0; color: Qt.rgba(0, 0, 0, 0.0) }
            GradientStop { position: 1; color: Qt.rgba(0, 0, 0, 0.10) }
        }
    }
}
