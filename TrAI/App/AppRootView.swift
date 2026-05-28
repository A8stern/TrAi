import SwiftUI

struct AppRootView: View {
    @StateObject private var router = AppRouter()

    var body: some View {
        NavigationStack(path: $router.path) {
            ContentView()
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .onboarding:
                        OnboardingView()
                    case .generating:
                        TripGenerationView()
                    case .trip:
                        TripView(trip: router.currentTrip ?? TokyoDemoData.defaultTrip)
                    case .chat:
                        ChatView()
                    }
                }
        }
        .environmentObject(router)
    }
}

private struct RoutePlaceholderView: View {
    @EnvironmentObject private var router: AppRouter
    let route: AppRoute

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: iconName)
                .font(.system(size: 44, weight: .semibold))
                .foregroundStyle(AirTheme.Colors.vividAzure)

            Text(title)
                .font(.largeTitle.bold())
                .foregroundStyle(AirTheme.Colors.midnightInk)

            Text("This screen will be implemented in the next stages.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.60))

            Button("Back") {
                router.goBack()
            }
            .buttonStyle(.borderedProminent)
            .tint(AirTheme.Colors.vividAzure)
        }
        .padding(28)
        .background(AirPageBackground())
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var title: String {
        switch route {
        case .onboarding:
            "Onboarding"
        case .generating:
            "Generating"
        case .trip:
            "Trip"
        case .chat:
            "Chat"
        }
    }

    private var iconName: String {
        switch route {
        case .onboarding:
            "list.bullet.clipboard"
        case .generating:
            "sparkles"
        case .trip:
            "map"
        case .chat:
            "message"
        }
    }
}

#Preview {
    AppRootView()
}
