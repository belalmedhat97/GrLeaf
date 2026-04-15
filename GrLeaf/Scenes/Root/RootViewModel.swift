//
//  RootViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 22/02/2026.
//

import Foundation
@Observable
final class RootViewModel {
    var factory: RootViewFactory
    private let readSessionUseCase: ReadSessionUseCase
    var preferences: AppPreferences = UserDefaultsPreferences()
    var appState: AppState
    init(authCoordinator: AuthCoordinator,
         homeCoordinator: HomeCoordinator,
         readSessionUseCase: ReadSessionUseCase,
         appState: AppState) {
        self.factory = RootViewFactory(authCoordinator: authCoordinator, homeCoordinator: homeCoordinator, appState: appState)
        self.readSessionUseCase = readSessionUseCase
        self.appState = appState
        getRoot()
    }
    
    func getRoot() {
            do {
                let _ = try readSessionUseCase.get()
                appState.isAuthenticated = true
            } catch {
                appState.isOnboarded = preferences.isOnboarded ? true : false
            }
        }
}
