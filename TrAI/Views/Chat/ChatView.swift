import SwiftUI

struct ChatView: View {
    @EnvironmentObject private var router: AppRouter
    @StateObject private var viewModel = ChatViewModel()
    @FocusState private var isInputFocused: Bool

    var body: some View {
        ZStack {
            background

            VStack(spacing: 0) {
                header
                messagesList
                composer
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
    }

    private var currentTrip: Trip {
        router.currentTrip ?? TokyoDemoData.defaultTrip
    }

    private var background: some View {
        AirPageBackground()
    }

    private var header: some View {
        HStack(spacing: 14) {
            Button {
                router.goBack()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.headline)
                    .frame(width: 42, height: 42)
                    .foregroundStyle(AirTheme.Colors.midnightInk)
                    .background(AirTheme.Colors.cloudCanvas, in: Circle())
                    .overlay(Circle().stroke(AirTheme.Colors.border, lineWidth: 1))
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 3) {
                Text("Refine your trip")
                    .font(.title2.bold())
                    .foregroundStyle(AirTheme.Colors.midnightInk)

                Text("Current route: \(currentTrip.variant.displayName)")
                    .font(.subheadline)
                    .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.58))
            }

            Spacer()

            Image(systemName: "sparkles")
                .font(.headline)
                .frame(width: 42, height: 42)
                .foregroundStyle(AirTheme.Colors.vividAzure)
                .background(AirTheme.Colors.cloudCanvas, in: Circle())
        }
        .padding(.horizontal, 20)
        .padding(.top, 18)
        .padding(.bottom, 14)
    }

    private var messagesList: some View {
        ScrollViewReader { proxy in
            ScrollView(showsIndicators: false) {
                VStack(spacing: 14) {
                    suggestedPrompts

                    ForEach(viewModel.messages) { message in
                        ChatBubbleView(message: message)
                            .id(message.id)
                    }

                    routeUpdatedCard
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                .padding(.bottom, 22)
            }
            .onChange(of: viewModel.messages) { _, messages in
                guard let lastID = messages.last?.id else { return }
                withAnimation(.easeOut(duration: 0.25)) {
                    proxy.scrollTo(lastID, anchor: .bottom)
                }
            }
        }
    }

    private var suggestedPrompts: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Presentation prompts")
                .font(.caption.weight(.bold))
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.56))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(viewModel.suggestedPrompts, id: \.self) { prompt in
                        Button {
                            Task {
                                await sendSuggestedPrompt(prompt)
                            }
                        } label: {
                            Text(prompt)
                                .font(.caption.weight(.semibold))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .foregroundStyle(AirTheme.Colors.midnightInk)
                                .background(AirTheme.Colors.cloudCanvas, in: Capsule())
                                .overlay(Capsule().stroke(AirTheme.Colors.border, lineWidth: 1))
                        }
                        .disabled(viewModel.isTyping)
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.bottom, 8)
    }

    private var routeUpdatedCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(viewModel.lastAppliedScenario == nil ? "Map updates in the background" : "Scenario applied: \(viewModel.lastAppliedScenario?.title ?? "")", systemImage: "map")
                .font(.headline)
                .foregroundStyle(AirTheme.Colors.midnightInk)

            Text(viewModel.lastAppliedScenario?.changedSummary ?? "After TrAI replies, go back to the map to see the updated route, day cards, budget and pins.")
                .font(.subheadline)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.62))
                .lineSpacing(3)

            if let scenario = viewModel.lastAppliedScenario {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Map highlights")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.56))

                    FlowLayout(spacing: 8) {
                        ForEach(scenario.mapHighlights, id: \.self) { highlight in
                            Text(highlight)
                                .font(.caption.weight(.semibold))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 7)
                                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.88))
                                .background(AirTheme.Colors.cloudCanvas, in: Capsule())
                        }
                    }
                }
            }

            Button {
                router.goBack()
            } label: {
                Label("Back to updated map", systemImage: "arrow.left")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .foregroundStyle(AirTheme.Colors.midnightInk)
                    .background(.clear)
                    .overlay(
                        RoundedRectangle(cornerRadius: AirTheme.Radius.button, style: .continuous)
                            .stroke(AirTheme.Colors.vividAzure, lineWidth: 1.5)
                    )
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .airCard(padding: AirTheme.Spacing.lg)
    }

    private var composer: some View {
        VStack(spacing: 12) {
            HStack(spacing: 10) {
                TextField("Ask TrAI to change the route...", text: $viewModel.inputText, axis: .vertical)
                    .lineLimit(1...4)
                    .focused($isInputFocused)
                    .textInputAutocapitalization(.sentences)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 12)
                    .foregroundStyle(AirTheme.Colors.midnightInk)
                    .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.input, style: .continuous))

                Button {
                    Task {
                        await sendCurrentMessage()
                    }
                } label: {
                    Image(systemName: "arrow.up")
                        .font(.headline)
                        .frame(width: 44, height: 44)
                        .foregroundStyle(viewModel.canSend ? AirTheme.Colors.vividAzure : AirTheme.Colors.midnightInk.opacity(0.30))
                        .background(AirTheme.Colors.cloudCanvas, in: Circle())
                        .overlay(Circle().stroke(viewModel.canSend ? AirTheme.Colors.vividAzure : AirTheme.Colors.border, lineWidth: 1.5))
                }
                .disabled(!viewModel.canSend)
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 14)
        .padding(.bottom, 18)
        .background(AirTheme.Colors.cloudCanvas.opacity(0.86))
    }

    private func sendCurrentMessage() async {
        guard let updatedTrip = await viewModel.sendCurrentMessage(currentTrip: currentTrip) else { return }
        router.updateTrip(updatedTrip)
    }

    private func sendSuggestedPrompt(_ prompt: String) async {
        guard let updatedTrip = await viewModel.sendSuggestedPrompt(prompt, currentTrip: currentTrip) else { return }
        router.updateTrip(updatedTrip)
    }
}

private struct ChatBubbleView: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.role == .user {
                Spacer(minLength: 48)
            }

            VStack(alignment: .leading, spacing: 7) {
                Text(message.role.displayName)
                    .font(.caption.bold())
                    .foregroundStyle(message.role == .user ? AirTheme.Colors.midnightInk.opacity(0.72) : AirTheme.Colors.vividAzure)

                if message.isTyping {
                    TypingIndicatorView()
                } else {
                    Text(message.text)
                        .font(.body)
                        .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.86))
                        .lineSpacing(3)
                }
            }
            .padding(14)
            .background(
                message.role == .user ? AirTheme.Colors.cloudCanvas : AirTheme.Colors.vaporGray,
                in: RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous)
            )
            .overlay(
                RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous)
                    .stroke(message.role == .user ? AirTheme.Colors.vividAzure : AirTheme.Colors.border, lineWidth: message.role == .user ? 1.5 : 1)
            )

            if message.role == .assistant {
                Spacer(minLength: 48)
            }
        }
    }
}

private struct TypingIndicatorView: View {
    var body: some View {
        HStack(spacing: 5) {
            ForEach(0..<3) { index in
                Circle()
                    .fill(AirTheme.Colors.midnightInk.opacity(0.72))
                    .frame(width: 7, height: 7)
                    .opacity(index == 1 ? 0.55 : 1)
            }
        }
        .padding(.vertical, 5)
    }
}

private struct FlowLayout<Content: View>: View {
    let spacing: CGFloat
    @ViewBuilder let content: Content

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 118), spacing: spacing)], alignment: .leading, spacing: spacing) {
            content
        }
    }
}

#Preview {
    ChatView()
        .environmentObject(AppRouter())
}
