//
//  ContinentDetailsHeaderTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct ContinentDetailsHeaderTemplate: View {
    private let state: ViewState<ContinentDetailsHeaderModel>
    private let plantsCounterState: ViewState<PlantsCounterModel>

    init(
        _ state: ViewState<ContinentDetailsHeaderModel>,
        plantsCounterState: ViewState<PlantsCounterModel>
    ) {
        self.state = state
        self.plantsCounterState = plantsCounterState
    }

    var body: some View {
        Group {
            switch state {
            case .idle:
                EmptyView()
            case .loading:
                Skeleton(.continentDetailsHeader)
            case .loaded(let model):
                ContinentDetailsHeader(model)
            case .empty(let state), .failed(let state):
                ViewStateCard(state)
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                PlantsCounterTemplate(plantsCounterState)
            }
        }
    }
}
#Preview {
    ContinentDetailsHeaderTemplate(.loaded(.init(continent: .africa,
                                                 eyebrow: "Explore",
                                                 title: " Find native plants",
                                                 subtitle: "based on the location")),
                                   plantsCounterState: .loaded(.init(count: 2500,
                                                                     isLoading: false,
                                                                     accessibilityLabel: " plants")))
}
