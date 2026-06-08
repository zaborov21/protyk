import SwiftUI

// MARK: - Liquid Glass
// Uses the native iOS 26 `.glassEffect` when available, and gracefully falls
// back to `.ultraThinMaterial` on iOS 17–25 so the prototype runs everywhere.

extension View {
    /// Applies a Liquid Glass background clipped to the given shape.
    @ViewBuilder
    func liquidGlass<S: Shape>(in shape: S, interactive: Bool = false) -> some View {
        if #available(iOS 26.0, *) {
            self.glassEffect(interactive ? .regular.interactive() : .regular, in: shape)
        } else {
            self
                .background(.ultraThinMaterial, in: shape)
                .overlay(
                    shape.stroke(Color.white.opacity(0.12), lineWidth: 0.8)
                )
        }
    }

    /// Capsule-shaped Liquid Glass (used by the floating tab bar).
    func liquidGlassCapsule(interactive: Bool = false) -> some View {
        liquidGlass(in: Capsule(), interactive: interactive)
    }
}

// MARK: - Optional container so multiple glass shapes blend on iOS 26
struct GlassGroup<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        if #available(iOS 26.0, *) {
            GlassEffectContainer { content }
        } else {
            content
        }
    }
}
