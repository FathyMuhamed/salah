import SwiftUI

struct MenuLabel: View {
    let service: PrayerService

    private static let clock: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm"
        return formatter
    }()

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "moon.stars.fill")
            if let next = service.next {
                Text("\(next.prayer.rawValue) \(Self.clock.string(from: next.date)) · \(service.remaining) left")
            }
        }
    }
}
