import Combine
import Foundation

@MainActor
final class ChatViewModel: ObservableObject {
    @Published var messages: [ChatMessage]
    @Published var inputText = ""
    @Published private(set) var isTyping = false
    @Published private(set) var lastAppliedScenario: ChatDemoScenario?

    let suggestedPrompts = ChatDemoScenarios.suggestedPrompts

    private let chatService: DemoChatService
    private let responseDelay: Duration = .seconds(5)

    init(chatService: DemoChatService = DemoChatService()) {
        self.chatService = chatService
        self.messages = [
            ChatMessage(
                role: .assistant,
                text: "Tell me how you want to change your Tokyo trip. For the demo, try one of the suggested prompts below."
            )
        ]
    }

    var canSend: Bool {
        !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isTyping
    }

    func sendCurrentMessage(currentTrip: Trip) async -> Trip? {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        inputText = ""
        return await send(message: text, currentTrip: currentTrip)
    }

    func sendSuggestedPrompt(_ prompt: String, currentTrip: Trip) async -> Trip? {
        await send(message: prompt, currentTrip: currentTrip)
    }

    private func send(message text: String, currentTrip: Trip) async -> Trip? {
        guard !text.isEmpty, !isTyping else { return nil }

        messages.append(ChatMessage(role: .user, text: text))

        let typingMessage = ChatMessage(role: .assistant, text: "Typing...", isTyping: true)
        messages.append(typingMessage)
        isTyping = true

        do {
            try await Task.sleep(for: responseDelay)
        } catch {
            isTyping = false
            messages.removeAll { $0.id == typingMessage.id }
            return nil
        }

        let result = chatService.refineTrip(currentTrip: currentTrip, userMessage: text)
        messages.removeAll { $0.id == typingMessage.id }
        messages.append(result.assistantMessage)
        lastAppliedScenario = result.scenario
        isTyping = false

        return result.updatedTrip
    }
}
