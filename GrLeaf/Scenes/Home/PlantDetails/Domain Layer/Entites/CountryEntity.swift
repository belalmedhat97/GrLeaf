//
//  CountriesEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 24/07/2026.
//

import Foundation
import MapKit
struct CountryEntity: Identifiable {
    var id: String { alpha2 }
    let country: String
    let alpha2: String
    let alpha3: String
    let latitude: Double
    let longitude: Double
    
    // Helper to generate flag emoji from ISO alpha-2 code
    var flag: String {
        let base: UInt32 = 127397
        var temp = ""
        for scalar in alpha2.unicodeScalars {
            if let unicode = UnicodeScalar(base + scalar.value) {
                temp.append(Character(unicode))
            }
        }
        return temp
    }
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
