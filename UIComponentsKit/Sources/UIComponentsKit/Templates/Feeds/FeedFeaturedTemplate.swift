//
//  FeedFeaturedTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct FeedFeaturedTemplate: View {
    private let state: ViewState<GenericHorizontalSectionModel<PlantCardModel>>
    private let onSelect: (PlantCardModel) -> Void
    private let onSeeAll: () -> Void

    init(
        _ state: ViewState<GenericHorizontalSectionModel<PlantCardModel>>,
        onSelect: @escaping (PlantCardModel) -> Void = { _ in },
        onSeeAll: @escaping () -> Void = {}
    ) {
        self.state = state
        self.onSelect = onSelect
        self.onSeeAll = onSeeAll
    }

    var body: some View {
        switch state {
        case .idle:
            EmptyView()
        case .loading:
            Skeleton(.horizontalSection(.plants))
        case .loaded(let model):
            GenericHorizontalSection(model) { plant in
                PlantCard(plant)
                    .onTapGesture { onSelect(plant) }
            } onHeaderTap: {
                onSeeAll()
            }
        case .empty(let state), .failed(let state):
            ViewStateCard(state)
        }
    }
}
