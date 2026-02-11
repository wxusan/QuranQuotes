import SwiftUI

struct SplashView: View {
    @State private var showMain = false
    @State private var scale: CGFloat = 0.7
    @State private var opacity: Double = 0

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if showMain {
                ContentView()
                    .transition(.opacity)
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "moon.stars.fill")
                        .font(.system(size: 64))
                        .scaleEffect(scale)
                        .opacity(opacity)

                    Text("Quran Quotes")
                        .font(.title)
                        .fontWeight(.semibold)
                        .opacity(opacity)
                }
                .foregroundStyle(.white)
                .onAppear {
                    withAnimation(.easeOut(duration: 1.0)) {
                        scale = 1.0
                        opacity = 1
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
                        withAnimation(.easeInOut(duration: 0.35)) {
                            showMain = true
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    SplashView()
        .environmentObject(QuoteStore())
        .environmentObject(AudioPlayerManager())
        .environmentObject(StreakManager())
        .environmentObject(NotificationManager())
}
