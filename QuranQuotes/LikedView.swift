import SwiftUI

enum SavedTab: String, CaseIterable {
    case liked = "Liked"
    case bookmarked = "Bookmarked"
}

struct LikedView: View {
    @EnvironmentObject var store: QuoteStore
    @State private var selectedTab: SavedTab = .liked

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Segmented picker
                Picker("", selection: $selectedTab) {
                    ForEach(SavedTab.allCases, id: \.self) { tab in
                        Text(tab.rawValue).tag(tab)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.top, 8)

                // Content
                Group {
                    switch selectedTab {
                    case .liked:
                        likedList
                    case .bookmarked:
                        bookmarkedList
                    }
                }
            }
            .navigationTitle("Saved")
        }
    }

    @ViewBuilder
    private var likedList: some View {
        if store.likedQuotes.isEmpty {
            ContentUnavailableView(
                "No Liked Quotes",
                systemImage: "heart.slash",
                description: Text("Swipe right on quotes in Discover to like them.")
            )
        } else {
            List {
                ForEach(store.likedQuotes) { quote in
                    quoteRow(quote)
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                withAnimation {
                                    store.unlike(quote)
                                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                                }
                            } label: {
                                Label("Unlike", systemImage: "heart.slash")
                            }
                        }
                }
            }
        }
    }

    @ViewBuilder
    private var bookmarkedList: some View {
        if store.bookmarkedQuotes.isEmpty {
            ContentUnavailableView(
                "No Bookmarks",
                systemImage: "bookmark.slash",
                description: Text("Tap the bookmark icon on any quote to save it here.")
            )
        } else {
            List {
                ForEach(store.bookmarkedQuotes) { quote in
                    quoteRow(quote)
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                withAnimation {
                                    store.removeBookmark(quote)
                                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                                }
                            } label: {
                                Label("Remove", systemImage: "bookmark.slash")
                            }
                        }
                }
            }
        }
    }

    private func quoteRow(_ quote: Quote) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            // Category badge
            Label(quote.category.rawValue, systemImage: quote.category.icon)
                .font(.caption2)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(quote.category.color.opacity(0.15))
                .foregroundStyle(quote.category.color)
                .clipShape(Capsule())

            // Arabic
            Text(quote.arabicText)
                .font(.body)
                .multilineTextAlignment(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)

            // English
            Text(quote.text)
                .font(.subheadline)

            // Reference
            Text(quote.reference)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    LikedView()
        .environmentObject(QuoteStore())
}
