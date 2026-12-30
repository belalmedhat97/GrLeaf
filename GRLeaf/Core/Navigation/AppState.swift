//
//  AppState.swift
//  GrLeaf
//
//  Created by belal medhat on 13/04/2026.
//

import Foundation
@Observable
final class AppState {
    enum AppFlow {
        case onboarding
        case auth
        case home
    }
    // These properties should ideally be backed by your Preferences/Keychain
    var isOnboarded: Bool = false
    var isAuthenticated: Bool = false
    
    // Derived property to decide which stack to show
    var currentFlow: AppFlow {
        if !isOnboarded {
            return .onboarding
        } else if !isAuthenticated {
            return .auth
        } else {
            return .home
        }
    }
}
