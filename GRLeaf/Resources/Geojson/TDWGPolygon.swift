//
//  TDWGPolygon.swift
//  GrLeaf
//
//  Created by belal medhat on 29/09/2026.
//

import Foundation

enum TDWGPolygon {

    // MARK: - Polygon

    static func contains(
        point: TDWGCoordinate,
        rings: [[TDWGCoordinate]]
    ) -> Bool {

        guard let outerRing = rings.first else {
            return false
        }

        guard pointInRing(
            point,
            ring: outerRing
        ) else {
            return false
        }

        // GeoJSON polygon rings after the first one
        // represent holes.
        for hole in rings.dropFirst() {

            if pointInRing(
                point,
                ring: hole
            ) {
                return false
            }
        }

        return true
    }

    // MARK: - MultiPolygon

    static func contains(
        point: TDWGCoordinate,
        multiPolygon: [[[TDWGCoordinate]]]
    ) -> Bool {

        for polygon in multiPolygon {

            if contains(
                point: point,
                rings: polygon
            ) {
                return true
            }
        }

        return false
    }

    // MARK: - Point In Ring

    private static func pointInRing(
        _ point: TDWGCoordinate,
        ring: [TDWGCoordinate]
    ) -> Bool {

        guard ring.count >= 3 else {
            return false
        }

        var inside = false

        var j = ring.count - 1

        for i in ring.indices {

            let a = ring[i]
            let b = ring[j]

            // Longitude = X
            let ax = a.longitude
            let bx = b.longitude

            // Latitude = Y
            let ay = a.latitude
            let by = b.latitude

            // Check whether the horizontal ray from the
            // point crosses this polygon edge.
            if (ay > point.latitude) != (by > point.latitude) {

                let intersectionLongitude =
                    ax
                    +
                    (
                        (point.latitude - ay)
                        *
                        (bx - ax)
                        /
                        (by - ay)
                    )

                if point.longitude < intersectionLongitude {
                    inside.toggle()
                }
            }

            j = i
        }

        return inside
    }
}
