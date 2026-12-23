//
//  FavoritesDependencies.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import NetworkKit

protocol FavoritesDependencies {
    var useCase: FavoritesUseCase { get }
    var router: MainTabViewRouter { get }
}

struct FavoritesDependenciesImpl: FavoritesDependencies {
    let useCase: FavoritesUseCase
    let router: MainTabViewRouter

    init(appContainer: AppDependencies) {
        let provider = FavoritesDataProviderImpl(client: appContainer.client)
        let userIDRepository = UserIDRepositoryImpl(manager: SecretsManagerImpl())
        let repository = FavoritesRepositoryImpl(
            provider: provider,
            userIDRepository: userIDRepository
        )
        self.useCase = FavoritesUseCaseImpl(repository: repository)
        self.router = appContainer.tabRouter
    }
}
