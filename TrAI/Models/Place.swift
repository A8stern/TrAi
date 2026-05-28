import CoreLocation
import Foundation

struct Place: Identifiable, Hashable {
    let id: UUID
    var name: String
    var category: PlaceCategory
    var description: String
    var coordinate: CLLocationCoordinate2D
    var arrivalTime: String
    var duration: String
    var estimatedCost: String
    var systemImageName: String
    var tags: [String]
    var reasonToVisit: String
    var mapsSearchQuery: String

    init(
        id: UUID = UUID(),
        name: String,
        category: PlaceCategory,
        description: String,
        coordinate: CLLocationCoordinate2D,
        arrivalTime: String,
        duration: String,
        estimatedCost: String,
        systemImageName: String,
        tags: [String] = [],
        reasonToVisit: String,
        mapsSearchQuery: String
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.description = description
        self.coordinate = coordinate
        self.arrivalTime = arrivalTime
        self.duration = duration
        self.estimatedCost = estimatedCost
        self.systemImageName = systemImageName
        self.tags = tags
        self.reasonToVisit = reasonToVisit
        self.mapsSearchQuery = mapsSearchQuery
    }

    static func == (lhs: Place, rhs: Place) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

enum PlaceCategory: String, CaseIterable, Identifiable, Hashable {
    case landmark = "Landmark"
    case culture = "Culture"
    case food = "Food"
    case shopping = "Shopping"
    case anime = "Anime"
    case nature = "Nature"
    case nightView = "Night View"
    case experience = "Experience"

    var id: String { rawValue }

    var systemImageName: String {
        switch self {
        case .landmark:
            "mappin.and.ellipse"
        case .culture:
            "building.columns"
        case .food:
            "fork.knife"
        case .shopping:
            "bag"
        case .anime:
            "gamecontroller"
        case .nature:
            "leaf"
        case .nightView:
            "sparkles"
        case .experience:
            "figure.walk.motion"
        }
    }
}
