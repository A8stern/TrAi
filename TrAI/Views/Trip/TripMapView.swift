import MapKit
import SwiftUI

struct TripMapView: View {
    let day: TripDay
    let selectedPlaceID: Place.ID?
    let onSelectPlace: (Place) -> Void

    @State private var cameraPosition: MapCameraPosition

    init(
        day: TripDay,
        selectedPlaceID: Place.ID?,
        onSelectPlace: @escaping (Place) -> Void
    ) {
        self.day = day
        self.selectedPlaceID = selectedPlaceID
        self.onSelectPlace = onSelectPlace
        _cameraPosition = State(initialValue: .region(RouteBuilder.region(for: day)))
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            Map(position: $cameraPosition) {
                MapPolyline(coordinates: RouteBuilder.coordinates(for: day))
                    .stroke(AirTheme.Colors.vividAzure, style: StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round))

                ForEach(Array(day.places.enumerated()), id: \.element.id) { index, place in
                    Annotation(place.name, coordinate: place.coordinate, anchor: .bottom) {
                        Button {
                            onSelectPlace(place)
                            focus(on: place)
                        } label: {
                            MapPinView(
                                number: index + 1,
                                place: place,
                                routeColor: day.routeColor,
                                isSelected: selectedPlaceID == place.id
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .mapStyle(.standard(elevation: .realistic, pointsOfInterest: .excludingAll))
            .mapControls {
                MapCompass()
                MapScaleView()
            }

            mapOverlay
        }
        .frame(height: 330)
        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .stroke(AirTheme.Colors.border, lineWidth: 1)
        )
        .onChange(of: day.id) { _, _ in
            withAnimation(.easeInOut(duration: 0.45)) {
                cameraPosition = .region(RouteBuilder.region(for: day))
            }
        }
        .onChange(of: selectedPlaceID) { _, newValue in
            guard let place = day.places.first(where: { $0.id == newValue }) else { return }
            focus(on: place)
        }
    }

    private var mapOverlay: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Apple Maps")
                .font(.caption.weight(.bold))
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.62))

            Text(day.title)
                .font(.title3.bold())
                .foregroundStyle(AirTheme.Colors.midnightInk)
        }
        .padding(14)
        .background(AirTheme.Colors.cloudCanvas.opacity(0.90), in: RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous)
                .stroke(AirTheme.Colors.border, lineWidth: 1)
        )
        .padding(16)
    }

    private func focus(on place: Place) {
        withAnimation(.easeInOut(duration: 0.35)) {
            cameraPosition = .region(RouteBuilder.region(focusedOn: place))
        }
    }
}

private struct MapPinView: View {
    let number: Int
    let place: Place
    let routeColor: RouteColor
    let isSelected: Bool

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                Circle()
                    .fill(isSelected ? AirTheme.Colors.cloudCanvas : AirTheme.Colors.vividAzure)
                    .frame(width: isSelected ? 38 : 32, height: isSelected ? 38 : 32)
                    .shadow(color: .black.opacity(0.28), radius: 10, y: 5)

                Text("\(number)")
                    .font(.caption.bold())
                    .foregroundStyle(isSelected ? AirTheme.Colors.midnightInk : .white)
            }

            if isSelected {
                HStack(spacing: 5) {
                    Image(systemName: place.category.systemImageName)
                    Text(place.name)
                        .lineLimit(1)
                }
                .font(.caption2.bold())
                .padding(.horizontal, 8)
                .padding(.vertical, 6)
                .foregroundStyle(AirTheme.Colors.midnightInk)
                .background(AirTheme.Colors.cloudCanvas.opacity(0.92), in: Capsule())
                .overlay(Capsule().stroke(AirTheme.Colors.border, lineWidth: 1))
                .transition(.scale.combined(with: .opacity))
            }
        }
    }
}

#Preview {
    TripMapView(
        day: TokyoDemoData.defaultTrip.days[0],
        selectedPlaceID: TokyoDemoData.defaultTrip.days[0].places[0].id
    ) { _ in }
}
