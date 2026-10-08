//
//  ContinentPlantsSectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/10/2026.
//


public struct ContinentPlantsSectionModel {
    let title: String
    let seeAllTitle: String?
    let state: ViewState<[FeaturedCardModel]>
    let onSelectPlant: (FeaturedCardModel) -> Void
    let onSeeAll: () -> Void

    public init(
        title: String,
        seeAllTitle: String? = nil,
        state: ViewState<[FeaturedCardModel]>,
        onSelectPlant: @escaping (FeaturedCardModel) -> Void,
        onSeeAll: @escaping () -> Void = {}
    ) {
        self.title = title
        self.seeAllTitle = seeAllTitle
        self.state = state
        self.onSelectPlant = onSelectPlant
        self.onSeeAll = onSeeAll
    }
}
