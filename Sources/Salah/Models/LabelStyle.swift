import Foundation

enum LabelStyle: String, CaseIterable, Identifiable {
    case full
    case compact
    case icon

    var id: String { rawValue }

    func title(_ language: Language) -> String {
        switch self {
        case .full: language.isArabic ? "كامل" : "Full"
        case .compact: language.isArabic ? "مختصر" : "Compact"
        case .icon: language.isArabic ? "أيقونة فقط" : "Icon only"
        }
    }
}
