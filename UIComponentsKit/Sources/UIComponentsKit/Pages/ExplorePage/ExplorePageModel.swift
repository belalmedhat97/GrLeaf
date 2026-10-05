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
    public var continentState: ViewState<GenericHorizontalSectionModel<Continent>>
    public init(familyState: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>,
         genusState: ViewState<GenericHorizontalSectionModel<GenusCardModel>>,
         distributionsState: ViewState<DistributionViewState>,
                continentState: ViewState<GenericHorizontalSectionModel<Continent>>) {
        self.familyState = familyState
        self.genusState = genusState
        self.distributionsState = distributionsState
        self.continentState = continentState
    }
    
    public var isContentLoaded: Bool {
        if case .loaded = familyState,
           case .loaded = genusState,
           case .loaded = distributionsState,
           case .loaded = continentState {
            return true
        }

        return false
    }
}
