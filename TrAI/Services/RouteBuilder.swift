import CoreLocation
import MapKit

enum RouteBuilder {
    static let tokyoCenter = CLLocationCoordinate2D(latitude: 35.6764, longitude: 139.6500)

    static func coordinates(for day: TripDay) -> [CLLocationCoordinate2D] {
        day.places.map(\.coordinate)
    }

    static func region(for day: TripDay) -> MKCoordinateRegion {
        region(for: coordinates(for: day))
    }

    static func region(focusedOn place: Place, span: MKCoordinateSpan = MKCoordinateSpan(latitudeDelta: 0.035, longitudeDelta: 0.035)) -> MKCoordinateRegion {
        MKCoordinateRegion(center: place.coordinate, span: span)
    }

    private static func region(for coordinates: [CLLocationCoordinate2D]) -> MKCoordinateRegion {
        guard let first = coordinates.first else {
            return MKCoordinateRegion(
                center: tokyoCenter,
                span: MKCoordinateSpan(latitudeDelta: 0.25, longitudeDelta: 0.25)
            )
        }

        let bounds = coordinates.reduce(
            (minLat: first.latitude, maxLat: first.latitude, minLon: first.longitude, maxLon: first.longitude)
        ) { result, coordinate in
            (
                minLat: min(result.minLat, coordinate.latitude),
                maxLat: max(result.maxLat, coordinate.latitude),
                minLon: min(result.minLon, coordinate.longitude),
                maxLon: max(result.maxLon, coordinate.longitude)
            )
        }

        let center = CLLocationCoordinate2D(
            latitude: (bounds.minLat + bounds.maxLat) / 2,
            longitude: (bounds.minLon + bounds.maxLon) / 2
        )

        let latitudeDelta = max((bounds.maxLat - bounds.minLat) * 1.7, 0.035)
        let longitudeDelta = max((bounds.maxLon - bounds.minLon) * 1.7, 0.035)

        return MKCoordinateRegion(
            center: center,
            span: MKCoordinateSpan(latitudeDelta: latitudeDelta, longitudeDelta: longitudeDelta)
        )
    }
}
