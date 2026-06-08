import SwiftUI

struct NutritionView: View {
    @State private var showNotifications = false
    @State private var showProfile = false
    @State private var selectedDay = 3

    private let days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
    private let dates = ["3", "4", "5", "6", "7", "8", "9"]

    var body: some View {
        VStack(spacing: 0) {
            TopBar(
                title: "Nutrition",
                subtitle: "Today's diary",
                notificationCount: 2,
                onProfile: { showProfile = true },
                onNotifications: { showNotifications = true }
            )

            ScrollAware {
                VStack(spacing: DS.s4) {
                    weekStrip
                    summaryCard
                    mealSection("Breakfast", "sunrise.fill", DS.butter, [
                        ("Oatmeal & berries", "320 kcal", "1 bowl"),
                        ("Greek yogurt", "140 kcal", "150 g")
                    ])
                    mealSection("Lunch", "sun.max.fill", DS.coral, [
                        ("Chicken & rice", "560 kcal", "1 plate"),
                        ("Mixed salad", "90 kcal", "1 bowl")
                    ])
                    mealSection("Dinner", "moon.fill", DS.lavender, [])
                    grainCalculator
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

    private var weekStrip: some View {
        HStack(spacing: DS.s2) {
            ForEach(0..<days.count, id: \.self) { i in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) { selectedDay = i }
                } label: {
                    VStack(spacing: 6) {
                        Text(days[i]).font(.system(size: 11, weight: .medium))
                            .foregroundStyle(selectedDay == i ? .white : DS.inkMute)
                        Text(dates[i]).font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(selectedDay == i ? .white : DS.ink)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: DS.rControl, style: .continuous)
                            .fill(selectedDay == i ? DS.coral : DS.surface)
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var summaryCard: some View {
        Card {
            HStack(spacing: DS.s5) {
                ZStack {
                    Ring(progress: 0.62, tint: DS.coral, lineWidth: 10)
                        .frame(width: 78, height: 78)
                    VStack(spacing: 0) {
                        Text("1,310").font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundStyle(DS.ink)
                        Text("kcal").font(.system(size: 11)).foregroundStyle(DS.inkMute)
                    }
                }
                VStack(alignment: .leading, spacing: DS.s2) {
                    macroPill("Protein", "78 g", DS.coral)
                    macroPill("Carbs", "120 g", DS.mint)
                    macroPill("Fat", "38 g", DS.sky)
                }
                Spacer()
            }
        }
    }

    private func macroPill(_ label: String, _ value: String, _ tint: Color) -> some View {
        HStack(spacing: DS.s2) {
            Circle().fill(tint).frame(width: 8, height: 8)
            Text(label).font(.dsCaption).foregroundStyle(DS.inkSoft)
            Spacer()
            Text(value).font(.system(size: 13, weight: .semibold)).foregroundStyle(DS.ink)
        }
        .frame(width: 150)
    }

    private func mealSection(_ name: String, _ symbol: String, _ tint: Color,
                             _ items: [(String, String, String)]) -> some View {
        Card {
            VStack(alignment: .leading, spacing: DS.s3) {
                HStack {
                    Image(systemName: symbol).foregroundStyle(tint)
                    Text(name).font(.dsHeadline).foregroundStyle(DS.ink)
                    Spacer()
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 24)).foregroundStyle(tint)
                }
                if items.isEmpty {
                    Text("Nothing logged yet — tap + to add")
                        .font(.dsCaption).foregroundStyle(DS.inkMute)
                        .padding(.vertical, 6)
                } else {
                    ForEach(items, id: \.0) { item in
                        NavigationLink {
                            FoodDetailView(name: item.0, calories: item.1)
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(item.0).font(.dsCallout).foregroundStyle(DS.ink)
                                    Text(item.2).font(.dsCaption).foregroundStyle(DS.inkMute)
                                }
                                Spacer()
                                Text(item.1).font(.system(size: 14, weight: .semibold)).foregroundStyle(DS.inkSoft)
                                Image(systemName: "chevron.right").font(.system(size: 12)).foregroundStyle(DS.inkMute)
                            }
                            .padding(.vertical, 4)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private var grainCalculator: some View {
        NavigationLink {
            FoodDetailView(name: "Cooked rice", calories: "210 kcal")
        } label: {
            TintedCard(tint: DS.butterSoft) {
                HStack(spacing: DS.s3) {
                    Image(systemName: "scalemass.fill").font(.system(size: 26)).foregroundStyle(DS.butter)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Grain Calculator").font(.dsCallout).foregroundStyle(DS.ink)
                        Text("Convert dry ↔ cooked weight").font(.dsCaption).foregroundStyle(DS.inkSoft)
                    }
                    Spacer()
                    Image(systemName: "chevron.right").foregroundStyle(DS.inkMute)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview { NavigationStack { NutritionView() }.environmentObject(TabBarVisibility()) }
