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
    case genera(SeeAllPageModel<GenusCardModel>)
    case continents(SeeAllPageModel<Continent>)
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
    private var genusCards: [GenusCardModel] = []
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
            case .genus:
                await getGenera(by: searchQuery)
            case .continent:
                loadContinents()
            case .plantsByGenus(let genus):
                var query = searchQuery
                var filters = query.filterParams ?? [:]
                filters["genus"] = genus
                query.filterParams = filters
                await getPlants(by: query)
            case .plantsByContinent(let continent):
                await getPlants(in: continent, by: searchQuery)
            case .plantsByDistribution(_, let codes):
                await getPlants(in: codes, by: searchQuery)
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
            seeAllInformation.header.plantsCounter = self.dependencies.uiMapper.getHeader(result.total).plantsCounter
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

    private func getGenera(by query: SearchQuery) async {
        do {
            let result = try await dependencies.seeAllUseCase.getGenuses(query: query)
            canLoadMore = result.links.current != result.links.last
            let genera = result.data.map {
                GenusCardModel(
                    id: $0.id,
                    genusName: $0.name,
                    familyName: $0.family?.name ?? "",
                    slug: $0.slug
                )
            }
            genusCards.append(contentsOf: genera)
            content = .genera(
                .init(
                    header: dependencies.uiMapper.getHeader(result.total),
                    searchField: searchField,
                    listState: .loaded(dependencies.uiMapper.getList(from: genusCards))
                )
            )
        } catch {
            print(error)
        }
    }

    private func loadContinents() {
        let continents = Continent.allCases
        canLoadMore = false
        content = .continents(
            .init(
                header: dependencies.uiMapper.getHeader(continents.count),
                searchField: searchField,
                listState: .loaded(dependencies.uiMapper.getList(from: continents))
            )
        )
    }

    private func getPlants(in continent: Continent, by query: SearchQuery) async {
        await getPlants(in: continent.tdwgLevel1Codes.sorted(), by: query)
    }

    private func getPlants(in distributionCodes: [String], by query: SearchQuery) async {
        do {
            var results: [PlantEntity] = []
            var total = 0
            var hasMorePages = false

            for code in distributionCodes {
                let result = try await dependencies.seeAllUseCase.getPlantsByDistribution(
                    zone: code,
                    query: query
                )
                results.append(contentsOf: result.plants)
                total += result.total
                hasMorePages = hasMorePages || result.pagination.current != result.pagination.last
            }

            canLoadMore = hasMorePages
            let uniquePlants = Dictionary(grouping: results, by: \.id)
                .compactMap(\.value.first)
            plantsCards.append(contentsOf: dependencies.uiMapper.mapPlantsToCard(uniquePlants))
            seeAllInformation.header.plantsCounter = dependencies.uiMapper.getHeader(total).plantsCounter
            seeAllInformation.listState = .loaded(dependencies.uiMapper.getList(from: plantsCards))
            content = .plants(seeAllInformation)
        } catch {
            print(error)
        }
    }
    
    
    
    private func performSearch(_ query: String) async {
        canLoadMore = true
        searchText = query
        searchQuery.search = query
        switch dependencies.type {
        case .plant, .plantsByGenus, .plantsByContinent, .plantsByDistribution:
            plantsCards.removeAll()
            await loadInformation()
        case .family:
            familyCards.removeAll()
            await getFamilies(by: searchQuery)
        case .genus:
            genusCards.removeAll()
            await getGenera(by: searchQuery)
        case .continent:
            loadContinents()
        }
    }
    
    private func applyFilters(_ query: [String: String]) async {
        canLoadMore = true
        searchQuery = .init(
            search: searchText,
            filterParams: query)
        searchField.isActiveFilter = true
        switch dependencies.type {
        case .plant, .plantsByGenus, .plantsByContinent, .plantsByDistribution:
            plantsCards.removeAll()
            await loadInformation()
        case .family:
            familyCards.removeAll()
            await getFamilies(by: searchQuery)
        case .genus:
            genusCards.removeAll()
            await getGenera(by: searchQuery)
        case .continent:
            loadContinents()
        }
    }
    
    func openDetails(_ type: SeeAllPageType, for id: Int) {
        switch type {
        case .plant, .plantsByGenus, .plantsByContinent, .plantsByDistribution:
            dependencies.navigation.openPlant(id)
        case .family:
            let info = FamilyInfoScreenModel.init(id: String(id),
                                                  name: "family.name",
                                                  slug: "family.slug",
                                                  division: "Division")
            router.push(.familyDetails(info))
        case .genus, .continent:
            break
        }
    }

    func openFamilyDetails(_ family: FamilyCardModel) {
        dependencies.navigation.openFamily(family)
    }

    func openGenusDetails(_ genus: GenusCardModel) {
        dependencies.navigation.openGenus(genus)
    }

    func openContinentDetails(_ continent: Continent) {
        dependencies.navigation.openContinent(continent)
    }
    
    func onLoadMore(_ currentItemId: Int) async {
        var lastItemId = 0
        switch dependencies.type {
        case .plant, .plantsByGenus, .plantsByContinent, .plantsByDistribution:
            guard let lastCard = plantsCards.last else { return }
            lastItemId = lastCard.id
        case .family:
            guard let lastCard = familyCards.last else { return }
            lastItemId = lastCard.id
        case .genus:
            guard let lastCard = genusCards.last else { return }
            lastItemId = lastCard.id
        case .continent:
            return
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
