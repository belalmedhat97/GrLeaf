//
//  ContinentPillSelectorTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct ContinentPillSelectorTemplate: View {
    private let state: ViewState<ContinentPillSelectorModel>

    init(_ state: ViewState<ContinentPillSelectorModel>) {
        self.state = state
    }

    var body: some View {
        switch state {
        case .idle:
            EmptyView()
        case .loading:
            Skeleton(.geographySelector)
        case .loaded(let model):
            ContinentPillSelector(model)
        case .empty(let state), .failed(let state):
            ViewStateCard(state)
        }
    }
}
