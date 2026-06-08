import SwiftUI
import UIKit

enum AppTab: Int, CaseIterable {
    case dashboard, nutrition, progress, settings

    var symbol: String {
        switch self {
        case .dashboard: return "house.fill"
        case .nutrition: return "fork.knife"
        case .progress:  return "chart.line.uptrend.xyaxis"
        case .settings:  return "gearshape.fill"
        }
    }

    var title: String {
        switch self {
        case .dashboard: return "Dashboard"
        case .nutrition: return "Nutrition"
        case .progress:  return "Progress"
        case .settings:  return "Settings"
        }
    }
}

struct GlassTabBar: View {
    @Binding var selected: AppTab
    @Binding var quickAddOpen: Bool
    var badge: [AppTab: Int] = [.nutrition: 1]
    var dot: Set<AppTab> = [.progress]

    @Namespace private var highlight

    var body: some View {
        GlassGroup {
            HStack(spacing: 0) {
                tabButton(.dashboard)
                tabButton(.nutrition)
                fab
                tabButton(.progress)
                tabButton(.settings)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 9)
            .liquidGlassCapsule(interactive: true)
            .overlay(
                Capsule().strokeBorder(Color.white.opacity(0.10), lineWidth: 0.8)
            )
            .shadow(color: .black.opacity(0.28), radius: 22, y: 10)
        }
        .padding(.horizontal, DS.s5)
        .colorScheme(.dark) // dark glass pill, as in the reference
    }

    // MARK: Regular tab
    private func tabButton(_ tab: AppTab) -> some View {
        Button {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) { selected = tab }
            UIImpactFeedbackGenerator(style: .soft).impactOccurred()
        } label: {
            ZStack {
                if selected == tab {
                    Capsule()
                        .fill(Color.white.opacity(0.16))
                        .matchedGeometryEffect(id: "tabHighlight", in: highlight)
                        .frame(width: 64, height: 46)
                }
                ZStack(alignment: .topTrailing) {
                    Image(systemName: tab.symbol)
                        .font(.system(size: 21, weight: .semibold))
                        .foregroundStyle(selected == tab ? .white : Color.white.opacity(0.55))
                        .frame(width: 64, height: 46)

                    if let count = badge[tab], count > 0 {
                        Text("\(count)")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(minWidth: 16, minHeight: 16)
                            .background(Circle().fill(DS.coral))
                            .offset(x: -8, y: 4)
                    } else if dot.contains(tab) {
                        Circle()
                            .fill(DS.coral)
                            .frame(width: 8, height: 8)
                            .offset(x: -12, y: 8)
                    }
                }
            }
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
    }

    // MARK: Center FAB (+)
    private var fab: some View {
        Button {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) { quickAddOpen.toggle() }
            UIImpactFeedbackGenerator(style: .rigid).impactOccurred()
        } label: {
            Image(systemName: "plus")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 52, height: 52)
                .background(
                    Circle()
                        .fill(LinearGradient(
                            colors: [DS.coral, DS.coral.opacity(0.82)],
                            startPoint: .topLeading, endPoint: .bottomTrailing))
                )
                .rotationEffect(.degrees(quickAddOpen ? 45 : 0))
                .shadow(color: DS.coral.opacity(0.5), radius: 12, y: 5)
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
    }
}
