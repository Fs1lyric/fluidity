import QtQuick

// Shared by the live dock and the offscreen visual check.
//
// Classic macOS dark dock frost (Sonoma/Sequoia), NOT Tahoe Liquid Glass.
// The difference that matters: this is a SUBSTANTIAL frosted slab. You see
// soft shapes through it, not the wallpaper. Earlier passes kept it thin and
// see-through, which reads as a translucent panel instead of frosted glass.
//   - dark, fairly opaque fill (the frost itself)
//   - one hairline light border, no big specular rim
//   - a whisper of top-down shading, nothing that looks wet or refractive
Rectangle {
    id: shelf
    radius: 19
    gradient: Gradient {
        GradientStop { position: 0.0; color: Qt.rgba(0.17, 0.17, 0.19, 0.78) }
        GradientStop { position: 1.0; color: Qt.rgba(0.11, 0.11, 0.13, 0.82) }
    }
    border.width: 1
    border.color: Qt.rgba(1, 1, 1, 0.13)

    // Hairline highlight on the very top edge only — the lit edge of the slab.
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 1
        color: Qt.rgba(1, 1, 1, 0.16)
    }
}
