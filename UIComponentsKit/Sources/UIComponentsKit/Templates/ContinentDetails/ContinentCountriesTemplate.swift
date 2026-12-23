//
//  ContinentCountriesTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct ContinentCountriesTemplate: View {
    private let state: ViewState<ContinentCountriesSectionModel>

    init(_ state: ViewState<ContinentCountriesSectionModel>) {
        self.state = state
    }

    var body: some View {
        switch state {
        case .idle:
            EmptyView()
        case .loading:
            Skeleton(.countriesSection)
        case .loaded(let model):
            ContinentCountriesSection(model)
        case .empty(let state), .failed(let state):
            ViewStateCard(state)
        }
    }
}
