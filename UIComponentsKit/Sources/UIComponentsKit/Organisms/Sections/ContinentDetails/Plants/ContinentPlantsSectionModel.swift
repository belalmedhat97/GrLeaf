//
//  ContinentPlantsSectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/10/2026.
//


public struct ContinentPlantsSectionModel {
    let title: String
    let seeAllTitle: String?
    let state: ViewState<[PlantCardModel]>
    let onSelectPlant: (PlantCardModel) -> Void
    let onSeeAll: () -> Void

    public init(
        title: String,
        seeAllTitle: String? = nil,
        state: ViewState<[PlantCardModel]>,
        onSelectPlant: @escaping (PlantCardModel) -> Void,
        onSeeAll: @escaping () -> Void = {}
    ) {
        self.title = title
        self.seeAllTitle = seeAllTitle
        self.state = state
        self.onSelectPlant = onSelectPlant
        self.onSeeAll = onSeeAll
    }
}
