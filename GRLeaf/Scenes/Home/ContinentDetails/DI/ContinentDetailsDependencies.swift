//
//  ContinentDetailsDependencies.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import UIComponentsKit

@MainActor
protocol ContinentDetailsDependencies {
    var continent: Continent { get }
    var useCase: ContinentDetailsUseCase { get }
    var mapper: ContinentDetailsUIMapper { get }
    var router: MainTabViewRouter { get }
}

@MainActor
struct ContinentDetailsDependenciesImpl: ContinentDetailsDependencies {
    let continent: Continent
    let useCase: ContinentDetailsUseCase
    let mapper: ContinentDetailsUIMapper
    let router: MainTabViewRouter

    init(continent: Continent, appContainer: AppDependencies) {
        let provider = ContinentDetailsProviderImpl(client: appContainer.client)
        let repository = ContinentDetailsRepositoryImpl(provider: provider)

        self.continent = continent
        self.useCase = ContinentDetailsUseCaseImpl(repository: repository)
        self.mapper = ContinentDetailsUIMapper()
        self.router = appContainer.tabRouter
    }

    init(
        continent: Continent,
        useCase: ContinentDetailsUseCase,
        mapper: ContinentDetailsUIMapper = .init(),
        router: MainTabViewRouter
    ) {
        self.continent = continent
        self.useCase = useCase
        self.mapper = mapper
        self.router = router
    }
}
