import SwiftUI
import ServiceManagement

struct SettingsView: View {
    @AppStorage("auto") private var auto = true
    @AppStorage("city") private var city = ""
    @AppStorage("country") private var country = ""
    @AppStorage("notify") private var notify = true
    @AppStorage("method") private var method = 5
    @State private var launchAtLogin = SMAppService.mainApp.status == .enabled
    let onDone: () -> Void

    private let methods: [(Int, String)] = [
        (5, "Egyptian General Authority"),
        (4, "Umm al-Qura, Makkah"),
        (3, "Muslim World League"),
        (2, "ISNA"),
        (1, "Karachi"),
        (13, "Diyanet, Turkey"),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Toggle("Detect location", isOn: $auto)
            if !auto {
                TextField("City", text: $city)
                TextField("Country", text: $country)
            }
            Picker("Method", selection: $method) {
                ForEach(methods, id: \.0) { Text($0.1).tag($0.0) }
            }
            Toggle("Notifications", isOn: $notify)
            Toggle("Launch at login", isOn: $launchAtLogin)
                .onChange(of: launchAtLogin) { _, enabled in
                    if enabled { try? SMAppService.mainApp.register() } else { try? SMAppService.mainApp.unregister() }
                }
            HStack {
                Spacer()
                Button("Done", action: onDone).keyboardShortcut(.defaultAction)
            }
        }
    }
}
