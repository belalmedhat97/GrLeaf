//
//  SeeAllViewUIMapper.swift
//  GrLeaf
//
//  Created by belal medhat on 18/08/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
struct SeeAllViewUIMapper {
    private let type: SeeAllPageType
    init(type: SeeAllPageType) {
        self.type = type
    }
    func getHeader(_ elementsCount: Int) -> SeeAllHeaderModel {
        let title: BasicLabelModel = .init(text: type.title,
                                           style: .headline2)
        return SeeAllHeaderModel(
            title: title,
            plantsCounter: type.showsPlantCount
                ? .init(
                    count: elementsCount,
                    isLoading: elementsCount == 0,
                    accessibilityLabel: "\(elementsCount) plants"
                )
                : nil
        )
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
}

private extension SeeAllPageType {
    var showsPlantCount: Bool {
        switch self {
        case .plant, .plantsByGenus, .plantsByContinent, .plantsByDistribution:
            true
        case .family, .genus, .continent:
            false
        }
    }
}
