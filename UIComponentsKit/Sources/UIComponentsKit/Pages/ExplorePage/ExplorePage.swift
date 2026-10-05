//
//  ExplorePage.swift
//  UIComponentsKit
//
//  Created by belal medhat on 02/09/2026.
//

import SwiftUI

struct ExplorePage: View {
    private let model: ExplorePageModel
    init(_ model: ExplorePageModel) {
        self.model = model
    }
    var body: some View {
        ScrollView(.vertical,
                   showsIndicators: false) {
            VStack(spacing: 32) {
                PlantsDistributionSectionTemplate(model.distributionsState)
                GenusSectionTemplate(model.genusState)
                FamilySectionTemplate(model.familyState)
                ContinentSectionTemplate(model.continentState,
                                         onSelect: {_ in })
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
