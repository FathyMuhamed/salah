import SwiftUI

struct PrayerRow: View {
    let prayer: Prayer
    let language: Language
    let time: Date?
    let isNext: Bool
    let isPast: Bool

    var body: some View {
        HStack {
            Text(language.name(prayer)).fontWeight(isNext ? .semibold : .regular)
            if !language.isArabic {
                Text(prayer.arabic).foregroundStyle(.secondary)
            }
            Spacer()
            Text(time.map(language.time) ?? "–")
                .monospacedDigit()
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(isNext ? Color.accentColor.opacity(0.18) : .clear, in: RoundedRectangle(cornerRadius: 8))
        .opacity(isPast ? 0.45 : 1)
    }
}
