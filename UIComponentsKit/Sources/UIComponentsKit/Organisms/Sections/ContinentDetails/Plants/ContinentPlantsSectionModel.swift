//
//  ContinentPlantsSectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/10/2026.
//


public struct ContinentPlantsSectionModel {
    let title: String
    let state: ViewState<[FeaturedCardModel]>
    let onSelectPlant: (FeaturedCardModel) -> Void

    public init(
        title: String,
        state: ViewState<[FeaturedCardModel]>,
        onSelectPlant: @escaping (FeaturedCardModel) -> Void
    ) {
        self.title = title
        self.state = state
        self.onSelectPlant = onSelectPlant
    }
}
