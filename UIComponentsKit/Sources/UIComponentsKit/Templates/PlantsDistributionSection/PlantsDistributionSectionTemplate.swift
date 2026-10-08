//
//  PlantsDistributionSectionTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat on 06/09/2026.
//

import SwiftUI
struct PlantsDistributionSectionTemplate: View {
    private let state: ViewState<DistributionViewState>
    private let onSelect: (FeaturedCardModel) -> Void
    private let onSeeAll: () -> Void

    init(
        _ state: ViewState<DistributionViewState>,
        onSelect: @escaping (FeaturedCardModel) -> Void = { _ in },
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
        case .loaded(let location):
            switch location {
            case .enabled(let plants):
                GenericHorizontalSection(plants) { plant in
                    FeaturedCard(plant)
                        .onTapGesture { onSelect(plant) }
                } onHeaderTap: {
                    onSeeAll()
                }
            case .disabled(let cardModel):
                LocationCard(cardModel)
            }
        case .failed(let error):
            ViewStateCard(error)
        case .empty(let state):
            ViewStateCard(state)
        }
    }
}

#Preview {
    PlantsDistributionSectionTemplate(.loading)
}
