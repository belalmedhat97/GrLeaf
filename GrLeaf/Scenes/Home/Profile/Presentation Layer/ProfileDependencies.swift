//
//  ProfileDependencies.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import NetworkKit

protocol ProfileDependencies {
    var useCase: ProfileUseCase { get }
    var secretsManager: SecretsManager { get }
    var appState: AppState { get }
}

struct ProfileDependenciesImpl: ProfileDependencies {
    let appContainer: AppDependencies

    var useCase: ProfileUseCase {
        ProfileUseCaseImpl(provider: ProfileDataProviderImpl(client: appContainer.client))
    }

    var secretsManager: SecretsManager {
        SecretsManagerImpl()
    }

    var appState: AppState {
        appContainer.appState
    }
}
