import SwiftUI

struct WelcomeView: View {
    @EnvironmentObject private var router: AppRouter
    @StateObject private var viewModel = WelcomeViewModel()

    var body: some View {
        ZStack {
            WelcomeBackgroundView()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: AirTheme.Spacing.xxl) {
                    Spacer(minLength: 42)

                    hero
                    previewCard
                    highlights
                    startButton

                    Spacer(minLength: 24)
                }
                .padding(AirTheme.Spacing.xxl)
            }
        }
        .navigationBarBackButtonHidden(true)
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: AirTheme.Spacing.lg) {
            Text(viewModel.title)
                .font(.system(size: 92, weight: .black, design: .default))
                .foregroundStyle(AirTheme.Colors.midnightInk)

            Text(viewModel.tagline)
                .font(.system(size: 32, weight: .medium))
                .foregroundStyle(AirTheme.Colors.midnightInk)

            Text(viewModel.description)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.72))
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var previewCard: some View {
        VStack(alignment: .leading, spacing: AirTheme.Spacing.lg) {
            HStack {
                Label("New York preview route", systemImage: "location.fill")
                    .font(.headline)
                    .foregroundStyle(AirTheme.Colors.midnightInk)

                Spacer()

                Text("3 days")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .foregroundStyle(AirTheme.Colors.midnightInk)
                    .background(AirTheme.Colors.cloudCanvas, in: Capsule())
            }

            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [AirTheme.Colors.softSky.opacity(0.78), AirTheme.Colors.warmHaze.opacity(0.70), AirTheme.Colors.cloudCanvas],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 190)

                RoutePreviewLine()
                    .stroke(AirTheme.Colors.skyBlue, style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
                    .frame(height: 150)
                    .padding(.horizontal, 34)
                    .padding(.top, 28)

                VStack(alignment: .trailing, spacing: 8) {
                    PreviewPin(number: 1, title: "Times Square")
                    PreviewPin(number: 2, title: "Central Park")
                    PreviewPin(number: 3, title: "Brooklyn")
                }
                .padding(18)
            }
        }
        .airCard(padding: AirTheme.Spacing.xl)
    }

    private var highlights: some View {
        VStack(spacing: 12) {
            ForEach(viewModel.highlights) { highlight in
                WelcomeHighlightRow(highlight: highlight)
            }
        }
    }

    private var startButton: some View {
        Button {
            router.startOnboarding()
        } label: {
            HStack(spacing: 10) {
                AirOutlinedButtonLabel(title: "Start planning", systemImage: "arrow.right")
            }
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("startPlanningButton")
    }
}

private struct WelcomeBackgroundView: View {
    var body: some View {
        ZStack {
            AirTheme.heroBackground

            Circle()
                .fill(AirTheme.Colors.cloudCanvas.opacity(0.70))
                .frame(width: 260, height: 260)
                .blur(radius: 58)
                .offset(x: 130, y: -260)

            Circle()
                .fill(AirTheme.Colors.skyBlue.opacity(0.18))
                .frame(width: 320, height: 320)
                .blur(radius: 70)
                .offset(x: -150, y: 260)
        }
        .ignoresSafeArea()
    }
}

private struct WelcomeHighlightRow: View {
    let highlight: WelcomeHighlight

    var body: some View {
        HStack(spacing: AirTheme.Spacing.md) {
            Image(systemName: highlight.iconName)
                .font(.title3.weight(.semibold))
                .frame(width: 42, height: 42)
                .foregroundStyle(AirTheme.Colors.midnightInk)
                .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous))

            VStack(alignment: .leading, spacing: 3) {
                Text(highlight.title)
                    .font(.headline)
                    .foregroundStyle(AirTheme.Colors.midnightInk)

                Text(highlight.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.62))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct PreviewPin: View {
    let number: Int
    let title: String

    var body: some View {
        HStack(spacing: 8) {
            Text(title)
                .font(.caption.weight(.semibold))

            Text("\(number)")
                .font(.caption.bold())
                .frame(width: 24, height: 24)
                .background(AirTheme.Colors.cloudCanvas, in: Circle())
                .foregroundStyle(AirTheme.Colors.vividAzure)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 7)
        .foregroundStyle(AirTheme.Colors.midnightInk)
        .background(AirTheme.Colors.cloudCanvas.opacity(0.72), in: Capsule())
    }
}

private struct RoutePreviewLine: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + 10, y: rect.maxY - 18))
        path.addCurve(
            to: CGPoint(x: rect.midX + 16, y: rect.midY),
            control1: CGPoint(x: rect.minX + 62, y: rect.minY + 50),
            control2: CGPoint(x: rect.midX - 54, y: rect.maxY - 10)
        )
        path.addCurve(
            to: CGPoint(x: rect.maxX - 12, y: rect.minY + 18),
            control1: CGPoint(x: rect.midX + 80, y: rect.minY + 24),
            control2: CGPoint(x: rect.maxX - 72, y: rect.maxY - 18)
        )
        return path
    }
}

#Preview {
    NavigationStack {
        WelcomeView()
            .environmentObject(AppRouter())
    }
}
