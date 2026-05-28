import SwiftUI

struct TripGenerationView: View {
    @EnvironmentObject private var router: AppRouter
    @StateObject private var viewModel = LoadingViewModel()

    var body: some View {
        ZStack {
            background

            VStack(spacing: AirTheme.Spacing.xxl) {
                Spacer()

                VStack(spacing: AirTheme.Spacing.xl) {
                    generationOrb

                    VStack(spacing: 10) {
                        Text("Creating your Tokyo itinerary")
                            .font(.largeTitle.bold())
                            .multilineTextAlignment(.center)
                            .foregroundStyle(AirTheme.Colors.midnightInk)

                        Text(viewModel.currentStage)
                            .font(.headline)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.68))
                            .contentTransition(.opacity)
                            .animation(.easeInOut, value: viewModel.currentStage)
                    }
                }

                VStack(spacing: 16) {
                    ProgressView(value: viewModel.progress)
                        .tint(AirTheme.Colors.vividAzure)
                        .scaleEffect(x: 1, y: 1.8, anchor: .center)

                    stageList
                }
                .airCard(padding: AirTheme.Spacing.xl)

                Spacer()
            }
            .padding(AirTheme.Spacing.xxl)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .task {
            await startGeneration()
        }
    }

    private var background: some View {
        ZStack {
            AirTheme.pageBackground

            Circle()
                .fill(AirTheme.Colors.cloudCanvas.opacity(0.70))
                .frame(width: 280, height: 280)
                .blur(radius: 70)
                .offset(x: 140, y: -240)

            Circle()
                .fill(AirTheme.Colors.skyBlue.opacity(0.18))
                .frame(width: 320, height: 320)
                .blur(radius: 80)
                .offset(x: -150, y: 260)
        }
        .ignoresSafeArea()
    }

    private var generationOrb: some View {
        ZStack {
            Circle()
                .stroke(AirTheme.Colors.vaporGray, lineWidth: 18)
                .frame(width: 150, height: 150)

            Circle()
                .trim(from: 0, to: viewModel.progress)
                .stroke(
                    AirTheme.Colors.vividAzure,
                    style: StrokeStyle(lineWidth: 18, lineCap: .round)
                )
                .frame(width: 150, height: 150)
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.35), value: viewModel.progress)

            Image(systemName: viewModel.isFinished ? "checkmark" : "sparkles")
                .font(.system(size: 42, weight: .bold))
                .foregroundStyle(AirTheme.Colors.midnightInk)
                .contentTransition(.symbolEffect(.replace))
        }
    }

    private var stageList: some View {
        VStack(spacing: 12) {
            ForEach(Array(viewModel.stages.enumerated()), id: \.offset) { index, stage in
                HStack(spacing: 12) {
                    Image(systemName: index <= viewModel.currentStageIndex ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(index <= viewModel.currentStageIndex ? AirTheme.Colors.vividAzure : AirTheme.Colors.midnightInk.opacity(0.25))

                    Text(stage)
                        .font(.subheadline.weight(index == viewModel.currentStageIndex ? .semibold : .regular))
                        .foregroundStyle(index <= viewModel.currentStageIndex ? AirTheme.Colors.midnightInk : AirTheme.Colors.midnightInk.opacity(0.45))

                    Spacer(minLength: 0)
                }
            }
        }
    }

    private func startGeneration() async {
        guard let trip = await viewModel.generateTrip(from: router.tripPreferences) else { return }

        withAnimation(.snappy) {
            router.showTrip(trip)
        }
    }
}

#Preview {
    NavigationStack {
        TripGenerationView()
            .environmentObject(AppRouter())
    }
}
