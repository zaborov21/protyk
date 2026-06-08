import SwiftUI

struct NotificationsView: View {
    private let items: [(String, String, String, Color, Bool)] = [
        ("flame.fill", "Streak saved!", "You logged 12 days in a row 🔥", DS.coral, true),
        ("trophy.fill", "New personal record", "Bench press 80 kg — nice work!", DS.butter, true),
        ("drop.fill", "Hydration reminder", "Time for a glass of water", DS.sky, false),
        ("figure.strengthtraining.traditional", "Workout scheduled", "Upper Body · Push at 6:00 PM", DS.lavender, false),
        ("chart.line.uptrend.xyaxis", "Weekly report ready", "You improved on 3 of 4 goals", DS.mint, false)
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: DS.s3) {
                ForEach(Array(items.enumerated()), id: \.offset) { _, item in
                    Card(padding: DS.s4) {
                        HStack(spacing: DS.s3) {
                            Circle().fill(item.3.opacity(0.16)).frame(width: 44, height: 44)
                                .overlay(Image(systemName: item.0).foregroundStyle(item.3))
                            VStack(alignment: .leading, spacing: 3) {
                                Text(item.1).font(.dsCallout).foregroundStyle(DS.ink)
                                Text(item.2).font(.dsCaption).foregroundStyle(DS.inkSoft)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            Spacer()
                            if item.4 {
                                Circle().fill(DS.coral).frame(width: 9, height: 9)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, DS.s5)
            .padding(.vertical, DS.s4)
        }
        .background(DS.bg)
        .navigationTitle("Notifications")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview { NavigationStack { NotificationsView() } }
