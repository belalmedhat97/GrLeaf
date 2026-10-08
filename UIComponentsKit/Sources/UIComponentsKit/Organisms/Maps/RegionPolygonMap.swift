import SwiftUI
import MapKit

// A complete geographic visualization.

public struct RegionPolygonModel: Identifiable {
    public let id: String
    public let coordinates: [CLLocationCoordinate2D]

    public init(id: String, coordinates: [CLLocationCoordinate2D]) {
        self.id = id
        self.coordinates = coordinates
    }
}

struct RegionPolygonMap: View {
    let polygons: [RegionPolygonModel]
    @State private var position: MapCameraPosition

    init(polygons: [RegionPolygonModel]) {
        self.polygons = polygons
        _position = State(initialValue: .camera(Self.camera(for: polygons)))
    }

    var body: some View {
        Map(position: $position, interactionModes: []) {
            ForEach(polygons) { polygon in
                MapPolygon(coordinates: polygon.coordinates)
                    .foregroundStyle(Color.green.opacity(0.28))
                    .stroke(Color.green.opacity(0.95), lineWidth: 1.5)
            }
        }
        .mapStyle(.imagery(elevation: .realistic))
        .mapControlVisibility(.hidden)
        .clipShape(Circle())
        .overlay {
            Circle()
                .stroke(.white.opacity(0.65), lineWidth: 1)
        }
        .background(Circle().fill(Color.black))
        .shadow(color: .black.opacity(0.2), radius: 10, y: 6)
        .aspectRatio(1, contentMode: .fit)
        .onChange(of: polygonSignature) {
            withAnimation(.easeInOut(duration: 1.1)) {
                position = .camera(Self.camera(for: polygons))
            }
        }
        .accessibilityLabel("Selected geographic region map")
    }

    private var polygonSignature: String {
        polygons.map(\.id).joined(separator: "|")
    }

    private static func camera(for polygons: [RegionPolygonModel]) -> MapCamera {
        let coordinates = polygons.flatMap(\.coordinates)
        guard !coordinates.isEmpty else {
            return MapCamera(
                centerCoordinate: .init(latitude: 0, longitude: 0),
                distance: 24_000_000
            )
        }

        let latitudes = coordinates.map(\.latitude)
        let minimumLatitude = latitudes.min() ?? 0
        let maximumLatitude = latitudes.max() ?? 0
        let latitude = (minimumLatitude + maximumLatitude) / 2
        let longitudeRadians = coordinates.map { $0.longitude * .pi / 180 }
        let longitude = atan2(
            longitudeRadians.map(sin).reduce(0, +),
            longitudeRadians.map(cos).reduce(0, +)
        ) * 180 / .pi

        let latitudeSpan = maximumLatitude - minimumLatitude
        let longitudeSpan = coordinates
            .map { shortestLongitudeDistance(from: longitude, to: $0.longitude) }
            .max() ?? 0
        let span = max(latitudeSpan, longitudeSpan * 2)
        let distance = min(max(span * 175_000, 11_000_000), 20_000_000)

        return MapCamera(
            centerCoordinate: .init(latitude: latitude, longitude: longitude),
            distance: distance,
            heading: 0,
            pitch: 0
        )
    }

    private static func shortestLongitudeDistance(from origin: Double, to destination: Double) -> Double {
        let difference = abs(destination - origin).truncatingRemainder(dividingBy: 360)
        return min(difference, 360 - difference)
    }
}
