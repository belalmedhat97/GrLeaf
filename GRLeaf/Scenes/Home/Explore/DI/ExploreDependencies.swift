//
//  ExploreDependecies.swift
//  GrLeaf
//
//  Created by belal medhat on 07/09/2026.
//

import Foundation
import NetworkKit
protocol ExploreDependencies {
    var seeAllUseCase: SeeAllUseCase { get }
    var genusUseCase: GenusUseCase { get }
    var locationManager: LocationManager { get }
    var uiMapper: ExploreUIMapper { get }
    var tdwgResolver: TDWGResolver { get }
    var router: MainTabViewRouter { get set }
}
struct ExploreDependenciesImpl: ExploreDependencies {
    var client: NetworkClient
    var router: MainTabViewRouter
    
    let seeAllUseCase: SeeAllUseCase
    let genusUseCase: GenusUseCase
    let locationManager: LocationManager
    var uiMapper: ExploreUIMapper
    let tdwgResolver: TDWGResolver
    init(appContainer: AppDependencies) {
        self.client = appContainer.client
        self.router = appContainer.tabRouter
        self.genusUseCase = GenusUseCaseImpl(genusRepository: GenusRepositoryImpl(provider: GenusProviderImpl(client: client)))
        self.seeAllUseCase = SeeAllUseCaseImpl(repository: SeeAllRepositoryImpl(provider: SeeAllProviderImpl(client: client)))
        self.locationManager = LocationManagerImpl()
        self.uiMapper = ExploreUIMapper()
        self.tdwgResolver = TDWGResolver()
    }
    
}
