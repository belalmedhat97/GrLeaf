//
//  ExplorePageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 03/09/2026.
//

import Foundation
@Observable
public class ExplorePageModel {
    var familyState: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>
    var genusState: ViewState<GenericHorizontalSectionModel<GenusCardModel>>
    var distributionsState: ViewState<DistributionViewState>

    public init(familyState: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>,
         genusState: ViewState<GenericHorizontalSectionModel<GenusCardModel>>,
         distributionsState: ViewState<DistributionViewState>) {
        self.familyState = familyState
        self.genusState = genusState
        self.distributionsState = distributionsState
    }
}
