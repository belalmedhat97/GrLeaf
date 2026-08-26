//
//  SeeAllViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
enum SeeAllContent {
    case plants(SeeAllPageModel<FeaturedCardModel>)
    case families(SeeAllPageModel<FamilyCardModel>)
}
@Observable
@MainActor
final class SeeAllViewModel {
    private let dependencies: SeeAllViewDependencies
    var content: SeeAllContent
    private var searchField: SearchInputFieldModel
    private let debouncer = Debouncer(duration: .milliseconds(500))
    var router: MainTabViewRouter
    private var plantsCards: [FeaturedCardModel] = []
    var familyCards: [FamilyCardModel] = []
    var canLoadMore = true
    var searchText: String = ""
    var searchQuery: SearchQuery = .init()
    var seeAllInformation: SeeAllPageModel<FeaturedCardModel>
    init(_ dependencies: SeeAllViewDependencies) {
        self.dependencies = dependencies
        self.searchField = dependencies.searchField
        self.content = dependencies.content
        self.router = dependencies.router
        let info: SeeAllPageModel<FeaturedCardModel> = .init(header: dependencies.uiMapper.getHeader(0),
                                                             searchField: dependencies.searchField,
                                                             listState: .loading)
        seeAllInformation = info
        self.searchField.onTextChanged = { [weak self] newText in
            self?.debouncer.run { [weak self] in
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
            switch dependencies.type {
            case .plant:
                await getPlants(by: searchQuery)
            case .family:
                await getFamilies(by: searchQuery)
            }
        }
    }
    
    private func getPlants(by query: SearchQuery) async {
        do {
            let result = try await dependencies.seeAllUseCase.getPlants(query: query)
            guard !result.plants.isEmpty else {
                let icon = StateImageModel(systemName: "leaf",
                                           size: 80,
                                           background: Tokens.Colors.Backgrounds.lightGreen,
                                           foreground: Tokens.Colors.Texts.subtitle)
                let model = ViewStateModel(title: "No Plants Found",
                                           body: "We couldn't find any plants matching your search. Try adjusting your filters or explore our full collection.",
                                           icon: icon)
                
                let info: SeeAllPageModel<FeaturedCardModel> = .init(header: self.dependencies.uiMapper.getHeader(result.total),
                                                                     searchField: searchField,
                                                                     listState: .empty(model))
                seeAllInformation.listState = .empty(model)

                self.content = .plants(info)
                return }
            
            canLoadMore = result.pagination.current == result.pagination.last ? false : true
            let plants = self.dependencies.uiMapper.mapPlantsToCard(result.plants)
            plantsCards.append(contentsOf: plants)
//            let info: SeeAllPageModel<FeaturedCardModel> = .init(header: self.dependencies.uiMapper.getHeader(result.total),
//                                                                 searchField: searchField,
//                                                                 listState: .loaded(self.dependencies.uiMapper.getList(from: plantsCards)))
            seeAllInformation.header.itemsAvailable = self.dependencies.uiMapper.getHeader(result.total).itemsAvailable
            seeAllInformation.listState = .loaded(self.dependencies.uiMapper.getList(from: plantsCards))
//            self.content = .plants(info)
        } catch {
            print(error)
        }
    }
    
    private func getFamilies(by query: SearchQuery) async {
        do {
            let result = try await dependencies.seeAllUseCase.getFamilies(query: query)
            canLoadMore = result.pagination.current == result.pagination.last ? false : true
            let families = result.data.map({ FamilyCardModel(id: $0.id, name: $0.name, commonName: $0.commonName, slug: $0.slug, division: $0.divisionOrder?.name)})
            familyCards.append(contentsOf: families)
            let info: SeeAllPageModel<FamilyCardModel> = .init(header: self.dependencies.uiMapper.getHeader(result.total),
                                                               searchField: searchField,
                                                               listState: .loaded(self.dependencies.uiMapper.getList(from: familyCards)))
            self.content = .families(info)
        } catch {
            print(error)
        }
    }
    
    
    
    private func performSearch(_ query: String) async {
        canLoadMore = true
        searchText = query
        searchQuery.search = query
        switch dependencies.type {
        case .plant:
            plantsCards.removeAll()
            await getPlants(by: searchQuery)
        case .family:
            familyCards.removeAll()
            await getFamilies(by: searchQuery)
        }
    }
    
    private func applyFilters(_ query: [String: String]) async {
        canLoadMore = true
        searchQuery = .init(
            search: searchText,
            filterParams: query)
        searchField.isActiveFilter = true
        switch dependencies.type {
        case .plant:
            plantsCards.removeAll()
            await getPlants(by: searchQuery)
        case .family:
            familyCards.removeAll()
            await getFamilies(by: searchQuery)
        }
    }
    
    func openDetails(_ type: SeeAllPageType, for id: Int) {
        switch type {
        case .plant:
            router.push(.plantDetails(String(id)))
        case .family:
            let info = FamilyInfoScreenModel.init(id: String(id),
                                                  name: "family.name",
                                                  slug: "family.slug",
                                                  division: "Division")
            router.push(.familyDetails(info))
        }
    }
    
    func onLoadMore(_ currentItemId: Int) async {
        var lastItemId = 0
        switch dependencies.type {
        case .plant:
            guard let lastCard = plantsCards.last else { return }
            lastItemId = lastCard.id
        case .family:
            guard let lastCard = familyCards.last else { return }
            lastItemId = lastCard.id
        }
        if currentItemId == lastItemId {
            searchQuery.page += 1
            await loadInformation()
        }
    }
    
    func openFilter() {
        router.presentSheet(.filter(searchQuery.filterParams ?? [:], self.dependencies.type)) { result in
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
    
    deinit {
        print("seeAll is deinit")
    }
}

