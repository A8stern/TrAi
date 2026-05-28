import Foundation

struct Trip: Identifiable, Hashable {
    let id: UUID
    var destination: String
    var title: String
    var subtitle: String
    var days: [TripDay]
    var totalBudget: String
    var variant: TripVariant
    var generatedSummary: String

    init(
        id: UUID = UUID(),
        destination: String,
        title: String,
        subtitle: String,
        days: [TripDay],
        totalBudget: String,
        variant: TripVariant,
        generatedSummary: String
    ) {
        self.id = id
        self.destination = destination
        self.title = title
        self.subtitle = subtitle
        self.days = days
        self.totalBudget = totalBudget
        self.variant = variant
        self.generatedSummary = generatedSummary
    }
}

enum TripVariant: String, CaseIterable, Identifiable, Hashable {
    case classicTokyo
    case animeGaming
    case budgetFriendly
    case foodFocused
    case relaxed
    case nightViews

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .classicTokyo:
            "Classic Tokyo"
        case .animeGaming:
            "Anime & Gaming"
        case .budgetFriendly:
            "Budget Friendly"
        case .foodFocused:
            "Food Focused"
        case .relaxed:
            "Less Walking"
        case .nightViews:
            "Night Views"
        }
    }
}
