import SwiftUI

struct ProfileView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: DS.s4) {
                VStack(spacing: DS.s3) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 88))
                        .foregroundStyle(DS.inkSoft, DS.surface2)
                        .symbolRenderingMode(.palette)
                    Text("Sophia Bennett").font(.dsTitle).foregroundStyle(DS.ink)
                    Text("Train Smart. Eat Right. Live Strong.")
                        .font(.dsCaption).foregroundStyle(DS.inkMute)
                }
                .padding(.top, DS.s4)

                HStack(spacing: DS.s4) {
                    statCard("12", "Day streak", DS.coral)
                    statCard("72.4", "kg", DS.sky)
                    statCard("14", "Workouts", DS.lavender)
                }

                Card {
                    VStack(alignment: .leading, spacing: DS.s3) {
                        Text("Goals").font(.dsHeadline).foregroundStyle(DS.ink)
                        infoRow("target", "Fitness goal", "Build muscle", DS.coral)
                        Divider()
                        infoRow("flame.fill", "Daily calories", "2,100 kcal", DS.butter)
                        Divider()
                        infoRow("scalemass.fill", "Goal weight", "70 kg", DS.mint)
                    }
                }

                Card {
                    VStack(alignment: .leading, spacing: DS.s3) {
                        Text("Personal info").font(.dsHeadline).foregroundStyle(DS.ink)
                        infoRow("calendar", "Age", "28", DS.sky)
                        Divider()
                        infoRow("ruler", "Height", "168 cm", DS.lavender)
                        Divider()
                        infoRow("bolt.fill", "Activity level", "Moderately active", DS.coral)
                    }
                }
            }
            .padding(.horizontal, DS.s5)
            .padding(.bottom, DS.s6)
        }
        .background(DS.bg)
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func statCard(_ value: String, _ label: String, _ tint: Color) -> some View {
        Card(padding: DS.s4) {
            VStack(spacing: 4) {
                Text(value).font(.dsNumberLG).foregroundStyle(tint)
                Text(label).font(.dsCaption).foregroundStyle(DS.inkMute)
            }
            .frame(maxWidth: .infinity)
        }
    }

    private func infoRow(_ symbol: String, _ label: String, _ value: String, _ tint: Color) -> some View {
        HStack(spacing: DS.s3) {
            Image(systemName: symbol).font(.system(size: 15)).foregroundStyle(tint)
                .frame(width: 30, height: 30)
                .background(tint.opacity(0.14), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            Text(label).font(.dsCallout).foregroundStyle(DS.inkSoft)
            Spacer()
            Text(value).font(.system(size: 15, weight: .semibold)).foregroundStyle(DS.ink)
        }
    }
}

#Preview { NavigationStack { ProfileView() } }
