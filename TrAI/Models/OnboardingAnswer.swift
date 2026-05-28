import Foundation

struct OnboardingAnswer: Equatable, Hashable {
    var destination: String
    var startDate: Date
    var endDate: Date
    var companions: Companion
    var interests: Set<Interest>
    var travelStyle: TravelStyle
    var specialWishes: String

    static let demo = OnboardingAnswer(
        destination: "Tokyo, Japan",
        startDate: Date(),
        endDate: Calendar.current.date(byAdding: .day, value: 3, to: Date()) ?? Date(),
        companions: .friends,
        interests: [.food, .culture, .nightViews],
        travelStyle: .balanced,
        specialWishes: "I want local food and beautiful photo spots."
    )
}

enum Companion: String, CaseIterable, Identifiable, Hashable {
    case solo = "Solo"
    case couple = "Couple"
    case friends = "Friends"
    case family = "Family"

    var id: String { rawValue }

    var systemImageName: String {
        switch self {
        case .solo:
            "person"
        case .couple:
            "person.2"
        case .friends:
            "person.3"
        case .family:
            "figure.2.and.child.holdinghands"
        }
    }
}

enum Interest: String, CaseIterable, Identifiable, Hashable {
    case food = "Food"
    case culture = "Culture"
    case shopping = "Shopping"
    case nature = "Nature"
    case nightViews = "Night views"

    var id: String { rawValue }

    var systemImageName: String {
        switch self {
        case .food:
            "fork.knife"
        case .culture:
            "building.columns"
        case .shopping:
            "bag"
        case .nature:
            "leaf"
        case .nightViews:
            "sparkles"
        }
    }
}

enum TravelStyle: String, CaseIterable, Identifiable, Hashable {
    case relaxed = "Relaxed"
    case balanced = "Balanced"
    case intensive = "Intensive"

    var id: String { rawValue }

    var description: String {
        switch self {
        case .relaxed:
            "Fewer stops, more time in each place."
        case .balanced:
            "A comfortable mix of highlights and hidden gems."
        case .intensive:
            "More places and a faster pace."
        }
    }
}
