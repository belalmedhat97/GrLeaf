//
//  HomeCoordinator.swift
//  GrLeaf
//
//  Created by belal medhat on 08/04/2026.
//

import Foundation
enum HomeRoutes: Hashable {
    case home
    case explore
    case scan
    case favorites
    case profile
}

@MainActor
@Observable
final class HomeCoordinator {
    var router: HomeRouter
    init(router: HomeRouter) {
        self.router = router
    }
    
    func navigate(to route: HomeRoutes) {
        switch route {
        case .home:
            router.push(.onboarding)
        case .explore:
            router.popToRoot()
            router.push(.auth)
        case .scan:
            router.push(.forgotPassword)
        case .favorites:
            router.resetPath()
        case .profile:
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
