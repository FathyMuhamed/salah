import SwiftUI

enum Language: String, CaseIterable, Identifiable {
    case english = "en"
    case arabic = "ar"

    var id: String { rawValue }

    static var systemDefault: Language {
        Locale.preferredLanguages.first?.hasPrefix("ar") == true ? .arabic : .english
    }

    static var stored: Language {
        UserDefaults.standard.string(forKey: "language").flatMap(Language.init(rawValue:)) ?? systemDefault
    }

    var isArabic: Bool { self == .arabic }
    var locale: Locale { Locale(identifier: isArabic ? "ar_EG" : "en_US") }
    var direction: LayoutDirection { isArabic ? .rightToLeft : .leftToRight }
    var title: String { isArabic ? "العربية" : "English" }

    func name(_ prayer: Prayer) -> String { isArabic ? prayer.arabic : prayer.rawValue }

    func number(_ value: Int) -> String {
        let formatter = NumberFormatter()
        formatter.locale = locale
        return formatter.string(from: NSNumber(value: value)) ?? String(value)
    }

    func duration(minutes: Int) -> String {
        let hours = minutes / 60
        let rest = minutes % 60
        if isArabic {
            return hours > 0 ? "\(number(hours)) س \(number(rest)) د" : "\(number(rest)) د"
        }
        return hours > 0 ? "\(hours)h \(rest)m" : "\(rest)m"
    }

    func clock(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = locale
        formatter.dateFormat = "h:mm"
        return formatter.string(from: date)
    }

    func time(_ date: Date) -> String {
        date.formatted(.dateTime.hour().minute().locale(locale))
    }

    func label(_ prayer: Prayer, date: Date, minutes: Int, style: LabelStyle) -> String? {
        let tail = "\(clock(date)) · \(duration(minutes: minutes))"
        switch style {
        case .full: return "\(name(prayer)) \(tail)"
        case .compact: return tail
        case .icon: return nil
        }
    }

    func countdown(_ prayer: Prayer, minutes: Int) -> String {
        isArabic ? "\(name(prayer)) بعد \(duration(minutes: minutes))" : "\(prayer.rawValue) in \(duration(minutes: minutes))"
    }

    var offline: String { isArabic ? "غير متصل" : "Offline" }
    var quit: String { isArabic ? "خروج" : "Quit" }
    var done: String { isArabic ? "تم" : "Done" }
    var detectLocation: String { isArabic ? "تحديد الموقع تلقائيًا" : "Detect location" }
    var city: String { isArabic ? "المدينة" : "City" }
    var country: String { isArabic ? "الدولة" : "Country" }
    var method: String { isArabic ? "طريقة الحساب" : "Method" }
    var notifications: String { isArabic ? "التنبيهات" : "Notifications" }
    var launchAtLogin: String { isArabic ? "التشغيل عند الدخول" : "Launch at login" }
    var labelTitle: String { isArabic ? "الشريط العلوي" : "Label" }
    var languageTitle: String { isArabic ? "اللغة" : "Language" }
}
