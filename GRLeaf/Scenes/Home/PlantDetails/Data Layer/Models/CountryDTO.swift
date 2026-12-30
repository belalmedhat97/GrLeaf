//
//  GitHubCountry.swift
//  GrLeaf
//
//  Created by belal medhat on 24/07/2026.
//


import Foundation
import CoreLocation

// Model matching Option 1 (komsitr/country-centroid)
struct CountryDTO: Decodable {
    let name: String
    let alpha2: String
    let alpha3: String
    let latitude: Double
    let longitude: Double
}
extension CountryDTO {
    func toEntity() -> CountryEntity {
        .init(country: self.name,
              alpha2: self.alpha2,
              alpha3: self.alpha3,
              latitude: self.latitude,
              longitude: self.longitude)
    }
}
