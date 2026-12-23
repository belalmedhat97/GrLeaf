//
//  PlantsCounterTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantsCounterTemplate: View {
    private let state: ViewState<PlantsCounterModel>

    init(_ state: ViewState<PlantsCounterModel>) {
        self.state = state
    }

    var body: some View {
        switch state {
        case .idle:
            EmptyView()
        case .loading:
            Skeleton(.plantsCounter)
        case .loaded(let model):
            PlantsCounter(model)
        case .empty(let state), .failed(let state):
            ViewStateCard(state)
        }
    }
}
