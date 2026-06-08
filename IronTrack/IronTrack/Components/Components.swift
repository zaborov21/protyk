import SwiftUI

// MARK: - Top bar (user icon left, notifications right)
struct TopBar: View {
    let title: String
    var subtitle: String? = nil
    var notificationCount: Int = 0
    var onProfile: () -> Void = {}
    var onNotifications: () -> Void = {}

    var body: some View {
        HStack(alignment: .center, spacing: DS.s3) {
            Button(action: onProfile) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 38))
                    .foregroundStyle(DS.inkSoft, DS.surface2)
                    .symbolRenderingMode(.palette)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 2) {
                if let subtitle {
                    Text(subtitle)
                        .font(.dsCaption)
                        .foregroundStyle(DS.inkMute)
                }
                Text(title)
                    .font(.dsHeadline)
                    .foregroundStyle(DS.ink)
            }

            Spacer()

            Button(action: onNotifications) {
                ZStack(alignment: .topTrailing) {
                    Circle()
                        .fill(DS.surface)
                        .frame(width: 44, height: 44)
                        .overlay(
                            Image(systemName: "bell.fill")
                                .font(.system(size: 17, weight: .medium))
                                .foregroundStyle(DS.ink)
                        )
                        .shadow(color: .black.opacity(0.06), radius: 8, y: 3)

                    if notificationCount > 0 {
                        Text("\(notificationCount)")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(minWidth: 18, minHeight: 18)
                            .background(Circle().fill(DS.coral))
                            .offset(x: 4, y: -4)
                    }
                }
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, DS.s5)
        .padding(.top, DS.s2)
        .padding(.bottom, DS.s3)
    }
}

// MARK: - Card containers
struct Card<Content: View>: View {
    var padding: CGFloat = DS.s5
    @ViewBuilder var content: Content
    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(DS.surface, in: RoundedRectangle(cornerRadius: DS.rCard, style: .continuous))
            .shadow(color: .black.opacity(0.05), radius: 12, y: 6)
    }
}

struct TintedCard<Content: View>: View {
    var tint: Color
    var padding: CGFloat = DS.s5
    @ViewBuilder var content: Content
    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(tint, in: RoundedRectangle(cornerRadius: DS.rCard, style: .continuous))
    }
}

// MARK: - Section header
struct SectionHeader: View {
    let title: String
    var action: String? = nil
    var onTap: () -> Void = {}
    var body: some View {
        HStack {
            Text(title)
                .font(.dsHeadline)
                .foregroundStyle(DS.ink)
            Spacer()
            if let action {
                Button(action: onTap) {
                    Text(action)
                        .font(.dsCallout)
                        .foregroundStyle(DS.coral)
                }
            }
        }
    }
}

// MARK: - Icon pill (quick action)
struct IconPill: View {
    let symbol: String
    let label: String
    var tint: Color = DS.coral
    var action: () -> Void = {}
    var body: some View {
        Button(action: action) {
            VStack(spacing: DS.s2) {
                Circle()
                    .fill(tint.opacity(0.16))
                    .frame(width: 52, height: 52)
                    .overlay(
                        Image(systemName: symbol)
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(tint)
                    )
                Text(label)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(DS.inkSoft)
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Progress ring
struct Ring: View {
    var progress: Double
    var tint: Color
    var lineWidth: CGFloat = 10
    var body: some View {
        ZStack {
            Circle()
                .stroke(tint.opacity(0.18), lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: min(max(progress, 0), 1))
                .stroke(tint, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
        }
    }
}

// MARK: - Macro bar
struct MacroBar: View {
    let label: String
    let value: Int
    let goal: Int
    let tint: Color
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(label).font(.system(size: 13, weight: .medium)).foregroundStyle(DS.inkSoft)
                Spacer()
                Text("\(value)/\(goal)g")
                    .font(.system(size: 13, weight: .semibold).monospacedDigit())
                    .foregroundStyle(DS.ink)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(tint.opacity(0.16))
                    Capsule().fill(tint)
                        .frame(width: geo.size.width * min(Double(value) / Double(max(goal, 1)), 1))
                }
            }
            .frame(height: 8)
        }
    }
}

// MARK: - Simple bar chart
struct WeeklyBars: View {
    let values: [Double]
    let labels: [String]
    var tint: Color = DS.coral
    var body: some View {
        let maxV = max(values.max() ?? 1, 1)
        HStack(alignment: .bottom, spacing: DS.s3) {
            ForEach(Array(values.enumerated()), id: \.offset) { i, v in
                VStack(spacing: 6) {
                    RoundedRectangle(cornerRadius: 6, style: .continuous)
                        .fill(i == values.count - 1 ? tint : tint.opacity(0.3))
                        .frame(height: max(8, CGFloat(v / maxV) * 90))
                    Text(labels[i])
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(DS.inkMute)
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}

// MARK: - Sparkline
struct Sparkline: View {
    let points: [Double]
    var tint: Color = DS.sky
    var body: some View {
        GeometryReader { geo in
            let maxV = points.max() ?? 1
            let minV = points.min() ?? 0
            let range = max(maxV - minV, 0.0001)
            Path { path in
                for (i, v) in points.enumerated() {
                    let x = geo.size.width * CGFloat(i) / CGFloat(max(points.count - 1, 1))
                    let y = geo.size.height * (1 - CGFloat((v - minV) / range))
                    if i == 0 { path.move(to: CGPoint(x: x, y: y)) }
                    else { path.addLine(to: CGPoint(x: x, y: y)) }
                }
            }
            .stroke(tint, style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))
        }
    }
}

// MARK: - Primary button
struct PrimaryButton: View {
    let title: String
    var symbol: String? = nil
    var tint: Color = DS.coral
    var action: () -> Void = {}
    var body: some View {
        Button(action: action) {
            HStack(spacing: DS.s2) {
                if let symbol { Image(systemName: symbol) }
                Text(title).font(.system(size: 16, weight: .semibold))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(tint, in: RoundedRectangle(cornerRadius: DS.rControl, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
