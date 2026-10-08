//
//  SeeAllViewUIMapper.swift
//  GrLeaf
//
//  Created by belal medhat on 18/08/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
struct SearchViewUIMapper {
    func getHeader(_ elementsCount: Int? = nil) -> SeeAllHeaderModel {
        let title: BasicLabelModel = .init(text: "All Plants",
                                           style: .headline2)
        let count = elementsCount ?? 0
        let header = SeeAllHeaderModel(
            title: title,
            plantsCounter: .init(
                count: count,
                isLoading: elementsCount == nil,
                accessibilityLabel: "\(count) plants"
            )
        )
        return header
    }
    
    
    func getList<type: Hashable>(from results: [type]) -> SeeAllListModel<type> {
        let list: SeeAllListModel<type> = .init(items: results,
                                                rows: [GridItem(.flexible())],
                                                spacing: Tokens.Layout.size(.sixteen))
        let seeAll: SeeAllListModel<type> = list
        return seeAll
    }
    
    func mapPlantsToCard(_ result: [PlantEntity]) -> [FeaturedCardModel] {
        let plantCards: [FeaturedCardModel] = result.map { plant in
            let url = URL(string: plant.imageUrl)
            let title = plant.commonName
            let scientificName = plant.scientificName
            let family = plant.family
            let genus = plant.genus
            let year = plant.year
            let rank = plant.rank
            return FeaturedCardModel(id: plant.id,
                                     iconUrl: url,
                                     title: title ?? "",
                                     scientificName: scientificName,
                                     family: family,
                                     genus: genus,
                                     year: year,
                                     rank: rank)
        }
        return plantCards
    }
    
    func getEmptyState() -> ViewStateModel {
        let icon = StateImageModel(systemName: "leaf",
                                   size: 80,
                                   background: Tokens.Colors.Backgrounds.lightGreen,
                                   foreground: Tokens.Colors.Texts.subtitle)
        let model = ViewStateModel(title: "No Plants Found",
                                   body: "We couldn't find any plants matching your search. Try adjusting your filters or explore our full collection.",
                                   icon: icon)
        return model
    }
    
    func setSearchField() -> SearchInputFieldModel {
        return SearchInputFieldModel(
            placeholder: "Search Plant",
            text: "",
            style: .primary
        )
    }
}
