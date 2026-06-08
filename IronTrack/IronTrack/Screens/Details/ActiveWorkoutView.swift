import SwiftUI

struct ActiveWorkoutView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var elapsed = 1_530 // seconds
    @State private var currentSet = 2

    private let exercises = [
        ("Bench Press", "4 × 8", "60 kg"),
        ("Incline Dumbbell Press", "3 × 10", "22 kg"),
        ("Cable Fly", "3 × 12", "15 kg"),
        ("Shoulder Press", "4 × 8", "40 kg"),
        ("Triceps Pushdown", "3 × 15", "25 kg")
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: DS.s4) {
                TintedCard(tint: DS.lavenderSoft) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Upper Body · Push").font(.dsHeadline).foregroundStyle(DS.ink)
                            Text("In progress").font(.dsCaption).foregroundStyle(DS.lavender)
                        }
                        Spacer()
                        Text(timeString)
                            .font(.system(size: 30, weight: .bold, design: .rounded).monospacedDigit())
                            .foregroundStyle(DS.ink)
                    }
                }

                restTimer

                ForEach(Array(exercises.enumerated()), id: \.offset) { i, ex in
                    exerciseCard(index: i, ex.0, ex.1, ex.2)
                }

                PrimaryButton(title: "Finish workout", symbol: "checkmark", tint: DS.lavender) {
                    dismiss()
                }
            }
            .padding(.horizontal, DS.s5)
            .padding(.vertical, DS.s4)
        }
        .background(DS.bg)
        .navigationTitle("Workout")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var restTimer: some View {
        Card {
            HStack(spacing: DS.s4) {
                ZStack {
                    Ring(progress: 0.55, tint: DS.coral, lineWidth: 8).frame(width: 60, height: 60)
                    Text("0:42").font(.system(size: 15, weight: .bold, design: .rounded)).foregroundStyle(DS.ink)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text("Rest timer").font(.dsCallout).foregroundStyle(DS.ink)
                    Text("Next: Bench Press · Set 3").font(.dsCaption).foregroundStyle(DS.inkMute)
                }
                Spacer()
                Image(systemName: "forward.fill").font(.system(size: 20)).foregroundStyle(DS.coral)
            }
        }
    }

    private func exerciseCard(index: Int, _ name: String, _ scheme: String, _ weight: String) -> some View {
        Card {
            VStack(alignment: .leading, spacing: DS.s3) {
                HStack {
                    Text(name).font(.dsHeadline).foregroundStyle(DS.ink)
                    Spacer()
                    Text(scheme).font(.dsCaption).foregroundStyle(DS.inkMute)
                }
                HStack(spacing: DS.s2) {
                    ForEach(0..<4, id: \.self) { s in
                        let done = index == 0 && s < currentSet
                        Text("\(s + 1)")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(done ? .white : DS.inkSoft)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(done ? DS.lavender : DS.surface2)
                            )
                    }
                }
                Text("Last time: \(weight)").font(.dsCaption).foregroundStyle(DS.inkMute)
            }
        }
    }

    private var timeString: String {
        String(format: "%d:%02d", elapsed / 60, elapsed % 60)
    }
}

#Preview { NavigationStack { ActiveWorkoutView() } }
