import QtQuick

// Shared by the live dock and the offscreen visual check.
//
// Tahoe Liquid Glass, measured off spec refs (archy-cleanup/tahoe/refs/dock-02.png)
// rather than guessed. Through the real dock, wallpaper 6D7757 comes out as
// 849280: every channel is pulled UP, blue most. So the slab is a ~20% near-white,
// slightly cool film over a heavy blur — it LIGHTENS what is behind it.
//
// There is no dark fill anywhere in it. Any dark gradient (earlier attempts had
// one at the bottom) kills the effect instantly: the glass stops looking lit and
// drops back to a translucent panel.
//
// Note the film alpha is well under the ~0.20 the refs imply: Hyprland blurs the
// layer before this draws and vibrancy lifts it again, so the same alpha lands
// much brighter here than it does on macOS. Measure, do not copy the number.
Rectangle {
    id: shelf
    radius: 26
    color: Qt.rgba(0.93, 0.96, 1.0, 0.11)
    border.width: 1
    border.color: Qt.rgba(1, 1, 1, 0.26)

    // Light catching the very top edge. Subtle: the film does the work.
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: parent.height * 0.22
        radius: parent.radius - 1
        gradient: Gradient {
            GradientStop { position: 0; color: Qt.rgba(1, 1, 1, 0.07) }
            GradientStop { position: 1; color: Qt.rgba(1, 1, 1, 0.0) }
        }
    }
}
