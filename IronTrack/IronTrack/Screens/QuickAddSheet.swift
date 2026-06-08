import SwiftUI

struct QuickAddSheet: View {
    @Environment(\.dismiss) private var dismiss

    private let actions: [(String, String, Color)] = [
        ("fork.knife", "Log food", DS.coral),
        ("barcode.viewfinder", "Scan barcode", DS.sky),
        ("sparkles", "AI logging", DS.lavender),
        ("camera.fill", "Photo meal", DS.rose),
        ("drop.fill", "Add water", DS.mint),
        ("figure.strengthtraining.traditional", "Start workout", DS.lavender),
        ("figure.run", "Cardio", DS.butter),
        ("scalemass.fill", "Log weight", DS.sky)
    ]

    var body: some View {
        VStack(spacing: DS.s4) {
            HStack {
                Text("Quick Add").font(.dsTitle).foregroundStyle(DS.ink)
                Spacer()
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(DS.inkSoft)
                        .frame(width: 34, height: 34)
                        .background(Circle().fill(DS.surface2))
                }
                .buttonStyle(.plain)
            }
            .padding(.top, DS.s4)

            LazyVGrid(columns: [GridItem(.flexible(), spacing: DS.s4), GridItem(.flexible())], spacing: DS.s4) {
                ForEach(actions, id: \.1) { action in
                    Button { dismiss() } label: {
                        VStack(spacing: DS.s3) {
                            Circle().fill(action.2.opacity(0.16)).frame(width: 56, height: 56)
                                .overlay(
                                    Image(systemName: action.0)
                                        .font(.system(size: 23, weight: .semibold))
                                        .foregroundStyle(action.2)
                                )
                            Text(action.1).font(.dsCallout).foregroundStyle(DS.ink)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, DS.s5)
                        .background(DS.surface, in: RoundedRectangle(cornerRadius: DS.rCard, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }
            Spacer()
        }
        .padding(.horizontal, DS.s5)
    }
}

#Preview { QuickAddSheet() }
