//
//  PlantsDistributionSectionTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat on 06/09/2026.
//

import SwiftUI
struct PlantsDistributionSectionTemplate: View {
    private let state: ViewState<DistributionViewState>
    init(_ state: ViewState<DistributionViewState>) {
        self.state = state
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
                } onHeaderTap: {
                    print("")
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
