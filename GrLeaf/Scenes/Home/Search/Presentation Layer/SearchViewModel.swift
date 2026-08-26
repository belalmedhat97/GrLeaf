//
//  SeeAllViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
@Observable
@MainActor
final class SearchViewModel {
    private let dependencies: SearchViewDependencies
    private let searchField: SearchInputFieldModel
    private var plantsCards: [FeaturedCardModel] = []
    private var canLoadMore = true
    private var searchQuery: SearchQuery = .init()
    var screenItems: SeeAllPageModel<FeaturedCardModel>
    
    init(_ dependencies: SearchViewDependencies) {
        self.dependencies = dependencies
        self.searchField = dependencies.uiMapper.setSearchField()
        let info: SeeAllPageModel<FeaturedCardModel> = .init(header: dependencies.uiMapper.getHeader(),
                                                             searchField: searchField,
                                                             listState: .loading)
        screenItems = info
        self.searchField.onTextChanged = { [weak self] newText in
            self?.dependencies.debouncer.run { [weak self] in
                await self?.performSearch(newText)
            }
        }
        self.searchField.onFilterTap = { [weak self] in
            guard let self = self else { return }
            self.openFilter()
        }
        
        Task {
            await loadInformation()
        }
    }
    
    func loadInformation() async {
        if canLoadMore {
            await getPlants(by: searchQuery)
        }
    }
    
    private func getPlants(by query: SearchQuery) async {
        do {
            let result = try await dependencies.searchUseCase.getPlants(query: query)
            guard !result.plants.isEmpty else {
                let emptyState = self.dependencies.uiMapper.getEmptyState()
                screenItems.header.itemsAvailable = self.dependencies.uiMapper.getHeader(result.total).itemsAvailable
                screenItems.listState = .empty(emptyState)
                return }
            
            canLoadMore = result.pagination.current == result.pagination.last ? false : true
            let plants = self.dependencies.uiMapper.mapPlantsToCard(result.plants)
            plantsCards.append(contentsOf: plants)
            screenItems.header.itemsAvailable = self.dependencies.uiMapper.getHeader(result.total).itemsAvailable
            screenItems.listState = .loaded(self.dependencies.uiMapper.getList(from: plantsCards))
        } catch {
            print(error)
        }
    }
    
    private func performSearch(_ query: String) async {
        canLoadMore = true
        searchQuery.search = query
        plantsCards.removeAll()
        await getPlants(by: searchQuery)
        
    }
    
    private func applyFilters(_ query: [String: String]) async {
        canLoadMore = true
        let searchText = searchQuery.search
        searchQuery = .init(
            search: searchText,
            filterParams: query)
        self.searchField.isActiveFilter = true
        plantsCards.removeAll()
        await getPlants(by: searchQuery)
        
    }
    
    func openDetails(for id: Int) {
        self.dependencies.router.push(.plantDetails(String(id)))
    }
    
    func onLoadMore(_ currentItemId: Int) async {
        var lastItemId = 0
        guard let lastCard = plantsCards.last else { return }
        lastItemId = lastCard.id
        if currentItemId == lastItemId {
            searchQuery.page += 1
            await loadInformation()
        }
    }
    
    func openFilter() {
        self.dependencies.router.presentSheet(.filter(searchQuery.filterParams ?? [:], .plant)) { result in
            switch result {
            case .success(let selectedFilters):
                guard let newFilters = selectedFilters as? [String:String] else { return }
                Task {
                    await self.applyFilters(newFilters)
                }
            case .cancelled:
                break
            }
            
        }
    }
}

