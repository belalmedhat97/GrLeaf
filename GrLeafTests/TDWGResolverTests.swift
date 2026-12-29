import CoreLocation
import Foundation
import Testing
@testable import GRLeaf

struct TDWGResolverTests {
    @Test func resolvesLisbonAndRejectsInvalidLatitude() async throws {
        let resolver = TDWGResolver()
        let lisbon = CLLocation(latitude: 38.72, longitude: -9.14)
        let outside = CLLocation(latitude: 91, longitude: 0)
        let code = try await resolver.level3Code(for: lisbon)
        #expect(code == "POR")
        let missing = try await resolver.level3Code(for: outside)
        #expect(missing == nil)
    }

    @Test func loadingFailureIsDeferredUntilLookup() async {
        let resolver = TDWGResolver(loader: TDWGResourceLoader(level: 0))
        await #expect(throws: TDWGResolverError.self) {
            try await resolver.level3Code(for: CLLocation(latitude: 0, longitude: 0))
        }
    }

    @Test func level4ContainsCountryData() async throws {
        let features = try await TDWGResourceLoader(level: 4).features()
        #expect(features.contains { $0.level3Code == "POR" && $0.countryCode != nil })
    }

    @Test func includesBoundingBoxEdges() {
        let box = TDWGBoundingBox(minLatitude: 1, maxLatitude: 2, minLongitude: 3, maxLongitude: 4)
        #expect(box.contains(latitude: 1, longitude: 4))
        #expect(box.contains(latitude: 2, longitude: 3))
        #expect(!box.contains(latitude: 2.001, longitude: 3))
    }

    @Test func excludesHolesAndChecksOtherPolygons() {
        func square(_ low: Double, _ high: Double) -> [TDWGCoordinate] {
            [(low, low), (high, low), (high, high), (low, high), (low, low)].map {
                TDWGCoordinate(longitude: $0.0, latitude: $0.1)
            }
        }
        let rings = [square(0, 10), square(2, 4)]
        let point = TDWGCoordinate(longitude: 3, latitude: 3)
        #expect(!TDWGPolygon.contains(point: point, rings: rings))
        #expect(TDWGPolygon.contains(point: point, multiPolygon: [rings, [square(2.5, 3.5)]]))
    }

    @Test func malformedPointThrows() {
        let data = Data(#"{"type":"Polygon","coordinates":[[[1]]]}"#.utf8)
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(TDWGGeometry.self, from: data)
        }
    }
}
