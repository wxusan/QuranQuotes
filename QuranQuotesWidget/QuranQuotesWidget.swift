import WidgetKit
import SwiftUI

struct QuoteEntry: TimelineEntry {
    let date: Date
    let quote: WidgetQuote
}

struct WidgetQuote {
    let arabicText: String
    let text: String
    let reference: String
}

struct QuoteProvider: TimelineProvider {
    // Hardcoded widget quotes (shared from MockData concept)
    private let quotes: [WidgetQuote] = [
        WidgetQuote(arabicText: "فَإِنَّ مَعَ ٱلْعُسْرِ يُسْرًا", text: "Indeed, with hardship comes ease.", reference: "Ash-Sharh (94:6)"),
        WidgetQuote(arabicText: "فَٱذْكُرُونِىٓ أَذْكُرْكُمْ", text: "So remember Me; I will remember you.", reference: "Al-Baqarah (2:152)"),
        WidgetQuote(arabicText: "وَلَا تَهِنُوا۟ وَلَا تَحْزَنُوا۟", text: "Do not lose hope, nor be sad.", reference: "Ali 'Imran (3:139)"),
        WidgetQuote(arabicText: "ٱدْعُونِىٓ أَسْتَجِبْ لَكُمْ", text: "Call upon Me; I will respond to you.", reference: "Ghafir (40:60)"),
        WidgetQuote(arabicText: "أَلَا بِذِكْرِ ٱللَّهِ تَطْمَئِنُّ ٱلْقُلُوبُ", text: "Verily, in the remembrance of Allah do hearts find rest.", reference: "Ar-Ra'd (13:28)"),
    ]

    func placeholder(in context: Context) -> QuoteEntry {
        QuoteEntry(date: Date(), quote: quotes[0])
    }

    func getSnapshot(in context: Context, completion: @escaping (QuoteEntry) -> Void) {
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        let quote = quotes[(dayOfYear - 1) % quotes.count]
        completion(QuoteEntry(date: Date(), quote: quote))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<QuoteEntry>) -> Void) {
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        let quote = quotes[(dayOfYear - 1) % quotes.count]
        let entry = QuoteEntry(date: Date(), quote: quote)

        // Refresh at midnight
        let midnight = Calendar.current.startOfDay(for: Date().addingTimeInterval(86400))
        let timeline = Timeline(entries: [entry], policy: .after(midnight))
        completion(timeline)
    }
}

struct QuranQuotesWidgetEntryView: View {
    var entry: QuoteEntry
    @Environment(\.widgetFamily) var family

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Arabic text
            Text(entry.quote.arabicText)
                .font(family == .systemSmall ? .caption : .body)
                .multilineTextAlignment(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .minimumScaleFactor(0.7)

            // English text
            Text(entry.quote.text)
                .font(family == .systemSmall ? .caption2 : .subheadline)
                .fontWeight(.medium)
                .minimumScaleFactor(0.7)

            Spacer(minLength: 0)

            // Reference
            Text(entry.quote.reference)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
        .containerBackground(.ultraThinMaterial, for: .widget)
    }
}

struct QuranQuotesWidget: Widget {
    let kind: String = "QuranQuotesWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: QuoteProvider()) { entry in
            QuranQuotesWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Quran Quote")
        .description("Shows today's Quran quote.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

#Preview(as: .systemMedium) {
    QuranQuotesWidget()
} timeline: {
    QuoteEntry(date: Date(), quote: WidgetQuote(
        arabicText: "فَإِنَّ مَعَ ٱلْعُسْرِ يُسْرًا",
        text: "Indeed, with hardship comes ease.",
        reference: "Ash-Sharh (94:6)"
    ))
}
