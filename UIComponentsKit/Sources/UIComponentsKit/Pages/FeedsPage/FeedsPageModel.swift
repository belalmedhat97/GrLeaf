//
//  FeedsPageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import Foundation

@Observable
public final class FeedsPageModel {
    public var plantPerDayState: ViewState<PerDaySectionModel>
    public var featuredState: ViewState<GenericHorizontalSectionModel<PlantCardModel>>
    public var familyState: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>

    public init(
        plantPerDayState: ViewState<PerDaySectionModel>,
        featuredState: ViewState<GenericHorizontalSectionModel<PlantCardModel>>,
        familyState: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>
    ) {
        self.plantPerDayState = plantPerDayState
        self.featuredState = featuredState
        self.familyState = familyState
    }

    public var isContentLoaded: Bool {
        if case .loaded = plantPerDayState,
           case .loaded = featuredState,
           case .loaded = familyState {
            return true
        }
        return false
    }
}
