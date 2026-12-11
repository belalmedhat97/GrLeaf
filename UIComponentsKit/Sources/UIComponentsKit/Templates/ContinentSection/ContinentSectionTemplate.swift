//
//  ContinentSectionTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat on 05/10/2026.
//

import SwiftUI

struct ContinentSectionTemplate: View {

    private let state: ViewState<GenericHorizontalSectionModel<Continent>>
    private let onSelect: (Continent) -> Void
    private let onSeeAll: () -> Void

    init(
        _ state: ViewState<GenericHorizontalSectionModel<Continent>>,
        onSelect: @escaping (Continent) -> Void,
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
            Skeleton(.horizontalSection(.continents))
        case .loaded(let info):
            GenericHorizontalSection(info) { continent in
                ContinentChip(
                    continent: continent,
                    action: {
                        onSelect(continent)
                    }
                )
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

#Preview("Loading") {
    ContinentSectionTemplate(
        .loading,
        onSelect: { _ in }
    )
}

#Preview("Loaded") {
    ContinentSectionTemplate(
        .loaded(
            .init(
                header: .init(
                    title: "Continents",
                    buttonTitle: nil
                ),
                items: Continent.allCases,
                spacing: Tokens.Layout.size(.sixteen)
            )
        ),
        onSelect: { continentName in
            print(continentName)
        }
    )
}
