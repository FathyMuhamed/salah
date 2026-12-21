import Foundation

struct Virtue {
    let en: String
    let ar: String
    let source: String
    let sourceAr: String
    var prayer: Prayer? = nil

    func text(_ language: Language) -> String { language.isArabic ? ar : en }
    func sourceText(_ language: Language) -> String { language.isArabic ? sourceAr : source }

    static func pick(for prayer: Prayer?, shift: Int, day: Date = Date()) -> Virtue {
        let specific = all.filter { $0.prayer != nil && $0.prayer == prayer }
        let general = all.filter { $0.prayer == nil }
        let pool = specific + general
        let base = specific.isEmpty ? (Calendar.current.ordinality(of: .day, in: .year, for: day) ?? 0) : 0
        return pool[(base + shift) % pool.count]
    }

    static let all: [Virtue] = [
        Virtue(en: "Whoever prays Fajr is under the protection of Allah.", ar: "من صلى الصبح فهو في ذمة الله", source: "Sahih Muslim 657", sourceAr: "صحيح مسلم ٦٥٧", prayer: .fajr),
        Virtue(en: "The two rak'ahs of Fajr are better than the world and everything in it.", ar: "ركعتا الفجر خير من الدنيا وما فيها", source: "Sahih Muslim 725", sourceAr: "صحيح مسلم ٧٢٥", prayer: .fajr),
        Virtue(en: "Whoever prays the two cool prayers, Fajr and Asr, will enter Paradise.", ar: "من صلى البردين دخل الجنة", source: "Sahih al-Bukhari 574", sourceAr: "صحيح البخاري ٥٧٤", prayer: .asr),
        Virtue(en: "Whoever misses the Asr prayer, it is as if he has lost his family and his wealth.", ar: "الذي تفوته صلاة العصر كأنما وتر أهله وماله", source: "Sahih al-Bukhari 552", sourceAr: "صحيح البخاري ٥٥٢", prayer: .asr),
        Virtue(en: "Whoever prays Isha in congregation, it is as if he stood half the night in prayer. Whoever prays Fajr in congregation, it is as if he prayed the whole night.", ar: "من صلى العشاء في جماعة فكأنما قام نصف الليل، ومن صلى الصبح في جماعة فكأنما صلى الليل كله", source: "Sahih Muslim 656", sourceAr: "صحيح مسلم ٦٥٦", prayer: .isha),
        Virtue(en: "Whoever consistently prays four rak'ahs before Dhuhr and four after it, Allah will forbid the Fire from touching him.", ar: "من حافظ على أربع ركعات قبل الظهر وأربع بعدها حرمه الله على النار", source: "Sunan at-Tirmidhi 428", sourceAr: "سنن الترمذي ٤٢٨", prayer: .dhuhr),
        Virtue(en: "The Ummah will remain upon goodness as long as they do not delay Maghrib until the stars appear.", ar: "لا تزال أمتي بخير ما لم يؤخروا المغرب إلى أن تشتبك النجوم", source: "Sunan Abi Dawud 418", sourceAr: "سنن أبي داود ٤١٨", prayer: .maghrib),
        Virtue(en: "The first thing a servant will be held accountable for is his prayer. If it is sound, he has succeeded and prospered.", ar: "إن أول ما يحاسب به العبد بصلاته، فإن صلحت فقد أفلح وأنجح", source: "Sunan an-Nasa'i 465", sourceAr: "سنن النسائي ٤٦٥"),
        Virtue(en: "Prayer in congregation is twenty-seven times better than prayer performed alone.", ar: "صلاة الجماعة تفضل صلاة الفذ بسبع وعشرين درجة", source: "Sahih al-Bukhari 645", sourceAr: "صحيح البخاري ٦٤٥"),
        Virtue(en: "If there were a river at the door of one of you in which he bathed five times a day, would any dirt remain on him? Such are the five prayers: Allah erases sins through them.", ar: "أرأيتم لو أن نهرا بباب أحدكم يغتسل فيه كل يوم خمسا، ما تقول ذلك يبقي من درنه؟ قالوا: لا يبقي من درنه شيئا. قال: فذلك مثل الصلوات الخمس يمحو الله بها الخطايا", source: "Sahih al-Bukhari 528", sourceAr: "صحيح البخاري ٥٢٨"),
        Virtue(en: "The five daily prayers, one Friday prayer to the next, and one Ramadan to the next expiate what is between them, provided major sins are avoided.", ar: "الصلوات الخمس والجمعة إلى الجمعة ورمضان إلى رمضان مكفرات ما بينهن إذا اجتنب الكبائر", source: "Sahih Muslim 233", sourceAr: "صحيح مسلم ٢٣٣"),
        Virtue(en: "Any Muslim servant who prays twelve voluntary rak'ahs for Allah every day, beyond the obligatory prayers, Allah will build a house for him in Paradise.", ar: "ما من عبد مسلم يصلي لله كل يوم ثنتي عشرة ركعة تطوعا غير فريضة إلا بنى الله له بيتا في الجنة", source: "Sahih Muslim 728", sourceAr: "صحيح مسلم ٧٢٨"),
        Virtue(en: "The coolness of my eyes was placed in prayer.", ar: "وجعلت قرة عيني في الصلاة", source: "Sunan an-Nasa'i 3940", sourceAr: "سنن النسائي ٣٩٤٠"),
        Virtue(en: "Asked which deed is most beloved to Allah, the Prophet said: the prayer at its proper time.", ar: "الصلاة على وقتها", source: "Sahih al-Bukhari 527", sourceAr: "صحيح البخاري ٥٢٧"),
    ]
}
