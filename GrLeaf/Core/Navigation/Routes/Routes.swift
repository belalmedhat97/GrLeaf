//
//  Routes.swift
//  GrLeaf
//
//  Created by belal medhat on 06/08/2026.
//

import Foundation
enum SeeAllRoutes: Hashable {
    case familyDetails(FamilyInfoScreenModel)
    case plantDetails(String)
}

enum SeeAllSheets: Identifiable, Hashable {
    var id: String {
        switch self {
        case .filter: return "filter"
        }
    }
    
    case filter
}
