import Foundation
import SwiftUI
import UIComponentsKit

struct FavoritesUIMapper {
    func mapPlants(_ plants: [PlantEntity]) -> [PlantCardModel] {
        plants.map { plant in
            PlantCardModel(
                id: plant.id,
                iconUrl: URL(string: plant.imageUrl),
                title: plant.commonName ?? "",
                scientificName: plant.scientificName,
                family: plant.family,
                genus: plant.genus,
                year: plant.year,
                rank: plant.rank
            )
        }
    }

    func makeCollection(_ plants: [PlantCardModel]) -> FavoritesCollectionModel {
        .init(
            plants: plants,
            columns: [GridItem(.flexible())],
            spacing: Tokens.Layout.size(.sixteen)
        )
    }

    func makeCounter(_ count: Int) -> PlantsCounterModel {
        .init(
            count: count,
            isLoading: false,
            accessibilityLabel: "\(count.formatted()) plants"
        )
    }
}
