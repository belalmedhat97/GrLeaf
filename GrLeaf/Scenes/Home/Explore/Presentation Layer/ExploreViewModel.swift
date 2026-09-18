//
//  ExploreViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 07/09/2026.
//

import Foundation
import UIComponentsKit
@Observable
class ExploreViewModel {
    var exploreInformation: ExplorePageModel
    init(_ dependencies: ExploreDependecies) {
        exploreInformation = .init(familyState: .loading,
                                   genusState: .loading,
                                   distributionsState: .loading)
    }
    
    
}
