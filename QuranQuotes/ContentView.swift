import SwiftUI

enum AppTab {
    case discover, main, liked
}

struct ContentView: View {
    @State private var selectedTab: AppTab = .main

    private var mainTabIcon: String {
        selectedTab == .main ? "shuffle" : "house.fill"
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            DiscoverView()
                .tag(AppTab.discover)
                .tabItem {
                    Image(systemName: "safari")
                }

            MainView()
                .tag(AppTab.main)
                .tabItem {
                    Image(systemName: mainTabIcon)
                }

            LikedView()
                .tag(AppTab.liked)
                .tabItem {
                    Image(systemName: "heart")
                }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(QuoteStore())
        .environmentObject(AudioPlayerManager())
        .environmentObject(StreakManager())
        .environmentObject(NotificationManager())
}
