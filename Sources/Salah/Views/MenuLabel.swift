import SwiftUI

struct MenuLabel: View {
    let service: PrayerService

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "moon.stars.fill")
            if let next = service.next {
                Text("\(next.prayer.rawValue) \(next.date.formatted(.dateTime.hour(.defaultDigits(amPM: .omitted)).minute())) · \(service.remaining) left")
            }
        }
    }
}
