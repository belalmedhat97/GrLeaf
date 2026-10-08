//
//  TDWGResolver.swift
//  GrLeaf
//
//  Created by belal medhat on 29/09/2026.
//

import Foundation
import CoreLocation

actor TDWGResolver {
    
    private let level3Features: [TDWGFeature]
    private let level4Features: [TDWGFeature]
    
    @MainActor init() {
        
        do {
            level3Features = try TDWGResourceLoader.load(level: 3)
            level4Features = try TDWGResourceLoader.load(level: 4)
        } catch {
            fatalError(
                "Failed to load TDWG resources: \(error)"
            )
        }
        
        print(
            "📦 Loaded Level 3 regions:",
            level3Features.count
        )
        
        print(
            "📦 Loaded Level 4 regions:",
            level4Features.count
        )
        
        // Temporary debug
        
        for feature in level3Features.prefix(3) {
            
            print(
                "🌍 Level 3:",
                feature.code,
                feature.name
            )
            
            print(
                "   Latitude:",
                feature.boundingBox.minLatitude,
                "→",
                feature.boundingBox.maxLatitude
            )
            
            print(
                "   Longitude:",
                feature.boundingBox.minLongitude,
                "→",
                feature.boundingBox.maxLongitude
            )
        }
    }
    
    // MARK: - Resolve
    
    func resolve(
        location: CLLocation
    ) -> TDWGRegion? {
        
        let coordinate = location.coordinate
        
        let point = TDWGCoordinate(
            longitude: coordinate.longitude,
            latitude: coordinate.latitude
        )
        
        print("")
        print("📍 Testing coordinate")
        print("   Latitude:", point.latitude)
        print("   Longitude:", point.longitude)
        
        // MARK: Level 3
        
        let level3 = findFeature(
            containing: point,
            in: level3Features
        )
        
        // MARK: Level 4
        
        let level4 = findFeature(
            containing: point,
            in: level4Features
        )
        
        print(
            "✅ Level 3:",
            level3?.code ?? "nil"
        )
        
        print(
            "✅ Level 4:",
            level4?.code ?? "nil"
        )
        
        guard level3 != nil || level4 != nil else {
            print("❌ No TDWG region found")
            return nil
        }
        
        return TDWGRegion(
            level3Code: level3?.code,
            level3Name: level3?.name,
            level4Code: level4?.code,
            level4Name: level4?.name,
            countryCode: level4?.countryCode
        )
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
