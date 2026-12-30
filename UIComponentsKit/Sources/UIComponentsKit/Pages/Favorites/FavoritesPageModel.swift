//
//  FavoritesPageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import Foundation
import SwiftUI

@MainActor
@Observable
public final class FavoritesPageModel {
    public let title: BasicLabelModel
    public let searchField: SearchInputFieldModel
    public var plantsCounterState: ViewState<PlantsCounterModel>
    public var contentState: ViewState<FavoritesCollectionModel>

    public init(
        title: BasicLabelModel,
        searchField: SearchInputFieldModel,
        plantsCounterState: ViewState<PlantsCounterModel> = .idle,
        contentState: ViewState<FavoritesCollectionModel> = .idle
    ) {
        self.title = title
        self.searchField = searchField
        self.plantsCounterState = plantsCounterState
        self.contentState = contentState
    }
}

public struct FavoritesCollectionModel {
    public let plants: [PlantCardModel]
    let columns: [GridItem]
    let spacing: CGFloat

    public init(
        plants: [PlantCardModel],
        columns: [GridItem],
        spacing: CGFloat
    ) {
        self.plants = plants
        self.columns = columns
        self.spacing = spacing
    }
}
