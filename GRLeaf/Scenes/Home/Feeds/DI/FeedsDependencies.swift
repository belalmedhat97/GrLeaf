//
//  FeedsDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 09/06/2026.
//

import NetworkKit
import UIComponentsKit

protocol FeedsDependencies {
    var plantsFeedsUseCase: PlantsFeedUseCase { get }
    var router: MainTabViewRouter { get set }
    var toastManager: ToastManager { get }
}

struct FeedsDependenciesImpl: FeedsDependencies {
    var router: MainTabViewRouter
    var client: NetworkClient
    let toastManager: ToastManager

    var plantsFeedsUseCase: PlantsFeedUseCase {
        let provider = PlantsFeedProviderImpl(client: client)
        let repository = PlantsFeedRepositoryImpl(provider: provider)
        return PlantsFeedUseCaseImpl(plantsFeedRepository: repository)
    }

    init(appContainer: AppDependencies) {
        self.client = appContainer.client
        self.router = appContainer.tabRouter
        self.toastManager = appContainer.toastManager
    }
}
