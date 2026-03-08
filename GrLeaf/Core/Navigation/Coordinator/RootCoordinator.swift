//
//  AppRouter.swift
//  GrLeaf
//
//  Created by belal medhat on 22/02/2026.
//

import Foundation
import SwiftUI

enum AppRoute: Hashable {
    case register
    case onboarding
    case forgotPassword
}

@MainActor
@Observable
final class RootCoordinator {

    var router: AppRouter
    init(router: AppRouter) {
        self.router = router
    }
    
    func navigate(to route: AppRoute) {
        switch route {
        case .register:
            router.popToRoot()
            router.push(.register)
        case .onboarding:
            router.push(.onboarding)
        case .forgotPassword:
            router.push(.forgotPassword)
        }
    }
}
