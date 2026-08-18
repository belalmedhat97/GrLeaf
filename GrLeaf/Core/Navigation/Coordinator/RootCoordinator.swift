//
//  AppRouter.swift
//  GrLeaf
//
//  Created by belal medhat on 22/02/2026.
//

import Foundation
import SwiftUI

enum AppRoot {
    case onboarding
    case home
}

enum AppRoute: Hashable {
    case onboarding
    case register
    case forgotPassword
    case home
}

enum AppSheet: Hashable {
    case emailVerification(email: String)
}

@MainActor
@Observable
final class RootCoordinator<RouterType: AppRouter> where RouterType.screens == Screens, RouterType.sheets == Sheets {
    var root: AppRoot = .onboarding

    var router: RouterType
    init(router: RouterType) {
        self.router = router
    }
    
    func navigate(to route: AppRoute) {
        switch route {
        case .onboarding:
            router.push(.onboarding)
        case .register:
            router.popToRoot()
            router.push(.auth)
        case .forgotPassword:
            router.push(.forgotPassword)
        case .home:
            router.resetPath()
        }
    }
    
    func presnt(screen: AppSheet, onDismiss: ((SheetResult<Any>) -> Void)? = nil) {
        switch screen {
        case .emailVerification(let email):
            router.presentSheet(.emailVerification(email: email), onDismiss: onDismiss)
        }
    }
    
    func dismiss() {
        self.router.dismissSheet(.cancelled)
    }
    
    func setRoot(_ newRoot: AppRoot) {
            root = newRoot
            router.resetPath()
        }
}
