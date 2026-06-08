import SwiftUI

struct SettingsView: View {
    @State private var showNotifications = false
    @State private var showProfile = false

    @State private var theme = 2 // 0 light, 1 dark, 2 system
    @State private var mascotEnabled = true
    @State private var healthConnected = false
    @State private var remindersOn = true
    private let themes = ["Light", "Dark", "System"]

    var body: some View {
        VStack(spacing: 0) {
            TopBar(
                title: "Settings",
                subtitle: "Account & app",
                notificationCount: 2,
                onProfile: { showProfile = true },
                onNotifications: { showNotifications = true }
            )

            ScrollAware {
                VStack(spacing: DS.s4) {
                    profileCard
                    appearanceCard
                    group("Tracking", [
                        ("heart.fill", "Apple Health", DS.coral),
                        ("bell.badge.fill", "Reminders", DS.butter),
                        ("target", "Goals", DS.mint)
                    ])
                    group("Privacy & Data", [
                        ("lock.shield.fill", "Privacy", DS.sky),
                        ("square.and.arrow.up", "Export my data", DS.lavender),
                        ("trash.fill", "Delete account", DS.bad)
                    ])
                    group("About", [
                        ("crown.fill", "IronTrack Pro", DS.butter),
                        ("questionmark.circle.fill", "Help & support", DS.sky),
                        ("info.circle.fill", "Version 1.0", DS.inkMute)
                    ])
                }
                .padding(.horizontal, DS.s5)
                .padding(.bottom, 130)
            }
        }
        .background(DS.bg)
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $showNotifications) { NotificationsView() }
        .navigationDestination(isPresented: $showProfile) { ProfileView() }
    }

    private var profileCard: some View {
        NavigationLink { ProfileView() } label: {
            Card {
                HStack(spacing: DS.s4) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 54))
                        .foregroundStyle(DS.inkSoft, DS.surface2)
                        .symbolRenderingMode(.palette)
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Sophia Bennett").font(.dsHeadline).foregroundStyle(DS.ink)
                        Text("sophia@irontrack.app").font(.dsCaption).foregroundStyle(DS.inkMute)
                        HStack(spacing: 4) {
                            Image(systemName: "crown.fill").font(.system(size: 10))
                            Text("Pro member").font(.system(size: 11, weight: .semibold))
                        }
                        .foregroundStyle(DS.butter)
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(Capsule().fill(DS.butterSoft))
                    }
                    Spacer()
                    Image(systemName: "chevron.right").foregroundStyle(DS.inkMute)
                }
            }
        }
        .buttonStyle(.plain)
    }

    private var appearanceCard: some View {
        Card {
            VStack(alignment: .leading, spacing: DS.s4) {
                Text("Appearance").font(.dsHeadline).foregroundStyle(DS.ink)
                HStack(spacing: 6) {
                    ForEach(0..<themes.count, id: \.self) { i in
                        Button {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) { theme = i }
                        } label: {
                            Text(themes[i])
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(theme == i ? .white : DS.inkSoft)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(
                                    RoundedRectangle(cornerRadius: DS.rControl, style: .continuous)
                                        .fill(theme == i ? DS.ink : DS.surface2)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                Divider()
                Toggle(isOn: $mascotEnabled) {
                    HStack(spacing: DS.s3) {
                        Text("🔥").font(.system(size: 22))
                        VStack(alignment: .leading, spacing: 1) {
                            Text("Fuego mascot").font(.dsCallout).foregroundStyle(DS.ink)
                            Text("Friendly companion").font(.dsCaption).foregroundStyle(DS.inkMute)
                        }
                    }
                }
                .tint(DS.coral)
                Divider()
                Toggle(isOn: $remindersOn) {
                    HStack(spacing: DS.s3) {
                        Image(systemName: "bell.badge.fill").font(.system(size: 18)).foregroundStyle(DS.butter)
                        Text("Daily reminders").font(.dsCallout).foregroundStyle(DS.ink)
                    }
                }
                .tint(DS.coral)
            }
        }
    }

    private func group(_ title: String, _ rows: [(String, String, Color)]) -> some View {
        VStack(alignment: .leading, spacing: DS.s3) {
            Text(title.uppercased())
                .font(.dsEyebrow).foregroundStyle(DS.inkMute)
                .padding(.leading, DS.s2)
            Card(padding: DS.s2) {
                VStack(spacing: 0) {
                    ForEach(Array(rows.enumerated()), id: \.offset) { idx, row in
                        HStack(spacing: DS.s3) {
                            Image(systemName: row.0)
                                .font(.system(size: 16))
                                .foregroundStyle(row.2)
                                .frame(width: 34, height: 34)
                                .background(row.2.opacity(0.14), in: RoundedRectangle(cornerRadius: 9, style: .continuous))
                            Text(row.1).font(.dsCallout).foregroundStyle(DS.ink)
                            Spacer()
                            Image(systemName: "chevron.right").font(.system(size: 13)).foregroundStyle(DS.inkMute)
                        }
                        .padding(.horizontal, DS.s3)
                        .padding(.vertical, DS.s3)
                        if idx < rows.count - 1 {
                            Divider().padding(.leading, 56)
                        }
                    }
                }
            }
        }
    }
}

#Preview { NavigationStack { SettingsView() }.environmentObject(TabBarVisibility()) }
