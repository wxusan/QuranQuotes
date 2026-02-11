import Foundation

struct Quote: Identifiable, Codable, Equatable {
    let id: String
    let text: String
    let arabicText: String
    let chapterName: String
    let chapterNumber: Int
    let verseNumber: Int
    let category: QuoteCategory

    var reference: String {
        "\(chapterName) (\(chapterNumber):\(verseNumber))"
    }
}
