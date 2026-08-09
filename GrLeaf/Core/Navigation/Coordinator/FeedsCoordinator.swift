//
//  FeedsCoordinator.swift
//  GrLeaf
//
//  Created by belal medhat on 11/07/2026.
//

import Foundation
enum FeedsRoutes: Hashable {
    case familyDetails(FamilyInfoScreenModel)
    case plantDetails(String)
    case seeAll(SeeAllPageType)
}

enum FeedsSheets: Identifiable, Hashable {
    var id: String {
        switch self {
        case .filter: return "filter"
        }
    }
    
    case filter
}
