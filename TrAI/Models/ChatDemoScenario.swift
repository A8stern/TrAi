import Foundation

struct ChatDemoScenario: Identifiable, Hashable {
    let id: ChatScenarioID
    var title: String
    var userPrompt: String
    var keywords: [String]
    var assistantResponse: String
    var changedSummary: String
    var mapHighlights: [String]
    var targetVariant: TripVariant
}
