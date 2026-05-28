import Foundation

struct DemoChatResult {
    var scenario: ChatDemoScenario
    var updatedTrip: Trip
    var assistantMessage: ChatMessage
}

struct DemoChatService {
    func refineTrip(currentTrip: Trip, userMessage: String) -> DemoChatResult {
        let scenario = ChatDemoScenarios.scenario(matching: userMessage)
        let updatedTrip = ChatDemoScenarios.trip(for: scenario)
        let assistantText = responseText(for: scenario, currentTrip: currentTrip, updatedTrip: updatedTrip)

        return DemoChatResult(
            scenario: scenario,
            updatedTrip: updatedTrip,
            assistantMessage: ChatMessage(
                role: .assistant,
                text: assistantText,
                appliedScenarioID: scenario.id
            )
        )
    }

    private func responseText(for scenario: ChatDemoScenario, currentTrip: Trip, updatedTrip: Trip) -> String {
        if currentTrip.variant == updatedTrip.variant, scenario.id != .generalUpdate {
            return "\(scenario.assistantResponse)\n\nChange summary: \(scenario.changedSummary)\n\nYour map is already using this route style, so I kept the current itinerary focused and presentation-ready."
        }

        return "\(scenario.assistantResponse)\n\nChange summary: \(scenario.changedSummary)\n\nUpdated route: \(updatedTrip.title). Total budget: \(updatedTrip.totalBudget)."
    }
}
