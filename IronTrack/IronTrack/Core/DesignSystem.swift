import SwiftUI
import UIKit

// MARK: - Design Tokens
// Clean, native iOS "soft wellness" palette inspired by the reference mockups.
// All colours are defined in code so the prototype runs without asset wiring.

enum DS {

    // MARK: Accent palette (pastel)
    static let coral      = Color(hex: 0xF2766B)
    static let coralSoft  = Color(hex: 0xFCE3DF)
    static let mint       = Color(hex: 0x4FB286)
    static let mintSoft   = Color(hex: 0xDCF1E6)
    static let sky        = Color(hex: 0x5AA9E6)
    static let skySoft    = Color(hex: 0xDBEDFA)
    static let butter     = Color(hex: 0xE8B84B)
    static let butterSoft = Color(hex: 0xFBF0D2)
    static let lavender   = Color(hex: 0x8E7BE8)
    static let lavenderSoft = Color(hex: 0xE6E1FB)
    static let rose       = Color(hex: 0xE86A92)
    static let roseSoft   = Color(hex: 0xFBE0EA)

    // MARK: Semantic
    static let ok   = mint
    static let warn = butter
    static let bad  = Color(hex: 0xE5564B)

    // MARK: Surfaces (adapt to light / dark automatically)
    static let bg       = Color(light: 0xF4F1EE, dark: 0x000000)
    static let surface  = Color(light: 0xFFFFFF, dark: 0x121214)
    static let surface2 = Color(light: 0xF6F4F1, dark: 0x1C1C1F)

    // MARK: Ink / text
    static let ink      = Color(light: 0x1B1B1F, dark: 0xF5F5F7)
    static let inkSoft  = Color(light: 0x55555C, dark: 0xB5B5BD)
    static let inkMute  = Color(light: 0x8A8A92, dark: 0x7C7C84)

    // MARK: Radii
    static let rCard: CGFloat       = 22
    static let rCardLarge: CGFloat  = 28
    static let rCardSmall: CGFloat  = 16
    static let rControl: CGFloat    = 14

    // MARK: Spacing
    static let s1: CGFloat = 4
    static let s2: CGFloat = 8
    static let s3: CGFloat = 12
    static let s4: CGFloat = 16
    static let s5: CGFloat = 20
    static let s6: CGFloat = 24
}

// MARK: - Color helpers
extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red:   Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue:  Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }

    /// Light/dark adaptive colour built from two hex values.
    init(light: UInt, dark: UInt) {
        self.init(UIColor { trait in
            let value = trait.userInterfaceStyle == .dark ? dark : light
            return UIColor(
                red:   CGFloat((value >> 16) & 0xFF) / 255,
                green: CGFloat((value >> 8) & 0xFF) / 255,
                blue:  CGFloat(value & 0xFF) / 255,
                alpha: 1
            )
        })
    }
}

// MARK: - Typography
extension Font {
    static let dsDisplay   = Font.system(size: 34, weight: .bold, design: .rounded)
    static let dsTitle     = Font.system(size: 26, weight: .bold, design: .rounded)
    static let dsHeadline  = Font.system(size: 19, weight: .semibold)
    static let dsBody      = Font.system(size: 16, weight: .regular)
    static let dsCallout   = Font.system(size: 15, weight: .medium)
    static let dsCaption   = Font.system(size: 13, weight: .regular)
    static let dsEyebrow   = Font.system(size: 12, weight: .semibold)
    static let dsNumberXL  = Font.system(size: 40, weight: .bold, design: .rounded)
    static let dsNumberLG  = Font.system(size: 28, weight: .bold, design: .rounded)
}
