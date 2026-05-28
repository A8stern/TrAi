import Combine
import Foundation

final class TripViewModel: ObservableObject {
    @Published private(set) var trip: Trip
    @Published var selectedDayIndex: Int
    @Published var selectedPlaceID: Place.ID?

    init(trip: Trip, selectedDayIndex: Int = 0) {
        self.trip = trip
        self.selectedDayIndex = min(max(selectedDayIndex, 0), max(trip.days.count - 1, 0))
        self.selectedPlaceID = trip.days.first?.places.first?.id
    }

    var selectedDay: TripDay {
        guard trip.days.indices.contains(selectedDayIndex) else {
            return trip.days[0]
        }

        return trip.days[selectedDayIndex]
    }

    var selectedPlace: Place? {
        selectedDay.places.first { $0.id == selectedPlaceID } ?? selectedDay.places.first
    }

    var totalStopsText: String {
        let count = selectedDay.places.count
        return "\(count) \(count == 1 ? "stop" : "stops")"
    }

    func selectDay(at index: Int) {
        guard trip.days.indices.contains(index) else { return }
        selectedDayIndex = index
        selectedPlaceID = trip.days[index].places.first?.id
    }

    func selectPlace(_ place: Place) {
        selectedPlaceID = place.id
    }

    func updateTrip(_ trip: Trip) {
        self.trip = trip
        selectedDayIndex = 0
        selectedPlaceID = trip.days.first?.places.first?.id
    }
}
