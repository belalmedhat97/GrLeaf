//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 03/09/2026.
//

import SwiftUI

struct FamilySectionTemplate: View {
    private let state: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>
    private let onSelect: (FamilyCardModel) -> Void
    private let onSeeAll: () -> Void

    init(
        _ state: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>,
        onSelect: @escaping (FamilyCardModel) -> Void = { _ in },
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
            Skeleton(.horizontalSection(.families))
        case .loaded(let info):
            GenericHorizontalSection(info) { family in
                FamilyCard(family)
                    .onTapGesture { onSelect(family) }
            } onHeaderTap: {
                onSeeAll()
            }
        case .failed(let error):
            ViewStateCard(error)
        case .empty(let state):
            ViewStateCard(state)
        }
    }
}

#Preview {

    FamilySectionTemplate(.loading)
}
