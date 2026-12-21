import Foundation
import Observation

@MainActor @Observable
final class PrayerService {
    var times: [Prayer: Date] = [:]
    var tomorrowFajr: Date?
    var place = ""
    var now = Date()
    var failed = false

    @ObservationIgnored private var loadedAt: Date?
    @ObservationIgnored private var lastAttempt = Date.distantPast
    @ObservationIgnored private var loading = false
    @ObservationIgnored private var timer: Timer?

    init() {
        Notifier.shared.setup()
        Task { await load() }
        let timer = Timer(timeInterval: 30, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.tick() }
        }
        timer.tolerance = 10
        RunLoop.main.add(timer, forMode: .common)
        self.timer = timer
    }

    var next: (prayer: Prayer, date: Date)? {
        for prayer in Prayer.allCases where prayer.isObligatory {
            if let date = times[prayer], date > now { return (prayer, date) }
        }
        if let tomorrowFajr { return (.fajr, tomorrowFajr) }
        return nil
    }

    var remaining: String {
        guard let next else { return "" }
        let minutes = max(0, Int(next.date.timeIntervalSince(now) / 60) + 1)
        return minutes >= 60 ? "\(minutes / 60)h \(minutes % 60)m" : "\(minutes)m"
    }

    private func tick() {
        let current = Date()
        if Calendar.current.component(.minute, from: current) != Calendar.current.component(.minute, from: now) || current.timeIntervalSince(now) > 90 {
            now = current
        }
        let stale = loadedAt.map { !Calendar.current.isDate($0, inSameDayAs: now) } ?? true
        if stale && now.timeIntervalSince(lastAttempt) > 60 { Task { await load() } }
    }

    func load() async {
        guard !loading else { return }
        loading = true
        lastAttempt = Date()
        defer { loading = false }
        let defaults = UserDefaults.standard
        let method = defaults.object(forKey: "method") as? Int ?? 5
        do {
            var path = "timings"
            var items: [URLQueryItem]
            if defaults.object(forKey: "auto") as? Bool ?? true {
                let location = try await fetchLocation()
                place = location.city
                items = [.init(name: "latitude", value: String(location.latitude)), .init(name: "longitude", value: String(location.longitude))]
            } else {
                let city = defaults.string(forKey: "city") ?? ""
                let country = defaults.string(forKey: "country") ?? ""
                place = city
                path = "timingsByCity"
                items = [.init(name: "city", value: city), .init(name: "country", value: country)]
            }
            items.append(.init(name: "method", value: String(method)))
            let today = Date()
            let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: today) ?? today
            async let todayRequest = fetchDay(today, path: path, items: items)
            async let tomorrowRequest = fetchDay(tomorrow, path: path, items: items)
            let (todayTimes, tomorrowTimes) = try await (todayRequest, tomorrowRequest)
            times = todayTimes
            tomorrowFajr = tomorrowTimes[.fajr]
            loadedAt = today
            Notifier.shared.schedule(times: todayTimes, tomorrowFajr: tomorrowTimes[.fajr])
            now = Date()
            failed = false
        } catch {
            failed = true
        }
    }

    private struct Location: Decodable {
        let city: String
        let latitude: Double
        let longitude: Double
    }

    private struct Response: Decodable {
        struct Meta: Decodable { let timezone: String }
        struct Payload: Decodable {
            let timings: [String: String]
            let meta: Meta
        }
        let data: Payload
    }

    private func fetchLocation() async throws -> Location {
        let (data, _) = try await URLSession.shared.data(from: URL(string: "https://ipwho.is/")!)
        return try JSONDecoder().decode(Location.self, from: data)
    }

    private func fetchDay(_ day: Date, path: String, items: [URLQueryItem]) async throws -> [Prayer: Date] {
        let parts = Calendar.current.dateComponents([.year, .month, .day], from: day)
        let stamp = String(format: "%02d-%02d-%04d", parts.day!, parts.month!, parts.year!)
        var components = URLComponents(string: "https://api.aladhan.com/v1/\(path)/\(stamp)")!
        components.queryItems = items
        let (data, _) = try await URLSession.shared.data(from: components.url!)
        let response = try JSONDecoder().decode(Response.self, from: data)

        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: response.data.meta.timezone) ?? .current
        var result: [Prayer: Date] = [:]
        for prayer in Prayer.allCases {
            guard let raw = response.data.timings[prayer.rawValue] else { continue }
            let clock = raw.prefix(5).split(separator: ":").compactMap { Int($0) }
            guard clock.count == 2 else { continue }
            var target = parts
            target.hour = clock[0]
            target.minute = clock[1]
            target.timeZone = calendar.timeZone
            result[prayer] = calendar.date(from: target)
        }
        return result
    }
}
