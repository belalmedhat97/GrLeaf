//
//  FamilyDetailsViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 28/06/2026.
//

import Foundation
import UIComponentsKit
@Observable
final class FamilyDetailsViewModel {
    var header: BasicHeaderModel
    var familyDetails: FamilyDetailsSectionModel<FamilyCardModel>?
    let id: Int
    init(id: Int, header: BasicHeaderModel) {
        self.id = id
        self.header = header
    }
    
    
}
