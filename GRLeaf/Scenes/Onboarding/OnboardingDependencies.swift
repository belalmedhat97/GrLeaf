//
//  OnboardingDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 02/06/2026.
//

import Foundation
protocol OnboardingDependencies {
    var authCoordinator: AuthCoordinator { get }
    var preferences: AppPreferences { get set }
    var appState: AppState { get set }
}

struct OnboardingDependenciesImpl: OnboardingDependencies {
        

    var preferences: AppPreferences
    var appState: AppState
    var authCoordinator: AuthCoordinator {
        return AuthCoordinator(router: AuthRouter())
    }
    
    init(appState: AppState) {
        self.appState = appState
        self.preferences = UserDefaultsPreferences(defaults: .standard)
    }

}

