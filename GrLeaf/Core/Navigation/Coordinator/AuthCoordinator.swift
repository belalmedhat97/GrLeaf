//
//  AuthCoordinator.swift
//  GrLeaf
//
//  Created by belal medhat on 08/04/2026.
//

import Foundation
enum AuthRoutes: Hashable {
    case onboarding
    case register
    case forgotPassword
    case home
}

final class AuthCoordinator {
    var router: AuthRouter
    init(router: AuthRouter) {
        self.router = router
    }
    
    func navigate(to route: AuthRoutes) {
        switch route {
        case .onboarding:
            router.push(.onboarding)
        case .register:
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
}
