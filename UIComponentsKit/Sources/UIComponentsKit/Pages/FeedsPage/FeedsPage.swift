//
//  FeedsPage.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct FeedsPage: View {
    private let model: FeedsPageModel
    private let onSelectPlant: (Int) -> Void
    private let onSelectFamily: (FamilyCardModel) -> Void
    private let onSeeAllPlants: () -> Void
    private let onSeeAllFamilies: () -> Void

    init(
        _ model: FeedsPageModel,
        onSelectPlant: @escaping (Int) -> Void = { _ in },
        onSelectFamily: @escaping (FamilyCardModel) -> Void = { _ in },
        onSeeAllPlants: @escaping () -> Void = {},
        onSeeAllFamilies: @escaping () -> Void = {}
    ) {
        self.model = model
        self.onSelectPlant = onSelectPlant
        self.onSelectFamily = onSelectFamily
        self.onSeeAllPlants = onSeeAllPlants
        self.onSeeAllFamilies = onSeeAllFamilies
    }

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: Tokens.Layout.size(.sixteen)) {
                FeedPlantPerDayTemplate(model.plantPerDayState, onSelect: onSelectPlant)
                FeedFeaturedTemplate(
                    model.featuredState,
                    onSelect: { onSelectPlant($0.id) },
                    onSeeAll: onSeeAllPlants
                )
                FamilySectionTemplate(
                    model.familyState,
                    onSelect: onSelectFamily,
                    onSeeAll: onSeeAllFamilies
                )
            }
        }
        .padding(.top, Tokens.Layout.size(.sixteen))
    }
}

#Preview {
    FeedsPage(
        .init(
            plantPerDayState: .loading,
            featuredState: .loading,
            familyState: .loading
        )
    )
}
