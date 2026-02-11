import SwiftUI

@main
struct QuranQuotesApp: App {
    @StateObject private var store = QuoteStore()
    @StateObject private var audioPlayer = AudioPlayerManager()
    @StateObject private var streak = StreakManager()
    @StateObject private var notifications = NotificationManager()
    @AppStorage("isDarkMode") private var isDarkMode = true

    var body: some Scene {
        WindowGroup {
            SplashView()
                .environmentObject(store)
                .environmentObject(audioPlayer)
                .environmentObject(streak)
                .environmentObject(notifications)
                .preferredColorScheme(isDarkMode ? .dark : .light)
                .tint(.orange)
        }
    }
}
