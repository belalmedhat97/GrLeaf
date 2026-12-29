//
//  FavoritesViewModel.swift
//  GrLeaf
//
//  Created by belal medhat.
//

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
    private let pageSize = 20
    private var favorites: [FavoriteEntity] = []
    private var hasLoaded = false
    private var currentPage = 0
    private var canLoadMore = true
    private var isLoadingPage = false
    private var totalFavorites = 0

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

    func refresh() async {
        guard !isLoadingPage else { return }
        currentPage = 0
        canLoadMore = true
        await loadFavorites()
    }

    func loadMoreIfNeeded(_ plant: PlantCardModel) {
        guard pageModel.searchField.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              let lastPlant = mapper.mapFavorites(favorites).last,
              plant.id == lastPlant.id,
              canLoadMore,
              !isLoadingPage else { return }

        Task {
            guard !isLoadingPage else { return }
            currentPage += 1
            await loadFavorites()
        }
    }

    private func loadFavorites() async {
        guard !isLoadingPage else { return }
        isLoadingPage = true
        defer { isLoadingPage = false }

        do {
            let page = try await dependencies.useCase.getFavorites(
                page: currentPage,
                pageSize: pageSize
            )
            canLoadMore = page.hasMore
            totalFavorites = page.total

            if currentPage == 0 {
                favorites = page.favorites
            } else {
                let existingObjectIDs = Set(favorites.map(\.objectID))
                favorites.append(
                    contentsOf: page.favorites.filter { !existingObjectIDs.contains($0.objectID) }
                )
            }

            updateContent(
                with: mapper.mapFavorites(favorites),
                counter: totalFavorites
            )
        } catch {
            if currentPage > 0 {
                currentPage -= 1
                return
            }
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
            updateContent(
                with: mapper.mapFavorites(favorites),
                counter: totalFavorites
            )
            return
        }

        let filteredFavorites = favorites.filter { favorite in
            favorite.family?.localizedCaseInsensitiveContains(normalizedQuery) == true
                || favorite.genus?.localizedCaseInsensitiveContains(normalizedQuery) == true
        }
        updateContent(with: mapper.mapFavorites(filteredFavorites))
    }

    private func updateContent(
        with displayedPlants: [PlantCardModel],
        counter: Int? = nil
    ) {
        pageModel.plantsCounterState = .loaded(
            mapper.makeCounter(counter ?? displayedPlants.count)
        )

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
