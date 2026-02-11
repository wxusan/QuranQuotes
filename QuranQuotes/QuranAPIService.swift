import Foundation

/// Network service for fetching Quran data from alquran.cloud API.
/// Currently used for audio URLs; ready for full verse fetching later.
class QuranAPIService {
    static let shared = QuranAPIService()
    private let baseURL = "https://api.alquran.cloud/v1"

    private init() {}

    /// Fetch a single verse with Arabic text and English translation.
    func fetchVerse(chapter: Int, verse: Int) async throws -> Quote? {
        let urlString = "\(baseURL)/ayah/\(chapter):\(verse)/editions/quran-uthmani,en.sahih"
        guard let url = URL(string: urlString) else { return nil }

        let (data, _) = try await URLSession.shared.data(from: url)
        guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let dataArray = json["data"] as? [[String: Any]],
              dataArray.count >= 2 else {
            return nil
        }

        let arabicData = dataArray[0]
        let englishData = dataArray[1]

        guard let arabicText = arabicData["text"] as? String,
              let englishText = englishData["text"] as? String,
              let surahInfo = arabicData["surah"] as? [String: Any],
              let chapterNumber = surahInfo["number"] as? Int,
              let chapterName = surahInfo["englishName"] as? String,
              let verseNumber = arabicData["numberInSurah"] as? Int else {
            return nil
        }

        return Quote(
            id: "\(chapterNumber):\(verseNumber)",
            text: englishText,
            arabicText: arabicText,
            chapterName: chapterName,
            chapterNumber: chapterNumber,
            verseNumber: verseNumber,
            category: .wisdom // Default category for API-fetched verses
        )
    }

    /// Fetch a random verse.
    func fetchRandomVerse() async throws -> Quote? {
        let totalVerses = 6236
        let randomNumber = Int.random(in: 1...totalVerses)
        let urlString = "\(baseURL)/ayah/\(randomNumber)/editions/quran-uthmani,en.sahih"
        guard let url = URL(string: urlString) else { return nil }

        let (data, _) = try await URLSession.shared.data(from: url)
        guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let dataArray = json["data"] as? [[String: Any]],
              dataArray.count >= 2 else {
            return nil
        }

        let arabicData = dataArray[0]
        let englishData = dataArray[1]

        guard let arabicText = arabicData["text"] as? String,
              let englishText = englishData["text"] as? String,
              let surahInfo = arabicData["surah"] as? [String: Any],
              let chapterNumber = surahInfo["number"] as? Int,
              let chapterName = surahInfo["englishName"] as? String,
              let verseNumber = arabicData["numberInSurah"] as? Int else {
            return nil
        }

        return Quote(
            id: "\(chapterNumber):\(verseNumber)",
            text: englishText,
            arabicText: arabicText,
            chapterName: chapterName,
            chapterNumber: chapterNumber,
            verseNumber: verseNumber,
            category: .wisdom
        )
    }
}
