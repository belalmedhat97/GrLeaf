//
//  ExplorePage.swift
//  UIComponentsKit
//
//  Created by belal medhat on 02/09/2026.
//

import SwiftUI

struct ExplorePage: View {
    private let model: ExplorePageModel
    private let onSelect: (ExploreSelection) -> Void
    private let onSeeAll: (ExploreSection) -> Void

    init(
        _ model: ExplorePageModel,
        onSelect: @escaping (ExploreSelection) -> Void = { _ in },
        onSeeAll: @escaping (ExploreSection) -> Void = { _ in }
    ) {
        self.model = model
        self.onSelect = onSelect
        self.onSeeAll = onSeeAll
    }
    var body: some View {
        ScrollView(.vertical,
                   showsIndicators: false) {
            VStack(spacing: 32) {
                PlantsDistributionSectionTemplate(
                    model.distributionsState,
                    onSelect: { onSelect(.plant($0)) },
                    onSeeAll: { onSeeAll(.plants) }
                )
                GenusSectionTemplate(
                    model.genusState,
                    onSelect: { onSelect(.genus($0)) },
                    onSeeAll: { onSeeAll(.genera) }
                )
                FamilySectionTemplate(
                    model.familyState,
                    onSelect: { onSelect(.family($0)) },
                    onSeeAll: { onSeeAll(.families) }
                )
                ContinentSectionTemplate(
                    model.continentState,
                    onSelect: { onSelect(.continent($0)) },
                    onSeeAll: { onSeeAll(.continents) }
                )
            }
        }.padding(.vertical, Tokens.Layout.size(.sixteen))

    }
}

#Preview {
    ExplorePage(.init(familyState: .empty(.empty),
                      genusState: .failed(.network),
                      distributionsState: .idle,
                      continentState: .loading))
}
