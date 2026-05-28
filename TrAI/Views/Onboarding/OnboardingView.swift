import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var router: AppRouter
    @StateObject private var viewModel = OnboardingViewModel()

    var body: some View {
        ZStack {
            background

            VStack(spacing: 0) {
                header

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 26) {
                        titleBlock
                        stepContent
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 26)
                    .padding(.bottom, 28)
                }

                footer
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
    }

    private var background: some View {
        AirPageBackground()
    }

    private var header: some View {
        VStack(spacing: 14) {
            HStack {
                Button {
                    if viewModel.canGoBack {
                        withAnimation(.snappy) {
                            viewModel.goBack()
                        }
                    } else {
                        router.goBack()
                    }
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.headline)
                        .frame(width: 42, height: 42)
                        .foregroundStyle(AirTheme.Colors.midnightInk)
                        .background(AirTheme.Colors.cloudCanvas, in: Circle())
                        .overlay(Circle().stroke(AirTheme.Colors.border, lineWidth: 1))
                }
                .buttonStyle(.plain)

                Spacer()

                Text(viewModel.progressText)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.68))
            }

            ProgressView(value: viewModel.progress)
                .tint(AirTheme.Colors.vividAzure)
                .scaleEffect(x: 1, y: 1.6, anchor: .center)
        }
        .padding(.horizontal, 24)
        .padding(.top, 18)
        .padding(.bottom, 8)
    }

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(viewModel.currentStep.title)
                .font(.largeTitle.bold())
                .foregroundStyle(AirTheme.Colors.midnightInk)
                .fixedSize(horizontal: false, vertical: true)

            Text(viewModel.currentStep.subtitle)
                .font(.body)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.66))
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    @ViewBuilder
    private var stepContent: some View {
        switch viewModel.currentStep {
        case .destination:
            destinationStep
        case .dates:
            datesStep
        case .companions:
            companionsStep
        case .interests:
            interestsStep
        case .style:
            styleStep
        case .wishes:
            wishesStep
        }
    }

    private var destinationStep: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Destination")
                .font(.headline)
                .foregroundStyle(AirTheme.Colors.midnightInk)

            TextField("", text: $viewModel.destination)
                .textInputAutocapitalization(.words)
                .autocorrectionDisabled()
                .padding(18)
                .font(.headline)
                .foregroundStyle(AirTheme.Colors.midnightInk)
                .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.input, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: AirTheme.Radius.input, style: .continuous)
                        .stroke(AirTheme.Colors.border, lineWidth: 1)
                )

            Text("Example: Moscow, Paris, Bali, ...")
                .font(.footnote)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.55))
        }
    }

    private var datesStep: some View {
        VStack(spacing: 14) {
            DatePickerCard(title: "Start date", selection: $viewModel.startDate)
            DatePickerCard(title: "End date", selection: $viewModel.endDate)

            if viewModel.startDate > viewModel.endDate {
                Label("End date should be after the start date.", systemImage: "exclamationmark.triangle")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.orange)
            }
        }
    }

    private var companionsStep: some View {
        VStack(spacing: 12) {
            ForEach(Companion.allCases) { companion in
                OnboardingOptionCard(
                    title: companion.rawValue,
                    subtitle: companionSubtitle(for: companion),
                    systemImageName: companion.systemImageName,
                    isSelected: viewModel.selectedCompanion == companion
                ) {
                    viewModel.selectedCompanion = companion
                }
            }
        }
    }

    private var interestsStep: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            ForEach(Interest.allCases) { interest in
                OnboardingOptionCard(
                    title: interest.rawValue,
                    subtitle: nil,
                    systemImageName: interest.systemImageName,
                    isSelected: viewModel.selectedInterests.contains(interest)
                ) {
                    viewModel.toggleInterest(interest)
                }
            }
        }
    }

    private var styleStep: some View {
        VStack(spacing: 12) {
            ForEach(TravelStyle.allCases) { style in
                OnboardingOptionCard(
                    title: style.rawValue,
                    subtitle: style.description,
                    systemImageName: styleIconName(for: style),
                    isSelected: viewModel.selectedStyle == style
                ) {
                    viewModel.selectedStyle = style
                }
            }
        }
    }

    private var wishesStep: some View {
        VStack(alignment: .leading, spacing: 14) {
            TextEditor(text: $viewModel.specialWishes)
                .frame(minHeight: 160)
                .scrollContentBackground(.hidden)
                .padding(14)
                .font(.body)
                .foregroundStyle(AirTheme.Colors.midnightInk)
                .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.input, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: AirTheme.Radius.input, style: .continuous)
                        .stroke(AirTheme.Colors.border, lineWidth: 1)
                )

            Text("Example: I want local food and beautiful photo spots.")
                .font(.footnote)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.55))
        }
    }

    private var footer: some View {
        VStack(spacing: 14) {
            Button {
                handlePrimaryAction()
            } label: {
                HStack(spacing: 10) {
                    Text(viewModel.primaryButtonTitle)
                        .font(.headline)

                    Image(systemName: viewModel.isLastStep ? "sparkles" : "arrow.right")
                        .font(.headline)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 17)
                .foregroundStyle(viewModel.canContinue ? AirTheme.Colors.midnightInk : AirTheme.Colors.midnightInk.opacity(0.38))
                .background(.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: AirTheme.Radius.button, style: .continuous)
                        .stroke(viewModel.canContinue ? AirTheme.Colors.vividAzure : AirTheme.Colors.border, lineWidth: 1.5)
                )
            }
            .disabled(!viewModel.canContinue)
            .buttonStyle(.plain)

            Text("Your answers help TrAI personalize the route.")
                .font(.caption)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.48))
        }
        .padding(.horizontal, 24)
        .padding(.top, 16)
        .padding(.bottom, 18)
        .background(AirTheme.Colors.cloudCanvas.opacity(0.82))
    }

    private func handlePrimaryAction() {
        if viewModel.isLastStep {
            router.showGenerating(preferences: TripPreferences(answer: viewModel.answer))
        } else {
            withAnimation(.snappy) {
                viewModel.goForward()
            }
        }
    }

    private func companionSubtitle(for companion: Companion) -> String {
        switch companion {
        case .solo:
            "A flexible route with personal pacing."
        case .couple:
            "More atmospheric stops and evening views."
        case .friends:
            "Balanced highlights, food, and fun districts."
        case .family:
            "Comfortable timing and easier transitions."
        }
    }

    private func styleIconName(for style: TravelStyle) -> String {
        switch style {
        case .relaxed:
            "leaf"
        case .balanced:
            "slider.horizontal.3"
        case .intensive:
            "bolt"
        }
    }
}

