import SwiftUI

struct DiscoverView: View {
    @EnvironmentObject var store: QuoteStore
    @EnvironmentObject var audioPlayer: AudioPlayerManager
    @State private var currentIndex = 0
    @State private var dragOffset = CGSize.zero
    @State private var selectedCategory: QuoteCategory?
    @State private var discoverQuotes: [Quote] = MockData.quotes.shuffled()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Category filter chips
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        FilterChip(title: "All", icon: "square.grid.2x2", isSelected: selectedCategory == nil) {
                            applyFilter(nil)
                        }
                        ForEach(QuoteCategory.allCases) { category in
                            FilterChip(title: category.rawValue, icon: category.icon, isSelected: selectedCategory == category) {
                                applyFilter(category)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }

                Spacer()

                if currentIndex < discoverQuotes.count {
                    ZStack {
                        // Next card behind
                        if currentIndex + 1 < discoverQuotes.count {
                            quoteCard(for: discoverQuotes[currentIndex + 1])
                                .scaleEffect(0.92)
                                .opacity(0.5)
                        }

                        // Current card — draggable
                        quoteCard(for: discoverQuotes[currentIndex])
                            .offset(dragOffset)
                            .rotationEffect(.degrees(Double(dragOffset.width / 25)))
                            .overlay(swipeIndicator)
                            .gesture(swipeGesture)
                    }
                    .padding(.horizontal)
                } else {
                    VStack(spacing: 16) {
                        ContentUnavailableView(
                            "All Caught Up",
                            systemImage: "checkmark.circle",
                            description: Text("You've seen all the quotes!")
                        )
                        Button("Start Over") {
                            withAnimation {
                                resetDeck()
                            }
                        }
                        .buttonStyle(.bordered)
                    }
                }

                Spacer()

                // Swipe hint
                if currentIndex < discoverQuotes.count {
                    HStack(spacing: 40) {
                        Label("Skip", systemImage: "arrow.left")
                            .font(.caption)
                            .foregroundStyle(.red.opacity(0.6))
                        Label("Like", systemImage: "arrow.right")
                            .font(.caption)
                            .foregroundStyle(.green.opacity(0.6))
                    }
                    .padding(.bottom, 8)
                }
            }
            .navigationTitle("Discover")
        }
    }

    // MARK: - Category Filter

    private func applyFilter(_ category: QuoteCategory?) {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        selectedCategory = category
        resetDeck()
    }

    private func resetDeck() {
        if let category = selectedCategory {
            discoverQuotes = MockData.quotes(for: category).shuffled()
        } else {
            discoverQuotes = MockData.quotes.shuffled()
        }
        currentIndex = 0
        dragOffset = .zero
    }

    // MARK: - Card View

    private func quoteCard(for quote: Quote) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            // Category badge
            Label(quote.category.rawValue, systemImage: quote.category.icon)
                .font(.caption2)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(quote.category.color.opacity(0.2))
                .foregroundStyle(quote.category.color)
                .clipShape(Capsule())

            // Arabic text
            Text(quote.arabicText)
                .font(.title2)
                .multilineTextAlignment(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .environment(\.layoutDirection, .rightToLeft)

            // English text
            Text(quote.text)
                .font(.body)
                .fontWeight(.medium)

            Spacer()

            HStack {
                Text(quote.reference)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Spacer()

                // Audio button
                Button {
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    audioPlayer.togglePlayback(for: quote)
                } label: {
                    let verseKey = "\(quote.chapterNumber):\(quote.verseNumber)"
                    Group {
                        if audioPlayer.isLoading && audioPlayer.currentVerseKey == verseKey {
                            ProgressView()
                        } else {
                            Image(systemName: audioPlayer.currentVerseKey == verseKey && audioPlayer.isPlaying
                                  ? "pause.circle.fill" : "play.circle.fill")
                        }
                    }
                    .font(.title3)
                    .foregroundStyle(.secondary)
                }

                // Bookmark button
                Button {
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    withAnimation(.spring(response: 0.3)) {
                        store.toggleBookmark(quote)
                    }
                } label: {
                    Image(systemName: store.isBookmarked(quote) ? "bookmark.fill" : "bookmark")
                        .font(.title3)
                        .foregroundStyle(store.isBookmarked(quote) ? .orange : .secondary)
                        .contentTransition(.symbolEffect(.replace))
                }
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, minHeight: 350, maxHeight: 400, alignment: .leading)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
    }

    // MARK: - Swipe Overlay

    @ViewBuilder
    private var swipeIndicator: some View {
        ZStack {
            if dragOffset.width > 0 {
                RoundedRectangle(cornerRadius: 24)
                    .stroke(.green.opacity(0.6), lineWidth: 3)
                    .overlay(
                        Image(systemName: "heart.fill")
                            .font(.system(size: 50))
                            .foregroundStyle(.green)
                            .opacity(min(Double(dragOffset.width) / 150, 1))
                    )
                    .opacity(min(Double(dragOffset.width) / 100, 1))
            }
            if dragOffset.width < 0 {
                RoundedRectangle(cornerRadius: 24)
                    .stroke(.red.opacity(0.6), lineWidth: 3)
                    .overlay(
                        Image(systemName: "xmark")
                            .font(.system(size: 50))
                            .foregroundStyle(.red)
                            .opacity(min(Double(-dragOffset.width) / 150, 1))
                    )
                    .opacity(min(Double(-dragOffset.width) / 100, 1))
            }
        }
    }

    // MARK: - Drag Gesture

    private var swipeGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                dragOffset = value.translation
            }
            .onEnded { _ in
                let threshold: CGFloat = 150

                if dragOffset.width > threshold {
                    UINotificationFeedbackGenerator().notificationOccurred(.success)
                    store.like(discoverQuotes[currentIndex])
                    dismissCard(to: .right)
                } else if dragOffset.width < -threshold {
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    dismissCard(to: .left)
                } else {
                    withAnimation(.spring(response: 0.3)) {
                        dragOffset = .zero
                    }
                }
            }
    }

    private enum SwipeDirection { case left, right }

    private func dismissCard(to direction: SwipeDirection) {
        let x: CGFloat = direction == .right ? 500 : -500
        withAnimation(.easeOut(duration: 0.3)) {
            dragOffset = CGSize(width: x, height: dragOffset.height)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            currentIndex += 1
            dragOffset = .zero
        }
    }
}

// MARK: - Filter Chip

struct FilterChip: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            Label(title, systemImage: icon)
                .font(.caption)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background {
                    if isSelected {
                        Capsule().fill(Color.primary.opacity(0.15))
                    } else {
                        Capsule().fill(.ultraThinMaterial)
                    }
                }
                .clipShape(Capsule())
                .overlay(
                    Capsule()
                        .stroke(Color.primary.opacity(isSelected ? 0.3 : 0), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    DiscoverView()
        .environmentObject(QuoteStore())
        .environmentObject(AudioPlayerManager())
}
