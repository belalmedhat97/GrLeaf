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
    var state: ViewState<SeeAllContent> = .idle
    private var  searchField: SearchInputFieldModel
    private let debouncer = Debouncer(duration: .milliseconds(500))
    
    init(_ dependencies: SeeAllViewDependencies) {
        self.dependencies = dependencies
        searchField = .init(placeholder: dependencies.type == .plant ? "Search Plant" : "Search family",
                            text: "",
                            style: .primary)
        searchField.onTextChanged = { [weak self] newText in
            self?.debouncer.run { [weak self] in
                await self?.performSearch(newText)
            }
        }
    }
    
    func loadInformation() async {
        state = .loading
        switch dependencies.type {
        case .plant:
            await getPlants(by: .init())
        case .family:
            await getFamilies(by: .init())
        }
    }
    
    private func getPlants(by query: PlantsFeedQuery) async {
        do {
            let result = try await dependencies.seeAllUseCase.getPlants(query: query)
            let plants = mapPlantsToCard(result.plants)
            let info: SeeAllPageModel<FeaturedCardModel> = .init(header: getHeader(result.total),
                                                                 searchField: searchField,
                                                                 list: getList(from: plants))
            state = .loaded(.plants(info))
        } catch {
            state = .failed(error)
            print(error)
        }
    }
    
    private func getFamilies(by query: FamiliesFeedQuery) async {
        do {
            let result = try await dependencies.seeAllUseCase.getFamilies(query: query)
            let families = result.data.map({ FamilyCardModel(id: $0.id, name: $0.name, commonName: $0.commonName, slug: $0.slug, division: $0.divisionOrder?.name)})
            let info: SeeAllPageModel<FamilyCardModel> = .init(header: getHeader(result.total),
                                                               searchField: searchField,
                                                               list: getList(from: families))
            state = .loaded(.families(info))
        } catch {
            state = .failed(error)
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
    
    func searchTextChanged() {
        let query = searchField.text
        debouncer.run { [weak self] in
            await self?.performSearch(query)
        }
    }
    
    private func performSearch(_ query: String) async {
        switch dependencies.type {
        case .plant:
            await getPlants(by: .init(search: query))
        case .family:
            await getFamilies(by: .init(search: query))
        }
    }
    
//    func openDetails(_ type: feedType, for id: Int) {
//        switch type {
//        case .plant:
//            router.push(.plantDetails(String(id)))
//        case .family:
//            guard let family = familySection?.items.filter({ $0.id == id }).first else { return }
//            let info = FamilyInfoScreenModel.init(id: String(family.id), name: family.name, slug: family.slug)
//            router.push(.familyDetails(info))
//
//        }
//    }
}

