import SwiftUI

struct MainView: View {
    @EnvironmentObject var store: QuoteStore
    @EnvironmentObject var audioPlayer: AudioPlayerManager
    @EnvironmentObject var streak: StreakManager
    @State private var showSettings = false

    private var todaysQuote: Quote {
        MockData.todaysQuote
    }

    private var isPlayingThis: Bool {
        audioPlayer.currentVerseKey == "\(todaysQuote.chapterNumber):\(todaysQuote.verseNumber)"
            && audioPlayer.isPlaying
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Streak badge
                    HStack(spacing: 6) {
                        Image(systemName: "flame.fill")
                            .foregroundStyle(.orange)
                        Text("\(streak.currentStreak) day streak")
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.ultraThinMaterial)
                    .clipShape(Capsule())

                    // Today's Quote Card
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Label("Today's Quote", systemImage: "sparkles")
                                .font(.caption)
                                .textCase(.uppercase)
                                .foregroundStyle(.secondary)

                            Spacer()

                            // Category badge
                            Label(todaysQuote.category.rawValue, systemImage: todaysQuote.category.icon)
                                .font(.caption2)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(todaysQuote.category.color.opacity(0.2))
                                .foregroundStyle(todaysQuote.category.color)
                                .clipShape(Capsule())
                        }

                        // Arabic text
                        Text(todaysQuote.arabicText)
                            .font(.title)
                            .multilineTextAlignment(.trailing)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .environment(\.layoutDirection, .rightToLeft)

                        // English text
                        Text(todaysQuote.text)
                            .font(.title3)
                            .fontWeight(.medium)

                        HStack {
                            Text(todaysQuote.reference)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Spacer()

                            // Audio button
                            Button {
                                UIImpactFeedbackGenerator(style: .light).impactOccurred()
                                audioPlayer.togglePlayback(for: todaysQuote)
                            } label: {
                                Group {
                                    if audioPlayer.isLoading && audioPlayer.currentVerseKey == "\(todaysQuote.chapterNumber):\(todaysQuote.verseNumber)" {
                                        ProgressView()
                                    } else {
                                        Image(systemName: isPlayingThis ? "pause.circle.fill" : "play.circle.fill")
                                            .font(.title2)
                                    }
                                }
                                .foregroundStyle(.secondary)
                            }

                            // Bookmark button
                            Button {
                                UIImpactFeedbackGenerator(style: .light).impactOccurred()
                                withAnimation(.spring(response: 0.3)) {
                                    store.toggleBookmark(todaysQuote)
                                }
                            } label: {
                                Image(systemName: store.isBookmarked(todaysQuote) ? "bookmark.fill" : "bookmark")
                                    .font(.title2)
                                    .foregroundStyle(store.isBookmarked(todaysQuote) ? .orange : .secondary)
                                    .contentTransition(.symbolEffect(.replace))
                            }

                            // Like button
                            Button {
                                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                                withAnimation(.spring(response: 0.3)) {
                                    store.toggleLike(todaysQuote)
                                }
                            } label: {
                                Image(systemName: store.isLiked(todaysQuote) ? "heart.fill" : "heart")
                                    .font(.title2)
                                    .foregroundStyle(store.isLiked(todaysQuote) ? .red : .secondary)
                                    .contentTransition(.symbolEffect(.replace))
                            }
                        }
                    }
                    .padding(24)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding(.horizontal)
                }
                .padding(.top)
            }
            .navigationTitle("Quran Quotes")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape")
                    }
                }
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
        }
    }
}

#Preview {
    MainView()
        .environmentObject(QuoteStore())
        .environmentObject(AudioPlayerManager())
        .environmentObject(StreakManager())
}
