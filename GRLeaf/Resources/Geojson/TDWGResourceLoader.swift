//
//  TDWGResourceLoader.swift
//  GrLeaf
//
//  Created by belal medhat on 29/09/2026.
//

import Foundation

actor TDWGResourceLoader {
    private let level: Int
    private var cachedFeatures: [TDWGFeature]?

    init(level: Int) {
        self.level = level
    }

    func features() throws -> [TDWGFeature] {
        if let cachedFeatures { return cachedFeatures }
        let features = try Self.load(level: level)
        cachedFeatures = features
        return features
    }

    // MARK: - Public

    private static func load(level: Int) throws -> [TDWGFeature] {
        switch level {
        case 3:
            return try loadLevel3()

        case 4:
            return try loadLevel4()

        default:
            throw TDWGResolverError.invalidLevel
        }
    }

    // MARK: - Level 3

    private static func loadLevel3() throws -> [TDWGFeature] {

        let geoJSON: TDWGLevel3GeoJSON = try loadGeoJSON(
            fileName: "level3"
        )

        return geoJSON.features.map { feature in

            let geometry = feature.geometry

            return TDWGFeature(
                code: feature.properties.code,
                level3Code: feature.properties.code,
                name: feature.properties.name,
                countryCode: nil,
                level1Code: String(feature.properties.level1Code),
                geometry: geometry,
                boundingBox: makeBoundingBox(
                    geometry: geometry
                )
            )
        }
    }

    // MARK: - Level 4

    private static func loadLevel4() throws -> [TDWGFeature] {

        let geoJSON: TDWGLevel4GeoJSON = try loadGeoJSON(
            fileName: "level4"
        )

        return geoJSON.features.map { feature in

            let geometry = feature.geometry

            return TDWGFeature(
                code: feature.properties.code,
                level3Code: feature.properties.level3Code,
                name: feature.properties.name,
                countryCode: feature.properties.isoCode,
                level1Code: String(feature.properties.level1Code),
                geometry: geometry,
                boundingBox: makeBoundingBox(
                    geometry: geometry
                )
            )
        }
    }

    // MARK: - GeoJSON Loading

    private static func loadGeoJSON<T: Decodable>(
        fileName: String
    ) throws -> T {

        guard let url = Bundle.main.url(
            forResource: fileName,
            withExtension: "geojson"
        ) else {
            throw TDWGResolverError.resourceNotFound(
                fileName
            )
        }

        let data = try Data(contentsOf: url)

        return try JSONDecoder().decode(
            T.self,
            from: data
        )
    }

    // MARK: - Bounding Box

    private static func makeBoundingBox(
        geometry: TDWGGeometry
    ) -> TDWGBoundingBox {

        var minLatitude = Double.infinity
        var maxLatitude = -Double.infinity
        var minLongitude = Double.infinity
        var maxLongitude = -Double.infinity

        func process(
            _ coordinate: TDWGCoordinate
        ) {
            minLatitude = min(
                minLatitude,
                coordinate.latitude
            )

            maxLatitude = max(
                maxLatitude,
                coordinate.latitude
            )

            minLongitude = min(
                minLongitude,
                coordinate.longitude
            )

            maxLongitude = max(
                maxLongitude,
                coordinate.longitude
            )
        }

        switch geometry {

        case .polygon(let rings):

            for ring in rings {
                for coordinate in ring {
                    process(coordinate)
                }
            }

        case .multiPolygon(let polygons):

            for polygon in polygons {
                for ring in polygon {
                    for coordinate in ring {
                        process(coordinate)
                    }
                }
            }
        }

        return TDWGBoundingBox(
            minLatitude: minLatitude,
            maxLatitude: maxLatitude,
            minLongitude: minLongitude,
            maxLongitude: maxLongitude
        )
    }
}
