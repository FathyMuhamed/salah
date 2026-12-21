import Foundation
import UserNotifications

final class Notifier: NSObject, UNUserNotificationCenterDelegate {
    static let shared = Notifier()

    func setup() {
        let center = UNUserNotificationCenter.current()
        center.delegate = self
        center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
            if granted && Notifier.testMode { Notifier.shared.sendTest() }
        }
    }

    static let testMode = CommandLine.arguments.contains("--test-notification")

    private func sendTest() {
        let content = UNMutableNotificationContent()
        content.title = "Asr \(Prayer.asr.arabic)"
        content.body = Virtue.pick(for: .asr, shift: 0).text(Language.stored)
        content.sound = .default
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: "test", content: content, trigger: trigger))
    }

    func schedule(times: [Prayer: Date], tomorrowFajr: Date?) {
        guard !Notifier.testMode else { return }
        let center = UNUserNotificationCenter.current()
        center.removeAllPendingNotificationRequests()
        guard UserDefaults.standard.object(forKey: "notify") as? Bool ?? true else { return }
        var upcoming = times.filter { $0.key.isObligatory }.map { ($0.key, $0.value) }
        if let tomorrowFajr { upcoming.append((.fajr, tomorrowFajr)) }
        let now = Date()
        let language = Language.stored
        for (prayer, date) in upcoming where date > now {
            let content = UNMutableNotificationContent()
            content.title = language.isArabic ? prayer.arabic : "\(prayer.rawValue) \(prayer.arabic)"
            content.body = Virtue.pick(for: prayer, shift: 0).text(language)
            content.sound = .default
            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: date.timeIntervalSince(now), repeats: false)
            center.add(UNNotificationRequest(identifier: "\(prayer.rawValue)-\(Int(date.timeIntervalSince1970))", content: content, trigger: trigger))
        }
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification) async -> UNNotificationPresentationOptions {
        [.banner, .sound]
    }
}
