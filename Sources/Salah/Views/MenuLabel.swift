import SwiftUI

struct MenuLabel: View {
    let service: PrayerService
    @AppStorage("labelStyle") private var styleRaw = LabelStyle.full.rawValue
    @AppStorage("language") private var languageRaw = Language.systemDefault.rawValue

    var body: some View {
        let language = Language(rawValue: languageRaw) ?? .english
        HStack(spacing: 4) {
            Image(systemName: "moon.stars.fill")
            if let next = service.next,
               let text = language.label(next.prayer, date: next.date, minutes: service.remainingMinutes, style: LabelStyle(rawValue: styleRaw) ?? .full) {
                Text(text)
            }
        }
    }
}
