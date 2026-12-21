import SwiftUI

@main
struct SalahApp: App {
    @State private var service = PrayerService()

    var body: some Scene {
        MenuBarExtra {
            PopoverView(service: service)
        } label: {
            MenuLabel(service: service)
        }
        .menuBarExtraStyle(.window)
    }
}
