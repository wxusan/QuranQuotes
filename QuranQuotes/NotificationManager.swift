import UserNotifications
import Foundation

class NotificationManager: ObservableObject {
    @Published var isAuthorized = false
    @Published var notificationHour: Int {
        didSet {
            UserDefaults.standard.set(notificationHour, forKey: "notification_hour")
            if isEnabled { scheduleDailyNotification() }
        }
    }
    @Published var notificationMinute: Int {
        didSet {
            UserDefaults.standard.set(notificationMinute, forKey: "notification_minute")
            if isEnabled { scheduleDailyNotification() }
        }
    }
    @Published var isEnabled: Bool {
        didSet {
            UserDefaults.standard.set(isEnabled, forKey: "notification_enabled")
            if isEnabled {
                requestAuthorization()
            } else {
                cancelAll()
            }
        }
    }

    init() {
        self.notificationHour = UserDefaults.standard.object(forKey: "notification_hour") as? Int ?? 8
        self.notificationMinute = UserDefaults.standard.object(forKey: "notification_minute") as? Int ?? 0
        self.isEnabled = UserDefaults.standard.bool(forKey: "notification_enabled")
        checkAuthorization()
    }

    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { [weak self] granted, _ in
            DispatchQueue.main.async {
                self?.isAuthorized = granted
                if granted {
                    self?.scheduleDailyNotification()
                }
            }
        }
    }

    func scheduleDailyNotification() {
        cancelAll()

        let content = UNMutableNotificationContent()
        let quote = MockData.quotes.randomElement() ?? MockData.todaysQuote
        content.title = "Quran Quotes"
        content.body = quote.text + " — " + quote.reference
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = notificationHour
        dateComponents.minute = notificationMinute

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "daily_quote", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request)
    }

    func cancelAll() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }

    private func checkAuthorization() {
        UNUserNotificationCenter.current().getNotificationSettings { [weak self] settings in
            DispatchQueue.main.async {
                self?.isAuthorized = settings.authorizationStatus == .authorized
            }
        }
    }
}