private struct DatePickerCard: View {
    let title: String
    @Binding var selection: Date

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)
                .foregroundStyle(AirTheme.Colors.midnightInk)

            DatePicker(title, selection: $selection, displayedComponents: .date)
                .datePickerStyle(.compact)
                .labelsHidden()
                .tint(AirTheme.Colors.vividAzure)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous)
                .stroke(AirTheme.Colors.border, lineWidth: 1)
        )
    }
}

private struct OnboardingOptionCard: View {
    let title: String
    let subtitle: String?
    let systemImageName: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 13) {
                Image(systemName: systemImageName)
                    .font(.headline)
                    .frame(width: 34, height: 34)
                    .foregroundStyle(isSelected ? AirTheme.Colors.vividAzure : AirTheme.Colors.midnightInk)
                    .background(AirTheme.Colors.cloudCanvas, in: Circle())

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(AirTheme.Colors.midnightInk)

                    if let subtitle {
                        Text(subtitle)
                            .font(.caption)
                            .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.58))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                Spacer(minLength: 0)

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(isSelected ? AirTheme.Colors.vividAzure : AirTheme.Colors.midnightInk.opacity(0.28))
            }
            .padding(16)
            .frame(maxWidth: .infinity, minHeight: 76, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(isSelected ? AirTheme.Colors.cloudCanvas : AirTheme.Colors.vaporGray)
            )
            .overlay(
                RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous)
                    .stroke(isSelected ? AirTheme.Colors.vividAzure : AirTheme.Colors.border, lineWidth: isSelected ? 1.5 : 1)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        OnboardingView()
            .environmentObject(AppRouter())
    }
}
