import SwiftUI

struct DashboardView: View {
    @State private var showNotifications = false
    @State private var showProfile = false

    var body: some View {
        VStack(spacing: 0) {
            TopBar(
                title: "Hello, Sophia",
                subtitle: "Saturday, 8 June",
                notificationCount: 2,
                onProfile: { showProfile = true },
                onNotifications: { showNotifications = true }
            )

            ScrollAware {
                VStack(spacing: DS.s4) {
                    coachHero
                    caloriesCard
                    waterStepsRow
                    todaysWorkout
                    quickActions
                    weeklySnapshot
                    recentActivity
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

    // MARK: Coach hero
    private var coachHero: some View {
        TintedCard(tint: DS.coralSoft) {
            HStack(spacing: DS.s4) {
                VStack(alignment: .leading, spacing: DS.s2) {
                    HStack(spacing: 6) {
                        Image(systemName: "flame.fill").foregroundStyle(DS.coral)
                        Text("12-day streak")
                            .font(.dsEyebrow)
                            .foregroundStyle(DS.coral)
                    }
                    Text("You're 320 kcal ahead of your goal. Keep the protein up today 💪")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(DS.ink)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("See plan →")
                        .font(.dsCallout)
                        .foregroundStyle(DS.coral)
                }
                Text("🔥")
                    .font(.system(size: 46))
            }
        }
    }

    // MARK: Calories
    private var caloriesCard: some View {
        Card {
            VStack(alignment: .leading, spacing: DS.s4) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Calories left").font(.dsCaption).foregroundStyle(DS.inkMute)
                        Text("1,540")
                            .font(.dsNumberXL)
                            .foregroundStyle(DS.ink)
                        Text("of 2,100 kcal").font(.dsCaption).foregroundStyle(DS.inkMute)
                    }
                    Spacer()
                    ZStack {
                        Ring(progress: 0.27, tint: DS.coral, lineWidth: 9)
                            .frame(width: 84, height: 84)
                        Ring(progress: 0.45, tint: DS.mint, lineWidth: 9)
                            .frame(width: 64, height: 64)
                        Ring(progress: 0.6, tint: DS.sky, lineWidth: 9)
                            .frame(width: 44, height: 44)
                    }
                }
                VStack(spacing: DS.s3) {
                    MacroBar(label: "Protein", value: 78, goal: 140, tint: DS.coral)
                    MacroBar(label: "Carbs", value: 120, goal: 210, tint: DS.mint)
                    MacroBar(label: "Fat", value: 38, goal: 70, tint: DS.sky)
                }
            }
        }
    }

    // MARK: Water + steps
    private var waterStepsRow: some View {
        HStack(spacing: DS.s4) {
            TintedCard(tint: DS.skySoft) {
                VStack(alignment: .leading, spacing: DS.s2) {
                    Image(systemName: "drop.fill").font(.system(size: 22)).foregroundStyle(DS.sky)
                    Text("1.4 / 2.5 L")
                        .font(.dsNumberLG).foregroundStyle(DS.ink)
                    Text("Water").font(.dsCaption).foregroundStyle(DS.inkSoft)
                }
            }
            TintedCard(tint: DS.mintSoft) {
                VStack(alignment: .leading, spacing: DS.s2) {
                    Image(systemName: "figure.walk").font(.system(size: 22)).foregroundStyle(DS.mint)
                    Text("8,420")
                        .font(.dsNumberLG).foregroundStyle(DS.ink)
                    Text("Steps").font(.dsCaption).foregroundStyle(DS.inkSoft)
                }
            }
        }
    }

    // MARK: Today's workout
    private var todaysWorkout: some View {
        TintedCard(tint: DS.lavenderSoft) {
            VStack(alignment: .leading, spacing: DS.s3) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Today's workout").font(.dsCaption).foregroundStyle(DS.inkSoft)
                        Text("Upper Body · Push").font(.dsHeadline).foregroundStyle(DS.ink)
                        Text("6 exercises · ~45 min").font(.dsCaption).foregroundStyle(DS.inkMute)
                    }
                    Spacer()
                    Image(systemName: "figure.strengthtraining.traditional")
                        .font(.system(size: 34))
                        .foregroundStyle(DS.lavender)
                }
                NavigationLink {
                    ActiveWorkoutView()
                } label: {
                    HStack(spacing: DS.s2) {
                        Image(systemName: "play.fill")
                        Text("Start workout").font(.system(size: 16, weight: .semibold))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(DS.lavender, in: RoundedRectangle(cornerRadius: DS.rControl, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: Quick actions
    private var quickActions: some View {
        Card(padding: DS.s4) {
            HStack(spacing: 0) {
                IconPill(symbol: "fork.knife", label: "Log food", tint: DS.coral)
                IconPill(symbol: "barcode.viewfinder", label: "Scan", tint: DS.sky)
                IconPill(symbol: "sparkles", label: "AI log", tint: DS.lavender)
                IconPill(symbol: "drop.fill", label: "Water", tint: DS.mint)
            }
        }
    }

    // MARK: Weekly snapshot
    private var weeklySnapshot: some View {
        Card {
            VStack(alignment: .leading, spacing: DS.s4) {
                SectionHeader(title: "This week")
                WeeklyBars(
                    values: [1850, 2100, 1700, 2050, 1950, 2200, 1540],
                    labels: ["M", "T", "W", "T", "F", "S", "S"],
                    tint: DS.coral
                )
                .frame(height: 110)
            }
        }
    }

    // MARK: Recent activity
    private var recentActivity: some View {
        Card {
            VStack(alignment: .leading, spacing: DS.s3) {
                SectionHeader(title: "Recent activity", action: "All")
                activityRow("dumbbell.fill", "Leg Day completed", "Yesterday · 52 min", DS.lavender)
                Divider()
                activityRow("fork.knife", "Lunch logged", "620 kcal · 12:40", DS.coral)
                Divider()
                activityRow("figure.run", "Morning run", "5.2 km · 28 min", DS.mint)
            }
        }
    }

    private func activityRow(_ symbol: String, _ title: String, _ subtitle: String, _ tint: Color) -> some View {
        HStack(spacing: DS.s3) {
            Circle().fill(tint.opacity(0.16)).frame(width: 40, height: 40)
                .overlay(Image(systemName: symbol).foregroundStyle(tint))
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.dsCallout).foregroundStyle(DS.ink)
                Text(subtitle).font(.dsCaption).foregroundStyle(DS.inkMute)
            }
            Spacer()
        }
    }
}

#Preview { NavigationStack { DashboardView() }.environmentObject(TabBarVisibility()) }
