//
//  TDWGFeature.swift
//  GrLeaf
//
//  Created by belal medhat on 29/09/2026.
//


import Foundation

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

    private static func decodePoint(_ values: [Double]) throws -> TDWGCoordinate {
        guard values.count >= 2 else {
            throw DecodingError.dataCorrupted(.init(
                codingPath: [],
                debugDescription: "Expected longitude and latitude."
            ))
        }
        return TDWGCoordinate(longitude: values[0], latitude: values[1])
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
                try coordinates.map { ring in
                    try ring.map { coordinate in
                        try Self.decodePoint(coordinate)
                    }
                }
            )

        case .multiPolygon:

            let coordinates = try container.decode(
                [[[[Double]]]].self,
                forKey: .coordinates
            )

            self = .multiPolygon(
                try coordinates.map { polygon in
                    try polygon.map { ring in
                        try ring.map { coordinate in
                            try Self.decodePoint(coordinate)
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
