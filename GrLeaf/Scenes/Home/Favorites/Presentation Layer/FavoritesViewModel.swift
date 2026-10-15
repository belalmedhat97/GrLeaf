import Foundation
import SwiftUI
import UIComponentsKit

@MainActor
@Observable
final class FavoritesViewModel {
    let pageModel: FavoritesPageModel
    var router: MainTabViewRouter

    private let dependencies: FavoritesDependencies
    private let mapper: FavoritesUIMapper
    private let debouncer = Debouncer(duration: .milliseconds(500))
    private var favorites: [FavoriteEntity] = []
    private var hasLoaded = false

    init(_ dependencies: FavoritesDependencies) {
        self.dependencies = dependencies
        self.mapper = FavoritesUIMapper()
        self.router = dependencies.router

        let searchField = SearchInputFieldModel(
            placeholder: "Search saved plants",
            text: "",
            style: .primary
        )
        self.pageModel = FavoritesPageModel(
            title: .init(text: "Favorites", style: .headline2),
            searchField: searchField,
            plantsCounterState: .loading,
            contentState: .loading
        )

        searchField.onTextChanged = { [weak self] query in
            self?.debouncer.run { [weak self] in
                await self?.search(query)
            }
        }
    }

    func loadIfNeeded() async {
        guard !hasLoaded else { return }
        hasLoaded = true
        await loadFavorites()
    }

    func openPlant(_ plant: PlantCardModel) {
        router.favoritesPath.append(
            FeedsRoutes.plantDetails(String(plant.id))
        )
    }

    func loadMoreIfNeeded(_ plant: PlantCardModel) {}

    private func loadFavorites() async {
        do {
            favorites = try await dependencies.useCase.getFavorites()
            updateContent(with: mapper.mapFavorites(favorites))
        } catch {
            pageModel.plantsCounterState = .idle
            pageModel.contentState = .failed(
                .init(
                    title: "Something Went Wrong",
                    body: error.localizedDescription,
                    icon: .server
                )
            )
        }
    }

    private func search(_ query: String) async {
        let normalizedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !normalizedQuery.isEmpty else {
            updateContent(with: mapper.mapFavorites(favorites))
            return
        }

        let filteredFavorites = favorites.filter { favorite in
            favorite.family?.localizedCaseInsensitiveContains(normalizedQuery) == true
                || favorite.genus?.localizedCaseInsensitiveContains(normalizedQuery) == true
        }
        updateContent(with: mapper.mapFavorites(filteredFavorites))
    }

    private func updateContent(with displayedPlants: [PlantCardModel]) {
        pageModel.plantsCounterState = .loaded(mapper.makeCounter(displayedPlants.count))

        if displayedPlants.isEmpty {
            pageModel.contentState = .empty(
                .init(
                    title: "No Favorite Plants",
                    body: "No favorite plants saved yet.",
                    icon: .server
                )
            )
        } else {
            pageModel.contentState = .loaded(mapper.makeCollection(displayedPlants))
        }
    }
}
