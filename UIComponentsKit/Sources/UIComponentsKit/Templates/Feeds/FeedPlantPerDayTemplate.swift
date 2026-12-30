//
//  FeedPlantPerDayTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct FeedPlantPerDayTemplate: View {
    private let state: ViewState<PerDaySectionModel>
    private let onSelect: (Int) -> Void

    init(_ state: ViewState<PerDaySectionModel>, onSelect: @escaping (Int) -> Void = { _ in }) {
        self.state = state
        self.onSelect = onSelect
    }

    var body: some View {
        switch state {
        case .idle:
            EmptyView()
        case .loading:
            ProgressView()
                .frame(maxWidth: .infinity, minHeight: 200)
        case .loaded(let model):
            PerDaySection(model)
                .frame(maxWidth: .infinity, minHeight: 200)
                .onTapGesture { onSelect(model.cardItem.id) }
        case .empty(let state), .failed(let state):
            ViewStateCard(state)
        }
    }
}
