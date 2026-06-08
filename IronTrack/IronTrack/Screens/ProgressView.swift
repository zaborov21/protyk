import SwiftUI

struct ProgressView: View {
    @State private var showNotifications = false
    @State private var showProfile = false
    @State private var range = 1
    private let ranges = ["1W", "1M", "3M", "6M", "1Y"]

    var body: some View {
        VStack(spacing: 0) {
            TopBar(
                title: "Progress",
                subtitle: "Your journey",
                notificationCount: 2,
                onProfile: { showProfile = true },
                onNotifications: { showNotifications = true }
            )

            ScrollAware {
                VStack(spacing: DS.s4) {
                    weightCard
                    rangePicker
                    statsGrid
                    strengthCard
                    photoCompare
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

    private var weightCard: some View {
        Card {
            VStack(alignment: .leading, spacing: DS.s4) {
                HStack(alignment: .firstTextBaseline) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Current weight").font(.dsCaption).foregroundStyle(DS.inkMute)
                        HStack(alignment: .firstTextBaseline, spacing: 6) {
                            Text("72.4").font(.dsNumberXL).foregroundStyle(DS.ink)
                            Text("kg").font(.dsHeadline).foregroundStyle(DS.inkSoft)
                        }
                    }
                    Spacer()
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.down.right").font(.system(size: 12, weight: .bold))
                        Text("1.8 kg").font(.system(size: 13, weight: .semibold))
                    }
                    .foregroundStyle(DS.mint)
                    .padding(.horizontal, 10).padding(.vertical, 6)
                    .background(Capsule().fill(DS.mintSoft))
                }
                Sparkline(points: [74.2, 73.9, 74.1, 73.4, 73.0, 72.8, 72.4], tint: DS.sky)
                    .frame(height: 70)
                NavigationLink { AddWeightView() } label: {
                    HStack(spacing: DS.s2) {
                        Image(systemName: "plus")
                        Text("Add weight").font(.system(size: 15, weight: .semibold))
                    }
                    .foregroundStyle(DS.sky)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(DS.skySoft, in: RoundedRectangle(cornerRadius: DS.rControl, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var rangePicker: some View {
        HStack(spacing: 6) {
            ForEach(0..<ranges.count, id: \.self) { i in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) { range = i }
                } label: {
                    Text(ranges[i])
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(range == i ? .white : DS.inkSoft)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: DS.rControl, style: .continuous)
                                .fill(range == i ? DS.ink : DS.surface)
                        )
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: DS.s4), GridItem(.flexible())], spacing: DS.s4) {
            statTile("Waist", "78 cm", "-2 cm", DS.coral, "figure")
            statTile("Body fat", "18.2%", "-1.1%", DS.mint, "percent")
            statTile("Workouts", "14", "this month", DS.lavender, "dumbbell.fill")
            statTile("Avg steps", "8.4k", "per day", DS.sky, "figure.walk")
        }
    }

    private func statTile(_ title: String, _ value: String, _ delta: String, _ tint: Color, _ symbol: String) -> some View {
        Card(padding: DS.s4) {
            VStack(alignment: .leading, spacing: DS.s2) {
                Image(systemName: symbol).font(.system(size: 18)).foregroundStyle(tint)
                Text(value).font(.dsNumberLG).foregroundStyle(DS.ink)
                Text(title).font(.dsCaption).foregroundStyle(DS.inkSoft)
                Text(delta).font(.system(size: 11, weight: .medium)).foregroundStyle(tint)
            }
        }
    }

    private var strengthCard: some View {
        Card {
            VStack(alignment: .leading, spacing: DS.s4) {
                SectionHeader(title: "Bench press 1RM")
                WeeklyBars(
                    values: [70, 72.5, 72.5, 75, 75, 77.5, 80],
                    labels: ["W1", "W2", "W3", "W4", "W5", "W6", "W7"],
                    tint: DS.lavender
                )
                .frame(height: 100)
            }
        }
    }

    private var photoCompare: some View {
        Card {
            VStack(alignment: .leading, spacing: DS.s3) {
                SectionHeader(title: "Photo compare", action: "Add")
                HStack(spacing: DS.s3) {
                    photoSlot("1 Mar", DS.coralSoft)
                    photoSlot("8 Jun", DS.mintSoft)
                }
            }
        }
    }

    private func photoSlot(_ label: String, _ tint: Color) -> some View {
        RoundedRectangle(cornerRadius: DS.rCardSmall, style: .continuous)
            .fill(tint)
            .frame(height: 150)
            .overlay(
                VStack(spacing: 6) {
                    Image(systemName: "photo").font(.system(size: 26)).foregroundStyle(DS.inkMute)
                    Text(label).font(.dsCaption).foregroundStyle(DS.inkSoft)
                }
            )
    }
}

#Preview { NavigationStack { ProgressView() }.environmentObject(TabBarVisibility()) }
