//
//  SeeAllPageDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
import NetworkKit
import UIComponentsKit
protocol SearchViewDependencies {
    var searchUseCase: SearchUseCase { get }
    var router: MainTabViewRouter { get set }
    var uiMapper: SearchViewUIMapper { get }
    var debouncer: Debouncer { get }



}
struct SearchViewDependenciesImpl: SearchViewDependencies {
    var router: MainTabViewRouter
    let searchUseCase: SearchUseCase
    let uiMapper: SearchViewUIMapper
    let debouncer: Debouncer

    init(appContainer: AppDependencies) {
        self.router = appContainer.tabRouter
        self.uiMapper = SearchViewUIMapper()
        self.debouncer = Debouncer(duration: .milliseconds(600))
        let provider = SearchProviderImpl(client: appContainer.client)
        let repository = SearchRepositoryImpl(provider: provider)
        self.searchUseCase = SearchUseCaseImpl(repository: repository)
    }
}
