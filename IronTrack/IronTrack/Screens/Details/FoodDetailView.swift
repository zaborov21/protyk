import SwiftUI

struct FoodDetailView: View {
    let name: String
    let calories: String
    @State private var servings: Double = 1
    @State private var cooked = true

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: DS.s4) {
                Card {
                    VStack(alignment: .leading, spacing: DS.s4) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(name).font(.dsTitle).foregroundStyle(DS.ink)
                                Text("per serving").font(.dsCaption).foregroundStyle(DS.inkMute)
                            }
                            Spacer()
                            Circle().fill(DS.coralSoft).frame(width: 56, height: 56)
                                .overlay(Image(systemName: "fork.knife").font(.system(size: 22)).foregroundStyle(DS.coral))
                        }
                        HStack(spacing: DS.s4) {
                            macro("Energy", calories, DS.coral)
                            macro("Protein", "32 g", DS.mint)
                            macro("Carbs", "44 g", DS.sky)
                            macro("Fat", "12 g", DS.butter)
                        }
                    }
                }

                Card {
                    VStack(alignment: .leading, spacing: DS.s4) {
                        Text("Servings").font(.dsHeadline).foregroundStyle(DS.ink)
                        HStack {
                            stepper("-") { if servings > 0.5 { servings -= 0.5 } }
                            Spacer()
                            Text(String(format: "%.1f", servings))
                                .font(.dsNumberLG).foregroundStyle(DS.ink)
                            Spacer()
                            stepper("+") { servings += 0.5 }
                        }
                        Divider()
                        Toggle(isOn: $cooked) {
                            VStack(alignment: .leading, spacing: 1) {
                                Text("Cooked weight").font(.dsCallout).foregroundStyle(DS.ink)
                                Text("Toggle dry ↔ cooked").font(.dsCaption).foregroundStyle(DS.inkMute)
                            }
                        }
                        .tint(DS.coral)
                    }
                }

                PrimaryButton(title: "Add to diary", symbol: "checkmark")
            }
            .padding(.horizontal, DS.s5)
            .padding(.vertical, DS.s4)
        }
        .background(DS.bg)
        .navigationTitle("Food detail")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func macro(_ label: String, _ value: String, _ tint: Color) -> some View {
        VStack(spacing: 4) {
            Text(value).font(.system(size: 15, weight: .bold, design: .rounded)).foregroundStyle(tint)
            Text(label).font(.system(size: 11)).foregroundStyle(DS.inkMute)
        }
        .frame(maxWidth: .infinity)
    }

    private func stepper(_ symbol: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: symbol == "+" ? "plus" : "minus")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(DS.coral)
                .frame(width: 48, height: 48)
                .background(DS.coralSoft, in: Circle())
        }
        .buttonStyle(.plain)
    }
}

#Preview { NavigationStack { FoodDetailView(name: "Chicken & rice", calories: "560 kcal") } }
