import Combine
import Foundation

final class OnboardingViewModel: ObservableObject {
    enum Step: Int, CaseIterable, Identifiable {
        case destination
        case dates
        case companions
        case interests
        case style
        case wishes

        var id: Int { rawValue }

        var title: String {
            switch self {
            case .destination:
                "Where do you want to go?"
            case .dates:
                "When is your trip?"
            case .companions:
                "Who is travelling?"
            case .interests:
                "What are you interested in?"
            case .style:
                "Choose your travel style"
            case .wishes:
                "Any special wishes?"
            }
        }

        var subtitle: String {
            switch self {
            case .destination:
                "Tell TrAI the city you want to explore."
            case .dates:
                "Choose the dates for your trip."
            case .companions:
                "This helps adapt the pace and types of stops."
            case .interests:
                "Choose a few themes for the itinerary."
            case .style:
                "Decide how packed the route should feel."
            case .wishes:
                "Write any special wishes"
            }
        }
    }

    @Published var currentStep: Step = .destination
    @Published var destination = ""
    @Published var startDate = Date()
    @Published var endDate = Calendar.current.date(byAdding: .day, value: 3, to: Date()) ?? Date()
    @Published var selectedCompanion: Companion = .friends
    @Published var selectedInterests: Set<Interest> = [.food, .culture, .nightViews]
    @Published var selectedStyle: TravelStyle = .balanced
//    @Published var specialWishes = "I want local food and beautiful photo spots."
    @Published var specialWishes = ""

    var progressText: String {
        "\(currentStep.rawValue + 1) of \(Step.allCases.count)"
    }

    var progress: Double {
        Double(currentStep.rawValue + 1) / Double(Step.allCases.count)
    }

    var primaryButtonTitle: String {
        isLastStep ? "Create itinerary" : "Continue"
    }

    var canGoBack: Bool {
        currentStep != .destination
    }

    var isLastStep: Bool {
        currentStep == Step.allCases.last
    }

    var canContinue: Bool {
        switch currentStep {
        case .destination:
            !destination.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case .dates:
            startDate <= endDate
        case .companions:
            true
        case .interests:
            !selectedInterests.isEmpty
        case .style:
            true
        case .wishes:
            true
        }
    }

    var answer: OnboardingAnswer {
        OnboardingAnswer(
            destination: destination.trimmingCharacters(in: .whitespacesAndNewlines),
            startDate: startDate,
            endDate: endDate,
            companions: selectedCompanion,
            interests: selectedInterests,
            travelStyle: selectedStyle,
            specialWishes: specialWishes.trimmingCharacters(in: .whitespacesAndNewlines)
        )
    }

    func goBack() {
        guard let previousStep = Step(rawValue: currentStep.rawValue - 1) else { return }
        currentStep = previousStep
    }

    func goForward() {
        guard canContinue, let nextStep = Step(rawValue: currentStep.rawValue + 1) else { return }
        currentStep = nextStep
    }

    func toggleInterest(_ interest: Interest) {
        if selectedInterests.contains(interest) {
            selectedInterests.remove(interest)
        } else {
            selectedInterests.insert(interest)
        }
    }
}
