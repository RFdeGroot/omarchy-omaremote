import QtQuick
import QtQuick.Shapes
import qs.Commons
import qs.Commons as Commons

// OMARemote's mark in one colour: a screen on a stand, its frame open on the left where an arrow
// goes in. From 20 px up it is the app's own drawing (ui/OmaremoteMark.qml in OMARemote, in that
// file's units) without the screen's tint. Below that its lines and gaps would blur together, so
// small sizes (the bar) get the same shape in whole pixels, on a 13 grid.
Item {
  id: root

  property real iconSize: Style.font.icon
  property color color: Commons.Color.foreground

  readonly property bool small: iconSize < 20
  // Whole pixels per cell, so every line stays one sharp pixel wide: 16 px draws it 1:1, centred.
  readonly property int smallScale: Math.max(1, Math.floor(iconSize / 13))

  implicitWidth: iconSize
  implicitHeight: iconSize
  width: iconSize
  height: iconSize

  Shape {
    id: drawing
    // The drawing spans 59..428 by 86..416: fitted to the icon's width and centred.
    readonly property real k: root.iconSize / 369

    visible: !root.small
    width: 369
    height: 330
    preferredRendererType: Shape.CurveRenderer
    transform: [
      Translate { x: -59; y: -86 },
      Scale { xScale: drawing.k; yScale: drawing.k },
      Translate { y: (root.height - 330 * drawing.k) / 2 }
    ]

    // The stand: its neck and its foot.
    ShapePath {
      fillColor: root.color
      strokeWidth: -1
      PathSvg { path: "M240 344H280V396H240Z" }
    }
    ShapePath {
      fillColor: root.color
      strokeWidth: -1
      PathSvg { path: "M183 386H337Q352 386 352 401Q352 416 337 416H183Q168 416 168 401Q168 386 183 386Z" }
    }

    // The frame, open on the left.
    ShapePath {
      strokeColor: root.color
      strokeWidth: 40
      fillColor: "transparent"
      capStyle: ShapePath.RoundCap
      joinStyle: ShapePath.RoundJoin
      PathSvg { path: "M112 160V126Q112 106 132 106H388Q408 106 408 126V314Q408 334 388 334H132Q112 334 112 314V280" }
    }

    // The arrow: into another machine.
    ShapePath {
      strokeColor: root.color
      strokeWidth: 42
      fillColor: "transparent"
      capStyle: ShapePath.RoundCap
      joinStyle: ShapePath.RoundJoin
      PathSvg { path: "M80 220H300M242 162L300 220L242 278" }
    }
  }

  Shape {
    visible: root.small
    x: Math.round((root.iconSize - 13 * root.smallScale) / 2)
    y: Math.round((root.iconSize - 13 * root.smallScale) / 2)
    width: 13
    height: 13
    scale: root.smallScale
    transformOrigin: Item.TopLeft
    antialiasing: false

    // The screen, its frame open around the arrow's row, and the stand.
    ShapePath {
      fillColor: root.color
      fillRule: ShapePath.WindingFill
      strokeWidth: -1
      PathSvg { path: "M0 0h13v1h-13zM0 1h1v3h-1zM0 7h1v3h-1zM12 1h1v9h-1zM0 10h13v1h-13zM6 11h1v1h-1zM3 12h7v1h-7z" }
    }

    // The arrow, starting in the opening.
    ShapePath {
      fillColor: root.color
      fillRule: ShapePath.WindingFill
      strokeWidth: -1
      PathSvg { path: "M7 3h1v1h-1zM7 4h2v1h-2zM0 5h10v1h-10zM7 6h2v1h-2zM7 7h1v1h-1z" }
    }
  }
}
