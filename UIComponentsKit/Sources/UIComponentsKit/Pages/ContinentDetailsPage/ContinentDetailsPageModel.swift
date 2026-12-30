//
//  ContinentDetailsPageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import Foundation

@MainActor
@Observable
public final class ContinentDetailsPageModel {
    public var headerState: ViewState<ContinentDetailsHeaderModel>
    public var continentSelectorState: ViewState<ContinentPillSelectorModel>
    public var countriesSectionState: ViewState<ContinentCountriesSectionModel>
    public var plantsSectionState: ViewState<GenericHorizontalSectionModel<PlantCardModel>>
    public var plantsCounterState: ViewState<PlantsCounterModel>

    public init(
        headerState: ViewState<ContinentDetailsHeaderModel>,
        continentSelectorState: ViewState<ContinentPillSelectorModel>,
        countriesSectionState: ViewState<ContinentCountriesSectionModel>,
        plantsSectionState: ViewState<GenericHorizontalSectionModel<PlantCardModel>>,
        plantsCounterState: ViewState<PlantsCounterModel>
    ) {
        self.headerState = headerState
        self.continentSelectorState = continentSelectorState
        self.countriesSectionState = countriesSectionState
        self.plantsSectionState = plantsSectionState
        self.plantsCounterState = plantsCounterState
    }
}
