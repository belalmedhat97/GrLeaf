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
        ScrollView(.vertical) {
//            VStack() {
                FamilySectionTemplate(model.familyState)
                GenusSectionTemplate(model.genusState)
                PlantsDistributionSectionTemplate(model.distributionsState)
//            }
        }
    }
}

#Preview {
    ExplorePage(.init(familyState: .empty(.empty),
                      genusState: .failed(.network),
                      distributionsState: .idle))
}
