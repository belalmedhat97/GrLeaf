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
        let registerRepository = RegisterRepositoryImpl(provider: provider)
        return RegisterUseCaseImpl(registerRepository: registerRepository)
    }
    
    var userSessionUseCase: CreateSessionUseCase {
        let authenticationRepository = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
        return CreateSessionUseCaseImpl(authManagerRepository: authenticationRepository)
    }
    
    var authCoordinator: AuthCoordinator {
        return AuthCoordinator(router: AuthRouter())
    }
    
    var appState: AppState
    private var provider: RequestManager
    
    init(appContainer: AppContainer) {
        self.appState = appContainer.appState
        self.provider = .init(client: appContainer.client)
    }

}
