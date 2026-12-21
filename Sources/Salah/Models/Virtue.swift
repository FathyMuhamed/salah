import Foundation

struct Virtue {
    let text: String
    let source: String
    var prayer: Prayer? = nil

    static func pick(for prayer: Prayer?, shift: Int, day: Date = Date()) -> Virtue {
        let specific = all.filter { $0.prayer != nil && $0.prayer == prayer }
        let general = all.filter { $0.prayer == nil }
        let pool = specific + general
        let base = specific.isEmpty ? (Calendar.current.ordinality(of: .day, in: .year, for: day) ?? 0) : 0
        return pool[(base + shift) % pool.count]
    }

    static let all: [Virtue] = [
        Virtue(text: "Whoever prays Fajr is under the protection of Allah.", source: "Sahih Muslim 657", prayer: .fajr),
        Virtue(text: "The two rak'ahs of Fajr are better than the world and everything in it.", source: "Sahih Muslim 725", prayer: .fajr),
        Virtue(text: "Whoever prays the two cool prayers, Fajr and Asr, will enter Paradise.", source: "Sahih al-Bukhari 574", prayer: .asr),
        Virtue(text: "Whoever misses the Asr prayer, it is as if he has lost his family and his wealth.", source: "Sahih al-Bukhari 552", prayer: .asr),
        Virtue(text: "Whoever prays Isha in congregation, it is as if he stood half the night in prayer. Whoever prays Fajr in congregation, it is as if he prayed the whole night.", source: "Sahih Muslim 656", prayer: .isha),
        Virtue(text: "Whoever consistently prays four rak'ahs before Dhuhr and four after it, Allah will forbid the Fire from touching him.", source: "Sunan at-Tirmidhi", prayer: .dhuhr),
        Virtue(text: "The Ummah will remain upon goodness as long as they do not delay Maghrib until the stars appear.", source: "Sunan Abi Dawud", prayer: .maghrib),
        Virtue(text: "The first thing a servant will be held accountable for on the Day of Resurrection is the prayer.", source: "Sunan an-Nasa'i 465"),
        Virtue(text: "Prayer in congregation is twenty-seven times better than prayer performed alone.", source: "Sahih al-Bukhari 645"),
        Virtue(text: "If there were a river at the door of one of you in which he bathed five times a day, would any dirt remain on him? Such are the five prayers: Allah erases sins through them.", source: "Sahih al-Bukhari 528"),
        Virtue(text: "The five daily prayers, and from one Friday prayer to the next, expiate what is between them as long as major sins are avoided.", source: "Sahih Muslim 233"),
        Virtue(text: "Whoever prays twelve rak'ahs in a day and night, a house will be built for him in Paradise.", source: "Sahih Muslim 728"),
        Virtue(text: "The coolness of my eyes was placed in prayer.", source: "Sunan an-Nasa'i 3940"),
        Virtue(text: "The best of deeds is the prayer performed at its proper time.", source: "Sahih al-Bukhari 527"),
    ]
}
