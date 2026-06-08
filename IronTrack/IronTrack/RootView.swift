import SwiftUI

struct RootView: View {
    @State private var selected: AppTab = .dashboard
    @State private var quickAddOpen = false
    @StateObject private var tabBar = TabBarVisibility()

    var body: some View {
        ZStack(alignment: .bottom) {
            DS.bg.ignoresSafeArea()

            // Active tab content
            Group {
                switch selected {
                case .dashboard: NavigationStack { DashboardView() }
                case .nutrition: NavigationStack { NutritionView() }
                case .progress:  NavigationStack { ProgressView() }
                case .settings:  NavigationStack { SettingsView() }
                }
            }
            .environmentObject(tabBar)

            // Floating glass tab bar — hides on scroll down, returns on scroll up.
            GlassTabBar(selected: $selected, quickAddOpen: $quickAddOpen)
                .padding(.bottom, 6)
                .offset(y: tabBar.isVisible ? 0 : 160)
                .opacity(tabBar.isVisible ? 1 : 0)
                .animation(.spring(response: 0.4, dampingFraction: 0.85), value: tabBar.isVisible)
        }
        .sheet(isPresented: $quickAddOpen) {
            QuickAddSheet()
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
                .presentationBackground(DS.bg)
        }
    }
}

#Preview {
    RootView()
}
