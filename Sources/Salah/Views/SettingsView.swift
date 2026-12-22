import SwiftUI
import ServiceManagement

struct SettingsView: View {
    @AppStorage("auto") private var auto = true
    @AppStorage("city") private var city = ""
    @AppStorage("country") private var country = ""
    @AppStorage("notify") private var notify = true
    @AppStorage("labelStyle") private var styleRaw = LabelStyle.full.rawValue
    @AppStorage("method") private var method = 5
    @AppStorage("language") private var languageRaw = Language.systemDefault.rawValue
    @State private var launchAtLogin = SMAppService.mainApp.status == .enabled
    let onDone: () -> Void

    private let methods: [(id: Int, en: String, ar: String)] = [
        (5, "Egyptian General Authority", "الهيئة المصرية العامة للمساحة"),
        (4, "Umm al-Qura, Makkah", "أم القرى، مكة المكرمة"),
        (3, "Muslim World League", "رابطة العالم الإسلامي"),
        (2, "ISNA", "أمريكا الشمالية (ISNA)"),
        (1, "Karachi", "كراتشي"),
        (13, "Diyanet, Turkey", "ديانت، تركيا"),
    ]

    var body: some View {
        let language = Language(rawValue: languageRaw) ?? .english
        VStack(alignment: .leading, spacing: 12) {
            Picker(language.languageTitle, selection: $languageRaw) {
                ForEach(Language.allCases) { Text($0.title).tag($0.rawValue) }
            }
            Picker(language.labelTitle, selection: $styleRaw) {
                ForEach(LabelStyle.allCases) { Text($0.title(language)).tag($0.rawValue) }
            }
            Toggle(language.detectLocation, isOn: $auto)
            if !auto {
                TextField(language.city, text: $city)
                TextField(language.country, text: $country)
            }
            Picker(language.method, selection: $method) {
                ForEach(methods, id: \.id) { Text(language.isArabic ? $0.ar : $0.en).tag($0.id) }
            }
            Toggle(language.notifications, isOn: $notify)
            Toggle(language.launchAtLogin, isOn: $launchAtLogin)
                .onChange(of: launchAtLogin) { _, enabled in
                    if enabled { try? SMAppService.mainApp.register() } else { try? SMAppService.mainApp.unregister() }
                }
            HStack {
                Spacer()
                Button(language.done, action: onDone).keyboardShortcut(.defaultAction)
            }
        }
    }
}
