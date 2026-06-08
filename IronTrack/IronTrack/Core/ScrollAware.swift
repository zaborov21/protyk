import SwiftUI

// MARK: - Tab bar visibility (shared across tabs)
@MainActor
final class TabBarVisibility: ObservableObject {
    @Published var isVisible: Bool = true
    private var lastOffset: CGFloat = 0

    private func animate(_ visible: Bool) {
        guard isVisible != visible else { return }
        withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) { isVisible = visible }
    }

    /// Called with the live scroll offset (minY in the scroll coordinate space).
    func report(offset: CGFloat) {
        // Near the top, always show.
        if offset > -20 { animate(true); lastOffset = offset; return }

        let delta = offset - lastOffset
        lastOffset = offset
        let threshold: CGFloat = 6
        if delta < -threshold {            // content moved up → scrolled DOWN → hide
            animate(false)
        } else if delta > threshold {      // content moved down → scrolled UP → show
            animate(true)
        }
    }

    func reset() { animate(true); lastOffset = 0 }
}

// MARK: - Offset preference
private struct ScrollOffsetKey: PreferenceKey {
    static let defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

// MARK: - A ScrollView that reports scroll direction to TabBarVisibility.
struct ScrollAware<Content: View>: View {
    @EnvironmentObject private var tabBar: TabBarVisibility
    private let spaceName = "scrollAware"
    @ViewBuilder var content: Content

    var body: some View {
        // Capture a local reference so the @Sendable preference closure does not
        // capture the (non-Sendable) View itself.
        let visibility = tabBar
        return ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                GeometryReader { proxy in
                    Color.clear.preference(
                        key: ScrollOffsetKey.self,
                        value: proxy.frame(in: .named(spaceName)).minY
                    )
                }
                .frame(height: 0)

                content
            }
        }
        .coordinateSpace(name: spaceName)
        .onPreferenceChange(ScrollOffsetKey.self) { offset in
            // Hop to the main actor; TabBarVisibility owns all mutable state.
            Task { @MainActor in visibility.report(offset: offset) }
        }
        .onAppear { visibility.reset() }
    }
}
