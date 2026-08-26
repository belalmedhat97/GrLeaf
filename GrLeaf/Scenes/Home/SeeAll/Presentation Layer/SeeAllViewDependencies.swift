//
//  SeeAllPageDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
import NetworkKit
import UIComponentsKit
enum SeeAllPageType {
    case plant
    case family
}
protocol SeeAllViewDependencies {
    var seeAllUseCase: SeeAllUseCase { get }
    var type: SeeAllPageType { get set }
    var header: SeeAllHeaderModel { get }
    var searchField: SearchInputFieldModel { get }
    var content: SeeAllContent { get }
    var router: MainTabViewRouter { get set }
    var uiMapper: SeeAllViewUIMapper { get }


}
struct SeeAllViewDependenciesImpl: SeeAllViewDependencies {
    var router: MainTabViewRouter
    
    var seeAllUseCase: SeeAllUseCase {
            let provider = SeeAllProviderImpl(client: client)
            let repo = SeeAllRepositoryImpl(provider: provider)
            return SeeAllUseCaseImpl(repository: repo)
    }
    var  searchField: SearchInputFieldModel {
        let searchField: SearchInputFieldModel = .init(placeholder: type == .plant ? "Search Plant" : "Search family",
                            text: "",
                                                       style: .primary)
        return searchField
    }
    var header: SeeAllHeaderModel {
        let title: BasicLabelModel = .init(text: type == .plant ? "All Plants" : "All Families",
                                           style: .headline2)
        
        let itemsAvailable: BasicLabelModel = .init(text: "no" + (type == .plant ? "Plants" : " Families"),
                                                    style: .hint)
        return SeeAllHeaderModel(title: title, itemsAvailable: itemsAvailable)
    }
    
    var content: SeeAllContent {
        switch type {
        case .plant:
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
        }
    }
    var client: NetworkClient
    var type: SeeAllPageType
    var uiMapper: SeeAllViewUIMapper
    init(type: SeeAllPageType,
         appContainer: AppDependencies) {
        self.type = type
        self.client = appContainer.client
        self.router = appContainer.tabRouter
        self.uiMapper = SeeAllViewUIMapper(type: type)
    }
    
    
}
