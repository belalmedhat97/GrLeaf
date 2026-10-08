//
//  TDWGRegion.swift
//  GrLeaf
//
//  Created by belal medhat on 29/09/2026.
//


import Foundation

// MARK: - Resolved Region

struct TDWGRegion: Sendable, Equatable {
    let level3Code: String?
    let level3Name: String?
    let level4Code: String?
    let level4Name: String?
    let countryCode: String?
}

// MARK: - TDWG Feature

struct TDWGFeature: Sendable {
    let code: String
    let level3Code: String
    let name: String
    let countryCode: String?
    let level1Code: String
    let geometry: TDWGGeometry
    let boundingBox: TDWGBoundingBox
}

// MARK: - TDWG Geometry

enum TDWGGeometry: Sendable, Decodable {

    case polygon([[TDWGCoordinate]])
    case multiPolygon([[[TDWGCoordinate]]])

    private enum CodingKeys: String, CodingKey {
        case type
        case coordinates
    }

    private enum GeometryType: String, Decodable {
        case polygon = "Polygon"
        case multiPolygon = "MultiPolygon"
    }

    init(from decoder: Decoder) throws {

        let container = try decoder.container(
            keyedBy: CodingKeys.self
        )

        let type = try container.decode(
            GeometryType.self,
            forKey: .type
        )

        switch type {

        case .polygon:

            let coordinates = try container.decode(
                [[[Double]]].self,
                forKey: .coordinates
            )

            self = .polygon(
                coordinates.map { ring in
                    ring.map { coordinate in
                        TDWGCoordinate(
                            longitude: coordinate[0],
                            latitude: coordinate[1]
                        )
                    }
                }
            )

        case .multiPolygon:

            let coordinates = try container.decode(
                [[[[Double]]]].self,
                forKey: .coordinates
            )

            self = .multiPolygon(
                coordinates.map { polygon in
                    polygon.map { ring in
                        ring.map { coordinate in
                            TDWGCoordinate(
                                longitude: coordinate[0],
                                latitude: coordinate[1]
                            )
                        }
                    }
                }
            )
        }
    }
}

// MARK: - TDWG Coordinate

struct TDWGCoordinate: Sendable, Equatable {
    let longitude: Double
    let latitude: Double
}

// MARK: - TDWG Bounding Box

struct TDWGBoundingBox: Sendable, Equatable {

    let minLatitude: Double
    let maxLatitude: Double
    let minLongitude: Double
    let maxLongitude: Double

    func contains(
        latitude: Double,
        longitude: Double
    ) -> Bool {
        latitude >= minLatitude &&
        latitude <= maxLatitude &&
        longitude >= minLongitude &&
        longitude <= maxLongitude
    }

    func contains(
        _ coordinate: TDWGCoordinate
    ) -> Bool {
        contains(
            latitude: coordinate.latitude,
            longitude: coordinate.longitude
        )
    }

    var area: Double {
        (maxLatitude - minLatitude) * (maxLongitude - minLongitude)
    }
}
