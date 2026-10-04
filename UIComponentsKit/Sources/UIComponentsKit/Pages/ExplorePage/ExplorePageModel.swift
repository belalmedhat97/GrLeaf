//
//  ExplorePageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 03/09/2026.
//

import Foundation
@Observable
public class ExplorePageModel {
    public var familyState: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>
    public var genusState: ViewState<GenericHorizontalSectionModel<GenusCardModel>>
    public var distributionsState: ViewState<DistributionViewState>

    public init(familyState: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>,
         genusState: ViewState<GenericHorizontalSectionModel<GenusCardModel>>,
         distributionsState: ViewState<DistributionViewState>) {
        self.familyState = familyState
        self.genusState = genusState
        self.distributionsState = distributionsState
    }
    
    public var isContentLoaded: Bool {
        if case .loaded = familyState,
           case .loaded = genusState,
           case .loaded = distributionsState {
            return true
        }

        return false
    }
}
