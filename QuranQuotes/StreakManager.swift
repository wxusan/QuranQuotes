import Foundation

class StreakManager: ObservableObject {
    @Published var currentStreak: Int = 0
    @Published var longestStreak: Int = 0

    private let lastOpenKey = "streak_last_open"
    private let currentStreakKey = "streak_current"
    private let longestStreakKey = "streak_longest"

    init() {
        currentStreak = UserDefaults.standard.integer(forKey: currentStreakKey)
        longestStreak = UserDefaults.standard.integer(forKey: longestStreakKey)
        recordOpen()
    }

    func recordOpen() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let lastOpenData = UserDefaults.standard.object(forKey: lastOpenKey) as? Date {
            let lastOpen = calendar.startOfDay(for: lastOpenData)
            let daysBetween = calendar.dateComponents([.day], from: lastOpen, to: today).day ?? 0

            if daysBetween == 0 {
                // Already opened today — no change
                return
            } else if daysBetween == 1 {
                // Consecutive day
                currentStreak += 1
            } else {
                // Streak broken
                currentStreak = 1
            }
        } else {
            // First ever open
            currentStreak = 1
        }

        if currentStreak > longestStreak {
            longestStreak = currentStreak
        }

        UserDefaults.standard.set(today, forKey: lastOpenKey)
        UserDefaults.standard.set(currentStreak, forKey: currentStreakKey)
        UserDefaults.standard.set(longestStreak, forKey: longestStreakKey)
    }
}
