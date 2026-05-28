import Combine
import Foundation

final class WelcomeViewModel: ObservableObject {
    let title = "TrAI"
    let tagline = "Plan your trip in one conversation"
    let description = "Answer a few questions and get a personalized route with Apple Maps, place cards, budget hints, and chat-based changes."

    let highlights: [WelcomeHighlight] = [
        WelcomeHighlight(iconName: "map", title: "Apple Maps route", subtitle: "Pins and day-by-day paths"),
        WelcomeHighlight(iconName: "sparkles", title: "AI-style planning", subtitle: "A scripted local demo for the presentation"),
        WelcomeHighlight(iconName: "message", title: "Chat refinements", subtitle: "Change the route with natural language")
    ]
}

struct WelcomeHighlight: Identifiable, Hashable {
    let id = UUID()
    var iconName: String
    var title: String
    var subtitle: String
}
