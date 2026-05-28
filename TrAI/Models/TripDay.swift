import Foundation
import SwiftUI

struct TripDay: Identifiable, Hashable {
    let id: UUID
    var dayNumber: Int
    var title: String
    var shortDescription: String
    var places: [Place]
    var estimatedBudget: String
    var estimatedWalkingTime: String
    var routeColor: RouteColor

    init(
        id: UUID = UUID(),
        dayNumber: Int,
        title: String,
        shortDescription: String,
        places: [Place],
        estimatedBudget: String,
        estimatedWalkingTime: String,
        routeColor: RouteColor
    ) {
        self.id = id
        self.dayNumber = dayNumber
        self.title = title
        self.shortDescription = shortDescription
        self.places = places
        self.estimatedBudget = estimatedBudget
        self.estimatedWalkingTime = estimatedWalkingTime
        self.routeColor = routeColor
    }
}

enum RouteColor: String, CaseIterable, Identifiable, Hashable {
    case cyan
    case purple
    case blue
    case orange
    case pink

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .cyan:
            .cyan
        case .purple:
            .purple
        case .blue:
            .blue
        case .orange:
            .orange
        case .pink:
            .pink
        }
    }
}
