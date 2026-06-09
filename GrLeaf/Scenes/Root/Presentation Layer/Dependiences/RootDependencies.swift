//
//  RootDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 02/06/2026.
//

import Foundation
protocol RootDependencies {
    var readSessionUseCase: ReadSessionUseCase { get }
    var preferences: AppPreferences { get }
    var appState: AppState { get set }

}

struct RootDependenciesImpl: RootDependencies {
    var readSessionUseCase: ReadSessionUseCase {
        let authRepo = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
        return ReadSessionUseCaseImpl(authManagerRepository: authRepo)
    }
    
    var preferences: AppPreferences {
        return UserDefaultsPreferences(defaults: .standard)
    }
    
    var appState: AppState
    init(appState: AppState) {
        self.appState = appState
    }
}

