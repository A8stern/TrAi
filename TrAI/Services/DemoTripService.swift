import Foundation

struct DemoTripService {
    func generateTrip(from preferences: TripPreferences?) -> Trip {
        guard let preferences else {
            return TokyoDemoData.defaultTrip
        }

        let answer = preferences.answer

        if answer.travelStyle == .relaxed {
            return TokyoDemoData.relaxedTrip
        }

        if answer.interests.contains(.food), answer.interests.count <= 2 {
            return TokyoDemoData.foodFocusedTrip
        }

        if answer.interests.contains(.nightViews), answer.interests.count <= 2 {
            return TokyoDemoData.nightViewsTrip
        }

        return TokyoDemoData.classicTokyoTrip
    }
}
