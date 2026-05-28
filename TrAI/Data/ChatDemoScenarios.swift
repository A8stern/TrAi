import Foundation

enum ChatDemoScenarios {
    static let all: [ChatDemoScenario] = [
        ChatDemoScenario(
            id: .animeGaming,
            title: "Anime and gaming",
            userPrompt: "Make it more focused on anime and gaming.",
            keywords: ["anime", "gaming", "game", "manga", "akihabara", "arcade"],
            assistantResponse: "Done. I rebuilt your Tokyo itinerary around anime, gaming, manga stores, arcades, and pop-culture districts. Akihabara, Nakano Broadway, and Ikebukuro are now the main highlights.",
            changedSummary: "The map shifts from classic sightseeing to pop-culture districts, with Akihabara, Nakano Broadway, and Ikebukuro becoming the core route.",
            mapHighlights: ["Akihabara Deep Dive", "Nakano Broadway", "Ikebukuro Sunshine City", "Shibuya Sky finale"],
            targetVariant: .animeGaming
        ),
        ChatDemoScenario(
            id: .cheaper,
            title: "Cheaper route",
            userPrompt: "Make the trip cheaper.",
            keywords: ["cheap", "cheaper", "budget", "save", "less expensive", "free"],
            assistantResponse: "Sure. I reduced the estimated budget by replacing paid viewpoints with free temples, parks, markets, and walkable neighborhoods.",
            changedSummary: "The route removes expensive tickets and focuses on free landmarks, parks, temples, markets, and street-food areas.",
            mapHighlights: ["Meiji Shrine", "Yoyogi Park", "Senso-ji Temple", "Ameyoko Market"],
            targetVariant: .budgetFriendly
        ),
        ChatDemoScenario(
            id: .moreFood,
            title: "More food places",
            userPrompt: "Add more food places.",
            keywords: ["food", "ramen", "sushi", "market", "snacks", "dessert", "eat"],
            assistantResponse: "Great choice. I added more food-focused stops, including Tsukiji Outer Market, Nakamise Street, Tokyo Ramen Street, Harajuku sweets, and Omoide Yokocho.",
            changedSummary: "The itinerary becomes a food route with seafood breakfast, street snacks, ramen, dessert, and a local dinner alley.",
            mapHighlights: ["Tsukiji Outer Market", "Nakamise Street", "Tokyo Ramen Street", "Omoide Yokocho"],
            targetVariant: .foodFocused
        ),
        ChatDemoScenario(
            id: .lessWalking,
            title: "Less walking",
            userPrompt: "I want less walking.",
            keywords: ["less walking", "walk less", "relax", "relaxed", "tired", "slower", "easy"],
            assistantResponse: "No problem. I simplified the plan, grouped places by area, reduced the number of stops, and lowered the estimated walking time.",
            changedSummary: "The route is grouped by nearby neighborhoods, with fewer stops per day and shorter walking estimates.",
            mapHighlights: ["Shibuya and Harajuku cluster", "Asakusa easy pace", "Fewer daily stops", "Lower walking time"],
            targetVariant: .relaxed
        ),
        ChatDemoScenario(
            id: .nightViews,
            title: "Night views",
            userPrompt: "Add more night views.",
            keywords: ["night", "view", "views", "skyline", "sunset", "lights", "tower"],
            assistantResponse: "Updated. I shifted the itinerary toward sunset timing, observation decks, waterfront viewpoints, and neon city areas.",
            changedSummary: "The map now emphasizes skyline viewpoints, sunset timing, waterfront lights, and neon districts.",
            mapHighlights: ["Tokyo Tower", "Roppongi Hills", "Shibuya Sky", "Rainbow Bridge View"],
            targetVariant: .nightViews
        ),
        ChatDemoScenario(
            id: .generalUpdate,
            title: "General update",
            userPrompt: "Update the route to match my request.",
            keywords: [],
            assistantResponse: "I updated your Tokyo plan to better match your request while keeping the route realistic for a short demo.",
            changedSummary: "The route stays close to the balanced Tokyo demo while preserving a realistic presentation flow.",
            mapHighlights: ["Classic Tokyo", "Balanced timing", "Presentation-safe route"],
            targetVariant: .classicTokyo
        )
    ]

    static var suggestedPrompts: [String] {
        all
            .filter { $0.id != .generalUpdate }
            .map(\.userPrompt)
    }

    static func scenario(matching message: String) -> ChatDemoScenario {
        let normalizedMessage = message.lowercased()

        return all.first { scenario in
            scenario.keywords.contains { keyword in
                normalizedMessage.contains(keyword)
            }
        } ?? fallbackScenario
    }

    static func trip(for scenario: ChatDemoScenario) -> Trip {
        TokyoDemoData.allTripsByVariant[scenario.targetVariant] ?? TokyoDemoData.defaultTrip
    }

    static var fallbackScenario: ChatDemoScenario {
        all.first { $0.id == .generalUpdate } ?? ChatDemoScenario(
            id: .generalUpdate,
            title: "General update",
            userPrompt: "Update the route to match my request.",
            keywords: [],
            assistantResponse: "I updated your Tokyo plan to better match your request.",
            changedSummary: "The route stays close to the balanced Tokyo demo while preserving a realistic presentation flow.",
            mapHighlights: ["Classic Tokyo", "Balanced timing", "Presentation-safe route"],
            targetVariant: .classicTokyo
        )
    }
}
