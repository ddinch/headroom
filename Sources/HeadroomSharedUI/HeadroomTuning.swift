import SwiftUI
#if SWIFT_PACKAGE
import HeadroomCore
#elseif canImport(HeadroomCore)
import HeadroomCore
#endif

/// Local DialKit tuning seam (see `HeadroomApp/UI/PopoverTuning.swift`). Every default equals
/// the shipped literal, and only the Mac popover injects a non-default value, so every other
/// surface (phone, widgets, Settings) renders exactly as before.
public struct HeadroomTuning: Codable, Equatable, Sendable {
    // Shell
    public var shellWidth = 384.0
    public var shellMargin = 19.0
    public var shellCornerRadius = 22.0
    // Stack
    public var cardGap = 20.0
    public var headerGap = 11.0
    // Card
    public var cardPadding = 13.0
    public var cardCornerRadius = 10.0
    public var accountGap = 26.0
    public var identityToMetersGap = 4.0
    public var microRowGap = 10.0
    public var fullRowGap = 12.0
    // Identity row
    public var titleSize = 15.0
    public var titleKerning = -0.15
    public var titleWeight = "semibold"
    public var markSlotWidth = 15.0
    public var markGap = 6.0
    // Meter row
    public var labelSize = 13.0
    public var labelWeight = "medium"
    public var resetSize = 11.0
    public var percentSize = 18.0
    public var percentWeight = "semibold"
    public var meterGap = 6.0
    public var fullLabelToGauge = 7.0
    // Gauge
    public var gaugeLengthScale = 1.0
    public var gaugeHeightScale = 1.0
    // Tile, dark
    public var darkFillTop = 0.075
    public var darkFillBottom = 0.045
    // CA-P2: an even ring, a faded inset lip and two tight shadows replace R2C1's white 0.20
    // → black 0.22 stroke and its one diffuse 0.6 @ r10 y3 shadow. `darkRimTop` is the lip
    // now; `darkRimBottom` is retired. Rim values come from Core, where rule 8's 0.15
    // ceiling is tested.
    public var darkRing = HeadroomTileEdgeValues.darkGlassRingOpacity
    public var darkRimTop = HeadroomTileEdgeValues.darkGlassLipOpacity
    public var darkShadowOpacity = 0.40
    public var darkShadowRadius = 0.5
    public var darkShadowY = 1.0
    public var darkAmbientShadowOpacity = 0.30
    public var darkAmbientShadowRadius = 4.0
    public var darkAmbientShadowY = 2.0
    // Tile, light
    public var lightFillTop = 0.98
    public var lightFillBottom = 0.94
    public var lightRimTop = 0.90
    public var lightRimBottom = 0.07
    public var lightShadowOpacity = 0.12
    public var lightShadowRadius = 5.0
    public var lightShadowY = 1.0
    // Motion. CA-F1: the defaults are the shipped tokens by construction.
    public var valueSpringResponse = HeadroomMotion.valueSpringResponse
    public var valueSpringDamping = HeadroomMotion.valueSpringDampingFraction
    public var settleDuration = HeadroomMotion.settleDuration
    // Chrome. NT1 (native popover, Dec 2026): `true` draws the popover the way the system's own
    // menu bar extras (Wi-Fi, Battery, Sound) draw on macOS 26/27: provider sections sit on the
    // glass with a separator between them instead of raised tiles, and the footer is menu rows.
    public var nativeChrome = false

    public init() {}

    public var meterContentInset: CGFloat { markSlotWidth + markGap }

    /// Where a meter row's figures end, measured in from the card's trailing edge. The tiled
    /// card mirrors the label column (L4B); the native sections have no tile edge to mirror, so
    /// the figures run to the content margin and line up with the header's right edge.
    public var meterTrailingInset: CGFloat { nativeChrome ? 0 : meterContentInset }

    /// NT1: the native popover. 13pt system type on the menu's own rhythm (rows about 23pt
    /// apart, a 14pt content margin, a 340pt shell close to the system extras' width), no
    /// content tiles, and the figures at the label's size so the numbers no longer out-shout
    /// the names. Only the Mac popover reads it; the phone, widgets and Settings keep the
    /// defaults above.
    public static let native: HeadroomTuning = {
        var t = HeadroomTuning()
        t.nativeChrome = true
        t.shellWidth = 340
        t.shellMargin = 14
        t.shellCornerRadius = 18
        // A 1pt separator centred in the gap, about 8pt of air either side.
        t.cardGap = 17
        t.headerGap = 17
        t.cardPadding = 0
        t.cardCornerRadius = 0
        t.accountGap = 14
        t.identityToMetersGap = 5
        t.microRowGap = 7
        t.fullRowGap = 10
        t.titleSize = 13
        t.titleKerning = 0
        t.titleWeight = "semibold"
        t.labelSize = 13
        t.labelWeight = "regular"
        t.resetSize = 11
        t.percentSize = 13
        t.percentWeight = "medium"
        t.meterGap = 6
        t.fullLabelToGauge = 6
        return t
    }()

    public var valueSpring: Animation {
        .spring(response: valueSpringResponse, dampingFraction: valueSpringDamping)
    }

    public var settle: Animation {
        HeadroomMotion.houseCurve(duration: settleDuration)
    }

    public static func weight(_ name: String) -> Font.Weight {
        switch name {
        case "light": .light
        case "regular": .regular
        case "medium": .medium
        case "bold": .bold
        case "heavy": .heavy
        default: .semibold
        }
    }

    public static let weightOptions = ["light", "regular", "medium", "semibold", "bold", "heavy"]
}

private struct HeadroomTuningKey: EnvironmentKey {
    static let defaultValue = HeadroomTuning()
}

extension EnvironmentValues {
    public var headroomTuning: HeadroomTuning {
        get { self[HeadroomTuningKey.self] }
        set { self[HeadroomTuningKey.self] = newValue }
    }
}
