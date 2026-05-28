import Combine
import SwiftUI

final class AppRouter: ObservableObject {
    @Published var path = NavigationPath()
    @Published var tripPreferences: TripPreferences?
    @Published var currentTrip: Trip?

    func startOnboarding() {
        path.append(AppRoute.onboarding)
    }

    func showGenerating(preferences: TripPreferences? = nil) {
        if let preferences {
            tripPreferences = preferences
        }
        path.append(AppRoute.generating)
    }

    func showTrip(_ trip: Trip? = nil) {
        if let trip {
            currentTrip = trip
        }
        path.append(AppRoute.trip)
    }

    func showChat() {
        path.append(AppRoute.chat)
    }

    func updateTrip(_ trip: Trip) {
        currentTrip = trip
    }

    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func reset() {
        path = NavigationPath()
        tripPreferences = nil
        currentTrip = nil
    }
}
