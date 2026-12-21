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
        Virtue(en: "Whoever consistently prays four rak'ahs before Dhuhr and four after it, Allah will forbid the Fire from touching him.", ar: "من حافظ على أربع ركعات قبل الظهر وأربع بعدها حرمه الله على النار", source: "Sunan at-Tirmidhi", sourceAr: "سنن الترمذي", prayer: .dhuhr),
        Virtue(en: "The Ummah will remain upon goodness as long as they do not delay Maghrib until the stars appear.", ar: "لا تزال أمتي بخير ما لم يؤخروا المغرب إلى أن تشتبك النجوم", source: "Sunan Abi Dawud", sourceAr: "سنن أبي داود", prayer: .maghrib),
        Virtue(en: "The first thing a servant will be held accountable for on the Day of Resurrection is the prayer.", ar: "أول ما يحاسب به العبد يوم القيامة الصلاة", source: "Sunan an-Nasa'i 465", sourceAr: "سنن النسائي ٤٦٥"),
        Virtue(en: "Prayer in congregation is twenty-seven times better than prayer performed alone.", ar: "صلاة الجماعة تفضل صلاة الفذ بسبع وعشرين درجة", source: "Sahih al-Bukhari 645", sourceAr: "صحيح البخاري ٦٤٥"),
        Virtue(en: "If there were a river at the door of one of you in which he bathed five times a day, would any dirt remain on him? Such are the five prayers: Allah erases sins through them.", ar: "أرأيتم لو أن نهرا بباب أحدكم يغتسل فيه كل يوم خمسا، هل يبقى من درنه شيء؟ فذلك مثل الصلوات الخمس يمحو الله بهن الخطايا", source: "Sahih al-Bukhari 528", sourceAr: "صحيح البخاري ٥٢٨"),
        Virtue(en: "The five daily prayers, and from one Friday prayer to the next, expiate what is between them as long as major sins are avoided.", ar: "الصلوات الخمس، والجمعة إلى الجمعة، كفارات لما بينهن ما لم تغش الكبائر", source: "Sahih Muslim 233", sourceAr: "صحيح مسلم ٢٣٣"),
        Virtue(en: "Whoever prays twelve rak'ahs in a day and night, a house will be built for him in Paradise.", ar: "من صلى اثنتي عشرة ركعة في يوم وليلة بني له بهن بيت في الجنة", source: "Sahih Muslim 728", sourceAr: "صحيح مسلم ٧٢٨"),
        Virtue(en: "The coolness of my eyes was placed in prayer.", ar: "وجعلت قرة عيني في الصلاة", source: "Sunan an-Nasa'i 3940", sourceAr: "سنن النسائي ٣٩٤٠"),
        Virtue(en: "The best of deeds is the prayer performed at its proper time.", ar: "الصلاة على وقتها", source: "Sahih al-Bukhari 527", sourceAr: "صحيح البخاري ٥٢٧"),
    ]
}
