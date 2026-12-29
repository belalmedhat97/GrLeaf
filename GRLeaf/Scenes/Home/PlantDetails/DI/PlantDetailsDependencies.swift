//
//  PlantDetailsDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 23/07/2026.
//

import Foundation
import NetworkKit
import UIComponentsKit

protocol PlantDetailsDependencies {
    var plantDetailsUseCase: PlantDetailsUseCase { get }
    var favoritesUseCase: FavoritesUseCase { get }
    var uiMapper: PlantDetailsUIMapper { get set }
    var toastManager: ToastManager { get }
    var id: String { get }
}

struct PlantDetailsDependenciesImpl: PlantDetailsDependencies {
    var uiMapper: PlantDetailsUIMapper = PlantDetailsUIMapper()
    let toastManager: ToastManager

    var plantDetailsUseCase: PlantDetailsUseCase {
        let provider = PlantDetailsProviderImpl(client: client)
        let repo = PlantDetailsRepositoryImpl(provider: provider)
        return PlantDetailsUseCaseImpl(repository: repo)
    }

    var favoritesUseCase: FavoritesUseCase {
        let provider = FavoritesDataProviderImpl(client: client)
        let userIDRepository = UserIDRepositoryImpl(manager: SecretsManagerImpl())
        let repository = FavoritesRepositoryImpl(
            provider: provider,
            userIDRepository: userIDRepository
        )
        return FavoritesUseCaseImpl(repository: repository)
    }

    var client: NetworkClient
    var id: String

    init(appContainer: AppDependencies, id: String) {
        self.client = appContainer.client
        self.toastManager = appContainer.toastManager
        self.id = id
    }
}
