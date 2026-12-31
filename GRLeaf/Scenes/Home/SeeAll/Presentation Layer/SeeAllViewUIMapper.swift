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
    func getHeader(_ elementsCount: Int?) -> SeeAllHeaderModel {
        let title: BasicLabelModel = .init(text: type.configuration.title,
                                           style: .headline2)
        return SeeAllHeaderModel(
            title: title,
            plantsCounter: type.showsPlantCount
                ? .init(
                    count: elementsCount ?? 0,
                    isLoading: elementsCount == nil,
                    accessibilityLabel: String(localized: "\(elementsCount ?? 0) plants")
                )
                : nil
        )
    }
    
    
    func getList<Item: Hashable>(from results: [Item]) -> SeeAllListModel<Item> {
        .init(items: results, rows: [GridItem(.flexible())], spacing: Tokens.Layout.size(.sixteen))
    }

    static func mapPlantsToCard(_ result: [PlantEntity]) -> [PlantCardModel] {
        let plantCards: [PlantCardModel] = result.map { plant in
            let url = URL(string: plant.imageUrl)
            let title = plant.commonName
            let scientificName = plant.scientificName
            let family = plant.family
            let genus = plant.genus
            let year = plant.year
            let rank = plant.rank
            return PlantCardModel(id: plant.id,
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
        case .plants:
            true
        case .family, .genus, .continent:
            false
        }
    }
}
