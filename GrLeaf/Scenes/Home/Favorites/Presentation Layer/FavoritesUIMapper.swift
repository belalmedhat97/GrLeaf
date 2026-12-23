//
//  FavoritesUIMapper.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import SwiftUI
import UIComponentsKit

struct FavoritesUIMapper {
    func mapFavorites(_ favorites: [FavoriteEntity]) -> [PlantCardModel] {
        favorites.compactMap { favorite in
            guard let plantID = Int(favorite.plantID) else { return nil }
            return PlantCardModel(
                id: plantID,
                iconUrl: favorite.imageURL.flatMap(URL.init(string:)),
                title: favorite.genus ?? favorite.family ?? "Unknown Plant",
                family: favorite.family,
                genus: favorite.genus,
                year: favorite.year,
                rank: favorite.rank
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
