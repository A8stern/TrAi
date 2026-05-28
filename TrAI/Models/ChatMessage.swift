import Foundation

struct ChatMessage: Identifiable, Hashable {
    let id: UUID
    var role: ChatRole
    var text: String
    var date: Date
    var appliedScenarioID: ChatScenarioID?
    var isTyping: Bool

    init(
        id: UUID = UUID(),
        role: ChatRole,
        text: String,
        date: Date = Date(),
        appliedScenarioID: ChatScenarioID? = nil,
        isTyping: Bool = false
    ) {
        self.id = id
        self.role = role
        self.text = text
        self.date = date
        self.appliedScenarioID = appliedScenarioID
        self.isTyping = isTyping
    }
}

enum ChatRole: String, CaseIterable, Identifiable, Hashable {
    case user
    case assistant

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .user:
            "You"
        case .assistant:
            "TrAI"
        }
    }
}

enum ChatScenarioID: String, CaseIterable, Identifiable, Hashable {
    case animeGaming
    case cheaper
    case moreFood
    case lessWalking
    case nightViews
    case generalUpdate

    var id: String { rawValue }

    var suggestedPrompt: String {
        switch self {
        case .animeGaming:
            "Make it more focused on anime and gaming."
        case .cheaper:
            "Make the trip cheaper."
        case .moreFood:
            "Add more food places."
        case .lessWalking:
            "I want less walking."
        case .nightViews:
            "Add more night views."
        case .generalUpdate:
            "Update the route to match my request."
        }
    }
}
