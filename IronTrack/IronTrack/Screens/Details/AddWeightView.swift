import SwiftUI
import UIKit

struct AddWeightView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var input = "72.4"

    private let keys = ["1","2","3","4","5","6","7","8","9",".","0","⌫"]

    var body: some View {
        VStack(spacing: DS.s5) {
            Spacer()
            VStack(spacing: 4) {
                Text("Today's weight").font(.dsCaption).foregroundStyle(DS.inkMute)
                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    Text(input).font(.system(size: 56, weight: .bold, design: .rounded)).foregroundStyle(DS.ink)
                    Text("kg").font(.dsTitle).foregroundStyle(DS.inkSoft)
                }
            }
            Spacer()

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: DS.s3), count: 3), spacing: DS.s3) {
                ForEach(keys, id: \.self) { key in
                    Button { tap(key) } label: {
                        Text(key)
                            .font(.system(size: 26, weight: .medium, design: .rounded))
                            .foregroundStyle(DS.ink)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(DS.surface, in: RoundedRectangle(cornerRadius: DS.rCardSmall, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }

            PrimaryButton(title: "Save", symbol: "checkmark", tint: DS.sky) { dismiss() }
        }
        .padding(.horizontal, DS.s5)
        .padding(.bottom, DS.s5)
        .background(DS.bg)
        .navigationTitle("Add weight")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func tap(_ key: String) {
        switch key {
        case "⌫": if !input.isEmpty { input.removeLast() }
        case ".": if !input.contains(".") { input.append(".") }
        default: input.append(key)
        }
        UISelectionFeedbackGenerator().selectionChanged()
    }
}

#Preview { NavigationStack { AddWeightView() } }
