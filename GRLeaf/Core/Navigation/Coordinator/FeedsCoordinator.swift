//
//  FeedsCoordinator.swift
//  GrLeaf
//
//  Created by belal medhat on 11/07/2026.
//

import Foundation
import UIComponentsKit
enum FeedsRoutes: Hashable {
    case classifiedPlants(PlantClassification)
    case plantDetails(String)
    case seeAll(SeeAllPageType)
    case search
}

enum FeedsSheets: Identifiable, Hashable {
    case filter([String: String], SeeAllPageType)
    
    var id: String {
        switch self {
        case .filter: return "filter"
        }
    }
}
