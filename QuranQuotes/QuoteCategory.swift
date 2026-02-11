import SwiftUI

enum QuoteCategory: String, Codable, CaseIterable, Identifiable {
    case patience = "Patience"
    case gratitude = "Gratitude"
    case mercy = "Mercy"
    case hope = "Hope"
    case faith = "Faith"
    case wisdom = "Wisdom"
    case remembrance = "Remembrance"
    case righteousness = "Righteousness"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .patience: "clock"
        case .gratitude: "hands.clap"
        case .mercy: "heart.circle"
        case .hope: "sunrise"
        case .faith: "sparkles"
        case .wisdom: "lightbulb"
        case .remembrance: "brain.head.profile"
        case .righteousness: "figure.walk"
        }
    }

    var color: Color {
        switch self {
        case .patience: .blue
        case .gratitude: .orange
        case .mercy: .pink
        case .hope: .yellow
        case .faith: .purple
        case .wisdom: .cyan
        case .remembrance: .mint
        case .righteousness: .green
        }
    }
}
