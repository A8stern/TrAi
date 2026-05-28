import Foundation

struct TripPreferences: Equatable, Hashable {
    var answer: OnboardingAnswer
    var generatedAt: Date

    init(answer: OnboardingAnswer, generatedAt: Date = Date()) {
        self.answer = answer
        self.generatedAt = generatedAt
    }
}
