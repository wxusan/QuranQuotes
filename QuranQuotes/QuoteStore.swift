import Foundation

class QuoteStore: ObservableObject {
    @Published var likedQuotes: [Quote] = []
    @Published var bookmarkedQuotes: [Quote] = []

    private let likedKey = "liked_quotes"
    private let bookmarkedKey = "bookmarked_quotes"

    init() {
        loadLiked()
        loadBookmarked()
    }

    // MARK: - Likes

    func isLiked(_ quote: Quote) -> Bool {
        likedQuotes.contains(where: { $0.id == quote.id })
    }

    func toggleLike(_ quote: Quote) {
        if isLiked(quote) {
            unlike(quote)
        } else {
            like(quote)
        }
    }

    func like(_ quote: Quote) {
        guard !isLiked(quote) else { return }
        likedQuotes.insert(quote, at: 0)
        saveLiked()
    }

    func unlike(_ quote: Quote) {
        likedQuotes.removeAll { $0.id == quote.id }
        saveLiked()
    }

    // MARK: - Bookmarks

    func isBookmarked(_ quote: Quote) -> Bool {
        bookmarkedQuotes.contains(where: { $0.id == quote.id })
    }

    func toggleBookmark(_ quote: Quote) {
        if isBookmarked(quote) {
            removeBookmark(quote)
        } else {
            bookmark(quote)
        }
    }

    func bookmark(_ quote: Quote) {
        guard !isBookmarked(quote) else { return }
        bookmarkedQuotes.insert(quote, at: 0)
        saveBookmarked()
    }

    func removeBookmark(_ quote: Quote) {
        bookmarkedQuotes.removeAll { $0.id == quote.id }
        saveBookmarked()
    }

    // MARK: - Persistence

    private func saveLiked() {
        if let data = try? JSONEncoder().encode(likedQuotes) {
            UserDefaults.standard.set(data, forKey: likedKey)
        }
    }

    private func loadLiked() {
        if let data = UserDefaults.standard.data(forKey: likedKey),
           let quotes = try? JSONDecoder().decode([Quote].self, from: data) {
            likedQuotes = quotes
        }
    }

    private func saveBookmarked() {
        if let data = try? JSONEncoder().encode(bookmarkedQuotes) {
            UserDefaults.standard.set(data, forKey: bookmarkedKey)
        }
    }

    private func loadBookmarked() {
        if let data = UserDefaults.standard.data(forKey: bookmarkedKey),
           let quotes = try? JSONDecoder().decode([Quote].self, from: data) {
            bookmarkedQuotes = quotes
        }
    }
}
