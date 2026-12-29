//
//  ProfileDependencies.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import NetworkKit
import UIComponentsKit

protocol ProfileDependencies {
    var useCase: ProfileUseCase { get }
    var appState: AppState { get }
    var toastManager: ToastManager { get }
}

struct ProfileDependenciesImpl: ProfileDependencies {
    let appContainer: AppDependencies

    var useCase: ProfileUseCase {
        let provider = ProfileDataProviderImpl(client: appContainer.client)
        let repository = ProfileRepositoryImpl(
            provider: provider,
            secretsManager: SecretsManagerImpl()
        )
        return ProfileUseCaseImpl(repository: repository)
    }

    var appState: AppState {
        appContainer.appState
    }

    var toastManager: ToastManager {
        appContainer.toastManager
    }
}
