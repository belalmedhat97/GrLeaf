//
//  RegisterDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 02/06/2026.
//

import Foundation
import NetworkKit
protocol RegisterDependencies {
    var registerUseCase: RegisterUseCase { get }
    var userSessionUseCase: CreateSessionUseCase { get }
    var authCoordinator: AuthCoordinator { get }
    var appState: AppState { get set }
}

struct RegisterDependenciesImpl: RegisterDependencies {
    var registerUseCase: RegisterUseCase {
        let provider = RegisterDataProviderImpl(client: appContainer.client)
        let registerRepository = RegisterRepositoryImpl(provider: provider)
        return RegisterUseCaseImpl(registerRepository: registerRepository)
    }
    
    var userSessionUseCase: CreateSessionUseCase {
        let sessionRepository = AuthManagerRepositoryImpl(
            manager: SessionManagerImpl(
                tokenManager: SecretsManagerImpl()
            )
        )
        let userIDRepository = UserIDRepositoryImpl(
            manager: SecretsManagerImpl()
        )
        return CreateSessionUseCaseImpl(
            sessionRepository: sessionRepository,
            userIDRepository: userIDRepository
        )
    }
    
    var authCoordinator: AuthCoordinator {
        return AuthCoordinator(router: AuthRouter())
    }
    
    var appState: AppState
    private var provider: RegisterDataProvider
    let appContainer: AppDependencies
    init(appContainer: AppDependencies) {
        self.appState = appContainer.appState
        self.provider = RegisterDataProviderImpl(client: appContainer.client)
        self.appContainer = appContainer
    }

}
