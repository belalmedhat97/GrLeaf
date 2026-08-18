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
    var dependencies: SeeAllViewDependencies
    var content: SeeAllContent
    private var searchField: SearchInputFieldModel
    private let debouncer = Debouncer(duration: .milliseconds(500))
    var router: MainTabViewRouter
    var plantsCards: [FeaturedCardModel] = []
    var familyCards: [FamilyCardModel] = []
    var currentPage = 0
    var canLoadMore = true
    var type: SeeAllPageType = .plant
    var searchText: String = ""
    var filter: PlantsFeedQuery = .init()
    init(_ dependencies: SeeAllViewDependencies) {
        self.dependencies = dependencies
        self.searchField = dependencies.searchField
        self.content = dependencies.content
        self.router = dependencies.router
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
            filter.page += 1
            switch dependencies.type {
            case .plant:
                await getPlants(by: filter)
            case .family:
                let query = FamiliesFeedQuery(page: String(currentPage), search: searchText)
                await getFamilies(by: query)
            }
        }
    }
    
    private func getPlants(by query: PlantsFeedQuery) async {
        do {
            let result = try await dependencies.seeAllUseCase.getPlants(query: query)
            canLoadMore = result.pagination.current == result.pagination.last ? false : true
            let plants = mapPlantsToCard(result.plants)
            plantsCards.append(contentsOf: plants)
            let info: SeeAllPageModel<FeaturedCardModel> = .init(header: getHeader(result.total),
                                                                 searchField: searchField,
                                                                 listState: .loaded(getList(from: plantsCards)))
            self.content = .plants(info)
        } catch {
            print(error)
        }
    }
    
    private func getFamilies(by query: FamiliesFeedQuery) async {
        do {
            let result = try await dependencies.seeAllUseCase.getFamilies(query: query)
            canLoadMore = result.pagination.current == result.pagination.last ? false : true
            let families = result.data.map({ FamilyCardModel(id: $0.id, name: $0.name, commonName: $0.commonName, slug: $0.slug, division: $0.divisionOrder?.name)})
            familyCards.append(contentsOf: families)
            let info: SeeAllPageModel<FamilyCardModel> = .init(header: getHeader(result.total),
                                                               searchField: searchField,
                                                               listState: .loaded(getList(from: familyCards)))
            self.content = .families(info)
        } catch {
            print(error)
        }
    }
    
    private func getHeader(_ elementsCount: Int) -> SeeAllHeaderModel {
        let title: BasicLabelModel = .init(text: dependencies.type == .plant ? "All Plants" : "All Families",
                                           style: .headline2)
        
        let itemsAvailable: BasicLabelModel = .init(text: "\(elementsCount) " + (dependencies.type == .plant ? "Plants" : " Families"),
                                                    style: .hint)
        let header: SeeAllHeaderModel = SeeAllHeaderModel(title: title, itemsAvailable: itemsAvailable)
        return header
    }
    
    private func getList<type: Hashable>(from results: [type]) -> SeeAllListModel<type> {
        let list: SeeAllListModel<type> = .init(items: results,
                                                rows: [GridItem(.flexible())],
                                                spacing: Tokens.Layout.size(.sixteen))
        let seeAll: SeeAllListModel<type> = list
        return seeAll
    }
    
    private func mapPlantsToCard(_ result: [PlantEntity]) -> [FeaturedCardModel] {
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
    
    private func performSearch(_ query: String) async {
        canLoadMore = true
        currentPage = 0
        searchText = query
        filter.search = query
        switch dependencies.type {
        case .plant:
            plantsCards.removeAll()
            await getPlants(by: filter)
        case .family:
            familyCards.removeAll()
            await getFamilies(by: .init(page: String(currentPage+1), search: searchText))
        }
    }
    
    private func applyFilters(_ query: [String: String]) async {
        canLoadMore = true
        currentPage = 0
        filter = .init(
                       search: searchText,
                       filterParams: query)
        searchField.isActiveFilter = true
        switch dependencies.type {
        case .plant:
            plantsCards.removeAll()
            await getPlants(by: filter)
        case .family:
            familyCards.removeAll()
            await getFamilies(by: .init(page: String(currentPage+1), search: searchText, filterParams: query))
        }
    }
    
    func openDetails(_ type: SeeAllPageType, for id: Int) {
        switch type {
        case .plant:
            router.push(.plantDetails(String(id)))
        case .family:
            let info = FamilyInfoScreenModel.init(id: String(id),
                                                  name: "family.name",
                                                  slug: "family.slug")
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
            await loadInformation()
        }
    }
    
    func openFilter() {
        router.presentSheet(.filter(filter.filterParams ?? [:], self.dependencies.type)) { result in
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

