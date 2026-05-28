import Combine
import Foundation

@MainActor
final class LoadingViewModel: ObservableObject {
    @Published private(set) var currentStageIndex = 0
    @Published private(set) var isFinished = false

    let stages = [
        "Reading your preferences...",
        "Finding the best places in Tokyo...",
        "Building your route...",
        "Optimizing walking time...",
        "Preparing your itinerary..."
    ]

    private let stageDurations: [Duration] = [
        .seconds(4),
        .seconds(6),
        .seconds(6),
        .seconds(5),
        .seconds(3)
    ]

    private let tripService: DemoTripService
    private var hasStarted = false

    init(tripService: DemoTripService = DemoTripService()) {
        self.tripService = tripService
    }

    var currentStage: String {
        stages[min(currentStageIndex, stages.count - 1)]
    }

    var progress: Double {
        Double(currentStageIndex + 1) / Double(stages.count)
    }

    func generateTrip(from preferences: TripPreferences?) async -> Trip? {
        guard !hasStarted else { return nil }
        hasStarted = true

        for index in stages.indices {
            currentStageIndex = index

            do {
                try await Task.sleep(for: stageDurations[index])
            } catch {
                return nil
            }
        }

        let trip = tripService.generateTrip(from: preferences)
        isFinished = true

        do {
            try await Task.sleep(for: .seconds(1))
        } catch {
            return nil
        }

        return trip
    }
}
