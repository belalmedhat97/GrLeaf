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
final class SeeAllViewModel {
    private let dependencies: SeeAllViewDependencies
    var state: ViewState<SeeAllContent> = .idle

    init(_ dependencies: SeeAllViewDependencies) {
        self.dependencies = dependencies
    }
    
    func loadInformation() async {
        state = .loading
        switch dependencies.type {
        case .plant:
            await getPlants()
        case .family:
            await getFamilies()
        }
    }
    private func getPlants() async {
        do {
            let result = try await dependencies.seeAllUseCase.getPlants(query: .init())
            let plants = mapPlantsToCard(result.plants)
            let info: SeeAllPageModel<FeaturedCardModel> = .init(header: getHeader(result.total),
                                                             list: getList(from: plants))
            state = .loaded(.plants(info))
        } catch {
            state = .failed(error)
            print(error)
        }
    }
    
    private func getFamilies() async {
        do {
            let result = try await dependencies.seeAllUseCase.getFamilies(query: .init())
            let families = result.data.map({ FamilyCardModel(id: $0.id, name: $0.name, commonName: $0.commonName, slug: $0.slug, division: $0.divisionOrder?.name)})
            let info: SeeAllPageModel<FamilyCardModel> = .init(header: getHeader(result.total),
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
        let searchField: SearchInputFieldModel = .init(placeholder: dependencies.type == .plant ? "Search Plant" : "Search family", text: "", style: .primary)
        let header: SeeAllHeaderModel = SeeAllHeaderModel(title: title, itemsAvailable: itemsAvailable, searchField: searchField)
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
}
