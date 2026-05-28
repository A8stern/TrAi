import MapKit
import SwiftUI

struct PlaceDetailsView: View {
    let place: Place
    let routeColor: RouteColor
    let onShowOnMap: () -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 22) {
                hero
                quickFacts
                descriptionSection
                reasonSection
                tagsSection
                actions
            }
            .padding(22)
        }
        .background(
            AirTheme.pageBackground
            .ignoresSafeArea()
        )
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 8) {
                    Label(place.category.rawValue, systemImage: place.category.systemImageName)
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .foregroundStyle(AirTheme.Colors.midnightInk)
                        .background(AirTheme.Colors.cloudCanvas, in: Capsule())
                        .overlay(Capsule().stroke(AirTheme.Colors.vividAzure, lineWidth: 1))

                    Text(place.name)
                        .font(.largeTitle.bold())
                        .foregroundStyle(AirTheme.Colors.midnightInk)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()

                Image(systemName: place.systemImageName)
                    .font(.system(size: 34, weight: .semibold))
                    .frame(width: 66, height: 66)
                    .foregroundStyle(AirTheme.Colors.midnightInk)
                    .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous))
            }

            Text(place.mapsSearchQuery)
                .font(.subheadline)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.58))
        }
        .airCard(padding: AirTheme.Spacing.xl)
    }

    private var quickFacts: some View {
        HStack(spacing: 10) {
            DetailFactPill(iconName: "clock", title: place.arrivalTime, subtitle: "arrival")
            DetailFactPill(iconName: "timer", title: place.duration, subtitle: "duration")
            DetailFactPill(iconName: "wallet.pass", title: place.estimatedCost, subtitle: "budget")
        }
    }

    private var descriptionSection: some View {
        DetailSection(title: "About this stop", iconName: "text.alignleft") {
            Text(place.description)
                .font(.body)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.72))
                .lineSpacing(4)
        }
    }

    private var reasonSection: some View {
        DetailSection(title: "Why TrAI picked it", iconName: "sparkles") {
            Text(place.reasonToVisit)
                .font(.body.weight(.medium))
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.78))
                .lineSpacing(4)
        }
    }

    private var tagsSection: some View {
        DetailSection(title: "Tags", iconName: "tag") {
            FlowLayout(spacing: 8) {
                ForEach(place.tags, id: \.self) { tag in
                    Text(tag)
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.86))
                        .background(AirTheme.Colors.cloudCanvas, in: Capsule())
                }
            }
        }
    }

    private var actions: some View {
        VStack(spacing: 12) {
            Button {
                onShowOnMap()
                dismiss()
            } label: {
                Label("Show on map", systemImage: "map")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .foregroundStyle(AirTheme.Colors.midnightInk)
                    .background(.clear)
                    .overlay(
                        RoundedRectangle(cornerRadius: AirTheme.Radius.button, style: .continuous)
                            .stroke(AirTheme.Colors.vividAzure, lineWidth: 1.5)
                    )
            }
            .buttonStyle(.plain)

            Button {
                openInMaps()
            } label: {
                Label("Open in Apple Maps", systemImage: "arrow.up.right.square")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.90))
                    .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.button, style: .continuous))
            }
            .buttonStyle(.plain)
        }
    }

    private func openInMaps() {
        let mapItem = MKMapItem(placemark: MKPlacemark(coordinate: place.coordinate))
        mapItem.name = place.name
        mapItem.openInMaps(launchOptions: [
            MKLaunchOptionsMapCenterKey: NSValue(mkCoordinate: place.coordinate),
            MKLaunchOptionsMapSpanKey: NSValue(mkCoordinateSpan: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02))
        ])
    }
}

private struct DetailFactPill: View {
    let iconName: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: iconName)
                .font(.headline)
                .foregroundStyle(AirTheme.Colors.vividAzure)

            Text(title)
                .font(.headline)
                .foregroundStyle(AirTheme.Colors.midnightInk)
                .lineLimit(1)
                .minimumScaleFactor(0.7)

            Text(subtitle)
                .font(.caption)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.52))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous)
                .stroke(AirTheme.Colors.border, lineWidth: 1)
        )
    }
}

private struct DetailSection<Content: View>: View {
    let title: String
    let iconName: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(title, systemImage: iconName)
                .font(.headline)
                .foregroundStyle(AirTheme.Colors.midnightInk)

            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(AirTheme.Colors.vaporGray, in: RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous))
    }
}

private struct FlowLayout<Content: View>: View {
    let spacing: CGFloat
    @ViewBuilder let content: Content

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 92), spacing: spacing)], alignment: .leading, spacing: spacing) {
            content
        }
    }
}

#Preview {
    PlaceDetailsView(
        place: TokyoDemoData.defaultTrip.days[0].places[0],
        routeColor: .cyan
    ) {}
}
