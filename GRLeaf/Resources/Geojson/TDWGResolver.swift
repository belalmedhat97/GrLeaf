//
//  TDWGResolver.swift
//  GrLeaf
//
//  Created by belal medhat on 29/09/2026.
//

import Foundation
import CoreLocation

actor TDWGResolver {
    
    private let loader: TDWGResourceLoader

    init(loader: TDWGResourceLoader = TDWGResourceLoader(level: 3)) {
        self.loader = loader
    }

    func level3Code(for location: CLLocation) async throws -> String? {
        let level3Features = try await loader.features()
        let point = TDWGCoordinate(
            longitude: location.coordinate.longitude,
            latitude: location.coordinate.latitude
        )

        return findFeature(containing: point, in: level3Features)?.code
    }
    
    // MARK: - Find Feature
    
    private func findFeature(
        containing point: TDWGCoordinate,
        in features: [TDWGFeature]
    ) -> TDWGFeature? {
        
        let candidates = features.filter {
            $0.boundingBox.contains(point)
        }
        
        for feature in candidates {
            
            if contains(
                point: point,
                in: feature.geometry
            ) {
                return feature
            }
        }
        
        // The TDWG source data has coarse coastline segments.
        // A location can therefore be inside a region's
        // bounding box but narrowly miss its polygon.
        //
        // Preserve exact polygon matches above,
        // then use the most specific bounding box as fallback.
        
        return candidates.min { lhs, rhs in
            lhs.boundingBox.area < rhs.boundingBox.area
        }
    }
    
    // MARK: - Geometry
    
    private func contains(
        point: TDWGCoordinate,
        in geometry: TDWGGeometry
    ) -> Bool {
        
        switch geometry {
            
        case .polygon(let rings):
            TDWGPolygon.contains(
                point: point,
                rings: rings
            )
            
        case .multiPolygon(let polygons):
            TDWGPolygon.contains(
                point: point,
                multiPolygon: polygons
            )
        }
    }
}
