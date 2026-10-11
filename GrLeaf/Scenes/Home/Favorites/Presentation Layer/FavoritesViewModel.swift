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
    private var plants: [FeaturedCardModel] = []
    private var searchQuery = SearchQuery()
    private var canLoadMore = true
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
        searchField.onFilterTap = { [weak self] in
            self?.openFilter()
        }
    }

    func loadIfNeeded() async {
        guard !hasLoaded else { return }
        hasLoaded = true
        await loadPlants()
    }

    func openPlant(_ plant: FeaturedCardModel) {
        router.favoritesPath.append(
            FeedsRoutes.plantDetails(String(plant.id))
        )
    }

    func loadMoreIfNeeded(_ plant: FeaturedCardModel) {
        guard canLoadMore, plants.last?.id == plant.id else { return }
        searchQuery.page += 1
        Task {
            await loadPlants()
        }
    }

    private func loadPlants() async {
        do {
            let result = try await dependencies.useCase.getPlants(query: searchQuery)
            canLoadMore = result.pagination.current != result.pagination.last
            let newPlants = mapper.mapPlants(result.plants)

            if searchQuery.page == 1 {
                plants = newPlants
            } else {
                plants.append(contentsOf: newPlants)
            }

            pageModel.plantsCounterState = .loaded(mapper.makeCounter(result.total))

            if plants.isEmpty {
                pageModel.contentState = .empty(
                    .init(
                        title: "No Favorite Plants",
                        body: "Plants in your favorites will appear here.",
                        icon: .server
                    )
                )
            } else {
                pageModel.contentState = .loaded(mapper.makeCollection(plants))
            }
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
        searchQuery = .init(
            search: query,
            filterParams: searchQuery.filterParams
        )
        canLoadMore = true
        pageModel.contentState = .loading
        await loadPlants()
    }

    private func openFilter() {
        router.presentSheet(.filter(searchQuery.filterParams ?? [:], .plant)) { [weak self] result in
            guard case .success(let value) = result,
                  let filters = value as? [String: String] else {
                return
            }
            Task { @MainActor [weak self] in
                guard let self else { return }
                self.searchQuery = .init(
                    search: self.pageModel.searchField.text,
                    filterParams: filters
                )
                self.pageModel.searchField.isActiveFilter = !filters.isEmpty
                self.canLoadMore = true
                self.pageModel.contentState = .loading
                await self.loadPlants()
            }
        }
    }
}
