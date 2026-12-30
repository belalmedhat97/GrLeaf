//
//  SeeAllPageDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
import NetworkKit
import UIComponentsKit

struct SeeAllNavigation {
    let openPlant: (Int) -> Void
    let openFamily: (FamilyCardModel) -> Void
    let openGenus: (GenusCardModel) -> Void
    let openContinent: (Continent) -> Void
}

enum SeeAllPageType: Hashable {
    case plant
    case family
    case genus
    case continent
    case plantsByGenus(String)
    case plantsByContinent(Continent)
    case plantsByDistribution(title: String, codes: [String])

    var title: String {
        switch self {
        case .plant: "All Plants"
        case .family: "All Families"
        case .genus: "All Genera"
        case .continent: "All Continents"
        case .plantsByGenus(let genus): "Plants in \(genus)"
        case .plantsByContinent(let continent): "Plants in \(continent.rawValue)"
        case .plantsByDistribution(let title, _): "Plants in \(title)"
        }
    }

    var itemName: String {
        switch self {
        case .family: "Families"
        case .genus: "Genera"
        case .continent: "Continents"
        case .plant, .plantsByGenus, .plantsByContinent, .plantsByDistribution: "Plants"
        }
    }
}
protocol SeeAllViewDependencies {
    var seeAllUseCase: SeeAllUseCase { get }
    var type: SeeAllPageType { get set }
    var header: SeeAllHeaderModel { get }
    var searchField: SearchInputFieldModel { get }
    var content: SeeAllContent { get }
    var router: MainTabViewRouter { get set }
    var uiMapper: SeeAllViewUIMapper { get }
    var navigation: SeeAllNavigation { get }


}
struct SeeAllViewDependenciesImpl: SeeAllViewDependencies {
    var router: MainTabViewRouter
    
    var seeAllUseCase: SeeAllUseCase {
            let provider = SeeAllProviderImpl(client: client)
            let repo = SeeAllRepositoryImpl(provider: provider)
            return SeeAllUseCaseImpl(repository: repo)
    }
    var  searchField: SearchInputFieldModel {
        let searchField: SearchInputFieldModel = .init(placeholder: "Search \(type.itemName)",
                            text: "",
                                                       style: .primary)
        return searchField
    }
    var header: SeeAllHeaderModel {
        uiMapper.getHeader(0)
    }
    
    var content: SeeAllContent {
        switch type {
        case .plant, .plantsByGenus, .plantsByContinent, .plantsByDistribution:
            .plants(
                .init(
                    header: header,
                    searchField: searchField,
                    listState: .loading
                )
            )
        case .family:
            .families(
                .init(
                    header: header,
                    searchField: searchField,
                    listState: .loading
                )
            )
        case .genus:
            .genera(
                .init(
                    header: header,
                    searchField: searchField,
                    listState: .loading
                )
            )
        case .continent:
            .continents(
                .init(
                    header: header,
                    searchField: searchField,
                    listState: .loading
                )
            )
        }
    }
    var client: NetworkClient
    var type: SeeAllPageType
    var uiMapper: SeeAllViewUIMapper
    let navigation: SeeAllNavigation
    init(type: SeeAllPageType,
         appContainer: AppDependencies,
         navigation: SeeAllNavigation? = nil) {
        self.type = type
        self.client = appContainer.client
        self.router = appContainer.tabRouter
        self.uiMapper = SeeAllViewUIMapper(type: type)
        self.navigation = navigation ?? SeeAllNavigation(
            openPlant: { appContainer.tabRouter.push(FeedsRoutes.plantDetails(String($0))) },
            openFamily: { family in
                appContainer.tabRouter.push(
                    FeedsRoutes.familyDetails(
                        .init(
                            id: String(family.id),
                            name: family.name,
                            slug: family.slug,
                            division: family.division
                        )
                    )
                )
            },
            openGenus: { genus in
                appContainer.tabRouter.push(
                    FeedsRoutes.seeAll(.plantsByGenus(genus.slug.isEmpty ? genus.genusName : genus.slug))
                )
            },
            openContinent: { continent in
                appContainer.tabRouter.push(FeedsRoutes.seeAll(.plantsByContinent(continent)))
            }
        )
    }
    
    
}
