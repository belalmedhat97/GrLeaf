//
//  RootViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 22/02/2026.
//

import Foundation
@Observable
final class RootViewModel {
    private let dependencies: RootDependencies
    var appState: AppState
    init(_ dependecies: RootDependencies) {
        self.dependencies = dependecies
        self.appState = dependecies.appState
        getRoot()
    }
    
    func getRoot() {
        self.appState.isOnboarded = dependencies.preferences.isOnboarded ? true : false
            do {
                let _ = try dependencies.readSessionUseCase.get()
                self.appState.isAuthenticated = true
            } catch {
                self.appState.isAuthenticated = false
            }
        }
}
