//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 20/07/2026.
//

import Foundation
import MapKit

// Supporting models for organism-level map experiences.
public struct PlantMapModel {    
    let country: String
    let coordinates: CLLocationCoordinate2D
    public init(country: String, coordinates: CLLocationCoordinate2D) {
        self.country = country
        self.coordinates = coordinates
    }
}
