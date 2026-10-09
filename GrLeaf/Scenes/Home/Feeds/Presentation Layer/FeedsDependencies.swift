//
//  FeedsDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 09/06/2026.
//

import NetworkKit

protocol FeedsDependencies {
    var plantsFeedsUseCase: PlantsFeedUseCase { get }
    var router: MainTabViewRouter { get set }
}

struct FeedsDependenciesImpl: FeedsDependencies {
    var router: MainTabViewRouter
    var client: NetworkClient

    var plantsFeedsUseCase: PlantsFeedUseCase {
        let provider = PlantsFeedProviderImpl(client: client)
        let repository = PlantsFeedRepositoryImpl(provider: provider)
        return PlantsFeedUseCaseImpl(plantsFeedRepository: repository)
    }

    init(appContainer: AppDependencies) {
        self.client = appContainer.client
        self.router = appContainer.tabRouter
    }
}
