#if canImport(SwiftUI)
import SwiftUI

/// Quiet monochrome semantic color tokens aligned with `atlify-gpui` and `com.atlify:ui`.
public struct AtlifyPalette: Sendable {
    public let bgCanvas: Color
    public let bgSurface: Color
    public let borderHairline: Color
    public let fgPrimary: Color
    public let fgSecondary: Color
    public let fgMuted: Color
    public let accentBlue: Color
    public let accentGreen: Color
    public let accentAmber: Color
    public let accentRed: Color

    public static let dark = AtlifyPalette(
        bgCanvas: Color(red: 0x0A / 255.0, green: 0x0A / 255.0, blue: 0x0A / 255.0),
        bgSurface: Color(red: 0x13 / 255.0, green: 0x13 / 255.0, blue: 0x13 / 255.0),
        borderHairline: Color(red: 0x22 / 255.0, green: 0x22 / 255.0, blue: 0x22 / 255.0),
        fgPrimary: Color(red: 0xED / 255.0, green: 0xED / 255.0, blue: 0xED / 255.0),
        fgSecondary: Color(red: 0xB4 / 255.0, green: 0xB4 / 255.0, blue: 0xB4 / 255.0),
        fgMuted: Color(red: 0x7E / 255.0, green: 0x7E / 255.0, blue: 0x7E / 255.0),
        accentBlue: Color(red: 0x00 / 255.0, green: 0x70 / 255.0, blue: 0xF3 / 255.0),
        accentGreen: Color(red: 0x30 / 255.0, green: 0xA4 / 255.0, blue: 0x6C / 255.0),
        accentAmber: Color(red: 0xF5 / 255.0, green: 0xA6 / 255.0, blue: 0x23 / 255.0),
        accentRed: Color(red: 0xE5 / 255.0, green: 0x48 / 255.0, blue: 0x4D / 255.0)
    )

    public static let light = AtlifyPalette(
        bgCanvas: Color.white,
        bgSurface: Color(red: 0xF3 / 255.0, green: 0xF3 / 255.0, blue: 0xF6 / 255.0),
        borderHairline: Color(red: 0xE4 / 255.0, green: 0xE4 / 255.0, blue: 0xE7 / 255.0),
        fgPrimary: Color(red: 0x11 / 255.0, green: 0x11 / 255.0, blue: 0x11 / 255.0),
        fgSecondary: Color(red: 0x3F / 255.0, green: 0x3F / 255.0, blue: 0x46 / 255.0),
        fgMuted: Color(red: 0x71 / 255.0, green: 0x71 / 255.0, blue: 0x7A / 255.0),
        accentBlue: Color(red: 0x00 / 255.0, green: 0x66 / 255.0, blue: 0xE0 / 255.0),
        accentGreen: Color(red: 0x15 / 255.0, green: 0x80 / 255.0, blue: 0x3D / 255.0),
        accentAmber: Color(red: 0xD9 / 255.0, green: 0x77 / 255.0, blue: 0x06 / 255.0),
        accentRed: Color(red: 0xDC / 255.0, green: 0x26 / 255.0, blue: 0x26 / 255.0)
    )

    public static func forScheme(_ scheme: ColorScheme) -> AtlifyPalette {
        scheme == .dark ? .dark : .light
    }
}
#endif
