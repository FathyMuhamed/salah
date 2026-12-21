import SwiftUI

struct PopoverView: View {
    let service: PrayerService
    @AppStorage("language") private var languageRaw = Language.systemDefault.rawValue
    @State private var showSettings = false
    @State private var shift = 0

    var body: some View {
        let language = Language(rawValue: languageRaw) ?? .english
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(service.failed ? language.offline : service.place).font(.headline)
                Spacer()
                Button { showSettings.toggle() } label: { Image(systemName: "gearshape") }
                    .buttonStyle(.plain)
                    .foregroundStyle(.secondary)
            }
            if showSettings {
                SettingsView {
                    showSettings = false
                    Task { await service.load() }
                }
            } else {
                if let next = service.next {
                    Text(language.countdown(next.prayer, minutes: service.remainingMinutes))
                        .font(.title3.weight(.semibold))
                }
                VStack(spacing: 2) {
                    ForEach(Prayer.allCases) { prayer in
                        let time = service.times[prayer]
                        PrayerRow(
                            prayer: prayer,
                            language: language,
                            time: time,
                            isNext: service.next?.prayer == prayer,
                            isPast: time.map { $0 <= service.now } ?? false
                        )
                    }
                }
                VirtueCard(virtue: Virtue.pick(for: service.next?.prayer, shift: shift), language: language) { shift += 1 }
            }
            Divider()
            Button(language.quit) { NSApplication.shared.terminate(nil) }
                .buttonStyle(.plain)
                .foregroundStyle(.secondary)
        }
        .padding(14)
        .frame(width: 320)
        .environment(\.layoutDirection, language.direction)
    }
}
