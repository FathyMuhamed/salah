import SwiftUI

struct PopoverView: View {
    let service: PrayerService
    @State private var showSettings = false
    @State private var shift = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(service.failed ? "Offline" : service.place).font(.headline)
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
                    Text("\(next.prayer.rawValue) in \(service.remaining)")
                        .font(.title3.weight(.semibold))
                }
                VStack(spacing: 2) {
                    ForEach(Prayer.allCases) { prayer in
                        let time = service.times[prayer]
                        PrayerRow(
                            prayer: prayer,
                            time: time,
                            isNext: service.next?.prayer == prayer,
                            isPast: time.map { $0 <= service.now } ?? false
                        )
                    }
                }
                VirtueCard(virtue: Virtue.pick(for: service.next?.prayer, shift: shift)) { shift += 1 }
            }
            Divider()
            Button("Quit") { NSApplication.shared.terminate(nil) }
                .buttonStyle(.plain)
                .foregroundStyle(.secondary)
        }
        .padding(14)
        .frame(width: 320)
    }
}
