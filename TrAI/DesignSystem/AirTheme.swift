import SwiftUI

enum AirTheme {
    enum Colors {
        static let cloudCanvas = Color(hex: 0xFFFFFF)
        static let midnightInk = Color(hex: 0x1B1B1B)
        static let vaporGray = Color(hex: 0xF5F5F5)
        static let charcoalVoid = Color(hex: 0x000000)
        static let skyBlue = Color(hex: 0x426188)
        static let vividAzure = Color(hex: 0x2B7FFF)
        static let pageBase = Color(hex: 0xFFF8DC)
        static let softSky = Color(hex: 0xA7B7E8)
        static let warmHaze = Color(hex: 0xF5D7B5)
        static let border = Color.black.opacity(0.10)
    }

    enum Radius {
        static let input: CGFloat = 4
        static let button: CGFloat = 8
        static let image: CGFloat = 11
        static let card: CGFloat = 14
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 20
        static let xxl: CGFloat = 24
        static let section: CGFloat = 48
    }

    static var pageBackground: LinearGradient {
        LinearGradient(
            colors: [Colors.pageBase, Colors.softSky.opacity(0.58), Colors.warmHaze.opacity(0.74)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    static var heroBackground: LinearGradient {
        LinearGradient(
            colors: [Colors.softSky.opacity(0.90), Colors.warmHaze.opacity(0.88), Colors.cloudCanvas],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }
}

struct AirPageBackground: View {
    var body: some View {
        AirTheme.pageBackground
            .ignoresSafeArea()
    }
}

struct AirOutlinedButtonLabel: View {
    let title: String
    var systemImage: String?

    var body: some View {
        HStack(spacing: AirTheme.Spacing.sm) {
            Text(title)
                .font(.system(size: 16, weight: .medium))

            if let systemImage {
                Image(systemName: systemImage)
                    .font(.system(size: 15, weight: .semibold))
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .foregroundStyle(AirTheme.Colors.midnightInk)
        .background(.clear)
        .overlay(
            RoundedRectangle(cornerRadius: AirTheme.Radius.button, style: .continuous)
                .stroke(AirTheme.Colors.vividAzure, lineWidth: 1.5)
        )
    }
}

struct AirCardModifier: ViewModifier {
    var padding: CGFloat = AirTheme.Spacing.xl

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous)
                    .stroke(AirTheme.Colors.border, lineWidth: 1)
            )
    }
}

extension View {
    func airCard(padding: CGFloat = AirTheme.Spacing.xl) -> some View {
        modifier(AirCardModifier(padding: padding))
    }
}
