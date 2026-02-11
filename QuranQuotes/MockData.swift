import Foundation

struct MockData {
    static let quotes: [Quote] = [
        Quote(
            id: "94:6",
            text: "Indeed, with hardship comes ease.",
            arabicText: "فَإِنَّ مَعَ ٱلْعُسْرِ يُسْرًا",
            chapterName: "Ash-Sharh", chapterNumber: 94, verseNumber: 6,
            category: .hope
        ),
        Quote(
            id: "93:7",
            text: "And He found you lost and guided you.",
            arabicText: "وَوَجَدَكَ ضَآلًّا فَهَدَىٰ",
            chapterName: "Ad-Duha", chapterNumber: 93, verseNumber: 7,
            category: .faith
        ),
        Quote(
            id: "2:286",
            text: "Allah does not burden a soul beyond that it can bear.",
            arabicText: "لَا يُكَلِّفُ ٱللَّهُ نَفْسًا إِلَّا وُسْعَهَا",
            chapterName: "Al-Baqarah", chapterNumber: 2, verseNumber: 286,
            category: .patience
        ),
        Quote(
            id: "2:152",
            text: "So remember Me; I will remember you.",
            arabicText: "فَٱذْكُرُونِىٓ أَذْكُرْكُمْ",
            chapterName: "Al-Baqarah", chapterNumber: 2, verseNumber: 152,
            category: .remembrance
        ),
        Quote(
            id: "3:139",
            text: "Do not lose hope, nor be sad.",
            arabicText: "وَلَا تَهِنُوا۟ وَلَا تَحْزَنُوا۟",
            chapterName: "Ali 'Imran", chapterNumber: 3, verseNumber: 139,
            category: .hope
        ),
        Quote(
            id: "65:3",
            text: "And whoever relies upon Allah, then He is sufficient for him.",
            arabicText: "وَمَن يَتَوَكَّلْ عَلَى ٱللَّهِ فَهُوَ حَسْبُهُ",
            chapterName: "At-Talaq", chapterNumber: 65, verseNumber: 3,
            category: .faith
        ),
        Quote(
            id: "2:216",
            text: "Perhaps you hate a thing and it is good for you; and perhaps you love a thing and it is bad for you.",
            arabicText: "وَعَسَىٰٓ أَن تَكْرَهُوا۟ شَيْـًٔا وَهُوَ خَيْرٌ لَّكُمْ",
            chapterName: "Al-Baqarah", chapterNumber: 2, verseNumber: 216,
            category: .wisdom
        ),
        Quote(
            id: "13:28",
            text: "Verily, in the remembrance of Allah do hearts find rest.",
            arabicText: "أَلَا بِذِكْرِ ٱللَّهِ تَطْمَئِنُّ ٱلْقُلُوبُ",
            chapterName: "Ar-Ra'd", chapterNumber: 13, verseNumber: 28,
            category: .remembrance
        ),
        Quote(
            id: "40:60",
            text: "Call upon Me; I will respond to you.",
            arabicText: "ٱدْعُونِىٓ أَسْتَجِبْ لَكُمْ",
            chapterName: "Ghafir", chapterNumber: 40, verseNumber: 60,
            category: .faith
        ),
        Quote(
            id: "29:69",
            text: "And those who strive for Us, We will surely guide them to Our ways.",
            arabicText: "وَٱلَّذِينَ جَـٰهَدُوا۟ فِينَا لَنَهْدِيَنَّهُمْ سُبُلَنَا",
            chapterName: "Al-Ankabut", chapterNumber: 29, verseNumber: 69,
            category: .righteousness
        ),
        Quote(
            id: "2:45",
            text: "And seek help through patience and prayer.",
            arabicText: "وَٱسْتَعِينُوا۟ بِٱلصَّبْرِ وَٱلصَّلَوٰةِ",
            chapterName: "Al-Baqarah", chapterNumber: 2, verseNumber: 45,
            category: .patience
        ),
        Quote(
            id: "3:173",
            text: "Sufficient for us is Allah, and He is the best Disposer of affairs.",
            arabicText: "حَسْبُنَا ٱللَّهُ وَنِعْمَ ٱلْوَكِيلُ",
            chapterName: "Ali 'Imran", chapterNumber: 3, verseNumber: 173,
            category: .faith
        ),
        Quote(
            id: "8:30",
            text: "And they plan, and Allah plans. And Allah is the best of planners.",
            arabicText: "وَيَمْكُرُونَ وَيَمْكُرُ ٱللَّهُ وَٱللَّهُ خَيْرُ ٱلْمَـٰكِرِينَ",
            chapterName: "Al-Anfal", chapterNumber: 8, verseNumber: 30,
            category: .wisdom
        ),
        Quote(
            id: "39:53",
            text: "Do not despair of the mercy of Allah. Indeed, Allah forgives all sins.",
            arabicText: "لَا تَقْنَطُوا۟ مِن رَّحْمَةِ ٱللَّهِ إِنَّ ٱللَّهَ يَغْفِرُ ٱلذُّنُوبَ جَمِيعًا",
            chapterName: "Az-Zumar", chapterNumber: 39, verseNumber: 53,
            category: .mercy
        ),
        Quote(
            id: "55:13",
            text: "So which of the favors of your Lord would you deny?",
            arabicText: "فَبِأَىِّ ءَالَآءِ رَبِّكُمَا تُكَذِّبَانِ",
            chapterName: "Ar-Rahman", chapterNumber: 55, verseNumber: 13,
            category: .gratitude
        ),
        Quote(
            id: "2:186",
            text: "And when My servants ask you concerning Me, indeed I am near.",
            arabicText: "وَإِذَا سَأَلَكَ عِبَادِى عَنِّى فَإِنِّى قَرِيبٌ",
            chapterName: "Al-Baqarah", chapterNumber: 2, verseNumber: 186,
            category: .faith
        ),
        Quote(
            id: "49:13",
            text: "Indeed, the most noble of you in the sight of Allah is the most righteous of you.",
            arabicText: "إِنَّ أَكْرَمَكُمْ عِندَ ٱللَّهِ أَتْقَىٰكُمْ",
            chapterName: "Al-Hujurat", chapterNumber: 49, verseNumber: 13,
            category: .righteousness
        ),
        Quote(
            id: "16:97",
            text: "Whoever does righteousness, whether male or female, while being a believer, We will surely cause them to live a good life.",
            arabicText: "مَنْ عَمِلَ صَـٰلِحًا مِّن ذَكَرٍ أَوْ أُنثَىٰ وَهُوَ مُؤْمِنٌ فَلَنُحْيِيَنَّهُۥ حَيَوٰةً طَيِّبَةً",
            chapterName: "An-Nahl", chapterNumber: 16, verseNumber: 97,
            category: .righteousness
        ),
        Quote(
            id: "3:185",
            text: "Every soul will taste death, and you will only be given your full compensation on the Day of Resurrection.",
            arabicText: "كُلُّ نَفْسٍ ذَآئِقَةُ ٱلْمَوْتِ",
            chapterName: "Ali 'Imran", chapterNumber: 3, verseNumber: 185,
            category: .wisdom
        ),
        Quote(
            id: "23:116",
            text: "Did you think that We created you uselessly and that to Us you would not be returned?",
            arabicText: "أَفَحَسِبْتُمْ أَنَّمَا خَلَقْنَـٰكُمْ عَبَثًا وَأَنَّكُمْ إِلَيْنَا لَا تُرْجَعُونَ",
            chapterName: "Al-Mu'minun", chapterNumber: 23, verseNumber: 116,
            category: .wisdom
        ),
    ]

    static var todaysQuote: Quote {
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        return quotes[(dayOfYear - 1) % quotes.count]
    }

    static func quotes(for category: QuoteCategory) -> [Quote] {
        quotes.filter { $0.category == category }
    }
}
